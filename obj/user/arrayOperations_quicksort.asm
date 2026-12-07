
obj/user/arrayOperations_quicksort:     file format elf32-i386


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
  800031:	e8 54 06 00 00       	call   80068a <libmain>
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
  800163:	68 80 3a 80 00       	push   $0x803a80
  800168:	e8 68 0a 00 00       	call   800bd5 <cprintf>
  80016d:	83 c4 10             	add    $0x10,%esp
		cprintf("%d, ",Elements[i]);
  800170:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800173:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80017a:	8b 45 08             	mov    0x8(%ebp),%eax
  80017d:	01 d0                	add    %edx,%eax
  80017f:	8b 00                	mov    (%eax),%eax
  800181:	83 ec 08             	sub    $0x8,%esp
  800184:	50                   	push   %eax
  800185:	68 82 3a 80 00       	push   $0x803a82
  80018a:	e8 46 0a 00 00       	call   800bd5 <cprintf>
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
  8001b3:	68 87 3a 80 00       	push   $0x803a87
  8001b8:	e8 18 0a 00 00       	call   800bd5 <cprintf>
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

void QuickSort(int *Elements, int NumOfElements);
void QSort(int *Elements,int NumOfElements, int startIndex, int finalIndex);

void _main(void)
{
  80021a:	55                   	push   %ebp
  80021b:	89 e5                	mov    %esp,%ebp
  80021d:	81 ec 78 01 00 00    	sub    $0x178,%esp
	int32 envID = sys_getenvid();
  800223:	e8 ea 23 00 00       	call   802612 <sys_getenvid>
  800228:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int32 parentenvID = sys_getparentenvid();
  80022b:	e8 14 24 00 00       	call   802644 <sys_getparentenvid>
  800230:	89 45 ec             	mov    %eax,-0x14(%ebp)
	char parentid[20] ;
	ltostr(parentenvID, parentid);
  800233:	83 ec 08             	sub    $0x8,%esp
  800236:	8d 45 bc             	lea    -0x44(%ebp),%eax
  800239:	50                   	push   %eax
  80023a:	ff 75 ec             	pushl  -0x14(%ebp)
  80023d:	e8 c1 15 00 00       	call   801803 <ltostr>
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
  800252:	68 8b 3a 80 00       	push   $0x803a8b
  800257:	50                   	push   %eax
  800258:	e8 0b 34 00 00       	call   803668 <ipc_connect>
  80025d:	83 c4 10             	add    $0x10,%esp
  800260:	89 45 e8             	mov    %eax,-0x18(%ebp)
	assert(readyHandle >= 0);
  800263:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  800267:	79 16                	jns    80027f <_main+0x65>
  800269:	68 91 3a 80 00       	push   $0x803a91
  80026e:	68 a2 3a 80 00       	push   $0x803aa2
  800273:	6a 17                	push   $0x17
  800275:	68 b8 3a 80 00       	push   $0x803ab8
  80027a:	e8 88 06 00 00       	call   800907 <_panic>
	//Acknowledge connection
	struct Message nullMsg ; nullMsg.type = MSG_NULL;
  80027f:	c6 85 31 ff ff ff 02 	movb   $0x2,-0xcf(%ebp)
	nullMsg.senderID = myEnv->env_id; nullMsg.receiverID = myEnv->env_parent_id;
  800286:	a1 20 50 80 00       	mov    0x805020,%eax
  80028b:	8b 40 08             	mov    0x8(%eax),%eax
  80028e:	89 85 29 ff ff ff    	mov    %eax,-0xd7(%ebp)
  800294:	a1 20 50 80 00       	mov    0x805020,%eax
  800299:	8b 40 0c             	mov    0xc(%eax),%eax
  80029c:	89 85 2d ff ff ff    	mov    %eax,-0xd3(%ebp)
	ipc_send(0, &nullMsg);
  8002a2:	83 ec 08             	sub    $0x8,%esp
  8002a5:	8d 85 29 ff ff ff    	lea    -0xd7(%ebp),%eax
  8002ab:	50                   	push   %eax
  8002ac:	6a 00                	push   $0x0
  8002ae:	e8 d1 31 00 00       	call   803484 <ipc_send>
  8002b3:	83 c4 10             	add    $0x10,%esp
	sys_utilities(waitCmd1, 0);
#elif CONC_PRIMITIVE == USE_USER_SEMAPHORE
	wait_semaphore(ready);
#elif CONC_PRIMITIVE == USE_MAILBOX
	struct Message msg;
	msg.receiverID = UINT_MAX;
  8002b6:	c7 85 9a fe ff ff ff 	movl   $0xffffffff,-0x166(%ebp)
  8002bd:	ff ff ff 
	ret = ipc_receive(0, &msg);
  8002c0:	83 ec 08             	sub    $0x8,%esp
  8002c3:	8d 85 96 fe ff ff    	lea    -0x16a(%ebp),%eax
  8002c9:	50                   	push   %eax
  8002ca:	6a 00                	push   $0x0
  8002cc:	e8 18 32 00 00       	call   8034e9 <ipc_receive>
  8002d1:	83 c4 10             	add    $0x10,%esp
  8002d4:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	assert(ret == 0);
  8002d7:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8002db:	74 16                	je     8002f3 <_main+0xd9>
  8002dd:	68 d9 3a 80 00       	push   $0x803ad9
  8002e2:	68 a2 3a 80 00       	push   $0x803aa2
  8002e7:	6a 28                	push   $0x28
  8002e9:	68 b8 3a 80 00       	push   $0x803ab8
  8002ee:	e8 14 06 00 00       	call   800907 <_panic>
#endif

	/*[3] GET SHARED VARs*/
	//Get the cons_mutex ownerID
	int* consMutexOwnerID = sget(parentenvID, "cons_mutex ownerID") ;
  8002f3:	83 ec 08             	sub    $0x8,%esp
  8002f6:	68 e2 3a 80 00       	push   $0x803ae2
  8002fb:	ff 75 ec             	pushl  -0x14(%ebp)
  8002fe:	e8 ef 1e 00 00       	call   8021f2 <sget>
  800303:	83 c4 10             	add    $0x10,%esp
  800306:	89 45 e0             	mov    %eax,-0x20(%ebp)
	assert(*consMutexOwnerID == myEnv->env_parent_id);
  800309:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80030c:	8b 10                	mov    (%eax),%edx
  80030e:	a1 20 50 80 00       	mov    0x805020,%eax
  800313:	8b 40 0c             	mov    0xc(%eax),%eax
  800316:	39 c2                	cmp    %eax,%edx
  800318:	74 16                	je     800330 <_main+0x116>
  80031a:	68 f8 3a 80 00       	push   $0x803af8
  80031f:	68 a2 3a 80 00       	push   $0x803aa2
  800324:	6a 2e                	push   $0x2e
  800326:	68 b8 3a 80 00       	push   $0x803ab8
  80032b:	e8 d7 05 00 00       	call   800907 <_panic>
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
  80033d:	68 22 3b 80 00       	push   $0x803b22
  800342:	50                   	push   %eax
  800343:	e8 20 33 00 00       	call   803668 <ipc_connect>
  800348:	83 c4 10             	add    $0x10,%esp
  80034b:	89 45 dc             	mov    %eax,-0x24(%ebp)
	assert(consMutexHandle >= 0);
  80034e:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800352:	79 16                	jns    80036a <_main+0x150>
  800354:	68 2d 3b 80 00       	push   $0x803b2d
  800359:	68 a2 3a 80 00       	push   $0x803aa2
  80035e:	6a 35                	push   $0x35
  800360:	68 b8 3a 80 00       	push   $0x803ab8
  800365:	e8 9d 05 00 00       	call   800907 <_panic>
#endif

	//Get the shared array & its size
	int *numOfElements = NULL;
  80036a:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
	int *sharedArray = NULL;
  800371:	c7 45 d4 00 00 00 00 	movl   $0x0,-0x2c(%ebp)
	sharedArray = sget(parentenvID,"arr") ;
  800378:	83 ec 08             	sub    $0x8,%esp
  80037b:	68 42 3b 80 00       	push   $0x803b42
  800380:	ff 75 ec             	pushl  -0x14(%ebp)
  800383:	e8 6a 1e 00 00       	call   8021f2 <sget>
  800388:	83 c4 10             	add    $0x10,%esp
  80038b:	89 45 d4             	mov    %eax,-0x2c(%ebp)
	numOfElements = sget(parentenvID,"arrSize") ;
  80038e:	83 ec 08             	sub    $0x8,%esp
  800391:	68 46 3b 80 00       	push   $0x803b46
  800396:	ff 75 ec             	pushl  -0x14(%ebp)
  800399:	e8 54 1e 00 00       	call   8021f2 <sget>
  80039e:	83 c4 10             	add    $0x10,%esp
  8003a1:	89 45 d8             	mov    %eax,-0x28(%ebp)

	/*[4] DO THE JOB*/
	//take a copy from the original array
	int *sortedArray;
	sortedArray = smalloc("quicksortedArr", sizeof(int) * *numOfElements, 0) ;
  8003a4:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8003a7:	8b 00                	mov    (%eax),%eax
  8003a9:	c1 e0 02             	shl    $0x2,%eax
  8003ac:	83 ec 04             	sub    $0x4,%esp
  8003af:	6a 00                	push   $0x0
  8003b1:	50                   	push   %eax
  8003b2:	68 4e 3b 80 00       	push   $0x803b4e
  8003b7:	e8 80 1d 00 00       	call   80213c <smalloc>
  8003bc:	83 c4 10             	add    $0x10,%esp
  8003bf:	89 45 d0             	mov    %eax,-0x30(%ebp)
	int i ;
	for (i = 0 ; i < *numOfElements ; i++)
  8003c2:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8003c9:	eb 25                	jmp    8003f0 <_main+0x1d6>
	{
		sortedArray[i] = sharedArray[i];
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
	/*[4] DO THE JOB*/
	//take a copy from the original array
	int *sortedArray;
	sortedArray = smalloc("quicksortedArr", sizeof(int) * *numOfElements, 0) ;
	int i ;
	for (i = 0 ; i < *numOfElements ; i++)
  8003ed:	ff 45 f4             	incl   -0xc(%ebp)
  8003f0:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8003f3:	8b 00                	mov    (%eax),%eax
  8003f5:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8003f8:	7f d1                	jg     8003cb <_main+0x1b1>
	{
		sortedArray[i] = sharedArray[i];
	}
	QuickSort(sortedArray, *numOfElements);
  8003fa:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8003fd:	8b 00                	mov    (%eax),%eax
  8003ff:	83 ec 08             	sub    $0x8,%esp
  800402:	50                   	push   %eax
  800403:	ff 75 d0             	pushl  -0x30(%ebp)
  800406:	e8 38 01 00 00       	call   800543 <QuickSort>
  80040b:	83 c4 10             	add    $0x10,%esp
	char waitCmd2[64] = "__KSem@2@Wait";
	sys_utilities(waitCmd2, 0);
#elif CONC_PRIMITIVE == USE_USER_SEMAPHORE
	wait_semaphore(cons_mutex);
#elif CONC_PRIMITIVE == USE_MAILBOX
	msg.receiverID = myEnv->env_id;
  80040e:	a1 20 50 80 00       	mov    0x805020,%eax
  800413:	8b 40 08             	mov    0x8(%eax),%eax
  800416:	89 85 9a fe ff ff    	mov    %eax,-0x166(%ebp)
	ret = ipc_receive(consMutexHandle, &msg);
  80041c:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80041f:	83 ec 08             	sub    $0x8,%esp
  800422:	8d 95 96 fe ff ff    	lea    -0x16a(%ebp),%edx
  800428:	52                   	push   %edx
  800429:	50                   	push   %eax
  80042a:	e8 ba 30 00 00       	call   8034e9 <ipc_receive>
  80042f:	83 c4 10             	add    $0x10,%esp
  800432:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	assert(ret == 0);
  800435:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800439:	74 16                	je     800451 <_main+0x237>
  80043b:	68 d9 3a 80 00       	push   $0x803ad9
  800440:	68 a2 3a 80 00       	push   $0x803aa2
  800445:	6a 51                	push   $0x51
  800447:	68 b8 3a 80 00       	push   $0x803ab8
  80044c:	e8 b6 04 00 00       	call   800907 <_panic>
#endif
	{
		cprintf("Quick sort is Finished!!!!\n") ;
  800451:	83 ec 0c             	sub    $0xc,%esp
  800454:	68 5d 3b 80 00       	push   $0x803b5d
  800459:	e8 77 07 00 00       	call   800bd5 <cprintf>
  80045e:	83 c4 10             	add    $0x10,%esp
		cprintf("will notify the master now...\n");
  800461:	83 ec 0c             	sub    $0xc,%esp
  800464:	68 7c 3b 80 00       	push   $0x803b7c
  800469:	e8 67 07 00 00       	call   800bd5 <cprintf>
  80046e:	83 c4 10             	add    $0x10,%esp
		cprintf("Quick sort says GOOD BYE :)\n") ;
  800471:	83 ec 0c             	sub    $0xc,%esp
  800474:	68 9b 3b 80 00       	push   $0x803b9b
  800479:	e8 57 07 00 00       	call   800bd5 <cprintf>
  80047e:	83 c4 10             	add    $0x10,%esp
	char signalCmd1[64] = "__KSem@2@Signal";
	sys_utilities(signalCmd1, 0);
#elif CONC_PRIMITIVE == USE_USER_SEMAPHORE
	signal_semaphore(cons_mutex);
#elif CONC_PRIMITIVE == USE_MAILBOX
	ipc_disconnect(consMutexHandle);
  800481:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800484:	83 ec 0c             	sub    $0xc,%esp
  800487:	50                   	push   %eax
  800488:	e8 6c 32 00 00       	call   8036f9 <ipc_disconnect>
  80048d:	83 c4 10             	add    $0x10,%esp
	consMutexHandle = ipc_connect(myEnv->env_parent_id, "cons_mutex", MB_SENDER);
  800490:	a1 20 50 80 00       	mov    0x805020,%eax
  800495:	8b 40 0c             	mov    0xc(%eax),%eax
  800498:	83 ec 04             	sub    $0x4,%esp
  80049b:	6a 02                	push   $0x2
  80049d:	68 22 3b 80 00       	push   $0x803b22
  8004a2:	50                   	push   %eax
  8004a3:	e8 c0 31 00 00       	call   803668 <ipc_connect>
  8004a8:	83 c4 10             	add    $0x10,%esp
  8004ab:	89 45 dc             	mov    %eax,-0x24(%ebp)
	msg.senderID = myEnv->env_id;
  8004ae:	a1 20 50 80 00       	mov    0x805020,%eax
  8004b3:	8b 40 08             	mov    0x8(%eax),%eax
  8004b6:	89 85 96 fe ff ff    	mov    %eax,-0x16a(%ebp)
	ret = ipc_send(consMutexHandle, &msg);
  8004bc:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8004bf:	83 ec 08             	sub    $0x8,%esp
  8004c2:	8d 95 96 fe ff ff    	lea    -0x16a(%ebp),%edx
  8004c8:	52                   	push   %edx
  8004c9:	50                   	push   %eax
  8004ca:	e8 b5 2f 00 00       	call   803484 <ipc_send>
  8004cf:	83 c4 10             	add    $0x10,%esp
  8004d2:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	assert(ret == 0);
  8004d5:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8004d9:	74 16                	je     8004f1 <_main+0x2d7>
  8004db:	68 d9 3a 80 00       	push   $0x803ad9
  8004e0:	68 a2 3a 80 00       	push   $0x803aa2
  8004e5:	6a 62                	push   $0x62
  8004e7:	68 b8 3a 80 00       	push   $0x803ab8
  8004ec:	e8 16 04 00 00       	call   800907 <_panic>
	char _signalCmd2[64] = "__KSem@1@Signal@"; char signalCmd2[100] ; strcconcat(_signalCmd2, parentid, signalCmd2);
	sys_utilities(signalCmd2, 0);
#elif CONC_PRIMITIVE == USE_USER_SEMAPHORE
	signal_semaphore(finished);
#elif CONC_PRIMITIVE == USE_MAILBOX
	nullMsg.senderID = myEnv->env_id; nullMsg.receiverID = myEnv->env_parent_id;
  8004f1:	a1 20 50 80 00       	mov    0x805020,%eax
  8004f6:	8b 40 08             	mov    0x8(%eax),%eax
  8004f9:	89 85 29 ff ff ff    	mov    %eax,-0xd7(%ebp)
  8004ff:	a1 20 50 80 00       	mov    0x805020,%eax
  800504:	8b 40 0c             	mov    0xc(%eax),%eax
  800507:	89 85 2d ff ff ff    	mov    %eax,-0xd3(%ebp)
	ret = ipc_send(0, &nullMsg);
  80050d:	83 ec 08             	sub    $0x8,%esp
  800510:	8d 85 29 ff ff ff    	lea    -0xd7(%ebp),%eax
  800516:	50                   	push   %eax
  800517:	6a 00                	push   $0x0
  800519:	e8 66 2f 00 00       	call   803484 <ipc_send>
  80051e:	83 c4 10             	add    $0x10,%esp
  800521:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	assert(ret == 0);
  800524:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800528:	74 16                	je     800540 <_main+0x326>
  80052a:	68 d9 3a 80 00       	push   $0x803ad9
  80052f:	68 a2 3a 80 00       	push   $0x803aa2
  800534:	6a 6e                	push   $0x6e
  800536:	68 b8 3a 80 00       	push   $0x803ab8
  80053b:	e8 c7 03 00 00       	call   800907 <_panic>
#endif
}
  800540:	90                   	nop
  800541:	c9                   	leave  
  800542:	c3                   	ret    

00800543 <QuickSort>:

///Quick sort
void QuickSort(int *Elements, int NumOfElements)
{
  800543:	55                   	push   %ebp
  800544:	89 e5                	mov    %esp,%ebp
  800546:	83 ec 08             	sub    $0x8,%esp
	QSort(Elements, NumOfElements, 0, NumOfElements-1) ;
  800549:	8b 45 0c             	mov    0xc(%ebp),%eax
  80054c:	48                   	dec    %eax
  80054d:	50                   	push   %eax
  80054e:	6a 00                	push   $0x0
  800550:	ff 75 0c             	pushl  0xc(%ebp)
  800553:	ff 75 08             	pushl  0x8(%ebp)
  800556:	e8 06 00 00 00       	call   800561 <QSort>
  80055b:	83 c4 10             	add    $0x10,%esp
}
  80055e:	90                   	nop
  80055f:	c9                   	leave  
  800560:	c3                   	ret    

00800561 <QSort>:


void QSort(int *Elements,int NumOfElements, int startIndex, int finalIndex)
{
  800561:	55                   	push   %ebp
  800562:	89 e5                	mov    %esp,%ebp
  800564:	83 ec 28             	sub    $0x28,%esp
	if (startIndex >= finalIndex) return;
  800567:	8b 45 10             	mov    0x10(%ebp),%eax
  80056a:	3b 45 14             	cmp    0x14(%ebp),%eax
  80056d:	0f 8d 14 01 00 00    	jge    800687 <QSort+0x126>
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  800573:	0f 31                	rdtsc  
  800575:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800578:	89 55 e0             	mov    %edx,-0x20(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  80057b:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80057e:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800581:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800584:	89 55 e8             	mov    %edx,-0x18(%ebp)
	int pvtIndex = RAND(startIndex, finalIndex) ;
  800587:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80058a:	8b 55 14             	mov    0x14(%ebp),%edx
  80058d:	2b 55 10             	sub    0x10(%ebp),%edx
  800590:	89 d1                	mov    %edx,%ecx
  800592:	ba 00 00 00 00       	mov    $0x0,%edx
  800597:	f7 f1                	div    %ecx
  800599:	8b 45 10             	mov    0x10(%ebp),%eax
  80059c:	01 d0                	add    %edx,%eax
  80059e:	89 45 ec             	mov    %eax,-0x14(%ebp)
	Swap(Elements, startIndex, pvtIndex);
  8005a1:	ff 75 ec             	pushl  -0x14(%ebp)
  8005a4:	ff 75 10             	pushl  0x10(%ebp)
  8005a7:	ff 75 08             	pushl  0x8(%ebp)
  8005aa:	e8 89 fa ff ff       	call   800038 <Swap>
  8005af:	83 c4 0c             	add    $0xc,%esp

	int i = startIndex+1, j = finalIndex;
  8005b2:	8b 45 10             	mov    0x10(%ebp),%eax
  8005b5:	40                   	inc    %eax
  8005b6:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8005b9:	8b 45 14             	mov    0x14(%ebp),%eax
  8005bc:	89 45 f0             	mov    %eax,-0x10(%ebp)

	while (i <= j)
  8005bf:	eb 7d                	jmp    80063e <QSort+0xdd>
	{
		while (i <= finalIndex && Elements[startIndex] >= Elements[i]) i++;
  8005c1:	ff 45 f4             	incl   -0xc(%ebp)
  8005c4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8005c7:	3b 45 14             	cmp    0x14(%ebp),%eax
  8005ca:	7f 2b                	jg     8005f7 <QSort+0x96>
  8005cc:	8b 45 10             	mov    0x10(%ebp),%eax
  8005cf:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8005d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8005d9:	01 d0                	add    %edx,%eax
  8005db:	8b 10                	mov    (%eax),%edx
  8005dd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8005e0:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8005e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8005ea:	01 c8                	add    %ecx,%eax
  8005ec:	8b 00                	mov    (%eax),%eax
  8005ee:	39 c2                	cmp    %eax,%edx
  8005f0:	7d cf                	jge    8005c1 <QSort+0x60>
		while (j > startIndex && Elements[startIndex] <= Elements[j]) j--;
  8005f2:	eb 03                	jmp    8005f7 <QSort+0x96>
  8005f4:	ff 4d f0             	decl   -0x10(%ebp)
  8005f7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8005fa:	3b 45 10             	cmp    0x10(%ebp),%eax
  8005fd:	7e 26                	jle    800625 <QSort+0xc4>
  8005ff:	8b 45 10             	mov    0x10(%ebp),%eax
  800602:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800609:	8b 45 08             	mov    0x8(%ebp),%eax
  80060c:	01 d0                	add    %edx,%eax
  80060e:	8b 10                	mov    (%eax),%edx
  800610:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800613:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80061a:	8b 45 08             	mov    0x8(%ebp),%eax
  80061d:	01 c8                	add    %ecx,%eax
  80061f:	8b 00                	mov    (%eax),%eax
  800621:	39 c2                	cmp    %eax,%edx
  800623:	7e cf                	jle    8005f4 <QSort+0x93>

		if (i <= j)
  800625:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800628:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80062b:	7f 11                	jg     80063e <QSort+0xdd>
		{
			Swap(Elements, i, j);
  80062d:	ff 75 f0             	pushl  -0x10(%ebp)
  800630:	ff 75 f4             	pushl  -0xc(%ebp)
  800633:	ff 75 08             	pushl  0x8(%ebp)
  800636:	e8 fd f9 ff ff       	call   800038 <Swap>
  80063b:	83 c4 0c             	add    $0xc,%esp
	int pvtIndex = RAND(startIndex, finalIndex) ;
	Swap(Elements, startIndex, pvtIndex);

	int i = startIndex+1, j = finalIndex;

	while (i <= j)
  80063e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800641:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800644:	0f 8e 7a ff ff ff    	jle    8005c4 <QSort+0x63>
		{
			Swap(Elements, i, j);
		}
	}

	Swap( Elements, startIndex, j);
  80064a:	ff 75 f0             	pushl  -0x10(%ebp)
  80064d:	ff 75 10             	pushl  0x10(%ebp)
  800650:	ff 75 08             	pushl  0x8(%ebp)
  800653:	e8 e0 f9 ff ff       	call   800038 <Swap>
  800658:	83 c4 0c             	add    $0xc,%esp

	QSort(Elements, NumOfElements, startIndex, j - 1);
  80065b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80065e:	48                   	dec    %eax
  80065f:	50                   	push   %eax
  800660:	ff 75 10             	pushl  0x10(%ebp)
  800663:	ff 75 0c             	pushl  0xc(%ebp)
  800666:	ff 75 08             	pushl  0x8(%ebp)
  800669:	e8 f3 fe ff ff       	call   800561 <QSort>
  80066e:	83 c4 10             	add    $0x10,%esp
	QSort(Elements, NumOfElements, i, finalIndex);
  800671:	ff 75 14             	pushl  0x14(%ebp)
  800674:	ff 75 f4             	pushl  -0xc(%ebp)
  800677:	ff 75 0c             	pushl  0xc(%ebp)
  80067a:	ff 75 08             	pushl  0x8(%ebp)
  80067d:	e8 df fe ff ff       	call   800561 <QSort>
  800682:	83 c4 10             	add    $0x10,%esp
  800685:	eb 01                	jmp    800688 <QSort+0x127>
}


void QSort(int *Elements,int NumOfElements, int startIndex, int finalIndex)
{
	if (startIndex >= finalIndex) return;
  800687:	90                   	nop
	QSort(Elements, NumOfElements, startIndex, j - 1);
	QSort(Elements, NumOfElements, i, finalIndex);

	//cprintf("qs,after sorting: start = %d, end = %d\n", startIndex, finalIndex);

}
  800688:	c9                   	leave  
  800689:	c3                   	ret    

0080068a <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  80068a:	55                   	push   %ebp
  80068b:	89 e5                	mov    %esp,%ebp
  80068d:	57                   	push   %edi
  80068e:	56                   	push   %esi
  80068f:	53                   	push   %ebx
  800690:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  800696:	e8 90 1f 00 00       	call   80262b <sys_getenvindex>
  80069b:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  80069e:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8006a1:	89 d0                	mov    %edx,%eax
  8006a3:	c1 e0 03             	shl    $0x3,%eax
  8006a6:	01 d0                	add    %edx,%eax
  8006a8:	c1 e0 07             	shl    $0x7,%eax
  8006ab:	01 d0                	add    %edx,%eax
  8006ad:	c1 e0 02             	shl    $0x2,%eax
  8006b0:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  8006b5:	a3 20 50 80 00       	mov    %eax,0x805020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  8006ba:	a1 20 50 80 00       	mov    0x805020,%eax
  8006bf:	8a 40 18             	mov    0x18(%eax),%al
  8006c2:	84 c0                	test   %al,%al
  8006c4:	74 0d                	je     8006d3 <libmain+0x49>
		binaryname = myEnv->prog_name;
  8006c6:	a1 20 50 80 00       	mov    0x805020,%eax
  8006cb:	83 c0 18             	add    $0x18,%eax
  8006ce:	a3 04 50 80 00       	mov    %eax,0x805004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  8006d3:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8006d7:	7e 0a                	jle    8006e3 <libmain+0x59>
		binaryname = argv[0];
  8006d9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8006dc:	8b 00                	mov    (%eax),%eax
  8006de:	a3 04 50 80 00       	mov    %eax,0x805004

	// call user main routine
	_main(argc, argv);
  8006e3:	83 ec 08             	sub    $0x8,%esp
  8006e6:	ff 75 0c             	pushl  0xc(%ebp)
  8006e9:	ff 75 08             	pushl  0x8(%ebp)
  8006ec:	e8 29 fb ff ff       	call   80021a <_main>
  8006f1:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  8006f4:	a1 00 50 80 00       	mov    0x805000,%eax
  8006f9:	85 c0                	test   %eax,%eax
  8006fb:	0f 84 d4 01 00 00    	je     8008d5 <libmain+0x24b>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800701:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800707:	bb 33 3d 80 00       	mov    $0x803d33,%ebx
  80070c:	ba 0e 00 00 00       	mov    $0xe,%edx
  800711:	89 c7                	mov    %eax,%edi
  800713:	89 de                	mov    %ebx,%esi
  800715:	89 d1                	mov    %edx,%ecx
  800717:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800719:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  80071f:	b9 56 00 00 00       	mov    $0x56,%ecx
  800724:	b0 00                	mov    $0x0,%al
  800726:	89 d7                	mov    %edx,%edi
  800728:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  80072a:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  800731:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800734:	83 ec 08             	sub    $0x8,%esp
  800737:	50                   	push   %eax
  800738:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80073e:	50                   	push   %eax
  80073f:	e8 e7 20 00 00       	call   80282b <sys_utilities>
  800744:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800747:	e8 67 1c 00 00       	call   8023b3 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80074c:	83 ec 0c             	sub    $0xc,%esp
  80074f:	68 d0 3b 80 00       	push   $0x803bd0
  800754:	e8 7c 04 00 00       	call   800bd5 <cprintf>
  800759:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80075c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80075f:	85 c0                	test   %eax,%eax
  800761:	74 58                	je     8007bb <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800763:	e8 e1 20 00 00       	call   802849 <sys_get_optimal_num_faults>
  800768:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80076b:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800771:	bb 97 3d 80 00       	mov    $0x803d97,%ebx
  800776:	ba 11 00 00 00       	mov    $0x11,%edx
  80077b:	89 c7                	mov    %eax,%edi
  80077d:	89 de                	mov    %ebx,%esi
  80077f:	89 d1                	mov    %edx,%ecx
  800781:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800783:	8d 55 85             	lea    -0x7b(%ebp),%edx
  800786:	b9 53 00 00 00       	mov    $0x53,%ecx
  80078b:	b0 00                	mov    $0x0,%al
  80078d:	89 d7                	mov    %edx,%edi
  80078f:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  800791:	83 ec 08             	sub    $0x8,%esp
  800794:	ff 75 dc             	pushl  -0x24(%ebp)
  800797:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80079d:	50                   	push   %eax
  80079e:	e8 88 20 00 00       	call   80282b <sys_utilities>
  8007a3:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8007a6:	83 ec 08             	sub    $0x8,%esp
  8007a9:	ff 75 dc             	pushl  -0x24(%ebp)
  8007ac:	68 f8 3b 80 00       	push   $0x803bf8
  8007b1:	e8 1f 04 00 00       	call   800bd5 <cprintf>
  8007b6:	83 c4 10             	add    $0x10,%esp
  8007b9:	eb 59                	jmp    800814 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8007bb:	a1 20 50 80 00       	mov    0x805020,%eax
  8007c0:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  8007c6:	a1 20 50 80 00       	mov    0x805020,%eax
  8007cb:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8007d1:	83 ec 04             	sub    $0x4,%esp
  8007d4:	52                   	push   %edx
  8007d5:	50                   	push   %eax
  8007d6:	68 1c 3c 80 00       	push   $0x803c1c
  8007db:	e8 f5 03 00 00       	call   800bd5 <cprintf>
  8007e0:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8007e3:	a1 20 50 80 00       	mov    0x805020,%eax
  8007e8:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  8007ee:	a1 20 50 80 00       	mov    0x805020,%eax
  8007f3:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  8007f9:	a1 20 50 80 00       	mov    0x805020,%eax
  8007fe:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  800804:	51                   	push   %ecx
  800805:	52                   	push   %edx
  800806:	50                   	push   %eax
  800807:	68 48 3c 80 00       	push   $0x803c48
  80080c:	e8 c4 03 00 00       	call   800bd5 <cprintf>
  800811:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800814:	a1 20 50 80 00       	mov    0x805020,%eax
  800819:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  80081f:	83 ec 08             	sub    $0x8,%esp
  800822:	50                   	push   %eax
  800823:	68 a5 3c 80 00       	push   $0x803ca5
  800828:	e8 a8 03 00 00       	call   800bd5 <cprintf>
  80082d:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800830:	83 ec 0c             	sub    $0xc,%esp
  800833:	68 be 3c 80 00       	push   $0x803cbe
  800838:	e8 98 03 00 00       	call   800bd5 <cprintf>
  80083d:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800840:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800847:	eb 29                	jmp    800872 <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800849:	a1 20 50 80 00       	mov    0x805020,%eax
  80084e:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800851:	81 c2 74 04 00 00    	add    $0x474,%edx
  800857:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  80085b:	83 ec 04             	sub    $0x4,%esp
  80085e:	50                   	push   %eax
  80085f:	ff 75 e4             	pushl  -0x1c(%ebp)
  800862:	68 da 3c 80 00       	push   $0x803cda
  800867:	e8 69 03 00 00       	call   800bd5 <cprintf>
  80086c:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  80086f:	ff 45 e4             	incl   -0x1c(%ebp)
  800872:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800876:	7e d1                	jle    800849 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800878:	83 ec 0c             	sub    $0xc,%esp
  80087b:	68 e9 3c 80 00       	push   $0x803ce9
  800880:	e8 50 03 00 00       	call   800bd5 <cprintf>
  800885:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800888:	a1 20 50 80 00       	mov    0x805020,%eax
  80088d:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  800893:	83 ec 08             	sub    $0x8,%esp
  800896:	50                   	push   %eax
  800897:	68 f0 3c 80 00       	push   $0x803cf0
  80089c:	e8 34 03 00 00       	call   800bd5 <cprintf>
  8008a1:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  8008a4:	a1 20 50 80 00       	mov    0x805020,%eax
  8008a9:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  8008af:	83 ec 08             	sub    $0x8,%esp
  8008b2:	50                   	push   %eax
  8008b3:	68 10 3d 80 00       	push   $0x803d10
  8008b8:	e8 18 03 00 00       	call   800bd5 <cprintf>
  8008bd:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8008c0:	83 ec 0c             	sub    $0xc,%esp
  8008c3:	68 d0 3b 80 00       	push   $0x803bd0
  8008c8:	e8 08 03 00 00       	call   800bd5 <cprintf>
  8008cd:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8008d0:	e8 f8 1a 00 00       	call   8023cd <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8008d5:	e8 1f 00 00 00       	call   8008f9 <exit>
}
  8008da:	90                   	nop
  8008db:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8008de:	5b                   	pop    %ebx
  8008df:	5e                   	pop    %esi
  8008e0:	5f                   	pop    %edi
  8008e1:	5d                   	pop    %ebp
  8008e2:	c3                   	ret    

008008e3 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8008e3:	55                   	push   %ebp
  8008e4:	89 e5                	mov    %esp,%ebp
  8008e6:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  8008e9:	83 ec 0c             	sub    $0xc,%esp
  8008ec:	6a 00                	push   $0x0
  8008ee:	e8 04 1d 00 00       	call   8025f7 <sys_destroy_env>
  8008f3:	83 c4 10             	add    $0x10,%esp
}
  8008f6:	90                   	nop
  8008f7:	c9                   	leave  
  8008f8:	c3                   	ret    

008008f9 <exit>:

void
exit(void)
{
  8008f9:	55                   	push   %ebp
  8008fa:	89 e5                	mov    %esp,%ebp
  8008fc:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8008ff:	e8 59 1d 00 00       	call   80265d <sys_exit_env>
}
  800904:	90                   	nop
  800905:	c9                   	leave  
  800906:	c3                   	ret    

00800907 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  800907:	55                   	push   %ebp
  800908:	89 e5                	mov    %esp,%ebp
  80090a:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  80090d:	8d 45 10             	lea    0x10(%ebp),%eax
  800910:	83 c0 04             	add    $0x4,%eax
  800913:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  800916:	a1 28 51 80 00       	mov    0x805128,%eax
  80091b:	85 c0                	test   %eax,%eax
  80091d:	74 16                	je     800935 <_panic+0x2e>
		cprintf("%s: ", argv0);
  80091f:	a1 28 51 80 00       	mov    0x805128,%eax
  800924:	83 ec 08             	sub    $0x8,%esp
  800927:	50                   	push   %eax
  800928:	68 fc 3d 80 00       	push   $0x803dfc
  80092d:	e8 a3 02 00 00       	call   800bd5 <cprintf>
  800932:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800935:	a1 04 50 80 00       	mov    0x805004,%eax
  80093a:	83 ec 0c             	sub    $0xc,%esp
  80093d:	ff 75 0c             	pushl  0xc(%ebp)
  800940:	ff 75 08             	pushl  0x8(%ebp)
  800943:	50                   	push   %eax
  800944:	68 04 3e 80 00       	push   $0x803e04
  800949:	6a 74                	push   $0x74
  80094b:	e8 b2 02 00 00       	call   800c02 <cprintf_colored>
  800950:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  800953:	8b 45 10             	mov    0x10(%ebp),%eax
  800956:	83 ec 08             	sub    $0x8,%esp
  800959:	ff 75 f4             	pushl  -0xc(%ebp)
  80095c:	50                   	push   %eax
  80095d:	e8 04 02 00 00       	call   800b66 <vcprintf>
  800962:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  800965:	83 ec 08             	sub    $0x8,%esp
  800968:	6a 00                	push   $0x0
  80096a:	68 2c 3e 80 00       	push   $0x803e2c
  80096f:	e8 f2 01 00 00       	call   800b66 <vcprintf>
  800974:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  800977:	e8 7d ff ff ff       	call   8008f9 <exit>

	// should not return here
	while (1) ;
  80097c:	eb fe                	jmp    80097c <_panic+0x75>

0080097e <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  80097e:	55                   	push   %ebp
  80097f:	89 e5                	mov    %esp,%ebp
  800981:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800984:	a1 20 50 80 00       	mov    0x805020,%eax
  800989:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  80098f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800992:	39 c2                	cmp    %eax,%edx
  800994:	74 14                	je     8009aa <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800996:	83 ec 04             	sub    $0x4,%esp
  800999:	68 30 3e 80 00       	push   $0x803e30
  80099e:	6a 26                	push   $0x26
  8009a0:	68 7c 3e 80 00       	push   $0x803e7c
  8009a5:	e8 5d ff ff ff       	call   800907 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  8009aa:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  8009b1:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8009b8:	e9 c5 00 00 00       	jmp    800a82 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  8009bd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8009c0:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8009c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8009ca:	01 d0                	add    %edx,%eax
  8009cc:	8b 00                	mov    (%eax),%eax
  8009ce:	85 c0                	test   %eax,%eax
  8009d0:	75 08                	jne    8009da <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  8009d2:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  8009d5:	e9 a5 00 00 00       	jmp    800a7f <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  8009da:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8009e1:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8009e8:	eb 69                	jmp    800a53 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  8009ea:	a1 20 50 80 00       	mov    0x805020,%eax
  8009ef:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8009f5:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8009f8:	89 d0                	mov    %edx,%eax
  8009fa:	01 c0                	add    %eax,%eax
  8009fc:	01 d0                	add    %edx,%eax
  8009fe:	c1 e0 03             	shl    $0x3,%eax
  800a01:	01 c8                	add    %ecx,%eax
  800a03:	8a 40 04             	mov    0x4(%eax),%al
  800a06:	84 c0                	test   %al,%al
  800a08:	75 46                	jne    800a50 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800a0a:	a1 20 50 80 00       	mov    0x805020,%eax
  800a0f:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800a15:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800a18:	89 d0                	mov    %edx,%eax
  800a1a:	01 c0                	add    %eax,%eax
  800a1c:	01 d0                	add    %edx,%eax
  800a1e:	c1 e0 03             	shl    $0x3,%eax
  800a21:	01 c8                	add    %ecx,%eax
  800a23:	8b 00                	mov    (%eax),%eax
  800a25:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800a28:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800a2b:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800a30:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800a32:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800a35:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800a3c:	8b 45 08             	mov    0x8(%ebp),%eax
  800a3f:	01 c8                	add    %ecx,%eax
  800a41:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800a43:	39 c2                	cmp    %eax,%edx
  800a45:	75 09                	jne    800a50 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800a47:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800a4e:	eb 15                	jmp    800a65 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800a50:	ff 45 e8             	incl   -0x18(%ebp)
  800a53:	a1 20 50 80 00       	mov    0x805020,%eax
  800a58:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800a5e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800a61:	39 c2                	cmp    %eax,%edx
  800a63:	77 85                	ja     8009ea <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800a65:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800a69:	75 14                	jne    800a7f <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  800a6b:	83 ec 04             	sub    $0x4,%esp
  800a6e:	68 88 3e 80 00       	push   $0x803e88
  800a73:	6a 3a                	push   $0x3a
  800a75:	68 7c 3e 80 00       	push   $0x803e7c
  800a7a:	e8 88 fe ff ff       	call   800907 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800a7f:	ff 45 f0             	incl   -0x10(%ebp)
  800a82:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800a85:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800a88:	0f 8c 2f ff ff ff    	jl     8009bd <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800a8e:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800a95:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800a9c:	eb 26                	jmp    800ac4 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800a9e:	a1 20 50 80 00       	mov    0x805020,%eax
  800aa3:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800aa9:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800aac:	89 d0                	mov    %edx,%eax
  800aae:	01 c0                	add    %eax,%eax
  800ab0:	01 d0                	add    %edx,%eax
  800ab2:	c1 e0 03             	shl    $0x3,%eax
  800ab5:	01 c8                	add    %ecx,%eax
  800ab7:	8a 40 04             	mov    0x4(%eax),%al
  800aba:	3c 01                	cmp    $0x1,%al
  800abc:	75 03                	jne    800ac1 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800abe:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800ac1:	ff 45 e0             	incl   -0x20(%ebp)
  800ac4:	a1 20 50 80 00       	mov    0x805020,%eax
  800ac9:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800acf:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800ad2:	39 c2                	cmp    %eax,%edx
  800ad4:	77 c8                	ja     800a9e <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800ad6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800ad9:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800adc:	74 14                	je     800af2 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800ade:	83 ec 04             	sub    $0x4,%esp
  800ae1:	68 dc 3e 80 00       	push   $0x803edc
  800ae6:	6a 44                	push   $0x44
  800ae8:	68 7c 3e 80 00       	push   $0x803e7c
  800aed:	e8 15 fe ff ff       	call   800907 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800af2:	90                   	nop
  800af3:	c9                   	leave  
  800af4:	c3                   	ret    

00800af5 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800af5:	55                   	push   %ebp
  800af6:	89 e5                	mov    %esp,%ebp
  800af8:	53                   	push   %ebx
  800af9:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800afc:	8b 45 0c             	mov    0xc(%ebp),%eax
  800aff:	8b 00                	mov    (%eax),%eax
  800b01:	8d 48 01             	lea    0x1(%eax),%ecx
  800b04:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b07:	89 0a                	mov    %ecx,(%edx)
  800b09:	8b 55 08             	mov    0x8(%ebp),%edx
  800b0c:	88 d1                	mov    %dl,%cl
  800b0e:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b11:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800b15:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b18:	8b 00                	mov    (%eax),%eax
  800b1a:	3d ff 00 00 00       	cmp    $0xff,%eax
  800b1f:	75 30                	jne    800b51 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800b21:	8b 15 2c 51 80 00    	mov    0x80512c,%edx
  800b27:	a0 40 50 80 00       	mov    0x805040,%al
  800b2c:	0f b6 c0             	movzbl %al,%eax
  800b2f:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800b32:	8b 09                	mov    (%ecx),%ecx
  800b34:	89 cb                	mov    %ecx,%ebx
  800b36:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800b39:	83 c1 08             	add    $0x8,%ecx
  800b3c:	52                   	push   %edx
  800b3d:	50                   	push   %eax
  800b3e:	53                   	push   %ebx
  800b3f:	51                   	push   %ecx
  800b40:	e8 2a 18 00 00       	call   80236f <sys_cputs>
  800b45:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800b48:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b4b:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800b51:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b54:	8b 40 04             	mov    0x4(%eax),%eax
  800b57:	8d 50 01             	lea    0x1(%eax),%edx
  800b5a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b5d:	89 50 04             	mov    %edx,0x4(%eax)
}
  800b60:	90                   	nop
  800b61:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800b64:	c9                   	leave  
  800b65:	c3                   	ret    

00800b66 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800b66:	55                   	push   %ebp
  800b67:	89 e5                	mov    %esp,%ebp
  800b69:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800b6f:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800b76:	00 00 00 
	b.cnt = 0;
  800b79:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800b80:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800b83:	ff 75 0c             	pushl  0xc(%ebp)
  800b86:	ff 75 08             	pushl  0x8(%ebp)
  800b89:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800b8f:	50                   	push   %eax
  800b90:	68 f5 0a 80 00       	push   $0x800af5
  800b95:	e8 5a 02 00 00       	call   800df4 <vprintfmt>
  800b9a:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800b9d:	8b 15 2c 51 80 00    	mov    0x80512c,%edx
  800ba3:	a0 40 50 80 00       	mov    0x805040,%al
  800ba8:	0f b6 c0             	movzbl %al,%eax
  800bab:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800bb1:	52                   	push   %edx
  800bb2:	50                   	push   %eax
  800bb3:	51                   	push   %ecx
  800bb4:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800bba:	83 c0 08             	add    $0x8,%eax
  800bbd:	50                   	push   %eax
  800bbe:	e8 ac 17 00 00       	call   80236f <sys_cputs>
  800bc3:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800bc6:	c6 05 40 50 80 00 00 	movb   $0x0,0x805040
	return b.cnt;
  800bcd:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800bd3:	c9                   	leave  
  800bd4:	c3                   	ret    

00800bd5 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800bd5:	55                   	push   %ebp
  800bd6:	89 e5                	mov    %esp,%ebp
  800bd8:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800bdb:	c6 05 40 50 80 00 01 	movb   $0x1,0x805040
	va_start(ap, fmt);
  800be2:	8d 45 0c             	lea    0xc(%ebp),%eax
  800be5:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800be8:	8b 45 08             	mov    0x8(%ebp),%eax
  800beb:	83 ec 08             	sub    $0x8,%esp
  800bee:	ff 75 f4             	pushl  -0xc(%ebp)
  800bf1:	50                   	push   %eax
  800bf2:	e8 6f ff ff ff       	call   800b66 <vcprintf>
  800bf7:	83 c4 10             	add    $0x10,%esp
  800bfa:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800bfd:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800c00:	c9                   	leave  
  800c01:	c3                   	ret    

00800c02 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800c02:	55                   	push   %ebp
  800c03:	89 e5                	mov    %esp,%ebp
  800c05:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800c08:	c6 05 40 50 80 00 01 	movb   $0x1,0x805040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800c0f:	8b 45 08             	mov    0x8(%ebp),%eax
  800c12:	c1 e0 08             	shl    $0x8,%eax
  800c15:	a3 2c 51 80 00       	mov    %eax,0x80512c
	va_start(ap, fmt);
  800c1a:	8d 45 0c             	lea    0xc(%ebp),%eax
  800c1d:	83 c0 04             	add    $0x4,%eax
  800c20:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800c23:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c26:	83 ec 08             	sub    $0x8,%esp
  800c29:	ff 75 f4             	pushl  -0xc(%ebp)
  800c2c:	50                   	push   %eax
  800c2d:	e8 34 ff ff ff       	call   800b66 <vcprintf>
  800c32:	83 c4 10             	add    $0x10,%esp
  800c35:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800c38:	c7 05 2c 51 80 00 00 	movl   $0x700,0x80512c
  800c3f:	07 00 00 

	return cnt;
  800c42:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800c45:	c9                   	leave  
  800c46:	c3                   	ret    

00800c47 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800c47:	55                   	push   %ebp
  800c48:	89 e5                	mov    %esp,%ebp
  800c4a:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800c4d:	e8 61 17 00 00       	call   8023b3 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800c52:	8d 45 0c             	lea    0xc(%ebp),%eax
  800c55:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800c58:	8b 45 08             	mov    0x8(%ebp),%eax
  800c5b:	83 ec 08             	sub    $0x8,%esp
  800c5e:	ff 75 f4             	pushl  -0xc(%ebp)
  800c61:	50                   	push   %eax
  800c62:	e8 ff fe ff ff       	call   800b66 <vcprintf>
  800c67:	83 c4 10             	add    $0x10,%esp
  800c6a:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800c6d:	e8 5b 17 00 00       	call   8023cd <sys_unlock_cons>
	return cnt;
  800c72:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800c75:	c9                   	leave  
  800c76:	c3                   	ret    

00800c77 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800c77:	55                   	push   %ebp
  800c78:	89 e5                	mov    %esp,%ebp
  800c7a:	53                   	push   %ebx
  800c7b:	83 ec 14             	sub    $0x14,%esp
  800c7e:	8b 45 10             	mov    0x10(%ebp),%eax
  800c81:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c84:	8b 45 14             	mov    0x14(%ebp),%eax
  800c87:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800c8a:	8b 45 18             	mov    0x18(%ebp),%eax
  800c8d:	ba 00 00 00 00       	mov    $0x0,%edx
  800c92:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800c95:	77 55                	ja     800cec <printnum+0x75>
  800c97:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800c9a:	72 05                	jb     800ca1 <printnum+0x2a>
  800c9c:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800c9f:	77 4b                	ja     800cec <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800ca1:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800ca4:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800ca7:	8b 45 18             	mov    0x18(%ebp),%eax
  800caa:	ba 00 00 00 00       	mov    $0x0,%edx
  800caf:	52                   	push   %edx
  800cb0:	50                   	push   %eax
  800cb1:	ff 75 f4             	pushl  -0xc(%ebp)
  800cb4:	ff 75 f0             	pushl  -0x10(%ebp)
  800cb7:	e8 5c 2b 00 00       	call   803818 <__udivdi3>
  800cbc:	83 c4 10             	add    $0x10,%esp
  800cbf:	83 ec 04             	sub    $0x4,%esp
  800cc2:	ff 75 20             	pushl  0x20(%ebp)
  800cc5:	53                   	push   %ebx
  800cc6:	ff 75 18             	pushl  0x18(%ebp)
  800cc9:	52                   	push   %edx
  800cca:	50                   	push   %eax
  800ccb:	ff 75 0c             	pushl  0xc(%ebp)
  800cce:	ff 75 08             	pushl  0x8(%ebp)
  800cd1:	e8 a1 ff ff ff       	call   800c77 <printnum>
  800cd6:	83 c4 20             	add    $0x20,%esp
  800cd9:	eb 1a                	jmp    800cf5 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800cdb:	83 ec 08             	sub    $0x8,%esp
  800cde:	ff 75 0c             	pushl  0xc(%ebp)
  800ce1:	ff 75 20             	pushl  0x20(%ebp)
  800ce4:	8b 45 08             	mov    0x8(%ebp),%eax
  800ce7:	ff d0                	call   *%eax
  800ce9:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800cec:	ff 4d 1c             	decl   0x1c(%ebp)
  800cef:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800cf3:	7f e6                	jg     800cdb <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800cf5:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800cf8:	bb 00 00 00 00       	mov    $0x0,%ebx
  800cfd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d00:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d03:	53                   	push   %ebx
  800d04:	51                   	push   %ecx
  800d05:	52                   	push   %edx
  800d06:	50                   	push   %eax
  800d07:	e8 1c 2c 00 00       	call   803928 <__umoddi3>
  800d0c:	83 c4 10             	add    $0x10,%esp
  800d0f:	05 54 41 80 00       	add    $0x804154,%eax
  800d14:	8a 00                	mov    (%eax),%al
  800d16:	0f be c0             	movsbl %al,%eax
  800d19:	83 ec 08             	sub    $0x8,%esp
  800d1c:	ff 75 0c             	pushl  0xc(%ebp)
  800d1f:	50                   	push   %eax
  800d20:	8b 45 08             	mov    0x8(%ebp),%eax
  800d23:	ff d0                	call   *%eax
  800d25:	83 c4 10             	add    $0x10,%esp
}
  800d28:	90                   	nop
  800d29:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800d2c:	c9                   	leave  
  800d2d:	c3                   	ret    

