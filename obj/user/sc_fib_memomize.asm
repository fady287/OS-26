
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
  80005a:	e8 6d 17 00 00       	call   8017cc <malloc>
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
  8000ac:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  8000b1:	3d 00 10 00 80       	cmp    $0x80001000,%eax
  8000b6:	76 14                	jbe    8000cc <_main+0x94>
		panic("page alloc is invoked!!");
  8000b8:	83 ec 04             	sub    $0x4,%esp
  8000bb:	68 40 2c 80 00       	push   $0x802c40
  8000c0:	6a 19                	push   $0x19
  8000c2:	68 58 2c 80 00       	push   $0x802c58
  8000c7:	e8 40 03 00 00       	call   80040c <_panic>

	free(memo);
  8000cc:	83 ec 0c             	sub    $0xc,%esp
  8000cf:	ff 75 ec             	pushl  -0x14(%ebp)
  8000d2:	e8 3b 19 00 00       	call   801a12 <free>
  8000d7:	83 c4 10             	add    $0x10,%esp

	atomic_cprintf("Fibonacci #%d = %lld\n",index, res);
  8000da:	ff 75 e4             	pushl  -0x1c(%ebp)
  8000dd:	ff 75 e0             	pushl  -0x20(%ebp)
  8000e0:	ff 75 f0             	pushl  -0x10(%ebp)
  8000e3:	68 6f 2c 80 00       	push   $0x802c6f
  8000e8:	e8 5f 06 00 00       	call   80074c <atomic_cprintf>
  8000ed:	83 c4 10             	add    $0x10,%esp
	//To indicate that it's completed successfully
	inctst();
  8000f0:	e8 9c 1f 00 00       	call   802091 <inctst>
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
  8001b8:	e8 cc 1d 00 00       	call   801f89 <sys_getenvindex>
  8001bd:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  8001c0:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8001c3:	89 d0                	mov    %edx,%eax
  8001c5:	c1 e0 03             	shl    $0x3,%eax
  8001c8:	01 d0                	add    %edx,%eax
  8001ca:	c1 e0 07             	shl    $0x7,%eax
  8001cd:	29 d0                	sub    %edx,%eax
  8001cf:	c1 e0 02             	shl    $0x2,%eax
  8001d2:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  8001d7:	a3 20 40 80 00       	mov    %eax,0x804020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  8001dc:	a1 20 40 80 00       	mov    0x804020,%eax
  8001e1:	8a 40 10             	mov    0x10(%eax),%al
  8001e4:	84 c0                	test   %al,%al
  8001e6:	74 0d                	je     8001f5 <libmain+0x49>
		binaryname = myEnv->prog_name;
  8001e8:	a1 20 40 80 00       	mov    0x804020,%eax
  8001ed:	83 c0 10             	add    $0x10,%eax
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
  80021d:	0f 84 b7 01 00 00    	je     8003da <libmain+0x22e>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800223:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800229:	bb c4 2d 80 00       	mov    $0x802dc4,%ebx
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
  800261:	e8 23 1f 00 00       	call   802189 <sys_utilities>
  800266:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800269:	e8 a3 1a 00 00       	call   801d11 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80026e:	83 ec 0c             	sub    $0xc,%esp
  800271:	68 a0 2c 80 00       	push   $0x802ca0
  800276:	e8 5f 04 00 00       	call   8006da <cprintf>
  80027b:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80027e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800281:	85 c0                	test   %eax,%eax
  800283:	74 58                	je     8002dd <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800285:	e8 1d 1f 00 00       	call   8021a7 <sys_get_optimal_num_faults>
  80028a:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80028d:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800293:	bb 28 2e 80 00       	mov    $0x802e28,%ebx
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
  8002c0:	e8 c4 1e 00 00       	call   802189 <sys_utilities>
  8002c5:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8002c8:	83 ec 08             	sub    $0x8,%esp
  8002cb:	ff 75 dc             	pushl  -0x24(%ebp)
  8002ce:	68 c8 2c 80 00       	push   $0x802cc8
  8002d3:	e8 02 04 00 00       	call   8006da <cprintf>
  8002d8:	83 c4 10             	add    $0x10,%esp
  8002db:	eb 59                	jmp    800336 <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8002dd:	a1 20 40 80 00       	mov    0x804020,%eax
  8002e2:	8b 90 f4 11 00 00    	mov    0x11f4(%eax),%edx
  8002e8:	a1 20 40 80 00       	mov    0x804020,%eax
  8002ed:	8b 80 d8 11 00 00    	mov    0x11d8(%eax),%eax
  8002f3:	83 ec 04             	sub    $0x4,%esp
  8002f6:	52                   	push   %edx
  8002f7:	50                   	push   %eax
  8002f8:	68 ec 2c 80 00       	push   $0x802cec
  8002fd:	e8 d8 03 00 00       	call   8006da <cprintf>
  800302:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800305:	a1 20 40 80 00       	mov    0x804020,%eax
  80030a:	8b 88 e4 11 00 00    	mov    0x11e4(%eax),%ecx
  800310:	a1 20 40 80 00       	mov    0x804020,%eax
  800315:	8b 90 e0 11 00 00    	mov    0x11e0(%eax),%edx
  80031b:	a1 20 40 80 00       	mov    0x804020,%eax
  800320:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  800326:	51                   	push   %ecx
  800327:	52                   	push   %edx
  800328:	50                   	push   %eax
  800329:	68 14 2d 80 00       	push   $0x802d14
  80032e:	e8 a7 03 00 00       	call   8006da <cprintf>
  800333:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  800336:	a1 20 40 80 00       	mov    0x804020,%eax
  80033b:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  800341:	83 ec 08             	sub    $0x8,%esp
  800344:	50                   	push   %eax
  800345:	68 6c 2d 80 00       	push   $0x802d6c
  80034a:	e8 8b 03 00 00       	call   8006da <cprintf>
  80034f:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  800352:	83 ec 0c             	sub    $0xc,%esp
  800355:	68 80 2d 80 00       	push   $0x802d80
  80035a:	e8 7b 03 00 00       	call   8006da <cprintf>
  80035f:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800362:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800369:	eb 28                	jmp    800393 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  80036b:	a1 20 40 80 00       	mov    0x804020,%eax
  800370:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800373:	81 c2 74 04 00 00    	add    $0x474,%edx
  800379:	8b 04 90             	mov    (%eax,%edx,4),%eax
  80037c:	83 ec 04             	sub    $0x4,%esp
  80037f:	50                   	push   %eax
  800380:	ff 75 e4             	pushl  -0x1c(%ebp)
  800383:	68 97 2d 80 00       	push   $0x802d97
  800388:	e8 4d 03 00 00       	call   8006da <cprintf>
  80038d:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800390:	ff 45 e4             	incl   -0x1c(%ebp)
  800393:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800397:	7e d2                	jle    80036b <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800399:	83 ec 0c             	sub    $0xc,%esp
  80039c:	68 a6 2d 80 00       	push   $0x802da6
  8003a1:	e8 34 03 00 00       	call   8006da <cprintf>
  8003a6:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  8003a9:	a1 20 40 80 00       	mov    0x804020,%eax
  8003ae:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  8003b4:	83 ec 08             	sub    $0x8,%esp
  8003b7:	50                   	push   %eax
  8003b8:	68 aa 2d 80 00       	push   $0x802daa
  8003bd:	e8 18 03 00 00       	call   8006da <cprintf>
  8003c2:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8003c5:	83 ec 0c             	sub    $0xc,%esp
  8003c8:	68 a0 2c 80 00       	push   $0x802ca0
  8003cd:	e8 08 03 00 00       	call   8006da <cprintf>
  8003d2:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8003d5:	e8 51 19 00 00       	call   801d2b <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8003da:	e8 1f 00 00 00       	call   8003fe <exit>
}
  8003df:	90                   	nop
  8003e0:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8003e3:	5b                   	pop    %ebx
  8003e4:	5e                   	pop    %esi
  8003e5:	5f                   	pop    %edi
  8003e6:	5d                   	pop    %ebp
  8003e7:	c3                   	ret    

008003e8 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8003e8:	55                   	push   %ebp
  8003e9:	89 e5                	mov    %esp,%ebp
  8003eb:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  8003ee:	83 ec 0c             	sub    $0xc,%esp
  8003f1:	6a 00                	push   $0x0
  8003f3:	e8 5d 1b 00 00       	call   801f55 <sys_destroy_env>
  8003f8:	83 c4 10             	add    $0x10,%esp
}
  8003fb:	90                   	nop
  8003fc:	c9                   	leave  
  8003fd:	c3                   	ret    

008003fe <exit>:

void
exit(void)
{
  8003fe:	55                   	push   %ebp
  8003ff:	89 e5                	mov    %esp,%ebp
  800401:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800404:	e8 b2 1b 00 00       	call   801fbb <sys_exit_env>
}
  800409:	90                   	nop
  80040a:	c9                   	leave  
  80040b:	c3                   	ret    

0080040c <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  80040c:	55                   	push   %ebp
  80040d:	89 e5                	mov    %esp,%ebp
  80040f:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  800412:	8d 45 10             	lea    0x10(%ebp),%eax
  800415:	83 c0 04             	add    $0x4,%eax
  800418:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  80041b:	a1 a8 41 a0 00       	mov    0xa041a8,%eax
  800420:	85 c0                	test   %eax,%eax
  800422:	74 16                	je     80043a <_panic+0x2e>
		cprintf("%s: ", argv0);
  800424:	a1 a8 41 a0 00       	mov    0xa041a8,%eax
  800429:	83 ec 08             	sub    $0x8,%esp
  80042c:	50                   	push   %eax
  80042d:	68 8c 2e 80 00       	push   $0x802e8c
  800432:	e8 a3 02 00 00       	call   8006da <cprintf>
  800437:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  80043a:	a1 04 40 80 00       	mov    0x804004,%eax
  80043f:	83 ec 0c             	sub    $0xc,%esp
  800442:	ff 75 0c             	pushl  0xc(%ebp)
  800445:	ff 75 08             	pushl  0x8(%ebp)
  800448:	50                   	push   %eax
  800449:	68 94 2e 80 00       	push   $0x802e94
  80044e:	6a 74                	push   $0x74
  800450:	e8 b2 02 00 00       	call   800707 <cprintf_colored>
  800455:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  800458:	8b 45 10             	mov    0x10(%ebp),%eax
  80045b:	83 ec 08             	sub    $0x8,%esp
  80045e:	ff 75 f4             	pushl  -0xc(%ebp)
  800461:	50                   	push   %eax
  800462:	e8 04 02 00 00       	call   80066b <vcprintf>
  800467:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  80046a:	83 ec 08             	sub    $0x8,%esp
  80046d:	6a 00                	push   $0x0
  80046f:	68 bc 2e 80 00       	push   $0x802ebc
  800474:	e8 f2 01 00 00       	call   80066b <vcprintf>
  800479:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  80047c:	e8 7d ff ff ff       	call   8003fe <exit>

	// should not return here
	while (1) ;
  800481:	eb fe                	jmp    800481 <_panic+0x75>

00800483 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800483:	55                   	push   %ebp
  800484:	89 e5                	mov    %esp,%ebp
  800486:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800489:	a1 20 40 80 00       	mov    0x804020,%eax
  80048e:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800494:	8b 45 0c             	mov    0xc(%ebp),%eax
  800497:	39 c2                	cmp    %eax,%edx
  800499:	74 14                	je     8004af <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  80049b:	83 ec 04             	sub    $0x4,%esp
  80049e:	68 c0 2e 80 00       	push   $0x802ec0
  8004a3:	6a 26                	push   $0x26
  8004a5:	68 0c 2f 80 00       	push   $0x802f0c
  8004aa:	e8 5d ff ff ff       	call   80040c <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  8004af:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  8004b6:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8004bd:	e9 c5 00 00 00       	jmp    800587 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  8004c2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8004c5:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8004cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8004cf:	01 d0                	add    %edx,%eax
  8004d1:	8b 00                	mov    (%eax),%eax
  8004d3:	85 c0                	test   %eax,%eax
  8004d5:	75 08                	jne    8004df <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  8004d7:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  8004da:	e9 a5 00 00 00       	jmp    800584 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  8004df:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8004e6:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8004ed:	eb 69                	jmp    800558 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  8004ef:	a1 20 40 80 00       	mov    0x804020,%eax
  8004f4:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8004fa:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8004fd:	89 d0                	mov    %edx,%eax
  8004ff:	01 c0                	add    %eax,%eax
  800501:	01 d0                	add    %edx,%eax
  800503:	c1 e0 03             	shl    $0x3,%eax
  800506:	01 c8                	add    %ecx,%eax
  800508:	8a 40 04             	mov    0x4(%eax),%al
  80050b:	84 c0                	test   %al,%al
  80050d:	75 46                	jne    800555 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80050f:	a1 20 40 80 00       	mov    0x804020,%eax
  800514:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  80051a:	8b 55 e8             	mov    -0x18(%ebp),%edx
  80051d:	89 d0                	mov    %edx,%eax
  80051f:	01 c0                	add    %eax,%eax
  800521:	01 d0                	add    %edx,%eax
  800523:	c1 e0 03             	shl    $0x3,%eax
  800526:	01 c8                	add    %ecx,%eax
  800528:	8b 00                	mov    (%eax),%eax
  80052a:	89 45 dc             	mov    %eax,-0x24(%ebp)
  80052d:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800530:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800535:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800537:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80053a:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800541:	8b 45 08             	mov    0x8(%ebp),%eax
  800544:	01 c8                	add    %ecx,%eax
  800546:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800548:	39 c2                	cmp    %eax,%edx
  80054a:	75 09                	jne    800555 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  80054c:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800553:	eb 15                	jmp    80056a <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800555:	ff 45 e8             	incl   -0x18(%ebp)
  800558:	a1 20 40 80 00       	mov    0x804020,%eax
  80055d:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800563:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800566:	39 c2                	cmp    %eax,%edx
  800568:	77 85                	ja     8004ef <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  80056a:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80056e:	75 14                	jne    800584 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  800570:	83 ec 04             	sub    $0x4,%esp
  800573:	68 18 2f 80 00       	push   $0x802f18
  800578:	6a 3a                	push   $0x3a
  80057a:	68 0c 2f 80 00       	push   $0x802f0c
  80057f:	e8 88 fe ff ff       	call   80040c <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800584:	ff 45 f0             	incl   -0x10(%ebp)
  800587:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80058a:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80058d:	0f 8c 2f ff ff ff    	jl     8004c2 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800593:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80059a:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8005a1:	eb 26                	jmp    8005c9 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8005a3:	a1 20 40 80 00       	mov    0x804020,%eax
  8005a8:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8005ae:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8005b1:	89 d0                	mov    %edx,%eax
  8005b3:	01 c0                	add    %eax,%eax
  8005b5:	01 d0                	add    %edx,%eax
  8005b7:	c1 e0 03             	shl    $0x3,%eax
  8005ba:	01 c8                	add    %ecx,%eax
  8005bc:	8a 40 04             	mov    0x4(%eax),%al
  8005bf:	3c 01                	cmp    $0x1,%al
  8005c1:	75 03                	jne    8005c6 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  8005c3:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8005c6:	ff 45 e0             	incl   -0x20(%ebp)
  8005c9:	a1 20 40 80 00       	mov    0x804020,%eax
  8005ce:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8005d4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8005d7:	39 c2                	cmp    %eax,%edx
  8005d9:	77 c8                	ja     8005a3 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  8005db:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8005de:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8005e1:	74 14                	je     8005f7 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  8005e3:	83 ec 04             	sub    $0x4,%esp
  8005e6:	68 6c 2f 80 00       	push   $0x802f6c
  8005eb:	6a 44                	push   $0x44
  8005ed:	68 0c 2f 80 00       	push   $0x802f0c
  8005f2:	e8 15 fe ff ff       	call   80040c <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  8005f7:	90                   	nop
  8005f8:	c9                   	leave  
  8005f9:	c3                   	ret    

008005fa <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  8005fa:	55                   	push   %ebp
  8005fb:	89 e5                	mov    %esp,%ebp
  8005fd:	53                   	push   %ebx
  8005fe:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800601:	8b 45 0c             	mov    0xc(%ebp),%eax
  800604:	8b 00                	mov    (%eax),%eax
  800606:	8d 48 01             	lea    0x1(%eax),%ecx
  800609:	8b 55 0c             	mov    0xc(%ebp),%edx
  80060c:	89 0a                	mov    %ecx,(%edx)
  80060e:	8b 55 08             	mov    0x8(%ebp),%edx
  800611:	88 d1                	mov    %dl,%cl
  800613:	8b 55 0c             	mov    0xc(%ebp),%edx
  800616:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  80061a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80061d:	8b 00                	mov    (%eax),%eax
  80061f:	3d ff 00 00 00       	cmp    $0xff,%eax
  800624:	75 30                	jne    800656 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800626:	8b 15 ac 41 a0 00    	mov    0xa041ac,%edx
  80062c:	a0 40 40 80 00       	mov    0x804040,%al
  800631:	0f b6 c0             	movzbl %al,%eax
  800634:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800637:	8b 09                	mov    (%ecx),%ecx
  800639:	89 cb                	mov    %ecx,%ebx
  80063b:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80063e:	83 c1 08             	add    $0x8,%ecx
  800641:	52                   	push   %edx
  800642:	50                   	push   %eax
  800643:	53                   	push   %ebx
  800644:	51                   	push   %ecx
  800645:	e8 83 16 00 00       	call   801ccd <sys_cputs>
  80064a:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  80064d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800650:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800656:	8b 45 0c             	mov    0xc(%ebp),%eax
  800659:	8b 40 04             	mov    0x4(%eax),%eax
  80065c:	8d 50 01             	lea    0x1(%eax),%edx
  80065f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800662:	89 50 04             	mov    %edx,0x4(%eax)
}
  800665:	90                   	nop
  800666:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800669:	c9                   	leave  
  80066a:	c3                   	ret    

0080066b <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  80066b:	55                   	push   %ebp
  80066c:	89 e5                	mov    %esp,%ebp
  80066e:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800674:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  80067b:	00 00 00 
	b.cnt = 0;
  80067e:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800685:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800688:	ff 75 0c             	pushl  0xc(%ebp)
  80068b:	ff 75 08             	pushl  0x8(%ebp)
  80068e:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800694:	50                   	push   %eax
  800695:	68 fa 05 80 00       	push   $0x8005fa
  80069a:	e8 5a 02 00 00       	call   8008f9 <vprintfmt>
  80069f:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  8006a2:	8b 15 ac 41 a0 00    	mov    0xa041ac,%edx
  8006a8:	a0 40 40 80 00       	mov    0x804040,%al
  8006ad:	0f b6 c0             	movzbl %al,%eax
  8006b0:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  8006b6:	52                   	push   %edx
  8006b7:	50                   	push   %eax
  8006b8:	51                   	push   %ecx
  8006b9:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8006bf:	83 c0 08             	add    $0x8,%eax
  8006c2:	50                   	push   %eax
  8006c3:	e8 05 16 00 00       	call   801ccd <sys_cputs>
  8006c8:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8006cb:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
	return b.cnt;
  8006d2:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  8006d8:	c9                   	leave  
  8006d9:	c3                   	ret    

008006da <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  8006da:	55                   	push   %ebp
  8006db:	89 e5                	mov    %esp,%ebp
  8006dd:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8006e0:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	va_start(ap, fmt);
  8006e7:	8d 45 0c             	lea    0xc(%ebp),%eax
  8006ea:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8006ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8006f0:	83 ec 08             	sub    $0x8,%esp
  8006f3:	ff 75 f4             	pushl  -0xc(%ebp)
  8006f6:	50                   	push   %eax
  8006f7:	e8 6f ff ff ff       	call   80066b <vcprintf>
  8006fc:	83 c4 10             	add    $0x10,%esp
  8006ff:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800702:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800705:	c9                   	leave  
  800706:	c3                   	ret    

00800707 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800707:	55                   	push   %ebp
  800708:	89 e5                	mov    %esp,%ebp
  80070a:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80070d:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800714:	8b 45 08             	mov    0x8(%ebp),%eax
  800717:	c1 e0 08             	shl    $0x8,%eax
  80071a:	a3 ac 41 a0 00       	mov    %eax,0xa041ac
	va_start(ap, fmt);
  80071f:	8d 45 0c             	lea    0xc(%ebp),%eax
  800722:	83 c0 04             	add    $0x4,%eax
  800725:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800728:	8b 45 0c             	mov    0xc(%ebp),%eax
  80072b:	83 ec 08             	sub    $0x8,%esp
  80072e:	ff 75 f4             	pushl  -0xc(%ebp)
  800731:	50                   	push   %eax
  800732:	e8 34 ff ff ff       	call   80066b <vcprintf>
  800737:	83 c4 10             	add    $0x10,%esp
  80073a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  80073d:	c7 05 ac 41 a0 00 00 	movl   $0x700,0xa041ac
  800744:	07 00 00 

	return cnt;
  800747:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80074a:	c9                   	leave  
  80074b:	c3                   	ret    

0080074c <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  80074c:	55                   	push   %ebp
  80074d:	89 e5                	mov    %esp,%ebp
  80074f:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800752:	e8 ba 15 00 00       	call   801d11 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800757:	8d 45 0c             	lea    0xc(%ebp),%eax
  80075a:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  80075d:	8b 45 08             	mov    0x8(%ebp),%eax
  800760:	83 ec 08             	sub    $0x8,%esp
  800763:	ff 75 f4             	pushl  -0xc(%ebp)
  800766:	50                   	push   %eax
  800767:	e8 ff fe ff ff       	call   80066b <vcprintf>
  80076c:	83 c4 10             	add    $0x10,%esp
  80076f:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800772:	e8 b4 15 00 00       	call   801d2b <sys_unlock_cons>
	return cnt;
  800777:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80077a:	c9                   	leave  
  80077b:	c3                   	ret    

