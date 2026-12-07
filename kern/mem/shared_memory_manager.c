#include <inc/memlayout.h>
#include "shared_memory_manager.h"

#include <inc/mmu.h>
#include <inc/error.h>
#include <inc/string.h>
#include <inc/assert.h>
#include <inc/queue.h>
#include <inc/syscall.h>
#include <inc/environment_definitions.h>
#include <kern/cpu/cpu.h>
#include <kern/proc/user_environment.h>
#include "kheap.h"
#include "memory_manager.h"

void free_share(struct Share* ptrShare);
struct Share* alloc_share(int32 ownerID, char* shareName, uint32 size, uint8 isWritable);

/************************************************************************************/
//==================================================================================//
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [0] GIVEN FUNCTIONS
//===========================
// [1] INITIALIZE SHARES:
//===========================
//Initialize the list and the corresponding lock
void sharing_init()
{
#if USE_KHEAP
	LIST_INIT(&AllShares.shares_list) ;
	init_kspinlock(&AllShares.shareslock, "shares lock");
	//init_sleeplock(&AllShares.sharessleeplock, "shares sleep lock");
#else
	panic("not handled when KERN HEAP is disabled");
#endif
}
//===========================
// [2] Allocate ShareHandle:
//===========================
//Allocate ShareHandle object from the local storage of the given env
//Return:
//	a) if found: new ShareHandle object
//	b) else: NULL
struct ShareHandle* allocate_share_handle(struct Env* e)
{
	struct ShareHandle* handle = LIST_FIRST(&(e->__fshl__));
	if (handle == NULL) return NULL;
	LIST_REMOVE(&(e->__fshl__), handle);
	return handle;
}
//===========================
// [3] Free ShareHandle:
//===========================
//Free ShareHandle object by adding it to the local storage of the given env
void free_share_handle(struct Env* e, struct ShareHandle* shareHandle)
{
	if (shareHandle == NULL) return ;
	memset(shareHandle, 0, sizeof(struct ShareHandle));
	LIST_INSERT_HEAD(&(e->__fshl__), shareHandle);
}
//=========================
// [4] Find Share Object:
//=========================
//Search for the given shared object in the "shareHandles" of the owner env
//Return:
//	a) if found: ID of the shared object
//	b) else: E_SHARED_MEM_NOT_EXISTS
int find_share(int32 ownerID, char* name)
{
#if USE_KHEAP
	struct Env* ownerEnv;
	envid2env(ownerID, &ownerEnv, 0);

	int ret = E_SHARED_MEM_NOT_EXISTS;
	struct ShareHandle* shrHandle = NULL;
	acquire_kspinlock(&(ownerEnv->shareHandles.handleslock));
	{
		LIST_FOREACH(shrHandle, &(ownerEnv->shareHandles.share_handles_list), ShareHandle)
		{
			//cprintf("shared var name = %s compared with %s\n", name, shr->name);
			if(strcmp(name, shrHandle->name)==0)
			{
				//cprintf("%s found\n", name);
				ret = shrHandle->ID;
				break;
			}
		}
	}
	release_kspinlock(&(ownerEnv->shareHandles.handleslock));
	return ret;
#else
	panic("not handled when KERN HEAP is disabled");
#endif
}
/************************************************************************************/


//==================================================================================//
//============================ REQUIRED FUNCTIONS ==================================//
//==================================================================================//

//=====================================
// [1] Alloc & Initialize Share Object:
//=====================================
//Allocates a new shared object and initialize its member
//It dynamically creates the "framesStorage"
//Return: allocatedObject (pointer to struct Share) passed by reference
struct Share* alloc_share(int32 ownerID, char* shareName, uint32 size, uint8 isWritable)
{
	void* shareAdd = kmalloc(sizeof(struct Share));
	struct Share* curshare = ((struct Share*) shareAdd);
	if(curshare == NULL) return NULL;
	strncpy(curshare->name, shareName, NAMELEN-1);
	curshare->name[NAMELEN-1] = '\0';
	curshare->ownerID = ownerID;
	curshare->size = size;
	curshare->isWritable = isWritable;
	curshare->references = 1;
	uint32 va = (uint32)shareAdd;
	curshare->ID = va&0x7FFFFFFF;
	curshare->handle = NULL;
	size = ROUNDUP(size, PAGE_SIZE);
	uint32 sz = sizeof(struct FrameInfo*);
	uint32 num = size/PAGE_SIZE;
	struct FrameInfo** curStore = kmalloc(num*sz);
	if(curStore == NULL){
		kfree(curshare);
		return NULL;
	}
	curshare->framesStorage = curStore;
	memset(curshare->framesStorage, 0, num*sz);
	return curshare;
}


