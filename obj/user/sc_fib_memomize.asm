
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
  80005a:	e8 9b 17 00 00       	call   8017fa <malloc>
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
  8000d2:	e8 6d 19 00 00       	call   801a44 <free>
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
  8000f0:	e8 60 21 00 00       	call   802255 <inctst>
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
  8001b8:	e8 90 1f 00 00       	call   80214d <sys_getenvindex>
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
  800261:	e8 e7 20 00 00       	call   80234d <sys_utilities>
  800266:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800269:	e8 67 1c 00 00       	call   801ed5 <sys_lock_cons>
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
  800285:	e8 e1 20 00 00       	call   80236b <sys_get_optimal_num_faults>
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
  8002c0:	e8 88 20 00 00       	call   80234d <sys_utilities>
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
  8003f2:	e8 f8 1a 00 00       	call   801eef <sys_unlock_cons>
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
  800410:	e8 04 1d 00 00       	call   802119 <sys_destroy_env>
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
  800421:	e8 59 1d 00 00       	call   80217f <sys_exit_env>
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
  800662:	e8 2a 18 00 00       	call   801e91 <sys_cputs>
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
  8006e0:	e8 ac 17 00 00       	call   801e91 <sys_cputs>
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
  80076f:	e8 61 17 00 00       	call   801ed5 <sys_lock_cons>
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
  80078f:	e8 5b 17 00 00       	call   801eef <sys_unlock_cons>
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
  8007d9:	e8 52 27 00 00       	call   802f30 <__udivdi3>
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
  800829:	e8 12 28 00 00       	call   803040 <__umoddi3>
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
  8015eb:	e8 e9 0d 00 00       	call   8023d9 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  8015f0:	e8 93 0c 00 00       	call   802288 <sys_get_uheap_strategy>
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
  80177a:	e8 7b 00 00 00       	call   8017fa <malloc>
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
	va = (void*)ROUNDDOWN((uint32)va, PAGE_SIZE);
  8017bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8017bf:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8017c2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8017c5:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8017ca:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 index = ugetindex(va);
  8017cd:	ff 75 08             	pushl  0x8(%ebp)
  8017d0:	e8 46 fe ff ff       	call   80161b <ugetindex>
  8017d5:	83 c4 04             	add    $0x4,%esp
  8017d8:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 0;
  8017db:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8017de:	c7 04 85 c0 41 a0 00 	movl   $0x0,0xa041c0(,%eax,4)
  8017e5:	00 00 00 00 
	free(va);
  8017e9:	83 ec 0c             	sub    $0xc,%esp
  8017ec:	ff 75 08             	pushl  0x8(%ebp)
  8017ef:	e8 50 02 00 00       	call   801a44 <free>
  8017f4:	83 c4 10             	add    $0x10,%esp
}
  8017f7:	90                   	nop
  8017f8:	c9                   	leave  
  8017f9:	c3                   	ret    

008017fa <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  8017fa:	55                   	push   %ebp
  8017fb:	89 e5                	mov    %esp,%ebp
  8017fd:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801800:	e8 d7 fd ff ff       	call   8015dc <uheap_init>
	if (size == 0) return NULL ;
  801805:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801809:	75 0a                	jne    801815 <malloc+0x1b>
  80180b:	b8 00 00 00 00       	mov    $0x0,%eax
  801810:	e9 2d 02 00 00       	jmp    801a42 <malloc+0x248>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  801815:	8b 45 08             	mov    0x8(%ebp),%eax
  801818:	83 c0 0a             	add    $0xa,%eax
  80181b:	3d 00 08 00 00       	cmp    $0x800,%eax
  801820:	77 13                	ja     801835 <malloc+0x3b>
  801822:	83 ec 0c             	sub    $0xc,%esp
  801825:	ff 75 08             	pushl  0x8(%ebp)
  801828:	e8 66 0c 00 00       	call   802493 <alloc_block>
  80182d:	83 c4 10             	add    $0x10,%esp
  801830:	e9 0d 02 00 00       	jmp    801a42 <malloc+0x248>
	size = ROUNDUP(size, PAGE_SIZE);
  801835:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  80183c:	8b 55 08             	mov    0x8(%ebp),%edx
  80183f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801842:	01 d0                	add    %edx,%eax
  801844:	48                   	dec    %eax
  801845:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801848:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80184b:	ba 00 00 00 00       	mov    $0x0,%edx
  801850:	f7 75 ec             	divl   -0x14(%ebp)
  801853:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801856:	29 d0                	sub    %edx,%eax
  801858:	89 45 08             	mov    %eax,0x8(%ebp)
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  80185b:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  801862:	76 0a                	jbe    80186e <malloc+0x74>
  801864:	b8 00 00 00 00       	mov    $0x0,%eax
  801869:	e9 d4 01 00 00       	jmp    801a42 <malloc+0x248>
	uint32 cur, mx = UMAXXING;
  80186e:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801875:	a1 08 40 80 00       	mov    0x804008,%eax
  80187a:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80187d:	eb 4b                	jmp    8018ca <malloc+0xd0>
	{
		if(usz[cur] == size){
  80187f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801882:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801889:	3b 45 08             	cmp    0x8(%ebp),%eax
  80188c:	75 08                	jne    801896 <malloc+0x9c>
			mx = cur;
  80188e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801891:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  801894:	eb 3d                	jmp    8018d3 <malloc+0xd9>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  801896:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  80189d:	74 18                	je     8018b7 <malloc+0xbd>
  80189f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018a2:	8b 14 85 60 41 88 00 	mov    0x884160(,%eax,4),%edx
  8018a9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8018ac:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  8018b3:	39 c2                	cmp    %eax,%edx
  8018b5:	73 06                	jae    8018bd <malloc+0xc3>
  8018b7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8018ba:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	size = ROUNDUP(size, PAGE_SIZE);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  8018bd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8018c0:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  8018c7:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8018ca:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  8018d1:	75 ac                	jne    80187f <malloc+0x85>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  8018d3:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  8018da:	0f 84 a3 00 00 00    	je     801983 <malloc+0x189>
  8018e0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018e3:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  8018ea:	3b 45 08             	cmp    0x8(%ebp),%eax
  8018ed:	0f 86 90 00 00 00    	jbe    801983 <malloc+0x189>
		uint32 ret = ugetaddr(mx);
  8018f3:	83 ec 0c             	sub    $0xc,%esp
  8018f6:	ff 75 f0             	pushl  -0x10(%ebp)
  8018f9:	e8 3c fd ff ff       	call   80163a <ugetaddr>
  8018fe:	83 c4 10             	add    $0x10,%esp
  801901:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  801904:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801907:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  80190e:	2b 45 08             	sub    0x8(%ebp),%eax
  801911:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  801914:	8b 45 08             	mov    0x8(%ebp),%eax
  801917:	c1 e8 0c             	shr    $0xc,%eax
  80191a:	89 c2                	mov    %eax,%edx
  80191c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80191f:	01 d0                	add    %edx,%eax
  801921:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  801924:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801927:	8b 04 85 a0 41 98 00 	mov    0x9841a0(,%eax,4),%eax
  80192e:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  801931:	83 ec 0c             	sub    $0xc,%esp
  801934:	ff 75 f0             	pushl  -0x10(%ebp)
  801937:	e8 0e fd ff ff       	call   80164a <uremgap>
  80193c:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  80193f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801942:	8b 55 08             	mov    0x8(%ebp),%edx
  801945:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
		usz[newadd] = newsz;
  80194c:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80194f:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801952:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
		uaddgap(prv, newadd);
  801959:	83 ec 08             	sub    $0x8,%esp
  80195c:	ff 75 dc             	pushl  -0x24(%ebp)
  80195f:	ff 75 d8             	pushl  -0x28(%ebp)
  801962:	e8 7f fd ff ff       	call   8016e6 <uaddgap>
  801967:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  80196a:	83 ec 08             	sub    $0x8,%esp
  80196d:	ff 75 08             	pushl  0x8(%ebp)
  801970:	ff 75 e4             	pushl  -0x1c(%ebp)
  801973:	e8 45 0a 00 00       	call   8023bd <sys_allocate_user_mem>
  801978:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  80197b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80197e:	e9 bf 00 00 00       	jmp    801a42 <malloc+0x248>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  801983:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  80198a:	74 51                	je     8019dd <malloc+0x1e3>
  80198c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80198f:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801996:	3b 45 08             	cmp    0x8(%ebp),%eax
  801999:	75 42                	jne    8019dd <malloc+0x1e3>
		uint32 ret = ugetaddr(mx);
  80199b:	83 ec 0c             	sub    $0xc,%esp
  80199e:	ff 75 f0             	pushl  -0x10(%ebp)
  8019a1:	e8 94 fc ff ff       	call   80163a <ugetaddr>
  8019a6:	83 c4 10             	add    $0x10,%esp
  8019a9:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  8019ac:	83 ec 0c             	sub    $0xc,%esp
  8019af:	ff 75 f0             	pushl  -0x10(%ebp)
  8019b2:	e8 93 fc ff ff       	call   80164a <uremgap>
  8019b7:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  8019ba:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8019bd:	8b 55 08             	mov    0x8(%ebp),%edx
  8019c0:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
		sys_allocate_user_mem(ret, size);
  8019c7:	83 ec 08             	sub    $0x8,%esp
  8019ca:	ff 75 08             	pushl  0x8(%ebp)
  8019cd:	ff 75 d4             	pushl  -0x2c(%ebp)
  8019d0:	e8 e8 09 00 00       	call   8023bd <sys_allocate_user_mem>
  8019d5:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8019d8:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8019db:	eb 65                	jmp    801a42 <malloc+0x248>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  8019dd:	a1 4c 40 80 00       	mov    0x80404c,%eax
  8019e2:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  8019e7:	29 c2                	sub    %eax,%edx
  8019e9:	89 d0                	mov    %edx,%eax
  8019eb:	3b 45 08             	cmp    0x8(%ebp),%eax
  8019ee:	73 07                	jae    8019f7 <malloc+0x1fd>
  8019f0:	b8 00 00 00 00       	mov    $0x0,%eax
  8019f5:	eb 4b                	jmp    801a42 <malloc+0x248>
		uint32 ret = uheapPageAllocBreak;
  8019f7:	a1 4c 40 80 00       	mov    0x80404c,%eax
  8019fc:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  8019ff:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801a02:	83 ec 0c             	sub    $0xc,%esp
  801a05:	50                   	push   %eax
  801a06:	e8 10 fc ff ff       	call   80161b <ugetindex>
  801a0b:	83 c4 10             	add    $0x10,%esp
  801a0e:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  801a11:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801a14:	8b 55 08             	mov    0x8(%ebp),%edx
  801a17:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
		uheapPageAllocBreak += size;
  801a1e:	8b 15 4c 40 80 00    	mov    0x80404c,%edx
  801a24:	8b 45 08             	mov    0x8(%ebp),%eax
  801a27:	01 d0                	add    %edx,%eax
  801a29:	a3 4c 40 80 00       	mov    %eax,0x80404c
		sys_allocate_user_mem(ret, size);
  801a2e:	83 ec 08             	sub    $0x8,%esp
  801a31:	ff 75 08             	pushl  0x8(%ebp)
  801a34:	ff 75 d0             	pushl  -0x30(%ebp)
  801a37:	e8 81 09 00 00       	call   8023bd <sys_allocate_user_mem>
  801a3c:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801a3f:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  801a42:	c9                   	leave  
  801a43:	c3                   	ret    

00801a44 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  801a44:	55                   	push   %ebp
  801a45:	89 e5                	mov    %esp,%ebp
  801a47:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  801a4a:	8b 45 08             	mov    0x8(%ebp),%eax
  801a4d:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801a50:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801a53:	85 c0                	test   %eax,%eax
  801a55:	0f 89 fd 01 00 00    	jns    801c58 <free+0x214>
  801a5b:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801a60:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  801a63:	0f 83 ef 01 00 00    	jae    801c58 <free+0x214>
  801a69:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801a6d:	0f 84 e5 01 00 00    	je     801c58 <free+0x214>
	uint32 index = ugetindex((void*)va);
  801a73:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801a76:	50                   	push   %eax
  801a77:	e8 9f fb ff ff       	call   80161b <ugetindex>
  801a7c:	83 c4 04             	add    $0x4,%esp
  801a7f:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  801a82:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a85:	8b 04 85 c0 41 a0 00 	mov    0xa041c0(,%eax,4),%eax
  801a8c:	85 c0                	test   %eax,%eax
  801a8e:	74 13                	je     801aa3 <free+0x5f>
		free_block(virtual_address);
  801a90:	83 ec 0c             	sub    $0xc,%esp
  801a93:	ff 75 08             	pushl  0x8(%ebp)
  801a96:	e8 ae 0e 00 00       	call   802949 <free_block>
  801a9b:	83 c4 10             	add    $0x10,%esp
		return;
  801a9e:	e9 b9 01 00 00       	jmp    801c5c <free+0x218>
	}
	uint32 size = usz[index];
  801aa3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801aa6:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801aad:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  801ab0:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801ab3:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  801ab6:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801abd:	a1 08 40 80 00       	mov    0x804008,%eax
  801ac2:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801ac5:	eb 1b                	jmp    801ae2 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  801ac7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801aca:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801acd:	73 1e                	jae    801aed <free+0xa9>
  801acf:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ad2:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801ad5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ad8:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801adf:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801ae2:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801ae9:	75 dc                	jne    801ac7 <free+0x83>
  801aeb:	eb 01                	jmp    801aee <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  801aed:	90                   	nop
	}
	uaddgap(insertidx, cur);
  801aee:	83 ec 08             	sub    $0x8,%esp
  801af1:	ff 75 e0             	pushl  -0x20(%ebp)
  801af4:	ff 75 f0             	pushl  -0x10(%ebp)
  801af7:	e8 ea fb ff ff       	call   8016e6 <uaddgap>
  801afc:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  801aff:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b02:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801b09:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  801b0c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b0f:	8b 04 85 a0 41 98 00 	mov    0x9841a0(,%eax,4),%eax
  801b16:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  801b19:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  801b20:	74 55                	je     801b77 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  801b22:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b25:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801b2c:	c1 e8 0c             	shr    $0xc,%eax
  801b2f:	89 c2                	mov    %eax,%edx
  801b31:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b34:	01 d0                	add    %edx,%eax
  801b36:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801b39:	75 3c                	jne    801b77 <free+0x133>
			usz[cur] += usz[nxt];
  801b3b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b3e:	8b 14 85 60 41 88 00 	mov    0x884160(,%eax,4),%edx
  801b45:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801b48:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801b4f:	01 c2                	add    %eax,%edx
  801b51:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b54:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
			usz[nxt] = 0;
  801b5b:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801b5e:	c7 04 85 60 41 88 00 	movl   $0x0,0x884160(,%eax,4)
  801b65:	00 00 00 00 
			uremgap(nxt);
  801b69:	83 ec 0c             	sub    $0xc,%esp
  801b6c:	ff 75 dc             	pushl  -0x24(%ebp)
  801b6f:	e8 d6 fa ff ff       	call   80164a <uremgap>
  801b74:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  801b77:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  801b7e:	74 5b                	je     801bdb <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  801b80:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b83:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801b8a:	c1 e8 0c             	shr    $0xc,%eax
  801b8d:	89 c2                	mov    %eax,%edx
  801b8f:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b92:	01 d0                	add    %edx,%eax
  801b94:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801b97:	75 42                	jne    801bdb <free+0x197>
			usz[prv] += usz[cur];
  801b99:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b9c:	8b 14 85 60 41 88 00 	mov    0x884160(,%eax,4),%edx
  801ba3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ba6:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801bad:	01 c2                	add    %eax,%edx
  801baf:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801bb2:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
			usz[cur] = 0;
  801bb9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801bbc:	c7 04 85 60 41 88 00 	movl   $0x0,0x884160(,%eax,4)
  801bc3:	00 00 00 00 
			uremgap(cur);
  801bc7:	83 ec 0c             	sub    $0xc,%esp
  801bca:	ff 75 e0             	pushl  -0x20(%ebp)
  801bcd:	e8 78 fa ff ff       	call   80164a <uremgap>
  801bd2:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  801bd5:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801bd8:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  801bdb:	83 ec 08             	sub    $0x8,%esp
  801bde:	ff 75 e4             	pushl  -0x1c(%ebp)
  801be1:	ff 75 ec             	pushl  -0x14(%ebp)
  801be4:	e8 b8 07 00 00       	call   8023a1 <sys_free_user_mem>
  801be9:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  801bec:	eb 5c                	jmp    801c4a <free+0x206>
		uint32 tmp = ULastGap;
  801bee:	a1 0c 40 80 00       	mov    0x80400c,%eax
  801bf3:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  801bf6:	83 ec 0c             	sub    $0xc,%esp
  801bf9:	ff 75 d4             	pushl  -0x2c(%ebp)
  801bfc:	e8 39 fa ff ff       	call   80163a <ugetaddr>
  801c01:	83 c4 10             	add    $0x10,%esp
  801c04:	89 c2                	mov    %eax,%edx
  801c06:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801c09:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801c10:	01 c2                	add    %eax,%edx
  801c12:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801c17:	39 c2                	cmp    %eax,%edx
  801c19:	75 40                	jne    801c5b <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  801c1b:	83 ec 0c             	sub    $0xc,%esp
  801c1e:	ff 75 d4             	pushl  -0x2c(%ebp)
  801c21:	e8 14 fa ff ff       	call   80163a <ugetaddr>
  801c26:	83 c4 10             	add    $0x10,%esp
  801c29:	a3 4c 40 80 00       	mov    %eax,0x80404c
		uremgap(tmp);
  801c2e:	83 ec 0c             	sub    $0xc,%esp
  801c31:	ff 75 d4             	pushl  -0x2c(%ebp)
  801c34:	e8 11 fa ff ff       	call   80164a <uremgap>
  801c39:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  801c3c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801c3f:	c7 04 85 60 41 88 00 	movl   $0x0,0x884160(,%eax,4)
  801c46:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  801c4a:	a1 0c 40 80 00       	mov    0x80400c,%eax
  801c4f:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801c54:	75 98                	jne    801bee <free+0x1aa>
  801c56:	eb 04                	jmp    801c5c <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801c58:	90                   	nop
  801c59:	eb 01                	jmp    801c5c <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  801c5b:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  801c5c:	c9                   	leave  
  801c5d:	c3                   	ret    

