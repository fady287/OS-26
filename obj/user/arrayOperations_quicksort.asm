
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
  800163:	68 e0 39 80 00       	push   $0x8039e0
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
  800185:	68 e2 39 80 00       	push   $0x8039e2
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
  8001b3:	68 e7 39 80 00       	push   $0x8039e7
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
  800223:	e8 3d 23 00 00       	call   802565 <sys_getenvid>
  800228:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int32 parentenvID = sys_getparentenvid();
  80022b:	e8 67 23 00 00       	call   802597 <sys_getparentenvid>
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
  800252:	68 eb 39 80 00       	push   $0x8039eb
  800257:	50                   	push   %eax
  800258:	e8 5e 33 00 00       	call   8035bb <ipc_connect>
  80025d:	83 c4 10             	add    $0x10,%esp
  800260:	89 45 e8             	mov    %eax,-0x18(%ebp)
	assert(readyHandle >= 0);
  800263:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  800267:	79 16                	jns    80027f <_main+0x65>
  800269:	68 f1 39 80 00       	push   $0x8039f1
  80026e:	68 02 3a 80 00       	push   $0x803a02
  800273:	6a 17                	push   $0x17
  800275:	68 18 3a 80 00       	push   $0x803a18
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
  8002ae:	e8 24 31 00 00       	call   8033d7 <ipc_send>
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
  8002cc:	e8 6b 31 00 00       	call   80343c <ipc_receive>
  8002d1:	83 c4 10             	add    $0x10,%esp
  8002d4:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	assert(ret == 0);
  8002d7:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8002db:	74 16                	je     8002f3 <_main+0xd9>
  8002dd:	68 39 3a 80 00       	push   $0x803a39
  8002e2:	68 02 3a 80 00       	push   $0x803a02
  8002e7:	6a 28                	push   $0x28
  8002e9:	68 18 3a 80 00       	push   $0x803a18
  8002ee:	e8 14 06 00 00       	call   800907 <_panic>
#endif

	/*[3] GET SHARED VARs*/
	//Get the cons_mutex ownerID
	int* consMutexOwnerID = sget(parentenvID, "cons_mutex ownerID") ;
  8002f3:	83 ec 08             	sub    $0x8,%esp
  8002f6:	68 42 3a 80 00       	push   $0x803a42
  8002fb:	ff 75 ec             	pushl  -0x14(%ebp)
  8002fe:	e8 d2 1e 00 00       	call   8021d5 <sget>
  800303:	83 c4 10             	add    $0x10,%esp
  800306:	89 45 e0             	mov    %eax,-0x20(%ebp)
	assert(*consMutexOwnerID == myEnv->env_parent_id);
  800309:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80030c:	8b 10                	mov    (%eax),%edx
  80030e:	a1 20 50 80 00       	mov    0x805020,%eax
  800313:	8b 40 0c             	mov    0xc(%eax),%eax
  800316:	39 c2                	cmp    %eax,%edx
  800318:	74 16                	je     800330 <_main+0x116>
  80031a:	68 58 3a 80 00       	push   $0x803a58
  80031f:	68 02 3a 80 00       	push   $0x803a02
  800324:	6a 2e                	push   $0x2e
  800326:	68 18 3a 80 00       	push   $0x803a18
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
  80033d:	68 82 3a 80 00       	push   $0x803a82
  800342:	50                   	push   %eax
  800343:	e8 73 32 00 00       	call   8035bb <ipc_connect>
  800348:	83 c4 10             	add    $0x10,%esp
  80034b:	89 45 dc             	mov    %eax,-0x24(%ebp)
	assert(consMutexHandle >= 0);
  80034e:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800352:	79 16                	jns    80036a <_main+0x150>
  800354:	68 8d 3a 80 00       	push   $0x803a8d
  800359:	68 02 3a 80 00       	push   $0x803a02
  80035e:	6a 35                	push   $0x35
  800360:	68 18 3a 80 00       	push   $0x803a18
  800365:	e8 9d 05 00 00       	call   800907 <_panic>
#endif

	//Get the shared array & its size
	int *numOfElements = NULL;
  80036a:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
	int *sharedArray = NULL;
  800371:	c7 45 d4 00 00 00 00 	movl   $0x0,-0x2c(%ebp)
	sharedArray = sget(parentenvID,"arr") ;
  800378:	83 ec 08             	sub    $0x8,%esp
  80037b:	68 a2 3a 80 00       	push   $0x803aa2
  800380:	ff 75 ec             	pushl  -0x14(%ebp)
  800383:	e8 4d 1e 00 00       	call   8021d5 <sget>
  800388:	83 c4 10             	add    $0x10,%esp
  80038b:	89 45 d4             	mov    %eax,-0x2c(%ebp)
	numOfElements = sget(parentenvID,"arrSize") ;
  80038e:	83 ec 08             	sub    $0x8,%esp
  800391:	68 a6 3a 80 00       	push   $0x803aa6
  800396:	ff 75 ec             	pushl  -0x14(%ebp)
  800399:	e8 37 1e 00 00       	call   8021d5 <sget>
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
  8003b2:	68 ae 3a 80 00       	push   $0x803aae
  8003b7:	e8 6f 1d 00 00       	call   80212b <smalloc>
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
  80042a:	e8 0d 30 00 00       	call   80343c <ipc_receive>
  80042f:	83 c4 10             	add    $0x10,%esp
  800432:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	assert(ret == 0);
  800435:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800439:	74 16                	je     800451 <_main+0x237>
  80043b:	68 39 3a 80 00       	push   $0x803a39
  800440:	68 02 3a 80 00       	push   $0x803a02
  800445:	6a 51                	push   $0x51
  800447:	68 18 3a 80 00       	push   $0x803a18
  80044c:	e8 b6 04 00 00       	call   800907 <_panic>
#endif
	{
		cprintf("Quick sort is Finished!!!!\n") ;
  800451:	83 ec 0c             	sub    $0xc,%esp
  800454:	68 bd 3a 80 00       	push   $0x803abd
  800459:	e8 77 07 00 00       	call   800bd5 <cprintf>
  80045e:	83 c4 10             	add    $0x10,%esp
		cprintf("will notify the master now...\n");
  800461:	83 ec 0c             	sub    $0xc,%esp
  800464:	68 dc 3a 80 00       	push   $0x803adc
  800469:	e8 67 07 00 00       	call   800bd5 <cprintf>
  80046e:	83 c4 10             	add    $0x10,%esp
		cprintf("Quick sort says GOOD BYE :)\n") ;
  800471:	83 ec 0c             	sub    $0xc,%esp
  800474:	68 fb 3a 80 00       	push   $0x803afb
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
  800488:	e8 bf 31 00 00       	call   80364c <ipc_disconnect>
  80048d:	83 c4 10             	add    $0x10,%esp
	consMutexHandle = ipc_connect(myEnv->env_parent_id, "cons_mutex", MB_SENDER);
  800490:	a1 20 50 80 00       	mov    0x805020,%eax
  800495:	8b 40 0c             	mov    0xc(%eax),%eax
  800498:	83 ec 04             	sub    $0x4,%esp
  80049b:	6a 02                	push   $0x2
  80049d:	68 82 3a 80 00       	push   $0x803a82
  8004a2:	50                   	push   %eax
  8004a3:	e8 13 31 00 00       	call   8035bb <ipc_connect>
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
  8004ca:	e8 08 2f 00 00       	call   8033d7 <ipc_send>
  8004cf:	83 c4 10             	add    $0x10,%esp
  8004d2:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	assert(ret == 0);
  8004d5:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8004d9:	74 16                	je     8004f1 <_main+0x2d7>
  8004db:	68 39 3a 80 00       	push   $0x803a39
  8004e0:	68 02 3a 80 00       	push   $0x803a02
  8004e5:	6a 62                	push   $0x62
  8004e7:	68 18 3a 80 00       	push   $0x803a18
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
  800519:	e8 b9 2e 00 00       	call   8033d7 <ipc_send>
  80051e:	83 c4 10             	add    $0x10,%esp
  800521:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	assert(ret == 0);
  800524:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800528:	74 16                	je     800540 <_main+0x326>
  80052a:	68 39 3a 80 00       	push   $0x803a39
  80052f:	68 02 3a 80 00       	push   $0x803a02
  800534:	6a 6e                	push   $0x6e
  800536:	68 18 3a 80 00       	push   $0x803a18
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
  800696:	e8 e3 1e 00 00       	call   80257e <sys_getenvindex>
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
  800707:	bb 93 3c 80 00       	mov    $0x803c93,%ebx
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
  80073f:	e8 3a 20 00 00       	call   80277e <sys_utilities>
  800744:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800747:	e8 ba 1b 00 00       	call   802306 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80074c:	83 ec 0c             	sub    $0xc,%esp
  80074f:	68 30 3b 80 00       	push   $0x803b30
  800754:	e8 7c 04 00 00       	call   800bd5 <cprintf>
  800759:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80075c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80075f:	85 c0                	test   %eax,%eax
  800761:	74 58                	je     8007bb <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800763:	e8 34 20 00 00       	call   80279c <sys_get_optimal_num_faults>
  800768:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80076b:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800771:	bb f7 3c 80 00       	mov    $0x803cf7,%ebx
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
  80079e:	e8 db 1f 00 00       	call   80277e <sys_utilities>
  8007a3:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8007a6:	83 ec 08             	sub    $0x8,%esp
  8007a9:	ff 75 dc             	pushl  -0x24(%ebp)
  8007ac:	68 58 3b 80 00       	push   $0x803b58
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
  8007d6:	68 7c 3b 80 00       	push   $0x803b7c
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
  800807:	68 a8 3b 80 00       	push   $0x803ba8
  80080c:	e8 c4 03 00 00       	call   800bd5 <cprintf>
  800811:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800814:	a1 20 50 80 00       	mov    0x805020,%eax
  800819:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  80081f:	83 ec 08             	sub    $0x8,%esp
  800822:	50                   	push   %eax
  800823:	68 05 3c 80 00       	push   $0x803c05
  800828:	e8 a8 03 00 00       	call   800bd5 <cprintf>
  80082d:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800830:	83 ec 0c             	sub    $0xc,%esp
  800833:	68 1e 3c 80 00       	push   $0x803c1e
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
  800862:	68 3a 3c 80 00       	push   $0x803c3a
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
  80087b:	68 49 3c 80 00       	push   $0x803c49
  800880:	e8 50 03 00 00       	call   800bd5 <cprintf>
  800885:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800888:	a1 20 50 80 00       	mov    0x805020,%eax
  80088d:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  800893:	83 ec 08             	sub    $0x8,%esp
  800896:	50                   	push   %eax
  800897:	68 50 3c 80 00       	push   $0x803c50
  80089c:	e8 34 03 00 00       	call   800bd5 <cprintf>
  8008a1:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  8008a4:	a1 20 50 80 00       	mov    0x805020,%eax
  8008a9:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  8008af:	83 ec 08             	sub    $0x8,%esp
  8008b2:	50                   	push   %eax
  8008b3:	68 70 3c 80 00       	push   $0x803c70
  8008b8:	e8 18 03 00 00       	call   800bd5 <cprintf>
  8008bd:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8008c0:	83 ec 0c             	sub    $0xc,%esp
  8008c3:	68 30 3b 80 00       	push   $0x803b30
  8008c8:	e8 08 03 00 00       	call   800bd5 <cprintf>
  8008cd:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8008d0:	e8 4b 1a 00 00       	call   802320 <sys_unlock_cons>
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
  8008ee:	e8 57 1c 00 00       	call   80254a <sys_destroy_env>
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
  8008ff:	e8 ac 1c 00 00       	call   8025b0 <sys_exit_env>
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
  800928:	68 5c 3d 80 00       	push   $0x803d5c
  80092d:	e8 a3 02 00 00       	call   800bd5 <cprintf>
  800932:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800935:	a1 04 50 80 00       	mov    0x805004,%eax
  80093a:	83 ec 0c             	sub    $0xc,%esp
  80093d:	ff 75 0c             	pushl  0xc(%ebp)
  800940:	ff 75 08             	pushl  0x8(%ebp)
  800943:	50                   	push   %eax
  800944:	68 64 3d 80 00       	push   $0x803d64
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
  80096a:	68 8c 3d 80 00       	push   $0x803d8c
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
  800999:	68 90 3d 80 00       	push   $0x803d90
  80099e:	6a 26                	push   $0x26
  8009a0:	68 dc 3d 80 00       	push   $0x803ddc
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
  800a6e:	68 e8 3d 80 00       	push   $0x803de8
  800a73:	6a 3a                	push   $0x3a
  800a75:	68 dc 3d 80 00       	push   $0x803ddc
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
  800ae1:	68 3c 3e 80 00       	push   $0x803e3c
  800ae6:	6a 44                	push   $0x44
  800ae8:	68 dc 3d 80 00       	push   $0x803ddc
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
  800b40:	e8 7d 17 00 00       	call   8022c2 <sys_cputs>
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
  800bbe:	e8 ff 16 00 00       	call   8022c2 <sys_cputs>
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
  800c4d:	e8 b4 16 00 00       	call   802306 <sys_lock_cons>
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
  800c6d:	e8 ae 16 00 00       	call   802320 <sys_unlock_cons>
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
  800cb7:	e8 b0 2a 00 00       	call   80376c <__udivdi3>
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
  800d07:	e8 70 2b 00 00       	call   80387c <__umoddi3>
  800d0c:	83 c4 10             	add    $0x10,%esp
  800d0f:	05 b4 40 80 00       	add    $0x8040b4,%eax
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
  800e62:	8b 04 85 d8 40 80 00 	mov    0x8040d8(,%eax,4),%eax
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
  800f43:	8b 34 9d 20 3f 80 00 	mov    0x803f20(,%ebx,4),%esi
  800f4a:	85 f6                	test   %esi,%esi
  800f4c:	75 19                	jne    800f67 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800f4e:	53                   	push   %ebx
  800f4f:	68 c5 40 80 00       	push   $0x8040c5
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
  800f68:	68 ce 40 80 00       	push   $0x8040ce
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
  800f95:	be d1 40 80 00       	mov    $0x8040d1,%esi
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
  801ac9:	e8 3c 0d 00 00       	call   80280a <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801ace:	e8 e6 0b 00 00       	call   8026b9 <sys_get_uheap_strategy>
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
  801b2e:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801b35:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801b3a:	74 1d                	je     801b59 <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  801b3c:	8b 45 08             	mov    0x8(%ebp),%eax
  801b3f:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801b46:	8b 55 08             	mov    0x8(%ebp),%edx
  801b49:	8b 14 95 80 51 90 00 	mov    0x905180(,%edx,4),%edx
  801b50:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)
  801b57:	eb 0f                	jmp    801b68 <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  801b59:	8b 45 08             	mov    0x8(%ebp),%eax
  801b5c:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801b63:	a3 0c 50 80 00       	mov    %eax,0x80500c

    if (uprev[curgap] != UMAXXING)
  801b68:	8b 45 08             	mov    0x8(%ebp),%eax
  801b6b:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801b72:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801b77:	74 1d                	je     801b96 <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  801b79:	8b 45 08             	mov    0x8(%ebp),%eax
  801b7c:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801b83:	8b 55 08             	mov    0x8(%ebp),%edx
  801b86:	8b 14 95 60 51 88 00 	mov    0x885160(,%edx,4),%edx
  801b8d:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
  801b94:	eb 0f                	jmp    801ba5 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  801b96:	8b 45 08             	mov    0x8(%ebp),%eax
  801b99:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801ba0:	a3 08 50 80 00       	mov    %eax,0x805008

    unext[curgap] = UMAXXING;
  801ba5:	8b 45 08             	mov    0x8(%ebp),%eax
  801ba8:	c7 04 85 60 51 88 00 	movl   $0xa0000000,0x885160(,%eax,4)
  801baf:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  801bb3:	8b 45 08             	mov    0x8(%ebp),%eax
  801bb6:	c7 04 85 80 51 90 00 	movl   $0xa0000000,0x905180(,%eax,4)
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
  801bcd:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)

    if (idxafter == UMAXXING)
  801bd4:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  801bdb:	75 1a                	jne    801bf7 <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  801bdd:	8b 15 08 50 80 00    	mov    0x805008,%edx
  801be3:	8b 45 0c             	mov    0xc(%ebp),%eax
  801be6:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
        UFirstGap = curgap;
  801bed:	8b 45 0c             	mov    0xc(%ebp),%eax
  801bf0:	a3 08 50 80 00       	mov    %eax,0x805008
  801bf5:	eb 21                	jmp    801c18 <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  801bf7:	8b 45 08             	mov    0x8(%ebp),%eax
  801bfa:	8b 14 85 60 51 88 00 	mov    0x885160(,%eax,4),%edx
  801c01:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c04:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
        unext[idxafter] = curgap;
  801c0b:	8b 45 08             	mov    0x8(%ebp),%eax
  801c0e:	8b 55 0c             	mov    0xc(%ebp),%edx
  801c11:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  801c18:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c1b:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801c22:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801c27:	74 16                	je     801c3f <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  801c29:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c2c:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801c33:	8b 55 0c             	mov    0xc(%ebp),%edx
  801c36:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)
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
  801c58:	e8 6a 00 00 00       	call   801cc7 <malloc>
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
  801c84:	c7 04 85 a0 51 98 00 	movl   $0x1,0x9851a0(,%eax,4)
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
	uint32 index = ugetindex(va);
  801c9a:	ff 75 08             	pushl  0x8(%ebp)
  801c9d:	e8 57 fe ff ff       	call   801af9 <ugetindex>
  801ca2:	83 c4 04             	add    $0x4,%esp
  801ca5:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  801ca8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801cab:	c7 04 85 a0 51 98 00 	movl   $0x0,0x9851a0(,%eax,4)
  801cb2:	00 00 00 00 
	free(va);
  801cb6:	83 ec 0c             	sub    $0xc,%esp
  801cb9:	ff 75 08             	pushl  0x8(%ebp)
  801cbc:	e8 50 02 00 00       	call   801f11 <free>
  801cc1:	83 c4 10             	add    $0x10,%esp
}
  801cc4:	90                   	nop
  801cc5:	c9                   	leave  
  801cc6:	c3                   	ret    

