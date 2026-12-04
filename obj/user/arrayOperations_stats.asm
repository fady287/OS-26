
obj/user/arrayOperations_stats:     file format elf32-i386


Disassembly of section .text:

00800020 <_start>:
// starts us running when we are initially loaded into a new environment.
.text
.globl _start
_start:
	// See if we were started with arguments on the stack
	mov $0, %eax
  800020:	b8 00 00 00 00       	mov    $0x0,%eax
	cmpl $USTACKTOP, %esp
  800025:	81 fc 00 e0 bf ee    	cmp    $0xeebfe000,%esp
	jne args_exist
  80002b:	75 04                	jne    800031 <args_exist>

	// If not, push dummy argc/argv arguments.
	// This happens when we are loaded by the kernel,
	// because the kernel does not know about passing arguments.
	pushl $0
  80002d:	6a 00                	push   $0x0
	pushl $0
  80002f:	6a 00                	push   $0x0

00800031 <args_exist>:

args_exist:
	call libmain
  800031:	e8 4b 0a 00 00       	call   800a81 <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <Swap>:
void InitializeDescending(int *Elements, int NumOfElements);
void InitializeSemiRandom(int *Elements, int NumOfElements);
uint32 CheckSorted(int *Elements, int NumOfElements);

void Swap(int *Elements, int First, int Second)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	83 ec 10             	sub    $0x10,%esp
	int Tmp = Elements[First] ;
  80003e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800041:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800048:	8b 45 08             	mov    0x8(%ebp),%eax
  80004b:	01 d0                	add    %edx,%eax
  80004d:	8b 00                	mov    (%eax),%eax
  80004f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	Elements[First] = Elements[Second] ;
  800052:	8b 45 0c             	mov    0xc(%ebp),%eax
  800055:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80005c:	8b 45 08             	mov    0x8(%ebp),%eax
  80005f:	01 c2                	add    %eax,%edx
  800061:	8b 45 10             	mov    0x10(%ebp),%eax
  800064:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80006b:	8b 45 08             	mov    0x8(%ebp),%eax
  80006e:	01 c8                	add    %ecx,%eax
  800070:	8b 00                	mov    (%eax),%eax
  800072:	89 02                	mov    %eax,(%edx)
	Elements[Second] = Tmp ;
  800074:	8b 45 10             	mov    0x10(%ebp),%eax
  800077:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80007e:	8b 45 08             	mov    0x8(%ebp),%eax
  800081:	01 c2                	add    %eax,%edx
  800083:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800086:	89 02                	mov    %eax,(%edx)
}
  800088:	90                   	nop
  800089:	c9                   	leave  
  80008a:	c3                   	ret    

0080008b <InitializeAscending>:

