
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
  800163:	68 e0 3f 80 00       	push   $0x803fe0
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
  800185:	68 e2 3f 80 00       	push   $0x803fe2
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
  8001b3:	68 e7 3f 80 00       	push   $0x803fe7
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
  800223:	e8 e1 27 00 00       	call   802a09 <sys_getenvid>
  800228:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int32 parentenvID = sys_getparentenvid();
  80022b:	e8 0b 28 00 00       	call   802a3b <sys_getparentenvid>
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
  800252:	68 eb 3f 80 00       	push   $0x803feb
  800257:	50                   	push   %eax
  800258:	e8 02 38 00 00       	call   803a5f <ipc_connect>
  80025d:	83 c4 10             	add    $0x10,%esp
  800260:	89 45 e8             	mov    %eax,-0x18(%ebp)
	assert(readyHandle >= 0);
  800263:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  800267:	79 16                	jns    80027f <_main+0x65>
  800269:	68 f1 3f 80 00       	push   $0x803ff1
  80026e:	68 02 40 80 00       	push   $0x804002
  800273:	6a 19                	push   $0x19
  800275:	68 17 40 80 00       	push   $0x804017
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
  8002ae:	e8 c8 35 00 00       	call   80387b <ipc_send>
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
  8002cc:	e8 0f 36 00 00       	call   8038e0 <ipc_receive>
  8002d1:	83 c4 10             	add    $0x10,%esp
  8002d4:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	assert(ret == 0);
  8002d7:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8002db:	74 16                	je     8002f3 <_main+0xd9>
  8002dd:	68 34 40 80 00       	push   $0x804034
  8002e2:	68 02 40 80 00       	push   $0x804002
  8002e7:	6a 2a                	push   $0x2a
  8002e9:	68 17 40 80 00       	push   $0x804017
  8002ee:	e8 0b 0a 00 00       	call   800cfe <_panic>
#endif

	/*[3] GET SHARED VARs*/
	//Get the cons_mutex ownerID
	int* consMutexOwnerID = sget(parentenvID, "cons_mutex ownerID") ;
  8002f3:	83 ec 08             	sub    $0x8,%esp
  8002f6:	68 3d 40 80 00       	push   $0x80403d
  8002fb:	ff 75 ec             	pushl  -0x14(%ebp)
  8002fe:	e8 e6 22 00 00       	call   8025e9 <sget>
  800303:	83 c4 10             	add    $0x10,%esp
  800306:	89 45 e0             	mov    %eax,-0x20(%ebp)
	assert(*consMutexOwnerID == myEnv->env_parent_id);
  800309:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80030c:	8b 10                	mov    (%eax),%edx
  80030e:	a1 20 50 80 00       	mov    0x805020,%eax
  800313:	8b 40 0c             	mov    0xc(%eax),%eax
  800316:	39 c2                	cmp    %eax,%edx
  800318:	74 16                	je     800330 <_main+0x116>
  80031a:	68 50 40 80 00       	push   $0x804050
  80031f:	68 02 40 80 00       	push   $0x804002
  800324:	6a 30                	push   $0x30
  800326:	68 17 40 80 00       	push   $0x804017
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
  80033d:	68 7a 40 80 00       	push   $0x80407a
  800342:	50                   	push   %eax
  800343:	e8 17 37 00 00       	call   803a5f <ipc_connect>
  800348:	83 c4 10             	add    $0x10,%esp
  80034b:	89 45 dc             	mov    %eax,-0x24(%ebp)
	assert(consMutexHandle >= 0);
  80034e:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800352:	79 16                	jns    80036a <_main+0x150>
  800354:	68 85 40 80 00       	push   $0x804085
  800359:	68 02 40 80 00       	push   $0x804002
  80035e:	6a 37                	push   $0x37
  800360:	68 17 40 80 00       	push   $0x804017
  800365:	e8 94 09 00 00       	call   800cfe <_panic>
#endif

	//Get the shared array & its size
	int *numOfElements = NULL;
  80036a:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
	int *sharedArray = NULL;
  800371:	c7 45 d4 00 00 00 00 	movl   $0x0,-0x2c(%ebp)
	sharedArray = sget(parentenvID,"arr") ;
  800378:	83 ec 08             	sub    $0x8,%esp
  80037b:	68 9a 40 80 00       	push   $0x80409a
  800380:	ff 75 ec             	pushl  -0x14(%ebp)
  800383:	e8 61 22 00 00       	call   8025e9 <sget>
  800388:	83 c4 10             	add    $0x10,%esp
  80038b:	89 45 d4             	mov    %eax,-0x2c(%ebp)
	numOfElements = sget(parentenvID,"arrSize") ;
  80038e:	83 ec 08             	sub    $0x8,%esp
  800391:	68 9e 40 80 00       	push   $0x80409e
  800396:	ff 75 ec             	pushl  -0x14(%ebp)
  800399:	e8 4b 22 00 00       	call   8025e9 <sget>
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
  8003b2:	68 a6 40 80 00       	push   $0x8040a6
  8003b7:	e8 77 21 00 00       	call   802533 <smalloc>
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
  80044d:	e8 8e 34 00 00       	call   8038e0 <ipc_receive>
  800452:	83 c4 10             	add    $0x10,%esp
  800455:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	assert(ret == 0);
  800458:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80045c:	74 16                	je     800474 <_main+0x25a>
  80045e:	68 34 40 80 00       	push   $0x804034
  800463:	68 02 40 80 00       	push   $0x804002
  800468:	6a 5a                	push   $0x5a
  80046a:	68 17 40 80 00       	push   $0x804017
  80046f:	e8 8a 08 00 00       	call   800cfe <_panic>
#endif
	{
		cprintf("Stats Calculations are Finished!!!!\n") ;
  800474:	83 ec 0c             	sub    $0xc,%esp
  800477:	68 b0 40 80 00       	push   $0x8040b0
  80047c:	e8 4b 0b 00 00       	call   800fcc <cprintf>
  800481:	83 c4 10             	add    $0x10,%esp
		cprintf("will share the results & notify the master now...\n");
  800484:	83 ec 0c             	sub    $0xc,%esp
  800487:	68 d8 40 80 00       	push   $0x8040d8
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
  80049b:	e8 50 36 00 00       	call   803af0 <ipc_disconnect>
  8004a0:	83 c4 10             	add    $0x10,%esp
	consMutexHandle = ipc_connect(myEnv->env_parent_id, "cons_mutex", MB_SENDER);
  8004a3:	a1 20 50 80 00       	mov    0x805020,%eax
  8004a8:	8b 40 0c             	mov    0xc(%eax),%eax
  8004ab:	83 ec 04             	sub    $0x4,%esp
  8004ae:	6a 02                	push   $0x2
  8004b0:	68 7a 40 80 00       	push   $0x80407a
  8004b5:	50                   	push   %eax
  8004b6:	e8 a4 35 00 00       	call   803a5f <ipc_connect>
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
  8004dd:	e8 99 33 00 00       	call   80387b <ipc_send>
  8004e2:	83 c4 10             	add    $0x10,%esp
  8004e5:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	assert(ret == 0);
  8004e8:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8004ec:	74 16                	je     800504 <_main+0x2ea>
  8004ee:	68 34 40 80 00       	push   $0x804034
  8004f3:	68 02 40 80 00       	push   $0x804002
  8004f8:	6a 6a                	push   $0x6a
  8004fa:	68 17 40 80 00       	push   $0x804017
  8004ff:	e8 fa 07 00 00       	call   800cfe <_panic>
#endif

	/*[3] SHARE THE RESULTS & DECLARE FINISHING*/
	int64 *shMean, *shVar;
	int *shMin, *shMax, *shMed;
	shMean = smalloc("mean", sizeof(int64), 0) ; *shMean = mean;
  800504:	83 ec 04             	sub    $0x4,%esp
  800507:	6a 00                	push   $0x0
  800509:	6a 08                	push   $0x8
  80050b:	68 0b 41 80 00       	push   $0x80410b
  800510:	e8 1e 20 00 00       	call   802533 <smalloc>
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
  800536:	68 10 41 80 00       	push   $0x804110
  80053b:	e8 f3 1f 00 00       	call   802533 <smalloc>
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
  800561:	68 14 41 80 00       	push   $0x804114
  800566:	e8 c8 1f 00 00       	call   802533 <smalloc>
  80056b:	83 c4 10             	add    $0x10,%esp
  80056e:	89 45 c4             	mov    %eax,-0x3c(%ebp)
  800571:	8b 95 6c fe ff ff    	mov    -0x194(%ebp),%edx
  800577:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80057a:	89 10                	mov    %edx,(%eax)
	shMax = smalloc("max", sizeof(int), 0) ; *shMax = max;
  80057c:	83 ec 04             	sub    $0x4,%esp
  80057f:	6a 00                	push   $0x0
  800581:	6a 04                	push   $0x4
  800583:	68 18 41 80 00       	push   $0x804118
  800588:	e8 a6 1f 00 00       	call   802533 <smalloc>
  80058d:	83 c4 10             	add    $0x10,%esp
  800590:	89 45 c0             	mov    %eax,-0x40(%ebp)
  800593:	8b 95 68 fe ff ff    	mov    -0x198(%ebp),%edx
  800599:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80059c:	89 10                	mov    %edx,(%eax)
	shMed = smalloc("med", sizeof(int), 0) ; *shMed = med;
  80059e:	83 ec 04             	sub    $0x4,%esp
  8005a1:	6a 00                	push   $0x0
  8005a3:	6a 04                	push   $0x4
  8005a5:	68 1c 41 80 00       	push   $0x80411c
  8005aa:	e8 84 1f 00 00       	call   802533 <smalloc>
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
  8005c7:	e8 24 35 00 00       	call   803af0 <ipc_disconnect>
  8005cc:	83 c4 10             	add    $0x10,%esp
	consMutexHandle = ipc_connect(myEnv->env_parent_id, "cons_mutex", MB_RECEIVER);
  8005cf:	a1 20 50 80 00       	mov    0x805020,%eax
  8005d4:	8b 40 0c             	mov    0xc(%eax),%eax
  8005d7:	83 ec 04             	sub    $0x4,%esp
  8005da:	6a 03                	push   $0x3
  8005dc:	68 7a 40 80 00       	push   $0x80407a
  8005e1:	50                   	push   %eax
  8005e2:	e8 78 34 00 00       	call   803a5f <ipc_connect>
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
  800609:	e8 d2 32 00 00       	call   8038e0 <ipc_receive>
  80060e:	83 c4 10             	add    $0x10,%esp
  800611:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	assert(ret == 0);
  800614:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800618:	74 19                	je     800633 <_main+0x419>
  80061a:	68 34 40 80 00       	push   $0x804034
  80061f:	68 02 40 80 00       	push   $0x804002
  800624:	68 80 00 00 00       	push   $0x80
  800629:	68 17 40 80 00       	push   $0x804017
  80062e:	e8 cb 06 00 00       	call   800cfe <_panic>
#endif
	{
		cprintf("Stats app says GOOD BYE :)\n") ;
  800633:	83 ec 0c             	sub    $0xc,%esp
  800636:	68 20 41 80 00       	push   $0x804120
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
  80064a:	e8 a1 34 00 00       	call   803af0 <ipc_disconnect>
  80064f:	83 c4 10             	add    $0x10,%esp
	consMutexHandle = ipc_connect(myEnv->env_parent_id, "cons_mutex", MB_SENDER);
  800652:	a1 20 50 80 00       	mov    0x805020,%eax
  800657:	8b 40 0c             	mov    0xc(%eax),%eax
  80065a:	83 ec 04             	sub    $0x4,%esp
  80065d:	6a 02                	push   $0x2
  80065f:	68 7a 40 80 00       	push   $0x80407a
  800664:	50                   	push   %eax
  800665:	e8 f5 33 00 00       	call   803a5f <ipc_connect>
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
  80068c:	e8 ea 31 00 00       	call   80387b <ipc_send>
  800691:	83 c4 10             	add    $0x10,%esp
  800694:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	assert(ret == 0);
  800697:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80069b:	74 19                	je     8006b6 <_main+0x49c>
  80069d:	68 34 40 80 00       	push   $0x804034
  8006a2:	68 02 40 80 00       	push   $0x804002
  8006a7:	68 8f 00 00 00       	push   $0x8f
  8006ac:	68 17 40 80 00       	push   $0x804017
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
  8006de:	e8 98 31 00 00       	call   80387b <ipc_send>
  8006e3:	83 c4 10             	add    $0x10,%esp
  8006e6:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	assert(ret == 0);
  8006e9:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8006ed:	74 19                	je     800708 <_main+0x4ee>
  8006ef:	68 34 40 80 00       	push   $0x804034
  8006f4:	68 02 40 80 00       	push   $0x804002
  8006f9:	68 9a 00 00 00       	push   $0x9a
  8006fe:	68 17 40 80 00       	push   $0x804017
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
  8009a1:	e8 6a 32 00 00       	call   803c10 <__divdi3>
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
  800a68:	e8 a3 31 00 00       	call   803c10 <__divdi3>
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
  800a8d:	e8 90 1f 00 00       	call   802a22 <sys_getenvindex>
  800a92:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800a95:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800a98:	89 d0                	mov    %edx,%eax
  800a9a:	c1 e0 03             	shl    $0x3,%eax
  800a9d:	01 d0                	add    %edx,%eax
  800a9f:	c1 e0 07             	shl    $0x7,%eax
  800aa2:	01 d0                	add    %edx,%eax
  800aa4:	c1 e0 02             	shl    $0x2,%eax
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
  800afe:	bb b7 42 80 00       	mov    $0x8042b7,%ebx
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
  800b36:	e8 e7 20 00 00       	call   802c22 <sys_utilities>
  800b3b:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800b3e:	e8 67 1c 00 00       	call   8027aa <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800b43:	83 ec 0c             	sub    $0xc,%esp
  800b46:	68 54 41 80 00       	push   $0x804154
  800b4b:	e8 7c 04 00 00       	call   800fcc <cprintf>
  800b50:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800b53:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800b56:	85 c0                	test   %eax,%eax
  800b58:	74 58                	je     800bb2 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800b5a:	e8 e1 20 00 00       	call   802c40 <sys_get_optimal_num_faults>
  800b5f:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800b62:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800b68:	bb 1b 43 80 00       	mov    $0x80431b,%ebx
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
  800b95:	e8 88 20 00 00       	call   802c22 <sys_utilities>
  800b9a:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800b9d:	83 ec 08             	sub    $0x8,%esp
  800ba0:	ff 75 dc             	pushl  -0x24(%ebp)
  800ba3:	68 7c 41 80 00       	push   $0x80417c
  800ba8:	e8 1f 04 00 00       	call   800fcc <cprintf>
  800bad:	83 c4 10             	add    $0x10,%esp
  800bb0:	eb 59                	jmp    800c0b <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800bb2:	a1 20 50 80 00       	mov    0x805020,%eax
  800bb7:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  800bbd:	a1 20 50 80 00       	mov    0x805020,%eax
  800bc2:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800bc8:	83 ec 04             	sub    $0x4,%esp
  800bcb:	52                   	push   %edx
  800bcc:	50                   	push   %eax
  800bcd:	68 a0 41 80 00       	push   $0x8041a0
  800bd2:	e8 f5 03 00 00       	call   800fcc <cprintf>
  800bd7:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800bda:	a1 20 50 80 00       	mov    0x805020,%eax
  800bdf:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  800be5:	a1 20 50 80 00       	mov    0x805020,%eax
  800bea:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  800bf0:	a1 20 50 80 00       	mov    0x805020,%eax
  800bf5:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  800bfb:	51                   	push   %ecx
  800bfc:	52                   	push   %edx
  800bfd:	50                   	push   %eax
  800bfe:	68 cc 41 80 00       	push   $0x8041cc
  800c03:	e8 c4 03 00 00       	call   800fcc <cprintf>
  800c08:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800c0b:	a1 20 50 80 00       	mov    0x805020,%eax
  800c10:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  800c16:	83 ec 08             	sub    $0x8,%esp
  800c19:	50                   	push   %eax
  800c1a:	68 29 42 80 00       	push   $0x804229
  800c1f:	e8 a8 03 00 00       	call   800fcc <cprintf>
  800c24:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800c27:	83 ec 0c             	sub    $0xc,%esp
  800c2a:	68 42 42 80 00       	push   $0x804242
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
  800c59:	68 5e 42 80 00       	push   $0x80425e
  800c5e:	e8 69 03 00 00       	call   800fcc <cprintf>
  800c63:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800c66:	ff 45 e4             	incl   -0x1c(%ebp)
  800c69:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800c6d:	7e d1                	jle    800c40 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800c6f:	83 ec 0c             	sub    $0xc,%esp
  800c72:	68 6d 42 80 00       	push   $0x80426d
  800c77:	e8 50 03 00 00       	call   800fcc <cprintf>
  800c7c:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800c7f:	a1 20 50 80 00       	mov    0x805020,%eax
  800c84:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  800c8a:	83 ec 08             	sub    $0x8,%esp
  800c8d:	50                   	push   %eax
  800c8e:	68 74 42 80 00       	push   $0x804274
  800c93:	e8 34 03 00 00       	call   800fcc <cprintf>
  800c98:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800c9b:	a1 20 50 80 00       	mov    0x805020,%eax
  800ca0:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  800ca6:	83 ec 08             	sub    $0x8,%esp
  800ca9:	50                   	push   %eax
  800caa:	68 94 42 80 00       	push   $0x804294
  800caf:	e8 18 03 00 00       	call   800fcc <cprintf>
  800cb4:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800cb7:	83 ec 0c             	sub    $0xc,%esp
  800cba:	68 54 41 80 00       	push   $0x804154
  800cbf:	e8 08 03 00 00       	call   800fcc <cprintf>
  800cc4:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800cc7:	e8 f8 1a 00 00       	call   8027c4 <sys_unlock_cons>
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
  800ce5:	e8 04 1d 00 00       	call   8029ee <sys_destroy_env>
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
  800cf6:	e8 59 1d 00 00       	call   802a54 <sys_exit_env>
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
  800d1f:	68 80 43 80 00       	push   $0x804380
  800d24:	e8 a3 02 00 00       	call   800fcc <cprintf>
  800d29:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800d2c:	a1 04 50 80 00       	mov    0x805004,%eax
  800d31:	83 ec 0c             	sub    $0xc,%esp
  800d34:	ff 75 0c             	pushl  0xc(%ebp)
  800d37:	ff 75 08             	pushl  0x8(%ebp)
  800d3a:	50                   	push   %eax
  800d3b:	68 88 43 80 00       	push   $0x804388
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
  800d61:	68 b0 43 80 00       	push   $0x8043b0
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
  800d90:	68 b4 43 80 00       	push   $0x8043b4
  800d95:	6a 26                	push   $0x26
  800d97:	68 00 44 80 00       	push   $0x804400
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
  800e65:	68 0c 44 80 00       	push   $0x80440c
  800e6a:	6a 3a                	push   $0x3a
  800e6c:	68 00 44 80 00       	push   $0x804400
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
  800ed8:	68 60 44 80 00       	push   $0x804460
  800edd:	6a 44                	push   $0x44
  800edf:	68 00 44 80 00       	push   $0x804400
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
  800f37:	e8 2a 18 00 00       	call   802766 <sys_cputs>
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
  800fb5:	e8 ac 17 00 00       	call   802766 <sys_cputs>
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
  801044:	e8 61 17 00 00       	call   8027aa <sys_lock_cons>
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
  801064:	e8 5b 17 00 00       	call   8027c4 <sys_unlock_cons>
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
  8010ae:	e8 c5 2c 00 00       	call   803d78 <__udivdi3>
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
  8010fe:	e8 85 2d 00 00       	call   803e88 <__umoddi3>
  801103:	83 c4 10             	add    $0x10,%esp
  801106:	05 d4 46 80 00       	add    $0x8046d4,%eax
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
  801259:	8b 04 85 f8 46 80 00 	mov    0x8046f8(,%eax,4),%eax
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
  80133a:	8b 34 9d 40 45 80 00 	mov    0x804540(,%ebx,4),%esi
  801341:	85 f6                	test   %esi,%esi
  801343:	75 19                	jne    80135e <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  801345:	53                   	push   %ebx
  801346:	68 e5 46 80 00       	push   $0x8046e5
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
  80135f:	68 ee 46 80 00       	push   $0x8046ee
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
  80138c:	be f1 46 80 00       	mov    $0x8046f1,%esi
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
  801ec0:	e8 e9 0d 00 00       	call   802cae <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801ec5:	e8 93 0c 00 00       	call   802b5d <sys_get_uheap_strategy>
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
  801f25:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801f2c:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801f31:	74 1d                	je     801f50 <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  801f33:	8b 45 08             	mov    0x8(%ebp),%eax
  801f36:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801f3d:	8b 55 08             	mov    0x8(%ebp),%edx
  801f40:	8b 14 95 a0 51 98 00 	mov    0x9851a0(,%edx,4),%edx
  801f47:	89 14 85 a0 51 98 00 	mov    %edx,0x9851a0(,%eax,4)
  801f4e:	eb 0f                	jmp    801f5f <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  801f50:	8b 45 08             	mov    0x8(%ebp),%eax
  801f53:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  801f5a:	a3 0c 50 80 00       	mov    %eax,0x80500c

    if (uprev[curgap] != UMAXXING)
  801f5f:	8b 45 08             	mov    0x8(%ebp),%eax
  801f62:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  801f69:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801f6e:	74 1d                	je     801f8d <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  801f70:	8b 45 08             	mov    0x8(%ebp),%eax
  801f73:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  801f7a:	8b 55 08             	mov    0x8(%ebp),%edx
  801f7d:	8b 14 95 80 51 90 00 	mov    0x905180(,%edx,4),%edx
  801f84:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)
  801f8b:	eb 0f                	jmp    801f9c <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  801f8d:	8b 45 08             	mov    0x8(%ebp),%eax
  801f90:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801f97:	a3 08 50 80 00       	mov    %eax,0x805008

    unext[curgap] = UMAXXING;
  801f9c:	8b 45 08             	mov    0x8(%ebp),%eax
  801f9f:	c7 04 85 80 51 90 00 	movl   $0xa0000000,0x905180(,%eax,4)
  801fa6:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  801faa:	8b 45 08             	mov    0x8(%ebp),%eax
  801fad:	c7 04 85 a0 51 98 00 	movl   $0xa0000000,0x9851a0(,%eax,4)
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
  801fc4:	89 14 85 a0 51 98 00 	mov    %edx,0x9851a0(,%eax,4)

    if (idxafter == UMAXXING)
  801fcb:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  801fd2:	75 1a                	jne    801fee <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  801fd4:	8b 15 08 50 80 00    	mov    0x805008,%edx
  801fda:	8b 45 0c             	mov    0xc(%ebp),%eax
  801fdd:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)
        UFirstGap = curgap;
  801fe4:	8b 45 0c             	mov    0xc(%ebp),%eax
  801fe7:	a3 08 50 80 00       	mov    %eax,0x805008
  801fec:	eb 21                	jmp    80200f <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  801fee:	8b 45 08             	mov    0x8(%ebp),%eax
  801ff1:	8b 14 85 80 51 90 00 	mov    0x905180(,%eax,4),%edx
  801ff8:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ffb:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)
        unext[idxafter] = curgap;
  802002:	8b 45 08             	mov    0x8(%ebp),%eax
  802005:	8b 55 0c             	mov    0xc(%ebp),%edx
  802008:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  80200f:	8b 45 0c             	mov    0xc(%ebp),%eax
  802012:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  802019:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  80201e:	74 16                	je     802036 <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  802020:	8b 45 0c             	mov    0xc(%ebp),%eax
  802023:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  80202a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80202d:	89 14 85 a0 51 98 00 	mov    %edx,0x9851a0(,%eax,4)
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
  80204f:	e8 7b 00 00 00       	call   8020cf <malloc>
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
  80207b:	c7 04 85 c0 51 a0 00 	movl   $0x1,0xa051c0(,%eax,4)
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
	va = (void*)ROUNDDOWN((uint32)va, PAGE_SIZE);
  802091:	8b 45 08             	mov    0x8(%ebp),%eax
  802094:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802097:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80209a:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  80209f:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 index = ugetindex(va);
  8020a2:	ff 75 08             	pushl  0x8(%ebp)
  8020a5:	e8 46 fe ff ff       	call   801ef0 <ugetindex>
  8020aa:	83 c4 04             	add    $0x4,%esp
  8020ad:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 0;
  8020b0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8020b3:	c7 04 85 c0 51 a0 00 	movl   $0x0,0xa051c0(,%eax,4)
  8020ba:	00 00 00 00 
	free(va);
  8020be:	83 ec 0c             	sub    $0xc,%esp
  8020c1:	ff 75 08             	pushl  0x8(%ebp)
  8020c4:	e8 50 02 00 00       	call   802319 <free>
  8020c9:	83 c4 10             	add    $0x10,%esp
}
  8020cc:	90                   	nop
  8020cd:	c9                   	leave  
  8020ce:	c3                   	ret    

