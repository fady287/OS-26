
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
  800163:	68 00 3b 80 00       	push   $0x803b00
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
  800185:	68 02 3b 80 00       	push   $0x803b02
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
  8001b3:	68 07 3b 80 00       	push   $0x803b07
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
  800223:	e8 93 24 00 00       	call   8026bb <sys_getparentenvid>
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
  80024a:	68 0b 3b 80 00       	push   $0x803b0b
  80024f:	50                   	push   %eax
  800250:	e8 8a 34 00 00       	call   8036df <ipc_connect>
  800255:	83 c4 10             	add    $0x10,%esp
  800258:	89 45 ec             	mov    %eax,-0x14(%ebp)
	assert(readyHandle >= 0);
  80025b:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80025f:	79 16                	jns    800277 <_main+0x5d>
  800261:	68 11 3b 80 00       	push   $0x803b11
  800266:	68 22 3b 80 00       	push   $0x803b22
  80026b:	6a 1b                	push   $0x1b
  80026d:	68 38 3b 80 00       	push   $0x803b38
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
  8002a6:	e8 50 32 00 00       	call   8034fb <ipc_send>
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
  8002c4:	e8 97 32 00 00       	call   803560 <ipc_receive>
  8002c9:	83 c4 10             	add    $0x10,%esp
  8002cc:	89 45 e8             	mov    %eax,-0x18(%ebp)
	assert(ret == 0);
  8002cf:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8002d3:	74 16                	je     8002eb <_main+0xd1>
  8002d5:	68 59 3b 80 00       	push   $0x803b59
  8002da:	68 22 3b 80 00       	push   $0x803b22
  8002df:	6a 2c                	push   $0x2c
  8002e1:	68 38 3b 80 00       	push   $0x803b38
  8002e6:	e8 40 07 00 00       	call   800a2b <_panic>
#endif

	/*[3] GET SHARED VARs*/
	//Get the cons_mutex ownerID
	int* consMutexOwnerID = sget(parentenvID, "cons_mutex ownerID") ;
  8002eb:	83 ec 08             	sub    $0x8,%esp
  8002ee:	68 62 3b 80 00       	push   $0x803b62
  8002f3:	ff 75 f0             	pushl  -0x10(%ebp)
  8002f6:	e8 fe 1f 00 00       	call   8022f9 <sget>
  8002fb:	83 c4 10             	add    $0x10,%esp
  8002fe:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	assert(*consMutexOwnerID == myEnv->env_parent_id);
  800301:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800304:	8b 10                	mov    (%eax),%edx
  800306:	a1 20 50 80 00       	mov    0x805020,%eax
  80030b:	8b 40 0c             	mov    0xc(%eax),%eax
  80030e:	39 c2                	cmp    %eax,%edx
  800310:	74 16                	je     800328 <_main+0x10e>
  800312:	68 78 3b 80 00       	push   $0x803b78
  800317:	68 22 3b 80 00       	push   $0x803b22
  80031c:	6a 32                	push   $0x32
  80031e:	68 38 3b 80 00       	push   $0x803b38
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
  800335:	68 a2 3b 80 00       	push   $0x803ba2
  80033a:	50                   	push   %eax
  80033b:	e8 9f 33 00 00       	call   8036df <ipc_connect>
  800340:	83 c4 10             	add    $0x10,%esp
  800343:	89 45 e0             	mov    %eax,-0x20(%ebp)
	assert(consMutexHandle >= 0);
  800346:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80034a:	79 16                	jns    800362 <_main+0x148>
  80034c:	68 ad 3b 80 00       	push   $0x803bad
  800351:	68 22 3b 80 00       	push   $0x803b22
  800356:	6a 39                	push   $0x39
  800358:	68 38 3b 80 00       	push   $0x803b38
  80035d:	e8 c9 06 00 00       	call   800a2b <_panic>
#endif

	//Get the shared array & its size
	int *numOfElements = NULL;
  800362:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	int *sharedArray = NULL;
  800369:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
	sharedArray = sget(parentenvID, "arr") ;
  800370:	83 ec 08             	sub    $0x8,%esp
  800373:	68 c2 3b 80 00       	push   $0x803bc2
  800378:	ff 75 f0             	pushl  -0x10(%ebp)
  80037b:	e8 79 1f 00 00       	call   8022f9 <sget>
  800380:	83 c4 10             	add    $0x10,%esp
  800383:	89 45 d8             	mov    %eax,-0x28(%ebp)
	numOfElements = sget(parentenvID, "arrSize") ;
  800386:	83 ec 08             	sub    $0x8,%esp
  800389:	68 c6 3b 80 00       	push   $0x803bc6
  80038e:	ff 75 f0             	pushl  -0x10(%ebp)
  800391:	e8 63 1f 00 00       	call   8022f9 <sget>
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
  8003aa:	68 ce 3b 80 00       	push   $0x803bce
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
  800424:	e8 37 31 00 00       	call   803560 <ipc_receive>
  800429:	83 c4 10             	add    $0x10,%esp
  80042c:	89 45 e8             	mov    %eax,-0x18(%ebp)
	assert(ret == 0);
  80042f:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  800433:	74 16                	je     80044b <_main+0x231>
  800435:	68 59 3b 80 00       	push   $0x803b59
  80043a:	68 22 3b 80 00       	push   $0x803b22
  80043f:	6a 5b                	push   $0x5b
  800441:	68 38 3b 80 00       	push   $0x803b38
  800446:	e8 e0 05 00 00       	call   800a2b <_panic>
#endif
	{
		cprintf("Merge sort is Finished!!!!\n") ;
  80044b:	83 ec 0c             	sub    $0xc,%esp
  80044e:	68 dd 3b 80 00       	push   $0x803bdd
  800453:	e8 a1 08 00 00       	call   800cf9 <cprintf>
  800458:	83 c4 10             	add    $0x10,%esp
		cprintf("will notify the master now...\n");
  80045b:	83 ec 0c             	sub    $0xc,%esp
  80045e:	68 fc 3b 80 00       	push   $0x803bfc
  800463:	e8 91 08 00 00       	call   800cf9 <cprintf>
  800468:	83 c4 10             	add    $0x10,%esp
		cprintf("Merge sort says GOOD BYE :)\n") ;
  80046b:	83 ec 0c             	sub    $0xc,%esp
  80046e:	68 1b 3c 80 00       	push   $0x803c1b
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
  800482:	e8 e9 32 00 00       	call   803770 <ipc_disconnect>
  800487:	83 c4 10             	add    $0x10,%esp
	consMutexHandle = ipc_connect(myEnv->env_parent_id, "cons_mutex", MB_SENDER);
  80048a:	a1 20 50 80 00       	mov    0x805020,%eax
  80048f:	8b 40 0c             	mov    0xc(%eax),%eax
  800492:	83 ec 04             	sub    $0x4,%esp
  800495:	6a 02                	push   $0x2
  800497:	68 a2 3b 80 00       	push   $0x803ba2
  80049c:	50                   	push   %eax
  80049d:	e8 3d 32 00 00       	call   8036df <ipc_connect>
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
  8004c4:	e8 32 30 00 00       	call   8034fb <ipc_send>
  8004c9:	83 c4 10             	add    $0x10,%esp
  8004cc:	89 45 e8             	mov    %eax,-0x18(%ebp)
	assert(ret == 0);
  8004cf:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8004d3:	74 16                	je     8004eb <_main+0x2d1>
  8004d5:	68 59 3b 80 00       	push   $0x803b59
  8004da:	68 22 3b 80 00       	push   $0x803b22
  8004df:	6a 6c                	push   $0x6c
  8004e1:	68 38 3b 80 00       	push   $0x803b38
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
  800513:	e8 e3 2f 00 00       	call   8034fb <ipc_send>
  800518:	83 c4 10             	add    $0x10,%esp
  80051b:	89 45 e8             	mov    %eax,-0x18(%ebp)
	assert(ret == 0);
  80051e:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  800522:	74 16                	je     80053a <_main+0x320>
  800524:	68 59 3b 80 00       	push   $0x803b59
  800529:	68 22 3b 80 00       	push   $0x803b22
  80052e:	6a 78                	push   $0x78
  800530:	68 38 3b 80 00       	push   $0x803b38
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
  8007ba:	e8 e3 1e 00 00       	call   8026a2 <sys_getenvindex>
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
  80082b:	bb b3 3d 80 00       	mov    $0x803db3,%ebx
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
  800863:	e8 3a 20 00 00       	call   8028a2 <sys_utilities>
  800868:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  80086b:	e8 ba 1b 00 00       	call   80242a <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800870:	83 ec 0c             	sub    $0xc,%esp
  800873:	68 50 3c 80 00       	push   $0x803c50
  800878:	e8 7c 04 00 00       	call   800cf9 <cprintf>
  80087d:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800880:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800883:	85 c0                	test   %eax,%eax
  800885:	74 58                	je     8008df <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800887:	e8 34 20 00 00       	call   8028c0 <sys_get_optimal_num_faults>
  80088c:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80088f:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800895:	bb 17 3e 80 00       	mov    $0x803e17,%ebx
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
  8008c2:	e8 db 1f 00 00       	call   8028a2 <sys_utilities>
  8008c7:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8008ca:	83 ec 08             	sub    $0x8,%esp
  8008cd:	ff 75 dc             	pushl  -0x24(%ebp)
  8008d0:	68 78 3c 80 00       	push   $0x803c78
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
  8008fa:	68 9c 3c 80 00       	push   $0x803c9c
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
  80092b:	68 c8 3c 80 00       	push   $0x803cc8
  800930:	e8 c4 03 00 00       	call   800cf9 <cprintf>
  800935:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800938:	a1 20 50 80 00       	mov    0x805020,%eax
  80093d:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  800943:	83 ec 08             	sub    $0x8,%esp
  800946:	50                   	push   %eax
  800947:	68 25 3d 80 00       	push   $0x803d25
  80094c:	e8 a8 03 00 00       	call   800cf9 <cprintf>
  800951:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800954:	83 ec 0c             	sub    $0xc,%esp
  800957:	68 3e 3d 80 00       	push   $0x803d3e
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
  800986:	68 5a 3d 80 00       	push   $0x803d5a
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
  80099f:	68 69 3d 80 00       	push   $0x803d69
  8009a4:	e8 50 03 00 00       	call   800cf9 <cprintf>
  8009a9:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  8009ac:	a1 20 50 80 00       	mov    0x805020,%eax
  8009b1:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  8009b7:	83 ec 08             	sub    $0x8,%esp
  8009ba:	50                   	push   %eax
  8009bb:	68 70 3d 80 00       	push   $0x803d70
  8009c0:	e8 34 03 00 00       	call   800cf9 <cprintf>
  8009c5:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  8009c8:	a1 20 50 80 00       	mov    0x805020,%eax
  8009cd:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  8009d3:	83 ec 08             	sub    $0x8,%esp
  8009d6:	50                   	push   %eax
  8009d7:	68 90 3d 80 00       	push   $0x803d90
  8009dc:	e8 18 03 00 00       	call   800cf9 <cprintf>
  8009e1:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8009e4:	83 ec 0c             	sub    $0xc,%esp
  8009e7:	68 50 3c 80 00       	push   $0x803c50
  8009ec:	e8 08 03 00 00       	call   800cf9 <cprintf>
  8009f1:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8009f4:	e8 4b 1a 00 00       	call   802444 <sys_unlock_cons>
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
  800a12:	e8 57 1c 00 00       	call   80266e <sys_destroy_env>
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
  800a23:	e8 ac 1c 00 00       	call   8026d4 <sys_exit_env>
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
  800a4c:	68 7c 3e 80 00       	push   $0x803e7c
  800a51:	e8 a3 02 00 00       	call   800cf9 <cprintf>
  800a56:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800a59:	a1 04 50 80 00       	mov    0x805004,%eax
  800a5e:	83 ec 0c             	sub    $0xc,%esp
  800a61:	ff 75 0c             	pushl  0xc(%ebp)
  800a64:	ff 75 08             	pushl  0x8(%ebp)
  800a67:	50                   	push   %eax
  800a68:	68 84 3e 80 00       	push   $0x803e84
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
  800a8e:	68 ac 3e 80 00       	push   $0x803eac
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
  800abd:	68 b0 3e 80 00       	push   $0x803eb0
  800ac2:	6a 26                	push   $0x26
  800ac4:	68 fc 3e 80 00       	push   $0x803efc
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
  800b92:	68 08 3f 80 00       	push   $0x803f08
  800b97:	6a 3a                	push   $0x3a
  800b99:	68 fc 3e 80 00       	push   $0x803efc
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
  800c05:	68 5c 3f 80 00       	push   $0x803f5c
  800c0a:	6a 44                	push   $0x44
  800c0c:	68 fc 3e 80 00       	push   $0x803efc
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
  800c64:	e8 7d 17 00 00       	call   8023e6 <sys_cputs>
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
  800ce2:	e8 ff 16 00 00       	call   8023e6 <sys_cputs>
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
  800d71:	e8 b4 16 00 00       	call   80242a <sys_lock_cons>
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
  800d91:	e8 ae 16 00 00       	call   802444 <sys_unlock_cons>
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
  800ddb:	e8 b0 2a 00 00       	call   803890 <__udivdi3>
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
  800e2b:	e8 70 2b 00 00       	call   8039a0 <__umoddi3>
  800e30:	83 c4 10             	add    $0x10,%esp
  800e33:	05 d4 41 80 00       	add    $0x8041d4,%eax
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
  800f86:	8b 04 85 f8 41 80 00 	mov    0x8041f8(,%eax,4),%eax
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
  801067:	8b 34 9d 40 40 80 00 	mov    0x804040(,%ebx,4),%esi
  80106e:	85 f6                	test   %esi,%esi
  801070:	75 19                	jne    80108b <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  801072:	53                   	push   %ebx
  801073:	68 e5 41 80 00       	push   $0x8041e5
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
  80108c:	68 ee 41 80 00       	push   $0x8041ee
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
  8010b9:	be f1 41 80 00       	mov    $0x8041f1,%esi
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
  801bed:	e8 3c 0d 00 00       	call   80292e <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801bf2:	e8 e6 0b 00 00       	call   8027dd <sys_get_uheap_strategy>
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
  801c52:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801c59:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801c5e:	74 1d                	je     801c7d <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  801c60:	8b 45 08             	mov    0x8(%ebp),%eax
  801c63:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801c6a:	8b 55 08             	mov    0x8(%ebp),%edx
  801c6d:	8b 14 95 80 51 90 00 	mov    0x905180(,%edx,4),%edx
  801c74:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)
  801c7b:	eb 0f                	jmp    801c8c <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  801c7d:	8b 45 08             	mov    0x8(%ebp),%eax
  801c80:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801c87:	a3 0c 50 80 00       	mov    %eax,0x80500c

    if (uprev[curgap] != UMAXXING)
  801c8c:	8b 45 08             	mov    0x8(%ebp),%eax
  801c8f:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801c96:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801c9b:	74 1d                	je     801cba <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  801c9d:	8b 45 08             	mov    0x8(%ebp),%eax
  801ca0:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801ca7:	8b 55 08             	mov    0x8(%ebp),%edx
  801caa:	8b 14 95 60 51 88 00 	mov    0x885160(,%edx,4),%edx
  801cb1:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
  801cb8:	eb 0f                	jmp    801cc9 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  801cba:	8b 45 08             	mov    0x8(%ebp),%eax
  801cbd:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801cc4:	a3 08 50 80 00       	mov    %eax,0x805008

    unext[curgap] = UMAXXING;
  801cc9:	8b 45 08             	mov    0x8(%ebp),%eax
  801ccc:	c7 04 85 60 51 88 00 	movl   $0xa0000000,0x885160(,%eax,4)
  801cd3:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  801cd7:	8b 45 08             	mov    0x8(%ebp),%eax
  801cda:	c7 04 85 80 51 90 00 	movl   $0xa0000000,0x905180(,%eax,4)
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
  801cf1:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)

    if (idxafter == UMAXXING)
  801cf8:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  801cff:	75 1a                	jne    801d1b <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  801d01:	8b 15 08 50 80 00    	mov    0x805008,%edx
  801d07:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d0a:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
        UFirstGap = curgap;
  801d11:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d14:	a3 08 50 80 00       	mov    %eax,0x805008
  801d19:	eb 21                	jmp    801d3c <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  801d1b:	8b 45 08             	mov    0x8(%ebp),%eax
  801d1e:	8b 14 85 60 51 88 00 	mov    0x885160(,%eax,4),%edx
  801d25:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d28:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
        unext[idxafter] = curgap;
  801d2f:	8b 45 08             	mov    0x8(%ebp),%eax
  801d32:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d35:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  801d3c:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d3f:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801d46:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801d4b:	74 16                	je     801d63 <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  801d4d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d50:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801d57:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d5a:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)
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
  801da8:	c7 04 85 a0 51 98 00 	movl   $0x1,0x9851a0(,%eax,4)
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
  801dcf:	c7 04 85 a0 51 98 00 	movl   $0x0,0x9851a0(,%eax,4)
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
  801e19:	e8 ca 0b 00 00       	call   8029e8 <alloc_block>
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
  801e73:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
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
  801e93:	8b 14 85 40 51 80 00 	mov    0x805140(,%eax,4),%edx
  801e9a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e9d:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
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
  801eb1:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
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
  801ed4:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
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
  801ef8:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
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
  801f18:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801f1f:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  801f22:	83 ec 0c             	sub    $0xc,%esp
  801f25:	ff 75 f0             	pushl  -0x10(%ebp)
  801f28:	e8 1f fd ff ff       	call   801c4c <uremgap>
  801f2d:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801f30:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f33:	8b 55 08             	mov    0x8(%ebp),%edx
  801f36:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
		usz[newadd] = newsz;
  801f3d:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801f40:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801f43:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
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
  801f64:	e8 a9 09 00 00       	call   802912 <sys_allocate_user_mem>
  801f69:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801f6c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801f6f:	e9 bf 00 00 00       	jmp    802033 <malloc+0x248>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  801f74:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801f7b:	74 51                	je     801fce <malloc+0x1e3>
  801f7d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f80:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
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
  801fb1:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
		sys_allocate_user_mem(ret, size);
  801fb8:	83 ec 08             	sub    $0x8,%esp
  801fbb:	ff 75 08             	pushl  0x8(%ebp)
  801fbe:	ff 75 d4             	pushl  -0x2c(%ebp)
  801fc1:	e8 4c 09 00 00       	call   802912 <sys_allocate_user_mem>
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
  802008:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
		uheapPageAllocBreak += size;
  80200f:	8b 15 4c 50 80 00    	mov    0x80504c,%edx
  802015:	8b 45 08             	mov    0x8(%ebp),%eax
  802018:	01 d0                	add    %edx,%eax
  80201a:	a3 4c 50 80 00       	mov    %eax,0x80504c
		sys_allocate_user_mem(ret, size);
  80201f:	83 ec 08             	sub    $0x8,%esp
  802022:	ff 75 08             	pushl  0x8(%ebp)
  802025:	ff 75 d0             	pushl  -0x30(%ebp)
  802028:	e8 e5 08 00 00       	call   802912 <sys_allocate_user_mem>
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
  802076:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  80207d:	85 c0                	test   %eax,%eax
  80207f:	74 13                	je     802094 <free+0x5f>
		free_block(virtual_address);
  802081:	83 ec 0c             	sub    $0xc,%esp
  802084:	ff 75 08             	pushl  0x8(%ebp)
  802087:	e8 12 0e 00 00       	call   802e9e <free_block>
  80208c:	83 c4 10             	add    $0x10,%esp
		return;
  80208f:	e9 b9 01 00 00       	jmp    80224d <free+0x218>
	}
	uint32 size = usz[index];
  802094:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802097:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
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
  8020c9:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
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
  8020f3:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  8020fa:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  8020fd:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802100:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  802107:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  80210a:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  802111:	74 55                	je     802168 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  802113:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802116:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  80211d:	c1 e8 0c             	shr    $0xc,%eax
  802120:	89 c2                	mov    %eax,%edx
  802122:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802125:	01 d0                	add    %edx,%eax
  802127:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  80212a:	75 3c                	jne    802168 <free+0x133>
			usz[cur] += usz[nxt];
  80212c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80212f:	8b 14 85 40 51 80 00 	mov    0x805140(,%eax,4),%edx
  802136:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802139:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  802140:	01 c2                	add    %eax,%edx
  802142:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802145:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
			usz[nxt] = 0;
  80214c:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80214f:	c7 04 85 40 51 80 00 	movl   $0x0,0x805140(,%eax,4)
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
  802174:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  80217b:	c1 e8 0c             	shr    $0xc,%eax
  80217e:	89 c2                	mov    %eax,%edx
  802180:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802183:	01 d0                	add    %edx,%eax
  802185:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802188:	75 42                	jne    8021cc <free+0x197>
			usz[prv] += usz[cur];
  80218a:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80218d:	8b 14 85 40 51 80 00 	mov    0x805140(,%eax,4),%edx
  802194:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802197:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  80219e:	01 c2                	add    %eax,%edx
  8021a0:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8021a3:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
			usz[cur] = 0;
  8021aa:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8021ad:	c7 04 85 40 51 80 00 	movl   $0x0,0x805140(,%eax,4)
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
  8021d5:	e8 1c 07 00 00       	call   8028f6 <sys_free_user_mem>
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
  8021fa:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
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
  802230:	c7 04 85 40 51 80 00 	movl   $0x0,0x805140(,%eax,4)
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
  80226b:	e9 87 00 00 00       	jmp    8022f7 <smalloc+0xa8>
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
  8022b2:	eb 43                	jmp    8022f7 <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  8022b4:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  8022b8:	ff 75 e8             	pushl  -0x18(%ebp)
  8022bb:	50                   	push   %eax
  8022bc:	ff 75 0c             	pushl  0xc(%ebp)
  8022bf:	ff 75 08             	pushl  0x8(%ebp)
  8022c2:	e8 eb 02 00 00       	call   8025b2 <sys_create_shared_object>
  8022c7:	83 c4 10             	add    $0x10,%esp
  8022ca:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  8022cd:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  8022d1:	74 0c                	je     8022df <smalloc+0x90>
  8022d3:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  8022d7:	74 06                	je     8022df <smalloc+0x90>
  8022d9:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  8022dd:	75 15                	jne    8022f4 <smalloc+0xa5>
		free(va);
  8022df:	83 ec 0c             	sub    $0xc,%esp
  8022e2:	ff 75 e8             	pushl  -0x18(%ebp)
  8022e5:	e8 4b fd ff ff       	call   802035 <free>
  8022ea:	83 c4 10             	add    $0x10,%esp
		return NULL;
  8022ed:	b8 00 00 00 00       	mov    $0x0,%eax
  8022f2:	eb 03                	jmp    8022f7 <smalloc+0xa8>
	}
	return va;
  8022f4:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  8022f7:	c9                   	leave  
  8022f8:	c3                   	ret    