0080077c <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  80077c:	55                   	push   %ebp
  80077d:	89 e5                	mov    %esp,%ebp
  80077f:	53                   	push   %ebx
  800780:	83 ec 14             	sub    $0x14,%esp
  800783:	8b 45 10             	mov    0x10(%ebp),%eax
  800786:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800789:	8b 45 14             	mov    0x14(%ebp),%eax
  80078c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  80078f:	8b 45 18             	mov    0x18(%ebp),%eax
  800792:	ba 00 00 00 00       	mov    $0x0,%edx
  800797:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80079a:	77 55                	ja     8007f1 <printnum+0x75>
  80079c:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80079f:	72 05                	jb     8007a6 <printnum+0x2a>
  8007a1:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8007a4:	77 4b                	ja     8007f1 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  8007a6:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8007a9:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8007ac:	8b 45 18             	mov    0x18(%ebp),%eax
  8007af:	ba 00 00 00 00       	mov    $0x0,%edx
  8007b4:	52                   	push   %edx
  8007b5:	50                   	push   %eax
  8007b6:	ff 75 f4             	pushl  -0xc(%ebp)
  8007b9:	ff 75 f0             	pushl  -0x10(%ebp)
  8007bc:	e8 03 22 00 00       	call   8029c4 <__udivdi3>
  8007c1:	83 c4 10             	add    $0x10,%esp
  8007c4:	83 ec 04             	sub    $0x4,%esp
  8007c7:	ff 75 20             	pushl  0x20(%ebp)
  8007ca:	53                   	push   %ebx
  8007cb:	ff 75 18             	pushl  0x18(%ebp)
  8007ce:	52                   	push   %edx
  8007cf:	50                   	push   %eax
  8007d0:	ff 75 0c             	pushl  0xc(%ebp)
  8007d3:	ff 75 08             	pushl  0x8(%ebp)
  8007d6:	e8 a1 ff ff ff       	call   80077c <printnum>
  8007db:	83 c4 20             	add    $0x20,%esp
  8007de:	eb 1a                	jmp    8007fa <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8007e0:	83 ec 08             	sub    $0x8,%esp
  8007e3:	ff 75 0c             	pushl  0xc(%ebp)
  8007e6:	ff 75 20             	pushl  0x20(%ebp)
  8007e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8007ec:	ff d0                	call   *%eax
  8007ee:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  8007f1:	ff 4d 1c             	decl   0x1c(%ebp)
  8007f4:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  8007f8:	7f e6                	jg     8007e0 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8007fa:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8007fd:	bb 00 00 00 00       	mov    $0x0,%ebx
  800802:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800805:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800808:	53                   	push   %ebx
  800809:	51                   	push   %ecx
  80080a:	52                   	push   %edx
  80080b:	50                   	push   %eax
  80080c:	e8 c3 22 00 00       	call   802ad4 <__umoddi3>
  800811:	83 c4 10             	add    $0x10,%esp
  800814:	05 d4 31 80 00       	add    $0x8031d4,%eax
  800819:	8a 00                	mov    (%eax),%al
  80081b:	0f be c0             	movsbl %al,%eax
  80081e:	83 ec 08             	sub    $0x8,%esp
  800821:	ff 75 0c             	pushl  0xc(%ebp)
  800824:	50                   	push   %eax
  800825:	8b 45 08             	mov    0x8(%ebp),%eax
  800828:	ff d0                	call   *%eax
  80082a:	83 c4 10             	add    $0x10,%esp
}
  80082d:	90                   	nop
  80082e:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800831:	c9                   	leave  
  800832:	c3                   	ret    

00800833 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800833:	55                   	push   %ebp
  800834:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800836:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80083a:	7e 1c                	jle    800858 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  80083c:	8b 45 08             	mov    0x8(%ebp),%eax
  80083f:	8b 00                	mov    (%eax),%eax
  800841:	8d 50 08             	lea    0x8(%eax),%edx
  800844:	8b 45 08             	mov    0x8(%ebp),%eax
  800847:	89 10                	mov    %edx,(%eax)
  800849:	8b 45 08             	mov    0x8(%ebp),%eax
  80084c:	8b 00                	mov    (%eax),%eax
  80084e:	83 e8 08             	sub    $0x8,%eax
  800851:	8b 50 04             	mov    0x4(%eax),%edx
  800854:	8b 00                	mov    (%eax),%eax
  800856:	eb 40                	jmp    800898 <getuint+0x65>
	else if (lflag)
  800858:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80085c:	74 1e                	je     80087c <getuint+0x49>
		return va_arg(*ap, unsigned long);
  80085e:	8b 45 08             	mov    0x8(%ebp),%eax
  800861:	8b 00                	mov    (%eax),%eax
  800863:	8d 50 04             	lea    0x4(%eax),%edx
  800866:	8b 45 08             	mov    0x8(%ebp),%eax
  800869:	89 10                	mov    %edx,(%eax)
  80086b:	8b 45 08             	mov    0x8(%ebp),%eax
  80086e:	8b 00                	mov    (%eax),%eax
  800870:	83 e8 04             	sub    $0x4,%eax
  800873:	8b 00                	mov    (%eax),%eax
  800875:	ba 00 00 00 00       	mov    $0x0,%edx
  80087a:	eb 1c                	jmp    800898 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  80087c:	8b 45 08             	mov    0x8(%ebp),%eax
  80087f:	8b 00                	mov    (%eax),%eax
  800881:	8d 50 04             	lea    0x4(%eax),%edx
  800884:	8b 45 08             	mov    0x8(%ebp),%eax
  800887:	89 10                	mov    %edx,(%eax)
  800889:	8b 45 08             	mov    0x8(%ebp),%eax
  80088c:	8b 00                	mov    (%eax),%eax
  80088e:	83 e8 04             	sub    $0x4,%eax
  800891:	8b 00                	mov    (%eax),%eax
  800893:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800898:	5d                   	pop    %ebp
  800899:	c3                   	ret    

0080089a <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  80089a:	55                   	push   %ebp
  80089b:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80089d:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8008a1:	7e 1c                	jle    8008bf <getint+0x25>
		return va_arg(*ap, long long);
  8008a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8008a6:	8b 00                	mov    (%eax),%eax
  8008a8:	8d 50 08             	lea    0x8(%eax),%edx
  8008ab:	8b 45 08             	mov    0x8(%ebp),%eax
  8008ae:	89 10                	mov    %edx,(%eax)
  8008b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8008b3:	8b 00                	mov    (%eax),%eax
  8008b5:	83 e8 08             	sub    $0x8,%eax
  8008b8:	8b 50 04             	mov    0x4(%eax),%edx
  8008bb:	8b 00                	mov    (%eax),%eax
  8008bd:	eb 38                	jmp    8008f7 <getint+0x5d>
	else if (lflag)
  8008bf:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8008c3:	74 1a                	je     8008df <getint+0x45>
		return va_arg(*ap, long);
  8008c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8008c8:	8b 00                	mov    (%eax),%eax
  8008ca:	8d 50 04             	lea    0x4(%eax),%edx
  8008cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8008d0:	89 10                	mov    %edx,(%eax)
  8008d2:	8b 45 08             	mov    0x8(%ebp),%eax
  8008d5:	8b 00                	mov    (%eax),%eax
  8008d7:	83 e8 04             	sub    $0x4,%eax
  8008da:	8b 00                	mov    (%eax),%eax
  8008dc:	99                   	cltd   
  8008dd:	eb 18                	jmp    8008f7 <getint+0x5d>
	else
		return va_arg(*ap, int);
  8008df:	8b 45 08             	mov    0x8(%ebp),%eax
  8008e2:	8b 00                	mov    (%eax),%eax
  8008e4:	8d 50 04             	lea    0x4(%eax),%edx
  8008e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8008ea:	89 10                	mov    %edx,(%eax)
  8008ec:	8b 45 08             	mov    0x8(%ebp),%eax
  8008ef:	8b 00                	mov    (%eax),%eax
  8008f1:	83 e8 04             	sub    $0x4,%eax
  8008f4:	8b 00                	mov    (%eax),%eax
  8008f6:	99                   	cltd   
}
  8008f7:	5d                   	pop    %ebp
  8008f8:	c3                   	ret    

008008f9 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8008f9:	55                   	push   %ebp
  8008fa:	89 e5                	mov    %esp,%ebp
  8008fc:	56                   	push   %esi
  8008fd:	53                   	push   %ebx
  8008fe:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800901:	eb 17                	jmp    80091a <vprintfmt+0x21>
			if (ch == '\0')
  800903:	85 db                	test   %ebx,%ebx
  800905:	0f 84 c1 03 00 00    	je     800ccc <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  80090b:	83 ec 08             	sub    $0x8,%esp
  80090e:	ff 75 0c             	pushl  0xc(%ebp)
  800911:	53                   	push   %ebx
  800912:	8b 45 08             	mov    0x8(%ebp),%eax
  800915:	ff d0                	call   *%eax
  800917:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  80091a:	8b 45 10             	mov    0x10(%ebp),%eax
  80091d:	8d 50 01             	lea    0x1(%eax),%edx
  800920:	89 55 10             	mov    %edx,0x10(%ebp)
  800923:	8a 00                	mov    (%eax),%al
  800925:	0f b6 d8             	movzbl %al,%ebx
  800928:	83 fb 25             	cmp    $0x25,%ebx
  80092b:	75 d6                	jne    800903 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  80092d:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800931:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800938:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  80093f:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800946:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  80094d:	8b 45 10             	mov    0x10(%ebp),%eax
  800950:	8d 50 01             	lea    0x1(%eax),%edx
  800953:	89 55 10             	mov    %edx,0x10(%ebp)
  800956:	8a 00                	mov    (%eax),%al
  800958:	0f b6 d8             	movzbl %al,%ebx
  80095b:	8d 43 dd             	lea    -0x23(%ebx),%eax
  80095e:	83 f8 5b             	cmp    $0x5b,%eax
  800961:	0f 87 3d 03 00 00    	ja     800ca4 <vprintfmt+0x3ab>
  800967:	8b 04 85 f8 31 80 00 	mov    0x8031f8(,%eax,4),%eax
  80096e:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800970:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800974:	eb d7                	jmp    80094d <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800976:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  80097a:	eb d1                	jmp    80094d <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80097c:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800983:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800986:	89 d0                	mov    %edx,%eax
  800988:	c1 e0 02             	shl    $0x2,%eax
  80098b:	01 d0                	add    %edx,%eax
  80098d:	01 c0                	add    %eax,%eax
  80098f:	01 d8                	add    %ebx,%eax
  800991:	83 e8 30             	sub    $0x30,%eax
  800994:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800997:	8b 45 10             	mov    0x10(%ebp),%eax
  80099a:	8a 00                	mov    (%eax),%al
  80099c:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  80099f:	83 fb 2f             	cmp    $0x2f,%ebx
  8009a2:	7e 3e                	jle    8009e2 <vprintfmt+0xe9>
  8009a4:	83 fb 39             	cmp    $0x39,%ebx
  8009a7:	7f 39                	jg     8009e2 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8009a9:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  8009ac:	eb d5                	jmp    800983 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  8009ae:	8b 45 14             	mov    0x14(%ebp),%eax
  8009b1:	83 c0 04             	add    $0x4,%eax
  8009b4:	89 45 14             	mov    %eax,0x14(%ebp)
  8009b7:	8b 45 14             	mov    0x14(%ebp),%eax
  8009ba:	83 e8 04             	sub    $0x4,%eax
  8009bd:	8b 00                	mov    (%eax),%eax
  8009bf:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  8009c2:	eb 1f                	jmp    8009e3 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  8009c4:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8009c8:	79 83                	jns    80094d <vprintfmt+0x54>
				width = 0;
  8009ca:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  8009d1:	e9 77 ff ff ff       	jmp    80094d <vprintfmt+0x54>

		case '#':
			altflag = 1;
  8009d6:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  8009dd:	e9 6b ff ff ff       	jmp    80094d <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  8009e2:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  8009e3:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8009e7:	0f 89 60 ff ff ff    	jns    80094d <vprintfmt+0x54>
				width = precision, precision = -1;
  8009ed:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8009f0:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8009f3:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  8009fa:	e9 4e ff ff ff       	jmp    80094d <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8009ff:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800a02:	e9 46 ff ff ff       	jmp    80094d <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800a07:	8b 45 14             	mov    0x14(%ebp),%eax
  800a0a:	83 c0 04             	add    $0x4,%eax
  800a0d:	89 45 14             	mov    %eax,0x14(%ebp)
  800a10:	8b 45 14             	mov    0x14(%ebp),%eax
  800a13:	83 e8 04             	sub    $0x4,%eax
  800a16:	8b 00                	mov    (%eax),%eax
  800a18:	83 ec 08             	sub    $0x8,%esp
  800a1b:	ff 75 0c             	pushl  0xc(%ebp)
  800a1e:	50                   	push   %eax
  800a1f:	8b 45 08             	mov    0x8(%ebp),%eax
  800a22:	ff d0                	call   *%eax
  800a24:	83 c4 10             	add    $0x10,%esp
			break;
  800a27:	e9 9b 02 00 00       	jmp    800cc7 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800a2c:	8b 45 14             	mov    0x14(%ebp),%eax
  800a2f:	83 c0 04             	add    $0x4,%eax
  800a32:	89 45 14             	mov    %eax,0x14(%ebp)
  800a35:	8b 45 14             	mov    0x14(%ebp),%eax
  800a38:	83 e8 04             	sub    $0x4,%eax
  800a3b:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800a3d:	85 db                	test   %ebx,%ebx
  800a3f:	79 02                	jns    800a43 <vprintfmt+0x14a>
				err = -err;
  800a41:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800a43:	83 fb 64             	cmp    $0x64,%ebx
  800a46:	7f 0b                	jg     800a53 <vprintfmt+0x15a>
  800a48:	8b 34 9d 40 30 80 00 	mov    0x803040(,%ebx,4),%esi
  800a4f:	85 f6                	test   %esi,%esi
  800a51:	75 19                	jne    800a6c <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800a53:	53                   	push   %ebx
  800a54:	68 e5 31 80 00       	push   $0x8031e5
  800a59:	ff 75 0c             	pushl  0xc(%ebp)
  800a5c:	ff 75 08             	pushl  0x8(%ebp)
  800a5f:	e8 70 02 00 00       	call   800cd4 <printfmt>
  800a64:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800a67:	e9 5b 02 00 00       	jmp    800cc7 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800a6c:	56                   	push   %esi
  800a6d:	68 ee 31 80 00       	push   $0x8031ee
  800a72:	ff 75 0c             	pushl  0xc(%ebp)
  800a75:	ff 75 08             	pushl  0x8(%ebp)
  800a78:	e8 57 02 00 00       	call   800cd4 <printfmt>
  800a7d:	83 c4 10             	add    $0x10,%esp
			break;
  800a80:	e9 42 02 00 00       	jmp    800cc7 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800a85:	8b 45 14             	mov    0x14(%ebp),%eax
  800a88:	83 c0 04             	add    $0x4,%eax
  800a8b:	89 45 14             	mov    %eax,0x14(%ebp)
  800a8e:	8b 45 14             	mov    0x14(%ebp),%eax
  800a91:	83 e8 04             	sub    $0x4,%eax
  800a94:	8b 30                	mov    (%eax),%esi
  800a96:	85 f6                	test   %esi,%esi
  800a98:	75 05                	jne    800a9f <vprintfmt+0x1a6>
				p = "(null)";
  800a9a:	be f1 31 80 00       	mov    $0x8031f1,%esi
			if (width > 0 && padc != '-')
  800a9f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800aa3:	7e 6d                	jle    800b12 <vprintfmt+0x219>
  800aa5:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800aa9:	74 67                	je     800b12 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800aab:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800aae:	83 ec 08             	sub    $0x8,%esp
  800ab1:	50                   	push   %eax
  800ab2:	56                   	push   %esi
  800ab3:	e8 1e 03 00 00       	call   800dd6 <strnlen>
  800ab8:	83 c4 10             	add    $0x10,%esp
  800abb:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800abe:	eb 16                	jmp    800ad6 <vprintfmt+0x1dd>
					putch(padc, putdat);
  800ac0:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800ac4:	83 ec 08             	sub    $0x8,%esp
  800ac7:	ff 75 0c             	pushl  0xc(%ebp)
  800aca:	50                   	push   %eax
  800acb:	8b 45 08             	mov    0x8(%ebp),%eax
  800ace:	ff d0                	call   *%eax
  800ad0:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800ad3:	ff 4d e4             	decl   -0x1c(%ebp)
  800ad6:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800ada:	7f e4                	jg     800ac0 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800adc:	eb 34                	jmp    800b12 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800ade:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800ae2:	74 1c                	je     800b00 <vprintfmt+0x207>
  800ae4:	83 fb 1f             	cmp    $0x1f,%ebx
  800ae7:	7e 05                	jle    800aee <vprintfmt+0x1f5>
  800ae9:	83 fb 7e             	cmp    $0x7e,%ebx
  800aec:	7e 12                	jle    800b00 <vprintfmt+0x207>
					putch('?', putdat);
  800aee:	83 ec 08             	sub    $0x8,%esp
  800af1:	ff 75 0c             	pushl  0xc(%ebp)
  800af4:	6a 3f                	push   $0x3f
  800af6:	8b 45 08             	mov    0x8(%ebp),%eax
  800af9:	ff d0                	call   *%eax
  800afb:	83 c4 10             	add    $0x10,%esp
  800afe:	eb 0f                	jmp    800b0f <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800b00:	83 ec 08             	sub    $0x8,%esp
  800b03:	ff 75 0c             	pushl  0xc(%ebp)
  800b06:	53                   	push   %ebx
  800b07:	8b 45 08             	mov    0x8(%ebp),%eax
  800b0a:	ff d0                	call   *%eax
  800b0c:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800b0f:	ff 4d e4             	decl   -0x1c(%ebp)
  800b12:	89 f0                	mov    %esi,%eax
  800b14:	8d 70 01             	lea    0x1(%eax),%esi
  800b17:	8a 00                	mov    (%eax),%al
  800b19:	0f be d8             	movsbl %al,%ebx
  800b1c:	85 db                	test   %ebx,%ebx
  800b1e:	74 24                	je     800b44 <vprintfmt+0x24b>
  800b20:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800b24:	78 b8                	js     800ade <vprintfmt+0x1e5>
  800b26:	ff 4d e0             	decl   -0x20(%ebp)
  800b29:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800b2d:	79 af                	jns    800ade <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800b2f:	eb 13                	jmp    800b44 <vprintfmt+0x24b>
				putch(' ', putdat);
  800b31:	83 ec 08             	sub    $0x8,%esp
  800b34:	ff 75 0c             	pushl  0xc(%ebp)
  800b37:	6a 20                	push   $0x20
  800b39:	8b 45 08             	mov    0x8(%ebp),%eax
  800b3c:	ff d0                	call   *%eax
  800b3e:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800b41:	ff 4d e4             	decl   -0x1c(%ebp)
  800b44:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800b48:	7f e7                	jg     800b31 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800b4a:	e9 78 01 00 00       	jmp    800cc7 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800b4f:	83 ec 08             	sub    $0x8,%esp
  800b52:	ff 75 e8             	pushl  -0x18(%ebp)
  800b55:	8d 45 14             	lea    0x14(%ebp),%eax
  800b58:	50                   	push   %eax
  800b59:	e8 3c fd ff ff       	call   80089a <getint>
  800b5e:	83 c4 10             	add    $0x10,%esp
  800b61:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b64:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800b67:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b6a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800b6d:	85 d2                	test   %edx,%edx
  800b6f:	79 23                	jns    800b94 <vprintfmt+0x29b>
				putch('-', putdat);
  800b71:	83 ec 08             	sub    $0x8,%esp
  800b74:	ff 75 0c             	pushl  0xc(%ebp)
  800b77:	6a 2d                	push   $0x2d
  800b79:	8b 45 08             	mov    0x8(%ebp),%eax
  800b7c:	ff d0                	call   *%eax
  800b7e:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800b81:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b84:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800b87:	f7 d8                	neg    %eax
  800b89:	83 d2 00             	adc    $0x0,%edx
  800b8c:	f7 da                	neg    %edx
  800b8e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b91:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800b94:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800b9b:	e9 bc 00 00 00       	jmp    800c5c <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800ba0:	83 ec 08             	sub    $0x8,%esp
  800ba3:	ff 75 e8             	pushl  -0x18(%ebp)
  800ba6:	8d 45 14             	lea    0x14(%ebp),%eax
  800ba9:	50                   	push   %eax
  800baa:	e8 84 fc ff ff       	call   800833 <getuint>
  800baf:	83 c4 10             	add    $0x10,%esp
  800bb2:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800bb5:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800bb8:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800bbf:	e9 98 00 00 00       	jmp    800c5c <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800bc4:	83 ec 08             	sub    $0x8,%esp
  800bc7:	ff 75 0c             	pushl  0xc(%ebp)
  800bca:	6a 58                	push   $0x58
  800bcc:	8b 45 08             	mov    0x8(%ebp),%eax
  800bcf:	ff d0                	call   *%eax
  800bd1:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800bd4:	83 ec 08             	sub    $0x8,%esp
  800bd7:	ff 75 0c             	pushl  0xc(%ebp)
  800bda:	6a 58                	push   $0x58
  800bdc:	8b 45 08             	mov    0x8(%ebp),%eax
  800bdf:	ff d0                	call   *%eax
  800be1:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800be4:	83 ec 08             	sub    $0x8,%esp
  800be7:	ff 75 0c             	pushl  0xc(%ebp)
  800bea:	6a 58                	push   $0x58
  800bec:	8b 45 08             	mov    0x8(%ebp),%eax
  800bef:	ff d0                	call   *%eax
  800bf1:	83 c4 10             	add    $0x10,%esp
			break;
  800bf4:	e9 ce 00 00 00       	jmp    800cc7 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800bf9:	83 ec 08             	sub    $0x8,%esp
  800bfc:	ff 75 0c             	pushl  0xc(%ebp)
  800bff:	6a 30                	push   $0x30
  800c01:	8b 45 08             	mov    0x8(%ebp),%eax
  800c04:	ff d0                	call   *%eax
  800c06:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800c09:	83 ec 08             	sub    $0x8,%esp
  800c0c:	ff 75 0c             	pushl  0xc(%ebp)
  800c0f:	6a 78                	push   $0x78
  800c11:	8b 45 08             	mov    0x8(%ebp),%eax
  800c14:	ff d0                	call   *%eax
  800c16:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800c19:	8b 45 14             	mov    0x14(%ebp),%eax
  800c1c:	83 c0 04             	add    $0x4,%eax
  800c1f:	89 45 14             	mov    %eax,0x14(%ebp)
  800c22:	8b 45 14             	mov    0x14(%ebp),%eax
  800c25:	83 e8 04             	sub    $0x4,%eax
  800c28:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800c2a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c2d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800c34:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800c3b:	eb 1f                	jmp    800c5c <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800c3d:	83 ec 08             	sub    $0x8,%esp
  800c40:	ff 75 e8             	pushl  -0x18(%ebp)
  800c43:	8d 45 14             	lea    0x14(%ebp),%eax
  800c46:	50                   	push   %eax
  800c47:	e8 e7 fb ff ff       	call   800833 <getuint>
  800c4c:	83 c4 10             	add    $0x10,%esp
  800c4f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c52:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800c55:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800c5c:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800c60:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800c63:	83 ec 04             	sub    $0x4,%esp
  800c66:	52                   	push   %edx
  800c67:	ff 75 e4             	pushl  -0x1c(%ebp)
  800c6a:	50                   	push   %eax
  800c6b:	ff 75 f4             	pushl  -0xc(%ebp)
  800c6e:	ff 75 f0             	pushl  -0x10(%ebp)
  800c71:	ff 75 0c             	pushl  0xc(%ebp)
  800c74:	ff 75 08             	pushl  0x8(%ebp)
  800c77:	e8 00 fb ff ff       	call   80077c <printnum>
  800c7c:	83 c4 20             	add    $0x20,%esp
			break;
  800c7f:	eb 46                	jmp    800cc7 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800c81:	83 ec 08             	sub    $0x8,%esp
  800c84:	ff 75 0c             	pushl  0xc(%ebp)
  800c87:	53                   	push   %ebx
  800c88:	8b 45 08             	mov    0x8(%ebp),%eax
  800c8b:	ff d0                	call   *%eax
  800c8d:	83 c4 10             	add    $0x10,%esp
			break;
  800c90:	eb 35                	jmp    800cc7 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800c92:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
			break;
  800c99:	eb 2c                	jmp    800cc7 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800c9b:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
			break;
  800ca2:	eb 23                	jmp    800cc7 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800ca4:	83 ec 08             	sub    $0x8,%esp
  800ca7:	ff 75 0c             	pushl  0xc(%ebp)
  800caa:	6a 25                	push   $0x25
  800cac:	8b 45 08             	mov    0x8(%ebp),%eax
  800caf:	ff d0                	call   *%eax
  800cb1:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800cb4:	ff 4d 10             	decl   0x10(%ebp)
  800cb7:	eb 03                	jmp    800cbc <vprintfmt+0x3c3>
  800cb9:	ff 4d 10             	decl   0x10(%ebp)
  800cbc:	8b 45 10             	mov    0x10(%ebp),%eax
  800cbf:	48                   	dec    %eax
  800cc0:	8a 00                	mov    (%eax),%al
  800cc2:	3c 25                	cmp    $0x25,%al
  800cc4:	75 f3                	jne    800cb9 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800cc6:	90                   	nop
		}
	}
  800cc7:	e9 35 fc ff ff       	jmp    800901 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800ccc:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800ccd:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800cd0:	5b                   	pop    %ebx
  800cd1:	5e                   	pop    %esi
  800cd2:	5d                   	pop    %ebp
  800cd3:	c3                   	ret    

