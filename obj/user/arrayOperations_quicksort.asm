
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
  800163:	68 80 39 80 00       	push   $0x803980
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
  800185:	68 82 39 80 00       	push   $0x803982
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
  8001b3:	68 87 39 80 00       	push   $0x803987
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
  800223:	e8 39 23 00 00       	call   802561 <sys_getenvid>
  800228:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int32 parentenvID = sys_getparentenvid();
  80022b:	e8 63 23 00 00       	call   802593 <sys_getparentenvid>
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
  800252:	68 8b 39 80 00       	push   $0x80398b
  800257:	50                   	push   %eax
  800258:	e8 0c 33 00 00       	call   803569 <ipc_connect>
  80025d:	83 c4 10             	add    $0x10,%esp
  800260:	89 45 e8             	mov    %eax,-0x18(%ebp)
	assert(readyHandle >= 0);
  800263:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  800267:	79 16                	jns    80027f <_main+0x65>
  800269:	68 91 39 80 00       	push   $0x803991
  80026e:	68 a2 39 80 00       	push   $0x8039a2
  800273:	6a 17                	push   $0x17
  800275:	68 b8 39 80 00       	push   $0x8039b8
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
  8002ae:	e8 d2 30 00 00       	call   803385 <ipc_send>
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
  8002cc:	e8 19 31 00 00       	call   8033ea <ipc_receive>
  8002d1:	83 c4 10             	add    $0x10,%esp
  8002d4:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	assert(ret == 0);
  8002d7:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8002db:	74 16                	je     8002f3 <_main+0xd9>
  8002dd:	68 d9 39 80 00       	push   $0x8039d9
  8002e2:	68 a2 39 80 00       	push   $0x8039a2
  8002e7:	6a 28                	push   $0x28
  8002e9:	68 b8 39 80 00       	push   $0x8039b8
  8002ee:	e8 14 06 00 00       	call   800907 <_panic>
#endif

	/*[3] GET SHARED VARs*/
	//Get the cons_mutex ownerID
	int* consMutexOwnerID = sget(parentenvID, "cons_mutex ownerID") ;
  8002f3:	83 ec 08             	sub    $0x8,%esp
  8002f6:	68 e2 39 80 00       	push   $0x8039e2
  8002fb:	ff 75 ec             	pushl  -0x14(%ebp)
  8002fe:	e8 ce 1e 00 00       	call   8021d1 <sget>
  800303:	83 c4 10             	add    $0x10,%esp
  800306:	89 45 e0             	mov    %eax,-0x20(%ebp)
	assert(*consMutexOwnerID == myEnv->env_parent_id);
  800309:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80030c:	8b 10                	mov    (%eax),%edx
  80030e:	a1 20 50 80 00       	mov    0x805020,%eax
  800313:	8b 40 0c             	mov    0xc(%eax),%eax
  800316:	39 c2                	cmp    %eax,%edx
  800318:	74 16                	je     800330 <_main+0x116>
  80031a:	68 f8 39 80 00       	push   $0x8039f8
  80031f:	68 a2 39 80 00       	push   $0x8039a2
  800324:	6a 2e                	push   $0x2e
  800326:	68 b8 39 80 00       	push   $0x8039b8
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
  80033d:	68 22 3a 80 00       	push   $0x803a22
  800342:	50                   	push   %eax
  800343:	e8 21 32 00 00       	call   803569 <ipc_connect>
  800348:	83 c4 10             	add    $0x10,%esp
  80034b:	89 45 dc             	mov    %eax,-0x24(%ebp)
	assert(consMutexHandle >= 0);
  80034e:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800352:	79 16                	jns    80036a <_main+0x150>
  800354:	68 2d 3a 80 00       	push   $0x803a2d
  800359:	68 a2 39 80 00       	push   $0x8039a2
  80035e:	6a 35                	push   $0x35
  800360:	68 b8 39 80 00       	push   $0x8039b8
  800365:	e8 9d 05 00 00       	call   800907 <_panic>
#endif

	//Get the shared array & its size
	int *numOfElements = NULL;
  80036a:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
	int *sharedArray = NULL;
  800371:	c7 45 d4 00 00 00 00 	movl   $0x0,-0x2c(%ebp)
	sharedArray = sget(parentenvID,"arr") ;
  800378:	83 ec 08             	sub    $0x8,%esp
  80037b:	68 42 3a 80 00       	push   $0x803a42
  800380:	ff 75 ec             	pushl  -0x14(%ebp)
  800383:	e8 49 1e 00 00       	call   8021d1 <sget>
  800388:	83 c4 10             	add    $0x10,%esp
  80038b:	89 45 d4             	mov    %eax,-0x2c(%ebp)
	numOfElements = sget(parentenvID,"arrSize") ;
  80038e:	83 ec 08             	sub    $0x8,%esp
  800391:	68 46 3a 80 00       	push   $0x803a46
  800396:	ff 75 ec             	pushl  -0x14(%ebp)
  800399:	e8 33 1e 00 00       	call   8021d1 <sget>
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
  8003b2:	68 4e 3a 80 00       	push   $0x803a4e
  8003b7:	e8 6b 1d 00 00       	call   802127 <smalloc>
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
  80042a:	e8 bb 2f 00 00       	call   8033ea <ipc_receive>
  80042f:	83 c4 10             	add    $0x10,%esp
  800432:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	assert(ret == 0);
  800435:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800439:	74 16                	je     800451 <_main+0x237>
  80043b:	68 d9 39 80 00       	push   $0x8039d9
  800440:	68 a2 39 80 00       	push   $0x8039a2
  800445:	6a 51                	push   $0x51
  800447:	68 b8 39 80 00       	push   $0x8039b8
  80044c:	e8 b6 04 00 00       	call   800907 <_panic>
#endif
	{
		cprintf("Quick sort is Finished!!!!\n") ;
  800451:	83 ec 0c             	sub    $0xc,%esp
  800454:	68 5d 3a 80 00       	push   $0x803a5d
  800459:	e8 77 07 00 00       	call   800bd5 <cprintf>
  80045e:	83 c4 10             	add    $0x10,%esp
		cprintf("will notify the master now...\n");
  800461:	83 ec 0c             	sub    $0xc,%esp
  800464:	68 7c 3a 80 00       	push   $0x803a7c
  800469:	e8 67 07 00 00       	call   800bd5 <cprintf>
  80046e:	83 c4 10             	add    $0x10,%esp
		cprintf("Quick sort says GOOD BYE :)\n") ;
  800471:	83 ec 0c             	sub    $0xc,%esp
  800474:	68 9b 3a 80 00       	push   $0x803a9b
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
  800488:	e8 6d 31 00 00       	call   8035fa <ipc_disconnect>
  80048d:	83 c4 10             	add    $0x10,%esp
	consMutexHandle = ipc_connect(myEnv->env_parent_id, "cons_mutex", MB_SENDER);
  800490:	a1 20 50 80 00       	mov    0x805020,%eax
  800495:	8b 40 0c             	mov    0xc(%eax),%eax
  800498:	83 ec 04             	sub    $0x4,%esp
  80049b:	6a 02                	push   $0x2
  80049d:	68 22 3a 80 00       	push   $0x803a22
  8004a2:	50                   	push   %eax
  8004a3:	e8 c1 30 00 00       	call   803569 <ipc_connect>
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
  8004ca:	e8 b6 2e 00 00       	call   803385 <ipc_send>
  8004cf:	83 c4 10             	add    $0x10,%esp
  8004d2:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	assert(ret == 0);
  8004d5:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8004d9:	74 16                	je     8004f1 <_main+0x2d7>
  8004db:	68 d9 39 80 00       	push   $0x8039d9
  8004e0:	68 a2 39 80 00       	push   $0x8039a2
  8004e5:	6a 62                	push   $0x62
  8004e7:	68 b8 39 80 00       	push   $0x8039b8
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
  800519:	e8 67 2e 00 00       	call   803385 <ipc_send>
  80051e:	83 c4 10             	add    $0x10,%esp
  800521:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	assert(ret == 0);
  800524:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800528:	74 16                	je     800540 <_main+0x326>
  80052a:	68 d9 39 80 00       	push   $0x8039d9
  80052f:	68 a2 39 80 00       	push   $0x8039a2
  800534:	6a 6e                	push   $0x6e
  800536:	68 b8 39 80 00       	push   $0x8039b8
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
  800696:	e8 df 1e 00 00       	call   80257a <sys_getenvindex>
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
  800707:	bb 33 3c 80 00       	mov    $0x803c33,%ebx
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
  80073f:	e8 36 20 00 00       	call   80277a <sys_utilities>
  800744:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800747:	e8 b6 1b 00 00       	call   802302 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80074c:	83 ec 0c             	sub    $0xc,%esp
  80074f:	68 d0 3a 80 00       	push   $0x803ad0
  800754:	e8 7c 04 00 00       	call   800bd5 <cprintf>
  800759:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80075c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80075f:	85 c0                	test   %eax,%eax
  800761:	74 58                	je     8007bb <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800763:	e8 30 20 00 00       	call   802798 <sys_get_optimal_num_faults>
  800768:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80076b:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800771:	bb 97 3c 80 00       	mov    $0x803c97,%ebx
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
  80079e:	e8 d7 1f 00 00       	call   80277a <sys_utilities>
  8007a3:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8007a6:	83 ec 08             	sub    $0x8,%esp
  8007a9:	ff 75 dc             	pushl  -0x24(%ebp)
  8007ac:	68 f8 3a 80 00       	push   $0x803af8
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
  8007d6:	68 1c 3b 80 00       	push   $0x803b1c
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
  800807:	68 48 3b 80 00       	push   $0x803b48
  80080c:	e8 c4 03 00 00       	call   800bd5 <cprintf>
  800811:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800814:	a1 20 50 80 00       	mov    0x805020,%eax
  800819:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  80081f:	83 ec 08             	sub    $0x8,%esp
  800822:	50                   	push   %eax
  800823:	68 a5 3b 80 00       	push   $0x803ba5
  800828:	e8 a8 03 00 00       	call   800bd5 <cprintf>
  80082d:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800830:	83 ec 0c             	sub    $0xc,%esp
  800833:	68 be 3b 80 00       	push   $0x803bbe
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
  800862:	68 da 3b 80 00       	push   $0x803bda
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
  80087b:	68 e9 3b 80 00       	push   $0x803be9
  800880:	e8 50 03 00 00       	call   800bd5 <cprintf>
  800885:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800888:	a1 20 50 80 00       	mov    0x805020,%eax
  80088d:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  800893:	83 ec 08             	sub    $0x8,%esp
  800896:	50                   	push   %eax
  800897:	68 f0 3b 80 00       	push   $0x803bf0
  80089c:	e8 34 03 00 00       	call   800bd5 <cprintf>
  8008a1:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  8008a4:	a1 20 50 80 00       	mov    0x805020,%eax
  8008a9:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  8008af:	83 ec 08             	sub    $0x8,%esp
  8008b2:	50                   	push   %eax
  8008b3:	68 10 3c 80 00       	push   $0x803c10
  8008b8:	e8 18 03 00 00       	call   800bd5 <cprintf>
  8008bd:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8008c0:	83 ec 0c             	sub    $0xc,%esp
  8008c3:	68 d0 3a 80 00       	push   $0x803ad0
  8008c8:	e8 08 03 00 00       	call   800bd5 <cprintf>
  8008cd:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8008d0:	e8 47 1a 00 00       	call   80231c <sys_unlock_cons>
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
  8008ee:	e8 53 1c 00 00       	call   802546 <sys_destroy_env>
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
  8008ff:	e8 a8 1c 00 00       	call   8025ac <sys_exit_env>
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
  800928:	68 fc 3c 80 00       	push   $0x803cfc
  80092d:	e8 a3 02 00 00       	call   800bd5 <cprintf>
  800932:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800935:	a1 04 50 80 00       	mov    0x805004,%eax
  80093a:	83 ec 0c             	sub    $0xc,%esp
  80093d:	ff 75 0c             	pushl  0xc(%ebp)
  800940:	ff 75 08             	pushl  0x8(%ebp)
  800943:	50                   	push   %eax
  800944:	68 04 3d 80 00       	push   $0x803d04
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
  80096a:	68 2c 3d 80 00       	push   $0x803d2c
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
  800999:	68 30 3d 80 00       	push   $0x803d30
  80099e:	6a 26                	push   $0x26
  8009a0:	68 7c 3d 80 00       	push   $0x803d7c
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
  800a6e:	68 88 3d 80 00       	push   $0x803d88
  800a73:	6a 3a                	push   $0x3a
  800a75:	68 7c 3d 80 00       	push   $0x803d7c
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
  800ae1:	68 dc 3d 80 00       	push   $0x803ddc
  800ae6:	6a 44                	push   $0x44
  800ae8:	68 7c 3d 80 00       	push   $0x803d7c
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
  800b40:	e8 79 17 00 00       	call   8022be <sys_cputs>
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
  800bbe:	e8 fb 16 00 00       	call   8022be <sys_cputs>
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
  800c4d:	e8 b0 16 00 00       	call   802302 <sys_lock_cons>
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
  800c6d:	e8 aa 16 00 00       	call   80231c <sys_unlock_cons>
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
  800cb7:	e8 5c 2a 00 00       	call   803718 <__udivdi3>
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
  800d07:	e8 1c 2b 00 00       	call   803828 <__umoddi3>
  800d0c:	83 c4 10             	add    $0x10,%esp
  800d0f:	05 54 40 80 00       	add    $0x804054,%eax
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
  800e62:	8b 04 85 78 40 80 00 	mov    0x804078(,%eax,4),%eax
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
  800f43:	8b 34 9d c0 3e 80 00 	mov    0x803ec0(,%ebx,4),%esi
  800f4a:	85 f6                	test   %esi,%esi
  800f4c:	75 19                	jne    800f67 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800f4e:	53                   	push   %ebx
  800f4f:	68 65 40 80 00       	push   $0x804065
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
  800f68:	68 6e 40 80 00       	push   $0x80406e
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
  800f95:	be 71 40 80 00       	mov    $0x804071,%esi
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
  801ac9:	e8 38 0d 00 00       	call   802806 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801ace:	e8 e2 0b 00 00       	call   8026b5 <sys_get_uheap_strategy>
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
  801cbc:	e8 4c 02 00 00       	call   801f0d <free>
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
  801cdd:	e9 29 02 00 00       	jmp    801f0b <malloc+0x244>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  801ce2:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  801ce9:	77 13                	ja     801cfe <malloc+0x37>
  801ceb:	83 ec 0c             	sub    $0xc,%esp
  801cee:	ff 75 08             	pushl  0x8(%ebp)
  801cf1:	e8 ca 0b 00 00       	call   8028c0 <alloc_block>
  801cf6:	83 c4 10             	add    $0x10,%esp
  801cf9:	e9 0d 02 00 00       	jmp    801f0b <malloc+0x244>
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  801cfe:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  801d05:	76 0a                	jbe    801d11 <malloc+0x4a>
  801d07:	b8 00 00 00 00       	mov    $0x0,%eax
  801d0c:	e9 fa 01 00 00       	jmp    801f0b <malloc+0x244>
	size = ROUNDUP(size, PAGE_SIZE);
  801d11:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  801d18:	8b 55 08             	mov    0x8(%ebp),%edx
  801d1b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801d1e:	01 d0                	add    %edx,%eax
  801d20:	48                   	dec    %eax
  801d21:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801d24:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d27:	ba 00 00 00 00       	mov    $0x0,%edx
  801d2c:	f7 75 ec             	divl   -0x14(%ebp)
  801d2f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d32:	29 d0                	sub    %edx,%eax
  801d34:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 cur, mx = UMAXXING;
  801d37:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801d3e:	a1 08 50 80 00       	mov    0x805008,%eax
  801d43:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801d46:	eb 4b                	jmp    801d93 <malloc+0xcc>
	{
		if(usz[cur] == size){
  801d48:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801d4b:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  801d52:	3b 45 08             	cmp    0x8(%ebp),%eax
  801d55:	75 08                	jne    801d5f <malloc+0x98>
			mx = cur;
  801d57:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801d5a:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  801d5d:	eb 3d                	jmp    801d9c <malloc+0xd5>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  801d5f:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801d66:	74 18                	je     801d80 <malloc+0xb9>
  801d68:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d6b:	8b 14 85 40 51 80 00 	mov    0x805140(,%eax,4),%edx
  801d72:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801d75:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  801d7c:	39 c2                	cmp    %eax,%edx
  801d7e:	73 06                	jae    801d86 <malloc+0xbf>
  801d80:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801d83:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	size = ROUNDUP(size, PAGE_SIZE);
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801d86:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801d89:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801d90:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801d93:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801d9a:	75 ac                	jne    801d48 <malloc+0x81>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  801d9c:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801da3:	0f 84 a3 00 00 00    	je     801e4c <malloc+0x185>
  801da9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801dac:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  801db3:	3b 45 08             	cmp    0x8(%ebp),%eax
  801db6:	0f 86 90 00 00 00    	jbe    801e4c <malloc+0x185>
		uint32 ret = ugetaddr(mx);
  801dbc:	83 ec 0c             	sub    $0xc,%esp
  801dbf:	ff 75 f0             	pushl  -0x10(%ebp)
  801dc2:	e8 51 fd ff ff       	call   801b18 <ugetaddr>
  801dc7:	83 c4 10             	add    $0x10,%esp
  801dca:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  801dcd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801dd0:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  801dd7:	2b 45 08             	sub    0x8(%ebp),%eax
  801dda:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  801ddd:	8b 45 08             	mov    0x8(%ebp),%eax
  801de0:	c1 e8 0c             	shr    $0xc,%eax
  801de3:	89 c2                	mov    %eax,%edx
  801de5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801de8:	01 d0                	add    %edx,%eax
  801dea:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  801ded:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801df0:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801df7:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  801dfa:	83 ec 0c             	sub    $0xc,%esp
  801dfd:	ff 75 f0             	pushl  -0x10(%ebp)
  801e00:	e8 23 fd ff ff       	call   801b28 <uremgap>
  801e05:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801e08:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e0b:	8b 55 08             	mov    0x8(%ebp),%edx
  801e0e:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
		usz[newadd] = newsz;
  801e15:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801e18:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801e1b:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
		uaddgap(prv, newadd);
  801e22:	83 ec 08             	sub    $0x8,%esp
  801e25:	ff 75 dc             	pushl  -0x24(%ebp)
  801e28:	ff 75 d8             	pushl  -0x28(%ebp)
  801e2b:	e8 94 fd ff ff       	call   801bc4 <uaddgap>
  801e30:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  801e33:	83 ec 08             	sub    $0x8,%esp
  801e36:	ff 75 08             	pushl  0x8(%ebp)
  801e39:	ff 75 e4             	pushl  -0x1c(%ebp)
  801e3c:	e8 a9 09 00 00       	call   8027ea <sys_allocate_user_mem>
  801e41:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801e44:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801e47:	e9 bf 00 00 00       	jmp    801f0b <malloc+0x244>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  801e4c:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801e53:	74 51                	je     801ea6 <malloc+0x1df>
  801e55:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e58:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  801e5f:	3b 45 08             	cmp    0x8(%ebp),%eax
  801e62:	75 42                	jne    801ea6 <malloc+0x1df>
		uint32 ret = ugetaddr(mx);
  801e64:	83 ec 0c             	sub    $0xc,%esp
  801e67:	ff 75 f0             	pushl  -0x10(%ebp)
  801e6a:	e8 a9 fc ff ff       	call   801b18 <ugetaddr>
  801e6f:	83 c4 10             	add    $0x10,%esp
  801e72:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  801e75:	83 ec 0c             	sub    $0xc,%esp
  801e78:	ff 75 f0             	pushl  -0x10(%ebp)
  801e7b:	e8 a8 fc ff ff       	call   801b28 <uremgap>
  801e80:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801e83:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e86:	8b 55 08             	mov    0x8(%ebp),%edx
  801e89:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
		sys_allocate_user_mem(ret, size);
  801e90:	83 ec 08             	sub    $0x8,%esp
  801e93:	ff 75 08             	pushl  0x8(%ebp)
  801e96:	ff 75 d4             	pushl  -0x2c(%ebp)
  801e99:	e8 4c 09 00 00       	call   8027ea <sys_allocate_user_mem>
  801e9e:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801ea1:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801ea4:	eb 65                	jmp    801f0b <malloc+0x244>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  801ea6:	a1 4c 50 80 00       	mov    0x80504c,%eax
  801eab:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801eb0:	29 c2                	sub    %eax,%edx
  801eb2:	89 d0                	mov    %edx,%eax
  801eb4:	3b 45 08             	cmp    0x8(%ebp),%eax
  801eb7:	73 07                	jae    801ec0 <malloc+0x1f9>
  801eb9:	b8 00 00 00 00       	mov    $0x0,%eax
  801ebe:	eb 4b                	jmp    801f0b <malloc+0x244>
		uint32 ret = uheapPageAllocBreak;
  801ec0:	a1 4c 50 80 00       	mov    0x80504c,%eax
  801ec5:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  801ec8:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801ecb:	83 ec 0c             	sub    $0xc,%esp
  801ece:	50                   	push   %eax
  801ecf:	e8 25 fc ff ff       	call   801af9 <ugetindex>
  801ed4:	83 c4 10             	add    $0x10,%esp
  801ed7:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  801eda:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801edd:	8b 55 08             	mov    0x8(%ebp),%edx
  801ee0:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
		uheapPageAllocBreak += size;
  801ee7:	8b 15 4c 50 80 00    	mov    0x80504c,%edx
  801eed:	8b 45 08             	mov    0x8(%ebp),%eax
  801ef0:	01 d0                	add    %edx,%eax
  801ef2:	a3 4c 50 80 00       	mov    %eax,0x80504c
		sys_allocate_user_mem(ret, size);
  801ef7:	83 ec 08             	sub    $0x8,%esp
  801efa:	ff 75 08             	pushl  0x8(%ebp)
  801efd:	ff 75 d0             	pushl  -0x30(%ebp)
  801f00:	e8 e5 08 00 00       	call   8027ea <sys_allocate_user_mem>
  801f05:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801f08:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  801f0b:	c9                   	leave  
  801f0c:	c3                   	ret    

00801f0d <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  801f0d:	55                   	push   %ebp
  801f0e:	89 e5                	mov    %esp,%ebp
  801f10:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  801f13:	8b 45 08             	mov    0x8(%ebp),%eax
  801f16:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801f19:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801f1c:	85 c0                	test   %eax,%eax
  801f1e:	0f 89 fd 01 00 00    	jns    802121 <free+0x214>
  801f24:	a1 4c 50 80 00       	mov    0x80504c,%eax
  801f29:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  801f2c:	0f 83 ef 01 00 00    	jae    802121 <free+0x214>
  801f32:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801f36:	0f 84 e5 01 00 00    	je     802121 <free+0x214>
	uint32 index = ugetindex((void*)va);
  801f3c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801f3f:	50                   	push   %eax
  801f40:	e8 b4 fb ff ff       	call   801af9 <ugetindex>
  801f45:	83 c4 04             	add    $0x4,%esp
  801f48:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  801f4b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801f4e:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  801f55:	85 c0                	test   %eax,%eax
  801f57:	74 13                	je     801f6c <free+0x5f>
		free_block(virtual_address);
  801f59:	83 ec 0c             	sub    $0xc,%esp
  801f5c:	ff 75 08             	pushl  0x8(%ebp)
  801f5f:	e8 12 0e 00 00       	call   802d76 <free_block>
  801f64:	83 c4 10             	add    $0x10,%esp
		return;
  801f67:	e9 b9 01 00 00       	jmp    802125 <free+0x218>
	}
	uint32 size = usz[index];
  801f6c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801f6f:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  801f76:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  801f79:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801f7c:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  801f7f:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801f86:	a1 08 50 80 00       	mov    0x805008,%eax
  801f8b:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801f8e:	eb 1b                	jmp    801fab <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  801f90:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f93:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801f96:	73 1e                	jae    801fb6 <free+0xa9>
  801f98:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f9b:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801f9e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801fa1:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801fa8:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801fab:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801fb2:	75 dc                	jne    801f90 <free+0x83>
  801fb4:	eb 01                	jmp    801fb7 <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  801fb6:	90                   	nop
	}
	uaddgap(insertidx, cur);
  801fb7:	83 ec 08             	sub    $0x8,%esp
  801fba:	ff 75 e0             	pushl  -0x20(%ebp)
  801fbd:	ff 75 f0             	pushl  -0x10(%ebp)
  801fc0:	e8 ff fb ff ff       	call   801bc4 <uaddgap>
  801fc5:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  801fc8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801fcb:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801fd2:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  801fd5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801fd8:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801fdf:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  801fe2:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  801fe9:	74 55                	je     802040 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  801feb:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801fee:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  801ff5:	c1 e8 0c             	shr    $0xc,%eax
  801ff8:	89 c2                	mov    %eax,%edx
  801ffa:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ffd:	01 d0                	add    %edx,%eax
  801fff:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  802002:	75 3c                	jne    802040 <free+0x133>
			usz[cur] += usz[nxt];
  802004:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802007:	8b 14 85 40 51 80 00 	mov    0x805140(,%eax,4),%edx
  80200e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802011:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  802018:	01 c2                	add    %eax,%edx
  80201a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80201d:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
			usz[nxt] = 0;
  802024:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802027:	c7 04 85 40 51 80 00 	movl   $0x0,0x805140(,%eax,4)
  80202e:	00 00 00 00 
			uremgap(nxt);
  802032:	83 ec 0c             	sub    $0xc,%esp
  802035:	ff 75 dc             	pushl  -0x24(%ebp)
  802038:	e8 eb fa ff ff       	call   801b28 <uremgap>
  80203d:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  802040:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  802047:	74 5b                	je     8020a4 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  802049:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80204c:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  802053:	c1 e8 0c             	shr    $0xc,%eax
  802056:	89 c2                	mov    %eax,%edx
  802058:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80205b:	01 d0                	add    %edx,%eax
  80205d:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802060:	75 42                	jne    8020a4 <free+0x197>
			usz[prv] += usz[cur];
  802062:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802065:	8b 14 85 40 51 80 00 	mov    0x805140(,%eax,4),%edx
  80206c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80206f:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  802076:	01 c2                	add    %eax,%edx
  802078:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80207b:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
			usz[cur] = 0;
  802082:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802085:	c7 04 85 40 51 80 00 	movl   $0x0,0x805140(,%eax,4)
  80208c:	00 00 00 00 
			uremgap(cur);
  802090:	83 ec 0c             	sub    $0xc,%esp
  802093:	ff 75 e0             	pushl  -0x20(%ebp)
  802096:	e8 8d fa ff ff       	call   801b28 <uremgap>
  80209b:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  80209e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8020a1:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  8020a4:	83 ec 08             	sub    $0x8,%esp
  8020a7:	ff 75 e4             	pushl  -0x1c(%ebp)
  8020aa:	ff 75 ec             	pushl  -0x14(%ebp)
  8020ad:	e8 1c 07 00 00       	call   8027ce <sys_free_user_mem>
  8020b2:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  8020b5:	eb 5c                	jmp    802113 <free+0x206>
		uint32 tmp = ULastGap;
  8020b7:	a1 0c 50 80 00       	mov    0x80500c,%eax
  8020bc:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  8020bf:	83 ec 0c             	sub    $0xc,%esp
  8020c2:	ff 75 d4             	pushl  -0x2c(%ebp)
  8020c5:	e8 4e fa ff ff       	call   801b18 <ugetaddr>
  8020ca:	83 c4 10             	add    $0x10,%esp
  8020cd:	89 c2                	mov    %eax,%edx
  8020cf:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8020d2:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  8020d9:	01 c2                	add    %eax,%edx
  8020db:	a1 4c 50 80 00       	mov    0x80504c,%eax
  8020e0:	39 c2                	cmp    %eax,%edx
  8020e2:	75 40                	jne    802124 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  8020e4:	83 ec 0c             	sub    $0xc,%esp
  8020e7:	ff 75 d4             	pushl  -0x2c(%ebp)
  8020ea:	e8 29 fa ff ff       	call   801b18 <ugetaddr>
  8020ef:	83 c4 10             	add    $0x10,%esp
  8020f2:	a3 4c 50 80 00       	mov    %eax,0x80504c
		uremgap(tmp);
  8020f7:	83 ec 0c             	sub    $0xc,%esp
  8020fa:	ff 75 d4             	pushl  -0x2c(%ebp)
  8020fd:	e8 26 fa ff ff       	call   801b28 <uremgap>
  802102:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  802105:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802108:	c7 04 85 40 51 80 00 	movl   $0x0,0x805140(,%eax,4)
  80210f:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  802113:	a1 0c 50 80 00       	mov    0x80500c,%eax
  802118:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  80211d:	75 98                	jne    8020b7 <free+0x1aa>
  80211f:	eb 04                	jmp    802125 <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  802121:	90                   	nop
  802122:	eb 01                	jmp    802125 <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  802124:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  802125:	c9                   	leave  
  802126:	c3                   	ret    

00802127 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  802127:	55                   	push   %ebp
  802128:	89 e5                	mov    %esp,%ebp
  80212a:	83 ec 38             	sub    $0x38,%esp
  80212d:	8b 45 10             	mov    0x10(%ebp),%eax
  802130:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802133:	e8 82 f9 ff ff       	call   801aba <uheap_init>
	if (size == 0) return NULL ;
  802138:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80213c:	75 0a                	jne    802148 <smalloc+0x21>
  80213e:	b8 00 00 00 00       	mov    $0x0,%eax
  802143:	e9 87 00 00 00       	jmp    8021cf <smalloc+0xa8>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  802148:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  80214f:	8b 55 0c             	mov    0xc(%ebp),%edx
  802152:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802155:	01 d0                	add    %edx,%eax
  802157:	48                   	dec    %eax
  802158:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80215b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80215e:	ba 00 00 00 00       	mov    $0x0,%edx
  802163:	f7 75 f4             	divl   -0xc(%ebp)
  802166:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802169:	29 d0                	sub    %edx,%eax
  80216b:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  80216e:	83 ec 0c             	sub    $0xc,%esp
  802171:	ff 75 ec             	pushl  -0x14(%ebp)
  802174:	e8 4e fb ff ff       	call   801cc7 <malloc>
  802179:	83 c4 10             	add    $0x10,%esp
  80217c:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  80217f:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802183:	75 07                	jne    80218c <smalloc+0x65>
  802185:	b8 00 00 00 00       	mov    $0x0,%eax
  80218a:	eb 43                	jmp    8021cf <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  80218c:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  802190:	ff 75 e8             	pushl  -0x18(%ebp)
  802193:	50                   	push   %eax
  802194:	ff 75 0c             	pushl  0xc(%ebp)
  802197:	ff 75 08             	pushl  0x8(%ebp)
  80219a:	e8 eb 02 00 00       	call   80248a <sys_create_shared_object>
  80219f:	83 c4 10             	add    $0x10,%esp
  8021a2:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  8021a5:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  8021a9:	74 0c                	je     8021b7 <smalloc+0x90>
  8021ab:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  8021af:	74 06                	je     8021b7 <smalloc+0x90>
  8021b1:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  8021b5:	75 15                	jne    8021cc <smalloc+0xa5>
		free(va);
  8021b7:	83 ec 0c             	sub    $0xc,%esp
  8021ba:	ff 75 e8             	pushl  -0x18(%ebp)
  8021bd:	e8 4b fd ff ff       	call   801f0d <free>
  8021c2:	83 c4 10             	add    $0x10,%esp
		return NULL;
  8021c5:	b8 00 00 00 00       	mov    $0x0,%eax
  8021ca:	eb 03                	jmp    8021cf <smalloc+0xa8>
	}
	return va;
  8021cc:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  8021cf:	c9                   	leave  
  8021d0:	c3                   	ret    

