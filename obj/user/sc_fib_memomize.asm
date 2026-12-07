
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
  8000bb:	68 a0 31 80 00       	push   $0x8031a0
  8000c0:	6a 19                	push   $0x19
  8000c2:	68 b8 31 80 00       	push   $0x8031b8
  8000c7:	e8 5d 03 00 00       	call   800429 <_panic>

	free(memo);
  8000cc:	83 ec 0c             	sub    $0xc,%esp
  8000cf:	ff 75 ec             	pushl  -0x14(%ebp)
  8000d2:	e8 5c 19 00 00       	call   801a33 <free>
  8000d7:	83 c4 10             	add    $0x10,%esp

	atomic_cprintf("Fibonacci #%d = %lld\n",index, res);
  8000da:	ff 75 e4             	pushl  -0x1c(%ebp)
  8000dd:	ff 75 e0             	pushl  -0x20(%ebp)
  8000e0:	ff 75 f0             	pushl  -0x10(%ebp)
  8000e3:	68 cf 31 80 00       	push   $0x8031cf
  8000e8:	e8 7c 06 00 00       	call   800769 <atomic_cprintf>
  8000ed:	83 c4 10             	add    $0x10,%esp
	//To indicate that it's completed successfully
	inctst();
  8000f0:	e8 4f 21 00 00       	call   802244 <inctst>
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
  8001b8:	e8 7f 1f 00 00       	call   80213c <sys_getenvindex>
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
  800229:	bb 63 33 80 00       	mov    $0x803363,%ebx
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
  800261:	e8 d6 20 00 00       	call   80233c <sys_utilities>
  800266:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800269:	e8 56 1c 00 00       	call   801ec4 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80026e:	83 ec 0c             	sub    $0xc,%esp
  800271:	68 00 32 80 00       	push   $0x803200
  800276:	e8 7c 04 00 00       	call   8006f7 <cprintf>
  80027b:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80027e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800281:	85 c0                	test   %eax,%eax
  800283:	74 58                	je     8002dd <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800285:	e8 d0 20 00 00       	call   80235a <sys_get_optimal_num_faults>
  80028a:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80028d:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800293:	bb c7 33 80 00       	mov    $0x8033c7,%ebx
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
  8002c0:	e8 77 20 00 00       	call   80233c <sys_utilities>
  8002c5:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8002c8:	83 ec 08             	sub    $0x8,%esp
  8002cb:	ff 75 dc             	pushl  -0x24(%ebp)
  8002ce:	68 28 32 80 00       	push   $0x803228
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
  8002f8:	68 4c 32 80 00       	push   $0x80324c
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
  800329:	68 78 32 80 00       	push   $0x803278
  80032e:	e8 c4 03 00 00       	call   8006f7 <cprintf>
  800333:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800336:	a1 20 40 80 00       	mov    0x804020,%eax
  80033b:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  800341:	83 ec 08             	sub    $0x8,%esp
  800344:	50                   	push   %eax
  800345:	68 d5 32 80 00       	push   $0x8032d5
  80034a:	e8 a8 03 00 00       	call   8006f7 <cprintf>
  80034f:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800352:	83 ec 0c             	sub    $0xc,%esp
  800355:	68 ee 32 80 00       	push   $0x8032ee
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
  800384:	68 0a 33 80 00       	push   $0x80330a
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
  80039d:	68 19 33 80 00       	push   $0x803319
  8003a2:	e8 50 03 00 00       	call   8006f7 <cprintf>
  8003a7:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  8003aa:	a1 20 40 80 00       	mov    0x804020,%eax
  8003af:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  8003b5:	83 ec 08             	sub    $0x8,%esp
  8003b8:	50                   	push   %eax
  8003b9:	68 20 33 80 00       	push   $0x803320
  8003be:	e8 34 03 00 00       	call   8006f7 <cprintf>
  8003c3:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  8003c6:	a1 20 40 80 00       	mov    0x804020,%eax
  8003cb:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  8003d1:	83 ec 08             	sub    $0x8,%esp
  8003d4:	50                   	push   %eax
  8003d5:	68 40 33 80 00       	push   $0x803340
  8003da:	e8 18 03 00 00       	call   8006f7 <cprintf>
  8003df:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8003e2:	83 ec 0c             	sub    $0xc,%esp
  8003e5:	68 00 32 80 00       	push   $0x803200
  8003ea:	e8 08 03 00 00       	call   8006f7 <cprintf>
  8003ef:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8003f2:	e8 e7 1a 00 00       	call   801ede <sys_unlock_cons>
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
  800410:	e8 f3 1c 00 00       	call   802108 <sys_destroy_env>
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
  800421:	e8 48 1d 00 00       	call   80216e <sys_exit_env>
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
  80044a:	68 2c 34 80 00       	push   $0x80342c
  80044f:	e8 a3 02 00 00       	call   8006f7 <cprintf>
  800454:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800457:	a1 04 40 80 00       	mov    0x804004,%eax
  80045c:	83 ec 0c             	sub    $0xc,%esp
  80045f:	ff 75 0c             	pushl  0xc(%ebp)
  800462:	ff 75 08             	pushl  0x8(%ebp)
  800465:	50                   	push   %eax
  800466:	68 34 34 80 00       	push   $0x803434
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
  80048c:	68 5c 34 80 00       	push   $0x80345c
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
  8004bb:	68 60 34 80 00       	push   $0x803460
  8004c0:	6a 26                	push   $0x26
  8004c2:	68 ac 34 80 00       	push   $0x8034ac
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
  800590:	68 b8 34 80 00       	push   $0x8034b8
  800595:	6a 3a                	push   $0x3a
  800597:	68 ac 34 80 00       	push   $0x8034ac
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
  800603:	68 0c 35 80 00       	push   $0x80350c
  800608:	6a 44                	push   $0x44
  80060a:	68 ac 34 80 00       	push   $0x8034ac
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
  800662:	e8 19 18 00 00       	call   801e80 <sys_cputs>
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
  8006e0:	e8 9b 17 00 00       	call   801e80 <sys_cputs>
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
  80076f:	e8 50 17 00 00       	call   801ec4 <sys_lock_cons>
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
  80078f:	e8 4a 17 00 00       	call   801ede <sys_unlock_cons>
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
  8007d9:	e8 42 27 00 00       	call   802f20 <__udivdi3>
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
  800829:	e8 02 28 00 00       	call   803030 <__umoddi3>
  80082e:	83 c4 10             	add    $0x10,%esp
  800831:	05 74 37 80 00       	add    $0x803774,%eax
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
  800984:	8b 04 85 98 37 80 00 	mov    0x803798(,%eax,4),%eax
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
  800a65:	8b 34 9d e0 35 80 00 	mov    0x8035e0(,%ebx,4),%esi
  800a6c:	85 f6                	test   %esi,%esi
  800a6e:	75 19                	jne    800a89 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800a70:	53                   	push   %ebx
  800a71:	68 85 37 80 00       	push   $0x803785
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
  800a8a:	68 8e 37 80 00       	push   $0x80378e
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
  800ab7:	be 91 37 80 00       	mov    $0x803791,%esi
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
  8015eb:	e8 d8 0d 00 00       	call   8023c8 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  8015f0:	e8 82 0c 00 00       	call   802277 <sys_get_uheap_strategy>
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
  801650:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801657:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  80165c:	74 1d                	je     80167b <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  80165e:	8b 45 08             	mov    0x8(%ebp),%eax
  801661:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801668:	8b 55 08             	mov    0x8(%ebp),%edx
  80166b:	8b 14 95 a0 41 98 00 	mov    0x9841a0(,%edx,4),%edx
  801672:	89 14 85 a0 41 98 00 	mov    %edx,0x9841a0(,%eax,4)
  801679:	eb 0f                	jmp    80168a <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  80167b:	8b 45 08             	mov    0x8(%ebp),%eax
  80167e:	8b 04 85 a0 41 98 00 	mov    0x9841a0(,%eax,4),%eax
  801685:	a3 0c 40 80 00       	mov    %eax,0x80400c

    if (uprev[curgap] != UMAXXING)
  80168a:	8b 45 08             	mov    0x8(%ebp),%eax
  80168d:	8b 04 85 a0 41 98 00 	mov    0x9841a0(,%eax,4),%eax
  801694:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801699:	74 1d                	je     8016b8 <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  80169b:	8b 45 08             	mov    0x8(%ebp),%eax
  80169e:	8b 04 85 a0 41 98 00 	mov    0x9841a0(,%eax,4),%eax
  8016a5:	8b 55 08             	mov    0x8(%ebp),%edx
  8016a8:	8b 14 95 80 41 90 00 	mov    0x904180(,%edx,4),%edx
  8016af:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)
  8016b6:	eb 0f                	jmp    8016c7 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  8016b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8016bb:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  8016c2:	a3 08 40 80 00       	mov    %eax,0x804008

    unext[curgap] = UMAXXING;
  8016c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8016ca:	c7 04 85 80 41 90 00 	movl   $0xa0000000,0x904180(,%eax,4)
  8016d1:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  8016d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8016d8:	c7 04 85 a0 41 98 00 	movl   $0xa0000000,0x9841a0(,%eax,4)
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
  8016ef:	89 14 85 a0 41 98 00 	mov    %edx,0x9841a0(,%eax,4)

    if (idxafter == UMAXXING)
  8016f6:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  8016fd:	75 1a                	jne    801719 <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  8016ff:	8b 15 08 40 80 00    	mov    0x804008,%edx
  801705:	8b 45 0c             	mov    0xc(%ebp),%eax
  801708:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)
        UFirstGap = curgap;
  80170f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801712:	a3 08 40 80 00       	mov    %eax,0x804008
  801717:	eb 21                	jmp    80173a <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  801719:	8b 45 08             	mov    0x8(%ebp),%eax
  80171c:	8b 14 85 80 41 90 00 	mov    0x904180(,%eax,4),%edx
  801723:	8b 45 0c             	mov    0xc(%ebp),%eax
  801726:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)
        unext[idxafter] = curgap;
  80172d:	8b 45 08             	mov    0x8(%ebp),%eax
  801730:	8b 55 0c             	mov    0xc(%ebp),%edx
  801733:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  80173a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80173d:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801744:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801749:	74 16                	je     801761 <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  80174b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80174e:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801755:	8b 55 0c             	mov    0xc(%ebp),%edx
  801758:	89 14 85 a0 41 98 00 	mov    %edx,0x9841a0(,%eax,4)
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
  8017a6:	c7 04 85 c0 41 a0 00 	movl   $0x1,0xa041c0(,%eax,4)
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
  8017cd:	c7 04 85 c0 41 a0 00 	movl   $0x0,0xa041c0(,%eax,4)
  8017d4:	00 00 00 00 
	free(va);
  8017d8:	83 ec 0c             	sub    $0xc,%esp
  8017db:	ff 75 08             	pushl  0x8(%ebp)
  8017de:	e8 50 02 00 00       	call   801a33 <free>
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
  8017ff:	e9 2d 02 00 00       	jmp    801a31 <malloc+0x248>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  801804:	8b 45 08             	mov    0x8(%ebp),%eax
  801807:	83 c0 0a             	add    $0xa,%eax
  80180a:	3d 00 08 00 00       	cmp    $0x800,%eax
  80180f:	77 13                	ja     801824 <malloc+0x3b>
  801811:	83 ec 0c             	sub    $0xc,%esp
  801814:	ff 75 08             	pushl  0x8(%ebp)
  801817:	e8 66 0c 00 00       	call   802482 <alloc_block>
  80181c:	83 c4 10             	add    $0x10,%esp
  80181f:	e9 0d 02 00 00       	jmp    801a31 <malloc+0x248>
	size = ROUNDUP(size, PAGE_SIZE);
  801824:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  80182b:	8b 55 08             	mov    0x8(%ebp),%edx
  80182e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801831:	01 d0                	add    %edx,%eax
  801833:	48                   	dec    %eax
  801834:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801837:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80183a:	ba 00 00 00 00       	mov    $0x0,%edx
  80183f:	f7 75 ec             	divl   -0x14(%ebp)
  801842:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801845:	29 d0                	sub    %edx,%eax
  801847:	89 45 08             	mov    %eax,0x8(%ebp)
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  80184a:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  801851:	76 0a                	jbe    80185d <malloc+0x74>
  801853:	b8 00 00 00 00       	mov    $0x0,%eax
  801858:	e9 d4 01 00 00       	jmp    801a31 <malloc+0x248>
	uint32 cur, mx = UMAXXING;
  80185d:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801864:	a1 08 40 80 00       	mov    0x804008,%eax
  801869:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80186c:	eb 4b                	jmp    8018b9 <malloc+0xd0>
	{
		if(usz[cur] == size){
  80186e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801871:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801878:	3b 45 08             	cmp    0x8(%ebp),%eax
  80187b:	75 08                	jne    801885 <malloc+0x9c>
			mx = cur;
  80187d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801880:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  801883:	eb 3d                	jmp    8018c2 <malloc+0xd9>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  801885:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  80188c:	74 18                	je     8018a6 <malloc+0xbd>
  80188e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801891:	8b 14 85 60 41 88 00 	mov    0x884160(,%eax,4),%edx
  801898:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80189b:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  8018a2:	39 c2                	cmp    %eax,%edx
  8018a4:	73 06                	jae    8018ac <malloc+0xc3>
  8018a6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8018a9:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	size = ROUNDUP(size, PAGE_SIZE);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  8018ac:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8018af:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  8018b6:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8018b9:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  8018c0:	75 ac                	jne    80186e <malloc+0x85>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  8018c2:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  8018c9:	0f 84 a3 00 00 00    	je     801972 <malloc+0x189>
  8018cf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018d2:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  8018d9:	3b 45 08             	cmp    0x8(%ebp),%eax
  8018dc:	0f 86 90 00 00 00    	jbe    801972 <malloc+0x189>
		uint32 ret = ugetaddr(mx);
  8018e2:	83 ec 0c             	sub    $0xc,%esp
  8018e5:	ff 75 f0             	pushl  -0x10(%ebp)
  8018e8:	e8 4d fd ff ff       	call   80163a <ugetaddr>
  8018ed:	83 c4 10             	add    $0x10,%esp
  8018f0:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  8018f3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018f6:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  8018fd:	2b 45 08             	sub    0x8(%ebp),%eax
  801900:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  801903:	8b 45 08             	mov    0x8(%ebp),%eax
  801906:	c1 e8 0c             	shr    $0xc,%eax
  801909:	89 c2                	mov    %eax,%edx
  80190b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80190e:	01 d0                	add    %edx,%eax
  801910:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  801913:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801916:	8b 04 85 a0 41 98 00 	mov    0x9841a0(,%eax,4),%eax
  80191d:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  801920:	83 ec 0c             	sub    $0xc,%esp
  801923:	ff 75 f0             	pushl  -0x10(%ebp)
  801926:	e8 1f fd ff ff       	call   80164a <uremgap>
  80192b:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  80192e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801931:	8b 55 08             	mov    0x8(%ebp),%edx
  801934:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
		usz[newadd] = newsz;
  80193b:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80193e:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801941:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
		uaddgap(prv, newadd);
  801948:	83 ec 08             	sub    $0x8,%esp
  80194b:	ff 75 dc             	pushl  -0x24(%ebp)
  80194e:	ff 75 d8             	pushl  -0x28(%ebp)
  801951:	e8 90 fd ff ff       	call   8016e6 <uaddgap>
  801956:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  801959:	83 ec 08             	sub    $0x8,%esp
  80195c:	ff 75 08             	pushl  0x8(%ebp)
  80195f:	ff 75 e4             	pushl  -0x1c(%ebp)
  801962:	e8 45 0a 00 00       	call   8023ac <sys_allocate_user_mem>
  801967:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  80196a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80196d:	e9 bf 00 00 00       	jmp    801a31 <malloc+0x248>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  801972:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801979:	74 51                	je     8019cc <malloc+0x1e3>
  80197b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80197e:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801985:	3b 45 08             	cmp    0x8(%ebp),%eax
  801988:	75 42                	jne    8019cc <malloc+0x1e3>
		uint32 ret = ugetaddr(mx);
  80198a:	83 ec 0c             	sub    $0xc,%esp
  80198d:	ff 75 f0             	pushl  -0x10(%ebp)
  801990:	e8 a5 fc ff ff       	call   80163a <ugetaddr>
  801995:	83 c4 10             	add    $0x10,%esp
  801998:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  80199b:	83 ec 0c             	sub    $0xc,%esp
  80199e:	ff 75 f0             	pushl  -0x10(%ebp)
  8019a1:	e8 a4 fc ff ff       	call   80164a <uremgap>
  8019a6:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  8019a9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8019ac:	8b 55 08             	mov    0x8(%ebp),%edx
  8019af:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
		sys_allocate_user_mem(ret, size);
  8019b6:	83 ec 08             	sub    $0x8,%esp
  8019b9:	ff 75 08             	pushl  0x8(%ebp)
  8019bc:	ff 75 d4             	pushl  -0x2c(%ebp)
  8019bf:	e8 e8 09 00 00       	call   8023ac <sys_allocate_user_mem>
  8019c4:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8019c7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8019ca:	eb 65                	jmp    801a31 <malloc+0x248>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  8019cc:	a1 4c 40 80 00       	mov    0x80404c,%eax
  8019d1:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  8019d6:	29 c2                	sub    %eax,%edx
  8019d8:	89 d0                	mov    %edx,%eax
  8019da:	3b 45 08             	cmp    0x8(%ebp),%eax
  8019dd:	73 07                	jae    8019e6 <malloc+0x1fd>
  8019df:	b8 00 00 00 00       	mov    $0x0,%eax
  8019e4:	eb 4b                	jmp    801a31 <malloc+0x248>
		uint32 ret = uheapPageAllocBreak;
  8019e6:	a1 4c 40 80 00       	mov    0x80404c,%eax
  8019eb:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  8019ee:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8019f1:	83 ec 0c             	sub    $0xc,%esp
  8019f4:	50                   	push   %eax
  8019f5:	e8 21 fc ff ff       	call   80161b <ugetindex>
  8019fa:	83 c4 10             	add    $0x10,%esp
  8019fd:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  801a00:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801a03:	8b 55 08             	mov    0x8(%ebp),%edx
  801a06:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
		uheapPageAllocBreak += size;
  801a0d:	8b 15 4c 40 80 00    	mov    0x80404c,%edx
  801a13:	8b 45 08             	mov    0x8(%ebp),%eax
  801a16:	01 d0                	add    %edx,%eax
  801a18:	a3 4c 40 80 00       	mov    %eax,0x80404c
		sys_allocate_user_mem(ret, size);
  801a1d:	83 ec 08             	sub    $0x8,%esp
  801a20:	ff 75 08             	pushl  0x8(%ebp)
  801a23:	ff 75 d0             	pushl  -0x30(%ebp)
  801a26:	e8 81 09 00 00       	call   8023ac <sys_allocate_user_mem>
  801a2b:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801a2e:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  801a31:	c9                   	leave  
  801a32:	c3                   	ret    

00801a33 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  801a33:	55                   	push   %ebp
  801a34:	89 e5                	mov    %esp,%ebp
  801a36:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  801a39:	8b 45 08             	mov    0x8(%ebp),%eax
  801a3c:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801a3f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801a42:	85 c0                	test   %eax,%eax
  801a44:	0f 89 fd 01 00 00    	jns    801c47 <free+0x214>
  801a4a:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801a4f:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  801a52:	0f 83 ef 01 00 00    	jae    801c47 <free+0x214>
  801a58:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801a5c:	0f 84 e5 01 00 00    	je     801c47 <free+0x214>
	uint32 index = ugetindex((void*)va);
  801a62:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801a65:	50                   	push   %eax
  801a66:	e8 b0 fb ff ff       	call   80161b <ugetindex>
  801a6b:	83 c4 04             	add    $0x4,%esp
  801a6e:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  801a71:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a74:	8b 04 85 c0 41 a0 00 	mov    0xa041c0(,%eax,4),%eax
  801a7b:	85 c0                	test   %eax,%eax
  801a7d:	74 13                	je     801a92 <free+0x5f>
		free_block(virtual_address);
  801a7f:	83 ec 0c             	sub    $0xc,%esp
  801a82:	ff 75 08             	pushl  0x8(%ebp)
  801a85:	e8 ae 0e 00 00       	call   802938 <free_block>
  801a8a:	83 c4 10             	add    $0x10,%esp
		return;
  801a8d:	e9 b9 01 00 00       	jmp    801c4b <free+0x218>
	}
	uint32 size = usz[index];
  801a92:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a95:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801a9c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  801a9f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801aa2:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  801aa5:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801aac:	a1 08 40 80 00       	mov    0x804008,%eax
  801ab1:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801ab4:	eb 1b                	jmp    801ad1 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  801ab6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ab9:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801abc:	73 1e                	jae    801adc <free+0xa9>
  801abe:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ac1:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801ac4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ac7:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801ace:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801ad1:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801ad8:	75 dc                	jne    801ab6 <free+0x83>
  801ada:	eb 01                	jmp    801add <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  801adc:	90                   	nop
	}
	uaddgap(insertidx, cur);
  801add:	83 ec 08             	sub    $0x8,%esp
  801ae0:	ff 75 e0             	pushl  -0x20(%ebp)
  801ae3:	ff 75 f0             	pushl  -0x10(%ebp)
  801ae6:	e8 fb fb ff ff       	call   8016e6 <uaddgap>
  801aeb:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  801aee:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801af1:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801af8:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  801afb:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801afe:	8b 04 85 a0 41 98 00 	mov    0x9841a0(,%eax,4),%eax
  801b05:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  801b08:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  801b0f:	74 55                	je     801b66 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  801b11:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b14:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801b1b:	c1 e8 0c             	shr    $0xc,%eax
  801b1e:	89 c2                	mov    %eax,%edx
  801b20:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b23:	01 d0                	add    %edx,%eax
  801b25:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801b28:	75 3c                	jne    801b66 <free+0x133>
			usz[cur] += usz[nxt];
  801b2a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b2d:	8b 14 85 60 41 88 00 	mov    0x884160(,%eax,4),%edx
  801b34:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801b37:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801b3e:	01 c2                	add    %eax,%edx
  801b40:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b43:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
			usz[nxt] = 0;
  801b4a:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801b4d:	c7 04 85 60 41 88 00 	movl   $0x0,0x884160(,%eax,4)
  801b54:	00 00 00 00 
			uremgap(nxt);
  801b58:	83 ec 0c             	sub    $0xc,%esp
  801b5b:	ff 75 dc             	pushl  -0x24(%ebp)
  801b5e:	e8 e7 fa ff ff       	call   80164a <uremgap>
  801b63:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  801b66:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  801b6d:	74 5b                	je     801bca <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  801b6f:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b72:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801b79:	c1 e8 0c             	shr    $0xc,%eax
  801b7c:	89 c2                	mov    %eax,%edx
  801b7e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b81:	01 d0                	add    %edx,%eax
  801b83:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801b86:	75 42                	jne    801bca <free+0x197>
			usz[prv] += usz[cur];
  801b88:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b8b:	8b 14 85 60 41 88 00 	mov    0x884160(,%eax,4),%edx
  801b92:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b95:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801b9c:	01 c2                	add    %eax,%edx
  801b9e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801ba1:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
			usz[cur] = 0;
  801ba8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801bab:	c7 04 85 60 41 88 00 	movl   $0x0,0x884160(,%eax,4)
  801bb2:	00 00 00 00 
			uremgap(cur);
  801bb6:	83 ec 0c             	sub    $0xc,%esp
  801bb9:	ff 75 e0             	pushl  -0x20(%ebp)
  801bbc:	e8 89 fa ff ff       	call   80164a <uremgap>
  801bc1:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  801bc4:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801bc7:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  801bca:	83 ec 08             	sub    $0x8,%esp
  801bcd:	ff 75 e4             	pushl  -0x1c(%ebp)
  801bd0:	ff 75 ec             	pushl  -0x14(%ebp)
  801bd3:	e8 b8 07 00 00       	call   802390 <sys_free_user_mem>
  801bd8:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  801bdb:	eb 5c                	jmp    801c39 <free+0x206>
		uint32 tmp = ULastGap;
  801bdd:	a1 0c 40 80 00       	mov    0x80400c,%eax
  801be2:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  801be5:	83 ec 0c             	sub    $0xc,%esp
  801be8:	ff 75 d4             	pushl  -0x2c(%ebp)
  801beb:	e8 4a fa ff ff       	call   80163a <ugetaddr>
  801bf0:	83 c4 10             	add    $0x10,%esp
  801bf3:	89 c2                	mov    %eax,%edx
  801bf5:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801bf8:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801bff:	01 c2                	add    %eax,%edx
  801c01:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801c06:	39 c2                	cmp    %eax,%edx
  801c08:	75 40                	jne    801c4a <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  801c0a:	83 ec 0c             	sub    $0xc,%esp
  801c0d:	ff 75 d4             	pushl  -0x2c(%ebp)
  801c10:	e8 25 fa ff ff       	call   80163a <ugetaddr>
  801c15:	83 c4 10             	add    $0x10,%esp
  801c18:	a3 4c 40 80 00       	mov    %eax,0x80404c
		uremgap(tmp);
  801c1d:	83 ec 0c             	sub    $0xc,%esp
  801c20:	ff 75 d4             	pushl  -0x2c(%ebp)
  801c23:	e8 22 fa ff ff       	call   80164a <uremgap>
  801c28:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  801c2b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801c2e:	c7 04 85 60 41 88 00 	movl   $0x0,0x884160(,%eax,4)
  801c35:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  801c39:	a1 0c 40 80 00       	mov    0x80400c,%eax
  801c3e:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801c43:	75 98                	jne    801bdd <free+0x1aa>
  801c45:	eb 04                	jmp    801c4b <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801c47:	90                   	nop
  801c48:	eb 01                	jmp    801c4b <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  801c4a:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  801c4b:	c9                   	leave  
  801c4c:	c3                   	ret    

