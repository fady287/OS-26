/*
 * ipc.c
 *
 *  Created on: Sep 28, 2026
 *      Author: HP
 */
#include "ipc.h"
#include <inc/ipc.h>
#include <inc/environment_definitions.h>
#include <kern/proc/user_environment.h>
#include <kern/cpu/cpu.h>
#include <inc/dynamic_allocator.h>
#include <kern/mem/kheap.h>
#include <kern/ipc/ipc.h>
#include <inc/error.h>
#include <kern/cpu/sched.h>

#define MSB_ZERO 0x7FFFFFFF
#define MSB_ONE  0x80000000

//==================================================================================//
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//=============================
// [1] Allocate MailboxHandle:
//=============================
//Allocate MailboxHandle object from the local storage of the given env
//Return:
//	a) if found: new MailboxHandle object
//	b) else: NULL
struct MailboxHandle* allocate_mailbox_handle(struct Env* e)
{
	struct MailboxHandle* handle = LIST_FIRST(&(e->__fmbhl__));
	if (handle == NULL) return NULL;
	LIST_REMOVE(&(e->__fmbhl__), handle);
	return handle;
}
//===========================
// [2] Free MailboxHandle:
//===========================
//Free MailboxHandle object by adding it to the local storage of the given env
void free_mailbox_handle(struct Env* e, struct MailboxHandle* mailboxHandle)
{
	if (mailboxHandle == NULL) return;
	memset(mailboxHandle, 0, sizeof(struct MailboxHandle));
	LIST_INSERT_HEAD(&(e->__fmbhl__), mailboxHandle);
}
/******************************************************************************/

//=====================================================================================//
//============================== REQUIRED FUNCTIONS ===================================//
//=====================================================================================//

/**********************/
/*Kernel IPC Functions*/
/**********************/
int ipc_create_env_mailbox(struct Env *e, uint32 mailboxSize){
    if (e == NULL){
        return E_MB_INV_REQUEST;}
    int i = 0;
    int x = 0;
    void * alloc = kmalloc(sizeof(struct Mailbox));
    if (alloc==NULL){
        return E_NO_MEM;
    }
    struct Mailbox * myMailbox = alloc;
    myMailbox->msgsMaxCnt = mailboxSize;
    myMailbox->ownerID = e->env_id;
    strcpy(myMailbox->name,"myMailbox");
    myMailbox->msgsCnt = 0;
    LIST_INIT(&(myMailbox->messages));
    init_channel(&(myMailbox->blockedSenders),"blockedSenders");
    init_channel(&(myMailbox->blockedReceivers),"blockedReceivers");
    init_kspinlock(&(myMailbox->lk),"kspinlock");
    while(i<MB_MAX_SENDERS){
        myMailbox->senders[i]=0;
        i++;
    }
    while(x<MB_MAX_RECEIVERS){
        myMailbox->receivers[x]=0;
        x++;
    }
    myMailbox->prev_next_info.le_next = NULL;
    myMailbox->prev_next_info.le_prev = NULL;
    e->myMailBox = myMailbox;
    return 0;
}