008022f9 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  8022f9:	55                   	push   %ebp
  8022fa:	89 e5                	mov    %esp,%ebp
  8022fc:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8022ff:	e8 da f8 ff ff       	call   801bde <uheap_init>
	//==============================================================
	int size = 0;
  802304:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  80230b:	8b 45 08             	mov    0x8(%ebp),%eax
  80230e:	83 ec 04             	sub    $0x4,%esp
  802311:	8d 55 e0             	lea    -0x20(%ebp),%edx
  802314:	52                   	push   %edx
  802315:	ff 75 0c             	pushl  0xc(%ebp)
  802318:	50                   	push   %eax
  802319:	e8 be 02 00 00       	call   8025dc <sys_get_share_info>
  80231e:	83 c4 10             	add    $0x10,%esp
  802321:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  802324:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  802328:	75 07                	jne    802331 <sget+0x38>
  80232a:	b8 00 00 00 00       	mov    $0x0,%eax
  80232f:	eb 6b                	jmp    80239c <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  802331:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  802338:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80233b:	89 c2                	mov    %eax,%edx
  80233d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802340:	01 d0                	add    %edx,%eax
  802342:	48                   	dec    %eax
  802343:	89 45 ec             	mov    %eax,-0x14(%ebp)
  802346:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802349:	ba 00 00 00 00       	mov    $0x0,%edx
  80234e:	f7 75 f0             	divl   -0x10(%ebp)
  802351:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802354:	29 d0                	sub    %edx,%eax
  802356:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  802359:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80235c:	83 ec 0c             	sub    $0xc,%esp
  80235f:	50                   	push   %eax
  802360:	e8 86 fa ff ff       	call   801deb <malloc>
  802365:	83 c4 10             	add    $0x10,%esp
  802368:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  80236b:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80236f:	75 07                	jne    802378 <sget+0x7f>
  802371:	b8 00 00 00 00       	mov    $0x0,%eax
  802376:	eb 24                	jmp    80239c <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  802378:	83 ec 08             	sub    $0x8,%esp
  80237b:	ff 75 e8             	pushl  -0x18(%ebp)
  80237e:	ff 75 f4             	pushl  -0xc(%ebp)
  802381:	e8 74 02 00 00       	call   8025fa <sys_get_shared_object>
  802386:	83 c4 10             	add    $0x10,%esp
  802389:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  80238c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802390:	75 05                	jne    802397 <sget+0x9e>
  802392:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802395:	eb 05                	jmp    80239c <sget+0xa3>
	else return NULL;
  802397:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80239c:	c9                   	leave  
  80239d:	c3                   	ret    

0080239e <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  80239e:	55                   	push   %ebp
  80239f:	89 e5                	mov    %esp,%ebp
  8023a1:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  8023a4:	83 ec 04             	sub    $0x4,%esp
  8023a7:	68 68 43 80 00       	push   $0x804368
  8023ac:	68 0f 01 00 00       	push   $0x10f
  8023b1:	68 8c 43 80 00       	push   $0x80438c
  8023b6:	e8 70 e6 ff ff       	call   800a2b <_panic>

008023bb <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8023bb:	55                   	push   %ebp
  8023bc:	89 e5                	mov    %esp,%ebp
  8023be:	57                   	push   %edi
  8023bf:	56                   	push   %esi
  8023c0:	53                   	push   %ebx
  8023c1:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8023c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8023c7:	8b 55 0c             	mov    0xc(%ebp),%edx
  8023ca:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8023cd:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8023d0:	8b 7d 18             	mov    0x18(%ebp),%edi
  8023d3:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8023d6:	cd 30                	int    $0x30
  8023d8:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8023db:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8023de:	83 c4 10             	add    $0x10,%esp
  8023e1:	5b                   	pop    %ebx
  8023e2:	5e                   	pop    %esi
  8023e3:	5f                   	pop    %edi
  8023e4:	5d                   	pop    %ebp
  8023e5:	c3                   	ret    

008023e6 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  8023e6:	55                   	push   %ebp
  8023e7:	89 e5                	mov    %esp,%ebp
  8023e9:	83 ec 04             	sub    $0x4,%esp
  8023ec:	8b 45 10             	mov    0x10(%ebp),%eax
  8023ef:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  8023f2:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8023f5:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8023f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8023fc:	6a 00                	push   $0x0
  8023fe:	51                   	push   %ecx
  8023ff:	52                   	push   %edx
  802400:	ff 75 0c             	pushl  0xc(%ebp)
  802403:	50                   	push   %eax
  802404:	6a 00                	push   $0x0
  802406:	e8 b0 ff ff ff       	call   8023bb <syscall>
  80240b:	83 c4 18             	add    $0x18,%esp
}
  80240e:	90                   	nop
  80240f:	c9                   	leave  
  802410:	c3                   	ret    

00802411 <sys_cgetc>:

int
sys_cgetc(void)
{
  802411:	55                   	push   %ebp
  802412:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  802414:	6a 00                	push   $0x0
  802416:	6a 00                	push   $0x0
  802418:	6a 00                	push   $0x0
  80241a:	6a 00                	push   $0x0
  80241c:	6a 00                	push   $0x0
  80241e:	6a 02                	push   $0x2
  802420:	e8 96 ff ff ff       	call   8023bb <syscall>
  802425:	83 c4 18             	add    $0x18,%esp
}
  802428:	c9                   	leave  
  802429:	c3                   	ret    

0080242a <sys_lock_cons>:

void sys_lock_cons(void)
{
  80242a:	55                   	push   %ebp
  80242b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  80242d:	6a 00                	push   $0x0
  80242f:	6a 00                	push   $0x0
  802431:	6a 00                	push   $0x0
  802433:	6a 00                	push   $0x0
  802435:	6a 00                	push   $0x0
  802437:	6a 03                	push   $0x3
  802439:	e8 7d ff ff ff       	call   8023bb <syscall>
  80243e:	83 c4 18             	add    $0x18,%esp
}
  802441:	90                   	nop
  802442:	c9                   	leave  
  802443:	c3                   	ret    

00802444 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  802444:	55                   	push   %ebp
  802445:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  802447:	6a 00                	push   $0x0
  802449:	6a 00                	push   $0x0
  80244b:	6a 00                	push   $0x0
  80244d:	6a 00                	push   $0x0
  80244f:	6a 00                	push   $0x0
  802451:	6a 04                	push   $0x4
  802453:	e8 63 ff ff ff       	call   8023bb <syscall>
  802458:	83 c4 18             	add    $0x18,%esp
}
  80245b:	90                   	nop
  80245c:	c9                   	leave  
  80245d:	c3                   	ret    

0080245e <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  80245e:	55                   	push   %ebp
  80245f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  802461:	8b 55 0c             	mov    0xc(%ebp),%edx
  802464:	8b 45 08             	mov    0x8(%ebp),%eax
  802467:	6a 00                	push   $0x0
  802469:	6a 00                	push   $0x0
  80246b:	6a 00                	push   $0x0
  80246d:	52                   	push   %edx
  80246e:	50                   	push   %eax
  80246f:	6a 08                	push   $0x8
  802471:	e8 45 ff ff ff       	call   8023bb <syscall>
  802476:	83 c4 18             	add    $0x18,%esp
}
  802479:	c9                   	leave  
  80247a:	c3                   	ret    

0080247b <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  80247b:	55                   	push   %ebp
  80247c:	89 e5                	mov    %esp,%ebp
  80247e:	56                   	push   %esi
  80247f:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  802480:	8b 75 18             	mov    0x18(%ebp),%esi
  802483:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802486:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802489:	8b 55 0c             	mov    0xc(%ebp),%edx
  80248c:	8b 45 08             	mov    0x8(%ebp),%eax
  80248f:	56                   	push   %esi
  802490:	53                   	push   %ebx
  802491:	51                   	push   %ecx
  802492:	52                   	push   %edx
  802493:	50                   	push   %eax
  802494:	6a 09                	push   $0x9
  802496:	e8 20 ff ff ff       	call   8023bb <syscall>
  80249b:	83 c4 18             	add    $0x18,%esp
}
  80249e:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8024a1:	5b                   	pop    %ebx
  8024a2:	5e                   	pop    %esi
  8024a3:	5d                   	pop    %ebp
  8024a4:	c3                   	ret    

008024a5 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8024a5:	55                   	push   %ebp
  8024a6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8024a8:	6a 00                	push   $0x0
  8024aa:	6a 00                	push   $0x0
  8024ac:	6a 00                	push   $0x0
  8024ae:	6a 00                	push   $0x0
  8024b0:	ff 75 08             	pushl  0x8(%ebp)
  8024b3:	6a 0a                	push   $0xa
  8024b5:	e8 01 ff ff ff       	call   8023bb <syscall>
  8024ba:	83 c4 18             	add    $0x18,%esp
}
  8024bd:	c9                   	leave  
  8024be:	c3                   	ret    

008024bf <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8024bf:	55                   	push   %ebp
  8024c0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8024c2:	6a 00                	push   $0x0
  8024c4:	6a 00                	push   $0x0
  8024c6:	6a 00                	push   $0x0
  8024c8:	ff 75 0c             	pushl  0xc(%ebp)
  8024cb:	ff 75 08             	pushl  0x8(%ebp)
  8024ce:	6a 0b                	push   $0xb
  8024d0:	e8 e6 fe ff ff       	call   8023bb <syscall>
  8024d5:	83 c4 18             	add    $0x18,%esp
}
  8024d8:	c9                   	leave  
  8024d9:	c3                   	ret    

008024da <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8024da:	55                   	push   %ebp
  8024db:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8024dd:	6a 00                	push   $0x0
  8024df:	6a 00                	push   $0x0
  8024e1:	6a 00                	push   $0x0
  8024e3:	6a 00                	push   $0x0
  8024e5:	6a 00                	push   $0x0
  8024e7:	6a 0c                	push   $0xc
  8024e9:	e8 cd fe ff ff       	call   8023bb <syscall>
  8024ee:	83 c4 18             	add    $0x18,%esp
}
  8024f1:	c9                   	leave  
  8024f2:	c3                   	ret    

008024f3 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8024f3:	55                   	push   %ebp
  8024f4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8024f6:	6a 00                	push   $0x0
  8024f8:	6a 00                	push   $0x0
  8024fa:	6a 00                	push   $0x0
  8024fc:	6a 00                	push   $0x0
  8024fe:	6a 00                	push   $0x0
  802500:	6a 0d                	push   $0xd
  802502:	e8 b4 fe ff ff       	call   8023bb <syscall>
  802507:	83 c4 18             	add    $0x18,%esp
}
  80250a:	c9                   	leave  
  80250b:	c3                   	ret    

0080250c <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  80250c:	55                   	push   %ebp
  80250d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  80250f:	6a 00                	push   $0x0
  802511:	6a 00                	push   $0x0
  802513:	6a 00                	push   $0x0
  802515:	6a 00                	push   $0x0
  802517:	6a 00                	push   $0x0
  802519:	6a 0e                	push   $0xe
  80251b:	e8 9b fe ff ff       	call   8023bb <syscall>
  802520:	83 c4 18             	add    $0x18,%esp
}
  802523:	c9                   	leave  
  802524:	c3                   	ret    

00802525 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  802525:	55                   	push   %ebp
  802526:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  802528:	6a 00                	push   $0x0
  80252a:	6a 00                	push   $0x0
  80252c:	6a 00                	push   $0x0
  80252e:	6a 00                	push   $0x0
  802530:	6a 00                	push   $0x0
  802532:	6a 0f                	push   $0xf
  802534:	e8 82 fe ff ff       	call   8023bb <syscall>
  802539:	83 c4 18             	add    $0x18,%esp
}
  80253c:	c9                   	leave  
  80253d:	c3                   	ret    

0080253e <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  80253e:	55                   	push   %ebp
  80253f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  802541:	6a 00                	push   $0x0
  802543:	6a 00                	push   $0x0
  802545:	6a 00                	push   $0x0
  802547:	6a 00                	push   $0x0
  802549:	ff 75 08             	pushl  0x8(%ebp)
  80254c:	6a 10                	push   $0x10
  80254e:	e8 68 fe ff ff       	call   8023bb <syscall>
  802553:	83 c4 18             	add    $0x18,%esp
}
  802556:	c9                   	leave  
  802557:	c3                   	ret    

00802558 <sys_scarce_memory>:

void sys_scarce_memory()
{
  802558:	55                   	push   %ebp
  802559:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  80255b:	6a 00                	push   $0x0
  80255d:	6a 00                	push   $0x0
  80255f:	6a 00                	push   $0x0
  802561:	6a 00                	push   $0x0
  802563:	6a 00                	push   $0x0
  802565:	6a 11                	push   $0x11
  802567:	e8 4f fe ff ff       	call   8023bb <syscall>
  80256c:	83 c4 18             	add    $0x18,%esp
}
  80256f:	90                   	nop
  802570:	c9                   	leave  
  802571:	c3                   	ret    

00802572 <sys_cputc>:

void
sys_cputc(const char c)
{
  802572:	55                   	push   %ebp
  802573:	89 e5                	mov    %esp,%ebp
  802575:	83 ec 04             	sub    $0x4,%esp
  802578:	8b 45 08             	mov    0x8(%ebp),%eax
  80257b:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  80257e:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802582:	6a 00                	push   $0x0
  802584:	6a 00                	push   $0x0
  802586:	6a 00                	push   $0x0
  802588:	6a 00                	push   $0x0
  80258a:	50                   	push   %eax
  80258b:	6a 01                	push   $0x1
  80258d:	e8 29 fe ff ff       	call   8023bb <syscall>
  802592:	83 c4 18             	add    $0x18,%esp
}
  802595:	90                   	nop
  802596:	c9                   	leave  
  802597:	c3                   	ret    

