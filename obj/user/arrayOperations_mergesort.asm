
obj/user/arrayOperations_mergesort:     file format elf32-i386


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
  800031:	e8 78 07 00 00       	call   8007ae <libmain>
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
  800163:	68 a0 3b 80 00       	push   $0x803ba0
  800168:	e8 8c 0b 00 00       	call   800cf9 <cprintf>
  80016d:	83 c4 10             	add    $0x10,%esp
		cprintf("%d, ",Elements[i]);
  800170:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800173:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80017a:	8b 45 08             	mov    0x8(%ebp),%eax
  80017d:	01 d0                	add    %edx,%eax
  80017f:	8b 00                	mov    (%eax),%eax
  800181:	83 ec 08             	sub    $0x8,%esp
  800184:	50                   	push   %eax
  800185:	68 a2 3b 80 00       	push   $0x803ba2
  80018a:	e8 6a 0b 00 00       	call   800cf9 <cprintf>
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
  8001b3:	68 a7 3b 80 00       	push   $0x803ba7
  8001b8:	e8 3c 0b 00 00       	call   800cf9 <cprintf>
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

//int *Left;
//int *Right;

void _main(void)
{
  80021a:	55                   	push   %ebp
  80021b:	89 e5                	mov    %esp,%ebp
  80021d:	81 ec 68 01 00 00    	sub    $0x168,%esp
	int32 parentenvID = sys_getparentenvid();
  800223:	e8 2f 25 00 00       	call   802757 <sys_getparentenvid>
  800228:	89 45 f0             	mov    %eax,-0x10(%ebp)
	char parentid[20] ;
	ltostr(parentenvID, parentid);
  80022b:	83 ec 08             	sub    $0x8,%esp
  80022e:	8d 45 c0             	lea    -0x40(%ebp),%eax
  800231:	50                   	push   %eax
  800232:	ff 75 f0             	pushl  -0x10(%ebp)
  800235:	e8 ed 16 00 00       	call   801927 <ltostr>
  80023a:	83 c4 10             	add    $0x10,%esp
#elif CONC_PRIMITIVE == USE_USER_SEMAPHORE
	struct semaphore ready = get_semaphore(parentenvID, "Ready");
	struct semaphore finished = get_semaphore(parentenvID, "Finished");
#elif CONC_PRIMITIVE == USE_MAILBOX
	//Connect to Ready MB
	int readyHandle = ipc_connect(myEnv->env_parent_id, "ready", MB_RECEIVER);
  80023d:	a1 20 50 80 00       	mov    0x805020,%eax
  800242:	8b 40 0c             	mov    0xc(%eax),%eax
  800245:	83 ec 04             	sub    $0x4,%esp
  800248:	6a 03                	push   $0x3
  80024a:	68 ab 3b 80 00       	push   $0x803bab
  80024f:	50                   	push   %eax
  800250:	e8 26 35 00 00       	call   80377b <ipc_connect>
  800255:	83 c4 10             	add    $0x10,%esp
  800258:	89 45 ec             	mov    %eax,-0x14(%ebp)
	assert(readyHandle >= 0);
  80025b:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80025f:	79 16                	jns    800277 <_main+0x5d>
  800261:	68 b1 3b 80 00       	push   $0x803bb1
  800266:	68 c2 3b 80 00       	push   $0x803bc2
  80026b:	6a 1b                	push   $0x1b
  80026d:	68 d8 3b 80 00       	push   $0x803bd8
  800272:	e8 b4 07 00 00       	call   800a2b <_panic>
	//Acknowledge connection
	struct Message nullMsg ; nullMsg.type = MSG_NULL;
  800277:	c6 85 35 ff ff ff 02 	movb   $0x2,-0xcb(%ebp)
	nullMsg.senderID = myEnv->env_id; nullMsg.receiverID = myEnv->env_parent_id;
  80027e:	a1 20 50 80 00       	mov    0x805020,%eax
  800283:	8b 40 08             	mov    0x8(%eax),%eax
  800286:	89 85 2d ff ff ff    	mov    %eax,-0xd3(%ebp)
  80028c:	a1 20 50 80 00       	mov    0x805020,%eax
  800291:	8b 40 0c             	mov    0xc(%eax),%eax
  800294:	89 85 31 ff ff ff    	mov    %eax,-0xcf(%ebp)
	ipc_send(0, &nullMsg);
  80029a:	83 ec 08             	sub    $0x8,%esp
  80029d:	8d 85 2d ff ff ff    	lea    -0xd3(%ebp),%eax
  8002a3:	50                   	push   %eax
  8002a4:	6a 00                	push   $0x0
  8002a6:	e8 ec 32 00 00       	call   803597 <ipc_send>
  8002ab:	83 c4 10             	add    $0x10,%esp
	sys_utilities(waitCmd1, 0);
#elif CONC_PRIMITIVE == USE_USER_SEMAPHORE
	wait_semaphore(ready);
#elif CONC_PRIMITIVE == USE_MAILBOX
	struct Message msg;
	msg.receiverID = UINT_MAX;
  8002ae:	c7 85 9e fe ff ff ff 	movl   $0xffffffff,-0x162(%ebp)
  8002b5:	ff ff ff 
	ret = ipc_receive(0, &msg);
  8002b8:	83 ec 08             	sub    $0x8,%esp
  8002bb:	8d 85 9a fe ff ff    	lea    -0x166(%ebp),%eax
  8002c1:	50                   	push   %eax
  8002c2:	6a 00                	push   $0x0
  8002c4:	e8 33 33 00 00       	call   8035fc <ipc_receive>
  8002c9:	83 c4 10             	add    $0x10,%esp
  8002cc:	89 45 e8             	mov    %eax,-0x18(%ebp)
	assert(ret == 0);
  8002cf:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8002d3:	74 16                	je     8002eb <_main+0xd1>
  8002d5:	68 f9 3b 80 00       	push   $0x803bf9
  8002da:	68 c2 3b 80 00       	push   $0x803bc2
  8002df:	6a 2c                	push   $0x2c
  8002e1:	68 d8 3b 80 00       	push   $0x803bd8
  8002e6:	e8 40 07 00 00       	call   800a2b <_panic>
#endif

	/*[3] GET SHARED VARs*/
	//Get the cons_mutex ownerID
	int* consMutexOwnerID = sget(parentenvID, "cons_mutex ownerID") ;
  8002eb:	83 ec 08             	sub    $0x8,%esp
  8002ee:	68 02 3c 80 00       	push   $0x803c02
  8002f3:	ff 75 f0             	pushl  -0x10(%ebp)
  8002f6:	e8 0a 20 00 00       	call   802305 <sget>
  8002fb:	83 c4 10             	add    $0x10,%esp
  8002fe:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	assert(*consMutexOwnerID == myEnv->env_parent_id);
  800301:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800304:	8b 10                	mov    (%eax),%edx
  800306:	a1 20 50 80 00       	mov    0x805020,%eax
  80030b:	8b 40 0c             	mov    0xc(%eax),%eax
  80030e:	39 c2                	cmp    %eax,%edx
  800310:	74 16                	je     800328 <_main+0x10e>
  800312:	68 18 3c 80 00       	push   $0x803c18
  800317:	68 c2 3b 80 00       	push   $0x803bc2
  80031c:	6a 32                	push   $0x32
  80031e:	68 d8 3b 80 00       	push   $0x803bd8
  800323:	e8 03 07 00 00       	call   800a2b <_panic>
#if CONC_PRIMITIVE == USE_KERN_SEMAPHORE
#elif CONC_PRIMITIVE == USE_USER_SEMAPHORE
	struct semaphore cons_mutex = get_semaphore(*consMutexOwnerID, "Console Mutex");
#elif CONC_PRIMITIVE == USE_MAILBOX
	//Connect to Console Mutex MB
	int consMutexHandle = ipc_connect(myEnv->env_parent_id, "cons_mutex", MB_RECEIVER);
  800328:	a1 20 50 80 00       	mov    0x805020,%eax
  80032d:	8b 40 0c             	mov    0xc(%eax),%eax
  800330:	83 ec 04             	sub    $0x4,%esp
  800333:	6a 03                	push   $0x3
  800335:	68 42 3c 80 00       	push   $0x803c42
  80033a:	50                   	push   %eax
  80033b:	e8 3b 34 00 00       	call   80377b <ipc_connect>
  800340:	83 c4 10             	add    $0x10,%esp
  800343:	89 45 e0             	mov    %eax,-0x20(%ebp)
	assert(consMutexHandle >= 0);
  800346:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80034a:	79 16                	jns    800362 <_main+0x148>
  80034c:	68 4d 3c 80 00       	push   $0x803c4d
  800351:	68 c2 3b 80 00       	push   $0x803bc2
  800356:	6a 39                	push   $0x39
  800358:	68 d8 3b 80 00       	push   $0x803bd8
  80035d:	e8 c9 06 00 00       	call   800a2b <_panic>
#endif

	//Get the shared array & its size
	int *numOfElements = NULL;
  800362:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	int *sharedArray = NULL;
  800369:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
	sharedArray = sget(parentenvID, "arr") ;
  800370:	83 ec 08             	sub    $0x8,%esp
  800373:	68 62 3c 80 00       	push   $0x803c62
  800378:	ff 75 f0             	pushl  -0x10(%ebp)
  80037b:	e8 85 1f 00 00       	call   802305 <sget>
  800380:	83 c4 10             	add    $0x10,%esp
  800383:	89 45 d8             	mov    %eax,-0x28(%ebp)
	numOfElements = sget(parentenvID, "arrSize") ;
  800386:	83 ec 08             	sub    $0x8,%esp
  800389:	68 66 3c 80 00       	push   $0x803c66
  80038e:	ff 75 f0             	pushl  -0x10(%ebp)
  800391:	e8 6f 1f 00 00       	call   802305 <sget>
  800396:	83 c4 10             	add    $0x10,%esp
  800399:	89 45 dc             	mov    %eax,-0x24(%ebp)

	/*[4] DO THE JOB*/
	//take a copy from the original array
	int *sortedArray;

	sortedArray = smalloc("mergesortedArr", sizeof(int) * *numOfElements, 0) ;
  80039c:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80039f:	8b 00                	mov    (%eax),%eax
  8003a1:	c1 e0 02             	shl    $0x2,%eax
  8003a4:	83 ec 04             	sub    $0x4,%esp
  8003a7:	6a 00                	push   $0x0
  8003a9:	50                   	push   %eax
  8003aa:	68 6e 3c 80 00       	push   $0x803c6e
  8003af:	e8 9b 1e 00 00       	call   80224f <smalloc>
  8003b4:	83 c4 10             	add    $0x10,%esp
  8003b7:	89 45 d4             	mov    %eax,-0x2c(%ebp)
	int i ;
	for (i = 0 ; i < *numOfElements ; i++)
  8003ba:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8003c1:	eb 25                	jmp    8003e8 <_main+0x1ce>
	{
		sortedArray[i] = sharedArray[i];
  8003c3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8003c6:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8003cd:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8003d0:	01 c2                	add    %eax,%edx
  8003d2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8003d5:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8003dc:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8003df:	01 c8                	add    %ecx,%eax
  8003e1:	8b 00                	mov    (%eax),%eax
  8003e3:	89 02                	mov    %eax,(%edx)
	//take a copy from the original array
	int *sortedArray;

	sortedArray = smalloc("mergesortedArr", sizeof(int) * *numOfElements, 0) ;
	int i ;
	for (i = 0 ; i < *numOfElements ; i++)
  8003e5:	ff 45 f4             	incl   -0xc(%ebp)
  8003e8:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8003eb:	8b 00                	mov    (%eax),%eax
  8003ed:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8003f0:	7f d1                	jg     8003c3 <_main+0x1a9>
	}
//	//Create two temps array for "left" & "right"
//	Left = smalloc("mergesortLeftArr", sizeof(int) * (*numOfElements), 1) ;
//	Right = smalloc("mergesortRightArr", sizeof(int) * (*numOfElements), 1) ;

	MSort(sortedArray, 1, *numOfElements);
  8003f2:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8003f5:	8b 00                	mov    (%eax),%eax
  8003f7:	83 ec 04             	sub    $0x4,%esp
  8003fa:	50                   	push   %eax
  8003fb:	6a 01                	push   $0x1
  8003fd:	ff 75 d4             	pushl  -0x2c(%ebp)
  800400:	e8 38 01 00 00       	call   80053d <MSort>
  800405:	83 c4 10             	add    $0x10,%esp
	char waitCmd2[64] = "__KSem@2@Wait";
	sys_utilities(waitCmd2, 0);
#elif CONC_PRIMITIVE == USE_USER_SEMAPHORE
	wait_semaphore(cons_mutex);
#elif CONC_PRIMITIVE == USE_MAILBOX
	msg.receiverID = myEnv->env_id;
  800408:	a1 20 50 80 00       	mov    0x805020,%eax
  80040d:	8b 40 08             	mov    0x8(%eax),%eax
  800410:	89 85 9e fe ff ff    	mov    %eax,-0x162(%ebp)
	ret = ipc_receive(consMutexHandle, &msg);
  800416:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800419:	83 ec 08             	sub    $0x8,%esp
  80041c:	8d 95 9a fe ff ff    	lea    -0x166(%ebp),%edx
  800422:	52                   	push   %edx
  800423:	50                   	push   %eax
  800424:	e8 d3 31 00 00       	call   8035fc <ipc_receive>
  800429:	83 c4 10             	add    $0x10,%esp
  80042c:	89 45 e8             	mov    %eax,-0x18(%ebp)
	assert(ret == 0);
  80042f:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  800433:	74 16                	je     80044b <_main+0x231>
  800435:	68 f9 3b 80 00       	push   $0x803bf9
  80043a:	68 c2 3b 80 00       	push   $0x803bc2
  80043f:	6a 5b                	push   $0x5b
  800441:	68 d8 3b 80 00       	push   $0x803bd8
  800446:	e8 e0 05 00 00       	call   800a2b <_panic>
#endif
	{
		cprintf("Merge sort is Finished!!!!\n") ;
  80044b:	83 ec 0c             	sub    $0xc,%esp
  80044e:	68 7d 3c 80 00       	push   $0x803c7d
  800453:	e8 a1 08 00 00       	call   800cf9 <cprintf>
  800458:	83 c4 10             	add    $0x10,%esp
		cprintf("will notify the master now...\n");
  80045b:	83 ec 0c             	sub    $0xc,%esp
  80045e:	68 9c 3c 80 00       	push   $0x803c9c
  800463:	e8 91 08 00 00       	call   800cf9 <cprintf>
  800468:	83 c4 10             	add    $0x10,%esp
		cprintf("Merge sort says GOOD BYE :)\n") ;
  80046b:	83 ec 0c             	sub    $0xc,%esp
  80046e:	68 bb 3c 80 00       	push   $0x803cbb
  800473:	e8 81 08 00 00       	call   800cf9 <cprintf>
  800478:	83 c4 10             	add    $0x10,%esp
	char signalCmd1[64] = "__KSem@2@Signal";
	sys_utilities(signalCmd1, 0);
#elif CONC_PRIMITIVE == USE_USER_SEMAPHORE
	signal_semaphore(cons_mutex);
#elif CONC_PRIMITIVE == USE_MAILBOX
	ipc_disconnect(consMutexHandle);
  80047b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80047e:	83 ec 0c             	sub    $0xc,%esp
  800481:	50                   	push   %eax
  800482:	e8 85 33 00 00       	call   80380c <ipc_disconnect>
  800487:	83 c4 10             	add    $0x10,%esp
	consMutexHandle = ipc_connect(myEnv->env_parent_id, "cons_mutex", MB_SENDER);
  80048a:	a1 20 50 80 00       	mov    0x805020,%eax
  80048f:	8b 40 0c             	mov    0xc(%eax),%eax
  800492:	83 ec 04             	sub    $0x4,%esp
  800495:	6a 02                	push   $0x2
  800497:	68 42 3c 80 00       	push   $0x803c42
  80049c:	50                   	push   %eax
  80049d:	e8 d9 32 00 00       	call   80377b <ipc_connect>
  8004a2:	83 c4 10             	add    $0x10,%esp
  8004a5:	89 45 e0             	mov    %eax,-0x20(%ebp)
	msg.senderID = myEnv->env_id;
  8004a8:	a1 20 50 80 00       	mov    0x805020,%eax
  8004ad:	8b 40 08             	mov    0x8(%eax),%eax
  8004b0:	89 85 9a fe ff ff    	mov    %eax,-0x166(%ebp)
	ret = ipc_send(consMutexHandle, &msg);
  8004b6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8004b9:	83 ec 08             	sub    $0x8,%esp
  8004bc:	8d 95 9a fe ff ff    	lea    -0x166(%ebp),%edx
  8004c2:	52                   	push   %edx
  8004c3:	50                   	push   %eax
  8004c4:	e8 ce 30 00 00       	call   803597 <ipc_send>
  8004c9:	83 c4 10             	add    $0x10,%esp
  8004cc:	89 45 e8             	mov    %eax,-0x18(%ebp)
	assert(ret == 0);
  8004cf:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8004d3:	74 16                	je     8004eb <_main+0x2d1>
  8004d5:	68 f9 3b 80 00       	push   $0x803bf9
  8004da:	68 c2 3b 80 00       	push   $0x803bc2
  8004df:	6a 6c                	push   $0x6c
  8004e1:	68 d8 3b 80 00       	push   $0x803bd8
  8004e6:	e8 40 05 00 00       	call   800a2b <_panic>
	char _signalCmd2[64] = "__KSem@1@Signal@"; char signalCmd2[100] ; strcconcat(_signalCmd2, parentid, signalCmd2);
	sys_utilities(signalCmd2, 0);
#elif CONC_PRIMITIVE == USE_USER_SEMAPHORE
	signal_semaphore(finished);
#elif CONC_PRIMITIVE == USE_MAILBOX
	nullMsg.senderID = myEnv->env_id; nullMsg.receiverID = myEnv->env_parent_id;
  8004eb:	a1 20 50 80 00       	mov    0x805020,%eax
  8004f0:	8b 40 08             	mov    0x8(%eax),%eax
  8004f3:	89 85 2d ff ff ff    	mov    %eax,-0xd3(%ebp)
  8004f9:	a1 20 50 80 00       	mov    0x805020,%eax
  8004fe:	8b 40 0c             	mov    0xc(%eax),%eax
  800501:	89 85 31 ff ff ff    	mov    %eax,-0xcf(%ebp)
	ret = ipc_send(0, &nullMsg);
  800507:	83 ec 08             	sub    $0x8,%esp
  80050a:	8d 85 2d ff ff ff    	lea    -0xd3(%ebp),%eax
  800510:	50                   	push   %eax
  800511:	6a 00                	push   $0x0
  800513:	e8 7f 30 00 00       	call   803597 <ipc_send>
  800518:	83 c4 10             	add    $0x10,%esp
  80051b:	89 45 e8             	mov    %eax,-0x18(%ebp)
	assert(ret == 0);
  80051e:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  800522:	74 16                	je     80053a <_main+0x320>
  800524:	68 f9 3b 80 00       	push   $0x803bf9
  800529:	68 c2 3b 80 00       	push   $0x803bc2
  80052e:	6a 78                	push   $0x78
  800530:	68 d8 3b 80 00       	push   $0x803bd8
  800535:	e8 f1 04 00 00       	call   800a2b <_panic>
#endif
}
  80053a:	90                   	nop
  80053b:	c9                   	leave  
  80053c:	c3                   	ret    

0080053d <MSort>:


void MSort(int* A, int p, int r)
{
  80053d:	55                   	push   %ebp
  80053e:	89 e5                	mov    %esp,%ebp
  800540:	83 ec 18             	sub    $0x18,%esp
	if (p >= r)
  800543:	8b 45 0c             	mov    0xc(%ebp),%eax
  800546:	3b 45 10             	cmp    0x10(%ebp),%eax
  800549:	7d 54                	jge    80059f <MSort+0x62>
	{
		return;
	}

	int q = (p + r) / 2;
  80054b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80054e:	8b 45 10             	mov    0x10(%ebp),%eax
  800551:	01 d0                	add    %edx,%eax
  800553:	89 c2                	mov    %eax,%edx
  800555:	c1 ea 1f             	shr    $0x1f,%edx
  800558:	01 d0                	add    %edx,%eax
  80055a:	d1 f8                	sar    %eax
  80055c:	89 45 f4             	mov    %eax,-0xc(%ebp)

	MSort(A, p, q);
  80055f:	83 ec 04             	sub    $0x4,%esp
  800562:	ff 75 f4             	pushl  -0xc(%ebp)
  800565:	ff 75 0c             	pushl  0xc(%ebp)
  800568:	ff 75 08             	pushl  0x8(%ebp)
  80056b:	e8 cd ff ff ff       	call   80053d <MSort>
  800570:	83 c4 10             	add    $0x10,%esp
//	cprintf("LEFT is sorted: from %d to %d\n", p, q);

	MSort(A, q + 1, r);
  800573:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800576:	40                   	inc    %eax
  800577:	83 ec 04             	sub    $0x4,%esp
  80057a:	ff 75 10             	pushl  0x10(%ebp)
  80057d:	50                   	push   %eax
  80057e:	ff 75 08             	pushl  0x8(%ebp)
  800581:	e8 b7 ff ff ff       	call   80053d <MSort>
  800586:	83 c4 10             	add    $0x10,%esp
//	cprintf("RIGHT is sorted: from %d to %d\n", q+1, r);

	Merge(A, p, q, r);
  800589:	ff 75 10             	pushl  0x10(%ebp)
  80058c:	ff 75 f4             	pushl  -0xc(%ebp)
  80058f:	ff 75 0c             	pushl  0xc(%ebp)
  800592:	ff 75 08             	pushl  0x8(%ebp)
  800595:	e8 08 00 00 00       	call   8005a2 <Merge>
  80059a:	83 c4 10             	add    $0x10,%esp
  80059d:	eb 01                	jmp    8005a0 <MSort+0x63>

void MSort(int* A, int p, int r)
{
	if (p >= r)
	{
		return;
  80059f:	90                   	nop
//	cprintf("RIGHT is sorted: from %d to %d\n", q+1, r);

	Merge(A, p, q, r);
	//cprintf("[%d %d] + [%d %d] = [%d %d]\n", p, q, q+1, r, p, r);

}
  8005a0:	c9                   	leave  
  8005a1:	c3                   	ret    

008005a2 <Merge>:

void Merge(int* A, int p, int q, int r)
{
  8005a2:	55                   	push   %ebp
  8005a3:	89 e5                	mov    %esp,%ebp
  8005a5:	83 ec 38             	sub    $0x38,%esp
	int leftCapacity = q - p + 1;
  8005a8:	8b 45 10             	mov    0x10(%ebp),%eax
  8005ab:	2b 45 0c             	sub    0xc(%ebp),%eax
  8005ae:	40                   	inc    %eax
  8005af:	89 45 e0             	mov    %eax,-0x20(%ebp)

	int rightCapacity = r - q;
  8005b2:	8b 45 14             	mov    0x14(%ebp),%eax
  8005b5:	2b 45 10             	sub    0x10(%ebp),%eax
  8005b8:	89 45 dc             	mov    %eax,-0x24(%ebp)

	int leftIndex = 0;
  8005bb:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	int rightIndex = 0;
  8005c2:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)

	int* Left = malloc(sizeof(int) * leftCapacity);
  8005c9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8005cc:	c1 e0 02             	shl    $0x2,%eax
  8005cf:	83 ec 0c             	sub    $0xc,%esp
  8005d2:	50                   	push   %eax
  8005d3:	e8 13 18 00 00       	call   801deb <malloc>
  8005d8:	83 c4 10             	add    $0x10,%esp
  8005db:	89 45 d8             	mov    %eax,-0x28(%ebp)

	int* Right = malloc(sizeof(int) * rightCapacity);
  8005de:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8005e1:	c1 e0 02             	shl    $0x2,%eax
  8005e4:	83 ec 0c             	sub    $0xc,%esp
  8005e7:	50                   	push   %eax
  8005e8:	e8 fe 17 00 00       	call   801deb <malloc>
  8005ed:	83 c4 10             	add    $0x10,%esp
  8005f0:	89 45 d4             	mov    %eax,-0x2c(%ebp)

	int i, j, k;
	for (i = 0; i < leftCapacity; i++)
  8005f3:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  8005fa:	eb 2f                	jmp    80062b <Merge+0x89>
	{
		Left[i] = A[p + i - 1];
  8005fc:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8005ff:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800606:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800609:	01 c2                	add    %eax,%edx
  80060b:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80060e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800611:	01 c8                	add    %ecx,%eax
  800613:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  800618:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80061f:	8b 45 08             	mov    0x8(%ebp),%eax
  800622:	01 c8                	add    %ecx,%eax
  800624:	8b 00                	mov    (%eax),%eax
  800626:	89 02                	mov    %eax,(%edx)
	int* Left = malloc(sizeof(int) * leftCapacity);

	int* Right = malloc(sizeof(int) * rightCapacity);

	int i, j, k;
	for (i = 0; i < leftCapacity; i++)
  800628:	ff 45 ec             	incl   -0x14(%ebp)
  80062b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80062e:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  800631:	7c c9                	jl     8005fc <Merge+0x5a>
	{
		Left[i] = A[p + i - 1];
	}
	for (j = 0; j < rightCapacity; j++)
  800633:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  80063a:	eb 2a                	jmp    800666 <Merge+0xc4>
	{
		Right[j] = A[q + j];
  80063c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80063f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800646:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  800649:	01 c2                	add    %eax,%edx
  80064b:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80064e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800651:	01 c8                	add    %ecx,%eax
  800653:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80065a:	8b 45 08             	mov    0x8(%ebp),%eax
  80065d:	01 c8                	add    %ecx,%eax
  80065f:	8b 00                	mov    (%eax),%eax
  800661:	89 02                	mov    %eax,(%edx)
	int i, j, k;
	for (i = 0; i < leftCapacity; i++)
	{
		Left[i] = A[p + i - 1];
	}
	for (j = 0; j < rightCapacity; j++)
  800663:	ff 45 e8             	incl   -0x18(%ebp)
  800666:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800669:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  80066c:	7c ce                	jl     80063c <Merge+0x9a>
	{
		Right[j] = A[q + j];
	}

	for ( k = p; k <= r; k++)
  80066e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800671:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800674:	e9 0a 01 00 00       	jmp    800783 <Merge+0x1e1>
	{
		if (leftIndex < leftCapacity && rightIndex < rightCapacity)
  800679:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80067c:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80067f:	0f 8d 95 00 00 00    	jge    80071a <Merge+0x178>
  800685:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800688:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  80068b:	0f 8d 89 00 00 00    	jge    80071a <Merge+0x178>
		{
			if (Left[leftIndex] < Right[rightIndex] )
  800691:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800694:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80069b:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80069e:	01 d0                	add    %edx,%eax
  8006a0:	8b 10                	mov    (%eax),%edx
  8006a2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8006a5:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8006ac:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8006af:	01 c8                	add    %ecx,%eax
  8006b1:	8b 00                	mov    (%eax),%eax
  8006b3:	39 c2                	cmp    %eax,%edx
  8006b5:	7d 33                	jge    8006ea <Merge+0x148>
			{
				A[k - 1] = Left[leftIndex++];
  8006b7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8006ba:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  8006bf:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8006c9:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  8006cc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8006cf:	8d 50 01             	lea    0x1(%eax),%edx
  8006d2:	89 55 f4             	mov    %edx,-0xc(%ebp)
  8006d5:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006dc:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8006df:	01 d0                	add    %edx,%eax
  8006e1:	8b 00                	mov    (%eax),%eax
  8006e3:	89 01                	mov    %eax,(%ecx)

	for ( k = p; k <= r; k++)
	{
		if (leftIndex < leftCapacity && rightIndex < rightCapacity)
		{
			if (Left[leftIndex] < Right[rightIndex] )
  8006e5:	e9 96 00 00 00       	jmp    800780 <Merge+0x1de>
			{
				A[k - 1] = Left[leftIndex++];
			}
			else
			{
				A[k - 1] = Right[rightIndex++];
  8006ea:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8006ed:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  8006f2:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8006fc:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  8006ff:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800702:	8d 50 01             	lea    0x1(%eax),%edx
  800705:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800708:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80070f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  800712:	01 d0                	add    %edx,%eax
  800714:	8b 00                	mov    (%eax),%eax
  800716:	89 01                	mov    %eax,(%ecx)

	for ( k = p; k <= r; k++)
	{
		if (leftIndex < leftCapacity && rightIndex < rightCapacity)
		{
			if (Left[leftIndex] < Right[rightIndex] )
  800718:	eb 66                	jmp    800780 <Merge+0x1de>
			else
			{
				A[k - 1] = Right[rightIndex++];
			}
		}
		else if (leftIndex < leftCapacity)
  80071a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80071d:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  800720:	7d 30                	jge    800752 <Merge+0x1b0>
		{
			A[k - 1] = Left[leftIndex++];
  800722:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800725:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  80072a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800731:	8b 45 08             	mov    0x8(%ebp),%eax
  800734:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  800737:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80073a:	8d 50 01             	lea    0x1(%eax),%edx
  80073d:	89 55 f4             	mov    %edx,-0xc(%ebp)
  800740:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800747:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80074a:	01 d0                	add    %edx,%eax
  80074c:	8b 00                	mov    (%eax),%eax
  80074e:	89 01                	mov    %eax,(%ecx)
  800750:	eb 2e                	jmp    800780 <Merge+0x1de>
		}
		else
		{
			A[k - 1] = Right[rightIndex++];
  800752:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800755:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  80075a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800761:	8b 45 08             	mov    0x8(%ebp),%eax
  800764:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  800767:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80076a:	8d 50 01             	lea    0x1(%eax),%edx
  80076d:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800770:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800777:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80077a:	01 d0                	add    %edx,%eax
  80077c:	8b 00                	mov    (%eax),%eax
  80077e:	89 01                	mov    %eax,(%ecx)
	for (j = 0; j < rightCapacity; j++)
	{
		Right[j] = A[q + j];
	}

	for ( k = p; k <= r; k++)
  800780:	ff 45 e4             	incl   -0x1c(%ebp)
  800783:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800786:	3b 45 14             	cmp    0x14(%ebp),%eax
  800789:	0f 8e ea fe ff ff    	jle    800679 <Merge+0xd7>
		{
			A[k - 1] = Right[rightIndex++];
		}
	}

	free(Left);
  80078f:	83 ec 0c             	sub    $0xc,%esp
  800792:	ff 75 d8             	pushl  -0x28(%ebp)
  800795:	e8 9b 18 00 00       	call   802035 <free>
  80079a:	83 c4 10             	add    $0x10,%esp
	free(Right);
  80079d:	83 ec 0c             	sub    $0xc,%esp
  8007a0:	ff 75 d4             	pushl  -0x2c(%ebp)
  8007a3:	e8 8d 18 00 00       	call   802035 <free>
  8007a8:	83 c4 10             	add    $0x10,%esp

}
  8007ab:	90                   	nop
  8007ac:	c9                   	leave  
  8007ad:	c3                   	ret    

008007ae <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  8007ae:	55                   	push   %ebp
  8007af:	89 e5                	mov    %esp,%ebp
  8007b1:	57                   	push   %edi
  8007b2:	56                   	push   %esi
  8007b3:	53                   	push   %ebx
  8007b4:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  8007ba:	e8 7f 1f 00 00       	call   80273e <sys_getenvindex>
  8007bf:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  8007c2:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8007c5:	89 d0                	mov    %edx,%eax
  8007c7:	c1 e0 03             	shl    $0x3,%eax
  8007ca:	01 d0                	add    %edx,%eax
  8007cc:	c1 e0 07             	shl    $0x7,%eax
  8007cf:	01 d0                	add    %edx,%eax
  8007d1:	c1 e0 02             	shl    $0x2,%eax
  8007d4:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  8007d9:	a3 20 50 80 00       	mov    %eax,0x805020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  8007de:	a1 20 50 80 00       	mov    0x805020,%eax
  8007e3:	8a 40 18             	mov    0x18(%eax),%al
  8007e6:	84 c0                	test   %al,%al
  8007e8:	74 0d                	je     8007f7 <libmain+0x49>
		binaryname = myEnv->prog_name;
  8007ea:	a1 20 50 80 00       	mov    0x805020,%eax
  8007ef:	83 c0 18             	add    $0x18,%eax
  8007f2:	a3 04 50 80 00       	mov    %eax,0x805004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  8007f7:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8007fb:	7e 0a                	jle    800807 <libmain+0x59>
		binaryname = argv[0];
  8007fd:	8b 45 0c             	mov    0xc(%ebp),%eax
  800800:	8b 00                	mov    (%eax),%eax
  800802:	a3 04 50 80 00       	mov    %eax,0x805004

	// call user main routine
	_main(argc, argv);
  800807:	83 ec 08             	sub    $0x8,%esp
  80080a:	ff 75 0c             	pushl  0xc(%ebp)
  80080d:	ff 75 08             	pushl  0x8(%ebp)
  800810:	e8 05 fa ff ff       	call   80021a <_main>
  800815:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  800818:	a1 00 50 80 00       	mov    0x805000,%eax
  80081d:	85 c0                	test   %eax,%eax
  80081f:	0f 84 d4 01 00 00    	je     8009f9 <libmain+0x24b>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800825:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80082b:	bb 53 3e 80 00       	mov    $0x803e53,%ebx
  800830:	ba 0e 00 00 00       	mov    $0xe,%edx
  800835:	89 c7                	mov    %eax,%edi
  800837:	89 de                	mov    %ebx,%esi
  800839:	89 d1                	mov    %edx,%ecx
  80083b:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80083d:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  800843:	b9 56 00 00 00       	mov    $0x56,%ecx
  800848:	b0 00                	mov    $0x0,%al
  80084a:	89 d7                	mov    %edx,%edi
  80084c:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  80084e:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  800855:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800858:	83 ec 08             	sub    $0x8,%esp
  80085b:	50                   	push   %eax
  80085c:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800862:	50                   	push   %eax
  800863:	e8 d6 20 00 00       	call   80293e <sys_utilities>
  800868:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  80086b:	e8 56 1c 00 00       	call   8024c6 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800870:	83 ec 0c             	sub    $0xc,%esp
  800873:	68 f0 3c 80 00       	push   $0x803cf0
  800878:	e8 7c 04 00 00       	call   800cf9 <cprintf>
  80087d:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800880:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800883:	85 c0                	test   %eax,%eax
  800885:	74 58                	je     8008df <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800887:	e8 d0 20 00 00       	call   80295c <sys_get_optimal_num_faults>
  80088c:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80088f:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800895:	bb b7 3e 80 00       	mov    $0x803eb7,%ebx
  80089a:	ba 11 00 00 00       	mov    $0x11,%edx
  80089f:	89 c7                	mov    %eax,%edi
  8008a1:	89 de                	mov    %ebx,%esi
  8008a3:	89 d1                	mov    %edx,%ecx
  8008a5:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8008a7:	8d 55 85             	lea    -0x7b(%ebp),%edx
  8008aa:	b9 53 00 00 00       	mov    $0x53,%ecx
  8008af:	b0 00                	mov    $0x0,%al
  8008b1:	89 d7                	mov    %edx,%edi
  8008b3:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  8008b5:	83 ec 08             	sub    $0x8,%esp
  8008b8:	ff 75 dc             	pushl  -0x24(%ebp)
  8008bb:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8008c1:	50                   	push   %eax
  8008c2:	e8 77 20 00 00       	call   80293e <sys_utilities>
  8008c7:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8008ca:	83 ec 08             	sub    $0x8,%esp
  8008cd:	ff 75 dc             	pushl  -0x24(%ebp)
  8008d0:	68 18 3d 80 00       	push   $0x803d18
  8008d5:	e8 1f 04 00 00       	call   800cf9 <cprintf>
  8008da:	83 c4 10             	add    $0x10,%esp
  8008dd:	eb 59                	jmp    800938 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8008df:	a1 20 50 80 00       	mov    0x805020,%eax
  8008e4:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  8008ea:	a1 20 50 80 00       	mov    0x805020,%eax
  8008ef:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8008f5:	83 ec 04             	sub    $0x4,%esp
  8008f8:	52                   	push   %edx
  8008f9:	50                   	push   %eax
  8008fa:	68 3c 3d 80 00       	push   $0x803d3c
  8008ff:	e8 f5 03 00 00       	call   800cf9 <cprintf>
  800904:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800907:	a1 20 50 80 00       	mov    0x805020,%eax
  80090c:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  800912:	a1 20 50 80 00       	mov    0x805020,%eax
  800917:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  80091d:	a1 20 50 80 00       	mov    0x805020,%eax
  800922:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  800928:	51                   	push   %ecx
  800929:	52                   	push   %edx
  80092a:	50                   	push   %eax
  80092b:	68 68 3d 80 00       	push   $0x803d68
  800930:	e8 c4 03 00 00       	call   800cf9 <cprintf>
  800935:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800938:	a1 20 50 80 00       	mov    0x805020,%eax
  80093d:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  800943:	83 ec 08             	sub    $0x8,%esp
  800946:	50                   	push   %eax
  800947:	68 c5 3d 80 00       	push   $0x803dc5
  80094c:	e8 a8 03 00 00       	call   800cf9 <cprintf>
  800951:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800954:	83 ec 0c             	sub    $0xc,%esp
  800957:	68 de 3d 80 00       	push   $0x803dde
  80095c:	e8 98 03 00 00       	call   800cf9 <cprintf>
  800961:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800964:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  80096b:	eb 29                	jmp    800996 <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  80096d:	a1 20 50 80 00       	mov    0x805020,%eax
  800972:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800975:	81 c2 74 04 00 00    	add    $0x474,%edx
  80097b:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  80097f:	83 ec 04             	sub    $0x4,%esp
  800982:	50                   	push   %eax
  800983:	ff 75 e4             	pushl  -0x1c(%ebp)
  800986:	68 fa 3d 80 00       	push   $0x803dfa
  80098b:	e8 69 03 00 00       	call   800cf9 <cprintf>
  800990:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800993:	ff 45 e4             	incl   -0x1c(%ebp)
  800996:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80099a:	7e d1                	jle    80096d <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  80099c:	83 ec 0c             	sub    $0xc,%esp
  80099f:	68 09 3e 80 00       	push   $0x803e09
  8009a4:	e8 50 03 00 00       	call   800cf9 <cprintf>
  8009a9:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  8009ac:	a1 20 50 80 00       	mov    0x805020,%eax
  8009b1:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  8009b7:	83 ec 08             	sub    $0x8,%esp
  8009ba:	50                   	push   %eax
  8009bb:	68 10 3e 80 00       	push   $0x803e10
  8009c0:	e8 34 03 00 00       	call   800cf9 <cprintf>
  8009c5:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  8009c8:	a1 20 50 80 00       	mov    0x805020,%eax
  8009cd:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  8009d3:	83 ec 08             	sub    $0x8,%esp
  8009d6:	50                   	push   %eax
  8009d7:	68 30 3e 80 00       	push   $0x803e30
  8009dc:	e8 18 03 00 00       	call   800cf9 <cprintf>
  8009e1:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8009e4:	83 ec 0c             	sub    $0xc,%esp
  8009e7:	68 f0 3c 80 00       	push   $0x803cf0
  8009ec:	e8 08 03 00 00       	call   800cf9 <cprintf>
  8009f1:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8009f4:	e8 e7 1a 00 00       	call   8024e0 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8009f9:	e8 1f 00 00 00       	call   800a1d <exit>
}
  8009fe:	90                   	nop
  8009ff:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800a02:	5b                   	pop    %ebx
  800a03:	5e                   	pop    %esi
  800a04:	5f                   	pop    %edi
  800a05:	5d                   	pop    %ebp
  800a06:	c3                   	ret    

00800a07 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800a07:	55                   	push   %ebp
  800a08:	89 e5                	mov    %esp,%ebp
  800a0a:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800a0d:	83 ec 0c             	sub    $0xc,%esp
  800a10:	6a 00                	push   $0x0
  800a12:	e8 f3 1c 00 00       	call   80270a <sys_destroy_env>
  800a17:	83 c4 10             	add    $0x10,%esp
}
  800a1a:	90                   	nop
  800a1b:	c9                   	leave  
  800a1c:	c3                   	ret    

00800a1d <exit>:

void
exit(void)
{
  800a1d:	55                   	push   %ebp
  800a1e:	89 e5                	mov    %esp,%ebp
  800a20:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800a23:	e8 48 1d 00 00       	call   802770 <sys_exit_env>
}
  800a28:	90                   	nop
  800a29:	c9                   	leave  
  800a2a:	c3                   	ret    

00800a2b <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  800a2b:	55                   	push   %ebp
  800a2c:	89 e5                	mov    %esp,%ebp
  800a2e:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  800a31:	8d 45 10             	lea    0x10(%ebp),%eax
  800a34:	83 c0 04             	add    $0x4,%eax
  800a37:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  800a3a:	a1 28 51 80 00       	mov    0x805128,%eax
  800a3f:	85 c0                	test   %eax,%eax
  800a41:	74 16                	je     800a59 <_panic+0x2e>
		cprintf("%s: ", argv0);
  800a43:	a1 28 51 80 00       	mov    0x805128,%eax
  800a48:	83 ec 08             	sub    $0x8,%esp
  800a4b:	50                   	push   %eax
  800a4c:	68 1c 3f 80 00       	push   $0x803f1c
  800a51:	e8 a3 02 00 00       	call   800cf9 <cprintf>
  800a56:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800a59:	a1 04 50 80 00       	mov    0x805004,%eax
  800a5e:	83 ec 0c             	sub    $0xc,%esp
  800a61:	ff 75 0c             	pushl  0xc(%ebp)
  800a64:	ff 75 08             	pushl  0x8(%ebp)
  800a67:	50                   	push   %eax
  800a68:	68 24 3f 80 00       	push   $0x803f24
  800a6d:	6a 74                	push   $0x74
  800a6f:	e8 b2 02 00 00       	call   800d26 <cprintf_colored>
  800a74:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  800a77:	8b 45 10             	mov    0x10(%ebp),%eax
  800a7a:	83 ec 08             	sub    $0x8,%esp
  800a7d:	ff 75 f4             	pushl  -0xc(%ebp)
  800a80:	50                   	push   %eax
  800a81:	e8 04 02 00 00       	call   800c8a <vcprintf>
  800a86:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  800a89:	83 ec 08             	sub    $0x8,%esp
  800a8c:	6a 00                	push   $0x0
  800a8e:	68 4c 3f 80 00       	push   $0x803f4c
  800a93:	e8 f2 01 00 00       	call   800c8a <vcprintf>
  800a98:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  800a9b:	e8 7d ff ff ff       	call   800a1d <exit>

	// should not return here
	while (1) ;
  800aa0:	eb fe                	jmp    800aa0 <_panic+0x75>

00800aa2 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800aa2:	55                   	push   %ebp
  800aa3:	89 e5                	mov    %esp,%ebp
  800aa5:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800aa8:	a1 20 50 80 00       	mov    0x805020,%eax
  800aad:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800ab3:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ab6:	39 c2                	cmp    %eax,%edx
  800ab8:	74 14                	je     800ace <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800aba:	83 ec 04             	sub    $0x4,%esp
  800abd:	68 50 3f 80 00       	push   $0x803f50
  800ac2:	6a 26                	push   $0x26
  800ac4:	68 9c 3f 80 00       	push   $0x803f9c
  800ac9:	e8 5d ff ff ff       	call   800a2b <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800ace:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800ad5:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800adc:	e9 c5 00 00 00       	jmp    800ba6 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800ae1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ae4:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800aeb:	8b 45 08             	mov    0x8(%ebp),%eax
  800aee:	01 d0                	add    %edx,%eax
  800af0:	8b 00                	mov    (%eax),%eax
  800af2:	85 c0                	test   %eax,%eax
  800af4:	75 08                	jne    800afe <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800af6:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800af9:	e9 a5 00 00 00       	jmp    800ba3 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800afe:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800b05:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800b0c:	eb 69                	jmp    800b77 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800b0e:	a1 20 50 80 00       	mov    0x805020,%eax
  800b13:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800b19:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800b1c:	89 d0                	mov    %edx,%eax
  800b1e:	01 c0                	add    %eax,%eax
  800b20:	01 d0                	add    %edx,%eax
  800b22:	c1 e0 03             	shl    $0x3,%eax
  800b25:	01 c8                	add    %ecx,%eax
  800b27:	8a 40 04             	mov    0x4(%eax),%al
  800b2a:	84 c0                	test   %al,%al
  800b2c:	75 46                	jne    800b74 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800b2e:	a1 20 50 80 00       	mov    0x805020,%eax
  800b33:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800b39:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800b3c:	89 d0                	mov    %edx,%eax
  800b3e:	01 c0                	add    %eax,%eax
  800b40:	01 d0                	add    %edx,%eax
  800b42:	c1 e0 03             	shl    $0x3,%eax
  800b45:	01 c8                	add    %ecx,%eax
  800b47:	8b 00                	mov    (%eax),%eax
  800b49:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800b4c:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800b4f:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800b54:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800b56:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b59:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800b60:	8b 45 08             	mov    0x8(%ebp),%eax
  800b63:	01 c8                	add    %ecx,%eax
  800b65:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800b67:	39 c2                	cmp    %eax,%edx
  800b69:	75 09                	jne    800b74 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800b6b:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800b72:	eb 15                	jmp    800b89 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800b74:	ff 45 e8             	incl   -0x18(%ebp)
  800b77:	a1 20 50 80 00       	mov    0x805020,%eax
  800b7c:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800b82:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800b85:	39 c2                	cmp    %eax,%edx
  800b87:	77 85                	ja     800b0e <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800b89:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800b8d:	75 14                	jne    800ba3 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  800b8f:	83 ec 04             	sub    $0x4,%esp
  800b92:	68 a8 3f 80 00       	push   $0x803fa8
  800b97:	6a 3a                	push   $0x3a
  800b99:	68 9c 3f 80 00       	push   $0x803f9c
  800b9e:	e8 88 fe ff ff       	call   800a2b <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800ba3:	ff 45 f0             	incl   -0x10(%ebp)
  800ba6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ba9:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800bac:	0f 8c 2f ff ff ff    	jl     800ae1 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800bb2:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800bb9:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800bc0:	eb 26                	jmp    800be8 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800bc2:	a1 20 50 80 00       	mov    0x805020,%eax
  800bc7:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800bcd:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800bd0:	89 d0                	mov    %edx,%eax
  800bd2:	01 c0                	add    %eax,%eax
  800bd4:	01 d0                	add    %edx,%eax
  800bd6:	c1 e0 03             	shl    $0x3,%eax
  800bd9:	01 c8                	add    %ecx,%eax
  800bdb:	8a 40 04             	mov    0x4(%eax),%al
  800bde:	3c 01                	cmp    $0x1,%al
  800be0:	75 03                	jne    800be5 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800be2:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800be5:	ff 45 e0             	incl   -0x20(%ebp)
  800be8:	a1 20 50 80 00       	mov    0x805020,%eax
  800bed:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800bf3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800bf6:	39 c2                	cmp    %eax,%edx
  800bf8:	77 c8                	ja     800bc2 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800bfa:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800bfd:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800c00:	74 14                	je     800c16 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800c02:	83 ec 04             	sub    $0x4,%esp
  800c05:	68 fc 3f 80 00       	push   $0x803ffc
  800c0a:	6a 44                	push   $0x44
  800c0c:	68 9c 3f 80 00       	push   $0x803f9c
  800c11:	e8 15 fe ff ff       	call   800a2b <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800c16:	90                   	nop
  800c17:	c9                   	leave  
  800c18:	c3                   	ret    

00800c19 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800c19:	55                   	push   %ebp
  800c1a:	89 e5                	mov    %esp,%ebp
  800c1c:	53                   	push   %ebx
  800c1d:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800c20:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c23:	8b 00                	mov    (%eax),%eax
  800c25:	8d 48 01             	lea    0x1(%eax),%ecx
  800c28:	8b 55 0c             	mov    0xc(%ebp),%edx
  800c2b:	89 0a                	mov    %ecx,(%edx)
  800c2d:	8b 55 08             	mov    0x8(%ebp),%edx
  800c30:	88 d1                	mov    %dl,%cl
  800c32:	8b 55 0c             	mov    0xc(%ebp),%edx
  800c35:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800c39:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c3c:	8b 00                	mov    (%eax),%eax
  800c3e:	3d ff 00 00 00       	cmp    $0xff,%eax
  800c43:	75 30                	jne    800c75 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800c45:	8b 15 2c 51 80 00    	mov    0x80512c,%edx
  800c4b:	a0 40 50 80 00       	mov    0x805040,%al
  800c50:	0f b6 c0             	movzbl %al,%eax
  800c53:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800c56:	8b 09                	mov    (%ecx),%ecx
  800c58:	89 cb                	mov    %ecx,%ebx
  800c5a:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800c5d:	83 c1 08             	add    $0x8,%ecx
  800c60:	52                   	push   %edx
  800c61:	50                   	push   %eax
  800c62:	53                   	push   %ebx
  800c63:	51                   	push   %ecx
  800c64:	e8 19 18 00 00       	call   802482 <sys_cputs>
  800c69:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800c6c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c6f:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800c75:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c78:	8b 40 04             	mov    0x4(%eax),%eax
  800c7b:	8d 50 01             	lea    0x1(%eax),%edx
  800c7e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c81:	89 50 04             	mov    %edx,0x4(%eax)
}
  800c84:	90                   	nop
  800c85:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800c88:	c9                   	leave  
  800c89:	c3                   	ret    

00800c8a <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800c8a:	55                   	push   %ebp
  800c8b:	89 e5                	mov    %esp,%ebp
  800c8d:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800c93:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800c9a:	00 00 00 
	b.cnt = 0;
  800c9d:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800ca4:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800ca7:	ff 75 0c             	pushl  0xc(%ebp)
  800caa:	ff 75 08             	pushl  0x8(%ebp)
  800cad:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800cb3:	50                   	push   %eax
  800cb4:	68 19 0c 80 00       	push   $0x800c19
  800cb9:	e8 5a 02 00 00       	call   800f18 <vprintfmt>
  800cbe:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800cc1:	8b 15 2c 51 80 00    	mov    0x80512c,%edx
  800cc7:	a0 40 50 80 00       	mov    0x805040,%al
  800ccc:	0f b6 c0             	movzbl %al,%eax
  800ccf:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800cd5:	52                   	push   %edx
  800cd6:	50                   	push   %eax
  800cd7:	51                   	push   %ecx
  800cd8:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800cde:	83 c0 08             	add    $0x8,%eax
  800ce1:	50                   	push   %eax
  800ce2:	e8 9b 17 00 00       	call   802482 <sys_cputs>
  800ce7:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800cea:	c6 05 40 50 80 00 00 	movb   $0x0,0x805040
	return b.cnt;
  800cf1:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800cf7:	c9                   	leave  
  800cf8:	c3                   	ret    

00800cf9 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800cf9:	55                   	push   %ebp
  800cfa:	89 e5                	mov    %esp,%ebp
  800cfc:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800cff:	c6 05 40 50 80 00 01 	movb   $0x1,0x805040
	va_start(ap, fmt);
  800d06:	8d 45 0c             	lea    0xc(%ebp),%eax
  800d09:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800d0c:	8b 45 08             	mov    0x8(%ebp),%eax
  800d0f:	83 ec 08             	sub    $0x8,%esp
  800d12:	ff 75 f4             	pushl  -0xc(%ebp)
  800d15:	50                   	push   %eax
  800d16:	e8 6f ff ff ff       	call   800c8a <vcprintf>
  800d1b:	83 c4 10             	add    $0x10,%esp
  800d1e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800d21:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d24:	c9                   	leave  
  800d25:	c3                   	ret    

00800d26 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800d26:	55                   	push   %ebp
  800d27:	89 e5                	mov    %esp,%ebp
  800d29:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800d2c:	c6 05 40 50 80 00 01 	movb   $0x1,0x805040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800d33:	8b 45 08             	mov    0x8(%ebp),%eax
  800d36:	c1 e0 08             	shl    $0x8,%eax
  800d39:	a3 2c 51 80 00       	mov    %eax,0x80512c
	va_start(ap, fmt);
  800d3e:	8d 45 0c             	lea    0xc(%ebp),%eax
  800d41:	83 c0 04             	add    $0x4,%eax
  800d44:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800d47:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d4a:	83 ec 08             	sub    $0x8,%esp
  800d4d:	ff 75 f4             	pushl  -0xc(%ebp)
  800d50:	50                   	push   %eax
  800d51:	e8 34 ff ff ff       	call   800c8a <vcprintf>
  800d56:	83 c4 10             	add    $0x10,%esp
  800d59:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800d5c:	c7 05 2c 51 80 00 00 	movl   $0x700,0x80512c
  800d63:	07 00 00 

	return cnt;
  800d66:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d69:	c9                   	leave  
  800d6a:	c3                   	ret    

00800d6b <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800d6b:	55                   	push   %ebp
  800d6c:	89 e5                	mov    %esp,%ebp
  800d6e:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800d71:	e8 50 17 00 00       	call   8024c6 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800d76:	8d 45 0c             	lea    0xc(%ebp),%eax
  800d79:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800d7c:	8b 45 08             	mov    0x8(%ebp),%eax
  800d7f:	83 ec 08             	sub    $0x8,%esp
  800d82:	ff 75 f4             	pushl  -0xc(%ebp)
  800d85:	50                   	push   %eax
  800d86:	e8 ff fe ff ff       	call   800c8a <vcprintf>
  800d8b:	83 c4 10             	add    $0x10,%esp
  800d8e:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800d91:	e8 4a 17 00 00       	call   8024e0 <sys_unlock_cons>
	return cnt;
  800d96:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d99:	c9                   	leave  
  800d9a:	c3                   	ret    

00800d9b <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800d9b:	55                   	push   %ebp
  800d9c:	89 e5                	mov    %esp,%ebp
  800d9e:	53                   	push   %ebx
  800d9f:	83 ec 14             	sub    $0x14,%esp
  800da2:	8b 45 10             	mov    0x10(%ebp),%eax
  800da5:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800da8:	8b 45 14             	mov    0x14(%ebp),%eax
  800dab:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800dae:	8b 45 18             	mov    0x18(%ebp),%eax
  800db1:	ba 00 00 00 00       	mov    $0x0,%edx
  800db6:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800db9:	77 55                	ja     800e10 <printnum+0x75>
  800dbb:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800dbe:	72 05                	jb     800dc5 <printnum+0x2a>
  800dc0:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800dc3:	77 4b                	ja     800e10 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800dc5:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800dc8:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800dcb:	8b 45 18             	mov    0x18(%ebp),%eax
  800dce:	ba 00 00 00 00       	mov    $0x0,%edx
  800dd3:	52                   	push   %edx
  800dd4:	50                   	push   %eax
  800dd5:	ff 75 f4             	pushl  -0xc(%ebp)
  800dd8:	ff 75 f0             	pushl  -0x10(%ebp)
  800ddb:	e8 4c 2b 00 00       	call   80392c <__udivdi3>
  800de0:	83 c4 10             	add    $0x10,%esp
  800de3:	83 ec 04             	sub    $0x4,%esp
  800de6:	ff 75 20             	pushl  0x20(%ebp)
  800de9:	53                   	push   %ebx
  800dea:	ff 75 18             	pushl  0x18(%ebp)
  800ded:	52                   	push   %edx
  800dee:	50                   	push   %eax
  800def:	ff 75 0c             	pushl  0xc(%ebp)
  800df2:	ff 75 08             	pushl  0x8(%ebp)
  800df5:	e8 a1 ff ff ff       	call   800d9b <printnum>
  800dfa:	83 c4 20             	add    $0x20,%esp
  800dfd:	eb 1a                	jmp    800e19 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800dff:	83 ec 08             	sub    $0x8,%esp
  800e02:	ff 75 0c             	pushl  0xc(%ebp)
  800e05:	ff 75 20             	pushl  0x20(%ebp)
  800e08:	8b 45 08             	mov    0x8(%ebp),%eax
  800e0b:	ff d0                	call   *%eax
  800e0d:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800e10:	ff 4d 1c             	decl   0x1c(%ebp)
  800e13:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800e17:	7f e6                	jg     800dff <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800e19:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800e1c:	bb 00 00 00 00       	mov    $0x0,%ebx
  800e21:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800e24:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800e27:	53                   	push   %ebx
  800e28:	51                   	push   %ecx
  800e29:	52                   	push   %edx
  800e2a:	50                   	push   %eax
  800e2b:	e8 0c 2c 00 00       	call   803a3c <__umoddi3>
  800e30:	83 c4 10             	add    $0x10,%esp
  800e33:	05 74 42 80 00       	add    $0x804274,%eax
  800e38:	8a 00                	mov    (%eax),%al
  800e3a:	0f be c0             	movsbl %al,%eax
  800e3d:	83 ec 08             	sub    $0x8,%esp
  800e40:	ff 75 0c             	pushl  0xc(%ebp)
  800e43:	50                   	push   %eax
  800e44:	8b 45 08             	mov    0x8(%ebp),%eax
  800e47:	ff d0                	call   *%eax
  800e49:	83 c4 10             	add    $0x10,%esp
}
  800e4c:	90                   	nop
  800e4d:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800e50:	c9                   	leave  
  800e51:	c3                   	ret    

00800e52 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800e52:	55                   	push   %ebp
  800e53:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800e55:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800e59:	7e 1c                	jle    800e77 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800e5b:	8b 45 08             	mov    0x8(%ebp),%eax
  800e5e:	8b 00                	mov    (%eax),%eax
  800e60:	8d 50 08             	lea    0x8(%eax),%edx
  800e63:	8b 45 08             	mov    0x8(%ebp),%eax
  800e66:	89 10                	mov    %edx,(%eax)
  800e68:	8b 45 08             	mov    0x8(%ebp),%eax
  800e6b:	8b 00                	mov    (%eax),%eax
  800e6d:	83 e8 08             	sub    $0x8,%eax
  800e70:	8b 50 04             	mov    0x4(%eax),%edx
  800e73:	8b 00                	mov    (%eax),%eax
  800e75:	eb 40                	jmp    800eb7 <getuint+0x65>
	else if (lflag)
  800e77:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e7b:	74 1e                	je     800e9b <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800e7d:	8b 45 08             	mov    0x8(%ebp),%eax
  800e80:	8b 00                	mov    (%eax),%eax
  800e82:	8d 50 04             	lea    0x4(%eax),%edx
  800e85:	8b 45 08             	mov    0x8(%ebp),%eax
  800e88:	89 10                	mov    %edx,(%eax)
  800e8a:	8b 45 08             	mov    0x8(%ebp),%eax
  800e8d:	8b 00                	mov    (%eax),%eax
  800e8f:	83 e8 04             	sub    $0x4,%eax
  800e92:	8b 00                	mov    (%eax),%eax
  800e94:	ba 00 00 00 00       	mov    $0x0,%edx
  800e99:	eb 1c                	jmp    800eb7 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800e9b:	8b 45 08             	mov    0x8(%ebp),%eax
  800e9e:	8b 00                	mov    (%eax),%eax
  800ea0:	8d 50 04             	lea    0x4(%eax),%edx
  800ea3:	8b 45 08             	mov    0x8(%ebp),%eax
  800ea6:	89 10                	mov    %edx,(%eax)
  800ea8:	8b 45 08             	mov    0x8(%ebp),%eax
  800eab:	8b 00                	mov    (%eax),%eax
  800ead:	83 e8 04             	sub    $0x4,%eax
  800eb0:	8b 00                	mov    (%eax),%eax
  800eb2:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800eb7:	5d                   	pop    %ebp
  800eb8:	c3                   	ret    

00800eb9 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800eb9:	55                   	push   %ebp
  800eba:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800ebc:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800ec0:	7e 1c                	jle    800ede <getint+0x25>
		return va_arg(*ap, long long);
  800ec2:	8b 45 08             	mov    0x8(%ebp),%eax
  800ec5:	8b 00                	mov    (%eax),%eax
  800ec7:	8d 50 08             	lea    0x8(%eax),%edx
  800eca:	8b 45 08             	mov    0x8(%ebp),%eax
  800ecd:	89 10                	mov    %edx,(%eax)
  800ecf:	8b 45 08             	mov    0x8(%ebp),%eax
  800ed2:	8b 00                	mov    (%eax),%eax
  800ed4:	83 e8 08             	sub    $0x8,%eax
  800ed7:	8b 50 04             	mov    0x4(%eax),%edx
  800eda:	8b 00                	mov    (%eax),%eax
  800edc:	eb 38                	jmp    800f16 <getint+0x5d>
	else if (lflag)
  800ede:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800ee2:	74 1a                	je     800efe <getint+0x45>
		return va_arg(*ap, long);
  800ee4:	8b 45 08             	mov    0x8(%ebp),%eax
  800ee7:	8b 00                	mov    (%eax),%eax
  800ee9:	8d 50 04             	lea    0x4(%eax),%edx
  800eec:	8b 45 08             	mov    0x8(%ebp),%eax
  800eef:	89 10                	mov    %edx,(%eax)
  800ef1:	8b 45 08             	mov    0x8(%ebp),%eax
  800ef4:	8b 00                	mov    (%eax),%eax
  800ef6:	83 e8 04             	sub    $0x4,%eax
  800ef9:	8b 00                	mov    (%eax),%eax
  800efb:	99                   	cltd   
  800efc:	eb 18                	jmp    800f16 <getint+0x5d>
	else
		return va_arg(*ap, int);
  800efe:	8b 45 08             	mov    0x8(%ebp),%eax
  800f01:	8b 00                	mov    (%eax),%eax
  800f03:	8d 50 04             	lea    0x4(%eax),%edx
  800f06:	8b 45 08             	mov    0x8(%ebp),%eax
  800f09:	89 10                	mov    %edx,(%eax)
  800f0b:	8b 45 08             	mov    0x8(%ebp),%eax
  800f0e:	8b 00                	mov    (%eax),%eax
  800f10:	83 e8 04             	sub    $0x4,%eax
  800f13:	8b 00                	mov    (%eax),%eax
  800f15:	99                   	cltd   
}
  800f16:	5d                   	pop    %ebp
  800f17:	c3                   	ret    

00800f18 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800f18:	55                   	push   %ebp
  800f19:	89 e5                	mov    %esp,%ebp
  800f1b:	56                   	push   %esi
  800f1c:	53                   	push   %ebx
  800f1d:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800f20:	eb 17                	jmp    800f39 <vprintfmt+0x21>
			if (ch == '\0')
  800f22:	85 db                	test   %ebx,%ebx
  800f24:	0f 84 c1 03 00 00    	je     8012eb <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800f2a:	83 ec 08             	sub    $0x8,%esp
  800f2d:	ff 75 0c             	pushl  0xc(%ebp)
  800f30:	53                   	push   %ebx
  800f31:	8b 45 08             	mov    0x8(%ebp),%eax
  800f34:	ff d0                	call   *%eax
  800f36:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800f39:	8b 45 10             	mov    0x10(%ebp),%eax
  800f3c:	8d 50 01             	lea    0x1(%eax),%edx
  800f3f:	89 55 10             	mov    %edx,0x10(%ebp)
  800f42:	8a 00                	mov    (%eax),%al
  800f44:	0f b6 d8             	movzbl %al,%ebx
  800f47:	83 fb 25             	cmp    $0x25,%ebx
  800f4a:	75 d6                	jne    800f22 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800f4c:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800f50:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800f57:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800f5e:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800f65:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800f6c:	8b 45 10             	mov    0x10(%ebp),%eax
  800f6f:	8d 50 01             	lea    0x1(%eax),%edx
  800f72:	89 55 10             	mov    %edx,0x10(%ebp)
  800f75:	8a 00                	mov    (%eax),%al
  800f77:	0f b6 d8             	movzbl %al,%ebx
  800f7a:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800f7d:	83 f8 5b             	cmp    $0x5b,%eax
  800f80:	0f 87 3d 03 00 00    	ja     8012c3 <vprintfmt+0x3ab>
  800f86:	8b 04 85 98 42 80 00 	mov    0x804298(,%eax,4),%eax
  800f8d:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800f8f:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800f93:	eb d7                	jmp    800f6c <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800f95:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800f99:	eb d1                	jmp    800f6c <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800f9b:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800fa2:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800fa5:	89 d0                	mov    %edx,%eax
  800fa7:	c1 e0 02             	shl    $0x2,%eax
  800faa:	01 d0                	add    %edx,%eax
  800fac:	01 c0                	add    %eax,%eax
  800fae:	01 d8                	add    %ebx,%eax
  800fb0:	83 e8 30             	sub    $0x30,%eax
  800fb3:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800fb6:	8b 45 10             	mov    0x10(%ebp),%eax
  800fb9:	8a 00                	mov    (%eax),%al
  800fbb:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800fbe:	83 fb 2f             	cmp    $0x2f,%ebx
  800fc1:	7e 3e                	jle    801001 <vprintfmt+0xe9>
  800fc3:	83 fb 39             	cmp    $0x39,%ebx
  800fc6:	7f 39                	jg     801001 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800fc8:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800fcb:	eb d5                	jmp    800fa2 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800fcd:	8b 45 14             	mov    0x14(%ebp),%eax
  800fd0:	83 c0 04             	add    $0x4,%eax
  800fd3:	89 45 14             	mov    %eax,0x14(%ebp)
  800fd6:	8b 45 14             	mov    0x14(%ebp),%eax
  800fd9:	83 e8 04             	sub    $0x4,%eax
  800fdc:	8b 00                	mov    (%eax),%eax
  800fde:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800fe1:	eb 1f                	jmp    801002 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800fe3:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800fe7:	79 83                	jns    800f6c <vprintfmt+0x54>
				width = 0;
  800fe9:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800ff0:	e9 77 ff ff ff       	jmp    800f6c <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800ff5:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800ffc:	e9 6b ff ff ff       	jmp    800f6c <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  801001:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  801002:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801006:	0f 89 60 ff ff ff    	jns    800f6c <vprintfmt+0x54>
				width = precision, precision = -1;
  80100c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80100f:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  801012:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  801019:	e9 4e ff ff ff       	jmp    800f6c <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  80101e:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  801021:	e9 46 ff ff ff       	jmp    800f6c <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  801026:	8b 45 14             	mov    0x14(%ebp),%eax
  801029:	83 c0 04             	add    $0x4,%eax
  80102c:	89 45 14             	mov    %eax,0x14(%ebp)
  80102f:	8b 45 14             	mov    0x14(%ebp),%eax
  801032:	83 e8 04             	sub    $0x4,%eax
  801035:	8b 00                	mov    (%eax),%eax
  801037:	83 ec 08             	sub    $0x8,%esp
  80103a:	ff 75 0c             	pushl  0xc(%ebp)
  80103d:	50                   	push   %eax
  80103e:	8b 45 08             	mov    0x8(%ebp),%eax
  801041:	ff d0                	call   *%eax
  801043:	83 c4 10             	add    $0x10,%esp
			break;
  801046:	e9 9b 02 00 00       	jmp    8012e6 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  80104b:	8b 45 14             	mov    0x14(%ebp),%eax
  80104e:	83 c0 04             	add    $0x4,%eax
  801051:	89 45 14             	mov    %eax,0x14(%ebp)
  801054:	8b 45 14             	mov    0x14(%ebp),%eax
  801057:	83 e8 04             	sub    $0x4,%eax
  80105a:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  80105c:	85 db                	test   %ebx,%ebx
  80105e:	79 02                	jns    801062 <vprintfmt+0x14a>
				err = -err;
  801060:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  801062:	83 fb 64             	cmp    $0x64,%ebx
  801065:	7f 0b                	jg     801072 <vprintfmt+0x15a>
  801067:	8b 34 9d e0 40 80 00 	mov    0x8040e0(,%ebx,4),%esi
  80106e:	85 f6                	test   %esi,%esi
  801070:	75 19                	jne    80108b <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  801072:	53                   	push   %ebx
  801073:	68 85 42 80 00       	push   $0x804285
  801078:	ff 75 0c             	pushl  0xc(%ebp)
  80107b:	ff 75 08             	pushl  0x8(%ebp)
  80107e:	e8 70 02 00 00       	call   8012f3 <printfmt>
  801083:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  801086:	e9 5b 02 00 00       	jmp    8012e6 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  80108b:	56                   	push   %esi
  80108c:	68 8e 42 80 00       	push   $0x80428e
  801091:	ff 75 0c             	pushl  0xc(%ebp)
  801094:	ff 75 08             	pushl  0x8(%ebp)
  801097:	e8 57 02 00 00       	call   8012f3 <printfmt>
  80109c:	83 c4 10             	add    $0x10,%esp
			break;
  80109f:	e9 42 02 00 00       	jmp    8012e6 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  8010a4:	8b 45 14             	mov    0x14(%ebp),%eax
  8010a7:	83 c0 04             	add    $0x4,%eax
  8010aa:	89 45 14             	mov    %eax,0x14(%ebp)
  8010ad:	8b 45 14             	mov    0x14(%ebp),%eax
  8010b0:	83 e8 04             	sub    $0x4,%eax
  8010b3:	8b 30                	mov    (%eax),%esi
  8010b5:	85 f6                	test   %esi,%esi
  8010b7:	75 05                	jne    8010be <vprintfmt+0x1a6>
				p = "(null)";
  8010b9:	be 91 42 80 00       	mov    $0x804291,%esi
			if (width > 0 && padc != '-')
  8010be:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8010c2:	7e 6d                	jle    801131 <vprintfmt+0x219>
  8010c4:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  8010c8:	74 67                	je     801131 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  8010ca:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8010cd:	83 ec 08             	sub    $0x8,%esp
  8010d0:	50                   	push   %eax
  8010d1:	56                   	push   %esi
  8010d2:	e8 1e 03 00 00       	call   8013f5 <strnlen>
  8010d7:	83 c4 10             	add    $0x10,%esp
  8010da:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  8010dd:	eb 16                	jmp    8010f5 <vprintfmt+0x1dd>
					putch(padc, putdat);
  8010df:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  8010e3:	83 ec 08             	sub    $0x8,%esp
  8010e6:	ff 75 0c             	pushl  0xc(%ebp)
  8010e9:	50                   	push   %eax
  8010ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8010ed:	ff d0                	call   *%eax
  8010ef:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  8010f2:	ff 4d e4             	decl   -0x1c(%ebp)
  8010f5:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8010f9:	7f e4                	jg     8010df <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8010fb:	eb 34                	jmp    801131 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  8010fd:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  801101:	74 1c                	je     80111f <vprintfmt+0x207>
  801103:	83 fb 1f             	cmp    $0x1f,%ebx
  801106:	7e 05                	jle    80110d <vprintfmt+0x1f5>
  801108:	83 fb 7e             	cmp    $0x7e,%ebx
  80110b:	7e 12                	jle    80111f <vprintfmt+0x207>
					putch('?', putdat);
  80110d:	83 ec 08             	sub    $0x8,%esp
  801110:	ff 75 0c             	pushl  0xc(%ebp)
  801113:	6a 3f                	push   $0x3f
  801115:	8b 45 08             	mov    0x8(%ebp),%eax
  801118:	ff d0                	call   *%eax
  80111a:	83 c4 10             	add    $0x10,%esp
  80111d:	eb 0f                	jmp    80112e <vprintfmt+0x216>
				else
					putch(ch, putdat);
  80111f:	83 ec 08             	sub    $0x8,%esp
  801122:	ff 75 0c             	pushl  0xc(%ebp)
  801125:	53                   	push   %ebx
  801126:	8b 45 08             	mov    0x8(%ebp),%eax
  801129:	ff d0                	call   *%eax
  80112b:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  80112e:	ff 4d e4             	decl   -0x1c(%ebp)
  801131:	89 f0                	mov    %esi,%eax
  801133:	8d 70 01             	lea    0x1(%eax),%esi
  801136:	8a 00                	mov    (%eax),%al
  801138:	0f be d8             	movsbl %al,%ebx
  80113b:	85 db                	test   %ebx,%ebx
  80113d:	74 24                	je     801163 <vprintfmt+0x24b>
  80113f:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  801143:	78 b8                	js     8010fd <vprintfmt+0x1e5>
  801145:	ff 4d e0             	decl   -0x20(%ebp)
  801148:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80114c:	79 af                	jns    8010fd <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  80114e:	eb 13                	jmp    801163 <vprintfmt+0x24b>
				putch(' ', putdat);
  801150:	83 ec 08             	sub    $0x8,%esp
  801153:	ff 75 0c             	pushl  0xc(%ebp)
  801156:	6a 20                	push   $0x20
  801158:	8b 45 08             	mov    0x8(%ebp),%eax
  80115b:	ff d0                	call   *%eax
  80115d:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  801160:	ff 4d e4             	decl   -0x1c(%ebp)
  801163:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801167:	7f e7                	jg     801150 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  801169:	e9 78 01 00 00       	jmp    8012e6 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  80116e:	83 ec 08             	sub    $0x8,%esp
  801171:	ff 75 e8             	pushl  -0x18(%ebp)
  801174:	8d 45 14             	lea    0x14(%ebp),%eax
  801177:	50                   	push   %eax
  801178:	e8 3c fd ff ff       	call   800eb9 <getint>
  80117d:	83 c4 10             	add    $0x10,%esp
  801180:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801183:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  801186:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801189:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80118c:	85 d2                	test   %edx,%edx
  80118e:	79 23                	jns    8011b3 <vprintfmt+0x29b>
				putch('-', putdat);
  801190:	83 ec 08             	sub    $0x8,%esp
  801193:	ff 75 0c             	pushl  0xc(%ebp)
  801196:	6a 2d                	push   $0x2d
  801198:	8b 45 08             	mov    0x8(%ebp),%eax
  80119b:	ff d0                	call   *%eax
  80119d:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  8011a0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8011a3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8011a6:	f7 d8                	neg    %eax
  8011a8:	83 d2 00             	adc    $0x0,%edx
  8011ab:	f7 da                	neg    %edx
  8011ad:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8011b0:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  8011b3:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8011ba:	e9 bc 00 00 00       	jmp    80127b <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  8011bf:	83 ec 08             	sub    $0x8,%esp
  8011c2:	ff 75 e8             	pushl  -0x18(%ebp)
  8011c5:	8d 45 14             	lea    0x14(%ebp),%eax
  8011c8:	50                   	push   %eax
  8011c9:	e8 84 fc ff ff       	call   800e52 <getuint>
  8011ce:	83 c4 10             	add    $0x10,%esp
  8011d1:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8011d4:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  8011d7:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8011de:	e9 98 00 00 00       	jmp    80127b <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  8011e3:	83 ec 08             	sub    $0x8,%esp
  8011e6:	ff 75 0c             	pushl  0xc(%ebp)
  8011e9:	6a 58                	push   $0x58
  8011eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ee:	ff d0                	call   *%eax
  8011f0:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8011f3:	83 ec 08             	sub    $0x8,%esp
  8011f6:	ff 75 0c             	pushl  0xc(%ebp)
  8011f9:	6a 58                	push   $0x58
  8011fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8011fe:	ff d0                	call   *%eax
  801200:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  801203:	83 ec 08             	sub    $0x8,%esp
  801206:	ff 75 0c             	pushl  0xc(%ebp)
  801209:	6a 58                	push   $0x58
  80120b:	8b 45 08             	mov    0x8(%ebp),%eax
  80120e:	ff d0                	call   *%eax
  801210:	83 c4 10             	add    $0x10,%esp
			break;
  801213:	e9 ce 00 00 00       	jmp    8012e6 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  801218:	83 ec 08             	sub    $0x8,%esp
  80121b:	ff 75 0c             	pushl  0xc(%ebp)
  80121e:	6a 30                	push   $0x30
  801220:	8b 45 08             	mov    0x8(%ebp),%eax
  801223:	ff d0                	call   *%eax
  801225:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  801228:	83 ec 08             	sub    $0x8,%esp
  80122b:	ff 75 0c             	pushl  0xc(%ebp)
  80122e:	6a 78                	push   $0x78
  801230:	8b 45 08             	mov    0x8(%ebp),%eax
  801233:	ff d0                	call   *%eax
  801235:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  801238:	8b 45 14             	mov    0x14(%ebp),%eax
  80123b:	83 c0 04             	add    $0x4,%eax
  80123e:	89 45 14             	mov    %eax,0x14(%ebp)
  801241:	8b 45 14             	mov    0x14(%ebp),%eax
  801244:	83 e8 04             	sub    $0x4,%eax
  801247:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  801249:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80124c:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  801253:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  80125a:	eb 1f                	jmp    80127b <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  80125c:	83 ec 08             	sub    $0x8,%esp
  80125f:	ff 75 e8             	pushl  -0x18(%ebp)
  801262:	8d 45 14             	lea    0x14(%ebp),%eax
  801265:	50                   	push   %eax
  801266:	e8 e7 fb ff ff       	call   800e52 <getuint>
  80126b:	83 c4 10             	add    $0x10,%esp
  80126e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801271:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  801274:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  80127b:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  80127f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801282:	83 ec 04             	sub    $0x4,%esp
  801285:	52                   	push   %edx
  801286:	ff 75 e4             	pushl  -0x1c(%ebp)
  801289:	50                   	push   %eax
  80128a:	ff 75 f4             	pushl  -0xc(%ebp)
  80128d:	ff 75 f0             	pushl  -0x10(%ebp)
  801290:	ff 75 0c             	pushl  0xc(%ebp)
  801293:	ff 75 08             	pushl  0x8(%ebp)
  801296:	e8 00 fb ff ff       	call   800d9b <printnum>
  80129b:	83 c4 20             	add    $0x20,%esp
			break;
  80129e:	eb 46                	jmp    8012e6 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  8012a0:	83 ec 08             	sub    $0x8,%esp
  8012a3:	ff 75 0c             	pushl  0xc(%ebp)
  8012a6:	53                   	push   %ebx
  8012a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8012aa:	ff d0                	call   *%eax
  8012ac:	83 c4 10             	add    $0x10,%esp
			break;
  8012af:	eb 35                	jmp    8012e6 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  8012b1:	c6 05 40 50 80 00 00 	movb   $0x0,0x805040
			break;
  8012b8:	eb 2c                	jmp    8012e6 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  8012ba:	c6 05 40 50 80 00 01 	movb   $0x1,0x805040
			break;
  8012c1:	eb 23                	jmp    8012e6 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  8012c3:	83 ec 08             	sub    $0x8,%esp
  8012c6:	ff 75 0c             	pushl  0xc(%ebp)
  8012c9:	6a 25                	push   $0x25
  8012cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8012ce:	ff d0                	call   *%eax
  8012d0:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  8012d3:	ff 4d 10             	decl   0x10(%ebp)
  8012d6:	eb 03                	jmp    8012db <vprintfmt+0x3c3>
  8012d8:	ff 4d 10             	decl   0x10(%ebp)
  8012db:	8b 45 10             	mov    0x10(%ebp),%eax
  8012de:	48                   	dec    %eax
  8012df:	8a 00                	mov    (%eax),%al
  8012e1:	3c 25                	cmp    $0x25,%al
  8012e3:	75 f3                	jne    8012d8 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  8012e5:	90                   	nop
		}
	}
  8012e6:	e9 35 fc ff ff       	jmp    800f20 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  8012eb:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  8012ec:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8012ef:	5b                   	pop    %ebx
  8012f0:	5e                   	pop    %esi
  8012f1:	5d                   	pop    %ebp
  8012f2:	c3                   	ret    

008012f3 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  8012f3:	55                   	push   %ebp
  8012f4:	89 e5                	mov    %esp,%ebp
  8012f6:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  8012f9:	8d 45 10             	lea    0x10(%ebp),%eax
  8012fc:	83 c0 04             	add    $0x4,%eax
  8012ff:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  801302:	8b 45 10             	mov    0x10(%ebp),%eax
  801305:	ff 75 f4             	pushl  -0xc(%ebp)
  801308:	50                   	push   %eax
  801309:	ff 75 0c             	pushl  0xc(%ebp)
  80130c:	ff 75 08             	pushl  0x8(%ebp)
  80130f:	e8 04 fc ff ff       	call   800f18 <vprintfmt>
  801314:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  801317:	90                   	nop
  801318:	c9                   	leave  
  801319:	c3                   	ret    

0080131a <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  80131a:	55                   	push   %ebp
  80131b:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  80131d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801320:	8b 40 08             	mov    0x8(%eax),%eax
  801323:	8d 50 01             	lea    0x1(%eax),%edx
  801326:	8b 45 0c             	mov    0xc(%ebp),%eax
  801329:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  80132c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80132f:	8b 10                	mov    (%eax),%edx
  801331:	8b 45 0c             	mov    0xc(%ebp),%eax
  801334:	8b 40 04             	mov    0x4(%eax),%eax
  801337:	39 c2                	cmp    %eax,%edx
  801339:	73 12                	jae    80134d <sprintputch+0x33>
		*b->buf++ = ch;
  80133b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80133e:	8b 00                	mov    (%eax),%eax
  801340:	8d 48 01             	lea    0x1(%eax),%ecx
  801343:	8b 55 0c             	mov    0xc(%ebp),%edx
  801346:	89 0a                	mov    %ecx,(%edx)
  801348:	8b 55 08             	mov    0x8(%ebp),%edx
  80134b:	88 10                	mov    %dl,(%eax)
}
  80134d:	90                   	nop
  80134e:	5d                   	pop    %ebp
  80134f:	c3                   	ret    

00801350 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  801350:	55                   	push   %ebp
  801351:	89 e5                	mov    %esp,%ebp
  801353:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  801356:	8b 45 08             	mov    0x8(%ebp),%eax
  801359:	89 45 ec             	mov    %eax,-0x14(%ebp)
  80135c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80135f:	8d 50 ff             	lea    -0x1(%eax),%edx
  801362:	8b 45 08             	mov    0x8(%ebp),%eax
  801365:	01 d0                	add    %edx,%eax
  801367:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80136a:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  801371:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801375:	74 06                	je     80137d <vsnprintf+0x2d>
  801377:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80137b:	7f 07                	jg     801384 <vsnprintf+0x34>
		return -E_INVAL;
  80137d:	b8 03 00 00 00       	mov    $0x3,%eax
  801382:	eb 20                	jmp    8013a4 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  801384:	ff 75 14             	pushl  0x14(%ebp)
  801387:	ff 75 10             	pushl  0x10(%ebp)
  80138a:	8d 45 ec             	lea    -0x14(%ebp),%eax
  80138d:	50                   	push   %eax
  80138e:	68 1a 13 80 00       	push   $0x80131a
  801393:	e8 80 fb ff ff       	call   800f18 <vprintfmt>
  801398:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  80139b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80139e:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  8013a1:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8013a4:	c9                   	leave  
  8013a5:	c3                   	ret    

008013a6 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  8013a6:	55                   	push   %ebp
  8013a7:	89 e5                	mov    %esp,%ebp
  8013a9:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  8013ac:	8d 45 10             	lea    0x10(%ebp),%eax
  8013af:	83 c0 04             	add    $0x4,%eax
  8013b2:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  8013b5:	8b 45 10             	mov    0x10(%ebp),%eax
  8013b8:	ff 75 f4             	pushl  -0xc(%ebp)
  8013bb:	50                   	push   %eax
  8013bc:	ff 75 0c             	pushl  0xc(%ebp)
  8013bf:	ff 75 08             	pushl  0x8(%ebp)
  8013c2:	e8 89 ff ff ff       	call   801350 <vsnprintf>
  8013c7:	83 c4 10             	add    $0x10,%esp
  8013ca:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  8013cd:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8013d0:	c9                   	leave  
  8013d1:	c3                   	ret    

008013d2 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  8013d2:	55                   	push   %ebp
  8013d3:	89 e5                	mov    %esp,%ebp
  8013d5:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  8013d8:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8013df:	eb 06                	jmp    8013e7 <strlen+0x15>
		n++;
  8013e1:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  8013e4:	ff 45 08             	incl   0x8(%ebp)
  8013e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8013ea:	8a 00                	mov    (%eax),%al
  8013ec:	84 c0                	test   %al,%al
  8013ee:	75 f1                	jne    8013e1 <strlen+0xf>
		n++;
	return n;
  8013f0:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8013f3:	c9                   	leave  
  8013f4:	c3                   	ret    

008013f5 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  8013f5:	55                   	push   %ebp
  8013f6:	89 e5                	mov    %esp,%ebp
  8013f8:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8013fb:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801402:	eb 09                	jmp    80140d <strnlen+0x18>
		n++;
  801404:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801407:	ff 45 08             	incl   0x8(%ebp)
  80140a:	ff 4d 0c             	decl   0xc(%ebp)
  80140d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801411:	74 09                	je     80141c <strnlen+0x27>
  801413:	8b 45 08             	mov    0x8(%ebp),%eax
  801416:	8a 00                	mov    (%eax),%al
  801418:	84 c0                	test   %al,%al
  80141a:	75 e8                	jne    801404 <strnlen+0xf>
		n++;
	return n;
  80141c:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80141f:	c9                   	leave  
  801420:	c3                   	ret    

00801421 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  801421:	55                   	push   %ebp
  801422:	89 e5                	mov    %esp,%ebp
  801424:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  801427:	8b 45 08             	mov    0x8(%ebp),%eax
  80142a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  80142d:	90                   	nop
  80142e:	8b 45 08             	mov    0x8(%ebp),%eax
  801431:	8d 50 01             	lea    0x1(%eax),%edx
  801434:	89 55 08             	mov    %edx,0x8(%ebp)
  801437:	8b 55 0c             	mov    0xc(%ebp),%edx
  80143a:	8d 4a 01             	lea    0x1(%edx),%ecx
  80143d:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  801440:	8a 12                	mov    (%edx),%dl
  801442:	88 10                	mov    %dl,(%eax)
  801444:	8a 00                	mov    (%eax),%al
  801446:	84 c0                	test   %al,%al
  801448:	75 e4                	jne    80142e <strcpy+0xd>
		/* do nothing */;
	return ret;
  80144a:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80144d:	c9                   	leave  
  80144e:	c3                   	ret    

0080144f <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  80144f:	55                   	push   %ebp
  801450:	89 e5                	mov    %esp,%ebp
  801452:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  801455:	8b 45 08             	mov    0x8(%ebp),%eax
  801458:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  80145b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801462:	eb 1f                	jmp    801483 <strncpy+0x34>
		*dst++ = *src;
  801464:	8b 45 08             	mov    0x8(%ebp),%eax
  801467:	8d 50 01             	lea    0x1(%eax),%edx
  80146a:	89 55 08             	mov    %edx,0x8(%ebp)
  80146d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801470:	8a 12                	mov    (%edx),%dl
  801472:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  801474:	8b 45 0c             	mov    0xc(%ebp),%eax
  801477:	8a 00                	mov    (%eax),%al
  801479:	84 c0                	test   %al,%al
  80147b:	74 03                	je     801480 <strncpy+0x31>
			src++;
  80147d:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  801480:	ff 45 fc             	incl   -0x4(%ebp)
  801483:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801486:	3b 45 10             	cmp    0x10(%ebp),%eax
  801489:	72 d9                	jb     801464 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  80148b:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80148e:	c9                   	leave  
  80148f:	c3                   	ret    

00801490 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  801490:	55                   	push   %ebp
  801491:	89 e5                	mov    %esp,%ebp
  801493:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  801496:	8b 45 08             	mov    0x8(%ebp),%eax
  801499:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  80149c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8014a0:	74 30                	je     8014d2 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  8014a2:	eb 16                	jmp    8014ba <strlcpy+0x2a>
			*dst++ = *src++;
  8014a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8014a7:	8d 50 01             	lea    0x1(%eax),%edx
  8014aa:	89 55 08             	mov    %edx,0x8(%ebp)
  8014ad:	8b 55 0c             	mov    0xc(%ebp),%edx
  8014b0:	8d 4a 01             	lea    0x1(%edx),%ecx
  8014b3:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8014b6:	8a 12                	mov    (%edx),%dl
  8014b8:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  8014ba:	ff 4d 10             	decl   0x10(%ebp)
  8014bd:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8014c1:	74 09                	je     8014cc <strlcpy+0x3c>
  8014c3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014c6:	8a 00                	mov    (%eax),%al
  8014c8:	84 c0                	test   %al,%al
  8014ca:	75 d8                	jne    8014a4 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  8014cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8014cf:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  8014d2:	8b 55 08             	mov    0x8(%ebp),%edx
  8014d5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8014d8:	29 c2                	sub    %eax,%edx
  8014da:	89 d0                	mov    %edx,%eax
}
  8014dc:	c9                   	leave  
  8014dd:	c3                   	ret    

008014de <strcmp>:

int
strcmp(const char *p, const char *q)
{
  8014de:	55                   	push   %ebp
  8014df:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  8014e1:	eb 06                	jmp    8014e9 <strcmp+0xb>
		p++, q++;
  8014e3:	ff 45 08             	incl   0x8(%ebp)
  8014e6:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  8014e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8014ec:	8a 00                	mov    (%eax),%al
  8014ee:	84 c0                	test   %al,%al
  8014f0:	74 0e                	je     801500 <strcmp+0x22>
  8014f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8014f5:	8a 10                	mov    (%eax),%dl
  8014f7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014fa:	8a 00                	mov    (%eax),%al
  8014fc:	38 c2                	cmp    %al,%dl
  8014fe:	74 e3                	je     8014e3 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  801500:	8b 45 08             	mov    0x8(%ebp),%eax
  801503:	8a 00                	mov    (%eax),%al
  801505:	0f b6 d0             	movzbl %al,%edx
  801508:	8b 45 0c             	mov    0xc(%ebp),%eax
  80150b:	8a 00                	mov    (%eax),%al
  80150d:	0f b6 c0             	movzbl %al,%eax
  801510:	29 c2                	sub    %eax,%edx
  801512:	89 d0                	mov    %edx,%eax
}
  801514:	5d                   	pop    %ebp
  801515:	c3                   	ret    

00801516 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  801516:	55                   	push   %ebp
  801517:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  801519:	eb 09                	jmp    801524 <strncmp+0xe>
		n--, p++, q++;
  80151b:	ff 4d 10             	decl   0x10(%ebp)
  80151e:	ff 45 08             	incl   0x8(%ebp)
  801521:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  801524:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801528:	74 17                	je     801541 <strncmp+0x2b>
  80152a:	8b 45 08             	mov    0x8(%ebp),%eax
  80152d:	8a 00                	mov    (%eax),%al
  80152f:	84 c0                	test   %al,%al
  801531:	74 0e                	je     801541 <strncmp+0x2b>
  801533:	8b 45 08             	mov    0x8(%ebp),%eax
  801536:	8a 10                	mov    (%eax),%dl
  801538:	8b 45 0c             	mov    0xc(%ebp),%eax
  80153b:	8a 00                	mov    (%eax),%al
  80153d:	38 c2                	cmp    %al,%dl
  80153f:	74 da                	je     80151b <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  801541:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801545:	75 07                	jne    80154e <strncmp+0x38>
		return 0;
  801547:	b8 00 00 00 00       	mov    $0x0,%eax
  80154c:	eb 14                	jmp    801562 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  80154e:	8b 45 08             	mov    0x8(%ebp),%eax
  801551:	8a 00                	mov    (%eax),%al
  801553:	0f b6 d0             	movzbl %al,%edx
  801556:	8b 45 0c             	mov    0xc(%ebp),%eax
  801559:	8a 00                	mov    (%eax),%al
  80155b:	0f b6 c0             	movzbl %al,%eax
  80155e:	29 c2                	sub    %eax,%edx
  801560:	89 d0                	mov    %edx,%eax
}
  801562:	5d                   	pop    %ebp
  801563:	c3                   	ret    

00801564 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  801564:	55                   	push   %ebp
  801565:	89 e5                	mov    %esp,%ebp
  801567:	83 ec 04             	sub    $0x4,%esp
  80156a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80156d:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801570:	eb 12                	jmp    801584 <strchr+0x20>
		if (*s == c)
  801572:	8b 45 08             	mov    0x8(%ebp),%eax
  801575:	8a 00                	mov    (%eax),%al
  801577:	3a 45 fc             	cmp    -0x4(%ebp),%al
  80157a:	75 05                	jne    801581 <strchr+0x1d>
			return (char *) s;
  80157c:	8b 45 08             	mov    0x8(%ebp),%eax
  80157f:	eb 11                	jmp    801592 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  801581:	ff 45 08             	incl   0x8(%ebp)
  801584:	8b 45 08             	mov    0x8(%ebp),%eax
  801587:	8a 00                	mov    (%eax),%al
  801589:	84 c0                	test   %al,%al
  80158b:	75 e5                	jne    801572 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  80158d:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801592:	c9                   	leave  
  801593:	c3                   	ret    

00801594 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  801594:	55                   	push   %ebp
  801595:	89 e5                	mov    %esp,%ebp
  801597:	83 ec 04             	sub    $0x4,%esp
  80159a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80159d:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8015a0:	eb 0d                	jmp    8015af <strfind+0x1b>
		if (*s == c)
  8015a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8015a5:	8a 00                	mov    (%eax),%al
  8015a7:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8015aa:	74 0e                	je     8015ba <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  8015ac:	ff 45 08             	incl   0x8(%ebp)
  8015af:	8b 45 08             	mov    0x8(%ebp),%eax
  8015b2:	8a 00                	mov    (%eax),%al
  8015b4:	84 c0                	test   %al,%al
  8015b6:	75 ea                	jne    8015a2 <strfind+0xe>
  8015b8:	eb 01                	jmp    8015bb <strfind+0x27>
		if (*s == c)
			break;
  8015ba:	90                   	nop
	return (char *) s;
  8015bb:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8015be:	c9                   	leave  
  8015bf:	c3                   	ret    

008015c0 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  8015c0:	55                   	push   %ebp
  8015c1:	89 e5                	mov    %esp,%ebp
  8015c3:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  8015c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8015c9:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  8015cc:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8015d0:	76 63                	jbe    801635 <memset+0x75>
		uint64 data_block = c;
  8015d2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015d5:	99                   	cltd   
  8015d6:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8015d9:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  8015dc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8015df:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8015e2:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  8015e6:	c1 e0 08             	shl    $0x8,%eax
  8015e9:	09 45 f0             	or     %eax,-0x10(%ebp)
  8015ec:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  8015ef:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8015f2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8015f5:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  8015f9:	c1 e0 10             	shl    $0x10,%eax
  8015fc:	09 45 f0             	or     %eax,-0x10(%ebp)
  8015ff:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  801602:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801605:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801608:	89 c2                	mov    %eax,%edx
  80160a:	b8 00 00 00 00       	mov    $0x0,%eax
  80160f:	09 45 f0             	or     %eax,-0x10(%ebp)
  801612:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  801615:	eb 18                	jmp    80162f <memset+0x6f>
			*p64++ = data_block, n -= 8;
  801617:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80161a:	8d 41 08             	lea    0x8(%ecx),%eax
  80161d:	89 45 fc             	mov    %eax,-0x4(%ebp)
  801620:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801623:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801626:	89 01                	mov    %eax,(%ecx)
  801628:	89 51 04             	mov    %edx,0x4(%ecx)
  80162b:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  80162f:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801633:	77 e2                	ja     801617 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  801635:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801639:	74 23                	je     80165e <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  80163b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80163e:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  801641:	eb 0e                	jmp    801651 <memset+0x91>
			*p8++ = (uint8)c;
  801643:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801646:	8d 50 01             	lea    0x1(%eax),%edx
  801649:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80164c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80164f:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  801651:	8b 45 10             	mov    0x10(%ebp),%eax
  801654:	8d 50 ff             	lea    -0x1(%eax),%edx
  801657:	89 55 10             	mov    %edx,0x10(%ebp)
  80165a:	85 c0                	test   %eax,%eax
  80165c:	75 e5                	jne    801643 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  80165e:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801661:	c9                   	leave  
  801662:	c3                   	ret    

00801663 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  801663:	55                   	push   %ebp
  801664:	89 e5                	mov    %esp,%ebp
  801666:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  801669:	8b 45 0c             	mov    0xc(%ebp),%eax
  80166c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  80166f:	8b 45 08             	mov    0x8(%ebp),%eax
  801672:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  801675:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801679:	76 24                	jbe    80169f <memcpy+0x3c>
		while(n >= 8){
  80167b:	eb 1c                	jmp    801699 <memcpy+0x36>
			*d64 = *s64;
  80167d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801680:	8b 50 04             	mov    0x4(%eax),%edx
  801683:	8b 00                	mov    (%eax),%eax
  801685:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801688:	89 01                	mov    %eax,(%ecx)
  80168a:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  80168d:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  801691:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  801695:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  801699:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80169d:	77 de                	ja     80167d <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  80169f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8016a3:	74 31                	je     8016d6 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  8016a5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016a8:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  8016ab:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8016ae:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  8016b1:	eb 16                	jmp    8016c9 <memcpy+0x66>
			*d8++ = *s8++;
  8016b3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8016b6:	8d 50 01             	lea    0x1(%eax),%edx
  8016b9:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8016bc:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8016bf:	8d 4a 01             	lea    0x1(%edx),%ecx
  8016c2:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  8016c5:	8a 12                	mov    (%edx),%dl
  8016c7:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  8016c9:	8b 45 10             	mov    0x10(%ebp),%eax
  8016cc:	8d 50 ff             	lea    -0x1(%eax),%edx
  8016cf:	89 55 10             	mov    %edx,0x10(%ebp)
  8016d2:	85 c0                	test   %eax,%eax
  8016d4:	75 dd                	jne    8016b3 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  8016d6:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8016d9:	c9                   	leave  
  8016da:	c3                   	ret    

008016db <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  8016db:	55                   	push   %ebp
  8016dc:	89 e5                	mov    %esp,%ebp
  8016de:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  8016e1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016e4:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  8016e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8016ea:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  8016ed:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016f0:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8016f3:	73 50                	jae    801745 <memmove+0x6a>
  8016f5:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016f8:	8b 45 10             	mov    0x10(%ebp),%eax
  8016fb:	01 d0                	add    %edx,%eax
  8016fd:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801700:	76 43                	jbe    801745 <memmove+0x6a>
		s += n;
  801702:	8b 45 10             	mov    0x10(%ebp),%eax
  801705:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801708:	8b 45 10             	mov    0x10(%ebp),%eax
  80170b:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  80170e:	eb 10                	jmp    801720 <memmove+0x45>
			*--d = *--s;
  801710:	ff 4d f8             	decl   -0x8(%ebp)
  801713:	ff 4d fc             	decl   -0x4(%ebp)
  801716:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801719:	8a 10                	mov    (%eax),%dl
  80171b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80171e:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  801720:	8b 45 10             	mov    0x10(%ebp),%eax
  801723:	8d 50 ff             	lea    -0x1(%eax),%edx
  801726:	89 55 10             	mov    %edx,0x10(%ebp)
  801729:	85 c0                	test   %eax,%eax
  80172b:	75 e3                	jne    801710 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  80172d:	eb 23                	jmp    801752 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  80172f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801732:	8d 50 01             	lea    0x1(%eax),%edx
  801735:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801738:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80173b:	8d 4a 01             	lea    0x1(%edx),%ecx
  80173e:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  801741:	8a 12                	mov    (%edx),%dl
  801743:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  801745:	8b 45 10             	mov    0x10(%ebp),%eax
  801748:	8d 50 ff             	lea    -0x1(%eax),%edx
  80174b:	89 55 10             	mov    %edx,0x10(%ebp)
  80174e:	85 c0                	test   %eax,%eax
  801750:	75 dd                	jne    80172f <memmove+0x54>
			*d++ = *s++;

	return dst;
  801752:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801755:	c9                   	leave  
  801756:	c3                   	ret    

00801757 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801757:	55                   	push   %ebp
  801758:	89 e5                	mov    %esp,%ebp
  80175a:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  80175d:	8b 45 08             	mov    0x8(%ebp),%eax
  801760:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  801763:	8b 45 0c             	mov    0xc(%ebp),%eax
  801766:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  801769:	eb 2a                	jmp    801795 <memcmp+0x3e>
		if (*s1 != *s2)
  80176b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80176e:	8a 10                	mov    (%eax),%dl
  801770:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801773:	8a 00                	mov    (%eax),%al
  801775:	38 c2                	cmp    %al,%dl
  801777:	74 16                	je     80178f <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  801779:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80177c:	8a 00                	mov    (%eax),%al
  80177e:	0f b6 d0             	movzbl %al,%edx
  801781:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801784:	8a 00                	mov    (%eax),%al
  801786:	0f b6 c0             	movzbl %al,%eax
  801789:	29 c2                	sub    %eax,%edx
  80178b:	89 d0                	mov    %edx,%eax
  80178d:	eb 18                	jmp    8017a7 <memcmp+0x50>
		s1++, s2++;
  80178f:	ff 45 fc             	incl   -0x4(%ebp)
  801792:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801795:	8b 45 10             	mov    0x10(%ebp),%eax
  801798:	8d 50 ff             	lea    -0x1(%eax),%edx
  80179b:	89 55 10             	mov    %edx,0x10(%ebp)
  80179e:	85 c0                	test   %eax,%eax
  8017a0:	75 c9                	jne    80176b <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  8017a2:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8017a7:	c9                   	leave  
  8017a8:	c3                   	ret    

008017a9 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  8017a9:	55                   	push   %ebp
  8017aa:	89 e5                	mov    %esp,%ebp
  8017ac:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  8017af:	8b 55 08             	mov    0x8(%ebp),%edx
  8017b2:	8b 45 10             	mov    0x10(%ebp),%eax
  8017b5:	01 d0                	add    %edx,%eax
  8017b7:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  8017ba:	eb 15                	jmp    8017d1 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  8017bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8017bf:	8a 00                	mov    (%eax),%al
  8017c1:	0f b6 d0             	movzbl %al,%edx
  8017c4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017c7:	0f b6 c0             	movzbl %al,%eax
  8017ca:	39 c2                	cmp    %eax,%edx
  8017cc:	74 0d                	je     8017db <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  8017ce:	ff 45 08             	incl   0x8(%ebp)
  8017d1:	8b 45 08             	mov    0x8(%ebp),%eax
  8017d4:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8017d7:	72 e3                	jb     8017bc <memfind+0x13>
  8017d9:	eb 01                	jmp    8017dc <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  8017db:	90                   	nop
	return (void *) s;
  8017dc:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8017df:	c9                   	leave  
  8017e0:	c3                   	ret    

008017e1 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  8017e1:	55                   	push   %ebp
  8017e2:	89 e5                	mov    %esp,%ebp
  8017e4:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  8017e7:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  8017ee:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8017f5:	eb 03                	jmp    8017fa <strtol+0x19>
		s++;
  8017f7:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8017fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8017fd:	8a 00                	mov    (%eax),%al
  8017ff:	3c 20                	cmp    $0x20,%al
  801801:	74 f4                	je     8017f7 <strtol+0x16>
  801803:	8b 45 08             	mov    0x8(%ebp),%eax
  801806:	8a 00                	mov    (%eax),%al
  801808:	3c 09                	cmp    $0x9,%al
  80180a:	74 eb                	je     8017f7 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  80180c:	8b 45 08             	mov    0x8(%ebp),%eax
  80180f:	8a 00                	mov    (%eax),%al
  801811:	3c 2b                	cmp    $0x2b,%al
  801813:	75 05                	jne    80181a <strtol+0x39>
		s++;
  801815:	ff 45 08             	incl   0x8(%ebp)
  801818:	eb 13                	jmp    80182d <strtol+0x4c>
	else if (*s == '-')
  80181a:	8b 45 08             	mov    0x8(%ebp),%eax
  80181d:	8a 00                	mov    (%eax),%al
  80181f:	3c 2d                	cmp    $0x2d,%al
  801821:	75 0a                	jne    80182d <strtol+0x4c>
		s++, neg = 1;
  801823:	ff 45 08             	incl   0x8(%ebp)
  801826:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  80182d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801831:	74 06                	je     801839 <strtol+0x58>
  801833:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801837:	75 20                	jne    801859 <strtol+0x78>
  801839:	8b 45 08             	mov    0x8(%ebp),%eax
  80183c:	8a 00                	mov    (%eax),%al
  80183e:	3c 30                	cmp    $0x30,%al
  801840:	75 17                	jne    801859 <strtol+0x78>
  801842:	8b 45 08             	mov    0x8(%ebp),%eax
  801845:	40                   	inc    %eax
  801846:	8a 00                	mov    (%eax),%al
  801848:	3c 78                	cmp    $0x78,%al
  80184a:	75 0d                	jne    801859 <strtol+0x78>
		s += 2, base = 16;
  80184c:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  801850:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801857:	eb 28                	jmp    801881 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801859:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80185d:	75 15                	jne    801874 <strtol+0x93>
  80185f:	8b 45 08             	mov    0x8(%ebp),%eax
  801862:	8a 00                	mov    (%eax),%al
  801864:	3c 30                	cmp    $0x30,%al
  801866:	75 0c                	jne    801874 <strtol+0x93>
		s++, base = 8;
  801868:	ff 45 08             	incl   0x8(%ebp)
  80186b:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801872:	eb 0d                	jmp    801881 <strtol+0xa0>
	else if (base == 0)
  801874:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801878:	75 07                	jne    801881 <strtol+0xa0>
		base = 10;
  80187a:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801881:	8b 45 08             	mov    0x8(%ebp),%eax
  801884:	8a 00                	mov    (%eax),%al
  801886:	3c 2f                	cmp    $0x2f,%al
  801888:	7e 19                	jle    8018a3 <strtol+0xc2>
  80188a:	8b 45 08             	mov    0x8(%ebp),%eax
  80188d:	8a 00                	mov    (%eax),%al
  80188f:	3c 39                	cmp    $0x39,%al
  801891:	7f 10                	jg     8018a3 <strtol+0xc2>
			dig = *s - '0';
  801893:	8b 45 08             	mov    0x8(%ebp),%eax
  801896:	8a 00                	mov    (%eax),%al
  801898:	0f be c0             	movsbl %al,%eax
  80189b:	83 e8 30             	sub    $0x30,%eax
  80189e:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8018a1:	eb 42                	jmp    8018e5 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  8018a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8018a6:	8a 00                	mov    (%eax),%al
  8018a8:	3c 60                	cmp    $0x60,%al
  8018aa:	7e 19                	jle    8018c5 <strtol+0xe4>
  8018ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8018af:	8a 00                	mov    (%eax),%al
  8018b1:	3c 7a                	cmp    $0x7a,%al
  8018b3:	7f 10                	jg     8018c5 <strtol+0xe4>
			dig = *s - 'a' + 10;
  8018b5:	8b 45 08             	mov    0x8(%ebp),%eax
  8018b8:	8a 00                	mov    (%eax),%al
  8018ba:	0f be c0             	movsbl %al,%eax
  8018bd:	83 e8 57             	sub    $0x57,%eax
  8018c0:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8018c3:	eb 20                	jmp    8018e5 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  8018c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8018c8:	8a 00                	mov    (%eax),%al
  8018ca:	3c 40                	cmp    $0x40,%al
  8018cc:	7e 39                	jle    801907 <strtol+0x126>
  8018ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8018d1:	8a 00                	mov    (%eax),%al
  8018d3:	3c 5a                	cmp    $0x5a,%al
  8018d5:	7f 30                	jg     801907 <strtol+0x126>
			dig = *s - 'A' + 10;
  8018d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8018da:	8a 00                	mov    (%eax),%al
  8018dc:	0f be c0             	movsbl %al,%eax
  8018df:	83 e8 37             	sub    $0x37,%eax
  8018e2:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  8018e5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8018e8:	3b 45 10             	cmp    0x10(%ebp),%eax
  8018eb:	7d 19                	jge    801906 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  8018ed:	ff 45 08             	incl   0x8(%ebp)
  8018f0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8018f3:	0f af 45 10          	imul   0x10(%ebp),%eax
  8018f7:	89 c2                	mov    %eax,%edx
  8018f9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8018fc:	01 d0                	add    %edx,%eax
  8018fe:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801901:	e9 7b ff ff ff       	jmp    801881 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801906:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801907:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80190b:	74 08                	je     801915 <strtol+0x134>
		*endptr = (char *) s;
  80190d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801910:	8b 55 08             	mov    0x8(%ebp),%edx
  801913:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801915:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801919:	74 07                	je     801922 <strtol+0x141>
  80191b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80191e:	f7 d8                	neg    %eax
  801920:	eb 03                	jmp    801925 <strtol+0x144>
  801922:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801925:	c9                   	leave  
  801926:	c3                   	ret    

00801927 <ltostr>:

void
ltostr(long value, char *str)
{
  801927:	55                   	push   %ebp
  801928:	89 e5                	mov    %esp,%ebp
  80192a:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  80192d:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801934:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  80193b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80193f:	79 13                	jns    801954 <ltostr+0x2d>
	{
		neg = 1;
  801941:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801948:	8b 45 0c             	mov    0xc(%ebp),%eax
  80194b:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  80194e:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801951:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801954:	8b 45 08             	mov    0x8(%ebp),%eax
  801957:	b9 0a 00 00 00       	mov    $0xa,%ecx
  80195c:	99                   	cltd   
  80195d:	f7 f9                	idiv   %ecx
  80195f:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801962:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801965:	8d 50 01             	lea    0x1(%eax),%edx
  801968:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80196b:	89 c2                	mov    %eax,%edx
  80196d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801970:	01 d0                	add    %edx,%eax
  801972:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801975:	83 c2 30             	add    $0x30,%edx
  801978:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  80197a:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80197d:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801982:	f7 e9                	imul   %ecx
  801984:	c1 fa 02             	sar    $0x2,%edx
  801987:	89 c8                	mov    %ecx,%eax
  801989:	c1 f8 1f             	sar    $0x1f,%eax
  80198c:	29 c2                	sub    %eax,%edx
  80198e:	89 d0                	mov    %edx,%eax
  801990:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801993:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801997:	75 bb                	jne    801954 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801999:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  8019a0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8019a3:	48                   	dec    %eax
  8019a4:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  8019a7:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8019ab:	74 3d                	je     8019ea <ltostr+0xc3>
		start = 1 ;
  8019ad:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8019b4:	eb 34                	jmp    8019ea <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8019b6:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8019b9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019bc:	01 d0                	add    %edx,%eax
  8019be:	8a 00                	mov    (%eax),%al
  8019c0:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8019c3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8019c6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019c9:	01 c2                	add    %eax,%edx
  8019cb:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8019ce:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019d1:	01 c8                	add    %ecx,%eax
  8019d3:	8a 00                	mov    (%eax),%al
  8019d5:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  8019d7:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8019da:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019dd:	01 c2                	add    %eax,%edx
  8019df:	8a 45 eb             	mov    -0x15(%ebp),%al
  8019e2:	88 02                	mov    %al,(%edx)
		start++ ;
  8019e4:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8019e7:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8019ea:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8019ed:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8019f0:	7c c4                	jl     8019b6 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  8019f2:	8b 55 f8             	mov    -0x8(%ebp),%edx
  8019f5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019f8:	01 d0                	add    %edx,%eax
  8019fa:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  8019fd:	90                   	nop
  8019fe:	c9                   	leave  
  8019ff:	c3                   	ret    

00801a00 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801a00:	55                   	push   %ebp
  801a01:	89 e5                	mov    %esp,%ebp
  801a03:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801a06:	ff 75 08             	pushl  0x8(%ebp)
  801a09:	e8 c4 f9 ff ff       	call   8013d2 <strlen>
  801a0e:	83 c4 04             	add    $0x4,%esp
  801a11:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801a14:	ff 75 0c             	pushl  0xc(%ebp)
  801a17:	e8 b6 f9 ff ff       	call   8013d2 <strlen>
  801a1c:	83 c4 04             	add    $0x4,%esp
  801a1f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801a22:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801a29:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801a30:	eb 17                	jmp    801a49 <strcconcat+0x49>
		final[s] = str1[s] ;
  801a32:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801a35:	8b 45 10             	mov    0x10(%ebp),%eax
  801a38:	01 c2                	add    %eax,%edx
  801a3a:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801a3d:	8b 45 08             	mov    0x8(%ebp),%eax
  801a40:	01 c8                	add    %ecx,%eax
  801a42:	8a 00                	mov    (%eax),%al
  801a44:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801a46:	ff 45 fc             	incl   -0x4(%ebp)
  801a49:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801a4c:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801a4f:	7c e1                	jl     801a32 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801a51:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801a58:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801a5f:	eb 1f                	jmp    801a80 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801a61:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801a64:	8d 50 01             	lea    0x1(%eax),%edx
  801a67:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801a6a:	89 c2                	mov    %eax,%edx
  801a6c:	8b 45 10             	mov    0x10(%ebp),%eax
  801a6f:	01 c2                	add    %eax,%edx
  801a71:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801a74:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a77:	01 c8                	add    %ecx,%eax
  801a79:	8a 00                	mov    (%eax),%al
  801a7b:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801a7d:	ff 45 f8             	incl   -0x8(%ebp)
  801a80:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801a83:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801a86:	7c d9                	jl     801a61 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801a88:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801a8b:	8b 45 10             	mov    0x10(%ebp),%eax
  801a8e:	01 d0                	add    %edx,%eax
  801a90:	c6 00 00             	movb   $0x0,(%eax)
}
  801a93:	90                   	nop
  801a94:	c9                   	leave  
  801a95:	c3                   	ret    

00801a96 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801a96:	55                   	push   %ebp
  801a97:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801a99:	8b 45 14             	mov    0x14(%ebp),%eax
  801a9c:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801aa2:	8b 45 14             	mov    0x14(%ebp),%eax
  801aa5:	8b 00                	mov    (%eax),%eax
  801aa7:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801aae:	8b 45 10             	mov    0x10(%ebp),%eax
  801ab1:	01 d0                	add    %edx,%eax
  801ab3:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801ab9:	eb 0c                	jmp    801ac7 <strsplit+0x31>
			*string++ = 0;
  801abb:	8b 45 08             	mov    0x8(%ebp),%eax
  801abe:	8d 50 01             	lea    0x1(%eax),%edx
  801ac1:	89 55 08             	mov    %edx,0x8(%ebp)
  801ac4:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801ac7:	8b 45 08             	mov    0x8(%ebp),%eax
  801aca:	8a 00                	mov    (%eax),%al
  801acc:	84 c0                	test   %al,%al
  801ace:	74 18                	je     801ae8 <strsplit+0x52>
  801ad0:	8b 45 08             	mov    0x8(%ebp),%eax
  801ad3:	8a 00                	mov    (%eax),%al
  801ad5:	0f be c0             	movsbl %al,%eax
  801ad8:	50                   	push   %eax
  801ad9:	ff 75 0c             	pushl  0xc(%ebp)
  801adc:	e8 83 fa ff ff       	call   801564 <strchr>
  801ae1:	83 c4 08             	add    $0x8,%esp
  801ae4:	85 c0                	test   %eax,%eax
  801ae6:	75 d3                	jne    801abb <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801ae8:	8b 45 08             	mov    0x8(%ebp),%eax
  801aeb:	8a 00                	mov    (%eax),%al
  801aed:	84 c0                	test   %al,%al
  801aef:	74 5a                	je     801b4b <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801af1:	8b 45 14             	mov    0x14(%ebp),%eax
  801af4:	8b 00                	mov    (%eax),%eax
  801af6:	83 f8 0f             	cmp    $0xf,%eax
  801af9:	75 07                	jne    801b02 <strsplit+0x6c>
		{
			return 0;
  801afb:	b8 00 00 00 00       	mov    $0x0,%eax
  801b00:	eb 66                	jmp    801b68 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801b02:	8b 45 14             	mov    0x14(%ebp),%eax
  801b05:	8b 00                	mov    (%eax),%eax
  801b07:	8d 48 01             	lea    0x1(%eax),%ecx
  801b0a:	8b 55 14             	mov    0x14(%ebp),%edx
  801b0d:	89 0a                	mov    %ecx,(%edx)
  801b0f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801b16:	8b 45 10             	mov    0x10(%ebp),%eax
  801b19:	01 c2                	add    %eax,%edx
  801b1b:	8b 45 08             	mov    0x8(%ebp),%eax
  801b1e:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801b20:	eb 03                	jmp    801b25 <strsplit+0x8f>
			string++;
  801b22:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801b25:	8b 45 08             	mov    0x8(%ebp),%eax
  801b28:	8a 00                	mov    (%eax),%al
  801b2a:	84 c0                	test   %al,%al
  801b2c:	74 8b                	je     801ab9 <strsplit+0x23>
  801b2e:	8b 45 08             	mov    0x8(%ebp),%eax
  801b31:	8a 00                	mov    (%eax),%al
  801b33:	0f be c0             	movsbl %al,%eax
  801b36:	50                   	push   %eax
  801b37:	ff 75 0c             	pushl  0xc(%ebp)
  801b3a:	e8 25 fa ff ff       	call   801564 <strchr>
  801b3f:	83 c4 08             	add    $0x8,%esp
  801b42:	85 c0                	test   %eax,%eax
  801b44:	74 dc                	je     801b22 <strsplit+0x8c>
			string++;
	}
  801b46:	e9 6e ff ff ff       	jmp    801ab9 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801b4b:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801b4c:	8b 45 14             	mov    0x14(%ebp),%eax
  801b4f:	8b 00                	mov    (%eax),%eax
  801b51:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801b58:	8b 45 10             	mov    0x10(%ebp),%eax
  801b5b:	01 d0                	add    %edx,%eax
  801b5d:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801b63:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801b68:	c9                   	leave  
  801b69:	c3                   	ret    

00801b6a <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801b6a:	55                   	push   %ebp
  801b6b:	89 e5                	mov    %esp,%ebp
  801b6d:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801b70:	8b 45 08             	mov    0x8(%ebp),%eax
  801b73:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801b76:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801b7d:	eb 4a                	jmp    801bc9 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801b7f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b82:	8b 45 08             	mov    0x8(%ebp),%eax
  801b85:	01 c2                	add    %eax,%edx
  801b87:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801b8a:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b8d:	01 c8                	add    %ecx,%eax
  801b8f:	8a 00                	mov    (%eax),%al
  801b91:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801b93:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b96:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b99:	01 d0                	add    %edx,%eax
  801b9b:	8a 00                	mov    (%eax),%al
  801b9d:	3c 40                	cmp    $0x40,%al
  801b9f:	7e 25                	jle    801bc6 <str2lower+0x5c>
  801ba1:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801ba4:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ba7:	01 d0                	add    %edx,%eax
  801ba9:	8a 00                	mov    (%eax),%al
  801bab:	3c 5a                	cmp    $0x5a,%al
  801bad:	7f 17                	jg     801bc6 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801baf:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801bb2:	8b 45 08             	mov    0x8(%ebp),%eax
  801bb5:	01 d0                	add    %edx,%eax
  801bb7:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801bba:	8b 55 08             	mov    0x8(%ebp),%edx
  801bbd:	01 ca                	add    %ecx,%edx
  801bbf:	8a 12                	mov    (%edx),%dl
  801bc1:	83 c2 20             	add    $0x20,%edx
  801bc4:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801bc6:	ff 45 fc             	incl   -0x4(%ebp)
  801bc9:	ff 75 0c             	pushl  0xc(%ebp)
  801bcc:	e8 01 f8 ff ff       	call   8013d2 <strlen>
  801bd1:	83 c4 04             	add    $0x4,%esp
  801bd4:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801bd7:	7f a6                	jg     801b7f <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801bd9:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801bdc:	c9                   	leave  
  801bdd:	c3                   	ret    

00801bde <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  801bde:	55                   	push   %ebp
  801bdf:	89 e5                	mov    %esp,%ebp
  801be1:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  801be4:	a1 10 50 80 00       	mov    0x805010,%eax
  801be9:	85 c0                	test   %eax,%eax
  801beb:	74 2d                	je     801c1a <uheap_init+0x3c>
	{
		buddy_init();
  801bed:	e8 d8 0d 00 00       	call   8029ca <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801bf2:	e8 82 0c 00 00       	call   802879 <sys_get_uheap_strategy>
  801bf7:	a3 48 50 80 00       	mov    %eax,0x805048
		uheapPageAllocStart = USER_HEAP_START;
  801bfc:	c7 05 20 51 80 00 00 	movl   $0x80000000,0x805120
  801c03:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801c06:	c7 05 4c 50 80 00 00 	movl   $0x80000000,0x80504c
  801c0d:	00 00 80 
		__firstTimeFlag = 0;
  801c10:	c7 05 10 50 80 00 00 	movl   $0x0,0x805010
  801c17:	00 00 00 
	}
}
  801c1a:	90                   	nop
  801c1b:	c9                   	leave  
  801c1c:	c3                   	ret    

00801c1d <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  801c1d:	55                   	push   %ebp
  801c1e:	89 e5                	mov    %esp,%ebp
  801c20:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  801c23:	8b 45 08             	mov    0x8(%ebp),%eax
  801c26:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  801c29:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801c2c:	05 00 00 00 80       	add    $0x80000000,%eax
  801c31:	c1 e8 0c             	shr    $0xc,%eax
  801c34:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  801c37:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801c3a:	c9                   	leave  
  801c3b:	c3                   	ret    

00801c3c <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  801c3c:	55                   	push   %ebp
  801c3d:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  801c3f:	8b 45 08             	mov    0x8(%ebp),%eax
  801c42:	05 00 00 08 00       	add    $0x80000,%eax
  801c47:	c1 e0 0c             	shl    $0xc,%eax
}
  801c4a:	5d                   	pop    %ebp
  801c4b:	c3                   	ret    

00801c4c <uremgap>:

void uremgap(uint32 curgap)
{
  801c4c:	55                   	push   %ebp
  801c4d:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  801c4f:	8b 45 08             	mov    0x8(%ebp),%eax
  801c52:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801c59:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801c5e:	74 1d                	je     801c7d <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  801c60:	8b 45 08             	mov    0x8(%ebp),%eax
  801c63:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801c6a:	8b 55 08             	mov    0x8(%ebp),%edx
  801c6d:	8b 14 95 a0 51 98 00 	mov    0x9851a0(,%edx,4),%edx
  801c74:	89 14 85 a0 51 98 00 	mov    %edx,0x9851a0(,%eax,4)
  801c7b:	eb 0f                	jmp    801c8c <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  801c7d:	8b 45 08             	mov    0x8(%ebp),%eax
  801c80:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  801c87:	a3 0c 50 80 00       	mov    %eax,0x80500c

    if (uprev[curgap] != UMAXXING)
  801c8c:	8b 45 08             	mov    0x8(%ebp),%eax
  801c8f:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  801c96:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801c9b:	74 1d                	je     801cba <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  801c9d:	8b 45 08             	mov    0x8(%ebp),%eax
  801ca0:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  801ca7:	8b 55 08             	mov    0x8(%ebp),%edx
  801caa:	8b 14 95 80 51 90 00 	mov    0x905180(,%edx,4),%edx
  801cb1:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)
  801cb8:	eb 0f                	jmp    801cc9 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  801cba:	8b 45 08             	mov    0x8(%ebp),%eax
  801cbd:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801cc4:	a3 08 50 80 00       	mov    %eax,0x805008

    unext[curgap] = UMAXXING;
  801cc9:	8b 45 08             	mov    0x8(%ebp),%eax
  801ccc:	c7 04 85 80 51 90 00 	movl   $0xa0000000,0x905180(,%eax,4)
  801cd3:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  801cd7:	8b 45 08             	mov    0x8(%ebp),%eax
  801cda:	c7 04 85 a0 51 98 00 	movl   $0xa0000000,0x9851a0(,%eax,4)
  801ce1:	00 00 00 a0 
}
  801ce5:	90                   	nop
  801ce6:	5d                   	pop    %ebp
  801ce7:	c3                   	ret    