008021d1 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  8021d1:	55                   	push   %ebp
  8021d2:	89 e5                	mov    %esp,%ebp
  8021d4:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8021d7:	e8 de f8 ff ff       	call   801aba <uheap_init>
	//==============================================================
	int size = 0;
  8021dc:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  8021e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8021e6:	83 ec 04             	sub    $0x4,%esp
  8021e9:	8d 55 e0             	lea    -0x20(%ebp),%edx
  8021ec:	52                   	push   %edx
  8021ed:	ff 75 0c             	pushl  0xc(%ebp)
  8021f0:	50                   	push   %eax
  8021f1:	e8 be 02 00 00       	call   8024b4 <sys_get_share_info>
  8021f6:	83 c4 10             	add    $0x10,%esp
  8021f9:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  8021fc:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  802200:	75 07                	jne    802209 <sget+0x38>
  802202:	b8 00 00 00 00       	mov    $0x0,%eax
  802207:	eb 6b                	jmp    802274 <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  802209:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  802210:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802213:	89 c2                	mov    %eax,%edx
  802215:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802218:	01 d0                	add    %edx,%eax
  80221a:	48                   	dec    %eax
  80221b:	89 45 ec             	mov    %eax,-0x14(%ebp)
  80221e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802221:	ba 00 00 00 00       	mov    $0x0,%edx
  802226:	f7 75 f0             	divl   -0x10(%ebp)
  802229:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80222c:	29 d0                	sub    %edx,%eax
  80222e:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  802231:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802234:	83 ec 0c             	sub    $0xc,%esp
  802237:	50                   	push   %eax
  802238:	e8 8a fa ff ff       	call   801cc7 <malloc>
  80223d:	83 c4 10             	add    $0x10,%esp
  802240:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  802243:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802247:	75 07                	jne    802250 <sget+0x7f>
  802249:	b8 00 00 00 00       	mov    $0x0,%eax
  80224e:	eb 24                	jmp    802274 <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  802250:	83 ec 08             	sub    $0x8,%esp
  802253:	ff 75 e8             	pushl  -0x18(%ebp)
  802256:	ff 75 f4             	pushl  -0xc(%ebp)
  802259:	e8 74 02 00 00       	call   8024d2 <sys_get_shared_object>
  80225e:	83 c4 10             	add    $0x10,%esp
  802261:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  802264:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802268:	75 05                	jne    80226f <sget+0x9e>
  80226a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80226d:	eb 05                	jmp    802274 <sget+0xa3>
	else return NULL;
  80226f:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802274:	c9                   	leave  
  802275:	c3                   	ret    

00802276 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  802276:	55                   	push   %ebp
  802277:	89 e5                	mov    %esp,%ebp
  802279:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  80227c:	83 ec 04             	sub    $0x4,%esp
  80227f:	68 e8 41 80 00       	push   $0x8041e8
  802284:	68 0f 01 00 00       	push   $0x10f
  802289:	68 0c 42 80 00       	push   $0x80420c
  80228e:	e8 74 e6 ff ff       	call   800907 <_panic>

00802293 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  802293:	55                   	push   %ebp
  802294:	89 e5                	mov    %esp,%ebp
  802296:	57                   	push   %edi
  802297:	56                   	push   %esi
  802298:	53                   	push   %ebx
  802299:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  80229c:	8b 45 08             	mov    0x8(%ebp),%eax
  80229f:	8b 55 0c             	mov    0xc(%ebp),%edx
  8022a2:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8022a5:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8022a8:	8b 7d 18             	mov    0x18(%ebp),%edi
  8022ab:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8022ae:	cd 30                	int    $0x30
  8022b0:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8022b3:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8022b6:	83 c4 10             	add    $0x10,%esp
  8022b9:	5b                   	pop    %ebx
  8022ba:	5e                   	pop    %esi
  8022bb:	5f                   	pop    %edi
  8022bc:	5d                   	pop    %ebp
  8022bd:	c3                   	ret    

008022be <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  8022be:	55                   	push   %ebp
  8022bf:	89 e5                	mov    %esp,%ebp
  8022c1:	83 ec 04             	sub    $0x4,%esp
  8022c4:	8b 45 10             	mov    0x10(%ebp),%eax
  8022c7:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  8022ca:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8022cd:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8022d1:	8b 45 08             	mov    0x8(%ebp),%eax
  8022d4:	6a 00                	push   $0x0
  8022d6:	51                   	push   %ecx
  8022d7:	52                   	push   %edx
  8022d8:	ff 75 0c             	pushl  0xc(%ebp)
  8022db:	50                   	push   %eax
  8022dc:	6a 00                	push   $0x0
  8022de:	e8 b0 ff ff ff       	call   802293 <syscall>
  8022e3:	83 c4 18             	add    $0x18,%esp
}
  8022e6:	90                   	nop
  8022e7:	c9                   	leave  
  8022e8:	c3                   	ret    

008022e9 <sys_cgetc>:

int
sys_cgetc(void)
{
  8022e9:	55                   	push   %ebp
  8022ea:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8022ec:	6a 00                	push   $0x0
  8022ee:	6a 00                	push   $0x0
  8022f0:	6a 00                	push   $0x0
  8022f2:	6a 00                	push   $0x0
  8022f4:	6a 00                	push   $0x0
  8022f6:	6a 02                	push   $0x2
  8022f8:	e8 96 ff ff ff       	call   802293 <syscall>
  8022fd:	83 c4 18             	add    $0x18,%esp
}
  802300:	c9                   	leave  
  802301:	c3                   	ret    

00802302 <sys_lock_cons>:

void sys_lock_cons(void)
{
  802302:	55                   	push   %ebp
  802303:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  802305:	6a 00                	push   $0x0
  802307:	6a 00                	push   $0x0
  802309:	6a 00                	push   $0x0
  80230b:	6a 00                	push   $0x0
  80230d:	6a 00                	push   $0x0
  80230f:	6a 03                	push   $0x3
  802311:	e8 7d ff ff ff       	call   802293 <syscall>
  802316:	83 c4 18             	add    $0x18,%esp
}
  802319:	90                   	nop
  80231a:	c9                   	leave  
  80231b:	c3                   	ret    

