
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
  800223:	e8 d0 27 00 00       	call   8029f8 <sys_getenvid>
  800228:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int32 parentenvID = sys_getparentenvid();
  80022b:	e8 fa 27 00 00       	call   802a2a <sys_getparentenvid>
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
  800258:	e8 f1 37 00 00       	call   803a4e <ipc_connect>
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
  8002ae:	e8 b7 35 00 00       	call   80386a <ipc_send>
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
  8002cc:	e8 fe 35 00 00       	call   8038cf <ipc_receive>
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
  8002fe:	e8 d5 22 00 00       	call   8025d8 <sget>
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
  800343:	e8 06 37 00 00       	call   803a4e <ipc_connect>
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
  800383:	e8 50 22 00 00       	call   8025d8 <sget>
  800388:	83 c4 10             	add    $0x10,%esp
  80038b:	89 45 d4             	mov    %eax,-0x2c(%ebp)
	numOfElements = sget(parentenvID,"arrSize") ;
  80038e:	83 ec 08             	sub    $0x8,%esp
  800391:	68 9e 40 80 00       	push   $0x80409e
  800396:	ff 75 ec             	pushl  -0x14(%ebp)
  800399:	e8 3a 22 00 00       	call   8025d8 <sget>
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
  8003b7:	e8 66 21 00 00       	call   802522 <smalloc>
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
  80044d:	e8 7d 34 00 00       	call   8038cf <ipc_receive>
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
  80049b:	e8 3f 36 00 00       	call   803adf <ipc_disconnect>
  8004a0:	83 c4 10             	add    $0x10,%esp
	consMutexHandle = ipc_connect(myEnv->env_parent_id, "cons_mutex", MB_SENDER);
  8004a3:	a1 20 50 80 00       	mov    0x805020,%eax
  8004a8:	8b 40 0c             	mov    0xc(%eax),%eax
  8004ab:	83 ec 04             	sub    $0x4,%esp
  8004ae:	6a 02                	push   $0x2
  8004b0:	68 7a 40 80 00       	push   $0x80407a
  8004b5:	50                   	push   %eax
  8004b6:	e8 93 35 00 00       	call   803a4e <ipc_connect>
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
  8004dd:	e8 88 33 00 00       	call   80386a <ipc_send>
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
  800510:	e8 0d 20 00 00       	call   802522 <smalloc>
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
  80053b:	e8 e2 1f 00 00       	call   802522 <smalloc>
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
  800566:	e8 b7 1f 00 00       	call   802522 <smalloc>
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
  800588:	e8 95 1f 00 00       	call   802522 <smalloc>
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
  8005aa:	e8 73 1f 00 00       	call   802522 <smalloc>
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
  8005c7:	e8 13 35 00 00       	call   803adf <ipc_disconnect>
  8005cc:	83 c4 10             	add    $0x10,%esp
	consMutexHandle = ipc_connect(myEnv->env_parent_id, "cons_mutex", MB_RECEIVER);
  8005cf:	a1 20 50 80 00       	mov    0x805020,%eax
  8005d4:	8b 40 0c             	mov    0xc(%eax),%eax
  8005d7:	83 ec 04             	sub    $0x4,%esp
  8005da:	6a 03                	push   $0x3
  8005dc:	68 7a 40 80 00       	push   $0x80407a
  8005e1:	50                   	push   %eax
  8005e2:	e8 67 34 00 00       	call   803a4e <ipc_connect>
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
  800609:	e8 c1 32 00 00       	call   8038cf <ipc_receive>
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
  80064a:	e8 90 34 00 00       	call   803adf <ipc_disconnect>
  80064f:	83 c4 10             	add    $0x10,%esp
	consMutexHandle = ipc_connect(myEnv->env_parent_id, "cons_mutex", MB_SENDER);
  800652:	a1 20 50 80 00       	mov    0x805020,%eax
  800657:	8b 40 0c             	mov    0xc(%eax),%eax
  80065a:	83 ec 04             	sub    $0x4,%esp
  80065d:	6a 02                	push   $0x2
  80065f:	68 7a 40 80 00       	push   $0x80407a
  800664:	50                   	push   %eax
  800665:	e8 e4 33 00 00       	call   803a4e <ipc_connect>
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
  80068c:	e8 d9 31 00 00       	call   80386a <ipc_send>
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
  8006de:	e8 87 31 00 00       	call   80386a <ipc_send>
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
  8009a1:	e8 56 32 00 00       	call   803bfc <__divdi3>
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
  800a68:	e8 8f 31 00 00       	call   803bfc <__divdi3>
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
  800a8d:	e8 7f 1f 00 00       	call   802a11 <sys_getenvindex>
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
  800b36:	e8 d6 20 00 00       	call   802c11 <sys_utilities>
  800b3b:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800b3e:	e8 56 1c 00 00       	call   802799 <sys_lock_cons>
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
  800b5a:	e8 d0 20 00 00       	call   802c2f <sys_get_optimal_num_faults>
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
  800b95:	e8 77 20 00 00       	call   802c11 <sys_utilities>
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
  800cc7:	e8 e7 1a 00 00       	call   8027b3 <sys_unlock_cons>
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
  800ce5:	e8 f3 1c 00 00       	call   8029dd <sys_destroy_env>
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
  800cf6:	e8 48 1d 00 00       	call   802a43 <sys_exit_env>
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
  800f37:	e8 19 18 00 00       	call   802755 <sys_cputs>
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
  800fb5:	e8 9b 17 00 00       	call   802755 <sys_cputs>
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
  801044:	e8 50 17 00 00       	call   802799 <sys_lock_cons>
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
  801064:	e8 4a 17 00 00       	call   8027b3 <sys_unlock_cons>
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
  8010ae:	e8 b1 2c 00 00       	call   803d64 <__udivdi3>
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
  8010fe:	e8 71 2d 00 00       	call   803e74 <__umoddi3>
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
  801ec0:	e8 d8 0d 00 00       	call   802c9d <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801ec5:	e8 82 0c 00 00       	call   802b4c <sys_get_uheap_strategy>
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
	uint32 index = ugetindex(va);
  802091:	ff 75 08             	pushl  0x8(%ebp)
  802094:	e8 57 fe ff ff       	call   801ef0 <ugetindex>
  802099:	83 c4 04             	add    $0x4,%esp
  80209c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  80209f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020a2:	c7 04 85 c0 51 a0 00 	movl   $0x0,0xa051c0(,%eax,4)
  8020a9:	00 00 00 00 
	free(va);
  8020ad:	83 ec 0c             	sub    $0xc,%esp
  8020b0:	ff 75 08             	pushl  0x8(%ebp)
  8020b3:	e8 50 02 00 00       	call   802308 <free>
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
  8020d4:	e9 2d 02 00 00       	jmp    802306 <malloc+0x248>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  8020d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8020dc:	83 c0 0a             	add    $0xa,%eax
  8020df:	3d 00 08 00 00       	cmp    $0x800,%eax
  8020e4:	77 13                	ja     8020f9 <malloc+0x3b>
  8020e6:	83 ec 0c             	sub    $0xc,%esp
  8020e9:	ff 75 08             	pushl  0x8(%ebp)
  8020ec:	e8 66 0c 00 00       	call   802d57 <alloc_block>
  8020f1:	83 c4 10             	add    $0x10,%esp
  8020f4:	e9 0d 02 00 00       	jmp    802306 <malloc+0x248>
	size = ROUNDUP(size, PAGE_SIZE);
  8020f9:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  802100:	8b 55 08             	mov    0x8(%ebp),%edx
  802103:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802106:	01 d0                	add    %edx,%eax
  802108:	48                   	dec    %eax
  802109:	89 45 e8             	mov    %eax,-0x18(%ebp)
  80210c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80210f:	ba 00 00 00 00       	mov    $0x0,%edx
  802114:	f7 75 ec             	divl   -0x14(%ebp)
  802117:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80211a:	29 d0                	sub    %edx,%eax
  80211c:	89 45 08             	mov    %eax,0x8(%ebp)
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  80211f:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  802126:	76 0a                	jbe    802132 <malloc+0x74>
  802128:	b8 00 00 00 00       	mov    $0x0,%eax
  80212d:	e9 d4 01 00 00       	jmp    802306 <malloc+0x248>
	uint32 cur, mx = UMAXXING;
  802132:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  802139:	a1 08 50 80 00       	mov    0x805008,%eax
  80213e:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802141:	eb 4b                	jmp    80218e <malloc+0xd0>
	{
		if(usz[cur] == size){
  802143:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802146:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  80214d:	3b 45 08             	cmp    0x8(%ebp),%eax
  802150:	75 08                	jne    80215a <malloc+0x9c>
			mx = cur;
  802152:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802155:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  802158:	eb 3d                	jmp    802197 <malloc+0xd9>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  80215a:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  802161:	74 18                	je     80217b <malloc+0xbd>
  802163:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802166:	8b 14 85 60 51 88 00 	mov    0x885160(,%eax,4),%edx
  80216d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802170:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  802177:	39 c2                	cmp    %eax,%edx
  802179:	73 06                	jae    802181 <malloc+0xc3>
  80217b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80217e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	size = ROUNDUP(size, PAGE_SIZE);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  802181:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802184:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  80218b:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80218e:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  802195:	75 ac                	jne    802143 <malloc+0x85>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  802197:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  80219e:	0f 84 a3 00 00 00    	je     802247 <malloc+0x189>
  8021a4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8021a7:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  8021ae:	3b 45 08             	cmp    0x8(%ebp),%eax
  8021b1:	0f 86 90 00 00 00    	jbe    802247 <malloc+0x189>
		uint32 ret = ugetaddr(mx);
  8021b7:	83 ec 0c             	sub    $0xc,%esp
  8021ba:	ff 75 f0             	pushl  -0x10(%ebp)
  8021bd:	e8 4d fd ff ff       	call   801f0f <ugetaddr>
  8021c2:	83 c4 10             	add    $0x10,%esp
  8021c5:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  8021c8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8021cb:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  8021d2:	2b 45 08             	sub    0x8(%ebp),%eax
  8021d5:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  8021d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8021db:	c1 e8 0c             	shr    $0xc,%eax
  8021de:	89 c2                	mov    %eax,%edx
  8021e0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8021e3:	01 d0                	add    %edx,%eax
  8021e5:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  8021e8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8021eb:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  8021f2:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  8021f5:	83 ec 0c             	sub    $0xc,%esp
  8021f8:	ff 75 f0             	pushl  -0x10(%ebp)
  8021fb:	e8 1f fd ff ff       	call   801f1f <uremgap>
  802200:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  802203:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802206:	8b 55 08             	mov    0x8(%ebp),%edx
  802209:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
		usz[newadd] = newsz;
  802210:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802213:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802216:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
		uaddgap(prv, newadd);
  80221d:	83 ec 08             	sub    $0x8,%esp
  802220:	ff 75 dc             	pushl  -0x24(%ebp)
  802223:	ff 75 d8             	pushl  -0x28(%ebp)
  802226:	e8 90 fd ff ff       	call   801fbb <uaddgap>
  80222b:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  80222e:	83 ec 08             	sub    $0x8,%esp
  802231:	ff 75 08             	pushl  0x8(%ebp)
  802234:	ff 75 e4             	pushl  -0x1c(%ebp)
  802237:	e8 45 0a 00 00       	call   802c81 <sys_allocate_user_mem>
  80223c:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  80223f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802242:	e9 bf 00 00 00       	jmp    802306 <malloc+0x248>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  802247:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  80224e:	74 51                	je     8022a1 <malloc+0x1e3>
  802250:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802253:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  80225a:	3b 45 08             	cmp    0x8(%ebp),%eax
  80225d:	75 42                	jne    8022a1 <malloc+0x1e3>
		uint32 ret = ugetaddr(mx);
  80225f:	83 ec 0c             	sub    $0xc,%esp
  802262:	ff 75 f0             	pushl  -0x10(%ebp)
  802265:	e8 a5 fc ff ff       	call   801f0f <ugetaddr>
  80226a:	83 c4 10             	add    $0x10,%esp
  80226d:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  802270:	83 ec 0c             	sub    $0xc,%esp
  802273:	ff 75 f0             	pushl  -0x10(%ebp)
  802276:	e8 a4 fc ff ff       	call   801f1f <uremgap>
  80227b:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  80227e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802281:	8b 55 08             	mov    0x8(%ebp),%edx
  802284:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
		sys_allocate_user_mem(ret, size);
  80228b:	83 ec 08             	sub    $0x8,%esp
  80228e:	ff 75 08             	pushl  0x8(%ebp)
  802291:	ff 75 d4             	pushl  -0x2c(%ebp)
  802294:	e8 e8 09 00 00       	call   802c81 <sys_allocate_user_mem>
  802299:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  80229c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80229f:	eb 65                	jmp    802306 <malloc+0x248>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  8022a1:	a1 4c 50 80 00       	mov    0x80504c,%eax
  8022a6:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  8022ab:	29 c2                	sub    %eax,%edx
  8022ad:	89 d0                	mov    %edx,%eax
  8022af:	3b 45 08             	cmp    0x8(%ebp),%eax
  8022b2:	73 07                	jae    8022bb <malloc+0x1fd>
  8022b4:	b8 00 00 00 00       	mov    $0x0,%eax
  8022b9:	eb 4b                	jmp    802306 <malloc+0x248>
		uint32 ret = uheapPageAllocBreak;
  8022bb:	a1 4c 50 80 00       	mov    0x80504c,%eax
  8022c0:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  8022c3:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8022c6:	83 ec 0c             	sub    $0xc,%esp
  8022c9:	50                   	push   %eax
  8022ca:	e8 21 fc ff ff       	call   801ef0 <ugetindex>
  8022cf:	83 c4 10             	add    $0x10,%esp
  8022d2:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  8022d5:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8022d8:	8b 55 08             	mov    0x8(%ebp),%edx
  8022db:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
		uheapPageAllocBreak += size;
  8022e2:	8b 15 4c 50 80 00    	mov    0x80504c,%edx
  8022e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8022eb:	01 d0                	add    %edx,%eax
  8022ed:	a3 4c 50 80 00       	mov    %eax,0x80504c
		sys_allocate_user_mem(ret, size);
  8022f2:	83 ec 08             	sub    $0x8,%esp
  8022f5:	ff 75 08             	pushl  0x8(%ebp)
  8022f8:	ff 75 d0             	pushl  -0x30(%ebp)
  8022fb:	e8 81 09 00 00       	call   802c81 <sys_allocate_user_mem>
  802300:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  802303:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  802306:	c9                   	leave  
  802307:	c3                   	ret    

00802308 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  802308:	55                   	push   %ebp
  802309:	89 e5                	mov    %esp,%ebp
  80230b:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  80230e:	8b 45 08             	mov    0x8(%ebp),%eax
  802311:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  802314:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802317:	85 c0                	test   %eax,%eax
  802319:	0f 89 fd 01 00 00    	jns    80251c <free+0x214>
  80231f:	a1 4c 50 80 00       	mov    0x80504c,%eax
  802324:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  802327:	0f 83 ef 01 00 00    	jae    80251c <free+0x214>
  80232d:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  802331:	0f 84 e5 01 00 00    	je     80251c <free+0x214>
	uint32 index = ugetindex((void*)va);
  802337:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80233a:	50                   	push   %eax
  80233b:	e8 b0 fb ff ff       	call   801ef0 <ugetindex>
  802340:	83 c4 04             	add    $0x4,%esp
  802343:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  802346:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802349:	8b 04 85 c0 51 a0 00 	mov    0xa051c0(,%eax,4),%eax
  802350:	85 c0                	test   %eax,%eax
  802352:	74 13                	je     802367 <free+0x5f>
		free_block(virtual_address);
  802354:	83 ec 0c             	sub    $0xc,%esp
  802357:	ff 75 08             	pushl  0x8(%ebp)
  80235a:	e8 ae 0e 00 00       	call   80320d <free_block>
  80235f:	83 c4 10             	add    $0x10,%esp
		return;
  802362:	e9 b9 01 00 00       	jmp    802520 <free+0x218>
	}
	uint32 size = usz[index];
  802367:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80236a:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  802371:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  802374:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802377:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  80237a:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  802381:	a1 08 50 80 00       	mov    0x805008,%eax
  802386:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802389:	eb 1b                	jmp    8023a6 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  80238b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80238e:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802391:	73 1e                	jae    8023b1 <free+0xa9>
  802393:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802396:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  802399:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80239c:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  8023a3:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8023a6:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  8023ad:	75 dc                	jne    80238b <free+0x83>
  8023af:	eb 01                	jmp    8023b2 <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  8023b1:	90                   	nop
	}
	uaddgap(insertidx, cur);
  8023b2:	83 ec 08             	sub    $0x8,%esp
  8023b5:	ff 75 e0             	pushl  -0x20(%ebp)
  8023b8:	ff 75 f0             	pushl  -0x10(%ebp)
  8023bb:	e8 fb fb ff ff       	call   801fbb <uaddgap>
  8023c0:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  8023c3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8023c6:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  8023cd:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  8023d0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8023d3:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  8023da:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  8023dd:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  8023e4:	74 55                	je     80243b <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  8023e6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8023e9:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  8023f0:	c1 e8 0c             	shr    $0xc,%eax
  8023f3:	89 c2                	mov    %eax,%edx
  8023f5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8023f8:	01 d0                	add    %edx,%eax
  8023fa:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8023fd:	75 3c                	jne    80243b <free+0x133>
			usz[cur] += usz[nxt];
  8023ff:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802402:	8b 14 85 60 51 88 00 	mov    0x885160(,%eax,4),%edx
  802409:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80240c:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  802413:	01 c2                	add    %eax,%edx
  802415:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802418:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
			usz[nxt] = 0;
  80241f:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802422:	c7 04 85 60 51 88 00 	movl   $0x0,0x885160(,%eax,4)
  802429:	00 00 00 00 
			uremgap(nxt);
  80242d:	83 ec 0c             	sub    $0xc,%esp
  802430:	ff 75 dc             	pushl  -0x24(%ebp)
  802433:	e8 e7 fa ff ff       	call   801f1f <uremgap>
  802438:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  80243b:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  802442:	74 5b                	je     80249f <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  802444:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802447:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  80244e:	c1 e8 0c             	shr    $0xc,%eax
  802451:	89 c2                	mov    %eax,%edx
  802453:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802456:	01 d0                	add    %edx,%eax
  802458:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80245b:	75 42                	jne    80249f <free+0x197>
			usz[prv] += usz[cur];
  80245d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802460:	8b 14 85 60 51 88 00 	mov    0x885160(,%eax,4),%edx
  802467:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80246a:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  802471:	01 c2                	add    %eax,%edx
  802473:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802476:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
			usz[cur] = 0;
  80247d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802480:	c7 04 85 60 51 88 00 	movl   $0x0,0x885160(,%eax,4)
  802487:	00 00 00 00 
			uremgap(cur);
  80248b:	83 ec 0c             	sub    $0xc,%esp
  80248e:	ff 75 e0             	pushl  -0x20(%ebp)
  802491:	e8 89 fa ff ff       	call   801f1f <uremgap>
  802496:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  802499:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80249c:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  80249f:	83 ec 08             	sub    $0x8,%esp
  8024a2:	ff 75 e4             	pushl  -0x1c(%ebp)
  8024a5:	ff 75 ec             	pushl  -0x14(%ebp)
  8024a8:	e8 b8 07 00 00       	call   802c65 <sys_free_user_mem>
  8024ad:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  8024b0:	eb 5c                	jmp    80250e <free+0x206>
		uint32 tmp = ULastGap;
  8024b2:	a1 0c 50 80 00       	mov    0x80500c,%eax
  8024b7:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  8024ba:	83 ec 0c             	sub    $0xc,%esp
  8024bd:	ff 75 d4             	pushl  -0x2c(%ebp)
  8024c0:	e8 4a fa ff ff       	call   801f0f <ugetaddr>
  8024c5:	83 c4 10             	add    $0x10,%esp
  8024c8:	89 c2                	mov    %eax,%edx
  8024ca:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8024cd:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  8024d4:	01 c2                	add    %eax,%edx
  8024d6:	a1 4c 50 80 00       	mov    0x80504c,%eax
  8024db:	39 c2                	cmp    %eax,%edx
  8024dd:	75 40                	jne    80251f <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  8024df:	83 ec 0c             	sub    $0xc,%esp
  8024e2:	ff 75 d4             	pushl  -0x2c(%ebp)
  8024e5:	e8 25 fa ff ff       	call   801f0f <ugetaddr>
  8024ea:	83 c4 10             	add    $0x10,%esp
  8024ed:	a3 4c 50 80 00       	mov    %eax,0x80504c
		uremgap(tmp);
  8024f2:	83 ec 0c             	sub    $0xc,%esp
  8024f5:	ff 75 d4             	pushl  -0x2c(%ebp)
  8024f8:	e8 22 fa ff ff       	call   801f1f <uremgap>
  8024fd:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  802500:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802503:	c7 04 85 60 51 88 00 	movl   $0x0,0x885160(,%eax,4)
  80250a:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  80250e:	a1 0c 50 80 00       	mov    0x80500c,%eax
  802513:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  802518:	75 98                	jne    8024b2 <free+0x1aa>
  80251a:	eb 04                	jmp    802520 <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  80251c:	90                   	nop
  80251d:	eb 01                	jmp    802520 <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  80251f:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  802520:	c9                   	leave  
  802521:	c3                   	ret    