00802598 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  802598:	55                   	push   %ebp
  802599:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  80259b:	6a 00                	push   $0x0
  80259d:	6a 00                	push   $0x0
  80259f:	6a 00                	push   $0x0
  8025a1:	6a 00                	push   $0x0
  8025a3:	6a 00                	push   $0x0
  8025a5:	6a 14                	push   $0x14
  8025a7:	e8 0f fe ff ff       	call   8023bb <syscall>
  8025ac:	83 c4 18             	add    $0x18,%esp
}
  8025af:	90                   	nop
  8025b0:	c9                   	leave  
  8025b1:	c3                   	ret    

008025b2 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8025b2:	55                   	push   %ebp
  8025b3:	89 e5                	mov    %esp,%ebp
  8025b5:	83 ec 04             	sub    $0x4,%esp
  8025b8:	8b 45 10             	mov    0x10(%ebp),%eax
  8025bb:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8025be:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8025c1:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8025c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8025c8:	6a 00                	push   $0x0
  8025ca:	51                   	push   %ecx
  8025cb:	52                   	push   %edx
  8025cc:	ff 75 0c             	pushl  0xc(%ebp)
  8025cf:	50                   	push   %eax
  8025d0:	6a 15                	push   $0x15
  8025d2:	e8 e4 fd ff ff       	call   8023bb <syscall>
  8025d7:	83 c4 18             	add    $0x18,%esp
}
  8025da:	c9                   	leave  
  8025db:	c3                   	ret    

008025dc <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8025dc:	55                   	push   %ebp
  8025dd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8025df:	8b 55 10             	mov    0x10(%ebp),%edx
  8025e2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8025e5:	6a 00                	push   $0x0
  8025e7:	6a 00                	push   $0x0
  8025e9:	52                   	push   %edx
  8025ea:	50                   	push   %eax
  8025eb:	ff 75 08             	pushl  0x8(%ebp)
  8025ee:	6a 16                	push   $0x16
  8025f0:	e8 c6 fd ff ff       	call   8023bb <syscall>
  8025f5:	83 c4 18             	add    $0x18,%esp
}
  8025f8:	c9                   	leave  
  8025f9:	c3                   	ret    

008025fa <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8025fa:	55                   	push   %ebp
  8025fb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8025fd:	8b 55 0c             	mov    0xc(%ebp),%edx
  802600:	8b 45 08             	mov    0x8(%ebp),%eax
  802603:	6a 00                	push   $0x0
  802605:	6a 00                	push   $0x0
  802607:	6a 00                	push   $0x0
  802609:	52                   	push   %edx
  80260a:	50                   	push   %eax
  80260b:	6a 17                	push   $0x17
  80260d:	e8 a9 fd ff ff       	call   8023bb <syscall>
  802612:	83 c4 18             	add    $0x18,%esp
}
  802615:	c9                   	leave  
  802616:	c3                   	ret    

00802617 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  802617:	55                   	push   %ebp
  802618:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80261a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80261d:	8b 45 08             	mov    0x8(%ebp),%eax
  802620:	6a 00                	push   $0x0
  802622:	6a 00                	push   $0x0
  802624:	6a 00                	push   $0x0
  802626:	52                   	push   %edx
  802627:	50                   	push   %eax
  802628:	6a 18                	push   $0x18
  80262a:	e8 8c fd ff ff       	call   8023bb <syscall>
  80262f:	83 c4 18             	add    $0x18,%esp
}
  802632:	c9                   	leave  
  802633:	c3                   	ret    

00802634 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  802634:	55                   	push   %ebp
  802635:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  802637:	8b 45 08             	mov    0x8(%ebp),%eax
  80263a:	6a 00                	push   $0x0
  80263c:	ff 75 14             	pushl  0x14(%ebp)
  80263f:	ff 75 10             	pushl  0x10(%ebp)
  802642:	ff 75 0c             	pushl  0xc(%ebp)
  802645:	50                   	push   %eax
  802646:	6a 19                	push   $0x19
  802648:	e8 6e fd ff ff       	call   8023bb <syscall>
  80264d:	83 c4 18             	add    $0x18,%esp
}
  802650:	c9                   	leave  
  802651:	c3                   	ret    

00802652 <sys_run_env>:

void sys_run_env(int32 envId)
{
  802652:	55                   	push   %ebp
  802653:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  802655:	8b 45 08             	mov    0x8(%ebp),%eax
  802658:	6a 00                	push   $0x0
  80265a:	6a 00                	push   $0x0
  80265c:	6a 00                	push   $0x0
  80265e:	6a 00                	push   $0x0
  802660:	50                   	push   %eax
  802661:	6a 1a                	push   $0x1a
  802663:	e8 53 fd ff ff       	call   8023bb <syscall>
  802668:	83 c4 18             	add    $0x18,%esp
}
  80266b:	90                   	nop
  80266c:	c9                   	leave  
  80266d:	c3                   	ret    

0080266e <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  80266e:	55                   	push   %ebp
  80266f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  802671:	8b 45 08             	mov    0x8(%ebp),%eax
  802674:	6a 00                	push   $0x0
  802676:	6a 00                	push   $0x0
  802678:	6a 00                	push   $0x0
  80267a:	6a 00                	push   $0x0
  80267c:	50                   	push   %eax
  80267d:	6a 1b                	push   $0x1b
  80267f:	e8 37 fd ff ff       	call   8023bb <syscall>
  802684:	83 c4 18             	add    $0x18,%esp
}
  802687:	c9                   	leave  
  802688:	c3                   	ret    

00802689 <sys_getenvid>:

int32 sys_getenvid(void)
{
  802689:	55                   	push   %ebp
  80268a:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  80268c:	6a 00                	push   $0x0
  80268e:	6a 00                	push   $0x0
  802690:	6a 00                	push   $0x0
  802692:	6a 00                	push   $0x0
  802694:	6a 00                	push   $0x0
  802696:	6a 05                	push   $0x5
  802698:	e8 1e fd ff ff       	call   8023bb <syscall>
  80269d:	83 c4 18             	add    $0x18,%esp
}
  8026a0:	c9                   	leave  
  8026a1:	c3                   	ret    

008026a2 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8026a2:	55                   	push   %ebp
  8026a3:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8026a5:	6a 00                	push   $0x0
  8026a7:	6a 00                	push   $0x0
  8026a9:	6a 00                	push   $0x0
  8026ab:	6a 00                	push   $0x0
  8026ad:	6a 00                	push   $0x0
  8026af:	6a 06                	push   $0x6
  8026b1:	e8 05 fd ff ff       	call   8023bb <syscall>
  8026b6:	83 c4 18             	add    $0x18,%esp
}
  8026b9:	c9                   	leave  
  8026ba:	c3                   	ret    

008026bb <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8026bb:	55                   	push   %ebp
  8026bc:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8026be:	6a 00                	push   $0x0
  8026c0:	6a 00                	push   $0x0
  8026c2:	6a 00                	push   $0x0
  8026c4:	6a 00                	push   $0x0
  8026c6:	6a 00                	push   $0x0
  8026c8:	6a 07                	push   $0x7
  8026ca:	e8 ec fc ff ff       	call   8023bb <syscall>
  8026cf:	83 c4 18             	add    $0x18,%esp
}
  8026d2:	c9                   	leave  
  8026d3:	c3                   	ret    

008026d4 <sys_exit_env>:


void sys_exit_env(void)
{
  8026d4:	55                   	push   %ebp
  8026d5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8026d7:	6a 00                	push   $0x0
  8026d9:	6a 00                	push   $0x0
  8026db:	6a 00                	push   $0x0
  8026dd:	6a 00                	push   $0x0
  8026df:	6a 00                	push   $0x0
  8026e1:	6a 1c                	push   $0x1c
  8026e3:	e8 d3 fc ff ff       	call   8023bb <syscall>
  8026e8:	83 c4 18             	add    $0x18,%esp
}
  8026eb:	90                   	nop
  8026ec:	c9                   	leave  
  8026ed:	c3                   	ret    

008026ee <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8026ee:	55                   	push   %ebp
  8026ef:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8026f1:	6a 00                	push   $0x0
  8026f3:	6a 00                	push   $0x0
  8026f5:	ff 75 10             	pushl  0x10(%ebp)
  8026f8:	ff 75 0c             	pushl  0xc(%ebp)
  8026fb:	ff 75 08             	pushl  0x8(%ebp)
  8026fe:	6a 13                	push   $0x13
  802700:	e8 b6 fc ff ff       	call   8023bb <syscall>
  802705:	83 c4 18             	add    $0x18,%esp
	return ;
  802708:	90                   	nop
}
  802709:	c9                   	leave  
  80270a:	c3                   	ret    

0080270b <sys_rcr2>:
uint32 sys_rcr2()
{
  80270b:	55                   	push   %ebp
  80270c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  80270e:	6a 00                	push   $0x0
  802710:	6a 00                	push   $0x0
  802712:	6a 00                	push   $0x0
  802714:	6a 00                	push   $0x0
  802716:	6a 00                	push   $0x0
  802718:	6a 1e                	push   $0x1e
  80271a:	e8 9c fc ff ff       	call   8023bb <syscall>
  80271f:	83 c4 18             	add    $0x18,%esp
}
  802722:	c9                   	leave  
  802723:	c3                   	ret    

00802724 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  802724:	55                   	push   %ebp
  802725:	89 e5                	mov    %esp,%ebp
  802727:	83 ec 04             	sub    $0x4,%esp
  80272a:	8b 45 08             	mov    0x8(%ebp),%eax
  80272d:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  802730:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  802734:	6a 00                	push   $0x0
  802736:	6a 00                	push   $0x0
  802738:	6a 00                	push   $0x0
  80273a:	6a 00                	push   $0x0
  80273c:	50                   	push   %eax
  80273d:	6a 1f                	push   $0x1f
  80273f:	e8 77 fc ff ff       	call   8023bb <syscall>
  802744:	83 c4 18             	add    $0x18,%esp
	return ;
  802747:	90                   	nop
}
  802748:	c9                   	leave  
  802749:	c3                   	ret    

0080274a <rsttst>:
void rsttst()
{
  80274a:	55                   	push   %ebp
  80274b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  80274d:	6a 00                	push   $0x0
  80274f:	6a 00                	push   $0x0
  802751:	6a 00                	push   $0x0
  802753:	6a 00                	push   $0x0
  802755:	6a 00                	push   $0x0
  802757:	6a 21                	push   $0x21
  802759:	e8 5d fc ff ff       	call   8023bb <syscall>
  80275e:	83 c4 18             	add    $0x18,%esp
	return ;
  802761:	90                   	nop
}
  802762:	c9                   	leave  
  802763:	c3                   	ret    

00802764 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  802764:	55                   	push   %ebp
  802765:	89 e5                	mov    %esp,%ebp
  802767:	83 ec 04             	sub    $0x4,%esp
  80276a:	8b 45 14             	mov    0x14(%ebp),%eax
  80276d:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  802770:	8b 55 18             	mov    0x18(%ebp),%edx
  802773:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802777:	52                   	push   %edx
  802778:	50                   	push   %eax
  802779:	ff 75 10             	pushl  0x10(%ebp)
  80277c:	ff 75 0c             	pushl  0xc(%ebp)
  80277f:	ff 75 08             	pushl  0x8(%ebp)
  802782:	6a 20                	push   $0x20
  802784:	e8 32 fc ff ff       	call   8023bb <syscall>
  802789:	83 c4 18             	add    $0x18,%esp
	return ;
  80278c:	90                   	nop
}
  80278d:	c9                   	leave  
  80278e:	c3                   	ret    

0080278f <chktst>:
void chktst(uint32 n)
{
  80278f:	55                   	push   %ebp
  802790:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  802792:	6a 00                	push   $0x0
  802794:	6a 00                	push   $0x0
  802796:	6a 00                	push   $0x0
  802798:	6a 00                	push   $0x0
  80279a:	ff 75 08             	pushl  0x8(%ebp)
  80279d:	6a 22                	push   $0x22
  80279f:	e8 17 fc ff ff       	call   8023bb <syscall>
  8027a4:	83 c4 18             	add    $0x18,%esp
	return ;
  8027a7:	90                   	nop
}
  8027a8:	c9                   	leave  
  8027a9:	c3                   	ret    

008027aa <inctst>:

void inctst()
{
  8027aa:	55                   	push   %ebp
  8027ab:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  8027ad:	6a 00                	push   $0x0
  8027af:	6a 00                	push   $0x0
  8027b1:	6a 00                	push   $0x0
  8027b3:	6a 00                	push   $0x0
  8027b5:	6a 00                	push   $0x0
  8027b7:	6a 23                	push   $0x23
  8027b9:	e8 fd fb ff ff       	call   8023bb <syscall>
  8027be:	83 c4 18             	add    $0x18,%esp
	return ;
  8027c1:	90                   	nop
}
  8027c2:	c9                   	leave  
  8027c3:	c3                   	ret    

008027c4 <gettst>:
uint32 gettst()
{
  8027c4:	55                   	push   %ebp
  8027c5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  8027c7:	6a 00                	push   $0x0
  8027c9:	6a 00                	push   $0x0
  8027cb:	6a 00                	push   $0x0
  8027cd:	6a 00                	push   $0x0
  8027cf:	6a 00                	push   $0x0
  8027d1:	6a 24                	push   $0x24
  8027d3:	e8 e3 fb ff ff       	call   8023bb <syscall>
  8027d8:	83 c4 18             	add    $0x18,%esp
}
  8027db:	c9                   	leave  
  8027dc:	c3                   	ret    

008027dd <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  8027dd:	55                   	push   %ebp
  8027de:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  8027e0:	6a 00                	push   $0x0
  8027e2:	6a 00                	push   $0x0
  8027e4:	6a 00                	push   $0x0
  8027e6:	6a 00                	push   $0x0
  8027e8:	6a 00                	push   $0x0
  8027ea:	6a 25                	push   $0x25
  8027ec:	e8 ca fb ff ff       	call   8023bb <syscall>
  8027f1:	83 c4 18             	add    $0x18,%esp
  8027f4:	a3 48 50 80 00       	mov    %eax,0x805048
	return uheapPlaceStrategy ;
  8027f9:	a1 48 50 80 00       	mov    0x805048,%eax
}
  8027fe:	c9                   	leave  
  8027ff:	c3                   	ret    

00802800 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  802800:	55                   	push   %ebp
  802801:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  802803:	8b 45 08             	mov    0x8(%ebp),%eax
  802806:	a3 48 50 80 00       	mov    %eax,0x805048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  80280b:	6a 00                	push   $0x0
  80280d:	6a 00                	push   $0x0
  80280f:	6a 00                	push   $0x0
  802811:	6a 00                	push   $0x0
  802813:	ff 75 08             	pushl  0x8(%ebp)
  802816:	6a 26                	push   $0x26
  802818:	e8 9e fb ff ff       	call   8023bb <syscall>
  80281d:	83 c4 18             	add    $0x18,%esp
	return ;
  802820:	90                   	nop
}
  802821:	c9                   	leave  
  802822:	c3                   	ret    

00802823 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  802823:	55                   	push   %ebp
  802824:	89 e5                	mov    %esp,%ebp
  802826:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  802827:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80282a:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80282d:	8b 55 0c             	mov    0xc(%ebp),%edx
  802830:	8b 45 08             	mov    0x8(%ebp),%eax
  802833:	6a 00                	push   $0x0
  802835:	53                   	push   %ebx
  802836:	51                   	push   %ecx
  802837:	52                   	push   %edx
  802838:	50                   	push   %eax
  802839:	6a 27                	push   $0x27
  80283b:	e8 7b fb ff ff       	call   8023bb <syscall>
  802840:	83 c4 18             	add    $0x18,%esp
}
  802843:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802846:	c9                   	leave  
  802847:	c3                   	ret    

00802848 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  802848:	55                   	push   %ebp
  802849:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  80284b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80284e:	8b 45 08             	mov    0x8(%ebp),%eax
  802851:	6a 00                	push   $0x0
  802853:	6a 00                	push   $0x0
  802855:	6a 00                	push   $0x0
  802857:	52                   	push   %edx
  802858:	50                   	push   %eax
  802859:	6a 28                	push   $0x28
  80285b:	e8 5b fb ff ff       	call   8023bb <syscall>
  802860:	83 c4 18             	add    $0x18,%esp
}
  802863:	c9                   	leave  
  802864:	c3                   	ret    

00802865 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  802865:	55                   	push   %ebp
  802866:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  802868:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80286b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80286e:	8b 45 08             	mov    0x8(%ebp),%eax
  802871:	6a 00                	push   $0x0
  802873:	51                   	push   %ecx
  802874:	ff 75 10             	pushl  0x10(%ebp)
  802877:	52                   	push   %edx
  802878:	50                   	push   %eax
  802879:	6a 29                	push   $0x29
  80287b:	e8 3b fb ff ff       	call   8023bb <syscall>
  802880:	83 c4 18             	add    $0x18,%esp
}
  802883:	c9                   	leave  
  802884:	c3                   	ret    

00802885 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  802885:	55                   	push   %ebp
  802886:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  802888:	6a 00                	push   $0x0
  80288a:	6a 00                	push   $0x0
  80288c:	ff 75 10             	pushl  0x10(%ebp)
  80288f:	ff 75 0c             	pushl  0xc(%ebp)
  802892:	ff 75 08             	pushl  0x8(%ebp)
  802895:	6a 12                	push   $0x12
  802897:	e8 1f fb ff ff       	call   8023bb <syscall>
  80289c:	83 c4 18             	add    $0x18,%esp
	return ;
  80289f:	90                   	nop
}
  8028a0:	c9                   	leave  
  8028a1:	c3                   	ret    