00800d2e <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800d2e:	55                   	push   %ebp
  800d2f:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800d31:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800d35:	7e 1c                	jle    800d53 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800d37:	8b 45 08             	mov    0x8(%ebp),%eax
  800d3a:	8b 00                	mov    (%eax),%eax
  800d3c:	8d 50 08             	lea    0x8(%eax),%edx
  800d3f:	8b 45 08             	mov    0x8(%ebp),%eax
  800d42:	89 10                	mov    %edx,(%eax)
  800d44:	8b 45 08             	mov    0x8(%ebp),%eax
  800d47:	8b 00                	mov    (%eax),%eax
  800d49:	83 e8 08             	sub    $0x8,%eax
  800d4c:	8b 50 04             	mov    0x4(%eax),%edx
  800d4f:	8b 00                	mov    (%eax),%eax
  800d51:	eb 40                	jmp    800d93 <getuint+0x65>
	else if (lflag)
  800d53:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800d57:	74 1e                	je     800d77 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800d59:	8b 45 08             	mov    0x8(%ebp),%eax
  800d5c:	8b 00                	mov    (%eax),%eax
  800d5e:	8d 50 04             	lea    0x4(%eax),%edx
  800d61:	8b 45 08             	mov    0x8(%ebp),%eax
  800d64:	89 10                	mov    %edx,(%eax)
  800d66:	8b 45 08             	mov    0x8(%ebp),%eax
  800d69:	8b 00                	mov    (%eax),%eax
  800d6b:	83 e8 04             	sub    $0x4,%eax
  800d6e:	8b 00                	mov    (%eax),%eax
  800d70:	ba 00 00 00 00       	mov    $0x0,%edx
  800d75:	eb 1c                	jmp    800d93 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800d77:	8b 45 08             	mov    0x8(%ebp),%eax
  800d7a:	8b 00                	mov    (%eax),%eax
  800d7c:	8d 50 04             	lea    0x4(%eax),%edx
  800d7f:	8b 45 08             	mov    0x8(%ebp),%eax
  800d82:	89 10                	mov    %edx,(%eax)
  800d84:	8b 45 08             	mov    0x8(%ebp),%eax
  800d87:	8b 00                	mov    (%eax),%eax
  800d89:	83 e8 04             	sub    $0x4,%eax
  800d8c:	8b 00                	mov    (%eax),%eax
  800d8e:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800d93:	5d                   	pop    %ebp
  800d94:	c3                   	ret    

00800d95 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800d95:	55                   	push   %ebp
  800d96:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800d98:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800d9c:	7e 1c                	jle    800dba <getint+0x25>
		return va_arg(*ap, long long);
  800d9e:	8b 45 08             	mov    0x8(%ebp),%eax
  800da1:	8b 00                	mov    (%eax),%eax
  800da3:	8d 50 08             	lea    0x8(%eax),%edx
  800da6:	8b 45 08             	mov    0x8(%ebp),%eax
  800da9:	89 10                	mov    %edx,(%eax)
  800dab:	8b 45 08             	mov    0x8(%ebp),%eax
  800dae:	8b 00                	mov    (%eax),%eax
  800db0:	83 e8 08             	sub    $0x8,%eax
  800db3:	8b 50 04             	mov    0x4(%eax),%edx
  800db6:	8b 00                	mov    (%eax),%eax
  800db8:	eb 38                	jmp    800df2 <getint+0x5d>
	else if (lflag)
  800dba:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800dbe:	74 1a                	je     800dda <getint+0x45>
		return va_arg(*ap, long);
  800dc0:	8b 45 08             	mov    0x8(%ebp),%eax
  800dc3:	8b 00                	mov    (%eax),%eax
  800dc5:	8d 50 04             	lea    0x4(%eax),%edx
  800dc8:	8b 45 08             	mov    0x8(%ebp),%eax
  800dcb:	89 10                	mov    %edx,(%eax)
  800dcd:	8b 45 08             	mov    0x8(%ebp),%eax
  800dd0:	8b 00                	mov    (%eax),%eax
  800dd2:	83 e8 04             	sub    $0x4,%eax
  800dd5:	8b 00                	mov    (%eax),%eax
  800dd7:	99                   	cltd   
  800dd8:	eb 18                	jmp    800df2 <getint+0x5d>
	else
		return va_arg(*ap, int);
  800dda:	8b 45 08             	mov    0x8(%ebp),%eax
  800ddd:	8b 00                	mov    (%eax),%eax
  800ddf:	8d 50 04             	lea    0x4(%eax),%edx
  800de2:	8b 45 08             	mov    0x8(%ebp),%eax
  800de5:	89 10                	mov    %edx,(%eax)
  800de7:	8b 45 08             	mov    0x8(%ebp),%eax
  800dea:	8b 00                	mov    (%eax),%eax
  800dec:	83 e8 04             	sub    $0x4,%eax
  800def:	8b 00                	mov    (%eax),%eax
  800df1:	99                   	cltd   
}
  800df2:	5d                   	pop    %ebp
  800df3:	c3                   	ret    

00800df4 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800df4:	55                   	push   %ebp
  800df5:	89 e5                	mov    %esp,%ebp
  800df7:	56                   	push   %esi
  800df8:	53                   	push   %ebx
  800df9:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800dfc:	eb 17                	jmp    800e15 <vprintfmt+0x21>
			if (ch == '\0')
  800dfe:	85 db                	test   %ebx,%ebx
  800e00:	0f 84 c1 03 00 00    	je     8011c7 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800e06:	83 ec 08             	sub    $0x8,%esp
  800e09:	ff 75 0c             	pushl  0xc(%ebp)
  800e0c:	53                   	push   %ebx
  800e0d:	8b 45 08             	mov    0x8(%ebp),%eax
  800e10:	ff d0                	call   *%eax
  800e12:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800e15:	8b 45 10             	mov    0x10(%ebp),%eax
  800e18:	8d 50 01             	lea    0x1(%eax),%edx
  800e1b:	89 55 10             	mov    %edx,0x10(%ebp)
  800e1e:	8a 00                	mov    (%eax),%al
  800e20:	0f b6 d8             	movzbl %al,%ebx
  800e23:	83 fb 25             	cmp    $0x25,%ebx
  800e26:	75 d6                	jne    800dfe <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800e28:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800e2c:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800e33:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800e3a:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800e41:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800e48:	8b 45 10             	mov    0x10(%ebp),%eax
  800e4b:	8d 50 01             	lea    0x1(%eax),%edx
  800e4e:	89 55 10             	mov    %edx,0x10(%ebp)
  800e51:	8a 00                	mov    (%eax),%al
  800e53:	0f b6 d8             	movzbl %al,%ebx
  800e56:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800e59:	83 f8 5b             	cmp    $0x5b,%eax
  800e5c:	0f 87 3d 03 00 00    	ja     80119f <vprintfmt+0x3ab>
  800e62:	8b 04 85 78 41 80 00 	mov    0x804178(,%eax,4),%eax
  800e69:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800e6b:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800e6f:	eb d7                	jmp    800e48 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800e71:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800e75:	eb d1                	jmp    800e48 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800e77:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800e7e:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800e81:	89 d0                	mov    %edx,%eax
  800e83:	c1 e0 02             	shl    $0x2,%eax
  800e86:	01 d0                	add    %edx,%eax
  800e88:	01 c0                	add    %eax,%eax
  800e8a:	01 d8                	add    %ebx,%eax
  800e8c:	83 e8 30             	sub    $0x30,%eax
  800e8f:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800e92:	8b 45 10             	mov    0x10(%ebp),%eax
  800e95:	8a 00                	mov    (%eax),%al
  800e97:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800e9a:	83 fb 2f             	cmp    $0x2f,%ebx
  800e9d:	7e 3e                	jle    800edd <vprintfmt+0xe9>
  800e9f:	83 fb 39             	cmp    $0x39,%ebx
  800ea2:	7f 39                	jg     800edd <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800ea4:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800ea7:	eb d5                	jmp    800e7e <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800ea9:	8b 45 14             	mov    0x14(%ebp),%eax
  800eac:	83 c0 04             	add    $0x4,%eax
  800eaf:	89 45 14             	mov    %eax,0x14(%ebp)
  800eb2:	8b 45 14             	mov    0x14(%ebp),%eax
  800eb5:	83 e8 04             	sub    $0x4,%eax
  800eb8:	8b 00                	mov    (%eax),%eax
  800eba:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800ebd:	eb 1f                	jmp    800ede <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800ebf:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800ec3:	79 83                	jns    800e48 <vprintfmt+0x54>
				width = 0;
  800ec5:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800ecc:	e9 77 ff ff ff       	jmp    800e48 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800ed1:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800ed8:	e9 6b ff ff ff       	jmp    800e48 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800edd:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800ede:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800ee2:	0f 89 60 ff ff ff    	jns    800e48 <vprintfmt+0x54>
				width = precision, precision = -1;
  800ee8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800eeb:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800eee:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800ef5:	e9 4e ff ff ff       	jmp    800e48 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800efa:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800efd:	e9 46 ff ff ff       	jmp    800e48 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800f02:	8b 45 14             	mov    0x14(%ebp),%eax
  800f05:	83 c0 04             	add    $0x4,%eax
  800f08:	89 45 14             	mov    %eax,0x14(%ebp)
  800f0b:	8b 45 14             	mov    0x14(%ebp),%eax
  800f0e:	83 e8 04             	sub    $0x4,%eax
  800f11:	8b 00                	mov    (%eax),%eax
  800f13:	83 ec 08             	sub    $0x8,%esp
  800f16:	ff 75 0c             	pushl  0xc(%ebp)
  800f19:	50                   	push   %eax
  800f1a:	8b 45 08             	mov    0x8(%ebp),%eax
  800f1d:	ff d0                	call   *%eax
  800f1f:	83 c4 10             	add    $0x10,%esp
			break;
  800f22:	e9 9b 02 00 00       	jmp    8011c2 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800f27:	8b 45 14             	mov    0x14(%ebp),%eax
  800f2a:	83 c0 04             	add    $0x4,%eax
  800f2d:	89 45 14             	mov    %eax,0x14(%ebp)
  800f30:	8b 45 14             	mov    0x14(%ebp),%eax
  800f33:	83 e8 04             	sub    $0x4,%eax
  800f36:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800f38:	85 db                	test   %ebx,%ebx
  800f3a:	79 02                	jns    800f3e <vprintfmt+0x14a>
				err = -err;
  800f3c:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800f3e:	83 fb 64             	cmp    $0x64,%ebx
  800f41:	7f 0b                	jg     800f4e <vprintfmt+0x15a>
  800f43:	8b 34 9d c0 3f 80 00 	mov    0x803fc0(,%ebx,4),%esi
  800f4a:	85 f6                	test   %esi,%esi
  800f4c:	75 19                	jne    800f67 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800f4e:	53                   	push   %ebx
  800f4f:	68 65 41 80 00       	push   $0x804165
  800f54:	ff 75 0c             	pushl  0xc(%ebp)
  800f57:	ff 75 08             	pushl  0x8(%ebp)
  800f5a:	e8 70 02 00 00       	call   8011cf <printfmt>
  800f5f:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800f62:	e9 5b 02 00 00       	jmp    8011c2 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800f67:	56                   	push   %esi
  800f68:	68 6e 41 80 00       	push   $0x80416e
  800f6d:	ff 75 0c             	pushl  0xc(%ebp)
  800f70:	ff 75 08             	pushl  0x8(%ebp)
  800f73:	e8 57 02 00 00       	call   8011cf <printfmt>
  800f78:	83 c4 10             	add    $0x10,%esp
			break;
  800f7b:	e9 42 02 00 00       	jmp    8011c2 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800f80:	8b 45 14             	mov    0x14(%ebp),%eax
  800f83:	83 c0 04             	add    $0x4,%eax
  800f86:	89 45 14             	mov    %eax,0x14(%ebp)
  800f89:	8b 45 14             	mov    0x14(%ebp),%eax
  800f8c:	83 e8 04             	sub    $0x4,%eax
  800f8f:	8b 30                	mov    (%eax),%esi
  800f91:	85 f6                	test   %esi,%esi
  800f93:	75 05                	jne    800f9a <vprintfmt+0x1a6>
				p = "(null)";
  800f95:	be 71 41 80 00       	mov    $0x804171,%esi
			if (width > 0 && padc != '-')
  800f9a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f9e:	7e 6d                	jle    80100d <vprintfmt+0x219>
  800fa0:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800fa4:	74 67                	je     80100d <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800fa6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800fa9:	83 ec 08             	sub    $0x8,%esp
  800fac:	50                   	push   %eax
  800fad:	56                   	push   %esi
  800fae:	e8 1e 03 00 00       	call   8012d1 <strnlen>
  800fb3:	83 c4 10             	add    $0x10,%esp
  800fb6:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800fb9:	eb 16                	jmp    800fd1 <vprintfmt+0x1dd>
					putch(padc, putdat);
  800fbb:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800fbf:	83 ec 08             	sub    $0x8,%esp
  800fc2:	ff 75 0c             	pushl  0xc(%ebp)
  800fc5:	50                   	push   %eax
  800fc6:	8b 45 08             	mov    0x8(%ebp),%eax
  800fc9:	ff d0                	call   *%eax
  800fcb:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800fce:	ff 4d e4             	decl   -0x1c(%ebp)
  800fd1:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800fd5:	7f e4                	jg     800fbb <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800fd7:	eb 34                	jmp    80100d <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800fd9:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800fdd:	74 1c                	je     800ffb <vprintfmt+0x207>
  800fdf:	83 fb 1f             	cmp    $0x1f,%ebx
  800fe2:	7e 05                	jle    800fe9 <vprintfmt+0x1f5>
  800fe4:	83 fb 7e             	cmp    $0x7e,%ebx
  800fe7:	7e 12                	jle    800ffb <vprintfmt+0x207>
					putch('?', putdat);
  800fe9:	83 ec 08             	sub    $0x8,%esp
  800fec:	ff 75 0c             	pushl  0xc(%ebp)
  800fef:	6a 3f                	push   $0x3f
  800ff1:	8b 45 08             	mov    0x8(%ebp),%eax
  800ff4:	ff d0                	call   *%eax
  800ff6:	83 c4 10             	add    $0x10,%esp
  800ff9:	eb 0f                	jmp    80100a <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800ffb:	83 ec 08             	sub    $0x8,%esp
  800ffe:	ff 75 0c             	pushl  0xc(%ebp)
  801001:	53                   	push   %ebx
  801002:	8b 45 08             	mov    0x8(%ebp),%eax
  801005:	ff d0                	call   *%eax
  801007:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  80100a:	ff 4d e4             	decl   -0x1c(%ebp)
  80100d:	89 f0                	mov    %esi,%eax
  80100f:	8d 70 01             	lea    0x1(%eax),%esi
  801012:	8a 00                	mov    (%eax),%al
  801014:	0f be d8             	movsbl %al,%ebx
  801017:	85 db                	test   %ebx,%ebx
  801019:	74 24                	je     80103f <vprintfmt+0x24b>
  80101b:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80101f:	78 b8                	js     800fd9 <vprintfmt+0x1e5>
  801021:	ff 4d e0             	decl   -0x20(%ebp)
  801024:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  801028:	79 af                	jns    800fd9 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  80102a:	eb 13                	jmp    80103f <vprintfmt+0x24b>
				putch(' ', putdat);
  80102c:	83 ec 08             	sub    $0x8,%esp
  80102f:	ff 75 0c             	pushl  0xc(%ebp)
  801032:	6a 20                	push   $0x20
  801034:	8b 45 08             	mov    0x8(%ebp),%eax
  801037:	ff d0                	call   *%eax
  801039:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  80103c:	ff 4d e4             	decl   -0x1c(%ebp)
  80103f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801043:	7f e7                	jg     80102c <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  801045:	e9 78 01 00 00       	jmp    8011c2 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  80104a:	83 ec 08             	sub    $0x8,%esp
  80104d:	ff 75 e8             	pushl  -0x18(%ebp)
  801050:	8d 45 14             	lea    0x14(%ebp),%eax
  801053:	50                   	push   %eax
  801054:	e8 3c fd ff ff       	call   800d95 <getint>
  801059:	83 c4 10             	add    $0x10,%esp
  80105c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80105f:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  801062:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801065:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801068:	85 d2                	test   %edx,%edx
  80106a:	79 23                	jns    80108f <vprintfmt+0x29b>
				putch('-', putdat);
  80106c:	83 ec 08             	sub    $0x8,%esp
  80106f:	ff 75 0c             	pushl  0xc(%ebp)
  801072:	6a 2d                	push   $0x2d
  801074:	8b 45 08             	mov    0x8(%ebp),%eax
  801077:	ff d0                	call   *%eax
  801079:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  80107c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80107f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801082:	f7 d8                	neg    %eax
  801084:	83 d2 00             	adc    $0x0,%edx
  801087:	f7 da                	neg    %edx
  801089:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80108c:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  80108f:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  801096:	e9 bc 00 00 00       	jmp    801157 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  80109b:	83 ec 08             	sub    $0x8,%esp
  80109e:	ff 75 e8             	pushl  -0x18(%ebp)
  8010a1:	8d 45 14             	lea    0x14(%ebp),%eax
  8010a4:	50                   	push   %eax
  8010a5:	e8 84 fc ff ff       	call   800d2e <getuint>
  8010aa:	83 c4 10             	add    $0x10,%esp
  8010ad:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8010b0:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  8010b3:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8010ba:	e9 98 00 00 00       	jmp    801157 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  8010bf:	83 ec 08             	sub    $0x8,%esp
  8010c2:	ff 75 0c             	pushl  0xc(%ebp)
  8010c5:	6a 58                	push   $0x58
  8010c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8010ca:	ff d0                	call   *%eax
  8010cc:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8010cf:	83 ec 08             	sub    $0x8,%esp
  8010d2:	ff 75 0c             	pushl  0xc(%ebp)
  8010d5:	6a 58                	push   $0x58
  8010d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8010da:	ff d0                	call   *%eax
  8010dc:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8010df:	83 ec 08             	sub    $0x8,%esp
  8010e2:	ff 75 0c             	pushl  0xc(%ebp)
  8010e5:	6a 58                	push   $0x58
  8010e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8010ea:	ff d0                	call   *%eax
  8010ec:	83 c4 10             	add    $0x10,%esp
			break;
  8010ef:	e9 ce 00 00 00       	jmp    8011c2 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  8010f4:	83 ec 08             	sub    $0x8,%esp
  8010f7:	ff 75 0c             	pushl  0xc(%ebp)
  8010fa:	6a 30                	push   $0x30
  8010fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8010ff:	ff d0                	call   *%eax
  801101:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  801104:	83 ec 08             	sub    $0x8,%esp
  801107:	ff 75 0c             	pushl  0xc(%ebp)
  80110a:	6a 78                	push   $0x78
  80110c:	8b 45 08             	mov    0x8(%ebp),%eax
  80110f:	ff d0                	call   *%eax
  801111:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  801114:	8b 45 14             	mov    0x14(%ebp),%eax
  801117:	83 c0 04             	add    $0x4,%eax
  80111a:	89 45 14             	mov    %eax,0x14(%ebp)
  80111d:	8b 45 14             	mov    0x14(%ebp),%eax
  801120:	83 e8 04             	sub    $0x4,%eax
  801123:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  801125:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801128:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  80112f:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  801136:	eb 1f                	jmp    801157 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  801138:	83 ec 08             	sub    $0x8,%esp
  80113b:	ff 75 e8             	pushl  -0x18(%ebp)
  80113e:	8d 45 14             	lea    0x14(%ebp),%eax
  801141:	50                   	push   %eax
  801142:	e8 e7 fb ff ff       	call   800d2e <getuint>
  801147:	83 c4 10             	add    $0x10,%esp
  80114a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80114d:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  801150:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  801157:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  80115b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80115e:	83 ec 04             	sub    $0x4,%esp
  801161:	52                   	push   %edx
  801162:	ff 75 e4             	pushl  -0x1c(%ebp)
  801165:	50                   	push   %eax
  801166:	ff 75 f4             	pushl  -0xc(%ebp)
  801169:	ff 75 f0             	pushl  -0x10(%ebp)
  80116c:	ff 75 0c             	pushl  0xc(%ebp)
  80116f:	ff 75 08             	pushl  0x8(%ebp)
  801172:	e8 00 fb ff ff       	call   800c77 <printnum>
  801177:	83 c4 20             	add    $0x20,%esp
			break;
  80117a:	eb 46                	jmp    8011c2 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  80117c:	83 ec 08             	sub    $0x8,%esp
  80117f:	ff 75 0c             	pushl  0xc(%ebp)
  801182:	53                   	push   %ebx
  801183:	8b 45 08             	mov    0x8(%ebp),%eax
  801186:	ff d0                	call   *%eax
  801188:	83 c4 10             	add    $0x10,%esp
			break;
  80118b:	eb 35                	jmp    8011c2 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  80118d:	c6 05 40 50 80 00 00 	movb   $0x0,0x805040
			break;
  801194:	eb 2c                	jmp    8011c2 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  801196:	c6 05 40 50 80 00 01 	movb   $0x1,0x805040
			break;
  80119d:	eb 23                	jmp    8011c2 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  80119f:	83 ec 08             	sub    $0x8,%esp
  8011a2:	ff 75 0c             	pushl  0xc(%ebp)
  8011a5:	6a 25                	push   $0x25
  8011a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8011aa:	ff d0                	call   *%eax
  8011ac:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  8011af:	ff 4d 10             	decl   0x10(%ebp)
  8011b2:	eb 03                	jmp    8011b7 <vprintfmt+0x3c3>
  8011b4:	ff 4d 10             	decl   0x10(%ebp)
  8011b7:	8b 45 10             	mov    0x10(%ebp),%eax
  8011ba:	48                   	dec    %eax
  8011bb:	8a 00                	mov    (%eax),%al
  8011bd:	3c 25                	cmp    $0x25,%al
  8011bf:	75 f3                	jne    8011b4 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  8011c1:	90                   	nop
		}
	}
  8011c2:	e9 35 fc ff ff       	jmp    800dfc <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  8011c7:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  8011c8:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8011cb:	5b                   	pop    %ebx
  8011cc:	5e                   	pop    %esi
  8011cd:	5d                   	pop    %ebp
  8011ce:	c3                   	ret    

