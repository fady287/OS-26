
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
  80005a:	e8 6e 17 00 00       	call   8017cd <malloc>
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
  8000bb:	68 20 2d 80 00       	push   $0x802d20
  8000c0:	6a 19                	push   $0x19
  8000c2:	68 38 2d 80 00       	push   $0x802d38
  8000c7:	e8 41 03 00 00       	call   80040d <_panic>

	free(memo);
  8000cc:	83 ec 0c             	sub    $0xc,%esp
  8000cf:	ff 75 ec             	pushl  -0x14(%ebp)
  8000d2:	e8 3c 19 00 00       	call   801a13 <free>
  8000d7:	83 c4 10             	add    $0x10,%esp

	atomic_cprintf("Fibonacci #%d = %lld\n",index, res);
  8000da:	ff 75 e4             	pushl  -0x1c(%ebp)
  8000dd:	ff 75 e0             	pushl  -0x20(%ebp)
  8000e0:	ff 75 f0             	pushl  -0x10(%ebp)
  8000e3:	68 4f 2d 80 00       	push   $0x802d4f
  8000e8:	e8 60 06 00 00       	call   80074d <atomic_cprintf>
  8000ed:	83 c4 10             	add    $0x10,%esp
	//To indicate that it's completed successfully
	inctst();
  8000f0:	e8 93 20 00 00       	call   802188 <inctst>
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
  8001b8:	e8 c3 1e 00 00       	call   802080 <sys_getenvindex>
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
  80021d:	0f 84 b8 01 00 00    	je     8003db <libmain+0x22f>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800223:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800229:	bb a4 2e 80 00       	mov    $0x802ea4,%ebx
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
  800261:	e8 1a 20 00 00       	call   802280 <sys_utilities>
  800266:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800269:	e8 9a 1b 00 00       	call   801e08 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80026e:	83 ec 0c             	sub    $0xc,%esp
  800271:	68 80 2d 80 00       	push   $0x802d80
  800276:	e8 60 04 00 00       	call   8006db <cprintf>
  80027b:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80027e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800281:	85 c0                	test   %eax,%eax
  800283:	74 58                	je     8002dd <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800285:	e8 14 20 00 00       	call   80229e <sys_get_optimal_num_faults>
  80028a:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80028d:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800293:	bb 08 2f 80 00       	mov    $0x802f08,%ebx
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
  8002c0:	e8 bb 1f 00 00       	call   802280 <sys_utilities>
  8002c5:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8002c8:	83 ec 08             	sub    $0x8,%esp
  8002cb:	ff 75 dc             	pushl  -0x24(%ebp)
  8002ce:	68 a8 2d 80 00       	push   $0x802da8
  8002d3:	e8 03 04 00 00       	call   8006db <cprintf>
  8002d8:	83 c4 10             	add    $0x10,%esp
  8002db:	eb 59                	jmp    800336 <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8002dd:	a1 20 40 80 00       	mov    0x804020,%eax
  8002e2:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  8002e8:	a1 20 40 80 00       	mov    0x804020,%eax
  8002ed:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8002f3:	83 ec 04             	sub    $0x4,%esp
  8002f6:	52                   	push   %edx
  8002f7:	50                   	push   %eax
  8002f8:	68 cc 2d 80 00       	push   $0x802dcc
  8002fd:	e8 d9 03 00 00       	call   8006db <cprintf>
  800302:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800305:	a1 20 40 80 00       	mov    0x804020,%eax
  80030a:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  800310:	a1 20 40 80 00       	mov    0x804020,%eax
  800315:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  80031b:	a1 20 40 80 00       	mov    0x804020,%eax
  800320:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  800326:	51                   	push   %ecx
  800327:	52                   	push   %edx
  800328:	50                   	push   %eax
  800329:	68 f4 2d 80 00       	push   $0x802df4
  80032e:	e8 a8 03 00 00       	call   8006db <cprintf>
  800333:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  800336:	a1 20 40 80 00       	mov    0x804020,%eax
  80033b:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  800341:	83 ec 08             	sub    $0x8,%esp
  800344:	50                   	push   %eax
  800345:	68 4c 2e 80 00       	push   $0x802e4c
  80034a:	e8 8c 03 00 00       	call   8006db <cprintf>
  80034f:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  800352:	83 ec 0c             	sub    $0xc,%esp
  800355:	68 60 2e 80 00       	push   $0x802e60
  80035a:	e8 7c 03 00 00       	call   8006db <cprintf>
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
  800384:	68 77 2e 80 00       	push   $0x802e77
  800389:	e8 4d 03 00 00       	call   8006db <cprintf>
  80038e:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800391:	ff 45 e4             	incl   -0x1c(%ebp)
  800394:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800398:	7e d1                	jle    80036b <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  80039a:	83 ec 0c             	sub    $0xc,%esp
  80039d:	68 86 2e 80 00       	push   $0x802e86
  8003a2:	e8 34 03 00 00       	call   8006db <cprintf>
  8003a7:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  8003aa:	a1 20 40 80 00       	mov    0x804020,%eax
  8003af:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  8003b5:	83 ec 08             	sub    $0x8,%esp
  8003b8:	50                   	push   %eax
  8003b9:	68 8a 2e 80 00       	push   $0x802e8a
  8003be:	e8 18 03 00 00       	call   8006db <cprintf>
  8003c3:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8003c6:	83 ec 0c             	sub    $0xc,%esp
  8003c9:	68 80 2d 80 00       	push   $0x802d80
  8003ce:	e8 08 03 00 00       	call   8006db <cprintf>
  8003d3:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8003d6:	e8 47 1a 00 00       	call   801e22 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8003db:	e8 1f 00 00 00       	call   8003ff <exit>
}
  8003e0:	90                   	nop
  8003e1:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8003e4:	5b                   	pop    %ebx
  8003e5:	5e                   	pop    %esi
  8003e6:	5f                   	pop    %edi
  8003e7:	5d                   	pop    %ebp
  8003e8:	c3                   	ret    

008003e9 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8003e9:	55                   	push   %ebp
  8003ea:	89 e5                	mov    %esp,%ebp
  8003ec:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  8003ef:	83 ec 0c             	sub    $0xc,%esp
  8003f2:	6a 00                	push   $0x0
  8003f4:	e8 53 1c 00 00       	call   80204c <sys_destroy_env>
  8003f9:	83 c4 10             	add    $0x10,%esp
}
  8003fc:	90                   	nop
  8003fd:	c9                   	leave  
  8003fe:	c3                   	ret    

008003ff <exit>:

void
exit(void)
{
  8003ff:	55                   	push   %ebp
  800400:	89 e5                	mov    %esp,%ebp
  800402:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800405:	e8 a8 1c 00 00       	call   8020b2 <sys_exit_env>
}
  80040a:	90                   	nop
  80040b:	c9                   	leave  
  80040c:	c3                   	ret    

0080040d <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  80040d:	55                   	push   %ebp
  80040e:	89 e5                	mov    %esp,%ebp
  800410:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  800413:	8d 45 10             	lea    0x10(%ebp),%eax
  800416:	83 c0 04             	add    $0x4,%eax
  800419:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  80041c:	a1 a8 41 a0 00       	mov    0xa041a8,%eax
  800421:	85 c0                	test   %eax,%eax
  800423:	74 16                	je     80043b <_panic+0x2e>
		cprintf("%s: ", argv0);
  800425:	a1 a8 41 a0 00       	mov    0xa041a8,%eax
  80042a:	83 ec 08             	sub    $0x8,%esp
  80042d:	50                   	push   %eax
  80042e:	68 6c 2f 80 00       	push   $0x802f6c
  800433:	e8 a3 02 00 00       	call   8006db <cprintf>
  800438:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  80043b:	a1 04 40 80 00       	mov    0x804004,%eax
  800440:	83 ec 0c             	sub    $0xc,%esp
  800443:	ff 75 0c             	pushl  0xc(%ebp)
  800446:	ff 75 08             	pushl  0x8(%ebp)
  800449:	50                   	push   %eax
  80044a:	68 74 2f 80 00       	push   $0x802f74
  80044f:	6a 74                	push   $0x74
  800451:	e8 b2 02 00 00       	call   800708 <cprintf_colored>
  800456:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  800459:	8b 45 10             	mov    0x10(%ebp),%eax
  80045c:	83 ec 08             	sub    $0x8,%esp
  80045f:	ff 75 f4             	pushl  -0xc(%ebp)
  800462:	50                   	push   %eax
  800463:	e8 04 02 00 00       	call   80066c <vcprintf>
  800468:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  80046b:	83 ec 08             	sub    $0x8,%esp
  80046e:	6a 00                	push   $0x0
  800470:	68 9c 2f 80 00       	push   $0x802f9c
  800475:	e8 f2 01 00 00       	call   80066c <vcprintf>
  80047a:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  80047d:	e8 7d ff ff ff       	call   8003ff <exit>

	// should not return here
	while (1) ;
  800482:	eb fe                	jmp    800482 <_panic+0x75>

00800484 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800484:	55                   	push   %ebp
  800485:	89 e5                	mov    %esp,%ebp
  800487:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  80048a:	a1 20 40 80 00       	mov    0x804020,%eax
  80048f:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800495:	8b 45 0c             	mov    0xc(%ebp),%eax
  800498:	39 c2                	cmp    %eax,%edx
  80049a:	74 14                	je     8004b0 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  80049c:	83 ec 04             	sub    $0x4,%esp
  80049f:	68 a0 2f 80 00       	push   $0x802fa0
  8004a4:	6a 26                	push   $0x26
  8004a6:	68 ec 2f 80 00       	push   $0x802fec
  8004ab:	e8 5d ff ff ff       	call   80040d <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  8004b0:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  8004b7:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8004be:	e9 c5 00 00 00       	jmp    800588 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  8004c3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8004c6:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8004cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8004d0:	01 d0                	add    %edx,%eax
  8004d2:	8b 00                	mov    (%eax),%eax
  8004d4:	85 c0                	test   %eax,%eax
  8004d6:	75 08                	jne    8004e0 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  8004d8:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  8004db:	e9 a5 00 00 00       	jmp    800585 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  8004e0:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8004e7:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8004ee:	eb 69                	jmp    800559 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  8004f0:	a1 20 40 80 00       	mov    0x804020,%eax
  8004f5:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8004fb:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8004fe:	89 d0                	mov    %edx,%eax
  800500:	01 c0                	add    %eax,%eax
  800502:	01 d0                	add    %edx,%eax
  800504:	c1 e0 03             	shl    $0x3,%eax
  800507:	01 c8                	add    %ecx,%eax
  800509:	8a 40 04             	mov    0x4(%eax),%al
  80050c:	84 c0                	test   %al,%al
  80050e:	75 46                	jne    800556 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800510:	a1 20 40 80 00       	mov    0x804020,%eax
  800515:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  80051b:	8b 55 e8             	mov    -0x18(%ebp),%edx
  80051e:	89 d0                	mov    %edx,%eax
  800520:	01 c0                	add    %eax,%eax
  800522:	01 d0                	add    %edx,%eax
  800524:	c1 e0 03             	shl    $0x3,%eax
  800527:	01 c8                	add    %ecx,%eax
  800529:	8b 00                	mov    (%eax),%eax
  80052b:	89 45 dc             	mov    %eax,-0x24(%ebp)
  80052e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800531:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800536:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800538:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80053b:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800542:	8b 45 08             	mov    0x8(%ebp),%eax
  800545:	01 c8                	add    %ecx,%eax
  800547:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800549:	39 c2                	cmp    %eax,%edx
  80054b:	75 09                	jne    800556 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  80054d:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800554:	eb 15                	jmp    80056b <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800556:	ff 45 e8             	incl   -0x18(%ebp)
  800559:	a1 20 40 80 00       	mov    0x804020,%eax
  80055e:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800564:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800567:	39 c2                	cmp    %eax,%edx
  800569:	77 85                	ja     8004f0 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  80056b:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80056f:	75 14                	jne    800585 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  800571:	83 ec 04             	sub    $0x4,%esp
  800574:	68 f8 2f 80 00       	push   $0x802ff8
  800579:	6a 3a                	push   $0x3a
  80057b:	68 ec 2f 80 00       	push   $0x802fec
  800580:	e8 88 fe ff ff       	call   80040d <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800585:	ff 45 f0             	incl   -0x10(%ebp)
  800588:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80058b:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80058e:	0f 8c 2f ff ff ff    	jl     8004c3 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800594:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80059b:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8005a2:	eb 26                	jmp    8005ca <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8005a4:	a1 20 40 80 00       	mov    0x804020,%eax
  8005a9:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8005af:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8005b2:	89 d0                	mov    %edx,%eax
  8005b4:	01 c0                	add    %eax,%eax
  8005b6:	01 d0                	add    %edx,%eax
  8005b8:	c1 e0 03             	shl    $0x3,%eax
  8005bb:	01 c8                	add    %ecx,%eax
  8005bd:	8a 40 04             	mov    0x4(%eax),%al
  8005c0:	3c 01                	cmp    $0x1,%al
  8005c2:	75 03                	jne    8005c7 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  8005c4:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8005c7:	ff 45 e0             	incl   -0x20(%ebp)
  8005ca:	a1 20 40 80 00       	mov    0x804020,%eax
  8005cf:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8005d5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8005d8:	39 c2                	cmp    %eax,%edx
  8005da:	77 c8                	ja     8005a4 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  8005dc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8005df:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8005e2:	74 14                	je     8005f8 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  8005e4:	83 ec 04             	sub    $0x4,%esp
  8005e7:	68 4c 30 80 00       	push   $0x80304c
  8005ec:	6a 44                	push   $0x44
  8005ee:	68 ec 2f 80 00       	push   $0x802fec
  8005f3:	e8 15 fe ff ff       	call   80040d <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  8005f8:	90                   	nop
  8005f9:	c9                   	leave  
  8005fa:	c3                   	ret    

008005fb <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  8005fb:	55                   	push   %ebp
  8005fc:	89 e5                	mov    %esp,%ebp
  8005fe:	53                   	push   %ebx
  8005ff:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800602:	8b 45 0c             	mov    0xc(%ebp),%eax
  800605:	8b 00                	mov    (%eax),%eax
  800607:	8d 48 01             	lea    0x1(%eax),%ecx
  80060a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80060d:	89 0a                	mov    %ecx,(%edx)
  80060f:	8b 55 08             	mov    0x8(%ebp),%edx
  800612:	88 d1                	mov    %dl,%cl
  800614:	8b 55 0c             	mov    0xc(%ebp),%edx
  800617:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  80061b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80061e:	8b 00                	mov    (%eax),%eax
  800620:	3d ff 00 00 00       	cmp    $0xff,%eax
  800625:	75 30                	jne    800657 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800627:	8b 15 ac 41 a0 00    	mov    0xa041ac,%edx
  80062d:	a0 40 40 80 00       	mov    0x804040,%al
  800632:	0f b6 c0             	movzbl %al,%eax
  800635:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800638:	8b 09                	mov    (%ecx),%ecx
  80063a:	89 cb                	mov    %ecx,%ebx
  80063c:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80063f:	83 c1 08             	add    $0x8,%ecx
  800642:	52                   	push   %edx
  800643:	50                   	push   %eax
  800644:	53                   	push   %ebx
  800645:	51                   	push   %ecx
  800646:	e8 79 17 00 00       	call   801dc4 <sys_cputs>
  80064b:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  80064e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800651:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800657:	8b 45 0c             	mov    0xc(%ebp),%eax
  80065a:	8b 40 04             	mov    0x4(%eax),%eax
  80065d:	8d 50 01             	lea    0x1(%eax),%edx
  800660:	8b 45 0c             	mov    0xc(%ebp),%eax
  800663:	89 50 04             	mov    %edx,0x4(%eax)
}
  800666:	90                   	nop
  800667:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80066a:	c9                   	leave  
  80066b:	c3                   	ret    

0080066c <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  80066c:	55                   	push   %ebp
  80066d:	89 e5                	mov    %esp,%ebp
  80066f:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800675:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  80067c:	00 00 00 
	b.cnt = 0;
  80067f:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800686:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800689:	ff 75 0c             	pushl  0xc(%ebp)
  80068c:	ff 75 08             	pushl  0x8(%ebp)
  80068f:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800695:	50                   	push   %eax
  800696:	68 fb 05 80 00       	push   $0x8005fb
  80069b:	e8 5a 02 00 00       	call   8008fa <vprintfmt>
  8006a0:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  8006a3:	8b 15 ac 41 a0 00    	mov    0xa041ac,%edx
  8006a9:	a0 40 40 80 00       	mov    0x804040,%al
  8006ae:	0f b6 c0             	movzbl %al,%eax
  8006b1:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  8006b7:	52                   	push   %edx
  8006b8:	50                   	push   %eax
  8006b9:	51                   	push   %ecx
  8006ba:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8006c0:	83 c0 08             	add    $0x8,%eax
  8006c3:	50                   	push   %eax
  8006c4:	e8 fb 16 00 00       	call   801dc4 <sys_cputs>
  8006c9:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8006cc:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
	return b.cnt;
  8006d3:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  8006d9:	c9                   	leave  
  8006da:	c3                   	ret    

008006db <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  8006db:	55                   	push   %ebp
  8006dc:	89 e5                	mov    %esp,%ebp
  8006de:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8006e1:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	va_start(ap, fmt);
  8006e8:	8d 45 0c             	lea    0xc(%ebp),%eax
  8006eb:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8006ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8006f1:	83 ec 08             	sub    $0x8,%esp
  8006f4:	ff 75 f4             	pushl  -0xc(%ebp)
  8006f7:	50                   	push   %eax
  8006f8:	e8 6f ff ff ff       	call   80066c <vcprintf>
  8006fd:	83 c4 10             	add    $0x10,%esp
  800700:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800703:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800706:	c9                   	leave  
  800707:	c3                   	ret    

00800708 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800708:	55                   	push   %ebp
  800709:	89 e5                	mov    %esp,%ebp
  80070b:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80070e:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800715:	8b 45 08             	mov    0x8(%ebp),%eax
  800718:	c1 e0 08             	shl    $0x8,%eax
  80071b:	a3 ac 41 a0 00       	mov    %eax,0xa041ac
	va_start(ap, fmt);
  800720:	8d 45 0c             	lea    0xc(%ebp),%eax
  800723:	83 c0 04             	add    $0x4,%eax
  800726:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800729:	8b 45 0c             	mov    0xc(%ebp),%eax
  80072c:	83 ec 08             	sub    $0x8,%esp
  80072f:	ff 75 f4             	pushl  -0xc(%ebp)
  800732:	50                   	push   %eax
  800733:	e8 34 ff ff ff       	call   80066c <vcprintf>
  800738:	83 c4 10             	add    $0x10,%esp
  80073b:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  80073e:	c7 05 ac 41 a0 00 00 	movl   $0x700,0xa041ac
  800745:	07 00 00 

	return cnt;
  800748:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80074b:	c9                   	leave  
  80074c:	c3                   	ret    

0080074d <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  80074d:	55                   	push   %ebp
  80074e:	89 e5                	mov    %esp,%ebp
  800750:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800753:	e8 b0 16 00 00       	call   801e08 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800758:	8d 45 0c             	lea    0xc(%ebp),%eax
  80075b:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  80075e:	8b 45 08             	mov    0x8(%ebp),%eax
  800761:	83 ec 08             	sub    $0x8,%esp
  800764:	ff 75 f4             	pushl  -0xc(%ebp)
  800767:	50                   	push   %eax
  800768:	e8 ff fe ff ff       	call   80066c <vcprintf>
  80076d:	83 c4 10             	add    $0x10,%esp
  800770:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800773:	e8 aa 16 00 00       	call   801e22 <sys_unlock_cons>
	return cnt;
  800778:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80077b:	c9                   	leave  
  80077c:	c3                   	ret    

0080077d <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  80077d:	55                   	push   %ebp
  80077e:	89 e5                	mov    %esp,%ebp
  800780:	53                   	push   %ebx
  800781:	83 ec 14             	sub    $0x14,%esp
  800784:	8b 45 10             	mov    0x10(%ebp),%eax
  800787:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80078a:	8b 45 14             	mov    0x14(%ebp),%eax
  80078d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800790:	8b 45 18             	mov    0x18(%ebp),%eax
  800793:	ba 00 00 00 00       	mov    $0x0,%edx
  800798:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80079b:	77 55                	ja     8007f2 <printnum+0x75>
  80079d:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8007a0:	72 05                	jb     8007a7 <printnum+0x2a>
  8007a2:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8007a5:	77 4b                	ja     8007f2 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  8007a7:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8007aa:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8007ad:	8b 45 18             	mov    0x18(%ebp),%eax
  8007b0:	ba 00 00 00 00       	mov    $0x0,%edx
  8007b5:	52                   	push   %edx
  8007b6:	50                   	push   %eax
  8007b7:	ff 75 f4             	pushl  -0xc(%ebp)
  8007ba:	ff 75 f0             	pushl  -0x10(%ebp)
  8007bd:	e8 f6 22 00 00       	call   802ab8 <__udivdi3>
  8007c2:	83 c4 10             	add    $0x10,%esp
  8007c5:	83 ec 04             	sub    $0x4,%esp
  8007c8:	ff 75 20             	pushl  0x20(%ebp)
  8007cb:	53                   	push   %ebx
  8007cc:	ff 75 18             	pushl  0x18(%ebp)
  8007cf:	52                   	push   %edx
  8007d0:	50                   	push   %eax
  8007d1:	ff 75 0c             	pushl  0xc(%ebp)
  8007d4:	ff 75 08             	pushl  0x8(%ebp)
  8007d7:	e8 a1 ff ff ff       	call   80077d <printnum>
  8007dc:	83 c4 20             	add    $0x20,%esp
  8007df:	eb 1a                	jmp    8007fb <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8007e1:	83 ec 08             	sub    $0x8,%esp
  8007e4:	ff 75 0c             	pushl  0xc(%ebp)
  8007e7:	ff 75 20             	pushl  0x20(%ebp)
  8007ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8007ed:	ff d0                	call   *%eax
  8007ef:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  8007f2:	ff 4d 1c             	decl   0x1c(%ebp)
  8007f5:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  8007f9:	7f e6                	jg     8007e1 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8007fb:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8007fe:	bb 00 00 00 00       	mov    $0x0,%ebx
  800803:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800806:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800809:	53                   	push   %ebx
  80080a:	51                   	push   %ecx
  80080b:	52                   	push   %edx
  80080c:	50                   	push   %eax
  80080d:	e8 b6 23 00 00       	call   802bc8 <__umoddi3>
  800812:	83 c4 10             	add    $0x10,%esp
  800815:	05 b4 32 80 00       	add    $0x8032b4,%eax
  80081a:	8a 00                	mov    (%eax),%al
  80081c:	0f be c0             	movsbl %al,%eax
  80081f:	83 ec 08             	sub    $0x8,%esp
  800822:	ff 75 0c             	pushl  0xc(%ebp)
  800825:	50                   	push   %eax
  800826:	8b 45 08             	mov    0x8(%ebp),%eax
  800829:	ff d0                	call   *%eax
  80082b:	83 c4 10             	add    $0x10,%esp
}
  80082e:	90                   	nop
  80082f:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800832:	c9                   	leave  
  800833:	c3                   	ret    