int ipc_delete_env_mailbox(struct Env *e){
  if (e == NULL || e->myMailBox == NULL) {
    return E_MB_NOT_EXIST;
  }
  int x = 0;
  int n = 0;
  int i;
  struct Env * blockedSender;
  struct Mailbox *mb = e->myMailBox;
  e->myMailBox = NULL;

  acquire_kspinlock(&(mb->lk));
  struct Message *msg;
  while((msg = LIST_FIRST(&(mb->messages))) != NULL){
    LIST_REMOVE(&(mb->messages),msg);
    free_block(msg);
  }
  mb->msgsMaxCnt = 0;
  mb->msgsCnt = 0;
  mb->ownerID = 0;
  strcpy(mb->name,"");

  for (i = 0; i < MB_MAX_SENDERS; i++)	{
    mb->senders[i] = 0;
  }
  for (i = 0; i < MB_MAX_RECEIVERS; i++) {
    mb->receivers[i] = 0;
  }
  release_kspinlock(&(mb->lk));


  while(1) {
    acquire_kspinlock(&ProcessQueues.qlock);
    if (queue_size(&(mb->blockedSenders.queue)) == 0) {
      release_kspinlock(&ProcessQueues.qlock);
      break;
    }

    blockedSender = dequeue(&(mb->blockedSenders.queue));
    release_kspinlock(&ProcessQueues.qlock);

    if (blockedSender==NULL || blockedSender==e) {
      continue;
    }

    if (blockedSender->myMailBox != NULL && blockedSender->myMailBox != mb) {
      struct Message * m=alloc_block(sizeof(struct Message));

      if (m != NULL) {
        m->type=MSG_SEND_INV_MB;
        m->senderID=e->env_id;
        m->receiverID=blockedSender->env_id;
        m->length=0;

        acquire_kspinlock(&(blockedSender->myMailBox->lk));
        LIST_INSERT_TAIL(&(blockedSender->myMailBox->messages), m);
        blockedSender->myMailBox->msgsCnt++;
        release_kspinlock(&(blockedSender->myMailBox->lk));

        wakeup_one(&(blockedSender->myMailBox->blockedReceivers));
      }
    }

    acquire_kspinlock(&ProcessQueues.qlock);
    blockedSender->env_status = ENV_READY;
    sched_insert_ready(blockedSender);
    release_kspinlock(&ProcessQueues.qlock);
  }

  while(1) {
    acquire_kspinlock(&ProcessQueues.qlock);
    if (queue_size(&(mb->blockedReceivers.queue)) == 0)
		{
			release_kspinlock(&ProcessQueues.qlock);
			break;
		}
		struct Env *p = dequeue(&(mb->blockedReceivers.queue));
    release_kspinlock(&ProcessQueues.qlock);

    if (p != NULL && p->myMailBox != NULL && p->myMailBox != mb)
    {
      struct Message *m = alloc_block(sizeof(struct Message));
      if (m != NULL)
      {
        m->type = MSG_RCV_INV_MB;
        m->senderID = e->env_id;
        m->receiverID = p->env_id;
        m->length = 0;
        m->prev_next_info.le_next = NULL;
        m->prev_next_info.le_prev = NULL;

        acquire_kspinlock(&(p->myMailBox->lk));
        LIST_INSERT_TAIL(&(p->myMailBox->messages), m);
        p->myMailBox->msgsCnt++;
        release_kspinlock(&(p->myMailBox->lk));
      }
    }

    if (p != NULL)
    {
      acquire_kspinlock(&ProcessQueues.qlock);
      sched_insert_ready(p);
      release_kspinlock(&ProcessQueues.qlock);
    }
  }

  mb->prev_next_info.le_next = NULL;
  mb->prev_next_info.le_prev = NULL;

  kfree(mb);
  return 0;
}

int ipc_get_mailbox(uint32 mailboxHandle, struct Mailbox **mb, uint8 connectType)
{
  struct Env* cur_proc = get_cpu_proc();

  if (cur_proc == NULL || mb == NULL || mailboxHandle == 0) {
    return E_MB_INV_REQUEST;
  }

  struct MailboxHandle* mbh = (struct MailboxHandle*)(mailboxHandle | MSB_ONE);

  struct Mailbox* curr = NULL;
  uint8 ct = 0;
  struct MailboxHandle* it;

  acquire_kspinlock(&(cur_proc->mailboxHandles.handleslock));
  LIST_FOREACH(it, &(cur_proc->mailboxHandles.mailbox_handles_list), MailboxHandle) {
    if (it == mbh) {
      curr = (struct Mailbox*) it->mailboxVA;
      ct = it->connectionType;
      break;
    }
  }
  release_kspinlock(&(cur_proc->mailboxHandles.handleslock));

  if (curr == NULL) {
    return E_MB_NOT_EXIST;
  }

  acquire_kspinlock(&(curr->lk));
  bool valid = 0;
  switch(connectType) {
    case MB_OWNER:
      if (ct == MB_OWNER && cur_proc->env_id == curr->ownerID) {
        valid = 1;
      } else {
        release_kspinlock(&(curr->lk));
        return E_MB_INV_OWNER;
      }
      break;
    case MB_SENDER:
      if (ct == MB_OWNER) {
        if (cur_proc->env_id == curr->ownerID) {
          valid = 1;
        } else {
          release_kspinlock(&(curr->lk));
          return E_MB_INV_OWNER;
        }
      } else if (ct != MB_SENDER) {
        release_kspinlock(&(curr->lk));
        return E_MB_INV_REQUEST;
      } else {
        for (int i = 0; i < MB_MAX_SENDERS; i++) {
          if (cur_proc->env_id == curr->senders[i]) {
            valid = 1;
          }  
        }

        if (!valid) {
          release_kspinlock(&(curr->lk));
          return E_MB_INV_REQUEST;
        }
      }
      break;
    case MB_RECEIVER:
      if (ct == MB_OWNER) {
        if (cur_proc->env_id == curr->ownerID) {
          valid = 1;
        } else {
          release_kspinlock(&(curr->lk));
          return E_MB_INV_OWNER;
        }
      } else if (ct != MB_RECEIVER) {
        release_kspinlock(&(curr->lk));
        return E_MB_INV_REQUEST;
      } else {
        for (int i = 0; i < MB_MAX_RECEIVERS; i++) {
          if (cur_proc->env_id == curr->receivers[i]) {
            valid = 1;
          }
        }
        if (!valid) {
          release_kspinlock(&(curr->lk));
          return E_MB_INV_REQUEST;
        }
      }
      break;
  }


  if (valid) {
    *mb = curr;
  }
  release_kspinlock(&(curr->lk));

  if (!valid) {
    return E_MB_INV_REQUEST;
  }

  return 0;
}