008011cf <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  8011cf:	55                   	push   %ebp
  8011d0:	89 e5                	mov    %esp,%ebp
  8011d2:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  8011d5:	8d 45 10             	lea    0x10(%ebp),%eax
  8011d8:	83 c0 04             	add    $0x4,%eax
  8011db:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  8011de:	8b 45 10             	mov    0x10(%ebp),%eax
  8011e1:	ff 75 f4             	pushl  -0xc(%ebp)
  8011e4:	50                   	push   %eax
  8011e5:	ff 75 0c             	pushl  0xc(%ebp)
  8011e8:	ff 75 08             	pushl  0x8(%ebp)
  8011eb:	e8 04 fc ff ff       	call   800df4 <vprintfmt>
  8011f0:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  8011f3:	90                   	nop
  8011f4:	c9                   	leave  
  8011f5:	c3                   	ret    

008011f6 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  8011f6:	55                   	push   %ebp
  8011f7:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  8011f9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011fc:	8b 40 08             	mov    0x8(%eax),%eax
  8011ff:	8d 50 01             	lea    0x1(%eax),%edx
  801202:	8b 45 0c             	mov    0xc(%ebp),%eax
  801205:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  801208:	8b 45 0c             	mov    0xc(%ebp),%eax
  80120b:	8b 10                	mov    (%eax),%edx
  80120d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801210:	8b 40 04             	mov    0x4(%eax),%eax
  801213:	39 c2                	cmp    %eax,%edx
  801215:	73 12                	jae    801229 <sprintputch+0x33>
		*b->buf++ = ch;
  801217:	8b 45 0c             	mov    0xc(%ebp),%eax
  80121a:	8b 00                	mov    (%eax),%eax
  80121c:	8d 48 01             	lea    0x1(%eax),%ecx
  80121f:	8b 55 0c             	mov    0xc(%ebp),%edx
  801222:	89 0a                	mov    %ecx,(%edx)
  801224:	8b 55 08             	mov    0x8(%ebp),%edx
  801227:	88 10                	mov    %dl,(%eax)
}
  801229:	90                   	nop
  80122a:	5d                   	pop    %ebp
  80122b:	c3                   	ret    

0080122c <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  80122c:	55                   	push   %ebp
  80122d:	89 e5                	mov    %esp,%ebp
  80122f:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  801232:	8b 45 08             	mov    0x8(%ebp),%eax
  801235:	89 45 ec             	mov    %eax,-0x14(%ebp)
  801238:	8b 45 0c             	mov    0xc(%ebp),%eax
  80123b:	8d 50 ff             	lea    -0x1(%eax),%edx
  80123e:	8b 45 08             	mov    0x8(%ebp),%eax
  801241:	01 d0                	add    %edx,%eax
  801243:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801246:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  80124d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801251:	74 06                	je     801259 <vsnprintf+0x2d>
  801253:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801257:	7f 07                	jg     801260 <vsnprintf+0x34>
		return -E_INVAL;
  801259:	b8 03 00 00 00       	mov    $0x3,%eax
  80125e:	eb 20                	jmp    801280 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  801260:	ff 75 14             	pushl  0x14(%ebp)
  801263:	ff 75 10             	pushl  0x10(%ebp)
  801266:	8d 45 ec             	lea    -0x14(%ebp),%eax
  801269:	50                   	push   %eax
  80126a:	68 f6 11 80 00       	push   $0x8011f6
  80126f:	e8 80 fb ff ff       	call   800df4 <vprintfmt>
  801274:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  801277:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80127a:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  80127d:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801280:	c9                   	leave  
  801281:	c3                   	ret    

00801282 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  801282:	55                   	push   %ebp
  801283:	89 e5                	mov    %esp,%ebp
  801285:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  801288:	8d 45 10             	lea    0x10(%ebp),%eax
  80128b:	83 c0 04             	add    $0x4,%eax
  80128e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  801291:	8b 45 10             	mov    0x10(%ebp),%eax
  801294:	ff 75 f4             	pushl  -0xc(%ebp)
  801297:	50                   	push   %eax
  801298:	ff 75 0c             	pushl  0xc(%ebp)
  80129b:	ff 75 08             	pushl  0x8(%ebp)
  80129e:	e8 89 ff ff ff       	call   80122c <vsnprintf>
  8012a3:	83 c4 10             	add    $0x10,%esp
  8012a6:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  8012a9:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8012ac:	c9                   	leave  
  8012ad:	c3                   	ret    

008012ae <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  8012ae:	55                   	push   %ebp
  8012af:	89 e5                	mov    %esp,%ebp
  8012b1:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  8012b4:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8012bb:	eb 06                	jmp    8012c3 <strlen+0x15>
		n++;
  8012bd:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  8012c0:	ff 45 08             	incl   0x8(%ebp)
  8012c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8012c6:	8a 00                	mov    (%eax),%al
  8012c8:	84 c0                	test   %al,%al
  8012ca:	75 f1                	jne    8012bd <strlen+0xf>
		n++;
	return n;
  8012cc:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8012cf:	c9                   	leave  
  8012d0:	c3                   	ret    

008012d1 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  8012d1:	55                   	push   %ebp
  8012d2:	89 e5                	mov    %esp,%ebp
  8012d4:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8012d7:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8012de:	eb 09                	jmp    8012e9 <strnlen+0x18>
		n++;
  8012e0:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8012e3:	ff 45 08             	incl   0x8(%ebp)
  8012e6:	ff 4d 0c             	decl   0xc(%ebp)
  8012e9:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8012ed:	74 09                	je     8012f8 <strnlen+0x27>
  8012ef:	8b 45 08             	mov    0x8(%ebp),%eax
  8012f2:	8a 00                	mov    (%eax),%al
  8012f4:	84 c0                	test   %al,%al
  8012f6:	75 e8                	jne    8012e0 <strnlen+0xf>
		n++;
	return n;
  8012f8:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8012fb:	c9                   	leave  
  8012fc:	c3                   	ret    

008012fd <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  8012fd:	55                   	push   %ebp
  8012fe:	89 e5                	mov    %esp,%ebp
  801300:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  801303:	8b 45 08             	mov    0x8(%ebp),%eax
  801306:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  801309:	90                   	nop
  80130a:	8b 45 08             	mov    0x8(%ebp),%eax
  80130d:	8d 50 01             	lea    0x1(%eax),%edx
  801310:	89 55 08             	mov    %edx,0x8(%ebp)
  801313:	8b 55 0c             	mov    0xc(%ebp),%edx
  801316:	8d 4a 01             	lea    0x1(%edx),%ecx
  801319:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  80131c:	8a 12                	mov    (%edx),%dl
  80131e:	88 10                	mov    %dl,(%eax)
  801320:	8a 00                	mov    (%eax),%al
  801322:	84 c0                	test   %al,%al
  801324:	75 e4                	jne    80130a <strcpy+0xd>
		/* do nothing */;
	return ret;
  801326:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801329:	c9                   	leave  
  80132a:	c3                   	ret    

0080132b <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  80132b:	55                   	push   %ebp
  80132c:	89 e5                	mov    %esp,%ebp
  80132e:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  801331:	8b 45 08             	mov    0x8(%ebp),%eax
  801334:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  801337:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80133e:	eb 1f                	jmp    80135f <strncpy+0x34>
		*dst++ = *src;
  801340:	8b 45 08             	mov    0x8(%ebp),%eax
  801343:	8d 50 01             	lea    0x1(%eax),%edx
  801346:	89 55 08             	mov    %edx,0x8(%ebp)
  801349:	8b 55 0c             	mov    0xc(%ebp),%edx
  80134c:	8a 12                	mov    (%edx),%dl
  80134e:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  801350:	8b 45 0c             	mov    0xc(%ebp),%eax
  801353:	8a 00                	mov    (%eax),%al
  801355:	84 c0                	test   %al,%al
  801357:	74 03                	je     80135c <strncpy+0x31>
			src++;
  801359:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  80135c:	ff 45 fc             	incl   -0x4(%ebp)
  80135f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801362:	3b 45 10             	cmp    0x10(%ebp),%eax
  801365:	72 d9                	jb     801340 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  801367:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80136a:	c9                   	leave  
  80136b:	c3                   	ret    

0080136c <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  80136c:	55                   	push   %ebp
  80136d:	89 e5                	mov    %esp,%ebp
  80136f:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  801372:	8b 45 08             	mov    0x8(%ebp),%eax
  801375:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  801378:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80137c:	74 30                	je     8013ae <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  80137e:	eb 16                	jmp    801396 <strlcpy+0x2a>
			*dst++ = *src++;
  801380:	8b 45 08             	mov    0x8(%ebp),%eax
  801383:	8d 50 01             	lea    0x1(%eax),%edx
  801386:	89 55 08             	mov    %edx,0x8(%ebp)
  801389:	8b 55 0c             	mov    0xc(%ebp),%edx
  80138c:	8d 4a 01             	lea    0x1(%edx),%ecx
  80138f:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  801392:	8a 12                	mov    (%edx),%dl
  801394:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  801396:	ff 4d 10             	decl   0x10(%ebp)
  801399:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80139d:	74 09                	je     8013a8 <strlcpy+0x3c>
  80139f:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013a2:	8a 00                	mov    (%eax),%al
  8013a4:	84 c0                	test   %al,%al
  8013a6:	75 d8                	jne    801380 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  8013a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8013ab:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  8013ae:	8b 55 08             	mov    0x8(%ebp),%edx
  8013b1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8013b4:	29 c2                	sub    %eax,%edx
  8013b6:	89 d0                	mov    %edx,%eax
}
  8013b8:	c9                   	leave  
  8013b9:	c3                   	ret    

008013ba <strcmp>:

int
strcmp(const char *p, const char *q)
{
  8013ba:	55                   	push   %ebp
  8013bb:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  8013bd:	eb 06                	jmp    8013c5 <strcmp+0xb>
		p++, q++;
  8013bf:	ff 45 08             	incl   0x8(%ebp)
  8013c2:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  8013c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8013c8:	8a 00                	mov    (%eax),%al
  8013ca:	84 c0                	test   %al,%al
  8013cc:	74 0e                	je     8013dc <strcmp+0x22>
  8013ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8013d1:	8a 10                	mov    (%eax),%dl
  8013d3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013d6:	8a 00                	mov    (%eax),%al
  8013d8:	38 c2                	cmp    %al,%dl
  8013da:	74 e3                	je     8013bf <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  8013dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8013df:	8a 00                	mov    (%eax),%al
  8013e1:	0f b6 d0             	movzbl %al,%edx
  8013e4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013e7:	8a 00                	mov    (%eax),%al
  8013e9:	0f b6 c0             	movzbl %al,%eax
  8013ec:	29 c2                	sub    %eax,%edx
  8013ee:	89 d0                	mov    %edx,%eax
}
  8013f0:	5d                   	pop    %ebp
  8013f1:	c3                   	ret    

008013f2 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  8013f2:	55                   	push   %ebp
  8013f3:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  8013f5:	eb 09                	jmp    801400 <strncmp+0xe>
		n--, p++, q++;
  8013f7:	ff 4d 10             	decl   0x10(%ebp)
  8013fa:	ff 45 08             	incl   0x8(%ebp)
  8013fd:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  801400:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801404:	74 17                	je     80141d <strncmp+0x2b>
  801406:	8b 45 08             	mov    0x8(%ebp),%eax
  801409:	8a 00                	mov    (%eax),%al
  80140b:	84 c0                	test   %al,%al
  80140d:	74 0e                	je     80141d <strncmp+0x2b>
  80140f:	8b 45 08             	mov    0x8(%ebp),%eax
  801412:	8a 10                	mov    (%eax),%dl
  801414:	8b 45 0c             	mov    0xc(%ebp),%eax
  801417:	8a 00                	mov    (%eax),%al
  801419:	38 c2                	cmp    %al,%dl
  80141b:	74 da                	je     8013f7 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  80141d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801421:	75 07                	jne    80142a <strncmp+0x38>
		return 0;
  801423:	b8 00 00 00 00       	mov    $0x0,%eax
  801428:	eb 14                	jmp    80143e <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  80142a:	8b 45 08             	mov    0x8(%ebp),%eax
  80142d:	8a 00                	mov    (%eax),%al
  80142f:	0f b6 d0             	movzbl %al,%edx
  801432:	8b 45 0c             	mov    0xc(%ebp),%eax
  801435:	8a 00                	mov    (%eax),%al
  801437:	0f b6 c0             	movzbl %al,%eax
  80143a:	29 c2                	sub    %eax,%edx
  80143c:	89 d0                	mov    %edx,%eax
}
  80143e:	5d                   	pop    %ebp
  80143f:	c3                   	ret    

00801440 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  801440:	55                   	push   %ebp
  801441:	89 e5                	mov    %esp,%ebp
  801443:	83 ec 04             	sub    $0x4,%esp
  801446:	8b 45 0c             	mov    0xc(%ebp),%eax
  801449:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  80144c:	eb 12                	jmp    801460 <strchr+0x20>
		if (*s == c)
  80144e:	8b 45 08             	mov    0x8(%ebp),%eax
  801451:	8a 00                	mov    (%eax),%al
  801453:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801456:	75 05                	jne    80145d <strchr+0x1d>
			return (char *) s;
  801458:	8b 45 08             	mov    0x8(%ebp),%eax
  80145b:	eb 11                	jmp    80146e <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  80145d:	ff 45 08             	incl   0x8(%ebp)
  801460:	8b 45 08             	mov    0x8(%ebp),%eax
  801463:	8a 00                	mov    (%eax),%al
  801465:	84 c0                	test   %al,%al
  801467:	75 e5                	jne    80144e <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  801469:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80146e:	c9                   	leave  
  80146f:	c3                   	ret    

00801470 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  801470:	55                   	push   %ebp
  801471:	89 e5                	mov    %esp,%ebp
  801473:	83 ec 04             	sub    $0x4,%esp
  801476:	8b 45 0c             	mov    0xc(%ebp),%eax
  801479:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  80147c:	eb 0d                	jmp    80148b <strfind+0x1b>
		if (*s == c)
  80147e:	8b 45 08             	mov    0x8(%ebp),%eax
  801481:	8a 00                	mov    (%eax),%al
  801483:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801486:	74 0e                	je     801496 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  801488:	ff 45 08             	incl   0x8(%ebp)
  80148b:	8b 45 08             	mov    0x8(%ebp),%eax
  80148e:	8a 00                	mov    (%eax),%al
  801490:	84 c0                	test   %al,%al
  801492:	75 ea                	jne    80147e <strfind+0xe>
  801494:	eb 01                	jmp    801497 <strfind+0x27>
		if (*s == c)
			break;
  801496:	90                   	nop
	return (char *) s;
  801497:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80149a:	c9                   	leave  
  80149b:	c3                   	ret    

0080149c <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  80149c:	55                   	push   %ebp
  80149d:	89 e5                	mov    %esp,%ebp
  80149f:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  8014a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8014a5:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  8014a8:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8014ac:	76 63                	jbe    801511 <memset+0x75>
		uint64 data_block = c;
  8014ae:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014b1:	99                   	cltd   
  8014b2:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8014b5:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  8014b8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8014bb:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8014be:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  8014c2:	c1 e0 08             	shl    $0x8,%eax
  8014c5:	09 45 f0             	or     %eax,-0x10(%ebp)
  8014c8:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  8014cb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8014ce:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8014d1:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  8014d5:	c1 e0 10             	shl    $0x10,%eax
  8014d8:	09 45 f0             	or     %eax,-0x10(%ebp)
  8014db:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  8014de:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8014e1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8014e4:	89 c2                	mov    %eax,%edx
  8014e6:	b8 00 00 00 00       	mov    $0x0,%eax
  8014eb:	09 45 f0             	or     %eax,-0x10(%ebp)
  8014ee:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  8014f1:	eb 18                	jmp    80150b <memset+0x6f>
			*p64++ = data_block, n -= 8;
  8014f3:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8014f6:	8d 41 08             	lea    0x8(%ecx),%eax
  8014f9:	89 45 fc             	mov    %eax,-0x4(%ebp)
  8014fc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8014ff:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801502:	89 01                	mov    %eax,(%ecx)
  801504:	89 51 04             	mov    %edx,0x4(%ecx)
  801507:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  80150b:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80150f:	77 e2                	ja     8014f3 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  801511:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801515:	74 23                	je     80153a <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  801517:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80151a:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  80151d:	eb 0e                	jmp    80152d <memset+0x91>
			*p8++ = (uint8)c;
  80151f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801522:	8d 50 01             	lea    0x1(%eax),%edx
  801525:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801528:	8b 55 0c             	mov    0xc(%ebp),%edx
  80152b:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  80152d:	8b 45 10             	mov    0x10(%ebp),%eax
  801530:	8d 50 ff             	lea    -0x1(%eax),%edx
  801533:	89 55 10             	mov    %edx,0x10(%ebp)
  801536:	85 c0                	test   %eax,%eax
  801538:	75 e5                	jne    80151f <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  80153a:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80153d:	c9                   	leave  
  80153e:	c3                   	ret    