00801cc7 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  801cc7:	55                   	push   %ebp
  801cc8:	89 e5                	mov    %esp,%ebp
  801cca:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801ccd:	e8 e8 fd ff ff       	call   801aba <uheap_init>
	if (size == 0) return NULL ;
  801cd2:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801cd6:	75 0a                	jne    801ce2 <malloc+0x1b>
  801cd8:	b8 00 00 00 00       	mov    $0x0,%eax
  801cdd:	e9 2d 02 00 00       	jmp    801f0f <malloc+0x248>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  801ce2:	8b 45 08             	mov    0x8(%ebp),%eax
  801ce5:	83 c0 0a             	add    $0xa,%eax
  801ce8:	3d 00 08 00 00       	cmp    $0x800,%eax
  801ced:	77 13                	ja     801d02 <malloc+0x3b>
  801cef:	83 ec 0c             	sub    $0xc,%esp
  801cf2:	ff 75 08             	pushl  0x8(%ebp)
  801cf5:	e8 ca 0b 00 00       	call   8028c4 <alloc_block>
  801cfa:	83 c4 10             	add    $0x10,%esp
  801cfd:	e9 0d 02 00 00       	jmp    801f0f <malloc+0x248>
	size = ROUNDUP(size, PAGE_SIZE);
  801d02:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  801d09:	8b 55 08             	mov    0x8(%ebp),%edx
  801d0c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801d0f:	01 d0                	add    %edx,%eax
  801d11:	48                   	dec    %eax
  801d12:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801d15:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d18:	ba 00 00 00 00       	mov    $0x0,%edx
  801d1d:	f7 75 ec             	divl   -0x14(%ebp)
  801d20:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d23:	29 d0                	sub    %edx,%eax
  801d25:	89 45 08             	mov    %eax,0x8(%ebp)
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  801d28:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  801d2f:	76 0a                	jbe    801d3b <malloc+0x74>
  801d31:	b8 00 00 00 00       	mov    $0x0,%eax
  801d36:	e9 d4 01 00 00       	jmp    801f0f <malloc+0x248>
	uint32 cur, mx = UMAXXING;
  801d3b:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801d42:	a1 08 50 80 00       	mov    0x805008,%eax
  801d47:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801d4a:	eb 4b                	jmp    801d97 <malloc+0xd0>
	{
		if(usz[cur] == size){
  801d4c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801d4f:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  801d56:	3b 45 08             	cmp    0x8(%ebp),%eax
  801d59:	75 08                	jne    801d63 <malloc+0x9c>
			mx = cur;
  801d5b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801d5e:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  801d61:	eb 3d                	jmp    801da0 <malloc+0xd9>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  801d63:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801d6a:	74 18                	je     801d84 <malloc+0xbd>
  801d6c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d6f:	8b 14 85 40 51 80 00 	mov    0x805140(,%eax,4),%edx
  801d76:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801d79:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  801d80:	39 c2                	cmp    %eax,%edx
  801d82:	73 06                	jae    801d8a <malloc+0xc3>
  801d84:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801d87:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	size = ROUNDUP(size, PAGE_SIZE);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801d8a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801d8d:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801d94:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801d97:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801d9e:	75 ac                	jne    801d4c <malloc+0x85>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  801da0:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801da7:	0f 84 a3 00 00 00    	je     801e50 <malloc+0x189>
  801dad:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801db0:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  801db7:	3b 45 08             	cmp    0x8(%ebp),%eax
  801dba:	0f 86 90 00 00 00    	jbe    801e50 <malloc+0x189>
		uint32 ret = ugetaddr(mx);
  801dc0:	83 ec 0c             	sub    $0xc,%esp
  801dc3:	ff 75 f0             	pushl  -0x10(%ebp)
  801dc6:	e8 4d fd ff ff       	call   801b18 <ugetaddr>
  801dcb:	83 c4 10             	add    $0x10,%esp
  801dce:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  801dd1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801dd4:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  801ddb:	2b 45 08             	sub    0x8(%ebp),%eax
  801dde:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  801de1:	8b 45 08             	mov    0x8(%ebp),%eax
  801de4:	c1 e8 0c             	shr    $0xc,%eax
  801de7:	89 c2                	mov    %eax,%edx
  801de9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801dec:	01 d0                	add    %edx,%eax
  801dee:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  801df1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801df4:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801dfb:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  801dfe:	83 ec 0c             	sub    $0xc,%esp
  801e01:	ff 75 f0             	pushl  -0x10(%ebp)
  801e04:	e8 1f fd ff ff       	call   801b28 <uremgap>
  801e09:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801e0c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e0f:	8b 55 08             	mov    0x8(%ebp),%edx
  801e12:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
		usz[newadd] = newsz;
  801e19:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801e1c:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801e1f:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
		uaddgap(prv, newadd);
  801e26:	83 ec 08             	sub    $0x8,%esp
  801e29:	ff 75 dc             	pushl  -0x24(%ebp)
  801e2c:	ff 75 d8             	pushl  -0x28(%ebp)
  801e2f:	e8 90 fd ff ff       	call   801bc4 <uaddgap>
  801e34:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  801e37:	83 ec 08             	sub    $0x8,%esp
  801e3a:	ff 75 08             	pushl  0x8(%ebp)
  801e3d:	ff 75 e4             	pushl  -0x1c(%ebp)
  801e40:	e8 a9 09 00 00       	call   8027ee <sys_allocate_user_mem>
  801e45:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801e48:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801e4b:	e9 bf 00 00 00       	jmp    801f0f <malloc+0x248>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  801e50:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801e57:	74 51                	je     801eaa <malloc+0x1e3>
  801e59:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e5c:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  801e63:	3b 45 08             	cmp    0x8(%ebp),%eax
  801e66:	75 42                	jne    801eaa <malloc+0x1e3>
		uint32 ret = ugetaddr(mx);
  801e68:	83 ec 0c             	sub    $0xc,%esp
  801e6b:	ff 75 f0             	pushl  -0x10(%ebp)
  801e6e:	e8 a5 fc ff ff       	call   801b18 <ugetaddr>
  801e73:	83 c4 10             	add    $0x10,%esp
  801e76:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  801e79:	83 ec 0c             	sub    $0xc,%esp
  801e7c:	ff 75 f0             	pushl  -0x10(%ebp)
  801e7f:	e8 a4 fc ff ff       	call   801b28 <uremgap>
  801e84:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801e87:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e8a:	8b 55 08             	mov    0x8(%ebp),%edx
  801e8d:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
		sys_allocate_user_mem(ret, size);
  801e94:	83 ec 08             	sub    $0x8,%esp
  801e97:	ff 75 08             	pushl  0x8(%ebp)
  801e9a:	ff 75 d4             	pushl  -0x2c(%ebp)
  801e9d:	e8 4c 09 00 00       	call   8027ee <sys_allocate_user_mem>
  801ea2:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801ea5:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801ea8:	eb 65                	jmp    801f0f <malloc+0x248>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  801eaa:	a1 4c 50 80 00       	mov    0x80504c,%eax
  801eaf:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801eb4:	29 c2                	sub    %eax,%edx
  801eb6:	89 d0                	mov    %edx,%eax
  801eb8:	3b 45 08             	cmp    0x8(%ebp),%eax
  801ebb:	73 07                	jae    801ec4 <malloc+0x1fd>
  801ebd:	b8 00 00 00 00       	mov    $0x0,%eax
  801ec2:	eb 4b                	jmp    801f0f <malloc+0x248>
		uint32 ret = uheapPageAllocBreak;
  801ec4:	a1 4c 50 80 00       	mov    0x80504c,%eax
  801ec9:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  801ecc:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801ecf:	83 ec 0c             	sub    $0xc,%esp
  801ed2:	50                   	push   %eax
  801ed3:	e8 21 fc ff ff       	call   801af9 <ugetindex>
  801ed8:	83 c4 10             	add    $0x10,%esp
  801edb:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  801ede:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801ee1:	8b 55 08             	mov    0x8(%ebp),%edx
  801ee4:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
		uheapPageAllocBreak += size;
  801eeb:	8b 15 4c 50 80 00    	mov    0x80504c,%edx
  801ef1:	8b 45 08             	mov    0x8(%ebp),%eax
  801ef4:	01 d0                	add    %edx,%eax
  801ef6:	a3 4c 50 80 00       	mov    %eax,0x80504c
		sys_allocate_user_mem(ret, size);
  801efb:	83 ec 08             	sub    $0x8,%esp
  801efe:	ff 75 08             	pushl  0x8(%ebp)
  801f01:	ff 75 d0             	pushl  -0x30(%ebp)
  801f04:	e8 e5 08 00 00       	call   8027ee <sys_allocate_user_mem>
  801f09:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801f0c:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  801f0f:	c9                   	leave  
  801f10:	c3                   	ret    

00801f11 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  801f11:	55                   	push   %ebp
  801f12:	89 e5                	mov    %esp,%ebp
  801f14:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  801f17:	8b 45 08             	mov    0x8(%ebp),%eax
  801f1a:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801f1d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801f20:	85 c0                	test   %eax,%eax
  801f22:	0f 89 fd 01 00 00    	jns    802125 <free+0x214>
  801f28:	a1 4c 50 80 00       	mov    0x80504c,%eax
  801f2d:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  801f30:	0f 83 ef 01 00 00    	jae    802125 <free+0x214>
  801f36:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801f3a:	0f 84 e5 01 00 00    	je     802125 <free+0x214>
	uint32 index = ugetindex((void*)va);
  801f40:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801f43:	50                   	push   %eax
  801f44:	e8 b0 fb ff ff       	call   801af9 <ugetindex>
  801f49:	83 c4 04             	add    $0x4,%esp
  801f4c:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  801f4f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801f52:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  801f59:	85 c0                	test   %eax,%eax
  801f5b:	74 13                	je     801f70 <free+0x5f>
		free_block(virtual_address);
  801f5d:	83 ec 0c             	sub    $0xc,%esp
  801f60:	ff 75 08             	pushl  0x8(%ebp)
  801f63:	e8 12 0e 00 00       	call   802d7a <free_block>
  801f68:	83 c4 10             	add    $0x10,%esp
		return;
  801f6b:	e9 b9 01 00 00       	jmp    802129 <free+0x218>
	}
	uint32 size = usz[index];
  801f70:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801f73:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  801f7a:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  801f7d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801f80:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  801f83:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801f8a:	a1 08 50 80 00       	mov    0x805008,%eax
  801f8f:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801f92:	eb 1b                	jmp    801faf <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  801f94:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f97:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801f9a:	73 1e                	jae    801fba <free+0xa9>
  801f9c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f9f:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801fa2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801fa5:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801fac:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801faf:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801fb6:	75 dc                	jne    801f94 <free+0x83>
  801fb8:	eb 01                	jmp    801fbb <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  801fba:	90                   	nop
	}
	uaddgap(insertidx, cur);
  801fbb:	83 ec 08             	sub    $0x8,%esp
  801fbe:	ff 75 e0             	pushl  -0x20(%ebp)
  801fc1:	ff 75 f0             	pushl  -0x10(%ebp)
  801fc4:	e8 fb fb ff ff       	call   801bc4 <uaddgap>
  801fc9:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  801fcc:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801fcf:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801fd6:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  801fd9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801fdc:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801fe3:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  801fe6:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  801fed:	74 55                	je     802044 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  801fef:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ff2:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  801ff9:	c1 e8 0c             	shr    $0xc,%eax
  801ffc:	89 c2                	mov    %eax,%edx
  801ffe:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802001:	01 d0                	add    %edx,%eax
  802003:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  802006:	75 3c                	jne    802044 <free+0x133>
			usz[cur] += usz[nxt];
  802008:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80200b:	8b 14 85 40 51 80 00 	mov    0x805140(,%eax,4),%edx
  802012:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802015:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  80201c:	01 c2                	add    %eax,%edx
  80201e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802021:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
			usz[nxt] = 0;
  802028:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80202b:	c7 04 85 40 51 80 00 	movl   $0x0,0x805140(,%eax,4)
  802032:	00 00 00 00 
			uremgap(nxt);
  802036:	83 ec 0c             	sub    $0xc,%esp
  802039:	ff 75 dc             	pushl  -0x24(%ebp)
  80203c:	e8 e7 fa ff ff       	call   801b28 <uremgap>
  802041:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  802044:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  80204b:	74 5b                	je     8020a8 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  80204d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802050:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  802057:	c1 e8 0c             	shr    $0xc,%eax
  80205a:	89 c2                	mov    %eax,%edx
  80205c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80205f:	01 d0                	add    %edx,%eax
  802061:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802064:	75 42                	jne    8020a8 <free+0x197>
			usz[prv] += usz[cur];
  802066:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802069:	8b 14 85 40 51 80 00 	mov    0x805140(,%eax,4),%edx
  802070:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802073:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  80207a:	01 c2                	add    %eax,%edx
  80207c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80207f:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
			usz[cur] = 0;
  802086:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802089:	c7 04 85 40 51 80 00 	movl   $0x0,0x805140(,%eax,4)
  802090:	00 00 00 00 
			uremgap(cur);
  802094:	83 ec 0c             	sub    $0xc,%esp
  802097:	ff 75 e0             	pushl  -0x20(%ebp)
  80209a:	e8 89 fa ff ff       	call   801b28 <uremgap>
  80209f:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  8020a2:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8020a5:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  8020a8:	83 ec 08             	sub    $0x8,%esp
  8020ab:	ff 75 e4             	pushl  -0x1c(%ebp)
  8020ae:	ff 75 ec             	pushl  -0x14(%ebp)
  8020b1:	e8 1c 07 00 00       	call   8027d2 <sys_free_user_mem>
  8020b6:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  8020b9:	eb 5c                	jmp    802117 <free+0x206>
		uint32 tmp = ULastGap;
  8020bb:	a1 0c 50 80 00       	mov    0x80500c,%eax
  8020c0:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  8020c3:	83 ec 0c             	sub    $0xc,%esp
  8020c6:	ff 75 d4             	pushl  -0x2c(%ebp)
  8020c9:	e8 4a fa ff ff       	call   801b18 <ugetaddr>
  8020ce:	83 c4 10             	add    $0x10,%esp
  8020d1:	89 c2                	mov    %eax,%edx
  8020d3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8020d6:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  8020dd:	01 c2                	add    %eax,%edx
  8020df:	a1 4c 50 80 00       	mov    0x80504c,%eax
  8020e4:	39 c2                	cmp    %eax,%edx
  8020e6:	75 40                	jne    802128 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  8020e8:	83 ec 0c             	sub    $0xc,%esp
  8020eb:	ff 75 d4             	pushl  -0x2c(%ebp)
  8020ee:	e8 25 fa ff ff       	call   801b18 <ugetaddr>
  8020f3:	83 c4 10             	add    $0x10,%esp
  8020f6:	a3 4c 50 80 00       	mov    %eax,0x80504c
		uremgap(tmp);
  8020fb:	83 ec 0c             	sub    $0xc,%esp
  8020fe:	ff 75 d4             	pushl  -0x2c(%ebp)
  802101:	e8 22 fa ff ff       	call   801b28 <uremgap>
  802106:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  802109:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80210c:	c7 04 85 40 51 80 00 	movl   $0x0,0x805140(,%eax,4)
  802113:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  802117:	a1 0c 50 80 00       	mov    0x80500c,%eax
  80211c:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  802121:	75 98                	jne    8020bb <free+0x1aa>
  802123:	eb 04                	jmp    802129 <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  802125:	90                   	nop
  802126:	eb 01                	jmp    802129 <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  802128:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  802129:	c9                   	leave  
  80212a:	c3                   	ret    

0080212b <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  80212b:	55                   	push   %ebp
  80212c:	89 e5                	mov    %esp,%ebp
  80212e:	83 ec 38             	sub    $0x38,%esp
  802131:	8b 45 10             	mov    0x10(%ebp),%eax
  802134:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802137:	e8 7e f9 ff ff       	call   801aba <uheap_init>
	if (size == 0) return NULL ;
  80213c:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802140:	75 0a                	jne    80214c <smalloc+0x21>
  802142:	b8 00 00 00 00       	mov    $0x0,%eax
  802147:	e9 87 00 00 00       	jmp    8021d3 <smalloc+0xa8>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  80214c:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  802153:	8b 55 0c             	mov    0xc(%ebp),%edx
  802156:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802159:	01 d0                	add    %edx,%eax
  80215b:	48                   	dec    %eax
  80215c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80215f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802162:	ba 00 00 00 00       	mov    $0x0,%edx
  802167:	f7 75 f4             	divl   -0xc(%ebp)
  80216a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80216d:	29 d0                	sub    %edx,%eax
  80216f:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  802172:	83 ec 0c             	sub    $0xc,%esp
  802175:	ff 75 ec             	pushl  -0x14(%ebp)
  802178:	e8 4a fb ff ff       	call   801cc7 <malloc>
  80217d:	83 c4 10             	add    $0x10,%esp
  802180:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  802183:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802187:	75 07                	jne    802190 <smalloc+0x65>
  802189:	b8 00 00 00 00       	mov    $0x0,%eax
  80218e:	eb 43                	jmp    8021d3 <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  802190:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  802194:	ff 75 e8             	pushl  -0x18(%ebp)
  802197:	50                   	push   %eax
  802198:	ff 75 0c             	pushl  0xc(%ebp)
  80219b:	ff 75 08             	pushl  0x8(%ebp)
  80219e:	e8 eb 02 00 00       	call   80248e <sys_create_shared_object>
  8021a3:	83 c4 10             	add    $0x10,%esp
  8021a6:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  8021a9:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  8021ad:	74 0c                	je     8021bb <smalloc+0x90>
  8021af:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  8021b3:	74 06                	je     8021bb <smalloc+0x90>
  8021b5:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  8021b9:	75 15                	jne    8021d0 <smalloc+0xa5>
		free(va);
  8021bb:	83 ec 0c             	sub    $0xc,%esp
  8021be:	ff 75 e8             	pushl  -0x18(%ebp)
  8021c1:	e8 4b fd ff ff       	call   801f11 <free>
  8021c6:	83 c4 10             	add    $0x10,%esp
		return NULL;
  8021c9:	b8 00 00 00 00       	mov    $0x0,%eax
  8021ce:	eb 03                	jmp    8021d3 <smalloc+0xa8>
	}
	return va;
  8021d0:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  8021d3:	c9                   	leave  
  8021d4:	c3                   	ret    

008021d5 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  8021d5:	55                   	push   %ebp
  8021d6:	89 e5                	mov    %esp,%ebp
  8021d8:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8021db:	e8 da f8 ff ff       	call   801aba <uheap_init>
	//==============================================================
	int size = 0;
  8021e0:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  8021e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8021ea:	83 ec 04             	sub    $0x4,%esp
  8021ed:	8d 55 e0             	lea    -0x20(%ebp),%edx
  8021f0:	52                   	push   %edx
  8021f1:	ff 75 0c             	pushl  0xc(%ebp)
  8021f4:	50                   	push   %eax
  8021f5:	e8 be 02 00 00       	call   8024b8 <sys_get_share_info>
  8021fa:	83 c4 10             	add    $0x10,%esp
  8021fd:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  802200:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  802204:	75 07                	jne    80220d <sget+0x38>
  802206:	b8 00 00 00 00       	mov    $0x0,%eax
  80220b:	eb 6b                	jmp    802278 <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  80220d:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  802214:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802217:	89 c2                	mov    %eax,%edx
  802219:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80221c:	01 d0                	add    %edx,%eax
  80221e:	48                   	dec    %eax
  80221f:	89 45 ec             	mov    %eax,-0x14(%ebp)
  802222:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802225:	ba 00 00 00 00       	mov    $0x0,%edx
  80222a:	f7 75 f0             	divl   -0x10(%ebp)
  80222d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802230:	29 d0                	sub    %edx,%eax
  802232:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  802235:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802238:	83 ec 0c             	sub    $0xc,%esp
  80223b:	50                   	push   %eax
  80223c:	e8 86 fa ff ff       	call   801cc7 <malloc>
  802241:	83 c4 10             	add    $0x10,%esp
  802244:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  802247:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80224b:	75 07                	jne    802254 <sget+0x7f>
  80224d:	b8 00 00 00 00       	mov    $0x0,%eax
  802252:	eb 24                	jmp    802278 <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  802254:	83 ec 08             	sub    $0x8,%esp
  802257:	ff 75 e8             	pushl  -0x18(%ebp)
  80225a:	ff 75 f4             	pushl  -0xc(%ebp)
  80225d:	e8 74 02 00 00       	call   8024d6 <sys_get_shared_object>
  802262:	83 c4 10             	add    $0x10,%esp
  802265:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  802268:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80226c:	75 05                	jne    802273 <sget+0x9e>
  80226e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802271:	eb 05                	jmp    802278 <sget+0xa3>
	else return NULL;
  802273:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802278:	c9                   	leave  
  802279:	c3                   	ret    

0080227a <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  80227a:	55                   	push   %ebp
  80227b:	89 e5                	mov    %esp,%ebp
  80227d:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  802280:	83 ec 04             	sub    $0x4,%esp
  802283:	68 48 42 80 00       	push   $0x804248
  802288:	68 0f 01 00 00       	push   $0x10f
  80228d:	68 6c 42 80 00       	push   $0x80426c
  802292:	e8 70 e6 ff ff       	call   800907 <_panic>