00801c4d <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  801c4d:	55                   	push   %ebp
  801c4e:	89 e5                	mov    %esp,%ebp
  801c50:	83 ec 38             	sub    $0x38,%esp
  801c53:	8b 45 10             	mov    0x10(%ebp),%eax
  801c56:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801c59:	e8 7e f9 ff ff       	call   8015dc <uheap_init>
	if (size == 0) return NULL ;
  801c5e:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801c62:	75 0a                	jne    801c6e <smalloc+0x21>
  801c64:	b8 00 00 00 00       	mov    $0x0,%eax
  801c69:	e9 93 00 00 00       	jmp    801d01 <smalloc+0xb4>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  801c6e:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  801c75:	8b 55 0c             	mov    0xc(%ebp),%edx
  801c78:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c7b:	01 d0                	add    %edx,%eax
  801c7d:	48                   	dec    %eax
  801c7e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801c81:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c84:	ba 00 00 00 00       	mov    $0x0,%edx
  801c89:	f7 75 f4             	divl   -0xc(%ebp)
  801c8c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c8f:	29 d0                	sub    %edx,%eax
  801c91:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  801c94:	83 ec 0c             	sub    $0xc,%esp
  801c97:	ff 75 ec             	pushl  -0x14(%ebp)
  801c9a:	e8 4a fb ff ff       	call   8017e9 <malloc>
  801c9f:	83 c4 10             	add    $0x10,%esp
  801ca2:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  801ca5:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801ca9:	75 07                	jne    801cb2 <smalloc+0x65>
  801cab:	b8 00 00 00 00       	mov    $0x0,%eax
  801cb0:	eb 4f                	jmp    801d01 <smalloc+0xb4>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  801cb2:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  801cb6:	ff 75 e8             	pushl  -0x18(%ebp)
  801cb9:	50                   	push   %eax
  801cba:	ff 75 0c             	pushl  0xc(%ebp)
  801cbd:	ff 75 08             	pushl  0x8(%ebp)
  801cc0:	e8 87 03 00 00       	call   80204c <sys_create_shared_object>
  801cc5:	83 c4 10             	add    $0x10,%esp
  801cc8:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret<=0){
  801ccb:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801ccf:	7f 15                	jg     801ce6 <smalloc+0x99>
		free(va);
  801cd1:	83 ec 0c             	sub    $0xc,%esp
  801cd4:	ff 75 e8             	pushl  -0x18(%ebp)
  801cd7:	e8 57 fd ff ff       	call   801a33 <free>
  801cdc:	83 c4 10             	add    $0x10,%esp
		return NULL;
  801cdf:	b8 00 00 00 00       	mov    $0x0,%eax
  801ce4:	eb 1b                	jmp    801d01 <smalloc+0xb4>
	}
	Shared_ID[ugetindex(va)]=ret;
  801ce6:	83 ec 0c             	sub    $0xc,%esp
  801ce9:	ff 75 e8             	pushl  -0x18(%ebp)
  801cec:	e8 2a f9 ff ff       	call   80161b <ugetindex>
  801cf1:	83 c4 10             	add    $0x10,%esp
  801cf4:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801cf7:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
	return va;
  801cfe:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  801d01:	c9                   	leave  
  801d02:	c3                   	ret    

00801d03 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  801d03:	55                   	push   %ebp
  801d04:	89 e5                	mov    %esp,%ebp
  801d06:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801d09:	e8 ce f8 ff ff       	call   8015dc <uheap_init>
	//==============================================================
	int size = 0;
  801d0e:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int id = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  801d15:	8b 45 08             	mov    0x8(%ebp),%eax
  801d18:	83 ec 04             	sub    $0x4,%esp
  801d1b:	8d 55 e0             	lea    -0x20(%ebp),%edx
  801d1e:	52                   	push   %edx
  801d1f:	ff 75 0c             	pushl  0xc(%ebp)
  801d22:	50                   	push   %eax
  801d23:	e8 4e 03 00 00       	call   802076 <sys_get_share_info>
  801d28:	83 c4 10             	add    $0x10,%esp
  801d2b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(id<=0) return NULL;
  801d2e:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801d32:	7f 0a                	jg     801d3e <sget+0x3b>
  801d34:	b8 00 00 00 00       	mov    $0x0,%eax
  801d39:	e9 91 00 00 00       	jmp    801dcf <sget+0xcc>
	size = ROUNDUP(size, PAGE_SIZE);
  801d3e:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  801d45:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801d48:	89 c2                	mov    %eax,%edx
  801d4a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d4d:	01 d0                	add    %edx,%eax
  801d4f:	48                   	dec    %eax
  801d50:	89 45 ec             	mov    %eax,-0x14(%ebp)
  801d53:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801d56:	ba 00 00 00 00       	mov    $0x0,%edx
  801d5b:	f7 75 f0             	divl   -0x10(%ebp)
  801d5e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801d61:	29 d0                	sub    %edx,%eax
  801d63:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  801d66:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801d69:	83 ec 0c             	sub    $0xc,%esp
  801d6c:	50                   	push   %eax
  801d6d:	e8 77 fa ff ff       	call   8017e9 <malloc>
  801d72:	83 c4 10             	add    $0x10,%esp
  801d75:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  801d78:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801d7c:	75 07                	jne    801d85 <sget+0x82>
  801d7e:	b8 00 00 00 00       	mov    $0x0,%eax
  801d83:	eb 4a                	jmp    801dcf <sget+0xcc>
	int ret = sys_get_shared_object(id, va);
  801d85:	83 ec 08             	sub    $0x8,%esp
  801d88:	ff 75 e8             	pushl  -0x18(%ebp)
  801d8b:	ff 75 f4             	pushl  -0xc(%ebp)
  801d8e:	e8 01 03 00 00       	call   802094 <sys_get_shared_object>
  801d93:	83 c4 10             	add    $0x10,%esp
  801d96:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret){
  801d99:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801d9d:	74 15                	je     801db4 <sget+0xb1>
		free(va);
  801d9f:	83 ec 0c             	sub    $0xc,%esp
  801da2:	ff 75 e8             	pushl  -0x18(%ebp)
  801da5:	e8 89 fc ff ff       	call   801a33 <free>
  801daa:	83 c4 10             	add    $0x10,%esp
		return NULL;
  801dad:	b8 00 00 00 00       	mov    $0x0,%eax
  801db2:	eb 1b                	jmp    801dcf <sget+0xcc>
	}
	Shared_ID[ugetindex(va)]=id;
  801db4:	83 ec 0c             	sub    $0xc,%esp
  801db7:	ff 75 e8             	pushl  -0x18(%ebp)
  801dba:	e8 5c f8 ff ff       	call   80161b <ugetindex>
  801dbf:	83 c4 10             	add    $0x10,%esp
  801dc2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801dc5:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
	return va;
  801dcc:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  801dcf:	c9                   	leave  
  801dd0:	c3                   	ret    