008020cf <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  8020cf:	55                   	push   %ebp
  8020d0:	89 e5                	mov    %esp,%ebp
  8020d2:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8020d5:	e8 d7 fd ff ff       	call   801eb1 <uheap_init>
	if (size == 0) return NULL ;
  8020da:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8020de:	75 0a                	jne    8020ea <malloc+0x1b>
  8020e0:	b8 00 00 00 00       	mov    $0x0,%eax
  8020e5:	e9 2d 02 00 00       	jmp    802317 <malloc+0x248>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  8020ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8020ed:	83 c0 0a             	add    $0xa,%eax
  8020f0:	3d 00 08 00 00       	cmp    $0x800,%eax
  8020f5:	77 13                	ja     80210a <malloc+0x3b>
  8020f7:	83 ec 0c             	sub    $0xc,%esp
  8020fa:	ff 75 08             	pushl  0x8(%ebp)
  8020fd:	e8 66 0c 00 00       	call   802d68 <alloc_block>
  802102:	83 c4 10             	add    $0x10,%esp
  802105:	e9 0d 02 00 00       	jmp    802317 <malloc+0x248>
	size = ROUNDUP(size, PAGE_SIZE);
  80210a:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  802111:	8b 55 08             	mov    0x8(%ebp),%edx
  802114:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802117:	01 d0                	add    %edx,%eax
  802119:	48                   	dec    %eax
  80211a:	89 45 e8             	mov    %eax,-0x18(%ebp)
  80211d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802120:	ba 00 00 00 00       	mov    $0x0,%edx
  802125:	f7 75 ec             	divl   -0x14(%ebp)
  802128:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80212b:	29 d0                	sub    %edx,%eax
  80212d:	89 45 08             	mov    %eax,0x8(%ebp)
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  802130:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  802137:	76 0a                	jbe    802143 <malloc+0x74>
  802139:	b8 00 00 00 00       	mov    $0x0,%eax
  80213e:	e9 d4 01 00 00       	jmp    802317 <malloc+0x248>
	uint32 cur, mx = UMAXXING;
  802143:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  80214a:	a1 08 50 80 00       	mov    0x805008,%eax
  80214f:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802152:	eb 4b                	jmp    80219f <malloc+0xd0>
	{
		if(usz[cur] == size){
  802154:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802157:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  80215e:	3b 45 08             	cmp    0x8(%ebp),%eax
  802161:	75 08                	jne    80216b <malloc+0x9c>
			mx = cur;
  802163:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802166:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  802169:	eb 3d                	jmp    8021a8 <malloc+0xd9>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  80216b:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  802172:	74 18                	je     80218c <malloc+0xbd>
  802174:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802177:	8b 14 85 60 51 88 00 	mov    0x885160(,%eax,4),%edx
  80217e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802181:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  802188:	39 c2                	cmp    %eax,%edx
  80218a:	73 06                	jae    802192 <malloc+0xc3>
  80218c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80218f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	size = ROUNDUP(size, PAGE_SIZE);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  802192:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802195:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  80219c:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80219f:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  8021a6:	75 ac                	jne    802154 <malloc+0x85>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  8021a8:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  8021af:	0f 84 a3 00 00 00    	je     802258 <malloc+0x189>
  8021b5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8021b8:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  8021bf:	3b 45 08             	cmp    0x8(%ebp),%eax
  8021c2:	0f 86 90 00 00 00    	jbe    802258 <malloc+0x189>
		uint32 ret = ugetaddr(mx);
  8021c8:	83 ec 0c             	sub    $0xc,%esp
  8021cb:	ff 75 f0             	pushl  -0x10(%ebp)
  8021ce:	e8 3c fd ff ff       	call   801f0f <ugetaddr>
  8021d3:	83 c4 10             	add    $0x10,%esp
  8021d6:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  8021d9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8021dc:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  8021e3:	2b 45 08             	sub    0x8(%ebp),%eax
  8021e6:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  8021e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8021ec:	c1 e8 0c             	shr    $0xc,%eax
  8021ef:	89 c2                	mov    %eax,%edx
  8021f1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8021f4:	01 d0                	add    %edx,%eax
  8021f6:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  8021f9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8021fc:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  802203:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  802206:	83 ec 0c             	sub    $0xc,%esp
  802209:	ff 75 f0             	pushl  -0x10(%ebp)
  80220c:	e8 0e fd ff ff       	call   801f1f <uremgap>
  802211:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  802214:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802217:	8b 55 08             	mov    0x8(%ebp),%edx
  80221a:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
		usz[newadd] = newsz;
  802221:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802224:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802227:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
		uaddgap(prv, newadd);
  80222e:	83 ec 08             	sub    $0x8,%esp
  802231:	ff 75 dc             	pushl  -0x24(%ebp)
  802234:	ff 75 d8             	pushl  -0x28(%ebp)
  802237:	e8 7f fd ff ff       	call   801fbb <uaddgap>
  80223c:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  80223f:	83 ec 08             	sub    $0x8,%esp
  802242:	ff 75 08             	pushl  0x8(%ebp)
  802245:	ff 75 e4             	pushl  -0x1c(%ebp)
  802248:	e8 45 0a 00 00       	call   802c92 <sys_allocate_user_mem>
  80224d:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  802250:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802253:	e9 bf 00 00 00       	jmp    802317 <malloc+0x248>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  802258:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  80225f:	74 51                	je     8022b2 <malloc+0x1e3>
  802261:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802264:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  80226b:	3b 45 08             	cmp    0x8(%ebp),%eax
  80226e:	75 42                	jne    8022b2 <malloc+0x1e3>
		uint32 ret = ugetaddr(mx);
  802270:	83 ec 0c             	sub    $0xc,%esp
  802273:	ff 75 f0             	pushl  -0x10(%ebp)
  802276:	e8 94 fc ff ff       	call   801f0f <ugetaddr>
  80227b:	83 c4 10             	add    $0x10,%esp
  80227e:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  802281:	83 ec 0c             	sub    $0xc,%esp
  802284:	ff 75 f0             	pushl  -0x10(%ebp)
  802287:	e8 93 fc ff ff       	call   801f1f <uremgap>
  80228c:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  80228f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802292:	8b 55 08             	mov    0x8(%ebp),%edx
  802295:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
		sys_allocate_user_mem(ret, size);
  80229c:	83 ec 08             	sub    $0x8,%esp
  80229f:	ff 75 08             	pushl  0x8(%ebp)
  8022a2:	ff 75 d4             	pushl  -0x2c(%ebp)
  8022a5:	e8 e8 09 00 00       	call   802c92 <sys_allocate_user_mem>
  8022aa:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8022ad:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8022b0:	eb 65                	jmp    802317 <malloc+0x248>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  8022b2:	a1 4c 50 80 00       	mov    0x80504c,%eax
  8022b7:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  8022bc:	29 c2                	sub    %eax,%edx
  8022be:	89 d0                	mov    %edx,%eax
  8022c0:	3b 45 08             	cmp    0x8(%ebp),%eax
  8022c3:	73 07                	jae    8022cc <malloc+0x1fd>
  8022c5:	b8 00 00 00 00       	mov    $0x0,%eax
  8022ca:	eb 4b                	jmp    802317 <malloc+0x248>
		uint32 ret = uheapPageAllocBreak;
  8022cc:	a1 4c 50 80 00       	mov    0x80504c,%eax
  8022d1:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  8022d4:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8022d7:	83 ec 0c             	sub    $0xc,%esp
  8022da:	50                   	push   %eax
  8022db:	e8 10 fc ff ff       	call   801ef0 <ugetindex>
  8022e0:	83 c4 10             	add    $0x10,%esp
  8022e3:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  8022e6:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8022e9:	8b 55 08             	mov    0x8(%ebp),%edx
  8022ec:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
		uheapPageAllocBreak += size;
  8022f3:	8b 15 4c 50 80 00    	mov    0x80504c,%edx
  8022f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8022fc:	01 d0                	add    %edx,%eax
  8022fe:	a3 4c 50 80 00       	mov    %eax,0x80504c
		sys_allocate_user_mem(ret, size);
  802303:	83 ec 08             	sub    $0x8,%esp
  802306:	ff 75 08             	pushl  0x8(%ebp)
  802309:	ff 75 d0             	pushl  -0x30(%ebp)
  80230c:	e8 81 09 00 00       	call   802c92 <sys_allocate_user_mem>
  802311:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  802314:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  802317:	c9                   	leave  
  802318:	c3                   	ret    

00802319 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  802319:	55                   	push   %ebp
  80231a:	89 e5                	mov    %esp,%ebp
  80231c:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  80231f:	8b 45 08             	mov    0x8(%ebp),%eax
  802322:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  802325:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802328:	85 c0                	test   %eax,%eax
  80232a:	0f 89 fd 01 00 00    	jns    80252d <free+0x214>
  802330:	a1 4c 50 80 00       	mov    0x80504c,%eax
  802335:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  802338:	0f 83 ef 01 00 00    	jae    80252d <free+0x214>
  80233e:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  802342:	0f 84 e5 01 00 00    	je     80252d <free+0x214>
	uint32 index = ugetindex((void*)va);
  802348:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80234b:	50                   	push   %eax
  80234c:	e8 9f fb ff ff       	call   801ef0 <ugetindex>
  802351:	83 c4 04             	add    $0x4,%esp
  802354:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  802357:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80235a:	8b 04 85 c0 51 a0 00 	mov    0xa051c0(,%eax,4),%eax
  802361:	85 c0                	test   %eax,%eax
  802363:	74 13                	je     802378 <free+0x5f>
		free_block(virtual_address);
  802365:	83 ec 0c             	sub    $0xc,%esp
  802368:	ff 75 08             	pushl  0x8(%ebp)
  80236b:	e8 ae 0e 00 00       	call   80321e <free_block>
  802370:	83 c4 10             	add    $0x10,%esp
		return;
  802373:	e9 b9 01 00 00       	jmp    802531 <free+0x218>
	}
	uint32 size = usz[index];
  802378:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80237b:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  802382:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  802385:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802388:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  80238b:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  802392:	a1 08 50 80 00       	mov    0x805008,%eax
  802397:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80239a:	eb 1b                	jmp    8023b7 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  80239c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80239f:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8023a2:	73 1e                	jae    8023c2 <free+0xa9>
  8023a4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8023a7:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  8023aa:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8023ad:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  8023b4:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8023b7:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  8023be:	75 dc                	jne    80239c <free+0x83>
  8023c0:	eb 01                	jmp    8023c3 <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  8023c2:	90                   	nop
	}
	uaddgap(insertidx, cur);
  8023c3:	83 ec 08             	sub    $0x8,%esp
  8023c6:	ff 75 e0             	pushl  -0x20(%ebp)
  8023c9:	ff 75 f0             	pushl  -0x10(%ebp)
  8023cc:	e8 ea fb ff ff       	call   801fbb <uaddgap>
  8023d1:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  8023d4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8023d7:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  8023de:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  8023e1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8023e4:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  8023eb:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  8023ee:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  8023f5:	74 55                	je     80244c <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  8023f7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8023fa:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  802401:	c1 e8 0c             	shr    $0xc,%eax
  802404:	89 c2                	mov    %eax,%edx
  802406:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802409:	01 d0                	add    %edx,%eax
  80240b:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  80240e:	75 3c                	jne    80244c <free+0x133>
			usz[cur] += usz[nxt];
  802410:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802413:	8b 14 85 60 51 88 00 	mov    0x885160(,%eax,4),%edx
  80241a:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80241d:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  802424:	01 c2                	add    %eax,%edx
  802426:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802429:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
			usz[nxt] = 0;
  802430:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802433:	c7 04 85 60 51 88 00 	movl   $0x0,0x885160(,%eax,4)
  80243a:	00 00 00 00 
			uremgap(nxt);
  80243e:	83 ec 0c             	sub    $0xc,%esp
  802441:	ff 75 dc             	pushl  -0x24(%ebp)
  802444:	e8 d6 fa ff ff       	call   801f1f <uremgap>
  802449:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  80244c:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  802453:	74 5b                	je     8024b0 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  802455:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802458:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  80245f:	c1 e8 0c             	shr    $0xc,%eax
  802462:	89 c2                	mov    %eax,%edx
  802464:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802467:	01 d0                	add    %edx,%eax
  802469:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80246c:	75 42                	jne    8024b0 <free+0x197>
			usz[prv] += usz[cur];
  80246e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802471:	8b 14 85 60 51 88 00 	mov    0x885160(,%eax,4),%edx
  802478:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80247b:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  802482:	01 c2                	add    %eax,%edx
  802484:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802487:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
			usz[cur] = 0;
  80248e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802491:	c7 04 85 60 51 88 00 	movl   $0x0,0x885160(,%eax,4)
  802498:	00 00 00 00 
			uremgap(cur);
  80249c:	83 ec 0c             	sub    $0xc,%esp
  80249f:	ff 75 e0             	pushl  -0x20(%ebp)
  8024a2:	e8 78 fa ff ff       	call   801f1f <uremgap>
  8024a7:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  8024aa:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8024ad:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  8024b0:	83 ec 08             	sub    $0x8,%esp
  8024b3:	ff 75 e4             	pushl  -0x1c(%ebp)
  8024b6:	ff 75 ec             	pushl  -0x14(%ebp)
  8024b9:	e8 b8 07 00 00       	call   802c76 <sys_free_user_mem>
  8024be:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  8024c1:	eb 5c                	jmp    80251f <free+0x206>
		uint32 tmp = ULastGap;
  8024c3:	a1 0c 50 80 00       	mov    0x80500c,%eax
  8024c8:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  8024cb:	83 ec 0c             	sub    $0xc,%esp
  8024ce:	ff 75 d4             	pushl  -0x2c(%ebp)
  8024d1:	e8 39 fa ff ff       	call   801f0f <ugetaddr>
  8024d6:	83 c4 10             	add    $0x10,%esp
  8024d9:	89 c2                	mov    %eax,%edx
  8024db:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8024de:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  8024e5:	01 c2                	add    %eax,%edx
  8024e7:	a1 4c 50 80 00       	mov    0x80504c,%eax
  8024ec:	39 c2                	cmp    %eax,%edx
  8024ee:	75 40                	jne    802530 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  8024f0:	83 ec 0c             	sub    $0xc,%esp
  8024f3:	ff 75 d4             	pushl  -0x2c(%ebp)
  8024f6:	e8 14 fa ff ff       	call   801f0f <ugetaddr>
  8024fb:	83 c4 10             	add    $0x10,%esp
  8024fe:	a3 4c 50 80 00       	mov    %eax,0x80504c
		uremgap(tmp);
  802503:	83 ec 0c             	sub    $0xc,%esp
  802506:	ff 75 d4             	pushl  -0x2c(%ebp)
  802509:	e8 11 fa ff ff       	call   801f1f <uremgap>
  80250e:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  802511:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802514:	c7 04 85 60 51 88 00 	movl   $0x0,0x885160(,%eax,4)
  80251b:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  80251f:	a1 0c 50 80 00       	mov    0x80500c,%eax
  802524:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  802529:	75 98                	jne    8024c3 <free+0x1aa>
  80252b:	eb 04                	jmp    802531 <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  80252d:	90                   	nop
  80252e:	eb 01                	jmp    802531 <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  802530:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  802531:	c9                   	leave  
  802532:	c3                   	ret    

00802533 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  802533:	55                   	push   %ebp
  802534:	89 e5                	mov    %esp,%ebp
  802536:	83 ec 38             	sub    $0x38,%esp
  802539:	8b 45 10             	mov    0x10(%ebp),%eax
  80253c:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  80253f:	e8 6d f9 ff ff       	call   801eb1 <uheap_init>
	if (size == 0) return NULL ;
  802544:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802548:	75 0a                	jne    802554 <smalloc+0x21>
  80254a:	b8 00 00 00 00       	mov    $0x0,%eax
  80254f:	e9 93 00 00 00       	jmp    8025e7 <smalloc+0xb4>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  802554:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  80255b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80255e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802561:	01 d0                	add    %edx,%eax
  802563:	48                   	dec    %eax
  802564:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802567:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80256a:	ba 00 00 00 00       	mov    $0x0,%edx
  80256f:	f7 75 f4             	divl   -0xc(%ebp)
  802572:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802575:	29 d0                	sub    %edx,%eax
  802577:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  80257a:	83 ec 0c             	sub    $0xc,%esp
  80257d:	ff 75 ec             	pushl  -0x14(%ebp)
  802580:	e8 4a fb ff ff       	call   8020cf <malloc>
  802585:	83 c4 10             	add    $0x10,%esp
  802588:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  80258b:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80258f:	75 07                	jne    802598 <smalloc+0x65>
  802591:	b8 00 00 00 00       	mov    $0x0,%eax
  802596:	eb 4f                	jmp    8025e7 <smalloc+0xb4>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  802598:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  80259c:	ff 75 e8             	pushl  -0x18(%ebp)
  80259f:	50                   	push   %eax
  8025a0:	ff 75 0c             	pushl  0xc(%ebp)
  8025a3:	ff 75 08             	pushl  0x8(%ebp)
  8025a6:	e8 87 03 00 00       	call   802932 <sys_create_shared_object>
  8025ab:	83 c4 10             	add    $0x10,%esp
  8025ae:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret<=0){
  8025b1:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8025b5:	7f 15                	jg     8025cc <smalloc+0x99>
		free(va);
  8025b7:	83 ec 0c             	sub    $0xc,%esp
  8025ba:	ff 75 e8             	pushl  -0x18(%ebp)
  8025bd:	e8 57 fd ff ff       	call   802319 <free>
  8025c2:	83 c4 10             	add    $0x10,%esp
		return NULL;
  8025c5:	b8 00 00 00 00       	mov    $0x0,%eax
  8025ca:	eb 1b                	jmp    8025e7 <smalloc+0xb4>
	}
	Shared_ID[ugetindex(va)]=ret;
  8025cc:	83 ec 0c             	sub    $0xc,%esp
  8025cf:	ff 75 e8             	pushl  -0x18(%ebp)
  8025d2:	e8 19 f9 ff ff       	call   801ef0 <ugetindex>
  8025d7:	83 c4 10             	add    $0x10,%esp
  8025da:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8025dd:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
	return va;
  8025e4:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  8025e7:	c9                   	leave  
  8025e8:	c3                   	ret    