00800cd4 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800cd4:	55                   	push   %ebp
  800cd5:	89 e5                	mov    %esp,%ebp
  800cd7:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800cda:	8d 45 10             	lea    0x10(%ebp),%eax
  800cdd:	83 c0 04             	add    $0x4,%eax
  800ce0:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800ce3:	8b 45 10             	mov    0x10(%ebp),%eax
  800ce6:	ff 75 f4             	pushl  -0xc(%ebp)
  800ce9:	50                   	push   %eax
  800cea:	ff 75 0c             	pushl  0xc(%ebp)
  800ced:	ff 75 08             	pushl  0x8(%ebp)
  800cf0:	e8 04 fc ff ff       	call   8008f9 <vprintfmt>
  800cf5:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800cf8:	90                   	nop
  800cf9:	c9                   	leave  
  800cfa:	c3                   	ret    

00800cfb <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800cfb:	55                   	push   %ebp
  800cfc:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800cfe:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d01:	8b 40 08             	mov    0x8(%eax),%eax
  800d04:	8d 50 01             	lea    0x1(%eax),%edx
  800d07:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d0a:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800d0d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d10:	8b 10                	mov    (%eax),%edx
  800d12:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d15:	8b 40 04             	mov    0x4(%eax),%eax
  800d18:	39 c2                	cmp    %eax,%edx
  800d1a:	73 12                	jae    800d2e <sprintputch+0x33>
		*b->buf++ = ch;
  800d1c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d1f:	8b 00                	mov    (%eax),%eax
  800d21:	8d 48 01             	lea    0x1(%eax),%ecx
  800d24:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d27:	89 0a                	mov    %ecx,(%edx)
  800d29:	8b 55 08             	mov    0x8(%ebp),%edx
  800d2c:	88 10                	mov    %dl,(%eax)
}
  800d2e:	90                   	nop
  800d2f:	5d                   	pop    %ebp
  800d30:	c3                   	ret    

00800d31 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800d31:	55                   	push   %ebp
  800d32:	89 e5                	mov    %esp,%ebp
  800d34:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800d37:	8b 45 08             	mov    0x8(%ebp),%eax
  800d3a:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800d3d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d40:	8d 50 ff             	lea    -0x1(%eax),%edx
  800d43:	8b 45 08             	mov    0x8(%ebp),%eax
  800d46:	01 d0                	add    %edx,%eax
  800d48:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d4b:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800d52:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800d56:	74 06                	je     800d5e <vsnprintf+0x2d>
  800d58:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800d5c:	7f 07                	jg     800d65 <vsnprintf+0x34>
		return -E_INVAL;
  800d5e:	b8 03 00 00 00       	mov    $0x3,%eax
  800d63:	eb 20                	jmp    800d85 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800d65:	ff 75 14             	pushl  0x14(%ebp)
  800d68:	ff 75 10             	pushl  0x10(%ebp)
  800d6b:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800d6e:	50                   	push   %eax
  800d6f:	68 fb 0c 80 00       	push   $0x800cfb
  800d74:	e8 80 fb ff ff       	call   8008f9 <vprintfmt>
  800d79:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800d7c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800d7f:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800d82:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800d85:	c9                   	leave  
  800d86:	c3                   	ret    

00800d87 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800d87:	55                   	push   %ebp
  800d88:	89 e5                	mov    %esp,%ebp
  800d8a:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800d8d:	8d 45 10             	lea    0x10(%ebp),%eax
  800d90:	83 c0 04             	add    $0x4,%eax
  800d93:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800d96:	8b 45 10             	mov    0x10(%ebp),%eax
  800d99:	ff 75 f4             	pushl  -0xc(%ebp)
  800d9c:	50                   	push   %eax
  800d9d:	ff 75 0c             	pushl  0xc(%ebp)
  800da0:	ff 75 08             	pushl  0x8(%ebp)
  800da3:	e8 89 ff ff ff       	call   800d31 <vsnprintf>
  800da8:	83 c4 10             	add    $0x10,%esp
  800dab:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800dae:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800db1:	c9                   	leave  
  800db2:	c3                   	ret    

00800db3 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800db3:	55                   	push   %ebp
  800db4:	89 e5                	mov    %esp,%ebp
  800db6:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800db9:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800dc0:	eb 06                	jmp    800dc8 <strlen+0x15>
		n++;
  800dc2:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800dc5:	ff 45 08             	incl   0x8(%ebp)
  800dc8:	8b 45 08             	mov    0x8(%ebp),%eax
  800dcb:	8a 00                	mov    (%eax),%al
  800dcd:	84 c0                	test   %al,%al
  800dcf:	75 f1                	jne    800dc2 <strlen+0xf>
		n++;
	return n;
  800dd1:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800dd4:	c9                   	leave  
  800dd5:	c3                   	ret    

00800dd6 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800dd6:	55                   	push   %ebp
  800dd7:	89 e5                	mov    %esp,%ebp
  800dd9:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800ddc:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800de3:	eb 09                	jmp    800dee <strnlen+0x18>
		n++;
  800de5:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800de8:	ff 45 08             	incl   0x8(%ebp)
  800deb:	ff 4d 0c             	decl   0xc(%ebp)
  800dee:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800df2:	74 09                	je     800dfd <strnlen+0x27>
  800df4:	8b 45 08             	mov    0x8(%ebp),%eax
  800df7:	8a 00                	mov    (%eax),%al
  800df9:	84 c0                	test   %al,%al
  800dfb:	75 e8                	jne    800de5 <strnlen+0xf>
		n++;
	return n;
  800dfd:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800e00:	c9                   	leave  
  800e01:	c3                   	ret    

00800e02 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800e02:	55                   	push   %ebp
  800e03:	89 e5                	mov    %esp,%ebp
  800e05:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800e08:	8b 45 08             	mov    0x8(%ebp),%eax
  800e0b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800e0e:	90                   	nop
  800e0f:	8b 45 08             	mov    0x8(%ebp),%eax
  800e12:	8d 50 01             	lea    0x1(%eax),%edx
  800e15:	89 55 08             	mov    %edx,0x8(%ebp)
  800e18:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e1b:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e1e:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800e21:	8a 12                	mov    (%edx),%dl
  800e23:	88 10                	mov    %dl,(%eax)
  800e25:	8a 00                	mov    (%eax),%al
  800e27:	84 c0                	test   %al,%al
  800e29:	75 e4                	jne    800e0f <strcpy+0xd>
		/* do nothing */;
	return ret;
  800e2b:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800e2e:	c9                   	leave  
  800e2f:	c3                   	ret    

00800e30 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800e30:	55                   	push   %ebp
  800e31:	89 e5                	mov    %esp,%ebp
  800e33:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800e36:	8b 45 08             	mov    0x8(%ebp),%eax
  800e39:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800e3c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800e43:	eb 1f                	jmp    800e64 <strncpy+0x34>
		*dst++ = *src;
  800e45:	8b 45 08             	mov    0x8(%ebp),%eax
  800e48:	8d 50 01             	lea    0x1(%eax),%edx
  800e4b:	89 55 08             	mov    %edx,0x8(%ebp)
  800e4e:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e51:	8a 12                	mov    (%edx),%dl
  800e53:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800e55:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e58:	8a 00                	mov    (%eax),%al
  800e5a:	84 c0                	test   %al,%al
  800e5c:	74 03                	je     800e61 <strncpy+0x31>
			src++;
  800e5e:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800e61:	ff 45 fc             	incl   -0x4(%ebp)
  800e64:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e67:	3b 45 10             	cmp    0x10(%ebp),%eax
  800e6a:	72 d9                	jb     800e45 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800e6c:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800e6f:	c9                   	leave  
  800e70:	c3                   	ret    

00800e71 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800e71:	55                   	push   %ebp
  800e72:	89 e5                	mov    %esp,%ebp
  800e74:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800e77:	8b 45 08             	mov    0x8(%ebp),%eax
  800e7a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800e7d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e81:	74 30                	je     800eb3 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800e83:	eb 16                	jmp    800e9b <strlcpy+0x2a>
			*dst++ = *src++;
  800e85:	8b 45 08             	mov    0x8(%ebp),%eax
  800e88:	8d 50 01             	lea    0x1(%eax),%edx
  800e8b:	89 55 08             	mov    %edx,0x8(%ebp)
  800e8e:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e91:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e94:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800e97:	8a 12                	mov    (%edx),%dl
  800e99:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800e9b:	ff 4d 10             	decl   0x10(%ebp)
  800e9e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ea2:	74 09                	je     800ead <strlcpy+0x3c>
  800ea4:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ea7:	8a 00                	mov    (%eax),%al
  800ea9:	84 c0                	test   %al,%al
  800eab:	75 d8                	jne    800e85 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800ead:	8b 45 08             	mov    0x8(%ebp),%eax
  800eb0:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800eb3:	8b 55 08             	mov    0x8(%ebp),%edx
  800eb6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800eb9:	29 c2                	sub    %eax,%edx
  800ebb:	89 d0                	mov    %edx,%eax
}
  800ebd:	c9                   	leave  
  800ebe:	c3                   	ret    

00800ebf <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800ebf:	55                   	push   %ebp
  800ec0:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800ec2:	eb 06                	jmp    800eca <strcmp+0xb>
		p++, q++;
  800ec4:	ff 45 08             	incl   0x8(%ebp)
  800ec7:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800eca:	8b 45 08             	mov    0x8(%ebp),%eax
  800ecd:	8a 00                	mov    (%eax),%al
  800ecf:	84 c0                	test   %al,%al
  800ed1:	74 0e                	je     800ee1 <strcmp+0x22>
  800ed3:	8b 45 08             	mov    0x8(%ebp),%eax
  800ed6:	8a 10                	mov    (%eax),%dl
  800ed8:	8b 45 0c             	mov    0xc(%ebp),%eax
  800edb:	8a 00                	mov    (%eax),%al
  800edd:	38 c2                	cmp    %al,%dl
  800edf:	74 e3                	je     800ec4 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800ee1:	8b 45 08             	mov    0x8(%ebp),%eax
  800ee4:	8a 00                	mov    (%eax),%al
  800ee6:	0f b6 d0             	movzbl %al,%edx
  800ee9:	8b 45 0c             	mov    0xc(%ebp),%eax
  800eec:	8a 00                	mov    (%eax),%al
  800eee:	0f b6 c0             	movzbl %al,%eax
  800ef1:	29 c2                	sub    %eax,%edx
  800ef3:	89 d0                	mov    %edx,%eax
}
  800ef5:	5d                   	pop    %ebp
  800ef6:	c3                   	ret    

00800ef7 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800ef7:	55                   	push   %ebp
  800ef8:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800efa:	eb 09                	jmp    800f05 <strncmp+0xe>
		n--, p++, q++;
  800efc:	ff 4d 10             	decl   0x10(%ebp)
  800eff:	ff 45 08             	incl   0x8(%ebp)
  800f02:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800f05:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f09:	74 17                	je     800f22 <strncmp+0x2b>
  800f0b:	8b 45 08             	mov    0x8(%ebp),%eax
  800f0e:	8a 00                	mov    (%eax),%al
  800f10:	84 c0                	test   %al,%al
  800f12:	74 0e                	je     800f22 <strncmp+0x2b>
  800f14:	8b 45 08             	mov    0x8(%ebp),%eax
  800f17:	8a 10                	mov    (%eax),%dl
  800f19:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f1c:	8a 00                	mov    (%eax),%al
  800f1e:	38 c2                	cmp    %al,%dl
  800f20:	74 da                	je     800efc <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800f22:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f26:	75 07                	jne    800f2f <strncmp+0x38>
		return 0;
  800f28:	b8 00 00 00 00       	mov    $0x0,%eax
  800f2d:	eb 14                	jmp    800f43 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800f2f:	8b 45 08             	mov    0x8(%ebp),%eax
  800f32:	8a 00                	mov    (%eax),%al
  800f34:	0f b6 d0             	movzbl %al,%edx
  800f37:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f3a:	8a 00                	mov    (%eax),%al
  800f3c:	0f b6 c0             	movzbl %al,%eax
  800f3f:	29 c2                	sub    %eax,%edx
  800f41:	89 d0                	mov    %edx,%eax
}
  800f43:	5d                   	pop    %ebp
  800f44:	c3                   	ret    

00800f45 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800f45:	55                   	push   %ebp
  800f46:	89 e5                	mov    %esp,%ebp
  800f48:	83 ec 04             	sub    $0x4,%esp
  800f4b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f4e:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800f51:	eb 12                	jmp    800f65 <strchr+0x20>
		if (*s == c)
  800f53:	8b 45 08             	mov    0x8(%ebp),%eax
  800f56:	8a 00                	mov    (%eax),%al
  800f58:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800f5b:	75 05                	jne    800f62 <strchr+0x1d>
			return (char *) s;
  800f5d:	8b 45 08             	mov    0x8(%ebp),%eax
  800f60:	eb 11                	jmp    800f73 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800f62:	ff 45 08             	incl   0x8(%ebp)
  800f65:	8b 45 08             	mov    0x8(%ebp),%eax
  800f68:	8a 00                	mov    (%eax),%al
  800f6a:	84 c0                	test   %al,%al
  800f6c:	75 e5                	jne    800f53 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800f6e:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800f73:	c9                   	leave  
  800f74:	c3                   	ret    

00800f75 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800f75:	55                   	push   %ebp
  800f76:	89 e5                	mov    %esp,%ebp
  800f78:	83 ec 04             	sub    $0x4,%esp
  800f7b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f7e:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800f81:	eb 0d                	jmp    800f90 <strfind+0x1b>
		if (*s == c)
  800f83:	8b 45 08             	mov    0x8(%ebp),%eax
  800f86:	8a 00                	mov    (%eax),%al
  800f88:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800f8b:	74 0e                	je     800f9b <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800f8d:	ff 45 08             	incl   0x8(%ebp)
  800f90:	8b 45 08             	mov    0x8(%ebp),%eax
  800f93:	8a 00                	mov    (%eax),%al
  800f95:	84 c0                	test   %al,%al
  800f97:	75 ea                	jne    800f83 <strfind+0xe>
  800f99:	eb 01                	jmp    800f9c <strfind+0x27>
		if (*s == c)
			break;
  800f9b:	90                   	nop
	return (char *) s;
  800f9c:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f9f:	c9                   	leave  
  800fa0:	c3                   	ret    

00800fa1 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800fa1:	55                   	push   %ebp
  800fa2:	89 e5                	mov    %esp,%ebp
  800fa4:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800fa7:	8b 45 08             	mov    0x8(%ebp),%eax
  800faa:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800fad:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800fb1:	76 63                	jbe    801016 <memset+0x75>
		uint64 data_block = c;
  800fb3:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fb6:	99                   	cltd   
  800fb7:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800fba:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800fbd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fc0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fc3:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800fc7:	c1 e0 08             	shl    $0x8,%eax
  800fca:	09 45 f0             	or     %eax,-0x10(%ebp)
  800fcd:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800fd0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fd3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fd6:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800fda:	c1 e0 10             	shl    $0x10,%eax
  800fdd:	09 45 f0             	or     %eax,-0x10(%ebp)
  800fe0:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800fe3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fe6:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fe9:	89 c2                	mov    %eax,%edx
  800feb:	b8 00 00 00 00       	mov    $0x0,%eax
  800ff0:	09 45 f0             	or     %eax,-0x10(%ebp)
  800ff3:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800ff6:	eb 18                	jmp    801010 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800ff8:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800ffb:	8d 41 08             	lea    0x8(%ecx),%eax
  800ffe:	89 45 fc             	mov    %eax,-0x4(%ebp)
  801001:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801004:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801007:	89 01                	mov    %eax,(%ecx)
  801009:	89 51 04             	mov    %edx,0x4(%ecx)
  80100c:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  801010:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801014:	77 e2                	ja     800ff8 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  801016:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80101a:	74 23                	je     80103f <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  80101c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80101f:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  801022:	eb 0e                	jmp    801032 <memset+0x91>
			*p8++ = (uint8)c;
  801024:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801027:	8d 50 01             	lea    0x1(%eax),%edx
  80102a:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80102d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801030:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  801032:	8b 45 10             	mov    0x10(%ebp),%eax
  801035:	8d 50 ff             	lea    -0x1(%eax),%edx
  801038:	89 55 10             	mov    %edx,0x10(%ebp)
  80103b:	85 c0                	test   %eax,%eax
  80103d:	75 e5                	jne    801024 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  80103f:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801042:	c9                   	leave  
  801043:	c3                   	ret    