00801ce8 <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  801ce8:	55                   	push   %ebp
  801ce9:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  801ceb:	8b 45 0c             	mov    0xc(%ebp),%eax
  801cee:	8b 55 08             	mov    0x8(%ebp),%edx
  801cf1:	89 14 85 a0 51 98 00 	mov    %edx,0x9851a0(,%eax,4)

    if (idxafter == UMAXXING)
  801cf8:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  801cff:	75 1a                	jne    801d1b <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  801d01:	8b 15 08 50 80 00    	mov    0x805008,%edx
  801d07:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d0a:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)
        UFirstGap = curgap;
  801d11:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d14:	a3 08 50 80 00       	mov    %eax,0x805008
  801d19:	eb 21                	jmp    801d3c <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  801d1b:	8b 45 08             	mov    0x8(%ebp),%eax
  801d1e:	8b 14 85 80 51 90 00 	mov    0x905180(,%eax,4),%edx
  801d25:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d28:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)
        unext[idxafter] = curgap;
  801d2f:	8b 45 08             	mov    0x8(%ebp),%eax
  801d32:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d35:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  801d3c:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d3f:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801d46:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801d4b:	74 16                	je     801d63 <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  801d4d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d50:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801d57:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d5a:	89 14 85 a0 51 98 00 	mov    %edx,0x9851a0(,%eax,4)
    else
        ULastGap = curgap;
}
  801d61:	eb 08                	jmp    801d6b <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  801d63:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d66:	a3 0c 50 80 00       	mov    %eax,0x80500c
}
  801d6b:	90                   	nop
  801d6c:	5d                   	pop    %ebp
  801d6d:	c3                   	ret    

