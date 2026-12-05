
obj/user/sc_fib_memomize:     file format elf32-i386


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
  800031:	e8 76 01 00 00       	call   8001ac <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:

int64 fibonacci(int n, int64 *memo);

void
_main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	81 ec 28 01 00 00    	sub    $0x128,%esp
	int index=0;
  800041:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
	char buff1[256];
//	atomic_readline("Please enter Fibonacci index:", buff1);
//	index = strtol(buff1, NULL, 10);

	index = 200;
  800048:	c7 45 f0 c8 00 00 00 	movl   $0xc8,-0x10(%ebp)

	int64 *memo = malloc((index+1) * sizeof(int64));
  80004f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800052:	40                   	inc    %eax
  800053:	c1 e0 03             	shl    $0x3,%eax
  800056:	83 ec 0c             	sub    $0xc,%esp
  800059:	50                   	push   %eax
  80005a:	e8 8a 17 00 00       	call   8017e9 <malloc>
  80005f:	83 c4 10             	add    $0x10,%esp
  800062:	89 45 ec             	mov    %eax,-0x14(%ebp)
	for (int i = 0; i <= index; ++i)
  800065:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80006c:	eb 1f                	jmp    80008d <_main+0x55>
	{
		memo[i] = 0;
  80006e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800071:	8d 14 c5 00 00 00 00 	lea    0x0(,%eax,8),%edx
  800078:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80007b:	01 d0                	add    %edx,%eax
  80007d:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  800083:	c7 40 04 00 00 00 00 	movl   $0x0,0x4(%eax)
//	index = strtol(buff1, NULL, 10);

	index = 200;

	int64 *memo = malloc((index+1) * sizeof(int64));
	for (int i = 0; i <= index; ++i)
  80008a:	ff 45 f4             	incl   -0xc(%ebp)
  80008d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800090:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800093:	7e d9                	jle    80006e <_main+0x36>
	{
		memo[i] = 0;
	}
	int64 res = fibonacci(index, memo) ;
  800095:	83 ec 08             	sub    $0x8,%esp
  800098:	ff 75 ec             	pushl  -0x14(%ebp)
  80009b:	ff 75 f0             	pushl  -0x10(%ebp)
  80009e:	e8 55 00 00 00       	call   8000f8 <fibonacci>
  8000a3:	83 c4 10             	add    $0x10,%esp
  8000a6:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8000a9:	89 55 e4             	mov    %edx,-0x1c(%ebp)

	if (uheapPageAllocBreak > USER_HEAP_START + DYN_ALLOC_MAX_SIZE + PAGE_SIZE)
  8000ac:	a1 4c 40 80 00       	mov    0x80404c,%eax
  8000b1:	3d 00 10 00 80       	cmp    $0x80001000,%eax
  8000b6:	76 14                	jbe    8000cc <_main+0x94>
		panic("page alloc is invoked!!");
  8000b8:	83 ec 04             	sub    $0x4,%esp
  8000bb:	68 a0 30 80 00       	push   $0x8030a0
  8000c0:	6a 19                	push   $0x19
  8000c2:	68 b8 30 80 00       	push   $0x8030b8
  8000c7:	e8 5d 03 00 00       	call   800429 <_panic>

	free(memo);
  8000cc:	83 ec 0c             	sub    $0xc,%esp
  8000cf:	ff 75 ec             	pushl  -0x14(%ebp)
  8000d2:	e8 58 19 00 00       	call   801a2f <free>
  8000d7:	83 c4 10             	add    $0x10,%esp

	atomic_cprintf("Fibonacci #%d = %lld\n",index, res);
  8000da:	ff 75 e4             	pushl  -0x1c(%ebp)
  8000dd:	ff 75 e0             	pushl  -0x20(%ebp)
  8000e0:	ff 75 f0             	pushl  -0x10(%ebp)
  8000e3:	68 cf 30 80 00       	push   $0x8030cf
  8000e8:	e8 7c 06 00 00       	call   800769 <atomic_cprintf>
  8000ed:	83 c4 10             	add    $0x10,%esp
	//To indicate that it's completed successfully
	inctst();
  8000f0:	e8 af 20 00 00       	call   8021a4 <inctst>
	return;
  8000f5:	90                   	nop
}
  8000f6:	c9                   	leave  
  8000f7:	c3                   	ret    

008000f8 <fibonacci>:


int64 fibonacci(int n, int64 *memo)
{
  8000f8:	55                   	push   %ebp
  8000f9:	89 e5                	mov    %esp,%ebp
  8000fb:	57                   	push   %edi
  8000fc:	56                   	push   %esi
  8000fd:	53                   	push   %ebx
  8000fe:	83 ec 0c             	sub    $0xc,%esp
	if (memo[n]!=0)	return memo[n];
  800101:	8b 45 08             	mov    0x8(%ebp),%eax
  800104:	8d 14 c5 00 00 00 00 	lea    0x0(,%eax,8),%edx
  80010b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80010e:	01 d0                	add    %edx,%eax
  800110:	8b 50 04             	mov    0x4(%eax),%edx
  800113:	8b 00                	mov    (%eax),%eax
  800115:	09 d0                	or     %edx,%eax
  800117:	85 c0                	test   %eax,%eax
  800119:	74 16                	je     800131 <fibonacci+0x39>
  80011b:	8b 45 08             	mov    0x8(%ebp),%eax
  80011e:	8d 14 c5 00 00 00 00 	lea    0x0(,%eax,8),%edx
  800125:	8b 45 0c             	mov    0xc(%ebp),%eax
  800128:	01 d0                	add    %edx,%eax
  80012a:	8b 50 04             	mov    0x4(%eax),%edx
  80012d:	8b 00                	mov    (%eax),%eax
  80012f:	eb 73                	jmp    8001a4 <fibonacci+0xac>
	if (n <= 1)
  800131:	83 7d 08 01          	cmpl   $0x1,0x8(%ebp)
  800135:	7f 23                	jg     80015a <fibonacci+0x62>
		return memo[n] = 1 ;
  800137:	8b 45 08             	mov    0x8(%ebp),%eax
  80013a:	8d 14 c5 00 00 00 00 	lea    0x0(,%eax,8),%edx
  800141:	8b 45 0c             	mov    0xc(%ebp),%eax
  800144:	01 d0                	add    %edx,%eax
  800146:	c7 00 01 00 00 00    	movl   $0x1,(%eax)
  80014c:	c7 40 04 00 00 00 00 	movl   $0x0,0x4(%eax)
  800153:	8b 50 04             	mov    0x4(%eax),%edx
  800156:	8b 00                	mov    (%eax),%eax
  800158:	eb 4a                	jmp    8001a4 <fibonacci+0xac>
	return (memo[n] = fibonacci(n-1, memo) + fibonacci(n-2, memo)) ;
  80015a:	8b 45 08             	mov    0x8(%ebp),%eax
  80015d:	8d 14 c5 00 00 00 00 	lea    0x0(,%eax,8),%edx
  800164:	8b 45 0c             	mov    0xc(%ebp),%eax
  800167:	8d 3c 02             	lea    (%edx,%eax,1),%edi
  80016a:	8b 45 08             	mov    0x8(%ebp),%eax
  80016d:	48                   	dec    %eax
  80016e:	83 ec 08             	sub    $0x8,%esp
  800171:	ff 75 0c             	pushl  0xc(%ebp)
  800174:	50                   	push   %eax
  800175:	e8 7e ff ff ff       	call   8000f8 <fibonacci>
  80017a:	83 c4 10             	add    $0x10,%esp
  80017d:	89 c3                	mov    %eax,%ebx
  80017f:	89 d6                	mov    %edx,%esi
  800181:	8b 45 08             	mov    0x8(%ebp),%eax
  800184:	83 e8 02             	sub    $0x2,%eax
  800187:	83 ec 08             	sub    $0x8,%esp
  80018a:	ff 75 0c             	pushl  0xc(%ebp)
  80018d:	50                   	push   %eax
  80018e:	e8 65 ff ff ff       	call   8000f8 <fibonacci>
  800193:	83 c4 10             	add    $0x10,%esp
  800196:	01 d8                	add    %ebx,%eax
  800198:	11 f2                	adc    %esi,%edx
  80019a:	89 07                	mov    %eax,(%edi)
  80019c:	89 57 04             	mov    %edx,0x4(%edi)
  80019f:	8b 07                	mov    (%edi),%eax
  8001a1:	8b 57 04             	mov    0x4(%edi),%edx
}
  8001a4:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8001a7:	5b                   	pop    %ebx
  8001a8:	5e                   	pop    %esi
  8001a9:	5f                   	pop    %edi
  8001aa:	5d                   	pop    %ebp
  8001ab:	c3                   	ret    

008001ac <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  8001ac:	55                   	push   %ebp
  8001ad:	89 e5                	mov    %esp,%ebp
  8001af:	57                   	push   %edi
  8001b0:	56                   	push   %esi
  8001b1:	53                   	push   %ebx
  8001b2:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  8001b8:	e8 df 1e 00 00       	call   80209c <sys_getenvindex>
  8001bd:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  8001c0:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8001c3:	89 d0                	mov    %edx,%eax
  8001c5:	c1 e0 03             	shl    $0x3,%eax
  8001c8:	01 d0                	add    %edx,%eax
  8001ca:	c1 e0 07             	shl    $0x7,%eax
  8001cd:	01 d0                	add    %edx,%eax
  8001cf:	c1 e0 02             	shl    $0x2,%eax
  8001d2:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  8001d7:	a3 20 40 80 00       	mov    %eax,0x804020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  8001dc:	a1 20 40 80 00       	mov    0x804020,%eax
  8001e1:	8a 40 18             	mov    0x18(%eax),%al
  8001e4:	84 c0                	test   %al,%al
  8001e6:	74 0d                	je     8001f5 <libmain+0x49>
		binaryname = myEnv->prog_name;
  8001e8:	a1 20 40 80 00       	mov    0x804020,%eax
  8001ed:	83 c0 18             	add    $0x18,%eax
  8001f0:	a3 04 40 80 00       	mov    %eax,0x804004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  8001f5:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8001f9:	7e 0a                	jle    800205 <libmain+0x59>
		binaryname = argv[0];
  8001fb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8001fe:	8b 00                	mov    (%eax),%eax
  800200:	a3 04 40 80 00       	mov    %eax,0x804004

	// call user main routine
	_main(argc, argv);
  800205:	83 ec 08             	sub    $0x8,%esp
  800208:	ff 75 0c             	pushl  0xc(%ebp)
  80020b:	ff 75 08             	pushl  0x8(%ebp)
  80020e:	e8 25 fe ff ff       	call   800038 <_main>
  800213:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  800216:	a1 00 40 80 00       	mov    0x804000,%eax
  80021b:	85 c0                	test   %eax,%eax
  80021d:	0f 84 d4 01 00 00    	je     8003f7 <libmain+0x24b>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800223:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800229:	bb 63 32 80 00       	mov    $0x803263,%ebx
  80022e:	ba 0e 00 00 00       	mov    $0xe,%edx
  800233:	89 c7                	mov    %eax,%edi
  800235:	89 de                	mov    %ebx,%esi
  800237:	89 d1                	mov    %edx,%ecx
  800239:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80023b:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  800241:	b9 56 00 00 00       	mov    $0x56,%ecx
  800246:	b0 00                	mov    $0x0,%al
  800248:	89 d7                	mov    %edx,%edi
  80024a:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  80024c:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  800253:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800256:	83 ec 08             	sub    $0x8,%esp
  800259:	50                   	push   %eax
  80025a:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800260:	50                   	push   %eax
  800261:	e8 36 20 00 00       	call   80229c <sys_utilities>
  800266:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800269:	e8 b6 1b 00 00       	call   801e24 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80026e:	83 ec 0c             	sub    $0xc,%esp
  800271:	68 00 31 80 00       	push   $0x803100
  800276:	e8 7c 04 00 00       	call   8006f7 <cprintf>
  80027b:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80027e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800281:	85 c0                	test   %eax,%eax
  800283:	74 58                	je     8002dd <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800285:	e8 30 20 00 00       	call   8022ba <sys_get_optimal_num_faults>
  80028a:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80028d:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800293:	bb c7 32 80 00       	mov    $0x8032c7,%ebx
  800298:	ba 11 00 00 00       	mov    $0x11,%edx
  80029d:	89 c7                	mov    %eax,%edi
  80029f:	89 de                	mov    %ebx,%esi
  8002a1:	89 d1                	mov    %edx,%ecx
  8002a3:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8002a5:	8d 55 85             	lea    -0x7b(%ebp),%edx
  8002a8:	b9 53 00 00 00       	mov    $0x53,%ecx
  8002ad:	b0 00                	mov    $0x0,%al
  8002af:	89 d7                	mov    %edx,%edi
  8002b1:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  8002b3:	83 ec 08             	sub    $0x8,%esp
  8002b6:	ff 75 dc             	pushl  -0x24(%ebp)
  8002b9:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8002bf:	50                   	push   %eax
  8002c0:	e8 d7 1f 00 00       	call   80229c <sys_utilities>
  8002c5:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8002c8:	83 ec 08             	sub    $0x8,%esp
  8002cb:	ff 75 dc             	pushl  -0x24(%ebp)
  8002ce:	68 28 31 80 00       	push   $0x803128
  8002d3:	e8 1f 04 00 00       	call   8006f7 <cprintf>
  8002d8:	83 c4 10             	add    $0x10,%esp
  8002db:	eb 59                	jmp    800336 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8002dd:	a1 20 40 80 00       	mov    0x804020,%eax
  8002e2:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  8002e8:	a1 20 40 80 00       	mov    0x804020,%eax
  8002ed:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8002f3:	83 ec 04             	sub    $0x4,%esp
  8002f6:	52                   	push   %edx
  8002f7:	50                   	push   %eax
  8002f8:	68 4c 31 80 00       	push   $0x80314c
  8002fd:	e8 f5 03 00 00       	call   8006f7 <cprintf>
  800302:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800305:	a1 20 40 80 00       	mov    0x804020,%eax
  80030a:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  800310:	a1 20 40 80 00       	mov    0x804020,%eax
  800315:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  80031b:	a1 20 40 80 00       	mov    0x804020,%eax
  800320:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  800326:	51                   	push   %ecx
  800327:	52                   	push   %edx
  800328:	50                   	push   %eax
  800329:	68 78 31 80 00       	push   $0x803178
  80032e:	e8 c4 03 00 00       	call   8006f7 <cprintf>
  800333:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800336:	a1 20 40 80 00       	mov    0x804020,%eax
  80033b:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  800341:	83 ec 08             	sub    $0x8,%esp
  800344:	50                   	push   %eax
  800345:	68 d5 31 80 00       	push   $0x8031d5
  80034a:	e8 a8 03 00 00       	call   8006f7 <cprintf>
  80034f:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800352:	83 ec 0c             	sub    $0xc,%esp
  800355:	68 ee 31 80 00       	push   $0x8031ee
  80035a:	e8 98 03 00 00       	call   8006f7 <cprintf>
  80035f:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800362:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800369:	eb 29                	jmp    800394 <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  80036b:	a1 20 40 80 00       	mov    0x804020,%eax
  800370:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800373:	81 c2 74 04 00 00    	add    $0x474,%edx
  800379:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  80037d:	83 ec 04             	sub    $0x4,%esp
  800380:	50                   	push   %eax
  800381:	ff 75 e4             	pushl  -0x1c(%ebp)
  800384:	68 0a 32 80 00       	push   $0x80320a
  800389:	e8 69 03 00 00       	call   8006f7 <cprintf>
  80038e:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800391:	ff 45 e4             	incl   -0x1c(%ebp)
  800394:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800398:	7e d1                	jle    80036b <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  80039a:	83 ec 0c             	sub    $0xc,%esp
  80039d:	68 19 32 80 00       	push   $0x803219
  8003a2:	e8 50 03 00 00       	call   8006f7 <cprintf>
  8003a7:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  8003aa:	a1 20 40 80 00       	mov    0x804020,%eax
  8003af:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  8003b5:	83 ec 08             	sub    $0x8,%esp
  8003b8:	50                   	push   %eax
  8003b9:	68 20 32 80 00       	push   $0x803220
  8003be:	e8 34 03 00 00       	call   8006f7 <cprintf>
  8003c3:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  8003c6:	a1 20 40 80 00       	mov    0x804020,%eax
  8003cb:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  8003d1:	83 ec 08             	sub    $0x8,%esp
  8003d4:	50                   	push   %eax
  8003d5:	68 40 32 80 00       	push   $0x803240
  8003da:	e8 18 03 00 00       	call   8006f7 <cprintf>
  8003df:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8003e2:	83 ec 0c             	sub    $0xc,%esp
  8003e5:	68 00 31 80 00       	push   $0x803100
  8003ea:	e8 08 03 00 00       	call   8006f7 <cprintf>
  8003ef:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8003f2:	e8 47 1a 00 00       	call   801e3e <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8003f7:	e8 1f 00 00 00       	call   80041b <exit>
}
  8003fc:	90                   	nop
  8003fd:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800400:	5b                   	pop    %ebx
  800401:	5e                   	pop    %esi
  800402:	5f                   	pop    %edi
  800403:	5d                   	pop    %ebp
  800404:	c3                   	ret    

00800405 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800405:	55                   	push   %ebp
  800406:	89 e5                	mov    %esp,%ebp
  800408:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  80040b:	83 ec 0c             	sub    $0xc,%esp
  80040e:	6a 00                	push   $0x0
  800410:	e8 53 1c 00 00       	call   802068 <sys_destroy_env>
  800415:	83 c4 10             	add    $0x10,%esp
}
  800418:	90                   	nop
  800419:	c9                   	leave  
  80041a:	c3                   	ret    

0080041b <exit>:

void
exit(void)
{
  80041b:	55                   	push   %ebp
  80041c:	89 e5                	mov    %esp,%ebp
  80041e:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800421:	e8 a8 1c 00 00       	call   8020ce <sys_exit_env>
}
  800426:	90                   	nop
  800427:	c9                   	leave  
  800428:	c3                   	ret    

00800429 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  800429:	55                   	push   %ebp
  80042a:	89 e5                	mov    %esp,%ebp
  80042c:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  80042f:	8d 45 10             	lea    0x10(%ebp),%eax
  800432:	83 c0 04             	add    $0x4,%eax
  800435:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  800438:	a1 28 41 80 00       	mov    0x804128,%eax
  80043d:	85 c0                	test   %eax,%eax
  80043f:	74 16                	je     800457 <_panic+0x2e>
		cprintf("%s: ", argv0);
  800441:	a1 28 41 80 00       	mov    0x804128,%eax
  800446:	83 ec 08             	sub    $0x8,%esp
  800449:	50                   	push   %eax
  80044a:	68 2c 33 80 00       	push   $0x80332c
  80044f:	e8 a3 02 00 00       	call   8006f7 <cprintf>
  800454:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800457:	a1 04 40 80 00       	mov    0x804004,%eax
  80045c:	83 ec 0c             	sub    $0xc,%esp
  80045f:	ff 75 0c             	pushl  0xc(%ebp)
  800462:	ff 75 08             	pushl  0x8(%ebp)
  800465:	50                   	push   %eax
  800466:	68 34 33 80 00       	push   $0x803334
  80046b:	6a 74                	push   $0x74
  80046d:	e8 b2 02 00 00       	call   800724 <cprintf_colored>
  800472:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  800475:	8b 45 10             	mov    0x10(%ebp),%eax
  800478:	83 ec 08             	sub    $0x8,%esp
  80047b:	ff 75 f4             	pushl  -0xc(%ebp)
  80047e:	50                   	push   %eax
  80047f:	e8 04 02 00 00       	call   800688 <vcprintf>
  800484:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  800487:	83 ec 08             	sub    $0x8,%esp
  80048a:	6a 00                	push   $0x0
  80048c:	68 5c 33 80 00       	push   $0x80335c
  800491:	e8 f2 01 00 00       	call   800688 <vcprintf>
  800496:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  800499:	e8 7d ff ff ff       	call   80041b <exit>

	// should not return here
	while (1) ;
  80049e:	eb fe                	jmp    80049e <_panic+0x75>

008004a0 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  8004a0:	55                   	push   %ebp
  8004a1:	89 e5                	mov    %esp,%ebp
  8004a3:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  8004a6:	a1 20 40 80 00       	mov    0x804020,%eax
  8004ab:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8004b1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8004b4:	39 c2                	cmp    %eax,%edx
  8004b6:	74 14                	je     8004cc <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  8004b8:	83 ec 04             	sub    $0x4,%esp
  8004bb:	68 60 33 80 00       	push   $0x803360
  8004c0:	6a 26                	push   $0x26
  8004c2:	68 ac 33 80 00       	push   $0x8033ac
  8004c7:	e8 5d ff ff ff       	call   800429 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  8004cc:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  8004d3:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8004da:	e9 c5 00 00 00       	jmp    8005a4 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  8004df:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8004e2:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8004e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8004ec:	01 d0                	add    %edx,%eax
  8004ee:	8b 00                	mov    (%eax),%eax
  8004f0:	85 c0                	test   %eax,%eax
  8004f2:	75 08                	jne    8004fc <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  8004f4:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  8004f7:	e9 a5 00 00 00       	jmp    8005a1 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  8004fc:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800503:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  80050a:	eb 69                	jmp    800575 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  80050c:	a1 20 40 80 00       	mov    0x804020,%eax
  800511:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800517:	8b 55 e8             	mov    -0x18(%ebp),%edx
  80051a:	89 d0                	mov    %edx,%eax
  80051c:	01 c0                	add    %eax,%eax
  80051e:	01 d0                	add    %edx,%eax
  800520:	c1 e0 03             	shl    $0x3,%eax
  800523:	01 c8                	add    %ecx,%eax
  800525:	8a 40 04             	mov    0x4(%eax),%al
  800528:	84 c0                	test   %al,%al
  80052a:	75 46                	jne    800572 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80052c:	a1 20 40 80 00       	mov    0x804020,%eax
  800531:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800537:	8b 55 e8             	mov    -0x18(%ebp),%edx
  80053a:	89 d0                	mov    %edx,%eax
  80053c:	01 c0                	add    %eax,%eax
  80053e:	01 d0                	add    %edx,%eax
  800540:	c1 e0 03             	shl    $0x3,%eax
  800543:	01 c8                	add    %ecx,%eax
  800545:	8b 00                	mov    (%eax),%eax
  800547:	89 45 dc             	mov    %eax,-0x24(%ebp)
  80054a:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80054d:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800552:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800554:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800557:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80055e:	8b 45 08             	mov    0x8(%ebp),%eax
  800561:	01 c8                	add    %ecx,%eax
  800563:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800565:	39 c2                	cmp    %eax,%edx
  800567:	75 09                	jne    800572 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800569:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800570:	eb 15                	jmp    800587 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800572:	ff 45 e8             	incl   -0x18(%ebp)
  800575:	a1 20 40 80 00       	mov    0x804020,%eax
  80057a:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800580:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800583:	39 c2                	cmp    %eax,%edx
  800585:	77 85                	ja     80050c <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800587:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80058b:	75 14                	jne    8005a1 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  80058d:	83 ec 04             	sub    $0x4,%esp
  800590:	68 b8 33 80 00       	push   $0x8033b8
  800595:	6a 3a                	push   $0x3a
  800597:	68 ac 33 80 00       	push   $0x8033ac
  80059c:	e8 88 fe ff ff       	call   800429 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  8005a1:	ff 45 f0             	incl   -0x10(%ebp)
  8005a4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8005a7:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8005aa:	0f 8c 2f ff ff ff    	jl     8004df <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  8005b0:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8005b7:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8005be:	eb 26                	jmp    8005e6 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8005c0:	a1 20 40 80 00       	mov    0x804020,%eax
  8005c5:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8005cb:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8005ce:	89 d0                	mov    %edx,%eax
  8005d0:	01 c0                	add    %eax,%eax
  8005d2:	01 d0                	add    %edx,%eax
  8005d4:	c1 e0 03             	shl    $0x3,%eax
  8005d7:	01 c8                	add    %ecx,%eax
  8005d9:	8a 40 04             	mov    0x4(%eax),%al
  8005dc:	3c 01                	cmp    $0x1,%al
  8005de:	75 03                	jne    8005e3 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  8005e0:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8005e3:	ff 45 e0             	incl   -0x20(%ebp)
  8005e6:	a1 20 40 80 00       	mov    0x804020,%eax
  8005eb:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8005f1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8005f4:	39 c2                	cmp    %eax,%edx
  8005f6:	77 c8                	ja     8005c0 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  8005f8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8005fb:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8005fe:	74 14                	je     800614 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800600:	83 ec 04             	sub    $0x4,%esp
  800603:	68 0c 34 80 00       	push   $0x80340c
  800608:	6a 44                	push   $0x44
  80060a:	68 ac 33 80 00       	push   $0x8033ac
  80060f:	e8 15 fe ff ff       	call   800429 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800614:	90                   	nop
  800615:	c9                   	leave  
  800616:	c3                   	ret    

00800617 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800617:	55                   	push   %ebp
  800618:	89 e5                	mov    %esp,%ebp
  80061a:	53                   	push   %ebx
  80061b:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  80061e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800621:	8b 00                	mov    (%eax),%eax
  800623:	8d 48 01             	lea    0x1(%eax),%ecx
  800626:	8b 55 0c             	mov    0xc(%ebp),%edx
  800629:	89 0a                	mov    %ecx,(%edx)
  80062b:	8b 55 08             	mov    0x8(%ebp),%edx
  80062e:	88 d1                	mov    %dl,%cl
  800630:	8b 55 0c             	mov    0xc(%ebp),%edx
  800633:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800637:	8b 45 0c             	mov    0xc(%ebp),%eax
  80063a:	8b 00                	mov    (%eax),%eax
  80063c:	3d ff 00 00 00       	cmp    $0xff,%eax
  800641:	75 30                	jne    800673 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800643:	8b 15 2c 41 80 00    	mov    0x80412c,%edx
  800649:	a0 40 40 80 00       	mov    0x804040,%al
  80064e:	0f b6 c0             	movzbl %al,%eax
  800651:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800654:	8b 09                	mov    (%ecx),%ecx
  800656:	89 cb                	mov    %ecx,%ebx
  800658:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80065b:	83 c1 08             	add    $0x8,%ecx
  80065e:	52                   	push   %edx
  80065f:	50                   	push   %eax
  800660:	53                   	push   %ebx
  800661:	51                   	push   %ecx
  800662:	e8 79 17 00 00       	call   801de0 <sys_cputs>
  800667:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  80066a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80066d:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800673:	8b 45 0c             	mov    0xc(%ebp),%eax
  800676:	8b 40 04             	mov    0x4(%eax),%eax
  800679:	8d 50 01             	lea    0x1(%eax),%edx
  80067c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80067f:	89 50 04             	mov    %edx,0x4(%eax)
}
  800682:	90                   	nop
  800683:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800686:	c9                   	leave  
  800687:	c3                   	ret    