00801044 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  801044:	55                   	push   %ebp
  801045:	89 e5                	mov    %esp,%ebp
  801047:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  80104a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80104d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  801050:	8b 45 08             	mov    0x8(%ebp),%eax
  801053:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  801056:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80105a:	76 24                	jbe    801080 <memcpy+0x3c>
		while(n >= 8){
  80105c:	eb 1c                	jmp    80107a <memcpy+0x36>
			*d64 = *s64;
  80105e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801061:	8b 50 04             	mov    0x4(%eax),%edx
  801064:	8b 00                	mov    (%eax),%eax
  801066:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801069:	89 01                	mov    %eax,(%ecx)
  80106b:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  80106e:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  801072:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  801076:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  80107a:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80107e:	77 de                	ja     80105e <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  801080:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801084:	74 31                	je     8010b7 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  801086:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801089:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  80108c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80108f:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  801092:	eb 16                	jmp    8010aa <memcpy+0x66>
			*d8++ = *s8++;
  801094:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801097:	8d 50 01             	lea    0x1(%eax),%edx
  80109a:	89 55 f0             	mov    %edx,-0x10(%ebp)
  80109d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010a0:	8d 4a 01             	lea    0x1(%edx),%ecx
  8010a3:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  8010a6:	8a 12                	mov    (%edx),%dl
  8010a8:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  8010aa:	8b 45 10             	mov    0x10(%ebp),%eax
  8010ad:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010b0:	89 55 10             	mov    %edx,0x10(%ebp)
  8010b3:	85 c0                	test   %eax,%eax
  8010b5:	75 dd                	jne    801094 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  8010b7:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8010ba:	c9                   	leave  
  8010bb:	c3                   	ret    

008010bc <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  8010bc:	55                   	push   %ebp
  8010bd:	89 e5                	mov    %esp,%ebp
  8010bf:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  8010c2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010c5:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  8010c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8010cb:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  8010ce:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010d1:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8010d4:	73 50                	jae    801126 <memmove+0x6a>
  8010d6:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8010d9:	8b 45 10             	mov    0x10(%ebp),%eax
  8010dc:	01 d0                	add    %edx,%eax
  8010de:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8010e1:	76 43                	jbe    801126 <memmove+0x6a>
		s += n;
  8010e3:	8b 45 10             	mov    0x10(%ebp),%eax
  8010e6:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  8010e9:	8b 45 10             	mov    0x10(%ebp),%eax
  8010ec:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  8010ef:	eb 10                	jmp    801101 <memmove+0x45>
			*--d = *--s;
  8010f1:	ff 4d f8             	decl   -0x8(%ebp)
  8010f4:	ff 4d fc             	decl   -0x4(%ebp)
  8010f7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010fa:	8a 10                	mov    (%eax),%dl
  8010fc:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010ff:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  801101:	8b 45 10             	mov    0x10(%ebp),%eax
  801104:	8d 50 ff             	lea    -0x1(%eax),%edx
  801107:	89 55 10             	mov    %edx,0x10(%ebp)
  80110a:	85 c0                	test   %eax,%eax
  80110c:	75 e3                	jne    8010f1 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  80110e:	eb 23                	jmp    801133 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  801110:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801113:	8d 50 01             	lea    0x1(%eax),%edx
  801116:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801119:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80111c:	8d 4a 01             	lea    0x1(%edx),%ecx
  80111f:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  801122:	8a 12                	mov    (%edx),%dl
  801124:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  801126:	8b 45 10             	mov    0x10(%ebp),%eax
  801129:	8d 50 ff             	lea    -0x1(%eax),%edx
  80112c:	89 55 10             	mov    %edx,0x10(%ebp)
  80112f:	85 c0                	test   %eax,%eax
  801131:	75 dd                	jne    801110 <memmove+0x54>
			*d++ = *s++;

	return dst;
  801133:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801136:	c9                   	leave  
  801137:	c3                   	ret    

00801138 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801138:	55                   	push   %ebp
  801139:	89 e5                	mov    %esp,%ebp
  80113b:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  80113e:	8b 45 08             	mov    0x8(%ebp),%eax
  801141:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  801144:	8b 45 0c             	mov    0xc(%ebp),%eax
  801147:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  80114a:	eb 2a                	jmp    801176 <memcmp+0x3e>
		if (*s1 != *s2)
  80114c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80114f:	8a 10                	mov    (%eax),%dl
  801151:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801154:	8a 00                	mov    (%eax),%al
  801156:	38 c2                	cmp    %al,%dl
  801158:	74 16                	je     801170 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  80115a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80115d:	8a 00                	mov    (%eax),%al
  80115f:	0f b6 d0             	movzbl %al,%edx
  801162:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801165:	8a 00                	mov    (%eax),%al
  801167:	0f b6 c0             	movzbl %al,%eax
  80116a:	29 c2                	sub    %eax,%edx
  80116c:	89 d0                	mov    %edx,%eax
  80116e:	eb 18                	jmp    801188 <memcmp+0x50>
		s1++, s2++;
  801170:	ff 45 fc             	incl   -0x4(%ebp)
  801173:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801176:	8b 45 10             	mov    0x10(%ebp),%eax
  801179:	8d 50 ff             	lea    -0x1(%eax),%edx
  80117c:	89 55 10             	mov    %edx,0x10(%ebp)
  80117f:	85 c0                	test   %eax,%eax
  801181:	75 c9                	jne    80114c <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  801183:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801188:	c9                   	leave  
  801189:	c3                   	ret    

0080118a <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  80118a:	55                   	push   %ebp
  80118b:	89 e5                	mov    %esp,%ebp
  80118d:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  801190:	8b 55 08             	mov    0x8(%ebp),%edx
  801193:	8b 45 10             	mov    0x10(%ebp),%eax
  801196:	01 d0                	add    %edx,%eax
  801198:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  80119b:	eb 15                	jmp    8011b2 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  80119d:	8b 45 08             	mov    0x8(%ebp),%eax
  8011a0:	8a 00                	mov    (%eax),%al
  8011a2:	0f b6 d0             	movzbl %al,%edx
  8011a5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011a8:	0f b6 c0             	movzbl %al,%eax
  8011ab:	39 c2                	cmp    %eax,%edx
  8011ad:	74 0d                	je     8011bc <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  8011af:	ff 45 08             	incl   0x8(%ebp)
  8011b2:	8b 45 08             	mov    0x8(%ebp),%eax
  8011b5:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8011b8:	72 e3                	jb     80119d <memfind+0x13>
  8011ba:	eb 01                	jmp    8011bd <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  8011bc:	90                   	nop
	return (void *) s;
  8011bd:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8011c0:	c9                   	leave  
  8011c1:	c3                   	ret    

008011c2 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  8011c2:	55                   	push   %ebp
  8011c3:	89 e5                	mov    %esp,%ebp
  8011c5:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  8011c8:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  8011cf:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8011d6:	eb 03                	jmp    8011db <strtol+0x19>
		s++;
  8011d8:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8011db:	8b 45 08             	mov    0x8(%ebp),%eax
  8011de:	8a 00                	mov    (%eax),%al
  8011e0:	3c 20                	cmp    $0x20,%al
  8011e2:	74 f4                	je     8011d8 <strtol+0x16>
  8011e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8011e7:	8a 00                	mov    (%eax),%al
  8011e9:	3c 09                	cmp    $0x9,%al
  8011eb:	74 eb                	je     8011d8 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  8011ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8011f0:	8a 00                	mov    (%eax),%al
  8011f2:	3c 2b                	cmp    $0x2b,%al
  8011f4:	75 05                	jne    8011fb <strtol+0x39>
		s++;
  8011f6:	ff 45 08             	incl   0x8(%ebp)
  8011f9:	eb 13                	jmp    80120e <strtol+0x4c>
	else if (*s == '-')
  8011fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8011fe:	8a 00                	mov    (%eax),%al
  801200:	3c 2d                	cmp    $0x2d,%al
  801202:	75 0a                	jne    80120e <strtol+0x4c>
		s++, neg = 1;
  801204:	ff 45 08             	incl   0x8(%ebp)
  801207:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  80120e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801212:	74 06                	je     80121a <strtol+0x58>
  801214:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801218:	75 20                	jne    80123a <strtol+0x78>
  80121a:	8b 45 08             	mov    0x8(%ebp),%eax
  80121d:	8a 00                	mov    (%eax),%al
  80121f:	3c 30                	cmp    $0x30,%al
  801221:	75 17                	jne    80123a <strtol+0x78>
  801223:	8b 45 08             	mov    0x8(%ebp),%eax
  801226:	40                   	inc    %eax
  801227:	8a 00                	mov    (%eax),%al
  801229:	3c 78                	cmp    $0x78,%al
  80122b:	75 0d                	jne    80123a <strtol+0x78>
		s += 2, base = 16;
  80122d:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  801231:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801238:	eb 28                	jmp    801262 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  80123a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80123e:	75 15                	jne    801255 <strtol+0x93>
  801240:	8b 45 08             	mov    0x8(%ebp),%eax
  801243:	8a 00                	mov    (%eax),%al
  801245:	3c 30                	cmp    $0x30,%al
  801247:	75 0c                	jne    801255 <strtol+0x93>
		s++, base = 8;
  801249:	ff 45 08             	incl   0x8(%ebp)
  80124c:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801253:	eb 0d                	jmp    801262 <strtol+0xa0>
	else if (base == 0)
  801255:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801259:	75 07                	jne    801262 <strtol+0xa0>
		base = 10;
  80125b:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801262:	8b 45 08             	mov    0x8(%ebp),%eax
  801265:	8a 00                	mov    (%eax),%al
  801267:	3c 2f                	cmp    $0x2f,%al
  801269:	7e 19                	jle    801284 <strtol+0xc2>
  80126b:	8b 45 08             	mov    0x8(%ebp),%eax
  80126e:	8a 00                	mov    (%eax),%al
  801270:	3c 39                	cmp    $0x39,%al
  801272:	7f 10                	jg     801284 <strtol+0xc2>
			dig = *s - '0';
  801274:	8b 45 08             	mov    0x8(%ebp),%eax
  801277:	8a 00                	mov    (%eax),%al
  801279:	0f be c0             	movsbl %al,%eax
  80127c:	83 e8 30             	sub    $0x30,%eax
  80127f:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801282:	eb 42                	jmp    8012c6 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801284:	8b 45 08             	mov    0x8(%ebp),%eax
  801287:	8a 00                	mov    (%eax),%al
  801289:	3c 60                	cmp    $0x60,%al
  80128b:	7e 19                	jle    8012a6 <strtol+0xe4>
  80128d:	8b 45 08             	mov    0x8(%ebp),%eax
  801290:	8a 00                	mov    (%eax),%al
  801292:	3c 7a                	cmp    $0x7a,%al
  801294:	7f 10                	jg     8012a6 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801296:	8b 45 08             	mov    0x8(%ebp),%eax
  801299:	8a 00                	mov    (%eax),%al
  80129b:	0f be c0             	movsbl %al,%eax
  80129e:	83 e8 57             	sub    $0x57,%eax
  8012a1:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8012a4:	eb 20                	jmp    8012c6 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  8012a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8012a9:	8a 00                	mov    (%eax),%al
  8012ab:	3c 40                	cmp    $0x40,%al
  8012ad:	7e 39                	jle    8012e8 <strtol+0x126>
  8012af:	8b 45 08             	mov    0x8(%ebp),%eax
  8012b2:	8a 00                	mov    (%eax),%al
  8012b4:	3c 5a                	cmp    $0x5a,%al
  8012b6:	7f 30                	jg     8012e8 <strtol+0x126>
			dig = *s - 'A' + 10;
  8012b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8012bb:	8a 00                	mov    (%eax),%al
  8012bd:	0f be c0             	movsbl %al,%eax
  8012c0:	83 e8 37             	sub    $0x37,%eax
  8012c3:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  8012c6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8012c9:	3b 45 10             	cmp    0x10(%ebp),%eax
  8012cc:	7d 19                	jge    8012e7 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  8012ce:	ff 45 08             	incl   0x8(%ebp)
  8012d1:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012d4:	0f af 45 10          	imul   0x10(%ebp),%eax
  8012d8:	89 c2                	mov    %eax,%edx
  8012da:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8012dd:	01 d0                	add    %edx,%eax
  8012df:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  8012e2:	e9 7b ff ff ff       	jmp    801262 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  8012e7:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  8012e8:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8012ec:	74 08                	je     8012f6 <strtol+0x134>
		*endptr = (char *) s;
  8012ee:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012f1:	8b 55 08             	mov    0x8(%ebp),%edx
  8012f4:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  8012f6:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8012fa:	74 07                	je     801303 <strtol+0x141>
  8012fc:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012ff:	f7 d8                	neg    %eax
  801301:	eb 03                	jmp    801306 <strtol+0x144>
  801303:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801306:	c9                   	leave  
  801307:	c3                   	ret    

00801308 <ltostr>:

void
ltostr(long value, char *str)
{
  801308:	55                   	push   %ebp
  801309:	89 e5                	mov    %esp,%ebp
  80130b:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  80130e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801315:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  80131c:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801320:	79 13                	jns    801335 <ltostr+0x2d>
	{
		neg = 1;
  801322:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801329:	8b 45 0c             	mov    0xc(%ebp),%eax
  80132c:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  80132f:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801332:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801335:	8b 45 08             	mov    0x8(%ebp),%eax
  801338:	b9 0a 00 00 00       	mov    $0xa,%ecx
  80133d:	99                   	cltd   
  80133e:	f7 f9                	idiv   %ecx
  801340:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801343:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801346:	8d 50 01             	lea    0x1(%eax),%edx
  801349:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80134c:	89 c2                	mov    %eax,%edx
  80134e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801351:	01 d0                	add    %edx,%eax
  801353:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801356:	83 c2 30             	add    $0x30,%edx
  801359:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  80135b:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80135e:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801363:	f7 e9                	imul   %ecx
  801365:	c1 fa 02             	sar    $0x2,%edx
  801368:	89 c8                	mov    %ecx,%eax
  80136a:	c1 f8 1f             	sar    $0x1f,%eax
  80136d:	29 c2                	sub    %eax,%edx
  80136f:	89 d0                	mov    %edx,%eax
  801371:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801374:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801378:	75 bb                	jne    801335 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  80137a:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801381:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801384:	48                   	dec    %eax
  801385:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801388:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80138c:	74 3d                	je     8013cb <ltostr+0xc3>
		start = 1 ;
  80138e:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801395:	eb 34                	jmp    8013cb <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801397:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80139a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80139d:	01 d0                	add    %edx,%eax
  80139f:	8a 00                	mov    (%eax),%al
  8013a1:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8013a4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8013a7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013aa:	01 c2                	add    %eax,%edx
  8013ac:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8013af:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013b2:	01 c8                	add    %ecx,%eax
  8013b4:	8a 00                	mov    (%eax),%al
  8013b6:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  8013b8:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8013bb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013be:	01 c2                	add    %eax,%edx
  8013c0:	8a 45 eb             	mov    -0x15(%ebp),%al
  8013c3:	88 02                	mov    %al,(%edx)
		start++ ;
  8013c5:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8013c8:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8013cb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8013ce:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8013d1:	7c c4                	jl     801397 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  8013d3:	8b 55 f8             	mov    -0x8(%ebp),%edx
  8013d6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013d9:	01 d0                	add    %edx,%eax
  8013db:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  8013de:	90                   	nop
  8013df:	c9                   	leave  
  8013e0:	c3                   	ret    

008013e1 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  8013e1:	55                   	push   %ebp
  8013e2:	89 e5                	mov    %esp,%ebp
  8013e4:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  8013e7:	ff 75 08             	pushl  0x8(%ebp)
  8013ea:	e8 c4 f9 ff ff       	call   800db3 <strlen>
  8013ef:	83 c4 04             	add    $0x4,%esp
  8013f2:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  8013f5:	ff 75 0c             	pushl  0xc(%ebp)
  8013f8:	e8 b6 f9 ff ff       	call   800db3 <strlen>
  8013fd:	83 c4 04             	add    $0x4,%esp
  801400:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801403:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  80140a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801411:	eb 17                	jmp    80142a <strcconcat+0x49>
		final[s] = str1[s] ;
  801413:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801416:	8b 45 10             	mov    0x10(%ebp),%eax
  801419:	01 c2                	add    %eax,%edx
  80141b:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80141e:	8b 45 08             	mov    0x8(%ebp),%eax
  801421:	01 c8                	add    %ecx,%eax
  801423:	8a 00                	mov    (%eax),%al
  801425:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801427:	ff 45 fc             	incl   -0x4(%ebp)
  80142a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80142d:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801430:	7c e1                	jl     801413 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801432:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801439:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801440:	eb 1f                	jmp    801461 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801442:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801445:	8d 50 01             	lea    0x1(%eax),%edx
  801448:	89 55 fc             	mov    %edx,-0x4(%ebp)
  80144b:	89 c2                	mov    %eax,%edx
  80144d:	8b 45 10             	mov    0x10(%ebp),%eax
  801450:	01 c2                	add    %eax,%edx
  801452:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801455:	8b 45 0c             	mov    0xc(%ebp),%eax
  801458:	01 c8                	add    %ecx,%eax
  80145a:	8a 00                	mov    (%eax),%al
  80145c:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  80145e:	ff 45 f8             	incl   -0x8(%ebp)
  801461:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801464:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801467:	7c d9                	jl     801442 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801469:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80146c:	8b 45 10             	mov    0x10(%ebp),%eax
  80146f:	01 d0                	add    %edx,%eax
  801471:	c6 00 00             	movb   $0x0,(%eax)
}
  801474:	90                   	nop
  801475:	c9                   	leave  
  801476:	c3                   	ret    

00801477 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801477:	55                   	push   %ebp
  801478:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  80147a:	8b 45 14             	mov    0x14(%ebp),%eax
  80147d:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801483:	8b 45 14             	mov    0x14(%ebp),%eax
  801486:	8b 00                	mov    (%eax),%eax
  801488:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80148f:	8b 45 10             	mov    0x10(%ebp),%eax
  801492:	01 d0                	add    %edx,%eax
  801494:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  80149a:	eb 0c                	jmp    8014a8 <strsplit+0x31>
			*string++ = 0;
  80149c:	8b 45 08             	mov    0x8(%ebp),%eax
  80149f:	8d 50 01             	lea    0x1(%eax),%edx
  8014a2:	89 55 08             	mov    %edx,0x8(%ebp)
  8014a5:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8014a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8014ab:	8a 00                	mov    (%eax),%al
  8014ad:	84 c0                	test   %al,%al
  8014af:	74 18                	je     8014c9 <strsplit+0x52>
  8014b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8014b4:	8a 00                	mov    (%eax),%al
  8014b6:	0f be c0             	movsbl %al,%eax
  8014b9:	50                   	push   %eax
  8014ba:	ff 75 0c             	pushl  0xc(%ebp)
  8014bd:	e8 83 fa ff ff       	call   800f45 <strchr>
  8014c2:	83 c4 08             	add    $0x8,%esp
  8014c5:	85 c0                	test   %eax,%eax
  8014c7:	75 d3                	jne    80149c <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  8014c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8014cc:	8a 00                	mov    (%eax),%al
  8014ce:	84 c0                	test   %al,%al
  8014d0:	74 5a                	je     80152c <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  8014d2:	8b 45 14             	mov    0x14(%ebp),%eax
  8014d5:	8b 00                	mov    (%eax),%eax
  8014d7:	83 f8 0f             	cmp    $0xf,%eax
  8014da:	75 07                	jne    8014e3 <strsplit+0x6c>
		{
			return 0;
  8014dc:	b8 00 00 00 00       	mov    $0x0,%eax
  8014e1:	eb 66                	jmp    801549 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  8014e3:	8b 45 14             	mov    0x14(%ebp),%eax
  8014e6:	8b 00                	mov    (%eax),%eax
  8014e8:	8d 48 01             	lea    0x1(%eax),%ecx
  8014eb:	8b 55 14             	mov    0x14(%ebp),%edx
  8014ee:	89 0a                	mov    %ecx,(%edx)
  8014f0:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8014f7:	8b 45 10             	mov    0x10(%ebp),%eax
  8014fa:	01 c2                	add    %eax,%edx
  8014fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8014ff:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801501:	eb 03                	jmp    801506 <strsplit+0x8f>
			string++;
  801503:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801506:	8b 45 08             	mov    0x8(%ebp),%eax
  801509:	8a 00                	mov    (%eax),%al
  80150b:	84 c0                	test   %al,%al
  80150d:	74 8b                	je     80149a <strsplit+0x23>
  80150f:	8b 45 08             	mov    0x8(%ebp),%eax
  801512:	8a 00                	mov    (%eax),%al
  801514:	0f be c0             	movsbl %al,%eax
  801517:	50                   	push   %eax
  801518:	ff 75 0c             	pushl  0xc(%ebp)
  80151b:	e8 25 fa ff ff       	call   800f45 <strchr>
  801520:	83 c4 08             	add    $0x8,%esp
  801523:	85 c0                	test   %eax,%eax
  801525:	74 dc                	je     801503 <strsplit+0x8c>
			string++;
	}
  801527:	e9 6e ff ff ff       	jmp    80149a <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  80152c:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  80152d:	8b 45 14             	mov    0x14(%ebp),%eax
  801530:	8b 00                	mov    (%eax),%eax
  801532:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801539:	8b 45 10             	mov    0x10(%ebp),%eax
  80153c:	01 d0                	add    %edx,%eax
  80153e:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801544:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801549:	c9                   	leave  
  80154a:	c3                   	ret    

0080154b <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  80154b:	55                   	push   %ebp
  80154c:	89 e5                	mov    %esp,%ebp
  80154e:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801551:	8b 45 08             	mov    0x8(%ebp),%eax
  801554:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801557:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80155e:	eb 4a                	jmp    8015aa <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801560:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801563:	8b 45 08             	mov    0x8(%ebp),%eax
  801566:	01 c2                	add    %eax,%edx
  801568:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80156b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80156e:	01 c8                	add    %ecx,%eax
  801570:	8a 00                	mov    (%eax),%al
  801572:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801574:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801577:	8b 45 0c             	mov    0xc(%ebp),%eax
  80157a:	01 d0                	add    %edx,%eax
  80157c:	8a 00                	mov    (%eax),%al
  80157e:	3c 40                	cmp    $0x40,%al
  801580:	7e 25                	jle    8015a7 <str2lower+0x5c>
  801582:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801585:	8b 45 0c             	mov    0xc(%ebp),%eax
  801588:	01 d0                	add    %edx,%eax
  80158a:	8a 00                	mov    (%eax),%al
  80158c:	3c 5a                	cmp    $0x5a,%al
  80158e:	7f 17                	jg     8015a7 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801590:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801593:	8b 45 08             	mov    0x8(%ebp),%eax
  801596:	01 d0                	add    %edx,%eax
  801598:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80159b:	8b 55 08             	mov    0x8(%ebp),%edx
  80159e:	01 ca                	add    %ecx,%edx
  8015a0:	8a 12                	mov    (%edx),%dl
  8015a2:	83 c2 20             	add    $0x20,%edx
  8015a5:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8015a7:	ff 45 fc             	incl   -0x4(%ebp)
  8015aa:	ff 75 0c             	pushl  0xc(%ebp)
  8015ad:	e8 01 f8 ff ff       	call   800db3 <strlen>
  8015b2:	83 c4 04             	add    $0x4,%esp
  8015b5:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8015b8:	7f a6                	jg     801560 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  8015ba:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8015bd:	c9                   	leave  
  8015be:	c3                   	ret    

008015bf <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  8015bf:	55                   	push   %ebp
  8015c0:	89 e5                	mov    %esp,%ebp
  8015c2:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  8015c5:	a1 10 40 80 00       	mov    0x804010,%eax
  8015ca:	85 c0                	test   %eax,%eax
  8015cc:	74 2d                	je     8015fb <uheap_init+0x3c>
	{
		buddy_init();
  8015ce:	e8 42 0c 00 00       	call   802215 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  8015d3:	e8 ec 0a 00 00       	call   8020c4 <sys_get_uheap_strategy>
  8015d8:	a3 b8 40 98 00       	mov    %eax,0x9840b8
		uheapPageAllocStart = USER_HEAP_START;
  8015dd:	c7 05 a0 41 a0 00 00 	movl   $0x80000000,0xa041a0
  8015e4:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  8015e7:	c7 05 d4 40 a0 00 00 	movl   $0x80000000,0xa040d4
  8015ee:	00 00 80 
		__firstTimeFlag = 0;
  8015f1:	c7 05 10 40 80 00 00 	movl   $0x0,0x804010
  8015f8:	00 00 00 
	}
}
  8015fb:	90                   	nop
  8015fc:	c9                   	leave  
  8015fd:	c3                   	ret    

008015fe <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  8015fe:	55                   	push   %ebp
  8015ff:	89 e5                	mov    %esp,%ebp
  801601:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  801604:	8b 45 08             	mov    0x8(%ebp),%eax
  801607:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  80160a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80160d:	05 00 00 00 80       	add    $0x80000000,%eax
  801612:	c1 e8 0c             	shr    $0xc,%eax
  801615:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  801618:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80161b:	c9                   	leave  
  80161c:	c3                   	ret    

0080161d <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  80161d:	55                   	push   %ebp
  80161e:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  801620:	8b 45 08             	mov    0x8(%ebp),%eax
  801623:	05 00 00 08 00       	add    $0x80000,%eax
  801628:	c1 e0 0c             	shl    $0xc,%eax
}
  80162b:	5d                   	pop    %ebp
  80162c:	c3                   	ret    

0080162d <uremgap>:

void uremgap(uint32 curgap)
{
  80162d:	55                   	push   %ebp
  80162e:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  801630:	8b 45 08             	mov    0x8(%ebp),%eax
  801633:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  80163a:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  80163f:	74 1d                	je     80165e <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  801641:	8b 45 08             	mov    0x8(%ebp),%eax
  801644:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  80164b:	8b 55 08             	mov    0x8(%ebp),%edx
  80164e:	8b 14 95 a0 40 90 00 	mov    0x9040a0(,%edx,4),%edx
  801655:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)
  80165c:	eb 0f                	jmp    80166d <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  80165e:	8b 45 08             	mov    0x8(%ebp),%eax
  801661:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801668:	a3 0c 40 80 00       	mov    %eax,0x80400c

    if (uprev[curgap] != UMAXXING)
  80166d:	8b 45 08             	mov    0x8(%ebp),%eax
  801670:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801677:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  80167c:	74 1d                	je     80169b <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  80167e:	8b 45 08             	mov    0x8(%ebp),%eax
  801681:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801688:	8b 55 08             	mov    0x8(%ebp),%edx
  80168b:	8b 14 95 80 40 88 00 	mov    0x884080(,%edx,4),%edx
  801692:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
  801699:	eb 0f                	jmp    8016aa <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  80169b:	8b 45 08             	mov    0x8(%ebp),%eax
  80169e:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  8016a5:	a3 08 40 80 00       	mov    %eax,0x804008

    unext[curgap] = UMAXXING;
  8016aa:	8b 45 08             	mov    0x8(%ebp),%eax
  8016ad:	c7 04 85 80 40 88 00 	movl   $0xa0000000,0x884080(,%eax,4)
  8016b4:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  8016b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8016bb:	c7 04 85 a0 40 90 00 	movl   $0xa0000000,0x9040a0(,%eax,4)
  8016c2:	00 00 00 a0 
}
  8016c6:	90                   	nop
  8016c7:	5d                   	pop    %ebp
  8016c8:	c3                   	ret    

008016c9 <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  8016c9:	55                   	push   %ebp
  8016ca:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  8016cc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016cf:	8b 55 08             	mov    0x8(%ebp),%edx
  8016d2:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)

    if (idxafter == UMAXXING)
  8016d9:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  8016e0:	75 1a                	jne    8016fc <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  8016e2:	8b 15 08 40 80 00    	mov    0x804008,%edx
  8016e8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016eb:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
        UFirstGap = curgap;
  8016f2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016f5:	a3 08 40 80 00       	mov    %eax,0x804008
  8016fa:	eb 21                	jmp    80171d <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  8016fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8016ff:	8b 14 85 80 40 88 00 	mov    0x884080(,%eax,4),%edx
  801706:	8b 45 0c             	mov    0xc(%ebp),%eax
  801709:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
        unext[idxafter] = curgap;
  801710:	8b 45 08             	mov    0x8(%ebp),%eax
  801713:	8b 55 0c             	mov    0xc(%ebp),%edx
  801716:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  80171d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801720:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801727:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  80172c:	74 16                	je     801744 <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  80172e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801731:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801738:	8b 55 0c             	mov    0xc(%ebp),%edx
  80173b:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)
    else
        ULastGap = curgap;
}
  801742:	eb 08                	jmp    80174c <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  801744:	8b 45 0c             	mov    0xc(%ebp),%eax
  801747:	a3 0c 40 80 00       	mov    %eax,0x80400c
}
  80174c:	90                   	nop
  80174d:	5d                   	pop    %ebp
  80174e:	c3                   	ret    