00801d6e <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  801d6e:	55                   	push   %ebp
  801d6f:	89 e5                	mov    %esp,%ebp
  801d71:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  801d74:	83 ec 0c             	sub    $0xc,%esp
  801d77:	68 00 10 00 00       	push   $0x1000
  801d7c:	e8 6a 00 00 00       	call   801deb <malloc>
  801d81:	83 c4 10             	add    $0x10,%esp
  801d84:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  801d87:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801d8b:	75 07                	jne    801d94 <create_buddy_space+0x26>
  801d8d:	b8 00 00 00 00       	mov    $0x0,%eax
  801d92:	eb 22                	jmp    801db6 <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  801d94:	83 ec 0c             	sub    $0xc,%esp
  801d97:	ff 75 f4             	pushl  -0xc(%ebp)
  801d9a:	e8 7e fe ff ff       	call   801c1d <ugetindex>
  801d9f:	83 c4 10             	add    $0x10,%esp
  801da2:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  801da5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801da8:	c7 04 85 c0 51 a0 00 	movl   $0x1,0xa051c0(,%eax,4)
  801daf:	01 00 00 00 
	return va;
  801db3:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801db6:	c9                   	leave  
  801db7:	c3                   	ret    

00801db8 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  801db8:	55                   	push   %ebp
  801db9:	89 e5                	mov    %esp,%ebp
  801dbb:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  801dbe:	ff 75 08             	pushl  0x8(%ebp)
  801dc1:	e8 57 fe ff ff       	call   801c1d <ugetindex>
  801dc6:	83 c4 04             	add    $0x4,%esp
  801dc9:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  801dcc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801dcf:	c7 04 85 c0 51 a0 00 	movl   $0x0,0xa051c0(,%eax,4)
  801dd6:	00 00 00 00 
	free(va);
  801dda:	83 ec 0c             	sub    $0xc,%esp
  801ddd:	ff 75 08             	pushl  0x8(%ebp)
  801de0:	e8 50 02 00 00       	call   802035 <free>
  801de5:	83 c4 10             	add    $0x10,%esp
}
  801de8:	90                   	nop
  801de9:	c9                   	leave  
  801dea:	c3                   	ret    