00802297 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  802297:	55                   	push   %ebp
  802298:	89 e5                	mov    %esp,%ebp
  80229a:	57                   	push   %edi
  80229b:	56                   	push   %esi
  80229c:	53                   	push   %ebx
  80229d:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8022a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8022a3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8022a6:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8022a9:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8022ac:	8b 7d 18             	mov    0x18(%ebp),%edi
  8022af:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8022b2:	cd 30                	int    $0x30
  8022b4:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8022b7:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8022ba:	83 c4 10             	add    $0x10,%esp
  8022bd:	5b                   	pop    %ebx
  8022be:	5e                   	pop    %esi
  8022bf:	5f                   	pop    %edi
  8022c0:	5d                   	pop    %ebp
  8022c1:	c3                   	ret    

008022c2 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  8022c2:	55                   	push   %ebp
  8022c3:	89 e5                	mov    %esp,%ebp
  8022c5:	83 ec 04             	sub    $0x4,%esp
  8022c8:	8b 45 10             	mov    0x10(%ebp),%eax
  8022cb:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  8022ce:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8022d1:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8022d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8022d8:	6a 00                	push   $0x0
  8022da:	51                   	push   %ecx
  8022db:	52                   	push   %edx
  8022dc:	ff 75 0c             	pushl  0xc(%ebp)
  8022df:	50                   	push   %eax
  8022e0:	6a 00                	push   $0x0
  8022e2:	e8 b0 ff ff ff       	call   802297 <syscall>
  8022e7:	83 c4 18             	add    $0x18,%esp
}
  8022ea:	90                   	nop
  8022eb:	c9                   	leave  
  8022ec:	c3                   	ret    

008022ed <sys_cgetc>:

int
sys_cgetc(void)
{
  8022ed:	55                   	push   %ebp
  8022ee:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8022f0:	6a 00                	push   $0x0
  8022f2:	6a 00                	push   $0x0
  8022f4:	6a 00                	push   $0x0
  8022f6:	6a 00                	push   $0x0
  8022f8:	6a 00                	push   $0x0
  8022fa:	6a 02                	push   $0x2
  8022fc:	e8 96 ff ff ff       	call   802297 <syscall>
  802301:	83 c4 18             	add    $0x18,%esp
}
  802304:	c9                   	leave  
  802305:	c3                   	ret    

00802306 <sys_lock_cons>:

void sys_lock_cons(void)
{
  802306:	55                   	push   %ebp
  802307:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  802309:	6a 00                	push   $0x0
  80230b:	6a 00                	push   $0x0
  80230d:	6a 00                	push   $0x0
  80230f:	6a 00                	push   $0x0
  802311:	6a 00                	push   $0x0
  802313:	6a 03                	push   $0x3
  802315:	e8 7d ff ff ff       	call   802297 <syscall>
  80231a:	83 c4 18             	add    $0x18,%esp
}
  80231d:	90                   	nop
  80231e:	c9                   	leave  
  80231f:	c3                   	ret    

00802320 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  802320:	55                   	push   %ebp
  802321:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  802323:	6a 00                	push   $0x0
  802325:	6a 00                	push   $0x0
  802327:	6a 00                	push   $0x0
  802329:	6a 00                	push   $0x0
  80232b:	6a 00                	push   $0x0
  80232d:	6a 04                	push   $0x4
  80232f:	e8 63 ff ff ff       	call   802297 <syscall>
  802334:	83 c4 18             	add    $0x18,%esp
}
  802337:	90                   	nop
  802338:	c9                   	leave  
  802339:	c3                   	ret    

0080233a <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  80233a:	55                   	push   %ebp
  80233b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  80233d:	8b 55 0c             	mov    0xc(%ebp),%edx
  802340:	8b 45 08             	mov    0x8(%ebp),%eax
  802343:	6a 00                	push   $0x0
  802345:	6a 00                	push   $0x0
  802347:	6a 00                	push   $0x0
  802349:	52                   	push   %edx
  80234a:	50                   	push   %eax
  80234b:	6a 08                	push   $0x8
  80234d:	e8 45 ff ff ff       	call   802297 <syscall>
  802352:	83 c4 18             	add    $0x18,%esp
}
  802355:	c9                   	leave  
  802356:	c3                   	ret    

00802357 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  802357:	55                   	push   %ebp
  802358:	89 e5                	mov    %esp,%ebp
  80235a:	56                   	push   %esi
  80235b:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  80235c:	8b 75 18             	mov    0x18(%ebp),%esi
  80235f:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802362:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802365:	8b 55 0c             	mov    0xc(%ebp),%edx
  802368:	8b 45 08             	mov    0x8(%ebp),%eax
  80236b:	56                   	push   %esi
  80236c:	53                   	push   %ebx
  80236d:	51                   	push   %ecx
  80236e:	52                   	push   %edx
  80236f:	50                   	push   %eax
  802370:	6a 09                	push   $0x9
  802372:	e8 20 ff ff ff       	call   802297 <syscall>
  802377:	83 c4 18             	add    $0x18,%esp
}
  80237a:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80237d:	5b                   	pop    %ebx
  80237e:	5e                   	pop    %esi
  80237f:	5d                   	pop    %ebp
  802380:	c3                   	ret    

00802381 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  802381:	55                   	push   %ebp
  802382:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  802384:	6a 00                	push   $0x0
  802386:	6a 00                	push   $0x0
  802388:	6a 00                	push   $0x0
  80238a:	6a 00                	push   $0x0
  80238c:	ff 75 08             	pushl  0x8(%ebp)
  80238f:	6a 0a                	push   $0xa
  802391:	e8 01 ff ff ff       	call   802297 <syscall>
  802396:	83 c4 18             	add    $0x18,%esp
}
  802399:	c9                   	leave  
  80239a:	c3                   	ret    

0080239b <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  80239b:	55                   	push   %ebp
  80239c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  80239e:	6a 00                	push   $0x0
  8023a0:	6a 00                	push   $0x0
  8023a2:	6a 00                	push   $0x0
  8023a4:	ff 75 0c             	pushl  0xc(%ebp)
  8023a7:	ff 75 08             	pushl  0x8(%ebp)
  8023aa:	6a 0b                	push   $0xb
  8023ac:	e8 e6 fe ff ff       	call   802297 <syscall>
  8023b1:	83 c4 18             	add    $0x18,%esp
}
  8023b4:	c9                   	leave  
  8023b5:	c3                   	ret    

008023b6 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8023b6:	55                   	push   %ebp
  8023b7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8023b9:	6a 00                	push   $0x0
  8023bb:	6a 00                	push   $0x0
  8023bd:	6a 00                	push   $0x0
  8023bf:	6a 00                	push   $0x0
  8023c1:	6a 00                	push   $0x0
  8023c3:	6a 0c                	push   $0xc
  8023c5:	e8 cd fe ff ff       	call   802297 <syscall>
  8023ca:	83 c4 18             	add    $0x18,%esp
}
  8023cd:	c9                   	leave  
  8023ce:	c3                   	ret    

008023cf <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8023cf:	55                   	push   %ebp
  8023d0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8023d2:	6a 00                	push   $0x0
  8023d4:	6a 00                	push   $0x0
  8023d6:	6a 00                	push   $0x0
  8023d8:	6a 00                	push   $0x0
  8023da:	6a 00                	push   $0x0
  8023dc:	6a 0d                	push   $0xd
  8023de:	e8 b4 fe ff ff       	call   802297 <syscall>
  8023e3:	83 c4 18             	add    $0x18,%esp
}
  8023e6:	c9                   	leave  
  8023e7:	c3                   	ret    

008023e8 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  8023e8:	55                   	push   %ebp
  8023e9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  8023eb:	6a 00                	push   $0x0
  8023ed:	6a 00                	push   $0x0
  8023ef:	6a 00                	push   $0x0
  8023f1:	6a 00                	push   $0x0
  8023f3:	6a 00                	push   $0x0
  8023f5:	6a 0e                	push   $0xe
  8023f7:	e8 9b fe ff ff       	call   802297 <syscall>
  8023fc:	83 c4 18             	add    $0x18,%esp
}
  8023ff:	c9                   	leave  
  802400:	c3                   	ret    

00802401 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  802401:	55                   	push   %ebp
  802402:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  802404:	6a 00                	push   $0x0
  802406:	6a 00                	push   $0x0
  802408:	6a 00                	push   $0x0
  80240a:	6a 00                	push   $0x0
  80240c:	6a 00                	push   $0x0
  80240e:	6a 0f                	push   $0xf
  802410:	e8 82 fe ff ff       	call   802297 <syscall>
  802415:	83 c4 18             	add    $0x18,%esp
}
  802418:	c9                   	leave  
  802419:	c3                   	ret    

0080241a <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  80241a:	55                   	push   %ebp
  80241b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  80241d:	6a 00                	push   $0x0
  80241f:	6a 00                	push   $0x0
  802421:	6a 00                	push   $0x0
  802423:	6a 00                	push   $0x0
  802425:	ff 75 08             	pushl  0x8(%ebp)
  802428:	6a 10                	push   $0x10
  80242a:	e8 68 fe ff ff       	call   802297 <syscall>
  80242f:	83 c4 18             	add    $0x18,%esp
}
  802432:	c9                   	leave  
  802433:	c3                   	ret    

00802434 <sys_scarce_memory>:

void sys_scarce_memory()
{
  802434:	55                   	push   %ebp
  802435:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  802437:	6a 00                	push   $0x0
  802439:	6a 00                	push   $0x0
  80243b:	6a 00                	push   $0x0
  80243d:	6a 00                	push   $0x0
  80243f:	6a 00                	push   $0x0
  802441:	6a 11                	push   $0x11
  802443:	e8 4f fe ff ff       	call   802297 <syscall>
  802448:	83 c4 18             	add    $0x18,%esp
}
  80244b:	90                   	nop
  80244c:	c9                   	leave  
  80244d:	c3                   	ret    

0080244e <sys_cputc>:

void
sys_cputc(const char c)
{
  80244e:	55                   	push   %ebp
  80244f:	89 e5                	mov    %esp,%ebp
  802451:	83 ec 04             	sub    $0x4,%esp
  802454:	8b 45 08             	mov    0x8(%ebp),%eax
  802457:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  80245a:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80245e:	6a 00                	push   $0x0
  802460:	6a 00                	push   $0x0
  802462:	6a 00                	push   $0x0
  802464:	6a 00                	push   $0x0
  802466:	50                   	push   %eax
  802467:	6a 01                	push   $0x1
  802469:	e8 29 fe ff ff       	call   802297 <syscall>
  80246e:	83 c4 18             	add    $0x18,%esp
}
  802471:	90                   	nop
  802472:	c9                   	leave  
  802473:	c3                   	ret    

00802474 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  802474:	55                   	push   %ebp
  802475:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  802477:	6a 00                	push   $0x0
  802479:	6a 00                	push   $0x0
  80247b:	6a 00                	push   $0x0
  80247d:	6a 00                	push   $0x0
  80247f:	6a 00                	push   $0x0
  802481:	6a 14                	push   $0x14
  802483:	e8 0f fe ff ff       	call   802297 <syscall>
  802488:	83 c4 18             	add    $0x18,%esp
}
  80248b:	90                   	nop
  80248c:	c9                   	leave  
  80248d:	c3                   	ret    

0080248e <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  80248e:	55                   	push   %ebp
  80248f:	89 e5                	mov    %esp,%ebp
  802491:	83 ec 04             	sub    $0x4,%esp
  802494:	8b 45 10             	mov    0x10(%ebp),%eax
  802497:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  80249a:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80249d:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8024a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8024a4:	6a 00                	push   $0x0
  8024a6:	51                   	push   %ecx
  8024a7:	52                   	push   %edx
  8024a8:	ff 75 0c             	pushl  0xc(%ebp)
  8024ab:	50                   	push   %eax
  8024ac:	6a 15                	push   $0x15
  8024ae:	e8 e4 fd ff ff       	call   802297 <syscall>
  8024b3:	83 c4 18             	add    $0x18,%esp
}
  8024b6:	c9                   	leave  
  8024b7:	c3                   	ret    

008024b8 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8024b8:	55                   	push   %ebp
  8024b9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8024bb:	8b 55 10             	mov    0x10(%ebp),%edx
  8024be:	8b 45 0c             	mov    0xc(%ebp),%eax
  8024c1:	6a 00                	push   $0x0
  8024c3:	6a 00                	push   $0x0
  8024c5:	52                   	push   %edx
  8024c6:	50                   	push   %eax
  8024c7:	ff 75 08             	pushl  0x8(%ebp)
  8024ca:	6a 16                	push   $0x16
  8024cc:	e8 c6 fd ff ff       	call   802297 <syscall>
  8024d1:	83 c4 18             	add    $0x18,%esp
}
  8024d4:	c9                   	leave  
  8024d5:	c3                   	ret    

008024d6 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8024d6:	55                   	push   %ebp
  8024d7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8024d9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8024dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8024df:	6a 00                	push   $0x0
  8024e1:	6a 00                	push   $0x0
  8024e3:	6a 00                	push   $0x0
  8024e5:	52                   	push   %edx
  8024e6:	50                   	push   %eax
  8024e7:	6a 17                	push   $0x17
  8024e9:	e8 a9 fd ff ff       	call   802297 <syscall>
  8024ee:	83 c4 18             	add    $0x18,%esp
}
  8024f1:	c9                   	leave  
  8024f2:	c3                   	ret    

008024f3 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  8024f3:	55                   	push   %ebp
  8024f4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8024f6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8024f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8024fc:	6a 00                	push   $0x0
  8024fe:	6a 00                	push   $0x0
  802500:	6a 00                	push   $0x0
  802502:	52                   	push   %edx
  802503:	50                   	push   %eax
  802504:	6a 18                	push   $0x18
  802506:	e8 8c fd ff ff       	call   802297 <syscall>
  80250b:	83 c4 18             	add    $0x18,%esp
}
  80250e:	c9                   	leave  
  80250f:	c3                   	ret    

00802510 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  802510:	55                   	push   %ebp
  802511:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  802513:	8b 45 08             	mov    0x8(%ebp),%eax
  802516:	6a 00                	push   $0x0
  802518:	ff 75 14             	pushl  0x14(%ebp)
  80251b:	ff 75 10             	pushl  0x10(%ebp)
  80251e:	ff 75 0c             	pushl  0xc(%ebp)
  802521:	50                   	push   %eax
  802522:	6a 19                	push   $0x19
  802524:	e8 6e fd ff ff       	call   802297 <syscall>
  802529:	83 c4 18             	add    $0x18,%esp
}
  80252c:	c9                   	leave  
  80252d:	c3                   	ret    

0080252e <sys_run_env>:

void sys_run_env(int32 envId)
{
  80252e:	55                   	push   %ebp
  80252f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  802531:	8b 45 08             	mov    0x8(%ebp),%eax
  802534:	6a 00                	push   $0x0
  802536:	6a 00                	push   $0x0
  802538:	6a 00                	push   $0x0
  80253a:	6a 00                	push   $0x0
  80253c:	50                   	push   %eax
  80253d:	6a 1a                	push   $0x1a
  80253f:	e8 53 fd ff ff       	call   802297 <syscall>
  802544:	83 c4 18             	add    $0x18,%esp
}
  802547:	90                   	nop
  802548:	c9                   	leave  
  802549:	c3                   	ret    

0080254a <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  80254a:	55                   	push   %ebp
  80254b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  80254d:	8b 45 08             	mov    0x8(%ebp),%eax
  802550:	6a 00                	push   $0x0
  802552:	6a 00                	push   $0x0
  802554:	6a 00                	push   $0x0
  802556:	6a 00                	push   $0x0
  802558:	50                   	push   %eax
  802559:	6a 1b                	push   $0x1b
  80255b:	e8 37 fd ff ff       	call   802297 <syscall>
  802560:	83 c4 18             	add    $0x18,%esp
}
  802563:	c9                   	leave  
  802564:	c3                   	ret    

00802565 <sys_getenvid>:

int32 sys_getenvid(void)
{
  802565:	55                   	push   %ebp
  802566:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  802568:	6a 00                	push   $0x0
  80256a:	6a 00                	push   $0x0
  80256c:	6a 00                	push   $0x0
  80256e:	6a 00                	push   $0x0
  802570:	6a 00                	push   $0x0
  802572:	6a 05                	push   $0x5
  802574:	e8 1e fd ff ff       	call   802297 <syscall>
  802579:	83 c4 18             	add    $0x18,%esp
}
  80257c:	c9                   	leave  
  80257d:	c3                   	ret    

0080257e <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  80257e:	55                   	push   %ebp
  80257f:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  802581:	6a 00                	push   $0x0
  802583:	6a 00                	push   $0x0
  802585:	6a 00                	push   $0x0
  802587:	6a 00                	push   $0x0
  802589:	6a 00                	push   $0x0
  80258b:	6a 06                	push   $0x6
  80258d:	e8 05 fd ff ff       	call   802297 <syscall>
  802592:	83 c4 18             	add    $0x18,%esp
}
  802595:	c9                   	leave  
  802596:	c3                   	ret    

00802597 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  802597:	55                   	push   %ebp
  802598:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  80259a:	6a 00                	push   $0x0
  80259c:	6a 00                	push   $0x0
  80259e:	6a 00                	push   $0x0
  8025a0:	6a 00                	push   $0x0
  8025a2:	6a 00                	push   $0x0
  8025a4:	6a 07                	push   $0x7
  8025a6:	e8 ec fc ff ff       	call   802297 <syscall>
  8025ab:	83 c4 18             	add    $0x18,%esp
}
  8025ae:	c9                   	leave  
  8025af:	c3                   	ret    

008025b0 <sys_exit_env>:


void sys_exit_env(void)
{
  8025b0:	55                   	push   %ebp
  8025b1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8025b3:	6a 00                	push   $0x0
  8025b5:	6a 00                	push   $0x0
  8025b7:	6a 00                	push   $0x0
  8025b9:	6a 00                	push   $0x0
  8025bb:	6a 00                	push   $0x0
  8025bd:	6a 1c                	push   $0x1c
  8025bf:	e8 d3 fc ff ff       	call   802297 <syscall>
  8025c4:	83 c4 18             	add    $0x18,%esp
}
  8025c7:	90                   	nop
  8025c8:	c9                   	leave  
  8025c9:	c3                   	ret    

008025ca <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8025ca:	55                   	push   %ebp
  8025cb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8025cd:	6a 00                	push   $0x0
  8025cf:	6a 00                	push   $0x0
  8025d1:	ff 75 10             	pushl  0x10(%ebp)
  8025d4:	ff 75 0c             	pushl  0xc(%ebp)
  8025d7:	ff 75 08             	pushl  0x8(%ebp)
  8025da:	6a 13                	push   $0x13
  8025dc:	e8 b6 fc ff ff       	call   802297 <syscall>
  8025e1:	83 c4 18             	add    $0x18,%esp
	return ;
  8025e4:	90                   	nop
}
  8025e5:	c9                   	leave  
  8025e6:	c3                   	ret    

008025e7 <sys_rcr2>:
uint32 sys_rcr2()
{
  8025e7:	55                   	push   %ebp
  8025e8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8025ea:	6a 00                	push   $0x0
  8025ec:	6a 00                	push   $0x0
  8025ee:	6a 00                	push   $0x0
  8025f0:	6a 00                	push   $0x0
  8025f2:	6a 00                	push   $0x0
  8025f4:	6a 1e                	push   $0x1e
  8025f6:	e8 9c fc ff ff       	call   802297 <syscall>
  8025fb:	83 c4 18             	add    $0x18,%esp
}
  8025fe:	c9                   	leave  
  8025ff:	c3                   	ret    