0080174f <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  80174f:	55                   	push   %ebp
  801750:	89 e5                	mov    %esp,%ebp
  801752:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  801755:	83 ec 0c             	sub    $0xc,%esp
  801758:	68 00 10 00 00       	push   $0x1000
  80175d:	e8 6a 00 00 00       	call   8017cc <malloc>
  801762:	83 c4 10             	add    $0x10,%esp
  801765:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  801768:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80176c:	75 07                	jne    801775 <create_buddy_space+0x26>
  80176e:	b8 00 00 00 00       	mov    $0x0,%eax
  801773:	eb 22                	jmp    801797 <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  801775:	83 ec 0c             	sub    $0xc,%esp
  801778:	ff 75 f4             	pushl  -0xc(%ebp)
  80177b:	e8 7e fe ff ff       	call   8015fe <ugetindex>
  801780:	83 c4 10             	add    $0x10,%esp
  801783:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  801786:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801789:	c7 04 85 c0 40 98 00 	movl   $0x1,0x9840c0(,%eax,4)
  801790:	01 00 00 00 
	return va;
  801794:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801797:	c9                   	leave  
  801798:	c3                   	ret    

00801799 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  801799:	55                   	push   %ebp
  80179a:	89 e5                	mov    %esp,%ebp
  80179c:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  80179f:	ff 75 08             	pushl  0x8(%ebp)
  8017a2:	e8 57 fe ff ff       	call   8015fe <ugetindex>
  8017a7:	83 c4 04             	add    $0x4,%esp
  8017aa:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  8017ad:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8017b0:	c7 04 85 c0 40 98 00 	movl   $0x0,0x9840c0(,%eax,4)
  8017b7:	00 00 00 00 
	free(va);
  8017bb:	83 ec 0c             	sub    $0xc,%esp
  8017be:	ff 75 08             	pushl  0x8(%ebp)
  8017c1:	e8 4c 02 00 00       	call   801a12 <free>
  8017c6:	83 c4 10             	add    $0x10,%esp
}
  8017c9:	90                   	nop
  8017ca:	c9                   	leave  
  8017cb:	c3                   	ret    

008017cc <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  8017cc:	55                   	push   %ebp
  8017cd:	89 e5                	mov    %esp,%ebp
  8017cf:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8017d2:	e8 e8 fd ff ff       	call   8015bf <uheap_init>
	if (size == 0) return NULL ;
  8017d7:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8017db:	75 0a                	jne    8017e7 <malloc+0x1b>
  8017dd:	b8 00 00 00 00       	mov    $0x0,%eax
  8017e2:	e9 29 02 00 00       	jmp    801a10 <malloc+0x244>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  8017e7:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  8017ee:	77 13                	ja     801803 <malloc+0x37>
  8017f0:	83 ec 0c             	sub    $0xc,%esp
  8017f3:	ff 75 08             	pushl  0x8(%ebp)
  8017f6:	e8 d4 0a 00 00       	call   8022cf <alloc_block>
  8017fb:	83 c4 10             	add    $0x10,%esp
  8017fe:	e9 0d 02 00 00       	jmp    801a10 <malloc+0x244>
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  801803:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  80180a:	76 0a                	jbe    801816 <malloc+0x4a>
  80180c:	b8 00 00 00 00       	mov    $0x0,%eax
  801811:	e9 fa 01 00 00       	jmp    801a10 <malloc+0x244>
	size = ROUNDUP(size, PAGE_SIZE);
  801816:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  80181d:	8b 55 08             	mov    0x8(%ebp),%edx
  801820:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801823:	01 d0                	add    %edx,%eax
  801825:	48                   	dec    %eax
  801826:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801829:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80182c:	ba 00 00 00 00       	mov    $0x0,%edx
  801831:	f7 75 ec             	divl   -0x14(%ebp)
  801834:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801837:	29 d0                	sub    %edx,%eax
  801839:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 cur, mx = UMAXXING;
  80183c:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801843:	a1 08 40 80 00       	mov    0x804008,%eax
  801848:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80184b:	eb 4b                	jmp    801898 <malloc+0xcc>
	{
		if(usz[cur] == size){
  80184d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801850:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801857:	3b 45 08             	cmp    0x8(%ebp),%eax
  80185a:	75 08                	jne    801864 <malloc+0x98>
			mx = cur;
  80185c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80185f:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  801862:	eb 3d                	jmp    8018a1 <malloc+0xd5>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  801864:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  80186b:	74 18                	je     801885 <malloc+0xb9>
  80186d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801870:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  801877:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80187a:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801881:	39 c2                	cmp    %eax,%edx
  801883:	73 06                	jae    80188b <malloc+0xbf>
  801885:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801888:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	size = ROUNDUP(size, PAGE_SIZE);
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  80188b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80188e:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801895:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801898:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  80189f:	75 ac                	jne    80184d <malloc+0x81>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  8018a1:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  8018a8:	0f 84 a3 00 00 00    	je     801951 <malloc+0x185>
  8018ae:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018b1:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  8018b8:	3b 45 08             	cmp    0x8(%ebp),%eax
  8018bb:	0f 86 90 00 00 00    	jbe    801951 <malloc+0x185>
		uint32 ret = ugetaddr(mx);
  8018c1:	83 ec 0c             	sub    $0xc,%esp
  8018c4:	ff 75 f0             	pushl  -0x10(%ebp)
  8018c7:	e8 51 fd ff ff       	call   80161d <ugetaddr>
  8018cc:	83 c4 10             	add    $0x10,%esp
  8018cf:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  8018d2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018d5:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  8018dc:	2b 45 08             	sub    0x8(%ebp),%eax
  8018df:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  8018e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8018e5:	c1 e8 0c             	shr    $0xc,%eax
  8018e8:	89 c2                	mov    %eax,%edx
  8018ea:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018ed:	01 d0                	add    %edx,%eax
  8018ef:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  8018f2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018f5:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  8018fc:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  8018ff:	83 ec 0c             	sub    $0xc,%esp
  801902:	ff 75 f0             	pushl  -0x10(%ebp)
  801905:	e8 23 fd ff ff       	call   80162d <uremgap>
  80190a:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  80190d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801910:	8b 55 08             	mov    0x8(%ebp),%edx
  801913:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		usz[newadd] = newsz;
  80191a:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80191d:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801920:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		uaddgap(prv, newadd);
  801927:	83 ec 08             	sub    $0x8,%esp
  80192a:	ff 75 dc             	pushl  -0x24(%ebp)
  80192d:	ff 75 d8             	pushl  -0x28(%ebp)
  801930:	e8 94 fd ff ff       	call   8016c9 <uaddgap>
  801935:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  801938:	83 ec 08             	sub    $0x8,%esp
  80193b:	ff 75 08             	pushl  0x8(%ebp)
  80193e:	ff 75 e4             	pushl  -0x1c(%ebp)
  801941:	e8 b3 08 00 00       	call   8021f9 <sys_allocate_user_mem>
  801946:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801949:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80194c:	e9 bf 00 00 00       	jmp    801a10 <malloc+0x244>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  801951:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801958:	74 51                	je     8019ab <malloc+0x1df>
  80195a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80195d:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801964:	3b 45 08             	cmp    0x8(%ebp),%eax
  801967:	75 42                	jne    8019ab <malloc+0x1df>
		uint32 ret = ugetaddr(mx);
  801969:	83 ec 0c             	sub    $0xc,%esp
  80196c:	ff 75 f0             	pushl  -0x10(%ebp)
  80196f:	e8 a9 fc ff ff       	call   80161d <ugetaddr>
  801974:	83 c4 10             	add    $0x10,%esp
  801977:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  80197a:	83 ec 0c             	sub    $0xc,%esp
  80197d:	ff 75 f0             	pushl  -0x10(%ebp)
  801980:	e8 a8 fc ff ff       	call   80162d <uremgap>
  801985:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801988:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80198b:	8b 55 08             	mov    0x8(%ebp),%edx
  80198e:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		sys_allocate_user_mem(ret, size);
  801995:	83 ec 08             	sub    $0x8,%esp
  801998:	ff 75 08             	pushl  0x8(%ebp)
  80199b:	ff 75 d4             	pushl  -0x2c(%ebp)
  80199e:	e8 56 08 00 00       	call   8021f9 <sys_allocate_user_mem>
  8019a3:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8019a6:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8019a9:	eb 65                	jmp    801a10 <malloc+0x244>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  8019ab:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  8019b0:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  8019b5:	29 c2                	sub    %eax,%edx
  8019b7:	89 d0                	mov    %edx,%eax
  8019b9:	3b 45 08             	cmp    0x8(%ebp),%eax
  8019bc:	73 07                	jae    8019c5 <malloc+0x1f9>
  8019be:	b8 00 00 00 00       	mov    $0x0,%eax
  8019c3:	eb 4b                	jmp    801a10 <malloc+0x244>
		uint32 ret = uheapPageAllocBreak;
  8019c5:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  8019ca:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  8019cd:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8019d0:	83 ec 0c             	sub    $0xc,%esp
  8019d3:	50                   	push   %eax
  8019d4:	e8 25 fc ff ff       	call   8015fe <ugetindex>
  8019d9:	83 c4 10             	add    $0x10,%esp
  8019dc:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  8019df:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8019e2:	8b 55 08             	mov    0x8(%ebp),%edx
  8019e5:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		uheapPageAllocBreak += size;
  8019ec:	8b 15 d4 40 a0 00    	mov    0xa040d4,%edx
  8019f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8019f5:	01 d0                	add    %edx,%eax
  8019f7:	a3 d4 40 a0 00       	mov    %eax,0xa040d4
		sys_allocate_user_mem(ret, size);
  8019fc:	83 ec 08             	sub    $0x8,%esp
  8019ff:	ff 75 08             	pushl  0x8(%ebp)
  801a02:	ff 75 d0             	pushl  -0x30(%ebp)
  801a05:	e8 ef 07 00 00       	call   8021f9 <sys_allocate_user_mem>
  801a0a:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801a0d:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  801a10:	c9                   	leave  
  801a11:	c3                   	ret    

00801a12 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  801a12:	55                   	push   %ebp
  801a13:	89 e5                	mov    %esp,%ebp
  801a15:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  801a18:	8b 45 08             	mov    0x8(%ebp),%eax
  801a1b:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801a1e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801a21:	85 c0                	test   %eax,%eax
  801a23:	0f 89 fd 01 00 00    	jns    801c26 <free+0x214>
  801a29:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  801a2e:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  801a31:	0f 83 ef 01 00 00    	jae    801c26 <free+0x214>
  801a37:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801a3b:	0f 84 e5 01 00 00    	je     801c26 <free+0x214>
	uint32 index = ugetindex((void*)va);
  801a41:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801a44:	50                   	push   %eax
  801a45:	e8 b4 fb ff ff       	call   8015fe <ugetindex>
  801a4a:	83 c4 04             	add    $0x4,%esp
  801a4d:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  801a50:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a53:	8b 04 85 c0 40 98 00 	mov    0x9840c0(,%eax,4),%eax
  801a5a:	85 c0                	test   %eax,%eax
  801a5c:	74 13                	je     801a71 <free+0x5f>
		free_block(virtual_address);
  801a5e:	83 ec 0c             	sub    $0xc,%esp
  801a61:	ff 75 08             	pushl  0x8(%ebp)
  801a64:	e8 1c 0d 00 00       	call   802785 <free_block>
  801a69:	83 c4 10             	add    $0x10,%esp
		return;
  801a6c:	e9 b9 01 00 00       	jmp    801c2a <free+0x218>
	}
	uint32 size = usz[index];
  801a71:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a74:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801a7b:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  801a7e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a81:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  801a84:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801a8b:	a1 08 40 80 00       	mov    0x804008,%eax
  801a90:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801a93:	eb 1b                	jmp    801ab0 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  801a95:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a98:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801a9b:	73 1e                	jae    801abb <free+0xa9>
  801a9d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801aa0:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801aa3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801aa6:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801aad:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801ab0:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801ab7:	75 dc                	jne    801a95 <free+0x83>
  801ab9:	eb 01                	jmp    801abc <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  801abb:	90                   	nop
	}
	uaddgap(insertidx, cur);
  801abc:	83 ec 08             	sub    $0x8,%esp
  801abf:	ff 75 e0             	pushl  -0x20(%ebp)
  801ac2:	ff 75 f0             	pushl  -0x10(%ebp)
  801ac5:	e8 ff fb ff ff       	call   8016c9 <uaddgap>
  801aca:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  801acd:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ad0:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801ad7:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  801ada:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801add:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801ae4:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  801ae7:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  801aee:	74 55                	je     801b45 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  801af0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801af3:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801afa:	c1 e8 0c             	shr    $0xc,%eax
  801afd:	89 c2                	mov    %eax,%edx
  801aff:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b02:	01 d0                	add    %edx,%eax
  801b04:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801b07:	75 3c                	jne    801b45 <free+0x133>
			usz[cur] += usz[nxt];
  801b09:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b0c:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  801b13:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801b16:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801b1d:	01 c2                	add    %eax,%edx
  801b1f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b22:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
			usz[nxt] = 0;
  801b29:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801b2c:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  801b33:	00 00 00 00 
			uremgap(nxt);
  801b37:	83 ec 0c             	sub    $0xc,%esp
  801b3a:	ff 75 dc             	pushl  -0x24(%ebp)
  801b3d:	e8 eb fa ff ff       	call   80162d <uremgap>
  801b42:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  801b45:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  801b4c:	74 5b                	je     801ba9 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  801b4e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b51:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801b58:	c1 e8 0c             	shr    $0xc,%eax
  801b5b:	89 c2                	mov    %eax,%edx
  801b5d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b60:	01 d0                	add    %edx,%eax
  801b62:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801b65:	75 42                	jne    801ba9 <free+0x197>
			usz[prv] += usz[cur];
  801b67:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b6a:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  801b71:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b74:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801b7b:	01 c2                	add    %eax,%edx
  801b7d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b80:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
			usz[cur] = 0;
  801b87:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b8a:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  801b91:	00 00 00 00 
			uremgap(cur);
  801b95:	83 ec 0c             	sub    $0xc,%esp
  801b98:	ff 75 e0             	pushl  -0x20(%ebp)
  801b9b:	e8 8d fa ff ff       	call   80162d <uremgap>
  801ba0:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  801ba3:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801ba6:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  801ba9:	83 ec 08             	sub    $0x8,%esp
  801bac:	ff 75 e4             	pushl  -0x1c(%ebp)
  801baf:	ff 75 ec             	pushl  -0x14(%ebp)
  801bb2:	e8 26 06 00 00       	call   8021dd <sys_free_user_mem>
  801bb7:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  801bba:	eb 5c                	jmp    801c18 <free+0x206>
		uint32 tmp = ULastGap;
  801bbc:	a1 0c 40 80 00       	mov    0x80400c,%eax
  801bc1:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  801bc4:	83 ec 0c             	sub    $0xc,%esp
  801bc7:	ff 75 d4             	pushl  -0x2c(%ebp)
  801bca:	e8 4e fa ff ff       	call   80161d <ugetaddr>
  801bcf:	83 c4 10             	add    $0x10,%esp
  801bd2:	89 c2                	mov    %eax,%edx
  801bd4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801bd7:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801bde:	01 c2                	add    %eax,%edx
  801be0:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  801be5:	39 c2                	cmp    %eax,%edx
  801be7:	75 40                	jne    801c29 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  801be9:	83 ec 0c             	sub    $0xc,%esp
  801bec:	ff 75 d4             	pushl  -0x2c(%ebp)
  801bef:	e8 29 fa ff ff       	call   80161d <ugetaddr>
  801bf4:	83 c4 10             	add    $0x10,%esp
  801bf7:	a3 d4 40 a0 00       	mov    %eax,0xa040d4
		uremgap(tmp);
  801bfc:	83 ec 0c             	sub    $0xc,%esp
  801bff:	ff 75 d4             	pushl  -0x2c(%ebp)
  801c02:	e8 26 fa ff ff       	call   80162d <uremgap>
  801c07:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  801c0a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801c0d:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  801c14:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  801c18:	a1 0c 40 80 00       	mov    0x80400c,%eax
  801c1d:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801c22:	75 98                	jne    801bbc <free+0x1aa>
  801c24:	eb 04                	jmp    801c2a <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801c26:	90                   	nop
  801c27:	eb 01                	jmp    801c2a <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  801c29:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  801c2a:	c9                   	leave  
  801c2b:	c3                   	ret    

00801c2c <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  801c2c:	55                   	push   %ebp
  801c2d:	89 e5                	mov    %esp,%ebp
  801c2f:	83 ec 18             	sub    $0x18,%esp
  801c32:	8b 45 10             	mov    0x10(%ebp),%eax
  801c35:	88 45 f4             	mov    %al,-0xc(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801c38:	e8 82 f9 ff ff       	call   8015bf <uheap_init>
	if (size == 0) return NULL ;
  801c3d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801c41:	75 07                	jne    801c4a <smalloc+0x1e>
  801c43:	b8 00 00 00 00       	mov    $0x0,%eax
  801c48:	eb 17                	jmp    801c61 <smalloc+0x35>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	panic("smalloc() is not implemented yet...!!");
  801c4a:	83 ec 04             	sub    $0x4,%esp
  801c4d:	68 68 33 80 00       	push   $0x803368
  801c52:	68 e4 00 00 00       	push   $0xe4
  801c57:	68 8e 33 80 00       	push   $0x80338e
  801c5c:	e8 ab e7 ff ff       	call   80040c <_panic>
}
  801c61:	c9                   	leave  
  801c62:	c3                   	ret    

00801c63 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  801c63:	55                   	push   %ebp
  801c64:	89 e5                	mov    %esp,%ebp
  801c66:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801c69:	e8 51 f9 ff ff       	call   8015bf <uheap_init>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	panic("sget() is not implemented yet...!!");
  801c6e:	83 ec 04             	sub    $0x4,%esp
  801c71:	68 9c 33 80 00       	push   $0x80339c
  801c76:	68 f4 00 00 00       	push   $0xf4
  801c7b:	68 8e 33 80 00       	push   $0x80338e
  801c80:	e8 87 e7 ff ff       	call   80040c <_panic>

00801c85 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  801c85:	55                   	push   %ebp
  801c86:	89 e5                	mov    %esp,%ebp
  801c88:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  801c8b:	83 ec 04             	sub    $0x4,%esp
  801c8e:	68 c0 33 80 00       	push   $0x8033c0
  801c93:	68 03 01 00 00       	push   $0x103
  801c98:	68 8e 33 80 00       	push   $0x80338e
  801c9d:	e8 6a e7 ff ff       	call   80040c <_panic>

00801ca2 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801ca2:	55                   	push   %ebp
  801ca3:	89 e5                	mov    %esp,%ebp
  801ca5:	57                   	push   %edi
  801ca6:	56                   	push   %esi
  801ca7:	53                   	push   %ebx
  801ca8:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801cab:	8b 45 08             	mov    0x8(%ebp),%eax
  801cae:	8b 55 0c             	mov    0xc(%ebp),%edx
  801cb1:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801cb4:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801cb7:	8b 7d 18             	mov    0x18(%ebp),%edi
  801cba:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801cbd:	cd 30                	int    $0x30
  801cbf:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801cc2:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801cc5:	83 c4 10             	add    $0x10,%esp
  801cc8:	5b                   	pop    %ebx
  801cc9:	5e                   	pop    %esi
  801cca:	5f                   	pop    %edi
  801ccb:	5d                   	pop    %ebp
  801ccc:	c3                   	ret    

00801ccd <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801ccd:	55                   	push   %ebp
  801cce:	89 e5                	mov    %esp,%ebp
  801cd0:	83 ec 04             	sub    $0x4,%esp
  801cd3:	8b 45 10             	mov    0x10(%ebp),%eax
  801cd6:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801cd9:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801cdc:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801ce0:	8b 45 08             	mov    0x8(%ebp),%eax
  801ce3:	6a 00                	push   $0x0
  801ce5:	51                   	push   %ecx
  801ce6:	52                   	push   %edx
  801ce7:	ff 75 0c             	pushl  0xc(%ebp)
  801cea:	50                   	push   %eax
  801ceb:	6a 00                	push   $0x0
  801ced:	e8 b0 ff ff ff       	call   801ca2 <syscall>
  801cf2:	83 c4 18             	add    $0x18,%esp
}
  801cf5:	90                   	nop
  801cf6:	c9                   	leave  
  801cf7:	c3                   	ret    

00801cf8 <sys_cgetc>:

int
sys_cgetc(void)
{
  801cf8:	55                   	push   %ebp
  801cf9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801cfb:	6a 00                	push   $0x0
  801cfd:	6a 00                	push   $0x0
  801cff:	6a 00                	push   $0x0
  801d01:	6a 00                	push   $0x0
  801d03:	6a 00                	push   $0x0
  801d05:	6a 02                	push   $0x2
  801d07:	e8 96 ff ff ff       	call   801ca2 <syscall>
  801d0c:	83 c4 18             	add    $0x18,%esp
}
  801d0f:	c9                   	leave  
  801d10:	c3                   	ret    

00801d11 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801d11:	55                   	push   %ebp
  801d12:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801d14:	6a 00                	push   $0x0
  801d16:	6a 00                	push   $0x0
  801d18:	6a 00                	push   $0x0
  801d1a:	6a 00                	push   $0x0
  801d1c:	6a 00                	push   $0x0
  801d1e:	6a 03                	push   $0x3
  801d20:	e8 7d ff ff ff       	call   801ca2 <syscall>
  801d25:	83 c4 18             	add    $0x18,%esp
}
  801d28:	90                   	nop
  801d29:	c9                   	leave  
  801d2a:	c3                   	ret    

00801d2b <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801d2b:	55                   	push   %ebp
  801d2c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801d2e:	6a 00                	push   $0x0
  801d30:	6a 00                	push   $0x0
  801d32:	6a 00                	push   $0x0
  801d34:	6a 00                	push   $0x0
  801d36:	6a 00                	push   $0x0
  801d38:	6a 04                	push   $0x4
  801d3a:	e8 63 ff ff ff       	call   801ca2 <syscall>
  801d3f:	83 c4 18             	add    $0x18,%esp
}
  801d42:	90                   	nop
  801d43:	c9                   	leave  
  801d44:	c3                   	ret    

00801d45 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801d45:	55                   	push   %ebp
  801d46:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801d48:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d4b:	8b 45 08             	mov    0x8(%ebp),%eax
  801d4e:	6a 00                	push   $0x0
  801d50:	6a 00                	push   $0x0
  801d52:	6a 00                	push   $0x0
  801d54:	52                   	push   %edx
  801d55:	50                   	push   %eax
  801d56:	6a 08                	push   $0x8
  801d58:	e8 45 ff ff ff       	call   801ca2 <syscall>
  801d5d:	83 c4 18             	add    $0x18,%esp
}
  801d60:	c9                   	leave  
  801d61:	c3                   	ret    