00801deb <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  801deb:	55                   	push   %ebp
  801dec:	89 e5                	mov    %esp,%ebp
  801dee:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801df1:	e8 e8 fd ff ff       	call   801bde <uheap_init>
	if (size == 0) return NULL ;
  801df6:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801dfa:	75 0a                	jne    801e06 <malloc+0x1b>
  801dfc:	b8 00 00 00 00       	mov    $0x0,%eax
  801e01:	e9 2d 02 00 00       	jmp    802033 <malloc+0x248>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  801e06:	8b 45 08             	mov    0x8(%ebp),%eax
  801e09:	83 c0 0a             	add    $0xa,%eax
  801e0c:	3d 00 08 00 00       	cmp    $0x800,%eax
  801e11:	77 13                	ja     801e26 <malloc+0x3b>
  801e13:	83 ec 0c             	sub    $0xc,%esp
  801e16:	ff 75 08             	pushl  0x8(%ebp)
  801e19:	e8 66 0c 00 00       	call   802a84 <alloc_block>
  801e1e:	83 c4 10             	add    $0x10,%esp
  801e21:	e9 0d 02 00 00       	jmp    802033 <malloc+0x248>
	size = ROUNDUP(size, PAGE_SIZE);
  801e26:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  801e2d:	8b 55 08             	mov    0x8(%ebp),%edx
  801e30:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801e33:	01 d0                	add    %edx,%eax
  801e35:	48                   	dec    %eax
  801e36:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801e39:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801e3c:	ba 00 00 00 00       	mov    $0x0,%edx
  801e41:	f7 75 ec             	divl   -0x14(%ebp)
  801e44:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801e47:	29 d0                	sub    %edx,%eax
  801e49:	89 45 08             	mov    %eax,0x8(%ebp)
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  801e4c:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  801e53:	76 0a                	jbe    801e5f <malloc+0x74>
  801e55:	b8 00 00 00 00       	mov    $0x0,%eax
  801e5a:	e9 d4 01 00 00       	jmp    802033 <malloc+0x248>
	uint32 cur, mx = UMAXXING;
  801e5f:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801e66:	a1 08 50 80 00       	mov    0x805008,%eax
  801e6b:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801e6e:	eb 4b                	jmp    801ebb <malloc+0xd0>
	{
		if(usz[cur] == size){
  801e70:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e73:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801e7a:	3b 45 08             	cmp    0x8(%ebp),%eax
  801e7d:	75 08                	jne    801e87 <malloc+0x9c>
			mx = cur;
  801e7f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e82:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  801e85:	eb 3d                	jmp    801ec4 <malloc+0xd9>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  801e87:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801e8e:	74 18                	je     801ea8 <malloc+0xbd>
  801e90:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e93:	8b 14 85 60 51 88 00 	mov    0x885160(,%eax,4),%edx
  801e9a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e9d:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801ea4:	39 c2                	cmp    %eax,%edx
  801ea6:	73 06                	jae    801eae <malloc+0xc3>
  801ea8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801eab:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	size = ROUNDUP(size, PAGE_SIZE);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801eae:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801eb1:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801eb8:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801ebb:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801ec2:	75 ac                	jne    801e70 <malloc+0x85>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  801ec4:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801ecb:	0f 84 a3 00 00 00    	je     801f74 <malloc+0x189>
  801ed1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ed4:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801edb:	3b 45 08             	cmp    0x8(%ebp),%eax
  801ede:	0f 86 90 00 00 00    	jbe    801f74 <malloc+0x189>
		uint32 ret = ugetaddr(mx);
  801ee4:	83 ec 0c             	sub    $0xc,%esp
  801ee7:	ff 75 f0             	pushl  -0x10(%ebp)
  801eea:	e8 4d fd ff ff       	call   801c3c <ugetaddr>
  801eef:	83 c4 10             	add    $0x10,%esp
  801ef2:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  801ef5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ef8:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801eff:	2b 45 08             	sub    0x8(%ebp),%eax
  801f02:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  801f05:	8b 45 08             	mov    0x8(%ebp),%eax
  801f08:	c1 e8 0c             	shr    $0xc,%eax
  801f0b:	89 c2                	mov    %eax,%edx
  801f0d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f10:	01 d0                	add    %edx,%eax
  801f12:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  801f15:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f18:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  801f1f:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  801f22:	83 ec 0c             	sub    $0xc,%esp
  801f25:	ff 75 f0             	pushl  -0x10(%ebp)
  801f28:	e8 1f fd ff ff       	call   801c4c <uremgap>
  801f2d:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801f30:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f33:	8b 55 08             	mov    0x8(%ebp),%edx
  801f36:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
		usz[newadd] = newsz;
  801f3d:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801f40:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801f43:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
		uaddgap(prv, newadd);
  801f4a:	83 ec 08             	sub    $0x8,%esp
  801f4d:	ff 75 dc             	pushl  -0x24(%ebp)
  801f50:	ff 75 d8             	pushl  -0x28(%ebp)
  801f53:	e8 90 fd ff ff       	call   801ce8 <uaddgap>
  801f58:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  801f5b:	83 ec 08             	sub    $0x8,%esp
  801f5e:	ff 75 08             	pushl  0x8(%ebp)
  801f61:	ff 75 e4             	pushl  -0x1c(%ebp)
  801f64:	e8 45 0a 00 00       	call   8029ae <sys_allocate_user_mem>
  801f69:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801f6c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801f6f:	e9 bf 00 00 00       	jmp    802033 <malloc+0x248>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  801f74:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801f7b:	74 51                	je     801fce <malloc+0x1e3>
  801f7d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f80:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801f87:	3b 45 08             	cmp    0x8(%ebp),%eax
  801f8a:	75 42                	jne    801fce <malloc+0x1e3>
		uint32 ret = ugetaddr(mx);
  801f8c:	83 ec 0c             	sub    $0xc,%esp
  801f8f:	ff 75 f0             	pushl  -0x10(%ebp)
  801f92:	e8 a5 fc ff ff       	call   801c3c <ugetaddr>
  801f97:	83 c4 10             	add    $0x10,%esp
  801f9a:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  801f9d:	83 ec 0c             	sub    $0xc,%esp
  801fa0:	ff 75 f0             	pushl  -0x10(%ebp)
  801fa3:	e8 a4 fc ff ff       	call   801c4c <uremgap>
  801fa8:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801fab:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801fae:	8b 55 08             	mov    0x8(%ebp),%edx
  801fb1:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
		sys_allocate_user_mem(ret, size);
  801fb8:	83 ec 08             	sub    $0x8,%esp
  801fbb:	ff 75 08             	pushl  0x8(%ebp)
  801fbe:	ff 75 d4             	pushl  -0x2c(%ebp)
  801fc1:	e8 e8 09 00 00       	call   8029ae <sys_allocate_user_mem>
  801fc6:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801fc9:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801fcc:	eb 65                	jmp    802033 <malloc+0x248>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  801fce:	a1 4c 50 80 00       	mov    0x80504c,%eax
  801fd3:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801fd8:	29 c2                	sub    %eax,%edx
  801fda:	89 d0                	mov    %edx,%eax
  801fdc:	3b 45 08             	cmp    0x8(%ebp),%eax
  801fdf:	73 07                	jae    801fe8 <malloc+0x1fd>
  801fe1:	b8 00 00 00 00       	mov    $0x0,%eax
  801fe6:	eb 4b                	jmp    802033 <malloc+0x248>
		uint32 ret = uheapPageAllocBreak;
  801fe8:	a1 4c 50 80 00       	mov    0x80504c,%eax
  801fed:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  801ff0:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801ff3:	83 ec 0c             	sub    $0xc,%esp
  801ff6:	50                   	push   %eax
  801ff7:	e8 21 fc ff ff       	call   801c1d <ugetindex>
  801ffc:	83 c4 10             	add    $0x10,%esp
  801fff:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  802002:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802005:	8b 55 08             	mov    0x8(%ebp),%edx
  802008:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
		uheapPageAllocBreak += size;
  80200f:	8b 15 4c 50 80 00    	mov    0x80504c,%edx
  802015:	8b 45 08             	mov    0x8(%ebp),%eax
  802018:	01 d0                	add    %edx,%eax
  80201a:	a3 4c 50 80 00       	mov    %eax,0x80504c
		sys_allocate_user_mem(ret, size);
  80201f:	83 ec 08             	sub    $0x8,%esp
  802022:	ff 75 08             	pushl  0x8(%ebp)
  802025:	ff 75 d0             	pushl  -0x30(%ebp)
  802028:	e8 81 09 00 00       	call   8029ae <sys_allocate_user_mem>
  80202d:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  802030:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  802033:	c9                   	leave  
  802034:	c3                   	ret    

00802035 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  802035:	55                   	push   %ebp
  802036:	89 e5                	mov    %esp,%ebp
  802038:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  80203b:	8b 45 08             	mov    0x8(%ebp),%eax
  80203e:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  802041:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802044:	85 c0                	test   %eax,%eax
  802046:	0f 89 fd 01 00 00    	jns    802249 <free+0x214>
  80204c:	a1 4c 50 80 00       	mov    0x80504c,%eax
  802051:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  802054:	0f 83 ef 01 00 00    	jae    802249 <free+0x214>
  80205a:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80205e:	0f 84 e5 01 00 00    	je     802249 <free+0x214>
	uint32 index = ugetindex((void*)va);
  802064:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802067:	50                   	push   %eax
  802068:	e8 b0 fb ff ff       	call   801c1d <ugetindex>
  80206d:	83 c4 04             	add    $0x4,%esp
  802070:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  802073:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802076:	8b 04 85 c0 51 a0 00 	mov    0xa051c0(,%eax,4),%eax
  80207d:	85 c0                	test   %eax,%eax
  80207f:	74 13                	je     802094 <free+0x5f>
		free_block(virtual_address);
  802081:	83 ec 0c             	sub    $0xc,%esp
  802084:	ff 75 08             	pushl  0x8(%ebp)
  802087:	e8 ae 0e 00 00       	call   802f3a <free_block>
  80208c:	83 c4 10             	add    $0x10,%esp
		return;
  80208f:	e9 b9 01 00 00       	jmp    80224d <free+0x218>
	}
	uint32 size = usz[index];
  802094:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802097:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  80209e:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  8020a1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8020a4:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  8020a7:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  8020ae:	a1 08 50 80 00       	mov    0x805008,%eax
  8020b3:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8020b6:	eb 1b                	jmp    8020d3 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  8020b8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020bb:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8020be:	73 1e                	jae    8020de <free+0xa9>
  8020c0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020c3:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  8020c6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020c9:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  8020d0:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8020d3:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  8020da:	75 dc                	jne    8020b8 <free+0x83>
  8020dc:	eb 01                	jmp    8020df <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  8020de:	90                   	nop
	}
	uaddgap(insertidx, cur);
  8020df:	83 ec 08             	sub    $0x8,%esp
  8020e2:	ff 75 e0             	pushl  -0x20(%ebp)
  8020e5:	ff 75 f0             	pushl  -0x10(%ebp)
  8020e8:	e8 fb fb ff ff       	call   801ce8 <uaddgap>
  8020ed:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  8020f0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020f3:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  8020fa:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  8020fd:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802100:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  802107:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  80210a:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  802111:	74 55                	je     802168 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  802113:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802116:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  80211d:	c1 e8 0c             	shr    $0xc,%eax
  802120:	89 c2                	mov    %eax,%edx
  802122:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802125:	01 d0                	add    %edx,%eax
  802127:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  80212a:	75 3c                	jne    802168 <free+0x133>
			usz[cur] += usz[nxt];
  80212c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80212f:	8b 14 85 60 51 88 00 	mov    0x885160(,%eax,4),%edx
  802136:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802139:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  802140:	01 c2                	add    %eax,%edx
  802142:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802145:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
			usz[nxt] = 0;
  80214c:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80214f:	c7 04 85 60 51 88 00 	movl   $0x0,0x885160(,%eax,4)
  802156:	00 00 00 00 
			uremgap(nxt);
  80215a:	83 ec 0c             	sub    $0xc,%esp
  80215d:	ff 75 dc             	pushl  -0x24(%ebp)
  802160:	e8 e7 fa ff ff       	call   801c4c <uremgap>
  802165:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  802168:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  80216f:	74 5b                	je     8021cc <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  802171:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802174:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  80217b:	c1 e8 0c             	shr    $0xc,%eax
  80217e:	89 c2                	mov    %eax,%edx
  802180:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802183:	01 d0                	add    %edx,%eax
  802185:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802188:	75 42                	jne    8021cc <free+0x197>
			usz[prv] += usz[cur];
  80218a:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80218d:	8b 14 85 60 51 88 00 	mov    0x885160(,%eax,4),%edx
  802194:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802197:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  80219e:	01 c2                	add    %eax,%edx
  8021a0:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8021a3:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
			usz[cur] = 0;
  8021aa:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8021ad:	c7 04 85 60 51 88 00 	movl   $0x0,0x885160(,%eax,4)
  8021b4:	00 00 00 00 
			uremgap(cur);
  8021b8:	83 ec 0c             	sub    $0xc,%esp
  8021bb:	ff 75 e0             	pushl  -0x20(%ebp)
  8021be:	e8 89 fa ff ff       	call   801c4c <uremgap>
  8021c3:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  8021c6:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8021c9:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  8021cc:	83 ec 08             	sub    $0x8,%esp
  8021cf:	ff 75 e4             	pushl  -0x1c(%ebp)
  8021d2:	ff 75 ec             	pushl  -0x14(%ebp)
  8021d5:	e8 b8 07 00 00       	call   802992 <sys_free_user_mem>
  8021da:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  8021dd:	eb 5c                	jmp    80223b <free+0x206>
		uint32 tmp = ULastGap;
  8021df:	a1 0c 50 80 00       	mov    0x80500c,%eax
  8021e4:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  8021e7:	83 ec 0c             	sub    $0xc,%esp
  8021ea:	ff 75 d4             	pushl  -0x2c(%ebp)
  8021ed:	e8 4a fa ff ff       	call   801c3c <ugetaddr>
  8021f2:	83 c4 10             	add    $0x10,%esp
  8021f5:	89 c2                	mov    %eax,%edx
  8021f7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8021fa:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  802201:	01 c2                	add    %eax,%edx
  802203:	a1 4c 50 80 00       	mov    0x80504c,%eax
  802208:	39 c2                	cmp    %eax,%edx
  80220a:	75 40                	jne    80224c <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  80220c:	83 ec 0c             	sub    $0xc,%esp
  80220f:	ff 75 d4             	pushl  -0x2c(%ebp)
  802212:	e8 25 fa ff ff       	call   801c3c <ugetaddr>
  802217:	83 c4 10             	add    $0x10,%esp
  80221a:	a3 4c 50 80 00       	mov    %eax,0x80504c
		uremgap(tmp);
  80221f:	83 ec 0c             	sub    $0xc,%esp
  802222:	ff 75 d4             	pushl  -0x2c(%ebp)
  802225:	e8 22 fa ff ff       	call   801c4c <uremgap>
  80222a:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  80222d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802230:	c7 04 85 60 51 88 00 	movl   $0x0,0x885160(,%eax,4)
  802237:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  80223b:	a1 0c 50 80 00       	mov    0x80500c,%eax
  802240:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  802245:	75 98                	jne    8021df <free+0x1aa>
  802247:	eb 04                	jmp    80224d <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  802249:	90                   	nop
  80224a:	eb 01                	jmp    80224d <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  80224c:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  80224d:	c9                   	leave  
  80224e:	c3                   	ret    