00802600 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  802600:	55                   	push   %ebp
  802601:	89 e5                	mov    %esp,%ebp
  802603:	83 ec 04             	sub    $0x4,%esp
  802606:	8b 45 08             	mov    0x8(%ebp),%eax
  802609:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  80260c:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  802610:	6a 00                	push   $0x0
  802612:	6a 00                	push   $0x0
  802614:	6a 00                	push   $0x0
  802616:	6a 00                	push   $0x0
  802618:	50                   	push   %eax
  802619:	6a 1f                	push   $0x1f
  80261b:	e8 77 fc ff ff       	call   802297 <syscall>
  802620:	83 c4 18             	add    $0x18,%esp
	return ;
  802623:	90                   	nop
}
  802624:	c9                   	leave  
  802625:	c3                   	ret    

00802626 <rsttst>:
void rsttst()
{
  802626:	55                   	push   %ebp
  802627:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  802629:	6a 00                	push   $0x0
  80262b:	6a 00                	push   $0x0
  80262d:	6a 00                	push   $0x0
  80262f:	6a 00                	push   $0x0
  802631:	6a 00                	push   $0x0
  802633:	6a 21                	push   $0x21
  802635:	e8 5d fc ff ff       	call   802297 <syscall>
  80263a:	83 c4 18             	add    $0x18,%esp
	return ;
  80263d:	90                   	nop
}
  80263e:	c9                   	leave  
  80263f:	c3                   	ret    

00802640 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  802640:	55                   	push   %ebp
  802641:	89 e5                	mov    %esp,%ebp
  802643:	83 ec 04             	sub    $0x4,%esp
  802646:	8b 45 14             	mov    0x14(%ebp),%eax
  802649:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  80264c:	8b 55 18             	mov    0x18(%ebp),%edx
  80264f:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802653:	52                   	push   %edx
  802654:	50                   	push   %eax
  802655:	ff 75 10             	pushl  0x10(%ebp)
  802658:	ff 75 0c             	pushl  0xc(%ebp)
  80265b:	ff 75 08             	pushl  0x8(%ebp)
  80265e:	6a 20                	push   $0x20
  802660:	e8 32 fc ff ff       	call   802297 <syscall>
  802665:	83 c4 18             	add    $0x18,%esp
	return ;
  802668:	90                   	nop
}
  802669:	c9                   	leave  
  80266a:	c3                   	ret    

0080266b <chktst>:
void chktst(uint32 n)
{
  80266b:	55                   	push   %ebp
  80266c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  80266e:	6a 00                	push   $0x0
  802670:	6a 00                	push   $0x0
  802672:	6a 00                	push   $0x0
  802674:	6a 00                	push   $0x0
  802676:	ff 75 08             	pushl  0x8(%ebp)
  802679:	6a 22                	push   $0x22
  80267b:	e8 17 fc ff ff       	call   802297 <syscall>
  802680:	83 c4 18             	add    $0x18,%esp
	return ;
  802683:	90                   	nop
}
  802684:	c9                   	leave  
  802685:	c3                   	ret    

00802686 <inctst>:

void inctst()
{
  802686:	55                   	push   %ebp
  802687:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  802689:	6a 00                	push   $0x0
  80268b:	6a 00                	push   $0x0
  80268d:	6a 00                	push   $0x0
  80268f:	6a 00                	push   $0x0
  802691:	6a 00                	push   $0x0
  802693:	6a 23                	push   $0x23
  802695:	e8 fd fb ff ff       	call   802297 <syscall>
  80269a:	83 c4 18             	add    $0x18,%esp
	return ;
  80269d:	90                   	nop
}
  80269e:	c9                   	leave  
  80269f:	c3                   	ret    

008026a0 <gettst>:
uint32 gettst()
{
  8026a0:	55                   	push   %ebp
  8026a1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  8026a3:	6a 00                	push   $0x0
  8026a5:	6a 00                	push   $0x0
  8026a7:	6a 00                	push   $0x0
  8026a9:	6a 00                	push   $0x0
  8026ab:	6a 00                	push   $0x0
  8026ad:	6a 24                	push   $0x24
  8026af:	e8 e3 fb ff ff       	call   802297 <syscall>
  8026b4:	83 c4 18             	add    $0x18,%esp
}
  8026b7:	c9                   	leave  
  8026b8:	c3                   	ret    

008026b9 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  8026b9:	55                   	push   %ebp
  8026ba:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  8026bc:	6a 00                	push   $0x0
  8026be:	6a 00                	push   $0x0
  8026c0:	6a 00                	push   $0x0
  8026c2:	6a 00                	push   $0x0
  8026c4:	6a 00                	push   $0x0
  8026c6:	6a 25                	push   $0x25
  8026c8:	e8 ca fb ff ff       	call   802297 <syscall>
  8026cd:	83 c4 18             	add    $0x18,%esp
  8026d0:	a3 48 50 80 00       	mov    %eax,0x805048
	return uheapPlaceStrategy ;
  8026d5:	a1 48 50 80 00       	mov    0x805048,%eax
}
  8026da:	c9                   	leave  
  8026db:	c3                   	ret    

008026dc <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  8026dc:	55                   	push   %ebp
  8026dd:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8026df:	8b 45 08             	mov    0x8(%ebp),%eax
  8026e2:	a3 48 50 80 00       	mov    %eax,0x805048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8026e7:	6a 00                	push   $0x0
  8026e9:	6a 00                	push   $0x0
  8026eb:	6a 00                	push   $0x0
  8026ed:	6a 00                	push   $0x0
  8026ef:	ff 75 08             	pushl  0x8(%ebp)
  8026f2:	6a 26                	push   $0x26
  8026f4:	e8 9e fb ff ff       	call   802297 <syscall>
  8026f9:	83 c4 18             	add    $0x18,%esp
	return ;
  8026fc:	90                   	nop
}
  8026fd:	c9                   	leave  
  8026fe:	c3                   	ret    

008026ff <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8026ff:	55                   	push   %ebp
  802700:	89 e5                	mov    %esp,%ebp
  802702:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  802703:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802706:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802709:	8b 55 0c             	mov    0xc(%ebp),%edx
  80270c:	8b 45 08             	mov    0x8(%ebp),%eax
  80270f:	6a 00                	push   $0x0
  802711:	53                   	push   %ebx
  802712:	51                   	push   %ecx
  802713:	52                   	push   %edx
  802714:	50                   	push   %eax
  802715:	6a 27                	push   $0x27
  802717:	e8 7b fb ff ff       	call   802297 <syscall>
  80271c:	83 c4 18             	add    $0x18,%esp
}
  80271f:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802722:	c9                   	leave  
  802723:	c3                   	ret    

00802724 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  802724:	55                   	push   %ebp
  802725:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  802727:	8b 55 0c             	mov    0xc(%ebp),%edx
  80272a:	8b 45 08             	mov    0x8(%ebp),%eax
  80272d:	6a 00                	push   $0x0
  80272f:	6a 00                	push   $0x0
  802731:	6a 00                	push   $0x0
  802733:	52                   	push   %edx
  802734:	50                   	push   %eax
  802735:	6a 28                	push   $0x28
  802737:	e8 5b fb ff ff       	call   802297 <syscall>
  80273c:	83 c4 18             	add    $0x18,%esp
}
  80273f:	c9                   	leave  
  802740:	c3                   	ret    

00802741 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  802741:	55                   	push   %ebp
  802742:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  802744:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802747:	8b 55 0c             	mov    0xc(%ebp),%edx
  80274a:	8b 45 08             	mov    0x8(%ebp),%eax
  80274d:	6a 00                	push   $0x0
  80274f:	51                   	push   %ecx
  802750:	ff 75 10             	pushl  0x10(%ebp)
  802753:	52                   	push   %edx
  802754:	50                   	push   %eax
  802755:	6a 29                	push   $0x29
  802757:	e8 3b fb ff ff       	call   802297 <syscall>
  80275c:	83 c4 18             	add    $0x18,%esp
}
  80275f:	c9                   	leave  
  802760:	c3                   	ret    

00802761 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  802761:	55                   	push   %ebp
  802762:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  802764:	6a 00                	push   $0x0
  802766:	6a 00                	push   $0x0
  802768:	ff 75 10             	pushl  0x10(%ebp)
  80276b:	ff 75 0c             	pushl  0xc(%ebp)
  80276e:	ff 75 08             	pushl  0x8(%ebp)
  802771:	6a 12                	push   $0x12
  802773:	e8 1f fb ff ff       	call   802297 <syscall>
  802778:	83 c4 18             	add    $0x18,%esp
	return ;
  80277b:	90                   	nop
}
  80277c:	c9                   	leave  
  80277d:	c3                   	ret    

0080277e <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  80277e:	55                   	push   %ebp
  80277f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  802781:	8b 55 0c             	mov    0xc(%ebp),%edx
  802784:	8b 45 08             	mov    0x8(%ebp),%eax
  802787:	6a 00                	push   $0x0
  802789:	6a 00                	push   $0x0
  80278b:	6a 00                	push   $0x0
  80278d:	52                   	push   %edx
  80278e:	50                   	push   %eax
  80278f:	6a 2a                	push   $0x2a
  802791:	e8 01 fb ff ff       	call   802297 <syscall>
  802796:	83 c4 18             	add    $0x18,%esp
	return;
  802799:	90                   	nop
}
  80279a:	c9                   	leave  
  80279b:	c3                   	ret    

0080279c <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  80279c:	55                   	push   %ebp
  80279d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  80279f:	6a 00                	push   $0x0
  8027a1:	6a 00                	push   $0x0
  8027a3:	6a 00                	push   $0x0
  8027a5:	6a 00                	push   $0x0
  8027a7:	6a 00                	push   $0x0
  8027a9:	6a 2b                	push   $0x2b
  8027ab:	e8 e7 fa ff ff       	call   802297 <syscall>
  8027b0:	83 c4 18             	add    $0x18,%esp
}
  8027b3:	c9                   	leave  
  8027b4:	c3                   	ret    

008027b5 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  8027b5:	55                   	push   %ebp
  8027b6:	89 e5                	mov    %esp,%ebp
  8027b8:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  8027bb:	83 ec 04             	sub    $0x4,%esp
  8027be:	68 78 42 80 00       	push   $0x804278
  8027c3:	68 0a 01 00 00       	push   $0x10a
  8027c8:	68 88 42 80 00       	push   $0x804288
  8027cd:	e8 35 e1 ff ff       	call   800907 <_panic>

008027d2 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  8027d2:	55                   	push   %ebp
  8027d3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  8027d5:	6a 00                	push   $0x0
  8027d7:	6a 00                	push   $0x0
  8027d9:	6a 00                	push   $0x0
  8027db:	ff 75 0c             	pushl  0xc(%ebp)
  8027de:	ff 75 08             	pushl  0x8(%ebp)
  8027e1:	6a 33                	push   $0x33
  8027e3:	e8 af fa ff ff       	call   802297 <syscall>
  8027e8:	83 c4 18             	add    $0x18,%esp
	return;
  8027eb:	90                   	nop
}
  8027ec:	c9                   	leave  
  8027ed:	c3                   	ret    

008027ee <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  8027ee:	55                   	push   %ebp
  8027ef:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  8027f1:	6a 00                	push   $0x0
  8027f3:	6a 00                	push   $0x0
  8027f5:	6a 00                	push   $0x0
  8027f7:	ff 75 0c             	pushl  0xc(%ebp)
  8027fa:	ff 75 08             	pushl  0x8(%ebp)
  8027fd:	6a 34                	push   $0x34
  8027ff:	e8 93 fa ff ff       	call   802297 <syscall>
  802804:	83 c4 18             	add    $0x18,%esp
	return ;
  802807:	90                   	nop
}
  802808:	c9                   	leave  
  802809:	c3                   	ret    

0080280a <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  80280a:	55                   	push   %ebp
  80280b:	89 e5                	mov    %esp,%ebp
  80280d:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802810:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  802817:	eb 36                	jmp    80284f <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  802819:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80281c:	c1 e0 04             	shl    $0x4,%eax
  80281f:	05 60 50 80 00       	add    $0x805060,%eax
  802824:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  80282a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80282d:	c1 e0 04             	shl    $0x4,%eax
  802830:	05 64 50 80 00       	add    $0x805064,%eax
  802835:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  80283b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80283e:	c1 e0 04             	shl    $0x4,%eax
  802841:	05 6c 50 80 00       	add    $0x80506c,%eax
  802846:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  80284c:	ff 45 fc             	incl   -0x4(%ebp)
  80284f:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  802853:	7e c4                	jle    802819 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802855:	90                   	nop
  802856:	c9                   	leave  
  802857:	c3                   	ret    

00802858 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  802858:	55                   	push   %ebp
  802859:	89 e5                	mov    %esp,%ebp
  80285b:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  80285e:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802865:	eb 24                	jmp    80288b <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802867:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80286a:	c1 e0 04             	shl    $0x4,%eax
  80286d:	05 6c 50 80 00       	add    $0x80506c,%eax
  802872:	8b 00                	mov    (%eax),%eax
  802874:	83 ec 04             	sub    $0x4,%esp
  802877:	50                   	push   %eax
  802878:	ff 75 f4             	pushl  -0xc(%ebp)
  80287b:	68 98 42 80 00       	push   $0x804298
  802880:	e8 50 e3 ff ff       	call   800bd5 <cprintf>
  802885:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802888:	ff 45 f4             	incl   -0xc(%ebp)
  80288b:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  80288f:	7e d6                	jle    802867 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802891:	90                   	nop
  802892:	c9                   	leave  
  802893:	c3                   	ret    

00802894 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  802894:	55                   	push   %ebp
  802895:	89 e5                	mov    %esp,%ebp
  802897:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  80289a:	8b 45 08             	mov    0x8(%ebp),%eax
  80289d:	83 e8 0a             	sub    $0xa,%eax
  8028a0:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  8028a3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8028a6:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  8028a9:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8028ac:	8a 00                	mov    (%eax),%al
  8028ae:	0f b6 c0             	movzbl %al,%eax
  8028b1:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  8028b4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028b7:	ba 01 00 00 00       	mov    $0x1,%edx
  8028bc:	88 c1                	mov    %al,%cl
  8028be:	d3 e2                	shl    %cl,%edx
  8028c0:	89 d0                	mov    %edx,%eax

}
  8028c2:	c9                   	leave  
  8028c3:	c3                   	ret    