008025e9 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  8025e9:	55                   	push   %ebp
  8025ea:	89 e5                	mov    %esp,%ebp
  8025ec:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8025ef:	e8 bd f8 ff ff       	call   801eb1 <uheap_init>
	//==============================================================
	int size = 0;
  8025f4:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int id = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  8025fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8025fe:	83 ec 04             	sub    $0x4,%esp
  802601:	8d 55 e0             	lea    -0x20(%ebp),%edx
  802604:	52                   	push   %edx
  802605:	ff 75 0c             	pushl  0xc(%ebp)
  802608:	50                   	push   %eax
  802609:	e8 4e 03 00 00       	call   80295c <sys_get_share_info>
  80260e:	83 c4 10             	add    $0x10,%esp
  802611:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(id<=0) return NULL;
  802614:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802618:	7f 0a                	jg     802624 <sget+0x3b>
  80261a:	b8 00 00 00 00       	mov    $0x0,%eax
  80261f:	e9 91 00 00 00       	jmp    8026b5 <sget+0xcc>
	size = ROUNDUP(size, PAGE_SIZE);
  802624:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  80262b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80262e:	89 c2                	mov    %eax,%edx
  802630:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802633:	01 d0                	add    %edx,%eax
  802635:	48                   	dec    %eax
  802636:	89 45 ec             	mov    %eax,-0x14(%ebp)
  802639:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80263c:	ba 00 00 00 00       	mov    $0x0,%edx
  802641:	f7 75 f0             	divl   -0x10(%ebp)
  802644:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802647:	29 d0                	sub    %edx,%eax
  802649:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  80264c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80264f:	83 ec 0c             	sub    $0xc,%esp
  802652:	50                   	push   %eax
  802653:	e8 77 fa ff ff       	call   8020cf <malloc>
  802658:	83 c4 10             	add    $0x10,%esp
  80265b:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  80265e:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802662:	75 07                	jne    80266b <sget+0x82>
  802664:	b8 00 00 00 00       	mov    $0x0,%eax
  802669:	eb 4a                	jmp    8026b5 <sget+0xcc>
	int ret = sys_get_shared_object(id, va);
  80266b:	83 ec 08             	sub    $0x8,%esp
  80266e:	ff 75 e8             	pushl  -0x18(%ebp)
  802671:	ff 75 f4             	pushl  -0xc(%ebp)
  802674:	e8 01 03 00 00       	call   80297a <sys_get_shared_object>
  802679:	83 c4 10             	add    $0x10,%esp
  80267c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret){
  80267f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802683:	74 15                	je     80269a <sget+0xb1>
		free(va);
  802685:	83 ec 0c             	sub    $0xc,%esp
  802688:	ff 75 e8             	pushl  -0x18(%ebp)
  80268b:	e8 89 fc ff ff       	call   802319 <free>
  802690:	83 c4 10             	add    $0x10,%esp
		return NULL;
  802693:	b8 00 00 00 00       	mov    $0x0,%eax
  802698:	eb 1b                	jmp    8026b5 <sget+0xcc>
	}
	Shared_ID[ugetindex(va)]=id;
  80269a:	83 ec 0c             	sub    $0xc,%esp
  80269d:	ff 75 e8             	pushl  -0x18(%ebp)
  8026a0:	e8 4b f8 ff ff       	call   801ef0 <ugetindex>
  8026a5:	83 c4 10             	add    $0x10,%esp
  8026a8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8026ab:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
	return va;
  8026b2:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  8026b5:	c9                   	leave  
  8026b6:	c3                   	ret    

008026b7 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  8026b7:	55                   	push   %ebp
  8026b8:	89 e5                	mov    %esp,%ebp
  8026ba:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
  8026bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8026c0:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  8026c3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8026c6:	85 c0                	test   %eax,%eax
  8026c8:	79 6b                	jns    802735 <sfree+0x7e>
  8026ca:	a1 4c 50 80 00       	mov    0x80504c,%eax
  8026cf:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  8026d2:	73 61                	jae    802735 <sfree+0x7e>
  8026d4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8026d7:	25 ff 0f 00 00       	and    $0xfff,%eax
  8026dc:	85 c0                	test   %eax,%eax
  8026de:	75 55                	jne    802735 <sfree+0x7e>
	uint32 i = ugetindex(virtual_address);
  8026e0:	ff 75 08             	pushl  0x8(%ebp)
  8026e3:	e8 08 f8 ff ff       	call   801ef0 <ugetindex>
  8026e8:	83 c4 04             	add    $0x4,%esp
  8026eb:	89 45 f0             	mov    %eax,-0x10(%ebp)
	uint32 id = Shared_ID[i];
  8026ee:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8026f1:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  8026f8:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  8026fb:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8026ff:	74 37                	je     802738 <sfree+0x81>
  802701:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802704:	83 ec 08             	sub    $0x8,%esp
  802707:	ff 75 08             	pushl  0x8(%ebp)
  80270a:	50                   	push   %eax
  80270b:	e8 87 02 00 00       	call   802997 <sys_delete_shared_object>
  802710:	83 c4 10             	add    $0x10,%esp
  802713:	85 c0                	test   %eax,%eax
  802715:	75 21                	jne    802738 <sfree+0x81>
	Shared_ID[i]=0;
  802717:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80271a:	c7 04 85 40 51 80 00 	movl   $0x0,0x805140(,%eax,4)
  802721:	00 00 00 00 
	free(virtual_address);
  802725:	83 ec 0c             	sub    $0xc,%esp
  802728:	ff 75 08             	pushl  0x8(%ebp)
  80272b:	e8 e9 fb ff ff       	call   802319 <free>
  802730:	83 c4 10             	add    $0x10,%esp
  802733:	eb 04                	jmp    802739 <sfree+0x82>
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  802735:	90                   	nop
  802736:	eb 01                	jmp    802739 <sfree+0x82>
	uint32 i = ugetindex(virtual_address);
	uint32 id = Shared_ID[i];
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  802738:	90                   	nop
	Shared_ID[i]=0;
	free(virtual_address);
}
  802739:	c9                   	leave  
  80273a:	c3                   	ret    

0080273b <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  80273b:	55                   	push   %ebp
  80273c:	89 e5                	mov    %esp,%ebp
  80273e:	57                   	push   %edi
  80273f:	56                   	push   %esi
  802740:	53                   	push   %ebx
  802741:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  802744:	8b 45 08             	mov    0x8(%ebp),%eax
  802747:	8b 55 0c             	mov    0xc(%ebp),%edx
  80274a:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80274d:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802750:	8b 7d 18             	mov    0x18(%ebp),%edi
  802753:	8b 75 1c             	mov    0x1c(%ebp),%esi
  802756:	cd 30                	int    $0x30
  802758:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  80275b:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80275e:	83 c4 10             	add    $0x10,%esp
  802761:	5b                   	pop    %ebx
  802762:	5e                   	pop    %esi
  802763:	5f                   	pop    %edi
  802764:	5d                   	pop    %ebp
  802765:	c3                   	ret    

00802766 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  802766:	55                   	push   %ebp
  802767:	89 e5                	mov    %esp,%ebp
  802769:	83 ec 04             	sub    $0x4,%esp
  80276c:	8b 45 10             	mov    0x10(%ebp),%eax
  80276f:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  802772:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802775:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802779:	8b 45 08             	mov    0x8(%ebp),%eax
  80277c:	6a 00                	push   $0x0
  80277e:	51                   	push   %ecx
  80277f:	52                   	push   %edx
  802780:	ff 75 0c             	pushl  0xc(%ebp)
  802783:	50                   	push   %eax
  802784:	6a 00                	push   $0x0
  802786:	e8 b0 ff ff ff       	call   80273b <syscall>
  80278b:	83 c4 18             	add    $0x18,%esp
}
  80278e:	90                   	nop
  80278f:	c9                   	leave  
  802790:	c3                   	ret    

00802791 <sys_cgetc>:

int
sys_cgetc(void)
{
  802791:	55                   	push   %ebp
  802792:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  802794:	6a 00                	push   $0x0
  802796:	6a 00                	push   $0x0
  802798:	6a 00                	push   $0x0
  80279a:	6a 00                	push   $0x0
  80279c:	6a 00                	push   $0x0
  80279e:	6a 02                	push   $0x2
  8027a0:	e8 96 ff ff ff       	call   80273b <syscall>
  8027a5:	83 c4 18             	add    $0x18,%esp
}
  8027a8:	c9                   	leave  
  8027a9:	c3                   	ret    

008027aa <sys_lock_cons>:

void sys_lock_cons(void)
{
  8027aa:	55                   	push   %ebp
  8027ab:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  8027ad:	6a 00                	push   $0x0
  8027af:	6a 00                	push   $0x0
  8027b1:	6a 00                	push   $0x0
  8027b3:	6a 00                	push   $0x0
  8027b5:	6a 00                	push   $0x0
  8027b7:	6a 03                	push   $0x3
  8027b9:	e8 7d ff ff ff       	call   80273b <syscall>
  8027be:	83 c4 18             	add    $0x18,%esp
}
  8027c1:	90                   	nop
  8027c2:	c9                   	leave  
  8027c3:	c3                   	ret    

008027c4 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8027c4:	55                   	push   %ebp
  8027c5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8027c7:	6a 00                	push   $0x0
  8027c9:	6a 00                	push   $0x0
  8027cb:	6a 00                	push   $0x0
  8027cd:	6a 00                	push   $0x0
  8027cf:	6a 00                	push   $0x0
  8027d1:	6a 04                	push   $0x4
  8027d3:	e8 63 ff ff ff       	call   80273b <syscall>
  8027d8:	83 c4 18             	add    $0x18,%esp
}
  8027db:	90                   	nop
  8027dc:	c9                   	leave  
  8027dd:	c3                   	ret    

008027de <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8027de:	55                   	push   %ebp
  8027df:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8027e1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8027e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8027e7:	6a 00                	push   $0x0
  8027e9:	6a 00                	push   $0x0
  8027eb:	6a 00                	push   $0x0
  8027ed:	52                   	push   %edx
  8027ee:	50                   	push   %eax
  8027ef:	6a 08                	push   $0x8
  8027f1:	e8 45 ff ff ff       	call   80273b <syscall>
  8027f6:	83 c4 18             	add    $0x18,%esp
}
  8027f9:	c9                   	leave  
  8027fa:	c3                   	ret    

008027fb <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8027fb:	55                   	push   %ebp
  8027fc:	89 e5                	mov    %esp,%ebp
  8027fe:	56                   	push   %esi
  8027ff:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  802800:	8b 75 18             	mov    0x18(%ebp),%esi
  802803:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802806:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802809:	8b 55 0c             	mov    0xc(%ebp),%edx
  80280c:	8b 45 08             	mov    0x8(%ebp),%eax
  80280f:	56                   	push   %esi
  802810:	53                   	push   %ebx
  802811:	51                   	push   %ecx
  802812:	52                   	push   %edx
  802813:	50                   	push   %eax
  802814:	6a 09                	push   $0x9
  802816:	e8 20 ff ff ff       	call   80273b <syscall>
  80281b:	83 c4 18             	add    $0x18,%esp
}
  80281e:	8d 65 f8             	lea    -0x8(%ebp),%esp
  802821:	5b                   	pop    %ebx
  802822:	5e                   	pop    %esi
  802823:	5d                   	pop    %ebp
  802824:	c3                   	ret    

00802825 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  802825:	55                   	push   %ebp
  802826:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  802828:	6a 00                	push   $0x0
  80282a:	6a 00                	push   $0x0
  80282c:	6a 00                	push   $0x0
  80282e:	6a 00                	push   $0x0
  802830:	ff 75 08             	pushl  0x8(%ebp)
  802833:	6a 0a                	push   $0xa
  802835:	e8 01 ff ff ff       	call   80273b <syscall>
  80283a:	83 c4 18             	add    $0x18,%esp
}
  80283d:	c9                   	leave  
  80283e:	c3                   	ret    

0080283f <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  80283f:	55                   	push   %ebp
  802840:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  802842:	6a 00                	push   $0x0
  802844:	6a 00                	push   $0x0
  802846:	6a 00                	push   $0x0
  802848:	ff 75 0c             	pushl  0xc(%ebp)
  80284b:	ff 75 08             	pushl  0x8(%ebp)
  80284e:	6a 0b                	push   $0xb
  802850:	e8 e6 fe ff ff       	call   80273b <syscall>
  802855:	83 c4 18             	add    $0x18,%esp
}
  802858:	c9                   	leave  
  802859:	c3                   	ret    

0080285a <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  80285a:	55                   	push   %ebp
  80285b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  80285d:	6a 00                	push   $0x0
  80285f:	6a 00                	push   $0x0
  802861:	6a 00                	push   $0x0
  802863:	6a 00                	push   $0x0
  802865:	6a 00                	push   $0x0
  802867:	6a 0c                	push   $0xc
  802869:	e8 cd fe ff ff       	call   80273b <syscall>
  80286e:	83 c4 18             	add    $0x18,%esp
}
  802871:	c9                   	leave  
  802872:	c3                   	ret    

00802873 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  802873:	55                   	push   %ebp
  802874:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  802876:	6a 00                	push   $0x0
  802878:	6a 00                	push   $0x0
  80287a:	6a 00                	push   $0x0
  80287c:	6a 00                	push   $0x0
  80287e:	6a 00                	push   $0x0
  802880:	6a 0d                	push   $0xd
  802882:	e8 b4 fe ff ff       	call   80273b <syscall>
  802887:	83 c4 18             	add    $0x18,%esp
}
  80288a:	c9                   	leave  
  80288b:	c3                   	ret    

0080288c <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  80288c:	55                   	push   %ebp
  80288d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  80288f:	6a 00                	push   $0x0
  802891:	6a 00                	push   $0x0
  802893:	6a 00                	push   $0x0
  802895:	6a 00                	push   $0x0
  802897:	6a 00                	push   $0x0
  802899:	6a 0e                	push   $0xe
  80289b:	e8 9b fe ff ff       	call   80273b <syscall>
  8028a0:	83 c4 18             	add    $0x18,%esp
}
  8028a3:	c9                   	leave  
  8028a4:	c3                   	ret    

008028a5 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8028a5:	55                   	push   %ebp
  8028a6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  8028a8:	6a 00                	push   $0x0
  8028aa:	6a 00                	push   $0x0
  8028ac:	6a 00                	push   $0x0
  8028ae:	6a 00                	push   $0x0
  8028b0:	6a 00                	push   $0x0
  8028b2:	6a 0f                	push   $0xf
  8028b4:	e8 82 fe ff ff       	call   80273b <syscall>
  8028b9:	83 c4 18             	add    $0x18,%esp
}
  8028bc:	c9                   	leave  
  8028bd:	c3                   	ret    

008028be <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8028be:	55                   	push   %ebp
  8028bf:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8028c1:	6a 00                	push   $0x0
  8028c3:	6a 00                	push   $0x0
  8028c5:	6a 00                	push   $0x0
  8028c7:	6a 00                	push   $0x0
  8028c9:	ff 75 08             	pushl  0x8(%ebp)
  8028cc:	6a 10                	push   $0x10
  8028ce:	e8 68 fe ff ff       	call   80273b <syscall>
  8028d3:	83 c4 18             	add    $0x18,%esp
}
  8028d6:	c9                   	leave  
  8028d7:	c3                   	ret    

008028d8 <sys_scarce_memory>:

void sys_scarce_memory()
{
  8028d8:	55                   	push   %ebp
  8028d9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8028db:	6a 00                	push   $0x0
  8028dd:	6a 00                	push   $0x0
  8028df:	6a 00                	push   $0x0
  8028e1:	6a 00                	push   $0x0
  8028e3:	6a 00                	push   $0x0
  8028e5:	6a 11                	push   $0x11
  8028e7:	e8 4f fe ff ff       	call   80273b <syscall>
  8028ec:	83 c4 18             	add    $0x18,%esp
}
  8028ef:	90                   	nop
  8028f0:	c9                   	leave  
  8028f1:	c3                   	ret    

008028f2 <sys_cputc>:

void
sys_cputc(const char c)
{
  8028f2:	55                   	push   %ebp
  8028f3:	89 e5                	mov    %esp,%ebp
  8028f5:	83 ec 04             	sub    $0x4,%esp
  8028f8:	8b 45 08             	mov    0x8(%ebp),%eax
  8028fb:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8028fe:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802902:	6a 00                	push   $0x0
  802904:	6a 00                	push   $0x0
  802906:	6a 00                	push   $0x0
  802908:	6a 00                	push   $0x0
  80290a:	50                   	push   %eax
  80290b:	6a 01                	push   $0x1
  80290d:	e8 29 fe ff ff       	call   80273b <syscall>
  802912:	83 c4 18             	add    $0x18,%esp
}
  802915:	90                   	nop
  802916:	c9                   	leave  
  802917:	c3                   	ret    

00802918 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  802918:	55                   	push   %ebp
  802919:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  80291b:	6a 00                	push   $0x0
  80291d:	6a 00                	push   $0x0
  80291f:	6a 00                	push   $0x0
  802921:	6a 00                	push   $0x0
  802923:	6a 00                	push   $0x0
  802925:	6a 14                	push   $0x14
  802927:	e8 0f fe ff ff       	call   80273b <syscall>
  80292c:	83 c4 18             	add    $0x18,%esp
}
  80292f:	90                   	nop
  802930:	c9                   	leave  
  802931:	c3                   	ret    

00802932 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  802932:	55                   	push   %ebp
  802933:	89 e5                	mov    %esp,%ebp
  802935:	83 ec 04             	sub    $0x4,%esp
  802938:	8b 45 10             	mov    0x10(%ebp),%eax
  80293b:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  80293e:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802941:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802945:	8b 45 08             	mov    0x8(%ebp),%eax
  802948:	6a 00                	push   $0x0
  80294a:	51                   	push   %ecx
  80294b:	52                   	push   %edx
  80294c:	ff 75 0c             	pushl  0xc(%ebp)
  80294f:	50                   	push   %eax
  802950:	6a 15                	push   $0x15
  802952:	e8 e4 fd ff ff       	call   80273b <syscall>
  802957:	83 c4 18             	add    $0x18,%esp
}
  80295a:	c9                   	leave  
  80295b:	c3                   	ret    

0080295c <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  80295c:	55                   	push   %ebp
  80295d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  80295f:	8b 55 10             	mov    0x10(%ebp),%edx
  802962:	8b 45 0c             	mov    0xc(%ebp),%eax
  802965:	6a 00                	push   $0x0
  802967:	6a 00                	push   $0x0
  802969:	52                   	push   %edx
  80296a:	50                   	push   %eax
  80296b:	ff 75 08             	pushl  0x8(%ebp)
  80296e:	6a 16                	push   $0x16
  802970:	e8 c6 fd ff ff       	call   80273b <syscall>
  802975:	83 c4 18             	add    $0x18,%esp
}
  802978:	c9                   	leave  
  802979:	c3                   	ret    

0080297a <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  80297a:	55                   	push   %ebp
  80297b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80297d:	8b 55 0c             	mov    0xc(%ebp),%edx
  802980:	8b 45 08             	mov    0x8(%ebp),%eax
  802983:	6a 00                	push   $0x0
  802985:	6a 00                	push   $0x0
  802987:	6a 00                	push   $0x0
  802989:	52                   	push   %edx
  80298a:	50                   	push   %eax
  80298b:	6a 17                	push   $0x17
  80298d:	e8 a9 fd ff ff       	call   80273b <syscall>
  802992:	83 c4 18             	add    $0x18,%esp
}
  802995:	c9                   	leave  
  802996:	c3                   	ret    

00802997 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  802997:	55                   	push   %ebp
  802998:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80299a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80299d:	8b 45 08             	mov    0x8(%ebp),%eax
  8029a0:	6a 00                	push   $0x0
  8029a2:	6a 00                	push   $0x0
  8029a4:	6a 00                	push   $0x0
  8029a6:	52                   	push   %edx
  8029a7:	50                   	push   %eax
  8029a8:	6a 18                	push   $0x18
  8029aa:	e8 8c fd ff ff       	call   80273b <syscall>
  8029af:	83 c4 18             	add    $0x18,%esp
}
  8029b2:	c9                   	leave  
  8029b3:	c3                   	ret    

008029b4 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8029b4:	55                   	push   %ebp
  8029b5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8029b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8029ba:	6a 00                	push   $0x0
  8029bc:	ff 75 14             	pushl  0x14(%ebp)
  8029bf:	ff 75 10             	pushl  0x10(%ebp)
  8029c2:	ff 75 0c             	pushl  0xc(%ebp)
  8029c5:	50                   	push   %eax
  8029c6:	6a 19                	push   $0x19
  8029c8:	e8 6e fd ff ff       	call   80273b <syscall>
  8029cd:	83 c4 18             	add    $0x18,%esp
}
  8029d0:	c9                   	leave  
  8029d1:	c3                   	ret    

008029d2 <sys_run_env>:

void sys_run_env(int32 envId)
{
  8029d2:	55                   	push   %ebp
  8029d3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8029d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8029d8:	6a 00                	push   $0x0
  8029da:	6a 00                	push   $0x0
  8029dc:	6a 00                	push   $0x0
  8029de:	6a 00                	push   $0x0
  8029e0:	50                   	push   %eax
  8029e1:	6a 1a                	push   $0x1a
  8029e3:	e8 53 fd ff ff       	call   80273b <syscall>
  8029e8:	83 c4 18             	add    $0x18,%esp
}
  8029eb:	90                   	nop
  8029ec:	c9                   	leave  
  8029ed:	c3                   	ret    

008029ee <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8029ee:	55                   	push   %ebp
  8029ef:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8029f1:	8b 45 08             	mov    0x8(%ebp),%eax
  8029f4:	6a 00                	push   $0x0
  8029f6:	6a 00                	push   $0x0
  8029f8:	6a 00                	push   $0x0
  8029fa:	6a 00                	push   $0x0
  8029fc:	50                   	push   %eax
  8029fd:	6a 1b                	push   $0x1b
  8029ff:	e8 37 fd ff ff       	call   80273b <syscall>
  802a04:	83 c4 18             	add    $0x18,%esp
}
  802a07:	c9                   	leave  
  802a08:	c3                   	ret    

00802a09 <sys_getenvid>:

int32 sys_getenvid(void)
{
  802a09:	55                   	push   %ebp
  802a0a:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  802a0c:	6a 00                	push   $0x0
  802a0e:	6a 00                	push   $0x0
  802a10:	6a 00                	push   $0x0
  802a12:	6a 00                	push   $0x0
  802a14:	6a 00                	push   $0x0
  802a16:	6a 05                	push   $0x5
  802a18:	e8 1e fd ff ff       	call   80273b <syscall>
  802a1d:	83 c4 18             	add    $0x18,%esp
}
  802a20:	c9                   	leave  
  802a21:	c3                   	ret    

00802a22 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  802a22:	55                   	push   %ebp
  802a23:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  802a25:	6a 00                	push   $0x0
  802a27:	6a 00                	push   $0x0
  802a29:	6a 00                	push   $0x0
  802a2b:	6a 00                	push   $0x0
  802a2d:	6a 00                	push   $0x0
  802a2f:	6a 06                	push   $0x6
  802a31:	e8 05 fd ff ff       	call   80273b <syscall>
  802a36:	83 c4 18             	add    $0x18,%esp
}
  802a39:	c9                   	leave  
  802a3a:	c3                   	ret    

00802a3b <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  802a3b:	55                   	push   %ebp
  802a3c:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  802a3e:	6a 00                	push   $0x0
  802a40:	6a 00                	push   $0x0
  802a42:	6a 00                	push   $0x0
  802a44:	6a 00                	push   $0x0
  802a46:	6a 00                	push   $0x0
  802a48:	6a 07                	push   $0x7
  802a4a:	e8 ec fc ff ff       	call   80273b <syscall>
  802a4f:	83 c4 18             	add    $0x18,%esp
}
  802a52:	c9                   	leave  
  802a53:	c3                   	ret    