00800834 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800834:	55                   	push   %ebp
  800835:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800837:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80083b:	7e 1c                	jle    800859 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  80083d:	8b 45 08             	mov    0x8(%ebp),%eax
  800840:	8b 00                	mov    (%eax),%eax
  800842:	8d 50 08             	lea    0x8(%eax),%edx
  800845:	8b 45 08             	mov    0x8(%ebp),%eax
  800848:	89 10                	mov    %edx,(%eax)
  80084a:	8b 45 08             	mov    0x8(%ebp),%eax
  80084d:	8b 00                	mov    (%eax),%eax
  80084f:	83 e8 08             	sub    $0x8,%eax
  800852:	8b 50 04             	mov    0x4(%eax),%edx
  800855:	8b 00                	mov    (%eax),%eax
  800857:	eb 40                	jmp    800899 <getuint+0x65>
	else if (lflag)
  800859:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80085d:	74 1e                	je     80087d <getuint+0x49>
		return va_arg(*ap, unsigned long);
  80085f:	8b 45 08             	mov    0x8(%ebp),%eax
  800862:	8b 00                	mov    (%eax),%eax
  800864:	8d 50 04             	lea    0x4(%eax),%edx
  800867:	8b 45 08             	mov    0x8(%ebp),%eax
  80086a:	89 10                	mov    %edx,(%eax)
  80086c:	8b 45 08             	mov    0x8(%ebp),%eax
  80086f:	8b 00                	mov    (%eax),%eax
  800871:	83 e8 04             	sub    $0x4,%eax
  800874:	8b 00                	mov    (%eax),%eax
  800876:	ba 00 00 00 00       	mov    $0x0,%edx
  80087b:	eb 1c                	jmp    800899 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  80087d:	8b 45 08             	mov    0x8(%ebp),%eax
  800880:	8b 00                	mov    (%eax),%eax
  800882:	8d 50 04             	lea    0x4(%eax),%edx
  800885:	8b 45 08             	mov    0x8(%ebp),%eax
  800888:	89 10                	mov    %edx,(%eax)
  80088a:	8b 45 08             	mov    0x8(%ebp),%eax
  80088d:	8b 00                	mov    (%eax),%eax
  80088f:	83 e8 04             	sub    $0x4,%eax
  800892:	8b 00                	mov    (%eax),%eax
  800894:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800899:	5d                   	pop    %ebp
  80089a:	c3                   	ret    

0080089b <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  80089b:	55                   	push   %ebp
  80089c:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80089e:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8008a2:	7e 1c                	jle    8008c0 <getint+0x25>
		return va_arg(*ap, long long);
  8008a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8008a7:	8b 00                	mov    (%eax),%eax
  8008a9:	8d 50 08             	lea    0x8(%eax),%edx
  8008ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8008af:	89 10                	mov    %edx,(%eax)
  8008b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8008b4:	8b 00                	mov    (%eax),%eax
  8008b6:	83 e8 08             	sub    $0x8,%eax
  8008b9:	8b 50 04             	mov    0x4(%eax),%edx
  8008bc:	8b 00                	mov    (%eax),%eax
  8008be:	eb 38                	jmp    8008f8 <getint+0x5d>
	else if (lflag)
  8008c0:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8008c4:	74 1a                	je     8008e0 <getint+0x45>
		return va_arg(*ap, long);
  8008c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8008c9:	8b 00                	mov    (%eax),%eax
  8008cb:	8d 50 04             	lea    0x4(%eax),%edx
  8008ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8008d1:	89 10                	mov    %edx,(%eax)
  8008d3:	8b 45 08             	mov    0x8(%ebp),%eax
  8008d6:	8b 00                	mov    (%eax),%eax
  8008d8:	83 e8 04             	sub    $0x4,%eax
  8008db:	8b 00                	mov    (%eax),%eax
  8008dd:	99                   	cltd   
  8008de:	eb 18                	jmp    8008f8 <getint+0x5d>
	else
		return va_arg(*ap, int);
  8008e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8008e3:	8b 00                	mov    (%eax),%eax
  8008e5:	8d 50 04             	lea    0x4(%eax),%edx
  8008e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8008eb:	89 10                	mov    %edx,(%eax)
  8008ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8008f0:	8b 00                	mov    (%eax),%eax
  8008f2:	83 e8 04             	sub    $0x4,%eax
  8008f5:	8b 00                	mov    (%eax),%eax
  8008f7:	99                   	cltd   
}
  8008f8:	5d                   	pop    %ebp
  8008f9:	c3                   	ret    

008008fa <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8008fa:	55                   	push   %ebp
  8008fb:	89 e5                	mov    %esp,%ebp
  8008fd:	56                   	push   %esi
  8008fe:	53                   	push   %ebx
  8008ff:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800902:	eb 17                	jmp    80091b <vprintfmt+0x21>
			if (ch == '\0')
  800904:	85 db                	test   %ebx,%ebx
  800906:	0f 84 c1 03 00 00    	je     800ccd <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  80090c:	83 ec 08             	sub    $0x8,%esp
  80090f:	ff 75 0c             	pushl  0xc(%ebp)
  800912:	53                   	push   %ebx
  800913:	8b 45 08             	mov    0x8(%ebp),%eax
  800916:	ff d0                	call   *%eax
  800918:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  80091b:	8b 45 10             	mov    0x10(%ebp),%eax
  80091e:	8d 50 01             	lea    0x1(%eax),%edx
  800921:	89 55 10             	mov    %edx,0x10(%ebp)
  800924:	8a 00                	mov    (%eax),%al
  800926:	0f b6 d8             	movzbl %al,%ebx
  800929:	83 fb 25             	cmp    $0x25,%ebx
  80092c:	75 d6                	jne    800904 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  80092e:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800932:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800939:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800940:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800947:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  80094e:	8b 45 10             	mov    0x10(%ebp),%eax
  800951:	8d 50 01             	lea    0x1(%eax),%edx
  800954:	89 55 10             	mov    %edx,0x10(%ebp)
  800957:	8a 00                	mov    (%eax),%al
  800959:	0f b6 d8             	movzbl %al,%ebx
  80095c:	8d 43 dd             	lea    -0x23(%ebx),%eax
  80095f:	83 f8 5b             	cmp    $0x5b,%eax
  800962:	0f 87 3d 03 00 00    	ja     800ca5 <vprintfmt+0x3ab>
  800968:	8b 04 85 d8 32 80 00 	mov    0x8032d8(,%eax,4),%eax
  80096f:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800971:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800975:	eb d7                	jmp    80094e <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800977:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  80097b:	eb d1                	jmp    80094e <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80097d:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800984:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800987:	89 d0                	mov    %edx,%eax
  800989:	c1 e0 02             	shl    $0x2,%eax
  80098c:	01 d0                	add    %edx,%eax
  80098e:	01 c0                	add    %eax,%eax
  800990:	01 d8                	add    %ebx,%eax
  800992:	83 e8 30             	sub    $0x30,%eax
  800995:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800998:	8b 45 10             	mov    0x10(%ebp),%eax
  80099b:	8a 00                	mov    (%eax),%al
  80099d:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  8009a0:	83 fb 2f             	cmp    $0x2f,%ebx
  8009a3:	7e 3e                	jle    8009e3 <vprintfmt+0xe9>
  8009a5:	83 fb 39             	cmp    $0x39,%ebx
  8009a8:	7f 39                	jg     8009e3 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8009aa:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  8009ad:	eb d5                	jmp    800984 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  8009af:	8b 45 14             	mov    0x14(%ebp),%eax
  8009b2:	83 c0 04             	add    $0x4,%eax
  8009b5:	89 45 14             	mov    %eax,0x14(%ebp)
  8009b8:	8b 45 14             	mov    0x14(%ebp),%eax
  8009bb:	83 e8 04             	sub    $0x4,%eax
  8009be:	8b 00                	mov    (%eax),%eax
  8009c0:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  8009c3:	eb 1f                	jmp    8009e4 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  8009c5:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8009c9:	79 83                	jns    80094e <vprintfmt+0x54>
				width = 0;
  8009cb:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  8009d2:	e9 77 ff ff ff       	jmp    80094e <vprintfmt+0x54>

		case '#':
			altflag = 1;
  8009d7:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  8009de:	e9 6b ff ff ff       	jmp    80094e <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  8009e3:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  8009e4:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8009e8:	0f 89 60 ff ff ff    	jns    80094e <vprintfmt+0x54>
				width = precision, precision = -1;
  8009ee:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8009f1:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8009f4:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  8009fb:	e9 4e ff ff ff       	jmp    80094e <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800a00:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800a03:	e9 46 ff ff ff       	jmp    80094e <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800a08:	8b 45 14             	mov    0x14(%ebp),%eax
  800a0b:	83 c0 04             	add    $0x4,%eax
  800a0e:	89 45 14             	mov    %eax,0x14(%ebp)
  800a11:	8b 45 14             	mov    0x14(%ebp),%eax
  800a14:	83 e8 04             	sub    $0x4,%eax
  800a17:	8b 00                	mov    (%eax),%eax
  800a19:	83 ec 08             	sub    $0x8,%esp
  800a1c:	ff 75 0c             	pushl  0xc(%ebp)
  800a1f:	50                   	push   %eax
  800a20:	8b 45 08             	mov    0x8(%ebp),%eax
  800a23:	ff d0                	call   *%eax
  800a25:	83 c4 10             	add    $0x10,%esp
			break;
  800a28:	e9 9b 02 00 00       	jmp    800cc8 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800a2d:	8b 45 14             	mov    0x14(%ebp),%eax
  800a30:	83 c0 04             	add    $0x4,%eax
  800a33:	89 45 14             	mov    %eax,0x14(%ebp)
  800a36:	8b 45 14             	mov    0x14(%ebp),%eax
  800a39:	83 e8 04             	sub    $0x4,%eax
  800a3c:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800a3e:	85 db                	test   %ebx,%ebx
  800a40:	79 02                	jns    800a44 <vprintfmt+0x14a>
				err = -err;
  800a42:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800a44:	83 fb 64             	cmp    $0x64,%ebx
  800a47:	7f 0b                	jg     800a54 <vprintfmt+0x15a>
  800a49:	8b 34 9d 20 31 80 00 	mov    0x803120(,%ebx,4),%esi
  800a50:	85 f6                	test   %esi,%esi
  800a52:	75 19                	jne    800a6d <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800a54:	53                   	push   %ebx
  800a55:	68 c5 32 80 00       	push   $0x8032c5
  800a5a:	ff 75 0c             	pushl  0xc(%ebp)
  800a5d:	ff 75 08             	pushl  0x8(%ebp)
  800a60:	e8 70 02 00 00       	call   800cd5 <printfmt>
  800a65:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800a68:	e9 5b 02 00 00       	jmp    800cc8 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800a6d:	56                   	push   %esi
  800a6e:	68 ce 32 80 00       	push   $0x8032ce
  800a73:	ff 75 0c             	pushl  0xc(%ebp)
  800a76:	ff 75 08             	pushl  0x8(%ebp)
  800a79:	e8 57 02 00 00       	call   800cd5 <printfmt>
  800a7e:	83 c4 10             	add    $0x10,%esp
			break;
  800a81:	e9 42 02 00 00       	jmp    800cc8 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800a86:	8b 45 14             	mov    0x14(%ebp),%eax
  800a89:	83 c0 04             	add    $0x4,%eax
  800a8c:	89 45 14             	mov    %eax,0x14(%ebp)
  800a8f:	8b 45 14             	mov    0x14(%ebp),%eax
  800a92:	83 e8 04             	sub    $0x4,%eax
  800a95:	8b 30                	mov    (%eax),%esi
  800a97:	85 f6                	test   %esi,%esi
  800a99:	75 05                	jne    800aa0 <vprintfmt+0x1a6>
				p = "(null)";
  800a9b:	be d1 32 80 00       	mov    $0x8032d1,%esi
			if (width > 0 && padc != '-')
  800aa0:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800aa4:	7e 6d                	jle    800b13 <vprintfmt+0x219>
  800aa6:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800aaa:	74 67                	je     800b13 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800aac:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800aaf:	83 ec 08             	sub    $0x8,%esp
  800ab2:	50                   	push   %eax
  800ab3:	56                   	push   %esi
  800ab4:	e8 1e 03 00 00       	call   800dd7 <strnlen>
  800ab9:	83 c4 10             	add    $0x10,%esp
  800abc:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800abf:	eb 16                	jmp    800ad7 <vprintfmt+0x1dd>
					putch(padc, putdat);
  800ac1:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800ac5:	83 ec 08             	sub    $0x8,%esp
  800ac8:	ff 75 0c             	pushl  0xc(%ebp)
  800acb:	50                   	push   %eax
  800acc:	8b 45 08             	mov    0x8(%ebp),%eax
  800acf:	ff d0                	call   *%eax
  800ad1:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800ad4:	ff 4d e4             	decl   -0x1c(%ebp)
  800ad7:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800adb:	7f e4                	jg     800ac1 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800add:	eb 34                	jmp    800b13 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800adf:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800ae3:	74 1c                	je     800b01 <vprintfmt+0x207>
  800ae5:	83 fb 1f             	cmp    $0x1f,%ebx
  800ae8:	7e 05                	jle    800aef <vprintfmt+0x1f5>
  800aea:	83 fb 7e             	cmp    $0x7e,%ebx
  800aed:	7e 12                	jle    800b01 <vprintfmt+0x207>
					putch('?', putdat);
  800aef:	83 ec 08             	sub    $0x8,%esp
  800af2:	ff 75 0c             	pushl  0xc(%ebp)
  800af5:	6a 3f                	push   $0x3f
  800af7:	8b 45 08             	mov    0x8(%ebp),%eax
  800afa:	ff d0                	call   *%eax
  800afc:	83 c4 10             	add    $0x10,%esp
  800aff:	eb 0f                	jmp    800b10 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800b01:	83 ec 08             	sub    $0x8,%esp
  800b04:	ff 75 0c             	pushl  0xc(%ebp)
  800b07:	53                   	push   %ebx
  800b08:	8b 45 08             	mov    0x8(%ebp),%eax
  800b0b:	ff d0                	call   *%eax
  800b0d:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800b10:	ff 4d e4             	decl   -0x1c(%ebp)
  800b13:	89 f0                	mov    %esi,%eax
  800b15:	8d 70 01             	lea    0x1(%eax),%esi
  800b18:	8a 00                	mov    (%eax),%al
  800b1a:	0f be d8             	movsbl %al,%ebx
  800b1d:	85 db                	test   %ebx,%ebx
  800b1f:	74 24                	je     800b45 <vprintfmt+0x24b>
  800b21:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800b25:	78 b8                	js     800adf <vprintfmt+0x1e5>
  800b27:	ff 4d e0             	decl   -0x20(%ebp)
  800b2a:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800b2e:	79 af                	jns    800adf <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800b30:	eb 13                	jmp    800b45 <vprintfmt+0x24b>
				putch(' ', putdat);
  800b32:	83 ec 08             	sub    $0x8,%esp
  800b35:	ff 75 0c             	pushl  0xc(%ebp)
  800b38:	6a 20                	push   $0x20
  800b3a:	8b 45 08             	mov    0x8(%ebp),%eax
  800b3d:	ff d0                	call   *%eax
  800b3f:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800b42:	ff 4d e4             	decl   -0x1c(%ebp)
  800b45:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800b49:	7f e7                	jg     800b32 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800b4b:	e9 78 01 00 00       	jmp    800cc8 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800b50:	83 ec 08             	sub    $0x8,%esp
  800b53:	ff 75 e8             	pushl  -0x18(%ebp)
  800b56:	8d 45 14             	lea    0x14(%ebp),%eax
  800b59:	50                   	push   %eax
  800b5a:	e8 3c fd ff ff       	call   80089b <getint>
  800b5f:	83 c4 10             	add    $0x10,%esp
  800b62:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b65:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800b68:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b6b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800b6e:	85 d2                	test   %edx,%edx
  800b70:	79 23                	jns    800b95 <vprintfmt+0x29b>
				putch('-', putdat);
  800b72:	83 ec 08             	sub    $0x8,%esp
  800b75:	ff 75 0c             	pushl  0xc(%ebp)
  800b78:	6a 2d                	push   $0x2d
  800b7a:	8b 45 08             	mov    0x8(%ebp),%eax
  800b7d:	ff d0                	call   *%eax
  800b7f:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800b82:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b85:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800b88:	f7 d8                	neg    %eax
  800b8a:	83 d2 00             	adc    $0x0,%edx
  800b8d:	f7 da                	neg    %edx
  800b8f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b92:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800b95:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800b9c:	e9 bc 00 00 00       	jmp    800c5d <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800ba1:	83 ec 08             	sub    $0x8,%esp
  800ba4:	ff 75 e8             	pushl  -0x18(%ebp)
  800ba7:	8d 45 14             	lea    0x14(%ebp),%eax
  800baa:	50                   	push   %eax
  800bab:	e8 84 fc ff ff       	call   800834 <getuint>
  800bb0:	83 c4 10             	add    $0x10,%esp
  800bb3:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800bb6:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800bb9:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800bc0:	e9 98 00 00 00       	jmp    800c5d <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800bc5:	83 ec 08             	sub    $0x8,%esp
  800bc8:	ff 75 0c             	pushl  0xc(%ebp)
  800bcb:	6a 58                	push   $0x58
  800bcd:	8b 45 08             	mov    0x8(%ebp),%eax
  800bd0:	ff d0                	call   *%eax
  800bd2:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800bd5:	83 ec 08             	sub    $0x8,%esp
  800bd8:	ff 75 0c             	pushl  0xc(%ebp)
  800bdb:	6a 58                	push   $0x58
  800bdd:	8b 45 08             	mov    0x8(%ebp),%eax
  800be0:	ff d0                	call   *%eax
  800be2:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800be5:	83 ec 08             	sub    $0x8,%esp
  800be8:	ff 75 0c             	pushl  0xc(%ebp)
  800beb:	6a 58                	push   $0x58
  800bed:	8b 45 08             	mov    0x8(%ebp),%eax
  800bf0:	ff d0                	call   *%eax
  800bf2:	83 c4 10             	add    $0x10,%esp
			break;
  800bf5:	e9 ce 00 00 00       	jmp    800cc8 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800bfa:	83 ec 08             	sub    $0x8,%esp
  800bfd:	ff 75 0c             	pushl  0xc(%ebp)
  800c00:	6a 30                	push   $0x30
  800c02:	8b 45 08             	mov    0x8(%ebp),%eax
  800c05:	ff d0                	call   *%eax
  800c07:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800c0a:	83 ec 08             	sub    $0x8,%esp
  800c0d:	ff 75 0c             	pushl  0xc(%ebp)
  800c10:	6a 78                	push   $0x78
  800c12:	8b 45 08             	mov    0x8(%ebp),%eax
  800c15:	ff d0                	call   *%eax
  800c17:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800c1a:	8b 45 14             	mov    0x14(%ebp),%eax
  800c1d:	83 c0 04             	add    $0x4,%eax
  800c20:	89 45 14             	mov    %eax,0x14(%ebp)
  800c23:	8b 45 14             	mov    0x14(%ebp),%eax
  800c26:	83 e8 04             	sub    $0x4,%eax
  800c29:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800c2b:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c2e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800c35:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800c3c:	eb 1f                	jmp    800c5d <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800c3e:	83 ec 08             	sub    $0x8,%esp
  800c41:	ff 75 e8             	pushl  -0x18(%ebp)
  800c44:	8d 45 14             	lea    0x14(%ebp),%eax
  800c47:	50                   	push   %eax
  800c48:	e8 e7 fb ff ff       	call   800834 <getuint>
  800c4d:	83 c4 10             	add    $0x10,%esp
  800c50:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c53:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800c56:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800c5d:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800c61:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800c64:	83 ec 04             	sub    $0x4,%esp
  800c67:	52                   	push   %edx
  800c68:	ff 75 e4             	pushl  -0x1c(%ebp)
  800c6b:	50                   	push   %eax
  800c6c:	ff 75 f4             	pushl  -0xc(%ebp)
  800c6f:	ff 75 f0             	pushl  -0x10(%ebp)
  800c72:	ff 75 0c             	pushl  0xc(%ebp)
  800c75:	ff 75 08             	pushl  0x8(%ebp)
  800c78:	e8 00 fb ff ff       	call   80077d <printnum>
  800c7d:	83 c4 20             	add    $0x20,%esp
			break;
  800c80:	eb 46                	jmp    800cc8 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800c82:	83 ec 08             	sub    $0x8,%esp
  800c85:	ff 75 0c             	pushl  0xc(%ebp)
  800c88:	53                   	push   %ebx
  800c89:	8b 45 08             	mov    0x8(%ebp),%eax
  800c8c:	ff d0                	call   *%eax
  800c8e:	83 c4 10             	add    $0x10,%esp
			break;
  800c91:	eb 35                	jmp    800cc8 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800c93:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
			break;
  800c9a:	eb 2c                	jmp    800cc8 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800c9c:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
			break;
  800ca3:	eb 23                	jmp    800cc8 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800ca5:	83 ec 08             	sub    $0x8,%esp
  800ca8:	ff 75 0c             	pushl  0xc(%ebp)
  800cab:	6a 25                	push   $0x25
  800cad:	8b 45 08             	mov    0x8(%ebp),%eax
  800cb0:	ff d0                	call   *%eax
  800cb2:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800cb5:	ff 4d 10             	decl   0x10(%ebp)
  800cb8:	eb 03                	jmp    800cbd <vprintfmt+0x3c3>
  800cba:	ff 4d 10             	decl   0x10(%ebp)
  800cbd:	8b 45 10             	mov    0x10(%ebp),%eax
  800cc0:	48                   	dec    %eax
  800cc1:	8a 00                	mov    (%eax),%al
  800cc3:	3c 25                	cmp    $0x25,%al
  800cc5:	75 f3                	jne    800cba <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800cc7:	90                   	nop
		}
	}
  800cc8:	e9 35 fc ff ff       	jmp    800902 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800ccd:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800cce:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800cd1:	5b                   	pop    %ebx
  800cd2:	5e                   	pop    %esi
  800cd3:	5d                   	pop    %ebp
  800cd4:	c3                   	ret    

00800cd5 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800cd5:	55                   	push   %ebp
  800cd6:	89 e5                	mov    %esp,%ebp
  800cd8:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800cdb:	8d 45 10             	lea    0x10(%ebp),%eax
  800cde:	83 c0 04             	add    $0x4,%eax
  800ce1:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800ce4:	8b 45 10             	mov    0x10(%ebp),%eax
  800ce7:	ff 75 f4             	pushl  -0xc(%ebp)
  800cea:	50                   	push   %eax
  800ceb:	ff 75 0c             	pushl  0xc(%ebp)
  800cee:	ff 75 08             	pushl  0x8(%ebp)
  800cf1:	e8 04 fc ff ff       	call   8008fa <vprintfmt>
  800cf6:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800cf9:	90                   	nop
  800cfa:	c9                   	leave  
  800cfb:	c3                   	ret    

00800cfc <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800cfc:	55                   	push   %ebp
  800cfd:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800cff:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d02:	8b 40 08             	mov    0x8(%eax),%eax
  800d05:	8d 50 01             	lea    0x1(%eax),%edx
  800d08:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d0b:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800d0e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d11:	8b 10                	mov    (%eax),%edx
  800d13:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d16:	8b 40 04             	mov    0x4(%eax),%eax
  800d19:	39 c2                	cmp    %eax,%edx
  800d1b:	73 12                	jae    800d2f <sprintputch+0x33>
		*b->buf++ = ch;
  800d1d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d20:	8b 00                	mov    (%eax),%eax
  800d22:	8d 48 01             	lea    0x1(%eax),%ecx
  800d25:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d28:	89 0a                	mov    %ecx,(%edx)
  800d2a:	8b 55 08             	mov    0x8(%ebp),%edx
  800d2d:	88 10                	mov    %dl,(%eax)
}
  800d2f:	90                   	nop
  800d30:	5d                   	pop    %ebp
  800d31:	c3                   	ret    