0080153f <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  80153f:	55                   	push   %ebp
  801540:	89 e5                	mov    %esp,%ebp
  801542:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  801545:	8b 45 0c             	mov    0xc(%ebp),%eax
  801548:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  80154b:	8b 45 08             	mov    0x8(%ebp),%eax
  80154e:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  801551:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801555:	76 24                	jbe    80157b <memcpy+0x3c>
		while(n >= 8){
  801557:	eb 1c                	jmp    801575 <memcpy+0x36>
			*d64 = *s64;
  801559:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80155c:	8b 50 04             	mov    0x4(%eax),%edx
  80155f:	8b 00                	mov    (%eax),%eax
  801561:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801564:	89 01                	mov    %eax,(%ecx)
  801566:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  801569:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  80156d:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  801571:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  801575:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801579:	77 de                	ja     801559 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  80157b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80157f:	74 31                	je     8015b2 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  801581:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801584:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  801587:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80158a:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  80158d:	eb 16                	jmp    8015a5 <memcpy+0x66>
			*d8++ = *s8++;
  80158f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801592:	8d 50 01             	lea    0x1(%eax),%edx
  801595:	89 55 f0             	mov    %edx,-0x10(%ebp)
  801598:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80159b:	8d 4a 01             	lea    0x1(%edx),%ecx
  80159e:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  8015a1:	8a 12                	mov    (%edx),%dl
  8015a3:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  8015a5:	8b 45 10             	mov    0x10(%ebp),%eax
  8015a8:	8d 50 ff             	lea    -0x1(%eax),%edx
  8015ab:	89 55 10             	mov    %edx,0x10(%ebp)
  8015ae:	85 c0                	test   %eax,%eax
  8015b0:	75 dd                	jne    80158f <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  8015b2:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8015b5:	c9                   	leave  
  8015b6:	c3                   	ret    

008015b7 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  8015b7:	55                   	push   %ebp
  8015b8:	89 e5                	mov    %esp,%ebp
  8015ba:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  8015bd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015c0:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  8015c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8015c6:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  8015c9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8015cc:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8015cf:	73 50                	jae    801621 <memmove+0x6a>
  8015d1:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8015d4:	8b 45 10             	mov    0x10(%ebp),%eax
  8015d7:	01 d0                	add    %edx,%eax
  8015d9:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8015dc:	76 43                	jbe    801621 <memmove+0x6a>
		s += n;
  8015de:	8b 45 10             	mov    0x10(%ebp),%eax
  8015e1:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  8015e4:	8b 45 10             	mov    0x10(%ebp),%eax
  8015e7:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  8015ea:	eb 10                	jmp    8015fc <memmove+0x45>
			*--d = *--s;
  8015ec:	ff 4d f8             	decl   -0x8(%ebp)
  8015ef:	ff 4d fc             	decl   -0x4(%ebp)
  8015f2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8015f5:	8a 10                	mov    (%eax),%dl
  8015f7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8015fa:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8015fc:	8b 45 10             	mov    0x10(%ebp),%eax
  8015ff:	8d 50 ff             	lea    -0x1(%eax),%edx
  801602:	89 55 10             	mov    %edx,0x10(%ebp)
  801605:	85 c0                	test   %eax,%eax
  801607:	75 e3                	jne    8015ec <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  801609:	eb 23                	jmp    80162e <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  80160b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80160e:	8d 50 01             	lea    0x1(%eax),%edx
  801611:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801614:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801617:	8d 4a 01             	lea    0x1(%edx),%ecx
  80161a:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  80161d:	8a 12                	mov    (%edx),%dl
  80161f:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  801621:	8b 45 10             	mov    0x10(%ebp),%eax
  801624:	8d 50 ff             	lea    -0x1(%eax),%edx
  801627:	89 55 10             	mov    %edx,0x10(%ebp)
  80162a:	85 c0                	test   %eax,%eax
  80162c:	75 dd                	jne    80160b <memmove+0x54>
			*d++ = *s++;

	return dst;
  80162e:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801631:	c9                   	leave  
  801632:	c3                   	ret    

00801633 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801633:	55                   	push   %ebp
  801634:	89 e5                	mov    %esp,%ebp
  801636:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  801639:	8b 45 08             	mov    0x8(%ebp),%eax
  80163c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  80163f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801642:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  801645:	eb 2a                	jmp    801671 <memcmp+0x3e>
		if (*s1 != *s2)
  801647:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80164a:	8a 10                	mov    (%eax),%dl
  80164c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80164f:	8a 00                	mov    (%eax),%al
  801651:	38 c2                	cmp    %al,%dl
  801653:	74 16                	je     80166b <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  801655:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801658:	8a 00                	mov    (%eax),%al
  80165a:	0f b6 d0             	movzbl %al,%edx
  80165d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801660:	8a 00                	mov    (%eax),%al
  801662:	0f b6 c0             	movzbl %al,%eax
  801665:	29 c2                	sub    %eax,%edx
  801667:	89 d0                	mov    %edx,%eax
  801669:	eb 18                	jmp    801683 <memcmp+0x50>
		s1++, s2++;
  80166b:	ff 45 fc             	incl   -0x4(%ebp)
  80166e:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801671:	8b 45 10             	mov    0x10(%ebp),%eax
  801674:	8d 50 ff             	lea    -0x1(%eax),%edx
  801677:	89 55 10             	mov    %edx,0x10(%ebp)
  80167a:	85 c0                	test   %eax,%eax
  80167c:	75 c9                	jne    801647 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  80167e:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801683:	c9                   	leave  
  801684:	c3                   	ret    

00801685 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  801685:	55                   	push   %ebp
  801686:	89 e5                	mov    %esp,%ebp
  801688:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  80168b:	8b 55 08             	mov    0x8(%ebp),%edx
  80168e:	8b 45 10             	mov    0x10(%ebp),%eax
  801691:	01 d0                	add    %edx,%eax
  801693:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801696:	eb 15                	jmp    8016ad <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801698:	8b 45 08             	mov    0x8(%ebp),%eax
  80169b:	8a 00                	mov    (%eax),%al
  80169d:	0f b6 d0             	movzbl %al,%edx
  8016a0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016a3:	0f b6 c0             	movzbl %al,%eax
  8016a6:	39 c2                	cmp    %eax,%edx
  8016a8:	74 0d                	je     8016b7 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  8016aa:	ff 45 08             	incl   0x8(%ebp)
  8016ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8016b0:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8016b3:	72 e3                	jb     801698 <memfind+0x13>
  8016b5:	eb 01                	jmp    8016b8 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  8016b7:	90                   	nop
	return (void *) s;
  8016b8:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8016bb:	c9                   	leave  
  8016bc:	c3                   	ret    

008016bd <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  8016bd:	55                   	push   %ebp
  8016be:	89 e5                	mov    %esp,%ebp
  8016c0:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  8016c3:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  8016ca:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8016d1:	eb 03                	jmp    8016d6 <strtol+0x19>
		s++;
  8016d3:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8016d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8016d9:	8a 00                	mov    (%eax),%al
  8016db:	3c 20                	cmp    $0x20,%al
  8016dd:	74 f4                	je     8016d3 <strtol+0x16>
  8016df:	8b 45 08             	mov    0x8(%ebp),%eax
  8016e2:	8a 00                	mov    (%eax),%al
  8016e4:	3c 09                	cmp    $0x9,%al
  8016e6:	74 eb                	je     8016d3 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  8016e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8016eb:	8a 00                	mov    (%eax),%al
  8016ed:	3c 2b                	cmp    $0x2b,%al
  8016ef:	75 05                	jne    8016f6 <strtol+0x39>
		s++;
  8016f1:	ff 45 08             	incl   0x8(%ebp)
  8016f4:	eb 13                	jmp    801709 <strtol+0x4c>
	else if (*s == '-')
  8016f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8016f9:	8a 00                	mov    (%eax),%al
  8016fb:	3c 2d                	cmp    $0x2d,%al
  8016fd:	75 0a                	jne    801709 <strtol+0x4c>
		s++, neg = 1;
  8016ff:	ff 45 08             	incl   0x8(%ebp)
  801702:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801709:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80170d:	74 06                	je     801715 <strtol+0x58>
  80170f:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801713:	75 20                	jne    801735 <strtol+0x78>
  801715:	8b 45 08             	mov    0x8(%ebp),%eax
  801718:	8a 00                	mov    (%eax),%al
  80171a:	3c 30                	cmp    $0x30,%al
  80171c:	75 17                	jne    801735 <strtol+0x78>
  80171e:	8b 45 08             	mov    0x8(%ebp),%eax
  801721:	40                   	inc    %eax
  801722:	8a 00                	mov    (%eax),%al
  801724:	3c 78                	cmp    $0x78,%al
  801726:	75 0d                	jne    801735 <strtol+0x78>
		s += 2, base = 16;
  801728:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  80172c:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801733:	eb 28                	jmp    80175d <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801735:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801739:	75 15                	jne    801750 <strtol+0x93>
  80173b:	8b 45 08             	mov    0x8(%ebp),%eax
  80173e:	8a 00                	mov    (%eax),%al
  801740:	3c 30                	cmp    $0x30,%al
  801742:	75 0c                	jne    801750 <strtol+0x93>
		s++, base = 8;
  801744:	ff 45 08             	incl   0x8(%ebp)
  801747:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  80174e:	eb 0d                	jmp    80175d <strtol+0xa0>
	else if (base == 0)
  801750:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801754:	75 07                	jne    80175d <strtol+0xa0>
		base = 10;
  801756:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  80175d:	8b 45 08             	mov    0x8(%ebp),%eax
  801760:	8a 00                	mov    (%eax),%al
  801762:	3c 2f                	cmp    $0x2f,%al
  801764:	7e 19                	jle    80177f <strtol+0xc2>
  801766:	8b 45 08             	mov    0x8(%ebp),%eax
  801769:	8a 00                	mov    (%eax),%al
  80176b:	3c 39                	cmp    $0x39,%al
  80176d:	7f 10                	jg     80177f <strtol+0xc2>
			dig = *s - '0';
  80176f:	8b 45 08             	mov    0x8(%ebp),%eax
  801772:	8a 00                	mov    (%eax),%al
  801774:	0f be c0             	movsbl %al,%eax
  801777:	83 e8 30             	sub    $0x30,%eax
  80177a:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80177d:	eb 42                	jmp    8017c1 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  80177f:	8b 45 08             	mov    0x8(%ebp),%eax
  801782:	8a 00                	mov    (%eax),%al
  801784:	3c 60                	cmp    $0x60,%al
  801786:	7e 19                	jle    8017a1 <strtol+0xe4>
  801788:	8b 45 08             	mov    0x8(%ebp),%eax
  80178b:	8a 00                	mov    (%eax),%al
  80178d:	3c 7a                	cmp    $0x7a,%al
  80178f:	7f 10                	jg     8017a1 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801791:	8b 45 08             	mov    0x8(%ebp),%eax
  801794:	8a 00                	mov    (%eax),%al
  801796:	0f be c0             	movsbl %al,%eax
  801799:	83 e8 57             	sub    $0x57,%eax
  80179c:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80179f:	eb 20                	jmp    8017c1 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  8017a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8017a4:	8a 00                	mov    (%eax),%al
  8017a6:	3c 40                	cmp    $0x40,%al
  8017a8:	7e 39                	jle    8017e3 <strtol+0x126>
  8017aa:	8b 45 08             	mov    0x8(%ebp),%eax
  8017ad:	8a 00                	mov    (%eax),%al
  8017af:	3c 5a                	cmp    $0x5a,%al
  8017b1:	7f 30                	jg     8017e3 <strtol+0x126>
			dig = *s - 'A' + 10;
  8017b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8017b6:	8a 00                	mov    (%eax),%al
  8017b8:	0f be c0             	movsbl %al,%eax
  8017bb:	83 e8 37             	sub    $0x37,%eax
  8017be:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  8017c1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8017c4:	3b 45 10             	cmp    0x10(%ebp),%eax
  8017c7:	7d 19                	jge    8017e2 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  8017c9:	ff 45 08             	incl   0x8(%ebp)
  8017cc:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8017cf:	0f af 45 10          	imul   0x10(%ebp),%eax
  8017d3:	89 c2                	mov    %eax,%edx
  8017d5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8017d8:	01 d0                	add    %edx,%eax
  8017da:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  8017dd:	e9 7b ff ff ff       	jmp    80175d <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  8017e2:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  8017e3:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8017e7:	74 08                	je     8017f1 <strtol+0x134>
		*endptr = (char *) s;
  8017e9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017ec:	8b 55 08             	mov    0x8(%ebp),%edx
  8017ef:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  8017f1:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8017f5:	74 07                	je     8017fe <strtol+0x141>
  8017f7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8017fa:	f7 d8                	neg    %eax
  8017fc:	eb 03                	jmp    801801 <strtol+0x144>
  8017fe:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801801:	c9                   	leave  
  801802:	c3                   	ret    

00801803 <ltostr>:

void
ltostr(long value, char *str)
{
  801803:	55                   	push   %ebp
  801804:	89 e5                	mov    %esp,%ebp
  801806:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801809:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801810:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801817:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80181b:	79 13                	jns    801830 <ltostr+0x2d>
	{
		neg = 1;
  80181d:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801824:	8b 45 0c             	mov    0xc(%ebp),%eax
  801827:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  80182a:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  80182d:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801830:	8b 45 08             	mov    0x8(%ebp),%eax
  801833:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801838:	99                   	cltd   
  801839:	f7 f9                	idiv   %ecx
  80183b:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  80183e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801841:	8d 50 01             	lea    0x1(%eax),%edx
  801844:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801847:	89 c2                	mov    %eax,%edx
  801849:	8b 45 0c             	mov    0xc(%ebp),%eax
  80184c:	01 d0                	add    %edx,%eax
  80184e:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801851:	83 c2 30             	add    $0x30,%edx
  801854:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801856:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801859:	b8 67 66 66 66       	mov    $0x66666667,%eax
  80185e:	f7 e9                	imul   %ecx
  801860:	c1 fa 02             	sar    $0x2,%edx
  801863:	89 c8                	mov    %ecx,%eax
  801865:	c1 f8 1f             	sar    $0x1f,%eax
  801868:	29 c2                	sub    %eax,%edx
  80186a:	89 d0                	mov    %edx,%eax
  80186c:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  80186f:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801873:	75 bb                	jne    801830 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801875:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  80187c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80187f:	48                   	dec    %eax
  801880:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801883:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801887:	74 3d                	je     8018c6 <ltostr+0xc3>
		start = 1 ;
  801889:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801890:	eb 34                	jmp    8018c6 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801892:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801895:	8b 45 0c             	mov    0xc(%ebp),%eax
  801898:	01 d0                	add    %edx,%eax
  80189a:	8a 00                	mov    (%eax),%al
  80189c:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  80189f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8018a2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018a5:	01 c2                	add    %eax,%edx
  8018a7:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8018aa:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018ad:	01 c8                	add    %ecx,%eax
  8018af:	8a 00                	mov    (%eax),%al
  8018b1:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  8018b3:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8018b6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018b9:	01 c2                	add    %eax,%edx
  8018bb:	8a 45 eb             	mov    -0x15(%ebp),%al
  8018be:	88 02                	mov    %al,(%edx)
		start++ ;
  8018c0:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8018c3:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8018c6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8018c9:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8018cc:	7c c4                	jl     801892 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  8018ce:	8b 55 f8             	mov    -0x8(%ebp),%edx
  8018d1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018d4:	01 d0                	add    %edx,%eax
  8018d6:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  8018d9:	90                   	nop
  8018da:	c9                   	leave  
  8018db:	c3                   	ret    

008018dc <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  8018dc:	55                   	push   %ebp
  8018dd:	89 e5                	mov    %esp,%ebp
  8018df:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  8018e2:	ff 75 08             	pushl  0x8(%ebp)
  8018e5:	e8 c4 f9 ff ff       	call   8012ae <strlen>
  8018ea:	83 c4 04             	add    $0x4,%esp
  8018ed:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  8018f0:	ff 75 0c             	pushl  0xc(%ebp)
  8018f3:	e8 b6 f9 ff ff       	call   8012ae <strlen>
  8018f8:	83 c4 04             	add    $0x4,%esp
  8018fb:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  8018fe:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801905:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80190c:	eb 17                	jmp    801925 <strcconcat+0x49>
		final[s] = str1[s] ;
  80190e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801911:	8b 45 10             	mov    0x10(%ebp),%eax
  801914:	01 c2                	add    %eax,%edx
  801916:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801919:	8b 45 08             	mov    0x8(%ebp),%eax
  80191c:	01 c8                	add    %ecx,%eax
  80191e:	8a 00                	mov    (%eax),%al
  801920:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801922:	ff 45 fc             	incl   -0x4(%ebp)
  801925:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801928:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80192b:	7c e1                	jl     80190e <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  80192d:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801934:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  80193b:	eb 1f                	jmp    80195c <strcconcat+0x80>
		final[s++] = str2[i] ;
  80193d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801940:	8d 50 01             	lea    0x1(%eax),%edx
  801943:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801946:	89 c2                	mov    %eax,%edx
  801948:	8b 45 10             	mov    0x10(%ebp),%eax
  80194b:	01 c2                	add    %eax,%edx
  80194d:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801950:	8b 45 0c             	mov    0xc(%ebp),%eax
  801953:	01 c8                	add    %ecx,%eax
  801955:	8a 00                	mov    (%eax),%al
  801957:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801959:	ff 45 f8             	incl   -0x8(%ebp)
  80195c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80195f:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801962:	7c d9                	jl     80193d <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801964:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801967:	8b 45 10             	mov    0x10(%ebp),%eax
  80196a:	01 d0                	add    %edx,%eax
  80196c:	c6 00 00             	movb   $0x0,(%eax)
}
  80196f:	90                   	nop
  801970:	c9                   	leave  
  801971:	c3                   	ret    

00801972 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801972:	55                   	push   %ebp
  801973:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801975:	8b 45 14             	mov    0x14(%ebp),%eax
  801978:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  80197e:	8b 45 14             	mov    0x14(%ebp),%eax
  801981:	8b 00                	mov    (%eax),%eax
  801983:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80198a:	8b 45 10             	mov    0x10(%ebp),%eax
  80198d:	01 d0                	add    %edx,%eax
  80198f:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801995:	eb 0c                	jmp    8019a3 <strsplit+0x31>
			*string++ = 0;
  801997:	8b 45 08             	mov    0x8(%ebp),%eax
  80199a:	8d 50 01             	lea    0x1(%eax),%edx
  80199d:	89 55 08             	mov    %edx,0x8(%ebp)
  8019a0:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8019a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8019a6:	8a 00                	mov    (%eax),%al
  8019a8:	84 c0                	test   %al,%al
  8019aa:	74 18                	je     8019c4 <strsplit+0x52>
  8019ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8019af:	8a 00                	mov    (%eax),%al
  8019b1:	0f be c0             	movsbl %al,%eax
  8019b4:	50                   	push   %eax
  8019b5:	ff 75 0c             	pushl  0xc(%ebp)
  8019b8:	e8 83 fa ff ff       	call   801440 <strchr>
  8019bd:	83 c4 08             	add    $0x8,%esp
  8019c0:	85 c0                	test   %eax,%eax
  8019c2:	75 d3                	jne    801997 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  8019c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8019c7:	8a 00                	mov    (%eax),%al
  8019c9:	84 c0                	test   %al,%al
  8019cb:	74 5a                	je     801a27 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  8019cd:	8b 45 14             	mov    0x14(%ebp),%eax
  8019d0:	8b 00                	mov    (%eax),%eax
  8019d2:	83 f8 0f             	cmp    $0xf,%eax
  8019d5:	75 07                	jne    8019de <strsplit+0x6c>
		{
			return 0;
  8019d7:	b8 00 00 00 00       	mov    $0x0,%eax
  8019dc:	eb 66                	jmp    801a44 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  8019de:	8b 45 14             	mov    0x14(%ebp),%eax
  8019e1:	8b 00                	mov    (%eax),%eax
  8019e3:	8d 48 01             	lea    0x1(%eax),%ecx
  8019e6:	8b 55 14             	mov    0x14(%ebp),%edx
  8019e9:	89 0a                	mov    %ecx,(%edx)
  8019eb:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8019f2:	8b 45 10             	mov    0x10(%ebp),%eax
  8019f5:	01 c2                	add    %eax,%edx
  8019f7:	8b 45 08             	mov    0x8(%ebp),%eax
  8019fa:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  8019fc:	eb 03                	jmp    801a01 <strsplit+0x8f>
			string++;
  8019fe:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801a01:	8b 45 08             	mov    0x8(%ebp),%eax
  801a04:	8a 00                	mov    (%eax),%al
  801a06:	84 c0                	test   %al,%al
  801a08:	74 8b                	je     801995 <strsplit+0x23>
  801a0a:	8b 45 08             	mov    0x8(%ebp),%eax
  801a0d:	8a 00                	mov    (%eax),%al
  801a0f:	0f be c0             	movsbl %al,%eax
  801a12:	50                   	push   %eax
  801a13:	ff 75 0c             	pushl  0xc(%ebp)
  801a16:	e8 25 fa ff ff       	call   801440 <strchr>
  801a1b:	83 c4 08             	add    $0x8,%esp
  801a1e:	85 c0                	test   %eax,%eax
  801a20:	74 dc                	je     8019fe <strsplit+0x8c>
			string++;
	}
  801a22:	e9 6e ff ff ff       	jmp    801995 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801a27:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801a28:	8b 45 14             	mov    0x14(%ebp),%eax
  801a2b:	8b 00                	mov    (%eax),%eax
  801a2d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801a34:	8b 45 10             	mov    0x10(%ebp),%eax
  801a37:	01 d0                	add    %edx,%eax
  801a39:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801a3f:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801a44:	c9                   	leave  
  801a45:	c3                   	ret    

00801a46 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801a46:	55                   	push   %ebp
  801a47:	89 e5                	mov    %esp,%ebp
  801a49:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801a4c:	8b 45 08             	mov    0x8(%ebp),%eax
  801a4f:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801a52:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801a59:	eb 4a                	jmp    801aa5 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801a5b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801a5e:	8b 45 08             	mov    0x8(%ebp),%eax
  801a61:	01 c2                	add    %eax,%edx
  801a63:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801a66:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a69:	01 c8                	add    %ecx,%eax
  801a6b:	8a 00                	mov    (%eax),%al
  801a6d:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801a6f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801a72:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a75:	01 d0                	add    %edx,%eax
  801a77:	8a 00                	mov    (%eax),%al
  801a79:	3c 40                	cmp    $0x40,%al
  801a7b:	7e 25                	jle    801aa2 <str2lower+0x5c>
  801a7d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801a80:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a83:	01 d0                	add    %edx,%eax
  801a85:	8a 00                	mov    (%eax),%al
  801a87:	3c 5a                	cmp    $0x5a,%al
  801a89:	7f 17                	jg     801aa2 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801a8b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801a8e:	8b 45 08             	mov    0x8(%ebp),%eax
  801a91:	01 d0                	add    %edx,%eax
  801a93:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801a96:	8b 55 08             	mov    0x8(%ebp),%edx
  801a99:	01 ca                	add    %ecx,%edx
  801a9b:	8a 12                	mov    (%edx),%dl
  801a9d:	83 c2 20             	add    $0x20,%edx
  801aa0:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801aa2:	ff 45 fc             	incl   -0x4(%ebp)
  801aa5:	ff 75 0c             	pushl  0xc(%ebp)
  801aa8:	e8 01 f8 ff ff       	call   8012ae <strlen>
  801aad:	83 c4 04             	add    $0x4,%esp
  801ab0:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801ab3:	7f a6                	jg     801a5b <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801ab5:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801ab8:	c9                   	leave  
  801ab9:	c3                   	ret    

00801aba <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  801aba:	55                   	push   %ebp
  801abb:	89 e5                	mov    %esp,%ebp
  801abd:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  801ac0:	a1 10 50 80 00       	mov    0x805010,%eax
  801ac5:	85 c0                	test   %eax,%eax
  801ac7:	74 2d                	je     801af6 <uheap_init+0x3c>
	{
		buddy_init();
  801ac9:	e8 e9 0d 00 00       	call   8028b7 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801ace:	e8 93 0c 00 00       	call   802766 <sys_get_uheap_strategy>
  801ad3:	a3 48 50 80 00       	mov    %eax,0x805048
		uheapPageAllocStart = USER_HEAP_START;
  801ad8:	c7 05 20 51 80 00 00 	movl   $0x80000000,0x805120
  801adf:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801ae2:	c7 05 4c 50 80 00 00 	movl   $0x80000000,0x80504c
  801ae9:	00 00 80 
		__firstTimeFlag = 0;
  801aec:	c7 05 10 50 80 00 00 	movl   $0x0,0x805010
  801af3:	00 00 00 
	}
}
  801af6:	90                   	nop
  801af7:	c9                   	leave  
  801af8:	c3                   	ret    

00801af9 <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  801af9:	55                   	push   %ebp
  801afa:	89 e5                	mov    %esp,%ebp
  801afc:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  801aff:	8b 45 08             	mov    0x8(%ebp),%eax
  801b02:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  801b05:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801b08:	05 00 00 00 80       	add    $0x80000000,%eax
  801b0d:	c1 e8 0c             	shr    $0xc,%eax
  801b10:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  801b13:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801b16:	c9                   	leave  
  801b17:	c3                   	ret    

00801b18 <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  801b18:	55                   	push   %ebp
  801b19:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  801b1b:	8b 45 08             	mov    0x8(%ebp),%eax
  801b1e:	05 00 00 08 00       	add    $0x80000,%eax
  801b23:	c1 e0 0c             	shl    $0xc,%eax
}
  801b26:	5d                   	pop    %ebp
  801b27:	c3                   	ret    

00801b28 <uremgap>:

void uremgap(uint32 curgap)
{
  801b28:	55                   	push   %ebp
  801b29:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  801b2b:	8b 45 08             	mov    0x8(%ebp),%eax
  801b2e:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801b35:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801b3a:	74 1d                	je     801b59 <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  801b3c:	8b 45 08             	mov    0x8(%ebp),%eax
  801b3f:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801b46:	8b 55 08             	mov    0x8(%ebp),%edx
  801b49:	8b 14 95 a0 51 98 00 	mov    0x9851a0(,%edx,4),%edx
  801b50:	89 14 85 a0 51 98 00 	mov    %edx,0x9851a0(,%eax,4)
  801b57:	eb 0f                	jmp    801b68 <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  801b59:	8b 45 08             	mov    0x8(%ebp),%eax
  801b5c:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  801b63:	a3 0c 50 80 00       	mov    %eax,0x80500c

    if (uprev[curgap] != UMAXXING)
  801b68:	8b 45 08             	mov    0x8(%ebp),%eax
  801b6b:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  801b72:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801b77:	74 1d                	je     801b96 <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  801b79:	8b 45 08             	mov    0x8(%ebp),%eax
  801b7c:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  801b83:	8b 55 08             	mov    0x8(%ebp),%edx
  801b86:	8b 14 95 80 51 90 00 	mov    0x905180(,%edx,4),%edx
  801b8d:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)
  801b94:	eb 0f                	jmp    801ba5 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  801b96:	8b 45 08             	mov    0x8(%ebp),%eax
  801b99:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801ba0:	a3 08 50 80 00       	mov    %eax,0x805008

    unext[curgap] = UMAXXING;
  801ba5:	8b 45 08             	mov    0x8(%ebp),%eax
  801ba8:	c7 04 85 80 51 90 00 	movl   $0xa0000000,0x905180(,%eax,4)
  801baf:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  801bb3:	8b 45 08             	mov    0x8(%ebp),%eax
  801bb6:	c7 04 85 a0 51 98 00 	movl   $0xa0000000,0x9851a0(,%eax,4)
  801bbd:	00 00 00 a0 
}
  801bc1:	90                   	nop
  801bc2:	5d                   	pop    %ebp
  801bc3:	c3                   	ret    

00801bc4 <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  801bc4:	55                   	push   %ebp
  801bc5:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  801bc7:	8b 45 0c             	mov    0xc(%ebp),%eax
  801bca:	8b 55 08             	mov    0x8(%ebp),%edx
  801bcd:	89 14 85 a0 51 98 00 	mov    %edx,0x9851a0(,%eax,4)

    if (idxafter == UMAXXING)
  801bd4:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  801bdb:	75 1a                	jne    801bf7 <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  801bdd:	8b 15 08 50 80 00    	mov    0x805008,%edx
  801be3:	8b 45 0c             	mov    0xc(%ebp),%eax
  801be6:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)
        UFirstGap = curgap;
  801bed:	8b 45 0c             	mov    0xc(%ebp),%eax
  801bf0:	a3 08 50 80 00       	mov    %eax,0x805008
  801bf5:	eb 21                	jmp    801c18 <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  801bf7:	8b 45 08             	mov    0x8(%ebp),%eax
  801bfa:	8b 14 85 80 51 90 00 	mov    0x905180(,%eax,4),%edx
  801c01:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c04:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)
        unext[idxafter] = curgap;
  801c0b:	8b 45 08             	mov    0x8(%ebp),%eax
  801c0e:	8b 55 0c             	mov    0xc(%ebp),%edx
  801c11:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  801c18:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c1b:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801c22:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801c27:	74 16                	je     801c3f <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  801c29:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c2c:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801c33:	8b 55 0c             	mov    0xc(%ebp),%edx
  801c36:	89 14 85 a0 51 98 00 	mov    %edx,0x9851a0(,%eax,4)
    else
        ULastGap = curgap;
}
  801c3d:	eb 08                	jmp    801c47 <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  801c3f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c42:	a3 0c 50 80 00       	mov    %eax,0x80500c
}
  801c47:	90                   	nop
  801c48:	5d                   	pop    %ebp
  801c49:	c3                   	ret    

00801c4a <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  801c4a:	55                   	push   %ebp
  801c4b:	89 e5                	mov    %esp,%ebp
  801c4d:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  801c50:	83 ec 0c             	sub    $0xc,%esp
  801c53:	68 00 10 00 00       	push   $0x1000
  801c58:	e8 7b 00 00 00       	call   801cd8 <malloc>
  801c5d:	83 c4 10             	add    $0x10,%esp
  801c60:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  801c63:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801c67:	75 07                	jne    801c70 <create_buddy_space+0x26>
  801c69:	b8 00 00 00 00       	mov    $0x0,%eax
  801c6e:	eb 22                	jmp    801c92 <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  801c70:	83 ec 0c             	sub    $0xc,%esp
  801c73:	ff 75 f4             	pushl  -0xc(%ebp)
  801c76:	e8 7e fe ff ff       	call   801af9 <ugetindex>
  801c7b:	83 c4 10             	add    $0x10,%esp
  801c7e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  801c81:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c84:	c7 04 85 c0 51 a0 00 	movl   $0x1,0xa051c0(,%eax,4)
  801c8b:	01 00 00 00 
	return va;
  801c8f:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801c92:	c9                   	leave  
  801c93:	c3                   	ret    

00801c94 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  801c94:	55                   	push   %ebp
  801c95:	89 e5                	mov    %esp,%ebp
  801c97:	83 ec 18             	sub    $0x18,%esp
	va = (void*)ROUNDDOWN((uint32)va, PAGE_SIZE);
  801c9a:	8b 45 08             	mov    0x8(%ebp),%eax
  801c9d:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801ca0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ca3:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801ca8:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 index = ugetindex(va);
  801cab:	ff 75 08             	pushl  0x8(%ebp)
  801cae:	e8 46 fe ff ff       	call   801af9 <ugetindex>
  801cb3:	83 c4 04             	add    $0x4,%esp
  801cb6:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 0;
  801cb9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801cbc:	c7 04 85 c0 51 a0 00 	movl   $0x0,0xa051c0(,%eax,4)
  801cc3:	00 00 00 00 
	free(va);
  801cc7:	83 ec 0c             	sub    $0xc,%esp
  801cca:	ff 75 08             	pushl  0x8(%ebp)
  801ccd:	e8 50 02 00 00       	call   801f22 <free>
  801cd2:	83 c4 10             	add    $0x10,%esp
}
  801cd5:	90                   	nop
  801cd6:	c9                   	leave  
  801cd7:	c3                   	ret    

00801cd8 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  801cd8:	55                   	push   %ebp
  801cd9:	89 e5                	mov    %esp,%ebp
  801cdb:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801cde:	e8 d7 fd ff ff       	call   801aba <uheap_init>
	if (size == 0) return NULL ;
  801ce3:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801ce7:	75 0a                	jne    801cf3 <malloc+0x1b>
  801ce9:	b8 00 00 00 00       	mov    $0x0,%eax
  801cee:	e9 2d 02 00 00       	jmp    801f20 <malloc+0x248>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  801cf3:	8b 45 08             	mov    0x8(%ebp),%eax
  801cf6:	83 c0 0a             	add    $0xa,%eax
  801cf9:	3d 00 08 00 00       	cmp    $0x800,%eax
  801cfe:	77 13                	ja     801d13 <malloc+0x3b>
  801d00:	83 ec 0c             	sub    $0xc,%esp
  801d03:	ff 75 08             	pushl  0x8(%ebp)
  801d06:	e8 66 0c 00 00       	call   802971 <alloc_block>
  801d0b:	83 c4 10             	add    $0x10,%esp
  801d0e:	e9 0d 02 00 00       	jmp    801f20 <malloc+0x248>
	size = ROUNDUP(size, PAGE_SIZE);
  801d13:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  801d1a:	8b 55 08             	mov    0x8(%ebp),%edx
  801d1d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801d20:	01 d0                	add    %edx,%eax
  801d22:	48                   	dec    %eax
  801d23:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801d26:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d29:	ba 00 00 00 00       	mov    $0x0,%edx
  801d2e:	f7 75 ec             	divl   -0x14(%ebp)
  801d31:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d34:	29 d0                	sub    %edx,%eax
  801d36:	89 45 08             	mov    %eax,0x8(%ebp)
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  801d39:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  801d40:	76 0a                	jbe    801d4c <malloc+0x74>
  801d42:	b8 00 00 00 00       	mov    $0x0,%eax
  801d47:	e9 d4 01 00 00       	jmp    801f20 <malloc+0x248>
	uint32 cur, mx = UMAXXING;
  801d4c:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801d53:	a1 08 50 80 00       	mov    0x805008,%eax
  801d58:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801d5b:	eb 4b                	jmp    801da8 <malloc+0xd0>
	{
		if(usz[cur] == size){
  801d5d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801d60:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801d67:	3b 45 08             	cmp    0x8(%ebp),%eax
  801d6a:	75 08                	jne    801d74 <malloc+0x9c>
			mx = cur;
  801d6c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801d6f:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  801d72:	eb 3d                	jmp    801db1 <malloc+0xd9>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  801d74:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801d7b:	74 18                	je     801d95 <malloc+0xbd>
  801d7d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d80:	8b 14 85 60 51 88 00 	mov    0x885160(,%eax,4),%edx
  801d87:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801d8a:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801d91:	39 c2                	cmp    %eax,%edx
  801d93:	73 06                	jae    801d9b <malloc+0xc3>
  801d95:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801d98:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	size = ROUNDUP(size, PAGE_SIZE);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801d9b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801d9e:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801da5:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801da8:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801daf:	75 ac                	jne    801d5d <malloc+0x85>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  801db1:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801db8:	0f 84 a3 00 00 00    	je     801e61 <malloc+0x189>
  801dbe:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801dc1:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801dc8:	3b 45 08             	cmp    0x8(%ebp),%eax
  801dcb:	0f 86 90 00 00 00    	jbe    801e61 <malloc+0x189>
		uint32 ret = ugetaddr(mx);
  801dd1:	83 ec 0c             	sub    $0xc,%esp
  801dd4:	ff 75 f0             	pushl  -0x10(%ebp)
  801dd7:	e8 3c fd ff ff       	call   801b18 <ugetaddr>
  801ddc:	83 c4 10             	add    $0x10,%esp
  801ddf:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  801de2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801de5:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801dec:	2b 45 08             	sub    0x8(%ebp),%eax
  801def:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  801df2:	8b 45 08             	mov    0x8(%ebp),%eax
  801df5:	c1 e8 0c             	shr    $0xc,%eax
  801df8:	89 c2                	mov    %eax,%edx
  801dfa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801dfd:	01 d0                	add    %edx,%eax
  801dff:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  801e02:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e05:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  801e0c:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  801e0f:	83 ec 0c             	sub    $0xc,%esp
  801e12:	ff 75 f0             	pushl  -0x10(%ebp)
  801e15:	e8 0e fd ff ff       	call   801b28 <uremgap>
  801e1a:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801e1d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e20:	8b 55 08             	mov    0x8(%ebp),%edx
  801e23:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
		usz[newadd] = newsz;
  801e2a:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801e2d:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801e30:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
		uaddgap(prv, newadd);
  801e37:	83 ec 08             	sub    $0x8,%esp
  801e3a:	ff 75 dc             	pushl  -0x24(%ebp)
  801e3d:	ff 75 d8             	pushl  -0x28(%ebp)
  801e40:	e8 7f fd ff ff       	call   801bc4 <uaddgap>
  801e45:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  801e48:	83 ec 08             	sub    $0x8,%esp
  801e4b:	ff 75 08             	pushl  0x8(%ebp)
  801e4e:	ff 75 e4             	pushl  -0x1c(%ebp)
  801e51:	e8 45 0a 00 00       	call   80289b <sys_allocate_user_mem>
  801e56:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801e59:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801e5c:	e9 bf 00 00 00       	jmp    801f20 <malloc+0x248>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  801e61:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801e68:	74 51                	je     801ebb <malloc+0x1e3>
  801e6a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e6d:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801e74:	3b 45 08             	cmp    0x8(%ebp),%eax
  801e77:	75 42                	jne    801ebb <malloc+0x1e3>
		uint32 ret = ugetaddr(mx);
  801e79:	83 ec 0c             	sub    $0xc,%esp
  801e7c:	ff 75 f0             	pushl  -0x10(%ebp)
  801e7f:	e8 94 fc ff ff       	call   801b18 <ugetaddr>
  801e84:	83 c4 10             	add    $0x10,%esp
  801e87:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  801e8a:	83 ec 0c             	sub    $0xc,%esp
  801e8d:	ff 75 f0             	pushl  -0x10(%ebp)
  801e90:	e8 93 fc ff ff       	call   801b28 <uremgap>
  801e95:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801e98:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e9b:	8b 55 08             	mov    0x8(%ebp),%edx
  801e9e:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
		sys_allocate_user_mem(ret, size);
  801ea5:	83 ec 08             	sub    $0x8,%esp
  801ea8:	ff 75 08             	pushl  0x8(%ebp)
  801eab:	ff 75 d4             	pushl  -0x2c(%ebp)
  801eae:	e8 e8 09 00 00       	call   80289b <sys_allocate_user_mem>
  801eb3:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801eb6:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801eb9:	eb 65                	jmp    801f20 <malloc+0x248>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  801ebb:	a1 4c 50 80 00       	mov    0x80504c,%eax
  801ec0:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801ec5:	29 c2                	sub    %eax,%edx
  801ec7:	89 d0                	mov    %edx,%eax
  801ec9:	3b 45 08             	cmp    0x8(%ebp),%eax
  801ecc:	73 07                	jae    801ed5 <malloc+0x1fd>
  801ece:	b8 00 00 00 00       	mov    $0x0,%eax
  801ed3:	eb 4b                	jmp    801f20 <malloc+0x248>
		uint32 ret = uheapPageAllocBreak;
  801ed5:	a1 4c 50 80 00       	mov    0x80504c,%eax
  801eda:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  801edd:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801ee0:	83 ec 0c             	sub    $0xc,%esp
  801ee3:	50                   	push   %eax
  801ee4:	e8 10 fc ff ff       	call   801af9 <ugetindex>
  801ee9:	83 c4 10             	add    $0x10,%esp
  801eec:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  801eef:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801ef2:	8b 55 08             	mov    0x8(%ebp),%edx
  801ef5:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
		uheapPageAllocBreak += size;
  801efc:	8b 15 4c 50 80 00    	mov    0x80504c,%edx
  801f02:	8b 45 08             	mov    0x8(%ebp),%eax
  801f05:	01 d0                	add    %edx,%eax
  801f07:	a3 4c 50 80 00       	mov    %eax,0x80504c
		sys_allocate_user_mem(ret, size);
  801f0c:	83 ec 08             	sub    $0x8,%esp
  801f0f:	ff 75 08             	pushl  0x8(%ebp)
  801f12:	ff 75 d0             	pushl  -0x30(%ebp)
  801f15:	e8 81 09 00 00       	call   80289b <sys_allocate_user_mem>
  801f1a:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801f1d:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  801f20:	c9                   	leave  
  801f21:	c3                   	ret    

00801f22 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  801f22:	55                   	push   %ebp
  801f23:	89 e5                	mov    %esp,%ebp
  801f25:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  801f28:	8b 45 08             	mov    0x8(%ebp),%eax
  801f2b:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801f2e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801f31:	85 c0                	test   %eax,%eax
  801f33:	0f 89 fd 01 00 00    	jns    802136 <free+0x214>
  801f39:	a1 4c 50 80 00       	mov    0x80504c,%eax
  801f3e:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  801f41:	0f 83 ef 01 00 00    	jae    802136 <free+0x214>
  801f47:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801f4b:	0f 84 e5 01 00 00    	je     802136 <free+0x214>
	uint32 index = ugetindex((void*)va);
  801f51:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801f54:	50                   	push   %eax
  801f55:	e8 9f fb ff ff       	call   801af9 <ugetindex>
  801f5a:	83 c4 04             	add    $0x4,%esp
  801f5d:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  801f60:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801f63:	8b 04 85 c0 51 a0 00 	mov    0xa051c0(,%eax,4),%eax
  801f6a:	85 c0                	test   %eax,%eax
  801f6c:	74 13                	je     801f81 <free+0x5f>
		free_block(virtual_address);
  801f6e:	83 ec 0c             	sub    $0xc,%esp
  801f71:	ff 75 08             	pushl  0x8(%ebp)
  801f74:	e8 ae 0e 00 00       	call   802e27 <free_block>
  801f79:	83 c4 10             	add    $0x10,%esp
		return;
  801f7c:	e9 b9 01 00 00       	jmp    80213a <free+0x218>
	}
	uint32 size = usz[index];
  801f81:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801f84:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801f8b:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  801f8e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801f91:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  801f94:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801f9b:	a1 08 50 80 00       	mov    0x805008,%eax
  801fa0:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801fa3:	eb 1b                	jmp    801fc0 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  801fa5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801fa8:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801fab:	73 1e                	jae    801fcb <free+0xa9>
  801fad:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801fb0:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801fb3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801fb6:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801fbd:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801fc0:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801fc7:	75 dc                	jne    801fa5 <free+0x83>
  801fc9:	eb 01                	jmp    801fcc <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  801fcb:	90                   	nop
	}
	uaddgap(insertidx, cur);
  801fcc:	83 ec 08             	sub    $0x8,%esp
  801fcf:	ff 75 e0             	pushl  -0x20(%ebp)
  801fd2:	ff 75 f0             	pushl  -0x10(%ebp)
  801fd5:	e8 ea fb ff ff       	call   801bc4 <uaddgap>
  801fda:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  801fdd:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801fe0:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801fe7:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  801fea:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801fed:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  801ff4:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  801ff7:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  801ffe:	74 55                	je     802055 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  802000:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802003:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  80200a:	c1 e8 0c             	shr    $0xc,%eax
  80200d:	89 c2                	mov    %eax,%edx
  80200f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802012:	01 d0                	add    %edx,%eax
  802014:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  802017:	75 3c                	jne    802055 <free+0x133>
			usz[cur] += usz[nxt];
  802019:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80201c:	8b 14 85 60 51 88 00 	mov    0x885160(,%eax,4),%edx
  802023:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802026:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  80202d:	01 c2                	add    %eax,%edx
  80202f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802032:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
			usz[nxt] = 0;
  802039:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80203c:	c7 04 85 60 51 88 00 	movl   $0x0,0x885160(,%eax,4)
  802043:	00 00 00 00 
			uremgap(nxt);
  802047:	83 ec 0c             	sub    $0xc,%esp
  80204a:	ff 75 dc             	pushl  -0x24(%ebp)
  80204d:	e8 d6 fa ff ff       	call   801b28 <uremgap>
  802052:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  802055:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  80205c:	74 5b                	je     8020b9 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  80205e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802061:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  802068:	c1 e8 0c             	shr    $0xc,%eax
  80206b:	89 c2                	mov    %eax,%edx
  80206d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802070:	01 d0                	add    %edx,%eax
  802072:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802075:	75 42                	jne    8020b9 <free+0x197>
			usz[prv] += usz[cur];
  802077:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80207a:	8b 14 85 60 51 88 00 	mov    0x885160(,%eax,4),%edx
  802081:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802084:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  80208b:	01 c2                	add    %eax,%edx
  80208d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802090:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
			usz[cur] = 0;
  802097:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80209a:	c7 04 85 60 51 88 00 	movl   $0x0,0x885160(,%eax,4)
  8020a1:	00 00 00 00 
			uremgap(cur);
  8020a5:	83 ec 0c             	sub    $0xc,%esp
  8020a8:	ff 75 e0             	pushl  -0x20(%ebp)
  8020ab:	e8 78 fa ff ff       	call   801b28 <uremgap>
  8020b0:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  8020b3:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8020b6:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  8020b9:	83 ec 08             	sub    $0x8,%esp
  8020bc:	ff 75 e4             	pushl  -0x1c(%ebp)
  8020bf:	ff 75 ec             	pushl  -0x14(%ebp)
  8020c2:	e8 b8 07 00 00       	call   80287f <sys_free_user_mem>
  8020c7:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  8020ca:	eb 5c                	jmp    802128 <free+0x206>
		uint32 tmp = ULastGap;
  8020cc:	a1 0c 50 80 00       	mov    0x80500c,%eax
  8020d1:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  8020d4:	83 ec 0c             	sub    $0xc,%esp
  8020d7:	ff 75 d4             	pushl  -0x2c(%ebp)
  8020da:	e8 39 fa ff ff       	call   801b18 <ugetaddr>
  8020df:	83 c4 10             	add    $0x10,%esp
  8020e2:	89 c2                	mov    %eax,%edx
  8020e4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8020e7:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  8020ee:	01 c2                	add    %eax,%edx
  8020f0:	a1 4c 50 80 00       	mov    0x80504c,%eax
  8020f5:	39 c2                	cmp    %eax,%edx
  8020f7:	75 40                	jne    802139 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  8020f9:	83 ec 0c             	sub    $0xc,%esp
  8020fc:	ff 75 d4             	pushl  -0x2c(%ebp)
  8020ff:	e8 14 fa ff ff       	call   801b18 <ugetaddr>
  802104:	83 c4 10             	add    $0x10,%esp
  802107:	a3 4c 50 80 00       	mov    %eax,0x80504c
		uremgap(tmp);
  80210c:	83 ec 0c             	sub    $0xc,%esp
  80210f:	ff 75 d4             	pushl  -0x2c(%ebp)
  802112:	e8 11 fa ff ff       	call   801b28 <uremgap>
  802117:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  80211a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80211d:	c7 04 85 60 51 88 00 	movl   $0x0,0x885160(,%eax,4)
  802124:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  802128:	a1 0c 50 80 00       	mov    0x80500c,%eax
  80212d:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  802132:	75 98                	jne    8020cc <free+0x1aa>
  802134:	eb 04                	jmp    80213a <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  802136:	90                   	nop
  802137:	eb 01                	jmp    80213a <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  802139:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  80213a:	c9                   	leave  
  80213b:	c3                   	ret    