00800688 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800688:	55                   	push   %ebp
  800689:	89 e5                	mov    %esp,%ebp
  80068b:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800691:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800698:	00 00 00 
	b.cnt = 0;
  80069b:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  8006a2:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  8006a5:	ff 75 0c             	pushl  0xc(%ebp)
  8006a8:	ff 75 08             	pushl  0x8(%ebp)
  8006ab:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8006b1:	50                   	push   %eax
  8006b2:	68 17 06 80 00       	push   $0x800617
  8006b7:	e8 5a 02 00 00       	call   800916 <vprintfmt>
  8006bc:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  8006bf:	8b 15 2c 41 80 00    	mov    0x80412c,%edx
  8006c5:	a0 40 40 80 00       	mov    0x804040,%al
  8006ca:	0f b6 c0             	movzbl %al,%eax
  8006cd:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  8006d3:	52                   	push   %edx
  8006d4:	50                   	push   %eax
  8006d5:	51                   	push   %ecx
  8006d6:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8006dc:	83 c0 08             	add    $0x8,%eax
  8006df:	50                   	push   %eax
  8006e0:	e8 fb 16 00 00       	call   801de0 <sys_cputs>
  8006e5:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8006e8:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
	return b.cnt;
  8006ef:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  8006f5:	c9                   	leave  
  8006f6:	c3                   	ret    

008006f7 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  8006f7:	55                   	push   %ebp
  8006f8:	89 e5                	mov    %esp,%ebp
  8006fa:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8006fd:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	va_start(ap, fmt);
  800704:	8d 45 0c             	lea    0xc(%ebp),%eax
  800707:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  80070a:	8b 45 08             	mov    0x8(%ebp),%eax
  80070d:	83 ec 08             	sub    $0x8,%esp
  800710:	ff 75 f4             	pushl  -0xc(%ebp)
  800713:	50                   	push   %eax
  800714:	e8 6f ff ff ff       	call   800688 <vcprintf>
  800719:	83 c4 10             	add    $0x10,%esp
  80071c:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  80071f:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800722:	c9                   	leave  
  800723:	c3                   	ret    

00800724 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800724:	55                   	push   %ebp
  800725:	89 e5                	mov    %esp,%ebp
  800727:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80072a:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800731:	8b 45 08             	mov    0x8(%ebp),%eax
  800734:	c1 e0 08             	shl    $0x8,%eax
  800737:	a3 2c 41 80 00       	mov    %eax,0x80412c
	va_start(ap, fmt);
  80073c:	8d 45 0c             	lea    0xc(%ebp),%eax
  80073f:	83 c0 04             	add    $0x4,%eax
  800742:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800745:	8b 45 0c             	mov    0xc(%ebp),%eax
  800748:	83 ec 08             	sub    $0x8,%esp
  80074b:	ff 75 f4             	pushl  -0xc(%ebp)
  80074e:	50                   	push   %eax
  80074f:	e8 34 ff ff ff       	call   800688 <vcprintf>
  800754:	83 c4 10             	add    $0x10,%esp
  800757:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  80075a:	c7 05 2c 41 80 00 00 	movl   $0x700,0x80412c
  800761:	07 00 00 

	return cnt;
  800764:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800767:	c9                   	leave  
  800768:	c3                   	ret    

00800769 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800769:	55                   	push   %ebp
  80076a:	89 e5                	mov    %esp,%ebp
  80076c:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  80076f:	e8 b0 16 00 00       	call   801e24 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800774:	8d 45 0c             	lea    0xc(%ebp),%eax
  800777:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  80077a:	8b 45 08             	mov    0x8(%ebp),%eax
  80077d:	83 ec 08             	sub    $0x8,%esp
  800780:	ff 75 f4             	pushl  -0xc(%ebp)
  800783:	50                   	push   %eax
  800784:	e8 ff fe ff ff       	call   800688 <vcprintf>
  800789:	83 c4 10             	add    $0x10,%esp
  80078c:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  80078f:	e8 aa 16 00 00       	call   801e3e <sys_unlock_cons>
	return cnt;
  800794:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800797:	c9                   	leave  
  800798:	c3                   	ret    

00800799 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800799:	55                   	push   %ebp
  80079a:	89 e5                	mov    %esp,%ebp
  80079c:	53                   	push   %ebx
  80079d:	83 ec 14             	sub    $0x14,%esp
  8007a0:	8b 45 10             	mov    0x10(%ebp),%eax
  8007a3:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8007a6:	8b 45 14             	mov    0x14(%ebp),%eax
  8007a9:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  8007ac:	8b 45 18             	mov    0x18(%ebp),%eax
  8007af:	ba 00 00 00 00       	mov    $0x0,%edx
  8007b4:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8007b7:	77 55                	ja     80080e <printnum+0x75>
  8007b9:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8007bc:	72 05                	jb     8007c3 <printnum+0x2a>
  8007be:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8007c1:	77 4b                	ja     80080e <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  8007c3:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8007c6:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8007c9:	8b 45 18             	mov    0x18(%ebp),%eax
  8007cc:	ba 00 00 00 00       	mov    $0x0,%edx
  8007d1:	52                   	push   %edx
  8007d2:	50                   	push   %eax
  8007d3:	ff 75 f4             	pushl  -0xc(%ebp)
  8007d6:	ff 75 f0             	pushl  -0x10(%ebp)
  8007d9:	e8 56 26 00 00       	call   802e34 <__udivdi3>
  8007de:	83 c4 10             	add    $0x10,%esp
  8007e1:	83 ec 04             	sub    $0x4,%esp
  8007e4:	ff 75 20             	pushl  0x20(%ebp)
  8007e7:	53                   	push   %ebx
  8007e8:	ff 75 18             	pushl  0x18(%ebp)
  8007eb:	52                   	push   %edx
  8007ec:	50                   	push   %eax
  8007ed:	ff 75 0c             	pushl  0xc(%ebp)
  8007f0:	ff 75 08             	pushl  0x8(%ebp)
  8007f3:	e8 a1 ff ff ff       	call   800799 <printnum>
  8007f8:	83 c4 20             	add    $0x20,%esp
  8007fb:	eb 1a                	jmp    800817 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8007fd:	83 ec 08             	sub    $0x8,%esp
  800800:	ff 75 0c             	pushl  0xc(%ebp)
  800803:	ff 75 20             	pushl  0x20(%ebp)
  800806:	8b 45 08             	mov    0x8(%ebp),%eax
  800809:	ff d0                	call   *%eax
  80080b:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  80080e:	ff 4d 1c             	decl   0x1c(%ebp)
  800811:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800815:	7f e6                	jg     8007fd <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800817:	8b 4d 18             	mov    0x18(%ebp),%ecx
  80081a:	bb 00 00 00 00       	mov    $0x0,%ebx
  80081f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800822:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800825:	53                   	push   %ebx
  800826:	51                   	push   %ecx
  800827:	52                   	push   %edx
  800828:	50                   	push   %eax
  800829:	e8 16 27 00 00       	call   802f44 <__umoddi3>
  80082e:	83 c4 10             	add    $0x10,%esp
  800831:	05 74 36 80 00       	add    $0x803674,%eax
  800836:	8a 00                	mov    (%eax),%al
  800838:	0f be c0             	movsbl %al,%eax
  80083b:	83 ec 08             	sub    $0x8,%esp
  80083e:	ff 75 0c             	pushl  0xc(%ebp)
  800841:	50                   	push   %eax
  800842:	8b 45 08             	mov    0x8(%ebp),%eax
  800845:	ff d0                	call   *%eax
  800847:	83 c4 10             	add    $0x10,%esp
}
  80084a:	90                   	nop
  80084b:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80084e:	c9                   	leave  
  80084f:	c3                   	ret    

00800850 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800850:	55                   	push   %ebp
  800851:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800853:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800857:	7e 1c                	jle    800875 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800859:	8b 45 08             	mov    0x8(%ebp),%eax
  80085c:	8b 00                	mov    (%eax),%eax
  80085e:	8d 50 08             	lea    0x8(%eax),%edx
  800861:	8b 45 08             	mov    0x8(%ebp),%eax
  800864:	89 10                	mov    %edx,(%eax)
  800866:	8b 45 08             	mov    0x8(%ebp),%eax
  800869:	8b 00                	mov    (%eax),%eax
  80086b:	83 e8 08             	sub    $0x8,%eax
  80086e:	8b 50 04             	mov    0x4(%eax),%edx
  800871:	8b 00                	mov    (%eax),%eax
  800873:	eb 40                	jmp    8008b5 <getuint+0x65>
	else if (lflag)
  800875:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800879:	74 1e                	je     800899 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  80087b:	8b 45 08             	mov    0x8(%ebp),%eax
  80087e:	8b 00                	mov    (%eax),%eax
  800880:	8d 50 04             	lea    0x4(%eax),%edx
  800883:	8b 45 08             	mov    0x8(%ebp),%eax
  800886:	89 10                	mov    %edx,(%eax)
  800888:	8b 45 08             	mov    0x8(%ebp),%eax
  80088b:	8b 00                	mov    (%eax),%eax
  80088d:	83 e8 04             	sub    $0x4,%eax
  800890:	8b 00                	mov    (%eax),%eax
  800892:	ba 00 00 00 00       	mov    $0x0,%edx
  800897:	eb 1c                	jmp    8008b5 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800899:	8b 45 08             	mov    0x8(%ebp),%eax
  80089c:	8b 00                	mov    (%eax),%eax
  80089e:	8d 50 04             	lea    0x4(%eax),%edx
  8008a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8008a4:	89 10                	mov    %edx,(%eax)
  8008a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8008a9:	8b 00                	mov    (%eax),%eax
  8008ab:	83 e8 04             	sub    $0x4,%eax
  8008ae:	8b 00                	mov    (%eax),%eax
  8008b0:	ba 00 00 00 00       	mov    $0x0,%edx
}
  8008b5:	5d                   	pop    %ebp
  8008b6:	c3                   	ret    

008008b7 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  8008b7:	55                   	push   %ebp
  8008b8:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8008ba:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8008be:	7e 1c                	jle    8008dc <getint+0x25>
		return va_arg(*ap, long long);
  8008c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8008c3:	8b 00                	mov    (%eax),%eax
  8008c5:	8d 50 08             	lea    0x8(%eax),%edx
  8008c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8008cb:	89 10                	mov    %edx,(%eax)
  8008cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8008d0:	8b 00                	mov    (%eax),%eax
  8008d2:	83 e8 08             	sub    $0x8,%eax
  8008d5:	8b 50 04             	mov    0x4(%eax),%edx
  8008d8:	8b 00                	mov    (%eax),%eax
  8008da:	eb 38                	jmp    800914 <getint+0x5d>
	else if (lflag)
  8008dc:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8008e0:	74 1a                	je     8008fc <getint+0x45>
		return va_arg(*ap, long);
  8008e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8008e5:	8b 00                	mov    (%eax),%eax
  8008e7:	8d 50 04             	lea    0x4(%eax),%edx
  8008ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8008ed:	89 10                	mov    %edx,(%eax)
  8008ef:	8b 45 08             	mov    0x8(%ebp),%eax
  8008f2:	8b 00                	mov    (%eax),%eax
  8008f4:	83 e8 04             	sub    $0x4,%eax
  8008f7:	8b 00                	mov    (%eax),%eax
  8008f9:	99                   	cltd   
  8008fa:	eb 18                	jmp    800914 <getint+0x5d>
	else
		return va_arg(*ap, int);
  8008fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8008ff:	8b 00                	mov    (%eax),%eax
  800901:	8d 50 04             	lea    0x4(%eax),%edx
  800904:	8b 45 08             	mov    0x8(%ebp),%eax
  800907:	89 10                	mov    %edx,(%eax)
  800909:	8b 45 08             	mov    0x8(%ebp),%eax
  80090c:	8b 00                	mov    (%eax),%eax
  80090e:	83 e8 04             	sub    $0x4,%eax
  800911:	8b 00                	mov    (%eax),%eax
  800913:	99                   	cltd   
}
  800914:	5d                   	pop    %ebp
  800915:	c3                   	ret    

00800916 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800916:	55                   	push   %ebp
  800917:	89 e5                	mov    %esp,%ebp
  800919:	56                   	push   %esi
  80091a:	53                   	push   %ebx
  80091b:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  80091e:	eb 17                	jmp    800937 <vprintfmt+0x21>
			if (ch == '\0')
  800920:	85 db                	test   %ebx,%ebx
  800922:	0f 84 c1 03 00 00    	je     800ce9 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800928:	83 ec 08             	sub    $0x8,%esp
  80092b:	ff 75 0c             	pushl  0xc(%ebp)
  80092e:	53                   	push   %ebx
  80092f:	8b 45 08             	mov    0x8(%ebp),%eax
  800932:	ff d0                	call   *%eax
  800934:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800937:	8b 45 10             	mov    0x10(%ebp),%eax
  80093a:	8d 50 01             	lea    0x1(%eax),%edx
  80093d:	89 55 10             	mov    %edx,0x10(%ebp)
  800940:	8a 00                	mov    (%eax),%al
  800942:	0f b6 d8             	movzbl %al,%ebx
  800945:	83 fb 25             	cmp    $0x25,%ebx
  800948:	75 d6                	jne    800920 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  80094a:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  80094e:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800955:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  80095c:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800963:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  80096a:	8b 45 10             	mov    0x10(%ebp),%eax
  80096d:	8d 50 01             	lea    0x1(%eax),%edx
  800970:	89 55 10             	mov    %edx,0x10(%ebp)
  800973:	8a 00                	mov    (%eax),%al
  800975:	0f b6 d8             	movzbl %al,%ebx
  800978:	8d 43 dd             	lea    -0x23(%ebx),%eax
  80097b:	83 f8 5b             	cmp    $0x5b,%eax
  80097e:	0f 87 3d 03 00 00    	ja     800cc1 <vprintfmt+0x3ab>
  800984:	8b 04 85 98 36 80 00 	mov    0x803698(,%eax,4),%eax
  80098b:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  80098d:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800991:	eb d7                	jmp    80096a <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800993:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800997:	eb d1                	jmp    80096a <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800999:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  8009a0:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8009a3:	89 d0                	mov    %edx,%eax
  8009a5:	c1 e0 02             	shl    $0x2,%eax
  8009a8:	01 d0                	add    %edx,%eax
  8009aa:	01 c0                	add    %eax,%eax
  8009ac:	01 d8                	add    %ebx,%eax
  8009ae:	83 e8 30             	sub    $0x30,%eax
  8009b1:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  8009b4:	8b 45 10             	mov    0x10(%ebp),%eax
  8009b7:	8a 00                	mov    (%eax),%al
  8009b9:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  8009bc:	83 fb 2f             	cmp    $0x2f,%ebx
  8009bf:	7e 3e                	jle    8009ff <vprintfmt+0xe9>
  8009c1:	83 fb 39             	cmp    $0x39,%ebx
  8009c4:	7f 39                	jg     8009ff <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8009c6:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  8009c9:	eb d5                	jmp    8009a0 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  8009cb:	8b 45 14             	mov    0x14(%ebp),%eax
  8009ce:	83 c0 04             	add    $0x4,%eax
  8009d1:	89 45 14             	mov    %eax,0x14(%ebp)
  8009d4:	8b 45 14             	mov    0x14(%ebp),%eax
  8009d7:	83 e8 04             	sub    $0x4,%eax
  8009da:	8b 00                	mov    (%eax),%eax
  8009dc:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  8009df:	eb 1f                	jmp    800a00 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  8009e1:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8009e5:	79 83                	jns    80096a <vprintfmt+0x54>
				width = 0;
  8009e7:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  8009ee:	e9 77 ff ff ff       	jmp    80096a <vprintfmt+0x54>

		case '#':
			altflag = 1;
  8009f3:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  8009fa:	e9 6b ff ff ff       	jmp    80096a <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  8009ff:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800a00:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a04:	0f 89 60 ff ff ff    	jns    80096a <vprintfmt+0x54>
				width = precision, precision = -1;
  800a0a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800a0d:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800a10:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800a17:	e9 4e ff ff ff       	jmp    80096a <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800a1c:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800a1f:	e9 46 ff ff ff       	jmp    80096a <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800a24:	8b 45 14             	mov    0x14(%ebp),%eax
  800a27:	83 c0 04             	add    $0x4,%eax
  800a2a:	89 45 14             	mov    %eax,0x14(%ebp)
  800a2d:	8b 45 14             	mov    0x14(%ebp),%eax
  800a30:	83 e8 04             	sub    $0x4,%eax
  800a33:	8b 00                	mov    (%eax),%eax
  800a35:	83 ec 08             	sub    $0x8,%esp
  800a38:	ff 75 0c             	pushl  0xc(%ebp)
  800a3b:	50                   	push   %eax
  800a3c:	8b 45 08             	mov    0x8(%ebp),%eax
  800a3f:	ff d0                	call   *%eax
  800a41:	83 c4 10             	add    $0x10,%esp
			break;
  800a44:	e9 9b 02 00 00       	jmp    800ce4 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800a49:	8b 45 14             	mov    0x14(%ebp),%eax
  800a4c:	83 c0 04             	add    $0x4,%eax
  800a4f:	89 45 14             	mov    %eax,0x14(%ebp)
  800a52:	8b 45 14             	mov    0x14(%ebp),%eax
  800a55:	83 e8 04             	sub    $0x4,%eax
  800a58:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800a5a:	85 db                	test   %ebx,%ebx
  800a5c:	79 02                	jns    800a60 <vprintfmt+0x14a>
				err = -err;
  800a5e:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800a60:	83 fb 64             	cmp    $0x64,%ebx
  800a63:	7f 0b                	jg     800a70 <vprintfmt+0x15a>
  800a65:	8b 34 9d e0 34 80 00 	mov    0x8034e0(,%ebx,4),%esi
  800a6c:	85 f6                	test   %esi,%esi
  800a6e:	75 19                	jne    800a89 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800a70:	53                   	push   %ebx
  800a71:	68 85 36 80 00       	push   $0x803685
  800a76:	ff 75 0c             	pushl  0xc(%ebp)
  800a79:	ff 75 08             	pushl  0x8(%ebp)
  800a7c:	e8 70 02 00 00       	call   800cf1 <printfmt>
  800a81:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800a84:	e9 5b 02 00 00       	jmp    800ce4 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800a89:	56                   	push   %esi
  800a8a:	68 8e 36 80 00       	push   $0x80368e
  800a8f:	ff 75 0c             	pushl  0xc(%ebp)
  800a92:	ff 75 08             	pushl  0x8(%ebp)
  800a95:	e8 57 02 00 00       	call   800cf1 <printfmt>
  800a9a:	83 c4 10             	add    $0x10,%esp
			break;
  800a9d:	e9 42 02 00 00       	jmp    800ce4 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800aa2:	8b 45 14             	mov    0x14(%ebp),%eax
  800aa5:	83 c0 04             	add    $0x4,%eax
  800aa8:	89 45 14             	mov    %eax,0x14(%ebp)
  800aab:	8b 45 14             	mov    0x14(%ebp),%eax
  800aae:	83 e8 04             	sub    $0x4,%eax
  800ab1:	8b 30                	mov    (%eax),%esi
  800ab3:	85 f6                	test   %esi,%esi
  800ab5:	75 05                	jne    800abc <vprintfmt+0x1a6>
				p = "(null)";
  800ab7:	be 91 36 80 00       	mov    $0x803691,%esi
			if (width > 0 && padc != '-')
  800abc:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800ac0:	7e 6d                	jle    800b2f <vprintfmt+0x219>
  800ac2:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800ac6:	74 67                	je     800b2f <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800ac8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800acb:	83 ec 08             	sub    $0x8,%esp
  800ace:	50                   	push   %eax
  800acf:	56                   	push   %esi
  800ad0:	e8 1e 03 00 00       	call   800df3 <strnlen>
  800ad5:	83 c4 10             	add    $0x10,%esp
  800ad8:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800adb:	eb 16                	jmp    800af3 <vprintfmt+0x1dd>
					putch(padc, putdat);
  800add:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800ae1:	83 ec 08             	sub    $0x8,%esp
  800ae4:	ff 75 0c             	pushl  0xc(%ebp)
  800ae7:	50                   	push   %eax
  800ae8:	8b 45 08             	mov    0x8(%ebp),%eax
  800aeb:	ff d0                	call   *%eax
  800aed:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800af0:	ff 4d e4             	decl   -0x1c(%ebp)
  800af3:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800af7:	7f e4                	jg     800add <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800af9:	eb 34                	jmp    800b2f <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800afb:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800aff:	74 1c                	je     800b1d <vprintfmt+0x207>
  800b01:	83 fb 1f             	cmp    $0x1f,%ebx
  800b04:	7e 05                	jle    800b0b <vprintfmt+0x1f5>
  800b06:	83 fb 7e             	cmp    $0x7e,%ebx
  800b09:	7e 12                	jle    800b1d <vprintfmt+0x207>
					putch('?', putdat);
  800b0b:	83 ec 08             	sub    $0x8,%esp
  800b0e:	ff 75 0c             	pushl  0xc(%ebp)
  800b11:	6a 3f                	push   $0x3f
  800b13:	8b 45 08             	mov    0x8(%ebp),%eax
  800b16:	ff d0                	call   *%eax
  800b18:	83 c4 10             	add    $0x10,%esp
  800b1b:	eb 0f                	jmp    800b2c <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800b1d:	83 ec 08             	sub    $0x8,%esp
  800b20:	ff 75 0c             	pushl  0xc(%ebp)
  800b23:	53                   	push   %ebx
  800b24:	8b 45 08             	mov    0x8(%ebp),%eax
  800b27:	ff d0                	call   *%eax
  800b29:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800b2c:	ff 4d e4             	decl   -0x1c(%ebp)
  800b2f:	89 f0                	mov    %esi,%eax
  800b31:	8d 70 01             	lea    0x1(%eax),%esi
  800b34:	8a 00                	mov    (%eax),%al
  800b36:	0f be d8             	movsbl %al,%ebx
  800b39:	85 db                	test   %ebx,%ebx
  800b3b:	74 24                	je     800b61 <vprintfmt+0x24b>
  800b3d:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800b41:	78 b8                	js     800afb <vprintfmt+0x1e5>
  800b43:	ff 4d e0             	decl   -0x20(%ebp)
  800b46:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800b4a:	79 af                	jns    800afb <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800b4c:	eb 13                	jmp    800b61 <vprintfmt+0x24b>
				putch(' ', putdat);
  800b4e:	83 ec 08             	sub    $0x8,%esp
  800b51:	ff 75 0c             	pushl  0xc(%ebp)
  800b54:	6a 20                	push   $0x20
  800b56:	8b 45 08             	mov    0x8(%ebp),%eax
  800b59:	ff d0                	call   *%eax
  800b5b:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800b5e:	ff 4d e4             	decl   -0x1c(%ebp)
  800b61:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800b65:	7f e7                	jg     800b4e <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800b67:	e9 78 01 00 00       	jmp    800ce4 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800b6c:	83 ec 08             	sub    $0x8,%esp
  800b6f:	ff 75 e8             	pushl  -0x18(%ebp)
  800b72:	8d 45 14             	lea    0x14(%ebp),%eax
  800b75:	50                   	push   %eax
  800b76:	e8 3c fd ff ff       	call   8008b7 <getint>
  800b7b:	83 c4 10             	add    $0x10,%esp
  800b7e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b81:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800b84:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b87:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800b8a:	85 d2                	test   %edx,%edx
  800b8c:	79 23                	jns    800bb1 <vprintfmt+0x29b>
				putch('-', putdat);
  800b8e:	83 ec 08             	sub    $0x8,%esp
  800b91:	ff 75 0c             	pushl  0xc(%ebp)
  800b94:	6a 2d                	push   $0x2d
  800b96:	8b 45 08             	mov    0x8(%ebp),%eax
  800b99:	ff d0                	call   *%eax
  800b9b:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800b9e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ba1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800ba4:	f7 d8                	neg    %eax
  800ba6:	83 d2 00             	adc    $0x0,%edx
  800ba9:	f7 da                	neg    %edx
  800bab:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800bae:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800bb1:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800bb8:	e9 bc 00 00 00       	jmp    800c79 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800bbd:	83 ec 08             	sub    $0x8,%esp
  800bc0:	ff 75 e8             	pushl  -0x18(%ebp)
  800bc3:	8d 45 14             	lea    0x14(%ebp),%eax
  800bc6:	50                   	push   %eax
  800bc7:	e8 84 fc ff ff       	call   800850 <getuint>
  800bcc:	83 c4 10             	add    $0x10,%esp
  800bcf:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800bd2:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800bd5:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800bdc:	e9 98 00 00 00       	jmp    800c79 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800be1:	83 ec 08             	sub    $0x8,%esp
  800be4:	ff 75 0c             	pushl  0xc(%ebp)
  800be7:	6a 58                	push   $0x58
  800be9:	8b 45 08             	mov    0x8(%ebp),%eax
  800bec:	ff d0                	call   *%eax
  800bee:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800bf1:	83 ec 08             	sub    $0x8,%esp
  800bf4:	ff 75 0c             	pushl  0xc(%ebp)
  800bf7:	6a 58                	push   $0x58
  800bf9:	8b 45 08             	mov    0x8(%ebp),%eax
  800bfc:	ff d0                	call   *%eax
  800bfe:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800c01:	83 ec 08             	sub    $0x8,%esp
  800c04:	ff 75 0c             	pushl  0xc(%ebp)
  800c07:	6a 58                	push   $0x58
  800c09:	8b 45 08             	mov    0x8(%ebp),%eax
  800c0c:	ff d0                	call   *%eax
  800c0e:	83 c4 10             	add    $0x10,%esp
			break;
  800c11:	e9 ce 00 00 00       	jmp    800ce4 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800c16:	83 ec 08             	sub    $0x8,%esp
  800c19:	ff 75 0c             	pushl  0xc(%ebp)
  800c1c:	6a 30                	push   $0x30
  800c1e:	8b 45 08             	mov    0x8(%ebp),%eax
  800c21:	ff d0                	call   *%eax
  800c23:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800c26:	83 ec 08             	sub    $0x8,%esp
  800c29:	ff 75 0c             	pushl  0xc(%ebp)
  800c2c:	6a 78                	push   $0x78
  800c2e:	8b 45 08             	mov    0x8(%ebp),%eax
  800c31:	ff d0                	call   *%eax
  800c33:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800c36:	8b 45 14             	mov    0x14(%ebp),%eax
  800c39:	83 c0 04             	add    $0x4,%eax
  800c3c:	89 45 14             	mov    %eax,0x14(%ebp)
  800c3f:	8b 45 14             	mov    0x14(%ebp),%eax
  800c42:	83 e8 04             	sub    $0x4,%eax
  800c45:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800c47:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c4a:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800c51:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800c58:	eb 1f                	jmp    800c79 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800c5a:	83 ec 08             	sub    $0x8,%esp
  800c5d:	ff 75 e8             	pushl  -0x18(%ebp)
  800c60:	8d 45 14             	lea    0x14(%ebp),%eax
  800c63:	50                   	push   %eax
  800c64:	e8 e7 fb ff ff       	call   800850 <getuint>
  800c69:	83 c4 10             	add    $0x10,%esp
  800c6c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c6f:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800c72:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800c79:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800c7d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800c80:	83 ec 04             	sub    $0x4,%esp
  800c83:	52                   	push   %edx
  800c84:	ff 75 e4             	pushl  -0x1c(%ebp)
  800c87:	50                   	push   %eax
  800c88:	ff 75 f4             	pushl  -0xc(%ebp)
  800c8b:	ff 75 f0             	pushl  -0x10(%ebp)
  800c8e:	ff 75 0c             	pushl  0xc(%ebp)
  800c91:	ff 75 08             	pushl  0x8(%ebp)
  800c94:	e8 00 fb ff ff       	call   800799 <printnum>
  800c99:	83 c4 20             	add    $0x20,%esp
			break;
  800c9c:	eb 46                	jmp    800ce4 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800c9e:	83 ec 08             	sub    $0x8,%esp
  800ca1:	ff 75 0c             	pushl  0xc(%ebp)
  800ca4:	53                   	push   %ebx
  800ca5:	8b 45 08             	mov    0x8(%ebp),%eax
  800ca8:	ff d0                	call   *%eax
  800caa:	83 c4 10             	add    $0x10,%esp
			break;
  800cad:	eb 35                	jmp    800ce4 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800caf:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
			break;
  800cb6:	eb 2c                	jmp    800ce4 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800cb8:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
			break;
  800cbf:	eb 23                	jmp    800ce4 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800cc1:	83 ec 08             	sub    $0x8,%esp
  800cc4:	ff 75 0c             	pushl  0xc(%ebp)
  800cc7:	6a 25                	push   $0x25
  800cc9:	8b 45 08             	mov    0x8(%ebp),%eax
  800ccc:	ff d0                	call   *%eax
  800cce:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800cd1:	ff 4d 10             	decl   0x10(%ebp)
  800cd4:	eb 03                	jmp    800cd9 <vprintfmt+0x3c3>
  800cd6:	ff 4d 10             	decl   0x10(%ebp)
  800cd9:	8b 45 10             	mov    0x10(%ebp),%eax
  800cdc:	48                   	dec    %eax
  800cdd:	8a 00                	mov    (%eax),%al
  800cdf:	3c 25                	cmp    $0x25,%al
  800ce1:	75 f3                	jne    800cd6 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800ce3:	90                   	nop
		}
	}
  800ce4:	e9 35 fc ff ff       	jmp    80091e <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800ce9:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800cea:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800ced:	5b                   	pop    %ebx
  800cee:	5e                   	pop    %esi
  800cef:	5d                   	pop    %ebp
  800cf0:	c3                   	ret    