008028a2 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  8028a2:	55                   	push   %ebp
  8028a3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  8028a5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8028a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8028ab:	6a 00                	push   $0x0
  8028ad:	6a 00                	push   $0x0
  8028af:	6a 00                	push   $0x0
  8028b1:	52                   	push   %edx
  8028b2:	50                   	push   %eax
  8028b3:	6a 2a                	push   $0x2a
  8028b5:	e8 01 fb ff ff       	call   8023bb <syscall>
  8028ba:	83 c4 18             	add    $0x18,%esp
	return;
  8028bd:	90                   	nop
}
  8028be:	c9                   	leave  
  8028bf:	c3                   	ret    

008028c0 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  8028c0:	55                   	push   %ebp
  8028c1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  8028c3:	6a 00                	push   $0x0
  8028c5:	6a 00                	push   $0x0
  8028c7:	6a 00                	push   $0x0
  8028c9:	6a 00                	push   $0x0
  8028cb:	6a 00                	push   $0x0
  8028cd:	6a 2b                	push   $0x2b
  8028cf:	e8 e7 fa ff ff       	call   8023bb <syscall>
  8028d4:	83 c4 18             	add    $0x18,%esp
}
  8028d7:	c9                   	leave  
  8028d8:	c3                   	ret    

008028d9 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  8028d9:	55                   	push   %ebp
  8028da:	89 e5                	mov    %esp,%ebp
  8028dc:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  8028df:	83 ec 04             	sub    $0x4,%esp
  8028e2:	68 98 43 80 00       	push   $0x804398
  8028e7:	68 0a 01 00 00       	push   $0x10a
  8028ec:	68 a8 43 80 00       	push   $0x8043a8
  8028f1:	e8 35 e1 ff ff       	call   800a2b <_panic>

008028f6 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  8028f6:	55                   	push   %ebp
  8028f7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  8028f9:	6a 00                	push   $0x0
  8028fb:	6a 00                	push   $0x0
  8028fd:	6a 00                	push   $0x0
  8028ff:	ff 75 0c             	pushl  0xc(%ebp)
  802902:	ff 75 08             	pushl  0x8(%ebp)
  802905:	6a 33                	push   $0x33
  802907:	e8 af fa ff ff       	call   8023bb <syscall>
  80290c:	83 c4 18             	add    $0x18,%esp
	return;
  80290f:	90                   	nop
}
  802910:	c9                   	leave  
  802911:	c3                   	ret    

00802912 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  802912:	55                   	push   %ebp
  802913:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  802915:	6a 00                	push   $0x0
  802917:	6a 00                	push   $0x0
  802919:	6a 00                	push   $0x0
  80291b:	ff 75 0c             	pushl  0xc(%ebp)
  80291e:	ff 75 08             	pushl  0x8(%ebp)
  802921:	6a 34                	push   $0x34
  802923:	e8 93 fa ff ff       	call   8023bb <syscall>
  802928:	83 c4 18             	add    $0x18,%esp
	return ;
  80292b:	90                   	nop
}
  80292c:	c9                   	leave  
  80292d:	c3                   	ret    

0080292e <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  80292e:	55                   	push   %ebp
  80292f:	89 e5                	mov    %esp,%ebp
  802931:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802934:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  80293b:	eb 36                	jmp    802973 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  80293d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802940:	c1 e0 04             	shl    $0x4,%eax
  802943:	05 60 50 80 00       	add    $0x805060,%eax
  802948:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  80294e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802951:	c1 e0 04             	shl    $0x4,%eax
  802954:	05 64 50 80 00       	add    $0x805064,%eax
  802959:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  80295f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802962:	c1 e0 04             	shl    $0x4,%eax
  802965:	05 6c 50 80 00       	add    $0x80506c,%eax
  80296a:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802970:	ff 45 fc             	incl   -0x4(%ebp)
  802973:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  802977:	7e c4                	jle    80293d <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802979:	90                   	nop
  80297a:	c9                   	leave  
  80297b:	c3                   	ret    

0080297c <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  80297c:	55                   	push   %ebp
  80297d:	89 e5                	mov    %esp,%ebp
  80297f:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802982:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802989:	eb 24                	jmp    8029af <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  80298b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80298e:	c1 e0 04             	shl    $0x4,%eax
  802991:	05 6c 50 80 00       	add    $0x80506c,%eax
  802996:	8b 00                	mov    (%eax),%eax
  802998:	83 ec 04             	sub    $0x4,%esp
  80299b:	50                   	push   %eax
  80299c:	ff 75 f4             	pushl  -0xc(%ebp)
  80299f:	68 b8 43 80 00       	push   $0x8043b8
  8029a4:	e8 50 e3 ff ff       	call   800cf9 <cprintf>
  8029a9:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8029ac:	ff 45 f4             	incl   -0xc(%ebp)
  8029af:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  8029b3:	7e d6                	jle    80298b <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  8029b5:	90                   	nop
  8029b6:	c9                   	leave  
  8029b7:	c3                   	ret    

008029b8 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  8029b8:	55                   	push   %ebp
  8029b9:	89 e5                	mov    %esp,%ebp
  8029bb:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  8029be:	8b 45 08             	mov    0x8(%ebp),%eax
  8029c1:	83 e8 0a             	sub    $0xa,%eax
  8029c4:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  8029c7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8029ca:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  8029cd:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8029d0:	8a 00                	mov    (%eax),%al
  8029d2:	0f b6 c0             	movzbl %al,%eax
  8029d5:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  8029d8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029db:	ba 01 00 00 00       	mov    $0x1,%edx
  8029e0:	88 c1                	mov    %al,%cl
  8029e2:	d3 e2                	shl    %cl,%edx
  8029e4:	89 d0                	mov    %edx,%eax

}
  8029e6:	c9                   	leave  
  8029e7:	c3                   	ret    

008029e8 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  8029e8:	55                   	push   %ebp
  8029e9:	89 e5                	mov    %esp,%ebp
  8029eb:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  8029ee:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8029f2:	75 0a                	jne    8029fe <alloc_block+0x16>
  8029f4:	b8 00 00 00 00       	mov    $0x0,%eax
  8029f9:	e9 9e 04 00 00       	jmp    802e9c <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  8029fe:	8b 45 08             	mov    0x8(%ebp),%eax
  802a01:	83 c0 0a             	add    $0xa,%eax
  802a04:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802a07:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802a0e:	eb 1e                	jmp    802a2e <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  802a10:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a13:	ba 01 00 00 00       	mov    $0x1,%edx
  802a18:	88 c1                	mov    %al,%cl
  802a1a:	d3 e2                	shl    %cl,%edx
  802a1c:	89 d0                	mov    %edx,%eax
  802a1e:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802a21:	72 08                	jb     802a2b <alloc_block+0x43>
			level=i;
  802a23:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a26:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802a29:	eb 09                	jmp    802a34 <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802a2b:	ff 45 f0             	incl   -0x10(%ebp)
  802a2e:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802a32:	7e dc                	jle    802a10 <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  802a34:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802a3b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a3e:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  802a41:	eb 23                	jmp    802a66 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  802a43:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a46:	c1 e0 04             	shl    $0x4,%eax
  802a49:	05 6c 50 80 00       	add    $0x80506c,%eax
  802a4e:	8b 00                	mov    (%eax),%eax
  802a50:	85 c0                	test   %eax,%eax
  802a52:	74 0f                	je     802a63 <alloc_block+0x7b>
			found = 1;
  802a54:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  802a5b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a5e:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  802a61:	eb 09                	jmp    802a6c <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802a63:	ff 45 e4             	incl   -0x1c(%ebp)
  802a66:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  802a6a:	7e d7                	jle    802a43 <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  802a6c:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802a70:	0f 85 4e 03 00 00    	jne    802dc4 <alloc_block+0x3dc>

		void *address = create_buddy_space();
  802a76:	e8 f3 f2 ff ff       	call   801d6e <create_buddy_space>
  802a7b:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  802a7e:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802a82:	75 0a                	jne    802a8e <alloc_block+0xa6>
  802a84:	b8 00 00 00 00       	mov    $0x0,%eax
  802a89:	e9 0e 04 00 00       	jmp    802e9c <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  802a8e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802a91:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  802a94:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802a97:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802a9a:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802a9d:	05 00 08 00 00       	add    $0x800,%eax
  802aa2:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  802aa5:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802aa8:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  802aab:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802aae:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  802ab2:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ab5:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  802ab8:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802abb:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  802abf:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802ac2:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  802ac5:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  802ac9:	75 14                	jne    802adf <alloc_block+0xf7>
  802acb:	83 ec 04             	sub    $0x4,%esp
  802ace:	68 c8 43 80 00       	push   $0x8043c8
  802ad3:	6a 5a                	push   $0x5a
  802ad5:	68 eb 43 80 00       	push   $0x8043eb
  802ada:	e8 4c df ff ff       	call   800a2b <_panic>
  802adf:	8b 15 10 51 80 00    	mov    0x805110,%edx
  802ae5:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802ae8:	89 50 02             	mov    %edx,0x2(%eax)
  802aeb:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802aee:	8b 40 02             	mov    0x2(%eax),%eax
  802af1:	85 c0                	test   %eax,%eax
  802af3:	74 0d                	je     802b02 <alloc_block+0x11a>
  802af5:	a1 10 51 80 00       	mov    0x805110,%eax
  802afa:	8b 55 cc             	mov    -0x34(%ebp),%edx
  802afd:	89 50 06             	mov    %edx,0x6(%eax)
  802b00:	eb 08                	jmp    802b0a <alloc_block+0x122>
  802b02:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b05:	a3 14 51 80 00       	mov    %eax,0x805114
  802b0a:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b0d:	a3 10 51 80 00       	mov    %eax,0x805110
  802b12:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b15:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802b1c:	a1 1c 51 80 00       	mov    0x80511c,%eax
  802b21:	40                   	inc    %eax
  802b22:	a3 1c 51 80 00       	mov    %eax,0x80511c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  802b27:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802b2b:	75 14                	jne    802b41 <alloc_block+0x159>
  802b2d:	83 ec 04             	sub    $0x4,%esp
  802b30:	68 c8 43 80 00       	push   $0x8043c8
  802b35:	6a 5b                	push   $0x5b
  802b37:	68 eb 43 80 00       	push   $0x8043eb
  802b3c:	e8 ea de ff ff       	call   800a2b <_panic>
  802b41:	8b 15 10 51 80 00    	mov    0x805110,%edx
  802b47:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b4a:	89 50 02             	mov    %edx,0x2(%eax)
  802b4d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b50:	8b 40 02             	mov    0x2(%eax),%eax
  802b53:	85 c0                	test   %eax,%eax
  802b55:	74 0d                	je     802b64 <alloc_block+0x17c>
  802b57:	a1 10 51 80 00       	mov    0x805110,%eax
  802b5c:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802b5f:	89 50 06             	mov    %edx,0x6(%eax)
  802b62:	eb 08                	jmp    802b6c <alloc_block+0x184>
  802b64:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b67:	a3 14 51 80 00       	mov    %eax,0x805114
  802b6c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b6f:	a3 10 51 80 00       	mov    %eax,0x805110
  802b74:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b77:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802b7e:	a1 1c 51 80 00       	mov    0x80511c,%eax
  802b83:	40                   	inc    %eax
  802b84:	a3 1c 51 80 00       	mov    %eax,0x80511c
		first_free_level=BUDDY_UPPER_LEVEL;
  802b89:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  802b90:	e9 2f 02 00 00       	jmp    802dc4 <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  802b95:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b98:	c1 e0 04             	shl    $0x4,%eax
  802b9b:	05 60 50 80 00       	add    $0x805060,%eax
  802ba0:	8b 00                	mov    (%eax),%eax
  802ba2:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  802ba5:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802ba9:	75 14                	jne    802bbf <alloc_block+0x1d7>
  802bab:	83 ec 04             	sub    $0x4,%esp
  802bae:	68 03 44 80 00       	push   $0x804403
  802bb3:	6a 62                	push   $0x62
  802bb5:	68 eb 43 80 00       	push   $0x8043eb
  802bba:	e8 6c de ff ff       	call   800a2b <_panic>
  802bbf:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802bc2:	8b 40 02             	mov    0x2(%eax),%eax
  802bc5:	85 c0                	test   %eax,%eax
  802bc7:	74 11                	je     802bda <alloc_block+0x1f2>
  802bc9:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802bcc:	8b 40 02             	mov    0x2(%eax),%eax
  802bcf:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802bd2:	8b 52 06             	mov    0x6(%edx),%edx
  802bd5:	89 50 06             	mov    %edx,0x6(%eax)
  802bd8:	eb 14                	jmp    802bee <alloc_block+0x206>
  802bda:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802bdd:	8b 40 06             	mov    0x6(%eax),%eax
  802be0:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802be3:	c1 e2 04             	shl    $0x4,%edx
  802be6:	81 c2 64 50 80 00    	add    $0x805064,%edx
  802bec:	89 02                	mov    %eax,(%edx)
  802bee:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802bf1:	8b 40 06             	mov    0x6(%eax),%eax
  802bf4:	85 c0                	test   %eax,%eax
  802bf6:	74 11                	je     802c09 <alloc_block+0x221>
  802bf8:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802bfb:	8b 40 06             	mov    0x6(%eax),%eax
  802bfe:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802c01:	8b 52 02             	mov    0x2(%edx),%edx
  802c04:	89 50 02             	mov    %edx,0x2(%eax)
  802c07:	eb 14                	jmp    802c1d <alloc_block+0x235>
  802c09:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c0c:	8b 40 02             	mov    0x2(%eax),%eax
  802c0f:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802c12:	c1 e2 04             	shl    $0x4,%edx
  802c15:	81 c2 60 50 80 00    	add    $0x805060,%edx
  802c1b:	89 02                	mov    %eax,(%edx)
  802c1d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c20:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802c27:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c2a:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802c31:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c34:	c1 e0 04             	shl    $0x4,%eax
  802c37:	05 6c 50 80 00       	add    $0x80506c,%eax
  802c3c:	8b 00                	mov    (%eax),%eax
  802c3e:	8d 50 ff             	lea    -0x1(%eax),%edx
  802c41:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c44:	c1 e0 04             	shl    $0x4,%eax
  802c47:	05 6c 50 80 00       	add    $0x80506c,%eax
  802c4c:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  802c4e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c51:	48                   	dec    %eax
  802c52:	ba 01 00 00 00       	mov    $0x1,%edx
  802c57:	88 c1                	mov    %al,%cl
  802c59:	d3 e2                	shl    %cl,%edx
  802c5b:	89 d0                	mov    %edx,%eax
  802c5d:	89 c2                	mov    %eax,%edx
  802c5f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c62:	31 d0                	xor    %edx,%eax
  802c64:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  802c67:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802c6a:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  802c6d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c70:	8d 50 ff             	lea    -0x1(%eax),%edx
  802c73:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802c76:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  802c78:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802c7b:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  802c7f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c82:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802c86:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c89:	8d 50 ff             	lea    -0x1(%eax),%edx
  802c8c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c8f:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  802c91:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802c95:	75 14                	jne    802cab <alloc_block+0x2c3>
  802c97:	83 ec 04             	sub    $0x4,%esp
  802c9a:	68 c8 43 80 00       	push   $0x8043c8
  802c9f:	6a 69                	push   $0x69
  802ca1:	68 eb 43 80 00       	push   $0x8043eb
  802ca6:	e8 80 dd ff ff       	call   800a2b <_panic>
  802cab:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cae:	48                   	dec    %eax
  802caf:	c1 e0 04             	shl    $0x4,%eax
  802cb2:	05 60 50 80 00       	add    $0x805060,%eax
  802cb7:	8b 10                	mov    (%eax),%edx
  802cb9:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802cbc:	89 50 02             	mov    %edx,0x2(%eax)
  802cbf:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802cc2:	8b 40 02             	mov    0x2(%eax),%eax
  802cc5:	85 c0                	test   %eax,%eax
  802cc7:	74 16                	je     802cdf <alloc_block+0x2f7>
  802cc9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ccc:	48                   	dec    %eax
  802ccd:	c1 e0 04             	shl    $0x4,%eax
  802cd0:	05 60 50 80 00       	add    $0x805060,%eax
  802cd5:	8b 00                	mov    (%eax),%eax
  802cd7:	8b 55 c0             	mov    -0x40(%ebp),%edx
  802cda:	89 50 06             	mov    %edx,0x6(%eax)
  802cdd:	eb 12                	jmp    802cf1 <alloc_block+0x309>
  802cdf:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ce2:	48                   	dec    %eax
  802ce3:	c1 e0 04             	shl    $0x4,%eax
  802ce6:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  802cec:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802cef:	89 02                	mov    %eax,(%edx)
  802cf1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cf4:	48                   	dec    %eax
  802cf5:	c1 e0 04             	shl    $0x4,%eax
  802cf8:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  802cfe:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802d01:	89 02                	mov    %eax,(%edx)
  802d03:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802d06:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802d0d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d10:	48                   	dec    %eax
  802d11:	89 c2                	mov    %eax,%edx
  802d13:	c1 e2 04             	shl    $0x4,%edx
  802d16:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  802d1c:	8b 12                	mov    (%edx),%edx
  802d1e:	42                   	inc    %edx
  802d1f:	c1 e0 04             	shl    $0x4,%eax
  802d22:	05 6c 50 80 00       	add    $0x80506c,%eax
  802d27:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  802d29:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802d2d:	75 14                	jne    802d43 <alloc_block+0x35b>
  802d2f:	83 ec 04             	sub    $0x4,%esp
  802d32:	68 c8 43 80 00       	push   $0x8043c8
  802d37:	6a 6a                	push   $0x6a
  802d39:	68 eb 43 80 00       	push   $0x8043eb
  802d3e:	e8 e8 dc ff ff       	call   800a2b <_panic>
  802d43:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d46:	48                   	dec    %eax
  802d47:	c1 e0 04             	shl    $0x4,%eax
  802d4a:	05 60 50 80 00       	add    $0x805060,%eax
  802d4f:	8b 10                	mov    (%eax),%edx
  802d51:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d54:	89 50 02             	mov    %edx,0x2(%eax)
  802d57:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d5a:	8b 40 02             	mov    0x2(%eax),%eax
  802d5d:	85 c0                	test   %eax,%eax
  802d5f:	74 16                	je     802d77 <alloc_block+0x38f>
  802d61:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d64:	48                   	dec    %eax
  802d65:	c1 e0 04             	shl    $0x4,%eax
  802d68:	05 60 50 80 00       	add    $0x805060,%eax
  802d6d:	8b 00                	mov    (%eax),%eax
  802d6f:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802d72:	89 50 06             	mov    %edx,0x6(%eax)
  802d75:	eb 12                	jmp    802d89 <alloc_block+0x3a1>
  802d77:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d7a:	48                   	dec    %eax
  802d7b:	c1 e0 04             	shl    $0x4,%eax
  802d7e:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  802d84:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d87:	89 02                	mov    %eax,(%edx)
  802d89:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d8c:	48                   	dec    %eax
  802d8d:	c1 e0 04             	shl    $0x4,%eax
  802d90:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  802d96:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d99:	89 02                	mov    %eax,(%edx)
  802d9b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d9e:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802da5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802da8:	48                   	dec    %eax
  802da9:	89 c2                	mov    %eax,%edx
  802dab:	c1 e2 04             	shl    $0x4,%edx
  802dae:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  802db4:	8b 12                	mov    (%edx),%edx
  802db6:	42                   	inc    %edx
  802db7:	c1 e0 04             	shl    $0x4,%eax
  802dba:	05 6c 50 80 00       	add    $0x80506c,%eax
  802dbf:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  802dc1:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  802dc4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802dc7:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802dca:	0f 87 c5 fd ff ff    	ja     802b95 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  802dd0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802dd3:	c1 e0 04             	shl    $0x4,%eax
  802dd6:	05 60 50 80 00       	add    $0x805060,%eax
  802ddb:	8b 00                	mov    (%eax),%eax
  802ddd:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  802de0:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  802de4:	75 14                	jne    802dfa <alloc_block+0x412>
  802de6:	83 ec 04             	sub    $0x4,%esp
  802de9:	68 03 44 80 00       	push   $0x804403
  802dee:	6a 6e                	push   $0x6e
  802df0:	68 eb 43 80 00       	push   $0x8043eb
  802df5:	e8 31 dc ff ff       	call   800a2b <_panic>
  802dfa:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802dfd:	8b 40 02             	mov    0x2(%eax),%eax
  802e00:	85 c0                	test   %eax,%eax
  802e02:	74 11                	je     802e15 <alloc_block+0x42d>
  802e04:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e07:	8b 40 02             	mov    0x2(%eax),%eax
  802e0a:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802e0d:	8b 52 06             	mov    0x6(%edx),%edx
  802e10:	89 50 06             	mov    %edx,0x6(%eax)
  802e13:	eb 14                	jmp    802e29 <alloc_block+0x441>
  802e15:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e18:	8b 40 06             	mov    0x6(%eax),%eax
  802e1b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802e1e:	c1 e2 04             	shl    $0x4,%edx
  802e21:	81 c2 64 50 80 00    	add    $0x805064,%edx
  802e27:	89 02                	mov    %eax,(%edx)
  802e29:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e2c:	8b 40 06             	mov    0x6(%eax),%eax
  802e2f:	85 c0                	test   %eax,%eax
  802e31:	74 11                	je     802e44 <alloc_block+0x45c>
  802e33:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e36:	8b 40 06             	mov    0x6(%eax),%eax
  802e39:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802e3c:	8b 52 02             	mov    0x2(%edx),%edx
  802e3f:	89 50 02             	mov    %edx,0x2(%eax)
  802e42:	eb 14                	jmp    802e58 <alloc_block+0x470>
  802e44:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e47:	8b 40 02             	mov    0x2(%eax),%eax
  802e4a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802e4d:	c1 e2 04             	shl    $0x4,%edx
  802e50:	81 c2 60 50 80 00    	add    $0x805060,%edx
  802e56:	89 02                	mov    %eax,(%edx)
  802e58:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e5b:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802e62:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e65:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802e6c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e6f:	c1 e0 04             	shl    $0x4,%eax
  802e72:	05 6c 50 80 00       	add    $0x80506c,%eax
  802e77:	8b 00                	mov    (%eax),%eax
  802e79:	8d 50 ff             	lea    -0x1(%eax),%edx
  802e7c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e7f:	c1 e0 04             	shl    $0x4,%eax
  802e82:	05 6c 50 80 00       	add    $0x80506c,%eax
  802e87:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  802e89:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e8c:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  802e90:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e93:	83 c0 0a             	add    $0xa,%eax
  802e96:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  802e99:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  802e9c:	c9                   	leave  
  802e9d:	c3                   	ret    