void InitializeAscending(int *Elements, int NumOfElements)
{
  80008b:	55                   	push   %ebp
  80008c:	89 e5                	mov    %esp,%ebp
  80008e:	83 ec 10             	sub    $0x10,%esp
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  800091:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800098:	eb 17                	jmp    8000b1 <InitializeAscending+0x26>
	{
		(Elements)[i] = i ;
  80009a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80009d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8000a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8000a7:	01 c2                	add    %eax,%edx
  8000a9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8000ac:	89 02                	mov    %eax,(%edx)
}

void InitializeAscending(int *Elements, int NumOfElements)
{
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  8000ae:	ff 45 fc             	incl   -0x4(%ebp)
  8000b1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8000b4:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8000b7:	7c e1                	jl     80009a <InitializeAscending+0xf>
	{
		(Elements)[i] = i ;
	}
}
  8000b9:	90                   	nop
  8000ba:	c9                   	leave  
  8000bb:	c3                   	ret    

008000bc <InitializeDescending>:

void InitializeDescending(int *Elements, int NumOfElements)
{
  8000bc:	55                   	push   %ebp
  8000bd:	89 e5                	mov    %esp,%ebp
  8000bf:	83 ec 10             	sub    $0x10,%esp
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  8000c2:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8000c9:	eb 1b                	jmp    8000e6 <InitializeDescending+0x2a>
	{
		Elements[i] = NumOfElements - i - 1 ;
  8000cb:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8000ce:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8000d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8000d8:	01 c2                	add    %eax,%edx
  8000da:	8b 45 0c             	mov    0xc(%ebp),%eax
  8000dd:	2b 45 fc             	sub    -0x4(%ebp),%eax
  8000e0:	48                   	dec    %eax
  8000e1:	89 02                	mov    %eax,(%edx)
}

void InitializeDescending(int *Elements, int NumOfElements)
{
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  8000e3:	ff 45 fc             	incl   -0x4(%ebp)
  8000e6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8000e9:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8000ec:	7c dd                	jl     8000cb <InitializeDescending+0xf>
	{
		Elements[i] = NumOfElements - i - 1 ;
	}

}
  8000ee:	90                   	nop
  8000ef:	c9                   	leave  
  8000f0:	c3                   	ret    

008000f1 <InitializeSemiRandom>:

void InitializeSemiRandom(int *Elements, int NumOfElements)
{
  8000f1:	55                   	push   %ebp
  8000f2:	89 e5                	mov    %esp,%ebp
  8000f4:	83 ec 10             	sub    $0x10,%esp
	int i ;
	int Repetition = NumOfElements / 3 ;
  8000f7:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8000fa:	b8 56 55 55 55       	mov    $0x55555556,%eax
  8000ff:	f7 e9                	imul   %ecx
  800101:	c1 f9 1f             	sar    $0x1f,%ecx
  800104:	89 d0                	mov    %edx,%eax
  800106:	29 c8                	sub    %ecx,%eax
  800108:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0 ; i < NumOfElements ; i++)
  80010b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800112:	eb 1e                	jmp    800132 <InitializeSemiRandom+0x41>
	{
		Elements[i] = i % Repetition ;
  800114:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800117:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80011e:	8b 45 08             	mov    0x8(%ebp),%eax
  800121:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  800124:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800127:	99                   	cltd   
  800128:	f7 7d f8             	idivl  -0x8(%ebp)
  80012b:	89 d0                	mov    %edx,%eax
  80012d:	89 01                	mov    %eax,(%ecx)

void InitializeSemiRandom(int *Elements, int NumOfElements)
{
	int i ;
	int Repetition = NumOfElements / 3 ;
	for (i = 0 ; i < NumOfElements ; i++)
  80012f:	ff 45 fc             	incl   -0x4(%ebp)
  800132:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800135:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800138:	7c da                	jl     800114 <InitializeSemiRandom+0x23>
	{
		Elements[i] = i % Repetition ;
		//cprintf("Elements[%d] = %d\n",i, Elements[i]);
	}

}
  80013a:	90                   	nop
  80013b:	c9                   	leave  
  80013c:	c3                   	ret    

0080013d <PrintElements>:
void PrintElements(int *Elements, int NumOfElements)
{
  80013d:	55                   	push   %ebp
  80013e:	89 e5                	mov    %esp,%ebp
  800140:	83 ec 18             	sub    $0x18,%esp
	int i ;
	int NumsPerLine = 20 ;
  800143:	c7 45 f0 14 00 00 00 	movl   $0x14,-0x10(%ebp)
	for (i = 0 ; i < NumOfElements-1 ; i++)
  80014a:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800151:	eb 42                	jmp    800195 <PrintElements+0x58>
	{
		if (i%NumsPerLine == 0)
  800153:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800156:	99                   	cltd   
  800157:	f7 7d f0             	idivl  -0x10(%ebp)
  80015a:	89 d0                	mov    %edx,%eax
  80015c:	85 c0                	test   %eax,%eax
  80015e:	75 10                	jne    800170 <PrintElements+0x33>
			cprintf("\n");
  800160:	83 ec 0c             	sub    $0xc,%esp
  800163:	68 80 3b 80 00       	push   $0x803b80
  800168:	e8 5f 0e 00 00       	call   800fcc <cprintf>
  80016d:	83 c4 10             	add    $0x10,%esp
		cprintf("%d, ",Elements[i]);
  800170:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800173:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80017a:	8b 45 08             	mov    0x8(%ebp),%eax
  80017d:	01 d0                	add    %edx,%eax
  80017f:	8b 00                	mov    (%eax),%eax
  800181:	83 ec 08             	sub    $0x8,%esp
  800184:	50                   	push   %eax
  800185:	68 82 3b 80 00       	push   $0x803b82
  80018a:	e8 3d 0e 00 00       	call   800fcc <cprintf>
  80018f:	83 c4 10             	add    $0x10,%esp
}
void PrintElements(int *Elements, int NumOfElements)
{
	int i ;
	int NumsPerLine = 20 ;
	for (i = 0 ; i < NumOfElements-1 ; i++)
  800192:	ff 45 f4             	incl   -0xc(%ebp)
  800195:	8b 45 0c             	mov    0xc(%ebp),%eax
  800198:	48                   	dec    %eax
  800199:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80019c:	7f b5                	jg     800153 <PrintElements+0x16>
	{
		if (i%NumsPerLine == 0)
			cprintf("\n");
		cprintf("%d, ",Elements[i]);
	}
	cprintf("%d\n",Elements[i]);
  80019e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8001a1:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8001a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8001ab:	01 d0                	add    %edx,%eax
  8001ad:	8b 00                	mov    (%eax),%eax
  8001af:	83 ec 08             	sub    $0x8,%esp
  8001b2:	50                   	push   %eax
  8001b3:	68 87 3b 80 00       	push   $0x803b87
  8001b8:	e8 0f 0e 00 00       	call   800fcc <cprintf>
  8001bd:	83 c4 10             	add    $0x10,%esp

}
  8001c0:	90                   	nop
  8001c1:	c9                   	leave  
  8001c2:	c3                   	ret    

008001c3 <CheckSorted>:

uint32 CheckSorted(int *Elements, int NumOfElements)
{
  8001c3:	55                   	push   %ebp
  8001c4:	89 e5                	mov    %esp,%ebp
  8001c6:	83 ec 10             	sub    $0x10,%esp
	uint32 Sorted = 1 ;
  8001c9:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
	int i ;
	for (i = 0 ; i < NumOfElements - 1; i++)
  8001d0:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8001d7:	eb 33                	jmp    80020c <CheckSorted+0x49>
	{
		if (Elements[i] > Elements[i+1])
  8001d9:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8001dc:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8001e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8001e6:	01 d0                	add    %edx,%eax
  8001e8:	8b 10                	mov    (%eax),%edx
  8001ea:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8001ed:	40                   	inc    %eax
  8001ee:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8001f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8001f8:	01 c8                	add    %ecx,%eax
  8001fa:	8b 00                	mov    (%eax),%eax
  8001fc:	39 c2                	cmp    %eax,%edx
  8001fe:	7e 09                	jle    800209 <CheckSorted+0x46>
		{
			Sorted = 0 ;
  800200:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
			break;
  800207:	eb 0c                	jmp    800215 <CheckSorted+0x52>

uint32 CheckSorted(int *Elements, int NumOfElements)
{
	uint32 Sorted = 1 ;
	int i ;
	for (i = 0 ; i < NumOfElements - 1; i++)
  800209:	ff 45 f8             	incl   -0x8(%ebp)
  80020c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80020f:	48                   	dec    %eax
  800210:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800213:	7f c4                	jg     8001d9 <CheckSorted+0x16>
		{
			Sorted = 0 ;
			break;
		}
	}
	return Sorted ;
  800215:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800218:	c9                   	leave  
  800219:	c3                   	ret    

0080021a <_main>:
void ArrayStats(int *Elements, int NumOfElements, int64 *mean, int64 *var, int *min, int *max, int *med);
int KthElement(int *Elements, int NumOfElements, int k);
int QSort(int *Elements,int NumOfElements, int startIndex, int finalIndex, int kIndex);

void _main(void)
{
  80021a:	55                   	push   %ebp
  80021b:	89 e5                	mov    %esp,%ebp
  80021d:	81 ec a8 01 00 00    	sub    $0x1a8,%esp
	int32 envID = sys_getenvid();
  800223:	e8 30 27 00 00       	call   802958 <sys_getenvid>
  800228:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int32 parentenvID = sys_getparentenvid();
  80022b:	e8 5a 27 00 00       	call   80298a <sys_getparentenvid>
  800230:	89 45 ec             	mov    %eax,-0x14(%ebp)
	char parentid[20] ;
	ltostr(parentenvID, parentid);
  800233:	83 ec 08             	sub    $0x8,%esp
  800236:	8d 45 a8             	lea    -0x58(%ebp),%eax
  800239:	50                   	push   %eax
  80023a:	ff 75 ec             	pushl  -0x14(%ebp)
  80023d:	e8 b8 19 00 00       	call   801bfa <ltostr>
  800242:	83 c4 10             	add    $0x10,%esp
#elif CONC_PRIMITIVE == USE_USER_SEMAPHORE
	struct semaphore ready = get_semaphore(parentenvID, "Ready");
	struct semaphore finished = get_semaphore(parentenvID, "Finished");
#elif CONC_PRIMITIVE == USE_MAILBOX
	//Connect to Ready MB
	int readyHandle = ipc_connect(myEnv->env_parent_id, "ready", MB_RECEIVER);
  800245:	a1 20 50 80 00       	mov    0x805020,%eax
  80024a:	8b 40 0c             	mov    0xc(%eax),%eax
  80024d:	83 ec 04             	sub    $0x4,%esp
  800250:	6a 03                	push   $0x3
  800252:	68 8b 3b 80 00       	push   $0x803b8b
  800257:	50                   	push   %eax
  800258:	e8 a6 33 00 00       	call   803603 <ipc_connect>
  80025d:	83 c4 10             	add    $0x10,%esp
  800260:	89 45 e8             	mov    %eax,-0x18(%ebp)
	assert(readyHandle >= 0);
  800263:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  800267:	79 16                	jns    80027f <_main+0x65>
  800269:	68 91 3b 80 00       	push   $0x803b91
  80026e:	68 a2 3b 80 00       	push   $0x803ba2
  800273:	6a 19                	push   $0x19
  800275:	68 b7 3b 80 00       	push   $0x803bb7
  80027a:	e8 7f 0a 00 00       	call   800cfe <_panic>
	//Acknowledge connection
	struct Message nullMsg ; nullMsg.type = MSG_NULL;
  80027f:	c6 85 1d ff ff ff 02 	movb   $0x2,-0xe3(%ebp)
	nullMsg.senderID = myEnv->env_id; nullMsg.receiverID = myEnv->env_parent_id;
  800286:	a1 20 50 80 00       	mov    0x805020,%eax
  80028b:	8b 40 08             	mov    0x8(%eax),%eax
  80028e:	89 85 15 ff ff ff    	mov    %eax,-0xeb(%ebp)
  800294:	a1 20 50 80 00       	mov    0x805020,%eax
  800299:	8b 40 0c             	mov    0xc(%eax),%eax
  80029c:	89 85 19 ff ff ff    	mov    %eax,-0xe7(%ebp)
	ipc_send(0, &nullMsg);
  8002a2:	83 ec 08             	sub    $0x8,%esp
  8002a5:	8d 85 15 ff ff ff    	lea    -0xeb(%ebp),%eax
  8002ab:	50                   	push   %eax
  8002ac:	6a 00                	push   $0x0
  8002ae:	e8 6c 31 00 00       	call   80341f <ipc_send>
  8002b3:	83 c4 10             	add    $0x10,%esp
	sys_utilities(waitCmd1, 0);
#elif CONC_PRIMITIVE == USE_USER_SEMAPHORE
	wait_semaphore(ready);
#elif CONC_PRIMITIVE == USE_MAILBOX
	struct Message msg;
	msg.receiverID = UINT_MAX;
  8002b6:	c7 85 86 fe ff ff ff 	movl   $0xffffffff,-0x17a(%ebp)
  8002bd:	ff ff ff 
	ret = ipc_receive(0, &msg);
  8002c0:	83 ec 08             	sub    $0x8,%esp
  8002c3:	8d 85 82 fe ff ff    	lea    -0x17e(%ebp),%eax
  8002c9:	50                   	push   %eax
  8002ca:	6a 00                	push   $0x0
  8002cc:	e8 b3 31 00 00       	call   803484 <ipc_receive>
  8002d1:	83 c4 10             	add    $0x10,%esp
  8002d4:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	assert(ret == 0);
  8002d7:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8002db:	74 16                	je     8002f3 <_main+0xd9>
  8002dd:	68 d4 3b 80 00       	push   $0x803bd4
  8002e2:	68 a2 3b 80 00       	push   $0x803ba2
  8002e7:	6a 2a                	push   $0x2a
  8002e9:	68 b7 3b 80 00       	push   $0x803bb7
  8002ee:	e8 0b 0a 00 00       	call   800cfe <_panic>
#endif

	/*[3] GET SHARED VARs*/
	//Get the cons_mutex ownerID
	int* consMutexOwnerID = sget(parentenvID, "cons_mutex ownerID") ;
  8002f3:	83 ec 08             	sub    $0x8,%esp
  8002f6:	68 dd 3b 80 00       	push   $0x803bdd
  8002fb:	ff 75 ec             	pushl  -0x14(%ebp)
  8002fe:	e8 c5 22 00 00       	call   8025c8 <sget>
  800303:	83 c4 10             	add    $0x10,%esp
  800306:	89 45 e0             	mov    %eax,-0x20(%ebp)
	assert(*consMutexOwnerID == myEnv->env_parent_id);
  800309:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80030c:	8b 10                	mov    (%eax),%edx
  80030e:	a1 20 50 80 00       	mov    0x805020,%eax
  800313:	8b 40 0c             	mov    0xc(%eax),%eax
  800316:	39 c2                	cmp    %eax,%edx
  800318:	74 16                	je     800330 <_main+0x116>
  80031a:	68 f0 3b 80 00       	push   $0x803bf0
  80031f:	68 a2 3b 80 00       	push   $0x803ba2
  800324:	6a 30                	push   $0x30
  800326:	68 b7 3b 80 00       	push   $0x803bb7
  80032b:	e8 ce 09 00 00       	call   800cfe <_panic>
#if CONC_PRIMITIVE == USE_KERN_SEMAPHORE
#elif CONC_PRIMITIVE == USE_USER_SEMAPHORE
	struct semaphore cons_mutex = get_semaphore(*consMutexOwnerID, "Console Mutex");
#elif CONC_PRIMITIVE == USE_MAILBOX
	//Connect to Console Mutex MB
	int consMutexHandle = ipc_connect(myEnv->env_parent_id, "cons_mutex", MB_RECEIVER);
  800330:	a1 20 50 80 00       	mov    0x805020,%eax
  800335:	8b 40 0c             	mov    0xc(%eax),%eax
  800338:	83 ec 04             	sub    $0x4,%esp
  80033b:	6a 03                	push   $0x3
  80033d:	68 1a 3c 80 00       	push   $0x803c1a
  800342:	50                   	push   %eax
  800343:	e8 bb 32 00 00       	call   803603 <ipc_connect>
  800348:	83 c4 10             	add    $0x10,%esp
  80034b:	89 45 dc             	mov    %eax,-0x24(%ebp)
	assert(consMutexHandle >= 0);
  80034e:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800352:	79 16                	jns    80036a <_main+0x150>
  800354:	68 25 3c 80 00       	push   $0x803c25
  800359:	68 a2 3b 80 00       	push   $0x803ba2
  80035e:	6a 37                	push   $0x37
  800360:	68 b7 3b 80 00       	push   $0x803bb7
  800365:	e8 94 09 00 00       	call   800cfe <_panic>
#endif

	//Get the shared array & its size
	int *numOfElements = NULL;
  80036a:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
	int *sharedArray = NULL;
  800371:	c7 45 d4 00 00 00 00 	movl   $0x0,-0x2c(%ebp)
	sharedArray = sget(parentenvID,"arr") ;
  800378:	83 ec 08             	sub    $0x8,%esp
  80037b:	68 3a 3c 80 00       	push   $0x803c3a
  800380:	ff 75 ec             	pushl  -0x14(%ebp)
  800383:	e8 40 22 00 00       	call   8025c8 <sget>
  800388:	83 c4 10             	add    $0x10,%esp
  80038b:	89 45 d4             	mov    %eax,-0x2c(%ebp)
	numOfElements = sget(parentenvID,"arrSize") ;
  80038e:	83 ec 08             	sub    $0x8,%esp
  800391:	68 3e 3c 80 00       	push   $0x803c3e
  800396:	ff 75 ec             	pushl  -0x14(%ebp)
  800399:	e8 2a 22 00 00       	call   8025c8 <sget>
  80039e:	83 c4 10             	add    $0x10,%esp
  8003a1:	89 45 d8             	mov    %eax,-0x28(%ebp)
	int max ;
	int med ;

	//take a copy from the original array
	int *tmpArray;
	tmpArray = smalloc("tmpArr", sizeof(int) * *numOfElements, 0) ;
  8003a4:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8003a7:	8b 00                	mov    (%eax),%eax
  8003a9:	c1 e0 02             	shl    $0x2,%eax
  8003ac:	83 ec 04             	sub    $0x4,%esp
  8003af:	6a 00                	push   $0x0
  8003b1:	50                   	push   %eax
  8003b2:	68 46 3c 80 00       	push   $0x803c46
  8003b7:	e8 62 21 00 00       	call   80251e <smalloc>
  8003bc:	83 c4 10             	add    $0x10,%esp
  8003bf:	89 45 d0             	mov    %eax,-0x30(%ebp)
	int i ;
	for (i = 0 ; i < *numOfElements ; i++)
  8003c2:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8003c9:	eb 25                	jmp    8003f0 <_main+0x1d6>
	{
		tmpArray[i] = sharedArray[i];
  8003cb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8003ce:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8003d5:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8003d8:	01 c2                	add    %eax,%edx
  8003da:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8003dd:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8003e4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8003e7:	01 c8                	add    %ecx,%eax
  8003e9:	8b 00                	mov    (%eax),%eax
  8003eb:	89 02                	mov    %eax,(%edx)

	//take a copy from the original array
	int *tmpArray;
	tmpArray = smalloc("tmpArr", sizeof(int) * *numOfElements, 0) ;
	int i ;
	for (i = 0 ; i < *numOfElements ; i++)
  8003ed:	ff 45 f4             	incl   -0xc(%ebp)
  8003f0:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8003f3:	8b 00                	mov    (%eax),%eax
  8003f5:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8003f8:	7f d1                	jg     8003cb <_main+0x1b1>
	{
		tmpArray[i] = sharedArray[i];
	}

	ArrayStats(tmpArray ,*numOfElements, &mean, &var, &min, &max, &med);
  8003fa:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8003fd:	8b 00                	mov    (%eax),%eax
  8003ff:	83 ec 04             	sub    $0x4,%esp
  800402:	8d 95 64 fe ff ff    	lea    -0x19c(%ebp),%edx
  800408:	52                   	push   %edx
  800409:	8d 95 68 fe ff ff    	lea    -0x198(%ebp),%edx
  80040f:	52                   	push   %edx
  800410:	8d 95 6c fe ff ff    	lea    -0x194(%ebp),%edx
  800416:	52                   	push   %edx
  800417:	8d 95 70 fe ff ff    	lea    -0x190(%ebp),%edx
  80041d:	52                   	push   %edx
  80041e:	8d 95 78 fe ff ff    	lea    -0x188(%ebp),%edx
  800424:	52                   	push   %edx
  800425:	50                   	push   %eax
  800426:	ff 75 d0             	pushl  -0x30(%ebp)
  800429:	e8 6d 04 00 00       	call   80089b <ArrayStats>
  80042e:	83 c4 20             	add    $0x20,%esp
	char waitCmd2[64] = "__KSem@2@Wait";
	sys_utilities(waitCmd2, 0);
#elif CONC_PRIMITIVE == USE_USER_SEMAPHORE
	wait_semaphore(cons_mutex);
#elif CONC_PRIMITIVE == USE_MAILBOX
	msg.receiverID = myEnv->env_id;
  800431:	a1 20 50 80 00       	mov    0x805020,%eax
  800436:	8b 40 08             	mov    0x8(%eax),%eax
  800439:	89 85 86 fe ff ff    	mov    %eax,-0x17a(%ebp)
	ret = ipc_receive(consMutexHandle, &msg);
  80043f:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800442:	83 ec 08             	sub    $0x8,%esp
  800445:	8d 95 82 fe ff ff    	lea    -0x17e(%ebp),%edx
  80044b:	52                   	push   %edx
  80044c:	50                   	push   %eax
  80044d:	e8 32 30 00 00       	call   803484 <ipc_receive>
  800452:	83 c4 10             	add    $0x10,%esp
  800455:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	assert(ret == 0);
  800458:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80045c:	74 16                	je     800474 <_main+0x25a>
  80045e:	68 d4 3b 80 00       	push   $0x803bd4
  800463:	68 a2 3b 80 00       	push   $0x803ba2
  800468:	6a 5a                	push   $0x5a
  80046a:	68 b7 3b 80 00       	push   $0x803bb7
  80046f:	e8 8a 08 00 00       	call   800cfe <_panic>
#endif
	{
		cprintf("Stats Calculations are Finished!!!!\n") ;
  800474:	83 ec 0c             	sub    $0xc,%esp
  800477:	68 50 3c 80 00       	push   $0x803c50
  80047c:	e8 4b 0b 00 00       	call   800fcc <cprintf>
  800481:	83 c4 10             	add    $0x10,%esp
		cprintf("will share the results & notify the master now...\n");
  800484:	83 ec 0c             	sub    $0xc,%esp
  800487:	68 78 3c 80 00       	push   $0x803c78
  80048c:	e8 3b 0b 00 00       	call   800fcc <cprintf>
  800491:	83 c4 10             	add    $0x10,%esp
	char signalCmd1[64] = "__KSem@2@Signal";
	sys_utilities(signalCmd1, 0);
#elif CONC_PRIMITIVE == USE_USER_SEMAPHORE
	signal_semaphore(cons_mutex);
#elif CONC_PRIMITIVE == USE_MAILBOX
	ipc_disconnect(consMutexHandle);
  800494:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800497:	83 ec 0c             	sub    $0xc,%esp
  80049a:	50                   	push   %eax
  80049b:	e8 f4 31 00 00       	call   803694 <ipc_disconnect>
  8004a0:	83 c4 10             	add    $0x10,%esp
	consMutexHandle = ipc_connect(myEnv->env_parent_id, "cons_mutex", MB_SENDER);
  8004a3:	a1 20 50 80 00       	mov    0x805020,%eax
  8004a8:	8b 40 0c             	mov    0xc(%eax),%eax
  8004ab:	83 ec 04             	sub    $0x4,%esp
  8004ae:	6a 02                	push   $0x2
  8004b0:	68 1a 3c 80 00       	push   $0x803c1a
  8004b5:	50                   	push   %eax
  8004b6:	e8 48 31 00 00       	call   803603 <ipc_connect>
  8004bb:	83 c4 10             	add    $0x10,%esp
  8004be:	89 45 dc             	mov    %eax,-0x24(%ebp)
	msg.senderID = myEnv->env_id;
  8004c1:	a1 20 50 80 00       	mov    0x805020,%eax
  8004c6:	8b 40 08             	mov    0x8(%eax),%eax
  8004c9:	89 85 82 fe ff ff    	mov    %eax,-0x17e(%ebp)
	ret = ipc_send(consMutexHandle, &msg);
  8004cf:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8004d2:	83 ec 08             	sub    $0x8,%esp
  8004d5:	8d 95 82 fe ff ff    	lea    -0x17e(%ebp),%edx
  8004db:	52                   	push   %edx
  8004dc:	50                   	push   %eax
  8004dd:	e8 3d 2f 00 00       	call   80341f <ipc_send>
  8004e2:	83 c4 10             	add    $0x10,%esp
  8004e5:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	assert(ret == 0);
  8004e8:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8004ec:	74 16                	je     800504 <_main+0x2ea>
  8004ee:	68 d4 3b 80 00       	push   $0x803bd4
  8004f3:	68 a2 3b 80 00       	push   $0x803ba2
  8004f8:	6a 6a                	push   $0x6a
  8004fa:	68 b7 3b 80 00       	push   $0x803bb7
  8004ff:	e8 fa 07 00 00       	call   800cfe <_panic>
#endif

	/*[3] SHARE THE RESULTS & DECLARE FINISHING*/
	int64 *shMean, *shVar;
	int *shMin, *shMax, *shMed;
	shMean = smalloc("mean", sizeof(int64), 0) ; *shMean = mean;
  800504:	83 ec 04             	sub    $0x4,%esp
  800507:	6a 00                	push   $0x0
  800509:	6a 08                	push   $0x8
  80050b:	68 ab 3c 80 00       	push   $0x803cab
  800510:	e8 09 20 00 00       	call   80251e <smalloc>
  800515:	83 c4 10             	add    $0x10,%esp
  800518:	89 45 cc             	mov    %eax,-0x34(%ebp)
  80051b:	8b 85 78 fe ff ff    	mov    -0x188(%ebp),%eax
  800521:	8b 95 7c fe ff ff    	mov    -0x184(%ebp),%edx
  800527:	8b 4d cc             	mov    -0x34(%ebp),%ecx
  80052a:	89 01                	mov    %eax,(%ecx)
  80052c:	89 51 04             	mov    %edx,0x4(%ecx)
	shVar = smalloc("var", sizeof(int64), 0) ; *shVar = var;
  80052f:	83 ec 04             	sub    $0x4,%esp
  800532:	6a 00                	push   $0x0
  800534:	6a 08                	push   $0x8
  800536:	68 b0 3c 80 00       	push   $0x803cb0
  80053b:	e8 de 1f 00 00       	call   80251e <smalloc>
  800540:	83 c4 10             	add    $0x10,%esp
  800543:	89 45 c8             	mov    %eax,-0x38(%ebp)
  800546:	8b 85 70 fe ff ff    	mov    -0x190(%ebp),%eax
  80054c:	8b 95 74 fe ff ff    	mov    -0x18c(%ebp),%edx
  800552:	8b 4d c8             	mov    -0x38(%ebp),%ecx
  800555:	89 01                	mov    %eax,(%ecx)
  800557:	89 51 04             	mov    %edx,0x4(%ecx)
	shMin = smalloc("min", sizeof(int), 0) ; *shMin = min;
  80055a:	83 ec 04             	sub    $0x4,%esp
  80055d:	6a 00                	push   $0x0
  80055f:	6a 04                	push   $0x4
  800561:	68 b4 3c 80 00       	push   $0x803cb4
  800566:	e8 b3 1f 00 00       	call   80251e <smalloc>
  80056b:	83 c4 10             	add    $0x10,%esp
  80056e:	89 45 c4             	mov    %eax,-0x3c(%ebp)
  800571:	8b 95 6c fe ff ff    	mov    -0x194(%ebp),%edx
  800577:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80057a:	89 10                	mov    %edx,(%eax)
	shMax = smalloc("max", sizeof(int), 0) ; *shMax = max;
  80057c:	83 ec 04             	sub    $0x4,%esp
  80057f:	6a 00                	push   $0x0
  800581:	6a 04                	push   $0x4
  800583:	68 b8 3c 80 00       	push   $0x803cb8
  800588:	e8 91 1f 00 00       	call   80251e <smalloc>
  80058d:	83 c4 10             	add    $0x10,%esp
  800590:	89 45 c0             	mov    %eax,-0x40(%ebp)
  800593:	8b 95 68 fe ff ff    	mov    -0x198(%ebp),%edx
  800599:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80059c:	89 10                	mov    %edx,(%eax)
	shMed = smalloc("med", sizeof(int), 0) ; *shMed = med;
  80059e:	83 ec 04             	sub    $0x4,%esp
  8005a1:	6a 00                	push   $0x0
  8005a3:	6a 04                	push   $0x4
  8005a5:	68 bc 3c 80 00       	push   $0x803cbc
  8005aa:	e8 6f 1f 00 00       	call   80251e <smalloc>
  8005af:	83 c4 10             	add    $0x10,%esp
  8005b2:	89 45 bc             	mov    %eax,-0x44(%ebp)
  8005b5:	8b 95 64 fe ff ff    	mov    -0x19c(%ebp),%edx
  8005bb:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8005be:	89 10                	mov    %edx,(%eax)
	char waitCmd3[64] = "__KSem@2@Wait";
	sys_utilities(waitCmd3, 0);
#elif CONC_PRIMITIVE == USE_USER_SEMAPHORE
	wait_semaphore(cons_mutex);
#elif CONC_PRIMITIVE == USE_MAILBOX
	ipc_disconnect(consMutexHandle);
  8005c0:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8005c3:	83 ec 0c             	sub    $0xc,%esp
  8005c6:	50                   	push   %eax
  8005c7:	e8 c8 30 00 00       	call   803694 <ipc_disconnect>
  8005cc:	83 c4 10             	add    $0x10,%esp
	consMutexHandle = ipc_connect(myEnv->env_parent_id, "cons_mutex", MB_RECEIVER);
  8005cf:	a1 20 50 80 00       	mov    0x805020,%eax
  8005d4:	8b 40 0c             	mov    0xc(%eax),%eax
  8005d7:	83 ec 04             	sub    $0x4,%esp
  8005da:	6a 03                	push   $0x3
  8005dc:	68 1a 3c 80 00       	push   $0x803c1a
  8005e1:	50                   	push   %eax
  8005e2:	e8 1c 30 00 00       	call   803603 <ipc_connect>
  8005e7:	83 c4 10             	add    $0x10,%esp
  8005ea:	89 45 dc             	mov    %eax,-0x24(%ebp)
	msg.receiverID = myEnv->env_id;
  8005ed:	a1 20 50 80 00       	mov    0x805020,%eax
  8005f2:	8b 40 08             	mov    0x8(%eax),%eax
  8005f5:	89 85 86 fe ff ff    	mov    %eax,-0x17a(%ebp)
	ret = ipc_receive(consMutexHandle, &msg);
  8005fb:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8005fe:	83 ec 08             	sub    $0x8,%esp
  800601:	8d 95 82 fe ff ff    	lea    -0x17e(%ebp),%edx
  800607:	52                   	push   %edx
  800608:	50                   	push   %eax
  800609:	e8 76 2e 00 00       	call   803484 <ipc_receive>
  80060e:	83 c4 10             	add    $0x10,%esp
  800611:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	assert(ret == 0);
  800614:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800618:	74 19                	je     800633 <_main+0x419>
  80061a:	68 d4 3b 80 00       	push   $0x803bd4
  80061f:	68 a2 3b 80 00       	push   $0x803ba2
  800624:	68 80 00 00 00       	push   $0x80
  800629:	68 b7 3b 80 00       	push   $0x803bb7
  80062e:	e8 cb 06 00 00       	call   800cfe <_panic>
#endif
	{
		cprintf("Stats app says GOOD BYE :)\n") ;
  800633:	83 ec 0c             	sub    $0xc,%esp
  800636:	68 c0 3c 80 00       	push   $0x803cc0
  80063b:	e8 8c 09 00 00       	call   800fcc <cprintf>
  800640:	83 c4 10             	add    $0x10,%esp
	char signalCmd3[64] = "__KSem@2@Signal";
	sys_utilities(signalCmd3, 0);
#elif CONC_PRIMITIVE == USE_USER_SEMAPHORE
	signal_semaphore(cons_mutex);
#elif CONC_PRIMITIVE == USE_MAILBOX
	ipc_disconnect(consMutexHandle);
  800643:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800646:	83 ec 0c             	sub    $0xc,%esp
  800649:	50                   	push   %eax
  80064a:	e8 45 30 00 00       	call   803694 <ipc_disconnect>
  80064f:	83 c4 10             	add    $0x10,%esp
	consMutexHandle = ipc_connect(myEnv->env_parent_id, "cons_mutex", MB_SENDER);
  800652:	a1 20 50 80 00       	mov    0x805020,%eax
  800657:	8b 40 0c             	mov    0xc(%eax),%eax
  80065a:	83 ec 04             	sub    $0x4,%esp
  80065d:	6a 02                	push   $0x2
  80065f:	68 1a 3c 80 00       	push   $0x803c1a
  800664:	50                   	push   %eax
  800665:	e8 99 2f 00 00       	call   803603 <ipc_connect>
  80066a:	83 c4 10             	add    $0x10,%esp
  80066d:	89 45 dc             	mov    %eax,-0x24(%ebp)
	msg.senderID = myEnv->env_id;
  800670:	a1 20 50 80 00       	mov    0x805020,%eax
  800675:	8b 40 08             	mov    0x8(%eax),%eax
  800678:	89 85 82 fe ff ff    	mov    %eax,-0x17e(%ebp)
	ret = ipc_send(consMutexHandle, &msg);
  80067e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800681:	83 ec 08             	sub    $0x8,%esp
  800684:	8d 95 82 fe ff ff    	lea    -0x17e(%ebp),%edx
  80068a:	52                   	push   %edx
  80068b:	50                   	push   %eax
  80068c:	e8 8e 2d 00 00       	call   80341f <ipc_send>
  800691:	83 c4 10             	add    $0x10,%esp
  800694:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	assert(ret == 0);
  800697:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80069b:	74 19                	je     8006b6 <_main+0x49c>
  80069d:	68 d4 3b 80 00       	push   $0x803bd4
  8006a2:	68 a2 3b 80 00       	push   $0x803ba2
  8006a7:	68 8f 00 00 00       	push   $0x8f
  8006ac:	68 b7 3b 80 00       	push   $0x803bb7
  8006b1:	e8 48 06 00 00       	call   800cfe <_panic>
	char _signalCmd2[64] = "__KSem@1@Signal@";  char signalCmd2[100] ; strcconcat(_signalCmd2, parentid, signalCmd2);
	sys_utilities(signalCmd2, 0);
#elif CONC_PRIMITIVE == USE_USER_SEMAPHORE
	signal_semaphore(finished);
#elif CONC_PRIMITIVE == USE_MAILBOX
	nullMsg.senderID = myEnv->env_id; nullMsg.receiverID = myEnv->env_parent_id;
  8006b6:	a1 20 50 80 00       	mov    0x805020,%eax
  8006bb:	8b 40 08             	mov    0x8(%eax),%eax
  8006be:	89 85 15 ff ff ff    	mov    %eax,-0xeb(%ebp)
  8006c4:	a1 20 50 80 00       	mov    0x805020,%eax
  8006c9:	8b 40 0c             	mov    0xc(%eax),%eax
  8006cc:	89 85 19 ff ff ff    	mov    %eax,-0xe7(%ebp)
	ret = ipc_send(0, &nullMsg);
  8006d2:	83 ec 08             	sub    $0x8,%esp
  8006d5:	8d 85 15 ff ff ff    	lea    -0xeb(%ebp),%eax
  8006db:	50                   	push   %eax
  8006dc:	6a 00                	push   $0x0
  8006de:	e8 3c 2d 00 00       	call   80341f <ipc_send>
  8006e3:	83 c4 10             	add    $0x10,%esp
  8006e6:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	assert(ret == 0);
  8006e9:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8006ed:	74 19                	je     800708 <_main+0x4ee>
  8006ef:	68 d4 3b 80 00       	push   $0x803bd4
  8006f4:	68 a2 3b 80 00       	push   $0x803ba2
  8006f9:	68 9a 00 00 00       	push   $0x9a
  8006fe:	68 b7 3b 80 00       	push   $0x803bb7
  800703:	e8 f6 05 00 00       	call   800cfe <_panic>
#endif
}
  800708:	90                   	nop
  800709:	c9                   	leave  
  80070a:	c3                   	ret    

0080070b <KthElement>:



///Kth Element
int KthElement(int *Elements, int NumOfElements, int k)
{
  80070b:	55                   	push   %ebp
  80070c:	89 e5                	mov    %esp,%ebp
  80070e:	83 ec 08             	sub    $0x8,%esp
	return QSort(Elements, NumOfElements, 0, NumOfElements-1, k-1) ;
  800711:	8b 45 10             	mov    0x10(%ebp),%eax
  800714:	8d 50 ff             	lea    -0x1(%eax),%edx
  800717:	8b 45 0c             	mov    0xc(%ebp),%eax
  80071a:	48                   	dec    %eax
  80071b:	83 ec 0c             	sub    $0xc,%esp
  80071e:	52                   	push   %edx
  80071f:	50                   	push   %eax
  800720:	6a 00                	push   $0x0
  800722:	ff 75 0c             	pushl  0xc(%ebp)
  800725:	ff 75 08             	pushl  0x8(%ebp)
  800728:	e8 05 00 00 00       	call   800732 <QSort>
  80072d:	83 c4 20             	add    $0x20,%esp
}
  800730:	c9                   	leave  
  800731:	c3                   	ret    

00800732 <QSort>:


int QSort(int *Elements,int NumOfElements, int startIndex, int finalIndex, int kIndex)
{
  800732:	55                   	push   %ebp
  800733:	89 e5                	mov    %esp,%ebp
  800735:	83 ec 28             	sub    $0x28,%esp
	if (startIndex >= finalIndex) return Elements[finalIndex];
  800738:	8b 45 10             	mov    0x10(%ebp),%eax
  80073b:	3b 45 14             	cmp    0x14(%ebp),%eax
  80073e:	7c 16                	jl     800756 <QSort+0x24>
  800740:	8b 45 14             	mov    0x14(%ebp),%eax
  800743:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80074a:	8b 45 08             	mov    0x8(%ebp),%eax
  80074d:	01 d0                	add    %edx,%eax
  80074f:	8b 00                	mov    (%eax),%eax
  800751:	e9 43 01 00 00       	jmp    800899 <QSort+0x167>
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  800756:	0f 31                	rdtsc  
  800758:	89 45 dc             	mov    %eax,-0x24(%ebp)
  80075b:	89 55 e0             	mov    %edx,-0x20(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  80075e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800761:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800764:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800767:	89 55 e8             	mov    %edx,-0x18(%ebp)

	int pvtIndex = RAND(startIndex, finalIndex) ;
  80076a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80076d:	8b 55 14             	mov    0x14(%ebp),%edx
  800770:	2b 55 10             	sub    0x10(%ebp),%edx
  800773:	89 d1                	mov    %edx,%ecx
  800775:	ba 00 00 00 00       	mov    $0x0,%edx
  80077a:	f7 f1                	div    %ecx
  80077c:	8b 45 10             	mov    0x10(%ebp),%eax
  80077f:	01 d0                	add    %edx,%eax
  800781:	89 45 ec             	mov    %eax,-0x14(%ebp)
	Swap(Elements, startIndex, pvtIndex);
  800784:	ff 75 ec             	pushl  -0x14(%ebp)
  800787:	ff 75 10             	pushl  0x10(%ebp)
  80078a:	ff 75 08             	pushl  0x8(%ebp)
  80078d:	e8 a6 f8 ff ff       	call   800038 <Swap>
  800792:	83 c4 0c             	add    $0xc,%esp

	int i = startIndex+1, j = finalIndex;
  800795:	8b 45 10             	mov    0x10(%ebp),%eax
  800798:	40                   	inc    %eax
  800799:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80079c:	8b 45 14             	mov    0x14(%ebp),%eax
  80079f:	89 45 f0             	mov    %eax,-0x10(%ebp)

	while (i <= j)
  8007a2:	eb 7d                	jmp    800821 <QSort+0xef>
	{
		while (i <= finalIndex && Elements[startIndex] >= Elements[i]) i++;
  8007a4:	ff 45 f4             	incl   -0xc(%ebp)
  8007a7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8007aa:	3b 45 14             	cmp    0x14(%ebp),%eax
  8007ad:	7f 2b                	jg     8007da <QSort+0xa8>
  8007af:	8b 45 10             	mov    0x10(%ebp),%eax
  8007b2:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8007b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8007bc:	01 d0                	add    %edx,%eax
  8007be:	8b 10                	mov    (%eax),%edx
  8007c0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8007c3:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8007ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8007cd:	01 c8                	add    %ecx,%eax
  8007cf:	8b 00                	mov    (%eax),%eax
  8007d1:	39 c2                	cmp    %eax,%edx
  8007d3:	7d cf                	jge    8007a4 <QSort+0x72>
		while (j > startIndex && Elements[startIndex] < Elements[j]) j--;
  8007d5:	eb 03                	jmp    8007da <QSort+0xa8>
  8007d7:	ff 4d f0             	decl   -0x10(%ebp)
  8007da:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8007dd:	3b 45 10             	cmp    0x10(%ebp),%eax
  8007e0:	7e 26                	jle    800808 <QSort+0xd6>
  8007e2:	8b 45 10             	mov    0x10(%ebp),%eax
  8007e5:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8007ec:	8b 45 08             	mov    0x8(%ebp),%eax
  8007ef:	01 d0                	add    %edx,%eax
  8007f1:	8b 10                	mov    (%eax),%edx
  8007f3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8007f6:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8007fd:	8b 45 08             	mov    0x8(%ebp),%eax
  800800:	01 c8                	add    %ecx,%eax
  800802:	8b 00                	mov    (%eax),%eax
  800804:	39 c2                	cmp    %eax,%edx
  800806:	7c cf                	jl     8007d7 <QSort+0xa5>

		if (i <= j)
  800808:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80080b:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80080e:	7f 11                	jg     800821 <QSort+0xef>
		{
			Swap(Elements, i, j);
  800810:	ff 75 f0             	pushl  -0x10(%ebp)
  800813:	ff 75 f4             	pushl  -0xc(%ebp)
  800816:	ff 75 08             	pushl  0x8(%ebp)
  800819:	e8 1a f8 ff ff       	call   800038 <Swap>
  80081e:	83 c4 0c             	add    $0xc,%esp
	int pvtIndex = RAND(startIndex, finalIndex) ;
	Swap(Elements, startIndex, pvtIndex);

	int i = startIndex+1, j = finalIndex;

	while (i <= j)
  800821:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800824:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800827:	0f 8e 7a ff ff ff    	jle    8007a7 <QSort+0x75>
		{
			Swap(Elements, i, j);
		}
	}

	Swap( Elements, startIndex, j);
  80082d:	ff 75 f0             	pushl  -0x10(%ebp)
  800830:	ff 75 10             	pushl  0x10(%ebp)
  800833:	ff 75 08             	pushl  0x8(%ebp)
  800836:	e8 fd f7 ff ff       	call   800038 <Swap>
  80083b:	83 c4 0c             	add    $0xc,%esp

	if (kIndex == j)
  80083e:	8b 45 18             	mov    0x18(%ebp),%eax
  800841:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800844:	75 13                	jne    800859 <QSort+0x127>
		return Elements[kIndex] ;
  800846:	8b 45 18             	mov    0x18(%ebp),%eax
  800849:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800850:	8b 45 08             	mov    0x8(%ebp),%eax
  800853:	01 d0                	add    %edx,%eax
  800855:	8b 00                	mov    (%eax),%eax
  800857:	eb 40                	jmp    800899 <QSort+0x167>
	else if (kIndex < j)
  800859:	8b 45 18             	mov    0x18(%ebp),%eax
  80085c:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80085f:	7d 1e                	jge    80087f <QSort+0x14d>
		return QSort(Elements, NumOfElements, startIndex, j - 1, kIndex);
  800861:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800864:	48                   	dec    %eax
  800865:	83 ec 0c             	sub    $0xc,%esp
  800868:	ff 75 18             	pushl  0x18(%ebp)
  80086b:	50                   	push   %eax
  80086c:	ff 75 10             	pushl  0x10(%ebp)
  80086f:	ff 75 0c             	pushl  0xc(%ebp)
  800872:	ff 75 08             	pushl  0x8(%ebp)
  800875:	e8 b8 fe ff ff       	call   800732 <QSort>
  80087a:	83 c4 20             	add    $0x20,%esp
  80087d:	eb 1a                	jmp    800899 <QSort+0x167>
	else
		return QSort(Elements, NumOfElements, i, finalIndex, kIndex);
  80087f:	83 ec 0c             	sub    $0xc,%esp
  800882:	ff 75 18             	pushl  0x18(%ebp)
  800885:	ff 75 14             	pushl  0x14(%ebp)
  800888:	ff 75 f4             	pushl  -0xc(%ebp)
  80088b:	ff 75 0c             	pushl  0xc(%ebp)
  80088e:	ff 75 08             	pushl  0x8(%ebp)
  800891:	e8 9c fe ff ff       	call   800732 <QSort>
  800896:	83 c4 20             	add    $0x20,%esp
}
  800899:	c9                   	leave  
  80089a:	c3                   	ret    

0080089b <ArrayStats>:

void ArrayStats(int *Elements, int NumOfElements, int64 *mean, int64 *var, int *min, int *max, int *med)
{
  80089b:	55                   	push   %ebp
  80089c:	89 e5                	mov    %esp,%ebp
  80089e:	57                   	push   %edi
  80089f:	56                   	push   %esi
  8008a0:	53                   	push   %ebx
  8008a1:	83 ec 2c             	sub    $0x2c,%esp
	int i ;
	*mean =0 ;
  8008a4:	8b 45 10             	mov    0x10(%ebp),%eax
  8008a7:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8008ad:	c7 40 04 00 00 00 00 	movl   $0x0,0x4(%eax)
	*min = 0x7FFFFFFF ;
  8008b4:	8b 45 18             	mov    0x18(%ebp),%eax
  8008b7:	c7 00 ff ff ff 7f    	movl   $0x7fffffff,(%eax)
	*max = 0x80000000 ;
  8008bd:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8008c0:	c7 00 00 00 00 80    	movl   $0x80000000,(%eax)
	for (i = 0 ; i < NumOfElements ; i++)
  8008c6:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8008cd:	e9 89 00 00 00       	jmp    80095b <ArrayStats+0xc0>
	{
		(*mean) += Elements[i];
  8008d2:	8b 45 10             	mov    0x10(%ebp),%eax
  8008d5:	8b 08                	mov    (%eax),%ecx
  8008d7:	8b 58 04             	mov    0x4(%eax),%ebx
  8008da:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8008dd:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8008e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8008e7:	01 d0                	add    %edx,%eax
  8008e9:	8b 00                	mov    (%eax),%eax
  8008eb:	99                   	cltd   
  8008ec:	01 c8                	add    %ecx,%eax
  8008ee:	11 da                	adc    %ebx,%edx
  8008f0:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8008f3:	89 01                	mov    %eax,(%ecx)
  8008f5:	89 51 04             	mov    %edx,0x4(%ecx)
		if (Elements[i] < (*min))
  8008f8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8008fb:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800902:	8b 45 08             	mov    0x8(%ebp),%eax
  800905:	01 d0                	add    %edx,%eax
  800907:	8b 10                	mov    (%eax),%edx
  800909:	8b 45 18             	mov    0x18(%ebp),%eax
  80090c:	8b 00                	mov    (%eax),%eax
  80090e:	39 c2                	cmp    %eax,%edx
  800910:	7d 16                	jge    800928 <ArrayStats+0x8d>
		{
			(*min) = Elements[i];
  800912:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800915:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80091c:	8b 45 08             	mov    0x8(%ebp),%eax
  80091f:	01 d0                	add    %edx,%eax
  800921:	8b 10                	mov    (%eax),%edx
  800923:	8b 45 18             	mov    0x18(%ebp),%eax
  800926:	89 10                	mov    %edx,(%eax)
		}
		if (Elements[i] > (*max))
  800928:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80092b:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800932:	8b 45 08             	mov    0x8(%ebp),%eax
  800935:	01 d0                	add    %edx,%eax
  800937:	8b 10                	mov    (%eax),%edx
  800939:	8b 45 1c             	mov    0x1c(%ebp),%eax
  80093c:	8b 00                	mov    (%eax),%eax
  80093e:	39 c2                	cmp    %eax,%edx
  800940:	7e 16                	jle    800958 <ArrayStats+0xbd>
		{
			(*max) = Elements[i];
  800942:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800945:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80094c:	8b 45 08             	mov    0x8(%ebp),%eax
  80094f:	01 d0                	add    %edx,%eax
  800951:	8b 10                	mov    (%eax),%edx
  800953:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800956:	89 10                	mov    %edx,(%eax)
{
	int i ;
	*mean =0 ;
	*min = 0x7FFFFFFF ;
	*max = 0x80000000 ;
	for (i = 0 ; i < NumOfElements ; i++)
  800958:	ff 45 e4             	incl   -0x1c(%ebp)
  80095b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80095e:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800961:	0f 8c 6b ff ff ff    	jl     8008d2 <ArrayStats+0x37>
		{
			(*max) = Elements[i];
		}
	}

	(*med) = KthElement(Elements, NumOfElements, (NumOfElements+1)/2);
  800967:	8b 45 0c             	mov    0xc(%ebp),%eax
  80096a:	40                   	inc    %eax
  80096b:	89 c2                	mov    %eax,%edx
  80096d:	c1 ea 1f             	shr    $0x1f,%edx
  800970:	01 d0                	add    %edx,%eax
  800972:	d1 f8                	sar    %eax
  800974:	83 ec 04             	sub    $0x4,%esp
  800977:	50                   	push   %eax
  800978:	ff 75 0c             	pushl  0xc(%ebp)
  80097b:	ff 75 08             	pushl  0x8(%ebp)
  80097e:	e8 88 fd ff ff       	call   80070b <KthElement>
  800983:	83 c4 10             	add    $0x10,%esp
  800986:	89 c2                	mov    %eax,%edx
  800988:	8b 45 20             	mov    0x20(%ebp),%eax
  80098b:	89 10                	mov    %edx,(%eax)

	(*mean) /= NumOfElements;
  80098d:	8b 45 10             	mov    0x10(%ebp),%eax
  800990:	8b 50 04             	mov    0x4(%eax),%edx
  800993:	8b 00                	mov    (%eax),%eax
  800995:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800998:	89 cb                	mov    %ecx,%ebx
  80099a:	c1 fb 1f             	sar    $0x1f,%ebx
  80099d:	53                   	push   %ebx
  80099e:	51                   	push   %ecx
  80099f:	52                   	push   %edx
  8009a0:	50                   	push   %eax
  8009a1:	e8 0e 2e 00 00       	call   8037b4 <__divdi3>
  8009a6:	83 c4 10             	add    $0x10,%esp
  8009a9:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8009ac:	89 01                	mov    %eax,(%ecx)
  8009ae:	89 51 04             	mov    %edx,0x4(%ecx)
	(*var) = 0;
  8009b1:	8b 45 14             	mov    0x14(%ebp),%eax
  8009b4:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8009ba:	c7 40 04 00 00 00 00 	movl   $0x0,0x4(%eax)
	for (i = 0 ; i < NumOfElements ; i++)
  8009c1:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8009c8:	eb 7e                	jmp    800a48 <ArrayStats+0x1ad>
	{
		(*var) += (int64)((Elements[i] - (*mean))*(Elements[i] - (*mean)));
  8009ca:	8b 45 14             	mov    0x14(%ebp),%eax
  8009cd:	8b 50 04             	mov    0x4(%eax),%edx
  8009d0:	8b 00                	mov    (%eax),%eax
  8009d2:	89 45 d0             	mov    %eax,-0x30(%ebp)
  8009d5:	89 55 d4             	mov    %edx,-0x2c(%ebp)
  8009d8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8009db:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8009e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8009e5:	01 d0                	add    %edx,%eax
  8009e7:	8b 00                	mov    (%eax),%eax
  8009e9:	89 c1                	mov    %eax,%ecx
  8009eb:	89 c3                	mov    %eax,%ebx
  8009ed:	c1 fb 1f             	sar    $0x1f,%ebx
  8009f0:	8b 45 10             	mov    0x10(%ebp),%eax
  8009f3:	8b 50 04             	mov    0x4(%eax),%edx
  8009f6:	8b 00                	mov    (%eax),%eax
  8009f8:	29 c1                	sub    %eax,%ecx
  8009fa:	19 d3                	sbb    %edx,%ebx
  8009fc:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8009ff:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800a06:	8b 45 08             	mov    0x8(%ebp),%eax
  800a09:	01 d0                	add    %edx,%eax
  800a0b:	8b 00                	mov    (%eax),%eax
  800a0d:	89 c6                	mov    %eax,%esi
  800a0f:	89 c7                	mov    %eax,%edi
  800a11:	c1 ff 1f             	sar    $0x1f,%edi
  800a14:	8b 45 10             	mov    0x10(%ebp),%eax
  800a17:	8b 50 04             	mov    0x4(%eax),%edx
  800a1a:	8b 00                	mov    (%eax),%eax
  800a1c:	29 c6                	sub    %eax,%esi
  800a1e:	19 d7                	sbb    %edx,%edi
  800a20:	89 f0                	mov    %esi,%eax
  800a22:	89 fa                	mov    %edi,%edx
  800a24:	89 df                	mov    %ebx,%edi
  800a26:	0f af f8             	imul   %eax,%edi
  800a29:	89 d6                	mov    %edx,%esi
  800a2b:	0f af f1             	imul   %ecx,%esi
  800a2e:	01 fe                	add    %edi,%esi
  800a30:	f7 e1                	mul    %ecx
  800a32:	8d 0c 16             	lea    (%esi,%edx,1),%ecx
  800a35:	89 ca                	mov    %ecx,%edx
  800a37:	03 45 d0             	add    -0x30(%ebp),%eax
  800a3a:	13 55 d4             	adc    -0x2c(%ebp),%edx
  800a3d:	8b 4d 14             	mov    0x14(%ebp),%ecx
  800a40:	89 01                	mov    %eax,(%ecx)
  800a42:	89 51 04             	mov    %edx,0x4(%ecx)

	(*med) = KthElement(Elements, NumOfElements, (NumOfElements+1)/2);

	(*mean) /= NumOfElements;
	(*var) = 0;
	for (i = 0 ; i < NumOfElements ; i++)
  800a45:	ff 45 e4             	incl   -0x1c(%ebp)
  800a48:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800a4b:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800a4e:	0f 8c 76 ff ff ff    	jl     8009ca <ArrayStats+0x12f>
	{
		(*var) += (int64)((Elements[i] - (*mean))*(Elements[i] - (*mean)));
	}
	(*var) /= NumOfElements;
  800a54:	8b 45 14             	mov    0x14(%ebp),%eax
  800a57:	8b 50 04             	mov    0x4(%eax),%edx
  800a5a:	8b 00                	mov    (%eax),%eax
  800a5c:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800a5f:	89 cb                	mov    %ecx,%ebx
  800a61:	c1 fb 1f             	sar    $0x1f,%ebx
  800a64:	53                   	push   %ebx
  800a65:	51                   	push   %ecx
  800a66:	52                   	push   %edx
  800a67:	50                   	push   %eax
  800a68:	e8 47 2d 00 00       	call   8037b4 <__divdi3>
  800a6d:	83 c4 10             	add    $0x10,%esp
  800a70:	8b 4d 14             	mov    0x14(%ebp),%ecx
  800a73:	89 01                	mov    %eax,(%ecx)
  800a75:	89 51 04             	mov    %edx,0x4(%ecx)
}
  800a78:	90                   	nop
  800a79:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800a7c:	5b                   	pop    %ebx
  800a7d:	5e                   	pop    %esi
  800a7e:	5f                   	pop    %edi
  800a7f:	5d                   	pop    %ebp
  800a80:	c3                   	ret    

00800a81 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  800a81:	55                   	push   %ebp
  800a82:	89 e5                	mov    %esp,%ebp
  800a84:	57                   	push   %edi
  800a85:	56                   	push   %esi
  800a86:	53                   	push   %ebx
  800a87:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  800a8d:	e8 df 1e 00 00       	call   802971 <sys_getenvindex>
  800a92:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800a95:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800a98:	89 d0                	mov    %edx,%eax
  800a9a:	c1 e0 03             	shl    $0x3,%eax
  800a9d:	01 d0                	add    %edx,%eax
  800a9f:	c1 e0 05             	shl    $0x5,%eax
  800aa2:	01 d0                	add    %edx,%eax
  800aa4:	c1 e0 04             	shl    $0x4,%eax
  800aa7:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800aac:	a3 20 50 80 00       	mov    %eax,0x805020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800ab1:	a1 20 50 80 00       	mov    0x805020,%eax
  800ab6:	8a 40 18             	mov    0x18(%eax),%al
  800ab9:	84 c0                	test   %al,%al
  800abb:	74 0d                	je     800aca <libmain+0x49>
		binaryname = myEnv->prog_name;
  800abd:	a1 20 50 80 00       	mov    0x805020,%eax
  800ac2:	83 c0 18             	add    $0x18,%eax
  800ac5:	a3 04 50 80 00       	mov    %eax,0x805004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  800aca:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800ace:	7e 0a                	jle    800ada <libmain+0x59>
		binaryname = argv[0];
  800ad0:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ad3:	8b 00                	mov    (%eax),%eax
  800ad5:	a3 04 50 80 00       	mov    %eax,0x805004

	// call user main routine
	_main(argc, argv);
  800ada:	83 ec 08             	sub    $0x8,%esp
  800add:	ff 75 0c             	pushl  0xc(%ebp)
  800ae0:	ff 75 08             	pushl  0x8(%ebp)
  800ae3:	e8 32 f7 ff ff       	call   80021a <_main>
  800ae8:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  800aeb:	a1 00 50 80 00       	mov    0x805000,%eax
  800af0:	85 c0                	test   %eax,%eax
  800af2:	0f 84 d4 01 00 00    	je     800ccc <libmain+0x24b>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800af8:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800afe:	bb 57 3e 80 00       	mov    $0x803e57,%ebx
  800b03:	ba 0e 00 00 00       	mov    $0xe,%edx
  800b08:	89 c7                	mov    %eax,%edi
  800b0a:	89 de                	mov    %ebx,%esi
  800b0c:	89 d1                	mov    %edx,%ecx
  800b0e:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800b10:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  800b16:	b9 56 00 00 00       	mov    $0x56,%ecx
  800b1b:	b0 00                	mov    $0x0,%al
  800b1d:	89 d7                	mov    %edx,%edi
  800b1f:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  800b21:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  800b28:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800b2b:	83 ec 08             	sub    $0x8,%esp
  800b2e:	50                   	push   %eax
  800b2f:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800b35:	50                   	push   %eax
  800b36:	e8 36 20 00 00       	call   802b71 <sys_utilities>
  800b3b:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800b3e:	e8 b6 1b 00 00       	call   8026f9 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800b43:	83 ec 0c             	sub    $0xc,%esp
  800b46:	68 f4 3c 80 00       	push   $0x803cf4
  800b4b:	e8 7c 04 00 00       	call   800fcc <cprintf>
  800b50:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800b53:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800b56:	85 c0                	test   %eax,%eax
  800b58:	74 58                	je     800bb2 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800b5a:	e8 30 20 00 00       	call   802b8f <sys_get_optimal_num_faults>
  800b5f:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800b62:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800b68:	bb bb 3e 80 00       	mov    $0x803ebb,%ebx
  800b6d:	ba 11 00 00 00       	mov    $0x11,%edx
  800b72:	89 c7                	mov    %eax,%edi
  800b74:	89 de                	mov    %ebx,%esi
  800b76:	89 d1                	mov    %edx,%ecx
  800b78:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800b7a:	8d 55 85             	lea    -0x7b(%ebp),%edx
  800b7d:	b9 53 00 00 00       	mov    $0x53,%ecx
  800b82:	b0 00                	mov    $0x0,%al
  800b84:	89 d7                	mov    %edx,%edi
  800b86:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  800b88:	83 ec 08             	sub    $0x8,%esp
  800b8b:	ff 75 dc             	pushl  -0x24(%ebp)
  800b8e:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800b94:	50                   	push   %eax
  800b95:	e8 d7 1f 00 00       	call   802b71 <sys_utilities>
  800b9a:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800b9d:	83 ec 08             	sub    $0x8,%esp
  800ba0:	ff 75 dc             	pushl  -0x24(%ebp)
  800ba3:	68 1c 3d 80 00       	push   $0x803d1c
  800ba8:	e8 1f 04 00 00       	call   800fcc <cprintf>
  800bad:	83 c4 10             	add    $0x10,%esp
  800bb0:	eb 59                	jmp    800c0b <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800bb2:	a1 20 50 80 00       	mov    0x805020,%eax
  800bb7:	8b 90 08 12 00 00    	mov    0x1208(%eax),%edx
  800bbd:	a1 20 50 80 00       	mov    0x805020,%eax
  800bc2:	8b 80 ec 11 00 00    	mov    0x11ec(%eax),%eax
  800bc8:	83 ec 04             	sub    $0x4,%esp
  800bcb:	52                   	push   %edx
  800bcc:	50                   	push   %eax
  800bcd:	68 40 3d 80 00       	push   $0x803d40
  800bd2:	e8 f5 03 00 00       	call   800fcc <cprintf>
  800bd7:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800bda:	a1 20 50 80 00       	mov    0x805020,%eax
  800bdf:	8b 88 f8 11 00 00    	mov    0x11f8(%eax),%ecx
  800be5:	a1 20 50 80 00       	mov    0x805020,%eax
  800bea:	8b 90 f4 11 00 00    	mov    0x11f4(%eax),%edx
  800bf0:	a1 20 50 80 00       	mov    0x805020,%eax
  800bf5:	8b 80 f0 11 00 00    	mov    0x11f0(%eax),%eax
  800bfb:	51                   	push   %ecx
  800bfc:	52                   	push   %edx
  800bfd:	50                   	push   %eax
  800bfe:	68 6c 3d 80 00       	push   $0x803d6c
  800c03:	e8 c4 03 00 00       	call   800fcc <cprintf>
  800c08:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800c0b:	a1 20 50 80 00       	mov    0x805020,%eax
  800c10:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  800c16:	83 ec 08             	sub    $0x8,%esp
  800c19:	50                   	push   %eax
  800c1a:	68 c9 3d 80 00       	push   $0x803dc9
  800c1f:	e8 a8 03 00 00       	call   800fcc <cprintf>
  800c24:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800c27:	83 ec 0c             	sub    $0xc,%esp
  800c2a:	68 e2 3d 80 00       	push   $0x803de2
  800c2f:	e8 98 03 00 00       	call   800fcc <cprintf>
  800c34:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800c37:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800c3e:	eb 29                	jmp    800c69 <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800c40:	a1 20 50 80 00       	mov    0x805020,%eax
  800c45:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800c48:	81 c2 74 04 00 00    	add    $0x474,%edx
  800c4e:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  800c52:	83 ec 04             	sub    $0x4,%esp
  800c55:	50                   	push   %eax
  800c56:	ff 75 e4             	pushl  -0x1c(%ebp)
  800c59:	68 fe 3d 80 00       	push   $0x803dfe
  800c5e:	e8 69 03 00 00       	call   800fcc <cprintf>
  800c63:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800c66:	ff 45 e4             	incl   -0x1c(%ebp)
  800c69:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  800c6d:	7e d1                	jle    800c40 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800c6f:	83 ec 0c             	sub    $0xc,%esp
  800c72:	68 0d 3e 80 00       	push   $0x803e0d
  800c77:	e8 50 03 00 00       	call   800fcc <cprintf>
  800c7c:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800c7f:	a1 20 50 80 00       	mov    0x805020,%eax
  800c84:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  800c8a:	83 ec 08             	sub    $0x8,%esp
  800c8d:	50                   	push   %eax
  800c8e:	68 14 3e 80 00       	push   $0x803e14
  800c93:	e8 34 03 00 00       	call   800fcc <cprintf>
  800c98:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800c9b:	a1 20 50 80 00       	mov    0x805020,%eax
  800ca0:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  800ca6:	83 ec 08             	sub    $0x8,%esp
  800ca9:	50                   	push   %eax
  800caa:	68 34 3e 80 00       	push   $0x803e34
  800caf:	e8 18 03 00 00       	call   800fcc <cprintf>
  800cb4:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800cb7:	83 ec 0c             	sub    $0xc,%esp
  800cba:	68 f4 3c 80 00       	push   $0x803cf4
  800cbf:	e8 08 03 00 00       	call   800fcc <cprintf>
  800cc4:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800cc7:	e8 47 1a 00 00       	call   802713 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800ccc:	e8 1f 00 00 00       	call   800cf0 <exit>
}
  800cd1:	90                   	nop
  800cd2:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800cd5:	5b                   	pop    %ebx
  800cd6:	5e                   	pop    %esi
  800cd7:	5f                   	pop    %edi
  800cd8:	5d                   	pop    %ebp
  800cd9:	c3                   	ret    

00800cda <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800cda:	55                   	push   %ebp
  800cdb:	89 e5                	mov    %esp,%ebp
  800cdd:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800ce0:	83 ec 0c             	sub    $0xc,%esp
  800ce3:	6a 00                	push   $0x0
  800ce5:	e8 53 1c 00 00       	call   80293d <sys_destroy_env>
  800cea:	83 c4 10             	add    $0x10,%esp
}
  800ced:	90                   	nop
  800cee:	c9                   	leave  
  800cef:	c3                   	ret    

00800cf0 <exit>:

void
exit(void)
{
  800cf0:	55                   	push   %ebp
  800cf1:	89 e5                	mov    %esp,%ebp
  800cf3:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800cf6:	e8 a8 1c 00 00       	call   8029a3 <sys_exit_env>
}
  800cfb:	90                   	nop
  800cfc:	c9                   	leave  
  800cfd:	c3                   	ret    

00800cfe <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  800cfe:	55                   	push   %ebp
  800cff:	89 e5                	mov    %esp,%ebp
  800d01:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  800d04:	8d 45 10             	lea    0x10(%ebp),%eax
  800d07:	83 c0 04             	add    $0x4,%eax
  800d0a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  800d0d:	a1 28 51 80 00       	mov    0x805128,%eax
  800d12:	85 c0                	test   %eax,%eax
  800d14:	74 16                	je     800d2c <_panic+0x2e>
		cprintf("%s: ", argv0);
  800d16:	a1 28 51 80 00       	mov    0x805128,%eax
  800d1b:	83 ec 08             	sub    $0x8,%esp
  800d1e:	50                   	push   %eax
  800d1f:	68 20 3f 80 00       	push   $0x803f20
  800d24:	e8 a3 02 00 00       	call   800fcc <cprintf>
  800d29:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800d2c:	a1 04 50 80 00       	mov    0x805004,%eax
  800d31:	83 ec 0c             	sub    $0xc,%esp
  800d34:	ff 75 0c             	pushl  0xc(%ebp)
  800d37:	ff 75 08             	pushl  0x8(%ebp)
  800d3a:	50                   	push   %eax
  800d3b:	68 28 3f 80 00       	push   $0x803f28
  800d40:	6a 74                	push   $0x74
  800d42:	e8 b2 02 00 00       	call   800ff9 <cprintf_colored>
  800d47:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  800d4a:	8b 45 10             	mov    0x10(%ebp),%eax
  800d4d:	83 ec 08             	sub    $0x8,%esp
  800d50:	ff 75 f4             	pushl  -0xc(%ebp)
  800d53:	50                   	push   %eax
  800d54:	e8 04 02 00 00       	call   800f5d <vcprintf>
  800d59:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  800d5c:	83 ec 08             	sub    $0x8,%esp
  800d5f:	6a 00                	push   $0x0
  800d61:	68 50 3f 80 00       	push   $0x803f50
  800d66:	e8 f2 01 00 00       	call   800f5d <vcprintf>
  800d6b:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  800d6e:	e8 7d ff ff ff       	call   800cf0 <exit>

	// should not return here
	while (1) ;
  800d73:	eb fe                	jmp    800d73 <_panic+0x75>

00800d75 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800d75:	55                   	push   %ebp
  800d76:	89 e5                	mov    %esp,%ebp
  800d78:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800d7b:	a1 20 50 80 00       	mov    0x805020,%eax
  800d80:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800d86:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d89:	39 c2                	cmp    %eax,%edx
  800d8b:	74 14                	je     800da1 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800d8d:	83 ec 04             	sub    $0x4,%esp
  800d90:	68 54 3f 80 00       	push   $0x803f54
  800d95:	6a 26                	push   $0x26
  800d97:	68 a0 3f 80 00       	push   $0x803fa0
  800d9c:	e8 5d ff ff ff       	call   800cfe <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800da1:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800da8:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800daf:	e9 c5 00 00 00       	jmp    800e79 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800db4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800db7:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800dbe:	8b 45 08             	mov    0x8(%ebp),%eax
  800dc1:	01 d0                	add    %edx,%eax
  800dc3:	8b 00                	mov    (%eax),%eax
  800dc5:	85 c0                	test   %eax,%eax
  800dc7:	75 08                	jne    800dd1 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800dc9:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800dcc:	e9 a5 00 00 00       	jmp    800e76 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800dd1:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800dd8:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800ddf:	eb 69                	jmp    800e4a <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800de1:	a1 20 50 80 00       	mov    0x805020,%eax
  800de6:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800dec:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800def:	89 d0                	mov    %edx,%eax
  800df1:	01 c0                	add    %eax,%eax
  800df3:	01 d0                	add    %edx,%eax
  800df5:	c1 e0 03             	shl    $0x3,%eax
  800df8:	01 c8                	add    %ecx,%eax
  800dfa:	8a 40 04             	mov    0x4(%eax),%al
  800dfd:	84 c0                	test   %al,%al
  800dff:	75 46                	jne    800e47 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800e01:	a1 20 50 80 00       	mov    0x805020,%eax
  800e06:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800e0c:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800e0f:	89 d0                	mov    %edx,%eax
  800e11:	01 c0                	add    %eax,%eax
  800e13:	01 d0                	add    %edx,%eax
  800e15:	c1 e0 03             	shl    $0x3,%eax
  800e18:	01 c8                	add    %ecx,%eax
  800e1a:	8b 00                	mov    (%eax),%eax
  800e1c:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800e1f:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800e22:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800e27:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800e29:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800e2c:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800e33:	8b 45 08             	mov    0x8(%ebp),%eax
  800e36:	01 c8                	add    %ecx,%eax
  800e38:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800e3a:	39 c2                	cmp    %eax,%edx
  800e3c:	75 09                	jne    800e47 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800e3e:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800e45:	eb 15                	jmp    800e5c <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800e47:	ff 45 e8             	incl   -0x18(%ebp)
  800e4a:	a1 20 50 80 00       	mov    0x805020,%eax
  800e4f:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800e55:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800e58:	39 c2                	cmp    %eax,%edx
  800e5a:	77 85                	ja     800de1 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800e5c:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800e60:	75 14                	jne    800e76 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  800e62:	83 ec 04             	sub    $0x4,%esp
  800e65:	68 ac 3f 80 00       	push   $0x803fac
  800e6a:	6a 3a                	push   $0x3a
  800e6c:	68 a0 3f 80 00       	push   $0x803fa0
  800e71:	e8 88 fe ff ff       	call   800cfe <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800e76:	ff 45 f0             	incl   -0x10(%ebp)
  800e79:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800e7c:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800e7f:	0f 8c 2f ff ff ff    	jl     800db4 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800e85:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800e8c:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800e93:	eb 26                	jmp    800ebb <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800e95:	a1 20 50 80 00       	mov    0x805020,%eax
  800e9a:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800ea0:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800ea3:	89 d0                	mov    %edx,%eax
  800ea5:	01 c0                	add    %eax,%eax
  800ea7:	01 d0                	add    %edx,%eax
  800ea9:	c1 e0 03             	shl    $0x3,%eax
  800eac:	01 c8                	add    %ecx,%eax
  800eae:	8a 40 04             	mov    0x4(%eax),%al
  800eb1:	3c 01                	cmp    $0x1,%al
  800eb3:	75 03                	jne    800eb8 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800eb5:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800eb8:	ff 45 e0             	incl   -0x20(%ebp)
  800ebb:	a1 20 50 80 00       	mov    0x805020,%eax
  800ec0:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800ec6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800ec9:	39 c2                	cmp    %eax,%edx
  800ecb:	77 c8                	ja     800e95 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800ecd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800ed0:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800ed3:	74 14                	je     800ee9 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800ed5:	83 ec 04             	sub    $0x4,%esp
  800ed8:	68 00 40 80 00       	push   $0x804000
  800edd:	6a 44                	push   $0x44
  800edf:	68 a0 3f 80 00       	push   $0x803fa0
  800ee4:	e8 15 fe ff ff       	call   800cfe <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800ee9:	90                   	nop
  800eea:	c9                   	leave  
  800eeb:	c3                   	ret    

00800eec <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800eec:	55                   	push   %ebp
  800eed:	89 e5                	mov    %esp,%ebp
  800eef:	53                   	push   %ebx
  800ef0:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800ef3:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ef6:	8b 00                	mov    (%eax),%eax
  800ef8:	8d 48 01             	lea    0x1(%eax),%ecx
  800efb:	8b 55 0c             	mov    0xc(%ebp),%edx
  800efe:	89 0a                	mov    %ecx,(%edx)
  800f00:	8b 55 08             	mov    0x8(%ebp),%edx
  800f03:	88 d1                	mov    %dl,%cl
  800f05:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f08:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800f0c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f0f:	8b 00                	mov    (%eax),%eax
  800f11:	3d ff 00 00 00       	cmp    $0xff,%eax
  800f16:	75 30                	jne    800f48 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800f18:	8b 15 2c 51 80 00    	mov    0x80512c,%edx
  800f1e:	a0 40 50 80 00       	mov    0x805040,%al
  800f23:	0f b6 c0             	movzbl %al,%eax
  800f26:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800f29:	8b 09                	mov    (%ecx),%ecx
  800f2b:	89 cb                	mov    %ecx,%ebx
  800f2d:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800f30:	83 c1 08             	add    $0x8,%ecx
  800f33:	52                   	push   %edx
  800f34:	50                   	push   %eax
  800f35:	53                   	push   %ebx
  800f36:	51                   	push   %ecx
  800f37:	e8 79 17 00 00       	call   8026b5 <sys_cputs>
  800f3c:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800f3f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f42:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800f48:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f4b:	8b 40 04             	mov    0x4(%eax),%eax
  800f4e:	8d 50 01             	lea    0x1(%eax),%edx
  800f51:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f54:	89 50 04             	mov    %edx,0x4(%eax)
}
  800f57:	90                   	nop
  800f58:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800f5b:	c9                   	leave  
  800f5c:	c3                   	ret    

00800f5d <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800f5d:	55                   	push   %ebp
  800f5e:	89 e5                	mov    %esp,%ebp
  800f60:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800f66:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800f6d:	00 00 00 
	b.cnt = 0;
  800f70:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800f77:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800f7a:	ff 75 0c             	pushl  0xc(%ebp)
  800f7d:	ff 75 08             	pushl  0x8(%ebp)
  800f80:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800f86:	50                   	push   %eax
  800f87:	68 ec 0e 80 00       	push   $0x800eec
  800f8c:	e8 5a 02 00 00       	call   8011eb <vprintfmt>
  800f91:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800f94:	8b 15 2c 51 80 00    	mov    0x80512c,%edx
  800f9a:	a0 40 50 80 00       	mov    0x805040,%al
  800f9f:	0f b6 c0             	movzbl %al,%eax
  800fa2:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800fa8:	52                   	push   %edx
  800fa9:	50                   	push   %eax
  800faa:	51                   	push   %ecx
  800fab:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800fb1:	83 c0 08             	add    $0x8,%eax
  800fb4:	50                   	push   %eax
  800fb5:	e8 fb 16 00 00       	call   8026b5 <sys_cputs>
  800fba:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800fbd:	c6 05 40 50 80 00 00 	movb   $0x0,0x805040
	return b.cnt;
  800fc4:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800fca:	c9                   	leave  
  800fcb:	c3                   	ret    

00800fcc <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800fcc:	55                   	push   %ebp
  800fcd:	89 e5                	mov    %esp,%ebp
  800fcf:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800fd2:	c6 05 40 50 80 00 01 	movb   $0x1,0x805040
	va_start(ap, fmt);
  800fd9:	8d 45 0c             	lea    0xc(%ebp),%eax
  800fdc:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800fdf:	8b 45 08             	mov    0x8(%ebp),%eax
  800fe2:	83 ec 08             	sub    $0x8,%esp
  800fe5:	ff 75 f4             	pushl  -0xc(%ebp)
  800fe8:	50                   	push   %eax
  800fe9:	e8 6f ff ff ff       	call   800f5d <vcprintf>
  800fee:	83 c4 10             	add    $0x10,%esp
  800ff1:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800ff4:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800ff7:	c9                   	leave  
  800ff8:	c3                   	ret    

00800ff9 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800ff9:	55                   	push   %ebp
  800ffa:	89 e5                	mov    %esp,%ebp
  800ffc:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800fff:	c6 05 40 50 80 00 01 	movb   $0x1,0x805040
	curTextClr = (textClr << 8) ; //set text color by the given value
  801006:	8b 45 08             	mov    0x8(%ebp),%eax
  801009:	c1 e0 08             	shl    $0x8,%eax
  80100c:	a3 2c 51 80 00       	mov    %eax,0x80512c
	va_start(ap, fmt);
  801011:	8d 45 0c             	lea    0xc(%ebp),%eax
  801014:	83 c0 04             	add    $0x4,%eax
  801017:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  80101a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80101d:	83 ec 08             	sub    $0x8,%esp
  801020:	ff 75 f4             	pushl  -0xc(%ebp)
  801023:	50                   	push   %eax
  801024:	e8 34 ff ff ff       	call   800f5d <vcprintf>
  801029:	83 c4 10             	add    $0x10,%esp
  80102c:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  80102f:	c7 05 2c 51 80 00 00 	movl   $0x700,0x80512c
  801036:	07 00 00 

	return cnt;
  801039:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80103c:	c9                   	leave  
  80103d:	c3                   	ret    

0080103e <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  80103e:	55                   	push   %ebp
  80103f:	89 e5                	mov    %esp,%ebp
  801041:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  801044:	e8 b0 16 00 00       	call   8026f9 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  801049:	8d 45 0c             	lea    0xc(%ebp),%eax
  80104c:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  80104f:	8b 45 08             	mov    0x8(%ebp),%eax
  801052:	83 ec 08             	sub    $0x8,%esp
  801055:	ff 75 f4             	pushl  -0xc(%ebp)
  801058:	50                   	push   %eax
  801059:	e8 ff fe ff ff       	call   800f5d <vcprintf>
  80105e:	83 c4 10             	add    $0x10,%esp
  801061:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  801064:	e8 aa 16 00 00       	call   802713 <sys_unlock_cons>
	return cnt;
  801069:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80106c:	c9                   	leave  
  80106d:	c3                   	ret    

0080106e <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  80106e:	55                   	push   %ebp
  80106f:	89 e5                	mov    %esp,%ebp
  801071:	53                   	push   %ebx
  801072:	83 ec 14             	sub    $0x14,%esp
  801075:	8b 45 10             	mov    0x10(%ebp),%eax
  801078:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80107b:	8b 45 14             	mov    0x14(%ebp),%eax
  80107e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  801081:	8b 45 18             	mov    0x18(%ebp),%eax
  801084:	ba 00 00 00 00       	mov    $0x0,%edx
  801089:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80108c:	77 55                	ja     8010e3 <printnum+0x75>
  80108e:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  801091:	72 05                	jb     801098 <printnum+0x2a>
  801093:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801096:	77 4b                	ja     8010e3 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  801098:	8b 45 1c             	mov    0x1c(%ebp),%eax
  80109b:	8d 58 ff             	lea    -0x1(%eax),%ebx
  80109e:	8b 45 18             	mov    0x18(%ebp),%eax
  8010a1:	ba 00 00 00 00       	mov    $0x0,%edx
  8010a6:	52                   	push   %edx
  8010a7:	50                   	push   %eax
  8010a8:	ff 75 f4             	pushl  -0xc(%ebp)
  8010ab:	ff 75 f0             	pushl  -0x10(%ebp)
  8010ae:	e8 69 28 00 00       	call   80391c <__udivdi3>
  8010b3:	83 c4 10             	add    $0x10,%esp
  8010b6:	83 ec 04             	sub    $0x4,%esp
  8010b9:	ff 75 20             	pushl  0x20(%ebp)
  8010bc:	53                   	push   %ebx
  8010bd:	ff 75 18             	pushl  0x18(%ebp)
  8010c0:	52                   	push   %edx
  8010c1:	50                   	push   %eax
  8010c2:	ff 75 0c             	pushl  0xc(%ebp)
  8010c5:	ff 75 08             	pushl  0x8(%ebp)
  8010c8:	e8 a1 ff ff ff       	call   80106e <printnum>
  8010cd:	83 c4 20             	add    $0x20,%esp
  8010d0:	eb 1a                	jmp    8010ec <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8010d2:	83 ec 08             	sub    $0x8,%esp
  8010d5:	ff 75 0c             	pushl  0xc(%ebp)
  8010d8:	ff 75 20             	pushl  0x20(%ebp)
  8010db:	8b 45 08             	mov    0x8(%ebp),%eax
  8010de:	ff d0                	call   *%eax
  8010e0:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  8010e3:	ff 4d 1c             	decl   0x1c(%ebp)
  8010e6:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  8010ea:	7f e6                	jg     8010d2 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8010ec:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8010ef:	bb 00 00 00 00       	mov    $0x0,%ebx
  8010f4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010f7:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010fa:	53                   	push   %ebx
  8010fb:	51                   	push   %ecx
  8010fc:	52                   	push   %edx
  8010fd:	50                   	push   %eax
  8010fe:	e8 29 29 00 00       	call   803a2c <__umoddi3>
  801103:	83 c4 10             	add    $0x10,%esp
  801106:	05 74 42 80 00       	add    $0x804274,%eax
  80110b:	8a 00                	mov    (%eax),%al
  80110d:	0f be c0             	movsbl %al,%eax
  801110:	83 ec 08             	sub    $0x8,%esp
  801113:	ff 75 0c             	pushl  0xc(%ebp)
  801116:	50                   	push   %eax
  801117:	8b 45 08             	mov    0x8(%ebp),%eax
  80111a:	ff d0                	call   *%eax
  80111c:	83 c4 10             	add    $0x10,%esp
}
  80111f:	90                   	nop
  801120:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801123:	c9                   	leave  
  801124:	c3                   	ret    

00801125 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  801125:	55                   	push   %ebp
  801126:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  801128:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80112c:	7e 1c                	jle    80114a <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  80112e:	8b 45 08             	mov    0x8(%ebp),%eax
  801131:	8b 00                	mov    (%eax),%eax
  801133:	8d 50 08             	lea    0x8(%eax),%edx
  801136:	8b 45 08             	mov    0x8(%ebp),%eax
  801139:	89 10                	mov    %edx,(%eax)
  80113b:	8b 45 08             	mov    0x8(%ebp),%eax
  80113e:	8b 00                	mov    (%eax),%eax
  801140:	83 e8 08             	sub    $0x8,%eax
  801143:	8b 50 04             	mov    0x4(%eax),%edx
  801146:	8b 00                	mov    (%eax),%eax
  801148:	eb 40                	jmp    80118a <getuint+0x65>
	else if (lflag)
  80114a:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80114e:	74 1e                	je     80116e <getuint+0x49>
		return va_arg(*ap, unsigned long);
  801150:	8b 45 08             	mov    0x8(%ebp),%eax
  801153:	8b 00                	mov    (%eax),%eax
  801155:	8d 50 04             	lea    0x4(%eax),%edx
  801158:	8b 45 08             	mov    0x8(%ebp),%eax
  80115b:	89 10                	mov    %edx,(%eax)
  80115d:	8b 45 08             	mov    0x8(%ebp),%eax
  801160:	8b 00                	mov    (%eax),%eax
  801162:	83 e8 04             	sub    $0x4,%eax
  801165:	8b 00                	mov    (%eax),%eax
  801167:	ba 00 00 00 00       	mov    $0x0,%edx
  80116c:	eb 1c                	jmp    80118a <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  80116e:	8b 45 08             	mov    0x8(%ebp),%eax
  801171:	8b 00                	mov    (%eax),%eax
  801173:	8d 50 04             	lea    0x4(%eax),%edx
  801176:	8b 45 08             	mov    0x8(%ebp),%eax
  801179:	89 10                	mov    %edx,(%eax)
  80117b:	8b 45 08             	mov    0x8(%ebp),%eax
  80117e:	8b 00                	mov    (%eax),%eax
  801180:	83 e8 04             	sub    $0x4,%eax
  801183:	8b 00                	mov    (%eax),%eax
  801185:	ba 00 00 00 00       	mov    $0x0,%edx
}
  80118a:	5d                   	pop    %ebp
  80118b:	c3                   	ret    

0080118c <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  80118c:	55                   	push   %ebp
  80118d:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80118f:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  801193:	7e 1c                	jle    8011b1 <getint+0x25>
		return va_arg(*ap, long long);
  801195:	8b 45 08             	mov    0x8(%ebp),%eax
  801198:	8b 00                	mov    (%eax),%eax
  80119a:	8d 50 08             	lea    0x8(%eax),%edx
  80119d:	8b 45 08             	mov    0x8(%ebp),%eax
  8011a0:	89 10                	mov    %edx,(%eax)
  8011a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8011a5:	8b 00                	mov    (%eax),%eax
  8011a7:	83 e8 08             	sub    $0x8,%eax
  8011aa:	8b 50 04             	mov    0x4(%eax),%edx
  8011ad:	8b 00                	mov    (%eax),%eax
  8011af:	eb 38                	jmp    8011e9 <getint+0x5d>
	else if (lflag)
  8011b1:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8011b5:	74 1a                	je     8011d1 <getint+0x45>
		return va_arg(*ap, long);
  8011b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ba:	8b 00                	mov    (%eax),%eax
  8011bc:	8d 50 04             	lea    0x4(%eax),%edx
  8011bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8011c2:	89 10                	mov    %edx,(%eax)
  8011c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8011c7:	8b 00                	mov    (%eax),%eax
  8011c9:	83 e8 04             	sub    $0x4,%eax
  8011cc:	8b 00                	mov    (%eax),%eax
  8011ce:	99                   	cltd   
  8011cf:	eb 18                	jmp    8011e9 <getint+0x5d>
	else
		return va_arg(*ap, int);
  8011d1:	8b 45 08             	mov    0x8(%ebp),%eax
  8011d4:	8b 00                	mov    (%eax),%eax
  8011d6:	8d 50 04             	lea    0x4(%eax),%edx
  8011d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8011dc:	89 10                	mov    %edx,(%eax)
  8011de:	8b 45 08             	mov    0x8(%ebp),%eax
  8011e1:	8b 00                	mov    (%eax),%eax
  8011e3:	83 e8 04             	sub    $0x4,%eax
  8011e6:	8b 00                	mov    (%eax),%eax
  8011e8:	99                   	cltd   
}
  8011e9:	5d                   	pop    %ebp
  8011ea:	c3                   	ret    

008011eb <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8011eb:	55                   	push   %ebp
  8011ec:	89 e5                	mov    %esp,%ebp
  8011ee:	56                   	push   %esi
  8011ef:	53                   	push   %ebx
  8011f0:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8011f3:	eb 17                	jmp    80120c <vprintfmt+0x21>
			if (ch == '\0')
  8011f5:	85 db                	test   %ebx,%ebx
  8011f7:	0f 84 c1 03 00 00    	je     8015be <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8011fd:	83 ec 08             	sub    $0x8,%esp
  801200:	ff 75 0c             	pushl  0xc(%ebp)
  801203:	53                   	push   %ebx
  801204:	8b 45 08             	mov    0x8(%ebp),%eax
  801207:	ff d0                	call   *%eax
  801209:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  80120c:	8b 45 10             	mov    0x10(%ebp),%eax
  80120f:	8d 50 01             	lea    0x1(%eax),%edx
  801212:	89 55 10             	mov    %edx,0x10(%ebp)
  801215:	8a 00                	mov    (%eax),%al
  801217:	0f b6 d8             	movzbl %al,%ebx
  80121a:	83 fb 25             	cmp    $0x25,%ebx
  80121d:	75 d6                	jne    8011f5 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  80121f:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  801223:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  80122a:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  801231:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  801238:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  80123f:	8b 45 10             	mov    0x10(%ebp),%eax
  801242:	8d 50 01             	lea    0x1(%eax),%edx
  801245:	89 55 10             	mov    %edx,0x10(%ebp)
  801248:	8a 00                	mov    (%eax),%al
  80124a:	0f b6 d8             	movzbl %al,%ebx
  80124d:	8d 43 dd             	lea    -0x23(%ebx),%eax
  801250:	83 f8 5b             	cmp    $0x5b,%eax
  801253:	0f 87 3d 03 00 00    	ja     801596 <vprintfmt+0x3ab>
  801259:	8b 04 85 98 42 80 00 	mov    0x804298(,%eax,4),%eax
  801260:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  801262:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  801266:	eb d7                	jmp    80123f <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  801268:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  80126c:	eb d1                	jmp    80123f <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80126e:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  801275:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801278:	89 d0                	mov    %edx,%eax
  80127a:	c1 e0 02             	shl    $0x2,%eax
  80127d:	01 d0                	add    %edx,%eax
  80127f:	01 c0                	add    %eax,%eax
  801281:	01 d8                	add    %ebx,%eax
  801283:	83 e8 30             	sub    $0x30,%eax
  801286:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  801289:	8b 45 10             	mov    0x10(%ebp),%eax
  80128c:	8a 00                	mov    (%eax),%al
  80128e:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  801291:	83 fb 2f             	cmp    $0x2f,%ebx
  801294:	7e 3e                	jle    8012d4 <vprintfmt+0xe9>
  801296:	83 fb 39             	cmp    $0x39,%ebx
  801299:	7f 39                	jg     8012d4 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80129b:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  80129e:	eb d5                	jmp    801275 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  8012a0:	8b 45 14             	mov    0x14(%ebp),%eax
  8012a3:	83 c0 04             	add    $0x4,%eax
  8012a6:	89 45 14             	mov    %eax,0x14(%ebp)
  8012a9:	8b 45 14             	mov    0x14(%ebp),%eax
  8012ac:	83 e8 04             	sub    $0x4,%eax
  8012af:	8b 00                	mov    (%eax),%eax
  8012b1:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  8012b4:	eb 1f                	jmp    8012d5 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  8012b6:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8012ba:	79 83                	jns    80123f <vprintfmt+0x54>
				width = 0;
  8012bc:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  8012c3:	e9 77 ff ff ff       	jmp    80123f <vprintfmt+0x54>

		case '#':
			altflag = 1;
  8012c8:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  8012cf:	e9 6b ff ff ff       	jmp    80123f <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  8012d4:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  8012d5:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8012d9:	0f 89 60 ff ff ff    	jns    80123f <vprintfmt+0x54>
				width = precision, precision = -1;
  8012df:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8012e2:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8012e5:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  8012ec:	e9 4e ff ff ff       	jmp    80123f <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8012f1:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8012f4:	e9 46 ff ff ff       	jmp    80123f <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8012f9:	8b 45 14             	mov    0x14(%ebp),%eax
  8012fc:	83 c0 04             	add    $0x4,%eax
  8012ff:	89 45 14             	mov    %eax,0x14(%ebp)
  801302:	8b 45 14             	mov    0x14(%ebp),%eax
  801305:	83 e8 04             	sub    $0x4,%eax
  801308:	8b 00                	mov    (%eax),%eax
  80130a:	83 ec 08             	sub    $0x8,%esp
  80130d:	ff 75 0c             	pushl  0xc(%ebp)
  801310:	50                   	push   %eax
  801311:	8b 45 08             	mov    0x8(%ebp),%eax
  801314:	ff d0                	call   *%eax
  801316:	83 c4 10             	add    $0x10,%esp
			break;
  801319:	e9 9b 02 00 00       	jmp    8015b9 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  80131e:	8b 45 14             	mov    0x14(%ebp),%eax
  801321:	83 c0 04             	add    $0x4,%eax
  801324:	89 45 14             	mov    %eax,0x14(%ebp)
  801327:	8b 45 14             	mov    0x14(%ebp),%eax
  80132a:	83 e8 04             	sub    $0x4,%eax
  80132d:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  80132f:	85 db                	test   %ebx,%ebx
  801331:	79 02                	jns    801335 <vprintfmt+0x14a>
				err = -err;
  801333:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  801335:	83 fb 64             	cmp    $0x64,%ebx
  801338:	7f 0b                	jg     801345 <vprintfmt+0x15a>
  80133a:	8b 34 9d e0 40 80 00 	mov    0x8040e0(,%ebx,4),%esi
  801341:	85 f6                	test   %esi,%esi
  801343:	75 19                	jne    80135e <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  801345:	53                   	push   %ebx
  801346:	68 85 42 80 00       	push   $0x804285
  80134b:	ff 75 0c             	pushl  0xc(%ebp)
  80134e:	ff 75 08             	pushl  0x8(%ebp)
  801351:	e8 70 02 00 00       	call   8015c6 <printfmt>
  801356:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  801359:	e9 5b 02 00 00       	jmp    8015b9 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  80135e:	56                   	push   %esi
  80135f:	68 8e 42 80 00       	push   $0x80428e
  801364:	ff 75 0c             	pushl  0xc(%ebp)
  801367:	ff 75 08             	pushl  0x8(%ebp)
  80136a:	e8 57 02 00 00       	call   8015c6 <printfmt>
  80136f:	83 c4 10             	add    $0x10,%esp
			break;
  801372:	e9 42 02 00 00       	jmp    8015b9 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  801377:	8b 45 14             	mov    0x14(%ebp),%eax
  80137a:	83 c0 04             	add    $0x4,%eax
  80137d:	89 45 14             	mov    %eax,0x14(%ebp)
  801380:	8b 45 14             	mov    0x14(%ebp),%eax
  801383:	83 e8 04             	sub    $0x4,%eax
  801386:	8b 30                	mov    (%eax),%esi
  801388:	85 f6                	test   %esi,%esi
  80138a:	75 05                	jne    801391 <vprintfmt+0x1a6>
				p = "(null)";
  80138c:	be 91 42 80 00       	mov    $0x804291,%esi
			if (width > 0 && padc != '-')
  801391:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801395:	7e 6d                	jle    801404 <vprintfmt+0x219>
  801397:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  80139b:	74 67                	je     801404 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  80139d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8013a0:	83 ec 08             	sub    $0x8,%esp
  8013a3:	50                   	push   %eax
  8013a4:	56                   	push   %esi
  8013a5:	e8 1e 03 00 00       	call   8016c8 <strnlen>
  8013aa:	83 c4 10             	add    $0x10,%esp
  8013ad:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  8013b0:	eb 16                	jmp    8013c8 <vprintfmt+0x1dd>
					putch(padc, putdat);
  8013b2:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  8013b6:	83 ec 08             	sub    $0x8,%esp
  8013b9:	ff 75 0c             	pushl  0xc(%ebp)
  8013bc:	50                   	push   %eax
  8013bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8013c0:	ff d0                	call   *%eax
  8013c2:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  8013c5:	ff 4d e4             	decl   -0x1c(%ebp)
  8013c8:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8013cc:	7f e4                	jg     8013b2 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8013ce:	eb 34                	jmp    801404 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  8013d0:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8013d4:	74 1c                	je     8013f2 <vprintfmt+0x207>
  8013d6:	83 fb 1f             	cmp    $0x1f,%ebx
  8013d9:	7e 05                	jle    8013e0 <vprintfmt+0x1f5>
  8013db:	83 fb 7e             	cmp    $0x7e,%ebx
  8013de:	7e 12                	jle    8013f2 <vprintfmt+0x207>
					putch('?', putdat);
  8013e0:	83 ec 08             	sub    $0x8,%esp
  8013e3:	ff 75 0c             	pushl  0xc(%ebp)
  8013e6:	6a 3f                	push   $0x3f
  8013e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8013eb:	ff d0                	call   *%eax
  8013ed:	83 c4 10             	add    $0x10,%esp
  8013f0:	eb 0f                	jmp    801401 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8013f2:	83 ec 08             	sub    $0x8,%esp
  8013f5:	ff 75 0c             	pushl  0xc(%ebp)
  8013f8:	53                   	push   %ebx
  8013f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8013fc:	ff d0                	call   *%eax
  8013fe:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  801401:	ff 4d e4             	decl   -0x1c(%ebp)
  801404:	89 f0                	mov    %esi,%eax
  801406:	8d 70 01             	lea    0x1(%eax),%esi
  801409:	8a 00                	mov    (%eax),%al
  80140b:	0f be d8             	movsbl %al,%ebx
  80140e:	85 db                	test   %ebx,%ebx
  801410:	74 24                	je     801436 <vprintfmt+0x24b>
  801412:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  801416:	78 b8                	js     8013d0 <vprintfmt+0x1e5>
  801418:	ff 4d e0             	decl   -0x20(%ebp)
  80141b:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80141f:	79 af                	jns    8013d0 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  801421:	eb 13                	jmp    801436 <vprintfmt+0x24b>
				putch(' ', putdat);
  801423:	83 ec 08             	sub    $0x8,%esp
  801426:	ff 75 0c             	pushl  0xc(%ebp)
  801429:	6a 20                	push   $0x20
  80142b:	8b 45 08             	mov    0x8(%ebp),%eax
  80142e:	ff d0                	call   *%eax
  801430:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  801433:	ff 4d e4             	decl   -0x1c(%ebp)
  801436:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80143a:	7f e7                	jg     801423 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  80143c:	e9 78 01 00 00       	jmp    8015b9 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  801441:	83 ec 08             	sub    $0x8,%esp
  801444:	ff 75 e8             	pushl  -0x18(%ebp)
  801447:	8d 45 14             	lea    0x14(%ebp),%eax
  80144a:	50                   	push   %eax
  80144b:	e8 3c fd ff ff       	call   80118c <getint>
  801450:	83 c4 10             	add    $0x10,%esp
  801453:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801456:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  801459:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80145c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80145f:	85 d2                	test   %edx,%edx
  801461:	79 23                	jns    801486 <vprintfmt+0x29b>
				putch('-', putdat);
  801463:	83 ec 08             	sub    $0x8,%esp
  801466:	ff 75 0c             	pushl  0xc(%ebp)
  801469:	6a 2d                	push   $0x2d
  80146b:	8b 45 08             	mov    0x8(%ebp),%eax
  80146e:	ff d0                	call   *%eax
  801470:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  801473:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801476:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801479:	f7 d8                	neg    %eax
  80147b:	83 d2 00             	adc    $0x0,%edx
  80147e:	f7 da                	neg    %edx
  801480:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801483:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  801486:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80148d:	e9 bc 00 00 00       	jmp    80154e <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  801492:	83 ec 08             	sub    $0x8,%esp
  801495:	ff 75 e8             	pushl  -0x18(%ebp)
  801498:	8d 45 14             	lea    0x14(%ebp),%eax
  80149b:	50                   	push   %eax
  80149c:	e8 84 fc ff ff       	call   801125 <getuint>
  8014a1:	83 c4 10             	add    $0x10,%esp
  8014a4:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8014a7:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  8014aa:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8014b1:	e9 98 00 00 00       	jmp    80154e <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  8014b6:	83 ec 08             	sub    $0x8,%esp
  8014b9:	ff 75 0c             	pushl  0xc(%ebp)
  8014bc:	6a 58                	push   $0x58
  8014be:	8b 45 08             	mov    0x8(%ebp),%eax
  8014c1:	ff d0                	call   *%eax
  8014c3:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8014c6:	83 ec 08             	sub    $0x8,%esp
  8014c9:	ff 75 0c             	pushl  0xc(%ebp)
  8014cc:	6a 58                	push   $0x58
  8014ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8014d1:	ff d0                	call   *%eax
  8014d3:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8014d6:	83 ec 08             	sub    $0x8,%esp
  8014d9:	ff 75 0c             	pushl  0xc(%ebp)
  8014dc:	6a 58                	push   $0x58
  8014de:	8b 45 08             	mov    0x8(%ebp),%eax
  8014e1:	ff d0                	call   *%eax
  8014e3:	83 c4 10             	add    $0x10,%esp
			break;
  8014e6:	e9 ce 00 00 00       	jmp    8015b9 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  8014eb:	83 ec 08             	sub    $0x8,%esp
  8014ee:	ff 75 0c             	pushl  0xc(%ebp)
  8014f1:	6a 30                	push   $0x30
  8014f3:	8b 45 08             	mov    0x8(%ebp),%eax
  8014f6:	ff d0                	call   *%eax
  8014f8:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  8014fb:	83 ec 08             	sub    $0x8,%esp
  8014fe:	ff 75 0c             	pushl  0xc(%ebp)
  801501:	6a 78                	push   $0x78
  801503:	8b 45 08             	mov    0x8(%ebp),%eax
  801506:	ff d0                	call   *%eax
  801508:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  80150b:	8b 45 14             	mov    0x14(%ebp),%eax
  80150e:	83 c0 04             	add    $0x4,%eax
  801511:	89 45 14             	mov    %eax,0x14(%ebp)
  801514:	8b 45 14             	mov    0x14(%ebp),%eax
  801517:	83 e8 04             	sub    $0x4,%eax
  80151a:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  80151c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80151f:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  801526:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  80152d:	eb 1f                	jmp    80154e <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  80152f:	83 ec 08             	sub    $0x8,%esp
  801532:	ff 75 e8             	pushl  -0x18(%ebp)
  801535:	8d 45 14             	lea    0x14(%ebp),%eax
  801538:	50                   	push   %eax
  801539:	e8 e7 fb ff ff       	call   801125 <getuint>
  80153e:	83 c4 10             	add    $0x10,%esp
  801541:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801544:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  801547:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  80154e:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  801552:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801555:	83 ec 04             	sub    $0x4,%esp
  801558:	52                   	push   %edx
  801559:	ff 75 e4             	pushl  -0x1c(%ebp)
  80155c:	50                   	push   %eax
  80155d:	ff 75 f4             	pushl  -0xc(%ebp)
  801560:	ff 75 f0             	pushl  -0x10(%ebp)
  801563:	ff 75 0c             	pushl  0xc(%ebp)
  801566:	ff 75 08             	pushl  0x8(%ebp)
  801569:	e8 00 fb ff ff       	call   80106e <printnum>
  80156e:	83 c4 20             	add    $0x20,%esp
			break;
  801571:	eb 46                	jmp    8015b9 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  801573:	83 ec 08             	sub    $0x8,%esp
  801576:	ff 75 0c             	pushl  0xc(%ebp)
  801579:	53                   	push   %ebx
  80157a:	8b 45 08             	mov    0x8(%ebp),%eax
  80157d:	ff d0                	call   *%eax
  80157f:	83 c4 10             	add    $0x10,%esp
			break;
  801582:	eb 35                	jmp    8015b9 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  801584:	c6 05 40 50 80 00 00 	movb   $0x0,0x805040
			break;
  80158b:	eb 2c                	jmp    8015b9 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  80158d:	c6 05 40 50 80 00 01 	movb   $0x1,0x805040
			break;
  801594:	eb 23                	jmp    8015b9 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  801596:	83 ec 08             	sub    $0x8,%esp
  801599:	ff 75 0c             	pushl  0xc(%ebp)
  80159c:	6a 25                	push   $0x25
  80159e:	8b 45 08             	mov    0x8(%ebp),%eax
  8015a1:	ff d0                	call   *%eax
  8015a3:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  8015a6:	ff 4d 10             	decl   0x10(%ebp)
  8015a9:	eb 03                	jmp    8015ae <vprintfmt+0x3c3>
  8015ab:	ff 4d 10             	decl   0x10(%ebp)
  8015ae:	8b 45 10             	mov    0x10(%ebp),%eax
  8015b1:	48                   	dec    %eax
  8015b2:	8a 00                	mov    (%eax),%al
  8015b4:	3c 25                	cmp    $0x25,%al
  8015b6:	75 f3                	jne    8015ab <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  8015b8:	90                   	nop
		}
	}
  8015b9:	e9 35 fc ff ff       	jmp    8011f3 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  8015be:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  8015bf:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8015c2:	5b                   	pop    %ebx
  8015c3:	5e                   	pop    %esi
  8015c4:	5d                   	pop    %ebp
  8015c5:	c3                   	ret    

008015c6 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  8015c6:	55                   	push   %ebp
  8015c7:	89 e5                	mov    %esp,%ebp
  8015c9:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  8015cc:	8d 45 10             	lea    0x10(%ebp),%eax
  8015cf:	83 c0 04             	add    $0x4,%eax
  8015d2:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  8015d5:	8b 45 10             	mov    0x10(%ebp),%eax
  8015d8:	ff 75 f4             	pushl  -0xc(%ebp)
  8015db:	50                   	push   %eax
  8015dc:	ff 75 0c             	pushl  0xc(%ebp)
  8015df:	ff 75 08             	pushl  0x8(%ebp)
  8015e2:	e8 04 fc ff ff       	call   8011eb <vprintfmt>
  8015e7:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  8015ea:	90                   	nop
  8015eb:	c9                   	leave  
  8015ec:	c3                   	ret    

008015ed <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  8015ed:	55                   	push   %ebp
  8015ee:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  8015f0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015f3:	8b 40 08             	mov    0x8(%eax),%eax
  8015f6:	8d 50 01             	lea    0x1(%eax),%edx
  8015f9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015fc:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  8015ff:	8b 45 0c             	mov    0xc(%ebp),%eax
  801602:	8b 10                	mov    (%eax),%edx
  801604:	8b 45 0c             	mov    0xc(%ebp),%eax
  801607:	8b 40 04             	mov    0x4(%eax),%eax
  80160a:	39 c2                	cmp    %eax,%edx
  80160c:	73 12                	jae    801620 <sprintputch+0x33>
		*b->buf++ = ch;
  80160e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801611:	8b 00                	mov    (%eax),%eax
  801613:	8d 48 01             	lea    0x1(%eax),%ecx
  801616:	8b 55 0c             	mov    0xc(%ebp),%edx
  801619:	89 0a                	mov    %ecx,(%edx)
  80161b:	8b 55 08             	mov    0x8(%ebp),%edx
  80161e:	88 10                	mov    %dl,(%eax)
}
  801620:	90                   	nop
  801621:	5d                   	pop    %ebp
  801622:	c3                   	ret    

00801623 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  801623:	55                   	push   %ebp
  801624:	89 e5                	mov    %esp,%ebp
  801626:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  801629:	8b 45 08             	mov    0x8(%ebp),%eax
  80162c:	89 45 ec             	mov    %eax,-0x14(%ebp)
  80162f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801632:	8d 50 ff             	lea    -0x1(%eax),%edx
  801635:	8b 45 08             	mov    0x8(%ebp),%eax
  801638:	01 d0                	add    %edx,%eax
  80163a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80163d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  801644:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801648:	74 06                	je     801650 <vsnprintf+0x2d>
  80164a:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80164e:	7f 07                	jg     801657 <vsnprintf+0x34>
		return -E_INVAL;
  801650:	b8 03 00 00 00       	mov    $0x3,%eax
  801655:	eb 20                	jmp    801677 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  801657:	ff 75 14             	pushl  0x14(%ebp)
  80165a:	ff 75 10             	pushl  0x10(%ebp)
  80165d:	8d 45 ec             	lea    -0x14(%ebp),%eax
  801660:	50                   	push   %eax
  801661:	68 ed 15 80 00       	push   $0x8015ed
  801666:	e8 80 fb ff ff       	call   8011eb <vprintfmt>
  80166b:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  80166e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801671:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  801674:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801677:	c9                   	leave  
  801678:	c3                   	ret    

00801679 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  801679:	55                   	push   %ebp
  80167a:	89 e5                	mov    %esp,%ebp
  80167c:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  80167f:	8d 45 10             	lea    0x10(%ebp),%eax
  801682:	83 c0 04             	add    $0x4,%eax
  801685:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  801688:	8b 45 10             	mov    0x10(%ebp),%eax
  80168b:	ff 75 f4             	pushl  -0xc(%ebp)
  80168e:	50                   	push   %eax
  80168f:	ff 75 0c             	pushl  0xc(%ebp)
  801692:	ff 75 08             	pushl  0x8(%ebp)
  801695:	e8 89 ff ff ff       	call   801623 <vsnprintf>
  80169a:	83 c4 10             	add    $0x10,%esp
  80169d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  8016a0:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8016a3:	c9                   	leave  
  8016a4:	c3                   	ret    

008016a5 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  8016a5:	55                   	push   %ebp
  8016a6:	89 e5                	mov    %esp,%ebp
  8016a8:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  8016ab:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8016b2:	eb 06                	jmp    8016ba <strlen+0x15>
		n++;
  8016b4:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  8016b7:	ff 45 08             	incl   0x8(%ebp)
  8016ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8016bd:	8a 00                	mov    (%eax),%al
  8016bf:	84 c0                	test   %al,%al
  8016c1:	75 f1                	jne    8016b4 <strlen+0xf>
		n++;
	return n;
  8016c3:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8016c6:	c9                   	leave  
  8016c7:	c3                   	ret    

008016c8 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  8016c8:	55                   	push   %ebp
  8016c9:	89 e5                	mov    %esp,%ebp
  8016cb:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8016ce:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8016d5:	eb 09                	jmp    8016e0 <strnlen+0x18>
		n++;
  8016d7:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8016da:	ff 45 08             	incl   0x8(%ebp)
  8016dd:	ff 4d 0c             	decl   0xc(%ebp)
  8016e0:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8016e4:	74 09                	je     8016ef <strnlen+0x27>
  8016e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8016e9:	8a 00                	mov    (%eax),%al
  8016eb:	84 c0                	test   %al,%al
  8016ed:	75 e8                	jne    8016d7 <strnlen+0xf>
		n++;
	return n;
  8016ef:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8016f2:	c9                   	leave  
  8016f3:	c3                   	ret    

008016f4 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  8016f4:	55                   	push   %ebp
  8016f5:	89 e5                	mov    %esp,%ebp
  8016f7:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  8016fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8016fd:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  801700:	90                   	nop
  801701:	8b 45 08             	mov    0x8(%ebp),%eax
  801704:	8d 50 01             	lea    0x1(%eax),%edx
  801707:	89 55 08             	mov    %edx,0x8(%ebp)
  80170a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80170d:	8d 4a 01             	lea    0x1(%edx),%ecx
  801710:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  801713:	8a 12                	mov    (%edx),%dl
  801715:	88 10                	mov    %dl,(%eax)
  801717:	8a 00                	mov    (%eax),%al
  801719:	84 c0                	test   %al,%al
  80171b:	75 e4                	jne    801701 <strcpy+0xd>
		/* do nothing */;
	return ret;
  80171d:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801720:	c9                   	leave  
  801721:	c3                   	ret    

00801722 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  801722:	55                   	push   %ebp
  801723:	89 e5                	mov    %esp,%ebp
  801725:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  801728:	8b 45 08             	mov    0x8(%ebp),%eax
  80172b:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  80172e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801735:	eb 1f                	jmp    801756 <strncpy+0x34>
		*dst++ = *src;
  801737:	8b 45 08             	mov    0x8(%ebp),%eax
  80173a:	8d 50 01             	lea    0x1(%eax),%edx
  80173d:	89 55 08             	mov    %edx,0x8(%ebp)
  801740:	8b 55 0c             	mov    0xc(%ebp),%edx
  801743:	8a 12                	mov    (%edx),%dl
  801745:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  801747:	8b 45 0c             	mov    0xc(%ebp),%eax
  80174a:	8a 00                	mov    (%eax),%al
  80174c:	84 c0                	test   %al,%al
  80174e:	74 03                	je     801753 <strncpy+0x31>
			src++;
  801750:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  801753:	ff 45 fc             	incl   -0x4(%ebp)
  801756:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801759:	3b 45 10             	cmp    0x10(%ebp),%eax
  80175c:	72 d9                	jb     801737 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  80175e:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801761:	c9                   	leave  
  801762:	c3                   	ret    

00801763 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  801763:	55                   	push   %ebp
  801764:	89 e5                	mov    %esp,%ebp
  801766:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  801769:	8b 45 08             	mov    0x8(%ebp),%eax
  80176c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  80176f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801773:	74 30                	je     8017a5 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  801775:	eb 16                	jmp    80178d <strlcpy+0x2a>
			*dst++ = *src++;
  801777:	8b 45 08             	mov    0x8(%ebp),%eax
  80177a:	8d 50 01             	lea    0x1(%eax),%edx
  80177d:	89 55 08             	mov    %edx,0x8(%ebp)
  801780:	8b 55 0c             	mov    0xc(%ebp),%edx
  801783:	8d 4a 01             	lea    0x1(%edx),%ecx
  801786:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  801789:	8a 12                	mov    (%edx),%dl
  80178b:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  80178d:	ff 4d 10             	decl   0x10(%ebp)
  801790:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801794:	74 09                	je     80179f <strlcpy+0x3c>
  801796:	8b 45 0c             	mov    0xc(%ebp),%eax
  801799:	8a 00                	mov    (%eax),%al
  80179b:	84 c0                	test   %al,%al
  80179d:	75 d8                	jne    801777 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  80179f:	8b 45 08             	mov    0x8(%ebp),%eax
  8017a2:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  8017a5:	8b 55 08             	mov    0x8(%ebp),%edx
  8017a8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8017ab:	29 c2                	sub    %eax,%edx
  8017ad:	89 d0                	mov    %edx,%eax
}
  8017af:	c9                   	leave  
  8017b0:	c3                   	ret    

008017b1 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  8017b1:	55                   	push   %ebp
  8017b2:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  8017b4:	eb 06                	jmp    8017bc <strcmp+0xb>
		p++, q++;
  8017b6:	ff 45 08             	incl   0x8(%ebp)
  8017b9:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  8017bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8017bf:	8a 00                	mov    (%eax),%al
  8017c1:	84 c0                	test   %al,%al
  8017c3:	74 0e                	je     8017d3 <strcmp+0x22>
  8017c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8017c8:	8a 10                	mov    (%eax),%dl
  8017ca:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017cd:	8a 00                	mov    (%eax),%al
  8017cf:	38 c2                	cmp    %al,%dl
  8017d1:	74 e3                	je     8017b6 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  8017d3:	8b 45 08             	mov    0x8(%ebp),%eax
  8017d6:	8a 00                	mov    (%eax),%al
  8017d8:	0f b6 d0             	movzbl %al,%edx
  8017db:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017de:	8a 00                	mov    (%eax),%al
  8017e0:	0f b6 c0             	movzbl %al,%eax
  8017e3:	29 c2                	sub    %eax,%edx
  8017e5:	89 d0                	mov    %edx,%eax
}
  8017e7:	5d                   	pop    %ebp
  8017e8:	c3                   	ret    

008017e9 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  8017e9:	55                   	push   %ebp
  8017ea:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  8017ec:	eb 09                	jmp    8017f7 <strncmp+0xe>
		n--, p++, q++;
  8017ee:	ff 4d 10             	decl   0x10(%ebp)
  8017f1:	ff 45 08             	incl   0x8(%ebp)
  8017f4:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  8017f7:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8017fb:	74 17                	je     801814 <strncmp+0x2b>
  8017fd:	8b 45 08             	mov    0x8(%ebp),%eax
  801800:	8a 00                	mov    (%eax),%al
  801802:	84 c0                	test   %al,%al
  801804:	74 0e                	je     801814 <strncmp+0x2b>
  801806:	8b 45 08             	mov    0x8(%ebp),%eax
  801809:	8a 10                	mov    (%eax),%dl
  80180b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80180e:	8a 00                	mov    (%eax),%al
  801810:	38 c2                	cmp    %al,%dl
  801812:	74 da                	je     8017ee <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  801814:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801818:	75 07                	jne    801821 <strncmp+0x38>
		return 0;
  80181a:	b8 00 00 00 00       	mov    $0x0,%eax
  80181f:	eb 14                	jmp    801835 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  801821:	8b 45 08             	mov    0x8(%ebp),%eax
  801824:	8a 00                	mov    (%eax),%al
  801826:	0f b6 d0             	movzbl %al,%edx
  801829:	8b 45 0c             	mov    0xc(%ebp),%eax
  80182c:	8a 00                	mov    (%eax),%al
  80182e:	0f b6 c0             	movzbl %al,%eax
  801831:	29 c2                	sub    %eax,%edx
  801833:	89 d0                	mov    %edx,%eax
}
  801835:	5d                   	pop    %ebp
  801836:	c3                   	ret    

00801837 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  801837:	55                   	push   %ebp
  801838:	89 e5                	mov    %esp,%ebp
  80183a:	83 ec 04             	sub    $0x4,%esp
  80183d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801840:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801843:	eb 12                	jmp    801857 <strchr+0x20>
		if (*s == c)
  801845:	8b 45 08             	mov    0x8(%ebp),%eax
  801848:	8a 00                	mov    (%eax),%al
  80184a:	3a 45 fc             	cmp    -0x4(%ebp),%al
  80184d:	75 05                	jne    801854 <strchr+0x1d>
			return (char *) s;
  80184f:	8b 45 08             	mov    0x8(%ebp),%eax
  801852:	eb 11                	jmp    801865 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  801854:	ff 45 08             	incl   0x8(%ebp)
  801857:	8b 45 08             	mov    0x8(%ebp),%eax
  80185a:	8a 00                	mov    (%eax),%al
  80185c:	84 c0                	test   %al,%al
  80185e:	75 e5                	jne    801845 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  801860:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801865:	c9                   	leave  
  801866:	c3                   	ret    

00801867 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  801867:	55                   	push   %ebp
  801868:	89 e5                	mov    %esp,%ebp
  80186a:	83 ec 04             	sub    $0x4,%esp
  80186d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801870:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801873:	eb 0d                	jmp    801882 <strfind+0x1b>
		if (*s == c)
  801875:	8b 45 08             	mov    0x8(%ebp),%eax
  801878:	8a 00                	mov    (%eax),%al
  80187a:	3a 45 fc             	cmp    -0x4(%ebp),%al
  80187d:	74 0e                	je     80188d <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  80187f:	ff 45 08             	incl   0x8(%ebp)
  801882:	8b 45 08             	mov    0x8(%ebp),%eax
  801885:	8a 00                	mov    (%eax),%al
  801887:	84 c0                	test   %al,%al
  801889:	75 ea                	jne    801875 <strfind+0xe>
  80188b:	eb 01                	jmp    80188e <strfind+0x27>
		if (*s == c)
			break;
  80188d:	90                   	nop
	return (char *) s;
  80188e:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801891:	c9                   	leave  
  801892:	c3                   	ret    

00801893 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  801893:	55                   	push   %ebp
  801894:	89 e5                	mov    %esp,%ebp
  801896:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  801899:	8b 45 08             	mov    0x8(%ebp),%eax
  80189c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  80189f:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8018a3:	76 63                	jbe    801908 <memset+0x75>
		uint64 data_block = c;
  8018a5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018a8:	99                   	cltd   
  8018a9:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8018ac:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  8018af:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018b2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8018b5:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  8018b9:	c1 e0 08             	shl    $0x8,%eax
  8018bc:	09 45 f0             	or     %eax,-0x10(%ebp)
  8018bf:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  8018c2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018c5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8018c8:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  8018cc:	c1 e0 10             	shl    $0x10,%eax
  8018cf:	09 45 f0             	or     %eax,-0x10(%ebp)
  8018d2:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  8018d5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018d8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8018db:	89 c2                	mov    %eax,%edx
  8018dd:	b8 00 00 00 00       	mov    $0x0,%eax
  8018e2:	09 45 f0             	or     %eax,-0x10(%ebp)
  8018e5:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  8018e8:	eb 18                	jmp    801902 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  8018ea:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8018ed:	8d 41 08             	lea    0x8(%ecx),%eax
  8018f0:	89 45 fc             	mov    %eax,-0x4(%ebp)
  8018f3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018f6:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8018f9:	89 01                	mov    %eax,(%ecx)
  8018fb:	89 51 04             	mov    %edx,0x4(%ecx)
  8018fe:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  801902:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801906:	77 e2                	ja     8018ea <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  801908:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80190c:	74 23                	je     801931 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  80190e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801911:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  801914:	eb 0e                	jmp    801924 <memset+0x91>
			*p8++ = (uint8)c;
  801916:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801919:	8d 50 01             	lea    0x1(%eax),%edx
  80191c:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80191f:	8b 55 0c             	mov    0xc(%ebp),%edx
  801922:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  801924:	8b 45 10             	mov    0x10(%ebp),%eax
  801927:	8d 50 ff             	lea    -0x1(%eax),%edx
  80192a:	89 55 10             	mov    %edx,0x10(%ebp)
  80192d:	85 c0                	test   %eax,%eax
  80192f:	75 e5                	jne    801916 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  801931:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801934:	c9                   	leave  
  801935:	c3                   	ret    

00801936 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  801936:	55                   	push   %ebp
  801937:	89 e5                	mov    %esp,%ebp
  801939:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  80193c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80193f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  801942:	8b 45 08             	mov    0x8(%ebp),%eax
  801945:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  801948:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80194c:	76 24                	jbe    801972 <memcpy+0x3c>
		while(n >= 8){
  80194e:	eb 1c                	jmp    80196c <memcpy+0x36>
			*d64 = *s64;
  801950:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801953:	8b 50 04             	mov    0x4(%eax),%edx
  801956:	8b 00                	mov    (%eax),%eax
  801958:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80195b:	89 01                	mov    %eax,(%ecx)
  80195d:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  801960:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  801964:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  801968:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  80196c:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801970:	77 de                	ja     801950 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  801972:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801976:	74 31                	je     8019a9 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  801978:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80197b:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  80197e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801981:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  801984:	eb 16                	jmp    80199c <memcpy+0x66>
			*d8++ = *s8++;
  801986:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801989:	8d 50 01             	lea    0x1(%eax),%edx
  80198c:	89 55 f0             	mov    %edx,-0x10(%ebp)
  80198f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801992:	8d 4a 01             	lea    0x1(%edx),%ecx
  801995:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  801998:	8a 12                	mov    (%edx),%dl
  80199a:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  80199c:	8b 45 10             	mov    0x10(%ebp),%eax
  80199f:	8d 50 ff             	lea    -0x1(%eax),%edx
  8019a2:	89 55 10             	mov    %edx,0x10(%ebp)
  8019a5:	85 c0                	test   %eax,%eax
  8019a7:	75 dd                	jne    801986 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  8019a9:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8019ac:	c9                   	leave  
  8019ad:	c3                   	ret    

008019ae <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  8019ae:	55                   	push   %ebp
  8019af:	89 e5                	mov    %esp,%ebp
  8019b1:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  8019b4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019b7:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  8019ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8019bd:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  8019c0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8019c3:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8019c6:	73 50                	jae    801a18 <memmove+0x6a>
  8019c8:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8019cb:	8b 45 10             	mov    0x10(%ebp),%eax
  8019ce:	01 d0                	add    %edx,%eax
  8019d0:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8019d3:	76 43                	jbe    801a18 <memmove+0x6a>
		s += n;
  8019d5:	8b 45 10             	mov    0x10(%ebp),%eax
  8019d8:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  8019db:	8b 45 10             	mov    0x10(%ebp),%eax
  8019de:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  8019e1:	eb 10                	jmp    8019f3 <memmove+0x45>
			*--d = *--s;
  8019e3:	ff 4d f8             	decl   -0x8(%ebp)
  8019e6:	ff 4d fc             	decl   -0x4(%ebp)
  8019e9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8019ec:	8a 10                	mov    (%eax),%dl
  8019ee:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8019f1:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8019f3:	8b 45 10             	mov    0x10(%ebp),%eax
  8019f6:	8d 50 ff             	lea    -0x1(%eax),%edx
  8019f9:	89 55 10             	mov    %edx,0x10(%ebp)
  8019fc:	85 c0                	test   %eax,%eax
  8019fe:	75 e3                	jne    8019e3 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  801a00:	eb 23                	jmp    801a25 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  801a02:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801a05:	8d 50 01             	lea    0x1(%eax),%edx
  801a08:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801a0b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801a0e:	8d 4a 01             	lea    0x1(%edx),%ecx
  801a11:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  801a14:	8a 12                	mov    (%edx),%dl
  801a16:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  801a18:	8b 45 10             	mov    0x10(%ebp),%eax
  801a1b:	8d 50 ff             	lea    -0x1(%eax),%edx
  801a1e:	89 55 10             	mov    %edx,0x10(%ebp)
  801a21:	85 c0                	test   %eax,%eax
  801a23:	75 dd                	jne    801a02 <memmove+0x54>
			*d++ = *s++;

	return dst;
  801a25:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801a28:	c9                   	leave  
  801a29:	c3                   	ret    

00801a2a <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801a2a:	55                   	push   %ebp
  801a2b:	89 e5                	mov    %esp,%ebp
  801a2d:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  801a30:	8b 45 08             	mov    0x8(%ebp),%eax
  801a33:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  801a36:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a39:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  801a3c:	eb 2a                	jmp    801a68 <memcmp+0x3e>
		if (*s1 != *s2)
  801a3e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801a41:	8a 10                	mov    (%eax),%dl
  801a43:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801a46:	8a 00                	mov    (%eax),%al
  801a48:	38 c2                	cmp    %al,%dl
  801a4a:	74 16                	je     801a62 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  801a4c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801a4f:	8a 00                	mov    (%eax),%al
  801a51:	0f b6 d0             	movzbl %al,%edx
  801a54:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801a57:	8a 00                	mov    (%eax),%al
  801a59:	0f b6 c0             	movzbl %al,%eax
  801a5c:	29 c2                	sub    %eax,%edx
  801a5e:	89 d0                	mov    %edx,%eax
  801a60:	eb 18                	jmp    801a7a <memcmp+0x50>
		s1++, s2++;
  801a62:	ff 45 fc             	incl   -0x4(%ebp)
  801a65:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801a68:	8b 45 10             	mov    0x10(%ebp),%eax
  801a6b:	8d 50 ff             	lea    -0x1(%eax),%edx
  801a6e:	89 55 10             	mov    %edx,0x10(%ebp)
  801a71:	85 c0                	test   %eax,%eax
  801a73:	75 c9                	jne    801a3e <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  801a75:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801a7a:	c9                   	leave  
  801a7b:	c3                   	ret    

00801a7c <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  801a7c:	55                   	push   %ebp
  801a7d:	89 e5                	mov    %esp,%ebp
  801a7f:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  801a82:	8b 55 08             	mov    0x8(%ebp),%edx
  801a85:	8b 45 10             	mov    0x10(%ebp),%eax
  801a88:	01 d0                	add    %edx,%eax
  801a8a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801a8d:	eb 15                	jmp    801aa4 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801a8f:	8b 45 08             	mov    0x8(%ebp),%eax
  801a92:	8a 00                	mov    (%eax),%al
  801a94:	0f b6 d0             	movzbl %al,%edx
  801a97:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a9a:	0f b6 c0             	movzbl %al,%eax
  801a9d:	39 c2                	cmp    %eax,%edx
  801a9f:	74 0d                	je     801aae <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  801aa1:	ff 45 08             	incl   0x8(%ebp)
  801aa4:	8b 45 08             	mov    0x8(%ebp),%eax
  801aa7:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801aaa:	72 e3                	jb     801a8f <memfind+0x13>
  801aac:	eb 01                	jmp    801aaf <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801aae:	90                   	nop
	return (void *) s;
  801aaf:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801ab2:	c9                   	leave  
  801ab3:	c3                   	ret    

00801ab4 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  801ab4:	55                   	push   %ebp
  801ab5:	89 e5                	mov    %esp,%ebp
  801ab7:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801aba:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801ac1:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801ac8:	eb 03                	jmp    801acd <strtol+0x19>
		s++;
  801aca:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801acd:	8b 45 08             	mov    0x8(%ebp),%eax
  801ad0:	8a 00                	mov    (%eax),%al
  801ad2:	3c 20                	cmp    $0x20,%al
  801ad4:	74 f4                	je     801aca <strtol+0x16>
  801ad6:	8b 45 08             	mov    0x8(%ebp),%eax
  801ad9:	8a 00                	mov    (%eax),%al
  801adb:	3c 09                	cmp    $0x9,%al
  801add:	74 eb                	je     801aca <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801adf:	8b 45 08             	mov    0x8(%ebp),%eax
  801ae2:	8a 00                	mov    (%eax),%al
  801ae4:	3c 2b                	cmp    $0x2b,%al
  801ae6:	75 05                	jne    801aed <strtol+0x39>
		s++;
  801ae8:	ff 45 08             	incl   0x8(%ebp)
  801aeb:	eb 13                	jmp    801b00 <strtol+0x4c>
	else if (*s == '-')
  801aed:	8b 45 08             	mov    0x8(%ebp),%eax
  801af0:	8a 00                	mov    (%eax),%al
  801af2:	3c 2d                	cmp    $0x2d,%al
  801af4:	75 0a                	jne    801b00 <strtol+0x4c>
		s++, neg = 1;
  801af6:	ff 45 08             	incl   0x8(%ebp)
  801af9:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801b00:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801b04:	74 06                	je     801b0c <strtol+0x58>
  801b06:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801b0a:	75 20                	jne    801b2c <strtol+0x78>
  801b0c:	8b 45 08             	mov    0x8(%ebp),%eax
  801b0f:	8a 00                	mov    (%eax),%al
  801b11:	3c 30                	cmp    $0x30,%al
  801b13:	75 17                	jne    801b2c <strtol+0x78>
  801b15:	8b 45 08             	mov    0x8(%ebp),%eax
  801b18:	40                   	inc    %eax
  801b19:	8a 00                	mov    (%eax),%al
  801b1b:	3c 78                	cmp    $0x78,%al
  801b1d:	75 0d                	jne    801b2c <strtol+0x78>
		s += 2, base = 16;
  801b1f:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  801b23:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801b2a:	eb 28                	jmp    801b54 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801b2c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801b30:	75 15                	jne    801b47 <strtol+0x93>
  801b32:	8b 45 08             	mov    0x8(%ebp),%eax
  801b35:	8a 00                	mov    (%eax),%al
  801b37:	3c 30                	cmp    $0x30,%al
  801b39:	75 0c                	jne    801b47 <strtol+0x93>
		s++, base = 8;
  801b3b:	ff 45 08             	incl   0x8(%ebp)
  801b3e:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801b45:	eb 0d                	jmp    801b54 <strtol+0xa0>
	else if (base == 0)
  801b47:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801b4b:	75 07                	jne    801b54 <strtol+0xa0>
		base = 10;
  801b4d:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801b54:	8b 45 08             	mov    0x8(%ebp),%eax
  801b57:	8a 00                	mov    (%eax),%al
  801b59:	3c 2f                	cmp    $0x2f,%al
  801b5b:	7e 19                	jle    801b76 <strtol+0xc2>
  801b5d:	8b 45 08             	mov    0x8(%ebp),%eax
  801b60:	8a 00                	mov    (%eax),%al
  801b62:	3c 39                	cmp    $0x39,%al
  801b64:	7f 10                	jg     801b76 <strtol+0xc2>
			dig = *s - '0';
  801b66:	8b 45 08             	mov    0x8(%ebp),%eax
  801b69:	8a 00                	mov    (%eax),%al
  801b6b:	0f be c0             	movsbl %al,%eax
  801b6e:	83 e8 30             	sub    $0x30,%eax
  801b71:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801b74:	eb 42                	jmp    801bb8 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801b76:	8b 45 08             	mov    0x8(%ebp),%eax
  801b79:	8a 00                	mov    (%eax),%al
  801b7b:	3c 60                	cmp    $0x60,%al
  801b7d:	7e 19                	jle    801b98 <strtol+0xe4>
  801b7f:	8b 45 08             	mov    0x8(%ebp),%eax
  801b82:	8a 00                	mov    (%eax),%al
  801b84:	3c 7a                	cmp    $0x7a,%al
  801b86:	7f 10                	jg     801b98 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801b88:	8b 45 08             	mov    0x8(%ebp),%eax
  801b8b:	8a 00                	mov    (%eax),%al
  801b8d:	0f be c0             	movsbl %al,%eax
  801b90:	83 e8 57             	sub    $0x57,%eax
  801b93:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801b96:	eb 20                	jmp    801bb8 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801b98:	8b 45 08             	mov    0x8(%ebp),%eax
  801b9b:	8a 00                	mov    (%eax),%al
  801b9d:	3c 40                	cmp    $0x40,%al
  801b9f:	7e 39                	jle    801bda <strtol+0x126>
  801ba1:	8b 45 08             	mov    0x8(%ebp),%eax
  801ba4:	8a 00                	mov    (%eax),%al
  801ba6:	3c 5a                	cmp    $0x5a,%al
  801ba8:	7f 30                	jg     801bda <strtol+0x126>
			dig = *s - 'A' + 10;
  801baa:	8b 45 08             	mov    0x8(%ebp),%eax
  801bad:	8a 00                	mov    (%eax),%al
  801baf:	0f be c0             	movsbl %al,%eax
  801bb2:	83 e8 37             	sub    $0x37,%eax
  801bb5:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801bb8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801bbb:	3b 45 10             	cmp    0x10(%ebp),%eax
  801bbe:	7d 19                	jge    801bd9 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801bc0:	ff 45 08             	incl   0x8(%ebp)
  801bc3:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801bc6:	0f af 45 10          	imul   0x10(%ebp),%eax
  801bca:	89 c2                	mov    %eax,%edx
  801bcc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801bcf:	01 d0                	add    %edx,%eax
  801bd1:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801bd4:	e9 7b ff ff ff       	jmp    801b54 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801bd9:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801bda:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801bde:	74 08                	je     801be8 <strtol+0x134>
		*endptr = (char *) s;
  801be0:	8b 45 0c             	mov    0xc(%ebp),%eax
  801be3:	8b 55 08             	mov    0x8(%ebp),%edx
  801be6:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801be8:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801bec:	74 07                	je     801bf5 <strtol+0x141>
  801bee:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801bf1:	f7 d8                	neg    %eax
  801bf3:	eb 03                	jmp    801bf8 <strtol+0x144>
  801bf5:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801bf8:	c9                   	leave  
  801bf9:	c3                   	ret    

00801bfa <ltostr>:

void
ltostr(long value, char *str)
{
  801bfa:	55                   	push   %ebp
  801bfb:	89 e5                	mov    %esp,%ebp
  801bfd:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801c00:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801c07:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801c0e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801c12:	79 13                	jns    801c27 <ltostr+0x2d>
	{
		neg = 1;
  801c14:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801c1b:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c1e:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801c21:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801c24:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801c27:	8b 45 08             	mov    0x8(%ebp),%eax
  801c2a:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801c2f:	99                   	cltd   
  801c30:	f7 f9                	idiv   %ecx
  801c32:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801c35:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801c38:	8d 50 01             	lea    0x1(%eax),%edx
  801c3b:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801c3e:	89 c2                	mov    %eax,%edx
  801c40:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c43:	01 d0                	add    %edx,%eax
  801c45:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801c48:	83 c2 30             	add    $0x30,%edx
  801c4b:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801c4d:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801c50:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801c55:	f7 e9                	imul   %ecx
  801c57:	c1 fa 02             	sar    $0x2,%edx
  801c5a:	89 c8                	mov    %ecx,%eax
  801c5c:	c1 f8 1f             	sar    $0x1f,%eax
  801c5f:	29 c2                	sub    %eax,%edx
  801c61:	89 d0                	mov    %edx,%eax
  801c63:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801c66:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801c6a:	75 bb                	jne    801c27 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801c6c:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801c73:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801c76:	48                   	dec    %eax
  801c77:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801c7a:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801c7e:	74 3d                	je     801cbd <ltostr+0xc3>
		start = 1 ;
  801c80:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801c87:	eb 34                	jmp    801cbd <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801c89:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801c8c:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c8f:	01 d0                	add    %edx,%eax
  801c91:	8a 00                	mov    (%eax),%al
  801c93:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801c96:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801c99:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c9c:	01 c2                	add    %eax,%edx
  801c9e:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801ca1:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ca4:	01 c8                	add    %ecx,%eax
  801ca6:	8a 00                	mov    (%eax),%al
  801ca8:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801caa:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801cad:	8b 45 0c             	mov    0xc(%ebp),%eax
  801cb0:	01 c2                	add    %eax,%edx
  801cb2:	8a 45 eb             	mov    -0x15(%ebp),%al
  801cb5:	88 02                	mov    %al,(%edx)
		start++ ;
  801cb7:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801cba:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801cbd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801cc0:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801cc3:	7c c4                	jl     801c89 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801cc5:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801cc8:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ccb:	01 d0                	add    %edx,%eax
  801ccd:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801cd0:	90                   	nop
  801cd1:	c9                   	leave  
  801cd2:	c3                   	ret    

00801cd3 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801cd3:	55                   	push   %ebp
  801cd4:	89 e5                	mov    %esp,%ebp
  801cd6:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801cd9:	ff 75 08             	pushl  0x8(%ebp)
  801cdc:	e8 c4 f9 ff ff       	call   8016a5 <strlen>
  801ce1:	83 c4 04             	add    $0x4,%esp
  801ce4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801ce7:	ff 75 0c             	pushl  0xc(%ebp)
  801cea:	e8 b6 f9 ff ff       	call   8016a5 <strlen>
  801cef:	83 c4 04             	add    $0x4,%esp
  801cf2:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801cf5:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801cfc:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801d03:	eb 17                	jmp    801d1c <strcconcat+0x49>
		final[s] = str1[s] ;
  801d05:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801d08:	8b 45 10             	mov    0x10(%ebp),%eax
  801d0b:	01 c2                	add    %eax,%edx
  801d0d:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801d10:	8b 45 08             	mov    0x8(%ebp),%eax
  801d13:	01 c8                	add    %ecx,%eax
  801d15:	8a 00                	mov    (%eax),%al
  801d17:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801d19:	ff 45 fc             	incl   -0x4(%ebp)
  801d1c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801d1f:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801d22:	7c e1                	jl     801d05 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801d24:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801d2b:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801d32:	eb 1f                	jmp    801d53 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801d34:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801d37:	8d 50 01             	lea    0x1(%eax),%edx
  801d3a:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801d3d:	89 c2                	mov    %eax,%edx
  801d3f:	8b 45 10             	mov    0x10(%ebp),%eax
  801d42:	01 c2                	add    %eax,%edx
  801d44:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801d47:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d4a:	01 c8                	add    %ecx,%eax
  801d4c:	8a 00                	mov    (%eax),%al
  801d4e:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801d50:	ff 45 f8             	incl   -0x8(%ebp)
  801d53:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801d56:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801d59:	7c d9                	jl     801d34 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801d5b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801d5e:	8b 45 10             	mov    0x10(%ebp),%eax
  801d61:	01 d0                	add    %edx,%eax
  801d63:	c6 00 00             	movb   $0x0,(%eax)
}
  801d66:	90                   	nop
  801d67:	c9                   	leave  
  801d68:	c3                   	ret    

00801d69 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801d69:	55                   	push   %ebp
  801d6a:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801d6c:	8b 45 14             	mov    0x14(%ebp),%eax
  801d6f:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801d75:	8b 45 14             	mov    0x14(%ebp),%eax
  801d78:	8b 00                	mov    (%eax),%eax
  801d7a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801d81:	8b 45 10             	mov    0x10(%ebp),%eax
  801d84:	01 d0                	add    %edx,%eax
  801d86:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801d8c:	eb 0c                	jmp    801d9a <strsplit+0x31>
			*string++ = 0;
  801d8e:	8b 45 08             	mov    0x8(%ebp),%eax
  801d91:	8d 50 01             	lea    0x1(%eax),%edx
  801d94:	89 55 08             	mov    %edx,0x8(%ebp)
  801d97:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801d9a:	8b 45 08             	mov    0x8(%ebp),%eax
  801d9d:	8a 00                	mov    (%eax),%al
  801d9f:	84 c0                	test   %al,%al
  801da1:	74 18                	je     801dbb <strsplit+0x52>
  801da3:	8b 45 08             	mov    0x8(%ebp),%eax
  801da6:	8a 00                	mov    (%eax),%al
  801da8:	0f be c0             	movsbl %al,%eax
  801dab:	50                   	push   %eax
  801dac:	ff 75 0c             	pushl  0xc(%ebp)
  801daf:	e8 83 fa ff ff       	call   801837 <strchr>
  801db4:	83 c4 08             	add    $0x8,%esp
  801db7:	85 c0                	test   %eax,%eax
  801db9:	75 d3                	jne    801d8e <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801dbb:	8b 45 08             	mov    0x8(%ebp),%eax
  801dbe:	8a 00                	mov    (%eax),%al
  801dc0:	84 c0                	test   %al,%al
  801dc2:	74 5a                	je     801e1e <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801dc4:	8b 45 14             	mov    0x14(%ebp),%eax
  801dc7:	8b 00                	mov    (%eax),%eax
  801dc9:	83 f8 0f             	cmp    $0xf,%eax
  801dcc:	75 07                	jne    801dd5 <strsplit+0x6c>
		{
			return 0;
  801dce:	b8 00 00 00 00       	mov    $0x0,%eax
  801dd3:	eb 66                	jmp    801e3b <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801dd5:	8b 45 14             	mov    0x14(%ebp),%eax
  801dd8:	8b 00                	mov    (%eax),%eax
  801dda:	8d 48 01             	lea    0x1(%eax),%ecx
  801ddd:	8b 55 14             	mov    0x14(%ebp),%edx
  801de0:	89 0a                	mov    %ecx,(%edx)
  801de2:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801de9:	8b 45 10             	mov    0x10(%ebp),%eax
  801dec:	01 c2                	add    %eax,%edx
  801dee:	8b 45 08             	mov    0x8(%ebp),%eax
  801df1:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801df3:	eb 03                	jmp    801df8 <strsplit+0x8f>
			string++;
  801df5:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801df8:	8b 45 08             	mov    0x8(%ebp),%eax
  801dfb:	8a 00                	mov    (%eax),%al
  801dfd:	84 c0                	test   %al,%al
  801dff:	74 8b                	je     801d8c <strsplit+0x23>
  801e01:	8b 45 08             	mov    0x8(%ebp),%eax
  801e04:	8a 00                	mov    (%eax),%al
  801e06:	0f be c0             	movsbl %al,%eax
  801e09:	50                   	push   %eax
  801e0a:	ff 75 0c             	pushl  0xc(%ebp)
  801e0d:	e8 25 fa ff ff       	call   801837 <strchr>
  801e12:	83 c4 08             	add    $0x8,%esp
  801e15:	85 c0                	test   %eax,%eax
  801e17:	74 dc                	je     801df5 <strsplit+0x8c>
			string++;
	}
  801e19:	e9 6e ff ff ff       	jmp    801d8c <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801e1e:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801e1f:	8b 45 14             	mov    0x14(%ebp),%eax
  801e22:	8b 00                	mov    (%eax),%eax
  801e24:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801e2b:	8b 45 10             	mov    0x10(%ebp),%eax
  801e2e:	01 d0                	add    %edx,%eax
  801e30:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801e36:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801e3b:	c9                   	leave  
  801e3c:	c3                   	ret    

00801e3d <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801e3d:	55                   	push   %ebp
  801e3e:	89 e5                	mov    %esp,%ebp
  801e40:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801e43:	8b 45 08             	mov    0x8(%ebp),%eax
  801e46:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801e49:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801e50:	eb 4a                	jmp    801e9c <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801e52:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801e55:	8b 45 08             	mov    0x8(%ebp),%eax
  801e58:	01 c2                	add    %eax,%edx
  801e5a:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801e5d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e60:	01 c8                	add    %ecx,%eax
  801e62:	8a 00                	mov    (%eax),%al
  801e64:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801e66:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801e69:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e6c:	01 d0                	add    %edx,%eax
  801e6e:	8a 00                	mov    (%eax),%al
  801e70:	3c 40                	cmp    $0x40,%al
  801e72:	7e 25                	jle    801e99 <str2lower+0x5c>
  801e74:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801e77:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e7a:	01 d0                	add    %edx,%eax
  801e7c:	8a 00                	mov    (%eax),%al
  801e7e:	3c 5a                	cmp    $0x5a,%al
  801e80:	7f 17                	jg     801e99 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801e82:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801e85:	8b 45 08             	mov    0x8(%ebp),%eax
  801e88:	01 d0                	add    %edx,%eax
  801e8a:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801e8d:	8b 55 08             	mov    0x8(%ebp),%edx
  801e90:	01 ca                	add    %ecx,%edx
  801e92:	8a 12                	mov    (%edx),%dl
  801e94:	83 c2 20             	add    $0x20,%edx
  801e97:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801e99:	ff 45 fc             	incl   -0x4(%ebp)
  801e9c:	ff 75 0c             	pushl  0xc(%ebp)
  801e9f:	e8 01 f8 ff ff       	call   8016a5 <strlen>
  801ea4:	83 c4 04             	add    $0x4,%esp
  801ea7:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801eaa:	7f a6                	jg     801e52 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801eac:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801eaf:	c9                   	leave  
  801eb0:	c3                   	ret    

00801eb1 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  801eb1:	55                   	push   %ebp
  801eb2:	89 e5                	mov    %esp,%ebp
  801eb4:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  801eb7:	a1 10 50 80 00       	mov    0x805010,%eax
  801ebc:	85 c0                	test   %eax,%eax
  801ebe:	74 2d                	je     801eed <uheap_init+0x3c>
	{
		buddy_init();
  801ec0:	e8 38 0d 00 00       	call   802bfd <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801ec5:	e8 e2 0b 00 00       	call   802aac <sys_get_uheap_strategy>
  801eca:	a3 48 50 80 00       	mov    %eax,0x805048
		uheapPageAllocStart = USER_HEAP_START;
  801ecf:	c7 05 20 51 80 00 00 	movl   $0x80000000,0x805120
  801ed6:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801ed9:	c7 05 4c 50 80 00 00 	movl   $0x80000000,0x80504c
  801ee0:	00 00 80 
		__firstTimeFlag = 0;
  801ee3:	c7 05 10 50 80 00 00 	movl   $0x0,0x805010
  801eea:	00 00 00 
	}
}
  801eed:	90                   	nop
  801eee:	c9                   	leave  
  801eef:	c3                   	ret    

00801ef0 <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  801ef0:	55                   	push   %ebp
  801ef1:	89 e5                	mov    %esp,%ebp
  801ef3:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  801ef6:	8b 45 08             	mov    0x8(%ebp),%eax
  801ef9:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  801efc:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801eff:	05 00 00 00 80       	add    $0x80000000,%eax
  801f04:	c1 e8 0c             	shr    $0xc,%eax
  801f07:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  801f0a:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801f0d:	c9                   	leave  
  801f0e:	c3                   	ret    

00801f0f <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  801f0f:	55                   	push   %ebp
  801f10:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  801f12:	8b 45 08             	mov    0x8(%ebp),%eax
  801f15:	05 00 00 08 00       	add    $0x80000,%eax
  801f1a:	c1 e0 0c             	shl    $0xc,%eax
}
  801f1d:	5d                   	pop    %ebp
  801f1e:	c3                   	ret    

00801f1f <uremgap>:

void uremgap(uint32 curgap)
{
  801f1f:	55                   	push   %ebp
  801f20:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  801f22:	8b 45 08             	mov    0x8(%ebp),%eax
  801f25:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801f2c:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801f31:	74 1d                	je     801f50 <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  801f33:	8b 45 08             	mov    0x8(%ebp),%eax
  801f36:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801f3d:	8b 55 08             	mov    0x8(%ebp),%edx
  801f40:	8b 14 95 80 51 90 00 	mov    0x905180(,%edx,4),%edx
  801f47:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)
  801f4e:	eb 0f                	jmp    801f5f <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  801f50:	8b 45 08             	mov    0x8(%ebp),%eax
  801f53:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801f5a:	a3 0c 50 80 00       	mov    %eax,0x80500c

    if (uprev[curgap] != UMAXXING)
  801f5f:	8b 45 08             	mov    0x8(%ebp),%eax
  801f62:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801f69:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801f6e:	74 1d                	je     801f8d <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  801f70:	8b 45 08             	mov    0x8(%ebp),%eax
  801f73:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801f7a:	8b 55 08             	mov    0x8(%ebp),%edx
  801f7d:	8b 14 95 60 51 88 00 	mov    0x885160(,%edx,4),%edx
  801f84:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
  801f8b:	eb 0f                	jmp    801f9c <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  801f8d:	8b 45 08             	mov    0x8(%ebp),%eax
  801f90:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801f97:	a3 08 50 80 00       	mov    %eax,0x805008

    unext[curgap] = UMAXXING;
  801f9c:	8b 45 08             	mov    0x8(%ebp),%eax
  801f9f:	c7 04 85 60 51 88 00 	movl   $0xa0000000,0x885160(,%eax,4)
  801fa6:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  801faa:	8b 45 08             	mov    0x8(%ebp),%eax
  801fad:	c7 04 85 80 51 90 00 	movl   $0xa0000000,0x905180(,%eax,4)
  801fb4:	00 00 00 a0 
}
  801fb8:	90                   	nop
  801fb9:	5d                   	pop    %ebp
  801fba:	c3                   	ret    

00801fbb <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  801fbb:	55                   	push   %ebp
  801fbc:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  801fbe:	8b 45 0c             	mov    0xc(%ebp),%eax
  801fc1:	8b 55 08             	mov    0x8(%ebp),%edx
  801fc4:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)

    if (idxafter == UMAXXING)
  801fcb:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  801fd2:	75 1a                	jne    801fee <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  801fd4:	8b 15 08 50 80 00    	mov    0x805008,%edx
  801fda:	8b 45 0c             	mov    0xc(%ebp),%eax
  801fdd:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
        UFirstGap = curgap;
  801fe4:	8b 45 0c             	mov    0xc(%ebp),%eax
  801fe7:	a3 08 50 80 00       	mov    %eax,0x805008
  801fec:	eb 21                	jmp    80200f <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  801fee:	8b 45 08             	mov    0x8(%ebp),%eax
  801ff1:	8b 14 85 60 51 88 00 	mov    0x885160(,%eax,4),%edx
  801ff8:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ffb:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
        unext[idxafter] = curgap;
  802002:	8b 45 08             	mov    0x8(%ebp),%eax
  802005:	8b 55 0c             	mov    0xc(%ebp),%edx
  802008:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  80200f:	8b 45 0c             	mov    0xc(%ebp),%eax
  802012:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  802019:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  80201e:	74 16                	je     802036 <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  802020:	8b 45 0c             	mov    0xc(%ebp),%eax
  802023:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  80202a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80202d:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)
    else
        ULastGap = curgap;
}
  802034:	eb 08                	jmp    80203e <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  802036:	8b 45 0c             	mov    0xc(%ebp),%eax
  802039:	a3 0c 50 80 00       	mov    %eax,0x80500c
}
  80203e:	90                   	nop
  80203f:	5d                   	pop    %ebp
  802040:	c3                   	ret    