00801c5e <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  801c5e:	55                   	push   %ebp
  801c5f:	89 e5                	mov    %esp,%ebp
  801c61:	83 ec 38             	sub    $0x38,%esp
  801c64:	8b 45 10             	mov    0x10(%ebp),%eax
  801c67:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801c6a:	e8 6d f9 ff ff       	call   8015dc <uheap_init>
	if (size == 0) return NULL ;
  801c6f:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801c73:	75 0a                	jne    801c7f <smalloc+0x21>
  801c75:	b8 00 00 00 00       	mov    $0x0,%eax
  801c7a:	e9 93 00 00 00       	jmp    801d12 <smalloc+0xb4>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  801c7f:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  801c86:	8b 55 0c             	mov    0xc(%ebp),%edx
  801c89:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c8c:	01 d0                	add    %edx,%eax
  801c8e:	48                   	dec    %eax
  801c8f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801c92:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c95:	ba 00 00 00 00       	mov    $0x0,%edx
  801c9a:	f7 75 f4             	divl   -0xc(%ebp)
  801c9d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ca0:	29 d0                	sub    %edx,%eax
  801ca2:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  801ca5:	83 ec 0c             	sub    $0xc,%esp
  801ca8:	ff 75 ec             	pushl  -0x14(%ebp)
  801cab:	e8 4a fb ff ff       	call   8017fa <malloc>
  801cb0:	83 c4 10             	add    $0x10,%esp
  801cb3:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  801cb6:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801cba:	75 07                	jne    801cc3 <smalloc+0x65>
  801cbc:	b8 00 00 00 00       	mov    $0x0,%eax
  801cc1:	eb 4f                	jmp    801d12 <smalloc+0xb4>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  801cc3:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  801cc7:	ff 75 e8             	pushl  -0x18(%ebp)
  801cca:	50                   	push   %eax
  801ccb:	ff 75 0c             	pushl  0xc(%ebp)
  801cce:	ff 75 08             	pushl  0x8(%ebp)
  801cd1:	e8 87 03 00 00       	call   80205d <sys_create_shared_object>
  801cd6:	83 c4 10             	add    $0x10,%esp
  801cd9:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret<=0){
  801cdc:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801ce0:	7f 15                	jg     801cf7 <smalloc+0x99>
		free(va);
  801ce2:	83 ec 0c             	sub    $0xc,%esp
  801ce5:	ff 75 e8             	pushl  -0x18(%ebp)
  801ce8:	e8 57 fd ff ff       	call   801a44 <free>
  801ced:	83 c4 10             	add    $0x10,%esp
		return NULL;
  801cf0:	b8 00 00 00 00       	mov    $0x0,%eax
  801cf5:	eb 1b                	jmp    801d12 <smalloc+0xb4>
	}
	Shared_ID[ugetindex(va)]=ret;
  801cf7:	83 ec 0c             	sub    $0xc,%esp
  801cfa:	ff 75 e8             	pushl  -0x18(%ebp)
  801cfd:	e8 19 f9 ff ff       	call   80161b <ugetindex>
  801d02:	83 c4 10             	add    $0x10,%esp
  801d05:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801d08:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
	return va;
  801d0f:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  801d12:	c9                   	leave  
  801d13:	c3                   	ret    

00801d14 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  801d14:	55                   	push   %ebp
  801d15:	89 e5                	mov    %esp,%ebp
  801d17:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801d1a:	e8 bd f8 ff ff       	call   8015dc <uheap_init>
	//==============================================================
	int size = 0;
  801d1f:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int id = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  801d26:	8b 45 08             	mov    0x8(%ebp),%eax
  801d29:	83 ec 04             	sub    $0x4,%esp
  801d2c:	8d 55 e0             	lea    -0x20(%ebp),%edx
  801d2f:	52                   	push   %edx
  801d30:	ff 75 0c             	pushl  0xc(%ebp)
  801d33:	50                   	push   %eax
  801d34:	e8 4e 03 00 00       	call   802087 <sys_get_share_info>
  801d39:	83 c4 10             	add    $0x10,%esp
  801d3c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(id<=0) return NULL;
  801d3f:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801d43:	7f 0a                	jg     801d4f <sget+0x3b>
  801d45:	b8 00 00 00 00       	mov    $0x0,%eax
  801d4a:	e9 91 00 00 00       	jmp    801de0 <sget+0xcc>
	size = ROUNDUP(size, PAGE_SIZE);
  801d4f:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  801d56:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801d59:	89 c2                	mov    %eax,%edx
  801d5b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d5e:	01 d0                	add    %edx,%eax
  801d60:	48                   	dec    %eax
  801d61:	89 45 ec             	mov    %eax,-0x14(%ebp)
  801d64:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801d67:	ba 00 00 00 00       	mov    $0x0,%edx
  801d6c:	f7 75 f0             	divl   -0x10(%ebp)
  801d6f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801d72:	29 d0                	sub    %edx,%eax
  801d74:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  801d77:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801d7a:	83 ec 0c             	sub    $0xc,%esp
  801d7d:	50                   	push   %eax
  801d7e:	e8 77 fa ff ff       	call   8017fa <malloc>
  801d83:	83 c4 10             	add    $0x10,%esp
  801d86:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  801d89:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801d8d:	75 07                	jne    801d96 <sget+0x82>
  801d8f:	b8 00 00 00 00       	mov    $0x0,%eax
  801d94:	eb 4a                	jmp    801de0 <sget+0xcc>
	int ret = sys_get_shared_object(id, va);
  801d96:	83 ec 08             	sub    $0x8,%esp
  801d99:	ff 75 e8             	pushl  -0x18(%ebp)
  801d9c:	ff 75 f4             	pushl  -0xc(%ebp)
  801d9f:	e8 01 03 00 00       	call   8020a5 <sys_get_shared_object>
  801da4:	83 c4 10             	add    $0x10,%esp
  801da7:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret){
  801daa:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801dae:	74 15                	je     801dc5 <sget+0xb1>
		free(va);
  801db0:	83 ec 0c             	sub    $0xc,%esp
  801db3:	ff 75 e8             	pushl  -0x18(%ebp)
  801db6:	e8 89 fc ff ff       	call   801a44 <free>
  801dbb:	83 c4 10             	add    $0x10,%esp
		return NULL;
  801dbe:	b8 00 00 00 00       	mov    $0x0,%eax
  801dc3:	eb 1b                	jmp    801de0 <sget+0xcc>
	}
	Shared_ID[ugetindex(va)]=id;
  801dc5:	83 ec 0c             	sub    $0xc,%esp
  801dc8:	ff 75 e8             	pushl  -0x18(%ebp)
  801dcb:	e8 4b f8 ff ff       	call   80161b <ugetindex>
  801dd0:	83 c4 10             	add    $0x10,%esp
  801dd3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801dd6:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
	return va;
  801ddd:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  801de0:	c9                   	leave  
  801de1:	c3                   	ret    

00801de2 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  801de2:	55                   	push   %ebp
  801de3:	89 e5                	mov    %esp,%ebp
  801de5:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
  801de8:	8b 45 08             	mov    0x8(%ebp),%eax
  801deb:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  801dee:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801df1:	85 c0                	test   %eax,%eax
  801df3:	79 6b                	jns    801e60 <sfree+0x7e>
  801df5:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801dfa:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  801dfd:	73 61                	jae    801e60 <sfree+0x7e>
  801dff:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e02:	25 ff 0f 00 00       	and    $0xfff,%eax
  801e07:	85 c0                	test   %eax,%eax
  801e09:	75 55                	jne    801e60 <sfree+0x7e>
	uint32 i = ugetindex(virtual_address);
  801e0b:	ff 75 08             	pushl  0x8(%ebp)
  801e0e:	e8 08 f8 ff ff       	call   80161b <ugetindex>
  801e13:	83 c4 04             	add    $0x4,%esp
  801e16:	89 45 f0             	mov    %eax,-0x10(%ebp)
	uint32 id = Shared_ID[i];
  801e19:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e1c:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801e23:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  801e26:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801e2a:	74 37                	je     801e63 <sfree+0x81>
  801e2c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801e2f:	83 ec 08             	sub    $0x8,%esp
  801e32:	ff 75 08             	pushl  0x8(%ebp)
  801e35:	50                   	push   %eax
  801e36:	e8 87 02 00 00       	call   8020c2 <sys_delete_shared_object>
  801e3b:	83 c4 10             	add    $0x10,%esp
  801e3e:	85 c0                	test   %eax,%eax
  801e40:	75 21                	jne    801e63 <sfree+0x81>
	Shared_ID[i]=0;
  801e42:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e45:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801e4c:	00 00 00 00 
	free(virtual_address);
  801e50:	83 ec 0c             	sub    $0xc,%esp
  801e53:	ff 75 08             	pushl  0x8(%ebp)
  801e56:	e8 e9 fb ff ff       	call   801a44 <free>
  801e5b:	83 c4 10             	add    $0x10,%esp
  801e5e:	eb 04                	jmp    801e64 <sfree+0x82>
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  801e60:	90                   	nop
  801e61:	eb 01                	jmp    801e64 <sfree+0x82>
	uint32 i = ugetindex(virtual_address);
	uint32 id = Shared_ID[i];
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  801e63:	90                   	nop
	Shared_ID[i]=0;
	free(virtual_address);
}
  801e64:	c9                   	leave  
  801e65:	c3                   	ret    

00801e66 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801e66:	55                   	push   %ebp
  801e67:	89 e5                	mov    %esp,%ebp
  801e69:	57                   	push   %edi
  801e6a:	56                   	push   %esi
  801e6b:	53                   	push   %ebx
  801e6c:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801e6f:	8b 45 08             	mov    0x8(%ebp),%eax
  801e72:	8b 55 0c             	mov    0xc(%ebp),%edx
  801e75:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801e78:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801e7b:	8b 7d 18             	mov    0x18(%ebp),%edi
  801e7e:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801e81:	cd 30                	int    $0x30
  801e83:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801e86:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801e89:	83 c4 10             	add    $0x10,%esp
  801e8c:	5b                   	pop    %ebx
  801e8d:	5e                   	pop    %esi
  801e8e:	5f                   	pop    %edi
  801e8f:	5d                   	pop    %ebp
  801e90:	c3                   	ret    

00801e91 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801e91:	55                   	push   %ebp
  801e92:	89 e5                	mov    %esp,%ebp
  801e94:	83 ec 04             	sub    $0x4,%esp
  801e97:	8b 45 10             	mov    0x10(%ebp),%eax
  801e9a:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801e9d:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801ea0:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801ea4:	8b 45 08             	mov    0x8(%ebp),%eax
  801ea7:	6a 00                	push   $0x0
  801ea9:	51                   	push   %ecx
  801eaa:	52                   	push   %edx
  801eab:	ff 75 0c             	pushl  0xc(%ebp)
  801eae:	50                   	push   %eax
  801eaf:	6a 00                	push   $0x0
  801eb1:	e8 b0 ff ff ff       	call   801e66 <syscall>
  801eb6:	83 c4 18             	add    $0x18,%esp
}
  801eb9:	90                   	nop
  801eba:	c9                   	leave  
  801ebb:	c3                   	ret    

00801ebc <sys_cgetc>:

int
sys_cgetc(void)
{
  801ebc:	55                   	push   %ebp
  801ebd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801ebf:	6a 00                	push   $0x0
  801ec1:	6a 00                	push   $0x0
  801ec3:	6a 00                	push   $0x0
  801ec5:	6a 00                	push   $0x0
  801ec7:	6a 00                	push   $0x0
  801ec9:	6a 02                	push   $0x2
  801ecb:	e8 96 ff ff ff       	call   801e66 <syscall>
  801ed0:	83 c4 18             	add    $0x18,%esp
}
  801ed3:	c9                   	leave  
  801ed4:	c3                   	ret    