00802a54 <sys_exit_env>:


void sys_exit_env(void)
{
  802a54:	55                   	push   %ebp
  802a55:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  802a57:	6a 00                	push   $0x0
  802a59:	6a 00                	push   $0x0
  802a5b:	6a 00                	push   $0x0
  802a5d:	6a 00                	push   $0x0
  802a5f:	6a 00                	push   $0x0
  802a61:	6a 1c                	push   $0x1c
  802a63:	e8 d3 fc ff ff       	call   80273b <syscall>
  802a68:	83 c4 18             	add    $0x18,%esp
}
  802a6b:	90                   	nop
  802a6c:	c9                   	leave  
  802a6d:	c3                   	ret    

00802a6e <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  802a6e:	55                   	push   %ebp
  802a6f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  802a71:	6a 00                	push   $0x0
  802a73:	6a 00                	push   $0x0
  802a75:	ff 75 10             	pushl  0x10(%ebp)
  802a78:	ff 75 0c             	pushl  0xc(%ebp)
  802a7b:	ff 75 08             	pushl  0x8(%ebp)
  802a7e:	6a 13                	push   $0x13
  802a80:	e8 b6 fc ff ff       	call   80273b <syscall>
  802a85:	83 c4 18             	add    $0x18,%esp
	return ;
  802a88:	90                   	nop
}
  802a89:	c9                   	leave  
  802a8a:	c3                   	ret    

00802a8b <sys_rcr2>:
uint32 sys_rcr2()
{
  802a8b:	55                   	push   %ebp
  802a8c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  802a8e:	6a 00                	push   $0x0
  802a90:	6a 00                	push   $0x0
  802a92:	6a 00                	push   $0x0
  802a94:	6a 00                	push   $0x0
  802a96:	6a 00                	push   $0x0
  802a98:	6a 1e                	push   $0x1e
  802a9a:	e8 9c fc ff ff       	call   80273b <syscall>
  802a9f:	83 c4 18             	add    $0x18,%esp
}
  802aa2:	c9                   	leave  
  802aa3:	c3                   	ret    

00802aa4 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  802aa4:	55                   	push   %ebp
  802aa5:	89 e5                	mov    %esp,%ebp
  802aa7:	83 ec 04             	sub    $0x4,%esp
  802aaa:	8b 45 08             	mov    0x8(%ebp),%eax
  802aad:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  802ab0:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  802ab4:	6a 00                	push   $0x0
  802ab6:	6a 00                	push   $0x0
  802ab8:	6a 00                	push   $0x0
  802aba:	6a 00                	push   $0x0
  802abc:	50                   	push   %eax
  802abd:	6a 1f                	push   $0x1f
  802abf:	e8 77 fc ff ff       	call   80273b <syscall>
  802ac4:	83 c4 18             	add    $0x18,%esp
	return ;
  802ac7:	90                   	nop
}
  802ac8:	c9                   	leave  
  802ac9:	c3                   	ret    

00802aca <rsttst>:
void rsttst()
{
  802aca:	55                   	push   %ebp
  802acb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  802acd:	6a 00                	push   $0x0
  802acf:	6a 00                	push   $0x0
  802ad1:	6a 00                	push   $0x0
  802ad3:	6a 00                	push   $0x0
  802ad5:	6a 00                	push   $0x0
  802ad7:	6a 21                	push   $0x21
  802ad9:	e8 5d fc ff ff       	call   80273b <syscall>
  802ade:	83 c4 18             	add    $0x18,%esp
	return ;
  802ae1:	90                   	nop
}
  802ae2:	c9                   	leave  
  802ae3:	c3                   	ret    

00802ae4 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  802ae4:	55                   	push   %ebp
  802ae5:	89 e5                	mov    %esp,%ebp
  802ae7:	83 ec 04             	sub    $0x4,%esp
  802aea:	8b 45 14             	mov    0x14(%ebp),%eax
  802aed:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  802af0:	8b 55 18             	mov    0x18(%ebp),%edx
  802af3:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802af7:	52                   	push   %edx
  802af8:	50                   	push   %eax
  802af9:	ff 75 10             	pushl  0x10(%ebp)
  802afc:	ff 75 0c             	pushl  0xc(%ebp)
  802aff:	ff 75 08             	pushl  0x8(%ebp)
  802b02:	6a 20                	push   $0x20
  802b04:	e8 32 fc ff ff       	call   80273b <syscall>
  802b09:	83 c4 18             	add    $0x18,%esp
	return ;
  802b0c:	90                   	nop
}
  802b0d:	c9                   	leave  
  802b0e:	c3                   	ret    

00802b0f <chktst>:
void chktst(uint32 n)
{
  802b0f:	55                   	push   %ebp
  802b10:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  802b12:	6a 00                	push   $0x0
  802b14:	6a 00                	push   $0x0
  802b16:	6a 00                	push   $0x0
  802b18:	6a 00                	push   $0x0
  802b1a:	ff 75 08             	pushl  0x8(%ebp)
  802b1d:	6a 22                	push   $0x22
  802b1f:	e8 17 fc ff ff       	call   80273b <syscall>
  802b24:	83 c4 18             	add    $0x18,%esp
	return ;
  802b27:	90                   	nop
}
  802b28:	c9                   	leave  
  802b29:	c3                   	ret    

00802b2a <inctst>:

void inctst()
{
  802b2a:	55                   	push   %ebp
  802b2b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  802b2d:	6a 00                	push   $0x0
  802b2f:	6a 00                	push   $0x0
  802b31:	6a 00                	push   $0x0
  802b33:	6a 00                	push   $0x0
  802b35:	6a 00                	push   $0x0
  802b37:	6a 23                	push   $0x23
  802b39:	e8 fd fb ff ff       	call   80273b <syscall>
  802b3e:	83 c4 18             	add    $0x18,%esp
	return ;
  802b41:	90                   	nop
}
  802b42:	c9                   	leave  
  802b43:	c3                   	ret    

00802b44 <gettst>:
uint32 gettst()
{
  802b44:	55                   	push   %ebp
  802b45:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  802b47:	6a 00                	push   $0x0
  802b49:	6a 00                	push   $0x0
  802b4b:	6a 00                	push   $0x0
  802b4d:	6a 00                	push   $0x0
  802b4f:	6a 00                	push   $0x0
  802b51:	6a 24                	push   $0x24
  802b53:	e8 e3 fb ff ff       	call   80273b <syscall>
  802b58:	83 c4 18             	add    $0x18,%esp
}
  802b5b:	c9                   	leave  
  802b5c:	c3                   	ret    

00802b5d <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  802b5d:	55                   	push   %ebp
  802b5e:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  802b60:	6a 00                	push   $0x0
  802b62:	6a 00                	push   $0x0
  802b64:	6a 00                	push   $0x0
  802b66:	6a 00                	push   $0x0
  802b68:	6a 00                	push   $0x0
  802b6a:	6a 25                	push   $0x25
  802b6c:	e8 ca fb ff ff       	call   80273b <syscall>
  802b71:	83 c4 18             	add    $0x18,%esp
  802b74:	a3 48 50 80 00       	mov    %eax,0x805048
	return uheapPlaceStrategy ;
  802b79:	a1 48 50 80 00       	mov    0x805048,%eax
}
  802b7e:	c9                   	leave  
  802b7f:	c3                   	ret    

00802b80 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  802b80:	55                   	push   %ebp
  802b81:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  802b83:	8b 45 08             	mov    0x8(%ebp),%eax
  802b86:	a3 48 50 80 00       	mov    %eax,0x805048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  802b8b:	6a 00                	push   $0x0
  802b8d:	6a 00                	push   $0x0
  802b8f:	6a 00                	push   $0x0
  802b91:	6a 00                	push   $0x0
  802b93:	ff 75 08             	pushl  0x8(%ebp)
  802b96:	6a 26                	push   $0x26
  802b98:	e8 9e fb ff ff       	call   80273b <syscall>
  802b9d:	83 c4 18             	add    $0x18,%esp
	return ;
  802ba0:	90                   	nop
}
  802ba1:	c9                   	leave  
  802ba2:	c3                   	ret    

00802ba3 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  802ba3:	55                   	push   %ebp
  802ba4:	89 e5                	mov    %esp,%ebp
  802ba6:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  802ba7:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802baa:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802bad:	8b 55 0c             	mov    0xc(%ebp),%edx
  802bb0:	8b 45 08             	mov    0x8(%ebp),%eax
  802bb3:	6a 00                	push   $0x0
  802bb5:	53                   	push   %ebx
  802bb6:	51                   	push   %ecx
  802bb7:	52                   	push   %edx
  802bb8:	50                   	push   %eax
  802bb9:	6a 27                	push   $0x27
  802bbb:	e8 7b fb ff ff       	call   80273b <syscall>
  802bc0:	83 c4 18             	add    $0x18,%esp
}
  802bc3:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802bc6:	c9                   	leave  
  802bc7:	c3                   	ret    

00802bc8 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  802bc8:	55                   	push   %ebp
  802bc9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  802bcb:	8b 55 0c             	mov    0xc(%ebp),%edx
  802bce:	8b 45 08             	mov    0x8(%ebp),%eax
  802bd1:	6a 00                	push   $0x0
  802bd3:	6a 00                	push   $0x0
  802bd5:	6a 00                	push   $0x0
  802bd7:	52                   	push   %edx
  802bd8:	50                   	push   %eax
  802bd9:	6a 28                	push   $0x28
  802bdb:	e8 5b fb ff ff       	call   80273b <syscall>
  802be0:	83 c4 18             	add    $0x18,%esp
}
  802be3:	c9                   	leave  
  802be4:	c3                   	ret    

00802be5 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  802be5:	55                   	push   %ebp
  802be6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  802be8:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802beb:	8b 55 0c             	mov    0xc(%ebp),%edx
  802bee:	8b 45 08             	mov    0x8(%ebp),%eax
  802bf1:	6a 00                	push   $0x0
  802bf3:	51                   	push   %ecx
  802bf4:	ff 75 10             	pushl  0x10(%ebp)
  802bf7:	52                   	push   %edx
  802bf8:	50                   	push   %eax
  802bf9:	6a 29                	push   $0x29
  802bfb:	e8 3b fb ff ff       	call   80273b <syscall>
  802c00:	83 c4 18             	add    $0x18,%esp
}
  802c03:	c9                   	leave  
  802c04:	c3                   	ret    

00802c05 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  802c05:	55                   	push   %ebp
  802c06:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  802c08:	6a 00                	push   $0x0
  802c0a:	6a 00                	push   $0x0
  802c0c:	ff 75 10             	pushl  0x10(%ebp)
  802c0f:	ff 75 0c             	pushl  0xc(%ebp)
  802c12:	ff 75 08             	pushl  0x8(%ebp)
  802c15:	6a 12                	push   $0x12
  802c17:	e8 1f fb ff ff       	call   80273b <syscall>
  802c1c:	83 c4 18             	add    $0x18,%esp
	return ;
  802c1f:	90                   	nop
}
  802c20:	c9                   	leave  
  802c21:	c3                   	ret    

00802c22 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  802c22:	55                   	push   %ebp
  802c23:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  802c25:	8b 55 0c             	mov    0xc(%ebp),%edx
  802c28:	8b 45 08             	mov    0x8(%ebp),%eax
  802c2b:	6a 00                	push   $0x0
  802c2d:	6a 00                	push   $0x0
  802c2f:	6a 00                	push   $0x0
  802c31:	52                   	push   %edx
  802c32:	50                   	push   %eax
  802c33:	6a 2a                	push   $0x2a
  802c35:	e8 01 fb ff ff       	call   80273b <syscall>
  802c3a:	83 c4 18             	add    $0x18,%esp
	return;
  802c3d:	90                   	nop
}
  802c3e:	c9                   	leave  
  802c3f:	c3                   	ret    

00802c40 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802c40:	55                   	push   %ebp
  802c41:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  802c43:	6a 00                	push   $0x0
  802c45:	6a 00                	push   $0x0
  802c47:	6a 00                	push   $0x0
  802c49:	6a 00                	push   $0x0
  802c4b:	6a 00                	push   $0x0
  802c4d:	6a 2b                	push   $0x2b
  802c4f:	e8 e7 fa ff ff       	call   80273b <syscall>
  802c54:	83 c4 18             	add    $0x18,%esp
}
  802c57:	c9                   	leave  
  802c58:	c3                   	ret    

00802c59 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802c59:	55                   	push   %ebp
  802c5a:	89 e5                	mov    %esp,%ebp
  802c5c:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802c5f:	83 ec 04             	sub    $0x4,%esp
  802c62:	68 68 48 80 00       	push   $0x804868
  802c67:	68 0a 01 00 00       	push   $0x10a
  802c6c:	68 78 48 80 00       	push   $0x804878
  802c71:	e8 88 e0 ff ff       	call   800cfe <_panic>

00802c76 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802c76:	55                   	push   %ebp
  802c77:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802c79:	6a 00                	push   $0x0
  802c7b:	6a 00                	push   $0x0
  802c7d:	6a 00                	push   $0x0
  802c7f:	ff 75 0c             	pushl  0xc(%ebp)
  802c82:	ff 75 08             	pushl  0x8(%ebp)
  802c85:	6a 33                	push   $0x33
  802c87:	e8 af fa ff ff       	call   80273b <syscall>
  802c8c:	83 c4 18             	add    $0x18,%esp
	return;
  802c8f:	90                   	nop
}
  802c90:	c9                   	leave  
  802c91:	c3                   	ret    

00802c92 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  802c92:	55                   	push   %ebp
  802c93:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  802c95:	6a 00                	push   $0x0
  802c97:	6a 00                	push   $0x0
  802c99:	6a 00                	push   $0x0
  802c9b:	ff 75 0c             	pushl  0xc(%ebp)
  802c9e:	ff 75 08             	pushl  0x8(%ebp)
  802ca1:	6a 34                	push   $0x34
  802ca3:	e8 93 fa ff ff       	call   80273b <syscall>
  802ca8:	83 c4 18             	add    $0x18,%esp
	return ;
  802cab:	90                   	nop
}
  802cac:	c9                   	leave  
  802cad:	c3                   	ret    

00802cae <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802cae:	55                   	push   %ebp
  802caf:	89 e5                	mov    %esp,%ebp
  802cb1:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802cb4:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  802cbb:	eb 36                	jmp    802cf3 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  802cbd:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802cc0:	c1 e0 04             	shl    $0x4,%eax
  802cc3:	05 60 50 80 00       	add    $0x805060,%eax
  802cc8:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802cce:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802cd1:	c1 e0 04             	shl    $0x4,%eax
  802cd4:	05 64 50 80 00       	add    $0x805064,%eax
  802cd9:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802cdf:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802ce2:	c1 e0 04             	shl    $0x4,%eax
  802ce5:	05 6c 50 80 00       	add    $0x80506c,%eax
  802cea:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802cf0:	ff 45 fc             	incl   -0x4(%ebp)
  802cf3:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  802cf7:	7e c4                	jle    802cbd <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802cf9:	90                   	nop
  802cfa:	c9                   	leave  
  802cfb:	c3                   	ret    

00802cfc <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  802cfc:	55                   	push   %ebp
  802cfd:	89 e5                	mov    %esp,%ebp
  802cff:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802d02:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802d09:	eb 24                	jmp    802d2f <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802d0b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d0e:	c1 e0 04             	shl    $0x4,%eax
  802d11:	05 6c 50 80 00       	add    $0x80506c,%eax
  802d16:	8b 00                	mov    (%eax),%eax
  802d18:	83 ec 04             	sub    $0x4,%esp
  802d1b:	50                   	push   %eax
  802d1c:	ff 75 f4             	pushl  -0xc(%ebp)
  802d1f:	68 88 48 80 00       	push   $0x804888
  802d24:	e8 a3 e2 ff ff       	call   800fcc <cprintf>
  802d29:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802d2c:	ff 45 f4             	incl   -0xc(%ebp)
  802d2f:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802d33:	7e d6                	jle    802d0b <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802d35:	90                   	nop
  802d36:	c9                   	leave  
  802d37:	c3                   	ret    

00802d38 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  802d38:	55                   	push   %ebp
  802d39:	89 e5                	mov    %esp,%ebp
  802d3b:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  802d3e:	8b 45 08             	mov    0x8(%ebp),%eax
  802d41:	83 e8 0a             	sub    $0xa,%eax
  802d44:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  802d47:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802d4a:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  802d4d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802d50:	8a 00                	mov    (%eax),%al
  802d52:	0f b6 c0             	movzbl %al,%eax
  802d55:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  802d58:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d5b:	ba 01 00 00 00       	mov    $0x1,%edx
  802d60:	88 c1                	mov    %al,%cl
  802d62:	d3 e2                	shl    %cl,%edx
  802d64:	89 d0                	mov    %edx,%eax

}
  802d66:	c9                   	leave  
  802d67:	c3                   	ret    