00800cf1 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800cf1:	55                   	push   %ebp
  800cf2:	89 e5                	mov    %esp,%ebp
  800cf4:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800cf7:	8d 45 10             	lea    0x10(%ebp),%eax
  800cfa:	83 c0 04             	add    $0x4,%eax
  800cfd:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800d00:	8b 45 10             	mov    0x10(%ebp),%eax
  800d03:	ff 75 f4             	pushl  -0xc(%ebp)
  800d06:	50                   	push   %eax
  800d07:	ff 75 0c             	pushl  0xc(%ebp)
  800d0a:	ff 75 08             	pushl  0x8(%ebp)
  800d0d:	e8 04 fc ff ff       	call   800916 <vprintfmt>
  800d12:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800d15:	90                   	nop
  800d16:	c9                   	leave  
  800d17:	c3                   	ret    

00800d18 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800d18:	55                   	push   %ebp
  800d19:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800d1b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d1e:	8b 40 08             	mov    0x8(%eax),%eax
  800d21:	8d 50 01             	lea    0x1(%eax),%edx
  800d24:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d27:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800d2a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d2d:	8b 10                	mov    (%eax),%edx
  800d2f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d32:	8b 40 04             	mov    0x4(%eax),%eax
  800d35:	39 c2                	cmp    %eax,%edx
  800d37:	73 12                	jae    800d4b <sprintputch+0x33>
		*b->buf++ = ch;
  800d39:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d3c:	8b 00                	mov    (%eax),%eax
  800d3e:	8d 48 01             	lea    0x1(%eax),%ecx
  800d41:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d44:	89 0a                	mov    %ecx,(%edx)
  800d46:	8b 55 08             	mov    0x8(%ebp),%edx
  800d49:	88 10                	mov    %dl,(%eax)
}
  800d4b:	90                   	nop
  800d4c:	5d                   	pop    %ebp
  800d4d:	c3                   	ret    

00800d4e <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800d4e:	55                   	push   %ebp
  800d4f:	89 e5                	mov    %esp,%ebp
  800d51:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800d54:	8b 45 08             	mov    0x8(%ebp),%eax
  800d57:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800d5a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d5d:	8d 50 ff             	lea    -0x1(%eax),%edx
  800d60:	8b 45 08             	mov    0x8(%ebp),%eax
  800d63:	01 d0                	add    %edx,%eax
  800d65:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d68:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800d6f:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800d73:	74 06                	je     800d7b <vsnprintf+0x2d>
  800d75:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800d79:	7f 07                	jg     800d82 <vsnprintf+0x34>
		return -E_INVAL;
  800d7b:	b8 03 00 00 00       	mov    $0x3,%eax
  800d80:	eb 20                	jmp    800da2 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800d82:	ff 75 14             	pushl  0x14(%ebp)
  800d85:	ff 75 10             	pushl  0x10(%ebp)
  800d88:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800d8b:	50                   	push   %eax
  800d8c:	68 18 0d 80 00       	push   $0x800d18
  800d91:	e8 80 fb ff ff       	call   800916 <vprintfmt>
  800d96:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800d99:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800d9c:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800d9f:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800da2:	c9                   	leave  
  800da3:	c3                   	ret    

00800da4 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800da4:	55                   	push   %ebp
  800da5:	89 e5                	mov    %esp,%ebp
  800da7:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800daa:	8d 45 10             	lea    0x10(%ebp),%eax
  800dad:	83 c0 04             	add    $0x4,%eax
  800db0:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800db3:	8b 45 10             	mov    0x10(%ebp),%eax
  800db6:	ff 75 f4             	pushl  -0xc(%ebp)
  800db9:	50                   	push   %eax
  800dba:	ff 75 0c             	pushl  0xc(%ebp)
  800dbd:	ff 75 08             	pushl  0x8(%ebp)
  800dc0:	e8 89 ff ff ff       	call   800d4e <vsnprintf>
  800dc5:	83 c4 10             	add    $0x10,%esp
  800dc8:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800dcb:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800dce:	c9                   	leave  
  800dcf:	c3                   	ret    

00800dd0 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800dd0:	55                   	push   %ebp
  800dd1:	89 e5                	mov    %esp,%ebp
  800dd3:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800dd6:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800ddd:	eb 06                	jmp    800de5 <strlen+0x15>
		n++;
  800ddf:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800de2:	ff 45 08             	incl   0x8(%ebp)
  800de5:	8b 45 08             	mov    0x8(%ebp),%eax
  800de8:	8a 00                	mov    (%eax),%al
  800dea:	84 c0                	test   %al,%al
  800dec:	75 f1                	jne    800ddf <strlen+0xf>
		n++;
	return n;
  800dee:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800df1:	c9                   	leave  
  800df2:	c3                   	ret    

00800df3 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800df3:	55                   	push   %ebp
  800df4:	89 e5                	mov    %esp,%ebp
  800df6:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800df9:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800e00:	eb 09                	jmp    800e0b <strnlen+0x18>
		n++;
  800e02:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800e05:	ff 45 08             	incl   0x8(%ebp)
  800e08:	ff 4d 0c             	decl   0xc(%ebp)
  800e0b:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e0f:	74 09                	je     800e1a <strnlen+0x27>
  800e11:	8b 45 08             	mov    0x8(%ebp),%eax
  800e14:	8a 00                	mov    (%eax),%al
  800e16:	84 c0                	test   %al,%al
  800e18:	75 e8                	jne    800e02 <strnlen+0xf>
		n++;
	return n;
  800e1a:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800e1d:	c9                   	leave  
  800e1e:	c3                   	ret    

00800e1f <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800e1f:	55                   	push   %ebp
  800e20:	89 e5                	mov    %esp,%ebp
  800e22:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800e25:	8b 45 08             	mov    0x8(%ebp),%eax
  800e28:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800e2b:	90                   	nop
  800e2c:	8b 45 08             	mov    0x8(%ebp),%eax
  800e2f:	8d 50 01             	lea    0x1(%eax),%edx
  800e32:	89 55 08             	mov    %edx,0x8(%ebp)
  800e35:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e38:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e3b:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800e3e:	8a 12                	mov    (%edx),%dl
  800e40:	88 10                	mov    %dl,(%eax)
  800e42:	8a 00                	mov    (%eax),%al
  800e44:	84 c0                	test   %al,%al
  800e46:	75 e4                	jne    800e2c <strcpy+0xd>
		/* do nothing */;
	return ret;
  800e48:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800e4b:	c9                   	leave  
  800e4c:	c3                   	ret    

00800e4d <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800e4d:	55                   	push   %ebp
  800e4e:	89 e5                	mov    %esp,%ebp
  800e50:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800e53:	8b 45 08             	mov    0x8(%ebp),%eax
  800e56:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800e59:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800e60:	eb 1f                	jmp    800e81 <strncpy+0x34>
		*dst++ = *src;
  800e62:	8b 45 08             	mov    0x8(%ebp),%eax
  800e65:	8d 50 01             	lea    0x1(%eax),%edx
  800e68:	89 55 08             	mov    %edx,0x8(%ebp)
  800e6b:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e6e:	8a 12                	mov    (%edx),%dl
  800e70:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800e72:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e75:	8a 00                	mov    (%eax),%al
  800e77:	84 c0                	test   %al,%al
  800e79:	74 03                	je     800e7e <strncpy+0x31>
			src++;
  800e7b:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800e7e:	ff 45 fc             	incl   -0x4(%ebp)
  800e81:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e84:	3b 45 10             	cmp    0x10(%ebp),%eax
  800e87:	72 d9                	jb     800e62 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800e89:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800e8c:	c9                   	leave  
  800e8d:	c3                   	ret    

00800e8e <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800e8e:	55                   	push   %ebp
  800e8f:	89 e5                	mov    %esp,%ebp
  800e91:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800e94:	8b 45 08             	mov    0x8(%ebp),%eax
  800e97:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800e9a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e9e:	74 30                	je     800ed0 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800ea0:	eb 16                	jmp    800eb8 <strlcpy+0x2a>
			*dst++ = *src++;
  800ea2:	8b 45 08             	mov    0x8(%ebp),%eax
  800ea5:	8d 50 01             	lea    0x1(%eax),%edx
  800ea8:	89 55 08             	mov    %edx,0x8(%ebp)
  800eab:	8b 55 0c             	mov    0xc(%ebp),%edx
  800eae:	8d 4a 01             	lea    0x1(%edx),%ecx
  800eb1:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800eb4:	8a 12                	mov    (%edx),%dl
  800eb6:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800eb8:	ff 4d 10             	decl   0x10(%ebp)
  800ebb:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ebf:	74 09                	je     800eca <strlcpy+0x3c>
  800ec1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ec4:	8a 00                	mov    (%eax),%al
  800ec6:	84 c0                	test   %al,%al
  800ec8:	75 d8                	jne    800ea2 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800eca:	8b 45 08             	mov    0x8(%ebp),%eax
  800ecd:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800ed0:	8b 55 08             	mov    0x8(%ebp),%edx
  800ed3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800ed6:	29 c2                	sub    %eax,%edx
  800ed8:	89 d0                	mov    %edx,%eax
}
  800eda:	c9                   	leave  
  800edb:	c3                   	ret    

00800edc <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800edc:	55                   	push   %ebp
  800edd:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800edf:	eb 06                	jmp    800ee7 <strcmp+0xb>
		p++, q++;
  800ee1:	ff 45 08             	incl   0x8(%ebp)
  800ee4:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800ee7:	8b 45 08             	mov    0x8(%ebp),%eax
  800eea:	8a 00                	mov    (%eax),%al
  800eec:	84 c0                	test   %al,%al
  800eee:	74 0e                	je     800efe <strcmp+0x22>
  800ef0:	8b 45 08             	mov    0x8(%ebp),%eax
  800ef3:	8a 10                	mov    (%eax),%dl
  800ef5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ef8:	8a 00                	mov    (%eax),%al
  800efa:	38 c2                	cmp    %al,%dl
  800efc:	74 e3                	je     800ee1 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800efe:	8b 45 08             	mov    0x8(%ebp),%eax
  800f01:	8a 00                	mov    (%eax),%al
  800f03:	0f b6 d0             	movzbl %al,%edx
  800f06:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f09:	8a 00                	mov    (%eax),%al
  800f0b:	0f b6 c0             	movzbl %al,%eax
  800f0e:	29 c2                	sub    %eax,%edx
  800f10:	89 d0                	mov    %edx,%eax
}
  800f12:	5d                   	pop    %ebp
  800f13:	c3                   	ret    

00800f14 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800f14:	55                   	push   %ebp
  800f15:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800f17:	eb 09                	jmp    800f22 <strncmp+0xe>
		n--, p++, q++;
  800f19:	ff 4d 10             	decl   0x10(%ebp)
  800f1c:	ff 45 08             	incl   0x8(%ebp)
  800f1f:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800f22:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f26:	74 17                	je     800f3f <strncmp+0x2b>
  800f28:	8b 45 08             	mov    0x8(%ebp),%eax
  800f2b:	8a 00                	mov    (%eax),%al
  800f2d:	84 c0                	test   %al,%al
  800f2f:	74 0e                	je     800f3f <strncmp+0x2b>
  800f31:	8b 45 08             	mov    0x8(%ebp),%eax
  800f34:	8a 10                	mov    (%eax),%dl
  800f36:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f39:	8a 00                	mov    (%eax),%al
  800f3b:	38 c2                	cmp    %al,%dl
  800f3d:	74 da                	je     800f19 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800f3f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f43:	75 07                	jne    800f4c <strncmp+0x38>
		return 0;
  800f45:	b8 00 00 00 00       	mov    $0x0,%eax
  800f4a:	eb 14                	jmp    800f60 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800f4c:	8b 45 08             	mov    0x8(%ebp),%eax
  800f4f:	8a 00                	mov    (%eax),%al
  800f51:	0f b6 d0             	movzbl %al,%edx
  800f54:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f57:	8a 00                	mov    (%eax),%al
  800f59:	0f b6 c0             	movzbl %al,%eax
  800f5c:	29 c2                	sub    %eax,%edx
  800f5e:	89 d0                	mov    %edx,%eax
}
  800f60:	5d                   	pop    %ebp
  800f61:	c3                   	ret    

00800f62 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800f62:	55                   	push   %ebp
  800f63:	89 e5                	mov    %esp,%ebp
  800f65:	83 ec 04             	sub    $0x4,%esp
  800f68:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f6b:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800f6e:	eb 12                	jmp    800f82 <strchr+0x20>
		if (*s == c)
  800f70:	8b 45 08             	mov    0x8(%ebp),%eax
  800f73:	8a 00                	mov    (%eax),%al
  800f75:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800f78:	75 05                	jne    800f7f <strchr+0x1d>
			return (char *) s;
  800f7a:	8b 45 08             	mov    0x8(%ebp),%eax
  800f7d:	eb 11                	jmp    800f90 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800f7f:	ff 45 08             	incl   0x8(%ebp)
  800f82:	8b 45 08             	mov    0x8(%ebp),%eax
  800f85:	8a 00                	mov    (%eax),%al
  800f87:	84 c0                	test   %al,%al
  800f89:	75 e5                	jne    800f70 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800f8b:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800f90:	c9                   	leave  
  800f91:	c3                   	ret    

00800f92 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800f92:	55                   	push   %ebp
  800f93:	89 e5                	mov    %esp,%ebp
  800f95:	83 ec 04             	sub    $0x4,%esp
  800f98:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f9b:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800f9e:	eb 0d                	jmp    800fad <strfind+0x1b>
		if (*s == c)
  800fa0:	8b 45 08             	mov    0x8(%ebp),%eax
  800fa3:	8a 00                	mov    (%eax),%al
  800fa5:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800fa8:	74 0e                	je     800fb8 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800faa:	ff 45 08             	incl   0x8(%ebp)
  800fad:	8b 45 08             	mov    0x8(%ebp),%eax
  800fb0:	8a 00                	mov    (%eax),%al
  800fb2:	84 c0                	test   %al,%al
  800fb4:	75 ea                	jne    800fa0 <strfind+0xe>
  800fb6:	eb 01                	jmp    800fb9 <strfind+0x27>
		if (*s == c)
			break;
  800fb8:	90                   	nop
	return (char *) s;
  800fb9:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800fbc:	c9                   	leave  
  800fbd:	c3                   	ret    

00800fbe <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800fbe:	55                   	push   %ebp
  800fbf:	89 e5                	mov    %esp,%ebp
  800fc1:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800fc4:	8b 45 08             	mov    0x8(%ebp),%eax
  800fc7:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800fca:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800fce:	76 63                	jbe    801033 <memset+0x75>
		uint64 data_block = c;
  800fd0:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fd3:	99                   	cltd   
  800fd4:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800fd7:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800fda:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fdd:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fe0:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800fe4:	c1 e0 08             	shl    $0x8,%eax
  800fe7:	09 45 f0             	or     %eax,-0x10(%ebp)
  800fea:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800fed:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ff0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800ff3:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800ff7:	c1 e0 10             	shl    $0x10,%eax
  800ffa:	09 45 f0             	or     %eax,-0x10(%ebp)
  800ffd:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  801000:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801003:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801006:	89 c2                	mov    %eax,%edx
  801008:	b8 00 00 00 00       	mov    $0x0,%eax
  80100d:	09 45 f0             	or     %eax,-0x10(%ebp)
  801010:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  801013:	eb 18                	jmp    80102d <memset+0x6f>
			*p64++ = data_block, n -= 8;
  801015:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801018:	8d 41 08             	lea    0x8(%ecx),%eax
  80101b:	89 45 fc             	mov    %eax,-0x4(%ebp)
  80101e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801021:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801024:	89 01                	mov    %eax,(%ecx)
  801026:	89 51 04             	mov    %edx,0x4(%ecx)
  801029:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  80102d:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801031:	77 e2                	ja     801015 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  801033:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801037:	74 23                	je     80105c <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  801039:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80103c:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  80103f:	eb 0e                	jmp    80104f <memset+0x91>
			*p8++ = (uint8)c;
  801041:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801044:	8d 50 01             	lea    0x1(%eax),%edx
  801047:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80104a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80104d:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  80104f:	8b 45 10             	mov    0x10(%ebp),%eax
  801052:	8d 50 ff             	lea    -0x1(%eax),%edx
  801055:	89 55 10             	mov    %edx,0x10(%ebp)
  801058:	85 c0                	test   %eax,%eax
  80105a:	75 e5                	jne    801041 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  80105c:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80105f:	c9                   	leave  
  801060:	c3                   	ret    