00800d32 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800d32:	55                   	push   %ebp
  800d33:	89 e5                	mov    %esp,%ebp
  800d35:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800d38:	8b 45 08             	mov    0x8(%ebp),%eax
  800d3b:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800d3e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d41:	8d 50 ff             	lea    -0x1(%eax),%edx
  800d44:	8b 45 08             	mov    0x8(%ebp),%eax
  800d47:	01 d0                	add    %edx,%eax
  800d49:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d4c:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800d53:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800d57:	74 06                	je     800d5f <vsnprintf+0x2d>
  800d59:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800d5d:	7f 07                	jg     800d66 <vsnprintf+0x34>
		return -E_INVAL;
  800d5f:	b8 03 00 00 00       	mov    $0x3,%eax
  800d64:	eb 20                	jmp    800d86 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800d66:	ff 75 14             	pushl  0x14(%ebp)
  800d69:	ff 75 10             	pushl  0x10(%ebp)
  800d6c:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800d6f:	50                   	push   %eax
  800d70:	68 fc 0c 80 00       	push   $0x800cfc
  800d75:	e8 80 fb ff ff       	call   8008fa <vprintfmt>
  800d7a:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800d7d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800d80:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800d83:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800d86:	c9                   	leave  
  800d87:	c3                   	ret    

00800d88 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800d88:	55                   	push   %ebp
  800d89:	89 e5                	mov    %esp,%ebp
  800d8b:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800d8e:	8d 45 10             	lea    0x10(%ebp),%eax
  800d91:	83 c0 04             	add    $0x4,%eax
  800d94:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800d97:	8b 45 10             	mov    0x10(%ebp),%eax
  800d9a:	ff 75 f4             	pushl  -0xc(%ebp)
  800d9d:	50                   	push   %eax
  800d9e:	ff 75 0c             	pushl  0xc(%ebp)
  800da1:	ff 75 08             	pushl  0x8(%ebp)
  800da4:	e8 89 ff ff ff       	call   800d32 <vsnprintf>
  800da9:	83 c4 10             	add    $0x10,%esp
  800dac:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800daf:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800db2:	c9                   	leave  
  800db3:	c3                   	ret    

00800db4 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800db4:	55                   	push   %ebp
  800db5:	89 e5                	mov    %esp,%ebp
  800db7:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800dba:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800dc1:	eb 06                	jmp    800dc9 <strlen+0x15>
		n++;
  800dc3:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800dc6:	ff 45 08             	incl   0x8(%ebp)
  800dc9:	8b 45 08             	mov    0x8(%ebp),%eax
  800dcc:	8a 00                	mov    (%eax),%al
  800dce:	84 c0                	test   %al,%al
  800dd0:	75 f1                	jne    800dc3 <strlen+0xf>
		n++;
	return n;
  800dd2:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800dd5:	c9                   	leave  
  800dd6:	c3                   	ret    

00800dd7 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800dd7:	55                   	push   %ebp
  800dd8:	89 e5                	mov    %esp,%ebp
  800dda:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800ddd:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800de4:	eb 09                	jmp    800def <strnlen+0x18>
		n++;
  800de6:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800de9:	ff 45 08             	incl   0x8(%ebp)
  800dec:	ff 4d 0c             	decl   0xc(%ebp)
  800def:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800df3:	74 09                	je     800dfe <strnlen+0x27>
  800df5:	8b 45 08             	mov    0x8(%ebp),%eax
  800df8:	8a 00                	mov    (%eax),%al
  800dfa:	84 c0                	test   %al,%al
  800dfc:	75 e8                	jne    800de6 <strnlen+0xf>
		n++;
	return n;
  800dfe:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800e01:	c9                   	leave  
  800e02:	c3                   	ret    

00800e03 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800e03:	55                   	push   %ebp
  800e04:	89 e5                	mov    %esp,%ebp
  800e06:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800e09:	8b 45 08             	mov    0x8(%ebp),%eax
  800e0c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800e0f:	90                   	nop
  800e10:	8b 45 08             	mov    0x8(%ebp),%eax
  800e13:	8d 50 01             	lea    0x1(%eax),%edx
  800e16:	89 55 08             	mov    %edx,0x8(%ebp)
  800e19:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e1c:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e1f:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800e22:	8a 12                	mov    (%edx),%dl
  800e24:	88 10                	mov    %dl,(%eax)
  800e26:	8a 00                	mov    (%eax),%al
  800e28:	84 c0                	test   %al,%al
  800e2a:	75 e4                	jne    800e10 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800e2c:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800e2f:	c9                   	leave  
  800e30:	c3                   	ret    

00800e31 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800e31:	55                   	push   %ebp
  800e32:	89 e5                	mov    %esp,%ebp
  800e34:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800e37:	8b 45 08             	mov    0x8(%ebp),%eax
  800e3a:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800e3d:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800e44:	eb 1f                	jmp    800e65 <strncpy+0x34>
		*dst++ = *src;
  800e46:	8b 45 08             	mov    0x8(%ebp),%eax
  800e49:	8d 50 01             	lea    0x1(%eax),%edx
  800e4c:	89 55 08             	mov    %edx,0x8(%ebp)
  800e4f:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e52:	8a 12                	mov    (%edx),%dl
  800e54:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800e56:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e59:	8a 00                	mov    (%eax),%al
  800e5b:	84 c0                	test   %al,%al
  800e5d:	74 03                	je     800e62 <strncpy+0x31>
			src++;
  800e5f:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800e62:	ff 45 fc             	incl   -0x4(%ebp)
  800e65:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e68:	3b 45 10             	cmp    0x10(%ebp),%eax
  800e6b:	72 d9                	jb     800e46 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800e6d:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800e70:	c9                   	leave  
  800e71:	c3                   	ret    

00800e72 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800e72:	55                   	push   %ebp
  800e73:	89 e5                	mov    %esp,%ebp
  800e75:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800e78:	8b 45 08             	mov    0x8(%ebp),%eax
  800e7b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800e7e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e82:	74 30                	je     800eb4 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800e84:	eb 16                	jmp    800e9c <strlcpy+0x2a>
			*dst++ = *src++;
  800e86:	8b 45 08             	mov    0x8(%ebp),%eax
  800e89:	8d 50 01             	lea    0x1(%eax),%edx
  800e8c:	89 55 08             	mov    %edx,0x8(%ebp)
  800e8f:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e92:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e95:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800e98:	8a 12                	mov    (%edx),%dl
  800e9a:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800e9c:	ff 4d 10             	decl   0x10(%ebp)
  800e9f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ea3:	74 09                	je     800eae <strlcpy+0x3c>
  800ea5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ea8:	8a 00                	mov    (%eax),%al
  800eaa:	84 c0                	test   %al,%al
  800eac:	75 d8                	jne    800e86 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800eae:	8b 45 08             	mov    0x8(%ebp),%eax
  800eb1:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800eb4:	8b 55 08             	mov    0x8(%ebp),%edx
  800eb7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800eba:	29 c2                	sub    %eax,%edx
  800ebc:	89 d0                	mov    %edx,%eax
}
  800ebe:	c9                   	leave  
  800ebf:	c3                   	ret    

00800ec0 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800ec0:	55                   	push   %ebp
  800ec1:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800ec3:	eb 06                	jmp    800ecb <strcmp+0xb>
		p++, q++;
  800ec5:	ff 45 08             	incl   0x8(%ebp)
  800ec8:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800ecb:	8b 45 08             	mov    0x8(%ebp),%eax
  800ece:	8a 00                	mov    (%eax),%al
  800ed0:	84 c0                	test   %al,%al
  800ed2:	74 0e                	je     800ee2 <strcmp+0x22>
  800ed4:	8b 45 08             	mov    0x8(%ebp),%eax
  800ed7:	8a 10                	mov    (%eax),%dl
  800ed9:	8b 45 0c             	mov    0xc(%ebp),%eax
  800edc:	8a 00                	mov    (%eax),%al
  800ede:	38 c2                	cmp    %al,%dl
  800ee0:	74 e3                	je     800ec5 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800ee2:	8b 45 08             	mov    0x8(%ebp),%eax
  800ee5:	8a 00                	mov    (%eax),%al
  800ee7:	0f b6 d0             	movzbl %al,%edx
  800eea:	8b 45 0c             	mov    0xc(%ebp),%eax
  800eed:	8a 00                	mov    (%eax),%al
  800eef:	0f b6 c0             	movzbl %al,%eax
  800ef2:	29 c2                	sub    %eax,%edx
  800ef4:	89 d0                	mov    %edx,%eax
}
  800ef6:	5d                   	pop    %ebp
  800ef7:	c3                   	ret    

00800ef8 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800ef8:	55                   	push   %ebp
  800ef9:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800efb:	eb 09                	jmp    800f06 <strncmp+0xe>
		n--, p++, q++;
  800efd:	ff 4d 10             	decl   0x10(%ebp)
  800f00:	ff 45 08             	incl   0x8(%ebp)
  800f03:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800f06:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f0a:	74 17                	je     800f23 <strncmp+0x2b>
  800f0c:	8b 45 08             	mov    0x8(%ebp),%eax
  800f0f:	8a 00                	mov    (%eax),%al
  800f11:	84 c0                	test   %al,%al
  800f13:	74 0e                	je     800f23 <strncmp+0x2b>
  800f15:	8b 45 08             	mov    0x8(%ebp),%eax
  800f18:	8a 10                	mov    (%eax),%dl
  800f1a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f1d:	8a 00                	mov    (%eax),%al
  800f1f:	38 c2                	cmp    %al,%dl
  800f21:	74 da                	je     800efd <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800f23:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f27:	75 07                	jne    800f30 <strncmp+0x38>
		return 0;
  800f29:	b8 00 00 00 00       	mov    $0x0,%eax
  800f2e:	eb 14                	jmp    800f44 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800f30:	8b 45 08             	mov    0x8(%ebp),%eax
  800f33:	8a 00                	mov    (%eax),%al
  800f35:	0f b6 d0             	movzbl %al,%edx
  800f38:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f3b:	8a 00                	mov    (%eax),%al
  800f3d:	0f b6 c0             	movzbl %al,%eax
  800f40:	29 c2                	sub    %eax,%edx
  800f42:	89 d0                	mov    %edx,%eax
}
  800f44:	5d                   	pop    %ebp
  800f45:	c3                   	ret    

00800f46 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800f46:	55                   	push   %ebp
  800f47:	89 e5                	mov    %esp,%ebp
  800f49:	83 ec 04             	sub    $0x4,%esp
  800f4c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f4f:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800f52:	eb 12                	jmp    800f66 <strchr+0x20>
		if (*s == c)
  800f54:	8b 45 08             	mov    0x8(%ebp),%eax
  800f57:	8a 00                	mov    (%eax),%al
  800f59:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800f5c:	75 05                	jne    800f63 <strchr+0x1d>
			return (char *) s;
  800f5e:	8b 45 08             	mov    0x8(%ebp),%eax
  800f61:	eb 11                	jmp    800f74 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800f63:	ff 45 08             	incl   0x8(%ebp)
  800f66:	8b 45 08             	mov    0x8(%ebp),%eax
  800f69:	8a 00                	mov    (%eax),%al
  800f6b:	84 c0                	test   %al,%al
  800f6d:	75 e5                	jne    800f54 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800f6f:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800f74:	c9                   	leave  
  800f75:	c3                   	ret    

00800f76 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800f76:	55                   	push   %ebp
  800f77:	89 e5                	mov    %esp,%ebp
  800f79:	83 ec 04             	sub    $0x4,%esp
  800f7c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f7f:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800f82:	eb 0d                	jmp    800f91 <strfind+0x1b>
		if (*s == c)
  800f84:	8b 45 08             	mov    0x8(%ebp),%eax
  800f87:	8a 00                	mov    (%eax),%al
  800f89:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800f8c:	74 0e                	je     800f9c <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800f8e:	ff 45 08             	incl   0x8(%ebp)
  800f91:	8b 45 08             	mov    0x8(%ebp),%eax
  800f94:	8a 00                	mov    (%eax),%al
  800f96:	84 c0                	test   %al,%al
  800f98:	75 ea                	jne    800f84 <strfind+0xe>
  800f9a:	eb 01                	jmp    800f9d <strfind+0x27>
		if (*s == c)
			break;
  800f9c:	90                   	nop
	return (char *) s;
  800f9d:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800fa0:	c9                   	leave  
  800fa1:	c3                   	ret    

00800fa2 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800fa2:	55                   	push   %ebp
  800fa3:	89 e5                	mov    %esp,%ebp
  800fa5:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800fa8:	8b 45 08             	mov    0x8(%ebp),%eax
  800fab:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800fae:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800fb2:	76 63                	jbe    801017 <memset+0x75>
		uint64 data_block = c;
  800fb4:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fb7:	99                   	cltd   
  800fb8:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800fbb:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800fbe:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fc1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fc4:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800fc8:	c1 e0 08             	shl    $0x8,%eax
  800fcb:	09 45 f0             	or     %eax,-0x10(%ebp)
  800fce:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800fd1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fd4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fd7:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800fdb:	c1 e0 10             	shl    $0x10,%eax
  800fde:	09 45 f0             	or     %eax,-0x10(%ebp)
  800fe1:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800fe4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fe7:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fea:	89 c2                	mov    %eax,%edx
  800fec:	b8 00 00 00 00       	mov    $0x0,%eax
  800ff1:	09 45 f0             	or     %eax,-0x10(%ebp)
  800ff4:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800ff7:	eb 18                	jmp    801011 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800ff9:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800ffc:	8d 41 08             	lea    0x8(%ecx),%eax
  800fff:	89 45 fc             	mov    %eax,-0x4(%ebp)
  801002:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801005:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801008:	89 01                	mov    %eax,(%ecx)
  80100a:	89 51 04             	mov    %edx,0x4(%ecx)
  80100d:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  801011:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801015:	77 e2                	ja     800ff9 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  801017:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80101b:	74 23                	je     801040 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  80101d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801020:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  801023:	eb 0e                	jmp    801033 <memset+0x91>
			*p8++ = (uint8)c;
  801025:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801028:	8d 50 01             	lea    0x1(%eax),%edx
  80102b:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80102e:	8b 55 0c             	mov    0xc(%ebp),%edx
  801031:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  801033:	8b 45 10             	mov    0x10(%ebp),%eax
  801036:	8d 50 ff             	lea    -0x1(%eax),%edx
  801039:	89 55 10             	mov    %edx,0x10(%ebp)
  80103c:	85 c0                	test   %eax,%eax
  80103e:	75 e5                	jne    801025 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  801040:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801043:	c9                   	leave  
  801044:	c3                   	ret    