00802d68 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  802d68:	55                   	push   %ebp
  802d69:	89 e5                	mov    %esp,%ebp
  802d6b:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  802d6e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802d72:	75 0a                	jne    802d7e <alloc_block+0x16>
  802d74:	b8 00 00 00 00       	mov    $0x0,%eax
  802d79:	e9 9e 04 00 00       	jmp    80321c <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  802d7e:	8b 45 08             	mov    0x8(%ebp),%eax
  802d81:	83 c0 0a             	add    $0xa,%eax
  802d84:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802d87:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802d8e:	eb 1e                	jmp    802dae <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  802d90:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802d93:	ba 01 00 00 00       	mov    $0x1,%edx
  802d98:	88 c1                	mov    %al,%cl
  802d9a:	d3 e2                	shl    %cl,%edx
  802d9c:	89 d0                	mov    %edx,%eax
  802d9e:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802da1:	72 08                	jb     802dab <alloc_block+0x43>
			level=i;
  802da3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802da6:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802da9:	eb 09                	jmp    802db4 <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802dab:	ff 45 f0             	incl   -0x10(%ebp)
  802dae:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802db2:	7e dc                	jle    802d90 <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  802db4:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802dbb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802dbe:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  802dc1:	eb 23                	jmp    802de6 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  802dc3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802dc6:	c1 e0 04             	shl    $0x4,%eax
  802dc9:	05 6c 50 80 00       	add    $0x80506c,%eax
  802dce:	8b 00                	mov    (%eax),%eax
  802dd0:	85 c0                	test   %eax,%eax
  802dd2:	74 0f                	je     802de3 <alloc_block+0x7b>
			found = 1;
  802dd4:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  802ddb:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802dde:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  802de1:	eb 09                	jmp    802dec <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802de3:	ff 45 e4             	incl   -0x1c(%ebp)
  802de6:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  802dea:	7e d7                	jle    802dc3 <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  802dec:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802df0:	0f 85 4e 03 00 00    	jne    803144 <alloc_block+0x3dc>

		void *address = create_buddy_space();
  802df6:	e8 46 f2 ff ff       	call   802041 <create_buddy_space>
  802dfb:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  802dfe:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802e02:	75 0a                	jne    802e0e <alloc_block+0xa6>
  802e04:	b8 00 00 00 00       	mov    $0x0,%eax
  802e09:	e9 0e 04 00 00       	jmp    80321c <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  802e0e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802e11:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  802e14:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802e17:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802e1a:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802e1d:	05 00 08 00 00       	add    $0x800,%eax
  802e22:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  802e25:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802e28:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  802e2b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802e2e:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  802e32:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802e35:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  802e38:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802e3b:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  802e3f:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802e42:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  802e45:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  802e49:	75 14                	jne    802e5f <alloc_block+0xf7>
  802e4b:	83 ec 04             	sub    $0x4,%esp
  802e4e:	68 98 48 80 00       	push   $0x804898
  802e53:	6a 5a                	push   $0x5a
  802e55:	68 bb 48 80 00       	push   $0x8048bb
  802e5a:	e8 9f de ff ff       	call   800cfe <_panic>
  802e5f:	8b 15 10 51 80 00    	mov    0x805110,%edx
  802e65:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802e68:	89 50 02             	mov    %edx,0x2(%eax)
  802e6b:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802e6e:	8b 40 02             	mov    0x2(%eax),%eax
  802e71:	85 c0                	test   %eax,%eax
  802e73:	74 0d                	je     802e82 <alloc_block+0x11a>
  802e75:	a1 10 51 80 00       	mov    0x805110,%eax
  802e7a:	8b 55 cc             	mov    -0x34(%ebp),%edx
  802e7d:	89 50 06             	mov    %edx,0x6(%eax)
  802e80:	eb 08                	jmp    802e8a <alloc_block+0x122>
  802e82:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802e85:	a3 14 51 80 00       	mov    %eax,0x805114
  802e8a:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802e8d:	a3 10 51 80 00       	mov    %eax,0x805110
  802e92:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802e95:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802e9c:	a1 1c 51 80 00       	mov    0x80511c,%eax
  802ea1:	40                   	inc    %eax
  802ea2:	a3 1c 51 80 00       	mov    %eax,0x80511c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  802ea7:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802eab:	75 14                	jne    802ec1 <alloc_block+0x159>
  802ead:	83 ec 04             	sub    $0x4,%esp
  802eb0:	68 98 48 80 00       	push   $0x804898
  802eb5:	6a 5b                	push   $0x5b
  802eb7:	68 bb 48 80 00       	push   $0x8048bb
  802ebc:	e8 3d de ff ff       	call   800cfe <_panic>
  802ec1:	8b 15 10 51 80 00    	mov    0x805110,%edx
  802ec7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802eca:	89 50 02             	mov    %edx,0x2(%eax)
  802ecd:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ed0:	8b 40 02             	mov    0x2(%eax),%eax
  802ed3:	85 c0                	test   %eax,%eax
  802ed5:	74 0d                	je     802ee4 <alloc_block+0x17c>
  802ed7:	a1 10 51 80 00       	mov    0x805110,%eax
  802edc:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802edf:	89 50 06             	mov    %edx,0x6(%eax)
  802ee2:	eb 08                	jmp    802eec <alloc_block+0x184>
  802ee4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ee7:	a3 14 51 80 00       	mov    %eax,0x805114
  802eec:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802eef:	a3 10 51 80 00       	mov    %eax,0x805110
  802ef4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ef7:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802efe:	a1 1c 51 80 00       	mov    0x80511c,%eax
  802f03:	40                   	inc    %eax
  802f04:	a3 1c 51 80 00       	mov    %eax,0x80511c
		first_free_level=BUDDY_UPPER_LEVEL;
  802f09:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  802f10:	e9 2f 02 00 00       	jmp    803144 <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  802f15:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802f18:	c1 e0 04             	shl    $0x4,%eax
  802f1b:	05 60 50 80 00       	add    $0x805060,%eax
  802f20:	8b 00                	mov    (%eax),%eax
  802f22:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  802f25:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802f29:	75 14                	jne    802f3f <alloc_block+0x1d7>
  802f2b:	83 ec 04             	sub    $0x4,%esp
  802f2e:	68 d3 48 80 00       	push   $0x8048d3
  802f33:	6a 62                	push   $0x62
  802f35:	68 bb 48 80 00       	push   $0x8048bb
  802f3a:	e8 bf dd ff ff       	call   800cfe <_panic>
  802f3f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802f42:	8b 40 02             	mov    0x2(%eax),%eax
  802f45:	85 c0                	test   %eax,%eax
  802f47:	74 11                	je     802f5a <alloc_block+0x1f2>
  802f49:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802f4c:	8b 40 02             	mov    0x2(%eax),%eax
  802f4f:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802f52:	8b 52 06             	mov    0x6(%edx),%edx
  802f55:	89 50 06             	mov    %edx,0x6(%eax)
  802f58:	eb 14                	jmp    802f6e <alloc_block+0x206>
  802f5a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802f5d:	8b 40 06             	mov    0x6(%eax),%eax
  802f60:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802f63:	c1 e2 04             	shl    $0x4,%edx
  802f66:	81 c2 64 50 80 00    	add    $0x805064,%edx
  802f6c:	89 02                	mov    %eax,(%edx)
  802f6e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802f71:	8b 40 06             	mov    0x6(%eax),%eax
  802f74:	85 c0                	test   %eax,%eax
  802f76:	74 11                	je     802f89 <alloc_block+0x221>
  802f78:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802f7b:	8b 40 06             	mov    0x6(%eax),%eax
  802f7e:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802f81:	8b 52 02             	mov    0x2(%edx),%edx
  802f84:	89 50 02             	mov    %edx,0x2(%eax)
  802f87:	eb 14                	jmp    802f9d <alloc_block+0x235>
  802f89:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802f8c:	8b 40 02             	mov    0x2(%eax),%eax
  802f8f:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802f92:	c1 e2 04             	shl    $0x4,%edx
  802f95:	81 c2 60 50 80 00    	add    $0x805060,%edx
  802f9b:	89 02                	mov    %eax,(%edx)
  802f9d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802fa0:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802fa7:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802faa:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802fb1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802fb4:	c1 e0 04             	shl    $0x4,%eax
  802fb7:	05 6c 50 80 00       	add    $0x80506c,%eax
  802fbc:	8b 00                	mov    (%eax),%eax
  802fbe:	8d 50 ff             	lea    -0x1(%eax),%edx
  802fc1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802fc4:	c1 e0 04             	shl    $0x4,%eax
  802fc7:	05 6c 50 80 00       	add    $0x80506c,%eax
  802fcc:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  802fce:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802fd1:	48                   	dec    %eax
  802fd2:	ba 01 00 00 00       	mov    $0x1,%edx
  802fd7:	88 c1                	mov    %al,%cl
  802fd9:	d3 e2                	shl    %cl,%edx
  802fdb:	89 d0                	mov    %edx,%eax
  802fdd:	89 c2                	mov    %eax,%edx
  802fdf:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802fe2:	31 d0                	xor    %edx,%eax
  802fe4:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  802fe7:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802fea:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  802fed:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ff0:	8d 50 ff             	lea    -0x1(%eax),%edx
  802ff3:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802ff6:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  802ff8:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802ffb:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  802fff:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803002:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  803006:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803009:	8d 50 ff             	lea    -0x1(%eax),%edx
  80300c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80300f:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  803011:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  803015:	75 14                	jne    80302b <alloc_block+0x2c3>
  803017:	83 ec 04             	sub    $0x4,%esp
  80301a:	68 98 48 80 00       	push   $0x804898
  80301f:	6a 69                	push   $0x69
  803021:	68 bb 48 80 00       	push   $0x8048bb
  803026:	e8 d3 dc ff ff       	call   800cfe <_panic>
  80302b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80302e:	48                   	dec    %eax
  80302f:	c1 e0 04             	shl    $0x4,%eax
  803032:	05 60 50 80 00       	add    $0x805060,%eax
  803037:	8b 10                	mov    (%eax),%edx
  803039:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80303c:	89 50 02             	mov    %edx,0x2(%eax)
  80303f:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803042:	8b 40 02             	mov    0x2(%eax),%eax
  803045:	85 c0                	test   %eax,%eax
  803047:	74 16                	je     80305f <alloc_block+0x2f7>
  803049:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80304c:	48                   	dec    %eax
  80304d:	c1 e0 04             	shl    $0x4,%eax
  803050:	05 60 50 80 00       	add    $0x805060,%eax
  803055:	8b 00                	mov    (%eax),%eax
  803057:	8b 55 c0             	mov    -0x40(%ebp),%edx
  80305a:	89 50 06             	mov    %edx,0x6(%eax)
  80305d:	eb 12                	jmp    803071 <alloc_block+0x309>
  80305f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803062:	48                   	dec    %eax
  803063:	c1 e0 04             	shl    $0x4,%eax
  803066:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  80306c:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80306f:	89 02                	mov    %eax,(%edx)
  803071:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803074:	48                   	dec    %eax
  803075:	c1 e0 04             	shl    $0x4,%eax
  803078:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  80307e:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803081:	89 02                	mov    %eax,(%edx)
  803083:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803086:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80308d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803090:	48                   	dec    %eax
  803091:	89 c2                	mov    %eax,%edx
  803093:	c1 e2 04             	shl    $0x4,%edx
  803096:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  80309c:	8b 12                	mov    (%edx),%edx
  80309e:	42                   	inc    %edx
  80309f:	c1 e0 04             	shl    $0x4,%eax
  8030a2:	05 6c 50 80 00       	add    $0x80506c,%eax
  8030a7:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  8030a9:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  8030ad:	75 14                	jne    8030c3 <alloc_block+0x35b>
  8030af:	83 ec 04             	sub    $0x4,%esp
  8030b2:	68 98 48 80 00       	push   $0x804898
  8030b7:	6a 6a                	push   $0x6a
  8030b9:	68 bb 48 80 00       	push   $0x8048bb
  8030be:	e8 3b dc ff ff       	call   800cfe <_panic>
  8030c3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8030c6:	48                   	dec    %eax
  8030c7:	c1 e0 04             	shl    $0x4,%eax
  8030ca:	05 60 50 80 00       	add    $0x805060,%eax
  8030cf:	8b 10                	mov    (%eax),%edx
  8030d1:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8030d4:	89 50 02             	mov    %edx,0x2(%eax)
  8030d7:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8030da:	8b 40 02             	mov    0x2(%eax),%eax
  8030dd:	85 c0                	test   %eax,%eax
  8030df:	74 16                	je     8030f7 <alloc_block+0x38f>
  8030e1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8030e4:	48                   	dec    %eax
  8030e5:	c1 e0 04             	shl    $0x4,%eax
  8030e8:	05 60 50 80 00       	add    $0x805060,%eax
  8030ed:	8b 00                	mov    (%eax),%eax
  8030ef:	8b 55 c8             	mov    -0x38(%ebp),%edx
  8030f2:	89 50 06             	mov    %edx,0x6(%eax)
  8030f5:	eb 12                	jmp    803109 <alloc_block+0x3a1>
  8030f7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8030fa:	48                   	dec    %eax
  8030fb:	c1 e0 04             	shl    $0x4,%eax
  8030fe:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  803104:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803107:	89 02                	mov    %eax,(%edx)
  803109:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80310c:	48                   	dec    %eax
  80310d:	c1 e0 04             	shl    $0x4,%eax
  803110:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  803116:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803119:	89 02                	mov    %eax,(%edx)
  80311b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80311e:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803125:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803128:	48                   	dec    %eax
  803129:	89 c2                	mov    %eax,%edx
  80312b:	c1 e2 04             	shl    $0x4,%edx
  80312e:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  803134:	8b 12                	mov    (%edx),%edx
  803136:	42                   	inc    %edx
  803137:	c1 e0 04             	shl    $0x4,%eax
  80313a:	05 6c 50 80 00       	add    $0x80506c,%eax
  80313f:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  803141:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  803144:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803147:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80314a:	0f 87 c5 fd ff ff    	ja     802f15 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  803150:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803153:	c1 e0 04             	shl    $0x4,%eax
  803156:	05 60 50 80 00       	add    $0x805060,%eax
  80315b:	8b 00                	mov    (%eax),%eax
  80315d:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  803160:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  803164:	75 14                	jne    80317a <alloc_block+0x412>
  803166:	83 ec 04             	sub    $0x4,%esp
  803169:	68 d3 48 80 00       	push   $0x8048d3
  80316e:	6a 6e                	push   $0x6e
  803170:	68 bb 48 80 00       	push   $0x8048bb
  803175:	e8 84 db ff ff       	call   800cfe <_panic>
  80317a:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80317d:	8b 40 02             	mov    0x2(%eax),%eax
  803180:	85 c0                	test   %eax,%eax
  803182:	74 11                	je     803195 <alloc_block+0x42d>
  803184:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803187:	8b 40 02             	mov    0x2(%eax),%eax
  80318a:	8b 55 bc             	mov    -0x44(%ebp),%edx
  80318d:	8b 52 06             	mov    0x6(%edx),%edx
  803190:	89 50 06             	mov    %edx,0x6(%eax)
  803193:	eb 14                	jmp    8031a9 <alloc_block+0x441>
  803195:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803198:	8b 40 06             	mov    0x6(%eax),%eax
  80319b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80319e:	c1 e2 04             	shl    $0x4,%edx
  8031a1:	81 c2 64 50 80 00    	add    $0x805064,%edx
  8031a7:	89 02                	mov    %eax,(%edx)
  8031a9:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8031ac:	8b 40 06             	mov    0x6(%eax),%eax
  8031af:	85 c0                	test   %eax,%eax
  8031b1:	74 11                	je     8031c4 <alloc_block+0x45c>
  8031b3:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8031b6:	8b 40 06             	mov    0x6(%eax),%eax
  8031b9:	8b 55 bc             	mov    -0x44(%ebp),%edx
  8031bc:	8b 52 02             	mov    0x2(%edx),%edx
  8031bf:	89 50 02             	mov    %edx,0x2(%eax)
  8031c2:	eb 14                	jmp    8031d8 <alloc_block+0x470>
  8031c4:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8031c7:	8b 40 02             	mov    0x2(%eax),%eax
  8031ca:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8031cd:	c1 e2 04             	shl    $0x4,%edx
  8031d0:	81 c2 60 50 80 00    	add    $0x805060,%edx
  8031d6:	89 02                	mov    %eax,(%edx)
  8031d8:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8031db:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8031e2:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8031e5:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8031ec:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8031ef:	c1 e0 04             	shl    $0x4,%eax
  8031f2:	05 6c 50 80 00       	add    $0x80506c,%eax
  8031f7:	8b 00                	mov    (%eax),%eax
  8031f9:	8d 50 ff             	lea    -0x1(%eax),%edx
  8031fc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8031ff:	c1 e0 04             	shl    $0x4,%eax
  803202:	05 6c 50 80 00       	add    $0x80506c,%eax
  803207:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  803209:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80320c:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  803210:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803213:	83 c0 0a             	add    $0xa,%eax
  803216:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  803219:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  80321c:	c9                   	leave  
  80321d:	c3                   	ret    

0080321e <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  80321e:	55                   	push   %ebp
  80321f:	89 e5                	mov    %esp,%ebp
  803221:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  803224:	8b 45 08             	mov    0x8(%ebp),%eax
  803227:	83 e8 0a             	sub    $0xa,%eax
  80322a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  80322d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803230:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  803233:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803236:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  80323a:	e9 1a 01 00 00       	jmp    803359 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  80323f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803242:	83 c0 0a             	add    $0xa,%eax
  803245:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  803248:	ff 75 ec             	pushl  -0x14(%ebp)
  80324b:	e8 e8 fa ff ff       	call   802d38 <get_block_size>
  803250:	83 c4 04             	add    $0x4,%esp
  803253:	33 45 f4             	xor    -0xc(%ebp),%eax
  803256:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  803259:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80325c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  80325f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803262:	8a 40 01             	mov    0x1(%eax),%al
  803265:	3c 01                	cmp    $0x1,%al
  803267:	0f 85 f9 00 00 00    	jne    803366 <free_block+0x148>
  80326d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803270:	8a 10                	mov    (%eax),%dl
  803272:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803275:	8a 00                	mov    (%eax),%al
  803277:	38 c2                	cmp    %al,%dl
  803279:	0f 85 e7 00 00 00    	jne    803366 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  80327f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803282:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803285:	73 06                	jae    80328d <free_block+0x6f>
  803287:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80328a:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  80328d:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  803291:	75 17                	jne    8032aa <free_block+0x8c>
  803293:	83 ec 04             	sub    $0x4,%esp
  803296:	68 d3 48 80 00       	push   $0x8048d3
  80329b:	68 83 00 00 00       	push   $0x83
  8032a0:	68 bb 48 80 00       	push   $0x8048bb
  8032a5:	e8 54 da ff ff       	call   800cfe <_panic>
  8032aa:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8032ad:	8b 40 02             	mov    0x2(%eax),%eax
  8032b0:	85 c0                	test   %eax,%eax
  8032b2:	74 11                	je     8032c5 <free_block+0xa7>
  8032b4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8032b7:	8b 40 02             	mov    0x2(%eax),%eax
  8032ba:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8032bd:	8b 52 06             	mov    0x6(%edx),%edx
  8032c0:	89 50 06             	mov    %edx,0x6(%eax)
  8032c3:	eb 19                	jmp    8032de <free_block+0xc0>
  8032c5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8032c8:	8a 00                	mov    (%eax),%al
  8032ca:	0f b6 d0             	movzbl %al,%edx
  8032cd:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8032d0:	8b 40 06             	mov    0x6(%eax),%eax
  8032d3:	c1 e2 04             	shl    $0x4,%edx
  8032d6:	81 c2 64 50 80 00    	add    $0x805064,%edx
  8032dc:	89 02                	mov    %eax,(%edx)
  8032de:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8032e1:	8b 40 06             	mov    0x6(%eax),%eax
  8032e4:	85 c0                	test   %eax,%eax
  8032e6:	74 11                	je     8032f9 <free_block+0xdb>
  8032e8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8032eb:	8b 40 06             	mov    0x6(%eax),%eax
  8032ee:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8032f1:	8b 52 02             	mov    0x2(%edx),%edx
  8032f4:	89 50 02             	mov    %edx,0x2(%eax)
  8032f7:	eb 19                	jmp    803312 <free_block+0xf4>
  8032f9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8032fc:	8a 00                	mov    (%eax),%al
  8032fe:	0f b6 d0             	movzbl %al,%edx
  803301:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803304:	8b 40 02             	mov    0x2(%eax),%eax
  803307:	c1 e2 04             	shl    $0x4,%edx
  80330a:	81 c2 60 50 80 00    	add    $0x805060,%edx
  803310:	89 02                	mov    %eax,(%edx)
  803312:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803315:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80331c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80331f:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803326:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803329:	8a 00                	mov    (%eax),%al
  80332b:	0f b6 c0             	movzbl %al,%eax
  80332e:	89 c2                	mov    %eax,%edx
  803330:	c1 e2 04             	shl    $0x4,%edx
  803333:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  803339:	8b 12                	mov    (%edx),%edx
  80333b:	4a                   	dec    %edx
  80333c:	c1 e0 04             	shl    $0x4,%eax
  80333f:	05 6c 50 80 00       	add    $0x80506c,%eax
  803344:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  803346:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803349:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  80334c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80334f:	8a 00                	mov    (%eax),%al
  803351:	8d 50 01             	lea    0x1(%eax),%edx
  803354:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803357:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  803359:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80335c:	8a 00                	mov    (%eax),%al
  80335e:	3c 0b                	cmp    $0xb,%al
  803360:	0f 86 d9 fe ff ff    	jbe    80323f <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  803366:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803369:	8a 00                	mov    (%eax),%al
  80336b:	3c 0b                	cmp    $0xb,%al
  80336d:	76 1c                	jbe    80338b <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  80336f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803372:	83 c0 0a             	add    $0xa,%eax
  803375:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  803378:	83 ec 0c             	sub    $0xc,%esp
  80337b:	ff 75 e0             	pushl  -0x20(%ebp)
  80337e:	e8 08 ed ff ff       	call   80208b <delete_buddy_space>
  803383:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  803386:	e9 af 00 00 00       	jmp    80343a <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  80338b:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  80338f:	75 17                	jne    8033a8 <free_block+0x18a>
  803391:	83 ec 04             	sub    $0x4,%esp
  803394:	68 98 48 80 00       	push   $0x804898
  803399:	68 8d 00 00 00       	push   $0x8d
  80339e:	68 bb 48 80 00       	push   $0x8048bb
  8033a3:	e8 56 d9 ff ff       	call   800cfe <_panic>
  8033a8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8033ab:	8a 00                	mov    (%eax),%al
  8033ad:	0f b6 c0             	movzbl %al,%eax
  8033b0:	c1 e0 04             	shl    $0x4,%eax
  8033b3:	05 60 50 80 00       	add    $0x805060,%eax
  8033b8:	8b 10                	mov    (%eax),%edx
  8033ba:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8033bd:	89 50 02             	mov    %edx,0x2(%eax)
  8033c0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8033c3:	8b 40 02             	mov    0x2(%eax),%eax
  8033c6:	85 c0                	test   %eax,%eax
  8033c8:	74 1a                	je     8033e4 <free_block+0x1c6>
  8033ca:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8033cd:	8a 00                	mov    (%eax),%al
  8033cf:	0f b6 c0             	movzbl %al,%eax
  8033d2:	c1 e0 04             	shl    $0x4,%eax
  8033d5:	05 60 50 80 00       	add    $0x805060,%eax
  8033da:	8b 00                	mov    (%eax),%eax
  8033dc:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8033df:	89 50 06             	mov    %edx,0x6(%eax)
  8033e2:	eb 16                	jmp    8033fa <free_block+0x1dc>
  8033e4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8033e7:	8a 00                	mov    (%eax),%al
  8033e9:	0f b6 c0             	movzbl %al,%eax
  8033ec:	c1 e0 04             	shl    $0x4,%eax
  8033ef:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  8033f5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8033f8:	89 02                	mov    %eax,(%edx)
  8033fa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8033fd:	8a 00                	mov    (%eax),%al
  8033ff:	0f b6 c0             	movzbl %al,%eax
  803402:	c1 e0 04             	shl    $0x4,%eax
  803405:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  80340b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80340e:	89 02                	mov    %eax,(%edx)
  803410:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803413:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80341a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80341d:	8a 00                	mov    (%eax),%al
  80341f:	0f b6 c0             	movzbl %al,%eax
  803422:	89 c2                	mov    %eax,%edx
  803424:	c1 e2 04             	shl    $0x4,%edx
  803427:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  80342d:	8b 12                	mov    (%edx),%edx
  80342f:	42                   	inc    %edx
  803430:	c1 e0 04             	shl    $0x4,%eax
  803433:	05 6c 50 80 00       	add    $0x80506c,%eax
  803438:	89 10                	mov    %edx,(%eax)
}
  80343a:	90                   	nop
  80343b:	c9                   	leave  
  80343c:	c3                   	ret    

