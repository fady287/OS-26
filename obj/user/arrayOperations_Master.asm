
obj/user/arrayOperations_Master:     file format elf32-i386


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
  800031:	e8 8e 0b 00 00       	call   800bc4 <libmain>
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
  800163:	68 20 43 80 00       	push   $0x804320
  800168:	e8 a2 0f 00 00       	call   80110f <cprintf>
  80016d:	83 c4 10             	add    $0x10,%esp
		cprintf("%d, ",Elements[i]);
  800170:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800173:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80017a:	8b 45 08             	mov    0x8(%ebp),%eax
  80017d:	01 d0                	add    %edx,%eax
  80017f:	8b 00                	mov    (%eax),%eax
  800181:	83 ec 08             	sub    $0x8,%esp
  800184:	50                   	push   %eax
  800185:	68 22 43 80 00       	push   $0x804322
  80018a:	e8 80 0f 00 00       	call   80110f <cprintf>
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
  8001b3:	68 27 43 80 00       	push   $0x804327
  8001b8:	e8 52 0f 00 00       	call   80110f <cprintf>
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
uint32 CheckSorted(int *Elements, int NumOfElements);
void ArrayStats(int *Elements, int NumOfElements, int64 *mean, int64 *var);

void
_main(void)
{
  80021a:	55                   	push   %ebp
  80021b:	89 e5                	mov    %esp,%ebp
  80021d:	57                   	push   %edi
  80021e:	56                   	push   %esi
  80021f:	53                   	push   %ebx
  800220:	81 ec dc 01 00 00    	sub    $0x1dc,%esp
#elif CONC_PRIMITIVE == USE_USER_SEMAPHORE
	struct semaphore ready = create_semaphore("Ready", 0);
	struct semaphore finished = create_semaphore("Finished", 0);
	struct semaphore cons_mutex = create_semaphore("Console Mutex", 1);
#elif CONC_PRIMITIVE == USE_MAILBOX
	int readyHandle = ipc_create_mailbox("ready");
  800226:	83 ec 0c             	sub    $0xc,%esp
  800229:	68 2b 43 80 00       	push   $0x80432b
  80022e:	e8 e0 3a 00 00       	call   803d13 <ipc_create_mailbox>
  800233:	83 c4 10             	add    $0x10,%esp
  800236:	89 45 dc             	mov    %eax,-0x24(%ebp)
	assert(readyHandle >= 0);
  800239:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  80023d:	79 16                	jns    800255 <_main+0x3b>
  80023f:	68 31 43 80 00       	push   $0x804331
  800244:	68 42 43 80 00       	push   $0x804342
  800249:	6a 21                	push   $0x21
  80024b:	68 57 43 80 00       	push   $0x804357
  800250:	e8 ec 0b 00 00       	call   800e41 <_panic>
	int consMutexHandle = ipc_create_mailbox("cons_mutex");
  800255:	83 ec 0c             	sub    $0xc,%esp
  800258:	68 75 43 80 00       	push   $0x804375
  80025d:	e8 b1 3a 00 00       	call   803d13 <ipc_create_mailbox>
  800262:	83 c4 10             	add    $0x10,%esp
  800265:	89 45 d8             	mov    %eax,-0x28(%ebp)
	assert(consMutexHandle >= 0);
  800268:	83 7d d8 00          	cmpl   $0x0,-0x28(%ebp)
  80026c:	79 16                	jns    800284 <_main+0x6a>
  80026e:	68 80 43 80 00       	push   $0x804380
  800273:	68 42 43 80 00       	push   $0x804342
  800278:	6a 23                	push   $0x23
  80027a:	68 57 43 80 00       	push   $0x804357
  80027f:	e8 bd 0b 00 00       	call   800e41 <_panic>
	struct Message nullMsg; nullMsg.type = MSG_NULL;
  800284:	c6 85 f1 fe ff ff 02 	movb   $0x2,-0x10f(%ebp)
	nullMsg.senderID = myEnv->env_id;
  80028b:	a1 20 50 80 00       	mov    0x805020,%eax
  800290:	8b 40 08             	mov    0x8(%eax),%eax
  800293:	89 85 e9 fe ff ff    	mov    %eax,-0x117(%ebp)
	ret = ipc_send(consMutexHandle, &nullMsg);
  800299:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80029c:	83 ec 08             	sub    $0x8,%esp
  80029f:	8d 95 e9 fe ff ff    	lea    -0x117(%ebp),%edx
  8002a5:	52                   	push   %edx
  8002a6:	50                   	push   %eax
  8002a7:	e8 09 39 00 00       	call   803bb5 <ipc_send>
  8002ac:	83 c4 10             	add    $0x10,%esp
  8002af:	89 45 d4             	mov    %eax,-0x2c(%ebp)
	assert(ret == 0);
  8002b2:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  8002b6:	74 16                	je     8002ce <_main+0xb4>
  8002b8:	68 95 43 80 00       	push   $0x804395
  8002bd:	68 42 43 80 00       	push   $0x804342
  8002c2:	6a 27                	push   $0x27
  8002c4:	68 57 43 80 00       	push   $0x804357
  8002c9:	e8 73 0b 00 00       	call   800e41 <_panic>
#endif
	/*[2] RUN THE SLAVES PROGRAMS*/
	int numOfSlaveProgs = 3 ;
  8002ce:	c7 45 d0 03 00 00 00 	movl   $0x3,-0x30(%ebp)

	int32 envIdQuickSort = sys_create_env("slave_qs", (myEnv->page_WS_max_size),(myEnv->page_2nd_WS_size) ,(myEnv->percentage_of_WS_pages_to_be_removed));
  8002d5:	a1 20 50 80 00       	mov    0x805020,%eax
  8002da:	8b 88 88 05 00 00    	mov    0x588(%eax),%ecx
  8002e0:	a1 20 50 80 00       	mov    0x805020,%eax
  8002e5:	8b 90 b0 00 00 00    	mov    0xb0(%eax),%edx
  8002eb:	a1 20 50 80 00       	mov    0x805020,%eax
  8002f0:	8b 80 ac 00 00 00    	mov    0xac(%eax),%eax
  8002f6:	51                   	push   %ecx
  8002f7:	52                   	push   %edx
  8002f8:	50                   	push   %eax
  8002f9:	68 9e 43 80 00       	push   $0x80439e
  8002fe:	e8 eb 29 00 00       	call   802cee <sys_create_env>
  800303:	83 c4 10             	add    $0x10,%esp
  800306:	89 45 cc             	mov    %eax,-0x34(%ebp)
	int32 envIdMergeSort = sys_create_env("slave_ms", (myEnv->page_WS_max_size),(myEnv->page_2nd_WS_size), (myEnv->percentage_of_WS_pages_to_be_removed));
  800309:	a1 20 50 80 00       	mov    0x805020,%eax
  80030e:	8b 88 88 05 00 00    	mov    0x588(%eax),%ecx
  800314:	a1 20 50 80 00       	mov    0x805020,%eax
  800319:	8b 90 b0 00 00 00    	mov    0xb0(%eax),%edx
  80031f:	a1 20 50 80 00       	mov    0x805020,%eax
  800324:	8b 80 ac 00 00 00    	mov    0xac(%eax),%eax
  80032a:	51                   	push   %ecx
  80032b:	52                   	push   %edx
  80032c:	50                   	push   %eax
  80032d:	68 a7 43 80 00       	push   $0x8043a7
  800332:	e8 b7 29 00 00       	call   802cee <sys_create_env>
  800337:	83 c4 10             	add    $0x10,%esp
  80033a:	89 45 c8             	mov    %eax,-0x38(%ebp)
	int32 envIdStats = sys_create_env("slave_stats", (myEnv->page_WS_max_size), (myEnv->page_2nd_WS_size),(myEnv->percentage_of_WS_pages_to_be_removed));
  80033d:	a1 20 50 80 00       	mov    0x805020,%eax
  800342:	8b 88 88 05 00 00    	mov    0x588(%eax),%ecx
  800348:	a1 20 50 80 00       	mov    0x805020,%eax
  80034d:	8b 90 b0 00 00 00    	mov    0xb0(%eax),%edx
  800353:	a1 20 50 80 00       	mov    0x805020,%eax
  800358:	8b 80 ac 00 00 00    	mov    0xac(%eax),%eax
  80035e:	51                   	push   %ecx
  80035f:	52                   	push   %edx
  800360:	50                   	push   %eax
  800361:	68 b0 43 80 00       	push   $0x8043b0
  800366:	e8 83 29 00 00       	call   802cee <sys_create_env>
  80036b:	83 c4 10             	add    $0x10,%esp
  80036e:	89 45 c4             	mov    %eax,-0x3c(%ebp)

	if (envIdQuickSort == E_ENV_CREATION_ERROR || envIdMergeSort == E_ENV_CREATION_ERROR || envIdStats == E_ENV_CREATION_ERROR)
  800371:	83 7d cc ee          	cmpl   $0xffffffee,-0x34(%ebp)
  800375:	74 0c                	je     800383 <_main+0x169>
  800377:	83 7d c8 ee          	cmpl   $0xffffffee,-0x38(%ebp)
  80037b:	74 06                	je     800383 <_main+0x169>
  80037d:	83 7d c4 ee          	cmpl   $0xffffffee,-0x3c(%ebp)
  800381:	75 14                	jne    800397 <_main+0x17d>
		panic("NO AVAILABLE ENVs...");
  800383:	83 ec 04             	sub    $0x4,%esp
  800386:	68 bc 43 80 00       	push   $0x8043bc
  80038b:	6a 31                	push   $0x31
  80038d:	68 57 43 80 00       	push   $0x804357
  800392:	e8 aa 0a 00 00       	call   800e41 <_panic>

	sys_run_env(envIdQuickSort);
  800397:	83 ec 0c             	sub    $0xc,%esp
  80039a:	ff 75 cc             	pushl  -0x34(%ebp)
  80039d:	e8 6a 29 00 00       	call   802d0c <sys_run_env>
  8003a2:	83 c4 10             	add    $0x10,%esp
	sys_run_env(envIdMergeSort);
  8003a5:	83 ec 0c             	sub    $0xc,%esp
  8003a8:	ff 75 c8             	pushl  -0x38(%ebp)
  8003ab:	e8 5c 29 00 00       	call   802d0c <sys_run_env>
  8003b0:	83 c4 10             	add    $0x10,%esp
	sys_run_env(envIdStats);
  8003b3:	83 ec 0c             	sub    $0xc,%esp
  8003b6:	ff 75 c4             	pushl  -0x3c(%ebp)
  8003b9:	e8 4e 29 00 00       	call   802d0c <sys_run_env>
  8003be:	83 c4 10             	add    $0x10,%esp

	/*[3] CREATE SHARED VARIABLES*/
	//Share the cons_mutex owner ID
	int *mutexOwnerID = smalloc("cons_mutex ownerID", sizeof(int) , 0) ;
  8003c1:	83 ec 04             	sub    $0x4,%esp
  8003c4:	6a 00                	push   $0x0
  8003c6:	6a 04                	push   $0x4
  8003c8:	68 d1 43 80 00       	push   $0x8043d1
  8003cd:	e8 9b 24 00 00       	call   80286d <smalloc>
  8003d2:	83 c4 10             	add    $0x10,%esp
  8003d5:	89 45 c0             	mov    %eax,-0x40(%ebp)
	*mutexOwnerID = myEnv->env_id ;
  8003d8:	a1 20 50 80 00       	mov    0x805020,%eax
  8003dd:	8b 50 08             	mov    0x8(%eax),%edx
  8003e0:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8003e3:	89 10                	mov    %edx,(%eax)

	char Chose;
	char Line[30];
	int NumOfElements;
	int *Elements = NULL;
  8003e5:	c7 45 bc 00 00 00 00 	movl   $0x0,-0x44(%ebp)
	sys_utilities(waitCmd1, 0);
#elif CONC_PRIMITIVE == USE_USER_SEMAPHORE
	wait_semaphore(cons_mutex);
#elif CONC_PRIMITIVE == USE_MAILBOX
	struct Message msg;
	msg.receiverID = myEnv->env_id;
  8003ec:	a1 20 50 80 00       	mov    0x805020,%eax
  8003f1:	8b 40 08             	mov    0x8(%eax),%eax
  8003f4:	89 85 3c fe ff ff    	mov    %eax,-0x1c4(%ebp)
	ret = ipc_receive(consMutexHandle, &msg);
  8003fa:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8003fd:	83 ec 08             	sub    $0x8,%esp
  800400:	8d 95 38 fe ff ff    	lea    -0x1c8(%ebp),%edx
  800406:	52                   	push   %edx
  800407:	50                   	push   %eax
  800408:	e8 0d 38 00 00       	call   803c1a <ipc_receive>
  80040d:	83 c4 10             	add    $0x10,%esp
  800410:	89 45 d4             	mov    %eax,-0x2c(%ebp)
	assert(ret == 0);
  800413:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  800417:	74 16                	je     80042f <_main+0x215>
  800419:	68 95 43 80 00       	push   $0x804395
  80041e:	68 42 43 80 00       	push   $0x804342
  800423:	6a 4a                	push   $0x4a
  800425:	68 57 43 80 00       	push   $0x804357
  80042a:	e8 12 0a 00 00       	call   800e41 <_panic>
#endif
	{
		cprintf("\n");
  80042f:	83 ec 0c             	sub    $0xc,%esp
  800432:	68 20 43 80 00       	push   $0x804320
  800437:	e8 d3 0c 00 00       	call   80110f <cprintf>
  80043c:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!!!!!!!!!\n");
  80043f:	83 ec 0c             	sub    $0xc,%esp
  800442:	68 e4 43 80 00       	push   $0x8043e4
  800447:	e8 c3 0c 00 00       	call   80110f <cprintf>
  80044c:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!   ARRAY OOERATIONS   !!!\n");
  80044f:	83 ec 0c             	sub    $0xc,%esp
  800452:	68 02 44 80 00       	push   $0x804402
  800457:	e8 b3 0c 00 00       	call   80110f <cprintf>
  80045c:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!!!!!!!!!\n");
  80045f:	83 ec 0c             	sub    $0xc,%esp
  800462:	68 e4 43 80 00       	push   $0x8043e4
  800467:	e8 a3 0c 00 00       	call   80110f <cprintf>
  80046c:	83 c4 10             	add    $0x10,%esp
		cprintf("\n");
  80046f:	83 ec 0c             	sub    $0xc,%esp
  800472:	68 20 43 80 00       	push   $0x804320
  800477:	e8 93 0c 00 00       	call   80110f <cprintf>
  80047c:	83 c4 10             	add    $0x10,%esp

		readline("Enter the number of elements: ", Line);
  80047f:	83 ec 08             	sub    $0x8,%esp
  800482:	8d 85 cb fe ff ff    	lea    -0x135(%ebp),%eax
  800488:	50                   	push   %eax
  800489:	68 20 44 80 00       	push   $0x804420
  80048e:	e8 55 13 00 00       	call   8017e8 <readline>
  800493:	83 c4 10             	add    $0x10,%esp

		//Create the shared array & its size
		int *arrSize = smalloc("arrSize", sizeof(int) , 0) ;
  800496:	83 ec 04             	sub    $0x4,%esp
  800499:	6a 00                	push   $0x0
  80049b:	6a 04                	push   $0x4
  80049d:	68 3f 44 80 00       	push   $0x80443f
  8004a2:	e8 c6 23 00 00       	call   80286d <smalloc>
  8004a7:	83 c4 10             	add    $0x10,%esp
  8004aa:	89 45 b8             	mov    %eax,-0x48(%ebp)
		*arrSize = strtol(Line, NULL, 10) ;
  8004ad:	83 ec 04             	sub    $0x4,%esp
  8004b0:	6a 0a                	push   $0xa
  8004b2:	6a 00                	push   $0x0
  8004b4:	8d 85 cb fe ff ff    	lea    -0x135(%ebp),%eax
  8004ba:	50                   	push   %eax
  8004bb:	e8 3f 19 00 00       	call   801dff <strtol>
  8004c0:	83 c4 10             	add    $0x10,%esp
  8004c3:	89 c2                	mov    %eax,%edx
  8004c5:	8b 45 b8             	mov    -0x48(%ebp),%eax
  8004c8:	89 10                	mov    %edx,(%eax)
		NumOfElements = *arrSize;
  8004ca:	8b 45 b8             	mov    -0x48(%ebp),%eax
  8004cd:	8b 00                	mov    (%eax),%eax
  8004cf:	89 45 b4             	mov    %eax,-0x4c(%ebp)
		Elements = smalloc("arr", sizeof(int) * NumOfElements , 0) ;
  8004d2:	8b 45 b4             	mov    -0x4c(%ebp),%eax
  8004d5:	c1 e0 02             	shl    $0x2,%eax
  8004d8:	83 ec 04             	sub    $0x4,%esp
  8004db:	6a 00                	push   $0x0
  8004dd:	50                   	push   %eax
  8004de:	68 47 44 80 00       	push   $0x804447
  8004e3:	e8 85 23 00 00       	call   80286d <smalloc>
  8004e8:	83 c4 10             	add    $0x10,%esp
  8004eb:	89 45 bc             	mov    %eax,-0x44(%ebp)

		cprintf("Chose the initialization method:\n") ;
  8004ee:	83 ec 0c             	sub    $0xc,%esp
  8004f1:	68 4c 44 80 00       	push   $0x80444c
  8004f6:	e8 14 0c 00 00       	call   80110f <cprintf>
  8004fb:	83 c4 10             	add    $0x10,%esp
		cprintf("a) Ascending\n") ;
  8004fe:	83 ec 0c             	sub    $0xc,%esp
  800501:	68 6e 44 80 00       	push   $0x80446e
  800506:	e8 04 0c 00 00       	call   80110f <cprintf>
  80050b:	83 c4 10             	add    $0x10,%esp
		cprintf("b) Descending\n") ;
  80050e:	83 ec 0c             	sub    $0xc,%esp
  800511:	68 7c 44 80 00       	push   $0x80447c
  800516:	e8 f4 0b 00 00       	call   80110f <cprintf>
  80051b:	83 c4 10             	add    $0x10,%esp
		cprintf("c) Semi random\n");
  80051e:	83 ec 0c             	sub    $0xc,%esp
  800521:	68 8b 44 80 00       	push   $0x80448b
  800526:	e8 e4 0b 00 00       	call   80110f <cprintf>
  80052b:	83 c4 10             	add    $0x10,%esp
		do
		{
			cprintf("Select: ") ;
  80052e:	83 ec 0c             	sub    $0xc,%esp
  800531:	68 9b 44 80 00       	push   $0x80449b
  800536:	e8 d4 0b 00 00       	call   80110f <cprintf>
  80053b:	83 c4 10             	add    $0x10,%esp
			Chose = getchar() ;
  80053e:	e8 5e 06 00 00       	call   800ba1 <getchar>
  800543:	88 45 b3             	mov    %al,-0x4d(%ebp)
			cputchar(Chose);
  800546:	0f be 45 b3          	movsbl -0x4d(%ebp),%eax
  80054a:	83 ec 0c             	sub    $0xc,%esp
  80054d:	50                   	push   %eax
  80054e:	e8 2f 06 00 00       	call   800b82 <cputchar>
  800553:	83 c4 10             	add    $0x10,%esp
			cputchar('\n');
  800556:	83 ec 0c             	sub    $0xc,%esp
  800559:	6a 0a                	push   $0xa
  80055b:	e8 22 06 00 00       	call   800b82 <cputchar>
  800560:	83 c4 10             	add    $0x10,%esp
		} while (Chose != 'a' && Chose != 'b' && Chose != 'c');
  800563:	80 7d b3 61          	cmpb   $0x61,-0x4d(%ebp)
  800567:	74 0c                	je     800575 <_main+0x35b>
  800569:	80 7d b3 62          	cmpb   $0x62,-0x4d(%ebp)
  80056d:	74 06                	je     800575 <_main+0x35b>
  80056f:	80 7d b3 63          	cmpb   $0x63,-0x4d(%ebp)
  800573:	75 b9                	jne    80052e <_main+0x314>
	char signalCmd1[64] = "__KSem@2@Signal";
	sys_utilities(signalCmd1, 0);
#elif CONC_PRIMITIVE == USE_USER_SEMAPHORE
	signal_semaphore(cons_mutex);
#elif CONC_PRIMITIVE == USE_MAILBOX
	msg.senderID = myEnv->env_id;
  800575:	a1 20 50 80 00       	mov    0x805020,%eax
  80057a:	8b 40 08             	mov    0x8(%eax),%eax
  80057d:	89 85 38 fe ff ff    	mov    %eax,-0x1c8(%ebp)
	ret = ipc_send(consMutexHandle, &msg);
  800583:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800586:	83 ec 08             	sub    $0x8,%esp
  800589:	8d 95 38 fe ff ff    	lea    -0x1c8(%ebp),%edx
  80058f:	52                   	push   %edx
  800590:	50                   	push   %eax
  800591:	e8 1f 36 00 00       	call   803bb5 <ipc_send>
  800596:	83 c4 10             	add    $0x10,%esp
  800599:	89 45 d4             	mov    %eax,-0x2c(%ebp)
	assert(ret == 0);
  80059c:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  8005a0:	74 16                	je     8005b8 <_main+0x39e>
  8005a2:	68 95 43 80 00       	push   $0x804395
  8005a7:	68 42 43 80 00       	push   $0x804342
  8005ac:	6a 70                	push   $0x70
  8005ae:	68 57 43 80 00       	push   $0x804357
  8005b3:	e8 89 08 00 00       	call   800e41 <_panic>
#endif
	//unlock the console

	int  i ;
	switch (Chose)
  8005b8:	0f be 45 b3          	movsbl -0x4d(%ebp),%eax
  8005bc:	83 f8 62             	cmp    $0x62,%eax
  8005bf:	74 1d                	je     8005de <_main+0x3c4>
  8005c1:	83 f8 63             	cmp    $0x63,%eax
  8005c4:	74 2b                	je     8005f1 <_main+0x3d7>
  8005c6:	83 f8 61             	cmp    $0x61,%eax
  8005c9:	75 39                	jne    800604 <_main+0x3ea>
	{
	case 'a':
		InitializeAscending(Elements, NumOfElements);
  8005cb:	83 ec 08             	sub    $0x8,%esp
  8005ce:	ff 75 b4             	pushl  -0x4c(%ebp)
  8005d1:	ff 75 bc             	pushl  -0x44(%ebp)
  8005d4:	e8 b2 fa ff ff       	call   80008b <InitializeAscending>
  8005d9:	83 c4 10             	add    $0x10,%esp
		break ;
  8005dc:	eb 37                	jmp    800615 <_main+0x3fb>
	case 'b':
		InitializeDescending(Elements, NumOfElements);
  8005de:	83 ec 08             	sub    $0x8,%esp
  8005e1:	ff 75 b4             	pushl  -0x4c(%ebp)
  8005e4:	ff 75 bc             	pushl  -0x44(%ebp)
  8005e7:	e8 d0 fa ff ff       	call   8000bc <InitializeDescending>
  8005ec:	83 c4 10             	add    $0x10,%esp
		break ;
  8005ef:	eb 24                	jmp    800615 <_main+0x3fb>
	case 'c':
		InitializeSemiRandom(Elements, NumOfElements);
  8005f1:	83 ec 08             	sub    $0x8,%esp
  8005f4:	ff 75 b4             	pushl  -0x4c(%ebp)
  8005f7:	ff 75 bc             	pushl  -0x44(%ebp)
  8005fa:	e8 f2 fa ff ff       	call   8000f1 <InitializeSemiRandom>
  8005ff:	83 c4 10             	add    $0x10,%esp
		break ;
  800602:	eb 11                	jmp    800615 <_main+0x3fb>
	default:
		InitializeSemiRandom(Elements, NumOfElements);
  800604:	83 ec 08             	sub    $0x8,%esp
  800607:	ff 75 b4             	pushl  -0x4c(%ebp)
  80060a:	ff 75 bc             	pushl  -0x44(%ebp)
  80060d:	e8 df fa ff ff       	call   8000f1 <InitializeSemiRandom>
  800612:	83 c4 10             	add    $0x10,%esp
	}

	/*[4] SIGNAL READY TO THE SLAVES*/
	for (int i = 0; i < numOfSlaveProgs; ++i)
  800615:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  80061c:	eb 47                	jmp    800665 <_main+0x44b>
	sys_utilities(signalCmd2, 0);
#elif CONC_PRIMITIVE == USE_USER_SEMAPHORE
	signal_semaphore(ready);
#elif CONC_PRIMITIVE == USE_MAILBOX
	//wait for connection acknowledgment from a slave
	msg.receiverID = myEnv->env_id;
  80061e:	a1 20 50 80 00       	mov    0x805020,%eax
  800623:	8b 40 08             	mov    0x8(%eax),%eax
  800626:	89 85 3c fe ff ff    	mov    %eax,-0x1c4(%ebp)
	ret = ipc_receive(0, &msg);
  80062c:	83 ec 08             	sub    $0x8,%esp
  80062f:	8d 85 38 fe ff ff    	lea    -0x1c8(%ebp),%eax
  800635:	50                   	push   %eax
  800636:	6a 00                	push   $0x0
  800638:	e8 dd 35 00 00       	call   803c1a <ipc_receive>
  80063d:	83 c4 10             	add    $0x10,%esp
  800640:	89 45 d4             	mov    %eax,-0x2c(%ebp)
	assert(ret == 0);
  800643:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  800647:	74 19                	je     800662 <_main+0x448>
  800649:	68 95 43 80 00       	push   $0x804395
  80064e:	68 42 43 80 00       	push   $0x804342
  800653:	68 90 00 00 00       	push   $0x90
  800658:	68 57 43 80 00       	push   $0x804357
  80065d:	e8 df 07 00 00       	call   800e41 <_panic>
	default:
		InitializeSemiRandom(Elements, NumOfElements);
	}

	/*[4] SIGNAL READY TO THE SLAVES*/
	for (int i = 0; i < numOfSlaveProgs; ++i)
  800662:	ff 45 e4             	incl   -0x1c(%ebp)
  800665:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800668:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  80066b:	7c b1                	jl     80061e <_main+0x404>
	assert(ret == 0);
#endif
	}
#if CONC_PRIMITIVE == USE_MAILBOX
	//Broadcast the Ready message
	nullMsg.senderID = myEnv->env_id; nullMsg.receiverID = UINT_MAX;
  80066d:	a1 20 50 80 00       	mov    0x805020,%eax
  800672:	8b 40 08             	mov    0x8(%eax),%eax
  800675:	89 85 e9 fe ff ff    	mov    %eax,-0x117(%ebp)
  80067b:	c7 85 ed fe ff ff ff 	movl   $0xffffffff,-0x113(%ebp)
  800682:	ff ff ff 
	ret = ipc_broadcast(readyHandle, &nullMsg);
  800685:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800688:	83 ec 08             	sub    $0x8,%esp
  80068b:	8d 95 e9 fe ff ff    	lea    -0x117(%ebp),%edx
  800691:	52                   	push   %edx
  800692:	50                   	push   %eax
  800693:	e8 f3 35 00 00       	call   803c8b <ipc_broadcast>
  800698:	83 c4 10             	add    $0x10,%esp
  80069b:	89 45 d4             	mov    %eax,-0x2c(%ebp)
	assert(ret >= 0);
  80069e:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  8006a2:	79 19                	jns    8006bd <_main+0x4a3>
  8006a4:	68 a4 44 80 00       	push   $0x8044a4
  8006a9:	68 42 43 80 00       	push   $0x804342
  8006ae:	68 97 00 00 00       	push   $0x97
  8006b3:	68 57 43 80 00       	push   $0x804357
  8006b8:	e8 84 07 00 00       	call   800e41 <_panic>
#endif

	/*[5] WAIT TILL ALL SLAVES FINISHED*/
	for (int i = 0; i < numOfSlaveProgs; ++i)
  8006bd:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8006c4:	eb 47                	jmp    80070d <_main+0x4f3>
	char _waitCmd2[64] = "__KSem@1@Wait@";  char waitCmd2[100] ; strcconcat(_waitCmd2, id, waitCmd2);
	sys_utilities(waitCmd2, 0);
#elif CONC_PRIMITIVE == USE_USER_SEMAPHORE
	wait_semaphore(finished);
#elif CONC_PRIMITIVE == USE_MAILBOX
	msg.receiverID = myEnv->env_id;
  8006c6:	a1 20 50 80 00       	mov    0x805020,%eax
  8006cb:	8b 40 08             	mov    0x8(%eax),%eax
  8006ce:	89 85 3c fe ff ff    	mov    %eax,-0x1c4(%ebp)
	ret = ipc_receive(0, &msg);
  8006d4:	83 ec 08             	sub    $0x8,%esp
  8006d7:	8d 85 38 fe ff ff    	lea    -0x1c8(%ebp),%eax
  8006dd:	50                   	push   %eax
  8006de:	6a 00                	push   $0x0
  8006e0:	e8 35 35 00 00       	call   803c1a <ipc_receive>
  8006e5:	83 c4 10             	add    $0x10,%esp
  8006e8:	89 45 d4             	mov    %eax,-0x2c(%ebp)
	assert(ret == 0);
  8006eb:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  8006ef:	74 19                	je     80070a <_main+0x4f0>
  8006f1:	68 95 43 80 00       	push   $0x804395
  8006f6:	68 42 43 80 00       	push   $0x804342
  8006fb:	68 a5 00 00 00       	push   $0xa5
  800700:	68 57 43 80 00       	push   $0x804357
  800705:	e8 37 07 00 00       	call   800e41 <_panic>
	ret = ipc_broadcast(readyHandle, &nullMsg);
	assert(ret >= 0);
#endif

	/*[5] WAIT TILL ALL SLAVES FINISHED*/
	for (int i = 0; i < numOfSlaveProgs; ++i)
  80070a:	ff 45 e0             	incl   -0x20(%ebp)
  80070d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800710:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  800713:	7c b1                	jl     8006c6 <_main+0x4ac>
	assert(ret == 0);
#endif
	}

	/*[6] GET THEIR RESULTS*/
	int *quicksortedArr = NULL;
  800715:	c7 45 ac 00 00 00 00 	movl   $0x0,-0x54(%ebp)
	int *mergesortedArr = NULL;
  80071c:	c7 45 a8 00 00 00 00 	movl   $0x0,-0x58(%ebp)
	int64 *mean = NULL;
  800723:	c7 45 a4 00 00 00 00 	movl   $0x0,-0x5c(%ebp)
	int64 *var = NULL;
  80072a:	c7 45 a0 00 00 00 00 	movl   $0x0,-0x60(%ebp)
	int *min = NULL;
  800731:	c7 45 9c 00 00 00 00 	movl   $0x0,-0x64(%ebp)
	int *max = NULL;
  800738:	c7 45 98 00 00 00 00 	movl   $0x0,-0x68(%ebp)
	int *med = NULL;
  80073f:	c7 45 94 00 00 00 00 	movl   $0x0,-0x6c(%ebp)
	quicksortedArr = sget(envIdQuickSort, "quicksortedArr") ;
  800746:	83 ec 08             	sub    $0x8,%esp
  800749:	68 ad 44 80 00       	push   $0x8044ad
  80074e:	ff 75 cc             	pushl  -0x34(%ebp)
  800751:	e8 cd 21 00 00       	call   802923 <sget>
  800756:	83 c4 10             	add    $0x10,%esp
  800759:	89 45 ac             	mov    %eax,-0x54(%ebp)
	mergesortedArr = sget(envIdMergeSort, "mergesortedArr") ;
  80075c:	83 ec 08             	sub    $0x8,%esp
  80075f:	68 bc 44 80 00       	push   $0x8044bc
  800764:	ff 75 c8             	pushl  -0x38(%ebp)
  800767:	e8 b7 21 00 00       	call   802923 <sget>
  80076c:	83 c4 10             	add    $0x10,%esp
  80076f:	89 45 a8             	mov    %eax,-0x58(%ebp)
	mean = sget(envIdStats, "mean") ;
  800772:	83 ec 08             	sub    $0x8,%esp
  800775:	68 cb 44 80 00       	push   $0x8044cb
  80077a:	ff 75 c4             	pushl  -0x3c(%ebp)
  80077d:	e8 a1 21 00 00       	call   802923 <sget>
  800782:	83 c4 10             	add    $0x10,%esp
  800785:	89 45 a4             	mov    %eax,-0x5c(%ebp)
	var = sget(envIdStats,"var") ;
  800788:	83 ec 08             	sub    $0x8,%esp
  80078b:	68 d0 44 80 00       	push   $0x8044d0
  800790:	ff 75 c4             	pushl  -0x3c(%ebp)
  800793:	e8 8b 21 00 00       	call   802923 <sget>
  800798:	83 c4 10             	add    $0x10,%esp
  80079b:	89 45 a0             	mov    %eax,-0x60(%ebp)
	min = sget(envIdStats,"min") ;
  80079e:	83 ec 08             	sub    $0x8,%esp
  8007a1:	68 d4 44 80 00       	push   $0x8044d4
  8007a6:	ff 75 c4             	pushl  -0x3c(%ebp)
  8007a9:	e8 75 21 00 00       	call   802923 <sget>
  8007ae:	83 c4 10             	add    $0x10,%esp
  8007b1:	89 45 9c             	mov    %eax,-0x64(%ebp)
	max = sget(envIdStats,"max") ;
  8007b4:	83 ec 08             	sub    $0x8,%esp
  8007b7:	68 d8 44 80 00       	push   $0x8044d8
  8007bc:	ff 75 c4             	pushl  -0x3c(%ebp)
  8007bf:	e8 5f 21 00 00       	call   802923 <sget>
  8007c4:	83 c4 10             	add    $0x10,%esp
  8007c7:	89 45 98             	mov    %eax,-0x68(%ebp)
	med = sget(envIdStats,"med") ;
  8007ca:	83 ec 08             	sub    $0x8,%esp
  8007cd:	68 dc 44 80 00       	push   $0x8044dc
  8007d2:	ff 75 c4             	pushl  -0x3c(%ebp)
  8007d5:	e8 49 21 00 00       	call   802923 <sget>
  8007da:	83 c4 10             	add    $0x10,%esp
  8007dd:	89 45 94             	mov    %eax,-0x6c(%ebp)

	/*[7] VALIDATE THE RESULTS*/
	uint32 sorted = CheckSorted(quicksortedArr, NumOfElements);
  8007e0:	83 ec 08             	sub    $0x8,%esp
  8007e3:	ff 75 b4             	pushl  -0x4c(%ebp)
  8007e6:	ff 75 ac             	pushl  -0x54(%ebp)
  8007e9:	e8 d5 f9 ff ff       	call   8001c3 <CheckSorted>
  8007ee:	83 c4 10             	add    $0x10,%esp
  8007f1:	89 45 90             	mov    %eax,-0x70(%ebp)
	if(sorted == 0) panic("The array is NOT quick-sorted correctly") ;
  8007f4:	83 7d 90 00          	cmpl   $0x0,-0x70(%ebp)
  8007f8:	75 17                	jne    800811 <_main+0x5f7>
  8007fa:	83 ec 04             	sub    $0x4,%esp
  8007fd:	68 e0 44 80 00       	push   $0x8044e0
  800802:	68 bb 00 00 00       	push   $0xbb
  800807:	68 57 43 80 00       	push   $0x804357
  80080c:	e8 30 06 00 00       	call   800e41 <_panic>
	sorted = CheckSorted(mergesortedArr, NumOfElements);
  800811:	83 ec 08             	sub    $0x8,%esp
  800814:	ff 75 b4             	pushl  -0x4c(%ebp)
  800817:	ff 75 a8             	pushl  -0x58(%ebp)
  80081a:	e8 a4 f9 ff ff       	call   8001c3 <CheckSorted>
  80081f:	83 c4 10             	add    $0x10,%esp
  800822:	89 45 90             	mov    %eax,-0x70(%ebp)
	if(sorted == 0) panic("The array is NOT merge-sorted correctly") ;
  800825:	83 7d 90 00          	cmpl   $0x0,-0x70(%ebp)
  800829:	75 17                	jne    800842 <_main+0x628>
  80082b:	83 ec 04             	sub    $0x4,%esp
  80082e:	68 08 45 80 00       	push   $0x804508
  800833:	68 bd 00 00 00       	push   $0xbd
  800838:	68 57 43 80 00       	push   $0x804357
  80083d:	e8 ff 05 00 00       	call   800e41 <_panic>
	int64 correctMean, correctVar ;
	ArrayStats(Elements, NumOfElements, &correctMean , &correctVar);
  800842:	8d 85 28 fe ff ff    	lea    -0x1d8(%ebp),%eax
  800848:	50                   	push   %eax
  800849:	8d 85 30 fe ff ff    	lea    -0x1d0(%ebp),%eax
  80084f:	50                   	push   %eax
  800850:	ff 75 b4             	pushl  -0x4c(%ebp)
  800853:	ff 75 bc             	pushl  -0x44(%ebp)
  800856:	e8 e0 01 00 00       	call   800a3b <ArrayStats>
  80085b:	83 c4 10             	add    $0x10,%esp
	int correctMin = quicksortedArr[0];
  80085e:	8b 45 ac             	mov    -0x54(%ebp),%eax
  800861:	8b 00                	mov    (%eax),%eax
  800863:	89 45 8c             	mov    %eax,-0x74(%ebp)
	int last = NumOfElements-1;
  800866:	8b 45 b4             	mov    -0x4c(%ebp),%eax
  800869:	48                   	dec    %eax
  80086a:	89 45 88             	mov    %eax,-0x78(%ebp)
//	int middle = (NumOfElements-1)/2;
//	if (NumOfElements % 2 != 0)
//		middle--;
	int middle = (NumOfElements+1)/2 - 1; /*-1 to make it ZERO-Based*/
  80086d:	8b 45 b4             	mov    -0x4c(%ebp),%eax
  800870:	40                   	inc    %eax
  800871:	89 c2                	mov    %eax,%edx
  800873:	c1 ea 1f             	shr    $0x1f,%edx
  800876:	01 d0                	add    %edx,%eax
  800878:	d1 f8                	sar    %eax
  80087a:	48                   	dec    %eax
  80087b:	89 45 84             	mov    %eax,-0x7c(%ebp)

	int correctMax = quicksortedArr[last];
  80087e:	8b 45 88             	mov    -0x78(%ebp),%eax
  800881:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800888:	8b 45 ac             	mov    -0x54(%ebp),%eax
  80088b:	01 d0                	add    %edx,%eax
  80088d:	8b 00                	mov    (%eax),%eax
  80088f:	89 45 80             	mov    %eax,-0x80(%ebp)
	int correctMed = quicksortedArr[middle];
  800892:	8b 45 84             	mov    -0x7c(%ebp),%eax
  800895:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80089c:	8b 45 ac             	mov    -0x54(%ebp),%eax
  80089f:	01 d0                	add    %edx,%eax
  8008a1:	8b 00                	mov    (%eax),%eax
  8008a3:	89 85 7c ff ff ff    	mov    %eax,-0x84(%ebp)
	char waitCmd3[64] = "__KSem@2@Wait";
	sys_utilities(waitCmd3, 0);
#elif CONC_PRIMITIVE == USE_USER_SEMAPHORE
	wait_semaphore(cons_mutex);
#elif CONC_PRIMITIVE == USE_MAILBOX
	msg.receiverID = myEnv->env_id;
  8008a9:	a1 20 50 80 00       	mov    0x805020,%eax
  8008ae:	8b 40 08             	mov    0x8(%eax),%eax
  8008b1:	89 85 3c fe ff ff    	mov    %eax,-0x1c4(%ebp)
	ret = ipc_receive(consMutexHandle, &msg);
  8008b7:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8008ba:	83 ec 08             	sub    $0x8,%esp
  8008bd:	8d 95 38 fe ff ff    	lea    -0x1c8(%ebp),%edx
  8008c3:	52                   	push   %edx
  8008c4:	50                   	push   %eax
  8008c5:	e8 50 33 00 00       	call   803c1a <ipc_receive>
  8008ca:	83 c4 10             	add    $0x10,%esp
  8008cd:	89 45 d4             	mov    %eax,-0x2c(%ebp)
	assert(ret == 0);
  8008d0:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  8008d4:	74 19                	je     8008ef <_main+0x6d5>
  8008d6:	68 95 43 80 00       	push   $0x804395
  8008db:	68 42 43 80 00       	push   $0x804342
  8008e0:	68 d1 00 00 00       	push   $0xd1
  8008e5:	68 57 43 80 00       	push   $0x804357
  8008ea:	e8 52 05 00 00       	call   800e41 <_panic>
#endif
	{
		//cprintf("Array is correctly sorted\n");
		cprintf("mean = %lld, var = %lld, min = %d, max = %d, med = %d\n", *mean, *var, *min, *max, *med);
  8008ef:	8b 45 94             	mov    -0x6c(%ebp),%eax
  8008f2:	8b 00                	mov    (%eax),%eax
  8008f4:	89 85 24 fe ff ff    	mov    %eax,-0x1dc(%ebp)
  8008fa:	8b 45 98             	mov    -0x68(%ebp),%eax
  8008fd:	8b 38                	mov    (%eax),%edi
  8008ff:	8b 45 9c             	mov    -0x64(%ebp),%eax
  800902:	8b 30                	mov    (%eax),%esi
  800904:	8b 45 a0             	mov    -0x60(%ebp),%eax
  800907:	8b 08                	mov    (%eax),%ecx
  800909:	8b 58 04             	mov    0x4(%eax),%ebx
  80090c:	8b 45 a4             	mov    -0x5c(%ebp),%eax
  80090f:	8b 50 04             	mov    0x4(%eax),%edx
  800912:	8b 00                	mov    (%eax),%eax
  800914:	ff b5 24 fe ff ff    	pushl  -0x1dc(%ebp)
  80091a:	57                   	push   %edi
  80091b:	56                   	push   %esi
  80091c:	53                   	push   %ebx
  80091d:	51                   	push   %ecx
  80091e:	52                   	push   %edx
  80091f:	50                   	push   %eax
  800920:	68 30 45 80 00       	push   $0x804530
  800925:	e8 e5 07 00 00       	call   80110f <cprintf>
  80092a:	83 c4 20             	add    $0x20,%esp
		cprintf("mean = %lld, var = %lld, min = %d, max = %d, med = %d\n", correctMean, correctVar, correctMin, correctMax, correctMed);
  80092d:	8b 8d 28 fe ff ff    	mov    -0x1d8(%ebp),%ecx
  800933:	8b 9d 2c fe ff ff    	mov    -0x1d4(%ebp),%ebx
  800939:	8b 85 30 fe ff ff    	mov    -0x1d0(%ebp),%eax
  80093f:	8b 95 34 fe ff ff    	mov    -0x1cc(%ebp),%edx
  800945:	ff b5 7c ff ff ff    	pushl  -0x84(%ebp)
  80094b:	ff 75 80             	pushl  -0x80(%ebp)
  80094e:	ff 75 8c             	pushl  -0x74(%ebp)
  800951:	53                   	push   %ebx
  800952:	51                   	push   %ecx
  800953:	52                   	push   %edx
  800954:	50                   	push   %eax
  800955:	68 30 45 80 00       	push   $0x804530
  80095a:	e8 b0 07 00 00       	call   80110f <cprintf>
  80095f:	83 c4 20             	add    $0x20,%esp
	char signalCmd3[64] = "__KSem@2@Signal";
	sys_utilities(signalCmd3, 0);
#elif CONC_PRIMITIVE == USE_USER_SEMAPHORE
	signal_semaphore(cons_mutex);
#elif CONC_PRIMITIVE == USE_MAILBOX
	msg.senderID = myEnv->env_id;
  800962:	a1 20 50 80 00       	mov    0x805020,%eax
  800967:	8b 40 08             	mov    0x8(%eax),%eax
  80096a:	89 85 38 fe ff ff    	mov    %eax,-0x1c8(%ebp)
	ret = ipc_send(consMutexHandle, &msg);
  800970:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800973:	83 ec 08             	sub    $0x8,%esp
  800976:	8d 95 38 fe ff ff    	lea    -0x1c8(%ebp),%edx
  80097c:	52                   	push   %edx
  80097d:	50                   	push   %eax
  80097e:	e8 32 32 00 00       	call   803bb5 <ipc_send>
  800983:	83 c4 10             	add    $0x10,%esp
  800986:	89 45 d4             	mov    %eax,-0x2c(%ebp)
	assert(ret == 0);
  800989:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  80098d:	74 19                	je     8009a8 <_main+0x78e>
  80098f:	68 95 43 80 00       	push   $0x804395
  800994:	68 42 43 80 00       	push   $0x804342
  800999:	68 e0 00 00 00       	push   $0xe0
  80099e:	68 57 43 80 00       	push   $0x804357
  8009a3:	e8 99 04 00 00       	call   800e41 <_panic>
#endif

	if(*mean != correctMean || *var != correctVar|| *min != correctMin || *max != correctMax || *med != correctMed)
  8009a8:	8b 45 a4             	mov    -0x5c(%ebp),%eax
  8009ab:	8b 08                	mov    (%eax),%ecx
  8009ad:	8b 58 04             	mov    0x4(%eax),%ebx
  8009b0:	8b 85 30 fe ff ff    	mov    -0x1d0(%ebp),%eax
  8009b6:	8b 95 34 fe ff ff    	mov    -0x1cc(%ebp),%edx
  8009bc:	89 de                	mov    %ebx,%esi
  8009be:	31 d6                	xor    %edx,%esi
  8009c0:	31 c8                	xor    %ecx,%eax
  8009c2:	09 f0                	or     %esi,%eax
  8009c4:	85 c0                	test   %eax,%eax
  8009c6:	75 41                	jne    800a09 <_main+0x7ef>
  8009c8:	8b 45 a0             	mov    -0x60(%ebp),%eax
  8009cb:	8b 08                	mov    (%eax),%ecx
  8009cd:	8b 58 04             	mov    0x4(%eax),%ebx
  8009d0:	8b 85 28 fe ff ff    	mov    -0x1d8(%ebp),%eax
  8009d6:	8b 95 2c fe ff ff    	mov    -0x1d4(%ebp),%edx
  8009dc:	89 de                	mov    %ebx,%esi
  8009de:	31 d6                	xor    %edx,%esi
  8009e0:	31 c8                	xor    %ecx,%eax
  8009e2:	09 f0                	or     %esi,%eax
  8009e4:	85 c0                	test   %eax,%eax
  8009e6:	75 21                	jne    800a09 <_main+0x7ef>
  8009e8:	8b 45 9c             	mov    -0x64(%ebp),%eax
  8009eb:	8b 00                	mov    (%eax),%eax
  8009ed:	3b 45 8c             	cmp    -0x74(%ebp),%eax
  8009f0:	75 17                	jne    800a09 <_main+0x7ef>
  8009f2:	8b 45 98             	mov    -0x68(%ebp),%eax
  8009f5:	8b 00                	mov    (%eax),%eax
  8009f7:	3b 45 80             	cmp    -0x80(%ebp),%eax
  8009fa:	75 0d                	jne    800a09 <_main+0x7ef>
  8009fc:	8b 45 94             	mov    -0x6c(%ebp),%eax
  8009ff:	8b 00                	mov    (%eax),%eax
  800a01:	3b 85 7c ff ff ff    	cmp    -0x84(%ebp),%eax
  800a07:	74 17                	je     800a20 <_main+0x806>
		panic("The array STATS are NOT calculated correctly") ;
  800a09:	83 ec 04             	sub    $0x4,%esp
  800a0c:	68 68 45 80 00       	push   $0x804568
  800a11:	68 e4 00 00 00       	push   $0xe4
  800a16:	68 57 43 80 00       	push   $0x804357
  800a1b:	e8 21 04 00 00       	call   800e41 <_panic>

	cprintf_colored(TEXT_light_green, "Congratulations!! Scenario of Using the IPC & Shared Variables completed successfully!!\n\n\n");
  800a20:	83 ec 08             	sub    $0x8,%esp
  800a23:	68 98 45 80 00       	push   $0x804598
  800a28:	6a 0a                	push   $0xa
  800a2a:	e8 0d 07 00 00       	call   80113c <cprintf_colored>
  800a2f:	83 c4 10             	add    $0x10,%esp

	return;
  800a32:	90                   	nop
}
  800a33:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800a36:	5b                   	pop    %ebx
  800a37:	5e                   	pop    %esi
  800a38:	5f                   	pop    %edi
  800a39:	5d                   	pop    %ebp
  800a3a:	c3                   	ret    

00800a3b <ArrayStats>:



void ArrayStats(int *Elements, int NumOfElements, int64 *mean, int64 *var)
{
  800a3b:	55                   	push   %ebp
  800a3c:	89 e5                	mov    %esp,%ebp
  800a3e:	57                   	push   %edi
  800a3f:	56                   	push   %esi
  800a40:	53                   	push   %ebx
  800a41:	83 ec 2c             	sub    $0x2c,%esp
	int i ;
	*mean =0 ;
  800a44:	8b 45 10             	mov    0x10(%ebp),%eax
  800a47:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  800a4d:	c7 40 04 00 00 00 00 	movl   $0x0,0x4(%eax)
	for (i = 0 ; i < NumOfElements ; i++)
  800a54:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800a5b:	eb 29                	jmp    800a86 <ArrayStats+0x4b>
	{
		*mean += Elements[i];
  800a5d:	8b 45 10             	mov    0x10(%ebp),%eax
  800a60:	8b 08                	mov    (%eax),%ecx
  800a62:	8b 58 04             	mov    0x4(%eax),%ebx
  800a65:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800a68:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800a6f:	8b 45 08             	mov    0x8(%ebp),%eax
  800a72:	01 d0                	add    %edx,%eax
  800a74:	8b 00                	mov    (%eax),%eax
  800a76:	99                   	cltd   
  800a77:	01 c8                	add    %ecx,%eax
  800a79:	11 da                	adc    %ebx,%edx
  800a7b:	8b 4d 10             	mov    0x10(%ebp),%ecx
  800a7e:	89 01                	mov    %eax,(%ecx)
  800a80:	89 51 04             	mov    %edx,0x4(%ecx)

void ArrayStats(int *Elements, int NumOfElements, int64 *mean, int64 *var)
{
	int i ;
	*mean =0 ;
	for (i = 0 ; i < NumOfElements ; i++)
  800a83:	ff 45 e4             	incl   -0x1c(%ebp)
  800a86:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800a89:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800a8c:	7c cf                	jl     800a5d <ArrayStats+0x22>
	{
		*mean += Elements[i];
	}
	*mean /= NumOfElements;
  800a8e:	8b 45 10             	mov    0x10(%ebp),%eax
  800a91:	8b 50 04             	mov    0x4(%eax),%edx
  800a94:	8b 00                	mov    (%eax),%eax
  800a96:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800a99:	89 cb                	mov    %ecx,%ebx
  800a9b:	c1 fb 1f             	sar    $0x1f,%ebx
  800a9e:	53                   	push   %ebx
  800a9f:	51                   	push   %ecx
  800aa0:	52                   	push   %edx
  800aa1:	50                   	push   %eax
  800aa2:	e8 a1 34 00 00       	call   803f48 <__divdi3>
  800aa7:	83 c4 10             	add    $0x10,%esp
  800aaa:	8b 4d 10             	mov    0x10(%ebp),%ecx
  800aad:	89 01                	mov    %eax,(%ecx)
  800aaf:	89 51 04             	mov    %edx,0x4(%ecx)
	*var = 0;
  800ab2:	8b 45 14             	mov    0x14(%ebp),%eax
  800ab5:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  800abb:	c7 40 04 00 00 00 00 	movl   $0x0,0x4(%eax)
	for (i = 0 ; i < NumOfElements ; i++)
  800ac2:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800ac9:	eb 7e                	jmp    800b49 <ArrayStats+0x10e>
	{
		*var += (int64) ((Elements[i] - *mean)*(Elements[i] - *mean));
  800acb:	8b 45 14             	mov    0x14(%ebp),%eax
  800ace:	8b 50 04             	mov    0x4(%eax),%edx
  800ad1:	8b 00                	mov    (%eax),%eax
  800ad3:	89 45 d0             	mov    %eax,-0x30(%ebp)
  800ad6:	89 55 d4             	mov    %edx,-0x2c(%ebp)
  800ad9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800adc:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800ae3:	8b 45 08             	mov    0x8(%ebp),%eax
  800ae6:	01 d0                	add    %edx,%eax
  800ae8:	8b 00                	mov    (%eax),%eax
  800aea:	89 c1                	mov    %eax,%ecx
  800aec:	89 c3                	mov    %eax,%ebx
  800aee:	c1 fb 1f             	sar    $0x1f,%ebx
  800af1:	8b 45 10             	mov    0x10(%ebp),%eax
  800af4:	8b 50 04             	mov    0x4(%eax),%edx
  800af7:	8b 00                	mov    (%eax),%eax
  800af9:	29 c1                	sub    %eax,%ecx
  800afb:	19 d3                	sbb    %edx,%ebx
  800afd:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800b00:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800b07:	8b 45 08             	mov    0x8(%ebp),%eax
  800b0a:	01 d0                	add    %edx,%eax
  800b0c:	8b 00                	mov    (%eax),%eax
  800b0e:	89 c6                	mov    %eax,%esi
  800b10:	89 c7                	mov    %eax,%edi
  800b12:	c1 ff 1f             	sar    $0x1f,%edi
  800b15:	8b 45 10             	mov    0x10(%ebp),%eax
  800b18:	8b 50 04             	mov    0x4(%eax),%edx
  800b1b:	8b 00                	mov    (%eax),%eax
  800b1d:	29 c6                	sub    %eax,%esi
  800b1f:	19 d7                	sbb    %edx,%edi
  800b21:	89 f0                	mov    %esi,%eax
  800b23:	89 fa                	mov    %edi,%edx
  800b25:	89 df                	mov    %ebx,%edi
  800b27:	0f af f8             	imul   %eax,%edi
  800b2a:	89 d6                	mov    %edx,%esi
  800b2c:	0f af f1             	imul   %ecx,%esi
  800b2f:	01 fe                	add    %edi,%esi
  800b31:	f7 e1                	mul    %ecx
  800b33:	8d 0c 16             	lea    (%esi,%edx,1),%ecx
  800b36:	89 ca                	mov    %ecx,%edx
  800b38:	03 45 d0             	add    -0x30(%ebp),%eax
  800b3b:	13 55 d4             	adc    -0x2c(%ebp),%edx
  800b3e:	8b 4d 14             	mov    0x14(%ebp),%ecx
  800b41:	89 01                	mov    %eax,(%ecx)
  800b43:	89 51 04             	mov    %edx,0x4(%ecx)
	{
		*mean += Elements[i];
	}
	*mean /= NumOfElements;
	*var = 0;
	for (i = 0 ; i < NumOfElements ; i++)
  800b46:	ff 45 e4             	incl   -0x1c(%ebp)
  800b49:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800b4c:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800b4f:	0f 8c 76 ff ff ff    	jl     800acb <ArrayStats+0x90>
	{
		*var += (int64) ((Elements[i] - *mean)*(Elements[i] - *mean));
//		if (i%1000 == 0)
//			cprintf("current #elements = %d, current var = %lld\n", i , *var);
	}
	*var /= NumOfElements;
  800b55:	8b 45 14             	mov    0x14(%ebp),%eax
  800b58:	8b 50 04             	mov    0x4(%eax),%edx
  800b5b:	8b 00                	mov    (%eax),%eax
  800b5d:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800b60:	89 cb                	mov    %ecx,%ebx
  800b62:	c1 fb 1f             	sar    $0x1f,%ebx
  800b65:	53                   	push   %ebx
  800b66:	51                   	push   %ecx
  800b67:	52                   	push   %edx
  800b68:	50                   	push   %eax
  800b69:	e8 da 33 00 00       	call   803f48 <__divdi3>
  800b6e:	83 c4 10             	add    $0x10,%esp
  800b71:	8b 4d 14             	mov    0x14(%ebp),%ecx
  800b74:	89 01                	mov    %eax,(%ecx)
  800b76:	89 51 04             	mov    %edx,0x4(%ecx)
}
  800b79:	90                   	nop
  800b7a:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800b7d:	5b                   	pop    %ebx
  800b7e:	5e                   	pop    %esi
  800b7f:	5f                   	pop    %edi
  800b80:	5d                   	pop    %ebp
  800b81:	c3                   	ret    

00800b82 <cputchar>:
#include <inc/lib.h>


void
cputchar(int ch)
{
  800b82:	55                   	push   %ebp
  800b83:	89 e5                	mov    %esp,%ebp
  800b85:	83 ec 18             	sub    $0x18,%esp
	char c = ch;
  800b88:	8b 45 08             	mov    0x8(%ebp),%eax
  800b8b:	88 45 f7             	mov    %al,-0x9(%ebp)

	// Unlike standard Unix's putchar,
	// the cputchar function _always_ outputs to the system console.
	//sys_cputs(&c, 1);

	sys_cputc(c);
  800b8e:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  800b92:	83 ec 0c             	sub    $0xc,%esp
  800b95:	50                   	push   %eax
  800b96:	e8 91 20 00 00       	call   802c2c <sys_cputc>
  800b9b:	83 c4 10             	add    $0x10,%esp
}
  800b9e:	90                   	nop
  800b9f:	c9                   	leave  
  800ba0:	c3                   	ret    

00800ba1 <getchar>:


int
getchar(void)
{
  800ba1:	55                   	push   %ebp
  800ba2:	89 e5                	mov    %esp,%ebp
  800ba4:	83 ec 18             	sub    $0x18,%esp
	int c;
	while ((c = sys_cgetc()) == 0);
  800ba7:	e8 1f 1f 00 00       	call   802acb <sys_cgetc>
  800bac:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800baf:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  800bb3:	74 f2                	je     800ba7 <getchar+0x6>
	return c;
  800bb5:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800bb8:	c9                   	leave  
  800bb9:	c3                   	ret    

00800bba <iscons>:

int iscons(int fdnum)
{
  800bba:	55                   	push   %ebp
  800bbb:	89 e5                	mov    %esp,%ebp
	// used by readline
	return 1;
  800bbd:	b8 01 00 00 00       	mov    $0x1,%eax
}
  800bc2:	5d                   	pop    %ebp
  800bc3:	c3                   	ret    

00800bc4 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  800bc4:	55                   	push   %ebp
  800bc5:	89 e5                	mov    %esp,%ebp
  800bc7:	57                   	push   %edi
  800bc8:	56                   	push   %esi
  800bc9:	53                   	push   %ebx
  800bca:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  800bd0:	e8 87 21 00 00       	call   802d5c <sys_getenvindex>
  800bd5:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800bd8:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800bdb:	89 d0                	mov    %edx,%eax
  800bdd:	c1 e0 03             	shl    $0x3,%eax
  800be0:	01 d0                	add    %edx,%eax
  800be2:	c1 e0 07             	shl    $0x7,%eax
  800be5:	01 d0                	add    %edx,%eax
  800be7:	c1 e0 02             	shl    $0x2,%eax
  800bea:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800bef:	a3 20 50 80 00       	mov    %eax,0x805020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800bf4:	a1 20 50 80 00       	mov    0x805020,%eax
  800bf9:	8a 40 18             	mov    0x18(%eax),%al
  800bfc:	84 c0                	test   %al,%al
  800bfe:	74 0d                	je     800c0d <libmain+0x49>
		binaryname = myEnv->prog_name;
  800c00:	a1 20 50 80 00       	mov    0x805020,%eax
  800c05:	83 c0 18             	add    $0x18,%eax
  800c08:	a3 04 50 80 00       	mov    %eax,0x805004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  800c0d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800c11:	7e 0a                	jle    800c1d <libmain+0x59>
		binaryname = argv[0];
  800c13:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c16:	8b 00                	mov    (%eax),%eax
  800c18:	a3 04 50 80 00       	mov    %eax,0x805004

	// call user main routine
	_main(argc, argv);
  800c1d:	83 ec 08             	sub    $0x8,%esp
  800c20:	ff 75 0c             	pushl  0xc(%ebp)
  800c23:	ff 75 08             	pushl  0x8(%ebp)
  800c26:	e8 ef f5 ff ff       	call   80021a <_main>
  800c2b:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  800c2e:	a1 00 50 80 00       	mov    0x805000,%eax
  800c33:	85 c0                	test   %eax,%eax
  800c35:	0f 84 d4 01 00 00    	je     800e0f <libmain+0x24b>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800c3b:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800c41:	bb 6f 47 80 00       	mov    $0x80476f,%ebx
  800c46:	ba 0e 00 00 00       	mov    $0xe,%edx
  800c4b:	89 c7                	mov    %eax,%edi
  800c4d:	89 de                	mov    %ebx,%esi
  800c4f:	89 d1                	mov    %edx,%ecx
  800c51:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800c53:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  800c59:	b9 56 00 00 00       	mov    $0x56,%ecx
  800c5e:	b0 00                	mov    $0x0,%al
  800c60:	89 d7                	mov    %edx,%edi
  800c62:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  800c64:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  800c6b:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800c6e:	83 ec 08             	sub    $0x8,%esp
  800c71:	50                   	push   %eax
  800c72:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800c78:	50                   	push   %eax
  800c79:	e8 de 22 00 00       	call   802f5c <sys_utilities>
  800c7e:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800c81:	e8 5e 1e 00 00       	call   802ae4 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800c86:	83 ec 0c             	sub    $0xc,%esp
  800c89:	68 0c 46 80 00       	push   $0x80460c
  800c8e:	e8 7c 04 00 00       	call   80110f <cprintf>
  800c93:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800c96:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800c99:	85 c0                	test   %eax,%eax
  800c9b:	74 58                	je     800cf5 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800c9d:	e8 d8 22 00 00       	call   802f7a <sys_get_optimal_num_faults>
  800ca2:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800ca5:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800cab:	bb d3 47 80 00       	mov    $0x8047d3,%ebx
  800cb0:	ba 11 00 00 00       	mov    $0x11,%edx
  800cb5:	89 c7                	mov    %eax,%edi
  800cb7:	89 de                	mov    %ebx,%esi
  800cb9:	89 d1                	mov    %edx,%ecx
  800cbb:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800cbd:	8d 55 85             	lea    -0x7b(%ebp),%edx
  800cc0:	b9 53 00 00 00       	mov    $0x53,%ecx
  800cc5:	b0 00                	mov    $0x0,%al
  800cc7:	89 d7                	mov    %edx,%edi
  800cc9:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  800ccb:	83 ec 08             	sub    $0x8,%esp
  800cce:	ff 75 dc             	pushl  -0x24(%ebp)
  800cd1:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800cd7:	50                   	push   %eax
  800cd8:	e8 7f 22 00 00       	call   802f5c <sys_utilities>
  800cdd:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800ce0:	83 ec 08             	sub    $0x8,%esp
  800ce3:	ff 75 dc             	pushl  -0x24(%ebp)
  800ce6:	68 34 46 80 00       	push   $0x804634
  800ceb:	e8 1f 04 00 00       	call   80110f <cprintf>
  800cf0:	83 c4 10             	add    $0x10,%esp
  800cf3:	eb 59                	jmp    800d4e <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800cf5:	a1 20 50 80 00       	mov    0x805020,%eax
  800cfa:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  800d00:	a1 20 50 80 00       	mov    0x805020,%eax
  800d05:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800d0b:	83 ec 04             	sub    $0x4,%esp
  800d0e:	52                   	push   %edx
  800d0f:	50                   	push   %eax
  800d10:	68 58 46 80 00       	push   $0x804658
  800d15:	e8 f5 03 00 00       	call   80110f <cprintf>
  800d1a:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800d1d:	a1 20 50 80 00       	mov    0x805020,%eax
  800d22:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  800d28:	a1 20 50 80 00       	mov    0x805020,%eax
  800d2d:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  800d33:	a1 20 50 80 00       	mov    0x805020,%eax
  800d38:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  800d3e:	51                   	push   %ecx
  800d3f:	52                   	push   %edx
  800d40:	50                   	push   %eax
  800d41:	68 84 46 80 00       	push   $0x804684
  800d46:	e8 c4 03 00 00       	call   80110f <cprintf>
  800d4b:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800d4e:	a1 20 50 80 00       	mov    0x805020,%eax
  800d53:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  800d59:	83 ec 08             	sub    $0x8,%esp
  800d5c:	50                   	push   %eax
  800d5d:	68 e1 46 80 00       	push   $0x8046e1
  800d62:	e8 a8 03 00 00       	call   80110f <cprintf>
  800d67:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800d6a:	83 ec 0c             	sub    $0xc,%esp
  800d6d:	68 fa 46 80 00       	push   $0x8046fa
  800d72:	e8 98 03 00 00       	call   80110f <cprintf>
  800d77:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800d7a:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800d81:	eb 29                	jmp    800dac <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800d83:	a1 20 50 80 00       	mov    0x805020,%eax
  800d88:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800d8b:	81 c2 74 04 00 00    	add    $0x474,%edx
  800d91:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  800d95:	83 ec 04             	sub    $0x4,%esp
  800d98:	50                   	push   %eax
  800d99:	ff 75 e4             	pushl  -0x1c(%ebp)
  800d9c:	68 16 47 80 00       	push   $0x804716
  800da1:	e8 69 03 00 00       	call   80110f <cprintf>
  800da6:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800da9:	ff 45 e4             	incl   -0x1c(%ebp)
  800dac:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800db0:	7e d1                	jle    800d83 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800db2:	83 ec 0c             	sub    $0xc,%esp
  800db5:	68 25 47 80 00       	push   $0x804725
  800dba:	e8 50 03 00 00       	call   80110f <cprintf>
  800dbf:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800dc2:	a1 20 50 80 00       	mov    0x805020,%eax
  800dc7:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  800dcd:	83 ec 08             	sub    $0x8,%esp
  800dd0:	50                   	push   %eax
  800dd1:	68 2c 47 80 00       	push   $0x80472c
  800dd6:	e8 34 03 00 00       	call   80110f <cprintf>
  800ddb:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800dde:	a1 20 50 80 00       	mov    0x805020,%eax
  800de3:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  800de9:	83 ec 08             	sub    $0x8,%esp
  800dec:	50                   	push   %eax
  800ded:	68 4c 47 80 00       	push   $0x80474c
  800df2:	e8 18 03 00 00       	call   80110f <cprintf>
  800df7:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800dfa:	83 ec 0c             	sub    $0xc,%esp
  800dfd:	68 0c 46 80 00       	push   $0x80460c
  800e02:	e8 08 03 00 00       	call   80110f <cprintf>
  800e07:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800e0a:	e8 ef 1c 00 00       	call   802afe <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800e0f:	e8 1f 00 00 00       	call   800e33 <exit>
}
  800e14:	90                   	nop
  800e15:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800e18:	5b                   	pop    %ebx
  800e19:	5e                   	pop    %esi
  800e1a:	5f                   	pop    %edi
  800e1b:	5d                   	pop    %ebp
  800e1c:	c3                   	ret    

00800e1d <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800e1d:	55                   	push   %ebp
  800e1e:	89 e5                	mov    %esp,%ebp
  800e20:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800e23:	83 ec 0c             	sub    $0xc,%esp
  800e26:	6a 00                	push   $0x0
  800e28:	e8 fb 1e 00 00       	call   802d28 <sys_destroy_env>
  800e2d:	83 c4 10             	add    $0x10,%esp
}
  800e30:	90                   	nop
  800e31:	c9                   	leave  
  800e32:	c3                   	ret    

00800e33 <exit>:

void
exit(void)
{
  800e33:	55                   	push   %ebp
  800e34:	89 e5                	mov    %esp,%ebp
  800e36:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800e39:	e8 50 1f 00 00       	call   802d8e <sys_exit_env>
}
  800e3e:	90                   	nop
  800e3f:	c9                   	leave  
  800e40:	c3                   	ret    

00800e41 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  800e41:	55                   	push   %ebp
  800e42:	89 e5                	mov    %esp,%ebp
  800e44:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  800e47:	8d 45 10             	lea    0x10(%ebp),%eax
  800e4a:	83 c0 04             	add    $0x4,%eax
  800e4d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  800e50:	a1 28 51 80 00       	mov    0x805128,%eax
  800e55:	85 c0                	test   %eax,%eax
  800e57:	74 16                	je     800e6f <_panic+0x2e>
		cprintf("%s: ", argv0);
  800e59:	a1 28 51 80 00       	mov    0x805128,%eax
  800e5e:	83 ec 08             	sub    $0x8,%esp
  800e61:	50                   	push   %eax
  800e62:	68 38 48 80 00       	push   $0x804838
  800e67:	e8 a3 02 00 00       	call   80110f <cprintf>
  800e6c:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800e6f:	a1 04 50 80 00       	mov    0x805004,%eax
  800e74:	83 ec 0c             	sub    $0xc,%esp
  800e77:	ff 75 0c             	pushl  0xc(%ebp)
  800e7a:	ff 75 08             	pushl  0x8(%ebp)
  800e7d:	50                   	push   %eax
  800e7e:	68 40 48 80 00       	push   $0x804840
  800e83:	6a 74                	push   $0x74
  800e85:	e8 b2 02 00 00       	call   80113c <cprintf_colored>
  800e8a:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  800e8d:	8b 45 10             	mov    0x10(%ebp),%eax
  800e90:	83 ec 08             	sub    $0x8,%esp
  800e93:	ff 75 f4             	pushl  -0xc(%ebp)
  800e96:	50                   	push   %eax
  800e97:	e8 04 02 00 00       	call   8010a0 <vcprintf>
  800e9c:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  800e9f:	83 ec 08             	sub    $0x8,%esp
  800ea2:	6a 00                	push   $0x0
  800ea4:	68 68 48 80 00       	push   $0x804868
  800ea9:	e8 f2 01 00 00       	call   8010a0 <vcprintf>
  800eae:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  800eb1:	e8 7d ff ff ff       	call   800e33 <exit>

	// should not return here
	while (1) ;
  800eb6:	eb fe                	jmp    800eb6 <_panic+0x75>

00800eb8 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800eb8:	55                   	push   %ebp
  800eb9:	89 e5                	mov    %esp,%ebp
  800ebb:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800ebe:	a1 20 50 80 00       	mov    0x805020,%eax
  800ec3:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800ec9:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ecc:	39 c2                	cmp    %eax,%edx
  800ece:	74 14                	je     800ee4 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800ed0:	83 ec 04             	sub    $0x4,%esp
  800ed3:	68 6c 48 80 00       	push   $0x80486c
  800ed8:	6a 26                	push   $0x26
  800eda:	68 b8 48 80 00       	push   $0x8048b8
  800edf:	e8 5d ff ff ff       	call   800e41 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800ee4:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800eeb:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800ef2:	e9 c5 00 00 00       	jmp    800fbc <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800ef7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800efa:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800f01:	8b 45 08             	mov    0x8(%ebp),%eax
  800f04:	01 d0                	add    %edx,%eax
  800f06:	8b 00                	mov    (%eax),%eax
  800f08:	85 c0                	test   %eax,%eax
  800f0a:	75 08                	jne    800f14 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800f0c:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800f0f:	e9 a5 00 00 00       	jmp    800fb9 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800f14:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800f1b:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800f22:	eb 69                	jmp    800f8d <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800f24:	a1 20 50 80 00       	mov    0x805020,%eax
  800f29:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800f2f:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800f32:	89 d0                	mov    %edx,%eax
  800f34:	01 c0                	add    %eax,%eax
  800f36:	01 d0                	add    %edx,%eax
  800f38:	c1 e0 03             	shl    $0x3,%eax
  800f3b:	01 c8                	add    %ecx,%eax
  800f3d:	8a 40 04             	mov    0x4(%eax),%al
  800f40:	84 c0                	test   %al,%al
  800f42:	75 46                	jne    800f8a <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800f44:	a1 20 50 80 00       	mov    0x805020,%eax
  800f49:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800f4f:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800f52:	89 d0                	mov    %edx,%eax
  800f54:	01 c0                	add    %eax,%eax
  800f56:	01 d0                	add    %edx,%eax
  800f58:	c1 e0 03             	shl    $0x3,%eax
  800f5b:	01 c8                	add    %ecx,%eax
  800f5d:	8b 00                	mov    (%eax),%eax
  800f5f:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800f62:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800f65:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800f6a:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800f6c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f6f:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800f76:	8b 45 08             	mov    0x8(%ebp),%eax
  800f79:	01 c8                	add    %ecx,%eax
  800f7b:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800f7d:	39 c2                	cmp    %eax,%edx
  800f7f:	75 09                	jne    800f8a <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800f81:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800f88:	eb 15                	jmp    800f9f <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800f8a:	ff 45 e8             	incl   -0x18(%ebp)
  800f8d:	a1 20 50 80 00       	mov    0x805020,%eax
  800f92:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800f98:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800f9b:	39 c2                	cmp    %eax,%edx
  800f9d:	77 85                	ja     800f24 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800f9f:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800fa3:	75 14                	jne    800fb9 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  800fa5:	83 ec 04             	sub    $0x4,%esp
  800fa8:	68 c4 48 80 00       	push   $0x8048c4
  800fad:	6a 3a                	push   $0x3a
  800faf:	68 b8 48 80 00       	push   $0x8048b8
  800fb4:	e8 88 fe ff ff       	call   800e41 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800fb9:	ff 45 f0             	incl   -0x10(%ebp)
  800fbc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fbf:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800fc2:	0f 8c 2f ff ff ff    	jl     800ef7 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800fc8:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800fcf:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800fd6:	eb 26                	jmp    800ffe <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800fd8:	a1 20 50 80 00       	mov    0x805020,%eax
  800fdd:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800fe3:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800fe6:	89 d0                	mov    %edx,%eax
  800fe8:	01 c0                	add    %eax,%eax
  800fea:	01 d0                	add    %edx,%eax
  800fec:	c1 e0 03             	shl    $0x3,%eax
  800fef:	01 c8                	add    %ecx,%eax
  800ff1:	8a 40 04             	mov    0x4(%eax),%al
  800ff4:	3c 01                	cmp    $0x1,%al
  800ff6:	75 03                	jne    800ffb <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800ff8:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800ffb:	ff 45 e0             	incl   -0x20(%ebp)
  800ffe:	a1 20 50 80 00       	mov    0x805020,%eax
  801003:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801009:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80100c:	39 c2                	cmp    %eax,%edx
  80100e:	77 c8                	ja     800fd8 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  801010:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801013:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  801016:	74 14                	je     80102c <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  801018:	83 ec 04             	sub    $0x4,%esp
  80101b:	68 18 49 80 00       	push   $0x804918
  801020:	6a 44                	push   $0x44
  801022:	68 b8 48 80 00       	push   $0x8048b8
  801027:	e8 15 fe ff ff       	call   800e41 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  80102c:	90                   	nop
  80102d:	c9                   	leave  
  80102e:	c3                   	ret    

0080102f <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  80102f:	55                   	push   %ebp
  801030:	89 e5                	mov    %esp,%ebp
  801032:	53                   	push   %ebx
  801033:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  801036:	8b 45 0c             	mov    0xc(%ebp),%eax
  801039:	8b 00                	mov    (%eax),%eax
  80103b:	8d 48 01             	lea    0x1(%eax),%ecx
  80103e:	8b 55 0c             	mov    0xc(%ebp),%edx
  801041:	89 0a                	mov    %ecx,(%edx)
  801043:	8b 55 08             	mov    0x8(%ebp),%edx
  801046:	88 d1                	mov    %dl,%cl
  801048:	8b 55 0c             	mov    0xc(%ebp),%edx
  80104b:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  80104f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801052:	8b 00                	mov    (%eax),%eax
  801054:	3d ff 00 00 00       	cmp    $0xff,%eax
  801059:	75 30                	jne    80108b <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  80105b:	8b 15 2c 51 80 00    	mov    0x80512c,%edx
  801061:	a0 40 50 80 00       	mov    0x805040,%al
  801066:	0f b6 c0             	movzbl %al,%eax
  801069:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80106c:	8b 09                	mov    (%ecx),%ecx
  80106e:	89 cb                	mov    %ecx,%ebx
  801070:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  801073:	83 c1 08             	add    $0x8,%ecx
  801076:	52                   	push   %edx
  801077:	50                   	push   %eax
  801078:	53                   	push   %ebx
  801079:	51                   	push   %ecx
  80107a:	e8 21 1a 00 00       	call   802aa0 <sys_cputs>
  80107f:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  801082:	8b 45 0c             	mov    0xc(%ebp),%eax
  801085:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  80108b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80108e:	8b 40 04             	mov    0x4(%eax),%eax
  801091:	8d 50 01             	lea    0x1(%eax),%edx
  801094:	8b 45 0c             	mov    0xc(%ebp),%eax
  801097:	89 50 04             	mov    %edx,0x4(%eax)
}
  80109a:	90                   	nop
  80109b:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80109e:	c9                   	leave  
  80109f:	c3                   	ret    

008010a0 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  8010a0:	55                   	push   %ebp
  8010a1:	89 e5                	mov    %esp,%ebp
  8010a3:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  8010a9:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  8010b0:	00 00 00 
	b.cnt = 0;
  8010b3:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  8010ba:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  8010bd:	ff 75 0c             	pushl  0xc(%ebp)
  8010c0:	ff 75 08             	pushl  0x8(%ebp)
  8010c3:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8010c9:	50                   	push   %eax
  8010ca:	68 2f 10 80 00       	push   $0x80102f
  8010cf:	e8 5a 02 00 00       	call   80132e <vprintfmt>
  8010d4:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  8010d7:	8b 15 2c 51 80 00    	mov    0x80512c,%edx
  8010dd:	a0 40 50 80 00       	mov    0x805040,%al
  8010e2:	0f b6 c0             	movzbl %al,%eax
  8010e5:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  8010eb:	52                   	push   %edx
  8010ec:	50                   	push   %eax
  8010ed:	51                   	push   %ecx
  8010ee:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8010f4:	83 c0 08             	add    $0x8,%eax
  8010f7:	50                   	push   %eax
  8010f8:	e8 a3 19 00 00       	call   802aa0 <sys_cputs>
  8010fd:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  801100:	c6 05 40 50 80 00 00 	movb   $0x0,0x805040
	return b.cnt;
  801107:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  80110d:	c9                   	leave  
  80110e:	c3                   	ret    

0080110f <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  80110f:	55                   	push   %ebp
  801110:	89 e5                	mov    %esp,%ebp
  801112:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  801115:	c6 05 40 50 80 00 01 	movb   $0x1,0x805040
	va_start(ap, fmt);
  80111c:	8d 45 0c             	lea    0xc(%ebp),%eax
  80111f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  801122:	8b 45 08             	mov    0x8(%ebp),%eax
  801125:	83 ec 08             	sub    $0x8,%esp
  801128:	ff 75 f4             	pushl  -0xc(%ebp)
  80112b:	50                   	push   %eax
  80112c:	e8 6f ff ff ff       	call   8010a0 <vcprintf>
  801131:	83 c4 10             	add    $0x10,%esp
  801134:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  801137:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80113a:	c9                   	leave  
  80113b:	c3                   	ret    

0080113c <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  80113c:	55                   	push   %ebp
  80113d:	89 e5                	mov    %esp,%ebp
  80113f:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  801142:	c6 05 40 50 80 00 01 	movb   $0x1,0x805040
	curTextClr = (textClr << 8) ; //set text color by the given value
  801149:	8b 45 08             	mov    0x8(%ebp),%eax
  80114c:	c1 e0 08             	shl    $0x8,%eax
  80114f:	a3 2c 51 80 00       	mov    %eax,0x80512c
	va_start(ap, fmt);
  801154:	8d 45 0c             	lea    0xc(%ebp),%eax
  801157:	83 c0 04             	add    $0x4,%eax
  80115a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  80115d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801160:	83 ec 08             	sub    $0x8,%esp
  801163:	ff 75 f4             	pushl  -0xc(%ebp)
  801166:	50                   	push   %eax
  801167:	e8 34 ff ff ff       	call   8010a0 <vcprintf>
  80116c:	83 c4 10             	add    $0x10,%esp
  80116f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  801172:	c7 05 2c 51 80 00 00 	movl   $0x700,0x80512c
  801179:	07 00 00 

	return cnt;
  80117c:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80117f:	c9                   	leave  
  801180:	c3                   	ret    

00801181 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  801181:	55                   	push   %ebp
  801182:	89 e5                	mov    %esp,%ebp
  801184:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  801187:	e8 58 19 00 00       	call   802ae4 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  80118c:	8d 45 0c             	lea    0xc(%ebp),%eax
  80118f:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  801192:	8b 45 08             	mov    0x8(%ebp),%eax
  801195:	83 ec 08             	sub    $0x8,%esp
  801198:	ff 75 f4             	pushl  -0xc(%ebp)
  80119b:	50                   	push   %eax
  80119c:	e8 ff fe ff ff       	call   8010a0 <vcprintf>
  8011a1:	83 c4 10             	add    $0x10,%esp
  8011a4:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  8011a7:	e8 52 19 00 00       	call   802afe <sys_unlock_cons>
	return cnt;
  8011ac:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8011af:	c9                   	leave  
  8011b0:	c3                   	ret    

008011b1 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  8011b1:	55                   	push   %ebp
  8011b2:	89 e5                	mov    %esp,%ebp
  8011b4:	53                   	push   %ebx
  8011b5:	83 ec 14             	sub    $0x14,%esp
  8011b8:	8b 45 10             	mov    0x10(%ebp),%eax
  8011bb:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8011be:	8b 45 14             	mov    0x14(%ebp),%eax
  8011c1:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  8011c4:	8b 45 18             	mov    0x18(%ebp),%eax
  8011c7:	ba 00 00 00 00       	mov    $0x0,%edx
  8011cc:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8011cf:	77 55                	ja     801226 <printnum+0x75>
  8011d1:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8011d4:	72 05                	jb     8011db <printnum+0x2a>
  8011d6:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8011d9:	77 4b                	ja     801226 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  8011db:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8011de:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8011e1:	8b 45 18             	mov    0x18(%ebp),%eax
  8011e4:	ba 00 00 00 00       	mov    $0x0,%edx
  8011e9:	52                   	push   %edx
  8011ea:	50                   	push   %eax
  8011eb:	ff 75 f4             	pushl  -0xc(%ebp)
  8011ee:	ff 75 f0             	pushl  -0x10(%ebp)
  8011f1:	e8 ba 2e 00 00       	call   8040b0 <__udivdi3>
  8011f6:	83 c4 10             	add    $0x10,%esp
  8011f9:	83 ec 04             	sub    $0x4,%esp
  8011fc:	ff 75 20             	pushl  0x20(%ebp)
  8011ff:	53                   	push   %ebx
  801200:	ff 75 18             	pushl  0x18(%ebp)
  801203:	52                   	push   %edx
  801204:	50                   	push   %eax
  801205:	ff 75 0c             	pushl  0xc(%ebp)
  801208:	ff 75 08             	pushl  0x8(%ebp)
  80120b:	e8 a1 ff ff ff       	call   8011b1 <printnum>
  801210:	83 c4 20             	add    $0x20,%esp
  801213:	eb 1a                	jmp    80122f <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  801215:	83 ec 08             	sub    $0x8,%esp
  801218:	ff 75 0c             	pushl  0xc(%ebp)
  80121b:	ff 75 20             	pushl  0x20(%ebp)
  80121e:	8b 45 08             	mov    0x8(%ebp),%eax
  801221:	ff d0                	call   *%eax
  801223:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  801226:	ff 4d 1c             	decl   0x1c(%ebp)
  801229:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  80122d:	7f e6                	jg     801215 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  80122f:	8b 4d 18             	mov    0x18(%ebp),%ecx
  801232:	bb 00 00 00 00       	mov    $0x0,%ebx
  801237:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80123a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80123d:	53                   	push   %ebx
  80123e:	51                   	push   %ecx
  80123f:	52                   	push   %edx
  801240:	50                   	push   %eax
  801241:	e8 7a 2f 00 00       	call   8041c0 <__umoddi3>
  801246:	83 c4 10             	add    $0x10,%esp
  801249:	05 94 4b 80 00       	add    $0x804b94,%eax
  80124e:	8a 00                	mov    (%eax),%al
  801250:	0f be c0             	movsbl %al,%eax
  801253:	83 ec 08             	sub    $0x8,%esp
  801256:	ff 75 0c             	pushl  0xc(%ebp)
  801259:	50                   	push   %eax
  80125a:	8b 45 08             	mov    0x8(%ebp),%eax
  80125d:	ff d0                	call   *%eax
  80125f:	83 c4 10             	add    $0x10,%esp
}
  801262:	90                   	nop
  801263:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801266:	c9                   	leave  
  801267:	c3                   	ret    

00801268 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  801268:	55                   	push   %ebp
  801269:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80126b:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80126f:	7e 1c                	jle    80128d <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  801271:	8b 45 08             	mov    0x8(%ebp),%eax
  801274:	8b 00                	mov    (%eax),%eax
  801276:	8d 50 08             	lea    0x8(%eax),%edx
  801279:	8b 45 08             	mov    0x8(%ebp),%eax
  80127c:	89 10                	mov    %edx,(%eax)
  80127e:	8b 45 08             	mov    0x8(%ebp),%eax
  801281:	8b 00                	mov    (%eax),%eax
  801283:	83 e8 08             	sub    $0x8,%eax
  801286:	8b 50 04             	mov    0x4(%eax),%edx
  801289:	8b 00                	mov    (%eax),%eax
  80128b:	eb 40                	jmp    8012cd <getuint+0x65>
	else if (lflag)
  80128d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801291:	74 1e                	je     8012b1 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  801293:	8b 45 08             	mov    0x8(%ebp),%eax
  801296:	8b 00                	mov    (%eax),%eax
  801298:	8d 50 04             	lea    0x4(%eax),%edx
  80129b:	8b 45 08             	mov    0x8(%ebp),%eax
  80129e:	89 10                	mov    %edx,(%eax)
  8012a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8012a3:	8b 00                	mov    (%eax),%eax
  8012a5:	83 e8 04             	sub    $0x4,%eax
  8012a8:	8b 00                	mov    (%eax),%eax
  8012aa:	ba 00 00 00 00       	mov    $0x0,%edx
  8012af:	eb 1c                	jmp    8012cd <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  8012b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8012b4:	8b 00                	mov    (%eax),%eax
  8012b6:	8d 50 04             	lea    0x4(%eax),%edx
  8012b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8012bc:	89 10                	mov    %edx,(%eax)
  8012be:	8b 45 08             	mov    0x8(%ebp),%eax
  8012c1:	8b 00                	mov    (%eax),%eax
  8012c3:	83 e8 04             	sub    $0x4,%eax
  8012c6:	8b 00                	mov    (%eax),%eax
  8012c8:	ba 00 00 00 00       	mov    $0x0,%edx
}
  8012cd:	5d                   	pop    %ebp
  8012ce:	c3                   	ret    

008012cf <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  8012cf:	55                   	push   %ebp
  8012d0:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8012d2:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8012d6:	7e 1c                	jle    8012f4 <getint+0x25>
		return va_arg(*ap, long long);
  8012d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8012db:	8b 00                	mov    (%eax),%eax
  8012dd:	8d 50 08             	lea    0x8(%eax),%edx
  8012e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8012e3:	89 10                	mov    %edx,(%eax)
  8012e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8012e8:	8b 00                	mov    (%eax),%eax
  8012ea:	83 e8 08             	sub    $0x8,%eax
  8012ed:	8b 50 04             	mov    0x4(%eax),%edx
  8012f0:	8b 00                	mov    (%eax),%eax
  8012f2:	eb 38                	jmp    80132c <getint+0x5d>
	else if (lflag)
  8012f4:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8012f8:	74 1a                	je     801314 <getint+0x45>
		return va_arg(*ap, long);
  8012fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8012fd:	8b 00                	mov    (%eax),%eax
  8012ff:	8d 50 04             	lea    0x4(%eax),%edx
  801302:	8b 45 08             	mov    0x8(%ebp),%eax
  801305:	89 10                	mov    %edx,(%eax)
  801307:	8b 45 08             	mov    0x8(%ebp),%eax
  80130a:	8b 00                	mov    (%eax),%eax
  80130c:	83 e8 04             	sub    $0x4,%eax
  80130f:	8b 00                	mov    (%eax),%eax
  801311:	99                   	cltd   
  801312:	eb 18                	jmp    80132c <getint+0x5d>
	else
		return va_arg(*ap, int);
  801314:	8b 45 08             	mov    0x8(%ebp),%eax
  801317:	8b 00                	mov    (%eax),%eax
  801319:	8d 50 04             	lea    0x4(%eax),%edx
  80131c:	8b 45 08             	mov    0x8(%ebp),%eax
  80131f:	89 10                	mov    %edx,(%eax)
  801321:	8b 45 08             	mov    0x8(%ebp),%eax
  801324:	8b 00                	mov    (%eax),%eax
  801326:	83 e8 04             	sub    $0x4,%eax
  801329:	8b 00                	mov    (%eax),%eax
  80132b:	99                   	cltd   
}
  80132c:	5d                   	pop    %ebp
  80132d:	c3                   	ret    

0080132e <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  80132e:	55                   	push   %ebp
  80132f:	89 e5                	mov    %esp,%ebp
  801331:	56                   	push   %esi
  801332:	53                   	push   %ebx
  801333:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  801336:	eb 17                	jmp    80134f <vprintfmt+0x21>
			if (ch == '\0')
  801338:	85 db                	test   %ebx,%ebx
  80133a:	0f 84 c1 03 00 00    	je     801701 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  801340:	83 ec 08             	sub    $0x8,%esp
  801343:	ff 75 0c             	pushl  0xc(%ebp)
  801346:	53                   	push   %ebx
  801347:	8b 45 08             	mov    0x8(%ebp),%eax
  80134a:	ff d0                	call   *%eax
  80134c:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  80134f:	8b 45 10             	mov    0x10(%ebp),%eax
  801352:	8d 50 01             	lea    0x1(%eax),%edx
  801355:	89 55 10             	mov    %edx,0x10(%ebp)
  801358:	8a 00                	mov    (%eax),%al
  80135a:	0f b6 d8             	movzbl %al,%ebx
  80135d:	83 fb 25             	cmp    $0x25,%ebx
  801360:	75 d6                	jne    801338 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  801362:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  801366:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  80136d:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  801374:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  80137b:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  801382:	8b 45 10             	mov    0x10(%ebp),%eax
  801385:	8d 50 01             	lea    0x1(%eax),%edx
  801388:	89 55 10             	mov    %edx,0x10(%ebp)
  80138b:	8a 00                	mov    (%eax),%al
  80138d:	0f b6 d8             	movzbl %al,%ebx
  801390:	8d 43 dd             	lea    -0x23(%ebx),%eax
  801393:	83 f8 5b             	cmp    $0x5b,%eax
  801396:	0f 87 3d 03 00 00    	ja     8016d9 <vprintfmt+0x3ab>
  80139c:	8b 04 85 b8 4b 80 00 	mov    0x804bb8(,%eax,4),%eax
  8013a3:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  8013a5:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  8013a9:	eb d7                	jmp    801382 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  8013ab:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  8013af:	eb d1                	jmp    801382 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8013b1:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  8013b8:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8013bb:	89 d0                	mov    %edx,%eax
  8013bd:	c1 e0 02             	shl    $0x2,%eax
  8013c0:	01 d0                	add    %edx,%eax
  8013c2:	01 c0                	add    %eax,%eax
  8013c4:	01 d8                	add    %ebx,%eax
  8013c6:	83 e8 30             	sub    $0x30,%eax
  8013c9:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  8013cc:	8b 45 10             	mov    0x10(%ebp),%eax
  8013cf:	8a 00                	mov    (%eax),%al
  8013d1:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  8013d4:	83 fb 2f             	cmp    $0x2f,%ebx
  8013d7:	7e 3e                	jle    801417 <vprintfmt+0xe9>
  8013d9:	83 fb 39             	cmp    $0x39,%ebx
  8013dc:	7f 39                	jg     801417 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8013de:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  8013e1:	eb d5                	jmp    8013b8 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  8013e3:	8b 45 14             	mov    0x14(%ebp),%eax
  8013e6:	83 c0 04             	add    $0x4,%eax
  8013e9:	89 45 14             	mov    %eax,0x14(%ebp)
  8013ec:	8b 45 14             	mov    0x14(%ebp),%eax
  8013ef:	83 e8 04             	sub    $0x4,%eax
  8013f2:	8b 00                	mov    (%eax),%eax
  8013f4:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  8013f7:	eb 1f                	jmp    801418 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  8013f9:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8013fd:	79 83                	jns    801382 <vprintfmt+0x54>
				width = 0;
  8013ff:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  801406:	e9 77 ff ff ff       	jmp    801382 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  80140b:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  801412:	e9 6b ff ff ff       	jmp    801382 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  801417:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  801418:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80141c:	0f 89 60 ff ff ff    	jns    801382 <vprintfmt+0x54>
				width = precision, precision = -1;
  801422:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801425:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  801428:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  80142f:	e9 4e ff ff ff       	jmp    801382 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  801434:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  801437:	e9 46 ff ff ff       	jmp    801382 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  80143c:	8b 45 14             	mov    0x14(%ebp),%eax
  80143f:	83 c0 04             	add    $0x4,%eax
  801442:	89 45 14             	mov    %eax,0x14(%ebp)
  801445:	8b 45 14             	mov    0x14(%ebp),%eax
  801448:	83 e8 04             	sub    $0x4,%eax
  80144b:	8b 00                	mov    (%eax),%eax
  80144d:	83 ec 08             	sub    $0x8,%esp
  801450:	ff 75 0c             	pushl  0xc(%ebp)
  801453:	50                   	push   %eax
  801454:	8b 45 08             	mov    0x8(%ebp),%eax
  801457:	ff d0                	call   *%eax
  801459:	83 c4 10             	add    $0x10,%esp
			break;
  80145c:	e9 9b 02 00 00       	jmp    8016fc <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  801461:	8b 45 14             	mov    0x14(%ebp),%eax
  801464:	83 c0 04             	add    $0x4,%eax
  801467:	89 45 14             	mov    %eax,0x14(%ebp)
  80146a:	8b 45 14             	mov    0x14(%ebp),%eax
  80146d:	83 e8 04             	sub    $0x4,%eax
  801470:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  801472:	85 db                	test   %ebx,%ebx
  801474:	79 02                	jns    801478 <vprintfmt+0x14a>
				err = -err;
  801476:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  801478:	83 fb 64             	cmp    $0x64,%ebx
  80147b:	7f 0b                	jg     801488 <vprintfmt+0x15a>
  80147d:	8b 34 9d 00 4a 80 00 	mov    0x804a00(,%ebx,4),%esi
  801484:	85 f6                	test   %esi,%esi
  801486:	75 19                	jne    8014a1 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  801488:	53                   	push   %ebx
  801489:	68 a5 4b 80 00       	push   $0x804ba5
  80148e:	ff 75 0c             	pushl  0xc(%ebp)
  801491:	ff 75 08             	pushl  0x8(%ebp)
  801494:	e8 70 02 00 00       	call   801709 <printfmt>
  801499:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  80149c:	e9 5b 02 00 00       	jmp    8016fc <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  8014a1:	56                   	push   %esi
  8014a2:	68 ae 4b 80 00       	push   $0x804bae
  8014a7:	ff 75 0c             	pushl  0xc(%ebp)
  8014aa:	ff 75 08             	pushl  0x8(%ebp)
  8014ad:	e8 57 02 00 00       	call   801709 <printfmt>
  8014b2:	83 c4 10             	add    $0x10,%esp
			break;
  8014b5:	e9 42 02 00 00       	jmp    8016fc <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  8014ba:	8b 45 14             	mov    0x14(%ebp),%eax
  8014bd:	83 c0 04             	add    $0x4,%eax
  8014c0:	89 45 14             	mov    %eax,0x14(%ebp)
  8014c3:	8b 45 14             	mov    0x14(%ebp),%eax
  8014c6:	83 e8 04             	sub    $0x4,%eax
  8014c9:	8b 30                	mov    (%eax),%esi
  8014cb:	85 f6                	test   %esi,%esi
  8014cd:	75 05                	jne    8014d4 <vprintfmt+0x1a6>
				p = "(null)";
  8014cf:	be b1 4b 80 00       	mov    $0x804bb1,%esi
			if (width > 0 && padc != '-')
  8014d4:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8014d8:	7e 6d                	jle    801547 <vprintfmt+0x219>
  8014da:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  8014de:	74 67                	je     801547 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  8014e0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8014e3:	83 ec 08             	sub    $0x8,%esp
  8014e6:	50                   	push   %eax
  8014e7:	56                   	push   %esi
  8014e8:	e8 26 05 00 00       	call   801a13 <strnlen>
  8014ed:	83 c4 10             	add    $0x10,%esp
  8014f0:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  8014f3:	eb 16                	jmp    80150b <vprintfmt+0x1dd>
					putch(padc, putdat);
  8014f5:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  8014f9:	83 ec 08             	sub    $0x8,%esp
  8014fc:	ff 75 0c             	pushl  0xc(%ebp)
  8014ff:	50                   	push   %eax
  801500:	8b 45 08             	mov    0x8(%ebp),%eax
  801503:	ff d0                	call   *%eax
  801505:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  801508:	ff 4d e4             	decl   -0x1c(%ebp)
  80150b:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80150f:	7f e4                	jg     8014f5 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  801511:	eb 34                	jmp    801547 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  801513:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  801517:	74 1c                	je     801535 <vprintfmt+0x207>
  801519:	83 fb 1f             	cmp    $0x1f,%ebx
  80151c:	7e 05                	jle    801523 <vprintfmt+0x1f5>
  80151e:	83 fb 7e             	cmp    $0x7e,%ebx
  801521:	7e 12                	jle    801535 <vprintfmt+0x207>
					putch('?', putdat);
  801523:	83 ec 08             	sub    $0x8,%esp
  801526:	ff 75 0c             	pushl  0xc(%ebp)
  801529:	6a 3f                	push   $0x3f
  80152b:	8b 45 08             	mov    0x8(%ebp),%eax
  80152e:	ff d0                	call   *%eax
  801530:	83 c4 10             	add    $0x10,%esp
  801533:	eb 0f                	jmp    801544 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  801535:	83 ec 08             	sub    $0x8,%esp
  801538:	ff 75 0c             	pushl  0xc(%ebp)
  80153b:	53                   	push   %ebx
  80153c:	8b 45 08             	mov    0x8(%ebp),%eax
  80153f:	ff d0                	call   *%eax
  801541:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  801544:	ff 4d e4             	decl   -0x1c(%ebp)
  801547:	89 f0                	mov    %esi,%eax
  801549:	8d 70 01             	lea    0x1(%eax),%esi
  80154c:	8a 00                	mov    (%eax),%al
  80154e:	0f be d8             	movsbl %al,%ebx
  801551:	85 db                	test   %ebx,%ebx
  801553:	74 24                	je     801579 <vprintfmt+0x24b>
  801555:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  801559:	78 b8                	js     801513 <vprintfmt+0x1e5>
  80155b:	ff 4d e0             	decl   -0x20(%ebp)
  80155e:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  801562:	79 af                	jns    801513 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  801564:	eb 13                	jmp    801579 <vprintfmt+0x24b>
				putch(' ', putdat);
  801566:	83 ec 08             	sub    $0x8,%esp
  801569:	ff 75 0c             	pushl  0xc(%ebp)
  80156c:	6a 20                	push   $0x20
  80156e:	8b 45 08             	mov    0x8(%ebp),%eax
  801571:	ff d0                	call   *%eax
  801573:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  801576:	ff 4d e4             	decl   -0x1c(%ebp)
  801579:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80157d:	7f e7                	jg     801566 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  80157f:	e9 78 01 00 00       	jmp    8016fc <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  801584:	83 ec 08             	sub    $0x8,%esp
  801587:	ff 75 e8             	pushl  -0x18(%ebp)
  80158a:	8d 45 14             	lea    0x14(%ebp),%eax
  80158d:	50                   	push   %eax
  80158e:	e8 3c fd ff ff       	call   8012cf <getint>
  801593:	83 c4 10             	add    $0x10,%esp
  801596:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801599:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  80159c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80159f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8015a2:	85 d2                	test   %edx,%edx
  8015a4:	79 23                	jns    8015c9 <vprintfmt+0x29b>
				putch('-', putdat);
  8015a6:	83 ec 08             	sub    $0x8,%esp
  8015a9:	ff 75 0c             	pushl  0xc(%ebp)
  8015ac:	6a 2d                	push   $0x2d
  8015ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8015b1:	ff d0                	call   *%eax
  8015b3:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  8015b6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8015b9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8015bc:	f7 d8                	neg    %eax
  8015be:	83 d2 00             	adc    $0x0,%edx
  8015c1:	f7 da                	neg    %edx
  8015c3:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8015c6:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  8015c9:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8015d0:	e9 bc 00 00 00       	jmp    801691 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  8015d5:	83 ec 08             	sub    $0x8,%esp
  8015d8:	ff 75 e8             	pushl  -0x18(%ebp)
  8015db:	8d 45 14             	lea    0x14(%ebp),%eax
  8015de:	50                   	push   %eax
  8015df:	e8 84 fc ff ff       	call   801268 <getuint>
  8015e4:	83 c4 10             	add    $0x10,%esp
  8015e7:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8015ea:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  8015ed:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8015f4:	e9 98 00 00 00       	jmp    801691 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  8015f9:	83 ec 08             	sub    $0x8,%esp
  8015fc:	ff 75 0c             	pushl  0xc(%ebp)
  8015ff:	6a 58                	push   $0x58
  801601:	8b 45 08             	mov    0x8(%ebp),%eax
  801604:	ff d0                	call   *%eax
  801606:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  801609:	83 ec 08             	sub    $0x8,%esp
  80160c:	ff 75 0c             	pushl  0xc(%ebp)
  80160f:	6a 58                	push   $0x58
  801611:	8b 45 08             	mov    0x8(%ebp),%eax
  801614:	ff d0                	call   *%eax
  801616:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  801619:	83 ec 08             	sub    $0x8,%esp
  80161c:	ff 75 0c             	pushl  0xc(%ebp)
  80161f:	6a 58                	push   $0x58
  801621:	8b 45 08             	mov    0x8(%ebp),%eax
  801624:	ff d0                	call   *%eax
  801626:	83 c4 10             	add    $0x10,%esp
			break;
  801629:	e9 ce 00 00 00       	jmp    8016fc <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  80162e:	83 ec 08             	sub    $0x8,%esp
  801631:	ff 75 0c             	pushl  0xc(%ebp)
  801634:	6a 30                	push   $0x30
  801636:	8b 45 08             	mov    0x8(%ebp),%eax
  801639:	ff d0                	call   *%eax
  80163b:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  80163e:	83 ec 08             	sub    $0x8,%esp
  801641:	ff 75 0c             	pushl  0xc(%ebp)
  801644:	6a 78                	push   $0x78
  801646:	8b 45 08             	mov    0x8(%ebp),%eax
  801649:	ff d0                	call   *%eax
  80164b:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  80164e:	8b 45 14             	mov    0x14(%ebp),%eax
  801651:	83 c0 04             	add    $0x4,%eax
  801654:	89 45 14             	mov    %eax,0x14(%ebp)
  801657:	8b 45 14             	mov    0x14(%ebp),%eax
  80165a:	83 e8 04             	sub    $0x4,%eax
  80165d:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  80165f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801662:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  801669:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  801670:	eb 1f                	jmp    801691 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  801672:	83 ec 08             	sub    $0x8,%esp
  801675:	ff 75 e8             	pushl  -0x18(%ebp)
  801678:	8d 45 14             	lea    0x14(%ebp),%eax
  80167b:	50                   	push   %eax
  80167c:	e8 e7 fb ff ff       	call   801268 <getuint>
  801681:	83 c4 10             	add    $0x10,%esp
  801684:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801687:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  80168a:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  801691:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  801695:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801698:	83 ec 04             	sub    $0x4,%esp
  80169b:	52                   	push   %edx
  80169c:	ff 75 e4             	pushl  -0x1c(%ebp)
  80169f:	50                   	push   %eax
  8016a0:	ff 75 f4             	pushl  -0xc(%ebp)
  8016a3:	ff 75 f0             	pushl  -0x10(%ebp)
  8016a6:	ff 75 0c             	pushl  0xc(%ebp)
  8016a9:	ff 75 08             	pushl  0x8(%ebp)
  8016ac:	e8 00 fb ff ff       	call   8011b1 <printnum>
  8016b1:	83 c4 20             	add    $0x20,%esp
			break;
  8016b4:	eb 46                	jmp    8016fc <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  8016b6:	83 ec 08             	sub    $0x8,%esp
  8016b9:	ff 75 0c             	pushl  0xc(%ebp)
  8016bc:	53                   	push   %ebx
  8016bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8016c0:	ff d0                	call   *%eax
  8016c2:	83 c4 10             	add    $0x10,%esp
			break;
  8016c5:	eb 35                	jmp    8016fc <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  8016c7:	c6 05 40 50 80 00 00 	movb   $0x0,0x805040
			break;
  8016ce:	eb 2c                	jmp    8016fc <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  8016d0:	c6 05 40 50 80 00 01 	movb   $0x1,0x805040
			break;
  8016d7:	eb 23                	jmp    8016fc <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  8016d9:	83 ec 08             	sub    $0x8,%esp
  8016dc:	ff 75 0c             	pushl  0xc(%ebp)
  8016df:	6a 25                	push   $0x25
  8016e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8016e4:	ff d0                	call   *%eax
  8016e6:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  8016e9:	ff 4d 10             	decl   0x10(%ebp)
  8016ec:	eb 03                	jmp    8016f1 <vprintfmt+0x3c3>
  8016ee:	ff 4d 10             	decl   0x10(%ebp)
  8016f1:	8b 45 10             	mov    0x10(%ebp),%eax
  8016f4:	48                   	dec    %eax
  8016f5:	8a 00                	mov    (%eax),%al
  8016f7:	3c 25                	cmp    $0x25,%al
  8016f9:	75 f3                	jne    8016ee <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  8016fb:	90                   	nop
		}
	}
  8016fc:	e9 35 fc ff ff       	jmp    801336 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  801701:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  801702:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801705:	5b                   	pop    %ebx
  801706:	5e                   	pop    %esi
  801707:	5d                   	pop    %ebp
  801708:	c3                   	ret    

00801709 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  801709:	55                   	push   %ebp
  80170a:	89 e5                	mov    %esp,%ebp
  80170c:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  80170f:	8d 45 10             	lea    0x10(%ebp),%eax
  801712:	83 c0 04             	add    $0x4,%eax
  801715:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  801718:	8b 45 10             	mov    0x10(%ebp),%eax
  80171b:	ff 75 f4             	pushl  -0xc(%ebp)
  80171e:	50                   	push   %eax
  80171f:	ff 75 0c             	pushl  0xc(%ebp)
  801722:	ff 75 08             	pushl  0x8(%ebp)
  801725:	e8 04 fc ff ff       	call   80132e <vprintfmt>
  80172a:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  80172d:	90                   	nop
  80172e:	c9                   	leave  
  80172f:	c3                   	ret    

00801730 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  801730:	55                   	push   %ebp
  801731:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  801733:	8b 45 0c             	mov    0xc(%ebp),%eax
  801736:	8b 40 08             	mov    0x8(%eax),%eax
  801739:	8d 50 01             	lea    0x1(%eax),%edx
  80173c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80173f:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  801742:	8b 45 0c             	mov    0xc(%ebp),%eax
  801745:	8b 10                	mov    (%eax),%edx
  801747:	8b 45 0c             	mov    0xc(%ebp),%eax
  80174a:	8b 40 04             	mov    0x4(%eax),%eax
  80174d:	39 c2                	cmp    %eax,%edx
  80174f:	73 12                	jae    801763 <sprintputch+0x33>
		*b->buf++ = ch;
  801751:	8b 45 0c             	mov    0xc(%ebp),%eax
  801754:	8b 00                	mov    (%eax),%eax
  801756:	8d 48 01             	lea    0x1(%eax),%ecx
  801759:	8b 55 0c             	mov    0xc(%ebp),%edx
  80175c:	89 0a                	mov    %ecx,(%edx)
  80175e:	8b 55 08             	mov    0x8(%ebp),%edx
  801761:	88 10                	mov    %dl,(%eax)
}
  801763:	90                   	nop
  801764:	5d                   	pop    %ebp
  801765:	c3                   	ret    

00801766 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  801766:	55                   	push   %ebp
  801767:	89 e5                	mov    %esp,%ebp
  801769:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  80176c:	8b 45 08             	mov    0x8(%ebp),%eax
  80176f:	89 45 ec             	mov    %eax,-0x14(%ebp)
  801772:	8b 45 0c             	mov    0xc(%ebp),%eax
  801775:	8d 50 ff             	lea    -0x1(%eax),%edx
  801778:	8b 45 08             	mov    0x8(%ebp),%eax
  80177b:	01 d0                	add    %edx,%eax
  80177d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801780:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  801787:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80178b:	74 06                	je     801793 <vsnprintf+0x2d>
  80178d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801791:	7f 07                	jg     80179a <vsnprintf+0x34>
		return -E_INVAL;
  801793:	b8 03 00 00 00       	mov    $0x3,%eax
  801798:	eb 20                	jmp    8017ba <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  80179a:	ff 75 14             	pushl  0x14(%ebp)
  80179d:	ff 75 10             	pushl  0x10(%ebp)
  8017a0:	8d 45 ec             	lea    -0x14(%ebp),%eax
  8017a3:	50                   	push   %eax
  8017a4:	68 30 17 80 00       	push   $0x801730
  8017a9:	e8 80 fb ff ff       	call   80132e <vprintfmt>
  8017ae:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  8017b1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8017b4:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  8017b7:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8017ba:	c9                   	leave  
  8017bb:	c3                   	ret    

008017bc <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  8017bc:	55                   	push   %ebp
  8017bd:	89 e5                	mov    %esp,%ebp
  8017bf:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  8017c2:	8d 45 10             	lea    0x10(%ebp),%eax
  8017c5:	83 c0 04             	add    $0x4,%eax
  8017c8:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  8017cb:	8b 45 10             	mov    0x10(%ebp),%eax
  8017ce:	ff 75 f4             	pushl  -0xc(%ebp)
  8017d1:	50                   	push   %eax
  8017d2:	ff 75 0c             	pushl  0xc(%ebp)
  8017d5:	ff 75 08             	pushl  0x8(%ebp)
  8017d8:	e8 89 ff ff ff       	call   801766 <vsnprintf>
  8017dd:	83 c4 10             	add    $0x10,%esp
  8017e0:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  8017e3:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8017e6:	c9                   	leave  
  8017e7:	c3                   	ret    

008017e8 <readline>:
#include <inc/lib.h>

//static char buf[BUFLEN];

void readline(const char *prompt, char* buf)
{
  8017e8:	55                   	push   %ebp
  8017e9:	89 e5                	mov    %esp,%ebp
  8017eb:	83 ec 18             	sub    $0x18,%esp
	int i, c, echoing;

	if (prompt != NULL)
  8017ee:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8017f2:	74 13                	je     801807 <readline+0x1f>
		cprintf("%s", prompt);
  8017f4:	83 ec 08             	sub    $0x8,%esp
  8017f7:	ff 75 08             	pushl  0x8(%ebp)
  8017fa:	68 28 4d 80 00       	push   $0x804d28
  8017ff:	e8 0b f9 ff ff       	call   80110f <cprintf>
  801804:	83 c4 10             	add    $0x10,%esp

	i = 0;
  801807:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	echoing = iscons(0);
  80180e:	83 ec 0c             	sub    $0xc,%esp
  801811:	6a 00                	push   $0x0
  801813:	e8 a2 f3 ff ff       	call   800bba <iscons>
  801818:	83 c4 10             	add    $0x10,%esp
  80181b:	89 45 f0             	mov    %eax,-0x10(%ebp)
	while (1) {
		c = getchar();
  80181e:	e8 7e f3 ff ff       	call   800ba1 <getchar>
  801823:	89 45 ec             	mov    %eax,-0x14(%ebp)
		if (c < 0) {
  801826:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80182a:	79 22                	jns    80184e <readline+0x66>
			if (c != -E_EOF)
  80182c:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  801830:	0f 84 ad 00 00 00    	je     8018e3 <readline+0xfb>
				cprintf("read error: %e\n", c);
  801836:	83 ec 08             	sub    $0x8,%esp
  801839:	ff 75 ec             	pushl  -0x14(%ebp)
  80183c:	68 2b 4d 80 00       	push   $0x804d2b
  801841:	e8 c9 f8 ff ff       	call   80110f <cprintf>
  801846:	83 c4 10             	add    $0x10,%esp
			break;
  801849:	e9 95 00 00 00       	jmp    8018e3 <readline+0xfb>
		} else if (c >= ' ' && i < BUFLEN-1) {
  80184e:	83 7d ec 1f          	cmpl   $0x1f,-0x14(%ebp)
  801852:	7e 34                	jle    801888 <readline+0xa0>
  801854:	81 7d f4 fe 03 00 00 	cmpl   $0x3fe,-0xc(%ebp)
  80185b:	7f 2b                	jg     801888 <readline+0xa0>
			if (echoing)
  80185d:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801861:	74 0e                	je     801871 <readline+0x89>
				cputchar(c);
  801863:	83 ec 0c             	sub    $0xc,%esp
  801866:	ff 75 ec             	pushl  -0x14(%ebp)
  801869:	e8 14 f3 ff ff       	call   800b82 <cputchar>
  80186e:	83 c4 10             	add    $0x10,%esp
			buf[i++] = c;
  801871:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801874:	8d 50 01             	lea    0x1(%eax),%edx
  801877:	89 55 f4             	mov    %edx,-0xc(%ebp)
  80187a:	89 c2                	mov    %eax,%edx
  80187c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80187f:	01 d0                	add    %edx,%eax
  801881:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801884:	88 10                	mov    %dl,(%eax)
  801886:	eb 56                	jmp    8018de <readline+0xf6>
		} else if (c == '\b' && i > 0) {
  801888:	83 7d ec 08          	cmpl   $0x8,-0x14(%ebp)
  80188c:	75 1f                	jne    8018ad <readline+0xc5>
  80188e:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801892:	7e 19                	jle    8018ad <readline+0xc5>
			if (echoing)
  801894:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801898:	74 0e                	je     8018a8 <readline+0xc0>
				cputchar(c);
  80189a:	83 ec 0c             	sub    $0xc,%esp
  80189d:	ff 75 ec             	pushl  -0x14(%ebp)
  8018a0:	e8 dd f2 ff ff       	call   800b82 <cputchar>
  8018a5:	83 c4 10             	add    $0x10,%esp

			i--;
  8018a8:	ff 4d f4             	decl   -0xc(%ebp)
  8018ab:	eb 31                	jmp    8018de <readline+0xf6>
		} else if (c == '\n' || c == '\r') {
  8018ad:	83 7d ec 0a          	cmpl   $0xa,-0x14(%ebp)
  8018b1:	74 0a                	je     8018bd <readline+0xd5>
  8018b3:	83 7d ec 0d          	cmpl   $0xd,-0x14(%ebp)
  8018b7:	0f 85 61 ff ff ff    	jne    80181e <readline+0x36>
			if (echoing)
  8018bd:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8018c1:	74 0e                	je     8018d1 <readline+0xe9>
				cputchar(c);
  8018c3:	83 ec 0c             	sub    $0xc,%esp
  8018c6:	ff 75 ec             	pushl  -0x14(%ebp)
  8018c9:	e8 b4 f2 ff ff       	call   800b82 <cputchar>
  8018ce:	83 c4 10             	add    $0x10,%esp

			buf[i] = 0;
  8018d1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8018d4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018d7:	01 d0                	add    %edx,%eax
  8018d9:	c6 00 00             	movb   $0x0,(%eax)
			break;
  8018dc:	eb 06                	jmp    8018e4 <readline+0xfc>
		}
	}
  8018de:	e9 3b ff ff ff       	jmp    80181e <readline+0x36>
	while (1) {
		c = getchar();
		if (c < 0) {
			if (c != -E_EOF)
				cprintf("read error: %e\n", c);
			break;
  8018e3:	90                   	nop

			buf[i] = 0;
			break;
		}
	}
}
  8018e4:	90                   	nop
  8018e5:	c9                   	leave  
  8018e6:	c3                   	ret    

008018e7 <atomic_readline>:

void atomic_readline(const char *prompt, char* buf)
{
  8018e7:	55                   	push   %ebp
  8018e8:	89 e5                	mov    %esp,%ebp
  8018ea:	83 ec 18             	sub    $0x18,%esp
	sys_lock_cons();
  8018ed:	e8 f2 11 00 00       	call   802ae4 <sys_lock_cons>
	{
		int i, c, echoing;

		if (prompt != NULL)
  8018f2:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8018f6:	74 13                	je     80190b <atomic_readline+0x24>
			cprintf("%s", prompt);
  8018f8:	83 ec 08             	sub    $0x8,%esp
  8018fb:	ff 75 08             	pushl  0x8(%ebp)
  8018fe:	68 28 4d 80 00       	push   $0x804d28
  801903:	e8 07 f8 ff ff       	call   80110f <cprintf>
  801908:	83 c4 10             	add    $0x10,%esp

		i = 0;
  80190b:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
		echoing = iscons(0);
  801912:	83 ec 0c             	sub    $0xc,%esp
  801915:	6a 00                	push   $0x0
  801917:	e8 9e f2 ff ff       	call   800bba <iscons>
  80191c:	83 c4 10             	add    $0x10,%esp
  80191f:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (1) {
			c = getchar();
  801922:	e8 7a f2 ff ff       	call   800ba1 <getchar>
  801927:	89 45 ec             	mov    %eax,-0x14(%ebp)
			if (c < 0) {
  80192a:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80192e:	79 22                	jns    801952 <atomic_readline+0x6b>
				if (c != -E_EOF)
  801930:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  801934:	0f 84 ad 00 00 00    	je     8019e7 <atomic_readline+0x100>
					cprintf("read error: %e\n", c);
  80193a:	83 ec 08             	sub    $0x8,%esp
  80193d:	ff 75 ec             	pushl  -0x14(%ebp)
  801940:	68 2b 4d 80 00       	push   $0x804d2b
  801945:	e8 c5 f7 ff ff       	call   80110f <cprintf>
  80194a:	83 c4 10             	add    $0x10,%esp
				break;
  80194d:	e9 95 00 00 00       	jmp    8019e7 <atomic_readline+0x100>
			} else if (c >= ' ' && i < BUFLEN-1) {
  801952:	83 7d ec 1f          	cmpl   $0x1f,-0x14(%ebp)
  801956:	7e 34                	jle    80198c <atomic_readline+0xa5>
  801958:	81 7d f4 fe 03 00 00 	cmpl   $0x3fe,-0xc(%ebp)
  80195f:	7f 2b                	jg     80198c <atomic_readline+0xa5>
				if (echoing)
  801961:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801965:	74 0e                	je     801975 <atomic_readline+0x8e>
					cputchar(c);
  801967:	83 ec 0c             	sub    $0xc,%esp
  80196a:	ff 75 ec             	pushl  -0x14(%ebp)
  80196d:	e8 10 f2 ff ff       	call   800b82 <cputchar>
  801972:	83 c4 10             	add    $0x10,%esp
				buf[i++] = c;
  801975:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801978:	8d 50 01             	lea    0x1(%eax),%edx
  80197b:	89 55 f4             	mov    %edx,-0xc(%ebp)
  80197e:	89 c2                	mov    %eax,%edx
  801980:	8b 45 0c             	mov    0xc(%ebp),%eax
  801983:	01 d0                	add    %edx,%eax
  801985:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801988:	88 10                	mov    %dl,(%eax)
  80198a:	eb 56                	jmp    8019e2 <atomic_readline+0xfb>
			} else if (c == '\b' && i > 0) {
  80198c:	83 7d ec 08          	cmpl   $0x8,-0x14(%ebp)
  801990:	75 1f                	jne    8019b1 <atomic_readline+0xca>
  801992:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801996:	7e 19                	jle    8019b1 <atomic_readline+0xca>
				if (echoing)
  801998:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  80199c:	74 0e                	je     8019ac <atomic_readline+0xc5>
					cputchar(c);
  80199e:	83 ec 0c             	sub    $0xc,%esp
  8019a1:	ff 75 ec             	pushl  -0x14(%ebp)
  8019a4:	e8 d9 f1 ff ff       	call   800b82 <cputchar>
  8019a9:	83 c4 10             	add    $0x10,%esp
				i--;
  8019ac:	ff 4d f4             	decl   -0xc(%ebp)
  8019af:	eb 31                	jmp    8019e2 <atomic_readline+0xfb>
			} else if (c == '\n' || c == '\r') {
  8019b1:	83 7d ec 0a          	cmpl   $0xa,-0x14(%ebp)
  8019b5:	74 0a                	je     8019c1 <atomic_readline+0xda>
  8019b7:	83 7d ec 0d          	cmpl   $0xd,-0x14(%ebp)
  8019bb:	0f 85 61 ff ff ff    	jne    801922 <atomic_readline+0x3b>
				if (echoing)
  8019c1:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8019c5:	74 0e                	je     8019d5 <atomic_readline+0xee>
					cputchar(c);
  8019c7:	83 ec 0c             	sub    $0xc,%esp
  8019ca:	ff 75 ec             	pushl  -0x14(%ebp)
  8019cd:	e8 b0 f1 ff ff       	call   800b82 <cputchar>
  8019d2:	83 c4 10             	add    $0x10,%esp
				buf[i] = 0;
  8019d5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8019d8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019db:	01 d0                	add    %edx,%eax
  8019dd:	c6 00 00             	movb   $0x0,(%eax)
				break;
  8019e0:	eb 06                	jmp    8019e8 <atomic_readline+0x101>
			}
		}
  8019e2:	e9 3b ff ff ff       	jmp    801922 <atomic_readline+0x3b>
		while (1) {
			c = getchar();
			if (c < 0) {
				if (c != -E_EOF)
					cprintf("read error: %e\n", c);
				break;
  8019e7:	90                   	nop
				buf[i] = 0;
				break;
			}
		}
	}
	sys_unlock_cons();
  8019e8:	e8 11 11 00 00       	call   802afe <sys_unlock_cons>
}
  8019ed:	90                   	nop
  8019ee:	c9                   	leave  
  8019ef:	c3                   	ret    

008019f0 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  8019f0:	55                   	push   %ebp
  8019f1:	89 e5                	mov    %esp,%ebp
  8019f3:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  8019f6:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8019fd:	eb 06                	jmp    801a05 <strlen+0x15>
		n++;
  8019ff:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  801a02:	ff 45 08             	incl   0x8(%ebp)
  801a05:	8b 45 08             	mov    0x8(%ebp),%eax
  801a08:	8a 00                	mov    (%eax),%al
  801a0a:	84 c0                	test   %al,%al
  801a0c:	75 f1                	jne    8019ff <strlen+0xf>
		n++;
	return n;
  801a0e:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801a11:	c9                   	leave  
  801a12:	c3                   	ret    

00801a13 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  801a13:	55                   	push   %ebp
  801a14:	89 e5                	mov    %esp,%ebp
  801a16:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801a19:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801a20:	eb 09                	jmp    801a2b <strnlen+0x18>
		n++;
  801a22:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801a25:	ff 45 08             	incl   0x8(%ebp)
  801a28:	ff 4d 0c             	decl   0xc(%ebp)
  801a2b:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801a2f:	74 09                	je     801a3a <strnlen+0x27>
  801a31:	8b 45 08             	mov    0x8(%ebp),%eax
  801a34:	8a 00                	mov    (%eax),%al
  801a36:	84 c0                	test   %al,%al
  801a38:	75 e8                	jne    801a22 <strnlen+0xf>
		n++;
	return n;
  801a3a:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801a3d:	c9                   	leave  
  801a3e:	c3                   	ret    

00801a3f <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  801a3f:	55                   	push   %ebp
  801a40:	89 e5                	mov    %esp,%ebp
  801a42:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  801a45:	8b 45 08             	mov    0x8(%ebp),%eax
  801a48:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  801a4b:	90                   	nop
  801a4c:	8b 45 08             	mov    0x8(%ebp),%eax
  801a4f:	8d 50 01             	lea    0x1(%eax),%edx
  801a52:	89 55 08             	mov    %edx,0x8(%ebp)
  801a55:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a58:	8d 4a 01             	lea    0x1(%edx),%ecx
  801a5b:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  801a5e:	8a 12                	mov    (%edx),%dl
  801a60:	88 10                	mov    %dl,(%eax)
  801a62:	8a 00                	mov    (%eax),%al
  801a64:	84 c0                	test   %al,%al
  801a66:	75 e4                	jne    801a4c <strcpy+0xd>
		/* do nothing */;
	return ret;
  801a68:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801a6b:	c9                   	leave  
  801a6c:	c3                   	ret    

00801a6d <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  801a6d:	55                   	push   %ebp
  801a6e:	89 e5                	mov    %esp,%ebp
  801a70:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  801a73:	8b 45 08             	mov    0x8(%ebp),%eax
  801a76:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  801a79:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801a80:	eb 1f                	jmp    801aa1 <strncpy+0x34>
		*dst++ = *src;
  801a82:	8b 45 08             	mov    0x8(%ebp),%eax
  801a85:	8d 50 01             	lea    0x1(%eax),%edx
  801a88:	89 55 08             	mov    %edx,0x8(%ebp)
  801a8b:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a8e:	8a 12                	mov    (%edx),%dl
  801a90:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  801a92:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a95:	8a 00                	mov    (%eax),%al
  801a97:	84 c0                	test   %al,%al
  801a99:	74 03                	je     801a9e <strncpy+0x31>
			src++;
  801a9b:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  801a9e:	ff 45 fc             	incl   -0x4(%ebp)
  801aa1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801aa4:	3b 45 10             	cmp    0x10(%ebp),%eax
  801aa7:	72 d9                	jb     801a82 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  801aa9:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801aac:	c9                   	leave  
  801aad:	c3                   	ret    

00801aae <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  801aae:	55                   	push   %ebp
  801aaf:	89 e5                	mov    %esp,%ebp
  801ab1:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  801ab4:	8b 45 08             	mov    0x8(%ebp),%eax
  801ab7:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  801aba:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801abe:	74 30                	je     801af0 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  801ac0:	eb 16                	jmp    801ad8 <strlcpy+0x2a>
			*dst++ = *src++;
  801ac2:	8b 45 08             	mov    0x8(%ebp),%eax
  801ac5:	8d 50 01             	lea    0x1(%eax),%edx
  801ac8:	89 55 08             	mov    %edx,0x8(%ebp)
  801acb:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ace:	8d 4a 01             	lea    0x1(%edx),%ecx
  801ad1:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  801ad4:	8a 12                	mov    (%edx),%dl
  801ad6:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  801ad8:	ff 4d 10             	decl   0x10(%ebp)
  801adb:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801adf:	74 09                	je     801aea <strlcpy+0x3c>
  801ae1:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ae4:	8a 00                	mov    (%eax),%al
  801ae6:	84 c0                	test   %al,%al
  801ae8:	75 d8                	jne    801ac2 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  801aea:	8b 45 08             	mov    0x8(%ebp),%eax
  801aed:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  801af0:	8b 55 08             	mov    0x8(%ebp),%edx
  801af3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801af6:	29 c2                	sub    %eax,%edx
  801af8:	89 d0                	mov    %edx,%eax
}
  801afa:	c9                   	leave  
  801afb:	c3                   	ret    

00801afc <strcmp>:

int
strcmp(const char *p, const char *q)
{
  801afc:	55                   	push   %ebp
  801afd:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  801aff:	eb 06                	jmp    801b07 <strcmp+0xb>
		p++, q++;
  801b01:	ff 45 08             	incl   0x8(%ebp)
  801b04:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  801b07:	8b 45 08             	mov    0x8(%ebp),%eax
  801b0a:	8a 00                	mov    (%eax),%al
  801b0c:	84 c0                	test   %al,%al
  801b0e:	74 0e                	je     801b1e <strcmp+0x22>
  801b10:	8b 45 08             	mov    0x8(%ebp),%eax
  801b13:	8a 10                	mov    (%eax),%dl
  801b15:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b18:	8a 00                	mov    (%eax),%al
  801b1a:	38 c2                	cmp    %al,%dl
  801b1c:	74 e3                	je     801b01 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  801b1e:	8b 45 08             	mov    0x8(%ebp),%eax
  801b21:	8a 00                	mov    (%eax),%al
  801b23:	0f b6 d0             	movzbl %al,%edx
  801b26:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b29:	8a 00                	mov    (%eax),%al
  801b2b:	0f b6 c0             	movzbl %al,%eax
  801b2e:	29 c2                	sub    %eax,%edx
  801b30:	89 d0                	mov    %edx,%eax
}
  801b32:	5d                   	pop    %ebp
  801b33:	c3                   	ret    

00801b34 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  801b34:	55                   	push   %ebp
  801b35:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  801b37:	eb 09                	jmp    801b42 <strncmp+0xe>
		n--, p++, q++;
  801b39:	ff 4d 10             	decl   0x10(%ebp)
  801b3c:	ff 45 08             	incl   0x8(%ebp)
  801b3f:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  801b42:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801b46:	74 17                	je     801b5f <strncmp+0x2b>
  801b48:	8b 45 08             	mov    0x8(%ebp),%eax
  801b4b:	8a 00                	mov    (%eax),%al
  801b4d:	84 c0                	test   %al,%al
  801b4f:	74 0e                	je     801b5f <strncmp+0x2b>
  801b51:	8b 45 08             	mov    0x8(%ebp),%eax
  801b54:	8a 10                	mov    (%eax),%dl
  801b56:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b59:	8a 00                	mov    (%eax),%al
  801b5b:	38 c2                	cmp    %al,%dl
  801b5d:	74 da                	je     801b39 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  801b5f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801b63:	75 07                	jne    801b6c <strncmp+0x38>
		return 0;
  801b65:	b8 00 00 00 00       	mov    $0x0,%eax
  801b6a:	eb 14                	jmp    801b80 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  801b6c:	8b 45 08             	mov    0x8(%ebp),%eax
  801b6f:	8a 00                	mov    (%eax),%al
  801b71:	0f b6 d0             	movzbl %al,%edx
  801b74:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b77:	8a 00                	mov    (%eax),%al
  801b79:	0f b6 c0             	movzbl %al,%eax
  801b7c:	29 c2                	sub    %eax,%edx
  801b7e:	89 d0                	mov    %edx,%eax
}
  801b80:	5d                   	pop    %ebp
  801b81:	c3                   	ret    

00801b82 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  801b82:	55                   	push   %ebp
  801b83:	89 e5                	mov    %esp,%ebp
  801b85:	83 ec 04             	sub    $0x4,%esp
  801b88:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b8b:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801b8e:	eb 12                	jmp    801ba2 <strchr+0x20>
		if (*s == c)
  801b90:	8b 45 08             	mov    0x8(%ebp),%eax
  801b93:	8a 00                	mov    (%eax),%al
  801b95:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801b98:	75 05                	jne    801b9f <strchr+0x1d>
			return (char *) s;
  801b9a:	8b 45 08             	mov    0x8(%ebp),%eax
  801b9d:	eb 11                	jmp    801bb0 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  801b9f:	ff 45 08             	incl   0x8(%ebp)
  801ba2:	8b 45 08             	mov    0x8(%ebp),%eax
  801ba5:	8a 00                	mov    (%eax),%al
  801ba7:	84 c0                	test   %al,%al
  801ba9:	75 e5                	jne    801b90 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  801bab:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801bb0:	c9                   	leave  
  801bb1:	c3                   	ret    

00801bb2 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  801bb2:	55                   	push   %ebp
  801bb3:	89 e5                	mov    %esp,%ebp
  801bb5:	83 ec 04             	sub    $0x4,%esp
  801bb8:	8b 45 0c             	mov    0xc(%ebp),%eax
  801bbb:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801bbe:	eb 0d                	jmp    801bcd <strfind+0x1b>
		if (*s == c)
  801bc0:	8b 45 08             	mov    0x8(%ebp),%eax
  801bc3:	8a 00                	mov    (%eax),%al
  801bc5:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801bc8:	74 0e                	je     801bd8 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  801bca:	ff 45 08             	incl   0x8(%ebp)
  801bcd:	8b 45 08             	mov    0x8(%ebp),%eax
  801bd0:	8a 00                	mov    (%eax),%al
  801bd2:	84 c0                	test   %al,%al
  801bd4:	75 ea                	jne    801bc0 <strfind+0xe>
  801bd6:	eb 01                	jmp    801bd9 <strfind+0x27>
		if (*s == c)
			break;
  801bd8:	90                   	nop
	return (char *) s;
  801bd9:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801bdc:	c9                   	leave  
  801bdd:	c3                   	ret    

00801bde <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  801bde:	55                   	push   %ebp
  801bdf:	89 e5                	mov    %esp,%ebp
  801be1:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  801be4:	8b 45 08             	mov    0x8(%ebp),%eax
  801be7:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  801bea:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801bee:	76 63                	jbe    801c53 <memset+0x75>
		uint64 data_block = c;
  801bf0:	8b 45 0c             	mov    0xc(%ebp),%eax
  801bf3:	99                   	cltd   
  801bf4:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801bf7:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  801bfa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801bfd:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801c00:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  801c04:	c1 e0 08             	shl    $0x8,%eax
  801c07:	09 45 f0             	or     %eax,-0x10(%ebp)
  801c0a:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  801c0d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c10:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801c13:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  801c17:	c1 e0 10             	shl    $0x10,%eax
  801c1a:	09 45 f0             	or     %eax,-0x10(%ebp)
  801c1d:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  801c20:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c23:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801c26:	89 c2                	mov    %eax,%edx
  801c28:	b8 00 00 00 00       	mov    $0x0,%eax
  801c2d:	09 45 f0             	or     %eax,-0x10(%ebp)
  801c30:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  801c33:	eb 18                	jmp    801c4d <memset+0x6f>
			*p64++ = data_block, n -= 8;
  801c35:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801c38:	8d 41 08             	lea    0x8(%ecx),%eax
  801c3b:	89 45 fc             	mov    %eax,-0x4(%ebp)
  801c3e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c41:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801c44:	89 01                	mov    %eax,(%ecx)
  801c46:	89 51 04             	mov    %edx,0x4(%ecx)
  801c49:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  801c4d:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801c51:	77 e2                	ja     801c35 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  801c53:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801c57:	74 23                	je     801c7c <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  801c59:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801c5c:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  801c5f:	eb 0e                	jmp    801c6f <memset+0x91>
			*p8++ = (uint8)c;
  801c61:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801c64:	8d 50 01             	lea    0x1(%eax),%edx
  801c67:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801c6a:	8b 55 0c             	mov    0xc(%ebp),%edx
  801c6d:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  801c6f:	8b 45 10             	mov    0x10(%ebp),%eax
  801c72:	8d 50 ff             	lea    -0x1(%eax),%edx
  801c75:	89 55 10             	mov    %edx,0x10(%ebp)
  801c78:	85 c0                	test   %eax,%eax
  801c7a:	75 e5                	jne    801c61 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  801c7c:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801c7f:	c9                   	leave  
  801c80:	c3                   	ret    

00801c81 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  801c81:	55                   	push   %ebp
  801c82:	89 e5                	mov    %esp,%ebp
  801c84:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  801c87:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c8a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  801c8d:	8b 45 08             	mov    0x8(%ebp),%eax
  801c90:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  801c93:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801c97:	76 24                	jbe    801cbd <memcpy+0x3c>
		while(n >= 8){
  801c99:	eb 1c                	jmp    801cb7 <memcpy+0x36>
			*d64 = *s64;
  801c9b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801c9e:	8b 50 04             	mov    0x4(%eax),%edx
  801ca1:	8b 00                	mov    (%eax),%eax
  801ca3:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801ca6:	89 01                	mov    %eax,(%ecx)
  801ca8:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  801cab:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  801caf:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  801cb3:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  801cb7:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801cbb:	77 de                	ja     801c9b <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  801cbd:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801cc1:	74 31                	je     801cf4 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  801cc3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801cc6:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  801cc9:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801ccc:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  801ccf:	eb 16                	jmp    801ce7 <memcpy+0x66>
			*d8++ = *s8++;
  801cd1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801cd4:	8d 50 01             	lea    0x1(%eax),%edx
  801cd7:	89 55 f0             	mov    %edx,-0x10(%ebp)
  801cda:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801cdd:	8d 4a 01             	lea    0x1(%edx),%ecx
  801ce0:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  801ce3:	8a 12                	mov    (%edx),%dl
  801ce5:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  801ce7:	8b 45 10             	mov    0x10(%ebp),%eax
  801cea:	8d 50 ff             	lea    -0x1(%eax),%edx
  801ced:	89 55 10             	mov    %edx,0x10(%ebp)
  801cf0:	85 c0                	test   %eax,%eax
  801cf2:	75 dd                	jne    801cd1 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801cf4:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801cf7:	c9                   	leave  
  801cf8:	c3                   	ret    

00801cf9 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801cf9:	55                   	push   %ebp
  801cfa:	89 e5                	mov    %esp,%ebp
  801cfc:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  801cff:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d02:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801d05:	8b 45 08             	mov    0x8(%ebp),%eax
  801d08:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801d0b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801d0e:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801d11:	73 50                	jae    801d63 <memmove+0x6a>
  801d13:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801d16:	8b 45 10             	mov    0x10(%ebp),%eax
  801d19:	01 d0                	add    %edx,%eax
  801d1b:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801d1e:	76 43                	jbe    801d63 <memmove+0x6a>
		s += n;
  801d20:	8b 45 10             	mov    0x10(%ebp),%eax
  801d23:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801d26:	8b 45 10             	mov    0x10(%ebp),%eax
  801d29:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  801d2c:	eb 10                	jmp    801d3e <memmove+0x45>
			*--d = *--s;
  801d2e:	ff 4d f8             	decl   -0x8(%ebp)
  801d31:	ff 4d fc             	decl   -0x4(%ebp)
  801d34:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801d37:	8a 10                	mov    (%eax),%dl
  801d39:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801d3c:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  801d3e:	8b 45 10             	mov    0x10(%ebp),%eax
  801d41:	8d 50 ff             	lea    -0x1(%eax),%edx
  801d44:	89 55 10             	mov    %edx,0x10(%ebp)
  801d47:	85 c0                	test   %eax,%eax
  801d49:	75 e3                	jne    801d2e <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  801d4b:	eb 23                	jmp    801d70 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  801d4d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801d50:	8d 50 01             	lea    0x1(%eax),%edx
  801d53:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801d56:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801d59:	8d 4a 01             	lea    0x1(%edx),%ecx
  801d5c:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  801d5f:	8a 12                	mov    (%edx),%dl
  801d61:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  801d63:	8b 45 10             	mov    0x10(%ebp),%eax
  801d66:	8d 50 ff             	lea    -0x1(%eax),%edx
  801d69:	89 55 10             	mov    %edx,0x10(%ebp)
  801d6c:	85 c0                	test   %eax,%eax
  801d6e:	75 dd                	jne    801d4d <memmove+0x54>
			*d++ = *s++;

	return dst;
  801d70:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801d73:	c9                   	leave  
  801d74:	c3                   	ret    

00801d75 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801d75:	55                   	push   %ebp
  801d76:	89 e5                	mov    %esp,%ebp
  801d78:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  801d7b:	8b 45 08             	mov    0x8(%ebp),%eax
  801d7e:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  801d81:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d84:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  801d87:	eb 2a                	jmp    801db3 <memcmp+0x3e>
		if (*s1 != *s2)
  801d89:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801d8c:	8a 10                	mov    (%eax),%dl
  801d8e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801d91:	8a 00                	mov    (%eax),%al
  801d93:	38 c2                	cmp    %al,%dl
  801d95:	74 16                	je     801dad <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  801d97:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801d9a:	8a 00                	mov    (%eax),%al
  801d9c:	0f b6 d0             	movzbl %al,%edx
  801d9f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801da2:	8a 00                	mov    (%eax),%al
  801da4:	0f b6 c0             	movzbl %al,%eax
  801da7:	29 c2                	sub    %eax,%edx
  801da9:	89 d0                	mov    %edx,%eax
  801dab:	eb 18                	jmp    801dc5 <memcmp+0x50>
		s1++, s2++;
  801dad:	ff 45 fc             	incl   -0x4(%ebp)
  801db0:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801db3:	8b 45 10             	mov    0x10(%ebp),%eax
  801db6:	8d 50 ff             	lea    -0x1(%eax),%edx
  801db9:	89 55 10             	mov    %edx,0x10(%ebp)
  801dbc:	85 c0                	test   %eax,%eax
  801dbe:	75 c9                	jne    801d89 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  801dc0:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801dc5:	c9                   	leave  
  801dc6:	c3                   	ret    

00801dc7 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  801dc7:	55                   	push   %ebp
  801dc8:	89 e5                	mov    %esp,%ebp
  801dca:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  801dcd:	8b 55 08             	mov    0x8(%ebp),%edx
  801dd0:	8b 45 10             	mov    0x10(%ebp),%eax
  801dd3:	01 d0                	add    %edx,%eax
  801dd5:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801dd8:	eb 15                	jmp    801def <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801dda:	8b 45 08             	mov    0x8(%ebp),%eax
  801ddd:	8a 00                	mov    (%eax),%al
  801ddf:	0f b6 d0             	movzbl %al,%edx
  801de2:	8b 45 0c             	mov    0xc(%ebp),%eax
  801de5:	0f b6 c0             	movzbl %al,%eax
  801de8:	39 c2                	cmp    %eax,%edx
  801dea:	74 0d                	je     801df9 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  801dec:	ff 45 08             	incl   0x8(%ebp)
  801def:	8b 45 08             	mov    0x8(%ebp),%eax
  801df2:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801df5:	72 e3                	jb     801dda <memfind+0x13>
  801df7:	eb 01                	jmp    801dfa <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801df9:	90                   	nop
	return (void *) s;
  801dfa:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801dfd:	c9                   	leave  
  801dfe:	c3                   	ret    

00801dff <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  801dff:	55                   	push   %ebp
  801e00:	89 e5                	mov    %esp,%ebp
  801e02:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801e05:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801e0c:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801e13:	eb 03                	jmp    801e18 <strtol+0x19>
		s++;
  801e15:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801e18:	8b 45 08             	mov    0x8(%ebp),%eax
  801e1b:	8a 00                	mov    (%eax),%al
  801e1d:	3c 20                	cmp    $0x20,%al
  801e1f:	74 f4                	je     801e15 <strtol+0x16>
  801e21:	8b 45 08             	mov    0x8(%ebp),%eax
  801e24:	8a 00                	mov    (%eax),%al
  801e26:	3c 09                	cmp    $0x9,%al
  801e28:	74 eb                	je     801e15 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801e2a:	8b 45 08             	mov    0x8(%ebp),%eax
  801e2d:	8a 00                	mov    (%eax),%al
  801e2f:	3c 2b                	cmp    $0x2b,%al
  801e31:	75 05                	jne    801e38 <strtol+0x39>
		s++;
  801e33:	ff 45 08             	incl   0x8(%ebp)
  801e36:	eb 13                	jmp    801e4b <strtol+0x4c>
	else if (*s == '-')
  801e38:	8b 45 08             	mov    0x8(%ebp),%eax
  801e3b:	8a 00                	mov    (%eax),%al
  801e3d:	3c 2d                	cmp    $0x2d,%al
  801e3f:	75 0a                	jne    801e4b <strtol+0x4c>
		s++, neg = 1;
  801e41:	ff 45 08             	incl   0x8(%ebp)
  801e44:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801e4b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801e4f:	74 06                	je     801e57 <strtol+0x58>
  801e51:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801e55:	75 20                	jne    801e77 <strtol+0x78>
  801e57:	8b 45 08             	mov    0x8(%ebp),%eax
  801e5a:	8a 00                	mov    (%eax),%al
  801e5c:	3c 30                	cmp    $0x30,%al
  801e5e:	75 17                	jne    801e77 <strtol+0x78>
  801e60:	8b 45 08             	mov    0x8(%ebp),%eax
  801e63:	40                   	inc    %eax
  801e64:	8a 00                	mov    (%eax),%al
  801e66:	3c 78                	cmp    $0x78,%al
  801e68:	75 0d                	jne    801e77 <strtol+0x78>
		s += 2, base = 16;
  801e6a:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  801e6e:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801e75:	eb 28                	jmp    801e9f <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801e77:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801e7b:	75 15                	jne    801e92 <strtol+0x93>
  801e7d:	8b 45 08             	mov    0x8(%ebp),%eax
  801e80:	8a 00                	mov    (%eax),%al
  801e82:	3c 30                	cmp    $0x30,%al
  801e84:	75 0c                	jne    801e92 <strtol+0x93>
		s++, base = 8;
  801e86:	ff 45 08             	incl   0x8(%ebp)
  801e89:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801e90:	eb 0d                	jmp    801e9f <strtol+0xa0>
	else if (base == 0)
  801e92:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801e96:	75 07                	jne    801e9f <strtol+0xa0>
		base = 10;
  801e98:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801e9f:	8b 45 08             	mov    0x8(%ebp),%eax
  801ea2:	8a 00                	mov    (%eax),%al
  801ea4:	3c 2f                	cmp    $0x2f,%al
  801ea6:	7e 19                	jle    801ec1 <strtol+0xc2>
  801ea8:	8b 45 08             	mov    0x8(%ebp),%eax
  801eab:	8a 00                	mov    (%eax),%al
  801ead:	3c 39                	cmp    $0x39,%al
  801eaf:	7f 10                	jg     801ec1 <strtol+0xc2>
			dig = *s - '0';
  801eb1:	8b 45 08             	mov    0x8(%ebp),%eax
  801eb4:	8a 00                	mov    (%eax),%al
  801eb6:	0f be c0             	movsbl %al,%eax
  801eb9:	83 e8 30             	sub    $0x30,%eax
  801ebc:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801ebf:	eb 42                	jmp    801f03 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801ec1:	8b 45 08             	mov    0x8(%ebp),%eax
  801ec4:	8a 00                	mov    (%eax),%al
  801ec6:	3c 60                	cmp    $0x60,%al
  801ec8:	7e 19                	jle    801ee3 <strtol+0xe4>
  801eca:	8b 45 08             	mov    0x8(%ebp),%eax
  801ecd:	8a 00                	mov    (%eax),%al
  801ecf:	3c 7a                	cmp    $0x7a,%al
  801ed1:	7f 10                	jg     801ee3 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801ed3:	8b 45 08             	mov    0x8(%ebp),%eax
  801ed6:	8a 00                	mov    (%eax),%al
  801ed8:	0f be c0             	movsbl %al,%eax
  801edb:	83 e8 57             	sub    $0x57,%eax
  801ede:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801ee1:	eb 20                	jmp    801f03 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801ee3:	8b 45 08             	mov    0x8(%ebp),%eax
  801ee6:	8a 00                	mov    (%eax),%al
  801ee8:	3c 40                	cmp    $0x40,%al
  801eea:	7e 39                	jle    801f25 <strtol+0x126>
  801eec:	8b 45 08             	mov    0x8(%ebp),%eax
  801eef:	8a 00                	mov    (%eax),%al
  801ef1:	3c 5a                	cmp    $0x5a,%al
  801ef3:	7f 30                	jg     801f25 <strtol+0x126>
			dig = *s - 'A' + 10;
  801ef5:	8b 45 08             	mov    0x8(%ebp),%eax
  801ef8:	8a 00                	mov    (%eax),%al
  801efa:	0f be c0             	movsbl %al,%eax
  801efd:	83 e8 37             	sub    $0x37,%eax
  801f00:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801f03:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f06:	3b 45 10             	cmp    0x10(%ebp),%eax
  801f09:	7d 19                	jge    801f24 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801f0b:	ff 45 08             	incl   0x8(%ebp)
  801f0e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801f11:	0f af 45 10          	imul   0x10(%ebp),%eax
  801f15:	89 c2                	mov    %eax,%edx
  801f17:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f1a:	01 d0                	add    %edx,%eax
  801f1c:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801f1f:	e9 7b ff ff ff       	jmp    801e9f <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801f24:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801f25:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801f29:	74 08                	je     801f33 <strtol+0x134>
		*endptr = (char *) s;
  801f2b:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f2e:	8b 55 08             	mov    0x8(%ebp),%edx
  801f31:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801f33:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801f37:	74 07                	je     801f40 <strtol+0x141>
  801f39:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801f3c:	f7 d8                	neg    %eax
  801f3e:	eb 03                	jmp    801f43 <strtol+0x144>
  801f40:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801f43:	c9                   	leave  
  801f44:	c3                   	ret    

00801f45 <ltostr>:

void
ltostr(long value, char *str)
{
  801f45:	55                   	push   %ebp
  801f46:	89 e5                	mov    %esp,%ebp
  801f48:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801f4b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801f52:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801f59:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801f5d:	79 13                	jns    801f72 <ltostr+0x2d>
	{
		neg = 1;
  801f5f:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801f66:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f69:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801f6c:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801f6f:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801f72:	8b 45 08             	mov    0x8(%ebp),%eax
  801f75:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801f7a:	99                   	cltd   
  801f7b:	f7 f9                	idiv   %ecx
  801f7d:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801f80:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801f83:	8d 50 01             	lea    0x1(%eax),%edx
  801f86:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801f89:	89 c2                	mov    %eax,%edx
  801f8b:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f8e:	01 d0                	add    %edx,%eax
  801f90:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801f93:	83 c2 30             	add    $0x30,%edx
  801f96:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801f98:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801f9b:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801fa0:	f7 e9                	imul   %ecx
  801fa2:	c1 fa 02             	sar    $0x2,%edx
  801fa5:	89 c8                	mov    %ecx,%eax
  801fa7:	c1 f8 1f             	sar    $0x1f,%eax
  801faa:	29 c2                	sub    %eax,%edx
  801fac:	89 d0                	mov    %edx,%eax
  801fae:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801fb1:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801fb5:	75 bb                	jne    801f72 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801fb7:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801fbe:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801fc1:	48                   	dec    %eax
  801fc2:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801fc5:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801fc9:	74 3d                	je     802008 <ltostr+0xc3>
		start = 1 ;
  801fcb:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801fd2:	eb 34                	jmp    802008 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801fd4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801fd7:	8b 45 0c             	mov    0xc(%ebp),%eax
  801fda:	01 d0                	add    %edx,%eax
  801fdc:	8a 00                	mov    (%eax),%al
  801fde:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801fe1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801fe4:	8b 45 0c             	mov    0xc(%ebp),%eax
  801fe7:	01 c2                	add    %eax,%edx
  801fe9:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801fec:	8b 45 0c             	mov    0xc(%ebp),%eax
  801fef:	01 c8                	add    %ecx,%eax
  801ff1:	8a 00                	mov    (%eax),%al
  801ff3:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801ff5:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801ff8:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ffb:	01 c2                	add    %eax,%edx
  801ffd:	8a 45 eb             	mov    -0x15(%ebp),%al
  802000:	88 02                	mov    %al,(%edx)
		start++ ;
  802002:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  802005:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  802008:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80200b:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80200e:	7c c4                	jl     801fd4 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  802010:	8b 55 f8             	mov    -0x8(%ebp),%edx
  802013:	8b 45 0c             	mov    0xc(%ebp),%eax
  802016:	01 d0                	add    %edx,%eax
  802018:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  80201b:	90                   	nop
  80201c:	c9                   	leave  
  80201d:	c3                   	ret    

0080201e <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  80201e:	55                   	push   %ebp
  80201f:	89 e5                	mov    %esp,%ebp
  802021:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  802024:	ff 75 08             	pushl  0x8(%ebp)
  802027:	e8 c4 f9 ff ff       	call   8019f0 <strlen>
  80202c:	83 c4 04             	add    $0x4,%esp
  80202f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  802032:	ff 75 0c             	pushl  0xc(%ebp)
  802035:	e8 b6 f9 ff ff       	call   8019f0 <strlen>
  80203a:	83 c4 04             	add    $0x4,%esp
  80203d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  802040:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  802047:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80204e:	eb 17                	jmp    802067 <strcconcat+0x49>
		final[s] = str1[s] ;
  802050:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802053:	8b 45 10             	mov    0x10(%ebp),%eax
  802056:	01 c2                	add    %eax,%edx
  802058:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80205b:	8b 45 08             	mov    0x8(%ebp),%eax
  80205e:	01 c8                	add    %ecx,%eax
  802060:	8a 00                	mov    (%eax),%al
  802062:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  802064:	ff 45 fc             	incl   -0x4(%ebp)
  802067:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80206a:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80206d:	7c e1                	jl     802050 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  80206f:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  802076:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  80207d:	eb 1f                	jmp    80209e <strcconcat+0x80>
		final[s++] = str2[i] ;
  80207f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802082:	8d 50 01             	lea    0x1(%eax),%edx
  802085:	89 55 fc             	mov    %edx,-0x4(%ebp)
  802088:	89 c2                	mov    %eax,%edx
  80208a:	8b 45 10             	mov    0x10(%ebp),%eax
  80208d:	01 c2                	add    %eax,%edx
  80208f:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  802092:	8b 45 0c             	mov    0xc(%ebp),%eax
  802095:	01 c8                	add    %ecx,%eax
  802097:	8a 00                	mov    (%eax),%al
  802099:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  80209b:	ff 45 f8             	incl   -0x8(%ebp)
  80209e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8020a1:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8020a4:	7c d9                	jl     80207f <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  8020a6:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8020a9:	8b 45 10             	mov    0x10(%ebp),%eax
  8020ac:	01 d0                	add    %edx,%eax
  8020ae:	c6 00 00             	movb   $0x0,(%eax)
}
  8020b1:	90                   	nop
  8020b2:	c9                   	leave  
  8020b3:	c3                   	ret    

008020b4 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  8020b4:	55                   	push   %ebp
  8020b5:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  8020b7:	8b 45 14             	mov    0x14(%ebp),%eax
  8020ba:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  8020c0:	8b 45 14             	mov    0x14(%ebp),%eax
  8020c3:	8b 00                	mov    (%eax),%eax
  8020c5:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8020cc:	8b 45 10             	mov    0x10(%ebp),%eax
  8020cf:	01 d0                	add    %edx,%eax
  8020d1:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8020d7:	eb 0c                	jmp    8020e5 <strsplit+0x31>
			*string++ = 0;
  8020d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8020dc:	8d 50 01             	lea    0x1(%eax),%edx
  8020df:	89 55 08             	mov    %edx,0x8(%ebp)
  8020e2:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8020e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8020e8:	8a 00                	mov    (%eax),%al
  8020ea:	84 c0                	test   %al,%al
  8020ec:	74 18                	je     802106 <strsplit+0x52>
  8020ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8020f1:	8a 00                	mov    (%eax),%al
  8020f3:	0f be c0             	movsbl %al,%eax
  8020f6:	50                   	push   %eax
  8020f7:	ff 75 0c             	pushl  0xc(%ebp)
  8020fa:	e8 83 fa ff ff       	call   801b82 <strchr>
  8020ff:	83 c4 08             	add    $0x8,%esp
  802102:	85 c0                	test   %eax,%eax
  802104:	75 d3                	jne    8020d9 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  802106:	8b 45 08             	mov    0x8(%ebp),%eax
  802109:	8a 00                	mov    (%eax),%al
  80210b:	84 c0                	test   %al,%al
  80210d:	74 5a                	je     802169 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  80210f:	8b 45 14             	mov    0x14(%ebp),%eax
  802112:	8b 00                	mov    (%eax),%eax
  802114:	83 f8 0f             	cmp    $0xf,%eax
  802117:	75 07                	jne    802120 <strsplit+0x6c>
		{
			return 0;
  802119:	b8 00 00 00 00       	mov    $0x0,%eax
  80211e:	eb 66                	jmp    802186 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  802120:	8b 45 14             	mov    0x14(%ebp),%eax
  802123:	8b 00                	mov    (%eax),%eax
  802125:	8d 48 01             	lea    0x1(%eax),%ecx
  802128:	8b 55 14             	mov    0x14(%ebp),%edx
  80212b:	89 0a                	mov    %ecx,(%edx)
  80212d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802134:	8b 45 10             	mov    0x10(%ebp),%eax
  802137:	01 c2                	add    %eax,%edx
  802139:	8b 45 08             	mov    0x8(%ebp),%eax
  80213c:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  80213e:	eb 03                	jmp    802143 <strsplit+0x8f>
			string++;
  802140:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  802143:	8b 45 08             	mov    0x8(%ebp),%eax
  802146:	8a 00                	mov    (%eax),%al
  802148:	84 c0                	test   %al,%al
  80214a:	74 8b                	je     8020d7 <strsplit+0x23>
  80214c:	8b 45 08             	mov    0x8(%ebp),%eax
  80214f:	8a 00                	mov    (%eax),%al
  802151:	0f be c0             	movsbl %al,%eax
  802154:	50                   	push   %eax
  802155:	ff 75 0c             	pushl  0xc(%ebp)
  802158:	e8 25 fa ff ff       	call   801b82 <strchr>
  80215d:	83 c4 08             	add    $0x8,%esp
  802160:	85 c0                	test   %eax,%eax
  802162:	74 dc                	je     802140 <strsplit+0x8c>
			string++;
	}
  802164:	e9 6e ff ff ff       	jmp    8020d7 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  802169:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  80216a:	8b 45 14             	mov    0x14(%ebp),%eax
  80216d:	8b 00                	mov    (%eax),%eax
  80216f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802176:	8b 45 10             	mov    0x10(%ebp),%eax
  802179:	01 d0                	add    %edx,%eax
  80217b:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  802181:	b8 01 00 00 00       	mov    $0x1,%eax
}
  802186:	c9                   	leave  
  802187:	c3                   	ret    

00802188 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  802188:	55                   	push   %ebp
  802189:	89 e5                	mov    %esp,%ebp
  80218b:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  80218e:	8b 45 08             	mov    0x8(%ebp),%eax
  802191:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  802194:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80219b:	eb 4a                	jmp    8021e7 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  80219d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8021a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8021a3:	01 c2                	add    %eax,%edx
  8021a5:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8021a8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8021ab:	01 c8                	add    %ecx,%eax
  8021ad:	8a 00                	mov    (%eax),%al
  8021af:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  8021b1:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8021b4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8021b7:	01 d0                	add    %edx,%eax
  8021b9:	8a 00                	mov    (%eax),%al
  8021bb:	3c 40                	cmp    $0x40,%al
  8021bd:	7e 25                	jle    8021e4 <str2lower+0x5c>
  8021bf:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8021c2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8021c5:	01 d0                	add    %edx,%eax
  8021c7:	8a 00                	mov    (%eax),%al
  8021c9:	3c 5a                	cmp    $0x5a,%al
  8021cb:	7f 17                	jg     8021e4 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8021cd:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8021d0:	8b 45 08             	mov    0x8(%ebp),%eax
  8021d3:	01 d0                	add    %edx,%eax
  8021d5:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8021d8:	8b 55 08             	mov    0x8(%ebp),%edx
  8021db:	01 ca                	add    %ecx,%edx
  8021dd:	8a 12                	mov    (%edx),%dl
  8021df:	83 c2 20             	add    $0x20,%edx
  8021e2:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8021e4:	ff 45 fc             	incl   -0x4(%ebp)
  8021e7:	ff 75 0c             	pushl  0xc(%ebp)
  8021ea:	e8 01 f8 ff ff       	call   8019f0 <strlen>
  8021ef:	83 c4 04             	add    $0x4,%esp
  8021f2:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8021f5:	7f a6                	jg     80219d <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  8021f7:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8021fa:	c9                   	leave  
  8021fb:	c3                   	ret    

008021fc <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  8021fc:	55                   	push   %ebp
  8021fd:	89 e5                	mov    %esp,%ebp
  8021ff:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  802202:	a1 10 50 80 00       	mov    0x805010,%eax
  802207:	85 c0                	test   %eax,%eax
  802209:	74 2d                	je     802238 <uheap_init+0x3c>
	{
		buddy_init();
  80220b:	e8 d8 0d 00 00       	call   802fe8 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  802210:	e8 82 0c 00 00       	call   802e97 <sys_get_uheap_strategy>
  802215:	a3 48 50 80 00       	mov    %eax,0x805048
		uheapPageAllocStart = USER_HEAP_START;
  80221a:	c7 05 20 51 80 00 00 	movl   $0x80000000,0x805120
  802221:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  802224:	c7 05 4c 50 80 00 00 	movl   $0x80000000,0x80504c
  80222b:	00 00 80 
		__firstTimeFlag = 0;
  80222e:	c7 05 10 50 80 00 00 	movl   $0x0,0x805010
  802235:	00 00 00 
	}
}
  802238:	90                   	nop
  802239:	c9                   	leave  
  80223a:	c3                   	ret    

0080223b <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  80223b:	55                   	push   %ebp
  80223c:	89 e5                	mov    %esp,%ebp
  80223e:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  802241:	8b 45 08             	mov    0x8(%ebp),%eax
  802244:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  802247:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80224a:	05 00 00 00 80       	add    $0x80000000,%eax
  80224f:	c1 e8 0c             	shr    $0xc,%eax
  802252:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  802255:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802258:	c9                   	leave  
  802259:	c3                   	ret    

0080225a <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  80225a:	55                   	push   %ebp
  80225b:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  80225d:	8b 45 08             	mov    0x8(%ebp),%eax
  802260:	05 00 00 08 00       	add    $0x80000,%eax
  802265:	c1 e0 0c             	shl    $0xc,%eax
}
  802268:	5d                   	pop    %ebp
  802269:	c3                   	ret    

0080226a <uremgap>:

void uremgap(uint32 curgap)
{
  80226a:	55                   	push   %ebp
  80226b:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  80226d:	8b 45 08             	mov    0x8(%ebp),%eax
  802270:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  802277:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  80227c:	74 1d                	je     80229b <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  80227e:	8b 45 08             	mov    0x8(%ebp),%eax
  802281:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  802288:	8b 55 08             	mov    0x8(%ebp),%edx
  80228b:	8b 14 95 a0 51 98 00 	mov    0x9851a0(,%edx,4),%edx
  802292:	89 14 85 a0 51 98 00 	mov    %edx,0x9851a0(,%eax,4)
  802299:	eb 0f                	jmp    8022aa <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  80229b:	8b 45 08             	mov    0x8(%ebp),%eax
  80229e:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  8022a5:	a3 0c 50 80 00       	mov    %eax,0x80500c

    if (uprev[curgap] != UMAXXING)
  8022aa:	8b 45 08             	mov    0x8(%ebp),%eax
  8022ad:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  8022b4:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8022b9:	74 1d                	je     8022d8 <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  8022bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8022be:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  8022c5:	8b 55 08             	mov    0x8(%ebp),%edx
  8022c8:	8b 14 95 80 51 90 00 	mov    0x905180(,%edx,4),%edx
  8022cf:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)
  8022d6:	eb 0f                	jmp    8022e7 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  8022d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8022db:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  8022e2:	a3 08 50 80 00       	mov    %eax,0x805008

    unext[curgap] = UMAXXING;
  8022e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8022ea:	c7 04 85 80 51 90 00 	movl   $0xa0000000,0x905180(,%eax,4)
  8022f1:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  8022f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8022f8:	c7 04 85 a0 51 98 00 	movl   $0xa0000000,0x9851a0(,%eax,4)
  8022ff:	00 00 00 a0 
}
  802303:	90                   	nop
  802304:	5d                   	pop    %ebp
  802305:	c3                   	ret    

00802306 <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  802306:	55                   	push   %ebp
  802307:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  802309:	8b 45 0c             	mov    0xc(%ebp),%eax
  80230c:	8b 55 08             	mov    0x8(%ebp),%edx
  80230f:	89 14 85 a0 51 98 00 	mov    %edx,0x9851a0(,%eax,4)

    if (idxafter == UMAXXING)
  802316:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  80231d:	75 1a                	jne    802339 <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  80231f:	8b 15 08 50 80 00    	mov    0x805008,%edx
  802325:	8b 45 0c             	mov    0xc(%ebp),%eax
  802328:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)
        UFirstGap = curgap;
  80232f:	8b 45 0c             	mov    0xc(%ebp),%eax
  802332:	a3 08 50 80 00       	mov    %eax,0x805008
  802337:	eb 21                	jmp    80235a <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  802339:	8b 45 08             	mov    0x8(%ebp),%eax
  80233c:	8b 14 85 80 51 90 00 	mov    0x905180(,%eax,4),%edx
  802343:	8b 45 0c             	mov    0xc(%ebp),%eax
  802346:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)
        unext[idxafter] = curgap;
  80234d:	8b 45 08             	mov    0x8(%ebp),%eax
  802350:	8b 55 0c             	mov    0xc(%ebp),%edx
  802353:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  80235a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80235d:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  802364:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  802369:	74 16                	je     802381 <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  80236b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80236e:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  802375:	8b 55 0c             	mov    0xc(%ebp),%edx
  802378:	89 14 85 a0 51 98 00 	mov    %edx,0x9851a0(,%eax,4)
    else
        ULastGap = curgap;
}
  80237f:	eb 08                	jmp    802389 <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  802381:	8b 45 0c             	mov    0xc(%ebp),%eax
  802384:	a3 0c 50 80 00       	mov    %eax,0x80500c
}
  802389:	90                   	nop
  80238a:	5d                   	pop    %ebp
  80238b:	c3                   	ret    

0080238c <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  80238c:	55                   	push   %ebp
  80238d:	89 e5                	mov    %esp,%ebp
  80238f:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  802392:	83 ec 0c             	sub    $0xc,%esp
  802395:	68 00 10 00 00       	push   $0x1000
  80239a:	e8 6a 00 00 00       	call   802409 <malloc>
  80239f:	83 c4 10             	add    $0x10,%esp
  8023a2:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  8023a5:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8023a9:	75 07                	jne    8023b2 <create_buddy_space+0x26>
  8023ab:	b8 00 00 00 00       	mov    $0x0,%eax
  8023b0:	eb 22                	jmp    8023d4 <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  8023b2:	83 ec 0c             	sub    $0xc,%esp
  8023b5:	ff 75 f4             	pushl  -0xc(%ebp)
  8023b8:	e8 7e fe ff ff       	call   80223b <ugetindex>
  8023bd:	83 c4 10             	add    $0x10,%esp
  8023c0:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  8023c3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023c6:	c7 04 85 c0 51 a0 00 	movl   $0x1,0xa051c0(,%eax,4)
  8023cd:	01 00 00 00 
	return va;
  8023d1:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8023d4:	c9                   	leave  
  8023d5:	c3                   	ret    

008023d6 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  8023d6:	55                   	push   %ebp
  8023d7:	89 e5                	mov    %esp,%ebp
  8023d9:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  8023dc:	ff 75 08             	pushl  0x8(%ebp)
  8023df:	e8 57 fe ff ff       	call   80223b <ugetindex>
  8023e4:	83 c4 04             	add    $0x4,%esp
  8023e7:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  8023ea:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8023ed:	c7 04 85 c0 51 a0 00 	movl   $0x0,0xa051c0(,%eax,4)
  8023f4:	00 00 00 00 
	free(va);
  8023f8:	83 ec 0c             	sub    $0xc,%esp
  8023fb:	ff 75 08             	pushl  0x8(%ebp)
  8023fe:	e8 50 02 00 00       	call   802653 <free>
  802403:	83 c4 10             	add    $0x10,%esp
}
  802406:	90                   	nop
  802407:	c9                   	leave  
  802408:	c3                   	ret    

00802409 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  802409:	55                   	push   %ebp
  80240a:	89 e5                	mov    %esp,%ebp
  80240c:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  80240f:	e8 e8 fd ff ff       	call   8021fc <uheap_init>
	if (size == 0) return NULL ;
  802414:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802418:	75 0a                	jne    802424 <malloc+0x1b>
  80241a:	b8 00 00 00 00       	mov    $0x0,%eax
  80241f:	e9 2d 02 00 00       	jmp    802651 <malloc+0x248>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  802424:	8b 45 08             	mov    0x8(%ebp),%eax
  802427:	83 c0 0a             	add    $0xa,%eax
  80242a:	3d 00 08 00 00       	cmp    $0x800,%eax
  80242f:	77 13                	ja     802444 <malloc+0x3b>
  802431:	83 ec 0c             	sub    $0xc,%esp
  802434:	ff 75 08             	pushl  0x8(%ebp)
  802437:	e8 66 0c 00 00       	call   8030a2 <alloc_block>
  80243c:	83 c4 10             	add    $0x10,%esp
  80243f:	e9 0d 02 00 00       	jmp    802651 <malloc+0x248>
	size = ROUNDUP(size, PAGE_SIZE);
  802444:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  80244b:	8b 55 08             	mov    0x8(%ebp),%edx
  80244e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802451:	01 d0                	add    %edx,%eax
  802453:	48                   	dec    %eax
  802454:	89 45 e8             	mov    %eax,-0x18(%ebp)
  802457:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80245a:	ba 00 00 00 00       	mov    $0x0,%edx
  80245f:	f7 75 ec             	divl   -0x14(%ebp)
  802462:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802465:	29 d0                	sub    %edx,%eax
  802467:	89 45 08             	mov    %eax,0x8(%ebp)
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  80246a:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  802471:	76 0a                	jbe    80247d <malloc+0x74>
  802473:	b8 00 00 00 00       	mov    $0x0,%eax
  802478:	e9 d4 01 00 00       	jmp    802651 <malloc+0x248>
	uint32 cur, mx = UMAXXING;
  80247d:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  802484:	a1 08 50 80 00       	mov    0x805008,%eax
  802489:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80248c:	eb 4b                	jmp    8024d9 <malloc+0xd0>
	{
		if(usz[cur] == size){
  80248e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802491:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  802498:	3b 45 08             	cmp    0x8(%ebp),%eax
  80249b:	75 08                	jne    8024a5 <malloc+0x9c>
			mx = cur;
  80249d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8024a0:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  8024a3:	eb 3d                	jmp    8024e2 <malloc+0xd9>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  8024a5:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  8024ac:	74 18                	je     8024c6 <malloc+0xbd>
  8024ae:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8024b1:	8b 14 85 60 51 88 00 	mov    0x885160(,%eax,4),%edx
  8024b8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8024bb:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  8024c2:	39 c2                	cmp    %eax,%edx
  8024c4:	73 06                	jae    8024cc <malloc+0xc3>
  8024c6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8024c9:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	size = ROUNDUP(size, PAGE_SIZE);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  8024cc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8024cf:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  8024d6:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8024d9:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  8024e0:	75 ac                	jne    80248e <malloc+0x85>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  8024e2:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  8024e9:	0f 84 a3 00 00 00    	je     802592 <malloc+0x189>
  8024ef:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8024f2:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  8024f9:	3b 45 08             	cmp    0x8(%ebp),%eax
  8024fc:	0f 86 90 00 00 00    	jbe    802592 <malloc+0x189>
		uint32 ret = ugetaddr(mx);
  802502:	83 ec 0c             	sub    $0xc,%esp
  802505:	ff 75 f0             	pushl  -0x10(%ebp)
  802508:	e8 4d fd ff ff       	call   80225a <ugetaddr>
  80250d:	83 c4 10             	add    $0x10,%esp
  802510:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  802513:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802516:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  80251d:	2b 45 08             	sub    0x8(%ebp),%eax
  802520:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  802523:	8b 45 08             	mov    0x8(%ebp),%eax
  802526:	c1 e8 0c             	shr    $0xc,%eax
  802529:	89 c2                	mov    %eax,%edx
  80252b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80252e:	01 d0                	add    %edx,%eax
  802530:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  802533:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802536:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  80253d:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  802540:	83 ec 0c             	sub    $0xc,%esp
  802543:	ff 75 f0             	pushl  -0x10(%ebp)
  802546:	e8 1f fd ff ff       	call   80226a <uremgap>
  80254b:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  80254e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802551:	8b 55 08             	mov    0x8(%ebp),%edx
  802554:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
		usz[newadd] = newsz;
  80255b:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80255e:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802561:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
		uaddgap(prv, newadd);
  802568:	83 ec 08             	sub    $0x8,%esp
  80256b:	ff 75 dc             	pushl  -0x24(%ebp)
  80256e:	ff 75 d8             	pushl  -0x28(%ebp)
  802571:	e8 90 fd ff ff       	call   802306 <uaddgap>
  802576:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  802579:	83 ec 08             	sub    $0x8,%esp
  80257c:	ff 75 08             	pushl  0x8(%ebp)
  80257f:	ff 75 e4             	pushl  -0x1c(%ebp)
  802582:	e8 45 0a 00 00       	call   802fcc <sys_allocate_user_mem>
  802587:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  80258a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80258d:	e9 bf 00 00 00       	jmp    802651 <malloc+0x248>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  802592:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  802599:	74 51                	je     8025ec <malloc+0x1e3>
  80259b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80259e:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  8025a5:	3b 45 08             	cmp    0x8(%ebp),%eax
  8025a8:	75 42                	jne    8025ec <malloc+0x1e3>
		uint32 ret = ugetaddr(mx);
  8025aa:	83 ec 0c             	sub    $0xc,%esp
  8025ad:	ff 75 f0             	pushl  -0x10(%ebp)
  8025b0:	e8 a5 fc ff ff       	call   80225a <ugetaddr>
  8025b5:	83 c4 10             	add    $0x10,%esp
  8025b8:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  8025bb:	83 ec 0c             	sub    $0xc,%esp
  8025be:	ff 75 f0             	pushl  -0x10(%ebp)
  8025c1:	e8 a4 fc ff ff       	call   80226a <uremgap>
  8025c6:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  8025c9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8025cc:	8b 55 08             	mov    0x8(%ebp),%edx
  8025cf:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
		sys_allocate_user_mem(ret, size);
  8025d6:	83 ec 08             	sub    $0x8,%esp
  8025d9:	ff 75 08             	pushl  0x8(%ebp)
  8025dc:	ff 75 d4             	pushl  -0x2c(%ebp)
  8025df:	e8 e8 09 00 00       	call   802fcc <sys_allocate_user_mem>
  8025e4:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8025e7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8025ea:	eb 65                	jmp    802651 <malloc+0x248>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  8025ec:	a1 4c 50 80 00       	mov    0x80504c,%eax
  8025f1:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  8025f6:	29 c2                	sub    %eax,%edx
  8025f8:	89 d0                	mov    %edx,%eax
  8025fa:	3b 45 08             	cmp    0x8(%ebp),%eax
  8025fd:	73 07                	jae    802606 <malloc+0x1fd>
  8025ff:	b8 00 00 00 00       	mov    $0x0,%eax
  802604:	eb 4b                	jmp    802651 <malloc+0x248>
		uint32 ret = uheapPageAllocBreak;
  802606:	a1 4c 50 80 00       	mov    0x80504c,%eax
  80260b:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  80260e:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802611:	83 ec 0c             	sub    $0xc,%esp
  802614:	50                   	push   %eax
  802615:	e8 21 fc ff ff       	call   80223b <ugetindex>
  80261a:	83 c4 10             	add    $0x10,%esp
  80261d:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  802620:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802623:	8b 55 08             	mov    0x8(%ebp),%edx
  802626:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
		uheapPageAllocBreak += size;
  80262d:	8b 15 4c 50 80 00    	mov    0x80504c,%edx
  802633:	8b 45 08             	mov    0x8(%ebp),%eax
  802636:	01 d0                	add    %edx,%eax
  802638:	a3 4c 50 80 00       	mov    %eax,0x80504c
		sys_allocate_user_mem(ret, size);
  80263d:	83 ec 08             	sub    $0x8,%esp
  802640:	ff 75 08             	pushl  0x8(%ebp)
  802643:	ff 75 d0             	pushl  -0x30(%ebp)
  802646:	e8 81 09 00 00       	call   802fcc <sys_allocate_user_mem>
  80264b:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  80264e:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  802651:	c9                   	leave  
  802652:	c3                   	ret    

00802653 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  802653:	55                   	push   %ebp
  802654:	89 e5                	mov    %esp,%ebp
  802656:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  802659:	8b 45 08             	mov    0x8(%ebp),%eax
  80265c:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  80265f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802662:	85 c0                	test   %eax,%eax
  802664:	0f 89 fd 01 00 00    	jns    802867 <free+0x214>
  80266a:	a1 4c 50 80 00       	mov    0x80504c,%eax
  80266f:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  802672:	0f 83 ef 01 00 00    	jae    802867 <free+0x214>
  802678:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80267c:	0f 84 e5 01 00 00    	je     802867 <free+0x214>
	uint32 index = ugetindex((void*)va);
  802682:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802685:	50                   	push   %eax
  802686:	e8 b0 fb ff ff       	call   80223b <ugetindex>
  80268b:	83 c4 04             	add    $0x4,%esp
  80268e:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  802691:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802694:	8b 04 85 c0 51 a0 00 	mov    0xa051c0(,%eax,4),%eax
  80269b:	85 c0                	test   %eax,%eax
  80269d:	74 13                	je     8026b2 <free+0x5f>
		free_block(virtual_address);
  80269f:	83 ec 0c             	sub    $0xc,%esp
  8026a2:	ff 75 08             	pushl  0x8(%ebp)
  8026a5:	e8 ae 0e 00 00       	call   803558 <free_block>
  8026aa:	83 c4 10             	add    $0x10,%esp
		return;
  8026ad:	e9 b9 01 00 00       	jmp    80286b <free+0x218>
	}
	uint32 size = usz[index];
  8026b2:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8026b5:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  8026bc:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  8026bf:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8026c2:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  8026c5:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  8026cc:	a1 08 50 80 00       	mov    0x805008,%eax
  8026d1:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8026d4:	eb 1b                	jmp    8026f1 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  8026d6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8026d9:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8026dc:	73 1e                	jae    8026fc <free+0xa9>
  8026de:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8026e1:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  8026e4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8026e7:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  8026ee:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8026f1:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  8026f8:	75 dc                	jne    8026d6 <free+0x83>
  8026fa:	eb 01                	jmp    8026fd <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  8026fc:	90                   	nop
	}
	uaddgap(insertidx, cur);
  8026fd:	83 ec 08             	sub    $0x8,%esp
  802700:	ff 75 e0             	pushl  -0x20(%ebp)
  802703:	ff 75 f0             	pushl  -0x10(%ebp)
  802706:	e8 fb fb ff ff       	call   802306 <uaddgap>
  80270b:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  80270e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802711:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  802718:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  80271b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80271e:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  802725:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  802728:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  80272f:	74 55                	je     802786 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  802731:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802734:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  80273b:	c1 e8 0c             	shr    $0xc,%eax
  80273e:	89 c2                	mov    %eax,%edx
  802740:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802743:	01 d0                	add    %edx,%eax
  802745:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  802748:	75 3c                	jne    802786 <free+0x133>
			usz[cur] += usz[nxt];
  80274a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80274d:	8b 14 85 60 51 88 00 	mov    0x885160(,%eax,4),%edx
  802754:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802757:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  80275e:	01 c2                	add    %eax,%edx
  802760:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802763:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
			usz[nxt] = 0;
  80276a:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80276d:	c7 04 85 60 51 88 00 	movl   $0x0,0x885160(,%eax,4)
  802774:	00 00 00 00 
			uremgap(nxt);
  802778:	83 ec 0c             	sub    $0xc,%esp
  80277b:	ff 75 dc             	pushl  -0x24(%ebp)
  80277e:	e8 e7 fa ff ff       	call   80226a <uremgap>
  802783:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  802786:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  80278d:	74 5b                	je     8027ea <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  80278f:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802792:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  802799:	c1 e8 0c             	shr    $0xc,%eax
  80279c:	89 c2                	mov    %eax,%edx
  80279e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8027a1:	01 d0                	add    %edx,%eax
  8027a3:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8027a6:	75 42                	jne    8027ea <free+0x197>
			usz[prv] += usz[cur];
  8027a8:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8027ab:	8b 14 85 60 51 88 00 	mov    0x885160(,%eax,4),%edx
  8027b2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8027b5:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  8027bc:	01 c2                	add    %eax,%edx
  8027be:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8027c1:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
			usz[cur] = 0;
  8027c8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8027cb:	c7 04 85 60 51 88 00 	movl   $0x0,0x885160(,%eax,4)
  8027d2:	00 00 00 00 
			uremgap(cur);
  8027d6:	83 ec 0c             	sub    $0xc,%esp
  8027d9:	ff 75 e0             	pushl  -0x20(%ebp)
  8027dc:	e8 89 fa ff ff       	call   80226a <uremgap>
  8027e1:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  8027e4:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8027e7:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  8027ea:	83 ec 08             	sub    $0x8,%esp
  8027ed:	ff 75 e4             	pushl  -0x1c(%ebp)
  8027f0:	ff 75 ec             	pushl  -0x14(%ebp)
  8027f3:	e8 b8 07 00 00       	call   802fb0 <sys_free_user_mem>
  8027f8:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  8027fb:	eb 5c                	jmp    802859 <free+0x206>
		uint32 tmp = ULastGap;
  8027fd:	a1 0c 50 80 00       	mov    0x80500c,%eax
  802802:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  802805:	83 ec 0c             	sub    $0xc,%esp
  802808:	ff 75 d4             	pushl  -0x2c(%ebp)
  80280b:	e8 4a fa ff ff       	call   80225a <ugetaddr>
  802810:	83 c4 10             	add    $0x10,%esp
  802813:	89 c2                	mov    %eax,%edx
  802815:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802818:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  80281f:	01 c2                	add    %eax,%edx
  802821:	a1 4c 50 80 00       	mov    0x80504c,%eax
  802826:	39 c2                	cmp    %eax,%edx
  802828:	75 40                	jne    80286a <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  80282a:	83 ec 0c             	sub    $0xc,%esp
  80282d:	ff 75 d4             	pushl  -0x2c(%ebp)
  802830:	e8 25 fa ff ff       	call   80225a <ugetaddr>
  802835:	83 c4 10             	add    $0x10,%esp
  802838:	a3 4c 50 80 00       	mov    %eax,0x80504c
		uremgap(tmp);
  80283d:	83 ec 0c             	sub    $0xc,%esp
  802840:	ff 75 d4             	pushl  -0x2c(%ebp)
  802843:	e8 22 fa ff ff       	call   80226a <uremgap>
  802848:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  80284b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80284e:	c7 04 85 60 51 88 00 	movl   $0x0,0x885160(,%eax,4)
  802855:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  802859:	a1 0c 50 80 00       	mov    0x80500c,%eax
  80285e:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  802863:	75 98                	jne    8027fd <free+0x1aa>
  802865:	eb 04                	jmp    80286b <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  802867:	90                   	nop
  802868:	eb 01                	jmp    80286b <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  80286a:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  80286b:	c9                   	leave  
  80286c:	c3                   	ret    

0080286d <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  80286d:	55                   	push   %ebp
  80286e:	89 e5                	mov    %esp,%ebp
  802870:	83 ec 38             	sub    $0x38,%esp
  802873:	8b 45 10             	mov    0x10(%ebp),%eax
  802876:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802879:	e8 7e f9 ff ff       	call   8021fc <uheap_init>
	if (size == 0) return NULL ;
  80287e:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802882:	75 0a                	jne    80288e <smalloc+0x21>
  802884:	b8 00 00 00 00       	mov    $0x0,%eax
  802889:	e9 93 00 00 00       	jmp    802921 <smalloc+0xb4>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  80288e:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  802895:	8b 55 0c             	mov    0xc(%ebp),%edx
  802898:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80289b:	01 d0                	add    %edx,%eax
  80289d:	48                   	dec    %eax
  80289e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8028a1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028a4:	ba 00 00 00 00       	mov    $0x0,%edx
  8028a9:	f7 75 f4             	divl   -0xc(%ebp)
  8028ac:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028af:	29 d0                	sub    %edx,%eax
  8028b1:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  8028b4:	83 ec 0c             	sub    $0xc,%esp
  8028b7:	ff 75 ec             	pushl  -0x14(%ebp)
  8028ba:	e8 4a fb ff ff       	call   802409 <malloc>
  8028bf:	83 c4 10             	add    $0x10,%esp
  8028c2:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  8028c5:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8028c9:	75 07                	jne    8028d2 <smalloc+0x65>
  8028cb:	b8 00 00 00 00       	mov    $0x0,%eax
  8028d0:	eb 4f                	jmp    802921 <smalloc+0xb4>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  8028d2:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  8028d6:	ff 75 e8             	pushl  -0x18(%ebp)
  8028d9:	50                   	push   %eax
  8028da:	ff 75 0c             	pushl  0xc(%ebp)
  8028dd:	ff 75 08             	pushl  0x8(%ebp)
  8028e0:	e8 87 03 00 00       	call   802c6c <sys_create_shared_object>
  8028e5:	83 c4 10             	add    $0x10,%esp
  8028e8:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret<=0){
  8028eb:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8028ef:	7f 15                	jg     802906 <smalloc+0x99>
		free(va);
  8028f1:	83 ec 0c             	sub    $0xc,%esp
  8028f4:	ff 75 e8             	pushl  -0x18(%ebp)
  8028f7:	e8 57 fd ff ff       	call   802653 <free>
  8028fc:	83 c4 10             	add    $0x10,%esp
		return NULL;
  8028ff:	b8 00 00 00 00       	mov    $0x0,%eax
  802904:	eb 1b                	jmp    802921 <smalloc+0xb4>
	}
	Shared_ID[ugetindex(va)]=ret;
  802906:	83 ec 0c             	sub    $0xc,%esp
  802909:	ff 75 e8             	pushl  -0x18(%ebp)
  80290c:	e8 2a f9 ff ff       	call   80223b <ugetindex>
  802911:	83 c4 10             	add    $0x10,%esp
  802914:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802917:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
	return va;
  80291e:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  802921:	c9                   	leave  
  802922:	c3                   	ret    

00802923 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  802923:	55                   	push   %ebp
  802924:	89 e5                	mov    %esp,%ebp
  802926:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802929:	e8 ce f8 ff ff       	call   8021fc <uheap_init>
	//==============================================================
	int size = 0;
  80292e:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int id = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  802935:	8b 45 08             	mov    0x8(%ebp),%eax
  802938:	83 ec 04             	sub    $0x4,%esp
  80293b:	8d 55 e0             	lea    -0x20(%ebp),%edx
  80293e:	52                   	push   %edx
  80293f:	ff 75 0c             	pushl  0xc(%ebp)
  802942:	50                   	push   %eax
  802943:	e8 4e 03 00 00       	call   802c96 <sys_get_share_info>
  802948:	83 c4 10             	add    $0x10,%esp
  80294b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(id<=0) return NULL;
  80294e:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802952:	7f 0a                	jg     80295e <sget+0x3b>
  802954:	b8 00 00 00 00       	mov    $0x0,%eax
  802959:	e9 91 00 00 00       	jmp    8029ef <sget+0xcc>
	size = ROUNDUP(size, PAGE_SIZE);
  80295e:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  802965:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802968:	89 c2                	mov    %eax,%edx
  80296a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80296d:	01 d0                	add    %edx,%eax
  80296f:	48                   	dec    %eax
  802970:	89 45 ec             	mov    %eax,-0x14(%ebp)
  802973:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802976:	ba 00 00 00 00       	mov    $0x0,%edx
  80297b:	f7 75 f0             	divl   -0x10(%ebp)
  80297e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802981:	29 d0                	sub    %edx,%eax
  802983:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  802986:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802989:	83 ec 0c             	sub    $0xc,%esp
  80298c:	50                   	push   %eax
  80298d:	e8 77 fa ff ff       	call   802409 <malloc>
  802992:	83 c4 10             	add    $0x10,%esp
  802995:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  802998:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80299c:	75 07                	jne    8029a5 <sget+0x82>
  80299e:	b8 00 00 00 00       	mov    $0x0,%eax
  8029a3:	eb 4a                	jmp    8029ef <sget+0xcc>
	int ret = sys_get_shared_object(id, va);
  8029a5:	83 ec 08             	sub    $0x8,%esp
  8029a8:	ff 75 e8             	pushl  -0x18(%ebp)
  8029ab:	ff 75 f4             	pushl  -0xc(%ebp)
  8029ae:	e8 01 03 00 00       	call   802cb4 <sys_get_shared_object>
  8029b3:	83 c4 10             	add    $0x10,%esp
  8029b6:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret){
  8029b9:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8029bd:	74 15                	je     8029d4 <sget+0xb1>
		free(va);
  8029bf:	83 ec 0c             	sub    $0xc,%esp
  8029c2:	ff 75 e8             	pushl  -0x18(%ebp)
  8029c5:	e8 89 fc ff ff       	call   802653 <free>
  8029ca:	83 c4 10             	add    $0x10,%esp
		return NULL;
  8029cd:	b8 00 00 00 00       	mov    $0x0,%eax
  8029d2:	eb 1b                	jmp    8029ef <sget+0xcc>
	}
	Shared_ID[ugetindex(va)]=id;
  8029d4:	83 ec 0c             	sub    $0xc,%esp
  8029d7:	ff 75 e8             	pushl  -0x18(%ebp)
  8029da:	e8 5c f8 ff ff       	call   80223b <ugetindex>
  8029df:	83 c4 10             	add    $0x10,%esp
  8029e2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8029e5:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
	return va;
  8029ec:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  8029ef:	c9                   	leave  
  8029f0:	c3                   	ret    

008029f1 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  8029f1:	55                   	push   %ebp
  8029f2:	89 e5                	mov    %esp,%ebp
  8029f4:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
  8029f7:	8b 45 08             	mov    0x8(%ebp),%eax
  8029fa:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  8029fd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a00:	85 c0                	test   %eax,%eax
  802a02:	79 6b                	jns    802a6f <sfree+0x7e>
  802a04:	a1 4c 50 80 00       	mov    0x80504c,%eax
  802a09:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  802a0c:	73 61                	jae    802a6f <sfree+0x7e>
  802a0e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a11:	25 ff 0f 00 00       	and    $0xfff,%eax
  802a16:	85 c0                	test   %eax,%eax
  802a18:	75 55                	jne    802a6f <sfree+0x7e>
	uint32 i = ugetindex(virtual_address);
  802a1a:	ff 75 08             	pushl  0x8(%ebp)
  802a1d:	e8 19 f8 ff ff       	call   80223b <ugetindex>
  802a22:	83 c4 04             	add    $0x4,%esp
  802a25:	89 45 f0             	mov    %eax,-0x10(%ebp)
	uint32 id = Shared_ID[i];
  802a28:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a2b:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  802a32:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  802a35:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  802a39:	74 37                	je     802a72 <sfree+0x81>
  802a3b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802a3e:	83 ec 08             	sub    $0x8,%esp
  802a41:	ff 75 08             	pushl  0x8(%ebp)
  802a44:	50                   	push   %eax
  802a45:	e8 87 02 00 00       	call   802cd1 <sys_delete_shared_object>
  802a4a:	83 c4 10             	add    $0x10,%esp
  802a4d:	85 c0                	test   %eax,%eax
  802a4f:	75 21                	jne    802a72 <sfree+0x81>
	Shared_ID[i]=0;
  802a51:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a54:	c7 04 85 40 51 80 00 	movl   $0x0,0x805140(,%eax,4)
  802a5b:	00 00 00 00 
	free(virtual_address);
  802a5f:	83 ec 0c             	sub    $0xc,%esp
  802a62:	ff 75 08             	pushl  0x8(%ebp)
  802a65:	e8 e9 fb ff ff       	call   802653 <free>
  802a6a:	83 c4 10             	add    $0x10,%esp
  802a6d:	eb 04                	jmp    802a73 <sfree+0x82>
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  802a6f:	90                   	nop
  802a70:	eb 01                	jmp    802a73 <sfree+0x82>
	uint32 i = ugetindex(virtual_address);
	uint32 id = Shared_ID[i];
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  802a72:	90                   	nop
	Shared_ID[i]=0;
	free(virtual_address);
}
  802a73:	c9                   	leave  
  802a74:	c3                   	ret    

00802a75 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  802a75:	55                   	push   %ebp
  802a76:	89 e5                	mov    %esp,%ebp
  802a78:	57                   	push   %edi
  802a79:	56                   	push   %esi
  802a7a:	53                   	push   %ebx
  802a7b:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  802a7e:	8b 45 08             	mov    0x8(%ebp),%eax
  802a81:	8b 55 0c             	mov    0xc(%ebp),%edx
  802a84:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802a87:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802a8a:	8b 7d 18             	mov    0x18(%ebp),%edi
  802a8d:	8b 75 1c             	mov    0x1c(%ebp),%esi
  802a90:	cd 30                	int    $0x30
  802a92:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  802a95:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802a98:	83 c4 10             	add    $0x10,%esp
  802a9b:	5b                   	pop    %ebx
  802a9c:	5e                   	pop    %esi
  802a9d:	5f                   	pop    %edi
  802a9e:	5d                   	pop    %ebp
  802a9f:	c3                   	ret    

00802aa0 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  802aa0:	55                   	push   %ebp
  802aa1:	89 e5                	mov    %esp,%ebp
  802aa3:	83 ec 04             	sub    $0x4,%esp
  802aa6:	8b 45 10             	mov    0x10(%ebp),%eax
  802aa9:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  802aac:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802aaf:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802ab3:	8b 45 08             	mov    0x8(%ebp),%eax
  802ab6:	6a 00                	push   $0x0
  802ab8:	51                   	push   %ecx
  802ab9:	52                   	push   %edx
  802aba:	ff 75 0c             	pushl  0xc(%ebp)
  802abd:	50                   	push   %eax
  802abe:	6a 00                	push   $0x0
  802ac0:	e8 b0 ff ff ff       	call   802a75 <syscall>
  802ac5:	83 c4 18             	add    $0x18,%esp
}
  802ac8:	90                   	nop
  802ac9:	c9                   	leave  
  802aca:	c3                   	ret    

00802acb <sys_cgetc>:

int
sys_cgetc(void)
{
  802acb:	55                   	push   %ebp
  802acc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  802ace:	6a 00                	push   $0x0
  802ad0:	6a 00                	push   $0x0
  802ad2:	6a 00                	push   $0x0
  802ad4:	6a 00                	push   $0x0
  802ad6:	6a 00                	push   $0x0
  802ad8:	6a 02                	push   $0x2
  802ada:	e8 96 ff ff ff       	call   802a75 <syscall>
  802adf:	83 c4 18             	add    $0x18,%esp
}
  802ae2:	c9                   	leave  
  802ae3:	c3                   	ret    

00802ae4 <sys_lock_cons>:

void sys_lock_cons(void)
{
  802ae4:	55                   	push   %ebp
  802ae5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  802ae7:	6a 00                	push   $0x0
  802ae9:	6a 00                	push   $0x0
  802aeb:	6a 00                	push   $0x0
  802aed:	6a 00                	push   $0x0
  802aef:	6a 00                	push   $0x0
  802af1:	6a 03                	push   $0x3
  802af3:	e8 7d ff ff ff       	call   802a75 <syscall>
  802af8:	83 c4 18             	add    $0x18,%esp
}
  802afb:	90                   	nop
  802afc:	c9                   	leave  
  802afd:	c3                   	ret    

00802afe <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  802afe:	55                   	push   %ebp
  802aff:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  802b01:	6a 00                	push   $0x0
  802b03:	6a 00                	push   $0x0
  802b05:	6a 00                	push   $0x0
  802b07:	6a 00                	push   $0x0
  802b09:	6a 00                	push   $0x0
  802b0b:	6a 04                	push   $0x4
  802b0d:	e8 63 ff ff ff       	call   802a75 <syscall>
  802b12:	83 c4 18             	add    $0x18,%esp
}
  802b15:	90                   	nop
  802b16:	c9                   	leave  
  802b17:	c3                   	ret    

00802b18 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  802b18:	55                   	push   %ebp
  802b19:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  802b1b:	8b 55 0c             	mov    0xc(%ebp),%edx
  802b1e:	8b 45 08             	mov    0x8(%ebp),%eax
  802b21:	6a 00                	push   $0x0
  802b23:	6a 00                	push   $0x0
  802b25:	6a 00                	push   $0x0
  802b27:	52                   	push   %edx
  802b28:	50                   	push   %eax
  802b29:	6a 08                	push   $0x8
  802b2b:	e8 45 ff ff ff       	call   802a75 <syscall>
  802b30:	83 c4 18             	add    $0x18,%esp
}
  802b33:	c9                   	leave  
  802b34:	c3                   	ret    

00802b35 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  802b35:	55                   	push   %ebp
  802b36:	89 e5                	mov    %esp,%ebp
  802b38:	56                   	push   %esi
  802b39:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  802b3a:	8b 75 18             	mov    0x18(%ebp),%esi
  802b3d:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802b40:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802b43:	8b 55 0c             	mov    0xc(%ebp),%edx
  802b46:	8b 45 08             	mov    0x8(%ebp),%eax
  802b49:	56                   	push   %esi
  802b4a:	53                   	push   %ebx
  802b4b:	51                   	push   %ecx
  802b4c:	52                   	push   %edx
  802b4d:	50                   	push   %eax
  802b4e:	6a 09                	push   $0x9
  802b50:	e8 20 ff ff ff       	call   802a75 <syscall>
  802b55:	83 c4 18             	add    $0x18,%esp
}
  802b58:	8d 65 f8             	lea    -0x8(%ebp),%esp
  802b5b:	5b                   	pop    %ebx
  802b5c:	5e                   	pop    %esi
  802b5d:	5d                   	pop    %ebp
  802b5e:	c3                   	ret    

00802b5f <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  802b5f:	55                   	push   %ebp
  802b60:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  802b62:	6a 00                	push   $0x0
  802b64:	6a 00                	push   $0x0
  802b66:	6a 00                	push   $0x0
  802b68:	6a 00                	push   $0x0
  802b6a:	ff 75 08             	pushl  0x8(%ebp)
  802b6d:	6a 0a                	push   $0xa
  802b6f:	e8 01 ff ff ff       	call   802a75 <syscall>
  802b74:	83 c4 18             	add    $0x18,%esp
}
  802b77:	c9                   	leave  
  802b78:	c3                   	ret    

00802b79 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  802b79:	55                   	push   %ebp
  802b7a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  802b7c:	6a 00                	push   $0x0
  802b7e:	6a 00                	push   $0x0
  802b80:	6a 00                	push   $0x0
  802b82:	ff 75 0c             	pushl  0xc(%ebp)
  802b85:	ff 75 08             	pushl  0x8(%ebp)
  802b88:	6a 0b                	push   $0xb
  802b8a:	e8 e6 fe ff ff       	call   802a75 <syscall>
  802b8f:	83 c4 18             	add    $0x18,%esp
}
  802b92:	c9                   	leave  
  802b93:	c3                   	ret    

00802b94 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  802b94:	55                   	push   %ebp
  802b95:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  802b97:	6a 00                	push   $0x0
  802b99:	6a 00                	push   $0x0
  802b9b:	6a 00                	push   $0x0
  802b9d:	6a 00                	push   $0x0
  802b9f:	6a 00                	push   $0x0
  802ba1:	6a 0c                	push   $0xc
  802ba3:	e8 cd fe ff ff       	call   802a75 <syscall>
  802ba8:	83 c4 18             	add    $0x18,%esp
}
  802bab:	c9                   	leave  
  802bac:	c3                   	ret    

00802bad <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  802bad:	55                   	push   %ebp
  802bae:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  802bb0:	6a 00                	push   $0x0
  802bb2:	6a 00                	push   $0x0
  802bb4:	6a 00                	push   $0x0
  802bb6:	6a 00                	push   $0x0
  802bb8:	6a 00                	push   $0x0
  802bba:	6a 0d                	push   $0xd
  802bbc:	e8 b4 fe ff ff       	call   802a75 <syscall>
  802bc1:	83 c4 18             	add    $0x18,%esp
}
  802bc4:	c9                   	leave  
  802bc5:	c3                   	ret    

00802bc6 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  802bc6:	55                   	push   %ebp
  802bc7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  802bc9:	6a 00                	push   $0x0
  802bcb:	6a 00                	push   $0x0
  802bcd:	6a 00                	push   $0x0
  802bcf:	6a 00                	push   $0x0
  802bd1:	6a 00                	push   $0x0
  802bd3:	6a 0e                	push   $0xe
  802bd5:	e8 9b fe ff ff       	call   802a75 <syscall>
  802bda:	83 c4 18             	add    $0x18,%esp
}
  802bdd:	c9                   	leave  
  802bde:	c3                   	ret    

00802bdf <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  802bdf:	55                   	push   %ebp
  802be0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  802be2:	6a 00                	push   $0x0
  802be4:	6a 00                	push   $0x0
  802be6:	6a 00                	push   $0x0
  802be8:	6a 00                	push   $0x0
  802bea:	6a 00                	push   $0x0
  802bec:	6a 0f                	push   $0xf
  802bee:	e8 82 fe ff ff       	call   802a75 <syscall>
  802bf3:	83 c4 18             	add    $0x18,%esp
}
  802bf6:	c9                   	leave  
  802bf7:	c3                   	ret    

00802bf8 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  802bf8:	55                   	push   %ebp
  802bf9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  802bfb:	6a 00                	push   $0x0
  802bfd:	6a 00                	push   $0x0
  802bff:	6a 00                	push   $0x0
  802c01:	6a 00                	push   $0x0
  802c03:	ff 75 08             	pushl  0x8(%ebp)
  802c06:	6a 10                	push   $0x10
  802c08:	e8 68 fe ff ff       	call   802a75 <syscall>
  802c0d:	83 c4 18             	add    $0x18,%esp
}
  802c10:	c9                   	leave  
  802c11:	c3                   	ret    

00802c12 <sys_scarce_memory>:

void sys_scarce_memory()
{
  802c12:	55                   	push   %ebp
  802c13:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  802c15:	6a 00                	push   $0x0
  802c17:	6a 00                	push   $0x0
  802c19:	6a 00                	push   $0x0
  802c1b:	6a 00                	push   $0x0
  802c1d:	6a 00                	push   $0x0
  802c1f:	6a 11                	push   $0x11
  802c21:	e8 4f fe ff ff       	call   802a75 <syscall>
  802c26:	83 c4 18             	add    $0x18,%esp
}
  802c29:	90                   	nop
  802c2a:	c9                   	leave  
  802c2b:	c3                   	ret    

00802c2c <sys_cputc>:

void
sys_cputc(const char c)
{
  802c2c:	55                   	push   %ebp
  802c2d:	89 e5                	mov    %esp,%ebp
  802c2f:	83 ec 04             	sub    $0x4,%esp
  802c32:	8b 45 08             	mov    0x8(%ebp),%eax
  802c35:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  802c38:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802c3c:	6a 00                	push   $0x0
  802c3e:	6a 00                	push   $0x0
  802c40:	6a 00                	push   $0x0
  802c42:	6a 00                	push   $0x0
  802c44:	50                   	push   %eax
  802c45:	6a 01                	push   $0x1
  802c47:	e8 29 fe ff ff       	call   802a75 <syscall>
  802c4c:	83 c4 18             	add    $0x18,%esp
}
  802c4f:	90                   	nop
  802c50:	c9                   	leave  
  802c51:	c3                   	ret    

00802c52 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  802c52:	55                   	push   %ebp
  802c53:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  802c55:	6a 00                	push   $0x0
  802c57:	6a 00                	push   $0x0
  802c59:	6a 00                	push   $0x0
  802c5b:	6a 00                	push   $0x0
  802c5d:	6a 00                	push   $0x0
  802c5f:	6a 14                	push   $0x14
  802c61:	e8 0f fe ff ff       	call   802a75 <syscall>
  802c66:	83 c4 18             	add    $0x18,%esp
}
  802c69:	90                   	nop
  802c6a:	c9                   	leave  
  802c6b:	c3                   	ret    

00802c6c <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  802c6c:	55                   	push   %ebp
  802c6d:	89 e5                	mov    %esp,%ebp
  802c6f:	83 ec 04             	sub    $0x4,%esp
  802c72:	8b 45 10             	mov    0x10(%ebp),%eax
  802c75:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  802c78:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802c7b:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802c7f:	8b 45 08             	mov    0x8(%ebp),%eax
  802c82:	6a 00                	push   $0x0
  802c84:	51                   	push   %ecx
  802c85:	52                   	push   %edx
  802c86:	ff 75 0c             	pushl  0xc(%ebp)
  802c89:	50                   	push   %eax
  802c8a:	6a 15                	push   $0x15
  802c8c:	e8 e4 fd ff ff       	call   802a75 <syscall>
  802c91:	83 c4 18             	add    $0x18,%esp
}
  802c94:	c9                   	leave  
  802c95:	c3                   	ret    

00802c96 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  802c96:	55                   	push   %ebp
  802c97:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  802c99:	8b 55 10             	mov    0x10(%ebp),%edx
  802c9c:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c9f:	6a 00                	push   $0x0
  802ca1:	6a 00                	push   $0x0
  802ca3:	52                   	push   %edx
  802ca4:	50                   	push   %eax
  802ca5:	ff 75 08             	pushl  0x8(%ebp)
  802ca8:	6a 16                	push   $0x16
  802caa:	e8 c6 fd ff ff       	call   802a75 <syscall>
  802caf:	83 c4 18             	add    $0x18,%esp
}
  802cb2:	c9                   	leave  
  802cb3:	c3                   	ret    

00802cb4 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  802cb4:	55                   	push   %ebp
  802cb5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802cb7:	8b 55 0c             	mov    0xc(%ebp),%edx
  802cba:	8b 45 08             	mov    0x8(%ebp),%eax
  802cbd:	6a 00                	push   $0x0
  802cbf:	6a 00                	push   $0x0
  802cc1:	6a 00                	push   $0x0
  802cc3:	52                   	push   %edx
  802cc4:	50                   	push   %eax
  802cc5:	6a 17                	push   $0x17
  802cc7:	e8 a9 fd ff ff       	call   802a75 <syscall>
  802ccc:	83 c4 18             	add    $0x18,%esp
}
  802ccf:	c9                   	leave  
  802cd0:	c3                   	ret    

00802cd1 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  802cd1:	55                   	push   %ebp
  802cd2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802cd4:	8b 55 0c             	mov    0xc(%ebp),%edx
  802cd7:	8b 45 08             	mov    0x8(%ebp),%eax
  802cda:	6a 00                	push   $0x0
  802cdc:	6a 00                	push   $0x0
  802cde:	6a 00                	push   $0x0
  802ce0:	52                   	push   %edx
  802ce1:	50                   	push   %eax
  802ce2:	6a 18                	push   $0x18
  802ce4:	e8 8c fd ff ff       	call   802a75 <syscall>
  802ce9:	83 c4 18             	add    $0x18,%esp
}
  802cec:	c9                   	leave  
  802ced:	c3                   	ret    

00802cee <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  802cee:	55                   	push   %ebp
  802cef:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  802cf1:	8b 45 08             	mov    0x8(%ebp),%eax
  802cf4:	6a 00                	push   $0x0
  802cf6:	ff 75 14             	pushl  0x14(%ebp)
  802cf9:	ff 75 10             	pushl  0x10(%ebp)
  802cfc:	ff 75 0c             	pushl  0xc(%ebp)
  802cff:	50                   	push   %eax
  802d00:	6a 19                	push   $0x19
  802d02:	e8 6e fd ff ff       	call   802a75 <syscall>
  802d07:	83 c4 18             	add    $0x18,%esp
}
  802d0a:	c9                   	leave  
  802d0b:	c3                   	ret    

00802d0c <sys_run_env>:

void sys_run_env(int32 envId)
{
  802d0c:	55                   	push   %ebp
  802d0d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  802d0f:	8b 45 08             	mov    0x8(%ebp),%eax
  802d12:	6a 00                	push   $0x0
  802d14:	6a 00                	push   $0x0
  802d16:	6a 00                	push   $0x0
  802d18:	6a 00                	push   $0x0
  802d1a:	50                   	push   %eax
  802d1b:	6a 1a                	push   $0x1a
  802d1d:	e8 53 fd ff ff       	call   802a75 <syscall>
  802d22:	83 c4 18             	add    $0x18,%esp
}
  802d25:	90                   	nop
  802d26:	c9                   	leave  
  802d27:	c3                   	ret    

00802d28 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  802d28:	55                   	push   %ebp
  802d29:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  802d2b:	8b 45 08             	mov    0x8(%ebp),%eax
  802d2e:	6a 00                	push   $0x0
  802d30:	6a 00                	push   $0x0
  802d32:	6a 00                	push   $0x0
  802d34:	6a 00                	push   $0x0
  802d36:	50                   	push   %eax
  802d37:	6a 1b                	push   $0x1b
  802d39:	e8 37 fd ff ff       	call   802a75 <syscall>
  802d3e:	83 c4 18             	add    $0x18,%esp
}
  802d41:	c9                   	leave  
  802d42:	c3                   	ret    

00802d43 <sys_getenvid>:

int32 sys_getenvid(void)
{
  802d43:	55                   	push   %ebp
  802d44:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  802d46:	6a 00                	push   $0x0
  802d48:	6a 00                	push   $0x0
  802d4a:	6a 00                	push   $0x0
  802d4c:	6a 00                	push   $0x0
  802d4e:	6a 00                	push   $0x0
  802d50:	6a 05                	push   $0x5
  802d52:	e8 1e fd ff ff       	call   802a75 <syscall>
  802d57:	83 c4 18             	add    $0x18,%esp
}
  802d5a:	c9                   	leave  
  802d5b:	c3                   	ret    

00802d5c <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  802d5c:	55                   	push   %ebp
  802d5d:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  802d5f:	6a 00                	push   $0x0
  802d61:	6a 00                	push   $0x0
  802d63:	6a 00                	push   $0x0
  802d65:	6a 00                	push   $0x0
  802d67:	6a 00                	push   $0x0
  802d69:	6a 06                	push   $0x6
  802d6b:	e8 05 fd ff ff       	call   802a75 <syscall>
  802d70:	83 c4 18             	add    $0x18,%esp
}
  802d73:	c9                   	leave  
  802d74:	c3                   	ret    

00802d75 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  802d75:	55                   	push   %ebp
  802d76:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  802d78:	6a 00                	push   $0x0
  802d7a:	6a 00                	push   $0x0
  802d7c:	6a 00                	push   $0x0
  802d7e:	6a 00                	push   $0x0
  802d80:	6a 00                	push   $0x0
  802d82:	6a 07                	push   $0x7
  802d84:	e8 ec fc ff ff       	call   802a75 <syscall>
  802d89:	83 c4 18             	add    $0x18,%esp
}
  802d8c:	c9                   	leave  
  802d8d:	c3                   	ret    

00802d8e <sys_exit_env>:


void sys_exit_env(void)
{
  802d8e:	55                   	push   %ebp
  802d8f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  802d91:	6a 00                	push   $0x0
  802d93:	6a 00                	push   $0x0
  802d95:	6a 00                	push   $0x0
  802d97:	6a 00                	push   $0x0
  802d99:	6a 00                	push   $0x0
  802d9b:	6a 1c                	push   $0x1c
  802d9d:	e8 d3 fc ff ff       	call   802a75 <syscall>
  802da2:	83 c4 18             	add    $0x18,%esp
}
  802da5:	90                   	nop
  802da6:	c9                   	leave  
  802da7:	c3                   	ret    

00802da8 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  802da8:	55                   	push   %ebp
  802da9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  802dab:	6a 00                	push   $0x0
  802dad:	6a 00                	push   $0x0
  802daf:	ff 75 10             	pushl  0x10(%ebp)
  802db2:	ff 75 0c             	pushl  0xc(%ebp)
  802db5:	ff 75 08             	pushl  0x8(%ebp)
  802db8:	6a 13                	push   $0x13
  802dba:	e8 b6 fc ff ff       	call   802a75 <syscall>
  802dbf:	83 c4 18             	add    $0x18,%esp
	return ;
  802dc2:	90                   	nop
}
  802dc3:	c9                   	leave  
  802dc4:	c3                   	ret    

00802dc5 <sys_rcr2>:
uint32 sys_rcr2()
{
  802dc5:	55                   	push   %ebp
  802dc6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  802dc8:	6a 00                	push   $0x0
  802dca:	6a 00                	push   $0x0
  802dcc:	6a 00                	push   $0x0
  802dce:	6a 00                	push   $0x0
  802dd0:	6a 00                	push   $0x0
  802dd2:	6a 1e                	push   $0x1e
  802dd4:	e8 9c fc ff ff       	call   802a75 <syscall>
  802dd9:	83 c4 18             	add    $0x18,%esp
}
  802ddc:	c9                   	leave  
  802ddd:	c3                   	ret    

00802dde <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  802dde:	55                   	push   %ebp
  802ddf:	89 e5                	mov    %esp,%ebp
  802de1:	83 ec 04             	sub    $0x4,%esp
  802de4:	8b 45 08             	mov    0x8(%ebp),%eax
  802de7:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  802dea:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  802dee:	6a 00                	push   $0x0
  802df0:	6a 00                	push   $0x0
  802df2:	6a 00                	push   $0x0
  802df4:	6a 00                	push   $0x0
  802df6:	50                   	push   %eax
  802df7:	6a 1f                	push   $0x1f
  802df9:	e8 77 fc ff ff       	call   802a75 <syscall>
  802dfe:	83 c4 18             	add    $0x18,%esp
	return ;
  802e01:	90                   	nop
}
  802e02:	c9                   	leave  
  802e03:	c3                   	ret    

00802e04 <rsttst>:
void rsttst()
{
  802e04:	55                   	push   %ebp
  802e05:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  802e07:	6a 00                	push   $0x0
  802e09:	6a 00                	push   $0x0
  802e0b:	6a 00                	push   $0x0
  802e0d:	6a 00                	push   $0x0
  802e0f:	6a 00                	push   $0x0
  802e11:	6a 21                	push   $0x21
  802e13:	e8 5d fc ff ff       	call   802a75 <syscall>
  802e18:	83 c4 18             	add    $0x18,%esp
	return ;
  802e1b:	90                   	nop
}
  802e1c:	c9                   	leave  
  802e1d:	c3                   	ret    

00802e1e <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  802e1e:	55                   	push   %ebp
  802e1f:	89 e5                	mov    %esp,%ebp
  802e21:	83 ec 04             	sub    $0x4,%esp
  802e24:	8b 45 14             	mov    0x14(%ebp),%eax
  802e27:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  802e2a:	8b 55 18             	mov    0x18(%ebp),%edx
  802e2d:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802e31:	52                   	push   %edx
  802e32:	50                   	push   %eax
  802e33:	ff 75 10             	pushl  0x10(%ebp)
  802e36:	ff 75 0c             	pushl  0xc(%ebp)
  802e39:	ff 75 08             	pushl  0x8(%ebp)
  802e3c:	6a 20                	push   $0x20
  802e3e:	e8 32 fc ff ff       	call   802a75 <syscall>
  802e43:	83 c4 18             	add    $0x18,%esp
	return ;
  802e46:	90                   	nop
}
  802e47:	c9                   	leave  
  802e48:	c3                   	ret    

00802e49 <chktst>:
void chktst(uint32 n)
{
  802e49:	55                   	push   %ebp
  802e4a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  802e4c:	6a 00                	push   $0x0
  802e4e:	6a 00                	push   $0x0
  802e50:	6a 00                	push   $0x0
  802e52:	6a 00                	push   $0x0
  802e54:	ff 75 08             	pushl  0x8(%ebp)
  802e57:	6a 22                	push   $0x22
  802e59:	e8 17 fc ff ff       	call   802a75 <syscall>
  802e5e:	83 c4 18             	add    $0x18,%esp
	return ;
  802e61:	90                   	nop
}
  802e62:	c9                   	leave  
  802e63:	c3                   	ret    

00802e64 <inctst>:

void inctst()
{
  802e64:	55                   	push   %ebp
  802e65:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  802e67:	6a 00                	push   $0x0
  802e69:	6a 00                	push   $0x0
  802e6b:	6a 00                	push   $0x0
  802e6d:	6a 00                	push   $0x0
  802e6f:	6a 00                	push   $0x0
  802e71:	6a 23                	push   $0x23
  802e73:	e8 fd fb ff ff       	call   802a75 <syscall>
  802e78:	83 c4 18             	add    $0x18,%esp
	return ;
  802e7b:	90                   	nop
}
  802e7c:	c9                   	leave  
  802e7d:	c3                   	ret    

00802e7e <gettst>:
uint32 gettst()
{
  802e7e:	55                   	push   %ebp
  802e7f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  802e81:	6a 00                	push   $0x0
  802e83:	6a 00                	push   $0x0
  802e85:	6a 00                	push   $0x0
  802e87:	6a 00                	push   $0x0
  802e89:	6a 00                	push   $0x0
  802e8b:	6a 24                	push   $0x24
  802e8d:	e8 e3 fb ff ff       	call   802a75 <syscall>
  802e92:	83 c4 18             	add    $0x18,%esp
}
  802e95:	c9                   	leave  
  802e96:	c3                   	ret    

00802e97 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  802e97:	55                   	push   %ebp
  802e98:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  802e9a:	6a 00                	push   $0x0
  802e9c:	6a 00                	push   $0x0
  802e9e:	6a 00                	push   $0x0
  802ea0:	6a 00                	push   $0x0
  802ea2:	6a 00                	push   $0x0
  802ea4:	6a 25                	push   $0x25
  802ea6:	e8 ca fb ff ff       	call   802a75 <syscall>
  802eab:	83 c4 18             	add    $0x18,%esp
  802eae:	a3 48 50 80 00       	mov    %eax,0x805048
	return uheapPlaceStrategy ;
  802eb3:	a1 48 50 80 00       	mov    0x805048,%eax
}
  802eb8:	c9                   	leave  
  802eb9:	c3                   	ret    

00802eba <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  802eba:	55                   	push   %ebp
  802ebb:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  802ebd:	8b 45 08             	mov    0x8(%ebp),%eax
  802ec0:	a3 48 50 80 00       	mov    %eax,0x805048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  802ec5:	6a 00                	push   $0x0
  802ec7:	6a 00                	push   $0x0
  802ec9:	6a 00                	push   $0x0
  802ecb:	6a 00                	push   $0x0
  802ecd:	ff 75 08             	pushl  0x8(%ebp)
  802ed0:	6a 26                	push   $0x26
  802ed2:	e8 9e fb ff ff       	call   802a75 <syscall>
  802ed7:	83 c4 18             	add    $0x18,%esp
	return ;
  802eda:	90                   	nop
}
  802edb:	c9                   	leave  
  802edc:	c3                   	ret    

00802edd <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  802edd:	55                   	push   %ebp
  802ede:	89 e5                	mov    %esp,%ebp
  802ee0:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  802ee1:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802ee4:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802ee7:	8b 55 0c             	mov    0xc(%ebp),%edx
  802eea:	8b 45 08             	mov    0x8(%ebp),%eax
  802eed:	6a 00                	push   $0x0
  802eef:	53                   	push   %ebx
  802ef0:	51                   	push   %ecx
  802ef1:	52                   	push   %edx
  802ef2:	50                   	push   %eax
  802ef3:	6a 27                	push   $0x27
  802ef5:	e8 7b fb ff ff       	call   802a75 <syscall>
  802efa:	83 c4 18             	add    $0x18,%esp
}
  802efd:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802f00:	c9                   	leave  
  802f01:	c3                   	ret    

00802f02 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  802f02:	55                   	push   %ebp
  802f03:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  802f05:	8b 55 0c             	mov    0xc(%ebp),%edx
  802f08:	8b 45 08             	mov    0x8(%ebp),%eax
  802f0b:	6a 00                	push   $0x0
  802f0d:	6a 00                	push   $0x0
  802f0f:	6a 00                	push   $0x0
  802f11:	52                   	push   %edx
  802f12:	50                   	push   %eax
  802f13:	6a 28                	push   $0x28
  802f15:	e8 5b fb ff ff       	call   802a75 <syscall>
  802f1a:	83 c4 18             	add    $0x18,%esp
}
  802f1d:	c9                   	leave  
  802f1e:	c3                   	ret    

00802f1f <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  802f1f:	55                   	push   %ebp
  802f20:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  802f22:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802f25:	8b 55 0c             	mov    0xc(%ebp),%edx
  802f28:	8b 45 08             	mov    0x8(%ebp),%eax
  802f2b:	6a 00                	push   $0x0
  802f2d:	51                   	push   %ecx
  802f2e:	ff 75 10             	pushl  0x10(%ebp)
  802f31:	52                   	push   %edx
  802f32:	50                   	push   %eax
  802f33:	6a 29                	push   $0x29
  802f35:	e8 3b fb ff ff       	call   802a75 <syscall>
  802f3a:	83 c4 18             	add    $0x18,%esp
}
  802f3d:	c9                   	leave  
  802f3e:	c3                   	ret    

00802f3f <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  802f3f:	55                   	push   %ebp
  802f40:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  802f42:	6a 00                	push   $0x0
  802f44:	6a 00                	push   $0x0
  802f46:	ff 75 10             	pushl  0x10(%ebp)
  802f49:	ff 75 0c             	pushl  0xc(%ebp)
  802f4c:	ff 75 08             	pushl  0x8(%ebp)
  802f4f:	6a 12                	push   $0x12
  802f51:	e8 1f fb ff ff       	call   802a75 <syscall>
  802f56:	83 c4 18             	add    $0x18,%esp
	return ;
  802f59:	90                   	nop
}
  802f5a:	c9                   	leave  
  802f5b:	c3                   	ret    

00802f5c <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  802f5c:	55                   	push   %ebp
  802f5d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  802f5f:	8b 55 0c             	mov    0xc(%ebp),%edx
  802f62:	8b 45 08             	mov    0x8(%ebp),%eax
  802f65:	6a 00                	push   $0x0
  802f67:	6a 00                	push   $0x0
  802f69:	6a 00                	push   $0x0
  802f6b:	52                   	push   %edx
  802f6c:	50                   	push   %eax
  802f6d:	6a 2a                	push   $0x2a
  802f6f:	e8 01 fb ff ff       	call   802a75 <syscall>
  802f74:	83 c4 18             	add    $0x18,%esp
	return;
  802f77:	90                   	nop
}
  802f78:	c9                   	leave  
  802f79:	c3                   	ret    

00802f7a <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802f7a:	55                   	push   %ebp
  802f7b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  802f7d:	6a 00                	push   $0x0
  802f7f:	6a 00                	push   $0x0
  802f81:	6a 00                	push   $0x0
  802f83:	6a 00                	push   $0x0
  802f85:	6a 00                	push   $0x0
  802f87:	6a 2b                	push   $0x2b
  802f89:	e8 e7 fa ff ff       	call   802a75 <syscall>
  802f8e:	83 c4 18             	add    $0x18,%esp
}
  802f91:	c9                   	leave  
  802f92:	c3                   	ret    

00802f93 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802f93:	55                   	push   %ebp
  802f94:	89 e5                	mov    %esp,%ebp
  802f96:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802f99:	83 ec 04             	sub    $0x4,%esp
  802f9c:	68 3b 4d 80 00       	push   $0x804d3b
  802fa1:	68 0a 01 00 00       	push   $0x10a
  802fa6:	68 4b 4d 80 00       	push   $0x804d4b
  802fab:	e8 91 de ff ff       	call   800e41 <_panic>

00802fb0 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802fb0:	55                   	push   %ebp
  802fb1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802fb3:	6a 00                	push   $0x0
  802fb5:	6a 00                	push   $0x0
  802fb7:	6a 00                	push   $0x0
  802fb9:	ff 75 0c             	pushl  0xc(%ebp)
  802fbc:	ff 75 08             	pushl  0x8(%ebp)
  802fbf:	6a 33                	push   $0x33
  802fc1:	e8 af fa ff ff       	call   802a75 <syscall>
  802fc6:	83 c4 18             	add    $0x18,%esp
	return;
  802fc9:	90                   	nop
}
  802fca:	c9                   	leave  
  802fcb:	c3                   	ret    

00802fcc <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  802fcc:	55                   	push   %ebp
  802fcd:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  802fcf:	6a 00                	push   $0x0
  802fd1:	6a 00                	push   $0x0
  802fd3:	6a 00                	push   $0x0
  802fd5:	ff 75 0c             	pushl  0xc(%ebp)
  802fd8:	ff 75 08             	pushl  0x8(%ebp)
  802fdb:	6a 34                	push   $0x34
  802fdd:	e8 93 fa ff ff       	call   802a75 <syscall>
  802fe2:	83 c4 18             	add    $0x18,%esp
	return ;
  802fe5:	90                   	nop
}
  802fe6:	c9                   	leave  
  802fe7:	c3                   	ret    

00802fe8 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802fe8:	55                   	push   %ebp
  802fe9:	89 e5                	mov    %esp,%ebp
  802feb:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802fee:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  802ff5:	eb 36                	jmp    80302d <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  802ff7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802ffa:	c1 e0 04             	shl    $0x4,%eax
  802ffd:	05 60 50 80 00       	add    $0x805060,%eax
  803002:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  803008:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80300b:	c1 e0 04             	shl    $0x4,%eax
  80300e:	05 64 50 80 00       	add    $0x805064,%eax
  803013:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  803019:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80301c:	c1 e0 04             	shl    $0x4,%eax
  80301f:	05 6c 50 80 00       	add    $0x80506c,%eax
  803024:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  80302a:	ff 45 fc             	incl   -0x4(%ebp)
  80302d:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  803031:	7e c4                	jle    802ff7 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  803033:	90                   	nop
  803034:	c9                   	leave  
  803035:	c3                   	ret    

00803036 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  803036:	55                   	push   %ebp
  803037:	89 e5                	mov    %esp,%ebp
  803039:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  80303c:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  803043:	eb 24                	jmp    803069 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  803045:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803048:	c1 e0 04             	shl    $0x4,%eax
  80304b:	05 6c 50 80 00       	add    $0x80506c,%eax
  803050:	8b 00                	mov    (%eax),%eax
  803052:	83 ec 04             	sub    $0x4,%esp
  803055:	50                   	push   %eax
  803056:	ff 75 f4             	pushl  -0xc(%ebp)
  803059:	68 5c 4d 80 00       	push   $0x804d5c
  80305e:	e8 ac e0 ff ff       	call   80110f <cprintf>
  803063:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  803066:	ff 45 f4             	incl   -0xc(%ebp)
  803069:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  80306d:	7e d6                	jle    803045 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  80306f:	90                   	nop
  803070:	c9                   	leave  
  803071:	c3                   	ret    

00803072 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  803072:	55                   	push   %ebp
  803073:	89 e5                	mov    %esp,%ebp
  803075:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  803078:	8b 45 08             	mov    0x8(%ebp),%eax
  80307b:	83 e8 0a             	sub    $0xa,%eax
  80307e:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  803081:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803084:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  803087:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80308a:	8a 00                	mov    (%eax),%al
  80308c:	0f b6 c0             	movzbl %al,%eax
  80308f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  803092:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803095:	ba 01 00 00 00       	mov    $0x1,%edx
  80309a:	88 c1                	mov    %al,%cl
  80309c:	d3 e2                	shl    %cl,%edx
  80309e:	89 d0                	mov    %edx,%eax

}
  8030a0:	c9                   	leave  
  8030a1:	c3                   	ret    

008030a2 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  8030a2:	55                   	push   %ebp
  8030a3:	89 e5                	mov    %esp,%ebp
  8030a5:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  8030a8:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8030ac:	75 0a                	jne    8030b8 <alloc_block+0x16>
  8030ae:	b8 00 00 00 00       	mov    $0x0,%eax
  8030b3:	e9 9e 04 00 00       	jmp    803556 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  8030b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8030bb:	83 c0 0a             	add    $0xa,%eax
  8030be:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  8030c1:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  8030c8:	eb 1e                	jmp    8030e8 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  8030ca:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030cd:	ba 01 00 00 00       	mov    $0x1,%edx
  8030d2:	88 c1                	mov    %al,%cl
  8030d4:	d3 e2                	shl    %cl,%edx
  8030d6:	89 d0                	mov    %edx,%eax
  8030d8:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8030db:	72 08                	jb     8030e5 <alloc_block+0x43>
			level=i;
  8030dd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030e0:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  8030e3:	eb 09                	jmp    8030ee <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  8030e5:	ff 45 f0             	incl   -0x10(%ebp)
  8030e8:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  8030ec:	7e dc                	jle    8030ca <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  8030ee:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  8030f5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8030f8:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8030fb:	eb 23                	jmp    803120 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  8030fd:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803100:	c1 e0 04             	shl    $0x4,%eax
  803103:	05 6c 50 80 00       	add    $0x80506c,%eax
  803108:	8b 00                	mov    (%eax),%eax
  80310a:	85 c0                	test   %eax,%eax
  80310c:	74 0f                	je     80311d <alloc_block+0x7b>
			found = 1;
  80310e:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  803115:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803118:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  80311b:	eb 09                	jmp    803126 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  80311d:	ff 45 e4             	incl   -0x1c(%ebp)
  803120:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  803124:	7e d7                	jle    8030fd <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  803126:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80312a:	0f 85 4e 03 00 00    	jne    80347e <alloc_block+0x3dc>

		void *address = create_buddy_space();
  803130:	e8 57 f2 ff ff       	call   80238c <create_buddy_space>
  803135:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  803138:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  80313c:	75 0a                	jne    803148 <alloc_block+0xa6>
  80313e:	b8 00 00 00 00       	mov    $0x0,%eax
  803143:	e9 0e 04 00 00       	jmp    803556 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  803148:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80314b:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  80314e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803151:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  803154:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803157:	05 00 08 00 00       	add    $0x800,%eax
  80315c:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  80315f:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803162:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  803165:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803168:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  80316c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80316f:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  803172:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803175:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  803179:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80317c:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  80317f:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  803183:	75 14                	jne    803199 <alloc_block+0xf7>
  803185:	83 ec 04             	sub    $0x4,%esp
  803188:	68 6c 4d 80 00       	push   $0x804d6c
  80318d:	6a 5a                	push   $0x5a
  80318f:	68 8f 4d 80 00       	push   $0x804d8f
  803194:	e8 a8 dc ff ff       	call   800e41 <_panic>
  803199:	8b 15 10 51 80 00    	mov    0x805110,%edx
  80319f:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8031a2:	89 50 02             	mov    %edx,0x2(%eax)
  8031a5:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8031a8:	8b 40 02             	mov    0x2(%eax),%eax
  8031ab:	85 c0                	test   %eax,%eax
  8031ad:	74 0d                	je     8031bc <alloc_block+0x11a>
  8031af:	a1 10 51 80 00       	mov    0x805110,%eax
  8031b4:	8b 55 cc             	mov    -0x34(%ebp),%edx
  8031b7:	89 50 06             	mov    %edx,0x6(%eax)
  8031ba:	eb 08                	jmp    8031c4 <alloc_block+0x122>
  8031bc:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8031bf:	a3 14 51 80 00       	mov    %eax,0x805114
  8031c4:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8031c7:	a3 10 51 80 00       	mov    %eax,0x805110
  8031cc:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8031cf:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8031d6:	a1 1c 51 80 00       	mov    0x80511c,%eax
  8031db:	40                   	inc    %eax
  8031dc:	a3 1c 51 80 00       	mov    %eax,0x80511c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  8031e1:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  8031e5:	75 14                	jne    8031fb <alloc_block+0x159>
  8031e7:	83 ec 04             	sub    $0x4,%esp
  8031ea:	68 6c 4d 80 00       	push   $0x804d6c
  8031ef:	6a 5b                	push   $0x5b
  8031f1:	68 8f 4d 80 00       	push   $0x804d8f
  8031f6:	e8 46 dc ff ff       	call   800e41 <_panic>
  8031fb:	8b 15 10 51 80 00    	mov    0x805110,%edx
  803201:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803204:	89 50 02             	mov    %edx,0x2(%eax)
  803207:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80320a:	8b 40 02             	mov    0x2(%eax),%eax
  80320d:	85 c0                	test   %eax,%eax
  80320f:	74 0d                	je     80321e <alloc_block+0x17c>
  803211:	a1 10 51 80 00       	mov    0x805110,%eax
  803216:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  803219:	89 50 06             	mov    %edx,0x6(%eax)
  80321c:	eb 08                	jmp    803226 <alloc_block+0x184>
  80321e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803221:	a3 14 51 80 00       	mov    %eax,0x805114
  803226:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803229:	a3 10 51 80 00       	mov    %eax,0x805110
  80322e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803231:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803238:	a1 1c 51 80 00       	mov    0x80511c,%eax
  80323d:	40                   	inc    %eax
  80323e:	a3 1c 51 80 00       	mov    %eax,0x80511c
		first_free_level=BUDDY_UPPER_LEVEL;
  803243:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  80324a:	e9 2f 02 00 00       	jmp    80347e <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  80324f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803252:	c1 e0 04             	shl    $0x4,%eax
  803255:	05 60 50 80 00       	add    $0x805060,%eax
  80325a:	8b 00                	mov    (%eax),%eax
  80325c:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  80325f:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  803263:	75 14                	jne    803279 <alloc_block+0x1d7>
  803265:	83 ec 04             	sub    $0x4,%esp
  803268:	68 a7 4d 80 00       	push   $0x804da7
  80326d:	6a 62                	push   $0x62
  80326f:	68 8f 4d 80 00       	push   $0x804d8f
  803274:	e8 c8 db ff ff       	call   800e41 <_panic>
  803279:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80327c:	8b 40 02             	mov    0x2(%eax),%eax
  80327f:	85 c0                	test   %eax,%eax
  803281:	74 11                	je     803294 <alloc_block+0x1f2>
  803283:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803286:	8b 40 02             	mov    0x2(%eax),%eax
  803289:	8b 55 c8             	mov    -0x38(%ebp),%edx
  80328c:	8b 52 06             	mov    0x6(%edx),%edx
  80328f:	89 50 06             	mov    %edx,0x6(%eax)
  803292:	eb 14                	jmp    8032a8 <alloc_block+0x206>
  803294:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803297:	8b 40 06             	mov    0x6(%eax),%eax
  80329a:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80329d:	c1 e2 04             	shl    $0x4,%edx
  8032a0:	81 c2 64 50 80 00    	add    $0x805064,%edx
  8032a6:	89 02                	mov    %eax,(%edx)
  8032a8:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8032ab:	8b 40 06             	mov    0x6(%eax),%eax
  8032ae:	85 c0                	test   %eax,%eax
  8032b0:	74 11                	je     8032c3 <alloc_block+0x221>
  8032b2:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8032b5:	8b 40 06             	mov    0x6(%eax),%eax
  8032b8:	8b 55 c8             	mov    -0x38(%ebp),%edx
  8032bb:	8b 52 02             	mov    0x2(%edx),%edx
  8032be:	89 50 02             	mov    %edx,0x2(%eax)
  8032c1:	eb 14                	jmp    8032d7 <alloc_block+0x235>
  8032c3:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8032c6:	8b 40 02             	mov    0x2(%eax),%eax
  8032c9:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8032cc:	c1 e2 04             	shl    $0x4,%edx
  8032cf:	81 c2 60 50 80 00    	add    $0x805060,%edx
  8032d5:	89 02                	mov    %eax,(%edx)
  8032d7:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8032da:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8032e1:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8032e4:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8032eb:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8032ee:	c1 e0 04             	shl    $0x4,%eax
  8032f1:	05 6c 50 80 00       	add    $0x80506c,%eax
  8032f6:	8b 00                	mov    (%eax),%eax
  8032f8:	8d 50 ff             	lea    -0x1(%eax),%edx
  8032fb:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8032fe:	c1 e0 04             	shl    $0x4,%eax
  803301:	05 6c 50 80 00       	add    $0x80506c,%eax
  803306:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  803308:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80330b:	48                   	dec    %eax
  80330c:	ba 01 00 00 00       	mov    $0x1,%edx
  803311:	88 c1                	mov    %al,%cl
  803313:	d3 e2                	shl    %cl,%edx
  803315:	89 d0                	mov    %edx,%eax
  803317:	89 c2                	mov    %eax,%edx
  803319:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80331c:	31 d0                	xor    %edx,%eax
  80331e:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  803321:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803324:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  803327:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80332a:	8d 50 ff             	lea    -0x1(%eax),%edx
  80332d:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803330:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  803332:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803335:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  803339:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80333c:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  803340:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803343:	8d 50 ff             	lea    -0x1(%eax),%edx
  803346:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803349:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  80334b:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  80334f:	75 14                	jne    803365 <alloc_block+0x2c3>
  803351:	83 ec 04             	sub    $0x4,%esp
  803354:	68 6c 4d 80 00       	push   $0x804d6c
  803359:	6a 69                	push   $0x69
  80335b:	68 8f 4d 80 00       	push   $0x804d8f
  803360:	e8 dc da ff ff       	call   800e41 <_panic>
  803365:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803368:	48                   	dec    %eax
  803369:	c1 e0 04             	shl    $0x4,%eax
  80336c:	05 60 50 80 00       	add    $0x805060,%eax
  803371:	8b 10                	mov    (%eax),%edx
  803373:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803376:	89 50 02             	mov    %edx,0x2(%eax)
  803379:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80337c:	8b 40 02             	mov    0x2(%eax),%eax
  80337f:	85 c0                	test   %eax,%eax
  803381:	74 16                	je     803399 <alloc_block+0x2f7>
  803383:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803386:	48                   	dec    %eax
  803387:	c1 e0 04             	shl    $0x4,%eax
  80338a:	05 60 50 80 00       	add    $0x805060,%eax
  80338f:	8b 00                	mov    (%eax),%eax
  803391:	8b 55 c0             	mov    -0x40(%ebp),%edx
  803394:	89 50 06             	mov    %edx,0x6(%eax)
  803397:	eb 12                	jmp    8033ab <alloc_block+0x309>
  803399:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80339c:	48                   	dec    %eax
  80339d:	c1 e0 04             	shl    $0x4,%eax
  8033a0:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  8033a6:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8033a9:	89 02                	mov    %eax,(%edx)
  8033ab:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8033ae:	48                   	dec    %eax
  8033af:	c1 e0 04             	shl    $0x4,%eax
  8033b2:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  8033b8:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8033bb:	89 02                	mov    %eax,(%edx)
  8033bd:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8033c0:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8033c7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8033ca:	48                   	dec    %eax
  8033cb:	89 c2                	mov    %eax,%edx
  8033cd:	c1 e2 04             	shl    $0x4,%edx
  8033d0:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  8033d6:	8b 12                	mov    (%edx),%edx
  8033d8:	42                   	inc    %edx
  8033d9:	c1 e0 04             	shl    $0x4,%eax
  8033dc:	05 6c 50 80 00       	add    $0x80506c,%eax
  8033e1:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  8033e3:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  8033e7:	75 14                	jne    8033fd <alloc_block+0x35b>
  8033e9:	83 ec 04             	sub    $0x4,%esp
  8033ec:	68 6c 4d 80 00       	push   $0x804d6c
  8033f1:	6a 6a                	push   $0x6a
  8033f3:	68 8f 4d 80 00       	push   $0x804d8f
  8033f8:	e8 44 da ff ff       	call   800e41 <_panic>
  8033fd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803400:	48                   	dec    %eax
  803401:	c1 e0 04             	shl    $0x4,%eax
  803404:	05 60 50 80 00       	add    $0x805060,%eax
  803409:	8b 10                	mov    (%eax),%edx
  80340b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80340e:	89 50 02             	mov    %edx,0x2(%eax)
  803411:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803414:	8b 40 02             	mov    0x2(%eax),%eax
  803417:	85 c0                	test   %eax,%eax
  803419:	74 16                	je     803431 <alloc_block+0x38f>
  80341b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80341e:	48                   	dec    %eax
  80341f:	c1 e0 04             	shl    $0x4,%eax
  803422:	05 60 50 80 00       	add    $0x805060,%eax
  803427:	8b 00                	mov    (%eax),%eax
  803429:	8b 55 c8             	mov    -0x38(%ebp),%edx
  80342c:	89 50 06             	mov    %edx,0x6(%eax)
  80342f:	eb 12                	jmp    803443 <alloc_block+0x3a1>
  803431:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803434:	48                   	dec    %eax
  803435:	c1 e0 04             	shl    $0x4,%eax
  803438:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  80343e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803441:	89 02                	mov    %eax,(%edx)
  803443:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803446:	48                   	dec    %eax
  803447:	c1 e0 04             	shl    $0x4,%eax
  80344a:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  803450:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803453:	89 02                	mov    %eax,(%edx)
  803455:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803458:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80345f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803462:	48                   	dec    %eax
  803463:	89 c2                	mov    %eax,%edx
  803465:	c1 e2 04             	shl    $0x4,%edx
  803468:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  80346e:	8b 12                	mov    (%edx),%edx
  803470:	42                   	inc    %edx
  803471:	c1 e0 04             	shl    $0x4,%eax
  803474:	05 6c 50 80 00       	add    $0x80506c,%eax
  803479:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  80347b:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  80347e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803481:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803484:	0f 87 c5 fd ff ff    	ja     80324f <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  80348a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80348d:	c1 e0 04             	shl    $0x4,%eax
  803490:	05 60 50 80 00       	add    $0x805060,%eax
  803495:	8b 00                	mov    (%eax),%eax
  803497:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  80349a:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  80349e:	75 14                	jne    8034b4 <alloc_block+0x412>
  8034a0:	83 ec 04             	sub    $0x4,%esp
  8034a3:	68 a7 4d 80 00       	push   $0x804da7
  8034a8:	6a 6e                	push   $0x6e
  8034aa:	68 8f 4d 80 00       	push   $0x804d8f
  8034af:	e8 8d d9 ff ff       	call   800e41 <_panic>
  8034b4:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8034b7:	8b 40 02             	mov    0x2(%eax),%eax
  8034ba:	85 c0                	test   %eax,%eax
  8034bc:	74 11                	je     8034cf <alloc_block+0x42d>
  8034be:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8034c1:	8b 40 02             	mov    0x2(%eax),%eax
  8034c4:	8b 55 bc             	mov    -0x44(%ebp),%edx
  8034c7:	8b 52 06             	mov    0x6(%edx),%edx
  8034ca:	89 50 06             	mov    %edx,0x6(%eax)
  8034cd:	eb 14                	jmp    8034e3 <alloc_block+0x441>
  8034cf:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8034d2:	8b 40 06             	mov    0x6(%eax),%eax
  8034d5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8034d8:	c1 e2 04             	shl    $0x4,%edx
  8034db:	81 c2 64 50 80 00    	add    $0x805064,%edx
  8034e1:	89 02                	mov    %eax,(%edx)
  8034e3:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8034e6:	8b 40 06             	mov    0x6(%eax),%eax
  8034e9:	85 c0                	test   %eax,%eax
  8034eb:	74 11                	je     8034fe <alloc_block+0x45c>
  8034ed:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8034f0:	8b 40 06             	mov    0x6(%eax),%eax
  8034f3:	8b 55 bc             	mov    -0x44(%ebp),%edx
  8034f6:	8b 52 02             	mov    0x2(%edx),%edx
  8034f9:	89 50 02             	mov    %edx,0x2(%eax)
  8034fc:	eb 14                	jmp    803512 <alloc_block+0x470>
  8034fe:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803501:	8b 40 02             	mov    0x2(%eax),%eax
  803504:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803507:	c1 e2 04             	shl    $0x4,%edx
  80350a:	81 c2 60 50 80 00    	add    $0x805060,%edx
  803510:	89 02                	mov    %eax,(%edx)
  803512:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803515:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80351c:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80351f:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803526:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803529:	c1 e0 04             	shl    $0x4,%eax
  80352c:	05 6c 50 80 00       	add    $0x80506c,%eax
  803531:	8b 00                	mov    (%eax),%eax
  803533:	8d 50 ff             	lea    -0x1(%eax),%edx
  803536:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803539:	c1 e0 04             	shl    $0x4,%eax
  80353c:	05 6c 50 80 00       	add    $0x80506c,%eax
  803541:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  803543:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803546:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  80354a:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80354d:	83 c0 0a             	add    $0xa,%eax
  803550:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  803553:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  803556:	c9                   	leave  
  803557:	c3                   	ret    

00803558 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  803558:	55                   	push   %ebp
  803559:	89 e5                	mov    %esp,%ebp
  80355b:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  80355e:	8b 45 08             	mov    0x8(%ebp),%eax
  803561:	83 e8 0a             	sub    $0xa,%eax
  803564:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  803567:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80356a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  80356d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803570:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  803574:	e9 1a 01 00 00       	jmp    803693 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  803579:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80357c:	83 c0 0a             	add    $0xa,%eax
  80357f:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  803582:	ff 75 ec             	pushl  -0x14(%ebp)
  803585:	e8 e8 fa ff ff       	call   803072 <get_block_size>
  80358a:	83 c4 04             	add    $0x4,%esp
  80358d:	33 45 f4             	xor    -0xc(%ebp),%eax
  803590:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  803593:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803596:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  803599:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80359c:	8a 40 01             	mov    0x1(%eax),%al
  80359f:	3c 01                	cmp    $0x1,%al
  8035a1:	0f 85 f9 00 00 00    	jne    8036a0 <free_block+0x148>
  8035a7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8035aa:	8a 10                	mov    (%eax),%dl
  8035ac:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8035af:	8a 00                	mov    (%eax),%al
  8035b1:	38 c2                	cmp    %al,%dl
  8035b3:	0f 85 e7 00 00 00    	jne    8036a0 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  8035b9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8035bc:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8035bf:	73 06                	jae    8035c7 <free_block+0x6f>
  8035c1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8035c4:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  8035c7:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8035cb:	75 17                	jne    8035e4 <free_block+0x8c>
  8035cd:	83 ec 04             	sub    $0x4,%esp
  8035d0:	68 a7 4d 80 00       	push   $0x804da7
  8035d5:	68 83 00 00 00       	push   $0x83
  8035da:	68 8f 4d 80 00       	push   $0x804d8f
  8035df:	e8 5d d8 ff ff       	call   800e41 <_panic>
  8035e4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8035e7:	8b 40 02             	mov    0x2(%eax),%eax
  8035ea:	85 c0                	test   %eax,%eax
  8035ec:	74 11                	je     8035ff <free_block+0xa7>
  8035ee:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8035f1:	8b 40 02             	mov    0x2(%eax),%eax
  8035f4:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8035f7:	8b 52 06             	mov    0x6(%edx),%edx
  8035fa:	89 50 06             	mov    %edx,0x6(%eax)
  8035fd:	eb 19                	jmp    803618 <free_block+0xc0>
  8035ff:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803602:	8a 00                	mov    (%eax),%al
  803604:	0f b6 d0             	movzbl %al,%edx
  803607:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80360a:	8b 40 06             	mov    0x6(%eax),%eax
  80360d:	c1 e2 04             	shl    $0x4,%edx
  803610:	81 c2 64 50 80 00    	add    $0x805064,%edx
  803616:	89 02                	mov    %eax,(%edx)
  803618:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80361b:	8b 40 06             	mov    0x6(%eax),%eax
  80361e:	85 c0                	test   %eax,%eax
  803620:	74 11                	je     803633 <free_block+0xdb>
  803622:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803625:	8b 40 06             	mov    0x6(%eax),%eax
  803628:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80362b:	8b 52 02             	mov    0x2(%edx),%edx
  80362e:	89 50 02             	mov    %edx,0x2(%eax)
  803631:	eb 19                	jmp    80364c <free_block+0xf4>
  803633:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803636:	8a 00                	mov    (%eax),%al
  803638:	0f b6 d0             	movzbl %al,%edx
  80363b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80363e:	8b 40 02             	mov    0x2(%eax),%eax
  803641:	c1 e2 04             	shl    $0x4,%edx
  803644:	81 c2 60 50 80 00    	add    $0x805060,%edx
  80364a:	89 02                	mov    %eax,(%edx)
  80364c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80364f:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803656:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803659:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803660:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803663:	8a 00                	mov    (%eax),%al
  803665:	0f b6 c0             	movzbl %al,%eax
  803668:	89 c2                	mov    %eax,%edx
  80366a:	c1 e2 04             	shl    $0x4,%edx
  80366d:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  803673:	8b 12                	mov    (%edx),%edx
  803675:	4a                   	dec    %edx
  803676:	c1 e0 04             	shl    $0x4,%eax
  803679:	05 6c 50 80 00       	add    $0x80506c,%eax
  80367e:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  803680:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803683:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  803686:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803689:	8a 00                	mov    (%eax),%al
  80368b:	8d 50 01             	lea    0x1(%eax),%edx
  80368e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803691:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  803693:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803696:	8a 00                	mov    (%eax),%al
  803698:	3c 0b                	cmp    $0xb,%al
  80369a:	0f 86 d9 fe ff ff    	jbe    803579 <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  8036a0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8036a3:	8a 00                	mov    (%eax),%al
  8036a5:	3c 0b                	cmp    $0xb,%al
  8036a7:	76 1c                	jbe    8036c5 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  8036a9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8036ac:	83 c0 0a             	add    $0xa,%eax
  8036af:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  8036b2:	83 ec 0c             	sub    $0xc,%esp
  8036b5:	ff 75 e0             	pushl  -0x20(%ebp)
  8036b8:	e8 19 ed ff ff       	call   8023d6 <delete_buddy_space>
  8036bd:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  8036c0:	e9 af 00 00 00       	jmp    803774 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  8036c5:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8036c9:	75 17                	jne    8036e2 <free_block+0x18a>
  8036cb:	83 ec 04             	sub    $0x4,%esp
  8036ce:	68 6c 4d 80 00       	push   $0x804d6c
  8036d3:	68 8d 00 00 00       	push   $0x8d
  8036d8:	68 8f 4d 80 00       	push   $0x804d8f
  8036dd:	e8 5f d7 ff ff       	call   800e41 <_panic>
  8036e2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8036e5:	8a 00                	mov    (%eax),%al
  8036e7:	0f b6 c0             	movzbl %al,%eax
  8036ea:	c1 e0 04             	shl    $0x4,%eax
  8036ed:	05 60 50 80 00       	add    $0x805060,%eax
  8036f2:	8b 10                	mov    (%eax),%edx
  8036f4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8036f7:	89 50 02             	mov    %edx,0x2(%eax)
  8036fa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8036fd:	8b 40 02             	mov    0x2(%eax),%eax
  803700:	85 c0                	test   %eax,%eax
  803702:	74 1a                	je     80371e <free_block+0x1c6>
  803704:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803707:	8a 00                	mov    (%eax),%al
  803709:	0f b6 c0             	movzbl %al,%eax
  80370c:	c1 e0 04             	shl    $0x4,%eax
  80370f:	05 60 50 80 00       	add    $0x805060,%eax
  803714:	8b 00                	mov    (%eax),%eax
  803716:	8b 55 f0             	mov    -0x10(%ebp),%edx
  803719:	89 50 06             	mov    %edx,0x6(%eax)
  80371c:	eb 16                	jmp    803734 <free_block+0x1dc>
  80371e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803721:	8a 00                	mov    (%eax),%al
  803723:	0f b6 c0             	movzbl %al,%eax
  803726:	c1 e0 04             	shl    $0x4,%eax
  803729:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  80372f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803732:	89 02                	mov    %eax,(%edx)
  803734:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803737:	8a 00                	mov    (%eax),%al
  803739:	0f b6 c0             	movzbl %al,%eax
  80373c:	c1 e0 04             	shl    $0x4,%eax
  80373f:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  803745:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803748:	89 02                	mov    %eax,(%edx)
  80374a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80374d:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803754:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803757:	8a 00                	mov    (%eax),%al
  803759:	0f b6 c0             	movzbl %al,%eax
  80375c:	89 c2                	mov    %eax,%edx
  80375e:	c1 e2 04             	shl    $0x4,%edx
  803761:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  803767:	8b 12                	mov    (%edx),%edx
  803769:	42                   	inc    %edx
  80376a:	c1 e0 04             	shl    $0x4,%eax
  80376d:	05 6c 50 80 00       	add    $0x80506c,%eax
  803772:	89 10                	mov    %edx,(%eax)
}
  803774:	90                   	nop
  803775:	c9                   	leave  
  803776:	c3                   	ret    

00803777 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  803777:	55                   	push   %ebp
  803778:	89 e5                	mov    %esp,%ebp
  80377a:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if(va==NULL) return alloc_block(newSize);
  80377d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803781:	75 13                	jne    803796 <realloc_block+0x1f>
  803783:	83 ec 0c             	sub    $0xc,%esp
  803786:	ff 75 0c             	pushl  0xc(%ebp)
  803789:	e8 14 f9 ff ff       	call   8030a2 <alloc_block>
  80378e:	83 c4 10             	add    $0x10,%esp
  803791:	e9 a7 03 00 00       	jmp    803b3d <realloc_block+0x3c6>
	if(newSize==0){
  803796:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80379a:	75 18                	jne    8037b4 <realloc_block+0x3d>
		free_block(va);
  80379c:	83 ec 0c             	sub    $0xc,%esp
  80379f:	ff 75 08             	pushl  0x8(%ebp)
  8037a2:	e8 b1 fd ff ff       	call   803558 <free_block>
  8037a7:	83 c4 10             	add    $0x10,%esp
		return NULL;
  8037aa:	b8 00 00 00 00       	mov    $0x0,%eax
  8037af:	e9 89 03 00 00       	jmp    803b3d <realloc_block+0x3c6>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
  8037b4:	8b 45 08             	mov    0x8(%ebp),%eax
  8037b7:	83 e8 0a             	sub    $0xa,%eax
  8037ba:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
  8037bd:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8037c0:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 real_size= newSize+META_DATA_SIZE;
  8037c3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8037c6:	83 c0 0a             	add    $0xa,%eax
  8037c9:	89 45 dc             	mov    %eax,-0x24(%ebp)
	int needed_level=-1;
  8037cc:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  8037d3:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  8037da:	eb 1e                	jmp    8037fa <realloc_block+0x83>
		if(BLOCK_SIZE(i)>=real_size){
  8037dc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8037df:	ba 01 00 00 00       	mov    $0x1,%edx
  8037e4:	88 c1                	mov    %al,%cl
  8037e6:	d3 e2                	shl    %cl,%edx
  8037e8:	89 d0                	mov    %edx,%eax
  8037ea:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8037ed:	72 08                	jb     8037f7 <realloc_block+0x80>
			needed_level=i;
  8037ef:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8037f2:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  8037f5:	eb 09                	jmp    803800 <realloc_block+0x89>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
	uint32 real_size= newSize+META_DATA_SIZE;
	int needed_level=-1;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  8037f7:	ff 45 f0             	incl   -0x10(%ebp)
  8037fa:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  8037fe:	7e dc                	jle    8037dc <realloc_block+0x65>
		if(BLOCK_SIZE(i)>=real_size){
			needed_level=i;
			break;
		}
	}
	if(needed_level==-1) return NULL;
  803800:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  803804:	75 0a                	jne    803810 <realloc_block+0x99>
  803806:	b8 00 00 00 00       	mov    $0x0,%eax
  80380b:	e9 2d 03 00 00       	jmp    803b3d <realloc_block+0x3c6>
	if(needed_level<=cur->level){
  803810:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803813:	8a 00                	mov    (%eax),%al
  803815:	0f b6 c0             	movzbl %al,%eax
  803818:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80381b:	0f 8c 0b 01 00 00    	jl     80392c <realloc_block+0x1b5>
		while(cur->level>needed_level){
  803821:	e9 ed 00 00 00       	jmp    803913 <realloc_block+0x19c>
			uint32 baddress= (address^BLOCK_SIZE((cur->level-1)));
  803826:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803829:	8a 00                	mov    (%eax),%al
  80382b:	0f b6 c0             	movzbl %al,%eax
  80382e:	48                   	dec    %eax
  80382f:	ba 01 00 00 00       	mov    $0x1,%edx
  803834:	88 c1                	mov    %al,%cl
  803836:	d3 e2                	shl    %cl,%edx
  803838:	89 d0                	mov    %edx,%eax
  80383a:	33 45 e4             	xor    -0x1c(%ebp),%eax
  80383d:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)baddress;
  803840:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803843:	89 45 d4             	mov    %eax,-0x2c(%ebp)
			cur->level--;
  803846:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803849:	8a 00                	mov    (%eax),%al
  80384b:	8d 50 ff             	lea    -0x1(%eax),%edx
  80384e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803851:	88 10                	mov    %dl,(%eax)
			buddy->level=cur->level;
  803853:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803856:	8a 10                	mov    (%eax),%dl
  803858:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80385b:	88 10                	mov    %dl,(%eax)
			buddy->is_free=1;
  80385d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803860:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
  803864:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  803868:	75 17                	jne    803881 <realloc_block+0x10a>
  80386a:	83 ec 04             	sub    $0x4,%esp
  80386d:	68 6c 4d 80 00       	push   $0x804d6c
  803872:	68 b4 00 00 00       	push   $0xb4
  803877:	68 8f 4d 80 00       	push   $0x804d8f
  80387c:	e8 c0 d5 ff ff       	call   800e41 <_panic>
  803881:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803884:	8a 00                	mov    (%eax),%al
  803886:	0f b6 c0             	movzbl %al,%eax
  803889:	c1 e0 04             	shl    $0x4,%eax
  80388c:	05 60 50 80 00       	add    $0x805060,%eax
  803891:	8b 10                	mov    (%eax),%edx
  803893:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803896:	89 50 02             	mov    %edx,0x2(%eax)
  803899:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80389c:	8b 40 02             	mov    0x2(%eax),%eax
  80389f:	85 c0                	test   %eax,%eax
  8038a1:	74 1a                	je     8038bd <realloc_block+0x146>
  8038a3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8038a6:	8a 00                	mov    (%eax),%al
  8038a8:	0f b6 c0             	movzbl %al,%eax
  8038ab:	c1 e0 04             	shl    $0x4,%eax
  8038ae:	05 60 50 80 00       	add    $0x805060,%eax
  8038b3:	8b 00                	mov    (%eax),%eax
  8038b5:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8038b8:	89 50 06             	mov    %edx,0x6(%eax)
  8038bb:	eb 16                	jmp    8038d3 <realloc_block+0x15c>
  8038bd:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8038c0:	8a 00                	mov    (%eax),%al
  8038c2:	0f b6 c0             	movzbl %al,%eax
  8038c5:	c1 e0 04             	shl    $0x4,%eax
  8038c8:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  8038ce:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8038d1:	89 02                	mov    %eax,(%edx)
  8038d3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8038d6:	8a 00                	mov    (%eax),%al
  8038d8:	0f b6 c0             	movzbl %al,%eax
  8038db:	c1 e0 04             	shl    $0x4,%eax
  8038de:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  8038e4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8038e7:	89 02                	mov    %eax,(%edx)
  8038e9:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8038ec:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8038f3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8038f6:	8a 00                	mov    (%eax),%al
  8038f8:	0f b6 c0             	movzbl %al,%eax
  8038fb:	89 c2                	mov    %eax,%edx
  8038fd:	c1 e2 04             	shl    $0x4,%edx
  803900:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  803906:	8b 12                	mov    (%edx),%edx
  803908:	42                   	inc    %edx
  803909:	c1 e0 04             	shl    $0x4,%eax
  80390c:	05 6c 50 80 00       	add    $0x80506c,%eax
  803911:	89 10                	mov    %edx,(%eax)
			break;
		}
	}
	if(needed_level==-1) return NULL;
	if(needed_level<=cur->level){
		while(cur->level>needed_level){
  803913:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803916:	8a 00                	mov    (%eax),%al
  803918:	0f b6 c0             	movzbl %al,%eax
  80391b:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80391e:	0f 8f 02 ff ff ff    	jg     803826 <realloc_block+0xaf>
			cur->level--;
			buddy->level=cur->level;
			buddy->is_free=1;
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
		}
		return va;
  803924:	8b 45 08             	mov    0x8(%ebp),%eax
  803927:	e9 11 02 00 00       	jmp    803b3d <realloc_block+0x3c6>
	}
	uint32 check_address=address;
  80392c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80392f:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int check_level=cur->level;
  803932:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803935:	8a 00                	mov    (%eax),%al
  803937:	0f b6 c0             	movzbl %al,%eax
  80393a:	89 45 e8             	mov    %eax,-0x18(%ebp)
	while(check_level<needed_level){
  80393d:	eb 42                	jmp    803981 <realloc_block+0x20a>
		uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  80393f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803942:	ba 01 00 00 00       	mov    $0x1,%edx
  803947:	88 c1                	mov    %al,%cl
  803949:	d3 e2                	shl    %cl,%edx
  80394b:	89 d0                	mov    %edx,%eax
  80394d:	33 45 ec             	xor    -0x14(%ebp),%eax
  803950:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  803953:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803956:	89 45 cc             	mov    %eax,-0x34(%ebp)
		if(buddy->is_free==1 && buddy->level==check_level){
  803959:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80395c:	8a 40 01             	mov    0x1(%eax),%al
  80395f:	3c 01                	cmp    $0x1,%al
  803961:	75 26                	jne    803989 <realloc_block+0x212>
  803963:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803966:	8a 00                	mov    (%eax),%al
  803968:	0f b6 c0             	movzbl %al,%eax
  80396b:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80396e:	75 19                	jne    803989 <realloc_block+0x212>
			if(buddy_address<check_address) check_address=buddy_address;
  803970:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803973:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  803976:	73 06                	jae    80397e <realloc_block+0x207>
  803978:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80397b:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  80397e:	ff 45 e8             	incl   -0x18(%ebp)
		}
		return va;
	}
	uint32 check_address=address;
	int check_level=cur->level;
	while(check_level<needed_level){
  803981:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803984:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803987:	7c b6                	jl     80393f <realloc_block+0x1c8>
			check_level++;
		}
		else break;

	}
	if(check_level==needed_level){
  803989:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80398c:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80398f:	0f 85 56 01 00 00    	jne    803aeb <realloc_block+0x374>
		check_address=address;
  803995:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803998:	89 45 ec             	mov    %eax,-0x14(%ebp)
		check_level=cur->level;
  80399b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80399e:	8a 00                	mov    (%eax),%al
  8039a0:	0f b6 c0             	movzbl %al,%eax
  8039a3:	89 45 e8             	mov    %eax,-0x18(%ebp)
		while(check_level<needed_level){
  8039a6:	e9 e4 00 00 00       	jmp    803a8f <realloc_block+0x318>
			uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  8039ab:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8039ae:	ba 01 00 00 00       	mov    $0x1,%edx
  8039b3:	88 c1                	mov    %al,%cl
  8039b5:	d3 e2                	shl    %cl,%edx
  8039b7:	89 d0                	mov    %edx,%eax
  8039b9:	33 45 ec             	xor    -0x14(%ebp),%eax
  8039bc:	89 45 c8             	mov    %eax,-0x38(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  8039bf:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8039c2:	89 45 c4             	mov    %eax,-0x3c(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  8039c5:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  8039c9:	75 17                	jne    8039e2 <realloc_block+0x26b>
  8039cb:	83 ec 04             	sub    $0x4,%esp
  8039ce:	68 a7 4d 80 00       	push   $0x804da7
  8039d3:	68 ca 00 00 00       	push   $0xca
  8039d8:	68 8f 4d 80 00       	push   $0x804d8f
  8039dd:	e8 5f d4 ff ff       	call   800e41 <_panic>
  8039e2:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8039e5:	8b 40 02             	mov    0x2(%eax),%eax
  8039e8:	85 c0                	test   %eax,%eax
  8039ea:	74 11                	je     8039fd <realloc_block+0x286>
  8039ec:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8039ef:	8b 40 02             	mov    0x2(%eax),%eax
  8039f2:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  8039f5:	8b 52 06             	mov    0x6(%edx),%edx
  8039f8:	89 50 06             	mov    %edx,0x6(%eax)
  8039fb:	eb 19                	jmp    803a16 <realloc_block+0x29f>
  8039fd:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803a00:	8a 00                	mov    (%eax),%al
  803a02:	0f b6 d0             	movzbl %al,%edx
  803a05:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803a08:	8b 40 06             	mov    0x6(%eax),%eax
  803a0b:	c1 e2 04             	shl    $0x4,%edx
  803a0e:	81 c2 64 50 80 00    	add    $0x805064,%edx
  803a14:	89 02                	mov    %eax,(%edx)
  803a16:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803a19:	8b 40 06             	mov    0x6(%eax),%eax
  803a1c:	85 c0                	test   %eax,%eax
  803a1e:	74 11                	je     803a31 <realloc_block+0x2ba>
  803a20:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803a23:	8b 40 06             	mov    0x6(%eax),%eax
  803a26:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  803a29:	8b 52 02             	mov    0x2(%edx),%edx
  803a2c:	89 50 02             	mov    %edx,0x2(%eax)
  803a2f:	eb 19                	jmp    803a4a <realloc_block+0x2d3>
  803a31:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803a34:	8a 00                	mov    (%eax),%al
  803a36:	0f b6 d0             	movzbl %al,%edx
  803a39:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803a3c:	8b 40 02             	mov    0x2(%eax),%eax
  803a3f:	c1 e2 04             	shl    $0x4,%edx
  803a42:	81 c2 60 50 80 00    	add    $0x805060,%edx
  803a48:	89 02                	mov    %eax,(%edx)
  803a4a:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803a4d:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803a54:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803a57:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803a5e:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803a61:	8a 00                	mov    (%eax),%al
  803a63:	0f b6 c0             	movzbl %al,%eax
  803a66:	89 c2                	mov    %eax,%edx
  803a68:	c1 e2 04             	shl    $0x4,%edx
  803a6b:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  803a71:	8b 12                	mov    (%edx),%edx
  803a73:	4a                   	dec    %edx
  803a74:	c1 e0 04             	shl    $0x4,%eax
  803a77:	05 6c 50 80 00       	add    $0x80506c,%eax
  803a7c:	89 10                	mov    %edx,(%eax)
			if(buddy_address<check_address) check_address=buddy_address;
  803a7e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803a81:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  803a84:	73 06                	jae    803a8c <realloc_block+0x315>
  803a86:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803a89:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  803a8c:	ff 45 e8             	incl   -0x18(%ebp)

	}
	if(check_level==needed_level){
		check_address=address;
		check_level=cur->level;
		while(check_level<needed_level){
  803a8f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803a92:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803a95:	0f 8c 10 ff ff ff    	jl     8039ab <realloc_block+0x234>
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
			if(buddy_address<check_address) check_address=buddy_address;
			check_level++;
		}
		void *ret_address= (void *)(check_address+META_DATA_SIZE);
  803a9b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803a9e:	83 c0 0a             	add    $0xa,%eax
  803aa1:	89 45 c0             	mov    %eax,-0x40(%ebp)
		if(va!=ret_address) memmove(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  803aa4:	8b 45 08             	mov    0x8(%ebp),%eax
  803aa7:	3b 45 c0             	cmp    -0x40(%ebp),%eax
  803aaa:	74 23                	je     803acf <realloc_block+0x358>
  803aac:	83 ec 0c             	sub    $0xc,%esp
  803aaf:	ff 75 08             	pushl  0x8(%ebp)
  803ab2:	e8 bb f5 ff ff       	call   803072 <get_block_size>
  803ab7:	83 c4 10             	add    $0x10,%esp
  803aba:	83 e8 0a             	sub    $0xa,%eax
  803abd:	83 ec 04             	sub    $0x4,%esp
  803ac0:	50                   	push   %eax
  803ac1:	ff 75 08             	pushl  0x8(%ebp)
  803ac4:	ff 75 c0             	pushl  -0x40(%ebp)
  803ac7:	e8 2d e2 ff ff       	call   801cf9 <memmove>
  803acc:	83 c4 10             	add    $0x10,%esp
		struct BlockMetaData *final = (struct BlockMetaData *) check_address;
  803acf:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803ad2:	89 45 bc             	mov    %eax,-0x44(%ebp)
		final->level=needed_level;
  803ad5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803ad8:	88 c2                	mov    %al,%dl
  803ada:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803add:	88 10                	mov    %dl,(%eax)
		final->is_free=0;
  803adf:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803ae2:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		return ret_address;
  803ae6:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803ae9:	eb 52                	jmp    803b3d <realloc_block+0x3c6>
	}
	void *ret_address=alloc_block(newSize);
  803aeb:	83 ec 0c             	sub    $0xc,%esp
  803aee:	ff 75 0c             	pushl  0xc(%ebp)
  803af1:	e8 ac f5 ff ff       	call   8030a2 <alloc_block>
  803af6:	83 c4 10             	add    $0x10,%esp
  803af9:	89 45 b8             	mov    %eax,-0x48(%ebp)
	if(ret_address!=NULL){
  803afc:	83 7d b8 00          	cmpl   $0x0,-0x48(%ebp)
  803b00:	74 36                	je     803b38 <realloc_block+0x3c1>
		memcpy(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  803b02:	83 ec 0c             	sub    $0xc,%esp
  803b05:	ff 75 08             	pushl  0x8(%ebp)
  803b08:	e8 65 f5 ff ff       	call   803072 <get_block_size>
  803b0d:	83 c4 10             	add    $0x10,%esp
  803b10:	83 e8 0a             	sub    $0xa,%eax
  803b13:	83 ec 04             	sub    $0x4,%esp
  803b16:	50                   	push   %eax
  803b17:	ff 75 08             	pushl  0x8(%ebp)
  803b1a:	ff 75 b8             	pushl  -0x48(%ebp)
  803b1d:	e8 5f e1 ff ff       	call   801c81 <memcpy>
  803b22:	83 c4 10             	add    $0x10,%esp
		free_block(va);
  803b25:	83 ec 0c             	sub    $0xc,%esp
  803b28:	ff 75 08             	pushl  0x8(%ebp)
  803b2b:	e8 28 fa ff ff       	call   803558 <free_block>
  803b30:	83 c4 10             	add    $0x10,%esp
		return ret_address;
  803b33:	8b 45 b8             	mov    -0x48(%ebp),%eax
  803b36:	eb 05                	jmp    803b3d <realloc_block+0x3c6>
	}
	return NULL;
  803b38:	b8 00 00 00 00       	mov    $0x0,%eax

}
  803b3d:	c9                   	leave  
  803b3e:	c3                   	ret    

00803b3f <ipc_create_data_message>:


/********************/
/*User IPC Functions*/
/********************/
int ipc_create_data_message(uint8 *data, uint16 length, struct Message* msg){
  803b3f:	55                   	push   %ebp
  803b40:	89 e5                	mov    %esp,%ebp
  803b42:	83 ec 14             	sub    $0x14,%esp
  803b45:	8b 45 0c             	mov    0xc(%ebp),%eax
  803b48:	66 89 45 ec          	mov    %ax,-0x14(%ebp)
    int i = 0;
  803b4c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
    if (msg==NULL || data==NULL || length==0 ||length>MSG_MAX_SIZE ) {
  803b53:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  803b57:	74 15                	je     803b6e <ipc_create_data_message+0x2f>
  803b59:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803b5d:	74 0f                	je     803b6e <ipc_create_data_message+0x2f>
  803b5f:	66 83 7d ec 00       	cmpw   $0x0,-0x14(%ebp)
  803b64:	74 08                	je     803b6e <ipc_create_data_message+0x2f>
  803b66:	66 81 7d ec 80 00    	cmpw   $0x80,-0x14(%ebp)
  803b6c:	76 07                	jbe    803b75 <ipc_create_data_message+0x36>
        return E_MB_INV_MSG;
  803b6e:	b8 f7 ff ff ff       	mov    $0xfffffff7,%eax
  803b73:	eb 3e                	jmp    803bb3 <ipc_create_data_message+0x74>
    }
    msg->type = MSG_DATA;
  803b75:	8b 45 10             	mov    0x10(%ebp),%eax
  803b78:	c6 40 08 01          	movb   $0x1,0x8(%eax)
    while(i<length){
  803b7c:	eb 1a                	jmp    803b98 <ipc_create_data_message+0x59>
        msg->data[i] = data[i];
  803b7e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  803b81:	8b 45 08             	mov    0x8(%ebp),%eax
  803b84:	01 d0                	add    %edx,%eax
  803b86:	8a 00                	mov    (%eax),%al
  803b88:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803b8b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  803b8e:	01 ca                	add    %ecx,%edx
  803b90:	83 c2 09             	add    $0x9,%edx
  803b93:	88 02                	mov    %al,(%edx)
        i++;
  803b95:	ff 45 fc             	incl   -0x4(%ebp)
    int i = 0;
    if (msg==NULL || data==NULL || length==0 ||length>MSG_MAX_SIZE ) {
        return E_MB_INV_MSG;
    }
    msg->type = MSG_DATA;
    while(i<length){
  803b98:	0f b7 45 ec          	movzwl -0x14(%ebp),%eax
  803b9c:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  803b9f:	7f dd                	jg     803b7e <ipc_create_data_message+0x3f>
        msg->data[i] = data[i];
        i++;
    }
    msg->length = length;
  803ba1:	8b 55 10             	mov    0x10(%ebp),%edx
  803ba4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803ba7:	66 89 82 89 00 00 00 	mov    %ax,0x89(%edx)
    return 0;
  803bae:	b8 00 00 00 00       	mov    $0x0,%eax
}
  803bb3:	c9                   	leave  
  803bb4:	c3                   	ret    

00803bb5 <ipc_send>:

int ipc_send(uint32 destMailboxHandle,struct Message *msg){
  803bb5:	55                   	push   %ebp
  803bb6:	89 e5                	mov    %esp,%ebp
  803bb8:	53                   	push   %ebx
  803bb9:	83 ec 04             	sub    $0x4,%esp
    if(msg==NULL || msg->length>MSG_MAX_SIZE || msg->senderID != sys_getenvid()){
  803bbc:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  803bc0:	74 1e                	je     803be0 <ipc_send+0x2b>
  803bc2:	8b 45 0c             	mov    0xc(%ebp),%eax
  803bc5:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  803bcc:	66 3d 80 00          	cmp    $0x80,%ax
  803bd0:	77 0e                	ja     803be0 <ipc_send+0x2b>
  803bd2:	8b 45 0c             	mov    0xc(%ebp),%eax
  803bd5:	8b 18                	mov    (%eax),%ebx
  803bd7:	e8 67 f1 ff ff       	call   802d43 <sys_getenvid>
  803bdc:	39 c3                	cmp    %eax,%ebx
  803bde:	74 07                	je     803be7 <ipc_send+0x32>
        return E_MB_OPER_FAILED;
  803be0:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  803be5:	eb 2e                	jmp    803c15 <ipc_send+0x60>
    }
    if(sys_ipc_send(destMailboxHandle, msg) != 0){
  803be7:	83 ec 08             	sub    $0x8,%esp
  803bea:	ff 75 0c             	pushl  0xc(%ebp)
  803bed:	ff 75 08             	pushl  0x8(%ebp)
  803bf0:	e8 ec 02 00 00       	call   803ee1 <sys_ipc_send>
  803bf5:	83 c4 10             	add    $0x10,%esp
  803bf8:	85 c0                	test   %eax,%eax
  803bfa:	74 14                	je     803c10 <ipc_send+0x5b>
        panic("Error");
  803bfc:	83 ec 04             	sub    $0x4,%esp
  803bff:	68 c8 4d 80 00       	push   $0x804dc8
  803c04:	6a 22                	push   $0x22
  803c06:	68 ce 4d 80 00       	push   $0x804dce
  803c0b:	e8 31 d2 ff ff       	call   800e41 <_panic>
    }
    return 0;
  803c10:	b8 00 00 00 00       	mov    $0x0,%eax
}
  803c15:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  803c18:	c9                   	leave  
  803c19:	c3                   	ret    

00803c1a <ipc_receive>:

int ipc_receive(uint32 srcMailboxHandle,struct Message *msg){
  803c1a:	55                   	push   %ebp
  803c1b:	89 e5                	mov    %esp,%ebp
  803c1d:	53                   	push   %ebx
  803c1e:	83 ec 04             	sub    $0x4,%esp
    if(msg==NULL || msg->length>MSG_MAX_SIZE || (msg->receiverID != sys_getenvid() && msg->receiverID != UINT_MAX)){
  803c21:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  803c25:	74 2a                	je     803c51 <ipc_receive+0x37>
  803c27:	8b 45 0c             	mov    0xc(%ebp),%eax
  803c2a:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  803c31:	66 3d 80 00          	cmp    $0x80,%ax
  803c35:	77 1a                	ja     803c51 <ipc_receive+0x37>
  803c37:	8b 45 0c             	mov    0xc(%ebp),%eax
  803c3a:	8b 58 04             	mov    0x4(%eax),%ebx
  803c3d:	e8 01 f1 ff ff       	call   802d43 <sys_getenvid>
  803c42:	39 c3                	cmp    %eax,%ebx
  803c44:	74 12                	je     803c58 <ipc_receive+0x3e>
  803c46:	8b 45 0c             	mov    0xc(%ebp),%eax
  803c49:	8b 40 04             	mov    0x4(%eax),%eax
  803c4c:	83 f8 ff             	cmp    $0xffffffff,%eax
  803c4f:	74 07                	je     803c58 <ipc_receive+0x3e>
    return E_MB_OPER_FAILED;
  803c51:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  803c56:	eb 2e                	jmp    803c86 <ipc_receive+0x6c>
     }
     if(sys_ipc_receive(srcMailboxHandle,msg)!=0){
  803c58:	83 ec 08             	sub    $0x8,%esp
  803c5b:	ff 75 0c             	pushl  0xc(%ebp)
  803c5e:	ff 75 08             	pushl  0x8(%ebp)
  803c61:	e8 9d 02 00 00       	call   803f03 <sys_ipc_receive>
  803c66:	83 c4 10             	add    $0x10,%esp
  803c69:	85 c0                	test   %eax,%eax
  803c6b:	74 14                	je     803c81 <ipc_receive+0x67>
    panic("Error");
  803c6d:	83 ec 04             	sub    $0x4,%esp
  803c70:	68 c8 4d 80 00       	push   $0x804dc8
  803c75:	6a 2c                	push   $0x2c
  803c77:	68 ce 4d 80 00       	push   $0x804dce
  803c7c:	e8 c0 d1 ff ff       	call   800e41 <_panic>
     }
    return 0;
  803c81:	b8 00 00 00 00       	mov    $0x0,%eax

}
  803c86:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  803c89:	c9                   	leave  
  803c8a:	c3                   	ret    

00803c8b <ipc_broadcast>:

int ipc_broadcast(uint32 destMailboxHandle, struct Message *msg)
{
  803c8b:	55                   	push   %ebp
  803c8c:	89 e5                	mov    %esp,%ebp
  803c8e:	53                   	push   %ebx
  803c8f:	83 ec 14             	sub    $0x14,%esp
  int ret;

  if (msg == NULL || msg->senderID != sys_getenvid() || msg->receiverID != UINT_MAX)
  803c92:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  803c96:	74 19                	je     803cb1 <ipc_broadcast+0x26>
  803c98:	8b 45 0c             	mov    0xc(%ebp),%eax
  803c9b:	8b 18                	mov    (%eax),%ebx
  803c9d:	e8 a1 f0 ff ff       	call   802d43 <sys_getenvid>
  803ca2:	39 c3                	cmp    %eax,%ebx
  803ca4:	75 0b                	jne    803cb1 <ipc_broadcast+0x26>
  803ca6:	8b 45 0c             	mov    0xc(%ebp),%eax
  803ca9:	8b 40 04             	mov    0x4(%eax),%eax
  803cac:	83 f8 ff             	cmp    $0xffffffff,%eax
  803caf:	74 07                	je     803cb8 <ipc_broadcast+0x2d>
    return E_MB_OPER_FAILED;
  803cb1:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  803cb6:	eb 56                	jmp    803d0e <ipc_broadcast+0x83>

  if (msg->type == MSG_DATA && (msg->length == 0 || msg->length > MSG_MAX_SIZE))
  803cb8:	8b 45 0c             	mov    0xc(%ebp),%eax
  803cbb:	8a 40 08             	mov    0x8(%eax),%al
  803cbe:	3c 01                	cmp    $0x1,%al
  803cc0:	75 26                	jne    803ce8 <ipc_broadcast+0x5d>
  803cc2:	8b 45 0c             	mov    0xc(%ebp),%eax
  803cc5:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  803ccc:	66 85 c0             	test   %ax,%ax
  803ccf:	74 10                	je     803ce1 <ipc_broadcast+0x56>
  803cd1:	8b 45 0c             	mov    0xc(%ebp),%eax
  803cd4:	66 8b 80 89 00 00 00 	mov    0x89(%eax),%ax
  803cdb:	66 3d 80 00          	cmp    $0x80,%ax
  803cdf:	76 07                	jbe    803ce8 <ipc_broadcast+0x5d>
    return E_MB_OPER_FAILED;
  803ce1:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  803ce6:	eb 26                	jmp    803d0e <ipc_broadcast+0x83>

  ret = sys_ipc_broadcast(destMailboxHandle, msg);
  803ce8:	83 ec 08             	sub    $0x8,%esp
  803ceb:	ff 75 0c             	pushl  0xc(%ebp)
  803cee:	ff 75 08             	pushl  0x8(%ebp)
  803cf1:	e8 2f 02 00 00       	call   803f25 <sys_ipc_broadcast>
  803cf6:	83 c4 10             	add    $0x10,%esp
  803cf9:	89 45 f4             	mov    %eax,-0xc(%ebp)
  if (ret < 0)
  803cfc:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  803d00:	79 07                	jns    803d09 <ipc_broadcast+0x7e>
    return E_MB_OPER_FAILED;
  803d02:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  803d07:	eb 05                	jmp    803d0e <ipc_broadcast+0x83>

  return 0;
  803d09:	b8 00 00 00 00       	mov    $0x0,%eax
}
  803d0e:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  803d11:	c9                   	leave  
  803d12:	c3                   	ret    

00803d13 <ipc_create_mailbox>:

/******************************************************************************/
int ipc_create_mailbox(char *mailboxName)
{
  803d13:	55                   	push   %ebp
  803d14:	89 e5                	mov    %esp,%ebp
  803d16:	83 ec 18             	sub    $0x18,%esp
  int ret;

  /* 1. If env list of handles is full, print error and fail. */
  if (LIST_SIZE(&(myEnv->mailboxHandles.mailbox_handles_list)) == MB_MAX_HANDLES)
  803d19:	a1 20 50 80 00       	mov    0x805020,%eax
  803d1e:	8b 80 60 11 00 00    	mov    0x1160(%eax),%eax
  803d24:	83 f8 20             	cmp    $0x20,%eax
  803d27:	75 22                	jne    803d4b <ipc_create_mailbox+0x38>
  {
    cprintf_colored(TEXT_ERROR_CLR, "[%d] run out of mailbox handles! can't create more\n", myEnv->env_id);
  803d29:	a1 20 50 80 00       	mov    0x805020,%eax
  803d2e:	8b 40 08             	mov    0x8(%eax),%eax
  803d31:	83 ec 04             	sub    $0x4,%esp
  803d34:	50                   	push   %eax
  803d35:	68 d8 4d 80 00       	push   $0x804dd8
  803d3a:	6a 7c                	push   $0x7c
  803d3c:	e8 fb d3 ff ff       	call   80113c <cprintf_colored>
  803d41:	83 c4 10             	add    $0x10,%esp
    return E_MB_OPER_FAILED;
  803d44:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  803d49:	eb 21                	jmp    803d6c <ipc_create_mailbox+0x59>
  }

  /* 2. Call sys_ipc_create_mailbox(). */
  ret = sys_ipc_create_mailbox(mailboxName);
  803d4b:	83 ec 0c             	sub    $0xc,%esp
  803d4e:	ff 75 08             	pushl  0x8(%ebp)
  803d51:	e8 4a 01 00 00       	call   803ea0 <sys_ipc_create_mailbox>
  803d56:	83 c4 10             	add    $0x10,%esp
  803d59:	89 45 f4             	mov    %eax,-0xc(%ebp)

  /* 3. Negative -> failure; otherwise ret IS the mailbox handle. */
  if (ret < 0)
  803d5c:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  803d60:	79 07                	jns    803d69 <ipc_create_mailbox+0x56>
    return E_MB_OPER_FAILED;
  803d62:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  803d67:	eb 03                	jmp    803d6c <ipc_create_mailbox+0x59>
  return ret;
  803d69:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  803d6c:	c9                   	leave  
  803d6d:	c3                   	ret    

00803d6e <ipc_delete_mailbox>:

int ipc_delete_mailbox(uint32 mailboxHandle)
{
  803d6e:	55                   	push   %ebp
  803d6f:	89 e5                	mov    %esp,%ebp
  803d71:	83 ec 18             	sub    $0x18,%esp
  int ret = sys_ipc_delete_mailbox(mailboxHandle);
  803d74:	83 ec 0c             	sub    $0xc,%esp
  803d77:	ff 75 08             	pushl  0x8(%ebp)
  803d7a:	e8 42 01 00 00       	call   803ec1 <sys_ipc_delete_mailbox>
  803d7f:	83 c4 10             	add    $0x10,%esp
  803d82:	89 45 f4             	mov    %eax,-0xc(%ebp)

  if (ret < 0)
  803d85:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  803d89:	79 07                	jns    803d92 <ipc_delete_mailbox+0x24>
    return E_MB_OPER_FAILED;
  803d8b:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  803d90:	eb 05                	jmp    803d97 <ipc_delete_mailbox+0x29>
  return 0;
  803d92:	b8 00 00 00 00       	mov    $0x0,%eax
}
  803d97:	c9                   	leave  
  803d98:	c3                   	ret    

00803d99 <ipc_connect>:

int ipc_connect(uint32 ownerID, char *mailboxName, uint8 connectType)
{
  803d99:	55                   	push   %ebp
  803d9a:	89 e5                	mov    %esp,%ebp
  803d9c:	83 ec 28             	sub    $0x28,%esp
  803d9f:	8b 45 10             	mov    0x10(%ebp),%eax
  803da2:	88 45 e4             	mov    %al,-0x1c(%ebp)
  int ret;

  /* 1. The owner cannot connect to its own mailbox. */
  if (connectType == MB_OWNER)
  803da5:	80 7d e4 01          	cmpb   $0x1,-0x1c(%ebp)
  803da9:	75 22                	jne    803dcd <ipc_connect+0x34>
  {
    cprintf_colored(TEXT_ERROR_CLR, "[%d] is already the owner of %s mailbox! can't connect to it\n", myEnv->env_id, mailboxName);
  803dab:	a1 20 50 80 00       	mov    0x805020,%eax
  803db0:	8b 40 08             	mov    0x8(%eax),%eax
  803db3:	ff 75 0c             	pushl  0xc(%ebp)
  803db6:	50                   	push   %eax
  803db7:	68 0c 4e 80 00       	push   $0x804e0c
  803dbc:	6a 7c                	push   $0x7c
  803dbe:	e8 79 d3 ff ff       	call   80113c <cprintf_colored>
  803dc3:	83 c4 10             	add    $0x10,%esp
    return E_MB_OPER_FAILED;
  803dc6:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  803dcb:	eb 5b                	jmp    803e28 <ipc_connect+0x8f>
  }

  /* 2. If env list of handles is full, print error and fail. */
  if (LIST_SIZE(&(myEnv->mailboxHandles.mailbox_handles_list)) == MB_MAX_HANDLES)
  803dcd:	a1 20 50 80 00       	mov    0x805020,%eax
  803dd2:	8b 80 60 11 00 00    	mov    0x1160(%eax),%eax
  803dd8:	83 f8 20             	cmp    $0x20,%eax
  803ddb:	75 22                	jne    803dff <ipc_connect+0x66>
  {
    cprintf_colored(TEXT_ERROR_CLR, "[%d] run out of mailbox handles! can't connect more\n", myEnv->env_id);
  803ddd:	a1 20 50 80 00       	mov    0x805020,%eax
  803de2:	8b 40 08             	mov    0x8(%eax),%eax
  803de5:	83 ec 04             	sub    $0x4,%esp
  803de8:	50                   	push   %eax
  803de9:	68 4c 4e 80 00       	push   $0x804e4c
  803dee:	6a 7c                	push   $0x7c
  803df0:	e8 47 d3 ff ff       	call   80113c <cprintf_colored>
  803df5:	83 c4 10             	add    $0x10,%esp
    return E_MB_OPER_FAILED;
  803df8:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  803dfd:	eb 29                	jmp    803e28 <ipc_connect+0x8f>
  }

  /* 3. Call sys_ipc_connect(). */
  ret = sys_ipc_connect(ownerID, mailboxName, connectType);
  803dff:	0f b6 45 e4          	movzbl -0x1c(%ebp),%eax
  803e03:	83 ec 04             	sub    $0x4,%esp
  803e06:	50                   	push   %eax
  803e07:	ff 75 0c             	pushl  0xc(%ebp)
  803e0a:	ff 75 08             	pushl  0x8(%ebp)
  803e0d:	e8 43 00 00 00       	call   803e55 <sys_ipc_connect>
  803e12:	83 c4 10             	add    $0x10,%esp
  803e15:	89 45 f4             	mov    %eax,-0xc(%ebp)

  /* 4. Negative -> failure; otherwise ret IS the mailbox handle. */
  if (ret < 0)
  803e18:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  803e1c:	79 07                	jns    803e25 <ipc_connect+0x8c>
    return E_MB_OPER_FAILED;
  803e1e:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  803e23:	eb 03                	jmp    803e28 <ipc_connect+0x8f>
  return ret;
  803e25:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  803e28:	c9                   	leave  
  803e29:	c3                   	ret    

00803e2a <ipc_disconnect>:

int ipc_disconnect(uint32 mailboxHandle)
{
  803e2a:	55                   	push   %ebp
  803e2b:	89 e5                	mov    %esp,%ebp
  803e2d:	83 ec 18             	sub    $0x18,%esp
  int ret = sys_ipc_disconnect(mailboxHandle);
  803e30:	83 ec 0c             	sub    $0xc,%esp
  803e33:	ff 75 08             	pushl  0x8(%ebp)
  803e36:	e8 45 00 00 00       	call   803e80 <sys_ipc_disconnect>
  803e3b:	83 c4 10             	add    $0x10,%esp
  803e3e:	89 45 f4             	mov    %eax,-0xc(%ebp)

  if (ret < 0)
  803e41:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  803e45:	79 07                	jns    803e4e <ipc_disconnect+0x24>
    return E_MB_OPER_FAILED;
  803e47:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
  803e4c:	eb 05                	jmp    803e53 <ipc_disconnect+0x29>
  return 0;
  803e4e:	b8 00 00 00 00       	mov    $0x0,%eax
}
  803e53:	c9                   	leave  
  803e54:	c3                   	ret    

00803e55 <sys_ipc_connect>:

/***********************/
/*User IPC System Calls*/
/***********************/
int sys_ipc_connect(uint32 ownerID, char *mailboxName, uint8 type)
{
  803e55:	55                   	push   %ebp
  803e56:	89 e5                	mov    %esp,%ebp
  803e58:	83 ec 18             	sub    $0x18,%esp
  803e5b:	8b 45 10             	mov    0x10(%ebp),%eax
  803e5e:	88 45 f4             	mov    %al,-0xc(%ebp)
  return syscall(SYS_ipc_connect, ownerID, (uint32)mailboxName, (uint32)type, 0, 0);
  803e61:	0f b6 55 f4          	movzbl -0xc(%ebp),%edx
  803e65:	8b 45 0c             	mov    0xc(%ebp),%eax
  803e68:	83 ec 08             	sub    $0x8,%esp
  803e6b:	6a 00                	push   $0x0
  803e6d:	6a 00                	push   $0x0
  803e6f:	52                   	push   %edx
  803e70:	50                   	push   %eax
  803e71:	ff 75 08             	pushl  0x8(%ebp)
  803e74:	6a 2c                	push   $0x2c
  803e76:	e8 fa eb ff ff       	call   802a75 <syscall>
  803e7b:	83 c4 20             	add    $0x20,%esp
}
  803e7e:	c9                   	leave  
  803e7f:	c3                   	ret    

00803e80 <sys_ipc_disconnect>:
int sys_ipc_disconnect(uint32 mailboxHandle)
{
  803e80:	55                   	push   %ebp
  803e81:	89 e5                	mov    %esp,%ebp
  803e83:	83 ec 08             	sub    $0x8,%esp
  return syscall(SYS_ipc_disconnect, mailboxHandle, 0, 0, 0, 0);
  803e86:	83 ec 08             	sub    $0x8,%esp
  803e89:	6a 00                	push   $0x0
  803e8b:	6a 00                	push   $0x0
  803e8d:	6a 00                	push   $0x0
  803e8f:	6a 00                	push   $0x0
  803e91:	ff 75 08             	pushl  0x8(%ebp)
  803e94:	6a 2d                	push   $0x2d
  803e96:	e8 da eb ff ff       	call   802a75 <syscall>
  803e9b:	83 c4 20             	add    $0x20,%esp
}
  803e9e:	c9                   	leave  
  803e9f:	c3                   	ret    

00803ea0 <sys_ipc_create_mailbox>:
int sys_ipc_create_mailbox(char *mailboxName)
{
  803ea0:	55                   	push   %ebp
  803ea1:	89 e5                	mov    %esp,%ebp
  803ea3:	83 ec 08             	sub    $0x8,%esp
  return syscall(SYS_ipc_create_mailbox, (uint32)mailboxName, 0, 0, 0, 0);
  803ea6:	8b 45 08             	mov    0x8(%ebp),%eax
  803ea9:	83 ec 08             	sub    $0x8,%esp
  803eac:	6a 00                	push   $0x0
  803eae:	6a 00                	push   $0x0
  803eb0:	6a 00                	push   $0x0
  803eb2:	6a 00                	push   $0x0
  803eb4:	50                   	push   %eax
  803eb5:	6a 2e                	push   $0x2e
  803eb7:	e8 b9 eb ff ff       	call   802a75 <syscall>
  803ebc:	83 c4 20             	add    $0x20,%esp
}
  803ebf:	c9                   	leave  
  803ec0:	c3                   	ret    

00803ec1 <sys_ipc_delete_mailbox>:
int sys_ipc_delete_mailbox(uint32 mailboxHandle)
{
  803ec1:	55                   	push   %ebp
  803ec2:	89 e5                	mov    %esp,%ebp
  803ec4:	83 ec 08             	sub    $0x8,%esp
  return syscall(SYS_ipc_delete_mailbox, mailboxHandle, 0, 0, 0, 0);
  803ec7:	83 ec 08             	sub    $0x8,%esp
  803eca:	6a 00                	push   $0x0
  803ecc:	6a 00                	push   $0x0
  803ece:	6a 00                	push   $0x0
  803ed0:	6a 00                	push   $0x0
  803ed2:	ff 75 08             	pushl  0x8(%ebp)
  803ed5:	6a 2f                	push   $0x2f
  803ed7:	e8 99 eb ff ff       	call   802a75 <syscall>
  803edc:	83 c4 20             	add    $0x20,%esp
}
  803edf:	c9                   	leave  
  803ee0:	c3                   	ret    

00803ee1 <sys_ipc_send>:
int sys_ipc_send(uint32 destMailboxHandle, struct Message *msg)
{
  803ee1:	55                   	push   %ebp
  803ee2:	89 e5                	mov    %esp,%ebp
  803ee4:	83 ec 08             	sub    $0x8,%esp
  return syscall(SYS_ipc_send, destMailboxHandle, (uint32)msg, 0, 0, 0);
  803ee7:	8b 45 0c             	mov    0xc(%ebp),%eax
  803eea:	83 ec 08             	sub    $0x8,%esp
  803eed:	6a 00                	push   $0x0
  803eef:	6a 00                	push   $0x0
  803ef1:	6a 00                	push   $0x0
  803ef3:	50                   	push   %eax
  803ef4:	ff 75 08             	pushl  0x8(%ebp)
  803ef7:	6a 30                	push   $0x30
  803ef9:	e8 77 eb ff ff       	call   802a75 <syscall>
  803efe:	83 c4 20             	add    $0x20,%esp
}
  803f01:	c9                   	leave  
  803f02:	c3                   	ret    

00803f03 <sys_ipc_receive>:
int sys_ipc_receive(uint32 srcMailboxHandle, struct Message *msg)
{
  803f03:	55                   	push   %ebp
  803f04:	89 e5                	mov    %esp,%ebp
  803f06:	83 ec 08             	sub    $0x8,%esp
  return syscall(SYS_ipc_receive, srcMailboxHandle, (uint32)msg, 0, 0, 0);
  803f09:	8b 45 0c             	mov    0xc(%ebp),%eax
  803f0c:	83 ec 08             	sub    $0x8,%esp
  803f0f:	6a 00                	push   $0x0
  803f11:	6a 00                	push   $0x0
  803f13:	6a 00                	push   $0x0
  803f15:	50                   	push   %eax
  803f16:	ff 75 08             	pushl  0x8(%ebp)
  803f19:	6a 31                	push   $0x31
  803f1b:	e8 55 eb ff ff       	call   802a75 <syscall>
  803f20:	83 c4 20             	add    $0x20,%esp
}
  803f23:	c9                   	leave  
  803f24:	c3                   	ret    

00803f25 <sys_ipc_broadcast>:
int sys_ipc_broadcast(uint32 destMailboxHandle, struct Message *msg)
{
  803f25:	55                   	push   %ebp
  803f26:	89 e5                	mov    %esp,%ebp
  803f28:	83 ec 08             	sub    $0x8,%esp
  return syscall(SYS_ipc_broadcast, destMailboxHandle, (uint32)msg, 0, 0, 0);
  803f2b:	8b 45 0c             	mov    0xc(%ebp),%eax
  803f2e:	83 ec 08             	sub    $0x8,%esp
  803f31:	6a 00                	push   $0x0
  803f33:	6a 00                	push   $0x0
  803f35:	6a 00                	push   $0x0
  803f37:	50                   	push   %eax
  803f38:	ff 75 08             	pushl  0x8(%ebp)
  803f3b:	6a 32                	push   $0x32
  803f3d:	e8 33 eb ff ff       	call   802a75 <syscall>
  803f42:	83 c4 20             	add    $0x20,%esp
}
  803f45:	c9                   	leave  
  803f46:	c3                   	ret    
  803f47:	90                   	nop

00803f48 <__divdi3>:
  803f48:	55                   	push   %ebp
  803f49:	57                   	push   %edi
  803f4a:	56                   	push   %esi
  803f4b:	53                   	push   %ebx
  803f4c:	83 ec 1c             	sub    $0x1c,%esp
  803f4f:	8b 44 24 30          	mov    0x30(%esp),%eax
  803f53:	8b 54 24 34          	mov    0x34(%esp),%edx
  803f57:	8b 74 24 38          	mov    0x38(%esp),%esi
  803f5b:	8b 7c 24 3c          	mov    0x3c(%esp),%edi
  803f5f:	89 f9                	mov    %edi,%ecx
  803f61:	85 d2                	test   %edx,%edx
  803f63:	0f 88 bb 00 00 00    	js     804024 <__divdi3+0xdc>
  803f69:	31 ed                	xor    %ebp,%ebp
  803f6b:	85 c9                	test   %ecx,%ecx
  803f6d:	0f 88 99 00 00 00    	js     80400c <__divdi3+0xc4>
  803f73:	89 34 24             	mov    %esi,(%esp)
  803f76:	89 7c 24 04          	mov    %edi,0x4(%esp)
  803f7a:	89 44 24 0c          	mov    %eax,0xc(%esp)
  803f7e:	89 d3                	mov    %edx,%ebx
  803f80:	8b 34 24             	mov    (%esp),%esi
  803f83:	8b 7c 24 04          	mov    0x4(%esp),%edi
  803f87:	89 74 24 08          	mov    %esi,0x8(%esp)
  803f8b:	8b 34 24             	mov    (%esp),%esi
  803f8e:	89 c1                	mov    %eax,%ecx
  803f90:	85 ff                	test   %edi,%edi
  803f92:	75 10                	jne    803fa4 <__divdi3+0x5c>
  803f94:	8b 7c 24 08          	mov    0x8(%esp),%edi
  803f98:	39 d7                	cmp    %edx,%edi
  803f9a:	76 4c                	jbe    803fe8 <__divdi3+0xa0>
  803f9c:	f7 f7                	div    %edi
  803f9e:	89 c1                	mov    %eax,%ecx
  803fa0:	31 f6                	xor    %esi,%esi
  803fa2:	eb 08                	jmp    803fac <__divdi3+0x64>
  803fa4:	39 d7                	cmp    %edx,%edi
  803fa6:	76 1c                	jbe    803fc4 <__divdi3+0x7c>
  803fa8:	31 f6                	xor    %esi,%esi
  803faa:	31 c9                	xor    %ecx,%ecx
  803fac:	89 c8                	mov    %ecx,%eax
  803fae:	89 f2                	mov    %esi,%edx
  803fb0:	85 ed                	test   %ebp,%ebp
  803fb2:	74 07                	je     803fbb <__divdi3+0x73>
  803fb4:	f7 d8                	neg    %eax
  803fb6:	83 d2 00             	adc    $0x0,%edx
  803fb9:	f7 da                	neg    %edx
  803fbb:	83 c4 1c             	add    $0x1c,%esp
  803fbe:	5b                   	pop    %ebx
  803fbf:	5e                   	pop    %esi
  803fc0:	5f                   	pop    %edi
  803fc1:	5d                   	pop    %ebp
  803fc2:	c3                   	ret    
  803fc3:	90                   	nop
  803fc4:	0f bd f7             	bsr    %edi,%esi
  803fc7:	83 f6 1f             	xor    $0x1f,%esi
  803fca:	75 6c                	jne    804038 <__divdi3+0xf0>
  803fcc:	39 d7                	cmp    %edx,%edi
  803fce:	72 0e                	jb     803fde <__divdi3+0x96>
  803fd0:	8b 7c 24 0c          	mov    0xc(%esp),%edi
  803fd4:	39 7c 24 08          	cmp    %edi,0x8(%esp)
  803fd8:	0f 87 ca 00 00 00    	ja     8040a8 <__divdi3+0x160>
  803fde:	b9 01 00 00 00       	mov    $0x1,%ecx
  803fe3:	eb c7                	jmp    803fac <__divdi3+0x64>
  803fe5:	8d 76 00             	lea    0x0(%esi),%esi
  803fe8:	85 f6                	test   %esi,%esi
  803fea:	75 0b                	jne    803ff7 <__divdi3+0xaf>
  803fec:	b8 01 00 00 00       	mov    $0x1,%eax
  803ff1:	31 d2                	xor    %edx,%edx
  803ff3:	f7 f6                	div    %esi
  803ff5:	89 c6                	mov    %eax,%esi
  803ff7:	31 d2                	xor    %edx,%edx
  803ff9:	89 d8                	mov    %ebx,%eax
  803ffb:	f7 f6                	div    %esi
  803ffd:	89 c7                	mov    %eax,%edi
  803fff:	89 c8                	mov    %ecx,%eax
  804001:	f7 f6                	div    %esi
  804003:	89 c1                	mov    %eax,%ecx
  804005:	89 fe                	mov    %edi,%esi
  804007:	eb a3                	jmp    803fac <__divdi3+0x64>
  804009:	8d 76 00             	lea    0x0(%esi),%esi
  80400c:	f7 d5                	not    %ebp
  80400e:	f7 de                	neg    %esi
  804010:	83 d7 00             	adc    $0x0,%edi
  804013:	f7 df                	neg    %edi
  804015:	89 34 24             	mov    %esi,(%esp)
  804018:	89 7c 24 04          	mov    %edi,0x4(%esp)
  80401c:	e9 59 ff ff ff       	jmp    803f7a <__divdi3+0x32>
  804021:	8d 76 00             	lea    0x0(%esi),%esi
  804024:	f7 d8                	neg    %eax
  804026:	83 d2 00             	adc    $0x0,%edx
  804029:	f7 da                	neg    %edx
  80402b:	bd ff ff ff ff       	mov    $0xffffffff,%ebp
  804030:	e9 36 ff ff ff       	jmp    803f6b <__divdi3+0x23>
  804035:	8d 76 00             	lea    0x0(%esi),%esi
  804038:	b8 20 00 00 00       	mov    $0x20,%eax
  80403d:	29 f0                	sub    %esi,%eax
  80403f:	89 f1                	mov    %esi,%ecx
  804041:	d3 e7                	shl    %cl,%edi
  804043:	8b 54 24 08          	mov    0x8(%esp),%edx
  804047:	88 c1                	mov    %al,%cl
  804049:	d3 ea                	shr    %cl,%edx
  80404b:	89 d1                	mov    %edx,%ecx
  80404d:	09 f9                	or     %edi,%ecx
  80404f:	89 0c 24             	mov    %ecx,(%esp)
  804052:	8b 54 24 08          	mov    0x8(%esp),%edx
  804056:	89 f1                	mov    %esi,%ecx
  804058:	d3 e2                	shl    %cl,%edx
  80405a:	89 54 24 08          	mov    %edx,0x8(%esp)
  80405e:	89 df                	mov    %ebx,%edi
  804060:	88 c1                	mov    %al,%cl
  804062:	d3 ef                	shr    %cl,%edi
  804064:	89 f1                	mov    %esi,%ecx
  804066:	d3 e3                	shl    %cl,%ebx
  804068:	8b 54 24 0c          	mov    0xc(%esp),%edx
  80406c:	88 c1                	mov    %al,%cl
  80406e:	d3 ea                	shr    %cl,%edx
  804070:	09 d3                	or     %edx,%ebx
  804072:	89 d8                	mov    %ebx,%eax
  804074:	89 fa                	mov    %edi,%edx
  804076:	f7 34 24             	divl   (%esp)
  804079:	89 d1                	mov    %edx,%ecx
  80407b:	89 c3                	mov    %eax,%ebx
  80407d:	f7 64 24 08          	mull   0x8(%esp)
  804081:	39 d1                	cmp    %edx,%ecx
  804083:	72 17                	jb     80409c <__divdi3+0x154>
  804085:	74 09                	je     804090 <__divdi3+0x148>
  804087:	89 d9                	mov    %ebx,%ecx
  804089:	31 f6                	xor    %esi,%esi
  80408b:	e9 1c ff ff ff       	jmp    803fac <__divdi3+0x64>
  804090:	8b 54 24 0c          	mov    0xc(%esp),%edx
  804094:	89 f1                	mov    %esi,%ecx
  804096:	d3 e2                	shl    %cl,%edx
  804098:	39 c2                	cmp    %eax,%edx
  80409a:	73 eb                	jae    804087 <__divdi3+0x13f>
  80409c:	8d 4b ff             	lea    -0x1(%ebx),%ecx
  80409f:	31 f6                	xor    %esi,%esi
  8040a1:	e9 06 ff ff ff       	jmp    803fac <__divdi3+0x64>
  8040a6:	66 90                	xchg   %ax,%ax
  8040a8:	31 c9                	xor    %ecx,%ecx
  8040aa:	e9 fd fe ff ff       	jmp    803fac <__divdi3+0x64>
  8040af:	90                   	nop

008040b0 <__udivdi3>:
  8040b0:	55                   	push   %ebp
  8040b1:	57                   	push   %edi
  8040b2:	56                   	push   %esi
  8040b3:	53                   	push   %ebx
  8040b4:	83 ec 1c             	sub    $0x1c,%esp
  8040b7:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  8040bb:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  8040bf:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8040c3:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  8040c7:	89 ca                	mov    %ecx,%edx
  8040c9:	89 f8                	mov    %edi,%eax
  8040cb:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  8040cf:	85 f6                	test   %esi,%esi
  8040d1:	75 2d                	jne    804100 <__udivdi3+0x50>
  8040d3:	39 cf                	cmp    %ecx,%edi
  8040d5:	77 65                	ja     80413c <__udivdi3+0x8c>
  8040d7:	89 fd                	mov    %edi,%ebp
  8040d9:	85 ff                	test   %edi,%edi
  8040db:	75 0b                	jne    8040e8 <__udivdi3+0x38>
  8040dd:	b8 01 00 00 00       	mov    $0x1,%eax
  8040e2:	31 d2                	xor    %edx,%edx
  8040e4:	f7 f7                	div    %edi
  8040e6:	89 c5                	mov    %eax,%ebp
  8040e8:	31 d2                	xor    %edx,%edx
  8040ea:	89 c8                	mov    %ecx,%eax
  8040ec:	f7 f5                	div    %ebp
  8040ee:	89 c1                	mov    %eax,%ecx
  8040f0:	89 d8                	mov    %ebx,%eax
  8040f2:	f7 f5                	div    %ebp
  8040f4:	89 cf                	mov    %ecx,%edi
  8040f6:	89 fa                	mov    %edi,%edx
  8040f8:	83 c4 1c             	add    $0x1c,%esp
  8040fb:	5b                   	pop    %ebx
  8040fc:	5e                   	pop    %esi
  8040fd:	5f                   	pop    %edi
  8040fe:	5d                   	pop    %ebp
  8040ff:	c3                   	ret    
  804100:	39 ce                	cmp    %ecx,%esi
  804102:	77 28                	ja     80412c <__udivdi3+0x7c>
  804104:	0f bd fe             	bsr    %esi,%edi
  804107:	83 f7 1f             	xor    $0x1f,%edi
  80410a:	75 40                	jne    80414c <__udivdi3+0x9c>
  80410c:	39 ce                	cmp    %ecx,%esi
  80410e:	72 0a                	jb     80411a <__udivdi3+0x6a>
  804110:	3b 44 24 08          	cmp    0x8(%esp),%eax
  804114:	0f 87 9e 00 00 00    	ja     8041b8 <__udivdi3+0x108>
  80411a:	b8 01 00 00 00       	mov    $0x1,%eax
  80411f:	89 fa                	mov    %edi,%edx
  804121:	83 c4 1c             	add    $0x1c,%esp
  804124:	5b                   	pop    %ebx
  804125:	5e                   	pop    %esi
  804126:	5f                   	pop    %edi
  804127:	5d                   	pop    %ebp
  804128:	c3                   	ret    
  804129:	8d 76 00             	lea    0x0(%esi),%esi
  80412c:	31 ff                	xor    %edi,%edi
  80412e:	31 c0                	xor    %eax,%eax
  804130:	89 fa                	mov    %edi,%edx
  804132:	83 c4 1c             	add    $0x1c,%esp
  804135:	5b                   	pop    %ebx
  804136:	5e                   	pop    %esi
  804137:	5f                   	pop    %edi
  804138:	5d                   	pop    %ebp
  804139:	c3                   	ret    
  80413a:	66 90                	xchg   %ax,%ax
  80413c:	89 d8                	mov    %ebx,%eax
  80413e:	f7 f7                	div    %edi
  804140:	31 ff                	xor    %edi,%edi
  804142:	89 fa                	mov    %edi,%edx
  804144:	83 c4 1c             	add    $0x1c,%esp
  804147:	5b                   	pop    %ebx
  804148:	5e                   	pop    %esi
  804149:	5f                   	pop    %edi
  80414a:	5d                   	pop    %ebp
  80414b:	c3                   	ret    
  80414c:	bd 20 00 00 00       	mov    $0x20,%ebp
  804151:	89 eb                	mov    %ebp,%ebx
  804153:	29 fb                	sub    %edi,%ebx
  804155:	89 f9                	mov    %edi,%ecx
  804157:	d3 e6                	shl    %cl,%esi
  804159:	89 c5                	mov    %eax,%ebp
  80415b:	88 d9                	mov    %bl,%cl
  80415d:	d3 ed                	shr    %cl,%ebp
  80415f:	89 e9                	mov    %ebp,%ecx
  804161:	09 f1                	or     %esi,%ecx
  804163:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  804167:	89 f9                	mov    %edi,%ecx
  804169:	d3 e0                	shl    %cl,%eax
  80416b:	89 c5                	mov    %eax,%ebp
  80416d:	89 d6                	mov    %edx,%esi
  80416f:	88 d9                	mov    %bl,%cl
  804171:	d3 ee                	shr    %cl,%esi
  804173:	89 f9                	mov    %edi,%ecx
  804175:	d3 e2                	shl    %cl,%edx
  804177:	8b 44 24 08          	mov    0x8(%esp),%eax
  80417b:	88 d9                	mov    %bl,%cl
  80417d:	d3 e8                	shr    %cl,%eax
  80417f:	09 c2                	or     %eax,%edx
  804181:	89 d0                	mov    %edx,%eax
  804183:	89 f2                	mov    %esi,%edx
  804185:	f7 74 24 0c          	divl   0xc(%esp)
  804189:	89 d6                	mov    %edx,%esi
  80418b:	89 c3                	mov    %eax,%ebx
  80418d:	f7 e5                	mul    %ebp
  80418f:	39 d6                	cmp    %edx,%esi
  804191:	72 19                	jb     8041ac <__udivdi3+0xfc>
  804193:	74 0b                	je     8041a0 <__udivdi3+0xf0>
  804195:	89 d8                	mov    %ebx,%eax
  804197:	31 ff                	xor    %edi,%edi
  804199:	e9 58 ff ff ff       	jmp    8040f6 <__udivdi3+0x46>
  80419e:	66 90                	xchg   %ax,%ax
  8041a0:	8b 54 24 08          	mov    0x8(%esp),%edx
  8041a4:	89 f9                	mov    %edi,%ecx
  8041a6:	d3 e2                	shl    %cl,%edx
  8041a8:	39 c2                	cmp    %eax,%edx
  8041aa:	73 e9                	jae    804195 <__udivdi3+0xe5>
  8041ac:	8d 43 ff             	lea    -0x1(%ebx),%eax
  8041af:	31 ff                	xor    %edi,%edi
  8041b1:	e9 40 ff ff ff       	jmp    8040f6 <__udivdi3+0x46>
  8041b6:	66 90                	xchg   %ax,%ax
  8041b8:	31 c0                	xor    %eax,%eax
  8041ba:	e9 37 ff ff ff       	jmp    8040f6 <__udivdi3+0x46>
  8041bf:	90                   	nop

008041c0 <__umoddi3>:
  8041c0:	55                   	push   %ebp
  8041c1:	57                   	push   %edi
  8041c2:	56                   	push   %esi
  8041c3:	53                   	push   %ebx
  8041c4:	83 ec 1c             	sub    $0x1c,%esp
  8041c7:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  8041cb:	8b 74 24 34          	mov    0x34(%esp),%esi
  8041cf:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8041d3:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  8041d7:	89 44 24 0c          	mov    %eax,0xc(%esp)
  8041db:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  8041df:	89 f3                	mov    %esi,%ebx
  8041e1:	89 fa                	mov    %edi,%edx
  8041e3:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8041e7:	89 34 24             	mov    %esi,(%esp)
  8041ea:	85 c0                	test   %eax,%eax
  8041ec:	75 1a                	jne    804208 <__umoddi3+0x48>
  8041ee:	39 f7                	cmp    %esi,%edi
  8041f0:	0f 86 a2 00 00 00    	jbe    804298 <__umoddi3+0xd8>
  8041f6:	89 c8                	mov    %ecx,%eax
  8041f8:	89 f2                	mov    %esi,%edx
  8041fa:	f7 f7                	div    %edi
  8041fc:	89 d0                	mov    %edx,%eax
  8041fe:	31 d2                	xor    %edx,%edx
  804200:	83 c4 1c             	add    $0x1c,%esp
  804203:	5b                   	pop    %ebx
  804204:	5e                   	pop    %esi
  804205:	5f                   	pop    %edi
  804206:	5d                   	pop    %ebp
  804207:	c3                   	ret    
  804208:	39 f0                	cmp    %esi,%eax
  80420a:	0f 87 ac 00 00 00    	ja     8042bc <__umoddi3+0xfc>
  804210:	0f bd e8             	bsr    %eax,%ebp
  804213:	83 f5 1f             	xor    $0x1f,%ebp
  804216:	0f 84 ac 00 00 00    	je     8042c8 <__umoddi3+0x108>
  80421c:	bf 20 00 00 00       	mov    $0x20,%edi
  804221:	29 ef                	sub    %ebp,%edi
  804223:	89 fe                	mov    %edi,%esi
  804225:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  804229:	89 e9                	mov    %ebp,%ecx
  80422b:	d3 e0                	shl    %cl,%eax
  80422d:	89 d7                	mov    %edx,%edi
  80422f:	89 f1                	mov    %esi,%ecx
  804231:	d3 ef                	shr    %cl,%edi
  804233:	09 c7                	or     %eax,%edi
  804235:	89 e9                	mov    %ebp,%ecx
  804237:	d3 e2                	shl    %cl,%edx
  804239:	89 14 24             	mov    %edx,(%esp)
  80423c:	89 d8                	mov    %ebx,%eax
  80423e:	d3 e0                	shl    %cl,%eax
  804240:	89 c2                	mov    %eax,%edx
  804242:	8b 44 24 08          	mov    0x8(%esp),%eax
  804246:	d3 e0                	shl    %cl,%eax
  804248:	89 44 24 04          	mov    %eax,0x4(%esp)
  80424c:	8b 44 24 08          	mov    0x8(%esp),%eax
  804250:	89 f1                	mov    %esi,%ecx
  804252:	d3 e8                	shr    %cl,%eax
  804254:	09 d0                	or     %edx,%eax
  804256:	d3 eb                	shr    %cl,%ebx
  804258:	89 da                	mov    %ebx,%edx
  80425a:	f7 f7                	div    %edi
  80425c:	89 d3                	mov    %edx,%ebx
  80425e:	f7 24 24             	mull   (%esp)
  804261:	89 c6                	mov    %eax,%esi
  804263:	89 d1                	mov    %edx,%ecx
  804265:	39 d3                	cmp    %edx,%ebx
  804267:	0f 82 87 00 00 00    	jb     8042f4 <__umoddi3+0x134>
  80426d:	0f 84 91 00 00 00    	je     804304 <__umoddi3+0x144>
  804273:	8b 54 24 04          	mov    0x4(%esp),%edx
  804277:	29 f2                	sub    %esi,%edx
  804279:	19 cb                	sbb    %ecx,%ebx
  80427b:	89 d8                	mov    %ebx,%eax
  80427d:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  804281:	d3 e0                	shl    %cl,%eax
  804283:	89 e9                	mov    %ebp,%ecx
  804285:	d3 ea                	shr    %cl,%edx
  804287:	09 d0                	or     %edx,%eax
  804289:	89 e9                	mov    %ebp,%ecx
  80428b:	d3 eb                	shr    %cl,%ebx
  80428d:	89 da                	mov    %ebx,%edx
  80428f:	83 c4 1c             	add    $0x1c,%esp
  804292:	5b                   	pop    %ebx
  804293:	5e                   	pop    %esi
  804294:	5f                   	pop    %edi
  804295:	5d                   	pop    %ebp
  804296:	c3                   	ret    
  804297:	90                   	nop
  804298:	89 fd                	mov    %edi,%ebp
  80429a:	85 ff                	test   %edi,%edi
  80429c:	75 0b                	jne    8042a9 <__umoddi3+0xe9>
  80429e:	b8 01 00 00 00       	mov    $0x1,%eax
  8042a3:	31 d2                	xor    %edx,%edx
  8042a5:	f7 f7                	div    %edi
  8042a7:	89 c5                	mov    %eax,%ebp
  8042a9:	89 f0                	mov    %esi,%eax
  8042ab:	31 d2                	xor    %edx,%edx
  8042ad:	f7 f5                	div    %ebp
  8042af:	89 c8                	mov    %ecx,%eax
  8042b1:	f7 f5                	div    %ebp
  8042b3:	89 d0                	mov    %edx,%eax
  8042b5:	e9 44 ff ff ff       	jmp    8041fe <__umoddi3+0x3e>
  8042ba:	66 90                	xchg   %ax,%ax
  8042bc:	89 c8                	mov    %ecx,%eax
  8042be:	89 f2                	mov    %esi,%edx
  8042c0:	83 c4 1c             	add    $0x1c,%esp
  8042c3:	5b                   	pop    %ebx
  8042c4:	5e                   	pop    %esi
  8042c5:	5f                   	pop    %edi
  8042c6:	5d                   	pop    %ebp
  8042c7:	c3                   	ret    
  8042c8:	3b 04 24             	cmp    (%esp),%eax
  8042cb:	72 06                	jb     8042d3 <__umoddi3+0x113>
  8042cd:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  8042d1:	77 0f                	ja     8042e2 <__umoddi3+0x122>
  8042d3:	89 f2                	mov    %esi,%edx
  8042d5:	29 f9                	sub    %edi,%ecx
  8042d7:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  8042db:	89 14 24             	mov    %edx,(%esp)
  8042de:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8042e2:	8b 44 24 04          	mov    0x4(%esp),%eax
  8042e6:	8b 14 24             	mov    (%esp),%edx
  8042e9:	83 c4 1c             	add    $0x1c,%esp
  8042ec:	5b                   	pop    %ebx
  8042ed:	5e                   	pop    %esi
  8042ee:	5f                   	pop    %edi
  8042ef:	5d                   	pop    %ebp
  8042f0:	c3                   	ret    
  8042f1:	8d 76 00             	lea    0x0(%esi),%esi
  8042f4:	2b 04 24             	sub    (%esp),%eax
  8042f7:	19 fa                	sbb    %edi,%edx
  8042f9:	89 d1                	mov    %edx,%ecx
  8042fb:	89 c6                	mov    %eax,%esi
  8042fd:	e9 71 ff ff ff       	jmp    804273 <__umoddi3+0xb3>
  804302:	66 90                	xchg   %ax,%ax
  804304:	39 44 24 04          	cmp    %eax,0x4(%esp)
  804308:	72 ea                	jb     8042f4 <__umoddi3+0x134>
  80430a:	89 d9                	mov    %ebx,%ecx
  80430c:	e9 62 ff ff ff       	jmp    804273 <__umoddi3+0xb3>