/*************************/
/*Kernel IPC System Calls*/
/*************************/
int sys_ipc_send(uint32 destMailboxHandle,struct Message *msg){
  if (msg == NULL){
    return E_MB_OPER_FAILED;
  }

  struct Mailbox *mb = NULL;
  struct Env *env;

  if(destMailboxHandle==0){
    int x = envid2env(msg->receiverID,&env,0);
    if(x!=0 || env==NULL || env->myMailBox == NULL){
      return E_MB_NOT_EXIST;
    } else{
      mb=env->myMailBox;
    }
  }else{
    int retur = ipc_get_mailbox(destMailboxHandle,&mb,MB_SENDER);
    if(retur!=0){
      return retur;
    }}

  acquire_kspinlock(&(mb->lk));
  while(mb->msgsCnt==mb->msgsMaxCnt && mb->msgsMaxCnt > 0) {
    sleep(&(mb->blockedSenders), &(mb->lk));
  }
  if (mb->msgsMaxCnt == 0) {
    release_kspinlock(&(mb->lk));
    return E_MB_NOT_EXIST;
  }
  struct Message *new_msg = alloc_block(sizeof(struct Message));
  if (new_msg == NULL) {
    release_kspinlock(&(mb->lk));
    return E_NO_MEM;
  }

  new_msg->type = msg->type;
  new_msg->senderID = msg->senderID;
  new_msg->receiverID = msg->receiverID;
  new_msg->length = 0;
  memset(new_msg->data, 0, MSG_MAX_SIZE);
  new_msg->prev_next_info.le_next = NULL;
  new_msg->prev_next_info.le_prev = NULL;

  if (msg->type == MSG_DATA) {
    new_msg->length = msg->length;
    memcpy(new_msg->data, msg->data, msg->length);
  }

  LIST_INSERT_TAIL(&(mb->messages), new_msg);
  mb->msgsCnt++;

  release_kspinlock(&(mb->lk));

  wakeup_one(&(mb->blockedReceivers));

  return 0;
}

int sys_ipc_receive(uint32 srcMailboxHandle,struct Message *msg){
  struct Mailbox *mb = NULL;
  struct Env *cur = get_cpu_proc();

  if (msg == NULL) {
    return E_MB_OPER_FAILED;
  }

  if (srcMailboxHandle==0){
    if(cur==NULL || cur->myMailBox==NULL){
      return E_MB_NOT_EXIST;
    }
    mb= cur->myMailBox;
  } else {
    int retur = ipc_get_mailbox(srcMailboxHandle,&mb,MB_RECEIVER);
    if(retur!=0){
      return retur;
    }
  }

  acquire_kspinlock(&(mb->lk));

  while (mb->msgsCnt==0 && mb->msgsMaxCnt > 0){
    sleep(&(mb->blockedReceivers), &(mb->lk));
  }

  if (mb->msgsMaxCnt == 0 || LIST_EMPTY(&(mb->messages))) {
    release_kspinlock(&(mb->lk));
    return E_MB_NOT_EXIST;
  }

  struct Message * del_message = LIST_FIRST(&(mb->messages));

  msg->type = del_message->type;
  msg->senderID = del_message->senderID;
  msg->receiverID = del_message->receiverID;
  msg->length = 0;
  memset(msg->data, 0, MSG_MAX_SIZE);
  if (del_message->type == MSG_DATA) {
    msg->length = del_message->length;
		memcpy(msg->data, del_message->data, del_message->length);
  }

  LIST_REMOVE(&(mb->messages), del_message);
  mb->msgsCnt--; 
	int remaining = mb->msgsCnt;

	release_kspinlock(&(mb->lk));
	free_block(del_message);

  if (remaining == 0)	{ wakeup_all(&(mb->blockedSenders));
  }	else {
    wakeup_one(&(mb->blockedSenders));
  }

  return 0;
}