0080213c <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  80213c:	55                   	push   %ebp
  80213d:	89 e5                	mov    %esp,%ebp
  80213f:	83 ec 38             	sub    $0x38,%esp
  802142:	8b 45 10             	mov    0x10(%ebp),%eax
  802145:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802148:	e8 6d f9 ff ff       	call   801aba <uheap_init>
	if (size == 0) return NULL ;
  80214d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802151:	75 0a                	jne    80215d <smalloc+0x21>
  802153:	b8 00 00 00 00       	mov    $0x0,%eax
  802158:	e9 93 00 00 00       	jmp    8021f0 <smalloc+0xb4>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  80215d:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  802164:	8b 55 0c             	mov    0xc(%ebp),%edx
  802167:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80216a:	01 d0                	add    %edx,%eax
  80216c:	48                   	dec    %eax
  80216d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802170:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802173:	ba 00 00 00 00       	mov    $0x0,%edx
  802178:	f7 75 f4             	divl   -0xc(%ebp)
  80217b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80217e:	29 d0                	sub    %edx,%eax
  802180:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  802183:	83 ec 0c             	sub    $0xc,%esp
  802186:	ff 75 ec             	pushl  -0x14(%ebp)
  802189:	e8 4a fb ff ff       	call   801cd8 <malloc>
  80218e:	83 c4 10             	add    $0x10,%esp
  802191:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  802194:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802198:	75 07                	jne    8021a1 <smalloc+0x65>
  80219a:	b8 00 00 00 00       	mov    $0x0,%eax
  80219f:	eb 4f                	jmp    8021f0 <smalloc+0xb4>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  8021a1:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  8021a5:	ff 75 e8             	pushl  -0x18(%ebp)
  8021a8:	50                   	push   %eax
  8021a9:	ff 75 0c             	pushl  0xc(%ebp)
  8021ac:	ff 75 08             	pushl  0x8(%ebp)
  8021af:	e8 87 03 00 00       	call   80253b <sys_create_shared_object>
  8021b4:	83 c4 10             	add    $0x10,%esp
  8021b7:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret<=0){
  8021ba:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8021be:	7f 15                	jg     8021d5 <smalloc+0x99>
		free(va);
  8021c0:	83 ec 0c             	sub    $0xc,%esp
  8021c3:	ff 75 e8             	pushl  -0x18(%ebp)
  8021c6:	e8 57 fd ff ff       	call   801f22 <free>
  8021cb:	83 c4 10             	add    $0x10,%esp
		return NULL;
  8021ce:	b8 00 00 00 00       	mov    $0x0,%eax
  8021d3:	eb 1b                	jmp    8021f0 <smalloc+0xb4>
	}
	Shared_ID[ugetindex(va)]=ret;
  8021d5:	83 ec 0c             	sub    $0xc,%esp
  8021d8:	ff 75 e8             	pushl  -0x18(%ebp)
  8021db:	e8 19 f9 ff ff       	call   801af9 <ugetindex>
  8021e0:	83 c4 10             	add    $0x10,%esp
  8021e3:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8021e6:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
	return va;
  8021ed:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  8021f0:	c9                   	leave  
  8021f1:	c3                   	ret    

008021f2 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  8021f2:	55                   	push   %ebp
  8021f3:	89 e5                	mov    %esp,%ebp
  8021f5:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8021f8:	e8 bd f8 ff ff       	call   801aba <uheap_init>
	//==============================================================
	int size = 0;
  8021fd:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int id = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  802204:	8b 45 08             	mov    0x8(%ebp),%eax
  802207:	83 ec 04             	sub    $0x4,%esp
  80220a:	8d 55 e0             	lea    -0x20(%ebp),%edx
  80220d:	52                   	push   %edx
  80220e:	ff 75 0c             	pushl  0xc(%ebp)
  802211:	50                   	push   %eax
  802212:	e8 4e 03 00 00       	call   802565 <sys_get_share_info>
  802217:	83 c4 10             	add    $0x10,%esp
  80221a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(id<=0) return NULL;
  80221d:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802221:	7f 0a                	jg     80222d <sget+0x3b>
  802223:	b8 00 00 00 00       	mov    $0x0,%eax
  802228:	e9 91 00 00 00       	jmp    8022be <sget+0xcc>
	size = ROUNDUP(size, PAGE_SIZE);
  80222d:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  802234:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802237:	89 c2                	mov    %eax,%edx
  802239:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80223c:	01 d0                	add    %edx,%eax
  80223e:	48                   	dec    %eax
  80223f:	89 45 ec             	mov    %eax,-0x14(%ebp)
  802242:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802245:	ba 00 00 00 00       	mov    $0x0,%edx
  80224a:	f7 75 f0             	divl   -0x10(%ebp)
  80224d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802250:	29 d0                	sub    %edx,%eax
  802252:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  802255:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802258:	83 ec 0c             	sub    $0xc,%esp
  80225b:	50                   	push   %eax
  80225c:	e8 77 fa ff ff       	call   801cd8 <malloc>
  802261:	83 c4 10             	add    $0x10,%esp
  802264:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  802267:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80226b:	75 07                	jne    802274 <sget+0x82>
  80226d:	b8 00 00 00 00       	mov    $0x0,%eax
  802272:	eb 4a                	jmp    8022be <sget+0xcc>
	int ret = sys_get_shared_object(id, va);
  802274:	83 ec 08             	sub    $0x8,%esp
  802277:	ff 75 e8             	pushl  -0x18(%ebp)
  80227a:	ff 75 f4             	pushl  -0xc(%ebp)
  80227d:	e8 01 03 00 00       	call   802583 <sys_get_shared_object>
  802282:	83 c4 10             	add    $0x10,%esp
  802285:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret){
  802288:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80228c:	74 15                	je     8022a3 <sget+0xb1>
		free(va);
  80228e:	83 ec 0c             	sub    $0xc,%esp
  802291:	ff 75 e8             	pushl  -0x18(%ebp)
  802294:	e8 89 fc ff ff       	call   801f22 <free>
  802299:	83 c4 10             	add    $0x10,%esp
		return NULL;
  80229c:	b8 00 00 00 00       	mov    $0x0,%eax
  8022a1:	eb 1b                	jmp    8022be <sget+0xcc>
	}
	Shared_ID[ugetindex(va)]=id;
  8022a3:	83 ec 0c             	sub    $0xc,%esp
  8022a6:	ff 75 e8             	pushl  -0x18(%ebp)
  8022a9:	e8 4b f8 ff ff       	call   801af9 <ugetindex>
  8022ae:	83 c4 10             	add    $0x10,%esp
  8022b1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8022b4:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
	return va;
  8022bb:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  8022be:	c9                   	leave  
  8022bf:	c3                   	ret    

008022c0 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  8022c0:	55                   	push   %ebp
  8022c1:	89 e5                	mov    %esp,%ebp
  8022c3:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
  8022c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8022c9:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  8022cc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022cf:	85 c0                	test   %eax,%eax
  8022d1:	79 6b                	jns    80233e <sfree+0x7e>
  8022d3:	a1 4c 50 80 00       	mov    0x80504c,%eax
  8022d8:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  8022db:	73 61                	jae    80233e <sfree+0x7e>
  8022dd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022e0:	25 ff 0f 00 00       	and    $0xfff,%eax
  8022e5:	85 c0                	test   %eax,%eax
  8022e7:	75 55                	jne    80233e <sfree+0x7e>
	uint32 i = ugetindex(virtual_address);
  8022e9:	ff 75 08             	pushl  0x8(%ebp)
  8022ec:	e8 08 f8 ff ff       	call   801af9 <ugetindex>
  8022f1:	83 c4 04             	add    $0x4,%esp
  8022f4:	89 45 f0             	mov    %eax,-0x10(%ebp)
	uint32 id = Shared_ID[i];
  8022f7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8022fa:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  802301:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  802304:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  802308:	74 37                	je     802341 <sfree+0x81>
  80230a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80230d:	83 ec 08             	sub    $0x8,%esp
  802310:	ff 75 08             	pushl  0x8(%ebp)
  802313:	50                   	push   %eax
  802314:	e8 87 02 00 00       	call   8025a0 <sys_delete_shared_object>
  802319:	83 c4 10             	add    $0x10,%esp
  80231c:	85 c0                	test   %eax,%eax
  80231e:	75 21                	jne    802341 <sfree+0x81>
	Shared_ID[i]=0;
  802320:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802323:	c7 04 85 40 51 80 00 	movl   $0x0,0x805140(,%eax,4)
  80232a:	00 00 00 00 
	free(virtual_address);
  80232e:	83 ec 0c             	sub    $0xc,%esp
  802331:	ff 75 08             	pushl  0x8(%ebp)
  802334:	e8 e9 fb ff ff       	call   801f22 <free>
  802339:	83 c4 10             	add    $0x10,%esp
  80233c:	eb 04                	jmp    802342 <sfree+0x82>
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  80233e:	90                   	nop
  80233f:	eb 01                	jmp    802342 <sfree+0x82>
	uint32 i = ugetindex(virtual_address);
	uint32 id = Shared_ID[i];
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  802341:	90                   	nop
	Shared_ID[i]=0;
	free(virtual_address);
}
  802342:	c9                   	leave  
  802343:	c3                   	ret    

00802344 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  802344:	55                   	push   %ebp
  802345:	89 e5                	mov    %esp,%ebp
  802347:	57                   	push   %edi
  802348:	56                   	push   %esi
  802349:	53                   	push   %ebx
  80234a:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  80234d:	8b 45 08             	mov    0x8(%ebp),%eax
  802350:	8b 55 0c             	mov    0xc(%ebp),%edx
  802353:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802356:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802359:	8b 7d 18             	mov    0x18(%ebp),%edi
  80235c:	8b 75 1c             	mov    0x1c(%ebp),%esi
  80235f:	cd 30                	int    $0x30
  802361:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  802364:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802367:	83 c4 10             	add    $0x10,%esp
  80236a:	5b                   	pop    %ebx
  80236b:	5e                   	pop    %esi
  80236c:	5f                   	pop    %edi
  80236d:	5d                   	pop    %ebp
  80236e:	c3                   	ret    

0080236f <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  80236f:	55                   	push   %ebp
  802370:	89 e5                	mov    %esp,%ebp
  802372:	83 ec 04             	sub    $0x4,%esp
  802375:	8b 45 10             	mov    0x10(%ebp),%eax
  802378:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  80237b:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80237e:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802382:	8b 45 08             	mov    0x8(%ebp),%eax
  802385:	6a 00                	push   $0x0
  802387:	51                   	push   %ecx
  802388:	52                   	push   %edx
  802389:	ff 75 0c             	pushl  0xc(%ebp)
  80238c:	50                   	push   %eax
  80238d:	6a 00                	push   $0x0
  80238f:	e8 b0 ff ff ff       	call   802344 <syscall>
  802394:	83 c4 18             	add    $0x18,%esp
}
  802397:	90                   	nop
  802398:	c9                   	leave  
  802399:	c3                   	ret    

0080239a <sys_cgetc>:

int
sys_cgetc(void)
{
  80239a:	55                   	push   %ebp
  80239b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  80239d:	6a 00                	push   $0x0
  80239f:	6a 00                	push   $0x0
  8023a1:	6a 00                	push   $0x0
  8023a3:	6a 00                	push   $0x0
  8023a5:	6a 00                	push   $0x0
  8023a7:	6a 02                	push   $0x2
  8023a9:	e8 96 ff ff ff       	call   802344 <syscall>
  8023ae:	83 c4 18             	add    $0x18,%esp
}
  8023b1:	c9                   	leave  
  8023b2:	c3                   	ret    

008023b3 <sys_lock_cons>:

void sys_lock_cons(void)
{
  8023b3:	55                   	push   %ebp
  8023b4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  8023b6:	6a 00                	push   $0x0
  8023b8:	6a 00                	push   $0x0
  8023ba:	6a 00                	push   $0x0
  8023bc:	6a 00                	push   $0x0
  8023be:	6a 00                	push   $0x0
  8023c0:	6a 03                	push   $0x3
  8023c2:	e8 7d ff ff ff       	call   802344 <syscall>
  8023c7:	83 c4 18             	add    $0x18,%esp
}
  8023ca:	90                   	nop
  8023cb:	c9                   	leave  
  8023cc:	c3                   	ret    

008023cd <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8023cd:	55                   	push   %ebp
  8023ce:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8023d0:	6a 00                	push   $0x0
  8023d2:	6a 00                	push   $0x0
  8023d4:	6a 00                	push   $0x0
  8023d6:	6a 00                	push   $0x0
  8023d8:	6a 00                	push   $0x0
  8023da:	6a 04                	push   $0x4
  8023dc:	e8 63 ff ff ff       	call   802344 <syscall>
  8023e1:	83 c4 18             	add    $0x18,%esp
}
  8023e4:	90                   	nop
  8023e5:	c9                   	leave  
  8023e6:	c3                   	ret    

008023e7 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8023e7:	55                   	push   %ebp
  8023e8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8023ea:	8b 55 0c             	mov    0xc(%ebp),%edx
  8023ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8023f0:	6a 00                	push   $0x0
  8023f2:	6a 00                	push   $0x0
  8023f4:	6a 00                	push   $0x0
  8023f6:	52                   	push   %edx
  8023f7:	50                   	push   %eax
  8023f8:	6a 08                	push   $0x8
  8023fa:	e8 45 ff ff ff       	call   802344 <syscall>
  8023ff:	83 c4 18             	add    $0x18,%esp
}
  802402:	c9                   	leave  
  802403:	c3                   	ret    

00802404 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  802404:	55                   	push   %ebp
  802405:	89 e5                	mov    %esp,%ebp
  802407:	56                   	push   %esi
  802408:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  802409:	8b 75 18             	mov    0x18(%ebp),%esi
  80240c:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80240f:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802412:	8b 55 0c             	mov    0xc(%ebp),%edx
  802415:	8b 45 08             	mov    0x8(%ebp),%eax
  802418:	56                   	push   %esi
  802419:	53                   	push   %ebx
  80241a:	51                   	push   %ecx
  80241b:	52                   	push   %edx
  80241c:	50                   	push   %eax
  80241d:	6a 09                	push   $0x9
  80241f:	e8 20 ff ff ff       	call   802344 <syscall>
  802424:	83 c4 18             	add    $0x18,%esp
}
  802427:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80242a:	5b                   	pop    %ebx
  80242b:	5e                   	pop    %esi
  80242c:	5d                   	pop    %ebp
  80242d:	c3                   	ret    

0080242e <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  80242e:	55                   	push   %ebp
  80242f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  802431:	6a 00                	push   $0x0
  802433:	6a 00                	push   $0x0
  802435:	6a 00                	push   $0x0
  802437:	6a 00                	push   $0x0
  802439:	ff 75 08             	pushl  0x8(%ebp)
  80243c:	6a 0a                	push   $0xa
  80243e:	e8 01 ff ff ff       	call   802344 <syscall>
  802443:	83 c4 18             	add    $0x18,%esp
}
  802446:	c9                   	leave  
  802447:	c3                   	ret    

00802448 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  802448:	55                   	push   %ebp
  802449:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  80244b:	6a 00                	push   $0x0
  80244d:	6a 00                	push   $0x0
  80244f:	6a 00                	push   $0x0
  802451:	ff 75 0c             	pushl  0xc(%ebp)
  802454:	ff 75 08             	pushl  0x8(%ebp)
  802457:	6a 0b                	push   $0xb
  802459:	e8 e6 fe ff ff       	call   802344 <syscall>
  80245e:	83 c4 18             	add    $0x18,%esp
}
  802461:	c9                   	leave  
  802462:	c3                   	ret    

00802463 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  802463:	55                   	push   %ebp
  802464:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  802466:	6a 00                	push   $0x0
  802468:	6a 00                	push   $0x0
  80246a:	6a 00                	push   $0x0
  80246c:	6a 00                	push   $0x0
  80246e:	6a 00                	push   $0x0
  802470:	6a 0c                	push   $0xc
  802472:	e8 cd fe ff ff       	call   802344 <syscall>
  802477:	83 c4 18             	add    $0x18,%esp
}
  80247a:	c9                   	leave  
  80247b:	c3                   	ret    

0080247c <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  80247c:	55                   	push   %ebp
  80247d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  80247f:	6a 00                	push   $0x0
  802481:	6a 00                	push   $0x0
  802483:	6a 00                	push   $0x0
  802485:	6a 00                	push   $0x0
  802487:	6a 00                	push   $0x0
  802489:	6a 0d                	push   $0xd
  80248b:	e8 b4 fe ff ff       	call   802344 <syscall>
  802490:	83 c4 18             	add    $0x18,%esp
}
  802493:	c9                   	leave  
  802494:	c3                   	ret    

00802495 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  802495:	55                   	push   %ebp
  802496:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  802498:	6a 00                	push   $0x0
  80249a:	6a 00                	push   $0x0
  80249c:	6a 00                	push   $0x0
  80249e:	6a 00                	push   $0x0
  8024a0:	6a 00                	push   $0x0
  8024a2:	6a 0e                	push   $0xe
  8024a4:	e8 9b fe ff ff       	call   802344 <syscall>
  8024a9:	83 c4 18             	add    $0x18,%esp
}
  8024ac:	c9                   	leave  
  8024ad:	c3                   	ret    

008024ae <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8024ae:	55                   	push   %ebp
  8024af:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  8024b1:	6a 00                	push   $0x0
  8024b3:	6a 00                	push   $0x0
  8024b5:	6a 00                	push   $0x0
  8024b7:	6a 00                	push   $0x0
  8024b9:	6a 00                	push   $0x0
  8024bb:	6a 0f                	push   $0xf
  8024bd:	e8 82 fe ff ff       	call   802344 <syscall>
  8024c2:	83 c4 18             	add    $0x18,%esp
}
  8024c5:	c9                   	leave  
  8024c6:	c3                   	ret    

008024c7 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8024c7:	55                   	push   %ebp
  8024c8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8024ca:	6a 00                	push   $0x0
  8024cc:	6a 00                	push   $0x0
  8024ce:	6a 00                	push   $0x0
  8024d0:	6a 00                	push   $0x0
  8024d2:	ff 75 08             	pushl  0x8(%ebp)
  8024d5:	6a 10                	push   $0x10
  8024d7:	e8 68 fe ff ff       	call   802344 <syscall>
  8024dc:	83 c4 18             	add    $0x18,%esp
}
  8024df:	c9                   	leave  
  8024e0:	c3                   	ret    

008024e1 <sys_scarce_memory>:

void sys_scarce_memory()
{
  8024e1:	55                   	push   %ebp
  8024e2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8024e4:	6a 00                	push   $0x0
  8024e6:	6a 00                	push   $0x0
  8024e8:	6a 00                	push   $0x0
  8024ea:	6a 00                	push   $0x0
  8024ec:	6a 00                	push   $0x0
  8024ee:	6a 11                	push   $0x11
  8024f0:	e8 4f fe ff ff       	call   802344 <syscall>
  8024f5:	83 c4 18             	add    $0x18,%esp
}
  8024f8:	90                   	nop
  8024f9:	c9                   	leave  
  8024fa:	c3                   	ret    

008024fb <sys_cputc>:

void
sys_cputc(const char c)
{
  8024fb:	55                   	push   %ebp
  8024fc:	89 e5                	mov    %esp,%ebp
  8024fe:	83 ec 04             	sub    $0x4,%esp
  802501:	8b 45 08             	mov    0x8(%ebp),%eax
  802504:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  802507:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80250b:	6a 00                	push   $0x0
  80250d:	6a 00                	push   $0x0
  80250f:	6a 00                	push   $0x0
  802511:	6a 00                	push   $0x0
  802513:	50                   	push   %eax
  802514:	6a 01                	push   $0x1
  802516:	e8 29 fe ff ff       	call   802344 <syscall>
  80251b:	83 c4 18             	add    $0x18,%esp
}
  80251e:	90                   	nop
  80251f:	c9                   	leave  
  802520:	c3                   	ret    

00802521 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  802521:	55                   	push   %ebp
  802522:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  802524:	6a 00                	push   $0x0
  802526:	6a 00                	push   $0x0
  802528:	6a 00                	push   $0x0
  80252a:	6a 00                	push   $0x0
  80252c:	6a 00                	push   $0x0
  80252e:	6a 14                	push   $0x14
  802530:	e8 0f fe ff ff       	call   802344 <syscall>
  802535:	83 c4 18             	add    $0x18,%esp
}
  802538:	90                   	nop
  802539:	c9                   	leave  
  80253a:	c3                   	ret    

0080253b <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  80253b:	55                   	push   %ebp
  80253c:	89 e5                	mov    %esp,%ebp
  80253e:	83 ec 04             	sub    $0x4,%esp
  802541:	8b 45 10             	mov    0x10(%ebp),%eax
  802544:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  802547:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80254a:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80254e:	8b 45 08             	mov    0x8(%ebp),%eax
  802551:	6a 00                	push   $0x0
  802553:	51                   	push   %ecx
  802554:	52                   	push   %edx
  802555:	ff 75 0c             	pushl  0xc(%ebp)
  802558:	50                   	push   %eax
  802559:	6a 15                	push   $0x15
  80255b:	e8 e4 fd ff ff       	call   802344 <syscall>
  802560:	83 c4 18             	add    $0x18,%esp
}
  802563:	c9                   	leave  
  802564:	c3                   	ret    

00802565 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  802565:	55                   	push   %ebp
  802566:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  802568:	8b 55 10             	mov    0x10(%ebp),%edx
  80256b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80256e:	6a 00                	push   $0x0
  802570:	6a 00                	push   $0x0
  802572:	52                   	push   %edx
  802573:	50                   	push   %eax
  802574:	ff 75 08             	pushl  0x8(%ebp)
  802577:	6a 16                	push   $0x16
  802579:	e8 c6 fd ff ff       	call   802344 <syscall>
  80257e:	83 c4 18             	add    $0x18,%esp
}
  802581:	c9                   	leave  
  802582:	c3                   	ret    

00802583 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  802583:	55                   	push   %ebp
  802584:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802586:	8b 55 0c             	mov    0xc(%ebp),%edx
  802589:	8b 45 08             	mov    0x8(%ebp),%eax
  80258c:	6a 00                	push   $0x0
  80258e:	6a 00                	push   $0x0
  802590:	6a 00                	push   $0x0
  802592:	52                   	push   %edx
  802593:	50                   	push   %eax
  802594:	6a 17                	push   $0x17
  802596:	e8 a9 fd ff ff       	call   802344 <syscall>
  80259b:	83 c4 18             	add    $0x18,%esp
}
  80259e:	c9                   	leave  
  80259f:	c3                   	ret    

008025a0 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  8025a0:	55                   	push   %ebp
  8025a1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8025a3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8025a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8025a9:	6a 00                	push   $0x0
  8025ab:	6a 00                	push   $0x0
  8025ad:	6a 00                	push   $0x0
  8025af:	52                   	push   %edx
  8025b0:	50                   	push   %eax
  8025b1:	6a 18                	push   $0x18
  8025b3:	e8 8c fd ff ff       	call   802344 <syscall>
  8025b8:	83 c4 18             	add    $0x18,%esp
}
  8025bb:	c9                   	leave  
  8025bc:	c3                   	ret    

008025bd <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8025bd:	55                   	push   %ebp
  8025be:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8025c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8025c3:	6a 00                	push   $0x0
  8025c5:	ff 75 14             	pushl  0x14(%ebp)
  8025c8:	ff 75 10             	pushl  0x10(%ebp)
  8025cb:	ff 75 0c             	pushl  0xc(%ebp)
  8025ce:	50                   	push   %eax
  8025cf:	6a 19                	push   $0x19
  8025d1:	e8 6e fd ff ff       	call   802344 <syscall>
  8025d6:	83 c4 18             	add    $0x18,%esp
}
  8025d9:	c9                   	leave  
  8025da:	c3                   	ret    

008025db <sys_run_env>:

void sys_run_env(int32 envId)
{
  8025db:	55                   	push   %ebp
  8025dc:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8025de:	8b 45 08             	mov    0x8(%ebp),%eax
  8025e1:	6a 00                	push   $0x0
  8025e3:	6a 00                	push   $0x0
  8025e5:	6a 00                	push   $0x0
  8025e7:	6a 00                	push   $0x0
  8025e9:	50                   	push   %eax
  8025ea:	6a 1a                	push   $0x1a
  8025ec:	e8 53 fd ff ff       	call   802344 <syscall>
  8025f1:	83 c4 18             	add    $0x18,%esp
}
  8025f4:	90                   	nop
  8025f5:	c9                   	leave  
  8025f6:	c3                   	ret    

008025f7 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8025f7:	55                   	push   %ebp
  8025f8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8025fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8025fd:	6a 00                	push   $0x0
  8025ff:	6a 00                	push   $0x0
  802601:	6a 00                	push   $0x0
  802603:	6a 00                	push   $0x0
  802605:	50                   	push   %eax
  802606:	6a 1b                	push   $0x1b
  802608:	e8 37 fd ff ff       	call   802344 <syscall>
  80260d:	83 c4 18             	add    $0x18,%esp
}
  802610:	c9                   	leave  
  802611:	c3                   	ret    

00802612 <sys_getenvid>:

int32 sys_getenvid(void)
{
  802612:	55                   	push   %ebp
  802613:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  802615:	6a 00                	push   $0x0
  802617:	6a 00                	push   $0x0
  802619:	6a 00                	push   $0x0
  80261b:	6a 00                	push   $0x0
  80261d:	6a 00                	push   $0x0
  80261f:	6a 05                	push   $0x5
  802621:	e8 1e fd ff ff       	call   802344 <syscall>
  802626:	83 c4 18             	add    $0x18,%esp
}
  802629:	c9                   	leave  
  80262a:	c3                   	ret    

0080262b <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  80262b:	55                   	push   %ebp
  80262c:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  80262e:	6a 00                	push   $0x0
  802630:	6a 00                	push   $0x0
  802632:	6a 00                	push   $0x0
  802634:	6a 00                	push   $0x0
  802636:	6a 00                	push   $0x0
  802638:	6a 06                	push   $0x6
  80263a:	e8 05 fd ff ff       	call   802344 <syscall>
  80263f:	83 c4 18             	add    $0x18,%esp
}
  802642:	c9                   	leave  
  802643:	c3                   	ret    

00802644 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  802644:	55                   	push   %ebp
  802645:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  802647:	6a 00                	push   $0x0
  802649:	6a 00                	push   $0x0
  80264b:	6a 00                	push   $0x0
  80264d:	6a 00                	push   $0x0
  80264f:	6a 00                	push   $0x0
  802651:	6a 07                	push   $0x7
  802653:	e8 ec fc ff ff       	call   802344 <syscall>
  802658:	83 c4 18             	add    $0x18,%esp
}
  80265b:	c9                   	leave  
  80265c:	c3                   	ret    

0080265d <sys_exit_env>:


void sys_exit_env(void)
{
  80265d:	55                   	push   %ebp
  80265e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  802660:	6a 00                	push   $0x0
  802662:	6a 00                	push   $0x0
  802664:	6a 00                	push   $0x0
  802666:	6a 00                	push   $0x0
  802668:	6a 00                	push   $0x0
  80266a:	6a 1c                	push   $0x1c
  80266c:	e8 d3 fc ff ff       	call   802344 <syscall>
  802671:	83 c4 18             	add    $0x18,%esp
}
  802674:	90                   	nop
  802675:	c9                   	leave  
  802676:	c3                   	ret    

00802677 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  802677:	55                   	push   %ebp
  802678:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  80267a:	6a 00                	push   $0x0
  80267c:	6a 00                	push   $0x0
  80267e:	ff 75 10             	pushl  0x10(%ebp)
  802681:	ff 75 0c             	pushl  0xc(%ebp)
  802684:	ff 75 08             	pushl  0x8(%ebp)
  802687:	6a 13                	push   $0x13
  802689:	e8 b6 fc ff ff       	call   802344 <syscall>
  80268e:	83 c4 18             	add    $0x18,%esp
	return ;
  802691:	90                   	nop
}
  802692:	c9                   	leave  
  802693:	c3                   	ret    