0080231c <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  80231c:	55                   	push   %ebp
  80231d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  80231f:	6a 00                	push   $0x0
  802321:	6a 00                	push   $0x0
  802323:	6a 00                	push   $0x0
  802325:	6a 00                	push   $0x0
  802327:	6a 00                	push   $0x0
  802329:	6a 04                	push   $0x4
  80232b:	e8 63 ff ff ff       	call   802293 <syscall>
  802330:	83 c4 18             	add    $0x18,%esp
}
  802333:	90                   	nop
  802334:	c9                   	leave  
  802335:	c3                   	ret    

00802336 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  802336:	55                   	push   %ebp
  802337:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  802339:	8b 55 0c             	mov    0xc(%ebp),%edx
  80233c:	8b 45 08             	mov    0x8(%ebp),%eax
  80233f:	6a 00                	push   $0x0
  802341:	6a 00                	push   $0x0
  802343:	6a 00                	push   $0x0
  802345:	52                   	push   %edx
  802346:	50                   	push   %eax
  802347:	6a 08                	push   $0x8
  802349:	e8 45 ff ff ff       	call   802293 <syscall>
  80234e:	83 c4 18             	add    $0x18,%esp
}
  802351:	c9                   	leave  
  802352:	c3                   	ret    

00802353 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  802353:	55                   	push   %ebp
  802354:	89 e5                	mov    %esp,%ebp
  802356:	56                   	push   %esi
  802357:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  802358:	8b 75 18             	mov    0x18(%ebp),%esi
  80235b:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80235e:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802361:	8b 55 0c             	mov    0xc(%ebp),%edx
  802364:	8b 45 08             	mov    0x8(%ebp),%eax
  802367:	56                   	push   %esi
  802368:	53                   	push   %ebx
  802369:	51                   	push   %ecx
  80236a:	52                   	push   %edx
  80236b:	50                   	push   %eax
  80236c:	6a 09                	push   $0x9
  80236e:	e8 20 ff ff ff       	call   802293 <syscall>
  802373:	83 c4 18             	add    $0x18,%esp
}
  802376:	8d 65 f8             	lea    -0x8(%ebp),%esp
  802379:	5b                   	pop    %ebx
  80237a:	5e                   	pop    %esi
  80237b:	5d                   	pop    %ebp
  80237c:	c3                   	ret    

0080237d <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  80237d:	55                   	push   %ebp
  80237e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  802380:	6a 00                	push   $0x0
  802382:	6a 00                	push   $0x0
  802384:	6a 00                	push   $0x0
  802386:	6a 00                	push   $0x0
  802388:	ff 75 08             	pushl  0x8(%ebp)
  80238b:	6a 0a                	push   $0xa
  80238d:	e8 01 ff ff ff       	call   802293 <syscall>
  802392:	83 c4 18             	add    $0x18,%esp
}
  802395:	c9                   	leave  
  802396:	c3                   	ret    

00802397 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  802397:	55                   	push   %ebp
  802398:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  80239a:	6a 00                	push   $0x0
  80239c:	6a 00                	push   $0x0
  80239e:	6a 00                	push   $0x0
  8023a0:	ff 75 0c             	pushl  0xc(%ebp)
  8023a3:	ff 75 08             	pushl  0x8(%ebp)
  8023a6:	6a 0b                	push   $0xb
  8023a8:	e8 e6 fe ff ff       	call   802293 <syscall>
  8023ad:	83 c4 18             	add    $0x18,%esp
}
  8023b0:	c9                   	leave  
  8023b1:	c3                   	ret    

008023b2 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8023b2:	55                   	push   %ebp
  8023b3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8023b5:	6a 00                	push   $0x0
  8023b7:	6a 00                	push   $0x0
  8023b9:	6a 00                	push   $0x0
  8023bb:	6a 00                	push   $0x0
  8023bd:	6a 00                	push   $0x0
  8023bf:	6a 0c                	push   $0xc
  8023c1:	e8 cd fe ff ff       	call   802293 <syscall>
  8023c6:	83 c4 18             	add    $0x18,%esp
}
  8023c9:	c9                   	leave  
  8023ca:	c3                   	ret    

008023cb <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8023cb:	55                   	push   %ebp
  8023cc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8023ce:	6a 00                	push   $0x0
  8023d0:	6a 00                	push   $0x0
  8023d2:	6a 00                	push   $0x0
  8023d4:	6a 00                	push   $0x0
  8023d6:	6a 00                	push   $0x0
  8023d8:	6a 0d                	push   $0xd
  8023da:	e8 b4 fe ff ff       	call   802293 <syscall>
  8023df:	83 c4 18             	add    $0x18,%esp
}
  8023e2:	c9                   	leave  
  8023e3:	c3                   	ret    

008023e4 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  8023e4:	55                   	push   %ebp
  8023e5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  8023e7:	6a 00                	push   $0x0
  8023e9:	6a 00                	push   $0x0
  8023eb:	6a 00                	push   $0x0
  8023ed:	6a 00                	push   $0x0
  8023ef:	6a 00                	push   $0x0
  8023f1:	6a 0e                	push   $0xe
  8023f3:	e8 9b fe ff ff       	call   802293 <syscall>
  8023f8:	83 c4 18             	add    $0x18,%esp
}
  8023fb:	c9                   	leave  
  8023fc:	c3                   	ret    

008023fd <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8023fd:	55                   	push   %ebp
  8023fe:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  802400:	6a 00                	push   $0x0
  802402:	6a 00                	push   $0x0
  802404:	6a 00                	push   $0x0
  802406:	6a 00                	push   $0x0
  802408:	6a 00                	push   $0x0
  80240a:	6a 0f                	push   $0xf
  80240c:	e8 82 fe ff ff       	call   802293 <syscall>
  802411:	83 c4 18             	add    $0x18,%esp
}
  802414:	c9                   	leave  
  802415:	c3                   	ret    

00802416 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  802416:	55                   	push   %ebp
  802417:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  802419:	6a 00                	push   $0x0
  80241b:	6a 00                	push   $0x0
  80241d:	6a 00                	push   $0x0
  80241f:	6a 00                	push   $0x0
  802421:	ff 75 08             	pushl  0x8(%ebp)
  802424:	6a 10                	push   $0x10
  802426:	e8 68 fe ff ff       	call   802293 <syscall>
  80242b:	83 c4 18             	add    $0x18,%esp
}
  80242e:	c9                   	leave  
  80242f:	c3                   	ret    

00802430 <sys_scarce_memory>:

void sys_scarce_memory()
{
  802430:	55                   	push   %ebp
  802431:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  802433:	6a 00                	push   $0x0
  802435:	6a 00                	push   $0x0
  802437:	6a 00                	push   $0x0
  802439:	6a 00                	push   $0x0
  80243b:	6a 00                	push   $0x0
  80243d:	6a 11                	push   $0x11
  80243f:	e8 4f fe ff ff       	call   802293 <syscall>
  802444:	83 c4 18             	add    $0x18,%esp
}
  802447:	90                   	nop
  802448:	c9                   	leave  
  802449:	c3                   	ret    

0080244a <sys_cputc>:

void
sys_cputc(const char c)
{
  80244a:	55                   	push   %ebp
  80244b:	89 e5                	mov    %esp,%ebp
  80244d:	83 ec 04             	sub    $0x4,%esp
  802450:	8b 45 08             	mov    0x8(%ebp),%eax
  802453:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  802456:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80245a:	6a 00                	push   $0x0
  80245c:	6a 00                	push   $0x0
  80245e:	6a 00                	push   $0x0
  802460:	6a 00                	push   $0x0
  802462:	50                   	push   %eax
  802463:	6a 01                	push   $0x1
  802465:	e8 29 fe ff ff       	call   802293 <syscall>
  80246a:	83 c4 18             	add    $0x18,%esp
}
  80246d:	90                   	nop
  80246e:	c9                   	leave  
  80246f:	c3                   	ret    

00802470 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  802470:	55                   	push   %ebp
  802471:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  802473:	6a 00                	push   $0x0
  802475:	6a 00                	push   $0x0
  802477:	6a 00                	push   $0x0
  802479:	6a 00                	push   $0x0
  80247b:	6a 00                	push   $0x0
  80247d:	6a 14                	push   $0x14
  80247f:	e8 0f fe ff ff       	call   802293 <syscall>
  802484:	83 c4 18             	add    $0x18,%esp
}
  802487:	90                   	nop
  802488:	c9                   	leave  
  802489:	c3                   	ret    

0080248a <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  80248a:	55                   	push   %ebp
  80248b:	89 e5                	mov    %esp,%ebp
  80248d:	83 ec 04             	sub    $0x4,%esp
  802490:	8b 45 10             	mov    0x10(%ebp),%eax
  802493:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  802496:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802499:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80249d:	8b 45 08             	mov    0x8(%ebp),%eax
  8024a0:	6a 00                	push   $0x0
  8024a2:	51                   	push   %ecx
  8024a3:	52                   	push   %edx
  8024a4:	ff 75 0c             	pushl  0xc(%ebp)
  8024a7:	50                   	push   %eax
  8024a8:	6a 15                	push   $0x15
  8024aa:	e8 e4 fd ff ff       	call   802293 <syscall>
  8024af:	83 c4 18             	add    $0x18,%esp
}
  8024b2:	c9                   	leave  
  8024b3:	c3                   	ret    

008024b4 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8024b4:	55                   	push   %ebp
  8024b5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8024b7:	8b 55 10             	mov    0x10(%ebp),%edx
  8024ba:	8b 45 0c             	mov    0xc(%ebp),%eax
  8024bd:	6a 00                	push   $0x0
  8024bf:	6a 00                	push   $0x0
  8024c1:	52                   	push   %edx
  8024c2:	50                   	push   %eax
  8024c3:	ff 75 08             	pushl  0x8(%ebp)
  8024c6:	6a 16                	push   $0x16
  8024c8:	e8 c6 fd ff ff       	call   802293 <syscall>
  8024cd:	83 c4 18             	add    $0x18,%esp
}
  8024d0:	c9                   	leave  
  8024d1:	c3                   	ret    

008024d2 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8024d2:	55                   	push   %ebp
  8024d3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8024d5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8024d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8024db:	6a 00                	push   $0x0
  8024dd:	6a 00                	push   $0x0
  8024df:	6a 00                	push   $0x0
  8024e1:	52                   	push   %edx
  8024e2:	50                   	push   %eax
  8024e3:	6a 17                	push   $0x17
  8024e5:	e8 a9 fd ff ff       	call   802293 <syscall>
  8024ea:	83 c4 18             	add    $0x18,%esp
}
  8024ed:	c9                   	leave  
  8024ee:	c3                   	ret    

008024ef <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  8024ef:	55                   	push   %ebp
  8024f0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8024f2:	8b 55 0c             	mov    0xc(%ebp),%edx
  8024f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8024f8:	6a 00                	push   $0x0
  8024fa:	6a 00                	push   $0x0
  8024fc:	6a 00                	push   $0x0
  8024fe:	52                   	push   %edx
  8024ff:	50                   	push   %eax
  802500:	6a 18                	push   $0x18
  802502:	e8 8c fd ff ff       	call   802293 <syscall>
  802507:	83 c4 18             	add    $0x18,%esp
}
  80250a:	c9                   	leave  
  80250b:	c3                   	ret    

0080250c <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  80250c:	55                   	push   %ebp
  80250d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  80250f:	8b 45 08             	mov    0x8(%ebp),%eax
  802512:	6a 00                	push   $0x0
  802514:	ff 75 14             	pushl  0x14(%ebp)
  802517:	ff 75 10             	pushl  0x10(%ebp)
  80251a:	ff 75 0c             	pushl  0xc(%ebp)
  80251d:	50                   	push   %eax
  80251e:	6a 19                	push   $0x19
  802520:	e8 6e fd ff ff       	call   802293 <syscall>
  802525:	83 c4 18             	add    $0x18,%esp
}
  802528:	c9                   	leave  
  802529:	c3                   	ret    

0080252a <sys_run_env>:

void sys_run_env(int32 envId)
{
  80252a:	55                   	push   %ebp
  80252b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  80252d:	8b 45 08             	mov    0x8(%ebp),%eax
  802530:	6a 00                	push   $0x0
  802532:	6a 00                	push   $0x0
  802534:	6a 00                	push   $0x0
  802536:	6a 00                	push   $0x0
  802538:	50                   	push   %eax
  802539:	6a 1a                	push   $0x1a
  80253b:	e8 53 fd ff ff       	call   802293 <syscall>
  802540:	83 c4 18             	add    $0x18,%esp
}
  802543:	90                   	nop
  802544:	c9                   	leave  
  802545:	c3                   	ret    

00802546 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  802546:	55                   	push   %ebp
  802547:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  802549:	8b 45 08             	mov    0x8(%ebp),%eax
  80254c:	6a 00                	push   $0x0
  80254e:	6a 00                	push   $0x0
  802550:	6a 00                	push   $0x0
  802552:	6a 00                	push   $0x0
  802554:	50                   	push   %eax
  802555:	6a 1b                	push   $0x1b
  802557:	e8 37 fd ff ff       	call   802293 <syscall>
  80255c:	83 c4 18             	add    $0x18,%esp
}
  80255f:	c9                   	leave  
  802560:	c3                   	ret    

00802561 <sys_getenvid>:

int32 sys_getenvid(void)
{
  802561:	55                   	push   %ebp
  802562:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  802564:	6a 00                	push   $0x0
  802566:	6a 00                	push   $0x0
  802568:	6a 00                	push   $0x0
  80256a:	6a 00                	push   $0x0
  80256c:	6a 00                	push   $0x0
  80256e:	6a 05                	push   $0x5
  802570:	e8 1e fd ff ff       	call   802293 <syscall>
  802575:	83 c4 18             	add    $0x18,%esp
}
  802578:	c9                   	leave  
  802579:	c3                   	ret    

0080257a <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  80257a:	55                   	push   %ebp
  80257b:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  80257d:	6a 00                	push   $0x0
  80257f:	6a 00                	push   $0x0
  802581:	6a 00                	push   $0x0
  802583:	6a 00                	push   $0x0
  802585:	6a 00                	push   $0x0
  802587:	6a 06                	push   $0x6
  802589:	e8 05 fd ff ff       	call   802293 <syscall>
  80258e:	83 c4 18             	add    $0x18,%esp
}
  802591:	c9                   	leave  
  802592:	c3                   	ret    

00802593 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  802593:	55                   	push   %ebp
  802594:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  802596:	6a 00                	push   $0x0
  802598:	6a 00                	push   $0x0
  80259a:	6a 00                	push   $0x0
  80259c:	6a 00                	push   $0x0
  80259e:	6a 00                	push   $0x0
  8025a0:	6a 07                	push   $0x7
  8025a2:	e8 ec fc ff ff       	call   802293 <syscall>
  8025a7:	83 c4 18             	add    $0x18,%esp
}
  8025aa:	c9                   	leave  
  8025ab:	c3                   	ret    

008025ac <sys_exit_env>:


void sys_exit_env(void)
{
  8025ac:	55                   	push   %ebp
  8025ad:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8025af:	6a 00                	push   $0x0
  8025b1:	6a 00                	push   $0x0
  8025b3:	6a 00                	push   $0x0
  8025b5:	6a 00                	push   $0x0
  8025b7:	6a 00                	push   $0x0
  8025b9:	6a 1c                	push   $0x1c
  8025bb:	e8 d3 fc ff ff       	call   802293 <syscall>
  8025c0:	83 c4 18             	add    $0x18,%esp
}
  8025c3:	90                   	nop
  8025c4:	c9                   	leave  
  8025c5:	c3                   	ret    

008025c6 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8025c6:	55                   	push   %ebp
  8025c7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8025c9:	6a 00                	push   $0x0
  8025cb:	6a 00                	push   $0x0
  8025cd:	ff 75 10             	pushl  0x10(%ebp)
  8025d0:	ff 75 0c             	pushl  0xc(%ebp)
  8025d3:	ff 75 08             	pushl  0x8(%ebp)
  8025d6:	6a 13                	push   $0x13
  8025d8:	e8 b6 fc ff ff       	call   802293 <syscall>
  8025dd:	83 c4 18             	add    $0x18,%esp
	return ;
  8025e0:	90                   	nop
}
  8025e1:	c9                   	leave  
  8025e2:	c3                   	ret    

008025e3 <sys_rcr2>:
uint32 sys_rcr2()
{
  8025e3:	55                   	push   %ebp
  8025e4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8025e6:	6a 00                	push   $0x0
  8025e8:	6a 00                	push   $0x0
  8025ea:	6a 00                	push   $0x0
  8025ec:	6a 00                	push   $0x0
  8025ee:	6a 00                	push   $0x0
  8025f0:	6a 1e                	push   $0x1e
  8025f2:	e8 9c fc ff ff       	call   802293 <syscall>
  8025f7:	83 c4 18             	add    $0x18,%esp
}
  8025fa:	c9                   	leave  
  8025fb:	c3                   	ret    

008025fc <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8025fc:	55                   	push   %ebp
  8025fd:	89 e5                	mov    %esp,%ebp
  8025ff:	83 ec 04             	sub    $0x4,%esp
  802602:	8b 45 08             	mov    0x8(%ebp),%eax
  802605:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  802608:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  80260c:	6a 00                	push   $0x0
  80260e:	6a 00                	push   $0x0
  802610:	6a 00                	push   $0x0
  802612:	6a 00                	push   $0x0
  802614:	50                   	push   %eax
  802615:	6a 1f                	push   $0x1f
  802617:	e8 77 fc ff ff       	call   802293 <syscall>
  80261c:	83 c4 18             	add    $0x18,%esp
	return ;
  80261f:	90                   	nop
}
  802620:	c9                   	leave  
  802621:	c3                   	ret    

00802622 <rsttst>:
void rsttst()
{
  802622:	55                   	push   %ebp
  802623:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  802625:	6a 00                	push   $0x0
  802627:	6a 00                	push   $0x0
  802629:	6a 00                	push   $0x0
  80262b:	6a 00                	push   $0x0
  80262d:	6a 00                	push   $0x0
  80262f:	6a 21                	push   $0x21
  802631:	e8 5d fc ff ff       	call   802293 <syscall>
  802636:	83 c4 18             	add    $0x18,%esp
	return ;
  802639:	90                   	nop
}
  80263a:	c9                   	leave  
  80263b:	c3                   	ret    

0080263c <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  80263c:	55                   	push   %ebp
  80263d:	89 e5                	mov    %esp,%ebp
  80263f:	83 ec 04             	sub    $0x4,%esp
  802642:	8b 45 14             	mov    0x14(%ebp),%eax
  802645:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  802648:	8b 55 18             	mov    0x18(%ebp),%edx
  80264b:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80264f:	52                   	push   %edx
  802650:	50                   	push   %eax
  802651:	ff 75 10             	pushl  0x10(%ebp)
  802654:	ff 75 0c             	pushl  0xc(%ebp)
  802657:	ff 75 08             	pushl  0x8(%ebp)
  80265a:	6a 20                	push   $0x20
  80265c:	e8 32 fc ff ff       	call   802293 <syscall>
  802661:	83 c4 18             	add    $0x18,%esp
	return ;
  802664:	90                   	nop
}
  802665:	c9                   	leave  
  802666:	c3                   	ret    

