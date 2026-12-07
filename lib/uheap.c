#include <inc/lib.h>

#define UMAXXING USER_HEAP_MAX

uint32 UFirstGap = UMAXXING;
uint32 ULastGap  = UMAXXING;
uint32 unext[NUM_OF_UHEAP_PAGES+5];
uint32 uprev[NUM_OF_UHEAP_PAGES+5];
uint32 usz[NUM_OF_UHEAP_PAGES+5];
uint32 ubuddy_system_block[NUM_OF_UHEAP_PAGES+5];
int32 Shared_ID[NUM_OF_UHEAP_PAGES+5];

/************************************************************************************/
//==================================================================================//
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
	if(__firstTimeFlag)
	{
		buddy_init();
		uheapPlaceStrategy = sys_get_uheap_strategy();
		uheapPageAllocStart = USER_HEAP_START;
		uheapPageAllocBreak = USER_HEAP_START;
		__firstTimeFlag = 0;
	}
}
/************************************************************************************/

uint32 ugetindex(void *va){
	uint32 add = (uint32)va;
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
	return index;
}

uint32 ugetaddr(uint32 index)
{
    return USER_HEAP_START + index * PAGE_SIZE;
}

void uremgap(uint32 curgap)
{
    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = uprev[curgap];
    else
        ULastGap = uprev[curgap];

    if (uprev[curgap] != UMAXXING)
        unext[uprev[curgap]] = unext[curgap];
    else
        UFirstGap = unext[curgap];

    unext[curgap] = UMAXXING;
    uprev[curgap] = UMAXXING;
}

void uaddgap(uint32 idxafter, uint32 curgap)
{
    uprev[curgap] = idxafter;

    if (idxafter == UMAXXING)
    {
        unext[curgap] = UFirstGap;
        UFirstGap = curgap;
    }
    else
    {
        unext[curgap] = unext[idxafter];
        unext[idxafter] = curgap;
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
}
//==================================================================================//
//============================ REQUIRED FUNCTIONS ==================================//
//==================================================================================//


/**************************************************/
/* BLOCK ALLOCATOR */
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
	void* va = malloc(PAGE_SIZE);
	if(va == NULL) return NULL;
	uint32 index = ugetindex(va);
	ubuddy_system_block[index] = 1;
	return va;
}
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
	va = (void*)ROUNDDOWN((uint32)va, PAGE_SIZE);
	uint32 index = ugetindex(va);
	ubuddy_system_block[index] = 0;
	free(va);
}

/**************************************************/
/* PAGE ALLOCATOR */
/**************************************************/
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
	if (size == 0) return NULL ;
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	size = ROUNDUP(size, PAGE_SIZE);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
	{
		if(usz[cur] == size){
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
		uint32 ret = ugetaddr(mx);
		uint32 newsz = usz[mx]-size;
		uint32 newadd = mx+size/PAGE_SIZE;
		uint32 prv = uprev[mx];
		uremgap(mx);
		usz[mx] = size;
		usz[newadd] = newsz;
		uaddgap(prv, newadd);
		sys_allocate_user_mem(ret, size);
		return (void*)ret;
	}
	else if(mx != UMAXXING && usz[mx] == size){
		uint32 ret = ugetaddr(mx);
		uremgap(mx);
		usz[mx] = size;
		sys_allocate_user_mem(ret, size);
		return (void*)ret;
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
		uint32 ret = uheapPageAllocBreak;
		uint32 index = ugetindex((void*)ret);
		usz[index] = size;
		uheapPageAllocBreak += size;
		sys_allocate_user_mem(ret, size);
		return (void*)ret;
	}
}

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
	uint32 index = ugetindex((void*)va);
	if(ubuddy_system_block[index]){
		free_block(virtual_address);
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
		if(forcur < cur) insertidx = forcur;
		else break;
	}
	uaddgap(insertidx, cur);
	uint32 nxt = unext[cur];
	uint32 prv = uprev[cur];
	if(nxt != UMAXXING){
		if(cur+usz[cur]/PAGE_SIZE == nxt){
			usz[cur] += usz[nxt];
			usz[nxt] = 0;
			uremgap(nxt);
		}
	}
	if(prv != UMAXXING){
		if(prv+usz[prv]/PAGE_SIZE == cur){
			usz[prv] += usz[cur];
			usz[cur] = 0;
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
	if (size == 0) return NULL ;
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
	void* va = malloc(sz);
	if(va == NULL) return NULL;
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
	if(ret<=0){
		free(va);
		return NULL;
	}
	Shared_ID[ugetindex(va)]=ret;
	return va;
}

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
	//==============================================================
	int size = 0;
	int id = sys_get_share_info(ownerEnvID, sharedVarName, &size);
	if(id<=0) return NULL;
	size = ROUNDUP(size, PAGE_SIZE);
	void* va = malloc(size);
	if(va == NULL) return NULL;
	int ret = sys_get_shared_object(id, va);
	if(ret){
		free(va);
		return NULL;
	}
	Shared_ID[ugetindex(va)]=id;
	return va;
}


//==================================================================================//
//============================== BONUS FUNCTIONS ===================================//
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
	uint32 i = ugetindex(virtual_address);
	uint32 id = Shared_ID[i];
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
	Shared_ID[i]=0;
	free(virtual_address);
}