00802694 <sys_rcr2>:
uint32 sys_rcr2()
{
  802694:	55                   	push   %ebp
  802695:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  802697:	6a 00                	push   $0x0
  802699:	6a 00                	push   $0x0
  80269b:	6a 00                	push   $0x0
  80269d:	6a 00                	push   $0x0
  80269f:	6a 00                	push   $0x0
  8026a1:	6a 1e                	push   $0x1e
  8026a3:	e8 9c fc ff ff       	call   802344 <syscall>
  8026a8:	83 c4 18             	add    $0x18,%esp
}
  8026ab:	c9                   	leave  
  8026ac:	c3                   	ret    

008026ad <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8026ad:	55                   	push   %ebp
  8026ae:	89 e5                	mov    %esp,%ebp
  8026b0:	83 ec 04             	sub    $0x4,%esp
  8026b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8026b6:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8026b9:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8026bd:	6a 00                	push   $0x0
  8026bf:	6a 00                	push   $0x0
  8026c1:	6a 00                	push   $0x0
  8026c3:	6a 00                	push   $0x0
  8026c5:	50                   	push   %eax
  8026c6:	6a 1f                	push   $0x1f
  8026c8:	e8 77 fc ff ff       	call   802344 <syscall>
  8026cd:	83 c4 18             	add    $0x18,%esp
	return ;
  8026d0:	90                   	nop
}
  8026d1:	c9                   	leave  
  8026d2:	c3                   	ret    

008026d3 <rsttst>:
void rsttst()
{
  8026d3:	55                   	push   %ebp
  8026d4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8026d6:	6a 00                	push   $0x0
  8026d8:	6a 00                	push   $0x0
  8026da:	6a 00                	push   $0x0
  8026dc:	6a 00                	push   $0x0
  8026de:	6a 00                	push   $0x0
  8026e0:	6a 21                	push   $0x21
  8026e2:	e8 5d fc ff ff       	call   802344 <syscall>
  8026e7:	83 c4 18             	add    $0x18,%esp
	return ;
  8026ea:	90                   	nop
}
  8026eb:	c9                   	leave  
  8026ec:	c3                   	ret    

008026ed <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8026ed:	55                   	push   %ebp
  8026ee:	89 e5                	mov    %esp,%ebp
  8026f0:	83 ec 04             	sub    $0x4,%esp
  8026f3:	8b 45 14             	mov    0x14(%ebp),%eax
  8026f6:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8026f9:	8b 55 18             	mov    0x18(%ebp),%edx
  8026fc:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802700:	52                   	push   %edx
  802701:	50                   	push   %eax
  802702:	ff 75 10             	pushl  0x10(%ebp)
  802705:	ff 75 0c             	pushl  0xc(%ebp)
  802708:	ff 75 08             	pushl  0x8(%ebp)
  80270b:	6a 20                	push   $0x20
  80270d:	e8 32 fc ff ff       	call   802344 <syscall>
  802712:	83 c4 18             	add    $0x18,%esp
	return ;
  802715:	90                   	nop
}
  802716:	c9                   	leave  
  802717:	c3                   	ret    

00802718 <chktst>:
void chktst(uint32 n)
{
  802718:	55                   	push   %ebp
  802719:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  80271b:	6a 00                	push   $0x0
  80271d:	6a 00                	push   $0x0
  80271f:	6a 00                	push   $0x0
  802721:	6a 00                	push   $0x0
  802723:	ff 75 08             	pushl  0x8(%ebp)
  802726:	6a 22                	push   $0x22
  802728:	e8 17 fc ff ff       	call   802344 <syscall>
  80272d:	83 c4 18             	add    $0x18,%esp
	return ;
  802730:	90                   	nop
}
  802731:	c9                   	leave  
  802732:	c3                   	ret    

00802733 <inctst>:

void inctst()
{
  802733:	55                   	push   %ebp
  802734:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  802736:	6a 00                	push   $0x0
  802738:	6a 00                	push   $0x0
  80273a:	6a 00                	push   $0x0
  80273c:	6a 00                	push   $0x0
  80273e:	6a 00                	push   $0x0
  802740:	6a 23                	push   $0x23
  802742:	e8 fd fb ff ff       	call   802344 <syscall>
  802747:	83 c4 18             	add    $0x18,%esp
	return ;
  80274a:	90                   	nop
}
  80274b:	c9                   	leave  
  80274c:	c3                   	ret    

0080274d <gettst>:
uint32 gettst()
{
  80274d:	55                   	push   %ebp
  80274e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  802750:	6a 00                	push   $0x0
  802752:	6a 00                	push   $0x0
  802754:	6a 00                	push   $0x0
  802756:	6a 00                	push   $0x0
  802758:	6a 00                	push   $0x0
  80275a:	6a 24                	push   $0x24
  80275c:	e8 e3 fb ff ff       	call   802344 <syscall>
  802761:	83 c4 18             	add    $0x18,%esp
}
  802764:	c9                   	leave  
  802765:	c3                   	ret    

00802766 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  802766:	55                   	push   %ebp
  802767:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  802769:	6a 00                	push   $0x0
  80276b:	6a 00                	push   $0x0
  80276d:	6a 00                	push   $0x0
  80276f:	6a 00                	push   $0x0
  802771:	6a 00                	push   $0x0
  802773:	6a 25                	push   $0x25
  802775:	e8 ca fb ff ff       	call   802344 <syscall>
  80277a:	83 c4 18             	add    $0x18,%esp
  80277d:	a3 48 50 80 00       	mov    %eax,0x805048
	return uheapPlaceStrategy ;
  802782:	a1 48 50 80 00       	mov    0x805048,%eax
}
  802787:	c9                   	leave  
  802788:	c3                   	ret    

00802789 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  802789:	55                   	push   %ebp
  80278a:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  80278c:	8b 45 08             	mov    0x8(%ebp),%eax
  80278f:	a3 48 50 80 00       	mov    %eax,0x805048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  802794:	6a 00                	push   $0x0
  802796:	6a 00                	push   $0x0
  802798:	6a 00                	push   $0x0
  80279a:	6a 00                	push   $0x0
  80279c:	ff 75 08             	pushl  0x8(%ebp)
  80279f:	6a 26                	push   $0x26
  8027a1:	e8 9e fb ff ff       	call   802344 <syscall>
  8027a6:	83 c4 18             	add    $0x18,%esp
	return ;
  8027a9:	90                   	nop
}
  8027aa:	c9                   	leave  
  8027ab:	c3                   	ret    

008027ac <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8027ac:	55                   	push   %ebp
  8027ad:	89 e5                	mov    %esp,%ebp
  8027af:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8027b0:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8027b3:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8027b6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8027b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8027bc:	6a 00                	push   $0x0
  8027be:	53                   	push   %ebx
  8027bf:	51                   	push   %ecx
  8027c0:	52                   	push   %edx
  8027c1:	50                   	push   %eax
  8027c2:	6a 27                	push   $0x27
  8027c4:	e8 7b fb ff ff       	call   802344 <syscall>
  8027c9:	83 c4 18             	add    $0x18,%esp
}
  8027cc:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8027cf:	c9                   	leave  
  8027d0:	c3                   	ret    

008027d1 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8027d1:	55                   	push   %ebp
  8027d2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8027d4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8027d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8027da:	6a 00                	push   $0x0
  8027dc:	6a 00                	push   $0x0
  8027de:	6a 00                	push   $0x0
  8027e0:	52                   	push   %edx
  8027e1:	50                   	push   %eax
  8027e2:	6a 28                	push   $0x28
  8027e4:	e8 5b fb ff ff       	call   802344 <syscall>
  8027e9:	83 c4 18             	add    $0x18,%esp
}
  8027ec:	c9                   	leave  
  8027ed:	c3                   	ret    

008027ee <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8027ee:	55                   	push   %ebp
  8027ef:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8027f1:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8027f4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8027f7:	8b 45 08             	mov    0x8(%ebp),%eax
  8027fa:	6a 00                	push   $0x0
  8027fc:	51                   	push   %ecx
  8027fd:	ff 75 10             	pushl  0x10(%ebp)
  802800:	52                   	push   %edx
  802801:	50                   	push   %eax
  802802:	6a 29                	push   $0x29
  802804:	e8 3b fb ff ff       	call   802344 <syscall>
  802809:	83 c4 18             	add    $0x18,%esp
}
  80280c:	c9                   	leave  
  80280d:	c3                   	ret    

0080280e <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  80280e:	55                   	push   %ebp
  80280f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  802811:	6a 00                	push   $0x0
  802813:	6a 00                	push   $0x0
  802815:	ff 75 10             	pushl  0x10(%ebp)
  802818:	ff 75 0c             	pushl  0xc(%ebp)
  80281b:	ff 75 08             	pushl  0x8(%ebp)
  80281e:	6a 12                	push   $0x12
  802820:	e8 1f fb ff ff       	call   802344 <syscall>
  802825:	83 c4 18             	add    $0x18,%esp
	return ;
  802828:	90                   	nop
}
  802829:	c9                   	leave  
  80282a:	c3                   	ret    

0080282b <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  80282b:	55                   	push   %ebp
  80282c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  80282e:	8b 55 0c             	mov    0xc(%ebp),%edx
  802831:	8b 45 08             	mov    0x8(%ebp),%eax
  802834:	6a 00                	push   $0x0
  802836:	6a 00                	push   $0x0
  802838:	6a 00                	push   $0x0
  80283a:	52                   	push   %edx
  80283b:	50                   	push   %eax
  80283c:	6a 2a                	push   $0x2a
  80283e:	e8 01 fb ff ff       	call   802344 <syscall>
  802843:	83 c4 18             	add    $0x18,%esp
	return;
  802846:	90                   	nop
}
  802847:	c9                   	leave  
  802848:	c3                   	ret    

00802849 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802849:	55                   	push   %ebp
  80284a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  80284c:	6a 00                	push   $0x0
  80284e:	6a 00                	push   $0x0
  802850:	6a 00                	push   $0x0
  802852:	6a 00                	push   $0x0
  802854:	6a 00                	push   $0x0
  802856:	6a 2b                	push   $0x2b
  802858:	e8 e7 fa ff ff       	call   802344 <syscall>
  80285d:	83 c4 18             	add    $0x18,%esp
}
  802860:	c9                   	leave  
  802861:	c3                   	ret    

00802862 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802862:	55                   	push   %ebp
  802863:	89 e5                	mov    %esp,%ebp
  802865:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802868:	83 ec 04             	sub    $0x4,%esp
  80286b:	68 e8 42 80 00       	push   $0x8042e8
  802870:	68 0a 01 00 00       	push   $0x10a
  802875:	68 f8 42 80 00       	push   $0x8042f8
  80287a:	e8 88 e0 ff ff       	call   800907 <_panic>

0080287f <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  80287f:	55                   	push   %ebp
  802880:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802882:	6a 00                	push   $0x0
  802884:	6a 00                	push   $0x0
  802886:	6a 00                	push   $0x0
  802888:	ff 75 0c             	pushl  0xc(%ebp)
  80288b:	ff 75 08             	pushl  0x8(%ebp)
  80288e:	6a 33                	push   $0x33
  802890:	e8 af fa ff ff       	call   802344 <syscall>
  802895:	83 c4 18             	add    $0x18,%esp
	return;
  802898:	90                   	nop
}
  802899:	c9                   	leave  
  80289a:	c3                   	ret    

0080289b <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  80289b:	55                   	push   %ebp
  80289c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  80289e:	6a 00                	push   $0x0
  8028a0:	6a 00                	push   $0x0
  8028a2:	6a 00                	push   $0x0
  8028a4:	ff 75 0c             	pushl  0xc(%ebp)
  8028a7:	ff 75 08             	pushl  0x8(%ebp)
  8028aa:	6a 34                	push   $0x34
  8028ac:	e8 93 fa ff ff       	call   802344 <syscall>
  8028b1:	83 c4 18             	add    $0x18,%esp
	return ;
  8028b4:	90                   	nop
}
  8028b5:	c9                   	leave  
  8028b6:	c3                   	ret    

008028b7 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  8028b7:	55                   	push   %ebp
  8028b8:	89 e5                	mov    %esp,%ebp
  8028ba:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8028bd:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  8028c4:	eb 36                	jmp    8028fc <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  8028c6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8028c9:	c1 e0 04             	shl    $0x4,%eax
  8028cc:	05 60 50 80 00       	add    $0x805060,%eax
  8028d1:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8028d7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8028da:	c1 e0 04             	shl    $0x4,%eax
  8028dd:	05 64 50 80 00       	add    $0x805064,%eax
  8028e2:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8028e8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8028eb:	c1 e0 04             	shl    $0x4,%eax
  8028ee:	05 6c 50 80 00       	add    $0x80506c,%eax
  8028f3:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8028f9:	ff 45 fc             	incl   -0x4(%ebp)
  8028fc:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  802900:	7e c4                	jle    8028c6 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802902:	90                   	nop
  802903:	c9                   	leave  
  802904:	c3                   	ret    

00802905 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  802905:	55                   	push   %ebp
  802906:	89 e5                	mov    %esp,%ebp
  802908:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  80290b:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802912:	eb 24                	jmp    802938 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802914:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802917:	c1 e0 04             	shl    $0x4,%eax
  80291a:	05 6c 50 80 00       	add    $0x80506c,%eax
  80291f:	8b 00                	mov    (%eax),%eax
  802921:	83 ec 04             	sub    $0x4,%esp
  802924:	50                   	push   %eax
  802925:	ff 75 f4             	pushl  -0xc(%ebp)
  802928:	68 08 43 80 00       	push   $0x804308
  80292d:	e8 a3 e2 ff ff       	call   800bd5 <cprintf>
  802932:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802935:	ff 45 f4             	incl   -0xc(%ebp)
  802938:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  80293c:	7e d6                	jle    802914 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  80293e:	90                   	nop
  80293f:	c9                   	leave  
  802940:	c3                   	ret    

00802941 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  802941:	55                   	push   %ebp
  802942:	89 e5                	mov    %esp,%ebp
  802944:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  802947:	8b 45 08             	mov    0x8(%ebp),%eax
  80294a:	83 e8 0a             	sub    $0xa,%eax
  80294d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  802950:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802953:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  802956:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802959:	8a 00                	mov    (%eax),%al
  80295b:	0f b6 c0             	movzbl %al,%eax
  80295e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  802961:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802964:	ba 01 00 00 00       	mov    $0x1,%edx
  802969:	88 c1                	mov    %al,%cl
  80296b:	d3 e2                	shl    %cl,%edx
  80296d:	89 d0                	mov    %edx,%eax

}
  80296f:	c9                   	leave  
  802970:	c3                   	ret    

00802971 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  802971:	55                   	push   %ebp
  802972:	89 e5                	mov    %esp,%ebp
  802974:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  802977:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80297b:	75 0a                	jne    802987 <alloc_block+0x16>
  80297d:	b8 00 00 00 00       	mov    $0x0,%eax
  802982:	e9 9e 04 00 00       	jmp    802e25 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  802987:	8b 45 08             	mov    0x8(%ebp),%eax
  80298a:	83 c0 0a             	add    $0xa,%eax
  80298d:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802990:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802997:	eb 1e                	jmp    8029b7 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  802999:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80299c:	ba 01 00 00 00       	mov    $0x1,%edx
  8029a1:	88 c1                	mov    %al,%cl
  8029a3:	d3 e2                	shl    %cl,%edx
  8029a5:	89 d0                	mov    %edx,%eax
  8029a7:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8029aa:	72 08                	jb     8029b4 <alloc_block+0x43>
			level=i;
  8029ac:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029af:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  8029b2:	eb 09                	jmp    8029bd <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  8029b4:	ff 45 f0             	incl   -0x10(%ebp)
  8029b7:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  8029bb:	7e dc                	jle    802999 <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  8029bd:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  8029c4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029c7:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8029ca:	eb 23                	jmp    8029ef <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  8029cc:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029cf:	c1 e0 04             	shl    $0x4,%eax
  8029d2:	05 6c 50 80 00       	add    $0x80506c,%eax
  8029d7:	8b 00                	mov    (%eax),%eax
  8029d9:	85 c0                	test   %eax,%eax
  8029db:	74 0f                	je     8029ec <alloc_block+0x7b>
			found = 1;
  8029dd:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  8029e4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029e7:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  8029ea:	eb 09                	jmp    8029f5 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  8029ec:	ff 45 e4             	incl   -0x1c(%ebp)
  8029ef:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  8029f3:	7e d7                	jle    8029cc <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  8029f5:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8029f9:	0f 85 4e 03 00 00    	jne    802d4d <alloc_block+0x3dc>

		void *address = create_buddy_space();
  8029ff:	e8 46 f2 ff ff       	call   801c4a <create_buddy_space>
  802a04:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  802a07:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802a0b:	75 0a                	jne    802a17 <alloc_block+0xa6>
  802a0d:	b8 00 00 00 00       	mov    $0x0,%eax
  802a12:	e9 0e 04 00 00       	jmp    802e25 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  802a17:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802a1a:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  802a1d:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802a20:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802a23:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802a26:	05 00 08 00 00       	add    $0x800,%eax
  802a2b:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  802a2e:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802a31:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  802a34:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802a37:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  802a3b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802a3e:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  802a41:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802a44:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  802a48:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802a4b:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  802a4e:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  802a52:	75 14                	jne    802a68 <alloc_block+0xf7>
  802a54:	83 ec 04             	sub    $0x4,%esp
  802a57:	68 18 43 80 00       	push   $0x804318
  802a5c:	6a 5a                	push   $0x5a
  802a5e:	68 3b 43 80 00       	push   $0x80433b
  802a63:	e8 9f de ff ff       	call   800907 <_panic>
  802a68:	8b 15 10 51 80 00    	mov    0x805110,%edx
  802a6e:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802a71:	89 50 02             	mov    %edx,0x2(%eax)
  802a74:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802a77:	8b 40 02             	mov    0x2(%eax),%eax
  802a7a:	85 c0                	test   %eax,%eax
  802a7c:	74 0d                	je     802a8b <alloc_block+0x11a>
  802a7e:	a1 10 51 80 00       	mov    0x805110,%eax
  802a83:	8b 55 cc             	mov    -0x34(%ebp),%edx
  802a86:	89 50 06             	mov    %edx,0x6(%eax)
  802a89:	eb 08                	jmp    802a93 <alloc_block+0x122>
  802a8b:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802a8e:	a3 14 51 80 00       	mov    %eax,0x805114
  802a93:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802a96:	a3 10 51 80 00       	mov    %eax,0x805110
  802a9b:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802a9e:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802aa5:	a1 1c 51 80 00       	mov    0x80511c,%eax
  802aaa:	40                   	inc    %eax
  802aab:	a3 1c 51 80 00       	mov    %eax,0x80511c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  802ab0:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802ab4:	75 14                	jne    802aca <alloc_block+0x159>
  802ab6:	83 ec 04             	sub    $0x4,%esp
  802ab9:	68 18 43 80 00       	push   $0x804318
  802abe:	6a 5b                	push   $0x5b
  802ac0:	68 3b 43 80 00       	push   $0x80433b
  802ac5:	e8 3d de ff ff       	call   800907 <_panic>
  802aca:	8b 15 10 51 80 00    	mov    0x805110,%edx
  802ad0:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ad3:	89 50 02             	mov    %edx,0x2(%eax)
  802ad6:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ad9:	8b 40 02             	mov    0x2(%eax),%eax
  802adc:	85 c0                	test   %eax,%eax
  802ade:	74 0d                	je     802aed <alloc_block+0x17c>
  802ae0:	a1 10 51 80 00       	mov    0x805110,%eax
  802ae5:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802ae8:	89 50 06             	mov    %edx,0x6(%eax)
  802aeb:	eb 08                	jmp    802af5 <alloc_block+0x184>
  802aed:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802af0:	a3 14 51 80 00       	mov    %eax,0x805114
  802af5:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802af8:	a3 10 51 80 00       	mov    %eax,0x805110
  802afd:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b00:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802b07:	a1 1c 51 80 00       	mov    0x80511c,%eax
  802b0c:	40                   	inc    %eax
  802b0d:	a3 1c 51 80 00       	mov    %eax,0x80511c
		first_free_level=BUDDY_UPPER_LEVEL;
  802b12:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  802b19:	e9 2f 02 00 00       	jmp    802d4d <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  802b1e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b21:	c1 e0 04             	shl    $0x4,%eax
  802b24:	05 60 50 80 00       	add    $0x805060,%eax
  802b29:	8b 00                	mov    (%eax),%eax
  802b2b:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  802b2e:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802b32:	75 14                	jne    802b48 <alloc_block+0x1d7>
  802b34:	83 ec 04             	sub    $0x4,%esp
  802b37:	68 53 43 80 00       	push   $0x804353
  802b3c:	6a 62                	push   $0x62
  802b3e:	68 3b 43 80 00       	push   $0x80433b
  802b43:	e8 bf dd ff ff       	call   800907 <_panic>
  802b48:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b4b:	8b 40 02             	mov    0x2(%eax),%eax
  802b4e:	85 c0                	test   %eax,%eax
  802b50:	74 11                	je     802b63 <alloc_block+0x1f2>
  802b52:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b55:	8b 40 02             	mov    0x2(%eax),%eax
  802b58:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802b5b:	8b 52 06             	mov    0x6(%edx),%edx
  802b5e:	89 50 06             	mov    %edx,0x6(%eax)
  802b61:	eb 14                	jmp    802b77 <alloc_block+0x206>
  802b63:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b66:	8b 40 06             	mov    0x6(%eax),%eax
  802b69:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802b6c:	c1 e2 04             	shl    $0x4,%edx
  802b6f:	81 c2 64 50 80 00    	add    $0x805064,%edx
  802b75:	89 02                	mov    %eax,(%edx)
  802b77:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b7a:	8b 40 06             	mov    0x6(%eax),%eax
  802b7d:	85 c0                	test   %eax,%eax
  802b7f:	74 11                	je     802b92 <alloc_block+0x221>
  802b81:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b84:	8b 40 06             	mov    0x6(%eax),%eax
  802b87:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802b8a:	8b 52 02             	mov    0x2(%edx),%edx
  802b8d:	89 50 02             	mov    %edx,0x2(%eax)
  802b90:	eb 14                	jmp    802ba6 <alloc_block+0x235>
  802b92:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b95:	8b 40 02             	mov    0x2(%eax),%eax
  802b98:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802b9b:	c1 e2 04             	shl    $0x4,%edx
  802b9e:	81 c2 60 50 80 00    	add    $0x805060,%edx
  802ba4:	89 02                	mov    %eax,(%edx)
  802ba6:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ba9:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802bb0:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802bb3:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802bba:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802bbd:	c1 e0 04             	shl    $0x4,%eax
  802bc0:	05 6c 50 80 00       	add    $0x80506c,%eax
  802bc5:	8b 00                	mov    (%eax),%eax
  802bc7:	8d 50 ff             	lea    -0x1(%eax),%edx
  802bca:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802bcd:	c1 e0 04             	shl    $0x4,%eax
  802bd0:	05 6c 50 80 00       	add    $0x80506c,%eax
  802bd5:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  802bd7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802bda:	48                   	dec    %eax
  802bdb:	ba 01 00 00 00       	mov    $0x1,%edx
  802be0:	88 c1                	mov    %al,%cl
  802be2:	d3 e2                	shl    %cl,%edx
  802be4:	89 d0                	mov    %edx,%eax
  802be6:	89 c2                	mov    %eax,%edx
  802be8:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802beb:	31 d0                	xor    %edx,%eax
  802bed:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  802bf0:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802bf3:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  802bf6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802bf9:	8d 50 ff             	lea    -0x1(%eax),%edx
  802bfc:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802bff:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  802c01:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802c04:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  802c08:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c0b:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802c0f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c12:	8d 50 ff             	lea    -0x1(%eax),%edx
  802c15:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c18:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  802c1a:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802c1e:	75 14                	jne    802c34 <alloc_block+0x2c3>
  802c20:	83 ec 04             	sub    $0x4,%esp
  802c23:	68 18 43 80 00       	push   $0x804318
  802c28:	6a 69                	push   $0x69
  802c2a:	68 3b 43 80 00       	push   $0x80433b
  802c2f:	e8 d3 dc ff ff       	call   800907 <_panic>
  802c34:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c37:	48                   	dec    %eax
  802c38:	c1 e0 04             	shl    $0x4,%eax
  802c3b:	05 60 50 80 00       	add    $0x805060,%eax
  802c40:	8b 10                	mov    (%eax),%edx
  802c42:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802c45:	89 50 02             	mov    %edx,0x2(%eax)
  802c48:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802c4b:	8b 40 02             	mov    0x2(%eax),%eax
  802c4e:	85 c0                	test   %eax,%eax
  802c50:	74 16                	je     802c68 <alloc_block+0x2f7>
  802c52:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c55:	48                   	dec    %eax
  802c56:	c1 e0 04             	shl    $0x4,%eax
  802c59:	05 60 50 80 00       	add    $0x805060,%eax
  802c5e:	8b 00                	mov    (%eax),%eax
  802c60:	8b 55 c0             	mov    -0x40(%ebp),%edx
  802c63:	89 50 06             	mov    %edx,0x6(%eax)
  802c66:	eb 12                	jmp    802c7a <alloc_block+0x309>
  802c68:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c6b:	48                   	dec    %eax
  802c6c:	c1 e0 04             	shl    $0x4,%eax
  802c6f:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  802c75:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802c78:	89 02                	mov    %eax,(%edx)
  802c7a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c7d:	48                   	dec    %eax
  802c7e:	c1 e0 04             	shl    $0x4,%eax
  802c81:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  802c87:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802c8a:	89 02                	mov    %eax,(%edx)
  802c8c:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802c8f:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802c96:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c99:	48                   	dec    %eax
  802c9a:	89 c2                	mov    %eax,%edx
  802c9c:	c1 e2 04             	shl    $0x4,%edx
  802c9f:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  802ca5:	8b 12                	mov    (%edx),%edx
  802ca7:	42                   	inc    %edx
  802ca8:	c1 e0 04             	shl    $0x4,%eax
  802cab:	05 6c 50 80 00       	add    $0x80506c,%eax
  802cb0:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  802cb2:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802cb6:	75 14                	jne    802ccc <alloc_block+0x35b>
  802cb8:	83 ec 04             	sub    $0x4,%esp
  802cbb:	68 18 43 80 00       	push   $0x804318
  802cc0:	6a 6a                	push   $0x6a
  802cc2:	68 3b 43 80 00       	push   $0x80433b
  802cc7:	e8 3b dc ff ff       	call   800907 <_panic>
  802ccc:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ccf:	48                   	dec    %eax
  802cd0:	c1 e0 04             	shl    $0x4,%eax
  802cd3:	05 60 50 80 00       	add    $0x805060,%eax
  802cd8:	8b 10                	mov    (%eax),%edx
  802cda:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802cdd:	89 50 02             	mov    %edx,0x2(%eax)
  802ce0:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ce3:	8b 40 02             	mov    0x2(%eax),%eax
  802ce6:	85 c0                	test   %eax,%eax
  802ce8:	74 16                	je     802d00 <alloc_block+0x38f>
  802cea:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ced:	48                   	dec    %eax
  802cee:	c1 e0 04             	shl    $0x4,%eax
  802cf1:	05 60 50 80 00       	add    $0x805060,%eax
  802cf6:	8b 00                	mov    (%eax),%eax
  802cf8:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802cfb:	89 50 06             	mov    %edx,0x6(%eax)
  802cfe:	eb 12                	jmp    802d12 <alloc_block+0x3a1>
  802d00:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d03:	48                   	dec    %eax
  802d04:	c1 e0 04             	shl    $0x4,%eax
  802d07:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  802d0d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d10:	89 02                	mov    %eax,(%edx)
  802d12:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d15:	48                   	dec    %eax
  802d16:	c1 e0 04             	shl    $0x4,%eax
  802d19:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  802d1f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d22:	89 02                	mov    %eax,(%edx)
  802d24:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d27:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802d2e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d31:	48                   	dec    %eax
  802d32:	89 c2                	mov    %eax,%edx
  802d34:	c1 e2 04             	shl    $0x4,%edx
  802d37:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  802d3d:	8b 12                	mov    (%edx),%edx
  802d3f:	42                   	inc    %edx
  802d40:	c1 e0 04             	shl    $0x4,%eax
  802d43:	05 6c 50 80 00       	add    $0x80506c,%eax
  802d48:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  802d4a:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  802d4d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d50:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802d53:	0f 87 c5 fd ff ff    	ja     802b1e <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  802d59:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d5c:	c1 e0 04             	shl    $0x4,%eax
  802d5f:	05 60 50 80 00       	add    $0x805060,%eax
  802d64:	8b 00                	mov    (%eax),%eax
  802d66:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  802d69:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  802d6d:	75 14                	jne    802d83 <alloc_block+0x412>
  802d6f:	83 ec 04             	sub    $0x4,%esp
  802d72:	68 53 43 80 00       	push   $0x804353
  802d77:	6a 6e                	push   $0x6e
  802d79:	68 3b 43 80 00       	push   $0x80433b
  802d7e:	e8 84 db ff ff       	call   800907 <_panic>
  802d83:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802d86:	8b 40 02             	mov    0x2(%eax),%eax
  802d89:	85 c0                	test   %eax,%eax
  802d8b:	74 11                	je     802d9e <alloc_block+0x42d>
  802d8d:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802d90:	8b 40 02             	mov    0x2(%eax),%eax
  802d93:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802d96:	8b 52 06             	mov    0x6(%edx),%edx
  802d99:	89 50 06             	mov    %edx,0x6(%eax)
  802d9c:	eb 14                	jmp    802db2 <alloc_block+0x441>
  802d9e:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802da1:	8b 40 06             	mov    0x6(%eax),%eax
  802da4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802da7:	c1 e2 04             	shl    $0x4,%edx
  802daa:	81 c2 64 50 80 00    	add    $0x805064,%edx
  802db0:	89 02                	mov    %eax,(%edx)
  802db2:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802db5:	8b 40 06             	mov    0x6(%eax),%eax
  802db8:	85 c0                	test   %eax,%eax
  802dba:	74 11                	je     802dcd <alloc_block+0x45c>
  802dbc:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802dbf:	8b 40 06             	mov    0x6(%eax),%eax
  802dc2:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802dc5:	8b 52 02             	mov    0x2(%edx),%edx
  802dc8:	89 50 02             	mov    %edx,0x2(%eax)
  802dcb:	eb 14                	jmp    802de1 <alloc_block+0x470>
  802dcd:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802dd0:	8b 40 02             	mov    0x2(%eax),%eax
  802dd3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802dd6:	c1 e2 04             	shl    $0x4,%edx
  802dd9:	81 c2 60 50 80 00    	add    $0x805060,%edx
  802ddf:	89 02                	mov    %eax,(%edx)
  802de1:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802de4:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802deb:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802dee:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802df5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802df8:	c1 e0 04             	shl    $0x4,%eax
  802dfb:	05 6c 50 80 00       	add    $0x80506c,%eax
  802e00:	8b 00                	mov    (%eax),%eax
  802e02:	8d 50 ff             	lea    -0x1(%eax),%edx
  802e05:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e08:	c1 e0 04             	shl    $0x4,%eax
  802e0b:	05 6c 50 80 00       	add    $0x80506c,%eax
  802e10:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  802e12:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e15:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  802e19:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e1c:	83 c0 0a             	add    $0xa,%eax
  802e1f:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  802e22:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  802e25:	c9                   	leave  
  802e26:	c3                   	ret    