00801ed5 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801ed5:	55                   	push   %ebp
  801ed6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801ed8:	6a 00                	push   $0x0
  801eda:	6a 00                	push   $0x0
  801edc:	6a 00                	push   $0x0
  801ede:	6a 00                	push   $0x0
  801ee0:	6a 00                	push   $0x0
  801ee2:	6a 03                	push   $0x3
  801ee4:	e8 7d ff ff ff       	call   801e66 <syscall>
  801ee9:	83 c4 18             	add    $0x18,%esp
}
  801eec:	90                   	nop
  801eed:	c9                   	leave  
  801eee:	c3                   	ret    

00801eef <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801eef:	55                   	push   %ebp
  801ef0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801ef2:	6a 00                	push   $0x0
  801ef4:	6a 00                	push   $0x0
  801ef6:	6a 00                	push   $0x0
  801ef8:	6a 00                	push   $0x0
  801efa:	6a 00                	push   $0x0
  801efc:	6a 04                	push   $0x4
  801efe:	e8 63 ff ff ff       	call   801e66 <syscall>
  801f03:	83 c4 18             	add    $0x18,%esp
}
  801f06:	90                   	nop
  801f07:	c9                   	leave  
  801f08:	c3                   	ret    

00801f09 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801f09:	55                   	push   %ebp
  801f0a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801f0c:	8b 55 0c             	mov    0xc(%ebp),%edx
  801f0f:	8b 45 08             	mov    0x8(%ebp),%eax
  801f12:	6a 00                	push   $0x0
  801f14:	6a 00                	push   $0x0
  801f16:	6a 00                	push   $0x0
  801f18:	52                   	push   %edx
  801f19:	50                   	push   %eax
  801f1a:	6a 08                	push   $0x8
  801f1c:	e8 45 ff ff ff       	call   801e66 <syscall>
  801f21:	83 c4 18             	add    $0x18,%esp
}
  801f24:	c9                   	leave  
  801f25:	c3                   	ret    

00801f26 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801f26:	55                   	push   %ebp
  801f27:	89 e5                	mov    %esp,%ebp
  801f29:	56                   	push   %esi
  801f2a:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801f2b:	8b 75 18             	mov    0x18(%ebp),%esi
  801f2e:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801f31:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801f34:	8b 55 0c             	mov    0xc(%ebp),%edx
  801f37:	8b 45 08             	mov    0x8(%ebp),%eax
  801f3a:	56                   	push   %esi
  801f3b:	53                   	push   %ebx
  801f3c:	51                   	push   %ecx
  801f3d:	52                   	push   %edx
  801f3e:	50                   	push   %eax
  801f3f:	6a 09                	push   $0x9
  801f41:	e8 20 ff ff ff       	call   801e66 <syscall>
  801f46:	83 c4 18             	add    $0x18,%esp
}
  801f49:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801f4c:	5b                   	pop    %ebx
  801f4d:	5e                   	pop    %esi
  801f4e:	5d                   	pop    %ebp
  801f4f:	c3                   	ret    

00801f50 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801f50:	55                   	push   %ebp
  801f51:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801f53:	6a 00                	push   $0x0
  801f55:	6a 00                	push   $0x0
  801f57:	6a 00                	push   $0x0
  801f59:	6a 00                	push   $0x0
  801f5b:	ff 75 08             	pushl  0x8(%ebp)
  801f5e:	6a 0a                	push   $0xa
  801f60:	e8 01 ff ff ff       	call   801e66 <syscall>
  801f65:	83 c4 18             	add    $0x18,%esp
}
  801f68:	c9                   	leave  
  801f69:	c3                   	ret    

00801f6a <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801f6a:	55                   	push   %ebp
  801f6b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801f6d:	6a 00                	push   $0x0
  801f6f:	6a 00                	push   $0x0
  801f71:	6a 00                	push   $0x0
  801f73:	ff 75 0c             	pushl  0xc(%ebp)
  801f76:	ff 75 08             	pushl  0x8(%ebp)
  801f79:	6a 0b                	push   $0xb
  801f7b:	e8 e6 fe ff ff       	call   801e66 <syscall>
  801f80:	83 c4 18             	add    $0x18,%esp
}
  801f83:	c9                   	leave  
  801f84:	c3                   	ret    

00801f85 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801f85:	55                   	push   %ebp
  801f86:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801f88:	6a 00                	push   $0x0
  801f8a:	6a 00                	push   $0x0
  801f8c:	6a 00                	push   $0x0
  801f8e:	6a 00                	push   $0x0
  801f90:	6a 00                	push   $0x0
  801f92:	6a 0c                	push   $0xc
  801f94:	e8 cd fe ff ff       	call   801e66 <syscall>
  801f99:	83 c4 18             	add    $0x18,%esp
}
  801f9c:	c9                   	leave  
  801f9d:	c3                   	ret    

00801f9e <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801f9e:	55                   	push   %ebp
  801f9f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801fa1:	6a 00                	push   $0x0
  801fa3:	6a 00                	push   $0x0
  801fa5:	6a 00                	push   $0x0
  801fa7:	6a 00                	push   $0x0
  801fa9:	6a 00                	push   $0x0
  801fab:	6a 0d                	push   $0xd
  801fad:	e8 b4 fe ff ff       	call   801e66 <syscall>
  801fb2:	83 c4 18             	add    $0x18,%esp
}
  801fb5:	c9                   	leave  
  801fb6:	c3                   	ret    

00801fb7 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801fb7:	55                   	push   %ebp
  801fb8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801fba:	6a 00                	push   $0x0
  801fbc:	6a 00                	push   $0x0
  801fbe:	6a 00                	push   $0x0
  801fc0:	6a 00                	push   $0x0
  801fc2:	6a 00                	push   $0x0
  801fc4:	6a 0e                	push   $0xe
  801fc6:	e8 9b fe ff ff       	call   801e66 <syscall>
  801fcb:	83 c4 18             	add    $0x18,%esp
}
  801fce:	c9                   	leave  
  801fcf:	c3                   	ret    

00801fd0 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801fd0:	55                   	push   %ebp
  801fd1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801fd3:	6a 00                	push   $0x0
  801fd5:	6a 00                	push   $0x0
  801fd7:	6a 00                	push   $0x0
  801fd9:	6a 00                	push   $0x0
  801fdb:	6a 00                	push   $0x0
  801fdd:	6a 0f                	push   $0xf
  801fdf:	e8 82 fe ff ff       	call   801e66 <syscall>
  801fe4:	83 c4 18             	add    $0x18,%esp
}
  801fe7:	c9                   	leave  
  801fe8:	c3                   	ret    

00801fe9 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801fe9:	55                   	push   %ebp
  801fea:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801fec:	6a 00                	push   $0x0
  801fee:	6a 00                	push   $0x0
  801ff0:	6a 00                	push   $0x0
  801ff2:	6a 00                	push   $0x0
  801ff4:	ff 75 08             	pushl  0x8(%ebp)
  801ff7:	6a 10                	push   $0x10
  801ff9:	e8 68 fe ff ff       	call   801e66 <syscall>
  801ffe:	83 c4 18             	add    $0x18,%esp
}
  802001:	c9                   	leave  
  802002:	c3                   	ret    

00802003 <sys_scarce_memory>:

void sys_scarce_memory()
{
  802003:	55                   	push   %ebp
  802004:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  802006:	6a 00                	push   $0x0
  802008:	6a 00                	push   $0x0
  80200a:	6a 00                	push   $0x0
  80200c:	6a 00                	push   $0x0
  80200e:	6a 00                	push   $0x0
  802010:	6a 11                	push   $0x11
  802012:	e8 4f fe ff ff       	call   801e66 <syscall>
  802017:	83 c4 18             	add    $0x18,%esp
}
  80201a:	90                   	nop
  80201b:	c9                   	leave  
  80201c:	c3                   	ret    

0080201d <sys_cputc>:

void
sys_cputc(const char c)
{
  80201d:	55                   	push   %ebp
  80201e:	89 e5                	mov    %esp,%ebp
  802020:	83 ec 04             	sub    $0x4,%esp
  802023:	8b 45 08             	mov    0x8(%ebp),%eax
  802026:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  802029:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80202d:	6a 00                	push   $0x0
  80202f:	6a 00                	push   $0x0
  802031:	6a 00                	push   $0x0
  802033:	6a 00                	push   $0x0
  802035:	50                   	push   %eax
  802036:	6a 01                	push   $0x1
  802038:	e8 29 fe ff ff       	call   801e66 <syscall>
  80203d:	83 c4 18             	add    $0x18,%esp
}
  802040:	90                   	nop
  802041:	c9                   	leave  
  802042:	c3                   	ret    

00802043 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  802043:	55                   	push   %ebp
  802044:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  802046:	6a 00                	push   $0x0
  802048:	6a 00                	push   $0x0
  80204a:	6a 00                	push   $0x0
  80204c:	6a 00                	push   $0x0
  80204e:	6a 00                	push   $0x0
  802050:	6a 14                	push   $0x14
  802052:	e8 0f fe ff ff       	call   801e66 <syscall>
  802057:	83 c4 18             	add    $0x18,%esp
}
  80205a:	90                   	nop
  80205b:	c9                   	leave  
  80205c:	c3                   	ret    

0080205d <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  80205d:	55                   	push   %ebp
  80205e:	89 e5                	mov    %esp,%ebp
  802060:	83 ec 04             	sub    $0x4,%esp
  802063:	8b 45 10             	mov    0x10(%ebp),%eax
  802066:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  802069:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80206c:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802070:	8b 45 08             	mov    0x8(%ebp),%eax
  802073:	6a 00                	push   $0x0
  802075:	51                   	push   %ecx
  802076:	52                   	push   %edx
  802077:	ff 75 0c             	pushl  0xc(%ebp)
  80207a:	50                   	push   %eax
  80207b:	6a 15                	push   $0x15
  80207d:	e8 e4 fd ff ff       	call   801e66 <syscall>
  802082:	83 c4 18             	add    $0x18,%esp
}
  802085:	c9                   	leave  
  802086:	c3                   	ret    

00802087 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  802087:	55                   	push   %ebp
  802088:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  80208a:	8b 55 10             	mov    0x10(%ebp),%edx
  80208d:	8b 45 0c             	mov    0xc(%ebp),%eax
  802090:	6a 00                	push   $0x0
  802092:	6a 00                	push   $0x0
  802094:	52                   	push   %edx
  802095:	50                   	push   %eax
  802096:	ff 75 08             	pushl  0x8(%ebp)
  802099:	6a 16                	push   $0x16
  80209b:	e8 c6 fd ff ff       	call   801e66 <syscall>
  8020a0:	83 c4 18             	add    $0x18,%esp
}
  8020a3:	c9                   	leave  
  8020a4:	c3                   	ret    

008020a5 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8020a5:	55                   	push   %ebp
  8020a6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8020a8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8020ab:	8b 45 08             	mov    0x8(%ebp),%eax
  8020ae:	6a 00                	push   $0x0
  8020b0:	6a 00                	push   $0x0
  8020b2:	6a 00                	push   $0x0
  8020b4:	52                   	push   %edx
  8020b5:	50                   	push   %eax
  8020b6:	6a 17                	push   $0x17
  8020b8:	e8 a9 fd ff ff       	call   801e66 <syscall>
  8020bd:	83 c4 18             	add    $0x18,%esp
}
  8020c0:	c9                   	leave  
  8020c1:	c3                   	ret    

008020c2 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  8020c2:	55                   	push   %ebp
  8020c3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8020c5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8020c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8020cb:	6a 00                	push   $0x0
  8020cd:	6a 00                	push   $0x0
  8020cf:	6a 00                	push   $0x0
  8020d1:	52                   	push   %edx
  8020d2:	50                   	push   %eax
  8020d3:	6a 18                	push   $0x18
  8020d5:	e8 8c fd ff ff       	call   801e66 <syscall>
  8020da:	83 c4 18             	add    $0x18,%esp
}
  8020dd:	c9                   	leave  
  8020de:	c3                   	ret    

008020df <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8020df:	55                   	push   %ebp
  8020e0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8020e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8020e5:	6a 00                	push   $0x0
  8020e7:	ff 75 14             	pushl  0x14(%ebp)
  8020ea:	ff 75 10             	pushl  0x10(%ebp)
  8020ed:	ff 75 0c             	pushl  0xc(%ebp)
  8020f0:	50                   	push   %eax
  8020f1:	6a 19                	push   $0x19
  8020f3:	e8 6e fd ff ff       	call   801e66 <syscall>
  8020f8:	83 c4 18             	add    $0x18,%esp
}
  8020fb:	c9                   	leave  
  8020fc:	c3                   	ret    

008020fd <sys_run_env>:

void sys_run_env(int32 envId)
{
  8020fd:	55                   	push   %ebp
  8020fe:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  802100:	8b 45 08             	mov    0x8(%ebp),%eax
  802103:	6a 00                	push   $0x0
  802105:	6a 00                	push   $0x0
  802107:	6a 00                	push   $0x0
  802109:	6a 00                	push   $0x0
  80210b:	50                   	push   %eax
  80210c:	6a 1a                	push   $0x1a
  80210e:	e8 53 fd ff ff       	call   801e66 <syscall>
  802113:	83 c4 18             	add    $0x18,%esp
}
  802116:	90                   	nop
  802117:	c9                   	leave  
  802118:	c3                   	ret    

00802119 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  802119:	55                   	push   %ebp
  80211a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  80211c:	8b 45 08             	mov    0x8(%ebp),%eax
  80211f:	6a 00                	push   $0x0
  802121:	6a 00                	push   $0x0
  802123:	6a 00                	push   $0x0
  802125:	6a 00                	push   $0x0
  802127:	50                   	push   %eax
  802128:	6a 1b                	push   $0x1b
  80212a:	e8 37 fd ff ff       	call   801e66 <syscall>
  80212f:	83 c4 18             	add    $0x18,%esp
}
  802132:	c9                   	leave  
  802133:	c3                   	ret    

00802134 <sys_getenvid>:

int32 sys_getenvid(void)
{
  802134:	55                   	push   %ebp
  802135:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  802137:	6a 00                	push   $0x0
  802139:	6a 00                	push   $0x0
  80213b:	6a 00                	push   $0x0
  80213d:	6a 00                	push   $0x0
  80213f:	6a 00                	push   $0x0
  802141:	6a 05                	push   $0x5
  802143:	e8 1e fd ff ff       	call   801e66 <syscall>
  802148:	83 c4 18             	add    $0x18,%esp
}
  80214b:	c9                   	leave  
  80214c:	c3                   	ret    

0080214d <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  80214d:	55                   	push   %ebp
  80214e:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  802150:	6a 00                	push   $0x0
  802152:	6a 00                	push   $0x0
  802154:	6a 00                	push   $0x0
  802156:	6a 00                	push   $0x0
  802158:	6a 00                	push   $0x0
  80215a:	6a 06                	push   $0x6
  80215c:	e8 05 fd ff ff       	call   801e66 <syscall>
  802161:	83 c4 18             	add    $0x18,%esp
}
  802164:	c9                   	leave  
  802165:	c3                   	ret    