00801045 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  801045:	55                   	push   %ebp
  801046:	89 e5                	mov    %esp,%ebp
  801048:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  80104b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80104e:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  801051:	8b 45 08             	mov    0x8(%ebp),%eax
  801054:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  801057:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80105b:	76 24                	jbe    801081 <memcpy+0x3c>
		while(n >= 8){
  80105d:	eb 1c                	jmp    80107b <memcpy+0x36>
			*d64 = *s64;
  80105f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801062:	8b 50 04             	mov    0x4(%eax),%edx
  801065:	8b 00                	mov    (%eax),%eax
  801067:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80106a:	89 01                	mov    %eax,(%ecx)
  80106c:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  80106f:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  801073:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  801077:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  80107b:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80107f:	77 de                	ja     80105f <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  801081:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801085:	74 31                	je     8010b8 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  801087:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80108a:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  80108d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801090:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  801093:	eb 16                	jmp    8010ab <memcpy+0x66>
			*d8++ = *s8++;
  801095:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801098:	8d 50 01             	lea    0x1(%eax),%edx
  80109b:	89 55 f0             	mov    %edx,-0x10(%ebp)
  80109e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010a1:	8d 4a 01             	lea    0x1(%edx),%ecx
  8010a4:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  8010a7:	8a 12                	mov    (%edx),%dl
  8010a9:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  8010ab:	8b 45 10             	mov    0x10(%ebp),%eax
  8010ae:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010b1:	89 55 10             	mov    %edx,0x10(%ebp)
  8010b4:	85 c0                	test   %eax,%eax
  8010b6:	75 dd                	jne    801095 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  8010b8:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8010bb:	c9                   	leave  
  8010bc:	c3                   	ret    

008010bd <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  8010bd:	55                   	push   %ebp
  8010be:	89 e5                	mov    %esp,%ebp
  8010c0:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  8010c3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010c6:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  8010c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8010cc:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  8010cf:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010d2:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8010d5:	73 50                	jae    801127 <memmove+0x6a>
  8010d7:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8010da:	8b 45 10             	mov    0x10(%ebp),%eax
  8010dd:	01 d0                	add    %edx,%eax
  8010df:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8010e2:	76 43                	jbe    801127 <memmove+0x6a>
		s += n;
  8010e4:	8b 45 10             	mov    0x10(%ebp),%eax
  8010e7:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  8010ea:	8b 45 10             	mov    0x10(%ebp),%eax
  8010ed:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  8010f0:	eb 10                	jmp    801102 <memmove+0x45>
			*--d = *--s;
  8010f2:	ff 4d f8             	decl   -0x8(%ebp)
  8010f5:	ff 4d fc             	decl   -0x4(%ebp)
  8010f8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010fb:	8a 10                	mov    (%eax),%dl
  8010fd:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801100:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  801102:	8b 45 10             	mov    0x10(%ebp),%eax
  801105:	8d 50 ff             	lea    -0x1(%eax),%edx
  801108:	89 55 10             	mov    %edx,0x10(%ebp)
  80110b:	85 c0                	test   %eax,%eax
  80110d:	75 e3                	jne    8010f2 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  80110f:	eb 23                	jmp    801134 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  801111:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801114:	8d 50 01             	lea    0x1(%eax),%edx
  801117:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80111a:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80111d:	8d 4a 01             	lea    0x1(%edx),%ecx
  801120:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  801123:	8a 12                	mov    (%edx),%dl
  801125:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  801127:	8b 45 10             	mov    0x10(%ebp),%eax
  80112a:	8d 50 ff             	lea    -0x1(%eax),%edx
  80112d:	89 55 10             	mov    %edx,0x10(%ebp)
  801130:	85 c0                	test   %eax,%eax
  801132:	75 dd                	jne    801111 <memmove+0x54>
			*d++ = *s++;

	return dst;
  801134:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801137:	c9                   	leave  
  801138:	c3                   	ret    

00801139 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801139:	55                   	push   %ebp
  80113a:	89 e5                	mov    %esp,%ebp
  80113c:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  80113f:	8b 45 08             	mov    0x8(%ebp),%eax
  801142:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  801145:	8b 45 0c             	mov    0xc(%ebp),%eax
  801148:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  80114b:	eb 2a                	jmp    801177 <memcmp+0x3e>
		if (*s1 != *s2)
  80114d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801150:	8a 10                	mov    (%eax),%dl
  801152:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801155:	8a 00                	mov    (%eax),%al
  801157:	38 c2                	cmp    %al,%dl
  801159:	74 16                	je     801171 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  80115b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80115e:	8a 00                	mov    (%eax),%al
  801160:	0f b6 d0             	movzbl %al,%edx
  801163:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801166:	8a 00                	mov    (%eax),%al
  801168:	0f b6 c0             	movzbl %al,%eax
  80116b:	29 c2                	sub    %eax,%edx
  80116d:	89 d0                	mov    %edx,%eax
  80116f:	eb 18                	jmp    801189 <memcmp+0x50>
		s1++, s2++;
  801171:	ff 45 fc             	incl   -0x4(%ebp)
  801174:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801177:	8b 45 10             	mov    0x10(%ebp),%eax
  80117a:	8d 50 ff             	lea    -0x1(%eax),%edx
  80117d:	89 55 10             	mov    %edx,0x10(%ebp)
  801180:	85 c0                	test   %eax,%eax
  801182:	75 c9                	jne    80114d <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  801184:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801189:	c9                   	leave  
  80118a:	c3                   	ret    

0080118b <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  80118b:	55                   	push   %ebp
  80118c:	89 e5                	mov    %esp,%ebp
  80118e:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  801191:	8b 55 08             	mov    0x8(%ebp),%edx
  801194:	8b 45 10             	mov    0x10(%ebp),%eax
  801197:	01 d0                	add    %edx,%eax
  801199:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  80119c:	eb 15                	jmp    8011b3 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  80119e:	8b 45 08             	mov    0x8(%ebp),%eax
  8011a1:	8a 00                	mov    (%eax),%al
  8011a3:	0f b6 d0             	movzbl %al,%edx
  8011a6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011a9:	0f b6 c0             	movzbl %al,%eax
  8011ac:	39 c2                	cmp    %eax,%edx
  8011ae:	74 0d                	je     8011bd <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  8011b0:	ff 45 08             	incl   0x8(%ebp)
  8011b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8011b6:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8011b9:	72 e3                	jb     80119e <memfind+0x13>
  8011bb:	eb 01                	jmp    8011be <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  8011bd:	90                   	nop
	return (void *) s;
  8011be:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8011c1:	c9                   	leave  
  8011c2:	c3                   	ret    

008011c3 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  8011c3:	55                   	push   %ebp
  8011c4:	89 e5                	mov    %esp,%ebp
  8011c6:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  8011c9:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  8011d0:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8011d7:	eb 03                	jmp    8011dc <strtol+0x19>
		s++;
  8011d9:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8011dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8011df:	8a 00                	mov    (%eax),%al
  8011e1:	3c 20                	cmp    $0x20,%al
  8011e3:	74 f4                	je     8011d9 <strtol+0x16>
  8011e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8011e8:	8a 00                	mov    (%eax),%al
  8011ea:	3c 09                	cmp    $0x9,%al
  8011ec:	74 eb                	je     8011d9 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  8011ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8011f1:	8a 00                	mov    (%eax),%al
  8011f3:	3c 2b                	cmp    $0x2b,%al
  8011f5:	75 05                	jne    8011fc <strtol+0x39>
		s++;
  8011f7:	ff 45 08             	incl   0x8(%ebp)
  8011fa:	eb 13                	jmp    80120f <strtol+0x4c>
	else if (*s == '-')
  8011fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ff:	8a 00                	mov    (%eax),%al
  801201:	3c 2d                	cmp    $0x2d,%al
  801203:	75 0a                	jne    80120f <strtol+0x4c>
		s++, neg = 1;
  801205:	ff 45 08             	incl   0x8(%ebp)
  801208:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  80120f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801213:	74 06                	je     80121b <strtol+0x58>
  801215:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801219:	75 20                	jne    80123b <strtol+0x78>
  80121b:	8b 45 08             	mov    0x8(%ebp),%eax
  80121e:	8a 00                	mov    (%eax),%al
  801220:	3c 30                	cmp    $0x30,%al
  801222:	75 17                	jne    80123b <strtol+0x78>
  801224:	8b 45 08             	mov    0x8(%ebp),%eax
  801227:	40                   	inc    %eax
  801228:	8a 00                	mov    (%eax),%al
  80122a:	3c 78                	cmp    $0x78,%al
  80122c:	75 0d                	jne    80123b <strtol+0x78>
		s += 2, base = 16;
  80122e:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  801232:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801239:	eb 28                	jmp    801263 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  80123b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80123f:	75 15                	jne    801256 <strtol+0x93>
  801241:	8b 45 08             	mov    0x8(%ebp),%eax
  801244:	8a 00                	mov    (%eax),%al
  801246:	3c 30                	cmp    $0x30,%al
  801248:	75 0c                	jne    801256 <strtol+0x93>
		s++, base = 8;
  80124a:	ff 45 08             	incl   0x8(%ebp)
  80124d:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801254:	eb 0d                	jmp    801263 <strtol+0xa0>
	else if (base == 0)
  801256:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80125a:	75 07                	jne    801263 <strtol+0xa0>
		base = 10;
  80125c:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801263:	8b 45 08             	mov    0x8(%ebp),%eax
  801266:	8a 00                	mov    (%eax),%al
  801268:	3c 2f                	cmp    $0x2f,%al
  80126a:	7e 19                	jle    801285 <strtol+0xc2>
  80126c:	8b 45 08             	mov    0x8(%ebp),%eax
  80126f:	8a 00                	mov    (%eax),%al
  801271:	3c 39                	cmp    $0x39,%al
  801273:	7f 10                	jg     801285 <strtol+0xc2>
			dig = *s - '0';
  801275:	8b 45 08             	mov    0x8(%ebp),%eax
  801278:	8a 00                	mov    (%eax),%al
  80127a:	0f be c0             	movsbl %al,%eax
  80127d:	83 e8 30             	sub    $0x30,%eax
  801280:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801283:	eb 42                	jmp    8012c7 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801285:	8b 45 08             	mov    0x8(%ebp),%eax
  801288:	8a 00                	mov    (%eax),%al
  80128a:	3c 60                	cmp    $0x60,%al
  80128c:	7e 19                	jle    8012a7 <strtol+0xe4>
  80128e:	8b 45 08             	mov    0x8(%ebp),%eax
  801291:	8a 00                	mov    (%eax),%al
  801293:	3c 7a                	cmp    $0x7a,%al
  801295:	7f 10                	jg     8012a7 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801297:	8b 45 08             	mov    0x8(%ebp),%eax
  80129a:	8a 00                	mov    (%eax),%al
  80129c:	0f be c0             	movsbl %al,%eax
  80129f:	83 e8 57             	sub    $0x57,%eax
  8012a2:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8012a5:	eb 20                	jmp    8012c7 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  8012a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8012aa:	8a 00                	mov    (%eax),%al
  8012ac:	3c 40                	cmp    $0x40,%al
  8012ae:	7e 39                	jle    8012e9 <strtol+0x126>
  8012b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8012b3:	8a 00                	mov    (%eax),%al
  8012b5:	3c 5a                	cmp    $0x5a,%al
  8012b7:	7f 30                	jg     8012e9 <strtol+0x126>
			dig = *s - 'A' + 10;
  8012b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8012bc:	8a 00                	mov    (%eax),%al
  8012be:	0f be c0             	movsbl %al,%eax
  8012c1:	83 e8 37             	sub    $0x37,%eax
  8012c4:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  8012c7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8012ca:	3b 45 10             	cmp    0x10(%ebp),%eax
  8012cd:	7d 19                	jge    8012e8 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  8012cf:	ff 45 08             	incl   0x8(%ebp)
  8012d2:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012d5:	0f af 45 10          	imul   0x10(%ebp),%eax
  8012d9:	89 c2                	mov    %eax,%edx
  8012db:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8012de:	01 d0                	add    %edx,%eax
  8012e0:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  8012e3:	e9 7b ff ff ff       	jmp    801263 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  8012e8:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  8012e9:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8012ed:	74 08                	je     8012f7 <strtol+0x134>
		*endptr = (char *) s;
  8012ef:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012f2:	8b 55 08             	mov    0x8(%ebp),%edx
  8012f5:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  8012f7:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8012fb:	74 07                	je     801304 <strtol+0x141>
  8012fd:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801300:	f7 d8                	neg    %eax
  801302:	eb 03                	jmp    801307 <strtol+0x144>
  801304:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801307:	c9                   	leave  
  801308:	c3                   	ret    

00801309 <ltostr>:

void
ltostr(long value, char *str)
{
  801309:	55                   	push   %ebp
  80130a:	89 e5                	mov    %esp,%ebp
  80130c:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  80130f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801316:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  80131d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801321:	79 13                	jns    801336 <ltostr+0x2d>
	{
		neg = 1;
  801323:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  80132a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80132d:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801330:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801333:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801336:	8b 45 08             	mov    0x8(%ebp),%eax
  801339:	b9 0a 00 00 00       	mov    $0xa,%ecx
  80133e:	99                   	cltd   
  80133f:	f7 f9                	idiv   %ecx
  801341:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801344:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801347:	8d 50 01             	lea    0x1(%eax),%edx
  80134a:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80134d:	89 c2                	mov    %eax,%edx
  80134f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801352:	01 d0                	add    %edx,%eax
  801354:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801357:	83 c2 30             	add    $0x30,%edx
  80135a:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  80135c:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80135f:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801364:	f7 e9                	imul   %ecx
  801366:	c1 fa 02             	sar    $0x2,%edx
  801369:	89 c8                	mov    %ecx,%eax
  80136b:	c1 f8 1f             	sar    $0x1f,%eax
  80136e:	29 c2                	sub    %eax,%edx
  801370:	89 d0                	mov    %edx,%eax
  801372:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801375:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801379:	75 bb                	jne    801336 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  80137b:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801382:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801385:	48                   	dec    %eax
  801386:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801389:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80138d:	74 3d                	je     8013cc <ltostr+0xc3>
		start = 1 ;
  80138f:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801396:	eb 34                	jmp    8013cc <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801398:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80139b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80139e:	01 d0                	add    %edx,%eax
  8013a0:	8a 00                	mov    (%eax),%al
  8013a2:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8013a5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8013a8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013ab:	01 c2                	add    %eax,%edx
  8013ad:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8013b0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013b3:	01 c8                	add    %ecx,%eax
  8013b5:	8a 00                	mov    (%eax),%al
  8013b7:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  8013b9:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8013bc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013bf:	01 c2                	add    %eax,%edx
  8013c1:	8a 45 eb             	mov    -0x15(%ebp),%al
  8013c4:	88 02                	mov    %al,(%edx)
		start++ ;
  8013c6:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8013c9:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8013cc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8013cf:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8013d2:	7c c4                	jl     801398 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  8013d4:	8b 55 f8             	mov    -0x8(%ebp),%edx
  8013d7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013da:	01 d0                	add    %edx,%eax
  8013dc:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  8013df:	90                   	nop
  8013e0:	c9                   	leave  
  8013e1:	c3                   	ret    

008013e2 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  8013e2:	55                   	push   %ebp
  8013e3:	89 e5                	mov    %esp,%ebp
  8013e5:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  8013e8:	ff 75 08             	pushl  0x8(%ebp)
  8013eb:	e8 c4 f9 ff ff       	call   800db4 <strlen>
  8013f0:	83 c4 04             	add    $0x4,%esp
  8013f3:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  8013f6:	ff 75 0c             	pushl  0xc(%ebp)
  8013f9:	e8 b6 f9 ff ff       	call   800db4 <strlen>
  8013fe:	83 c4 04             	add    $0x4,%esp
  801401:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801404:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  80140b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801412:	eb 17                	jmp    80142b <strcconcat+0x49>
		final[s] = str1[s] ;
  801414:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801417:	8b 45 10             	mov    0x10(%ebp),%eax
  80141a:	01 c2                	add    %eax,%edx
  80141c:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80141f:	8b 45 08             	mov    0x8(%ebp),%eax
  801422:	01 c8                	add    %ecx,%eax
  801424:	8a 00                	mov    (%eax),%al
  801426:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801428:	ff 45 fc             	incl   -0x4(%ebp)
  80142b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80142e:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801431:	7c e1                	jl     801414 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801433:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  80143a:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801441:	eb 1f                	jmp    801462 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801443:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801446:	8d 50 01             	lea    0x1(%eax),%edx
  801449:	89 55 fc             	mov    %edx,-0x4(%ebp)
  80144c:	89 c2                	mov    %eax,%edx
  80144e:	8b 45 10             	mov    0x10(%ebp),%eax
  801451:	01 c2                	add    %eax,%edx
  801453:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801456:	8b 45 0c             	mov    0xc(%ebp),%eax
  801459:	01 c8                	add    %ecx,%eax
  80145b:	8a 00                	mov    (%eax),%al
  80145d:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  80145f:	ff 45 f8             	incl   -0x8(%ebp)
  801462:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801465:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801468:	7c d9                	jl     801443 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  80146a:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80146d:	8b 45 10             	mov    0x10(%ebp),%eax
  801470:	01 d0                	add    %edx,%eax
  801472:	c6 00 00             	movb   $0x0,(%eax)
}
  801475:	90                   	nop
  801476:	c9                   	leave  
  801477:	c3                   	ret    

00801478 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801478:	55                   	push   %ebp
  801479:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  80147b:	8b 45 14             	mov    0x14(%ebp),%eax
  80147e:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801484:	8b 45 14             	mov    0x14(%ebp),%eax
  801487:	8b 00                	mov    (%eax),%eax
  801489:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801490:	8b 45 10             	mov    0x10(%ebp),%eax
  801493:	01 d0                	add    %edx,%eax
  801495:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  80149b:	eb 0c                	jmp    8014a9 <strsplit+0x31>
			*string++ = 0;
  80149d:	8b 45 08             	mov    0x8(%ebp),%eax
  8014a0:	8d 50 01             	lea    0x1(%eax),%edx
  8014a3:	89 55 08             	mov    %edx,0x8(%ebp)
  8014a6:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8014a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8014ac:	8a 00                	mov    (%eax),%al
  8014ae:	84 c0                	test   %al,%al
  8014b0:	74 18                	je     8014ca <strsplit+0x52>
  8014b2:	8b 45 08             	mov    0x8(%ebp),%eax
  8014b5:	8a 00                	mov    (%eax),%al
  8014b7:	0f be c0             	movsbl %al,%eax
  8014ba:	50                   	push   %eax
  8014bb:	ff 75 0c             	pushl  0xc(%ebp)
  8014be:	e8 83 fa ff ff       	call   800f46 <strchr>
  8014c3:	83 c4 08             	add    $0x8,%esp
  8014c6:	85 c0                	test   %eax,%eax
  8014c8:	75 d3                	jne    80149d <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  8014ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8014cd:	8a 00                	mov    (%eax),%al
  8014cf:	84 c0                	test   %al,%al
  8014d1:	74 5a                	je     80152d <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  8014d3:	8b 45 14             	mov    0x14(%ebp),%eax
  8014d6:	8b 00                	mov    (%eax),%eax
  8014d8:	83 f8 0f             	cmp    $0xf,%eax
  8014db:	75 07                	jne    8014e4 <strsplit+0x6c>
		{
			return 0;
  8014dd:	b8 00 00 00 00       	mov    $0x0,%eax
  8014e2:	eb 66                	jmp    80154a <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  8014e4:	8b 45 14             	mov    0x14(%ebp),%eax
  8014e7:	8b 00                	mov    (%eax),%eax
  8014e9:	8d 48 01             	lea    0x1(%eax),%ecx
  8014ec:	8b 55 14             	mov    0x14(%ebp),%edx
  8014ef:	89 0a                	mov    %ecx,(%edx)
  8014f1:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8014f8:	8b 45 10             	mov    0x10(%ebp),%eax
  8014fb:	01 c2                	add    %eax,%edx
  8014fd:	8b 45 08             	mov    0x8(%ebp),%eax
  801500:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801502:	eb 03                	jmp    801507 <strsplit+0x8f>
			string++;
  801504:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801507:	8b 45 08             	mov    0x8(%ebp),%eax
  80150a:	8a 00                	mov    (%eax),%al
  80150c:	84 c0                	test   %al,%al
  80150e:	74 8b                	je     80149b <strsplit+0x23>
  801510:	8b 45 08             	mov    0x8(%ebp),%eax
  801513:	8a 00                	mov    (%eax),%al
  801515:	0f be c0             	movsbl %al,%eax
  801518:	50                   	push   %eax
  801519:	ff 75 0c             	pushl  0xc(%ebp)
  80151c:	e8 25 fa ff ff       	call   800f46 <strchr>
  801521:	83 c4 08             	add    $0x8,%esp
  801524:	85 c0                	test   %eax,%eax
  801526:	74 dc                	je     801504 <strsplit+0x8c>
			string++;
	}
  801528:	e9 6e ff ff ff       	jmp    80149b <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  80152d:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  80152e:	8b 45 14             	mov    0x14(%ebp),%eax
  801531:	8b 00                	mov    (%eax),%eax
  801533:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80153a:	8b 45 10             	mov    0x10(%ebp),%eax
  80153d:	01 d0                	add    %edx,%eax
  80153f:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801545:	b8 01 00 00 00       	mov    $0x1,%eax
}
  80154a:	c9                   	leave  
  80154b:	c3                   	ret    

0080154c <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  80154c:	55                   	push   %ebp
  80154d:	89 e5                	mov    %esp,%ebp
  80154f:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801552:	8b 45 08             	mov    0x8(%ebp),%eax
  801555:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801558:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80155f:	eb 4a                	jmp    8015ab <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801561:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801564:	8b 45 08             	mov    0x8(%ebp),%eax
  801567:	01 c2                	add    %eax,%edx
  801569:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80156c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80156f:	01 c8                	add    %ecx,%eax
  801571:	8a 00                	mov    (%eax),%al
  801573:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801575:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801578:	8b 45 0c             	mov    0xc(%ebp),%eax
  80157b:	01 d0                	add    %edx,%eax
  80157d:	8a 00                	mov    (%eax),%al
  80157f:	3c 40                	cmp    $0x40,%al
  801581:	7e 25                	jle    8015a8 <str2lower+0x5c>
  801583:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801586:	8b 45 0c             	mov    0xc(%ebp),%eax
  801589:	01 d0                	add    %edx,%eax
  80158b:	8a 00                	mov    (%eax),%al
  80158d:	3c 5a                	cmp    $0x5a,%al
  80158f:	7f 17                	jg     8015a8 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801591:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801594:	8b 45 08             	mov    0x8(%ebp),%eax
  801597:	01 d0                	add    %edx,%eax
  801599:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80159c:	8b 55 08             	mov    0x8(%ebp),%edx
  80159f:	01 ca                	add    %ecx,%edx
  8015a1:	8a 12                	mov    (%edx),%dl
  8015a3:	83 c2 20             	add    $0x20,%edx
  8015a6:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8015a8:	ff 45 fc             	incl   -0x4(%ebp)
  8015ab:	ff 75 0c             	pushl  0xc(%ebp)
  8015ae:	e8 01 f8 ff ff       	call   800db4 <strlen>
  8015b3:	83 c4 04             	add    $0x4,%esp
  8015b6:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8015b9:	7f a6                	jg     801561 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  8015bb:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8015be:	c9                   	leave  
  8015bf:	c3                   	ret    

008015c0 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  8015c0:	55                   	push   %ebp
  8015c1:	89 e5                	mov    %esp,%ebp
  8015c3:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  8015c6:	a1 10 40 80 00       	mov    0x804010,%eax
  8015cb:	85 c0                	test   %eax,%eax
  8015cd:	74 2d                	je     8015fc <uheap_init+0x3c>
	{
		buddy_init();
  8015cf:	e8 38 0d 00 00       	call   80230c <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  8015d4:	e8 e2 0b 00 00       	call   8021bb <sys_get_uheap_strategy>
  8015d9:	a3 b8 40 98 00       	mov    %eax,0x9840b8
		uheapPageAllocStart = USER_HEAP_START;
  8015de:	c7 05 a0 41 a0 00 00 	movl   $0x80000000,0xa041a0
  8015e5:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  8015e8:	c7 05 d4 40 a0 00 00 	movl   $0x80000000,0xa040d4
  8015ef:	00 00 80 
		__firstTimeFlag = 0;
  8015f2:	c7 05 10 40 80 00 00 	movl   $0x0,0x804010
  8015f9:	00 00 00 
	}
}
  8015fc:	90                   	nop
  8015fd:	c9                   	leave  
  8015fe:	c3                   	ret    

008015ff <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  8015ff:	55                   	push   %ebp
  801600:	89 e5                	mov    %esp,%ebp
  801602:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  801605:	8b 45 08             	mov    0x8(%ebp),%eax
  801608:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  80160b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80160e:	05 00 00 00 80       	add    $0x80000000,%eax
  801613:	c1 e8 0c             	shr    $0xc,%eax
  801616:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  801619:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80161c:	c9                   	leave  
  80161d:	c3                   	ret    

0080161e <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  80161e:	55                   	push   %ebp
  80161f:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  801621:	8b 45 08             	mov    0x8(%ebp),%eax
  801624:	05 00 00 08 00       	add    $0x80000,%eax
  801629:	c1 e0 0c             	shl    $0xc,%eax
}
  80162c:	5d                   	pop    %ebp
  80162d:	c3                   	ret    

0080162e <uremgap>:

void uremgap(uint32 curgap)
{
  80162e:	55                   	push   %ebp
  80162f:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  801631:	8b 45 08             	mov    0x8(%ebp),%eax
  801634:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  80163b:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801640:	74 1d                	je     80165f <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  801642:	8b 45 08             	mov    0x8(%ebp),%eax
  801645:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  80164c:	8b 55 08             	mov    0x8(%ebp),%edx
  80164f:	8b 14 95 a0 40 90 00 	mov    0x9040a0(,%edx,4),%edx
  801656:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)
  80165d:	eb 0f                	jmp    80166e <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  80165f:	8b 45 08             	mov    0x8(%ebp),%eax
  801662:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801669:	a3 0c 40 80 00       	mov    %eax,0x80400c

    if (uprev[curgap] != UMAXXING)
  80166e:	8b 45 08             	mov    0x8(%ebp),%eax
  801671:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801678:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  80167d:	74 1d                	je     80169c <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  80167f:	8b 45 08             	mov    0x8(%ebp),%eax
  801682:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801689:	8b 55 08             	mov    0x8(%ebp),%edx
  80168c:	8b 14 95 80 40 88 00 	mov    0x884080(,%edx,4),%edx
  801693:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
  80169a:	eb 0f                	jmp    8016ab <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  80169c:	8b 45 08             	mov    0x8(%ebp),%eax
  80169f:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  8016a6:	a3 08 40 80 00       	mov    %eax,0x804008

    unext[curgap] = UMAXXING;
  8016ab:	8b 45 08             	mov    0x8(%ebp),%eax
  8016ae:	c7 04 85 80 40 88 00 	movl   $0xa0000000,0x884080(,%eax,4)
  8016b5:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  8016b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8016bc:	c7 04 85 a0 40 90 00 	movl   $0xa0000000,0x9040a0(,%eax,4)
  8016c3:	00 00 00 a0 
}
  8016c7:	90                   	nop
  8016c8:	5d                   	pop    %ebp
  8016c9:	c3                   	ret    

008016ca <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  8016ca:	55                   	push   %ebp
  8016cb:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  8016cd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016d0:	8b 55 08             	mov    0x8(%ebp),%edx
  8016d3:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)

    if (idxafter == UMAXXING)
  8016da:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  8016e1:	75 1a                	jne    8016fd <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  8016e3:	8b 15 08 40 80 00    	mov    0x804008,%edx
  8016e9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016ec:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
        UFirstGap = curgap;
  8016f3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016f6:	a3 08 40 80 00       	mov    %eax,0x804008
  8016fb:	eb 21                	jmp    80171e <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  8016fd:	8b 45 08             	mov    0x8(%ebp),%eax
  801700:	8b 14 85 80 40 88 00 	mov    0x884080(,%eax,4),%edx
  801707:	8b 45 0c             	mov    0xc(%ebp),%eax
  80170a:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
        unext[idxafter] = curgap;
  801711:	8b 45 08             	mov    0x8(%ebp),%eax
  801714:	8b 55 0c             	mov    0xc(%ebp),%edx
  801717:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  80171e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801721:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801728:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  80172d:	74 16                	je     801745 <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  80172f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801732:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801739:	8b 55 0c             	mov    0xc(%ebp),%edx
  80173c:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)
    else
        ULastGap = curgap;
}
  801743:	eb 08                	jmp    80174d <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  801745:	8b 45 0c             	mov    0xc(%ebp),%eax
  801748:	a3 0c 40 80 00       	mov    %eax,0x80400c
}
  80174d:	90                   	nop
  80174e:	5d                   	pop    %ebp
  80174f:	c3                   	ret    

00801750 <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  801750:	55                   	push   %ebp
  801751:	89 e5                	mov    %esp,%ebp
  801753:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  801756:	83 ec 0c             	sub    $0xc,%esp
  801759:	68 00 10 00 00       	push   $0x1000
  80175e:	e8 6a 00 00 00       	call   8017cd <malloc>
  801763:	83 c4 10             	add    $0x10,%esp
  801766:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  801769:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80176d:	75 07                	jne    801776 <create_buddy_space+0x26>
  80176f:	b8 00 00 00 00       	mov    $0x0,%eax
  801774:	eb 22                	jmp    801798 <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  801776:	83 ec 0c             	sub    $0xc,%esp
  801779:	ff 75 f4             	pushl  -0xc(%ebp)
  80177c:	e8 7e fe ff ff       	call   8015ff <ugetindex>
  801781:	83 c4 10             	add    $0x10,%esp
  801784:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  801787:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80178a:	c7 04 85 c0 40 98 00 	movl   $0x1,0x9840c0(,%eax,4)
  801791:	01 00 00 00 
	return va;
  801795:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801798:	c9                   	leave  
  801799:	c3                   	ret    

0080179a <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  80179a:	55                   	push   %ebp
  80179b:	89 e5                	mov    %esp,%ebp
  80179d:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  8017a0:	ff 75 08             	pushl  0x8(%ebp)
  8017a3:	e8 57 fe ff ff       	call   8015ff <ugetindex>
  8017a8:	83 c4 04             	add    $0x4,%esp
  8017ab:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  8017ae:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8017b1:	c7 04 85 c0 40 98 00 	movl   $0x0,0x9840c0(,%eax,4)
  8017b8:	00 00 00 00 
	free(va);
  8017bc:	83 ec 0c             	sub    $0xc,%esp
  8017bf:	ff 75 08             	pushl  0x8(%ebp)
  8017c2:	e8 4c 02 00 00       	call   801a13 <free>
  8017c7:	83 c4 10             	add    $0x10,%esp
}
  8017ca:	90                   	nop
  8017cb:	c9                   	leave  
  8017cc:	c3                   	ret    