00801061 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  801061:	55                   	push   %ebp
  801062:	89 e5                	mov    %esp,%ebp
  801064:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  801067:	8b 45 0c             	mov    0xc(%ebp),%eax
  80106a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  80106d:	8b 45 08             	mov    0x8(%ebp),%eax
  801070:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  801073:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801077:	76 24                	jbe    80109d <memcpy+0x3c>
		while(n >= 8){
  801079:	eb 1c                	jmp    801097 <memcpy+0x36>
			*d64 = *s64;
  80107b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80107e:	8b 50 04             	mov    0x4(%eax),%edx
  801081:	8b 00                	mov    (%eax),%eax
  801083:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801086:	89 01                	mov    %eax,(%ecx)
  801088:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  80108b:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  80108f:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  801093:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  801097:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80109b:	77 de                	ja     80107b <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  80109d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8010a1:	74 31                	je     8010d4 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  8010a3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010a6:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  8010a9:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010ac:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  8010af:	eb 16                	jmp    8010c7 <memcpy+0x66>
			*d8++ = *s8++;
  8010b1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010b4:	8d 50 01             	lea    0x1(%eax),%edx
  8010b7:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8010ba:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010bd:	8d 4a 01             	lea    0x1(%edx),%ecx
  8010c0:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  8010c3:	8a 12                	mov    (%edx),%dl
  8010c5:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  8010c7:	8b 45 10             	mov    0x10(%ebp),%eax
  8010ca:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010cd:	89 55 10             	mov    %edx,0x10(%ebp)
  8010d0:	85 c0                	test   %eax,%eax
  8010d2:	75 dd                	jne    8010b1 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  8010d4:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8010d7:	c9                   	leave  
  8010d8:	c3                   	ret    

008010d9 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  8010d9:	55                   	push   %ebp
  8010da:	89 e5                	mov    %esp,%ebp
  8010dc:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  8010df:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010e2:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  8010e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8010e8:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  8010eb:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010ee:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8010f1:	73 50                	jae    801143 <memmove+0x6a>
  8010f3:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8010f6:	8b 45 10             	mov    0x10(%ebp),%eax
  8010f9:	01 d0                	add    %edx,%eax
  8010fb:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8010fe:	76 43                	jbe    801143 <memmove+0x6a>
		s += n;
  801100:	8b 45 10             	mov    0x10(%ebp),%eax
  801103:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801106:	8b 45 10             	mov    0x10(%ebp),%eax
  801109:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  80110c:	eb 10                	jmp    80111e <memmove+0x45>
			*--d = *--s;
  80110e:	ff 4d f8             	decl   -0x8(%ebp)
  801111:	ff 4d fc             	decl   -0x4(%ebp)
  801114:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801117:	8a 10                	mov    (%eax),%dl
  801119:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80111c:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  80111e:	8b 45 10             	mov    0x10(%ebp),%eax
  801121:	8d 50 ff             	lea    -0x1(%eax),%edx
  801124:	89 55 10             	mov    %edx,0x10(%ebp)
  801127:	85 c0                	test   %eax,%eax
  801129:	75 e3                	jne    80110e <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  80112b:	eb 23                	jmp    801150 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  80112d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801130:	8d 50 01             	lea    0x1(%eax),%edx
  801133:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801136:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801139:	8d 4a 01             	lea    0x1(%edx),%ecx
  80113c:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  80113f:	8a 12                	mov    (%edx),%dl
  801141:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  801143:	8b 45 10             	mov    0x10(%ebp),%eax
  801146:	8d 50 ff             	lea    -0x1(%eax),%edx
  801149:	89 55 10             	mov    %edx,0x10(%ebp)
  80114c:	85 c0                	test   %eax,%eax
  80114e:	75 dd                	jne    80112d <memmove+0x54>
			*d++ = *s++;

	return dst;
  801150:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801153:	c9                   	leave  
  801154:	c3                   	ret    

00801155 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801155:	55                   	push   %ebp
  801156:	89 e5                	mov    %esp,%ebp
  801158:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  80115b:	8b 45 08             	mov    0x8(%ebp),%eax
  80115e:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  801161:	8b 45 0c             	mov    0xc(%ebp),%eax
  801164:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  801167:	eb 2a                	jmp    801193 <memcmp+0x3e>
		if (*s1 != *s2)
  801169:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80116c:	8a 10                	mov    (%eax),%dl
  80116e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801171:	8a 00                	mov    (%eax),%al
  801173:	38 c2                	cmp    %al,%dl
  801175:	74 16                	je     80118d <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  801177:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80117a:	8a 00                	mov    (%eax),%al
  80117c:	0f b6 d0             	movzbl %al,%edx
  80117f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801182:	8a 00                	mov    (%eax),%al
  801184:	0f b6 c0             	movzbl %al,%eax
  801187:	29 c2                	sub    %eax,%edx
  801189:	89 d0                	mov    %edx,%eax
  80118b:	eb 18                	jmp    8011a5 <memcmp+0x50>
		s1++, s2++;
  80118d:	ff 45 fc             	incl   -0x4(%ebp)
  801190:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801193:	8b 45 10             	mov    0x10(%ebp),%eax
  801196:	8d 50 ff             	lea    -0x1(%eax),%edx
  801199:	89 55 10             	mov    %edx,0x10(%ebp)
  80119c:	85 c0                	test   %eax,%eax
  80119e:	75 c9                	jne    801169 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  8011a0:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8011a5:	c9                   	leave  
  8011a6:	c3                   	ret    

008011a7 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  8011a7:	55                   	push   %ebp
  8011a8:	89 e5                	mov    %esp,%ebp
  8011aa:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  8011ad:	8b 55 08             	mov    0x8(%ebp),%edx
  8011b0:	8b 45 10             	mov    0x10(%ebp),%eax
  8011b3:	01 d0                	add    %edx,%eax
  8011b5:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  8011b8:	eb 15                	jmp    8011cf <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  8011ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8011bd:	8a 00                	mov    (%eax),%al
  8011bf:	0f b6 d0             	movzbl %al,%edx
  8011c2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011c5:	0f b6 c0             	movzbl %al,%eax
  8011c8:	39 c2                	cmp    %eax,%edx
  8011ca:	74 0d                	je     8011d9 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  8011cc:	ff 45 08             	incl   0x8(%ebp)
  8011cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8011d2:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8011d5:	72 e3                	jb     8011ba <memfind+0x13>
  8011d7:	eb 01                	jmp    8011da <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  8011d9:	90                   	nop
	return (void *) s;
  8011da:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8011dd:	c9                   	leave  
  8011de:	c3                   	ret    

008011df <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  8011df:	55                   	push   %ebp
  8011e0:	89 e5                	mov    %esp,%ebp
  8011e2:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  8011e5:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  8011ec:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8011f3:	eb 03                	jmp    8011f8 <strtol+0x19>
		s++;
  8011f5:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8011f8:	8b 45 08             	mov    0x8(%ebp),%eax
  8011fb:	8a 00                	mov    (%eax),%al
  8011fd:	3c 20                	cmp    $0x20,%al
  8011ff:	74 f4                	je     8011f5 <strtol+0x16>
  801201:	8b 45 08             	mov    0x8(%ebp),%eax
  801204:	8a 00                	mov    (%eax),%al
  801206:	3c 09                	cmp    $0x9,%al
  801208:	74 eb                	je     8011f5 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  80120a:	8b 45 08             	mov    0x8(%ebp),%eax
  80120d:	8a 00                	mov    (%eax),%al
  80120f:	3c 2b                	cmp    $0x2b,%al
  801211:	75 05                	jne    801218 <strtol+0x39>
		s++;
  801213:	ff 45 08             	incl   0x8(%ebp)
  801216:	eb 13                	jmp    80122b <strtol+0x4c>
	else if (*s == '-')
  801218:	8b 45 08             	mov    0x8(%ebp),%eax
  80121b:	8a 00                	mov    (%eax),%al
  80121d:	3c 2d                	cmp    $0x2d,%al
  80121f:	75 0a                	jne    80122b <strtol+0x4c>
		s++, neg = 1;
  801221:	ff 45 08             	incl   0x8(%ebp)
  801224:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  80122b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80122f:	74 06                	je     801237 <strtol+0x58>
  801231:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801235:	75 20                	jne    801257 <strtol+0x78>
  801237:	8b 45 08             	mov    0x8(%ebp),%eax
  80123a:	8a 00                	mov    (%eax),%al
  80123c:	3c 30                	cmp    $0x30,%al
  80123e:	75 17                	jne    801257 <strtol+0x78>
  801240:	8b 45 08             	mov    0x8(%ebp),%eax
  801243:	40                   	inc    %eax
  801244:	8a 00                	mov    (%eax),%al
  801246:	3c 78                	cmp    $0x78,%al
  801248:	75 0d                	jne    801257 <strtol+0x78>
		s += 2, base = 16;
  80124a:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  80124e:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801255:	eb 28                	jmp    80127f <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801257:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80125b:	75 15                	jne    801272 <strtol+0x93>
  80125d:	8b 45 08             	mov    0x8(%ebp),%eax
  801260:	8a 00                	mov    (%eax),%al
  801262:	3c 30                	cmp    $0x30,%al
  801264:	75 0c                	jne    801272 <strtol+0x93>
		s++, base = 8;
  801266:	ff 45 08             	incl   0x8(%ebp)
  801269:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801270:	eb 0d                	jmp    80127f <strtol+0xa0>
	else if (base == 0)
  801272:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801276:	75 07                	jne    80127f <strtol+0xa0>
		base = 10;
  801278:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  80127f:	8b 45 08             	mov    0x8(%ebp),%eax
  801282:	8a 00                	mov    (%eax),%al
  801284:	3c 2f                	cmp    $0x2f,%al
  801286:	7e 19                	jle    8012a1 <strtol+0xc2>
  801288:	8b 45 08             	mov    0x8(%ebp),%eax
  80128b:	8a 00                	mov    (%eax),%al
  80128d:	3c 39                	cmp    $0x39,%al
  80128f:	7f 10                	jg     8012a1 <strtol+0xc2>
			dig = *s - '0';
  801291:	8b 45 08             	mov    0x8(%ebp),%eax
  801294:	8a 00                	mov    (%eax),%al
  801296:	0f be c0             	movsbl %al,%eax
  801299:	83 e8 30             	sub    $0x30,%eax
  80129c:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80129f:	eb 42                	jmp    8012e3 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  8012a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8012a4:	8a 00                	mov    (%eax),%al
  8012a6:	3c 60                	cmp    $0x60,%al
  8012a8:	7e 19                	jle    8012c3 <strtol+0xe4>
  8012aa:	8b 45 08             	mov    0x8(%ebp),%eax
  8012ad:	8a 00                	mov    (%eax),%al
  8012af:	3c 7a                	cmp    $0x7a,%al
  8012b1:	7f 10                	jg     8012c3 <strtol+0xe4>
			dig = *s - 'a' + 10;
  8012b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8012b6:	8a 00                	mov    (%eax),%al
  8012b8:	0f be c0             	movsbl %al,%eax
  8012bb:	83 e8 57             	sub    $0x57,%eax
  8012be:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8012c1:	eb 20                	jmp    8012e3 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  8012c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8012c6:	8a 00                	mov    (%eax),%al
  8012c8:	3c 40                	cmp    $0x40,%al
  8012ca:	7e 39                	jle    801305 <strtol+0x126>
  8012cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8012cf:	8a 00                	mov    (%eax),%al
  8012d1:	3c 5a                	cmp    $0x5a,%al
  8012d3:	7f 30                	jg     801305 <strtol+0x126>
			dig = *s - 'A' + 10;
  8012d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8012d8:	8a 00                	mov    (%eax),%al
  8012da:	0f be c0             	movsbl %al,%eax
  8012dd:	83 e8 37             	sub    $0x37,%eax
  8012e0:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  8012e3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8012e6:	3b 45 10             	cmp    0x10(%ebp),%eax
  8012e9:	7d 19                	jge    801304 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  8012eb:	ff 45 08             	incl   0x8(%ebp)
  8012ee:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012f1:	0f af 45 10          	imul   0x10(%ebp),%eax
  8012f5:	89 c2                	mov    %eax,%edx
  8012f7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8012fa:	01 d0                	add    %edx,%eax
  8012fc:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  8012ff:	e9 7b ff ff ff       	jmp    80127f <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801304:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801305:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801309:	74 08                	je     801313 <strtol+0x134>
		*endptr = (char *) s;
  80130b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80130e:	8b 55 08             	mov    0x8(%ebp),%edx
  801311:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801313:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801317:	74 07                	je     801320 <strtol+0x141>
  801319:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80131c:	f7 d8                	neg    %eax
  80131e:	eb 03                	jmp    801323 <strtol+0x144>
  801320:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801323:	c9                   	leave  
  801324:	c3                   	ret    

00801325 <ltostr>:

void
ltostr(long value, char *str)
{
  801325:	55                   	push   %ebp
  801326:	89 e5                	mov    %esp,%ebp
  801328:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  80132b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801332:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801339:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80133d:	79 13                	jns    801352 <ltostr+0x2d>
	{
		neg = 1;
  80133f:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801346:	8b 45 0c             	mov    0xc(%ebp),%eax
  801349:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  80134c:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  80134f:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801352:	8b 45 08             	mov    0x8(%ebp),%eax
  801355:	b9 0a 00 00 00       	mov    $0xa,%ecx
  80135a:	99                   	cltd   
  80135b:	f7 f9                	idiv   %ecx
  80135d:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801360:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801363:	8d 50 01             	lea    0x1(%eax),%edx
  801366:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801369:	89 c2                	mov    %eax,%edx
  80136b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80136e:	01 d0                	add    %edx,%eax
  801370:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801373:	83 c2 30             	add    $0x30,%edx
  801376:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801378:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80137b:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801380:	f7 e9                	imul   %ecx
  801382:	c1 fa 02             	sar    $0x2,%edx
  801385:	89 c8                	mov    %ecx,%eax
  801387:	c1 f8 1f             	sar    $0x1f,%eax
  80138a:	29 c2                	sub    %eax,%edx
  80138c:	89 d0                	mov    %edx,%eax
  80138e:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801391:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801395:	75 bb                	jne    801352 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801397:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  80139e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8013a1:	48                   	dec    %eax
  8013a2:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  8013a5:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8013a9:	74 3d                	je     8013e8 <ltostr+0xc3>
		start = 1 ;
  8013ab:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8013b2:	eb 34                	jmp    8013e8 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8013b4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8013b7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013ba:	01 d0                	add    %edx,%eax
  8013bc:	8a 00                	mov    (%eax),%al
  8013be:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8013c1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8013c4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013c7:	01 c2                	add    %eax,%edx
  8013c9:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8013cc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013cf:	01 c8                	add    %ecx,%eax
  8013d1:	8a 00                	mov    (%eax),%al
  8013d3:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  8013d5:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8013d8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013db:	01 c2                	add    %eax,%edx
  8013dd:	8a 45 eb             	mov    -0x15(%ebp),%al
  8013e0:	88 02                	mov    %al,(%edx)
		start++ ;
  8013e2:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8013e5:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8013e8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8013eb:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8013ee:	7c c4                	jl     8013b4 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  8013f0:	8b 55 f8             	mov    -0x8(%ebp),%edx
  8013f3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013f6:	01 d0                	add    %edx,%eax
  8013f8:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  8013fb:	90                   	nop
  8013fc:	c9                   	leave  
  8013fd:	c3                   	ret    

008013fe <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  8013fe:	55                   	push   %ebp
  8013ff:	89 e5                	mov    %esp,%ebp
  801401:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801404:	ff 75 08             	pushl  0x8(%ebp)
  801407:	e8 c4 f9 ff ff       	call   800dd0 <strlen>
  80140c:	83 c4 04             	add    $0x4,%esp
  80140f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801412:	ff 75 0c             	pushl  0xc(%ebp)
  801415:	e8 b6 f9 ff ff       	call   800dd0 <strlen>
  80141a:	83 c4 04             	add    $0x4,%esp
  80141d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801420:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801427:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80142e:	eb 17                	jmp    801447 <strcconcat+0x49>
		final[s] = str1[s] ;
  801430:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801433:	8b 45 10             	mov    0x10(%ebp),%eax
  801436:	01 c2                	add    %eax,%edx
  801438:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80143b:	8b 45 08             	mov    0x8(%ebp),%eax
  80143e:	01 c8                	add    %ecx,%eax
  801440:	8a 00                	mov    (%eax),%al
  801442:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801444:	ff 45 fc             	incl   -0x4(%ebp)
  801447:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80144a:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80144d:	7c e1                	jl     801430 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  80144f:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801456:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  80145d:	eb 1f                	jmp    80147e <strcconcat+0x80>
		final[s++] = str2[i] ;
  80145f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801462:	8d 50 01             	lea    0x1(%eax),%edx
  801465:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801468:	89 c2                	mov    %eax,%edx
  80146a:	8b 45 10             	mov    0x10(%ebp),%eax
  80146d:	01 c2                	add    %eax,%edx
  80146f:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801472:	8b 45 0c             	mov    0xc(%ebp),%eax
  801475:	01 c8                	add    %ecx,%eax
  801477:	8a 00                	mov    (%eax),%al
  801479:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  80147b:	ff 45 f8             	incl   -0x8(%ebp)
  80147e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801481:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801484:	7c d9                	jl     80145f <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801486:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801489:	8b 45 10             	mov    0x10(%ebp),%eax
  80148c:	01 d0                	add    %edx,%eax
  80148e:	c6 00 00             	movb   $0x0,(%eax)
}
  801491:	90                   	nop
  801492:	c9                   	leave  
  801493:	c3                   	ret    

00801494 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801494:	55                   	push   %ebp
  801495:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801497:	8b 45 14             	mov    0x14(%ebp),%eax
  80149a:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  8014a0:	8b 45 14             	mov    0x14(%ebp),%eax
  8014a3:	8b 00                	mov    (%eax),%eax
  8014a5:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8014ac:	8b 45 10             	mov    0x10(%ebp),%eax
  8014af:	01 d0                	add    %edx,%eax
  8014b1:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8014b7:	eb 0c                	jmp    8014c5 <strsplit+0x31>
			*string++ = 0;
  8014b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8014bc:	8d 50 01             	lea    0x1(%eax),%edx
  8014bf:	89 55 08             	mov    %edx,0x8(%ebp)
  8014c2:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8014c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8014c8:	8a 00                	mov    (%eax),%al
  8014ca:	84 c0                	test   %al,%al
  8014cc:	74 18                	je     8014e6 <strsplit+0x52>
  8014ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8014d1:	8a 00                	mov    (%eax),%al
  8014d3:	0f be c0             	movsbl %al,%eax
  8014d6:	50                   	push   %eax
  8014d7:	ff 75 0c             	pushl  0xc(%ebp)
  8014da:	e8 83 fa ff ff       	call   800f62 <strchr>
  8014df:	83 c4 08             	add    $0x8,%esp
  8014e2:	85 c0                	test   %eax,%eax
  8014e4:	75 d3                	jne    8014b9 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  8014e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8014e9:	8a 00                	mov    (%eax),%al
  8014eb:	84 c0                	test   %al,%al
  8014ed:	74 5a                	je     801549 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  8014ef:	8b 45 14             	mov    0x14(%ebp),%eax
  8014f2:	8b 00                	mov    (%eax),%eax
  8014f4:	83 f8 0f             	cmp    $0xf,%eax
  8014f7:	75 07                	jne    801500 <strsplit+0x6c>
		{
			return 0;
  8014f9:	b8 00 00 00 00       	mov    $0x0,%eax
  8014fe:	eb 66                	jmp    801566 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801500:	8b 45 14             	mov    0x14(%ebp),%eax
  801503:	8b 00                	mov    (%eax),%eax
  801505:	8d 48 01             	lea    0x1(%eax),%ecx
  801508:	8b 55 14             	mov    0x14(%ebp),%edx
  80150b:	89 0a                	mov    %ecx,(%edx)
  80150d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801514:	8b 45 10             	mov    0x10(%ebp),%eax
  801517:	01 c2                	add    %eax,%edx
  801519:	8b 45 08             	mov    0x8(%ebp),%eax
  80151c:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  80151e:	eb 03                	jmp    801523 <strsplit+0x8f>
			string++;
  801520:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801523:	8b 45 08             	mov    0x8(%ebp),%eax
  801526:	8a 00                	mov    (%eax),%al
  801528:	84 c0                	test   %al,%al
  80152a:	74 8b                	je     8014b7 <strsplit+0x23>
  80152c:	8b 45 08             	mov    0x8(%ebp),%eax
  80152f:	8a 00                	mov    (%eax),%al
  801531:	0f be c0             	movsbl %al,%eax
  801534:	50                   	push   %eax
  801535:	ff 75 0c             	pushl  0xc(%ebp)
  801538:	e8 25 fa ff ff       	call   800f62 <strchr>
  80153d:	83 c4 08             	add    $0x8,%esp
  801540:	85 c0                	test   %eax,%eax
  801542:	74 dc                	je     801520 <strsplit+0x8c>
			string++;
	}
  801544:	e9 6e ff ff ff       	jmp    8014b7 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801549:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  80154a:	8b 45 14             	mov    0x14(%ebp),%eax
  80154d:	8b 00                	mov    (%eax),%eax
  80154f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801556:	8b 45 10             	mov    0x10(%ebp),%eax
  801559:	01 d0                	add    %edx,%eax
  80155b:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801561:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801566:	c9                   	leave  
  801567:	c3                   	ret    

00801568 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801568:	55                   	push   %ebp
  801569:	89 e5                	mov    %esp,%ebp
  80156b:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  80156e:	8b 45 08             	mov    0x8(%ebp),%eax
  801571:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801574:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80157b:	eb 4a                	jmp    8015c7 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  80157d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801580:	8b 45 08             	mov    0x8(%ebp),%eax
  801583:	01 c2                	add    %eax,%edx
  801585:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801588:	8b 45 0c             	mov    0xc(%ebp),%eax
  80158b:	01 c8                	add    %ecx,%eax
  80158d:	8a 00                	mov    (%eax),%al
  80158f:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801591:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801594:	8b 45 0c             	mov    0xc(%ebp),%eax
  801597:	01 d0                	add    %edx,%eax
  801599:	8a 00                	mov    (%eax),%al
  80159b:	3c 40                	cmp    $0x40,%al
  80159d:	7e 25                	jle    8015c4 <str2lower+0x5c>
  80159f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8015a2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015a5:	01 d0                	add    %edx,%eax
  8015a7:	8a 00                	mov    (%eax),%al
  8015a9:	3c 5a                	cmp    $0x5a,%al
  8015ab:	7f 17                	jg     8015c4 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8015ad:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8015b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8015b3:	01 d0                	add    %edx,%eax
  8015b5:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8015b8:	8b 55 08             	mov    0x8(%ebp),%edx
  8015bb:	01 ca                	add    %ecx,%edx
  8015bd:	8a 12                	mov    (%edx),%dl
  8015bf:	83 c2 20             	add    $0x20,%edx
  8015c2:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8015c4:	ff 45 fc             	incl   -0x4(%ebp)
  8015c7:	ff 75 0c             	pushl  0xc(%ebp)
  8015ca:	e8 01 f8 ff ff       	call   800dd0 <strlen>
  8015cf:	83 c4 04             	add    $0x4,%esp
  8015d2:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8015d5:	7f a6                	jg     80157d <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  8015d7:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8015da:	c9                   	leave  
  8015db:	c3                   	ret    

008015dc <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  8015dc:	55                   	push   %ebp
  8015dd:	89 e5                	mov    %esp,%ebp
  8015df:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  8015e2:	a1 10 40 80 00       	mov    0x804010,%eax
  8015e7:	85 c0                	test   %eax,%eax
  8015e9:	74 2d                	je     801618 <uheap_init+0x3c>
	{
		buddy_init();
  8015eb:	e8 38 0d 00 00       	call   802328 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  8015f0:	e8 e2 0b 00 00       	call   8021d7 <sys_get_uheap_strategy>
  8015f5:	a3 48 40 80 00       	mov    %eax,0x804048
		uheapPageAllocStart = USER_HEAP_START;
  8015fa:	c7 05 20 41 80 00 00 	movl   $0x80000000,0x804120
  801601:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801604:	c7 05 4c 40 80 00 00 	movl   $0x80000000,0x80404c
  80160b:	00 00 80 
		__firstTimeFlag = 0;
  80160e:	c7 05 10 40 80 00 00 	movl   $0x0,0x804010
  801615:	00 00 00 
	}
}
  801618:	90                   	nop
  801619:	c9                   	leave  
  80161a:	c3                   	ret    

0080161b <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  80161b:	55                   	push   %ebp
  80161c:	89 e5                	mov    %esp,%ebp
  80161e:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  801621:	8b 45 08             	mov    0x8(%ebp),%eax
  801624:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  801627:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80162a:	05 00 00 00 80       	add    $0x80000000,%eax
  80162f:	c1 e8 0c             	shr    $0xc,%eax
  801632:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  801635:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801638:	c9                   	leave  
  801639:	c3                   	ret    

0080163a <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  80163a:	55                   	push   %ebp
  80163b:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  80163d:	8b 45 08             	mov    0x8(%ebp),%eax
  801640:	05 00 00 08 00       	add    $0x80000,%eax
  801645:	c1 e0 0c             	shl    $0xc,%eax
}
  801648:	5d                   	pop    %ebp
  801649:	c3                   	ret    

0080164a <uremgap>:

void uremgap(uint32 curgap)
{
  80164a:	55                   	push   %ebp
  80164b:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  80164d:	8b 45 08             	mov    0x8(%ebp),%eax
  801650:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801657:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  80165c:	74 1d                	je     80167b <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  80165e:	8b 45 08             	mov    0x8(%ebp),%eax
  801661:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801668:	8b 55 08             	mov    0x8(%ebp),%edx
  80166b:	8b 14 95 80 41 90 00 	mov    0x904180(,%edx,4),%edx
  801672:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)
  801679:	eb 0f                	jmp    80168a <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  80167b:	8b 45 08             	mov    0x8(%ebp),%eax
  80167e:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801685:	a3 0c 40 80 00       	mov    %eax,0x80400c

    if (uprev[curgap] != UMAXXING)
  80168a:	8b 45 08             	mov    0x8(%ebp),%eax
  80168d:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801694:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801699:	74 1d                	je     8016b8 <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  80169b:	8b 45 08             	mov    0x8(%ebp),%eax
  80169e:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  8016a5:	8b 55 08             	mov    0x8(%ebp),%edx
  8016a8:	8b 14 95 60 41 88 00 	mov    0x884160(,%edx,4),%edx
  8016af:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
  8016b6:	eb 0f                	jmp    8016c7 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  8016b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8016bb:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  8016c2:	a3 08 40 80 00       	mov    %eax,0x804008

    unext[curgap] = UMAXXING;
  8016c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8016ca:	c7 04 85 60 41 88 00 	movl   $0xa0000000,0x884160(,%eax,4)
  8016d1:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  8016d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8016d8:	c7 04 85 80 41 90 00 	movl   $0xa0000000,0x904180(,%eax,4)
  8016df:	00 00 00 a0 
}
  8016e3:	90                   	nop
  8016e4:	5d                   	pop    %ebp
  8016e5:	c3                   	ret    

008016e6 <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  8016e6:	55                   	push   %ebp
  8016e7:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  8016e9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016ec:	8b 55 08             	mov    0x8(%ebp),%edx
  8016ef:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)

    if (idxafter == UMAXXING)
  8016f6:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  8016fd:	75 1a                	jne    801719 <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  8016ff:	8b 15 08 40 80 00    	mov    0x804008,%edx
  801705:	8b 45 0c             	mov    0xc(%ebp),%eax
  801708:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
        UFirstGap = curgap;
  80170f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801712:	a3 08 40 80 00       	mov    %eax,0x804008
  801717:	eb 21                	jmp    80173a <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  801719:	8b 45 08             	mov    0x8(%ebp),%eax
  80171c:	8b 14 85 60 41 88 00 	mov    0x884160(,%eax,4),%edx
  801723:	8b 45 0c             	mov    0xc(%ebp),%eax
  801726:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
        unext[idxafter] = curgap;
  80172d:	8b 45 08             	mov    0x8(%ebp),%eax
  801730:	8b 55 0c             	mov    0xc(%ebp),%edx
  801733:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  80173a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80173d:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801744:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801749:	74 16                	je     801761 <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  80174b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80174e:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801755:	8b 55 0c             	mov    0xc(%ebp),%edx
  801758:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)
    else
        ULastGap = curgap;
}
  80175f:	eb 08                	jmp    801769 <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  801761:	8b 45 0c             	mov    0xc(%ebp),%eax
  801764:	a3 0c 40 80 00       	mov    %eax,0x80400c
}
  801769:	90                   	nop
  80176a:	5d                   	pop    %ebp
  80176b:	c3                   	ret    

0080176c <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  80176c:	55                   	push   %ebp
  80176d:	89 e5                	mov    %esp,%ebp
  80176f:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  801772:	83 ec 0c             	sub    $0xc,%esp
  801775:	68 00 10 00 00       	push   $0x1000
  80177a:	e8 6a 00 00 00       	call   8017e9 <malloc>
  80177f:	83 c4 10             	add    $0x10,%esp
  801782:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  801785:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801789:	75 07                	jne    801792 <create_buddy_space+0x26>
  80178b:	b8 00 00 00 00       	mov    $0x0,%eax
  801790:	eb 22                	jmp    8017b4 <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  801792:	83 ec 0c             	sub    $0xc,%esp
  801795:	ff 75 f4             	pushl  -0xc(%ebp)
  801798:	e8 7e fe ff ff       	call   80161b <ugetindex>
  80179d:	83 c4 10             	add    $0x10,%esp
  8017a0:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  8017a3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8017a6:	c7 04 85 a0 41 98 00 	movl   $0x1,0x9841a0(,%eax,4)
  8017ad:	01 00 00 00 
	return va;
  8017b1:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8017b4:	c9                   	leave  
  8017b5:	c3                   	ret    

008017b6 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  8017b6:	55                   	push   %ebp
  8017b7:	89 e5                	mov    %esp,%ebp
  8017b9:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  8017bc:	ff 75 08             	pushl  0x8(%ebp)
  8017bf:	e8 57 fe ff ff       	call   80161b <ugetindex>
  8017c4:	83 c4 04             	add    $0x4,%esp
  8017c7:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  8017ca:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8017cd:	c7 04 85 a0 41 98 00 	movl   $0x0,0x9841a0(,%eax,4)
  8017d4:	00 00 00 00 
	free(va);
  8017d8:	83 ec 0c             	sub    $0xc,%esp
  8017db:	ff 75 08             	pushl  0x8(%ebp)
  8017de:	e8 4c 02 00 00       	call   801a2f <free>
  8017e3:	83 c4 10             	add    $0x10,%esp
}
  8017e6:	90                   	nop
  8017e7:	c9                   	leave  
  8017e8:	c3                   	ret    