00802667 <chktst>:
void chktst(uint32 n)
{
  802667:	55                   	push   %ebp
  802668:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  80266a:	6a 00                	push   $0x0
  80266c:	6a 00                	push   $0x0
  80266e:	6a 00                	push   $0x0
  802670:	6a 00                	push   $0x0
  802672:	ff 75 08             	pushl  0x8(%ebp)
  802675:	6a 22                	push   $0x22
  802677:	e8 17 fc ff ff       	call   802293 <syscall>
  80267c:	83 c4 18             	add    $0x18,%esp
	return ;
  80267f:	90                   	nop
}
  802680:	c9                   	leave  
  802681:	c3                   	ret    

00802682 <inctst>:

void inctst()
{
  802682:	55                   	push   %ebp
  802683:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  802685:	6a 00                	push   $0x0
  802687:	6a 00                	push   $0x0
  802689:	6a 00                	push   $0x0
  80268b:	6a 00                	push   $0x0
  80268d:	6a 00                	push   $0x0
  80268f:	6a 23                	push   $0x23
  802691:	e8 fd fb ff ff       	call   802293 <syscall>
  802696:	83 c4 18             	add    $0x18,%esp
	return ;
  802699:	90                   	nop
}
  80269a:	c9                   	leave  
  80269b:	c3                   	ret    

0080269c <gettst>:
uint32 gettst()
{
  80269c:	55                   	push   %ebp
  80269d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  80269f:	6a 00                	push   $0x0
  8026a1:	6a 00                	push   $0x0
  8026a3:	6a 00                	push   $0x0
  8026a5:	6a 00                	push   $0x0
  8026a7:	6a 00                	push   $0x0
  8026a9:	6a 24                	push   $0x24
  8026ab:	e8 e3 fb ff ff       	call   802293 <syscall>
  8026b0:	83 c4 18             	add    $0x18,%esp
}
  8026b3:	c9                   	leave  
  8026b4:	c3                   	ret    

008026b5 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  8026b5:	55                   	push   %ebp
  8026b6:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  8026b8:	6a 00                	push   $0x0
  8026ba:	6a 00                	push   $0x0
  8026bc:	6a 00                	push   $0x0
  8026be:	6a 00                	push   $0x0
  8026c0:	6a 00                	push   $0x0
  8026c2:	6a 25                	push   $0x25
  8026c4:	e8 ca fb ff ff       	call   802293 <syscall>
  8026c9:	83 c4 18             	add    $0x18,%esp
  8026cc:	a3 48 50 80 00       	mov    %eax,0x805048
	return uheapPlaceStrategy ;
  8026d1:	a1 48 50 80 00       	mov    0x805048,%eax
}
  8026d6:	c9                   	leave  
  8026d7:	c3                   	ret    

008026d8 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  8026d8:	55                   	push   %ebp
  8026d9:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8026db:	8b 45 08             	mov    0x8(%ebp),%eax
  8026de:	a3 48 50 80 00       	mov    %eax,0x805048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8026e3:	6a 00                	push   $0x0
  8026e5:	6a 00                	push   $0x0
  8026e7:	6a 00                	push   $0x0
  8026e9:	6a 00                	push   $0x0
  8026eb:	ff 75 08             	pushl  0x8(%ebp)
  8026ee:	6a 26                	push   $0x26
  8026f0:	e8 9e fb ff ff       	call   802293 <syscall>
  8026f5:	83 c4 18             	add    $0x18,%esp
	return ;
  8026f8:	90                   	nop
}
  8026f9:	c9                   	leave  
  8026fa:	c3                   	ret    

008026fb <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8026fb:	55                   	push   %ebp
  8026fc:	89 e5                	mov    %esp,%ebp
  8026fe:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8026ff:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802702:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802705:	8b 55 0c             	mov    0xc(%ebp),%edx
  802708:	8b 45 08             	mov    0x8(%ebp),%eax
  80270b:	6a 00                	push   $0x0
  80270d:	53                   	push   %ebx
  80270e:	51                   	push   %ecx
  80270f:	52                   	push   %edx
  802710:	50                   	push   %eax
  802711:	6a 27                	push   $0x27
  802713:	e8 7b fb ff ff       	call   802293 <syscall>
  802718:	83 c4 18             	add    $0x18,%esp
}
  80271b:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80271e:	c9                   	leave  
  80271f:	c3                   	ret    

00802720 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  802720:	55                   	push   %ebp
  802721:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  802723:	8b 55 0c             	mov    0xc(%ebp),%edx
  802726:	8b 45 08             	mov    0x8(%ebp),%eax
  802729:	6a 00                	push   $0x0
  80272b:	6a 00                	push   $0x0
  80272d:	6a 00                	push   $0x0
  80272f:	52                   	push   %edx
  802730:	50                   	push   %eax
  802731:	6a 28                	push   $0x28
  802733:	e8 5b fb ff ff       	call   802293 <syscall>
  802738:	83 c4 18             	add    $0x18,%esp
}
  80273b:	c9                   	leave  
  80273c:	c3                   	ret    

0080273d <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  80273d:	55                   	push   %ebp
  80273e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  802740:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802743:	8b 55 0c             	mov    0xc(%ebp),%edx
  802746:	8b 45 08             	mov    0x8(%ebp),%eax
  802749:	6a 00                	push   $0x0
  80274b:	51                   	push   %ecx
  80274c:	ff 75 10             	pushl  0x10(%ebp)
  80274f:	52                   	push   %edx
  802750:	50                   	push   %eax
  802751:	6a 29                	push   $0x29
  802753:	e8 3b fb ff ff       	call   802293 <syscall>
  802758:	83 c4 18             	add    $0x18,%esp
}
  80275b:	c9                   	leave  
  80275c:	c3                   	ret    

0080275d <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  80275d:	55                   	push   %ebp
  80275e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  802760:	6a 00                	push   $0x0
  802762:	6a 00                	push   $0x0
  802764:	ff 75 10             	pushl  0x10(%ebp)
  802767:	ff 75 0c             	pushl  0xc(%ebp)
  80276a:	ff 75 08             	pushl  0x8(%ebp)
  80276d:	6a 12                	push   $0x12
  80276f:	e8 1f fb ff ff       	call   802293 <syscall>
  802774:	83 c4 18             	add    $0x18,%esp
	return ;
  802777:	90                   	nop
}
  802778:	c9                   	leave  
  802779:	c3                   	ret    

0080277a <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  80277a:	55                   	push   %ebp
  80277b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  80277d:	8b 55 0c             	mov    0xc(%ebp),%edx
  802780:	8b 45 08             	mov    0x8(%ebp),%eax
  802783:	6a 00                	push   $0x0
  802785:	6a 00                	push   $0x0
  802787:	6a 00                	push   $0x0
  802789:	52                   	push   %edx
  80278a:	50                   	push   %eax
  80278b:	6a 2a                	push   $0x2a
  80278d:	e8 01 fb ff ff       	call   802293 <syscall>
  802792:	83 c4 18             	add    $0x18,%esp
	return;
  802795:	90                   	nop
}
  802796:	c9                   	leave  
  802797:	c3                   	ret    

00802798 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802798:	55                   	push   %ebp
  802799:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  80279b:	6a 00                	push   $0x0
  80279d:	6a 00                	push   $0x0
  80279f:	6a 00                	push   $0x0
  8027a1:	6a 00                	push   $0x0
  8027a3:	6a 00                	push   $0x0
  8027a5:	6a 2b                	push   $0x2b
  8027a7:	e8 e7 fa ff ff       	call   802293 <syscall>
  8027ac:	83 c4 18             	add    $0x18,%esp
}
  8027af:	c9                   	leave  
  8027b0:	c3                   	ret    

008027b1 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  8027b1:	55                   	push   %ebp
  8027b2:	89 e5                	mov    %esp,%ebp
  8027b4:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  8027b7:	83 ec 04             	sub    $0x4,%esp
  8027ba:	68 18 42 80 00       	push   $0x804218
  8027bf:	68 0a 01 00 00       	push   $0x10a
  8027c4:	68 28 42 80 00       	push   $0x804228
  8027c9:	e8 39 e1 ff ff       	call   800907 <_panic>

008027ce <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  8027ce:	55                   	push   %ebp
  8027cf:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  8027d1:	6a 00                	push   $0x0
  8027d3:	6a 00                	push   $0x0
  8027d5:	6a 00                	push   $0x0
  8027d7:	ff 75 0c             	pushl  0xc(%ebp)
  8027da:	ff 75 08             	pushl  0x8(%ebp)
  8027dd:	6a 33                	push   $0x33
  8027df:	e8 af fa ff ff       	call   802293 <syscall>
  8027e4:	83 c4 18             	add    $0x18,%esp
	return;
  8027e7:	90                   	nop
}
  8027e8:	c9                   	leave  
  8027e9:	c3                   	ret    

008027ea <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  8027ea:	55                   	push   %ebp
  8027eb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  8027ed:	6a 00                	push   $0x0
  8027ef:	6a 00                	push   $0x0
  8027f1:	6a 00                	push   $0x0
  8027f3:	ff 75 0c             	pushl  0xc(%ebp)
  8027f6:	ff 75 08             	pushl  0x8(%ebp)
  8027f9:	6a 34                	push   $0x34
  8027fb:	e8 93 fa ff ff       	call   802293 <syscall>
  802800:	83 c4 18             	add    $0x18,%esp
	return ;
  802803:	90                   	nop
}
  802804:	c9                   	leave  
  802805:	c3                   	ret    

00802806 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802806:	55                   	push   %ebp
  802807:	89 e5                	mov    %esp,%ebp
  802809:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  80280c:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  802813:	eb 36                	jmp    80284b <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  802815:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802818:	c1 e0 04             	shl    $0x4,%eax
  80281b:	05 60 50 80 00       	add    $0x805060,%eax
  802820:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802826:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802829:	c1 e0 04             	shl    $0x4,%eax
  80282c:	05 64 50 80 00       	add    $0x805064,%eax
  802831:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802837:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80283a:	c1 e0 04             	shl    $0x4,%eax
  80283d:	05 6c 50 80 00       	add    $0x80506c,%eax
  802842:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802848:	ff 45 fc             	incl   -0x4(%ebp)
  80284b:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  80284f:	7e c4                	jle    802815 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802851:	90                   	nop
  802852:	c9                   	leave  
  802853:	c3                   	ret    

00802854 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  802854:	55                   	push   %ebp
  802855:	89 e5                	mov    %esp,%ebp
  802857:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  80285a:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802861:	eb 24                	jmp    802887 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802863:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802866:	c1 e0 04             	shl    $0x4,%eax
  802869:	05 6c 50 80 00       	add    $0x80506c,%eax
  80286e:	8b 00                	mov    (%eax),%eax
  802870:	83 ec 04             	sub    $0x4,%esp
  802873:	50                   	push   %eax
  802874:	ff 75 f4             	pushl  -0xc(%ebp)
  802877:	68 38 42 80 00       	push   $0x804238
  80287c:	e8 54 e3 ff ff       	call   800bd5 <cprintf>
  802881:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802884:	ff 45 f4             	incl   -0xc(%ebp)
  802887:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  80288b:	7e d6                	jle    802863 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  80288d:	90                   	nop
  80288e:	c9                   	leave  
  80288f:	c3                   	ret    

00802890 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  802890:	55                   	push   %ebp
  802891:	89 e5                	mov    %esp,%ebp
  802893:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  802896:	8b 45 08             	mov    0x8(%ebp),%eax
  802899:	83 e8 0a             	sub    $0xa,%eax
  80289c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  80289f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8028a2:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  8028a5:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8028a8:	8a 00                	mov    (%eax),%al
  8028aa:	0f b6 c0             	movzbl %al,%eax
  8028ad:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  8028b0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028b3:	ba 01 00 00 00       	mov    $0x1,%edx
  8028b8:	88 c1                	mov    %al,%cl
  8028ba:	d3 e2                	shl    %cl,%edx
  8028bc:	89 d0                	mov    %edx,%eax

}
  8028be:	c9                   	leave  
  8028bf:	c3                   	ret    