00802e9e <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  802e9e:	55                   	push   %ebp
  802e9f:	89 e5                	mov    %esp,%ebp
  802ea1:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  802ea4:	8b 45 08             	mov    0x8(%ebp),%eax
  802ea7:	83 e8 0a             	sub    $0xa,%eax
  802eaa:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  802ead:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802eb0:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  802eb3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802eb6:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802eba:	e9 1a 01 00 00       	jmp    802fd9 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802ebf:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ec2:	83 c0 0a             	add    $0xa,%eax
  802ec5:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  802ec8:	ff 75 ec             	pushl  -0x14(%ebp)
  802ecb:	e8 e8 fa ff ff       	call   8029b8 <get_block_size>
  802ed0:	83 c4 04             	add    $0x4,%esp
  802ed3:	33 45 f4             	xor    -0xc(%ebp),%eax
  802ed6:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  802ed9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802edc:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  802edf:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ee2:	8a 40 01             	mov    0x1(%eax),%al
  802ee5:	3c 01                	cmp    $0x1,%al
  802ee7:	0f 85 f9 00 00 00    	jne    802fe6 <free_block+0x148>
  802eed:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ef0:	8a 10                	mov    (%eax),%dl
  802ef2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ef5:	8a 00                	mov    (%eax),%al
  802ef7:	38 c2                	cmp    %al,%dl
  802ef9:	0f 85 e7 00 00 00    	jne    802fe6 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  802eff:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f02:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802f05:	73 06                	jae    802f0d <free_block+0x6f>
  802f07:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f0a:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  802f0d:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802f11:	75 17                	jne    802f2a <free_block+0x8c>
  802f13:	83 ec 04             	sub    $0x4,%esp
  802f16:	68 03 44 80 00       	push   $0x804403
  802f1b:	68 83 00 00 00       	push   $0x83
  802f20:	68 eb 43 80 00       	push   $0x8043eb
  802f25:	e8 01 db ff ff       	call   800a2b <_panic>
  802f2a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f2d:	8b 40 02             	mov    0x2(%eax),%eax
  802f30:	85 c0                	test   %eax,%eax
  802f32:	74 11                	je     802f45 <free_block+0xa7>
  802f34:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f37:	8b 40 02             	mov    0x2(%eax),%eax
  802f3a:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802f3d:	8b 52 06             	mov    0x6(%edx),%edx
  802f40:	89 50 06             	mov    %edx,0x6(%eax)
  802f43:	eb 19                	jmp    802f5e <free_block+0xc0>
  802f45:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f48:	8a 00                	mov    (%eax),%al
  802f4a:	0f b6 d0             	movzbl %al,%edx
  802f4d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f50:	8b 40 06             	mov    0x6(%eax),%eax
  802f53:	c1 e2 04             	shl    $0x4,%edx
  802f56:	81 c2 64 50 80 00    	add    $0x805064,%edx
  802f5c:	89 02                	mov    %eax,(%edx)
  802f5e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f61:	8b 40 06             	mov    0x6(%eax),%eax
  802f64:	85 c0                	test   %eax,%eax
  802f66:	74 11                	je     802f79 <free_block+0xdb>
  802f68:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f6b:	8b 40 06             	mov    0x6(%eax),%eax
  802f6e:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802f71:	8b 52 02             	mov    0x2(%edx),%edx
  802f74:	89 50 02             	mov    %edx,0x2(%eax)
  802f77:	eb 19                	jmp    802f92 <free_block+0xf4>
  802f79:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f7c:	8a 00                	mov    (%eax),%al
  802f7e:	0f b6 d0             	movzbl %al,%edx
  802f81:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f84:	8b 40 02             	mov    0x2(%eax),%eax
  802f87:	c1 e2 04             	shl    $0x4,%edx
  802f8a:	81 c2 60 50 80 00    	add    $0x805060,%edx
  802f90:	89 02                	mov    %eax,(%edx)
  802f92:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f95:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802f9c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f9f:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802fa6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fa9:	8a 00                	mov    (%eax),%al
  802fab:	0f b6 c0             	movzbl %al,%eax
  802fae:	89 c2                	mov    %eax,%edx
  802fb0:	c1 e2 04             	shl    $0x4,%edx
  802fb3:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  802fb9:	8b 12                	mov    (%edx),%edx
  802fbb:	4a                   	dec    %edx
  802fbc:	c1 e0 04             	shl    $0x4,%eax
  802fbf:	05 6c 50 80 00       	add    $0x80506c,%eax
  802fc4:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  802fc6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802fc9:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  802fcc:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fcf:	8a 00                	mov    (%eax),%al
  802fd1:	8d 50 01             	lea    0x1(%eax),%edx
  802fd4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fd7:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802fd9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fdc:	8a 00                	mov    (%eax),%al
  802fde:	3c 0b                	cmp    $0xb,%al
  802fe0:	0f 86 d9 fe ff ff    	jbe    802ebf <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  802fe6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fe9:	8a 00                	mov    (%eax),%al
  802feb:	3c 0b                	cmp    $0xb,%al
  802fed:	76 1c                	jbe    80300b <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802fef:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ff2:	83 c0 0a             	add    $0xa,%eax
  802ff5:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  802ff8:	83 ec 0c             	sub    $0xc,%esp
  802ffb:	ff 75 e0             	pushl  -0x20(%ebp)
  802ffe:	e8 b5 ed ff ff       	call   801db8 <delete_buddy_space>
  803003:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  803006:	e9 af 00 00 00       	jmp    8030ba <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  80300b:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  80300f:	75 17                	jne    803028 <free_block+0x18a>
  803011:	83 ec 04             	sub    $0x4,%esp
  803014:	68 c8 43 80 00       	push   $0x8043c8
  803019:	68 8d 00 00 00       	push   $0x8d
  80301e:	68 eb 43 80 00       	push   $0x8043eb
  803023:	e8 03 da ff ff       	call   800a2b <_panic>
  803028:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80302b:	8a 00                	mov    (%eax),%al
  80302d:	0f b6 c0             	movzbl %al,%eax
  803030:	c1 e0 04             	shl    $0x4,%eax
  803033:	05 60 50 80 00       	add    $0x805060,%eax
  803038:	8b 10                	mov    (%eax),%edx
  80303a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80303d:	89 50 02             	mov    %edx,0x2(%eax)
  803040:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803043:	8b 40 02             	mov    0x2(%eax),%eax
  803046:	85 c0                	test   %eax,%eax
  803048:	74 1a                	je     803064 <free_block+0x1c6>
  80304a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80304d:	8a 00                	mov    (%eax),%al
  80304f:	0f b6 c0             	movzbl %al,%eax
  803052:	c1 e0 04             	shl    $0x4,%eax
  803055:	05 60 50 80 00       	add    $0x805060,%eax
  80305a:	8b 00                	mov    (%eax),%eax
  80305c:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80305f:	89 50 06             	mov    %edx,0x6(%eax)
  803062:	eb 16                	jmp    80307a <free_block+0x1dc>
  803064:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803067:	8a 00                	mov    (%eax),%al
  803069:	0f b6 c0             	movzbl %al,%eax
  80306c:	c1 e0 04             	shl    $0x4,%eax
  80306f:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  803075:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803078:	89 02                	mov    %eax,(%edx)
  80307a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80307d:	8a 00                	mov    (%eax),%al
  80307f:	0f b6 c0             	movzbl %al,%eax
  803082:	c1 e0 04             	shl    $0x4,%eax
  803085:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  80308b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80308e:	89 02                	mov    %eax,(%edx)
  803090:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803093:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80309a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80309d:	8a 00                	mov    (%eax),%al
  80309f:	0f b6 c0             	movzbl %al,%eax
  8030a2:	89 c2                	mov    %eax,%edx
  8030a4:	c1 e2 04             	shl    $0x4,%edx
  8030a7:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  8030ad:	8b 12                	mov    (%edx),%edx
  8030af:	42                   	inc    %edx
  8030b0:	c1 e0 04             	shl    $0x4,%eax
  8030b3:	05 6c 50 80 00       	add    $0x80506c,%eax
  8030b8:	89 10                	mov    %edx,(%eax)
}
  8030ba:	90                   	nop
  8030bb:	c9                   	leave  
  8030bc:	c3                   	ret    

