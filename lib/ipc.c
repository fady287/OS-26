/*
 * ipc.c
 *
 *  Created on: Sep 28, 2026
 *      Author: HP
 */
#include <inc/syscall.h>
#include <inc/ipc.h>
#include <inc/lib.h>


/********************/
/*User IPC Functions*/
/********************/
int ipc_create_data_message(uint8 *data, uint16 length, struct Message* msg){
    int i = 0;
    if (msg == NULL || data == NULL || length==0 ||length>MSG_MAX_SIZE ) {
        return E_MB_INV_MSG;
    }
    msg->type = MSG_DATA;
    while(i<length){
        msg->data[i] = data[i];
        i++;
    }
    msg->length = length;
    return 0;
}

int ipc_send(uint32 destMailboxHandle,struct Message *msg){
    if(msg==NULL || msg->length>MSG_MAX_SIZE || msg->senderID != sys_getenvid()){
        return E_MB_OPER_FAILED;
    }
    if(sys_ipc_send(destMailboxHandle, msg) != 0){
        panic("Error");
    }
    return 0;
}

int ipc_receive(uint32 srcMailboxHandle,struct Message *msg){
        if(msg==NULL || msg->length>MSG_MAX_SIZE || (msg->receiverID != sys_getenvid() && msg->receiverID != UINT_MAX)){
        return E_MB_OPER_FAILED;
    }
    if(sys_ipc_receive(srcMailboxHandle,msg)!=0){
        panic("Error");
    }
    return 0;

}

int ipc_broadcast(uint32 destMailboxHandle, struct Message *msg)
{
  int ret;

  if (msg == NULL || msg->senderID != sys_getenvid() || msg->receiverID != UINT_MAX)
    return E_MB_OPER_FAILED;

  if (msg->type == MSG_DATA && (msg->length == 0 || msg->length > MSG_MAX_SIZE))
    return E_MB_OPER_FAILED;

  ret = sys_ipc_broadcast(destMailboxHandle, msg);
  if (ret < 0)
    return E_MB_OPER_FAILED;

  return 0;
}

/******************************************************************************/
int ipc_create_mailbox(char *mailboxName)
{
  int ret;

  /* 1. If env list of handles is full, print error and fail. */
  if (LIST_SIZE(&(myEnv->mailboxHandles.mailbox_handles_list)) == MB_MAX_HANDLES)
  {
    cprintf_colored(TEXT_ERROR_CLR, "[%d] run out of mailbox handles! can't create more\n", myEnv->env_id);
    return E_MB_OPER_FAILED;
  }

  /* 2. Call sys_ipc_create_mailbox(). */
  ret = sys_ipc_create_mailbox(mailboxName);

  /* 3. Negative -> failure; otherwise ret IS the mailbox handle. */
  if (ret < 0)
    return E_MB_OPER_FAILED;
  return ret;
}

int ipc_delete_mailbox(uint32 mailboxHandle)
{
  int ret = sys_ipc_delete_mailbox(mailboxHandle);

  if (ret < 0)
    return E_MB_OPER_FAILED;
  return 0;
}

int ipc_connect(uint32 ownerID, char *mailboxName, uint8 connectType)
{
  int ret;

  /* 1. The owner cannot connect to its own mailbox. */
  if (connectType == MB_OWNER)
  {
    cprintf_colored(TEXT_ERROR_CLR, "[%d] is already the owner of %s mailbox! can't connect to it\n", myEnv->env_id, mailboxName);
    return E_MB_OPER_FAILED;
  }

  /* 2. If env list of handles is full, print error and fail. */
  if (LIST_SIZE(&(myEnv->mailboxHandles.mailbox_handles_list)) == MB_MAX_HANDLES)
  {
    cprintf_colored(TEXT_ERROR_CLR, "[%d] run out of mailbox handles! can't connect more\n", myEnv->env_id);
    return E_MB_OPER_FAILED;
  }

  /* 3. Call sys_ipc_connect(). */
  ret = sys_ipc_connect(ownerID, mailboxName, connectType);

  /* 4. Negative -> failure; otherwise ret IS the mailbox handle. */
  if (ret < 0)
    return E_MB_OPER_FAILED;
  return ret;
}

int ipc_disconnect(uint32 mailboxHandle)
{
  int ret = sys_ipc_disconnect(mailboxHandle);

  if (ret < 0)
    return E_MB_OPER_FAILED;
  return 0;
}
/******************************************************************************/

/***********************/
/*User IPC System Calls*/
/***********************/
int sys_ipc_connect(uint32 ownerID, char *mailboxName, uint8 type)
{
  return syscall(SYS_ipc_connect, ownerID, (uint32)mailboxName, (uint32)type, 0, 0);
}
int sys_ipc_disconnect(uint32 mailboxHandle)
{
  return syscall(SYS_ipc_disconnect, mailboxHandle, 0, 0, 0, 0);
}
int sys_ipc_create_mailbox(char *mailboxName)
{
  return syscall(SYS_ipc_create_mailbox, (uint32)mailboxName, 0, 0, 0, 0);
}
int sys_ipc_delete_mailbox(uint32 mailboxHandle)
{
  return syscall(SYS_ipc_delete_mailbox, mailboxHandle, 0, 0, 0, 0);
}
int sys_ipc_send(uint32 destMailboxHandle, struct Message *msg)
{
  return syscall(SYS_ipc_send, destMailboxHandle, (uint32)msg, 0, 0, 0);
}
int sys_ipc_receive(uint32 srcMailboxHandle, struct Message *msg)
{
  return syscall(SYS_ipc_receive, srcMailboxHandle, (uint32)msg, 0, 0, 0);
}
int sys_ipc_broadcast(uint32 destMailboxHandle, struct Message *msg)
{
  return syscall(SYS_ipc_broadcast, destMailboxHandle, (uint32)msg, 0, 0, 0);
}