00802522 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  802522:	55                   	push   %ebp
  802523:	89 e5                	mov    %esp,%ebp
  802525:	83 ec 38             	sub    $0x38,%esp
  802528:	8b 45 10             	mov    0x10(%ebp),%eax
  80252b:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  80252e:	e8 7e f9 ff ff       	call   801eb1 <uheap_init>
	if (size == 0) return NULL ;
  802533:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802537:	75 0a                	jne    802543 <smalloc+0x21>
  802539:	b8 00 00 00 00       	mov    $0x0,%eax
  80253e:	e9 93 00 00 00       	jmp    8025d6 <smalloc+0xb4>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  802543:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  80254a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80254d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802550:	01 d0                	add    %edx,%eax
  802552:	48                   	dec    %eax
  802553:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802556:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802559:	ba 00 00 00 00       	mov    $0x0,%edx
  80255e:	f7 75 f4             	divl   -0xc(%ebp)
  802561:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802564:	29 d0                	sub    %edx,%eax
  802566:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  802569:	83 ec 0c             	sub    $0xc,%esp
  80256c:	ff 75 ec             	pushl  -0x14(%ebp)
  80256f:	e8 4a fb ff ff       	call   8020be <malloc>
  802574:	83 c4 10             	add    $0x10,%esp
  802577:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  80257a:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80257e:	75 07                	jne    802587 <smalloc+0x65>
  802580:	b8 00 00 00 00       	mov    $0x0,%eax
  802585:	eb 4f                	jmp    8025d6 <smalloc+0xb4>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  802587:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  80258b:	ff 75 e8             	pushl  -0x18(%ebp)
  80258e:	50                   	push   %eax
  80258f:	ff 75 0c             	pushl  0xc(%ebp)
  802592:	ff 75 08             	pushl  0x8(%ebp)
  802595:	e8 87 03 00 00       	call   802921 <sys_create_shared_object>
  80259a:	83 c4 10             	add    $0x10,%esp
  80259d:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret<=0){
  8025a0:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8025a4:	7f 15                	jg     8025bb <smalloc+0x99>
		free(va);
  8025a6:	83 ec 0c             	sub    $0xc,%esp
  8025a9:	ff 75 e8             	pushl  -0x18(%ebp)
  8025ac:	e8 57 fd ff ff       	call   802308 <free>
  8025b1:	83 c4 10             	add    $0x10,%esp
		return NULL;
  8025b4:	b8 00 00 00 00       	mov    $0x0,%eax
  8025b9:	eb 1b                	jmp    8025d6 <smalloc+0xb4>
	}
	Shared_ID[ugetindex(va)]=ret;
  8025bb:	83 ec 0c             	sub    $0xc,%esp
  8025be:	ff 75 e8             	pushl  -0x18(%ebp)
  8025c1:	e8 2a f9 ff ff       	call   801ef0 <ugetindex>
  8025c6:	83 c4 10             	add    $0x10,%esp
  8025c9:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8025cc:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
	return va;
  8025d3:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  8025d6:	c9                   	leave  
  8025d7:	c3                   	ret    

008025d8 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  8025d8:	55                   	push   %ebp
  8025d9:	89 e5                	mov    %esp,%ebp
  8025db:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8025de:	e8 ce f8 ff ff       	call   801eb1 <uheap_init>
	//==============================================================
	int size = 0;
  8025e3:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int id = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  8025ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8025ed:	83 ec 04             	sub    $0x4,%esp
  8025f0:	8d 55 e0             	lea    -0x20(%ebp),%edx
  8025f3:	52                   	push   %edx
  8025f4:	ff 75 0c             	pushl  0xc(%ebp)
  8025f7:	50                   	push   %eax
  8025f8:	e8 4e 03 00 00       	call   80294b <sys_get_share_info>
  8025fd:	83 c4 10             	add    $0x10,%esp
  802600:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(id<=0) return NULL;
  802603:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802607:	7f 0a                	jg     802613 <sget+0x3b>
  802609:	b8 00 00 00 00       	mov    $0x0,%eax
  80260e:	e9 91 00 00 00       	jmp    8026a4 <sget+0xcc>
	size = ROUNDUP(size, PAGE_SIZE);
  802613:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  80261a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80261d:	89 c2                	mov    %eax,%edx
  80261f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802622:	01 d0                	add    %edx,%eax
  802624:	48                   	dec    %eax
  802625:	89 45 ec             	mov    %eax,-0x14(%ebp)
  802628:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80262b:	ba 00 00 00 00       	mov    $0x0,%edx
  802630:	f7 75 f0             	divl   -0x10(%ebp)
  802633:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802636:	29 d0                	sub    %edx,%eax
  802638:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  80263b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80263e:	83 ec 0c             	sub    $0xc,%esp
  802641:	50                   	push   %eax
  802642:	e8 77 fa ff ff       	call   8020be <malloc>
  802647:	83 c4 10             	add    $0x10,%esp
  80264a:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  80264d:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802651:	75 07                	jne    80265a <sget+0x82>
  802653:	b8 00 00 00 00       	mov    $0x0,%eax
  802658:	eb 4a                	jmp    8026a4 <sget+0xcc>
	int ret = sys_get_shared_object(id, va);
  80265a:	83 ec 08             	sub    $0x8,%esp
  80265d:	ff 75 e8             	pushl  -0x18(%ebp)
  802660:	ff 75 f4             	pushl  -0xc(%ebp)
  802663:	e8 01 03 00 00       	call   802969 <sys_get_shared_object>
  802668:	83 c4 10             	add    $0x10,%esp
  80266b:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret){
  80266e:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802672:	74 15                	je     802689 <sget+0xb1>
		free(va);
  802674:	83 ec 0c             	sub    $0xc,%esp
  802677:	ff 75 e8             	pushl  -0x18(%ebp)
  80267a:	e8 89 fc ff ff       	call   802308 <free>
  80267f:	83 c4 10             	add    $0x10,%esp
		return NULL;
  802682:	b8 00 00 00 00       	mov    $0x0,%eax
  802687:	eb 1b                	jmp    8026a4 <sget+0xcc>
	}
	Shared_ID[ugetindex(va)]=id;
  802689:	83 ec 0c             	sub    $0xc,%esp
  80268c:	ff 75 e8             	pushl  -0x18(%ebp)
  80268f:	e8 5c f8 ff ff       	call   801ef0 <ugetindex>
  802694:	83 c4 10             	add    $0x10,%esp
  802697:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80269a:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
	return va;
  8026a1:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  8026a4:	c9                   	leave  
  8026a5:	c3                   	ret    

008026a6 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  8026a6:	55                   	push   %ebp
  8026a7:	89 e5                	mov    %esp,%ebp
  8026a9:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
  8026ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8026af:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  8026b2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8026b5:	85 c0                	test   %eax,%eax
  8026b7:	79 6b                	jns    802724 <sfree+0x7e>
  8026b9:	a1 4c 50 80 00       	mov    0x80504c,%eax
  8026be:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  8026c1:	73 61                	jae    802724 <sfree+0x7e>
  8026c3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8026c6:	25 ff 0f 00 00       	and    $0xfff,%eax
  8026cb:	85 c0                	test   %eax,%eax
  8026cd:	75 55                	jne    802724 <sfree+0x7e>
	uint32 i = ugetindex(virtual_address);
  8026cf:	ff 75 08             	pushl  0x8(%ebp)
  8026d2:	e8 19 f8 ff ff       	call   801ef0 <ugetindex>
  8026d7:	83 c4 04             	add    $0x4,%esp
  8026da:	89 45 f0             	mov    %eax,-0x10(%ebp)
	uint32 id = Shared_ID[i];
  8026dd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8026e0:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  8026e7:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  8026ea:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8026ee:	74 37                	je     802727 <sfree+0x81>
  8026f0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026f3:	83 ec 08             	sub    $0x8,%esp
  8026f6:	ff 75 08             	pushl  0x8(%ebp)
  8026f9:	50                   	push   %eax
  8026fa:	e8 87 02 00 00       	call   802986 <sys_delete_shared_object>
  8026ff:	83 c4 10             	add    $0x10,%esp
  802702:	85 c0                	test   %eax,%eax
  802704:	75 21                	jne    802727 <sfree+0x81>
	Shared_ID[i]=0;
  802706:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802709:	c7 04 85 40 51 80 00 	movl   $0x0,0x805140(,%eax,4)
  802710:	00 00 00 00 
	free(virtual_address);
  802714:	83 ec 0c             	sub    $0xc,%esp
  802717:	ff 75 08             	pushl  0x8(%ebp)
  80271a:	e8 e9 fb ff ff       	call   802308 <free>
  80271f:	83 c4 10             	add    $0x10,%esp
  802722:	eb 04                	jmp    802728 <sfree+0x82>
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  802724:	90                   	nop
  802725:	eb 01                	jmp    802728 <sfree+0x82>
	uint32 i = ugetindex(virtual_address);
	uint32 id = Shared_ID[i];
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  802727:	90                   	nop
	Shared_ID[i]=0;
	free(virtual_address);
}
  802728:	c9                   	leave  
  802729:	c3                   	ret    

0080272a <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  80272a:	55                   	push   %ebp
  80272b:	89 e5                	mov    %esp,%ebp
  80272d:	57                   	push   %edi
  80272e:	56                   	push   %esi
  80272f:	53                   	push   %ebx
  802730:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  802733:	8b 45 08             	mov    0x8(%ebp),%eax
  802736:	8b 55 0c             	mov    0xc(%ebp),%edx
  802739:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80273c:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80273f:	8b 7d 18             	mov    0x18(%ebp),%edi
  802742:	8b 75 1c             	mov    0x1c(%ebp),%esi
  802745:	cd 30                	int    $0x30
  802747:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  80274a:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80274d:	83 c4 10             	add    $0x10,%esp
  802750:	5b                   	pop    %ebx
  802751:	5e                   	pop    %esi
  802752:	5f                   	pop    %edi
  802753:	5d                   	pop    %ebp
  802754:	c3                   	ret    

00802755 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  802755:	55                   	push   %ebp
  802756:	89 e5                	mov    %esp,%ebp
  802758:	83 ec 04             	sub    $0x4,%esp
  80275b:	8b 45 10             	mov    0x10(%ebp),%eax
  80275e:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  802761:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802764:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802768:	8b 45 08             	mov    0x8(%ebp),%eax
  80276b:	6a 00                	push   $0x0
  80276d:	51                   	push   %ecx
  80276e:	52                   	push   %edx
  80276f:	ff 75 0c             	pushl  0xc(%ebp)
  802772:	50                   	push   %eax
  802773:	6a 00                	push   $0x0
  802775:	e8 b0 ff ff ff       	call   80272a <syscall>
  80277a:	83 c4 18             	add    $0x18,%esp
}
  80277d:	90                   	nop
  80277e:	c9                   	leave  
  80277f:	c3                   	ret    

00802780 <sys_cgetc>:

int
sys_cgetc(void)
{
  802780:	55                   	push   %ebp
  802781:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  802783:	6a 00                	push   $0x0
  802785:	6a 00                	push   $0x0
  802787:	6a 00                	push   $0x0
  802789:	6a 00                	push   $0x0
  80278b:	6a 00                	push   $0x0
  80278d:	6a 02                	push   $0x2
  80278f:	e8 96 ff ff ff       	call   80272a <syscall>
  802794:	83 c4 18             	add    $0x18,%esp
}
  802797:	c9                   	leave  
  802798:	c3                   	ret    

00802799 <sys_lock_cons>:

void sys_lock_cons(void)
{
  802799:	55                   	push   %ebp
  80279a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  80279c:	6a 00                	push   $0x0
  80279e:	6a 00                	push   $0x0
  8027a0:	6a 00                	push   $0x0
  8027a2:	6a 00                	push   $0x0
  8027a4:	6a 00                	push   $0x0
  8027a6:	6a 03                	push   $0x3
  8027a8:	e8 7d ff ff ff       	call   80272a <syscall>
  8027ad:	83 c4 18             	add    $0x18,%esp
}
  8027b0:	90                   	nop
  8027b1:	c9                   	leave  
  8027b2:	c3                   	ret    

008027b3 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8027b3:	55                   	push   %ebp
  8027b4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8027b6:	6a 00                	push   $0x0
  8027b8:	6a 00                	push   $0x0
  8027ba:	6a 00                	push   $0x0
  8027bc:	6a 00                	push   $0x0
  8027be:	6a 00                	push   $0x0
  8027c0:	6a 04                	push   $0x4
  8027c2:	e8 63 ff ff ff       	call   80272a <syscall>
  8027c7:	83 c4 18             	add    $0x18,%esp
}
  8027ca:	90                   	nop
  8027cb:	c9                   	leave  
  8027cc:	c3                   	ret    

008027cd <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8027cd:	55                   	push   %ebp
  8027ce:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8027d0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8027d3:	8b 45 08             	mov    0x8(%ebp),%eax
  8027d6:	6a 00                	push   $0x0
  8027d8:	6a 00                	push   $0x0
  8027da:	6a 00                	push   $0x0
  8027dc:	52                   	push   %edx
  8027dd:	50                   	push   %eax
  8027de:	6a 08                	push   $0x8
  8027e0:	e8 45 ff ff ff       	call   80272a <syscall>
  8027e5:	83 c4 18             	add    $0x18,%esp
}
  8027e8:	c9                   	leave  
  8027e9:	c3                   	ret    

008027ea <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8027ea:	55                   	push   %ebp
  8027eb:	89 e5                	mov    %esp,%ebp
  8027ed:	56                   	push   %esi
  8027ee:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8027ef:	8b 75 18             	mov    0x18(%ebp),%esi
  8027f2:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8027f5:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8027f8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8027fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8027fe:	56                   	push   %esi
  8027ff:	53                   	push   %ebx
  802800:	51                   	push   %ecx
  802801:	52                   	push   %edx
  802802:	50                   	push   %eax
  802803:	6a 09                	push   $0x9
  802805:	e8 20 ff ff ff       	call   80272a <syscall>
  80280a:	83 c4 18             	add    $0x18,%esp
}
  80280d:	8d 65 f8             	lea    -0x8(%ebp),%esp
  802810:	5b                   	pop    %ebx
  802811:	5e                   	pop    %esi
  802812:	5d                   	pop    %ebp
  802813:	c3                   	ret    

00802814 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  802814:	55                   	push   %ebp
  802815:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  802817:	6a 00                	push   $0x0
  802819:	6a 00                	push   $0x0
  80281b:	6a 00                	push   $0x0
  80281d:	6a 00                	push   $0x0
  80281f:	ff 75 08             	pushl  0x8(%ebp)
  802822:	6a 0a                	push   $0xa
  802824:	e8 01 ff ff ff       	call   80272a <syscall>
  802829:	83 c4 18             	add    $0x18,%esp
}
  80282c:	c9                   	leave  
  80282d:	c3                   	ret    

0080282e <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  80282e:	55                   	push   %ebp
  80282f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  802831:	6a 00                	push   $0x0
  802833:	6a 00                	push   $0x0
  802835:	6a 00                	push   $0x0
  802837:	ff 75 0c             	pushl  0xc(%ebp)
  80283a:	ff 75 08             	pushl  0x8(%ebp)
  80283d:	6a 0b                	push   $0xb
  80283f:	e8 e6 fe ff ff       	call   80272a <syscall>
  802844:	83 c4 18             	add    $0x18,%esp
}
  802847:	c9                   	leave  
  802848:	c3                   	ret    

00802849 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  802849:	55                   	push   %ebp
  80284a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  80284c:	6a 00                	push   $0x0
  80284e:	6a 00                	push   $0x0
  802850:	6a 00                	push   $0x0
  802852:	6a 00                	push   $0x0
  802854:	6a 00                	push   $0x0
  802856:	6a 0c                	push   $0xc
  802858:	e8 cd fe ff ff       	call   80272a <syscall>
  80285d:	83 c4 18             	add    $0x18,%esp
}
  802860:	c9                   	leave  
  802861:	c3                   	ret    

00802862 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  802862:	55                   	push   %ebp
  802863:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  802865:	6a 00                	push   $0x0
  802867:	6a 00                	push   $0x0
  802869:	6a 00                	push   $0x0
  80286b:	6a 00                	push   $0x0
  80286d:	6a 00                	push   $0x0
  80286f:	6a 0d                	push   $0xd
  802871:	e8 b4 fe ff ff       	call   80272a <syscall>
  802876:	83 c4 18             	add    $0x18,%esp
}
  802879:	c9                   	leave  
  80287a:	c3                   	ret    

0080287b <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  80287b:	55                   	push   %ebp
  80287c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  80287e:	6a 00                	push   $0x0
  802880:	6a 00                	push   $0x0
  802882:	6a 00                	push   $0x0
  802884:	6a 00                	push   $0x0
  802886:	6a 00                	push   $0x0
  802888:	6a 0e                	push   $0xe
  80288a:	e8 9b fe ff ff       	call   80272a <syscall>
  80288f:	83 c4 18             	add    $0x18,%esp
}
  802892:	c9                   	leave  
  802893:	c3                   	ret    

00802894 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  802894:	55                   	push   %ebp
  802895:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  802897:	6a 00                	push   $0x0
  802899:	6a 00                	push   $0x0
  80289b:	6a 00                	push   $0x0
  80289d:	6a 00                	push   $0x0
  80289f:	6a 00                	push   $0x0
  8028a1:	6a 0f                	push   $0xf
  8028a3:	e8 82 fe ff ff       	call   80272a <syscall>
  8028a8:	83 c4 18             	add    $0x18,%esp
}
  8028ab:	c9                   	leave  
  8028ac:	c3                   	ret    

008028ad <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8028ad:	55                   	push   %ebp
  8028ae:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8028b0:	6a 00                	push   $0x0
  8028b2:	6a 00                	push   $0x0
  8028b4:	6a 00                	push   $0x0
  8028b6:	6a 00                	push   $0x0
  8028b8:	ff 75 08             	pushl  0x8(%ebp)
  8028bb:	6a 10                	push   $0x10
  8028bd:	e8 68 fe ff ff       	call   80272a <syscall>
  8028c2:	83 c4 18             	add    $0x18,%esp
}
  8028c5:	c9                   	leave  
  8028c6:	c3                   	ret    

008028c7 <sys_scarce_memory>:

void sys_scarce_memory()
{
  8028c7:	55                   	push   %ebp
  8028c8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8028ca:	6a 00                	push   $0x0
  8028cc:	6a 00                	push   $0x0
  8028ce:	6a 00                	push   $0x0
  8028d0:	6a 00                	push   $0x0
  8028d2:	6a 00                	push   $0x0
  8028d4:	6a 11                	push   $0x11
  8028d6:	e8 4f fe ff ff       	call   80272a <syscall>
  8028db:	83 c4 18             	add    $0x18,%esp
}
  8028de:	90                   	nop
  8028df:	c9                   	leave  
  8028e0:	c3                   	ret    

