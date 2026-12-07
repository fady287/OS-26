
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
  800223:	e8 40 25 00 00       	call   802768 <sys_getparentenvid>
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
  800250:	e8 37 35 00 00       	call   80378c <ipc_connect>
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
  8002a6:	e8 fd 32 00 00       	call   8035a8 <ipc_send>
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
  8002c4:	e8 44 33 00 00       	call   80360d <ipc_receive>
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
  8002f6:	e8 1b 20 00 00       	call   802316 <sget>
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
  80033b:	e8 4c 34 00 00       	call   80378c <ipc_connect>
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
  80037b:	e8 96 1f 00 00       	call   802316 <sget>
  800380:	83 c4 10             	add    $0x10,%esp
  800383:	89 45 d8             	mov    %eax,-0x28(%ebp)
	numOfElements = sget(parentenvID, "arrSize") ;
  800386:	83 ec 08             	sub    $0x8,%esp
  800389:	68 66 3c 80 00       	push   $0x803c66
  80038e:	ff 75 f0             	pushl  -0x10(%ebp)
  800391:	e8 80 1f 00 00       	call   802316 <sget>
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
  8003af:	e8 ac 1e 00 00       	call   802260 <smalloc>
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
  800424:	e8 e4 31 00 00       	call   80360d <ipc_receive>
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
  800482:	e8 96 33 00 00       	call   80381d <ipc_disconnect>
  800487:	83 c4 10             	add    $0x10,%esp
	consMutexHandle = ipc_connect(myEnv->env_parent_id, "cons_mutex", MB_SENDER);
  80048a:	a1 20 50 80 00       	mov    0x805020,%eax
  80048f:	8b 40 0c             	mov    0xc(%eax),%eax
  800492:	83 ec 04             	sub    $0x4,%esp
  800495:	6a 02                	push   $0x2
  800497:	68 42 3c 80 00       	push   $0x803c42
  80049c:	50                   	push   %eax
  80049d:	e8 ea 32 00 00       	call   80378c <ipc_connect>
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
  8004c4:	e8 df 30 00 00       	call   8035a8 <ipc_send>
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
  800513:	e8 90 30 00 00       	call   8035a8 <ipc_send>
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
  8005d3:	e8 24 18 00 00       	call   801dfc <malloc>
  8005d8:	83 c4 10             	add    $0x10,%esp
  8005db:	89 45 d8             	mov    %eax,-0x28(%ebp)

	int* Right = malloc(sizeof(int) * rightCapacity);
  8005de:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8005e1:	c1 e0 02             	shl    $0x2,%eax
  8005e4:	83 ec 0c             	sub    $0xc,%esp
  8005e7:	50                   	push   %eax
  8005e8:	e8 0f 18 00 00       	call   801dfc <malloc>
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
  800795:	e8 ac 18 00 00       	call   802046 <free>
  80079a:	83 c4 10             	add    $0x10,%esp
	free(Right);
  80079d:	83 ec 0c             	sub    $0xc,%esp
  8007a0:	ff 75 d4             	pushl  -0x2c(%ebp)
  8007a3:	e8 9e 18 00 00       	call   802046 <free>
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
  8007ba:	e8 90 1f 00 00       	call   80274f <sys_getenvindex>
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
  800863:	e8 e7 20 00 00       	call   80294f <sys_utilities>
  800868:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  80086b:	e8 67 1c 00 00       	call   8024d7 <sys_lock_cons>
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
  800887:	e8 e1 20 00 00       	call   80296d <sys_get_optimal_num_faults>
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
  8008c2:	e8 88 20 00 00       	call   80294f <sys_utilities>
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
  8009f4:	e8 f8 1a 00 00       	call   8024f1 <sys_unlock_cons>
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
  800a12:	e8 04 1d 00 00       	call   80271b <sys_destroy_env>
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
  800a23:	e8 59 1d 00 00       	call   802781 <sys_exit_env>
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
  800c64:	e8 2a 18 00 00       	call   802493 <sys_cputs>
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
  800ce2:	e8 ac 17 00 00       	call   802493 <sys_cputs>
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
  800d71:	e8 61 17 00 00       	call   8024d7 <sys_lock_cons>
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
  800d91:	e8 5b 17 00 00       	call   8024f1 <sys_unlock_cons>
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
  800ddb:	e8 5c 2b 00 00       	call   80393c <__udivdi3>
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
  800e2b:	e8 1c 2c 00 00       	call   803a4c <__umoddi3>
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
  801bed:	e8 e9 0d 00 00       	call   8029db <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801bf2:	e8 93 0c 00 00       	call   80288a <sys_get_uheap_strategy>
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
  801d7c:	e8 7b 00 00 00       	call   801dfc <malloc>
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
	va = (void*)ROUNDDOWN((uint32)va, PAGE_SIZE);
  801dbe:	8b 45 08             	mov    0x8(%ebp),%eax
  801dc1:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801dc4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801dc7:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801dcc:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 index = ugetindex(va);
  801dcf:	ff 75 08             	pushl  0x8(%ebp)
  801dd2:	e8 46 fe ff ff       	call   801c1d <ugetindex>
  801dd7:	83 c4 04             	add    $0x4,%esp
  801dda:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 0;
  801ddd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801de0:	c7 04 85 c0 51 a0 00 	movl   $0x0,0xa051c0(,%eax,4)
  801de7:	00 00 00 00 
	free(va);
  801deb:	83 ec 0c             	sub    $0xc,%esp
  801dee:	ff 75 08             	pushl  0x8(%ebp)
  801df1:	e8 50 02 00 00       	call   802046 <free>
  801df6:	83 c4 10             	add    $0x10,%esp
}
  801df9:	90                   	nop
  801dfa:	c9                   	leave  
  801dfb:	c3                   	ret    

00801dfc <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  801dfc:	55                   	push   %ebp
  801dfd:	89 e5                	mov    %esp,%ebp
  801dff:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801e02:	e8 d7 fd ff ff       	call   801bde <uheap_init>
	if (size == 0) return NULL ;
  801e07:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801e0b:	75 0a                	jne    801e17 <malloc+0x1b>
  801e0d:	b8 00 00 00 00       	mov    $0x0,%eax
  801e12:	e9 2d 02 00 00       	jmp    802044 <malloc+0x248>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  801e17:	8b 45 08             	mov    0x8(%ebp),%eax
  801e1a:	83 c0 0a             	add    $0xa,%eax
  801e1d:	3d 00 08 00 00       	cmp    $0x800,%eax
  801e22:	77 13                	ja     801e37 <malloc+0x3b>
  801e24:	83 ec 0c             	sub    $0xc,%esp
  801e27:	ff 75 08             	pushl  0x8(%ebp)
  801e2a:	e8 66 0c 00 00       	call   802a95 <alloc_block>
  801e2f:	83 c4 10             	add    $0x10,%esp
  801e32:	e9 0d 02 00 00       	jmp    802044 <malloc+0x248>
	size = ROUNDUP(size, PAGE_SIZE);
  801e37:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  801e3e:	8b 55 08             	mov    0x8(%ebp),%edx
  801e41:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801e44:	01 d0                	add    %edx,%eax
  801e46:	48                   	dec    %eax
  801e47:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801e4a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801e4d:	ba 00 00 00 00       	mov    $0x0,%edx
  801e52:	f7 75 ec             	divl   -0x14(%ebp)
  801e55:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801e58:	29 d0                	sub    %edx,%eax
  801e5a:	89 45 08             	mov    %eax,0x8(%ebp)
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  801e5d:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  801e64:	76 0a                	jbe    801e70 <malloc+0x74>
  801e66:	b8 00 00 00 00       	mov    $0x0,%eax
  801e6b:	e9 d4 01 00 00       	jmp    802044 <malloc+0x248>
	uint32 cur, mx = UMAXXING;
  801e70:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801e77:	a1 08 50 80 00       	mov    0x805008,%eax
  801e7c:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801e7f:	eb 4b                	jmp    801ecc <malloc+0xd0>
	{
		if(usz[cur] == size){
  801e81:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e84:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801e8b:	3b 45 08             	cmp    0x8(%ebp),%eax
  801e8e:	75 08                	jne    801e98 <malloc+0x9c>
			mx = cur;
  801e90:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e93:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  801e96:	eb 3d                	jmp    801ed5 <malloc+0xd9>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  801e98:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801e9f:	74 18                	je     801eb9 <malloc+0xbd>
  801ea1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ea4:	8b 14 85 60 51 88 00 	mov    0x885160(,%eax,4),%edx
  801eab:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801eae:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801eb5:	39 c2                	cmp    %eax,%edx
  801eb7:	73 06                	jae    801ebf <malloc+0xc3>
  801eb9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ebc:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	size = ROUNDUP(size, PAGE_SIZE);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801ebf:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ec2:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801ec9:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801ecc:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801ed3:	75 ac                	jne    801e81 <malloc+0x85>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  801ed5:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801edc:	0f 84 a3 00 00 00    	je     801f85 <malloc+0x189>
  801ee2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ee5:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801eec:	3b 45 08             	cmp    0x8(%ebp),%eax
  801eef:	0f 86 90 00 00 00    	jbe    801f85 <malloc+0x189>
		uint32 ret = ugetaddr(mx);
  801ef5:	83 ec 0c             	sub    $0xc,%esp
  801ef8:	ff 75 f0             	pushl  -0x10(%ebp)
  801efb:	e8 3c fd ff ff       	call   801c3c <ugetaddr>
  801f00:	83 c4 10             	add    $0x10,%esp
  801f03:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  801f06:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f09:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801f10:	2b 45 08             	sub    0x8(%ebp),%eax
  801f13:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  801f16:	8b 45 08             	mov    0x8(%ebp),%eax
  801f19:	c1 e8 0c             	shr    $0xc,%eax
  801f1c:	89 c2                	mov    %eax,%edx
  801f1e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f21:	01 d0                	add    %edx,%eax
  801f23:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  801f26:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f29:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  801f30:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  801f33:	83 ec 0c             	sub    $0xc,%esp
  801f36:	ff 75 f0             	pushl  -0x10(%ebp)
  801f39:	e8 0e fd ff ff       	call   801c4c <uremgap>
  801f3e:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801f41:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f44:	8b 55 08             	mov    0x8(%ebp),%edx
  801f47:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
		usz[newadd] = newsz;
  801f4e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801f51:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801f54:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
		uaddgap(prv, newadd);
  801f5b:	83 ec 08             	sub    $0x8,%esp
  801f5e:	ff 75 dc             	pushl  -0x24(%ebp)
  801f61:	ff 75 d8             	pushl  -0x28(%ebp)
  801f64:	e8 7f fd ff ff       	call   801ce8 <uaddgap>
  801f69:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  801f6c:	83 ec 08             	sub    $0x8,%esp
  801f6f:	ff 75 08             	pushl  0x8(%ebp)
  801f72:	ff 75 e4             	pushl  -0x1c(%ebp)
  801f75:	e8 45 0a 00 00       	call   8029bf <sys_allocate_user_mem>
  801f7a:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801f7d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801f80:	e9 bf 00 00 00       	jmp    802044 <malloc+0x248>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  801f85:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801f8c:	74 51                	je     801fdf <malloc+0x1e3>
  801f8e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f91:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801f98:	3b 45 08             	cmp    0x8(%ebp),%eax
  801f9b:	75 42                	jne    801fdf <malloc+0x1e3>
		uint32 ret = ugetaddr(mx);
  801f9d:	83 ec 0c             	sub    $0xc,%esp
  801fa0:	ff 75 f0             	pushl  -0x10(%ebp)
  801fa3:	e8 94 fc ff ff       	call   801c3c <ugetaddr>
  801fa8:	83 c4 10             	add    $0x10,%esp
  801fab:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  801fae:	83 ec 0c             	sub    $0xc,%esp
  801fb1:	ff 75 f0             	pushl  -0x10(%ebp)
  801fb4:	e8 93 fc ff ff       	call   801c4c <uremgap>
  801fb9:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801fbc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801fbf:	8b 55 08             	mov    0x8(%ebp),%edx
  801fc2:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
		sys_allocate_user_mem(ret, size);
  801fc9:	83 ec 08             	sub    $0x8,%esp
  801fcc:	ff 75 08             	pushl  0x8(%ebp)
  801fcf:	ff 75 d4             	pushl  -0x2c(%ebp)
  801fd2:	e8 e8 09 00 00       	call   8029bf <sys_allocate_user_mem>
  801fd7:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801fda:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801fdd:	eb 65                	jmp    802044 <malloc+0x248>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  801fdf:	a1 4c 50 80 00       	mov    0x80504c,%eax
  801fe4:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801fe9:	29 c2                	sub    %eax,%edx
  801feb:	89 d0                	mov    %edx,%eax
  801fed:	3b 45 08             	cmp    0x8(%ebp),%eax
  801ff0:	73 07                	jae    801ff9 <malloc+0x1fd>
  801ff2:	b8 00 00 00 00       	mov    $0x0,%eax
  801ff7:	eb 4b                	jmp    802044 <malloc+0x248>
		uint32 ret = uheapPageAllocBreak;
  801ff9:	a1 4c 50 80 00       	mov    0x80504c,%eax
  801ffe:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  802001:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802004:	83 ec 0c             	sub    $0xc,%esp
  802007:	50                   	push   %eax
  802008:	e8 10 fc ff ff       	call   801c1d <ugetindex>
  80200d:	83 c4 10             	add    $0x10,%esp
  802010:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  802013:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802016:	8b 55 08             	mov    0x8(%ebp),%edx
  802019:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
		uheapPageAllocBreak += size;
  802020:	8b 15 4c 50 80 00    	mov    0x80504c,%edx
  802026:	8b 45 08             	mov    0x8(%ebp),%eax
  802029:	01 d0                	add    %edx,%eax
  80202b:	a3 4c 50 80 00       	mov    %eax,0x80504c
		sys_allocate_user_mem(ret, size);
  802030:	83 ec 08             	sub    $0x8,%esp
  802033:	ff 75 08             	pushl  0x8(%ebp)
  802036:	ff 75 d0             	pushl  -0x30(%ebp)
  802039:	e8 81 09 00 00       	call   8029bf <sys_allocate_user_mem>
  80203e:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  802041:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  802044:	c9                   	leave  
  802045:	c3                   	ret    

00802046 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  802046:	55                   	push   %ebp
  802047:	89 e5                	mov    %esp,%ebp
  802049:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  80204c:	8b 45 08             	mov    0x8(%ebp),%eax
  80204f:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  802052:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802055:	85 c0                	test   %eax,%eax
  802057:	0f 89 fd 01 00 00    	jns    80225a <free+0x214>
  80205d:	a1 4c 50 80 00       	mov    0x80504c,%eax
  802062:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  802065:	0f 83 ef 01 00 00    	jae    80225a <free+0x214>
  80206b:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80206f:	0f 84 e5 01 00 00    	je     80225a <free+0x214>
	uint32 index = ugetindex((void*)va);
  802075:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802078:	50                   	push   %eax
  802079:	e8 9f fb ff ff       	call   801c1d <ugetindex>
  80207e:	83 c4 04             	add    $0x4,%esp
  802081:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  802084:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802087:	8b 04 85 c0 51 a0 00 	mov    0xa051c0(,%eax,4),%eax
  80208e:	85 c0                	test   %eax,%eax
  802090:	74 13                	je     8020a5 <free+0x5f>
		free_block(virtual_address);
  802092:	83 ec 0c             	sub    $0xc,%esp
  802095:	ff 75 08             	pushl  0x8(%ebp)
  802098:	e8 ae 0e 00 00       	call   802f4b <free_block>
  80209d:	83 c4 10             	add    $0x10,%esp
		return;
  8020a0:	e9 b9 01 00 00       	jmp    80225e <free+0x218>
	}
	uint32 size = usz[index];
  8020a5:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8020a8:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  8020af:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  8020b2:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8020b5:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  8020b8:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  8020bf:	a1 08 50 80 00       	mov    0x805008,%eax
  8020c4:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8020c7:	eb 1b                	jmp    8020e4 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  8020c9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020cc:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8020cf:	73 1e                	jae    8020ef <free+0xa9>
  8020d1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020d4:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  8020d7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020da:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  8020e1:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8020e4:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  8020eb:	75 dc                	jne    8020c9 <free+0x83>
  8020ed:	eb 01                	jmp    8020f0 <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  8020ef:	90                   	nop
	}
	uaddgap(insertidx, cur);
  8020f0:	83 ec 08             	sub    $0x8,%esp
  8020f3:	ff 75 e0             	pushl  -0x20(%ebp)
  8020f6:	ff 75 f0             	pushl  -0x10(%ebp)
  8020f9:	e8 ea fb ff ff       	call   801ce8 <uaddgap>
  8020fe:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  802101:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802104:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  80210b:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  80210e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802111:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  802118:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  80211b:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  802122:	74 55                	je     802179 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  802124:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802127:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  80212e:	c1 e8 0c             	shr    $0xc,%eax
  802131:	89 c2                	mov    %eax,%edx
  802133:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802136:	01 d0                	add    %edx,%eax
  802138:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  80213b:	75 3c                	jne    802179 <free+0x133>
			usz[cur] += usz[nxt];
  80213d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802140:	8b 14 85 60 51 88 00 	mov    0x885160(,%eax,4),%edx
  802147:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80214a:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  802151:	01 c2                	add    %eax,%edx
  802153:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802156:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
			usz[nxt] = 0;
  80215d:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802160:	c7 04 85 60 51 88 00 	movl   $0x0,0x885160(,%eax,4)
  802167:	00 00 00 00 
			uremgap(nxt);
  80216b:	83 ec 0c             	sub    $0xc,%esp
  80216e:	ff 75 dc             	pushl  -0x24(%ebp)
  802171:	e8 d6 fa ff ff       	call   801c4c <uremgap>
  802176:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  802179:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  802180:	74 5b                	je     8021dd <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  802182:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802185:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  80218c:	c1 e8 0c             	shr    $0xc,%eax
  80218f:	89 c2                	mov    %eax,%edx
  802191:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802194:	01 d0                	add    %edx,%eax
  802196:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802199:	75 42                	jne    8021dd <free+0x197>
			usz[prv] += usz[cur];
  80219b:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80219e:	8b 14 85 60 51 88 00 	mov    0x885160(,%eax,4),%edx
  8021a5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8021a8:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  8021af:	01 c2                	add    %eax,%edx
  8021b1:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8021b4:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
			usz[cur] = 0;
  8021bb:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8021be:	c7 04 85 60 51 88 00 	movl   $0x0,0x885160(,%eax,4)
  8021c5:	00 00 00 00 
			uremgap(cur);
  8021c9:	83 ec 0c             	sub    $0xc,%esp
  8021cc:	ff 75 e0             	pushl  -0x20(%ebp)
  8021cf:	e8 78 fa ff ff       	call   801c4c <uremgap>
  8021d4:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  8021d7:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8021da:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  8021dd:	83 ec 08             	sub    $0x8,%esp
  8021e0:	ff 75 e4             	pushl  -0x1c(%ebp)
  8021e3:	ff 75 ec             	pushl  -0x14(%ebp)
  8021e6:	e8 b8 07 00 00       	call   8029a3 <sys_free_user_mem>
  8021eb:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  8021ee:	eb 5c                	jmp    80224c <free+0x206>
		uint32 tmp = ULastGap;
  8021f0:	a1 0c 50 80 00       	mov    0x80500c,%eax
  8021f5:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  8021f8:	83 ec 0c             	sub    $0xc,%esp
  8021fb:	ff 75 d4             	pushl  -0x2c(%ebp)
  8021fe:	e8 39 fa ff ff       	call   801c3c <ugetaddr>
  802203:	83 c4 10             	add    $0x10,%esp
  802206:	89 c2                	mov    %eax,%edx
  802208:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80220b:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  802212:	01 c2                	add    %eax,%edx
  802214:	a1 4c 50 80 00       	mov    0x80504c,%eax
  802219:	39 c2                	cmp    %eax,%edx
  80221b:	75 40                	jne    80225d <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  80221d:	83 ec 0c             	sub    $0xc,%esp
  802220:	ff 75 d4             	pushl  -0x2c(%ebp)
  802223:	e8 14 fa ff ff       	call   801c3c <ugetaddr>
  802228:	83 c4 10             	add    $0x10,%esp
  80222b:	a3 4c 50 80 00       	mov    %eax,0x80504c
		uremgap(tmp);
  802230:	83 ec 0c             	sub    $0xc,%esp
  802233:	ff 75 d4             	pushl  -0x2c(%ebp)
  802236:	e8 11 fa ff ff       	call   801c4c <uremgap>
  80223b:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  80223e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802241:	c7 04 85 60 51 88 00 	movl   $0x0,0x885160(,%eax,4)
  802248:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  80224c:	a1 0c 50 80 00       	mov    0x80500c,%eax
  802251:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  802256:	75 98                	jne    8021f0 <free+0x1aa>
  802258:	eb 04                	jmp    80225e <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  80225a:	90                   	nop
  80225b:	eb 01                	jmp    80225e <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  80225d:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  80225e:	c9                   	leave  
  80225f:	c3                   	ret    