00802166 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  802166:	55                   	push   %ebp
  802167:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  802169:	6a 00                	push   $0x0
  80216b:	6a 00                	push   $0x0
  80216d:	6a 00                	push   $0x0
  80216f:	6a 00                	push   $0x0
  802171:	6a 00                	push   $0x0
  802173:	6a 07                	push   $0x7
  802175:	e8 ec fc ff ff       	call   801e66 <syscall>
  80217a:	83 c4 18             	add    $0x18,%esp
}
  80217d:	c9                   	leave  
  80217e:	c3                   	ret    

0080217f <sys_exit_env>:


void sys_exit_env(void)
{
  80217f:	55                   	push   %ebp
  802180:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  802182:	6a 00                	push   $0x0
  802184:	6a 00                	push   $0x0
  802186:	6a 00                	push   $0x0
  802188:	6a 00                	push   $0x0
  80218a:	6a 00                	push   $0x0
  80218c:	6a 1c                	push   $0x1c
  80218e:	e8 d3 fc ff ff       	call   801e66 <syscall>
  802193:	83 c4 18             	add    $0x18,%esp
}
  802196:	90                   	nop
  802197:	c9                   	leave  
  802198:	c3                   	ret    

00802199 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  802199:	55                   	push   %ebp
  80219a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  80219c:	6a 00                	push   $0x0
  80219e:	6a 00                	push   $0x0
  8021a0:	ff 75 10             	pushl  0x10(%ebp)
  8021a3:	ff 75 0c             	pushl  0xc(%ebp)
  8021a6:	ff 75 08             	pushl  0x8(%ebp)
  8021a9:	6a 13                	push   $0x13
  8021ab:	e8 b6 fc ff ff       	call   801e66 <syscall>
  8021b0:	83 c4 18             	add    $0x18,%esp
	return ;
  8021b3:	90                   	nop
}
  8021b4:	c9                   	leave  
  8021b5:	c3                   	ret    

008021b6 <sys_rcr2>:
uint32 sys_rcr2()
{
  8021b6:	55                   	push   %ebp
  8021b7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8021b9:	6a 00                	push   $0x0
  8021bb:	6a 00                	push   $0x0
  8021bd:	6a 00                	push   $0x0
  8021bf:	6a 00                	push   $0x0
  8021c1:	6a 00                	push   $0x0
  8021c3:	6a 1e                	push   $0x1e
  8021c5:	e8 9c fc ff ff       	call   801e66 <syscall>
  8021ca:	83 c4 18             	add    $0x18,%esp
}
  8021cd:	c9                   	leave  
  8021ce:	c3                   	ret    

008021cf <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8021cf:	55                   	push   %ebp
  8021d0:	89 e5                	mov    %esp,%ebp
  8021d2:	83 ec 04             	sub    $0x4,%esp
  8021d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8021d8:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8021db:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8021df:	6a 00                	push   $0x0
  8021e1:	6a 00                	push   $0x0
  8021e3:	6a 00                	push   $0x0
  8021e5:	6a 00                	push   $0x0
  8021e7:	50                   	push   %eax
  8021e8:	6a 1f                	push   $0x1f
  8021ea:	e8 77 fc ff ff       	call   801e66 <syscall>
  8021ef:	83 c4 18             	add    $0x18,%esp
	return ;
  8021f2:	90                   	nop
}
  8021f3:	c9                   	leave  
  8021f4:	c3                   	ret    

008021f5 <rsttst>:
void rsttst()
{
  8021f5:	55                   	push   %ebp
  8021f6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8021f8:	6a 00                	push   $0x0
  8021fa:	6a 00                	push   $0x0
  8021fc:	6a 00                	push   $0x0
  8021fe:	6a 00                	push   $0x0
  802200:	6a 00                	push   $0x0
  802202:	6a 21                	push   $0x21
  802204:	e8 5d fc ff ff       	call   801e66 <syscall>
  802209:	83 c4 18             	add    $0x18,%esp
	return ;
  80220c:	90                   	nop
}
  80220d:	c9                   	leave  
  80220e:	c3                   	ret    

0080220f <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  80220f:	55                   	push   %ebp
  802210:	89 e5                	mov    %esp,%ebp
  802212:	83 ec 04             	sub    $0x4,%esp
  802215:	8b 45 14             	mov    0x14(%ebp),%eax
  802218:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  80221b:	8b 55 18             	mov    0x18(%ebp),%edx
  80221e:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802222:	52                   	push   %edx
  802223:	50                   	push   %eax
  802224:	ff 75 10             	pushl  0x10(%ebp)
  802227:	ff 75 0c             	pushl  0xc(%ebp)
  80222a:	ff 75 08             	pushl  0x8(%ebp)
  80222d:	6a 20                	push   $0x20
  80222f:	e8 32 fc ff ff       	call   801e66 <syscall>
  802234:	83 c4 18             	add    $0x18,%esp
	return ;
  802237:	90                   	nop
}
  802238:	c9                   	leave  
  802239:	c3                   	ret    

0080223a <chktst>:
void chktst(uint32 n)
{
  80223a:	55                   	push   %ebp
  80223b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  80223d:	6a 00                	push   $0x0
  80223f:	6a 00                	push   $0x0
  802241:	6a 00                	push   $0x0
  802243:	6a 00                	push   $0x0
  802245:	ff 75 08             	pushl  0x8(%ebp)
  802248:	6a 22                	push   $0x22
  80224a:	e8 17 fc ff ff       	call   801e66 <syscall>
  80224f:	83 c4 18             	add    $0x18,%esp
	return ;
  802252:	90                   	nop
}
  802253:	c9                   	leave  
  802254:	c3                   	ret    

00802255 <inctst>:

void inctst()
{
  802255:	55                   	push   %ebp
  802256:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  802258:	6a 00                	push   $0x0
  80225a:	6a 00                	push   $0x0
  80225c:	6a 00                	push   $0x0
  80225e:	6a 00                	push   $0x0
  802260:	6a 00                	push   $0x0
  802262:	6a 23                	push   $0x23
  802264:	e8 fd fb ff ff       	call   801e66 <syscall>
  802269:	83 c4 18             	add    $0x18,%esp
	return ;
  80226c:	90                   	nop
}
  80226d:	c9                   	leave  
  80226e:	c3                   	ret    

0080226f <gettst>:
uint32 gettst()
{
  80226f:	55                   	push   %ebp
  802270:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  802272:	6a 00                	push   $0x0
  802274:	6a 00                	push   $0x0
  802276:	6a 00                	push   $0x0
  802278:	6a 00                	push   $0x0
  80227a:	6a 00                	push   $0x0
  80227c:	6a 24                	push   $0x24
  80227e:	e8 e3 fb ff ff       	call   801e66 <syscall>
  802283:	83 c4 18             	add    $0x18,%esp
}
  802286:	c9                   	leave  
  802287:	c3                   	ret    

00802288 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  802288:	55                   	push   %ebp
  802289:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  80228b:	6a 00                	push   $0x0
  80228d:	6a 00                	push   $0x0
  80228f:	6a 00                	push   $0x0
  802291:	6a 00                	push   $0x0
  802293:	6a 00                	push   $0x0
  802295:	6a 25                	push   $0x25
  802297:	e8 ca fb ff ff       	call   801e66 <syscall>
  80229c:	83 c4 18             	add    $0x18,%esp
  80229f:	a3 48 40 80 00       	mov    %eax,0x804048
	return uheapPlaceStrategy ;
  8022a4:	a1 48 40 80 00       	mov    0x804048,%eax
}
  8022a9:	c9                   	leave  
  8022aa:	c3                   	ret    

008022ab <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  8022ab:	55                   	push   %ebp
  8022ac:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8022ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8022b1:	a3 48 40 80 00       	mov    %eax,0x804048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8022b6:	6a 00                	push   $0x0
  8022b8:	6a 00                	push   $0x0
  8022ba:	6a 00                	push   $0x0
  8022bc:	6a 00                	push   $0x0
  8022be:	ff 75 08             	pushl  0x8(%ebp)
  8022c1:	6a 26                	push   $0x26
  8022c3:	e8 9e fb ff ff       	call   801e66 <syscall>
  8022c8:	83 c4 18             	add    $0x18,%esp
	return ;
  8022cb:	90                   	nop
}
  8022cc:	c9                   	leave  
  8022cd:	c3                   	ret    

008022ce <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8022ce:	55                   	push   %ebp
  8022cf:	89 e5                	mov    %esp,%ebp
  8022d1:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8022d2:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8022d5:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8022d8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8022db:	8b 45 08             	mov    0x8(%ebp),%eax
  8022de:	6a 00                	push   $0x0
  8022e0:	53                   	push   %ebx
  8022e1:	51                   	push   %ecx
  8022e2:	52                   	push   %edx
  8022e3:	50                   	push   %eax
  8022e4:	6a 27                	push   $0x27
  8022e6:	e8 7b fb ff ff       	call   801e66 <syscall>
  8022eb:	83 c4 18             	add    $0x18,%esp
}
  8022ee:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8022f1:	c9                   	leave  
  8022f2:	c3                   	ret    

008022f3 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8022f3:	55                   	push   %ebp
  8022f4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8022f6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8022f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8022fc:	6a 00                	push   $0x0
  8022fe:	6a 00                	push   $0x0
  802300:	6a 00                	push   $0x0
  802302:	52                   	push   %edx
  802303:	50                   	push   %eax
  802304:	6a 28                	push   $0x28
  802306:	e8 5b fb ff ff       	call   801e66 <syscall>
  80230b:	83 c4 18             	add    $0x18,%esp
}
  80230e:	c9                   	leave  
  80230f:	c3                   	ret    

00802310 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  802310:	55                   	push   %ebp
  802311:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  802313:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802316:	8b 55 0c             	mov    0xc(%ebp),%edx
  802319:	8b 45 08             	mov    0x8(%ebp),%eax
  80231c:	6a 00                	push   $0x0
  80231e:	51                   	push   %ecx
  80231f:	ff 75 10             	pushl  0x10(%ebp)
  802322:	52                   	push   %edx
  802323:	50                   	push   %eax
  802324:	6a 29                	push   $0x29
  802326:	e8 3b fb ff ff       	call   801e66 <syscall>
  80232b:	83 c4 18             	add    $0x18,%esp
}
  80232e:	c9                   	leave  
  80232f:	c3                   	ret    

00802330 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  802330:	55                   	push   %ebp
  802331:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  802333:	6a 00                	push   $0x0
  802335:	6a 00                	push   $0x0
  802337:	ff 75 10             	pushl  0x10(%ebp)
  80233a:	ff 75 0c             	pushl  0xc(%ebp)
  80233d:	ff 75 08             	pushl  0x8(%ebp)
  802340:	6a 12                	push   $0x12
  802342:	e8 1f fb ff ff       	call   801e66 <syscall>
  802347:	83 c4 18             	add    $0x18,%esp
	return ;
  80234a:	90                   	nop
}
  80234b:	c9                   	leave  
  80234c:	c3                   	ret    

0080234d <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  80234d:	55                   	push   %ebp
  80234e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  802350:	8b 55 0c             	mov    0xc(%ebp),%edx
  802353:	8b 45 08             	mov    0x8(%ebp),%eax
  802356:	6a 00                	push   $0x0
  802358:	6a 00                	push   $0x0
  80235a:	6a 00                	push   $0x0
  80235c:	52                   	push   %edx
  80235d:	50                   	push   %eax
  80235e:	6a 2a                	push   $0x2a
  802360:	e8 01 fb ff ff       	call   801e66 <syscall>
  802365:	83 c4 18             	add    $0x18,%esp
	return;
  802368:	90                   	nop
}
  802369:	c9                   	leave  
  80236a:	c3                   	ret    

0080236b <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  80236b:	55                   	push   %ebp
  80236c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  80236e:	6a 00                	push   $0x0
  802370:	6a 00                	push   $0x0
  802372:	6a 00                	push   $0x0
  802374:	6a 00                	push   $0x0
  802376:	6a 00                	push   $0x0
  802378:	6a 2b                	push   $0x2b
  80237a:	e8 e7 fa ff ff       	call   801e66 <syscall>
  80237f:	83 c4 18             	add    $0x18,%esp
}
  802382:	c9                   	leave  
  802383:	c3                   	ret    

00802384 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802384:	55                   	push   %ebp
  802385:	89 e5                	mov    %esp,%ebp
  802387:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  80238a:	83 ec 04             	sub    $0x4,%esp
  80238d:	68 08 39 80 00       	push   $0x803908
  802392:	68 0a 01 00 00       	push   $0x10a
  802397:	68 18 39 80 00       	push   $0x803918
  80239c:	e8 88 e0 ff ff       	call   800429 <_panic>

008023a1 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  8023a1:	55                   	push   %ebp
  8023a2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  8023a4:	6a 00                	push   $0x0
  8023a6:	6a 00                	push   $0x0
  8023a8:	6a 00                	push   $0x0
  8023aa:	ff 75 0c             	pushl  0xc(%ebp)
  8023ad:	ff 75 08             	pushl  0x8(%ebp)
  8023b0:	6a 33                	push   $0x33
  8023b2:	e8 af fa ff ff       	call   801e66 <syscall>
  8023b7:	83 c4 18             	add    $0x18,%esp
	return;
  8023ba:	90                   	nop
}
  8023bb:	c9                   	leave  
  8023bc:	c3                   	ret    

008023bd <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  8023bd:	55                   	push   %ebp
  8023be:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  8023c0:	6a 00                	push   $0x0
  8023c2:	6a 00                	push   $0x0
  8023c4:	6a 00                	push   $0x0
  8023c6:	ff 75 0c             	pushl  0xc(%ebp)
  8023c9:	ff 75 08             	pushl  0x8(%ebp)
  8023cc:	6a 34                	push   $0x34
  8023ce:	e8 93 fa ff ff       	call   801e66 <syscall>
  8023d3:	83 c4 18             	add    $0x18,%esp
	return ;
  8023d6:	90                   	nop
}
  8023d7:	c9                   	leave  
  8023d8:	c3                   	ret    

008023d9 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  8023d9:	55                   	push   %ebp
  8023da:	89 e5                	mov    %esp,%ebp
  8023dc:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8023df:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  8023e6:	eb 36                	jmp    80241e <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  8023e8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8023eb:	c1 e0 04             	shl    $0x4,%eax
  8023ee:	05 60 40 80 00       	add    $0x804060,%eax
  8023f3:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8023f9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8023fc:	c1 e0 04             	shl    $0x4,%eax
  8023ff:	05 64 40 80 00       	add    $0x804064,%eax
  802404:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  80240a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80240d:	c1 e0 04             	shl    $0x4,%eax
  802410:	05 6c 40 80 00       	add    $0x80406c,%eax
  802415:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  80241b:	ff 45 fc             	incl   -0x4(%ebp)
  80241e:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  802422:	7e c4                	jle    8023e8 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802424:	90                   	nop
  802425:	c9                   	leave  
  802426:	c3                   	ret    