00802041 <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  802041:	55                   	push   %ebp
  802042:	89 e5                	mov    %esp,%ebp
  802044:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  802047:	83 ec 0c             	sub    $0xc,%esp
  80204a:	68 00 10 00 00       	push   $0x1000
  80204f:	e8 6a 00 00 00       	call   8020be <malloc>
  802054:	83 c4 10             	add    $0x10,%esp
  802057:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  80205a:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80205e:	75 07                	jne    802067 <create_buddy_space+0x26>
  802060:	b8 00 00 00 00       	mov    $0x0,%eax
  802065:	eb 22                	jmp    802089 <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  802067:	83 ec 0c             	sub    $0xc,%esp
  80206a:	ff 75 f4             	pushl  -0xc(%ebp)
  80206d:	e8 7e fe ff ff       	call   801ef0 <ugetindex>
  802072:	83 c4 10             	add    $0x10,%esp
  802075:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  802078:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80207b:	c7 04 85 a0 51 98 00 	movl   $0x1,0x9851a0(,%eax,4)
  802082:	01 00 00 00 
	return va;
  802086:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  802089:	c9                   	leave  
  80208a:	c3                   	ret    

0080208b <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  80208b:	55                   	push   %ebp
  80208c:	89 e5                	mov    %esp,%ebp
  80208e:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  802091:	ff 75 08             	pushl  0x8(%ebp)
  802094:	e8 57 fe ff ff       	call   801ef0 <ugetindex>
  802099:	83 c4 04             	add    $0x4,%esp
  80209c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  80209f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020a2:	c7 04 85 a0 51 98 00 	movl   $0x0,0x9851a0(,%eax,4)
  8020a9:	00 00 00 00 
	free(va);
  8020ad:	83 ec 0c             	sub    $0xc,%esp
  8020b0:	ff 75 08             	pushl  0x8(%ebp)
  8020b3:	e8 4c 02 00 00       	call   802304 <free>
  8020b8:	83 c4 10             	add    $0x10,%esp
}
  8020bb:	90                   	nop
  8020bc:	c9                   	leave  
  8020bd:	c3                   	ret    