0080224f <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  80224f:	55                   	push   %ebp
  802250:	89 e5                	mov    %esp,%ebp
  802252:	83 ec 38             	sub    $0x38,%esp
  802255:	8b 45 10             	mov    0x10(%ebp),%eax
  802258:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  80225b:	e8 7e f9 ff ff       	call   801bde <uheap_init>
	if (size == 0) return NULL ;
  802260:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802264:	75 0a                	jne    802270 <smalloc+0x21>
  802266:	b8 00 00 00 00       	mov    $0x0,%eax
  80226b:	e9 93 00 00 00       	jmp    802303 <smalloc+0xb4>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  802270:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  802277:	8b 55 0c             	mov    0xc(%ebp),%edx
  80227a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80227d:	01 d0                	add    %edx,%eax
  80227f:	48                   	dec    %eax
  802280:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802283:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802286:	ba 00 00 00 00       	mov    $0x0,%edx
  80228b:	f7 75 f4             	divl   -0xc(%ebp)
  80228e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802291:	29 d0                	sub    %edx,%eax
  802293:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  802296:	83 ec 0c             	sub    $0xc,%esp
  802299:	ff 75 ec             	pushl  -0x14(%ebp)
  80229c:	e8 4a fb ff ff       	call   801deb <malloc>
  8022a1:	83 c4 10             	add    $0x10,%esp
  8022a4:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  8022a7:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8022ab:	75 07                	jne    8022b4 <smalloc+0x65>
  8022ad:	b8 00 00 00 00       	mov    $0x0,%eax
  8022b2:	eb 4f                	jmp    802303 <smalloc+0xb4>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  8022b4:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  8022b8:	ff 75 e8             	pushl  -0x18(%ebp)
  8022bb:	50                   	push   %eax
  8022bc:	ff 75 0c             	pushl  0xc(%ebp)
  8022bf:	ff 75 08             	pushl  0x8(%ebp)
  8022c2:	e8 87 03 00 00       	call   80264e <sys_create_shared_object>
  8022c7:	83 c4 10             	add    $0x10,%esp
  8022ca:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret<=0){
  8022cd:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8022d1:	7f 15                	jg     8022e8 <smalloc+0x99>
		free(va);
  8022d3:	83 ec 0c             	sub    $0xc,%esp
  8022d6:	ff 75 e8             	pushl  -0x18(%ebp)
  8022d9:	e8 57 fd ff ff       	call   802035 <free>
  8022de:	83 c4 10             	add    $0x10,%esp
		return NULL;
  8022e1:	b8 00 00 00 00       	mov    $0x0,%eax
  8022e6:	eb 1b                	jmp    802303 <smalloc+0xb4>
	}
	Shared_ID[ugetindex(va)]=ret;
  8022e8:	83 ec 0c             	sub    $0xc,%esp
  8022eb:	ff 75 e8             	pushl  -0x18(%ebp)
  8022ee:	e8 2a f9 ff ff       	call   801c1d <ugetindex>
  8022f3:	83 c4 10             	add    $0x10,%esp
  8022f6:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8022f9:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
	return va;
  802300:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  802303:	c9                   	leave  
  802304:	c3                   	ret    

00802305 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  802305:	55                   	push   %ebp
  802306:	89 e5                	mov    %esp,%ebp
  802308:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  80230b:	e8 ce f8 ff ff       	call   801bde <uheap_init>
	//==============================================================
	int size = 0;
  802310:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int id = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  802317:	8b 45 08             	mov    0x8(%ebp),%eax
  80231a:	83 ec 04             	sub    $0x4,%esp
  80231d:	8d 55 e0             	lea    -0x20(%ebp),%edx
  802320:	52                   	push   %edx
  802321:	ff 75 0c             	pushl  0xc(%ebp)
  802324:	50                   	push   %eax
  802325:	e8 4e 03 00 00       	call   802678 <sys_get_share_info>
  80232a:	83 c4 10             	add    $0x10,%esp
  80232d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(id<=0) return NULL;
  802330:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802334:	7f 0a                	jg     802340 <sget+0x3b>
  802336:	b8 00 00 00 00       	mov    $0x0,%eax
  80233b:	e9 91 00 00 00       	jmp    8023d1 <sget+0xcc>
	size = ROUNDUP(size, PAGE_SIZE);
  802340:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  802347:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80234a:	89 c2                	mov    %eax,%edx
  80234c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80234f:	01 d0                	add    %edx,%eax
  802351:	48                   	dec    %eax
  802352:	89 45 ec             	mov    %eax,-0x14(%ebp)
  802355:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802358:	ba 00 00 00 00       	mov    $0x0,%edx
  80235d:	f7 75 f0             	divl   -0x10(%ebp)
  802360:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802363:	29 d0                	sub    %edx,%eax
  802365:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  802368:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80236b:	83 ec 0c             	sub    $0xc,%esp
  80236e:	50                   	push   %eax
  80236f:	e8 77 fa ff ff       	call   801deb <malloc>
  802374:	83 c4 10             	add    $0x10,%esp
  802377:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  80237a:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80237e:	75 07                	jne    802387 <sget+0x82>
  802380:	b8 00 00 00 00       	mov    $0x0,%eax
  802385:	eb 4a                	jmp    8023d1 <sget+0xcc>
	int ret = sys_get_shared_object(id, va);
  802387:	83 ec 08             	sub    $0x8,%esp
  80238a:	ff 75 e8             	pushl  -0x18(%ebp)
  80238d:	ff 75 f4             	pushl  -0xc(%ebp)
  802390:	e8 01 03 00 00       	call   802696 <sys_get_shared_object>
  802395:	83 c4 10             	add    $0x10,%esp
  802398:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret){
  80239b:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80239f:	74 15                	je     8023b6 <sget+0xb1>
		free(va);
  8023a1:	83 ec 0c             	sub    $0xc,%esp
  8023a4:	ff 75 e8             	pushl  -0x18(%ebp)
  8023a7:	e8 89 fc ff ff       	call   802035 <free>
  8023ac:	83 c4 10             	add    $0x10,%esp
		return NULL;
  8023af:	b8 00 00 00 00       	mov    $0x0,%eax
  8023b4:	eb 1b                	jmp    8023d1 <sget+0xcc>
	}
	Shared_ID[ugetindex(va)]=id;
  8023b6:	83 ec 0c             	sub    $0xc,%esp
  8023b9:	ff 75 e8             	pushl  -0x18(%ebp)
  8023bc:	e8 5c f8 ff ff       	call   801c1d <ugetindex>
  8023c1:	83 c4 10             	add    $0x10,%esp
  8023c4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8023c7:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
	return va;
  8023ce:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  8023d1:	c9                   	leave  
  8023d2:	c3                   	ret    

008023d3 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  8023d3:	55                   	push   %ebp
  8023d4:	89 e5                	mov    %esp,%ebp
  8023d6:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
  8023d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8023dc:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  8023df:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8023e2:	85 c0                	test   %eax,%eax
  8023e4:	79 6b                	jns    802451 <sfree+0x7e>
  8023e6:	a1 4c 50 80 00       	mov    0x80504c,%eax
  8023eb:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  8023ee:	73 61                	jae    802451 <sfree+0x7e>
  8023f0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8023f3:	25 ff 0f 00 00       	and    $0xfff,%eax
  8023f8:	85 c0                	test   %eax,%eax
  8023fa:	75 55                	jne    802451 <sfree+0x7e>
	uint32 i = ugetindex(virtual_address);
  8023fc:	ff 75 08             	pushl  0x8(%ebp)
  8023ff:	e8 19 f8 ff ff       	call   801c1d <ugetindex>
  802404:	83 c4 04             	add    $0x4,%esp
  802407:	89 45 f0             	mov    %eax,-0x10(%ebp)
	uint32 id = Shared_ID[i];
  80240a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80240d:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  802414:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  802417:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80241b:	74 37                	je     802454 <sfree+0x81>
  80241d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802420:	83 ec 08             	sub    $0x8,%esp
  802423:	ff 75 08             	pushl  0x8(%ebp)
  802426:	50                   	push   %eax
  802427:	e8 87 02 00 00       	call   8026b3 <sys_delete_shared_object>
  80242c:	83 c4 10             	add    $0x10,%esp
  80242f:	85 c0                	test   %eax,%eax
  802431:	75 21                	jne    802454 <sfree+0x81>
	Shared_ID[i]=0;
  802433:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802436:	c7 04 85 40 51 80 00 	movl   $0x0,0x805140(,%eax,4)
  80243d:	00 00 00 00 
	free(virtual_address);
  802441:	83 ec 0c             	sub    $0xc,%esp
  802444:	ff 75 08             	pushl  0x8(%ebp)
  802447:	e8 e9 fb ff ff       	call   802035 <free>
  80244c:	83 c4 10             	add    $0x10,%esp
  80244f:	eb 04                	jmp    802455 <sfree+0x82>
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  802451:	90                   	nop
  802452:	eb 01                	jmp    802455 <sfree+0x82>
	uint32 i = ugetindex(virtual_address);
	uint32 id = Shared_ID[i];
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  802454:	90                   	nop
	Shared_ID[i]=0;
	free(virtual_address);
}
  802455:	c9                   	leave  
  802456:	c3                   	ret    

00802457 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  802457:	55                   	push   %ebp
  802458:	89 e5                	mov    %esp,%ebp
  80245a:	57                   	push   %edi
  80245b:	56                   	push   %esi
  80245c:	53                   	push   %ebx
  80245d:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  802460:	8b 45 08             	mov    0x8(%ebp),%eax
  802463:	8b 55 0c             	mov    0xc(%ebp),%edx
  802466:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802469:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80246c:	8b 7d 18             	mov    0x18(%ebp),%edi
  80246f:	8b 75 1c             	mov    0x1c(%ebp),%esi
  802472:	cd 30                	int    $0x30
  802474:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  802477:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80247a:	83 c4 10             	add    $0x10,%esp
  80247d:	5b                   	pop    %ebx
  80247e:	5e                   	pop    %esi
  80247f:	5f                   	pop    %edi
  802480:	5d                   	pop    %ebp
  802481:	c3                   	ret    

00802482 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  802482:	55                   	push   %ebp
  802483:	89 e5                	mov    %esp,%ebp
  802485:	83 ec 04             	sub    $0x4,%esp
  802488:	8b 45 10             	mov    0x10(%ebp),%eax
  80248b:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  80248e:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802491:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802495:	8b 45 08             	mov    0x8(%ebp),%eax
  802498:	6a 00                	push   $0x0
  80249a:	51                   	push   %ecx
  80249b:	52                   	push   %edx
  80249c:	ff 75 0c             	pushl  0xc(%ebp)
  80249f:	50                   	push   %eax
  8024a0:	6a 00                	push   $0x0
  8024a2:	e8 b0 ff ff ff       	call   802457 <syscall>
  8024a7:	83 c4 18             	add    $0x18,%esp
}
  8024aa:	90                   	nop
  8024ab:	c9                   	leave  
  8024ac:	c3                   	ret    

008024ad <sys_cgetc>:

int
sys_cgetc(void)
{
  8024ad:	55                   	push   %ebp
  8024ae:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8024b0:	6a 00                	push   $0x0
  8024b2:	6a 00                	push   $0x0
  8024b4:	6a 00                	push   $0x0
  8024b6:	6a 00                	push   $0x0
  8024b8:	6a 00                	push   $0x0
  8024ba:	6a 02                	push   $0x2
  8024bc:	e8 96 ff ff ff       	call   802457 <syscall>
  8024c1:	83 c4 18             	add    $0x18,%esp
}
  8024c4:	c9                   	leave  
  8024c5:	c3                   	ret    

008024c6 <sys_lock_cons>:

void sys_lock_cons(void)
{
  8024c6:	55                   	push   %ebp
  8024c7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  8024c9:	6a 00                	push   $0x0
  8024cb:	6a 00                	push   $0x0
  8024cd:	6a 00                	push   $0x0
  8024cf:	6a 00                	push   $0x0
  8024d1:	6a 00                	push   $0x0
  8024d3:	6a 03                	push   $0x3
  8024d5:	e8 7d ff ff ff       	call   802457 <syscall>
  8024da:	83 c4 18             	add    $0x18,%esp
}
  8024dd:	90                   	nop
  8024de:	c9                   	leave  
  8024df:	c3                   	ret    

008024e0 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8024e0:	55                   	push   %ebp
  8024e1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8024e3:	6a 00                	push   $0x0
  8024e5:	6a 00                	push   $0x0
  8024e7:	6a 00                	push   $0x0
  8024e9:	6a 00                	push   $0x0
  8024eb:	6a 00                	push   $0x0
  8024ed:	6a 04                	push   $0x4
  8024ef:	e8 63 ff ff ff       	call   802457 <syscall>
  8024f4:	83 c4 18             	add    $0x18,%esp
}
  8024f7:	90                   	nop
  8024f8:	c9                   	leave  
  8024f9:	c3                   	ret    

008024fa <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8024fa:	55                   	push   %ebp
  8024fb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8024fd:	8b 55 0c             	mov    0xc(%ebp),%edx
  802500:	8b 45 08             	mov    0x8(%ebp),%eax
  802503:	6a 00                	push   $0x0
  802505:	6a 00                	push   $0x0
  802507:	6a 00                	push   $0x0
  802509:	52                   	push   %edx
  80250a:	50                   	push   %eax
  80250b:	6a 08                	push   $0x8
  80250d:	e8 45 ff ff ff       	call   802457 <syscall>
  802512:	83 c4 18             	add    $0x18,%esp
}
  802515:	c9                   	leave  
  802516:	c3                   	ret    

00802517 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  802517:	55                   	push   %ebp
  802518:	89 e5                	mov    %esp,%ebp
  80251a:	56                   	push   %esi
  80251b:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  80251c:	8b 75 18             	mov    0x18(%ebp),%esi
  80251f:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802522:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802525:	8b 55 0c             	mov    0xc(%ebp),%edx
  802528:	8b 45 08             	mov    0x8(%ebp),%eax
  80252b:	56                   	push   %esi
  80252c:	53                   	push   %ebx
  80252d:	51                   	push   %ecx
  80252e:	52                   	push   %edx
  80252f:	50                   	push   %eax
  802530:	6a 09                	push   $0x9
  802532:	e8 20 ff ff ff       	call   802457 <syscall>
  802537:	83 c4 18             	add    $0x18,%esp
}
  80253a:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80253d:	5b                   	pop    %ebx
  80253e:	5e                   	pop    %esi
  80253f:	5d                   	pop    %ebp
  802540:	c3                   	ret    

00802541 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  802541:	55                   	push   %ebp
  802542:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  802544:	6a 00                	push   $0x0
  802546:	6a 00                	push   $0x0
  802548:	6a 00                	push   $0x0
  80254a:	6a 00                	push   $0x0
  80254c:	ff 75 08             	pushl  0x8(%ebp)
  80254f:	6a 0a                	push   $0xa
  802551:	e8 01 ff ff ff       	call   802457 <syscall>
  802556:	83 c4 18             	add    $0x18,%esp
}
  802559:	c9                   	leave  
  80255a:	c3                   	ret    

0080255b <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  80255b:	55                   	push   %ebp
  80255c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  80255e:	6a 00                	push   $0x0
  802560:	6a 00                	push   $0x0
  802562:	6a 00                	push   $0x0
  802564:	ff 75 0c             	pushl  0xc(%ebp)
  802567:	ff 75 08             	pushl  0x8(%ebp)
  80256a:	6a 0b                	push   $0xb
  80256c:	e8 e6 fe ff ff       	call   802457 <syscall>
  802571:	83 c4 18             	add    $0x18,%esp
}
  802574:	c9                   	leave  
  802575:	c3                   	ret    

00802576 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  802576:	55                   	push   %ebp
  802577:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  802579:	6a 00                	push   $0x0
  80257b:	6a 00                	push   $0x0
  80257d:	6a 00                	push   $0x0
  80257f:	6a 00                	push   $0x0
  802581:	6a 00                	push   $0x0
  802583:	6a 0c                	push   $0xc
  802585:	e8 cd fe ff ff       	call   802457 <syscall>
  80258a:	83 c4 18             	add    $0x18,%esp
}
  80258d:	c9                   	leave  
  80258e:	c3                   	ret    

0080258f <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  80258f:	55                   	push   %ebp
  802590:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  802592:	6a 00                	push   $0x0
  802594:	6a 00                	push   $0x0
  802596:	6a 00                	push   $0x0
  802598:	6a 00                	push   $0x0
  80259a:	6a 00                	push   $0x0
  80259c:	6a 0d                	push   $0xd
  80259e:	e8 b4 fe ff ff       	call   802457 <syscall>
  8025a3:	83 c4 18             	add    $0x18,%esp
}
  8025a6:	c9                   	leave  
  8025a7:	c3                   	ret    

008025a8 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  8025a8:	55                   	push   %ebp
  8025a9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  8025ab:	6a 00                	push   $0x0
  8025ad:	6a 00                	push   $0x0
  8025af:	6a 00                	push   $0x0
  8025b1:	6a 00                	push   $0x0
  8025b3:	6a 00                	push   $0x0
  8025b5:	6a 0e                	push   $0xe
  8025b7:	e8 9b fe ff ff       	call   802457 <syscall>
  8025bc:	83 c4 18             	add    $0x18,%esp
}
  8025bf:	c9                   	leave  
  8025c0:	c3                   	ret    

008025c1 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8025c1:	55                   	push   %ebp
  8025c2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  8025c4:	6a 00                	push   $0x0
  8025c6:	6a 00                	push   $0x0
  8025c8:	6a 00                	push   $0x0
  8025ca:	6a 00                	push   $0x0
  8025cc:	6a 00                	push   $0x0
  8025ce:	6a 0f                	push   $0xf
  8025d0:	e8 82 fe ff ff       	call   802457 <syscall>
  8025d5:	83 c4 18             	add    $0x18,%esp
}
  8025d8:	c9                   	leave  
  8025d9:	c3                   	ret    

008025da <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8025da:	55                   	push   %ebp
  8025db:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8025dd:	6a 00                	push   $0x0
  8025df:	6a 00                	push   $0x0
  8025e1:	6a 00                	push   $0x0
  8025e3:	6a 00                	push   $0x0
  8025e5:	ff 75 08             	pushl  0x8(%ebp)
  8025e8:	6a 10                	push   $0x10
  8025ea:	e8 68 fe ff ff       	call   802457 <syscall>
  8025ef:	83 c4 18             	add    $0x18,%esp
}
  8025f2:	c9                   	leave  
  8025f3:	c3                   	ret    

008025f4 <sys_scarce_memory>:

void sys_scarce_memory()
{
  8025f4:	55                   	push   %ebp
  8025f5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8025f7:	6a 00                	push   $0x0
  8025f9:	6a 00                	push   $0x0
  8025fb:	6a 00                	push   $0x0
  8025fd:	6a 00                	push   $0x0
  8025ff:	6a 00                	push   $0x0
  802601:	6a 11                	push   $0x11
  802603:	e8 4f fe ff ff       	call   802457 <syscall>
  802608:	83 c4 18             	add    $0x18,%esp
}
  80260b:	90                   	nop
  80260c:	c9                   	leave  
  80260d:	c3                   	ret    

0080260e <sys_cputc>:

void
sys_cputc(const char c)
{
  80260e:	55                   	push   %ebp
  80260f:	89 e5                	mov    %esp,%ebp
  802611:	83 ec 04             	sub    $0x4,%esp
  802614:	8b 45 08             	mov    0x8(%ebp),%eax
  802617:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  80261a:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80261e:	6a 00                	push   $0x0
  802620:	6a 00                	push   $0x0
  802622:	6a 00                	push   $0x0
  802624:	6a 00                	push   $0x0
  802626:	50                   	push   %eax
  802627:	6a 01                	push   $0x1
  802629:	e8 29 fe ff ff       	call   802457 <syscall>
  80262e:	83 c4 18             	add    $0x18,%esp
}
  802631:	90                   	nop
  802632:	c9                   	leave  
  802633:	c3                   	ret    

00802634 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  802634:	55                   	push   %ebp
  802635:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  802637:	6a 00                	push   $0x0
  802639:	6a 00                	push   $0x0
  80263b:	6a 00                	push   $0x0
  80263d:	6a 00                	push   $0x0
  80263f:	6a 00                	push   $0x0
  802641:	6a 14                	push   $0x14
  802643:	e8 0f fe ff ff       	call   802457 <syscall>
  802648:	83 c4 18             	add    $0x18,%esp
}
  80264b:	90                   	nop
  80264c:	c9                   	leave  
  80264d:	c3                   	ret    

0080264e <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  80264e:	55                   	push   %ebp
  80264f:	89 e5                	mov    %esp,%ebp
  802651:	83 ec 04             	sub    $0x4,%esp
  802654:	8b 45 10             	mov    0x10(%ebp),%eax
  802657:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  80265a:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80265d:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802661:	8b 45 08             	mov    0x8(%ebp),%eax
  802664:	6a 00                	push   $0x0
  802666:	51                   	push   %ecx
  802667:	52                   	push   %edx
  802668:	ff 75 0c             	pushl  0xc(%ebp)
  80266b:	50                   	push   %eax
  80266c:	6a 15                	push   $0x15
  80266e:	e8 e4 fd ff ff       	call   802457 <syscall>
  802673:	83 c4 18             	add    $0x18,%esp
}
  802676:	c9                   	leave  
  802677:	c3                   	ret    

00802678 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  802678:	55                   	push   %ebp
  802679:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  80267b:	8b 55 10             	mov    0x10(%ebp),%edx
  80267e:	8b 45 0c             	mov    0xc(%ebp),%eax
  802681:	6a 00                	push   $0x0
  802683:	6a 00                	push   $0x0
  802685:	52                   	push   %edx
  802686:	50                   	push   %eax
  802687:	ff 75 08             	pushl  0x8(%ebp)
  80268a:	6a 16                	push   $0x16
  80268c:	e8 c6 fd ff ff       	call   802457 <syscall>
  802691:	83 c4 18             	add    $0x18,%esp
}
  802694:	c9                   	leave  
  802695:	c3                   	ret    

00802696 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  802696:	55                   	push   %ebp
  802697:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802699:	8b 55 0c             	mov    0xc(%ebp),%edx
  80269c:	8b 45 08             	mov    0x8(%ebp),%eax
  80269f:	6a 00                	push   $0x0
  8026a1:	6a 00                	push   $0x0
  8026a3:	6a 00                	push   $0x0
  8026a5:	52                   	push   %edx
  8026a6:	50                   	push   %eax
  8026a7:	6a 17                	push   $0x17
  8026a9:	e8 a9 fd ff ff       	call   802457 <syscall>
  8026ae:	83 c4 18             	add    $0x18,%esp
}
  8026b1:	c9                   	leave  
  8026b2:	c3                   	ret    

008026b3 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  8026b3:	55                   	push   %ebp
  8026b4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8026b6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8026b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8026bc:	6a 00                	push   $0x0
  8026be:	6a 00                	push   $0x0
  8026c0:	6a 00                	push   $0x0
  8026c2:	52                   	push   %edx
  8026c3:	50                   	push   %eax
  8026c4:	6a 18                	push   $0x18
  8026c6:	e8 8c fd ff ff       	call   802457 <syscall>
  8026cb:	83 c4 18             	add    $0x18,%esp
}
  8026ce:	c9                   	leave  
  8026cf:	c3                   	ret    

008026d0 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8026d0:	55                   	push   %ebp
  8026d1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8026d3:	8b 45 08             	mov    0x8(%ebp),%eax
  8026d6:	6a 00                	push   $0x0
  8026d8:	ff 75 14             	pushl  0x14(%ebp)
  8026db:	ff 75 10             	pushl  0x10(%ebp)
  8026de:	ff 75 0c             	pushl  0xc(%ebp)
  8026e1:	50                   	push   %eax
  8026e2:	6a 19                	push   $0x19
  8026e4:	e8 6e fd ff ff       	call   802457 <syscall>
  8026e9:	83 c4 18             	add    $0x18,%esp
}
  8026ec:	c9                   	leave  
  8026ed:	c3                   	ret    

008026ee <sys_run_env>:

void sys_run_env(int32 envId)
{
  8026ee:	55                   	push   %ebp
  8026ef:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8026f1:	8b 45 08             	mov    0x8(%ebp),%eax
  8026f4:	6a 00                	push   $0x0
  8026f6:	6a 00                	push   $0x0
  8026f8:	6a 00                	push   $0x0
  8026fa:	6a 00                	push   $0x0
  8026fc:	50                   	push   %eax
  8026fd:	6a 1a                	push   $0x1a
  8026ff:	e8 53 fd ff ff       	call   802457 <syscall>
  802704:	83 c4 18             	add    $0x18,%esp
}
  802707:	90                   	nop
  802708:	c9                   	leave  
  802709:	c3                   	ret    

0080270a <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  80270a:	55                   	push   %ebp
  80270b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  80270d:	8b 45 08             	mov    0x8(%ebp),%eax
  802710:	6a 00                	push   $0x0
  802712:	6a 00                	push   $0x0
  802714:	6a 00                	push   $0x0
  802716:	6a 00                	push   $0x0
  802718:	50                   	push   %eax
  802719:	6a 1b                	push   $0x1b
  80271b:	e8 37 fd ff ff       	call   802457 <syscall>
  802720:	83 c4 18             	add    $0x18,%esp
}
  802723:	c9                   	leave  
  802724:	c3                   	ret    

00802725 <sys_getenvid>:

int32 sys_getenvid(void)
{
  802725:	55                   	push   %ebp
  802726:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  802728:	6a 00                	push   $0x0
  80272a:	6a 00                	push   $0x0
  80272c:	6a 00                	push   $0x0
  80272e:	6a 00                	push   $0x0
  802730:	6a 00                	push   $0x0
  802732:	6a 05                	push   $0x5
  802734:	e8 1e fd ff ff       	call   802457 <syscall>
  802739:	83 c4 18             	add    $0x18,%esp
}
  80273c:	c9                   	leave  
  80273d:	c3                   	ret    