00802427 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  802427:	55                   	push   %ebp
  802428:	89 e5                	mov    %esp,%ebp
  80242a:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  80242d:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802434:	eb 24                	jmp    80245a <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802436:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802439:	c1 e0 04             	shl    $0x4,%eax
  80243c:	05 6c 40 80 00       	add    $0x80406c,%eax
  802441:	8b 00                	mov    (%eax),%eax
  802443:	83 ec 04             	sub    $0x4,%esp
  802446:	50                   	push   %eax
  802447:	ff 75 f4             	pushl  -0xc(%ebp)
  80244a:	68 28 39 80 00       	push   $0x803928
  80244f:	e8 a3 e2 ff ff       	call   8006f7 <cprintf>
  802454:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802457:	ff 45 f4             	incl   -0xc(%ebp)
  80245a:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  80245e:	7e d6                	jle    802436 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802460:	90                   	nop
  802461:	c9                   	leave  
  802462:	c3                   	ret    

00802463 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  802463:	55                   	push   %ebp
  802464:	89 e5                	mov    %esp,%ebp
  802466:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  802469:	8b 45 08             	mov    0x8(%ebp),%eax
  80246c:	83 e8 0a             	sub    $0xa,%eax
  80246f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  802472:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802475:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  802478:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80247b:	8a 00                	mov    (%eax),%al
  80247d:	0f b6 c0             	movzbl %al,%eax
  802480:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  802483:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802486:	ba 01 00 00 00       	mov    $0x1,%edx
  80248b:	88 c1                	mov    %al,%cl
  80248d:	d3 e2                	shl    %cl,%edx
  80248f:	89 d0                	mov    %edx,%eax

}
  802491:	c9                   	leave  
  802492:	c3                   	ret    

00802493 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  802493:	55                   	push   %ebp
  802494:	89 e5                	mov    %esp,%ebp
  802496:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  802499:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80249d:	75 0a                	jne    8024a9 <alloc_block+0x16>
  80249f:	b8 00 00 00 00       	mov    $0x0,%eax
  8024a4:	e9 9e 04 00 00       	jmp    802947 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  8024a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8024ac:	83 c0 0a             	add    $0xa,%eax
  8024af:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  8024b2:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  8024b9:	eb 1e                	jmp    8024d9 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  8024bb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8024be:	ba 01 00 00 00       	mov    $0x1,%edx
  8024c3:	88 c1                	mov    %al,%cl
  8024c5:	d3 e2                	shl    %cl,%edx
  8024c7:	89 d0                	mov    %edx,%eax
  8024c9:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8024cc:	72 08                	jb     8024d6 <alloc_block+0x43>
			level=i;
  8024ce:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8024d1:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  8024d4:	eb 09                	jmp    8024df <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  8024d6:	ff 45 f0             	incl   -0x10(%ebp)
  8024d9:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  8024dd:	7e dc                	jle    8024bb <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  8024df:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  8024e6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8024e9:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8024ec:	eb 23                	jmp    802511 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  8024ee:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8024f1:	c1 e0 04             	shl    $0x4,%eax
  8024f4:	05 6c 40 80 00       	add    $0x80406c,%eax
  8024f9:	8b 00                	mov    (%eax),%eax
  8024fb:	85 c0                	test   %eax,%eax
  8024fd:	74 0f                	je     80250e <alloc_block+0x7b>
			found = 1;
  8024ff:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  802506:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802509:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  80250c:	eb 09                	jmp    802517 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  80250e:	ff 45 e4             	incl   -0x1c(%ebp)
  802511:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  802515:	7e d7                	jle    8024ee <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  802517:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80251b:	0f 85 4e 03 00 00    	jne    80286f <alloc_block+0x3dc>

		void *address = create_buddy_space();
  802521:	e8 46 f2 ff ff       	call   80176c <create_buddy_space>
  802526:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  802529:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  80252d:	75 0a                	jne    802539 <alloc_block+0xa6>
  80252f:	b8 00 00 00 00       	mov    $0x0,%eax
  802534:	e9 0e 04 00 00       	jmp    802947 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  802539:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80253c:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  80253f:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802542:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802545:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802548:	05 00 08 00 00       	add    $0x800,%eax
  80254d:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  802550:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802553:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  802556:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802559:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  80255d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802560:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  802563:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802566:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  80256a:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80256d:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  802570:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  802574:	75 14                	jne    80258a <alloc_block+0xf7>
  802576:	83 ec 04             	sub    $0x4,%esp
  802579:	68 38 39 80 00       	push   $0x803938
  80257e:	6a 5a                	push   $0x5a
  802580:	68 5b 39 80 00       	push   $0x80395b
  802585:	e8 9f de ff ff       	call   800429 <_panic>
  80258a:	8b 15 10 41 80 00    	mov    0x804110,%edx
  802590:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802593:	89 50 02             	mov    %edx,0x2(%eax)
  802596:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802599:	8b 40 02             	mov    0x2(%eax),%eax
  80259c:	85 c0                	test   %eax,%eax
  80259e:	74 0d                	je     8025ad <alloc_block+0x11a>
  8025a0:	a1 10 41 80 00       	mov    0x804110,%eax
  8025a5:	8b 55 cc             	mov    -0x34(%ebp),%edx
  8025a8:	89 50 06             	mov    %edx,0x6(%eax)
  8025ab:	eb 08                	jmp    8025b5 <alloc_block+0x122>
  8025ad:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8025b0:	a3 14 41 80 00       	mov    %eax,0x804114
  8025b5:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8025b8:	a3 10 41 80 00       	mov    %eax,0x804110
  8025bd:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8025c0:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8025c7:	a1 1c 41 80 00       	mov    0x80411c,%eax
  8025cc:	40                   	inc    %eax
  8025cd:	a3 1c 41 80 00       	mov    %eax,0x80411c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  8025d2:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  8025d6:	75 14                	jne    8025ec <alloc_block+0x159>
  8025d8:	83 ec 04             	sub    $0x4,%esp
  8025db:	68 38 39 80 00       	push   $0x803938
  8025e0:	6a 5b                	push   $0x5b
  8025e2:	68 5b 39 80 00       	push   $0x80395b
  8025e7:	e8 3d de ff ff       	call   800429 <_panic>
  8025ec:	8b 15 10 41 80 00    	mov    0x804110,%edx
  8025f2:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8025f5:	89 50 02             	mov    %edx,0x2(%eax)
  8025f8:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8025fb:	8b 40 02             	mov    0x2(%eax),%eax
  8025fe:	85 c0                	test   %eax,%eax
  802600:	74 0d                	je     80260f <alloc_block+0x17c>
  802602:	a1 10 41 80 00       	mov    0x804110,%eax
  802607:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  80260a:	89 50 06             	mov    %edx,0x6(%eax)
  80260d:	eb 08                	jmp    802617 <alloc_block+0x184>
  80260f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802612:	a3 14 41 80 00       	mov    %eax,0x804114
  802617:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80261a:	a3 10 41 80 00       	mov    %eax,0x804110
  80261f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802622:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802629:	a1 1c 41 80 00       	mov    0x80411c,%eax
  80262e:	40                   	inc    %eax
  80262f:	a3 1c 41 80 00       	mov    %eax,0x80411c
		first_free_level=BUDDY_UPPER_LEVEL;
  802634:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  80263b:	e9 2f 02 00 00       	jmp    80286f <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  802640:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802643:	c1 e0 04             	shl    $0x4,%eax
  802646:	05 60 40 80 00       	add    $0x804060,%eax
  80264b:	8b 00                	mov    (%eax),%eax
  80264d:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  802650:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802654:	75 14                	jne    80266a <alloc_block+0x1d7>
  802656:	83 ec 04             	sub    $0x4,%esp
  802659:	68 73 39 80 00       	push   $0x803973
  80265e:	6a 62                	push   $0x62
  802660:	68 5b 39 80 00       	push   $0x80395b
  802665:	e8 bf dd ff ff       	call   800429 <_panic>
  80266a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80266d:	8b 40 02             	mov    0x2(%eax),%eax
  802670:	85 c0                	test   %eax,%eax
  802672:	74 11                	je     802685 <alloc_block+0x1f2>
  802674:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802677:	8b 40 02             	mov    0x2(%eax),%eax
  80267a:	8b 55 c8             	mov    -0x38(%ebp),%edx
  80267d:	8b 52 06             	mov    0x6(%edx),%edx
  802680:	89 50 06             	mov    %edx,0x6(%eax)
  802683:	eb 14                	jmp    802699 <alloc_block+0x206>
  802685:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802688:	8b 40 06             	mov    0x6(%eax),%eax
  80268b:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80268e:	c1 e2 04             	shl    $0x4,%edx
  802691:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802697:	89 02                	mov    %eax,(%edx)
  802699:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80269c:	8b 40 06             	mov    0x6(%eax),%eax
  80269f:	85 c0                	test   %eax,%eax
  8026a1:	74 11                	je     8026b4 <alloc_block+0x221>
  8026a3:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8026a6:	8b 40 06             	mov    0x6(%eax),%eax
  8026a9:	8b 55 c8             	mov    -0x38(%ebp),%edx
  8026ac:	8b 52 02             	mov    0x2(%edx),%edx
  8026af:	89 50 02             	mov    %edx,0x2(%eax)
  8026b2:	eb 14                	jmp    8026c8 <alloc_block+0x235>
  8026b4:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8026b7:	8b 40 02             	mov    0x2(%eax),%eax
  8026ba:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8026bd:	c1 e2 04             	shl    $0x4,%edx
  8026c0:	81 c2 60 40 80 00    	add    $0x804060,%edx
  8026c6:	89 02                	mov    %eax,(%edx)
  8026c8:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8026cb:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8026d2:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8026d5:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8026dc:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026df:	c1 e0 04             	shl    $0x4,%eax
  8026e2:	05 6c 40 80 00       	add    $0x80406c,%eax
  8026e7:	8b 00                	mov    (%eax),%eax
  8026e9:	8d 50 ff             	lea    -0x1(%eax),%edx
  8026ec:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026ef:	c1 e0 04             	shl    $0x4,%eax
  8026f2:	05 6c 40 80 00       	add    $0x80406c,%eax
  8026f7:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  8026f9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026fc:	48                   	dec    %eax
  8026fd:	ba 01 00 00 00       	mov    $0x1,%edx
  802702:	88 c1                	mov    %al,%cl
  802704:	d3 e2                	shl    %cl,%edx
  802706:	89 d0                	mov    %edx,%eax
  802708:	89 c2                	mov    %eax,%edx
  80270a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80270d:	31 d0                	xor    %edx,%eax
  80270f:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  802712:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802715:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  802718:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80271b:	8d 50 ff             	lea    -0x1(%eax),%edx
  80271e:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802721:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  802723:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802726:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  80272a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80272d:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802731:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802734:	8d 50 ff             	lea    -0x1(%eax),%edx
  802737:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80273a:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  80273c:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802740:	75 14                	jne    802756 <alloc_block+0x2c3>
  802742:	83 ec 04             	sub    $0x4,%esp
  802745:	68 38 39 80 00       	push   $0x803938
  80274a:	6a 69                	push   $0x69
  80274c:	68 5b 39 80 00       	push   $0x80395b
  802751:	e8 d3 dc ff ff       	call   800429 <_panic>
  802756:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802759:	48                   	dec    %eax
  80275a:	c1 e0 04             	shl    $0x4,%eax
  80275d:	05 60 40 80 00       	add    $0x804060,%eax
  802762:	8b 10                	mov    (%eax),%edx
  802764:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802767:	89 50 02             	mov    %edx,0x2(%eax)
  80276a:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80276d:	8b 40 02             	mov    0x2(%eax),%eax
  802770:	85 c0                	test   %eax,%eax
  802772:	74 16                	je     80278a <alloc_block+0x2f7>
  802774:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802777:	48                   	dec    %eax
  802778:	c1 e0 04             	shl    $0x4,%eax
  80277b:	05 60 40 80 00       	add    $0x804060,%eax
  802780:	8b 00                	mov    (%eax),%eax
  802782:	8b 55 c0             	mov    -0x40(%ebp),%edx
  802785:	89 50 06             	mov    %edx,0x6(%eax)
  802788:	eb 12                	jmp    80279c <alloc_block+0x309>
  80278a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80278d:	48                   	dec    %eax
  80278e:	c1 e0 04             	shl    $0x4,%eax
  802791:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802797:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80279a:	89 02                	mov    %eax,(%edx)
  80279c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80279f:	48                   	dec    %eax
  8027a0:	c1 e0 04             	shl    $0x4,%eax
  8027a3:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  8027a9:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8027ac:	89 02                	mov    %eax,(%edx)
  8027ae:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8027b1:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8027b8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8027bb:	48                   	dec    %eax
  8027bc:	89 c2                	mov    %eax,%edx
  8027be:	c1 e2 04             	shl    $0x4,%edx
  8027c1:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  8027c7:	8b 12                	mov    (%edx),%edx
  8027c9:	42                   	inc    %edx
  8027ca:	c1 e0 04             	shl    $0x4,%eax
  8027cd:	05 6c 40 80 00       	add    $0x80406c,%eax
  8027d2:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  8027d4:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  8027d8:	75 14                	jne    8027ee <alloc_block+0x35b>
  8027da:	83 ec 04             	sub    $0x4,%esp
  8027dd:	68 38 39 80 00       	push   $0x803938
  8027e2:	6a 6a                	push   $0x6a
  8027e4:	68 5b 39 80 00       	push   $0x80395b
  8027e9:	e8 3b dc ff ff       	call   800429 <_panic>
  8027ee:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8027f1:	48                   	dec    %eax
  8027f2:	c1 e0 04             	shl    $0x4,%eax
  8027f5:	05 60 40 80 00       	add    $0x804060,%eax
  8027fa:	8b 10                	mov    (%eax),%edx
  8027fc:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8027ff:	89 50 02             	mov    %edx,0x2(%eax)
  802802:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802805:	8b 40 02             	mov    0x2(%eax),%eax
  802808:	85 c0                	test   %eax,%eax
  80280a:	74 16                	je     802822 <alloc_block+0x38f>
  80280c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80280f:	48                   	dec    %eax
  802810:	c1 e0 04             	shl    $0x4,%eax
  802813:	05 60 40 80 00       	add    $0x804060,%eax
  802818:	8b 00                	mov    (%eax),%eax
  80281a:	8b 55 c8             	mov    -0x38(%ebp),%edx
  80281d:	89 50 06             	mov    %edx,0x6(%eax)
  802820:	eb 12                	jmp    802834 <alloc_block+0x3a1>
  802822:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802825:	48                   	dec    %eax
  802826:	c1 e0 04             	shl    $0x4,%eax
  802829:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  80282f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802832:	89 02                	mov    %eax,(%edx)
  802834:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802837:	48                   	dec    %eax
  802838:	c1 e0 04             	shl    $0x4,%eax
  80283b:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802841:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802844:	89 02                	mov    %eax,(%edx)
  802846:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802849:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802850:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802853:	48                   	dec    %eax
  802854:	89 c2                	mov    %eax,%edx
  802856:	c1 e2 04             	shl    $0x4,%edx
  802859:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  80285f:	8b 12                	mov    (%edx),%edx
  802861:	42                   	inc    %edx
  802862:	c1 e0 04             	shl    $0x4,%eax
  802865:	05 6c 40 80 00       	add    $0x80406c,%eax
  80286a:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  80286c:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  80286f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802872:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802875:	0f 87 c5 fd ff ff    	ja     802640 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  80287b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80287e:	c1 e0 04             	shl    $0x4,%eax
  802881:	05 60 40 80 00       	add    $0x804060,%eax
  802886:	8b 00                	mov    (%eax),%eax
  802888:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  80288b:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  80288f:	75 14                	jne    8028a5 <alloc_block+0x412>
  802891:	83 ec 04             	sub    $0x4,%esp
  802894:	68 73 39 80 00       	push   $0x803973
  802899:	6a 6e                	push   $0x6e
  80289b:	68 5b 39 80 00       	push   $0x80395b
  8028a0:	e8 84 db ff ff       	call   800429 <_panic>
  8028a5:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8028a8:	8b 40 02             	mov    0x2(%eax),%eax
  8028ab:	85 c0                	test   %eax,%eax
  8028ad:	74 11                	je     8028c0 <alloc_block+0x42d>
  8028af:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8028b2:	8b 40 02             	mov    0x2(%eax),%eax
  8028b5:	8b 55 bc             	mov    -0x44(%ebp),%edx
  8028b8:	8b 52 06             	mov    0x6(%edx),%edx
  8028bb:	89 50 06             	mov    %edx,0x6(%eax)
  8028be:	eb 14                	jmp    8028d4 <alloc_block+0x441>
  8028c0:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8028c3:	8b 40 06             	mov    0x6(%eax),%eax
  8028c6:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8028c9:	c1 e2 04             	shl    $0x4,%edx
  8028cc:	81 c2 64 40 80 00    	add    $0x804064,%edx
  8028d2:	89 02                	mov    %eax,(%edx)
  8028d4:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8028d7:	8b 40 06             	mov    0x6(%eax),%eax
  8028da:	85 c0                	test   %eax,%eax
  8028dc:	74 11                	je     8028ef <alloc_block+0x45c>
  8028de:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8028e1:	8b 40 06             	mov    0x6(%eax),%eax
  8028e4:	8b 55 bc             	mov    -0x44(%ebp),%edx
  8028e7:	8b 52 02             	mov    0x2(%edx),%edx
  8028ea:	89 50 02             	mov    %edx,0x2(%eax)
  8028ed:	eb 14                	jmp    802903 <alloc_block+0x470>
  8028ef:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8028f2:	8b 40 02             	mov    0x2(%eax),%eax
  8028f5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8028f8:	c1 e2 04             	shl    $0x4,%edx
  8028fb:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802901:	89 02                	mov    %eax,(%edx)
  802903:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802906:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80290d:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802910:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802917:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80291a:	c1 e0 04             	shl    $0x4,%eax
  80291d:	05 6c 40 80 00       	add    $0x80406c,%eax
  802922:	8b 00                	mov    (%eax),%eax
  802924:	8d 50 ff             	lea    -0x1(%eax),%edx
  802927:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80292a:	c1 e0 04             	shl    $0x4,%eax
  80292d:	05 6c 40 80 00       	add    $0x80406c,%eax
  802932:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  802934:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802937:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  80293b:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80293e:	83 c0 0a             	add    $0xa,%eax
  802941:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  802944:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  802947:	c9                   	leave  
  802948:	c3                   	ret    