008020be <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  8020be:	55                   	push   %ebp
  8020bf:	89 e5                	mov    %esp,%ebp
  8020c1:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8020c4:	e8 e8 fd ff ff       	call   801eb1 <uheap_init>
	if (size == 0) return NULL ;
  8020c9:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8020cd:	75 0a                	jne    8020d9 <malloc+0x1b>
  8020cf:	b8 00 00 00 00       	mov    $0x0,%eax
  8020d4:	e9 29 02 00 00       	jmp    802302 <malloc+0x244>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  8020d9:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  8020e0:	77 13                	ja     8020f5 <malloc+0x37>
  8020e2:	83 ec 0c             	sub    $0xc,%esp
  8020e5:	ff 75 08             	pushl  0x8(%ebp)
  8020e8:	e8 ca 0b 00 00       	call   802cb7 <alloc_block>
  8020ed:	83 c4 10             	add    $0x10,%esp
  8020f0:	e9 0d 02 00 00       	jmp    802302 <malloc+0x244>
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  8020f5:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  8020fc:	76 0a                	jbe    802108 <malloc+0x4a>
  8020fe:	b8 00 00 00 00       	mov    $0x0,%eax
  802103:	e9 fa 01 00 00       	jmp    802302 <malloc+0x244>
	size = ROUNDUP(size, PAGE_SIZE);
  802108:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  80210f:	8b 55 08             	mov    0x8(%ebp),%edx
  802112:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802115:	01 d0                	add    %edx,%eax
  802117:	48                   	dec    %eax
  802118:	89 45 e8             	mov    %eax,-0x18(%ebp)
  80211b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80211e:	ba 00 00 00 00       	mov    $0x0,%edx
  802123:	f7 75 ec             	divl   -0x14(%ebp)
  802126:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802129:	29 d0                	sub    %edx,%eax
  80212b:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 cur, mx = UMAXXING;
  80212e:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  802135:	a1 08 50 80 00       	mov    0x805008,%eax
  80213a:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80213d:	eb 4b                	jmp    80218a <malloc+0xcc>
	{
		if(usz[cur] == size){
  80213f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802142:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  802149:	3b 45 08             	cmp    0x8(%ebp),%eax
  80214c:	75 08                	jne    802156 <malloc+0x98>
			mx = cur;
  80214e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802151:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  802154:	eb 3d                	jmp    802193 <malloc+0xd5>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  802156:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  80215d:	74 18                	je     802177 <malloc+0xb9>
  80215f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802162:	8b 14 85 40 51 80 00 	mov    0x805140(,%eax,4),%edx
  802169:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80216c:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  802173:	39 c2                	cmp    %eax,%edx
  802175:	73 06                	jae    80217d <malloc+0xbf>
  802177:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80217a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	size = ROUNDUP(size, PAGE_SIZE);
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  80217d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802180:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  802187:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80218a:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  802191:	75 ac                	jne    80213f <malloc+0x81>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  802193:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  80219a:	0f 84 a3 00 00 00    	je     802243 <malloc+0x185>
  8021a0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8021a3:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  8021aa:	3b 45 08             	cmp    0x8(%ebp),%eax
  8021ad:	0f 86 90 00 00 00    	jbe    802243 <malloc+0x185>
		uint32 ret = ugetaddr(mx);
  8021b3:	83 ec 0c             	sub    $0xc,%esp
  8021b6:	ff 75 f0             	pushl  -0x10(%ebp)
  8021b9:	e8 51 fd ff ff       	call   801f0f <ugetaddr>
  8021be:	83 c4 10             	add    $0x10,%esp
  8021c1:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  8021c4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8021c7:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  8021ce:	2b 45 08             	sub    0x8(%ebp),%eax
  8021d1:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  8021d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8021d7:	c1 e8 0c             	shr    $0xc,%eax
  8021da:	89 c2                	mov    %eax,%edx
  8021dc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8021df:	01 d0                	add    %edx,%eax
  8021e1:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  8021e4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8021e7:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  8021ee:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  8021f1:	83 ec 0c             	sub    $0xc,%esp
  8021f4:	ff 75 f0             	pushl  -0x10(%ebp)
  8021f7:	e8 23 fd ff ff       	call   801f1f <uremgap>
  8021fc:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  8021ff:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802202:	8b 55 08             	mov    0x8(%ebp),%edx
  802205:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
		usz[newadd] = newsz;
  80220c:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80220f:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802212:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
		uaddgap(prv, newadd);
  802219:	83 ec 08             	sub    $0x8,%esp
  80221c:	ff 75 dc             	pushl  -0x24(%ebp)
  80221f:	ff 75 d8             	pushl  -0x28(%ebp)
  802222:	e8 94 fd ff ff       	call   801fbb <uaddgap>
  802227:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  80222a:	83 ec 08             	sub    $0x8,%esp
  80222d:	ff 75 08             	pushl  0x8(%ebp)
  802230:	ff 75 e4             	pushl  -0x1c(%ebp)
  802233:	e8 a9 09 00 00       	call   802be1 <sys_allocate_user_mem>
  802238:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  80223b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80223e:	e9 bf 00 00 00       	jmp    802302 <malloc+0x244>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  802243:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  80224a:	74 51                	je     80229d <malloc+0x1df>
  80224c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80224f:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  802256:	3b 45 08             	cmp    0x8(%ebp),%eax
  802259:	75 42                	jne    80229d <malloc+0x1df>
		uint32 ret = ugetaddr(mx);
  80225b:	83 ec 0c             	sub    $0xc,%esp
  80225e:	ff 75 f0             	pushl  -0x10(%ebp)
  802261:	e8 a9 fc ff ff       	call   801f0f <ugetaddr>
  802266:	83 c4 10             	add    $0x10,%esp
  802269:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  80226c:	83 ec 0c             	sub    $0xc,%esp
  80226f:	ff 75 f0             	pushl  -0x10(%ebp)
  802272:	e8 a8 fc ff ff       	call   801f1f <uremgap>
  802277:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  80227a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80227d:	8b 55 08             	mov    0x8(%ebp),%edx
  802280:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
		sys_allocate_user_mem(ret, size);
  802287:	83 ec 08             	sub    $0x8,%esp
  80228a:	ff 75 08             	pushl  0x8(%ebp)
  80228d:	ff 75 d4             	pushl  -0x2c(%ebp)
  802290:	e8 4c 09 00 00       	call   802be1 <sys_allocate_user_mem>
  802295:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  802298:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80229b:	eb 65                	jmp    802302 <malloc+0x244>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  80229d:	a1 4c 50 80 00       	mov    0x80504c,%eax
  8022a2:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  8022a7:	29 c2                	sub    %eax,%edx
  8022a9:	89 d0                	mov    %edx,%eax
  8022ab:	3b 45 08             	cmp    0x8(%ebp),%eax
  8022ae:	73 07                	jae    8022b7 <malloc+0x1f9>
  8022b0:	b8 00 00 00 00       	mov    $0x0,%eax
  8022b5:	eb 4b                	jmp    802302 <malloc+0x244>
		uint32 ret = uheapPageAllocBreak;
  8022b7:	a1 4c 50 80 00       	mov    0x80504c,%eax
  8022bc:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  8022bf:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8022c2:	83 ec 0c             	sub    $0xc,%esp
  8022c5:	50                   	push   %eax
  8022c6:	e8 25 fc ff ff       	call   801ef0 <ugetindex>
  8022cb:	83 c4 10             	add    $0x10,%esp
  8022ce:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  8022d1:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8022d4:	8b 55 08             	mov    0x8(%ebp),%edx
  8022d7:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
		uheapPageAllocBreak += size;
  8022de:	8b 15 4c 50 80 00    	mov    0x80504c,%edx
  8022e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8022e7:	01 d0                	add    %edx,%eax
  8022e9:	a3 4c 50 80 00       	mov    %eax,0x80504c
		sys_allocate_user_mem(ret, size);
  8022ee:	83 ec 08             	sub    $0x8,%esp
  8022f1:	ff 75 08             	pushl  0x8(%ebp)
  8022f4:	ff 75 d0             	pushl  -0x30(%ebp)
  8022f7:	e8 e5 08 00 00       	call   802be1 <sys_allocate_user_mem>
  8022fc:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8022ff:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  802302:	c9                   	leave  
  802303:	c3                   	ret    

00802304 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  802304:	55                   	push   %ebp
  802305:	89 e5                	mov    %esp,%ebp
  802307:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  80230a:	8b 45 08             	mov    0x8(%ebp),%eax
  80230d:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  802310:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802313:	85 c0                	test   %eax,%eax
  802315:	0f 89 fd 01 00 00    	jns    802518 <free+0x214>
  80231b:	a1 4c 50 80 00       	mov    0x80504c,%eax
  802320:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  802323:	0f 83 ef 01 00 00    	jae    802518 <free+0x214>
  802329:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80232d:	0f 84 e5 01 00 00    	je     802518 <free+0x214>
	uint32 index = ugetindex((void*)va);
  802333:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802336:	50                   	push   %eax
  802337:	e8 b4 fb ff ff       	call   801ef0 <ugetindex>
  80233c:	83 c4 04             	add    $0x4,%esp
  80233f:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  802342:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802345:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  80234c:	85 c0                	test   %eax,%eax
  80234e:	74 13                	je     802363 <free+0x5f>
		free_block(virtual_address);
  802350:	83 ec 0c             	sub    $0xc,%esp
  802353:	ff 75 08             	pushl  0x8(%ebp)
  802356:	e8 12 0e 00 00       	call   80316d <free_block>
  80235b:	83 c4 10             	add    $0x10,%esp
		return;
  80235e:	e9 b9 01 00 00       	jmp    80251c <free+0x218>
	}
	uint32 size = usz[index];
  802363:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802366:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  80236d:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  802370:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802373:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  802376:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  80237d:	a1 08 50 80 00       	mov    0x805008,%eax
  802382:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802385:	eb 1b                	jmp    8023a2 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  802387:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80238a:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80238d:	73 1e                	jae    8023ad <free+0xa9>
  80238f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802392:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  802395:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802398:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  80239f:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8023a2:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  8023a9:	75 dc                	jne    802387 <free+0x83>
  8023ab:	eb 01                	jmp    8023ae <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  8023ad:	90                   	nop
	}
	uaddgap(insertidx, cur);
  8023ae:	83 ec 08             	sub    $0x8,%esp
  8023b1:	ff 75 e0             	pushl  -0x20(%ebp)
  8023b4:	ff 75 f0             	pushl  -0x10(%ebp)
  8023b7:	e8 ff fb ff ff       	call   801fbb <uaddgap>
  8023bc:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  8023bf:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8023c2:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  8023c9:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  8023cc:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8023cf:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  8023d6:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  8023d9:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  8023e0:	74 55                	je     802437 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  8023e2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8023e5:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  8023ec:	c1 e8 0c             	shr    $0xc,%eax
  8023ef:	89 c2                	mov    %eax,%edx
  8023f1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8023f4:	01 d0                	add    %edx,%eax
  8023f6:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8023f9:	75 3c                	jne    802437 <free+0x133>
			usz[cur] += usz[nxt];
  8023fb:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8023fe:	8b 14 85 40 51 80 00 	mov    0x805140(,%eax,4),%edx
  802405:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802408:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  80240f:	01 c2                	add    %eax,%edx
  802411:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802414:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
			usz[nxt] = 0;
  80241b:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80241e:	c7 04 85 40 51 80 00 	movl   $0x0,0x805140(,%eax,4)
  802425:	00 00 00 00 
			uremgap(nxt);
  802429:	83 ec 0c             	sub    $0xc,%esp
  80242c:	ff 75 dc             	pushl  -0x24(%ebp)
  80242f:	e8 eb fa ff ff       	call   801f1f <uremgap>
  802434:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  802437:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  80243e:	74 5b                	je     80249b <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  802440:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802443:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  80244a:	c1 e8 0c             	shr    $0xc,%eax
  80244d:	89 c2                	mov    %eax,%edx
  80244f:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802452:	01 d0                	add    %edx,%eax
  802454:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802457:	75 42                	jne    80249b <free+0x197>
			usz[prv] += usz[cur];
  802459:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80245c:	8b 14 85 40 51 80 00 	mov    0x805140(,%eax,4),%edx
  802463:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802466:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  80246d:	01 c2                	add    %eax,%edx
  80246f:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802472:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
			usz[cur] = 0;
  802479:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80247c:	c7 04 85 40 51 80 00 	movl   $0x0,0x805140(,%eax,4)
  802483:	00 00 00 00 
			uremgap(cur);
  802487:	83 ec 0c             	sub    $0xc,%esp
  80248a:	ff 75 e0             	pushl  -0x20(%ebp)
  80248d:	e8 8d fa ff ff       	call   801f1f <uremgap>
  802492:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  802495:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802498:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  80249b:	83 ec 08             	sub    $0x8,%esp
  80249e:	ff 75 e4             	pushl  -0x1c(%ebp)
  8024a1:	ff 75 ec             	pushl  -0x14(%ebp)
  8024a4:	e8 1c 07 00 00       	call   802bc5 <sys_free_user_mem>
  8024a9:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  8024ac:	eb 5c                	jmp    80250a <free+0x206>
		uint32 tmp = ULastGap;
  8024ae:	a1 0c 50 80 00       	mov    0x80500c,%eax
  8024b3:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  8024b6:	83 ec 0c             	sub    $0xc,%esp
  8024b9:	ff 75 d4             	pushl  -0x2c(%ebp)
  8024bc:	e8 4e fa ff ff       	call   801f0f <ugetaddr>
  8024c1:	83 c4 10             	add    $0x10,%esp
  8024c4:	89 c2                	mov    %eax,%edx
  8024c6:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8024c9:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  8024d0:	01 c2                	add    %eax,%edx
  8024d2:	a1 4c 50 80 00       	mov    0x80504c,%eax
  8024d7:	39 c2                	cmp    %eax,%edx
  8024d9:	75 40                	jne    80251b <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  8024db:	83 ec 0c             	sub    $0xc,%esp
  8024de:	ff 75 d4             	pushl  -0x2c(%ebp)
  8024e1:	e8 29 fa ff ff       	call   801f0f <ugetaddr>
  8024e6:	83 c4 10             	add    $0x10,%esp
  8024e9:	a3 4c 50 80 00       	mov    %eax,0x80504c
		uremgap(tmp);
  8024ee:	83 ec 0c             	sub    $0xc,%esp
  8024f1:	ff 75 d4             	pushl  -0x2c(%ebp)
  8024f4:	e8 26 fa ff ff       	call   801f1f <uremgap>
  8024f9:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  8024fc:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8024ff:	c7 04 85 40 51 80 00 	movl   $0x0,0x805140(,%eax,4)
  802506:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  80250a:	a1 0c 50 80 00       	mov    0x80500c,%eax
  80250f:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  802514:	75 98                	jne    8024ae <free+0x1aa>
  802516:	eb 04                	jmp    80251c <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  802518:	90                   	nop
  802519:	eb 01                	jmp    80251c <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  80251b:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  80251c:	c9                   	leave  
  80251d:	c3                   	ret    