00801dd1 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  801dd1:	55                   	push   %ebp
  801dd2:	89 e5                	mov    %esp,%ebp
  801dd4:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
  801dd7:	8b 45 08             	mov    0x8(%ebp),%eax
  801dda:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  801ddd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801de0:	85 c0                	test   %eax,%eax
  801de2:	79 6b                	jns    801e4f <sfree+0x7e>
  801de4:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801de9:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  801dec:	73 61                	jae    801e4f <sfree+0x7e>
  801dee:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801df1:	25 ff 0f 00 00       	and    $0xfff,%eax
  801df6:	85 c0                	test   %eax,%eax
  801df8:	75 55                	jne    801e4f <sfree+0x7e>
	uint32 i = ugetindex(virtual_address);
  801dfa:	ff 75 08             	pushl  0x8(%ebp)
  801dfd:	e8 19 f8 ff ff       	call   80161b <ugetindex>
  801e02:	83 c4 04             	add    $0x4,%esp
  801e05:	89 45 f0             	mov    %eax,-0x10(%ebp)
	uint32 id = Shared_ID[i];
  801e08:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e0b:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801e12:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  801e15:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801e19:	74 37                	je     801e52 <sfree+0x81>
  801e1b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801e1e:	83 ec 08             	sub    $0x8,%esp
  801e21:	ff 75 08             	pushl  0x8(%ebp)
  801e24:	50                   	push   %eax
  801e25:	e8 87 02 00 00       	call   8020b1 <sys_delete_shared_object>
  801e2a:	83 c4 10             	add    $0x10,%esp
  801e2d:	85 c0                	test   %eax,%eax
  801e2f:	75 21                	jne    801e52 <sfree+0x81>
	Shared_ID[i]=0;
  801e31:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e34:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801e3b:	00 00 00 00 
	free(virtual_address);
  801e3f:	83 ec 0c             	sub    $0xc,%esp
  801e42:	ff 75 08             	pushl  0x8(%ebp)
  801e45:	e8 e9 fb ff ff       	call   801a33 <free>
  801e4a:	83 c4 10             	add    $0x10,%esp
  801e4d:	eb 04                	jmp    801e53 <sfree+0x82>
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  801e4f:	90                   	nop
  801e50:	eb 01                	jmp    801e53 <sfree+0x82>
	uint32 i = ugetindex(virtual_address);
	uint32 id = Shared_ID[i];
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  801e52:	90                   	nop
	Shared_ID[i]=0;
	free(virtual_address);
}
  801e53:	c9                   	leave  
  801e54:	c3                   	ret    

00801e55 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801e55:	55                   	push   %ebp
  801e56:	89 e5                	mov    %esp,%ebp
  801e58:	57                   	push   %edi
  801e59:	56                   	push   %esi
  801e5a:	53                   	push   %ebx
  801e5b:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801e5e:	8b 45 08             	mov    0x8(%ebp),%eax
  801e61:	8b 55 0c             	mov    0xc(%ebp),%edx
  801e64:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801e67:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801e6a:	8b 7d 18             	mov    0x18(%ebp),%edi
  801e6d:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801e70:	cd 30                	int    $0x30
  801e72:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801e75:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801e78:	83 c4 10             	add    $0x10,%esp
  801e7b:	5b                   	pop    %ebx
  801e7c:	5e                   	pop    %esi
  801e7d:	5f                   	pop    %edi
  801e7e:	5d                   	pop    %ebp
  801e7f:	c3                   	ret    

00801e80 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801e80:	55                   	push   %ebp
  801e81:	89 e5                	mov    %esp,%ebp
  801e83:	83 ec 04             	sub    $0x4,%esp
  801e86:	8b 45 10             	mov    0x10(%ebp),%eax
  801e89:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801e8c:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801e8f:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801e93:	8b 45 08             	mov    0x8(%ebp),%eax
  801e96:	6a 00                	push   $0x0
  801e98:	51                   	push   %ecx
  801e99:	52                   	push   %edx
  801e9a:	ff 75 0c             	pushl  0xc(%ebp)
  801e9d:	50                   	push   %eax
  801e9e:	6a 00                	push   $0x0
  801ea0:	e8 b0 ff ff ff       	call   801e55 <syscall>
  801ea5:	83 c4 18             	add    $0x18,%esp
}
  801ea8:	90                   	nop
  801ea9:	c9                   	leave  
  801eaa:	c3                   	ret    

00801eab <sys_cgetc>:

int
sys_cgetc(void)
{
  801eab:	55                   	push   %ebp
  801eac:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801eae:	6a 00                	push   $0x0
  801eb0:	6a 00                	push   $0x0
  801eb2:	6a 00                	push   $0x0
  801eb4:	6a 00                	push   $0x0
  801eb6:	6a 00                	push   $0x0
  801eb8:	6a 02                	push   $0x2
  801eba:	e8 96 ff ff ff       	call   801e55 <syscall>
  801ebf:	83 c4 18             	add    $0x18,%esp
}
  801ec2:	c9                   	leave  
  801ec3:	c3                   	ret    

00801ec4 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801ec4:	55                   	push   %ebp
  801ec5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801ec7:	6a 00                	push   $0x0
  801ec9:	6a 00                	push   $0x0
  801ecb:	6a 00                	push   $0x0
  801ecd:	6a 00                	push   $0x0
  801ecf:	6a 00                	push   $0x0
  801ed1:	6a 03                	push   $0x3
  801ed3:	e8 7d ff ff ff       	call   801e55 <syscall>
  801ed8:	83 c4 18             	add    $0x18,%esp
}
  801edb:	90                   	nop
  801edc:	c9                   	leave  
  801edd:	c3                   	ret    

00801ede <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801ede:	55                   	push   %ebp
  801edf:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801ee1:	6a 00                	push   $0x0
  801ee3:	6a 00                	push   $0x0
  801ee5:	6a 00                	push   $0x0
  801ee7:	6a 00                	push   $0x0
  801ee9:	6a 00                	push   $0x0
  801eeb:	6a 04                	push   $0x4
  801eed:	e8 63 ff ff ff       	call   801e55 <syscall>
  801ef2:	83 c4 18             	add    $0x18,%esp
}
  801ef5:	90                   	nop
  801ef6:	c9                   	leave  
  801ef7:	c3                   	ret    

00801ef8 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801ef8:	55                   	push   %ebp
  801ef9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801efb:	8b 55 0c             	mov    0xc(%ebp),%edx
  801efe:	8b 45 08             	mov    0x8(%ebp),%eax
  801f01:	6a 00                	push   $0x0
  801f03:	6a 00                	push   $0x0
  801f05:	6a 00                	push   $0x0
  801f07:	52                   	push   %edx
  801f08:	50                   	push   %eax
  801f09:	6a 08                	push   $0x8
  801f0b:	e8 45 ff ff ff       	call   801e55 <syscall>
  801f10:	83 c4 18             	add    $0x18,%esp
}
  801f13:	c9                   	leave  
  801f14:	c3                   	ret    

00801f15 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801f15:	55                   	push   %ebp
  801f16:	89 e5                	mov    %esp,%ebp
  801f18:	56                   	push   %esi
  801f19:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801f1a:	8b 75 18             	mov    0x18(%ebp),%esi
  801f1d:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801f20:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801f23:	8b 55 0c             	mov    0xc(%ebp),%edx
  801f26:	8b 45 08             	mov    0x8(%ebp),%eax
  801f29:	56                   	push   %esi
  801f2a:	53                   	push   %ebx
  801f2b:	51                   	push   %ecx
  801f2c:	52                   	push   %edx
  801f2d:	50                   	push   %eax
  801f2e:	6a 09                	push   $0x9
  801f30:	e8 20 ff ff ff       	call   801e55 <syscall>
  801f35:	83 c4 18             	add    $0x18,%esp
}
  801f38:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801f3b:	5b                   	pop    %ebx
  801f3c:	5e                   	pop    %esi
  801f3d:	5d                   	pop    %ebp
  801f3e:	c3                   	ret    

00801f3f <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801f3f:	55                   	push   %ebp
  801f40:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801f42:	6a 00                	push   $0x0
  801f44:	6a 00                	push   $0x0
  801f46:	6a 00                	push   $0x0
  801f48:	6a 00                	push   $0x0
  801f4a:	ff 75 08             	pushl  0x8(%ebp)
  801f4d:	6a 0a                	push   $0xa
  801f4f:	e8 01 ff ff ff       	call   801e55 <syscall>
  801f54:	83 c4 18             	add    $0x18,%esp
}
  801f57:	c9                   	leave  
  801f58:	c3                   	ret    

00801f59 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801f59:	55                   	push   %ebp
  801f5a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801f5c:	6a 00                	push   $0x0
  801f5e:	6a 00                	push   $0x0
  801f60:	6a 00                	push   $0x0
  801f62:	ff 75 0c             	pushl  0xc(%ebp)
  801f65:	ff 75 08             	pushl  0x8(%ebp)
  801f68:	6a 0b                	push   $0xb
  801f6a:	e8 e6 fe ff ff       	call   801e55 <syscall>
  801f6f:	83 c4 18             	add    $0x18,%esp
}
  801f72:	c9                   	leave  
  801f73:	c3                   	ret    

00801f74 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801f74:	55                   	push   %ebp
  801f75:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801f77:	6a 00                	push   $0x0
  801f79:	6a 00                	push   $0x0
  801f7b:	6a 00                	push   $0x0
  801f7d:	6a 00                	push   $0x0
  801f7f:	6a 00                	push   $0x0
  801f81:	6a 0c                	push   $0xc
  801f83:	e8 cd fe ff ff       	call   801e55 <syscall>
  801f88:	83 c4 18             	add    $0x18,%esp
}
  801f8b:	c9                   	leave  
  801f8c:	c3                   	ret    

00801f8d <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801f8d:	55                   	push   %ebp
  801f8e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801f90:	6a 00                	push   $0x0
  801f92:	6a 00                	push   $0x0
  801f94:	6a 00                	push   $0x0
  801f96:	6a 00                	push   $0x0
  801f98:	6a 00                	push   $0x0
  801f9a:	6a 0d                	push   $0xd
  801f9c:	e8 b4 fe ff ff       	call   801e55 <syscall>
  801fa1:	83 c4 18             	add    $0x18,%esp
}
  801fa4:	c9                   	leave  
  801fa5:	c3                   	ret    

00801fa6 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801fa6:	55                   	push   %ebp
  801fa7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801fa9:	6a 00                	push   $0x0
  801fab:	6a 00                	push   $0x0
  801fad:	6a 00                	push   $0x0
  801faf:	6a 00                	push   $0x0
  801fb1:	6a 00                	push   $0x0
  801fb3:	6a 0e                	push   $0xe
  801fb5:	e8 9b fe ff ff       	call   801e55 <syscall>
  801fba:	83 c4 18             	add    $0x18,%esp
}
  801fbd:	c9                   	leave  
  801fbe:	c3                   	ret    

00801fbf <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801fbf:	55                   	push   %ebp
  801fc0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801fc2:	6a 00                	push   $0x0
  801fc4:	6a 00                	push   $0x0
  801fc6:	6a 00                	push   $0x0
  801fc8:	6a 00                	push   $0x0
  801fca:	6a 00                	push   $0x0
  801fcc:	6a 0f                	push   $0xf
  801fce:	e8 82 fe ff ff       	call   801e55 <syscall>
  801fd3:	83 c4 18             	add    $0x18,%esp
}
  801fd6:	c9                   	leave  
  801fd7:	c3                   	ret    

00801fd8 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801fd8:	55                   	push   %ebp
  801fd9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801fdb:	6a 00                	push   $0x0
  801fdd:	6a 00                	push   $0x0
  801fdf:	6a 00                	push   $0x0
  801fe1:	6a 00                	push   $0x0
  801fe3:	ff 75 08             	pushl  0x8(%ebp)
  801fe6:	6a 10                	push   $0x10
  801fe8:	e8 68 fe ff ff       	call   801e55 <syscall>
  801fed:	83 c4 18             	add    $0x18,%esp
}
  801ff0:	c9                   	leave  
  801ff1:	c3                   	ret    

00801ff2 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801ff2:	55                   	push   %ebp
  801ff3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801ff5:	6a 00                	push   $0x0
  801ff7:	6a 00                	push   $0x0
  801ff9:	6a 00                	push   $0x0
  801ffb:	6a 00                	push   $0x0
  801ffd:	6a 00                	push   $0x0
  801fff:	6a 11                	push   $0x11
  802001:	e8 4f fe ff ff       	call   801e55 <syscall>
  802006:	83 c4 18             	add    $0x18,%esp
}
  802009:	90                   	nop
  80200a:	c9                   	leave  
  80200b:	c3                   	ret    

0080200c <sys_cputc>:

void
sys_cputc(const char c)
{
  80200c:	55                   	push   %ebp
  80200d:	89 e5                	mov    %esp,%ebp
  80200f:	83 ec 04             	sub    $0x4,%esp
  802012:	8b 45 08             	mov    0x8(%ebp),%eax
  802015:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  802018:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80201c:	6a 00                	push   $0x0
  80201e:	6a 00                	push   $0x0
  802020:	6a 00                	push   $0x0
  802022:	6a 00                	push   $0x0
  802024:	50                   	push   %eax
  802025:	6a 01                	push   $0x1
  802027:	e8 29 fe ff ff       	call   801e55 <syscall>
  80202c:	83 c4 18             	add    $0x18,%esp
}
  80202f:	90                   	nop
  802030:	c9                   	leave  
  802031:	c3                   	ret    

00802032 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  802032:	55                   	push   %ebp
  802033:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  802035:	6a 00                	push   $0x0
  802037:	6a 00                	push   $0x0
  802039:	6a 00                	push   $0x0
  80203b:	6a 00                	push   $0x0
  80203d:	6a 00                	push   $0x0
  80203f:	6a 14                	push   $0x14
  802041:	e8 0f fe ff ff       	call   801e55 <syscall>
  802046:	83 c4 18             	add    $0x18,%esp
}
  802049:	90                   	nop
  80204a:	c9                   	leave  
  80204b:	c3                   	ret    

0080204c <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  80204c:	55                   	push   %ebp
  80204d:	89 e5                	mov    %esp,%ebp
  80204f:	83 ec 04             	sub    $0x4,%esp
  802052:	8b 45 10             	mov    0x10(%ebp),%eax
  802055:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  802058:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80205b:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80205f:	8b 45 08             	mov    0x8(%ebp),%eax
  802062:	6a 00                	push   $0x0
  802064:	51                   	push   %ecx
  802065:	52                   	push   %edx
  802066:	ff 75 0c             	pushl  0xc(%ebp)
  802069:	50                   	push   %eax
  80206a:	6a 15                	push   $0x15
  80206c:	e8 e4 fd ff ff       	call   801e55 <syscall>
  802071:	83 c4 18             	add    $0x18,%esp
}
  802074:	c9                   	leave  
  802075:	c3                   	ret    