00802949 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  802949:	55                   	push   %ebp
  80294a:	89 e5                	mov    %esp,%ebp
  80294c:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  80294f:	8b 45 08             	mov    0x8(%ebp),%eax
  802952:	83 e8 0a             	sub    $0xa,%eax
  802955:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  802958:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80295b:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  80295e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802961:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802965:	e9 1a 01 00 00       	jmp    802a84 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  80296a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80296d:	83 c0 0a             	add    $0xa,%eax
  802970:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  802973:	ff 75 ec             	pushl  -0x14(%ebp)
  802976:	e8 e8 fa ff ff       	call   802463 <get_block_size>
  80297b:	83 c4 04             	add    $0x4,%esp
  80297e:	33 45 f4             	xor    -0xc(%ebp),%eax
  802981:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  802984:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802987:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  80298a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80298d:	8a 40 01             	mov    0x1(%eax),%al
  802990:	3c 01                	cmp    $0x1,%al
  802992:	0f 85 f9 00 00 00    	jne    802a91 <free_block+0x148>
  802998:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80299b:	8a 10                	mov    (%eax),%dl
  80299d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029a0:	8a 00                	mov    (%eax),%al
  8029a2:	38 c2                	cmp    %al,%dl
  8029a4:	0f 85 e7 00 00 00    	jne    802a91 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  8029aa:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8029ad:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8029b0:	73 06                	jae    8029b8 <free_block+0x6f>
  8029b2:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8029b5:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  8029b8:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8029bc:	75 17                	jne    8029d5 <free_block+0x8c>
  8029be:	83 ec 04             	sub    $0x4,%esp
  8029c1:	68 73 39 80 00       	push   $0x803973
  8029c6:	68 83 00 00 00       	push   $0x83
  8029cb:	68 5b 39 80 00       	push   $0x80395b
  8029d0:	e8 54 da ff ff       	call   800429 <_panic>
  8029d5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029d8:	8b 40 02             	mov    0x2(%eax),%eax
  8029db:	85 c0                	test   %eax,%eax
  8029dd:	74 11                	je     8029f0 <free_block+0xa7>
  8029df:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029e2:	8b 40 02             	mov    0x2(%eax),%eax
  8029e5:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8029e8:	8b 52 06             	mov    0x6(%edx),%edx
  8029eb:	89 50 06             	mov    %edx,0x6(%eax)
  8029ee:	eb 19                	jmp    802a09 <free_block+0xc0>
  8029f0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029f3:	8a 00                	mov    (%eax),%al
  8029f5:	0f b6 d0             	movzbl %al,%edx
  8029f8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029fb:	8b 40 06             	mov    0x6(%eax),%eax
  8029fe:	c1 e2 04             	shl    $0x4,%edx
  802a01:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802a07:	89 02                	mov    %eax,(%edx)
  802a09:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a0c:	8b 40 06             	mov    0x6(%eax),%eax
  802a0f:	85 c0                	test   %eax,%eax
  802a11:	74 11                	je     802a24 <free_block+0xdb>
  802a13:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a16:	8b 40 06             	mov    0x6(%eax),%eax
  802a19:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802a1c:	8b 52 02             	mov    0x2(%edx),%edx
  802a1f:	89 50 02             	mov    %edx,0x2(%eax)
  802a22:	eb 19                	jmp    802a3d <free_block+0xf4>
  802a24:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a27:	8a 00                	mov    (%eax),%al
  802a29:	0f b6 d0             	movzbl %al,%edx
  802a2c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a2f:	8b 40 02             	mov    0x2(%eax),%eax
  802a32:	c1 e2 04             	shl    $0x4,%edx
  802a35:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802a3b:	89 02                	mov    %eax,(%edx)
  802a3d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a40:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802a47:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a4a:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802a51:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a54:	8a 00                	mov    (%eax),%al
  802a56:	0f b6 c0             	movzbl %al,%eax
  802a59:	89 c2                	mov    %eax,%edx
  802a5b:	c1 e2 04             	shl    $0x4,%edx
  802a5e:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802a64:	8b 12                	mov    (%edx),%edx
  802a66:	4a                   	dec    %edx
  802a67:	c1 e0 04             	shl    $0x4,%eax
  802a6a:	05 6c 40 80 00       	add    $0x80406c,%eax
  802a6f:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  802a71:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a74:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  802a77:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a7a:	8a 00                	mov    (%eax),%al
  802a7c:	8d 50 01             	lea    0x1(%eax),%edx
  802a7f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a82:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802a84:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a87:	8a 00                	mov    (%eax),%al
  802a89:	3c 0b                	cmp    $0xb,%al
  802a8b:	0f 86 d9 fe ff ff    	jbe    80296a <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  802a91:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a94:	8a 00                	mov    (%eax),%al
  802a96:	3c 0b                	cmp    $0xb,%al
  802a98:	76 1c                	jbe    802ab6 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802a9a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a9d:	83 c0 0a             	add    $0xa,%eax
  802aa0:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  802aa3:	83 ec 0c             	sub    $0xc,%esp
  802aa6:	ff 75 e0             	pushl  -0x20(%ebp)
  802aa9:	e8 08 ed ff ff       	call   8017b6 <delete_buddy_space>
  802aae:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  802ab1:	e9 af 00 00 00       	jmp    802b65 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  802ab6:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  802aba:	75 17                	jne    802ad3 <free_block+0x18a>
  802abc:	83 ec 04             	sub    $0x4,%esp
  802abf:	68 38 39 80 00       	push   $0x803938
  802ac4:	68 8d 00 00 00       	push   $0x8d
  802ac9:	68 5b 39 80 00       	push   $0x80395b
  802ace:	e8 56 d9 ff ff       	call   800429 <_panic>
  802ad3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ad6:	8a 00                	mov    (%eax),%al
  802ad8:	0f b6 c0             	movzbl %al,%eax
  802adb:	c1 e0 04             	shl    $0x4,%eax
  802ade:	05 60 40 80 00       	add    $0x804060,%eax
  802ae3:	8b 10                	mov    (%eax),%edx
  802ae5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ae8:	89 50 02             	mov    %edx,0x2(%eax)
  802aeb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802aee:	8b 40 02             	mov    0x2(%eax),%eax
  802af1:	85 c0                	test   %eax,%eax
  802af3:	74 1a                	je     802b0f <free_block+0x1c6>
  802af5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802af8:	8a 00                	mov    (%eax),%al
  802afa:	0f b6 c0             	movzbl %al,%eax
  802afd:	c1 e0 04             	shl    $0x4,%eax
  802b00:	05 60 40 80 00       	add    $0x804060,%eax
  802b05:	8b 00                	mov    (%eax),%eax
  802b07:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802b0a:	89 50 06             	mov    %edx,0x6(%eax)
  802b0d:	eb 16                	jmp    802b25 <free_block+0x1dc>
  802b0f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b12:	8a 00                	mov    (%eax),%al
  802b14:	0f b6 c0             	movzbl %al,%eax
  802b17:	c1 e0 04             	shl    $0x4,%eax
  802b1a:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802b20:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b23:	89 02                	mov    %eax,(%edx)
  802b25:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b28:	8a 00                	mov    (%eax),%al
  802b2a:	0f b6 c0             	movzbl %al,%eax
  802b2d:	c1 e0 04             	shl    $0x4,%eax
  802b30:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802b36:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b39:	89 02                	mov    %eax,(%edx)
  802b3b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b3e:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802b45:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b48:	8a 00                	mov    (%eax),%al
  802b4a:	0f b6 c0             	movzbl %al,%eax
  802b4d:	89 c2                	mov    %eax,%edx
  802b4f:	c1 e2 04             	shl    $0x4,%edx
  802b52:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802b58:	8b 12                	mov    (%edx),%edx
  802b5a:	42                   	inc    %edx
  802b5b:	c1 e0 04             	shl    $0x4,%eax
  802b5e:	05 6c 40 80 00       	add    $0x80406c,%eax
  802b63:	89 10                	mov    %edx,(%eax)
}
  802b65:	90                   	nop
  802b66:	c9                   	leave  
  802b67:	c3                   	ret    