0080273e <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  80273e:	55                   	push   %ebp
  80273f:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  802741:	6a 00                	push   $0x0
  802743:	6a 00                	push   $0x0
  802745:	6a 00                	push   $0x0
  802747:	6a 00                	push   $0x0
  802749:	6a 00                	push   $0x0
  80274b:	6a 06                	push   $0x6
  80274d:	e8 05 fd ff ff       	call   802457 <syscall>
  802752:	83 c4 18             	add    $0x18,%esp
}
  802755:	c9                   	leave  
  802756:	c3                   	ret    

00802757 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  802757:	55                   	push   %ebp
  802758:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  80275a:	6a 00                	push   $0x0
  80275c:	6a 00                	push   $0x0
  80275e:	6a 00                	push   $0x0
  802760:	6a 00                	push   $0x0
  802762:	6a 00                	push   $0x0
  802764:	6a 07                	push   $0x7
  802766:	e8 ec fc ff ff       	call   802457 <syscall>
  80276b:	83 c4 18             	add    $0x18,%esp
}
  80276e:	c9                   	leave  
  80276f:	c3                   	ret    

00802770 <sys_exit_env>:


void sys_exit_env(void)
{
  802770:	55                   	push   %ebp
  802771:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  802773:	6a 00                	push   $0x0
  802775:	6a 00                	push   $0x0
  802777:	6a 00                	push   $0x0
  802779:	6a 00                	push   $0x0
  80277b:	6a 00                	push   $0x0
  80277d:	6a 1c                	push   $0x1c
  80277f:	e8 d3 fc ff ff       	call   802457 <syscall>
  802784:	83 c4 18             	add    $0x18,%esp
}
  802787:	90                   	nop
  802788:	c9                   	leave  
  802789:	c3                   	ret    

0080278a <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  80278a:	55                   	push   %ebp
  80278b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  80278d:	6a 00                	push   $0x0
  80278f:	6a 00                	push   $0x0
  802791:	ff 75 10             	pushl  0x10(%ebp)
  802794:	ff 75 0c             	pushl  0xc(%ebp)
  802797:	ff 75 08             	pushl  0x8(%ebp)
  80279a:	6a 13                	push   $0x13
  80279c:	e8 b6 fc ff ff       	call   802457 <syscall>
  8027a1:	83 c4 18             	add    $0x18,%esp
	return ;
  8027a4:	90                   	nop
}
  8027a5:	c9                   	leave  
  8027a6:	c3                   	ret    

008027a7 <sys_rcr2>:
uint32 sys_rcr2()
{
  8027a7:	55                   	push   %ebp
  8027a8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8027aa:	6a 00                	push   $0x0
  8027ac:	6a 00                	push   $0x0
  8027ae:	6a 00                	push   $0x0
  8027b0:	6a 00                	push   $0x0
  8027b2:	6a 00                	push   $0x0
  8027b4:	6a 1e                	push   $0x1e
  8027b6:	e8 9c fc ff ff       	call   802457 <syscall>
  8027bb:	83 c4 18             	add    $0x18,%esp
}
  8027be:	c9                   	leave  
  8027bf:	c3                   	ret    

008027c0 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8027c0:	55                   	push   %ebp
  8027c1:	89 e5                	mov    %esp,%ebp
  8027c3:	83 ec 04             	sub    $0x4,%esp
  8027c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8027c9:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8027cc:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8027d0:	6a 00                	push   $0x0
  8027d2:	6a 00                	push   $0x0
  8027d4:	6a 00                	push   $0x0
  8027d6:	6a 00                	push   $0x0
  8027d8:	50                   	push   %eax
  8027d9:	6a 1f                	push   $0x1f
  8027db:	e8 77 fc ff ff       	call   802457 <syscall>
  8027e0:	83 c4 18             	add    $0x18,%esp
	return ;
  8027e3:	90                   	nop
}
  8027e4:	c9                   	leave  
  8027e5:	c3                   	ret    

008027e6 <rsttst>:
void rsttst()
{
  8027e6:	55                   	push   %ebp
  8027e7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8027e9:	6a 00                	push   $0x0
  8027eb:	6a 00                	push   $0x0
  8027ed:	6a 00                	push   $0x0
  8027ef:	6a 00                	push   $0x0
  8027f1:	6a 00                	push   $0x0
  8027f3:	6a 21                	push   $0x21
  8027f5:	e8 5d fc ff ff       	call   802457 <syscall>
  8027fa:	83 c4 18             	add    $0x18,%esp
	return ;
  8027fd:	90                   	nop
}
  8027fe:	c9                   	leave  
  8027ff:	c3                   	ret    

00802800 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  802800:	55                   	push   %ebp
  802801:	89 e5                	mov    %esp,%ebp
  802803:	83 ec 04             	sub    $0x4,%esp
  802806:	8b 45 14             	mov    0x14(%ebp),%eax
  802809:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  80280c:	8b 55 18             	mov    0x18(%ebp),%edx
  80280f:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802813:	52                   	push   %edx
  802814:	50                   	push   %eax
  802815:	ff 75 10             	pushl  0x10(%ebp)
  802818:	ff 75 0c             	pushl  0xc(%ebp)
  80281b:	ff 75 08             	pushl  0x8(%ebp)
  80281e:	6a 20                	push   $0x20
  802820:	e8 32 fc ff ff       	call   802457 <syscall>
  802825:	83 c4 18             	add    $0x18,%esp
	return ;
  802828:	90                   	nop
}
  802829:	c9                   	leave  
  80282a:	c3                   	ret    

0080282b <chktst>:
void chktst(uint32 n)
{
  80282b:	55                   	push   %ebp
  80282c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  80282e:	6a 00                	push   $0x0
  802830:	6a 00                	push   $0x0
  802832:	6a 00                	push   $0x0
  802834:	6a 00                	push   $0x0
  802836:	ff 75 08             	pushl  0x8(%ebp)
  802839:	6a 22                	push   $0x22
  80283b:	e8 17 fc ff ff       	call   802457 <syscall>
  802840:	83 c4 18             	add    $0x18,%esp
	return ;
  802843:	90                   	nop
}
  802844:	c9                   	leave  
  802845:	c3                   	ret    

00802846 <inctst>:

void inctst()
{
  802846:	55                   	push   %ebp
  802847:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  802849:	6a 00                	push   $0x0
  80284b:	6a 00                	push   $0x0
  80284d:	6a 00                	push   $0x0
  80284f:	6a 00                	push   $0x0
  802851:	6a 00                	push   $0x0
  802853:	6a 23                	push   $0x23
  802855:	e8 fd fb ff ff       	call   802457 <syscall>
  80285a:	83 c4 18             	add    $0x18,%esp
	return ;
  80285d:	90                   	nop
}
  80285e:	c9                   	leave  
  80285f:	c3                   	ret    

00802860 <gettst>:
uint32 gettst()
{
  802860:	55                   	push   %ebp
  802861:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  802863:	6a 00                	push   $0x0
  802865:	6a 00                	push   $0x0
  802867:	6a 00                	push   $0x0
  802869:	6a 00                	push   $0x0
  80286b:	6a 00                	push   $0x0
  80286d:	6a 24                	push   $0x24
  80286f:	e8 e3 fb ff ff       	call   802457 <syscall>
  802874:	83 c4 18             	add    $0x18,%esp
}
  802877:	c9                   	leave  
  802878:	c3                   	ret    

00802879 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  802879:	55                   	push   %ebp
  80287a:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  80287c:	6a 00                	push   $0x0
  80287e:	6a 00                	push   $0x0
  802880:	6a 00                	push   $0x0
  802882:	6a 00                	push   $0x0
  802884:	6a 00                	push   $0x0
  802886:	6a 25                	push   $0x25
  802888:	e8 ca fb ff ff       	call   802457 <syscall>
  80288d:	83 c4 18             	add    $0x18,%esp
  802890:	a3 48 50 80 00       	mov    %eax,0x805048
	return uheapPlaceStrategy ;
  802895:	a1 48 50 80 00       	mov    0x805048,%eax
}
  80289a:	c9                   	leave  
  80289b:	c3                   	ret    

0080289c <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  80289c:	55                   	push   %ebp
  80289d:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  80289f:	8b 45 08             	mov    0x8(%ebp),%eax
  8028a2:	a3 48 50 80 00       	mov    %eax,0x805048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8028a7:	6a 00                	push   $0x0
  8028a9:	6a 00                	push   $0x0
  8028ab:	6a 00                	push   $0x0
  8028ad:	6a 00                	push   $0x0
  8028af:	ff 75 08             	pushl  0x8(%ebp)
  8028b2:	6a 26                	push   $0x26
  8028b4:	e8 9e fb ff ff       	call   802457 <syscall>
  8028b9:	83 c4 18             	add    $0x18,%esp
	return ;
  8028bc:	90                   	nop
}
  8028bd:	c9                   	leave  
  8028be:	c3                   	ret    

008028bf <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8028bf:	55                   	push   %ebp
  8028c0:	89 e5                	mov    %esp,%ebp
  8028c2:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8028c3:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8028c6:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8028c9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8028cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8028cf:	6a 00                	push   $0x0
  8028d1:	53                   	push   %ebx
  8028d2:	51                   	push   %ecx
  8028d3:	52                   	push   %edx
  8028d4:	50                   	push   %eax
  8028d5:	6a 27                	push   $0x27
  8028d7:	e8 7b fb ff ff       	call   802457 <syscall>
  8028dc:	83 c4 18             	add    $0x18,%esp
}
  8028df:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8028e2:	c9                   	leave  
  8028e3:	c3                   	ret    

008028e4 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8028e4:	55                   	push   %ebp
  8028e5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8028e7:	8b 55 0c             	mov    0xc(%ebp),%edx
  8028ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8028ed:	6a 00                	push   $0x0
  8028ef:	6a 00                	push   $0x0
  8028f1:	6a 00                	push   $0x0
  8028f3:	52                   	push   %edx
  8028f4:	50                   	push   %eax
  8028f5:	6a 28                	push   $0x28
  8028f7:	e8 5b fb ff ff       	call   802457 <syscall>
  8028fc:	83 c4 18             	add    $0x18,%esp
}
  8028ff:	c9                   	leave  
  802900:	c3                   	ret    

00802901 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  802901:	55                   	push   %ebp
  802902:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  802904:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802907:	8b 55 0c             	mov    0xc(%ebp),%edx
  80290a:	8b 45 08             	mov    0x8(%ebp),%eax
  80290d:	6a 00                	push   $0x0
  80290f:	51                   	push   %ecx
  802910:	ff 75 10             	pushl  0x10(%ebp)
  802913:	52                   	push   %edx
  802914:	50                   	push   %eax
  802915:	6a 29                	push   $0x29
  802917:	e8 3b fb ff ff       	call   802457 <syscall>
  80291c:	83 c4 18             	add    $0x18,%esp
}
  80291f:	c9                   	leave  
  802920:	c3                   	ret    

00802921 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  802921:	55                   	push   %ebp
  802922:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  802924:	6a 00                	push   $0x0
  802926:	6a 00                	push   $0x0
  802928:	ff 75 10             	pushl  0x10(%ebp)
  80292b:	ff 75 0c             	pushl  0xc(%ebp)
  80292e:	ff 75 08             	pushl  0x8(%ebp)
  802931:	6a 12                	push   $0x12
  802933:	e8 1f fb ff ff       	call   802457 <syscall>
  802938:	83 c4 18             	add    $0x18,%esp
	return ;
  80293b:	90                   	nop
}
  80293c:	c9                   	leave  
  80293d:	c3                   	ret    

0080293e <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  80293e:	55                   	push   %ebp
  80293f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  802941:	8b 55 0c             	mov    0xc(%ebp),%edx
  802944:	8b 45 08             	mov    0x8(%ebp),%eax
  802947:	6a 00                	push   $0x0
  802949:	6a 00                	push   $0x0
  80294b:	6a 00                	push   $0x0
  80294d:	52                   	push   %edx
  80294e:	50                   	push   %eax
  80294f:	6a 2a                	push   $0x2a
  802951:	e8 01 fb ff ff       	call   802457 <syscall>
  802956:	83 c4 18             	add    $0x18,%esp
	return;
  802959:	90                   	nop
}
  80295a:	c9                   	leave  
  80295b:	c3                   	ret    

0080295c <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  80295c:	55                   	push   %ebp
  80295d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  80295f:	6a 00                	push   $0x0
  802961:	6a 00                	push   $0x0
  802963:	6a 00                	push   $0x0
  802965:	6a 00                	push   $0x0
  802967:	6a 00                	push   $0x0
  802969:	6a 2b                	push   $0x2b
  80296b:	e8 e7 fa ff ff       	call   802457 <syscall>
  802970:	83 c4 18             	add    $0x18,%esp
}
  802973:	c9                   	leave  
  802974:	c3                   	ret    

00802975 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802975:	55                   	push   %ebp
  802976:	89 e5                	mov    %esp,%ebp
  802978:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  80297b:	83 ec 04             	sub    $0x4,%esp
  80297e:	68 08 44 80 00       	push   $0x804408
  802983:	68 0a 01 00 00       	push   $0x10a
  802988:	68 18 44 80 00       	push   $0x804418
  80298d:	e8 99 e0 ff ff       	call   800a2b <_panic>

00802992 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802992:	55                   	push   %ebp
  802993:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802995:	6a 00                	push   $0x0
  802997:	6a 00                	push   $0x0
  802999:	6a 00                	push   $0x0
  80299b:	ff 75 0c             	pushl  0xc(%ebp)
  80299e:	ff 75 08             	pushl  0x8(%ebp)
  8029a1:	6a 33                	push   $0x33
  8029a3:	e8 af fa ff ff       	call   802457 <syscall>
  8029a8:	83 c4 18             	add    $0x18,%esp
	return;
  8029ab:	90                   	nop
}
  8029ac:	c9                   	leave  
  8029ad:	c3                   	ret    

008029ae <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  8029ae:	55                   	push   %ebp
  8029af:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  8029b1:	6a 00                	push   $0x0
  8029b3:	6a 00                	push   $0x0
  8029b5:	6a 00                	push   $0x0
  8029b7:	ff 75 0c             	pushl  0xc(%ebp)
  8029ba:	ff 75 08             	pushl  0x8(%ebp)
  8029bd:	6a 34                	push   $0x34
  8029bf:	e8 93 fa ff ff       	call   802457 <syscall>
  8029c4:	83 c4 18             	add    $0x18,%esp
	return ;
  8029c7:	90                   	nop
}
  8029c8:	c9                   	leave  
  8029c9:	c3                   	ret    

008029ca <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  8029ca:	55                   	push   %ebp
  8029cb:	89 e5                	mov    %esp,%ebp
  8029cd:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8029d0:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  8029d7:	eb 36                	jmp    802a0f <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  8029d9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8029dc:	c1 e0 04             	shl    $0x4,%eax
  8029df:	05 60 50 80 00       	add    $0x805060,%eax
  8029e4:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8029ea:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8029ed:	c1 e0 04             	shl    $0x4,%eax
  8029f0:	05 64 50 80 00       	add    $0x805064,%eax
  8029f5:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8029fb:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8029fe:	c1 e0 04             	shl    $0x4,%eax
  802a01:	05 6c 50 80 00       	add    $0x80506c,%eax
  802a06:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802a0c:	ff 45 fc             	incl   -0x4(%ebp)
  802a0f:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  802a13:	7e c4                	jle    8029d9 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802a15:	90                   	nop
  802a16:	c9                   	leave  
  802a17:	c3                   	ret    

00802a18 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  802a18:	55                   	push   %ebp
  802a19:	89 e5                	mov    %esp,%ebp
  802a1b:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802a1e:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802a25:	eb 24                	jmp    802a4b <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802a27:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a2a:	c1 e0 04             	shl    $0x4,%eax
  802a2d:	05 6c 50 80 00       	add    $0x80506c,%eax
  802a32:	8b 00                	mov    (%eax),%eax
  802a34:	83 ec 04             	sub    $0x4,%esp
  802a37:	50                   	push   %eax
  802a38:	ff 75 f4             	pushl  -0xc(%ebp)
  802a3b:	68 28 44 80 00       	push   $0x804428
  802a40:	e8 b4 e2 ff ff       	call   800cf9 <cprintf>
  802a45:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802a48:	ff 45 f4             	incl   -0xc(%ebp)
  802a4b:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802a4f:	7e d6                	jle    802a27 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802a51:	90                   	nop
  802a52:	c9                   	leave  
  802a53:	c3                   	ret    

00802a54 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  802a54:	55                   	push   %ebp
  802a55:	89 e5                	mov    %esp,%ebp
  802a57:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  802a5a:	8b 45 08             	mov    0x8(%ebp),%eax
  802a5d:	83 e8 0a             	sub    $0xa,%eax
  802a60:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  802a63:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a66:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  802a69:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802a6c:	8a 00                	mov    (%eax),%al
  802a6e:	0f b6 c0             	movzbl %al,%eax
  802a71:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  802a74:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a77:	ba 01 00 00 00       	mov    $0x1,%edx
  802a7c:	88 c1                	mov    %al,%cl
  802a7e:	d3 e2                	shl    %cl,%edx
  802a80:	89 d0                	mov    %edx,%eax

}
  802a82:	c9                   	leave  
  802a83:	c3                   	ret    

00802a84 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  802a84:	55                   	push   %ebp
  802a85:	89 e5                	mov    %esp,%ebp
  802a87:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  802a8a:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802a8e:	75 0a                	jne    802a9a <alloc_block+0x16>
  802a90:	b8 00 00 00 00       	mov    $0x0,%eax
  802a95:	e9 9e 04 00 00       	jmp    802f38 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  802a9a:	8b 45 08             	mov    0x8(%ebp),%eax
  802a9d:	83 c0 0a             	add    $0xa,%eax
  802aa0:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802aa3:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802aaa:	eb 1e                	jmp    802aca <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  802aac:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802aaf:	ba 01 00 00 00       	mov    $0x1,%edx
  802ab4:	88 c1                	mov    %al,%cl
  802ab6:	d3 e2                	shl    %cl,%edx
  802ab8:	89 d0                	mov    %edx,%eax
  802aba:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802abd:	72 08                	jb     802ac7 <alloc_block+0x43>
			level=i;
  802abf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ac2:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802ac5:	eb 09                	jmp    802ad0 <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802ac7:	ff 45 f0             	incl   -0x10(%ebp)
  802aca:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802ace:	7e dc                	jle    802aac <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  802ad0:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802ad7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ada:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  802add:	eb 23                	jmp    802b02 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  802adf:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ae2:	c1 e0 04             	shl    $0x4,%eax
  802ae5:	05 6c 50 80 00       	add    $0x80506c,%eax
  802aea:	8b 00                	mov    (%eax),%eax
  802aec:	85 c0                	test   %eax,%eax
  802aee:	74 0f                	je     802aff <alloc_block+0x7b>
			found = 1;
  802af0:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  802af7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802afa:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  802afd:	eb 09                	jmp    802b08 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802aff:	ff 45 e4             	incl   -0x1c(%ebp)
  802b02:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  802b06:	7e d7                	jle    802adf <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  802b08:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802b0c:	0f 85 4e 03 00 00    	jne    802e60 <alloc_block+0x3dc>

		void *address = create_buddy_space();
  802b12:	e8 57 f2 ff ff       	call   801d6e <create_buddy_space>
  802b17:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  802b1a:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802b1e:	75 0a                	jne    802b2a <alloc_block+0xa6>
  802b20:	b8 00 00 00 00       	mov    $0x0,%eax
  802b25:	e9 0e 04 00 00       	jmp    802f38 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  802b2a:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802b2d:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  802b30:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802b33:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802b36:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802b39:	05 00 08 00 00       	add    $0x800,%eax
  802b3e:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  802b41:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802b44:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  802b47:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b4a:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  802b4e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b51:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  802b54:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b57:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  802b5b:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b5e:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  802b61:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  802b65:	75 14                	jne    802b7b <alloc_block+0xf7>
  802b67:	83 ec 04             	sub    $0x4,%esp
  802b6a:	68 38 44 80 00       	push   $0x804438
  802b6f:	6a 5a                	push   $0x5a
  802b71:	68 5b 44 80 00       	push   $0x80445b
  802b76:	e8 b0 de ff ff       	call   800a2b <_panic>
  802b7b:	8b 15 10 51 80 00    	mov    0x805110,%edx
  802b81:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b84:	89 50 02             	mov    %edx,0x2(%eax)
  802b87:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b8a:	8b 40 02             	mov    0x2(%eax),%eax
  802b8d:	85 c0                	test   %eax,%eax
  802b8f:	74 0d                	je     802b9e <alloc_block+0x11a>
  802b91:	a1 10 51 80 00       	mov    0x805110,%eax
  802b96:	8b 55 cc             	mov    -0x34(%ebp),%edx
  802b99:	89 50 06             	mov    %edx,0x6(%eax)
  802b9c:	eb 08                	jmp    802ba6 <alloc_block+0x122>
  802b9e:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802ba1:	a3 14 51 80 00       	mov    %eax,0x805114
  802ba6:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802ba9:	a3 10 51 80 00       	mov    %eax,0x805110
  802bae:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802bb1:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802bb8:	a1 1c 51 80 00       	mov    0x80511c,%eax
  802bbd:	40                   	inc    %eax
  802bbe:	a3 1c 51 80 00       	mov    %eax,0x80511c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  802bc3:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802bc7:	75 14                	jne    802bdd <alloc_block+0x159>
  802bc9:	83 ec 04             	sub    $0x4,%esp
  802bcc:	68 38 44 80 00       	push   $0x804438
  802bd1:	6a 5b                	push   $0x5b
  802bd3:	68 5b 44 80 00       	push   $0x80445b
  802bd8:	e8 4e de ff ff       	call   800a2b <_panic>
  802bdd:	8b 15 10 51 80 00    	mov    0x805110,%edx
  802be3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802be6:	89 50 02             	mov    %edx,0x2(%eax)
  802be9:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bec:	8b 40 02             	mov    0x2(%eax),%eax
  802bef:	85 c0                	test   %eax,%eax
  802bf1:	74 0d                	je     802c00 <alloc_block+0x17c>
  802bf3:	a1 10 51 80 00       	mov    0x805110,%eax
  802bf8:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802bfb:	89 50 06             	mov    %edx,0x6(%eax)
  802bfe:	eb 08                	jmp    802c08 <alloc_block+0x184>
  802c00:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c03:	a3 14 51 80 00       	mov    %eax,0x805114
  802c08:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c0b:	a3 10 51 80 00       	mov    %eax,0x805110
  802c10:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c13:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802c1a:	a1 1c 51 80 00       	mov    0x80511c,%eax
  802c1f:	40                   	inc    %eax
  802c20:	a3 1c 51 80 00       	mov    %eax,0x80511c
		first_free_level=BUDDY_UPPER_LEVEL;
  802c25:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  802c2c:	e9 2f 02 00 00       	jmp    802e60 <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  802c31:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c34:	c1 e0 04             	shl    $0x4,%eax
  802c37:	05 60 50 80 00       	add    $0x805060,%eax
  802c3c:	8b 00                	mov    (%eax),%eax
  802c3e:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  802c41:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802c45:	75 14                	jne    802c5b <alloc_block+0x1d7>
  802c47:	83 ec 04             	sub    $0x4,%esp
  802c4a:	68 73 44 80 00       	push   $0x804473
  802c4f:	6a 62                	push   $0x62
  802c51:	68 5b 44 80 00       	push   $0x80445b
  802c56:	e8 d0 dd ff ff       	call   800a2b <_panic>
  802c5b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c5e:	8b 40 02             	mov    0x2(%eax),%eax
  802c61:	85 c0                	test   %eax,%eax
  802c63:	74 11                	je     802c76 <alloc_block+0x1f2>
  802c65:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c68:	8b 40 02             	mov    0x2(%eax),%eax
  802c6b:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802c6e:	8b 52 06             	mov    0x6(%edx),%edx
  802c71:	89 50 06             	mov    %edx,0x6(%eax)
  802c74:	eb 14                	jmp    802c8a <alloc_block+0x206>
  802c76:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c79:	8b 40 06             	mov    0x6(%eax),%eax
  802c7c:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802c7f:	c1 e2 04             	shl    $0x4,%edx
  802c82:	81 c2 64 50 80 00    	add    $0x805064,%edx
  802c88:	89 02                	mov    %eax,(%edx)
  802c8a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c8d:	8b 40 06             	mov    0x6(%eax),%eax
  802c90:	85 c0                	test   %eax,%eax
  802c92:	74 11                	je     802ca5 <alloc_block+0x221>
  802c94:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c97:	8b 40 06             	mov    0x6(%eax),%eax
  802c9a:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802c9d:	8b 52 02             	mov    0x2(%edx),%edx
  802ca0:	89 50 02             	mov    %edx,0x2(%eax)
  802ca3:	eb 14                	jmp    802cb9 <alloc_block+0x235>
  802ca5:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ca8:	8b 40 02             	mov    0x2(%eax),%eax
  802cab:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802cae:	c1 e2 04             	shl    $0x4,%edx
  802cb1:	81 c2 60 50 80 00    	add    $0x805060,%edx
  802cb7:	89 02                	mov    %eax,(%edx)
  802cb9:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802cbc:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802cc3:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802cc6:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802ccd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cd0:	c1 e0 04             	shl    $0x4,%eax
  802cd3:	05 6c 50 80 00       	add    $0x80506c,%eax
  802cd8:	8b 00                	mov    (%eax),%eax
  802cda:	8d 50 ff             	lea    -0x1(%eax),%edx
  802cdd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ce0:	c1 e0 04             	shl    $0x4,%eax
  802ce3:	05 6c 50 80 00       	add    $0x80506c,%eax
  802ce8:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  802cea:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ced:	48                   	dec    %eax
  802cee:	ba 01 00 00 00       	mov    $0x1,%edx
  802cf3:	88 c1                	mov    %al,%cl
  802cf5:	d3 e2                	shl    %cl,%edx
  802cf7:	89 d0                	mov    %edx,%eax
  802cf9:	89 c2                	mov    %eax,%edx
  802cfb:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802cfe:	31 d0                	xor    %edx,%eax
  802d00:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  802d03:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d06:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  802d09:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d0c:	8d 50 ff             	lea    -0x1(%eax),%edx
  802d0f:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802d12:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  802d14:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802d17:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  802d1b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d1e:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802d22:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d25:	8d 50 ff             	lea    -0x1(%eax),%edx
  802d28:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d2b:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  802d2d:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802d31:	75 14                	jne    802d47 <alloc_block+0x2c3>
  802d33:	83 ec 04             	sub    $0x4,%esp
  802d36:	68 38 44 80 00       	push   $0x804438
  802d3b:	6a 69                	push   $0x69
  802d3d:	68 5b 44 80 00       	push   $0x80445b
  802d42:	e8 e4 dc ff ff       	call   800a2b <_panic>
  802d47:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d4a:	48                   	dec    %eax
  802d4b:	c1 e0 04             	shl    $0x4,%eax
  802d4e:	05 60 50 80 00       	add    $0x805060,%eax
  802d53:	8b 10                	mov    (%eax),%edx
  802d55:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802d58:	89 50 02             	mov    %edx,0x2(%eax)
  802d5b:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802d5e:	8b 40 02             	mov    0x2(%eax),%eax
  802d61:	85 c0                	test   %eax,%eax
  802d63:	74 16                	je     802d7b <alloc_block+0x2f7>
  802d65:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d68:	48                   	dec    %eax
  802d69:	c1 e0 04             	shl    $0x4,%eax
  802d6c:	05 60 50 80 00       	add    $0x805060,%eax
  802d71:	8b 00                	mov    (%eax),%eax
  802d73:	8b 55 c0             	mov    -0x40(%ebp),%edx
  802d76:	89 50 06             	mov    %edx,0x6(%eax)
  802d79:	eb 12                	jmp    802d8d <alloc_block+0x309>
  802d7b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d7e:	48                   	dec    %eax
  802d7f:	c1 e0 04             	shl    $0x4,%eax
  802d82:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  802d88:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802d8b:	89 02                	mov    %eax,(%edx)
  802d8d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d90:	48                   	dec    %eax
  802d91:	c1 e0 04             	shl    $0x4,%eax
  802d94:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  802d9a:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802d9d:	89 02                	mov    %eax,(%edx)
  802d9f:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802da2:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802da9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802dac:	48                   	dec    %eax
  802dad:	89 c2                	mov    %eax,%edx
  802daf:	c1 e2 04             	shl    $0x4,%edx
  802db2:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  802db8:	8b 12                	mov    (%edx),%edx
  802dba:	42                   	inc    %edx
  802dbb:	c1 e0 04             	shl    $0x4,%eax
  802dbe:	05 6c 50 80 00       	add    $0x80506c,%eax
  802dc3:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  802dc5:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802dc9:	75 14                	jne    802ddf <alloc_block+0x35b>
  802dcb:	83 ec 04             	sub    $0x4,%esp
  802dce:	68 38 44 80 00       	push   $0x804438
  802dd3:	6a 6a                	push   $0x6a
  802dd5:	68 5b 44 80 00       	push   $0x80445b
  802dda:	e8 4c dc ff ff       	call   800a2b <_panic>
  802ddf:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802de2:	48                   	dec    %eax
  802de3:	c1 e0 04             	shl    $0x4,%eax
  802de6:	05 60 50 80 00       	add    $0x805060,%eax
  802deb:	8b 10                	mov    (%eax),%edx
  802ded:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802df0:	89 50 02             	mov    %edx,0x2(%eax)
  802df3:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802df6:	8b 40 02             	mov    0x2(%eax),%eax
  802df9:	85 c0                	test   %eax,%eax
  802dfb:	74 16                	je     802e13 <alloc_block+0x38f>
  802dfd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e00:	48                   	dec    %eax
  802e01:	c1 e0 04             	shl    $0x4,%eax
  802e04:	05 60 50 80 00       	add    $0x805060,%eax
  802e09:	8b 00                	mov    (%eax),%eax
  802e0b:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802e0e:	89 50 06             	mov    %edx,0x6(%eax)
  802e11:	eb 12                	jmp    802e25 <alloc_block+0x3a1>
  802e13:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e16:	48                   	dec    %eax
  802e17:	c1 e0 04             	shl    $0x4,%eax
  802e1a:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  802e20:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e23:	89 02                	mov    %eax,(%edx)
  802e25:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e28:	48                   	dec    %eax
  802e29:	c1 e0 04             	shl    $0x4,%eax
  802e2c:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  802e32:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e35:	89 02                	mov    %eax,(%edx)
  802e37:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e3a:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802e41:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e44:	48                   	dec    %eax
  802e45:	89 c2                	mov    %eax,%edx
  802e47:	c1 e2 04             	shl    $0x4,%edx
  802e4a:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  802e50:	8b 12                	mov    (%edx),%edx
  802e52:	42                   	inc    %edx
  802e53:	c1 e0 04             	shl    $0x4,%eax
  802e56:	05 6c 50 80 00       	add    $0x80506c,%eax
  802e5b:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  802e5d:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  802e60:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e63:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802e66:	0f 87 c5 fd ff ff    	ja     802c31 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  802e6c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e6f:	c1 e0 04             	shl    $0x4,%eax
  802e72:	05 60 50 80 00       	add    $0x805060,%eax
  802e77:	8b 00                	mov    (%eax),%eax
  802e79:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  802e7c:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  802e80:	75 14                	jne    802e96 <alloc_block+0x412>
  802e82:	83 ec 04             	sub    $0x4,%esp
  802e85:	68 73 44 80 00       	push   $0x804473
  802e8a:	6a 6e                	push   $0x6e
  802e8c:	68 5b 44 80 00       	push   $0x80445b
  802e91:	e8 95 db ff ff       	call   800a2b <_panic>
  802e96:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e99:	8b 40 02             	mov    0x2(%eax),%eax
  802e9c:	85 c0                	test   %eax,%eax
  802e9e:	74 11                	je     802eb1 <alloc_block+0x42d>
  802ea0:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802ea3:	8b 40 02             	mov    0x2(%eax),%eax
  802ea6:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802ea9:	8b 52 06             	mov    0x6(%edx),%edx
  802eac:	89 50 06             	mov    %edx,0x6(%eax)
  802eaf:	eb 14                	jmp    802ec5 <alloc_block+0x441>
  802eb1:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802eb4:	8b 40 06             	mov    0x6(%eax),%eax
  802eb7:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802eba:	c1 e2 04             	shl    $0x4,%edx
  802ebd:	81 c2 64 50 80 00    	add    $0x805064,%edx
  802ec3:	89 02                	mov    %eax,(%edx)
  802ec5:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802ec8:	8b 40 06             	mov    0x6(%eax),%eax
  802ecb:	85 c0                	test   %eax,%eax
  802ecd:	74 11                	je     802ee0 <alloc_block+0x45c>
  802ecf:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802ed2:	8b 40 06             	mov    0x6(%eax),%eax
  802ed5:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802ed8:	8b 52 02             	mov    0x2(%edx),%edx
  802edb:	89 50 02             	mov    %edx,0x2(%eax)
  802ede:	eb 14                	jmp    802ef4 <alloc_block+0x470>
  802ee0:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802ee3:	8b 40 02             	mov    0x2(%eax),%eax
  802ee6:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802ee9:	c1 e2 04             	shl    $0x4,%edx
  802eec:	81 c2 60 50 80 00    	add    $0x805060,%edx
  802ef2:	89 02                	mov    %eax,(%edx)
  802ef4:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802ef7:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802efe:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802f01:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802f08:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f0b:	c1 e0 04             	shl    $0x4,%eax
  802f0e:	05 6c 50 80 00       	add    $0x80506c,%eax
  802f13:	8b 00                	mov    (%eax),%eax
  802f15:	8d 50 ff             	lea    -0x1(%eax),%edx
  802f18:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f1b:	c1 e0 04             	shl    $0x4,%eax
  802f1e:	05 6c 50 80 00       	add    $0x80506c,%eax
  802f23:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  802f25:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802f28:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  802f2c:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802f2f:	83 c0 0a             	add    $0xa,%eax
  802f32:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  802f35:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  802f38:	c9                   	leave  
  802f39:	c3                   	ret    