0080251e <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  80251e:	55                   	push   %ebp
  80251f:	89 e5                	mov    %esp,%ebp
  802521:	83 ec 38             	sub    $0x38,%esp
  802524:	8b 45 10             	mov    0x10(%ebp),%eax
  802527:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  80252a:	e8 82 f9 ff ff       	call   801eb1 <uheap_init>
	if (size == 0) return NULL ;
  80252f:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802533:	75 0a                	jne    80253f <smalloc+0x21>
  802535:	b8 00 00 00 00       	mov    $0x0,%eax
  80253a:	e9 87 00 00 00       	jmp    8025c6 <smalloc+0xa8>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  80253f:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  802546:	8b 55 0c             	mov    0xc(%ebp),%edx
  802549:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80254c:	01 d0                	add    %edx,%eax
  80254e:	48                   	dec    %eax
  80254f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802552:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802555:	ba 00 00 00 00       	mov    $0x0,%edx
  80255a:	f7 75 f4             	divl   -0xc(%ebp)
  80255d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802560:	29 d0                	sub    %edx,%eax
  802562:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  802565:	83 ec 0c             	sub    $0xc,%esp
  802568:	ff 75 ec             	pushl  -0x14(%ebp)
  80256b:	e8 4e fb ff ff       	call   8020be <malloc>
  802570:	83 c4 10             	add    $0x10,%esp
  802573:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  802576:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80257a:	75 07                	jne    802583 <smalloc+0x65>
  80257c:	b8 00 00 00 00       	mov    $0x0,%eax
  802581:	eb 43                	jmp    8025c6 <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  802583:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  802587:	ff 75 e8             	pushl  -0x18(%ebp)
  80258a:	50                   	push   %eax
  80258b:	ff 75 0c             	pushl  0xc(%ebp)
  80258e:	ff 75 08             	pushl  0x8(%ebp)
  802591:	e8 eb 02 00 00       	call   802881 <sys_create_shared_object>
  802596:	83 c4 10             	add    $0x10,%esp
  802599:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  80259c:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  8025a0:	74 0c                	je     8025ae <smalloc+0x90>
  8025a2:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  8025a6:	74 06                	je     8025ae <smalloc+0x90>
  8025a8:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  8025ac:	75 15                	jne    8025c3 <smalloc+0xa5>
		free(va);
  8025ae:	83 ec 0c             	sub    $0xc,%esp
  8025b1:	ff 75 e8             	pushl  -0x18(%ebp)
  8025b4:	e8 4b fd ff ff       	call   802304 <free>
  8025b9:	83 c4 10             	add    $0x10,%esp
		return NULL;
  8025bc:	b8 00 00 00 00       	mov    $0x0,%eax
  8025c1:	eb 03                	jmp    8025c6 <smalloc+0xa8>
	}
	return va;
  8025c3:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  8025c6:	c9                   	leave  
  8025c7:	c3                   	ret    

008025c8 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  8025c8:	55                   	push   %ebp
  8025c9:	89 e5                	mov    %esp,%ebp
  8025cb:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8025ce:	e8 de f8 ff ff       	call   801eb1 <uheap_init>
	//==============================================================
	int size = 0;
  8025d3:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  8025da:	8b 45 08             	mov    0x8(%ebp),%eax
  8025dd:	83 ec 04             	sub    $0x4,%esp
  8025e0:	8d 55 e0             	lea    -0x20(%ebp),%edx
  8025e3:	52                   	push   %edx
  8025e4:	ff 75 0c             	pushl  0xc(%ebp)
  8025e7:	50                   	push   %eax
  8025e8:	e8 be 02 00 00       	call   8028ab <sys_get_share_info>
  8025ed:	83 c4 10             	add    $0x10,%esp
  8025f0:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  8025f3:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  8025f7:	75 07                	jne    802600 <sget+0x38>
  8025f9:	b8 00 00 00 00       	mov    $0x0,%eax
  8025fe:	eb 6b                	jmp    80266b <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  802600:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  802607:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80260a:	89 c2                	mov    %eax,%edx
  80260c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80260f:	01 d0                	add    %edx,%eax
  802611:	48                   	dec    %eax
  802612:	89 45 ec             	mov    %eax,-0x14(%ebp)
  802615:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802618:	ba 00 00 00 00       	mov    $0x0,%edx
  80261d:	f7 75 f0             	divl   -0x10(%ebp)
  802620:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802623:	29 d0                	sub    %edx,%eax
  802625:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  802628:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80262b:	83 ec 0c             	sub    $0xc,%esp
  80262e:	50                   	push   %eax
  80262f:	e8 8a fa ff ff       	call   8020be <malloc>
  802634:	83 c4 10             	add    $0x10,%esp
  802637:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  80263a:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80263e:	75 07                	jne    802647 <sget+0x7f>
  802640:	b8 00 00 00 00       	mov    $0x0,%eax
  802645:	eb 24                	jmp    80266b <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  802647:	83 ec 08             	sub    $0x8,%esp
  80264a:	ff 75 e8             	pushl  -0x18(%ebp)
  80264d:	ff 75 f4             	pushl  -0xc(%ebp)
  802650:	e8 74 02 00 00       	call   8028c9 <sys_get_shared_object>
  802655:	83 c4 10             	add    $0x10,%esp
  802658:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  80265b:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80265f:	75 05                	jne    802666 <sget+0x9e>
  802661:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802664:	eb 05                	jmp    80266b <sget+0xa3>
	else return NULL;
  802666:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80266b:	c9                   	leave  
  80266c:	c3                   	ret    

0080266d <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  80266d:	55                   	push   %ebp
  80266e:	89 e5                	mov    %esp,%ebp
  802670:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  802673:	83 ec 04             	sub    $0x4,%esp
  802676:	68 08 44 80 00       	push   $0x804408
  80267b:	68 0f 01 00 00       	push   $0x10f
  802680:	68 2c 44 80 00       	push   $0x80442c
  802685:	e8 74 e6 ff ff       	call   800cfe <_panic>

0080268a <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  80268a:	55                   	push   %ebp
  80268b:	89 e5                	mov    %esp,%ebp
  80268d:	57                   	push   %edi
  80268e:	56                   	push   %esi
  80268f:	53                   	push   %ebx
  802690:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  802693:	8b 45 08             	mov    0x8(%ebp),%eax
  802696:	8b 55 0c             	mov    0xc(%ebp),%edx
  802699:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80269c:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80269f:	8b 7d 18             	mov    0x18(%ebp),%edi
  8026a2:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8026a5:	cd 30                	int    $0x30
  8026a7:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8026aa:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8026ad:	83 c4 10             	add    $0x10,%esp
  8026b0:	5b                   	pop    %ebx
  8026b1:	5e                   	pop    %esi
  8026b2:	5f                   	pop    %edi
  8026b3:	5d                   	pop    %ebp
  8026b4:	c3                   	ret    

008026b5 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  8026b5:	55                   	push   %ebp
  8026b6:	89 e5                	mov    %esp,%ebp
  8026b8:	83 ec 04             	sub    $0x4,%esp
  8026bb:	8b 45 10             	mov    0x10(%ebp),%eax
  8026be:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  8026c1:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8026c4:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8026c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8026cb:	6a 00                	push   $0x0
  8026cd:	51                   	push   %ecx
  8026ce:	52                   	push   %edx
  8026cf:	ff 75 0c             	pushl  0xc(%ebp)
  8026d2:	50                   	push   %eax
  8026d3:	6a 00                	push   $0x0
  8026d5:	e8 b0 ff ff ff       	call   80268a <syscall>
  8026da:	83 c4 18             	add    $0x18,%esp
}
  8026dd:	90                   	nop
  8026de:	c9                   	leave  
  8026df:	c3                   	ret    

008026e0 <sys_cgetc>:

int
sys_cgetc(void)
{
  8026e0:	55                   	push   %ebp
  8026e1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8026e3:	6a 00                	push   $0x0
  8026e5:	6a 00                	push   $0x0
  8026e7:	6a 00                	push   $0x0
  8026e9:	6a 00                	push   $0x0
  8026eb:	6a 00                	push   $0x0
  8026ed:	6a 02                	push   $0x2
  8026ef:	e8 96 ff ff ff       	call   80268a <syscall>
  8026f4:	83 c4 18             	add    $0x18,%esp
}
  8026f7:	c9                   	leave  
  8026f8:	c3                   	ret    

008026f9 <sys_lock_cons>:

void sys_lock_cons(void)
{
  8026f9:	55                   	push   %ebp
  8026fa:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  8026fc:	6a 00                	push   $0x0
  8026fe:	6a 00                	push   $0x0
  802700:	6a 00                	push   $0x0
  802702:	6a 00                	push   $0x0
  802704:	6a 00                	push   $0x0
  802706:	6a 03                	push   $0x3
  802708:	e8 7d ff ff ff       	call   80268a <syscall>
  80270d:	83 c4 18             	add    $0x18,%esp
}
  802710:	90                   	nop
  802711:	c9                   	leave  
  802712:	c3                   	ret    

00802713 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  802713:	55                   	push   %ebp
  802714:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  802716:	6a 00                	push   $0x0
  802718:	6a 00                	push   $0x0
  80271a:	6a 00                	push   $0x0
  80271c:	6a 00                	push   $0x0
  80271e:	6a 00                	push   $0x0
  802720:	6a 04                	push   $0x4
  802722:	e8 63 ff ff ff       	call   80268a <syscall>
  802727:	83 c4 18             	add    $0x18,%esp
}
  80272a:	90                   	nop
  80272b:	c9                   	leave  
  80272c:	c3                   	ret    

0080272d <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  80272d:	55                   	push   %ebp
  80272e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  802730:	8b 55 0c             	mov    0xc(%ebp),%edx
  802733:	8b 45 08             	mov    0x8(%ebp),%eax
  802736:	6a 00                	push   $0x0
  802738:	6a 00                	push   $0x0
  80273a:	6a 00                	push   $0x0
  80273c:	52                   	push   %edx
  80273d:	50                   	push   %eax
  80273e:	6a 08                	push   $0x8
  802740:	e8 45 ff ff ff       	call   80268a <syscall>
  802745:	83 c4 18             	add    $0x18,%esp
}
  802748:	c9                   	leave  
  802749:	c3                   	ret    

0080274a <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  80274a:	55                   	push   %ebp
  80274b:	89 e5                	mov    %esp,%ebp
  80274d:	56                   	push   %esi
  80274e:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  80274f:	8b 75 18             	mov    0x18(%ebp),%esi
  802752:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802755:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802758:	8b 55 0c             	mov    0xc(%ebp),%edx
  80275b:	8b 45 08             	mov    0x8(%ebp),%eax
  80275e:	56                   	push   %esi
  80275f:	53                   	push   %ebx
  802760:	51                   	push   %ecx
  802761:	52                   	push   %edx
  802762:	50                   	push   %eax
  802763:	6a 09                	push   $0x9
  802765:	e8 20 ff ff ff       	call   80268a <syscall>
  80276a:	83 c4 18             	add    $0x18,%esp
}
  80276d:	8d 65 f8             	lea    -0x8(%ebp),%esp
  802770:	5b                   	pop    %ebx
  802771:	5e                   	pop    %esi
  802772:	5d                   	pop    %ebp
  802773:	c3                   	ret    

00802774 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  802774:	55                   	push   %ebp
  802775:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  802777:	6a 00                	push   $0x0
  802779:	6a 00                	push   $0x0
  80277b:	6a 00                	push   $0x0
  80277d:	6a 00                	push   $0x0
  80277f:	ff 75 08             	pushl  0x8(%ebp)
  802782:	6a 0a                	push   $0xa
  802784:	e8 01 ff ff ff       	call   80268a <syscall>
  802789:	83 c4 18             	add    $0x18,%esp
}
  80278c:	c9                   	leave  
  80278d:	c3                   	ret    

0080278e <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  80278e:	55                   	push   %ebp
  80278f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  802791:	6a 00                	push   $0x0
  802793:	6a 00                	push   $0x0
  802795:	6a 00                	push   $0x0
  802797:	ff 75 0c             	pushl  0xc(%ebp)
  80279a:	ff 75 08             	pushl  0x8(%ebp)
  80279d:	6a 0b                	push   $0xb
  80279f:	e8 e6 fe ff ff       	call   80268a <syscall>
  8027a4:	83 c4 18             	add    $0x18,%esp
}
  8027a7:	c9                   	leave  
  8027a8:	c3                   	ret    

008027a9 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8027a9:	55                   	push   %ebp
  8027aa:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8027ac:	6a 00                	push   $0x0
  8027ae:	6a 00                	push   $0x0
  8027b0:	6a 00                	push   $0x0
  8027b2:	6a 00                	push   $0x0
  8027b4:	6a 00                	push   $0x0
  8027b6:	6a 0c                	push   $0xc
  8027b8:	e8 cd fe ff ff       	call   80268a <syscall>
  8027bd:	83 c4 18             	add    $0x18,%esp
}
  8027c0:	c9                   	leave  
  8027c1:	c3                   	ret    

008027c2 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8027c2:	55                   	push   %ebp
  8027c3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8027c5:	6a 00                	push   $0x0
  8027c7:	6a 00                	push   $0x0
  8027c9:	6a 00                	push   $0x0
  8027cb:	6a 00                	push   $0x0
  8027cd:	6a 00                	push   $0x0
  8027cf:	6a 0d                	push   $0xd
  8027d1:	e8 b4 fe ff ff       	call   80268a <syscall>
  8027d6:	83 c4 18             	add    $0x18,%esp
}
  8027d9:	c9                   	leave  
  8027da:	c3                   	ret    

008027db <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  8027db:	55                   	push   %ebp
  8027dc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  8027de:	6a 00                	push   $0x0
  8027e0:	6a 00                	push   $0x0
  8027e2:	6a 00                	push   $0x0
  8027e4:	6a 00                	push   $0x0
  8027e6:	6a 00                	push   $0x0
  8027e8:	6a 0e                	push   $0xe
  8027ea:	e8 9b fe ff ff       	call   80268a <syscall>
  8027ef:	83 c4 18             	add    $0x18,%esp
}
  8027f2:	c9                   	leave  
  8027f3:	c3                   	ret    

008027f4 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8027f4:	55                   	push   %ebp
  8027f5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  8027f7:	6a 00                	push   $0x0
  8027f9:	6a 00                	push   $0x0
  8027fb:	6a 00                	push   $0x0
  8027fd:	6a 00                	push   $0x0
  8027ff:	6a 00                	push   $0x0
  802801:	6a 0f                	push   $0xf
  802803:	e8 82 fe ff ff       	call   80268a <syscall>
  802808:	83 c4 18             	add    $0x18,%esp
}
  80280b:	c9                   	leave  
  80280c:	c3                   	ret    

0080280d <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  80280d:	55                   	push   %ebp
  80280e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  802810:	6a 00                	push   $0x0
  802812:	6a 00                	push   $0x0
  802814:	6a 00                	push   $0x0
  802816:	6a 00                	push   $0x0
  802818:	ff 75 08             	pushl  0x8(%ebp)
  80281b:	6a 10                	push   $0x10
  80281d:	e8 68 fe ff ff       	call   80268a <syscall>
  802822:	83 c4 18             	add    $0x18,%esp
}
  802825:	c9                   	leave  
  802826:	c3                   	ret    

00802827 <sys_scarce_memory>:

void sys_scarce_memory()
{
  802827:	55                   	push   %ebp
  802828:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  80282a:	6a 00                	push   $0x0
  80282c:	6a 00                	push   $0x0
  80282e:	6a 00                	push   $0x0
  802830:	6a 00                	push   $0x0
  802832:	6a 00                	push   $0x0
  802834:	6a 11                	push   $0x11
  802836:	e8 4f fe ff ff       	call   80268a <syscall>
  80283b:	83 c4 18             	add    $0x18,%esp
}
  80283e:	90                   	nop
  80283f:	c9                   	leave  
  802840:	c3                   	ret    

00802841 <sys_cputc>:

void
sys_cputc(const char c)
{
  802841:	55                   	push   %ebp
  802842:	89 e5                	mov    %esp,%ebp
  802844:	83 ec 04             	sub    $0x4,%esp
  802847:	8b 45 08             	mov    0x8(%ebp),%eax
  80284a:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  80284d:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802851:	6a 00                	push   $0x0
  802853:	6a 00                	push   $0x0
  802855:	6a 00                	push   $0x0
  802857:	6a 00                	push   $0x0
  802859:	50                   	push   %eax
  80285a:	6a 01                	push   $0x1
  80285c:	e8 29 fe ff ff       	call   80268a <syscall>
  802861:	83 c4 18             	add    $0x18,%esp
}
  802864:	90                   	nop
  802865:	c9                   	leave  
  802866:	c3                   	ret    

00802867 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  802867:	55                   	push   %ebp
  802868:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  80286a:	6a 00                	push   $0x0
  80286c:	6a 00                	push   $0x0
  80286e:	6a 00                	push   $0x0
  802870:	6a 00                	push   $0x0
  802872:	6a 00                	push   $0x0
  802874:	6a 14                	push   $0x14
  802876:	e8 0f fe ff ff       	call   80268a <syscall>
  80287b:	83 c4 18             	add    $0x18,%esp
}
  80287e:	90                   	nop
  80287f:	c9                   	leave  
  802880:	c3                   	ret    

00802881 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  802881:	55                   	push   %ebp
  802882:	89 e5                	mov    %esp,%ebp
  802884:	83 ec 04             	sub    $0x4,%esp
  802887:	8b 45 10             	mov    0x10(%ebp),%eax
  80288a:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  80288d:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802890:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802894:	8b 45 08             	mov    0x8(%ebp),%eax
  802897:	6a 00                	push   $0x0
  802899:	51                   	push   %ecx
  80289a:	52                   	push   %edx
  80289b:	ff 75 0c             	pushl  0xc(%ebp)
  80289e:	50                   	push   %eax
  80289f:	6a 15                	push   $0x15
  8028a1:	e8 e4 fd ff ff       	call   80268a <syscall>
  8028a6:	83 c4 18             	add    $0x18,%esp
}
  8028a9:	c9                   	leave  
  8028aa:	c3                   	ret    

008028ab <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8028ab:	55                   	push   %ebp
  8028ac:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8028ae:	8b 55 10             	mov    0x10(%ebp),%edx
  8028b1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8028b4:	6a 00                	push   $0x0
  8028b6:	6a 00                	push   $0x0
  8028b8:	52                   	push   %edx
  8028b9:	50                   	push   %eax
  8028ba:	ff 75 08             	pushl  0x8(%ebp)
  8028bd:	6a 16                	push   $0x16
  8028bf:	e8 c6 fd ff ff       	call   80268a <syscall>
  8028c4:	83 c4 18             	add    $0x18,%esp
}
  8028c7:	c9                   	leave  
  8028c8:	c3                   	ret    

008028c9 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8028c9:	55                   	push   %ebp
  8028ca:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8028cc:	8b 55 0c             	mov    0xc(%ebp),%edx
  8028cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8028d2:	6a 00                	push   $0x0
  8028d4:	6a 00                	push   $0x0
  8028d6:	6a 00                	push   $0x0
  8028d8:	52                   	push   %edx
  8028d9:	50                   	push   %eax
  8028da:	6a 17                	push   $0x17
  8028dc:	e8 a9 fd ff ff       	call   80268a <syscall>
  8028e1:	83 c4 18             	add    $0x18,%esp
}
  8028e4:	c9                   	leave  
  8028e5:	c3                   	ret    

008028e6 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  8028e6:	55                   	push   %ebp
  8028e7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8028e9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8028ec:	8b 45 08             	mov    0x8(%ebp),%eax
  8028ef:	6a 00                	push   $0x0
  8028f1:	6a 00                	push   $0x0
  8028f3:	6a 00                	push   $0x0
  8028f5:	52                   	push   %edx
  8028f6:	50                   	push   %eax
  8028f7:	6a 18                	push   $0x18
  8028f9:	e8 8c fd ff ff       	call   80268a <syscall>
  8028fe:	83 c4 18             	add    $0x18,%esp
}
  802901:	c9                   	leave  
  802902:	c3                   	ret    

00802903 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  802903:	55                   	push   %ebp
  802904:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  802906:	8b 45 08             	mov    0x8(%ebp),%eax
  802909:	6a 00                	push   $0x0
  80290b:	ff 75 14             	pushl  0x14(%ebp)
  80290e:	ff 75 10             	pushl  0x10(%ebp)
  802911:	ff 75 0c             	pushl  0xc(%ebp)
  802914:	50                   	push   %eax
  802915:	6a 19                	push   $0x19
  802917:	e8 6e fd ff ff       	call   80268a <syscall>
  80291c:	83 c4 18             	add    $0x18,%esp
}
  80291f:	c9                   	leave  
  802920:	c3                   	ret    

00802921 <sys_run_env>:

void sys_run_env(int32 envId)
{
  802921:	55                   	push   %ebp
  802922:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  802924:	8b 45 08             	mov    0x8(%ebp),%eax
  802927:	6a 00                	push   $0x0
  802929:	6a 00                	push   $0x0
  80292b:	6a 00                	push   $0x0
  80292d:	6a 00                	push   $0x0
  80292f:	50                   	push   %eax
  802930:	6a 1a                	push   $0x1a
  802932:	e8 53 fd ff ff       	call   80268a <syscall>
  802937:	83 c4 18             	add    $0x18,%esp
}
  80293a:	90                   	nop
  80293b:	c9                   	leave  
  80293c:	c3                   	ret    

0080293d <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  80293d:	55                   	push   %ebp
  80293e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  802940:	8b 45 08             	mov    0x8(%ebp),%eax
  802943:	6a 00                	push   $0x0
  802945:	6a 00                	push   $0x0
  802947:	6a 00                	push   $0x0
  802949:	6a 00                	push   $0x0
  80294b:	50                   	push   %eax
  80294c:	6a 1b                	push   $0x1b
  80294e:	e8 37 fd ff ff       	call   80268a <syscall>
  802953:	83 c4 18             	add    $0x18,%esp
}
  802956:	c9                   	leave  
  802957:	c3                   	ret    

00802958 <sys_getenvid>:

int32 sys_getenvid(void)
{
  802958:	55                   	push   %ebp
  802959:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  80295b:	6a 00                	push   $0x0
  80295d:	6a 00                	push   $0x0
  80295f:	6a 00                	push   $0x0
  802961:	6a 00                	push   $0x0
  802963:	6a 00                	push   $0x0
  802965:	6a 05                	push   $0x5
  802967:	e8 1e fd ff ff       	call   80268a <syscall>
  80296c:	83 c4 18             	add    $0x18,%esp
}
  80296f:	c9                   	leave  
  802970:	c3                   	ret    

00802971 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  802971:	55                   	push   %ebp
  802972:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  802974:	6a 00                	push   $0x0
  802976:	6a 00                	push   $0x0
  802978:	6a 00                	push   $0x0
  80297a:	6a 00                	push   $0x0
  80297c:	6a 00                	push   $0x0
  80297e:	6a 06                	push   $0x6
  802980:	e8 05 fd ff ff       	call   80268a <syscall>
  802985:	83 c4 18             	add    $0x18,%esp
}
  802988:	c9                   	leave  
  802989:	c3                   	ret    

0080298a <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  80298a:	55                   	push   %ebp
  80298b:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  80298d:	6a 00                	push   $0x0
  80298f:	6a 00                	push   $0x0
  802991:	6a 00                	push   $0x0
  802993:	6a 00                	push   $0x0
  802995:	6a 00                	push   $0x0
  802997:	6a 07                	push   $0x7
  802999:	e8 ec fc ff ff       	call   80268a <syscall>
  80299e:	83 c4 18             	add    $0x18,%esp
}
  8029a1:	c9                   	leave  
  8029a2:	c3                   	ret    

008029a3 <sys_exit_env>:


void sys_exit_env(void)
{
  8029a3:	55                   	push   %ebp
  8029a4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8029a6:	6a 00                	push   $0x0
  8029a8:	6a 00                	push   $0x0
  8029aa:	6a 00                	push   $0x0
  8029ac:	6a 00                	push   $0x0
  8029ae:	6a 00                	push   $0x0
  8029b0:	6a 1c                	push   $0x1c
  8029b2:	e8 d3 fc ff ff       	call   80268a <syscall>
  8029b7:	83 c4 18             	add    $0x18,%esp
}
  8029ba:	90                   	nop
  8029bb:	c9                   	leave  
  8029bc:	c3                   	ret    

008029bd <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8029bd:	55                   	push   %ebp
  8029be:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8029c0:	6a 00                	push   $0x0
  8029c2:	6a 00                	push   $0x0
  8029c4:	ff 75 10             	pushl  0x10(%ebp)
  8029c7:	ff 75 0c             	pushl  0xc(%ebp)
  8029ca:	ff 75 08             	pushl  0x8(%ebp)
  8029cd:	6a 13                	push   $0x13
  8029cf:	e8 b6 fc ff ff       	call   80268a <syscall>
  8029d4:	83 c4 18             	add    $0x18,%esp
	return ;
  8029d7:	90                   	nop
}
  8029d8:	c9                   	leave  
  8029d9:	c3                   	ret    

008029da <sys_rcr2>:
uint32 sys_rcr2()
{
  8029da:	55                   	push   %ebp
  8029db:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8029dd:	6a 00                	push   $0x0
  8029df:	6a 00                	push   $0x0
  8029e1:	6a 00                	push   $0x0
  8029e3:	6a 00                	push   $0x0
  8029e5:	6a 00                	push   $0x0
  8029e7:	6a 1e                	push   $0x1e
  8029e9:	e8 9c fc ff ff       	call   80268a <syscall>
  8029ee:	83 c4 18             	add    $0x18,%esp
}
  8029f1:	c9                   	leave  
  8029f2:	c3                   	ret    

008029f3 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8029f3:	55                   	push   %ebp
  8029f4:	89 e5                	mov    %esp,%ebp
  8029f6:	83 ec 04             	sub    $0x4,%esp
  8029f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8029fc:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8029ff:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  802a03:	6a 00                	push   $0x0
  802a05:	6a 00                	push   $0x0
  802a07:	6a 00                	push   $0x0
  802a09:	6a 00                	push   $0x0
  802a0b:	50                   	push   %eax
  802a0c:	6a 1f                	push   $0x1f
  802a0e:	e8 77 fc ff ff       	call   80268a <syscall>
  802a13:	83 c4 18             	add    $0x18,%esp
	return ;
  802a16:	90                   	nop
}
  802a17:	c9                   	leave  
  802a18:	c3                   	ret    

00802a19 <rsttst>:
void rsttst()
{
  802a19:	55                   	push   %ebp
  802a1a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  802a1c:	6a 00                	push   $0x0
  802a1e:	6a 00                	push   $0x0
  802a20:	6a 00                	push   $0x0
  802a22:	6a 00                	push   $0x0
  802a24:	6a 00                	push   $0x0
  802a26:	6a 21                	push   $0x21
  802a28:	e8 5d fc ff ff       	call   80268a <syscall>
  802a2d:	83 c4 18             	add    $0x18,%esp
	return ;
  802a30:	90                   	nop
}
  802a31:	c9                   	leave  
  802a32:	c3                   	ret    

00802a33 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  802a33:	55                   	push   %ebp
  802a34:	89 e5                	mov    %esp,%ebp
  802a36:	83 ec 04             	sub    $0x4,%esp
  802a39:	8b 45 14             	mov    0x14(%ebp),%eax
  802a3c:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  802a3f:	8b 55 18             	mov    0x18(%ebp),%edx
  802a42:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802a46:	52                   	push   %edx
  802a47:	50                   	push   %eax
  802a48:	ff 75 10             	pushl  0x10(%ebp)
  802a4b:	ff 75 0c             	pushl  0xc(%ebp)
  802a4e:	ff 75 08             	pushl  0x8(%ebp)
  802a51:	6a 20                	push   $0x20
  802a53:	e8 32 fc ff ff       	call   80268a <syscall>
  802a58:	83 c4 18             	add    $0x18,%esp
	return ;
  802a5b:	90                   	nop
}
  802a5c:	c9                   	leave  
  802a5d:	c3                   	ret    

00802a5e <chktst>:
void chktst(uint32 n)
{
  802a5e:	55                   	push   %ebp
  802a5f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  802a61:	6a 00                	push   $0x0
  802a63:	6a 00                	push   $0x0
  802a65:	6a 00                	push   $0x0
  802a67:	6a 00                	push   $0x0
  802a69:	ff 75 08             	pushl  0x8(%ebp)
  802a6c:	6a 22                	push   $0x22
  802a6e:	e8 17 fc ff ff       	call   80268a <syscall>
  802a73:	83 c4 18             	add    $0x18,%esp
	return ;
  802a76:	90                   	nop
}
  802a77:	c9                   	leave  
  802a78:	c3                   	ret    

00802a79 <inctst>:

void inctst()
{
  802a79:	55                   	push   %ebp
  802a7a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  802a7c:	6a 00                	push   $0x0
  802a7e:	6a 00                	push   $0x0
  802a80:	6a 00                	push   $0x0
  802a82:	6a 00                	push   $0x0
  802a84:	6a 00                	push   $0x0
  802a86:	6a 23                	push   $0x23
  802a88:	e8 fd fb ff ff       	call   80268a <syscall>
  802a8d:	83 c4 18             	add    $0x18,%esp
	return ;
  802a90:	90                   	nop
}
  802a91:	c9                   	leave  
  802a92:	c3                   	ret    

00802a93 <gettst>:
uint32 gettst()
{
  802a93:	55                   	push   %ebp
  802a94:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  802a96:	6a 00                	push   $0x0
  802a98:	6a 00                	push   $0x0
  802a9a:	6a 00                	push   $0x0
  802a9c:	6a 00                	push   $0x0
  802a9e:	6a 00                	push   $0x0
  802aa0:	6a 24                	push   $0x24
  802aa2:	e8 e3 fb ff ff       	call   80268a <syscall>
  802aa7:	83 c4 18             	add    $0x18,%esp
}
  802aaa:	c9                   	leave  
  802aab:	c3                   	ret    

00802aac <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  802aac:	55                   	push   %ebp
  802aad:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  802aaf:	6a 00                	push   $0x0
  802ab1:	6a 00                	push   $0x0
  802ab3:	6a 00                	push   $0x0
  802ab5:	6a 00                	push   $0x0
  802ab7:	6a 00                	push   $0x0
  802ab9:	6a 25                	push   $0x25
  802abb:	e8 ca fb ff ff       	call   80268a <syscall>
  802ac0:	83 c4 18             	add    $0x18,%esp
  802ac3:	a3 48 50 80 00       	mov    %eax,0x805048
	return uheapPlaceStrategy ;
  802ac8:	a1 48 50 80 00       	mov    0x805048,%eax
}
  802acd:	c9                   	leave  
  802ace:	c3                   	ret    

00802acf <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  802acf:	55                   	push   %ebp
  802ad0:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  802ad2:	8b 45 08             	mov    0x8(%ebp),%eax
  802ad5:	a3 48 50 80 00       	mov    %eax,0x805048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  802ada:	6a 00                	push   $0x0
  802adc:	6a 00                	push   $0x0
  802ade:	6a 00                	push   $0x0
  802ae0:	6a 00                	push   $0x0
  802ae2:	ff 75 08             	pushl  0x8(%ebp)
  802ae5:	6a 26                	push   $0x26
  802ae7:	e8 9e fb ff ff       	call   80268a <syscall>
  802aec:	83 c4 18             	add    $0x18,%esp
	return ;
  802aef:	90                   	nop
}
  802af0:	c9                   	leave  
  802af1:	c3                   	ret    

00802af2 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  802af2:	55                   	push   %ebp
  802af3:	89 e5                	mov    %esp,%ebp
  802af5:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  802af6:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802af9:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802afc:	8b 55 0c             	mov    0xc(%ebp),%edx
  802aff:	8b 45 08             	mov    0x8(%ebp),%eax
  802b02:	6a 00                	push   $0x0
  802b04:	53                   	push   %ebx
  802b05:	51                   	push   %ecx
  802b06:	52                   	push   %edx
  802b07:	50                   	push   %eax
  802b08:	6a 27                	push   $0x27
  802b0a:	e8 7b fb ff ff       	call   80268a <syscall>
  802b0f:	83 c4 18             	add    $0x18,%esp
}
  802b12:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802b15:	c9                   	leave  
  802b16:	c3                   	ret    

00802b17 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  802b17:	55                   	push   %ebp
  802b18:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  802b1a:	8b 55 0c             	mov    0xc(%ebp),%edx
  802b1d:	8b 45 08             	mov    0x8(%ebp),%eax
  802b20:	6a 00                	push   $0x0
  802b22:	6a 00                	push   $0x0
  802b24:	6a 00                	push   $0x0
  802b26:	52                   	push   %edx
  802b27:	50                   	push   %eax
  802b28:	6a 28                	push   $0x28
  802b2a:	e8 5b fb ff ff       	call   80268a <syscall>
  802b2f:	83 c4 18             	add    $0x18,%esp
}
  802b32:	c9                   	leave  
  802b33:	c3                   	ret    

00802b34 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  802b34:	55                   	push   %ebp
  802b35:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  802b37:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802b3a:	8b 55 0c             	mov    0xc(%ebp),%edx
  802b3d:	8b 45 08             	mov    0x8(%ebp),%eax
  802b40:	6a 00                	push   $0x0
  802b42:	51                   	push   %ecx
  802b43:	ff 75 10             	pushl  0x10(%ebp)
  802b46:	52                   	push   %edx
  802b47:	50                   	push   %eax
  802b48:	6a 29                	push   $0x29
  802b4a:	e8 3b fb ff ff       	call   80268a <syscall>
  802b4f:	83 c4 18             	add    $0x18,%esp
}
  802b52:	c9                   	leave  
  802b53:	c3                   	ret    

00802b54 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  802b54:	55                   	push   %ebp
  802b55:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  802b57:	6a 00                	push   $0x0
  802b59:	6a 00                	push   $0x0
  802b5b:	ff 75 10             	pushl  0x10(%ebp)
  802b5e:	ff 75 0c             	pushl  0xc(%ebp)
  802b61:	ff 75 08             	pushl  0x8(%ebp)
  802b64:	6a 12                	push   $0x12
  802b66:	e8 1f fb ff ff       	call   80268a <syscall>
  802b6b:	83 c4 18             	add    $0x18,%esp
	return ;
  802b6e:	90                   	nop
}
  802b6f:	c9                   	leave  
  802b70:	c3                   	ret    

00802b71 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  802b71:	55                   	push   %ebp
  802b72:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  802b74:	8b 55 0c             	mov    0xc(%ebp),%edx
  802b77:	8b 45 08             	mov    0x8(%ebp),%eax
  802b7a:	6a 00                	push   $0x0
  802b7c:	6a 00                	push   $0x0
  802b7e:	6a 00                	push   $0x0
  802b80:	52                   	push   %edx
  802b81:	50                   	push   %eax
  802b82:	6a 2a                	push   $0x2a
  802b84:	e8 01 fb ff ff       	call   80268a <syscall>
  802b89:	83 c4 18             	add    $0x18,%esp
	return;
  802b8c:	90                   	nop
}
  802b8d:	c9                   	leave  
  802b8e:	c3                   	ret    

00802b8f <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802b8f:	55                   	push   %ebp
  802b90:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  802b92:	6a 00                	push   $0x0
  802b94:	6a 00                	push   $0x0
  802b96:	6a 00                	push   $0x0
  802b98:	6a 00                	push   $0x0
  802b9a:	6a 00                	push   $0x0
  802b9c:	6a 2b                	push   $0x2b
  802b9e:	e8 e7 fa ff ff       	call   80268a <syscall>
  802ba3:	83 c4 18             	add    $0x18,%esp
}
  802ba6:	c9                   	leave  
  802ba7:	c3                   	ret    

00802ba8 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802ba8:	55                   	push   %ebp
  802ba9:	89 e5                	mov    %esp,%ebp
  802bab:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802bae:	83 ec 04             	sub    $0x4,%esp
  802bb1:	68 38 44 80 00       	push   $0x804438
  802bb6:	68 0a 01 00 00       	push   $0x10a
  802bbb:	68 48 44 80 00       	push   $0x804448
  802bc0:	e8 39 e1 ff ff       	call   800cfe <_panic>

00802bc5 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802bc5:	55                   	push   %ebp
  802bc6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802bc8:	6a 00                	push   $0x0
  802bca:	6a 00                	push   $0x0
  802bcc:	6a 00                	push   $0x0
  802bce:	ff 75 0c             	pushl  0xc(%ebp)
  802bd1:	ff 75 08             	pushl  0x8(%ebp)
  802bd4:	6a 33                	push   $0x33
  802bd6:	e8 af fa ff ff       	call   80268a <syscall>
  802bdb:	83 c4 18             	add    $0x18,%esp
	return;
  802bde:	90                   	nop
}
  802bdf:	c9                   	leave  
  802be0:	c3                   	ret    

00802be1 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  802be1:	55                   	push   %ebp
  802be2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  802be4:	6a 00                	push   $0x0
  802be6:	6a 00                	push   $0x0
  802be8:	6a 00                	push   $0x0
  802bea:	ff 75 0c             	pushl  0xc(%ebp)
  802bed:	ff 75 08             	pushl  0x8(%ebp)
  802bf0:	6a 34                	push   $0x34
  802bf2:	e8 93 fa ff ff       	call   80268a <syscall>
  802bf7:	83 c4 18             	add    $0x18,%esp
	return ;
  802bfa:	90                   	nop
}
  802bfb:	c9                   	leave  
  802bfc:	c3                   	ret    

00802bfd <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802bfd:	55                   	push   %ebp
  802bfe:	89 e5                	mov    %esp,%ebp
  802c00:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802c03:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  802c0a:	eb 36                	jmp    802c42 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  802c0c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802c0f:	c1 e0 04             	shl    $0x4,%eax
  802c12:	05 60 50 80 00       	add    $0x805060,%eax
  802c17:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802c1d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802c20:	c1 e0 04             	shl    $0x4,%eax
  802c23:	05 64 50 80 00       	add    $0x805064,%eax
  802c28:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802c2e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802c31:	c1 e0 04             	shl    $0x4,%eax
  802c34:	05 6c 50 80 00       	add    $0x80506c,%eax
  802c39:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802c3f:	ff 45 fc             	incl   -0x4(%ebp)
  802c42:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  802c46:	7e c4                	jle    802c0c <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802c48:	90                   	nop
  802c49:	c9                   	leave  
  802c4a:	c3                   	ret    

00802c4b <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  802c4b:	55                   	push   %ebp
  802c4c:	89 e5                	mov    %esp,%ebp
  802c4e:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802c51:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802c58:	eb 24                	jmp    802c7e <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802c5a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c5d:	c1 e0 04             	shl    $0x4,%eax
  802c60:	05 6c 50 80 00       	add    $0x80506c,%eax
  802c65:	8b 00                	mov    (%eax),%eax
  802c67:	83 ec 04             	sub    $0x4,%esp
  802c6a:	50                   	push   %eax
  802c6b:	ff 75 f4             	pushl  -0xc(%ebp)
  802c6e:	68 58 44 80 00       	push   $0x804458
  802c73:	e8 54 e3 ff ff       	call   800fcc <cprintf>
  802c78:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802c7b:	ff 45 f4             	incl   -0xc(%ebp)
  802c7e:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802c82:	7e d6                	jle    802c5a <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802c84:	90                   	nop
  802c85:	c9                   	leave  
  802c86:	c3                   	ret    

00802c87 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  802c87:	55                   	push   %ebp
  802c88:	89 e5                	mov    %esp,%ebp
  802c8a:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  802c8d:	8b 45 08             	mov    0x8(%ebp),%eax
  802c90:	83 e8 0a             	sub    $0xa,%eax
  802c93:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  802c96:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802c99:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  802c9c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802c9f:	8a 00                	mov    (%eax),%al
  802ca1:	0f b6 c0             	movzbl %al,%eax
  802ca4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  802ca7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802caa:	ba 01 00 00 00       	mov    $0x1,%edx
  802caf:	88 c1                	mov    %al,%cl
  802cb1:	d3 e2                	shl    %cl,%edx
  802cb3:	89 d0                	mov    %edx,%eax

}
  802cb5:	c9                   	leave  
  802cb6:	c3                   	ret    