00802260 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  802260:	55                   	push   %ebp
  802261:	89 e5                	mov    %esp,%ebp
  802263:	83 ec 38             	sub    $0x38,%esp
  802266:	8b 45 10             	mov    0x10(%ebp),%eax
  802269:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  80226c:	e8 6d f9 ff ff       	call   801bde <uheap_init>
	if (size == 0) return NULL ;
  802271:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802275:	75 0a                	jne    802281 <smalloc+0x21>
  802277:	b8 00 00 00 00       	mov    $0x0,%eax
  80227c:	e9 93 00 00 00       	jmp    802314 <smalloc+0xb4>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  802281:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  802288:	8b 55 0c             	mov    0xc(%ebp),%edx
  80228b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80228e:	01 d0                	add    %edx,%eax
  802290:	48                   	dec    %eax
  802291:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802294:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802297:	ba 00 00 00 00       	mov    $0x0,%edx
  80229c:	f7 75 f4             	divl   -0xc(%ebp)
  80229f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8022a2:	29 d0                	sub    %edx,%eax
  8022a4:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  8022a7:	83 ec 0c             	sub    $0xc,%esp
  8022aa:	ff 75 ec             	pushl  -0x14(%ebp)
  8022ad:	e8 4a fb ff ff       	call   801dfc <malloc>
  8022b2:	83 c4 10             	add    $0x10,%esp
  8022b5:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  8022b8:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8022bc:	75 07                	jne    8022c5 <smalloc+0x65>
  8022be:	b8 00 00 00 00       	mov    $0x0,%eax
  8022c3:	eb 4f                	jmp    802314 <smalloc+0xb4>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  8022c5:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  8022c9:	ff 75 e8             	pushl  -0x18(%ebp)
  8022cc:	50                   	push   %eax
  8022cd:	ff 75 0c             	pushl  0xc(%ebp)
  8022d0:	ff 75 08             	pushl  0x8(%ebp)
  8022d3:	e8 87 03 00 00       	call   80265f <sys_create_shared_object>
  8022d8:	83 c4 10             	add    $0x10,%esp
  8022db:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret<=0){
  8022de:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8022e2:	7f 15                	jg     8022f9 <smalloc+0x99>
		free(va);
  8022e4:	83 ec 0c             	sub    $0xc,%esp
  8022e7:	ff 75 e8             	pushl  -0x18(%ebp)
  8022ea:	e8 57 fd ff ff       	call   802046 <free>
  8022ef:	83 c4 10             	add    $0x10,%esp
		return NULL;
  8022f2:	b8 00 00 00 00       	mov    $0x0,%eax
  8022f7:	eb 1b                	jmp    802314 <smalloc+0xb4>
	}
	Shared_ID[ugetindex(va)]=ret;
  8022f9:	83 ec 0c             	sub    $0xc,%esp
  8022fc:	ff 75 e8             	pushl  -0x18(%ebp)
  8022ff:	e8 19 f9 ff ff       	call   801c1d <ugetindex>
  802304:	83 c4 10             	add    $0x10,%esp
  802307:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80230a:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
	return va;
  802311:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  802314:	c9                   	leave  
  802315:	c3                   	ret    

00802316 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  802316:	55                   	push   %ebp
  802317:	89 e5                	mov    %esp,%ebp
  802319:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  80231c:	e8 bd f8 ff ff       	call   801bde <uheap_init>
	//==============================================================
	int size = 0;
  802321:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int id = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  802328:	8b 45 08             	mov    0x8(%ebp),%eax
  80232b:	83 ec 04             	sub    $0x4,%esp
  80232e:	8d 55 e0             	lea    -0x20(%ebp),%edx
  802331:	52                   	push   %edx
  802332:	ff 75 0c             	pushl  0xc(%ebp)
  802335:	50                   	push   %eax
  802336:	e8 4e 03 00 00       	call   802689 <sys_get_share_info>
  80233b:	83 c4 10             	add    $0x10,%esp
  80233e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(id<=0) return NULL;
  802341:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802345:	7f 0a                	jg     802351 <sget+0x3b>
  802347:	b8 00 00 00 00       	mov    $0x0,%eax
  80234c:	e9 91 00 00 00       	jmp    8023e2 <sget+0xcc>
	size = ROUNDUP(size, PAGE_SIZE);
  802351:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  802358:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80235b:	89 c2                	mov    %eax,%edx
  80235d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802360:	01 d0                	add    %edx,%eax
  802362:	48                   	dec    %eax
  802363:	89 45 ec             	mov    %eax,-0x14(%ebp)
  802366:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802369:	ba 00 00 00 00       	mov    $0x0,%edx
  80236e:	f7 75 f0             	divl   -0x10(%ebp)
  802371:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802374:	29 d0                	sub    %edx,%eax
  802376:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  802379:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80237c:	83 ec 0c             	sub    $0xc,%esp
  80237f:	50                   	push   %eax
  802380:	e8 77 fa ff ff       	call   801dfc <malloc>
  802385:	83 c4 10             	add    $0x10,%esp
  802388:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  80238b:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80238f:	75 07                	jne    802398 <sget+0x82>
  802391:	b8 00 00 00 00       	mov    $0x0,%eax
  802396:	eb 4a                	jmp    8023e2 <sget+0xcc>
	int ret = sys_get_shared_object(id, va);
  802398:	83 ec 08             	sub    $0x8,%esp
  80239b:	ff 75 e8             	pushl  -0x18(%ebp)
  80239e:	ff 75 f4             	pushl  -0xc(%ebp)
  8023a1:	e8 01 03 00 00       	call   8026a7 <sys_get_shared_object>
  8023a6:	83 c4 10             	add    $0x10,%esp
  8023a9:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret){
  8023ac:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8023b0:	74 15                	je     8023c7 <sget+0xb1>
		free(va);
  8023b2:	83 ec 0c             	sub    $0xc,%esp
  8023b5:	ff 75 e8             	pushl  -0x18(%ebp)
  8023b8:	e8 89 fc ff ff       	call   802046 <free>
  8023bd:	83 c4 10             	add    $0x10,%esp
		return NULL;
  8023c0:	b8 00 00 00 00       	mov    $0x0,%eax
  8023c5:	eb 1b                	jmp    8023e2 <sget+0xcc>
	}
	Shared_ID[ugetindex(va)]=id;
  8023c7:	83 ec 0c             	sub    $0xc,%esp
  8023ca:	ff 75 e8             	pushl  -0x18(%ebp)
  8023cd:	e8 4b f8 ff ff       	call   801c1d <ugetindex>
  8023d2:	83 c4 10             	add    $0x10,%esp
  8023d5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8023d8:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
	return va;
  8023df:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  8023e2:	c9                   	leave  
  8023e3:	c3                   	ret    

008023e4 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  8023e4:	55                   	push   %ebp
  8023e5:	89 e5                	mov    %esp,%ebp
  8023e7:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
  8023ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8023ed:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  8023f0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8023f3:	85 c0                	test   %eax,%eax
  8023f5:	79 6b                	jns    802462 <sfree+0x7e>
  8023f7:	a1 4c 50 80 00       	mov    0x80504c,%eax
  8023fc:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  8023ff:	73 61                	jae    802462 <sfree+0x7e>
  802401:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802404:	25 ff 0f 00 00       	and    $0xfff,%eax
  802409:	85 c0                	test   %eax,%eax
  80240b:	75 55                	jne    802462 <sfree+0x7e>
	uint32 i = ugetindex(virtual_address);
  80240d:	ff 75 08             	pushl  0x8(%ebp)
  802410:	e8 08 f8 ff ff       	call   801c1d <ugetindex>
  802415:	83 c4 04             	add    $0x4,%esp
  802418:	89 45 f0             	mov    %eax,-0x10(%ebp)
	uint32 id = Shared_ID[i];
  80241b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80241e:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  802425:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  802428:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80242c:	74 37                	je     802465 <sfree+0x81>
  80242e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802431:	83 ec 08             	sub    $0x8,%esp
  802434:	ff 75 08             	pushl  0x8(%ebp)
  802437:	50                   	push   %eax
  802438:	e8 87 02 00 00       	call   8026c4 <sys_delete_shared_object>
  80243d:	83 c4 10             	add    $0x10,%esp
  802440:	85 c0                	test   %eax,%eax
  802442:	75 21                	jne    802465 <sfree+0x81>
	Shared_ID[i]=0;
  802444:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802447:	c7 04 85 40 51 80 00 	movl   $0x0,0x805140(,%eax,4)
  80244e:	00 00 00 00 
	free(virtual_address);
  802452:	83 ec 0c             	sub    $0xc,%esp
  802455:	ff 75 08             	pushl  0x8(%ebp)
  802458:	e8 e9 fb ff ff       	call   802046 <free>
  80245d:	83 c4 10             	add    $0x10,%esp
  802460:	eb 04                	jmp    802466 <sfree+0x82>
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  802462:	90                   	nop
  802463:	eb 01                	jmp    802466 <sfree+0x82>
	uint32 i = ugetindex(virtual_address);
	uint32 id = Shared_ID[i];
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  802465:	90                   	nop
	Shared_ID[i]=0;
	free(virtual_address);
}
  802466:	c9                   	leave  
  802467:	c3                   	ret    

00802468 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  802468:	55                   	push   %ebp
  802469:	89 e5                	mov    %esp,%ebp
  80246b:	57                   	push   %edi
  80246c:	56                   	push   %esi
  80246d:	53                   	push   %ebx
  80246e:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  802471:	8b 45 08             	mov    0x8(%ebp),%eax
  802474:	8b 55 0c             	mov    0xc(%ebp),%edx
  802477:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80247a:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80247d:	8b 7d 18             	mov    0x18(%ebp),%edi
  802480:	8b 75 1c             	mov    0x1c(%ebp),%esi
  802483:	cd 30                	int    $0x30
  802485:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  802488:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80248b:	83 c4 10             	add    $0x10,%esp
  80248e:	5b                   	pop    %ebx
  80248f:	5e                   	pop    %esi
  802490:	5f                   	pop    %edi
  802491:	5d                   	pop    %ebp
  802492:	c3                   	ret    

00802493 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  802493:	55                   	push   %ebp
  802494:	89 e5                	mov    %esp,%ebp
  802496:	83 ec 04             	sub    $0x4,%esp
  802499:	8b 45 10             	mov    0x10(%ebp),%eax
  80249c:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  80249f:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8024a2:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8024a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8024a9:	6a 00                	push   $0x0
  8024ab:	51                   	push   %ecx
  8024ac:	52                   	push   %edx
  8024ad:	ff 75 0c             	pushl  0xc(%ebp)
  8024b0:	50                   	push   %eax
  8024b1:	6a 00                	push   $0x0
  8024b3:	e8 b0 ff ff ff       	call   802468 <syscall>
  8024b8:	83 c4 18             	add    $0x18,%esp
}
  8024bb:	90                   	nop
  8024bc:	c9                   	leave  
  8024bd:	c3                   	ret    

008024be <sys_cgetc>:

int
sys_cgetc(void)
{
  8024be:	55                   	push   %ebp
  8024bf:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8024c1:	6a 00                	push   $0x0
  8024c3:	6a 00                	push   $0x0
  8024c5:	6a 00                	push   $0x0
  8024c7:	6a 00                	push   $0x0
  8024c9:	6a 00                	push   $0x0
  8024cb:	6a 02                	push   $0x2
  8024cd:	e8 96 ff ff ff       	call   802468 <syscall>
  8024d2:	83 c4 18             	add    $0x18,%esp
}
  8024d5:	c9                   	leave  
  8024d6:	c3                   	ret    

008024d7 <sys_lock_cons>:

void sys_lock_cons(void)
{
  8024d7:	55                   	push   %ebp
  8024d8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  8024da:	6a 00                	push   $0x0
  8024dc:	6a 00                	push   $0x0
  8024de:	6a 00                	push   $0x0
  8024e0:	6a 00                	push   $0x0
  8024e2:	6a 00                	push   $0x0
  8024e4:	6a 03                	push   $0x3
  8024e6:	e8 7d ff ff ff       	call   802468 <syscall>
  8024eb:	83 c4 18             	add    $0x18,%esp
}
  8024ee:	90                   	nop
  8024ef:	c9                   	leave  
  8024f0:	c3                   	ret    

008024f1 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8024f1:	55                   	push   %ebp
  8024f2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8024f4:	6a 00                	push   $0x0
  8024f6:	6a 00                	push   $0x0
  8024f8:	6a 00                	push   $0x0
  8024fa:	6a 00                	push   $0x0
  8024fc:	6a 00                	push   $0x0
  8024fe:	6a 04                	push   $0x4
  802500:	e8 63 ff ff ff       	call   802468 <syscall>
  802505:	83 c4 18             	add    $0x18,%esp
}
  802508:	90                   	nop
  802509:	c9                   	leave  
  80250a:	c3                   	ret    

0080250b <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  80250b:	55                   	push   %ebp
  80250c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  80250e:	8b 55 0c             	mov    0xc(%ebp),%edx
  802511:	8b 45 08             	mov    0x8(%ebp),%eax
  802514:	6a 00                	push   $0x0
  802516:	6a 00                	push   $0x0
  802518:	6a 00                	push   $0x0
  80251a:	52                   	push   %edx
  80251b:	50                   	push   %eax
  80251c:	6a 08                	push   $0x8
  80251e:	e8 45 ff ff ff       	call   802468 <syscall>
  802523:	83 c4 18             	add    $0x18,%esp
}
  802526:	c9                   	leave  
  802527:	c3                   	ret    

00802528 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  802528:	55                   	push   %ebp
  802529:	89 e5                	mov    %esp,%ebp
  80252b:	56                   	push   %esi
  80252c:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  80252d:	8b 75 18             	mov    0x18(%ebp),%esi
  802530:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802533:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802536:	8b 55 0c             	mov    0xc(%ebp),%edx
  802539:	8b 45 08             	mov    0x8(%ebp),%eax
  80253c:	56                   	push   %esi
  80253d:	53                   	push   %ebx
  80253e:	51                   	push   %ecx
  80253f:	52                   	push   %edx
  802540:	50                   	push   %eax
  802541:	6a 09                	push   $0x9
  802543:	e8 20 ff ff ff       	call   802468 <syscall>
  802548:	83 c4 18             	add    $0x18,%esp
}
  80254b:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80254e:	5b                   	pop    %ebx
  80254f:	5e                   	pop    %esi
  802550:	5d                   	pop    %ebp
  802551:	c3                   	ret    

00802552 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  802552:	55                   	push   %ebp
  802553:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  802555:	6a 00                	push   $0x0
  802557:	6a 00                	push   $0x0
  802559:	6a 00                	push   $0x0
  80255b:	6a 00                	push   $0x0
  80255d:	ff 75 08             	pushl  0x8(%ebp)
  802560:	6a 0a                	push   $0xa
  802562:	e8 01 ff ff ff       	call   802468 <syscall>
  802567:	83 c4 18             	add    $0x18,%esp
}
  80256a:	c9                   	leave  
  80256b:	c3                   	ret    

0080256c <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  80256c:	55                   	push   %ebp
  80256d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  80256f:	6a 00                	push   $0x0
  802571:	6a 00                	push   $0x0
  802573:	6a 00                	push   $0x0
  802575:	ff 75 0c             	pushl  0xc(%ebp)
  802578:	ff 75 08             	pushl  0x8(%ebp)
  80257b:	6a 0b                	push   $0xb
  80257d:	e8 e6 fe ff ff       	call   802468 <syscall>
  802582:	83 c4 18             	add    $0x18,%esp
}
  802585:	c9                   	leave  
  802586:	c3                   	ret    

00802587 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  802587:	55                   	push   %ebp
  802588:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  80258a:	6a 00                	push   $0x0
  80258c:	6a 00                	push   $0x0
  80258e:	6a 00                	push   $0x0
  802590:	6a 00                	push   $0x0
  802592:	6a 00                	push   $0x0
  802594:	6a 0c                	push   $0xc
  802596:	e8 cd fe ff ff       	call   802468 <syscall>
  80259b:	83 c4 18             	add    $0x18,%esp
}
  80259e:	c9                   	leave  
  80259f:	c3                   	ret    