00802076 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  802076:	55                   	push   %ebp
  802077:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  802079:	8b 55 10             	mov    0x10(%ebp),%edx
  80207c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80207f:	6a 00                	push   $0x0
  802081:	6a 00                	push   $0x0
  802083:	52                   	push   %edx
  802084:	50                   	push   %eax
  802085:	ff 75 08             	pushl  0x8(%ebp)
  802088:	6a 16                	push   $0x16
  80208a:	e8 c6 fd ff ff       	call   801e55 <syscall>
  80208f:	83 c4 18             	add    $0x18,%esp
}
  802092:	c9                   	leave  
  802093:	c3                   	ret    

00802094 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  802094:	55                   	push   %ebp
  802095:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802097:	8b 55 0c             	mov    0xc(%ebp),%edx
  80209a:	8b 45 08             	mov    0x8(%ebp),%eax
  80209d:	6a 00                	push   $0x0
  80209f:	6a 00                	push   $0x0
  8020a1:	6a 00                	push   $0x0
  8020a3:	52                   	push   %edx
  8020a4:	50                   	push   %eax
  8020a5:	6a 17                	push   $0x17
  8020a7:	e8 a9 fd ff ff       	call   801e55 <syscall>
  8020ac:	83 c4 18             	add    $0x18,%esp
}
  8020af:	c9                   	leave  
  8020b0:	c3                   	ret    

008020b1 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  8020b1:	55                   	push   %ebp
  8020b2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8020b4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8020b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8020ba:	6a 00                	push   $0x0
  8020bc:	6a 00                	push   $0x0
  8020be:	6a 00                	push   $0x0
  8020c0:	52                   	push   %edx
  8020c1:	50                   	push   %eax
  8020c2:	6a 18                	push   $0x18
  8020c4:	e8 8c fd ff ff       	call   801e55 <syscall>
  8020c9:	83 c4 18             	add    $0x18,%esp
}
  8020cc:	c9                   	leave  
  8020cd:	c3                   	ret    

008020ce <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8020ce:	55                   	push   %ebp
  8020cf:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8020d1:	8b 45 08             	mov    0x8(%ebp),%eax
  8020d4:	6a 00                	push   $0x0
  8020d6:	ff 75 14             	pushl  0x14(%ebp)
  8020d9:	ff 75 10             	pushl  0x10(%ebp)
  8020dc:	ff 75 0c             	pushl  0xc(%ebp)
  8020df:	50                   	push   %eax
  8020e0:	6a 19                	push   $0x19
  8020e2:	e8 6e fd ff ff       	call   801e55 <syscall>
  8020e7:	83 c4 18             	add    $0x18,%esp
}
  8020ea:	c9                   	leave  
  8020eb:	c3                   	ret    

008020ec <sys_run_env>:

void sys_run_env(int32 envId)
{
  8020ec:	55                   	push   %ebp
  8020ed:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8020ef:	8b 45 08             	mov    0x8(%ebp),%eax
  8020f2:	6a 00                	push   $0x0
  8020f4:	6a 00                	push   $0x0
  8020f6:	6a 00                	push   $0x0
  8020f8:	6a 00                	push   $0x0
  8020fa:	50                   	push   %eax
  8020fb:	6a 1a                	push   $0x1a
  8020fd:	e8 53 fd ff ff       	call   801e55 <syscall>
  802102:	83 c4 18             	add    $0x18,%esp
}
  802105:	90                   	nop
  802106:	c9                   	leave  
  802107:	c3                   	ret    

00802108 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  802108:	55                   	push   %ebp
  802109:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  80210b:	8b 45 08             	mov    0x8(%ebp),%eax
  80210e:	6a 00                	push   $0x0
  802110:	6a 00                	push   $0x0
  802112:	6a 00                	push   $0x0
  802114:	6a 00                	push   $0x0
  802116:	50                   	push   %eax
  802117:	6a 1b                	push   $0x1b
  802119:	e8 37 fd ff ff       	call   801e55 <syscall>
  80211e:	83 c4 18             	add    $0x18,%esp
}
  802121:	c9                   	leave  
  802122:	c3                   	ret    

00802123 <sys_getenvid>:

int32 sys_getenvid(void)
{
  802123:	55                   	push   %ebp
  802124:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  802126:	6a 00                	push   $0x0
  802128:	6a 00                	push   $0x0
  80212a:	6a 00                	push   $0x0
  80212c:	6a 00                	push   $0x0
  80212e:	6a 00                	push   $0x0
  802130:	6a 05                	push   $0x5
  802132:	e8 1e fd ff ff       	call   801e55 <syscall>
  802137:	83 c4 18             	add    $0x18,%esp
}
  80213a:	c9                   	leave  
  80213b:	c3                   	ret    

0080213c <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  80213c:	55                   	push   %ebp
  80213d:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  80213f:	6a 00                	push   $0x0
  802141:	6a 00                	push   $0x0
  802143:	6a 00                	push   $0x0
  802145:	6a 00                	push   $0x0
  802147:	6a 00                	push   $0x0
  802149:	6a 06                	push   $0x6
  80214b:	e8 05 fd ff ff       	call   801e55 <syscall>
  802150:	83 c4 18             	add    $0x18,%esp
}
  802153:	c9                   	leave  
  802154:	c3                   	ret    

00802155 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  802155:	55                   	push   %ebp
  802156:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  802158:	6a 00                	push   $0x0
  80215a:	6a 00                	push   $0x0
  80215c:	6a 00                	push   $0x0
  80215e:	6a 00                	push   $0x0
  802160:	6a 00                	push   $0x0
  802162:	6a 07                	push   $0x7
  802164:	e8 ec fc ff ff       	call   801e55 <syscall>
  802169:	83 c4 18             	add    $0x18,%esp
}
  80216c:	c9                   	leave  
  80216d:	c3                   	ret    

0080216e <sys_exit_env>:


void sys_exit_env(void)
{
  80216e:	55                   	push   %ebp
  80216f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  802171:	6a 00                	push   $0x0
  802173:	6a 00                	push   $0x0
  802175:	6a 00                	push   $0x0
  802177:	6a 00                	push   $0x0
  802179:	6a 00                	push   $0x0
  80217b:	6a 1c                	push   $0x1c
  80217d:	e8 d3 fc ff ff       	call   801e55 <syscall>
  802182:	83 c4 18             	add    $0x18,%esp
}
  802185:	90                   	nop
  802186:	c9                   	leave  
  802187:	c3                   	ret    

00802188 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  802188:	55                   	push   %ebp
  802189:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  80218b:	6a 00                	push   $0x0
  80218d:	6a 00                	push   $0x0
  80218f:	ff 75 10             	pushl  0x10(%ebp)
  802192:	ff 75 0c             	pushl  0xc(%ebp)
  802195:	ff 75 08             	pushl  0x8(%ebp)
  802198:	6a 13                	push   $0x13
  80219a:	e8 b6 fc ff ff       	call   801e55 <syscall>
  80219f:	83 c4 18             	add    $0x18,%esp
	return ;
  8021a2:	90                   	nop
}
  8021a3:	c9                   	leave  
  8021a4:	c3                   	ret    

008021a5 <sys_rcr2>:
uint32 sys_rcr2()
{
  8021a5:	55                   	push   %ebp
  8021a6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8021a8:	6a 00                	push   $0x0
  8021aa:	6a 00                	push   $0x0
  8021ac:	6a 00                	push   $0x0
  8021ae:	6a 00                	push   $0x0
  8021b0:	6a 00                	push   $0x0
  8021b2:	6a 1e                	push   $0x1e
  8021b4:	e8 9c fc ff ff       	call   801e55 <syscall>
  8021b9:	83 c4 18             	add    $0x18,%esp
}
  8021bc:	c9                   	leave  
  8021bd:	c3                   	ret    

008021be <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8021be:	55                   	push   %ebp
  8021bf:	89 e5                	mov    %esp,%ebp
  8021c1:	83 ec 04             	sub    $0x4,%esp
  8021c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8021c7:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8021ca:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8021ce:	6a 00                	push   $0x0
  8021d0:	6a 00                	push   $0x0
  8021d2:	6a 00                	push   $0x0
  8021d4:	6a 00                	push   $0x0
  8021d6:	50                   	push   %eax
  8021d7:	6a 1f                	push   $0x1f
  8021d9:	e8 77 fc ff ff       	call   801e55 <syscall>
  8021de:	83 c4 18             	add    $0x18,%esp
	return ;
  8021e1:	90                   	nop
}
  8021e2:	c9                   	leave  
  8021e3:	c3                   	ret    

008021e4 <rsttst>:
void rsttst()
{
  8021e4:	55                   	push   %ebp
  8021e5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8021e7:	6a 00                	push   $0x0
  8021e9:	6a 00                	push   $0x0
  8021eb:	6a 00                	push   $0x0
  8021ed:	6a 00                	push   $0x0
  8021ef:	6a 00                	push   $0x0
  8021f1:	6a 21                	push   $0x21
  8021f3:	e8 5d fc ff ff       	call   801e55 <syscall>
  8021f8:	83 c4 18             	add    $0x18,%esp
	return ;
  8021fb:	90                   	nop
}
  8021fc:	c9                   	leave  
  8021fd:	c3                   	ret    

008021fe <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8021fe:	55                   	push   %ebp
  8021ff:	89 e5                	mov    %esp,%ebp
  802201:	83 ec 04             	sub    $0x4,%esp
  802204:	8b 45 14             	mov    0x14(%ebp),%eax
  802207:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  80220a:	8b 55 18             	mov    0x18(%ebp),%edx
  80220d:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802211:	52                   	push   %edx
  802212:	50                   	push   %eax
  802213:	ff 75 10             	pushl  0x10(%ebp)
  802216:	ff 75 0c             	pushl  0xc(%ebp)
  802219:	ff 75 08             	pushl  0x8(%ebp)
  80221c:	6a 20                	push   $0x20
  80221e:	e8 32 fc ff ff       	call   801e55 <syscall>
  802223:	83 c4 18             	add    $0x18,%esp
	return ;
  802226:	90                   	nop
}
  802227:	c9                   	leave  
  802228:	c3                   	ret    

00802229 <chktst>:
void chktst(uint32 n)
{
  802229:	55                   	push   %ebp
  80222a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  80222c:	6a 00                	push   $0x0
  80222e:	6a 00                	push   $0x0
  802230:	6a 00                	push   $0x0
  802232:	6a 00                	push   $0x0
  802234:	ff 75 08             	pushl  0x8(%ebp)
  802237:	6a 22                	push   $0x22
  802239:	e8 17 fc ff ff       	call   801e55 <syscall>
  80223e:	83 c4 18             	add    $0x18,%esp
	return ;
  802241:	90                   	nop
}
  802242:	c9                   	leave  
  802243:	c3                   	ret    

00802244 <inctst>:

void inctst()
{
  802244:	55                   	push   %ebp
  802245:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  802247:	6a 00                	push   $0x0
  802249:	6a 00                	push   $0x0
  80224b:	6a 00                	push   $0x0
  80224d:	6a 00                	push   $0x0
  80224f:	6a 00                	push   $0x0
  802251:	6a 23                	push   $0x23
  802253:	e8 fd fb ff ff       	call   801e55 <syscall>
  802258:	83 c4 18             	add    $0x18,%esp
	return ;
  80225b:	90                   	nop
}
  80225c:	c9                   	leave  
  80225d:	c3                   	ret    

0080225e <gettst>:
uint32 gettst()
{
  80225e:	55                   	push   %ebp
  80225f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  802261:	6a 00                	push   $0x0
  802263:	6a 00                	push   $0x0
  802265:	6a 00                	push   $0x0
  802267:	6a 00                	push   $0x0
  802269:	6a 00                	push   $0x0
  80226b:	6a 24                	push   $0x24
  80226d:	e8 e3 fb ff ff       	call   801e55 <syscall>
  802272:	83 c4 18             	add    $0x18,%esp
}
  802275:	c9                   	leave  
  802276:	c3                   	ret    

00802277 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  802277:	55                   	push   %ebp
  802278:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  80227a:	6a 00                	push   $0x0
  80227c:	6a 00                	push   $0x0
  80227e:	6a 00                	push   $0x0
  802280:	6a 00                	push   $0x0
  802282:	6a 00                	push   $0x0
  802284:	6a 25                	push   $0x25
  802286:	e8 ca fb ff ff       	call   801e55 <syscall>
  80228b:	83 c4 18             	add    $0x18,%esp
  80228e:	a3 48 40 80 00       	mov    %eax,0x804048
	return uheapPlaceStrategy ;
  802293:	a1 48 40 80 00       	mov    0x804048,%eax
}
  802298:	c9                   	leave  
  802299:	c3                   	ret    

0080229a <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  80229a:	55                   	push   %ebp
  80229b:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  80229d:	8b 45 08             	mov    0x8(%ebp),%eax
  8022a0:	a3 48 40 80 00       	mov    %eax,0x804048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8022a5:	6a 00                	push   $0x0
  8022a7:	6a 00                	push   $0x0
  8022a9:	6a 00                	push   $0x0
  8022ab:	6a 00                	push   $0x0
  8022ad:	ff 75 08             	pushl  0x8(%ebp)
  8022b0:	6a 26                	push   $0x26
  8022b2:	e8 9e fb ff ff       	call   801e55 <syscall>
  8022b7:	83 c4 18             	add    $0x18,%esp
	return ;
  8022ba:	90                   	nop
}
  8022bb:	c9                   	leave  
  8022bc:	c3                   	ret    

008022bd <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8022bd:	55                   	push   %ebp
  8022be:	89 e5                	mov    %esp,%ebp
  8022c0:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8022c1:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8022c4:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8022c7:	8b 55 0c             	mov    0xc(%ebp),%edx
  8022ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8022cd:	6a 00                	push   $0x0
  8022cf:	53                   	push   %ebx
  8022d0:	51                   	push   %ecx
  8022d1:	52                   	push   %edx
  8022d2:	50                   	push   %eax
  8022d3:	6a 27                	push   $0x27
  8022d5:	e8 7b fb ff ff       	call   801e55 <syscall>
  8022da:	83 c4 18             	add    $0x18,%esp
}
  8022dd:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8022e0:	c9                   	leave  
  8022e1:	c3                   	ret    

008022e2 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8022e2:	55                   	push   %ebp
  8022e3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8022e5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8022e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8022eb:	6a 00                	push   $0x0
  8022ed:	6a 00                	push   $0x0
  8022ef:	6a 00                	push   $0x0
  8022f1:	52                   	push   %edx
  8022f2:	50                   	push   %eax
  8022f3:	6a 28                	push   $0x28
  8022f5:	e8 5b fb ff ff       	call   801e55 <syscall>
  8022fa:	83 c4 18             	add    $0x18,%esp
}
  8022fd:	c9                   	leave  
  8022fe:	c3                   	ret    

008022ff <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8022ff:	55                   	push   %ebp
  802300:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  802302:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802305:	8b 55 0c             	mov    0xc(%ebp),%edx
  802308:	8b 45 08             	mov    0x8(%ebp),%eax
  80230b:	6a 00                	push   $0x0
  80230d:	51                   	push   %ecx
  80230e:	ff 75 10             	pushl  0x10(%ebp)
  802311:	52                   	push   %edx
  802312:	50                   	push   %eax
  802313:	6a 29                	push   $0x29
  802315:	e8 3b fb ff ff       	call   801e55 <syscall>
  80231a:	83 c4 18             	add    $0x18,%esp
}
  80231d:	c9                   	leave  
  80231e:	c3                   	ret    

0080231f <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  80231f:	55                   	push   %ebp
  802320:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  802322:	6a 00                	push   $0x0
  802324:	6a 00                	push   $0x0
  802326:	ff 75 10             	pushl  0x10(%ebp)
  802329:	ff 75 0c             	pushl  0xc(%ebp)
  80232c:	ff 75 08             	pushl  0x8(%ebp)
  80232f:	6a 12                	push   $0x12
  802331:	e8 1f fb ff ff       	call   801e55 <syscall>
  802336:	83 c4 18             	add    $0x18,%esp
	return ;
  802339:	90                   	nop
}
  80233a:	c9                   	leave  
  80233b:	c3                   	ret    