008017cd <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  8017cd:	55                   	push   %ebp
  8017ce:	89 e5                	mov    %esp,%ebp
  8017d0:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8017d3:	e8 e8 fd ff ff       	call   8015c0 <uheap_init>
	if (size == 0) return NULL ;
  8017d8:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8017dc:	75 0a                	jne    8017e8 <malloc+0x1b>
  8017de:	b8 00 00 00 00       	mov    $0x0,%eax
  8017e3:	e9 29 02 00 00       	jmp    801a11 <malloc+0x244>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  8017e8:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  8017ef:	77 13                	ja     801804 <malloc+0x37>
  8017f1:	83 ec 0c             	sub    $0xc,%esp
  8017f4:	ff 75 08             	pushl  0x8(%ebp)
  8017f7:	e8 ca 0b 00 00       	call   8023c6 <alloc_block>
  8017fc:	83 c4 10             	add    $0x10,%esp
  8017ff:	e9 0d 02 00 00       	jmp    801a11 <malloc+0x244>
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  801804:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  80180b:	76 0a                	jbe    801817 <malloc+0x4a>
  80180d:	b8 00 00 00 00       	mov    $0x0,%eax
  801812:	e9 fa 01 00 00       	jmp    801a11 <malloc+0x244>
	size = ROUNDUP(size, PAGE_SIZE);
  801817:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  80181e:	8b 55 08             	mov    0x8(%ebp),%edx
  801821:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801824:	01 d0                	add    %edx,%eax
  801826:	48                   	dec    %eax
  801827:	89 45 e8             	mov    %eax,-0x18(%ebp)
  80182a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80182d:	ba 00 00 00 00       	mov    $0x0,%edx
  801832:	f7 75 ec             	divl   -0x14(%ebp)
  801835:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801838:	29 d0                	sub    %edx,%eax
  80183a:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 cur, mx = UMAXXING;
  80183d:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801844:	a1 08 40 80 00       	mov    0x804008,%eax
  801849:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80184c:	eb 4b                	jmp    801899 <malloc+0xcc>
	{
		if(usz[cur] == size){
  80184e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801851:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801858:	3b 45 08             	cmp    0x8(%ebp),%eax
  80185b:	75 08                	jne    801865 <malloc+0x98>
			mx = cur;
  80185d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801860:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  801863:	eb 3d                	jmp    8018a2 <malloc+0xd5>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  801865:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  80186c:	74 18                	je     801886 <malloc+0xb9>
  80186e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801871:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  801878:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80187b:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801882:	39 c2                	cmp    %eax,%edx
  801884:	73 06                	jae    80188c <malloc+0xbf>
  801886:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801889:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	size = ROUNDUP(size, PAGE_SIZE);
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  80188c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80188f:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801896:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801899:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  8018a0:	75 ac                	jne    80184e <malloc+0x81>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  8018a2:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  8018a9:	0f 84 a3 00 00 00    	je     801952 <malloc+0x185>
  8018af:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018b2:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  8018b9:	3b 45 08             	cmp    0x8(%ebp),%eax
  8018bc:	0f 86 90 00 00 00    	jbe    801952 <malloc+0x185>
		uint32 ret = ugetaddr(mx);
  8018c2:	83 ec 0c             	sub    $0xc,%esp
  8018c5:	ff 75 f0             	pushl  -0x10(%ebp)
  8018c8:	e8 51 fd ff ff       	call   80161e <ugetaddr>
  8018cd:	83 c4 10             	add    $0x10,%esp
  8018d0:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  8018d3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018d6:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  8018dd:	2b 45 08             	sub    0x8(%ebp),%eax
  8018e0:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  8018e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8018e6:	c1 e8 0c             	shr    $0xc,%eax
  8018e9:	89 c2                	mov    %eax,%edx
  8018eb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018ee:	01 d0                	add    %edx,%eax
  8018f0:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  8018f3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018f6:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  8018fd:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  801900:	83 ec 0c             	sub    $0xc,%esp
  801903:	ff 75 f0             	pushl  -0x10(%ebp)
  801906:	e8 23 fd ff ff       	call   80162e <uremgap>
  80190b:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  80190e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801911:	8b 55 08             	mov    0x8(%ebp),%edx
  801914:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		usz[newadd] = newsz;
  80191b:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80191e:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801921:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		uaddgap(prv, newadd);
  801928:	83 ec 08             	sub    $0x8,%esp
  80192b:	ff 75 dc             	pushl  -0x24(%ebp)
  80192e:	ff 75 d8             	pushl  -0x28(%ebp)
  801931:	e8 94 fd ff ff       	call   8016ca <uaddgap>
  801936:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  801939:	83 ec 08             	sub    $0x8,%esp
  80193c:	ff 75 08             	pushl  0x8(%ebp)
  80193f:	ff 75 e4             	pushl  -0x1c(%ebp)
  801942:	e8 a9 09 00 00       	call   8022f0 <sys_allocate_user_mem>
  801947:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  80194a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80194d:	e9 bf 00 00 00       	jmp    801a11 <malloc+0x244>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  801952:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801959:	74 51                	je     8019ac <malloc+0x1df>
  80195b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80195e:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801965:	3b 45 08             	cmp    0x8(%ebp),%eax
  801968:	75 42                	jne    8019ac <malloc+0x1df>
		uint32 ret = ugetaddr(mx);
  80196a:	83 ec 0c             	sub    $0xc,%esp
  80196d:	ff 75 f0             	pushl  -0x10(%ebp)
  801970:	e8 a9 fc ff ff       	call   80161e <ugetaddr>
  801975:	83 c4 10             	add    $0x10,%esp
  801978:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  80197b:	83 ec 0c             	sub    $0xc,%esp
  80197e:	ff 75 f0             	pushl  -0x10(%ebp)
  801981:	e8 a8 fc ff ff       	call   80162e <uremgap>
  801986:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801989:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80198c:	8b 55 08             	mov    0x8(%ebp),%edx
  80198f:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		sys_allocate_user_mem(ret, size);
  801996:	83 ec 08             	sub    $0x8,%esp
  801999:	ff 75 08             	pushl  0x8(%ebp)
  80199c:	ff 75 d4             	pushl  -0x2c(%ebp)
  80199f:	e8 4c 09 00 00       	call   8022f0 <sys_allocate_user_mem>
  8019a4:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8019a7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8019aa:	eb 65                	jmp    801a11 <malloc+0x244>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  8019ac:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  8019b1:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  8019b6:	29 c2                	sub    %eax,%edx
  8019b8:	89 d0                	mov    %edx,%eax
  8019ba:	3b 45 08             	cmp    0x8(%ebp),%eax
  8019bd:	73 07                	jae    8019c6 <malloc+0x1f9>
  8019bf:	b8 00 00 00 00       	mov    $0x0,%eax
  8019c4:	eb 4b                	jmp    801a11 <malloc+0x244>
		uint32 ret = uheapPageAllocBreak;
  8019c6:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  8019cb:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  8019ce:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8019d1:	83 ec 0c             	sub    $0xc,%esp
  8019d4:	50                   	push   %eax
  8019d5:	e8 25 fc ff ff       	call   8015ff <ugetindex>
  8019da:	83 c4 10             	add    $0x10,%esp
  8019dd:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  8019e0:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8019e3:	8b 55 08             	mov    0x8(%ebp),%edx
  8019e6:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		uheapPageAllocBreak += size;
  8019ed:	8b 15 d4 40 a0 00    	mov    0xa040d4,%edx
  8019f3:	8b 45 08             	mov    0x8(%ebp),%eax
  8019f6:	01 d0                	add    %edx,%eax
  8019f8:	a3 d4 40 a0 00       	mov    %eax,0xa040d4
		sys_allocate_user_mem(ret, size);
  8019fd:	83 ec 08             	sub    $0x8,%esp
  801a00:	ff 75 08             	pushl  0x8(%ebp)
  801a03:	ff 75 d0             	pushl  -0x30(%ebp)
  801a06:	e8 e5 08 00 00       	call   8022f0 <sys_allocate_user_mem>
  801a0b:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801a0e:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  801a11:	c9                   	leave  
  801a12:	c3                   	ret    

00801a13 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  801a13:	55                   	push   %ebp
  801a14:	89 e5                	mov    %esp,%ebp
  801a16:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  801a19:	8b 45 08             	mov    0x8(%ebp),%eax
  801a1c:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801a1f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801a22:	85 c0                	test   %eax,%eax
  801a24:	0f 89 fd 01 00 00    	jns    801c27 <free+0x214>
  801a2a:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  801a2f:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  801a32:	0f 83 ef 01 00 00    	jae    801c27 <free+0x214>
  801a38:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801a3c:	0f 84 e5 01 00 00    	je     801c27 <free+0x214>
	uint32 index = ugetindex((void*)va);
  801a42:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801a45:	50                   	push   %eax
  801a46:	e8 b4 fb ff ff       	call   8015ff <ugetindex>
  801a4b:	83 c4 04             	add    $0x4,%esp
  801a4e:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  801a51:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a54:	8b 04 85 c0 40 98 00 	mov    0x9840c0(,%eax,4),%eax
  801a5b:	85 c0                	test   %eax,%eax
  801a5d:	74 13                	je     801a72 <free+0x5f>
		free_block(virtual_address);
  801a5f:	83 ec 0c             	sub    $0xc,%esp
  801a62:	ff 75 08             	pushl  0x8(%ebp)
  801a65:	e8 12 0e 00 00       	call   80287c <free_block>
  801a6a:	83 c4 10             	add    $0x10,%esp
		return;
  801a6d:	e9 b9 01 00 00       	jmp    801c2b <free+0x218>
	}
	uint32 size = usz[index];
  801a72:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a75:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801a7c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  801a7f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a82:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  801a85:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801a8c:	a1 08 40 80 00       	mov    0x804008,%eax
  801a91:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801a94:	eb 1b                	jmp    801ab1 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  801a96:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a99:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801a9c:	73 1e                	jae    801abc <free+0xa9>
  801a9e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801aa1:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801aa4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801aa7:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801aae:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801ab1:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801ab8:	75 dc                	jne    801a96 <free+0x83>
  801aba:	eb 01                	jmp    801abd <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  801abc:	90                   	nop
	}
	uaddgap(insertidx, cur);
  801abd:	83 ec 08             	sub    $0x8,%esp
  801ac0:	ff 75 e0             	pushl  -0x20(%ebp)
  801ac3:	ff 75 f0             	pushl  -0x10(%ebp)
  801ac6:	e8 ff fb ff ff       	call   8016ca <uaddgap>
  801acb:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  801ace:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ad1:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801ad8:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  801adb:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ade:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801ae5:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  801ae8:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  801aef:	74 55                	je     801b46 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  801af1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801af4:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801afb:	c1 e8 0c             	shr    $0xc,%eax
  801afe:	89 c2                	mov    %eax,%edx
  801b00:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b03:	01 d0                	add    %edx,%eax
  801b05:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801b08:	75 3c                	jne    801b46 <free+0x133>
			usz[cur] += usz[nxt];
  801b0a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b0d:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  801b14:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801b17:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801b1e:	01 c2                	add    %eax,%edx
  801b20:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b23:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
			usz[nxt] = 0;
  801b2a:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801b2d:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  801b34:	00 00 00 00 
			uremgap(nxt);
  801b38:	83 ec 0c             	sub    $0xc,%esp
  801b3b:	ff 75 dc             	pushl  -0x24(%ebp)
  801b3e:	e8 eb fa ff ff       	call   80162e <uremgap>
  801b43:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  801b46:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  801b4d:	74 5b                	je     801baa <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  801b4f:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b52:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801b59:	c1 e8 0c             	shr    $0xc,%eax
  801b5c:	89 c2                	mov    %eax,%edx
  801b5e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b61:	01 d0                	add    %edx,%eax
  801b63:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801b66:	75 42                	jne    801baa <free+0x197>
			usz[prv] += usz[cur];
  801b68:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b6b:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  801b72:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b75:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801b7c:	01 c2                	add    %eax,%edx
  801b7e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b81:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
			usz[cur] = 0;
  801b88:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b8b:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  801b92:	00 00 00 00 
			uremgap(cur);
  801b96:	83 ec 0c             	sub    $0xc,%esp
  801b99:	ff 75 e0             	pushl  -0x20(%ebp)
  801b9c:	e8 8d fa ff ff       	call   80162e <uremgap>
  801ba1:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  801ba4:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801ba7:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  801baa:	83 ec 08             	sub    $0x8,%esp
  801bad:	ff 75 e4             	pushl  -0x1c(%ebp)
  801bb0:	ff 75 ec             	pushl  -0x14(%ebp)
  801bb3:	e8 1c 07 00 00       	call   8022d4 <sys_free_user_mem>
  801bb8:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  801bbb:	eb 5c                	jmp    801c19 <free+0x206>
		uint32 tmp = ULastGap;
  801bbd:	a1 0c 40 80 00       	mov    0x80400c,%eax
  801bc2:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  801bc5:	83 ec 0c             	sub    $0xc,%esp
  801bc8:	ff 75 d4             	pushl  -0x2c(%ebp)
  801bcb:	e8 4e fa ff ff       	call   80161e <ugetaddr>
  801bd0:	83 c4 10             	add    $0x10,%esp
  801bd3:	89 c2                	mov    %eax,%edx
  801bd5:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801bd8:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801bdf:	01 c2                	add    %eax,%edx
  801be1:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  801be6:	39 c2                	cmp    %eax,%edx
  801be8:	75 40                	jne    801c2a <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  801bea:	83 ec 0c             	sub    $0xc,%esp
  801bed:	ff 75 d4             	pushl  -0x2c(%ebp)
  801bf0:	e8 29 fa ff ff       	call   80161e <ugetaddr>
  801bf5:	83 c4 10             	add    $0x10,%esp
  801bf8:	a3 d4 40 a0 00       	mov    %eax,0xa040d4
		uremgap(tmp);
  801bfd:	83 ec 0c             	sub    $0xc,%esp
  801c00:	ff 75 d4             	pushl  -0x2c(%ebp)
  801c03:	e8 26 fa ff ff       	call   80162e <uremgap>
  801c08:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  801c0b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801c0e:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  801c15:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  801c19:	a1 0c 40 80 00       	mov    0x80400c,%eax
  801c1e:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801c23:	75 98                	jne    801bbd <free+0x1aa>
  801c25:	eb 04                	jmp    801c2b <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801c27:	90                   	nop
  801c28:	eb 01                	jmp    801c2b <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  801c2a:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  801c2b:	c9                   	leave  
  801c2c:	c3                   	ret    

00801c2d <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  801c2d:	55                   	push   %ebp
  801c2e:	89 e5                	mov    %esp,%ebp
  801c30:	83 ec 38             	sub    $0x38,%esp
  801c33:	8b 45 10             	mov    0x10(%ebp),%eax
  801c36:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801c39:	e8 82 f9 ff ff       	call   8015c0 <uheap_init>
	if (size == 0) return NULL ;
  801c3e:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801c42:	75 0a                	jne    801c4e <smalloc+0x21>
  801c44:	b8 00 00 00 00       	mov    $0x0,%eax
  801c49:	e9 87 00 00 00       	jmp    801cd5 <smalloc+0xa8>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  801c4e:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  801c55:	8b 55 0c             	mov    0xc(%ebp),%edx
  801c58:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c5b:	01 d0                	add    %edx,%eax
  801c5d:	48                   	dec    %eax
  801c5e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801c61:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c64:	ba 00 00 00 00       	mov    $0x0,%edx
  801c69:	f7 75 f4             	divl   -0xc(%ebp)
  801c6c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c6f:	29 d0                	sub    %edx,%eax
  801c71:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  801c74:	83 ec 0c             	sub    $0xc,%esp
  801c77:	ff 75 ec             	pushl  -0x14(%ebp)
  801c7a:	e8 4e fb ff ff       	call   8017cd <malloc>
  801c7f:	83 c4 10             	add    $0x10,%esp
  801c82:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  801c85:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801c89:	75 07                	jne    801c92 <smalloc+0x65>
  801c8b:	b8 00 00 00 00       	mov    $0x0,%eax
  801c90:	eb 43                	jmp    801cd5 <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  801c92:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  801c96:	ff 75 e8             	pushl  -0x18(%ebp)
  801c99:	50                   	push   %eax
  801c9a:	ff 75 0c             	pushl  0xc(%ebp)
  801c9d:	ff 75 08             	pushl  0x8(%ebp)
  801ca0:	e8 eb 02 00 00       	call   801f90 <sys_create_shared_object>
  801ca5:	83 c4 10             	add    $0x10,%esp
  801ca8:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  801cab:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  801caf:	74 0c                	je     801cbd <smalloc+0x90>
  801cb1:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  801cb5:	74 06                	je     801cbd <smalloc+0x90>
  801cb7:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  801cbb:	75 15                	jne    801cd2 <smalloc+0xa5>
		free(va);
  801cbd:	83 ec 0c             	sub    $0xc,%esp
  801cc0:	ff 75 e8             	pushl  -0x18(%ebp)
  801cc3:	e8 4b fd ff ff       	call   801a13 <free>
  801cc8:	83 c4 10             	add    $0x10,%esp
		return NULL;
  801ccb:	b8 00 00 00 00       	mov    $0x0,%eax
  801cd0:	eb 03                	jmp    801cd5 <smalloc+0xa8>
	}
	return va;
  801cd2:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  801cd5:	c9                   	leave  
  801cd6:	c3                   	ret    

00801cd7 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  801cd7:	55                   	push   %ebp
  801cd8:	89 e5                	mov    %esp,%ebp
  801cda:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801cdd:	e8 de f8 ff ff       	call   8015c0 <uheap_init>
	//==============================================================
	int size = 0;
  801ce2:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  801ce9:	8b 45 08             	mov    0x8(%ebp),%eax
  801cec:	83 ec 04             	sub    $0x4,%esp
  801cef:	8d 55 e0             	lea    -0x20(%ebp),%edx
  801cf2:	52                   	push   %edx
  801cf3:	ff 75 0c             	pushl  0xc(%ebp)
  801cf6:	50                   	push   %eax
  801cf7:	e8 be 02 00 00       	call   801fba <sys_get_share_info>
  801cfc:	83 c4 10             	add    $0x10,%esp
  801cff:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  801d02:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  801d06:	75 07                	jne    801d0f <sget+0x38>
  801d08:	b8 00 00 00 00       	mov    $0x0,%eax
  801d0d:	eb 6b                	jmp    801d7a <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  801d0f:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  801d16:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801d19:	89 c2                	mov    %eax,%edx
  801d1b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d1e:	01 d0                	add    %edx,%eax
  801d20:	48                   	dec    %eax
  801d21:	89 45 ec             	mov    %eax,-0x14(%ebp)
  801d24:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801d27:	ba 00 00 00 00       	mov    $0x0,%edx
  801d2c:	f7 75 f0             	divl   -0x10(%ebp)
  801d2f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801d32:	29 d0                	sub    %edx,%eax
  801d34:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  801d37:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801d3a:	83 ec 0c             	sub    $0xc,%esp
  801d3d:	50                   	push   %eax
  801d3e:	e8 8a fa ff ff       	call   8017cd <malloc>
  801d43:	83 c4 10             	add    $0x10,%esp
  801d46:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  801d49:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801d4d:	75 07                	jne    801d56 <sget+0x7f>
  801d4f:	b8 00 00 00 00       	mov    $0x0,%eax
  801d54:	eb 24                	jmp    801d7a <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  801d56:	83 ec 08             	sub    $0x8,%esp
  801d59:	ff 75 e8             	pushl  -0x18(%ebp)
  801d5c:	ff 75 f4             	pushl  -0xc(%ebp)
  801d5f:	e8 74 02 00 00       	call   801fd8 <sys_get_shared_object>
  801d64:	83 c4 10             	add    $0x10,%esp
  801d67:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  801d6a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801d6e:	75 05                	jne    801d75 <sget+0x9e>
  801d70:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d73:	eb 05                	jmp    801d7a <sget+0xa3>
	else return NULL;
  801d75:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801d7a:	c9                   	leave  
  801d7b:	c3                   	ret    

00801d7c <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  801d7c:	55                   	push   %ebp
  801d7d:	89 e5                	mov    %esp,%ebp
  801d7f:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  801d82:	83 ec 04             	sub    $0x4,%esp
  801d85:	68 48 34 80 00       	push   $0x803448
  801d8a:	68 0b 01 00 00       	push   $0x10b
  801d8f:	68 6c 34 80 00       	push   $0x80346c
  801d94:	e8 74 e6 ff ff       	call   80040d <_panic>

00801d99 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801d99:	55                   	push   %ebp
  801d9a:	89 e5                	mov    %esp,%ebp
  801d9c:	57                   	push   %edi
  801d9d:	56                   	push   %esi
  801d9e:	53                   	push   %ebx
  801d9f:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801da2:	8b 45 08             	mov    0x8(%ebp),%eax
  801da5:	8b 55 0c             	mov    0xc(%ebp),%edx
  801da8:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801dab:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801dae:	8b 7d 18             	mov    0x18(%ebp),%edi
  801db1:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801db4:	cd 30                	int    $0x30
  801db6:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801db9:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801dbc:	83 c4 10             	add    $0x10,%esp
  801dbf:	5b                   	pop    %ebx
  801dc0:	5e                   	pop    %esi
  801dc1:	5f                   	pop    %edi
  801dc2:	5d                   	pop    %ebp
  801dc3:	c3                   	ret    

00801dc4 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801dc4:	55                   	push   %ebp
  801dc5:	89 e5                	mov    %esp,%ebp
  801dc7:	83 ec 04             	sub    $0x4,%esp
  801dca:	8b 45 10             	mov    0x10(%ebp),%eax
  801dcd:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801dd0:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801dd3:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801dd7:	8b 45 08             	mov    0x8(%ebp),%eax
  801dda:	6a 00                	push   $0x0
  801ddc:	51                   	push   %ecx
  801ddd:	52                   	push   %edx
  801dde:	ff 75 0c             	pushl  0xc(%ebp)
  801de1:	50                   	push   %eax
  801de2:	6a 00                	push   $0x0
  801de4:	e8 b0 ff ff ff       	call   801d99 <syscall>
  801de9:	83 c4 18             	add    $0x18,%esp
}
  801dec:	90                   	nop
  801ded:	c9                   	leave  
  801dee:	c3                   	ret    

00801def <sys_cgetc>:

int
sys_cgetc(void)
{
  801def:	55                   	push   %ebp
  801df0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801df2:	6a 00                	push   $0x0
  801df4:	6a 00                	push   $0x0
  801df6:	6a 00                	push   $0x0
  801df8:	6a 00                	push   $0x0
  801dfa:	6a 00                	push   $0x0
  801dfc:	6a 02                	push   $0x2
  801dfe:	e8 96 ff ff ff       	call   801d99 <syscall>
  801e03:	83 c4 18             	add    $0x18,%esp
}
  801e06:	c9                   	leave  
  801e07:	c3                   	ret    

00801e08 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801e08:	55                   	push   %ebp
  801e09:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801e0b:	6a 00                	push   $0x0
  801e0d:	6a 00                	push   $0x0
  801e0f:	6a 00                	push   $0x0
  801e11:	6a 00                	push   $0x0
  801e13:	6a 00                	push   $0x0
  801e15:	6a 03                	push   $0x3
  801e17:	e8 7d ff ff ff       	call   801d99 <syscall>
  801e1c:	83 c4 18             	add    $0x18,%esp
}
  801e1f:	90                   	nop
  801e20:	c9                   	leave  
  801e21:	c3                   	ret    

00801e22 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801e22:	55                   	push   %ebp
  801e23:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801e25:	6a 00                	push   $0x0
  801e27:	6a 00                	push   $0x0
  801e29:	6a 00                	push   $0x0
  801e2b:	6a 00                	push   $0x0
  801e2d:	6a 00                	push   $0x0
  801e2f:	6a 04                	push   $0x4
  801e31:	e8 63 ff ff ff       	call   801d99 <syscall>
  801e36:	83 c4 18             	add    $0x18,%esp
}
  801e39:	90                   	nop
  801e3a:	c9                   	leave  
  801e3b:	c3                   	ret    