008025a0 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8025a0:	55                   	push   %ebp
  8025a1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8025a3:	6a 00                	push   $0x0
  8025a5:	6a 00                	push   $0x0
  8025a7:	6a 00                	push   $0x0
  8025a9:	6a 00                	push   $0x0
  8025ab:	6a 00                	push   $0x0
  8025ad:	6a 0d                	push   $0xd
  8025af:	e8 b4 fe ff ff       	call   802468 <syscall>
  8025b4:	83 c4 18             	add    $0x18,%esp
}
  8025b7:	c9                   	leave  
  8025b8:	c3                   	ret    

008025b9 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  8025b9:	55                   	push   %ebp
  8025ba:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  8025bc:	6a 00                	push   $0x0
  8025be:	6a 00                	push   $0x0
  8025c0:	6a 00                	push   $0x0
  8025c2:	6a 00                	push   $0x0
  8025c4:	6a 00                	push   $0x0
  8025c6:	6a 0e                	push   $0xe
  8025c8:	e8 9b fe ff ff       	call   802468 <syscall>
  8025cd:	83 c4 18             	add    $0x18,%esp
}
  8025d0:	c9                   	leave  
  8025d1:	c3                   	ret    

008025d2 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8025d2:	55                   	push   %ebp
  8025d3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  8025d5:	6a 00                	push   $0x0
  8025d7:	6a 00                	push   $0x0
  8025d9:	6a 00                	push   $0x0
  8025db:	6a 00                	push   $0x0
  8025dd:	6a 00                	push   $0x0
  8025df:	6a 0f                	push   $0xf
  8025e1:	e8 82 fe ff ff       	call   802468 <syscall>
  8025e6:	83 c4 18             	add    $0x18,%esp
}
  8025e9:	c9                   	leave  
  8025ea:	c3                   	ret    

008025eb <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8025eb:	55                   	push   %ebp
  8025ec:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8025ee:	6a 00                	push   $0x0
  8025f0:	6a 00                	push   $0x0
  8025f2:	6a 00                	push   $0x0
  8025f4:	6a 00                	push   $0x0
  8025f6:	ff 75 08             	pushl  0x8(%ebp)
  8025f9:	6a 10                	push   $0x10
  8025fb:	e8 68 fe ff ff       	call   802468 <syscall>
  802600:	83 c4 18             	add    $0x18,%esp
}
  802603:	c9                   	leave  
  802604:	c3                   	ret    

00802605 <sys_scarce_memory>:

void sys_scarce_memory()
{
  802605:	55                   	push   %ebp
  802606:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  802608:	6a 00                	push   $0x0
  80260a:	6a 00                	push   $0x0
  80260c:	6a 00                	push   $0x0
  80260e:	6a 00                	push   $0x0
  802610:	6a 00                	push   $0x0
  802612:	6a 11                	push   $0x11
  802614:	e8 4f fe ff ff       	call   802468 <syscall>
  802619:	83 c4 18             	add    $0x18,%esp
}
  80261c:	90                   	nop
  80261d:	c9                   	leave  
  80261e:	c3                   	ret    

0080261f <sys_cputc>:

void
sys_cputc(const char c)
{
  80261f:	55                   	push   %ebp
  802620:	89 e5                	mov    %esp,%ebp
  802622:	83 ec 04             	sub    $0x4,%esp
  802625:	8b 45 08             	mov    0x8(%ebp),%eax
  802628:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  80262b:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80262f:	6a 00                	push   $0x0
  802631:	6a 00                	push   $0x0
  802633:	6a 00                	push   $0x0
  802635:	6a 00                	push   $0x0
  802637:	50                   	push   %eax
  802638:	6a 01                	push   $0x1
  80263a:	e8 29 fe ff ff       	call   802468 <syscall>
  80263f:	83 c4 18             	add    $0x18,%esp
}
  802642:	90                   	nop
  802643:	c9                   	leave  
  802644:	c3                   	ret    

00802645 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  802645:	55                   	push   %ebp
  802646:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  802648:	6a 00                	push   $0x0
  80264a:	6a 00                	push   $0x0
  80264c:	6a 00                	push   $0x0
  80264e:	6a 00                	push   $0x0
  802650:	6a 00                	push   $0x0
  802652:	6a 14                	push   $0x14
  802654:	e8 0f fe ff ff       	call   802468 <syscall>
  802659:	83 c4 18             	add    $0x18,%esp
}
  80265c:	90                   	nop
  80265d:	c9                   	leave  
  80265e:	c3                   	ret    

0080265f <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  80265f:	55                   	push   %ebp
  802660:	89 e5                	mov    %esp,%ebp
  802662:	83 ec 04             	sub    $0x4,%esp
  802665:	8b 45 10             	mov    0x10(%ebp),%eax
  802668:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  80266b:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80266e:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802672:	8b 45 08             	mov    0x8(%ebp),%eax
  802675:	6a 00                	push   $0x0
  802677:	51                   	push   %ecx
  802678:	52                   	push   %edx
  802679:	ff 75 0c             	pushl  0xc(%ebp)
  80267c:	50                   	push   %eax
  80267d:	6a 15                	push   $0x15
  80267f:	e8 e4 fd ff ff       	call   802468 <syscall>
  802684:	83 c4 18             	add    $0x18,%esp
}
  802687:	c9                   	leave  
  802688:	c3                   	ret    

00802689 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  802689:	55                   	push   %ebp
  80268a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  80268c:	8b 55 10             	mov    0x10(%ebp),%edx
  80268f:	8b 45 0c             	mov    0xc(%ebp),%eax
  802692:	6a 00                	push   $0x0
  802694:	6a 00                	push   $0x0
  802696:	52                   	push   %edx
  802697:	50                   	push   %eax
  802698:	ff 75 08             	pushl  0x8(%ebp)
  80269b:	6a 16                	push   $0x16
  80269d:	e8 c6 fd ff ff       	call   802468 <syscall>
  8026a2:	83 c4 18             	add    $0x18,%esp
}
  8026a5:	c9                   	leave  
  8026a6:	c3                   	ret    

008026a7 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8026a7:	55                   	push   %ebp
  8026a8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8026aa:	8b 55 0c             	mov    0xc(%ebp),%edx
  8026ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8026b0:	6a 00                	push   $0x0
  8026b2:	6a 00                	push   $0x0
  8026b4:	6a 00                	push   $0x0
  8026b6:	52                   	push   %edx
  8026b7:	50                   	push   %eax
  8026b8:	6a 17                	push   $0x17
  8026ba:	e8 a9 fd ff ff       	call   802468 <syscall>
  8026bf:	83 c4 18             	add    $0x18,%esp
}
  8026c2:	c9                   	leave  
  8026c3:	c3                   	ret    

008026c4 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  8026c4:	55                   	push   %ebp
  8026c5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8026c7:	8b 55 0c             	mov    0xc(%ebp),%edx
  8026ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8026cd:	6a 00                	push   $0x0
  8026cf:	6a 00                	push   $0x0
  8026d1:	6a 00                	push   $0x0
  8026d3:	52                   	push   %edx
  8026d4:	50                   	push   %eax
  8026d5:	6a 18                	push   $0x18
  8026d7:	e8 8c fd ff ff       	call   802468 <syscall>
  8026dc:	83 c4 18             	add    $0x18,%esp
}
  8026df:	c9                   	leave  
  8026e0:	c3                   	ret    

008026e1 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8026e1:	55                   	push   %ebp
  8026e2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8026e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8026e7:	6a 00                	push   $0x0
  8026e9:	ff 75 14             	pushl  0x14(%ebp)
  8026ec:	ff 75 10             	pushl  0x10(%ebp)
  8026ef:	ff 75 0c             	pushl  0xc(%ebp)
  8026f2:	50                   	push   %eax
  8026f3:	6a 19                	push   $0x19
  8026f5:	e8 6e fd ff ff       	call   802468 <syscall>
  8026fa:	83 c4 18             	add    $0x18,%esp
}
  8026fd:	c9                   	leave  
  8026fe:	c3                   	ret    

008026ff <sys_run_env>:

void sys_run_env(int32 envId)
{
  8026ff:	55                   	push   %ebp
  802700:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  802702:	8b 45 08             	mov    0x8(%ebp),%eax
  802705:	6a 00                	push   $0x0
  802707:	6a 00                	push   $0x0
  802709:	6a 00                	push   $0x0
  80270b:	6a 00                	push   $0x0
  80270d:	50                   	push   %eax
  80270e:	6a 1a                	push   $0x1a
  802710:	e8 53 fd ff ff       	call   802468 <syscall>
  802715:	83 c4 18             	add    $0x18,%esp
}
  802718:	90                   	nop
  802719:	c9                   	leave  
  80271a:	c3                   	ret    

0080271b <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  80271b:	55                   	push   %ebp
  80271c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  80271e:	8b 45 08             	mov    0x8(%ebp),%eax
  802721:	6a 00                	push   $0x0
  802723:	6a 00                	push   $0x0
  802725:	6a 00                	push   $0x0
  802727:	6a 00                	push   $0x0
  802729:	50                   	push   %eax
  80272a:	6a 1b                	push   $0x1b
  80272c:	e8 37 fd ff ff       	call   802468 <syscall>
  802731:	83 c4 18             	add    $0x18,%esp
}
  802734:	c9                   	leave  
  802735:	c3                   	ret    

00802736 <sys_getenvid>:

int32 sys_getenvid(void)
{
  802736:	55                   	push   %ebp
  802737:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  802739:	6a 00                	push   $0x0
  80273b:	6a 00                	push   $0x0
  80273d:	6a 00                	push   $0x0
  80273f:	6a 00                	push   $0x0
  802741:	6a 00                	push   $0x0
  802743:	6a 05                	push   $0x5
  802745:	e8 1e fd ff ff       	call   802468 <syscall>
  80274a:	83 c4 18             	add    $0x18,%esp
}
  80274d:	c9                   	leave  
  80274e:	c3                   	ret    

0080274f <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  80274f:	55                   	push   %ebp
  802750:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  802752:	6a 00                	push   $0x0
  802754:	6a 00                	push   $0x0
  802756:	6a 00                	push   $0x0
  802758:	6a 00                	push   $0x0
  80275a:	6a 00                	push   $0x0
  80275c:	6a 06                	push   $0x6
  80275e:	e8 05 fd ff ff       	call   802468 <syscall>
  802763:	83 c4 18             	add    $0x18,%esp
}
  802766:	c9                   	leave  
  802767:	c3                   	ret    

00802768 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  802768:	55                   	push   %ebp
  802769:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  80276b:	6a 00                	push   $0x0
  80276d:	6a 00                	push   $0x0
  80276f:	6a 00                	push   $0x0
  802771:	6a 00                	push   $0x0
  802773:	6a 00                	push   $0x0
  802775:	6a 07                	push   $0x7
  802777:	e8 ec fc ff ff       	call   802468 <syscall>
  80277c:	83 c4 18             	add    $0x18,%esp
}
  80277f:	c9                   	leave  
  802780:	c3                   	ret    

00802781 <sys_exit_env>:


void sys_exit_env(void)
{
  802781:	55                   	push   %ebp
  802782:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  802784:	6a 00                	push   $0x0
  802786:	6a 00                	push   $0x0
  802788:	6a 00                	push   $0x0
  80278a:	6a 00                	push   $0x0
  80278c:	6a 00                	push   $0x0
  80278e:	6a 1c                	push   $0x1c
  802790:	e8 d3 fc ff ff       	call   802468 <syscall>
  802795:	83 c4 18             	add    $0x18,%esp
}
  802798:	90                   	nop
  802799:	c9                   	leave  
  80279a:	c3                   	ret    

0080279b <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  80279b:	55                   	push   %ebp
  80279c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  80279e:	6a 00                	push   $0x0
  8027a0:	6a 00                	push   $0x0
  8027a2:	ff 75 10             	pushl  0x10(%ebp)
  8027a5:	ff 75 0c             	pushl  0xc(%ebp)
  8027a8:	ff 75 08             	pushl  0x8(%ebp)
  8027ab:	6a 13                	push   $0x13
  8027ad:	e8 b6 fc ff ff       	call   802468 <syscall>
  8027b2:	83 c4 18             	add    $0x18,%esp
	return ;
  8027b5:	90                   	nop
}
  8027b6:	c9                   	leave  
  8027b7:	c3                   	ret    

008027b8 <sys_rcr2>:
uint32 sys_rcr2()
{
  8027b8:	55                   	push   %ebp
  8027b9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8027bb:	6a 00                	push   $0x0
  8027bd:	6a 00                	push   $0x0
  8027bf:	6a 00                	push   $0x0
  8027c1:	6a 00                	push   $0x0
  8027c3:	6a 00                	push   $0x0
  8027c5:	6a 1e                	push   $0x1e
  8027c7:	e8 9c fc ff ff       	call   802468 <syscall>
  8027cc:	83 c4 18             	add    $0x18,%esp
}
  8027cf:	c9                   	leave  
  8027d0:	c3                   	ret    

008027d1 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8027d1:	55                   	push   %ebp
  8027d2:	89 e5                	mov    %esp,%ebp
  8027d4:	83 ec 04             	sub    $0x4,%esp
  8027d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8027da:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8027dd:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8027e1:	6a 00                	push   $0x0
  8027e3:	6a 00                	push   $0x0
  8027e5:	6a 00                	push   $0x0
  8027e7:	6a 00                	push   $0x0
  8027e9:	50                   	push   %eax
  8027ea:	6a 1f                	push   $0x1f
  8027ec:	e8 77 fc ff ff       	call   802468 <syscall>
  8027f1:	83 c4 18             	add    $0x18,%esp
	return ;
  8027f4:	90                   	nop
}
  8027f5:	c9                   	leave  
  8027f6:	c3                   	ret    

008027f7 <rsttst>:
void rsttst()
{
  8027f7:	55                   	push   %ebp
  8027f8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8027fa:	6a 00                	push   $0x0
  8027fc:	6a 00                	push   $0x0
  8027fe:	6a 00                	push   $0x0
  802800:	6a 00                	push   $0x0
  802802:	6a 00                	push   $0x0
  802804:	6a 21                	push   $0x21
  802806:	e8 5d fc ff ff       	call   802468 <syscall>
  80280b:	83 c4 18             	add    $0x18,%esp
	return ;
  80280e:	90                   	nop
}
  80280f:	c9                   	leave  
  802810:	c3                   	ret    

00802811 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  802811:	55                   	push   %ebp
  802812:	89 e5                	mov    %esp,%ebp
  802814:	83 ec 04             	sub    $0x4,%esp
  802817:	8b 45 14             	mov    0x14(%ebp),%eax
  80281a:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  80281d:	8b 55 18             	mov    0x18(%ebp),%edx
  802820:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802824:	52                   	push   %edx
  802825:	50                   	push   %eax
  802826:	ff 75 10             	pushl  0x10(%ebp)
  802829:	ff 75 0c             	pushl  0xc(%ebp)
  80282c:	ff 75 08             	pushl  0x8(%ebp)
  80282f:	6a 20                	push   $0x20
  802831:	e8 32 fc ff ff       	call   802468 <syscall>
  802836:	83 c4 18             	add    $0x18,%esp
	return ;
  802839:	90                   	nop
}
  80283a:	c9                   	leave  
  80283b:	c3                   	ret    

0080283c <chktst>:
void chktst(uint32 n)
{
  80283c:	55                   	push   %ebp
  80283d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  80283f:	6a 00                	push   $0x0
  802841:	6a 00                	push   $0x0
  802843:	6a 00                	push   $0x0
  802845:	6a 00                	push   $0x0
  802847:	ff 75 08             	pushl  0x8(%ebp)
  80284a:	6a 22                	push   $0x22
  80284c:	e8 17 fc ff ff       	call   802468 <syscall>
  802851:	83 c4 18             	add    $0x18,%esp
	return ;
  802854:	90                   	nop
}
  802855:	c9                   	leave  
  802856:	c3                   	ret    

00802857 <inctst>:

void inctst()
{
  802857:	55                   	push   %ebp
  802858:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  80285a:	6a 00                	push   $0x0
  80285c:	6a 00                	push   $0x0
  80285e:	6a 00                	push   $0x0
  802860:	6a 00                	push   $0x0
  802862:	6a 00                	push   $0x0
  802864:	6a 23                	push   $0x23
  802866:	e8 fd fb ff ff       	call   802468 <syscall>
  80286b:	83 c4 18             	add    $0x18,%esp
	return ;
  80286e:	90                   	nop
}
  80286f:	c9                   	leave  
  802870:	c3                   	ret    

00802871 <gettst>:
uint32 gettst()
{
  802871:	55                   	push   %ebp
  802872:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  802874:	6a 00                	push   $0x0
  802876:	6a 00                	push   $0x0
  802878:	6a 00                	push   $0x0
  80287a:	6a 00                	push   $0x0
  80287c:	6a 00                	push   $0x0
  80287e:	6a 24                	push   $0x24
  802880:	e8 e3 fb ff ff       	call   802468 <syscall>
  802885:	83 c4 18             	add    $0x18,%esp
}
  802888:	c9                   	leave  
  802889:	c3                   	ret    

0080288a <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  80288a:	55                   	push   %ebp
  80288b:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  80288d:	6a 00                	push   $0x0
  80288f:	6a 00                	push   $0x0
  802891:	6a 00                	push   $0x0
  802893:	6a 00                	push   $0x0
  802895:	6a 00                	push   $0x0
  802897:	6a 25                	push   $0x25
  802899:	e8 ca fb ff ff       	call   802468 <syscall>
  80289e:	83 c4 18             	add    $0x18,%esp
  8028a1:	a3 48 50 80 00       	mov    %eax,0x805048
	return uheapPlaceStrategy ;
  8028a6:	a1 48 50 80 00       	mov    0x805048,%eax
}
  8028ab:	c9                   	leave  
  8028ac:	c3                   	ret    

008028ad <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  8028ad:	55                   	push   %ebp
  8028ae:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8028b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8028b3:	a3 48 50 80 00       	mov    %eax,0x805048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8028b8:	6a 00                	push   $0x0
  8028ba:	6a 00                	push   $0x0
  8028bc:	6a 00                	push   $0x0
  8028be:	6a 00                	push   $0x0
  8028c0:	ff 75 08             	pushl  0x8(%ebp)
  8028c3:	6a 26                	push   $0x26
  8028c5:	e8 9e fb ff ff       	call   802468 <syscall>
  8028ca:	83 c4 18             	add    $0x18,%esp
	return ;
  8028cd:	90                   	nop
}
  8028ce:	c9                   	leave  
  8028cf:	c3                   	ret    