00802b68 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  802b68:	55                   	push   %ebp
  802b69:	89 e5                	mov    %esp,%ebp
  802b6b:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if(va==NULL) return alloc_block(newSize);
  802b6e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802b72:	75 13                	jne    802b87 <realloc_block+0x1f>
  802b74:	83 ec 0c             	sub    $0xc,%esp
  802b77:	ff 75 0c             	pushl  0xc(%ebp)
  802b7a:	e8 14 f9 ff ff       	call   802493 <alloc_block>
  802b7f:	83 c4 10             	add    $0x10,%esp
  802b82:	e9 a7 03 00 00       	jmp    802f2e <realloc_block+0x3c6>
	if(newSize==0){
  802b87:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802b8b:	75 18                	jne    802ba5 <realloc_block+0x3d>
		free_block(va);
  802b8d:	83 ec 0c             	sub    $0xc,%esp
  802b90:	ff 75 08             	pushl  0x8(%ebp)
  802b93:	e8 b1 fd ff ff       	call   802949 <free_block>
  802b98:	83 c4 10             	add    $0x10,%esp
		return NULL;
  802b9b:	b8 00 00 00 00       	mov    $0x0,%eax
  802ba0:	e9 89 03 00 00       	jmp    802f2e <realloc_block+0x3c6>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
  802ba5:	8b 45 08             	mov    0x8(%ebp),%eax
  802ba8:	83 e8 0a             	sub    $0xa,%eax
  802bab:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
  802bae:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802bb1:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 real_size= newSize+META_DATA_SIZE;
  802bb4:	8b 45 0c             	mov    0xc(%ebp),%eax
  802bb7:	83 c0 0a             	add    $0xa,%eax
  802bba:	89 45 dc             	mov    %eax,-0x24(%ebp)
	int needed_level=-1;
  802bbd:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  802bc4:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802bcb:	eb 1e                	jmp    802beb <realloc_block+0x83>
		if(BLOCK_SIZE(i)>=real_size){
  802bcd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802bd0:	ba 01 00 00 00       	mov    $0x1,%edx
  802bd5:	88 c1                	mov    %al,%cl
  802bd7:	d3 e2                	shl    %cl,%edx
  802bd9:	89 d0                	mov    %edx,%eax
  802bdb:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  802bde:	72 08                	jb     802be8 <realloc_block+0x80>
			needed_level=i;
  802be0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802be3:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802be6:	eb 09                	jmp    802bf1 <realloc_block+0x89>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
	uint32 real_size= newSize+META_DATA_SIZE;
	int needed_level=-1;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  802be8:	ff 45 f0             	incl   -0x10(%ebp)
  802beb:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802bef:	7e dc                	jle    802bcd <realloc_block+0x65>
		if(BLOCK_SIZE(i)>=real_size){
			needed_level=i;
			break;
		}
	}
	if(needed_level==-1) return NULL;
  802bf1:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  802bf5:	75 0a                	jne    802c01 <realloc_block+0x99>
  802bf7:	b8 00 00 00 00       	mov    $0x0,%eax
  802bfc:	e9 2d 03 00 00       	jmp    802f2e <realloc_block+0x3c6>
	if(needed_level<=cur->level){
  802c01:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802c04:	8a 00                	mov    (%eax),%al
  802c06:	0f b6 c0             	movzbl %al,%eax
  802c09:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802c0c:	0f 8c 0b 01 00 00    	jl     802d1d <realloc_block+0x1b5>
		while(cur->level>needed_level){
  802c12:	e9 ed 00 00 00       	jmp    802d04 <realloc_block+0x19c>
			uint32 baddress= (address^BLOCK_SIZE((cur->level-1)));
  802c17:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802c1a:	8a 00                	mov    (%eax),%al
  802c1c:	0f b6 c0             	movzbl %al,%eax
  802c1f:	48                   	dec    %eax
  802c20:	ba 01 00 00 00       	mov    $0x1,%edx
  802c25:	88 c1                	mov    %al,%cl
  802c27:	d3 e2                	shl    %cl,%edx
  802c29:	89 d0                	mov    %edx,%eax
  802c2b:	33 45 e4             	xor    -0x1c(%ebp),%eax
  802c2e:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)baddress;
  802c31:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802c34:	89 45 d4             	mov    %eax,-0x2c(%ebp)
			cur->level--;
  802c37:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802c3a:	8a 00                	mov    (%eax),%al
  802c3c:	8d 50 ff             	lea    -0x1(%eax),%edx
  802c3f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802c42:	88 10                	mov    %dl,(%eax)
			buddy->level=cur->level;
  802c44:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802c47:	8a 10                	mov    (%eax),%dl
  802c49:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c4c:	88 10                	mov    %dl,(%eax)
			buddy->is_free=1;
  802c4e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c51:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
  802c55:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802c59:	75 17                	jne    802c72 <realloc_block+0x10a>
  802c5b:	83 ec 04             	sub    $0x4,%esp
  802c5e:	68 38 39 80 00       	push   $0x803938
  802c63:	68 b4 00 00 00       	push   $0xb4
  802c68:	68 5b 39 80 00       	push   $0x80395b
  802c6d:	e8 b7 d7 ff ff       	call   800429 <_panic>
  802c72:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c75:	8a 00                	mov    (%eax),%al
  802c77:	0f b6 c0             	movzbl %al,%eax
  802c7a:	c1 e0 04             	shl    $0x4,%eax
  802c7d:	05 60 40 80 00       	add    $0x804060,%eax
  802c82:	8b 10                	mov    (%eax),%edx
  802c84:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c87:	89 50 02             	mov    %edx,0x2(%eax)
  802c8a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c8d:	8b 40 02             	mov    0x2(%eax),%eax
  802c90:	85 c0                	test   %eax,%eax
  802c92:	74 1a                	je     802cae <realloc_block+0x146>
  802c94:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c97:	8a 00                	mov    (%eax),%al
  802c99:	0f b6 c0             	movzbl %al,%eax
  802c9c:	c1 e0 04             	shl    $0x4,%eax
  802c9f:	05 60 40 80 00       	add    $0x804060,%eax
  802ca4:	8b 00                	mov    (%eax),%eax
  802ca6:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802ca9:	89 50 06             	mov    %edx,0x6(%eax)
  802cac:	eb 16                	jmp    802cc4 <realloc_block+0x15c>
  802cae:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802cb1:	8a 00                	mov    (%eax),%al
  802cb3:	0f b6 c0             	movzbl %al,%eax
  802cb6:	c1 e0 04             	shl    $0x4,%eax
  802cb9:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802cbf:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802cc2:	89 02                	mov    %eax,(%edx)
  802cc4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802cc7:	8a 00                	mov    (%eax),%al
  802cc9:	0f b6 c0             	movzbl %al,%eax
  802ccc:	c1 e0 04             	shl    $0x4,%eax
  802ccf:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802cd5:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802cd8:	89 02                	mov    %eax,(%edx)
  802cda:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802cdd:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802ce4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ce7:	8a 00                	mov    (%eax),%al
  802ce9:	0f b6 c0             	movzbl %al,%eax
  802cec:	89 c2                	mov    %eax,%edx
  802cee:	c1 e2 04             	shl    $0x4,%edx
  802cf1:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802cf7:	8b 12                	mov    (%edx),%edx
  802cf9:	42                   	inc    %edx
  802cfa:	c1 e0 04             	shl    $0x4,%eax
  802cfd:	05 6c 40 80 00       	add    $0x80406c,%eax
  802d02:	89 10                	mov    %edx,(%eax)
			break;
		}
	}
	if(needed_level==-1) return NULL;
	if(needed_level<=cur->level){
		while(cur->level>needed_level){
  802d04:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802d07:	8a 00                	mov    (%eax),%al
  802d09:	0f b6 c0             	movzbl %al,%eax
  802d0c:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802d0f:	0f 8f 02 ff ff ff    	jg     802c17 <realloc_block+0xaf>
			cur->level--;
			buddy->level=cur->level;
			buddy->is_free=1;
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
		}
		return va;
  802d15:	8b 45 08             	mov    0x8(%ebp),%eax
  802d18:	e9 11 02 00 00       	jmp    802f2e <realloc_block+0x3c6>
	}
	uint32 check_address=address;
  802d1d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d20:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int check_level=cur->level;
  802d23:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802d26:	8a 00                	mov    (%eax),%al
  802d28:	0f b6 c0             	movzbl %al,%eax
  802d2b:	89 45 e8             	mov    %eax,-0x18(%ebp)
	while(check_level<needed_level){
  802d2e:	eb 42                	jmp    802d72 <realloc_block+0x20a>
		uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  802d30:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802d33:	ba 01 00 00 00       	mov    $0x1,%edx
  802d38:	88 c1                	mov    %al,%cl
  802d3a:	d3 e2                	shl    %cl,%edx
  802d3c:	89 d0                	mov    %edx,%eax
  802d3e:	33 45 ec             	xor    -0x14(%ebp),%eax
  802d41:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  802d44:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802d47:	89 45 cc             	mov    %eax,-0x34(%ebp)
		if(buddy->is_free==1 && buddy->level==check_level){
  802d4a:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802d4d:	8a 40 01             	mov    0x1(%eax),%al
  802d50:	3c 01                	cmp    $0x1,%al
  802d52:	75 26                	jne    802d7a <realloc_block+0x212>
  802d54:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802d57:	8a 00                	mov    (%eax),%al
  802d59:	0f b6 c0             	movzbl %al,%eax
  802d5c:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  802d5f:	75 19                	jne    802d7a <realloc_block+0x212>
			if(buddy_address<check_address) check_address=buddy_address;
  802d61:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802d64:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802d67:	73 06                	jae    802d6f <realloc_block+0x207>
  802d69:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802d6c:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  802d6f:	ff 45 e8             	incl   -0x18(%ebp)
		}
		return va;
	}
	uint32 check_address=address;
	int check_level=cur->level;
	while(check_level<needed_level){
  802d72:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802d75:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802d78:	7c b6                	jl     802d30 <realloc_block+0x1c8>
			check_level++;
		}
		else break;

	}
	if(check_level==needed_level){
  802d7a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802d7d:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802d80:	0f 85 56 01 00 00    	jne    802edc <realloc_block+0x374>
		check_address=address;
  802d86:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d89:	89 45 ec             	mov    %eax,-0x14(%ebp)
		check_level=cur->level;
  802d8c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802d8f:	8a 00                	mov    (%eax),%al
  802d91:	0f b6 c0             	movzbl %al,%eax
  802d94:	89 45 e8             	mov    %eax,-0x18(%ebp)
		while(check_level<needed_level){
  802d97:	e9 e4 00 00 00       	jmp    802e80 <realloc_block+0x318>
			uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  802d9c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802d9f:	ba 01 00 00 00       	mov    $0x1,%edx
  802da4:	88 c1                	mov    %al,%cl
  802da6:	d3 e2                	shl    %cl,%edx
  802da8:	89 d0                	mov    %edx,%eax
  802daa:	33 45 ec             	xor    -0x14(%ebp),%eax
  802dad:	89 45 c8             	mov    %eax,-0x38(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  802db0:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802db3:	89 45 c4             	mov    %eax,-0x3c(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  802db6:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  802dba:	75 17                	jne    802dd3 <realloc_block+0x26b>
  802dbc:	83 ec 04             	sub    $0x4,%esp
  802dbf:	68 73 39 80 00       	push   $0x803973
  802dc4:	68 ca 00 00 00       	push   $0xca
  802dc9:	68 5b 39 80 00       	push   $0x80395b
  802dce:	e8 56 d6 ff ff       	call   800429 <_panic>
  802dd3:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802dd6:	8b 40 02             	mov    0x2(%eax),%eax
  802dd9:	85 c0                	test   %eax,%eax
  802ddb:	74 11                	je     802dee <realloc_block+0x286>
  802ddd:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802de0:	8b 40 02             	mov    0x2(%eax),%eax
  802de3:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802de6:	8b 52 06             	mov    0x6(%edx),%edx
  802de9:	89 50 06             	mov    %edx,0x6(%eax)
  802dec:	eb 19                	jmp    802e07 <realloc_block+0x29f>
  802dee:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802df1:	8a 00                	mov    (%eax),%al
  802df3:	0f b6 d0             	movzbl %al,%edx
  802df6:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802df9:	8b 40 06             	mov    0x6(%eax),%eax
  802dfc:	c1 e2 04             	shl    $0x4,%edx
  802dff:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802e05:	89 02                	mov    %eax,(%edx)
  802e07:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802e0a:	8b 40 06             	mov    0x6(%eax),%eax
  802e0d:	85 c0                	test   %eax,%eax
  802e0f:	74 11                	je     802e22 <realloc_block+0x2ba>
  802e11:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802e14:	8b 40 06             	mov    0x6(%eax),%eax
  802e17:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802e1a:	8b 52 02             	mov    0x2(%edx),%edx
  802e1d:	89 50 02             	mov    %edx,0x2(%eax)
  802e20:	eb 19                	jmp    802e3b <realloc_block+0x2d3>
  802e22:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802e25:	8a 00                	mov    (%eax),%al
  802e27:	0f b6 d0             	movzbl %al,%edx
  802e2a:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802e2d:	8b 40 02             	mov    0x2(%eax),%eax
  802e30:	c1 e2 04             	shl    $0x4,%edx
  802e33:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802e39:	89 02                	mov    %eax,(%edx)
  802e3b:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802e3e:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802e45:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802e48:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802e4f:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802e52:	8a 00                	mov    (%eax),%al
  802e54:	0f b6 c0             	movzbl %al,%eax
  802e57:	89 c2                	mov    %eax,%edx
  802e59:	c1 e2 04             	shl    $0x4,%edx
  802e5c:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802e62:	8b 12                	mov    (%edx),%edx
  802e64:	4a                   	dec    %edx
  802e65:	c1 e0 04             	shl    $0x4,%eax
  802e68:	05 6c 40 80 00       	add    $0x80406c,%eax
  802e6d:	89 10                	mov    %edx,(%eax)
			if(buddy_address<check_address) check_address=buddy_address;
  802e6f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e72:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802e75:	73 06                	jae    802e7d <realloc_block+0x315>
  802e77:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e7a:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  802e7d:	ff 45 e8             	incl   -0x18(%ebp)

	}
	if(check_level==needed_level){
		check_address=address;
		check_level=cur->level;
		while(check_level<needed_level){
  802e80:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802e83:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802e86:	0f 8c 10 ff ff ff    	jl     802d9c <realloc_block+0x234>
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
			if(buddy_address<check_address) check_address=buddy_address;
			check_level++;
		}
		void *ret_address= (void *)(check_address+META_DATA_SIZE);
  802e8c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e8f:	83 c0 0a             	add    $0xa,%eax
  802e92:	89 45 c0             	mov    %eax,-0x40(%ebp)
		if(va!=ret_address) memmove(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  802e95:	8b 45 08             	mov    0x8(%ebp),%eax
  802e98:	3b 45 c0             	cmp    -0x40(%ebp),%eax
  802e9b:	74 23                	je     802ec0 <realloc_block+0x358>
  802e9d:	83 ec 0c             	sub    $0xc,%esp
  802ea0:	ff 75 08             	pushl  0x8(%ebp)
  802ea3:	e8 bb f5 ff ff       	call   802463 <get_block_size>
  802ea8:	83 c4 10             	add    $0x10,%esp
  802eab:	83 e8 0a             	sub    $0xa,%eax
  802eae:	83 ec 04             	sub    $0x4,%esp
  802eb1:	50                   	push   %eax
  802eb2:	ff 75 08             	pushl  0x8(%ebp)
  802eb5:	ff 75 c0             	pushl  -0x40(%ebp)
  802eb8:	e8 1c e2 ff ff       	call   8010d9 <memmove>
  802ebd:	83 c4 10             	add    $0x10,%esp
		struct BlockMetaData *final = (struct BlockMetaData *) check_address;
  802ec0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ec3:	89 45 bc             	mov    %eax,-0x44(%ebp)
		final->level=needed_level;
  802ec6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ec9:	88 c2                	mov    %al,%dl
  802ecb:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802ece:	88 10                	mov    %dl,(%eax)
		final->is_free=0;
  802ed0:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802ed3:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		return ret_address;
  802ed7:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802eda:	eb 52                	jmp    802f2e <realloc_block+0x3c6>
	}
	void *ret_address=alloc_block(newSize);
  802edc:	83 ec 0c             	sub    $0xc,%esp
  802edf:	ff 75 0c             	pushl  0xc(%ebp)
  802ee2:	e8 ac f5 ff ff       	call   802493 <alloc_block>
  802ee7:	83 c4 10             	add    $0x10,%esp
  802eea:	89 45 b8             	mov    %eax,-0x48(%ebp)
	if(ret_address!=NULL){
  802eed:	83 7d b8 00          	cmpl   $0x0,-0x48(%ebp)
  802ef1:	74 36                	je     802f29 <realloc_block+0x3c1>
		memcpy(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  802ef3:	83 ec 0c             	sub    $0xc,%esp
  802ef6:	ff 75 08             	pushl  0x8(%ebp)
  802ef9:	e8 65 f5 ff ff       	call   802463 <get_block_size>
  802efe:	83 c4 10             	add    $0x10,%esp
  802f01:	83 e8 0a             	sub    $0xa,%eax
  802f04:	83 ec 04             	sub    $0x4,%esp
  802f07:	50                   	push   %eax
  802f08:	ff 75 08             	pushl  0x8(%ebp)
  802f0b:	ff 75 b8             	pushl  -0x48(%ebp)
  802f0e:	e8 4e e1 ff ff       	call   801061 <memcpy>
  802f13:	83 c4 10             	add    $0x10,%esp
		free_block(va);
  802f16:	83 ec 0c             	sub    $0xc,%esp
  802f19:	ff 75 08             	pushl  0x8(%ebp)
  802f1c:	e8 28 fa ff ff       	call   802949 <free_block>
  802f21:	83 c4 10             	add    $0x10,%esp
		return ret_address;
  802f24:	8b 45 b8             	mov    -0x48(%ebp),%eax
  802f27:	eb 05                	jmp    802f2e <realloc_block+0x3c6>
	}
	return NULL;
  802f29:	b8 00 00 00 00       	mov    $0x0,%eax

}
  802f2e:	c9                   	leave  
  802f2f:	c3                   	ret    

00802f30 <__udivdi3>:
  802f30:	55                   	push   %ebp
  802f31:	57                   	push   %edi
  802f32:	56                   	push   %esi
  802f33:	53                   	push   %ebx
  802f34:	83 ec 1c             	sub    $0x1c,%esp
  802f37:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  802f3b:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  802f3f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802f43:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  802f47:	89 ca                	mov    %ecx,%edx
  802f49:	89 f8                	mov    %edi,%eax
  802f4b:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  802f4f:	85 f6                	test   %esi,%esi
  802f51:	75 2d                	jne    802f80 <__udivdi3+0x50>
  802f53:	39 cf                	cmp    %ecx,%edi
  802f55:	77 65                	ja     802fbc <__udivdi3+0x8c>
  802f57:	89 fd                	mov    %edi,%ebp
  802f59:	85 ff                	test   %edi,%edi
  802f5b:	75 0b                	jne    802f68 <__udivdi3+0x38>
  802f5d:	b8 01 00 00 00       	mov    $0x1,%eax
  802f62:	31 d2                	xor    %edx,%edx
  802f64:	f7 f7                	div    %edi
  802f66:	89 c5                	mov    %eax,%ebp
  802f68:	31 d2                	xor    %edx,%edx
  802f6a:	89 c8                	mov    %ecx,%eax
  802f6c:	f7 f5                	div    %ebp
  802f6e:	89 c1                	mov    %eax,%ecx
  802f70:	89 d8                	mov    %ebx,%eax
  802f72:	f7 f5                	div    %ebp
  802f74:	89 cf                	mov    %ecx,%edi
  802f76:	89 fa                	mov    %edi,%edx
  802f78:	83 c4 1c             	add    $0x1c,%esp
  802f7b:	5b                   	pop    %ebx
  802f7c:	5e                   	pop    %esi
  802f7d:	5f                   	pop    %edi
  802f7e:	5d                   	pop    %ebp
  802f7f:	c3                   	ret    
  802f80:	39 ce                	cmp    %ecx,%esi
  802f82:	77 28                	ja     802fac <__udivdi3+0x7c>
  802f84:	0f bd fe             	bsr    %esi,%edi
  802f87:	83 f7 1f             	xor    $0x1f,%edi
  802f8a:	75 40                	jne    802fcc <__udivdi3+0x9c>
  802f8c:	39 ce                	cmp    %ecx,%esi
  802f8e:	72 0a                	jb     802f9a <__udivdi3+0x6a>
  802f90:	3b 44 24 08          	cmp    0x8(%esp),%eax
  802f94:	0f 87 9e 00 00 00    	ja     803038 <__udivdi3+0x108>
  802f9a:	b8 01 00 00 00       	mov    $0x1,%eax
  802f9f:	89 fa                	mov    %edi,%edx
  802fa1:	83 c4 1c             	add    $0x1c,%esp
  802fa4:	5b                   	pop    %ebx
  802fa5:	5e                   	pop    %esi
  802fa6:	5f                   	pop    %edi
  802fa7:	5d                   	pop    %ebp
  802fa8:	c3                   	ret    
  802fa9:	8d 76 00             	lea    0x0(%esi),%esi
  802fac:	31 ff                	xor    %edi,%edi
  802fae:	31 c0                	xor    %eax,%eax
  802fb0:	89 fa                	mov    %edi,%edx
  802fb2:	83 c4 1c             	add    $0x1c,%esp
  802fb5:	5b                   	pop    %ebx
  802fb6:	5e                   	pop    %esi
  802fb7:	5f                   	pop    %edi
  802fb8:	5d                   	pop    %ebp
  802fb9:	c3                   	ret    
  802fba:	66 90                	xchg   %ax,%ax
  802fbc:	89 d8                	mov    %ebx,%eax
  802fbe:	f7 f7                	div    %edi
  802fc0:	31 ff                	xor    %edi,%edi
  802fc2:	89 fa                	mov    %edi,%edx
  802fc4:	83 c4 1c             	add    $0x1c,%esp
  802fc7:	5b                   	pop    %ebx
  802fc8:	5e                   	pop    %esi
  802fc9:	5f                   	pop    %edi
  802fca:	5d                   	pop    %ebp
  802fcb:	c3                   	ret    
  802fcc:	bd 20 00 00 00       	mov    $0x20,%ebp
  802fd1:	89 eb                	mov    %ebp,%ebx
  802fd3:	29 fb                	sub    %edi,%ebx
  802fd5:	89 f9                	mov    %edi,%ecx
  802fd7:	d3 e6                	shl    %cl,%esi
  802fd9:	89 c5                	mov    %eax,%ebp
  802fdb:	88 d9                	mov    %bl,%cl
  802fdd:	d3 ed                	shr    %cl,%ebp
  802fdf:	89 e9                	mov    %ebp,%ecx
  802fe1:	09 f1                	or     %esi,%ecx
  802fe3:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  802fe7:	89 f9                	mov    %edi,%ecx
  802fe9:	d3 e0                	shl    %cl,%eax
  802feb:	89 c5                	mov    %eax,%ebp
  802fed:	89 d6                	mov    %edx,%esi
  802fef:	88 d9                	mov    %bl,%cl
  802ff1:	d3 ee                	shr    %cl,%esi
  802ff3:	89 f9                	mov    %edi,%ecx
  802ff5:	d3 e2                	shl    %cl,%edx
  802ff7:	8b 44 24 08          	mov    0x8(%esp),%eax
  802ffb:	88 d9                	mov    %bl,%cl
  802ffd:	d3 e8                	shr    %cl,%eax
  802fff:	09 c2                	or     %eax,%edx
  803001:	89 d0                	mov    %edx,%eax
  803003:	89 f2                	mov    %esi,%edx
  803005:	f7 74 24 0c          	divl   0xc(%esp)
  803009:	89 d6                	mov    %edx,%esi
  80300b:	89 c3                	mov    %eax,%ebx
  80300d:	f7 e5                	mul    %ebp
  80300f:	39 d6                	cmp    %edx,%esi
  803011:	72 19                	jb     80302c <__udivdi3+0xfc>
  803013:	74 0b                	je     803020 <__udivdi3+0xf0>
  803015:	89 d8                	mov    %ebx,%eax
  803017:	31 ff                	xor    %edi,%edi
  803019:	e9 58 ff ff ff       	jmp    802f76 <__udivdi3+0x46>
  80301e:	66 90                	xchg   %ax,%ax
  803020:	8b 54 24 08          	mov    0x8(%esp),%edx
  803024:	89 f9                	mov    %edi,%ecx
  803026:	d3 e2                	shl    %cl,%edx
  803028:	39 c2                	cmp    %eax,%edx
  80302a:	73 e9                	jae    803015 <__udivdi3+0xe5>
  80302c:	8d 43 ff             	lea    -0x1(%ebx),%eax
  80302f:	31 ff                	xor    %edi,%edi
  803031:	e9 40 ff ff ff       	jmp    802f76 <__udivdi3+0x46>
  803036:	66 90                	xchg   %ax,%ax
  803038:	31 c0                	xor    %eax,%eax
  80303a:	e9 37 ff ff ff       	jmp    802f76 <__udivdi3+0x46>
  80303f:	90                   	nop

00803040 <__umoddi3>:
  803040:	55                   	push   %ebp
  803041:	57                   	push   %edi
  803042:	56                   	push   %esi
  803043:	53                   	push   %ebx
  803044:	83 ec 1c             	sub    $0x1c,%esp
  803047:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  80304b:	8b 74 24 34          	mov    0x34(%esp),%esi
  80304f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  803053:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  803057:	89 44 24 0c          	mov    %eax,0xc(%esp)
  80305b:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  80305f:	89 f3                	mov    %esi,%ebx
  803061:	89 fa                	mov    %edi,%edx
  803063:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  803067:	89 34 24             	mov    %esi,(%esp)
  80306a:	85 c0                	test   %eax,%eax
  80306c:	75 1a                	jne    803088 <__umoddi3+0x48>
  80306e:	39 f7                	cmp    %esi,%edi
  803070:	0f 86 a2 00 00 00    	jbe    803118 <__umoddi3+0xd8>
  803076:	89 c8                	mov    %ecx,%eax
  803078:	89 f2                	mov    %esi,%edx
  80307a:	f7 f7                	div    %edi
  80307c:	89 d0                	mov    %edx,%eax
  80307e:	31 d2                	xor    %edx,%edx
  803080:	83 c4 1c             	add    $0x1c,%esp
  803083:	5b                   	pop    %ebx
  803084:	5e                   	pop    %esi
  803085:	5f                   	pop    %edi
  803086:	5d                   	pop    %ebp
  803087:	c3                   	ret    
  803088:	39 f0                	cmp    %esi,%eax
  80308a:	0f 87 ac 00 00 00    	ja     80313c <__umoddi3+0xfc>
  803090:	0f bd e8             	bsr    %eax,%ebp
  803093:	83 f5 1f             	xor    $0x1f,%ebp
  803096:	0f 84 ac 00 00 00    	je     803148 <__umoddi3+0x108>
  80309c:	bf 20 00 00 00       	mov    $0x20,%edi
  8030a1:	29 ef                	sub    %ebp,%edi
  8030a3:	89 fe                	mov    %edi,%esi
  8030a5:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  8030a9:	89 e9                	mov    %ebp,%ecx
  8030ab:	d3 e0                	shl    %cl,%eax
  8030ad:	89 d7                	mov    %edx,%edi
  8030af:	89 f1                	mov    %esi,%ecx
  8030b1:	d3 ef                	shr    %cl,%edi
  8030b3:	09 c7                	or     %eax,%edi
  8030b5:	89 e9                	mov    %ebp,%ecx
  8030b7:	d3 e2                	shl    %cl,%edx
  8030b9:	89 14 24             	mov    %edx,(%esp)
  8030bc:	89 d8                	mov    %ebx,%eax
  8030be:	d3 e0                	shl    %cl,%eax
  8030c0:	89 c2                	mov    %eax,%edx
  8030c2:	8b 44 24 08          	mov    0x8(%esp),%eax
  8030c6:	d3 e0                	shl    %cl,%eax
  8030c8:	89 44 24 04          	mov    %eax,0x4(%esp)
  8030cc:	8b 44 24 08          	mov    0x8(%esp),%eax
  8030d0:	89 f1                	mov    %esi,%ecx
  8030d2:	d3 e8                	shr    %cl,%eax
  8030d4:	09 d0                	or     %edx,%eax
  8030d6:	d3 eb                	shr    %cl,%ebx
  8030d8:	89 da                	mov    %ebx,%edx
  8030da:	f7 f7                	div    %edi
  8030dc:	89 d3                	mov    %edx,%ebx
  8030de:	f7 24 24             	mull   (%esp)
  8030e1:	89 c6                	mov    %eax,%esi
  8030e3:	89 d1                	mov    %edx,%ecx
  8030e5:	39 d3                	cmp    %edx,%ebx
  8030e7:	0f 82 87 00 00 00    	jb     803174 <__umoddi3+0x134>
  8030ed:	0f 84 91 00 00 00    	je     803184 <__umoddi3+0x144>
  8030f3:	8b 54 24 04          	mov    0x4(%esp),%edx
  8030f7:	29 f2                	sub    %esi,%edx
  8030f9:	19 cb                	sbb    %ecx,%ebx
  8030fb:	89 d8                	mov    %ebx,%eax
  8030fd:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  803101:	d3 e0                	shl    %cl,%eax
  803103:	89 e9                	mov    %ebp,%ecx
  803105:	d3 ea                	shr    %cl,%edx
  803107:	09 d0                	or     %edx,%eax
  803109:	89 e9                	mov    %ebp,%ecx
  80310b:	d3 eb                	shr    %cl,%ebx
  80310d:	89 da                	mov    %ebx,%edx
  80310f:	83 c4 1c             	add    $0x1c,%esp
  803112:	5b                   	pop    %ebx
  803113:	5e                   	pop    %esi
  803114:	5f                   	pop    %edi
  803115:	5d                   	pop    %ebp
  803116:	c3                   	ret    
  803117:	90                   	nop
  803118:	89 fd                	mov    %edi,%ebp
  80311a:	85 ff                	test   %edi,%edi
  80311c:	75 0b                	jne    803129 <__umoddi3+0xe9>
  80311e:	b8 01 00 00 00       	mov    $0x1,%eax
  803123:	31 d2                	xor    %edx,%edx
  803125:	f7 f7                	div    %edi
  803127:	89 c5                	mov    %eax,%ebp
  803129:	89 f0                	mov    %esi,%eax
  80312b:	31 d2                	xor    %edx,%edx
  80312d:	f7 f5                	div    %ebp
  80312f:	89 c8                	mov    %ecx,%eax
  803131:	f7 f5                	div    %ebp
  803133:	89 d0                	mov    %edx,%eax
  803135:	e9 44 ff ff ff       	jmp    80307e <__umoddi3+0x3e>
  80313a:	66 90                	xchg   %ax,%ax
  80313c:	89 c8                	mov    %ecx,%eax
  80313e:	89 f2                	mov    %esi,%edx
  803140:	83 c4 1c             	add    $0x1c,%esp
  803143:	5b                   	pop    %ebx
  803144:	5e                   	pop    %esi
  803145:	5f                   	pop    %edi
  803146:	5d                   	pop    %ebp
  803147:	c3                   	ret    
  803148:	3b 04 24             	cmp    (%esp),%eax
  80314b:	72 06                	jb     803153 <__umoddi3+0x113>
  80314d:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  803151:	77 0f                	ja     803162 <__umoddi3+0x122>
  803153:	89 f2                	mov    %esi,%edx
  803155:	29 f9                	sub    %edi,%ecx
  803157:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  80315b:	89 14 24             	mov    %edx,(%esp)
  80315e:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  803162:	8b 44 24 04          	mov    0x4(%esp),%eax
  803166:	8b 14 24             	mov    (%esp),%edx
  803169:	83 c4 1c             	add    $0x1c,%esp
  80316c:	5b                   	pop    %ebx
  80316d:	5e                   	pop    %esi
  80316e:	5f                   	pop    %edi
  80316f:	5d                   	pop    %ebp
  803170:	c3                   	ret    
  803171:	8d 76 00             	lea    0x0(%esi),%esi
  803174:	2b 04 24             	sub    (%esp),%eax
  803177:	19 fa                	sbb    %edi,%edx
  803179:	89 d1                	mov    %edx,%ecx
  80317b:	89 c6                	mov    %eax,%esi
  80317d:	e9 71 ff ff ff       	jmp    8030f3 <__umoddi3+0xb3>
  803182:	66 90                	xchg   %ax,%ax
  803184:	39 44 24 04          	cmp    %eax,0x4(%esp)
  803188:	72 ea                	jb     803174 <__umoddi3+0x134>
  80318a:	89 d9                	mov    %ebx,%ecx
  80318c:	e9 62 ff ff ff       	jmp    8030f3 <__umoddi3+0xb3>