008028e1 <sys_cputc>:

void
sys_cputc(const char c)
{
  8028e1:	55                   	push   %ebp
  8028e2:	89 e5                	mov    %esp,%ebp
  8028e4:	83 ec 04             	sub    $0x4,%esp
  8028e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8028ea:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8028ed:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8028f1:	6a 00                	push   $0x0
  8028f3:	6a 00                	push   $0x0
  8028f5:	6a 00                	push   $0x0
  8028f7:	6a 00                	push   $0x0
  8028f9:	50                   	push   %eax
  8028fa:	6a 01                	push   $0x1
  8028fc:	e8 29 fe ff ff       	call   80272a <syscall>
  802901:	83 c4 18             	add    $0x18,%esp
}
  802904:	90                   	nop
  802905:	c9                   	leave  
  802906:	c3                   	ret    

00802907 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  802907:	55                   	push   %ebp
  802908:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  80290a:	6a 00                	push   $0x0
  80290c:	6a 00                	push   $0x0
  80290e:	6a 00                	push   $0x0
  802910:	6a 00                	push   $0x0
  802912:	6a 00                	push   $0x0
  802914:	6a 14                	push   $0x14
  802916:	e8 0f fe ff ff       	call   80272a <syscall>
  80291b:	83 c4 18             	add    $0x18,%esp
}
  80291e:	90                   	nop
  80291f:	c9                   	leave  
  802920:	c3                   	ret    

00802921 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  802921:	55                   	push   %ebp
  802922:	89 e5                	mov    %esp,%ebp
  802924:	83 ec 04             	sub    $0x4,%esp
  802927:	8b 45 10             	mov    0x10(%ebp),%eax
  80292a:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  80292d:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802930:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802934:	8b 45 08             	mov    0x8(%ebp),%eax
  802937:	6a 00                	push   $0x0
  802939:	51                   	push   %ecx
  80293a:	52                   	push   %edx
  80293b:	ff 75 0c             	pushl  0xc(%ebp)
  80293e:	50                   	push   %eax
  80293f:	6a 15                	push   $0x15
  802941:	e8 e4 fd ff ff       	call   80272a <syscall>
  802946:	83 c4 18             	add    $0x18,%esp
}
  802949:	c9                   	leave  
  80294a:	c3                   	ret    

0080294b <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  80294b:	55                   	push   %ebp
  80294c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  80294e:	8b 55 10             	mov    0x10(%ebp),%edx
  802951:	8b 45 0c             	mov    0xc(%ebp),%eax
  802954:	6a 00                	push   $0x0
  802956:	6a 00                	push   $0x0
  802958:	52                   	push   %edx
  802959:	50                   	push   %eax
  80295a:	ff 75 08             	pushl  0x8(%ebp)
  80295d:	6a 16                	push   $0x16
  80295f:	e8 c6 fd ff ff       	call   80272a <syscall>
  802964:	83 c4 18             	add    $0x18,%esp
}
  802967:	c9                   	leave  
  802968:	c3                   	ret    

00802969 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  802969:	55                   	push   %ebp
  80296a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80296c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80296f:	8b 45 08             	mov    0x8(%ebp),%eax
  802972:	6a 00                	push   $0x0
  802974:	6a 00                	push   $0x0
  802976:	6a 00                	push   $0x0
  802978:	52                   	push   %edx
  802979:	50                   	push   %eax
  80297a:	6a 17                	push   $0x17
  80297c:	e8 a9 fd ff ff       	call   80272a <syscall>
  802981:	83 c4 18             	add    $0x18,%esp
}
  802984:	c9                   	leave  
  802985:	c3                   	ret    

00802986 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  802986:	55                   	push   %ebp
  802987:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802989:	8b 55 0c             	mov    0xc(%ebp),%edx
  80298c:	8b 45 08             	mov    0x8(%ebp),%eax
  80298f:	6a 00                	push   $0x0
  802991:	6a 00                	push   $0x0
  802993:	6a 00                	push   $0x0
  802995:	52                   	push   %edx
  802996:	50                   	push   %eax
  802997:	6a 18                	push   $0x18
  802999:	e8 8c fd ff ff       	call   80272a <syscall>
  80299e:	83 c4 18             	add    $0x18,%esp
}
  8029a1:	c9                   	leave  
  8029a2:	c3                   	ret    

008029a3 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8029a3:	55                   	push   %ebp
  8029a4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8029a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8029a9:	6a 00                	push   $0x0
  8029ab:	ff 75 14             	pushl  0x14(%ebp)
  8029ae:	ff 75 10             	pushl  0x10(%ebp)
  8029b1:	ff 75 0c             	pushl  0xc(%ebp)
  8029b4:	50                   	push   %eax
  8029b5:	6a 19                	push   $0x19
  8029b7:	e8 6e fd ff ff       	call   80272a <syscall>
  8029bc:	83 c4 18             	add    $0x18,%esp
}
  8029bf:	c9                   	leave  
  8029c0:	c3                   	ret    

008029c1 <sys_run_env>:

void sys_run_env(int32 envId)
{
  8029c1:	55                   	push   %ebp
  8029c2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8029c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8029c7:	6a 00                	push   $0x0
  8029c9:	6a 00                	push   $0x0
  8029cb:	6a 00                	push   $0x0
  8029cd:	6a 00                	push   $0x0
  8029cf:	50                   	push   %eax
  8029d0:	6a 1a                	push   $0x1a
  8029d2:	e8 53 fd ff ff       	call   80272a <syscall>
  8029d7:	83 c4 18             	add    $0x18,%esp
}
  8029da:	90                   	nop
  8029db:	c9                   	leave  
  8029dc:	c3                   	ret    

008029dd <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8029dd:	55                   	push   %ebp
  8029de:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8029e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8029e3:	6a 00                	push   $0x0
  8029e5:	6a 00                	push   $0x0
  8029e7:	6a 00                	push   $0x0
  8029e9:	6a 00                	push   $0x0
  8029eb:	50                   	push   %eax
  8029ec:	6a 1b                	push   $0x1b
  8029ee:	e8 37 fd ff ff       	call   80272a <syscall>
  8029f3:	83 c4 18             	add    $0x18,%esp
}
  8029f6:	c9                   	leave  
  8029f7:	c3                   	ret    

008029f8 <sys_getenvid>:

int32 sys_getenvid(void)
{
  8029f8:	55                   	push   %ebp
  8029f9:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8029fb:	6a 00                	push   $0x0
  8029fd:	6a 00                	push   $0x0
  8029ff:	6a 00                	push   $0x0
  802a01:	6a 00                	push   $0x0
  802a03:	6a 00                	push   $0x0
  802a05:	6a 05                	push   $0x5
  802a07:	e8 1e fd ff ff       	call   80272a <syscall>
  802a0c:	83 c4 18             	add    $0x18,%esp
}
  802a0f:	c9                   	leave  
  802a10:	c3                   	ret    

00802a11 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  802a11:	55                   	push   %ebp
  802a12:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  802a14:	6a 00                	push   $0x0
  802a16:	6a 00                	push   $0x0
  802a18:	6a 00                	push   $0x0
  802a1a:	6a 00                	push   $0x0
  802a1c:	6a 00                	push   $0x0
  802a1e:	6a 06                	push   $0x6
  802a20:	e8 05 fd ff ff       	call   80272a <syscall>
  802a25:	83 c4 18             	add    $0x18,%esp
}
  802a28:	c9                   	leave  
  802a29:	c3                   	ret    

00802a2a <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  802a2a:	55                   	push   %ebp
  802a2b:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  802a2d:	6a 00                	push   $0x0
  802a2f:	6a 00                	push   $0x0
  802a31:	6a 00                	push   $0x0
  802a33:	6a 00                	push   $0x0
  802a35:	6a 00                	push   $0x0
  802a37:	6a 07                	push   $0x7
  802a39:	e8 ec fc ff ff       	call   80272a <syscall>
  802a3e:	83 c4 18             	add    $0x18,%esp
}
  802a41:	c9                   	leave  
  802a42:	c3                   	ret    

00802a43 <sys_exit_env>:


void sys_exit_env(void)
{
  802a43:	55                   	push   %ebp
  802a44:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  802a46:	6a 00                	push   $0x0
  802a48:	6a 00                	push   $0x0
  802a4a:	6a 00                	push   $0x0
  802a4c:	6a 00                	push   $0x0
  802a4e:	6a 00                	push   $0x0
  802a50:	6a 1c                	push   $0x1c
  802a52:	e8 d3 fc ff ff       	call   80272a <syscall>
  802a57:	83 c4 18             	add    $0x18,%esp
}
  802a5a:	90                   	nop
  802a5b:	c9                   	leave  
  802a5c:	c3                   	ret    

00802a5d <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  802a5d:	55                   	push   %ebp
  802a5e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  802a60:	6a 00                	push   $0x0
  802a62:	6a 00                	push   $0x0
  802a64:	ff 75 10             	pushl  0x10(%ebp)
  802a67:	ff 75 0c             	pushl  0xc(%ebp)
  802a6a:	ff 75 08             	pushl  0x8(%ebp)
  802a6d:	6a 13                	push   $0x13
  802a6f:	e8 b6 fc ff ff       	call   80272a <syscall>
  802a74:	83 c4 18             	add    $0x18,%esp
	return ;
  802a77:	90                   	nop
}
  802a78:	c9                   	leave  
  802a79:	c3                   	ret    

00802a7a <sys_rcr2>:
uint32 sys_rcr2()
{
  802a7a:	55                   	push   %ebp
  802a7b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  802a7d:	6a 00                	push   $0x0
  802a7f:	6a 00                	push   $0x0
  802a81:	6a 00                	push   $0x0
  802a83:	6a 00                	push   $0x0
  802a85:	6a 00                	push   $0x0
  802a87:	6a 1e                	push   $0x1e
  802a89:	e8 9c fc ff ff       	call   80272a <syscall>
  802a8e:	83 c4 18             	add    $0x18,%esp
}
  802a91:	c9                   	leave  
  802a92:	c3                   	ret    

00802a93 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  802a93:	55                   	push   %ebp
  802a94:	89 e5                	mov    %esp,%ebp
  802a96:	83 ec 04             	sub    $0x4,%esp
  802a99:	8b 45 08             	mov    0x8(%ebp),%eax
  802a9c:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  802a9f:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  802aa3:	6a 00                	push   $0x0
  802aa5:	6a 00                	push   $0x0
  802aa7:	6a 00                	push   $0x0
  802aa9:	6a 00                	push   $0x0
  802aab:	50                   	push   %eax
  802aac:	6a 1f                	push   $0x1f
  802aae:	e8 77 fc ff ff       	call   80272a <syscall>
  802ab3:	83 c4 18             	add    $0x18,%esp
	return ;
  802ab6:	90                   	nop
}
  802ab7:	c9                   	leave  
  802ab8:	c3                   	ret    

00802ab9 <rsttst>:
void rsttst()
{
  802ab9:	55                   	push   %ebp
  802aba:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  802abc:	6a 00                	push   $0x0
  802abe:	6a 00                	push   $0x0
  802ac0:	6a 00                	push   $0x0
  802ac2:	6a 00                	push   $0x0
  802ac4:	6a 00                	push   $0x0
  802ac6:	6a 21                	push   $0x21
  802ac8:	e8 5d fc ff ff       	call   80272a <syscall>
  802acd:	83 c4 18             	add    $0x18,%esp
	return ;
  802ad0:	90                   	nop
}
  802ad1:	c9                   	leave  
  802ad2:	c3                   	ret    

00802ad3 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  802ad3:	55                   	push   %ebp
  802ad4:	89 e5                	mov    %esp,%ebp
  802ad6:	83 ec 04             	sub    $0x4,%esp
  802ad9:	8b 45 14             	mov    0x14(%ebp),%eax
  802adc:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  802adf:	8b 55 18             	mov    0x18(%ebp),%edx
  802ae2:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802ae6:	52                   	push   %edx
  802ae7:	50                   	push   %eax
  802ae8:	ff 75 10             	pushl  0x10(%ebp)
  802aeb:	ff 75 0c             	pushl  0xc(%ebp)
  802aee:	ff 75 08             	pushl  0x8(%ebp)
  802af1:	6a 20                	push   $0x20
  802af3:	e8 32 fc ff ff       	call   80272a <syscall>
  802af8:	83 c4 18             	add    $0x18,%esp
	return ;
  802afb:	90                   	nop
}
  802afc:	c9                   	leave  
  802afd:	c3                   	ret    

00802afe <chktst>:
void chktst(uint32 n)
{
  802afe:	55                   	push   %ebp
  802aff:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  802b01:	6a 00                	push   $0x0
  802b03:	6a 00                	push   $0x0
  802b05:	6a 00                	push   $0x0
  802b07:	6a 00                	push   $0x0
  802b09:	ff 75 08             	pushl  0x8(%ebp)
  802b0c:	6a 22                	push   $0x22
  802b0e:	e8 17 fc ff ff       	call   80272a <syscall>
  802b13:	83 c4 18             	add    $0x18,%esp
	return ;
  802b16:	90                   	nop
}
  802b17:	c9                   	leave  
  802b18:	c3                   	ret    

00802b19 <inctst>:

void inctst()
{
  802b19:	55                   	push   %ebp
  802b1a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  802b1c:	6a 00                	push   $0x0
  802b1e:	6a 00                	push   $0x0
  802b20:	6a 00                	push   $0x0
  802b22:	6a 00                	push   $0x0
  802b24:	6a 00                	push   $0x0
  802b26:	6a 23                	push   $0x23
  802b28:	e8 fd fb ff ff       	call   80272a <syscall>
  802b2d:	83 c4 18             	add    $0x18,%esp
	return ;
  802b30:	90                   	nop
}
  802b31:	c9                   	leave  
  802b32:	c3                   	ret    

00802b33 <gettst>:
uint32 gettst()
{
  802b33:	55                   	push   %ebp
  802b34:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  802b36:	6a 00                	push   $0x0
  802b38:	6a 00                	push   $0x0
  802b3a:	6a 00                	push   $0x0
  802b3c:	6a 00                	push   $0x0
  802b3e:	6a 00                	push   $0x0
  802b40:	6a 24                	push   $0x24
  802b42:	e8 e3 fb ff ff       	call   80272a <syscall>
  802b47:	83 c4 18             	add    $0x18,%esp
}
  802b4a:	c9                   	leave  
  802b4b:	c3                   	ret    

00802b4c <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  802b4c:	55                   	push   %ebp
  802b4d:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  802b4f:	6a 00                	push   $0x0
  802b51:	6a 00                	push   $0x0
  802b53:	6a 00                	push   $0x0
  802b55:	6a 00                	push   $0x0
  802b57:	6a 00                	push   $0x0
  802b59:	6a 25                	push   $0x25
  802b5b:	e8 ca fb ff ff       	call   80272a <syscall>
  802b60:	83 c4 18             	add    $0x18,%esp
  802b63:	a3 48 50 80 00       	mov    %eax,0x805048
	return uheapPlaceStrategy ;
  802b68:	a1 48 50 80 00       	mov    0x805048,%eax
}
  802b6d:	c9                   	leave  
  802b6e:	c3                   	ret    

00802b6f <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  802b6f:	55                   	push   %ebp
  802b70:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  802b72:	8b 45 08             	mov    0x8(%ebp),%eax
  802b75:	a3 48 50 80 00       	mov    %eax,0x805048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  802b7a:	6a 00                	push   $0x0
  802b7c:	6a 00                	push   $0x0
  802b7e:	6a 00                	push   $0x0
  802b80:	6a 00                	push   $0x0
  802b82:	ff 75 08             	pushl  0x8(%ebp)
  802b85:	6a 26                	push   $0x26
  802b87:	e8 9e fb ff ff       	call   80272a <syscall>
  802b8c:	83 c4 18             	add    $0x18,%esp
	return ;
  802b8f:	90                   	nop
}
  802b90:	c9                   	leave  
  802b91:	c3                   	ret    

00802b92 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  802b92:	55                   	push   %ebp
  802b93:	89 e5                	mov    %esp,%ebp
  802b95:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  802b96:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802b99:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802b9c:	8b 55 0c             	mov    0xc(%ebp),%edx
  802b9f:	8b 45 08             	mov    0x8(%ebp),%eax
  802ba2:	6a 00                	push   $0x0
  802ba4:	53                   	push   %ebx
  802ba5:	51                   	push   %ecx
  802ba6:	52                   	push   %edx
  802ba7:	50                   	push   %eax
  802ba8:	6a 27                	push   $0x27
  802baa:	e8 7b fb ff ff       	call   80272a <syscall>
  802baf:	83 c4 18             	add    $0x18,%esp
}
  802bb2:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802bb5:	c9                   	leave  
  802bb6:	c3                   	ret    

00802bb7 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  802bb7:	55                   	push   %ebp
  802bb8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  802bba:	8b 55 0c             	mov    0xc(%ebp),%edx
  802bbd:	8b 45 08             	mov    0x8(%ebp),%eax
  802bc0:	6a 00                	push   $0x0
  802bc2:	6a 00                	push   $0x0
  802bc4:	6a 00                	push   $0x0
  802bc6:	52                   	push   %edx
  802bc7:	50                   	push   %eax
  802bc8:	6a 28                	push   $0x28
  802bca:	e8 5b fb ff ff       	call   80272a <syscall>
  802bcf:	83 c4 18             	add    $0x18,%esp
}
  802bd2:	c9                   	leave  
  802bd3:	c3                   	ret    

00802bd4 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  802bd4:	55                   	push   %ebp
  802bd5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  802bd7:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802bda:	8b 55 0c             	mov    0xc(%ebp),%edx
  802bdd:	8b 45 08             	mov    0x8(%ebp),%eax
  802be0:	6a 00                	push   $0x0
  802be2:	51                   	push   %ecx
  802be3:	ff 75 10             	pushl  0x10(%ebp)
  802be6:	52                   	push   %edx
  802be7:	50                   	push   %eax
  802be8:	6a 29                	push   $0x29
  802bea:	e8 3b fb ff ff       	call   80272a <syscall>
  802bef:	83 c4 18             	add    $0x18,%esp
}
  802bf2:	c9                   	leave  
  802bf3:	c3                   	ret    

00802bf4 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  802bf4:	55                   	push   %ebp
  802bf5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  802bf7:	6a 00                	push   $0x0
  802bf9:	6a 00                	push   $0x0
  802bfb:	ff 75 10             	pushl  0x10(%ebp)
  802bfe:	ff 75 0c             	pushl  0xc(%ebp)
  802c01:	ff 75 08             	pushl  0x8(%ebp)
  802c04:	6a 12                	push   $0x12
  802c06:	e8 1f fb ff ff       	call   80272a <syscall>
  802c0b:	83 c4 18             	add    $0x18,%esp
	return ;
  802c0e:	90                   	nop
}
  802c0f:	c9                   	leave  
  802c10:	c3                   	ret    

00802c11 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  802c11:	55                   	push   %ebp
  802c12:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  802c14:	8b 55 0c             	mov    0xc(%ebp),%edx
  802c17:	8b 45 08             	mov    0x8(%ebp),%eax
  802c1a:	6a 00                	push   $0x0
  802c1c:	6a 00                	push   $0x0
  802c1e:	6a 00                	push   $0x0
  802c20:	52                   	push   %edx
  802c21:	50                   	push   %eax
  802c22:	6a 2a                	push   $0x2a
  802c24:	e8 01 fb ff ff       	call   80272a <syscall>
  802c29:	83 c4 18             	add    $0x18,%esp
	return;
  802c2c:	90                   	nop
}
  802c2d:	c9                   	leave  
  802c2e:	c3                   	ret    