008028c4 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  8028c4:	55                   	push   %ebp
  8028c5:	89 e5                	mov    %esp,%ebp
  8028c7:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  8028ca:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8028ce:	75 0a                	jne    8028da <alloc_block+0x16>
  8028d0:	b8 00 00 00 00       	mov    $0x0,%eax
  8028d5:	e9 9e 04 00 00       	jmp    802d78 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  8028da:	8b 45 08             	mov    0x8(%ebp),%eax
  8028dd:	83 c0 0a             	add    $0xa,%eax
  8028e0:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  8028e3:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  8028ea:	eb 1e                	jmp    80290a <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  8028ec:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028ef:	ba 01 00 00 00       	mov    $0x1,%edx
  8028f4:	88 c1                	mov    %al,%cl
  8028f6:	d3 e2                	shl    %cl,%edx
  8028f8:	89 d0                	mov    %edx,%eax
  8028fa:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8028fd:	72 08                	jb     802907 <alloc_block+0x43>
			level=i;
  8028ff:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802902:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802905:	eb 09                	jmp    802910 <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802907:	ff 45 f0             	incl   -0x10(%ebp)
  80290a:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  80290e:	7e dc                	jle    8028ec <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  802910:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802917:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80291a:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  80291d:	eb 23                	jmp    802942 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  80291f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802922:	c1 e0 04             	shl    $0x4,%eax
  802925:	05 6c 50 80 00       	add    $0x80506c,%eax
  80292a:	8b 00                	mov    (%eax),%eax
  80292c:	85 c0                	test   %eax,%eax
  80292e:	74 0f                	je     80293f <alloc_block+0x7b>
			found = 1;
  802930:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  802937:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80293a:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  80293d:	eb 09                	jmp    802948 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  80293f:	ff 45 e4             	incl   -0x1c(%ebp)
  802942:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  802946:	7e d7                	jle    80291f <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  802948:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80294c:	0f 85 4e 03 00 00    	jne    802ca0 <alloc_block+0x3dc>

		void *address = create_buddy_space();
  802952:	e8 f3 f2 ff ff       	call   801c4a <create_buddy_space>
  802957:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  80295a:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  80295e:	75 0a                	jne    80296a <alloc_block+0xa6>
  802960:	b8 00 00 00 00       	mov    $0x0,%eax
  802965:	e9 0e 04 00 00       	jmp    802d78 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  80296a:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80296d:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  802970:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802973:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802976:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802979:	05 00 08 00 00       	add    $0x800,%eax
  80297e:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  802981:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802984:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  802987:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80298a:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  80298e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802991:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  802994:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802997:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  80299b:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80299e:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  8029a1:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  8029a5:	75 14                	jne    8029bb <alloc_block+0xf7>
  8029a7:	83 ec 04             	sub    $0x4,%esp
  8029aa:	68 a8 42 80 00       	push   $0x8042a8
  8029af:	6a 5a                	push   $0x5a
  8029b1:	68 cb 42 80 00       	push   $0x8042cb
  8029b6:	e8 4c df ff ff       	call   800907 <_panic>
  8029bb:	8b 15 10 51 80 00    	mov    0x805110,%edx
  8029c1:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8029c4:	89 50 02             	mov    %edx,0x2(%eax)
  8029c7:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8029ca:	8b 40 02             	mov    0x2(%eax),%eax
  8029cd:	85 c0                	test   %eax,%eax
  8029cf:	74 0d                	je     8029de <alloc_block+0x11a>
  8029d1:	a1 10 51 80 00       	mov    0x805110,%eax
  8029d6:	8b 55 cc             	mov    -0x34(%ebp),%edx
  8029d9:	89 50 06             	mov    %edx,0x6(%eax)
  8029dc:	eb 08                	jmp    8029e6 <alloc_block+0x122>
  8029de:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8029e1:	a3 14 51 80 00       	mov    %eax,0x805114
  8029e6:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8029e9:	a3 10 51 80 00       	mov    %eax,0x805110
  8029ee:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8029f1:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8029f8:	a1 1c 51 80 00       	mov    0x80511c,%eax
  8029fd:	40                   	inc    %eax
  8029fe:	a3 1c 51 80 00       	mov    %eax,0x80511c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  802a03:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802a07:	75 14                	jne    802a1d <alloc_block+0x159>
  802a09:	83 ec 04             	sub    $0x4,%esp
  802a0c:	68 a8 42 80 00       	push   $0x8042a8
  802a11:	6a 5b                	push   $0x5b
  802a13:	68 cb 42 80 00       	push   $0x8042cb
  802a18:	e8 ea de ff ff       	call   800907 <_panic>
  802a1d:	8b 15 10 51 80 00    	mov    0x805110,%edx
  802a23:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802a26:	89 50 02             	mov    %edx,0x2(%eax)
  802a29:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802a2c:	8b 40 02             	mov    0x2(%eax),%eax
  802a2f:	85 c0                	test   %eax,%eax
  802a31:	74 0d                	je     802a40 <alloc_block+0x17c>
  802a33:	a1 10 51 80 00       	mov    0x805110,%eax
  802a38:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802a3b:	89 50 06             	mov    %edx,0x6(%eax)
  802a3e:	eb 08                	jmp    802a48 <alloc_block+0x184>
  802a40:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802a43:	a3 14 51 80 00       	mov    %eax,0x805114
  802a48:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802a4b:	a3 10 51 80 00       	mov    %eax,0x805110
  802a50:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802a53:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802a5a:	a1 1c 51 80 00       	mov    0x80511c,%eax
  802a5f:	40                   	inc    %eax
  802a60:	a3 1c 51 80 00       	mov    %eax,0x80511c
		first_free_level=BUDDY_UPPER_LEVEL;
  802a65:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  802a6c:	e9 2f 02 00 00       	jmp    802ca0 <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  802a71:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802a74:	c1 e0 04             	shl    $0x4,%eax
  802a77:	05 60 50 80 00       	add    $0x805060,%eax
  802a7c:	8b 00                	mov    (%eax),%eax
  802a7e:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  802a81:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802a85:	75 14                	jne    802a9b <alloc_block+0x1d7>
  802a87:	83 ec 04             	sub    $0x4,%esp
  802a8a:	68 e3 42 80 00       	push   $0x8042e3
  802a8f:	6a 62                	push   $0x62
  802a91:	68 cb 42 80 00       	push   $0x8042cb
  802a96:	e8 6c de ff ff       	call   800907 <_panic>
  802a9b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802a9e:	8b 40 02             	mov    0x2(%eax),%eax
  802aa1:	85 c0                	test   %eax,%eax
  802aa3:	74 11                	je     802ab6 <alloc_block+0x1f2>
  802aa5:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802aa8:	8b 40 02             	mov    0x2(%eax),%eax
  802aab:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802aae:	8b 52 06             	mov    0x6(%edx),%edx
  802ab1:	89 50 06             	mov    %edx,0x6(%eax)
  802ab4:	eb 14                	jmp    802aca <alloc_block+0x206>
  802ab6:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ab9:	8b 40 06             	mov    0x6(%eax),%eax
  802abc:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802abf:	c1 e2 04             	shl    $0x4,%edx
  802ac2:	81 c2 64 50 80 00    	add    $0x805064,%edx
  802ac8:	89 02                	mov    %eax,(%edx)
  802aca:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802acd:	8b 40 06             	mov    0x6(%eax),%eax
  802ad0:	85 c0                	test   %eax,%eax
  802ad2:	74 11                	je     802ae5 <alloc_block+0x221>
  802ad4:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ad7:	8b 40 06             	mov    0x6(%eax),%eax
  802ada:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802add:	8b 52 02             	mov    0x2(%edx),%edx
  802ae0:	89 50 02             	mov    %edx,0x2(%eax)
  802ae3:	eb 14                	jmp    802af9 <alloc_block+0x235>
  802ae5:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ae8:	8b 40 02             	mov    0x2(%eax),%eax
  802aeb:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802aee:	c1 e2 04             	shl    $0x4,%edx
  802af1:	81 c2 60 50 80 00    	add    $0x805060,%edx
  802af7:	89 02                	mov    %eax,(%edx)
  802af9:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802afc:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802b03:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b06:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802b0d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b10:	c1 e0 04             	shl    $0x4,%eax
  802b13:	05 6c 50 80 00       	add    $0x80506c,%eax
  802b18:	8b 00                	mov    (%eax),%eax
  802b1a:	8d 50 ff             	lea    -0x1(%eax),%edx
  802b1d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b20:	c1 e0 04             	shl    $0x4,%eax
  802b23:	05 6c 50 80 00       	add    $0x80506c,%eax
  802b28:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  802b2a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b2d:	48                   	dec    %eax
  802b2e:	ba 01 00 00 00       	mov    $0x1,%edx
  802b33:	88 c1                	mov    %al,%cl
  802b35:	d3 e2                	shl    %cl,%edx
  802b37:	89 d0                	mov    %edx,%eax
  802b39:	89 c2                	mov    %eax,%edx
  802b3b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b3e:	31 d0                	xor    %edx,%eax
  802b40:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  802b43:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802b46:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  802b49:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b4c:	8d 50 ff             	lea    -0x1(%eax),%edx
  802b4f:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802b52:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  802b54:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802b57:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  802b5b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b5e:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802b62:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b65:	8d 50 ff             	lea    -0x1(%eax),%edx
  802b68:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b6b:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  802b6d:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802b71:	75 14                	jne    802b87 <alloc_block+0x2c3>
  802b73:	83 ec 04             	sub    $0x4,%esp
  802b76:	68 a8 42 80 00       	push   $0x8042a8
  802b7b:	6a 69                	push   $0x69
  802b7d:	68 cb 42 80 00       	push   $0x8042cb
  802b82:	e8 80 dd ff ff       	call   800907 <_panic>
  802b87:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b8a:	48                   	dec    %eax
  802b8b:	c1 e0 04             	shl    $0x4,%eax
  802b8e:	05 60 50 80 00       	add    $0x805060,%eax
  802b93:	8b 10                	mov    (%eax),%edx
  802b95:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802b98:	89 50 02             	mov    %edx,0x2(%eax)
  802b9b:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802b9e:	8b 40 02             	mov    0x2(%eax),%eax
  802ba1:	85 c0                	test   %eax,%eax
  802ba3:	74 16                	je     802bbb <alloc_block+0x2f7>
  802ba5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ba8:	48                   	dec    %eax
  802ba9:	c1 e0 04             	shl    $0x4,%eax
  802bac:	05 60 50 80 00       	add    $0x805060,%eax
  802bb1:	8b 00                	mov    (%eax),%eax
  802bb3:	8b 55 c0             	mov    -0x40(%ebp),%edx
  802bb6:	89 50 06             	mov    %edx,0x6(%eax)
  802bb9:	eb 12                	jmp    802bcd <alloc_block+0x309>
  802bbb:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802bbe:	48                   	dec    %eax
  802bbf:	c1 e0 04             	shl    $0x4,%eax
  802bc2:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  802bc8:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802bcb:	89 02                	mov    %eax,(%edx)
  802bcd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802bd0:	48                   	dec    %eax
  802bd1:	c1 e0 04             	shl    $0x4,%eax
  802bd4:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  802bda:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802bdd:	89 02                	mov    %eax,(%edx)
  802bdf:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802be2:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802be9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802bec:	48                   	dec    %eax
  802bed:	89 c2                	mov    %eax,%edx
  802bef:	c1 e2 04             	shl    $0x4,%edx
  802bf2:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  802bf8:	8b 12                	mov    (%edx),%edx
  802bfa:	42                   	inc    %edx
  802bfb:	c1 e0 04             	shl    $0x4,%eax
  802bfe:	05 6c 50 80 00       	add    $0x80506c,%eax
  802c03:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  802c05:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802c09:	75 14                	jne    802c1f <alloc_block+0x35b>
  802c0b:	83 ec 04             	sub    $0x4,%esp
  802c0e:	68 a8 42 80 00       	push   $0x8042a8
  802c13:	6a 6a                	push   $0x6a
  802c15:	68 cb 42 80 00       	push   $0x8042cb
  802c1a:	e8 e8 dc ff ff       	call   800907 <_panic>
  802c1f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c22:	48                   	dec    %eax
  802c23:	c1 e0 04             	shl    $0x4,%eax
  802c26:	05 60 50 80 00       	add    $0x805060,%eax
  802c2b:	8b 10                	mov    (%eax),%edx
  802c2d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c30:	89 50 02             	mov    %edx,0x2(%eax)
  802c33:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c36:	8b 40 02             	mov    0x2(%eax),%eax
  802c39:	85 c0                	test   %eax,%eax
  802c3b:	74 16                	je     802c53 <alloc_block+0x38f>
  802c3d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c40:	48                   	dec    %eax
  802c41:	c1 e0 04             	shl    $0x4,%eax
  802c44:	05 60 50 80 00       	add    $0x805060,%eax
  802c49:	8b 00                	mov    (%eax),%eax
  802c4b:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802c4e:	89 50 06             	mov    %edx,0x6(%eax)
  802c51:	eb 12                	jmp    802c65 <alloc_block+0x3a1>
  802c53:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c56:	48                   	dec    %eax
  802c57:	c1 e0 04             	shl    $0x4,%eax
  802c5a:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  802c60:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c63:	89 02                	mov    %eax,(%edx)
  802c65:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c68:	48                   	dec    %eax
  802c69:	c1 e0 04             	shl    $0x4,%eax
  802c6c:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  802c72:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c75:	89 02                	mov    %eax,(%edx)
  802c77:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c7a:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802c81:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c84:	48                   	dec    %eax
  802c85:	89 c2                	mov    %eax,%edx
  802c87:	c1 e2 04             	shl    $0x4,%edx
  802c8a:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  802c90:	8b 12                	mov    (%edx),%edx
  802c92:	42                   	inc    %edx
  802c93:	c1 e0 04             	shl    $0x4,%eax
  802c96:	05 6c 50 80 00       	add    $0x80506c,%eax
  802c9b:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  802c9d:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  802ca0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ca3:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802ca6:	0f 87 c5 fd ff ff    	ja     802a71 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  802cac:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802caf:	c1 e0 04             	shl    $0x4,%eax
  802cb2:	05 60 50 80 00       	add    $0x805060,%eax
  802cb7:	8b 00                	mov    (%eax),%eax
  802cb9:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  802cbc:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  802cc0:	75 14                	jne    802cd6 <alloc_block+0x412>
  802cc2:	83 ec 04             	sub    $0x4,%esp
  802cc5:	68 e3 42 80 00       	push   $0x8042e3
  802cca:	6a 6e                	push   $0x6e
  802ccc:	68 cb 42 80 00       	push   $0x8042cb
  802cd1:	e8 31 dc ff ff       	call   800907 <_panic>
  802cd6:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802cd9:	8b 40 02             	mov    0x2(%eax),%eax
  802cdc:	85 c0                	test   %eax,%eax
  802cde:	74 11                	je     802cf1 <alloc_block+0x42d>
  802ce0:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802ce3:	8b 40 02             	mov    0x2(%eax),%eax
  802ce6:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802ce9:	8b 52 06             	mov    0x6(%edx),%edx
  802cec:	89 50 06             	mov    %edx,0x6(%eax)
  802cef:	eb 14                	jmp    802d05 <alloc_block+0x441>
  802cf1:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802cf4:	8b 40 06             	mov    0x6(%eax),%eax
  802cf7:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802cfa:	c1 e2 04             	shl    $0x4,%edx
  802cfd:	81 c2 64 50 80 00    	add    $0x805064,%edx
  802d03:	89 02                	mov    %eax,(%edx)
  802d05:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802d08:	8b 40 06             	mov    0x6(%eax),%eax
  802d0b:	85 c0                	test   %eax,%eax
  802d0d:	74 11                	je     802d20 <alloc_block+0x45c>
  802d0f:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802d12:	8b 40 06             	mov    0x6(%eax),%eax
  802d15:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802d18:	8b 52 02             	mov    0x2(%edx),%edx
  802d1b:	89 50 02             	mov    %edx,0x2(%eax)
  802d1e:	eb 14                	jmp    802d34 <alloc_block+0x470>
  802d20:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802d23:	8b 40 02             	mov    0x2(%eax),%eax
  802d26:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802d29:	c1 e2 04             	shl    $0x4,%edx
  802d2c:	81 c2 60 50 80 00    	add    $0x805060,%edx
  802d32:	89 02                	mov    %eax,(%edx)
  802d34:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802d37:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802d3e:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802d41:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802d48:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d4b:	c1 e0 04             	shl    $0x4,%eax
  802d4e:	05 6c 50 80 00       	add    $0x80506c,%eax
  802d53:	8b 00                	mov    (%eax),%eax
  802d55:	8d 50 ff             	lea    -0x1(%eax),%edx
  802d58:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d5b:	c1 e0 04             	shl    $0x4,%eax
  802d5e:	05 6c 50 80 00       	add    $0x80506c,%eax
  802d63:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  802d65:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802d68:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  802d6c:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802d6f:	83 c0 0a             	add    $0xa,%eax
  802d72:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  802d75:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  802d78:	c9                   	leave  
  802d79:	c3                   	ret    

00802d7a <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  802d7a:	55                   	push   %ebp
  802d7b:	89 e5                	mov    %esp,%ebp
  802d7d:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  802d80:	8b 45 08             	mov    0x8(%ebp),%eax
  802d83:	83 e8 0a             	sub    $0xa,%eax
  802d86:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  802d89:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d8c:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  802d8f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802d92:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802d96:	e9 1a 01 00 00       	jmp    802eb5 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802d9b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d9e:	83 c0 0a             	add    $0xa,%eax
  802da1:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  802da4:	ff 75 ec             	pushl  -0x14(%ebp)
  802da7:	e8 e8 fa ff ff       	call   802894 <get_block_size>
  802dac:	83 c4 04             	add    $0x4,%esp
  802daf:	33 45 f4             	xor    -0xc(%ebp),%eax
  802db2:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  802db5:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802db8:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  802dbb:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802dbe:	8a 40 01             	mov    0x1(%eax),%al
  802dc1:	3c 01                	cmp    $0x1,%al
  802dc3:	0f 85 f9 00 00 00    	jne    802ec2 <free_block+0x148>
  802dc9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802dcc:	8a 10                	mov    (%eax),%dl
  802dce:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802dd1:	8a 00                	mov    (%eax),%al
  802dd3:	38 c2                	cmp    %al,%dl
  802dd5:	0f 85 e7 00 00 00    	jne    802ec2 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  802ddb:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802dde:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802de1:	73 06                	jae    802de9 <free_block+0x6f>
  802de3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802de6:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  802de9:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802ded:	75 17                	jne    802e06 <free_block+0x8c>
  802def:	83 ec 04             	sub    $0x4,%esp
  802df2:	68 e3 42 80 00       	push   $0x8042e3
  802df7:	68 83 00 00 00       	push   $0x83
  802dfc:	68 cb 42 80 00       	push   $0x8042cb
  802e01:	e8 01 db ff ff       	call   800907 <_panic>
  802e06:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802e09:	8b 40 02             	mov    0x2(%eax),%eax
  802e0c:	85 c0                	test   %eax,%eax
  802e0e:	74 11                	je     802e21 <free_block+0xa7>
  802e10:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802e13:	8b 40 02             	mov    0x2(%eax),%eax
  802e16:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802e19:	8b 52 06             	mov    0x6(%edx),%edx
  802e1c:	89 50 06             	mov    %edx,0x6(%eax)
  802e1f:	eb 19                	jmp    802e3a <free_block+0xc0>
  802e21:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802e24:	8a 00                	mov    (%eax),%al
  802e26:	0f b6 d0             	movzbl %al,%edx
  802e29:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802e2c:	8b 40 06             	mov    0x6(%eax),%eax
  802e2f:	c1 e2 04             	shl    $0x4,%edx
  802e32:	81 c2 64 50 80 00    	add    $0x805064,%edx
  802e38:	89 02                	mov    %eax,(%edx)
  802e3a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802e3d:	8b 40 06             	mov    0x6(%eax),%eax
  802e40:	85 c0                	test   %eax,%eax
  802e42:	74 11                	je     802e55 <free_block+0xdb>
  802e44:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802e47:	8b 40 06             	mov    0x6(%eax),%eax
  802e4a:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802e4d:	8b 52 02             	mov    0x2(%edx),%edx
  802e50:	89 50 02             	mov    %edx,0x2(%eax)
  802e53:	eb 19                	jmp    802e6e <free_block+0xf4>
  802e55:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802e58:	8a 00                	mov    (%eax),%al
  802e5a:	0f b6 d0             	movzbl %al,%edx
  802e5d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802e60:	8b 40 02             	mov    0x2(%eax),%eax
  802e63:	c1 e2 04             	shl    $0x4,%edx
  802e66:	81 c2 60 50 80 00    	add    $0x805060,%edx
  802e6c:	89 02                	mov    %eax,(%edx)
  802e6e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802e71:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802e78:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802e7b:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802e82:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802e85:	8a 00                	mov    (%eax),%al
  802e87:	0f b6 c0             	movzbl %al,%eax
  802e8a:	89 c2                	mov    %eax,%edx
  802e8c:	c1 e2 04             	shl    $0x4,%edx
  802e8f:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  802e95:	8b 12                	mov    (%edx),%edx
  802e97:	4a                   	dec    %edx
  802e98:	c1 e0 04             	shl    $0x4,%eax
  802e9b:	05 6c 50 80 00       	add    $0x80506c,%eax
  802ea0:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  802ea2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ea5:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  802ea8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802eab:	8a 00                	mov    (%eax),%al
  802ead:	8d 50 01             	lea    0x1(%eax),%edx
  802eb0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802eb3:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802eb5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802eb8:	8a 00                	mov    (%eax),%al
  802eba:	3c 0b                	cmp    $0xb,%al
  802ebc:	0f 86 d9 fe ff ff    	jbe    802d9b <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  802ec2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ec5:	8a 00                	mov    (%eax),%al
  802ec7:	3c 0b                	cmp    $0xb,%al
  802ec9:	76 1c                	jbe    802ee7 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802ecb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ece:	83 c0 0a             	add    $0xa,%eax
  802ed1:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  802ed4:	83 ec 0c             	sub    $0xc,%esp
  802ed7:	ff 75 e0             	pushl  -0x20(%ebp)
  802eda:	e8 b5 ed ff ff       	call   801c94 <delete_buddy_space>
  802edf:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  802ee2:	e9 af 00 00 00       	jmp    802f96 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  802ee7:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  802eeb:	75 17                	jne    802f04 <free_block+0x18a>
  802eed:	83 ec 04             	sub    $0x4,%esp
  802ef0:	68 a8 42 80 00       	push   $0x8042a8
  802ef5:	68 8d 00 00 00       	push   $0x8d
  802efa:	68 cb 42 80 00       	push   $0x8042cb
  802eff:	e8 03 da ff ff       	call   800907 <_panic>
  802f04:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f07:	8a 00                	mov    (%eax),%al
  802f09:	0f b6 c0             	movzbl %al,%eax
  802f0c:	c1 e0 04             	shl    $0x4,%eax
  802f0f:	05 60 50 80 00       	add    $0x805060,%eax
  802f14:	8b 10                	mov    (%eax),%edx
  802f16:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f19:	89 50 02             	mov    %edx,0x2(%eax)
  802f1c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f1f:	8b 40 02             	mov    0x2(%eax),%eax
  802f22:	85 c0                	test   %eax,%eax
  802f24:	74 1a                	je     802f40 <free_block+0x1c6>
  802f26:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f29:	8a 00                	mov    (%eax),%al
  802f2b:	0f b6 c0             	movzbl %al,%eax
  802f2e:	c1 e0 04             	shl    $0x4,%eax
  802f31:	05 60 50 80 00       	add    $0x805060,%eax
  802f36:	8b 00                	mov    (%eax),%eax
  802f38:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802f3b:	89 50 06             	mov    %edx,0x6(%eax)
  802f3e:	eb 16                	jmp    802f56 <free_block+0x1dc>
  802f40:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f43:	8a 00                	mov    (%eax),%al
  802f45:	0f b6 c0             	movzbl %al,%eax
  802f48:	c1 e0 04             	shl    $0x4,%eax
  802f4b:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  802f51:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f54:	89 02                	mov    %eax,(%edx)
  802f56:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f59:	8a 00                	mov    (%eax),%al
  802f5b:	0f b6 c0             	movzbl %al,%eax
  802f5e:	c1 e0 04             	shl    $0x4,%eax
  802f61:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  802f67:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f6a:	89 02                	mov    %eax,(%edx)
  802f6c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f6f:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802f76:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f79:	8a 00                	mov    (%eax),%al
  802f7b:	0f b6 c0             	movzbl %al,%eax
  802f7e:	89 c2                	mov    %eax,%edx
  802f80:	c1 e2 04             	shl    $0x4,%edx
  802f83:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  802f89:	8b 12                	mov    (%edx),%edx
  802f8b:	42                   	inc    %edx
  802f8c:	c1 e0 04             	shl    $0x4,%eax
  802f8f:	05 6c 50 80 00       	add    $0x80506c,%eax
  802f94:	89 10                	mov    %edx,(%eax)
}
  802f96:	90                   	nop
  802f97:	c9                   	leave  
  802f98:	c3                   	ret    