00802f3a <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  802f3a:	55                   	push   %ebp
  802f3b:	89 e5                	mov    %esp,%ebp
  802f3d:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  802f40:	8b 45 08             	mov    0x8(%ebp),%eax
  802f43:	83 e8 0a             	sub    $0xa,%eax
  802f46:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  802f49:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f4c:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  802f4f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f52:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802f56:	e9 1a 01 00 00       	jmp    803075 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802f5b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f5e:	83 c0 0a             	add    $0xa,%eax
  802f61:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  802f64:	ff 75 ec             	pushl  -0x14(%ebp)
  802f67:	e8 e8 fa ff ff       	call   802a54 <get_block_size>
  802f6c:	83 c4 04             	add    $0x4,%esp
  802f6f:	33 45 f4             	xor    -0xc(%ebp),%eax
  802f72:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  802f75:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f78:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  802f7b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f7e:	8a 40 01             	mov    0x1(%eax),%al
  802f81:	3c 01                	cmp    $0x1,%al
  802f83:	0f 85 f9 00 00 00    	jne    803082 <free_block+0x148>
  802f89:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f8c:	8a 10                	mov    (%eax),%dl
  802f8e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f91:	8a 00                	mov    (%eax),%al
  802f93:	38 c2                	cmp    %al,%dl
  802f95:	0f 85 e7 00 00 00    	jne    803082 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  802f9b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f9e:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802fa1:	73 06                	jae    802fa9 <free_block+0x6f>
  802fa3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802fa6:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  802fa9:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802fad:	75 17                	jne    802fc6 <free_block+0x8c>
  802faf:	83 ec 04             	sub    $0x4,%esp
  802fb2:	68 73 44 80 00       	push   $0x804473
  802fb7:	68 83 00 00 00       	push   $0x83
  802fbc:	68 5b 44 80 00       	push   $0x80445b
  802fc1:	e8 65 da ff ff       	call   800a2b <_panic>
  802fc6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fc9:	8b 40 02             	mov    0x2(%eax),%eax
  802fcc:	85 c0                	test   %eax,%eax
  802fce:	74 11                	je     802fe1 <free_block+0xa7>
  802fd0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fd3:	8b 40 02             	mov    0x2(%eax),%eax
  802fd6:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802fd9:	8b 52 06             	mov    0x6(%edx),%edx
  802fdc:	89 50 06             	mov    %edx,0x6(%eax)
  802fdf:	eb 19                	jmp    802ffa <free_block+0xc0>
  802fe1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fe4:	8a 00                	mov    (%eax),%al
  802fe6:	0f b6 d0             	movzbl %al,%edx
  802fe9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fec:	8b 40 06             	mov    0x6(%eax),%eax
  802fef:	c1 e2 04             	shl    $0x4,%edx
  802ff2:	81 c2 64 50 80 00    	add    $0x805064,%edx
  802ff8:	89 02                	mov    %eax,(%edx)
  802ffa:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ffd:	8b 40 06             	mov    0x6(%eax),%eax
  803000:	85 c0                	test   %eax,%eax
  803002:	74 11                	je     803015 <free_block+0xdb>
  803004:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803007:	8b 40 06             	mov    0x6(%eax),%eax
  80300a:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80300d:	8b 52 02             	mov    0x2(%edx),%edx
  803010:	89 50 02             	mov    %edx,0x2(%eax)
  803013:	eb 19                	jmp    80302e <free_block+0xf4>
  803015:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803018:	8a 00                	mov    (%eax),%al
  80301a:	0f b6 d0             	movzbl %al,%edx
  80301d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803020:	8b 40 02             	mov    0x2(%eax),%eax
  803023:	c1 e2 04             	shl    $0x4,%edx
  803026:	81 c2 60 50 80 00    	add    $0x805060,%edx
  80302c:	89 02                	mov    %eax,(%edx)
  80302e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803031:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803038:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80303b:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803042:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803045:	8a 00                	mov    (%eax),%al
  803047:	0f b6 c0             	movzbl %al,%eax
  80304a:	89 c2                	mov    %eax,%edx
  80304c:	c1 e2 04             	shl    $0x4,%edx
  80304f:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  803055:	8b 12                	mov    (%edx),%edx
  803057:	4a                   	dec    %edx
  803058:	c1 e0 04             	shl    $0x4,%eax
  80305b:	05 6c 50 80 00       	add    $0x80506c,%eax
  803060:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  803062:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803065:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  803068:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80306b:	8a 00                	mov    (%eax),%al
  80306d:	8d 50 01             	lea    0x1(%eax),%edx
  803070:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803073:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  803075:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803078:	8a 00                	mov    (%eax),%al
  80307a:	3c 0b                	cmp    $0xb,%al
  80307c:	0f 86 d9 fe ff ff    	jbe    802f5b <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  803082:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803085:	8a 00                	mov    (%eax),%al
  803087:	3c 0b                	cmp    $0xb,%al
  803089:	76 1c                	jbe    8030a7 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  80308b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80308e:	83 c0 0a             	add    $0xa,%eax
  803091:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  803094:	83 ec 0c             	sub    $0xc,%esp
  803097:	ff 75 e0             	pushl  -0x20(%ebp)
  80309a:	e8 19 ed ff ff       	call   801db8 <delete_buddy_space>
  80309f:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  8030a2:	e9 af 00 00 00       	jmp    803156 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  8030a7:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8030ab:	75 17                	jne    8030c4 <free_block+0x18a>
  8030ad:	83 ec 04             	sub    $0x4,%esp
  8030b0:	68 38 44 80 00       	push   $0x804438
  8030b5:	68 8d 00 00 00       	push   $0x8d
  8030ba:	68 5b 44 80 00       	push   $0x80445b
  8030bf:	e8 67 d9 ff ff       	call   800a2b <_panic>
  8030c4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030c7:	8a 00                	mov    (%eax),%al
  8030c9:	0f b6 c0             	movzbl %al,%eax
  8030cc:	c1 e0 04             	shl    $0x4,%eax
  8030cf:	05 60 50 80 00       	add    $0x805060,%eax
  8030d4:	8b 10                	mov    (%eax),%edx
  8030d6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030d9:	89 50 02             	mov    %edx,0x2(%eax)
  8030dc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030df:	8b 40 02             	mov    0x2(%eax),%eax
  8030e2:	85 c0                	test   %eax,%eax
  8030e4:	74 1a                	je     803100 <free_block+0x1c6>
  8030e6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030e9:	8a 00                	mov    (%eax),%al
  8030eb:	0f b6 c0             	movzbl %al,%eax
  8030ee:	c1 e0 04             	shl    $0x4,%eax
  8030f1:	05 60 50 80 00       	add    $0x805060,%eax
  8030f6:	8b 00                	mov    (%eax),%eax
  8030f8:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8030fb:	89 50 06             	mov    %edx,0x6(%eax)
  8030fe:	eb 16                	jmp    803116 <free_block+0x1dc>
  803100:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803103:	8a 00                	mov    (%eax),%al
  803105:	0f b6 c0             	movzbl %al,%eax
  803108:	c1 e0 04             	shl    $0x4,%eax
  80310b:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  803111:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803114:	89 02                	mov    %eax,(%edx)
  803116:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803119:	8a 00                	mov    (%eax),%al
  80311b:	0f b6 c0             	movzbl %al,%eax
  80311e:	c1 e0 04             	shl    $0x4,%eax
  803121:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  803127:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80312a:	89 02                	mov    %eax,(%edx)
  80312c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80312f:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803136:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803139:	8a 00                	mov    (%eax),%al
  80313b:	0f b6 c0             	movzbl %al,%eax
  80313e:	89 c2                	mov    %eax,%edx
  803140:	c1 e2 04             	shl    $0x4,%edx
  803143:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  803149:	8b 12                	mov    (%edx),%edx
  80314b:	42                   	inc    %edx
  80314c:	c1 e0 04             	shl    $0x4,%eax
  80314f:	05 6c 50 80 00       	add    $0x80506c,%eax
  803154:	89 10                	mov    %edx,(%eax)
}
  803156:	90                   	nop
  803157:	c9                   	leave  
  803158:	c3                   	ret    