//=========================
// [2] Create Share Object:
//=========================
int create_shared_object(int32 ownerID, char* shareName, uint32 size, uint8 isWritable, void* virtual_address)
{
	struct Env* myenv = get_cpu_proc();
	if(find_share(ownerID, shareName) != E_SHARED_MEM_NOT_EXISTS) return E_SHARED_MEM_EXISTS;
	struct Share* curObj = alloc_share(ownerID, shareName, size, isWritable);
	if(curObj == NULL) return E_NO_SHARE;
	struct ShareHandle* curHandle = allocate_share_handle(myenv);
	if(curHandle == NULL){
		kfree(curObj->framesStorage);
		kfree(curObj);
		return E_NO_SHARE_HANDLE;
	}
	curObj->handle = curHandle;
	curHandle->ID = curObj->ID;
	for(uint32 i = 0; i < NAMELEN; i++) curHandle->name[i] = curObj->name[i];
	acquire_kspinlock(&AllShares.shareslock);
	LIST_INSERT_TAIL(&AllShares.shares_list, curObj);
	release_kspinlock(&AllShares.shareslock);
	acquire_kspinlock(&(myenv->shareHandles.handleslock));
	LIST_INSERT_TAIL(&(myenv->shareHandles.share_handles_list), curHandle);
	release_kspinlock(&(myenv->shareHandles.handleslock));
	uint32 va = (uint32)virtual_address;
	size = ROUNDUP(size, PAGE_SIZE);
	size /= PAGE_SIZE;
	for(uint32 i = 0; i < size; i++){
		struct FrameInfo *newframe;
		allocate_frame(&newframe);
		map_frame(myenv->env_page_directory, newframe, va+i*PAGE_SIZE, PERM_WRITEABLE|PERM_USER);
		curObj->framesStorage[i] = newframe;
	}
	return curObj->ID;

}

//==============================
// [3] Get Info of Share Object:
//==============================
int get_share_info(int32 ownerID, char* shareName, int *size)
{

	*size = 0;
	struct Env* curenv;
	int envret = envid2env(ownerID, &curenv, 0);
	if(envret != 0) return E_SHARED_MEM_NOT_EXISTS;
	int ret = find_share(ownerID, shareName);
	if(ret != E_SHARED_MEM_NOT_EXISTS){
		int mask = (ret|0x80000000);
		struct Share *cur = (struct Share*)mask;
		*size = cur->size;
	}
	return ret;
}

//======================
// [4] Get Share Object:
//======================
int get_shared_object(int shareID, void* virtual_address)
{
	struct Env* myenv = get_cpu_proc();
	void* va = (void*)((uint32)shareID|0x80000000);
	struct Share* curShare = (struct Share*) va;
	if(curShare->ID != shareID) return E_SHARED_MEM_NOT_EXISTS;
	int size = curShare->size;
	size = ROUNDUP(size, PAGE_SIZE);
	size /= PAGE_SIZE;
	uint32 curva = (uint32)virtual_address;
	uint32 perm = PERM_USER;
	if(curShare->isWritable) perm |= PERM_WRITEABLE;
	for(uint32 i = 0; i < size; i++){
		map_frame(myenv->env_page_directory, curShare->framesStorage[i], curva+i*PAGE_SIZE, perm);
	}
	acquire_kspinlock(&AllShares.shareslock);
	curShare->references++;
	release_kspinlock(&AllShares.shareslock);
	return 0;
}


//==================================================================================//
//============================== BONUS FUNCTIONS ===================================//
//==================================================================================//
//=========================
// [1] Delete Share Object:
//=========================
//delete the given shared object from the "shares_list"
//it should free its framesStorage and the share object itself
void free_share(struct Share* ptrShare)
{
	acquire_kspinlock(&AllShares.shareslock);
	LIST_REMOVE(&AllShares.shares_list, ptrShare);
	release_kspinlock(&AllShares.shareslock);
	uint32 sz = ptrShare->size;
	sz = ROUNDUP(sz, PAGE_SIZE);
	sz /= PAGE_SIZE;
	for(uint32 i = 0; i < sz; i++){
		free_frame(ptrShare->framesStorage[i]);
	}
	kfree(ptrShare->framesStorage);
	kfree(ptrShare);
}

//=========================
// [2] Free Share Object:
//=========================
int delete_shared_object(struct Env* e, int shareID, void *startVA)
{
	void* va = (void*)((uint32)shareID|0x80000000);
	struct Share* curShare = (struct Share*) va;

	int size = (ROUNDUP(curShare->size, PAGE_SIZE))/PAGE_SIZE;
	acquire_kspinlock(&AllShares.shareslock);
	for (int i = 0; i < size; i++) {
		uint32 x = (uint32)startVA + i * PAGE_SIZE;
		unmap_frame(e->env_page_directory, x);
	}

	curShare->references--;
	release_kspinlock(&AllShares.shareslock);

	if (curShare->references == 0) {
		struct Env* curr = NULL;
		envid2env(curShare->ownerID, &curr, 0);

		if (curr != NULL) {
		  // not sure what to return here?
		  return E_BAD_ENV;
		}

		acquire_kspinlock(&(curr->shareHandles.handleslock));
		LIST_REMOVE(&(curr->shareHandles.share_handles_list),curShare->handle);
		free_share_handle(curr, curShare->handle);
		release_kspinlock(&(curr->shareHandles.handleslock));
		acquire_kspinlock(&AllShares.shareslock);
		free_share(curShare);
		release_kspinlock(&AllShares.shareslock);
	}

	return 0;
}