008017e9 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  8017e9:	55                   	push   %ebp
  8017ea:	89 e5                	mov    %esp,%ebp
  8017ec:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8017ef:	e8 e8 fd ff ff       	call   8015dc <uheap_init>
	if (size == 0) return NULL ;
  8017f4:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8017f8:	75 0a                	jne    801804 <malloc+0x1b>
  8017fa:	b8 00 00 00 00       	mov    $0x0,%eax
  8017ff:	e9 29 02 00 00       	jmp    801a2d <malloc+0x244>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  801804:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  80180b:	77 13                	ja     801820 <malloc+0x37>
  80180d:	83 ec 0c             	sub    $0xc,%esp
  801810:	ff 75 08             	pushl  0x8(%ebp)
  801813:	e8 ca 0b 00 00       	call   8023e2 <alloc_block>
  801818:	83 c4 10             	add    $0x10,%esp
  80181b:	e9 0d 02 00 00       	jmp    801a2d <malloc+0x244>
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  801820:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  801827:	76 0a                	jbe    801833 <malloc+0x4a>
  801829:	b8 00 00 00 00       	mov    $0x0,%eax
  80182e:	e9 fa 01 00 00       	jmp    801a2d <malloc+0x244>
	size = ROUNDUP(size, PAGE_SIZE);
  801833:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  80183a:	8b 55 08             	mov    0x8(%ebp),%edx
  80183d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801840:	01 d0                	add    %edx,%eax
  801842:	48                   	dec    %eax
  801843:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801846:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801849:	ba 00 00 00 00       	mov    $0x0,%edx
  80184e:	f7 75 ec             	divl   -0x14(%ebp)
  801851:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801854:	29 d0                	sub    %edx,%eax
  801856:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 cur, mx = UMAXXING;
  801859:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801860:	a1 08 40 80 00       	mov    0x804008,%eax
  801865:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801868:	eb 4b                	jmp    8018b5 <malloc+0xcc>
	{
		if(usz[cur] == size){
  80186a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80186d:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801874:	3b 45 08             	cmp    0x8(%ebp),%eax
  801877:	75 08                	jne    801881 <malloc+0x98>
			mx = cur;
  801879:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80187c:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  80187f:	eb 3d                	jmp    8018be <malloc+0xd5>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  801881:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801888:	74 18                	je     8018a2 <malloc+0xb9>
  80188a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80188d:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  801894:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801897:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  80189e:	39 c2                	cmp    %eax,%edx
  8018a0:	73 06                	jae    8018a8 <malloc+0xbf>
  8018a2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8018a5:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	size = ROUNDUP(size, PAGE_SIZE);
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  8018a8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8018ab:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  8018b2:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8018b5:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  8018bc:	75 ac                	jne    80186a <malloc+0x81>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  8018be:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  8018c5:	0f 84 a3 00 00 00    	je     80196e <malloc+0x185>
  8018cb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018ce:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8018d5:	3b 45 08             	cmp    0x8(%ebp),%eax
  8018d8:	0f 86 90 00 00 00    	jbe    80196e <malloc+0x185>
		uint32 ret = ugetaddr(mx);
  8018de:	83 ec 0c             	sub    $0xc,%esp
  8018e1:	ff 75 f0             	pushl  -0x10(%ebp)
  8018e4:	e8 51 fd ff ff       	call   80163a <ugetaddr>
  8018e9:	83 c4 10             	add    $0x10,%esp
  8018ec:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  8018ef:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018f2:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8018f9:	2b 45 08             	sub    0x8(%ebp),%eax
  8018fc:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  8018ff:	8b 45 08             	mov    0x8(%ebp),%eax
  801902:	c1 e8 0c             	shr    $0xc,%eax
  801905:	89 c2                	mov    %eax,%edx
  801907:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80190a:	01 d0                	add    %edx,%eax
  80190c:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  80190f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801912:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801919:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  80191c:	83 ec 0c             	sub    $0xc,%esp
  80191f:	ff 75 f0             	pushl  -0x10(%ebp)
  801922:	e8 23 fd ff ff       	call   80164a <uremgap>
  801927:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  80192a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80192d:	8b 55 08             	mov    0x8(%ebp),%edx
  801930:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		usz[newadd] = newsz;
  801937:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80193a:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80193d:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		uaddgap(prv, newadd);
  801944:	83 ec 08             	sub    $0x8,%esp
  801947:	ff 75 dc             	pushl  -0x24(%ebp)
  80194a:	ff 75 d8             	pushl  -0x28(%ebp)
  80194d:	e8 94 fd ff ff       	call   8016e6 <uaddgap>
  801952:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  801955:	83 ec 08             	sub    $0x8,%esp
  801958:	ff 75 08             	pushl  0x8(%ebp)
  80195b:	ff 75 e4             	pushl  -0x1c(%ebp)
  80195e:	e8 a9 09 00 00       	call   80230c <sys_allocate_user_mem>
  801963:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801966:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801969:	e9 bf 00 00 00       	jmp    801a2d <malloc+0x244>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  80196e:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801975:	74 51                	je     8019c8 <malloc+0x1df>
  801977:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80197a:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801981:	3b 45 08             	cmp    0x8(%ebp),%eax
  801984:	75 42                	jne    8019c8 <malloc+0x1df>
		uint32 ret = ugetaddr(mx);
  801986:	83 ec 0c             	sub    $0xc,%esp
  801989:	ff 75 f0             	pushl  -0x10(%ebp)
  80198c:	e8 a9 fc ff ff       	call   80163a <ugetaddr>
  801991:	83 c4 10             	add    $0x10,%esp
  801994:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  801997:	83 ec 0c             	sub    $0xc,%esp
  80199a:	ff 75 f0             	pushl  -0x10(%ebp)
  80199d:	e8 a8 fc ff ff       	call   80164a <uremgap>
  8019a2:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  8019a5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8019a8:	8b 55 08             	mov    0x8(%ebp),%edx
  8019ab:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		sys_allocate_user_mem(ret, size);
  8019b2:	83 ec 08             	sub    $0x8,%esp
  8019b5:	ff 75 08             	pushl  0x8(%ebp)
  8019b8:	ff 75 d4             	pushl  -0x2c(%ebp)
  8019bb:	e8 4c 09 00 00       	call   80230c <sys_allocate_user_mem>
  8019c0:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8019c3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8019c6:	eb 65                	jmp    801a2d <malloc+0x244>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  8019c8:	a1 4c 40 80 00       	mov    0x80404c,%eax
  8019cd:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  8019d2:	29 c2                	sub    %eax,%edx
  8019d4:	89 d0                	mov    %edx,%eax
  8019d6:	3b 45 08             	cmp    0x8(%ebp),%eax
  8019d9:	73 07                	jae    8019e2 <malloc+0x1f9>
  8019db:	b8 00 00 00 00       	mov    $0x0,%eax
  8019e0:	eb 4b                	jmp    801a2d <malloc+0x244>
		uint32 ret = uheapPageAllocBreak;
  8019e2:	a1 4c 40 80 00       	mov    0x80404c,%eax
  8019e7:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  8019ea:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8019ed:	83 ec 0c             	sub    $0xc,%esp
  8019f0:	50                   	push   %eax
  8019f1:	e8 25 fc ff ff       	call   80161b <ugetindex>
  8019f6:	83 c4 10             	add    $0x10,%esp
  8019f9:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  8019fc:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8019ff:	8b 55 08             	mov    0x8(%ebp),%edx
  801a02:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		uheapPageAllocBreak += size;
  801a09:	8b 15 4c 40 80 00    	mov    0x80404c,%edx
  801a0f:	8b 45 08             	mov    0x8(%ebp),%eax
  801a12:	01 d0                	add    %edx,%eax
  801a14:	a3 4c 40 80 00       	mov    %eax,0x80404c
		sys_allocate_user_mem(ret, size);
  801a19:	83 ec 08             	sub    $0x8,%esp
  801a1c:	ff 75 08             	pushl  0x8(%ebp)
  801a1f:	ff 75 d0             	pushl  -0x30(%ebp)
  801a22:	e8 e5 08 00 00       	call   80230c <sys_allocate_user_mem>
  801a27:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801a2a:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  801a2d:	c9                   	leave  
  801a2e:	c3                   	ret    

00801a2f <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  801a2f:	55                   	push   %ebp
  801a30:	89 e5                	mov    %esp,%ebp
  801a32:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  801a35:	8b 45 08             	mov    0x8(%ebp),%eax
  801a38:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801a3b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801a3e:	85 c0                	test   %eax,%eax
  801a40:	0f 89 fd 01 00 00    	jns    801c43 <free+0x214>
  801a46:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801a4b:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  801a4e:	0f 83 ef 01 00 00    	jae    801c43 <free+0x214>
  801a54:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801a58:	0f 84 e5 01 00 00    	je     801c43 <free+0x214>
	uint32 index = ugetindex((void*)va);
  801a5e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801a61:	50                   	push   %eax
  801a62:	e8 b4 fb ff ff       	call   80161b <ugetindex>
  801a67:	83 c4 04             	add    $0x4,%esp
  801a6a:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  801a6d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a70:	8b 04 85 a0 41 98 00 	mov    0x9841a0(,%eax,4),%eax
  801a77:	85 c0                	test   %eax,%eax
  801a79:	74 13                	je     801a8e <free+0x5f>
		free_block(virtual_address);
  801a7b:	83 ec 0c             	sub    $0xc,%esp
  801a7e:	ff 75 08             	pushl  0x8(%ebp)
  801a81:	e8 12 0e 00 00       	call   802898 <free_block>
  801a86:	83 c4 10             	add    $0x10,%esp
		return;
  801a89:	e9 b9 01 00 00       	jmp    801c47 <free+0x218>
	}
	uint32 size = usz[index];
  801a8e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a91:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801a98:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  801a9b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a9e:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  801aa1:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801aa8:	a1 08 40 80 00       	mov    0x804008,%eax
  801aad:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801ab0:	eb 1b                	jmp    801acd <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  801ab2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ab5:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801ab8:	73 1e                	jae    801ad8 <free+0xa9>
  801aba:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801abd:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801ac0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ac3:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801aca:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801acd:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801ad4:	75 dc                	jne    801ab2 <free+0x83>
  801ad6:	eb 01                	jmp    801ad9 <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  801ad8:	90                   	nop
	}
	uaddgap(insertidx, cur);
  801ad9:	83 ec 08             	sub    $0x8,%esp
  801adc:	ff 75 e0             	pushl  -0x20(%ebp)
  801adf:	ff 75 f0             	pushl  -0x10(%ebp)
  801ae2:	e8 ff fb ff ff       	call   8016e6 <uaddgap>
  801ae7:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  801aea:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801aed:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801af4:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  801af7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801afa:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801b01:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  801b04:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  801b0b:	74 55                	je     801b62 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  801b0d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b10:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801b17:	c1 e8 0c             	shr    $0xc,%eax
  801b1a:	89 c2                	mov    %eax,%edx
  801b1c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b1f:	01 d0                	add    %edx,%eax
  801b21:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801b24:	75 3c                	jne    801b62 <free+0x133>
			usz[cur] += usz[nxt];
  801b26:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b29:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  801b30:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801b33:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801b3a:	01 c2                	add    %eax,%edx
  801b3c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b3f:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
			usz[nxt] = 0;
  801b46:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801b49:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801b50:	00 00 00 00 
			uremgap(nxt);
  801b54:	83 ec 0c             	sub    $0xc,%esp
  801b57:	ff 75 dc             	pushl  -0x24(%ebp)
  801b5a:	e8 eb fa ff ff       	call   80164a <uremgap>
  801b5f:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  801b62:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  801b69:	74 5b                	je     801bc6 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  801b6b:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b6e:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801b75:	c1 e8 0c             	shr    $0xc,%eax
  801b78:	89 c2                	mov    %eax,%edx
  801b7a:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b7d:	01 d0                	add    %edx,%eax
  801b7f:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801b82:	75 42                	jne    801bc6 <free+0x197>
			usz[prv] += usz[cur];
  801b84:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b87:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  801b8e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b91:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801b98:	01 c2                	add    %eax,%edx
  801b9a:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b9d:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
			usz[cur] = 0;
  801ba4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ba7:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801bae:	00 00 00 00 
			uremgap(cur);
  801bb2:	83 ec 0c             	sub    $0xc,%esp
  801bb5:	ff 75 e0             	pushl  -0x20(%ebp)
  801bb8:	e8 8d fa ff ff       	call   80164a <uremgap>
  801bbd:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  801bc0:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801bc3:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  801bc6:	83 ec 08             	sub    $0x8,%esp
  801bc9:	ff 75 e4             	pushl  -0x1c(%ebp)
  801bcc:	ff 75 ec             	pushl  -0x14(%ebp)
  801bcf:	e8 1c 07 00 00       	call   8022f0 <sys_free_user_mem>
  801bd4:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  801bd7:	eb 5c                	jmp    801c35 <free+0x206>
		uint32 tmp = ULastGap;
  801bd9:	a1 0c 40 80 00       	mov    0x80400c,%eax
  801bde:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  801be1:	83 ec 0c             	sub    $0xc,%esp
  801be4:	ff 75 d4             	pushl  -0x2c(%ebp)
  801be7:	e8 4e fa ff ff       	call   80163a <ugetaddr>
  801bec:	83 c4 10             	add    $0x10,%esp
  801bef:	89 c2                	mov    %eax,%edx
  801bf1:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801bf4:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801bfb:	01 c2                	add    %eax,%edx
  801bfd:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801c02:	39 c2                	cmp    %eax,%edx
  801c04:	75 40                	jne    801c46 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  801c06:	83 ec 0c             	sub    $0xc,%esp
  801c09:	ff 75 d4             	pushl  -0x2c(%ebp)
  801c0c:	e8 29 fa ff ff       	call   80163a <ugetaddr>
  801c11:	83 c4 10             	add    $0x10,%esp
  801c14:	a3 4c 40 80 00       	mov    %eax,0x80404c
		uremgap(tmp);
  801c19:	83 ec 0c             	sub    $0xc,%esp
  801c1c:	ff 75 d4             	pushl  -0x2c(%ebp)
  801c1f:	e8 26 fa ff ff       	call   80164a <uremgap>
  801c24:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  801c27:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801c2a:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801c31:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  801c35:	a1 0c 40 80 00       	mov    0x80400c,%eax
  801c3a:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801c3f:	75 98                	jne    801bd9 <free+0x1aa>
  801c41:	eb 04                	jmp    801c47 <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801c43:	90                   	nop
  801c44:	eb 01                	jmp    801c47 <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  801c46:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  801c47:	c9                   	leave  
  801c48:	c3                   	ret    

00801c49 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  801c49:	55                   	push   %ebp
  801c4a:	89 e5                	mov    %esp,%ebp
  801c4c:	83 ec 38             	sub    $0x38,%esp
  801c4f:	8b 45 10             	mov    0x10(%ebp),%eax
  801c52:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801c55:	e8 82 f9 ff ff       	call   8015dc <uheap_init>
	if (size == 0) return NULL ;
  801c5a:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801c5e:	75 0a                	jne    801c6a <smalloc+0x21>
  801c60:	b8 00 00 00 00       	mov    $0x0,%eax
  801c65:	e9 87 00 00 00       	jmp    801cf1 <smalloc+0xa8>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  801c6a:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  801c71:	8b 55 0c             	mov    0xc(%ebp),%edx
  801c74:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c77:	01 d0                	add    %edx,%eax
  801c79:	48                   	dec    %eax
  801c7a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801c7d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c80:	ba 00 00 00 00       	mov    $0x0,%edx
  801c85:	f7 75 f4             	divl   -0xc(%ebp)
  801c88:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c8b:	29 d0                	sub    %edx,%eax
  801c8d:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  801c90:	83 ec 0c             	sub    $0xc,%esp
  801c93:	ff 75 ec             	pushl  -0x14(%ebp)
  801c96:	e8 4e fb ff ff       	call   8017e9 <malloc>
  801c9b:	83 c4 10             	add    $0x10,%esp
  801c9e:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  801ca1:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801ca5:	75 07                	jne    801cae <smalloc+0x65>
  801ca7:	b8 00 00 00 00       	mov    $0x0,%eax
  801cac:	eb 43                	jmp    801cf1 <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  801cae:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  801cb2:	ff 75 e8             	pushl  -0x18(%ebp)
  801cb5:	50                   	push   %eax
  801cb6:	ff 75 0c             	pushl  0xc(%ebp)
  801cb9:	ff 75 08             	pushl  0x8(%ebp)
  801cbc:	e8 eb 02 00 00       	call   801fac <sys_create_shared_object>
  801cc1:	83 c4 10             	add    $0x10,%esp
  801cc4:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  801cc7:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  801ccb:	74 0c                	je     801cd9 <smalloc+0x90>
  801ccd:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  801cd1:	74 06                	je     801cd9 <smalloc+0x90>
  801cd3:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  801cd7:	75 15                	jne    801cee <smalloc+0xa5>
		free(va);
  801cd9:	83 ec 0c             	sub    $0xc,%esp
  801cdc:	ff 75 e8             	pushl  -0x18(%ebp)
  801cdf:	e8 4b fd ff ff       	call   801a2f <free>
  801ce4:	83 c4 10             	add    $0x10,%esp
		return NULL;
  801ce7:	b8 00 00 00 00       	mov    $0x0,%eax
  801cec:	eb 03                	jmp    801cf1 <smalloc+0xa8>
	}
	return va;
  801cee:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  801cf1:	c9                   	leave  
  801cf2:	c3                   	ret    

00801cf3 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  801cf3:	55                   	push   %ebp
  801cf4:	89 e5                	mov    %esp,%ebp
  801cf6:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801cf9:	e8 de f8 ff ff       	call   8015dc <uheap_init>
	//==============================================================
	int size = 0;
  801cfe:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  801d05:	8b 45 08             	mov    0x8(%ebp),%eax
  801d08:	83 ec 04             	sub    $0x4,%esp
  801d0b:	8d 55 e0             	lea    -0x20(%ebp),%edx
  801d0e:	52                   	push   %edx
  801d0f:	ff 75 0c             	pushl  0xc(%ebp)
  801d12:	50                   	push   %eax
  801d13:	e8 be 02 00 00       	call   801fd6 <sys_get_share_info>
  801d18:	83 c4 10             	add    $0x10,%esp
  801d1b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  801d1e:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  801d22:	75 07                	jne    801d2b <sget+0x38>
  801d24:	b8 00 00 00 00       	mov    $0x0,%eax
  801d29:	eb 6b                	jmp    801d96 <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  801d2b:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  801d32:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801d35:	89 c2                	mov    %eax,%edx
  801d37:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d3a:	01 d0                	add    %edx,%eax
  801d3c:	48                   	dec    %eax
  801d3d:	89 45 ec             	mov    %eax,-0x14(%ebp)
  801d40:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801d43:	ba 00 00 00 00       	mov    $0x0,%edx
  801d48:	f7 75 f0             	divl   -0x10(%ebp)
  801d4b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801d4e:	29 d0                	sub    %edx,%eax
  801d50:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  801d53:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801d56:	83 ec 0c             	sub    $0xc,%esp
  801d59:	50                   	push   %eax
  801d5a:	e8 8a fa ff ff       	call   8017e9 <malloc>
  801d5f:	83 c4 10             	add    $0x10,%esp
  801d62:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  801d65:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801d69:	75 07                	jne    801d72 <sget+0x7f>
  801d6b:	b8 00 00 00 00       	mov    $0x0,%eax
  801d70:	eb 24                	jmp    801d96 <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  801d72:	83 ec 08             	sub    $0x8,%esp
  801d75:	ff 75 e8             	pushl  -0x18(%ebp)
  801d78:	ff 75 f4             	pushl  -0xc(%ebp)
  801d7b:	e8 74 02 00 00       	call   801ff4 <sys_get_shared_object>
  801d80:	83 c4 10             	add    $0x10,%esp
  801d83:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  801d86:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801d8a:	75 05                	jne    801d91 <sget+0x9e>
  801d8c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d8f:	eb 05                	jmp    801d96 <sget+0xa3>
	else return NULL;
  801d91:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801d96:	c9                   	leave  
  801d97:	c3                   	ret    

00801d98 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  801d98:	55                   	push   %ebp
  801d99:	89 e5                	mov    %esp,%ebp
  801d9b:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  801d9e:	83 ec 04             	sub    $0x4,%esp
  801da1:	68 08 38 80 00       	push   $0x803808
  801da6:	68 0f 01 00 00       	push   $0x10f
  801dab:	68 2c 38 80 00       	push   $0x80382c
  801db0:	e8 74 e6 ff ff       	call   800429 <_panic>

00801db5 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801db5:	55                   	push   %ebp
  801db6:	89 e5                	mov    %esp,%ebp
  801db8:	57                   	push   %edi
  801db9:	56                   	push   %esi
  801dba:	53                   	push   %ebx
  801dbb:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801dbe:	8b 45 08             	mov    0x8(%ebp),%eax
  801dc1:	8b 55 0c             	mov    0xc(%ebp),%edx
  801dc4:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801dc7:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801dca:	8b 7d 18             	mov    0x18(%ebp),%edi
  801dcd:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801dd0:	cd 30                	int    $0x30
  801dd2:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801dd5:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801dd8:	83 c4 10             	add    $0x10,%esp
  801ddb:	5b                   	pop    %ebx
  801ddc:	5e                   	pop    %esi
  801ddd:	5f                   	pop    %edi
  801dde:	5d                   	pop    %ebp
  801ddf:	c3                   	ret    

00801de0 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801de0:	55                   	push   %ebp
  801de1:	89 e5                	mov    %esp,%ebp
  801de3:	83 ec 04             	sub    $0x4,%esp
  801de6:	8b 45 10             	mov    0x10(%ebp),%eax
  801de9:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801dec:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801def:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801df3:	8b 45 08             	mov    0x8(%ebp),%eax
  801df6:	6a 00                	push   $0x0
  801df8:	51                   	push   %ecx
  801df9:	52                   	push   %edx
  801dfa:	ff 75 0c             	pushl  0xc(%ebp)
  801dfd:	50                   	push   %eax
  801dfe:	6a 00                	push   $0x0
  801e00:	e8 b0 ff ff ff       	call   801db5 <syscall>
  801e05:	83 c4 18             	add    $0x18,%esp
}
  801e08:	90                   	nop
  801e09:	c9                   	leave  
  801e0a:	c3                   	ret    

00801e0b <sys_cgetc>:

int
sys_cgetc(void)
{
  801e0b:	55                   	push   %ebp
  801e0c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801e0e:	6a 00                	push   $0x0
  801e10:	6a 00                	push   $0x0
  801e12:	6a 00                	push   $0x0
  801e14:	6a 00                	push   $0x0
  801e16:	6a 00                	push   $0x0
  801e18:	6a 02                	push   $0x2
  801e1a:	e8 96 ff ff ff       	call   801db5 <syscall>
  801e1f:	83 c4 18             	add    $0x18,%esp
}
  801e22:	c9                   	leave  
  801e23:	c3                   	ret    

00801e24 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801e24:	55                   	push   %ebp
  801e25:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801e27:	6a 00                	push   $0x0
  801e29:	6a 00                	push   $0x0
  801e2b:	6a 00                	push   $0x0
  801e2d:	6a 00                	push   $0x0
  801e2f:	6a 00                	push   $0x0
  801e31:	6a 03                	push   $0x3
  801e33:	e8 7d ff ff ff       	call   801db5 <syscall>
  801e38:	83 c4 18             	add    $0x18,%esp
}
  801e3b:	90                   	nop
  801e3c:	c9                   	leave  
  801e3d:	c3                   	ret    

00801e3e <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801e3e:	55                   	push   %ebp
  801e3f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801e41:	6a 00                	push   $0x0
  801e43:	6a 00                	push   $0x0
  801e45:	6a 00                	push   $0x0
  801e47:	6a 00                	push   $0x0
  801e49:	6a 00                	push   $0x0
  801e4b:	6a 04                	push   $0x4
  801e4d:	e8 63 ff ff ff       	call   801db5 <syscall>
  801e52:	83 c4 18             	add    $0x18,%esp
}
  801e55:	90                   	nop
  801e56:	c9                   	leave  
  801e57:	c3                   	ret    

00801e58 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801e58:	55                   	push   %ebp
  801e59:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801e5b:	8b 55 0c             	mov    0xc(%ebp),%edx
  801e5e:	8b 45 08             	mov    0x8(%ebp),%eax
  801e61:	6a 00                	push   $0x0
  801e63:	6a 00                	push   $0x0
  801e65:	6a 00                	push   $0x0
  801e67:	52                   	push   %edx
  801e68:	50                   	push   %eax
  801e69:	6a 08                	push   $0x8
  801e6b:	e8 45 ff ff ff       	call   801db5 <syscall>
  801e70:	83 c4 18             	add    $0x18,%esp
}
  801e73:	c9                   	leave  
  801e74:	c3                   	ret    

00801e75 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801e75:	55                   	push   %ebp
  801e76:	89 e5                	mov    %esp,%ebp
  801e78:	56                   	push   %esi
  801e79:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801e7a:	8b 75 18             	mov    0x18(%ebp),%esi
  801e7d:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801e80:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801e83:	8b 55 0c             	mov    0xc(%ebp),%edx
  801e86:	8b 45 08             	mov    0x8(%ebp),%eax
  801e89:	56                   	push   %esi
  801e8a:	53                   	push   %ebx
  801e8b:	51                   	push   %ecx
  801e8c:	52                   	push   %edx
  801e8d:	50                   	push   %eax
  801e8e:	6a 09                	push   $0x9
  801e90:	e8 20 ff ff ff       	call   801db5 <syscall>
  801e95:	83 c4 18             	add    $0x18,%esp
}
  801e98:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801e9b:	5b                   	pop    %ebx
  801e9c:	5e                   	pop    %esi
  801e9d:	5d                   	pop    %ebp
  801e9e:	c3                   	ret    

00801e9f <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801e9f:	55                   	push   %ebp
  801ea0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801ea2:	6a 00                	push   $0x0
  801ea4:	6a 00                	push   $0x0
  801ea6:	6a 00                	push   $0x0
  801ea8:	6a 00                	push   $0x0
  801eaa:	ff 75 08             	pushl  0x8(%ebp)
  801ead:	6a 0a                	push   $0xa
  801eaf:	e8 01 ff ff ff       	call   801db5 <syscall>
  801eb4:	83 c4 18             	add    $0x18,%esp
}
  801eb7:	c9                   	leave  
  801eb8:	c3                   	ret    

00801eb9 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801eb9:	55                   	push   %ebp
  801eba:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801ebc:	6a 00                	push   $0x0
  801ebe:	6a 00                	push   $0x0
  801ec0:	6a 00                	push   $0x0
  801ec2:	ff 75 0c             	pushl  0xc(%ebp)
  801ec5:	ff 75 08             	pushl  0x8(%ebp)
  801ec8:	6a 0b                	push   $0xb
  801eca:	e8 e6 fe ff ff       	call   801db5 <syscall>
  801ecf:	83 c4 18             	add    $0x18,%esp
}
  801ed2:	c9                   	leave  
  801ed3:	c3                   	ret    

00801ed4 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801ed4:	55                   	push   %ebp
  801ed5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801ed7:	6a 00                	push   $0x0
  801ed9:	6a 00                	push   $0x0
  801edb:	6a 00                	push   $0x0
  801edd:	6a 00                	push   $0x0
  801edf:	6a 00                	push   $0x0
  801ee1:	6a 0c                	push   $0xc
  801ee3:	e8 cd fe ff ff       	call   801db5 <syscall>
  801ee8:	83 c4 18             	add    $0x18,%esp
}
  801eeb:	c9                   	leave  
  801eec:	c3                   	ret    

00801eed <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801eed:	55                   	push   %ebp
  801eee:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801ef0:	6a 00                	push   $0x0
  801ef2:	6a 00                	push   $0x0
  801ef4:	6a 00                	push   $0x0
  801ef6:	6a 00                	push   $0x0
  801ef8:	6a 00                	push   $0x0
  801efa:	6a 0d                	push   $0xd
  801efc:	e8 b4 fe ff ff       	call   801db5 <syscall>
  801f01:	83 c4 18             	add    $0x18,%esp
}
  801f04:	c9                   	leave  
  801f05:	c3                   	ret    

00801f06 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801f06:	55                   	push   %ebp
  801f07:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801f09:	6a 00                	push   $0x0
  801f0b:	6a 00                	push   $0x0
  801f0d:	6a 00                	push   $0x0
  801f0f:	6a 00                	push   $0x0
  801f11:	6a 00                	push   $0x0
  801f13:	6a 0e                	push   $0xe
  801f15:	e8 9b fe ff ff       	call   801db5 <syscall>
  801f1a:	83 c4 18             	add    $0x18,%esp
}
  801f1d:	c9                   	leave  
  801f1e:	c3                   	ret    

00801f1f <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801f1f:	55                   	push   %ebp
  801f20:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801f22:	6a 00                	push   $0x0
  801f24:	6a 00                	push   $0x0
  801f26:	6a 00                	push   $0x0
  801f28:	6a 00                	push   $0x0
  801f2a:	6a 00                	push   $0x0
  801f2c:	6a 0f                	push   $0xf
  801f2e:	e8 82 fe ff ff       	call   801db5 <syscall>
  801f33:	83 c4 18             	add    $0x18,%esp
}
  801f36:	c9                   	leave  
  801f37:	c3                   	ret    

00801f38 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801f38:	55                   	push   %ebp
  801f39:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801f3b:	6a 00                	push   $0x0
  801f3d:	6a 00                	push   $0x0
  801f3f:	6a 00                	push   $0x0
  801f41:	6a 00                	push   $0x0
  801f43:	ff 75 08             	pushl  0x8(%ebp)
  801f46:	6a 10                	push   $0x10
  801f48:	e8 68 fe ff ff       	call   801db5 <syscall>
  801f4d:	83 c4 18             	add    $0x18,%esp
}
  801f50:	c9                   	leave  
  801f51:	c3                   	ret    

00801f52 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801f52:	55                   	push   %ebp
  801f53:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801f55:	6a 00                	push   $0x0
  801f57:	6a 00                	push   $0x0
  801f59:	6a 00                	push   $0x0
  801f5b:	6a 00                	push   $0x0
  801f5d:	6a 00                	push   $0x0
  801f5f:	6a 11                	push   $0x11
  801f61:	e8 4f fe ff ff       	call   801db5 <syscall>
  801f66:	83 c4 18             	add    $0x18,%esp
}
  801f69:	90                   	nop
  801f6a:	c9                   	leave  
  801f6b:	c3                   	ret    

00801f6c <sys_cputc>:

void
sys_cputc(const char c)
{
  801f6c:	55                   	push   %ebp
  801f6d:	89 e5                	mov    %esp,%ebp
  801f6f:	83 ec 04             	sub    $0x4,%esp
  801f72:	8b 45 08             	mov    0x8(%ebp),%eax
  801f75:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801f78:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801f7c:	6a 00                	push   $0x0
  801f7e:	6a 00                	push   $0x0
  801f80:	6a 00                	push   $0x0
  801f82:	6a 00                	push   $0x0
  801f84:	50                   	push   %eax
  801f85:	6a 01                	push   $0x1
  801f87:	e8 29 fe ff ff       	call   801db5 <syscall>
  801f8c:	83 c4 18             	add    $0x18,%esp
}
  801f8f:	90                   	nop
  801f90:	c9                   	leave  
  801f91:	c3                   	ret    

00801f92 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801f92:	55                   	push   %ebp
  801f93:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801f95:	6a 00                	push   $0x0
  801f97:	6a 00                	push   $0x0
  801f99:	6a 00                	push   $0x0
  801f9b:	6a 00                	push   $0x0
  801f9d:	6a 00                	push   $0x0
  801f9f:	6a 14                	push   $0x14
  801fa1:	e8 0f fe ff ff       	call   801db5 <syscall>
  801fa6:	83 c4 18             	add    $0x18,%esp
}
  801fa9:	90                   	nop
  801faa:	c9                   	leave  
  801fab:	c3                   	ret    

00801fac <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801fac:	55                   	push   %ebp
  801fad:	89 e5                	mov    %esp,%ebp
  801faf:	83 ec 04             	sub    $0x4,%esp
  801fb2:	8b 45 10             	mov    0x10(%ebp),%eax
  801fb5:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801fb8:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801fbb:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801fbf:	8b 45 08             	mov    0x8(%ebp),%eax
  801fc2:	6a 00                	push   $0x0
  801fc4:	51                   	push   %ecx
  801fc5:	52                   	push   %edx
  801fc6:	ff 75 0c             	pushl  0xc(%ebp)
  801fc9:	50                   	push   %eax
  801fca:	6a 15                	push   $0x15
  801fcc:	e8 e4 fd ff ff       	call   801db5 <syscall>
  801fd1:	83 c4 18             	add    $0x18,%esp
}
  801fd4:	c9                   	leave  
  801fd5:	c3                   	ret    

00801fd6 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801fd6:	55                   	push   %ebp
  801fd7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801fd9:	8b 55 10             	mov    0x10(%ebp),%edx
  801fdc:	8b 45 0c             	mov    0xc(%ebp),%eax
  801fdf:	6a 00                	push   $0x0
  801fe1:	6a 00                	push   $0x0
  801fe3:	52                   	push   %edx
  801fe4:	50                   	push   %eax
  801fe5:	ff 75 08             	pushl  0x8(%ebp)
  801fe8:	6a 16                	push   $0x16
  801fea:	e8 c6 fd ff ff       	call   801db5 <syscall>
  801fef:	83 c4 18             	add    $0x18,%esp
}
  801ff2:	c9                   	leave  
  801ff3:	c3                   	ret    

00801ff4 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801ff4:	55                   	push   %ebp
  801ff5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801ff7:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ffa:	8b 45 08             	mov    0x8(%ebp),%eax
  801ffd:	6a 00                	push   $0x0
  801fff:	6a 00                	push   $0x0
  802001:	6a 00                	push   $0x0
  802003:	52                   	push   %edx
  802004:	50                   	push   %eax
  802005:	6a 17                	push   $0x17
  802007:	e8 a9 fd ff ff       	call   801db5 <syscall>
  80200c:	83 c4 18             	add    $0x18,%esp
}
  80200f:	c9                   	leave  
  802010:	c3                   	ret    

00802011 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  802011:	55                   	push   %ebp
  802012:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802014:	8b 55 0c             	mov    0xc(%ebp),%edx
  802017:	8b 45 08             	mov    0x8(%ebp),%eax
  80201a:	6a 00                	push   $0x0
  80201c:	6a 00                	push   $0x0
  80201e:	6a 00                	push   $0x0
  802020:	52                   	push   %edx
  802021:	50                   	push   %eax
  802022:	6a 18                	push   $0x18
  802024:	e8 8c fd ff ff       	call   801db5 <syscall>
  802029:	83 c4 18             	add    $0x18,%esp
}
  80202c:	c9                   	leave  
  80202d:	c3                   	ret    

0080202e <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  80202e:	55                   	push   %ebp
  80202f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  802031:	8b 45 08             	mov    0x8(%ebp),%eax
  802034:	6a 00                	push   $0x0
  802036:	ff 75 14             	pushl  0x14(%ebp)
  802039:	ff 75 10             	pushl  0x10(%ebp)
  80203c:	ff 75 0c             	pushl  0xc(%ebp)
  80203f:	50                   	push   %eax
  802040:	6a 19                	push   $0x19
  802042:	e8 6e fd ff ff       	call   801db5 <syscall>
  802047:	83 c4 18             	add    $0x18,%esp
}
  80204a:	c9                   	leave  
  80204b:	c3                   	ret    

0080204c <sys_run_env>:

void sys_run_env(int32 envId)
{
  80204c:	55                   	push   %ebp
  80204d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  80204f:	8b 45 08             	mov    0x8(%ebp),%eax
  802052:	6a 00                	push   $0x0
  802054:	6a 00                	push   $0x0
  802056:	6a 00                	push   $0x0
  802058:	6a 00                	push   $0x0
  80205a:	50                   	push   %eax
  80205b:	6a 1a                	push   $0x1a
  80205d:	e8 53 fd ff ff       	call   801db5 <syscall>
  802062:	83 c4 18             	add    $0x18,%esp
}
  802065:	90                   	nop
  802066:	c9                   	leave  
  802067:	c3                   	ret    

00802068 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  802068:	55                   	push   %ebp
  802069:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  80206b:	8b 45 08             	mov    0x8(%ebp),%eax
  80206e:	6a 00                	push   $0x0
  802070:	6a 00                	push   $0x0
  802072:	6a 00                	push   $0x0
  802074:	6a 00                	push   $0x0
  802076:	50                   	push   %eax
  802077:	6a 1b                	push   $0x1b
  802079:	e8 37 fd ff ff       	call   801db5 <syscall>
  80207e:	83 c4 18             	add    $0x18,%esp
}
  802081:	c9                   	leave  
  802082:	c3                   	ret    

00802083 <sys_getenvid>:

int32 sys_getenvid(void)
{
  802083:	55                   	push   %ebp
  802084:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  802086:	6a 00                	push   $0x0
  802088:	6a 00                	push   $0x0
  80208a:	6a 00                	push   $0x0
  80208c:	6a 00                	push   $0x0
  80208e:	6a 00                	push   $0x0
  802090:	6a 05                	push   $0x5
  802092:	e8 1e fd ff ff       	call   801db5 <syscall>
  802097:	83 c4 18             	add    $0x18,%esp
}
  80209a:	c9                   	leave  
  80209b:	c3                   	ret    

0080209c <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  80209c:	55                   	push   %ebp
  80209d:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  80209f:	6a 00                	push   $0x0
  8020a1:	6a 00                	push   $0x0
  8020a3:	6a 00                	push   $0x0
  8020a5:	6a 00                	push   $0x0
  8020a7:	6a 00                	push   $0x0
  8020a9:	6a 06                	push   $0x6
  8020ab:	e8 05 fd ff ff       	call   801db5 <syscall>
  8020b0:	83 c4 18             	add    $0x18,%esp
}
  8020b3:	c9                   	leave  
  8020b4:	c3                   	ret    

008020b5 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8020b5:	55                   	push   %ebp
  8020b6:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8020b8:	6a 00                	push   $0x0
  8020ba:	6a 00                	push   $0x0
  8020bc:	6a 00                	push   $0x0
  8020be:	6a 00                	push   $0x0
  8020c0:	6a 00                	push   $0x0
  8020c2:	6a 07                	push   $0x7
  8020c4:	e8 ec fc ff ff       	call   801db5 <syscall>
  8020c9:	83 c4 18             	add    $0x18,%esp
}
  8020cc:	c9                   	leave  
  8020cd:	c3                   	ret    

008020ce <sys_exit_env>:


void sys_exit_env(void)
{
  8020ce:	55                   	push   %ebp
  8020cf:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8020d1:	6a 00                	push   $0x0
  8020d3:	6a 00                	push   $0x0
  8020d5:	6a 00                	push   $0x0
  8020d7:	6a 00                	push   $0x0
  8020d9:	6a 00                	push   $0x0
  8020db:	6a 1c                	push   $0x1c
  8020dd:	e8 d3 fc ff ff       	call   801db5 <syscall>
  8020e2:	83 c4 18             	add    $0x18,%esp
}
  8020e5:	90                   	nop
  8020e6:	c9                   	leave  
  8020e7:	c3                   	ret    

008020e8 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8020e8:	55                   	push   %ebp
  8020e9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8020eb:	6a 00                	push   $0x0
  8020ed:	6a 00                	push   $0x0
  8020ef:	ff 75 10             	pushl  0x10(%ebp)
  8020f2:	ff 75 0c             	pushl  0xc(%ebp)
  8020f5:	ff 75 08             	pushl  0x8(%ebp)
  8020f8:	6a 13                	push   $0x13
  8020fa:	e8 b6 fc ff ff       	call   801db5 <syscall>
  8020ff:	83 c4 18             	add    $0x18,%esp
	return ;
  802102:	90                   	nop
}
  802103:	c9                   	leave  
  802104:	c3                   	ret    

00802105 <sys_rcr2>:
uint32 sys_rcr2()
{
  802105:	55                   	push   %ebp
  802106:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  802108:	6a 00                	push   $0x0
  80210a:	6a 00                	push   $0x0
  80210c:	6a 00                	push   $0x0
  80210e:	6a 00                	push   $0x0
  802110:	6a 00                	push   $0x0
  802112:	6a 1e                	push   $0x1e
  802114:	e8 9c fc ff ff       	call   801db5 <syscall>
  802119:	83 c4 18             	add    $0x18,%esp
}
  80211c:	c9                   	leave  
  80211d:	c3                   	ret    

0080211e <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  80211e:	55                   	push   %ebp
  80211f:	89 e5                	mov    %esp,%ebp
  802121:	83 ec 04             	sub    $0x4,%esp
  802124:	8b 45 08             	mov    0x8(%ebp),%eax
  802127:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  80212a:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  80212e:	6a 00                	push   $0x0
  802130:	6a 00                	push   $0x0
  802132:	6a 00                	push   $0x0
  802134:	6a 00                	push   $0x0
  802136:	50                   	push   %eax
  802137:	6a 1f                	push   $0x1f
  802139:	e8 77 fc ff ff       	call   801db5 <syscall>
  80213e:	83 c4 18             	add    $0x18,%esp
	return ;
  802141:	90                   	nop
}
  802142:	c9                   	leave  
  802143:	c3                   	ret    

00802144 <rsttst>:
void rsttst()
{
  802144:	55                   	push   %ebp
  802145:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  802147:	6a 00                	push   $0x0
  802149:	6a 00                	push   $0x0
  80214b:	6a 00                	push   $0x0
  80214d:	6a 00                	push   $0x0
  80214f:	6a 00                	push   $0x0
  802151:	6a 21                	push   $0x21
  802153:	e8 5d fc ff ff       	call   801db5 <syscall>
  802158:	83 c4 18             	add    $0x18,%esp
	return ;
  80215b:	90                   	nop
}
  80215c:	c9                   	leave  
  80215d:	c3                   	ret    

0080215e <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  80215e:	55                   	push   %ebp
  80215f:	89 e5                	mov    %esp,%ebp
  802161:	83 ec 04             	sub    $0x4,%esp
  802164:	8b 45 14             	mov    0x14(%ebp),%eax
  802167:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  80216a:	8b 55 18             	mov    0x18(%ebp),%edx
  80216d:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802171:	52                   	push   %edx
  802172:	50                   	push   %eax
  802173:	ff 75 10             	pushl  0x10(%ebp)
  802176:	ff 75 0c             	pushl  0xc(%ebp)
  802179:	ff 75 08             	pushl  0x8(%ebp)
  80217c:	6a 20                	push   $0x20
  80217e:	e8 32 fc ff ff       	call   801db5 <syscall>
  802183:	83 c4 18             	add    $0x18,%esp
	return ;
  802186:	90                   	nop
}
  802187:	c9                   	leave  
  802188:	c3                   	ret    

00802189 <chktst>:
void chktst(uint32 n)
{
  802189:	55                   	push   %ebp
  80218a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  80218c:	6a 00                	push   $0x0
  80218e:	6a 00                	push   $0x0
  802190:	6a 00                	push   $0x0
  802192:	6a 00                	push   $0x0
  802194:	ff 75 08             	pushl  0x8(%ebp)
  802197:	6a 22                	push   $0x22
  802199:	e8 17 fc ff ff       	call   801db5 <syscall>
  80219e:	83 c4 18             	add    $0x18,%esp
	return ;
  8021a1:	90                   	nop
}
  8021a2:	c9                   	leave  
  8021a3:	c3                   	ret    

008021a4 <inctst>:

void inctst()
{
  8021a4:	55                   	push   %ebp
  8021a5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  8021a7:	6a 00                	push   $0x0
  8021a9:	6a 00                	push   $0x0
  8021ab:	6a 00                	push   $0x0
  8021ad:	6a 00                	push   $0x0
  8021af:	6a 00                	push   $0x0
  8021b1:	6a 23                	push   $0x23
  8021b3:	e8 fd fb ff ff       	call   801db5 <syscall>
  8021b8:	83 c4 18             	add    $0x18,%esp
	return ;
  8021bb:	90                   	nop
}
  8021bc:	c9                   	leave  
  8021bd:	c3                   	ret    

008021be <gettst>:
uint32 gettst()
{
  8021be:	55                   	push   %ebp
  8021bf:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  8021c1:	6a 00                	push   $0x0
  8021c3:	6a 00                	push   $0x0
  8021c5:	6a 00                	push   $0x0
  8021c7:	6a 00                	push   $0x0
  8021c9:	6a 00                	push   $0x0
  8021cb:	6a 24                	push   $0x24
  8021cd:	e8 e3 fb ff ff       	call   801db5 <syscall>
  8021d2:	83 c4 18             	add    $0x18,%esp
}
  8021d5:	c9                   	leave  
  8021d6:	c3                   	ret    

008021d7 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  8021d7:	55                   	push   %ebp
  8021d8:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  8021da:	6a 00                	push   $0x0
  8021dc:	6a 00                	push   $0x0
  8021de:	6a 00                	push   $0x0
  8021e0:	6a 00                	push   $0x0
  8021e2:	6a 00                	push   $0x0
  8021e4:	6a 25                	push   $0x25
  8021e6:	e8 ca fb ff ff       	call   801db5 <syscall>
  8021eb:	83 c4 18             	add    $0x18,%esp
  8021ee:	a3 48 40 80 00       	mov    %eax,0x804048
	return uheapPlaceStrategy ;
  8021f3:	a1 48 40 80 00       	mov    0x804048,%eax
}
  8021f8:	c9                   	leave  
  8021f9:	c3                   	ret    

008021fa <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  8021fa:	55                   	push   %ebp
  8021fb:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8021fd:	8b 45 08             	mov    0x8(%ebp),%eax
  802200:	a3 48 40 80 00       	mov    %eax,0x804048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  802205:	6a 00                	push   $0x0
  802207:	6a 00                	push   $0x0
  802209:	6a 00                	push   $0x0
  80220b:	6a 00                	push   $0x0
  80220d:	ff 75 08             	pushl  0x8(%ebp)
  802210:	6a 26                	push   $0x26
  802212:	e8 9e fb ff ff       	call   801db5 <syscall>
  802217:	83 c4 18             	add    $0x18,%esp
	return ;
  80221a:	90                   	nop
}
  80221b:	c9                   	leave  
  80221c:	c3                   	ret    

0080221d <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  80221d:	55                   	push   %ebp
  80221e:	89 e5                	mov    %esp,%ebp
  802220:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  802221:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802224:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802227:	8b 55 0c             	mov    0xc(%ebp),%edx
  80222a:	8b 45 08             	mov    0x8(%ebp),%eax
  80222d:	6a 00                	push   $0x0
  80222f:	53                   	push   %ebx
  802230:	51                   	push   %ecx
  802231:	52                   	push   %edx
  802232:	50                   	push   %eax
  802233:	6a 27                	push   $0x27
  802235:	e8 7b fb ff ff       	call   801db5 <syscall>
  80223a:	83 c4 18             	add    $0x18,%esp
}
  80223d:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802240:	c9                   	leave  
  802241:	c3                   	ret    

00802242 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  802242:	55                   	push   %ebp
  802243:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  802245:	8b 55 0c             	mov    0xc(%ebp),%edx
  802248:	8b 45 08             	mov    0x8(%ebp),%eax
  80224b:	6a 00                	push   $0x0
  80224d:	6a 00                	push   $0x0
  80224f:	6a 00                	push   $0x0
  802251:	52                   	push   %edx
  802252:	50                   	push   %eax
  802253:	6a 28                	push   $0x28
  802255:	e8 5b fb ff ff       	call   801db5 <syscall>
  80225a:	83 c4 18             	add    $0x18,%esp
}
  80225d:	c9                   	leave  
  80225e:	c3                   	ret    

0080225f <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  80225f:	55                   	push   %ebp
  802260:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  802262:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802265:	8b 55 0c             	mov    0xc(%ebp),%edx
  802268:	8b 45 08             	mov    0x8(%ebp),%eax
  80226b:	6a 00                	push   $0x0
  80226d:	51                   	push   %ecx
  80226e:	ff 75 10             	pushl  0x10(%ebp)
  802271:	52                   	push   %edx
  802272:	50                   	push   %eax
  802273:	6a 29                	push   $0x29
  802275:	e8 3b fb ff ff       	call   801db5 <syscall>
  80227a:	83 c4 18             	add    $0x18,%esp
}
  80227d:	c9                   	leave  
  80227e:	c3                   	ret    

0080227f <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  80227f:	55                   	push   %ebp
  802280:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  802282:	6a 00                	push   $0x0
  802284:	6a 00                	push   $0x0
  802286:	ff 75 10             	pushl  0x10(%ebp)
  802289:	ff 75 0c             	pushl  0xc(%ebp)
  80228c:	ff 75 08             	pushl  0x8(%ebp)
  80228f:	6a 12                	push   $0x12
  802291:	e8 1f fb ff ff       	call   801db5 <syscall>
  802296:	83 c4 18             	add    $0x18,%esp
	return ;
  802299:	90                   	nop
}
  80229a:	c9                   	leave  
  80229b:	c3                   	ret    

0080229c <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  80229c:	55                   	push   %ebp
  80229d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  80229f:	8b 55 0c             	mov    0xc(%ebp),%edx
  8022a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8022a5:	6a 00                	push   $0x0
  8022a7:	6a 00                	push   $0x0
  8022a9:	6a 00                	push   $0x0
  8022ab:	52                   	push   %edx
  8022ac:	50                   	push   %eax
  8022ad:	6a 2a                	push   $0x2a
  8022af:	e8 01 fb ff ff       	call   801db5 <syscall>
  8022b4:	83 c4 18             	add    $0x18,%esp
	return;
  8022b7:	90                   	nop
}
  8022b8:	c9                   	leave  
  8022b9:	c3                   	ret    

008022ba <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  8022ba:	55                   	push   %ebp
  8022bb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  8022bd:	6a 00                	push   $0x0
  8022bf:	6a 00                	push   $0x0
  8022c1:	6a 00                	push   $0x0
  8022c3:	6a 00                	push   $0x0
  8022c5:	6a 00                	push   $0x0
  8022c7:	6a 2b                	push   $0x2b
  8022c9:	e8 e7 fa ff ff       	call   801db5 <syscall>
  8022ce:	83 c4 18             	add    $0x18,%esp
}
  8022d1:	c9                   	leave  
  8022d2:	c3                   	ret    

008022d3 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  8022d3:	55                   	push   %ebp
  8022d4:	89 e5                	mov    %esp,%ebp
  8022d6:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  8022d9:	83 ec 04             	sub    $0x4,%esp
  8022dc:	68 38 38 80 00       	push   $0x803838
  8022e1:	68 0a 01 00 00       	push   $0x10a
  8022e6:	68 48 38 80 00       	push   $0x803848
  8022eb:	e8 39 e1 ff ff       	call   800429 <_panic>

008022f0 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  8022f0:	55                   	push   %ebp
  8022f1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  8022f3:	6a 00                	push   $0x0
  8022f5:	6a 00                	push   $0x0
  8022f7:	6a 00                	push   $0x0
  8022f9:	ff 75 0c             	pushl  0xc(%ebp)
  8022fc:	ff 75 08             	pushl  0x8(%ebp)
  8022ff:	6a 33                	push   $0x33
  802301:	e8 af fa ff ff       	call   801db5 <syscall>
  802306:	83 c4 18             	add    $0x18,%esp
	return;
  802309:	90                   	nop
}
  80230a:	c9                   	leave  
  80230b:	c3                   	ret    

0080230c <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  80230c:	55                   	push   %ebp
  80230d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  80230f:	6a 00                	push   $0x0
  802311:	6a 00                	push   $0x0
  802313:	6a 00                	push   $0x0
  802315:	ff 75 0c             	pushl  0xc(%ebp)
  802318:	ff 75 08             	pushl  0x8(%ebp)
  80231b:	6a 34                	push   $0x34
  80231d:	e8 93 fa ff ff       	call   801db5 <syscall>
  802322:	83 c4 18             	add    $0x18,%esp
	return ;
  802325:	90                   	nop
}
  802326:	c9                   	leave  
  802327:	c3                   	ret    

00802328 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802328:	55                   	push   %ebp
  802329:	89 e5                	mov    %esp,%ebp
  80232b:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  80232e:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  802335:	eb 36                	jmp    80236d <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  802337:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80233a:	c1 e0 04             	shl    $0x4,%eax
  80233d:	05 60 40 80 00       	add    $0x804060,%eax
  802342:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802348:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80234b:	c1 e0 04             	shl    $0x4,%eax
  80234e:	05 64 40 80 00       	add    $0x804064,%eax
  802353:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802359:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80235c:	c1 e0 04             	shl    $0x4,%eax
  80235f:	05 6c 40 80 00       	add    $0x80406c,%eax
  802364:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  80236a:	ff 45 fc             	incl   -0x4(%ebp)
  80236d:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  802371:	7e c4                	jle    802337 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802373:	90                   	nop
  802374:	c9                   	leave  
  802375:	c3                   	ret    

00802376 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  802376:	55                   	push   %ebp
  802377:	89 e5                	mov    %esp,%ebp
  802379:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  80237c:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802383:	eb 24                	jmp    8023a9 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802385:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802388:	c1 e0 04             	shl    $0x4,%eax
  80238b:	05 6c 40 80 00       	add    $0x80406c,%eax
  802390:	8b 00                	mov    (%eax),%eax
  802392:	83 ec 04             	sub    $0x4,%esp
  802395:	50                   	push   %eax
  802396:	ff 75 f4             	pushl  -0xc(%ebp)
  802399:	68 58 38 80 00       	push   $0x803858
  80239e:	e8 54 e3 ff ff       	call   8006f7 <cprintf>
  8023a3:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8023a6:	ff 45 f4             	incl   -0xc(%ebp)
  8023a9:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  8023ad:	7e d6                	jle    802385 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  8023af:	90                   	nop
  8023b0:	c9                   	leave  
  8023b1:	c3                   	ret    

008023b2 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  8023b2:	55                   	push   %ebp
  8023b3:	89 e5                	mov    %esp,%ebp
  8023b5:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  8023b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8023bb:	83 e8 0a             	sub    $0xa,%eax
  8023be:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  8023c1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8023c4:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  8023c7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8023ca:	8a 00                	mov    (%eax),%al
  8023cc:	0f b6 c0             	movzbl %al,%eax
  8023cf:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  8023d2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8023d5:	ba 01 00 00 00       	mov    $0x1,%edx
  8023da:	88 c1                	mov    %al,%cl
  8023dc:	d3 e2                	shl    %cl,%edx
  8023de:	89 d0                	mov    %edx,%eax

}
  8023e0:	c9                   	leave  
  8023e1:	c3                   	ret    