00803159 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  803159:	55                   	push   %ebp
  80315a:	89 e5                	mov    %esp,%ebp
  80315c:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if(va==NULL) return alloc_block(newSize);
  80315f:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803163:	75 13                	jne    803178 <realloc_block+0x1f>
  803165:	83 ec 0c             	sub    $0xc,%esp
  803168:	ff 75 0c             	pushl  0xc(%ebp)
  80316b:	e8 14 f9 ff ff       	call   802a84 <alloc_block>
  803170:	83 c4 10             	add    $0x10,%esp
  803173:	e9 a7 03 00 00       	jmp    80351f <realloc_block+0x3c6>
	if(newSize==0){
  803178:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80317c:	75 18                	jne    803196 <realloc_block+0x3d>
		free_block(va);
  80317e:	83 ec 0c             	sub    $0xc,%esp
  803181:	ff 75 08             	pushl  0x8(%ebp)
  803184:	e8 b1 fd ff ff       	call   802f3a <free_block>
  803189:	83 c4 10             	add    $0x10,%esp
		return NULL;
  80318c:	b8 00 00 00 00       	mov    $0x0,%eax
  803191:	e9 89 03 00 00       	jmp    80351f <realloc_block+0x3c6>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
  803196:	8b 45 08             	mov    0x8(%ebp),%eax
  803199:	83 e8 0a             	sub    $0xa,%eax
  80319c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
  80319f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8031a2:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 real_size= newSize+META_DATA_SIZE;
  8031a5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8031a8:	83 c0 0a             	add    $0xa,%eax
  8031ab:	89 45 dc             	mov    %eax,-0x24(%ebp)
	int needed_level=-1;
  8031ae:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  8031b5:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  8031bc:	eb 1e                	jmp    8031dc <realloc_block+0x83>
		if(BLOCK_SIZE(i)>=real_size){
  8031be:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031c1:	ba 01 00 00 00       	mov    $0x1,%edx
  8031c6:	88 c1                	mov    %al,%cl
  8031c8:	d3 e2                	shl    %cl,%edx
  8031ca:	89 d0                	mov    %edx,%eax
  8031cc:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8031cf:	72 08                	jb     8031d9 <realloc_block+0x80>
			needed_level=i;
  8031d1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031d4:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  8031d7:	eb 09                	jmp    8031e2 <realloc_block+0x89>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
	uint32 real_size= newSize+META_DATA_SIZE;
	int needed_level=-1;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  8031d9:	ff 45 f0             	incl   -0x10(%ebp)
  8031dc:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  8031e0:	7e dc                	jle    8031be <realloc_block+0x65>
		if(BLOCK_SIZE(i)>=real_size){
			needed_level=i;
			break;
		}
	}
	if(needed_level==-1) return NULL;
  8031e2:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  8031e6:	75 0a                	jne    8031f2 <realloc_block+0x99>
  8031e8:	b8 00 00 00 00       	mov    $0x0,%eax
  8031ed:	e9 2d 03 00 00       	jmp    80351f <realloc_block+0x3c6>
	if(needed_level<=cur->level){
  8031f2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8031f5:	8a 00                	mov    (%eax),%al
  8031f7:	0f b6 c0             	movzbl %al,%eax
  8031fa:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8031fd:	0f 8c 0b 01 00 00    	jl     80330e <realloc_block+0x1b5>
		while(cur->level>needed_level){
  803203:	e9 ed 00 00 00       	jmp    8032f5 <realloc_block+0x19c>
			uint32 baddress= (address^BLOCK_SIZE((cur->level-1)));
  803208:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80320b:	8a 00                	mov    (%eax),%al
  80320d:	0f b6 c0             	movzbl %al,%eax
  803210:	48                   	dec    %eax
  803211:	ba 01 00 00 00       	mov    $0x1,%edx
  803216:	88 c1                	mov    %al,%cl
  803218:	d3 e2                	shl    %cl,%edx
  80321a:	89 d0                	mov    %edx,%eax
  80321c:	33 45 e4             	xor    -0x1c(%ebp),%eax
  80321f:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)baddress;
  803222:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803225:	89 45 d4             	mov    %eax,-0x2c(%ebp)
			cur->level--;
  803228:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80322b:	8a 00                	mov    (%eax),%al
  80322d:	8d 50 ff             	lea    -0x1(%eax),%edx
  803230:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803233:	88 10                	mov    %dl,(%eax)
			buddy->level=cur->level;
  803235:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803238:	8a 10                	mov    (%eax),%dl
  80323a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80323d:	88 10                	mov    %dl,(%eax)
			buddy->is_free=1;
  80323f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803242:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
  803246:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  80324a:	75 17                	jne    803263 <realloc_block+0x10a>
  80324c:	83 ec 04             	sub    $0x4,%esp
  80324f:	68 38 44 80 00       	push   $0x804438
  803254:	68 b4 00 00 00       	push   $0xb4
  803259:	68 5b 44 80 00       	push   $0x80445b
  80325e:	e8 c8 d7 ff ff       	call   800a2b <_panic>
  803263:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803266:	8a 00                	mov    (%eax),%al
  803268:	0f b6 c0             	movzbl %al,%eax
  80326b:	c1 e0 04             	shl    $0x4,%eax
  80326e:	05 60 50 80 00       	add    $0x805060,%eax
  803273:	8b 10                	mov    (%eax),%edx
  803275:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803278:	89 50 02             	mov    %edx,0x2(%eax)
  80327b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80327e:	8b 40 02             	mov    0x2(%eax),%eax
  803281:	85 c0                	test   %eax,%eax
  803283:	74 1a                	je     80329f <realloc_block+0x146>
  803285:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803288:	8a 00                	mov    (%eax),%al
  80328a:	0f b6 c0             	movzbl %al,%eax
  80328d:	c1 e0 04             	shl    $0x4,%eax
  803290:	05 60 50 80 00       	add    $0x805060,%eax
  803295:	8b 00                	mov    (%eax),%eax
  803297:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  80329a:	89 50 06             	mov    %edx,0x6(%eax)
  80329d:	eb 16                	jmp    8032b5 <realloc_block+0x15c>
  80329f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8032a2:	8a 00                	mov    (%eax),%al
  8032a4:	0f b6 c0             	movzbl %al,%eax
  8032a7:	c1 e0 04             	shl    $0x4,%eax
  8032aa:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  8032b0:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8032b3:	89 02                	mov    %eax,(%edx)
  8032b5:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8032b8:	8a 00                	mov    (%eax),%al
  8032ba:	0f b6 c0             	movzbl %al,%eax
  8032bd:	c1 e0 04             	shl    $0x4,%eax
  8032c0:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  8032c6:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8032c9:	89 02                	mov    %eax,(%edx)
  8032cb:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8032ce:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8032d5:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8032d8:	8a 00                	mov    (%eax),%al
  8032da:	0f b6 c0             	movzbl %al,%eax
  8032dd:	89 c2                	mov    %eax,%edx
  8032df:	c1 e2 04             	shl    $0x4,%edx
  8032e2:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  8032e8:	8b 12                	mov    (%edx),%edx
  8032ea:	42                   	inc    %edx
  8032eb:	c1 e0 04             	shl    $0x4,%eax
  8032ee:	05 6c 50 80 00       	add    $0x80506c,%eax
  8032f3:	89 10                	mov    %edx,(%eax)
			break;
		}
	}
	if(needed_level==-1) return NULL;
	if(needed_level<=cur->level){
		while(cur->level>needed_level){
  8032f5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8032f8:	8a 00                	mov    (%eax),%al
  8032fa:	0f b6 c0             	movzbl %al,%eax
  8032fd:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803300:	0f 8f 02 ff ff ff    	jg     803208 <realloc_block+0xaf>
			cur->level--;
			buddy->level=cur->level;
			buddy->is_free=1;
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
		}
		return va;
  803306:	8b 45 08             	mov    0x8(%ebp),%eax
  803309:	e9 11 02 00 00       	jmp    80351f <realloc_block+0x3c6>
	}
	uint32 check_address=address;
  80330e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803311:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int check_level=cur->level;
  803314:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803317:	8a 00                	mov    (%eax),%al
  803319:	0f b6 c0             	movzbl %al,%eax
  80331c:	89 45 e8             	mov    %eax,-0x18(%ebp)
	while(check_level<needed_level){
  80331f:	eb 42                	jmp    803363 <realloc_block+0x20a>
		uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  803321:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803324:	ba 01 00 00 00       	mov    $0x1,%edx
  803329:	88 c1                	mov    %al,%cl
  80332b:	d3 e2                	shl    %cl,%edx
  80332d:	89 d0                	mov    %edx,%eax
  80332f:	33 45 ec             	xor    -0x14(%ebp),%eax
  803332:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  803335:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803338:	89 45 cc             	mov    %eax,-0x34(%ebp)
		if(buddy->is_free==1 && buddy->level==check_level){
  80333b:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80333e:	8a 40 01             	mov    0x1(%eax),%al
  803341:	3c 01                	cmp    $0x1,%al
  803343:	75 26                	jne    80336b <realloc_block+0x212>
  803345:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803348:	8a 00                	mov    (%eax),%al
  80334a:	0f b6 c0             	movzbl %al,%eax
  80334d:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  803350:	75 19                	jne    80336b <realloc_block+0x212>
			if(buddy_address<check_address) check_address=buddy_address;
  803352:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803355:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  803358:	73 06                	jae    803360 <realloc_block+0x207>
  80335a:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80335d:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  803360:	ff 45 e8             	incl   -0x18(%ebp)
		}
		return va;
	}
	uint32 check_address=address;
	int check_level=cur->level;
	while(check_level<needed_level){
  803363:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803366:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803369:	7c b6                	jl     803321 <realloc_block+0x1c8>
			check_level++;
		}
		else break;

	}
	if(check_level==needed_level){
  80336b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80336e:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803371:	0f 85 56 01 00 00    	jne    8034cd <realloc_block+0x374>
		check_address=address;
  803377:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80337a:	89 45 ec             	mov    %eax,-0x14(%ebp)
		check_level=cur->level;
  80337d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803380:	8a 00                	mov    (%eax),%al
  803382:	0f b6 c0             	movzbl %al,%eax
  803385:	89 45 e8             	mov    %eax,-0x18(%ebp)
		while(check_level<needed_level){
  803388:	e9 e4 00 00 00       	jmp    803471 <realloc_block+0x318>
			uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  80338d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803390:	ba 01 00 00 00       	mov    $0x1,%edx
  803395:	88 c1                	mov    %al,%cl
  803397:	d3 e2                	shl    %cl,%edx
  803399:	89 d0                	mov    %edx,%eax
  80339b:	33 45 ec             	xor    -0x14(%ebp),%eax
  80339e:	89 45 c8             	mov    %eax,-0x38(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  8033a1:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8033a4:	89 45 c4             	mov    %eax,-0x3c(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  8033a7:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  8033ab:	75 17                	jne    8033c4 <realloc_block+0x26b>
  8033ad:	83 ec 04             	sub    $0x4,%esp
  8033b0:	68 73 44 80 00       	push   $0x804473
  8033b5:	68 ca 00 00 00       	push   $0xca
  8033ba:	68 5b 44 80 00       	push   $0x80445b
  8033bf:	e8 67 d6 ff ff       	call   800a2b <_panic>
  8033c4:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8033c7:	8b 40 02             	mov    0x2(%eax),%eax
  8033ca:	85 c0                	test   %eax,%eax
  8033cc:	74 11                	je     8033df <realloc_block+0x286>
  8033ce:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8033d1:	8b 40 02             	mov    0x2(%eax),%eax
  8033d4:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  8033d7:	8b 52 06             	mov    0x6(%edx),%edx
  8033da:	89 50 06             	mov    %edx,0x6(%eax)
  8033dd:	eb 19                	jmp    8033f8 <realloc_block+0x29f>
  8033df:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8033e2:	8a 00                	mov    (%eax),%al
  8033e4:	0f b6 d0             	movzbl %al,%edx
  8033e7:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8033ea:	8b 40 06             	mov    0x6(%eax),%eax
  8033ed:	c1 e2 04             	shl    $0x4,%edx
  8033f0:	81 c2 64 50 80 00    	add    $0x805064,%edx
  8033f6:	89 02                	mov    %eax,(%edx)
  8033f8:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8033fb:	8b 40 06             	mov    0x6(%eax),%eax
  8033fe:	85 c0                	test   %eax,%eax
  803400:	74 11                	je     803413 <realloc_block+0x2ba>
  803402:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803405:	8b 40 06             	mov    0x6(%eax),%eax
  803408:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  80340b:	8b 52 02             	mov    0x2(%edx),%edx
  80340e:	89 50 02             	mov    %edx,0x2(%eax)
  803411:	eb 19                	jmp    80342c <realloc_block+0x2d3>
  803413:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803416:	8a 00                	mov    (%eax),%al
  803418:	0f b6 d0             	movzbl %al,%edx
  80341b:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80341e:	8b 40 02             	mov    0x2(%eax),%eax
  803421:	c1 e2 04             	shl    $0x4,%edx
  803424:	81 c2 60 50 80 00    	add    $0x805060,%edx
  80342a:	89 02                	mov    %eax,(%edx)
  80342c:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80342f:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803436:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803439:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803440:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803443:	8a 00                	mov    (%eax),%al
  803445:	0f b6 c0             	movzbl %al,%eax
  803448:	89 c2                	mov    %eax,%edx
  80344a:	c1 e2 04             	shl    $0x4,%edx
  80344d:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  803453:	8b 12                	mov    (%edx),%edx
  803455:	4a                   	dec    %edx
  803456:	c1 e0 04             	shl    $0x4,%eax
  803459:	05 6c 50 80 00       	add    $0x80506c,%eax
  80345e:	89 10                	mov    %edx,(%eax)
			if(buddy_address<check_address) check_address=buddy_address;
  803460:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803463:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  803466:	73 06                	jae    80346e <realloc_block+0x315>
  803468:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80346b:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  80346e:	ff 45 e8             	incl   -0x18(%ebp)

	}
	if(check_level==needed_level){
		check_address=address;
		check_level=cur->level;
		while(check_level<needed_level){
  803471:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803474:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803477:	0f 8c 10 ff ff ff    	jl     80338d <realloc_block+0x234>
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
			if(buddy_address<check_address) check_address=buddy_address;
			check_level++;
		}
		void *ret_address= (void *)(check_address+META_DATA_SIZE);
  80347d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803480:	83 c0 0a             	add    $0xa,%eax
  803483:	89 45 c0             	mov    %eax,-0x40(%ebp)
		if(va!=ret_address) memmove(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  803486:	8b 45 08             	mov    0x8(%ebp),%eax
  803489:	3b 45 c0             	cmp    -0x40(%ebp),%eax
  80348c:	74 23                	je     8034b1 <realloc_block+0x358>
  80348e:	83 ec 0c             	sub    $0xc,%esp
  803491:	ff 75 08             	pushl  0x8(%ebp)
  803494:	e8 bb f5 ff ff       	call   802a54 <get_block_size>
  803499:	83 c4 10             	add    $0x10,%esp
  80349c:	83 e8 0a             	sub    $0xa,%eax
  80349f:	83 ec 04             	sub    $0x4,%esp
  8034a2:	50                   	push   %eax
  8034a3:	ff 75 08             	pushl  0x8(%ebp)
  8034a6:	ff 75 c0             	pushl  -0x40(%ebp)
  8034a9:	e8 2d e2 ff ff       	call   8016db <memmove>
  8034ae:	83 c4 10             	add    $0x10,%esp
		struct BlockMetaData *final = (struct BlockMetaData *) check_address;
  8034b1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8034b4:	89 45 bc             	mov    %eax,-0x44(%ebp)
		final->level=needed_level;
  8034b7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8034ba:	88 c2                	mov    %al,%dl
  8034bc:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8034bf:	88 10                	mov    %dl,(%eax)
		final->is_free=0;
  8034c1:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8034c4:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		return ret_address;
  8034c8:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8034cb:	eb 52                	jmp    80351f <realloc_block+0x3c6>
	}
	void *ret_address=alloc_block(newSize);
  8034cd:	83 ec 0c             	sub    $0xc,%esp
  8034d0:	ff 75 0c             	pushl  0xc(%ebp)
  8034d3:	e8 ac f5 ff ff       	call   802a84 <alloc_block>
  8034d8:	83 c4 10             	add    $0x10,%esp
  8034db:	89 45 b8             	mov    %eax,-0x48(%ebp)
	if(ret_address!=NULL){
  8034de:	83 7d b8 00          	cmpl   $0x0,-0x48(%ebp)
  8034e2:	74 36                	je     80351a <realloc_block+0x3c1>
		memcpy(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  8034e4:	83 ec 0c             	sub    $0xc,%esp
  8034e7:	ff 75 08             	pushl  0x8(%ebp)
  8034ea:	e8 65 f5 ff ff       	call   802a54 <get_block_size>
  8034ef:	83 c4 10             	add    $0x10,%esp
  8034f2:	83 e8 0a             	sub    $0xa,%eax
  8034f5:	83 ec 04             	sub    $0x4,%esp
  8034f8:	50                   	push   %eax
  8034f9:	ff 75 08             	pushl  0x8(%ebp)
  8034fc:	ff 75 b8             	pushl  -0x48(%ebp)
  8034ff:	e8 5f e1 ff ff       	call   801663 <memcpy>
  803504:	83 c4 10             	add    $0x10,%esp
		free_block(va);
  803507:	83 ec 0c             	sub    $0xc,%esp
  80350a:	ff 75 08             	pushl  0x8(%ebp)
  80350d:	e8 28 fa ff ff       	call   802f3a <free_block>
  803512:	83 c4 10             	add    $0x10,%esp
		return ret_address;
  803515:	8b 45 b8             	mov    -0x48(%ebp),%eax
  803518:	eb 05                	jmp    80351f <realloc_block+0x3c6>
	}
	return NULL;
  80351a:	b8 00 00 00 00       	mov    $0x0,%eax

}
  80351f:	c9                   	leave  
  803520:	c3                   	ret    

00803521 <ipc_create_data_message>:


/********************/
/*User IPC Functions*/
/********************/
int ipc_create_data_message(uint8 *data, uint16 length, struct Message* msg){
  803521:	55                   	push   %ebp
  803522:	89 e5                	mov    %esp,%ebp
  803524:	83 ec 14             	sub    $0x14,%esp
  803527:	8b 45 0c             	mov    0xc(%ebp),%eax
  80352a:	66 89 45 ec          	mov    %ax,-0x14(%ebp)
    int i = 0;
  80352e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
    if (msg==NULL || data==NULL || length==0 ||length>MSG_MAX_SIZE ) {
  803535:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  803539:	74 15                	je     803550 <ipc_create_data_message+0x2f>
  80353b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80353f:	74 0f                	je     803550 <ipc_create_data_message+0x2f>
  803541:	66 83 7d ec 00       	cmpw   $0x0,-0x14(%ebp)
  803546:	74 08                	je     803550 <ipc_create_data_message+0x2f>
  803548:	66 81 7d ec 80 00    	cmpw   $0x80,-0x14(%ebp)
  80354e:	76 07                	jbe    803557 <ipc_create_data_message+0x36>
        return E_MB_INV_MSG;
  803550:	b8 f7 ff ff ff       	mov    $0xfffffff7,%eax
  803555:	eb 3e                	jmp    803595 <ipc_create_data_message+0x74>
    }
    msg->type = MSG_DATA;
  803557:	8b 45 10             	mov    0x10(%ebp),%eax
  80355a:	c6 40 08 01          	movb   $0x1,0x8(%eax)
    while(i<length){
  80355e:	eb 1a                	jmp    80357a <ipc_create_data_message+0x59>
        msg->data[i] = data[i];
  803560:	8b 55 fc             	mov    -0x4(%ebp),%edx
  803563:	8b 45 08             	mov    0x8(%ebp),%eax
  803566:	01 d0                	add    %edx,%eax
  803568:	8a 00                	mov    (%eax),%al
  80356a:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80356d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  803570:	01 ca                	add    %ecx,%edx
  803572:	83 c2 09             	add    $0x9,%edx
  803575:	88 02                	mov    %al,(%edx)
        i++;
  803577:	ff 45 fc             	incl   -0x4(%ebp)
    int i = 0;
    if (msg==NULL || data==NULL || length==0 ||length>MSG_MAX_SIZE ) {
        return E_MB_INV_MSG;
    }
    msg->type = MSG_DATA;
    while(i<length){
  80357a:	0f b7 45 ec          	movzwl -0x14(%ebp),%eax
  80357e:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  803581:	7f dd                	jg     803560 <ipc_create_data_message+0x3f>
        msg->data[i] = data[i];
        i++;
    }
    msg->length = length;
  803583:	8b 55 10             	mov    0x10(%ebp),%edx
  803586:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803589:	66 89 82 89 00 00 00 	mov    %ax,0x89(%edx)
    return 0;
  803590:	b8 00 00 00 00       	mov    $0x0,%eax
}
  803595:	c9                   	leave  
  803596:	c3                   	ret    

00803597 <ipc_send>:

int ipc_send(uint32 destMailboxHandle,struct Message *msg){
  803597:	55                   	push   %ebp
  803598:	89 e5                	mov    %esp,%ebp
  80359a:	53                   	push   %ebx
  80359b:	83 ec 04             	sub    $0x4,%esp
    if(msg==NULL || msg->length>MSG_MAX_SIZE || msg->senderID != sys_getenvid()){
  80359e:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8035a2:	74 1e                	je     8035c2 <ipc_send+0x2b>
  8035a4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8035a7:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  8035ae:	66 3d 80 00          	cmp    $0x80,%ax
  8035b2:	77 0e                	ja     8035c2 <ipc_send+0x2b>
  8035b4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8035b7:	8b 18                	mov    (%eax),%ebx
  8035b9:	e8 67 f1 ff ff       	call   802725 <sys_getenvid>
  8035be:	39 c3                	cmp    %eax,%ebx
  8035c0:	74 07                	je     8035c9 <ipc_send+0x32>
        return E_MB_OPER_FAILED;
  8035c2:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  8035c7:	eb 2e                	jmp    8035f7 <ipc_send+0x60>
    }
    if(sys_ipc_send(destMailboxHandle, msg) != 0){
  8035c9:	83 ec 08             	sub    $0x8,%esp
  8035cc:	ff 75 0c             	pushl  0xc(%ebp)
  8035cf:	ff 75 08             	pushl  0x8(%ebp)
  8035d2:	e8 ec 02 00 00       	call   8038c3 <sys_ipc_send>
  8035d7:	83 c4 10             	add    $0x10,%esp
  8035da:	85 c0                	test   %eax,%eax
  8035dc:	74 14                	je     8035f2 <ipc_send+0x5b>
        panic("Error");
  8035de:	83 ec 04             	sub    $0x4,%esp
  8035e1:	68 94 44 80 00       	push   $0x804494
  8035e6:	6a 22                	push   $0x22
  8035e8:	68 9a 44 80 00       	push   $0x80449a
  8035ed:	e8 39 d4 ff ff       	call   800a2b <_panic>
    }
    return 0;
  8035f2:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8035f7:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8035fa:	c9                   	leave  
  8035fb:	c3                   	ret    

008035fc <ipc_receive>:

int ipc_receive(uint32 srcMailboxHandle,struct Message *msg){
  8035fc:	55                   	push   %ebp
  8035fd:	89 e5                	mov    %esp,%ebp
  8035ff:	53                   	push   %ebx
  803600:	83 ec 04             	sub    $0x4,%esp
    if(msg==NULL || msg->length>MSG_MAX_SIZE || (msg->receiverID != sys_getenvid() && msg->receiverID != UINT_MAX)){
  803603:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  803607:	74 2a                	je     803633 <ipc_receive+0x37>
  803609:	8b 45 0c             	mov    0xc(%ebp),%eax
  80360c:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  803613:	66 3d 80 00          	cmp    $0x80,%ax
  803617:	77 1a                	ja     803633 <ipc_receive+0x37>
  803619:	8b 45 0c             	mov    0xc(%ebp),%eax
  80361c:	8b 58 04             	mov    0x4(%eax),%ebx
  80361f:	e8 01 f1 ff ff       	call   802725 <sys_getenvid>
  803624:	39 c3                	cmp    %eax,%ebx
  803626:	74 12                	je     80363a <ipc_receive+0x3e>
  803628:	8b 45 0c             	mov    0xc(%ebp),%eax
  80362b:	8b 40 04             	mov    0x4(%eax),%eax
  80362e:	83 f8 ff             	cmp    $0xffffffff,%eax
  803631:	74 07                	je     80363a <ipc_receive+0x3e>
    return E_MB_OPER_FAILED;
  803633:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  803638:	eb 2e                	jmp    803668 <ipc_receive+0x6c>
     }
     if(sys_ipc_receive(srcMailboxHandle,msg)!=0){
  80363a:	83 ec 08             	sub    $0x8,%esp
  80363d:	ff 75 0c             	pushl  0xc(%ebp)
  803640:	ff 75 08             	pushl  0x8(%ebp)
  803643:	e8 9d 02 00 00       	call   8038e5 <sys_ipc_receive>
  803648:	83 c4 10             	add    $0x10,%esp
  80364b:	85 c0                	test   %eax,%eax
  80364d:	74 14                	je     803663 <ipc_receive+0x67>
    panic("Error");
  80364f:	83 ec 04             	sub    $0x4,%esp
  803652:	68 94 44 80 00       	push   $0x804494
  803657:	6a 2c                	push   $0x2c
  803659:	68 9a 44 80 00       	push   $0x80449a
  80365e:	e8 c8 d3 ff ff       	call   800a2b <_panic>
     }
    return 0;
  803663:	b8 00 00 00 00       	mov    $0x0,%eax

}
  803668:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80366b:	c9                   	leave  
  80366c:	c3                   	ret    

0080366d <ipc_broadcast>:

int ipc_broadcast(uint32 destMailboxHandle, struct Message *msg)
{
  80366d:	55                   	push   %ebp
  80366e:	89 e5                	mov    %esp,%ebp
  803670:	53                   	push   %ebx
  803671:	83 ec 14             	sub    $0x14,%esp
  int ret;

  if (msg == NULL || msg->senderID != sys_getenvid() || msg->receiverID != UINT_MAX)
  803674:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  803678:	74 19                	je     803693 <ipc_broadcast+0x26>
  80367a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80367d:	8b 18                	mov    (%eax),%ebx
  80367f:	e8 a1 f0 ff ff       	call   802725 <sys_getenvid>
  803684:	39 c3                	cmp    %eax,%ebx
  803686:	75 0b                	jne    803693 <ipc_broadcast+0x26>
  803688:	8b 45 0c             	mov    0xc(%ebp),%eax
  80368b:	8b 40 04             	mov    0x4(%eax),%eax
  80368e:	83 f8 ff             	cmp    $0xffffffff,%eax
  803691:	74 07                	je     80369a <ipc_broadcast+0x2d>
    return E_MB_OPER_FAILED;
  803693:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  803698:	eb 56                	jmp    8036f0 <ipc_broadcast+0x83>

  if (msg->type == MSG_DATA && (msg->length == 0 || msg->length > MSG_MAX_SIZE))
  80369a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80369d:	8a 40 08             	mov    0x8(%eax),%al
  8036a0:	3c 01                	cmp    $0x1,%al
  8036a2:	75 26                	jne    8036ca <ipc_broadcast+0x5d>
  8036a4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8036a7:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  8036ae:	66 85 c0             	test   %ax,%ax
  8036b1:	74 10                	je     8036c3 <ipc_broadcast+0x56>
  8036b3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8036b6:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  8036bd:	66 3d 80 00          	cmp    $0x80,%ax
  8036c1:	76 07                	jbe    8036ca <ipc_broadcast+0x5d>
    return E_MB_OPER_FAILED;
  8036c3:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  8036c8:	eb 26                	jmp    8036f0 <ipc_broadcast+0x83>

  ret = sys_ipc_broadcast(destMailboxHandle, msg);
  8036ca:	83 ec 08             	sub    $0x8,%esp
  8036cd:	ff 75 0c             	pushl  0xc(%ebp)
  8036d0:	ff 75 08             	pushl  0x8(%ebp)
  8036d3:	e8 2f 02 00 00       	call   803907 <sys_ipc_broadcast>
  8036d8:	83 c4 10             	add    $0x10,%esp
  8036db:	89 45 f4             	mov    %eax,-0xc(%ebp)
  if (ret < 0)
  8036de:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8036e2:	79 07                	jns    8036eb <ipc_broadcast+0x7e>
    return E_MB_OPER_FAILED;
  8036e4:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  8036e9:	eb 05                	jmp    8036f0 <ipc_broadcast+0x83>

  return 0;
  8036eb:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8036f0:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8036f3:	c9                   	leave  
  8036f4:	c3                   	ret    

008036f5 <ipc_create_mailbox>:

/******************************************************************************/
int ipc_create_mailbox(char *mailboxName)
{
  8036f5:	55                   	push   %ebp
  8036f6:	89 e5                	mov    %esp,%ebp
  8036f8:	83 ec 18             	sub    $0x18,%esp
  int ret;

  /* 1. If env list of handles is full, print error and fail. */
  if (LIST_SIZE(&(myEnv->mailboxHandles.mailbox_handles_list)) == MB_MAX_HANDLES)
  8036fb:	a1 20 50 80 00       	mov    0x805020,%eax
  803700:	8b 80 60 11 00 00    	mov    0x1160(%eax),%eax
  803706:	83 f8 20             	cmp    $0x20,%eax
  803709:	75 22                	jne    80372d <ipc_create_mailbox+0x38>
  {
    cprintf_colored(TEXT_ERROR_CLR, "[%d] run out of mailbox handles! can't create more\n", myEnv->env_id);
  80370b:	a1 20 50 80 00       	mov    0x805020,%eax
  803710:	8b 40 08             	mov    0x8(%eax),%eax
  803713:	83 ec 04             	sub    $0x4,%esp
  803716:	50                   	push   %eax
  803717:	68 a4 44 80 00       	push   $0x8044a4
  80371c:	6a 7c                	push   $0x7c
  80371e:	e8 03 d6 ff ff       	call   800d26 <cprintf_colored>
  803723:	83 c4 10             	add    $0x10,%esp
    return E_MB_OPER_FAILED;
  803726:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  80372b:	eb 21                	jmp    80374e <ipc_create_mailbox+0x59>
  }

  /* 2. Call sys_ipc_create_mailbox(). */
  ret = sys_ipc_create_mailbox(mailboxName);
  80372d:	83 ec 0c             	sub    $0xc,%esp
  803730:	ff 75 08             	pushl  0x8(%ebp)
  803733:	e8 4a 01 00 00       	call   803882 <sys_ipc_create_mailbox>
  803738:	83 c4 10             	add    $0x10,%esp
  80373b:	89 45 f4             	mov    %eax,-0xc(%ebp)

  /* 3. Negative -> failure; otherwise ret IS the mailbox handle. */
  if (ret < 0)
  80373e:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  803742:	79 07                	jns    80374b <ipc_create_mailbox+0x56>
    return E_MB_OPER_FAILED;
  803744:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  803749:	eb 03                	jmp    80374e <ipc_create_mailbox+0x59>
  return ret;
  80374b:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  80374e:	c9                   	leave  
  80374f:	c3                   	ret    

00803750 <ipc_delete_mailbox>:

int ipc_delete_mailbox(uint32 mailboxHandle)
{
  803750:	55                   	push   %ebp
  803751:	89 e5                	mov    %esp,%ebp
  803753:	83 ec 18             	sub    $0x18,%esp
  int ret = sys_ipc_delete_mailbox(mailboxHandle);
  803756:	83 ec 0c             	sub    $0xc,%esp
  803759:	ff 75 08             	pushl  0x8(%ebp)
  80375c:	e8 42 01 00 00       	call   8038a3 <sys_ipc_delete_mailbox>
  803761:	83 c4 10             	add    $0x10,%esp
  803764:	89 45 f4             	mov    %eax,-0xc(%ebp)

  if (ret < 0)
  803767:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80376b:	79 07                	jns    803774 <ipc_delete_mailbox+0x24>
    return E_MB_OPER_FAILED;
  80376d:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  803772:	eb 05                	jmp    803779 <ipc_delete_mailbox+0x29>
  return 0;
  803774:	b8 00 00 00 00       	mov    $0x0,%eax
}
  803779:	c9                   	leave  
  80377a:	c3                   	ret    

0080377b <ipc_connect>:

int ipc_connect(uint32 ownerID, char *mailboxName, uint8 connectType)
{
  80377b:	55                   	push   %ebp
  80377c:	89 e5                	mov    %esp,%ebp
  80377e:	83 ec 28             	sub    $0x28,%esp
  803781:	8b 45 10             	mov    0x10(%ebp),%eax
  803784:	88 45 e4             	mov    %al,-0x1c(%ebp)
  int ret;

  /* 1. The owner cannot connect to its own mailbox. */
  if (connectType == MB_OWNER)
  803787:	80 7d e4 01          	cmpb   $0x1,-0x1c(%ebp)
  80378b:	75 22                	jne    8037af <ipc_connect+0x34>
  {
    cprintf_colored(TEXT_ERROR_CLR, "[%d] is already the owner of %s mailbox! can't connect to it\n", myEnv->env_id, mailboxName);
  80378d:	a1 20 50 80 00       	mov    0x805020,%eax
  803792:	8b 40 08             	mov    0x8(%eax),%eax
  803795:	ff 75 0c             	pushl  0xc(%ebp)
  803798:	50                   	push   %eax
  803799:	68 d8 44 80 00       	push   $0x8044d8
  80379e:	6a 7c                	push   $0x7c
  8037a0:	e8 81 d5 ff ff       	call   800d26 <cprintf_colored>
  8037a5:	83 c4 10             	add    $0x10,%esp
    return E_MB_OPER_FAILED;
  8037a8:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  8037ad:	eb 5b                	jmp    80380a <ipc_connect+0x8f>
  }

  /* 2. If env list of handles is full, print error and fail. */
  if (LIST_SIZE(&(myEnv->mailboxHandles.mailbox_handles_list)) == MB_MAX_HANDLES)
  8037af:	a1 20 50 80 00       	mov    0x805020,%eax
  8037b4:	8b 80 60 11 00 00    	mov    0x1160(%eax),%eax
  8037ba:	83 f8 20             	cmp    $0x20,%eax
  8037bd:	75 22                	jne    8037e1 <ipc_connect+0x66>
  {
    cprintf_colored(TEXT_ERROR_CLR, "[%d] run out of mailbox handles! can't connect more\n", myEnv->env_id);
  8037bf:	a1 20 50 80 00       	mov    0x805020,%eax
  8037c4:	8b 40 08             	mov    0x8(%eax),%eax
  8037c7:	83 ec 04             	sub    $0x4,%esp
  8037ca:	50                   	push   %eax
  8037cb:	68 18 45 80 00       	push   $0x804518
  8037d0:	6a 7c                	push   $0x7c
  8037d2:	e8 4f d5 ff ff       	call   800d26 <cprintf_colored>
  8037d7:	83 c4 10             	add    $0x10,%esp
    return E_MB_OPER_FAILED;
  8037da:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  8037df:	eb 29                	jmp    80380a <ipc_connect+0x8f>
  }

  /* 3. Call sys_ipc_connect(). */
  ret = sys_ipc_connect(ownerID, mailboxName, connectType);
  8037e1:	0f b6 45 e4          	movzbl -0x1c(%ebp),%eax
  8037e5:	83 ec 04             	sub    $0x4,%esp
  8037e8:	50                   	push   %eax
  8037e9:	ff 75 0c             	pushl  0xc(%ebp)
  8037ec:	ff 75 08             	pushl  0x8(%ebp)
  8037ef:	e8 43 00 00 00       	call   803837 <sys_ipc_connect>
  8037f4:	83 c4 10             	add    $0x10,%esp
  8037f7:	89 45 f4             	mov    %eax,-0xc(%ebp)

  /* 4. Negative -> failure; otherwise ret IS the mailbox handle. */
  if (ret < 0)
  8037fa:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8037fe:	79 07                	jns    803807 <ipc_connect+0x8c>
    return E_MB_OPER_FAILED;
  803800:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  803805:	eb 03                	jmp    80380a <ipc_connect+0x8f>
  return ret;
  803807:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  80380a:	c9                   	leave  
  80380b:	c3                   	ret    

0080380c <ipc_disconnect>:

int ipc_disconnect(uint32 mailboxHandle)
{
  80380c:	55                   	push   %ebp
  80380d:	89 e5                	mov    %esp,%ebp
  80380f:	83 ec 18             	sub    $0x18,%esp
  int ret = sys_ipc_disconnect(mailboxHandle);
  803812:	83 ec 0c             	sub    $0xc,%esp
  803815:	ff 75 08             	pushl  0x8(%ebp)
  803818:	e8 45 00 00 00       	call   803862 <sys_ipc_disconnect>
  80381d:	83 c4 10             	add    $0x10,%esp
  803820:	89 45 f4             	mov    %eax,-0xc(%ebp)

  if (ret < 0)
  803823:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  803827:	79 07                	jns    803830 <ipc_disconnect+0x24>
    return E_MB_OPER_FAILED;
  803829:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  80382e:	eb 05                	jmp    803835 <ipc_disconnect+0x29>
  return 0;
  803830:	b8 00 00 00 00       	mov    $0x0,%eax
}
  803835:	c9                   	leave  
  803836:	c3                   	ret    

00803837 <sys_ipc_connect>:

/***********************/
/*User IPC System Calls*/
/***********************/
int sys_ipc_connect(uint32 ownerID, char *mailboxName, uint8 type)
{
  803837:	55                   	push   %ebp
  803838:	89 e5                	mov    %esp,%ebp
  80383a:	83 ec 18             	sub    $0x18,%esp
  80383d:	8b 45 10             	mov    0x10(%ebp),%eax
  803840:	88 45 f4             	mov    %al,-0xc(%ebp)
  return syscall(SYS_ipc_connect, ownerID, (uint32)mailboxName, (uint32)type, 0, 0);
  803843:	0f b6 55 f4          	movzbl -0xc(%ebp),%edx
  803847:	8b 45 0c             	mov    0xc(%ebp),%eax
  80384a:	83 ec 08             	sub    $0x8,%esp
  80384d:	6a 00                	push   $0x0
  80384f:	6a 00                	push   $0x0
  803851:	52                   	push   %edx
  803852:	50                   	push   %eax
  803853:	ff 75 08             	pushl  0x8(%ebp)
  803856:	6a 2c                	push   $0x2c
  803858:	e8 fa eb ff ff       	call   802457 <syscall>
  80385d:	83 c4 20             	add    $0x20,%esp
}
  803860:	c9                   	leave  
  803861:	c3                   	ret    

00803862 <sys_ipc_disconnect>:
int sys_ipc_disconnect(uint32 mailboxHandle)
{
  803862:	55                   	push   %ebp
  803863:	89 e5                	mov    %esp,%ebp
  803865:	83 ec 08             	sub    $0x8,%esp
  return syscall(SYS_ipc_disconnect, mailboxHandle, 0, 0, 0, 0);
  803868:	83 ec 08             	sub    $0x8,%esp
  80386b:	6a 00                	push   $0x0
  80386d:	6a 00                	push   $0x0
  80386f:	6a 00                	push   $0x0
  803871:	6a 00                	push   $0x0
  803873:	ff 75 08             	pushl  0x8(%ebp)
  803876:	6a 2d                	push   $0x2d
  803878:	e8 da eb ff ff       	call   802457 <syscall>
  80387d:	83 c4 20             	add    $0x20,%esp
}
  803880:	c9                   	leave  
  803881:	c3                   	ret    

00803882 <sys_ipc_create_mailbox>:
int sys_ipc_create_mailbox(char *mailboxName)
{
  803882:	55                   	push   %ebp
  803883:	89 e5                	mov    %esp,%ebp
  803885:	83 ec 08             	sub    $0x8,%esp
  return syscall(SYS_ipc_create_mailbox, (uint32)mailboxName, 0, 0, 0, 0);
  803888:	8b 45 08             	mov    0x8(%ebp),%eax
  80388b:	83 ec 08             	sub    $0x8,%esp
  80388e:	6a 00                	push   $0x0
  803890:	6a 00                	push   $0x0
  803892:	6a 00                	push   $0x0
  803894:	6a 00                	push   $0x0
  803896:	50                   	push   %eax
  803897:	6a 2e                	push   $0x2e
  803899:	e8 b9 eb ff ff       	call   802457 <syscall>
  80389e:	83 c4 20             	add    $0x20,%esp
}
  8038a1:	c9                   	leave  
  8038a2:	c3                   	ret    

008038a3 <sys_ipc_delete_mailbox>:
int sys_ipc_delete_mailbox(uint32 mailboxHandle)
{
  8038a3:	55                   	push   %ebp
  8038a4:	89 e5                	mov    %esp,%ebp
  8038a6:	83 ec 08             	sub    $0x8,%esp
  return syscall(SYS_ipc_delete_mailbox, mailboxHandle, 0, 0, 0, 0);
  8038a9:	83 ec 08             	sub    $0x8,%esp
  8038ac:	6a 00                	push   $0x0
  8038ae:	6a 00                	push   $0x0
  8038b0:	6a 00                	push   $0x0
  8038b2:	6a 00                	push   $0x0
  8038b4:	ff 75 08             	pushl  0x8(%ebp)
  8038b7:	6a 2f                	push   $0x2f
  8038b9:	e8 99 eb ff ff       	call   802457 <syscall>
  8038be:	83 c4 20             	add    $0x20,%esp
}
  8038c1:	c9                   	leave  
  8038c2:	c3                   	ret    

008038c3 <sys_ipc_send>:
int sys_ipc_send(uint32 destMailboxHandle, struct Message *msg)
{
  8038c3:	55                   	push   %ebp
  8038c4:	89 e5                	mov    %esp,%ebp
  8038c6:	83 ec 08             	sub    $0x8,%esp
  return syscall(SYS_ipc_send, destMailboxHandle, (uint32)msg, 0, 0, 0);
  8038c9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8038cc:	83 ec 08             	sub    $0x8,%esp
  8038cf:	6a 00                	push   $0x0
  8038d1:	6a 00                	push   $0x0
  8038d3:	6a 00                	push   $0x0
  8038d5:	50                   	push   %eax
  8038d6:	ff 75 08             	pushl  0x8(%ebp)
  8038d9:	6a 30                	push   $0x30
  8038db:	e8 77 eb ff ff       	call   802457 <syscall>
  8038e0:	83 c4 20             	add    $0x20,%esp
}
  8038e3:	c9                   	leave  
  8038e4:	c3                   	ret    

008038e5 <sys_ipc_receive>:
int sys_ipc_receive(uint32 srcMailboxHandle, struct Message *msg)
{
  8038e5:	55                   	push   %ebp
  8038e6:	89 e5                	mov    %esp,%ebp
  8038e8:	83 ec 08             	sub    $0x8,%esp
  return syscall(SYS_ipc_receive, srcMailboxHandle, (uint32)msg, 0, 0, 0);
  8038eb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8038ee:	83 ec 08             	sub    $0x8,%esp
  8038f1:	6a 00                	push   $0x0
  8038f3:	6a 00                	push   $0x0
  8038f5:	6a 00                	push   $0x0
  8038f7:	50                   	push   %eax
  8038f8:	ff 75 08             	pushl  0x8(%ebp)
  8038fb:	6a 31                	push   $0x31
  8038fd:	e8 55 eb ff ff       	call   802457 <syscall>
  803902:	83 c4 20             	add    $0x20,%esp
}
  803905:	c9                   	leave  
  803906:	c3                   	ret    

00803907 <sys_ipc_broadcast>:
int sys_ipc_broadcast(uint32 destMailboxHandle, struct Message *msg)
{
  803907:	55                   	push   %ebp
  803908:	89 e5                	mov    %esp,%ebp
  80390a:	83 ec 08             	sub    $0x8,%esp
  return syscall(SYS_ipc_broadcast, destMailboxHandle, (uint32)msg, 0, 0, 0);
  80390d:	8b 45 0c             	mov    0xc(%ebp),%eax
  803910:	83 ec 08             	sub    $0x8,%esp
  803913:	6a 00                	push   $0x0
  803915:	6a 00                	push   $0x0
  803917:	6a 00                	push   $0x0
  803919:	50                   	push   %eax
  80391a:	ff 75 08             	pushl  0x8(%ebp)
  80391d:	6a 32                	push   $0x32
  80391f:	e8 33 eb ff ff       	call   802457 <syscall>
  803924:	83 c4 20             	add    $0x20,%esp
}
  803927:	c9                   	leave  
  803928:	c3                   	ret    
  803929:	66 90                	xchg   %ax,%ax
  80392b:	90                   	nop

0080392c <__udivdi3>:
  80392c:	55                   	push   %ebp
  80392d:	57                   	push   %edi
  80392e:	56                   	push   %esi
  80392f:	53                   	push   %ebx
  803930:	83 ec 1c             	sub    $0x1c,%esp
  803933:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  803937:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  80393b:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80393f:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  803943:	89 ca                	mov    %ecx,%edx
  803945:	89 f8                	mov    %edi,%eax
  803947:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  80394b:	85 f6                	test   %esi,%esi
  80394d:	75 2d                	jne    80397c <__udivdi3+0x50>
  80394f:	39 cf                	cmp    %ecx,%edi
  803951:	77 65                	ja     8039b8 <__udivdi3+0x8c>
  803953:	89 fd                	mov    %edi,%ebp
  803955:	85 ff                	test   %edi,%edi
  803957:	75 0b                	jne    803964 <__udivdi3+0x38>
  803959:	b8 01 00 00 00       	mov    $0x1,%eax
  80395e:	31 d2                	xor    %edx,%edx
  803960:	f7 f7                	div    %edi
  803962:	89 c5                	mov    %eax,%ebp
  803964:	31 d2                	xor    %edx,%edx
  803966:	89 c8                	mov    %ecx,%eax
  803968:	f7 f5                	div    %ebp
  80396a:	89 c1                	mov    %eax,%ecx
  80396c:	89 d8                	mov    %ebx,%eax
  80396e:	f7 f5                	div    %ebp
  803970:	89 cf                	mov    %ecx,%edi
  803972:	89 fa                	mov    %edi,%edx
  803974:	83 c4 1c             	add    $0x1c,%esp
  803977:	5b                   	pop    %ebx
  803978:	5e                   	pop    %esi
  803979:	5f                   	pop    %edi
  80397a:	5d                   	pop    %ebp
  80397b:	c3                   	ret    
  80397c:	39 ce                	cmp    %ecx,%esi
  80397e:	77 28                	ja     8039a8 <__udivdi3+0x7c>
  803980:	0f bd fe             	bsr    %esi,%edi
  803983:	83 f7 1f             	xor    $0x1f,%edi
  803986:	75 40                	jne    8039c8 <__udivdi3+0x9c>
  803988:	39 ce                	cmp    %ecx,%esi
  80398a:	72 0a                	jb     803996 <__udivdi3+0x6a>
  80398c:	3b 44 24 08          	cmp    0x8(%esp),%eax
  803990:	0f 87 9e 00 00 00    	ja     803a34 <__udivdi3+0x108>
  803996:	b8 01 00 00 00       	mov    $0x1,%eax
  80399b:	89 fa                	mov    %edi,%edx
  80399d:	83 c4 1c             	add    $0x1c,%esp
  8039a0:	5b                   	pop    %ebx
  8039a1:	5e                   	pop    %esi
  8039a2:	5f                   	pop    %edi
  8039a3:	5d                   	pop    %ebp
  8039a4:	c3                   	ret    
  8039a5:	8d 76 00             	lea    0x0(%esi),%esi
  8039a8:	31 ff                	xor    %edi,%edi
  8039aa:	31 c0                	xor    %eax,%eax
  8039ac:	89 fa                	mov    %edi,%edx
  8039ae:	83 c4 1c             	add    $0x1c,%esp
  8039b1:	5b                   	pop    %ebx
  8039b2:	5e                   	pop    %esi
  8039b3:	5f                   	pop    %edi
  8039b4:	5d                   	pop    %ebp
  8039b5:	c3                   	ret    
  8039b6:	66 90                	xchg   %ax,%ax
  8039b8:	89 d8                	mov    %ebx,%eax
  8039ba:	f7 f7                	div    %edi
  8039bc:	31 ff                	xor    %edi,%edi
  8039be:	89 fa                	mov    %edi,%edx
  8039c0:	83 c4 1c             	add    $0x1c,%esp
  8039c3:	5b                   	pop    %ebx
  8039c4:	5e                   	pop    %esi
  8039c5:	5f                   	pop    %edi
  8039c6:	5d                   	pop    %ebp
  8039c7:	c3                   	ret    
  8039c8:	bd 20 00 00 00       	mov    $0x20,%ebp
  8039cd:	89 eb                	mov    %ebp,%ebx
  8039cf:	29 fb                	sub    %edi,%ebx
  8039d1:	89 f9                	mov    %edi,%ecx
  8039d3:	d3 e6                	shl    %cl,%esi
  8039d5:	89 c5                	mov    %eax,%ebp
  8039d7:	88 d9                	mov    %bl,%cl
  8039d9:	d3 ed                	shr    %cl,%ebp
  8039db:	89 e9                	mov    %ebp,%ecx
  8039dd:	09 f1                	or     %esi,%ecx
  8039df:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  8039e3:	89 f9                	mov    %edi,%ecx
  8039e5:	d3 e0                	shl    %cl,%eax
  8039e7:	89 c5                	mov    %eax,%ebp
  8039e9:	89 d6                	mov    %edx,%esi
  8039eb:	88 d9                	mov    %bl,%cl
  8039ed:	d3 ee                	shr    %cl,%esi
  8039ef:	89 f9                	mov    %edi,%ecx
  8039f1:	d3 e2                	shl    %cl,%edx
  8039f3:	8b 44 24 08          	mov    0x8(%esp),%eax
  8039f7:	88 d9                	mov    %bl,%cl
  8039f9:	d3 e8                	shr    %cl,%eax
  8039fb:	09 c2                	or     %eax,%edx
  8039fd:	89 d0                	mov    %edx,%eax
  8039ff:	89 f2                	mov    %esi,%edx
  803a01:	f7 74 24 0c          	divl   0xc(%esp)
  803a05:	89 d6                	mov    %edx,%esi
  803a07:	89 c3                	mov    %eax,%ebx
  803a09:	f7 e5                	mul    %ebp
  803a0b:	39 d6                	cmp    %edx,%esi
  803a0d:	72 19                	jb     803a28 <__udivdi3+0xfc>
  803a0f:	74 0b                	je     803a1c <__udivdi3+0xf0>
  803a11:	89 d8                	mov    %ebx,%eax
  803a13:	31 ff                	xor    %edi,%edi
  803a15:	e9 58 ff ff ff       	jmp    803972 <__udivdi3+0x46>
  803a1a:	66 90                	xchg   %ax,%ax
  803a1c:	8b 54 24 08          	mov    0x8(%esp),%edx
  803a20:	89 f9                	mov    %edi,%ecx
  803a22:	d3 e2                	shl    %cl,%edx
  803a24:	39 c2                	cmp    %eax,%edx
  803a26:	73 e9                	jae    803a11 <__udivdi3+0xe5>
  803a28:	8d 43 ff             	lea    -0x1(%ebx),%eax
  803a2b:	31 ff                	xor    %edi,%edi
  803a2d:	e9 40 ff ff ff       	jmp    803972 <__udivdi3+0x46>
  803a32:	66 90                	xchg   %ax,%ax
  803a34:	31 c0                	xor    %eax,%eax
  803a36:	e9 37 ff ff ff       	jmp    803972 <__udivdi3+0x46>
  803a3b:	90                   	nop

00803a3c <__umoddi3>:
  803a3c:	55                   	push   %ebp
  803a3d:	57                   	push   %edi
  803a3e:	56                   	push   %esi
  803a3f:	53                   	push   %ebx
  803a40:	83 ec 1c             	sub    $0x1c,%esp
  803a43:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  803a47:	8b 74 24 34          	mov    0x34(%esp),%esi
  803a4b:	8b 7c 24 38          	mov    0x38(%esp),%edi
  803a4f:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  803a53:	89 44 24 0c          	mov    %eax,0xc(%esp)
  803a57:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  803a5b:	89 f3                	mov    %esi,%ebx
  803a5d:	89 fa                	mov    %edi,%edx
  803a5f:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  803a63:	89 34 24             	mov    %esi,(%esp)
  803a66:	85 c0                	test   %eax,%eax
  803a68:	75 1a                	jne    803a84 <__umoddi3+0x48>
  803a6a:	39 f7                	cmp    %esi,%edi
  803a6c:	0f 86 a2 00 00 00    	jbe    803b14 <__umoddi3+0xd8>
  803a72:	89 c8                	mov    %ecx,%eax
  803a74:	89 f2                	mov    %esi,%edx
  803a76:	f7 f7                	div    %edi
  803a78:	89 d0                	mov    %edx,%eax
  803a7a:	31 d2                	xor    %edx,%edx
  803a7c:	83 c4 1c             	add    $0x1c,%esp
  803a7f:	5b                   	pop    %ebx
  803a80:	5e                   	pop    %esi
  803a81:	5f                   	pop    %edi
  803a82:	5d                   	pop    %ebp
  803a83:	c3                   	ret    
  803a84:	39 f0                	cmp    %esi,%eax
  803a86:	0f 87 ac 00 00 00    	ja     803b38 <__umoddi3+0xfc>
  803a8c:	0f bd e8             	bsr    %eax,%ebp
  803a8f:	83 f5 1f             	xor    $0x1f,%ebp
  803a92:	0f 84 ac 00 00 00    	je     803b44 <__umoddi3+0x108>
  803a98:	bf 20 00 00 00       	mov    $0x20,%edi
  803a9d:	29 ef                	sub    %ebp,%edi
  803a9f:	89 fe                	mov    %edi,%esi
  803aa1:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  803aa5:	89 e9                	mov    %ebp,%ecx
  803aa7:	d3 e0                	shl    %cl,%eax
  803aa9:	89 d7                	mov    %edx,%edi
  803aab:	89 f1                	mov    %esi,%ecx
  803aad:	d3 ef                	shr    %cl,%edi
  803aaf:	09 c7                	or     %eax,%edi
  803ab1:	89 e9                	mov    %ebp,%ecx
  803ab3:	d3 e2                	shl    %cl,%edx
  803ab5:	89 14 24             	mov    %edx,(%esp)
  803ab8:	89 d8                	mov    %ebx,%eax
  803aba:	d3 e0                	shl    %cl,%eax
  803abc:	89 c2                	mov    %eax,%edx
  803abe:	8b 44 24 08          	mov    0x8(%esp),%eax
  803ac2:	d3 e0                	shl    %cl,%eax
  803ac4:	89 44 24 04          	mov    %eax,0x4(%esp)
  803ac8:	8b 44 24 08          	mov    0x8(%esp),%eax
  803acc:	89 f1                	mov    %esi,%ecx
  803ace:	d3 e8                	shr    %cl,%eax
  803ad0:	09 d0                	or     %edx,%eax
  803ad2:	d3 eb                	shr    %cl,%ebx
  803ad4:	89 da                	mov    %ebx,%edx
  803ad6:	f7 f7                	div    %edi
  803ad8:	89 d3                	mov    %edx,%ebx
  803ada:	f7 24 24             	mull   (%esp)
  803add:	89 c6                	mov    %eax,%esi
  803adf:	89 d1                	mov    %edx,%ecx
  803ae1:	39 d3                	cmp    %edx,%ebx
  803ae3:	0f 82 87 00 00 00    	jb     803b70 <__umoddi3+0x134>
  803ae9:	0f 84 91 00 00 00    	je     803b80 <__umoddi3+0x144>
  803aef:	8b 54 24 04          	mov    0x4(%esp),%edx
  803af3:	29 f2                	sub    %esi,%edx
  803af5:	19 cb                	sbb    %ecx,%ebx
  803af7:	89 d8                	mov    %ebx,%eax
  803af9:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  803afd:	d3 e0                	shl    %cl,%eax
  803aff:	89 e9                	mov    %ebp,%ecx
  803b01:	d3 ea                	shr    %cl,%edx
  803b03:	09 d0                	or     %edx,%eax
  803b05:	89 e9                	mov    %ebp,%ecx
  803b07:	d3 eb                	shr    %cl,%ebx
  803b09:	89 da                	mov    %ebx,%edx
  803b0b:	83 c4 1c             	add    $0x1c,%esp
  803b0e:	5b                   	pop    %ebx
  803b0f:	5e                   	pop    %esi
  803b10:	5f                   	pop    %edi
  803b11:	5d                   	pop    %ebp
  803b12:	c3                   	ret    
  803b13:	90                   	nop
  803b14:	89 fd                	mov    %edi,%ebp
  803b16:	85 ff                	test   %edi,%edi
  803b18:	75 0b                	jne    803b25 <__umoddi3+0xe9>
  803b1a:	b8 01 00 00 00       	mov    $0x1,%eax
  803b1f:	31 d2                	xor    %edx,%edx
  803b21:	f7 f7                	div    %edi
  803b23:	89 c5                	mov    %eax,%ebp
  803b25:	89 f0                	mov    %esi,%eax
  803b27:	31 d2                	xor    %edx,%edx
  803b29:	f7 f5                	div    %ebp
  803b2b:	89 c8                	mov    %ecx,%eax
  803b2d:	f7 f5                	div    %ebp
  803b2f:	89 d0                	mov    %edx,%eax
  803b31:	e9 44 ff ff ff       	jmp    803a7a <__umoddi3+0x3e>
  803b36:	66 90                	xchg   %ax,%ax
  803b38:	89 c8                	mov    %ecx,%eax
  803b3a:	89 f2                	mov    %esi,%edx
  803b3c:	83 c4 1c             	add    $0x1c,%esp
  803b3f:	5b                   	pop    %ebx
  803b40:	5e                   	pop    %esi
  803b41:	5f                   	pop    %edi
  803b42:	5d                   	pop    %ebp
  803b43:	c3                   	ret    
  803b44:	3b 04 24             	cmp    (%esp),%eax
  803b47:	72 06                	jb     803b4f <__umoddi3+0x113>
  803b49:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  803b4d:	77 0f                	ja     803b5e <__umoddi3+0x122>
  803b4f:	89 f2                	mov    %esi,%edx
  803b51:	29 f9                	sub    %edi,%ecx
  803b53:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  803b57:	89 14 24             	mov    %edx,(%esp)
  803b5a:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  803b5e:	8b 44 24 04          	mov    0x4(%esp),%eax
  803b62:	8b 14 24             	mov    (%esp),%edx
  803b65:	83 c4 1c             	add    $0x1c,%esp
  803b68:	5b                   	pop    %ebx
  803b69:	5e                   	pop    %esi
  803b6a:	5f                   	pop    %edi
  803b6b:	5d                   	pop    %ebp
  803b6c:	c3                   	ret    
  803b6d:	8d 76 00             	lea    0x0(%esi),%esi
  803b70:	2b 04 24             	sub    (%esp),%eax
  803b73:	19 fa                	sbb    %edi,%edx
  803b75:	89 d1                	mov    %edx,%ecx
  803b77:	89 c6                	mov    %eax,%esi
  803b79:	e9 71 ff ff ff       	jmp    803aef <__umoddi3+0xb3>
  803b7e:	66 90                	xchg   %ax,%ax
  803b80:	39 44 24 04          	cmp    %eax,0x4(%esp)
  803b84:	72 ea                	jb     803b70 <__umoddi3+0x134>
  803b86:	89 d9                	mov    %ebx,%ecx
  803b88:	e9 62 ff ff ff       	jmp    803aef <__umoddi3+0xb3>