00801e3c <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801e3c:	55                   	push   %ebp
  801e3d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801e3f:	8b 55 0c             	mov    0xc(%ebp),%edx
  801e42:	8b 45 08             	mov    0x8(%ebp),%eax
  801e45:	6a 00                	push   $0x0
  801e47:	6a 00                	push   $0x0
  801e49:	6a 00                	push   $0x0
  801e4b:	52                   	push   %edx
  801e4c:	50                   	push   %eax
  801e4d:	6a 08                	push   $0x8
  801e4f:	e8 45 ff ff ff       	call   801d99 <syscall>
  801e54:	83 c4 18             	add    $0x18,%esp
}
  801e57:	c9                   	leave  
  801e58:	c3                   	ret    

00801e59 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801e59:	55                   	push   %ebp
  801e5a:	89 e5                	mov    %esp,%ebp
  801e5c:	56                   	push   %esi
  801e5d:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801e5e:	8b 75 18             	mov    0x18(%ebp),%esi
  801e61:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801e64:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801e67:	8b 55 0c             	mov    0xc(%ebp),%edx
  801e6a:	8b 45 08             	mov    0x8(%ebp),%eax
  801e6d:	56                   	push   %esi
  801e6e:	53                   	push   %ebx
  801e6f:	51                   	push   %ecx
  801e70:	52                   	push   %edx
  801e71:	50                   	push   %eax
  801e72:	6a 09                	push   $0x9
  801e74:	e8 20 ff ff ff       	call   801d99 <syscall>
  801e79:	83 c4 18             	add    $0x18,%esp
}
  801e7c:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801e7f:	5b                   	pop    %ebx
  801e80:	5e                   	pop    %esi
  801e81:	5d                   	pop    %ebp
  801e82:	c3                   	ret    

00801e83 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801e83:	55                   	push   %ebp
  801e84:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801e86:	6a 00                	push   $0x0
  801e88:	6a 00                	push   $0x0
  801e8a:	6a 00                	push   $0x0
  801e8c:	6a 00                	push   $0x0
  801e8e:	ff 75 08             	pushl  0x8(%ebp)
  801e91:	6a 0a                	push   $0xa
  801e93:	e8 01 ff ff ff       	call   801d99 <syscall>
  801e98:	83 c4 18             	add    $0x18,%esp
}
  801e9b:	c9                   	leave  
  801e9c:	c3                   	ret    

00801e9d <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801e9d:	55                   	push   %ebp
  801e9e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801ea0:	6a 00                	push   $0x0
  801ea2:	6a 00                	push   $0x0
  801ea4:	6a 00                	push   $0x0
  801ea6:	ff 75 0c             	pushl  0xc(%ebp)
  801ea9:	ff 75 08             	pushl  0x8(%ebp)
  801eac:	6a 0b                	push   $0xb
  801eae:	e8 e6 fe ff ff       	call   801d99 <syscall>
  801eb3:	83 c4 18             	add    $0x18,%esp
}
  801eb6:	c9                   	leave  
  801eb7:	c3                   	ret    

00801eb8 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801eb8:	55                   	push   %ebp
  801eb9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801ebb:	6a 00                	push   $0x0
  801ebd:	6a 00                	push   $0x0
  801ebf:	6a 00                	push   $0x0
  801ec1:	6a 00                	push   $0x0
  801ec3:	6a 00                	push   $0x0
  801ec5:	6a 0c                	push   $0xc
  801ec7:	e8 cd fe ff ff       	call   801d99 <syscall>
  801ecc:	83 c4 18             	add    $0x18,%esp
}
  801ecf:	c9                   	leave  
  801ed0:	c3                   	ret    

00801ed1 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801ed1:	55                   	push   %ebp
  801ed2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801ed4:	6a 00                	push   $0x0
  801ed6:	6a 00                	push   $0x0
  801ed8:	6a 00                	push   $0x0
  801eda:	6a 00                	push   $0x0
  801edc:	6a 00                	push   $0x0
  801ede:	6a 0d                	push   $0xd
  801ee0:	e8 b4 fe ff ff       	call   801d99 <syscall>
  801ee5:	83 c4 18             	add    $0x18,%esp
}
  801ee8:	c9                   	leave  
  801ee9:	c3                   	ret    

00801eea <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801eea:	55                   	push   %ebp
  801eeb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801eed:	6a 00                	push   $0x0
  801eef:	6a 00                	push   $0x0
  801ef1:	6a 00                	push   $0x0
  801ef3:	6a 00                	push   $0x0
  801ef5:	6a 00                	push   $0x0
  801ef7:	6a 0e                	push   $0xe
  801ef9:	e8 9b fe ff ff       	call   801d99 <syscall>
  801efe:	83 c4 18             	add    $0x18,%esp
}
  801f01:	c9                   	leave  
  801f02:	c3                   	ret    

00801f03 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801f03:	55                   	push   %ebp
  801f04:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801f06:	6a 00                	push   $0x0
  801f08:	6a 00                	push   $0x0
  801f0a:	6a 00                	push   $0x0
  801f0c:	6a 00                	push   $0x0
  801f0e:	6a 00                	push   $0x0
  801f10:	6a 0f                	push   $0xf
  801f12:	e8 82 fe ff ff       	call   801d99 <syscall>
  801f17:	83 c4 18             	add    $0x18,%esp
}
  801f1a:	c9                   	leave  
  801f1b:	c3                   	ret    

00801f1c <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801f1c:	55                   	push   %ebp
  801f1d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801f1f:	6a 00                	push   $0x0
  801f21:	6a 00                	push   $0x0
  801f23:	6a 00                	push   $0x0
  801f25:	6a 00                	push   $0x0
  801f27:	ff 75 08             	pushl  0x8(%ebp)
  801f2a:	6a 10                	push   $0x10
  801f2c:	e8 68 fe ff ff       	call   801d99 <syscall>
  801f31:	83 c4 18             	add    $0x18,%esp
}
  801f34:	c9                   	leave  
  801f35:	c3                   	ret    

00801f36 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801f36:	55                   	push   %ebp
  801f37:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801f39:	6a 00                	push   $0x0
  801f3b:	6a 00                	push   $0x0
  801f3d:	6a 00                	push   $0x0
  801f3f:	6a 00                	push   $0x0
  801f41:	6a 00                	push   $0x0
  801f43:	6a 11                	push   $0x11
  801f45:	e8 4f fe ff ff       	call   801d99 <syscall>
  801f4a:	83 c4 18             	add    $0x18,%esp
}
  801f4d:	90                   	nop
  801f4e:	c9                   	leave  
  801f4f:	c3                   	ret    

00801f50 <sys_cputc>:

void
sys_cputc(const char c)
{
  801f50:	55                   	push   %ebp
  801f51:	89 e5                	mov    %esp,%ebp
  801f53:	83 ec 04             	sub    $0x4,%esp
  801f56:	8b 45 08             	mov    0x8(%ebp),%eax
  801f59:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801f5c:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801f60:	6a 00                	push   $0x0
  801f62:	6a 00                	push   $0x0
  801f64:	6a 00                	push   $0x0
  801f66:	6a 00                	push   $0x0
  801f68:	50                   	push   %eax
  801f69:	6a 01                	push   $0x1
  801f6b:	e8 29 fe ff ff       	call   801d99 <syscall>
  801f70:	83 c4 18             	add    $0x18,%esp
}
  801f73:	90                   	nop
  801f74:	c9                   	leave  
  801f75:	c3                   	ret    

00801f76 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801f76:	55                   	push   %ebp
  801f77:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801f79:	6a 00                	push   $0x0
  801f7b:	6a 00                	push   $0x0
  801f7d:	6a 00                	push   $0x0
  801f7f:	6a 00                	push   $0x0
  801f81:	6a 00                	push   $0x0
  801f83:	6a 14                	push   $0x14
  801f85:	e8 0f fe ff ff       	call   801d99 <syscall>
  801f8a:	83 c4 18             	add    $0x18,%esp
}
  801f8d:	90                   	nop
  801f8e:	c9                   	leave  
  801f8f:	c3                   	ret    

00801f90 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801f90:	55                   	push   %ebp
  801f91:	89 e5                	mov    %esp,%ebp
  801f93:	83 ec 04             	sub    $0x4,%esp
  801f96:	8b 45 10             	mov    0x10(%ebp),%eax
  801f99:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801f9c:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801f9f:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801fa3:	8b 45 08             	mov    0x8(%ebp),%eax
  801fa6:	6a 00                	push   $0x0
  801fa8:	51                   	push   %ecx
  801fa9:	52                   	push   %edx
  801faa:	ff 75 0c             	pushl  0xc(%ebp)
  801fad:	50                   	push   %eax
  801fae:	6a 15                	push   $0x15
  801fb0:	e8 e4 fd ff ff       	call   801d99 <syscall>
  801fb5:	83 c4 18             	add    $0x18,%esp
}
  801fb8:	c9                   	leave  
  801fb9:	c3                   	ret    

00801fba <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801fba:	55                   	push   %ebp
  801fbb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801fbd:	8b 55 10             	mov    0x10(%ebp),%edx
  801fc0:	8b 45 0c             	mov    0xc(%ebp),%eax
  801fc3:	6a 00                	push   $0x0
  801fc5:	6a 00                	push   $0x0
  801fc7:	52                   	push   %edx
  801fc8:	50                   	push   %eax
  801fc9:	ff 75 08             	pushl  0x8(%ebp)
  801fcc:	6a 16                	push   $0x16
  801fce:	e8 c6 fd ff ff       	call   801d99 <syscall>
  801fd3:	83 c4 18             	add    $0x18,%esp
}
  801fd6:	c9                   	leave  
  801fd7:	c3                   	ret    

00801fd8 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801fd8:	55                   	push   %ebp
  801fd9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801fdb:	8b 55 0c             	mov    0xc(%ebp),%edx
  801fde:	8b 45 08             	mov    0x8(%ebp),%eax
  801fe1:	6a 00                	push   $0x0
  801fe3:	6a 00                	push   $0x0
  801fe5:	6a 00                	push   $0x0
  801fe7:	52                   	push   %edx
  801fe8:	50                   	push   %eax
  801fe9:	6a 17                	push   $0x17
  801feb:	e8 a9 fd ff ff       	call   801d99 <syscall>
  801ff0:	83 c4 18             	add    $0x18,%esp
}
  801ff3:	c9                   	leave  
  801ff4:	c3                   	ret    

00801ff5 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801ff5:	55                   	push   %ebp
  801ff6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801ff8:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ffb:	8b 45 08             	mov    0x8(%ebp),%eax
  801ffe:	6a 00                	push   $0x0
  802000:	6a 00                	push   $0x0
  802002:	6a 00                	push   $0x0
  802004:	52                   	push   %edx
  802005:	50                   	push   %eax
  802006:	6a 18                	push   $0x18
  802008:	e8 8c fd ff ff       	call   801d99 <syscall>
  80200d:	83 c4 18             	add    $0x18,%esp
}
  802010:	c9                   	leave  
  802011:	c3                   	ret    

00802012 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  802012:	55                   	push   %ebp
  802013:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  802015:	8b 45 08             	mov    0x8(%ebp),%eax
  802018:	6a 00                	push   $0x0
  80201a:	ff 75 14             	pushl  0x14(%ebp)
  80201d:	ff 75 10             	pushl  0x10(%ebp)
  802020:	ff 75 0c             	pushl  0xc(%ebp)
  802023:	50                   	push   %eax
  802024:	6a 19                	push   $0x19
  802026:	e8 6e fd ff ff       	call   801d99 <syscall>
  80202b:	83 c4 18             	add    $0x18,%esp
}
  80202e:	c9                   	leave  
  80202f:	c3                   	ret    

00802030 <sys_run_env>:

void sys_run_env(int32 envId)
{
  802030:	55                   	push   %ebp
  802031:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  802033:	8b 45 08             	mov    0x8(%ebp),%eax
  802036:	6a 00                	push   $0x0
  802038:	6a 00                	push   $0x0
  80203a:	6a 00                	push   $0x0
  80203c:	6a 00                	push   $0x0
  80203e:	50                   	push   %eax
  80203f:	6a 1a                	push   $0x1a
  802041:	e8 53 fd ff ff       	call   801d99 <syscall>
  802046:	83 c4 18             	add    $0x18,%esp
}
  802049:	90                   	nop
  80204a:	c9                   	leave  
  80204b:	c3                   	ret    

0080204c <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  80204c:	55                   	push   %ebp
  80204d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  80204f:	8b 45 08             	mov    0x8(%ebp),%eax
  802052:	6a 00                	push   $0x0
  802054:	6a 00                	push   $0x0
  802056:	6a 00                	push   $0x0
  802058:	6a 00                	push   $0x0
  80205a:	50                   	push   %eax
  80205b:	6a 1b                	push   $0x1b
  80205d:	e8 37 fd ff ff       	call   801d99 <syscall>
  802062:	83 c4 18             	add    $0x18,%esp
}
  802065:	c9                   	leave  
  802066:	c3                   	ret    

00802067 <sys_getenvid>:

int32 sys_getenvid(void)
{
  802067:	55                   	push   %ebp
  802068:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  80206a:	6a 00                	push   $0x0
  80206c:	6a 00                	push   $0x0
  80206e:	6a 00                	push   $0x0
  802070:	6a 00                	push   $0x0
  802072:	6a 00                	push   $0x0
  802074:	6a 05                	push   $0x5
  802076:	e8 1e fd ff ff       	call   801d99 <syscall>
  80207b:	83 c4 18             	add    $0x18,%esp
}
  80207e:	c9                   	leave  
  80207f:	c3                   	ret    

00802080 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  802080:	55                   	push   %ebp
  802081:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  802083:	6a 00                	push   $0x0
  802085:	6a 00                	push   $0x0
  802087:	6a 00                	push   $0x0
  802089:	6a 00                	push   $0x0
  80208b:	6a 00                	push   $0x0
  80208d:	6a 06                	push   $0x6
  80208f:	e8 05 fd ff ff       	call   801d99 <syscall>
  802094:	83 c4 18             	add    $0x18,%esp
}
  802097:	c9                   	leave  
  802098:	c3                   	ret    

00802099 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  802099:	55                   	push   %ebp
  80209a:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  80209c:	6a 00                	push   $0x0
  80209e:	6a 00                	push   $0x0
  8020a0:	6a 00                	push   $0x0
  8020a2:	6a 00                	push   $0x0
  8020a4:	6a 00                	push   $0x0
  8020a6:	6a 07                	push   $0x7
  8020a8:	e8 ec fc ff ff       	call   801d99 <syscall>
  8020ad:	83 c4 18             	add    $0x18,%esp
}
  8020b0:	c9                   	leave  
  8020b1:	c3                   	ret    

008020b2 <sys_exit_env>:


void sys_exit_env(void)
{
  8020b2:	55                   	push   %ebp
  8020b3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8020b5:	6a 00                	push   $0x0
  8020b7:	6a 00                	push   $0x0
  8020b9:	6a 00                	push   $0x0
  8020bb:	6a 00                	push   $0x0
  8020bd:	6a 00                	push   $0x0
  8020bf:	6a 1c                	push   $0x1c
  8020c1:	e8 d3 fc ff ff       	call   801d99 <syscall>
  8020c6:	83 c4 18             	add    $0x18,%esp
}
  8020c9:	90                   	nop
  8020ca:	c9                   	leave  
  8020cb:	c3                   	ret    

008020cc <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8020cc:	55                   	push   %ebp
  8020cd:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8020cf:	6a 00                	push   $0x0
  8020d1:	6a 00                	push   $0x0
  8020d3:	ff 75 10             	pushl  0x10(%ebp)
  8020d6:	ff 75 0c             	pushl  0xc(%ebp)
  8020d9:	ff 75 08             	pushl  0x8(%ebp)
  8020dc:	6a 13                	push   $0x13
  8020de:	e8 b6 fc ff ff       	call   801d99 <syscall>
  8020e3:	83 c4 18             	add    $0x18,%esp
	return ;
  8020e6:	90                   	nop
}
  8020e7:	c9                   	leave  
  8020e8:	c3                   	ret    

008020e9 <sys_rcr2>:
uint32 sys_rcr2()
{
  8020e9:	55                   	push   %ebp
  8020ea:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8020ec:	6a 00                	push   $0x0
  8020ee:	6a 00                	push   $0x0
  8020f0:	6a 00                	push   $0x0
  8020f2:	6a 00                	push   $0x0
  8020f4:	6a 00                	push   $0x0
  8020f6:	6a 1e                	push   $0x1e
  8020f8:	e8 9c fc ff ff       	call   801d99 <syscall>
  8020fd:	83 c4 18             	add    $0x18,%esp
}
  802100:	c9                   	leave  
  802101:	c3                   	ret    

00802102 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  802102:	55                   	push   %ebp
  802103:	89 e5                	mov    %esp,%ebp
  802105:	83 ec 04             	sub    $0x4,%esp
  802108:	8b 45 08             	mov    0x8(%ebp),%eax
  80210b:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  80210e:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  802112:	6a 00                	push   $0x0
  802114:	6a 00                	push   $0x0
  802116:	6a 00                	push   $0x0
  802118:	6a 00                	push   $0x0
  80211a:	50                   	push   %eax
  80211b:	6a 1f                	push   $0x1f
  80211d:	e8 77 fc ff ff       	call   801d99 <syscall>
  802122:	83 c4 18             	add    $0x18,%esp
	return ;
  802125:	90                   	nop
}
  802126:	c9                   	leave  
  802127:	c3                   	ret    

00802128 <rsttst>:
void rsttst()
{
  802128:	55                   	push   %ebp
  802129:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  80212b:	6a 00                	push   $0x0
  80212d:	6a 00                	push   $0x0
  80212f:	6a 00                	push   $0x0
  802131:	6a 00                	push   $0x0
  802133:	6a 00                	push   $0x0
  802135:	6a 21                	push   $0x21
  802137:	e8 5d fc ff ff       	call   801d99 <syscall>
  80213c:	83 c4 18             	add    $0x18,%esp
	return ;
  80213f:	90                   	nop
}
  802140:	c9                   	leave  
  802141:	c3                   	ret    

00802142 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  802142:	55                   	push   %ebp
  802143:	89 e5                	mov    %esp,%ebp
  802145:	83 ec 04             	sub    $0x4,%esp
  802148:	8b 45 14             	mov    0x14(%ebp),%eax
  80214b:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  80214e:	8b 55 18             	mov    0x18(%ebp),%edx
  802151:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802155:	52                   	push   %edx
  802156:	50                   	push   %eax
  802157:	ff 75 10             	pushl  0x10(%ebp)
  80215a:	ff 75 0c             	pushl  0xc(%ebp)
  80215d:	ff 75 08             	pushl  0x8(%ebp)
  802160:	6a 20                	push   $0x20
  802162:	e8 32 fc ff ff       	call   801d99 <syscall>
  802167:	83 c4 18             	add    $0x18,%esp
	return ;
  80216a:	90                   	nop
}
  80216b:	c9                   	leave  
  80216c:	c3                   	ret    

0080216d <chktst>:
void chktst(uint32 n)
{
  80216d:	55                   	push   %ebp
  80216e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  802170:	6a 00                	push   $0x0
  802172:	6a 00                	push   $0x0
  802174:	6a 00                	push   $0x0
  802176:	6a 00                	push   $0x0
  802178:	ff 75 08             	pushl  0x8(%ebp)
  80217b:	6a 22                	push   $0x22
  80217d:	e8 17 fc ff ff       	call   801d99 <syscall>
  802182:	83 c4 18             	add    $0x18,%esp
	return ;
  802185:	90                   	nop
}
  802186:	c9                   	leave  
  802187:	c3                   	ret    

00802188 <inctst>:

void inctst()
{
  802188:	55                   	push   %ebp
  802189:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  80218b:	6a 00                	push   $0x0
  80218d:	6a 00                	push   $0x0
  80218f:	6a 00                	push   $0x0
  802191:	6a 00                	push   $0x0
  802193:	6a 00                	push   $0x0
  802195:	6a 23                	push   $0x23
  802197:	e8 fd fb ff ff       	call   801d99 <syscall>
  80219c:	83 c4 18             	add    $0x18,%esp
	return ;
  80219f:	90                   	nop
}
  8021a0:	c9                   	leave  
  8021a1:	c3                   	ret    

008021a2 <gettst>:
uint32 gettst()
{
  8021a2:	55                   	push   %ebp
  8021a3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  8021a5:	6a 00                	push   $0x0
  8021a7:	6a 00                	push   $0x0
  8021a9:	6a 00                	push   $0x0
  8021ab:	6a 00                	push   $0x0
  8021ad:	6a 00                	push   $0x0
  8021af:	6a 24                	push   $0x24
  8021b1:	e8 e3 fb ff ff       	call   801d99 <syscall>
  8021b6:	83 c4 18             	add    $0x18,%esp
}
  8021b9:	c9                   	leave  
  8021ba:	c3                   	ret    

008021bb <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  8021bb:	55                   	push   %ebp
  8021bc:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  8021be:	6a 00                	push   $0x0
  8021c0:	6a 00                	push   $0x0
  8021c2:	6a 00                	push   $0x0
  8021c4:	6a 00                	push   $0x0
  8021c6:	6a 00                	push   $0x0
  8021c8:	6a 25                	push   $0x25
  8021ca:	e8 ca fb ff ff       	call   801d99 <syscall>
  8021cf:	83 c4 18             	add    $0x18,%esp
  8021d2:	a3 b8 40 98 00       	mov    %eax,0x9840b8
	return uheapPlaceStrategy ;
  8021d7:	a1 b8 40 98 00       	mov    0x9840b8,%eax
}
  8021dc:	c9                   	leave  
  8021dd:	c3                   	ret    

008021de <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  8021de:	55                   	push   %ebp
  8021df:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8021e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8021e4:	a3 b8 40 98 00       	mov    %eax,0x9840b8
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8021e9:	6a 00                	push   $0x0
  8021eb:	6a 00                	push   $0x0
  8021ed:	6a 00                	push   $0x0
  8021ef:	6a 00                	push   $0x0
  8021f1:	ff 75 08             	pushl  0x8(%ebp)
  8021f4:	6a 26                	push   $0x26
  8021f6:	e8 9e fb ff ff       	call   801d99 <syscall>
  8021fb:	83 c4 18             	add    $0x18,%esp
	return ;
  8021fe:	90                   	nop
}
  8021ff:	c9                   	leave  
  802200:	c3                   	ret    

00802201 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  802201:	55                   	push   %ebp
  802202:	89 e5                	mov    %esp,%ebp
  802204:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  802205:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802208:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80220b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80220e:	8b 45 08             	mov    0x8(%ebp),%eax
  802211:	6a 00                	push   $0x0
  802213:	53                   	push   %ebx
  802214:	51                   	push   %ecx
  802215:	52                   	push   %edx
  802216:	50                   	push   %eax
  802217:	6a 27                	push   $0x27
  802219:	e8 7b fb ff ff       	call   801d99 <syscall>
  80221e:	83 c4 18             	add    $0x18,%esp
}
  802221:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802224:	c9                   	leave  
  802225:	c3                   	ret    