008023e2 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  8023e2:	55                   	push   %ebp
  8023e3:	89 e5                	mov    %esp,%ebp
  8023e5:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  8023e8:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8023ec:	75 0a                	jne    8023f8 <alloc_block+0x16>
  8023ee:	b8 00 00 00 00       	mov    $0x0,%eax
  8023f3:	e9 9e 04 00 00       	jmp    802896 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  8023f8:	8b 45 08             	mov    0x8(%ebp),%eax
  8023fb:	83 c0 0a             	add    $0xa,%eax
  8023fe:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802401:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802408:	eb 1e                	jmp    802428 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  80240a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80240d:	ba 01 00 00 00       	mov    $0x1,%edx
  802412:	88 c1                	mov    %al,%cl
  802414:	d3 e2                	shl    %cl,%edx
  802416:	89 d0                	mov    %edx,%eax
  802418:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80241b:	72 08                	jb     802425 <alloc_block+0x43>
			level=i;
  80241d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802420:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802423:	eb 09                	jmp    80242e <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802425:	ff 45 f0             	incl   -0x10(%ebp)
  802428:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  80242c:	7e dc                	jle    80240a <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  80242e:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802435:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802438:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  80243b:	eb 23                	jmp    802460 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  80243d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802440:	c1 e0 04             	shl    $0x4,%eax
  802443:	05 6c 40 80 00       	add    $0x80406c,%eax
  802448:	8b 00                	mov    (%eax),%eax
  80244a:	85 c0                	test   %eax,%eax
  80244c:	74 0f                	je     80245d <alloc_block+0x7b>
			found = 1;
  80244e:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  802455:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802458:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  80245b:	eb 09                	jmp    802466 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  80245d:	ff 45 e4             	incl   -0x1c(%ebp)
  802460:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  802464:	7e d7                	jle    80243d <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  802466:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80246a:	0f 85 4e 03 00 00    	jne    8027be <alloc_block+0x3dc>

		void *address = create_buddy_space();
  802470:	e8 f7 f2 ff ff       	call   80176c <create_buddy_space>
  802475:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  802478:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  80247c:	75 0a                	jne    802488 <alloc_block+0xa6>
  80247e:	b8 00 00 00 00       	mov    $0x0,%eax
  802483:	e9 0e 04 00 00       	jmp    802896 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  802488:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80248b:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  80248e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802491:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802494:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802497:	05 00 08 00 00       	add    $0x800,%eax
  80249c:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  80249f:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8024a2:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  8024a5:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8024a8:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  8024ac:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8024af:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  8024b2:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8024b5:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  8024b9:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8024bc:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  8024bf:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  8024c3:	75 14                	jne    8024d9 <alloc_block+0xf7>
  8024c5:	83 ec 04             	sub    $0x4,%esp
  8024c8:	68 68 38 80 00       	push   $0x803868
  8024cd:	6a 5a                	push   $0x5a
  8024cf:	68 8b 38 80 00       	push   $0x80388b
  8024d4:	e8 50 df ff ff       	call   800429 <_panic>
  8024d9:	8b 15 10 41 80 00    	mov    0x804110,%edx
  8024df:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8024e2:	89 50 02             	mov    %edx,0x2(%eax)
  8024e5:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8024e8:	8b 40 02             	mov    0x2(%eax),%eax
  8024eb:	85 c0                	test   %eax,%eax
  8024ed:	74 0d                	je     8024fc <alloc_block+0x11a>
  8024ef:	a1 10 41 80 00       	mov    0x804110,%eax
  8024f4:	8b 55 cc             	mov    -0x34(%ebp),%edx
  8024f7:	89 50 06             	mov    %edx,0x6(%eax)
  8024fa:	eb 08                	jmp    802504 <alloc_block+0x122>
  8024fc:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8024ff:	a3 14 41 80 00       	mov    %eax,0x804114
  802504:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802507:	a3 10 41 80 00       	mov    %eax,0x804110
  80250c:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80250f:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802516:	a1 1c 41 80 00       	mov    0x80411c,%eax
  80251b:	40                   	inc    %eax
  80251c:	a3 1c 41 80 00       	mov    %eax,0x80411c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  802521:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802525:	75 14                	jne    80253b <alloc_block+0x159>
  802527:	83 ec 04             	sub    $0x4,%esp
  80252a:	68 68 38 80 00       	push   $0x803868
  80252f:	6a 5b                	push   $0x5b
  802531:	68 8b 38 80 00       	push   $0x80388b
  802536:	e8 ee de ff ff       	call   800429 <_panic>
  80253b:	8b 15 10 41 80 00    	mov    0x804110,%edx
  802541:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802544:	89 50 02             	mov    %edx,0x2(%eax)
  802547:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80254a:	8b 40 02             	mov    0x2(%eax),%eax
  80254d:	85 c0                	test   %eax,%eax
  80254f:	74 0d                	je     80255e <alloc_block+0x17c>
  802551:	a1 10 41 80 00       	mov    0x804110,%eax
  802556:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802559:	89 50 06             	mov    %edx,0x6(%eax)
  80255c:	eb 08                	jmp    802566 <alloc_block+0x184>
  80255e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802561:	a3 14 41 80 00       	mov    %eax,0x804114
  802566:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802569:	a3 10 41 80 00       	mov    %eax,0x804110
  80256e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802571:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802578:	a1 1c 41 80 00       	mov    0x80411c,%eax
  80257d:	40                   	inc    %eax
  80257e:	a3 1c 41 80 00       	mov    %eax,0x80411c
		first_free_level=BUDDY_UPPER_LEVEL;
  802583:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  80258a:	e9 2f 02 00 00       	jmp    8027be <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  80258f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802592:	c1 e0 04             	shl    $0x4,%eax
  802595:	05 60 40 80 00       	add    $0x804060,%eax
  80259a:	8b 00                	mov    (%eax),%eax
  80259c:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  80259f:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  8025a3:	75 14                	jne    8025b9 <alloc_block+0x1d7>
  8025a5:	83 ec 04             	sub    $0x4,%esp
  8025a8:	68 a3 38 80 00       	push   $0x8038a3
  8025ad:	6a 62                	push   $0x62
  8025af:	68 8b 38 80 00       	push   $0x80388b
  8025b4:	e8 70 de ff ff       	call   800429 <_panic>
  8025b9:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025bc:	8b 40 02             	mov    0x2(%eax),%eax
  8025bf:	85 c0                	test   %eax,%eax
  8025c1:	74 11                	je     8025d4 <alloc_block+0x1f2>
  8025c3:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025c6:	8b 40 02             	mov    0x2(%eax),%eax
  8025c9:	8b 55 c8             	mov    -0x38(%ebp),%edx
  8025cc:	8b 52 06             	mov    0x6(%edx),%edx
  8025cf:	89 50 06             	mov    %edx,0x6(%eax)
  8025d2:	eb 14                	jmp    8025e8 <alloc_block+0x206>
  8025d4:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025d7:	8b 40 06             	mov    0x6(%eax),%eax
  8025da:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8025dd:	c1 e2 04             	shl    $0x4,%edx
  8025e0:	81 c2 64 40 80 00    	add    $0x804064,%edx
  8025e6:	89 02                	mov    %eax,(%edx)
  8025e8:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025eb:	8b 40 06             	mov    0x6(%eax),%eax
  8025ee:	85 c0                	test   %eax,%eax
  8025f0:	74 11                	je     802603 <alloc_block+0x221>
  8025f2:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025f5:	8b 40 06             	mov    0x6(%eax),%eax
  8025f8:	8b 55 c8             	mov    -0x38(%ebp),%edx
  8025fb:	8b 52 02             	mov    0x2(%edx),%edx
  8025fe:	89 50 02             	mov    %edx,0x2(%eax)
  802601:	eb 14                	jmp    802617 <alloc_block+0x235>
  802603:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802606:	8b 40 02             	mov    0x2(%eax),%eax
  802609:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80260c:	c1 e2 04             	shl    $0x4,%edx
  80260f:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802615:	89 02                	mov    %eax,(%edx)
  802617:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80261a:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802621:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802624:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80262b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80262e:	c1 e0 04             	shl    $0x4,%eax
  802631:	05 6c 40 80 00       	add    $0x80406c,%eax
  802636:	8b 00                	mov    (%eax),%eax
  802638:	8d 50 ff             	lea    -0x1(%eax),%edx
  80263b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80263e:	c1 e0 04             	shl    $0x4,%eax
  802641:	05 6c 40 80 00       	add    $0x80406c,%eax
  802646:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  802648:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80264b:	48                   	dec    %eax
  80264c:	ba 01 00 00 00       	mov    $0x1,%edx
  802651:	88 c1                	mov    %al,%cl
  802653:	d3 e2                	shl    %cl,%edx
  802655:	89 d0                	mov    %edx,%eax
  802657:	89 c2                	mov    %eax,%edx
  802659:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80265c:	31 d0                	xor    %edx,%eax
  80265e:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  802661:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802664:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  802667:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80266a:	8d 50 ff             	lea    -0x1(%eax),%edx
  80266d:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802670:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  802672:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802675:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  802679:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80267c:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802680:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802683:	8d 50 ff             	lea    -0x1(%eax),%edx
  802686:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802689:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  80268b:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  80268f:	75 14                	jne    8026a5 <alloc_block+0x2c3>
  802691:	83 ec 04             	sub    $0x4,%esp
  802694:	68 68 38 80 00       	push   $0x803868
  802699:	6a 69                	push   $0x69
  80269b:	68 8b 38 80 00       	push   $0x80388b
  8026a0:	e8 84 dd ff ff       	call   800429 <_panic>
  8026a5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026a8:	48                   	dec    %eax
  8026a9:	c1 e0 04             	shl    $0x4,%eax
  8026ac:	05 60 40 80 00       	add    $0x804060,%eax
  8026b1:	8b 10                	mov    (%eax),%edx
  8026b3:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8026b6:	89 50 02             	mov    %edx,0x2(%eax)
  8026b9:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8026bc:	8b 40 02             	mov    0x2(%eax),%eax
  8026bf:	85 c0                	test   %eax,%eax
  8026c1:	74 16                	je     8026d9 <alloc_block+0x2f7>
  8026c3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026c6:	48                   	dec    %eax
  8026c7:	c1 e0 04             	shl    $0x4,%eax
  8026ca:	05 60 40 80 00       	add    $0x804060,%eax
  8026cf:	8b 00                	mov    (%eax),%eax
  8026d1:	8b 55 c0             	mov    -0x40(%ebp),%edx
  8026d4:	89 50 06             	mov    %edx,0x6(%eax)
  8026d7:	eb 12                	jmp    8026eb <alloc_block+0x309>
  8026d9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026dc:	48                   	dec    %eax
  8026dd:	c1 e0 04             	shl    $0x4,%eax
  8026e0:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  8026e6:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8026e9:	89 02                	mov    %eax,(%edx)
  8026eb:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026ee:	48                   	dec    %eax
  8026ef:	c1 e0 04             	shl    $0x4,%eax
  8026f2:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  8026f8:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8026fb:	89 02                	mov    %eax,(%edx)
  8026fd:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802700:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802707:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80270a:	48                   	dec    %eax
  80270b:	89 c2                	mov    %eax,%edx
  80270d:	c1 e2 04             	shl    $0x4,%edx
  802710:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802716:	8b 12                	mov    (%edx),%edx
  802718:	42                   	inc    %edx
  802719:	c1 e0 04             	shl    $0x4,%eax
  80271c:	05 6c 40 80 00       	add    $0x80406c,%eax
  802721:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  802723:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802727:	75 14                	jne    80273d <alloc_block+0x35b>
  802729:	83 ec 04             	sub    $0x4,%esp
  80272c:	68 68 38 80 00       	push   $0x803868
  802731:	6a 6a                	push   $0x6a
  802733:	68 8b 38 80 00       	push   $0x80388b
  802738:	e8 ec dc ff ff       	call   800429 <_panic>
  80273d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802740:	48                   	dec    %eax
  802741:	c1 e0 04             	shl    $0x4,%eax
  802744:	05 60 40 80 00       	add    $0x804060,%eax
  802749:	8b 10                	mov    (%eax),%edx
  80274b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80274e:	89 50 02             	mov    %edx,0x2(%eax)
  802751:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802754:	8b 40 02             	mov    0x2(%eax),%eax
  802757:	85 c0                	test   %eax,%eax
  802759:	74 16                	je     802771 <alloc_block+0x38f>
  80275b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80275e:	48                   	dec    %eax
  80275f:	c1 e0 04             	shl    $0x4,%eax
  802762:	05 60 40 80 00       	add    $0x804060,%eax
  802767:	8b 00                	mov    (%eax),%eax
  802769:	8b 55 c8             	mov    -0x38(%ebp),%edx
  80276c:	89 50 06             	mov    %edx,0x6(%eax)
  80276f:	eb 12                	jmp    802783 <alloc_block+0x3a1>
  802771:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802774:	48                   	dec    %eax
  802775:	c1 e0 04             	shl    $0x4,%eax
  802778:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  80277e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802781:	89 02                	mov    %eax,(%edx)
  802783:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802786:	48                   	dec    %eax
  802787:	c1 e0 04             	shl    $0x4,%eax
  80278a:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802790:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802793:	89 02                	mov    %eax,(%edx)
  802795:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802798:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80279f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8027a2:	48                   	dec    %eax
  8027a3:	89 c2                	mov    %eax,%edx
  8027a5:	c1 e2 04             	shl    $0x4,%edx
  8027a8:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  8027ae:	8b 12                	mov    (%edx),%edx
  8027b0:	42                   	inc    %edx
  8027b1:	c1 e0 04             	shl    $0x4,%eax
  8027b4:	05 6c 40 80 00       	add    $0x80406c,%eax
  8027b9:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  8027bb:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  8027be:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8027c1:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8027c4:	0f 87 c5 fd ff ff    	ja     80258f <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  8027ca:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8027cd:	c1 e0 04             	shl    $0x4,%eax
  8027d0:	05 60 40 80 00       	add    $0x804060,%eax
  8027d5:	8b 00                	mov    (%eax),%eax
  8027d7:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  8027da:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  8027de:	75 14                	jne    8027f4 <alloc_block+0x412>
  8027e0:	83 ec 04             	sub    $0x4,%esp
  8027e3:	68 a3 38 80 00       	push   $0x8038a3
  8027e8:	6a 6e                	push   $0x6e
  8027ea:	68 8b 38 80 00       	push   $0x80388b
  8027ef:	e8 35 dc ff ff       	call   800429 <_panic>
  8027f4:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8027f7:	8b 40 02             	mov    0x2(%eax),%eax
  8027fa:	85 c0                	test   %eax,%eax
  8027fc:	74 11                	je     80280f <alloc_block+0x42d>
  8027fe:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802801:	8b 40 02             	mov    0x2(%eax),%eax
  802804:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802807:	8b 52 06             	mov    0x6(%edx),%edx
  80280a:	89 50 06             	mov    %edx,0x6(%eax)
  80280d:	eb 14                	jmp    802823 <alloc_block+0x441>
  80280f:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802812:	8b 40 06             	mov    0x6(%eax),%eax
  802815:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802818:	c1 e2 04             	shl    $0x4,%edx
  80281b:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802821:	89 02                	mov    %eax,(%edx)
  802823:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802826:	8b 40 06             	mov    0x6(%eax),%eax
  802829:	85 c0                	test   %eax,%eax
  80282b:	74 11                	je     80283e <alloc_block+0x45c>
  80282d:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802830:	8b 40 06             	mov    0x6(%eax),%eax
  802833:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802836:	8b 52 02             	mov    0x2(%edx),%edx
  802839:	89 50 02             	mov    %edx,0x2(%eax)
  80283c:	eb 14                	jmp    802852 <alloc_block+0x470>
  80283e:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802841:	8b 40 02             	mov    0x2(%eax),%eax
  802844:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802847:	c1 e2 04             	shl    $0x4,%edx
  80284a:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802850:	89 02                	mov    %eax,(%edx)
  802852:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802855:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80285c:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80285f:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802866:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802869:	c1 e0 04             	shl    $0x4,%eax
  80286c:	05 6c 40 80 00       	add    $0x80406c,%eax
  802871:	8b 00                	mov    (%eax),%eax
  802873:	8d 50 ff             	lea    -0x1(%eax),%edx
  802876:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802879:	c1 e0 04             	shl    $0x4,%eax
  80287c:	05 6c 40 80 00       	add    $0x80406c,%eax
  802881:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  802883:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802886:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  80288a:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80288d:	83 c0 0a             	add    $0xa,%eax
  802890:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  802893:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  802896:	c9                   	leave  
  802897:	c3                   	ret    

00802898 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  802898:	55                   	push   %ebp
  802899:	89 e5                	mov    %esp,%ebp
  80289b:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  80289e:	8b 45 08             	mov    0x8(%ebp),%eax
  8028a1:	83 e8 0a             	sub    $0xa,%eax
  8028a4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  8028a7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028aa:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  8028ad:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028b0:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  8028b4:	e9 1a 01 00 00       	jmp    8029d3 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  8028b9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028bc:	83 c0 0a             	add    $0xa,%eax
  8028bf:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  8028c2:	ff 75 ec             	pushl  -0x14(%ebp)
  8028c5:	e8 e8 fa ff ff       	call   8023b2 <get_block_size>
  8028ca:	83 c4 04             	add    $0x4,%esp
  8028cd:	33 45 f4             	xor    -0xc(%ebp),%eax
  8028d0:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  8028d3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8028d6:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  8028d9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028dc:	8a 40 01             	mov    0x1(%eax),%al
  8028df:	3c 01                	cmp    $0x1,%al
  8028e1:	0f 85 f9 00 00 00    	jne    8029e0 <free_block+0x148>
  8028e7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028ea:	8a 10                	mov    (%eax),%dl
  8028ec:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028ef:	8a 00                	mov    (%eax),%al
  8028f1:	38 c2                	cmp    %al,%dl
  8028f3:	0f 85 e7 00 00 00    	jne    8029e0 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  8028f9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8028fc:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8028ff:	73 06                	jae    802907 <free_block+0x6f>
  802901:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802904:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  802907:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80290b:	75 17                	jne    802924 <free_block+0x8c>
  80290d:	83 ec 04             	sub    $0x4,%esp
  802910:	68 a3 38 80 00       	push   $0x8038a3
  802915:	68 83 00 00 00       	push   $0x83
  80291a:	68 8b 38 80 00       	push   $0x80388b
  80291f:	e8 05 db ff ff       	call   800429 <_panic>
  802924:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802927:	8b 40 02             	mov    0x2(%eax),%eax
  80292a:	85 c0                	test   %eax,%eax
  80292c:	74 11                	je     80293f <free_block+0xa7>
  80292e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802931:	8b 40 02             	mov    0x2(%eax),%eax
  802934:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802937:	8b 52 06             	mov    0x6(%edx),%edx
  80293a:	89 50 06             	mov    %edx,0x6(%eax)
  80293d:	eb 19                	jmp    802958 <free_block+0xc0>
  80293f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802942:	8a 00                	mov    (%eax),%al
  802944:	0f b6 d0             	movzbl %al,%edx
  802947:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80294a:	8b 40 06             	mov    0x6(%eax),%eax
  80294d:	c1 e2 04             	shl    $0x4,%edx
  802950:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802956:	89 02                	mov    %eax,(%edx)
  802958:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80295b:	8b 40 06             	mov    0x6(%eax),%eax
  80295e:	85 c0                	test   %eax,%eax
  802960:	74 11                	je     802973 <free_block+0xdb>
  802962:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802965:	8b 40 06             	mov    0x6(%eax),%eax
  802968:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80296b:	8b 52 02             	mov    0x2(%edx),%edx
  80296e:	89 50 02             	mov    %edx,0x2(%eax)
  802971:	eb 19                	jmp    80298c <free_block+0xf4>
  802973:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802976:	8a 00                	mov    (%eax),%al
  802978:	0f b6 d0             	movzbl %al,%edx
  80297b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80297e:	8b 40 02             	mov    0x2(%eax),%eax
  802981:	c1 e2 04             	shl    $0x4,%edx
  802984:	81 c2 60 40 80 00    	add    $0x804060,%edx
  80298a:	89 02                	mov    %eax,(%edx)
  80298c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80298f:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802996:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802999:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8029a0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029a3:	8a 00                	mov    (%eax),%al
  8029a5:	0f b6 c0             	movzbl %al,%eax
  8029a8:	89 c2                	mov    %eax,%edx
  8029aa:	c1 e2 04             	shl    $0x4,%edx
  8029ad:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  8029b3:	8b 12                	mov    (%edx),%edx
  8029b5:	4a                   	dec    %edx
  8029b6:	c1 e0 04             	shl    $0x4,%eax
  8029b9:	05 6c 40 80 00       	add    $0x80406c,%eax
  8029be:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  8029c0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029c3:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  8029c6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029c9:	8a 00                	mov    (%eax),%al
  8029cb:	8d 50 01             	lea    0x1(%eax),%edx
  8029ce:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029d1:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  8029d3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029d6:	8a 00                	mov    (%eax),%al
  8029d8:	3c 0b                	cmp    $0xb,%al
  8029da:	0f 86 d9 fe ff ff    	jbe    8028b9 <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  8029e0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029e3:	8a 00                	mov    (%eax),%al
  8029e5:	3c 0b                	cmp    $0xb,%al
  8029e7:	76 1c                	jbe    802a05 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  8029e9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029ec:	83 c0 0a             	add    $0xa,%eax
  8029ef:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  8029f2:	83 ec 0c             	sub    $0xc,%esp
  8029f5:	ff 75 e0             	pushl  -0x20(%ebp)
  8029f8:	e8 b9 ed ff ff       	call   8017b6 <delete_buddy_space>
  8029fd:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  802a00:	e9 af 00 00 00       	jmp    802ab4 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  802a05:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  802a09:	75 17                	jne    802a22 <free_block+0x18a>
  802a0b:	83 ec 04             	sub    $0x4,%esp
  802a0e:	68 68 38 80 00       	push   $0x803868
  802a13:	68 8d 00 00 00       	push   $0x8d
  802a18:	68 8b 38 80 00       	push   $0x80388b
  802a1d:	e8 07 da ff ff       	call   800429 <_panic>
  802a22:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a25:	8a 00                	mov    (%eax),%al
  802a27:	0f b6 c0             	movzbl %al,%eax
  802a2a:	c1 e0 04             	shl    $0x4,%eax
  802a2d:	05 60 40 80 00       	add    $0x804060,%eax
  802a32:	8b 10                	mov    (%eax),%edx
  802a34:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a37:	89 50 02             	mov    %edx,0x2(%eax)
  802a3a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a3d:	8b 40 02             	mov    0x2(%eax),%eax
  802a40:	85 c0                	test   %eax,%eax
  802a42:	74 1a                	je     802a5e <free_block+0x1c6>
  802a44:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a47:	8a 00                	mov    (%eax),%al
  802a49:	0f b6 c0             	movzbl %al,%eax
  802a4c:	c1 e0 04             	shl    $0x4,%eax
  802a4f:	05 60 40 80 00       	add    $0x804060,%eax
  802a54:	8b 00                	mov    (%eax),%eax
  802a56:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802a59:	89 50 06             	mov    %edx,0x6(%eax)
  802a5c:	eb 16                	jmp    802a74 <free_block+0x1dc>
  802a5e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a61:	8a 00                	mov    (%eax),%al
  802a63:	0f b6 c0             	movzbl %al,%eax
  802a66:	c1 e0 04             	shl    $0x4,%eax
  802a69:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802a6f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a72:	89 02                	mov    %eax,(%edx)
  802a74:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a77:	8a 00                	mov    (%eax),%al
  802a79:	0f b6 c0             	movzbl %al,%eax
  802a7c:	c1 e0 04             	shl    $0x4,%eax
  802a7f:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802a85:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a88:	89 02                	mov    %eax,(%edx)
  802a8a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a8d:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802a94:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a97:	8a 00                	mov    (%eax),%al
  802a99:	0f b6 c0             	movzbl %al,%eax
  802a9c:	89 c2                	mov    %eax,%edx
  802a9e:	c1 e2 04             	shl    $0x4,%edx
  802aa1:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802aa7:	8b 12                	mov    (%edx),%edx
  802aa9:	42                   	inc    %edx
  802aaa:	c1 e0 04             	shl    $0x4,%eax
  802aad:	05 6c 40 80 00       	add    $0x80406c,%eax
  802ab2:	89 10                	mov    %edx,(%eax)
}
  802ab4:	90                   	nop
  802ab5:	c9                   	leave  
  802ab6:	c3                   	ret    