00802c2f <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802c2f:	55                   	push   %ebp
  802c30:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  802c32:	6a 00                	push   $0x0
  802c34:	6a 00                	push   $0x0
  802c36:	6a 00                	push   $0x0
  802c38:	6a 00                	push   $0x0
  802c3a:	6a 00                	push   $0x0
  802c3c:	6a 2b                	push   $0x2b
  802c3e:	e8 e7 fa ff ff       	call   80272a <syscall>
  802c43:	83 c4 18             	add    $0x18,%esp
}
  802c46:	c9                   	leave  
  802c47:	c3                   	ret    

00802c48 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802c48:	55                   	push   %ebp
  802c49:	89 e5                	mov    %esp,%ebp
  802c4b:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802c4e:	83 ec 04             	sub    $0x4,%esp
  802c51:	68 68 48 80 00       	push   $0x804868
  802c56:	68 0a 01 00 00       	push   $0x10a
  802c5b:	68 78 48 80 00       	push   $0x804878
  802c60:	e8 99 e0 ff ff       	call   800cfe <_panic>

00802c65 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802c65:	55                   	push   %ebp
  802c66:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802c68:	6a 00                	push   $0x0
  802c6a:	6a 00                	push   $0x0
  802c6c:	6a 00                	push   $0x0
  802c6e:	ff 75 0c             	pushl  0xc(%ebp)
  802c71:	ff 75 08             	pushl  0x8(%ebp)
  802c74:	6a 33                	push   $0x33
  802c76:	e8 af fa ff ff       	call   80272a <syscall>
  802c7b:	83 c4 18             	add    $0x18,%esp
	return;
  802c7e:	90                   	nop
}
  802c7f:	c9                   	leave  
  802c80:	c3                   	ret    

00802c81 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  802c81:	55                   	push   %ebp
  802c82:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  802c84:	6a 00                	push   $0x0
  802c86:	6a 00                	push   $0x0
  802c88:	6a 00                	push   $0x0
  802c8a:	ff 75 0c             	pushl  0xc(%ebp)
  802c8d:	ff 75 08             	pushl  0x8(%ebp)
  802c90:	6a 34                	push   $0x34
  802c92:	e8 93 fa ff ff       	call   80272a <syscall>
  802c97:	83 c4 18             	add    $0x18,%esp
	return ;
  802c9a:	90                   	nop
}
  802c9b:	c9                   	leave  
  802c9c:	c3                   	ret    

00802c9d <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802c9d:	55                   	push   %ebp
  802c9e:	89 e5                	mov    %esp,%ebp
  802ca0:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802ca3:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  802caa:	eb 36                	jmp    802ce2 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  802cac:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802caf:	c1 e0 04             	shl    $0x4,%eax
  802cb2:	05 60 50 80 00       	add    $0x805060,%eax
  802cb7:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802cbd:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802cc0:	c1 e0 04             	shl    $0x4,%eax
  802cc3:	05 64 50 80 00       	add    $0x805064,%eax
  802cc8:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802cce:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802cd1:	c1 e0 04             	shl    $0x4,%eax
  802cd4:	05 6c 50 80 00       	add    $0x80506c,%eax
  802cd9:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802cdf:	ff 45 fc             	incl   -0x4(%ebp)
  802ce2:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  802ce6:	7e c4                	jle    802cac <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802ce8:	90                   	nop
  802ce9:	c9                   	leave  
  802cea:	c3                   	ret    

00802ceb <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  802ceb:	55                   	push   %ebp
  802cec:	89 e5                	mov    %esp,%ebp
  802cee:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802cf1:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802cf8:	eb 24                	jmp    802d1e <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802cfa:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802cfd:	c1 e0 04             	shl    $0x4,%eax
  802d00:	05 6c 50 80 00       	add    $0x80506c,%eax
  802d05:	8b 00                	mov    (%eax),%eax
  802d07:	83 ec 04             	sub    $0x4,%esp
  802d0a:	50                   	push   %eax
  802d0b:	ff 75 f4             	pushl  -0xc(%ebp)
  802d0e:	68 88 48 80 00       	push   $0x804888
  802d13:	e8 b4 e2 ff ff       	call   800fcc <cprintf>
  802d18:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802d1b:	ff 45 f4             	incl   -0xc(%ebp)
  802d1e:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802d22:	7e d6                	jle    802cfa <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802d24:	90                   	nop
  802d25:	c9                   	leave  
  802d26:	c3                   	ret    

00802d27 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  802d27:	55                   	push   %ebp
  802d28:	89 e5                	mov    %esp,%ebp
  802d2a:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  802d2d:	8b 45 08             	mov    0x8(%ebp),%eax
  802d30:	83 e8 0a             	sub    $0xa,%eax
  802d33:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  802d36:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802d39:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  802d3c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802d3f:	8a 00                	mov    (%eax),%al
  802d41:	0f b6 c0             	movzbl %al,%eax
  802d44:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  802d47:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d4a:	ba 01 00 00 00       	mov    $0x1,%edx
  802d4f:	88 c1                	mov    %al,%cl
  802d51:	d3 e2                	shl    %cl,%edx
  802d53:	89 d0                	mov    %edx,%eax

}
  802d55:	c9                   	leave  
  802d56:	c3                   	ret    

00802d57 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  802d57:	55                   	push   %ebp
  802d58:	89 e5                	mov    %esp,%ebp
  802d5a:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  802d5d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802d61:	75 0a                	jne    802d6d <alloc_block+0x16>
  802d63:	b8 00 00 00 00       	mov    $0x0,%eax
  802d68:	e9 9e 04 00 00       	jmp    80320b <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  802d6d:	8b 45 08             	mov    0x8(%ebp),%eax
  802d70:	83 c0 0a             	add    $0xa,%eax
  802d73:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802d76:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802d7d:	eb 1e                	jmp    802d9d <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  802d7f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802d82:	ba 01 00 00 00       	mov    $0x1,%edx
  802d87:	88 c1                	mov    %al,%cl
  802d89:	d3 e2                	shl    %cl,%edx
  802d8b:	89 d0                	mov    %edx,%eax
  802d8d:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802d90:	72 08                	jb     802d9a <alloc_block+0x43>
			level=i;
  802d92:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802d95:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802d98:	eb 09                	jmp    802da3 <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802d9a:	ff 45 f0             	incl   -0x10(%ebp)
  802d9d:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802da1:	7e dc                	jle    802d7f <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  802da3:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802daa:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802dad:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  802db0:	eb 23                	jmp    802dd5 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  802db2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802db5:	c1 e0 04             	shl    $0x4,%eax
  802db8:	05 6c 50 80 00       	add    $0x80506c,%eax
  802dbd:	8b 00                	mov    (%eax),%eax
  802dbf:	85 c0                	test   %eax,%eax
  802dc1:	74 0f                	je     802dd2 <alloc_block+0x7b>
			found = 1;
  802dc3:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  802dca:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802dcd:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  802dd0:	eb 09                	jmp    802ddb <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802dd2:	ff 45 e4             	incl   -0x1c(%ebp)
  802dd5:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  802dd9:	7e d7                	jle    802db2 <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  802ddb:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802ddf:	0f 85 4e 03 00 00    	jne    803133 <alloc_block+0x3dc>

		void *address = create_buddy_space();
  802de5:	e8 57 f2 ff ff       	call   802041 <create_buddy_space>
  802dea:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  802ded:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802df1:	75 0a                	jne    802dfd <alloc_block+0xa6>
  802df3:	b8 00 00 00 00       	mov    $0x0,%eax
  802df8:	e9 0e 04 00 00       	jmp    80320b <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  802dfd:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802e00:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  802e03:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802e06:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802e09:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802e0c:	05 00 08 00 00       	add    $0x800,%eax
  802e11:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  802e14:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802e17:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  802e1a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802e1d:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  802e21:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802e24:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  802e27:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802e2a:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  802e2e:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802e31:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  802e34:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  802e38:	75 14                	jne    802e4e <alloc_block+0xf7>
  802e3a:	83 ec 04             	sub    $0x4,%esp
  802e3d:	68 98 48 80 00       	push   $0x804898
  802e42:	6a 5a                	push   $0x5a
  802e44:	68 bb 48 80 00       	push   $0x8048bb
  802e49:	e8 b0 de ff ff       	call   800cfe <_panic>
  802e4e:	8b 15 10 51 80 00    	mov    0x805110,%edx
  802e54:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802e57:	89 50 02             	mov    %edx,0x2(%eax)
  802e5a:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802e5d:	8b 40 02             	mov    0x2(%eax),%eax
  802e60:	85 c0                	test   %eax,%eax
  802e62:	74 0d                	je     802e71 <alloc_block+0x11a>
  802e64:	a1 10 51 80 00       	mov    0x805110,%eax
  802e69:	8b 55 cc             	mov    -0x34(%ebp),%edx
  802e6c:	89 50 06             	mov    %edx,0x6(%eax)
  802e6f:	eb 08                	jmp    802e79 <alloc_block+0x122>
  802e71:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802e74:	a3 14 51 80 00       	mov    %eax,0x805114
  802e79:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802e7c:	a3 10 51 80 00       	mov    %eax,0x805110
  802e81:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802e84:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802e8b:	a1 1c 51 80 00       	mov    0x80511c,%eax
  802e90:	40                   	inc    %eax
  802e91:	a3 1c 51 80 00       	mov    %eax,0x80511c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  802e96:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802e9a:	75 14                	jne    802eb0 <alloc_block+0x159>
  802e9c:	83 ec 04             	sub    $0x4,%esp
  802e9f:	68 98 48 80 00       	push   $0x804898
  802ea4:	6a 5b                	push   $0x5b
  802ea6:	68 bb 48 80 00       	push   $0x8048bb
  802eab:	e8 4e de ff ff       	call   800cfe <_panic>
  802eb0:	8b 15 10 51 80 00    	mov    0x805110,%edx
  802eb6:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802eb9:	89 50 02             	mov    %edx,0x2(%eax)
  802ebc:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ebf:	8b 40 02             	mov    0x2(%eax),%eax
  802ec2:	85 c0                	test   %eax,%eax
  802ec4:	74 0d                	je     802ed3 <alloc_block+0x17c>
  802ec6:	a1 10 51 80 00       	mov    0x805110,%eax
  802ecb:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802ece:	89 50 06             	mov    %edx,0x6(%eax)
  802ed1:	eb 08                	jmp    802edb <alloc_block+0x184>
  802ed3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ed6:	a3 14 51 80 00       	mov    %eax,0x805114
  802edb:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ede:	a3 10 51 80 00       	mov    %eax,0x805110
  802ee3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ee6:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802eed:	a1 1c 51 80 00       	mov    0x80511c,%eax
  802ef2:	40                   	inc    %eax
  802ef3:	a3 1c 51 80 00       	mov    %eax,0x80511c
		first_free_level=BUDDY_UPPER_LEVEL;
  802ef8:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  802eff:	e9 2f 02 00 00       	jmp    803133 <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  802f04:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802f07:	c1 e0 04             	shl    $0x4,%eax
  802f0a:	05 60 50 80 00       	add    $0x805060,%eax
  802f0f:	8b 00                	mov    (%eax),%eax
  802f11:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  802f14:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802f18:	75 14                	jne    802f2e <alloc_block+0x1d7>
  802f1a:	83 ec 04             	sub    $0x4,%esp
  802f1d:	68 d3 48 80 00       	push   $0x8048d3
  802f22:	6a 62                	push   $0x62
  802f24:	68 bb 48 80 00       	push   $0x8048bb
  802f29:	e8 d0 dd ff ff       	call   800cfe <_panic>
  802f2e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802f31:	8b 40 02             	mov    0x2(%eax),%eax
  802f34:	85 c0                	test   %eax,%eax
  802f36:	74 11                	je     802f49 <alloc_block+0x1f2>
  802f38:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802f3b:	8b 40 02             	mov    0x2(%eax),%eax
  802f3e:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802f41:	8b 52 06             	mov    0x6(%edx),%edx
  802f44:	89 50 06             	mov    %edx,0x6(%eax)
  802f47:	eb 14                	jmp    802f5d <alloc_block+0x206>
  802f49:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802f4c:	8b 40 06             	mov    0x6(%eax),%eax
  802f4f:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802f52:	c1 e2 04             	shl    $0x4,%edx
  802f55:	81 c2 64 50 80 00    	add    $0x805064,%edx
  802f5b:	89 02                	mov    %eax,(%edx)
  802f5d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802f60:	8b 40 06             	mov    0x6(%eax),%eax
  802f63:	85 c0                	test   %eax,%eax
  802f65:	74 11                	je     802f78 <alloc_block+0x221>
  802f67:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802f6a:	8b 40 06             	mov    0x6(%eax),%eax
  802f6d:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802f70:	8b 52 02             	mov    0x2(%edx),%edx
  802f73:	89 50 02             	mov    %edx,0x2(%eax)
  802f76:	eb 14                	jmp    802f8c <alloc_block+0x235>
  802f78:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802f7b:	8b 40 02             	mov    0x2(%eax),%eax
  802f7e:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802f81:	c1 e2 04             	shl    $0x4,%edx
  802f84:	81 c2 60 50 80 00    	add    $0x805060,%edx
  802f8a:	89 02                	mov    %eax,(%edx)
  802f8c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802f8f:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802f96:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802f99:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802fa0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802fa3:	c1 e0 04             	shl    $0x4,%eax
  802fa6:	05 6c 50 80 00       	add    $0x80506c,%eax
  802fab:	8b 00                	mov    (%eax),%eax
  802fad:	8d 50 ff             	lea    -0x1(%eax),%edx
  802fb0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802fb3:	c1 e0 04             	shl    $0x4,%eax
  802fb6:	05 6c 50 80 00       	add    $0x80506c,%eax
  802fbb:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  802fbd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802fc0:	48                   	dec    %eax
  802fc1:	ba 01 00 00 00       	mov    $0x1,%edx
  802fc6:	88 c1                	mov    %al,%cl
  802fc8:	d3 e2                	shl    %cl,%edx
  802fca:	89 d0                	mov    %edx,%eax
  802fcc:	89 c2                	mov    %eax,%edx
  802fce:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802fd1:	31 d0                	xor    %edx,%eax
  802fd3:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  802fd6:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802fd9:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  802fdc:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802fdf:	8d 50 ff             	lea    -0x1(%eax),%edx
  802fe2:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802fe5:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  802fe7:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802fea:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  802fee:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ff1:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802ff5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ff8:	8d 50 ff             	lea    -0x1(%eax),%edx
  802ffb:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ffe:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  803000:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  803004:	75 14                	jne    80301a <alloc_block+0x2c3>
  803006:	83 ec 04             	sub    $0x4,%esp
  803009:	68 98 48 80 00       	push   $0x804898
  80300e:	6a 69                	push   $0x69
  803010:	68 bb 48 80 00       	push   $0x8048bb
  803015:	e8 e4 dc ff ff       	call   800cfe <_panic>
  80301a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80301d:	48                   	dec    %eax
  80301e:	c1 e0 04             	shl    $0x4,%eax
  803021:	05 60 50 80 00       	add    $0x805060,%eax
  803026:	8b 10                	mov    (%eax),%edx
  803028:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80302b:	89 50 02             	mov    %edx,0x2(%eax)
  80302e:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803031:	8b 40 02             	mov    0x2(%eax),%eax
  803034:	85 c0                	test   %eax,%eax
  803036:	74 16                	je     80304e <alloc_block+0x2f7>
  803038:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80303b:	48                   	dec    %eax
  80303c:	c1 e0 04             	shl    $0x4,%eax
  80303f:	05 60 50 80 00       	add    $0x805060,%eax
  803044:	8b 00                	mov    (%eax),%eax
  803046:	8b 55 c0             	mov    -0x40(%ebp),%edx
  803049:	89 50 06             	mov    %edx,0x6(%eax)
  80304c:	eb 12                	jmp    803060 <alloc_block+0x309>
  80304e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803051:	48                   	dec    %eax
  803052:	c1 e0 04             	shl    $0x4,%eax
  803055:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  80305b:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80305e:	89 02                	mov    %eax,(%edx)
  803060:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803063:	48                   	dec    %eax
  803064:	c1 e0 04             	shl    $0x4,%eax
  803067:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  80306d:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803070:	89 02                	mov    %eax,(%edx)
  803072:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803075:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80307c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80307f:	48                   	dec    %eax
  803080:	89 c2                	mov    %eax,%edx
  803082:	c1 e2 04             	shl    $0x4,%edx
  803085:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  80308b:	8b 12                	mov    (%edx),%edx
  80308d:	42                   	inc    %edx
  80308e:	c1 e0 04             	shl    $0x4,%eax
  803091:	05 6c 50 80 00       	add    $0x80506c,%eax
  803096:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  803098:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  80309c:	75 14                	jne    8030b2 <alloc_block+0x35b>
  80309e:	83 ec 04             	sub    $0x4,%esp
  8030a1:	68 98 48 80 00       	push   $0x804898
  8030a6:	6a 6a                	push   $0x6a
  8030a8:	68 bb 48 80 00       	push   $0x8048bb
  8030ad:	e8 4c dc ff ff       	call   800cfe <_panic>
  8030b2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8030b5:	48                   	dec    %eax
  8030b6:	c1 e0 04             	shl    $0x4,%eax
  8030b9:	05 60 50 80 00       	add    $0x805060,%eax
  8030be:	8b 10                	mov    (%eax),%edx
  8030c0:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8030c3:	89 50 02             	mov    %edx,0x2(%eax)
  8030c6:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8030c9:	8b 40 02             	mov    0x2(%eax),%eax
  8030cc:	85 c0                	test   %eax,%eax
  8030ce:	74 16                	je     8030e6 <alloc_block+0x38f>
  8030d0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8030d3:	48                   	dec    %eax
  8030d4:	c1 e0 04             	shl    $0x4,%eax
  8030d7:	05 60 50 80 00       	add    $0x805060,%eax
  8030dc:	8b 00                	mov    (%eax),%eax
  8030de:	8b 55 c8             	mov    -0x38(%ebp),%edx
  8030e1:	89 50 06             	mov    %edx,0x6(%eax)
  8030e4:	eb 12                	jmp    8030f8 <alloc_block+0x3a1>
  8030e6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8030e9:	48                   	dec    %eax
  8030ea:	c1 e0 04             	shl    $0x4,%eax
  8030ed:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  8030f3:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8030f6:	89 02                	mov    %eax,(%edx)
  8030f8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8030fb:	48                   	dec    %eax
  8030fc:	c1 e0 04             	shl    $0x4,%eax
  8030ff:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  803105:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803108:	89 02                	mov    %eax,(%edx)
  80310a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80310d:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803114:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803117:	48                   	dec    %eax
  803118:	89 c2                	mov    %eax,%edx
  80311a:	c1 e2 04             	shl    $0x4,%edx
  80311d:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  803123:	8b 12                	mov    (%edx),%edx
  803125:	42                   	inc    %edx
  803126:	c1 e0 04             	shl    $0x4,%eax
  803129:	05 6c 50 80 00       	add    $0x80506c,%eax
  80312e:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  803130:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  803133:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803136:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803139:	0f 87 c5 fd ff ff    	ja     802f04 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  80313f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803142:	c1 e0 04             	shl    $0x4,%eax
  803145:	05 60 50 80 00       	add    $0x805060,%eax
  80314a:	8b 00                	mov    (%eax),%eax
  80314c:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  80314f:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  803153:	75 14                	jne    803169 <alloc_block+0x412>
  803155:	83 ec 04             	sub    $0x4,%esp
  803158:	68 d3 48 80 00       	push   $0x8048d3
  80315d:	6a 6e                	push   $0x6e
  80315f:	68 bb 48 80 00       	push   $0x8048bb
  803164:	e8 95 db ff ff       	call   800cfe <_panic>
  803169:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80316c:	8b 40 02             	mov    0x2(%eax),%eax
  80316f:	85 c0                	test   %eax,%eax
  803171:	74 11                	je     803184 <alloc_block+0x42d>
  803173:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803176:	8b 40 02             	mov    0x2(%eax),%eax
  803179:	8b 55 bc             	mov    -0x44(%ebp),%edx
  80317c:	8b 52 06             	mov    0x6(%edx),%edx
  80317f:	89 50 06             	mov    %edx,0x6(%eax)
  803182:	eb 14                	jmp    803198 <alloc_block+0x441>
  803184:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803187:	8b 40 06             	mov    0x6(%eax),%eax
  80318a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80318d:	c1 e2 04             	shl    $0x4,%edx
  803190:	81 c2 64 50 80 00    	add    $0x805064,%edx
  803196:	89 02                	mov    %eax,(%edx)
  803198:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80319b:	8b 40 06             	mov    0x6(%eax),%eax
  80319e:	85 c0                	test   %eax,%eax
  8031a0:	74 11                	je     8031b3 <alloc_block+0x45c>
  8031a2:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8031a5:	8b 40 06             	mov    0x6(%eax),%eax
  8031a8:	8b 55 bc             	mov    -0x44(%ebp),%edx
  8031ab:	8b 52 02             	mov    0x2(%edx),%edx
  8031ae:	89 50 02             	mov    %edx,0x2(%eax)
  8031b1:	eb 14                	jmp    8031c7 <alloc_block+0x470>
  8031b3:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8031b6:	8b 40 02             	mov    0x2(%eax),%eax
  8031b9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8031bc:	c1 e2 04             	shl    $0x4,%edx
  8031bf:	81 c2 60 50 80 00    	add    $0x805060,%edx
  8031c5:	89 02                	mov    %eax,(%edx)
  8031c7:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8031ca:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8031d1:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8031d4:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8031db:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8031de:	c1 e0 04             	shl    $0x4,%eax
  8031e1:	05 6c 50 80 00       	add    $0x80506c,%eax
  8031e6:	8b 00                	mov    (%eax),%eax
  8031e8:	8d 50 ff             	lea    -0x1(%eax),%edx
  8031eb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8031ee:	c1 e0 04             	shl    $0x4,%eax
  8031f1:	05 6c 50 80 00       	add    $0x80506c,%eax
  8031f6:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  8031f8:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8031fb:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  8031ff:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803202:	83 c0 0a             	add    $0xa,%eax
  803205:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  803208:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  80320b:	c9                   	leave  
  80320c:	c3                   	ret    