00802226 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  802226:	55                   	push   %ebp
  802227:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  802229:	8b 55 0c             	mov    0xc(%ebp),%edx
  80222c:	8b 45 08             	mov    0x8(%ebp),%eax
  80222f:	6a 00                	push   $0x0
  802231:	6a 00                	push   $0x0
  802233:	6a 00                	push   $0x0
  802235:	52                   	push   %edx
  802236:	50                   	push   %eax
  802237:	6a 28                	push   $0x28
  802239:	e8 5b fb ff ff       	call   801d99 <syscall>
  80223e:	83 c4 18             	add    $0x18,%esp
}
  802241:	c9                   	leave  
  802242:	c3                   	ret    

00802243 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  802243:	55                   	push   %ebp
  802244:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  802246:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802249:	8b 55 0c             	mov    0xc(%ebp),%edx
  80224c:	8b 45 08             	mov    0x8(%ebp),%eax
  80224f:	6a 00                	push   $0x0
  802251:	51                   	push   %ecx
  802252:	ff 75 10             	pushl  0x10(%ebp)
  802255:	52                   	push   %edx
  802256:	50                   	push   %eax
  802257:	6a 29                	push   $0x29
  802259:	e8 3b fb ff ff       	call   801d99 <syscall>
  80225e:	83 c4 18             	add    $0x18,%esp
}
  802261:	c9                   	leave  
  802262:	c3                   	ret    

00802263 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  802263:	55                   	push   %ebp
  802264:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  802266:	6a 00                	push   $0x0
  802268:	6a 00                	push   $0x0
  80226a:	ff 75 10             	pushl  0x10(%ebp)
  80226d:	ff 75 0c             	pushl  0xc(%ebp)
  802270:	ff 75 08             	pushl  0x8(%ebp)
  802273:	6a 12                	push   $0x12
  802275:	e8 1f fb ff ff       	call   801d99 <syscall>
  80227a:	83 c4 18             	add    $0x18,%esp
	return ;
  80227d:	90                   	nop
}
  80227e:	c9                   	leave  
  80227f:	c3                   	ret    

00802280 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  802280:	55                   	push   %ebp
  802281:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  802283:	8b 55 0c             	mov    0xc(%ebp),%edx
  802286:	8b 45 08             	mov    0x8(%ebp),%eax
  802289:	6a 00                	push   $0x0
  80228b:	6a 00                	push   $0x0
  80228d:	6a 00                	push   $0x0
  80228f:	52                   	push   %edx
  802290:	50                   	push   %eax
  802291:	6a 2a                	push   $0x2a
  802293:	e8 01 fb ff ff       	call   801d99 <syscall>
  802298:	83 c4 18             	add    $0x18,%esp
	return;
  80229b:	90                   	nop
}
  80229c:	c9                   	leave  
  80229d:	c3                   	ret    

0080229e <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  80229e:	55                   	push   %ebp
  80229f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  8022a1:	6a 00                	push   $0x0
  8022a3:	6a 00                	push   $0x0
  8022a5:	6a 00                	push   $0x0
  8022a7:	6a 00                	push   $0x0
  8022a9:	6a 00                	push   $0x0
  8022ab:	6a 2b                	push   $0x2b
  8022ad:	e8 e7 fa ff ff       	call   801d99 <syscall>
  8022b2:	83 c4 18             	add    $0x18,%esp
}
  8022b5:	c9                   	leave  
  8022b6:	c3                   	ret    

008022b7 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  8022b7:	55                   	push   %ebp
  8022b8:	89 e5                	mov    %esp,%ebp
  8022ba:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  8022bd:	83 ec 04             	sub    $0x4,%esp
  8022c0:	68 78 34 80 00       	push   $0x803478
  8022c5:	68 0a 01 00 00       	push   $0x10a
  8022ca:	68 88 34 80 00       	push   $0x803488
  8022cf:	e8 39 e1 ff ff       	call   80040d <_panic>

008022d4 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  8022d4:	55                   	push   %ebp
  8022d5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  8022d7:	6a 00                	push   $0x0
  8022d9:	6a 00                	push   $0x0
  8022db:	6a 00                	push   $0x0
  8022dd:	ff 75 0c             	pushl  0xc(%ebp)
  8022e0:	ff 75 08             	pushl  0x8(%ebp)
  8022e3:	6a 33                	push   $0x33
  8022e5:	e8 af fa ff ff       	call   801d99 <syscall>
  8022ea:	83 c4 18             	add    $0x18,%esp
	return;
  8022ed:	90                   	nop
}
  8022ee:	c9                   	leave  
  8022ef:	c3                   	ret    

008022f0 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  8022f0:	55                   	push   %ebp
  8022f1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  8022f3:	6a 00                	push   $0x0
  8022f5:	6a 00                	push   $0x0
  8022f7:	6a 00                	push   $0x0
  8022f9:	ff 75 0c             	pushl  0xc(%ebp)
  8022fc:	ff 75 08             	pushl  0x8(%ebp)
  8022ff:	6a 34                	push   $0x34
  802301:	e8 93 fa ff ff       	call   801d99 <syscall>
  802306:	83 c4 18             	add    $0x18,%esp
	return ;
  802309:	90                   	nop
}
  80230a:	c9                   	leave  
  80230b:	c3                   	ret    

0080230c <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  80230c:	55                   	push   %ebp
  80230d:	89 e5                	mov    %esp,%ebp
  80230f:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802312:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  802319:	eb 36                	jmp    802351 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  80231b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80231e:	c1 e0 04             	shl    $0x4,%eax
  802321:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802326:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  80232c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80232f:	c1 e0 04             	shl    $0x4,%eax
  802332:	05 e4 40 a0 00       	add    $0xa040e4,%eax
  802337:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  80233d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802340:	c1 e0 04             	shl    $0x4,%eax
  802343:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802348:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  80234e:	ff 45 fc             	incl   -0x4(%ebp)
  802351:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  802355:	7e c4                	jle    80231b <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802357:	90                   	nop
  802358:	c9                   	leave  
  802359:	c3                   	ret    

0080235a <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  80235a:	55                   	push   %ebp
  80235b:	89 e5                	mov    %esp,%ebp
  80235d:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802360:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802367:	eb 24                	jmp    80238d <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802369:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80236c:	c1 e0 04             	shl    $0x4,%eax
  80236f:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802374:	8b 00                	mov    (%eax),%eax
  802376:	83 ec 04             	sub    $0x4,%esp
  802379:	50                   	push   %eax
  80237a:	ff 75 f4             	pushl  -0xc(%ebp)
  80237d:	68 98 34 80 00       	push   $0x803498
  802382:	e8 54 e3 ff ff       	call   8006db <cprintf>
  802387:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  80238a:	ff 45 f4             	incl   -0xc(%ebp)
  80238d:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802391:	7e d6                	jle    802369 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802393:	90                   	nop
  802394:	c9                   	leave  
  802395:	c3                   	ret    

00802396 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  802396:	55                   	push   %ebp
  802397:	89 e5                	mov    %esp,%ebp
  802399:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  80239c:	8b 45 08             	mov    0x8(%ebp),%eax
  80239f:	83 e8 0a             	sub    $0xa,%eax
  8023a2:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  8023a5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8023a8:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  8023ab:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8023ae:	8a 00                	mov    (%eax),%al
  8023b0:	0f b6 c0             	movzbl %al,%eax
  8023b3:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  8023b6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8023b9:	ba 01 00 00 00       	mov    $0x1,%edx
  8023be:	88 c1                	mov    %al,%cl
  8023c0:	d3 e2                	shl    %cl,%edx
  8023c2:	89 d0                	mov    %edx,%eax

}
  8023c4:	c9                   	leave  
  8023c5:	c3                   	ret    

008023c6 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  8023c6:	55                   	push   %ebp
  8023c7:	89 e5                	mov    %esp,%ebp
  8023c9:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  8023cc:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8023d0:	75 0a                	jne    8023dc <alloc_block+0x16>
  8023d2:	b8 00 00 00 00       	mov    $0x0,%eax
  8023d7:	e9 9e 04 00 00       	jmp    80287a <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  8023dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8023df:	83 c0 0a             	add    $0xa,%eax
  8023e2:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  8023e5:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  8023ec:	eb 1e                	jmp    80240c <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  8023ee:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023f1:	ba 01 00 00 00       	mov    $0x1,%edx
  8023f6:	88 c1                	mov    %al,%cl
  8023f8:	d3 e2                	shl    %cl,%edx
  8023fa:	89 d0                	mov    %edx,%eax
  8023fc:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8023ff:	72 08                	jb     802409 <alloc_block+0x43>
			level=i;
  802401:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802404:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802407:	eb 09                	jmp    802412 <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802409:	ff 45 f0             	incl   -0x10(%ebp)
  80240c:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802410:	7e dc                	jle    8023ee <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  802412:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802419:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80241c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  80241f:	eb 23                	jmp    802444 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  802421:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802424:	c1 e0 04             	shl    $0x4,%eax
  802427:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  80242c:	8b 00                	mov    (%eax),%eax
  80242e:	85 c0                	test   %eax,%eax
  802430:	74 0f                	je     802441 <alloc_block+0x7b>
			found = 1;
  802432:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  802439:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80243c:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  80243f:	eb 09                	jmp    80244a <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802441:	ff 45 e4             	incl   -0x1c(%ebp)
  802444:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  802448:	7e d7                	jle    802421 <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  80244a:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80244e:	0f 85 4e 03 00 00    	jne    8027a2 <alloc_block+0x3dc>

		void *address = create_buddy_space();
  802454:	e8 f7 f2 ff ff       	call   801750 <create_buddy_space>
  802459:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  80245c:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802460:	75 0a                	jne    80246c <alloc_block+0xa6>
  802462:	b8 00 00 00 00       	mov    $0x0,%eax
  802467:	e9 0e 04 00 00       	jmp    80287a <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  80246c:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80246f:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  802472:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802475:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802478:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80247b:	05 00 08 00 00       	add    $0x800,%eax
  802480:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  802483:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802486:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  802489:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80248c:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  802490:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802493:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  802496:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802499:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  80249d:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8024a0:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  8024a3:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  8024a7:	75 14                	jne    8024bd <alloc_block+0xf7>
  8024a9:	83 ec 04             	sub    $0x4,%esp
  8024ac:	68 a8 34 80 00       	push   $0x8034a8
  8024b1:	6a 5a                	push   $0x5a
  8024b3:	68 cb 34 80 00       	push   $0x8034cb
  8024b8:	e8 50 df ff ff       	call   80040d <_panic>
  8024bd:	8b 15 90 41 a0 00    	mov    0xa04190,%edx
  8024c3:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8024c6:	89 50 02             	mov    %edx,0x2(%eax)
  8024c9:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8024cc:	8b 40 02             	mov    0x2(%eax),%eax
  8024cf:	85 c0                	test   %eax,%eax
  8024d1:	74 0d                	je     8024e0 <alloc_block+0x11a>
  8024d3:	a1 90 41 a0 00       	mov    0xa04190,%eax
  8024d8:	8b 55 cc             	mov    -0x34(%ebp),%edx
  8024db:	89 50 06             	mov    %edx,0x6(%eax)
  8024de:	eb 08                	jmp    8024e8 <alloc_block+0x122>
  8024e0:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8024e3:	a3 94 41 a0 00       	mov    %eax,0xa04194
  8024e8:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8024eb:	a3 90 41 a0 00       	mov    %eax,0xa04190
  8024f0:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8024f3:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8024fa:	a1 9c 41 a0 00       	mov    0xa0419c,%eax
  8024ff:	40                   	inc    %eax
  802500:	a3 9c 41 a0 00       	mov    %eax,0xa0419c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  802505:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802509:	75 14                	jne    80251f <alloc_block+0x159>
  80250b:	83 ec 04             	sub    $0x4,%esp
  80250e:	68 a8 34 80 00       	push   $0x8034a8
  802513:	6a 5b                	push   $0x5b
  802515:	68 cb 34 80 00       	push   $0x8034cb
  80251a:	e8 ee de ff ff       	call   80040d <_panic>
  80251f:	8b 15 90 41 a0 00    	mov    0xa04190,%edx
  802525:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802528:	89 50 02             	mov    %edx,0x2(%eax)
  80252b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80252e:	8b 40 02             	mov    0x2(%eax),%eax
  802531:	85 c0                	test   %eax,%eax
  802533:	74 0d                	je     802542 <alloc_block+0x17c>
  802535:	a1 90 41 a0 00       	mov    0xa04190,%eax
  80253a:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  80253d:	89 50 06             	mov    %edx,0x6(%eax)
  802540:	eb 08                	jmp    80254a <alloc_block+0x184>
  802542:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802545:	a3 94 41 a0 00       	mov    %eax,0xa04194
  80254a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80254d:	a3 90 41 a0 00       	mov    %eax,0xa04190
  802552:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802555:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80255c:	a1 9c 41 a0 00       	mov    0xa0419c,%eax
  802561:	40                   	inc    %eax
  802562:	a3 9c 41 a0 00       	mov    %eax,0xa0419c
		first_free_level=BUDDY_UPPER_LEVEL;
  802567:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  80256e:	e9 2f 02 00 00       	jmp    8027a2 <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  802573:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802576:	c1 e0 04             	shl    $0x4,%eax
  802579:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  80257e:	8b 00                	mov    (%eax),%eax
  802580:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  802583:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802587:	75 14                	jne    80259d <alloc_block+0x1d7>
  802589:	83 ec 04             	sub    $0x4,%esp
  80258c:	68 e3 34 80 00       	push   $0x8034e3
  802591:	6a 62                	push   $0x62
  802593:	68 cb 34 80 00       	push   $0x8034cb
  802598:	e8 70 de ff ff       	call   80040d <_panic>
  80259d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025a0:	8b 40 02             	mov    0x2(%eax),%eax
  8025a3:	85 c0                	test   %eax,%eax
  8025a5:	74 11                	je     8025b8 <alloc_block+0x1f2>
  8025a7:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025aa:	8b 40 02             	mov    0x2(%eax),%eax
  8025ad:	8b 55 c8             	mov    -0x38(%ebp),%edx
  8025b0:	8b 52 06             	mov    0x6(%edx),%edx
  8025b3:	89 50 06             	mov    %edx,0x6(%eax)
  8025b6:	eb 14                	jmp    8025cc <alloc_block+0x206>
  8025b8:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025bb:	8b 40 06             	mov    0x6(%eax),%eax
  8025be:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8025c1:	c1 e2 04             	shl    $0x4,%edx
  8025c4:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  8025ca:	89 02                	mov    %eax,(%edx)
  8025cc:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025cf:	8b 40 06             	mov    0x6(%eax),%eax
  8025d2:	85 c0                	test   %eax,%eax
  8025d4:	74 11                	je     8025e7 <alloc_block+0x221>
  8025d6:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025d9:	8b 40 06             	mov    0x6(%eax),%eax
  8025dc:	8b 55 c8             	mov    -0x38(%ebp),%edx
  8025df:	8b 52 02             	mov    0x2(%edx),%edx
  8025e2:	89 50 02             	mov    %edx,0x2(%eax)
  8025e5:	eb 14                	jmp    8025fb <alloc_block+0x235>
  8025e7:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025ea:	8b 40 02             	mov    0x2(%eax),%eax
  8025ed:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8025f0:	c1 e2 04             	shl    $0x4,%edx
  8025f3:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  8025f9:	89 02                	mov    %eax,(%edx)
  8025fb:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025fe:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802605:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802608:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80260f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802612:	c1 e0 04             	shl    $0x4,%eax
  802615:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  80261a:	8b 00                	mov    (%eax),%eax
  80261c:	8d 50 ff             	lea    -0x1(%eax),%edx
  80261f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802622:	c1 e0 04             	shl    $0x4,%eax
  802625:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  80262a:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  80262c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80262f:	48                   	dec    %eax
  802630:	ba 01 00 00 00       	mov    $0x1,%edx
  802635:	88 c1                	mov    %al,%cl
  802637:	d3 e2                	shl    %cl,%edx
  802639:	89 d0                	mov    %edx,%eax
  80263b:	89 c2                	mov    %eax,%edx
  80263d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802640:	31 d0                	xor    %edx,%eax
  802642:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  802645:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802648:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  80264b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80264e:	8d 50 ff             	lea    -0x1(%eax),%edx
  802651:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802654:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  802656:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802659:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  80265d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802660:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802664:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802667:	8d 50 ff             	lea    -0x1(%eax),%edx
  80266a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80266d:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  80266f:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802673:	75 14                	jne    802689 <alloc_block+0x2c3>
  802675:	83 ec 04             	sub    $0x4,%esp
  802678:	68 a8 34 80 00       	push   $0x8034a8
  80267d:	6a 69                	push   $0x69
  80267f:	68 cb 34 80 00       	push   $0x8034cb
  802684:	e8 84 dd ff ff       	call   80040d <_panic>
  802689:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80268c:	48                   	dec    %eax
  80268d:	c1 e0 04             	shl    $0x4,%eax
  802690:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802695:	8b 10                	mov    (%eax),%edx
  802697:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80269a:	89 50 02             	mov    %edx,0x2(%eax)
  80269d:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8026a0:	8b 40 02             	mov    0x2(%eax),%eax
  8026a3:	85 c0                	test   %eax,%eax
  8026a5:	74 16                	je     8026bd <alloc_block+0x2f7>
  8026a7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026aa:	48                   	dec    %eax
  8026ab:	c1 e0 04             	shl    $0x4,%eax
  8026ae:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  8026b3:	8b 00                	mov    (%eax),%eax
  8026b5:	8b 55 c0             	mov    -0x40(%ebp),%edx
  8026b8:	89 50 06             	mov    %edx,0x6(%eax)
  8026bb:	eb 12                	jmp    8026cf <alloc_block+0x309>
  8026bd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026c0:	48                   	dec    %eax
  8026c1:	c1 e0 04             	shl    $0x4,%eax
  8026c4:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  8026ca:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8026cd:	89 02                	mov    %eax,(%edx)
  8026cf:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026d2:	48                   	dec    %eax
  8026d3:	c1 e0 04             	shl    $0x4,%eax
  8026d6:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  8026dc:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8026df:	89 02                	mov    %eax,(%edx)
  8026e1:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8026e4:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8026eb:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026ee:	48                   	dec    %eax
  8026ef:	89 c2                	mov    %eax,%edx
  8026f1:	c1 e2 04             	shl    $0x4,%edx
  8026f4:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  8026fa:	8b 12                	mov    (%edx),%edx
  8026fc:	42                   	inc    %edx
  8026fd:	c1 e0 04             	shl    $0x4,%eax
  802700:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802705:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  802707:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  80270b:	75 14                	jne    802721 <alloc_block+0x35b>
  80270d:	83 ec 04             	sub    $0x4,%esp
  802710:	68 a8 34 80 00       	push   $0x8034a8
  802715:	6a 6a                	push   $0x6a
  802717:	68 cb 34 80 00       	push   $0x8034cb
  80271c:	e8 ec dc ff ff       	call   80040d <_panic>
  802721:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802724:	48                   	dec    %eax
  802725:	c1 e0 04             	shl    $0x4,%eax
  802728:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  80272d:	8b 10                	mov    (%eax),%edx
  80272f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802732:	89 50 02             	mov    %edx,0x2(%eax)
  802735:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802738:	8b 40 02             	mov    0x2(%eax),%eax
  80273b:	85 c0                	test   %eax,%eax
  80273d:	74 16                	je     802755 <alloc_block+0x38f>
  80273f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802742:	48                   	dec    %eax
  802743:	c1 e0 04             	shl    $0x4,%eax
  802746:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  80274b:	8b 00                	mov    (%eax),%eax
  80274d:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802750:	89 50 06             	mov    %edx,0x6(%eax)
  802753:	eb 12                	jmp    802767 <alloc_block+0x3a1>
  802755:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802758:	48                   	dec    %eax
  802759:	c1 e0 04             	shl    $0x4,%eax
  80275c:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  802762:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802765:	89 02                	mov    %eax,(%edx)
  802767:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80276a:	48                   	dec    %eax
  80276b:	c1 e0 04             	shl    $0x4,%eax
  80276e:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  802774:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802777:	89 02                	mov    %eax,(%edx)
  802779:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80277c:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802783:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802786:	48                   	dec    %eax
  802787:	89 c2                	mov    %eax,%edx
  802789:	c1 e2 04             	shl    $0x4,%edx
  80278c:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802792:	8b 12                	mov    (%edx),%edx
  802794:	42                   	inc    %edx
  802795:	c1 e0 04             	shl    $0x4,%eax
  802798:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  80279d:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  80279f:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  8027a2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8027a5:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8027a8:	0f 87 c5 fd ff ff    	ja     802573 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  8027ae:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8027b1:	c1 e0 04             	shl    $0x4,%eax
  8027b4:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  8027b9:	8b 00                	mov    (%eax),%eax
  8027bb:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  8027be:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  8027c2:	75 14                	jne    8027d8 <alloc_block+0x412>
  8027c4:	83 ec 04             	sub    $0x4,%esp
  8027c7:	68 e3 34 80 00       	push   $0x8034e3
  8027cc:	6a 6e                	push   $0x6e
  8027ce:	68 cb 34 80 00       	push   $0x8034cb
  8027d3:	e8 35 dc ff ff       	call   80040d <_panic>
  8027d8:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8027db:	8b 40 02             	mov    0x2(%eax),%eax
  8027de:	85 c0                	test   %eax,%eax
  8027e0:	74 11                	je     8027f3 <alloc_block+0x42d>
  8027e2:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8027e5:	8b 40 02             	mov    0x2(%eax),%eax
  8027e8:	8b 55 bc             	mov    -0x44(%ebp),%edx
  8027eb:	8b 52 06             	mov    0x6(%edx),%edx
  8027ee:	89 50 06             	mov    %edx,0x6(%eax)
  8027f1:	eb 14                	jmp    802807 <alloc_block+0x441>
  8027f3:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8027f6:	8b 40 06             	mov    0x6(%eax),%eax
  8027f9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8027fc:	c1 e2 04             	shl    $0x4,%edx
  8027ff:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  802805:	89 02                	mov    %eax,(%edx)
  802807:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80280a:	8b 40 06             	mov    0x6(%eax),%eax
  80280d:	85 c0                	test   %eax,%eax
  80280f:	74 11                	je     802822 <alloc_block+0x45c>
  802811:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802814:	8b 40 06             	mov    0x6(%eax),%eax
  802817:	8b 55 bc             	mov    -0x44(%ebp),%edx
  80281a:	8b 52 02             	mov    0x2(%edx),%edx
  80281d:	89 50 02             	mov    %edx,0x2(%eax)
  802820:	eb 14                	jmp    802836 <alloc_block+0x470>
  802822:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802825:	8b 40 02             	mov    0x2(%eax),%eax
  802828:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80282b:	c1 e2 04             	shl    $0x4,%edx
  80282e:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  802834:	89 02                	mov    %eax,(%edx)
  802836:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802839:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802840:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802843:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80284a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80284d:	c1 e0 04             	shl    $0x4,%eax
  802850:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802855:	8b 00                	mov    (%eax),%eax
  802857:	8d 50 ff             	lea    -0x1(%eax),%edx
  80285a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80285d:	c1 e0 04             	shl    $0x4,%eax
  802860:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802865:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  802867:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80286a:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  80286e:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802871:	83 c0 0a             	add    $0xa,%eax
  802874:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  802877:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  80287a:	c9                   	leave  
  80287b:	c3                   	ret    