int sys_ipc_create_mailbox(char *mailboxName)
{
  struct Env* cur_proc = get_cpu_proc();

  if (cur_proc == NULL) {
    return E_MB_INV_REQUEST;
  }

  if (mailboxName == NULL) {
    return E_MB_INV_REQUEST;
  }

  if (strnlen(mailboxName, NAMELEN) >= NAMELEN) {
    return E_MB_INV_REQUEST;
  }

  struct MailboxHandle* mbh = allocate_mailbox_handle(cur_proc);

  if (mbh == NULL) {
    return E_MB_HANDLES_FULL;
  }

  bool d = 0;
  bool full = 0;
  struct Mailbox* it;

  acquire_kspinlock(&mailbox_list_lk);
  LIST_FOREACH(it, &mailbox_list, Mailbox) {
    if (it->ownerID == cur_proc->env_id && strcmp(it->name, mailboxName) == 0) {
      d = 1;
      break;
    }
  }

  if (d== 0 && LIST_SIZE(&mailbox_list) >= MB_MAX_LIST_SIZE) {
    full = 1;
  }

  release_kspinlock(&mailbox_list_lk);

  if (d == 1) {
    free_mailbox_handle(cur_proc, mbh);
    return E_MB_EXIST;
  }

  if (full == 1) {
    free_mailbox_handle(cur_proc, mbh);
    return E_MB_LIST_FULL;
  }


  struct Mailbox* mb = kmalloc(sizeof(struct Mailbox));

  if (mb == NULL) {
    free_mailbox_handle(cur_proc, mbh);
    return E_NO_MEM;
  }

  mbh->mailboxVA = (uint32)mb;
  mbh->connectionType = MB_OWNER;

  mb->ownerID = cur_proc->env_id;
  strncpy(mb->name, mailboxName, NAMELEN);

  LIST_INIT(&(mb->messages));
  mb->msgsCnt = 0;
  mb->msgsMaxCnt = MB_MAX_MESSAGES;
  for (int i = 0; i < MB_MAX_SENDERS; i++) {
    mb->senders[i] = 0;
  }
  for (int i = 0; i < MB_MAX_RECEIVERS; i++) {
    mb->receivers[i] = 0;
  }
  init_channel(&(mb->blockedSenders), "blocked sedners");
  init_channel(&(mb->blockedReceivers), "blocked receivers");
  init_kspinlock(&(mb->lk), "mailbox lk");

  acquire_kspinlock(&(mailbox_list_lk));
  LIST_INSERT_HEAD(&mailbox_list, mb);
  release_kspinlock(&(mailbox_list_lk));

  acquire_kspinlock(&(cur_proc->mailboxHandles.handleslock));
  LIST_INSERT_HEAD(&(cur_proc->mailboxHandles.mailbox_handles_list), mbh);
  release_kspinlock(&(cur_proc->mailboxHandles.handleslock));

  return ((uint32)mbh & MSB_ZERO);
}