00802ab7 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  802ab7:	55                   	push   %ebp
  802ab8:	89 e5                	mov    %esp,%ebp
  802aba:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	uint32 address = (uint32) va - META_DATA_SIZE;
  802abd:	8b 45 08             	mov    0x8(%ebp),%eax
  802ac0:	83 e8 0a             	sub    $0xa,%eax
  802ac3:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
  802ac6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ac9:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 real_size= newSize+META_DATA_SIZE;
  802acc:	8b 45 0c             	mov    0xc(%ebp),%eax
  802acf:	83 c0 0a             	add    $0xa,%eax
  802ad2:	89 45 dc             	mov    %eax,-0x24(%ebp)
	int needed_level;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  802ad5:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802adc:	eb 1e                	jmp    802afc <realloc_block+0x45>
		if(BLOCK_SIZE(i)>=real_size){
  802ade:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ae1:	ba 01 00 00 00       	mov    $0x1,%edx
  802ae6:	88 c1                	mov    %al,%cl
  802ae8:	d3 e2                	shl    %cl,%edx
  802aea:	89 d0                	mov    %edx,%eax
  802aec:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  802aef:	72 08                	jb     802af9 <realloc_block+0x42>
			needed_level=i;
  802af1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802af4:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802af7:	eb 09                	jmp    802b02 <realloc_block+0x4b>
	//panic("realloc_block() Not implemented yet");
	uint32 address = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
	uint32 real_size= newSize+META_DATA_SIZE;
	int needed_level;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  802af9:	ff 45 f0             	incl   -0x10(%ebp)
  802afc:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802b00:	7e dc                	jle    802ade <realloc_block+0x27>
		if(BLOCK_SIZE(i)>=real_size){
			needed_level=i;
			break;
		}
	}
	if(needed_level<=cur->level){
  802b02:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802b05:	8a 00                	mov    (%eax),%al
  802b07:	0f b6 c0             	movzbl %al,%eax
  802b0a:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802b0d:	0f 8c 0b 01 00 00    	jl     802c1e <realloc_block+0x167>
		while(cur->level>needed_level){
  802b13:	e9 ed 00 00 00       	jmp    802c05 <realloc_block+0x14e>
			uint32 baddress= (address^BLOCK_SIZE(((cur->level)-1)));
  802b18:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802b1b:	8a 00                	mov    (%eax),%al
  802b1d:	0f b6 c0             	movzbl %al,%eax
  802b20:	48                   	dec    %eax
  802b21:	ba 01 00 00 00       	mov    $0x1,%edx
  802b26:	88 c1                	mov    %al,%cl
  802b28:	d3 e2                	shl    %cl,%edx
  802b2a:	89 d0                	mov    %edx,%eax
  802b2c:	33 45 e4             	xor    -0x1c(%ebp),%eax
  802b2f:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)baddress;
  802b32:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802b35:	89 45 d4             	mov    %eax,-0x2c(%ebp)
			cur->level--;
  802b38:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802b3b:	8a 00                	mov    (%eax),%al
  802b3d:	8d 50 ff             	lea    -0x1(%eax),%edx
  802b40:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802b43:	88 10                	mov    %dl,(%eax)
			buddy->level=cur->level;
  802b45:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802b48:	8a 10                	mov    (%eax),%dl
  802b4a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b4d:	88 10                	mov    %dl,(%eax)
			buddy->is_free=1;
  802b4f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b52:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
  802b56:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802b5a:	75 17                	jne    802b73 <realloc_block+0xbc>
  802b5c:	83 ec 04             	sub    $0x4,%esp
  802b5f:	68 68 38 80 00       	push   $0x803868
  802b64:	68 ae 00 00 00       	push   $0xae
  802b69:	68 8b 38 80 00       	push   $0x80388b
  802b6e:	e8 b6 d8 ff ff       	call   800429 <_panic>
  802b73:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b76:	8a 00                	mov    (%eax),%al
  802b78:	0f b6 c0             	movzbl %al,%eax
  802b7b:	c1 e0 04             	shl    $0x4,%eax
  802b7e:	05 60 40 80 00       	add    $0x804060,%eax
  802b83:	8b 10                	mov    (%eax),%edx
  802b85:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b88:	89 50 02             	mov    %edx,0x2(%eax)
  802b8b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b8e:	8b 40 02             	mov    0x2(%eax),%eax
  802b91:	85 c0                	test   %eax,%eax
  802b93:	74 1a                	je     802baf <realloc_block+0xf8>
  802b95:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b98:	8a 00                	mov    (%eax),%al
  802b9a:	0f b6 c0             	movzbl %al,%eax
  802b9d:	c1 e0 04             	shl    $0x4,%eax
  802ba0:	05 60 40 80 00       	add    $0x804060,%eax
  802ba5:	8b 00                	mov    (%eax),%eax
  802ba7:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802baa:	89 50 06             	mov    %edx,0x6(%eax)
  802bad:	eb 16                	jmp    802bc5 <realloc_block+0x10e>
  802baf:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bb2:	8a 00                	mov    (%eax),%al
  802bb4:	0f b6 c0             	movzbl %al,%eax
  802bb7:	c1 e0 04             	shl    $0x4,%eax
  802bba:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802bc0:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bc3:	89 02                	mov    %eax,(%edx)
  802bc5:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bc8:	8a 00                	mov    (%eax),%al
  802bca:	0f b6 c0             	movzbl %al,%eax
  802bcd:	c1 e0 04             	shl    $0x4,%eax
  802bd0:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802bd6:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bd9:	89 02                	mov    %eax,(%edx)
  802bdb:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bde:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802be5:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802be8:	8a 00                	mov    (%eax),%al
  802bea:	0f b6 c0             	movzbl %al,%eax
  802bed:	89 c2                	mov    %eax,%edx
  802bef:	c1 e2 04             	shl    $0x4,%edx
  802bf2:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802bf8:	8b 12                	mov    (%edx),%edx
  802bfa:	42                   	inc    %edx
  802bfb:	c1 e0 04             	shl    $0x4,%eax
  802bfe:	05 6c 40 80 00       	add    $0x80406c,%eax
  802c03:	89 10                	mov    %edx,(%eax)
			needed_level=i;
			break;
		}
	}
	if(needed_level<=cur->level){
		while(cur->level>needed_level){
  802c05:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802c08:	8a 00                	mov    (%eax),%al
  802c0a:	0f b6 c0             	movzbl %al,%eax
  802c0d:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802c10:	0f 8f 02 ff ff ff    	jg     802b18 <realloc_block+0x61>
			cur->level--;
			buddy->level=cur->level;
			buddy->is_free=1;
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
		}
		return va;
  802c16:	8b 45 08             	mov    0x8(%ebp),%eax
  802c19:	e9 11 02 00 00       	jmp    802e2f <realloc_block+0x378>
	}
	uint32 check_address=address;
  802c1e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802c21:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int check_level=cur->level;
  802c24:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802c27:	8a 00                	mov    (%eax),%al
  802c29:	0f b6 c0             	movzbl %al,%eax
  802c2c:	89 45 e8             	mov    %eax,-0x18(%ebp)
	while(check_level<needed_level){
  802c2f:	eb 42                	jmp    802c73 <realloc_block+0x1bc>
		uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  802c31:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802c34:	ba 01 00 00 00       	mov    $0x1,%edx
  802c39:	88 c1                	mov    %al,%cl
  802c3b:	d3 e2                	shl    %cl,%edx
  802c3d:	89 d0                	mov    %edx,%eax
  802c3f:	33 45 ec             	xor    -0x14(%ebp),%eax
  802c42:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  802c45:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802c48:	89 45 cc             	mov    %eax,-0x34(%ebp)
		if(buddy->is_free==1 && buddy->level==check_level){
  802c4b:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802c4e:	8a 40 01             	mov    0x1(%eax),%al
  802c51:	3c 01                	cmp    $0x1,%al
  802c53:	75 26                	jne    802c7b <realloc_block+0x1c4>
  802c55:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802c58:	8a 00                	mov    (%eax),%al
  802c5a:	0f b6 c0             	movzbl %al,%eax
  802c5d:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  802c60:	75 19                	jne    802c7b <realloc_block+0x1c4>
			if(buddy_address<check_address) check_address=buddy_address;
  802c62:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802c65:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802c68:	73 06                	jae    802c70 <realloc_block+0x1b9>
  802c6a:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802c6d:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  802c70:	ff 45 e8             	incl   -0x18(%ebp)
		}
		return va;
	}
	uint32 check_address=address;
	int check_level=cur->level;
	while(check_level<needed_level){
  802c73:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802c76:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802c79:	7c b6                	jl     802c31 <realloc_block+0x17a>
			check_level++;
		}
		else break;

	}
	if(check_level==needed_level){
  802c7b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802c7e:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802c81:	0f 85 56 01 00 00    	jne    802ddd <realloc_block+0x326>
		check_address=address;
  802c87:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802c8a:	89 45 ec             	mov    %eax,-0x14(%ebp)
		check_level=cur->level;
  802c8d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802c90:	8a 00                	mov    (%eax),%al
  802c92:	0f b6 c0             	movzbl %al,%eax
  802c95:	89 45 e8             	mov    %eax,-0x18(%ebp)
		while(check_level<needed_level){
  802c98:	e9 e4 00 00 00       	jmp    802d81 <realloc_block+0x2ca>
			uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  802c9d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802ca0:	ba 01 00 00 00       	mov    $0x1,%edx
  802ca5:	88 c1                	mov    %al,%cl
  802ca7:	d3 e2                	shl    %cl,%edx
  802ca9:	89 d0                	mov    %edx,%eax
  802cab:	33 45 ec             	xor    -0x14(%ebp),%eax
  802cae:	89 45 c8             	mov    %eax,-0x38(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  802cb1:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802cb4:	89 45 c4             	mov    %eax,-0x3c(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  802cb7:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  802cbb:	75 17                	jne    802cd4 <realloc_block+0x21d>
  802cbd:	83 ec 04             	sub    $0x4,%esp
  802cc0:	68 a3 38 80 00       	push   $0x8038a3
  802cc5:	68 c4 00 00 00       	push   $0xc4
  802cca:	68 8b 38 80 00       	push   $0x80388b
  802ccf:	e8 55 d7 ff ff       	call   800429 <_panic>
  802cd4:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802cd7:	8b 40 02             	mov    0x2(%eax),%eax
  802cda:	85 c0                	test   %eax,%eax
  802cdc:	74 11                	je     802cef <realloc_block+0x238>
  802cde:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802ce1:	8b 40 02             	mov    0x2(%eax),%eax
  802ce4:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802ce7:	8b 52 06             	mov    0x6(%edx),%edx
  802cea:	89 50 06             	mov    %edx,0x6(%eax)
  802ced:	eb 19                	jmp    802d08 <realloc_block+0x251>
  802cef:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802cf2:	8a 00                	mov    (%eax),%al
  802cf4:	0f b6 d0             	movzbl %al,%edx
  802cf7:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802cfa:	8b 40 06             	mov    0x6(%eax),%eax
  802cfd:	c1 e2 04             	shl    $0x4,%edx
  802d00:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802d06:	89 02                	mov    %eax,(%edx)
  802d08:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d0b:	8b 40 06             	mov    0x6(%eax),%eax
  802d0e:	85 c0                	test   %eax,%eax
  802d10:	74 11                	je     802d23 <realloc_block+0x26c>
  802d12:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d15:	8b 40 06             	mov    0x6(%eax),%eax
  802d18:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802d1b:	8b 52 02             	mov    0x2(%edx),%edx
  802d1e:	89 50 02             	mov    %edx,0x2(%eax)
  802d21:	eb 19                	jmp    802d3c <realloc_block+0x285>
  802d23:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d26:	8a 00                	mov    (%eax),%al
  802d28:	0f b6 d0             	movzbl %al,%edx
  802d2b:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d2e:	8b 40 02             	mov    0x2(%eax),%eax
  802d31:	c1 e2 04             	shl    $0x4,%edx
  802d34:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802d3a:	89 02                	mov    %eax,(%edx)
  802d3c:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d3f:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802d46:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d49:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802d50:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d53:	8a 00                	mov    (%eax),%al
  802d55:	0f b6 c0             	movzbl %al,%eax
  802d58:	89 c2                	mov    %eax,%edx
  802d5a:	c1 e2 04             	shl    $0x4,%edx
  802d5d:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802d63:	8b 12                	mov    (%edx),%edx
  802d65:	4a                   	dec    %edx
  802d66:	c1 e0 04             	shl    $0x4,%eax
  802d69:	05 6c 40 80 00       	add    $0x80406c,%eax
  802d6e:	89 10                	mov    %edx,(%eax)
			if(buddy_address<check_address) check_address=buddy_address;
  802d70:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d73:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802d76:	73 06                	jae    802d7e <realloc_block+0x2c7>
  802d78:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d7b:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  802d7e:	ff 45 e8             	incl   -0x18(%ebp)

	}
	if(check_level==needed_level){
		check_address=address;
		check_level=cur->level;
		while(check_level<needed_level){
  802d81:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802d84:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802d87:	0f 8c 10 ff ff ff    	jl     802c9d <realloc_block+0x1e6>
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
			if(buddy_address<check_address) check_address=buddy_address;
			check_level++;
		}
		void *ret_address= (void *)(check_address+META_DATA_SIZE);
  802d8d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d90:	83 c0 0a             	add    $0xa,%eax
  802d93:	89 45 c0             	mov    %eax,-0x40(%ebp)
		if(va!=ret_address) memmove(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  802d96:	8b 45 08             	mov    0x8(%ebp),%eax
  802d99:	3b 45 c0             	cmp    -0x40(%ebp),%eax
  802d9c:	74 23                	je     802dc1 <realloc_block+0x30a>
  802d9e:	83 ec 0c             	sub    $0xc,%esp
  802da1:	ff 75 08             	pushl  0x8(%ebp)
  802da4:	e8 09 f6 ff ff       	call   8023b2 <get_block_size>
  802da9:	83 c4 10             	add    $0x10,%esp
  802dac:	83 e8 0a             	sub    $0xa,%eax
  802daf:	83 ec 04             	sub    $0x4,%esp
  802db2:	50                   	push   %eax
  802db3:	ff 75 08             	pushl  0x8(%ebp)
  802db6:	ff 75 c0             	pushl  -0x40(%ebp)
  802db9:	e8 1b e3 ff ff       	call   8010d9 <memmove>
  802dbe:	83 c4 10             	add    $0x10,%esp
		struct BlockMetaData *final = (struct BlockMetaData *) check_address;
  802dc1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802dc4:	89 45 bc             	mov    %eax,-0x44(%ebp)
		final->level=needed_level;
  802dc7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802dca:	88 c2                	mov    %al,%dl
  802dcc:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802dcf:	88 10                	mov    %dl,(%eax)
		final->is_free=0;
  802dd1:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802dd4:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		return ret_address;
  802dd8:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802ddb:	eb 52                	jmp    802e2f <realloc_block+0x378>
	}
	void *ret_address=alloc_block(newSize);
  802ddd:	83 ec 0c             	sub    $0xc,%esp
  802de0:	ff 75 0c             	pushl  0xc(%ebp)
  802de3:	e8 fa f5 ff ff       	call   8023e2 <alloc_block>
  802de8:	83 c4 10             	add    $0x10,%esp
  802deb:	89 45 b8             	mov    %eax,-0x48(%ebp)
	if(ret_address!=NULL){
  802dee:	83 7d b8 00          	cmpl   $0x0,-0x48(%ebp)
  802df2:	74 36                	je     802e2a <realloc_block+0x373>
		memcpy(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  802df4:	83 ec 0c             	sub    $0xc,%esp
  802df7:	ff 75 08             	pushl  0x8(%ebp)
  802dfa:	e8 b3 f5 ff ff       	call   8023b2 <get_block_size>
  802dff:	83 c4 10             	add    $0x10,%esp
  802e02:	83 e8 0a             	sub    $0xa,%eax
  802e05:	83 ec 04             	sub    $0x4,%esp
  802e08:	50                   	push   %eax
  802e09:	ff 75 08             	pushl  0x8(%ebp)
  802e0c:	ff 75 b8             	pushl  -0x48(%ebp)
  802e0f:	e8 4d e2 ff ff       	call   801061 <memcpy>
  802e14:	83 c4 10             	add    $0x10,%esp
		free_block(va);
  802e17:	83 ec 0c             	sub    $0xc,%esp
  802e1a:	ff 75 08             	pushl  0x8(%ebp)
  802e1d:	e8 76 fa ff ff       	call   802898 <free_block>
  802e22:	83 c4 10             	add    $0x10,%esp
		return ret_address;
  802e25:	8b 45 b8             	mov    -0x48(%ebp),%eax
  802e28:	eb 05                	jmp    802e2f <realloc_block+0x378>
	}
	return NULL;
  802e2a:	b8 00 00 00 00       	mov    $0x0,%eax

}
  802e2f:	c9                   	leave  
  802e30:	c3                   	ret    
  802e31:	66 90                	xchg   %ax,%ax
  802e33:	90                   	nop

00802e34 <__udivdi3>:
  802e34:	55                   	push   %ebp
  802e35:	57                   	push   %edi
  802e36:	56                   	push   %esi
  802e37:	53                   	push   %ebx
  802e38:	83 ec 1c             	sub    $0x1c,%esp
  802e3b:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  802e3f:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  802e43:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802e47:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  802e4b:	89 ca                	mov    %ecx,%edx
  802e4d:	89 f8                	mov    %edi,%eax
  802e4f:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  802e53:	85 f6                	test   %esi,%esi
  802e55:	75 2d                	jne    802e84 <__udivdi3+0x50>
  802e57:	39 cf                	cmp    %ecx,%edi
  802e59:	77 65                	ja     802ec0 <__udivdi3+0x8c>
  802e5b:	89 fd                	mov    %edi,%ebp
  802e5d:	85 ff                	test   %edi,%edi
  802e5f:	75 0b                	jne    802e6c <__udivdi3+0x38>
  802e61:	b8 01 00 00 00       	mov    $0x1,%eax
  802e66:	31 d2                	xor    %edx,%edx
  802e68:	f7 f7                	div    %edi
  802e6a:	89 c5                	mov    %eax,%ebp
  802e6c:	31 d2                	xor    %edx,%edx
  802e6e:	89 c8                	mov    %ecx,%eax
  802e70:	f7 f5                	div    %ebp
  802e72:	89 c1                	mov    %eax,%ecx
  802e74:	89 d8                	mov    %ebx,%eax
  802e76:	f7 f5                	div    %ebp
  802e78:	89 cf                	mov    %ecx,%edi
  802e7a:	89 fa                	mov    %edi,%edx
  802e7c:	83 c4 1c             	add    $0x1c,%esp
  802e7f:	5b                   	pop    %ebx
  802e80:	5e                   	pop    %esi
  802e81:	5f                   	pop    %edi
  802e82:	5d                   	pop    %ebp
  802e83:	c3                   	ret    
  802e84:	39 ce                	cmp    %ecx,%esi
  802e86:	77 28                	ja     802eb0 <__udivdi3+0x7c>
  802e88:	0f bd fe             	bsr    %esi,%edi
  802e8b:	83 f7 1f             	xor    $0x1f,%edi
  802e8e:	75 40                	jne    802ed0 <__udivdi3+0x9c>
  802e90:	39 ce                	cmp    %ecx,%esi
  802e92:	72 0a                	jb     802e9e <__udivdi3+0x6a>
  802e94:	3b 44 24 08          	cmp    0x8(%esp),%eax
  802e98:	0f 87 9e 00 00 00    	ja     802f3c <__udivdi3+0x108>
  802e9e:	b8 01 00 00 00       	mov    $0x1,%eax
  802ea3:	89 fa                	mov    %edi,%edx
  802ea5:	83 c4 1c             	add    $0x1c,%esp
  802ea8:	5b                   	pop    %ebx
  802ea9:	5e                   	pop    %esi
  802eaa:	5f                   	pop    %edi
  802eab:	5d                   	pop    %ebp
  802eac:	c3                   	ret    
  802ead:	8d 76 00             	lea    0x0(%esi),%esi
  802eb0:	31 ff                	xor    %edi,%edi
  802eb2:	31 c0                	xor    %eax,%eax
  802eb4:	89 fa                	mov    %edi,%edx
  802eb6:	83 c4 1c             	add    $0x1c,%esp
  802eb9:	5b                   	pop    %ebx
  802eba:	5e                   	pop    %esi
  802ebb:	5f                   	pop    %edi
  802ebc:	5d                   	pop    %ebp
  802ebd:	c3                   	ret    
  802ebe:	66 90                	xchg   %ax,%ax
  802ec0:	89 d8                	mov    %ebx,%eax
  802ec2:	f7 f7                	div    %edi
  802ec4:	31 ff                	xor    %edi,%edi
  802ec6:	89 fa                	mov    %edi,%edx
  802ec8:	83 c4 1c             	add    $0x1c,%esp
  802ecb:	5b                   	pop    %ebx
  802ecc:	5e                   	pop    %esi
  802ecd:	5f                   	pop    %edi
  802ece:	5d                   	pop    %ebp
  802ecf:	c3                   	ret    
  802ed0:	bd 20 00 00 00       	mov    $0x20,%ebp
  802ed5:	89 eb                	mov    %ebp,%ebx
  802ed7:	29 fb                	sub    %edi,%ebx
  802ed9:	89 f9                	mov    %edi,%ecx
  802edb:	d3 e6                	shl    %cl,%esi
  802edd:	89 c5                	mov    %eax,%ebp
  802edf:	88 d9                	mov    %bl,%cl
  802ee1:	d3 ed                	shr    %cl,%ebp
  802ee3:	89 e9                	mov    %ebp,%ecx
  802ee5:	09 f1                	or     %esi,%ecx
  802ee7:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  802eeb:	89 f9                	mov    %edi,%ecx
  802eed:	d3 e0                	shl    %cl,%eax
  802eef:	89 c5                	mov    %eax,%ebp
  802ef1:	89 d6                	mov    %edx,%esi
  802ef3:	88 d9                	mov    %bl,%cl
  802ef5:	d3 ee                	shr    %cl,%esi
  802ef7:	89 f9                	mov    %edi,%ecx
  802ef9:	d3 e2                	shl    %cl,%edx
  802efb:	8b 44 24 08          	mov    0x8(%esp),%eax
  802eff:	88 d9                	mov    %bl,%cl
  802f01:	d3 e8                	shr    %cl,%eax
  802f03:	09 c2                	or     %eax,%edx
  802f05:	89 d0                	mov    %edx,%eax
  802f07:	89 f2                	mov    %esi,%edx
  802f09:	f7 74 24 0c          	divl   0xc(%esp)
  802f0d:	89 d6                	mov    %edx,%esi
  802f0f:	89 c3                	mov    %eax,%ebx
  802f11:	f7 e5                	mul    %ebp
  802f13:	39 d6                	cmp    %edx,%esi
  802f15:	72 19                	jb     802f30 <__udivdi3+0xfc>
  802f17:	74 0b                	je     802f24 <__udivdi3+0xf0>
  802f19:	89 d8                	mov    %ebx,%eax
  802f1b:	31 ff                	xor    %edi,%edi
  802f1d:	e9 58 ff ff ff       	jmp    802e7a <__udivdi3+0x46>
  802f22:	66 90                	xchg   %ax,%ax
  802f24:	8b 54 24 08          	mov    0x8(%esp),%edx
  802f28:	89 f9                	mov    %edi,%ecx
  802f2a:	d3 e2                	shl    %cl,%edx
  802f2c:	39 c2                	cmp    %eax,%edx
  802f2e:	73 e9                	jae    802f19 <__udivdi3+0xe5>
  802f30:	8d 43 ff             	lea    -0x1(%ebx),%eax
  802f33:	31 ff                	xor    %edi,%edi
  802f35:	e9 40 ff ff ff       	jmp    802e7a <__udivdi3+0x46>
  802f3a:	66 90                	xchg   %ax,%ax
  802f3c:	31 c0                	xor    %eax,%eax
  802f3e:	e9 37 ff ff ff       	jmp    802e7a <__udivdi3+0x46>
  802f43:	90                   	nop

00802f44 <__umoddi3>:
  802f44:	55                   	push   %ebp
  802f45:	57                   	push   %edi
  802f46:	56                   	push   %esi
  802f47:	53                   	push   %ebx
  802f48:	83 ec 1c             	sub    $0x1c,%esp
  802f4b:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  802f4f:	8b 74 24 34          	mov    0x34(%esp),%esi
  802f53:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802f57:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  802f5b:	89 44 24 0c          	mov    %eax,0xc(%esp)
  802f5f:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  802f63:	89 f3                	mov    %esi,%ebx
  802f65:	89 fa                	mov    %edi,%edx
  802f67:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802f6b:	89 34 24             	mov    %esi,(%esp)
  802f6e:	85 c0                	test   %eax,%eax
  802f70:	75 1a                	jne    802f8c <__umoddi3+0x48>
  802f72:	39 f7                	cmp    %esi,%edi
  802f74:	0f 86 a2 00 00 00    	jbe    80301c <__umoddi3+0xd8>
  802f7a:	89 c8                	mov    %ecx,%eax
  802f7c:	89 f2                	mov    %esi,%edx
  802f7e:	f7 f7                	div    %edi
  802f80:	89 d0                	mov    %edx,%eax
  802f82:	31 d2                	xor    %edx,%edx
  802f84:	83 c4 1c             	add    $0x1c,%esp
  802f87:	5b                   	pop    %ebx
  802f88:	5e                   	pop    %esi
  802f89:	5f                   	pop    %edi
  802f8a:	5d                   	pop    %ebp
  802f8b:	c3                   	ret    
  802f8c:	39 f0                	cmp    %esi,%eax
  802f8e:	0f 87 ac 00 00 00    	ja     803040 <__umoddi3+0xfc>
  802f94:	0f bd e8             	bsr    %eax,%ebp
  802f97:	83 f5 1f             	xor    $0x1f,%ebp
  802f9a:	0f 84 ac 00 00 00    	je     80304c <__umoddi3+0x108>
  802fa0:	bf 20 00 00 00       	mov    $0x20,%edi
  802fa5:	29 ef                	sub    %ebp,%edi
  802fa7:	89 fe                	mov    %edi,%esi
  802fa9:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  802fad:	89 e9                	mov    %ebp,%ecx
  802faf:	d3 e0                	shl    %cl,%eax
  802fb1:	89 d7                	mov    %edx,%edi
  802fb3:	89 f1                	mov    %esi,%ecx
  802fb5:	d3 ef                	shr    %cl,%edi
  802fb7:	09 c7                	or     %eax,%edi
  802fb9:	89 e9                	mov    %ebp,%ecx
  802fbb:	d3 e2                	shl    %cl,%edx
  802fbd:	89 14 24             	mov    %edx,(%esp)
  802fc0:	89 d8                	mov    %ebx,%eax
  802fc2:	d3 e0                	shl    %cl,%eax
  802fc4:	89 c2                	mov    %eax,%edx
  802fc6:	8b 44 24 08          	mov    0x8(%esp),%eax
  802fca:	d3 e0                	shl    %cl,%eax
  802fcc:	89 44 24 04          	mov    %eax,0x4(%esp)
  802fd0:	8b 44 24 08          	mov    0x8(%esp),%eax
  802fd4:	89 f1                	mov    %esi,%ecx
  802fd6:	d3 e8                	shr    %cl,%eax
  802fd8:	09 d0                	or     %edx,%eax
  802fda:	d3 eb                	shr    %cl,%ebx
  802fdc:	89 da                	mov    %ebx,%edx
  802fde:	f7 f7                	div    %edi
  802fe0:	89 d3                	mov    %edx,%ebx
  802fe2:	f7 24 24             	mull   (%esp)
  802fe5:	89 c6                	mov    %eax,%esi
  802fe7:	89 d1                	mov    %edx,%ecx
  802fe9:	39 d3                	cmp    %edx,%ebx
  802feb:	0f 82 87 00 00 00    	jb     803078 <__umoddi3+0x134>
  802ff1:	0f 84 91 00 00 00    	je     803088 <__umoddi3+0x144>
  802ff7:	8b 54 24 04          	mov    0x4(%esp),%edx
  802ffb:	29 f2                	sub    %esi,%edx
  802ffd:	19 cb                	sbb    %ecx,%ebx
  802fff:	89 d8                	mov    %ebx,%eax
  803001:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  803005:	d3 e0                	shl    %cl,%eax
  803007:	89 e9                	mov    %ebp,%ecx
  803009:	d3 ea                	shr    %cl,%edx
  80300b:	09 d0                	or     %edx,%eax
  80300d:	89 e9                	mov    %ebp,%ecx
  80300f:	d3 eb                	shr    %cl,%ebx
  803011:	89 da                	mov    %ebx,%edx
  803013:	83 c4 1c             	add    $0x1c,%esp
  803016:	5b                   	pop    %ebx
  803017:	5e                   	pop    %esi
  803018:	5f                   	pop    %edi
  803019:	5d                   	pop    %ebp
  80301a:	c3                   	ret    
  80301b:	90                   	nop
  80301c:	89 fd                	mov    %edi,%ebp
  80301e:	85 ff                	test   %edi,%edi
  803020:	75 0b                	jne    80302d <__umoddi3+0xe9>
  803022:	b8 01 00 00 00       	mov    $0x1,%eax
  803027:	31 d2                	xor    %edx,%edx
  803029:	f7 f7                	div    %edi
  80302b:	89 c5                	mov    %eax,%ebp
  80302d:	89 f0                	mov    %esi,%eax
  80302f:	31 d2                	xor    %edx,%edx
  803031:	f7 f5                	div    %ebp
  803033:	89 c8                	mov    %ecx,%eax
  803035:	f7 f5                	div    %ebp
  803037:	89 d0                	mov    %edx,%eax
  803039:	e9 44 ff ff ff       	jmp    802f82 <__umoddi3+0x3e>
  80303e:	66 90                	xchg   %ax,%ax
  803040:	89 c8                	mov    %ecx,%eax
  803042:	89 f2                	mov    %esi,%edx
  803044:	83 c4 1c             	add    $0x1c,%esp
  803047:	5b                   	pop    %ebx
  803048:	5e                   	pop    %esi
  803049:	5f                   	pop    %edi
  80304a:	5d                   	pop    %ebp
  80304b:	c3                   	ret    
  80304c:	3b 04 24             	cmp    (%esp),%eax
  80304f:	72 06                	jb     803057 <__umoddi3+0x113>
  803051:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  803055:	77 0f                	ja     803066 <__umoddi3+0x122>
  803057:	89 f2                	mov    %esi,%edx
  803059:	29 f9                	sub    %edi,%ecx
  80305b:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  80305f:	89 14 24             	mov    %edx,(%esp)
  803062:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  803066:	8b 44 24 04          	mov    0x4(%esp),%eax
  80306a:	8b 14 24             	mov    (%esp),%edx
  80306d:	83 c4 1c             	add    $0x1c,%esp
  803070:	5b                   	pop    %ebx
  803071:	5e                   	pop    %esi
  803072:	5f                   	pop    %edi
  803073:	5d                   	pop    %ebp
  803074:	c3                   	ret    
  803075:	8d 76 00             	lea    0x0(%esi),%esi
  803078:	2b 04 24             	sub    (%esp),%eax
  80307b:	19 fa                	sbb    %edi,%edx
  80307d:	89 d1                	mov    %edx,%ecx
  80307f:	89 c6                	mov    %eax,%esi
  803081:	e9 71 ff ff ff       	jmp    802ff7 <__umoddi3+0xb3>
  803086:	66 90                	xchg   %ax,%ax
  803088:	39 44 24 04          	cmp    %eax,0x4(%esp)
  80308c:	72 ea                	jb     803078 <__umoddi3+0x134>
  80308e:	89 d9                	mov    %ebx,%ecx
  803090:	e9 62 ff ff ff       	jmp    802ff7 <__umoddi3+0xb3>