0080343d <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  80343d:	55                   	push   %ebp
  80343e:	89 e5                	mov    %esp,%ebp
  803440:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if(va==NULL) return alloc_block(newSize);
  803443:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803447:	75 13                	jne    80345c <realloc_block+0x1f>
  803449:	83 ec 0c             	sub    $0xc,%esp
  80344c:	ff 75 0c             	pushl  0xc(%ebp)
  80344f:	e8 14 f9 ff ff       	call   802d68 <alloc_block>
  803454:	83 c4 10             	add    $0x10,%esp
  803457:	e9 a7 03 00 00       	jmp    803803 <realloc_block+0x3c6>
	if(newSize==0){
  80345c:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  803460:	75 18                	jne    80347a <realloc_block+0x3d>
		free_block(va);
  803462:	83 ec 0c             	sub    $0xc,%esp
  803465:	ff 75 08             	pushl  0x8(%ebp)
  803468:	e8 b1 fd ff ff       	call   80321e <free_block>
  80346d:	83 c4 10             	add    $0x10,%esp
		return NULL;
  803470:	b8 00 00 00 00       	mov    $0x0,%eax
  803475:	e9 89 03 00 00       	jmp    803803 <realloc_block+0x3c6>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
  80347a:	8b 45 08             	mov    0x8(%ebp),%eax
  80347d:	83 e8 0a             	sub    $0xa,%eax
  803480:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
  803483:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803486:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 real_size= newSize+META_DATA_SIZE;
  803489:	8b 45 0c             	mov    0xc(%ebp),%eax
  80348c:	83 c0 0a             	add    $0xa,%eax
  80348f:	89 45 dc             	mov    %eax,-0x24(%ebp)
	int needed_level=-1;
  803492:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  803499:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  8034a0:	eb 1e                	jmp    8034c0 <realloc_block+0x83>
		if(BLOCK_SIZE(i)>=real_size){
  8034a2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8034a5:	ba 01 00 00 00       	mov    $0x1,%edx
  8034aa:	88 c1                	mov    %al,%cl
  8034ac:	d3 e2                	shl    %cl,%edx
  8034ae:	89 d0                	mov    %edx,%eax
  8034b0:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8034b3:	72 08                	jb     8034bd <realloc_block+0x80>
			needed_level=i;
  8034b5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8034b8:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  8034bb:	eb 09                	jmp    8034c6 <realloc_block+0x89>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
	uint32 real_size= newSize+META_DATA_SIZE;
	int needed_level=-1;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  8034bd:	ff 45 f0             	incl   -0x10(%ebp)
  8034c0:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  8034c4:	7e dc                	jle    8034a2 <realloc_block+0x65>
		if(BLOCK_SIZE(i)>=real_size){
			needed_level=i;
			break;
		}
	}
	if(needed_level==-1) return NULL;
  8034c6:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  8034ca:	75 0a                	jne    8034d6 <realloc_block+0x99>
  8034cc:	b8 00 00 00 00       	mov    $0x0,%eax
  8034d1:	e9 2d 03 00 00       	jmp    803803 <realloc_block+0x3c6>
	if(needed_level<=cur->level){
  8034d6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8034d9:	8a 00                	mov    (%eax),%al
  8034db:	0f b6 c0             	movzbl %al,%eax
  8034de:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8034e1:	0f 8c 0b 01 00 00    	jl     8035f2 <realloc_block+0x1b5>
		while(cur->level>needed_level){
  8034e7:	e9 ed 00 00 00       	jmp    8035d9 <realloc_block+0x19c>
			uint32 baddress= (address^BLOCK_SIZE((cur->level-1)));
  8034ec:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8034ef:	8a 00                	mov    (%eax),%al
  8034f1:	0f b6 c0             	movzbl %al,%eax
  8034f4:	48                   	dec    %eax
  8034f5:	ba 01 00 00 00       	mov    $0x1,%edx
  8034fa:	88 c1                	mov    %al,%cl
  8034fc:	d3 e2                	shl    %cl,%edx
  8034fe:	89 d0                	mov    %edx,%eax
  803500:	33 45 e4             	xor    -0x1c(%ebp),%eax
  803503:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)baddress;
  803506:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803509:	89 45 d4             	mov    %eax,-0x2c(%ebp)
			cur->level--;
  80350c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80350f:	8a 00                	mov    (%eax),%al
  803511:	8d 50 ff             	lea    -0x1(%eax),%edx
  803514:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803517:	88 10                	mov    %dl,(%eax)
			buddy->level=cur->level;
  803519:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80351c:	8a 10                	mov    (%eax),%dl
  80351e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803521:	88 10                	mov    %dl,(%eax)
			buddy->is_free=1;
  803523:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803526:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
  80352a:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  80352e:	75 17                	jne    803547 <realloc_block+0x10a>
  803530:	83 ec 04             	sub    $0x4,%esp
  803533:	68 98 48 80 00       	push   $0x804898
  803538:	68 b4 00 00 00       	push   $0xb4
  80353d:	68 bb 48 80 00       	push   $0x8048bb
  803542:	e8 b7 d7 ff ff       	call   800cfe <_panic>
  803547:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80354a:	8a 00                	mov    (%eax),%al
  80354c:	0f b6 c0             	movzbl %al,%eax
  80354f:	c1 e0 04             	shl    $0x4,%eax
  803552:	05 60 50 80 00       	add    $0x805060,%eax
  803557:	8b 10                	mov    (%eax),%edx
  803559:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80355c:	89 50 02             	mov    %edx,0x2(%eax)
  80355f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803562:	8b 40 02             	mov    0x2(%eax),%eax
  803565:	85 c0                	test   %eax,%eax
  803567:	74 1a                	je     803583 <realloc_block+0x146>
  803569:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80356c:	8a 00                	mov    (%eax),%al
  80356e:	0f b6 c0             	movzbl %al,%eax
  803571:	c1 e0 04             	shl    $0x4,%eax
  803574:	05 60 50 80 00       	add    $0x805060,%eax
  803579:	8b 00                	mov    (%eax),%eax
  80357b:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  80357e:	89 50 06             	mov    %edx,0x6(%eax)
  803581:	eb 16                	jmp    803599 <realloc_block+0x15c>
  803583:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803586:	8a 00                	mov    (%eax),%al
  803588:	0f b6 c0             	movzbl %al,%eax
  80358b:	c1 e0 04             	shl    $0x4,%eax
  80358e:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  803594:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803597:	89 02                	mov    %eax,(%edx)
  803599:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80359c:	8a 00                	mov    (%eax),%al
  80359e:	0f b6 c0             	movzbl %al,%eax
  8035a1:	c1 e0 04             	shl    $0x4,%eax
  8035a4:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  8035aa:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8035ad:	89 02                	mov    %eax,(%edx)
  8035af:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8035b2:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8035b9:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8035bc:	8a 00                	mov    (%eax),%al
  8035be:	0f b6 c0             	movzbl %al,%eax
  8035c1:	89 c2                	mov    %eax,%edx
  8035c3:	c1 e2 04             	shl    $0x4,%edx
  8035c6:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  8035cc:	8b 12                	mov    (%edx),%edx
  8035ce:	42                   	inc    %edx
  8035cf:	c1 e0 04             	shl    $0x4,%eax
  8035d2:	05 6c 50 80 00       	add    $0x80506c,%eax
  8035d7:	89 10                	mov    %edx,(%eax)
			break;
		}
	}
	if(needed_level==-1) return NULL;
	if(needed_level<=cur->level){
		while(cur->level>needed_level){
  8035d9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8035dc:	8a 00                	mov    (%eax),%al
  8035de:	0f b6 c0             	movzbl %al,%eax
  8035e1:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8035e4:	0f 8f 02 ff ff ff    	jg     8034ec <realloc_block+0xaf>
			cur->level--;
			buddy->level=cur->level;
			buddy->is_free=1;
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
		}
		return va;
  8035ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8035ed:	e9 11 02 00 00       	jmp    803803 <realloc_block+0x3c6>
	}
	uint32 check_address=address;
  8035f2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8035f5:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int check_level=cur->level;
  8035f8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8035fb:	8a 00                	mov    (%eax),%al
  8035fd:	0f b6 c0             	movzbl %al,%eax
  803600:	89 45 e8             	mov    %eax,-0x18(%ebp)
	while(check_level<needed_level){
  803603:	eb 42                	jmp    803647 <realloc_block+0x20a>
		uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  803605:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803608:	ba 01 00 00 00       	mov    $0x1,%edx
  80360d:	88 c1                	mov    %al,%cl
  80360f:	d3 e2                	shl    %cl,%edx
  803611:	89 d0                	mov    %edx,%eax
  803613:	33 45 ec             	xor    -0x14(%ebp),%eax
  803616:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  803619:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80361c:	89 45 cc             	mov    %eax,-0x34(%ebp)
		if(buddy->is_free==1 && buddy->level==check_level){
  80361f:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803622:	8a 40 01             	mov    0x1(%eax),%al
  803625:	3c 01                	cmp    $0x1,%al
  803627:	75 26                	jne    80364f <realloc_block+0x212>
  803629:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80362c:	8a 00                	mov    (%eax),%al
  80362e:	0f b6 c0             	movzbl %al,%eax
  803631:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  803634:	75 19                	jne    80364f <realloc_block+0x212>
			if(buddy_address<check_address) check_address=buddy_address;
  803636:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803639:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  80363c:	73 06                	jae    803644 <realloc_block+0x207>
  80363e:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803641:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  803644:	ff 45 e8             	incl   -0x18(%ebp)
		}
		return va;
	}
	uint32 check_address=address;
	int check_level=cur->level;
	while(check_level<needed_level){
  803647:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80364a:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80364d:	7c b6                	jl     803605 <realloc_block+0x1c8>
			check_level++;
		}
		else break;

	}
	if(check_level==needed_level){
  80364f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803652:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803655:	0f 85 56 01 00 00    	jne    8037b1 <realloc_block+0x374>
		check_address=address;
  80365b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80365e:	89 45 ec             	mov    %eax,-0x14(%ebp)
		check_level=cur->level;
  803661:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803664:	8a 00                	mov    (%eax),%al
  803666:	0f b6 c0             	movzbl %al,%eax
  803669:	89 45 e8             	mov    %eax,-0x18(%ebp)
		while(check_level<needed_level){
  80366c:	e9 e4 00 00 00       	jmp    803755 <realloc_block+0x318>
			uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  803671:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803674:	ba 01 00 00 00       	mov    $0x1,%edx
  803679:	88 c1                	mov    %al,%cl
  80367b:	d3 e2                	shl    %cl,%edx
  80367d:	89 d0                	mov    %edx,%eax
  80367f:	33 45 ec             	xor    -0x14(%ebp),%eax
  803682:	89 45 c8             	mov    %eax,-0x38(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  803685:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803688:	89 45 c4             	mov    %eax,-0x3c(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  80368b:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  80368f:	75 17                	jne    8036a8 <realloc_block+0x26b>
  803691:	83 ec 04             	sub    $0x4,%esp
  803694:	68 d3 48 80 00       	push   $0x8048d3
  803699:	68 ca 00 00 00       	push   $0xca
  80369e:	68 bb 48 80 00       	push   $0x8048bb
  8036a3:	e8 56 d6 ff ff       	call   800cfe <_panic>
  8036a8:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8036ab:	8b 40 02             	mov    0x2(%eax),%eax
  8036ae:	85 c0                	test   %eax,%eax
  8036b0:	74 11                	je     8036c3 <realloc_block+0x286>
  8036b2:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8036b5:	8b 40 02             	mov    0x2(%eax),%eax
  8036b8:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  8036bb:	8b 52 06             	mov    0x6(%edx),%edx
  8036be:	89 50 06             	mov    %edx,0x6(%eax)
  8036c1:	eb 19                	jmp    8036dc <realloc_block+0x29f>
  8036c3:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8036c6:	8a 00                	mov    (%eax),%al
  8036c8:	0f b6 d0             	movzbl %al,%edx
  8036cb:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8036ce:	8b 40 06             	mov    0x6(%eax),%eax
  8036d1:	c1 e2 04             	shl    $0x4,%edx
  8036d4:	81 c2 64 50 80 00    	add    $0x805064,%edx
  8036da:	89 02                	mov    %eax,(%edx)
  8036dc:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8036df:	8b 40 06             	mov    0x6(%eax),%eax
  8036e2:	85 c0                	test   %eax,%eax
  8036e4:	74 11                	je     8036f7 <realloc_block+0x2ba>
  8036e6:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8036e9:	8b 40 06             	mov    0x6(%eax),%eax
  8036ec:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  8036ef:	8b 52 02             	mov    0x2(%edx),%edx
  8036f2:	89 50 02             	mov    %edx,0x2(%eax)
  8036f5:	eb 19                	jmp    803710 <realloc_block+0x2d3>
  8036f7:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8036fa:	8a 00                	mov    (%eax),%al
  8036fc:	0f b6 d0             	movzbl %al,%edx
  8036ff:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803702:	8b 40 02             	mov    0x2(%eax),%eax
  803705:	c1 e2 04             	shl    $0x4,%edx
  803708:	81 c2 60 50 80 00    	add    $0x805060,%edx
  80370e:	89 02                	mov    %eax,(%edx)
  803710:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803713:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80371a:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80371d:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803724:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803727:	8a 00                	mov    (%eax),%al
  803729:	0f b6 c0             	movzbl %al,%eax
  80372c:	89 c2                	mov    %eax,%edx
  80372e:	c1 e2 04             	shl    $0x4,%edx
  803731:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  803737:	8b 12                	mov    (%edx),%edx
  803739:	4a                   	dec    %edx
  80373a:	c1 e0 04             	shl    $0x4,%eax
  80373d:	05 6c 50 80 00       	add    $0x80506c,%eax
  803742:	89 10                	mov    %edx,(%eax)
			if(buddy_address<check_address) check_address=buddy_address;
  803744:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803747:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  80374a:	73 06                	jae    803752 <realloc_block+0x315>
  80374c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80374f:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  803752:	ff 45 e8             	incl   -0x18(%ebp)

	}
	if(check_level==needed_level){
		check_address=address;
		check_level=cur->level;
		while(check_level<needed_level){
  803755:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803758:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80375b:	0f 8c 10 ff ff ff    	jl     803671 <realloc_block+0x234>
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
			if(buddy_address<check_address) check_address=buddy_address;
			check_level++;
		}
		void *ret_address= (void *)(check_address+META_DATA_SIZE);
  803761:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803764:	83 c0 0a             	add    $0xa,%eax
  803767:	89 45 c0             	mov    %eax,-0x40(%ebp)
		if(va!=ret_address) memmove(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  80376a:	8b 45 08             	mov    0x8(%ebp),%eax
  80376d:	3b 45 c0             	cmp    -0x40(%ebp),%eax
  803770:	74 23                	je     803795 <realloc_block+0x358>
  803772:	83 ec 0c             	sub    $0xc,%esp
  803775:	ff 75 08             	pushl  0x8(%ebp)
  803778:	e8 bb f5 ff ff       	call   802d38 <get_block_size>
  80377d:	83 c4 10             	add    $0x10,%esp
  803780:	83 e8 0a             	sub    $0xa,%eax
  803783:	83 ec 04             	sub    $0x4,%esp
  803786:	50                   	push   %eax
  803787:	ff 75 08             	pushl  0x8(%ebp)
  80378a:	ff 75 c0             	pushl  -0x40(%ebp)
  80378d:	e8 1c e2 ff ff       	call   8019ae <memmove>
  803792:	83 c4 10             	add    $0x10,%esp
		struct BlockMetaData *final = (struct BlockMetaData *) check_address;
  803795:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803798:	89 45 bc             	mov    %eax,-0x44(%ebp)
		final->level=needed_level;
  80379b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80379e:	88 c2                	mov    %al,%dl
  8037a0:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8037a3:	88 10                	mov    %dl,(%eax)
		final->is_free=0;
  8037a5:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8037a8:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		return ret_address;
  8037ac:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8037af:	eb 52                	jmp    803803 <realloc_block+0x3c6>
	}
	void *ret_address=alloc_block(newSize);
  8037b1:	83 ec 0c             	sub    $0xc,%esp
  8037b4:	ff 75 0c             	pushl  0xc(%ebp)
  8037b7:	e8 ac f5 ff ff       	call   802d68 <alloc_block>
  8037bc:	83 c4 10             	add    $0x10,%esp
  8037bf:	89 45 b8             	mov    %eax,-0x48(%ebp)
	if(ret_address!=NULL){
  8037c2:	83 7d b8 00          	cmpl   $0x0,-0x48(%ebp)
  8037c6:	74 36                	je     8037fe <realloc_block+0x3c1>
		memcpy(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  8037c8:	83 ec 0c             	sub    $0xc,%esp
  8037cb:	ff 75 08             	pushl  0x8(%ebp)
  8037ce:	e8 65 f5 ff ff       	call   802d38 <get_block_size>
  8037d3:	83 c4 10             	add    $0x10,%esp
  8037d6:	83 e8 0a             	sub    $0xa,%eax
  8037d9:	83 ec 04             	sub    $0x4,%esp
  8037dc:	50                   	push   %eax
  8037dd:	ff 75 08             	pushl  0x8(%ebp)
  8037e0:	ff 75 b8             	pushl  -0x48(%ebp)
  8037e3:	e8 4e e1 ff ff       	call   801936 <memcpy>
  8037e8:	83 c4 10             	add    $0x10,%esp
		free_block(va);
  8037eb:	83 ec 0c             	sub    $0xc,%esp
  8037ee:	ff 75 08             	pushl  0x8(%ebp)
  8037f1:	e8 28 fa ff ff       	call   80321e <free_block>
  8037f6:	83 c4 10             	add    $0x10,%esp
		return ret_address;
  8037f9:	8b 45 b8             	mov    -0x48(%ebp),%eax
  8037fc:	eb 05                	jmp    803803 <realloc_block+0x3c6>
	}
	return NULL;
  8037fe:	b8 00 00 00 00       	mov    $0x0,%eax

}
  803803:	c9                   	leave  
  803804:	c3                   	ret    

00803805 <ipc_create_data_message>:


/********************/
/*User IPC Functions*/
/********************/
int ipc_create_data_message(uint8 *data, uint16 length, struct Message* msg){
  803805:	55                   	push   %ebp
  803806:	89 e5                	mov    %esp,%ebp
  803808:	83 ec 14             	sub    $0x14,%esp
  80380b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80380e:	66 89 45 ec          	mov    %ax,-0x14(%ebp)
    int i = 0;
  803812:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
    if (msg==NULL || data==NULL || length==0 ||length>MSG_MAX_SIZE ) {
  803819:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80381d:	74 15                	je     803834 <ipc_create_data_message+0x2f>
  80381f:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803823:	74 0f                	je     803834 <ipc_create_data_message+0x2f>
  803825:	66 83 7d ec 00       	cmpw   $0x0,-0x14(%ebp)
  80382a:	74 08                	je     803834 <ipc_create_data_message+0x2f>
  80382c:	66 81 7d ec 80 00    	cmpw   $0x80,-0x14(%ebp)
  803832:	76 07                	jbe    80383b <ipc_create_data_message+0x36>
        return E_MB_INV_MSG;
  803834:	b8 f7 ff ff ff       	mov    $0xfffffff7,%eax
  803839:	eb 3e                	jmp    803879 <ipc_create_data_message+0x74>
    }
    msg->type = MSG_DATA;
  80383b:	8b 45 10             	mov    0x10(%ebp),%eax
  80383e:	c6 40 08 01          	movb   $0x1,0x8(%eax)
    while(i<length){
  803842:	eb 1a                	jmp    80385e <ipc_create_data_message+0x59>
        msg->data[i] = data[i];
  803844:	8b 55 fc             	mov    -0x4(%ebp),%edx
  803847:	8b 45 08             	mov    0x8(%ebp),%eax
  80384a:	01 d0                	add    %edx,%eax
  80384c:	8a 00                	mov    (%eax),%al
  80384e:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803851:	8b 55 fc             	mov    -0x4(%ebp),%edx
  803854:	01 ca                	add    %ecx,%edx
  803856:	83 c2 09             	add    $0x9,%edx
  803859:	88 02                	mov    %al,(%edx)
        i++;
  80385b:	ff 45 fc             	incl   -0x4(%ebp)
    int i = 0;
    if (msg==NULL || data==NULL || length==0 ||length>MSG_MAX_SIZE ) {
        return E_MB_INV_MSG;
    }
    msg->type = MSG_DATA;
    while(i<length){
  80385e:	0f b7 45 ec          	movzwl -0x14(%ebp),%eax
  803862:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  803865:	7f dd                	jg     803844 <ipc_create_data_message+0x3f>
        msg->data[i] = data[i];
        i++;
    }
    msg->length = length;
  803867:	8b 55 10             	mov    0x10(%ebp),%edx
  80386a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80386d:	66 89 82 89 00 00 00 	mov    %ax,0x89(%edx)
    return 0;
  803874:	b8 00 00 00 00       	mov    $0x0,%eax
}
  803879:	c9                   	leave  
  80387a:	c3                   	ret    

0080387b <ipc_send>:

int ipc_send(uint32 destMailboxHandle,struct Message *msg){
  80387b:	55                   	push   %ebp
  80387c:	89 e5                	mov    %esp,%ebp
  80387e:	53                   	push   %ebx
  80387f:	83 ec 04             	sub    $0x4,%esp
    if(msg==NULL || msg->length>MSG_MAX_SIZE || msg->senderID != sys_getenvid()){
  803882:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  803886:	74 1e                	je     8038a6 <ipc_send+0x2b>
  803888:	8b 45 0c             	mov    0xc(%ebp),%eax
  80388b:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  803892:	66 3d 80 00          	cmp    $0x80,%ax
  803896:	77 0e                	ja     8038a6 <ipc_send+0x2b>
  803898:	8b 45 0c             	mov    0xc(%ebp),%eax
  80389b:	8b 18                	mov    (%eax),%ebx
  80389d:	e8 67 f1 ff ff       	call   802a09 <sys_getenvid>
  8038a2:	39 c3                	cmp    %eax,%ebx
  8038a4:	74 07                	je     8038ad <ipc_send+0x32>
        return E_MB_OPER_FAILED;
  8038a6:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  8038ab:	eb 2e                	jmp    8038db <ipc_send+0x60>
    }
    if(sys_ipc_send(destMailboxHandle, msg) != 0){
  8038ad:	83 ec 08             	sub    $0x8,%esp
  8038b0:	ff 75 0c             	pushl  0xc(%ebp)
  8038b3:	ff 75 08             	pushl  0x8(%ebp)
  8038b6:	e8 ec 02 00 00       	call   803ba7 <sys_ipc_send>
  8038bb:	83 c4 10             	add    $0x10,%esp
  8038be:	85 c0                	test   %eax,%eax
  8038c0:	74 14                	je     8038d6 <ipc_send+0x5b>
        panic("Error");
  8038c2:	83 ec 04             	sub    $0x4,%esp
  8038c5:	68 f4 48 80 00       	push   $0x8048f4
  8038ca:	6a 22                	push   $0x22
  8038cc:	68 fa 48 80 00       	push   $0x8048fa
  8038d1:	e8 28 d4 ff ff       	call   800cfe <_panic>
    }
    return 0;
  8038d6:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8038db:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8038de:	c9                   	leave  
  8038df:	c3                   	ret    

008038e0 <ipc_receive>:

int ipc_receive(uint32 srcMailboxHandle,struct Message *msg){
  8038e0:	55                   	push   %ebp
  8038e1:	89 e5                	mov    %esp,%ebp
  8038e3:	53                   	push   %ebx
  8038e4:	83 ec 04             	sub    $0x4,%esp
    if(msg==NULL || msg->length>MSG_MAX_SIZE || (msg->receiverID != sys_getenvid() && msg->receiverID != UINT_MAX)){
  8038e7:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8038eb:	74 2a                	je     803917 <ipc_receive+0x37>
  8038ed:	8b 45 0c             	mov    0xc(%ebp),%eax
  8038f0:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  8038f7:	66 3d 80 00          	cmp    $0x80,%ax
  8038fb:	77 1a                	ja     803917 <ipc_receive+0x37>
  8038fd:	8b 45 0c             	mov    0xc(%ebp),%eax
  803900:	8b 58 04             	mov    0x4(%eax),%ebx
  803903:	e8 01 f1 ff ff       	call   802a09 <sys_getenvid>
  803908:	39 c3                	cmp    %eax,%ebx
  80390a:	74 12                	je     80391e <ipc_receive+0x3e>
  80390c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80390f:	8b 40 04             	mov    0x4(%eax),%eax
  803912:	83 f8 ff             	cmp    $0xffffffff,%eax
  803915:	74 07                	je     80391e <ipc_receive+0x3e>
    return E_MB_OPER_FAILED;
  803917:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  80391c:	eb 2e                	jmp    80394c <ipc_receive+0x6c>
     }
     if(sys_ipc_receive(srcMailboxHandle,msg)!=0){
  80391e:	83 ec 08             	sub    $0x8,%esp
  803921:	ff 75 0c             	pushl  0xc(%ebp)
  803924:	ff 75 08             	pushl  0x8(%ebp)
  803927:	e8 9d 02 00 00       	call   803bc9 <sys_ipc_receive>
  80392c:	83 c4 10             	add    $0x10,%esp
  80392f:	85 c0                	test   %eax,%eax
  803931:	74 14                	je     803947 <ipc_receive+0x67>
    panic("Error");
  803933:	83 ec 04             	sub    $0x4,%esp
  803936:	68 f4 48 80 00       	push   $0x8048f4
  80393b:	6a 2c                	push   $0x2c
  80393d:	68 fa 48 80 00       	push   $0x8048fa
  803942:	e8 b7 d3 ff ff       	call   800cfe <_panic>
     }
    return 0;
  803947:	b8 00 00 00 00       	mov    $0x0,%eax

}
  80394c:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80394f:	c9                   	leave  
  803950:	c3                   	ret    

00803951 <ipc_broadcast>:

int ipc_broadcast(uint32 destMailboxHandle, struct Message *msg)
{
  803951:	55                   	push   %ebp
  803952:	89 e5                	mov    %esp,%ebp
  803954:	53                   	push   %ebx
  803955:	83 ec 14             	sub    $0x14,%esp
  int ret;

  if (msg == NULL || msg->senderID != sys_getenvid() || msg->receiverID != UINT_MAX)
  803958:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80395c:	74 19                	je     803977 <ipc_broadcast+0x26>
  80395e:	8b 45 0c             	mov    0xc(%ebp),%eax
  803961:	8b 18                	mov    (%eax),%ebx
  803963:	e8 a1 f0 ff ff       	call   802a09 <sys_getenvid>
  803968:	39 c3                	cmp    %eax,%ebx
  80396a:	75 0b                	jne    803977 <ipc_broadcast+0x26>
  80396c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80396f:	8b 40 04             	mov    0x4(%eax),%eax
  803972:	83 f8 ff             	cmp    $0xffffffff,%eax
  803975:	74 07                	je     80397e <ipc_broadcast+0x2d>
    return E_MB_OPER_FAILED;
  803977:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  80397c:	eb 56                	jmp    8039d4 <ipc_broadcast+0x83>

  if (msg->type == MSG_DATA && (msg->length == 0 || msg->length > MSG_MAX_SIZE))
  80397e:	8b 45 0c             	mov    0xc(%ebp),%eax
  803981:	8a 40 08             	mov    0x8(%eax),%al
  803984:	3c 01                	cmp    $0x1,%al
  803986:	75 26                	jne    8039ae <ipc_broadcast+0x5d>
  803988:	8b 45 0c             	mov    0xc(%ebp),%eax
  80398b:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  803992:	66 85 c0             	test   %ax,%ax
  803995:	74 10                	je     8039a7 <ipc_broadcast+0x56>
  803997:	8b 45 0c             	mov    0xc(%ebp),%eax
  80399a:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  8039a1:	66 3d 80 00          	cmp    $0x80,%ax
  8039a5:	76 07                	jbe    8039ae <ipc_broadcast+0x5d>
    return E_MB_OPER_FAILED;
  8039a7:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  8039ac:	eb 26                	jmp    8039d4 <ipc_broadcast+0x83>

  ret = sys_ipc_broadcast(destMailboxHandle, msg);
  8039ae:	83 ec 08             	sub    $0x8,%esp
  8039b1:	ff 75 0c             	pushl  0xc(%ebp)
  8039b4:	ff 75 08             	pushl  0x8(%ebp)
  8039b7:	e8 2f 02 00 00       	call   803beb <sys_ipc_broadcast>
  8039bc:	83 c4 10             	add    $0x10,%esp
  8039bf:	89 45 f4             	mov    %eax,-0xc(%ebp)
  if (ret < 0)
  8039c2:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8039c6:	79 07                	jns    8039cf <ipc_broadcast+0x7e>
    return E_MB_OPER_FAILED;
  8039c8:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  8039cd:	eb 05                	jmp    8039d4 <ipc_broadcast+0x83>

  return 0;
  8039cf:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8039d4:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8039d7:	c9                   	leave  
  8039d8:	c3                   	ret    

008039d9 <ipc_create_mailbox>:

/******************************************************************************/
int ipc_create_mailbox(char *mailboxName)
{
  8039d9:	55                   	push   %ebp
  8039da:	89 e5                	mov    %esp,%ebp
  8039dc:	83 ec 18             	sub    $0x18,%esp
  int ret;

  /* 1. If env list of handles is full, print error and fail. */
  if (LIST_SIZE(&(myEnv->mailboxHandles.mailbox_handles_list)) == MB_MAX_HANDLES)
  8039df:	a1 20 50 80 00       	mov    0x805020,%eax
  8039e4:	8b 80 60 11 00 00    	mov    0x1160(%eax),%eax
  8039ea:	83 f8 20             	cmp    $0x20,%eax
  8039ed:	75 22                	jne    803a11 <ipc_create_mailbox+0x38>
  {
    cprintf_colored(TEXT_ERROR_CLR, "[%d] run out of mailbox handles! can't create more\n", myEnv->env_id);
  8039ef:	a1 20 50 80 00       	mov    0x805020,%eax
  8039f4:	8b 40 08             	mov    0x8(%eax),%eax
  8039f7:	83 ec 04             	sub    $0x4,%esp
  8039fa:	50                   	push   %eax
  8039fb:	68 04 49 80 00       	push   $0x804904
  803a00:	6a 7c                	push   $0x7c
  803a02:	e8 f2 d5 ff ff       	call   800ff9 <cprintf_colored>
  803a07:	83 c4 10             	add    $0x10,%esp
    return E_MB_OPER_FAILED;
  803a0a:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  803a0f:	eb 21                	jmp    803a32 <ipc_create_mailbox+0x59>
  }

  /* 2. Call sys_ipc_create_mailbox(). */
  ret = sys_ipc_create_mailbox(mailboxName);
  803a11:	83 ec 0c             	sub    $0xc,%esp
  803a14:	ff 75 08             	pushl  0x8(%ebp)
  803a17:	e8 4a 01 00 00       	call   803b66 <sys_ipc_create_mailbox>
  803a1c:	83 c4 10             	add    $0x10,%esp
  803a1f:	89 45 f4             	mov    %eax,-0xc(%ebp)

  /* 3. Negative -> failure; otherwise ret IS the mailbox handle. */
  if (ret < 0)
  803a22:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  803a26:	79 07                	jns    803a2f <ipc_create_mailbox+0x56>
    return E_MB_OPER_FAILED;
  803a28:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  803a2d:	eb 03                	jmp    803a32 <ipc_create_mailbox+0x59>
  return ret;
  803a2f:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  803a32:	c9                   	leave  
  803a33:	c3                   	ret    

00803a34 <ipc_delete_mailbox>:

int ipc_delete_mailbox(uint32 mailboxHandle)
{
  803a34:	55                   	push   %ebp
  803a35:	89 e5                	mov    %esp,%ebp
  803a37:	83 ec 18             	sub    $0x18,%esp
  int ret = sys_ipc_delete_mailbox(mailboxHandle);
  803a3a:	83 ec 0c             	sub    $0xc,%esp
  803a3d:	ff 75 08             	pushl  0x8(%ebp)
  803a40:	e8 42 01 00 00       	call   803b87 <sys_ipc_delete_mailbox>
  803a45:	83 c4 10             	add    $0x10,%esp
  803a48:	89 45 f4             	mov    %eax,-0xc(%ebp)

  if (ret < 0)
  803a4b:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  803a4f:	79 07                	jns    803a58 <ipc_delete_mailbox+0x24>
    return E_MB_OPER_FAILED;
  803a51:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  803a56:	eb 05                	jmp    803a5d <ipc_delete_mailbox+0x29>
  return 0;
  803a58:	b8 00 00 00 00       	mov    $0x0,%eax
}
  803a5d:	c9                   	leave  
  803a5e:	c3                   	ret    

00803a5f <ipc_connect>:

int ipc_connect(uint32 ownerID, char *mailboxName, uint8 connectType)
{
  803a5f:	55                   	push   %ebp
  803a60:	89 e5                	mov    %esp,%ebp
  803a62:	83 ec 28             	sub    $0x28,%esp
  803a65:	8b 45 10             	mov    0x10(%ebp),%eax
  803a68:	88 45 e4             	mov    %al,-0x1c(%ebp)
  int ret;

  /* 1. The owner cannot connect to its own mailbox. */
  if (connectType == MB_OWNER)
  803a6b:	80 7d e4 01          	cmpb   $0x1,-0x1c(%ebp)
  803a6f:	75 22                	jne    803a93 <ipc_connect+0x34>
  {
    cprintf_colored(TEXT_ERROR_CLR, "[%d] is already the owner of %s mailbox! can't connect to it\n", myEnv->env_id, mailboxName);
  803a71:	a1 20 50 80 00       	mov    0x805020,%eax
  803a76:	8b 40 08             	mov    0x8(%eax),%eax
  803a79:	ff 75 0c             	pushl  0xc(%ebp)
  803a7c:	50                   	push   %eax
  803a7d:	68 38 49 80 00       	push   $0x804938
  803a82:	6a 7c                	push   $0x7c
  803a84:	e8 70 d5 ff ff       	call   800ff9 <cprintf_colored>
  803a89:	83 c4 10             	add    $0x10,%esp
    return E_MB_OPER_FAILED;
  803a8c:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  803a91:	eb 5b                	jmp    803aee <ipc_connect+0x8f>
  }

  /* 2. If env list of handles is full, print error and fail. */
  if (LIST_SIZE(&(myEnv->mailboxHandles.mailbox_handles_list)) == MB_MAX_HANDLES)
  803a93:	a1 20 50 80 00       	mov    0x805020,%eax
  803a98:	8b 80 60 11 00 00    	mov    0x1160(%eax),%eax
  803a9e:	83 f8 20             	cmp    $0x20,%eax
  803aa1:	75 22                	jne    803ac5 <ipc_connect+0x66>
  {
    cprintf_colored(TEXT_ERROR_CLR, "[%d] run out of mailbox handles! can't connect more\n", myEnv->env_id);
  803aa3:	a1 20 50 80 00       	mov    0x805020,%eax
  803aa8:	8b 40 08             	mov    0x8(%eax),%eax
  803aab:	83 ec 04             	sub    $0x4,%esp
  803aae:	50                   	push   %eax
  803aaf:	68 78 49 80 00       	push   $0x804978
  803ab4:	6a 7c                	push   $0x7c
  803ab6:	e8 3e d5 ff ff       	call   800ff9 <cprintf_colored>
  803abb:	83 c4 10             	add    $0x10,%esp
    return E_MB_OPER_FAILED;
  803abe:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  803ac3:	eb 29                	jmp    803aee <ipc_connect+0x8f>
  }

  /* 3. Call sys_ipc_connect(). */
  ret = sys_ipc_connect(ownerID, mailboxName, connectType);
  803ac5:	0f b6 45 e4          	movzbl -0x1c(%ebp),%eax
  803ac9:	83 ec 04             	sub    $0x4,%esp
  803acc:	50                   	push   %eax
  803acd:	ff 75 0c             	pushl  0xc(%ebp)
  803ad0:	ff 75 08             	pushl  0x8(%ebp)
  803ad3:	e8 43 00 00 00       	call   803b1b <sys_ipc_connect>
  803ad8:	83 c4 10             	add    $0x10,%esp
  803adb:	89 45 f4             	mov    %eax,-0xc(%ebp)

  /* 4. Negative -> failure; otherwise ret IS the mailbox handle. */
  if (ret < 0)
  803ade:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  803ae2:	79 07                	jns    803aeb <ipc_connect+0x8c>
    return E_MB_OPER_FAILED;
  803ae4:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  803ae9:	eb 03                	jmp    803aee <ipc_connect+0x8f>
  return ret;
  803aeb:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  803aee:	c9                   	leave  
  803aef:	c3                   	ret    

00803af0 <ipc_disconnect>:

int ipc_disconnect(uint32 mailboxHandle)
{
  803af0:	55                   	push   %ebp
  803af1:	89 e5                	mov    %esp,%ebp
  803af3:	83 ec 18             	sub    $0x18,%esp
  int ret = sys_ipc_disconnect(mailboxHandle);
  803af6:	83 ec 0c             	sub    $0xc,%esp
  803af9:	ff 75 08             	pushl  0x8(%ebp)
  803afc:	e8 45 00 00 00       	call   803b46 <sys_ipc_disconnect>
  803b01:	83 c4 10             	add    $0x10,%esp
  803b04:	89 45 f4             	mov    %eax,-0xc(%ebp)

  if (ret < 0)
  803b07:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  803b0b:	79 07                	jns    803b14 <ipc_disconnect+0x24>
    return E_MB_OPER_FAILED;
  803b0d:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  803b12:	eb 05                	jmp    803b19 <ipc_disconnect+0x29>
  return 0;
  803b14:	b8 00 00 00 00       	mov    $0x0,%eax
}
  803b19:	c9                   	leave  
  803b1a:	c3                   	ret    

00803b1b <sys_ipc_connect>:

/***********************/
/*User IPC System Calls*/
/***********************/
int sys_ipc_connect(uint32 ownerID, char *mailboxName, uint8 type)
{
  803b1b:	55                   	push   %ebp
  803b1c:	89 e5                	mov    %esp,%ebp
  803b1e:	83 ec 18             	sub    $0x18,%esp
  803b21:	8b 45 10             	mov    0x10(%ebp),%eax
  803b24:	88 45 f4             	mov    %al,-0xc(%ebp)
  return syscall(SYS_ipc_connect, ownerID, (uint32)mailboxName, (uint32)type, 0, 0);
  803b27:	0f b6 55 f4          	movzbl -0xc(%ebp),%edx
  803b2b:	8b 45 0c             	mov    0xc(%ebp),%eax
  803b2e:	83 ec 08             	sub    $0x8,%esp
  803b31:	6a 00                	push   $0x0
  803b33:	6a 00                	push   $0x0
  803b35:	52                   	push   %edx
  803b36:	50                   	push   %eax
  803b37:	ff 75 08             	pushl  0x8(%ebp)
  803b3a:	6a 2c                	push   $0x2c
  803b3c:	e8 fa eb ff ff       	call   80273b <syscall>
  803b41:	83 c4 20             	add    $0x20,%esp
}
  803b44:	c9                   	leave  
  803b45:	c3                   	ret    

00803b46 <sys_ipc_disconnect>:
int sys_ipc_disconnect(uint32 mailboxHandle)
{
  803b46:	55                   	push   %ebp
  803b47:	89 e5                	mov    %esp,%ebp
  803b49:	83 ec 08             	sub    $0x8,%esp
  return syscall(SYS_ipc_disconnect, mailboxHandle, 0, 0, 0, 0);
  803b4c:	83 ec 08             	sub    $0x8,%esp
  803b4f:	6a 00                	push   $0x0
  803b51:	6a 00                	push   $0x0
  803b53:	6a 00                	push   $0x0
  803b55:	6a 00                	push   $0x0
  803b57:	ff 75 08             	pushl  0x8(%ebp)
  803b5a:	6a 2d                	push   $0x2d
  803b5c:	e8 da eb ff ff       	call   80273b <syscall>
  803b61:	83 c4 20             	add    $0x20,%esp
}
  803b64:	c9                   	leave  
  803b65:	c3                   	ret    

00803b66 <sys_ipc_create_mailbox>:
int sys_ipc_create_mailbox(char *mailboxName)
{
  803b66:	55                   	push   %ebp
  803b67:	89 e5                	mov    %esp,%ebp
  803b69:	83 ec 08             	sub    $0x8,%esp
  return syscall(SYS_ipc_create_mailbox, (uint32)mailboxName, 0, 0, 0, 0);
  803b6c:	8b 45 08             	mov    0x8(%ebp),%eax
  803b6f:	83 ec 08             	sub    $0x8,%esp
  803b72:	6a 00                	push   $0x0
  803b74:	6a 00                	push   $0x0
  803b76:	6a 00                	push   $0x0
  803b78:	6a 00                	push   $0x0
  803b7a:	50                   	push   %eax
  803b7b:	6a 2e                	push   $0x2e
  803b7d:	e8 b9 eb ff ff       	call   80273b <syscall>
  803b82:	83 c4 20             	add    $0x20,%esp
}
  803b85:	c9                   	leave  
  803b86:	c3                   	ret    

00803b87 <sys_ipc_delete_mailbox>:
int sys_ipc_delete_mailbox(uint32 mailboxHandle)
{
  803b87:	55                   	push   %ebp
  803b88:	89 e5                	mov    %esp,%ebp
  803b8a:	83 ec 08             	sub    $0x8,%esp
  return syscall(SYS_ipc_delete_mailbox, mailboxHandle, 0, 0, 0, 0);
  803b8d:	83 ec 08             	sub    $0x8,%esp
  803b90:	6a 00                	push   $0x0
  803b92:	6a 00                	push   $0x0
  803b94:	6a 00                	push   $0x0
  803b96:	6a 00                	push   $0x0
  803b98:	ff 75 08             	pushl  0x8(%ebp)
  803b9b:	6a 2f                	push   $0x2f
  803b9d:	e8 99 eb ff ff       	call   80273b <syscall>
  803ba2:	83 c4 20             	add    $0x20,%esp
}
  803ba5:	c9                   	leave  
  803ba6:	c3                   	ret    

00803ba7 <sys_ipc_send>:
int sys_ipc_send(uint32 destMailboxHandle, struct Message *msg)
{
  803ba7:	55                   	push   %ebp
  803ba8:	89 e5                	mov    %esp,%ebp
  803baa:	83 ec 08             	sub    $0x8,%esp
  return syscall(SYS_ipc_send, destMailboxHandle, (uint32)msg, 0, 0, 0);
  803bad:	8b 45 0c             	mov    0xc(%ebp),%eax
  803bb0:	83 ec 08             	sub    $0x8,%esp
  803bb3:	6a 00                	push   $0x0
  803bb5:	6a 00                	push   $0x0
  803bb7:	6a 00                	push   $0x0
  803bb9:	50                   	push   %eax
  803bba:	ff 75 08             	pushl  0x8(%ebp)
  803bbd:	6a 30                	push   $0x30
  803bbf:	e8 77 eb ff ff       	call   80273b <syscall>
  803bc4:	83 c4 20             	add    $0x20,%esp
}
  803bc7:	c9                   	leave  
  803bc8:	c3                   	ret    

00803bc9 <sys_ipc_receive>:
int sys_ipc_receive(uint32 srcMailboxHandle, struct Message *msg)
{
  803bc9:	55                   	push   %ebp
  803bca:	89 e5                	mov    %esp,%ebp
  803bcc:	83 ec 08             	sub    $0x8,%esp
  return syscall(SYS_ipc_receive, srcMailboxHandle, (uint32)msg, 0, 0, 0);
  803bcf:	8b 45 0c             	mov    0xc(%ebp),%eax
  803bd2:	83 ec 08             	sub    $0x8,%esp
  803bd5:	6a 00                	push   $0x0
  803bd7:	6a 00                	push   $0x0
  803bd9:	6a 00                	push   $0x0
  803bdb:	50                   	push   %eax
  803bdc:	ff 75 08             	pushl  0x8(%ebp)
  803bdf:	6a 31                	push   $0x31
  803be1:	e8 55 eb ff ff       	call   80273b <syscall>
  803be6:	83 c4 20             	add    $0x20,%esp
}
  803be9:	c9                   	leave  
  803bea:	c3                   	ret    

00803beb <sys_ipc_broadcast>:
int sys_ipc_broadcast(uint32 destMailboxHandle, struct Message *msg)
{
  803beb:	55                   	push   %ebp
  803bec:	89 e5                	mov    %esp,%ebp
  803bee:	83 ec 08             	sub    $0x8,%esp
  return syscall(SYS_ipc_broadcast, destMailboxHandle, (uint32)msg, 0, 0, 0);
  803bf1:	8b 45 0c             	mov    0xc(%ebp),%eax
  803bf4:	83 ec 08             	sub    $0x8,%esp
  803bf7:	6a 00                	push   $0x0
  803bf9:	6a 00                	push   $0x0
  803bfb:	6a 00                	push   $0x0
  803bfd:	50                   	push   %eax
  803bfe:	ff 75 08             	pushl  0x8(%ebp)
  803c01:	6a 32                	push   $0x32
  803c03:	e8 33 eb ff ff       	call   80273b <syscall>
  803c08:	83 c4 20             	add    $0x20,%esp
}
  803c0b:	c9                   	leave  
  803c0c:	c3                   	ret    
  803c0d:	66 90                	xchg   %ax,%ax
  803c0f:	90                   	nop

00803c10 <__divdi3>:
  803c10:	55                   	push   %ebp
  803c11:	57                   	push   %edi
  803c12:	56                   	push   %esi
  803c13:	53                   	push   %ebx
  803c14:	83 ec 1c             	sub    $0x1c,%esp
  803c17:	8b 44 24 30          	mov    0x30(%esp),%eax
  803c1b:	8b 54 24 34          	mov    0x34(%esp),%edx
  803c1f:	8b 74 24 38          	mov    0x38(%esp),%esi
  803c23:	8b 7c 24 3c          	mov    0x3c(%esp),%edi
  803c27:	89 f9                	mov    %edi,%ecx
  803c29:	85 d2                	test   %edx,%edx
  803c2b:	0f 88 bb 00 00 00    	js     803cec <__divdi3+0xdc>
  803c31:	31 ed                	xor    %ebp,%ebp
  803c33:	85 c9                	test   %ecx,%ecx
  803c35:	0f 88 99 00 00 00    	js     803cd4 <__divdi3+0xc4>
  803c3b:	89 34 24             	mov    %esi,(%esp)
  803c3e:	89 7c 24 04          	mov    %edi,0x4(%esp)
  803c42:	89 44 24 0c          	mov    %eax,0xc(%esp)
  803c46:	89 d3                	mov    %edx,%ebx
  803c48:	8b 34 24             	mov    (%esp),%esi
  803c4b:	8b 7c 24 04          	mov    0x4(%esp),%edi
  803c4f:	89 74 24 08          	mov    %esi,0x8(%esp)
  803c53:	8b 34 24             	mov    (%esp),%esi
  803c56:	89 c1                	mov    %eax,%ecx
  803c58:	85 ff                	test   %edi,%edi
  803c5a:	75 10                	jne    803c6c <__divdi3+0x5c>
  803c5c:	8b 7c 24 08          	mov    0x8(%esp),%edi
  803c60:	39 d7                	cmp    %edx,%edi
  803c62:	76 4c                	jbe    803cb0 <__divdi3+0xa0>
  803c64:	f7 f7                	div    %edi
  803c66:	89 c1                	mov    %eax,%ecx
  803c68:	31 f6                	xor    %esi,%esi
  803c6a:	eb 08                	jmp    803c74 <__divdi3+0x64>
  803c6c:	39 d7                	cmp    %edx,%edi
  803c6e:	76 1c                	jbe    803c8c <__divdi3+0x7c>
  803c70:	31 f6                	xor    %esi,%esi
  803c72:	31 c9                	xor    %ecx,%ecx
  803c74:	89 c8                	mov    %ecx,%eax
  803c76:	89 f2                	mov    %esi,%edx
  803c78:	85 ed                	test   %ebp,%ebp
  803c7a:	74 07                	je     803c83 <__divdi3+0x73>
  803c7c:	f7 d8                	neg    %eax
  803c7e:	83 d2 00             	adc    $0x0,%edx
  803c81:	f7 da                	neg    %edx
  803c83:	83 c4 1c             	add    $0x1c,%esp
  803c86:	5b                   	pop    %ebx
  803c87:	5e                   	pop    %esi
  803c88:	5f                   	pop    %edi
  803c89:	5d                   	pop    %ebp
  803c8a:	c3                   	ret    
  803c8b:	90                   	nop
  803c8c:	0f bd f7             	bsr    %edi,%esi
  803c8f:	83 f6 1f             	xor    $0x1f,%esi
  803c92:	75 6c                	jne    803d00 <__divdi3+0xf0>
  803c94:	39 d7                	cmp    %edx,%edi
  803c96:	72 0e                	jb     803ca6 <__divdi3+0x96>
  803c98:	8b 7c 24 0c          	mov    0xc(%esp),%edi
  803c9c:	39 7c 24 08          	cmp    %edi,0x8(%esp)
  803ca0:	0f 87 ca 00 00 00    	ja     803d70 <__divdi3+0x160>
  803ca6:	b9 01 00 00 00       	mov    $0x1,%ecx
  803cab:	eb c7                	jmp    803c74 <__divdi3+0x64>
  803cad:	8d 76 00             	lea    0x0(%esi),%esi
  803cb0:	85 f6                	test   %esi,%esi
  803cb2:	75 0b                	jne    803cbf <__divdi3+0xaf>
  803cb4:	b8 01 00 00 00       	mov    $0x1,%eax
  803cb9:	31 d2                	xor    %edx,%edx
  803cbb:	f7 f6                	div    %esi
  803cbd:	89 c6                	mov    %eax,%esi
  803cbf:	31 d2                	xor    %edx,%edx
  803cc1:	89 d8                	mov    %ebx,%eax
  803cc3:	f7 f6                	div    %esi
  803cc5:	89 c7                	mov    %eax,%edi
  803cc7:	89 c8                	mov    %ecx,%eax
  803cc9:	f7 f6                	div    %esi
  803ccb:	89 c1                	mov    %eax,%ecx
  803ccd:	89 fe                	mov    %edi,%esi
  803ccf:	eb a3                	jmp    803c74 <__divdi3+0x64>
  803cd1:	8d 76 00             	lea    0x0(%esi),%esi
  803cd4:	f7 d5                	not    %ebp
  803cd6:	f7 de                	neg    %esi
  803cd8:	83 d7 00             	adc    $0x0,%edi
  803cdb:	f7 df                	neg    %edi
  803cdd:	89 34 24             	mov    %esi,(%esp)
  803ce0:	89 7c 24 04          	mov    %edi,0x4(%esp)
  803ce4:	e9 59 ff ff ff       	jmp    803c42 <__divdi3+0x32>
  803ce9:	8d 76 00             	lea    0x0(%esi),%esi
  803cec:	f7 d8                	neg    %eax
  803cee:	83 d2 00             	adc    $0x0,%edx
  803cf1:	f7 da                	neg    %edx
  803cf3:	bd ff ff ff ff       	mov    $0xffffffff,%ebp
  803cf8:	e9 36 ff ff ff       	jmp    803c33 <__divdi3+0x23>
  803cfd:	8d 76 00             	lea    0x0(%esi),%esi
  803d00:	b8 20 00 00 00       	mov    $0x20,%eax
  803d05:	29 f0                	sub    %esi,%eax
  803d07:	89 f1                	mov    %esi,%ecx
  803d09:	d3 e7                	shl    %cl,%edi
  803d0b:	8b 54 24 08          	mov    0x8(%esp),%edx
  803d0f:	88 c1                	mov    %al,%cl
  803d11:	d3 ea                	shr    %cl,%edx
  803d13:	89 d1                	mov    %edx,%ecx
  803d15:	09 f9                	or     %edi,%ecx
  803d17:	89 0c 24             	mov    %ecx,(%esp)
  803d1a:	8b 54 24 08          	mov    0x8(%esp),%edx
  803d1e:	89 f1                	mov    %esi,%ecx
  803d20:	d3 e2                	shl    %cl,%edx
  803d22:	89 54 24 08          	mov    %edx,0x8(%esp)
  803d26:	89 df                	mov    %ebx,%edi
  803d28:	88 c1                	mov    %al,%cl
  803d2a:	d3 ef                	shr    %cl,%edi
  803d2c:	89 f1                	mov    %esi,%ecx
  803d2e:	d3 e3                	shl    %cl,%ebx
  803d30:	8b 54 24 0c          	mov    0xc(%esp),%edx
  803d34:	88 c1                	mov    %al,%cl
  803d36:	d3 ea                	shr    %cl,%edx
  803d38:	09 d3                	or     %edx,%ebx
  803d3a:	89 d8                	mov    %ebx,%eax
  803d3c:	89 fa                	mov    %edi,%edx
  803d3e:	f7 34 24             	divl   (%esp)
  803d41:	89 d1                	mov    %edx,%ecx
  803d43:	89 c3                	mov    %eax,%ebx
  803d45:	f7 64 24 08          	mull   0x8(%esp)
  803d49:	39 d1                	cmp    %edx,%ecx
  803d4b:	72 17                	jb     803d64 <__divdi3+0x154>
  803d4d:	74 09                	je     803d58 <__divdi3+0x148>
  803d4f:	89 d9                	mov    %ebx,%ecx
  803d51:	31 f6                	xor    %esi,%esi
  803d53:	e9 1c ff ff ff       	jmp    803c74 <__divdi3+0x64>
  803d58:	8b 54 24 0c          	mov    0xc(%esp),%edx
  803d5c:	89 f1                	mov    %esi,%ecx
  803d5e:	d3 e2                	shl    %cl,%edx
  803d60:	39 c2                	cmp    %eax,%edx
  803d62:	73 eb                	jae    803d4f <__divdi3+0x13f>
  803d64:	8d 4b ff             	lea    -0x1(%ebx),%ecx
  803d67:	31 f6                	xor    %esi,%esi
  803d69:	e9 06 ff ff ff       	jmp    803c74 <__divdi3+0x64>
  803d6e:	66 90                	xchg   %ax,%ax
  803d70:	31 c9                	xor    %ecx,%ecx
  803d72:	e9 fd fe ff ff       	jmp    803c74 <__divdi3+0x64>
  803d77:	90                   	nop

00803d78 <__udivdi3>:
  803d78:	55                   	push   %ebp
  803d79:	57                   	push   %edi
  803d7a:	56                   	push   %esi
  803d7b:	53                   	push   %ebx
  803d7c:	83 ec 1c             	sub    $0x1c,%esp
  803d7f:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  803d83:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  803d87:	8b 7c 24 38          	mov    0x38(%esp),%edi
  803d8b:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  803d8f:	89 ca                	mov    %ecx,%edx
  803d91:	89 f8                	mov    %edi,%eax
  803d93:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  803d97:	85 f6                	test   %esi,%esi
  803d99:	75 2d                	jne    803dc8 <__udivdi3+0x50>
  803d9b:	39 cf                	cmp    %ecx,%edi
  803d9d:	77 65                	ja     803e04 <__udivdi3+0x8c>
  803d9f:	89 fd                	mov    %edi,%ebp
  803da1:	85 ff                	test   %edi,%edi
  803da3:	75 0b                	jne    803db0 <__udivdi3+0x38>
  803da5:	b8 01 00 00 00       	mov    $0x1,%eax
  803daa:	31 d2                	xor    %edx,%edx
  803dac:	f7 f7                	div    %edi
  803dae:	89 c5                	mov    %eax,%ebp
  803db0:	31 d2                	xor    %edx,%edx
  803db2:	89 c8                	mov    %ecx,%eax
  803db4:	f7 f5                	div    %ebp
  803db6:	89 c1                	mov    %eax,%ecx
  803db8:	89 d8                	mov    %ebx,%eax
  803dba:	f7 f5                	div    %ebp
  803dbc:	89 cf                	mov    %ecx,%edi
  803dbe:	89 fa                	mov    %edi,%edx
  803dc0:	83 c4 1c             	add    $0x1c,%esp
  803dc3:	5b                   	pop    %ebx
  803dc4:	5e                   	pop    %esi
  803dc5:	5f                   	pop    %edi
  803dc6:	5d                   	pop    %ebp
  803dc7:	c3                   	ret    
  803dc8:	39 ce                	cmp    %ecx,%esi
  803dca:	77 28                	ja     803df4 <__udivdi3+0x7c>
  803dcc:	0f bd fe             	bsr    %esi,%edi
  803dcf:	83 f7 1f             	xor    $0x1f,%edi
  803dd2:	75 40                	jne    803e14 <__udivdi3+0x9c>
  803dd4:	39 ce                	cmp    %ecx,%esi
  803dd6:	72 0a                	jb     803de2 <__udivdi3+0x6a>
  803dd8:	3b 44 24 08          	cmp    0x8(%esp),%eax
  803ddc:	0f 87 9e 00 00 00    	ja     803e80 <__udivdi3+0x108>
  803de2:	b8 01 00 00 00       	mov    $0x1,%eax
  803de7:	89 fa                	mov    %edi,%edx
  803de9:	83 c4 1c             	add    $0x1c,%esp
  803dec:	5b                   	pop    %ebx
  803ded:	5e                   	pop    %esi
  803dee:	5f                   	pop    %edi
  803def:	5d                   	pop    %ebp
  803df0:	c3                   	ret    
  803df1:	8d 76 00             	lea    0x0(%esi),%esi
  803df4:	31 ff                	xor    %edi,%edi
  803df6:	31 c0                	xor    %eax,%eax
  803df8:	89 fa                	mov    %edi,%edx
  803dfa:	83 c4 1c             	add    $0x1c,%esp
  803dfd:	5b                   	pop    %ebx
  803dfe:	5e                   	pop    %esi
  803dff:	5f                   	pop    %edi
  803e00:	5d                   	pop    %ebp
  803e01:	c3                   	ret    
  803e02:	66 90                	xchg   %ax,%ax
  803e04:	89 d8                	mov    %ebx,%eax
  803e06:	f7 f7                	div    %edi
  803e08:	31 ff                	xor    %edi,%edi
  803e0a:	89 fa                	mov    %edi,%edx
  803e0c:	83 c4 1c             	add    $0x1c,%esp
  803e0f:	5b                   	pop    %ebx
  803e10:	5e                   	pop    %esi
  803e11:	5f                   	pop    %edi
  803e12:	5d                   	pop    %ebp
  803e13:	c3                   	ret    
  803e14:	bd 20 00 00 00       	mov    $0x20,%ebp
  803e19:	89 eb                	mov    %ebp,%ebx
  803e1b:	29 fb                	sub    %edi,%ebx
  803e1d:	89 f9                	mov    %edi,%ecx
  803e1f:	d3 e6                	shl    %cl,%esi
  803e21:	89 c5                	mov    %eax,%ebp
  803e23:	88 d9                	mov    %bl,%cl
  803e25:	d3 ed                	shr    %cl,%ebp
  803e27:	89 e9                	mov    %ebp,%ecx
  803e29:	09 f1                	or     %esi,%ecx
  803e2b:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  803e2f:	89 f9                	mov    %edi,%ecx
  803e31:	d3 e0                	shl    %cl,%eax
  803e33:	89 c5                	mov    %eax,%ebp
  803e35:	89 d6                	mov    %edx,%esi
  803e37:	88 d9                	mov    %bl,%cl
  803e39:	d3 ee                	shr    %cl,%esi
  803e3b:	89 f9                	mov    %edi,%ecx
  803e3d:	d3 e2                	shl    %cl,%edx
  803e3f:	8b 44 24 08          	mov    0x8(%esp),%eax
  803e43:	88 d9                	mov    %bl,%cl
  803e45:	d3 e8                	shr    %cl,%eax
  803e47:	09 c2                	or     %eax,%edx
  803e49:	89 d0                	mov    %edx,%eax
  803e4b:	89 f2                	mov    %esi,%edx
  803e4d:	f7 74 24 0c          	divl   0xc(%esp)
  803e51:	89 d6                	mov    %edx,%esi
  803e53:	89 c3                	mov    %eax,%ebx
  803e55:	f7 e5                	mul    %ebp
  803e57:	39 d6                	cmp    %edx,%esi
  803e59:	72 19                	jb     803e74 <__udivdi3+0xfc>
  803e5b:	74 0b                	je     803e68 <__udivdi3+0xf0>
  803e5d:	89 d8                	mov    %ebx,%eax
  803e5f:	31 ff                	xor    %edi,%edi
  803e61:	e9 58 ff ff ff       	jmp    803dbe <__udivdi3+0x46>
  803e66:	66 90                	xchg   %ax,%ax
  803e68:	8b 54 24 08          	mov    0x8(%esp),%edx
  803e6c:	89 f9                	mov    %edi,%ecx
  803e6e:	d3 e2                	shl    %cl,%edx
  803e70:	39 c2                	cmp    %eax,%edx
  803e72:	73 e9                	jae    803e5d <__udivdi3+0xe5>
  803e74:	8d 43 ff             	lea    -0x1(%ebx),%eax
  803e77:	31 ff                	xor    %edi,%edi
  803e79:	e9 40 ff ff ff       	jmp    803dbe <__udivdi3+0x46>
  803e7e:	66 90                	xchg   %ax,%ax
  803e80:	31 c0                	xor    %eax,%eax
  803e82:	e9 37 ff ff ff       	jmp    803dbe <__udivdi3+0x46>
  803e87:	90                   	nop

00803e88 <__umoddi3>:
  803e88:	55                   	push   %ebp
  803e89:	57                   	push   %edi
  803e8a:	56                   	push   %esi
  803e8b:	53                   	push   %ebx
  803e8c:	83 ec 1c             	sub    $0x1c,%esp
  803e8f:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  803e93:	8b 74 24 34          	mov    0x34(%esp),%esi
  803e97:	8b 7c 24 38          	mov    0x38(%esp),%edi
  803e9b:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  803e9f:	89 44 24 0c          	mov    %eax,0xc(%esp)
  803ea3:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  803ea7:	89 f3                	mov    %esi,%ebx
  803ea9:	89 fa                	mov    %edi,%edx
  803eab:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  803eaf:	89 34 24             	mov    %esi,(%esp)
  803eb2:	85 c0                	test   %eax,%eax
  803eb4:	75 1a                	jne    803ed0 <__umoddi3+0x48>
  803eb6:	39 f7                	cmp    %esi,%edi
  803eb8:	0f 86 a2 00 00 00    	jbe    803f60 <__umoddi3+0xd8>
  803ebe:	89 c8                	mov    %ecx,%eax
  803ec0:	89 f2                	mov    %esi,%edx
  803ec2:	f7 f7                	div    %edi
  803ec4:	89 d0                	mov    %edx,%eax
  803ec6:	31 d2                	xor    %edx,%edx
  803ec8:	83 c4 1c             	add    $0x1c,%esp
  803ecb:	5b                   	pop    %ebx
  803ecc:	5e                   	pop    %esi
  803ecd:	5f                   	pop    %edi
  803ece:	5d                   	pop    %ebp
  803ecf:	c3                   	ret    
  803ed0:	39 f0                	cmp    %esi,%eax
  803ed2:	0f 87 ac 00 00 00    	ja     803f84 <__umoddi3+0xfc>
  803ed8:	0f bd e8             	bsr    %eax,%ebp
  803edb:	83 f5 1f             	xor    $0x1f,%ebp
  803ede:	0f 84 ac 00 00 00    	je     803f90 <__umoddi3+0x108>
  803ee4:	bf 20 00 00 00       	mov    $0x20,%edi
  803ee9:	29 ef                	sub    %ebp,%edi
  803eeb:	89 fe                	mov    %edi,%esi
  803eed:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  803ef1:	89 e9                	mov    %ebp,%ecx
  803ef3:	d3 e0                	shl    %cl,%eax
  803ef5:	89 d7                	mov    %edx,%edi
  803ef7:	89 f1                	mov    %esi,%ecx
  803ef9:	d3 ef                	shr    %cl,%edi
  803efb:	09 c7                	or     %eax,%edi
  803efd:	89 e9                	mov    %ebp,%ecx
  803eff:	d3 e2                	shl    %cl,%edx
  803f01:	89 14 24             	mov    %edx,(%esp)
  803f04:	89 d8                	mov    %ebx,%eax
  803f06:	d3 e0                	shl    %cl,%eax
  803f08:	89 c2                	mov    %eax,%edx
  803f0a:	8b 44 24 08          	mov    0x8(%esp),%eax
  803f0e:	d3 e0                	shl    %cl,%eax
  803f10:	89 44 24 04          	mov    %eax,0x4(%esp)
  803f14:	8b 44 24 08          	mov    0x8(%esp),%eax
  803f18:	89 f1                	mov    %esi,%ecx
  803f1a:	d3 e8                	shr    %cl,%eax
  803f1c:	09 d0                	or     %edx,%eax
  803f1e:	d3 eb                	shr    %cl,%ebx
  803f20:	89 da                	mov    %ebx,%edx
  803f22:	f7 f7                	div    %edi
  803f24:	89 d3                	mov    %edx,%ebx
  803f26:	f7 24 24             	mull   (%esp)
  803f29:	89 c6                	mov    %eax,%esi
  803f2b:	89 d1                	mov    %edx,%ecx
  803f2d:	39 d3                	cmp    %edx,%ebx
  803f2f:	0f 82 87 00 00 00    	jb     803fbc <__umoddi3+0x134>
  803f35:	0f 84 91 00 00 00    	je     803fcc <__umoddi3+0x144>
  803f3b:	8b 54 24 04          	mov    0x4(%esp),%edx
  803f3f:	29 f2                	sub    %esi,%edx
  803f41:	19 cb                	sbb    %ecx,%ebx
  803f43:	89 d8                	mov    %ebx,%eax
  803f45:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  803f49:	d3 e0                	shl    %cl,%eax
  803f4b:	89 e9                	mov    %ebp,%ecx
  803f4d:	d3 ea                	shr    %cl,%edx
  803f4f:	09 d0                	or     %edx,%eax
  803f51:	89 e9                	mov    %ebp,%ecx
  803f53:	d3 eb                	shr    %cl,%ebx
  803f55:	89 da                	mov    %ebx,%edx
  803f57:	83 c4 1c             	add    $0x1c,%esp
  803f5a:	5b                   	pop    %ebx
  803f5b:	5e                   	pop    %esi
  803f5c:	5f                   	pop    %edi
  803f5d:	5d                   	pop    %ebp
  803f5e:	c3                   	ret    
  803f5f:	90                   	nop
  803f60:	89 fd                	mov    %edi,%ebp
  803f62:	85 ff                	test   %edi,%edi
  803f64:	75 0b                	jne    803f71 <__umoddi3+0xe9>
  803f66:	b8 01 00 00 00       	mov    $0x1,%eax
  803f6b:	31 d2                	xor    %edx,%edx
  803f6d:	f7 f7                	div    %edi
  803f6f:	89 c5                	mov    %eax,%ebp
  803f71:	89 f0                	mov    %esi,%eax
  803f73:	31 d2                	xor    %edx,%edx
  803f75:	f7 f5                	div    %ebp
  803f77:	89 c8                	mov    %ecx,%eax
  803f79:	f7 f5                	div    %ebp
  803f7b:	89 d0                	mov    %edx,%eax
  803f7d:	e9 44 ff ff ff       	jmp    803ec6 <__umoddi3+0x3e>
  803f82:	66 90                	xchg   %ax,%ax
  803f84:	89 c8                	mov    %ecx,%eax
  803f86:	89 f2                	mov    %esi,%edx
  803f88:	83 c4 1c             	add    $0x1c,%esp
  803f8b:	5b                   	pop    %ebx
  803f8c:	5e                   	pop    %esi
  803f8d:	5f                   	pop    %edi
  803f8e:	5d                   	pop    %ebp
  803f8f:	c3                   	ret    
  803f90:	3b 04 24             	cmp    (%esp),%eax
  803f93:	72 06                	jb     803f9b <__umoddi3+0x113>
  803f95:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  803f99:	77 0f                	ja     803faa <__umoddi3+0x122>
  803f9b:	89 f2                	mov    %esi,%edx
  803f9d:	29 f9                	sub    %edi,%ecx
  803f9f:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  803fa3:	89 14 24             	mov    %edx,(%esp)
  803fa6:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  803faa:	8b 44 24 04          	mov    0x4(%esp),%eax
  803fae:	8b 14 24             	mov    (%esp),%edx
  803fb1:	83 c4 1c             	add    $0x1c,%esp
  803fb4:	5b                   	pop    %ebx
  803fb5:	5e                   	pop    %esi
  803fb6:	5f                   	pop    %edi
  803fb7:	5d                   	pop    %ebp
  803fb8:	c3                   	ret    
  803fb9:	8d 76 00             	lea    0x0(%esi),%esi
  803fbc:	2b 04 24             	sub    (%esp),%eax
  803fbf:	19 fa                	sbb    %edi,%edx
  803fc1:	89 d1                	mov    %edx,%ecx
  803fc3:	89 c6                	mov    %eax,%esi
  803fc5:	e9 71 ff ff ff       	jmp    803f3b <__umoddi3+0xb3>
  803fca:	66 90                	xchg   %ax,%ax
  803fcc:	39 44 24 04          	cmp    %eax,0x4(%esp)
  803fd0:	72 ea                	jb     803fbc <__umoddi3+0x134>
  803fd2:	89 d9                	mov    %ebx,%ecx
  803fd4:	e9 62 ff ff ff       	jmp    803f3b <__umoddi3+0xb3>