0080320d <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  80320d:	55                   	push   %ebp
  80320e:	89 e5                	mov    %esp,%ebp
  803210:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  803213:	8b 45 08             	mov    0x8(%ebp),%eax
  803216:	83 e8 0a             	sub    $0xa,%eax
  803219:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  80321c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80321f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  803222:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803225:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  803229:	e9 1a 01 00 00       	jmp    803348 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  80322e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803231:	83 c0 0a             	add    $0xa,%eax
  803234:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  803237:	ff 75 ec             	pushl  -0x14(%ebp)
  80323a:	e8 e8 fa ff ff       	call   802d27 <get_block_size>
  80323f:	83 c4 04             	add    $0x4,%esp
  803242:	33 45 f4             	xor    -0xc(%ebp),%eax
  803245:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  803248:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80324b:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  80324e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803251:	8a 40 01             	mov    0x1(%eax),%al
  803254:	3c 01                	cmp    $0x1,%al
  803256:	0f 85 f9 00 00 00    	jne    803355 <free_block+0x148>
  80325c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80325f:	8a 10                	mov    (%eax),%dl
  803261:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803264:	8a 00                	mov    (%eax),%al
  803266:	38 c2                	cmp    %al,%dl
  803268:	0f 85 e7 00 00 00    	jne    803355 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  80326e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803271:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803274:	73 06                	jae    80327c <free_block+0x6f>
  803276:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803279:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  80327c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  803280:	75 17                	jne    803299 <free_block+0x8c>
  803282:	83 ec 04             	sub    $0x4,%esp
  803285:	68 d3 48 80 00       	push   $0x8048d3
  80328a:	68 83 00 00 00       	push   $0x83
  80328f:	68 bb 48 80 00       	push   $0x8048bb
  803294:	e8 65 da ff ff       	call   800cfe <_panic>
  803299:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80329c:	8b 40 02             	mov    0x2(%eax),%eax
  80329f:	85 c0                	test   %eax,%eax
  8032a1:	74 11                	je     8032b4 <free_block+0xa7>
  8032a3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8032a6:	8b 40 02             	mov    0x2(%eax),%eax
  8032a9:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8032ac:	8b 52 06             	mov    0x6(%edx),%edx
  8032af:	89 50 06             	mov    %edx,0x6(%eax)
  8032b2:	eb 19                	jmp    8032cd <free_block+0xc0>
  8032b4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8032b7:	8a 00                	mov    (%eax),%al
  8032b9:	0f b6 d0             	movzbl %al,%edx
  8032bc:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8032bf:	8b 40 06             	mov    0x6(%eax),%eax
  8032c2:	c1 e2 04             	shl    $0x4,%edx
  8032c5:	81 c2 64 50 80 00    	add    $0x805064,%edx
  8032cb:	89 02                	mov    %eax,(%edx)
  8032cd:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8032d0:	8b 40 06             	mov    0x6(%eax),%eax
  8032d3:	85 c0                	test   %eax,%eax
  8032d5:	74 11                	je     8032e8 <free_block+0xdb>
  8032d7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8032da:	8b 40 06             	mov    0x6(%eax),%eax
  8032dd:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8032e0:	8b 52 02             	mov    0x2(%edx),%edx
  8032e3:	89 50 02             	mov    %edx,0x2(%eax)
  8032e6:	eb 19                	jmp    803301 <free_block+0xf4>
  8032e8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8032eb:	8a 00                	mov    (%eax),%al
  8032ed:	0f b6 d0             	movzbl %al,%edx
  8032f0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8032f3:	8b 40 02             	mov    0x2(%eax),%eax
  8032f6:	c1 e2 04             	shl    $0x4,%edx
  8032f9:	81 c2 60 50 80 00    	add    $0x805060,%edx
  8032ff:	89 02                	mov    %eax,(%edx)
  803301:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803304:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80330b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80330e:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803315:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803318:	8a 00                	mov    (%eax),%al
  80331a:	0f b6 c0             	movzbl %al,%eax
  80331d:	89 c2                	mov    %eax,%edx
  80331f:	c1 e2 04             	shl    $0x4,%edx
  803322:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  803328:	8b 12                	mov    (%edx),%edx
  80332a:	4a                   	dec    %edx
  80332b:	c1 e0 04             	shl    $0x4,%eax
  80332e:	05 6c 50 80 00       	add    $0x80506c,%eax
  803333:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  803335:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803338:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  80333b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80333e:	8a 00                	mov    (%eax),%al
  803340:	8d 50 01             	lea    0x1(%eax),%edx
  803343:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803346:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  803348:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80334b:	8a 00                	mov    (%eax),%al
  80334d:	3c 0b                	cmp    $0xb,%al
  80334f:	0f 86 d9 fe ff ff    	jbe    80322e <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  803355:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803358:	8a 00                	mov    (%eax),%al
  80335a:	3c 0b                	cmp    $0xb,%al
  80335c:	76 1c                	jbe    80337a <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  80335e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803361:	83 c0 0a             	add    $0xa,%eax
  803364:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  803367:	83 ec 0c             	sub    $0xc,%esp
  80336a:	ff 75 e0             	pushl  -0x20(%ebp)
  80336d:	e8 19 ed ff ff       	call   80208b <delete_buddy_space>
  803372:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  803375:	e9 af 00 00 00       	jmp    803429 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  80337a:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  80337e:	75 17                	jne    803397 <free_block+0x18a>
  803380:	83 ec 04             	sub    $0x4,%esp
  803383:	68 98 48 80 00       	push   $0x804898
  803388:	68 8d 00 00 00       	push   $0x8d
  80338d:	68 bb 48 80 00       	push   $0x8048bb
  803392:	e8 67 d9 ff ff       	call   800cfe <_panic>
  803397:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80339a:	8a 00                	mov    (%eax),%al
  80339c:	0f b6 c0             	movzbl %al,%eax
  80339f:	c1 e0 04             	shl    $0x4,%eax
  8033a2:	05 60 50 80 00       	add    $0x805060,%eax
  8033a7:	8b 10                	mov    (%eax),%edx
  8033a9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8033ac:	89 50 02             	mov    %edx,0x2(%eax)
  8033af:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8033b2:	8b 40 02             	mov    0x2(%eax),%eax
  8033b5:	85 c0                	test   %eax,%eax
  8033b7:	74 1a                	je     8033d3 <free_block+0x1c6>
  8033b9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8033bc:	8a 00                	mov    (%eax),%al
  8033be:	0f b6 c0             	movzbl %al,%eax
  8033c1:	c1 e0 04             	shl    $0x4,%eax
  8033c4:	05 60 50 80 00       	add    $0x805060,%eax
  8033c9:	8b 00                	mov    (%eax),%eax
  8033cb:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8033ce:	89 50 06             	mov    %edx,0x6(%eax)
  8033d1:	eb 16                	jmp    8033e9 <free_block+0x1dc>
  8033d3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8033d6:	8a 00                	mov    (%eax),%al
  8033d8:	0f b6 c0             	movzbl %al,%eax
  8033db:	c1 e0 04             	shl    $0x4,%eax
  8033de:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  8033e4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8033e7:	89 02                	mov    %eax,(%edx)
  8033e9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8033ec:	8a 00                	mov    (%eax),%al
  8033ee:	0f b6 c0             	movzbl %al,%eax
  8033f1:	c1 e0 04             	shl    $0x4,%eax
  8033f4:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  8033fa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8033fd:	89 02                	mov    %eax,(%edx)
  8033ff:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803402:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803409:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80340c:	8a 00                	mov    (%eax),%al
  80340e:	0f b6 c0             	movzbl %al,%eax
  803411:	89 c2                	mov    %eax,%edx
  803413:	c1 e2 04             	shl    $0x4,%edx
  803416:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  80341c:	8b 12                	mov    (%edx),%edx
  80341e:	42                   	inc    %edx
  80341f:	c1 e0 04             	shl    $0x4,%eax
  803422:	05 6c 50 80 00       	add    $0x80506c,%eax
  803427:	89 10                	mov    %edx,(%eax)
}
  803429:	90                   	nop
  80342a:	c9                   	leave  
  80342b:	c3                   	ret    