0080233c <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  80233c:	55                   	push   %ebp
  80233d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  80233f:	8b 55 0c             	mov    0xc(%ebp),%edx
  802342:	8b 45 08             	mov    0x8(%ebp),%eax
  802345:	6a 00                	push   $0x0
  802347:	6a 00                	push   $0x0
  802349:	6a 00                	push   $0x0
  80234b:	52                   	push   %edx
  80234c:	50                   	push   %eax
  80234d:	6a 2a                	push   $0x2a
  80234f:	e8 01 fb ff ff       	call   801e55 <syscall>
  802354:	83 c4 18             	add    $0x18,%esp
	return;
  802357:	90                   	nop
}
  802358:	c9                   	leave  
  802359:	c3                   	ret    

0080235a <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  80235a:	55                   	push   %ebp
  80235b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  80235d:	6a 00                	push   $0x0
  80235f:	6a 00                	push   $0x0
  802361:	6a 00                	push   $0x0
  802363:	6a 00                	push   $0x0
  802365:	6a 00                	push   $0x0
  802367:	6a 2b                	push   $0x2b
  802369:	e8 e7 fa ff ff       	call   801e55 <syscall>
  80236e:	83 c4 18             	add    $0x18,%esp
}
  802371:	c9                   	leave  
  802372:	c3                   	ret    

00802373 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802373:	55                   	push   %ebp
  802374:	89 e5                	mov    %esp,%ebp
  802376:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802379:	83 ec 04             	sub    $0x4,%esp
  80237c:	68 08 39 80 00       	push   $0x803908
  802381:	68 0a 01 00 00       	push   $0x10a
  802386:	68 18 39 80 00       	push   $0x803918
  80238b:	e8 99 e0 ff ff       	call   800429 <_panic>

00802390 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802390:	55                   	push   %ebp
  802391:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802393:	6a 00                	push   $0x0
  802395:	6a 00                	push   $0x0
  802397:	6a 00                	push   $0x0
  802399:	ff 75 0c             	pushl  0xc(%ebp)
  80239c:	ff 75 08             	pushl  0x8(%ebp)
  80239f:	6a 33                	push   $0x33
  8023a1:	e8 af fa ff ff       	call   801e55 <syscall>
  8023a6:	83 c4 18             	add    $0x18,%esp
	return;
  8023a9:	90                   	nop
}
  8023aa:	c9                   	leave  
  8023ab:	c3                   	ret    

008023ac <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  8023ac:	55                   	push   %ebp
  8023ad:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  8023af:	6a 00                	push   $0x0
  8023b1:	6a 00                	push   $0x0
  8023b3:	6a 00                	push   $0x0
  8023b5:	ff 75 0c             	pushl  0xc(%ebp)
  8023b8:	ff 75 08             	pushl  0x8(%ebp)
  8023bb:	6a 34                	push   $0x34
  8023bd:	e8 93 fa ff ff       	call   801e55 <syscall>
  8023c2:	83 c4 18             	add    $0x18,%esp
	return ;
  8023c5:	90                   	nop
}
  8023c6:	c9                   	leave  
  8023c7:	c3                   	ret    

008023c8 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  8023c8:	55                   	push   %ebp
  8023c9:	89 e5                	mov    %esp,%ebp
  8023cb:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8023ce:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  8023d5:	eb 36                	jmp    80240d <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  8023d7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8023da:	c1 e0 04             	shl    $0x4,%eax
  8023dd:	05 60 40 80 00       	add    $0x804060,%eax
  8023e2:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8023e8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8023eb:	c1 e0 04             	shl    $0x4,%eax
  8023ee:	05 64 40 80 00       	add    $0x804064,%eax
  8023f3:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8023f9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8023fc:	c1 e0 04             	shl    $0x4,%eax
  8023ff:	05 6c 40 80 00       	add    $0x80406c,%eax
  802404:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  80240a:	ff 45 fc             	incl   -0x4(%ebp)
  80240d:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  802411:	7e c4                	jle    8023d7 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802413:	90                   	nop
  802414:	c9                   	leave  
  802415:	c3                   	ret    

00802416 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  802416:	55                   	push   %ebp
  802417:	89 e5                	mov    %esp,%ebp
  802419:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  80241c:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802423:	eb 24                	jmp    802449 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802425:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802428:	c1 e0 04             	shl    $0x4,%eax
  80242b:	05 6c 40 80 00       	add    $0x80406c,%eax
  802430:	8b 00                	mov    (%eax),%eax
  802432:	83 ec 04             	sub    $0x4,%esp
  802435:	50                   	push   %eax
  802436:	ff 75 f4             	pushl  -0xc(%ebp)
  802439:	68 28 39 80 00       	push   $0x803928
  80243e:	e8 b4 e2 ff ff       	call   8006f7 <cprintf>
  802443:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802446:	ff 45 f4             	incl   -0xc(%ebp)
  802449:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  80244d:	7e d6                	jle    802425 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  80244f:	90                   	nop
  802450:	c9                   	leave  
  802451:	c3                   	ret    

00802452 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  802452:	55                   	push   %ebp
  802453:	89 e5                	mov    %esp,%ebp
  802455:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  802458:	8b 45 08             	mov    0x8(%ebp),%eax
  80245b:	83 e8 0a             	sub    $0xa,%eax
  80245e:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  802461:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802464:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  802467:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80246a:	8a 00                	mov    (%eax),%al
  80246c:	0f b6 c0             	movzbl %al,%eax
  80246f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  802472:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802475:	ba 01 00 00 00       	mov    $0x1,%edx
  80247a:	88 c1                	mov    %al,%cl
  80247c:	d3 e2                	shl    %cl,%edx
  80247e:	89 d0                	mov    %edx,%eax

}
  802480:	c9                   	leave  
  802481:	c3                   	ret    

00802482 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  802482:	55                   	push   %ebp
  802483:	89 e5                	mov    %esp,%ebp
  802485:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  802488:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80248c:	75 0a                	jne    802498 <alloc_block+0x16>
  80248e:	b8 00 00 00 00       	mov    $0x0,%eax
  802493:	e9 9e 04 00 00       	jmp    802936 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  802498:	8b 45 08             	mov    0x8(%ebp),%eax
  80249b:	83 c0 0a             	add    $0xa,%eax
  80249e:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  8024a1:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  8024a8:	eb 1e                	jmp    8024c8 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  8024aa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8024ad:	ba 01 00 00 00       	mov    $0x1,%edx
  8024b2:	88 c1                	mov    %al,%cl
  8024b4:	d3 e2                	shl    %cl,%edx
  8024b6:	89 d0                	mov    %edx,%eax
  8024b8:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8024bb:	72 08                	jb     8024c5 <alloc_block+0x43>
			level=i;
  8024bd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8024c0:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  8024c3:	eb 09                	jmp    8024ce <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  8024c5:	ff 45 f0             	incl   -0x10(%ebp)
  8024c8:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  8024cc:	7e dc                	jle    8024aa <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  8024ce:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  8024d5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8024d8:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8024db:	eb 23                	jmp    802500 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  8024dd:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8024e0:	c1 e0 04             	shl    $0x4,%eax
  8024e3:	05 6c 40 80 00       	add    $0x80406c,%eax
  8024e8:	8b 00                	mov    (%eax),%eax
  8024ea:	85 c0                	test   %eax,%eax
  8024ec:	74 0f                	je     8024fd <alloc_block+0x7b>
			found = 1;
  8024ee:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  8024f5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8024f8:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  8024fb:	eb 09                	jmp    802506 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  8024fd:	ff 45 e4             	incl   -0x1c(%ebp)
  802500:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  802504:	7e d7                	jle    8024dd <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  802506:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80250a:	0f 85 4e 03 00 00    	jne    80285e <alloc_block+0x3dc>

		void *address = create_buddy_space();
  802510:	e8 57 f2 ff ff       	call   80176c <create_buddy_space>
  802515:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  802518:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  80251c:	75 0a                	jne    802528 <alloc_block+0xa6>
  80251e:	b8 00 00 00 00       	mov    $0x0,%eax
  802523:	e9 0e 04 00 00       	jmp    802936 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  802528:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80252b:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  80252e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802531:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802534:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802537:	05 00 08 00 00       	add    $0x800,%eax
  80253c:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  80253f:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802542:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  802545:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802548:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  80254c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80254f:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  802552:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802555:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  802559:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80255c:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  80255f:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  802563:	75 14                	jne    802579 <alloc_block+0xf7>
  802565:	83 ec 04             	sub    $0x4,%esp
  802568:	68 38 39 80 00       	push   $0x803938
  80256d:	6a 5a                	push   $0x5a
  80256f:	68 5b 39 80 00       	push   $0x80395b
  802574:	e8 b0 de ff ff       	call   800429 <_panic>
  802579:	8b 15 10 41 80 00    	mov    0x804110,%edx
  80257f:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802582:	89 50 02             	mov    %edx,0x2(%eax)
  802585:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802588:	8b 40 02             	mov    0x2(%eax),%eax
  80258b:	85 c0                	test   %eax,%eax
  80258d:	74 0d                	je     80259c <alloc_block+0x11a>
  80258f:	a1 10 41 80 00       	mov    0x804110,%eax
  802594:	8b 55 cc             	mov    -0x34(%ebp),%edx
  802597:	89 50 06             	mov    %edx,0x6(%eax)
  80259a:	eb 08                	jmp    8025a4 <alloc_block+0x122>
  80259c:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80259f:	a3 14 41 80 00       	mov    %eax,0x804114
  8025a4:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8025a7:	a3 10 41 80 00       	mov    %eax,0x804110
  8025ac:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8025af:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8025b6:	a1 1c 41 80 00       	mov    0x80411c,%eax
  8025bb:	40                   	inc    %eax
  8025bc:	a3 1c 41 80 00       	mov    %eax,0x80411c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  8025c1:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  8025c5:	75 14                	jne    8025db <alloc_block+0x159>
  8025c7:	83 ec 04             	sub    $0x4,%esp
  8025ca:	68 38 39 80 00       	push   $0x803938
  8025cf:	6a 5b                	push   $0x5b
  8025d1:	68 5b 39 80 00       	push   $0x80395b
  8025d6:	e8 4e de ff ff       	call   800429 <_panic>
  8025db:	8b 15 10 41 80 00    	mov    0x804110,%edx
  8025e1:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8025e4:	89 50 02             	mov    %edx,0x2(%eax)
  8025e7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8025ea:	8b 40 02             	mov    0x2(%eax),%eax
  8025ed:	85 c0                	test   %eax,%eax
  8025ef:	74 0d                	je     8025fe <alloc_block+0x17c>
  8025f1:	a1 10 41 80 00       	mov    0x804110,%eax
  8025f6:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8025f9:	89 50 06             	mov    %edx,0x6(%eax)
  8025fc:	eb 08                	jmp    802606 <alloc_block+0x184>
  8025fe:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802601:	a3 14 41 80 00       	mov    %eax,0x804114
  802606:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802609:	a3 10 41 80 00       	mov    %eax,0x804110
  80260e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802611:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802618:	a1 1c 41 80 00       	mov    0x80411c,%eax
  80261d:	40                   	inc    %eax
  80261e:	a3 1c 41 80 00       	mov    %eax,0x80411c
		first_free_level=BUDDY_UPPER_LEVEL;
  802623:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  80262a:	e9 2f 02 00 00       	jmp    80285e <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  80262f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802632:	c1 e0 04             	shl    $0x4,%eax
  802635:	05 60 40 80 00       	add    $0x804060,%eax
  80263a:	8b 00                	mov    (%eax),%eax
  80263c:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  80263f:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802643:	75 14                	jne    802659 <alloc_block+0x1d7>
  802645:	83 ec 04             	sub    $0x4,%esp
  802648:	68 73 39 80 00       	push   $0x803973
  80264d:	6a 62                	push   $0x62
  80264f:	68 5b 39 80 00       	push   $0x80395b
  802654:	e8 d0 dd ff ff       	call   800429 <_panic>
  802659:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80265c:	8b 40 02             	mov    0x2(%eax),%eax
  80265f:	85 c0                	test   %eax,%eax
  802661:	74 11                	je     802674 <alloc_block+0x1f2>
  802663:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802666:	8b 40 02             	mov    0x2(%eax),%eax
  802669:	8b 55 c8             	mov    -0x38(%ebp),%edx
  80266c:	8b 52 06             	mov    0x6(%edx),%edx
  80266f:	89 50 06             	mov    %edx,0x6(%eax)
  802672:	eb 14                	jmp    802688 <alloc_block+0x206>
  802674:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802677:	8b 40 06             	mov    0x6(%eax),%eax
  80267a:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80267d:	c1 e2 04             	shl    $0x4,%edx
  802680:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802686:	89 02                	mov    %eax,(%edx)
  802688:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80268b:	8b 40 06             	mov    0x6(%eax),%eax
  80268e:	85 c0                	test   %eax,%eax
  802690:	74 11                	je     8026a3 <alloc_block+0x221>
  802692:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802695:	8b 40 06             	mov    0x6(%eax),%eax
  802698:	8b 55 c8             	mov    -0x38(%ebp),%edx
  80269b:	8b 52 02             	mov    0x2(%edx),%edx
  80269e:	89 50 02             	mov    %edx,0x2(%eax)
  8026a1:	eb 14                	jmp    8026b7 <alloc_block+0x235>
  8026a3:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8026a6:	8b 40 02             	mov    0x2(%eax),%eax
  8026a9:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8026ac:	c1 e2 04             	shl    $0x4,%edx
  8026af:	81 c2 60 40 80 00    	add    $0x804060,%edx
  8026b5:	89 02                	mov    %eax,(%edx)
  8026b7:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8026ba:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8026c1:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8026c4:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8026cb:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026ce:	c1 e0 04             	shl    $0x4,%eax
  8026d1:	05 6c 40 80 00       	add    $0x80406c,%eax
  8026d6:	8b 00                	mov    (%eax),%eax
  8026d8:	8d 50 ff             	lea    -0x1(%eax),%edx
  8026db:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026de:	c1 e0 04             	shl    $0x4,%eax
  8026e1:	05 6c 40 80 00       	add    $0x80406c,%eax
  8026e6:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  8026e8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026eb:	48                   	dec    %eax
  8026ec:	ba 01 00 00 00       	mov    $0x1,%edx
  8026f1:	88 c1                	mov    %al,%cl
  8026f3:	d3 e2                	shl    %cl,%edx
  8026f5:	89 d0                	mov    %edx,%eax
  8026f7:	89 c2                	mov    %eax,%edx
  8026f9:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8026fc:	31 d0                	xor    %edx,%eax
  8026fe:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  802701:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802704:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  802707:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80270a:	8d 50 ff             	lea    -0x1(%eax),%edx
  80270d:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802710:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  802712:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802715:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  802719:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80271c:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802720:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802723:	8d 50 ff             	lea    -0x1(%eax),%edx
  802726:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802729:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  80272b:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  80272f:	75 14                	jne    802745 <alloc_block+0x2c3>
  802731:	83 ec 04             	sub    $0x4,%esp
  802734:	68 38 39 80 00       	push   $0x803938
  802739:	6a 69                	push   $0x69
  80273b:	68 5b 39 80 00       	push   $0x80395b
  802740:	e8 e4 dc ff ff       	call   800429 <_panic>
  802745:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802748:	48                   	dec    %eax
  802749:	c1 e0 04             	shl    $0x4,%eax
  80274c:	05 60 40 80 00       	add    $0x804060,%eax
  802751:	8b 10                	mov    (%eax),%edx
  802753:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802756:	89 50 02             	mov    %edx,0x2(%eax)
  802759:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80275c:	8b 40 02             	mov    0x2(%eax),%eax
  80275f:	85 c0                	test   %eax,%eax
  802761:	74 16                	je     802779 <alloc_block+0x2f7>
  802763:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802766:	48                   	dec    %eax
  802767:	c1 e0 04             	shl    $0x4,%eax
  80276a:	05 60 40 80 00       	add    $0x804060,%eax
  80276f:	8b 00                	mov    (%eax),%eax
  802771:	8b 55 c0             	mov    -0x40(%ebp),%edx
  802774:	89 50 06             	mov    %edx,0x6(%eax)
  802777:	eb 12                	jmp    80278b <alloc_block+0x309>
  802779:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80277c:	48                   	dec    %eax
  80277d:	c1 e0 04             	shl    $0x4,%eax
  802780:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802786:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802789:	89 02                	mov    %eax,(%edx)
  80278b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80278e:	48                   	dec    %eax
  80278f:	c1 e0 04             	shl    $0x4,%eax
  802792:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802798:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80279b:	89 02                	mov    %eax,(%edx)
  80279d:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8027a0:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8027a7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8027aa:	48                   	dec    %eax
  8027ab:	89 c2                	mov    %eax,%edx
  8027ad:	c1 e2 04             	shl    $0x4,%edx
  8027b0:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  8027b6:	8b 12                	mov    (%edx),%edx
  8027b8:	42                   	inc    %edx
  8027b9:	c1 e0 04             	shl    $0x4,%eax
  8027bc:	05 6c 40 80 00       	add    $0x80406c,%eax
  8027c1:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  8027c3:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  8027c7:	75 14                	jne    8027dd <alloc_block+0x35b>
  8027c9:	83 ec 04             	sub    $0x4,%esp
  8027cc:	68 38 39 80 00       	push   $0x803938
  8027d1:	6a 6a                	push   $0x6a
  8027d3:	68 5b 39 80 00       	push   $0x80395b
  8027d8:	e8 4c dc ff ff       	call   800429 <_panic>
  8027dd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8027e0:	48                   	dec    %eax
  8027e1:	c1 e0 04             	shl    $0x4,%eax
  8027e4:	05 60 40 80 00       	add    $0x804060,%eax
  8027e9:	8b 10                	mov    (%eax),%edx
  8027eb:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8027ee:	89 50 02             	mov    %edx,0x2(%eax)
  8027f1:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8027f4:	8b 40 02             	mov    0x2(%eax),%eax
  8027f7:	85 c0                	test   %eax,%eax
  8027f9:	74 16                	je     802811 <alloc_block+0x38f>
  8027fb:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8027fe:	48                   	dec    %eax
  8027ff:	c1 e0 04             	shl    $0x4,%eax
  802802:	05 60 40 80 00       	add    $0x804060,%eax
  802807:	8b 00                	mov    (%eax),%eax
  802809:	8b 55 c8             	mov    -0x38(%ebp),%edx
  80280c:	89 50 06             	mov    %edx,0x6(%eax)
  80280f:	eb 12                	jmp    802823 <alloc_block+0x3a1>
  802811:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802814:	48                   	dec    %eax
  802815:	c1 e0 04             	shl    $0x4,%eax
  802818:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  80281e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802821:	89 02                	mov    %eax,(%edx)
  802823:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802826:	48                   	dec    %eax
  802827:	c1 e0 04             	shl    $0x4,%eax
  80282a:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802830:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802833:	89 02                	mov    %eax,(%edx)
  802835:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802838:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80283f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802842:	48                   	dec    %eax
  802843:	89 c2                	mov    %eax,%edx
  802845:	c1 e2 04             	shl    $0x4,%edx
  802848:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  80284e:	8b 12                	mov    (%edx),%edx
  802850:	42                   	inc    %edx
  802851:	c1 e0 04             	shl    $0x4,%eax
  802854:	05 6c 40 80 00       	add    $0x80406c,%eax
  802859:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  80285b:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  80285e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802861:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802864:	0f 87 c5 fd ff ff    	ja     80262f <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  80286a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80286d:	c1 e0 04             	shl    $0x4,%eax
  802870:	05 60 40 80 00       	add    $0x804060,%eax
  802875:	8b 00                	mov    (%eax),%eax
  802877:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  80287a:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  80287e:	75 14                	jne    802894 <alloc_block+0x412>
  802880:	83 ec 04             	sub    $0x4,%esp
  802883:	68 73 39 80 00       	push   $0x803973
  802888:	6a 6e                	push   $0x6e
  80288a:	68 5b 39 80 00       	push   $0x80395b
  80288f:	e8 95 db ff ff       	call   800429 <_panic>
  802894:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802897:	8b 40 02             	mov    0x2(%eax),%eax
  80289a:	85 c0                	test   %eax,%eax
  80289c:	74 11                	je     8028af <alloc_block+0x42d>
  80289e:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8028a1:	8b 40 02             	mov    0x2(%eax),%eax
  8028a4:	8b 55 bc             	mov    -0x44(%ebp),%edx
  8028a7:	8b 52 06             	mov    0x6(%edx),%edx
  8028aa:	89 50 06             	mov    %edx,0x6(%eax)
  8028ad:	eb 14                	jmp    8028c3 <alloc_block+0x441>
  8028af:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8028b2:	8b 40 06             	mov    0x6(%eax),%eax
  8028b5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8028b8:	c1 e2 04             	shl    $0x4,%edx
  8028bb:	81 c2 64 40 80 00    	add    $0x804064,%edx
  8028c1:	89 02                	mov    %eax,(%edx)
  8028c3:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8028c6:	8b 40 06             	mov    0x6(%eax),%eax
  8028c9:	85 c0                	test   %eax,%eax
  8028cb:	74 11                	je     8028de <alloc_block+0x45c>
  8028cd:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8028d0:	8b 40 06             	mov    0x6(%eax),%eax
  8028d3:	8b 55 bc             	mov    -0x44(%ebp),%edx
  8028d6:	8b 52 02             	mov    0x2(%edx),%edx
  8028d9:	89 50 02             	mov    %edx,0x2(%eax)
  8028dc:	eb 14                	jmp    8028f2 <alloc_block+0x470>
  8028de:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8028e1:	8b 40 02             	mov    0x2(%eax),%eax
  8028e4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8028e7:	c1 e2 04             	shl    $0x4,%edx
  8028ea:	81 c2 60 40 80 00    	add    $0x804060,%edx
  8028f0:	89 02                	mov    %eax,(%edx)
  8028f2:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8028f5:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8028fc:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8028ff:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802906:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802909:	c1 e0 04             	shl    $0x4,%eax
  80290c:	05 6c 40 80 00       	add    $0x80406c,%eax
  802911:	8b 00                	mov    (%eax),%eax
  802913:	8d 50 ff             	lea    -0x1(%eax),%edx
  802916:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802919:	c1 e0 04             	shl    $0x4,%eax
  80291c:	05 6c 40 80 00       	add    $0x80406c,%eax
  802921:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  802923:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802926:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  80292a:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80292d:	83 c0 0a             	add    $0xa,%eax
  802930:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  802933:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  802936:	c9                   	leave  
  802937:	c3                   	ret    