008030bd <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  8030bd:	55                   	push   %ebp
  8030be:	89 e5                	mov    %esp,%ebp
  8030c0:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if(va==NULL) return alloc_block(newSize);
  8030c3:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8030c7:	75 13                	jne    8030dc <realloc_block+0x1f>
  8030c9:	83 ec 0c             	sub    $0xc,%esp
  8030cc:	ff 75 0c             	pushl  0xc(%ebp)
  8030cf:	e8 14 f9 ff ff       	call   8029e8 <alloc_block>
  8030d4:	83 c4 10             	add    $0x10,%esp
  8030d7:	e9 a7 03 00 00       	jmp    803483 <realloc_block+0x3c6>
	if(newSize==0){
  8030dc:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8030e0:	75 18                	jne    8030fa <realloc_block+0x3d>
		free_block(va);
  8030e2:	83 ec 0c             	sub    $0xc,%esp
  8030e5:	ff 75 08             	pushl  0x8(%ebp)
  8030e8:	e8 b1 fd ff ff       	call   802e9e <free_block>
  8030ed:	83 c4 10             	add    $0x10,%esp
		return NULL;
  8030f0:	b8 00 00 00 00       	mov    $0x0,%eax
  8030f5:	e9 89 03 00 00       	jmp    803483 <realloc_block+0x3c6>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
  8030fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8030fd:	83 e8 0a             	sub    $0xa,%eax
  803100:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
  803103:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803106:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 real_size= newSize+META_DATA_SIZE;
  803109:	8b 45 0c             	mov    0xc(%ebp),%eax
  80310c:	83 c0 0a             	add    $0xa,%eax
  80310f:	89 45 dc             	mov    %eax,-0x24(%ebp)
	int needed_level=-1;
  803112:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  803119:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  803120:	eb 1e                	jmp    803140 <realloc_block+0x83>
		if(BLOCK_SIZE(i)>=real_size){
  803122:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803125:	ba 01 00 00 00       	mov    $0x1,%edx
  80312a:	88 c1                	mov    %al,%cl
  80312c:	d3 e2                	shl    %cl,%edx
  80312e:	89 d0                	mov    %edx,%eax
  803130:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  803133:	72 08                	jb     80313d <realloc_block+0x80>
			needed_level=i;
  803135:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803138:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  80313b:	eb 09                	jmp    803146 <realloc_block+0x89>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
	uint32 real_size= newSize+META_DATA_SIZE;
	int needed_level=-1;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  80313d:	ff 45 f0             	incl   -0x10(%ebp)
  803140:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  803144:	7e dc                	jle    803122 <realloc_block+0x65>
		if(BLOCK_SIZE(i)>=real_size){
			needed_level=i;
			break;
		}
	}
	if(needed_level==-1) return NULL;
  803146:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  80314a:	75 0a                	jne    803156 <realloc_block+0x99>
  80314c:	b8 00 00 00 00       	mov    $0x0,%eax
  803151:	e9 2d 03 00 00       	jmp    803483 <realloc_block+0x3c6>
	if(needed_level<=cur->level){
  803156:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803159:	8a 00                	mov    (%eax),%al
  80315b:	0f b6 c0             	movzbl %al,%eax
  80315e:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803161:	0f 8c 0b 01 00 00    	jl     803272 <realloc_block+0x1b5>
		while(cur->level>needed_level){
  803167:	e9 ed 00 00 00       	jmp    803259 <realloc_block+0x19c>
			uint32 baddress= (address^BLOCK_SIZE((cur->level-1)));
  80316c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80316f:	8a 00                	mov    (%eax),%al
  803171:	0f b6 c0             	movzbl %al,%eax
  803174:	48                   	dec    %eax
  803175:	ba 01 00 00 00       	mov    $0x1,%edx
  80317a:	88 c1                	mov    %al,%cl
  80317c:	d3 e2                	shl    %cl,%edx
  80317e:	89 d0                	mov    %edx,%eax
  803180:	33 45 e4             	xor    -0x1c(%ebp),%eax
  803183:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)baddress;
  803186:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803189:	89 45 d4             	mov    %eax,-0x2c(%ebp)
			cur->level--;
  80318c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80318f:	8a 00                	mov    (%eax),%al
  803191:	8d 50 ff             	lea    -0x1(%eax),%edx
  803194:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803197:	88 10                	mov    %dl,(%eax)
			buddy->level=cur->level;
  803199:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80319c:	8a 10                	mov    (%eax),%dl
  80319e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8031a1:	88 10                	mov    %dl,(%eax)
			buddy->is_free=1;
  8031a3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8031a6:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
  8031aa:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  8031ae:	75 17                	jne    8031c7 <realloc_block+0x10a>
  8031b0:	83 ec 04             	sub    $0x4,%esp
  8031b3:	68 c8 43 80 00       	push   $0x8043c8
  8031b8:	68 b4 00 00 00       	push   $0xb4
  8031bd:	68 eb 43 80 00       	push   $0x8043eb
  8031c2:	e8 64 d8 ff ff       	call   800a2b <_panic>
  8031c7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8031ca:	8a 00                	mov    (%eax),%al
  8031cc:	0f b6 c0             	movzbl %al,%eax
  8031cf:	c1 e0 04             	shl    $0x4,%eax
  8031d2:	05 60 50 80 00       	add    $0x805060,%eax
  8031d7:	8b 10                	mov    (%eax),%edx
  8031d9:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8031dc:	89 50 02             	mov    %edx,0x2(%eax)
  8031df:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8031e2:	8b 40 02             	mov    0x2(%eax),%eax
  8031e5:	85 c0                	test   %eax,%eax
  8031e7:	74 1a                	je     803203 <realloc_block+0x146>
  8031e9:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8031ec:	8a 00                	mov    (%eax),%al
  8031ee:	0f b6 c0             	movzbl %al,%eax
  8031f1:	c1 e0 04             	shl    $0x4,%eax
  8031f4:	05 60 50 80 00       	add    $0x805060,%eax
  8031f9:	8b 00                	mov    (%eax),%eax
  8031fb:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8031fe:	89 50 06             	mov    %edx,0x6(%eax)
  803201:	eb 16                	jmp    803219 <realloc_block+0x15c>
  803203:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803206:	8a 00                	mov    (%eax),%al
  803208:	0f b6 c0             	movzbl %al,%eax
  80320b:	c1 e0 04             	shl    $0x4,%eax
  80320e:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  803214:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803217:	89 02                	mov    %eax,(%edx)
  803219:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80321c:	8a 00                	mov    (%eax),%al
  80321e:	0f b6 c0             	movzbl %al,%eax
  803221:	c1 e0 04             	shl    $0x4,%eax
  803224:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  80322a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80322d:	89 02                	mov    %eax,(%edx)
  80322f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803232:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803239:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80323c:	8a 00                	mov    (%eax),%al
  80323e:	0f b6 c0             	movzbl %al,%eax
  803241:	89 c2                	mov    %eax,%edx
  803243:	c1 e2 04             	shl    $0x4,%edx
  803246:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  80324c:	8b 12                	mov    (%edx),%edx
  80324e:	42                   	inc    %edx
  80324f:	c1 e0 04             	shl    $0x4,%eax
  803252:	05 6c 50 80 00       	add    $0x80506c,%eax
  803257:	89 10                	mov    %edx,(%eax)
			break;
		}
	}
	if(needed_level==-1) return NULL;
	if(needed_level<=cur->level){
		while(cur->level>needed_level){
  803259:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80325c:	8a 00                	mov    (%eax),%al
  80325e:	0f b6 c0             	movzbl %al,%eax
  803261:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803264:	0f 8f 02 ff ff ff    	jg     80316c <realloc_block+0xaf>
			cur->level--;
			buddy->level=cur->level;
			buddy->is_free=1;
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
		}
		return va;
  80326a:	8b 45 08             	mov    0x8(%ebp),%eax
  80326d:	e9 11 02 00 00       	jmp    803483 <realloc_block+0x3c6>
	}
	uint32 check_address=address;
  803272:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803275:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int check_level=cur->level;
  803278:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80327b:	8a 00                	mov    (%eax),%al
  80327d:	0f b6 c0             	movzbl %al,%eax
  803280:	89 45 e8             	mov    %eax,-0x18(%ebp)
	while(check_level<needed_level){
  803283:	eb 42                	jmp    8032c7 <realloc_block+0x20a>
		uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  803285:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803288:	ba 01 00 00 00       	mov    $0x1,%edx
  80328d:	88 c1                	mov    %al,%cl
  80328f:	d3 e2                	shl    %cl,%edx
  803291:	89 d0                	mov    %edx,%eax
  803293:	33 45 ec             	xor    -0x14(%ebp),%eax
  803296:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  803299:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80329c:	89 45 cc             	mov    %eax,-0x34(%ebp)
		if(buddy->is_free==1 && buddy->level==check_level){
  80329f:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8032a2:	8a 40 01             	mov    0x1(%eax),%al
  8032a5:	3c 01                	cmp    $0x1,%al
  8032a7:	75 26                	jne    8032cf <realloc_block+0x212>
  8032a9:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8032ac:	8a 00                	mov    (%eax),%al
  8032ae:	0f b6 c0             	movzbl %al,%eax
  8032b1:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  8032b4:	75 19                	jne    8032cf <realloc_block+0x212>
			if(buddy_address<check_address) check_address=buddy_address;
  8032b6:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8032b9:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  8032bc:	73 06                	jae    8032c4 <realloc_block+0x207>
  8032be:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8032c1:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  8032c4:	ff 45 e8             	incl   -0x18(%ebp)
		}
		return va;
	}
	uint32 check_address=address;
	int check_level=cur->level;
	while(check_level<needed_level){
  8032c7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8032ca:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8032cd:	7c b6                	jl     803285 <realloc_block+0x1c8>
			check_level++;
		}
		else break;

	}
	if(check_level==needed_level){
  8032cf:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8032d2:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8032d5:	0f 85 56 01 00 00    	jne    803431 <realloc_block+0x374>
		check_address=address;
  8032db:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8032de:	89 45 ec             	mov    %eax,-0x14(%ebp)
		check_level=cur->level;
  8032e1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8032e4:	8a 00                	mov    (%eax),%al
  8032e6:	0f b6 c0             	movzbl %al,%eax
  8032e9:	89 45 e8             	mov    %eax,-0x18(%ebp)
		while(check_level<needed_level){
  8032ec:	e9 e4 00 00 00       	jmp    8033d5 <realloc_block+0x318>
			uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  8032f1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8032f4:	ba 01 00 00 00       	mov    $0x1,%edx
  8032f9:	88 c1                	mov    %al,%cl
  8032fb:	d3 e2                	shl    %cl,%edx
  8032fd:	89 d0                	mov    %edx,%eax
  8032ff:	33 45 ec             	xor    -0x14(%ebp),%eax
  803302:	89 45 c8             	mov    %eax,-0x38(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  803305:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803308:	89 45 c4             	mov    %eax,-0x3c(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  80330b:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  80330f:	75 17                	jne    803328 <realloc_block+0x26b>
  803311:	83 ec 04             	sub    $0x4,%esp
  803314:	68 03 44 80 00       	push   $0x804403
  803319:	68 ca 00 00 00       	push   $0xca
  80331e:	68 eb 43 80 00       	push   $0x8043eb
  803323:	e8 03 d7 ff ff       	call   800a2b <_panic>
  803328:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80332b:	8b 40 02             	mov    0x2(%eax),%eax
  80332e:	85 c0                	test   %eax,%eax
  803330:	74 11                	je     803343 <realloc_block+0x286>
  803332:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803335:	8b 40 02             	mov    0x2(%eax),%eax
  803338:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  80333b:	8b 52 06             	mov    0x6(%edx),%edx
  80333e:	89 50 06             	mov    %edx,0x6(%eax)
  803341:	eb 19                	jmp    80335c <realloc_block+0x29f>
  803343:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803346:	8a 00                	mov    (%eax),%al
  803348:	0f b6 d0             	movzbl %al,%edx
  80334b:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80334e:	8b 40 06             	mov    0x6(%eax),%eax
  803351:	c1 e2 04             	shl    $0x4,%edx
  803354:	81 c2 64 50 80 00    	add    $0x805064,%edx
  80335a:	89 02                	mov    %eax,(%edx)
  80335c:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80335f:	8b 40 06             	mov    0x6(%eax),%eax
  803362:	85 c0                	test   %eax,%eax
  803364:	74 11                	je     803377 <realloc_block+0x2ba>
  803366:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803369:	8b 40 06             	mov    0x6(%eax),%eax
  80336c:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  80336f:	8b 52 02             	mov    0x2(%edx),%edx
  803372:	89 50 02             	mov    %edx,0x2(%eax)
  803375:	eb 19                	jmp    803390 <realloc_block+0x2d3>
  803377:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80337a:	8a 00                	mov    (%eax),%al
  80337c:	0f b6 d0             	movzbl %al,%edx
  80337f:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803382:	8b 40 02             	mov    0x2(%eax),%eax
  803385:	c1 e2 04             	shl    $0x4,%edx
  803388:	81 c2 60 50 80 00    	add    $0x805060,%edx
  80338e:	89 02                	mov    %eax,(%edx)
  803390:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803393:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80339a:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80339d:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8033a4:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8033a7:	8a 00                	mov    (%eax),%al
  8033a9:	0f b6 c0             	movzbl %al,%eax
  8033ac:	89 c2                	mov    %eax,%edx
  8033ae:	c1 e2 04             	shl    $0x4,%edx
  8033b1:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  8033b7:	8b 12                	mov    (%edx),%edx
  8033b9:	4a                   	dec    %edx
  8033ba:	c1 e0 04             	shl    $0x4,%eax
  8033bd:	05 6c 50 80 00       	add    $0x80506c,%eax
  8033c2:	89 10                	mov    %edx,(%eax)
			if(buddy_address<check_address) check_address=buddy_address;
  8033c4:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8033c7:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  8033ca:	73 06                	jae    8033d2 <realloc_block+0x315>
  8033cc:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8033cf:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  8033d2:	ff 45 e8             	incl   -0x18(%ebp)

	}
	if(check_level==needed_level){
		check_address=address;
		check_level=cur->level;
		while(check_level<needed_level){
  8033d5:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8033d8:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8033db:	0f 8c 10 ff ff ff    	jl     8032f1 <realloc_block+0x234>
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
			if(buddy_address<check_address) check_address=buddy_address;
			check_level++;
		}
		void *ret_address= (void *)(check_address+META_DATA_SIZE);
  8033e1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8033e4:	83 c0 0a             	add    $0xa,%eax
  8033e7:	89 45 c0             	mov    %eax,-0x40(%ebp)
		if(va!=ret_address) memmove(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  8033ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8033ed:	3b 45 c0             	cmp    -0x40(%ebp),%eax
  8033f0:	74 23                	je     803415 <realloc_block+0x358>
  8033f2:	83 ec 0c             	sub    $0xc,%esp
  8033f5:	ff 75 08             	pushl  0x8(%ebp)
  8033f8:	e8 bb f5 ff ff       	call   8029b8 <get_block_size>
  8033fd:	83 c4 10             	add    $0x10,%esp
  803400:	83 e8 0a             	sub    $0xa,%eax
  803403:	83 ec 04             	sub    $0x4,%esp
  803406:	50                   	push   %eax
  803407:	ff 75 08             	pushl  0x8(%ebp)
  80340a:	ff 75 c0             	pushl  -0x40(%ebp)
  80340d:	e8 c9 e2 ff ff       	call   8016db <memmove>
  803412:	83 c4 10             	add    $0x10,%esp
		struct BlockMetaData *final = (struct BlockMetaData *) check_address;
  803415:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803418:	89 45 bc             	mov    %eax,-0x44(%ebp)
		final->level=needed_level;
  80341b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80341e:	88 c2                	mov    %al,%dl
  803420:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803423:	88 10                	mov    %dl,(%eax)
		final->is_free=0;
  803425:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803428:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		return ret_address;
  80342c:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80342f:	eb 52                	jmp    803483 <realloc_block+0x3c6>
	}
	void *ret_address=alloc_block(newSize);
  803431:	83 ec 0c             	sub    $0xc,%esp
  803434:	ff 75 0c             	pushl  0xc(%ebp)
  803437:	e8 ac f5 ff ff       	call   8029e8 <alloc_block>
  80343c:	83 c4 10             	add    $0x10,%esp
  80343f:	89 45 b8             	mov    %eax,-0x48(%ebp)
	if(ret_address!=NULL){
  803442:	83 7d b8 00          	cmpl   $0x0,-0x48(%ebp)
  803446:	74 36                	je     80347e <realloc_block+0x3c1>
		memcpy(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  803448:	83 ec 0c             	sub    $0xc,%esp
  80344b:	ff 75 08             	pushl  0x8(%ebp)
  80344e:	e8 65 f5 ff ff       	call   8029b8 <get_block_size>
  803453:	83 c4 10             	add    $0x10,%esp
  803456:	83 e8 0a             	sub    $0xa,%eax
  803459:	83 ec 04             	sub    $0x4,%esp
  80345c:	50                   	push   %eax
  80345d:	ff 75 08             	pushl  0x8(%ebp)
  803460:	ff 75 b8             	pushl  -0x48(%ebp)
  803463:	e8 fb e1 ff ff       	call   801663 <memcpy>
  803468:	83 c4 10             	add    $0x10,%esp
		free_block(va);
  80346b:	83 ec 0c             	sub    $0xc,%esp
  80346e:	ff 75 08             	pushl  0x8(%ebp)
  803471:	e8 28 fa ff ff       	call   802e9e <free_block>
  803476:	83 c4 10             	add    $0x10,%esp
		return ret_address;
  803479:	8b 45 b8             	mov    -0x48(%ebp),%eax
  80347c:	eb 05                	jmp    803483 <realloc_block+0x3c6>
	}
	return NULL;
  80347e:	b8 00 00 00 00       	mov    $0x0,%eax

}
  803483:	c9                   	leave  
  803484:	c3                   	ret    

00803485 <ipc_create_data_message>:


/********************/
/*User IPC Functions*/
/********************/
int ipc_create_data_message(uint8 *data, uint16 length, struct Message* msg){
  803485:	55                   	push   %ebp
  803486:	89 e5                	mov    %esp,%ebp
  803488:	83 ec 14             	sub    $0x14,%esp
  80348b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80348e:	66 89 45 ec          	mov    %ax,-0x14(%ebp)
    int i = 0;
  803492:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
    if (msg==NULL || data==NULL || length==0 ||length>MSG_MAX_SIZE ) {
  803499:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80349d:	74 15                	je     8034b4 <ipc_create_data_message+0x2f>
  80349f:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8034a3:	74 0f                	je     8034b4 <ipc_create_data_message+0x2f>
  8034a5:	66 83 7d ec 00       	cmpw   $0x0,-0x14(%ebp)
  8034aa:	74 08                	je     8034b4 <ipc_create_data_message+0x2f>
  8034ac:	66 81 7d ec 80 00    	cmpw   $0x80,-0x14(%ebp)
  8034b2:	76 07                	jbe    8034bb <ipc_create_data_message+0x36>
        return E_MB_INV_MSG;
  8034b4:	b8 f7 ff ff ff       	mov    $0xfffffff7,%eax
  8034b9:	eb 3e                	jmp    8034f9 <ipc_create_data_message+0x74>
    }
    msg->type = MSG_DATA;
  8034bb:	8b 45 10             	mov    0x10(%ebp),%eax
  8034be:	c6 40 08 01          	movb   $0x1,0x8(%eax)
    while(i<length){
  8034c2:	eb 1a                	jmp    8034de <ipc_create_data_message+0x59>
        msg->data[i] = data[i];
  8034c4:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8034c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8034ca:	01 d0                	add    %edx,%eax
  8034cc:	8a 00                	mov    (%eax),%al
  8034ce:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8034d1:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8034d4:	01 ca                	add    %ecx,%edx
  8034d6:	83 c2 09             	add    $0x9,%edx
  8034d9:	88 02                	mov    %al,(%edx)
        i++;
  8034db:	ff 45 fc             	incl   -0x4(%ebp)
    int i = 0;
    if (msg==NULL || data==NULL || length==0 ||length>MSG_MAX_SIZE ) {
        return E_MB_INV_MSG;
    }
    msg->type = MSG_DATA;
    while(i<length){
  8034de:	0f b7 45 ec          	movzwl -0x14(%ebp),%eax
  8034e2:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8034e5:	7f dd                	jg     8034c4 <ipc_create_data_message+0x3f>
        msg->data[i] = data[i];
        i++;
    }
    msg->length = length;
  8034e7:	8b 55 10             	mov    0x10(%ebp),%edx
  8034ea:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8034ed:	66 89 82 89 00 00 00 	mov    %ax,0x89(%edx)
    return 0;
  8034f4:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8034f9:	c9                   	leave  
  8034fa:	c3                   	ret    

008034fb <ipc_send>:

int ipc_send(uint32 destMailboxHandle,struct Message *msg){
  8034fb:	55                   	push   %ebp
  8034fc:	89 e5                	mov    %esp,%ebp
  8034fe:	53                   	push   %ebx
  8034ff:	83 ec 04             	sub    $0x4,%esp
    if(msg==NULL || msg->length>MSG_MAX_SIZE || msg->senderID != sys_getenvid()){
  803502:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  803506:	74 1e                	je     803526 <ipc_send+0x2b>
  803508:	8b 45 0c             	mov    0xc(%ebp),%eax
  80350b:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  803512:	66 3d 80 00          	cmp    $0x80,%ax
  803516:	77 0e                	ja     803526 <ipc_send+0x2b>
  803518:	8b 45 0c             	mov    0xc(%ebp),%eax
  80351b:	8b 18                	mov    (%eax),%ebx
  80351d:	e8 67 f1 ff ff       	call   802689 <sys_getenvid>
  803522:	39 c3                	cmp    %eax,%ebx
  803524:	74 07                	je     80352d <ipc_send+0x32>
        return E_MB_OPER_FAILED;
  803526:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  80352b:	eb 2e                	jmp    80355b <ipc_send+0x60>
    }
    if(sys_ipc_send(destMailboxHandle, msg) != 0){
  80352d:	83 ec 08             	sub    $0x8,%esp
  803530:	ff 75 0c             	pushl  0xc(%ebp)
  803533:	ff 75 08             	pushl  0x8(%ebp)
  803536:	e8 ec 02 00 00       	call   803827 <sys_ipc_send>
  80353b:	83 c4 10             	add    $0x10,%esp
  80353e:	85 c0                	test   %eax,%eax
  803540:	74 14                	je     803556 <ipc_send+0x5b>
        panic("Error");
  803542:	83 ec 04             	sub    $0x4,%esp
  803545:	68 24 44 80 00       	push   $0x804424
  80354a:	6a 22                	push   $0x22
  80354c:	68 2a 44 80 00       	push   $0x80442a
  803551:	e8 d5 d4 ff ff       	call   800a2b <_panic>
    }
    return 0;
  803556:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80355b:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80355e:	c9                   	leave  
  80355f:	c3                   	ret    

00803560 <ipc_receive>:

int ipc_receive(uint32 srcMailboxHandle,struct Message *msg){
  803560:	55                   	push   %ebp
  803561:	89 e5                	mov    %esp,%ebp
  803563:	53                   	push   %ebx
  803564:	83 ec 04             	sub    $0x4,%esp
    if(msg==NULL || msg->length>MSG_MAX_SIZE || (msg->receiverID != sys_getenvid() && msg->receiverID != UINT_MAX)){
  803567:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80356b:	74 2a                	je     803597 <ipc_receive+0x37>
  80356d:	8b 45 0c             	mov    0xc(%ebp),%eax
  803570:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  803577:	66 3d 80 00          	cmp    $0x80,%ax
  80357b:	77 1a                	ja     803597 <ipc_receive+0x37>
  80357d:	8b 45 0c             	mov    0xc(%ebp),%eax
  803580:	8b 58 04             	mov    0x4(%eax),%ebx
  803583:	e8 01 f1 ff ff       	call   802689 <sys_getenvid>
  803588:	39 c3                	cmp    %eax,%ebx
  80358a:	74 12                	je     80359e <ipc_receive+0x3e>
  80358c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80358f:	8b 40 04             	mov    0x4(%eax),%eax
  803592:	83 f8 ff             	cmp    $0xffffffff,%eax
  803595:	74 07                	je     80359e <ipc_receive+0x3e>
    return E_MB_OPER_FAILED;
  803597:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  80359c:	eb 2e                	jmp    8035cc <ipc_receive+0x6c>
     }
     if(sys_ipc_receive(srcMailboxHandle,msg)!=0){
  80359e:	83 ec 08             	sub    $0x8,%esp
  8035a1:	ff 75 0c             	pushl  0xc(%ebp)
  8035a4:	ff 75 08             	pushl  0x8(%ebp)
  8035a7:	e8 9d 02 00 00       	call   803849 <sys_ipc_receive>
  8035ac:	83 c4 10             	add    $0x10,%esp
  8035af:	85 c0                	test   %eax,%eax
  8035b1:	74 14                	je     8035c7 <ipc_receive+0x67>
    panic("Error");
  8035b3:	83 ec 04             	sub    $0x4,%esp
  8035b6:	68 24 44 80 00       	push   $0x804424
  8035bb:	6a 2c                	push   $0x2c
  8035bd:	68 2a 44 80 00       	push   $0x80442a
  8035c2:	e8 64 d4 ff ff       	call   800a2b <_panic>
     }
    return 0;
  8035c7:	b8 00 00 00 00       	mov    $0x0,%eax

}
  8035cc:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8035cf:	c9                   	leave  
  8035d0:	c3                   	ret    

008035d1 <ipc_broadcast>:

int ipc_broadcast(uint32 destMailboxHandle, struct Message *msg)
{
  8035d1:	55                   	push   %ebp
  8035d2:	89 e5                	mov    %esp,%ebp
  8035d4:	53                   	push   %ebx
  8035d5:	83 ec 14             	sub    $0x14,%esp
  int ret;

  if (msg == NULL || msg->senderID != sys_getenvid() || msg->receiverID != UINT_MAX)
  8035d8:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8035dc:	74 19                	je     8035f7 <ipc_broadcast+0x26>
  8035de:	8b 45 0c             	mov    0xc(%ebp),%eax
  8035e1:	8b 18                	mov    (%eax),%ebx
  8035e3:	e8 a1 f0 ff ff       	call   802689 <sys_getenvid>
  8035e8:	39 c3                	cmp    %eax,%ebx
  8035ea:	75 0b                	jne    8035f7 <ipc_broadcast+0x26>
  8035ec:	8b 45 0c             	mov    0xc(%ebp),%eax
  8035ef:	8b 40 04             	mov    0x4(%eax),%eax
  8035f2:	83 f8 ff             	cmp    $0xffffffff,%eax
  8035f5:	74 07                	je     8035fe <ipc_broadcast+0x2d>
    return E_MB_OPER_FAILED;
  8035f7:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  8035fc:	eb 56                	jmp    803654 <ipc_broadcast+0x83>

  if (msg->type == MSG_DATA && (msg->length == 0 || msg->length > MSG_MAX_SIZE))
  8035fe:	8b 45 0c             	mov    0xc(%ebp),%eax
  803601:	8a 40 08             	mov    0x8(%eax),%al
  803604:	3c 01                	cmp    $0x1,%al
  803606:	75 26                	jne    80362e <ipc_broadcast+0x5d>
  803608:	8b 45 0c             	mov    0xc(%ebp),%eax
  80360b:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  803612:	66 85 c0             	test   %ax,%ax
  803615:	74 10                	je     803627 <ipc_broadcast+0x56>
  803617:	8b 45 0c             	mov    0xc(%ebp),%eax
  80361a:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  803621:	66 3d 80 00          	cmp    $0x80,%ax
  803625:	76 07                	jbe    80362e <ipc_broadcast+0x5d>
    return E_MB_OPER_FAILED;
  803627:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  80362c:	eb 26                	jmp    803654 <ipc_broadcast+0x83>

  ret = sys_ipc_broadcast(destMailboxHandle, msg);
  80362e:	83 ec 08             	sub    $0x8,%esp
  803631:	ff 75 0c             	pushl  0xc(%ebp)
  803634:	ff 75 08             	pushl  0x8(%ebp)
  803637:	e8 2f 02 00 00       	call   80386b <sys_ipc_broadcast>
  80363c:	83 c4 10             	add    $0x10,%esp
  80363f:	89 45 f4             	mov    %eax,-0xc(%ebp)
  if (ret < 0)
  803642:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  803646:	79 07                	jns    80364f <ipc_broadcast+0x7e>
    return E_MB_OPER_FAILED;
  803648:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  80364d:	eb 05                	jmp    803654 <ipc_broadcast+0x83>

  return 0;
  80364f:	b8 00 00 00 00       	mov    $0x0,%eax
}
  803654:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  803657:	c9                   	leave  
  803658:	c3                   	ret    

00803659 <ipc_create_mailbox>:

/******************************************************************************/
int ipc_create_mailbox(char *mailboxName)
{
  803659:	55                   	push   %ebp
  80365a:	89 e5                	mov    %esp,%ebp
  80365c:	83 ec 18             	sub    $0x18,%esp
  int ret;

  /* 1. If env list of handles is full, print error and fail. */
  if (LIST_SIZE(&(myEnv->mailboxHandles.mailbox_handles_list)) == MB_MAX_HANDLES)
  80365f:	a1 20 50 80 00       	mov    0x805020,%eax
  803664:	8b 80 60 11 00 00    	mov    0x1160(%eax),%eax
  80366a:	83 f8 20             	cmp    $0x20,%eax
  80366d:	75 22                	jne    803691 <ipc_create_mailbox+0x38>
  {
    cprintf_colored(TEXT_ERROR_CLR, "[%d] run out of mailbox handles! can't create more\n", myEnv->env_id);
  80366f:	a1 20 50 80 00       	mov    0x805020,%eax
  803674:	8b 40 08             	mov    0x8(%eax),%eax
  803677:	83 ec 04             	sub    $0x4,%esp
  80367a:	50                   	push   %eax
  80367b:	68 34 44 80 00       	push   $0x804434
  803680:	6a 7c                	push   $0x7c
  803682:	e8 9f d6 ff ff       	call   800d26 <cprintf_colored>
  803687:	83 c4 10             	add    $0x10,%esp
    return E_MB_OPER_FAILED;
  80368a:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  80368f:	eb 21                	jmp    8036b2 <ipc_create_mailbox+0x59>
  }

  /* 2. Call sys_ipc_create_mailbox(). */
  ret = sys_ipc_create_mailbox(mailboxName);
  803691:	83 ec 0c             	sub    $0xc,%esp
  803694:	ff 75 08             	pushl  0x8(%ebp)
  803697:	e8 4a 01 00 00       	call   8037e6 <sys_ipc_create_mailbox>
  80369c:	83 c4 10             	add    $0x10,%esp
  80369f:	89 45 f4             	mov    %eax,-0xc(%ebp)

  /* 3. Negative -> failure; otherwise ret IS the mailbox handle. */
  if (ret < 0)
  8036a2:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8036a6:	79 07                	jns    8036af <ipc_create_mailbox+0x56>
    return E_MB_OPER_FAILED;
  8036a8:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  8036ad:	eb 03                	jmp    8036b2 <ipc_create_mailbox+0x59>
  return ret;
  8036af:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8036b2:	c9                   	leave  
  8036b3:	c3                   	ret    

008036b4 <ipc_delete_mailbox>:

int ipc_delete_mailbox(uint32 mailboxHandle)
{
  8036b4:	55                   	push   %ebp
  8036b5:	89 e5                	mov    %esp,%ebp
  8036b7:	83 ec 18             	sub    $0x18,%esp
  int ret = sys_ipc_delete_mailbox(mailboxHandle);
  8036ba:	83 ec 0c             	sub    $0xc,%esp
  8036bd:	ff 75 08             	pushl  0x8(%ebp)
  8036c0:	e8 42 01 00 00       	call   803807 <sys_ipc_delete_mailbox>
  8036c5:	83 c4 10             	add    $0x10,%esp
  8036c8:	89 45 f4             	mov    %eax,-0xc(%ebp)

  if (ret < 0)
  8036cb:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8036cf:	79 07                	jns    8036d8 <ipc_delete_mailbox+0x24>
    return E_MB_OPER_FAILED;
  8036d1:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  8036d6:	eb 05                	jmp    8036dd <ipc_delete_mailbox+0x29>
  return 0;
  8036d8:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8036dd:	c9                   	leave  
  8036de:	c3                   	ret    

008036df <ipc_connect>:

int ipc_connect(uint32 ownerID, char *mailboxName, uint8 connectType)
{
  8036df:	55                   	push   %ebp
  8036e0:	89 e5                	mov    %esp,%ebp
  8036e2:	83 ec 28             	sub    $0x28,%esp
  8036e5:	8b 45 10             	mov    0x10(%ebp),%eax
  8036e8:	88 45 e4             	mov    %al,-0x1c(%ebp)
  int ret;

  /* 1. The owner cannot connect to its own mailbox. */
  if (connectType == MB_OWNER)
  8036eb:	80 7d e4 01          	cmpb   $0x1,-0x1c(%ebp)
  8036ef:	75 22                	jne    803713 <ipc_connect+0x34>
  {
    cprintf_colored(TEXT_ERROR_CLR, "[%d] is already the owner of %s mailbox! can't connect to it\n", myEnv->env_id, mailboxName);
  8036f1:	a1 20 50 80 00       	mov    0x805020,%eax
  8036f6:	8b 40 08             	mov    0x8(%eax),%eax
  8036f9:	ff 75 0c             	pushl  0xc(%ebp)
  8036fc:	50                   	push   %eax
  8036fd:	68 68 44 80 00       	push   $0x804468
  803702:	6a 7c                	push   $0x7c
  803704:	e8 1d d6 ff ff       	call   800d26 <cprintf_colored>
  803709:	83 c4 10             	add    $0x10,%esp
    return E_MB_OPER_FAILED;
  80370c:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  803711:	eb 5b                	jmp    80376e <ipc_connect+0x8f>
  }

  /* 2. If env list of handles is full, print error and fail. */
  if (LIST_SIZE(&(myEnv->mailboxHandles.mailbox_handles_list)) == MB_MAX_HANDLES)
  803713:	a1 20 50 80 00       	mov    0x805020,%eax
  803718:	8b 80 60 11 00 00    	mov    0x1160(%eax),%eax
  80371e:	83 f8 20             	cmp    $0x20,%eax
  803721:	75 22                	jne    803745 <ipc_connect+0x66>
  {
    cprintf_colored(TEXT_ERROR_CLR, "[%d] run out of mailbox handles! can't connect more\n", myEnv->env_id);
  803723:	a1 20 50 80 00       	mov    0x805020,%eax
  803728:	8b 40 08             	mov    0x8(%eax),%eax
  80372b:	83 ec 04             	sub    $0x4,%esp
  80372e:	50                   	push   %eax
  80372f:	68 a8 44 80 00       	push   $0x8044a8
  803734:	6a 7c                	push   $0x7c
  803736:	e8 eb d5 ff ff       	call   800d26 <cprintf_colored>
  80373b:	83 c4 10             	add    $0x10,%esp
    return E_MB_OPER_FAILED;
  80373e:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  803743:	eb 29                	jmp    80376e <ipc_connect+0x8f>
  }

  /* 3. Call sys_ipc_connect(). */
  ret = sys_ipc_connect(ownerID, mailboxName, connectType);
  803745:	0f b6 45 e4          	movzbl -0x1c(%ebp),%eax
  803749:	83 ec 04             	sub    $0x4,%esp
  80374c:	50                   	push   %eax
  80374d:	ff 75 0c             	pushl  0xc(%ebp)
  803750:	ff 75 08             	pushl  0x8(%ebp)
  803753:	e8 43 00 00 00       	call   80379b <sys_ipc_connect>
  803758:	83 c4 10             	add    $0x10,%esp
  80375b:	89 45 f4             	mov    %eax,-0xc(%ebp)

  /* 4. Negative -> failure; otherwise ret IS the mailbox handle. */
  if (ret < 0)
  80375e:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  803762:	79 07                	jns    80376b <ipc_connect+0x8c>
    return E_MB_OPER_FAILED;
  803764:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  803769:	eb 03                	jmp    80376e <ipc_connect+0x8f>
  return ret;
  80376b:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  80376e:	c9                   	leave  
  80376f:	c3                   	ret    

00803770 <ipc_disconnect>:

int ipc_disconnect(uint32 mailboxHandle)
{
  803770:	55                   	push   %ebp
  803771:	89 e5                	mov    %esp,%ebp
  803773:	83 ec 18             	sub    $0x18,%esp
  int ret = sys_ipc_disconnect(mailboxHandle);
  803776:	83 ec 0c             	sub    $0xc,%esp
  803779:	ff 75 08             	pushl  0x8(%ebp)
  80377c:	e8 45 00 00 00       	call   8037c6 <sys_ipc_disconnect>
  803781:	83 c4 10             	add    $0x10,%esp
  803784:	89 45 f4             	mov    %eax,-0xc(%ebp)

  if (ret < 0)
  803787:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80378b:	79 07                	jns    803794 <ipc_disconnect+0x24>
    return E_MB_OPER_FAILED;
  80378d:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  803792:	eb 05                	jmp    803799 <ipc_disconnect+0x29>
  return 0;
  803794:	b8 00 00 00 00       	mov    $0x0,%eax
}
  803799:	c9                   	leave  
  80379a:	c3                   	ret    

0080379b <sys_ipc_connect>:

/***********************/
/*User IPC System Calls*/
/***********************/
int sys_ipc_connect(uint32 ownerID, char *mailboxName, uint8 type)
{
  80379b:	55                   	push   %ebp
  80379c:	89 e5                	mov    %esp,%ebp
  80379e:	83 ec 18             	sub    $0x18,%esp
  8037a1:	8b 45 10             	mov    0x10(%ebp),%eax
  8037a4:	88 45 f4             	mov    %al,-0xc(%ebp)
  return syscall(SYS_ipc_connect, ownerID, (uint32)mailboxName, (uint32)type, 0, 0);
  8037a7:	0f b6 55 f4          	movzbl -0xc(%ebp),%edx
  8037ab:	8b 45 0c             	mov    0xc(%ebp),%eax
  8037ae:	83 ec 08             	sub    $0x8,%esp
  8037b1:	6a 00                	push   $0x0
  8037b3:	6a 00                	push   $0x0
  8037b5:	52                   	push   %edx
  8037b6:	50                   	push   %eax
  8037b7:	ff 75 08             	pushl  0x8(%ebp)
  8037ba:	6a 2c                	push   $0x2c
  8037bc:	e8 fa eb ff ff       	call   8023bb <syscall>
  8037c1:	83 c4 20             	add    $0x20,%esp
}
  8037c4:	c9                   	leave  
  8037c5:	c3                   	ret    

008037c6 <sys_ipc_disconnect>:
int sys_ipc_disconnect(uint32 mailboxHandle)
{
  8037c6:	55                   	push   %ebp
  8037c7:	89 e5                	mov    %esp,%ebp
  8037c9:	83 ec 08             	sub    $0x8,%esp
  return syscall(SYS_ipc_disconnect, mailboxHandle, 0, 0, 0, 0);
  8037cc:	83 ec 08             	sub    $0x8,%esp
  8037cf:	6a 00                	push   $0x0
  8037d1:	6a 00                	push   $0x0
  8037d3:	6a 00                	push   $0x0
  8037d5:	6a 00                	push   $0x0
  8037d7:	ff 75 08             	pushl  0x8(%ebp)
  8037da:	6a 2d                	push   $0x2d
  8037dc:	e8 da eb ff ff       	call   8023bb <syscall>
  8037e1:	83 c4 20             	add    $0x20,%esp
}
  8037e4:	c9                   	leave  
  8037e5:	c3                   	ret    

008037e6 <sys_ipc_create_mailbox>:
int sys_ipc_create_mailbox(char *mailboxName)
{
  8037e6:	55                   	push   %ebp
  8037e7:	89 e5                	mov    %esp,%ebp
  8037e9:	83 ec 08             	sub    $0x8,%esp
  return syscall(SYS_ipc_create_mailbox, (uint32)mailboxName, 0, 0, 0, 0);
  8037ec:	8b 45 08             	mov    0x8(%ebp),%eax
  8037ef:	83 ec 08             	sub    $0x8,%esp
  8037f2:	6a 00                	push   $0x0
  8037f4:	6a 00                	push   $0x0
  8037f6:	6a 00                	push   $0x0
  8037f8:	6a 00                	push   $0x0
  8037fa:	50                   	push   %eax
  8037fb:	6a 2e                	push   $0x2e
  8037fd:	e8 b9 eb ff ff       	call   8023bb <syscall>
  803802:	83 c4 20             	add    $0x20,%esp
}
  803805:	c9                   	leave  
  803806:	c3                   	ret    

00803807 <sys_ipc_delete_mailbox>:
int sys_ipc_delete_mailbox(uint32 mailboxHandle)
{
  803807:	55                   	push   %ebp
  803808:	89 e5                	mov    %esp,%ebp
  80380a:	83 ec 08             	sub    $0x8,%esp
  return syscall(SYS_ipc_delete_mailbox, mailboxHandle, 0, 0, 0, 0);
  80380d:	83 ec 08             	sub    $0x8,%esp
  803810:	6a 00                	push   $0x0
  803812:	6a 00                	push   $0x0
  803814:	6a 00                	push   $0x0
  803816:	6a 00                	push   $0x0
  803818:	ff 75 08             	pushl  0x8(%ebp)
  80381b:	6a 2f                	push   $0x2f
  80381d:	e8 99 eb ff ff       	call   8023bb <syscall>
  803822:	83 c4 20             	add    $0x20,%esp
}
  803825:	c9                   	leave  
  803826:	c3                   	ret    

00803827 <sys_ipc_send>:
int sys_ipc_send(uint32 destMailboxHandle, struct Message *msg)
{
  803827:	55                   	push   %ebp
  803828:	89 e5                	mov    %esp,%ebp
  80382a:	83 ec 08             	sub    $0x8,%esp
  return syscall(SYS_ipc_send, destMailboxHandle, (uint32)msg, 0, 0, 0);
  80382d:	8b 45 0c             	mov    0xc(%ebp),%eax
  803830:	83 ec 08             	sub    $0x8,%esp
  803833:	6a 00                	push   $0x0
  803835:	6a 00                	push   $0x0
  803837:	6a 00                	push   $0x0
  803839:	50                   	push   %eax
  80383a:	ff 75 08             	pushl  0x8(%ebp)
  80383d:	6a 30                	push   $0x30
  80383f:	e8 77 eb ff ff       	call   8023bb <syscall>
  803844:	83 c4 20             	add    $0x20,%esp
}
  803847:	c9                   	leave  
  803848:	c3                   	ret    

00803849 <sys_ipc_receive>:
int sys_ipc_receive(uint32 srcMailboxHandle, struct Message *msg)
{
  803849:	55                   	push   %ebp
  80384a:	89 e5                	mov    %esp,%ebp
  80384c:	83 ec 08             	sub    $0x8,%esp
  return syscall(SYS_ipc_receive, srcMailboxHandle, (uint32)msg, 0, 0, 0);
  80384f:	8b 45 0c             	mov    0xc(%ebp),%eax
  803852:	83 ec 08             	sub    $0x8,%esp
  803855:	6a 00                	push   $0x0
  803857:	6a 00                	push   $0x0
  803859:	6a 00                	push   $0x0
  80385b:	50                   	push   %eax
  80385c:	ff 75 08             	pushl  0x8(%ebp)
  80385f:	6a 31                	push   $0x31
  803861:	e8 55 eb ff ff       	call   8023bb <syscall>
  803866:	83 c4 20             	add    $0x20,%esp
}
  803869:	c9                   	leave  
  80386a:	c3                   	ret    

0080386b <sys_ipc_broadcast>:
int sys_ipc_broadcast(uint32 destMailboxHandle, struct Message *msg)
{
  80386b:	55                   	push   %ebp
  80386c:	89 e5                	mov    %esp,%ebp
  80386e:	83 ec 08             	sub    $0x8,%esp
  return syscall(SYS_ipc_broadcast, destMailboxHandle, (uint32)msg, 0, 0, 0);
  803871:	8b 45 0c             	mov    0xc(%ebp),%eax
  803874:	83 ec 08             	sub    $0x8,%esp
  803877:	6a 00                	push   $0x0
  803879:	6a 00                	push   $0x0
  80387b:	6a 00                	push   $0x0
  80387d:	50                   	push   %eax
  80387e:	ff 75 08             	pushl  0x8(%ebp)
  803881:	6a 32                	push   $0x32
  803883:	e8 33 eb ff ff       	call   8023bb <syscall>
  803888:	83 c4 20             	add    $0x20,%esp
}
  80388b:	c9                   	leave  
  80388c:	c3                   	ret    
  80388d:	66 90                	xchg   %ax,%ax
  80388f:	90                   	nop

00803890 <__udivdi3>:
  803890:	55                   	push   %ebp
  803891:	57                   	push   %edi
  803892:	56                   	push   %esi
  803893:	53                   	push   %ebx
  803894:	83 ec 1c             	sub    $0x1c,%esp
  803897:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  80389b:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  80389f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8038a3:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  8038a7:	89 ca                	mov    %ecx,%edx
  8038a9:	89 f8                	mov    %edi,%eax
  8038ab:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  8038af:	85 f6                	test   %esi,%esi
  8038b1:	75 2d                	jne    8038e0 <__udivdi3+0x50>
  8038b3:	39 cf                	cmp    %ecx,%edi
  8038b5:	77 65                	ja     80391c <__udivdi3+0x8c>
  8038b7:	89 fd                	mov    %edi,%ebp
  8038b9:	85 ff                	test   %edi,%edi
  8038bb:	75 0b                	jne    8038c8 <__udivdi3+0x38>
  8038bd:	b8 01 00 00 00       	mov    $0x1,%eax
  8038c2:	31 d2                	xor    %edx,%edx
  8038c4:	f7 f7                	div    %edi
  8038c6:	89 c5                	mov    %eax,%ebp
  8038c8:	31 d2                	xor    %edx,%edx
  8038ca:	89 c8                	mov    %ecx,%eax
  8038cc:	f7 f5                	div    %ebp
  8038ce:	89 c1                	mov    %eax,%ecx
  8038d0:	89 d8                	mov    %ebx,%eax
  8038d2:	f7 f5                	div    %ebp
  8038d4:	89 cf                	mov    %ecx,%edi
  8038d6:	89 fa                	mov    %edi,%edx
  8038d8:	83 c4 1c             	add    $0x1c,%esp
  8038db:	5b                   	pop    %ebx
  8038dc:	5e                   	pop    %esi
  8038dd:	5f                   	pop    %edi
  8038de:	5d                   	pop    %ebp
  8038df:	c3                   	ret    
  8038e0:	39 ce                	cmp    %ecx,%esi
  8038e2:	77 28                	ja     80390c <__udivdi3+0x7c>
  8038e4:	0f bd fe             	bsr    %esi,%edi
  8038e7:	83 f7 1f             	xor    $0x1f,%edi
  8038ea:	75 40                	jne    80392c <__udivdi3+0x9c>
  8038ec:	39 ce                	cmp    %ecx,%esi
  8038ee:	72 0a                	jb     8038fa <__udivdi3+0x6a>
  8038f0:	3b 44 24 08          	cmp    0x8(%esp),%eax
  8038f4:	0f 87 9e 00 00 00    	ja     803998 <__udivdi3+0x108>
  8038fa:	b8 01 00 00 00       	mov    $0x1,%eax
  8038ff:	89 fa                	mov    %edi,%edx
  803901:	83 c4 1c             	add    $0x1c,%esp
  803904:	5b                   	pop    %ebx
  803905:	5e                   	pop    %esi
  803906:	5f                   	pop    %edi
  803907:	5d                   	pop    %ebp
  803908:	c3                   	ret    
  803909:	8d 76 00             	lea    0x0(%esi),%esi
  80390c:	31 ff                	xor    %edi,%edi
  80390e:	31 c0                	xor    %eax,%eax
  803910:	89 fa                	mov    %edi,%edx
  803912:	83 c4 1c             	add    $0x1c,%esp
  803915:	5b                   	pop    %ebx
  803916:	5e                   	pop    %esi
  803917:	5f                   	pop    %edi
  803918:	5d                   	pop    %ebp
  803919:	c3                   	ret    
  80391a:	66 90                	xchg   %ax,%ax
  80391c:	89 d8                	mov    %ebx,%eax
  80391e:	f7 f7                	div    %edi
  803920:	31 ff                	xor    %edi,%edi
  803922:	89 fa                	mov    %edi,%edx
  803924:	83 c4 1c             	add    $0x1c,%esp
  803927:	5b                   	pop    %ebx
  803928:	5e                   	pop    %esi
  803929:	5f                   	pop    %edi
  80392a:	5d                   	pop    %ebp
  80392b:	c3                   	ret    
  80392c:	bd 20 00 00 00       	mov    $0x20,%ebp
  803931:	89 eb                	mov    %ebp,%ebx
  803933:	29 fb                	sub    %edi,%ebx
  803935:	89 f9                	mov    %edi,%ecx
  803937:	d3 e6                	shl    %cl,%esi
  803939:	89 c5                	mov    %eax,%ebp
  80393b:	88 d9                	mov    %bl,%cl
  80393d:	d3 ed                	shr    %cl,%ebp
  80393f:	89 e9                	mov    %ebp,%ecx
  803941:	09 f1                	or     %esi,%ecx
  803943:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  803947:	89 f9                	mov    %edi,%ecx
  803949:	d3 e0                	shl    %cl,%eax
  80394b:	89 c5                	mov    %eax,%ebp
  80394d:	89 d6                	mov    %edx,%esi
  80394f:	88 d9                	mov    %bl,%cl
  803951:	d3 ee                	shr    %cl,%esi
  803953:	89 f9                	mov    %edi,%ecx
  803955:	d3 e2                	shl    %cl,%edx
  803957:	8b 44 24 08          	mov    0x8(%esp),%eax
  80395b:	88 d9                	mov    %bl,%cl
  80395d:	d3 e8                	shr    %cl,%eax
  80395f:	09 c2                	or     %eax,%edx
  803961:	89 d0                	mov    %edx,%eax
  803963:	89 f2                	mov    %esi,%edx
  803965:	f7 74 24 0c          	divl   0xc(%esp)
  803969:	89 d6                	mov    %edx,%esi
  80396b:	89 c3                	mov    %eax,%ebx
  80396d:	f7 e5                	mul    %ebp
  80396f:	39 d6                	cmp    %edx,%esi
  803971:	72 19                	jb     80398c <__udivdi3+0xfc>
  803973:	74 0b                	je     803980 <__udivdi3+0xf0>
  803975:	89 d8                	mov    %ebx,%eax
  803977:	31 ff                	xor    %edi,%edi
  803979:	e9 58 ff ff ff       	jmp    8038d6 <__udivdi3+0x46>
  80397e:	66 90                	xchg   %ax,%ax
  803980:	8b 54 24 08          	mov    0x8(%esp),%edx
  803984:	89 f9                	mov    %edi,%ecx
  803986:	d3 e2                	shl    %cl,%edx
  803988:	39 c2                	cmp    %eax,%edx
  80398a:	73 e9                	jae    803975 <__udivdi3+0xe5>
  80398c:	8d 43 ff             	lea    -0x1(%ebx),%eax
  80398f:	31 ff                	xor    %edi,%edi
  803991:	e9 40 ff ff ff       	jmp    8038d6 <__udivdi3+0x46>
  803996:	66 90                	xchg   %ax,%ax
  803998:	31 c0                	xor    %eax,%eax
  80399a:	e9 37 ff ff ff       	jmp    8038d6 <__udivdi3+0x46>
  80399f:	90                   	nop

008039a0 <__umoddi3>:
  8039a0:	55                   	push   %ebp
  8039a1:	57                   	push   %edi
  8039a2:	56                   	push   %esi
  8039a3:	53                   	push   %ebx
  8039a4:	83 ec 1c             	sub    $0x1c,%esp
  8039a7:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  8039ab:	8b 74 24 34          	mov    0x34(%esp),%esi
  8039af:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8039b3:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  8039b7:	89 44 24 0c          	mov    %eax,0xc(%esp)
  8039bb:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  8039bf:	89 f3                	mov    %esi,%ebx
  8039c1:	89 fa                	mov    %edi,%edx
  8039c3:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8039c7:	89 34 24             	mov    %esi,(%esp)
  8039ca:	85 c0                	test   %eax,%eax
  8039cc:	75 1a                	jne    8039e8 <__umoddi3+0x48>
  8039ce:	39 f7                	cmp    %esi,%edi
  8039d0:	0f 86 a2 00 00 00    	jbe    803a78 <__umoddi3+0xd8>
  8039d6:	89 c8                	mov    %ecx,%eax
  8039d8:	89 f2                	mov    %esi,%edx
  8039da:	f7 f7                	div    %edi
  8039dc:	89 d0                	mov    %edx,%eax
  8039de:	31 d2                	xor    %edx,%edx
  8039e0:	83 c4 1c             	add    $0x1c,%esp
  8039e3:	5b                   	pop    %ebx
  8039e4:	5e                   	pop    %esi
  8039e5:	5f                   	pop    %edi
  8039e6:	5d                   	pop    %ebp
  8039e7:	c3                   	ret    
  8039e8:	39 f0                	cmp    %esi,%eax
  8039ea:	0f 87 ac 00 00 00    	ja     803a9c <__umoddi3+0xfc>
  8039f0:	0f bd e8             	bsr    %eax,%ebp
  8039f3:	83 f5 1f             	xor    $0x1f,%ebp
  8039f6:	0f 84 ac 00 00 00    	je     803aa8 <__umoddi3+0x108>
  8039fc:	bf 20 00 00 00       	mov    $0x20,%edi
  803a01:	29 ef                	sub    %ebp,%edi
  803a03:	89 fe                	mov    %edi,%esi
  803a05:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  803a09:	89 e9                	mov    %ebp,%ecx
  803a0b:	d3 e0                	shl    %cl,%eax
  803a0d:	89 d7                	mov    %edx,%edi
  803a0f:	89 f1                	mov    %esi,%ecx
  803a11:	d3 ef                	shr    %cl,%edi
  803a13:	09 c7                	or     %eax,%edi
  803a15:	89 e9                	mov    %ebp,%ecx
  803a17:	d3 e2                	shl    %cl,%edx
  803a19:	89 14 24             	mov    %edx,(%esp)
  803a1c:	89 d8                	mov    %ebx,%eax
  803a1e:	d3 e0                	shl    %cl,%eax
  803a20:	89 c2                	mov    %eax,%edx
  803a22:	8b 44 24 08          	mov    0x8(%esp),%eax
  803a26:	d3 e0                	shl    %cl,%eax
  803a28:	89 44 24 04          	mov    %eax,0x4(%esp)
  803a2c:	8b 44 24 08          	mov    0x8(%esp),%eax
  803a30:	89 f1                	mov    %esi,%ecx
  803a32:	d3 e8                	shr    %cl,%eax
  803a34:	09 d0                	or     %edx,%eax
  803a36:	d3 eb                	shr    %cl,%ebx
  803a38:	89 da                	mov    %ebx,%edx
  803a3a:	f7 f7                	div    %edi
  803a3c:	89 d3                	mov    %edx,%ebx
  803a3e:	f7 24 24             	mull   (%esp)
  803a41:	89 c6                	mov    %eax,%esi
  803a43:	89 d1                	mov    %edx,%ecx
  803a45:	39 d3                	cmp    %edx,%ebx
  803a47:	0f 82 87 00 00 00    	jb     803ad4 <__umoddi3+0x134>
  803a4d:	0f 84 91 00 00 00    	je     803ae4 <__umoddi3+0x144>
  803a53:	8b 54 24 04          	mov    0x4(%esp),%edx
  803a57:	29 f2                	sub    %esi,%edx
  803a59:	19 cb                	sbb    %ecx,%ebx
  803a5b:	89 d8                	mov    %ebx,%eax
  803a5d:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  803a61:	d3 e0                	shl    %cl,%eax
  803a63:	89 e9                	mov    %ebp,%ecx
  803a65:	d3 ea                	shr    %cl,%edx
  803a67:	09 d0                	or     %edx,%eax
  803a69:	89 e9                	mov    %ebp,%ecx
  803a6b:	d3 eb                	shr    %cl,%ebx
  803a6d:	89 da                	mov    %ebx,%edx
  803a6f:	83 c4 1c             	add    $0x1c,%esp
  803a72:	5b                   	pop    %ebx
  803a73:	5e                   	pop    %esi
  803a74:	5f                   	pop    %edi
  803a75:	5d                   	pop    %ebp
  803a76:	c3                   	ret    
  803a77:	90                   	nop
  803a78:	89 fd                	mov    %edi,%ebp
  803a7a:	85 ff                	test   %edi,%edi
  803a7c:	75 0b                	jne    803a89 <__umoddi3+0xe9>
  803a7e:	b8 01 00 00 00       	mov    $0x1,%eax
  803a83:	31 d2                	xor    %edx,%edx
  803a85:	f7 f7                	div    %edi
  803a87:	89 c5                	mov    %eax,%ebp
  803a89:	89 f0                	mov    %esi,%eax
  803a8b:	31 d2                	xor    %edx,%edx
  803a8d:	f7 f5                	div    %ebp
  803a8f:	89 c8                	mov    %ecx,%eax
  803a91:	f7 f5                	div    %ebp
  803a93:	89 d0                	mov    %edx,%eax
  803a95:	e9 44 ff ff ff       	jmp    8039de <__umoddi3+0x3e>
  803a9a:	66 90                	xchg   %ax,%ax
  803a9c:	89 c8                	mov    %ecx,%eax
  803a9e:	89 f2                	mov    %esi,%edx
  803aa0:	83 c4 1c             	add    $0x1c,%esp
  803aa3:	5b                   	pop    %ebx
  803aa4:	5e                   	pop    %esi
  803aa5:	5f                   	pop    %edi
  803aa6:	5d                   	pop    %ebp
  803aa7:	c3                   	ret    
  803aa8:	3b 04 24             	cmp    (%esp),%eax
  803aab:	72 06                	jb     803ab3 <__umoddi3+0x113>
  803aad:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  803ab1:	77 0f                	ja     803ac2 <__umoddi3+0x122>
  803ab3:	89 f2                	mov    %esi,%edx
  803ab5:	29 f9                	sub    %edi,%ecx
  803ab7:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  803abb:	89 14 24             	mov    %edx,(%esp)
  803abe:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  803ac2:	8b 44 24 04          	mov    0x4(%esp),%eax
  803ac6:	8b 14 24             	mov    (%esp),%edx
  803ac9:	83 c4 1c             	add    $0x1c,%esp
  803acc:	5b                   	pop    %ebx
  803acd:	5e                   	pop    %esi
  803ace:	5f                   	pop    %edi
  803acf:	5d                   	pop    %ebp
  803ad0:	c3                   	ret    
  803ad1:	8d 76 00             	lea    0x0(%esi),%esi
  803ad4:	2b 04 24             	sub    (%esp),%eax
  803ad7:	19 fa                	sbb    %edi,%edx
  803ad9:	89 d1                	mov    %edx,%ecx
  803adb:	89 c6                	mov    %eax,%esi
  803add:	e9 71 ff ff ff       	jmp    803a53 <__umoddi3+0xb3>
  803ae2:	66 90                	xchg   %ax,%ax
  803ae4:	39 44 24 04          	cmp    %eax,0x4(%esp)
  803ae8:	72 ea                	jb     803ad4 <__umoddi3+0x134>
  803aea:	89 d9                	mov    %ebx,%ecx
  803aec:	e9 62 ff ff ff       	jmp    803a53 <__umoddi3+0xb3>