int sys_ipc_delete_mailbox(uint32 mailboxHandle)
{
  struct Env* cur_proc = get_cpu_proc();

  if (cur_proc == NULL || mailboxHandle == 0) {
    return E_MB_INV_REQUEST;
  }

  struct Mailbox* curr = NULL;
  int s = ipc_get_mailbox(mailboxHandle, &curr, MB_OWNER);

  if (s != 0) {
    return s;
  }

  if (curr == NULL) {
    return E_MB_NOT_EXIST;
  }

  if (curr->ownerID != cur_proc->env_id) {
    return E_MB_INV_OWNER;
  }

  struct MailboxHandle* mbh = (struct MailboxHandle*)(mailboxHandle | MSB_ONE);

  acquire_kspinlock(&(curr->lk));
  for (int i = 0; i < curr->msgsCnt; i++) {
    if (!LIST_EMPTY(&(curr->messages))) {
      struct Message* msg = LIST_FIRST(&(curr->messages));
      LIST_REMOVE(&(curr->messages), msg);
      free_block(msg);
    }
  }
  curr->msgsCnt = 0;
  curr->msgsMaxCnt = 0;
  release_kspinlock(&(curr->lk));

  // Senders
  while(1==1) {
    acquire_kspinlock(&ProcessQueues.qlock);
    if (queue_size(&(curr->blockedSenders.queue)) == 0)
    {
      release_kspinlock(&ProcessQueues.qlock);
      break;
    }
    struct Env *p = dequeue(&(curr->blockedSenders.queue));
    release_kspinlock(&ProcessQueues.qlock);

    if (p != NULL && p->myMailBox != NULL && p->myMailBox != curr)
    {
      struct Message *m = alloc_block(sizeof(struct Message));
      if (m != NULL)
      {
        m->type = MSG_SEND_INV_MB;
        m->senderID = cur_proc->env_id;
        m->receiverID = p->env_id;
        m->length = 0;
        m->prev_next_info.le_next = NULL;
        m->prev_next_info.le_prev = NULL;

        acquire_kspinlock(&(p->myMailBox->lk));
        LIST_INSERT_TAIL(&(p->myMailBox->messages), m);
        p->myMailBox->msgsCnt++;
        release_kspinlock(&(p->myMailBox->lk));
      }
    }

    if (p != NULL)
    {
      acquire_kspinlock(&ProcessQueues.qlock);
      sched_insert_ready(p);
      release_kspinlock(&ProcessQueues.qlock);
    }
  }

  // Receivers
  while(1==1) {
    acquire_kspinlock(&ProcessQueues.qlock);
    if (queue_size(&(curr->blockedReceivers.queue)) == 0)
    {
      release_kspinlock(&ProcessQueues.qlock);
      break;
    }
    struct Env *p = dequeue(&(curr->blockedReceivers.queue));
    release_kspinlock(&ProcessQueues.qlock);

    if (p != NULL && p->myMailBox != NULL && p->myMailBox != curr)
    {
      struct Message *m = alloc_block(sizeof(struct Message));
      if (m != NULL)
      {
        m->type = MSG_RCV_INV_MB;
        m->senderID = cur_proc->env_id;
        m->receiverID = p->env_id;
        m->length = 0;
        m->prev_next_info.le_next = NULL;
        m->prev_next_info.le_prev = NULL;

        acquire_kspinlock(&(p->myMailBox->lk));
        LIST_INSERT_TAIL(&(p->myMailBox->messages), m);
        p->myMailBox->msgsCnt++;
        release_kspinlock(&(p->myMailBox->lk));
      }
    }

    if (p != NULL)
    {
      acquire_kspinlock(&ProcessQueues.qlock);
      sched_insert_ready(p);
      release_kspinlock(&ProcessQueues.qlock);
    }
  }

  for (int i = 0; i < MB_MAX_SENDERS; i++) {
    if (curr->senders[i] == 0) {
      continue;
    }
    struct Env* e = NULL;
    int x = envid2env(curr->senders[i], &e, 0);
    if (x != 0 || e == NULL) {
      continue;
    }

    struct MailboxHandle* it;
    acquire_kspinlock(&(e->mailboxHandles.handleslock));
    LIST_FOREACH(it, &(e->mailboxHandles.mailbox_handles_list), MailboxHandle) {
      if (it->mailboxVA == (uint32)curr) {
        LIST_REMOVE(&(e->mailboxHandles.mailbox_handles_list), it);
        break;
      }
    }
    release_kspinlock(&(e->mailboxHandles.handleslock));

    if (it != NULL) {
      free_mailbox_handle(e, it);
    }

    curr->senders[i] = 0;
  }

  for (int i = 0; i < MB_MAX_RECEIVERS; i++) {
    if (curr->receivers[i] == 0) {
      continue;
    }
    struct Env* e = NULL;
    int x = envid2env(curr->receivers[i], &e, 0);
    if (x != 0 || e == NULL) {
      continue;
    }

    struct MailboxHandle* it;
    acquire_kspinlock(&(e->mailboxHandles.handleslock));
    LIST_FOREACH(it, &(e->mailboxHandles.mailbox_handles_list), MailboxHandle) {
      if (it->mailboxVA == (uint32)curr) {
        LIST_REMOVE(&(e->mailboxHandles.mailbox_handles_list), it);
        break;
      }
    }
    release_kspinlock(&(e->mailboxHandles.handleslock));

    if (it != NULL) {
      free_mailbox_handle(e, it);
    }

    curr->receivers[i] = 0;
  }

  acquire_kspinlock(&mailbox_list_lk);
  LIST_REMOVE(&(mailbox_list), curr);
  release_kspinlock(&mailbox_list_lk);

  acquire_kspinlock(&(cur_proc->mailboxHandles.handleslock));
  LIST_REMOVE(&(cur_proc->mailboxHandles.mailbox_handles_list), mbh);
  release_kspinlock(&(cur_proc->mailboxHandles.handleslock));

  free_mailbox_handle(cur_proc, mbh);

  curr->ownerID = 0;
  memset(curr->name, 0, NAMELEN);
  curr->prev_next_info.le_next = NULL;
  curr->prev_next_info.le_prev = NULL;


  kfree(curr);

  return 0;
}