00802cb7 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  802cb7:	55                   	push   %ebp
  802cb8:	89 e5                	mov    %esp,%ebp
  802cba:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  802cbd:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802cc1:	75 0a                	jne    802ccd <alloc_block+0x16>
  802cc3:	b8 00 00 00 00       	mov    $0x0,%eax
  802cc8:	e9 9e 04 00 00       	jmp    80316b <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  802ccd:	8b 45 08             	mov    0x8(%ebp),%eax
  802cd0:	83 c0 0a             	add    $0xa,%eax
  802cd3:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802cd6:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802cdd:	eb 1e                	jmp    802cfd <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  802cdf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ce2:	ba 01 00 00 00       	mov    $0x1,%edx
  802ce7:	88 c1                	mov    %al,%cl
  802ce9:	d3 e2                	shl    %cl,%edx
  802ceb:	89 d0                	mov    %edx,%eax
  802ced:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802cf0:	72 08                	jb     802cfa <alloc_block+0x43>
			level=i;
  802cf2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802cf5:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802cf8:	eb 09                	jmp    802d03 <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802cfa:	ff 45 f0             	incl   -0x10(%ebp)
  802cfd:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802d01:	7e dc                	jle    802cdf <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  802d03:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802d0a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d0d:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  802d10:	eb 23                	jmp    802d35 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  802d12:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d15:	c1 e0 04             	shl    $0x4,%eax
  802d18:	05 6c 50 80 00       	add    $0x80506c,%eax
  802d1d:	8b 00                	mov    (%eax),%eax
  802d1f:	85 c0                	test   %eax,%eax
  802d21:	74 0f                	je     802d32 <alloc_block+0x7b>
			found = 1;
  802d23:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  802d2a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d2d:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  802d30:	eb 09                	jmp    802d3b <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802d32:	ff 45 e4             	incl   -0x1c(%ebp)
  802d35:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  802d39:	7e d7                	jle    802d12 <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  802d3b:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802d3f:	0f 85 4e 03 00 00    	jne    803093 <alloc_block+0x3dc>

		void *address = create_buddy_space();
  802d45:	e8 f7 f2 ff ff       	call   802041 <create_buddy_space>
  802d4a:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  802d4d:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802d51:	75 0a                	jne    802d5d <alloc_block+0xa6>
  802d53:	b8 00 00 00 00       	mov    $0x0,%eax
  802d58:	e9 0e 04 00 00       	jmp    80316b <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  802d5d:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802d60:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  802d63:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802d66:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802d69:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802d6c:	05 00 08 00 00       	add    $0x800,%eax
  802d71:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  802d74:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802d77:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  802d7a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802d7d:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  802d81:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802d84:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  802d87:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802d8a:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  802d8e:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802d91:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  802d94:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  802d98:	75 14                	jne    802dae <alloc_block+0xf7>
  802d9a:	83 ec 04             	sub    $0x4,%esp
  802d9d:	68 68 44 80 00       	push   $0x804468
  802da2:	6a 5a                	push   $0x5a
  802da4:	68 8b 44 80 00       	push   $0x80448b
  802da9:	e8 50 df ff ff       	call   800cfe <_panic>
  802dae:	8b 15 10 51 80 00    	mov    0x805110,%edx
  802db4:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802db7:	89 50 02             	mov    %edx,0x2(%eax)
  802dba:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802dbd:	8b 40 02             	mov    0x2(%eax),%eax
  802dc0:	85 c0                	test   %eax,%eax
  802dc2:	74 0d                	je     802dd1 <alloc_block+0x11a>
  802dc4:	a1 10 51 80 00       	mov    0x805110,%eax
  802dc9:	8b 55 cc             	mov    -0x34(%ebp),%edx
  802dcc:	89 50 06             	mov    %edx,0x6(%eax)
  802dcf:	eb 08                	jmp    802dd9 <alloc_block+0x122>
  802dd1:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802dd4:	a3 14 51 80 00       	mov    %eax,0x805114
  802dd9:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802ddc:	a3 10 51 80 00       	mov    %eax,0x805110
  802de1:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802de4:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802deb:	a1 1c 51 80 00       	mov    0x80511c,%eax
  802df0:	40                   	inc    %eax
  802df1:	a3 1c 51 80 00       	mov    %eax,0x80511c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  802df6:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802dfa:	75 14                	jne    802e10 <alloc_block+0x159>
  802dfc:	83 ec 04             	sub    $0x4,%esp
  802dff:	68 68 44 80 00       	push   $0x804468
  802e04:	6a 5b                	push   $0x5b
  802e06:	68 8b 44 80 00       	push   $0x80448b
  802e0b:	e8 ee de ff ff       	call   800cfe <_panic>
  802e10:	8b 15 10 51 80 00    	mov    0x805110,%edx
  802e16:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802e19:	89 50 02             	mov    %edx,0x2(%eax)
  802e1c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802e1f:	8b 40 02             	mov    0x2(%eax),%eax
  802e22:	85 c0                	test   %eax,%eax
  802e24:	74 0d                	je     802e33 <alloc_block+0x17c>
  802e26:	a1 10 51 80 00       	mov    0x805110,%eax
  802e2b:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802e2e:	89 50 06             	mov    %edx,0x6(%eax)
  802e31:	eb 08                	jmp    802e3b <alloc_block+0x184>
  802e33:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802e36:	a3 14 51 80 00       	mov    %eax,0x805114
  802e3b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802e3e:	a3 10 51 80 00       	mov    %eax,0x805110
  802e43:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802e46:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802e4d:	a1 1c 51 80 00       	mov    0x80511c,%eax
  802e52:	40                   	inc    %eax
  802e53:	a3 1c 51 80 00       	mov    %eax,0x80511c
		first_free_level=BUDDY_UPPER_LEVEL;
  802e58:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  802e5f:	e9 2f 02 00 00       	jmp    803093 <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  802e64:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e67:	c1 e0 04             	shl    $0x4,%eax
  802e6a:	05 60 50 80 00       	add    $0x805060,%eax
  802e6f:	8b 00                	mov    (%eax),%eax
  802e71:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  802e74:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802e78:	75 14                	jne    802e8e <alloc_block+0x1d7>
  802e7a:	83 ec 04             	sub    $0x4,%esp
  802e7d:	68 a3 44 80 00       	push   $0x8044a3
  802e82:	6a 62                	push   $0x62
  802e84:	68 8b 44 80 00       	push   $0x80448b
  802e89:	e8 70 de ff ff       	call   800cfe <_panic>
  802e8e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e91:	8b 40 02             	mov    0x2(%eax),%eax
  802e94:	85 c0                	test   %eax,%eax
  802e96:	74 11                	je     802ea9 <alloc_block+0x1f2>
  802e98:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e9b:	8b 40 02             	mov    0x2(%eax),%eax
  802e9e:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802ea1:	8b 52 06             	mov    0x6(%edx),%edx
  802ea4:	89 50 06             	mov    %edx,0x6(%eax)
  802ea7:	eb 14                	jmp    802ebd <alloc_block+0x206>
  802ea9:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802eac:	8b 40 06             	mov    0x6(%eax),%eax
  802eaf:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802eb2:	c1 e2 04             	shl    $0x4,%edx
  802eb5:	81 c2 64 50 80 00    	add    $0x805064,%edx
  802ebb:	89 02                	mov    %eax,(%edx)
  802ebd:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ec0:	8b 40 06             	mov    0x6(%eax),%eax
  802ec3:	85 c0                	test   %eax,%eax
  802ec5:	74 11                	je     802ed8 <alloc_block+0x221>
  802ec7:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802eca:	8b 40 06             	mov    0x6(%eax),%eax
  802ecd:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802ed0:	8b 52 02             	mov    0x2(%edx),%edx
  802ed3:	89 50 02             	mov    %edx,0x2(%eax)
  802ed6:	eb 14                	jmp    802eec <alloc_block+0x235>
  802ed8:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802edb:	8b 40 02             	mov    0x2(%eax),%eax
  802ede:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802ee1:	c1 e2 04             	shl    $0x4,%edx
  802ee4:	81 c2 60 50 80 00    	add    $0x805060,%edx
  802eea:	89 02                	mov    %eax,(%edx)
  802eec:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802eef:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802ef6:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ef9:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802f00:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802f03:	c1 e0 04             	shl    $0x4,%eax
  802f06:	05 6c 50 80 00       	add    $0x80506c,%eax
  802f0b:	8b 00                	mov    (%eax),%eax
  802f0d:	8d 50 ff             	lea    -0x1(%eax),%edx
  802f10:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802f13:	c1 e0 04             	shl    $0x4,%eax
  802f16:	05 6c 50 80 00       	add    $0x80506c,%eax
  802f1b:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  802f1d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802f20:	48                   	dec    %eax
  802f21:	ba 01 00 00 00       	mov    $0x1,%edx
  802f26:	88 c1                	mov    %al,%cl
  802f28:	d3 e2                	shl    %cl,%edx
  802f2a:	89 d0                	mov    %edx,%eax
  802f2c:	89 c2                	mov    %eax,%edx
  802f2e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802f31:	31 d0                	xor    %edx,%eax
  802f33:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  802f36:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802f39:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  802f3c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802f3f:	8d 50 ff             	lea    -0x1(%eax),%edx
  802f42:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802f45:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  802f47:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802f4a:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  802f4e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802f51:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802f55:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802f58:	8d 50 ff             	lea    -0x1(%eax),%edx
  802f5b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802f5e:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  802f60:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802f64:	75 14                	jne    802f7a <alloc_block+0x2c3>
  802f66:	83 ec 04             	sub    $0x4,%esp
  802f69:	68 68 44 80 00       	push   $0x804468
  802f6e:	6a 69                	push   $0x69
  802f70:	68 8b 44 80 00       	push   $0x80448b
  802f75:	e8 84 dd ff ff       	call   800cfe <_panic>
  802f7a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802f7d:	48                   	dec    %eax
  802f7e:	c1 e0 04             	shl    $0x4,%eax
  802f81:	05 60 50 80 00       	add    $0x805060,%eax
  802f86:	8b 10                	mov    (%eax),%edx
  802f88:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802f8b:	89 50 02             	mov    %edx,0x2(%eax)
  802f8e:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802f91:	8b 40 02             	mov    0x2(%eax),%eax
  802f94:	85 c0                	test   %eax,%eax
  802f96:	74 16                	je     802fae <alloc_block+0x2f7>
  802f98:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802f9b:	48                   	dec    %eax
  802f9c:	c1 e0 04             	shl    $0x4,%eax
  802f9f:	05 60 50 80 00       	add    $0x805060,%eax
  802fa4:	8b 00                	mov    (%eax),%eax
  802fa6:	8b 55 c0             	mov    -0x40(%ebp),%edx
  802fa9:	89 50 06             	mov    %edx,0x6(%eax)
  802fac:	eb 12                	jmp    802fc0 <alloc_block+0x309>
  802fae:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802fb1:	48                   	dec    %eax
  802fb2:	c1 e0 04             	shl    $0x4,%eax
  802fb5:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  802fbb:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802fbe:	89 02                	mov    %eax,(%edx)
  802fc0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802fc3:	48                   	dec    %eax
  802fc4:	c1 e0 04             	shl    $0x4,%eax
  802fc7:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  802fcd:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802fd0:	89 02                	mov    %eax,(%edx)
  802fd2:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802fd5:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802fdc:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802fdf:	48                   	dec    %eax
  802fe0:	89 c2                	mov    %eax,%edx
  802fe2:	c1 e2 04             	shl    $0x4,%edx
  802fe5:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  802feb:	8b 12                	mov    (%edx),%edx
  802fed:	42                   	inc    %edx
  802fee:	c1 e0 04             	shl    $0x4,%eax
  802ff1:	05 6c 50 80 00       	add    $0x80506c,%eax
  802ff6:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  802ff8:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802ffc:	75 14                	jne    803012 <alloc_block+0x35b>
  802ffe:	83 ec 04             	sub    $0x4,%esp
  803001:	68 68 44 80 00       	push   $0x804468
  803006:	6a 6a                	push   $0x6a
  803008:	68 8b 44 80 00       	push   $0x80448b
  80300d:	e8 ec dc ff ff       	call   800cfe <_panic>
  803012:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803015:	48                   	dec    %eax
  803016:	c1 e0 04             	shl    $0x4,%eax
  803019:	05 60 50 80 00       	add    $0x805060,%eax
  80301e:	8b 10                	mov    (%eax),%edx
  803020:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803023:	89 50 02             	mov    %edx,0x2(%eax)
  803026:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803029:	8b 40 02             	mov    0x2(%eax),%eax
  80302c:	85 c0                	test   %eax,%eax
  80302e:	74 16                	je     803046 <alloc_block+0x38f>
  803030:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803033:	48                   	dec    %eax
  803034:	c1 e0 04             	shl    $0x4,%eax
  803037:	05 60 50 80 00       	add    $0x805060,%eax
  80303c:	8b 00                	mov    (%eax),%eax
  80303e:	8b 55 c8             	mov    -0x38(%ebp),%edx
  803041:	89 50 06             	mov    %edx,0x6(%eax)
  803044:	eb 12                	jmp    803058 <alloc_block+0x3a1>
  803046:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803049:	48                   	dec    %eax
  80304a:	c1 e0 04             	shl    $0x4,%eax
  80304d:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  803053:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803056:	89 02                	mov    %eax,(%edx)
  803058:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80305b:	48                   	dec    %eax
  80305c:	c1 e0 04             	shl    $0x4,%eax
  80305f:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  803065:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803068:	89 02                	mov    %eax,(%edx)
  80306a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80306d:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803074:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803077:	48                   	dec    %eax
  803078:	89 c2                	mov    %eax,%edx
  80307a:	c1 e2 04             	shl    $0x4,%edx
  80307d:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  803083:	8b 12                	mov    (%edx),%edx
  803085:	42                   	inc    %edx
  803086:	c1 e0 04             	shl    $0x4,%eax
  803089:	05 6c 50 80 00       	add    $0x80506c,%eax
  80308e:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  803090:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  803093:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803096:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803099:	0f 87 c5 fd ff ff    	ja     802e64 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  80309f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8030a2:	c1 e0 04             	shl    $0x4,%eax
  8030a5:	05 60 50 80 00       	add    $0x805060,%eax
  8030aa:	8b 00                	mov    (%eax),%eax
  8030ac:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  8030af:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  8030b3:	75 14                	jne    8030c9 <alloc_block+0x412>
  8030b5:	83 ec 04             	sub    $0x4,%esp
  8030b8:	68 a3 44 80 00       	push   $0x8044a3
  8030bd:	6a 6e                	push   $0x6e
  8030bf:	68 8b 44 80 00       	push   $0x80448b
  8030c4:	e8 35 dc ff ff       	call   800cfe <_panic>
  8030c9:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8030cc:	8b 40 02             	mov    0x2(%eax),%eax
  8030cf:	85 c0                	test   %eax,%eax
  8030d1:	74 11                	je     8030e4 <alloc_block+0x42d>
  8030d3:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8030d6:	8b 40 02             	mov    0x2(%eax),%eax
  8030d9:	8b 55 bc             	mov    -0x44(%ebp),%edx
  8030dc:	8b 52 06             	mov    0x6(%edx),%edx
  8030df:	89 50 06             	mov    %edx,0x6(%eax)
  8030e2:	eb 14                	jmp    8030f8 <alloc_block+0x441>
  8030e4:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8030e7:	8b 40 06             	mov    0x6(%eax),%eax
  8030ea:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8030ed:	c1 e2 04             	shl    $0x4,%edx
  8030f0:	81 c2 64 50 80 00    	add    $0x805064,%edx
  8030f6:	89 02                	mov    %eax,(%edx)
  8030f8:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8030fb:	8b 40 06             	mov    0x6(%eax),%eax
  8030fe:	85 c0                	test   %eax,%eax
  803100:	74 11                	je     803113 <alloc_block+0x45c>
  803102:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803105:	8b 40 06             	mov    0x6(%eax),%eax
  803108:	8b 55 bc             	mov    -0x44(%ebp),%edx
  80310b:	8b 52 02             	mov    0x2(%edx),%edx
  80310e:	89 50 02             	mov    %edx,0x2(%eax)
  803111:	eb 14                	jmp    803127 <alloc_block+0x470>
  803113:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803116:	8b 40 02             	mov    0x2(%eax),%eax
  803119:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80311c:	c1 e2 04             	shl    $0x4,%edx
  80311f:	81 c2 60 50 80 00    	add    $0x805060,%edx
  803125:	89 02                	mov    %eax,(%edx)
  803127:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80312a:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803131:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803134:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80313b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80313e:	c1 e0 04             	shl    $0x4,%eax
  803141:	05 6c 50 80 00       	add    $0x80506c,%eax
  803146:	8b 00                	mov    (%eax),%eax
  803148:	8d 50 ff             	lea    -0x1(%eax),%edx
  80314b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80314e:	c1 e0 04             	shl    $0x4,%eax
  803151:	05 6c 50 80 00       	add    $0x80506c,%eax
  803156:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  803158:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80315b:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  80315f:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803162:	83 c0 0a             	add    $0xa,%eax
  803165:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  803168:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  80316b:	c9                   	leave  
  80316c:	c3                   	ret    

0080316d <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  80316d:	55                   	push   %ebp
  80316e:	89 e5                	mov    %esp,%ebp
  803170:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  803173:	8b 45 08             	mov    0x8(%ebp),%eax
  803176:	83 e8 0a             	sub    $0xa,%eax
  803179:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  80317c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80317f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  803182:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803185:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  803189:	e9 1a 01 00 00       	jmp    8032a8 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  80318e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803191:	83 c0 0a             	add    $0xa,%eax
  803194:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  803197:	ff 75 ec             	pushl  -0x14(%ebp)
  80319a:	e8 e8 fa ff ff       	call   802c87 <get_block_size>
  80319f:	83 c4 04             	add    $0x4,%esp
  8031a2:	33 45 f4             	xor    -0xc(%ebp),%eax
  8031a5:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  8031a8:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8031ab:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  8031ae:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8031b1:	8a 40 01             	mov    0x1(%eax),%al
  8031b4:	3c 01                	cmp    $0x1,%al
  8031b6:	0f 85 f9 00 00 00    	jne    8032b5 <free_block+0x148>
  8031bc:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8031bf:	8a 10                	mov    (%eax),%dl
  8031c1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031c4:	8a 00                	mov    (%eax),%al
  8031c6:	38 c2                	cmp    %al,%dl
  8031c8:	0f 85 e7 00 00 00    	jne    8032b5 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  8031ce:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8031d1:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8031d4:	73 06                	jae    8031dc <free_block+0x6f>
  8031d6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8031d9:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  8031dc:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8031e0:	75 17                	jne    8031f9 <free_block+0x8c>
  8031e2:	83 ec 04             	sub    $0x4,%esp
  8031e5:	68 a3 44 80 00       	push   $0x8044a3
  8031ea:	68 83 00 00 00       	push   $0x83
  8031ef:	68 8b 44 80 00       	push   $0x80448b
  8031f4:	e8 05 db ff ff       	call   800cfe <_panic>
  8031f9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8031fc:	8b 40 02             	mov    0x2(%eax),%eax
  8031ff:	85 c0                	test   %eax,%eax
  803201:	74 11                	je     803214 <free_block+0xa7>
  803203:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803206:	8b 40 02             	mov    0x2(%eax),%eax
  803209:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80320c:	8b 52 06             	mov    0x6(%edx),%edx
  80320f:	89 50 06             	mov    %edx,0x6(%eax)
  803212:	eb 19                	jmp    80322d <free_block+0xc0>
  803214:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803217:	8a 00                	mov    (%eax),%al
  803219:	0f b6 d0             	movzbl %al,%edx
  80321c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80321f:	8b 40 06             	mov    0x6(%eax),%eax
  803222:	c1 e2 04             	shl    $0x4,%edx
  803225:	81 c2 64 50 80 00    	add    $0x805064,%edx
  80322b:	89 02                	mov    %eax,(%edx)
  80322d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803230:	8b 40 06             	mov    0x6(%eax),%eax
  803233:	85 c0                	test   %eax,%eax
  803235:	74 11                	je     803248 <free_block+0xdb>
  803237:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80323a:	8b 40 06             	mov    0x6(%eax),%eax
  80323d:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  803240:	8b 52 02             	mov    0x2(%edx),%edx
  803243:	89 50 02             	mov    %edx,0x2(%eax)
  803246:	eb 19                	jmp    803261 <free_block+0xf4>
  803248:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80324b:	8a 00                	mov    (%eax),%al
  80324d:	0f b6 d0             	movzbl %al,%edx
  803250:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803253:	8b 40 02             	mov    0x2(%eax),%eax
  803256:	c1 e2 04             	shl    $0x4,%edx
  803259:	81 c2 60 50 80 00    	add    $0x805060,%edx
  80325f:	89 02                	mov    %eax,(%edx)
  803261:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803264:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80326b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80326e:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803275:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803278:	8a 00                	mov    (%eax),%al
  80327a:	0f b6 c0             	movzbl %al,%eax
  80327d:	89 c2                	mov    %eax,%edx
  80327f:	c1 e2 04             	shl    $0x4,%edx
  803282:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  803288:	8b 12                	mov    (%edx),%edx
  80328a:	4a                   	dec    %edx
  80328b:	c1 e0 04             	shl    $0x4,%eax
  80328e:	05 6c 50 80 00       	add    $0x80506c,%eax
  803293:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  803295:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803298:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  80329b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80329e:	8a 00                	mov    (%eax),%al
  8032a0:	8d 50 01             	lea    0x1(%eax),%edx
  8032a3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8032a6:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  8032a8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8032ab:	8a 00                	mov    (%eax),%al
  8032ad:	3c 0b                	cmp    $0xb,%al
  8032af:	0f 86 d9 fe ff ff    	jbe    80318e <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  8032b5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8032b8:	8a 00                	mov    (%eax),%al
  8032ba:	3c 0b                	cmp    $0xb,%al
  8032bc:	76 1c                	jbe    8032da <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  8032be:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8032c1:	83 c0 0a             	add    $0xa,%eax
  8032c4:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  8032c7:	83 ec 0c             	sub    $0xc,%esp
  8032ca:	ff 75 e0             	pushl  -0x20(%ebp)
  8032cd:	e8 b9 ed ff ff       	call   80208b <delete_buddy_space>
  8032d2:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  8032d5:	e9 af 00 00 00       	jmp    803389 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  8032da:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8032de:	75 17                	jne    8032f7 <free_block+0x18a>
  8032e0:	83 ec 04             	sub    $0x4,%esp
  8032e3:	68 68 44 80 00       	push   $0x804468
  8032e8:	68 8d 00 00 00       	push   $0x8d
  8032ed:	68 8b 44 80 00       	push   $0x80448b
  8032f2:	e8 07 da ff ff       	call   800cfe <_panic>
  8032f7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8032fa:	8a 00                	mov    (%eax),%al
  8032fc:	0f b6 c0             	movzbl %al,%eax
  8032ff:	c1 e0 04             	shl    $0x4,%eax
  803302:	05 60 50 80 00       	add    $0x805060,%eax
  803307:	8b 10                	mov    (%eax),%edx
  803309:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80330c:	89 50 02             	mov    %edx,0x2(%eax)
  80330f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803312:	8b 40 02             	mov    0x2(%eax),%eax
  803315:	85 c0                	test   %eax,%eax
  803317:	74 1a                	je     803333 <free_block+0x1c6>
  803319:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80331c:	8a 00                	mov    (%eax),%al
  80331e:	0f b6 c0             	movzbl %al,%eax
  803321:	c1 e0 04             	shl    $0x4,%eax
  803324:	05 60 50 80 00       	add    $0x805060,%eax
  803329:	8b 00                	mov    (%eax),%eax
  80332b:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80332e:	89 50 06             	mov    %edx,0x6(%eax)
  803331:	eb 16                	jmp    803349 <free_block+0x1dc>
  803333:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803336:	8a 00                	mov    (%eax),%al
  803338:	0f b6 c0             	movzbl %al,%eax
  80333b:	c1 e0 04             	shl    $0x4,%eax
  80333e:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  803344:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803347:	89 02                	mov    %eax,(%edx)
  803349:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80334c:	8a 00                	mov    (%eax),%al
  80334e:	0f b6 c0             	movzbl %al,%eax
  803351:	c1 e0 04             	shl    $0x4,%eax
  803354:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  80335a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80335d:	89 02                	mov    %eax,(%edx)
  80335f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803362:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803369:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80336c:	8a 00                	mov    (%eax),%al
  80336e:	0f b6 c0             	movzbl %al,%eax
  803371:	89 c2                	mov    %eax,%edx
  803373:	c1 e2 04             	shl    $0x4,%edx
  803376:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  80337c:	8b 12                	mov    (%edx),%edx
  80337e:	42                   	inc    %edx
  80337f:	c1 e0 04             	shl    $0x4,%eax
  803382:	05 6c 50 80 00       	add    $0x80506c,%eax
  803387:	89 10                	mov    %edx,(%eax)
}
  803389:	90                   	nop
  80338a:	c9                   	leave  
  80338b:	c3                   	ret    

0080338c <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  80338c:	55                   	push   %ebp
  80338d:	89 e5                	mov    %esp,%ebp
  80338f:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  803392:	83 ec 04             	sub    $0x4,%esp
  803395:	68 c4 44 80 00       	push   $0x8044c4
  80339a:	68 9c 00 00 00       	push   $0x9c
  80339f:	68 8b 44 80 00       	push   $0x80448b
  8033a4:	e8 55 d9 ff ff       	call   800cfe <_panic>

008033a9 <ipc_create_data_message>:


/********************/
/*User IPC Functions*/
/********************/
int ipc_create_data_message(uint8 *data, uint16 length, struct Message* msg){
  8033a9:	55                   	push   %ebp
  8033aa:	89 e5                	mov    %esp,%ebp
  8033ac:	83 ec 14             	sub    $0x14,%esp
  8033af:	8b 45 0c             	mov    0xc(%ebp),%eax
  8033b2:	66 89 45 ec          	mov    %ax,-0x14(%ebp)
    int i = 0;
  8033b6:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
    if (msg==NULL || data==NULL || length==0 ||length>MSG_MAX_SIZE ) {
  8033bd:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8033c1:	74 15                	je     8033d8 <ipc_create_data_message+0x2f>
  8033c3:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8033c7:	74 0f                	je     8033d8 <ipc_create_data_message+0x2f>
  8033c9:	66 83 7d ec 00       	cmpw   $0x0,-0x14(%ebp)
  8033ce:	74 08                	je     8033d8 <ipc_create_data_message+0x2f>
  8033d0:	66 81 7d ec 80 00    	cmpw   $0x80,-0x14(%ebp)
  8033d6:	76 07                	jbe    8033df <ipc_create_data_message+0x36>
        return E_MB_INV_MSG;
  8033d8:	b8 f7 ff ff ff       	mov    $0xfffffff7,%eax
  8033dd:	eb 3e                	jmp    80341d <ipc_create_data_message+0x74>
    }
    msg->type = MSG_DATA;
  8033df:	8b 45 10             	mov    0x10(%ebp),%eax
  8033e2:	c6 40 08 01          	movb   $0x1,0x8(%eax)
    while(i<length){
  8033e6:	eb 1a                	jmp    803402 <ipc_create_data_message+0x59>
        msg->data[i] = data[i];
  8033e8:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8033eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8033ee:	01 d0                	add    %edx,%eax
  8033f0:	8a 00                	mov    (%eax),%al
  8033f2:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8033f5:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8033f8:	01 ca                	add    %ecx,%edx
  8033fa:	83 c2 09             	add    $0x9,%edx
  8033fd:	88 02                	mov    %al,(%edx)
        i++;
  8033ff:	ff 45 fc             	incl   -0x4(%ebp)
    int i = 0;
    if (msg==NULL || data==NULL || length==0 ||length>MSG_MAX_SIZE ) {
        return E_MB_INV_MSG;
    }
    msg->type = MSG_DATA;
    while(i<length){
  803402:	0f b7 45 ec          	movzwl -0x14(%ebp),%eax
  803406:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  803409:	7f dd                	jg     8033e8 <ipc_create_data_message+0x3f>
        msg->data[i] = data[i];
        i++;
    }
    msg->length = length;
  80340b:	8b 55 10             	mov    0x10(%ebp),%edx
  80340e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803411:	66 89 82 89 00 00 00 	mov    %ax,0x89(%edx)
    return 0;
  803418:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80341d:	c9                   	leave  
  80341e:	c3                   	ret    

0080341f <ipc_send>:

int ipc_send(uint32 destMailboxHandle,struct Message *msg){
  80341f:	55                   	push   %ebp
  803420:	89 e5                	mov    %esp,%ebp
  803422:	53                   	push   %ebx
  803423:	83 ec 04             	sub    $0x4,%esp
    if(msg==NULL || msg->length>MSG_MAX_SIZE || msg->senderID != sys_getenvid()){
  803426:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80342a:	74 1e                	je     80344a <ipc_send+0x2b>
  80342c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80342f:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  803436:	66 3d 80 00          	cmp    $0x80,%ax
  80343a:	77 0e                	ja     80344a <ipc_send+0x2b>
  80343c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80343f:	8b 18                	mov    (%eax),%ebx
  803441:	e8 12 f5 ff ff       	call   802958 <sys_getenvid>
  803446:	39 c3                	cmp    %eax,%ebx
  803448:	74 07                	je     803451 <ipc_send+0x32>
        return E_MB_OPER_FAILED;
  80344a:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  80344f:	eb 2e                	jmp    80347f <ipc_send+0x60>
    }
    if(sys_ipc_send(destMailboxHandle, msg) != 0){
  803451:	83 ec 08             	sub    $0x8,%esp
  803454:	ff 75 0c             	pushl  0xc(%ebp)
  803457:	ff 75 08             	pushl  0x8(%ebp)
  80345a:	e8 ec 02 00 00       	call   80374b <sys_ipc_send>
  80345f:	83 c4 10             	add    $0x10,%esp
  803462:	85 c0                	test   %eax,%eax
  803464:	74 14                	je     80347a <ipc_send+0x5b>
        panic("Error");
  803466:	83 ec 04             	sub    $0x4,%esp
  803469:	68 e8 44 80 00       	push   $0x8044e8
  80346e:	6a 22                	push   $0x22
  803470:	68 ee 44 80 00       	push   $0x8044ee
  803475:	e8 84 d8 ff ff       	call   800cfe <_panic>
    }
    return 0;
  80347a:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80347f:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  803482:	c9                   	leave  
  803483:	c3                   	ret    

00803484 <ipc_receive>:

int ipc_receive(uint32 srcMailboxHandle,struct Message *msg){
  803484:	55                   	push   %ebp
  803485:	89 e5                	mov    %esp,%ebp
  803487:	53                   	push   %ebx
  803488:	83 ec 04             	sub    $0x4,%esp
    if(msg==NULL || msg->length>MSG_MAX_SIZE || (msg->receiverID != sys_getenvid() && msg->receiverID != UINT_MAX)){
  80348b:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80348f:	74 2a                	je     8034bb <ipc_receive+0x37>
  803491:	8b 45 0c             	mov    0xc(%ebp),%eax
  803494:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  80349b:	66 3d 80 00          	cmp    $0x80,%ax
  80349f:	77 1a                	ja     8034bb <ipc_receive+0x37>
  8034a1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8034a4:	8b 58 04             	mov    0x4(%eax),%ebx
  8034a7:	e8 ac f4 ff ff       	call   802958 <sys_getenvid>
  8034ac:	39 c3                	cmp    %eax,%ebx
  8034ae:	74 12                	je     8034c2 <ipc_receive+0x3e>
  8034b0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8034b3:	8b 40 04             	mov    0x4(%eax),%eax
  8034b6:	83 f8 ff             	cmp    $0xffffffff,%eax
  8034b9:	74 07                	je     8034c2 <ipc_receive+0x3e>
    return E_MB_OPER_FAILED;
  8034bb:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  8034c0:	eb 2e                	jmp    8034f0 <ipc_receive+0x6c>
     }
     if(sys_ipc_receive(srcMailboxHandle,msg)!=0){
  8034c2:	83 ec 08             	sub    $0x8,%esp
  8034c5:	ff 75 0c             	pushl  0xc(%ebp)
  8034c8:	ff 75 08             	pushl  0x8(%ebp)
  8034cb:	e8 9d 02 00 00       	call   80376d <sys_ipc_receive>
  8034d0:	83 c4 10             	add    $0x10,%esp
  8034d3:	85 c0                	test   %eax,%eax
  8034d5:	74 14                	je     8034eb <ipc_receive+0x67>
    panic("Error");
  8034d7:	83 ec 04             	sub    $0x4,%esp
  8034da:	68 e8 44 80 00       	push   $0x8044e8
  8034df:	6a 2c                	push   $0x2c
  8034e1:	68 ee 44 80 00       	push   $0x8044ee
  8034e6:	e8 13 d8 ff ff       	call   800cfe <_panic>
     }
    return 0;
  8034eb:	b8 00 00 00 00       	mov    $0x0,%eax

}
  8034f0:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8034f3:	c9                   	leave  
  8034f4:	c3                   	ret    

008034f5 <ipc_broadcast>:

int ipc_broadcast(uint32 destMailboxHandle, struct Message *msg)
{
  8034f5:	55                   	push   %ebp
  8034f6:	89 e5                	mov    %esp,%ebp
  8034f8:	53                   	push   %ebx
  8034f9:	83 ec 14             	sub    $0x14,%esp
  int ret;

  if (msg == NULL || msg->senderID != sys_getenvid() || msg->receiverID != UINT_MAX)
  8034fc:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  803500:	74 19                	je     80351b <ipc_broadcast+0x26>
  803502:	8b 45 0c             	mov    0xc(%ebp),%eax
  803505:	8b 18                	mov    (%eax),%ebx
  803507:	e8 4c f4 ff ff       	call   802958 <sys_getenvid>
  80350c:	39 c3                	cmp    %eax,%ebx
  80350e:	75 0b                	jne    80351b <ipc_broadcast+0x26>
  803510:	8b 45 0c             	mov    0xc(%ebp),%eax
  803513:	8b 40 04             	mov    0x4(%eax),%eax
  803516:	83 f8 ff             	cmp    $0xffffffff,%eax
  803519:	74 07                	je     803522 <ipc_broadcast+0x2d>
    return E_MB_OPER_FAILED;
  80351b:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  803520:	eb 56                	jmp    803578 <ipc_broadcast+0x83>

  if (msg->type == MSG_DATA && (msg->length == 0 || msg->length > MSG_MAX_SIZE))
  803522:	8b 45 0c             	mov    0xc(%ebp),%eax
  803525:	8a 40 08             	mov    0x8(%eax),%al
  803528:	3c 01                	cmp    $0x1,%al
  80352a:	75 26                	jne    803552 <ipc_broadcast+0x5d>
  80352c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80352f:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  803536:	66 85 c0             	test   %ax,%ax
  803539:	74 10                	je     80354b <ipc_broadcast+0x56>
  80353b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80353e:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  803545:	66 3d 80 00          	cmp    $0x80,%ax
  803549:	76 07                	jbe    803552 <ipc_broadcast+0x5d>
    return E_MB_OPER_FAILED;
  80354b:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  803550:	eb 26                	jmp    803578 <ipc_broadcast+0x83>

  ret = sys_ipc_broadcast(destMailboxHandle, msg);
  803552:	83 ec 08             	sub    $0x8,%esp
  803555:	ff 75 0c             	pushl  0xc(%ebp)
  803558:	ff 75 08             	pushl  0x8(%ebp)
  80355b:	e8 2f 02 00 00       	call   80378f <sys_ipc_broadcast>
  803560:	83 c4 10             	add    $0x10,%esp
  803563:	89 45 f4             	mov    %eax,-0xc(%ebp)
  if (ret < 0)
  803566:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80356a:	79 07                	jns    803573 <ipc_broadcast+0x7e>
    return E_MB_OPER_FAILED;
  80356c:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  803571:	eb 05                	jmp    803578 <ipc_broadcast+0x83>

  return 0;
  803573:	b8 00 00 00 00       	mov    $0x0,%eax
}
  803578:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80357b:	c9                   	leave  
  80357c:	c3                   	ret    

0080357d <ipc_create_mailbox>:

/******************************************************************************/
int ipc_create_mailbox(char *mailboxName)
{
  80357d:	55                   	push   %ebp
  80357e:	89 e5                	mov    %esp,%ebp
  803580:	83 ec 18             	sub    $0x18,%esp
  int ret;

  /* 1. If env list of handles is full, print error and fail. */
  if (LIST_SIZE(&(myEnv->mailboxHandles.mailbox_handles_list)) == MB_MAX_HANDLES)
  803583:	a1 20 50 80 00       	mov    0x805020,%eax
  803588:	8b 80 60 11 00 00    	mov    0x1160(%eax),%eax
  80358e:	83 f8 20             	cmp    $0x20,%eax
  803591:	75 22                	jne    8035b5 <ipc_create_mailbox+0x38>
  {
    cprintf_colored(TEXT_ERROR_CLR, "[%d] run out of mailbox handles! can't create more\n", myEnv->env_id);
  803593:	a1 20 50 80 00       	mov    0x805020,%eax
  803598:	8b 40 08             	mov    0x8(%eax),%eax
  80359b:	83 ec 04             	sub    $0x4,%esp
  80359e:	50                   	push   %eax
  80359f:	68 f8 44 80 00       	push   $0x8044f8
  8035a4:	6a 7c                	push   $0x7c
  8035a6:	e8 4e da ff ff       	call   800ff9 <cprintf_colored>
  8035ab:	83 c4 10             	add    $0x10,%esp
    return E_MB_OPER_FAILED;
  8035ae:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  8035b3:	eb 21                	jmp    8035d6 <ipc_create_mailbox+0x59>
  }

  /* 2. Call sys_ipc_create_mailbox(). */
  ret = sys_ipc_create_mailbox(mailboxName);
  8035b5:	83 ec 0c             	sub    $0xc,%esp
  8035b8:	ff 75 08             	pushl  0x8(%ebp)
  8035bb:	e8 4a 01 00 00       	call   80370a <sys_ipc_create_mailbox>
  8035c0:	83 c4 10             	add    $0x10,%esp
  8035c3:	89 45 f4             	mov    %eax,-0xc(%ebp)

  /* 3. Negative -> failure; otherwise ret IS the mailbox handle. */
  if (ret < 0)
  8035c6:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8035ca:	79 07                	jns    8035d3 <ipc_create_mailbox+0x56>
    return E_MB_OPER_FAILED;
  8035cc:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  8035d1:	eb 03                	jmp    8035d6 <ipc_create_mailbox+0x59>
  return ret;
  8035d3:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8035d6:	c9                   	leave  
  8035d7:	c3                   	ret    

008035d8 <ipc_delete_mailbox>:

int ipc_delete_mailbox(uint32 mailboxHandle)
{
  8035d8:	55                   	push   %ebp
  8035d9:	89 e5                	mov    %esp,%ebp
  8035db:	83 ec 18             	sub    $0x18,%esp
  int ret = sys_ipc_delete_mailbox(mailboxHandle);
  8035de:	83 ec 0c             	sub    $0xc,%esp
  8035e1:	ff 75 08             	pushl  0x8(%ebp)
  8035e4:	e8 42 01 00 00       	call   80372b <sys_ipc_delete_mailbox>
  8035e9:	83 c4 10             	add    $0x10,%esp
  8035ec:	89 45 f4             	mov    %eax,-0xc(%ebp)

  if (ret < 0)
  8035ef:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8035f3:	79 07                	jns    8035fc <ipc_delete_mailbox+0x24>
    return E_MB_OPER_FAILED;
  8035f5:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  8035fa:	eb 05                	jmp    803601 <ipc_delete_mailbox+0x29>
  return 0;
  8035fc:	b8 00 00 00 00       	mov    $0x0,%eax
}
  803601:	c9                   	leave  
  803602:	c3                   	ret    

00803603 <ipc_connect>:

int ipc_connect(uint32 ownerID, char *mailboxName, uint8 connectType)
{
  803603:	55                   	push   %ebp
  803604:	89 e5                	mov    %esp,%ebp
  803606:	83 ec 28             	sub    $0x28,%esp
  803609:	8b 45 10             	mov    0x10(%ebp),%eax
  80360c:	88 45 e4             	mov    %al,-0x1c(%ebp)
  int ret;

  /* 1. The owner cannot connect to its own mailbox. */
  if (connectType == MB_OWNER)
  80360f:	80 7d e4 01          	cmpb   $0x1,-0x1c(%ebp)
  803613:	75 22                	jne    803637 <ipc_connect+0x34>
  {
    cprintf_colored(TEXT_ERROR_CLR, "[%d] is already the owner of %s mailbox! can't connect to it\n", myEnv->env_id, mailboxName);
  803615:	a1 20 50 80 00       	mov    0x805020,%eax
  80361a:	8b 40 08             	mov    0x8(%eax),%eax
  80361d:	ff 75 0c             	pushl  0xc(%ebp)
  803620:	50                   	push   %eax
  803621:	68 2c 45 80 00       	push   $0x80452c
  803626:	6a 7c                	push   $0x7c
  803628:	e8 cc d9 ff ff       	call   800ff9 <cprintf_colored>
  80362d:	83 c4 10             	add    $0x10,%esp
    return E_MB_OPER_FAILED;
  803630:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  803635:	eb 5b                	jmp    803692 <ipc_connect+0x8f>
  }

  /* 2. If env list of handles is full, print error and fail. */
  if (LIST_SIZE(&(myEnv->mailboxHandles.mailbox_handles_list)) == MB_MAX_HANDLES)
  803637:	a1 20 50 80 00       	mov    0x805020,%eax
  80363c:	8b 80 60 11 00 00    	mov    0x1160(%eax),%eax
  803642:	83 f8 20             	cmp    $0x20,%eax
  803645:	75 22                	jne    803669 <ipc_connect+0x66>
  {
    cprintf_colored(TEXT_ERROR_CLR, "[%d] run out of mailbox handles! can't connect more\n", myEnv->env_id);
  803647:	a1 20 50 80 00       	mov    0x805020,%eax
  80364c:	8b 40 08             	mov    0x8(%eax),%eax
  80364f:	83 ec 04             	sub    $0x4,%esp
  803652:	50                   	push   %eax
  803653:	68 6c 45 80 00       	push   $0x80456c
  803658:	6a 7c                	push   $0x7c
  80365a:	e8 9a d9 ff ff       	call   800ff9 <cprintf_colored>
  80365f:	83 c4 10             	add    $0x10,%esp
    return E_MB_OPER_FAILED;
  803662:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  803667:	eb 29                	jmp    803692 <ipc_connect+0x8f>
  }

  /* 3. Call sys_ipc_connect(). */
  ret = sys_ipc_connect(ownerID, mailboxName, connectType);
  803669:	0f b6 45 e4          	movzbl -0x1c(%ebp),%eax
  80366d:	83 ec 04             	sub    $0x4,%esp
  803670:	50                   	push   %eax
  803671:	ff 75 0c             	pushl  0xc(%ebp)
  803674:	ff 75 08             	pushl  0x8(%ebp)
  803677:	e8 43 00 00 00       	call   8036bf <sys_ipc_connect>
  80367c:	83 c4 10             	add    $0x10,%esp
  80367f:	89 45 f4             	mov    %eax,-0xc(%ebp)

  /* 4. Negative -> failure; otherwise ret IS the mailbox handle. */
  if (ret < 0)
  803682:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  803686:	79 07                	jns    80368f <ipc_connect+0x8c>
    return E_MB_OPER_FAILED;
  803688:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  80368d:	eb 03                	jmp    803692 <ipc_connect+0x8f>
  return ret;
  80368f:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  803692:	c9                   	leave  
  803693:	c3                   	ret    

00803694 <ipc_disconnect>:

int ipc_disconnect(uint32 mailboxHandle)
{
  803694:	55                   	push   %ebp
  803695:	89 e5                	mov    %esp,%ebp
  803697:	83 ec 18             	sub    $0x18,%esp
  int ret = sys_ipc_disconnect(mailboxHandle);
  80369a:	83 ec 0c             	sub    $0xc,%esp
  80369d:	ff 75 08             	pushl  0x8(%ebp)
  8036a0:	e8 45 00 00 00       	call   8036ea <sys_ipc_disconnect>
  8036a5:	83 c4 10             	add    $0x10,%esp
  8036a8:	89 45 f4             	mov    %eax,-0xc(%ebp)

  if (ret < 0)
  8036ab:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8036af:	79 07                	jns    8036b8 <ipc_disconnect+0x24>
    return E_MB_OPER_FAILED;
  8036b1:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  8036b6:	eb 05                	jmp    8036bd <ipc_disconnect+0x29>
  return 0;
  8036b8:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8036bd:	c9                   	leave  
  8036be:	c3                   	ret    

008036bf <sys_ipc_connect>:

/***********************/
/*User IPC System Calls*/
/***********************/
int sys_ipc_connect(uint32 ownerID, char *mailboxName, uint8 type)
{
  8036bf:	55                   	push   %ebp
  8036c0:	89 e5                	mov    %esp,%ebp
  8036c2:	83 ec 18             	sub    $0x18,%esp
  8036c5:	8b 45 10             	mov    0x10(%ebp),%eax
  8036c8:	88 45 f4             	mov    %al,-0xc(%ebp)
  return syscall(SYS_ipc_connect, ownerID, (uint32)mailboxName, (uint32)type, 0, 0);
  8036cb:	0f b6 55 f4          	movzbl -0xc(%ebp),%edx
  8036cf:	8b 45 0c             	mov    0xc(%ebp),%eax
  8036d2:	83 ec 08             	sub    $0x8,%esp
  8036d5:	6a 00                	push   $0x0
  8036d7:	6a 00                	push   $0x0
  8036d9:	52                   	push   %edx
  8036da:	50                   	push   %eax
  8036db:	ff 75 08             	pushl  0x8(%ebp)
  8036de:	6a 2c                	push   $0x2c
  8036e0:	e8 a5 ef ff ff       	call   80268a <syscall>
  8036e5:	83 c4 20             	add    $0x20,%esp
}
  8036e8:	c9                   	leave  
  8036e9:	c3                   	ret    

008036ea <sys_ipc_disconnect>:
int sys_ipc_disconnect(uint32 mailboxHandle)
{
  8036ea:	55                   	push   %ebp
  8036eb:	89 e5                	mov    %esp,%ebp
  8036ed:	83 ec 08             	sub    $0x8,%esp
  return syscall(SYS_ipc_disconnect, mailboxHandle, 0, 0, 0, 0);
  8036f0:	83 ec 08             	sub    $0x8,%esp
  8036f3:	6a 00                	push   $0x0
  8036f5:	6a 00                	push   $0x0
  8036f7:	6a 00                	push   $0x0
  8036f9:	6a 00                	push   $0x0
  8036fb:	ff 75 08             	pushl  0x8(%ebp)
  8036fe:	6a 2d                	push   $0x2d
  803700:	e8 85 ef ff ff       	call   80268a <syscall>
  803705:	83 c4 20             	add    $0x20,%esp
}
  803708:	c9                   	leave  
  803709:	c3                   	ret    

0080370a <sys_ipc_create_mailbox>:
int sys_ipc_create_mailbox(char *mailboxName)
{
  80370a:	55                   	push   %ebp
  80370b:	89 e5                	mov    %esp,%ebp
  80370d:	83 ec 08             	sub    $0x8,%esp
  return syscall(SYS_ipc_create_mailbox, (uint32)mailboxName, 0, 0, 0, 0);
  803710:	8b 45 08             	mov    0x8(%ebp),%eax
  803713:	83 ec 08             	sub    $0x8,%esp
  803716:	6a 00                	push   $0x0
  803718:	6a 00                	push   $0x0
  80371a:	6a 00                	push   $0x0
  80371c:	6a 00                	push   $0x0
  80371e:	50                   	push   %eax
  80371f:	6a 2e                	push   $0x2e
  803721:	e8 64 ef ff ff       	call   80268a <syscall>
  803726:	83 c4 20             	add    $0x20,%esp
}
  803729:	c9                   	leave  
  80372a:	c3                   	ret    

0080372b <sys_ipc_delete_mailbox>:
int sys_ipc_delete_mailbox(uint32 mailboxHandle)
{
  80372b:	55                   	push   %ebp
  80372c:	89 e5                	mov    %esp,%ebp
  80372e:	83 ec 08             	sub    $0x8,%esp
  return syscall(SYS_ipc_delete_mailbox, mailboxHandle, 0, 0, 0, 0);
  803731:	83 ec 08             	sub    $0x8,%esp
  803734:	6a 00                	push   $0x0
  803736:	6a 00                	push   $0x0
  803738:	6a 00                	push   $0x0
  80373a:	6a 00                	push   $0x0
  80373c:	ff 75 08             	pushl  0x8(%ebp)
  80373f:	6a 2f                	push   $0x2f
  803741:	e8 44 ef ff ff       	call   80268a <syscall>
  803746:	83 c4 20             	add    $0x20,%esp
}
  803749:	c9                   	leave  
  80374a:	c3                   	ret    

0080374b <sys_ipc_send>:
int sys_ipc_send(uint32 destMailboxHandle, struct Message *msg)
{
  80374b:	55                   	push   %ebp
  80374c:	89 e5                	mov    %esp,%ebp
  80374e:	83 ec 08             	sub    $0x8,%esp
  return syscall(SYS_ipc_send, destMailboxHandle, (uint32)msg, 0, 0, 0);
  803751:	8b 45 0c             	mov    0xc(%ebp),%eax
  803754:	83 ec 08             	sub    $0x8,%esp
  803757:	6a 00                	push   $0x0
  803759:	6a 00                	push   $0x0
  80375b:	6a 00                	push   $0x0
  80375d:	50                   	push   %eax
  80375e:	ff 75 08             	pushl  0x8(%ebp)
  803761:	6a 30                	push   $0x30
  803763:	e8 22 ef ff ff       	call   80268a <syscall>
  803768:	83 c4 20             	add    $0x20,%esp
}
  80376b:	c9                   	leave  
  80376c:	c3                   	ret    

0080376d <sys_ipc_receive>:
int sys_ipc_receive(uint32 srcMailboxHandle, struct Message *msg)
{
  80376d:	55                   	push   %ebp
  80376e:	89 e5                	mov    %esp,%ebp
  803770:	83 ec 08             	sub    $0x8,%esp
  return syscall(SYS_ipc_receive, srcMailboxHandle, (uint32)msg, 0, 0, 0);
  803773:	8b 45 0c             	mov    0xc(%ebp),%eax
  803776:	83 ec 08             	sub    $0x8,%esp
  803779:	6a 00                	push   $0x0
  80377b:	6a 00                	push   $0x0
  80377d:	6a 00                	push   $0x0
  80377f:	50                   	push   %eax
  803780:	ff 75 08             	pushl  0x8(%ebp)
  803783:	6a 31                	push   $0x31
  803785:	e8 00 ef ff ff       	call   80268a <syscall>
  80378a:	83 c4 20             	add    $0x20,%esp
}
  80378d:	c9                   	leave  
  80378e:	c3                   	ret    

0080378f <sys_ipc_broadcast>:
int sys_ipc_broadcast(uint32 destMailboxHandle, struct Message *msg)
{
  80378f:	55                   	push   %ebp
  803790:	89 e5                	mov    %esp,%ebp
  803792:	83 ec 08             	sub    $0x8,%esp
  return syscall(SYS_ipc_broadcast, destMailboxHandle, (uint32)msg, 0, 0, 0);
  803795:	8b 45 0c             	mov    0xc(%ebp),%eax
  803798:	83 ec 08             	sub    $0x8,%esp
  80379b:	6a 00                	push   $0x0
  80379d:	6a 00                	push   $0x0
  80379f:	6a 00                	push   $0x0
  8037a1:	50                   	push   %eax
  8037a2:	ff 75 08             	pushl  0x8(%ebp)
  8037a5:	6a 32                	push   $0x32
  8037a7:	e8 de ee ff ff       	call   80268a <syscall>
  8037ac:	83 c4 20             	add    $0x20,%esp
}
  8037af:	c9                   	leave  
  8037b0:	c3                   	ret    
  8037b1:	66 90                	xchg   %ax,%ax
  8037b3:	90                   	nop

008037b4 <__divdi3>:
  8037b4:	55                   	push   %ebp
  8037b5:	57                   	push   %edi
  8037b6:	56                   	push   %esi
  8037b7:	53                   	push   %ebx
  8037b8:	83 ec 1c             	sub    $0x1c,%esp
  8037bb:	8b 44 24 30          	mov    0x30(%esp),%eax
  8037bf:	8b 54 24 34          	mov    0x34(%esp),%edx
  8037c3:	8b 74 24 38          	mov    0x38(%esp),%esi
  8037c7:	8b 7c 24 3c          	mov    0x3c(%esp),%edi
  8037cb:	89 f9                	mov    %edi,%ecx
  8037cd:	85 d2                	test   %edx,%edx
  8037cf:	0f 88 bb 00 00 00    	js     803890 <__divdi3+0xdc>
  8037d5:	31 ed                	xor    %ebp,%ebp
  8037d7:	85 c9                	test   %ecx,%ecx
  8037d9:	0f 88 99 00 00 00    	js     803878 <__divdi3+0xc4>
  8037df:	89 34 24             	mov    %esi,(%esp)
  8037e2:	89 7c 24 04          	mov    %edi,0x4(%esp)
  8037e6:	89 44 24 0c          	mov    %eax,0xc(%esp)
  8037ea:	89 d3                	mov    %edx,%ebx
  8037ec:	8b 34 24             	mov    (%esp),%esi
  8037ef:	8b 7c 24 04          	mov    0x4(%esp),%edi
  8037f3:	89 74 24 08          	mov    %esi,0x8(%esp)
  8037f7:	8b 34 24             	mov    (%esp),%esi
  8037fa:	89 c1                	mov    %eax,%ecx
  8037fc:	85 ff                	test   %edi,%edi
  8037fe:	75 10                	jne    803810 <__divdi3+0x5c>
  803800:	8b 7c 24 08          	mov    0x8(%esp),%edi
  803804:	39 d7                	cmp    %edx,%edi
  803806:	76 4c                	jbe    803854 <__divdi3+0xa0>
  803808:	f7 f7                	div    %edi
  80380a:	89 c1                	mov    %eax,%ecx
  80380c:	31 f6                	xor    %esi,%esi
  80380e:	eb 08                	jmp    803818 <__divdi3+0x64>
  803810:	39 d7                	cmp    %edx,%edi
  803812:	76 1c                	jbe    803830 <__divdi3+0x7c>
  803814:	31 f6                	xor    %esi,%esi
  803816:	31 c9                	xor    %ecx,%ecx
  803818:	89 c8                	mov    %ecx,%eax
  80381a:	89 f2                	mov    %esi,%edx
  80381c:	85 ed                	test   %ebp,%ebp
  80381e:	74 07                	je     803827 <__divdi3+0x73>
  803820:	f7 d8                	neg    %eax
  803822:	83 d2 00             	adc    $0x0,%edx
  803825:	f7 da                	neg    %edx
  803827:	83 c4 1c             	add    $0x1c,%esp
  80382a:	5b                   	pop    %ebx
  80382b:	5e                   	pop    %esi
  80382c:	5f                   	pop    %edi
  80382d:	5d                   	pop    %ebp
  80382e:	c3                   	ret    
  80382f:	90                   	nop
  803830:	0f bd f7             	bsr    %edi,%esi
  803833:	83 f6 1f             	xor    $0x1f,%esi
  803836:	75 6c                	jne    8038a4 <__divdi3+0xf0>
  803838:	39 d7                	cmp    %edx,%edi
  80383a:	72 0e                	jb     80384a <__divdi3+0x96>
  80383c:	8b 7c 24 0c          	mov    0xc(%esp),%edi
  803840:	39 7c 24 08          	cmp    %edi,0x8(%esp)
  803844:	0f 87 ca 00 00 00    	ja     803914 <__divdi3+0x160>
  80384a:	b9 01 00 00 00       	mov    $0x1,%ecx
  80384f:	eb c7                	jmp    803818 <__divdi3+0x64>
  803851:	8d 76 00             	lea    0x0(%esi),%esi
  803854:	85 f6                	test   %esi,%esi
  803856:	75 0b                	jne    803863 <__divdi3+0xaf>
  803858:	b8 01 00 00 00       	mov    $0x1,%eax
  80385d:	31 d2                	xor    %edx,%edx
  80385f:	f7 f6                	div    %esi
  803861:	89 c6                	mov    %eax,%esi
  803863:	31 d2                	xor    %edx,%edx
  803865:	89 d8                	mov    %ebx,%eax
  803867:	f7 f6                	div    %esi
  803869:	89 c7                	mov    %eax,%edi
  80386b:	89 c8                	mov    %ecx,%eax
  80386d:	f7 f6                	div    %esi
  80386f:	89 c1                	mov    %eax,%ecx
  803871:	89 fe                	mov    %edi,%esi
  803873:	eb a3                	jmp    803818 <__divdi3+0x64>
  803875:	8d 76 00             	lea    0x0(%esi),%esi
  803878:	f7 d5                	not    %ebp
  80387a:	f7 de                	neg    %esi
  80387c:	83 d7 00             	adc    $0x0,%edi
  80387f:	f7 df                	neg    %edi
  803881:	89 34 24             	mov    %esi,(%esp)
  803884:	89 7c 24 04          	mov    %edi,0x4(%esp)
  803888:	e9 59 ff ff ff       	jmp    8037e6 <__divdi3+0x32>
  80388d:	8d 76 00             	lea    0x0(%esi),%esi
  803890:	f7 d8                	neg    %eax
  803892:	83 d2 00             	adc    $0x0,%edx
  803895:	f7 da                	neg    %edx
  803897:	bd ff ff ff ff       	mov    $0xffffffff,%ebp
  80389c:	e9 36 ff ff ff       	jmp    8037d7 <__divdi3+0x23>
  8038a1:	8d 76 00             	lea    0x0(%esi),%esi
  8038a4:	b8 20 00 00 00       	mov    $0x20,%eax
  8038a9:	29 f0                	sub    %esi,%eax
  8038ab:	89 f1                	mov    %esi,%ecx
  8038ad:	d3 e7                	shl    %cl,%edi
  8038af:	8b 54 24 08          	mov    0x8(%esp),%edx
  8038b3:	88 c1                	mov    %al,%cl
  8038b5:	d3 ea                	shr    %cl,%edx
  8038b7:	89 d1                	mov    %edx,%ecx
  8038b9:	09 f9                	or     %edi,%ecx
  8038bb:	89 0c 24             	mov    %ecx,(%esp)
  8038be:	8b 54 24 08          	mov    0x8(%esp),%edx
  8038c2:	89 f1                	mov    %esi,%ecx
  8038c4:	d3 e2                	shl    %cl,%edx
  8038c6:	89 54 24 08          	mov    %edx,0x8(%esp)
  8038ca:	89 df                	mov    %ebx,%edi
  8038cc:	88 c1                	mov    %al,%cl
  8038ce:	d3 ef                	shr    %cl,%edi
  8038d0:	89 f1                	mov    %esi,%ecx
  8038d2:	d3 e3                	shl    %cl,%ebx
  8038d4:	8b 54 24 0c          	mov    0xc(%esp),%edx
  8038d8:	88 c1                	mov    %al,%cl
  8038da:	d3 ea                	shr    %cl,%edx
  8038dc:	09 d3                	or     %edx,%ebx
  8038de:	89 d8                	mov    %ebx,%eax
  8038e0:	89 fa                	mov    %edi,%edx
  8038e2:	f7 34 24             	divl   (%esp)
  8038e5:	89 d1                	mov    %edx,%ecx
  8038e7:	89 c3                	mov    %eax,%ebx
  8038e9:	f7 64 24 08          	mull   0x8(%esp)
  8038ed:	39 d1                	cmp    %edx,%ecx
  8038ef:	72 17                	jb     803908 <__divdi3+0x154>
  8038f1:	74 09                	je     8038fc <__divdi3+0x148>
  8038f3:	89 d9                	mov    %ebx,%ecx
  8038f5:	31 f6                	xor    %esi,%esi
  8038f7:	e9 1c ff ff ff       	jmp    803818 <__divdi3+0x64>
  8038fc:	8b 54 24 0c          	mov    0xc(%esp),%edx
  803900:	89 f1                	mov    %esi,%ecx
  803902:	d3 e2                	shl    %cl,%edx
  803904:	39 c2                	cmp    %eax,%edx
  803906:	73 eb                	jae    8038f3 <__divdi3+0x13f>
  803908:	8d 4b ff             	lea    -0x1(%ebx),%ecx
  80390b:	31 f6                	xor    %esi,%esi
  80390d:	e9 06 ff ff ff       	jmp    803818 <__divdi3+0x64>
  803912:	66 90                	xchg   %ax,%ax
  803914:	31 c9                	xor    %ecx,%ecx
  803916:	e9 fd fe ff ff       	jmp    803818 <__divdi3+0x64>
  80391b:	90                   	nop

0080391c <__udivdi3>:
  80391c:	55                   	push   %ebp
  80391d:	57                   	push   %edi
  80391e:	56                   	push   %esi
  80391f:	53                   	push   %ebx
  803920:	83 ec 1c             	sub    $0x1c,%esp
  803923:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  803927:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  80392b:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80392f:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  803933:	89 ca                	mov    %ecx,%edx
  803935:	89 f8                	mov    %edi,%eax
  803937:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  80393b:	85 f6                	test   %esi,%esi
  80393d:	75 2d                	jne    80396c <__udivdi3+0x50>
  80393f:	39 cf                	cmp    %ecx,%edi
  803941:	77 65                	ja     8039a8 <__udivdi3+0x8c>
  803943:	89 fd                	mov    %edi,%ebp
  803945:	85 ff                	test   %edi,%edi
  803947:	75 0b                	jne    803954 <__udivdi3+0x38>
  803949:	b8 01 00 00 00       	mov    $0x1,%eax
  80394e:	31 d2                	xor    %edx,%edx
  803950:	f7 f7                	div    %edi
  803952:	89 c5                	mov    %eax,%ebp
  803954:	31 d2                	xor    %edx,%edx
  803956:	89 c8                	mov    %ecx,%eax
  803958:	f7 f5                	div    %ebp
  80395a:	89 c1                	mov    %eax,%ecx
  80395c:	89 d8                	mov    %ebx,%eax
  80395e:	f7 f5                	div    %ebp
  803960:	89 cf                	mov    %ecx,%edi
  803962:	89 fa                	mov    %edi,%edx
  803964:	83 c4 1c             	add    $0x1c,%esp
  803967:	5b                   	pop    %ebx
  803968:	5e                   	pop    %esi
  803969:	5f                   	pop    %edi
  80396a:	5d                   	pop    %ebp
  80396b:	c3                   	ret    
  80396c:	39 ce                	cmp    %ecx,%esi
  80396e:	77 28                	ja     803998 <__udivdi3+0x7c>
  803970:	0f bd fe             	bsr    %esi,%edi
  803973:	83 f7 1f             	xor    $0x1f,%edi
  803976:	75 40                	jne    8039b8 <__udivdi3+0x9c>
  803978:	39 ce                	cmp    %ecx,%esi
  80397a:	72 0a                	jb     803986 <__udivdi3+0x6a>
  80397c:	3b 44 24 08          	cmp    0x8(%esp),%eax
  803980:	0f 87 9e 00 00 00    	ja     803a24 <__udivdi3+0x108>
  803986:	b8 01 00 00 00       	mov    $0x1,%eax
  80398b:	89 fa                	mov    %edi,%edx
  80398d:	83 c4 1c             	add    $0x1c,%esp
  803990:	5b                   	pop    %ebx
  803991:	5e                   	pop    %esi
  803992:	5f                   	pop    %edi
  803993:	5d                   	pop    %ebp
  803994:	c3                   	ret    
  803995:	8d 76 00             	lea    0x0(%esi),%esi
  803998:	31 ff                	xor    %edi,%edi
  80399a:	31 c0                	xor    %eax,%eax
  80399c:	89 fa                	mov    %edi,%edx
  80399e:	83 c4 1c             	add    $0x1c,%esp
  8039a1:	5b                   	pop    %ebx
  8039a2:	5e                   	pop    %esi
  8039a3:	5f                   	pop    %edi
  8039a4:	5d                   	pop    %ebp
  8039a5:	c3                   	ret    
  8039a6:	66 90                	xchg   %ax,%ax
  8039a8:	89 d8                	mov    %ebx,%eax
  8039aa:	f7 f7                	div    %edi
  8039ac:	31 ff                	xor    %edi,%edi
  8039ae:	89 fa                	mov    %edi,%edx
  8039b0:	83 c4 1c             	add    $0x1c,%esp
  8039b3:	5b                   	pop    %ebx
  8039b4:	5e                   	pop    %esi
  8039b5:	5f                   	pop    %edi
  8039b6:	5d                   	pop    %ebp
  8039b7:	c3                   	ret    
  8039b8:	bd 20 00 00 00       	mov    $0x20,%ebp
  8039bd:	89 eb                	mov    %ebp,%ebx
  8039bf:	29 fb                	sub    %edi,%ebx
  8039c1:	89 f9                	mov    %edi,%ecx
  8039c3:	d3 e6                	shl    %cl,%esi
  8039c5:	89 c5                	mov    %eax,%ebp
  8039c7:	88 d9                	mov    %bl,%cl
  8039c9:	d3 ed                	shr    %cl,%ebp
  8039cb:	89 e9                	mov    %ebp,%ecx
  8039cd:	09 f1                	or     %esi,%ecx
  8039cf:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  8039d3:	89 f9                	mov    %edi,%ecx
  8039d5:	d3 e0                	shl    %cl,%eax
  8039d7:	89 c5                	mov    %eax,%ebp
  8039d9:	89 d6                	mov    %edx,%esi
  8039db:	88 d9                	mov    %bl,%cl
  8039dd:	d3 ee                	shr    %cl,%esi
  8039df:	89 f9                	mov    %edi,%ecx
  8039e1:	d3 e2                	shl    %cl,%edx
  8039e3:	8b 44 24 08          	mov    0x8(%esp),%eax
  8039e7:	88 d9                	mov    %bl,%cl
  8039e9:	d3 e8                	shr    %cl,%eax
  8039eb:	09 c2                	or     %eax,%edx
  8039ed:	89 d0                	mov    %edx,%eax
  8039ef:	89 f2                	mov    %esi,%edx
  8039f1:	f7 74 24 0c          	divl   0xc(%esp)
  8039f5:	89 d6                	mov    %edx,%esi
  8039f7:	89 c3                	mov    %eax,%ebx
  8039f9:	f7 e5                	mul    %ebp
  8039fb:	39 d6                	cmp    %edx,%esi
  8039fd:	72 19                	jb     803a18 <__udivdi3+0xfc>
  8039ff:	74 0b                	je     803a0c <__udivdi3+0xf0>
  803a01:	89 d8                	mov    %ebx,%eax
  803a03:	31 ff                	xor    %edi,%edi
  803a05:	e9 58 ff ff ff       	jmp    803962 <__udivdi3+0x46>
  803a0a:	66 90                	xchg   %ax,%ax
  803a0c:	8b 54 24 08          	mov    0x8(%esp),%edx
  803a10:	89 f9                	mov    %edi,%ecx
  803a12:	d3 e2                	shl    %cl,%edx
  803a14:	39 c2                	cmp    %eax,%edx
  803a16:	73 e9                	jae    803a01 <__udivdi3+0xe5>
  803a18:	8d 43 ff             	lea    -0x1(%ebx),%eax
  803a1b:	31 ff                	xor    %edi,%edi
  803a1d:	e9 40 ff ff ff       	jmp    803962 <__udivdi3+0x46>
  803a22:	66 90                	xchg   %ax,%ax
  803a24:	31 c0                	xor    %eax,%eax
  803a26:	e9 37 ff ff ff       	jmp    803962 <__udivdi3+0x46>
  803a2b:	90                   	nop

00803a2c <__umoddi3>:
  803a2c:	55                   	push   %ebp
  803a2d:	57                   	push   %edi
  803a2e:	56                   	push   %esi
  803a2f:	53                   	push   %ebx
  803a30:	83 ec 1c             	sub    $0x1c,%esp
  803a33:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  803a37:	8b 74 24 34          	mov    0x34(%esp),%esi
  803a3b:	8b 7c 24 38          	mov    0x38(%esp),%edi
  803a3f:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  803a43:	89 44 24 0c          	mov    %eax,0xc(%esp)
  803a47:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  803a4b:	89 f3                	mov    %esi,%ebx
  803a4d:	89 fa                	mov    %edi,%edx
  803a4f:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  803a53:	89 34 24             	mov    %esi,(%esp)
  803a56:	85 c0                	test   %eax,%eax
  803a58:	75 1a                	jne    803a74 <__umoddi3+0x48>
  803a5a:	39 f7                	cmp    %esi,%edi
  803a5c:	0f 86 a2 00 00 00    	jbe    803b04 <__umoddi3+0xd8>
  803a62:	89 c8                	mov    %ecx,%eax
  803a64:	89 f2                	mov    %esi,%edx
  803a66:	f7 f7                	div    %edi
  803a68:	89 d0                	mov    %edx,%eax
  803a6a:	31 d2                	xor    %edx,%edx
  803a6c:	83 c4 1c             	add    $0x1c,%esp
  803a6f:	5b                   	pop    %ebx
  803a70:	5e                   	pop    %esi
  803a71:	5f                   	pop    %edi
  803a72:	5d                   	pop    %ebp
  803a73:	c3                   	ret    
  803a74:	39 f0                	cmp    %esi,%eax
  803a76:	0f 87 ac 00 00 00    	ja     803b28 <__umoddi3+0xfc>
  803a7c:	0f bd e8             	bsr    %eax,%ebp
  803a7f:	83 f5 1f             	xor    $0x1f,%ebp
  803a82:	0f 84 ac 00 00 00    	je     803b34 <__umoddi3+0x108>
  803a88:	bf 20 00 00 00       	mov    $0x20,%edi
  803a8d:	29 ef                	sub    %ebp,%edi
  803a8f:	89 fe                	mov    %edi,%esi
  803a91:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  803a95:	89 e9                	mov    %ebp,%ecx
  803a97:	d3 e0                	shl    %cl,%eax
  803a99:	89 d7                	mov    %edx,%edi
  803a9b:	89 f1                	mov    %esi,%ecx
  803a9d:	d3 ef                	shr    %cl,%edi
  803a9f:	09 c7                	or     %eax,%edi
  803aa1:	89 e9                	mov    %ebp,%ecx
  803aa3:	d3 e2                	shl    %cl,%edx
  803aa5:	89 14 24             	mov    %edx,(%esp)
  803aa8:	89 d8                	mov    %ebx,%eax
  803aaa:	d3 e0                	shl    %cl,%eax
  803aac:	89 c2                	mov    %eax,%edx
  803aae:	8b 44 24 08          	mov    0x8(%esp),%eax
  803ab2:	d3 e0                	shl    %cl,%eax
  803ab4:	89 44 24 04          	mov    %eax,0x4(%esp)
  803ab8:	8b 44 24 08          	mov    0x8(%esp),%eax
  803abc:	89 f1                	mov    %esi,%ecx
  803abe:	d3 e8                	shr    %cl,%eax
  803ac0:	09 d0                	or     %edx,%eax
  803ac2:	d3 eb                	shr    %cl,%ebx
  803ac4:	89 da                	mov    %ebx,%edx
  803ac6:	f7 f7                	div    %edi
  803ac8:	89 d3                	mov    %edx,%ebx
  803aca:	f7 24 24             	mull   (%esp)
  803acd:	89 c6                	mov    %eax,%esi
  803acf:	89 d1                	mov    %edx,%ecx
  803ad1:	39 d3                	cmp    %edx,%ebx
  803ad3:	0f 82 87 00 00 00    	jb     803b60 <__umoddi3+0x134>
  803ad9:	0f 84 91 00 00 00    	je     803b70 <__umoddi3+0x144>
  803adf:	8b 54 24 04          	mov    0x4(%esp),%edx
  803ae3:	29 f2                	sub    %esi,%edx
  803ae5:	19 cb                	sbb    %ecx,%ebx
  803ae7:	89 d8                	mov    %ebx,%eax
  803ae9:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  803aed:	d3 e0                	shl    %cl,%eax
  803aef:	89 e9                	mov    %ebp,%ecx
  803af1:	d3 ea                	shr    %cl,%edx
  803af3:	09 d0                	or     %edx,%eax
  803af5:	89 e9                	mov    %ebp,%ecx
  803af7:	d3 eb                	shr    %cl,%ebx
  803af9:	89 da                	mov    %ebx,%edx
  803afb:	83 c4 1c             	add    $0x1c,%esp
  803afe:	5b                   	pop    %ebx
  803aff:	5e                   	pop    %esi
  803b00:	5f                   	pop    %edi
  803b01:	5d                   	pop    %ebp
  803b02:	c3                   	ret    
  803b03:	90                   	nop
  803b04:	89 fd                	mov    %edi,%ebp
  803b06:	85 ff                	test   %edi,%edi
  803b08:	75 0b                	jne    803b15 <__umoddi3+0xe9>
  803b0a:	b8 01 00 00 00       	mov    $0x1,%eax
  803b0f:	31 d2                	xor    %edx,%edx
  803b11:	f7 f7                	div    %edi
  803b13:	89 c5                	mov    %eax,%ebp
  803b15:	89 f0                	mov    %esi,%eax
  803b17:	31 d2                	xor    %edx,%edx
  803b19:	f7 f5                	div    %ebp
  803b1b:	89 c8                	mov    %ecx,%eax
  803b1d:	f7 f5                	div    %ebp
  803b1f:	89 d0                	mov    %edx,%eax
  803b21:	e9 44 ff ff ff       	jmp    803a6a <__umoddi3+0x3e>
  803b26:	66 90                	xchg   %ax,%ax
  803b28:	89 c8                	mov    %ecx,%eax
  803b2a:	89 f2                	mov    %esi,%edx
  803b2c:	83 c4 1c             	add    $0x1c,%esp
  803b2f:	5b                   	pop    %ebx
  803b30:	5e                   	pop    %esi
  803b31:	5f                   	pop    %edi
  803b32:	5d                   	pop    %ebp
  803b33:	c3                   	ret    
  803b34:	3b 04 24             	cmp    (%esp),%eax
  803b37:	72 06                	jb     803b3f <__umoddi3+0x113>
  803b39:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  803b3d:	77 0f                	ja     803b4e <__umoddi3+0x122>
  803b3f:	89 f2                	mov    %esi,%edx
  803b41:	29 f9                	sub    %edi,%ecx
  803b43:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  803b47:	89 14 24             	mov    %edx,(%esp)
  803b4a:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  803b4e:	8b 44 24 04          	mov    0x4(%esp),%eax
  803b52:	8b 14 24             	mov    (%esp),%edx
  803b55:	83 c4 1c             	add    $0x1c,%esp
  803b58:	5b                   	pop    %ebx
  803b59:	5e                   	pop    %esi
  803b5a:	5f                   	pop    %edi
  803b5b:	5d                   	pop    %ebp
  803b5c:	c3                   	ret    
  803b5d:	8d 76 00             	lea    0x0(%esi),%esi
  803b60:	2b 04 24             	sub    (%esp),%eax
  803b63:	19 fa                	sbb    %edi,%edx
  803b65:	89 d1                	mov    %edx,%ecx
  803b67:	89 c6                	mov    %eax,%esi
  803b69:	e9 71 ff ff ff       	jmp    803adf <__umoddi3+0xb3>
  803b6e:	66 90                	xchg   %ax,%ax
  803b70:	39 44 24 04          	cmp    %eax,0x4(%esp)
  803b74:	72 ea                	jb     803b60 <__umoddi3+0x134>
  803b76:	89 d9                	mov    %ebx,%ecx
  803b78:	e9 62 ff ff ff       	jmp    803adf <__umoddi3+0xb3>