00802e27 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  802e27:	55                   	push   %ebp
  802e28:	89 e5                	mov    %esp,%ebp
  802e2a:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  802e2d:	8b 45 08             	mov    0x8(%ebp),%eax
  802e30:	83 e8 0a             	sub    $0xa,%eax
  802e33:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  802e36:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e39:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  802e3c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e3f:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802e43:	e9 1a 01 00 00       	jmp    802f62 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802e48:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e4b:	83 c0 0a             	add    $0xa,%eax
  802e4e:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  802e51:	ff 75 ec             	pushl  -0x14(%ebp)
  802e54:	e8 e8 fa ff ff       	call   802941 <get_block_size>
  802e59:	83 c4 04             	add    $0x4,%esp
  802e5c:	33 45 f4             	xor    -0xc(%ebp),%eax
  802e5f:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  802e62:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802e65:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  802e68:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802e6b:	8a 40 01             	mov    0x1(%eax),%al
  802e6e:	3c 01                	cmp    $0x1,%al
  802e70:	0f 85 f9 00 00 00    	jne    802f6f <free_block+0x148>
  802e76:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802e79:	8a 10                	mov    (%eax),%dl
  802e7b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e7e:	8a 00                	mov    (%eax),%al
  802e80:	38 c2                	cmp    %al,%dl
  802e82:	0f 85 e7 00 00 00    	jne    802f6f <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  802e88:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802e8b:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802e8e:	73 06                	jae    802e96 <free_block+0x6f>
  802e90:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802e93:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  802e96:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802e9a:	75 17                	jne    802eb3 <free_block+0x8c>
  802e9c:	83 ec 04             	sub    $0x4,%esp
  802e9f:	68 53 43 80 00       	push   $0x804353
  802ea4:	68 83 00 00 00       	push   $0x83
  802ea9:	68 3b 43 80 00       	push   $0x80433b
  802eae:	e8 54 da ff ff       	call   800907 <_panic>
  802eb3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802eb6:	8b 40 02             	mov    0x2(%eax),%eax
  802eb9:	85 c0                	test   %eax,%eax
  802ebb:	74 11                	je     802ece <free_block+0xa7>
  802ebd:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ec0:	8b 40 02             	mov    0x2(%eax),%eax
  802ec3:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802ec6:	8b 52 06             	mov    0x6(%edx),%edx
  802ec9:	89 50 06             	mov    %edx,0x6(%eax)
  802ecc:	eb 19                	jmp    802ee7 <free_block+0xc0>
  802ece:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ed1:	8a 00                	mov    (%eax),%al
  802ed3:	0f b6 d0             	movzbl %al,%edx
  802ed6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ed9:	8b 40 06             	mov    0x6(%eax),%eax
  802edc:	c1 e2 04             	shl    $0x4,%edx
  802edf:	81 c2 64 50 80 00    	add    $0x805064,%edx
  802ee5:	89 02                	mov    %eax,(%edx)
  802ee7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802eea:	8b 40 06             	mov    0x6(%eax),%eax
  802eed:	85 c0                	test   %eax,%eax
  802eef:	74 11                	je     802f02 <free_block+0xdb>
  802ef1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ef4:	8b 40 06             	mov    0x6(%eax),%eax
  802ef7:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802efa:	8b 52 02             	mov    0x2(%edx),%edx
  802efd:	89 50 02             	mov    %edx,0x2(%eax)
  802f00:	eb 19                	jmp    802f1b <free_block+0xf4>
  802f02:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f05:	8a 00                	mov    (%eax),%al
  802f07:	0f b6 d0             	movzbl %al,%edx
  802f0a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f0d:	8b 40 02             	mov    0x2(%eax),%eax
  802f10:	c1 e2 04             	shl    $0x4,%edx
  802f13:	81 c2 60 50 80 00    	add    $0x805060,%edx
  802f19:	89 02                	mov    %eax,(%edx)
  802f1b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f1e:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802f25:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f28:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802f2f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f32:	8a 00                	mov    (%eax),%al
  802f34:	0f b6 c0             	movzbl %al,%eax
  802f37:	89 c2                	mov    %eax,%edx
  802f39:	c1 e2 04             	shl    $0x4,%edx
  802f3c:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  802f42:	8b 12                	mov    (%edx),%edx
  802f44:	4a                   	dec    %edx
  802f45:	c1 e0 04             	shl    $0x4,%eax
  802f48:	05 6c 50 80 00       	add    $0x80506c,%eax
  802f4d:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  802f4f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f52:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  802f55:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f58:	8a 00                	mov    (%eax),%al
  802f5a:	8d 50 01             	lea    0x1(%eax),%edx
  802f5d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f60:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802f62:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f65:	8a 00                	mov    (%eax),%al
  802f67:	3c 0b                	cmp    $0xb,%al
  802f69:	0f 86 d9 fe ff ff    	jbe    802e48 <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  802f6f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f72:	8a 00                	mov    (%eax),%al
  802f74:	3c 0b                	cmp    $0xb,%al
  802f76:	76 1c                	jbe    802f94 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802f78:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f7b:	83 c0 0a             	add    $0xa,%eax
  802f7e:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  802f81:	83 ec 0c             	sub    $0xc,%esp
  802f84:	ff 75 e0             	pushl  -0x20(%ebp)
  802f87:	e8 08 ed ff ff       	call   801c94 <delete_buddy_space>
  802f8c:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  802f8f:	e9 af 00 00 00       	jmp    803043 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  802f94:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  802f98:	75 17                	jne    802fb1 <free_block+0x18a>
  802f9a:	83 ec 04             	sub    $0x4,%esp
  802f9d:	68 18 43 80 00       	push   $0x804318
  802fa2:	68 8d 00 00 00       	push   $0x8d
  802fa7:	68 3b 43 80 00       	push   $0x80433b
  802fac:	e8 56 d9 ff ff       	call   800907 <_panic>
  802fb1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fb4:	8a 00                	mov    (%eax),%al
  802fb6:	0f b6 c0             	movzbl %al,%eax
  802fb9:	c1 e0 04             	shl    $0x4,%eax
  802fbc:	05 60 50 80 00       	add    $0x805060,%eax
  802fc1:	8b 10                	mov    (%eax),%edx
  802fc3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fc6:	89 50 02             	mov    %edx,0x2(%eax)
  802fc9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fcc:	8b 40 02             	mov    0x2(%eax),%eax
  802fcf:	85 c0                	test   %eax,%eax
  802fd1:	74 1a                	je     802fed <free_block+0x1c6>
  802fd3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fd6:	8a 00                	mov    (%eax),%al
  802fd8:	0f b6 c0             	movzbl %al,%eax
  802fdb:	c1 e0 04             	shl    $0x4,%eax
  802fde:	05 60 50 80 00       	add    $0x805060,%eax
  802fe3:	8b 00                	mov    (%eax),%eax
  802fe5:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802fe8:	89 50 06             	mov    %edx,0x6(%eax)
  802feb:	eb 16                	jmp    803003 <free_block+0x1dc>
  802fed:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ff0:	8a 00                	mov    (%eax),%al
  802ff2:	0f b6 c0             	movzbl %al,%eax
  802ff5:	c1 e0 04             	shl    $0x4,%eax
  802ff8:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  802ffe:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803001:	89 02                	mov    %eax,(%edx)
  803003:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803006:	8a 00                	mov    (%eax),%al
  803008:	0f b6 c0             	movzbl %al,%eax
  80300b:	c1 e0 04             	shl    $0x4,%eax
  80300e:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  803014:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803017:	89 02                	mov    %eax,(%edx)
  803019:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80301c:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803023:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803026:	8a 00                	mov    (%eax),%al
  803028:	0f b6 c0             	movzbl %al,%eax
  80302b:	89 c2                	mov    %eax,%edx
  80302d:	c1 e2 04             	shl    $0x4,%edx
  803030:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  803036:	8b 12                	mov    (%edx),%edx
  803038:	42                   	inc    %edx
  803039:	c1 e0 04             	shl    $0x4,%eax
  80303c:	05 6c 50 80 00       	add    $0x80506c,%eax
  803041:	89 10                	mov    %edx,(%eax)
}
  803043:	90                   	nop
  803044:	c9                   	leave  
  803045:	c3                   	ret    