00801d62 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801d62:	55                   	push   %ebp
  801d63:	89 e5                	mov    %esp,%ebp
  801d65:	56                   	push   %esi
  801d66:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801d67:	8b 75 18             	mov    0x18(%ebp),%esi
  801d6a:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801d6d:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801d70:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d73:	8b 45 08             	mov    0x8(%ebp),%eax
  801d76:	56                   	push   %esi
  801d77:	53                   	push   %ebx
  801d78:	51                   	push   %ecx
  801d79:	52                   	push   %edx
  801d7a:	50                   	push   %eax
  801d7b:	6a 09                	push   $0x9
  801d7d:	e8 20 ff ff ff       	call   801ca2 <syscall>
  801d82:	83 c4 18             	add    $0x18,%esp
}
  801d85:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801d88:	5b                   	pop    %ebx
  801d89:	5e                   	pop    %esi
  801d8a:	5d                   	pop    %ebp
  801d8b:	c3                   	ret    

00801d8c <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801d8c:	55                   	push   %ebp
  801d8d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801d8f:	6a 00                	push   $0x0
  801d91:	6a 00                	push   $0x0
  801d93:	6a 00                	push   $0x0
  801d95:	6a 00                	push   $0x0
  801d97:	ff 75 08             	pushl  0x8(%ebp)
  801d9a:	6a 0a                	push   $0xa
  801d9c:	e8 01 ff ff ff       	call   801ca2 <syscall>
  801da1:	83 c4 18             	add    $0x18,%esp
}
  801da4:	c9                   	leave  
  801da5:	c3                   	ret    

00801da6 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801da6:	55                   	push   %ebp
  801da7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801da9:	6a 00                	push   $0x0
  801dab:	6a 00                	push   $0x0
  801dad:	6a 00                	push   $0x0
  801daf:	ff 75 0c             	pushl  0xc(%ebp)
  801db2:	ff 75 08             	pushl  0x8(%ebp)
  801db5:	6a 0b                	push   $0xb
  801db7:	e8 e6 fe ff ff       	call   801ca2 <syscall>
  801dbc:	83 c4 18             	add    $0x18,%esp
}
  801dbf:	c9                   	leave  
  801dc0:	c3                   	ret    

00801dc1 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801dc1:	55                   	push   %ebp
  801dc2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801dc4:	6a 00                	push   $0x0
  801dc6:	6a 00                	push   $0x0
  801dc8:	6a 00                	push   $0x0
  801dca:	6a 00                	push   $0x0
  801dcc:	6a 00                	push   $0x0
  801dce:	6a 0c                	push   $0xc
  801dd0:	e8 cd fe ff ff       	call   801ca2 <syscall>
  801dd5:	83 c4 18             	add    $0x18,%esp
}
  801dd8:	c9                   	leave  
  801dd9:	c3                   	ret    

00801dda <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801dda:	55                   	push   %ebp
  801ddb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801ddd:	6a 00                	push   $0x0
  801ddf:	6a 00                	push   $0x0
  801de1:	6a 00                	push   $0x0
  801de3:	6a 00                	push   $0x0
  801de5:	6a 00                	push   $0x0
  801de7:	6a 0d                	push   $0xd
  801de9:	e8 b4 fe ff ff       	call   801ca2 <syscall>
  801dee:	83 c4 18             	add    $0x18,%esp
}
  801df1:	c9                   	leave  
  801df2:	c3                   	ret    

00801df3 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801df3:	55                   	push   %ebp
  801df4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801df6:	6a 00                	push   $0x0
  801df8:	6a 00                	push   $0x0
  801dfa:	6a 00                	push   $0x0
  801dfc:	6a 00                	push   $0x0
  801dfe:	6a 00                	push   $0x0
  801e00:	6a 0e                	push   $0xe
  801e02:	e8 9b fe ff ff       	call   801ca2 <syscall>
  801e07:	83 c4 18             	add    $0x18,%esp
}
  801e0a:	c9                   	leave  
  801e0b:	c3                   	ret    

00801e0c <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801e0c:	55                   	push   %ebp
  801e0d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801e0f:	6a 00                	push   $0x0
  801e11:	6a 00                	push   $0x0
  801e13:	6a 00                	push   $0x0
  801e15:	6a 00                	push   $0x0
  801e17:	6a 00                	push   $0x0
  801e19:	6a 0f                	push   $0xf
  801e1b:	e8 82 fe ff ff       	call   801ca2 <syscall>
  801e20:	83 c4 18             	add    $0x18,%esp
}
  801e23:	c9                   	leave  
  801e24:	c3                   	ret    

00801e25 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801e25:	55                   	push   %ebp
  801e26:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801e28:	6a 00                	push   $0x0
  801e2a:	6a 00                	push   $0x0
  801e2c:	6a 00                	push   $0x0
  801e2e:	6a 00                	push   $0x0
  801e30:	ff 75 08             	pushl  0x8(%ebp)
  801e33:	6a 10                	push   $0x10
  801e35:	e8 68 fe ff ff       	call   801ca2 <syscall>
  801e3a:	83 c4 18             	add    $0x18,%esp
}
  801e3d:	c9                   	leave  
  801e3e:	c3                   	ret    

00801e3f <sys_scarce_memory>:

void sys_scarce_memory()
{
  801e3f:	55                   	push   %ebp
  801e40:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801e42:	6a 00                	push   $0x0
  801e44:	6a 00                	push   $0x0
  801e46:	6a 00                	push   $0x0
  801e48:	6a 00                	push   $0x0
  801e4a:	6a 00                	push   $0x0
  801e4c:	6a 11                	push   $0x11
  801e4e:	e8 4f fe ff ff       	call   801ca2 <syscall>
  801e53:	83 c4 18             	add    $0x18,%esp
}
  801e56:	90                   	nop
  801e57:	c9                   	leave  
  801e58:	c3                   	ret    

00801e59 <sys_cputc>:

void
sys_cputc(const char c)
{
  801e59:	55                   	push   %ebp
  801e5a:	89 e5                	mov    %esp,%ebp
  801e5c:	83 ec 04             	sub    $0x4,%esp
  801e5f:	8b 45 08             	mov    0x8(%ebp),%eax
  801e62:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801e65:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801e69:	6a 00                	push   $0x0
  801e6b:	6a 00                	push   $0x0
  801e6d:	6a 00                	push   $0x0
  801e6f:	6a 00                	push   $0x0
  801e71:	50                   	push   %eax
  801e72:	6a 01                	push   $0x1
  801e74:	e8 29 fe ff ff       	call   801ca2 <syscall>
  801e79:	83 c4 18             	add    $0x18,%esp
}
  801e7c:	90                   	nop
  801e7d:	c9                   	leave  
  801e7e:	c3                   	ret    

00801e7f <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801e7f:	55                   	push   %ebp
  801e80:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801e82:	6a 00                	push   $0x0
  801e84:	6a 00                	push   $0x0
  801e86:	6a 00                	push   $0x0
  801e88:	6a 00                	push   $0x0
  801e8a:	6a 00                	push   $0x0
  801e8c:	6a 14                	push   $0x14
  801e8e:	e8 0f fe ff ff       	call   801ca2 <syscall>
  801e93:	83 c4 18             	add    $0x18,%esp
}
  801e96:	90                   	nop
  801e97:	c9                   	leave  
  801e98:	c3                   	ret    

00801e99 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801e99:	55                   	push   %ebp
  801e9a:	89 e5                	mov    %esp,%ebp
  801e9c:	83 ec 04             	sub    $0x4,%esp
  801e9f:	8b 45 10             	mov    0x10(%ebp),%eax
  801ea2:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801ea5:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801ea8:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801eac:	8b 45 08             	mov    0x8(%ebp),%eax
  801eaf:	6a 00                	push   $0x0
  801eb1:	51                   	push   %ecx
  801eb2:	52                   	push   %edx
  801eb3:	ff 75 0c             	pushl  0xc(%ebp)
  801eb6:	50                   	push   %eax
  801eb7:	6a 15                	push   $0x15
  801eb9:	e8 e4 fd ff ff       	call   801ca2 <syscall>
  801ebe:	83 c4 18             	add    $0x18,%esp
}
  801ec1:	c9                   	leave  
  801ec2:	c3                   	ret    

00801ec3 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801ec3:	55                   	push   %ebp
  801ec4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801ec6:	8b 55 10             	mov    0x10(%ebp),%edx
  801ec9:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ecc:	6a 00                	push   $0x0
  801ece:	6a 00                	push   $0x0
  801ed0:	52                   	push   %edx
  801ed1:	50                   	push   %eax
  801ed2:	ff 75 08             	pushl  0x8(%ebp)
  801ed5:	6a 16                	push   $0x16
  801ed7:	e8 c6 fd ff ff       	call   801ca2 <syscall>
  801edc:	83 c4 18             	add    $0x18,%esp
}
  801edf:	c9                   	leave  
  801ee0:	c3                   	ret    

00801ee1 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801ee1:	55                   	push   %ebp
  801ee2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801ee4:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ee7:	8b 45 08             	mov    0x8(%ebp),%eax
  801eea:	6a 00                	push   $0x0
  801eec:	6a 00                	push   $0x0
  801eee:	6a 00                	push   $0x0
  801ef0:	52                   	push   %edx
  801ef1:	50                   	push   %eax
  801ef2:	6a 17                	push   $0x17
  801ef4:	e8 a9 fd ff ff       	call   801ca2 <syscall>
  801ef9:	83 c4 18             	add    $0x18,%esp
}
  801efc:	c9                   	leave  
  801efd:	c3                   	ret    

00801efe <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801efe:	55                   	push   %ebp
  801eff:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801f01:	8b 55 0c             	mov    0xc(%ebp),%edx
  801f04:	8b 45 08             	mov    0x8(%ebp),%eax
  801f07:	6a 00                	push   $0x0
  801f09:	6a 00                	push   $0x0
  801f0b:	6a 00                	push   $0x0
  801f0d:	52                   	push   %edx
  801f0e:	50                   	push   %eax
  801f0f:	6a 18                	push   $0x18
  801f11:	e8 8c fd ff ff       	call   801ca2 <syscall>
  801f16:	83 c4 18             	add    $0x18,%esp
}
  801f19:	c9                   	leave  
  801f1a:	c3                   	ret    

00801f1b <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801f1b:	55                   	push   %ebp
  801f1c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801f1e:	8b 45 08             	mov    0x8(%ebp),%eax
  801f21:	6a 00                	push   $0x0
  801f23:	ff 75 14             	pushl  0x14(%ebp)
  801f26:	ff 75 10             	pushl  0x10(%ebp)
  801f29:	ff 75 0c             	pushl  0xc(%ebp)
  801f2c:	50                   	push   %eax
  801f2d:	6a 19                	push   $0x19
  801f2f:	e8 6e fd ff ff       	call   801ca2 <syscall>
  801f34:	83 c4 18             	add    $0x18,%esp
}
  801f37:	c9                   	leave  
  801f38:	c3                   	ret    

00801f39 <sys_run_env>:

void sys_run_env(int32 envId)
{
  801f39:	55                   	push   %ebp
  801f3a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801f3c:	8b 45 08             	mov    0x8(%ebp),%eax
  801f3f:	6a 00                	push   $0x0
  801f41:	6a 00                	push   $0x0
  801f43:	6a 00                	push   $0x0
  801f45:	6a 00                	push   $0x0
  801f47:	50                   	push   %eax
  801f48:	6a 1a                	push   $0x1a
  801f4a:	e8 53 fd ff ff       	call   801ca2 <syscall>
  801f4f:	83 c4 18             	add    $0x18,%esp
}
  801f52:	90                   	nop
  801f53:	c9                   	leave  
  801f54:	c3                   	ret    

00801f55 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801f55:	55                   	push   %ebp
  801f56:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801f58:	8b 45 08             	mov    0x8(%ebp),%eax
  801f5b:	6a 00                	push   $0x0
  801f5d:	6a 00                	push   $0x0
  801f5f:	6a 00                	push   $0x0
  801f61:	6a 00                	push   $0x0
  801f63:	50                   	push   %eax
  801f64:	6a 1b                	push   $0x1b
  801f66:	e8 37 fd ff ff       	call   801ca2 <syscall>
  801f6b:	83 c4 18             	add    $0x18,%esp
}
  801f6e:	c9                   	leave  
  801f6f:	c3                   	ret    

00801f70 <sys_getenvid>:

int32 sys_getenvid(void)
{
  801f70:	55                   	push   %ebp
  801f71:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  801f73:	6a 00                	push   $0x0
  801f75:	6a 00                	push   $0x0
  801f77:	6a 00                	push   $0x0
  801f79:	6a 00                	push   $0x0
  801f7b:	6a 00                	push   $0x0
  801f7d:	6a 05                	push   $0x5
  801f7f:	e8 1e fd ff ff       	call   801ca2 <syscall>
  801f84:	83 c4 18             	add    $0x18,%esp
}
  801f87:	c9                   	leave  
  801f88:	c3                   	ret    

00801f89 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801f89:	55                   	push   %ebp
  801f8a:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801f8c:	6a 00                	push   $0x0
  801f8e:	6a 00                	push   $0x0
  801f90:	6a 00                	push   $0x0
  801f92:	6a 00                	push   $0x0
  801f94:	6a 00                	push   $0x0
  801f96:	6a 06                	push   $0x6
  801f98:	e8 05 fd ff ff       	call   801ca2 <syscall>
  801f9d:	83 c4 18             	add    $0x18,%esp
}
  801fa0:	c9                   	leave  
  801fa1:	c3                   	ret    

00801fa2 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801fa2:	55                   	push   %ebp
  801fa3:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801fa5:	6a 00                	push   $0x0
  801fa7:	6a 00                	push   $0x0
  801fa9:	6a 00                	push   $0x0
  801fab:	6a 00                	push   $0x0
  801fad:	6a 00                	push   $0x0
  801faf:	6a 07                	push   $0x7
  801fb1:	e8 ec fc ff ff       	call   801ca2 <syscall>
  801fb6:	83 c4 18             	add    $0x18,%esp
}
  801fb9:	c9                   	leave  
  801fba:	c3                   	ret    

00801fbb <sys_exit_env>:


void sys_exit_env(void)
{
  801fbb:	55                   	push   %ebp
  801fbc:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801fbe:	6a 00                	push   $0x0
  801fc0:	6a 00                	push   $0x0
  801fc2:	6a 00                	push   $0x0
  801fc4:	6a 00                	push   $0x0
  801fc6:	6a 00                	push   $0x0
  801fc8:	6a 1c                	push   $0x1c
  801fca:	e8 d3 fc ff ff       	call   801ca2 <syscall>
  801fcf:	83 c4 18             	add    $0x18,%esp
}
  801fd2:	90                   	nop
  801fd3:	c9                   	leave  
  801fd4:	c3                   	ret    

00801fd5 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  801fd5:	55                   	push   %ebp
  801fd6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801fd8:	6a 00                	push   $0x0
  801fda:	6a 00                	push   $0x0
  801fdc:	ff 75 10             	pushl  0x10(%ebp)
  801fdf:	ff 75 0c             	pushl  0xc(%ebp)
  801fe2:	ff 75 08             	pushl  0x8(%ebp)
  801fe5:	6a 13                	push   $0x13
  801fe7:	e8 b6 fc ff ff       	call   801ca2 <syscall>
  801fec:	83 c4 18             	add    $0x18,%esp
	return ;
  801fef:	90                   	nop
}
  801ff0:	c9                   	leave  
  801ff1:	c3                   	ret    

00801ff2 <sys_rcr2>:
uint32 sys_rcr2()
{
  801ff2:	55                   	push   %ebp
  801ff3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801ff5:	6a 00                	push   $0x0
  801ff7:	6a 00                	push   $0x0
  801ff9:	6a 00                	push   $0x0
  801ffb:	6a 00                	push   $0x0
  801ffd:	6a 00                	push   $0x0
  801fff:	6a 1e                	push   $0x1e
  802001:	e8 9c fc ff ff       	call   801ca2 <syscall>
  802006:	83 c4 18             	add    $0x18,%esp
}
  802009:	c9                   	leave  
  80200a:	c3                   	ret    

0080200b <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  80200b:	55                   	push   %ebp
  80200c:	89 e5                	mov    %esp,%ebp
  80200e:	83 ec 04             	sub    $0x4,%esp
  802011:	8b 45 08             	mov    0x8(%ebp),%eax
  802014:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  802017:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  80201b:	6a 00                	push   $0x0
  80201d:	6a 00                	push   $0x0
  80201f:	6a 00                	push   $0x0
  802021:	6a 00                	push   $0x0
  802023:	50                   	push   %eax
  802024:	6a 1f                	push   $0x1f
  802026:	e8 77 fc ff ff       	call   801ca2 <syscall>
  80202b:	83 c4 18             	add    $0x18,%esp
	return ;
  80202e:	90                   	nop
}
  80202f:	c9                   	leave  
  802030:	c3                   	ret    

00802031 <rsttst>:
void rsttst()
{
  802031:	55                   	push   %ebp
  802032:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  802034:	6a 00                	push   $0x0
  802036:	6a 00                	push   $0x0
  802038:	6a 00                	push   $0x0
  80203a:	6a 00                	push   $0x0
  80203c:	6a 00                	push   $0x0
  80203e:	6a 21                	push   $0x21
  802040:	e8 5d fc ff ff       	call   801ca2 <syscall>
  802045:	83 c4 18             	add    $0x18,%esp
	return ;
  802048:	90                   	nop
}
  802049:	c9                   	leave  
  80204a:	c3                   	ret    

0080204b <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  80204b:	55                   	push   %ebp
  80204c:	89 e5                	mov    %esp,%ebp
  80204e:	83 ec 04             	sub    $0x4,%esp
  802051:	8b 45 14             	mov    0x14(%ebp),%eax
  802054:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  802057:	8b 55 18             	mov    0x18(%ebp),%edx
  80205a:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80205e:	52                   	push   %edx
  80205f:	50                   	push   %eax
  802060:	ff 75 10             	pushl  0x10(%ebp)
  802063:	ff 75 0c             	pushl  0xc(%ebp)
  802066:	ff 75 08             	pushl  0x8(%ebp)
  802069:	6a 20                	push   $0x20
  80206b:	e8 32 fc ff ff       	call   801ca2 <syscall>
  802070:	83 c4 18             	add    $0x18,%esp
	return ;
  802073:	90                   	nop
}
  802074:	c9                   	leave  
  802075:	c3                   	ret    

00802076 <chktst>:
void chktst(uint32 n)
{
  802076:	55                   	push   %ebp
  802077:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  802079:	6a 00                	push   $0x0
  80207b:	6a 00                	push   $0x0
  80207d:	6a 00                	push   $0x0
  80207f:	6a 00                	push   $0x0
  802081:	ff 75 08             	pushl  0x8(%ebp)
  802084:	6a 22                	push   $0x22
  802086:	e8 17 fc ff ff       	call   801ca2 <syscall>
  80208b:	83 c4 18             	add    $0x18,%esp
	return ;
  80208e:	90                   	nop
}
  80208f:	c9                   	leave  
  802090:	c3                   	ret    

00802091 <inctst>:

void inctst()
{
  802091:	55                   	push   %ebp
  802092:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  802094:	6a 00                	push   $0x0
  802096:	6a 00                	push   $0x0
  802098:	6a 00                	push   $0x0
  80209a:	6a 00                	push   $0x0
  80209c:	6a 00                	push   $0x0
  80209e:	6a 23                	push   $0x23
  8020a0:	e8 fd fb ff ff       	call   801ca2 <syscall>
  8020a5:	83 c4 18             	add    $0x18,%esp
	return ;
  8020a8:	90                   	nop
}
  8020a9:	c9                   	leave  
  8020aa:	c3                   	ret    

008020ab <gettst>:
uint32 gettst()
{
  8020ab:	55                   	push   %ebp
  8020ac:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  8020ae:	6a 00                	push   $0x0
  8020b0:	6a 00                	push   $0x0
  8020b2:	6a 00                	push   $0x0
  8020b4:	6a 00                	push   $0x0
  8020b6:	6a 00                	push   $0x0
  8020b8:	6a 24                	push   $0x24
  8020ba:	e8 e3 fb ff ff       	call   801ca2 <syscall>
  8020bf:	83 c4 18             	add    $0x18,%esp
}
  8020c2:	c9                   	leave  
  8020c3:	c3                   	ret    

008020c4 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  8020c4:	55                   	push   %ebp
  8020c5:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  8020c7:	6a 00                	push   $0x0
  8020c9:	6a 00                	push   $0x0
  8020cb:	6a 00                	push   $0x0
  8020cd:	6a 00                	push   $0x0
  8020cf:	6a 00                	push   $0x0
  8020d1:	6a 25                	push   $0x25
  8020d3:	e8 ca fb ff ff       	call   801ca2 <syscall>
  8020d8:	83 c4 18             	add    $0x18,%esp
  8020db:	a3 b8 40 98 00       	mov    %eax,0x9840b8
	return uheapPlaceStrategy ;
  8020e0:	a1 b8 40 98 00       	mov    0x9840b8,%eax
}
  8020e5:	c9                   	leave  
  8020e6:	c3                   	ret    

008020e7 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  8020e7:	55                   	push   %ebp
  8020e8:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8020ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8020ed:	a3 b8 40 98 00       	mov    %eax,0x9840b8
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8020f2:	6a 00                	push   $0x0
  8020f4:	6a 00                	push   $0x0
  8020f6:	6a 00                	push   $0x0
  8020f8:	6a 00                	push   $0x0
  8020fa:	ff 75 08             	pushl  0x8(%ebp)
  8020fd:	6a 26                	push   $0x26
  8020ff:	e8 9e fb ff ff       	call   801ca2 <syscall>
  802104:	83 c4 18             	add    $0x18,%esp
	return ;
  802107:	90                   	nop
}
  802108:	c9                   	leave  
  802109:	c3                   	ret    

0080210a <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  80210a:	55                   	push   %ebp
  80210b:	89 e5                	mov    %esp,%ebp
  80210d:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  80210e:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802111:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802114:	8b 55 0c             	mov    0xc(%ebp),%edx
  802117:	8b 45 08             	mov    0x8(%ebp),%eax
  80211a:	6a 00                	push   $0x0
  80211c:	53                   	push   %ebx
  80211d:	51                   	push   %ecx
  80211e:	52                   	push   %edx
  80211f:	50                   	push   %eax
  802120:	6a 27                	push   $0x27
  802122:	e8 7b fb ff ff       	call   801ca2 <syscall>
  802127:	83 c4 18             	add    $0x18,%esp
}
  80212a:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80212d:	c9                   	leave  
  80212e:	c3                   	ret    