int sys_ipc_connect(uint32 ownerID, char *mailboxName, uint8 connectType)
{
  struct Env* cur_proc = get_cpu_proc();

  if (cur_proc == NULL) {
    return E_MB_INV_REQUEST;
  }

  if (mailboxName == NULL) {
    return E_MB_INV_REQUEST;
  }

  if (connectType != MB_SENDER && connectType != MB_RECEIVER) {
    return E_MB_INV_REQUEST;
  }

  struct Mailbox* curr = NULL;
  struct Mailbox* it;
  acquire_kspinlock(&mailbox_list_lk);
  LIST_FOREACH(it, &mailbox_list, Mailbox) {
    if (it->ownerID == ownerID && (strcmp(it->name, mailboxName) == 0)) {
      curr = it;
      break;
    }
  } 
  release_kspinlock(&mailbox_list_lk);

  if (curr == NULL) {
    return E_MB_NOT_EXIST;
  }

  if (curr->ownerID == cur_proc->env_id) {
    return E_MB_INV_REQUEST;
  }

  struct MailboxHandle* mbh = allocate_mailbox_handle(cur_proc);

  if (mbh == NULL) {
    return E_MB_HANDLES_FULL;
  }

  acquire_kspinlock(&curr->lk);
  for (int i = 0; i < MB_MAX_SENDERS; i++) {
    if (curr->senders[i] == cur_proc->env_id) {
      release_kspinlock(&(curr->lk));
      free_mailbox_handle(cur_proc, mbh);
      return E_MB_ENV_CONNECTED;
    }
  }

  for (int i = 0; i < MB_MAX_RECEIVERS; i++) {
    if (curr->receivers[i] == cur_proc->env_id) {
      release_kspinlock(&(curr->lk));
      free_mailbox_handle(cur_proc, mbh);
      return E_MB_ENV_CONNECTED;
    }
  }

  if (connectType == MB_SENDER) {
    int i;
    for (i = 0; i < MB_MAX_SENDERS; i++) {
      if (curr->senders[i] == 0) {
        curr->senders[i] = cur_proc->env_id;
        break;
      }
    }
    if (i == MB_MAX_SENDERS) {
      release_kspinlock(&curr->lk);
      free_mailbox_handle(cur_proc, mbh);
      return E_MB_LIST_FULL;
    }
  } else if (connectType == MB_RECEIVER) {
    int i;
    for (i = 0; i < MB_MAX_RECEIVERS; i++) {
      if (curr->receivers[i] == 0) {
        curr->receivers[i] = cur_proc->env_id;
        break;
      }
    }
    if (i == MB_MAX_RECEIVERS) {
      release_kspinlock(&(curr->lk));
      free_mailbox_handle(cur_proc, mbh);
      return E_MB_LIST_FULL;
    }
  }
  release_kspinlock(&(curr->lk));

  mbh->mailboxVA = (uint32)curr;
  mbh->connectionType = connectType;

  acquire_kspinlock(&(cur_proc->mailboxHandles.handleslock));
  LIST_INSERT_HEAD(&(cur_proc->mailboxHandles.mailbox_handles_list), mbh);
  release_kspinlock(&(cur_proc->mailboxHandles.handleslock));

  return ((uint32)mbh & MSB_ZERO);

}