00802f99 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  802f99:	55                   	push   %ebp
  802f9a:	89 e5                	mov    %esp,%ebp
  802f9c:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if(va==NULL) return alloc_block(newSize);
  802f9f:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802fa3:	75 13                	jne    802fb8 <realloc_block+0x1f>
  802fa5:	83 ec 0c             	sub    $0xc,%esp
  802fa8:	ff 75 0c             	pushl  0xc(%ebp)
  802fab:	e8 14 f9 ff ff       	call   8028c4 <alloc_block>
  802fb0:	83 c4 10             	add    $0x10,%esp
  802fb3:	e9 a7 03 00 00       	jmp    80335f <realloc_block+0x3c6>
	if(newSize==0){
  802fb8:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802fbc:	75 18                	jne    802fd6 <realloc_block+0x3d>
		free_block(va);
  802fbe:	83 ec 0c             	sub    $0xc,%esp
  802fc1:	ff 75 08             	pushl  0x8(%ebp)
  802fc4:	e8 b1 fd ff ff       	call   802d7a <free_block>
  802fc9:	83 c4 10             	add    $0x10,%esp
		return NULL;
  802fcc:	b8 00 00 00 00       	mov    $0x0,%eax
  802fd1:	e9 89 03 00 00       	jmp    80335f <realloc_block+0x3c6>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
  802fd6:	8b 45 08             	mov    0x8(%ebp),%eax
  802fd9:	83 e8 0a             	sub    $0xa,%eax
  802fdc:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
  802fdf:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fe2:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 real_size= newSize+META_DATA_SIZE;
  802fe5:	8b 45 0c             	mov    0xc(%ebp),%eax
  802fe8:	83 c0 0a             	add    $0xa,%eax
  802feb:	89 45 dc             	mov    %eax,-0x24(%ebp)
	int needed_level=-1;
  802fee:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  802ff5:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802ffc:	eb 1e                	jmp    80301c <realloc_block+0x83>
		if(BLOCK_SIZE(i)>=real_size){
  802ffe:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803001:	ba 01 00 00 00       	mov    $0x1,%edx
  803006:	88 c1                	mov    %al,%cl
  803008:	d3 e2                	shl    %cl,%edx
  80300a:	89 d0                	mov    %edx,%eax
  80300c:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  80300f:	72 08                	jb     803019 <realloc_block+0x80>
			needed_level=i;
  803011:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803014:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  803017:	eb 09                	jmp    803022 <realloc_block+0x89>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
	uint32 real_size= newSize+META_DATA_SIZE;
	int needed_level=-1;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  803019:	ff 45 f0             	incl   -0x10(%ebp)
  80301c:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  803020:	7e dc                	jle    802ffe <realloc_block+0x65>
		if(BLOCK_SIZE(i)>=real_size){
			needed_level=i;
			break;
		}
	}
	if(needed_level==-1) return NULL;
  803022:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  803026:	75 0a                	jne    803032 <realloc_block+0x99>
  803028:	b8 00 00 00 00       	mov    $0x0,%eax
  80302d:	e9 2d 03 00 00       	jmp    80335f <realloc_block+0x3c6>
	if(needed_level<=cur->level){
  803032:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803035:	8a 00                	mov    (%eax),%al
  803037:	0f b6 c0             	movzbl %al,%eax
  80303a:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80303d:	0f 8c 0b 01 00 00    	jl     80314e <realloc_block+0x1b5>
		while(cur->level>needed_level){
  803043:	e9 ed 00 00 00       	jmp    803135 <realloc_block+0x19c>
			uint32 baddress= (address^BLOCK_SIZE((cur->level-1)));
  803048:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80304b:	8a 00                	mov    (%eax),%al
  80304d:	0f b6 c0             	movzbl %al,%eax
  803050:	48                   	dec    %eax
  803051:	ba 01 00 00 00       	mov    $0x1,%edx
  803056:	88 c1                	mov    %al,%cl
  803058:	d3 e2                	shl    %cl,%edx
  80305a:	89 d0                	mov    %edx,%eax
  80305c:	33 45 e4             	xor    -0x1c(%ebp),%eax
  80305f:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)baddress;
  803062:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803065:	89 45 d4             	mov    %eax,-0x2c(%ebp)
			cur->level--;
  803068:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80306b:	8a 00                	mov    (%eax),%al
  80306d:	8d 50 ff             	lea    -0x1(%eax),%edx
  803070:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803073:	88 10                	mov    %dl,(%eax)
			buddy->level=cur->level;
  803075:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803078:	8a 10                	mov    (%eax),%dl
  80307a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80307d:	88 10                	mov    %dl,(%eax)
			buddy->is_free=1;
  80307f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803082:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
  803086:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  80308a:	75 17                	jne    8030a3 <realloc_block+0x10a>
  80308c:	83 ec 04             	sub    $0x4,%esp
  80308f:	68 a8 42 80 00       	push   $0x8042a8
  803094:	68 b4 00 00 00       	push   $0xb4
  803099:	68 cb 42 80 00       	push   $0x8042cb
  80309e:	e8 64 d8 ff ff       	call   800907 <_panic>
  8030a3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8030a6:	8a 00                	mov    (%eax),%al
  8030a8:	0f b6 c0             	movzbl %al,%eax
  8030ab:	c1 e0 04             	shl    $0x4,%eax
  8030ae:	05 60 50 80 00       	add    $0x805060,%eax
  8030b3:	8b 10                	mov    (%eax),%edx
  8030b5:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8030b8:	89 50 02             	mov    %edx,0x2(%eax)
  8030bb:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8030be:	8b 40 02             	mov    0x2(%eax),%eax
  8030c1:	85 c0                	test   %eax,%eax
  8030c3:	74 1a                	je     8030df <realloc_block+0x146>
  8030c5:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8030c8:	8a 00                	mov    (%eax),%al
  8030ca:	0f b6 c0             	movzbl %al,%eax
  8030cd:	c1 e0 04             	shl    $0x4,%eax
  8030d0:	05 60 50 80 00       	add    $0x805060,%eax
  8030d5:	8b 00                	mov    (%eax),%eax
  8030d7:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8030da:	89 50 06             	mov    %edx,0x6(%eax)
  8030dd:	eb 16                	jmp    8030f5 <realloc_block+0x15c>
  8030df:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8030e2:	8a 00                	mov    (%eax),%al
  8030e4:	0f b6 c0             	movzbl %al,%eax
  8030e7:	c1 e0 04             	shl    $0x4,%eax
  8030ea:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  8030f0:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8030f3:	89 02                	mov    %eax,(%edx)
  8030f5:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8030f8:	8a 00                	mov    (%eax),%al
  8030fa:	0f b6 c0             	movzbl %al,%eax
  8030fd:	c1 e0 04             	shl    $0x4,%eax
  803100:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  803106:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803109:	89 02                	mov    %eax,(%edx)
  80310b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80310e:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803115:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803118:	8a 00                	mov    (%eax),%al
  80311a:	0f b6 c0             	movzbl %al,%eax
  80311d:	89 c2                	mov    %eax,%edx
  80311f:	c1 e2 04             	shl    $0x4,%edx
  803122:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  803128:	8b 12                	mov    (%edx),%edx
  80312a:	42                   	inc    %edx
  80312b:	c1 e0 04             	shl    $0x4,%eax
  80312e:	05 6c 50 80 00       	add    $0x80506c,%eax
  803133:	89 10                	mov    %edx,(%eax)
			break;
		}
	}
	if(needed_level==-1) return NULL;
	if(needed_level<=cur->level){
		while(cur->level>needed_level){
  803135:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803138:	8a 00                	mov    (%eax),%al
  80313a:	0f b6 c0             	movzbl %al,%eax
  80313d:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803140:	0f 8f 02 ff ff ff    	jg     803048 <realloc_block+0xaf>
			cur->level--;
			buddy->level=cur->level;
			buddy->is_free=1;
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
		}
		return va;
  803146:	8b 45 08             	mov    0x8(%ebp),%eax
  803149:	e9 11 02 00 00       	jmp    80335f <realloc_block+0x3c6>
	}
	uint32 check_address=address;
  80314e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803151:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int check_level=cur->level;
  803154:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803157:	8a 00                	mov    (%eax),%al
  803159:	0f b6 c0             	movzbl %al,%eax
  80315c:	89 45 e8             	mov    %eax,-0x18(%ebp)
	while(check_level<needed_level){
  80315f:	eb 42                	jmp    8031a3 <realloc_block+0x20a>
		uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  803161:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803164:	ba 01 00 00 00       	mov    $0x1,%edx
  803169:	88 c1                	mov    %al,%cl
  80316b:	d3 e2                	shl    %cl,%edx
  80316d:	89 d0                	mov    %edx,%eax
  80316f:	33 45 ec             	xor    -0x14(%ebp),%eax
  803172:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  803175:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803178:	89 45 cc             	mov    %eax,-0x34(%ebp)
		if(buddy->is_free==1 && buddy->level==check_level){
  80317b:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80317e:	8a 40 01             	mov    0x1(%eax),%al
  803181:	3c 01                	cmp    $0x1,%al
  803183:	75 26                	jne    8031ab <realloc_block+0x212>
  803185:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803188:	8a 00                	mov    (%eax),%al
  80318a:	0f b6 c0             	movzbl %al,%eax
  80318d:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  803190:	75 19                	jne    8031ab <realloc_block+0x212>
			if(buddy_address<check_address) check_address=buddy_address;
  803192:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803195:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  803198:	73 06                	jae    8031a0 <realloc_block+0x207>
  80319a:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80319d:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  8031a0:	ff 45 e8             	incl   -0x18(%ebp)
		}
		return va;
	}
	uint32 check_address=address;
	int check_level=cur->level;
	while(check_level<needed_level){
  8031a3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8031a6:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8031a9:	7c b6                	jl     803161 <realloc_block+0x1c8>
			check_level++;
		}
		else break;

	}
	if(check_level==needed_level){
  8031ab:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8031ae:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8031b1:	0f 85 56 01 00 00    	jne    80330d <realloc_block+0x374>
		check_address=address;
  8031b7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8031ba:	89 45 ec             	mov    %eax,-0x14(%ebp)
		check_level=cur->level;
  8031bd:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8031c0:	8a 00                	mov    (%eax),%al
  8031c2:	0f b6 c0             	movzbl %al,%eax
  8031c5:	89 45 e8             	mov    %eax,-0x18(%ebp)
		while(check_level<needed_level){
  8031c8:	e9 e4 00 00 00       	jmp    8032b1 <realloc_block+0x318>
			uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  8031cd:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8031d0:	ba 01 00 00 00       	mov    $0x1,%edx
  8031d5:	88 c1                	mov    %al,%cl
  8031d7:	d3 e2                	shl    %cl,%edx
  8031d9:	89 d0                	mov    %edx,%eax
  8031db:	33 45 ec             	xor    -0x14(%ebp),%eax
  8031de:	89 45 c8             	mov    %eax,-0x38(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  8031e1:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8031e4:	89 45 c4             	mov    %eax,-0x3c(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  8031e7:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  8031eb:	75 17                	jne    803204 <realloc_block+0x26b>
  8031ed:	83 ec 04             	sub    $0x4,%esp
  8031f0:	68 e3 42 80 00       	push   $0x8042e3
  8031f5:	68 ca 00 00 00       	push   $0xca
  8031fa:	68 cb 42 80 00       	push   $0x8042cb
  8031ff:	e8 03 d7 ff ff       	call   800907 <_panic>
  803204:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803207:	8b 40 02             	mov    0x2(%eax),%eax
  80320a:	85 c0                	test   %eax,%eax
  80320c:	74 11                	je     80321f <realloc_block+0x286>
  80320e:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803211:	8b 40 02             	mov    0x2(%eax),%eax
  803214:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  803217:	8b 52 06             	mov    0x6(%edx),%edx
  80321a:	89 50 06             	mov    %edx,0x6(%eax)
  80321d:	eb 19                	jmp    803238 <realloc_block+0x29f>
  80321f:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803222:	8a 00                	mov    (%eax),%al
  803224:	0f b6 d0             	movzbl %al,%edx
  803227:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80322a:	8b 40 06             	mov    0x6(%eax),%eax
  80322d:	c1 e2 04             	shl    $0x4,%edx
  803230:	81 c2 64 50 80 00    	add    $0x805064,%edx
  803236:	89 02                	mov    %eax,(%edx)
  803238:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80323b:	8b 40 06             	mov    0x6(%eax),%eax
  80323e:	85 c0                	test   %eax,%eax
  803240:	74 11                	je     803253 <realloc_block+0x2ba>
  803242:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803245:	8b 40 06             	mov    0x6(%eax),%eax
  803248:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  80324b:	8b 52 02             	mov    0x2(%edx),%edx
  80324e:	89 50 02             	mov    %edx,0x2(%eax)
  803251:	eb 19                	jmp    80326c <realloc_block+0x2d3>
  803253:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803256:	8a 00                	mov    (%eax),%al
  803258:	0f b6 d0             	movzbl %al,%edx
  80325b:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80325e:	8b 40 02             	mov    0x2(%eax),%eax
  803261:	c1 e2 04             	shl    $0x4,%edx
  803264:	81 c2 60 50 80 00    	add    $0x805060,%edx
  80326a:	89 02                	mov    %eax,(%edx)
  80326c:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80326f:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803276:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803279:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803280:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803283:	8a 00                	mov    (%eax),%al
  803285:	0f b6 c0             	movzbl %al,%eax
  803288:	89 c2                	mov    %eax,%edx
  80328a:	c1 e2 04             	shl    $0x4,%edx
  80328d:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  803293:	8b 12                	mov    (%edx),%edx
  803295:	4a                   	dec    %edx
  803296:	c1 e0 04             	shl    $0x4,%eax
  803299:	05 6c 50 80 00       	add    $0x80506c,%eax
  80329e:	89 10                	mov    %edx,(%eax)
			if(buddy_address<check_address) check_address=buddy_address;
  8032a0:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8032a3:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  8032a6:	73 06                	jae    8032ae <realloc_block+0x315>
  8032a8:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8032ab:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  8032ae:	ff 45 e8             	incl   -0x18(%ebp)

	}
	if(check_level==needed_level){
		check_address=address;
		check_level=cur->level;
		while(check_level<needed_level){
  8032b1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8032b4:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8032b7:	0f 8c 10 ff ff ff    	jl     8031cd <realloc_block+0x234>
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
			if(buddy_address<check_address) check_address=buddy_address;
			check_level++;
		}
		void *ret_address= (void *)(check_address+META_DATA_SIZE);
  8032bd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8032c0:	83 c0 0a             	add    $0xa,%eax
  8032c3:	89 45 c0             	mov    %eax,-0x40(%ebp)
		if(va!=ret_address) memmove(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  8032c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8032c9:	3b 45 c0             	cmp    -0x40(%ebp),%eax
  8032cc:	74 23                	je     8032f1 <realloc_block+0x358>
  8032ce:	83 ec 0c             	sub    $0xc,%esp
  8032d1:	ff 75 08             	pushl  0x8(%ebp)
  8032d4:	e8 bb f5 ff ff       	call   802894 <get_block_size>
  8032d9:	83 c4 10             	add    $0x10,%esp
  8032dc:	83 e8 0a             	sub    $0xa,%eax
  8032df:	83 ec 04             	sub    $0x4,%esp
  8032e2:	50                   	push   %eax
  8032e3:	ff 75 08             	pushl  0x8(%ebp)
  8032e6:	ff 75 c0             	pushl  -0x40(%ebp)
  8032e9:	e8 c9 e2 ff ff       	call   8015b7 <memmove>
  8032ee:	83 c4 10             	add    $0x10,%esp
		struct BlockMetaData *final = (struct BlockMetaData *) check_address;
  8032f1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8032f4:	89 45 bc             	mov    %eax,-0x44(%ebp)
		final->level=needed_level;
  8032f7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8032fa:	88 c2                	mov    %al,%dl
  8032fc:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8032ff:	88 10                	mov    %dl,(%eax)
		final->is_free=0;
  803301:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803304:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		return ret_address;
  803308:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80330b:	eb 52                	jmp    80335f <realloc_block+0x3c6>
	}
	void *ret_address=alloc_block(newSize);
  80330d:	83 ec 0c             	sub    $0xc,%esp
  803310:	ff 75 0c             	pushl  0xc(%ebp)
  803313:	e8 ac f5 ff ff       	call   8028c4 <alloc_block>
  803318:	83 c4 10             	add    $0x10,%esp
  80331b:	89 45 b8             	mov    %eax,-0x48(%ebp)
	if(ret_address!=NULL){
  80331e:	83 7d b8 00          	cmpl   $0x0,-0x48(%ebp)
  803322:	74 36                	je     80335a <realloc_block+0x3c1>
		memcpy(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  803324:	83 ec 0c             	sub    $0xc,%esp
  803327:	ff 75 08             	pushl  0x8(%ebp)
  80332a:	e8 65 f5 ff ff       	call   802894 <get_block_size>
  80332f:	83 c4 10             	add    $0x10,%esp
  803332:	83 e8 0a             	sub    $0xa,%eax
  803335:	83 ec 04             	sub    $0x4,%esp
  803338:	50                   	push   %eax
  803339:	ff 75 08             	pushl  0x8(%ebp)
  80333c:	ff 75 b8             	pushl  -0x48(%ebp)
  80333f:	e8 fb e1 ff ff       	call   80153f <memcpy>
  803344:	83 c4 10             	add    $0x10,%esp
		free_block(va);
  803347:	83 ec 0c             	sub    $0xc,%esp
  80334a:	ff 75 08             	pushl  0x8(%ebp)
  80334d:	e8 28 fa ff ff       	call   802d7a <free_block>
  803352:	83 c4 10             	add    $0x10,%esp
		return ret_address;
  803355:	8b 45 b8             	mov    -0x48(%ebp),%eax
  803358:	eb 05                	jmp    80335f <realloc_block+0x3c6>
	}
	return NULL;
  80335a:	b8 00 00 00 00       	mov    $0x0,%eax

}
  80335f:	c9                   	leave  
  803360:	c3                   	ret    

00803361 <ipc_create_data_message>:


/********************/
/*User IPC Functions*/
/********************/
int ipc_create_data_message(uint8 *data, uint16 length, struct Message* msg){
  803361:	55                   	push   %ebp
  803362:	89 e5                	mov    %esp,%ebp
  803364:	83 ec 14             	sub    $0x14,%esp
  803367:	8b 45 0c             	mov    0xc(%ebp),%eax
  80336a:	66 89 45 ec          	mov    %ax,-0x14(%ebp)
    int i = 0;
  80336e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
    if (msg==NULL || data==NULL || length==0 ||length>MSG_MAX_SIZE ) {
  803375:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  803379:	74 15                	je     803390 <ipc_create_data_message+0x2f>
  80337b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80337f:	74 0f                	je     803390 <ipc_create_data_message+0x2f>
  803381:	66 83 7d ec 00       	cmpw   $0x0,-0x14(%ebp)
  803386:	74 08                	je     803390 <ipc_create_data_message+0x2f>
  803388:	66 81 7d ec 80 00    	cmpw   $0x80,-0x14(%ebp)
  80338e:	76 07                	jbe    803397 <ipc_create_data_message+0x36>
        return E_MB_INV_MSG;
  803390:	b8 f7 ff ff ff       	mov    $0xfffffff7,%eax
  803395:	eb 3e                	jmp    8033d5 <ipc_create_data_message+0x74>
    }
    msg->type = MSG_DATA;
  803397:	8b 45 10             	mov    0x10(%ebp),%eax
  80339a:	c6 40 08 01          	movb   $0x1,0x8(%eax)
    while(i<length){
  80339e:	eb 1a                	jmp    8033ba <ipc_create_data_message+0x59>
        msg->data[i] = data[i];
  8033a0:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8033a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8033a6:	01 d0                	add    %edx,%eax
  8033a8:	8a 00                	mov    (%eax),%al
  8033aa:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8033ad:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8033b0:	01 ca                	add    %ecx,%edx
  8033b2:	83 c2 09             	add    $0x9,%edx
  8033b5:	88 02                	mov    %al,(%edx)
        i++;
  8033b7:	ff 45 fc             	incl   -0x4(%ebp)
    int i = 0;
    if (msg==NULL || data==NULL || length==0 ||length>MSG_MAX_SIZE ) {
        return E_MB_INV_MSG;
    }
    msg->type = MSG_DATA;
    while(i<length){
  8033ba:	0f b7 45 ec          	movzwl -0x14(%ebp),%eax
  8033be:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8033c1:	7f dd                	jg     8033a0 <ipc_create_data_message+0x3f>
        msg->data[i] = data[i];
        i++;
    }
    msg->length = length;
  8033c3:	8b 55 10             	mov    0x10(%ebp),%edx
  8033c6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8033c9:	66 89 82 89 00 00 00 	mov    %ax,0x89(%edx)
    return 0;
  8033d0:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8033d5:	c9                   	leave  
  8033d6:	c3                   	ret    

008033d7 <ipc_send>:

int ipc_send(uint32 destMailboxHandle,struct Message *msg){
  8033d7:	55                   	push   %ebp
  8033d8:	89 e5                	mov    %esp,%ebp
  8033da:	53                   	push   %ebx
  8033db:	83 ec 04             	sub    $0x4,%esp
    if(msg==NULL || msg->length>MSG_MAX_SIZE || msg->senderID != sys_getenvid()){
  8033de:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8033e2:	74 1e                	je     803402 <ipc_send+0x2b>
  8033e4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8033e7:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  8033ee:	66 3d 80 00          	cmp    $0x80,%ax
  8033f2:	77 0e                	ja     803402 <ipc_send+0x2b>
  8033f4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8033f7:	8b 18                	mov    (%eax),%ebx
  8033f9:	e8 67 f1 ff ff       	call   802565 <sys_getenvid>
  8033fe:	39 c3                	cmp    %eax,%ebx
  803400:	74 07                	je     803409 <ipc_send+0x32>
        return E_MB_OPER_FAILED;
  803402:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  803407:	eb 2e                	jmp    803437 <ipc_send+0x60>
    }
    if(sys_ipc_send(destMailboxHandle, msg) != 0){
  803409:	83 ec 08             	sub    $0x8,%esp
  80340c:	ff 75 0c             	pushl  0xc(%ebp)
  80340f:	ff 75 08             	pushl  0x8(%ebp)
  803412:	e8 ec 02 00 00       	call   803703 <sys_ipc_send>
  803417:	83 c4 10             	add    $0x10,%esp
  80341a:	85 c0                	test   %eax,%eax
  80341c:	74 14                	je     803432 <ipc_send+0x5b>
        panic("Error");
  80341e:	83 ec 04             	sub    $0x4,%esp
  803421:	68 04 43 80 00       	push   $0x804304
  803426:	6a 22                	push   $0x22
  803428:	68 0a 43 80 00       	push   $0x80430a
  80342d:	e8 d5 d4 ff ff       	call   800907 <_panic>
    }
    return 0;
  803432:	b8 00 00 00 00       	mov    $0x0,%eax
}
  803437:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80343a:	c9                   	leave  
  80343b:	c3                   	ret    

0080343c <ipc_receive>:

int ipc_receive(uint32 srcMailboxHandle,struct Message *msg){
  80343c:	55                   	push   %ebp
  80343d:	89 e5                	mov    %esp,%ebp
  80343f:	53                   	push   %ebx
  803440:	83 ec 04             	sub    $0x4,%esp
    if(msg==NULL || msg->length>MSG_MAX_SIZE || (msg->receiverID != sys_getenvid() && msg->receiverID != UINT_MAX)){
  803443:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  803447:	74 2a                	je     803473 <ipc_receive+0x37>
  803449:	8b 45 0c             	mov    0xc(%ebp),%eax
  80344c:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  803453:	66 3d 80 00          	cmp    $0x80,%ax
  803457:	77 1a                	ja     803473 <ipc_receive+0x37>
  803459:	8b 45 0c             	mov    0xc(%ebp),%eax
  80345c:	8b 58 04             	mov    0x4(%eax),%ebx
  80345f:	e8 01 f1 ff ff       	call   802565 <sys_getenvid>
  803464:	39 c3                	cmp    %eax,%ebx
  803466:	74 12                	je     80347a <ipc_receive+0x3e>
  803468:	8b 45 0c             	mov    0xc(%ebp),%eax
  80346b:	8b 40 04             	mov    0x4(%eax),%eax
  80346e:	83 f8 ff             	cmp    $0xffffffff,%eax
  803471:	74 07                	je     80347a <ipc_receive+0x3e>
    return E_MB_OPER_FAILED;
  803473:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  803478:	eb 2e                	jmp    8034a8 <ipc_receive+0x6c>
     }
     if(sys_ipc_receive(srcMailboxHandle,msg)!=0){
  80347a:	83 ec 08             	sub    $0x8,%esp
  80347d:	ff 75 0c             	pushl  0xc(%ebp)
  803480:	ff 75 08             	pushl  0x8(%ebp)
  803483:	e8 9d 02 00 00       	call   803725 <sys_ipc_receive>
  803488:	83 c4 10             	add    $0x10,%esp
  80348b:	85 c0                	test   %eax,%eax
  80348d:	74 14                	je     8034a3 <ipc_receive+0x67>
    panic("Error");
  80348f:	83 ec 04             	sub    $0x4,%esp
  803492:	68 04 43 80 00       	push   $0x804304
  803497:	6a 2c                	push   $0x2c
  803499:	68 0a 43 80 00       	push   $0x80430a
  80349e:	e8 64 d4 ff ff       	call   800907 <_panic>
     }
    return 0;
  8034a3:	b8 00 00 00 00       	mov    $0x0,%eax

}
  8034a8:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8034ab:	c9                   	leave  
  8034ac:	c3                   	ret    

008034ad <ipc_broadcast>:

int ipc_broadcast(uint32 destMailboxHandle, struct Message *msg)
{
  8034ad:	55                   	push   %ebp
  8034ae:	89 e5                	mov    %esp,%ebp
  8034b0:	53                   	push   %ebx
  8034b1:	83 ec 14             	sub    $0x14,%esp
  int ret;

  if (msg == NULL || msg->senderID != sys_getenvid() || msg->receiverID != UINT_MAX)
  8034b4:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8034b8:	74 19                	je     8034d3 <ipc_broadcast+0x26>
  8034ba:	8b 45 0c             	mov    0xc(%ebp),%eax
  8034bd:	8b 18                	mov    (%eax),%ebx
  8034bf:	e8 a1 f0 ff ff       	call   802565 <sys_getenvid>
  8034c4:	39 c3                	cmp    %eax,%ebx
  8034c6:	75 0b                	jne    8034d3 <ipc_broadcast+0x26>
  8034c8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8034cb:	8b 40 04             	mov    0x4(%eax),%eax
  8034ce:	83 f8 ff             	cmp    $0xffffffff,%eax
  8034d1:	74 07                	je     8034da <ipc_broadcast+0x2d>
    return E_MB_OPER_FAILED;
  8034d3:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  8034d8:	eb 56                	jmp    803530 <ipc_broadcast+0x83>

  if (msg->type == MSG_DATA && (msg->length == 0 || msg->length > MSG_MAX_SIZE))
  8034da:	8b 45 0c             	mov    0xc(%ebp),%eax
  8034dd:	8a 40 08             	mov    0x8(%eax),%al
  8034e0:	3c 01                	cmp    $0x1,%al
  8034e2:	75 26                	jne    80350a <ipc_broadcast+0x5d>
  8034e4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8034e7:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  8034ee:	66 85 c0             	test   %ax,%ax
  8034f1:	74 10                	je     803503 <ipc_broadcast+0x56>
  8034f3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8034f6:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  8034fd:	66 3d 80 00          	cmp    $0x80,%ax
  803501:	76 07                	jbe    80350a <ipc_broadcast+0x5d>
    return E_MB_OPER_FAILED;
  803503:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  803508:	eb 26                	jmp    803530 <ipc_broadcast+0x83>

  ret = sys_ipc_broadcast(destMailboxHandle, msg);
  80350a:	83 ec 08             	sub    $0x8,%esp
  80350d:	ff 75 0c             	pushl  0xc(%ebp)
  803510:	ff 75 08             	pushl  0x8(%ebp)
  803513:	e8 2f 02 00 00       	call   803747 <sys_ipc_broadcast>
  803518:	83 c4 10             	add    $0x10,%esp
  80351b:	89 45 f4             	mov    %eax,-0xc(%ebp)
  if (ret < 0)
  80351e:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  803522:	79 07                	jns    80352b <ipc_broadcast+0x7e>
    return E_MB_OPER_FAILED;
  803524:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  803529:	eb 05                	jmp    803530 <ipc_broadcast+0x83>

  return 0;
  80352b:	b8 00 00 00 00       	mov    $0x0,%eax
}
  803530:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  803533:	c9                   	leave  
  803534:	c3                   	ret    

00803535 <ipc_create_mailbox>:

/******************************************************************************/
int ipc_create_mailbox(char *mailboxName)
{
  803535:	55                   	push   %ebp
  803536:	89 e5                	mov    %esp,%ebp
  803538:	83 ec 18             	sub    $0x18,%esp
  int ret;

  /* 1. If env list of handles is full, print error and fail. */
  if (LIST_SIZE(&(myEnv->mailboxHandles.mailbox_handles_list)) == MB_MAX_HANDLES)
  80353b:	a1 20 50 80 00       	mov    0x805020,%eax
  803540:	8b 80 60 11 00 00    	mov    0x1160(%eax),%eax
  803546:	83 f8 20             	cmp    $0x20,%eax
  803549:	75 22                	jne    80356d <ipc_create_mailbox+0x38>
  {
    cprintf_colored(TEXT_ERROR_CLR, "[%d] run out of mailbox handles! can't create more\n", myEnv->env_id);
  80354b:	a1 20 50 80 00       	mov    0x805020,%eax
  803550:	8b 40 08             	mov    0x8(%eax),%eax
  803553:	83 ec 04             	sub    $0x4,%esp
  803556:	50                   	push   %eax
  803557:	68 14 43 80 00       	push   $0x804314
  80355c:	6a 7c                	push   $0x7c
  80355e:	e8 9f d6 ff ff       	call   800c02 <cprintf_colored>
  803563:	83 c4 10             	add    $0x10,%esp
    return E_MB_OPER_FAILED;
  803566:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  80356b:	eb 21                	jmp    80358e <ipc_create_mailbox+0x59>
  }

  /* 2. Call sys_ipc_create_mailbox(). */
  ret = sys_ipc_create_mailbox(mailboxName);
  80356d:	83 ec 0c             	sub    $0xc,%esp
  803570:	ff 75 08             	pushl  0x8(%ebp)
  803573:	e8 4a 01 00 00       	call   8036c2 <sys_ipc_create_mailbox>
  803578:	83 c4 10             	add    $0x10,%esp
  80357b:	89 45 f4             	mov    %eax,-0xc(%ebp)

  /* 3. Negative -> failure; otherwise ret IS the mailbox handle. */
  if (ret < 0)
  80357e:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  803582:	79 07                	jns    80358b <ipc_create_mailbox+0x56>
    return E_MB_OPER_FAILED;
  803584:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  803589:	eb 03                	jmp    80358e <ipc_create_mailbox+0x59>
  return ret;
  80358b:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  80358e:	c9                   	leave  
  80358f:	c3                   	ret    

00803590 <ipc_delete_mailbox>:

int ipc_delete_mailbox(uint32 mailboxHandle)
{
  803590:	55                   	push   %ebp
  803591:	89 e5                	mov    %esp,%ebp
  803593:	83 ec 18             	sub    $0x18,%esp
  int ret = sys_ipc_delete_mailbox(mailboxHandle);
  803596:	83 ec 0c             	sub    $0xc,%esp
  803599:	ff 75 08             	pushl  0x8(%ebp)
  80359c:	e8 42 01 00 00       	call   8036e3 <sys_ipc_delete_mailbox>
  8035a1:	83 c4 10             	add    $0x10,%esp
  8035a4:	89 45 f4             	mov    %eax,-0xc(%ebp)

  if (ret < 0)
  8035a7:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8035ab:	79 07                	jns    8035b4 <ipc_delete_mailbox+0x24>
    return E_MB_OPER_FAILED;
  8035ad:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  8035b2:	eb 05                	jmp    8035b9 <ipc_delete_mailbox+0x29>
  return 0;
  8035b4:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8035b9:	c9                   	leave  
  8035ba:	c3                   	ret    

008035bb <ipc_connect>:

int ipc_connect(uint32 ownerID, char *mailboxName, uint8 connectType)
{
  8035bb:	55                   	push   %ebp
  8035bc:	89 e5                	mov    %esp,%ebp
  8035be:	83 ec 28             	sub    $0x28,%esp
  8035c1:	8b 45 10             	mov    0x10(%ebp),%eax
  8035c4:	88 45 e4             	mov    %al,-0x1c(%ebp)
  int ret;

  /* 1. The owner cannot connect to its own mailbox. */
  if (connectType == MB_OWNER)
  8035c7:	80 7d e4 01          	cmpb   $0x1,-0x1c(%ebp)
  8035cb:	75 22                	jne    8035ef <ipc_connect+0x34>
  {
    cprintf_colored(TEXT_ERROR_CLR, "[%d] is already the owner of %s mailbox! can't connect to it\n", myEnv->env_id, mailboxName);
  8035cd:	a1 20 50 80 00       	mov    0x805020,%eax
  8035d2:	8b 40 08             	mov    0x8(%eax),%eax
  8035d5:	ff 75 0c             	pushl  0xc(%ebp)
  8035d8:	50                   	push   %eax
  8035d9:	68 48 43 80 00       	push   $0x804348
  8035de:	6a 7c                	push   $0x7c
  8035e0:	e8 1d d6 ff ff       	call   800c02 <cprintf_colored>
  8035e5:	83 c4 10             	add    $0x10,%esp
    return E_MB_OPER_FAILED;
  8035e8:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  8035ed:	eb 5b                	jmp    80364a <ipc_connect+0x8f>
  }

  /* 2. If env list of handles is full, print error and fail. */
  if (LIST_SIZE(&(myEnv->mailboxHandles.mailbox_handles_list)) == MB_MAX_HANDLES)
  8035ef:	a1 20 50 80 00       	mov    0x805020,%eax
  8035f4:	8b 80 60 11 00 00    	mov    0x1160(%eax),%eax
  8035fa:	83 f8 20             	cmp    $0x20,%eax
  8035fd:	75 22                	jne    803621 <ipc_connect+0x66>
  {
    cprintf_colored(TEXT_ERROR_CLR, "[%d] run out of mailbox handles! can't connect more\n", myEnv->env_id);
  8035ff:	a1 20 50 80 00       	mov    0x805020,%eax
  803604:	8b 40 08             	mov    0x8(%eax),%eax
  803607:	83 ec 04             	sub    $0x4,%esp
  80360a:	50                   	push   %eax
  80360b:	68 88 43 80 00       	push   $0x804388
  803610:	6a 7c                	push   $0x7c
  803612:	e8 eb d5 ff ff       	call   800c02 <cprintf_colored>
  803617:	83 c4 10             	add    $0x10,%esp
    return E_MB_OPER_FAILED;
  80361a:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  80361f:	eb 29                	jmp    80364a <ipc_connect+0x8f>
  }

  /* 3. Call sys_ipc_connect(). */
  ret = sys_ipc_connect(ownerID, mailboxName, connectType);
  803621:	0f b6 45 e4          	movzbl -0x1c(%ebp),%eax
  803625:	83 ec 04             	sub    $0x4,%esp
  803628:	50                   	push   %eax
  803629:	ff 75 0c             	pushl  0xc(%ebp)
  80362c:	ff 75 08             	pushl  0x8(%ebp)
  80362f:	e8 43 00 00 00       	call   803677 <sys_ipc_connect>
  803634:	83 c4 10             	add    $0x10,%esp
  803637:	89 45 f4             	mov    %eax,-0xc(%ebp)

  /* 4. Negative -> failure; otherwise ret IS the mailbox handle. */
  if (ret < 0)
  80363a:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80363e:	79 07                	jns    803647 <ipc_connect+0x8c>
    return E_MB_OPER_FAILED;
  803640:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  803645:	eb 03                	jmp    80364a <ipc_connect+0x8f>
  return ret;
  803647:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  80364a:	c9                   	leave  
  80364b:	c3                   	ret    

0080364c <ipc_disconnect>:

int ipc_disconnect(uint32 mailboxHandle)
{
  80364c:	55                   	push   %ebp
  80364d:	89 e5                	mov    %esp,%ebp
  80364f:	83 ec 18             	sub    $0x18,%esp
  int ret = sys_ipc_disconnect(mailboxHandle);
  803652:	83 ec 0c             	sub    $0xc,%esp
  803655:	ff 75 08             	pushl  0x8(%ebp)
  803658:	e8 45 00 00 00       	call   8036a2 <sys_ipc_disconnect>
  80365d:	83 c4 10             	add    $0x10,%esp
  803660:	89 45 f4             	mov    %eax,-0xc(%ebp)

  if (ret < 0)
  803663:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  803667:	79 07                	jns    803670 <ipc_disconnect+0x24>
    return E_MB_OPER_FAILED;
  803669:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  80366e:	eb 05                	jmp    803675 <ipc_disconnect+0x29>
  return 0;
  803670:	b8 00 00 00 00       	mov    $0x0,%eax
}
  803675:	c9                   	leave  
  803676:	c3                   	ret    

00803677 <sys_ipc_connect>:

/***********************/
/*User IPC System Calls*/
/***********************/
int sys_ipc_connect(uint32 ownerID, char *mailboxName, uint8 type)
{
  803677:	55                   	push   %ebp
  803678:	89 e5                	mov    %esp,%ebp
  80367a:	83 ec 18             	sub    $0x18,%esp
  80367d:	8b 45 10             	mov    0x10(%ebp),%eax
  803680:	88 45 f4             	mov    %al,-0xc(%ebp)
  return syscall(SYS_ipc_connect, ownerID, (uint32)mailboxName, (uint32)type, 0, 0);
  803683:	0f b6 55 f4          	movzbl -0xc(%ebp),%edx
  803687:	8b 45 0c             	mov    0xc(%ebp),%eax
  80368a:	83 ec 08             	sub    $0x8,%esp
  80368d:	6a 00                	push   $0x0
  80368f:	6a 00                	push   $0x0
  803691:	52                   	push   %edx
  803692:	50                   	push   %eax
  803693:	ff 75 08             	pushl  0x8(%ebp)
  803696:	6a 2c                	push   $0x2c
  803698:	e8 fa eb ff ff       	call   802297 <syscall>
  80369d:	83 c4 20             	add    $0x20,%esp
}
  8036a0:	c9                   	leave  
  8036a1:	c3                   	ret    

008036a2 <sys_ipc_disconnect>:
int sys_ipc_disconnect(uint32 mailboxHandle)
{
  8036a2:	55                   	push   %ebp
  8036a3:	89 e5                	mov    %esp,%ebp
  8036a5:	83 ec 08             	sub    $0x8,%esp
  return syscall(SYS_ipc_disconnect, mailboxHandle, 0, 0, 0, 0);
  8036a8:	83 ec 08             	sub    $0x8,%esp
  8036ab:	6a 00                	push   $0x0
  8036ad:	6a 00                	push   $0x0
  8036af:	6a 00                	push   $0x0
  8036b1:	6a 00                	push   $0x0
  8036b3:	ff 75 08             	pushl  0x8(%ebp)
  8036b6:	6a 2d                	push   $0x2d
  8036b8:	e8 da eb ff ff       	call   802297 <syscall>
  8036bd:	83 c4 20             	add    $0x20,%esp
}
  8036c0:	c9                   	leave  
  8036c1:	c3                   	ret    

008036c2 <sys_ipc_create_mailbox>:
int sys_ipc_create_mailbox(char *mailboxName)
{
  8036c2:	55                   	push   %ebp
  8036c3:	89 e5                	mov    %esp,%ebp
  8036c5:	83 ec 08             	sub    $0x8,%esp
  return syscall(SYS_ipc_create_mailbox, (uint32)mailboxName, 0, 0, 0, 0);
  8036c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8036cb:	83 ec 08             	sub    $0x8,%esp
  8036ce:	6a 00                	push   $0x0
  8036d0:	6a 00                	push   $0x0
  8036d2:	6a 00                	push   $0x0
  8036d4:	6a 00                	push   $0x0
  8036d6:	50                   	push   %eax
  8036d7:	6a 2e                	push   $0x2e
  8036d9:	e8 b9 eb ff ff       	call   802297 <syscall>
  8036de:	83 c4 20             	add    $0x20,%esp
}
  8036e1:	c9                   	leave  
  8036e2:	c3                   	ret    

008036e3 <sys_ipc_delete_mailbox>:
int sys_ipc_delete_mailbox(uint32 mailboxHandle)
{
  8036e3:	55                   	push   %ebp
  8036e4:	89 e5                	mov    %esp,%ebp
  8036e6:	83 ec 08             	sub    $0x8,%esp
  return syscall(SYS_ipc_delete_mailbox, mailboxHandle, 0, 0, 0, 0);
  8036e9:	83 ec 08             	sub    $0x8,%esp
  8036ec:	6a 00                	push   $0x0
  8036ee:	6a 00                	push   $0x0
  8036f0:	6a 00                	push   $0x0
  8036f2:	6a 00                	push   $0x0
  8036f4:	ff 75 08             	pushl  0x8(%ebp)
  8036f7:	6a 2f                	push   $0x2f
  8036f9:	e8 99 eb ff ff       	call   802297 <syscall>
  8036fe:	83 c4 20             	add    $0x20,%esp
}
  803701:	c9                   	leave  
  803702:	c3                   	ret    

00803703 <sys_ipc_send>:
int sys_ipc_send(uint32 destMailboxHandle, struct Message *msg)
{
  803703:	55                   	push   %ebp
  803704:	89 e5                	mov    %esp,%ebp
  803706:	83 ec 08             	sub    $0x8,%esp
  return syscall(SYS_ipc_send, destMailboxHandle, (uint32)msg, 0, 0, 0);
  803709:	8b 45 0c             	mov    0xc(%ebp),%eax
  80370c:	83 ec 08             	sub    $0x8,%esp
  80370f:	6a 00                	push   $0x0
  803711:	6a 00                	push   $0x0
  803713:	6a 00                	push   $0x0
  803715:	50                   	push   %eax
  803716:	ff 75 08             	pushl  0x8(%ebp)
  803719:	6a 30                	push   $0x30
  80371b:	e8 77 eb ff ff       	call   802297 <syscall>
  803720:	83 c4 20             	add    $0x20,%esp
}
  803723:	c9                   	leave  
  803724:	c3                   	ret    

00803725 <sys_ipc_receive>:
int sys_ipc_receive(uint32 srcMailboxHandle, struct Message *msg)
{
  803725:	55                   	push   %ebp
  803726:	89 e5                	mov    %esp,%ebp
  803728:	83 ec 08             	sub    $0x8,%esp
  return syscall(SYS_ipc_receive, srcMailboxHandle, (uint32)msg, 0, 0, 0);
  80372b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80372e:	83 ec 08             	sub    $0x8,%esp
  803731:	6a 00                	push   $0x0
  803733:	6a 00                	push   $0x0
  803735:	6a 00                	push   $0x0
  803737:	50                   	push   %eax
  803738:	ff 75 08             	pushl  0x8(%ebp)
  80373b:	6a 31                	push   $0x31
  80373d:	e8 55 eb ff ff       	call   802297 <syscall>
  803742:	83 c4 20             	add    $0x20,%esp
}
  803745:	c9                   	leave  
  803746:	c3                   	ret    

00803747 <sys_ipc_broadcast>:
int sys_ipc_broadcast(uint32 destMailboxHandle, struct Message *msg)
{
  803747:	55                   	push   %ebp
  803748:	89 e5                	mov    %esp,%ebp
  80374a:	83 ec 08             	sub    $0x8,%esp
  return syscall(SYS_ipc_broadcast, destMailboxHandle, (uint32)msg, 0, 0, 0);
  80374d:	8b 45 0c             	mov    0xc(%ebp),%eax
  803750:	83 ec 08             	sub    $0x8,%esp
  803753:	6a 00                	push   $0x0
  803755:	6a 00                	push   $0x0
  803757:	6a 00                	push   $0x0
  803759:	50                   	push   %eax
  80375a:	ff 75 08             	pushl  0x8(%ebp)
  80375d:	6a 32                	push   $0x32
  80375f:	e8 33 eb ff ff       	call   802297 <syscall>
  803764:	83 c4 20             	add    $0x20,%esp
}
  803767:	c9                   	leave  
  803768:	c3                   	ret    
  803769:	66 90                	xchg   %ax,%ax
  80376b:	90                   	nop

0080376c <__udivdi3>:
  80376c:	55                   	push   %ebp
  80376d:	57                   	push   %edi
  80376e:	56                   	push   %esi
  80376f:	53                   	push   %ebx
  803770:	83 ec 1c             	sub    $0x1c,%esp
  803773:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  803777:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  80377b:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80377f:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  803783:	89 ca                	mov    %ecx,%edx
  803785:	89 f8                	mov    %edi,%eax
  803787:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  80378b:	85 f6                	test   %esi,%esi
  80378d:	75 2d                	jne    8037bc <__udivdi3+0x50>
  80378f:	39 cf                	cmp    %ecx,%edi
  803791:	77 65                	ja     8037f8 <__udivdi3+0x8c>
  803793:	89 fd                	mov    %edi,%ebp
  803795:	85 ff                	test   %edi,%edi
  803797:	75 0b                	jne    8037a4 <__udivdi3+0x38>
  803799:	b8 01 00 00 00       	mov    $0x1,%eax
  80379e:	31 d2                	xor    %edx,%edx
  8037a0:	f7 f7                	div    %edi
  8037a2:	89 c5                	mov    %eax,%ebp
  8037a4:	31 d2                	xor    %edx,%edx
  8037a6:	89 c8                	mov    %ecx,%eax
  8037a8:	f7 f5                	div    %ebp
  8037aa:	89 c1                	mov    %eax,%ecx
  8037ac:	89 d8                	mov    %ebx,%eax
  8037ae:	f7 f5                	div    %ebp
  8037b0:	89 cf                	mov    %ecx,%edi
  8037b2:	89 fa                	mov    %edi,%edx
  8037b4:	83 c4 1c             	add    $0x1c,%esp
  8037b7:	5b                   	pop    %ebx
  8037b8:	5e                   	pop    %esi
  8037b9:	5f                   	pop    %edi
  8037ba:	5d                   	pop    %ebp
  8037bb:	c3                   	ret    
  8037bc:	39 ce                	cmp    %ecx,%esi
  8037be:	77 28                	ja     8037e8 <__udivdi3+0x7c>
  8037c0:	0f bd fe             	bsr    %esi,%edi
  8037c3:	83 f7 1f             	xor    $0x1f,%edi
  8037c6:	75 40                	jne    803808 <__udivdi3+0x9c>
  8037c8:	39 ce                	cmp    %ecx,%esi
  8037ca:	72 0a                	jb     8037d6 <__udivdi3+0x6a>
  8037cc:	3b 44 24 08          	cmp    0x8(%esp),%eax
  8037d0:	0f 87 9e 00 00 00    	ja     803874 <__udivdi3+0x108>
  8037d6:	b8 01 00 00 00       	mov    $0x1,%eax
  8037db:	89 fa                	mov    %edi,%edx
  8037dd:	83 c4 1c             	add    $0x1c,%esp
  8037e0:	5b                   	pop    %ebx
  8037e1:	5e                   	pop    %esi
  8037e2:	5f                   	pop    %edi
  8037e3:	5d                   	pop    %ebp
  8037e4:	c3                   	ret    
  8037e5:	8d 76 00             	lea    0x0(%esi),%esi
  8037e8:	31 ff                	xor    %edi,%edi
  8037ea:	31 c0                	xor    %eax,%eax
  8037ec:	89 fa                	mov    %edi,%edx
  8037ee:	83 c4 1c             	add    $0x1c,%esp
  8037f1:	5b                   	pop    %ebx
  8037f2:	5e                   	pop    %esi
  8037f3:	5f                   	pop    %edi
  8037f4:	5d                   	pop    %ebp
  8037f5:	c3                   	ret    
  8037f6:	66 90                	xchg   %ax,%ax
  8037f8:	89 d8                	mov    %ebx,%eax
  8037fa:	f7 f7                	div    %edi
  8037fc:	31 ff                	xor    %edi,%edi
  8037fe:	89 fa                	mov    %edi,%edx
  803800:	83 c4 1c             	add    $0x1c,%esp
  803803:	5b                   	pop    %ebx
  803804:	5e                   	pop    %esi
  803805:	5f                   	pop    %edi
  803806:	5d                   	pop    %ebp
  803807:	c3                   	ret    
  803808:	bd 20 00 00 00       	mov    $0x20,%ebp
  80380d:	89 eb                	mov    %ebp,%ebx
  80380f:	29 fb                	sub    %edi,%ebx
  803811:	89 f9                	mov    %edi,%ecx
  803813:	d3 e6                	shl    %cl,%esi
  803815:	89 c5                	mov    %eax,%ebp
  803817:	88 d9                	mov    %bl,%cl
  803819:	d3 ed                	shr    %cl,%ebp
  80381b:	89 e9                	mov    %ebp,%ecx
  80381d:	09 f1                	or     %esi,%ecx
  80381f:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  803823:	89 f9                	mov    %edi,%ecx
  803825:	d3 e0                	shl    %cl,%eax
  803827:	89 c5                	mov    %eax,%ebp
  803829:	89 d6                	mov    %edx,%esi
  80382b:	88 d9                	mov    %bl,%cl
  80382d:	d3 ee                	shr    %cl,%esi
  80382f:	89 f9                	mov    %edi,%ecx
  803831:	d3 e2                	shl    %cl,%edx
  803833:	8b 44 24 08          	mov    0x8(%esp),%eax
  803837:	88 d9                	mov    %bl,%cl
  803839:	d3 e8                	shr    %cl,%eax
  80383b:	09 c2                	or     %eax,%edx
  80383d:	89 d0                	mov    %edx,%eax
  80383f:	89 f2                	mov    %esi,%edx
  803841:	f7 74 24 0c          	divl   0xc(%esp)
  803845:	89 d6                	mov    %edx,%esi
  803847:	89 c3                	mov    %eax,%ebx
  803849:	f7 e5                	mul    %ebp
  80384b:	39 d6                	cmp    %edx,%esi
  80384d:	72 19                	jb     803868 <__udivdi3+0xfc>
  80384f:	74 0b                	je     80385c <__udivdi3+0xf0>
  803851:	89 d8                	mov    %ebx,%eax
  803853:	31 ff                	xor    %edi,%edi
  803855:	e9 58 ff ff ff       	jmp    8037b2 <__udivdi3+0x46>
  80385a:	66 90                	xchg   %ax,%ax
  80385c:	8b 54 24 08          	mov    0x8(%esp),%edx
  803860:	89 f9                	mov    %edi,%ecx
  803862:	d3 e2                	shl    %cl,%edx
  803864:	39 c2                	cmp    %eax,%edx
  803866:	73 e9                	jae    803851 <__udivdi3+0xe5>
  803868:	8d 43 ff             	lea    -0x1(%ebx),%eax
  80386b:	31 ff                	xor    %edi,%edi
  80386d:	e9 40 ff ff ff       	jmp    8037b2 <__udivdi3+0x46>
  803872:	66 90                	xchg   %ax,%ax
  803874:	31 c0                	xor    %eax,%eax
  803876:	e9 37 ff ff ff       	jmp    8037b2 <__udivdi3+0x46>
  80387b:	90                   	nop

0080387c <__umoddi3>:
  80387c:	55                   	push   %ebp
  80387d:	57                   	push   %edi
  80387e:	56                   	push   %esi
  80387f:	53                   	push   %ebx
  803880:	83 ec 1c             	sub    $0x1c,%esp
  803883:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  803887:	8b 74 24 34          	mov    0x34(%esp),%esi
  80388b:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80388f:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  803893:	89 44 24 0c          	mov    %eax,0xc(%esp)
  803897:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  80389b:	89 f3                	mov    %esi,%ebx
  80389d:	89 fa                	mov    %edi,%edx
  80389f:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8038a3:	89 34 24             	mov    %esi,(%esp)
  8038a6:	85 c0                	test   %eax,%eax
  8038a8:	75 1a                	jne    8038c4 <__umoddi3+0x48>
  8038aa:	39 f7                	cmp    %esi,%edi
  8038ac:	0f 86 a2 00 00 00    	jbe    803954 <__umoddi3+0xd8>
  8038b2:	89 c8                	mov    %ecx,%eax
  8038b4:	89 f2                	mov    %esi,%edx
  8038b6:	f7 f7                	div    %edi
  8038b8:	89 d0                	mov    %edx,%eax
  8038ba:	31 d2                	xor    %edx,%edx
  8038bc:	83 c4 1c             	add    $0x1c,%esp
  8038bf:	5b                   	pop    %ebx
  8038c0:	5e                   	pop    %esi
  8038c1:	5f                   	pop    %edi
  8038c2:	5d                   	pop    %ebp
  8038c3:	c3                   	ret    
  8038c4:	39 f0                	cmp    %esi,%eax
  8038c6:	0f 87 ac 00 00 00    	ja     803978 <__umoddi3+0xfc>
  8038cc:	0f bd e8             	bsr    %eax,%ebp
  8038cf:	83 f5 1f             	xor    $0x1f,%ebp
  8038d2:	0f 84 ac 00 00 00    	je     803984 <__umoddi3+0x108>
  8038d8:	bf 20 00 00 00       	mov    $0x20,%edi
  8038dd:	29 ef                	sub    %ebp,%edi
  8038df:	89 fe                	mov    %edi,%esi
  8038e1:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  8038e5:	89 e9                	mov    %ebp,%ecx
  8038e7:	d3 e0                	shl    %cl,%eax
  8038e9:	89 d7                	mov    %edx,%edi
  8038eb:	89 f1                	mov    %esi,%ecx
  8038ed:	d3 ef                	shr    %cl,%edi
  8038ef:	09 c7                	or     %eax,%edi
  8038f1:	89 e9                	mov    %ebp,%ecx
  8038f3:	d3 e2                	shl    %cl,%edx
  8038f5:	89 14 24             	mov    %edx,(%esp)
  8038f8:	89 d8                	mov    %ebx,%eax
  8038fa:	d3 e0                	shl    %cl,%eax
  8038fc:	89 c2                	mov    %eax,%edx
  8038fe:	8b 44 24 08          	mov    0x8(%esp),%eax
  803902:	d3 e0                	shl    %cl,%eax
  803904:	89 44 24 04          	mov    %eax,0x4(%esp)
  803908:	8b 44 24 08          	mov    0x8(%esp),%eax
  80390c:	89 f1                	mov    %esi,%ecx
  80390e:	d3 e8                	shr    %cl,%eax
  803910:	09 d0                	or     %edx,%eax
  803912:	d3 eb                	shr    %cl,%ebx
  803914:	89 da                	mov    %ebx,%edx
  803916:	f7 f7                	div    %edi
  803918:	89 d3                	mov    %edx,%ebx
  80391a:	f7 24 24             	mull   (%esp)
  80391d:	89 c6                	mov    %eax,%esi
  80391f:	89 d1                	mov    %edx,%ecx
  803921:	39 d3                	cmp    %edx,%ebx
  803923:	0f 82 87 00 00 00    	jb     8039b0 <__umoddi3+0x134>
  803929:	0f 84 91 00 00 00    	je     8039c0 <__umoddi3+0x144>
  80392f:	8b 54 24 04          	mov    0x4(%esp),%edx
  803933:	29 f2                	sub    %esi,%edx
  803935:	19 cb                	sbb    %ecx,%ebx
  803937:	89 d8                	mov    %ebx,%eax
  803939:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  80393d:	d3 e0                	shl    %cl,%eax
  80393f:	89 e9                	mov    %ebp,%ecx
  803941:	d3 ea                	shr    %cl,%edx
  803943:	09 d0                	or     %edx,%eax
  803945:	89 e9                	mov    %ebp,%ecx
  803947:	d3 eb                	shr    %cl,%ebx
  803949:	89 da                	mov    %ebx,%edx
  80394b:	83 c4 1c             	add    $0x1c,%esp
  80394e:	5b                   	pop    %ebx
  80394f:	5e                   	pop    %esi
  803950:	5f                   	pop    %edi
  803951:	5d                   	pop    %ebp
  803952:	c3                   	ret    
  803953:	90                   	nop
  803954:	89 fd                	mov    %edi,%ebp
  803956:	85 ff                	test   %edi,%edi
  803958:	75 0b                	jne    803965 <__umoddi3+0xe9>
  80395a:	b8 01 00 00 00       	mov    $0x1,%eax
  80395f:	31 d2                	xor    %edx,%edx
  803961:	f7 f7                	div    %edi
  803963:	89 c5                	mov    %eax,%ebp
  803965:	89 f0                	mov    %esi,%eax
  803967:	31 d2                	xor    %edx,%edx
  803969:	f7 f5                	div    %ebp
  80396b:	89 c8                	mov    %ecx,%eax
  80396d:	f7 f5                	div    %ebp
  80396f:	89 d0                	mov    %edx,%eax
  803971:	e9 44 ff ff ff       	jmp    8038ba <__umoddi3+0x3e>
  803976:	66 90                	xchg   %ax,%ax
  803978:	89 c8                	mov    %ecx,%eax
  80397a:	89 f2                	mov    %esi,%edx
  80397c:	83 c4 1c             	add    $0x1c,%esp
  80397f:	5b                   	pop    %ebx
  803980:	5e                   	pop    %esi
  803981:	5f                   	pop    %edi
  803982:	5d                   	pop    %ebp
  803983:	c3                   	ret    
  803984:	3b 04 24             	cmp    (%esp),%eax
  803987:	72 06                	jb     80398f <__umoddi3+0x113>
  803989:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  80398d:	77 0f                	ja     80399e <__umoddi3+0x122>
  80398f:	89 f2                	mov    %esi,%edx
  803991:	29 f9                	sub    %edi,%ecx
  803993:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  803997:	89 14 24             	mov    %edx,(%esp)
  80399a:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80399e:	8b 44 24 04          	mov    0x4(%esp),%eax
  8039a2:	8b 14 24             	mov    (%esp),%edx
  8039a5:	83 c4 1c             	add    $0x1c,%esp
  8039a8:	5b                   	pop    %ebx
  8039a9:	5e                   	pop    %esi
  8039aa:	5f                   	pop    %edi
  8039ab:	5d                   	pop    %ebp
  8039ac:	c3                   	ret    
  8039ad:	8d 76 00             	lea    0x0(%esi),%esi
  8039b0:	2b 04 24             	sub    (%esp),%eax
  8039b3:	19 fa                	sbb    %edi,%edx
  8039b5:	89 d1                	mov    %edx,%ecx
  8039b7:	89 c6                	mov    %eax,%esi
  8039b9:	e9 71 ff ff ff       	jmp    80392f <__umoddi3+0xb3>
  8039be:	66 90                	xchg   %ax,%ax
  8039c0:	39 44 24 04          	cmp    %eax,0x4(%esp)
  8039c4:	72 ea                	jb     8039b0 <__umoddi3+0x134>
  8039c6:	89 d9                	mov    %ebx,%ecx
  8039c8:	e9 62 ff ff ff       	jmp    80392f <__umoddi3+0xb3>