008028c0 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  8028c0:	55                   	push   %ebp
  8028c1:	89 e5                	mov    %esp,%ebp
  8028c3:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  8028c6:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8028ca:	75 0a                	jne    8028d6 <alloc_block+0x16>
  8028cc:	b8 00 00 00 00       	mov    $0x0,%eax
  8028d1:	e9 9e 04 00 00       	jmp    802d74 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  8028d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8028d9:	83 c0 0a             	add    $0xa,%eax
  8028dc:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  8028df:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  8028e6:	eb 1e                	jmp    802906 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  8028e8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028eb:	ba 01 00 00 00       	mov    $0x1,%edx
  8028f0:	88 c1                	mov    %al,%cl
  8028f2:	d3 e2                	shl    %cl,%edx
  8028f4:	89 d0                	mov    %edx,%eax
  8028f6:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8028f9:	72 08                	jb     802903 <alloc_block+0x43>
			level=i;
  8028fb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028fe:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802901:	eb 09                	jmp    80290c <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802903:	ff 45 f0             	incl   -0x10(%ebp)
  802906:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  80290a:	7e dc                	jle    8028e8 <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  80290c:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802913:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802916:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  802919:	eb 23                	jmp    80293e <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  80291b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80291e:	c1 e0 04             	shl    $0x4,%eax
  802921:	05 6c 50 80 00       	add    $0x80506c,%eax
  802926:	8b 00                	mov    (%eax),%eax
  802928:	85 c0                	test   %eax,%eax
  80292a:	74 0f                	je     80293b <alloc_block+0x7b>
			found = 1;
  80292c:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  802933:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802936:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  802939:	eb 09                	jmp    802944 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  80293b:	ff 45 e4             	incl   -0x1c(%ebp)
  80293e:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  802942:	7e d7                	jle    80291b <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  802944:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802948:	0f 85 4e 03 00 00    	jne    802c9c <alloc_block+0x3dc>

		void *address = create_buddy_space();
  80294e:	e8 f7 f2 ff ff       	call   801c4a <create_buddy_space>
  802953:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  802956:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  80295a:	75 0a                	jne    802966 <alloc_block+0xa6>
  80295c:	b8 00 00 00 00       	mov    $0x0,%eax
  802961:	e9 0e 04 00 00       	jmp    802d74 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  802966:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802969:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  80296c:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80296f:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802972:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802975:	05 00 08 00 00       	add    $0x800,%eax
  80297a:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  80297d:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802980:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  802983:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802986:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  80298a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80298d:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  802990:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802993:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  802997:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80299a:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  80299d:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  8029a1:	75 14                	jne    8029b7 <alloc_block+0xf7>
  8029a3:	83 ec 04             	sub    $0x4,%esp
  8029a6:	68 48 42 80 00       	push   $0x804248
  8029ab:	6a 5a                	push   $0x5a
  8029ad:	68 6b 42 80 00       	push   $0x80426b
  8029b2:	e8 50 df ff ff       	call   800907 <_panic>
  8029b7:	8b 15 10 51 80 00    	mov    0x805110,%edx
  8029bd:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8029c0:	89 50 02             	mov    %edx,0x2(%eax)
  8029c3:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8029c6:	8b 40 02             	mov    0x2(%eax),%eax
  8029c9:	85 c0                	test   %eax,%eax
  8029cb:	74 0d                	je     8029da <alloc_block+0x11a>
  8029cd:	a1 10 51 80 00       	mov    0x805110,%eax
  8029d2:	8b 55 cc             	mov    -0x34(%ebp),%edx
  8029d5:	89 50 06             	mov    %edx,0x6(%eax)
  8029d8:	eb 08                	jmp    8029e2 <alloc_block+0x122>
  8029da:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8029dd:	a3 14 51 80 00       	mov    %eax,0x805114
  8029e2:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8029e5:	a3 10 51 80 00       	mov    %eax,0x805110
  8029ea:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8029ed:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8029f4:	a1 1c 51 80 00       	mov    0x80511c,%eax
  8029f9:	40                   	inc    %eax
  8029fa:	a3 1c 51 80 00       	mov    %eax,0x80511c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  8029ff:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802a03:	75 14                	jne    802a19 <alloc_block+0x159>
  802a05:	83 ec 04             	sub    $0x4,%esp
  802a08:	68 48 42 80 00       	push   $0x804248
  802a0d:	6a 5b                	push   $0x5b
  802a0f:	68 6b 42 80 00       	push   $0x80426b
  802a14:	e8 ee de ff ff       	call   800907 <_panic>
  802a19:	8b 15 10 51 80 00    	mov    0x805110,%edx
  802a1f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802a22:	89 50 02             	mov    %edx,0x2(%eax)
  802a25:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802a28:	8b 40 02             	mov    0x2(%eax),%eax
  802a2b:	85 c0                	test   %eax,%eax
  802a2d:	74 0d                	je     802a3c <alloc_block+0x17c>
  802a2f:	a1 10 51 80 00       	mov    0x805110,%eax
  802a34:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802a37:	89 50 06             	mov    %edx,0x6(%eax)
  802a3a:	eb 08                	jmp    802a44 <alloc_block+0x184>
  802a3c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802a3f:	a3 14 51 80 00       	mov    %eax,0x805114
  802a44:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802a47:	a3 10 51 80 00       	mov    %eax,0x805110
  802a4c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802a4f:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802a56:	a1 1c 51 80 00       	mov    0x80511c,%eax
  802a5b:	40                   	inc    %eax
  802a5c:	a3 1c 51 80 00       	mov    %eax,0x80511c
		first_free_level=BUDDY_UPPER_LEVEL;
  802a61:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  802a68:	e9 2f 02 00 00       	jmp    802c9c <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  802a6d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802a70:	c1 e0 04             	shl    $0x4,%eax
  802a73:	05 60 50 80 00       	add    $0x805060,%eax
  802a78:	8b 00                	mov    (%eax),%eax
  802a7a:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  802a7d:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802a81:	75 14                	jne    802a97 <alloc_block+0x1d7>
  802a83:	83 ec 04             	sub    $0x4,%esp
  802a86:	68 83 42 80 00       	push   $0x804283
  802a8b:	6a 62                	push   $0x62
  802a8d:	68 6b 42 80 00       	push   $0x80426b
  802a92:	e8 70 de ff ff       	call   800907 <_panic>
  802a97:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802a9a:	8b 40 02             	mov    0x2(%eax),%eax
  802a9d:	85 c0                	test   %eax,%eax
  802a9f:	74 11                	je     802ab2 <alloc_block+0x1f2>
  802aa1:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802aa4:	8b 40 02             	mov    0x2(%eax),%eax
  802aa7:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802aaa:	8b 52 06             	mov    0x6(%edx),%edx
  802aad:	89 50 06             	mov    %edx,0x6(%eax)
  802ab0:	eb 14                	jmp    802ac6 <alloc_block+0x206>
  802ab2:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ab5:	8b 40 06             	mov    0x6(%eax),%eax
  802ab8:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802abb:	c1 e2 04             	shl    $0x4,%edx
  802abe:	81 c2 64 50 80 00    	add    $0x805064,%edx
  802ac4:	89 02                	mov    %eax,(%edx)
  802ac6:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ac9:	8b 40 06             	mov    0x6(%eax),%eax
  802acc:	85 c0                	test   %eax,%eax
  802ace:	74 11                	je     802ae1 <alloc_block+0x221>
  802ad0:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ad3:	8b 40 06             	mov    0x6(%eax),%eax
  802ad6:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802ad9:	8b 52 02             	mov    0x2(%edx),%edx
  802adc:	89 50 02             	mov    %edx,0x2(%eax)
  802adf:	eb 14                	jmp    802af5 <alloc_block+0x235>
  802ae1:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ae4:	8b 40 02             	mov    0x2(%eax),%eax
  802ae7:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802aea:	c1 e2 04             	shl    $0x4,%edx
  802aed:	81 c2 60 50 80 00    	add    $0x805060,%edx
  802af3:	89 02                	mov    %eax,(%edx)
  802af5:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802af8:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802aff:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b02:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802b09:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b0c:	c1 e0 04             	shl    $0x4,%eax
  802b0f:	05 6c 50 80 00       	add    $0x80506c,%eax
  802b14:	8b 00                	mov    (%eax),%eax
  802b16:	8d 50 ff             	lea    -0x1(%eax),%edx
  802b19:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b1c:	c1 e0 04             	shl    $0x4,%eax
  802b1f:	05 6c 50 80 00       	add    $0x80506c,%eax
  802b24:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  802b26:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b29:	48                   	dec    %eax
  802b2a:	ba 01 00 00 00       	mov    $0x1,%edx
  802b2f:	88 c1                	mov    %al,%cl
  802b31:	d3 e2                	shl    %cl,%edx
  802b33:	89 d0                	mov    %edx,%eax
  802b35:	89 c2                	mov    %eax,%edx
  802b37:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b3a:	31 d0                	xor    %edx,%eax
  802b3c:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  802b3f:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802b42:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  802b45:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b48:	8d 50 ff             	lea    -0x1(%eax),%edx
  802b4b:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802b4e:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  802b50:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802b53:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  802b57:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b5a:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802b5e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b61:	8d 50 ff             	lea    -0x1(%eax),%edx
  802b64:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b67:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  802b69:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802b6d:	75 14                	jne    802b83 <alloc_block+0x2c3>
  802b6f:	83 ec 04             	sub    $0x4,%esp
  802b72:	68 48 42 80 00       	push   $0x804248
  802b77:	6a 69                	push   $0x69
  802b79:	68 6b 42 80 00       	push   $0x80426b
  802b7e:	e8 84 dd ff ff       	call   800907 <_panic>
  802b83:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b86:	48                   	dec    %eax
  802b87:	c1 e0 04             	shl    $0x4,%eax
  802b8a:	05 60 50 80 00       	add    $0x805060,%eax
  802b8f:	8b 10                	mov    (%eax),%edx
  802b91:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802b94:	89 50 02             	mov    %edx,0x2(%eax)
  802b97:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802b9a:	8b 40 02             	mov    0x2(%eax),%eax
  802b9d:	85 c0                	test   %eax,%eax
  802b9f:	74 16                	je     802bb7 <alloc_block+0x2f7>
  802ba1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ba4:	48                   	dec    %eax
  802ba5:	c1 e0 04             	shl    $0x4,%eax
  802ba8:	05 60 50 80 00       	add    $0x805060,%eax
  802bad:	8b 00                	mov    (%eax),%eax
  802baf:	8b 55 c0             	mov    -0x40(%ebp),%edx
  802bb2:	89 50 06             	mov    %edx,0x6(%eax)
  802bb5:	eb 12                	jmp    802bc9 <alloc_block+0x309>
  802bb7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802bba:	48                   	dec    %eax
  802bbb:	c1 e0 04             	shl    $0x4,%eax
  802bbe:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  802bc4:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802bc7:	89 02                	mov    %eax,(%edx)
  802bc9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802bcc:	48                   	dec    %eax
  802bcd:	c1 e0 04             	shl    $0x4,%eax
  802bd0:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  802bd6:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802bd9:	89 02                	mov    %eax,(%edx)
  802bdb:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802bde:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802be5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802be8:	48                   	dec    %eax
  802be9:	89 c2                	mov    %eax,%edx
  802beb:	c1 e2 04             	shl    $0x4,%edx
  802bee:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  802bf4:	8b 12                	mov    (%edx),%edx
  802bf6:	42                   	inc    %edx
  802bf7:	c1 e0 04             	shl    $0x4,%eax
  802bfa:	05 6c 50 80 00       	add    $0x80506c,%eax
  802bff:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  802c01:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802c05:	75 14                	jne    802c1b <alloc_block+0x35b>
  802c07:	83 ec 04             	sub    $0x4,%esp
  802c0a:	68 48 42 80 00       	push   $0x804248
  802c0f:	6a 6a                	push   $0x6a
  802c11:	68 6b 42 80 00       	push   $0x80426b
  802c16:	e8 ec dc ff ff       	call   800907 <_panic>
  802c1b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c1e:	48                   	dec    %eax
  802c1f:	c1 e0 04             	shl    $0x4,%eax
  802c22:	05 60 50 80 00       	add    $0x805060,%eax
  802c27:	8b 10                	mov    (%eax),%edx
  802c29:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c2c:	89 50 02             	mov    %edx,0x2(%eax)
  802c2f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c32:	8b 40 02             	mov    0x2(%eax),%eax
  802c35:	85 c0                	test   %eax,%eax
  802c37:	74 16                	je     802c4f <alloc_block+0x38f>
  802c39:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c3c:	48                   	dec    %eax
  802c3d:	c1 e0 04             	shl    $0x4,%eax
  802c40:	05 60 50 80 00       	add    $0x805060,%eax
  802c45:	8b 00                	mov    (%eax),%eax
  802c47:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802c4a:	89 50 06             	mov    %edx,0x6(%eax)
  802c4d:	eb 12                	jmp    802c61 <alloc_block+0x3a1>
  802c4f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c52:	48                   	dec    %eax
  802c53:	c1 e0 04             	shl    $0x4,%eax
  802c56:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  802c5c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c5f:	89 02                	mov    %eax,(%edx)
  802c61:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c64:	48                   	dec    %eax
  802c65:	c1 e0 04             	shl    $0x4,%eax
  802c68:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  802c6e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c71:	89 02                	mov    %eax,(%edx)
  802c73:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c76:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802c7d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c80:	48                   	dec    %eax
  802c81:	89 c2                	mov    %eax,%edx
  802c83:	c1 e2 04             	shl    $0x4,%edx
  802c86:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  802c8c:	8b 12                	mov    (%edx),%edx
  802c8e:	42                   	inc    %edx
  802c8f:	c1 e0 04             	shl    $0x4,%eax
  802c92:	05 6c 50 80 00       	add    $0x80506c,%eax
  802c97:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  802c99:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  802c9c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c9f:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802ca2:	0f 87 c5 fd ff ff    	ja     802a6d <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  802ca8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802cab:	c1 e0 04             	shl    $0x4,%eax
  802cae:	05 60 50 80 00       	add    $0x805060,%eax
  802cb3:	8b 00                	mov    (%eax),%eax
  802cb5:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  802cb8:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  802cbc:	75 14                	jne    802cd2 <alloc_block+0x412>
  802cbe:	83 ec 04             	sub    $0x4,%esp
  802cc1:	68 83 42 80 00       	push   $0x804283
  802cc6:	6a 6e                	push   $0x6e
  802cc8:	68 6b 42 80 00       	push   $0x80426b
  802ccd:	e8 35 dc ff ff       	call   800907 <_panic>
  802cd2:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802cd5:	8b 40 02             	mov    0x2(%eax),%eax
  802cd8:	85 c0                	test   %eax,%eax
  802cda:	74 11                	je     802ced <alloc_block+0x42d>
  802cdc:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802cdf:	8b 40 02             	mov    0x2(%eax),%eax
  802ce2:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802ce5:	8b 52 06             	mov    0x6(%edx),%edx
  802ce8:	89 50 06             	mov    %edx,0x6(%eax)
  802ceb:	eb 14                	jmp    802d01 <alloc_block+0x441>
  802ced:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802cf0:	8b 40 06             	mov    0x6(%eax),%eax
  802cf3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802cf6:	c1 e2 04             	shl    $0x4,%edx
  802cf9:	81 c2 64 50 80 00    	add    $0x805064,%edx
  802cff:	89 02                	mov    %eax,(%edx)
  802d01:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802d04:	8b 40 06             	mov    0x6(%eax),%eax
  802d07:	85 c0                	test   %eax,%eax
  802d09:	74 11                	je     802d1c <alloc_block+0x45c>
  802d0b:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802d0e:	8b 40 06             	mov    0x6(%eax),%eax
  802d11:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802d14:	8b 52 02             	mov    0x2(%edx),%edx
  802d17:	89 50 02             	mov    %edx,0x2(%eax)
  802d1a:	eb 14                	jmp    802d30 <alloc_block+0x470>
  802d1c:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802d1f:	8b 40 02             	mov    0x2(%eax),%eax
  802d22:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802d25:	c1 e2 04             	shl    $0x4,%edx
  802d28:	81 c2 60 50 80 00    	add    $0x805060,%edx
  802d2e:	89 02                	mov    %eax,(%edx)
  802d30:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802d33:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802d3a:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802d3d:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802d44:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d47:	c1 e0 04             	shl    $0x4,%eax
  802d4a:	05 6c 50 80 00       	add    $0x80506c,%eax
  802d4f:	8b 00                	mov    (%eax),%eax
  802d51:	8d 50 ff             	lea    -0x1(%eax),%edx
  802d54:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d57:	c1 e0 04             	shl    $0x4,%eax
  802d5a:	05 6c 50 80 00       	add    $0x80506c,%eax
  802d5f:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  802d61:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802d64:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  802d68:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802d6b:	83 c0 0a             	add    $0xa,%eax
  802d6e:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  802d71:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  802d74:	c9                   	leave  
  802d75:	c3                   	ret    

00802d76 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  802d76:	55                   	push   %ebp
  802d77:	89 e5                	mov    %esp,%ebp
  802d79:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  802d7c:	8b 45 08             	mov    0x8(%ebp),%eax
  802d7f:	83 e8 0a             	sub    $0xa,%eax
  802d82:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  802d85:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d88:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  802d8b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802d8e:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802d92:	e9 1a 01 00 00       	jmp    802eb1 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802d97:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d9a:	83 c0 0a             	add    $0xa,%eax
  802d9d:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  802da0:	ff 75 ec             	pushl  -0x14(%ebp)
  802da3:	e8 e8 fa ff ff       	call   802890 <get_block_size>
  802da8:	83 c4 04             	add    $0x4,%esp
  802dab:	33 45 f4             	xor    -0xc(%ebp),%eax
  802dae:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  802db1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802db4:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  802db7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802dba:	8a 40 01             	mov    0x1(%eax),%al
  802dbd:	3c 01                	cmp    $0x1,%al
  802dbf:	0f 85 f9 00 00 00    	jne    802ebe <free_block+0x148>
  802dc5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802dc8:	8a 10                	mov    (%eax),%dl
  802dca:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802dcd:	8a 00                	mov    (%eax),%al
  802dcf:	38 c2                	cmp    %al,%dl
  802dd1:	0f 85 e7 00 00 00    	jne    802ebe <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  802dd7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802dda:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802ddd:	73 06                	jae    802de5 <free_block+0x6f>
  802ddf:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802de2:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  802de5:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802de9:	75 17                	jne    802e02 <free_block+0x8c>
  802deb:	83 ec 04             	sub    $0x4,%esp
  802dee:	68 83 42 80 00       	push   $0x804283
  802df3:	68 83 00 00 00       	push   $0x83
  802df8:	68 6b 42 80 00       	push   $0x80426b
  802dfd:	e8 05 db ff ff       	call   800907 <_panic>
  802e02:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802e05:	8b 40 02             	mov    0x2(%eax),%eax
  802e08:	85 c0                	test   %eax,%eax
  802e0a:	74 11                	je     802e1d <free_block+0xa7>
  802e0c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802e0f:	8b 40 02             	mov    0x2(%eax),%eax
  802e12:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802e15:	8b 52 06             	mov    0x6(%edx),%edx
  802e18:	89 50 06             	mov    %edx,0x6(%eax)
  802e1b:	eb 19                	jmp    802e36 <free_block+0xc0>
  802e1d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802e20:	8a 00                	mov    (%eax),%al
  802e22:	0f b6 d0             	movzbl %al,%edx
  802e25:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802e28:	8b 40 06             	mov    0x6(%eax),%eax
  802e2b:	c1 e2 04             	shl    $0x4,%edx
  802e2e:	81 c2 64 50 80 00    	add    $0x805064,%edx
  802e34:	89 02                	mov    %eax,(%edx)
  802e36:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802e39:	8b 40 06             	mov    0x6(%eax),%eax
  802e3c:	85 c0                	test   %eax,%eax
  802e3e:	74 11                	je     802e51 <free_block+0xdb>
  802e40:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802e43:	8b 40 06             	mov    0x6(%eax),%eax
  802e46:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802e49:	8b 52 02             	mov    0x2(%edx),%edx
  802e4c:	89 50 02             	mov    %edx,0x2(%eax)
  802e4f:	eb 19                	jmp    802e6a <free_block+0xf4>
  802e51:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802e54:	8a 00                	mov    (%eax),%al
  802e56:	0f b6 d0             	movzbl %al,%edx
  802e59:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802e5c:	8b 40 02             	mov    0x2(%eax),%eax
  802e5f:	c1 e2 04             	shl    $0x4,%edx
  802e62:	81 c2 60 50 80 00    	add    $0x805060,%edx
  802e68:	89 02                	mov    %eax,(%edx)
  802e6a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802e6d:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802e74:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802e77:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802e7e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802e81:	8a 00                	mov    (%eax),%al
  802e83:	0f b6 c0             	movzbl %al,%eax
  802e86:	89 c2                	mov    %eax,%edx
  802e88:	c1 e2 04             	shl    $0x4,%edx
  802e8b:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  802e91:	8b 12                	mov    (%edx),%edx
  802e93:	4a                   	dec    %edx
  802e94:	c1 e0 04             	shl    $0x4,%eax
  802e97:	05 6c 50 80 00       	add    $0x80506c,%eax
  802e9c:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  802e9e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ea1:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  802ea4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ea7:	8a 00                	mov    (%eax),%al
  802ea9:	8d 50 01             	lea    0x1(%eax),%edx
  802eac:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802eaf:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802eb1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802eb4:	8a 00                	mov    (%eax),%al
  802eb6:	3c 0b                	cmp    $0xb,%al
  802eb8:	0f 86 d9 fe ff ff    	jbe    802d97 <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  802ebe:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ec1:	8a 00                	mov    (%eax),%al
  802ec3:	3c 0b                	cmp    $0xb,%al
  802ec5:	76 1c                	jbe    802ee3 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802ec7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802eca:	83 c0 0a             	add    $0xa,%eax
  802ecd:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  802ed0:	83 ec 0c             	sub    $0xc,%esp
  802ed3:	ff 75 e0             	pushl  -0x20(%ebp)
  802ed6:	e8 b9 ed ff ff       	call   801c94 <delete_buddy_space>
  802edb:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  802ede:	e9 af 00 00 00       	jmp    802f92 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  802ee3:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  802ee7:	75 17                	jne    802f00 <free_block+0x18a>
  802ee9:	83 ec 04             	sub    $0x4,%esp
  802eec:	68 48 42 80 00       	push   $0x804248
  802ef1:	68 8d 00 00 00       	push   $0x8d
  802ef6:	68 6b 42 80 00       	push   $0x80426b
  802efb:	e8 07 da ff ff       	call   800907 <_panic>
  802f00:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f03:	8a 00                	mov    (%eax),%al
  802f05:	0f b6 c0             	movzbl %al,%eax
  802f08:	c1 e0 04             	shl    $0x4,%eax
  802f0b:	05 60 50 80 00       	add    $0x805060,%eax
  802f10:	8b 10                	mov    (%eax),%edx
  802f12:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f15:	89 50 02             	mov    %edx,0x2(%eax)
  802f18:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f1b:	8b 40 02             	mov    0x2(%eax),%eax
  802f1e:	85 c0                	test   %eax,%eax
  802f20:	74 1a                	je     802f3c <free_block+0x1c6>
  802f22:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f25:	8a 00                	mov    (%eax),%al
  802f27:	0f b6 c0             	movzbl %al,%eax
  802f2a:	c1 e0 04             	shl    $0x4,%eax
  802f2d:	05 60 50 80 00       	add    $0x805060,%eax
  802f32:	8b 00                	mov    (%eax),%eax
  802f34:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802f37:	89 50 06             	mov    %edx,0x6(%eax)
  802f3a:	eb 16                	jmp    802f52 <free_block+0x1dc>
  802f3c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f3f:	8a 00                	mov    (%eax),%al
  802f41:	0f b6 c0             	movzbl %al,%eax
  802f44:	c1 e0 04             	shl    $0x4,%eax
  802f47:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  802f4d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f50:	89 02                	mov    %eax,(%edx)
  802f52:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f55:	8a 00                	mov    (%eax),%al
  802f57:	0f b6 c0             	movzbl %al,%eax
  802f5a:	c1 e0 04             	shl    $0x4,%eax
  802f5d:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  802f63:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f66:	89 02                	mov    %eax,(%edx)
  802f68:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f6b:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802f72:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f75:	8a 00                	mov    (%eax),%al
  802f77:	0f b6 c0             	movzbl %al,%eax
  802f7a:	89 c2                	mov    %eax,%edx
  802f7c:	c1 e2 04             	shl    $0x4,%edx
  802f7f:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  802f85:	8b 12                	mov    (%edx),%edx
  802f87:	42                   	inc    %edx
  802f88:	c1 e0 04             	shl    $0x4,%eax
  802f8b:	05 6c 50 80 00       	add    $0x80506c,%eax
  802f90:	89 10                	mov    %edx,(%eax)
}
  802f92:	90                   	nop
  802f93:	c9                   	leave  
  802f94:	c3                   	ret    