0080212f <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  80212f:	55                   	push   %ebp
  802130:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  802132:	8b 55 0c             	mov    0xc(%ebp),%edx
  802135:	8b 45 08             	mov    0x8(%ebp),%eax
  802138:	6a 00                	push   $0x0
  80213a:	6a 00                	push   $0x0
  80213c:	6a 00                	push   $0x0
  80213e:	52                   	push   %edx
  80213f:	50                   	push   %eax
  802140:	6a 28                	push   $0x28
  802142:	e8 5b fb ff ff       	call   801ca2 <syscall>
  802147:	83 c4 18             	add    $0x18,%esp
}
  80214a:	c9                   	leave  
  80214b:	c3                   	ret    

0080214c <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  80214c:	55                   	push   %ebp
  80214d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  80214f:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802152:	8b 55 0c             	mov    0xc(%ebp),%edx
  802155:	8b 45 08             	mov    0x8(%ebp),%eax
  802158:	6a 00                	push   $0x0
  80215a:	51                   	push   %ecx
  80215b:	ff 75 10             	pushl  0x10(%ebp)
  80215e:	52                   	push   %edx
  80215f:	50                   	push   %eax
  802160:	6a 29                	push   $0x29
  802162:	e8 3b fb ff ff       	call   801ca2 <syscall>
  802167:	83 c4 18             	add    $0x18,%esp
}
  80216a:	c9                   	leave  
  80216b:	c3                   	ret    

0080216c <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  80216c:	55                   	push   %ebp
  80216d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  80216f:	6a 00                	push   $0x0
  802171:	6a 00                	push   $0x0
  802173:	ff 75 10             	pushl  0x10(%ebp)
  802176:	ff 75 0c             	pushl  0xc(%ebp)
  802179:	ff 75 08             	pushl  0x8(%ebp)
  80217c:	6a 12                	push   $0x12
  80217e:	e8 1f fb ff ff       	call   801ca2 <syscall>
  802183:	83 c4 18             	add    $0x18,%esp
	return ;
  802186:	90                   	nop
}
  802187:	c9                   	leave  
  802188:	c3                   	ret    

00802189 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  802189:	55                   	push   %ebp
  80218a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  80218c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80218f:	8b 45 08             	mov    0x8(%ebp),%eax
  802192:	6a 00                	push   $0x0
  802194:	6a 00                	push   $0x0
  802196:	6a 00                	push   $0x0
  802198:	52                   	push   %edx
  802199:	50                   	push   %eax
  80219a:	6a 2a                	push   $0x2a
  80219c:	e8 01 fb ff ff       	call   801ca2 <syscall>
  8021a1:	83 c4 18             	add    $0x18,%esp
	return;
  8021a4:	90                   	nop
}
  8021a5:	c9                   	leave  
  8021a6:	c3                   	ret    

008021a7 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  8021a7:	55                   	push   %ebp
  8021a8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  8021aa:	6a 00                	push   $0x0
  8021ac:	6a 00                	push   $0x0
  8021ae:	6a 00                	push   $0x0
  8021b0:	6a 00                	push   $0x0
  8021b2:	6a 00                	push   $0x0
  8021b4:	6a 2b                	push   $0x2b
  8021b6:	e8 e7 fa ff ff       	call   801ca2 <syscall>
  8021bb:	83 c4 18             	add    $0x18,%esp
}
  8021be:	c9                   	leave  
  8021bf:	c3                   	ret    

008021c0 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  8021c0:	55                   	push   %ebp
  8021c1:	89 e5                	mov    %esp,%ebp
  8021c3:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  8021c6:	83 ec 04             	sub    $0x4,%esp
  8021c9:	68 e4 33 80 00       	push   $0x8033e4
  8021ce:	68 0a 01 00 00       	push   $0x10a
  8021d3:	68 f4 33 80 00       	push   $0x8033f4
  8021d8:	e8 2f e2 ff ff       	call   80040c <_panic>

008021dd <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  8021dd:	55                   	push   %ebp
  8021de:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  8021e0:	6a 00                	push   $0x0
  8021e2:	6a 00                	push   $0x0
  8021e4:	6a 00                	push   $0x0
  8021e6:	ff 75 0c             	pushl  0xc(%ebp)
  8021e9:	ff 75 08             	pushl  0x8(%ebp)
  8021ec:	6a 33                	push   $0x33
  8021ee:	e8 af fa ff ff       	call   801ca2 <syscall>
  8021f3:	83 c4 18             	add    $0x18,%esp
	return;
  8021f6:	90                   	nop
}
  8021f7:	c9                   	leave  
  8021f8:	c3                   	ret    

008021f9 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  8021f9:	55                   	push   %ebp
  8021fa:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  8021fc:	6a 00                	push   $0x0
  8021fe:	6a 00                	push   $0x0
  802200:	6a 00                	push   $0x0
  802202:	ff 75 0c             	pushl  0xc(%ebp)
  802205:	ff 75 08             	pushl  0x8(%ebp)
  802208:	6a 34                	push   $0x34
  80220a:	e8 93 fa ff ff       	call   801ca2 <syscall>
  80220f:	83 c4 18             	add    $0x18,%esp
	return ;
  802212:	90                   	nop
}
  802213:	c9                   	leave  
  802214:	c3                   	ret    

00802215 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802215:	55                   	push   %ebp
  802216:	89 e5                	mov    %esp,%ebp
  802218:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  80221b:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  802222:	eb 36                	jmp    80225a <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  802224:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802227:	c1 e0 04             	shl    $0x4,%eax
  80222a:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  80222f:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802235:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802238:	c1 e0 04             	shl    $0x4,%eax
  80223b:	05 e4 40 a0 00       	add    $0xa040e4,%eax
  802240:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802246:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802249:	c1 e0 04             	shl    $0x4,%eax
  80224c:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802251:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802257:	ff 45 fc             	incl   -0x4(%ebp)
  80225a:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  80225e:	7e c4                	jle    802224 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802260:	90                   	nop
  802261:	c9                   	leave  
  802262:	c3                   	ret    

00802263 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  802263:	55                   	push   %ebp
  802264:	89 e5                	mov    %esp,%ebp
  802266:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802269:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802270:	eb 24                	jmp    802296 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802272:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802275:	c1 e0 04             	shl    $0x4,%eax
  802278:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  80227d:	8b 00                	mov    (%eax),%eax
  80227f:	83 ec 04             	sub    $0x4,%esp
  802282:	50                   	push   %eax
  802283:	ff 75 f4             	pushl  -0xc(%ebp)
  802286:	68 04 34 80 00       	push   $0x803404
  80228b:	e8 4a e4 ff ff       	call   8006da <cprintf>
  802290:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802293:	ff 45 f4             	incl   -0xc(%ebp)
  802296:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  80229a:	7e d6                	jle    802272 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  80229c:	90                   	nop
  80229d:	c9                   	leave  
  80229e:	c3                   	ret    

0080229f <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  80229f:	55                   	push   %ebp
  8022a0:	89 e5                	mov    %esp,%ebp
  8022a2:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  8022a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8022a8:	83 e8 0a             	sub    $0xa,%eax
  8022ab:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  8022ae:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8022b1:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  8022b4:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8022b7:	8a 00                	mov    (%eax),%al
  8022b9:	0f b6 c0             	movzbl %al,%eax
  8022bc:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  8022bf:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022c2:	ba 01 00 00 00       	mov    $0x1,%edx
  8022c7:	88 c1                	mov    %al,%cl
  8022c9:	d3 e2                	shl    %cl,%edx
  8022cb:	89 d0                	mov    %edx,%eax

}
  8022cd:	c9                   	leave  
  8022ce:	c3                   	ret    

008022cf <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  8022cf:	55                   	push   %ebp
  8022d0:	89 e5                	mov    %esp,%ebp
  8022d2:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  8022d5:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8022d9:	75 0a                	jne    8022e5 <alloc_block+0x16>
  8022db:	b8 00 00 00 00       	mov    $0x0,%eax
  8022e0:	e9 9e 04 00 00       	jmp    802783 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  8022e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8022e8:	83 c0 0a             	add    $0xa,%eax
  8022eb:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  8022ee:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  8022f5:	eb 1e                	jmp    802315 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  8022f7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8022fa:	ba 01 00 00 00       	mov    $0x1,%edx
  8022ff:	88 c1                	mov    %al,%cl
  802301:	d3 e2                	shl    %cl,%edx
  802303:	89 d0                	mov    %edx,%eax
  802305:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802308:	72 08                	jb     802312 <alloc_block+0x43>
			level=i;
  80230a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80230d:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802310:	eb 09                	jmp    80231b <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802312:	ff 45 f0             	incl   -0x10(%ebp)
  802315:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802319:	7e dc                	jle    8022f7 <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  80231b:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802322:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802325:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  802328:	eb 23                	jmp    80234d <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  80232a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80232d:	c1 e0 04             	shl    $0x4,%eax
  802330:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802335:	8b 00                	mov    (%eax),%eax
  802337:	85 c0                	test   %eax,%eax
  802339:	74 0f                	je     80234a <alloc_block+0x7b>
			found = 1;
  80233b:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  802342:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802345:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  802348:	eb 09                	jmp    802353 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  80234a:	ff 45 e4             	incl   -0x1c(%ebp)
  80234d:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  802351:	7e d7                	jle    80232a <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  802353:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802357:	0f 85 4e 03 00 00    	jne    8026ab <alloc_block+0x3dc>

		void *address = create_buddy_space();
  80235d:	e8 ed f3 ff ff       	call   80174f <create_buddy_space>
  802362:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  802365:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802369:	75 0a                	jne    802375 <alloc_block+0xa6>
  80236b:	b8 00 00 00 00       	mov    $0x0,%eax
  802370:	e9 0e 04 00 00       	jmp    802783 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  802375:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802378:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  80237b:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80237e:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802381:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802384:	05 00 08 00 00       	add    $0x800,%eax
  802389:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  80238c:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80238f:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  802392:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802395:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  802399:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80239c:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  80239f:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8023a2:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  8023a6:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8023a9:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  8023ac:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  8023b0:	75 14                	jne    8023c6 <alloc_block+0xf7>
  8023b2:	83 ec 04             	sub    $0x4,%esp
  8023b5:	68 14 34 80 00       	push   $0x803414
  8023ba:	6a 5a                	push   $0x5a
  8023bc:	68 37 34 80 00       	push   $0x803437
  8023c1:	e8 46 e0 ff ff       	call   80040c <_panic>
  8023c6:	8b 15 90 41 a0 00    	mov    0xa04190,%edx
  8023cc:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8023cf:	89 50 02             	mov    %edx,0x2(%eax)
  8023d2:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8023d5:	8b 40 02             	mov    0x2(%eax),%eax
  8023d8:	85 c0                	test   %eax,%eax
  8023da:	74 0d                	je     8023e9 <alloc_block+0x11a>
  8023dc:	a1 90 41 a0 00       	mov    0xa04190,%eax
  8023e1:	8b 55 cc             	mov    -0x34(%ebp),%edx
  8023e4:	89 50 06             	mov    %edx,0x6(%eax)
  8023e7:	eb 08                	jmp    8023f1 <alloc_block+0x122>
  8023e9:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8023ec:	a3 94 41 a0 00       	mov    %eax,0xa04194
  8023f1:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8023f4:	a3 90 41 a0 00       	mov    %eax,0xa04190
  8023f9:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8023fc:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802403:	a1 9c 41 a0 00       	mov    0xa0419c,%eax
  802408:	40                   	inc    %eax
  802409:	a3 9c 41 a0 00       	mov    %eax,0xa0419c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  80240e:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802412:	75 14                	jne    802428 <alloc_block+0x159>
  802414:	83 ec 04             	sub    $0x4,%esp
  802417:	68 14 34 80 00       	push   $0x803414
  80241c:	6a 5b                	push   $0x5b
  80241e:	68 37 34 80 00       	push   $0x803437
  802423:	e8 e4 df ff ff       	call   80040c <_panic>
  802428:	8b 15 90 41 a0 00    	mov    0xa04190,%edx
  80242e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802431:	89 50 02             	mov    %edx,0x2(%eax)
  802434:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802437:	8b 40 02             	mov    0x2(%eax),%eax
  80243a:	85 c0                	test   %eax,%eax
  80243c:	74 0d                	je     80244b <alloc_block+0x17c>
  80243e:	a1 90 41 a0 00       	mov    0xa04190,%eax
  802443:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802446:	89 50 06             	mov    %edx,0x6(%eax)
  802449:	eb 08                	jmp    802453 <alloc_block+0x184>
  80244b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80244e:	a3 94 41 a0 00       	mov    %eax,0xa04194
  802453:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802456:	a3 90 41 a0 00       	mov    %eax,0xa04190
  80245b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80245e:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802465:	a1 9c 41 a0 00       	mov    0xa0419c,%eax
  80246a:	40                   	inc    %eax
  80246b:	a3 9c 41 a0 00       	mov    %eax,0xa0419c
		first_free_level=BUDDY_UPPER_LEVEL;
  802470:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  802477:	e9 2f 02 00 00       	jmp    8026ab <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  80247c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80247f:	c1 e0 04             	shl    $0x4,%eax
  802482:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802487:	8b 00                	mov    (%eax),%eax
  802489:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  80248c:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802490:	75 14                	jne    8024a6 <alloc_block+0x1d7>
  802492:	83 ec 04             	sub    $0x4,%esp
  802495:	68 4f 34 80 00       	push   $0x80344f
  80249a:	6a 62                	push   $0x62
  80249c:	68 37 34 80 00       	push   $0x803437
  8024a1:	e8 66 df ff ff       	call   80040c <_panic>
  8024a6:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8024a9:	8b 40 02             	mov    0x2(%eax),%eax
  8024ac:	85 c0                	test   %eax,%eax
  8024ae:	74 11                	je     8024c1 <alloc_block+0x1f2>
  8024b0:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8024b3:	8b 40 02             	mov    0x2(%eax),%eax
  8024b6:	8b 55 c8             	mov    -0x38(%ebp),%edx
  8024b9:	8b 52 06             	mov    0x6(%edx),%edx
  8024bc:	89 50 06             	mov    %edx,0x6(%eax)
  8024bf:	eb 14                	jmp    8024d5 <alloc_block+0x206>
  8024c1:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8024c4:	8b 40 06             	mov    0x6(%eax),%eax
  8024c7:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8024ca:	c1 e2 04             	shl    $0x4,%edx
  8024cd:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  8024d3:	89 02                	mov    %eax,(%edx)
  8024d5:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8024d8:	8b 40 06             	mov    0x6(%eax),%eax
  8024db:	85 c0                	test   %eax,%eax
  8024dd:	74 11                	je     8024f0 <alloc_block+0x221>
  8024df:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8024e2:	8b 40 06             	mov    0x6(%eax),%eax
  8024e5:	8b 55 c8             	mov    -0x38(%ebp),%edx
  8024e8:	8b 52 02             	mov    0x2(%edx),%edx
  8024eb:	89 50 02             	mov    %edx,0x2(%eax)
  8024ee:	eb 14                	jmp    802504 <alloc_block+0x235>
  8024f0:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8024f3:	8b 40 02             	mov    0x2(%eax),%eax
  8024f6:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8024f9:	c1 e2 04             	shl    $0x4,%edx
  8024fc:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  802502:	89 02                	mov    %eax,(%edx)
  802504:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802507:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80250e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802511:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802518:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80251b:	c1 e0 04             	shl    $0x4,%eax
  80251e:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802523:	8b 00                	mov    (%eax),%eax
  802525:	8d 50 ff             	lea    -0x1(%eax),%edx
  802528:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80252b:	c1 e0 04             	shl    $0x4,%eax
  80252e:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802533:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  802535:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802538:	48                   	dec    %eax
  802539:	ba 01 00 00 00       	mov    $0x1,%edx
  80253e:	88 c1                	mov    %al,%cl
  802540:	d3 e2                	shl    %cl,%edx
  802542:	89 d0                	mov    %edx,%eax
  802544:	89 c2                	mov    %eax,%edx
  802546:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802549:	31 d0                	xor    %edx,%eax
  80254b:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  80254e:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802551:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  802554:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802557:	8d 50 ff             	lea    -0x1(%eax),%edx
  80255a:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80255d:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  80255f:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802562:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  802566:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802569:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  80256d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802570:	8d 50 ff             	lea    -0x1(%eax),%edx
  802573:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802576:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  802578:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  80257c:	75 14                	jne    802592 <alloc_block+0x2c3>
  80257e:	83 ec 04             	sub    $0x4,%esp
  802581:	68 14 34 80 00       	push   $0x803414
  802586:	6a 69                	push   $0x69
  802588:	68 37 34 80 00       	push   $0x803437
  80258d:	e8 7a de ff ff       	call   80040c <_panic>
  802592:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802595:	48                   	dec    %eax
  802596:	c1 e0 04             	shl    $0x4,%eax
  802599:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  80259e:	8b 10                	mov    (%eax),%edx
  8025a0:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8025a3:	89 50 02             	mov    %edx,0x2(%eax)
  8025a6:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8025a9:	8b 40 02             	mov    0x2(%eax),%eax
  8025ac:	85 c0                	test   %eax,%eax
  8025ae:	74 16                	je     8025c6 <alloc_block+0x2f7>
  8025b0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025b3:	48                   	dec    %eax
  8025b4:	c1 e0 04             	shl    $0x4,%eax
  8025b7:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  8025bc:	8b 00                	mov    (%eax),%eax
  8025be:	8b 55 c0             	mov    -0x40(%ebp),%edx
  8025c1:	89 50 06             	mov    %edx,0x6(%eax)
  8025c4:	eb 12                	jmp    8025d8 <alloc_block+0x309>
  8025c6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025c9:	48                   	dec    %eax
  8025ca:	c1 e0 04             	shl    $0x4,%eax
  8025cd:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  8025d3:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8025d6:	89 02                	mov    %eax,(%edx)
  8025d8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025db:	48                   	dec    %eax
  8025dc:	c1 e0 04             	shl    $0x4,%eax
  8025df:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  8025e5:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8025e8:	89 02                	mov    %eax,(%edx)
  8025ea:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8025ed:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8025f4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025f7:	48                   	dec    %eax
  8025f8:	89 c2                	mov    %eax,%edx
  8025fa:	c1 e2 04             	shl    $0x4,%edx
  8025fd:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802603:	8b 12                	mov    (%edx),%edx
  802605:	42                   	inc    %edx
  802606:	c1 e0 04             	shl    $0x4,%eax
  802609:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  80260e:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  802610:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802614:	75 14                	jne    80262a <alloc_block+0x35b>
  802616:	83 ec 04             	sub    $0x4,%esp
  802619:	68 14 34 80 00       	push   $0x803414
  80261e:	6a 6a                	push   $0x6a
  802620:	68 37 34 80 00       	push   $0x803437
  802625:	e8 e2 dd ff ff       	call   80040c <_panic>
  80262a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80262d:	48                   	dec    %eax
  80262e:	c1 e0 04             	shl    $0x4,%eax
  802631:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802636:	8b 10                	mov    (%eax),%edx
  802638:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80263b:	89 50 02             	mov    %edx,0x2(%eax)
  80263e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802641:	8b 40 02             	mov    0x2(%eax),%eax
  802644:	85 c0                	test   %eax,%eax
  802646:	74 16                	je     80265e <alloc_block+0x38f>
  802648:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80264b:	48                   	dec    %eax
  80264c:	c1 e0 04             	shl    $0x4,%eax
  80264f:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802654:	8b 00                	mov    (%eax),%eax
  802656:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802659:	89 50 06             	mov    %edx,0x6(%eax)
  80265c:	eb 12                	jmp    802670 <alloc_block+0x3a1>
  80265e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802661:	48                   	dec    %eax
  802662:	c1 e0 04             	shl    $0x4,%eax
  802665:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  80266b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80266e:	89 02                	mov    %eax,(%edx)
  802670:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802673:	48                   	dec    %eax
  802674:	c1 e0 04             	shl    $0x4,%eax
  802677:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  80267d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802680:	89 02                	mov    %eax,(%edx)
  802682:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802685:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80268c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80268f:	48                   	dec    %eax
  802690:	89 c2                	mov    %eax,%edx
  802692:	c1 e2 04             	shl    $0x4,%edx
  802695:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  80269b:	8b 12                	mov    (%edx),%edx
  80269d:	42                   	inc    %edx
  80269e:	c1 e0 04             	shl    $0x4,%eax
  8026a1:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  8026a6:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  8026a8:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  8026ab:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026ae:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8026b1:	0f 87 c5 fd ff ff    	ja     80247c <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  8026b7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8026ba:	c1 e0 04             	shl    $0x4,%eax
  8026bd:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  8026c2:	8b 00                	mov    (%eax),%eax
  8026c4:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  8026c7:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  8026cb:	75 14                	jne    8026e1 <alloc_block+0x412>
  8026cd:	83 ec 04             	sub    $0x4,%esp
  8026d0:	68 4f 34 80 00       	push   $0x80344f
  8026d5:	6a 6e                	push   $0x6e
  8026d7:	68 37 34 80 00       	push   $0x803437
  8026dc:	e8 2b dd ff ff       	call   80040c <_panic>
  8026e1:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8026e4:	8b 40 02             	mov    0x2(%eax),%eax
  8026e7:	85 c0                	test   %eax,%eax
  8026e9:	74 11                	je     8026fc <alloc_block+0x42d>
  8026eb:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8026ee:	8b 40 02             	mov    0x2(%eax),%eax
  8026f1:	8b 55 bc             	mov    -0x44(%ebp),%edx
  8026f4:	8b 52 06             	mov    0x6(%edx),%edx
  8026f7:	89 50 06             	mov    %edx,0x6(%eax)
  8026fa:	eb 14                	jmp    802710 <alloc_block+0x441>
  8026fc:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8026ff:	8b 40 06             	mov    0x6(%eax),%eax
  802702:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802705:	c1 e2 04             	shl    $0x4,%edx
  802708:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  80270e:	89 02                	mov    %eax,(%edx)
  802710:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802713:	8b 40 06             	mov    0x6(%eax),%eax
  802716:	85 c0                	test   %eax,%eax
  802718:	74 11                	je     80272b <alloc_block+0x45c>
  80271a:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80271d:	8b 40 06             	mov    0x6(%eax),%eax
  802720:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802723:	8b 52 02             	mov    0x2(%edx),%edx
  802726:	89 50 02             	mov    %edx,0x2(%eax)
  802729:	eb 14                	jmp    80273f <alloc_block+0x470>
  80272b:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80272e:	8b 40 02             	mov    0x2(%eax),%eax
  802731:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802734:	c1 e2 04             	shl    $0x4,%edx
  802737:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  80273d:	89 02                	mov    %eax,(%edx)
  80273f:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802742:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802749:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80274c:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802753:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802756:	c1 e0 04             	shl    $0x4,%eax
  802759:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  80275e:	8b 00                	mov    (%eax),%eax
  802760:	8d 50 ff             	lea    -0x1(%eax),%edx
  802763:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802766:	c1 e0 04             	shl    $0x4,%eax
  802769:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  80276e:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  802770:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802773:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  802777:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80277a:	83 c0 0a             	add    $0xa,%eax
  80277d:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  802780:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  802783:	c9                   	leave  
  802784:	c3                   	ret    