008028d0 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8028d0:	55                   	push   %ebp
  8028d1:	89 e5                	mov    %esp,%ebp
  8028d3:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8028d4:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8028d7:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8028da:	8b 55 0c             	mov    0xc(%ebp),%edx
  8028dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8028e0:	6a 00                	push   $0x0
  8028e2:	53                   	push   %ebx
  8028e3:	51                   	push   %ecx
  8028e4:	52                   	push   %edx
  8028e5:	50                   	push   %eax
  8028e6:	6a 27                	push   $0x27
  8028e8:	e8 7b fb ff ff       	call   802468 <syscall>
  8028ed:	83 c4 18             	add    $0x18,%esp
}
  8028f0:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8028f3:	c9                   	leave  
  8028f4:	c3                   	ret    

008028f5 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8028f5:	55                   	push   %ebp
  8028f6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8028f8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8028fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8028fe:	6a 00                	push   $0x0
  802900:	6a 00                	push   $0x0
  802902:	6a 00                	push   $0x0
  802904:	52                   	push   %edx
  802905:	50                   	push   %eax
  802906:	6a 28                	push   $0x28
  802908:	e8 5b fb ff ff       	call   802468 <syscall>
  80290d:	83 c4 18             	add    $0x18,%esp
}
  802910:	c9                   	leave  
  802911:	c3                   	ret    

00802912 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  802912:	55                   	push   %ebp
  802913:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  802915:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802918:	8b 55 0c             	mov    0xc(%ebp),%edx
  80291b:	8b 45 08             	mov    0x8(%ebp),%eax
  80291e:	6a 00                	push   $0x0
  802920:	51                   	push   %ecx
  802921:	ff 75 10             	pushl  0x10(%ebp)
  802924:	52                   	push   %edx
  802925:	50                   	push   %eax
  802926:	6a 29                	push   $0x29
  802928:	e8 3b fb ff ff       	call   802468 <syscall>
  80292d:	83 c4 18             	add    $0x18,%esp
}
  802930:	c9                   	leave  
  802931:	c3                   	ret    

00802932 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  802932:	55                   	push   %ebp
  802933:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  802935:	6a 00                	push   $0x0
  802937:	6a 00                	push   $0x0
  802939:	ff 75 10             	pushl  0x10(%ebp)
  80293c:	ff 75 0c             	pushl  0xc(%ebp)
  80293f:	ff 75 08             	pushl  0x8(%ebp)
  802942:	6a 12                	push   $0x12
  802944:	e8 1f fb ff ff       	call   802468 <syscall>
  802949:	83 c4 18             	add    $0x18,%esp
	return ;
  80294c:	90                   	nop
}
  80294d:	c9                   	leave  
  80294e:	c3                   	ret    

0080294f <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  80294f:	55                   	push   %ebp
  802950:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  802952:	8b 55 0c             	mov    0xc(%ebp),%edx
  802955:	8b 45 08             	mov    0x8(%ebp),%eax
  802958:	6a 00                	push   $0x0
  80295a:	6a 00                	push   $0x0
  80295c:	6a 00                	push   $0x0
  80295e:	52                   	push   %edx
  80295f:	50                   	push   %eax
  802960:	6a 2a                	push   $0x2a
  802962:	e8 01 fb ff ff       	call   802468 <syscall>
  802967:	83 c4 18             	add    $0x18,%esp
	return;
  80296a:	90                   	nop
}
  80296b:	c9                   	leave  
  80296c:	c3                   	ret    

0080296d <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  80296d:	55                   	push   %ebp
  80296e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  802970:	6a 00                	push   $0x0
  802972:	6a 00                	push   $0x0
  802974:	6a 00                	push   $0x0
  802976:	6a 00                	push   $0x0
  802978:	6a 00                	push   $0x0
  80297a:	6a 2b                	push   $0x2b
  80297c:	e8 e7 fa ff ff       	call   802468 <syscall>
  802981:	83 c4 18             	add    $0x18,%esp
}
  802984:	c9                   	leave  
  802985:	c3                   	ret    

00802986 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802986:	55                   	push   %ebp
  802987:	89 e5                	mov    %esp,%ebp
  802989:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  80298c:	83 ec 04             	sub    $0x4,%esp
  80298f:	68 08 44 80 00       	push   $0x804408
  802994:	68 0a 01 00 00       	push   $0x10a
  802999:	68 18 44 80 00       	push   $0x804418
  80299e:	e8 88 e0 ff ff       	call   800a2b <_panic>

008029a3 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  8029a3:	55                   	push   %ebp
  8029a4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  8029a6:	6a 00                	push   $0x0
  8029a8:	6a 00                	push   $0x0
  8029aa:	6a 00                	push   $0x0
  8029ac:	ff 75 0c             	pushl  0xc(%ebp)
  8029af:	ff 75 08             	pushl  0x8(%ebp)
  8029b2:	6a 33                	push   $0x33
  8029b4:	e8 af fa ff ff       	call   802468 <syscall>
  8029b9:	83 c4 18             	add    $0x18,%esp
	return;
  8029bc:	90                   	nop
}
  8029bd:	c9                   	leave  
  8029be:	c3                   	ret    

008029bf <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  8029bf:	55                   	push   %ebp
  8029c0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  8029c2:	6a 00                	push   $0x0
  8029c4:	6a 00                	push   $0x0
  8029c6:	6a 00                	push   $0x0
  8029c8:	ff 75 0c             	pushl  0xc(%ebp)
  8029cb:	ff 75 08             	pushl  0x8(%ebp)
  8029ce:	6a 34                	push   $0x34
  8029d0:	e8 93 fa ff ff       	call   802468 <syscall>
  8029d5:	83 c4 18             	add    $0x18,%esp
	return ;
  8029d8:	90                   	nop
}
  8029d9:	c9                   	leave  
  8029da:	c3                   	ret    

008029db <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  8029db:	55                   	push   %ebp
  8029dc:	89 e5                	mov    %esp,%ebp
  8029de:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8029e1:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  8029e8:	eb 36                	jmp    802a20 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  8029ea:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8029ed:	c1 e0 04             	shl    $0x4,%eax
  8029f0:	05 60 50 80 00       	add    $0x805060,%eax
  8029f5:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8029fb:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8029fe:	c1 e0 04             	shl    $0x4,%eax
  802a01:	05 64 50 80 00       	add    $0x805064,%eax
  802a06:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802a0c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a0f:	c1 e0 04             	shl    $0x4,%eax
  802a12:	05 6c 50 80 00       	add    $0x80506c,%eax
  802a17:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802a1d:	ff 45 fc             	incl   -0x4(%ebp)
  802a20:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  802a24:	7e c4                	jle    8029ea <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802a26:	90                   	nop
  802a27:	c9                   	leave  
  802a28:	c3                   	ret    

00802a29 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  802a29:	55                   	push   %ebp
  802a2a:	89 e5                	mov    %esp,%ebp
  802a2c:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802a2f:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802a36:	eb 24                	jmp    802a5c <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802a38:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a3b:	c1 e0 04             	shl    $0x4,%eax
  802a3e:	05 6c 50 80 00       	add    $0x80506c,%eax
  802a43:	8b 00                	mov    (%eax),%eax
  802a45:	83 ec 04             	sub    $0x4,%esp
  802a48:	50                   	push   %eax
  802a49:	ff 75 f4             	pushl  -0xc(%ebp)
  802a4c:	68 28 44 80 00       	push   $0x804428
  802a51:	e8 a3 e2 ff ff       	call   800cf9 <cprintf>
  802a56:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802a59:	ff 45 f4             	incl   -0xc(%ebp)
  802a5c:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802a60:	7e d6                	jle    802a38 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802a62:	90                   	nop
  802a63:	c9                   	leave  
  802a64:	c3                   	ret    

00802a65 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  802a65:	55                   	push   %ebp
  802a66:	89 e5                	mov    %esp,%ebp
  802a68:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  802a6b:	8b 45 08             	mov    0x8(%ebp),%eax
  802a6e:	83 e8 0a             	sub    $0xa,%eax
  802a71:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  802a74:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a77:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  802a7a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802a7d:	8a 00                	mov    (%eax),%al
  802a7f:	0f b6 c0             	movzbl %al,%eax
  802a82:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  802a85:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a88:	ba 01 00 00 00       	mov    $0x1,%edx
  802a8d:	88 c1                	mov    %al,%cl
  802a8f:	d3 e2                	shl    %cl,%edx
  802a91:	89 d0                	mov    %edx,%eax

}
  802a93:	c9                   	leave  
  802a94:	c3                   	ret    

00802a95 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  802a95:	55                   	push   %ebp
  802a96:	89 e5                	mov    %esp,%ebp
  802a98:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  802a9b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802a9f:	75 0a                	jne    802aab <alloc_block+0x16>
  802aa1:	b8 00 00 00 00       	mov    $0x0,%eax
  802aa6:	e9 9e 04 00 00       	jmp    802f49 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  802aab:	8b 45 08             	mov    0x8(%ebp),%eax
  802aae:	83 c0 0a             	add    $0xa,%eax
  802ab1:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802ab4:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802abb:	eb 1e                	jmp    802adb <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  802abd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ac0:	ba 01 00 00 00       	mov    $0x1,%edx
  802ac5:	88 c1                	mov    %al,%cl
  802ac7:	d3 e2                	shl    %cl,%edx
  802ac9:	89 d0                	mov    %edx,%eax
  802acb:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802ace:	72 08                	jb     802ad8 <alloc_block+0x43>
			level=i;
  802ad0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ad3:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802ad6:	eb 09                	jmp    802ae1 <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802ad8:	ff 45 f0             	incl   -0x10(%ebp)
  802adb:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802adf:	7e dc                	jle    802abd <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  802ae1:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802ae8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802aeb:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  802aee:	eb 23                	jmp    802b13 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  802af0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802af3:	c1 e0 04             	shl    $0x4,%eax
  802af6:	05 6c 50 80 00       	add    $0x80506c,%eax
  802afb:	8b 00                	mov    (%eax),%eax
  802afd:	85 c0                	test   %eax,%eax
  802aff:	74 0f                	je     802b10 <alloc_block+0x7b>
			found = 1;
  802b01:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  802b08:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802b0b:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  802b0e:	eb 09                	jmp    802b19 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802b10:	ff 45 e4             	incl   -0x1c(%ebp)
  802b13:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  802b17:	7e d7                	jle    802af0 <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  802b19:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802b1d:	0f 85 4e 03 00 00    	jne    802e71 <alloc_block+0x3dc>

		void *address = create_buddy_space();
  802b23:	e8 46 f2 ff ff       	call   801d6e <create_buddy_space>
  802b28:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  802b2b:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802b2f:	75 0a                	jne    802b3b <alloc_block+0xa6>
  802b31:	b8 00 00 00 00       	mov    $0x0,%eax
  802b36:	e9 0e 04 00 00       	jmp    802f49 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  802b3b:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802b3e:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  802b41:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802b44:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802b47:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802b4a:	05 00 08 00 00       	add    $0x800,%eax
  802b4f:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  802b52:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802b55:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  802b58:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b5b:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  802b5f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b62:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  802b65:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b68:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  802b6c:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b6f:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  802b72:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  802b76:	75 14                	jne    802b8c <alloc_block+0xf7>
  802b78:	83 ec 04             	sub    $0x4,%esp
  802b7b:	68 38 44 80 00       	push   $0x804438
  802b80:	6a 5a                	push   $0x5a
  802b82:	68 5b 44 80 00       	push   $0x80445b
  802b87:	e8 9f de ff ff       	call   800a2b <_panic>
  802b8c:	8b 15 10 51 80 00    	mov    0x805110,%edx
  802b92:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b95:	89 50 02             	mov    %edx,0x2(%eax)
  802b98:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b9b:	8b 40 02             	mov    0x2(%eax),%eax
  802b9e:	85 c0                	test   %eax,%eax
  802ba0:	74 0d                	je     802baf <alloc_block+0x11a>
  802ba2:	a1 10 51 80 00       	mov    0x805110,%eax
  802ba7:	8b 55 cc             	mov    -0x34(%ebp),%edx
  802baa:	89 50 06             	mov    %edx,0x6(%eax)
  802bad:	eb 08                	jmp    802bb7 <alloc_block+0x122>
  802baf:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802bb2:	a3 14 51 80 00       	mov    %eax,0x805114
  802bb7:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802bba:	a3 10 51 80 00       	mov    %eax,0x805110
  802bbf:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802bc2:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802bc9:	a1 1c 51 80 00       	mov    0x80511c,%eax
  802bce:	40                   	inc    %eax
  802bcf:	a3 1c 51 80 00       	mov    %eax,0x80511c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  802bd4:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802bd8:	75 14                	jne    802bee <alloc_block+0x159>
  802bda:	83 ec 04             	sub    $0x4,%esp
  802bdd:	68 38 44 80 00       	push   $0x804438
  802be2:	6a 5b                	push   $0x5b
  802be4:	68 5b 44 80 00       	push   $0x80445b
  802be9:	e8 3d de ff ff       	call   800a2b <_panic>
  802bee:	8b 15 10 51 80 00    	mov    0x805110,%edx
  802bf4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bf7:	89 50 02             	mov    %edx,0x2(%eax)
  802bfa:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bfd:	8b 40 02             	mov    0x2(%eax),%eax
  802c00:	85 c0                	test   %eax,%eax
  802c02:	74 0d                	je     802c11 <alloc_block+0x17c>
  802c04:	a1 10 51 80 00       	mov    0x805110,%eax
  802c09:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802c0c:	89 50 06             	mov    %edx,0x6(%eax)
  802c0f:	eb 08                	jmp    802c19 <alloc_block+0x184>
  802c11:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c14:	a3 14 51 80 00       	mov    %eax,0x805114
  802c19:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c1c:	a3 10 51 80 00       	mov    %eax,0x805110
  802c21:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c24:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802c2b:	a1 1c 51 80 00       	mov    0x80511c,%eax
  802c30:	40                   	inc    %eax
  802c31:	a3 1c 51 80 00       	mov    %eax,0x80511c
		first_free_level=BUDDY_UPPER_LEVEL;
  802c36:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  802c3d:	e9 2f 02 00 00       	jmp    802e71 <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  802c42:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c45:	c1 e0 04             	shl    $0x4,%eax
  802c48:	05 60 50 80 00       	add    $0x805060,%eax
  802c4d:	8b 00                	mov    (%eax),%eax
  802c4f:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  802c52:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802c56:	75 14                	jne    802c6c <alloc_block+0x1d7>
  802c58:	83 ec 04             	sub    $0x4,%esp
  802c5b:	68 73 44 80 00       	push   $0x804473
  802c60:	6a 62                	push   $0x62
  802c62:	68 5b 44 80 00       	push   $0x80445b
  802c67:	e8 bf dd ff ff       	call   800a2b <_panic>
  802c6c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c6f:	8b 40 02             	mov    0x2(%eax),%eax
  802c72:	85 c0                	test   %eax,%eax
  802c74:	74 11                	je     802c87 <alloc_block+0x1f2>
  802c76:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c79:	8b 40 02             	mov    0x2(%eax),%eax
  802c7c:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802c7f:	8b 52 06             	mov    0x6(%edx),%edx
  802c82:	89 50 06             	mov    %edx,0x6(%eax)
  802c85:	eb 14                	jmp    802c9b <alloc_block+0x206>
  802c87:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c8a:	8b 40 06             	mov    0x6(%eax),%eax
  802c8d:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802c90:	c1 e2 04             	shl    $0x4,%edx
  802c93:	81 c2 64 50 80 00    	add    $0x805064,%edx
  802c99:	89 02                	mov    %eax,(%edx)
  802c9b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c9e:	8b 40 06             	mov    0x6(%eax),%eax
  802ca1:	85 c0                	test   %eax,%eax
  802ca3:	74 11                	je     802cb6 <alloc_block+0x221>
  802ca5:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ca8:	8b 40 06             	mov    0x6(%eax),%eax
  802cab:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802cae:	8b 52 02             	mov    0x2(%edx),%edx
  802cb1:	89 50 02             	mov    %edx,0x2(%eax)
  802cb4:	eb 14                	jmp    802cca <alloc_block+0x235>
  802cb6:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802cb9:	8b 40 02             	mov    0x2(%eax),%eax
  802cbc:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802cbf:	c1 e2 04             	shl    $0x4,%edx
  802cc2:	81 c2 60 50 80 00    	add    $0x805060,%edx
  802cc8:	89 02                	mov    %eax,(%edx)
  802cca:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ccd:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802cd4:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802cd7:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802cde:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ce1:	c1 e0 04             	shl    $0x4,%eax
  802ce4:	05 6c 50 80 00       	add    $0x80506c,%eax
  802ce9:	8b 00                	mov    (%eax),%eax
  802ceb:	8d 50 ff             	lea    -0x1(%eax),%edx
  802cee:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cf1:	c1 e0 04             	shl    $0x4,%eax
  802cf4:	05 6c 50 80 00       	add    $0x80506c,%eax
  802cf9:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  802cfb:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cfe:	48                   	dec    %eax
  802cff:	ba 01 00 00 00       	mov    $0x1,%edx
  802d04:	88 c1                	mov    %al,%cl
  802d06:	d3 e2                	shl    %cl,%edx
  802d08:	89 d0                	mov    %edx,%eax
  802d0a:	89 c2                	mov    %eax,%edx
  802d0c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d0f:	31 d0                	xor    %edx,%eax
  802d11:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  802d14:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d17:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  802d1a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d1d:	8d 50 ff             	lea    -0x1(%eax),%edx
  802d20:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802d23:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  802d25:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802d28:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  802d2c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d2f:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802d33:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d36:	8d 50 ff             	lea    -0x1(%eax),%edx
  802d39:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d3c:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  802d3e:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802d42:	75 14                	jne    802d58 <alloc_block+0x2c3>
  802d44:	83 ec 04             	sub    $0x4,%esp
  802d47:	68 38 44 80 00       	push   $0x804438
  802d4c:	6a 69                	push   $0x69
  802d4e:	68 5b 44 80 00       	push   $0x80445b
  802d53:	e8 d3 dc ff ff       	call   800a2b <_panic>
  802d58:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d5b:	48                   	dec    %eax
  802d5c:	c1 e0 04             	shl    $0x4,%eax
  802d5f:	05 60 50 80 00       	add    $0x805060,%eax
  802d64:	8b 10                	mov    (%eax),%edx
  802d66:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802d69:	89 50 02             	mov    %edx,0x2(%eax)
  802d6c:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802d6f:	8b 40 02             	mov    0x2(%eax),%eax
  802d72:	85 c0                	test   %eax,%eax
  802d74:	74 16                	je     802d8c <alloc_block+0x2f7>
  802d76:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d79:	48                   	dec    %eax
  802d7a:	c1 e0 04             	shl    $0x4,%eax
  802d7d:	05 60 50 80 00       	add    $0x805060,%eax
  802d82:	8b 00                	mov    (%eax),%eax
  802d84:	8b 55 c0             	mov    -0x40(%ebp),%edx
  802d87:	89 50 06             	mov    %edx,0x6(%eax)
  802d8a:	eb 12                	jmp    802d9e <alloc_block+0x309>
  802d8c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d8f:	48                   	dec    %eax
  802d90:	c1 e0 04             	shl    $0x4,%eax
  802d93:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  802d99:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802d9c:	89 02                	mov    %eax,(%edx)
  802d9e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802da1:	48                   	dec    %eax
  802da2:	c1 e0 04             	shl    $0x4,%eax
  802da5:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  802dab:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802dae:	89 02                	mov    %eax,(%edx)
  802db0:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802db3:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802dba:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802dbd:	48                   	dec    %eax
  802dbe:	89 c2                	mov    %eax,%edx
  802dc0:	c1 e2 04             	shl    $0x4,%edx
  802dc3:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  802dc9:	8b 12                	mov    (%edx),%edx
  802dcb:	42                   	inc    %edx
  802dcc:	c1 e0 04             	shl    $0x4,%eax
  802dcf:	05 6c 50 80 00       	add    $0x80506c,%eax
  802dd4:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  802dd6:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802dda:	75 14                	jne    802df0 <alloc_block+0x35b>
  802ddc:	83 ec 04             	sub    $0x4,%esp
  802ddf:	68 38 44 80 00       	push   $0x804438
  802de4:	6a 6a                	push   $0x6a
  802de6:	68 5b 44 80 00       	push   $0x80445b
  802deb:	e8 3b dc ff ff       	call   800a2b <_panic>
  802df0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802df3:	48                   	dec    %eax
  802df4:	c1 e0 04             	shl    $0x4,%eax
  802df7:	05 60 50 80 00       	add    $0x805060,%eax
  802dfc:	8b 10                	mov    (%eax),%edx
  802dfe:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e01:	89 50 02             	mov    %edx,0x2(%eax)
  802e04:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e07:	8b 40 02             	mov    0x2(%eax),%eax
  802e0a:	85 c0                	test   %eax,%eax
  802e0c:	74 16                	je     802e24 <alloc_block+0x38f>
  802e0e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e11:	48                   	dec    %eax
  802e12:	c1 e0 04             	shl    $0x4,%eax
  802e15:	05 60 50 80 00       	add    $0x805060,%eax
  802e1a:	8b 00                	mov    (%eax),%eax
  802e1c:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802e1f:	89 50 06             	mov    %edx,0x6(%eax)
  802e22:	eb 12                	jmp    802e36 <alloc_block+0x3a1>
  802e24:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e27:	48                   	dec    %eax
  802e28:	c1 e0 04             	shl    $0x4,%eax
  802e2b:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  802e31:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e34:	89 02                	mov    %eax,(%edx)
  802e36:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e39:	48                   	dec    %eax
  802e3a:	c1 e0 04             	shl    $0x4,%eax
  802e3d:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  802e43:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e46:	89 02                	mov    %eax,(%edx)
  802e48:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e4b:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802e52:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e55:	48                   	dec    %eax
  802e56:	89 c2                	mov    %eax,%edx
  802e58:	c1 e2 04             	shl    $0x4,%edx
  802e5b:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  802e61:	8b 12                	mov    (%edx),%edx
  802e63:	42                   	inc    %edx
  802e64:	c1 e0 04             	shl    $0x4,%eax
  802e67:	05 6c 50 80 00       	add    $0x80506c,%eax
  802e6c:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  802e6e:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  802e71:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e74:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802e77:	0f 87 c5 fd ff ff    	ja     802c42 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  802e7d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e80:	c1 e0 04             	shl    $0x4,%eax
  802e83:	05 60 50 80 00       	add    $0x805060,%eax
  802e88:	8b 00                	mov    (%eax),%eax
  802e8a:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  802e8d:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  802e91:	75 14                	jne    802ea7 <alloc_block+0x412>
  802e93:	83 ec 04             	sub    $0x4,%esp
  802e96:	68 73 44 80 00       	push   $0x804473
  802e9b:	6a 6e                	push   $0x6e
  802e9d:	68 5b 44 80 00       	push   $0x80445b
  802ea2:	e8 84 db ff ff       	call   800a2b <_panic>
  802ea7:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802eaa:	8b 40 02             	mov    0x2(%eax),%eax
  802ead:	85 c0                	test   %eax,%eax
  802eaf:	74 11                	je     802ec2 <alloc_block+0x42d>
  802eb1:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802eb4:	8b 40 02             	mov    0x2(%eax),%eax
  802eb7:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802eba:	8b 52 06             	mov    0x6(%edx),%edx
  802ebd:	89 50 06             	mov    %edx,0x6(%eax)
  802ec0:	eb 14                	jmp    802ed6 <alloc_block+0x441>
  802ec2:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802ec5:	8b 40 06             	mov    0x6(%eax),%eax
  802ec8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802ecb:	c1 e2 04             	shl    $0x4,%edx
  802ece:	81 c2 64 50 80 00    	add    $0x805064,%edx
  802ed4:	89 02                	mov    %eax,(%edx)
  802ed6:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802ed9:	8b 40 06             	mov    0x6(%eax),%eax
  802edc:	85 c0                	test   %eax,%eax
  802ede:	74 11                	je     802ef1 <alloc_block+0x45c>
  802ee0:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802ee3:	8b 40 06             	mov    0x6(%eax),%eax
  802ee6:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802ee9:	8b 52 02             	mov    0x2(%edx),%edx
  802eec:	89 50 02             	mov    %edx,0x2(%eax)
  802eef:	eb 14                	jmp    802f05 <alloc_block+0x470>
  802ef1:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802ef4:	8b 40 02             	mov    0x2(%eax),%eax
  802ef7:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802efa:	c1 e2 04             	shl    $0x4,%edx
  802efd:	81 c2 60 50 80 00    	add    $0x805060,%edx
  802f03:	89 02                	mov    %eax,(%edx)
  802f05:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802f08:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802f0f:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802f12:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802f19:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f1c:	c1 e0 04             	shl    $0x4,%eax
  802f1f:	05 6c 50 80 00       	add    $0x80506c,%eax
  802f24:	8b 00                	mov    (%eax),%eax
  802f26:	8d 50 ff             	lea    -0x1(%eax),%edx
  802f29:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f2c:	c1 e0 04             	shl    $0x4,%eax
  802f2f:	05 6c 50 80 00       	add    $0x80506c,%eax
  802f34:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  802f36:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802f39:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  802f3d:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802f40:	83 c0 0a             	add    $0xa,%eax
  802f43:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  802f46:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  802f49:	c9                   	leave  
  802f4a:	c3                   	ret    