int sys_ipc_disconnect(uint32 mailboxHandle)
{
  struct Env* cur_proc = get_cpu_proc();

  if (cur_proc == NULL || mailboxHandle == 0) {
    return E_MB_INV_REQUEST;
  }

  struct MailboxHandle* mbh = ((struct MailboxHandle*) (mailboxHandle | MSB_ONE));

  struct Mailbox* curr = NULL;
  int s = ipc_get_mailbox(mailboxHandle, &curr, MB_SENDER);

  if (s != 0) {
    s = ipc_get_mailbox(mailboxHandle, &curr, MB_RECEIVER);
  }

  if (s != 0) {
    return s;
  }

  if (curr == NULL) {
    return E_MB_NOT_EXIST;
  }

  uint8 ct = mbh->connectionType;

  if ((ct != MB_RECEIVER && ct != MB_SENDER) || (curr->ownerID == cur_proc->env_id)) {
    return E_MB_INV_REQUEST;
  }

  bool found = 0;
  acquire_kspinlock(&curr->lk);
  if (ct == MB_SENDER) {
    for (int i = 0; i < MB_MAX_SENDERS; i++) {
      if (cur_proc->env_id == curr->senders[i]) {
        curr->senders[i] = 0;
        found = 1;
        break;
      }
    }
  } else if (ct == MB_RECEIVER) {
    for (int i = 0; i < MB_MAX_RECEIVERS; i++) {
      if (cur_proc->env_id == curr->receivers[i]) {
        curr->receivers[i] = 0;
        found = 1;
        break;
      }
    }
  } 
  release_kspinlock(&curr->lk);

  if (found == 0) {
    return E_MB_INV_REQUEST;
  }

  acquire_kspinlock(&(cur_proc->mailboxHandles.handleslock));
  LIST_REMOVE(&(cur_proc->mailboxHandles.mailbox_handles_list), mbh);
  release_kspinlock(&(cur_proc->mailboxHandles.handleslock));

  free_mailbox_handle(cur_proc, mbh);

  return 0;
}

int sys_ipc_broadcast(uint32 destMailboxHandle, struct Message *msg)
{
  struct Env* cur_proc = get_cpu_proc();

  if (cur_proc == NULL || msg == NULL) {
    return E_MB_INV_REQUEST;
  }

  if (msg->type == MSG_DATA && (msg->length == 0 || msg->length > MSG_MAX_SIZE)) {
    return E_MB_OPER_FAILED;
  } 


  struct Mailbox* curr;
  int s = ipc_get_mailbox(destMailboxHandle, &curr, MB_SENDER);

  if (s != 0) {
    return s;
  }

  if (curr == NULL) {
    return E_MB_NOT_EXIST;
  }

  int cnt = 0;
  int lol[MB_MAX_RECEIVERS];

  acquire_kspinlock(&curr->lk);
  for (int i = 0; i < MB_MAX_RECEIVERS; i++) {
    lol[i] = curr->receivers[i];
  }
  release_kspinlock(&curr->lk);

  for (int i = 0; i < MB_MAX_RECEIVERS; i++) {
    if (lol[i] == 0) {
      continue;
    }
    struct Env* it = NULL;
    int x = envid2env(lol[i], &it, 0);

    if (x != 0 || it == NULL || it->myMailBox == NULL) {
      cnt++;
      continue;
    }

    struct Message* kmsg = alloc_block(sizeof(struct Message));

    if (kmsg == NULL) {
      cnt++;
      continue;
    }

    acquire_kspinlock(&(it->myMailBox->lk));

    if (it->myMailBox->msgsCnt >= it->myMailBox->msgsMaxCnt) {
      release_kspinlock(&(it->myMailBox->lk));
      free_block(kmsg);
      cnt++;
      continue;
    }
    kmsg->senderID = cur_proc->env_id;
    kmsg->receiverID = it->env_id;
    kmsg->type = msg->type;
    kmsg->length = 0;

    if (kmsg->type == MSG_DATA) {
      kmsg->length = msg->length;
      for (int j = 0; j < msg->length; j++) {
        kmsg->data[j] = msg->data[j];
      }
    } 

    LIST_INSERT_TAIL(&(it->myMailBox->messages), kmsg);
    it->myMailBox->msgsCnt++;
    release_kspinlock(&(it->myMailBox->lk));
    wakeup_one(&(it->myMailBox->blockedReceivers));

  }

  return cnt;
}