00802938 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  802938:	55                   	push   %ebp
  802939:	89 e5                	mov    %esp,%ebp
  80293b:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  80293e:	8b 45 08             	mov    0x8(%ebp),%eax
  802941:	83 e8 0a             	sub    $0xa,%eax
  802944:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  802947:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80294a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  80294d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802950:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802954:	e9 1a 01 00 00       	jmp    802a73 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802959:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80295c:	83 c0 0a             	add    $0xa,%eax
  80295f:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  802962:	ff 75 ec             	pushl  -0x14(%ebp)
  802965:	e8 e8 fa ff ff       	call   802452 <get_block_size>
  80296a:	83 c4 04             	add    $0x4,%esp
  80296d:	33 45 f4             	xor    -0xc(%ebp),%eax
  802970:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  802973:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802976:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  802979:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80297c:	8a 40 01             	mov    0x1(%eax),%al
  80297f:	3c 01                	cmp    $0x1,%al
  802981:	0f 85 f9 00 00 00    	jne    802a80 <free_block+0x148>
  802987:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80298a:	8a 10                	mov    (%eax),%dl
  80298c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80298f:	8a 00                	mov    (%eax),%al
  802991:	38 c2                	cmp    %al,%dl
  802993:	0f 85 e7 00 00 00    	jne    802a80 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  802999:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80299c:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80299f:	73 06                	jae    8029a7 <free_block+0x6f>
  8029a1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8029a4:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  8029a7:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8029ab:	75 17                	jne    8029c4 <free_block+0x8c>
  8029ad:	83 ec 04             	sub    $0x4,%esp
  8029b0:	68 73 39 80 00       	push   $0x803973
  8029b5:	68 83 00 00 00       	push   $0x83
  8029ba:	68 5b 39 80 00       	push   $0x80395b
  8029bf:	e8 65 da ff ff       	call   800429 <_panic>
  8029c4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029c7:	8b 40 02             	mov    0x2(%eax),%eax
  8029ca:	85 c0                	test   %eax,%eax
  8029cc:	74 11                	je     8029df <free_block+0xa7>
  8029ce:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029d1:	8b 40 02             	mov    0x2(%eax),%eax
  8029d4:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8029d7:	8b 52 06             	mov    0x6(%edx),%edx
  8029da:	89 50 06             	mov    %edx,0x6(%eax)
  8029dd:	eb 19                	jmp    8029f8 <free_block+0xc0>
  8029df:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029e2:	8a 00                	mov    (%eax),%al
  8029e4:	0f b6 d0             	movzbl %al,%edx
  8029e7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029ea:	8b 40 06             	mov    0x6(%eax),%eax
  8029ed:	c1 e2 04             	shl    $0x4,%edx
  8029f0:	81 c2 64 40 80 00    	add    $0x804064,%edx
  8029f6:	89 02                	mov    %eax,(%edx)
  8029f8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029fb:	8b 40 06             	mov    0x6(%eax),%eax
  8029fe:	85 c0                	test   %eax,%eax
  802a00:	74 11                	je     802a13 <free_block+0xdb>
  802a02:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a05:	8b 40 06             	mov    0x6(%eax),%eax
  802a08:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802a0b:	8b 52 02             	mov    0x2(%edx),%edx
  802a0e:	89 50 02             	mov    %edx,0x2(%eax)
  802a11:	eb 19                	jmp    802a2c <free_block+0xf4>
  802a13:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a16:	8a 00                	mov    (%eax),%al
  802a18:	0f b6 d0             	movzbl %al,%edx
  802a1b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a1e:	8b 40 02             	mov    0x2(%eax),%eax
  802a21:	c1 e2 04             	shl    $0x4,%edx
  802a24:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802a2a:	89 02                	mov    %eax,(%edx)
  802a2c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a2f:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802a36:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a39:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802a40:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a43:	8a 00                	mov    (%eax),%al
  802a45:	0f b6 c0             	movzbl %al,%eax
  802a48:	89 c2                	mov    %eax,%edx
  802a4a:	c1 e2 04             	shl    $0x4,%edx
  802a4d:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802a53:	8b 12                	mov    (%edx),%edx
  802a55:	4a                   	dec    %edx
  802a56:	c1 e0 04             	shl    $0x4,%eax
  802a59:	05 6c 40 80 00       	add    $0x80406c,%eax
  802a5e:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  802a60:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a63:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  802a66:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a69:	8a 00                	mov    (%eax),%al
  802a6b:	8d 50 01             	lea    0x1(%eax),%edx
  802a6e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a71:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802a73:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a76:	8a 00                	mov    (%eax),%al
  802a78:	3c 0b                	cmp    $0xb,%al
  802a7a:	0f 86 d9 fe ff ff    	jbe    802959 <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  802a80:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a83:	8a 00                	mov    (%eax),%al
  802a85:	3c 0b                	cmp    $0xb,%al
  802a87:	76 1c                	jbe    802aa5 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802a89:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a8c:	83 c0 0a             	add    $0xa,%eax
  802a8f:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  802a92:	83 ec 0c             	sub    $0xc,%esp
  802a95:	ff 75 e0             	pushl  -0x20(%ebp)
  802a98:	e8 19 ed ff ff       	call   8017b6 <delete_buddy_space>
  802a9d:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  802aa0:	e9 af 00 00 00       	jmp    802b54 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  802aa5:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  802aa9:	75 17                	jne    802ac2 <free_block+0x18a>
  802aab:	83 ec 04             	sub    $0x4,%esp
  802aae:	68 38 39 80 00       	push   $0x803938
  802ab3:	68 8d 00 00 00       	push   $0x8d
  802ab8:	68 5b 39 80 00       	push   $0x80395b
  802abd:	e8 67 d9 ff ff       	call   800429 <_panic>
  802ac2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ac5:	8a 00                	mov    (%eax),%al
  802ac7:	0f b6 c0             	movzbl %al,%eax
  802aca:	c1 e0 04             	shl    $0x4,%eax
  802acd:	05 60 40 80 00       	add    $0x804060,%eax
  802ad2:	8b 10                	mov    (%eax),%edx
  802ad4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ad7:	89 50 02             	mov    %edx,0x2(%eax)
  802ada:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802add:	8b 40 02             	mov    0x2(%eax),%eax
  802ae0:	85 c0                	test   %eax,%eax
  802ae2:	74 1a                	je     802afe <free_block+0x1c6>
  802ae4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ae7:	8a 00                	mov    (%eax),%al
  802ae9:	0f b6 c0             	movzbl %al,%eax
  802aec:	c1 e0 04             	shl    $0x4,%eax
  802aef:	05 60 40 80 00       	add    $0x804060,%eax
  802af4:	8b 00                	mov    (%eax),%eax
  802af6:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802af9:	89 50 06             	mov    %edx,0x6(%eax)
  802afc:	eb 16                	jmp    802b14 <free_block+0x1dc>
  802afe:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b01:	8a 00                	mov    (%eax),%al
  802b03:	0f b6 c0             	movzbl %al,%eax
  802b06:	c1 e0 04             	shl    $0x4,%eax
  802b09:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802b0f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b12:	89 02                	mov    %eax,(%edx)
  802b14:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b17:	8a 00                	mov    (%eax),%al
  802b19:	0f b6 c0             	movzbl %al,%eax
  802b1c:	c1 e0 04             	shl    $0x4,%eax
  802b1f:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802b25:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b28:	89 02                	mov    %eax,(%edx)
  802b2a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b2d:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802b34:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b37:	8a 00                	mov    (%eax),%al
  802b39:	0f b6 c0             	movzbl %al,%eax
  802b3c:	89 c2                	mov    %eax,%edx
  802b3e:	c1 e2 04             	shl    $0x4,%edx
  802b41:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802b47:	8b 12                	mov    (%edx),%edx
  802b49:	42                   	inc    %edx
  802b4a:	c1 e0 04             	shl    $0x4,%eax
  802b4d:	05 6c 40 80 00       	add    $0x80406c,%eax
  802b52:	89 10                	mov    %edx,(%eax)
}
  802b54:	90                   	nop
  802b55:	c9                   	leave  
  802b56:	c3                   	ret    