00802f4b <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  802f4b:	55                   	push   %ebp
  802f4c:	89 e5                	mov    %esp,%ebp
  802f4e:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  802f51:	8b 45 08             	mov    0x8(%ebp),%eax
  802f54:	83 e8 0a             	sub    $0xa,%eax
  802f57:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  802f5a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f5d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  802f60:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f63:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802f67:	e9 1a 01 00 00       	jmp    803086 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802f6c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f6f:	83 c0 0a             	add    $0xa,%eax
  802f72:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  802f75:	ff 75 ec             	pushl  -0x14(%ebp)
  802f78:	e8 e8 fa ff ff       	call   802a65 <get_block_size>
  802f7d:	83 c4 04             	add    $0x4,%esp
  802f80:	33 45 f4             	xor    -0xc(%ebp),%eax
  802f83:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  802f86:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f89:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  802f8c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f8f:	8a 40 01             	mov    0x1(%eax),%al
  802f92:	3c 01                	cmp    $0x1,%al
  802f94:	0f 85 f9 00 00 00    	jne    803093 <free_block+0x148>
  802f9a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f9d:	8a 10                	mov    (%eax),%dl
  802f9f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fa2:	8a 00                	mov    (%eax),%al
  802fa4:	38 c2                	cmp    %al,%dl
  802fa6:	0f 85 e7 00 00 00    	jne    803093 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  802fac:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802faf:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802fb2:	73 06                	jae    802fba <free_block+0x6f>
  802fb4:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802fb7:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  802fba:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802fbe:	75 17                	jne    802fd7 <free_block+0x8c>
  802fc0:	83 ec 04             	sub    $0x4,%esp
  802fc3:	68 73 44 80 00       	push   $0x804473
  802fc8:	68 83 00 00 00       	push   $0x83
  802fcd:	68 5b 44 80 00       	push   $0x80445b
  802fd2:	e8 54 da ff ff       	call   800a2b <_panic>
  802fd7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fda:	8b 40 02             	mov    0x2(%eax),%eax
  802fdd:	85 c0                	test   %eax,%eax
  802fdf:	74 11                	je     802ff2 <free_block+0xa7>
  802fe1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fe4:	8b 40 02             	mov    0x2(%eax),%eax
  802fe7:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802fea:	8b 52 06             	mov    0x6(%edx),%edx
  802fed:	89 50 06             	mov    %edx,0x6(%eax)
  802ff0:	eb 19                	jmp    80300b <free_block+0xc0>
  802ff2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ff5:	8a 00                	mov    (%eax),%al
  802ff7:	0f b6 d0             	movzbl %al,%edx
  802ffa:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ffd:	8b 40 06             	mov    0x6(%eax),%eax
  803000:	c1 e2 04             	shl    $0x4,%edx
  803003:	81 c2 64 50 80 00    	add    $0x805064,%edx
  803009:	89 02                	mov    %eax,(%edx)
  80300b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80300e:	8b 40 06             	mov    0x6(%eax),%eax
  803011:	85 c0                	test   %eax,%eax
  803013:	74 11                	je     803026 <free_block+0xdb>
  803015:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803018:	8b 40 06             	mov    0x6(%eax),%eax
  80301b:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80301e:	8b 52 02             	mov    0x2(%edx),%edx
  803021:	89 50 02             	mov    %edx,0x2(%eax)
  803024:	eb 19                	jmp    80303f <free_block+0xf4>
  803026:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803029:	8a 00                	mov    (%eax),%al
  80302b:	0f b6 d0             	movzbl %al,%edx
  80302e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803031:	8b 40 02             	mov    0x2(%eax),%eax
  803034:	c1 e2 04             	shl    $0x4,%edx
  803037:	81 c2 60 50 80 00    	add    $0x805060,%edx
  80303d:	89 02                	mov    %eax,(%edx)
  80303f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803042:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803049:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80304c:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803053:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803056:	8a 00                	mov    (%eax),%al
  803058:	0f b6 c0             	movzbl %al,%eax
  80305b:	89 c2                	mov    %eax,%edx
  80305d:	c1 e2 04             	shl    $0x4,%edx
  803060:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  803066:	8b 12                	mov    (%edx),%edx
  803068:	4a                   	dec    %edx
  803069:	c1 e0 04             	shl    $0x4,%eax
  80306c:	05 6c 50 80 00       	add    $0x80506c,%eax
  803071:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  803073:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803076:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  803079:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80307c:	8a 00                	mov    (%eax),%al
  80307e:	8d 50 01             	lea    0x1(%eax),%edx
  803081:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803084:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  803086:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803089:	8a 00                	mov    (%eax),%al
  80308b:	3c 0b                	cmp    $0xb,%al
  80308d:	0f 86 d9 fe ff ff    	jbe    802f6c <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  803093:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803096:	8a 00                	mov    (%eax),%al
  803098:	3c 0b                	cmp    $0xb,%al
  80309a:	76 1c                	jbe    8030b8 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  80309c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80309f:	83 c0 0a             	add    $0xa,%eax
  8030a2:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  8030a5:	83 ec 0c             	sub    $0xc,%esp
  8030a8:	ff 75 e0             	pushl  -0x20(%ebp)
  8030ab:	e8 08 ed ff ff       	call   801db8 <delete_buddy_space>
  8030b0:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  8030b3:	e9 af 00 00 00       	jmp    803167 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  8030b8:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8030bc:	75 17                	jne    8030d5 <free_block+0x18a>
  8030be:	83 ec 04             	sub    $0x4,%esp
  8030c1:	68 38 44 80 00       	push   $0x804438
  8030c6:	68 8d 00 00 00       	push   $0x8d
  8030cb:	68 5b 44 80 00       	push   $0x80445b
  8030d0:	e8 56 d9 ff ff       	call   800a2b <_panic>
  8030d5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030d8:	8a 00                	mov    (%eax),%al
  8030da:	0f b6 c0             	movzbl %al,%eax
  8030dd:	c1 e0 04             	shl    $0x4,%eax
  8030e0:	05 60 50 80 00       	add    $0x805060,%eax
  8030e5:	8b 10                	mov    (%eax),%edx
  8030e7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030ea:	89 50 02             	mov    %edx,0x2(%eax)
  8030ed:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030f0:	8b 40 02             	mov    0x2(%eax),%eax
  8030f3:	85 c0                	test   %eax,%eax
  8030f5:	74 1a                	je     803111 <free_block+0x1c6>
  8030f7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030fa:	8a 00                	mov    (%eax),%al
  8030fc:	0f b6 c0             	movzbl %al,%eax
  8030ff:	c1 e0 04             	shl    $0x4,%eax
  803102:	05 60 50 80 00       	add    $0x805060,%eax
  803107:	8b 00                	mov    (%eax),%eax
  803109:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80310c:	89 50 06             	mov    %edx,0x6(%eax)
  80310f:	eb 16                	jmp    803127 <free_block+0x1dc>
  803111:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803114:	8a 00                	mov    (%eax),%al
  803116:	0f b6 c0             	movzbl %al,%eax
  803119:	c1 e0 04             	shl    $0x4,%eax
  80311c:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  803122:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803125:	89 02                	mov    %eax,(%edx)
  803127:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80312a:	8a 00                	mov    (%eax),%al
  80312c:	0f b6 c0             	movzbl %al,%eax
  80312f:	c1 e0 04             	shl    $0x4,%eax
  803132:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  803138:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80313b:	89 02                	mov    %eax,(%edx)
  80313d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803140:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803147:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80314a:	8a 00                	mov    (%eax),%al
  80314c:	0f b6 c0             	movzbl %al,%eax
  80314f:	89 c2                	mov    %eax,%edx
  803151:	c1 e2 04             	shl    $0x4,%edx
  803154:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  80315a:	8b 12                	mov    (%edx),%edx
  80315c:	42                   	inc    %edx
  80315d:	c1 e0 04             	shl    $0x4,%eax
  803160:	05 6c 50 80 00       	add    $0x80506c,%eax
  803165:	89 10                	mov    %edx,(%eax)
}
  803167:	90                   	nop
  803168:	c9                   	leave  
  803169:	c3                   	ret    