0080287c <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  80287c:	55                   	push   %ebp
  80287d:	89 e5                	mov    %esp,%ebp
  80287f:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  802882:	8b 45 08             	mov    0x8(%ebp),%eax
  802885:	83 e8 0a             	sub    $0xa,%eax
  802888:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  80288b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80288e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  802891:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802894:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802898:	e9 1a 01 00 00       	jmp    8029b7 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  80289d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028a0:	83 c0 0a             	add    $0xa,%eax
  8028a3:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  8028a6:	ff 75 ec             	pushl  -0x14(%ebp)
  8028a9:	e8 e8 fa ff ff       	call   802396 <get_block_size>
  8028ae:	83 c4 04             	add    $0x4,%esp
  8028b1:	33 45 f4             	xor    -0xc(%ebp),%eax
  8028b4:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  8028b7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8028ba:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  8028bd:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028c0:	8a 40 01             	mov    0x1(%eax),%al
  8028c3:	3c 01                	cmp    $0x1,%al
  8028c5:	0f 85 f9 00 00 00    	jne    8029c4 <free_block+0x148>
  8028cb:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028ce:	8a 10                	mov    (%eax),%dl
  8028d0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028d3:	8a 00                	mov    (%eax),%al
  8028d5:	38 c2                	cmp    %al,%dl
  8028d7:	0f 85 e7 00 00 00    	jne    8029c4 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  8028dd:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8028e0:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8028e3:	73 06                	jae    8028eb <free_block+0x6f>
  8028e5:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8028e8:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  8028eb:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8028ef:	75 17                	jne    802908 <free_block+0x8c>
  8028f1:	83 ec 04             	sub    $0x4,%esp
  8028f4:	68 e3 34 80 00       	push   $0x8034e3
  8028f9:	68 83 00 00 00       	push   $0x83
  8028fe:	68 cb 34 80 00       	push   $0x8034cb
  802903:	e8 05 db ff ff       	call   80040d <_panic>
  802908:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80290b:	8b 40 02             	mov    0x2(%eax),%eax
  80290e:	85 c0                	test   %eax,%eax
  802910:	74 11                	je     802923 <free_block+0xa7>
  802912:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802915:	8b 40 02             	mov    0x2(%eax),%eax
  802918:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80291b:	8b 52 06             	mov    0x6(%edx),%edx
  80291e:	89 50 06             	mov    %edx,0x6(%eax)
  802921:	eb 19                	jmp    80293c <free_block+0xc0>
  802923:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802926:	8a 00                	mov    (%eax),%al
  802928:	0f b6 d0             	movzbl %al,%edx
  80292b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80292e:	8b 40 06             	mov    0x6(%eax),%eax
  802931:	c1 e2 04             	shl    $0x4,%edx
  802934:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  80293a:	89 02                	mov    %eax,(%edx)
  80293c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80293f:	8b 40 06             	mov    0x6(%eax),%eax
  802942:	85 c0                	test   %eax,%eax
  802944:	74 11                	je     802957 <free_block+0xdb>
  802946:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802949:	8b 40 06             	mov    0x6(%eax),%eax
  80294c:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80294f:	8b 52 02             	mov    0x2(%edx),%edx
  802952:	89 50 02             	mov    %edx,0x2(%eax)
  802955:	eb 19                	jmp    802970 <free_block+0xf4>
  802957:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80295a:	8a 00                	mov    (%eax),%al
  80295c:	0f b6 d0             	movzbl %al,%edx
  80295f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802962:	8b 40 02             	mov    0x2(%eax),%eax
  802965:	c1 e2 04             	shl    $0x4,%edx
  802968:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  80296e:	89 02                	mov    %eax,(%edx)
  802970:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802973:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80297a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80297d:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802984:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802987:	8a 00                	mov    (%eax),%al
  802989:	0f b6 c0             	movzbl %al,%eax
  80298c:	89 c2                	mov    %eax,%edx
  80298e:	c1 e2 04             	shl    $0x4,%edx
  802991:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802997:	8b 12                	mov    (%edx),%edx
  802999:	4a                   	dec    %edx
  80299a:	c1 e0 04             	shl    $0x4,%eax
  80299d:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  8029a2:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  8029a4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029a7:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  8029aa:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029ad:	8a 00                	mov    (%eax),%al
  8029af:	8d 50 01             	lea    0x1(%eax),%edx
  8029b2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029b5:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  8029b7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029ba:	8a 00                	mov    (%eax),%al
  8029bc:	3c 0b                	cmp    $0xb,%al
  8029be:	0f 86 d9 fe ff ff    	jbe    80289d <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  8029c4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029c7:	8a 00                	mov    (%eax),%al
  8029c9:	3c 0b                	cmp    $0xb,%al
  8029cb:	76 1c                	jbe    8029e9 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  8029cd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029d0:	83 c0 0a             	add    $0xa,%eax
  8029d3:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  8029d6:	83 ec 0c             	sub    $0xc,%esp
  8029d9:	ff 75 e0             	pushl  -0x20(%ebp)
  8029dc:	e8 b9 ed ff ff       	call   80179a <delete_buddy_space>
  8029e1:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  8029e4:	e9 af 00 00 00       	jmp    802a98 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  8029e9:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8029ed:	75 17                	jne    802a06 <free_block+0x18a>
  8029ef:	83 ec 04             	sub    $0x4,%esp
  8029f2:	68 a8 34 80 00       	push   $0x8034a8
  8029f7:	68 8d 00 00 00       	push   $0x8d
  8029fc:	68 cb 34 80 00       	push   $0x8034cb
  802a01:	e8 07 da ff ff       	call   80040d <_panic>
  802a06:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a09:	8a 00                	mov    (%eax),%al
  802a0b:	0f b6 c0             	movzbl %al,%eax
  802a0e:	c1 e0 04             	shl    $0x4,%eax
  802a11:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802a16:	8b 10                	mov    (%eax),%edx
  802a18:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a1b:	89 50 02             	mov    %edx,0x2(%eax)
  802a1e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a21:	8b 40 02             	mov    0x2(%eax),%eax
  802a24:	85 c0                	test   %eax,%eax
  802a26:	74 1a                	je     802a42 <free_block+0x1c6>
  802a28:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a2b:	8a 00                	mov    (%eax),%al
  802a2d:	0f b6 c0             	movzbl %al,%eax
  802a30:	c1 e0 04             	shl    $0x4,%eax
  802a33:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802a38:	8b 00                	mov    (%eax),%eax
  802a3a:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802a3d:	89 50 06             	mov    %edx,0x6(%eax)
  802a40:	eb 16                	jmp    802a58 <free_block+0x1dc>
  802a42:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a45:	8a 00                	mov    (%eax),%al
  802a47:	0f b6 c0             	movzbl %al,%eax
  802a4a:	c1 e0 04             	shl    $0x4,%eax
  802a4d:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  802a53:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a56:	89 02                	mov    %eax,(%edx)
  802a58:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a5b:	8a 00                	mov    (%eax),%al
  802a5d:	0f b6 c0             	movzbl %al,%eax
  802a60:	c1 e0 04             	shl    $0x4,%eax
  802a63:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  802a69:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a6c:	89 02                	mov    %eax,(%edx)
  802a6e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a71:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802a78:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a7b:	8a 00                	mov    (%eax),%al
  802a7d:	0f b6 c0             	movzbl %al,%eax
  802a80:	89 c2                	mov    %eax,%edx
  802a82:	c1 e2 04             	shl    $0x4,%edx
  802a85:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802a8b:	8b 12                	mov    (%edx),%edx
  802a8d:	42                   	inc    %edx
  802a8e:	c1 e0 04             	shl    $0x4,%eax
  802a91:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802a96:	89 10                	mov    %edx,(%eax)
}
  802a98:	90                   	nop
  802a99:	c9                   	leave  
  802a9a:	c3                   	ret    

00802a9b <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  802a9b:	55                   	push   %ebp
  802a9c:	89 e5                	mov    %esp,%ebp
  802a9e:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  802aa1:	83 ec 04             	sub    $0x4,%esp
  802aa4:	68 04 35 80 00       	push   $0x803504
  802aa9:	68 9c 00 00 00       	push   $0x9c
  802aae:	68 cb 34 80 00       	push   $0x8034cb
  802ab3:	e8 55 d9 ff ff       	call   80040d <_panic>

00802ab8 <__udivdi3>:
  802ab8:	55                   	push   %ebp
  802ab9:	57                   	push   %edi
  802aba:	56                   	push   %esi
  802abb:	53                   	push   %ebx
  802abc:	83 ec 1c             	sub    $0x1c,%esp
  802abf:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  802ac3:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  802ac7:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802acb:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  802acf:	89 ca                	mov    %ecx,%edx
  802ad1:	89 f8                	mov    %edi,%eax
  802ad3:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  802ad7:	85 f6                	test   %esi,%esi
  802ad9:	75 2d                	jne    802b08 <__udivdi3+0x50>
  802adb:	39 cf                	cmp    %ecx,%edi
  802add:	77 65                	ja     802b44 <__udivdi3+0x8c>
  802adf:	89 fd                	mov    %edi,%ebp
  802ae1:	85 ff                	test   %edi,%edi
  802ae3:	75 0b                	jne    802af0 <__udivdi3+0x38>
  802ae5:	b8 01 00 00 00       	mov    $0x1,%eax
  802aea:	31 d2                	xor    %edx,%edx
  802aec:	f7 f7                	div    %edi
  802aee:	89 c5                	mov    %eax,%ebp
  802af0:	31 d2                	xor    %edx,%edx
  802af2:	89 c8                	mov    %ecx,%eax
  802af4:	f7 f5                	div    %ebp
  802af6:	89 c1                	mov    %eax,%ecx
  802af8:	89 d8                	mov    %ebx,%eax
  802afa:	f7 f5                	div    %ebp
  802afc:	89 cf                	mov    %ecx,%edi
  802afe:	89 fa                	mov    %edi,%edx
  802b00:	83 c4 1c             	add    $0x1c,%esp
  802b03:	5b                   	pop    %ebx
  802b04:	5e                   	pop    %esi
  802b05:	5f                   	pop    %edi
  802b06:	5d                   	pop    %ebp
  802b07:	c3                   	ret    
  802b08:	39 ce                	cmp    %ecx,%esi
  802b0a:	77 28                	ja     802b34 <__udivdi3+0x7c>
  802b0c:	0f bd fe             	bsr    %esi,%edi
  802b0f:	83 f7 1f             	xor    $0x1f,%edi
  802b12:	75 40                	jne    802b54 <__udivdi3+0x9c>
  802b14:	39 ce                	cmp    %ecx,%esi
  802b16:	72 0a                	jb     802b22 <__udivdi3+0x6a>
  802b18:	3b 44 24 08          	cmp    0x8(%esp),%eax
  802b1c:	0f 87 9e 00 00 00    	ja     802bc0 <__udivdi3+0x108>
  802b22:	b8 01 00 00 00       	mov    $0x1,%eax
  802b27:	89 fa                	mov    %edi,%edx
  802b29:	83 c4 1c             	add    $0x1c,%esp
  802b2c:	5b                   	pop    %ebx
  802b2d:	5e                   	pop    %esi
  802b2e:	5f                   	pop    %edi
  802b2f:	5d                   	pop    %ebp
  802b30:	c3                   	ret    
  802b31:	8d 76 00             	lea    0x0(%esi),%esi
  802b34:	31 ff                	xor    %edi,%edi
  802b36:	31 c0                	xor    %eax,%eax
  802b38:	89 fa                	mov    %edi,%edx
  802b3a:	83 c4 1c             	add    $0x1c,%esp
  802b3d:	5b                   	pop    %ebx
  802b3e:	5e                   	pop    %esi
  802b3f:	5f                   	pop    %edi
  802b40:	5d                   	pop    %ebp
  802b41:	c3                   	ret    
  802b42:	66 90                	xchg   %ax,%ax
  802b44:	89 d8                	mov    %ebx,%eax
  802b46:	f7 f7                	div    %edi
  802b48:	31 ff                	xor    %edi,%edi
  802b4a:	89 fa                	mov    %edi,%edx
  802b4c:	83 c4 1c             	add    $0x1c,%esp
  802b4f:	5b                   	pop    %ebx
  802b50:	5e                   	pop    %esi
  802b51:	5f                   	pop    %edi
  802b52:	5d                   	pop    %ebp
  802b53:	c3                   	ret    
  802b54:	bd 20 00 00 00       	mov    $0x20,%ebp
  802b59:	89 eb                	mov    %ebp,%ebx
  802b5b:	29 fb                	sub    %edi,%ebx
  802b5d:	89 f9                	mov    %edi,%ecx
  802b5f:	d3 e6                	shl    %cl,%esi
  802b61:	89 c5                	mov    %eax,%ebp
  802b63:	88 d9                	mov    %bl,%cl
  802b65:	d3 ed                	shr    %cl,%ebp
  802b67:	89 e9                	mov    %ebp,%ecx
  802b69:	09 f1                	or     %esi,%ecx
  802b6b:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  802b6f:	89 f9                	mov    %edi,%ecx
  802b71:	d3 e0                	shl    %cl,%eax
  802b73:	89 c5                	mov    %eax,%ebp
  802b75:	89 d6                	mov    %edx,%esi
  802b77:	88 d9                	mov    %bl,%cl
  802b79:	d3 ee                	shr    %cl,%esi
  802b7b:	89 f9                	mov    %edi,%ecx
  802b7d:	d3 e2                	shl    %cl,%edx
  802b7f:	8b 44 24 08          	mov    0x8(%esp),%eax
  802b83:	88 d9                	mov    %bl,%cl
  802b85:	d3 e8                	shr    %cl,%eax
  802b87:	09 c2                	or     %eax,%edx
  802b89:	89 d0                	mov    %edx,%eax
  802b8b:	89 f2                	mov    %esi,%edx
  802b8d:	f7 74 24 0c          	divl   0xc(%esp)
  802b91:	89 d6                	mov    %edx,%esi
  802b93:	89 c3                	mov    %eax,%ebx
  802b95:	f7 e5                	mul    %ebp
  802b97:	39 d6                	cmp    %edx,%esi
  802b99:	72 19                	jb     802bb4 <__udivdi3+0xfc>
  802b9b:	74 0b                	je     802ba8 <__udivdi3+0xf0>
  802b9d:	89 d8                	mov    %ebx,%eax
  802b9f:	31 ff                	xor    %edi,%edi
  802ba1:	e9 58 ff ff ff       	jmp    802afe <__udivdi3+0x46>
  802ba6:	66 90                	xchg   %ax,%ax
  802ba8:	8b 54 24 08          	mov    0x8(%esp),%edx
  802bac:	89 f9                	mov    %edi,%ecx
  802bae:	d3 e2                	shl    %cl,%edx
  802bb0:	39 c2                	cmp    %eax,%edx
  802bb2:	73 e9                	jae    802b9d <__udivdi3+0xe5>
  802bb4:	8d 43 ff             	lea    -0x1(%ebx),%eax
  802bb7:	31 ff                	xor    %edi,%edi
  802bb9:	e9 40 ff ff ff       	jmp    802afe <__udivdi3+0x46>
  802bbe:	66 90                	xchg   %ax,%ax
  802bc0:	31 c0                	xor    %eax,%eax
  802bc2:	e9 37 ff ff ff       	jmp    802afe <__udivdi3+0x46>
  802bc7:	90                   	nop

00802bc8 <__umoddi3>:
  802bc8:	55                   	push   %ebp
  802bc9:	57                   	push   %edi
  802bca:	56                   	push   %esi
  802bcb:	53                   	push   %ebx
  802bcc:	83 ec 1c             	sub    $0x1c,%esp
  802bcf:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  802bd3:	8b 74 24 34          	mov    0x34(%esp),%esi
  802bd7:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802bdb:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  802bdf:	89 44 24 0c          	mov    %eax,0xc(%esp)
  802be3:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  802be7:	89 f3                	mov    %esi,%ebx
  802be9:	89 fa                	mov    %edi,%edx
  802beb:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802bef:	89 34 24             	mov    %esi,(%esp)
  802bf2:	85 c0                	test   %eax,%eax
  802bf4:	75 1a                	jne    802c10 <__umoddi3+0x48>
  802bf6:	39 f7                	cmp    %esi,%edi
  802bf8:	0f 86 a2 00 00 00    	jbe    802ca0 <__umoddi3+0xd8>
  802bfe:	89 c8                	mov    %ecx,%eax
  802c00:	89 f2                	mov    %esi,%edx
  802c02:	f7 f7                	div    %edi
  802c04:	89 d0                	mov    %edx,%eax
  802c06:	31 d2                	xor    %edx,%edx
  802c08:	83 c4 1c             	add    $0x1c,%esp
  802c0b:	5b                   	pop    %ebx
  802c0c:	5e                   	pop    %esi
  802c0d:	5f                   	pop    %edi
  802c0e:	5d                   	pop    %ebp
  802c0f:	c3                   	ret    
  802c10:	39 f0                	cmp    %esi,%eax
  802c12:	0f 87 ac 00 00 00    	ja     802cc4 <__umoddi3+0xfc>
  802c18:	0f bd e8             	bsr    %eax,%ebp
  802c1b:	83 f5 1f             	xor    $0x1f,%ebp
  802c1e:	0f 84 ac 00 00 00    	je     802cd0 <__umoddi3+0x108>
  802c24:	bf 20 00 00 00       	mov    $0x20,%edi
  802c29:	29 ef                	sub    %ebp,%edi
  802c2b:	89 fe                	mov    %edi,%esi
  802c2d:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  802c31:	89 e9                	mov    %ebp,%ecx
  802c33:	d3 e0                	shl    %cl,%eax
  802c35:	89 d7                	mov    %edx,%edi
  802c37:	89 f1                	mov    %esi,%ecx
  802c39:	d3 ef                	shr    %cl,%edi
  802c3b:	09 c7                	or     %eax,%edi
  802c3d:	89 e9                	mov    %ebp,%ecx
  802c3f:	d3 e2                	shl    %cl,%edx
  802c41:	89 14 24             	mov    %edx,(%esp)
  802c44:	89 d8                	mov    %ebx,%eax
  802c46:	d3 e0                	shl    %cl,%eax
  802c48:	89 c2                	mov    %eax,%edx
  802c4a:	8b 44 24 08          	mov    0x8(%esp),%eax
  802c4e:	d3 e0                	shl    %cl,%eax
  802c50:	89 44 24 04          	mov    %eax,0x4(%esp)
  802c54:	8b 44 24 08          	mov    0x8(%esp),%eax
  802c58:	89 f1                	mov    %esi,%ecx
  802c5a:	d3 e8                	shr    %cl,%eax
  802c5c:	09 d0                	or     %edx,%eax
  802c5e:	d3 eb                	shr    %cl,%ebx
  802c60:	89 da                	mov    %ebx,%edx
  802c62:	f7 f7                	div    %edi
  802c64:	89 d3                	mov    %edx,%ebx
  802c66:	f7 24 24             	mull   (%esp)
  802c69:	89 c6                	mov    %eax,%esi
  802c6b:	89 d1                	mov    %edx,%ecx
  802c6d:	39 d3                	cmp    %edx,%ebx
  802c6f:	0f 82 87 00 00 00    	jb     802cfc <__umoddi3+0x134>
  802c75:	0f 84 91 00 00 00    	je     802d0c <__umoddi3+0x144>
  802c7b:	8b 54 24 04          	mov    0x4(%esp),%edx
  802c7f:	29 f2                	sub    %esi,%edx
  802c81:	19 cb                	sbb    %ecx,%ebx
  802c83:	89 d8                	mov    %ebx,%eax
  802c85:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  802c89:	d3 e0                	shl    %cl,%eax
  802c8b:	89 e9                	mov    %ebp,%ecx
  802c8d:	d3 ea                	shr    %cl,%edx
  802c8f:	09 d0                	or     %edx,%eax
  802c91:	89 e9                	mov    %ebp,%ecx
  802c93:	d3 eb                	shr    %cl,%ebx
  802c95:	89 da                	mov    %ebx,%edx
  802c97:	83 c4 1c             	add    $0x1c,%esp
  802c9a:	5b                   	pop    %ebx
  802c9b:	5e                   	pop    %esi
  802c9c:	5f                   	pop    %edi
  802c9d:	5d                   	pop    %ebp
  802c9e:	c3                   	ret    
  802c9f:	90                   	nop
  802ca0:	89 fd                	mov    %edi,%ebp
  802ca2:	85 ff                	test   %edi,%edi
  802ca4:	75 0b                	jne    802cb1 <__umoddi3+0xe9>
  802ca6:	b8 01 00 00 00       	mov    $0x1,%eax
  802cab:	31 d2                	xor    %edx,%edx
  802cad:	f7 f7                	div    %edi
  802caf:	89 c5                	mov    %eax,%ebp
  802cb1:	89 f0                	mov    %esi,%eax
  802cb3:	31 d2                	xor    %edx,%edx
  802cb5:	f7 f5                	div    %ebp
  802cb7:	89 c8                	mov    %ecx,%eax
  802cb9:	f7 f5                	div    %ebp
  802cbb:	89 d0                	mov    %edx,%eax
  802cbd:	e9 44 ff ff ff       	jmp    802c06 <__umoddi3+0x3e>
  802cc2:	66 90                	xchg   %ax,%ax
  802cc4:	89 c8                	mov    %ecx,%eax
  802cc6:	89 f2                	mov    %esi,%edx
  802cc8:	83 c4 1c             	add    $0x1c,%esp
  802ccb:	5b                   	pop    %ebx
  802ccc:	5e                   	pop    %esi
  802ccd:	5f                   	pop    %edi
  802cce:	5d                   	pop    %ebp
  802ccf:	c3                   	ret    
  802cd0:	3b 04 24             	cmp    (%esp),%eax
  802cd3:	72 06                	jb     802cdb <__umoddi3+0x113>
  802cd5:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  802cd9:	77 0f                	ja     802cea <__umoddi3+0x122>
  802cdb:	89 f2                	mov    %esi,%edx
  802cdd:	29 f9                	sub    %edi,%ecx
  802cdf:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  802ce3:	89 14 24             	mov    %edx,(%esp)
  802ce6:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802cea:	8b 44 24 04          	mov    0x4(%esp),%eax
  802cee:	8b 14 24             	mov    (%esp),%edx
  802cf1:	83 c4 1c             	add    $0x1c,%esp
  802cf4:	5b                   	pop    %ebx
  802cf5:	5e                   	pop    %esi
  802cf6:	5f                   	pop    %edi
  802cf7:	5d                   	pop    %ebp
  802cf8:	c3                   	ret    
  802cf9:	8d 76 00             	lea    0x0(%esi),%esi
  802cfc:	2b 04 24             	sub    (%esp),%eax
  802cff:	19 fa                	sbb    %edi,%edx
  802d01:	89 d1                	mov    %edx,%ecx
  802d03:	89 c6                	mov    %eax,%esi
  802d05:	e9 71 ff ff ff       	jmp    802c7b <__umoddi3+0xb3>
  802d0a:	66 90                	xchg   %ax,%ax
  802d0c:	39 44 24 04          	cmp    %eax,0x4(%esp)
  802d10:	72 ea                	jb     802cfc <__umoddi3+0x134>
  802d12:	89 d9                	mov    %ebx,%ecx
  802d14:	e9 62 ff ff ff       	jmp    802c7b <__umoddi3+0xb3>