00802f95 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  802f95:	55                   	push   %ebp
  802f96:	89 e5                	mov    %esp,%ebp
  802f98:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	uint32 address = (uint32) va - META_DATA_SIZE;
  802f9b:	8b 45 08             	mov    0x8(%ebp),%eax
  802f9e:	83 e8 0a             	sub    $0xa,%eax
  802fa1:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
  802fa4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fa7:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 real_size= newSize+META_DATA_SIZE;
  802faa:	8b 45 0c             	mov    0xc(%ebp),%eax
  802fad:	83 c0 0a             	add    $0xa,%eax
  802fb0:	89 45 dc             	mov    %eax,-0x24(%ebp)
	int needed_level;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  802fb3:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802fba:	eb 1e                	jmp    802fda <realloc_block+0x45>
		if(BLOCK_SIZE(i)>=real_size){
  802fbc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fbf:	ba 01 00 00 00       	mov    $0x1,%edx
  802fc4:	88 c1                	mov    %al,%cl
  802fc6:	d3 e2                	shl    %cl,%edx
  802fc8:	89 d0                	mov    %edx,%eax
  802fca:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  802fcd:	72 08                	jb     802fd7 <realloc_block+0x42>
			needed_level=i;
  802fcf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fd2:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802fd5:	eb 09                	jmp    802fe0 <realloc_block+0x4b>
	//panic("realloc_block() Not implemented yet");
	uint32 address = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
	uint32 real_size= newSize+META_DATA_SIZE;
	int needed_level;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  802fd7:	ff 45 f0             	incl   -0x10(%ebp)
  802fda:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802fde:	7e dc                	jle    802fbc <realloc_block+0x27>
		if(BLOCK_SIZE(i)>=real_size){
			needed_level=i;
			break;
		}
	}
	if(needed_level<=cur->level){
  802fe0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802fe3:	8a 00                	mov    (%eax),%al
  802fe5:	0f b6 c0             	movzbl %al,%eax
  802fe8:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802feb:	0f 8c 0b 01 00 00    	jl     8030fc <realloc_block+0x167>
		while(cur->level>needed_level){
  802ff1:	e9 ed 00 00 00       	jmp    8030e3 <realloc_block+0x14e>
			uint32 baddress= (address^BLOCK_SIZE(((cur->level)-1)));
  802ff6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802ff9:	8a 00                	mov    (%eax),%al
  802ffb:	0f b6 c0             	movzbl %al,%eax
  802ffe:	48                   	dec    %eax
  802fff:	ba 01 00 00 00       	mov    $0x1,%edx
  803004:	88 c1                	mov    %al,%cl
  803006:	d3 e2                	shl    %cl,%edx
  803008:	89 d0                	mov    %edx,%eax
  80300a:	33 45 e4             	xor    -0x1c(%ebp),%eax
  80300d:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)baddress;
  803010:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803013:	89 45 d4             	mov    %eax,-0x2c(%ebp)
			cur->level--;
  803016:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803019:	8a 00                	mov    (%eax),%al
  80301b:	8d 50 ff             	lea    -0x1(%eax),%edx
  80301e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803021:	88 10                	mov    %dl,(%eax)
			buddy->level=cur->level;
  803023:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803026:	8a 10                	mov    (%eax),%dl
  803028:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80302b:	88 10                	mov    %dl,(%eax)
			buddy->is_free=1;
  80302d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803030:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
  803034:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  803038:	75 17                	jne    803051 <realloc_block+0xbc>
  80303a:	83 ec 04             	sub    $0x4,%esp
  80303d:	68 48 42 80 00       	push   $0x804248
  803042:	68 ae 00 00 00       	push   $0xae
  803047:	68 6b 42 80 00       	push   $0x80426b
  80304c:	e8 b6 d8 ff ff       	call   800907 <_panic>
  803051:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803054:	8a 00                	mov    (%eax),%al
  803056:	0f b6 c0             	movzbl %al,%eax
  803059:	c1 e0 04             	shl    $0x4,%eax
  80305c:	05 60 50 80 00       	add    $0x805060,%eax
  803061:	8b 10                	mov    (%eax),%edx
  803063:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803066:	89 50 02             	mov    %edx,0x2(%eax)
  803069:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80306c:	8b 40 02             	mov    0x2(%eax),%eax
  80306f:	85 c0                	test   %eax,%eax
  803071:	74 1a                	je     80308d <realloc_block+0xf8>
  803073:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803076:	8a 00                	mov    (%eax),%al
  803078:	0f b6 c0             	movzbl %al,%eax
  80307b:	c1 e0 04             	shl    $0x4,%eax
  80307e:	05 60 50 80 00       	add    $0x805060,%eax
  803083:	8b 00                	mov    (%eax),%eax
  803085:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  803088:	89 50 06             	mov    %edx,0x6(%eax)
  80308b:	eb 16                	jmp    8030a3 <realloc_block+0x10e>
  80308d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803090:	8a 00                	mov    (%eax),%al
  803092:	0f b6 c0             	movzbl %al,%eax
  803095:	c1 e0 04             	shl    $0x4,%eax
  803098:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  80309e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8030a1:	89 02                	mov    %eax,(%edx)
  8030a3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8030a6:	8a 00                	mov    (%eax),%al
  8030a8:	0f b6 c0             	movzbl %al,%eax
  8030ab:	c1 e0 04             	shl    $0x4,%eax
  8030ae:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  8030b4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8030b7:	89 02                	mov    %eax,(%edx)
  8030b9:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8030bc:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8030c3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8030c6:	8a 00                	mov    (%eax),%al
  8030c8:	0f b6 c0             	movzbl %al,%eax
  8030cb:	89 c2                	mov    %eax,%edx
  8030cd:	c1 e2 04             	shl    $0x4,%edx
  8030d0:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  8030d6:	8b 12                	mov    (%edx),%edx
  8030d8:	42                   	inc    %edx
  8030d9:	c1 e0 04             	shl    $0x4,%eax
  8030dc:	05 6c 50 80 00       	add    $0x80506c,%eax
  8030e1:	89 10                	mov    %edx,(%eax)
			needed_level=i;
			break;
		}
	}
	if(needed_level<=cur->level){
		while(cur->level>needed_level){
  8030e3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8030e6:	8a 00                	mov    (%eax),%al
  8030e8:	0f b6 c0             	movzbl %al,%eax
  8030eb:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8030ee:	0f 8f 02 ff ff ff    	jg     802ff6 <realloc_block+0x61>
			cur->level--;
			buddy->level=cur->level;
			buddy->is_free=1;
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
		}
		return va;
  8030f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8030f7:	e9 11 02 00 00       	jmp    80330d <realloc_block+0x378>
	}
	uint32 check_address=address;
  8030fc:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8030ff:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int check_level=cur->level;
  803102:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803105:	8a 00                	mov    (%eax),%al
  803107:	0f b6 c0             	movzbl %al,%eax
  80310a:	89 45 e8             	mov    %eax,-0x18(%ebp)
	while(check_level<needed_level){
  80310d:	eb 42                	jmp    803151 <realloc_block+0x1bc>
		uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  80310f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803112:	ba 01 00 00 00       	mov    $0x1,%edx
  803117:	88 c1                	mov    %al,%cl
  803119:	d3 e2                	shl    %cl,%edx
  80311b:	89 d0                	mov    %edx,%eax
  80311d:	33 45 ec             	xor    -0x14(%ebp),%eax
  803120:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  803123:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803126:	89 45 cc             	mov    %eax,-0x34(%ebp)
		if(buddy->is_free==1 && buddy->level==check_level){
  803129:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80312c:	8a 40 01             	mov    0x1(%eax),%al
  80312f:	3c 01                	cmp    $0x1,%al
  803131:	75 26                	jne    803159 <realloc_block+0x1c4>
  803133:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803136:	8a 00                	mov    (%eax),%al
  803138:	0f b6 c0             	movzbl %al,%eax
  80313b:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80313e:	75 19                	jne    803159 <realloc_block+0x1c4>
			if(buddy_address<check_address) check_address=buddy_address;
  803140:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803143:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  803146:	73 06                	jae    80314e <realloc_block+0x1b9>
  803148:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80314b:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  80314e:	ff 45 e8             	incl   -0x18(%ebp)
		}
		return va;
	}
	uint32 check_address=address;
	int check_level=cur->level;
	while(check_level<needed_level){
  803151:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803154:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803157:	7c b6                	jl     80310f <realloc_block+0x17a>
			check_level++;
		}
		else break;

	}
	if(check_level==needed_level){
  803159:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80315c:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80315f:	0f 85 56 01 00 00    	jne    8032bb <realloc_block+0x326>
		check_address=address;
  803165:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803168:	89 45 ec             	mov    %eax,-0x14(%ebp)
		check_level=cur->level;
  80316b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80316e:	8a 00                	mov    (%eax),%al
  803170:	0f b6 c0             	movzbl %al,%eax
  803173:	89 45 e8             	mov    %eax,-0x18(%ebp)
		while(check_level<needed_level){
  803176:	e9 e4 00 00 00       	jmp    80325f <realloc_block+0x2ca>
			uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  80317b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80317e:	ba 01 00 00 00       	mov    $0x1,%edx
  803183:	88 c1                	mov    %al,%cl
  803185:	d3 e2                	shl    %cl,%edx
  803187:	89 d0                	mov    %edx,%eax
  803189:	33 45 ec             	xor    -0x14(%ebp),%eax
  80318c:	89 45 c8             	mov    %eax,-0x38(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  80318f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803192:	89 45 c4             	mov    %eax,-0x3c(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  803195:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  803199:	75 17                	jne    8031b2 <realloc_block+0x21d>
  80319b:	83 ec 04             	sub    $0x4,%esp
  80319e:	68 83 42 80 00       	push   $0x804283
  8031a3:	68 c4 00 00 00       	push   $0xc4
  8031a8:	68 6b 42 80 00       	push   $0x80426b
  8031ad:	e8 55 d7 ff ff       	call   800907 <_panic>
  8031b2:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8031b5:	8b 40 02             	mov    0x2(%eax),%eax
  8031b8:	85 c0                	test   %eax,%eax
  8031ba:	74 11                	je     8031cd <realloc_block+0x238>
  8031bc:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8031bf:	8b 40 02             	mov    0x2(%eax),%eax
  8031c2:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  8031c5:	8b 52 06             	mov    0x6(%edx),%edx
  8031c8:	89 50 06             	mov    %edx,0x6(%eax)
  8031cb:	eb 19                	jmp    8031e6 <realloc_block+0x251>
  8031cd:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8031d0:	8a 00                	mov    (%eax),%al
  8031d2:	0f b6 d0             	movzbl %al,%edx
  8031d5:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8031d8:	8b 40 06             	mov    0x6(%eax),%eax
  8031db:	c1 e2 04             	shl    $0x4,%edx
  8031de:	81 c2 64 50 80 00    	add    $0x805064,%edx
  8031e4:	89 02                	mov    %eax,(%edx)
  8031e6:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8031e9:	8b 40 06             	mov    0x6(%eax),%eax
  8031ec:	85 c0                	test   %eax,%eax
  8031ee:	74 11                	je     803201 <realloc_block+0x26c>
  8031f0:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8031f3:	8b 40 06             	mov    0x6(%eax),%eax
  8031f6:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  8031f9:	8b 52 02             	mov    0x2(%edx),%edx
  8031fc:	89 50 02             	mov    %edx,0x2(%eax)
  8031ff:	eb 19                	jmp    80321a <realloc_block+0x285>
  803201:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803204:	8a 00                	mov    (%eax),%al
  803206:	0f b6 d0             	movzbl %al,%edx
  803209:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80320c:	8b 40 02             	mov    0x2(%eax),%eax
  80320f:	c1 e2 04             	shl    $0x4,%edx
  803212:	81 c2 60 50 80 00    	add    $0x805060,%edx
  803218:	89 02                	mov    %eax,(%edx)
  80321a:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80321d:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803224:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803227:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80322e:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803231:	8a 00                	mov    (%eax),%al
  803233:	0f b6 c0             	movzbl %al,%eax
  803236:	89 c2                	mov    %eax,%edx
  803238:	c1 e2 04             	shl    $0x4,%edx
  80323b:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  803241:	8b 12                	mov    (%edx),%edx
  803243:	4a                   	dec    %edx
  803244:	c1 e0 04             	shl    $0x4,%eax
  803247:	05 6c 50 80 00       	add    $0x80506c,%eax
  80324c:	89 10                	mov    %edx,(%eax)
			if(buddy_address<check_address) check_address=buddy_address;
  80324e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803251:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  803254:	73 06                	jae    80325c <realloc_block+0x2c7>
  803256:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803259:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  80325c:	ff 45 e8             	incl   -0x18(%ebp)

	}
	if(check_level==needed_level){
		check_address=address;
		check_level=cur->level;
		while(check_level<needed_level){
  80325f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803262:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803265:	0f 8c 10 ff ff ff    	jl     80317b <realloc_block+0x1e6>
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
			if(buddy_address<check_address) check_address=buddy_address;
			check_level++;
		}
		void *ret_address= (void *)(check_address+META_DATA_SIZE);
  80326b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80326e:	83 c0 0a             	add    $0xa,%eax
  803271:	89 45 c0             	mov    %eax,-0x40(%ebp)
		if(va!=ret_address) memmove(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  803274:	8b 45 08             	mov    0x8(%ebp),%eax
  803277:	3b 45 c0             	cmp    -0x40(%ebp),%eax
  80327a:	74 23                	je     80329f <realloc_block+0x30a>
  80327c:	83 ec 0c             	sub    $0xc,%esp
  80327f:	ff 75 08             	pushl  0x8(%ebp)
  803282:	e8 09 f6 ff ff       	call   802890 <get_block_size>
  803287:	83 c4 10             	add    $0x10,%esp
  80328a:	83 e8 0a             	sub    $0xa,%eax
  80328d:	83 ec 04             	sub    $0x4,%esp
  803290:	50                   	push   %eax
  803291:	ff 75 08             	pushl  0x8(%ebp)
  803294:	ff 75 c0             	pushl  -0x40(%ebp)
  803297:	e8 1b e3 ff ff       	call   8015b7 <memmove>
  80329c:	83 c4 10             	add    $0x10,%esp
		struct BlockMetaData *final = (struct BlockMetaData *) check_address;
  80329f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8032a2:	89 45 bc             	mov    %eax,-0x44(%ebp)
		final->level=needed_level;
  8032a5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8032a8:	88 c2                	mov    %al,%dl
  8032aa:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8032ad:	88 10                	mov    %dl,(%eax)
		final->is_free=0;
  8032af:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8032b2:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		return ret_address;
  8032b6:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8032b9:	eb 52                	jmp    80330d <realloc_block+0x378>
	}
	void *ret_address=alloc_block(newSize);
  8032bb:	83 ec 0c             	sub    $0xc,%esp
  8032be:	ff 75 0c             	pushl  0xc(%ebp)
  8032c1:	e8 fa f5 ff ff       	call   8028c0 <alloc_block>
  8032c6:	83 c4 10             	add    $0x10,%esp
  8032c9:	89 45 b8             	mov    %eax,-0x48(%ebp)
	if(ret_address!=NULL){
  8032cc:	83 7d b8 00          	cmpl   $0x0,-0x48(%ebp)
  8032d0:	74 36                	je     803308 <realloc_block+0x373>
		memcpy(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  8032d2:	83 ec 0c             	sub    $0xc,%esp
  8032d5:	ff 75 08             	pushl  0x8(%ebp)
  8032d8:	e8 b3 f5 ff ff       	call   802890 <get_block_size>
  8032dd:	83 c4 10             	add    $0x10,%esp
  8032e0:	83 e8 0a             	sub    $0xa,%eax
  8032e3:	83 ec 04             	sub    $0x4,%esp
  8032e6:	50                   	push   %eax
  8032e7:	ff 75 08             	pushl  0x8(%ebp)
  8032ea:	ff 75 b8             	pushl  -0x48(%ebp)
  8032ed:	e8 4d e2 ff ff       	call   80153f <memcpy>
  8032f2:	83 c4 10             	add    $0x10,%esp
		free_block(va);
  8032f5:	83 ec 0c             	sub    $0xc,%esp
  8032f8:	ff 75 08             	pushl  0x8(%ebp)
  8032fb:	e8 76 fa ff ff       	call   802d76 <free_block>
  803300:	83 c4 10             	add    $0x10,%esp
		return ret_address;
  803303:	8b 45 b8             	mov    -0x48(%ebp),%eax
  803306:	eb 05                	jmp    80330d <realloc_block+0x378>
	}
	return NULL;
  803308:	b8 00 00 00 00       	mov    $0x0,%eax

}
  80330d:	c9                   	leave  
  80330e:	c3                   	ret    

0080330f <ipc_create_data_message>:


/********************/
/*User IPC Functions*/
/********************/
int ipc_create_data_message(uint8 *data, uint16 length, struct Message* msg){
  80330f:	55                   	push   %ebp
  803310:	89 e5                	mov    %esp,%ebp
  803312:	83 ec 14             	sub    $0x14,%esp
  803315:	8b 45 0c             	mov    0xc(%ebp),%eax
  803318:	66 89 45 ec          	mov    %ax,-0x14(%ebp)
    int i = 0;
  80331c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
    if (msg==NULL || data==NULL || length==0 ||length>MSG_MAX_SIZE ) {
  803323:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  803327:	74 15                	je     80333e <ipc_create_data_message+0x2f>
  803329:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80332d:	74 0f                	je     80333e <ipc_create_data_message+0x2f>
  80332f:	66 83 7d ec 00       	cmpw   $0x0,-0x14(%ebp)
  803334:	74 08                	je     80333e <ipc_create_data_message+0x2f>
  803336:	66 81 7d ec 80 00    	cmpw   $0x80,-0x14(%ebp)
  80333c:	76 07                	jbe    803345 <ipc_create_data_message+0x36>
        return E_MB_INV_MSG;
  80333e:	b8 f7 ff ff ff       	mov    $0xfffffff7,%eax
  803343:	eb 3e                	jmp    803383 <ipc_create_data_message+0x74>
    }
    msg->type = MSG_DATA;
  803345:	8b 45 10             	mov    0x10(%ebp),%eax
  803348:	c6 40 08 01          	movb   $0x1,0x8(%eax)
    while(i<length){
  80334c:	eb 1a                	jmp    803368 <ipc_create_data_message+0x59>
        msg->data[i] = data[i];
  80334e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  803351:	8b 45 08             	mov    0x8(%ebp),%eax
  803354:	01 d0                	add    %edx,%eax
  803356:	8a 00                	mov    (%eax),%al
  803358:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80335b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80335e:	01 ca                	add    %ecx,%edx
  803360:	83 c2 09             	add    $0x9,%edx
  803363:	88 02                	mov    %al,(%edx)
        i++;
  803365:	ff 45 fc             	incl   -0x4(%ebp)
    int i = 0;
    if (msg==NULL || data==NULL || length==0 ||length>MSG_MAX_SIZE ) {
        return E_MB_INV_MSG;
    }
    msg->type = MSG_DATA;
    while(i<length){
  803368:	0f b7 45 ec          	movzwl -0x14(%ebp),%eax
  80336c:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80336f:	7f dd                	jg     80334e <ipc_create_data_message+0x3f>
        msg->data[i] = data[i];
        i++;
    }
    msg->length = length;
  803371:	8b 55 10             	mov    0x10(%ebp),%edx
  803374:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803377:	66 89 82 89 00 00 00 	mov    %ax,0x89(%edx)
    return 0;
  80337e:	b8 00 00 00 00       	mov    $0x0,%eax
}
  803383:	c9                   	leave  
  803384:	c3                   	ret    

00803385 <ipc_send>:

int ipc_send(uint32 destMailboxHandle,struct Message *msg){
  803385:	55                   	push   %ebp
  803386:	89 e5                	mov    %esp,%ebp
  803388:	53                   	push   %ebx
  803389:	83 ec 04             	sub    $0x4,%esp
    if(msg==NULL || msg->length>MSG_MAX_SIZE || msg->senderID != sys_getenvid()){
  80338c:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  803390:	74 1e                	je     8033b0 <ipc_send+0x2b>
  803392:	8b 45 0c             	mov    0xc(%ebp),%eax
  803395:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  80339c:	66 3d 80 00          	cmp    $0x80,%ax
  8033a0:	77 0e                	ja     8033b0 <ipc_send+0x2b>
  8033a2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8033a5:	8b 18                	mov    (%eax),%ebx
  8033a7:	e8 b5 f1 ff ff       	call   802561 <sys_getenvid>
  8033ac:	39 c3                	cmp    %eax,%ebx
  8033ae:	74 07                	je     8033b7 <ipc_send+0x32>
        return E_MB_OPER_FAILED;
  8033b0:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  8033b5:	eb 2e                	jmp    8033e5 <ipc_send+0x60>
    }
    if(sys_ipc_send(destMailboxHandle, msg) != 0){
  8033b7:	83 ec 08             	sub    $0x8,%esp
  8033ba:	ff 75 0c             	pushl  0xc(%ebp)
  8033bd:	ff 75 08             	pushl  0x8(%ebp)
  8033c0:	e8 ec 02 00 00       	call   8036b1 <sys_ipc_send>
  8033c5:	83 c4 10             	add    $0x10,%esp
  8033c8:	85 c0                	test   %eax,%eax
  8033ca:	74 14                	je     8033e0 <ipc_send+0x5b>
        panic("Error");
  8033cc:	83 ec 04             	sub    $0x4,%esp
  8033cf:	68 a4 42 80 00       	push   $0x8042a4
  8033d4:	6a 22                	push   $0x22
  8033d6:	68 aa 42 80 00       	push   $0x8042aa
  8033db:	e8 27 d5 ff ff       	call   800907 <_panic>
    }
    return 0;
  8033e0:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8033e5:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8033e8:	c9                   	leave  
  8033e9:	c3                   	ret    

008033ea <ipc_receive>:

int ipc_receive(uint32 srcMailboxHandle,struct Message *msg){
  8033ea:	55                   	push   %ebp
  8033eb:	89 e5                	mov    %esp,%ebp
  8033ed:	53                   	push   %ebx
  8033ee:	83 ec 04             	sub    $0x4,%esp
    if(msg==NULL || msg->length>MSG_MAX_SIZE || (msg->receiverID != sys_getenvid() && msg->receiverID != UINT_MAX)){
  8033f1:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8033f5:	74 2a                	je     803421 <ipc_receive+0x37>
  8033f7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8033fa:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  803401:	66 3d 80 00          	cmp    $0x80,%ax
  803405:	77 1a                	ja     803421 <ipc_receive+0x37>
  803407:	8b 45 0c             	mov    0xc(%ebp),%eax
  80340a:	8b 58 04             	mov    0x4(%eax),%ebx
  80340d:	e8 4f f1 ff ff       	call   802561 <sys_getenvid>
  803412:	39 c3                	cmp    %eax,%ebx
  803414:	74 12                	je     803428 <ipc_receive+0x3e>
  803416:	8b 45 0c             	mov    0xc(%ebp),%eax
  803419:	8b 40 04             	mov    0x4(%eax),%eax
  80341c:	83 f8 ff             	cmp    $0xffffffff,%eax
  80341f:	74 07                	je     803428 <ipc_receive+0x3e>
    return E_MB_OPER_FAILED;
  803421:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  803426:	eb 2e                	jmp    803456 <ipc_receive+0x6c>
     }
     if(sys_ipc_receive(srcMailboxHandle,msg)!=0){
  803428:	83 ec 08             	sub    $0x8,%esp
  80342b:	ff 75 0c             	pushl  0xc(%ebp)
  80342e:	ff 75 08             	pushl  0x8(%ebp)
  803431:	e8 9d 02 00 00       	call   8036d3 <sys_ipc_receive>
  803436:	83 c4 10             	add    $0x10,%esp
  803439:	85 c0                	test   %eax,%eax
  80343b:	74 14                	je     803451 <ipc_receive+0x67>
    panic("Error");
  80343d:	83 ec 04             	sub    $0x4,%esp
  803440:	68 a4 42 80 00       	push   $0x8042a4
  803445:	6a 2c                	push   $0x2c
  803447:	68 aa 42 80 00       	push   $0x8042aa
  80344c:	e8 b6 d4 ff ff       	call   800907 <_panic>
     }
    return 0;
  803451:	b8 00 00 00 00       	mov    $0x0,%eax

}
  803456:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  803459:	c9                   	leave  
  80345a:	c3                   	ret    

0080345b <ipc_broadcast>:

int ipc_broadcast(uint32 destMailboxHandle, struct Message *msg)
{
  80345b:	55                   	push   %ebp
  80345c:	89 e5                	mov    %esp,%ebp
  80345e:	53                   	push   %ebx
  80345f:	83 ec 14             	sub    $0x14,%esp
  int ret;

  if (msg == NULL || msg->senderID != sys_getenvid() || msg->receiverID != UINT_MAX)
  803462:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  803466:	74 19                	je     803481 <ipc_broadcast+0x26>
  803468:	8b 45 0c             	mov    0xc(%ebp),%eax
  80346b:	8b 18                	mov    (%eax),%ebx
  80346d:	e8 ef f0 ff ff       	call   802561 <sys_getenvid>
  803472:	39 c3                	cmp    %eax,%ebx
  803474:	75 0b                	jne    803481 <ipc_broadcast+0x26>
  803476:	8b 45 0c             	mov    0xc(%ebp),%eax
  803479:	8b 40 04             	mov    0x4(%eax),%eax
  80347c:	83 f8 ff             	cmp    $0xffffffff,%eax
  80347f:	74 07                	je     803488 <ipc_broadcast+0x2d>
    return E_MB_OPER_FAILED;
  803481:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  803486:	eb 56                	jmp    8034de <ipc_broadcast+0x83>

  if (msg->type == MSG_DATA && (msg->length == 0 || msg->length > MSG_MAX_SIZE))
  803488:	8b 45 0c             	mov    0xc(%ebp),%eax
  80348b:	8a 40 08             	mov    0x8(%eax),%al
  80348e:	3c 01                	cmp    $0x1,%al
  803490:	75 26                	jne    8034b8 <ipc_broadcast+0x5d>
  803492:	8b 45 0c             	mov    0xc(%ebp),%eax
  803495:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  80349c:	66 85 c0             	test   %ax,%ax
  80349f:	74 10                	je     8034b1 <ipc_broadcast+0x56>
  8034a1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8034a4:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  8034ab:	66 3d 80 00          	cmp    $0x80,%ax
  8034af:	76 07                	jbe    8034b8 <ipc_broadcast+0x5d>
    return E_MB_OPER_FAILED;
  8034b1:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  8034b6:	eb 26                	jmp    8034de <ipc_broadcast+0x83>

  ret = sys_ipc_broadcast(destMailboxHandle, msg);
  8034b8:	83 ec 08             	sub    $0x8,%esp
  8034bb:	ff 75 0c             	pushl  0xc(%ebp)
  8034be:	ff 75 08             	pushl  0x8(%ebp)
  8034c1:	e8 2f 02 00 00       	call   8036f5 <sys_ipc_broadcast>
  8034c6:	83 c4 10             	add    $0x10,%esp
  8034c9:	89 45 f4             	mov    %eax,-0xc(%ebp)
  if (ret < 0)
  8034cc:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8034d0:	79 07                	jns    8034d9 <ipc_broadcast+0x7e>
    return E_MB_OPER_FAILED;
  8034d2:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  8034d7:	eb 05                	jmp    8034de <ipc_broadcast+0x83>

  return 0;
  8034d9:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8034de:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8034e1:	c9                   	leave  
  8034e2:	c3                   	ret    

008034e3 <ipc_create_mailbox>:

/******************************************************************************/
int ipc_create_mailbox(char *mailboxName)
{
  8034e3:	55                   	push   %ebp
  8034e4:	89 e5                	mov    %esp,%ebp
  8034e6:	83 ec 18             	sub    $0x18,%esp
  int ret;

  /* 1. If env list of handles is full, print error and fail. */
  if (LIST_SIZE(&(myEnv->mailboxHandles.mailbox_handles_list)) == MB_MAX_HANDLES)
  8034e9:	a1 20 50 80 00       	mov    0x805020,%eax
  8034ee:	8b 80 60 11 00 00    	mov    0x1160(%eax),%eax
  8034f4:	83 f8 20             	cmp    $0x20,%eax
  8034f7:	75 22                	jne    80351b <ipc_create_mailbox+0x38>
  {
    cprintf_colored(TEXT_ERROR_CLR, "[%d] run out of mailbox handles! can't create more\n", myEnv->env_id);
  8034f9:	a1 20 50 80 00       	mov    0x805020,%eax
  8034fe:	8b 40 08             	mov    0x8(%eax),%eax
  803501:	83 ec 04             	sub    $0x4,%esp
  803504:	50                   	push   %eax
  803505:	68 b4 42 80 00       	push   $0x8042b4
  80350a:	6a 7c                	push   $0x7c
  80350c:	e8 f1 d6 ff ff       	call   800c02 <cprintf_colored>
  803511:	83 c4 10             	add    $0x10,%esp
    return E_MB_OPER_FAILED;
  803514:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  803519:	eb 21                	jmp    80353c <ipc_create_mailbox+0x59>
  }

  /* 2. Call sys_ipc_create_mailbox(). */
  ret = sys_ipc_create_mailbox(mailboxName);
  80351b:	83 ec 0c             	sub    $0xc,%esp
  80351e:	ff 75 08             	pushl  0x8(%ebp)
  803521:	e8 4a 01 00 00       	call   803670 <sys_ipc_create_mailbox>
  803526:	83 c4 10             	add    $0x10,%esp
  803529:	89 45 f4             	mov    %eax,-0xc(%ebp)

  /* 3. Negative -> failure; otherwise ret IS the mailbox handle. */
  if (ret < 0)
  80352c:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  803530:	79 07                	jns    803539 <ipc_create_mailbox+0x56>
    return E_MB_OPER_FAILED;
  803532:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  803537:	eb 03                	jmp    80353c <ipc_create_mailbox+0x59>
  return ret;
  803539:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  80353c:	c9                   	leave  
  80353d:	c3                   	ret    

0080353e <ipc_delete_mailbox>:

int ipc_delete_mailbox(uint32 mailboxHandle)
{
  80353e:	55                   	push   %ebp
  80353f:	89 e5                	mov    %esp,%ebp
  803541:	83 ec 18             	sub    $0x18,%esp
  int ret = sys_ipc_delete_mailbox(mailboxHandle);
  803544:	83 ec 0c             	sub    $0xc,%esp
  803547:	ff 75 08             	pushl  0x8(%ebp)
  80354a:	e8 42 01 00 00       	call   803691 <sys_ipc_delete_mailbox>
  80354f:	83 c4 10             	add    $0x10,%esp
  803552:	89 45 f4             	mov    %eax,-0xc(%ebp)

  if (ret < 0)
  803555:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  803559:	79 07                	jns    803562 <ipc_delete_mailbox+0x24>
    return E_MB_OPER_FAILED;
  80355b:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  803560:	eb 05                	jmp    803567 <ipc_delete_mailbox+0x29>
  return 0;
  803562:	b8 00 00 00 00       	mov    $0x0,%eax
}
  803567:	c9                   	leave  
  803568:	c3                   	ret    

00803569 <ipc_connect>:

int ipc_connect(uint32 ownerID, char *mailboxName, uint8 connectType)
{
  803569:	55                   	push   %ebp
  80356a:	89 e5                	mov    %esp,%ebp
  80356c:	83 ec 28             	sub    $0x28,%esp
  80356f:	8b 45 10             	mov    0x10(%ebp),%eax
  803572:	88 45 e4             	mov    %al,-0x1c(%ebp)
  int ret;

  /* 1. The owner cannot connect to its own mailbox. */
  if (connectType == MB_OWNER)
  803575:	80 7d e4 01          	cmpb   $0x1,-0x1c(%ebp)
  803579:	75 22                	jne    80359d <ipc_connect+0x34>
  {
    cprintf_colored(TEXT_ERROR_CLR, "[%d] is already the owner of %s mailbox! can't connect to it\n", myEnv->env_id, mailboxName);
  80357b:	a1 20 50 80 00       	mov    0x805020,%eax
  803580:	8b 40 08             	mov    0x8(%eax),%eax
  803583:	ff 75 0c             	pushl  0xc(%ebp)
  803586:	50                   	push   %eax
  803587:	68 e8 42 80 00       	push   $0x8042e8
  80358c:	6a 7c                	push   $0x7c
  80358e:	e8 6f d6 ff ff       	call   800c02 <cprintf_colored>
  803593:	83 c4 10             	add    $0x10,%esp
    return E_MB_OPER_FAILED;
  803596:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  80359b:	eb 5b                	jmp    8035f8 <ipc_connect+0x8f>
  }

  /* 2. If env list of handles is full, print error and fail. */
  if (LIST_SIZE(&(myEnv->mailboxHandles.mailbox_handles_list)) == MB_MAX_HANDLES)
  80359d:	a1 20 50 80 00       	mov    0x805020,%eax
  8035a2:	8b 80 60 11 00 00    	mov    0x1160(%eax),%eax
  8035a8:	83 f8 20             	cmp    $0x20,%eax
  8035ab:	75 22                	jne    8035cf <ipc_connect+0x66>
  {
    cprintf_colored(TEXT_ERROR_CLR, "[%d] run out of mailbox handles! can't connect more\n", myEnv->env_id);
  8035ad:	a1 20 50 80 00       	mov    0x805020,%eax
  8035b2:	8b 40 08             	mov    0x8(%eax),%eax
  8035b5:	83 ec 04             	sub    $0x4,%esp
  8035b8:	50                   	push   %eax
  8035b9:	68 28 43 80 00       	push   $0x804328
  8035be:	6a 7c                	push   $0x7c
  8035c0:	e8 3d d6 ff ff       	call   800c02 <cprintf_colored>
  8035c5:	83 c4 10             	add    $0x10,%esp
    return E_MB_OPER_FAILED;
  8035c8:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  8035cd:	eb 29                	jmp    8035f8 <ipc_connect+0x8f>
  }

  /* 3. Call sys_ipc_connect(). */
  ret = sys_ipc_connect(ownerID, mailboxName, connectType);
  8035cf:	0f b6 45 e4          	movzbl -0x1c(%ebp),%eax
  8035d3:	83 ec 04             	sub    $0x4,%esp
  8035d6:	50                   	push   %eax
  8035d7:	ff 75 0c             	pushl  0xc(%ebp)
  8035da:	ff 75 08             	pushl  0x8(%ebp)
  8035dd:	e8 43 00 00 00       	call   803625 <sys_ipc_connect>
  8035e2:	83 c4 10             	add    $0x10,%esp
  8035e5:	89 45 f4             	mov    %eax,-0xc(%ebp)

  /* 4. Negative -> failure; otherwise ret IS the mailbox handle. */
  if (ret < 0)
  8035e8:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8035ec:	79 07                	jns    8035f5 <ipc_connect+0x8c>
    return E_MB_OPER_FAILED;
  8035ee:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  8035f3:	eb 03                	jmp    8035f8 <ipc_connect+0x8f>
  return ret;
  8035f5:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8035f8:	c9                   	leave  
  8035f9:	c3                   	ret    

008035fa <ipc_disconnect>:

int ipc_disconnect(uint32 mailboxHandle)
{
  8035fa:	55                   	push   %ebp
  8035fb:	89 e5                	mov    %esp,%ebp
  8035fd:	83 ec 18             	sub    $0x18,%esp
  int ret = sys_ipc_disconnect(mailboxHandle);
  803600:	83 ec 0c             	sub    $0xc,%esp
  803603:	ff 75 08             	pushl  0x8(%ebp)
  803606:	e8 45 00 00 00       	call   803650 <sys_ipc_disconnect>
  80360b:	83 c4 10             	add    $0x10,%esp
  80360e:	89 45 f4             	mov    %eax,-0xc(%ebp)

  if (ret < 0)
  803611:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  803615:	79 07                	jns    80361e <ipc_disconnect+0x24>
    return E_MB_OPER_FAILED;
  803617:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  80361c:	eb 05                	jmp    803623 <ipc_disconnect+0x29>
  return 0;
  80361e:	b8 00 00 00 00       	mov    $0x0,%eax
}
  803623:	c9                   	leave  
  803624:	c3                   	ret    

00803625 <sys_ipc_connect>:

/***********************/
/*User IPC System Calls*/
/***********************/
int sys_ipc_connect(uint32 ownerID, char *mailboxName, uint8 type)
{
  803625:	55                   	push   %ebp
  803626:	89 e5                	mov    %esp,%ebp
  803628:	83 ec 18             	sub    $0x18,%esp
  80362b:	8b 45 10             	mov    0x10(%ebp),%eax
  80362e:	88 45 f4             	mov    %al,-0xc(%ebp)
  return syscall(SYS_ipc_connect, ownerID, (uint32)mailboxName, (uint32)type, 0, 0);
  803631:	0f b6 55 f4          	movzbl -0xc(%ebp),%edx
  803635:	8b 45 0c             	mov    0xc(%ebp),%eax
  803638:	83 ec 08             	sub    $0x8,%esp
  80363b:	6a 00                	push   $0x0
  80363d:	6a 00                	push   $0x0
  80363f:	52                   	push   %edx
  803640:	50                   	push   %eax
  803641:	ff 75 08             	pushl  0x8(%ebp)
  803644:	6a 2c                	push   $0x2c
  803646:	e8 48 ec ff ff       	call   802293 <syscall>
  80364b:	83 c4 20             	add    $0x20,%esp
}
  80364e:	c9                   	leave  
  80364f:	c3                   	ret    

00803650 <sys_ipc_disconnect>:
int sys_ipc_disconnect(uint32 mailboxHandle)
{
  803650:	55                   	push   %ebp
  803651:	89 e5                	mov    %esp,%ebp
  803653:	83 ec 08             	sub    $0x8,%esp
  return syscall(SYS_ipc_disconnect, mailboxHandle, 0, 0, 0, 0);
  803656:	83 ec 08             	sub    $0x8,%esp
  803659:	6a 00                	push   $0x0
  80365b:	6a 00                	push   $0x0
  80365d:	6a 00                	push   $0x0
  80365f:	6a 00                	push   $0x0
  803661:	ff 75 08             	pushl  0x8(%ebp)
  803664:	6a 2d                	push   $0x2d
  803666:	e8 28 ec ff ff       	call   802293 <syscall>
  80366b:	83 c4 20             	add    $0x20,%esp
}
  80366e:	c9                   	leave  
  80366f:	c3                   	ret    

00803670 <sys_ipc_create_mailbox>:
int sys_ipc_create_mailbox(char *mailboxName)
{
  803670:	55                   	push   %ebp
  803671:	89 e5                	mov    %esp,%ebp
  803673:	83 ec 08             	sub    $0x8,%esp
  return syscall(SYS_ipc_create_mailbox, (uint32)mailboxName, 0, 0, 0, 0);
  803676:	8b 45 08             	mov    0x8(%ebp),%eax
  803679:	83 ec 08             	sub    $0x8,%esp
  80367c:	6a 00                	push   $0x0
  80367e:	6a 00                	push   $0x0
  803680:	6a 00                	push   $0x0
  803682:	6a 00                	push   $0x0
  803684:	50                   	push   %eax
  803685:	6a 2e                	push   $0x2e
  803687:	e8 07 ec ff ff       	call   802293 <syscall>
  80368c:	83 c4 20             	add    $0x20,%esp
}
  80368f:	c9                   	leave  
  803690:	c3                   	ret    

00803691 <sys_ipc_delete_mailbox>:
int sys_ipc_delete_mailbox(uint32 mailboxHandle)
{
  803691:	55                   	push   %ebp
  803692:	89 e5                	mov    %esp,%ebp
  803694:	83 ec 08             	sub    $0x8,%esp
  return syscall(SYS_ipc_delete_mailbox, mailboxHandle, 0, 0, 0, 0);
  803697:	83 ec 08             	sub    $0x8,%esp
  80369a:	6a 00                	push   $0x0
  80369c:	6a 00                	push   $0x0
  80369e:	6a 00                	push   $0x0
  8036a0:	6a 00                	push   $0x0
  8036a2:	ff 75 08             	pushl  0x8(%ebp)
  8036a5:	6a 2f                	push   $0x2f
  8036a7:	e8 e7 eb ff ff       	call   802293 <syscall>
  8036ac:	83 c4 20             	add    $0x20,%esp
}
  8036af:	c9                   	leave  
  8036b0:	c3                   	ret    

008036b1 <sys_ipc_send>:
int sys_ipc_send(uint32 destMailboxHandle, struct Message *msg)
{
  8036b1:	55                   	push   %ebp
  8036b2:	89 e5                	mov    %esp,%ebp
  8036b4:	83 ec 08             	sub    $0x8,%esp
  return syscall(SYS_ipc_send, destMailboxHandle, (uint32)msg, 0, 0, 0);
  8036b7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8036ba:	83 ec 08             	sub    $0x8,%esp
  8036bd:	6a 00                	push   $0x0
  8036bf:	6a 00                	push   $0x0
  8036c1:	6a 00                	push   $0x0
  8036c3:	50                   	push   %eax
  8036c4:	ff 75 08             	pushl  0x8(%ebp)
  8036c7:	6a 30                	push   $0x30
  8036c9:	e8 c5 eb ff ff       	call   802293 <syscall>
  8036ce:	83 c4 20             	add    $0x20,%esp
}
  8036d1:	c9                   	leave  
  8036d2:	c3                   	ret    

008036d3 <sys_ipc_receive>:
int sys_ipc_receive(uint32 srcMailboxHandle, struct Message *msg)
{
  8036d3:	55                   	push   %ebp
  8036d4:	89 e5                	mov    %esp,%ebp
  8036d6:	83 ec 08             	sub    $0x8,%esp
  return syscall(SYS_ipc_receive, srcMailboxHandle, (uint32)msg, 0, 0, 0);
  8036d9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8036dc:	83 ec 08             	sub    $0x8,%esp
  8036df:	6a 00                	push   $0x0
  8036e1:	6a 00                	push   $0x0
  8036e3:	6a 00                	push   $0x0
  8036e5:	50                   	push   %eax
  8036e6:	ff 75 08             	pushl  0x8(%ebp)
  8036e9:	6a 31                	push   $0x31
  8036eb:	e8 a3 eb ff ff       	call   802293 <syscall>
  8036f0:	83 c4 20             	add    $0x20,%esp
}
  8036f3:	c9                   	leave  
  8036f4:	c3                   	ret    

008036f5 <sys_ipc_broadcast>:
int sys_ipc_broadcast(uint32 destMailboxHandle, struct Message *msg)
{
  8036f5:	55                   	push   %ebp
  8036f6:	89 e5                	mov    %esp,%ebp
  8036f8:	83 ec 08             	sub    $0x8,%esp
  return syscall(SYS_ipc_broadcast, destMailboxHandle, (uint32)msg, 0, 0, 0);
  8036fb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8036fe:	83 ec 08             	sub    $0x8,%esp
  803701:	6a 00                	push   $0x0
  803703:	6a 00                	push   $0x0
  803705:	6a 00                	push   $0x0
  803707:	50                   	push   %eax
  803708:	ff 75 08             	pushl  0x8(%ebp)
  80370b:	6a 32                	push   $0x32
  80370d:	e8 81 eb ff ff       	call   802293 <syscall>
  803712:	83 c4 20             	add    $0x20,%esp
}
  803715:	c9                   	leave  
  803716:	c3                   	ret    
  803717:	90                   	nop

00803718 <__udivdi3>:
  803718:	55                   	push   %ebp
  803719:	57                   	push   %edi
  80371a:	56                   	push   %esi
  80371b:	53                   	push   %ebx
  80371c:	83 ec 1c             	sub    $0x1c,%esp
  80371f:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  803723:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  803727:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80372b:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  80372f:	89 ca                	mov    %ecx,%edx
  803731:	89 f8                	mov    %edi,%eax
  803733:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  803737:	85 f6                	test   %esi,%esi
  803739:	75 2d                	jne    803768 <__udivdi3+0x50>
  80373b:	39 cf                	cmp    %ecx,%edi
  80373d:	77 65                	ja     8037a4 <__udivdi3+0x8c>
  80373f:	89 fd                	mov    %edi,%ebp
  803741:	85 ff                	test   %edi,%edi
  803743:	75 0b                	jne    803750 <__udivdi3+0x38>
  803745:	b8 01 00 00 00       	mov    $0x1,%eax
  80374a:	31 d2                	xor    %edx,%edx
  80374c:	f7 f7                	div    %edi
  80374e:	89 c5                	mov    %eax,%ebp
  803750:	31 d2                	xor    %edx,%edx
  803752:	89 c8                	mov    %ecx,%eax
  803754:	f7 f5                	div    %ebp
  803756:	89 c1                	mov    %eax,%ecx
  803758:	89 d8                	mov    %ebx,%eax
  80375a:	f7 f5                	div    %ebp
  80375c:	89 cf                	mov    %ecx,%edi
  80375e:	89 fa                	mov    %edi,%edx
  803760:	83 c4 1c             	add    $0x1c,%esp
  803763:	5b                   	pop    %ebx
  803764:	5e                   	pop    %esi
  803765:	5f                   	pop    %edi
  803766:	5d                   	pop    %ebp
  803767:	c3                   	ret    
  803768:	39 ce                	cmp    %ecx,%esi
  80376a:	77 28                	ja     803794 <__udivdi3+0x7c>
  80376c:	0f bd fe             	bsr    %esi,%edi
  80376f:	83 f7 1f             	xor    $0x1f,%edi
  803772:	75 40                	jne    8037b4 <__udivdi3+0x9c>
  803774:	39 ce                	cmp    %ecx,%esi
  803776:	72 0a                	jb     803782 <__udivdi3+0x6a>
  803778:	3b 44 24 08          	cmp    0x8(%esp),%eax
  80377c:	0f 87 9e 00 00 00    	ja     803820 <__udivdi3+0x108>
  803782:	b8 01 00 00 00       	mov    $0x1,%eax
  803787:	89 fa                	mov    %edi,%edx
  803789:	83 c4 1c             	add    $0x1c,%esp
  80378c:	5b                   	pop    %ebx
  80378d:	5e                   	pop    %esi
  80378e:	5f                   	pop    %edi
  80378f:	5d                   	pop    %ebp
  803790:	c3                   	ret    
  803791:	8d 76 00             	lea    0x0(%esi),%esi
  803794:	31 ff                	xor    %edi,%edi
  803796:	31 c0                	xor    %eax,%eax
  803798:	89 fa                	mov    %edi,%edx
  80379a:	83 c4 1c             	add    $0x1c,%esp
  80379d:	5b                   	pop    %ebx
  80379e:	5e                   	pop    %esi
  80379f:	5f                   	pop    %edi
  8037a0:	5d                   	pop    %ebp
  8037a1:	c3                   	ret    
  8037a2:	66 90                	xchg   %ax,%ax
  8037a4:	89 d8                	mov    %ebx,%eax
  8037a6:	f7 f7                	div    %edi
  8037a8:	31 ff                	xor    %edi,%edi
  8037aa:	89 fa                	mov    %edi,%edx
  8037ac:	83 c4 1c             	add    $0x1c,%esp
  8037af:	5b                   	pop    %ebx
  8037b0:	5e                   	pop    %esi
  8037b1:	5f                   	pop    %edi
  8037b2:	5d                   	pop    %ebp
  8037b3:	c3                   	ret    
  8037b4:	bd 20 00 00 00       	mov    $0x20,%ebp
  8037b9:	89 eb                	mov    %ebp,%ebx
  8037bb:	29 fb                	sub    %edi,%ebx
  8037bd:	89 f9                	mov    %edi,%ecx
  8037bf:	d3 e6                	shl    %cl,%esi
  8037c1:	89 c5                	mov    %eax,%ebp
  8037c3:	88 d9                	mov    %bl,%cl
  8037c5:	d3 ed                	shr    %cl,%ebp
  8037c7:	89 e9                	mov    %ebp,%ecx
  8037c9:	09 f1                	or     %esi,%ecx
  8037cb:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  8037cf:	89 f9                	mov    %edi,%ecx
  8037d1:	d3 e0                	shl    %cl,%eax
  8037d3:	89 c5                	mov    %eax,%ebp
  8037d5:	89 d6                	mov    %edx,%esi
  8037d7:	88 d9                	mov    %bl,%cl
  8037d9:	d3 ee                	shr    %cl,%esi
  8037db:	89 f9                	mov    %edi,%ecx
  8037dd:	d3 e2                	shl    %cl,%edx
  8037df:	8b 44 24 08          	mov    0x8(%esp),%eax
  8037e3:	88 d9                	mov    %bl,%cl
  8037e5:	d3 e8                	shr    %cl,%eax
  8037e7:	09 c2                	or     %eax,%edx
  8037e9:	89 d0                	mov    %edx,%eax
  8037eb:	89 f2                	mov    %esi,%edx
  8037ed:	f7 74 24 0c          	divl   0xc(%esp)
  8037f1:	89 d6                	mov    %edx,%esi
  8037f3:	89 c3                	mov    %eax,%ebx
  8037f5:	f7 e5                	mul    %ebp
  8037f7:	39 d6                	cmp    %edx,%esi
  8037f9:	72 19                	jb     803814 <__udivdi3+0xfc>
  8037fb:	74 0b                	je     803808 <__udivdi3+0xf0>
  8037fd:	89 d8                	mov    %ebx,%eax
  8037ff:	31 ff                	xor    %edi,%edi
  803801:	e9 58 ff ff ff       	jmp    80375e <__udivdi3+0x46>
  803806:	66 90                	xchg   %ax,%ax
  803808:	8b 54 24 08          	mov    0x8(%esp),%edx
  80380c:	89 f9                	mov    %edi,%ecx
  80380e:	d3 e2                	shl    %cl,%edx
  803810:	39 c2                	cmp    %eax,%edx
  803812:	73 e9                	jae    8037fd <__udivdi3+0xe5>
  803814:	8d 43 ff             	lea    -0x1(%ebx),%eax
  803817:	31 ff                	xor    %edi,%edi
  803819:	e9 40 ff ff ff       	jmp    80375e <__udivdi3+0x46>
  80381e:	66 90                	xchg   %ax,%ax
  803820:	31 c0                	xor    %eax,%eax
  803822:	e9 37 ff ff ff       	jmp    80375e <__udivdi3+0x46>
  803827:	90                   	nop

00803828 <__umoddi3>:
  803828:	55                   	push   %ebp
  803829:	57                   	push   %edi
  80382a:	56                   	push   %esi
  80382b:	53                   	push   %ebx
  80382c:	83 ec 1c             	sub    $0x1c,%esp
  80382f:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  803833:	8b 74 24 34          	mov    0x34(%esp),%esi
  803837:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80383b:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  80383f:	89 44 24 0c          	mov    %eax,0xc(%esp)
  803843:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  803847:	89 f3                	mov    %esi,%ebx
  803849:	89 fa                	mov    %edi,%edx
  80384b:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80384f:	89 34 24             	mov    %esi,(%esp)
  803852:	85 c0                	test   %eax,%eax
  803854:	75 1a                	jne    803870 <__umoddi3+0x48>
  803856:	39 f7                	cmp    %esi,%edi
  803858:	0f 86 a2 00 00 00    	jbe    803900 <__umoddi3+0xd8>
  80385e:	89 c8                	mov    %ecx,%eax
  803860:	89 f2                	mov    %esi,%edx
  803862:	f7 f7                	div    %edi
  803864:	89 d0                	mov    %edx,%eax
  803866:	31 d2                	xor    %edx,%edx
  803868:	83 c4 1c             	add    $0x1c,%esp
  80386b:	5b                   	pop    %ebx
  80386c:	5e                   	pop    %esi
  80386d:	5f                   	pop    %edi
  80386e:	5d                   	pop    %ebp
  80386f:	c3                   	ret    
  803870:	39 f0                	cmp    %esi,%eax
  803872:	0f 87 ac 00 00 00    	ja     803924 <__umoddi3+0xfc>
  803878:	0f bd e8             	bsr    %eax,%ebp
  80387b:	83 f5 1f             	xor    $0x1f,%ebp
  80387e:	0f 84 ac 00 00 00    	je     803930 <__umoddi3+0x108>
  803884:	bf 20 00 00 00       	mov    $0x20,%edi
  803889:	29 ef                	sub    %ebp,%edi
  80388b:	89 fe                	mov    %edi,%esi
  80388d:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  803891:	89 e9                	mov    %ebp,%ecx
  803893:	d3 e0                	shl    %cl,%eax
  803895:	89 d7                	mov    %edx,%edi
  803897:	89 f1                	mov    %esi,%ecx
  803899:	d3 ef                	shr    %cl,%edi
  80389b:	09 c7                	or     %eax,%edi
  80389d:	89 e9                	mov    %ebp,%ecx
  80389f:	d3 e2                	shl    %cl,%edx
  8038a1:	89 14 24             	mov    %edx,(%esp)
  8038a4:	89 d8                	mov    %ebx,%eax
  8038a6:	d3 e0                	shl    %cl,%eax
  8038a8:	89 c2                	mov    %eax,%edx
  8038aa:	8b 44 24 08          	mov    0x8(%esp),%eax
  8038ae:	d3 e0                	shl    %cl,%eax
  8038b0:	89 44 24 04          	mov    %eax,0x4(%esp)
  8038b4:	8b 44 24 08          	mov    0x8(%esp),%eax
  8038b8:	89 f1                	mov    %esi,%ecx
  8038ba:	d3 e8                	shr    %cl,%eax
  8038bc:	09 d0                	or     %edx,%eax
  8038be:	d3 eb                	shr    %cl,%ebx
  8038c0:	89 da                	mov    %ebx,%edx
  8038c2:	f7 f7                	div    %edi
  8038c4:	89 d3                	mov    %edx,%ebx
  8038c6:	f7 24 24             	mull   (%esp)
  8038c9:	89 c6                	mov    %eax,%esi
  8038cb:	89 d1                	mov    %edx,%ecx
  8038cd:	39 d3                	cmp    %edx,%ebx
  8038cf:	0f 82 87 00 00 00    	jb     80395c <__umoddi3+0x134>
  8038d5:	0f 84 91 00 00 00    	je     80396c <__umoddi3+0x144>
  8038db:	8b 54 24 04          	mov    0x4(%esp),%edx
  8038df:	29 f2                	sub    %esi,%edx
  8038e1:	19 cb                	sbb    %ecx,%ebx
  8038e3:	89 d8                	mov    %ebx,%eax
  8038e5:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  8038e9:	d3 e0                	shl    %cl,%eax
  8038eb:	89 e9                	mov    %ebp,%ecx
  8038ed:	d3 ea                	shr    %cl,%edx
  8038ef:	09 d0                	or     %edx,%eax
  8038f1:	89 e9                	mov    %ebp,%ecx
  8038f3:	d3 eb                	shr    %cl,%ebx
  8038f5:	89 da                	mov    %ebx,%edx
  8038f7:	83 c4 1c             	add    $0x1c,%esp
  8038fa:	5b                   	pop    %ebx
  8038fb:	5e                   	pop    %esi
  8038fc:	5f                   	pop    %edi
  8038fd:	5d                   	pop    %ebp
  8038fe:	c3                   	ret    
  8038ff:	90                   	nop
  803900:	89 fd                	mov    %edi,%ebp
  803902:	85 ff                	test   %edi,%edi
  803904:	75 0b                	jne    803911 <__umoddi3+0xe9>
  803906:	b8 01 00 00 00       	mov    $0x1,%eax
  80390b:	31 d2                	xor    %edx,%edx
  80390d:	f7 f7                	div    %edi
  80390f:	89 c5                	mov    %eax,%ebp
  803911:	89 f0                	mov    %esi,%eax
  803913:	31 d2                	xor    %edx,%edx
  803915:	f7 f5                	div    %ebp
  803917:	89 c8                	mov    %ecx,%eax
  803919:	f7 f5                	div    %ebp
  80391b:	89 d0                	mov    %edx,%eax
  80391d:	e9 44 ff ff ff       	jmp    803866 <__umoddi3+0x3e>
  803922:	66 90                	xchg   %ax,%ax
  803924:	89 c8                	mov    %ecx,%eax
  803926:	89 f2                	mov    %esi,%edx
  803928:	83 c4 1c             	add    $0x1c,%esp
  80392b:	5b                   	pop    %ebx
  80392c:	5e                   	pop    %esi
  80392d:	5f                   	pop    %edi
  80392e:	5d                   	pop    %ebp
  80392f:	c3                   	ret    
  803930:	3b 04 24             	cmp    (%esp),%eax
  803933:	72 06                	jb     80393b <__umoddi3+0x113>
  803935:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  803939:	77 0f                	ja     80394a <__umoddi3+0x122>
  80393b:	89 f2                	mov    %esi,%edx
  80393d:	29 f9                	sub    %edi,%ecx
  80393f:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  803943:	89 14 24             	mov    %edx,(%esp)
  803946:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80394a:	8b 44 24 04          	mov    0x4(%esp),%eax
  80394e:	8b 14 24             	mov    (%esp),%edx
  803951:	83 c4 1c             	add    $0x1c,%esp
  803954:	5b                   	pop    %ebx
  803955:	5e                   	pop    %esi
  803956:	5f                   	pop    %edi
  803957:	5d                   	pop    %ebp
  803958:	c3                   	ret    
  803959:	8d 76 00             	lea    0x0(%esi),%esi
  80395c:	2b 04 24             	sub    (%esp),%eax
  80395f:	19 fa                	sbb    %edi,%edx
  803961:	89 d1                	mov    %edx,%ecx
  803963:	89 c6                	mov    %eax,%esi
  803965:	e9 71 ff ff ff       	jmp    8038db <__umoddi3+0xb3>
  80396a:	66 90                	xchg   %ax,%ax
  80396c:	39 44 24 04          	cmp    %eax,0x4(%esp)
  803970:	72 ea                	jb     80395c <__umoddi3+0x134>
  803972:	89 d9                	mov    %ebx,%ecx
  803974:	e9 62 ff ff ff       	jmp    8038db <__umoddi3+0xb3>