0080316a <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  80316a:	55                   	push   %ebp
  80316b:	89 e5                	mov    %esp,%ebp
  80316d:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if(va==NULL) return alloc_block(newSize);
  803170:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803174:	75 13                	jne    803189 <realloc_block+0x1f>
  803176:	83 ec 0c             	sub    $0xc,%esp
  803179:	ff 75 0c             	pushl  0xc(%ebp)
  80317c:	e8 14 f9 ff ff       	call   802a95 <alloc_block>
  803181:	83 c4 10             	add    $0x10,%esp
  803184:	e9 a7 03 00 00       	jmp    803530 <realloc_block+0x3c6>
	if(newSize==0){
  803189:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80318d:	75 18                	jne    8031a7 <realloc_block+0x3d>
		free_block(va);
  80318f:	83 ec 0c             	sub    $0xc,%esp
  803192:	ff 75 08             	pushl  0x8(%ebp)
  803195:	e8 b1 fd ff ff       	call   802f4b <free_block>
  80319a:	83 c4 10             	add    $0x10,%esp
		return NULL;
  80319d:	b8 00 00 00 00       	mov    $0x0,%eax
  8031a2:	e9 89 03 00 00       	jmp    803530 <realloc_block+0x3c6>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
  8031a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8031aa:	83 e8 0a             	sub    $0xa,%eax
  8031ad:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
  8031b0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8031b3:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 real_size= newSize+META_DATA_SIZE;
  8031b6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8031b9:	83 c0 0a             	add    $0xa,%eax
  8031bc:	89 45 dc             	mov    %eax,-0x24(%ebp)
	int needed_level=-1;
  8031bf:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  8031c6:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  8031cd:	eb 1e                	jmp    8031ed <realloc_block+0x83>
		if(BLOCK_SIZE(i)>=real_size){
  8031cf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031d2:	ba 01 00 00 00       	mov    $0x1,%edx
  8031d7:	88 c1                	mov    %al,%cl
  8031d9:	d3 e2                	shl    %cl,%edx
  8031db:	89 d0                	mov    %edx,%eax
  8031dd:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8031e0:	72 08                	jb     8031ea <realloc_block+0x80>
			needed_level=i;
  8031e2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031e5:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  8031e8:	eb 09                	jmp    8031f3 <realloc_block+0x89>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
	uint32 real_size= newSize+META_DATA_SIZE;
	int needed_level=-1;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  8031ea:	ff 45 f0             	incl   -0x10(%ebp)
  8031ed:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  8031f1:	7e dc                	jle    8031cf <realloc_block+0x65>
		if(BLOCK_SIZE(i)>=real_size){
			needed_level=i;
			break;
		}
	}
	if(needed_level==-1) return NULL;
  8031f3:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  8031f7:	75 0a                	jne    803203 <realloc_block+0x99>
  8031f9:	b8 00 00 00 00       	mov    $0x0,%eax
  8031fe:	e9 2d 03 00 00       	jmp    803530 <realloc_block+0x3c6>
	if(needed_level<=cur->level){
  803203:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803206:	8a 00                	mov    (%eax),%al
  803208:	0f b6 c0             	movzbl %al,%eax
  80320b:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80320e:	0f 8c 0b 01 00 00    	jl     80331f <realloc_block+0x1b5>
		while(cur->level>needed_level){
  803214:	e9 ed 00 00 00       	jmp    803306 <realloc_block+0x19c>
			uint32 baddress= (address^BLOCK_SIZE((cur->level-1)));
  803219:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80321c:	8a 00                	mov    (%eax),%al
  80321e:	0f b6 c0             	movzbl %al,%eax
  803221:	48                   	dec    %eax
  803222:	ba 01 00 00 00       	mov    $0x1,%edx
  803227:	88 c1                	mov    %al,%cl
  803229:	d3 e2                	shl    %cl,%edx
  80322b:	89 d0                	mov    %edx,%eax
  80322d:	33 45 e4             	xor    -0x1c(%ebp),%eax
  803230:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)baddress;
  803233:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803236:	89 45 d4             	mov    %eax,-0x2c(%ebp)
			cur->level--;
  803239:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80323c:	8a 00                	mov    (%eax),%al
  80323e:	8d 50 ff             	lea    -0x1(%eax),%edx
  803241:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803244:	88 10                	mov    %dl,(%eax)
			buddy->level=cur->level;
  803246:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803249:	8a 10                	mov    (%eax),%dl
  80324b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80324e:	88 10                	mov    %dl,(%eax)
			buddy->is_free=1;
  803250:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803253:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
  803257:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  80325b:	75 17                	jne    803274 <realloc_block+0x10a>
  80325d:	83 ec 04             	sub    $0x4,%esp
  803260:	68 38 44 80 00       	push   $0x804438
  803265:	68 b4 00 00 00       	push   $0xb4
  80326a:	68 5b 44 80 00       	push   $0x80445b
  80326f:	e8 b7 d7 ff ff       	call   800a2b <_panic>
  803274:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803277:	8a 00                	mov    (%eax),%al
  803279:	0f b6 c0             	movzbl %al,%eax
  80327c:	c1 e0 04             	shl    $0x4,%eax
  80327f:	05 60 50 80 00       	add    $0x805060,%eax
  803284:	8b 10                	mov    (%eax),%edx
  803286:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803289:	89 50 02             	mov    %edx,0x2(%eax)
  80328c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80328f:	8b 40 02             	mov    0x2(%eax),%eax
  803292:	85 c0                	test   %eax,%eax
  803294:	74 1a                	je     8032b0 <realloc_block+0x146>
  803296:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803299:	8a 00                	mov    (%eax),%al
  80329b:	0f b6 c0             	movzbl %al,%eax
  80329e:	c1 e0 04             	shl    $0x4,%eax
  8032a1:	05 60 50 80 00       	add    $0x805060,%eax
  8032a6:	8b 00                	mov    (%eax),%eax
  8032a8:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8032ab:	89 50 06             	mov    %edx,0x6(%eax)
  8032ae:	eb 16                	jmp    8032c6 <realloc_block+0x15c>
  8032b0:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8032b3:	8a 00                	mov    (%eax),%al
  8032b5:	0f b6 c0             	movzbl %al,%eax
  8032b8:	c1 e0 04             	shl    $0x4,%eax
  8032bb:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  8032c1:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8032c4:	89 02                	mov    %eax,(%edx)
  8032c6:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8032c9:	8a 00                	mov    (%eax),%al
  8032cb:	0f b6 c0             	movzbl %al,%eax
  8032ce:	c1 e0 04             	shl    $0x4,%eax
  8032d1:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  8032d7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8032da:	89 02                	mov    %eax,(%edx)
  8032dc:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8032df:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8032e6:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8032e9:	8a 00                	mov    (%eax),%al
  8032eb:	0f b6 c0             	movzbl %al,%eax
  8032ee:	89 c2                	mov    %eax,%edx
  8032f0:	c1 e2 04             	shl    $0x4,%edx
  8032f3:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  8032f9:	8b 12                	mov    (%edx),%edx
  8032fb:	42                   	inc    %edx
  8032fc:	c1 e0 04             	shl    $0x4,%eax
  8032ff:	05 6c 50 80 00       	add    $0x80506c,%eax
  803304:	89 10                	mov    %edx,(%eax)
			break;
		}
	}
	if(needed_level==-1) return NULL;
	if(needed_level<=cur->level){
		while(cur->level>needed_level){
  803306:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803309:	8a 00                	mov    (%eax),%al
  80330b:	0f b6 c0             	movzbl %al,%eax
  80330e:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803311:	0f 8f 02 ff ff ff    	jg     803219 <realloc_block+0xaf>
			cur->level--;
			buddy->level=cur->level;
			buddy->is_free=1;
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
		}
		return va;
  803317:	8b 45 08             	mov    0x8(%ebp),%eax
  80331a:	e9 11 02 00 00       	jmp    803530 <realloc_block+0x3c6>
	}
	uint32 check_address=address;
  80331f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803322:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int check_level=cur->level;
  803325:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803328:	8a 00                	mov    (%eax),%al
  80332a:	0f b6 c0             	movzbl %al,%eax
  80332d:	89 45 e8             	mov    %eax,-0x18(%ebp)
	while(check_level<needed_level){
  803330:	eb 42                	jmp    803374 <realloc_block+0x20a>
		uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  803332:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803335:	ba 01 00 00 00       	mov    $0x1,%edx
  80333a:	88 c1                	mov    %al,%cl
  80333c:	d3 e2                	shl    %cl,%edx
  80333e:	89 d0                	mov    %edx,%eax
  803340:	33 45 ec             	xor    -0x14(%ebp),%eax
  803343:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  803346:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803349:	89 45 cc             	mov    %eax,-0x34(%ebp)
		if(buddy->is_free==1 && buddy->level==check_level){
  80334c:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80334f:	8a 40 01             	mov    0x1(%eax),%al
  803352:	3c 01                	cmp    $0x1,%al
  803354:	75 26                	jne    80337c <realloc_block+0x212>
  803356:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803359:	8a 00                	mov    (%eax),%al
  80335b:	0f b6 c0             	movzbl %al,%eax
  80335e:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  803361:	75 19                	jne    80337c <realloc_block+0x212>
			if(buddy_address<check_address) check_address=buddy_address;
  803363:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803366:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  803369:	73 06                	jae    803371 <realloc_block+0x207>
  80336b:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80336e:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  803371:	ff 45 e8             	incl   -0x18(%ebp)
		}
		return va;
	}
	uint32 check_address=address;
	int check_level=cur->level;
	while(check_level<needed_level){
  803374:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803377:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80337a:	7c b6                	jl     803332 <realloc_block+0x1c8>
			check_level++;
		}
		else break;

	}
	if(check_level==needed_level){
  80337c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80337f:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803382:	0f 85 56 01 00 00    	jne    8034de <realloc_block+0x374>
		check_address=address;
  803388:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80338b:	89 45 ec             	mov    %eax,-0x14(%ebp)
		check_level=cur->level;
  80338e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803391:	8a 00                	mov    (%eax),%al
  803393:	0f b6 c0             	movzbl %al,%eax
  803396:	89 45 e8             	mov    %eax,-0x18(%ebp)
		while(check_level<needed_level){
  803399:	e9 e4 00 00 00       	jmp    803482 <realloc_block+0x318>
			uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  80339e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8033a1:	ba 01 00 00 00       	mov    $0x1,%edx
  8033a6:	88 c1                	mov    %al,%cl
  8033a8:	d3 e2                	shl    %cl,%edx
  8033aa:	89 d0                	mov    %edx,%eax
  8033ac:	33 45 ec             	xor    -0x14(%ebp),%eax
  8033af:	89 45 c8             	mov    %eax,-0x38(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  8033b2:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8033b5:	89 45 c4             	mov    %eax,-0x3c(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  8033b8:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  8033bc:	75 17                	jne    8033d5 <realloc_block+0x26b>
  8033be:	83 ec 04             	sub    $0x4,%esp
  8033c1:	68 73 44 80 00       	push   $0x804473
  8033c6:	68 ca 00 00 00       	push   $0xca
  8033cb:	68 5b 44 80 00       	push   $0x80445b
  8033d0:	e8 56 d6 ff ff       	call   800a2b <_panic>
  8033d5:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8033d8:	8b 40 02             	mov    0x2(%eax),%eax
  8033db:	85 c0                	test   %eax,%eax
  8033dd:	74 11                	je     8033f0 <realloc_block+0x286>
  8033df:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8033e2:	8b 40 02             	mov    0x2(%eax),%eax
  8033e5:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  8033e8:	8b 52 06             	mov    0x6(%edx),%edx
  8033eb:	89 50 06             	mov    %edx,0x6(%eax)
  8033ee:	eb 19                	jmp    803409 <realloc_block+0x29f>
  8033f0:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8033f3:	8a 00                	mov    (%eax),%al
  8033f5:	0f b6 d0             	movzbl %al,%edx
  8033f8:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8033fb:	8b 40 06             	mov    0x6(%eax),%eax
  8033fe:	c1 e2 04             	shl    $0x4,%edx
  803401:	81 c2 64 50 80 00    	add    $0x805064,%edx
  803407:	89 02                	mov    %eax,(%edx)
  803409:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80340c:	8b 40 06             	mov    0x6(%eax),%eax
  80340f:	85 c0                	test   %eax,%eax
  803411:	74 11                	je     803424 <realloc_block+0x2ba>
  803413:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803416:	8b 40 06             	mov    0x6(%eax),%eax
  803419:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  80341c:	8b 52 02             	mov    0x2(%edx),%edx
  80341f:	89 50 02             	mov    %edx,0x2(%eax)
  803422:	eb 19                	jmp    80343d <realloc_block+0x2d3>
  803424:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803427:	8a 00                	mov    (%eax),%al
  803429:	0f b6 d0             	movzbl %al,%edx
  80342c:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80342f:	8b 40 02             	mov    0x2(%eax),%eax
  803432:	c1 e2 04             	shl    $0x4,%edx
  803435:	81 c2 60 50 80 00    	add    $0x805060,%edx
  80343b:	89 02                	mov    %eax,(%edx)
  80343d:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803440:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803447:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80344a:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803451:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803454:	8a 00                	mov    (%eax),%al
  803456:	0f b6 c0             	movzbl %al,%eax
  803459:	89 c2                	mov    %eax,%edx
  80345b:	c1 e2 04             	shl    $0x4,%edx
  80345e:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  803464:	8b 12                	mov    (%edx),%edx
  803466:	4a                   	dec    %edx
  803467:	c1 e0 04             	shl    $0x4,%eax
  80346a:	05 6c 50 80 00       	add    $0x80506c,%eax
  80346f:	89 10                	mov    %edx,(%eax)
			if(buddy_address<check_address) check_address=buddy_address;
  803471:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803474:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  803477:	73 06                	jae    80347f <realloc_block+0x315>
  803479:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80347c:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  80347f:	ff 45 e8             	incl   -0x18(%ebp)

	}
	if(check_level==needed_level){
		check_address=address;
		check_level=cur->level;
		while(check_level<needed_level){
  803482:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803485:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803488:	0f 8c 10 ff ff ff    	jl     80339e <realloc_block+0x234>
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
			if(buddy_address<check_address) check_address=buddy_address;
			check_level++;
		}
		void *ret_address= (void *)(check_address+META_DATA_SIZE);
  80348e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803491:	83 c0 0a             	add    $0xa,%eax
  803494:	89 45 c0             	mov    %eax,-0x40(%ebp)
		if(va!=ret_address) memmove(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  803497:	8b 45 08             	mov    0x8(%ebp),%eax
  80349a:	3b 45 c0             	cmp    -0x40(%ebp),%eax
  80349d:	74 23                	je     8034c2 <realloc_block+0x358>
  80349f:	83 ec 0c             	sub    $0xc,%esp
  8034a2:	ff 75 08             	pushl  0x8(%ebp)
  8034a5:	e8 bb f5 ff ff       	call   802a65 <get_block_size>
  8034aa:	83 c4 10             	add    $0x10,%esp
  8034ad:	83 e8 0a             	sub    $0xa,%eax
  8034b0:	83 ec 04             	sub    $0x4,%esp
  8034b3:	50                   	push   %eax
  8034b4:	ff 75 08             	pushl  0x8(%ebp)
  8034b7:	ff 75 c0             	pushl  -0x40(%ebp)
  8034ba:	e8 1c e2 ff ff       	call   8016db <memmove>
  8034bf:	83 c4 10             	add    $0x10,%esp
		struct BlockMetaData *final = (struct BlockMetaData *) check_address;
  8034c2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8034c5:	89 45 bc             	mov    %eax,-0x44(%ebp)
		final->level=needed_level;
  8034c8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8034cb:	88 c2                	mov    %al,%dl
  8034cd:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8034d0:	88 10                	mov    %dl,(%eax)
		final->is_free=0;
  8034d2:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8034d5:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		return ret_address;
  8034d9:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8034dc:	eb 52                	jmp    803530 <realloc_block+0x3c6>
	}
	void *ret_address=alloc_block(newSize);
  8034de:	83 ec 0c             	sub    $0xc,%esp
  8034e1:	ff 75 0c             	pushl  0xc(%ebp)
  8034e4:	e8 ac f5 ff ff       	call   802a95 <alloc_block>
  8034e9:	83 c4 10             	add    $0x10,%esp
  8034ec:	89 45 b8             	mov    %eax,-0x48(%ebp)
	if(ret_address!=NULL){
  8034ef:	83 7d b8 00          	cmpl   $0x0,-0x48(%ebp)
  8034f3:	74 36                	je     80352b <realloc_block+0x3c1>
		memcpy(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  8034f5:	83 ec 0c             	sub    $0xc,%esp
  8034f8:	ff 75 08             	pushl  0x8(%ebp)
  8034fb:	e8 65 f5 ff ff       	call   802a65 <get_block_size>
  803500:	83 c4 10             	add    $0x10,%esp
  803503:	83 e8 0a             	sub    $0xa,%eax
  803506:	83 ec 04             	sub    $0x4,%esp
  803509:	50                   	push   %eax
  80350a:	ff 75 08             	pushl  0x8(%ebp)
  80350d:	ff 75 b8             	pushl  -0x48(%ebp)
  803510:	e8 4e e1 ff ff       	call   801663 <memcpy>
  803515:	83 c4 10             	add    $0x10,%esp
		free_block(va);
  803518:	83 ec 0c             	sub    $0xc,%esp
  80351b:	ff 75 08             	pushl  0x8(%ebp)
  80351e:	e8 28 fa ff ff       	call   802f4b <free_block>
  803523:	83 c4 10             	add    $0x10,%esp
		return ret_address;
  803526:	8b 45 b8             	mov    -0x48(%ebp),%eax
  803529:	eb 05                	jmp    803530 <realloc_block+0x3c6>
	}
	return NULL;
  80352b:	b8 00 00 00 00       	mov    $0x0,%eax

}
  803530:	c9                   	leave  
  803531:	c3                   	ret    

00803532 <ipc_create_data_message>:


/********************/
/*User IPC Functions*/
/********************/
int ipc_create_data_message(uint8 *data, uint16 length, struct Message* msg){
  803532:	55                   	push   %ebp
  803533:	89 e5                	mov    %esp,%ebp
  803535:	83 ec 14             	sub    $0x14,%esp
  803538:	8b 45 0c             	mov    0xc(%ebp),%eax
  80353b:	66 89 45 ec          	mov    %ax,-0x14(%ebp)
    int i = 0;
  80353f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
    if (msg==NULL || data==NULL || length==0 ||length>MSG_MAX_SIZE ) {
  803546:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80354a:	74 15                	je     803561 <ipc_create_data_message+0x2f>
  80354c:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803550:	74 0f                	je     803561 <ipc_create_data_message+0x2f>
  803552:	66 83 7d ec 00       	cmpw   $0x0,-0x14(%ebp)
  803557:	74 08                	je     803561 <ipc_create_data_message+0x2f>
  803559:	66 81 7d ec 80 00    	cmpw   $0x80,-0x14(%ebp)
  80355f:	76 07                	jbe    803568 <ipc_create_data_message+0x36>
        return E_MB_INV_MSG;
  803561:	b8 f7 ff ff ff       	mov    $0xfffffff7,%eax
  803566:	eb 3e                	jmp    8035a6 <ipc_create_data_message+0x74>
    }
    msg->type = MSG_DATA;
  803568:	8b 45 10             	mov    0x10(%ebp),%eax
  80356b:	c6 40 08 01          	movb   $0x1,0x8(%eax)
    while(i<length){
  80356f:	eb 1a                	jmp    80358b <ipc_create_data_message+0x59>
        msg->data[i] = data[i];
  803571:	8b 55 fc             	mov    -0x4(%ebp),%edx
  803574:	8b 45 08             	mov    0x8(%ebp),%eax
  803577:	01 d0                	add    %edx,%eax
  803579:	8a 00                	mov    (%eax),%al
  80357b:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80357e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  803581:	01 ca                	add    %ecx,%edx
  803583:	83 c2 09             	add    $0x9,%edx
  803586:	88 02                	mov    %al,(%edx)
        i++;
  803588:	ff 45 fc             	incl   -0x4(%ebp)
    int i = 0;
    if (msg==NULL || data==NULL || length==0 ||length>MSG_MAX_SIZE ) {
        return E_MB_INV_MSG;
    }
    msg->type = MSG_DATA;
    while(i<length){
  80358b:	0f b7 45 ec          	movzwl -0x14(%ebp),%eax
  80358f:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  803592:	7f dd                	jg     803571 <ipc_create_data_message+0x3f>
        msg->data[i] = data[i];
        i++;
    }
    msg->length = length;
  803594:	8b 55 10             	mov    0x10(%ebp),%edx
  803597:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80359a:	66 89 82 89 00 00 00 	mov    %ax,0x89(%edx)
    return 0;
  8035a1:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8035a6:	c9                   	leave  
  8035a7:	c3                   	ret    

008035a8 <ipc_send>:

int ipc_send(uint32 destMailboxHandle,struct Message *msg){
  8035a8:	55                   	push   %ebp
  8035a9:	89 e5                	mov    %esp,%ebp
  8035ab:	53                   	push   %ebx
  8035ac:	83 ec 04             	sub    $0x4,%esp
    if(msg==NULL || msg->length>MSG_MAX_SIZE || msg->senderID != sys_getenvid()){
  8035af:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8035b3:	74 1e                	je     8035d3 <ipc_send+0x2b>
  8035b5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8035b8:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  8035bf:	66 3d 80 00          	cmp    $0x80,%ax
  8035c3:	77 0e                	ja     8035d3 <ipc_send+0x2b>
  8035c5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8035c8:	8b 18                	mov    (%eax),%ebx
  8035ca:	e8 67 f1 ff ff       	call   802736 <sys_getenvid>
  8035cf:	39 c3                	cmp    %eax,%ebx
  8035d1:	74 07                	je     8035da <ipc_send+0x32>
        return E_MB_OPER_FAILED;
  8035d3:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  8035d8:	eb 2e                	jmp    803608 <ipc_send+0x60>
    }
    if(sys_ipc_send(destMailboxHandle, msg) != 0){
  8035da:	83 ec 08             	sub    $0x8,%esp
  8035dd:	ff 75 0c             	pushl  0xc(%ebp)
  8035e0:	ff 75 08             	pushl  0x8(%ebp)
  8035e3:	e8 ec 02 00 00       	call   8038d4 <sys_ipc_send>
  8035e8:	83 c4 10             	add    $0x10,%esp
  8035eb:	85 c0                	test   %eax,%eax
  8035ed:	74 14                	je     803603 <ipc_send+0x5b>
        panic("Error");
  8035ef:	83 ec 04             	sub    $0x4,%esp
  8035f2:	68 94 44 80 00       	push   $0x804494
  8035f7:	6a 22                	push   $0x22
  8035f9:	68 9a 44 80 00       	push   $0x80449a
  8035fe:	e8 28 d4 ff ff       	call   800a2b <_panic>
    }
    return 0;
  803603:	b8 00 00 00 00       	mov    $0x0,%eax
}
  803608:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80360b:	c9                   	leave  
  80360c:	c3                   	ret    

0080360d <ipc_receive>:

int ipc_receive(uint32 srcMailboxHandle,struct Message *msg){
  80360d:	55                   	push   %ebp
  80360e:	89 e5                	mov    %esp,%ebp
  803610:	53                   	push   %ebx
  803611:	83 ec 04             	sub    $0x4,%esp
    if(msg==NULL || msg->length>MSG_MAX_SIZE || (msg->receiverID != sys_getenvid() && msg->receiverID != UINT_MAX)){
  803614:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  803618:	74 2a                	je     803644 <ipc_receive+0x37>
  80361a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80361d:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  803624:	66 3d 80 00          	cmp    $0x80,%ax
  803628:	77 1a                	ja     803644 <ipc_receive+0x37>
  80362a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80362d:	8b 58 04             	mov    0x4(%eax),%ebx
  803630:	e8 01 f1 ff ff       	call   802736 <sys_getenvid>
  803635:	39 c3                	cmp    %eax,%ebx
  803637:	74 12                	je     80364b <ipc_receive+0x3e>
  803639:	8b 45 0c             	mov    0xc(%ebp),%eax
  80363c:	8b 40 04             	mov    0x4(%eax),%eax
  80363f:	83 f8 ff             	cmp    $0xffffffff,%eax
  803642:	74 07                	je     80364b <ipc_receive+0x3e>
    return E_MB_OPER_FAILED;
  803644:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  803649:	eb 2e                	jmp    803679 <ipc_receive+0x6c>
     }
     if(sys_ipc_receive(srcMailboxHandle,msg)!=0){
  80364b:	83 ec 08             	sub    $0x8,%esp
  80364e:	ff 75 0c             	pushl  0xc(%ebp)
  803651:	ff 75 08             	pushl  0x8(%ebp)
  803654:	e8 9d 02 00 00       	call   8038f6 <sys_ipc_receive>
  803659:	83 c4 10             	add    $0x10,%esp
  80365c:	85 c0                	test   %eax,%eax
  80365e:	74 14                	je     803674 <ipc_receive+0x67>
    panic("Error");
  803660:	83 ec 04             	sub    $0x4,%esp
  803663:	68 94 44 80 00       	push   $0x804494
  803668:	6a 2c                	push   $0x2c
  80366a:	68 9a 44 80 00       	push   $0x80449a
  80366f:	e8 b7 d3 ff ff       	call   800a2b <_panic>
     }
    return 0;
  803674:	b8 00 00 00 00       	mov    $0x0,%eax

}
  803679:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80367c:	c9                   	leave  
  80367d:	c3                   	ret    

0080367e <ipc_broadcast>:

int ipc_broadcast(uint32 destMailboxHandle, struct Message *msg)
{
  80367e:	55                   	push   %ebp
  80367f:	89 e5                	mov    %esp,%ebp
  803681:	53                   	push   %ebx
  803682:	83 ec 14             	sub    $0x14,%esp
  int ret;

  if (msg == NULL || msg->senderID != sys_getenvid() || msg->receiverID != UINT_MAX)
  803685:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  803689:	74 19                	je     8036a4 <ipc_broadcast+0x26>
  80368b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80368e:	8b 18                	mov    (%eax),%ebx
  803690:	e8 a1 f0 ff ff       	call   802736 <sys_getenvid>
  803695:	39 c3                	cmp    %eax,%ebx
  803697:	75 0b                	jne    8036a4 <ipc_broadcast+0x26>
  803699:	8b 45 0c             	mov    0xc(%ebp),%eax
  80369c:	8b 40 04             	mov    0x4(%eax),%eax
  80369f:	83 f8 ff             	cmp    $0xffffffff,%eax
  8036a2:	74 07                	je     8036ab <ipc_broadcast+0x2d>
    return E_MB_OPER_FAILED;
  8036a4:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  8036a9:	eb 56                	jmp    803701 <ipc_broadcast+0x83>

  if (msg->type == MSG_DATA && (msg->length == 0 || msg->length > MSG_MAX_SIZE))
  8036ab:	8b 45 0c             	mov    0xc(%ebp),%eax
  8036ae:	8a 40 08             	mov    0x8(%eax),%al
  8036b1:	3c 01                	cmp    $0x1,%al
  8036b3:	75 26                	jne    8036db <ipc_broadcast+0x5d>
  8036b5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8036b8:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  8036bf:	66 85 c0             	test   %ax,%ax
  8036c2:	74 10                	je     8036d4 <ipc_broadcast+0x56>
  8036c4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8036c7:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  8036ce:	66 3d 80 00          	cmp    $0x80,%ax
  8036d2:	76 07                	jbe    8036db <ipc_broadcast+0x5d>
    return E_MB_OPER_FAILED;
  8036d4:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  8036d9:	eb 26                	jmp    803701 <ipc_broadcast+0x83>

  ret = sys_ipc_broadcast(destMailboxHandle, msg);
  8036db:	83 ec 08             	sub    $0x8,%esp
  8036de:	ff 75 0c             	pushl  0xc(%ebp)
  8036e1:	ff 75 08             	pushl  0x8(%ebp)
  8036e4:	e8 2f 02 00 00       	call   803918 <sys_ipc_broadcast>
  8036e9:	83 c4 10             	add    $0x10,%esp
  8036ec:	89 45 f4             	mov    %eax,-0xc(%ebp)
  if (ret < 0)
  8036ef:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8036f3:	79 07                	jns    8036fc <ipc_broadcast+0x7e>
    return E_MB_OPER_FAILED;
  8036f5:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  8036fa:	eb 05                	jmp    803701 <ipc_broadcast+0x83>

  return 0;
  8036fc:	b8 00 00 00 00       	mov    $0x0,%eax
}
  803701:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  803704:	c9                   	leave  
  803705:	c3                   	ret    

00803706 <ipc_create_mailbox>:

/******************************************************************************/
int ipc_create_mailbox(char *mailboxName)
{
  803706:	55                   	push   %ebp
  803707:	89 e5                	mov    %esp,%ebp
  803709:	83 ec 18             	sub    $0x18,%esp
  int ret;

  /* 1. If env list of handles is full, print error and fail. */
  if (LIST_SIZE(&(myEnv->mailboxHandles.mailbox_handles_list)) == MB_MAX_HANDLES)
  80370c:	a1 20 50 80 00       	mov    0x805020,%eax
  803711:	8b 80 60 11 00 00    	mov    0x1160(%eax),%eax
  803717:	83 f8 20             	cmp    $0x20,%eax
  80371a:	75 22                	jne    80373e <ipc_create_mailbox+0x38>
  {
    cprintf_colored(TEXT_ERROR_CLR, "[%d] run out of mailbox handles! can't create more\n", myEnv->env_id);
  80371c:	a1 20 50 80 00       	mov    0x805020,%eax
  803721:	8b 40 08             	mov    0x8(%eax),%eax
  803724:	83 ec 04             	sub    $0x4,%esp
  803727:	50                   	push   %eax
  803728:	68 a4 44 80 00       	push   $0x8044a4
  80372d:	6a 7c                	push   $0x7c
  80372f:	e8 f2 d5 ff ff       	call   800d26 <cprintf_colored>
  803734:	83 c4 10             	add    $0x10,%esp
    return E_MB_OPER_FAILED;
  803737:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  80373c:	eb 21                	jmp    80375f <ipc_create_mailbox+0x59>
  }

  /* 2. Call sys_ipc_create_mailbox(). */
  ret = sys_ipc_create_mailbox(mailboxName);
  80373e:	83 ec 0c             	sub    $0xc,%esp
  803741:	ff 75 08             	pushl  0x8(%ebp)
  803744:	e8 4a 01 00 00       	call   803893 <sys_ipc_create_mailbox>
  803749:	83 c4 10             	add    $0x10,%esp
  80374c:	89 45 f4             	mov    %eax,-0xc(%ebp)

  /* 3. Negative -> failure; otherwise ret IS the mailbox handle. */
  if (ret < 0)
  80374f:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  803753:	79 07                	jns    80375c <ipc_create_mailbox+0x56>
    return E_MB_OPER_FAILED;
  803755:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  80375a:	eb 03                	jmp    80375f <ipc_create_mailbox+0x59>
  return ret;
  80375c:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  80375f:	c9                   	leave  
  803760:	c3                   	ret    

00803761 <ipc_delete_mailbox>:

int ipc_delete_mailbox(uint32 mailboxHandle)
{
  803761:	55                   	push   %ebp
  803762:	89 e5                	mov    %esp,%ebp
  803764:	83 ec 18             	sub    $0x18,%esp
  int ret = sys_ipc_delete_mailbox(mailboxHandle);
  803767:	83 ec 0c             	sub    $0xc,%esp
  80376a:	ff 75 08             	pushl  0x8(%ebp)
  80376d:	e8 42 01 00 00       	call   8038b4 <sys_ipc_delete_mailbox>
  803772:	83 c4 10             	add    $0x10,%esp
  803775:	89 45 f4             	mov    %eax,-0xc(%ebp)

  if (ret < 0)
  803778:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80377c:	79 07                	jns    803785 <ipc_delete_mailbox+0x24>
    return E_MB_OPER_FAILED;
  80377e:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  803783:	eb 05                	jmp    80378a <ipc_delete_mailbox+0x29>
  return 0;
  803785:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80378a:	c9                   	leave  
  80378b:	c3                   	ret    

0080378c <ipc_connect>:

int ipc_connect(uint32 ownerID, char *mailboxName, uint8 connectType)
{
  80378c:	55                   	push   %ebp
  80378d:	89 e5                	mov    %esp,%ebp
  80378f:	83 ec 28             	sub    $0x28,%esp
  803792:	8b 45 10             	mov    0x10(%ebp),%eax
  803795:	88 45 e4             	mov    %al,-0x1c(%ebp)
  int ret;

  /* 1. The owner cannot connect to its own mailbox. */
  if (connectType == MB_OWNER)
  803798:	80 7d e4 01          	cmpb   $0x1,-0x1c(%ebp)
  80379c:	75 22                	jne    8037c0 <ipc_connect+0x34>
  {
    cprintf_colored(TEXT_ERROR_CLR, "[%d] is already the owner of %s mailbox! can't connect to it\n", myEnv->env_id, mailboxName);
  80379e:	a1 20 50 80 00       	mov    0x805020,%eax
  8037a3:	8b 40 08             	mov    0x8(%eax),%eax
  8037a6:	ff 75 0c             	pushl  0xc(%ebp)
  8037a9:	50                   	push   %eax
  8037aa:	68 d8 44 80 00       	push   $0x8044d8
  8037af:	6a 7c                	push   $0x7c
  8037b1:	e8 70 d5 ff ff       	call   800d26 <cprintf_colored>
  8037b6:	83 c4 10             	add    $0x10,%esp
    return E_MB_OPER_FAILED;
  8037b9:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  8037be:	eb 5b                	jmp    80381b <ipc_connect+0x8f>
  }

  /* 2. If env list of handles is full, print error and fail. */
  if (LIST_SIZE(&(myEnv->mailboxHandles.mailbox_handles_list)) == MB_MAX_HANDLES)
  8037c0:	a1 20 50 80 00       	mov    0x805020,%eax
  8037c5:	8b 80 60 11 00 00    	mov    0x1160(%eax),%eax
  8037cb:	83 f8 20             	cmp    $0x20,%eax
  8037ce:	75 22                	jne    8037f2 <ipc_connect+0x66>
  {
    cprintf_colored(TEXT_ERROR_CLR, "[%d] run out of mailbox handles! can't connect more\n", myEnv->env_id);
  8037d0:	a1 20 50 80 00       	mov    0x805020,%eax
  8037d5:	8b 40 08             	mov    0x8(%eax),%eax
  8037d8:	83 ec 04             	sub    $0x4,%esp
  8037db:	50                   	push   %eax
  8037dc:	68 18 45 80 00       	push   $0x804518
  8037e1:	6a 7c                	push   $0x7c
  8037e3:	e8 3e d5 ff ff       	call   800d26 <cprintf_colored>
  8037e8:	83 c4 10             	add    $0x10,%esp
    return E_MB_OPER_FAILED;
  8037eb:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  8037f0:	eb 29                	jmp    80381b <ipc_connect+0x8f>
  }

  /* 3. Call sys_ipc_connect(). */
  ret = sys_ipc_connect(ownerID, mailboxName, connectType);
  8037f2:	0f b6 45 e4          	movzbl -0x1c(%ebp),%eax
  8037f6:	83 ec 04             	sub    $0x4,%esp
  8037f9:	50                   	push   %eax
  8037fa:	ff 75 0c             	pushl  0xc(%ebp)
  8037fd:	ff 75 08             	pushl  0x8(%ebp)
  803800:	e8 43 00 00 00       	call   803848 <sys_ipc_connect>
  803805:	83 c4 10             	add    $0x10,%esp
  803808:	89 45 f4             	mov    %eax,-0xc(%ebp)

  /* 4. Negative -> failure; otherwise ret IS the mailbox handle. */
  if (ret < 0)
  80380b:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80380f:	79 07                	jns    803818 <ipc_connect+0x8c>
    return E_MB_OPER_FAILED;
  803811:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  803816:	eb 03                	jmp    80381b <ipc_connect+0x8f>
  return ret;
  803818:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  80381b:	c9                   	leave  
  80381c:	c3                   	ret    

0080381d <ipc_disconnect>:

int ipc_disconnect(uint32 mailboxHandle)
{
  80381d:	55                   	push   %ebp
  80381e:	89 e5                	mov    %esp,%ebp
  803820:	83 ec 18             	sub    $0x18,%esp
  int ret = sys_ipc_disconnect(mailboxHandle);
  803823:	83 ec 0c             	sub    $0xc,%esp
  803826:	ff 75 08             	pushl  0x8(%ebp)
  803829:	e8 45 00 00 00       	call   803873 <sys_ipc_disconnect>
  80382e:	83 c4 10             	add    $0x10,%esp
  803831:	89 45 f4             	mov    %eax,-0xc(%ebp)

  if (ret < 0)
  803834:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  803838:	79 07                	jns    803841 <ipc_disconnect+0x24>
    return E_MB_OPER_FAILED;
  80383a:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  80383f:	eb 05                	jmp    803846 <ipc_disconnect+0x29>
  return 0;
  803841:	b8 00 00 00 00       	mov    $0x0,%eax
}
  803846:	c9                   	leave  
  803847:	c3                   	ret    

00803848 <sys_ipc_connect>:

/***********************/
/*User IPC System Calls*/
/***********************/
int sys_ipc_connect(uint32 ownerID, char *mailboxName, uint8 type)
{
  803848:	55                   	push   %ebp
  803849:	89 e5                	mov    %esp,%ebp
  80384b:	83 ec 18             	sub    $0x18,%esp
  80384e:	8b 45 10             	mov    0x10(%ebp),%eax
  803851:	88 45 f4             	mov    %al,-0xc(%ebp)
  return syscall(SYS_ipc_connect, ownerID, (uint32)mailboxName, (uint32)type, 0, 0);
  803854:	0f b6 55 f4          	movzbl -0xc(%ebp),%edx
  803858:	8b 45 0c             	mov    0xc(%ebp),%eax
  80385b:	83 ec 08             	sub    $0x8,%esp
  80385e:	6a 00                	push   $0x0
  803860:	6a 00                	push   $0x0
  803862:	52                   	push   %edx
  803863:	50                   	push   %eax
  803864:	ff 75 08             	pushl  0x8(%ebp)
  803867:	6a 2c                	push   $0x2c
  803869:	e8 fa eb ff ff       	call   802468 <syscall>
  80386e:	83 c4 20             	add    $0x20,%esp
}
  803871:	c9                   	leave  
  803872:	c3                   	ret    

00803873 <sys_ipc_disconnect>:
int sys_ipc_disconnect(uint32 mailboxHandle)
{
  803873:	55                   	push   %ebp
  803874:	89 e5                	mov    %esp,%ebp
  803876:	83 ec 08             	sub    $0x8,%esp
  return syscall(SYS_ipc_disconnect, mailboxHandle, 0, 0, 0, 0);
  803879:	83 ec 08             	sub    $0x8,%esp
  80387c:	6a 00                	push   $0x0
  80387e:	6a 00                	push   $0x0
  803880:	6a 00                	push   $0x0
  803882:	6a 00                	push   $0x0
  803884:	ff 75 08             	pushl  0x8(%ebp)
  803887:	6a 2d                	push   $0x2d
  803889:	e8 da eb ff ff       	call   802468 <syscall>
  80388e:	83 c4 20             	add    $0x20,%esp
}
  803891:	c9                   	leave  
  803892:	c3                   	ret    

00803893 <sys_ipc_create_mailbox>:
int sys_ipc_create_mailbox(char *mailboxName)
{
  803893:	55                   	push   %ebp
  803894:	89 e5                	mov    %esp,%ebp
  803896:	83 ec 08             	sub    $0x8,%esp
  return syscall(SYS_ipc_create_mailbox, (uint32)mailboxName, 0, 0, 0, 0);
  803899:	8b 45 08             	mov    0x8(%ebp),%eax
  80389c:	83 ec 08             	sub    $0x8,%esp
  80389f:	6a 00                	push   $0x0
  8038a1:	6a 00                	push   $0x0
  8038a3:	6a 00                	push   $0x0
  8038a5:	6a 00                	push   $0x0
  8038a7:	50                   	push   %eax
  8038a8:	6a 2e                	push   $0x2e
  8038aa:	e8 b9 eb ff ff       	call   802468 <syscall>
  8038af:	83 c4 20             	add    $0x20,%esp
}
  8038b2:	c9                   	leave  
  8038b3:	c3                   	ret    

008038b4 <sys_ipc_delete_mailbox>:
int sys_ipc_delete_mailbox(uint32 mailboxHandle)
{
  8038b4:	55                   	push   %ebp
  8038b5:	89 e5                	mov    %esp,%ebp
  8038b7:	83 ec 08             	sub    $0x8,%esp
  return syscall(SYS_ipc_delete_mailbox, mailboxHandle, 0, 0, 0, 0);
  8038ba:	83 ec 08             	sub    $0x8,%esp
  8038bd:	6a 00                	push   $0x0
  8038bf:	6a 00                	push   $0x0
  8038c1:	6a 00                	push   $0x0
  8038c3:	6a 00                	push   $0x0
  8038c5:	ff 75 08             	pushl  0x8(%ebp)
  8038c8:	6a 2f                	push   $0x2f
  8038ca:	e8 99 eb ff ff       	call   802468 <syscall>
  8038cf:	83 c4 20             	add    $0x20,%esp
}
  8038d2:	c9                   	leave  
  8038d3:	c3                   	ret    

008038d4 <sys_ipc_send>:
int sys_ipc_send(uint32 destMailboxHandle, struct Message *msg)
{
  8038d4:	55                   	push   %ebp
  8038d5:	89 e5                	mov    %esp,%ebp
  8038d7:	83 ec 08             	sub    $0x8,%esp
  return syscall(SYS_ipc_send, destMailboxHandle, (uint32)msg, 0, 0, 0);
  8038da:	8b 45 0c             	mov    0xc(%ebp),%eax
  8038dd:	83 ec 08             	sub    $0x8,%esp
  8038e0:	6a 00                	push   $0x0
  8038e2:	6a 00                	push   $0x0
  8038e4:	6a 00                	push   $0x0
  8038e6:	50                   	push   %eax
  8038e7:	ff 75 08             	pushl  0x8(%ebp)
  8038ea:	6a 30                	push   $0x30
  8038ec:	e8 77 eb ff ff       	call   802468 <syscall>
  8038f1:	83 c4 20             	add    $0x20,%esp
}
  8038f4:	c9                   	leave  
  8038f5:	c3                   	ret    

008038f6 <sys_ipc_receive>:
int sys_ipc_receive(uint32 srcMailboxHandle, struct Message *msg)
{
  8038f6:	55                   	push   %ebp
  8038f7:	89 e5                	mov    %esp,%ebp
  8038f9:	83 ec 08             	sub    $0x8,%esp
  return syscall(SYS_ipc_receive, srcMailboxHandle, (uint32)msg, 0, 0, 0);
  8038fc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8038ff:	83 ec 08             	sub    $0x8,%esp
  803902:	6a 00                	push   $0x0
  803904:	6a 00                	push   $0x0
  803906:	6a 00                	push   $0x0
  803908:	50                   	push   %eax
  803909:	ff 75 08             	pushl  0x8(%ebp)
  80390c:	6a 31                	push   $0x31
  80390e:	e8 55 eb ff ff       	call   802468 <syscall>
  803913:	83 c4 20             	add    $0x20,%esp
}
  803916:	c9                   	leave  
  803917:	c3                   	ret    

00803918 <sys_ipc_broadcast>:
int sys_ipc_broadcast(uint32 destMailboxHandle, struct Message *msg)
{
  803918:	55                   	push   %ebp
  803919:	89 e5                	mov    %esp,%ebp
  80391b:	83 ec 08             	sub    $0x8,%esp
  return syscall(SYS_ipc_broadcast, destMailboxHandle, (uint32)msg, 0, 0, 0);
  80391e:	8b 45 0c             	mov    0xc(%ebp),%eax
  803921:	83 ec 08             	sub    $0x8,%esp
  803924:	6a 00                	push   $0x0
  803926:	6a 00                	push   $0x0
  803928:	6a 00                	push   $0x0
  80392a:	50                   	push   %eax
  80392b:	ff 75 08             	pushl  0x8(%ebp)
  80392e:	6a 32                	push   $0x32
  803930:	e8 33 eb ff ff       	call   802468 <syscall>
  803935:	83 c4 20             	add    $0x20,%esp
}
  803938:	c9                   	leave  
  803939:	c3                   	ret    
  80393a:	66 90                	xchg   %ax,%ax

0080393c <__udivdi3>:
  80393c:	55                   	push   %ebp
  80393d:	57                   	push   %edi
  80393e:	56                   	push   %esi
  80393f:	53                   	push   %ebx
  803940:	83 ec 1c             	sub    $0x1c,%esp
  803943:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  803947:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  80394b:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80394f:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  803953:	89 ca                	mov    %ecx,%edx
  803955:	89 f8                	mov    %edi,%eax
  803957:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  80395b:	85 f6                	test   %esi,%esi
  80395d:	75 2d                	jne    80398c <__udivdi3+0x50>
  80395f:	39 cf                	cmp    %ecx,%edi
  803961:	77 65                	ja     8039c8 <__udivdi3+0x8c>
  803963:	89 fd                	mov    %edi,%ebp
  803965:	85 ff                	test   %edi,%edi
  803967:	75 0b                	jne    803974 <__udivdi3+0x38>
  803969:	b8 01 00 00 00       	mov    $0x1,%eax
  80396e:	31 d2                	xor    %edx,%edx
  803970:	f7 f7                	div    %edi
  803972:	89 c5                	mov    %eax,%ebp
  803974:	31 d2                	xor    %edx,%edx
  803976:	89 c8                	mov    %ecx,%eax
  803978:	f7 f5                	div    %ebp
  80397a:	89 c1                	mov    %eax,%ecx
  80397c:	89 d8                	mov    %ebx,%eax
  80397e:	f7 f5                	div    %ebp
  803980:	89 cf                	mov    %ecx,%edi
  803982:	89 fa                	mov    %edi,%edx
  803984:	83 c4 1c             	add    $0x1c,%esp
  803987:	5b                   	pop    %ebx
  803988:	5e                   	pop    %esi
  803989:	5f                   	pop    %edi
  80398a:	5d                   	pop    %ebp
  80398b:	c3                   	ret    
  80398c:	39 ce                	cmp    %ecx,%esi
  80398e:	77 28                	ja     8039b8 <__udivdi3+0x7c>
  803990:	0f bd fe             	bsr    %esi,%edi
  803993:	83 f7 1f             	xor    $0x1f,%edi
  803996:	75 40                	jne    8039d8 <__udivdi3+0x9c>
  803998:	39 ce                	cmp    %ecx,%esi
  80399a:	72 0a                	jb     8039a6 <__udivdi3+0x6a>
  80399c:	3b 44 24 08          	cmp    0x8(%esp),%eax
  8039a0:	0f 87 9e 00 00 00    	ja     803a44 <__udivdi3+0x108>
  8039a6:	b8 01 00 00 00       	mov    $0x1,%eax
  8039ab:	89 fa                	mov    %edi,%edx
  8039ad:	83 c4 1c             	add    $0x1c,%esp
  8039b0:	5b                   	pop    %ebx
  8039b1:	5e                   	pop    %esi
  8039b2:	5f                   	pop    %edi
  8039b3:	5d                   	pop    %ebp
  8039b4:	c3                   	ret    
  8039b5:	8d 76 00             	lea    0x0(%esi),%esi
  8039b8:	31 ff                	xor    %edi,%edi
  8039ba:	31 c0                	xor    %eax,%eax
  8039bc:	89 fa                	mov    %edi,%edx
  8039be:	83 c4 1c             	add    $0x1c,%esp
  8039c1:	5b                   	pop    %ebx
  8039c2:	5e                   	pop    %esi
  8039c3:	5f                   	pop    %edi
  8039c4:	5d                   	pop    %ebp
  8039c5:	c3                   	ret    
  8039c6:	66 90                	xchg   %ax,%ax
  8039c8:	89 d8                	mov    %ebx,%eax
  8039ca:	f7 f7                	div    %edi
  8039cc:	31 ff                	xor    %edi,%edi
  8039ce:	89 fa                	mov    %edi,%edx
  8039d0:	83 c4 1c             	add    $0x1c,%esp
  8039d3:	5b                   	pop    %ebx
  8039d4:	5e                   	pop    %esi
  8039d5:	5f                   	pop    %edi
  8039d6:	5d                   	pop    %ebp
  8039d7:	c3                   	ret    
  8039d8:	bd 20 00 00 00       	mov    $0x20,%ebp
  8039dd:	89 eb                	mov    %ebp,%ebx
  8039df:	29 fb                	sub    %edi,%ebx
  8039e1:	89 f9                	mov    %edi,%ecx
  8039e3:	d3 e6                	shl    %cl,%esi
  8039e5:	89 c5                	mov    %eax,%ebp
  8039e7:	88 d9                	mov    %bl,%cl
  8039e9:	d3 ed                	shr    %cl,%ebp
  8039eb:	89 e9                	mov    %ebp,%ecx
  8039ed:	09 f1                	or     %esi,%ecx
  8039ef:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  8039f3:	89 f9                	mov    %edi,%ecx
  8039f5:	d3 e0                	shl    %cl,%eax
  8039f7:	89 c5                	mov    %eax,%ebp
  8039f9:	89 d6                	mov    %edx,%esi
  8039fb:	88 d9                	mov    %bl,%cl
  8039fd:	d3 ee                	shr    %cl,%esi
  8039ff:	89 f9                	mov    %edi,%ecx
  803a01:	d3 e2                	shl    %cl,%edx
  803a03:	8b 44 24 08          	mov    0x8(%esp),%eax
  803a07:	88 d9                	mov    %bl,%cl
  803a09:	d3 e8                	shr    %cl,%eax
  803a0b:	09 c2                	or     %eax,%edx
  803a0d:	89 d0                	mov    %edx,%eax
  803a0f:	89 f2                	mov    %esi,%edx
  803a11:	f7 74 24 0c          	divl   0xc(%esp)
  803a15:	89 d6                	mov    %edx,%esi
  803a17:	89 c3                	mov    %eax,%ebx
  803a19:	f7 e5                	mul    %ebp
  803a1b:	39 d6                	cmp    %edx,%esi
  803a1d:	72 19                	jb     803a38 <__udivdi3+0xfc>
  803a1f:	74 0b                	je     803a2c <__udivdi3+0xf0>
  803a21:	89 d8                	mov    %ebx,%eax
  803a23:	31 ff                	xor    %edi,%edi
  803a25:	e9 58 ff ff ff       	jmp    803982 <__udivdi3+0x46>
  803a2a:	66 90                	xchg   %ax,%ax
  803a2c:	8b 54 24 08          	mov    0x8(%esp),%edx
  803a30:	89 f9                	mov    %edi,%ecx
  803a32:	d3 e2                	shl    %cl,%edx
  803a34:	39 c2                	cmp    %eax,%edx
  803a36:	73 e9                	jae    803a21 <__udivdi3+0xe5>
  803a38:	8d 43 ff             	lea    -0x1(%ebx),%eax
  803a3b:	31 ff                	xor    %edi,%edi
  803a3d:	e9 40 ff ff ff       	jmp    803982 <__udivdi3+0x46>
  803a42:	66 90                	xchg   %ax,%ax
  803a44:	31 c0                	xor    %eax,%eax
  803a46:	e9 37 ff ff ff       	jmp    803982 <__udivdi3+0x46>
  803a4b:	90                   	nop

00803a4c <__umoddi3>:
  803a4c:	55                   	push   %ebp
  803a4d:	57                   	push   %edi
  803a4e:	56                   	push   %esi
  803a4f:	53                   	push   %ebx
  803a50:	83 ec 1c             	sub    $0x1c,%esp
  803a53:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  803a57:	8b 74 24 34          	mov    0x34(%esp),%esi
  803a5b:	8b 7c 24 38          	mov    0x38(%esp),%edi
  803a5f:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  803a63:	89 44 24 0c          	mov    %eax,0xc(%esp)
  803a67:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  803a6b:	89 f3                	mov    %esi,%ebx
  803a6d:	89 fa                	mov    %edi,%edx
  803a6f:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  803a73:	89 34 24             	mov    %esi,(%esp)
  803a76:	85 c0                	test   %eax,%eax
  803a78:	75 1a                	jne    803a94 <__umoddi3+0x48>
  803a7a:	39 f7                	cmp    %esi,%edi
  803a7c:	0f 86 a2 00 00 00    	jbe    803b24 <__umoddi3+0xd8>
  803a82:	89 c8                	mov    %ecx,%eax
  803a84:	89 f2                	mov    %esi,%edx
  803a86:	f7 f7                	div    %edi
  803a88:	89 d0                	mov    %edx,%eax
  803a8a:	31 d2                	xor    %edx,%edx
  803a8c:	83 c4 1c             	add    $0x1c,%esp
  803a8f:	5b                   	pop    %ebx
  803a90:	5e                   	pop    %esi
  803a91:	5f                   	pop    %edi
  803a92:	5d                   	pop    %ebp
  803a93:	c3                   	ret    
  803a94:	39 f0                	cmp    %esi,%eax
  803a96:	0f 87 ac 00 00 00    	ja     803b48 <__umoddi3+0xfc>
  803a9c:	0f bd e8             	bsr    %eax,%ebp
  803a9f:	83 f5 1f             	xor    $0x1f,%ebp
  803aa2:	0f 84 ac 00 00 00    	je     803b54 <__umoddi3+0x108>
  803aa8:	bf 20 00 00 00       	mov    $0x20,%edi
  803aad:	29 ef                	sub    %ebp,%edi
  803aaf:	89 fe                	mov    %edi,%esi
  803ab1:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  803ab5:	89 e9                	mov    %ebp,%ecx
  803ab7:	d3 e0                	shl    %cl,%eax
  803ab9:	89 d7                	mov    %edx,%edi
  803abb:	89 f1                	mov    %esi,%ecx
  803abd:	d3 ef                	shr    %cl,%edi
  803abf:	09 c7                	or     %eax,%edi
  803ac1:	89 e9                	mov    %ebp,%ecx
  803ac3:	d3 e2                	shl    %cl,%edx
  803ac5:	89 14 24             	mov    %edx,(%esp)
  803ac8:	89 d8                	mov    %ebx,%eax
  803aca:	d3 e0                	shl    %cl,%eax
  803acc:	89 c2                	mov    %eax,%edx
  803ace:	8b 44 24 08          	mov    0x8(%esp),%eax
  803ad2:	d3 e0                	shl    %cl,%eax
  803ad4:	89 44 24 04          	mov    %eax,0x4(%esp)
  803ad8:	8b 44 24 08          	mov    0x8(%esp),%eax
  803adc:	89 f1                	mov    %esi,%ecx
  803ade:	d3 e8                	shr    %cl,%eax
  803ae0:	09 d0                	or     %edx,%eax
  803ae2:	d3 eb                	shr    %cl,%ebx
  803ae4:	89 da                	mov    %ebx,%edx
  803ae6:	f7 f7                	div    %edi
  803ae8:	89 d3                	mov    %edx,%ebx
  803aea:	f7 24 24             	mull   (%esp)
  803aed:	89 c6                	mov    %eax,%esi
  803aef:	89 d1                	mov    %edx,%ecx
  803af1:	39 d3                	cmp    %edx,%ebx
  803af3:	0f 82 87 00 00 00    	jb     803b80 <__umoddi3+0x134>
  803af9:	0f 84 91 00 00 00    	je     803b90 <__umoddi3+0x144>
  803aff:	8b 54 24 04          	mov    0x4(%esp),%edx
  803b03:	29 f2                	sub    %esi,%edx
  803b05:	19 cb                	sbb    %ecx,%ebx
  803b07:	89 d8                	mov    %ebx,%eax
  803b09:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  803b0d:	d3 e0                	shl    %cl,%eax
  803b0f:	89 e9                	mov    %ebp,%ecx
  803b11:	d3 ea                	shr    %cl,%edx
  803b13:	09 d0                	or     %edx,%eax
  803b15:	89 e9                	mov    %ebp,%ecx
  803b17:	d3 eb                	shr    %cl,%ebx
  803b19:	89 da                	mov    %ebx,%edx
  803b1b:	83 c4 1c             	add    $0x1c,%esp
  803b1e:	5b                   	pop    %ebx
  803b1f:	5e                   	pop    %esi
  803b20:	5f                   	pop    %edi
  803b21:	5d                   	pop    %ebp
  803b22:	c3                   	ret    
  803b23:	90                   	nop
  803b24:	89 fd                	mov    %edi,%ebp
  803b26:	85 ff                	test   %edi,%edi
  803b28:	75 0b                	jne    803b35 <__umoddi3+0xe9>
  803b2a:	b8 01 00 00 00       	mov    $0x1,%eax
  803b2f:	31 d2                	xor    %edx,%edx
  803b31:	f7 f7                	div    %edi
  803b33:	89 c5                	mov    %eax,%ebp
  803b35:	89 f0                	mov    %esi,%eax
  803b37:	31 d2                	xor    %edx,%edx
  803b39:	f7 f5                	div    %ebp
  803b3b:	89 c8                	mov    %ecx,%eax
  803b3d:	f7 f5                	div    %ebp
  803b3f:	89 d0                	mov    %edx,%eax
  803b41:	e9 44 ff ff ff       	jmp    803a8a <__umoddi3+0x3e>
  803b46:	66 90                	xchg   %ax,%ax
  803b48:	89 c8                	mov    %ecx,%eax
  803b4a:	89 f2                	mov    %esi,%edx
  803b4c:	83 c4 1c             	add    $0x1c,%esp
  803b4f:	5b                   	pop    %ebx
  803b50:	5e                   	pop    %esi
  803b51:	5f                   	pop    %edi
  803b52:	5d                   	pop    %ebp
  803b53:	c3                   	ret    
  803b54:	3b 04 24             	cmp    (%esp),%eax
  803b57:	72 06                	jb     803b5f <__umoddi3+0x113>
  803b59:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  803b5d:	77 0f                	ja     803b6e <__umoddi3+0x122>
  803b5f:	89 f2                	mov    %esi,%edx
  803b61:	29 f9                	sub    %edi,%ecx
  803b63:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  803b67:	89 14 24             	mov    %edx,(%esp)
  803b6a:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  803b6e:	8b 44 24 04          	mov    0x4(%esp),%eax
  803b72:	8b 14 24             	mov    (%esp),%edx
  803b75:	83 c4 1c             	add    $0x1c,%esp
  803b78:	5b                   	pop    %ebx
  803b79:	5e                   	pop    %esi
  803b7a:	5f                   	pop    %edi
  803b7b:	5d                   	pop    %ebp
  803b7c:	c3                   	ret    
  803b7d:	8d 76 00             	lea    0x0(%esi),%esi
  803b80:	2b 04 24             	sub    (%esp),%eax
  803b83:	19 fa                	sbb    %edi,%edx
  803b85:	89 d1                	mov    %edx,%ecx
  803b87:	89 c6                	mov    %eax,%esi
  803b89:	e9 71 ff ff ff       	jmp    803aff <__umoddi3+0xb3>
  803b8e:	66 90                	xchg   %ax,%ax
  803b90:	39 44 24 04          	cmp    %eax,0x4(%esp)
  803b94:	72 ea                	jb     803b80 <__umoddi3+0x134>
  803b96:	89 d9                	mov    %ebx,%ecx
  803b98:	e9 62 ff ff ff       	jmp    803aff <__umoddi3+0xb3>