0080342c <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  80342c:	55                   	push   %ebp
  80342d:	89 e5                	mov    %esp,%ebp
  80342f:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if(va==NULL) return alloc_block(newSize);
  803432:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803436:	75 13                	jne    80344b <realloc_block+0x1f>
  803438:	83 ec 0c             	sub    $0xc,%esp
  80343b:	ff 75 0c             	pushl  0xc(%ebp)
  80343e:	e8 14 f9 ff ff       	call   802d57 <alloc_block>
  803443:	83 c4 10             	add    $0x10,%esp
  803446:	e9 a7 03 00 00       	jmp    8037f2 <realloc_block+0x3c6>
	if(newSize==0){
  80344b:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80344f:	75 18                	jne    803469 <realloc_block+0x3d>
		free_block(va);
  803451:	83 ec 0c             	sub    $0xc,%esp
  803454:	ff 75 08             	pushl  0x8(%ebp)
  803457:	e8 b1 fd ff ff       	call   80320d <free_block>
  80345c:	83 c4 10             	add    $0x10,%esp
		return NULL;
  80345f:	b8 00 00 00 00       	mov    $0x0,%eax
  803464:	e9 89 03 00 00       	jmp    8037f2 <realloc_block+0x3c6>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
  803469:	8b 45 08             	mov    0x8(%ebp),%eax
  80346c:	83 e8 0a             	sub    $0xa,%eax
  80346f:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
  803472:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803475:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 real_size= newSize+META_DATA_SIZE;
  803478:	8b 45 0c             	mov    0xc(%ebp),%eax
  80347b:	83 c0 0a             	add    $0xa,%eax
  80347e:	89 45 dc             	mov    %eax,-0x24(%ebp)
	int needed_level=-1;
  803481:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  803488:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  80348f:	eb 1e                	jmp    8034af <realloc_block+0x83>
		if(BLOCK_SIZE(i)>=real_size){
  803491:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803494:	ba 01 00 00 00       	mov    $0x1,%edx
  803499:	88 c1                	mov    %al,%cl
  80349b:	d3 e2                	shl    %cl,%edx
  80349d:	89 d0                	mov    %edx,%eax
  80349f:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8034a2:	72 08                	jb     8034ac <realloc_block+0x80>
			needed_level=i;
  8034a4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8034a7:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  8034aa:	eb 09                	jmp    8034b5 <realloc_block+0x89>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
	uint32 real_size= newSize+META_DATA_SIZE;
	int needed_level=-1;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  8034ac:	ff 45 f0             	incl   -0x10(%ebp)
  8034af:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  8034b3:	7e dc                	jle    803491 <realloc_block+0x65>
		if(BLOCK_SIZE(i)>=real_size){
			needed_level=i;
			break;
		}
	}
	if(needed_level==-1) return NULL;
  8034b5:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  8034b9:	75 0a                	jne    8034c5 <realloc_block+0x99>
  8034bb:	b8 00 00 00 00       	mov    $0x0,%eax
  8034c0:	e9 2d 03 00 00       	jmp    8037f2 <realloc_block+0x3c6>
	if(needed_level<=cur->level){
  8034c5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8034c8:	8a 00                	mov    (%eax),%al
  8034ca:	0f b6 c0             	movzbl %al,%eax
  8034cd:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8034d0:	0f 8c 0b 01 00 00    	jl     8035e1 <realloc_block+0x1b5>
		while(cur->level>needed_level){
  8034d6:	e9 ed 00 00 00       	jmp    8035c8 <realloc_block+0x19c>
			uint32 baddress= (address^BLOCK_SIZE((cur->level-1)));
  8034db:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8034de:	8a 00                	mov    (%eax),%al
  8034e0:	0f b6 c0             	movzbl %al,%eax
  8034e3:	48                   	dec    %eax
  8034e4:	ba 01 00 00 00       	mov    $0x1,%edx
  8034e9:	88 c1                	mov    %al,%cl
  8034eb:	d3 e2                	shl    %cl,%edx
  8034ed:	89 d0                	mov    %edx,%eax
  8034ef:	33 45 e4             	xor    -0x1c(%ebp),%eax
  8034f2:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)baddress;
  8034f5:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8034f8:	89 45 d4             	mov    %eax,-0x2c(%ebp)
			cur->level--;
  8034fb:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8034fe:	8a 00                	mov    (%eax),%al
  803500:	8d 50 ff             	lea    -0x1(%eax),%edx
  803503:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803506:	88 10                	mov    %dl,(%eax)
			buddy->level=cur->level;
  803508:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80350b:	8a 10                	mov    (%eax),%dl
  80350d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803510:	88 10                	mov    %dl,(%eax)
			buddy->is_free=1;
  803512:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803515:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
  803519:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  80351d:	75 17                	jne    803536 <realloc_block+0x10a>
  80351f:	83 ec 04             	sub    $0x4,%esp
  803522:	68 98 48 80 00       	push   $0x804898
  803527:	68 b4 00 00 00       	push   $0xb4
  80352c:	68 bb 48 80 00       	push   $0x8048bb
  803531:	e8 c8 d7 ff ff       	call   800cfe <_panic>
  803536:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803539:	8a 00                	mov    (%eax),%al
  80353b:	0f b6 c0             	movzbl %al,%eax
  80353e:	c1 e0 04             	shl    $0x4,%eax
  803541:	05 60 50 80 00       	add    $0x805060,%eax
  803546:	8b 10                	mov    (%eax),%edx
  803548:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80354b:	89 50 02             	mov    %edx,0x2(%eax)
  80354e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803551:	8b 40 02             	mov    0x2(%eax),%eax
  803554:	85 c0                	test   %eax,%eax
  803556:	74 1a                	je     803572 <realloc_block+0x146>
  803558:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80355b:	8a 00                	mov    (%eax),%al
  80355d:	0f b6 c0             	movzbl %al,%eax
  803560:	c1 e0 04             	shl    $0x4,%eax
  803563:	05 60 50 80 00       	add    $0x805060,%eax
  803568:	8b 00                	mov    (%eax),%eax
  80356a:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  80356d:	89 50 06             	mov    %edx,0x6(%eax)
  803570:	eb 16                	jmp    803588 <realloc_block+0x15c>
  803572:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803575:	8a 00                	mov    (%eax),%al
  803577:	0f b6 c0             	movzbl %al,%eax
  80357a:	c1 e0 04             	shl    $0x4,%eax
  80357d:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  803583:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803586:	89 02                	mov    %eax,(%edx)
  803588:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80358b:	8a 00                	mov    (%eax),%al
  80358d:	0f b6 c0             	movzbl %al,%eax
  803590:	c1 e0 04             	shl    $0x4,%eax
  803593:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  803599:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80359c:	89 02                	mov    %eax,(%edx)
  80359e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8035a1:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8035a8:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8035ab:	8a 00                	mov    (%eax),%al
  8035ad:	0f b6 c0             	movzbl %al,%eax
  8035b0:	89 c2                	mov    %eax,%edx
  8035b2:	c1 e2 04             	shl    $0x4,%edx
  8035b5:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  8035bb:	8b 12                	mov    (%edx),%edx
  8035bd:	42                   	inc    %edx
  8035be:	c1 e0 04             	shl    $0x4,%eax
  8035c1:	05 6c 50 80 00       	add    $0x80506c,%eax
  8035c6:	89 10                	mov    %edx,(%eax)
			break;
		}
	}
	if(needed_level==-1) return NULL;
	if(needed_level<=cur->level){
		while(cur->level>needed_level){
  8035c8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8035cb:	8a 00                	mov    (%eax),%al
  8035cd:	0f b6 c0             	movzbl %al,%eax
  8035d0:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8035d3:	0f 8f 02 ff ff ff    	jg     8034db <realloc_block+0xaf>
			cur->level--;
			buddy->level=cur->level;
			buddy->is_free=1;
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
		}
		return va;
  8035d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8035dc:	e9 11 02 00 00       	jmp    8037f2 <realloc_block+0x3c6>
	}
	uint32 check_address=address;
  8035e1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8035e4:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int check_level=cur->level;
  8035e7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8035ea:	8a 00                	mov    (%eax),%al
  8035ec:	0f b6 c0             	movzbl %al,%eax
  8035ef:	89 45 e8             	mov    %eax,-0x18(%ebp)
	while(check_level<needed_level){
  8035f2:	eb 42                	jmp    803636 <realloc_block+0x20a>
		uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  8035f4:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8035f7:	ba 01 00 00 00       	mov    $0x1,%edx
  8035fc:	88 c1                	mov    %al,%cl
  8035fe:	d3 e2                	shl    %cl,%edx
  803600:	89 d0                	mov    %edx,%eax
  803602:	33 45 ec             	xor    -0x14(%ebp),%eax
  803605:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  803608:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80360b:	89 45 cc             	mov    %eax,-0x34(%ebp)
		if(buddy->is_free==1 && buddy->level==check_level){
  80360e:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803611:	8a 40 01             	mov    0x1(%eax),%al
  803614:	3c 01                	cmp    $0x1,%al
  803616:	75 26                	jne    80363e <realloc_block+0x212>
  803618:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80361b:	8a 00                	mov    (%eax),%al
  80361d:	0f b6 c0             	movzbl %al,%eax
  803620:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  803623:	75 19                	jne    80363e <realloc_block+0x212>
			if(buddy_address<check_address) check_address=buddy_address;
  803625:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803628:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  80362b:	73 06                	jae    803633 <realloc_block+0x207>
  80362d:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803630:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  803633:	ff 45 e8             	incl   -0x18(%ebp)
		}
		return va;
	}
	uint32 check_address=address;
	int check_level=cur->level;
	while(check_level<needed_level){
  803636:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803639:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80363c:	7c b6                	jl     8035f4 <realloc_block+0x1c8>
			check_level++;
		}
		else break;

	}
	if(check_level==needed_level){
  80363e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803641:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803644:	0f 85 56 01 00 00    	jne    8037a0 <realloc_block+0x374>
		check_address=address;
  80364a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80364d:	89 45 ec             	mov    %eax,-0x14(%ebp)
		check_level=cur->level;
  803650:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803653:	8a 00                	mov    (%eax),%al
  803655:	0f b6 c0             	movzbl %al,%eax
  803658:	89 45 e8             	mov    %eax,-0x18(%ebp)
		while(check_level<needed_level){
  80365b:	e9 e4 00 00 00       	jmp    803744 <realloc_block+0x318>
			uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  803660:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803663:	ba 01 00 00 00       	mov    $0x1,%edx
  803668:	88 c1                	mov    %al,%cl
  80366a:	d3 e2                	shl    %cl,%edx
  80366c:	89 d0                	mov    %edx,%eax
  80366e:	33 45 ec             	xor    -0x14(%ebp),%eax
  803671:	89 45 c8             	mov    %eax,-0x38(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  803674:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803677:	89 45 c4             	mov    %eax,-0x3c(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  80367a:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  80367e:	75 17                	jne    803697 <realloc_block+0x26b>
  803680:	83 ec 04             	sub    $0x4,%esp
  803683:	68 d3 48 80 00       	push   $0x8048d3
  803688:	68 ca 00 00 00       	push   $0xca
  80368d:	68 bb 48 80 00       	push   $0x8048bb
  803692:	e8 67 d6 ff ff       	call   800cfe <_panic>
  803697:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80369a:	8b 40 02             	mov    0x2(%eax),%eax
  80369d:	85 c0                	test   %eax,%eax
  80369f:	74 11                	je     8036b2 <realloc_block+0x286>
  8036a1:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8036a4:	8b 40 02             	mov    0x2(%eax),%eax
  8036a7:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  8036aa:	8b 52 06             	mov    0x6(%edx),%edx
  8036ad:	89 50 06             	mov    %edx,0x6(%eax)
  8036b0:	eb 19                	jmp    8036cb <realloc_block+0x29f>
  8036b2:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8036b5:	8a 00                	mov    (%eax),%al
  8036b7:	0f b6 d0             	movzbl %al,%edx
  8036ba:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8036bd:	8b 40 06             	mov    0x6(%eax),%eax
  8036c0:	c1 e2 04             	shl    $0x4,%edx
  8036c3:	81 c2 64 50 80 00    	add    $0x805064,%edx
  8036c9:	89 02                	mov    %eax,(%edx)
  8036cb:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8036ce:	8b 40 06             	mov    0x6(%eax),%eax
  8036d1:	85 c0                	test   %eax,%eax
  8036d3:	74 11                	je     8036e6 <realloc_block+0x2ba>
  8036d5:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8036d8:	8b 40 06             	mov    0x6(%eax),%eax
  8036db:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  8036de:	8b 52 02             	mov    0x2(%edx),%edx
  8036e1:	89 50 02             	mov    %edx,0x2(%eax)
  8036e4:	eb 19                	jmp    8036ff <realloc_block+0x2d3>
  8036e6:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8036e9:	8a 00                	mov    (%eax),%al
  8036eb:	0f b6 d0             	movzbl %al,%edx
  8036ee:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8036f1:	8b 40 02             	mov    0x2(%eax),%eax
  8036f4:	c1 e2 04             	shl    $0x4,%edx
  8036f7:	81 c2 60 50 80 00    	add    $0x805060,%edx
  8036fd:	89 02                	mov    %eax,(%edx)
  8036ff:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803702:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803709:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80370c:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803713:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803716:	8a 00                	mov    (%eax),%al
  803718:	0f b6 c0             	movzbl %al,%eax
  80371b:	89 c2                	mov    %eax,%edx
  80371d:	c1 e2 04             	shl    $0x4,%edx
  803720:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  803726:	8b 12                	mov    (%edx),%edx
  803728:	4a                   	dec    %edx
  803729:	c1 e0 04             	shl    $0x4,%eax
  80372c:	05 6c 50 80 00       	add    $0x80506c,%eax
  803731:	89 10                	mov    %edx,(%eax)
			if(buddy_address<check_address) check_address=buddy_address;
  803733:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803736:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  803739:	73 06                	jae    803741 <realloc_block+0x315>
  80373b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80373e:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  803741:	ff 45 e8             	incl   -0x18(%ebp)

	}
	if(check_level==needed_level){
		check_address=address;
		check_level=cur->level;
		while(check_level<needed_level){
  803744:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803747:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80374a:	0f 8c 10 ff ff ff    	jl     803660 <realloc_block+0x234>
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
			if(buddy_address<check_address) check_address=buddy_address;
			check_level++;
		}
		void *ret_address= (void *)(check_address+META_DATA_SIZE);
  803750:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803753:	83 c0 0a             	add    $0xa,%eax
  803756:	89 45 c0             	mov    %eax,-0x40(%ebp)
		if(va!=ret_address) memmove(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  803759:	8b 45 08             	mov    0x8(%ebp),%eax
  80375c:	3b 45 c0             	cmp    -0x40(%ebp),%eax
  80375f:	74 23                	je     803784 <realloc_block+0x358>
  803761:	83 ec 0c             	sub    $0xc,%esp
  803764:	ff 75 08             	pushl  0x8(%ebp)
  803767:	e8 bb f5 ff ff       	call   802d27 <get_block_size>
  80376c:	83 c4 10             	add    $0x10,%esp
  80376f:	83 e8 0a             	sub    $0xa,%eax
  803772:	83 ec 04             	sub    $0x4,%esp
  803775:	50                   	push   %eax
  803776:	ff 75 08             	pushl  0x8(%ebp)
  803779:	ff 75 c0             	pushl  -0x40(%ebp)
  80377c:	e8 2d e2 ff ff       	call   8019ae <memmove>
  803781:	83 c4 10             	add    $0x10,%esp
		struct BlockMetaData *final = (struct BlockMetaData *) check_address;
  803784:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803787:	89 45 bc             	mov    %eax,-0x44(%ebp)
		final->level=needed_level;
  80378a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80378d:	88 c2                	mov    %al,%dl
  80378f:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803792:	88 10                	mov    %dl,(%eax)
		final->is_free=0;
  803794:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803797:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		return ret_address;
  80379b:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80379e:	eb 52                	jmp    8037f2 <realloc_block+0x3c6>
	}
	void *ret_address=alloc_block(newSize);
  8037a0:	83 ec 0c             	sub    $0xc,%esp
  8037a3:	ff 75 0c             	pushl  0xc(%ebp)
  8037a6:	e8 ac f5 ff ff       	call   802d57 <alloc_block>
  8037ab:	83 c4 10             	add    $0x10,%esp
  8037ae:	89 45 b8             	mov    %eax,-0x48(%ebp)
	if(ret_address!=NULL){
  8037b1:	83 7d b8 00          	cmpl   $0x0,-0x48(%ebp)
  8037b5:	74 36                	je     8037ed <realloc_block+0x3c1>
		memcpy(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  8037b7:	83 ec 0c             	sub    $0xc,%esp
  8037ba:	ff 75 08             	pushl  0x8(%ebp)
  8037bd:	e8 65 f5 ff ff       	call   802d27 <get_block_size>
  8037c2:	83 c4 10             	add    $0x10,%esp
  8037c5:	83 e8 0a             	sub    $0xa,%eax
  8037c8:	83 ec 04             	sub    $0x4,%esp
  8037cb:	50                   	push   %eax
  8037cc:	ff 75 08             	pushl  0x8(%ebp)
  8037cf:	ff 75 b8             	pushl  -0x48(%ebp)
  8037d2:	e8 5f e1 ff ff       	call   801936 <memcpy>
  8037d7:	83 c4 10             	add    $0x10,%esp
		free_block(va);
  8037da:	83 ec 0c             	sub    $0xc,%esp
  8037dd:	ff 75 08             	pushl  0x8(%ebp)
  8037e0:	e8 28 fa ff ff       	call   80320d <free_block>
  8037e5:	83 c4 10             	add    $0x10,%esp
		return ret_address;
  8037e8:	8b 45 b8             	mov    -0x48(%ebp),%eax
  8037eb:	eb 05                	jmp    8037f2 <realloc_block+0x3c6>
	}
	return NULL;
  8037ed:	b8 00 00 00 00       	mov    $0x0,%eax

}
  8037f2:	c9                   	leave  
  8037f3:	c3                   	ret    

008037f4 <ipc_create_data_message>:


/********************/
/*User IPC Functions*/
/********************/
int ipc_create_data_message(uint8 *data, uint16 length, struct Message* msg){
  8037f4:	55                   	push   %ebp
  8037f5:	89 e5                	mov    %esp,%ebp
  8037f7:	83 ec 14             	sub    $0x14,%esp
  8037fa:	8b 45 0c             	mov    0xc(%ebp),%eax
  8037fd:	66 89 45 ec          	mov    %ax,-0x14(%ebp)
    int i = 0;
  803801:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
    if (msg==NULL || data==NULL || length==0 ||length>MSG_MAX_SIZE ) {
  803808:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80380c:	74 15                	je     803823 <ipc_create_data_message+0x2f>
  80380e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803812:	74 0f                	je     803823 <ipc_create_data_message+0x2f>
  803814:	66 83 7d ec 00       	cmpw   $0x0,-0x14(%ebp)
  803819:	74 08                	je     803823 <ipc_create_data_message+0x2f>
  80381b:	66 81 7d ec 80 00    	cmpw   $0x80,-0x14(%ebp)
  803821:	76 07                	jbe    80382a <ipc_create_data_message+0x36>
        return E_MB_INV_MSG;
  803823:	b8 f7 ff ff ff       	mov    $0xfffffff7,%eax
  803828:	eb 3e                	jmp    803868 <ipc_create_data_message+0x74>
    }
    msg->type = MSG_DATA;
  80382a:	8b 45 10             	mov    0x10(%ebp),%eax
  80382d:	c6 40 08 01          	movb   $0x1,0x8(%eax)
    while(i<length){
  803831:	eb 1a                	jmp    80384d <ipc_create_data_message+0x59>
        msg->data[i] = data[i];
  803833:	8b 55 fc             	mov    -0x4(%ebp),%edx
  803836:	8b 45 08             	mov    0x8(%ebp),%eax
  803839:	01 d0                	add    %edx,%eax
  80383b:	8a 00                	mov    (%eax),%al
  80383d:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803840:	8b 55 fc             	mov    -0x4(%ebp),%edx
  803843:	01 ca                	add    %ecx,%edx
  803845:	83 c2 09             	add    $0x9,%edx
  803848:	88 02                	mov    %al,(%edx)
        i++;
  80384a:	ff 45 fc             	incl   -0x4(%ebp)
    int i = 0;
    if (msg==NULL || data==NULL || length==0 ||length>MSG_MAX_SIZE ) {
        return E_MB_INV_MSG;
    }
    msg->type = MSG_DATA;
    while(i<length){
  80384d:	0f b7 45 ec          	movzwl -0x14(%ebp),%eax
  803851:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  803854:	7f dd                	jg     803833 <ipc_create_data_message+0x3f>
        msg->data[i] = data[i];
        i++;
    }
    msg->length = length;
  803856:	8b 55 10             	mov    0x10(%ebp),%edx
  803859:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80385c:	66 89 82 89 00 00 00 	mov    %ax,0x89(%edx)
    return 0;
  803863:	b8 00 00 00 00       	mov    $0x0,%eax
}
  803868:	c9                   	leave  
  803869:	c3                   	ret    

0080386a <ipc_send>:

int ipc_send(uint32 destMailboxHandle,struct Message *msg){
  80386a:	55                   	push   %ebp
  80386b:	89 e5                	mov    %esp,%ebp
  80386d:	53                   	push   %ebx
  80386e:	83 ec 04             	sub    $0x4,%esp
    if(msg==NULL || msg->length>MSG_MAX_SIZE || msg->senderID != sys_getenvid()){
  803871:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  803875:	74 1e                	je     803895 <ipc_send+0x2b>
  803877:	8b 45 0c             	mov    0xc(%ebp),%eax
  80387a:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  803881:	66 3d 80 00          	cmp    $0x80,%ax
  803885:	77 0e                	ja     803895 <ipc_send+0x2b>
  803887:	8b 45 0c             	mov    0xc(%ebp),%eax
  80388a:	8b 18                	mov    (%eax),%ebx
  80388c:	e8 67 f1 ff ff       	call   8029f8 <sys_getenvid>
  803891:	39 c3                	cmp    %eax,%ebx
  803893:	74 07                	je     80389c <ipc_send+0x32>
        return E_MB_OPER_FAILED;
  803895:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  80389a:	eb 2e                	jmp    8038ca <ipc_send+0x60>
    }
    if(sys_ipc_send(destMailboxHandle, msg) != 0){
  80389c:	83 ec 08             	sub    $0x8,%esp
  80389f:	ff 75 0c             	pushl  0xc(%ebp)
  8038a2:	ff 75 08             	pushl  0x8(%ebp)
  8038a5:	e8 ec 02 00 00       	call   803b96 <sys_ipc_send>
  8038aa:	83 c4 10             	add    $0x10,%esp
  8038ad:	85 c0                	test   %eax,%eax
  8038af:	74 14                	je     8038c5 <ipc_send+0x5b>
        panic("Error");
  8038b1:	83 ec 04             	sub    $0x4,%esp
  8038b4:	68 f4 48 80 00       	push   $0x8048f4
  8038b9:	6a 22                	push   $0x22
  8038bb:	68 fa 48 80 00       	push   $0x8048fa
  8038c0:	e8 39 d4 ff ff       	call   800cfe <_panic>
    }
    return 0;
  8038c5:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8038ca:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8038cd:	c9                   	leave  
  8038ce:	c3                   	ret    

008038cf <ipc_receive>:

int ipc_receive(uint32 srcMailboxHandle,struct Message *msg){
  8038cf:	55                   	push   %ebp
  8038d0:	89 e5                	mov    %esp,%ebp
  8038d2:	53                   	push   %ebx
  8038d3:	83 ec 04             	sub    $0x4,%esp
    if(msg==NULL || msg->length>MSG_MAX_SIZE || (msg->receiverID != sys_getenvid() && msg->receiverID != UINT_MAX)){
  8038d6:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8038da:	74 2a                	je     803906 <ipc_receive+0x37>
  8038dc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8038df:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  8038e6:	66 3d 80 00          	cmp    $0x80,%ax
  8038ea:	77 1a                	ja     803906 <ipc_receive+0x37>
  8038ec:	8b 45 0c             	mov    0xc(%ebp),%eax
  8038ef:	8b 58 04             	mov    0x4(%eax),%ebx
  8038f2:	e8 01 f1 ff ff       	call   8029f8 <sys_getenvid>
  8038f7:	39 c3                	cmp    %eax,%ebx
  8038f9:	74 12                	je     80390d <ipc_receive+0x3e>
  8038fb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8038fe:	8b 40 04             	mov    0x4(%eax),%eax
  803901:	83 f8 ff             	cmp    $0xffffffff,%eax
  803904:	74 07                	je     80390d <ipc_receive+0x3e>
    return E_MB_OPER_FAILED;
  803906:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  80390b:	eb 2e                	jmp    80393b <ipc_receive+0x6c>
     }
     if(sys_ipc_receive(srcMailboxHandle,msg)!=0){
  80390d:	83 ec 08             	sub    $0x8,%esp
  803910:	ff 75 0c             	pushl  0xc(%ebp)
  803913:	ff 75 08             	pushl  0x8(%ebp)
  803916:	e8 9d 02 00 00       	call   803bb8 <sys_ipc_receive>
  80391b:	83 c4 10             	add    $0x10,%esp
  80391e:	85 c0                	test   %eax,%eax
  803920:	74 14                	je     803936 <ipc_receive+0x67>
    panic("Error");
  803922:	83 ec 04             	sub    $0x4,%esp
  803925:	68 f4 48 80 00       	push   $0x8048f4
  80392a:	6a 2c                	push   $0x2c
  80392c:	68 fa 48 80 00       	push   $0x8048fa
  803931:	e8 c8 d3 ff ff       	call   800cfe <_panic>
     }
    return 0;
  803936:	b8 00 00 00 00       	mov    $0x0,%eax

}
  80393b:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80393e:	c9                   	leave  
  80393f:	c3                   	ret    

00803940 <ipc_broadcast>:

int ipc_broadcast(uint32 destMailboxHandle, struct Message *msg)
{
  803940:	55                   	push   %ebp
  803941:	89 e5                	mov    %esp,%ebp
  803943:	53                   	push   %ebx
  803944:	83 ec 14             	sub    $0x14,%esp
  int ret;

  if (msg == NULL || msg->senderID != sys_getenvid() || msg->receiverID != UINT_MAX)
  803947:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80394b:	74 19                	je     803966 <ipc_broadcast+0x26>
  80394d:	8b 45 0c             	mov    0xc(%ebp),%eax
  803950:	8b 18                	mov    (%eax),%ebx
  803952:	e8 a1 f0 ff ff       	call   8029f8 <sys_getenvid>
  803957:	39 c3                	cmp    %eax,%ebx
  803959:	75 0b                	jne    803966 <ipc_broadcast+0x26>
  80395b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80395e:	8b 40 04             	mov    0x4(%eax),%eax
  803961:	83 f8 ff             	cmp    $0xffffffff,%eax
  803964:	74 07                	je     80396d <ipc_broadcast+0x2d>
    return E_MB_OPER_FAILED;
  803966:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  80396b:	eb 56                	jmp    8039c3 <ipc_broadcast+0x83>

  if (msg->type == MSG_DATA && (msg->length == 0 || msg->length > MSG_MAX_SIZE))
  80396d:	8b 45 0c             	mov    0xc(%ebp),%eax
  803970:	8a 40 08             	mov    0x8(%eax),%al
  803973:	3c 01                	cmp    $0x1,%al
  803975:	75 26                	jne    80399d <ipc_broadcast+0x5d>
  803977:	8b 45 0c             	mov    0xc(%ebp),%eax
  80397a:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  803981:	66 85 c0             	test   %ax,%ax
  803984:	74 10                	je     803996 <ipc_broadcast+0x56>
  803986:	8b 45 0c             	mov    0xc(%ebp),%eax
  803989:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  803990:	66 3d 80 00          	cmp    $0x80,%ax
  803994:	76 07                	jbe    80399d <ipc_broadcast+0x5d>
    return E_MB_OPER_FAILED;
  803996:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  80399b:	eb 26                	jmp    8039c3 <ipc_broadcast+0x83>

  ret = sys_ipc_broadcast(destMailboxHandle, msg);
  80399d:	83 ec 08             	sub    $0x8,%esp
  8039a0:	ff 75 0c             	pushl  0xc(%ebp)
  8039a3:	ff 75 08             	pushl  0x8(%ebp)
  8039a6:	e8 2f 02 00 00       	call   803bda <sys_ipc_broadcast>
  8039ab:	83 c4 10             	add    $0x10,%esp
  8039ae:	89 45 f4             	mov    %eax,-0xc(%ebp)
  if (ret < 0)
  8039b1:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8039b5:	79 07                	jns    8039be <ipc_broadcast+0x7e>
    return E_MB_OPER_FAILED;
  8039b7:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  8039bc:	eb 05                	jmp    8039c3 <ipc_broadcast+0x83>

  return 0;
  8039be:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8039c3:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8039c6:	c9                   	leave  
  8039c7:	c3                   	ret    

008039c8 <ipc_create_mailbox>:

/******************************************************************************/
int ipc_create_mailbox(char *mailboxName)
{
  8039c8:	55                   	push   %ebp
  8039c9:	89 e5                	mov    %esp,%ebp
  8039cb:	83 ec 18             	sub    $0x18,%esp
  int ret;

  /* 1. If env list of handles is full, print error and fail. */
  if (LIST_SIZE(&(myEnv->mailboxHandles.mailbox_handles_list)) == MB_MAX_HANDLES)
  8039ce:	a1 20 50 80 00       	mov    0x805020,%eax
  8039d3:	8b 80 60 11 00 00    	mov    0x1160(%eax),%eax
  8039d9:	83 f8 20             	cmp    $0x20,%eax
  8039dc:	75 22                	jne    803a00 <ipc_create_mailbox+0x38>
  {
    cprintf_colored(TEXT_ERROR_CLR, "[%d] run out of mailbox handles! can't create more\n", myEnv->env_id);
  8039de:	a1 20 50 80 00       	mov    0x805020,%eax
  8039e3:	8b 40 08             	mov    0x8(%eax),%eax
  8039e6:	83 ec 04             	sub    $0x4,%esp
  8039e9:	50                   	push   %eax
  8039ea:	68 04 49 80 00       	push   $0x804904
  8039ef:	6a 7c                	push   $0x7c
  8039f1:	e8 03 d6 ff ff       	call   800ff9 <cprintf_colored>
  8039f6:	83 c4 10             	add    $0x10,%esp
    return E_MB_OPER_FAILED;
  8039f9:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  8039fe:	eb 21                	jmp    803a21 <ipc_create_mailbox+0x59>
  }

  /* 2. Call sys_ipc_create_mailbox(). */
  ret = sys_ipc_create_mailbox(mailboxName);
  803a00:	83 ec 0c             	sub    $0xc,%esp
  803a03:	ff 75 08             	pushl  0x8(%ebp)
  803a06:	e8 4a 01 00 00       	call   803b55 <sys_ipc_create_mailbox>
  803a0b:	83 c4 10             	add    $0x10,%esp
  803a0e:	89 45 f4             	mov    %eax,-0xc(%ebp)

  /* 3. Negative -> failure; otherwise ret IS the mailbox handle. */
  if (ret < 0)
  803a11:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  803a15:	79 07                	jns    803a1e <ipc_create_mailbox+0x56>
    return E_MB_OPER_FAILED;
  803a17:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  803a1c:	eb 03                	jmp    803a21 <ipc_create_mailbox+0x59>
  return ret;
  803a1e:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  803a21:	c9                   	leave  
  803a22:	c3                   	ret    

00803a23 <ipc_delete_mailbox>:

int ipc_delete_mailbox(uint32 mailboxHandle)
{
  803a23:	55                   	push   %ebp
  803a24:	89 e5                	mov    %esp,%ebp
  803a26:	83 ec 18             	sub    $0x18,%esp
  int ret = sys_ipc_delete_mailbox(mailboxHandle);
  803a29:	83 ec 0c             	sub    $0xc,%esp
  803a2c:	ff 75 08             	pushl  0x8(%ebp)
  803a2f:	e8 42 01 00 00       	call   803b76 <sys_ipc_delete_mailbox>
  803a34:	83 c4 10             	add    $0x10,%esp
  803a37:	89 45 f4             	mov    %eax,-0xc(%ebp)

  if (ret < 0)
  803a3a:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  803a3e:	79 07                	jns    803a47 <ipc_delete_mailbox+0x24>
    return E_MB_OPER_FAILED;
  803a40:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  803a45:	eb 05                	jmp    803a4c <ipc_delete_mailbox+0x29>
  return 0;
  803a47:	b8 00 00 00 00       	mov    $0x0,%eax
}
  803a4c:	c9                   	leave  
  803a4d:	c3                   	ret    

00803a4e <ipc_connect>:

int ipc_connect(uint32 ownerID, char *mailboxName, uint8 connectType)
{
  803a4e:	55                   	push   %ebp
  803a4f:	89 e5                	mov    %esp,%ebp
  803a51:	83 ec 28             	sub    $0x28,%esp
  803a54:	8b 45 10             	mov    0x10(%ebp),%eax
  803a57:	88 45 e4             	mov    %al,-0x1c(%ebp)
  int ret;

  /* 1. The owner cannot connect to its own mailbox. */
  if (connectType == MB_OWNER)
  803a5a:	80 7d e4 01          	cmpb   $0x1,-0x1c(%ebp)
  803a5e:	75 22                	jne    803a82 <ipc_connect+0x34>
  {
    cprintf_colored(TEXT_ERROR_CLR, "[%d] is already the owner of %s mailbox! can't connect to it\n", myEnv->env_id, mailboxName);
  803a60:	a1 20 50 80 00       	mov    0x805020,%eax
  803a65:	8b 40 08             	mov    0x8(%eax),%eax
  803a68:	ff 75 0c             	pushl  0xc(%ebp)
  803a6b:	50                   	push   %eax
  803a6c:	68 38 49 80 00       	push   $0x804938
  803a71:	6a 7c                	push   $0x7c
  803a73:	e8 81 d5 ff ff       	call   800ff9 <cprintf_colored>
  803a78:	83 c4 10             	add    $0x10,%esp
    return E_MB_OPER_FAILED;
  803a7b:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  803a80:	eb 5b                	jmp    803add <ipc_connect+0x8f>
  }

  /* 2. If env list of handles is full, print error and fail. */
  if (LIST_SIZE(&(myEnv->mailboxHandles.mailbox_handles_list)) == MB_MAX_HANDLES)
  803a82:	a1 20 50 80 00       	mov    0x805020,%eax
  803a87:	8b 80 60 11 00 00    	mov    0x1160(%eax),%eax
  803a8d:	83 f8 20             	cmp    $0x20,%eax
  803a90:	75 22                	jne    803ab4 <ipc_connect+0x66>
  {
    cprintf_colored(TEXT_ERROR_CLR, "[%d] run out of mailbox handles! can't connect more\n", myEnv->env_id);
  803a92:	a1 20 50 80 00       	mov    0x805020,%eax
  803a97:	8b 40 08             	mov    0x8(%eax),%eax
  803a9a:	83 ec 04             	sub    $0x4,%esp
  803a9d:	50                   	push   %eax
  803a9e:	68 78 49 80 00       	push   $0x804978
  803aa3:	6a 7c                	push   $0x7c
  803aa5:	e8 4f d5 ff ff       	call   800ff9 <cprintf_colored>
  803aaa:	83 c4 10             	add    $0x10,%esp
    return E_MB_OPER_FAILED;
  803aad:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  803ab2:	eb 29                	jmp    803add <ipc_connect+0x8f>
  }

  /* 3. Call sys_ipc_connect(). */
  ret = sys_ipc_connect(ownerID, mailboxName, connectType);
  803ab4:	0f b6 45 e4          	movzbl -0x1c(%ebp),%eax
  803ab8:	83 ec 04             	sub    $0x4,%esp
  803abb:	50                   	push   %eax
  803abc:	ff 75 0c             	pushl  0xc(%ebp)
  803abf:	ff 75 08             	pushl  0x8(%ebp)
  803ac2:	e8 43 00 00 00       	call   803b0a <sys_ipc_connect>
  803ac7:	83 c4 10             	add    $0x10,%esp
  803aca:	89 45 f4             	mov    %eax,-0xc(%ebp)

  /* 4. Negative -> failure; otherwise ret IS the mailbox handle. */
  if (ret < 0)
  803acd:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  803ad1:	79 07                	jns    803ada <ipc_connect+0x8c>
    return E_MB_OPER_FAILED;
  803ad3:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  803ad8:	eb 03                	jmp    803add <ipc_connect+0x8f>
  return ret;
  803ada:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  803add:	c9                   	leave  
  803ade:	c3                   	ret    

00803adf <ipc_disconnect>:

int ipc_disconnect(uint32 mailboxHandle)
{
  803adf:	55                   	push   %ebp
  803ae0:	89 e5                	mov    %esp,%ebp
  803ae2:	83 ec 18             	sub    $0x18,%esp
  int ret = sys_ipc_disconnect(mailboxHandle);
  803ae5:	83 ec 0c             	sub    $0xc,%esp
  803ae8:	ff 75 08             	pushl  0x8(%ebp)
  803aeb:	e8 45 00 00 00       	call   803b35 <sys_ipc_disconnect>
  803af0:	83 c4 10             	add    $0x10,%esp
  803af3:	89 45 f4             	mov    %eax,-0xc(%ebp)

  if (ret < 0)
  803af6:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  803afa:	79 07                	jns    803b03 <ipc_disconnect+0x24>
    return E_MB_OPER_FAILED;
  803afc:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  803b01:	eb 05                	jmp    803b08 <ipc_disconnect+0x29>
  return 0;
  803b03:	b8 00 00 00 00       	mov    $0x0,%eax
}
  803b08:	c9                   	leave  
  803b09:	c3                   	ret    

00803b0a <sys_ipc_connect>:

/***********************/
/*User IPC System Calls*/
/***********************/
int sys_ipc_connect(uint32 ownerID, char *mailboxName, uint8 type)
{
  803b0a:	55                   	push   %ebp
  803b0b:	89 e5                	mov    %esp,%ebp
  803b0d:	83 ec 18             	sub    $0x18,%esp
  803b10:	8b 45 10             	mov    0x10(%ebp),%eax
  803b13:	88 45 f4             	mov    %al,-0xc(%ebp)
  return syscall(SYS_ipc_connect, ownerID, (uint32)mailboxName, (uint32)type, 0, 0);
  803b16:	0f b6 55 f4          	movzbl -0xc(%ebp),%edx
  803b1a:	8b 45 0c             	mov    0xc(%ebp),%eax
  803b1d:	83 ec 08             	sub    $0x8,%esp
  803b20:	6a 00                	push   $0x0
  803b22:	6a 00                	push   $0x0
  803b24:	52                   	push   %edx
  803b25:	50                   	push   %eax
  803b26:	ff 75 08             	pushl  0x8(%ebp)
  803b29:	6a 2c                	push   $0x2c
  803b2b:	e8 fa eb ff ff       	call   80272a <syscall>
  803b30:	83 c4 20             	add    $0x20,%esp
}
  803b33:	c9                   	leave  
  803b34:	c3                   	ret    

00803b35 <sys_ipc_disconnect>:
int sys_ipc_disconnect(uint32 mailboxHandle)
{
  803b35:	55                   	push   %ebp
  803b36:	89 e5                	mov    %esp,%ebp
  803b38:	83 ec 08             	sub    $0x8,%esp
  return syscall(SYS_ipc_disconnect, mailboxHandle, 0, 0, 0, 0);
  803b3b:	83 ec 08             	sub    $0x8,%esp
  803b3e:	6a 00                	push   $0x0
  803b40:	6a 00                	push   $0x0
  803b42:	6a 00                	push   $0x0
  803b44:	6a 00                	push   $0x0
  803b46:	ff 75 08             	pushl  0x8(%ebp)
  803b49:	6a 2d                	push   $0x2d
  803b4b:	e8 da eb ff ff       	call   80272a <syscall>
  803b50:	83 c4 20             	add    $0x20,%esp
}
  803b53:	c9                   	leave  
  803b54:	c3                   	ret    

00803b55 <sys_ipc_create_mailbox>:
int sys_ipc_create_mailbox(char *mailboxName)
{
  803b55:	55                   	push   %ebp
  803b56:	89 e5                	mov    %esp,%ebp
  803b58:	83 ec 08             	sub    $0x8,%esp
  return syscall(SYS_ipc_create_mailbox, (uint32)mailboxName, 0, 0, 0, 0);
  803b5b:	8b 45 08             	mov    0x8(%ebp),%eax
  803b5e:	83 ec 08             	sub    $0x8,%esp
  803b61:	6a 00                	push   $0x0
  803b63:	6a 00                	push   $0x0
  803b65:	6a 00                	push   $0x0
  803b67:	6a 00                	push   $0x0
  803b69:	50                   	push   %eax
  803b6a:	6a 2e                	push   $0x2e
  803b6c:	e8 b9 eb ff ff       	call   80272a <syscall>
  803b71:	83 c4 20             	add    $0x20,%esp
}
  803b74:	c9                   	leave  
  803b75:	c3                   	ret    

00803b76 <sys_ipc_delete_mailbox>:
int sys_ipc_delete_mailbox(uint32 mailboxHandle)
{
  803b76:	55                   	push   %ebp
  803b77:	89 e5                	mov    %esp,%ebp
  803b79:	83 ec 08             	sub    $0x8,%esp
  return syscall(SYS_ipc_delete_mailbox, mailboxHandle, 0, 0, 0, 0);
  803b7c:	83 ec 08             	sub    $0x8,%esp
  803b7f:	6a 00                	push   $0x0
  803b81:	6a 00                	push   $0x0
  803b83:	6a 00                	push   $0x0
  803b85:	6a 00                	push   $0x0
  803b87:	ff 75 08             	pushl  0x8(%ebp)
  803b8a:	6a 2f                	push   $0x2f
  803b8c:	e8 99 eb ff ff       	call   80272a <syscall>
  803b91:	83 c4 20             	add    $0x20,%esp
}
  803b94:	c9                   	leave  
  803b95:	c3                   	ret    

00803b96 <sys_ipc_send>:
int sys_ipc_send(uint32 destMailboxHandle, struct Message *msg)
{
  803b96:	55                   	push   %ebp
  803b97:	89 e5                	mov    %esp,%ebp
  803b99:	83 ec 08             	sub    $0x8,%esp
  return syscall(SYS_ipc_send, destMailboxHandle, (uint32)msg, 0, 0, 0);
  803b9c:	8b 45 0c             	mov    0xc(%ebp),%eax
  803b9f:	83 ec 08             	sub    $0x8,%esp
  803ba2:	6a 00                	push   $0x0
  803ba4:	6a 00                	push   $0x0
  803ba6:	6a 00                	push   $0x0
  803ba8:	50                   	push   %eax
  803ba9:	ff 75 08             	pushl  0x8(%ebp)
  803bac:	6a 30                	push   $0x30
  803bae:	e8 77 eb ff ff       	call   80272a <syscall>
  803bb3:	83 c4 20             	add    $0x20,%esp
}
  803bb6:	c9                   	leave  
  803bb7:	c3                   	ret    

00803bb8 <sys_ipc_receive>:
int sys_ipc_receive(uint32 srcMailboxHandle, struct Message *msg)
{
  803bb8:	55                   	push   %ebp
  803bb9:	89 e5                	mov    %esp,%ebp
  803bbb:	83 ec 08             	sub    $0x8,%esp
  return syscall(SYS_ipc_receive, srcMailboxHandle, (uint32)msg, 0, 0, 0);
  803bbe:	8b 45 0c             	mov    0xc(%ebp),%eax
  803bc1:	83 ec 08             	sub    $0x8,%esp
  803bc4:	6a 00                	push   $0x0
  803bc6:	6a 00                	push   $0x0
  803bc8:	6a 00                	push   $0x0
  803bca:	50                   	push   %eax
  803bcb:	ff 75 08             	pushl  0x8(%ebp)
  803bce:	6a 31                	push   $0x31
  803bd0:	e8 55 eb ff ff       	call   80272a <syscall>
  803bd5:	83 c4 20             	add    $0x20,%esp
}
  803bd8:	c9                   	leave  
  803bd9:	c3                   	ret    

00803bda <sys_ipc_broadcast>:
int sys_ipc_broadcast(uint32 destMailboxHandle, struct Message *msg)
{
  803bda:	55                   	push   %ebp
  803bdb:	89 e5                	mov    %esp,%ebp
  803bdd:	83 ec 08             	sub    $0x8,%esp
  return syscall(SYS_ipc_broadcast, destMailboxHandle, (uint32)msg, 0, 0, 0);
  803be0:	8b 45 0c             	mov    0xc(%ebp),%eax
  803be3:	83 ec 08             	sub    $0x8,%esp
  803be6:	6a 00                	push   $0x0
  803be8:	6a 00                	push   $0x0
  803bea:	6a 00                	push   $0x0
  803bec:	50                   	push   %eax
  803bed:	ff 75 08             	pushl  0x8(%ebp)
  803bf0:	6a 32                	push   $0x32
  803bf2:	e8 33 eb ff ff       	call   80272a <syscall>
  803bf7:	83 c4 20             	add    $0x20,%esp
}
  803bfa:	c9                   	leave  
  803bfb:	c3                   	ret    

00803bfc <__divdi3>:
  803bfc:	55                   	push   %ebp
  803bfd:	57                   	push   %edi
  803bfe:	56                   	push   %esi
  803bff:	53                   	push   %ebx
  803c00:	83 ec 1c             	sub    $0x1c,%esp
  803c03:	8b 44 24 30          	mov    0x30(%esp),%eax
  803c07:	8b 54 24 34          	mov    0x34(%esp),%edx
  803c0b:	8b 74 24 38          	mov    0x38(%esp),%esi
  803c0f:	8b 7c 24 3c          	mov    0x3c(%esp),%edi
  803c13:	89 f9                	mov    %edi,%ecx
  803c15:	85 d2                	test   %edx,%edx
  803c17:	0f 88 bb 00 00 00    	js     803cd8 <__divdi3+0xdc>
  803c1d:	31 ed                	xor    %ebp,%ebp
  803c1f:	85 c9                	test   %ecx,%ecx
  803c21:	0f 88 99 00 00 00    	js     803cc0 <__divdi3+0xc4>
  803c27:	89 34 24             	mov    %esi,(%esp)
  803c2a:	89 7c 24 04          	mov    %edi,0x4(%esp)
  803c2e:	89 44 24 0c          	mov    %eax,0xc(%esp)
  803c32:	89 d3                	mov    %edx,%ebx
  803c34:	8b 34 24             	mov    (%esp),%esi
  803c37:	8b 7c 24 04          	mov    0x4(%esp),%edi
  803c3b:	89 74 24 08          	mov    %esi,0x8(%esp)
  803c3f:	8b 34 24             	mov    (%esp),%esi
  803c42:	89 c1                	mov    %eax,%ecx
  803c44:	85 ff                	test   %edi,%edi
  803c46:	75 10                	jne    803c58 <__divdi3+0x5c>
  803c48:	8b 7c 24 08          	mov    0x8(%esp),%edi
  803c4c:	39 d7                	cmp    %edx,%edi
  803c4e:	76 4c                	jbe    803c9c <__divdi3+0xa0>
  803c50:	f7 f7                	div    %edi
  803c52:	89 c1                	mov    %eax,%ecx
  803c54:	31 f6                	xor    %esi,%esi
  803c56:	eb 08                	jmp    803c60 <__divdi3+0x64>
  803c58:	39 d7                	cmp    %edx,%edi
  803c5a:	76 1c                	jbe    803c78 <__divdi3+0x7c>
  803c5c:	31 f6                	xor    %esi,%esi
  803c5e:	31 c9                	xor    %ecx,%ecx
  803c60:	89 c8                	mov    %ecx,%eax
  803c62:	89 f2                	mov    %esi,%edx
  803c64:	85 ed                	test   %ebp,%ebp
  803c66:	74 07                	je     803c6f <__divdi3+0x73>
  803c68:	f7 d8                	neg    %eax
  803c6a:	83 d2 00             	adc    $0x0,%edx
  803c6d:	f7 da                	neg    %edx
  803c6f:	83 c4 1c             	add    $0x1c,%esp
  803c72:	5b                   	pop    %ebx
  803c73:	5e                   	pop    %esi
  803c74:	5f                   	pop    %edi
  803c75:	5d                   	pop    %ebp
  803c76:	c3                   	ret    
  803c77:	90                   	nop
  803c78:	0f bd f7             	bsr    %edi,%esi
  803c7b:	83 f6 1f             	xor    $0x1f,%esi
  803c7e:	75 6c                	jne    803cec <__divdi3+0xf0>
  803c80:	39 d7                	cmp    %edx,%edi
  803c82:	72 0e                	jb     803c92 <__divdi3+0x96>
  803c84:	8b 7c 24 0c          	mov    0xc(%esp),%edi
  803c88:	39 7c 24 08          	cmp    %edi,0x8(%esp)
  803c8c:	0f 87 ca 00 00 00    	ja     803d5c <__divdi3+0x160>
  803c92:	b9 01 00 00 00       	mov    $0x1,%ecx
  803c97:	eb c7                	jmp    803c60 <__divdi3+0x64>
  803c99:	8d 76 00             	lea    0x0(%esi),%esi
  803c9c:	85 f6                	test   %esi,%esi
  803c9e:	75 0b                	jne    803cab <__divdi3+0xaf>
  803ca0:	b8 01 00 00 00       	mov    $0x1,%eax
  803ca5:	31 d2                	xor    %edx,%edx
  803ca7:	f7 f6                	div    %esi
  803ca9:	89 c6                	mov    %eax,%esi
  803cab:	31 d2                	xor    %edx,%edx
  803cad:	89 d8                	mov    %ebx,%eax
  803caf:	f7 f6                	div    %esi
  803cb1:	89 c7                	mov    %eax,%edi
  803cb3:	89 c8                	mov    %ecx,%eax
  803cb5:	f7 f6                	div    %esi
  803cb7:	89 c1                	mov    %eax,%ecx
  803cb9:	89 fe                	mov    %edi,%esi
  803cbb:	eb a3                	jmp    803c60 <__divdi3+0x64>
  803cbd:	8d 76 00             	lea    0x0(%esi),%esi
  803cc0:	f7 d5                	not    %ebp
  803cc2:	f7 de                	neg    %esi
  803cc4:	83 d7 00             	adc    $0x0,%edi
  803cc7:	f7 df                	neg    %edi
  803cc9:	89 34 24             	mov    %esi,(%esp)
  803ccc:	89 7c 24 04          	mov    %edi,0x4(%esp)
  803cd0:	e9 59 ff ff ff       	jmp    803c2e <__divdi3+0x32>
  803cd5:	8d 76 00             	lea    0x0(%esi),%esi
  803cd8:	f7 d8                	neg    %eax
  803cda:	83 d2 00             	adc    $0x0,%edx
  803cdd:	f7 da                	neg    %edx
  803cdf:	bd ff ff ff ff       	mov    $0xffffffff,%ebp
  803ce4:	e9 36 ff ff ff       	jmp    803c1f <__divdi3+0x23>
  803ce9:	8d 76 00             	lea    0x0(%esi),%esi
  803cec:	b8 20 00 00 00       	mov    $0x20,%eax
  803cf1:	29 f0                	sub    %esi,%eax
  803cf3:	89 f1                	mov    %esi,%ecx
  803cf5:	d3 e7                	shl    %cl,%edi
  803cf7:	8b 54 24 08          	mov    0x8(%esp),%edx
  803cfb:	88 c1                	mov    %al,%cl
  803cfd:	d3 ea                	shr    %cl,%edx
  803cff:	89 d1                	mov    %edx,%ecx
  803d01:	09 f9                	or     %edi,%ecx
  803d03:	89 0c 24             	mov    %ecx,(%esp)
  803d06:	8b 54 24 08          	mov    0x8(%esp),%edx
  803d0a:	89 f1                	mov    %esi,%ecx
  803d0c:	d3 e2                	shl    %cl,%edx
  803d0e:	89 54 24 08          	mov    %edx,0x8(%esp)
  803d12:	89 df                	mov    %ebx,%edi
  803d14:	88 c1                	mov    %al,%cl
  803d16:	d3 ef                	shr    %cl,%edi
  803d18:	89 f1                	mov    %esi,%ecx
  803d1a:	d3 e3                	shl    %cl,%ebx
  803d1c:	8b 54 24 0c          	mov    0xc(%esp),%edx
  803d20:	88 c1                	mov    %al,%cl
  803d22:	d3 ea                	shr    %cl,%edx
  803d24:	09 d3                	or     %edx,%ebx
  803d26:	89 d8                	mov    %ebx,%eax
  803d28:	89 fa                	mov    %edi,%edx
  803d2a:	f7 34 24             	divl   (%esp)
  803d2d:	89 d1                	mov    %edx,%ecx
  803d2f:	89 c3                	mov    %eax,%ebx
  803d31:	f7 64 24 08          	mull   0x8(%esp)
  803d35:	39 d1                	cmp    %edx,%ecx
  803d37:	72 17                	jb     803d50 <__divdi3+0x154>
  803d39:	74 09                	je     803d44 <__divdi3+0x148>
  803d3b:	89 d9                	mov    %ebx,%ecx
  803d3d:	31 f6                	xor    %esi,%esi
  803d3f:	e9 1c ff ff ff       	jmp    803c60 <__divdi3+0x64>
  803d44:	8b 54 24 0c          	mov    0xc(%esp),%edx
  803d48:	89 f1                	mov    %esi,%ecx
  803d4a:	d3 e2                	shl    %cl,%edx
  803d4c:	39 c2                	cmp    %eax,%edx
  803d4e:	73 eb                	jae    803d3b <__divdi3+0x13f>
  803d50:	8d 4b ff             	lea    -0x1(%ebx),%ecx
  803d53:	31 f6                	xor    %esi,%esi
  803d55:	e9 06 ff ff ff       	jmp    803c60 <__divdi3+0x64>
  803d5a:	66 90                	xchg   %ax,%ax
  803d5c:	31 c9                	xor    %ecx,%ecx
  803d5e:	e9 fd fe ff ff       	jmp    803c60 <__divdi3+0x64>
  803d63:	90                   	nop

00803d64 <__udivdi3>:
  803d64:	55                   	push   %ebp
  803d65:	57                   	push   %edi
  803d66:	56                   	push   %esi
  803d67:	53                   	push   %ebx
  803d68:	83 ec 1c             	sub    $0x1c,%esp
  803d6b:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  803d6f:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  803d73:	8b 7c 24 38          	mov    0x38(%esp),%edi
  803d77:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  803d7b:	89 ca                	mov    %ecx,%edx
  803d7d:	89 f8                	mov    %edi,%eax
  803d7f:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  803d83:	85 f6                	test   %esi,%esi
  803d85:	75 2d                	jne    803db4 <__udivdi3+0x50>
  803d87:	39 cf                	cmp    %ecx,%edi
  803d89:	77 65                	ja     803df0 <__udivdi3+0x8c>
  803d8b:	89 fd                	mov    %edi,%ebp
  803d8d:	85 ff                	test   %edi,%edi
  803d8f:	75 0b                	jne    803d9c <__udivdi3+0x38>
  803d91:	b8 01 00 00 00       	mov    $0x1,%eax
  803d96:	31 d2                	xor    %edx,%edx
  803d98:	f7 f7                	div    %edi
  803d9a:	89 c5                	mov    %eax,%ebp
  803d9c:	31 d2                	xor    %edx,%edx
  803d9e:	89 c8                	mov    %ecx,%eax
  803da0:	f7 f5                	div    %ebp
  803da2:	89 c1                	mov    %eax,%ecx
  803da4:	89 d8                	mov    %ebx,%eax
  803da6:	f7 f5                	div    %ebp
  803da8:	89 cf                	mov    %ecx,%edi
  803daa:	89 fa                	mov    %edi,%edx
  803dac:	83 c4 1c             	add    $0x1c,%esp
  803daf:	5b                   	pop    %ebx
  803db0:	5e                   	pop    %esi
  803db1:	5f                   	pop    %edi
  803db2:	5d                   	pop    %ebp
  803db3:	c3                   	ret    
  803db4:	39 ce                	cmp    %ecx,%esi
  803db6:	77 28                	ja     803de0 <__udivdi3+0x7c>
  803db8:	0f bd fe             	bsr    %esi,%edi
  803dbb:	83 f7 1f             	xor    $0x1f,%edi
  803dbe:	75 40                	jne    803e00 <__udivdi3+0x9c>
  803dc0:	39 ce                	cmp    %ecx,%esi
  803dc2:	72 0a                	jb     803dce <__udivdi3+0x6a>
  803dc4:	3b 44 24 08          	cmp    0x8(%esp),%eax
  803dc8:	0f 87 9e 00 00 00    	ja     803e6c <__udivdi3+0x108>
  803dce:	b8 01 00 00 00       	mov    $0x1,%eax
  803dd3:	89 fa                	mov    %edi,%edx
  803dd5:	83 c4 1c             	add    $0x1c,%esp
  803dd8:	5b                   	pop    %ebx
  803dd9:	5e                   	pop    %esi
  803dda:	5f                   	pop    %edi
  803ddb:	5d                   	pop    %ebp
  803ddc:	c3                   	ret    
  803ddd:	8d 76 00             	lea    0x0(%esi),%esi
  803de0:	31 ff                	xor    %edi,%edi
  803de2:	31 c0                	xor    %eax,%eax
  803de4:	89 fa                	mov    %edi,%edx
  803de6:	83 c4 1c             	add    $0x1c,%esp
  803de9:	5b                   	pop    %ebx
  803dea:	5e                   	pop    %esi
  803deb:	5f                   	pop    %edi
  803dec:	5d                   	pop    %ebp
  803ded:	c3                   	ret    
  803dee:	66 90                	xchg   %ax,%ax
  803df0:	89 d8                	mov    %ebx,%eax
  803df2:	f7 f7                	div    %edi
  803df4:	31 ff                	xor    %edi,%edi
  803df6:	89 fa                	mov    %edi,%edx
  803df8:	83 c4 1c             	add    $0x1c,%esp
  803dfb:	5b                   	pop    %ebx
  803dfc:	5e                   	pop    %esi
  803dfd:	5f                   	pop    %edi
  803dfe:	5d                   	pop    %ebp
  803dff:	c3                   	ret    
  803e00:	bd 20 00 00 00       	mov    $0x20,%ebp
  803e05:	89 eb                	mov    %ebp,%ebx
  803e07:	29 fb                	sub    %edi,%ebx
  803e09:	89 f9                	mov    %edi,%ecx
  803e0b:	d3 e6                	shl    %cl,%esi
  803e0d:	89 c5                	mov    %eax,%ebp
  803e0f:	88 d9                	mov    %bl,%cl
  803e11:	d3 ed                	shr    %cl,%ebp
  803e13:	89 e9                	mov    %ebp,%ecx
  803e15:	09 f1                	or     %esi,%ecx
  803e17:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  803e1b:	89 f9                	mov    %edi,%ecx
  803e1d:	d3 e0                	shl    %cl,%eax
  803e1f:	89 c5                	mov    %eax,%ebp
  803e21:	89 d6                	mov    %edx,%esi
  803e23:	88 d9                	mov    %bl,%cl
  803e25:	d3 ee                	shr    %cl,%esi
  803e27:	89 f9                	mov    %edi,%ecx
  803e29:	d3 e2                	shl    %cl,%edx
  803e2b:	8b 44 24 08          	mov    0x8(%esp),%eax
  803e2f:	88 d9                	mov    %bl,%cl
  803e31:	d3 e8                	shr    %cl,%eax
  803e33:	09 c2                	or     %eax,%edx
  803e35:	89 d0                	mov    %edx,%eax
  803e37:	89 f2                	mov    %esi,%edx
  803e39:	f7 74 24 0c          	divl   0xc(%esp)
  803e3d:	89 d6                	mov    %edx,%esi
  803e3f:	89 c3                	mov    %eax,%ebx
  803e41:	f7 e5                	mul    %ebp
  803e43:	39 d6                	cmp    %edx,%esi
  803e45:	72 19                	jb     803e60 <__udivdi3+0xfc>
  803e47:	74 0b                	je     803e54 <__udivdi3+0xf0>
  803e49:	89 d8                	mov    %ebx,%eax
  803e4b:	31 ff                	xor    %edi,%edi
  803e4d:	e9 58 ff ff ff       	jmp    803daa <__udivdi3+0x46>
  803e52:	66 90                	xchg   %ax,%ax
  803e54:	8b 54 24 08          	mov    0x8(%esp),%edx
  803e58:	89 f9                	mov    %edi,%ecx
  803e5a:	d3 e2                	shl    %cl,%edx
  803e5c:	39 c2                	cmp    %eax,%edx
  803e5e:	73 e9                	jae    803e49 <__udivdi3+0xe5>
  803e60:	8d 43 ff             	lea    -0x1(%ebx),%eax
  803e63:	31 ff                	xor    %edi,%edi
  803e65:	e9 40 ff ff ff       	jmp    803daa <__udivdi3+0x46>
  803e6a:	66 90                	xchg   %ax,%ax
  803e6c:	31 c0                	xor    %eax,%eax
  803e6e:	e9 37 ff ff ff       	jmp    803daa <__udivdi3+0x46>
  803e73:	90                   	nop

00803e74 <__umoddi3>:
  803e74:	55                   	push   %ebp
  803e75:	57                   	push   %edi
  803e76:	56                   	push   %esi
  803e77:	53                   	push   %ebx
  803e78:	83 ec 1c             	sub    $0x1c,%esp
  803e7b:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  803e7f:	8b 74 24 34          	mov    0x34(%esp),%esi
  803e83:	8b 7c 24 38          	mov    0x38(%esp),%edi
  803e87:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  803e8b:	89 44 24 0c          	mov    %eax,0xc(%esp)
  803e8f:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  803e93:	89 f3                	mov    %esi,%ebx
  803e95:	89 fa                	mov    %edi,%edx
  803e97:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  803e9b:	89 34 24             	mov    %esi,(%esp)
  803e9e:	85 c0                	test   %eax,%eax
  803ea0:	75 1a                	jne    803ebc <__umoddi3+0x48>
  803ea2:	39 f7                	cmp    %esi,%edi
  803ea4:	0f 86 a2 00 00 00    	jbe    803f4c <__umoddi3+0xd8>
  803eaa:	89 c8                	mov    %ecx,%eax
  803eac:	89 f2                	mov    %esi,%edx
  803eae:	f7 f7                	div    %edi
  803eb0:	89 d0                	mov    %edx,%eax
  803eb2:	31 d2                	xor    %edx,%edx
  803eb4:	83 c4 1c             	add    $0x1c,%esp
  803eb7:	5b                   	pop    %ebx
  803eb8:	5e                   	pop    %esi
  803eb9:	5f                   	pop    %edi
  803eba:	5d                   	pop    %ebp
  803ebb:	c3                   	ret    
  803ebc:	39 f0                	cmp    %esi,%eax
  803ebe:	0f 87 ac 00 00 00    	ja     803f70 <__umoddi3+0xfc>
  803ec4:	0f bd e8             	bsr    %eax,%ebp
  803ec7:	83 f5 1f             	xor    $0x1f,%ebp
  803eca:	0f 84 ac 00 00 00    	je     803f7c <__umoddi3+0x108>
  803ed0:	bf 20 00 00 00       	mov    $0x20,%edi
  803ed5:	29 ef                	sub    %ebp,%edi
  803ed7:	89 fe                	mov    %edi,%esi
  803ed9:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  803edd:	89 e9                	mov    %ebp,%ecx
  803edf:	d3 e0                	shl    %cl,%eax
  803ee1:	89 d7                	mov    %edx,%edi
  803ee3:	89 f1                	mov    %esi,%ecx
  803ee5:	d3 ef                	shr    %cl,%edi
  803ee7:	09 c7                	or     %eax,%edi
  803ee9:	89 e9                	mov    %ebp,%ecx
  803eeb:	d3 e2                	shl    %cl,%edx
  803eed:	89 14 24             	mov    %edx,(%esp)
  803ef0:	89 d8                	mov    %ebx,%eax
  803ef2:	d3 e0                	shl    %cl,%eax
  803ef4:	89 c2                	mov    %eax,%edx
  803ef6:	8b 44 24 08          	mov    0x8(%esp),%eax
  803efa:	d3 e0                	shl    %cl,%eax
  803efc:	89 44 24 04          	mov    %eax,0x4(%esp)
  803f00:	8b 44 24 08          	mov    0x8(%esp),%eax
  803f04:	89 f1                	mov    %esi,%ecx
  803f06:	d3 e8                	shr    %cl,%eax
  803f08:	09 d0                	or     %edx,%eax
  803f0a:	d3 eb                	shr    %cl,%ebx
  803f0c:	89 da                	mov    %ebx,%edx
  803f0e:	f7 f7                	div    %edi
  803f10:	89 d3                	mov    %edx,%ebx
  803f12:	f7 24 24             	mull   (%esp)
  803f15:	89 c6                	mov    %eax,%esi
  803f17:	89 d1                	mov    %edx,%ecx
  803f19:	39 d3                	cmp    %edx,%ebx
  803f1b:	0f 82 87 00 00 00    	jb     803fa8 <__umoddi3+0x134>
  803f21:	0f 84 91 00 00 00    	je     803fb8 <__umoddi3+0x144>
  803f27:	8b 54 24 04          	mov    0x4(%esp),%edx
  803f2b:	29 f2                	sub    %esi,%edx
  803f2d:	19 cb                	sbb    %ecx,%ebx
  803f2f:	89 d8                	mov    %ebx,%eax
  803f31:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  803f35:	d3 e0                	shl    %cl,%eax
  803f37:	89 e9                	mov    %ebp,%ecx
  803f39:	d3 ea                	shr    %cl,%edx
  803f3b:	09 d0                	or     %edx,%eax
  803f3d:	89 e9                	mov    %ebp,%ecx
  803f3f:	d3 eb                	shr    %cl,%ebx
  803f41:	89 da                	mov    %ebx,%edx
  803f43:	83 c4 1c             	add    $0x1c,%esp
  803f46:	5b                   	pop    %ebx
  803f47:	5e                   	pop    %esi
  803f48:	5f                   	pop    %edi
  803f49:	5d                   	pop    %ebp
  803f4a:	c3                   	ret    
  803f4b:	90                   	nop
  803f4c:	89 fd                	mov    %edi,%ebp
  803f4e:	85 ff                	test   %edi,%edi
  803f50:	75 0b                	jne    803f5d <__umoddi3+0xe9>
  803f52:	b8 01 00 00 00       	mov    $0x1,%eax
  803f57:	31 d2                	xor    %edx,%edx
  803f59:	f7 f7                	div    %edi
  803f5b:	89 c5                	mov    %eax,%ebp
  803f5d:	89 f0                	mov    %esi,%eax
  803f5f:	31 d2                	xor    %edx,%edx
  803f61:	f7 f5                	div    %ebp
  803f63:	89 c8                	mov    %ecx,%eax
  803f65:	f7 f5                	div    %ebp
  803f67:	89 d0                	mov    %edx,%eax
  803f69:	e9 44 ff ff ff       	jmp    803eb2 <__umoddi3+0x3e>
  803f6e:	66 90                	xchg   %ax,%ax
  803f70:	89 c8                	mov    %ecx,%eax
  803f72:	89 f2                	mov    %esi,%edx
  803f74:	83 c4 1c             	add    $0x1c,%esp
  803f77:	5b                   	pop    %ebx
  803f78:	5e                   	pop    %esi
  803f79:	5f                   	pop    %edi
  803f7a:	5d                   	pop    %ebp
  803f7b:	c3                   	ret    
  803f7c:	3b 04 24             	cmp    (%esp),%eax
  803f7f:	72 06                	jb     803f87 <__umoddi3+0x113>
  803f81:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  803f85:	77 0f                	ja     803f96 <__umoddi3+0x122>
  803f87:	89 f2                	mov    %esi,%edx
  803f89:	29 f9                	sub    %edi,%ecx
  803f8b:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  803f8f:	89 14 24             	mov    %edx,(%esp)
  803f92:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  803f96:	8b 44 24 04          	mov    0x4(%esp),%eax
  803f9a:	8b 14 24             	mov    (%esp),%edx
  803f9d:	83 c4 1c             	add    $0x1c,%esp
  803fa0:	5b                   	pop    %ebx
  803fa1:	5e                   	pop    %esi
  803fa2:	5f                   	pop    %edi
  803fa3:	5d                   	pop    %ebp
  803fa4:	c3                   	ret    
  803fa5:	8d 76 00             	lea    0x0(%esi),%esi
  803fa8:	2b 04 24             	sub    (%esp),%eax
  803fab:	19 fa                	sbb    %edi,%edx
  803fad:	89 d1                	mov    %edx,%ecx
  803faf:	89 c6                	mov    %eax,%esi
  803fb1:	e9 71 ff ff ff       	jmp    803f27 <__umoddi3+0xb3>
  803fb6:	66 90                	xchg   %ax,%ax
  803fb8:	39 44 24 04          	cmp    %eax,0x4(%esp)
  803fbc:	72 ea                	jb     803fa8 <__umoddi3+0x134>
  803fbe:	89 d9                	mov    %ebx,%ecx
  803fc0:	e9 62 ff ff ff       	jmp    803f27 <__umoddi3+0xb3>