00802785 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  802785:	55                   	push   %ebp
  802786:	89 e5                	mov    %esp,%ebp
  802788:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  80278b:	8b 45 08             	mov    0x8(%ebp),%eax
  80278e:	83 e8 0a             	sub    $0xa,%eax
  802791:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  802794:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802797:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  80279a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80279d:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  8027a1:	e9 1a 01 00 00       	jmp    8028c0 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  8027a6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8027a9:	83 c0 0a             	add    $0xa,%eax
  8027ac:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  8027af:	ff 75 ec             	pushl  -0x14(%ebp)
  8027b2:	e8 e8 fa ff ff       	call   80229f <get_block_size>
  8027b7:	83 c4 04             	add    $0x4,%esp
  8027ba:	33 45 f4             	xor    -0xc(%ebp),%eax
  8027bd:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  8027c0:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8027c3:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  8027c6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8027c9:	8a 40 01             	mov    0x1(%eax),%al
  8027cc:	3c 01                	cmp    $0x1,%al
  8027ce:	0f 85 f9 00 00 00    	jne    8028cd <free_block+0x148>
  8027d4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8027d7:	8a 10                	mov    (%eax),%dl
  8027d9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8027dc:	8a 00                	mov    (%eax),%al
  8027de:	38 c2                	cmp    %al,%dl
  8027e0:	0f 85 e7 00 00 00    	jne    8028cd <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  8027e6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8027e9:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8027ec:	73 06                	jae    8027f4 <free_block+0x6f>
  8027ee:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8027f1:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  8027f4:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8027f8:	75 17                	jne    802811 <free_block+0x8c>
  8027fa:	83 ec 04             	sub    $0x4,%esp
  8027fd:	68 4f 34 80 00       	push   $0x80344f
  802802:	68 83 00 00 00       	push   $0x83
  802807:	68 37 34 80 00       	push   $0x803437
  80280c:	e8 fb db ff ff       	call   80040c <_panic>
  802811:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802814:	8b 40 02             	mov    0x2(%eax),%eax
  802817:	85 c0                	test   %eax,%eax
  802819:	74 11                	je     80282c <free_block+0xa7>
  80281b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80281e:	8b 40 02             	mov    0x2(%eax),%eax
  802821:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802824:	8b 52 06             	mov    0x6(%edx),%edx
  802827:	89 50 06             	mov    %edx,0x6(%eax)
  80282a:	eb 19                	jmp    802845 <free_block+0xc0>
  80282c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80282f:	8a 00                	mov    (%eax),%al
  802831:	0f b6 d0             	movzbl %al,%edx
  802834:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802837:	8b 40 06             	mov    0x6(%eax),%eax
  80283a:	c1 e2 04             	shl    $0x4,%edx
  80283d:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  802843:	89 02                	mov    %eax,(%edx)
  802845:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802848:	8b 40 06             	mov    0x6(%eax),%eax
  80284b:	85 c0                	test   %eax,%eax
  80284d:	74 11                	je     802860 <free_block+0xdb>
  80284f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802852:	8b 40 06             	mov    0x6(%eax),%eax
  802855:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802858:	8b 52 02             	mov    0x2(%edx),%edx
  80285b:	89 50 02             	mov    %edx,0x2(%eax)
  80285e:	eb 19                	jmp    802879 <free_block+0xf4>
  802860:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802863:	8a 00                	mov    (%eax),%al
  802865:	0f b6 d0             	movzbl %al,%edx
  802868:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80286b:	8b 40 02             	mov    0x2(%eax),%eax
  80286e:	c1 e2 04             	shl    $0x4,%edx
  802871:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  802877:	89 02                	mov    %eax,(%edx)
  802879:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80287c:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802883:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802886:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80288d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802890:	8a 00                	mov    (%eax),%al
  802892:	0f b6 c0             	movzbl %al,%eax
  802895:	89 c2                	mov    %eax,%edx
  802897:	c1 e2 04             	shl    $0x4,%edx
  80289a:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  8028a0:	8b 12                	mov    (%edx),%edx
  8028a2:	4a                   	dec    %edx
  8028a3:	c1 e0 04             	shl    $0x4,%eax
  8028a6:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  8028ab:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  8028ad:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028b0:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  8028b3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028b6:	8a 00                	mov    (%eax),%al
  8028b8:	8d 50 01             	lea    0x1(%eax),%edx
  8028bb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028be:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  8028c0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028c3:	8a 00                	mov    (%eax),%al
  8028c5:	3c 0b                	cmp    $0xb,%al
  8028c7:	0f 86 d9 fe ff ff    	jbe    8027a6 <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  8028cd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028d0:	8a 00                	mov    (%eax),%al
  8028d2:	3c 0b                	cmp    $0xb,%al
  8028d4:	76 1c                	jbe    8028f2 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  8028d6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028d9:	83 c0 0a             	add    $0xa,%eax
  8028dc:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  8028df:	83 ec 0c             	sub    $0xc,%esp
  8028e2:	ff 75 e0             	pushl  -0x20(%ebp)
  8028e5:	e8 af ee ff ff       	call   801799 <delete_buddy_space>
  8028ea:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  8028ed:	e9 af 00 00 00       	jmp    8029a1 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  8028f2:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8028f6:	75 17                	jne    80290f <free_block+0x18a>
  8028f8:	83 ec 04             	sub    $0x4,%esp
  8028fb:	68 14 34 80 00       	push   $0x803414
  802900:	68 8d 00 00 00       	push   $0x8d
  802905:	68 37 34 80 00       	push   $0x803437
  80290a:	e8 fd da ff ff       	call   80040c <_panic>
  80290f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802912:	8a 00                	mov    (%eax),%al
  802914:	0f b6 c0             	movzbl %al,%eax
  802917:	c1 e0 04             	shl    $0x4,%eax
  80291a:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  80291f:	8b 10                	mov    (%eax),%edx
  802921:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802924:	89 50 02             	mov    %edx,0x2(%eax)
  802927:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80292a:	8b 40 02             	mov    0x2(%eax),%eax
  80292d:	85 c0                	test   %eax,%eax
  80292f:	74 1a                	je     80294b <free_block+0x1c6>
  802931:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802934:	8a 00                	mov    (%eax),%al
  802936:	0f b6 c0             	movzbl %al,%eax
  802939:	c1 e0 04             	shl    $0x4,%eax
  80293c:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802941:	8b 00                	mov    (%eax),%eax
  802943:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802946:	89 50 06             	mov    %edx,0x6(%eax)
  802949:	eb 16                	jmp    802961 <free_block+0x1dc>
  80294b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80294e:	8a 00                	mov    (%eax),%al
  802950:	0f b6 c0             	movzbl %al,%eax
  802953:	c1 e0 04             	shl    $0x4,%eax
  802956:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  80295c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80295f:	89 02                	mov    %eax,(%edx)
  802961:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802964:	8a 00                	mov    (%eax),%al
  802966:	0f b6 c0             	movzbl %al,%eax
  802969:	c1 e0 04             	shl    $0x4,%eax
  80296c:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  802972:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802975:	89 02                	mov    %eax,(%edx)
  802977:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80297a:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802981:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802984:	8a 00                	mov    (%eax),%al
  802986:	0f b6 c0             	movzbl %al,%eax
  802989:	89 c2                	mov    %eax,%edx
  80298b:	c1 e2 04             	shl    $0x4,%edx
  80298e:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802994:	8b 12                	mov    (%edx),%edx
  802996:	42                   	inc    %edx
  802997:	c1 e0 04             	shl    $0x4,%eax
  80299a:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  80299f:	89 10                	mov    %edx,(%eax)
}
  8029a1:	90                   	nop
  8029a2:	c9                   	leave  
  8029a3:	c3                   	ret    

008029a4 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  8029a4:	55                   	push   %ebp
  8029a5:	89 e5                	mov    %esp,%ebp
  8029a7:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  8029aa:	83 ec 04             	sub    $0x4,%esp
  8029ad:	68 70 34 80 00       	push   $0x803470
  8029b2:	68 9c 00 00 00       	push   $0x9c
  8029b7:	68 37 34 80 00       	push   $0x803437
  8029bc:	e8 4b da ff ff       	call   80040c <_panic>
  8029c1:	66 90                	xchg   %ax,%ax
  8029c3:	90                   	nop

008029c4 <__udivdi3>:
  8029c4:	55                   	push   %ebp
  8029c5:	57                   	push   %edi
  8029c6:	56                   	push   %esi
  8029c7:	53                   	push   %ebx
  8029c8:	83 ec 1c             	sub    $0x1c,%esp
  8029cb:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  8029cf:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  8029d3:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8029d7:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  8029db:	89 ca                	mov    %ecx,%edx
  8029dd:	89 f8                	mov    %edi,%eax
  8029df:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  8029e3:	85 f6                	test   %esi,%esi
  8029e5:	75 2d                	jne    802a14 <__udivdi3+0x50>
  8029e7:	39 cf                	cmp    %ecx,%edi
  8029e9:	77 65                	ja     802a50 <__udivdi3+0x8c>
  8029eb:	89 fd                	mov    %edi,%ebp
  8029ed:	85 ff                	test   %edi,%edi
  8029ef:	75 0b                	jne    8029fc <__udivdi3+0x38>
  8029f1:	b8 01 00 00 00       	mov    $0x1,%eax
  8029f6:	31 d2                	xor    %edx,%edx
  8029f8:	f7 f7                	div    %edi
  8029fa:	89 c5                	mov    %eax,%ebp
  8029fc:	31 d2                	xor    %edx,%edx
  8029fe:	89 c8                	mov    %ecx,%eax
  802a00:	f7 f5                	div    %ebp
  802a02:	89 c1                	mov    %eax,%ecx
  802a04:	89 d8                	mov    %ebx,%eax
  802a06:	f7 f5                	div    %ebp
  802a08:	89 cf                	mov    %ecx,%edi
  802a0a:	89 fa                	mov    %edi,%edx
  802a0c:	83 c4 1c             	add    $0x1c,%esp
  802a0f:	5b                   	pop    %ebx
  802a10:	5e                   	pop    %esi
  802a11:	5f                   	pop    %edi
  802a12:	5d                   	pop    %ebp
  802a13:	c3                   	ret    
  802a14:	39 ce                	cmp    %ecx,%esi
  802a16:	77 28                	ja     802a40 <__udivdi3+0x7c>
  802a18:	0f bd fe             	bsr    %esi,%edi
  802a1b:	83 f7 1f             	xor    $0x1f,%edi
  802a1e:	75 40                	jne    802a60 <__udivdi3+0x9c>
  802a20:	39 ce                	cmp    %ecx,%esi
  802a22:	72 0a                	jb     802a2e <__udivdi3+0x6a>
  802a24:	3b 44 24 08          	cmp    0x8(%esp),%eax
  802a28:	0f 87 9e 00 00 00    	ja     802acc <__udivdi3+0x108>
  802a2e:	b8 01 00 00 00       	mov    $0x1,%eax
  802a33:	89 fa                	mov    %edi,%edx
  802a35:	83 c4 1c             	add    $0x1c,%esp
  802a38:	5b                   	pop    %ebx
  802a39:	5e                   	pop    %esi
  802a3a:	5f                   	pop    %edi
  802a3b:	5d                   	pop    %ebp
  802a3c:	c3                   	ret    
  802a3d:	8d 76 00             	lea    0x0(%esi),%esi
  802a40:	31 ff                	xor    %edi,%edi
  802a42:	31 c0                	xor    %eax,%eax
  802a44:	89 fa                	mov    %edi,%edx
  802a46:	83 c4 1c             	add    $0x1c,%esp
  802a49:	5b                   	pop    %ebx
  802a4a:	5e                   	pop    %esi
  802a4b:	5f                   	pop    %edi
  802a4c:	5d                   	pop    %ebp
  802a4d:	c3                   	ret    
  802a4e:	66 90                	xchg   %ax,%ax
  802a50:	89 d8                	mov    %ebx,%eax
  802a52:	f7 f7                	div    %edi
  802a54:	31 ff                	xor    %edi,%edi
  802a56:	89 fa                	mov    %edi,%edx
  802a58:	83 c4 1c             	add    $0x1c,%esp
  802a5b:	5b                   	pop    %ebx
  802a5c:	5e                   	pop    %esi
  802a5d:	5f                   	pop    %edi
  802a5e:	5d                   	pop    %ebp
  802a5f:	c3                   	ret    
  802a60:	bd 20 00 00 00       	mov    $0x20,%ebp
  802a65:	89 eb                	mov    %ebp,%ebx
  802a67:	29 fb                	sub    %edi,%ebx
  802a69:	89 f9                	mov    %edi,%ecx
  802a6b:	d3 e6                	shl    %cl,%esi
  802a6d:	89 c5                	mov    %eax,%ebp
  802a6f:	88 d9                	mov    %bl,%cl
  802a71:	d3 ed                	shr    %cl,%ebp
  802a73:	89 e9                	mov    %ebp,%ecx
  802a75:	09 f1                	or     %esi,%ecx
  802a77:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  802a7b:	89 f9                	mov    %edi,%ecx
  802a7d:	d3 e0                	shl    %cl,%eax
  802a7f:	89 c5                	mov    %eax,%ebp
  802a81:	89 d6                	mov    %edx,%esi
  802a83:	88 d9                	mov    %bl,%cl
  802a85:	d3 ee                	shr    %cl,%esi
  802a87:	89 f9                	mov    %edi,%ecx
  802a89:	d3 e2                	shl    %cl,%edx
  802a8b:	8b 44 24 08          	mov    0x8(%esp),%eax
  802a8f:	88 d9                	mov    %bl,%cl
  802a91:	d3 e8                	shr    %cl,%eax
  802a93:	09 c2                	or     %eax,%edx
  802a95:	89 d0                	mov    %edx,%eax
  802a97:	89 f2                	mov    %esi,%edx
  802a99:	f7 74 24 0c          	divl   0xc(%esp)
  802a9d:	89 d6                	mov    %edx,%esi
  802a9f:	89 c3                	mov    %eax,%ebx
  802aa1:	f7 e5                	mul    %ebp
  802aa3:	39 d6                	cmp    %edx,%esi
  802aa5:	72 19                	jb     802ac0 <__udivdi3+0xfc>
  802aa7:	74 0b                	je     802ab4 <__udivdi3+0xf0>
  802aa9:	89 d8                	mov    %ebx,%eax
  802aab:	31 ff                	xor    %edi,%edi
  802aad:	e9 58 ff ff ff       	jmp    802a0a <__udivdi3+0x46>
  802ab2:	66 90                	xchg   %ax,%ax
  802ab4:	8b 54 24 08          	mov    0x8(%esp),%edx
  802ab8:	89 f9                	mov    %edi,%ecx
  802aba:	d3 e2                	shl    %cl,%edx
  802abc:	39 c2                	cmp    %eax,%edx
  802abe:	73 e9                	jae    802aa9 <__udivdi3+0xe5>
  802ac0:	8d 43 ff             	lea    -0x1(%ebx),%eax
  802ac3:	31 ff                	xor    %edi,%edi
  802ac5:	e9 40 ff ff ff       	jmp    802a0a <__udivdi3+0x46>
  802aca:	66 90                	xchg   %ax,%ax
  802acc:	31 c0                	xor    %eax,%eax
  802ace:	e9 37 ff ff ff       	jmp    802a0a <__udivdi3+0x46>
  802ad3:	90                   	nop

00802ad4 <__umoddi3>:
  802ad4:	55                   	push   %ebp
  802ad5:	57                   	push   %edi
  802ad6:	56                   	push   %esi
  802ad7:	53                   	push   %ebx
  802ad8:	83 ec 1c             	sub    $0x1c,%esp
  802adb:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  802adf:	8b 74 24 34          	mov    0x34(%esp),%esi
  802ae3:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802ae7:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  802aeb:	89 44 24 0c          	mov    %eax,0xc(%esp)
  802aef:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  802af3:	89 f3                	mov    %esi,%ebx
  802af5:	89 fa                	mov    %edi,%edx
  802af7:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802afb:	89 34 24             	mov    %esi,(%esp)
  802afe:	85 c0                	test   %eax,%eax
  802b00:	75 1a                	jne    802b1c <__umoddi3+0x48>
  802b02:	39 f7                	cmp    %esi,%edi
  802b04:	0f 86 a2 00 00 00    	jbe    802bac <__umoddi3+0xd8>
  802b0a:	89 c8                	mov    %ecx,%eax
  802b0c:	89 f2                	mov    %esi,%edx
  802b0e:	f7 f7                	div    %edi
  802b10:	89 d0                	mov    %edx,%eax
  802b12:	31 d2                	xor    %edx,%edx
  802b14:	83 c4 1c             	add    $0x1c,%esp
  802b17:	5b                   	pop    %ebx
  802b18:	5e                   	pop    %esi
  802b19:	5f                   	pop    %edi
  802b1a:	5d                   	pop    %ebp
  802b1b:	c3                   	ret    
  802b1c:	39 f0                	cmp    %esi,%eax
  802b1e:	0f 87 ac 00 00 00    	ja     802bd0 <__umoddi3+0xfc>
  802b24:	0f bd e8             	bsr    %eax,%ebp
  802b27:	83 f5 1f             	xor    $0x1f,%ebp
  802b2a:	0f 84 ac 00 00 00    	je     802bdc <__umoddi3+0x108>
  802b30:	bf 20 00 00 00       	mov    $0x20,%edi
  802b35:	29 ef                	sub    %ebp,%edi
  802b37:	89 fe                	mov    %edi,%esi
  802b39:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  802b3d:	89 e9                	mov    %ebp,%ecx
  802b3f:	d3 e0                	shl    %cl,%eax
  802b41:	89 d7                	mov    %edx,%edi
  802b43:	89 f1                	mov    %esi,%ecx
  802b45:	d3 ef                	shr    %cl,%edi
  802b47:	09 c7                	or     %eax,%edi
  802b49:	89 e9                	mov    %ebp,%ecx
  802b4b:	d3 e2                	shl    %cl,%edx
  802b4d:	89 14 24             	mov    %edx,(%esp)
  802b50:	89 d8                	mov    %ebx,%eax
  802b52:	d3 e0                	shl    %cl,%eax
  802b54:	89 c2                	mov    %eax,%edx
  802b56:	8b 44 24 08          	mov    0x8(%esp),%eax
  802b5a:	d3 e0                	shl    %cl,%eax
  802b5c:	89 44 24 04          	mov    %eax,0x4(%esp)
  802b60:	8b 44 24 08          	mov    0x8(%esp),%eax
  802b64:	89 f1                	mov    %esi,%ecx
  802b66:	d3 e8                	shr    %cl,%eax
  802b68:	09 d0                	or     %edx,%eax
  802b6a:	d3 eb                	shr    %cl,%ebx
  802b6c:	89 da                	mov    %ebx,%edx
  802b6e:	f7 f7                	div    %edi
  802b70:	89 d3                	mov    %edx,%ebx
  802b72:	f7 24 24             	mull   (%esp)
  802b75:	89 c6                	mov    %eax,%esi
  802b77:	89 d1                	mov    %edx,%ecx
  802b79:	39 d3                	cmp    %edx,%ebx
  802b7b:	0f 82 87 00 00 00    	jb     802c08 <__umoddi3+0x134>
  802b81:	0f 84 91 00 00 00    	je     802c18 <__umoddi3+0x144>
  802b87:	8b 54 24 04          	mov    0x4(%esp),%edx
  802b8b:	29 f2                	sub    %esi,%edx
  802b8d:	19 cb                	sbb    %ecx,%ebx
  802b8f:	89 d8                	mov    %ebx,%eax
  802b91:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  802b95:	d3 e0                	shl    %cl,%eax
  802b97:	89 e9                	mov    %ebp,%ecx
  802b99:	d3 ea                	shr    %cl,%edx
  802b9b:	09 d0                	or     %edx,%eax
  802b9d:	89 e9                	mov    %ebp,%ecx
  802b9f:	d3 eb                	shr    %cl,%ebx
  802ba1:	89 da                	mov    %ebx,%edx
  802ba3:	83 c4 1c             	add    $0x1c,%esp
  802ba6:	5b                   	pop    %ebx
  802ba7:	5e                   	pop    %esi
  802ba8:	5f                   	pop    %edi
  802ba9:	5d                   	pop    %ebp
  802baa:	c3                   	ret    
  802bab:	90                   	nop
  802bac:	89 fd                	mov    %edi,%ebp
  802bae:	85 ff                	test   %edi,%edi
  802bb0:	75 0b                	jne    802bbd <__umoddi3+0xe9>
  802bb2:	b8 01 00 00 00       	mov    $0x1,%eax
  802bb7:	31 d2                	xor    %edx,%edx
  802bb9:	f7 f7                	div    %edi
  802bbb:	89 c5                	mov    %eax,%ebp
  802bbd:	89 f0                	mov    %esi,%eax
  802bbf:	31 d2                	xor    %edx,%edx
  802bc1:	f7 f5                	div    %ebp
  802bc3:	89 c8                	mov    %ecx,%eax
  802bc5:	f7 f5                	div    %ebp
  802bc7:	89 d0                	mov    %edx,%eax
  802bc9:	e9 44 ff ff ff       	jmp    802b12 <__umoddi3+0x3e>
  802bce:	66 90                	xchg   %ax,%ax
  802bd0:	89 c8                	mov    %ecx,%eax
  802bd2:	89 f2                	mov    %esi,%edx
  802bd4:	83 c4 1c             	add    $0x1c,%esp
  802bd7:	5b                   	pop    %ebx
  802bd8:	5e                   	pop    %esi
  802bd9:	5f                   	pop    %edi
  802bda:	5d                   	pop    %ebp
  802bdb:	c3                   	ret    
  802bdc:	3b 04 24             	cmp    (%esp),%eax
  802bdf:	72 06                	jb     802be7 <__umoddi3+0x113>
  802be1:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  802be5:	77 0f                	ja     802bf6 <__umoddi3+0x122>
  802be7:	89 f2                	mov    %esi,%edx
  802be9:	29 f9                	sub    %edi,%ecx
  802beb:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  802bef:	89 14 24             	mov    %edx,(%esp)
  802bf2:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802bf6:	8b 44 24 04          	mov    0x4(%esp),%eax
  802bfa:	8b 14 24             	mov    (%esp),%edx
  802bfd:	83 c4 1c             	add    $0x1c,%esp
  802c00:	5b                   	pop    %ebx
  802c01:	5e                   	pop    %esi
  802c02:	5f                   	pop    %edi
  802c03:	5d                   	pop    %ebp
  802c04:	c3                   	ret    
  802c05:	8d 76 00             	lea    0x0(%esi),%esi
  802c08:	2b 04 24             	sub    (%esp),%eax
  802c0b:	19 fa                	sbb    %edi,%edx
  802c0d:	89 d1                	mov    %edx,%ecx
  802c0f:	89 c6                	mov    %eax,%esi
  802c11:	e9 71 ff ff ff       	jmp    802b87 <__umoddi3+0xb3>
  802c16:	66 90                	xchg   %ax,%ax
  802c18:	39 44 24 04          	cmp    %eax,0x4(%esp)
  802c1c:	72 ea                	jb     802c08 <__umoddi3+0x134>
  802c1e:	89 d9                	mov    %ebx,%ecx
  802c20:	e9 62 ff ff ff       	jmp    802b87 <__umoddi3+0xb3>