00802b57 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  802b57:	55                   	push   %ebp
  802b58:	89 e5                	mov    %esp,%ebp
  802b5a:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if(va==NULL) return alloc_block(newSize);
  802b5d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802b61:	75 13                	jne    802b76 <realloc_block+0x1f>
  802b63:	83 ec 0c             	sub    $0xc,%esp
  802b66:	ff 75 0c             	pushl  0xc(%ebp)
  802b69:	e8 14 f9 ff ff       	call   802482 <alloc_block>
  802b6e:	83 c4 10             	add    $0x10,%esp
  802b71:	e9 a7 03 00 00       	jmp    802f1d <realloc_block+0x3c6>
	if(newSize==0){
  802b76:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802b7a:	75 18                	jne    802b94 <realloc_block+0x3d>
		free_block(va);
  802b7c:	83 ec 0c             	sub    $0xc,%esp
  802b7f:	ff 75 08             	pushl  0x8(%ebp)
  802b82:	e8 b1 fd ff ff       	call   802938 <free_block>
  802b87:	83 c4 10             	add    $0x10,%esp
		return NULL;
  802b8a:	b8 00 00 00 00       	mov    $0x0,%eax
  802b8f:	e9 89 03 00 00       	jmp    802f1d <realloc_block+0x3c6>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
  802b94:	8b 45 08             	mov    0x8(%ebp),%eax
  802b97:	83 e8 0a             	sub    $0xa,%eax
  802b9a:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
  802b9d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ba0:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 real_size= newSize+META_DATA_SIZE;
  802ba3:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ba6:	83 c0 0a             	add    $0xa,%eax
  802ba9:	89 45 dc             	mov    %eax,-0x24(%ebp)
	int needed_level=-1;
  802bac:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  802bb3:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802bba:	eb 1e                	jmp    802bda <realloc_block+0x83>
		if(BLOCK_SIZE(i)>=real_size){
  802bbc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802bbf:	ba 01 00 00 00       	mov    $0x1,%edx
  802bc4:	88 c1                	mov    %al,%cl
  802bc6:	d3 e2                	shl    %cl,%edx
  802bc8:	89 d0                	mov    %edx,%eax
  802bca:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  802bcd:	72 08                	jb     802bd7 <realloc_block+0x80>
			needed_level=i;
  802bcf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802bd2:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802bd5:	eb 09                	jmp    802be0 <realloc_block+0x89>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
	uint32 real_size= newSize+META_DATA_SIZE;
	int needed_level=-1;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  802bd7:	ff 45 f0             	incl   -0x10(%ebp)
  802bda:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802bde:	7e dc                	jle    802bbc <realloc_block+0x65>
		if(BLOCK_SIZE(i)>=real_size){
			needed_level=i;
			break;
		}
	}
	if(needed_level==-1) return NULL;
  802be0:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  802be4:	75 0a                	jne    802bf0 <realloc_block+0x99>
  802be6:	b8 00 00 00 00       	mov    $0x0,%eax
  802beb:	e9 2d 03 00 00       	jmp    802f1d <realloc_block+0x3c6>
	if(needed_level<=cur->level){
  802bf0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802bf3:	8a 00                	mov    (%eax),%al
  802bf5:	0f b6 c0             	movzbl %al,%eax
  802bf8:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802bfb:	0f 8c 0b 01 00 00    	jl     802d0c <realloc_block+0x1b5>
		while(cur->level>needed_level){
  802c01:	e9 ed 00 00 00       	jmp    802cf3 <realloc_block+0x19c>
			uint32 baddress= (address^BLOCK_SIZE((cur->level-1)));
  802c06:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802c09:	8a 00                	mov    (%eax),%al
  802c0b:	0f b6 c0             	movzbl %al,%eax
  802c0e:	48                   	dec    %eax
  802c0f:	ba 01 00 00 00       	mov    $0x1,%edx
  802c14:	88 c1                	mov    %al,%cl
  802c16:	d3 e2                	shl    %cl,%edx
  802c18:	89 d0                	mov    %edx,%eax
  802c1a:	33 45 e4             	xor    -0x1c(%ebp),%eax
  802c1d:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)baddress;
  802c20:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802c23:	89 45 d4             	mov    %eax,-0x2c(%ebp)
			cur->level--;
  802c26:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802c29:	8a 00                	mov    (%eax),%al
  802c2b:	8d 50 ff             	lea    -0x1(%eax),%edx
  802c2e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802c31:	88 10                	mov    %dl,(%eax)
			buddy->level=cur->level;
  802c33:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802c36:	8a 10                	mov    (%eax),%dl
  802c38:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c3b:	88 10                	mov    %dl,(%eax)
			buddy->is_free=1;
  802c3d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c40:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
  802c44:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802c48:	75 17                	jne    802c61 <realloc_block+0x10a>
  802c4a:	83 ec 04             	sub    $0x4,%esp
  802c4d:	68 38 39 80 00       	push   $0x803938
  802c52:	68 b4 00 00 00       	push   $0xb4
  802c57:	68 5b 39 80 00       	push   $0x80395b
  802c5c:	e8 c8 d7 ff ff       	call   800429 <_panic>
  802c61:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c64:	8a 00                	mov    (%eax),%al
  802c66:	0f b6 c0             	movzbl %al,%eax
  802c69:	c1 e0 04             	shl    $0x4,%eax
  802c6c:	05 60 40 80 00       	add    $0x804060,%eax
  802c71:	8b 10                	mov    (%eax),%edx
  802c73:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c76:	89 50 02             	mov    %edx,0x2(%eax)
  802c79:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c7c:	8b 40 02             	mov    0x2(%eax),%eax
  802c7f:	85 c0                	test   %eax,%eax
  802c81:	74 1a                	je     802c9d <realloc_block+0x146>
  802c83:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c86:	8a 00                	mov    (%eax),%al
  802c88:	0f b6 c0             	movzbl %al,%eax
  802c8b:	c1 e0 04             	shl    $0x4,%eax
  802c8e:	05 60 40 80 00       	add    $0x804060,%eax
  802c93:	8b 00                	mov    (%eax),%eax
  802c95:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802c98:	89 50 06             	mov    %edx,0x6(%eax)
  802c9b:	eb 16                	jmp    802cb3 <realloc_block+0x15c>
  802c9d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ca0:	8a 00                	mov    (%eax),%al
  802ca2:	0f b6 c0             	movzbl %al,%eax
  802ca5:	c1 e0 04             	shl    $0x4,%eax
  802ca8:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802cae:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802cb1:	89 02                	mov    %eax,(%edx)
  802cb3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802cb6:	8a 00                	mov    (%eax),%al
  802cb8:	0f b6 c0             	movzbl %al,%eax
  802cbb:	c1 e0 04             	shl    $0x4,%eax
  802cbe:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802cc4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802cc7:	89 02                	mov    %eax,(%edx)
  802cc9:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ccc:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802cd3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802cd6:	8a 00                	mov    (%eax),%al
  802cd8:	0f b6 c0             	movzbl %al,%eax
  802cdb:	89 c2                	mov    %eax,%edx
  802cdd:	c1 e2 04             	shl    $0x4,%edx
  802ce0:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802ce6:	8b 12                	mov    (%edx),%edx
  802ce8:	42                   	inc    %edx
  802ce9:	c1 e0 04             	shl    $0x4,%eax
  802cec:	05 6c 40 80 00       	add    $0x80406c,%eax
  802cf1:	89 10                	mov    %edx,(%eax)
			break;
		}
	}
	if(needed_level==-1) return NULL;
	if(needed_level<=cur->level){
		while(cur->level>needed_level){
  802cf3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802cf6:	8a 00                	mov    (%eax),%al
  802cf8:	0f b6 c0             	movzbl %al,%eax
  802cfb:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802cfe:	0f 8f 02 ff ff ff    	jg     802c06 <realloc_block+0xaf>
			cur->level--;
			buddy->level=cur->level;
			buddy->is_free=1;
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
		}
		return va;
  802d04:	8b 45 08             	mov    0x8(%ebp),%eax
  802d07:	e9 11 02 00 00       	jmp    802f1d <realloc_block+0x3c6>
	}
	uint32 check_address=address;
  802d0c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d0f:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int check_level=cur->level;
  802d12:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802d15:	8a 00                	mov    (%eax),%al
  802d17:	0f b6 c0             	movzbl %al,%eax
  802d1a:	89 45 e8             	mov    %eax,-0x18(%ebp)
	while(check_level<needed_level){
  802d1d:	eb 42                	jmp    802d61 <realloc_block+0x20a>
		uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  802d1f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802d22:	ba 01 00 00 00       	mov    $0x1,%edx
  802d27:	88 c1                	mov    %al,%cl
  802d29:	d3 e2                	shl    %cl,%edx
  802d2b:	89 d0                	mov    %edx,%eax
  802d2d:	33 45 ec             	xor    -0x14(%ebp),%eax
  802d30:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  802d33:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802d36:	89 45 cc             	mov    %eax,-0x34(%ebp)
		if(buddy->is_free==1 && buddy->level==check_level){
  802d39:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802d3c:	8a 40 01             	mov    0x1(%eax),%al
  802d3f:	3c 01                	cmp    $0x1,%al
  802d41:	75 26                	jne    802d69 <realloc_block+0x212>
  802d43:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802d46:	8a 00                	mov    (%eax),%al
  802d48:	0f b6 c0             	movzbl %al,%eax
  802d4b:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  802d4e:	75 19                	jne    802d69 <realloc_block+0x212>
			if(buddy_address<check_address) check_address=buddy_address;
  802d50:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802d53:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802d56:	73 06                	jae    802d5e <realloc_block+0x207>
  802d58:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802d5b:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  802d5e:	ff 45 e8             	incl   -0x18(%ebp)
		}
		return va;
	}
	uint32 check_address=address;
	int check_level=cur->level;
	while(check_level<needed_level){
  802d61:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802d64:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802d67:	7c b6                	jl     802d1f <realloc_block+0x1c8>
			check_level++;
		}
		else break;

	}
	if(check_level==needed_level){
  802d69:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802d6c:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802d6f:	0f 85 56 01 00 00    	jne    802ecb <realloc_block+0x374>
		check_address=address;
  802d75:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d78:	89 45 ec             	mov    %eax,-0x14(%ebp)
		check_level=cur->level;
  802d7b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802d7e:	8a 00                	mov    (%eax),%al
  802d80:	0f b6 c0             	movzbl %al,%eax
  802d83:	89 45 e8             	mov    %eax,-0x18(%ebp)
		while(check_level<needed_level){
  802d86:	e9 e4 00 00 00       	jmp    802e6f <realloc_block+0x318>
			uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  802d8b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802d8e:	ba 01 00 00 00       	mov    $0x1,%edx
  802d93:	88 c1                	mov    %al,%cl
  802d95:	d3 e2                	shl    %cl,%edx
  802d97:	89 d0                	mov    %edx,%eax
  802d99:	33 45 ec             	xor    -0x14(%ebp),%eax
  802d9c:	89 45 c8             	mov    %eax,-0x38(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  802d9f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802da2:	89 45 c4             	mov    %eax,-0x3c(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  802da5:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  802da9:	75 17                	jne    802dc2 <realloc_block+0x26b>
  802dab:	83 ec 04             	sub    $0x4,%esp
  802dae:	68 73 39 80 00       	push   $0x803973
  802db3:	68 ca 00 00 00       	push   $0xca
  802db8:	68 5b 39 80 00       	push   $0x80395b
  802dbd:	e8 67 d6 ff ff       	call   800429 <_panic>
  802dc2:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802dc5:	8b 40 02             	mov    0x2(%eax),%eax
  802dc8:	85 c0                	test   %eax,%eax
  802dca:	74 11                	je     802ddd <realloc_block+0x286>
  802dcc:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802dcf:	8b 40 02             	mov    0x2(%eax),%eax
  802dd2:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802dd5:	8b 52 06             	mov    0x6(%edx),%edx
  802dd8:	89 50 06             	mov    %edx,0x6(%eax)
  802ddb:	eb 19                	jmp    802df6 <realloc_block+0x29f>
  802ddd:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802de0:	8a 00                	mov    (%eax),%al
  802de2:	0f b6 d0             	movzbl %al,%edx
  802de5:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802de8:	8b 40 06             	mov    0x6(%eax),%eax
  802deb:	c1 e2 04             	shl    $0x4,%edx
  802dee:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802df4:	89 02                	mov    %eax,(%edx)
  802df6:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802df9:	8b 40 06             	mov    0x6(%eax),%eax
  802dfc:	85 c0                	test   %eax,%eax
  802dfe:	74 11                	je     802e11 <realloc_block+0x2ba>
  802e00:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802e03:	8b 40 06             	mov    0x6(%eax),%eax
  802e06:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802e09:	8b 52 02             	mov    0x2(%edx),%edx
  802e0c:	89 50 02             	mov    %edx,0x2(%eax)
  802e0f:	eb 19                	jmp    802e2a <realloc_block+0x2d3>
  802e11:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802e14:	8a 00                	mov    (%eax),%al
  802e16:	0f b6 d0             	movzbl %al,%edx
  802e19:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802e1c:	8b 40 02             	mov    0x2(%eax),%eax
  802e1f:	c1 e2 04             	shl    $0x4,%edx
  802e22:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802e28:	89 02                	mov    %eax,(%edx)
  802e2a:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802e2d:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802e34:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802e37:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802e3e:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802e41:	8a 00                	mov    (%eax),%al
  802e43:	0f b6 c0             	movzbl %al,%eax
  802e46:	89 c2                	mov    %eax,%edx
  802e48:	c1 e2 04             	shl    $0x4,%edx
  802e4b:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802e51:	8b 12                	mov    (%edx),%edx
  802e53:	4a                   	dec    %edx
  802e54:	c1 e0 04             	shl    $0x4,%eax
  802e57:	05 6c 40 80 00       	add    $0x80406c,%eax
  802e5c:	89 10                	mov    %edx,(%eax)
			if(buddy_address<check_address) check_address=buddy_address;
  802e5e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e61:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802e64:	73 06                	jae    802e6c <realloc_block+0x315>
  802e66:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e69:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  802e6c:	ff 45 e8             	incl   -0x18(%ebp)

	}
	if(check_level==needed_level){
		check_address=address;
		check_level=cur->level;
		while(check_level<needed_level){
  802e6f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802e72:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802e75:	0f 8c 10 ff ff ff    	jl     802d8b <realloc_block+0x234>
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
			if(buddy_address<check_address) check_address=buddy_address;
			check_level++;
		}
		void *ret_address= (void *)(check_address+META_DATA_SIZE);
  802e7b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e7e:	83 c0 0a             	add    $0xa,%eax
  802e81:	89 45 c0             	mov    %eax,-0x40(%ebp)
		if(va!=ret_address) memmove(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  802e84:	8b 45 08             	mov    0x8(%ebp),%eax
  802e87:	3b 45 c0             	cmp    -0x40(%ebp),%eax
  802e8a:	74 23                	je     802eaf <realloc_block+0x358>
  802e8c:	83 ec 0c             	sub    $0xc,%esp
  802e8f:	ff 75 08             	pushl  0x8(%ebp)
  802e92:	e8 bb f5 ff ff       	call   802452 <get_block_size>
  802e97:	83 c4 10             	add    $0x10,%esp
  802e9a:	83 e8 0a             	sub    $0xa,%eax
  802e9d:	83 ec 04             	sub    $0x4,%esp
  802ea0:	50                   	push   %eax
  802ea1:	ff 75 08             	pushl  0x8(%ebp)
  802ea4:	ff 75 c0             	pushl  -0x40(%ebp)
  802ea7:	e8 2d e2 ff ff       	call   8010d9 <memmove>
  802eac:	83 c4 10             	add    $0x10,%esp
		struct BlockMetaData *final = (struct BlockMetaData *) check_address;
  802eaf:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802eb2:	89 45 bc             	mov    %eax,-0x44(%ebp)
		final->level=needed_level;
  802eb5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802eb8:	88 c2                	mov    %al,%dl
  802eba:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802ebd:	88 10                	mov    %dl,(%eax)
		final->is_free=0;
  802ebf:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802ec2:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		return ret_address;
  802ec6:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802ec9:	eb 52                	jmp    802f1d <realloc_block+0x3c6>
	}
	void *ret_address=alloc_block(newSize);
  802ecb:	83 ec 0c             	sub    $0xc,%esp
  802ece:	ff 75 0c             	pushl  0xc(%ebp)
  802ed1:	e8 ac f5 ff ff       	call   802482 <alloc_block>
  802ed6:	83 c4 10             	add    $0x10,%esp
  802ed9:	89 45 b8             	mov    %eax,-0x48(%ebp)
	if(ret_address!=NULL){
  802edc:	83 7d b8 00          	cmpl   $0x0,-0x48(%ebp)
  802ee0:	74 36                	je     802f18 <realloc_block+0x3c1>
		memcpy(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  802ee2:	83 ec 0c             	sub    $0xc,%esp
  802ee5:	ff 75 08             	pushl  0x8(%ebp)
  802ee8:	e8 65 f5 ff ff       	call   802452 <get_block_size>
  802eed:	83 c4 10             	add    $0x10,%esp
  802ef0:	83 e8 0a             	sub    $0xa,%eax
  802ef3:	83 ec 04             	sub    $0x4,%esp
  802ef6:	50                   	push   %eax
  802ef7:	ff 75 08             	pushl  0x8(%ebp)
  802efa:	ff 75 b8             	pushl  -0x48(%ebp)
  802efd:	e8 5f e1 ff ff       	call   801061 <memcpy>
  802f02:	83 c4 10             	add    $0x10,%esp
		free_block(va);
  802f05:	83 ec 0c             	sub    $0xc,%esp
  802f08:	ff 75 08             	pushl  0x8(%ebp)
  802f0b:	e8 28 fa ff ff       	call   802938 <free_block>
  802f10:	83 c4 10             	add    $0x10,%esp
		return ret_address;
  802f13:	8b 45 b8             	mov    -0x48(%ebp),%eax
  802f16:	eb 05                	jmp    802f1d <realloc_block+0x3c6>
	}
	return NULL;
  802f18:	b8 00 00 00 00       	mov    $0x0,%eax

}
  802f1d:	c9                   	leave  
  802f1e:	c3                   	ret    
  802f1f:	90                   	nop

00802f20 <__udivdi3>:
  802f20:	55                   	push   %ebp
  802f21:	57                   	push   %edi
  802f22:	56                   	push   %esi
  802f23:	53                   	push   %ebx
  802f24:	83 ec 1c             	sub    $0x1c,%esp
  802f27:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  802f2b:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  802f2f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802f33:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  802f37:	89 ca                	mov    %ecx,%edx
  802f39:	89 f8                	mov    %edi,%eax
  802f3b:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  802f3f:	85 f6                	test   %esi,%esi
  802f41:	75 2d                	jne    802f70 <__udivdi3+0x50>
  802f43:	39 cf                	cmp    %ecx,%edi
  802f45:	77 65                	ja     802fac <__udivdi3+0x8c>
  802f47:	89 fd                	mov    %edi,%ebp
  802f49:	85 ff                	test   %edi,%edi
  802f4b:	75 0b                	jne    802f58 <__udivdi3+0x38>
  802f4d:	b8 01 00 00 00       	mov    $0x1,%eax
  802f52:	31 d2                	xor    %edx,%edx
  802f54:	f7 f7                	div    %edi
  802f56:	89 c5                	mov    %eax,%ebp
  802f58:	31 d2                	xor    %edx,%edx
  802f5a:	89 c8                	mov    %ecx,%eax
  802f5c:	f7 f5                	div    %ebp
  802f5e:	89 c1                	mov    %eax,%ecx
  802f60:	89 d8                	mov    %ebx,%eax
  802f62:	f7 f5                	div    %ebp
  802f64:	89 cf                	mov    %ecx,%edi
  802f66:	89 fa                	mov    %edi,%edx
  802f68:	83 c4 1c             	add    $0x1c,%esp
  802f6b:	5b                   	pop    %ebx
  802f6c:	5e                   	pop    %esi
  802f6d:	5f                   	pop    %edi
  802f6e:	5d                   	pop    %ebp
  802f6f:	c3                   	ret    
  802f70:	39 ce                	cmp    %ecx,%esi
  802f72:	77 28                	ja     802f9c <__udivdi3+0x7c>
  802f74:	0f bd fe             	bsr    %esi,%edi
  802f77:	83 f7 1f             	xor    $0x1f,%edi
  802f7a:	75 40                	jne    802fbc <__udivdi3+0x9c>
  802f7c:	39 ce                	cmp    %ecx,%esi
  802f7e:	72 0a                	jb     802f8a <__udivdi3+0x6a>
  802f80:	3b 44 24 08          	cmp    0x8(%esp),%eax
  802f84:	0f 87 9e 00 00 00    	ja     803028 <__udivdi3+0x108>
  802f8a:	b8 01 00 00 00       	mov    $0x1,%eax
  802f8f:	89 fa                	mov    %edi,%edx
  802f91:	83 c4 1c             	add    $0x1c,%esp
  802f94:	5b                   	pop    %ebx
  802f95:	5e                   	pop    %esi
  802f96:	5f                   	pop    %edi
  802f97:	5d                   	pop    %ebp
  802f98:	c3                   	ret    
  802f99:	8d 76 00             	lea    0x0(%esi),%esi
  802f9c:	31 ff                	xor    %edi,%edi
  802f9e:	31 c0                	xor    %eax,%eax
  802fa0:	89 fa                	mov    %edi,%edx
  802fa2:	83 c4 1c             	add    $0x1c,%esp
  802fa5:	5b                   	pop    %ebx
  802fa6:	5e                   	pop    %esi
  802fa7:	5f                   	pop    %edi
  802fa8:	5d                   	pop    %ebp
  802fa9:	c3                   	ret    
  802faa:	66 90                	xchg   %ax,%ax
  802fac:	89 d8                	mov    %ebx,%eax
  802fae:	f7 f7                	div    %edi
  802fb0:	31 ff                	xor    %edi,%edi
  802fb2:	89 fa                	mov    %edi,%edx
  802fb4:	83 c4 1c             	add    $0x1c,%esp
  802fb7:	5b                   	pop    %ebx
  802fb8:	5e                   	pop    %esi
  802fb9:	5f                   	pop    %edi
  802fba:	5d                   	pop    %ebp
  802fbb:	c3                   	ret    
  802fbc:	bd 20 00 00 00       	mov    $0x20,%ebp
  802fc1:	89 eb                	mov    %ebp,%ebx
  802fc3:	29 fb                	sub    %edi,%ebx
  802fc5:	89 f9                	mov    %edi,%ecx
  802fc7:	d3 e6                	shl    %cl,%esi
  802fc9:	89 c5                	mov    %eax,%ebp
  802fcb:	88 d9                	mov    %bl,%cl
  802fcd:	d3 ed                	shr    %cl,%ebp
  802fcf:	89 e9                	mov    %ebp,%ecx
  802fd1:	09 f1                	or     %esi,%ecx
  802fd3:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  802fd7:	89 f9                	mov    %edi,%ecx
  802fd9:	d3 e0                	shl    %cl,%eax
  802fdb:	89 c5                	mov    %eax,%ebp
  802fdd:	89 d6                	mov    %edx,%esi
  802fdf:	88 d9                	mov    %bl,%cl
  802fe1:	d3 ee                	shr    %cl,%esi
  802fe3:	89 f9                	mov    %edi,%ecx
  802fe5:	d3 e2                	shl    %cl,%edx
  802fe7:	8b 44 24 08          	mov    0x8(%esp),%eax
  802feb:	88 d9                	mov    %bl,%cl
  802fed:	d3 e8                	shr    %cl,%eax
  802fef:	09 c2                	or     %eax,%edx
  802ff1:	89 d0                	mov    %edx,%eax
  802ff3:	89 f2                	mov    %esi,%edx
  802ff5:	f7 74 24 0c          	divl   0xc(%esp)
  802ff9:	89 d6                	mov    %edx,%esi
  802ffb:	89 c3                	mov    %eax,%ebx
  802ffd:	f7 e5                	mul    %ebp
  802fff:	39 d6                	cmp    %edx,%esi
  803001:	72 19                	jb     80301c <__udivdi3+0xfc>
  803003:	74 0b                	je     803010 <__udivdi3+0xf0>
  803005:	89 d8                	mov    %ebx,%eax
  803007:	31 ff                	xor    %edi,%edi
  803009:	e9 58 ff ff ff       	jmp    802f66 <__udivdi3+0x46>
  80300e:	66 90                	xchg   %ax,%ax
  803010:	8b 54 24 08          	mov    0x8(%esp),%edx
  803014:	89 f9                	mov    %edi,%ecx
  803016:	d3 e2                	shl    %cl,%edx
  803018:	39 c2                	cmp    %eax,%edx
  80301a:	73 e9                	jae    803005 <__udivdi3+0xe5>
  80301c:	8d 43 ff             	lea    -0x1(%ebx),%eax
  80301f:	31 ff                	xor    %edi,%edi
  803021:	e9 40 ff ff ff       	jmp    802f66 <__udivdi3+0x46>
  803026:	66 90                	xchg   %ax,%ax
  803028:	31 c0                	xor    %eax,%eax
  80302a:	e9 37 ff ff ff       	jmp    802f66 <__udivdi3+0x46>
  80302f:	90                   	nop

00803030 <__umoddi3>:
  803030:	55                   	push   %ebp
  803031:	57                   	push   %edi
  803032:	56                   	push   %esi
  803033:	53                   	push   %ebx
  803034:	83 ec 1c             	sub    $0x1c,%esp
  803037:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  80303b:	8b 74 24 34          	mov    0x34(%esp),%esi
  80303f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  803043:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  803047:	89 44 24 0c          	mov    %eax,0xc(%esp)
  80304b:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  80304f:	89 f3                	mov    %esi,%ebx
  803051:	89 fa                	mov    %edi,%edx
  803053:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  803057:	89 34 24             	mov    %esi,(%esp)
  80305a:	85 c0                	test   %eax,%eax
  80305c:	75 1a                	jne    803078 <__umoddi3+0x48>
  80305e:	39 f7                	cmp    %esi,%edi
  803060:	0f 86 a2 00 00 00    	jbe    803108 <__umoddi3+0xd8>
  803066:	89 c8                	mov    %ecx,%eax
  803068:	89 f2                	mov    %esi,%edx
  80306a:	f7 f7                	div    %edi
  80306c:	89 d0                	mov    %edx,%eax
  80306e:	31 d2                	xor    %edx,%edx
  803070:	83 c4 1c             	add    $0x1c,%esp
  803073:	5b                   	pop    %ebx
  803074:	5e                   	pop    %esi
  803075:	5f                   	pop    %edi
  803076:	5d                   	pop    %ebp
  803077:	c3                   	ret    
  803078:	39 f0                	cmp    %esi,%eax
  80307a:	0f 87 ac 00 00 00    	ja     80312c <__umoddi3+0xfc>
  803080:	0f bd e8             	bsr    %eax,%ebp
  803083:	83 f5 1f             	xor    $0x1f,%ebp
  803086:	0f 84 ac 00 00 00    	je     803138 <__umoddi3+0x108>
  80308c:	bf 20 00 00 00       	mov    $0x20,%edi
  803091:	29 ef                	sub    %ebp,%edi
  803093:	89 fe                	mov    %edi,%esi
  803095:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  803099:	89 e9                	mov    %ebp,%ecx
  80309b:	d3 e0                	shl    %cl,%eax
  80309d:	89 d7                	mov    %edx,%edi
  80309f:	89 f1                	mov    %esi,%ecx
  8030a1:	d3 ef                	shr    %cl,%edi
  8030a3:	09 c7                	or     %eax,%edi
  8030a5:	89 e9                	mov    %ebp,%ecx
  8030a7:	d3 e2                	shl    %cl,%edx
  8030a9:	89 14 24             	mov    %edx,(%esp)
  8030ac:	89 d8                	mov    %ebx,%eax
  8030ae:	d3 e0                	shl    %cl,%eax
  8030b0:	89 c2                	mov    %eax,%edx
  8030b2:	8b 44 24 08          	mov    0x8(%esp),%eax
  8030b6:	d3 e0                	shl    %cl,%eax
  8030b8:	89 44 24 04          	mov    %eax,0x4(%esp)
  8030bc:	8b 44 24 08          	mov    0x8(%esp),%eax
  8030c0:	89 f1                	mov    %esi,%ecx
  8030c2:	d3 e8                	shr    %cl,%eax
  8030c4:	09 d0                	or     %edx,%eax
  8030c6:	d3 eb                	shr    %cl,%ebx
  8030c8:	89 da                	mov    %ebx,%edx
  8030ca:	f7 f7                	div    %edi
  8030cc:	89 d3                	mov    %edx,%ebx
  8030ce:	f7 24 24             	mull   (%esp)
  8030d1:	89 c6                	mov    %eax,%esi
  8030d3:	89 d1                	mov    %edx,%ecx
  8030d5:	39 d3                	cmp    %edx,%ebx
  8030d7:	0f 82 87 00 00 00    	jb     803164 <__umoddi3+0x134>
  8030dd:	0f 84 91 00 00 00    	je     803174 <__umoddi3+0x144>
  8030e3:	8b 54 24 04          	mov    0x4(%esp),%edx
  8030e7:	29 f2                	sub    %esi,%edx
  8030e9:	19 cb                	sbb    %ecx,%ebx
  8030eb:	89 d8                	mov    %ebx,%eax
  8030ed:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  8030f1:	d3 e0                	shl    %cl,%eax
  8030f3:	89 e9                	mov    %ebp,%ecx
  8030f5:	d3 ea                	shr    %cl,%edx
  8030f7:	09 d0                	or     %edx,%eax
  8030f9:	89 e9                	mov    %ebp,%ecx
  8030fb:	d3 eb                	shr    %cl,%ebx
  8030fd:	89 da                	mov    %ebx,%edx
  8030ff:	83 c4 1c             	add    $0x1c,%esp
  803102:	5b                   	pop    %ebx
  803103:	5e                   	pop    %esi
  803104:	5f                   	pop    %edi
  803105:	5d                   	pop    %ebp
  803106:	c3                   	ret    
  803107:	90                   	nop
  803108:	89 fd                	mov    %edi,%ebp
  80310a:	85 ff                	test   %edi,%edi
  80310c:	75 0b                	jne    803119 <__umoddi3+0xe9>
  80310e:	b8 01 00 00 00       	mov    $0x1,%eax
  803113:	31 d2                	xor    %edx,%edx
  803115:	f7 f7                	div    %edi
  803117:	89 c5                	mov    %eax,%ebp
  803119:	89 f0                	mov    %esi,%eax
  80311b:	31 d2                	xor    %edx,%edx
  80311d:	f7 f5                	div    %ebp
  80311f:	89 c8                	mov    %ecx,%eax
  803121:	f7 f5                	div    %ebp
  803123:	89 d0                	mov    %edx,%eax
  803125:	e9 44 ff ff ff       	jmp    80306e <__umoddi3+0x3e>
  80312a:	66 90                	xchg   %ax,%ax
  80312c:	89 c8                	mov    %ecx,%eax
  80312e:	89 f2                	mov    %esi,%edx
  803130:	83 c4 1c             	add    $0x1c,%esp
  803133:	5b                   	pop    %ebx
  803134:	5e                   	pop    %esi
  803135:	5f                   	pop    %edi
  803136:	5d                   	pop    %ebp
  803137:	c3                   	ret    
  803138:	3b 04 24             	cmp    (%esp),%eax
  80313b:	72 06                	jb     803143 <__umoddi3+0x113>
  80313d:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  803141:	77 0f                	ja     803152 <__umoddi3+0x122>
  803143:	89 f2                	mov    %esi,%edx
  803145:	29 f9                	sub    %edi,%ecx
  803147:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  80314b:	89 14 24             	mov    %edx,(%esp)
  80314e:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  803152:	8b 44 24 04          	mov    0x4(%esp),%eax
  803156:	8b 14 24             	mov    (%esp),%edx
  803159:	83 c4 1c             	add    $0x1c,%esp
  80315c:	5b                   	pop    %ebx
  80315d:	5e                   	pop    %esi
  80315e:	5f                   	pop    %edi
  80315f:	5d                   	pop    %ebp
  803160:	c3                   	ret    
  803161:	8d 76 00             	lea    0x0(%esi),%esi
  803164:	2b 04 24             	sub    (%esp),%eax
  803167:	19 fa                	sbb    %edi,%edx
  803169:	89 d1                	mov    %edx,%ecx
  80316b:	89 c6                	mov    %eax,%esi
  80316d:	e9 71 ff ff ff       	jmp    8030e3 <__umoddi3+0xb3>
  803172:	66 90                	xchg   %ax,%ax
  803174:	39 44 24 04          	cmp    %eax,0x4(%esp)
  803178:	72 ea                	jb     803164 <__umoddi3+0x134>
  80317a:	89 d9                	mov    %ebx,%ecx
  80317c:	e9 62 ff ff ff       	jmp    8030e3 <__umoddi3+0xb3>