00803046 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  803046:	55                   	push   %ebp
  803047:	89 e5                	mov    %esp,%ebp
  803049:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if(va==NULL) return alloc_block(newSize);
  80304c:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803050:	75 13                	jne    803065 <realloc_block+0x1f>
  803052:	83 ec 0c             	sub    $0xc,%esp
  803055:	ff 75 0c             	pushl  0xc(%ebp)
  803058:	e8 14 f9 ff ff       	call   802971 <alloc_block>
  80305d:	83 c4 10             	add    $0x10,%esp
  803060:	e9 a7 03 00 00       	jmp    80340c <realloc_block+0x3c6>
	if(newSize==0){
  803065:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  803069:	75 18                	jne    803083 <realloc_block+0x3d>
		free_block(va);
  80306b:	83 ec 0c             	sub    $0xc,%esp
  80306e:	ff 75 08             	pushl  0x8(%ebp)
  803071:	e8 b1 fd ff ff       	call   802e27 <free_block>
  803076:	83 c4 10             	add    $0x10,%esp
		return NULL;
  803079:	b8 00 00 00 00       	mov    $0x0,%eax
  80307e:	e9 89 03 00 00       	jmp    80340c <realloc_block+0x3c6>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
  803083:	8b 45 08             	mov    0x8(%ebp),%eax
  803086:	83 e8 0a             	sub    $0xa,%eax
  803089:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
  80308c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80308f:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 real_size= newSize+META_DATA_SIZE;
  803092:	8b 45 0c             	mov    0xc(%ebp),%eax
  803095:	83 c0 0a             	add    $0xa,%eax
  803098:	89 45 dc             	mov    %eax,-0x24(%ebp)
	int needed_level=-1;
  80309b:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  8030a2:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  8030a9:	eb 1e                	jmp    8030c9 <realloc_block+0x83>
		if(BLOCK_SIZE(i)>=real_size){
  8030ab:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030ae:	ba 01 00 00 00       	mov    $0x1,%edx
  8030b3:	88 c1                	mov    %al,%cl
  8030b5:	d3 e2                	shl    %cl,%edx
  8030b7:	89 d0                	mov    %edx,%eax
  8030b9:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8030bc:	72 08                	jb     8030c6 <realloc_block+0x80>
			needed_level=i;
  8030be:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030c1:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  8030c4:	eb 09                	jmp    8030cf <realloc_block+0x89>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
	uint32 real_size= newSize+META_DATA_SIZE;
	int needed_level=-1;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  8030c6:	ff 45 f0             	incl   -0x10(%ebp)
  8030c9:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  8030cd:	7e dc                	jle    8030ab <realloc_block+0x65>
		if(BLOCK_SIZE(i)>=real_size){
			needed_level=i;
			break;
		}
	}
	if(needed_level==-1) return NULL;
  8030cf:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  8030d3:	75 0a                	jne    8030df <realloc_block+0x99>
  8030d5:	b8 00 00 00 00       	mov    $0x0,%eax
  8030da:	e9 2d 03 00 00       	jmp    80340c <realloc_block+0x3c6>
	if(needed_level<=cur->level){
  8030df:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8030e2:	8a 00                	mov    (%eax),%al
  8030e4:	0f b6 c0             	movzbl %al,%eax
  8030e7:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8030ea:	0f 8c 0b 01 00 00    	jl     8031fb <realloc_block+0x1b5>
		while(cur->level>needed_level){
  8030f0:	e9 ed 00 00 00       	jmp    8031e2 <realloc_block+0x19c>
			uint32 baddress= (address^BLOCK_SIZE((cur->level-1)));
  8030f5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8030f8:	8a 00                	mov    (%eax),%al
  8030fa:	0f b6 c0             	movzbl %al,%eax
  8030fd:	48                   	dec    %eax
  8030fe:	ba 01 00 00 00       	mov    $0x1,%edx
  803103:	88 c1                	mov    %al,%cl
  803105:	d3 e2                	shl    %cl,%edx
  803107:	89 d0                	mov    %edx,%eax
  803109:	33 45 e4             	xor    -0x1c(%ebp),%eax
  80310c:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)baddress;
  80310f:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803112:	89 45 d4             	mov    %eax,-0x2c(%ebp)
			cur->level--;
  803115:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803118:	8a 00                	mov    (%eax),%al
  80311a:	8d 50 ff             	lea    -0x1(%eax),%edx
  80311d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803120:	88 10                	mov    %dl,(%eax)
			buddy->level=cur->level;
  803122:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803125:	8a 10                	mov    (%eax),%dl
  803127:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80312a:	88 10                	mov    %dl,(%eax)
			buddy->is_free=1;
  80312c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80312f:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
  803133:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  803137:	75 17                	jne    803150 <realloc_block+0x10a>
  803139:	83 ec 04             	sub    $0x4,%esp
  80313c:	68 18 43 80 00       	push   $0x804318
  803141:	68 b4 00 00 00       	push   $0xb4
  803146:	68 3b 43 80 00       	push   $0x80433b
  80314b:	e8 b7 d7 ff ff       	call   800907 <_panic>
  803150:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803153:	8a 00                	mov    (%eax),%al
  803155:	0f b6 c0             	movzbl %al,%eax
  803158:	c1 e0 04             	shl    $0x4,%eax
  80315b:	05 60 50 80 00       	add    $0x805060,%eax
  803160:	8b 10                	mov    (%eax),%edx
  803162:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803165:	89 50 02             	mov    %edx,0x2(%eax)
  803168:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80316b:	8b 40 02             	mov    0x2(%eax),%eax
  80316e:	85 c0                	test   %eax,%eax
  803170:	74 1a                	je     80318c <realloc_block+0x146>
  803172:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803175:	8a 00                	mov    (%eax),%al
  803177:	0f b6 c0             	movzbl %al,%eax
  80317a:	c1 e0 04             	shl    $0x4,%eax
  80317d:	05 60 50 80 00       	add    $0x805060,%eax
  803182:	8b 00                	mov    (%eax),%eax
  803184:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  803187:	89 50 06             	mov    %edx,0x6(%eax)
  80318a:	eb 16                	jmp    8031a2 <realloc_block+0x15c>
  80318c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80318f:	8a 00                	mov    (%eax),%al
  803191:	0f b6 c0             	movzbl %al,%eax
  803194:	c1 e0 04             	shl    $0x4,%eax
  803197:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  80319d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8031a0:	89 02                	mov    %eax,(%edx)
  8031a2:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8031a5:	8a 00                	mov    (%eax),%al
  8031a7:	0f b6 c0             	movzbl %al,%eax
  8031aa:	c1 e0 04             	shl    $0x4,%eax
  8031ad:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  8031b3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8031b6:	89 02                	mov    %eax,(%edx)
  8031b8:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8031bb:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8031c2:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8031c5:	8a 00                	mov    (%eax),%al
  8031c7:	0f b6 c0             	movzbl %al,%eax
  8031ca:	89 c2                	mov    %eax,%edx
  8031cc:	c1 e2 04             	shl    $0x4,%edx
  8031cf:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  8031d5:	8b 12                	mov    (%edx),%edx
  8031d7:	42                   	inc    %edx
  8031d8:	c1 e0 04             	shl    $0x4,%eax
  8031db:	05 6c 50 80 00       	add    $0x80506c,%eax
  8031e0:	89 10                	mov    %edx,(%eax)
			break;
		}
	}
	if(needed_level==-1) return NULL;
	if(needed_level<=cur->level){
		while(cur->level>needed_level){
  8031e2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8031e5:	8a 00                	mov    (%eax),%al
  8031e7:	0f b6 c0             	movzbl %al,%eax
  8031ea:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8031ed:	0f 8f 02 ff ff ff    	jg     8030f5 <realloc_block+0xaf>
			cur->level--;
			buddy->level=cur->level;
			buddy->is_free=1;
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
		}
		return va;
  8031f3:	8b 45 08             	mov    0x8(%ebp),%eax
  8031f6:	e9 11 02 00 00       	jmp    80340c <realloc_block+0x3c6>
	}
	uint32 check_address=address;
  8031fb:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8031fe:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int check_level=cur->level;
  803201:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803204:	8a 00                	mov    (%eax),%al
  803206:	0f b6 c0             	movzbl %al,%eax
  803209:	89 45 e8             	mov    %eax,-0x18(%ebp)
	while(check_level<needed_level){
  80320c:	eb 42                	jmp    803250 <realloc_block+0x20a>
		uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  80320e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803211:	ba 01 00 00 00       	mov    $0x1,%edx
  803216:	88 c1                	mov    %al,%cl
  803218:	d3 e2                	shl    %cl,%edx
  80321a:	89 d0                	mov    %edx,%eax
  80321c:	33 45 ec             	xor    -0x14(%ebp),%eax
  80321f:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  803222:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803225:	89 45 cc             	mov    %eax,-0x34(%ebp)
		if(buddy->is_free==1 && buddy->level==check_level){
  803228:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80322b:	8a 40 01             	mov    0x1(%eax),%al
  80322e:	3c 01                	cmp    $0x1,%al
  803230:	75 26                	jne    803258 <realloc_block+0x212>
  803232:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803235:	8a 00                	mov    (%eax),%al
  803237:	0f b6 c0             	movzbl %al,%eax
  80323a:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80323d:	75 19                	jne    803258 <realloc_block+0x212>
			if(buddy_address<check_address) check_address=buddy_address;
  80323f:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803242:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  803245:	73 06                	jae    80324d <realloc_block+0x207>
  803247:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80324a:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  80324d:	ff 45 e8             	incl   -0x18(%ebp)
		}
		return va;
	}
	uint32 check_address=address;
	int check_level=cur->level;
	while(check_level<needed_level){
  803250:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803253:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803256:	7c b6                	jl     80320e <realloc_block+0x1c8>
			check_level++;
		}
		else break;

	}
	if(check_level==needed_level){
  803258:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80325b:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80325e:	0f 85 56 01 00 00    	jne    8033ba <realloc_block+0x374>
		check_address=address;
  803264:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803267:	89 45 ec             	mov    %eax,-0x14(%ebp)
		check_level=cur->level;
  80326a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80326d:	8a 00                	mov    (%eax),%al
  80326f:	0f b6 c0             	movzbl %al,%eax
  803272:	89 45 e8             	mov    %eax,-0x18(%ebp)
		while(check_level<needed_level){
  803275:	e9 e4 00 00 00       	jmp    80335e <realloc_block+0x318>
			uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  80327a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80327d:	ba 01 00 00 00       	mov    $0x1,%edx
  803282:	88 c1                	mov    %al,%cl
  803284:	d3 e2                	shl    %cl,%edx
  803286:	89 d0                	mov    %edx,%eax
  803288:	33 45 ec             	xor    -0x14(%ebp),%eax
  80328b:	89 45 c8             	mov    %eax,-0x38(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  80328e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803291:	89 45 c4             	mov    %eax,-0x3c(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  803294:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  803298:	75 17                	jne    8032b1 <realloc_block+0x26b>
  80329a:	83 ec 04             	sub    $0x4,%esp
  80329d:	68 53 43 80 00       	push   $0x804353
  8032a2:	68 ca 00 00 00       	push   $0xca
  8032a7:	68 3b 43 80 00       	push   $0x80433b
  8032ac:	e8 56 d6 ff ff       	call   800907 <_panic>
  8032b1:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8032b4:	8b 40 02             	mov    0x2(%eax),%eax
  8032b7:	85 c0                	test   %eax,%eax
  8032b9:	74 11                	je     8032cc <realloc_block+0x286>
  8032bb:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8032be:	8b 40 02             	mov    0x2(%eax),%eax
  8032c1:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  8032c4:	8b 52 06             	mov    0x6(%edx),%edx
  8032c7:	89 50 06             	mov    %edx,0x6(%eax)
  8032ca:	eb 19                	jmp    8032e5 <realloc_block+0x29f>
  8032cc:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8032cf:	8a 00                	mov    (%eax),%al
  8032d1:	0f b6 d0             	movzbl %al,%edx
  8032d4:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8032d7:	8b 40 06             	mov    0x6(%eax),%eax
  8032da:	c1 e2 04             	shl    $0x4,%edx
  8032dd:	81 c2 64 50 80 00    	add    $0x805064,%edx
  8032e3:	89 02                	mov    %eax,(%edx)
  8032e5:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8032e8:	8b 40 06             	mov    0x6(%eax),%eax
  8032eb:	85 c0                	test   %eax,%eax
  8032ed:	74 11                	je     803300 <realloc_block+0x2ba>
  8032ef:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8032f2:	8b 40 06             	mov    0x6(%eax),%eax
  8032f5:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  8032f8:	8b 52 02             	mov    0x2(%edx),%edx
  8032fb:	89 50 02             	mov    %edx,0x2(%eax)
  8032fe:	eb 19                	jmp    803319 <realloc_block+0x2d3>
  803300:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803303:	8a 00                	mov    (%eax),%al
  803305:	0f b6 d0             	movzbl %al,%edx
  803308:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80330b:	8b 40 02             	mov    0x2(%eax),%eax
  80330e:	c1 e2 04             	shl    $0x4,%edx
  803311:	81 c2 60 50 80 00    	add    $0x805060,%edx
  803317:	89 02                	mov    %eax,(%edx)
  803319:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80331c:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803323:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803326:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80332d:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803330:	8a 00                	mov    (%eax),%al
  803332:	0f b6 c0             	movzbl %al,%eax
  803335:	89 c2                	mov    %eax,%edx
  803337:	c1 e2 04             	shl    $0x4,%edx
  80333a:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  803340:	8b 12                	mov    (%edx),%edx
  803342:	4a                   	dec    %edx
  803343:	c1 e0 04             	shl    $0x4,%eax
  803346:	05 6c 50 80 00       	add    $0x80506c,%eax
  80334b:	89 10                	mov    %edx,(%eax)
			if(buddy_address<check_address) check_address=buddy_address;
  80334d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803350:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  803353:	73 06                	jae    80335b <realloc_block+0x315>
  803355:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803358:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  80335b:	ff 45 e8             	incl   -0x18(%ebp)

	}
	if(check_level==needed_level){
		check_address=address;
		check_level=cur->level;
		while(check_level<needed_level){
  80335e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803361:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803364:	0f 8c 10 ff ff ff    	jl     80327a <realloc_block+0x234>
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
			if(buddy_address<check_address) check_address=buddy_address;
			check_level++;
		}
		void *ret_address= (void *)(check_address+META_DATA_SIZE);
  80336a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80336d:	83 c0 0a             	add    $0xa,%eax
  803370:	89 45 c0             	mov    %eax,-0x40(%ebp)
		if(va!=ret_address) memmove(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  803373:	8b 45 08             	mov    0x8(%ebp),%eax
  803376:	3b 45 c0             	cmp    -0x40(%ebp),%eax
  803379:	74 23                	je     80339e <realloc_block+0x358>
  80337b:	83 ec 0c             	sub    $0xc,%esp
  80337e:	ff 75 08             	pushl  0x8(%ebp)
  803381:	e8 bb f5 ff ff       	call   802941 <get_block_size>
  803386:	83 c4 10             	add    $0x10,%esp
  803389:	83 e8 0a             	sub    $0xa,%eax
  80338c:	83 ec 04             	sub    $0x4,%esp
  80338f:	50                   	push   %eax
  803390:	ff 75 08             	pushl  0x8(%ebp)
  803393:	ff 75 c0             	pushl  -0x40(%ebp)
  803396:	e8 1c e2 ff ff       	call   8015b7 <memmove>
  80339b:	83 c4 10             	add    $0x10,%esp
		struct BlockMetaData *final = (struct BlockMetaData *) check_address;
  80339e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8033a1:	89 45 bc             	mov    %eax,-0x44(%ebp)
		final->level=needed_level;
  8033a4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8033a7:	88 c2                	mov    %al,%dl
  8033a9:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8033ac:	88 10                	mov    %dl,(%eax)
		final->is_free=0;
  8033ae:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8033b1:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		return ret_address;
  8033b5:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8033b8:	eb 52                	jmp    80340c <realloc_block+0x3c6>
	}
	void *ret_address=alloc_block(newSize);
  8033ba:	83 ec 0c             	sub    $0xc,%esp
  8033bd:	ff 75 0c             	pushl  0xc(%ebp)
  8033c0:	e8 ac f5 ff ff       	call   802971 <alloc_block>
  8033c5:	83 c4 10             	add    $0x10,%esp
  8033c8:	89 45 b8             	mov    %eax,-0x48(%ebp)
	if(ret_address!=NULL){
  8033cb:	83 7d b8 00          	cmpl   $0x0,-0x48(%ebp)
  8033cf:	74 36                	je     803407 <realloc_block+0x3c1>
		memcpy(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  8033d1:	83 ec 0c             	sub    $0xc,%esp
  8033d4:	ff 75 08             	pushl  0x8(%ebp)
  8033d7:	e8 65 f5 ff ff       	call   802941 <get_block_size>
  8033dc:	83 c4 10             	add    $0x10,%esp
  8033df:	83 e8 0a             	sub    $0xa,%eax
  8033e2:	83 ec 04             	sub    $0x4,%esp
  8033e5:	50                   	push   %eax
  8033e6:	ff 75 08             	pushl  0x8(%ebp)
  8033e9:	ff 75 b8             	pushl  -0x48(%ebp)
  8033ec:	e8 4e e1 ff ff       	call   80153f <memcpy>
  8033f1:	83 c4 10             	add    $0x10,%esp
		free_block(va);
  8033f4:	83 ec 0c             	sub    $0xc,%esp
  8033f7:	ff 75 08             	pushl  0x8(%ebp)
  8033fa:	e8 28 fa ff ff       	call   802e27 <free_block>
  8033ff:	83 c4 10             	add    $0x10,%esp
		return ret_address;
  803402:	8b 45 b8             	mov    -0x48(%ebp),%eax
  803405:	eb 05                	jmp    80340c <realloc_block+0x3c6>
	}
	return NULL;
  803407:	b8 00 00 00 00       	mov    $0x0,%eax

}
  80340c:	c9                   	leave  
  80340d:	c3                   	ret    

0080340e <ipc_create_data_message>:


/********************/
/*User IPC Functions*/
/********************/
int ipc_create_data_message(uint8 *data, uint16 length, struct Message* msg){
  80340e:	55                   	push   %ebp
  80340f:	89 e5                	mov    %esp,%ebp
  803411:	83 ec 14             	sub    $0x14,%esp
  803414:	8b 45 0c             	mov    0xc(%ebp),%eax
  803417:	66 89 45 ec          	mov    %ax,-0x14(%ebp)
    int i = 0;
  80341b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
    if (msg==NULL || data==NULL || length==0 ||length>MSG_MAX_SIZE ) {
  803422:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  803426:	74 15                	je     80343d <ipc_create_data_message+0x2f>
  803428:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80342c:	74 0f                	je     80343d <ipc_create_data_message+0x2f>
  80342e:	66 83 7d ec 00       	cmpw   $0x0,-0x14(%ebp)
  803433:	74 08                	je     80343d <ipc_create_data_message+0x2f>
  803435:	66 81 7d ec 80 00    	cmpw   $0x80,-0x14(%ebp)
  80343b:	76 07                	jbe    803444 <ipc_create_data_message+0x36>
        return E_MB_INV_MSG;
  80343d:	b8 f7 ff ff ff       	mov    $0xfffffff7,%eax
  803442:	eb 3e                	jmp    803482 <ipc_create_data_message+0x74>
    }
    msg->type = MSG_DATA;
  803444:	8b 45 10             	mov    0x10(%ebp),%eax
  803447:	c6 40 08 01          	movb   $0x1,0x8(%eax)
    while(i<length){
  80344b:	eb 1a                	jmp    803467 <ipc_create_data_message+0x59>
        msg->data[i] = data[i];
  80344d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  803450:	8b 45 08             	mov    0x8(%ebp),%eax
  803453:	01 d0                	add    %edx,%eax
  803455:	8a 00                	mov    (%eax),%al
  803457:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80345a:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80345d:	01 ca                	add    %ecx,%edx
  80345f:	83 c2 09             	add    $0x9,%edx
  803462:	88 02                	mov    %al,(%edx)
        i++;
  803464:	ff 45 fc             	incl   -0x4(%ebp)
    int i = 0;
    if (msg==NULL || data==NULL || length==0 ||length>MSG_MAX_SIZE ) {
        return E_MB_INV_MSG;
    }
    msg->type = MSG_DATA;
    while(i<length){
  803467:	0f b7 45 ec          	movzwl -0x14(%ebp),%eax
  80346b:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80346e:	7f dd                	jg     80344d <ipc_create_data_message+0x3f>
        msg->data[i] = data[i];
        i++;
    }
    msg->length = length;
  803470:	8b 55 10             	mov    0x10(%ebp),%edx
  803473:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803476:	66 89 82 89 00 00 00 	mov    %ax,0x89(%edx)
    return 0;
  80347d:	b8 00 00 00 00       	mov    $0x0,%eax
}
  803482:	c9                   	leave  
  803483:	c3                   	ret    

00803484 <ipc_send>:

int ipc_send(uint32 destMailboxHandle,struct Message *msg){
  803484:	55                   	push   %ebp
  803485:	89 e5                	mov    %esp,%ebp
  803487:	53                   	push   %ebx
  803488:	83 ec 04             	sub    $0x4,%esp
    if(msg==NULL || msg->length>MSG_MAX_SIZE || msg->senderID != sys_getenvid()){
  80348b:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80348f:	74 1e                	je     8034af <ipc_send+0x2b>
  803491:	8b 45 0c             	mov    0xc(%ebp),%eax
  803494:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  80349b:	66 3d 80 00          	cmp    $0x80,%ax
  80349f:	77 0e                	ja     8034af <ipc_send+0x2b>
  8034a1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8034a4:	8b 18                	mov    (%eax),%ebx
  8034a6:	e8 67 f1 ff ff       	call   802612 <sys_getenvid>
  8034ab:	39 c3                	cmp    %eax,%ebx
  8034ad:	74 07                	je     8034b6 <ipc_send+0x32>
        return E_MB_OPER_FAILED;
  8034af:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  8034b4:	eb 2e                	jmp    8034e4 <ipc_send+0x60>
    }
    if(sys_ipc_send(destMailboxHandle, msg) != 0){
  8034b6:	83 ec 08             	sub    $0x8,%esp
  8034b9:	ff 75 0c             	pushl  0xc(%ebp)
  8034bc:	ff 75 08             	pushl  0x8(%ebp)
  8034bf:	e8 ec 02 00 00       	call   8037b0 <sys_ipc_send>
  8034c4:	83 c4 10             	add    $0x10,%esp
  8034c7:	85 c0                	test   %eax,%eax
  8034c9:	74 14                	je     8034df <ipc_send+0x5b>
        panic("Error");
  8034cb:	83 ec 04             	sub    $0x4,%esp
  8034ce:	68 74 43 80 00       	push   $0x804374
  8034d3:	6a 22                	push   $0x22
  8034d5:	68 7a 43 80 00       	push   $0x80437a
  8034da:	e8 28 d4 ff ff       	call   800907 <_panic>
    }
    return 0;
  8034df:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8034e4:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8034e7:	c9                   	leave  
  8034e8:	c3                   	ret    

008034e9 <ipc_receive>:

int ipc_receive(uint32 srcMailboxHandle,struct Message *msg){
  8034e9:	55                   	push   %ebp
  8034ea:	89 e5                	mov    %esp,%ebp
  8034ec:	53                   	push   %ebx
  8034ed:	83 ec 04             	sub    $0x4,%esp
    if(msg==NULL || msg->length>MSG_MAX_SIZE || (msg->receiverID != sys_getenvid() && msg->receiverID != UINT_MAX)){
  8034f0:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8034f4:	74 2a                	je     803520 <ipc_receive+0x37>
  8034f6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8034f9:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  803500:	66 3d 80 00          	cmp    $0x80,%ax
  803504:	77 1a                	ja     803520 <ipc_receive+0x37>
  803506:	8b 45 0c             	mov    0xc(%ebp),%eax
  803509:	8b 58 04             	mov    0x4(%eax),%ebx
  80350c:	e8 01 f1 ff ff       	call   802612 <sys_getenvid>
  803511:	39 c3                	cmp    %eax,%ebx
  803513:	74 12                	je     803527 <ipc_receive+0x3e>
  803515:	8b 45 0c             	mov    0xc(%ebp),%eax
  803518:	8b 40 04             	mov    0x4(%eax),%eax
  80351b:	83 f8 ff             	cmp    $0xffffffff,%eax
  80351e:	74 07                	je     803527 <ipc_receive+0x3e>
    return E_MB_OPER_FAILED;
  803520:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  803525:	eb 2e                	jmp    803555 <ipc_receive+0x6c>
     }
     if(sys_ipc_receive(srcMailboxHandle,msg)!=0){
  803527:	83 ec 08             	sub    $0x8,%esp
  80352a:	ff 75 0c             	pushl  0xc(%ebp)
  80352d:	ff 75 08             	pushl  0x8(%ebp)
  803530:	e8 9d 02 00 00       	call   8037d2 <sys_ipc_receive>
  803535:	83 c4 10             	add    $0x10,%esp
  803538:	85 c0                	test   %eax,%eax
  80353a:	74 14                	je     803550 <ipc_receive+0x67>
    panic("Error");
  80353c:	83 ec 04             	sub    $0x4,%esp
  80353f:	68 74 43 80 00       	push   $0x804374
  803544:	6a 2c                	push   $0x2c
  803546:	68 7a 43 80 00       	push   $0x80437a
  80354b:	e8 b7 d3 ff ff       	call   800907 <_panic>
     }
    return 0;
  803550:	b8 00 00 00 00       	mov    $0x0,%eax

}
  803555:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  803558:	c9                   	leave  
  803559:	c3                   	ret    

0080355a <ipc_broadcast>:

int ipc_broadcast(uint32 destMailboxHandle, struct Message *msg)
{
  80355a:	55                   	push   %ebp
  80355b:	89 e5                	mov    %esp,%ebp
  80355d:	53                   	push   %ebx
  80355e:	83 ec 14             	sub    $0x14,%esp
  int ret;

  if (msg == NULL || msg->senderID != sys_getenvid() || msg->receiverID != UINT_MAX)
  803561:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  803565:	74 19                	je     803580 <ipc_broadcast+0x26>
  803567:	8b 45 0c             	mov    0xc(%ebp),%eax
  80356a:	8b 18                	mov    (%eax),%ebx
  80356c:	e8 a1 f0 ff ff       	call   802612 <sys_getenvid>
  803571:	39 c3                	cmp    %eax,%ebx
  803573:	75 0b                	jne    803580 <ipc_broadcast+0x26>
  803575:	8b 45 0c             	mov    0xc(%ebp),%eax
  803578:	8b 40 04             	mov    0x4(%eax),%eax
  80357b:	83 f8 ff             	cmp    $0xffffffff,%eax
  80357e:	74 07                	je     803587 <ipc_broadcast+0x2d>
    return E_MB_OPER_FAILED;
  803580:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  803585:	eb 56                	jmp    8035dd <ipc_broadcast+0x83>

  if (msg->type == MSG_DATA && (msg->length == 0 || msg->length > MSG_MAX_SIZE))
  803587:	8b 45 0c             	mov    0xc(%ebp),%eax
  80358a:	8a 40 08             	mov    0x8(%eax),%al
  80358d:	3c 01                	cmp    $0x1,%al
  80358f:	75 26                	jne    8035b7 <ipc_broadcast+0x5d>
  803591:	8b 45 0c             	mov    0xc(%ebp),%eax
  803594:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  80359b:	66 85 c0             	test   %ax,%ax
  80359e:	74 10                	je     8035b0 <ipc_broadcast+0x56>
  8035a0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8035a3:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  8035aa:	66 3d 80 00          	cmp    $0x80,%ax
  8035ae:	76 07                	jbe    8035b7 <ipc_broadcast+0x5d>
    return E_MB_OPER_FAILED;
  8035b0:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  8035b5:	eb 26                	jmp    8035dd <ipc_broadcast+0x83>

  ret = sys_ipc_broadcast(destMailboxHandle, msg);
  8035b7:	83 ec 08             	sub    $0x8,%esp
  8035ba:	ff 75 0c             	pushl  0xc(%ebp)
  8035bd:	ff 75 08             	pushl  0x8(%ebp)
  8035c0:	e8 2f 02 00 00       	call   8037f4 <sys_ipc_broadcast>
  8035c5:	83 c4 10             	add    $0x10,%esp
  8035c8:	89 45 f4             	mov    %eax,-0xc(%ebp)
  if (ret < 0)
  8035cb:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8035cf:	79 07                	jns    8035d8 <ipc_broadcast+0x7e>
    return E_MB_OPER_FAILED;
  8035d1:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  8035d6:	eb 05                	jmp    8035dd <ipc_broadcast+0x83>

  return 0;
  8035d8:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8035dd:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8035e0:	c9                   	leave  
  8035e1:	c3                   	ret    

008035e2 <ipc_create_mailbox>:

/******************************************************************************/
int ipc_create_mailbox(char *mailboxName)
{
  8035e2:	55                   	push   %ebp
  8035e3:	89 e5                	mov    %esp,%ebp
  8035e5:	83 ec 18             	sub    $0x18,%esp
  int ret;

  /* 1. If env list of handles is full, print error and fail. */
  if (LIST_SIZE(&(myEnv->mailboxHandles.mailbox_handles_list)) == MB_MAX_HANDLES)
  8035e8:	a1 20 50 80 00       	mov    0x805020,%eax
  8035ed:	8b 80 60 11 00 00    	mov    0x1160(%eax),%eax
  8035f3:	83 f8 20             	cmp    $0x20,%eax
  8035f6:	75 22                	jne    80361a <ipc_create_mailbox+0x38>
  {
    cprintf_colored(TEXT_ERROR_CLR, "[%d] run out of mailbox handles! can't create more\n", myEnv->env_id);
  8035f8:	a1 20 50 80 00       	mov    0x805020,%eax
  8035fd:	8b 40 08             	mov    0x8(%eax),%eax
  803600:	83 ec 04             	sub    $0x4,%esp
  803603:	50                   	push   %eax
  803604:	68 84 43 80 00       	push   $0x804384
  803609:	6a 7c                	push   $0x7c
  80360b:	e8 f2 d5 ff ff       	call   800c02 <cprintf_colored>
  803610:	83 c4 10             	add    $0x10,%esp
    return E_MB_OPER_FAILED;
  803613:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  803618:	eb 21                	jmp    80363b <ipc_create_mailbox+0x59>
  }

  /* 2. Call sys_ipc_create_mailbox(). */
  ret = sys_ipc_create_mailbox(mailboxName);
  80361a:	83 ec 0c             	sub    $0xc,%esp
  80361d:	ff 75 08             	pushl  0x8(%ebp)
  803620:	e8 4a 01 00 00       	call   80376f <sys_ipc_create_mailbox>
  803625:	83 c4 10             	add    $0x10,%esp
  803628:	89 45 f4             	mov    %eax,-0xc(%ebp)

  /* 3. Negative -> failure; otherwise ret IS the mailbox handle. */
  if (ret < 0)
  80362b:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80362f:	79 07                	jns    803638 <ipc_create_mailbox+0x56>
    return E_MB_OPER_FAILED;
  803631:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  803636:	eb 03                	jmp    80363b <ipc_create_mailbox+0x59>
  return ret;
  803638:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  80363b:	c9                   	leave  
  80363c:	c3                   	ret    

0080363d <ipc_delete_mailbox>:

int ipc_delete_mailbox(uint32 mailboxHandle)
{
  80363d:	55                   	push   %ebp
  80363e:	89 e5                	mov    %esp,%ebp
  803640:	83 ec 18             	sub    $0x18,%esp
  int ret = sys_ipc_delete_mailbox(mailboxHandle);
  803643:	83 ec 0c             	sub    $0xc,%esp
  803646:	ff 75 08             	pushl  0x8(%ebp)
  803649:	e8 42 01 00 00       	call   803790 <sys_ipc_delete_mailbox>
  80364e:	83 c4 10             	add    $0x10,%esp
  803651:	89 45 f4             	mov    %eax,-0xc(%ebp)

  if (ret < 0)
  803654:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  803658:	79 07                	jns    803661 <ipc_delete_mailbox+0x24>
    return E_MB_OPER_FAILED;
  80365a:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  80365f:	eb 05                	jmp    803666 <ipc_delete_mailbox+0x29>
  return 0;
  803661:	b8 00 00 00 00       	mov    $0x0,%eax
}
  803666:	c9                   	leave  
  803667:	c3                   	ret    

00803668 <ipc_connect>:

int ipc_connect(uint32 ownerID, char *mailboxName, uint8 connectType)
{
  803668:	55                   	push   %ebp
  803669:	89 e5                	mov    %esp,%ebp
  80366b:	83 ec 28             	sub    $0x28,%esp
  80366e:	8b 45 10             	mov    0x10(%ebp),%eax
  803671:	88 45 e4             	mov    %al,-0x1c(%ebp)
  int ret;

  /* 1. The owner cannot connect to its own mailbox. */
  if (connectType == MB_OWNER)
  803674:	80 7d e4 01          	cmpb   $0x1,-0x1c(%ebp)
  803678:	75 22                	jne    80369c <ipc_connect+0x34>
  {
    cprintf_colored(TEXT_ERROR_CLR, "[%d] is already the owner of %s mailbox! can't connect to it\n", myEnv->env_id, mailboxName);
  80367a:	a1 20 50 80 00       	mov    0x805020,%eax
  80367f:	8b 40 08             	mov    0x8(%eax),%eax
  803682:	ff 75 0c             	pushl  0xc(%ebp)
  803685:	50                   	push   %eax
  803686:	68 b8 43 80 00       	push   $0x8043b8
  80368b:	6a 7c                	push   $0x7c
  80368d:	e8 70 d5 ff ff       	call   800c02 <cprintf_colored>
  803692:	83 c4 10             	add    $0x10,%esp
    return E_MB_OPER_FAILED;
  803695:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  80369a:	eb 5b                	jmp    8036f7 <ipc_connect+0x8f>
  }

  /* 2. If env list of handles is full, print error and fail. */
  if (LIST_SIZE(&(myEnv->mailboxHandles.mailbox_handles_list)) == MB_MAX_HANDLES)
  80369c:	a1 20 50 80 00       	mov    0x805020,%eax
  8036a1:	8b 80 60 11 00 00    	mov    0x1160(%eax),%eax
  8036a7:	83 f8 20             	cmp    $0x20,%eax
  8036aa:	75 22                	jne    8036ce <ipc_connect+0x66>
  {
    cprintf_colored(TEXT_ERROR_CLR, "[%d] run out of mailbox handles! can't connect more\n", myEnv->env_id);
  8036ac:	a1 20 50 80 00       	mov    0x805020,%eax
  8036b1:	8b 40 08             	mov    0x8(%eax),%eax
  8036b4:	83 ec 04             	sub    $0x4,%esp
  8036b7:	50                   	push   %eax
  8036b8:	68 f8 43 80 00       	push   $0x8043f8
  8036bd:	6a 7c                	push   $0x7c
  8036bf:	e8 3e d5 ff ff       	call   800c02 <cprintf_colored>
  8036c4:	83 c4 10             	add    $0x10,%esp
    return E_MB_OPER_FAILED;
  8036c7:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  8036cc:	eb 29                	jmp    8036f7 <ipc_connect+0x8f>
  }

  /* 3. Call sys_ipc_connect(). */
  ret = sys_ipc_connect(ownerID, mailboxName, connectType);
  8036ce:	0f b6 45 e4          	movzbl -0x1c(%ebp),%eax
  8036d2:	83 ec 04             	sub    $0x4,%esp
  8036d5:	50                   	push   %eax
  8036d6:	ff 75 0c             	pushl  0xc(%ebp)
  8036d9:	ff 75 08             	pushl  0x8(%ebp)
  8036dc:	e8 43 00 00 00       	call   803724 <sys_ipc_connect>
  8036e1:	83 c4 10             	add    $0x10,%esp
  8036e4:	89 45 f4             	mov    %eax,-0xc(%ebp)

  /* 4. Negative -> failure; otherwise ret IS the mailbox handle. */
  if (ret < 0)
  8036e7:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8036eb:	79 07                	jns    8036f4 <ipc_connect+0x8c>
    return E_MB_OPER_FAILED;
  8036ed:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  8036f2:	eb 03                	jmp    8036f7 <ipc_connect+0x8f>
  return ret;
  8036f4:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8036f7:	c9                   	leave  
  8036f8:	c3                   	ret    

008036f9 <ipc_disconnect>:

int ipc_disconnect(uint32 mailboxHandle)
{
  8036f9:	55                   	push   %ebp
  8036fa:	89 e5                	mov    %esp,%ebp
  8036fc:	83 ec 18             	sub    $0x18,%esp
  int ret = sys_ipc_disconnect(mailboxHandle);
  8036ff:	83 ec 0c             	sub    $0xc,%esp
  803702:	ff 75 08             	pushl  0x8(%ebp)
  803705:	e8 45 00 00 00       	call   80374f <sys_ipc_disconnect>
  80370a:	83 c4 10             	add    $0x10,%esp
  80370d:	89 45 f4             	mov    %eax,-0xc(%ebp)

  if (ret < 0)
  803710:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  803714:	79 07                	jns    80371d <ipc_disconnect+0x24>
    return E_MB_OPER_FAILED;
  803716:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  80371b:	eb 05                	jmp    803722 <ipc_disconnect+0x29>
  return 0;
  80371d:	b8 00 00 00 00       	mov    $0x0,%eax
}
  803722:	c9                   	leave  
  803723:	c3                   	ret    

00803724 <sys_ipc_connect>:

/***********************/
/*User IPC System Calls*/
/***********************/
int sys_ipc_connect(uint32 ownerID, char *mailboxName, uint8 type)
{
  803724:	55                   	push   %ebp
  803725:	89 e5                	mov    %esp,%ebp
  803727:	83 ec 18             	sub    $0x18,%esp
  80372a:	8b 45 10             	mov    0x10(%ebp),%eax
  80372d:	88 45 f4             	mov    %al,-0xc(%ebp)
  return syscall(SYS_ipc_connect, ownerID, (uint32)mailboxName, (uint32)type, 0, 0);
  803730:	0f b6 55 f4          	movzbl -0xc(%ebp),%edx
  803734:	8b 45 0c             	mov    0xc(%ebp),%eax
  803737:	83 ec 08             	sub    $0x8,%esp
  80373a:	6a 00                	push   $0x0
  80373c:	6a 00                	push   $0x0
  80373e:	52                   	push   %edx
  80373f:	50                   	push   %eax
  803740:	ff 75 08             	pushl  0x8(%ebp)
  803743:	6a 2c                	push   $0x2c
  803745:	e8 fa eb ff ff       	call   802344 <syscall>
  80374a:	83 c4 20             	add    $0x20,%esp
}
  80374d:	c9                   	leave  
  80374e:	c3                   	ret    

0080374f <sys_ipc_disconnect>:
int sys_ipc_disconnect(uint32 mailboxHandle)
{
  80374f:	55                   	push   %ebp
  803750:	89 e5                	mov    %esp,%ebp
  803752:	83 ec 08             	sub    $0x8,%esp
  return syscall(SYS_ipc_disconnect, mailboxHandle, 0, 0, 0, 0);
  803755:	83 ec 08             	sub    $0x8,%esp
  803758:	6a 00                	push   $0x0
  80375a:	6a 00                	push   $0x0
  80375c:	6a 00                	push   $0x0
  80375e:	6a 00                	push   $0x0
  803760:	ff 75 08             	pushl  0x8(%ebp)
  803763:	6a 2d                	push   $0x2d
  803765:	e8 da eb ff ff       	call   802344 <syscall>
  80376a:	83 c4 20             	add    $0x20,%esp
}
  80376d:	c9                   	leave  
  80376e:	c3                   	ret    

0080376f <sys_ipc_create_mailbox>:
int sys_ipc_create_mailbox(char *mailboxName)
{
  80376f:	55                   	push   %ebp
  803770:	89 e5                	mov    %esp,%ebp
  803772:	83 ec 08             	sub    $0x8,%esp
  return syscall(SYS_ipc_create_mailbox, (uint32)mailboxName, 0, 0, 0, 0);
  803775:	8b 45 08             	mov    0x8(%ebp),%eax
  803778:	83 ec 08             	sub    $0x8,%esp
  80377b:	6a 00                	push   $0x0
  80377d:	6a 00                	push   $0x0
  80377f:	6a 00                	push   $0x0
  803781:	6a 00                	push   $0x0
  803783:	50                   	push   %eax
  803784:	6a 2e                	push   $0x2e
  803786:	e8 b9 eb ff ff       	call   802344 <syscall>
  80378b:	83 c4 20             	add    $0x20,%esp
}
  80378e:	c9                   	leave  
  80378f:	c3                   	ret    

00803790 <sys_ipc_delete_mailbox>:
int sys_ipc_delete_mailbox(uint32 mailboxHandle)
{
  803790:	55                   	push   %ebp
  803791:	89 e5                	mov    %esp,%ebp
  803793:	83 ec 08             	sub    $0x8,%esp
  return syscall(SYS_ipc_delete_mailbox, mailboxHandle, 0, 0, 0, 0);
  803796:	83 ec 08             	sub    $0x8,%esp
  803799:	6a 00                	push   $0x0
  80379b:	6a 00                	push   $0x0
  80379d:	6a 00                	push   $0x0
  80379f:	6a 00                	push   $0x0
  8037a1:	ff 75 08             	pushl  0x8(%ebp)
  8037a4:	6a 2f                	push   $0x2f
  8037a6:	e8 99 eb ff ff       	call   802344 <syscall>
  8037ab:	83 c4 20             	add    $0x20,%esp
}
  8037ae:	c9                   	leave  
  8037af:	c3                   	ret    

008037b0 <sys_ipc_send>:
int sys_ipc_send(uint32 destMailboxHandle, struct Message *msg)
{
  8037b0:	55                   	push   %ebp
  8037b1:	89 e5                	mov    %esp,%ebp
  8037b3:	83 ec 08             	sub    $0x8,%esp
  return syscall(SYS_ipc_send, destMailboxHandle, (uint32)msg, 0, 0, 0);
  8037b6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8037b9:	83 ec 08             	sub    $0x8,%esp
  8037bc:	6a 00                	push   $0x0
  8037be:	6a 00                	push   $0x0
  8037c0:	6a 00                	push   $0x0
  8037c2:	50                   	push   %eax
  8037c3:	ff 75 08             	pushl  0x8(%ebp)
  8037c6:	6a 30                	push   $0x30
  8037c8:	e8 77 eb ff ff       	call   802344 <syscall>
  8037cd:	83 c4 20             	add    $0x20,%esp
}
  8037d0:	c9                   	leave  
  8037d1:	c3                   	ret    

008037d2 <sys_ipc_receive>:
int sys_ipc_receive(uint32 srcMailboxHandle, struct Message *msg)
{
  8037d2:	55                   	push   %ebp
  8037d3:	89 e5                	mov    %esp,%ebp
  8037d5:	83 ec 08             	sub    $0x8,%esp
  return syscall(SYS_ipc_receive, srcMailboxHandle, (uint32)msg, 0, 0, 0);
  8037d8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8037db:	83 ec 08             	sub    $0x8,%esp
  8037de:	6a 00                	push   $0x0
  8037e0:	6a 00                	push   $0x0
  8037e2:	6a 00                	push   $0x0
  8037e4:	50                   	push   %eax
  8037e5:	ff 75 08             	pushl  0x8(%ebp)
  8037e8:	6a 31                	push   $0x31
  8037ea:	e8 55 eb ff ff       	call   802344 <syscall>
  8037ef:	83 c4 20             	add    $0x20,%esp
}
  8037f2:	c9                   	leave  
  8037f3:	c3                   	ret    

008037f4 <sys_ipc_broadcast>:
int sys_ipc_broadcast(uint32 destMailboxHandle, struct Message *msg)
{
  8037f4:	55                   	push   %ebp
  8037f5:	89 e5                	mov    %esp,%ebp
  8037f7:	83 ec 08             	sub    $0x8,%esp
  return syscall(SYS_ipc_broadcast, destMailboxHandle, (uint32)msg, 0, 0, 0);
  8037fa:	8b 45 0c             	mov    0xc(%ebp),%eax
  8037fd:	83 ec 08             	sub    $0x8,%esp
  803800:	6a 00                	push   $0x0
  803802:	6a 00                	push   $0x0
  803804:	6a 00                	push   $0x0
  803806:	50                   	push   %eax
  803807:	ff 75 08             	pushl  0x8(%ebp)
  80380a:	6a 32                	push   $0x32
  80380c:	e8 33 eb ff ff       	call   802344 <syscall>
  803811:	83 c4 20             	add    $0x20,%esp
}
  803814:	c9                   	leave  
  803815:	c3                   	ret    
  803816:	66 90                	xchg   %ax,%ax

00803818 <__udivdi3>:
  803818:	55                   	push   %ebp
  803819:	57                   	push   %edi
  80381a:	56                   	push   %esi
  80381b:	53                   	push   %ebx
  80381c:	83 ec 1c             	sub    $0x1c,%esp
  80381f:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  803823:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  803827:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80382b:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  80382f:	89 ca                	mov    %ecx,%edx
  803831:	89 f8                	mov    %edi,%eax
  803833:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  803837:	85 f6                	test   %esi,%esi
  803839:	75 2d                	jne    803868 <__udivdi3+0x50>
  80383b:	39 cf                	cmp    %ecx,%edi
  80383d:	77 65                	ja     8038a4 <__udivdi3+0x8c>
  80383f:	89 fd                	mov    %edi,%ebp
  803841:	85 ff                	test   %edi,%edi
  803843:	75 0b                	jne    803850 <__udivdi3+0x38>
  803845:	b8 01 00 00 00       	mov    $0x1,%eax
  80384a:	31 d2                	xor    %edx,%edx
  80384c:	f7 f7                	div    %edi
  80384e:	89 c5                	mov    %eax,%ebp
  803850:	31 d2                	xor    %edx,%edx
  803852:	89 c8                	mov    %ecx,%eax
  803854:	f7 f5                	div    %ebp
  803856:	89 c1                	mov    %eax,%ecx
  803858:	89 d8                	mov    %ebx,%eax
  80385a:	f7 f5                	div    %ebp
  80385c:	89 cf                	mov    %ecx,%edi
  80385e:	89 fa                	mov    %edi,%edx
  803860:	83 c4 1c             	add    $0x1c,%esp
  803863:	5b                   	pop    %ebx
  803864:	5e                   	pop    %esi
  803865:	5f                   	pop    %edi
  803866:	5d                   	pop    %ebp
  803867:	c3                   	ret    
  803868:	39 ce                	cmp    %ecx,%esi
  80386a:	77 28                	ja     803894 <__udivdi3+0x7c>
  80386c:	0f bd fe             	bsr    %esi,%edi
  80386f:	83 f7 1f             	xor    $0x1f,%edi
  803872:	75 40                	jne    8038b4 <__udivdi3+0x9c>
  803874:	39 ce                	cmp    %ecx,%esi
  803876:	72 0a                	jb     803882 <__udivdi3+0x6a>
  803878:	3b 44 24 08          	cmp    0x8(%esp),%eax
  80387c:	0f 87 9e 00 00 00    	ja     803920 <__udivdi3+0x108>
  803882:	b8 01 00 00 00       	mov    $0x1,%eax
  803887:	89 fa                	mov    %edi,%edx
  803889:	83 c4 1c             	add    $0x1c,%esp
  80388c:	5b                   	pop    %ebx
  80388d:	5e                   	pop    %esi
  80388e:	5f                   	pop    %edi
  80388f:	5d                   	pop    %ebp
  803890:	c3                   	ret    
  803891:	8d 76 00             	lea    0x0(%esi),%esi
  803894:	31 ff                	xor    %edi,%edi
  803896:	31 c0                	xor    %eax,%eax
  803898:	89 fa                	mov    %edi,%edx
  80389a:	83 c4 1c             	add    $0x1c,%esp
  80389d:	5b                   	pop    %ebx
  80389e:	5e                   	pop    %esi
  80389f:	5f                   	pop    %edi
  8038a0:	5d                   	pop    %ebp
  8038a1:	c3                   	ret    
  8038a2:	66 90                	xchg   %ax,%ax
  8038a4:	89 d8                	mov    %ebx,%eax
  8038a6:	f7 f7                	div    %edi
  8038a8:	31 ff                	xor    %edi,%edi
  8038aa:	89 fa                	mov    %edi,%edx
  8038ac:	83 c4 1c             	add    $0x1c,%esp
  8038af:	5b                   	pop    %ebx
  8038b0:	5e                   	pop    %esi
  8038b1:	5f                   	pop    %edi
  8038b2:	5d                   	pop    %ebp
  8038b3:	c3                   	ret    
  8038b4:	bd 20 00 00 00       	mov    $0x20,%ebp
  8038b9:	89 eb                	mov    %ebp,%ebx
  8038bb:	29 fb                	sub    %edi,%ebx
  8038bd:	89 f9                	mov    %edi,%ecx
  8038bf:	d3 e6                	shl    %cl,%esi
  8038c1:	89 c5                	mov    %eax,%ebp
  8038c3:	88 d9                	mov    %bl,%cl
  8038c5:	d3 ed                	shr    %cl,%ebp
  8038c7:	89 e9                	mov    %ebp,%ecx
  8038c9:	09 f1                	or     %esi,%ecx
  8038cb:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  8038cf:	89 f9                	mov    %edi,%ecx
  8038d1:	d3 e0                	shl    %cl,%eax
  8038d3:	89 c5                	mov    %eax,%ebp
  8038d5:	89 d6                	mov    %edx,%esi
  8038d7:	88 d9                	mov    %bl,%cl
  8038d9:	d3 ee                	shr    %cl,%esi
  8038db:	89 f9                	mov    %edi,%ecx
  8038dd:	d3 e2                	shl    %cl,%edx
  8038df:	8b 44 24 08          	mov    0x8(%esp),%eax
  8038e3:	88 d9                	mov    %bl,%cl
  8038e5:	d3 e8                	shr    %cl,%eax
  8038e7:	09 c2                	or     %eax,%edx
  8038e9:	89 d0                	mov    %edx,%eax
  8038eb:	89 f2                	mov    %esi,%edx
  8038ed:	f7 74 24 0c          	divl   0xc(%esp)
  8038f1:	89 d6                	mov    %edx,%esi
  8038f3:	89 c3                	mov    %eax,%ebx
  8038f5:	f7 e5                	mul    %ebp
  8038f7:	39 d6                	cmp    %edx,%esi
  8038f9:	72 19                	jb     803914 <__udivdi3+0xfc>
  8038fb:	74 0b                	je     803908 <__udivdi3+0xf0>
  8038fd:	89 d8                	mov    %ebx,%eax
  8038ff:	31 ff                	xor    %edi,%edi
  803901:	e9 58 ff ff ff       	jmp    80385e <__udivdi3+0x46>
  803906:	66 90                	xchg   %ax,%ax
  803908:	8b 54 24 08          	mov    0x8(%esp),%edx
  80390c:	89 f9                	mov    %edi,%ecx
  80390e:	d3 e2                	shl    %cl,%edx
  803910:	39 c2                	cmp    %eax,%edx
  803912:	73 e9                	jae    8038fd <__udivdi3+0xe5>
  803914:	8d 43 ff             	lea    -0x1(%ebx),%eax
  803917:	31 ff                	xor    %edi,%edi
  803919:	e9 40 ff ff ff       	jmp    80385e <__udivdi3+0x46>
  80391e:	66 90                	xchg   %ax,%ax
  803920:	31 c0                	xor    %eax,%eax
  803922:	e9 37 ff ff ff       	jmp    80385e <__udivdi3+0x46>
  803927:	90                   	nop

00803928 <__umoddi3>:
  803928:	55                   	push   %ebp
  803929:	57                   	push   %edi
  80392a:	56                   	push   %esi
  80392b:	53                   	push   %ebx
  80392c:	83 ec 1c             	sub    $0x1c,%esp
  80392f:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  803933:	8b 74 24 34          	mov    0x34(%esp),%esi
  803937:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80393b:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  80393f:	89 44 24 0c          	mov    %eax,0xc(%esp)
  803943:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  803947:	89 f3                	mov    %esi,%ebx
  803949:	89 fa                	mov    %edi,%edx
  80394b:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80394f:	89 34 24             	mov    %esi,(%esp)
  803952:	85 c0                	test   %eax,%eax
  803954:	75 1a                	jne    803970 <__umoddi3+0x48>
  803956:	39 f7                	cmp    %esi,%edi
  803958:	0f 86 a2 00 00 00    	jbe    803a00 <__umoddi3+0xd8>
  80395e:	89 c8                	mov    %ecx,%eax
  803960:	89 f2                	mov    %esi,%edx
  803962:	f7 f7                	div    %edi
  803964:	89 d0                	mov    %edx,%eax
  803966:	31 d2                	xor    %edx,%edx
  803968:	83 c4 1c             	add    $0x1c,%esp
  80396b:	5b                   	pop    %ebx
  80396c:	5e                   	pop    %esi
  80396d:	5f                   	pop    %edi
  80396e:	5d                   	pop    %ebp
  80396f:	c3                   	ret    
  803970:	39 f0                	cmp    %esi,%eax
  803972:	0f 87 ac 00 00 00    	ja     803a24 <__umoddi3+0xfc>
  803978:	0f bd e8             	bsr    %eax,%ebp
  80397b:	83 f5 1f             	xor    $0x1f,%ebp
  80397e:	0f 84 ac 00 00 00    	je     803a30 <__umoddi3+0x108>
  803984:	bf 20 00 00 00       	mov    $0x20,%edi
  803989:	29 ef                	sub    %ebp,%edi
  80398b:	89 fe                	mov    %edi,%esi
  80398d:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  803991:	89 e9                	mov    %ebp,%ecx
  803993:	d3 e0                	shl    %cl,%eax
  803995:	89 d7                	mov    %edx,%edi
  803997:	89 f1                	mov    %esi,%ecx
  803999:	d3 ef                	shr    %cl,%edi
  80399b:	09 c7                	or     %eax,%edi
  80399d:	89 e9                	mov    %ebp,%ecx
  80399f:	d3 e2                	shl    %cl,%edx
  8039a1:	89 14 24             	mov    %edx,(%esp)
  8039a4:	89 d8                	mov    %ebx,%eax
  8039a6:	d3 e0                	shl    %cl,%eax
  8039a8:	89 c2                	mov    %eax,%edx
  8039aa:	8b 44 24 08          	mov    0x8(%esp),%eax
  8039ae:	d3 e0                	shl    %cl,%eax
  8039b0:	89 44 24 04          	mov    %eax,0x4(%esp)
  8039b4:	8b 44 24 08          	mov    0x8(%esp),%eax
  8039b8:	89 f1                	mov    %esi,%ecx
  8039ba:	d3 e8                	shr    %cl,%eax
  8039bc:	09 d0                	or     %edx,%eax
  8039be:	d3 eb                	shr    %cl,%ebx
  8039c0:	89 da                	mov    %ebx,%edx
  8039c2:	f7 f7                	div    %edi
  8039c4:	89 d3                	mov    %edx,%ebx
  8039c6:	f7 24 24             	mull   (%esp)
  8039c9:	89 c6                	mov    %eax,%esi
  8039cb:	89 d1                	mov    %edx,%ecx
  8039cd:	39 d3                	cmp    %edx,%ebx
  8039cf:	0f 82 87 00 00 00    	jb     803a5c <__umoddi3+0x134>
  8039d5:	0f 84 91 00 00 00    	je     803a6c <__umoddi3+0x144>
  8039db:	8b 54 24 04          	mov    0x4(%esp),%edx
  8039df:	29 f2                	sub    %esi,%edx
  8039e1:	19 cb                	sbb    %ecx,%ebx
  8039e3:	89 d8                	mov    %ebx,%eax
  8039e5:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  8039e9:	d3 e0                	shl    %cl,%eax
  8039eb:	89 e9                	mov    %ebp,%ecx
  8039ed:	d3 ea                	shr    %cl,%edx
  8039ef:	09 d0                	or     %edx,%eax
  8039f1:	89 e9                	mov    %ebp,%ecx
  8039f3:	d3 eb                	shr    %cl,%ebx
  8039f5:	89 da                	mov    %ebx,%edx
  8039f7:	83 c4 1c             	add    $0x1c,%esp
  8039fa:	5b                   	pop    %ebx
  8039fb:	5e                   	pop    %esi
  8039fc:	5f                   	pop    %edi
  8039fd:	5d                   	pop    %ebp
  8039fe:	c3                   	ret    
  8039ff:	90                   	nop
  803a00:	89 fd                	mov    %edi,%ebp
  803a02:	85 ff                	test   %edi,%edi
  803a04:	75 0b                	jne    803a11 <__umoddi3+0xe9>
  803a06:	b8 01 00 00 00       	mov    $0x1,%eax
  803a0b:	31 d2                	xor    %edx,%edx
  803a0d:	f7 f7                	div    %edi
  803a0f:	89 c5                	mov    %eax,%ebp
  803a11:	89 f0                	mov    %esi,%eax
  803a13:	31 d2                	xor    %edx,%edx
  803a15:	f7 f5                	div    %ebp
  803a17:	89 c8                	mov    %ecx,%eax
  803a19:	f7 f5                	div    %ebp
  803a1b:	89 d0                	mov    %edx,%eax
  803a1d:	e9 44 ff ff ff       	jmp    803966 <__umoddi3+0x3e>
  803a22:	66 90                	xchg   %ax,%ax
  803a24:	89 c8                	mov    %ecx,%eax
  803a26:	89 f2                	mov    %esi,%edx
  803a28:	83 c4 1c             	add    $0x1c,%esp
  803a2b:	5b                   	pop    %ebx
  803a2c:	5e                   	pop    %esi
  803a2d:	5f                   	pop    %edi
  803a2e:	5d                   	pop    %ebp
  803a2f:	c3                   	ret    
  803a30:	3b 04 24             	cmp    (%esp),%eax
  803a33:	72 06                	jb     803a3b <__umoddi3+0x113>
  803a35:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  803a39:	77 0f                	ja     803a4a <__umoddi3+0x122>
  803a3b:	89 f2                	mov    %esi,%edx
  803a3d:	29 f9                	sub    %edi,%ecx
  803a3f:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  803a43:	89 14 24             	mov    %edx,(%esp)
  803a46:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  803a4a:	8b 44 24 04          	mov    0x4(%esp),%eax
  803a4e:	8b 14 24             	mov    (%esp),%edx
  803a51:	83 c4 1c             	add    $0x1c,%esp
  803a54:	5b                   	pop    %ebx
  803a55:	5e                   	pop    %esi
  803a56:	5f                   	pop    %edi
  803a57:	5d                   	pop    %ebp
  803a58:	c3                   	ret    
  803a59:	8d 76 00             	lea    0x0(%esi),%esi
  803a5c:	2b 04 24             	sub    (%esp),%eax
  803a5f:	19 fa                	sbb    %edi,%edx
  803a61:	89 d1                	mov    %edx,%ecx
  803a63:	89 c6                	mov    %eax,%esi
  803a65:	e9 71 ff ff ff       	jmp    8039db <__umoddi3+0xb3>
  803a6a:	66 90                	xchg   %ax,%ax
  803a6c:	39 44 24 04          	cmp    %eax,0x4(%esp)
  803a70:	72 ea                	jb     803a5c <__umoddi3+0x134>
  803a72:	89 d9                	mov    %ebx,%ecx
  803a74:	e9 62 ff ff ff       	jmp    8039db <__umoddi3+0xb3>
