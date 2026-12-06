
obj/user/sc_fib_loop:     file format elf32-i386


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
  800031:	e8 38 01 00 00       	call   80016e <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:

int64 fibonacci(int n, int64 *memo);

void
_main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	81 ec 18 01 00 00    	sub    $0x118,%esp
	int index=0;
  800041:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	char buff1[256];
//	atomic_readline("Please enter Fibonacci index:", buff1);
//	index = strtol(buff1, NULL, 10);

	index = 200;
  800048:	c7 45 f4 c8 00 00 00 	movl   $0xc8,-0xc(%ebp)

	int64 *memo = malloc((index+1) * sizeof(int64));
  80004f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800052:	40                   	inc    %eax
  800053:	c1 e0 03             	shl    $0x3,%eax
  800056:	83 ec 0c             	sub    $0xc,%esp
  800059:	50                   	push   %eax
  80005a:	e8 4c 17 00 00       	call   8017ab <malloc>
  80005f:	83 c4 10             	add    $0x10,%esp
  800062:	89 45 f0             	mov    %eax,-0x10(%ebp)

	int64 res = fibonacci(index, memo) ;
  800065:	83 ec 08             	sub    $0x8,%esp
  800068:	ff 75 f0             	pushl  -0x10(%ebp)
  80006b:	ff 75 f4             	pushl  -0xc(%ebp)
  80006e:	e8 55 00 00 00       	call   8000c8 <fibonacci>
  800073:	83 c4 10             	add    $0x10,%esp
  800076:	89 45 e8             	mov    %eax,-0x18(%ebp)
  800079:	89 55 ec             	mov    %edx,-0x14(%ebp)

	if (uheapPageAllocBreak > USER_HEAP_START + DYN_ALLOC_MAX_SIZE + PAGE_SIZE)
  80007c:	a1 4c 40 80 00       	mov    0x80404c,%eax
  800081:	3d 00 10 00 80       	cmp    $0x80001000,%eax
  800086:	76 14                	jbe    80009c <_main+0x64>
		panic("page alloc is invoked!!");
  800088:	83 ec 04             	sub    $0x4,%esp
  80008b:	68 c0 30 80 00       	push   $0x8030c0
  800090:	6a 16                	push   $0x16
  800092:	68 d8 30 80 00       	push   $0x8030d8
  800097:	e8 4f 03 00 00       	call   8003eb <_panic>

	free(memo);
  80009c:	83 ec 0c             	sub    $0xc,%esp
  80009f:	ff 75 f0             	pushl  -0x10(%ebp)
  8000a2:	e8 4e 19 00 00       	call   8019f5 <free>
  8000a7:	83 c4 10             	add    $0x10,%esp

	atomic_cprintf("Fibonacci #%d = %lld\n",index, res);
  8000aa:	ff 75 ec             	pushl  -0x14(%ebp)
  8000ad:	ff 75 e8             	pushl  -0x18(%ebp)
  8000b0:	ff 75 f4             	pushl  -0xc(%ebp)
  8000b3:	68 eb 30 80 00       	push   $0x8030eb
  8000b8:	e8 6e 06 00 00       	call   80072b <atomic_cprintf>
  8000bd:	83 c4 10             	add    $0x10,%esp
	//To indicate that it's completed successfully
	inctst();
  8000c0:	e8 a5 20 00 00       	call   80216a <inctst>
	return;
  8000c5:	90                   	nop
}
  8000c6:	c9                   	leave  
  8000c7:	c3                   	ret    

008000c8 <fibonacci>:


int64 fibonacci(int n, int64 *memo)
{
  8000c8:	55                   	push   %ebp
  8000c9:	89 e5                	mov    %esp,%ebp
  8000cb:	56                   	push   %esi
  8000cc:	53                   	push   %ebx
  8000cd:	83 ec 10             	sub    $0x10,%esp
	for (int i = 0; i <= n; ++i)
  8000d0:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8000d7:	eb 72                	jmp    80014b <fibonacci+0x83>
	{
		if (i <= 1)
  8000d9:	83 7d f4 01          	cmpl   $0x1,-0xc(%ebp)
  8000dd:	7f 1e                	jg     8000fd <fibonacci+0x35>
			memo[i] = 1;
  8000df:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8000e2:	8d 14 c5 00 00 00 00 	lea    0x0(,%eax,8),%edx
  8000e9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8000ec:	01 d0                	add    %edx,%eax
  8000ee:	c7 00 01 00 00 00    	movl   $0x1,(%eax)
  8000f4:	c7 40 04 00 00 00 00 	movl   $0x0,0x4(%eax)
  8000fb:	eb 4b                	jmp    800148 <fibonacci+0x80>
		else
			memo[i] = memo[i-1] + memo[i-2] ;
  8000fd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800100:	8d 14 c5 00 00 00 00 	lea    0x0(,%eax,8),%edx
  800107:	8b 45 0c             	mov    0xc(%ebp),%eax
  80010a:	8d 34 02             	lea    (%edx,%eax,1),%esi
  80010d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800110:	05 ff ff ff 1f       	add    $0x1fffffff,%eax
  800115:	8d 14 c5 00 00 00 00 	lea    0x0(,%eax,8),%edx
  80011c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80011f:	01 d0                	add    %edx,%eax
  800121:	8b 08                	mov    (%eax),%ecx
  800123:	8b 58 04             	mov    0x4(%eax),%ebx
  800126:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800129:	05 fe ff ff 1f       	add    $0x1ffffffe,%eax
  80012e:	8d 14 c5 00 00 00 00 	lea    0x0(,%eax,8),%edx
  800135:	8b 45 0c             	mov    0xc(%ebp),%eax
  800138:	01 d0                	add    %edx,%eax
  80013a:	8b 50 04             	mov    0x4(%eax),%edx
  80013d:	8b 00                	mov    (%eax),%eax
  80013f:	01 c8                	add    %ecx,%eax
  800141:	11 da                	adc    %ebx,%edx
  800143:	89 06                	mov    %eax,(%esi)
  800145:	89 56 04             	mov    %edx,0x4(%esi)
}


int64 fibonacci(int n, int64 *memo)
{
	for (int i = 0; i <= n; ++i)
  800148:	ff 45 f4             	incl   -0xc(%ebp)
  80014b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80014e:	3b 45 08             	cmp    0x8(%ebp),%eax
  800151:	7e 86                	jle    8000d9 <fibonacci+0x11>
		if (i <= 1)
			memo[i] = 1;
		else
			memo[i] = memo[i-1] + memo[i-2] ;
	}
	return memo[n];
  800153:	8b 45 08             	mov    0x8(%ebp),%eax
  800156:	8d 14 c5 00 00 00 00 	lea    0x0(,%eax,8),%edx
  80015d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800160:	01 d0                	add    %edx,%eax
  800162:	8b 50 04             	mov    0x4(%eax),%edx
  800165:	8b 00                	mov    (%eax),%eax
}
  800167:	83 c4 10             	add    $0x10,%esp
  80016a:	5b                   	pop    %ebx
  80016b:	5e                   	pop    %esi
  80016c:	5d                   	pop    %ebp
  80016d:	c3                   	ret    

0080016e <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  80016e:	55                   	push   %ebp
  80016f:	89 e5                	mov    %esp,%ebp
  800171:	57                   	push   %edi
  800172:	56                   	push   %esi
  800173:	53                   	push   %ebx
  800174:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  80017a:	e8 e3 1e 00 00       	call   802062 <sys_getenvindex>
  80017f:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800182:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800185:	89 d0                	mov    %edx,%eax
  800187:	c1 e0 03             	shl    $0x3,%eax
  80018a:	01 d0                	add    %edx,%eax
  80018c:	c1 e0 07             	shl    $0x7,%eax
  80018f:	01 d0                	add    %edx,%eax
  800191:	c1 e0 02             	shl    $0x2,%eax
  800194:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800199:	a3 20 40 80 00       	mov    %eax,0x804020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  80019e:	a1 20 40 80 00       	mov    0x804020,%eax
  8001a3:	8a 40 18             	mov    0x18(%eax),%al
  8001a6:	84 c0                	test   %al,%al
  8001a8:	74 0d                	je     8001b7 <libmain+0x49>
		binaryname = myEnv->prog_name;
  8001aa:	a1 20 40 80 00       	mov    0x804020,%eax
  8001af:	83 c0 18             	add    $0x18,%eax
  8001b2:	a3 04 40 80 00       	mov    %eax,0x804004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  8001b7:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8001bb:	7e 0a                	jle    8001c7 <libmain+0x59>
		binaryname = argv[0];
  8001bd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8001c0:	8b 00                	mov    (%eax),%eax
  8001c2:	a3 04 40 80 00       	mov    %eax,0x804004

	// call user main routine
	_main(argc, argv);
  8001c7:	83 ec 08             	sub    $0x8,%esp
  8001ca:	ff 75 0c             	pushl  0xc(%ebp)
  8001cd:	ff 75 08             	pushl  0x8(%ebp)
  8001d0:	e8 63 fe ff ff       	call   800038 <_main>
  8001d5:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  8001d8:	a1 00 40 80 00       	mov    0x804000,%eax
  8001dd:	85 c0                	test   %eax,%eax
  8001df:	0f 84 d4 01 00 00    	je     8003b9 <libmain+0x24b>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8001e5:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8001eb:	bb 7f 32 80 00       	mov    $0x80327f,%ebx
  8001f0:	ba 0e 00 00 00       	mov    $0xe,%edx
  8001f5:	89 c7                	mov    %eax,%edi
  8001f7:	89 de                	mov    %ebx,%esi
  8001f9:	89 d1                	mov    %edx,%ecx
  8001fb:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8001fd:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  800203:	b9 56 00 00 00       	mov    $0x56,%ecx
  800208:	b0 00                	mov    $0x0,%al
  80020a:	89 d7                	mov    %edx,%edi
  80020c:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  80020e:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  800215:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800218:	83 ec 08             	sub    $0x8,%esp
  80021b:	50                   	push   %eax
  80021c:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800222:	50                   	push   %eax
  800223:	e8 3a 20 00 00       	call   802262 <sys_utilities>
  800228:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  80022b:	e8 ba 1b 00 00       	call   801dea <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800230:	83 ec 0c             	sub    $0xc,%esp
  800233:	68 1c 31 80 00       	push   $0x80311c
  800238:	e8 7c 04 00 00       	call   8006b9 <cprintf>
  80023d:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800240:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800243:	85 c0                	test   %eax,%eax
  800245:	74 58                	je     80029f <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800247:	e8 34 20 00 00       	call   802280 <sys_get_optimal_num_faults>
  80024c:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80024f:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800255:	bb e3 32 80 00       	mov    $0x8032e3,%ebx
  80025a:	ba 11 00 00 00       	mov    $0x11,%edx
  80025f:	89 c7                	mov    %eax,%edi
  800261:	89 de                	mov    %ebx,%esi
  800263:	89 d1                	mov    %edx,%ecx
  800265:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800267:	8d 55 85             	lea    -0x7b(%ebp),%edx
  80026a:	b9 53 00 00 00       	mov    $0x53,%ecx
  80026f:	b0 00                	mov    $0x0,%al
  800271:	89 d7                	mov    %edx,%edi
  800273:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  800275:	83 ec 08             	sub    $0x8,%esp
  800278:	ff 75 dc             	pushl  -0x24(%ebp)
  80027b:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800281:	50                   	push   %eax
  800282:	e8 db 1f 00 00       	call   802262 <sys_utilities>
  800287:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  80028a:	83 ec 08             	sub    $0x8,%esp
  80028d:	ff 75 dc             	pushl  -0x24(%ebp)
  800290:	68 44 31 80 00       	push   $0x803144
  800295:	e8 1f 04 00 00       	call   8006b9 <cprintf>
  80029a:	83 c4 10             	add    $0x10,%esp
  80029d:	eb 59                	jmp    8002f8 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  80029f:	a1 20 40 80 00       	mov    0x804020,%eax
  8002a4:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  8002aa:	a1 20 40 80 00       	mov    0x804020,%eax
  8002af:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8002b5:	83 ec 04             	sub    $0x4,%esp
  8002b8:	52                   	push   %edx
  8002b9:	50                   	push   %eax
  8002ba:	68 68 31 80 00       	push   $0x803168
  8002bf:	e8 f5 03 00 00       	call   8006b9 <cprintf>
  8002c4:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8002c7:	a1 20 40 80 00       	mov    0x804020,%eax
  8002cc:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  8002d2:	a1 20 40 80 00       	mov    0x804020,%eax
  8002d7:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  8002dd:	a1 20 40 80 00       	mov    0x804020,%eax
  8002e2:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  8002e8:	51                   	push   %ecx
  8002e9:	52                   	push   %edx
  8002ea:	50                   	push   %eax
  8002eb:	68 94 31 80 00       	push   $0x803194
  8002f0:	e8 c4 03 00 00       	call   8006b9 <cprintf>
  8002f5:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  8002f8:	a1 20 40 80 00       	mov    0x804020,%eax
  8002fd:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  800303:	83 ec 08             	sub    $0x8,%esp
  800306:	50                   	push   %eax
  800307:	68 f1 31 80 00       	push   $0x8031f1
  80030c:	e8 a8 03 00 00       	call   8006b9 <cprintf>
  800311:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800314:	83 ec 0c             	sub    $0xc,%esp
  800317:	68 0a 32 80 00       	push   $0x80320a
  80031c:	e8 98 03 00 00       	call   8006b9 <cprintf>
  800321:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800324:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  80032b:	eb 29                	jmp    800356 <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  80032d:	a1 20 40 80 00       	mov    0x804020,%eax
  800332:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800335:	81 c2 74 04 00 00    	add    $0x474,%edx
  80033b:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  80033f:	83 ec 04             	sub    $0x4,%esp
  800342:	50                   	push   %eax
  800343:	ff 75 e4             	pushl  -0x1c(%ebp)
  800346:	68 26 32 80 00       	push   $0x803226
  80034b:	e8 69 03 00 00       	call   8006b9 <cprintf>
  800350:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800353:	ff 45 e4             	incl   -0x1c(%ebp)
  800356:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80035a:	7e d1                	jle    80032d <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  80035c:	83 ec 0c             	sub    $0xc,%esp
  80035f:	68 35 32 80 00       	push   $0x803235
  800364:	e8 50 03 00 00       	call   8006b9 <cprintf>
  800369:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  80036c:	a1 20 40 80 00       	mov    0x804020,%eax
  800371:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  800377:	83 ec 08             	sub    $0x8,%esp
  80037a:	50                   	push   %eax
  80037b:	68 3c 32 80 00       	push   $0x80323c
  800380:	e8 34 03 00 00       	call   8006b9 <cprintf>
  800385:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800388:	a1 20 40 80 00       	mov    0x804020,%eax
  80038d:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  800393:	83 ec 08             	sub    $0x8,%esp
  800396:	50                   	push   %eax
  800397:	68 5c 32 80 00       	push   $0x80325c
  80039c:	e8 18 03 00 00       	call   8006b9 <cprintf>
  8003a1:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8003a4:	83 ec 0c             	sub    $0xc,%esp
  8003a7:	68 1c 31 80 00       	push   $0x80311c
  8003ac:	e8 08 03 00 00       	call   8006b9 <cprintf>
  8003b1:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8003b4:	e8 4b 1a 00 00       	call   801e04 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8003b9:	e8 1f 00 00 00       	call   8003dd <exit>
}
  8003be:	90                   	nop
  8003bf:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8003c2:	5b                   	pop    %ebx
  8003c3:	5e                   	pop    %esi
  8003c4:	5f                   	pop    %edi
  8003c5:	5d                   	pop    %ebp
  8003c6:	c3                   	ret    

008003c7 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8003c7:	55                   	push   %ebp
  8003c8:	89 e5                	mov    %esp,%ebp
  8003ca:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  8003cd:	83 ec 0c             	sub    $0xc,%esp
  8003d0:	6a 00                	push   $0x0
  8003d2:	e8 57 1c 00 00       	call   80202e <sys_destroy_env>
  8003d7:	83 c4 10             	add    $0x10,%esp
}
  8003da:	90                   	nop
  8003db:	c9                   	leave  
  8003dc:	c3                   	ret    

008003dd <exit>:

void
exit(void)
{
  8003dd:	55                   	push   %ebp
  8003de:	89 e5                	mov    %esp,%ebp
  8003e0:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8003e3:	e8 ac 1c 00 00       	call   802094 <sys_exit_env>
}
  8003e8:	90                   	nop
  8003e9:	c9                   	leave  
  8003ea:	c3                   	ret    

008003eb <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  8003eb:	55                   	push   %ebp
  8003ec:	89 e5                	mov    %esp,%ebp
  8003ee:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  8003f1:	8d 45 10             	lea    0x10(%ebp),%eax
  8003f4:	83 c0 04             	add    $0x4,%eax
  8003f7:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8003fa:	a1 28 41 80 00       	mov    0x804128,%eax
  8003ff:	85 c0                	test   %eax,%eax
  800401:	74 16                	je     800419 <_panic+0x2e>
		cprintf("%s: ", argv0);
  800403:	a1 28 41 80 00       	mov    0x804128,%eax
  800408:	83 ec 08             	sub    $0x8,%esp
  80040b:	50                   	push   %eax
  80040c:	68 48 33 80 00       	push   $0x803348
  800411:	e8 a3 02 00 00       	call   8006b9 <cprintf>
  800416:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800419:	a1 04 40 80 00       	mov    0x804004,%eax
  80041e:	83 ec 0c             	sub    $0xc,%esp
  800421:	ff 75 0c             	pushl  0xc(%ebp)
  800424:	ff 75 08             	pushl  0x8(%ebp)
  800427:	50                   	push   %eax
  800428:	68 50 33 80 00       	push   $0x803350
  80042d:	6a 74                	push   $0x74
  80042f:	e8 b2 02 00 00       	call   8006e6 <cprintf_colored>
  800434:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  800437:	8b 45 10             	mov    0x10(%ebp),%eax
  80043a:	83 ec 08             	sub    $0x8,%esp
  80043d:	ff 75 f4             	pushl  -0xc(%ebp)
  800440:	50                   	push   %eax
  800441:	e8 04 02 00 00       	call   80064a <vcprintf>
  800446:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  800449:	83 ec 08             	sub    $0x8,%esp
  80044c:	6a 00                	push   $0x0
  80044e:	68 78 33 80 00       	push   $0x803378
  800453:	e8 f2 01 00 00       	call   80064a <vcprintf>
  800458:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  80045b:	e8 7d ff ff ff       	call   8003dd <exit>

	// should not return here
	while (1) ;
  800460:	eb fe                	jmp    800460 <_panic+0x75>

00800462 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800462:	55                   	push   %ebp
  800463:	89 e5                	mov    %esp,%ebp
  800465:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800468:	a1 20 40 80 00       	mov    0x804020,%eax
  80046d:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800473:	8b 45 0c             	mov    0xc(%ebp),%eax
  800476:	39 c2                	cmp    %eax,%edx
  800478:	74 14                	je     80048e <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  80047a:	83 ec 04             	sub    $0x4,%esp
  80047d:	68 7c 33 80 00       	push   $0x80337c
  800482:	6a 26                	push   $0x26
  800484:	68 c8 33 80 00       	push   $0x8033c8
  800489:	e8 5d ff ff ff       	call   8003eb <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  80048e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800495:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80049c:	e9 c5 00 00 00       	jmp    800566 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  8004a1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8004a4:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8004ab:	8b 45 08             	mov    0x8(%ebp),%eax
  8004ae:	01 d0                	add    %edx,%eax
  8004b0:	8b 00                	mov    (%eax),%eax
  8004b2:	85 c0                	test   %eax,%eax
  8004b4:	75 08                	jne    8004be <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  8004b6:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  8004b9:	e9 a5 00 00 00       	jmp    800563 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  8004be:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8004c5:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8004cc:	eb 69                	jmp    800537 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  8004ce:	a1 20 40 80 00       	mov    0x804020,%eax
  8004d3:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8004d9:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8004dc:	89 d0                	mov    %edx,%eax
  8004de:	01 c0                	add    %eax,%eax
  8004e0:	01 d0                	add    %edx,%eax
  8004e2:	c1 e0 03             	shl    $0x3,%eax
  8004e5:	01 c8                	add    %ecx,%eax
  8004e7:	8a 40 04             	mov    0x4(%eax),%al
  8004ea:	84 c0                	test   %al,%al
  8004ec:	75 46                	jne    800534 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8004ee:	a1 20 40 80 00       	mov    0x804020,%eax
  8004f3:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8004f9:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8004fc:	89 d0                	mov    %edx,%eax
  8004fe:	01 c0                	add    %eax,%eax
  800500:	01 d0                	add    %edx,%eax
  800502:	c1 e0 03             	shl    $0x3,%eax
  800505:	01 c8                	add    %ecx,%eax
  800507:	8b 00                	mov    (%eax),%eax
  800509:	89 45 dc             	mov    %eax,-0x24(%ebp)
  80050c:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80050f:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800514:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800516:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800519:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800520:	8b 45 08             	mov    0x8(%ebp),%eax
  800523:	01 c8                	add    %ecx,%eax
  800525:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800527:	39 c2                	cmp    %eax,%edx
  800529:	75 09                	jne    800534 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  80052b:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800532:	eb 15                	jmp    800549 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800534:	ff 45 e8             	incl   -0x18(%ebp)
  800537:	a1 20 40 80 00       	mov    0x804020,%eax
  80053c:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800542:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800545:	39 c2                	cmp    %eax,%edx
  800547:	77 85                	ja     8004ce <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800549:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80054d:	75 14                	jne    800563 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  80054f:	83 ec 04             	sub    $0x4,%esp
  800552:	68 d4 33 80 00       	push   $0x8033d4
  800557:	6a 3a                	push   $0x3a
  800559:	68 c8 33 80 00       	push   $0x8033c8
  80055e:	e8 88 fe ff ff       	call   8003eb <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800563:	ff 45 f0             	incl   -0x10(%ebp)
  800566:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800569:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80056c:	0f 8c 2f ff ff ff    	jl     8004a1 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800572:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800579:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800580:	eb 26                	jmp    8005a8 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800582:	a1 20 40 80 00       	mov    0x804020,%eax
  800587:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  80058d:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800590:	89 d0                	mov    %edx,%eax
  800592:	01 c0                	add    %eax,%eax
  800594:	01 d0                	add    %edx,%eax
  800596:	c1 e0 03             	shl    $0x3,%eax
  800599:	01 c8                	add    %ecx,%eax
  80059b:	8a 40 04             	mov    0x4(%eax),%al
  80059e:	3c 01                	cmp    $0x1,%al
  8005a0:	75 03                	jne    8005a5 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  8005a2:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8005a5:	ff 45 e0             	incl   -0x20(%ebp)
  8005a8:	a1 20 40 80 00       	mov    0x804020,%eax
  8005ad:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8005b3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8005b6:	39 c2                	cmp    %eax,%edx
  8005b8:	77 c8                	ja     800582 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  8005ba:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8005bd:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8005c0:	74 14                	je     8005d6 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  8005c2:	83 ec 04             	sub    $0x4,%esp
  8005c5:	68 28 34 80 00       	push   $0x803428
  8005ca:	6a 44                	push   $0x44
  8005cc:	68 c8 33 80 00       	push   $0x8033c8
  8005d1:	e8 15 fe ff ff       	call   8003eb <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  8005d6:	90                   	nop
  8005d7:	c9                   	leave  
  8005d8:	c3                   	ret    

008005d9 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  8005d9:	55                   	push   %ebp
  8005da:	89 e5                	mov    %esp,%ebp
  8005dc:	53                   	push   %ebx
  8005dd:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  8005e0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005e3:	8b 00                	mov    (%eax),%eax
  8005e5:	8d 48 01             	lea    0x1(%eax),%ecx
  8005e8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8005eb:	89 0a                	mov    %ecx,(%edx)
  8005ed:	8b 55 08             	mov    0x8(%ebp),%edx
  8005f0:	88 d1                	mov    %dl,%cl
  8005f2:	8b 55 0c             	mov    0xc(%ebp),%edx
  8005f5:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  8005f9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005fc:	8b 00                	mov    (%eax),%eax
  8005fe:	3d ff 00 00 00       	cmp    $0xff,%eax
  800603:	75 30                	jne    800635 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800605:	8b 15 2c 41 80 00    	mov    0x80412c,%edx
  80060b:	a0 40 40 80 00       	mov    0x804040,%al
  800610:	0f b6 c0             	movzbl %al,%eax
  800613:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800616:	8b 09                	mov    (%ecx),%ecx
  800618:	89 cb                	mov    %ecx,%ebx
  80061a:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80061d:	83 c1 08             	add    $0x8,%ecx
  800620:	52                   	push   %edx
  800621:	50                   	push   %eax
  800622:	53                   	push   %ebx
  800623:	51                   	push   %ecx
  800624:	e8 7d 17 00 00       	call   801da6 <sys_cputs>
  800629:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  80062c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80062f:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800635:	8b 45 0c             	mov    0xc(%ebp),%eax
  800638:	8b 40 04             	mov    0x4(%eax),%eax
  80063b:	8d 50 01             	lea    0x1(%eax),%edx
  80063e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800641:	89 50 04             	mov    %edx,0x4(%eax)
}
  800644:	90                   	nop
  800645:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800648:	c9                   	leave  
  800649:	c3                   	ret    

0080064a <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  80064a:	55                   	push   %ebp
  80064b:	89 e5                	mov    %esp,%ebp
  80064d:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800653:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  80065a:	00 00 00 
	b.cnt = 0;
  80065d:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800664:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800667:	ff 75 0c             	pushl  0xc(%ebp)
  80066a:	ff 75 08             	pushl  0x8(%ebp)
  80066d:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800673:	50                   	push   %eax
  800674:	68 d9 05 80 00       	push   $0x8005d9
  800679:	e8 5a 02 00 00       	call   8008d8 <vprintfmt>
  80067e:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800681:	8b 15 2c 41 80 00    	mov    0x80412c,%edx
  800687:	a0 40 40 80 00       	mov    0x804040,%al
  80068c:	0f b6 c0             	movzbl %al,%eax
  80068f:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800695:	52                   	push   %edx
  800696:	50                   	push   %eax
  800697:	51                   	push   %ecx
  800698:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80069e:	83 c0 08             	add    $0x8,%eax
  8006a1:	50                   	push   %eax
  8006a2:	e8 ff 16 00 00       	call   801da6 <sys_cputs>
  8006a7:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8006aa:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
	return b.cnt;
  8006b1:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  8006b7:	c9                   	leave  
  8006b8:	c3                   	ret    

008006b9 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  8006b9:	55                   	push   %ebp
  8006ba:	89 e5                	mov    %esp,%ebp
  8006bc:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8006bf:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	va_start(ap, fmt);
  8006c6:	8d 45 0c             	lea    0xc(%ebp),%eax
  8006c9:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8006cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8006cf:	83 ec 08             	sub    $0x8,%esp
  8006d2:	ff 75 f4             	pushl  -0xc(%ebp)
  8006d5:	50                   	push   %eax
  8006d6:	e8 6f ff ff ff       	call   80064a <vcprintf>
  8006db:	83 c4 10             	add    $0x10,%esp
  8006de:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  8006e1:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8006e4:	c9                   	leave  
  8006e5:	c3                   	ret    

008006e6 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  8006e6:	55                   	push   %ebp
  8006e7:	89 e5                	mov    %esp,%ebp
  8006e9:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8006ec:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	curTextClr = (textClr << 8) ; //set text color by the given value
  8006f3:	8b 45 08             	mov    0x8(%ebp),%eax
  8006f6:	c1 e0 08             	shl    $0x8,%eax
  8006f9:	a3 2c 41 80 00       	mov    %eax,0x80412c
	va_start(ap, fmt);
  8006fe:	8d 45 0c             	lea    0xc(%ebp),%eax
  800701:	83 c0 04             	add    $0x4,%eax
  800704:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800707:	8b 45 0c             	mov    0xc(%ebp),%eax
  80070a:	83 ec 08             	sub    $0x8,%esp
  80070d:	ff 75 f4             	pushl  -0xc(%ebp)
  800710:	50                   	push   %eax
  800711:	e8 34 ff ff ff       	call   80064a <vcprintf>
  800716:	83 c4 10             	add    $0x10,%esp
  800719:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  80071c:	c7 05 2c 41 80 00 00 	movl   $0x700,0x80412c
  800723:	07 00 00 

	return cnt;
  800726:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800729:	c9                   	leave  
  80072a:	c3                   	ret    

0080072b <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  80072b:	55                   	push   %ebp
  80072c:	89 e5                	mov    %esp,%ebp
  80072e:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800731:	e8 b4 16 00 00       	call   801dea <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800736:	8d 45 0c             	lea    0xc(%ebp),%eax
  800739:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  80073c:	8b 45 08             	mov    0x8(%ebp),%eax
  80073f:	83 ec 08             	sub    $0x8,%esp
  800742:	ff 75 f4             	pushl  -0xc(%ebp)
  800745:	50                   	push   %eax
  800746:	e8 ff fe ff ff       	call   80064a <vcprintf>
  80074b:	83 c4 10             	add    $0x10,%esp
  80074e:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800751:	e8 ae 16 00 00       	call   801e04 <sys_unlock_cons>
	return cnt;
  800756:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800759:	c9                   	leave  
  80075a:	c3                   	ret    

0080075b <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  80075b:	55                   	push   %ebp
  80075c:	89 e5                	mov    %esp,%ebp
  80075e:	53                   	push   %ebx
  80075f:	83 ec 14             	sub    $0x14,%esp
  800762:	8b 45 10             	mov    0x10(%ebp),%eax
  800765:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800768:	8b 45 14             	mov    0x14(%ebp),%eax
  80076b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  80076e:	8b 45 18             	mov    0x18(%ebp),%eax
  800771:	ba 00 00 00 00       	mov    $0x0,%edx
  800776:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800779:	77 55                	ja     8007d0 <printnum+0x75>
  80077b:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80077e:	72 05                	jb     800785 <printnum+0x2a>
  800780:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800783:	77 4b                	ja     8007d0 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800785:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800788:	8d 58 ff             	lea    -0x1(%eax),%ebx
  80078b:	8b 45 18             	mov    0x18(%ebp),%eax
  80078e:	ba 00 00 00 00       	mov    $0x0,%edx
  800793:	52                   	push   %edx
  800794:	50                   	push   %eax
  800795:	ff 75 f4             	pushl  -0xc(%ebp)
  800798:	ff 75 f0             	pushl  -0x10(%ebp)
  80079b:	e8 a8 26 00 00       	call   802e48 <__udivdi3>
  8007a0:	83 c4 10             	add    $0x10,%esp
  8007a3:	83 ec 04             	sub    $0x4,%esp
  8007a6:	ff 75 20             	pushl  0x20(%ebp)
  8007a9:	53                   	push   %ebx
  8007aa:	ff 75 18             	pushl  0x18(%ebp)
  8007ad:	52                   	push   %edx
  8007ae:	50                   	push   %eax
  8007af:	ff 75 0c             	pushl  0xc(%ebp)
  8007b2:	ff 75 08             	pushl  0x8(%ebp)
  8007b5:	e8 a1 ff ff ff       	call   80075b <printnum>
  8007ba:	83 c4 20             	add    $0x20,%esp
  8007bd:	eb 1a                	jmp    8007d9 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8007bf:	83 ec 08             	sub    $0x8,%esp
  8007c2:	ff 75 0c             	pushl  0xc(%ebp)
  8007c5:	ff 75 20             	pushl  0x20(%ebp)
  8007c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8007cb:	ff d0                	call   *%eax
  8007cd:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  8007d0:	ff 4d 1c             	decl   0x1c(%ebp)
  8007d3:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  8007d7:	7f e6                	jg     8007bf <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8007d9:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8007dc:	bb 00 00 00 00       	mov    $0x0,%ebx
  8007e1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8007e4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8007e7:	53                   	push   %ebx
  8007e8:	51                   	push   %ecx
  8007e9:	52                   	push   %edx
  8007ea:	50                   	push   %eax
  8007eb:	e8 68 27 00 00       	call   802f58 <__umoddi3>
  8007f0:	83 c4 10             	add    $0x10,%esp
  8007f3:	05 94 36 80 00       	add    $0x803694,%eax
  8007f8:	8a 00                	mov    (%eax),%al
  8007fa:	0f be c0             	movsbl %al,%eax
  8007fd:	83 ec 08             	sub    $0x8,%esp
  800800:	ff 75 0c             	pushl  0xc(%ebp)
  800803:	50                   	push   %eax
  800804:	8b 45 08             	mov    0x8(%ebp),%eax
  800807:	ff d0                	call   *%eax
  800809:	83 c4 10             	add    $0x10,%esp
}
  80080c:	90                   	nop
  80080d:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800810:	c9                   	leave  
  800811:	c3                   	ret    

00800812 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800812:	55                   	push   %ebp
  800813:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800815:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800819:	7e 1c                	jle    800837 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  80081b:	8b 45 08             	mov    0x8(%ebp),%eax
  80081e:	8b 00                	mov    (%eax),%eax
  800820:	8d 50 08             	lea    0x8(%eax),%edx
  800823:	8b 45 08             	mov    0x8(%ebp),%eax
  800826:	89 10                	mov    %edx,(%eax)
  800828:	8b 45 08             	mov    0x8(%ebp),%eax
  80082b:	8b 00                	mov    (%eax),%eax
  80082d:	83 e8 08             	sub    $0x8,%eax
  800830:	8b 50 04             	mov    0x4(%eax),%edx
  800833:	8b 00                	mov    (%eax),%eax
  800835:	eb 40                	jmp    800877 <getuint+0x65>
	else if (lflag)
  800837:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80083b:	74 1e                	je     80085b <getuint+0x49>
		return va_arg(*ap, unsigned long);
  80083d:	8b 45 08             	mov    0x8(%ebp),%eax
  800840:	8b 00                	mov    (%eax),%eax
  800842:	8d 50 04             	lea    0x4(%eax),%edx
  800845:	8b 45 08             	mov    0x8(%ebp),%eax
  800848:	89 10                	mov    %edx,(%eax)
  80084a:	8b 45 08             	mov    0x8(%ebp),%eax
  80084d:	8b 00                	mov    (%eax),%eax
  80084f:	83 e8 04             	sub    $0x4,%eax
  800852:	8b 00                	mov    (%eax),%eax
  800854:	ba 00 00 00 00       	mov    $0x0,%edx
  800859:	eb 1c                	jmp    800877 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  80085b:	8b 45 08             	mov    0x8(%ebp),%eax
  80085e:	8b 00                	mov    (%eax),%eax
  800860:	8d 50 04             	lea    0x4(%eax),%edx
  800863:	8b 45 08             	mov    0x8(%ebp),%eax
  800866:	89 10                	mov    %edx,(%eax)
  800868:	8b 45 08             	mov    0x8(%ebp),%eax
  80086b:	8b 00                	mov    (%eax),%eax
  80086d:	83 e8 04             	sub    $0x4,%eax
  800870:	8b 00                	mov    (%eax),%eax
  800872:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800877:	5d                   	pop    %ebp
  800878:	c3                   	ret    

00800879 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800879:	55                   	push   %ebp
  80087a:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80087c:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800880:	7e 1c                	jle    80089e <getint+0x25>
		return va_arg(*ap, long long);
  800882:	8b 45 08             	mov    0x8(%ebp),%eax
  800885:	8b 00                	mov    (%eax),%eax
  800887:	8d 50 08             	lea    0x8(%eax),%edx
  80088a:	8b 45 08             	mov    0x8(%ebp),%eax
  80088d:	89 10                	mov    %edx,(%eax)
  80088f:	8b 45 08             	mov    0x8(%ebp),%eax
  800892:	8b 00                	mov    (%eax),%eax
  800894:	83 e8 08             	sub    $0x8,%eax
  800897:	8b 50 04             	mov    0x4(%eax),%edx
  80089a:	8b 00                	mov    (%eax),%eax
  80089c:	eb 38                	jmp    8008d6 <getint+0x5d>
	else if (lflag)
  80089e:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8008a2:	74 1a                	je     8008be <getint+0x45>
		return va_arg(*ap, long);
  8008a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8008a7:	8b 00                	mov    (%eax),%eax
  8008a9:	8d 50 04             	lea    0x4(%eax),%edx
  8008ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8008af:	89 10                	mov    %edx,(%eax)
  8008b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8008b4:	8b 00                	mov    (%eax),%eax
  8008b6:	83 e8 04             	sub    $0x4,%eax
  8008b9:	8b 00                	mov    (%eax),%eax
  8008bb:	99                   	cltd   
  8008bc:	eb 18                	jmp    8008d6 <getint+0x5d>
	else
		return va_arg(*ap, int);
  8008be:	8b 45 08             	mov    0x8(%ebp),%eax
  8008c1:	8b 00                	mov    (%eax),%eax
  8008c3:	8d 50 04             	lea    0x4(%eax),%edx
  8008c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8008c9:	89 10                	mov    %edx,(%eax)
  8008cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8008ce:	8b 00                	mov    (%eax),%eax
  8008d0:	83 e8 04             	sub    $0x4,%eax
  8008d3:	8b 00                	mov    (%eax),%eax
  8008d5:	99                   	cltd   
}
  8008d6:	5d                   	pop    %ebp
  8008d7:	c3                   	ret    

008008d8 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8008d8:	55                   	push   %ebp
  8008d9:	89 e5                	mov    %esp,%ebp
  8008db:	56                   	push   %esi
  8008dc:	53                   	push   %ebx
  8008dd:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8008e0:	eb 17                	jmp    8008f9 <vprintfmt+0x21>
			if (ch == '\0')
  8008e2:	85 db                	test   %ebx,%ebx
  8008e4:	0f 84 c1 03 00 00    	je     800cab <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8008ea:	83 ec 08             	sub    $0x8,%esp
  8008ed:	ff 75 0c             	pushl  0xc(%ebp)
  8008f0:	53                   	push   %ebx
  8008f1:	8b 45 08             	mov    0x8(%ebp),%eax
  8008f4:	ff d0                	call   *%eax
  8008f6:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8008f9:	8b 45 10             	mov    0x10(%ebp),%eax
  8008fc:	8d 50 01             	lea    0x1(%eax),%edx
  8008ff:	89 55 10             	mov    %edx,0x10(%ebp)
  800902:	8a 00                	mov    (%eax),%al
  800904:	0f b6 d8             	movzbl %al,%ebx
  800907:	83 fb 25             	cmp    $0x25,%ebx
  80090a:	75 d6                	jne    8008e2 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  80090c:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800910:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800917:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  80091e:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800925:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  80092c:	8b 45 10             	mov    0x10(%ebp),%eax
  80092f:	8d 50 01             	lea    0x1(%eax),%edx
  800932:	89 55 10             	mov    %edx,0x10(%ebp)
  800935:	8a 00                	mov    (%eax),%al
  800937:	0f b6 d8             	movzbl %al,%ebx
  80093a:	8d 43 dd             	lea    -0x23(%ebx),%eax
  80093d:	83 f8 5b             	cmp    $0x5b,%eax
  800940:	0f 87 3d 03 00 00    	ja     800c83 <vprintfmt+0x3ab>
  800946:	8b 04 85 b8 36 80 00 	mov    0x8036b8(,%eax,4),%eax
  80094d:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  80094f:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800953:	eb d7                	jmp    80092c <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800955:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800959:	eb d1                	jmp    80092c <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80095b:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800962:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800965:	89 d0                	mov    %edx,%eax
  800967:	c1 e0 02             	shl    $0x2,%eax
  80096a:	01 d0                	add    %edx,%eax
  80096c:	01 c0                	add    %eax,%eax
  80096e:	01 d8                	add    %ebx,%eax
  800970:	83 e8 30             	sub    $0x30,%eax
  800973:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800976:	8b 45 10             	mov    0x10(%ebp),%eax
  800979:	8a 00                	mov    (%eax),%al
  80097b:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  80097e:	83 fb 2f             	cmp    $0x2f,%ebx
  800981:	7e 3e                	jle    8009c1 <vprintfmt+0xe9>
  800983:	83 fb 39             	cmp    $0x39,%ebx
  800986:	7f 39                	jg     8009c1 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800988:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  80098b:	eb d5                	jmp    800962 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  80098d:	8b 45 14             	mov    0x14(%ebp),%eax
  800990:	83 c0 04             	add    $0x4,%eax
  800993:	89 45 14             	mov    %eax,0x14(%ebp)
  800996:	8b 45 14             	mov    0x14(%ebp),%eax
  800999:	83 e8 04             	sub    $0x4,%eax
  80099c:	8b 00                	mov    (%eax),%eax
  80099e:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  8009a1:	eb 1f                	jmp    8009c2 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  8009a3:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8009a7:	79 83                	jns    80092c <vprintfmt+0x54>
				width = 0;
  8009a9:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  8009b0:	e9 77 ff ff ff       	jmp    80092c <vprintfmt+0x54>

		case '#':
			altflag = 1;
  8009b5:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  8009bc:	e9 6b ff ff ff       	jmp    80092c <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  8009c1:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  8009c2:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8009c6:	0f 89 60 ff ff ff    	jns    80092c <vprintfmt+0x54>
				width = precision, precision = -1;
  8009cc:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8009cf:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8009d2:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  8009d9:	e9 4e ff ff ff       	jmp    80092c <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8009de:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8009e1:	e9 46 ff ff ff       	jmp    80092c <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8009e6:	8b 45 14             	mov    0x14(%ebp),%eax
  8009e9:	83 c0 04             	add    $0x4,%eax
  8009ec:	89 45 14             	mov    %eax,0x14(%ebp)
  8009ef:	8b 45 14             	mov    0x14(%ebp),%eax
  8009f2:	83 e8 04             	sub    $0x4,%eax
  8009f5:	8b 00                	mov    (%eax),%eax
  8009f7:	83 ec 08             	sub    $0x8,%esp
  8009fa:	ff 75 0c             	pushl  0xc(%ebp)
  8009fd:	50                   	push   %eax
  8009fe:	8b 45 08             	mov    0x8(%ebp),%eax
  800a01:	ff d0                	call   *%eax
  800a03:	83 c4 10             	add    $0x10,%esp
			break;
  800a06:	e9 9b 02 00 00       	jmp    800ca6 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800a0b:	8b 45 14             	mov    0x14(%ebp),%eax
  800a0e:	83 c0 04             	add    $0x4,%eax
  800a11:	89 45 14             	mov    %eax,0x14(%ebp)
  800a14:	8b 45 14             	mov    0x14(%ebp),%eax
  800a17:	83 e8 04             	sub    $0x4,%eax
  800a1a:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800a1c:	85 db                	test   %ebx,%ebx
  800a1e:	79 02                	jns    800a22 <vprintfmt+0x14a>
				err = -err;
  800a20:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800a22:	83 fb 64             	cmp    $0x64,%ebx
  800a25:	7f 0b                	jg     800a32 <vprintfmt+0x15a>
  800a27:	8b 34 9d 00 35 80 00 	mov    0x803500(,%ebx,4),%esi
  800a2e:	85 f6                	test   %esi,%esi
  800a30:	75 19                	jne    800a4b <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800a32:	53                   	push   %ebx
  800a33:	68 a5 36 80 00       	push   $0x8036a5
  800a38:	ff 75 0c             	pushl  0xc(%ebp)
  800a3b:	ff 75 08             	pushl  0x8(%ebp)
  800a3e:	e8 70 02 00 00       	call   800cb3 <printfmt>
  800a43:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800a46:	e9 5b 02 00 00       	jmp    800ca6 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800a4b:	56                   	push   %esi
  800a4c:	68 ae 36 80 00       	push   $0x8036ae
  800a51:	ff 75 0c             	pushl  0xc(%ebp)
  800a54:	ff 75 08             	pushl  0x8(%ebp)
  800a57:	e8 57 02 00 00       	call   800cb3 <printfmt>
  800a5c:	83 c4 10             	add    $0x10,%esp
			break;
  800a5f:	e9 42 02 00 00       	jmp    800ca6 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800a64:	8b 45 14             	mov    0x14(%ebp),%eax
  800a67:	83 c0 04             	add    $0x4,%eax
  800a6a:	89 45 14             	mov    %eax,0x14(%ebp)
  800a6d:	8b 45 14             	mov    0x14(%ebp),%eax
  800a70:	83 e8 04             	sub    $0x4,%eax
  800a73:	8b 30                	mov    (%eax),%esi
  800a75:	85 f6                	test   %esi,%esi
  800a77:	75 05                	jne    800a7e <vprintfmt+0x1a6>
				p = "(null)";
  800a79:	be b1 36 80 00       	mov    $0x8036b1,%esi
			if (width > 0 && padc != '-')
  800a7e:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a82:	7e 6d                	jle    800af1 <vprintfmt+0x219>
  800a84:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800a88:	74 67                	je     800af1 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800a8a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800a8d:	83 ec 08             	sub    $0x8,%esp
  800a90:	50                   	push   %eax
  800a91:	56                   	push   %esi
  800a92:	e8 1e 03 00 00       	call   800db5 <strnlen>
  800a97:	83 c4 10             	add    $0x10,%esp
  800a9a:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800a9d:	eb 16                	jmp    800ab5 <vprintfmt+0x1dd>
					putch(padc, putdat);
  800a9f:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800aa3:	83 ec 08             	sub    $0x8,%esp
  800aa6:	ff 75 0c             	pushl  0xc(%ebp)
  800aa9:	50                   	push   %eax
  800aaa:	8b 45 08             	mov    0x8(%ebp),%eax
  800aad:	ff d0                	call   *%eax
  800aaf:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800ab2:	ff 4d e4             	decl   -0x1c(%ebp)
  800ab5:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800ab9:	7f e4                	jg     800a9f <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800abb:	eb 34                	jmp    800af1 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800abd:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800ac1:	74 1c                	je     800adf <vprintfmt+0x207>
  800ac3:	83 fb 1f             	cmp    $0x1f,%ebx
  800ac6:	7e 05                	jle    800acd <vprintfmt+0x1f5>
  800ac8:	83 fb 7e             	cmp    $0x7e,%ebx
  800acb:	7e 12                	jle    800adf <vprintfmt+0x207>
					putch('?', putdat);
  800acd:	83 ec 08             	sub    $0x8,%esp
  800ad0:	ff 75 0c             	pushl  0xc(%ebp)
  800ad3:	6a 3f                	push   $0x3f
  800ad5:	8b 45 08             	mov    0x8(%ebp),%eax
  800ad8:	ff d0                	call   *%eax
  800ada:	83 c4 10             	add    $0x10,%esp
  800add:	eb 0f                	jmp    800aee <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800adf:	83 ec 08             	sub    $0x8,%esp
  800ae2:	ff 75 0c             	pushl  0xc(%ebp)
  800ae5:	53                   	push   %ebx
  800ae6:	8b 45 08             	mov    0x8(%ebp),%eax
  800ae9:	ff d0                	call   *%eax
  800aeb:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800aee:	ff 4d e4             	decl   -0x1c(%ebp)
  800af1:	89 f0                	mov    %esi,%eax
  800af3:	8d 70 01             	lea    0x1(%eax),%esi
  800af6:	8a 00                	mov    (%eax),%al
  800af8:	0f be d8             	movsbl %al,%ebx
  800afb:	85 db                	test   %ebx,%ebx
  800afd:	74 24                	je     800b23 <vprintfmt+0x24b>
  800aff:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800b03:	78 b8                	js     800abd <vprintfmt+0x1e5>
  800b05:	ff 4d e0             	decl   -0x20(%ebp)
  800b08:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800b0c:	79 af                	jns    800abd <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800b0e:	eb 13                	jmp    800b23 <vprintfmt+0x24b>
				putch(' ', putdat);
  800b10:	83 ec 08             	sub    $0x8,%esp
  800b13:	ff 75 0c             	pushl  0xc(%ebp)
  800b16:	6a 20                	push   $0x20
  800b18:	8b 45 08             	mov    0x8(%ebp),%eax
  800b1b:	ff d0                	call   *%eax
  800b1d:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800b20:	ff 4d e4             	decl   -0x1c(%ebp)
  800b23:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800b27:	7f e7                	jg     800b10 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800b29:	e9 78 01 00 00       	jmp    800ca6 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800b2e:	83 ec 08             	sub    $0x8,%esp
  800b31:	ff 75 e8             	pushl  -0x18(%ebp)
  800b34:	8d 45 14             	lea    0x14(%ebp),%eax
  800b37:	50                   	push   %eax
  800b38:	e8 3c fd ff ff       	call   800879 <getint>
  800b3d:	83 c4 10             	add    $0x10,%esp
  800b40:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b43:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800b46:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b49:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800b4c:	85 d2                	test   %edx,%edx
  800b4e:	79 23                	jns    800b73 <vprintfmt+0x29b>
				putch('-', putdat);
  800b50:	83 ec 08             	sub    $0x8,%esp
  800b53:	ff 75 0c             	pushl  0xc(%ebp)
  800b56:	6a 2d                	push   $0x2d
  800b58:	8b 45 08             	mov    0x8(%ebp),%eax
  800b5b:	ff d0                	call   *%eax
  800b5d:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800b60:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b63:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800b66:	f7 d8                	neg    %eax
  800b68:	83 d2 00             	adc    $0x0,%edx
  800b6b:	f7 da                	neg    %edx
  800b6d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b70:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800b73:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800b7a:	e9 bc 00 00 00       	jmp    800c3b <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800b7f:	83 ec 08             	sub    $0x8,%esp
  800b82:	ff 75 e8             	pushl  -0x18(%ebp)
  800b85:	8d 45 14             	lea    0x14(%ebp),%eax
  800b88:	50                   	push   %eax
  800b89:	e8 84 fc ff ff       	call   800812 <getuint>
  800b8e:	83 c4 10             	add    $0x10,%esp
  800b91:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b94:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800b97:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800b9e:	e9 98 00 00 00       	jmp    800c3b <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800ba3:	83 ec 08             	sub    $0x8,%esp
  800ba6:	ff 75 0c             	pushl  0xc(%ebp)
  800ba9:	6a 58                	push   $0x58
  800bab:	8b 45 08             	mov    0x8(%ebp),%eax
  800bae:	ff d0                	call   *%eax
  800bb0:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800bb3:	83 ec 08             	sub    $0x8,%esp
  800bb6:	ff 75 0c             	pushl  0xc(%ebp)
  800bb9:	6a 58                	push   $0x58
  800bbb:	8b 45 08             	mov    0x8(%ebp),%eax
  800bbe:	ff d0                	call   *%eax
  800bc0:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800bc3:	83 ec 08             	sub    $0x8,%esp
  800bc6:	ff 75 0c             	pushl  0xc(%ebp)
  800bc9:	6a 58                	push   $0x58
  800bcb:	8b 45 08             	mov    0x8(%ebp),%eax
  800bce:	ff d0                	call   *%eax
  800bd0:	83 c4 10             	add    $0x10,%esp
			break;
  800bd3:	e9 ce 00 00 00       	jmp    800ca6 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800bd8:	83 ec 08             	sub    $0x8,%esp
  800bdb:	ff 75 0c             	pushl  0xc(%ebp)
  800bde:	6a 30                	push   $0x30
  800be0:	8b 45 08             	mov    0x8(%ebp),%eax
  800be3:	ff d0                	call   *%eax
  800be5:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800be8:	83 ec 08             	sub    $0x8,%esp
  800beb:	ff 75 0c             	pushl  0xc(%ebp)
  800bee:	6a 78                	push   $0x78
  800bf0:	8b 45 08             	mov    0x8(%ebp),%eax
  800bf3:	ff d0                	call   *%eax
  800bf5:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800bf8:	8b 45 14             	mov    0x14(%ebp),%eax
  800bfb:	83 c0 04             	add    $0x4,%eax
  800bfe:	89 45 14             	mov    %eax,0x14(%ebp)
  800c01:	8b 45 14             	mov    0x14(%ebp),%eax
  800c04:	83 e8 04             	sub    $0x4,%eax
  800c07:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800c09:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c0c:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800c13:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800c1a:	eb 1f                	jmp    800c3b <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800c1c:	83 ec 08             	sub    $0x8,%esp
  800c1f:	ff 75 e8             	pushl  -0x18(%ebp)
  800c22:	8d 45 14             	lea    0x14(%ebp),%eax
  800c25:	50                   	push   %eax
  800c26:	e8 e7 fb ff ff       	call   800812 <getuint>
  800c2b:	83 c4 10             	add    $0x10,%esp
  800c2e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c31:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800c34:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800c3b:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800c3f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800c42:	83 ec 04             	sub    $0x4,%esp
  800c45:	52                   	push   %edx
  800c46:	ff 75 e4             	pushl  -0x1c(%ebp)
  800c49:	50                   	push   %eax
  800c4a:	ff 75 f4             	pushl  -0xc(%ebp)
  800c4d:	ff 75 f0             	pushl  -0x10(%ebp)
  800c50:	ff 75 0c             	pushl  0xc(%ebp)
  800c53:	ff 75 08             	pushl  0x8(%ebp)
  800c56:	e8 00 fb ff ff       	call   80075b <printnum>
  800c5b:	83 c4 20             	add    $0x20,%esp
			break;
  800c5e:	eb 46                	jmp    800ca6 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800c60:	83 ec 08             	sub    $0x8,%esp
  800c63:	ff 75 0c             	pushl  0xc(%ebp)
  800c66:	53                   	push   %ebx
  800c67:	8b 45 08             	mov    0x8(%ebp),%eax
  800c6a:	ff d0                	call   *%eax
  800c6c:	83 c4 10             	add    $0x10,%esp
			break;
  800c6f:	eb 35                	jmp    800ca6 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800c71:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
			break;
  800c78:	eb 2c                	jmp    800ca6 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800c7a:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
			break;
  800c81:	eb 23                	jmp    800ca6 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800c83:	83 ec 08             	sub    $0x8,%esp
  800c86:	ff 75 0c             	pushl  0xc(%ebp)
  800c89:	6a 25                	push   $0x25
  800c8b:	8b 45 08             	mov    0x8(%ebp),%eax
  800c8e:	ff d0                	call   *%eax
  800c90:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800c93:	ff 4d 10             	decl   0x10(%ebp)
  800c96:	eb 03                	jmp    800c9b <vprintfmt+0x3c3>
  800c98:	ff 4d 10             	decl   0x10(%ebp)
  800c9b:	8b 45 10             	mov    0x10(%ebp),%eax
  800c9e:	48                   	dec    %eax
  800c9f:	8a 00                	mov    (%eax),%al
  800ca1:	3c 25                	cmp    $0x25,%al
  800ca3:	75 f3                	jne    800c98 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800ca5:	90                   	nop
		}
	}
  800ca6:	e9 35 fc ff ff       	jmp    8008e0 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800cab:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800cac:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800caf:	5b                   	pop    %ebx
  800cb0:	5e                   	pop    %esi
  800cb1:	5d                   	pop    %ebp
  800cb2:	c3                   	ret    

00800cb3 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800cb3:	55                   	push   %ebp
  800cb4:	89 e5                	mov    %esp,%ebp
  800cb6:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800cb9:	8d 45 10             	lea    0x10(%ebp),%eax
  800cbc:	83 c0 04             	add    $0x4,%eax
  800cbf:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800cc2:	8b 45 10             	mov    0x10(%ebp),%eax
  800cc5:	ff 75 f4             	pushl  -0xc(%ebp)
  800cc8:	50                   	push   %eax
  800cc9:	ff 75 0c             	pushl  0xc(%ebp)
  800ccc:	ff 75 08             	pushl  0x8(%ebp)
  800ccf:	e8 04 fc ff ff       	call   8008d8 <vprintfmt>
  800cd4:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800cd7:	90                   	nop
  800cd8:	c9                   	leave  
  800cd9:	c3                   	ret    

00800cda <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800cda:	55                   	push   %ebp
  800cdb:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800cdd:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ce0:	8b 40 08             	mov    0x8(%eax),%eax
  800ce3:	8d 50 01             	lea    0x1(%eax),%edx
  800ce6:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ce9:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800cec:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cef:	8b 10                	mov    (%eax),%edx
  800cf1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cf4:	8b 40 04             	mov    0x4(%eax),%eax
  800cf7:	39 c2                	cmp    %eax,%edx
  800cf9:	73 12                	jae    800d0d <sprintputch+0x33>
		*b->buf++ = ch;
  800cfb:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cfe:	8b 00                	mov    (%eax),%eax
  800d00:	8d 48 01             	lea    0x1(%eax),%ecx
  800d03:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d06:	89 0a                	mov    %ecx,(%edx)
  800d08:	8b 55 08             	mov    0x8(%ebp),%edx
  800d0b:	88 10                	mov    %dl,(%eax)
}
  800d0d:	90                   	nop
  800d0e:	5d                   	pop    %ebp
  800d0f:	c3                   	ret    

00800d10 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800d10:	55                   	push   %ebp
  800d11:	89 e5                	mov    %esp,%ebp
  800d13:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800d16:	8b 45 08             	mov    0x8(%ebp),%eax
  800d19:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800d1c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d1f:	8d 50 ff             	lea    -0x1(%eax),%edx
  800d22:	8b 45 08             	mov    0x8(%ebp),%eax
  800d25:	01 d0                	add    %edx,%eax
  800d27:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d2a:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800d31:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800d35:	74 06                	je     800d3d <vsnprintf+0x2d>
  800d37:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800d3b:	7f 07                	jg     800d44 <vsnprintf+0x34>
		return -E_INVAL;
  800d3d:	b8 03 00 00 00       	mov    $0x3,%eax
  800d42:	eb 20                	jmp    800d64 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800d44:	ff 75 14             	pushl  0x14(%ebp)
  800d47:	ff 75 10             	pushl  0x10(%ebp)
  800d4a:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800d4d:	50                   	push   %eax
  800d4e:	68 da 0c 80 00       	push   $0x800cda
  800d53:	e8 80 fb ff ff       	call   8008d8 <vprintfmt>
  800d58:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800d5b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800d5e:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800d61:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800d64:	c9                   	leave  
  800d65:	c3                   	ret    

00800d66 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800d66:	55                   	push   %ebp
  800d67:	89 e5                	mov    %esp,%ebp
  800d69:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800d6c:	8d 45 10             	lea    0x10(%ebp),%eax
  800d6f:	83 c0 04             	add    $0x4,%eax
  800d72:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800d75:	8b 45 10             	mov    0x10(%ebp),%eax
  800d78:	ff 75 f4             	pushl  -0xc(%ebp)
  800d7b:	50                   	push   %eax
  800d7c:	ff 75 0c             	pushl  0xc(%ebp)
  800d7f:	ff 75 08             	pushl  0x8(%ebp)
  800d82:	e8 89 ff ff ff       	call   800d10 <vsnprintf>
  800d87:	83 c4 10             	add    $0x10,%esp
  800d8a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800d8d:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d90:	c9                   	leave  
  800d91:	c3                   	ret    

00800d92 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800d92:	55                   	push   %ebp
  800d93:	89 e5                	mov    %esp,%ebp
  800d95:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800d98:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d9f:	eb 06                	jmp    800da7 <strlen+0x15>
		n++;
  800da1:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800da4:	ff 45 08             	incl   0x8(%ebp)
  800da7:	8b 45 08             	mov    0x8(%ebp),%eax
  800daa:	8a 00                	mov    (%eax),%al
  800dac:	84 c0                	test   %al,%al
  800dae:	75 f1                	jne    800da1 <strlen+0xf>
		n++;
	return n;
  800db0:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800db3:	c9                   	leave  
  800db4:	c3                   	ret    

00800db5 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800db5:	55                   	push   %ebp
  800db6:	89 e5                	mov    %esp,%ebp
  800db8:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800dbb:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800dc2:	eb 09                	jmp    800dcd <strnlen+0x18>
		n++;
  800dc4:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800dc7:	ff 45 08             	incl   0x8(%ebp)
  800dca:	ff 4d 0c             	decl   0xc(%ebp)
  800dcd:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800dd1:	74 09                	je     800ddc <strnlen+0x27>
  800dd3:	8b 45 08             	mov    0x8(%ebp),%eax
  800dd6:	8a 00                	mov    (%eax),%al
  800dd8:	84 c0                	test   %al,%al
  800dda:	75 e8                	jne    800dc4 <strnlen+0xf>
		n++;
	return n;
  800ddc:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800ddf:	c9                   	leave  
  800de0:	c3                   	ret    

00800de1 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800de1:	55                   	push   %ebp
  800de2:	89 e5                	mov    %esp,%ebp
  800de4:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800de7:	8b 45 08             	mov    0x8(%ebp),%eax
  800dea:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800ded:	90                   	nop
  800dee:	8b 45 08             	mov    0x8(%ebp),%eax
  800df1:	8d 50 01             	lea    0x1(%eax),%edx
  800df4:	89 55 08             	mov    %edx,0x8(%ebp)
  800df7:	8b 55 0c             	mov    0xc(%ebp),%edx
  800dfa:	8d 4a 01             	lea    0x1(%edx),%ecx
  800dfd:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800e00:	8a 12                	mov    (%edx),%dl
  800e02:	88 10                	mov    %dl,(%eax)
  800e04:	8a 00                	mov    (%eax),%al
  800e06:	84 c0                	test   %al,%al
  800e08:	75 e4                	jne    800dee <strcpy+0xd>
		/* do nothing */;
	return ret;
  800e0a:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800e0d:	c9                   	leave  
  800e0e:	c3                   	ret    

00800e0f <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800e0f:	55                   	push   %ebp
  800e10:	89 e5                	mov    %esp,%ebp
  800e12:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800e15:	8b 45 08             	mov    0x8(%ebp),%eax
  800e18:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800e1b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800e22:	eb 1f                	jmp    800e43 <strncpy+0x34>
		*dst++ = *src;
  800e24:	8b 45 08             	mov    0x8(%ebp),%eax
  800e27:	8d 50 01             	lea    0x1(%eax),%edx
  800e2a:	89 55 08             	mov    %edx,0x8(%ebp)
  800e2d:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e30:	8a 12                	mov    (%edx),%dl
  800e32:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800e34:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e37:	8a 00                	mov    (%eax),%al
  800e39:	84 c0                	test   %al,%al
  800e3b:	74 03                	je     800e40 <strncpy+0x31>
			src++;
  800e3d:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800e40:	ff 45 fc             	incl   -0x4(%ebp)
  800e43:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e46:	3b 45 10             	cmp    0x10(%ebp),%eax
  800e49:	72 d9                	jb     800e24 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800e4b:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800e4e:	c9                   	leave  
  800e4f:	c3                   	ret    

00800e50 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800e50:	55                   	push   %ebp
  800e51:	89 e5                	mov    %esp,%ebp
  800e53:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800e56:	8b 45 08             	mov    0x8(%ebp),%eax
  800e59:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800e5c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e60:	74 30                	je     800e92 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800e62:	eb 16                	jmp    800e7a <strlcpy+0x2a>
			*dst++ = *src++;
  800e64:	8b 45 08             	mov    0x8(%ebp),%eax
  800e67:	8d 50 01             	lea    0x1(%eax),%edx
  800e6a:	89 55 08             	mov    %edx,0x8(%ebp)
  800e6d:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e70:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e73:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800e76:	8a 12                	mov    (%edx),%dl
  800e78:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800e7a:	ff 4d 10             	decl   0x10(%ebp)
  800e7d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e81:	74 09                	je     800e8c <strlcpy+0x3c>
  800e83:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e86:	8a 00                	mov    (%eax),%al
  800e88:	84 c0                	test   %al,%al
  800e8a:	75 d8                	jne    800e64 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800e8c:	8b 45 08             	mov    0x8(%ebp),%eax
  800e8f:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800e92:	8b 55 08             	mov    0x8(%ebp),%edx
  800e95:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e98:	29 c2                	sub    %eax,%edx
  800e9a:	89 d0                	mov    %edx,%eax
}
  800e9c:	c9                   	leave  
  800e9d:	c3                   	ret    

00800e9e <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800e9e:	55                   	push   %ebp
  800e9f:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800ea1:	eb 06                	jmp    800ea9 <strcmp+0xb>
		p++, q++;
  800ea3:	ff 45 08             	incl   0x8(%ebp)
  800ea6:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800ea9:	8b 45 08             	mov    0x8(%ebp),%eax
  800eac:	8a 00                	mov    (%eax),%al
  800eae:	84 c0                	test   %al,%al
  800eb0:	74 0e                	je     800ec0 <strcmp+0x22>
  800eb2:	8b 45 08             	mov    0x8(%ebp),%eax
  800eb5:	8a 10                	mov    (%eax),%dl
  800eb7:	8b 45 0c             	mov    0xc(%ebp),%eax
  800eba:	8a 00                	mov    (%eax),%al
  800ebc:	38 c2                	cmp    %al,%dl
  800ebe:	74 e3                	je     800ea3 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800ec0:	8b 45 08             	mov    0x8(%ebp),%eax
  800ec3:	8a 00                	mov    (%eax),%al
  800ec5:	0f b6 d0             	movzbl %al,%edx
  800ec8:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ecb:	8a 00                	mov    (%eax),%al
  800ecd:	0f b6 c0             	movzbl %al,%eax
  800ed0:	29 c2                	sub    %eax,%edx
  800ed2:	89 d0                	mov    %edx,%eax
}
  800ed4:	5d                   	pop    %ebp
  800ed5:	c3                   	ret    

00800ed6 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800ed6:	55                   	push   %ebp
  800ed7:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800ed9:	eb 09                	jmp    800ee4 <strncmp+0xe>
		n--, p++, q++;
  800edb:	ff 4d 10             	decl   0x10(%ebp)
  800ede:	ff 45 08             	incl   0x8(%ebp)
  800ee1:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800ee4:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ee8:	74 17                	je     800f01 <strncmp+0x2b>
  800eea:	8b 45 08             	mov    0x8(%ebp),%eax
  800eed:	8a 00                	mov    (%eax),%al
  800eef:	84 c0                	test   %al,%al
  800ef1:	74 0e                	je     800f01 <strncmp+0x2b>
  800ef3:	8b 45 08             	mov    0x8(%ebp),%eax
  800ef6:	8a 10                	mov    (%eax),%dl
  800ef8:	8b 45 0c             	mov    0xc(%ebp),%eax
  800efb:	8a 00                	mov    (%eax),%al
  800efd:	38 c2                	cmp    %al,%dl
  800eff:	74 da                	je     800edb <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800f01:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f05:	75 07                	jne    800f0e <strncmp+0x38>
		return 0;
  800f07:	b8 00 00 00 00       	mov    $0x0,%eax
  800f0c:	eb 14                	jmp    800f22 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800f0e:	8b 45 08             	mov    0x8(%ebp),%eax
  800f11:	8a 00                	mov    (%eax),%al
  800f13:	0f b6 d0             	movzbl %al,%edx
  800f16:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f19:	8a 00                	mov    (%eax),%al
  800f1b:	0f b6 c0             	movzbl %al,%eax
  800f1e:	29 c2                	sub    %eax,%edx
  800f20:	89 d0                	mov    %edx,%eax
}
  800f22:	5d                   	pop    %ebp
  800f23:	c3                   	ret    

00800f24 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800f24:	55                   	push   %ebp
  800f25:	89 e5                	mov    %esp,%ebp
  800f27:	83 ec 04             	sub    $0x4,%esp
  800f2a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f2d:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800f30:	eb 12                	jmp    800f44 <strchr+0x20>
		if (*s == c)
  800f32:	8b 45 08             	mov    0x8(%ebp),%eax
  800f35:	8a 00                	mov    (%eax),%al
  800f37:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800f3a:	75 05                	jne    800f41 <strchr+0x1d>
			return (char *) s;
  800f3c:	8b 45 08             	mov    0x8(%ebp),%eax
  800f3f:	eb 11                	jmp    800f52 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800f41:	ff 45 08             	incl   0x8(%ebp)
  800f44:	8b 45 08             	mov    0x8(%ebp),%eax
  800f47:	8a 00                	mov    (%eax),%al
  800f49:	84 c0                	test   %al,%al
  800f4b:	75 e5                	jne    800f32 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800f4d:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800f52:	c9                   	leave  
  800f53:	c3                   	ret    

00800f54 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800f54:	55                   	push   %ebp
  800f55:	89 e5                	mov    %esp,%ebp
  800f57:	83 ec 04             	sub    $0x4,%esp
  800f5a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f5d:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800f60:	eb 0d                	jmp    800f6f <strfind+0x1b>
		if (*s == c)
  800f62:	8b 45 08             	mov    0x8(%ebp),%eax
  800f65:	8a 00                	mov    (%eax),%al
  800f67:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800f6a:	74 0e                	je     800f7a <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800f6c:	ff 45 08             	incl   0x8(%ebp)
  800f6f:	8b 45 08             	mov    0x8(%ebp),%eax
  800f72:	8a 00                	mov    (%eax),%al
  800f74:	84 c0                	test   %al,%al
  800f76:	75 ea                	jne    800f62 <strfind+0xe>
  800f78:	eb 01                	jmp    800f7b <strfind+0x27>
		if (*s == c)
			break;
  800f7a:	90                   	nop
	return (char *) s;
  800f7b:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f7e:	c9                   	leave  
  800f7f:	c3                   	ret    

00800f80 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800f80:	55                   	push   %ebp
  800f81:	89 e5                	mov    %esp,%ebp
  800f83:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800f86:	8b 45 08             	mov    0x8(%ebp),%eax
  800f89:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800f8c:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f90:	76 63                	jbe    800ff5 <memset+0x75>
		uint64 data_block = c;
  800f92:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f95:	99                   	cltd   
  800f96:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800f99:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800f9c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f9f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fa2:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800fa6:	c1 e0 08             	shl    $0x8,%eax
  800fa9:	09 45 f0             	or     %eax,-0x10(%ebp)
  800fac:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800faf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fb2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fb5:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800fb9:	c1 e0 10             	shl    $0x10,%eax
  800fbc:	09 45 f0             	or     %eax,-0x10(%ebp)
  800fbf:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800fc2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fc5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fc8:	89 c2                	mov    %eax,%edx
  800fca:	b8 00 00 00 00       	mov    $0x0,%eax
  800fcf:	09 45 f0             	or     %eax,-0x10(%ebp)
  800fd2:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800fd5:	eb 18                	jmp    800fef <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800fd7:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800fda:	8d 41 08             	lea    0x8(%ecx),%eax
  800fdd:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800fe0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fe3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fe6:	89 01                	mov    %eax,(%ecx)
  800fe8:	89 51 04             	mov    %edx,0x4(%ecx)
  800feb:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800fef:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800ff3:	77 e2                	ja     800fd7 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800ff5:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ff9:	74 23                	je     80101e <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800ffb:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800ffe:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  801001:	eb 0e                	jmp    801011 <memset+0x91>
			*p8++ = (uint8)c;
  801003:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801006:	8d 50 01             	lea    0x1(%eax),%edx
  801009:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80100c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80100f:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  801011:	8b 45 10             	mov    0x10(%ebp),%eax
  801014:	8d 50 ff             	lea    -0x1(%eax),%edx
  801017:	89 55 10             	mov    %edx,0x10(%ebp)
  80101a:	85 c0                	test   %eax,%eax
  80101c:	75 e5                	jne    801003 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  80101e:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801021:	c9                   	leave  
  801022:	c3                   	ret    

00801023 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  801023:	55                   	push   %ebp
  801024:	89 e5                	mov    %esp,%ebp
  801026:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  801029:	8b 45 0c             	mov    0xc(%ebp),%eax
  80102c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  80102f:	8b 45 08             	mov    0x8(%ebp),%eax
  801032:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  801035:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801039:	76 24                	jbe    80105f <memcpy+0x3c>
		while(n >= 8){
  80103b:	eb 1c                	jmp    801059 <memcpy+0x36>
			*d64 = *s64;
  80103d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801040:	8b 50 04             	mov    0x4(%eax),%edx
  801043:	8b 00                	mov    (%eax),%eax
  801045:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801048:	89 01                	mov    %eax,(%ecx)
  80104a:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  80104d:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  801051:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  801055:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  801059:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80105d:	77 de                	ja     80103d <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  80105f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801063:	74 31                	je     801096 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  801065:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801068:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  80106b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80106e:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  801071:	eb 16                	jmp    801089 <memcpy+0x66>
			*d8++ = *s8++;
  801073:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801076:	8d 50 01             	lea    0x1(%eax),%edx
  801079:	89 55 f0             	mov    %edx,-0x10(%ebp)
  80107c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80107f:	8d 4a 01             	lea    0x1(%edx),%ecx
  801082:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  801085:	8a 12                	mov    (%edx),%dl
  801087:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  801089:	8b 45 10             	mov    0x10(%ebp),%eax
  80108c:	8d 50 ff             	lea    -0x1(%eax),%edx
  80108f:	89 55 10             	mov    %edx,0x10(%ebp)
  801092:	85 c0                	test   %eax,%eax
  801094:	75 dd                	jne    801073 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801096:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801099:	c9                   	leave  
  80109a:	c3                   	ret    

0080109b <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  80109b:	55                   	push   %ebp
  80109c:	89 e5                	mov    %esp,%ebp
  80109e:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  8010a1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010a4:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  8010a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8010aa:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  8010ad:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010b0:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8010b3:	73 50                	jae    801105 <memmove+0x6a>
  8010b5:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8010b8:	8b 45 10             	mov    0x10(%ebp),%eax
  8010bb:	01 d0                	add    %edx,%eax
  8010bd:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8010c0:	76 43                	jbe    801105 <memmove+0x6a>
		s += n;
  8010c2:	8b 45 10             	mov    0x10(%ebp),%eax
  8010c5:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  8010c8:	8b 45 10             	mov    0x10(%ebp),%eax
  8010cb:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  8010ce:	eb 10                	jmp    8010e0 <memmove+0x45>
			*--d = *--s;
  8010d0:	ff 4d f8             	decl   -0x8(%ebp)
  8010d3:	ff 4d fc             	decl   -0x4(%ebp)
  8010d6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010d9:	8a 10                	mov    (%eax),%dl
  8010db:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010de:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8010e0:	8b 45 10             	mov    0x10(%ebp),%eax
  8010e3:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010e6:	89 55 10             	mov    %edx,0x10(%ebp)
  8010e9:	85 c0                	test   %eax,%eax
  8010eb:	75 e3                	jne    8010d0 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  8010ed:	eb 23                	jmp    801112 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  8010ef:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010f2:	8d 50 01             	lea    0x1(%eax),%edx
  8010f5:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8010f8:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8010fb:	8d 4a 01             	lea    0x1(%edx),%ecx
  8010fe:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  801101:	8a 12                	mov    (%edx),%dl
  801103:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  801105:	8b 45 10             	mov    0x10(%ebp),%eax
  801108:	8d 50 ff             	lea    -0x1(%eax),%edx
  80110b:	89 55 10             	mov    %edx,0x10(%ebp)
  80110e:	85 c0                	test   %eax,%eax
  801110:	75 dd                	jne    8010ef <memmove+0x54>
			*d++ = *s++;

	return dst;
  801112:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801115:	c9                   	leave  
  801116:	c3                   	ret    

00801117 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801117:	55                   	push   %ebp
  801118:	89 e5                	mov    %esp,%ebp
  80111a:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  80111d:	8b 45 08             	mov    0x8(%ebp),%eax
  801120:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  801123:	8b 45 0c             	mov    0xc(%ebp),%eax
  801126:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  801129:	eb 2a                	jmp    801155 <memcmp+0x3e>
		if (*s1 != *s2)
  80112b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80112e:	8a 10                	mov    (%eax),%dl
  801130:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801133:	8a 00                	mov    (%eax),%al
  801135:	38 c2                	cmp    %al,%dl
  801137:	74 16                	je     80114f <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  801139:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80113c:	8a 00                	mov    (%eax),%al
  80113e:	0f b6 d0             	movzbl %al,%edx
  801141:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801144:	8a 00                	mov    (%eax),%al
  801146:	0f b6 c0             	movzbl %al,%eax
  801149:	29 c2                	sub    %eax,%edx
  80114b:	89 d0                	mov    %edx,%eax
  80114d:	eb 18                	jmp    801167 <memcmp+0x50>
		s1++, s2++;
  80114f:	ff 45 fc             	incl   -0x4(%ebp)
  801152:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801155:	8b 45 10             	mov    0x10(%ebp),%eax
  801158:	8d 50 ff             	lea    -0x1(%eax),%edx
  80115b:	89 55 10             	mov    %edx,0x10(%ebp)
  80115e:	85 c0                	test   %eax,%eax
  801160:	75 c9                	jne    80112b <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  801162:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801167:	c9                   	leave  
  801168:	c3                   	ret    

00801169 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  801169:	55                   	push   %ebp
  80116a:	89 e5                	mov    %esp,%ebp
  80116c:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  80116f:	8b 55 08             	mov    0x8(%ebp),%edx
  801172:	8b 45 10             	mov    0x10(%ebp),%eax
  801175:	01 d0                	add    %edx,%eax
  801177:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  80117a:	eb 15                	jmp    801191 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  80117c:	8b 45 08             	mov    0x8(%ebp),%eax
  80117f:	8a 00                	mov    (%eax),%al
  801181:	0f b6 d0             	movzbl %al,%edx
  801184:	8b 45 0c             	mov    0xc(%ebp),%eax
  801187:	0f b6 c0             	movzbl %al,%eax
  80118a:	39 c2                	cmp    %eax,%edx
  80118c:	74 0d                	je     80119b <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  80118e:	ff 45 08             	incl   0x8(%ebp)
  801191:	8b 45 08             	mov    0x8(%ebp),%eax
  801194:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801197:	72 e3                	jb     80117c <memfind+0x13>
  801199:	eb 01                	jmp    80119c <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  80119b:	90                   	nop
	return (void *) s;
  80119c:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80119f:	c9                   	leave  
  8011a0:	c3                   	ret    

008011a1 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  8011a1:	55                   	push   %ebp
  8011a2:	89 e5                	mov    %esp,%ebp
  8011a4:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  8011a7:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  8011ae:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8011b5:	eb 03                	jmp    8011ba <strtol+0x19>
		s++;
  8011b7:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8011ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8011bd:	8a 00                	mov    (%eax),%al
  8011bf:	3c 20                	cmp    $0x20,%al
  8011c1:	74 f4                	je     8011b7 <strtol+0x16>
  8011c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8011c6:	8a 00                	mov    (%eax),%al
  8011c8:	3c 09                	cmp    $0x9,%al
  8011ca:	74 eb                	je     8011b7 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  8011cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8011cf:	8a 00                	mov    (%eax),%al
  8011d1:	3c 2b                	cmp    $0x2b,%al
  8011d3:	75 05                	jne    8011da <strtol+0x39>
		s++;
  8011d5:	ff 45 08             	incl   0x8(%ebp)
  8011d8:	eb 13                	jmp    8011ed <strtol+0x4c>
	else if (*s == '-')
  8011da:	8b 45 08             	mov    0x8(%ebp),%eax
  8011dd:	8a 00                	mov    (%eax),%al
  8011df:	3c 2d                	cmp    $0x2d,%al
  8011e1:	75 0a                	jne    8011ed <strtol+0x4c>
		s++, neg = 1;
  8011e3:	ff 45 08             	incl   0x8(%ebp)
  8011e6:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  8011ed:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011f1:	74 06                	je     8011f9 <strtol+0x58>
  8011f3:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8011f7:	75 20                	jne    801219 <strtol+0x78>
  8011f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8011fc:	8a 00                	mov    (%eax),%al
  8011fe:	3c 30                	cmp    $0x30,%al
  801200:	75 17                	jne    801219 <strtol+0x78>
  801202:	8b 45 08             	mov    0x8(%ebp),%eax
  801205:	40                   	inc    %eax
  801206:	8a 00                	mov    (%eax),%al
  801208:	3c 78                	cmp    $0x78,%al
  80120a:	75 0d                	jne    801219 <strtol+0x78>
		s += 2, base = 16;
  80120c:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  801210:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801217:	eb 28                	jmp    801241 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801219:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80121d:	75 15                	jne    801234 <strtol+0x93>
  80121f:	8b 45 08             	mov    0x8(%ebp),%eax
  801222:	8a 00                	mov    (%eax),%al
  801224:	3c 30                	cmp    $0x30,%al
  801226:	75 0c                	jne    801234 <strtol+0x93>
		s++, base = 8;
  801228:	ff 45 08             	incl   0x8(%ebp)
  80122b:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801232:	eb 0d                	jmp    801241 <strtol+0xa0>
	else if (base == 0)
  801234:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801238:	75 07                	jne    801241 <strtol+0xa0>
		base = 10;
  80123a:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801241:	8b 45 08             	mov    0x8(%ebp),%eax
  801244:	8a 00                	mov    (%eax),%al
  801246:	3c 2f                	cmp    $0x2f,%al
  801248:	7e 19                	jle    801263 <strtol+0xc2>
  80124a:	8b 45 08             	mov    0x8(%ebp),%eax
  80124d:	8a 00                	mov    (%eax),%al
  80124f:	3c 39                	cmp    $0x39,%al
  801251:	7f 10                	jg     801263 <strtol+0xc2>
			dig = *s - '0';
  801253:	8b 45 08             	mov    0x8(%ebp),%eax
  801256:	8a 00                	mov    (%eax),%al
  801258:	0f be c0             	movsbl %al,%eax
  80125b:	83 e8 30             	sub    $0x30,%eax
  80125e:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801261:	eb 42                	jmp    8012a5 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801263:	8b 45 08             	mov    0x8(%ebp),%eax
  801266:	8a 00                	mov    (%eax),%al
  801268:	3c 60                	cmp    $0x60,%al
  80126a:	7e 19                	jle    801285 <strtol+0xe4>
  80126c:	8b 45 08             	mov    0x8(%ebp),%eax
  80126f:	8a 00                	mov    (%eax),%al
  801271:	3c 7a                	cmp    $0x7a,%al
  801273:	7f 10                	jg     801285 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801275:	8b 45 08             	mov    0x8(%ebp),%eax
  801278:	8a 00                	mov    (%eax),%al
  80127a:	0f be c0             	movsbl %al,%eax
  80127d:	83 e8 57             	sub    $0x57,%eax
  801280:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801283:	eb 20                	jmp    8012a5 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801285:	8b 45 08             	mov    0x8(%ebp),%eax
  801288:	8a 00                	mov    (%eax),%al
  80128a:	3c 40                	cmp    $0x40,%al
  80128c:	7e 39                	jle    8012c7 <strtol+0x126>
  80128e:	8b 45 08             	mov    0x8(%ebp),%eax
  801291:	8a 00                	mov    (%eax),%al
  801293:	3c 5a                	cmp    $0x5a,%al
  801295:	7f 30                	jg     8012c7 <strtol+0x126>
			dig = *s - 'A' + 10;
  801297:	8b 45 08             	mov    0x8(%ebp),%eax
  80129a:	8a 00                	mov    (%eax),%al
  80129c:	0f be c0             	movsbl %al,%eax
  80129f:	83 e8 37             	sub    $0x37,%eax
  8012a2:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  8012a5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8012a8:	3b 45 10             	cmp    0x10(%ebp),%eax
  8012ab:	7d 19                	jge    8012c6 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  8012ad:	ff 45 08             	incl   0x8(%ebp)
  8012b0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012b3:	0f af 45 10          	imul   0x10(%ebp),%eax
  8012b7:	89 c2                	mov    %eax,%edx
  8012b9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8012bc:	01 d0                	add    %edx,%eax
  8012be:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  8012c1:	e9 7b ff ff ff       	jmp    801241 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  8012c6:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  8012c7:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8012cb:	74 08                	je     8012d5 <strtol+0x134>
		*endptr = (char *) s;
  8012cd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012d0:	8b 55 08             	mov    0x8(%ebp),%edx
  8012d3:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  8012d5:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8012d9:	74 07                	je     8012e2 <strtol+0x141>
  8012db:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012de:	f7 d8                	neg    %eax
  8012e0:	eb 03                	jmp    8012e5 <strtol+0x144>
  8012e2:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8012e5:	c9                   	leave  
  8012e6:	c3                   	ret    

008012e7 <ltostr>:

void
ltostr(long value, char *str)
{
  8012e7:	55                   	push   %ebp
  8012e8:	89 e5                	mov    %esp,%ebp
  8012ea:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  8012ed:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  8012f4:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8012fb:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8012ff:	79 13                	jns    801314 <ltostr+0x2d>
	{
		neg = 1;
  801301:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801308:	8b 45 0c             	mov    0xc(%ebp),%eax
  80130b:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  80130e:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801311:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801314:	8b 45 08             	mov    0x8(%ebp),%eax
  801317:	b9 0a 00 00 00       	mov    $0xa,%ecx
  80131c:	99                   	cltd   
  80131d:	f7 f9                	idiv   %ecx
  80131f:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801322:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801325:	8d 50 01             	lea    0x1(%eax),%edx
  801328:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80132b:	89 c2                	mov    %eax,%edx
  80132d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801330:	01 d0                	add    %edx,%eax
  801332:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801335:	83 c2 30             	add    $0x30,%edx
  801338:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  80133a:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80133d:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801342:	f7 e9                	imul   %ecx
  801344:	c1 fa 02             	sar    $0x2,%edx
  801347:	89 c8                	mov    %ecx,%eax
  801349:	c1 f8 1f             	sar    $0x1f,%eax
  80134c:	29 c2                	sub    %eax,%edx
  80134e:	89 d0                	mov    %edx,%eax
  801350:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801353:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801357:	75 bb                	jne    801314 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801359:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801360:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801363:	48                   	dec    %eax
  801364:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801367:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80136b:	74 3d                	je     8013aa <ltostr+0xc3>
		start = 1 ;
  80136d:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801374:	eb 34                	jmp    8013aa <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801376:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801379:	8b 45 0c             	mov    0xc(%ebp),%eax
  80137c:	01 d0                	add    %edx,%eax
  80137e:	8a 00                	mov    (%eax),%al
  801380:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801383:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801386:	8b 45 0c             	mov    0xc(%ebp),%eax
  801389:	01 c2                	add    %eax,%edx
  80138b:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  80138e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801391:	01 c8                	add    %ecx,%eax
  801393:	8a 00                	mov    (%eax),%al
  801395:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801397:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80139a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80139d:	01 c2                	add    %eax,%edx
  80139f:	8a 45 eb             	mov    -0x15(%ebp),%al
  8013a2:	88 02                	mov    %al,(%edx)
		start++ ;
  8013a4:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8013a7:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8013aa:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8013ad:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8013b0:	7c c4                	jl     801376 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  8013b2:	8b 55 f8             	mov    -0x8(%ebp),%edx
  8013b5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013b8:	01 d0                	add    %edx,%eax
  8013ba:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  8013bd:	90                   	nop
  8013be:	c9                   	leave  
  8013bf:	c3                   	ret    

008013c0 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  8013c0:	55                   	push   %ebp
  8013c1:	89 e5                	mov    %esp,%ebp
  8013c3:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  8013c6:	ff 75 08             	pushl  0x8(%ebp)
  8013c9:	e8 c4 f9 ff ff       	call   800d92 <strlen>
  8013ce:	83 c4 04             	add    $0x4,%esp
  8013d1:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  8013d4:	ff 75 0c             	pushl  0xc(%ebp)
  8013d7:	e8 b6 f9 ff ff       	call   800d92 <strlen>
  8013dc:	83 c4 04             	add    $0x4,%esp
  8013df:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  8013e2:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8013e9:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8013f0:	eb 17                	jmp    801409 <strcconcat+0x49>
		final[s] = str1[s] ;
  8013f2:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8013f5:	8b 45 10             	mov    0x10(%ebp),%eax
  8013f8:	01 c2                	add    %eax,%edx
  8013fa:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8013fd:	8b 45 08             	mov    0x8(%ebp),%eax
  801400:	01 c8                	add    %ecx,%eax
  801402:	8a 00                	mov    (%eax),%al
  801404:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801406:	ff 45 fc             	incl   -0x4(%ebp)
  801409:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80140c:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80140f:	7c e1                	jl     8013f2 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801411:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801418:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  80141f:	eb 1f                	jmp    801440 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801421:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801424:	8d 50 01             	lea    0x1(%eax),%edx
  801427:	89 55 fc             	mov    %edx,-0x4(%ebp)
  80142a:	89 c2                	mov    %eax,%edx
  80142c:	8b 45 10             	mov    0x10(%ebp),%eax
  80142f:	01 c2                	add    %eax,%edx
  801431:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801434:	8b 45 0c             	mov    0xc(%ebp),%eax
  801437:	01 c8                	add    %ecx,%eax
  801439:	8a 00                	mov    (%eax),%al
  80143b:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  80143d:	ff 45 f8             	incl   -0x8(%ebp)
  801440:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801443:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801446:	7c d9                	jl     801421 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801448:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80144b:	8b 45 10             	mov    0x10(%ebp),%eax
  80144e:	01 d0                	add    %edx,%eax
  801450:	c6 00 00             	movb   $0x0,(%eax)
}
  801453:	90                   	nop
  801454:	c9                   	leave  
  801455:	c3                   	ret    

00801456 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801456:	55                   	push   %ebp
  801457:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801459:	8b 45 14             	mov    0x14(%ebp),%eax
  80145c:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801462:	8b 45 14             	mov    0x14(%ebp),%eax
  801465:	8b 00                	mov    (%eax),%eax
  801467:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80146e:	8b 45 10             	mov    0x10(%ebp),%eax
  801471:	01 d0                	add    %edx,%eax
  801473:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801479:	eb 0c                	jmp    801487 <strsplit+0x31>
			*string++ = 0;
  80147b:	8b 45 08             	mov    0x8(%ebp),%eax
  80147e:	8d 50 01             	lea    0x1(%eax),%edx
  801481:	89 55 08             	mov    %edx,0x8(%ebp)
  801484:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801487:	8b 45 08             	mov    0x8(%ebp),%eax
  80148a:	8a 00                	mov    (%eax),%al
  80148c:	84 c0                	test   %al,%al
  80148e:	74 18                	je     8014a8 <strsplit+0x52>
  801490:	8b 45 08             	mov    0x8(%ebp),%eax
  801493:	8a 00                	mov    (%eax),%al
  801495:	0f be c0             	movsbl %al,%eax
  801498:	50                   	push   %eax
  801499:	ff 75 0c             	pushl  0xc(%ebp)
  80149c:	e8 83 fa ff ff       	call   800f24 <strchr>
  8014a1:	83 c4 08             	add    $0x8,%esp
  8014a4:	85 c0                	test   %eax,%eax
  8014a6:	75 d3                	jne    80147b <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  8014a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8014ab:	8a 00                	mov    (%eax),%al
  8014ad:	84 c0                	test   %al,%al
  8014af:	74 5a                	je     80150b <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  8014b1:	8b 45 14             	mov    0x14(%ebp),%eax
  8014b4:	8b 00                	mov    (%eax),%eax
  8014b6:	83 f8 0f             	cmp    $0xf,%eax
  8014b9:	75 07                	jne    8014c2 <strsplit+0x6c>
		{
			return 0;
  8014bb:	b8 00 00 00 00       	mov    $0x0,%eax
  8014c0:	eb 66                	jmp    801528 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  8014c2:	8b 45 14             	mov    0x14(%ebp),%eax
  8014c5:	8b 00                	mov    (%eax),%eax
  8014c7:	8d 48 01             	lea    0x1(%eax),%ecx
  8014ca:	8b 55 14             	mov    0x14(%ebp),%edx
  8014cd:	89 0a                	mov    %ecx,(%edx)
  8014cf:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8014d6:	8b 45 10             	mov    0x10(%ebp),%eax
  8014d9:	01 c2                	add    %eax,%edx
  8014db:	8b 45 08             	mov    0x8(%ebp),%eax
  8014de:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  8014e0:	eb 03                	jmp    8014e5 <strsplit+0x8f>
			string++;
  8014e2:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  8014e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8014e8:	8a 00                	mov    (%eax),%al
  8014ea:	84 c0                	test   %al,%al
  8014ec:	74 8b                	je     801479 <strsplit+0x23>
  8014ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8014f1:	8a 00                	mov    (%eax),%al
  8014f3:	0f be c0             	movsbl %al,%eax
  8014f6:	50                   	push   %eax
  8014f7:	ff 75 0c             	pushl  0xc(%ebp)
  8014fa:	e8 25 fa ff ff       	call   800f24 <strchr>
  8014ff:	83 c4 08             	add    $0x8,%esp
  801502:	85 c0                	test   %eax,%eax
  801504:	74 dc                	je     8014e2 <strsplit+0x8c>
			string++;
	}
  801506:	e9 6e ff ff ff       	jmp    801479 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  80150b:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  80150c:	8b 45 14             	mov    0x14(%ebp),%eax
  80150f:	8b 00                	mov    (%eax),%eax
  801511:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801518:	8b 45 10             	mov    0x10(%ebp),%eax
  80151b:	01 d0                	add    %edx,%eax
  80151d:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801523:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801528:	c9                   	leave  
  801529:	c3                   	ret    

0080152a <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  80152a:	55                   	push   %ebp
  80152b:	89 e5                	mov    %esp,%ebp
  80152d:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801530:	8b 45 08             	mov    0x8(%ebp),%eax
  801533:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801536:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80153d:	eb 4a                	jmp    801589 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  80153f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801542:	8b 45 08             	mov    0x8(%ebp),%eax
  801545:	01 c2                	add    %eax,%edx
  801547:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80154a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80154d:	01 c8                	add    %ecx,%eax
  80154f:	8a 00                	mov    (%eax),%al
  801551:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801553:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801556:	8b 45 0c             	mov    0xc(%ebp),%eax
  801559:	01 d0                	add    %edx,%eax
  80155b:	8a 00                	mov    (%eax),%al
  80155d:	3c 40                	cmp    $0x40,%al
  80155f:	7e 25                	jle    801586 <str2lower+0x5c>
  801561:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801564:	8b 45 0c             	mov    0xc(%ebp),%eax
  801567:	01 d0                	add    %edx,%eax
  801569:	8a 00                	mov    (%eax),%al
  80156b:	3c 5a                	cmp    $0x5a,%al
  80156d:	7f 17                	jg     801586 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  80156f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801572:	8b 45 08             	mov    0x8(%ebp),%eax
  801575:	01 d0                	add    %edx,%eax
  801577:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80157a:	8b 55 08             	mov    0x8(%ebp),%edx
  80157d:	01 ca                	add    %ecx,%edx
  80157f:	8a 12                	mov    (%edx),%dl
  801581:	83 c2 20             	add    $0x20,%edx
  801584:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801586:	ff 45 fc             	incl   -0x4(%ebp)
  801589:	ff 75 0c             	pushl  0xc(%ebp)
  80158c:	e8 01 f8 ff ff       	call   800d92 <strlen>
  801591:	83 c4 04             	add    $0x4,%esp
  801594:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801597:	7f a6                	jg     80153f <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801599:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80159c:	c9                   	leave  
  80159d:	c3                   	ret    

0080159e <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  80159e:	55                   	push   %ebp
  80159f:	89 e5                	mov    %esp,%ebp
  8015a1:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  8015a4:	a1 10 40 80 00       	mov    0x804010,%eax
  8015a9:	85 c0                	test   %eax,%eax
  8015ab:	74 2d                	je     8015da <uheap_init+0x3c>
	{
		buddy_init();
  8015ad:	e8 3c 0d 00 00       	call   8022ee <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  8015b2:	e8 e6 0b 00 00       	call   80219d <sys_get_uheap_strategy>
  8015b7:	a3 48 40 80 00       	mov    %eax,0x804048
		uheapPageAllocStart = USER_HEAP_START;
  8015bc:	c7 05 20 41 80 00 00 	movl   $0x80000000,0x804120
  8015c3:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  8015c6:	c7 05 4c 40 80 00 00 	movl   $0x80000000,0x80404c
  8015cd:	00 00 80 
		__firstTimeFlag = 0;
  8015d0:	c7 05 10 40 80 00 00 	movl   $0x0,0x804010
  8015d7:	00 00 00 
	}
}
  8015da:	90                   	nop
  8015db:	c9                   	leave  
  8015dc:	c3                   	ret    

008015dd <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  8015dd:	55                   	push   %ebp
  8015de:	89 e5                	mov    %esp,%ebp
  8015e0:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  8015e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8015e6:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  8015e9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8015ec:	05 00 00 00 80       	add    $0x80000000,%eax
  8015f1:	c1 e8 0c             	shr    $0xc,%eax
  8015f4:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  8015f7:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8015fa:	c9                   	leave  
  8015fb:	c3                   	ret    

008015fc <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  8015fc:	55                   	push   %ebp
  8015fd:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  8015ff:	8b 45 08             	mov    0x8(%ebp),%eax
  801602:	05 00 00 08 00       	add    $0x80000,%eax
  801607:	c1 e0 0c             	shl    $0xc,%eax
}
  80160a:	5d                   	pop    %ebp
  80160b:	c3                   	ret    

0080160c <uremgap>:

void uremgap(uint32 curgap)
{
  80160c:	55                   	push   %ebp
  80160d:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  80160f:	8b 45 08             	mov    0x8(%ebp),%eax
  801612:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801619:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  80161e:	74 1d                	je     80163d <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  801620:	8b 45 08             	mov    0x8(%ebp),%eax
  801623:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  80162a:	8b 55 08             	mov    0x8(%ebp),%edx
  80162d:	8b 14 95 80 41 90 00 	mov    0x904180(,%edx,4),%edx
  801634:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)
  80163b:	eb 0f                	jmp    80164c <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  80163d:	8b 45 08             	mov    0x8(%ebp),%eax
  801640:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801647:	a3 0c 40 80 00       	mov    %eax,0x80400c

    if (uprev[curgap] != UMAXXING)
  80164c:	8b 45 08             	mov    0x8(%ebp),%eax
  80164f:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801656:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  80165b:	74 1d                	je     80167a <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  80165d:	8b 45 08             	mov    0x8(%ebp),%eax
  801660:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801667:	8b 55 08             	mov    0x8(%ebp),%edx
  80166a:	8b 14 95 60 41 88 00 	mov    0x884160(,%edx,4),%edx
  801671:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
  801678:	eb 0f                	jmp    801689 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  80167a:	8b 45 08             	mov    0x8(%ebp),%eax
  80167d:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801684:	a3 08 40 80 00       	mov    %eax,0x804008

    unext[curgap] = UMAXXING;
  801689:	8b 45 08             	mov    0x8(%ebp),%eax
  80168c:	c7 04 85 60 41 88 00 	movl   $0xa0000000,0x884160(,%eax,4)
  801693:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  801697:	8b 45 08             	mov    0x8(%ebp),%eax
  80169a:	c7 04 85 80 41 90 00 	movl   $0xa0000000,0x904180(,%eax,4)
  8016a1:	00 00 00 a0 
}
  8016a5:	90                   	nop
  8016a6:	5d                   	pop    %ebp
  8016a7:	c3                   	ret    

008016a8 <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  8016a8:	55                   	push   %ebp
  8016a9:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  8016ab:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016ae:	8b 55 08             	mov    0x8(%ebp),%edx
  8016b1:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)

    if (idxafter == UMAXXING)
  8016b8:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  8016bf:	75 1a                	jne    8016db <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  8016c1:	8b 15 08 40 80 00    	mov    0x804008,%edx
  8016c7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016ca:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
        UFirstGap = curgap;
  8016d1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016d4:	a3 08 40 80 00       	mov    %eax,0x804008
  8016d9:	eb 21                	jmp    8016fc <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  8016db:	8b 45 08             	mov    0x8(%ebp),%eax
  8016de:	8b 14 85 60 41 88 00 	mov    0x884160(,%eax,4),%edx
  8016e5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016e8:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
        unext[idxafter] = curgap;
  8016ef:	8b 45 08             	mov    0x8(%ebp),%eax
  8016f2:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016f5:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  8016fc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016ff:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801706:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  80170b:	74 16                	je     801723 <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  80170d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801710:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801717:	8b 55 0c             	mov    0xc(%ebp),%edx
  80171a:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)
    else
        ULastGap = curgap;
}
  801721:	eb 08                	jmp    80172b <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  801723:	8b 45 0c             	mov    0xc(%ebp),%eax
  801726:	a3 0c 40 80 00       	mov    %eax,0x80400c
}
  80172b:	90                   	nop
  80172c:	5d                   	pop    %ebp
  80172d:	c3                   	ret    

0080172e <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  80172e:	55                   	push   %ebp
  80172f:	89 e5                	mov    %esp,%ebp
  801731:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  801734:	83 ec 0c             	sub    $0xc,%esp
  801737:	68 00 10 00 00       	push   $0x1000
  80173c:	e8 6a 00 00 00       	call   8017ab <malloc>
  801741:	83 c4 10             	add    $0x10,%esp
  801744:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  801747:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80174b:	75 07                	jne    801754 <create_buddy_space+0x26>
  80174d:	b8 00 00 00 00       	mov    $0x0,%eax
  801752:	eb 22                	jmp    801776 <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  801754:	83 ec 0c             	sub    $0xc,%esp
  801757:	ff 75 f4             	pushl  -0xc(%ebp)
  80175a:	e8 7e fe ff ff       	call   8015dd <ugetindex>
  80175f:	83 c4 10             	add    $0x10,%esp
  801762:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  801765:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801768:	c7 04 85 a0 41 98 00 	movl   $0x1,0x9841a0(,%eax,4)
  80176f:	01 00 00 00 
	return va;
  801773:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801776:	c9                   	leave  
  801777:	c3                   	ret    

00801778 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  801778:	55                   	push   %ebp
  801779:	89 e5                	mov    %esp,%ebp
  80177b:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  80177e:	ff 75 08             	pushl  0x8(%ebp)
  801781:	e8 57 fe ff ff       	call   8015dd <ugetindex>
  801786:	83 c4 04             	add    $0x4,%esp
  801789:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  80178c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80178f:	c7 04 85 a0 41 98 00 	movl   $0x0,0x9841a0(,%eax,4)
  801796:	00 00 00 00 
	free(va);
  80179a:	83 ec 0c             	sub    $0xc,%esp
  80179d:	ff 75 08             	pushl  0x8(%ebp)
  8017a0:	e8 50 02 00 00       	call   8019f5 <free>
  8017a5:	83 c4 10             	add    $0x10,%esp
}
  8017a8:	90                   	nop
  8017a9:	c9                   	leave  
  8017aa:	c3                   	ret    

008017ab <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  8017ab:	55                   	push   %ebp
  8017ac:	89 e5                	mov    %esp,%ebp
  8017ae:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8017b1:	e8 e8 fd ff ff       	call   80159e <uheap_init>
	if (size == 0) return NULL ;
  8017b6:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8017ba:	75 0a                	jne    8017c6 <malloc+0x1b>
  8017bc:	b8 00 00 00 00       	mov    $0x0,%eax
  8017c1:	e9 2d 02 00 00       	jmp    8019f3 <malloc+0x248>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  8017c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8017c9:	83 c0 0a             	add    $0xa,%eax
  8017cc:	3d 00 08 00 00       	cmp    $0x800,%eax
  8017d1:	77 13                	ja     8017e6 <malloc+0x3b>
  8017d3:	83 ec 0c             	sub    $0xc,%esp
  8017d6:	ff 75 08             	pushl  0x8(%ebp)
  8017d9:	e8 ca 0b 00 00       	call   8023a8 <alloc_block>
  8017de:	83 c4 10             	add    $0x10,%esp
  8017e1:	e9 0d 02 00 00       	jmp    8019f3 <malloc+0x248>
	size = ROUNDUP(size, PAGE_SIZE);
  8017e6:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  8017ed:	8b 55 08             	mov    0x8(%ebp),%edx
  8017f0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8017f3:	01 d0                	add    %edx,%eax
  8017f5:	48                   	dec    %eax
  8017f6:	89 45 e8             	mov    %eax,-0x18(%ebp)
  8017f9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8017fc:	ba 00 00 00 00       	mov    $0x0,%edx
  801801:	f7 75 ec             	divl   -0x14(%ebp)
  801804:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801807:	29 d0                	sub    %edx,%eax
  801809:	89 45 08             	mov    %eax,0x8(%ebp)
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  80180c:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  801813:	76 0a                	jbe    80181f <malloc+0x74>
  801815:	b8 00 00 00 00       	mov    $0x0,%eax
  80181a:	e9 d4 01 00 00       	jmp    8019f3 <malloc+0x248>
	uint32 cur, mx = UMAXXING;
  80181f:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801826:	a1 08 40 80 00       	mov    0x804008,%eax
  80182b:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80182e:	eb 4b                	jmp    80187b <malloc+0xd0>
	{
		if(usz[cur] == size){
  801830:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801833:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  80183a:	3b 45 08             	cmp    0x8(%ebp),%eax
  80183d:	75 08                	jne    801847 <malloc+0x9c>
			mx = cur;
  80183f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801842:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  801845:	eb 3d                	jmp    801884 <malloc+0xd9>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  801847:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  80184e:	74 18                	je     801868 <malloc+0xbd>
  801850:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801853:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  80185a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80185d:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801864:	39 c2                	cmp    %eax,%edx
  801866:	73 06                	jae    80186e <malloc+0xc3>
  801868:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80186b:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	size = ROUNDUP(size, PAGE_SIZE);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  80186e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801871:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801878:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80187b:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801882:	75 ac                	jne    801830 <malloc+0x85>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  801884:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  80188b:	0f 84 a3 00 00 00    	je     801934 <malloc+0x189>
  801891:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801894:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  80189b:	3b 45 08             	cmp    0x8(%ebp),%eax
  80189e:	0f 86 90 00 00 00    	jbe    801934 <malloc+0x189>
		uint32 ret = ugetaddr(mx);
  8018a4:	83 ec 0c             	sub    $0xc,%esp
  8018a7:	ff 75 f0             	pushl  -0x10(%ebp)
  8018aa:	e8 4d fd ff ff       	call   8015fc <ugetaddr>
  8018af:	83 c4 10             	add    $0x10,%esp
  8018b2:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  8018b5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018b8:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8018bf:	2b 45 08             	sub    0x8(%ebp),%eax
  8018c2:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  8018c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8018c8:	c1 e8 0c             	shr    $0xc,%eax
  8018cb:	89 c2                	mov    %eax,%edx
  8018cd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018d0:	01 d0                	add    %edx,%eax
  8018d2:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  8018d5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018d8:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  8018df:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  8018e2:	83 ec 0c             	sub    $0xc,%esp
  8018e5:	ff 75 f0             	pushl  -0x10(%ebp)
  8018e8:	e8 1f fd ff ff       	call   80160c <uremgap>
  8018ed:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  8018f0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018f3:	8b 55 08             	mov    0x8(%ebp),%edx
  8018f6:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		usz[newadd] = newsz;
  8018fd:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801900:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801903:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		uaddgap(prv, newadd);
  80190a:	83 ec 08             	sub    $0x8,%esp
  80190d:	ff 75 dc             	pushl  -0x24(%ebp)
  801910:	ff 75 d8             	pushl  -0x28(%ebp)
  801913:	e8 90 fd ff ff       	call   8016a8 <uaddgap>
  801918:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  80191b:	83 ec 08             	sub    $0x8,%esp
  80191e:	ff 75 08             	pushl  0x8(%ebp)
  801921:	ff 75 e4             	pushl  -0x1c(%ebp)
  801924:	e8 a9 09 00 00       	call   8022d2 <sys_allocate_user_mem>
  801929:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  80192c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80192f:	e9 bf 00 00 00       	jmp    8019f3 <malloc+0x248>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  801934:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  80193b:	74 51                	je     80198e <malloc+0x1e3>
  80193d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801940:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801947:	3b 45 08             	cmp    0x8(%ebp),%eax
  80194a:	75 42                	jne    80198e <malloc+0x1e3>
		uint32 ret = ugetaddr(mx);
  80194c:	83 ec 0c             	sub    $0xc,%esp
  80194f:	ff 75 f0             	pushl  -0x10(%ebp)
  801952:	e8 a5 fc ff ff       	call   8015fc <ugetaddr>
  801957:	83 c4 10             	add    $0x10,%esp
  80195a:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  80195d:	83 ec 0c             	sub    $0xc,%esp
  801960:	ff 75 f0             	pushl  -0x10(%ebp)
  801963:	e8 a4 fc ff ff       	call   80160c <uremgap>
  801968:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  80196b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80196e:	8b 55 08             	mov    0x8(%ebp),%edx
  801971:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		sys_allocate_user_mem(ret, size);
  801978:	83 ec 08             	sub    $0x8,%esp
  80197b:	ff 75 08             	pushl  0x8(%ebp)
  80197e:	ff 75 d4             	pushl  -0x2c(%ebp)
  801981:	e8 4c 09 00 00       	call   8022d2 <sys_allocate_user_mem>
  801986:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801989:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80198c:	eb 65                	jmp    8019f3 <malloc+0x248>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  80198e:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801993:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801998:	29 c2                	sub    %eax,%edx
  80199a:	89 d0                	mov    %edx,%eax
  80199c:	3b 45 08             	cmp    0x8(%ebp),%eax
  80199f:	73 07                	jae    8019a8 <malloc+0x1fd>
  8019a1:	b8 00 00 00 00       	mov    $0x0,%eax
  8019a6:	eb 4b                	jmp    8019f3 <malloc+0x248>
		uint32 ret = uheapPageAllocBreak;
  8019a8:	a1 4c 40 80 00       	mov    0x80404c,%eax
  8019ad:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  8019b0:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8019b3:	83 ec 0c             	sub    $0xc,%esp
  8019b6:	50                   	push   %eax
  8019b7:	e8 21 fc ff ff       	call   8015dd <ugetindex>
  8019bc:	83 c4 10             	add    $0x10,%esp
  8019bf:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  8019c2:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8019c5:	8b 55 08             	mov    0x8(%ebp),%edx
  8019c8:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		uheapPageAllocBreak += size;
  8019cf:	8b 15 4c 40 80 00    	mov    0x80404c,%edx
  8019d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8019d8:	01 d0                	add    %edx,%eax
  8019da:	a3 4c 40 80 00       	mov    %eax,0x80404c
		sys_allocate_user_mem(ret, size);
  8019df:	83 ec 08             	sub    $0x8,%esp
  8019e2:	ff 75 08             	pushl  0x8(%ebp)
  8019e5:	ff 75 d0             	pushl  -0x30(%ebp)
  8019e8:	e8 e5 08 00 00       	call   8022d2 <sys_allocate_user_mem>
  8019ed:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8019f0:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  8019f3:	c9                   	leave  
  8019f4:	c3                   	ret    

008019f5 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  8019f5:	55                   	push   %ebp
  8019f6:	89 e5                	mov    %esp,%ebp
  8019f8:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  8019fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8019fe:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801a01:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801a04:	85 c0                	test   %eax,%eax
  801a06:	0f 89 fd 01 00 00    	jns    801c09 <free+0x214>
  801a0c:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801a11:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  801a14:	0f 83 ef 01 00 00    	jae    801c09 <free+0x214>
  801a1a:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801a1e:	0f 84 e5 01 00 00    	je     801c09 <free+0x214>
	uint32 index = ugetindex((void*)va);
  801a24:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801a27:	50                   	push   %eax
  801a28:	e8 b0 fb ff ff       	call   8015dd <ugetindex>
  801a2d:	83 c4 04             	add    $0x4,%esp
  801a30:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  801a33:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a36:	8b 04 85 a0 41 98 00 	mov    0x9841a0(,%eax,4),%eax
  801a3d:	85 c0                	test   %eax,%eax
  801a3f:	74 13                	je     801a54 <free+0x5f>
		free_block(virtual_address);
  801a41:	83 ec 0c             	sub    $0xc,%esp
  801a44:	ff 75 08             	pushl  0x8(%ebp)
  801a47:	e8 12 0e 00 00       	call   80285e <free_block>
  801a4c:	83 c4 10             	add    $0x10,%esp
		return;
  801a4f:	e9 b9 01 00 00       	jmp    801c0d <free+0x218>
	}
	uint32 size = usz[index];
  801a54:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a57:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801a5e:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  801a61:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a64:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  801a67:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801a6e:	a1 08 40 80 00       	mov    0x804008,%eax
  801a73:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801a76:	eb 1b                	jmp    801a93 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  801a78:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a7b:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801a7e:	73 1e                	jae    801a9e <free+0xa9>
  801a80:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a83:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801a86:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a89:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801a90:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801a93:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801a9a:	75 dc                	jne    801a78 <free+0x83>
  801a9c:	eb 01                	jmp    801a9f <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  801a9e:	90                   	nop
	}
	uaddgap(insertidx, cur);
  801a9f:	83 ec 08             	sub    $0x8,%esp
  801aa2:	ff 75 e0             	pushl  -0x20(%ebp)
  801aa5:	ff 75 f0             	pushl  -0x10(%ebp)
  801aa8:	e8 fb fb ff ff       	call   8016a8 <uaddgap>
  801aad:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  801ab0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ab3:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801aba:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  801abd:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ac0:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801ac7:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  801aca:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  801ad1:	74 55                	je     801b28 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  801ad3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ad6:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801add:	c1 e8 0c             	shr    $0xc,%eax
  801ae0:	89 c2                	mov    %eax,%edx
  801ae2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ae5:	01 d0                	add    %edx,%eax
  801ae7:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801aea:	75 3c                	jne    801b28 <free+0x133>
			usz[cur] += usz[nxt];
  801aec:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801aef:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  801af6:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801af9:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801b00:	01 c2                	add    %eax,%edx
  801b02:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b05:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
			usz[nxt] = 0;
  801b0c:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801b0f:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801b16:	00 00 00 00 
			uremgap(nxt);
  801b1a:	83 ec 0c             	sub    $0xc,%esp
  801b1d:	ff 75 dc             	pushl  -0x24(%ebp)
  801b20:	e8 e7 fa ff ff       	call   80160c <uremgap>
  801b25:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  801b28:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  801b2f:	74 5b                	je     801b8c <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  801b31:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b34:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801b3b:	c1 e8 0c             	shr    $0xc,%eax
  801b3e:	89 c2                	mov    %eax,%edx
  801b40:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b43:	01 d0                	add    %edx,%eax
  801b45:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801b48:	75 42                	jne    801b8c <free+0x197>
			usz[prv] += usz[cur];
  801b4a:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b4d:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  801b54:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b57:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801b5e:	01 c2                	add    %eax,%edx
  801b60:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b63:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
			usz[cur] = 0;
  801b6a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b6d:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801b74:	00 00 00 00 
			uremgap(cur);
  801b78:	83 ec 0c             	sub    $0xc,%esp
  801b7b:	ff 75 e0             	pushl  -0x20(%ebp)
  801b7e:	e8 89 fa ff ff       	call   80160c <uremgap>
  801b83:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  801b86:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b89:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  801b8c:	83 ec 08             	sub    $0x8,%esp
  801b8f:	ff 75 e4             	pushl  -0x1c(%ebp)
  801b92:	ff 75 ec             	pushl  -0x14(%ebp)
  801b95:	e8 1c 07 00 00       	call   8022b6 <sys_free_user_mem>
  801b9a:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  801b9d:	eb 5c                	jmp    801bfb <free+0x206>
		uint32 tmp = ULastGap;
  801b9f:	a1 0c 40 80 00       	mov    0x80400c,%eax
  801ba4:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  801ba7:	83 ec 0c             	sub    $0xc,%esp
  801baa:	ff 75 d4             	pushl  -0x2c(%ebp)
  801bad:	e8 4a fa ff ff       	call   8015fc <ugetaddr>
  801bb2:	83 c4 10             	add    $0x10,%esp
  801bb5:	89 c2                	mov    %eax,%edx
  801bb7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801bba:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801bc1:	01 c2                	add    %eax,%edx
  801bc3:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801bc8:	39 c2                	cmp    %eax,%edx
  801bca:	75 40                	jne    801c0c <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  801bcc:	83 ec 0c             	sub    $0xc,%esp
  801bcf:	ff 75 d4             	pushl  -0x2c(%ebp)
  801bd2:	e8 25 fa ff ff       	call   8015fc <ugetaddr>
  801bd7:	83 c4 10             	add    $0x10,%esp
  801bda:	a3 4c 40 80 00       	mov    %eax,0x80404c
		uremgap(tmp);
  801bdf:	83 ec 0c             	sub    $0xc,%esp
  801be2:	ff 75 d4             	pushl  -0x2c(%ebp)
  801be5:	e8 22 fa ff ff       	call   80160c <uremgap>
  801bea:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  801bed:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801bf0:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801bf7:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  801bfb:	a1 0c 40 80 00       	mov    0x80400c,%eax
  801c00:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801c05:	75 98                	jne    801b9f <free+0x1aa>
  801c07:	eb 04                	jmp    801c0d <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801c09:	90                   	nop
  801c0a:	eb 01                	jmp    801c0d <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  801c0c:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  801c0d:	c9                   	leave  
  801c0e:	c3                   	ret    

00801c0f <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  801c0f:	55                   	push   %ebp
  801c10:	89 e5                	mov    %esp,%ebp
  801c12:	83 ec 38             	sub    $0x38,%esp
  801c15:	8b 45 10             	mov    0x10(%ebp),%eax
  801c18:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801c1b:	e8 7e f9 ff ff       	call   80159e <uheap_init>
	if (size == 0) return NULL ;
  801c20:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801c24:	75 0a                	jne    801c30 <smalloc+0x21>
  801c26:	b8 00 00 00 00       	mov    $0x0,%eax
  801c2b:	e9 87 00 00 00       	jmp    801cb7 <smalloc+0xa8>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  801c30:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  801c37:	8b 55 0c             	mov    0xc(%ebp),%edx
  801c3a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c3d:	01 d0                	add    %edx,%eax
  801c3f:	48                   	dec    %eax
  801c40:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801c43:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c46:	ba 00 00 00 00       	mov    $0x0,%edx
  801c4b:	f7 75 f4             	divl   -0xc(%ebp)
  801c4e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c51:	29 d0                	sub    %edx,%eax
  801c53:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  801c56:	83 ec 0c             	sub    $0xc,%esp
  801c59:	ff 75 ec             	pushl  -0x14(%ebp)
  801c5c:	e8 4a fb ff ff       	call   8017ab <malloc>
  801c61:	83 c4 10             	add    $0x10,%esp
  801c64:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  801c67:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801c6b:	75 07                	jne    801c74 <smalloc+0x65>
  801c6d:	b8 00 00 00 00       	mov    $0x0,%eax
  801c72:	eb 43                	jmp    801cb7 <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  801c74:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  801c78:	ff 75 e8             	pushl  -0x18(%ebp)
  801c7b:	50                   	push   %eax
  801c7c:	ff 75 0c             	pushl  0xc(%ebp)
  801c7f:	ff 75 08             	pushl  0x8(%ebp)
  801c82:	e8 eb 02 00 00       	call   801f72 <sys_create_shared_object>
  801c87:	83 c4 10             	add    $0x10,%esp
  801c8a:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  801c8d:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  801c91:	74 0c                	je     801c9f <smalloc+0x90>
  801c93:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  801c97:	74 06                	je     801c9f <smalloc+0x90>
  801c99:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  801c9d:	75 15                	jne    801cb4 <smalloc+0xa5>
		free(va);
  801c9f:	83 ec 0c             	sub    $0xc,%esp
  801ca2:	ff 75 e8             	pushl  -0x18(%ebp)
  801ca5:	e8 4b fd ff ff       	call   8019f5 <free>
  801caa:	83 c4 10             	add    $0x10,%esp
		return NULL;
  801cad:	b8 00 00 00 00       	mov    $0x0,%eax
  801cb2:	eb 03                	jmp    801cb7 <smalloc+0xa8>
	}
	return va;
  801cb4:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  801cb7:	c9                   	leave  
  801cb8:	c3                   	ret    

00801cb9 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  801cb9:	55                   	push   %ebp
  801cba:	89 e5                	mov    %esp,%ebp
  801cbc:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801cbf:	e8 da f8 ff ff       	call   80159e <uheap_init>
	//==============================================================
	int size = 0;
  801cc4:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  801ccb:	8b 45 08             	mov    0x8(%ebp),%eax
  801cce:	83 ec 04             	sub    $0x4,%esp
  801cd1:	8d 55 e0             	lea    -0x20(%ebp),%edx
  801cd4:	52                   	push   %edx
  801cd5:	ff 75 0c             	pushl  0xc(%ebp)
  801cd8:	50                   	push   %eax
  801cd9:	e8 be 02 00 00       	call   801f9c <sys_get_share_info>
  801cde:	83 c4 10             	add    $0x10,%esp
  801ce1:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  801ce4:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  801ce8:	75 07                	jne    801cf1 <sget+0x38>
  801cea:	b8 00 00 00 00       	mov    $0x0,%eax
  801cef:	eb 6b                	jmp    801d5c <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  801cf1:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  801cf8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801cfb:	89 c2                	mov    %eax,%edx
  801cfd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d00:	01 d0                	add    %edx,%eax
  801d02:	48                   	dec    %eax
  801d03:	89 45 ec             	mov    %eax,-0x14(%ebp)
  801d06:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801d09:	ba 00 00 00 00       	mov    $0x0,%edx
  801d0e:	f7 75 f0             	divl   -0x10(%ebp)
  801d11:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801d14:	29 d0                	sub    %edx,%eax
  801d16:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  801d19:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801d1c:	83 ec 0c             	sub    $0xc,%esp
  801d1f:	50                   	push   %eax
  801d20:	e8 86 fa ff ff       	call   8017ab <malloc>
  801d25:	83 c4 10             	add    $0x10,%esp
  801d28:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  801d2b:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801d2f:	75 07                	jne    801d38 <sget+0x7f>
  801d31:	b8 00 00 00 00       	mov    $0x0,%eax
  801d36:	eb 24                	jmp    801d5c <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  801d38:	83 ec 08             	sub    $0x8,%esp
  801d3b:	ff 75 e8             	pushl  -0x18(%ebp)
  801d3e:	ff 75 f4             	pushl  -0xc(%ebp)
  801d41:	e8 74 02 00 00       	call   801fba <sys_get_shared_object>
  801d46:	83 c4 10             	add    $0x10,%esp
  801d49:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  801d4c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801d50:	75 05                	jne    801d57 <sget+0x9e>
  801d52:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d55:	eb 05                	jmp    801d5c <sget+0xa3>
	else return NULL;
  801d57:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801d5c:	c9                   	leave  
  801d5d:	c3                   	ret    

00801d5e <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  801d5e:	55                   	push   %ebp
  801d5f:	89 e5                	mov    %esp,%ebp
  801d61:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  801d64:	83 ec 04             	sub    $0x4,%esp
  801d67:	68 28 38 80 00       	push   $0x803828
  801d6c:	68 0f 01 00 00       	push   $0x10f
  801d71:	68 4c 38 80 00       	push   $0x80384c
  801d76:	e8 70 e6 ff ff       	call   8003eb <_panic>

00801d7b <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801d7b:	55                   	push   %ebp
  801d7c:	89 e5                	mov    %esp,%ebp
  801d7e:	57                   	push   %edi
  801d7f:	56                   	push   %esi
  801d80:	53                   	push   %ebx
  801d81:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801d84:	8b 45 08             	mov    0x8(%ebp),%eax
  801d87:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d8a:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801d8d:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801d90:	8b 7d 18             	mov    0x18(%ebp),%edi
  801d93:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801d96:	cd 30                	int    $0x30
  801d98:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801d9b:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801d9e:	83 c4 10             	add    $0x10,%esp
  801da1:	5b                   	pop    %ebx
  801da2:	5e                   	pop    %esi
  801da3:	5f                   	pop    %edi
  801da4:	5d                   	pop    %ebp
  801da5:	c3                   	ret    

00801da6 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801da6:	55                   	push   %ebp
  801da7:	89 e5                	mov    %esp,%ebp
  801da9:	83 ec 04             	sub    $0x4,%esp
  801dac:	8b 45 10             	mov    0x10(%ebp),%eax
  801daf:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801db2:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801db5:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801db9:	8b 45 08             	mov    0x8(%ebp),%eax
  801dbc:	6a 00                	push   $0x0
  801dbe:	51                   	push   %ecx
  801dbf:	52                   	push   %edx
  801dc0:	ff 75 0c             	pushl  0xc(%ebp)
  801dc3:	50                   	push   %eax
  801dc4:	6a 00                	push   $0x0
  801dc6:	e8 b0 ff ff ff       	call   801d7b <syscall>
  801dcb:	83 c4 18             	add    $0x18,%esp
}
  801dce:	90                   	nop
  801dcf:	c9                   	leave  
  801dd0:	c3                   	ret    

00801dd1 <sys_cgetc>:

int
sys_cgetc(void)
{
  801dd1:	55                   	push   %ebp
  801dd2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801dd4:	6a 00                	push   $0x0
  801dd6:	6a 00                	push   $0x0
  801dd8:	6a 00                	push   $0x0
  801dda:	6a 00                	push   $0x0
  801ddc:	6a 00                	push   $0x0
  801dde:	6a 02                	push   $0x2
  801de0:	e8 96 ff ff ff       	call   801d7b <syscall>
  801de5:	83 c4 18             	add    $0x18,%esp
}
  801de8:	c9                   	leave  
  801de9:	c3                   	ret    

00801dea <sys_lock_cons>:

void sys_lock_cons(void)
{
  801dea:	55                   	push   %ebp
  801deb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801ded:	6a 00                	push   $0x0
  801def:	6a 00                	push   $0x0
  801df1:	6a 00                	push   $0x0
  801df3:	6a 00                	push   $0x0
  801df5:	6a 00                	push   $0x0
  801df7:	6a 03                	push   $0x3
  801df9:	e8 7d ff ff ff       	call   801d7b <syscall>
  801dfe:	83 c4 18             	add    $0x18,%esp
}
  801e01:	90                   	nop
  801e02:	c9                   	leave  
  801e03:	c3                   	ret    

00801e04 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801e04:	55                   	push   %ebp
  801e05:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801e07:	6a 00                	push   $0x0
  801e09:	6a 00                	push   $0x0
  801e0b:	6a 00                	push   $0x0
  801e0d:	6a 00                	push   $0x0
  801e0f:	6a 00                	push   $0x0
  801e11:	6a 04                	push   $0x4
  801e13:	e8 63 ff ff ff       	call   801d7b <syscall>
  801e18:	83 c4 18             	add    $0x18,%esp
}
  801e1b:	90                   	nop
  801e1c:	c9                   	leave  
  801e1d:	c3                   	ret    

00801e1e <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801e1e:	55                   	push   %ebp
  801e1f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801e21:	8b 55 0c             	mov    0xc(%ebp),%edx
  801e24:	8b 45 08             	mov    0x8(%ebp),%eax
  801e27:	6a 00                	push   $0x0
  801e29:	6a 00                	push   $0x0
  801e2b:	6a 00                	push   $0x0
  801e2d:	52                   	push   %edx
  801e2e:	50                   	push   %eax
  801e2f:	6a 08                	push   $0x8
  801e31:	e8 45 ff ff ff       	call   801d7b <syscall>
  801e36:	83 c4 18             	add    $0x18,%esp
}
  801e39:	c9                   	leave  
  801e3a:	c3                   	ret    

00801e3b <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801e3b:	55                   	push   %ebp
  801e3c:	89 e5                	mov    %esp,%ebp
  801e3e:	56                   	push   %esi
  801e3f:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801e40:	8b 75 18             	mov    0x18(%ebp),%esi
  801e43:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801e46:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801e49:	8b 55 0c             	mov    0xc(%ebp),%edx
  801e4c:	8b 45 08             	mov    0x8(%ebp),%eax
  801e4f:	56                   	push   %esi
  801e50:	53                   	push   %ebx
  801e51:	51                   	push   %ecx
  801e52:	52                   	push   %edx
  801e53:	50                   	push   %eax
  801e54:	6a 09                	push   $0x9
  801e56:	e8 20 ff ff ff       	call   801d7b <syscall>
  801e5b:	83 c4 18             	add    $0x18,%esp
}
  801e5e:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801e61:	5b                   	pop    %ebx
  801e62:	5e                   	pop    %esi
  801e63:	5d                   	pop    %ebp
  801e64:	c3                   	ret    

00801e65 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801e65:	55                   	push   %ebp
  801e66:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801e68:	6a 00                	push   $0x0
  801e6a:	6a 00                	push   $0x0
  801e6c:	6a 00                	push   $0x0
  801e6e:	6a 00                	push   $0x0
  801e70:	ff 75 08             	pushl  0x8(%ebp)
  801e73:	6a 0a                	push   $0xa
  801e75:	e8 01 ff ff ff       	call   801d7b <syscall>
  801e7a:	83 c4 18             	add    $0x18,%esp
}
  801e7d:	c9                   	leave  
  801e7e:	c3                   	ret    

00801e7f <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801e7f:	55                   	push   %ebp
  801e80:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801e82:	6a 00                	push   $0x0
  801e84:	6a 00                	push   $0x0
  801e86:	6a 00                	push   $0x0
  801e88:	ff 75 0c             	pushl  0xc(%ebp)
  801e8b:	ff 75 08             	pushl  0x8(%ebp)
  801e8e:	6a 0b                	push   $0xb
  801e90:	e8 e6 fe ff ff       	call   801d7b <syscall>
  801e95:	83 c4 18             	add    $0x18,%esp
}
  801e98:	c9                   	leave  
  801e99:	c3                   	ret    

00801e9a <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801e9a:	55                   	push   %ebp
  801e9b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801e9d:	6a 00                	push   $0x0
  801e9f:	6a 00                	push   $0x0
  801ea1:	6a 00                	push   $0x0
  801ea3:	6a 00                	push   $0x0
  801ea5:	6a 00                	push   $0x0
  801ea7:	6a 0c                	push   $0xc
  801ea9:	e8 cd fe ff ff       	call   801d7b <syscall>
  801eae:	83 c4 18             	add    $0x18,%esp
}
  801eb1:	c9                   	leave  
  801eb2:	c3                   	ret    

00801eb3 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801eb3:	55                   	push   %ebp
  801eb4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801eb6:	6a 00                	push   $0x0
  801eb8:	6a 00                	push   $0x0
  801eba:	6a 00                	push   $0x0
  801ebc:	6a 00                	push   $0x0
  801ebe:	6a 00                	push   $0x0
  801ec0:	6a 0d                	push   $0xd
  801ec2:	e8 b4 fe ff ff       	call   801d7b <syscall>
  801ec7:	83 c4 18             	add    $0x18,%esp
}
  801eca:	c9                   	leave  
  801ecb:	c3                   	ret    

00801ecc <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801ecc:	55                   	push   %ebp
  801ecd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801ecf:	6a 00                	push   $0x0
  801ed1:	6a 00                	push   $0x0
  801ed3:	6a 00                	push   $0x0
  801ed5:	6a 00                	push   $0x0
  801ed7:	6a 00                	push   $0x0
  801ed9:	6a 0e                	push   $0xe
  801edb:	e8 9b fe ff ff       	call   801d7b <syscall>
  801ee0:	83 c4 18             	add    $0x18,%esp
}
  801ee3:	c9                   	leave  
  801ee4:	c3                   	ret    

00801ee5 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801ee5:	55                   	push   %ebp
  801ee6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801ee8:	6a 00                	push   $0x0
  801eea:	6a 00                	push   $0x0
  801eec:	6a 00                	push   $0x0
  801eee:	6a 00                	push   $0x0
  801ef0:	6a 00                	push   $0x0
  801ef2:	6a 0f                	push   $0xf
  801ef4:	e8 82 fe ff ff       	call   801d7b <syscall>
  801ef9:	83 c4 18             	add    $0x18,%esp
}
  801efc:	c9                   	leave  
  801efd:	c3                   	ret    

00801efe <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801efe:	55                   	push   %ebp
  801eff:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801f01:	6a 00                	push   $0x0
  801f03:	6a 00                	push   $0x0
  801f05:	6a 00                	push   $0x0
  801f07:	6a 00                	push   $0x0
  801f09:	ff 75 08             	pushl  0x8(%ebp)
  801f0c:	6a 10                	push   $0x10
  801f0e:	e8 68 fe ff ff       	call   801d7b <syscall>
  801f13:	83 c4 18             	add    $0x18,%esp
}
  801f16:	c9                   	leave  
  801f17:	c3                   	ret    

00801f18 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801f18:	55                   	push   %ebp
  801f19:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801f1b:	6a 00                	push   $0x0
  801f1d:	6a 00                	push   $0x0
  801f1f:	6a 00                	push   $0x0
  801f21:	6a 00                	push   $0x0
  801f23:	6a 00                	push   $0x0
  801f25:	6a 11                	push   $0x11
  801f27:	e8 4f fe ff ff       	call   801d7b <syscall>
  801f2c:	83 c4 18             	add    $0x18,%esp
}
  801f2f:	90                   	nop
  801f30:	c9                   	leave  
  801f31:	c3                   	ret    

00801f32 <sys_cputc>:

void
sys_cputc(const char c)
{
  801f32:	55                   	push   %ebp
  801f33:	89 e5                	mov    %esp,%ebp
  801f35:	83 ec 04             	sub    $0x4,%esp
  801f38:	8b 45 08             	mov    0x8(%ebp),%eax
  801f3b:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801f3e:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801f42:	6a 00                	push   $0x0
  801f44:	6a 00                	push   $0x0
  801f46:	6a 00                	push   $0x0
  801f48:	6a 00                	push   $0x0
  801f4a:	50                   	push   %eax
  801f4b:	6a 01                	push   $0x1
  801f4d:	e8 29 fe ff ff       	call   801d7b <syscall>
  801f52:	83 c4 18             	add    $0x18,%esp
}
  801f55:	90                   	nop
  801f56:	c9                   	leave  
  801f57:	c3                   	ret    

00801f58 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801f58:	55                   	push   %ebp
  801f59:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801f5b:	6a 00                	push   $0x0
  801f5d:	6a 00                	push   $0x0
  801f5f:	6a 00                	push   $0x0
  801f61:	6a 00                	push   $0x0
  801f63:	6a 00                	push   $0x0
  801f65:	6a 14                	push   $0x14
  801f67:	e8 0f fe ff ff       	call   801d7b <syscall>
  801f6c:	83 c4 18             	add    $0x18,%esp
}
  801f6f:	90                   	nop
  801f70:	c9                   	leave  
  801f71:	c3                   	ret    

00801f72 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801f72:	55                   	push   %ebp
  801f73:	89 e5                	mov    %esp,%ebp
  801f75:	83 ec 04             	sub    $0x4,%esp
  801f78:	8b 45 10             	mov    0x10(%ebp),%eax
  801f7b:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801f7e:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801f81:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801f85:	8b 45 08             	mov    0x8(%ebp),%eax
  801f88:	6a 00                	push   $0x0
  801f8a:	51                   	push   %ecx
  801f8b:	52                   	push   %edx
  801f8c:	ff 75 0c             	pushl  0xc(%ebp)
  801f8f:	50                   	push   %eax
  801f90:	6a 15                	push   $0x15
  801f92:	e8 e4 fd ff ff       	call   801d7b <syscall>
  801f97:	83 c4 18             	add    $0x18,%esp
}
  801f9a:	c9                   	leave  
  801f9b:	c3                   	ret    

00801f9c <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801f9c:	55                   	push   %ebp
  801f9d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801f9f:	8b 55 10             	mov    0x10(%ebp),%edx
  801fa2:	8b 45 0c             	mov    0xc(%ebp),%eax
  801fa5:	6a 00                	push   $0x0
  801fa7:	6a 00                	push   $0x0
  801fa9:	52                   	push   %edx
  801faa:	50                   	push   %eax
  801fab:	ff 75 08             	pushl  0x8(%ebp)
  801fae:	6a 16                	push   $0x16
  801fb0:	e8 c6 fd ff ff       	call   801d7b <syscall>
  801fb5:	83 c4 18             	add    $0x18,%esp
}
  801fb8:	c9                   	leave  
  801fb9:	c3                   	ret    

00801fba <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801fba:	55                   	push   %ebp
  801fbb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801fbd:	8b 55 0c             	mov    0xc(%ebp),%edx
  801fc0:	8b 45 08             	mov    0x8(%ebp),%eax
  801fc3:	6a 00                	push   $0x0
  801fc5:	6a 00                	push   $0x0
  801fc7:	6a 00                	push   $0x0
  801fc9:	52                   	push   %edx
  801fca:	50                   	push   %eax
  801fcb:	6a 17                	push   $0x17
  801fcd:	e8 a9 fd ff ff       	call   801d7b <syscall>
  801fd2:	83 c4 18             	add    $0x18,%esp
}
  801fd5:	c9                   	leave  
  801fd6:	c3                   	ret    

00801fd7 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801fd7:	55                   	push   %ebp
  801fd8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801fda:	8b 55 0c             	mov    0xc(%ebp),%edx
  801fdd:	8b 45 08             	mov    0x8(%ebp),%eax
  801fe0:	6a 00                	push   $0x0
  801fe2:	6a 00                	push   $0x0
  801fe4:	6a 00                	push   $0x0
  801fe6:	52                   	push   %edx
  801fe7:	50                   	push   %eax
  801fe8:	6a 18                	push   $0x18
  801fea:	e8 8c fd ff ff       	call   801d7b <syscall>
  801fef:	83 c4 18             	add    $0x18,%esp
}
  801ff2:	c9                   	leave  
  801ff3:	c3                   	ret    

00801ff4 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801ff4:	55                   	push   %ebp
  801ff5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801ff7:	8b 45 08             	mov    0x8(%ebp),%eax
  801ffa:	6a 00                	push   $0x0
  801ffc:	ff 75 14             	pushl  0x14(%ebp)
  801fff:	ff 75 10             	pushl  0x10(%ebp)
  802002:	ff 75 0c             	pushl  0xc(%ebp)
  802005:	50                   	push   %eax
  802006:	6a 19                	push   $0x19
  802008:	e8 6e fd ff ff       	call   801d7b <syscall>
  80200d:	83 c4 18             	add    $0x18,%esp
}
  802010:	c9                   	leave  
  802011:	c3                   	ret    

00802012 <sys_run_env>:

void sys_run_env(int32 envId)
{
  802012:	55                   	push   %ebp
  802013:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  802015:	8b 45 08             	mov    0x8(%ebp),%eax
  802018:	6a 00                	push   $0x0
  80201a:	6a 00                	push   $0x0
  80201c:	6a 00                	push   $0x0
  80201e:	6a 00                	push   $0x0
  802020:	50                   	push   %eax
  802021:	6a 1a                	push   $0x1a
  802023:	e8 53 fd ff ff       	call   801d7b <syscall>
  802028:	83 c4 18             	add    $0x18,%esp
}
  80202b:	90                   	nop
  80202c:	c9                   	leave  
  80202d:	c3                   	ret    

0080202e <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  80202e:	55                   	push   %ebp
  80202f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  802031:	8b 45 08             	mov    0x8(%ebp),%eax
  802034:	6a 00                	push   $0x0
  802036:	6a 00                	push   $0x0
  802038:	6a 00                	push   $0x0
  80203a:	6a 00                	push   $0x0
  80203c:	50                   	push   %eax
  80203d:	6a 1b                	push   $0x1b
  80203f:	e8 37 fd ff ff       	call   801d7b <syscall>
  802044:	83 c4 18             	add    $0x18,%esp
}
  802047:	c9                   	leave  
  802048:	c3                   	ret    

00802049 <sys_getenvid>:

int32 sys_getenvid(void)
{
  802049:	55                   	push   %ebp
  80204a:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  80204c:	6a 00                	push   $0x0
  80204e:	6a 00                	push   $0x0
  802050:	6a 00                	push   $0x0
  802052:	6a 00                	push   $0x0
  802054:	6a 00                	push   $0x0
  802056:	6a 05                	push   $0x5
  802058:	e8 1e fd ff ff       	call   801d7b <syscall>
  80205d:	83 c4 18             	add    $0x18,%esp
}
  802060:	c9                   	leave  
  802061:	c3                   	ret    

00802062 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  802062:	55                   	push   %ebp
  802063:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  802065:	6a 00                	push   $0x0
  802067:	6a 00                	push   $0x0
  802069:	6a 00                	push   $0x0
  80206b:	6a 00                	push   $0x0
  80206d:	6a 00                	push   $0x0
  80206f:	6a 06                	push   $0x6
  802071:	e8 05 fd ff ff       	call   801d7b <syscall>
  802076:	83 c4 18             	add    $0x18,%esp
}
  802079:	c9                   	leave  
  80207a:	c3                   	ret    

0080207b <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  80207b:	55                   	push   %ebp
  80207c:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  80207e:	6a 00                	push   $0x0
  802080:	6a 00                	push   $0x0
  802082:	6a 00                	push   $0x0
  802084:	6a 00                	push   $0x0
  802086:	6a 00                	push   $0x0
  802088:	6a 07                	push   $0x7
  80208a:	e8 ec fc ff ff       	call   801d7b <syscall>
  80208f:	83 c4 18             	add    $0x18,%esp
}
  802092:	c9                   	leave  
  802093:	c3                   	ret    

00802094 <sys_exit_env>:


void sys_exit_env(void)
{
  802094:	55                   	push   %ebp
  802095:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  802097:	6a 00                	push   $0x0
  802099:	6a 00                	push   $0x0
  80209b:	6a 00                	push   $0x0
  80209d:	6a 00                	push   $0x0
  80209f:	6a 00                	push   $0x0
  8020a1:	6a 1c                	push   $0x1c
  8020a3:	e8 d3 fc ff ff       	call   801d7b <syscall>
  8020a8:	83 c4 18             	add    $0x18,%esp
}
  8020ab:	90                   	nop
  8020ac:	c9                   	leave  
  8020ad:	c3                   	ret    

008020ae <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8020ae:	55                   	push   %ebp
  8020af:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8020b1:	6a 00                	push   $0x0
  8020b3:	6a 00                	push   $0x0
  8020b5:	ff 75 10             	pushl  0x10(%ebp)
  8020b8:	ff 75 0c             	pushl  0xc(%ebp)
  8020bb:	ff 75 08             	pushl  0x8(%ebp)
  8020be:	6a 13                	push   $0x13
  8020c0:	e8 b6 fc ff ff       	call   801d7b <syscall>
  8020c5:	83 c4 18             	add    $0x18,%esp
	return ;
  8020c8:	90                   	nop
}
  8020c9:	c9                   	leave  
  8020ca:	c3                   	ret    

008020cb <sys_rcr2>:
uint32 sys_rcr2()
{
  8020cb:	55                   	push   %ebp
  8020cc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8020ce:	6a 00                	push   $0x0
  8020d0:	6a 00                	push   $0x0
  8020d2:	6a 00                	push   $0x0
  8020d4:	6a 00                	push   $0x0
  8020d6:	6a 00                	push   $0x0
  8020d8:	6a 1e                	push   $0x1e
  8020da:	e8 9c fc ff ff       	call   801d7b <syscall>
  8020df:	83 c4 18             	add    $0x18,%esp
}
  8020e2:	c9                   	leave  
  8020e3:	c3                   	ret    

008020e4 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8020e4:	55                   	push   %ebp
  8020e5:	89 e5                	mov    %esp,%ebp
  8020e7:	83 ec 04             	sub    $0x4,%esp
  8020ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8020ed:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8020f0:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8020f4:	6a 00                	push   $0x0
  8020f6:	6a 00                	push   $0x0
  8020f8:	6a 00                	push   $0x0
  8020fa:	6a 00                	push   $0x0
  8020fc:	50                   	push   %eax
  8020fd:	6a 1f                	push   $0x1f
  8020ff:	e8 77 fc ff ff       	call   801d7b <syscall>
  802104:	83 c4 18             	add    $0x18,%esp
	return ;
  802107:	90                   	nop
}
  802108:	c9                   	leave  
  802109:	c3                   	ret    

0080210a <rsttst>:
void rsttst()
{
  80210a:	55                   	push   %ebp
  80210b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  80210d:	6a 00                	push   $0x0
  80210f:	6a 00                	push   $0x0
  802111:	6a 00                	push   $0x0
  802113:	6a 00                	push   $0x0
  802115:	6a 00                	push   $0x0
  802117:	6a 21                	push   $0x21
  802119:	e8 5d fc ff ff       	call   801d7b <syscall>
  80211e:	83 c4 18             	add    $0x18,%esp
	return ;
  802121:	90                   	nop
}
  802122:	c9                   	leave  
  802123:	c3                   	ret    

00802124 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  802124:	55                   	push   %ebp
  802125:	89 e5                	mov    %esp,%ebp
  802127:	83 ec 04             	sub    $0x4,%esp
  80212a:	8b 45 14             	mov    0x14(%ebp),%eax
  80212d:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  802130:	8b 55 18             	mov    0x18(%ebp),%edx
  802133:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802137:	52                   	push   %edx
  802138:	50                   	push   %eax
  802139:	ff 75 10             	pushl  0x10(%ebp)
  80213c:	ff 75 0c             	pushl  0xc(%ebp)
  80213f:	ff 75 08             	pushl  0x8(%ebp)
  802142:	6a 20                	push   $0x20
  802144:	e8 32 fc ff ff       	call   801d7b <syscall>
  802149:	83 c4 18             	add    $0x18,%esp
	return ;
  80214c:	90                   	nop
}
  80214d:	c9                   	leave  
  80214e:	c3                   	ret    

0080214f <chktst>:
void chktst(uint32 n)
{
  80214f:	55                   	push   %ebp
  802150:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  802152:	6a 00                	push   $0x0
  802154:	6a 00                	push   $0x0
  802156:	6a 00                	push   $0x0
  802158:	6a 00                	push   $0x0
  80215a:	ff 75 08             	pushl  0x8(%ebp)
  80215d:	6a 22                	push   $0x22
  80215f:	e8 17 fc ff ff       	call   801d7b <syscall>
  802164:	83 c4 18             	add    $0x18,%esp
	return ;
  802167:	90                   	nop
}
  802168:	c9                   	leave  
  802169:	c3                   	ret    

0080216a <inctst>:

void inctst()
{
  80216a:	55                   	push   %ebp
  80216b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  80216d:	6a 00                	push   $0x0
  80216f:	6a 00                	push   $0x0
  802171:	6a 00                	push   $0x0
  802173:	6a 00                	push   $0x0
  802175:	6a 00                	push   $0x0
  802177:	6a 23                	push   $0x23
  802179:	e8 fd fb ff ff       	call   801d7b <syscall>
  80217e:	83 c4 18             	add    $0x18,%esp
	return ;
  802181:	90                   	nop
}
  802182:	c9                   	leave  
  802183:	c3                   	ret    

00802184 <gettst>:
uint32 gettst()
{
  802184:	55                   	push   %ebp
  802185:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  802187:	6a 00                	push   $0x0
  802189:	6a 00                	push   $0x0
  80218b:	6a 00                	push   $0x0
  80218d:	6a 00                	push   $0x0
  80218f:	6a 00                	push   $0x0
  802191:	6a 24                	push   $0x24
  802193:	e8 e3 fb ff ff       	call   801d7b <syscall>
  802198:	83 c4 18             	add    $0x18,%esp
}
  80219b:	c9                   	leave  
  80219c:	c3                   	ret    

0080219d <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  80219d:	55                   	push   %ebp
  80219e:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  8021a0:	6a 00                	push   $0x0
  8021a2:	6a 00                	push   $0x0
  8021a4:	6a 00                	push   $0x0
  8021a6:	6a 00                	push   $0x0
  8021a8:	6a 00                	push   $0x0
  8021aa:	6a 25                	push   $0x25
  8021ac:	e8 ca fb ff ff       	call   801d7b <syscall>
  8021b1:	83 c4 18             	add    $0x18,%esp
  8021b4:	a3 48 40 80 00       	mov    %eax,0x804048
	return uheapPlaceStrategy ;
  8021b9:	a1 48 40 80 00       	mov    0x804048,%eax
}
  8021be:	c9                   	leave  
  8021bf:	c3                   	ret    

008021c0 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  8021c0:	55                   	push   %ebp
  8021c1:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8021c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8021c6:	a3 48 40 80 00       	mov    %eax,0x804048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8021cb:	6a 00                	push   $0x0
  8021cd:	6a 00                	push   $0x0
  8021cf:	6a 00                	push   $0x0
  8021d1:	6a 00                	push   $0x0
  8021d3:	ff 75 08             	pushl  0x8(%ebp)
  8021d6:	6a 26                	push   $0x26
  8021d8:	e8 9e fb ff ff       	call   801d7b <syscall>
  8021dd:	83 c4 18             	add    $0x18,%esp
	return ;
  8021e0:	90                   	nop
}
  8021e1:	c9                   	leave  
  8021e2:	c3                   	ret    

008021e3 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8021e3:	55                   	push   %ebp
  8021e4:	89 e5                	mov    %esp,%ebp
  8021e6:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8021e7:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8021ea:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8021ed:	8b 55 0c             	mov    0xc(%ebp),%edx
  8021f0:	8b 45 08             	mov    0x8(%ebp),%eax
  8021f3:	6a 00                	push   $0x0
  8021f5:	53                   	push   %ebx
  8021f6:	51                   	push   %ecx
  8021f7:	52                   	push   %edx
  8021f8:	50                   	push   %eax
  8021f9:	6a 27                	push   $0x27
  8021fb:	e8 7b fb ff ff       	call   801d7b <syscall>
  802200:	83 c4 18             	add    $0x18,%esp
}
  802203:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802206:	c9                   	leave  
  802207:	c3                   	ret    

00802208 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  802208:	55                   	push   %ebp
  802209:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  80220b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80220e:	8b 45 08             	mov    0x8(%ebp),%eax
  802211:	6a 00                	push   $0x0
  802213:	6a 00                	push   $0x0
  802215:	6a 00                	push   $0x0
  802217:	52                   	push   %edx
  802218:	50                   	push   %eax
  802219:	6a 28                	push   $0x28
  80221b:	e8 5b fb ff ff       	call   801d7b <syscall>
  802220:	83 c4 18             	add    $0x18,%esp
}
  802223:	c9                   	leave  
  802224:	c3                   	ret    

00802225 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  802225:	55                   	push   %ebp
  802226:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  802228:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80222b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80222e:	8b 45 08             	mov    0x8(%ebp),%eax
  802231:	6a 00                	push   $0x0
  802233:	51                   	push   %ecx
  802234:	ff 75 10             	pushl  0x10(%ebp)
  802237:	52                   	push   %edx
  802238:	50                   	push   %eax
  802239:	6a 29                	push   $0x29
  80223b:	e8 3b fb ff ff       	call   801d7b <syscall>
  802240:	83 c4 18             	add    $0x18,%esp
}
  802243:	c9                   	leave  
  802244:	c3                   	ret    

00802245 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  802245:	55                   	push   %ebp
  802246:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  802248:	6a 00                	push   $0x0
  80224a:	6a 00                	push   $0x0
  80224c:	ff 75 10             	pushl  0x10(%ebp)
  80224f:	ff 75 0c             	pushl  0xc(%ebp)
  802252:	ff 75 08             	pushl  0x8(%ebp)
  802255:	6a 12                	push   $0x12
  802257:	e8 1f fb ff ff       	call   801d7b <syscall>
  80225c:	83 c4 18             	add    $0x18,%esp
	return ;
  80225f:	90                   	nop
}
  802260:	c9                   	leave  
  802261:	c3                   	ret    

00802262 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  802262:	55                   	push   %ebp
  802263:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  802265:	8b 55 0c             	mov    0xc(%ebp),%edx
  802268:	8b 45 08             	mov    0x8(%ebp),%eax
  80226b:	6a 00                	push   $0x0
  80226d:	6a 00                	push   $0x0
  80226f:	6a 00                	push   $0x0
  802271:	52                   	push   %edx
  802272:	50                   	push   %eax
  802273:	6a 2a                	push   $0x2a
  802275:	e8 01 fb ff ff       	call   801d7b <syscall>
  80227a:	83 c4 18             	add    $0x18,%esp
	return;
  80227d:	90                   	nop
}
  80227e:	c9                   	leave  
  80227f:	c3                   	ret    

00802280 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802280:	55                   	push   %ebp
  802281:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  802283:	6a 00                	push   $0x0
  802285:	6a 00                	push   $0x0
  802287:	6a 00                	push   $0x0
  802289:	6a 00                	push   $0x0
  80228b:	6a 00                	push   $0x0
  80228d:	6a 2b                	push   $0x2b
  80228f:	e8 e7 fa ff ff       	call   801d7b <syscall>
  802294:	83 c4 18             	add    $0x18,%esp
}
  802297:	c9                   	leave  
  802298:	c3                   	ret    

00802299 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802299:	55                   	push   %ebp
  80229a:	89 e5                	mov    %esp,%ebp
  80229c:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  80229f:	83 ec 04             	sub    $0x4,%esp
  8022a2:	68 58 38 80 00       	push   $0x803858
  8022a7:	68 0a 01 00 00       	push   $0x10a
  8022ac:	68 68 38 80 00       	push   $0x803868
  8022b1:	e8 35 e1 ff ff       	call   8003eb <_panic>

008022b6 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  8022b6:	55                   	push   %ebp
  8022b7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  8022b9:	6a 00                	push   $0x0
  8022bb:	6a 00                	push   $0x0
  8022bd:	6a 00                	push   $0x0
  8022bf:	ff 75 0c             	pushl  0xc(%ebp)
  8022c2:	ff 75 08             	pushl  0x8(%ebp)
  8022c5:	6a 33                	push   $0x33
  8022c7:	e8 af fa ff ff       	call   801d7b <syscall>
  8022cc:	83 c4 18             	add    $0x18,%esp
	return;
  8022cf:	90                   	nop
}
  8022d0:	c9                   	leave  
  8022d1:	c3                   	ret    

008022d2 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  8022d2:	55                   	push   %ebp
  8022d3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  8022d5:	6a 00                	push   $0x0
  8022d7:	6a 00                	push   $0x0
  8022d9:	6a 00                	push   $0x0
  8022db:	ff 75 0c             	pushl  0xc(%ebp)
  8022de:	ff 75 08             	pushl  0x8(%ebp)
  8022e1:	6a 34                	push   $0x34
  8022e3:	e8 93 fa ff ff       	call   801d7b <syscall>
  8022e8:	83 c4 18             	add    $0x18,%esp
	return ;
  8022eb:	90                   	nop
}
  8022ec:	c9                   	leave  
  8022ed:	c3                   	ret    

008022ee <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  8022ee:	55                   	push   %ebp
  8022ef:	89 e5                	mov    %esp,%ebp
  8022f1:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8022f4:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  8022fb:	eb 36                	jmp    802333 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  8022fd:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802300:	c1 e0 04             	shl    $0x4,%eax
  802303:	05 60 40 80 00       	add    $0x804060,%eax
  802308:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  80230e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802311:	c1 e0 04             	shl    $0x4,%eax
  802314:	05 64 40 80 00       	add    $0x804064,%eax
  802319:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  80231f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802322:	c1 e0 04             	shl    $0x4,%eax
  802325:	05 6c 40 80 00       	add    $0x80406c,%eax
  80232a:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802330:	ff 45 fc             	incl   -0x4(%ebp)
  802333:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  802337:	7e c4                	jle    8022fd <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802339:	90                   	nop
  80233a:	c9                   	leave  
  80233b:	c3                   	ret    

0080233c <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  80233c:	55                   	push   %ebp
  80233d:	89 e5                	mov    %esp,%ebp
  80233f:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802342:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802349:	eb 24                	jmp    80236f <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  80234b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80234e:	c1 e0 04             	shl    $0x4,%eax
  802351:	05 6c 40 80 00       	add    $0x80406c,%eax
  802356:	8b 00                	mov    (%eax),%eax
  802358:	83 ec 04             	sub    $0x4,%esp
  80235b:	50                   	push   %eax
  80235c:	ff 75 f4             	pushl  -0xc(%ebp)
  80235f:	68 78 38 80 00       	push   $0x803878
  802364:	e8 50 e3 ff ff       	call   8006b9 <cprintf>
  802369:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  80236c:	ff 45 f4             	incl   -0xc(%ebp)
  80236f:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802373:	7e d6                	jle    80234b <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802375:	90                   	nop
  802376:	c9                   	leave  
  802377:	c3                   	ret    

00802378 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  802378:	55                   	push   %ebp
  802379:	89 e5                	mov    %esp,%ebp
  80237b:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  80237e:	8b 45 08             	mov    0x8(%ebp),%eax
  802381:	83 e8 0a             	sub    $0xa,%eax
  802384:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  802387:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80238a:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  80238d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802390:	8a 00                	mov    (%eax),%al
  802392:	0f b6 c0             	movzbl %al,%eax
  802395:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  802398:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80239b:	ba 01 00 00 00       	mov    $0x1,%edx
  8023a0:	88 c1                	mov    %al,%cl
  8023a2:	d3 e2                	shl    %cl,%edx
  8023a4:	89 d0                	mov    %edx,%eax

}
  8023a6:	c9                   	leave  
  8023a7:	c3                   	ret    

008023a8 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  8023a8:	55                   	push   %ebp
  8023a9:	89 e5                	mov    %esp,%ebp
  8023ab:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  8023ae:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8023b2:	75 0a                	jne    8023be <alloc_block+0x16>
  8023b4:	b8 00 00 00 00       	mov    $0x0,%eax
  8023b9:	e9 9e 04 00 00       	jmp    80285c <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  8023be:	8b 45 08             	mov    0x8(%ebp),%eax
  8023c1:	83 c0 0a             	add    $0xa,%eax
  8023c4:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  8023c7:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  8023ce:	eb 1e                	jmp    8023ee <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  8023d0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023d3:	ba 01 00 00 00       	mov    $0x1,%edx
  8023d8:	88 c1                	mov    %al,%cl
  8023da:	d3 e2                	shl    %cl,%edx
  8023dc:	89 d0                	mov    %edx,%eax
  8023de:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8023e1:	72 08                	jb     8023eb <alloc_block+0x43>
			level=i;
  8023e3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023e6:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  8023e9:	eb 09                	jmp    8023f4 <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  8023eb:	ff 45 f0             	incl   -0x10(%ebp)
  8023ee:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  8023f2:	7e dc                	jle    8023d0 <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  8023f4:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  8023fb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8023fe:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  802401:	eb 23                	jmp    802426 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  802403:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802406:	c1 e0 04             	shl    $0x4,%eax
  802409:	05 6c 40 80 00       	add    $0x80406c,%eax
  80240e:	8b 00                	mov    (%eax),%eax
  802410:	85 c0                	test   %eax,%eax
  802412:	74 0f                	je     802423 <alloc_block+0x7b>
			found = 1;
  802414:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  80241b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80241e:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  802421:	eb 09                	jmp    80242c <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802423:	ff 45 e4             	incl   -0x1c(%ebp)
  802426:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  80242a:	7e d7                	jle    802403 <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  80242c:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802430:	0f 85 4e 03 00 00    	jne    802784 <alloc_block+0x3dc>

		void *address = create_buddy_space();
  802436:	e8 f3 f2 ff ff       	call   80172e <create_buddy_space>
  80243b:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  80243e:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802442:	75 0a                	jne    80244e <alloc_block+0xa6>
  802444:	b8 00 00 00 00       	mov    $0x0,%eax
  802449:	e9 0e 04 00 00       	jmp    80285c <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  80244e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802451:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  802454:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802457:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  80245a:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80245d:	05 00 08 00 00       	add    $0x800,%eax
  802462:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  802465:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802468:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  80246b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80246e:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  802472:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802475:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  802478:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80247b:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  80247f:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802482:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  802485:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  802489:	75 14                	jne    80249f <alloc_block+0xf7>
  80248b:	83 ec 04             	sub    $0x4,%esp
  80248e:	68 88 38 80 00       	push   $0x803888
  802493:	6a 5a                	push   $0x5a
  802495:	68 ab 38 80 00       	push   $0x8038ab
  80249a:	e8 4c df ff ff       	call   8003eb <_panic>
  80249f:	8b 15 10 41 80 00    	mov    0x804110,%edx
  8024a5:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8024a8:	89 50 02             	mov    %edx,0x2(%eax)
  8024ab:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8024ae:	8b 40 02             	mov    0x2(%eax),%eax
  8024b1:	85 c0                	test   %eax,%eax
  8024b3:	74 0d                	je     8024c2 <alloc_block+0x11a>
  8024b5:	a1 10 41 80 00       	mov    0x804110,%eax
  8024ba:	8b 55 cc             	mov    -0x34(%ebp),%edx
  8024bd:	89 50 06             	mov    %edx,0x6(%eax)
  8024c0:	eb 08                	jmp    8024ca <alloc_block+0x122>
  8024c2:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8024c5:	a3 14 41 80 00       	mov    %eax,0x804114
  8024ca:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8024cd:	a3 10 41 80 00       	mov    %eax,0x804110
  8024d2:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8024d5:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8024dc:	a1 1c 41 80 00       	mov    0x80411c,%eax
  8024e1:	40                   	inc    %eax
  8024e2:	a3 1c 41 80 00       	mov    %eax,0x80411c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  8024e7:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  8024eb:	75 14                	jne    802501 <alloc_block+0x159>
  8024ed:	83 ec 04             	sub    $0x4,%esp
  8024f0:	68 88 38 80 00       	push   $0x803888
  8024f5:	6a 5b                	push   $0x5b
  8024f7:	68 ab 38 80 00       	push   $0x8038ab
  8024fc:	e8 ea de ff ff       	call   8003eb <_panic>
  802501:	8b 15 10 41 80 00    	mov    0x804110,%edx
  802507:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80250a:	89 50 02             	mov    %edx,0x2(%eax)
  80250d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802510:	8b 40 02             	mov    0x2(%eax),%eax
  802513:	85 c0                	test   %eax,%eax
  802515:	74 0d                	je     802524 <alloc_block+0x17c>
  802517:	a1 10 41 80 00       	mov    0x804110,%eax
  80251c:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  80251f:	89 50 06             	mov    %edx,0x6(%eax)
  802522:	eb 08                	jmp    80252c <alloc_block+0x184>
  802524:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802527:	a3 14 41 80 00       	mov    %eax,0x804114
  80252c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80252f:	a3 10 41 80 00       	mov    %eax,0x804110
  802534:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802537:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80253e:	a1 1c 41 80 00       	mov    0x80411c,%eax
  802543:	40                   	inc    %eax
  802544:	a3 1c 41 80 00       	mov    %eax,0x80411c
		first_free_level=BUDDY_UPPER_LEVEL;
  802549:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  802550:	e9 2f 02 00 00       	jmp    802784 <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  802555:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802558:	c1 e0 04             	shl    $0x4,%eax
  80255b:	05 60 40 80 00       	add    $0x804060,%eax
  802560:	8b 00                	mov    (%eax),%eax
  802562:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  802565:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802569:	75 14                	jne    80257f <alloc_block+0x1d7>
  80256b:	83 ec 04             	sub    $0x4,%esp
  80256e:	68 c3 38 80 00       	push   $0x8038c3
  802573:	6a 62                	push   $0x62
  802575:	68 ab 38 80 00       	push   $0x8038ab
  80257a:	e8 6c de ff ff       	call   8003eb <_panic>
  80257f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802582:	8b 40 02             	mov    0x2(%eax),%eax
  802585:	85 c0                	test   %eax,%eax
  802587:	74 11                	je     80259a <alloc_block+0x1f2>
  802589:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80258c:	8b 40 02             	mov    0x2(%eax),%eax
  80258f:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802592:	8b 52 06             	mov    0x6(%edx),%edx
  802595:	89 50 06             	mov    %edx,0x6(%eax)
  802598:	eb 14                	jmp    8025ae <alloc_block+0x206>
  80259a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80259d:	8b 40 06             	mov    0x6(%eax),%eax
  8025a0:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8025a3:	c1 e2 04             	shl    $0x4,%edx
  8025a6:	81 c2 64 40 80 00    	add    $0x804064,%edx
  8025ac:	89 02                	mov    %eax,(%edx)
  8025ae:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025b1:	8b 40 06             	mov    0x6(%eax),%eax
  8025b4:	85 c0                	test   %eax,%eax
  8025b6:	74 11                	je     8025c9 <alloc_block+0x221>
  8025b8:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025bb:	8b 40 06             	mov    0x6(%eax),%eax
  8025be:	8b 55 c8             	mov    -0x38(%ebp),%edx
  8025c1:	8b 52 02             	mov    0x2(%edx),%edx
  8025c4:	89 50 02             	mov    %edx,0x2(%eax)
  8025c7:	eb 14                	jmp    8025dd <alloc_block+0x235>
  8025c9:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025cc:	8b 40 02             	mov    0x2(%eax),%eax
  8025cf:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8025d2:	c1 e2 04             	shl    $0x4,%edx
  8025d5:	81 c2 60 40 80 00    	add    $0x804060,%edx
  8025db:	89 02                	mov    %eax,(%edx)
  8025dd:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025e0:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8025e7:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025ea:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8025f1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025f4:	c1 e0 04             	shl    $0x4,%eax
  8025f7:	05 6c 40 80 00       	add    $0x80406c,%eax
  8025fc:	8b 00                	mov    (%eax),%eax
  8025fe:	8d 50 ff             	lea    -0x1(%eax),%edx
  802601:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802604:	c1 e0 04             	shl    $0x4,%eax
  802607:	05 6c 40 80 00       	add    $0x80406c,%eax
  80260c:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  80260e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802611:	48                   	dec    %eax
  802612:	ba 01 00 00 00       	mov    $0x1,%edx
  802617:	88 c1                	mov    %al,%cl
  802619:	d3 e2                	shl    %cl,%edx
  80261b:	89 d0                	mov    %edx,%eax
  80261d:	89 c2                	mov    %eax,%edx
  80261f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802622:	31 d0                	xor    %edx,%eax
  802624:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  802627:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80262a:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  80262d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802630:	8d 50 ff             	lea    -0x1(%eax),%edx
  802633:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802636:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  802638:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80263b:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  80263f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802642:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802646:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802649:	8d 50 ff             	lea    -0x1(%eax),%edx
  80264c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80264f:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  802651:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802655:	75 14                	jne    80266b <alloc_block+0x2c3>
  802657:	83 ec 04             	sub    $0x4,%esp
  80265a:	68 88 38 80 00       	push   $0x803888
  80265f:	6a 69                	push   $0x69
  802661:	68 ab 38 80 00       	push   $0x8038ab
  802666:	e8 80 dd ff ff       	call   8003eb <_panic>
  80266b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80266e:	48                   	dec    %eax
  80266f:	c1 e0 04             	shl    $0x4,%eax
  802672:	05 60 40 80 00       	add    $0x804060,%eax
  802677:	8b 10                	mov    (%eax),%edx
  802679:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80267c:	89 50 02             	mov    %edx,0x2(%eax)
  80267f:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802682:	8b 40 02             	mov    0x2(%eax),%eax
  802685:	85 c0                	test   %eax,%eax
  802687:	74 16                	je     80269f <alloc_block+0x2f7>
  802689:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80268c:	48                   	dec    %eax
  80268d:	c1 e0 04             	shl    $0x4,%eax
  802690:	05 60 40 80 00       	add    $0x804060,%eax
  802695:	8b 00                	mov    (%eax),%eax
  802697:	8b 55 c0             	mov    -0x40(%ebp),%edx
  80269a:	89 50 06             	mov    %edx,0x6(%eax)
  80269d:	eb 12                	jmp    8026b1 <alloc_block+0x309>
  80269f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026a2:	48                   	dec    %eax
  8026a3:	c1 e0 04             	shl    $0x4,%eax
  8026a6:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  8026ac:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8026af:	89 02                	mov    %eax,(%edx)
  8026b1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026b4:	48                   	dec    %eax
  8026b5:	c1 e0 04             	shl    $0x4,%eax
  8026b8:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  8026be:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8026c1:	89 02                	mov    %eax,(%edx)
  8026c3:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8026c6:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8026cd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026d0:	48                   	dec    %eax
  8026d1:	89 c2                	mov    %eax,%edx
  8026d3:	c1 e2 04             	shl    $0x4,%edx
  8026d6:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  8026dc:	8b 12                	mov    (%edx),%edx
  8026de:	42                   	inc    %edx
  8026df:	c1 e0 04             	shl    $0x4,%eax
  8026e2:	05 6c 40 80 00       	add    $0x80406c,%eax
  8026e7:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  8026e9:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  8026ed:	75 14                	jne    802703 <alloc_block+0x35b>
  8026ef:	83 ec 04             	sub    $0x4,%esp
  8026f2:	68 88 38 80 00       	push   $0x803888
  8026f7:	6a 6a                	push   $0x6a
  8026f9:	68 ab 38 80 00       	push   $0x8038ab
  8026fe:	e8 e8 dc ff ff       	call   8003eb <_panic>
  802703:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802706:	48                   	dec    %eax
  802707:	c1 e0 04             	shl    $0x4,%eax
  80270a:	05 60 40 80 00       	add    $0x804060,%eax
  80270f:	8b 10                	mov    (%eax),%edx
  802711:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802714:	89 50 02             	mov    %edx,0x2(%eax)
  802717:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80271a:	8b 40 02             	mov    0x2(%eax),%eax
  80271d:	85 c0                	test   %eax,%eax
  80271f:	74 16                	je     802737 <alloc_block+0x38f>
  802721:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802724:	48                   	dec    %eax
  802725:	c1 e0 04             	shl    $0x4,%eax
  802728:	05 60 40 80 00       	add    $0x804060,%eax
  80272d:	8b 00                	mov    (%eax),%eax
  80272f:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802732:	89 50 06             	mov    %edx,0x6(%eax)
  802735:	eb 12                	jmp    802749 <alloc_block+0x3a1>
  802737:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80273a:	48                   	dec    %eax
  80273b:	c1 e0 04             	shl    $0x4,%eax
  80273e:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802744:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802747:	89 02                	mov    %eax,(%edx)
  802749:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80274c:	48                   	dec    %eax
  80274d:	c1 e0 04             	shl    $0x4,%eax
  802750:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802756:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802759:	89 02                	mov    %eax,(%edx)
  80275b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80275e:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802765:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802768:	48                   	dec    %eax
  802769:	89 c2                	mov    %eax,%edx
  80276b:	c1 e2 04             	shl    $0x4,%edx
  80276e:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802774:	8b 12                	mov    (%edx),%edx
  802776:	42                   	inc    %edx
  802777:	c1 e0 04             	shl    $0x4,%eax
  80277a:	05 6c 40 80 00       	add    $0x80406c,%eax
  80277f:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  802781:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  802784:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802787:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80278a:	0f 87 c5 fd ff ff    	ja     802555 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  802790:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802793:	c1 e0 04             	shl    $0x4,%eax
  802796:	05 60 40 80 00       	add    $0x804060,%eax
  80279b:	8b 00                	mov    (%eax),%eax
  80279d:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  8027a0:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  8027a4:	75 14                	jne    8027ba <alloc_block+0x412>
  8027a6:	83 ec 04             	sub    $0x4,%esp
  8027a9:	68 c3 38 80 00       	push   $0x8038c3
  8027ae:	6a 6e                	push   $0x6e
  8027b0:	68 ab 38 80 00       	push   $0x8038ab
  8027b5:	e8 31 dc ff ff       	call   8003eb <_panic>
  8027ba:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8027bd:	8b 40 02             	mov    0x2(%eax),%eax
  8027c0:	85 c0                	test   %eax,%eax
  8027c2:	74 11                	je     8027d5 <alloc_block+0x42d>
  8027c4:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8027c7:	8b 40 02             	mov    0x2(%eax),%eax
  8027ca:	8b 55 bc             	mov    -0x44(%ebp),%edx
  8027cd:	8b 52 06             	mov    0x6(%edx),%edx
  8027d0:	89 50 06             	mov    %edx,0x6(%eax)
  8027d3:	eb 14                	jmp    8027e9 <alloc_block+0x441>
  8027d5:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8027d8:	8b 40 06             	mov    0x6(%eax),%eax
  8027db:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8027de:	c1 e2 04             	shl    $0x4,%edx
  8027e1:	81 c2 64 40 80 00    	add    $0x804064,%edx
  8027e7:	89 02                	mov    %eax,(%edx)
  8027e9:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8027ec:	8b 40 06             	mov    0x6(%eax),%eax
  8027ef:	85 c0                	test   %eax,%eax
  8027f1:	74 11                	je     802804 <alloc_block+0x45c>
  8027f3:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8027f6:	8b 40 06             	mov    0x6(%eax),%eax
  8027f9:	8b 55 bc             	mov    -0x44(%ebp),%edx
  8027fc:	8b 52 02             	mov    0x2(%edx),%edx
  8027ff:	89 50 02             	mov    %edx,0x2(%eax)
  802802:	eb 14                	jmp    802818 <alloc_block+0x470>
  802804:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802807:	8b 40 02             	mov    0x2(%eax),%eax
  80280a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80280d:	c1 e2 04             	shl    $0x4,%edx
  802810:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802816:	89 02                	mov    %eax,(%edx)
  802818:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80281b:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802822:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802825:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80282c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80282f:	c1 e0 04             	shl    $0x4,%eax
  802832:	05 6c 40 80 00       	add    $0x80406c,%eax
  802837:	8b 00                	mov    (%eax),%eax
  802839:	8d 50 ff             	lea    -0x1(%eax),%edx
  80283c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80283f:	c1 e0 04             	shl    $0x4,%eax
  802842:	05 6c 40 80 00       	add    $0x80406c,%eax
  802847:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  802849:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80284c:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  802850:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802853:	83 c0 0a             	add    $0xa,%eax
  802856:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  802859:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  80285c:	c9                   	leave  
  80285d:	c3                   	ret    

0080285e <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  80285e:	55                   	push   %ebp
  80285f:	89 e5                	mov    %esp,%ebp
  802861:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  802864:	8b 45 08             	mov    0x8(%ebp),%eax
  802867:	83 e8 0a             	sub    $0xa,%eax
  80286a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  80286d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802870:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  802873:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802876:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  80287a:	e9 1a 01 00 00       	jmp    802999 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  80287f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802882:	83 c0 0a             	add    $0xa,%eax
  802885:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  802888:	ff 75 ec             	pushl  -0x14(%ebp)
  80288b:	e8 e8 fa ff ff       	call   802378 <get_block_size>
  802890:	83 c4 04             	add    $0x4,%esp
  802893:	33 45 f4             	xor    -0xc(%ebp),%eax
  802896:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  802899:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80289c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  80289f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028a2:	8a 40 01             	mov    0x1(%eax),%al
  8028a5:	3c 01                	cmp    $0x1,%al
  8028a7:	0f 85 f9 00 00 00    	jne    8029a6 <free_block+0x148>
  8028ad:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028b0:	8a 10                	mov    (%eax),%dl
  8028b2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028b5:	8a 00                	mov    (%eax),%al
  8028b7:	38 c2                	cmp    %al,%dl
  8028b9:	0f 85 e7 00 00 00    	jne    8029a6 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  8028bf:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8028c2:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8028c5:	73 06                	jae    8028cd <free_block+0x6f>
  8028c7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8028ca:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  8028cd:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8028d1:	75 17                	jne    8028ea <free_block+0x8c>
  8028d3:	83 ec 04             	sub    $0x4,%esp
  8028d6:	68 c3 38 80 00       	push   $0x8038c3
  8028db:	68 83 00 00 00       	push   $0x83
  8028e0:	68 ab 38 80 00       	push   $0x8038ab
  8028e5:	e8 01 db ff ff       	call   8003eb <_panic>
  8028ea:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028ed:	8b 40 02             	mov    0x2(%eax),%eax
  8028f0:	85 c0                	test   %eax,%eax
  8028f2:	74 11                	je     802905 <free_block+0xa7>
  8028f4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028f7:	8b 40 02             	mov    0x2(%eax),%eax
  8028fa:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8028fd:	8b 52 06             	mov    0x6(%edx),%edx
  802900:	89 50 06             	mov    %edx,0x6(%eax)
  802903:	eb 19                	jmp    80291e <free_block+0xc0>
  802905:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802908:	8a 00                	mov    (%eax),%al
  80290a:	0f b6 d0             	movzbl %al,%edx
  80290d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802910:	8b 40 06             	mov    0x6(%eax),%eax
  802913:	c1 e2 04             	shl    $0x4,%edx
  802916:	81 c2 64 40 80 00    	add    $0x804064,%edx
  80291c:	89 02                	mov    %eax,(%edx)
  80291e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802921:	8b 40 06             	mov    0x6(%eax),%eax
  802924:	85 c0                	test   %eax,%eax
  802926:	74 11                	je     802939 <free_block+0xdb>
  802928:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80292b:	8b 40 06             	mov    0x6(%eax),%eax
  80292e:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802931:	8b 52 02             	mov    0x2(%edx),%edx
  802934:	89 50 02             	mov    %edx,0x2(%eax)
  802937:	eb 19                	jmp    802952 <free_block+0xf4>
  802939:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80293c:	8a 00                	mov    (%eax),%al
  80293e:	0f b6 d0             	movzbl %al,%edx
  802941:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802944:	8b 40 02             	mov    0x2(%eax),%eax
  802947:	c1 e2 04             	shl    $0x4,%edx
  80294a:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802950:	89 02                	mov    %eax,(%edx)
  802952:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802955:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80295c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80295f:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802966:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802969:	8a 00                	mov    (%eax),%al
  80296b:	0f b6 c0             	movzbl %al,%eax
  80296e:	89 c2                	mov    %eax,%edx
  802970:	c1 e2 04             	shl    $0x4,%edx
  802973:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802979:	8b 12                	mov    (%edx),%edx
  80297b:	4a                   	dec    %edx
  80297c:	c1 e0 04             	shl    $0x4,%eax
  80297f:	05 6c 40 80 00       	add    $0x80406c,%eax
  802984:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  802986:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802989:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  80298c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80298f:	8a 00                	mov    (%eax),%al
  802991:	8d 50 01             	lea    0x1(%eax),%edx
  802994:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802997:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802999:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80299c:	8a 00                	mov    (%eax),%al
  80299e:	3c 0b                	cmp    $0xb,%al
  8029a0:	0f 86 d9 fe ff ff    	jbe    80287f <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  8029a6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029a9:	8a 00                	mov    (%eax),%al
  8029ab:	3c 0b                	cmp    $0xb,%al
  8029ad:	76 1c                	jbe    8029cb <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  8029af:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029b2:	83 c0 0a             	add    $0xa,%eax
  8029b5:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  8029b8:	83 ec 0c             	sub    $0xc,%esp
  8029bb:	ff 75 e0             	pushl  -0x20(%ebp)
  8029be:	e8 b5 ed ff ff       	call   801778 <delete_buddy_space>
  8029c3:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  8029c6:	e9 af 00 00 00       	jmp    802a7a <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  8029cb:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8029cf:	75 17                	jne    8029e8 <free_block+0x18a>
  8029d1:	83 ec 04             	sub    $0x4,%esp
  8029d4:	68 88 38 80 00       	push   $0x803888
  8029d9:	68 8d 00 00 00       	push   $0x8d
  8029de:	68 ab 38 80 00       	push   $0x8038ab
  8029e3:	e8 03 da ff ff       	call   8003eb <_panic>
  8029e8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029eb:	8a 00                	mov    (%eax),%al
  8029ed:	0f b6 c0             	movzbl %al,%eax
  8029f0:	c1 e0 04             	shl    $0x4,%eax
  8029f3:	05 60 40 80 00       	add    $0x804060,%eax
  8029f8:	8b 10                	mov    (%eax),%edx
  8029fa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029fd:	89 50 02             	mov    %edx,0x2(%eax)
  802a00:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a03:	8b 40 02             	mov    0x2(%eax),%eax
  802a06:	85 c0                	test   %eax,%eax
  802a08:	74 1a                	je     802a24 <free_block+0x1c6>
  802a0a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a0d:	8a 00                	mov    (%eax),%al
  802a0f:	0f b6 c0             	movzbl %al,%eax
  802a12:	c1 e0 04             	shl    $0x4,%eax
  802a15:	05 60 40 80 00       	add    $0x804060,%eax
  802a1a:	8b 00                	mov    (%eax),%eax
  802a1c:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802a1f:	89 50 06             	mov    %edx,0x6(%eax)
  802a22:	eb 16                	jmp    802a3a <free_block+0x1dc>
  802a24:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a27:	8a 00                	mov    (%eax),%al
  802a29:	0f b6 c0             	movzbl %al,%eax
  802a2c:	c1 e0 04             	shl    $0x4,%eax
  802a2f:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802a35:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a38:	89 02                	mov    %eax,(%edx)
  802a3a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a3d:	8a 00                	mov    (%eax),%al
  802a3f:	0f b6 c0             	movzbl %al,%eax
  802a42:	c1 e0 04             	shl    $0x4,%eax
  802a45:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802a4b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a4e:	89 02                	mov    %eax,(%edx)
  802a50:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a53:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802a5a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a5d:	8a 00                	mov    (%eax),%al
  802a5f:	0f b6 c0             	movzbl %al,%eax
  802a62:	89 c2                	mov    %eax,%edx
  802a64:	c1 e2 04             	shl    $0x4,%edx
  802a67:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802a6d:	8b 12                	mov    (%edx),%edx
  802a6f:	42                   	inc    %edx
  802a70:	c1 e0 04             	shl    $0x4,%eax
  802a73:	05 6c 40 80 00       	add    $0x80406c,%eax
  802a78:	89 10                	mov    %edx,(%eax)
}
  802a7a:	90                   	nop
  802a7b:	c9                   	leave  
  802a7c:	c3                   	ret    

00802a7d <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  802a7d:	55                   	push   %ebp
  802a7e:	89 e5                	mov    %esp,%ebp
  802a80:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if(va==NULL) return alloc_block(newSize);
  802a83:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802a87:	75 13                	jne    802a9c <realloc_block+0x1f>
  802a89:	83 ec 0c             	sub    $0xc,%esp
  802a8c:	ff 75 0c             	pushl  0xc(%ebp)
  802a8f:	e8 14 f9 ff ff       	call   8023a8 <alloc_block>
  802a94:	83 c4 10             	add    $0x10,%esp
  802a97:	e9 a7 03 00 00       	jmp    802e43 <realloc_block+0x3c6>
	if(newSize==0){
  802a9c:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802aa0:	75 18                	jne    802aba <realloc_block+0x3d>
		free_block(va);
  802aa2:	83 ec 0c             	sub    $0xc,%esp
  802aa5:	ff 75 08             	pushl  0x8(%ebp)
  802aa8:	e8 b1 fd ff ff       	call   80285e <free_block>
  802aad:	83 c4 10             	add    $0x10,%esp
		return NULL;
  802ab0:	b8 00 00 00 00       	mov    $0x0,%eax
  802ab5:	e9 89 03 00 00       	jmp    802e43 <realloc_block+0x3c6>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
  802aba:	8b 45 08             	mov    0x8(%ebp),%eax
  802abd:	83 e8 0a             	sub    $0xa,%eax
  802ac0:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
  802ac3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ac6:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 real_size= newSize+META_DATA_SIZE;
  802ac9:	8b 45 0c             	mov    0xc(%ebp),%eax
  802acc:	83 c0 0a             	add    $0xa,%eax
  802acf:	89 45 dc             	mov    %eax,-0x24(%ebp)
	int needed_level=-1;
  802ad2:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  802ad9:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802ae0:	eb 1e                	jmp    802b00 <realloc_block+0x83>
		if(BLOCK_SIZE(i)>=real_size){
  802ae2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ae5:	ba 01 00 00 00       	mov    $0x1,%edx
  802aea:	88 c1                	mov    %al,%cl
  802aec:	d3 e2                	shl    %cl,%edx
  802aee:	89 d0                	mov    %edx,%eax
  802af0:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  802af3:	72 08                	jb     802afd <realloc_block+0x80>
			needed_level=i;
  802af5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802af8:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802afb:	eb 09                	jmp    802b06 <realloc_block+0x89>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
	uint32 real_size= newSize+META_DATA_SIZE;
	int needed_level=-1;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  802afd:	ff 45 f0             	incl   -0x10(%ebp)
  802b00:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802b04:	7e dc                	jle    802ae2 <realloc_block+0x65>
		if(BLOCK_SIZE(i)>=real_size){
			needed_level=i;
			break;
		}
	}
	if(needed_level==-1) return NULL;
  802b06:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  802b0a:	75 0a                	jne    802b16 <realloc_block+0x99>
  802b0c:	b8 00 00 00 00       	mov    $0x0,%eax
  802b11:	e9 2d 03 00 00       	jmp    802e43 <realloc_block+0x3c6>
	if(needed_level<=cur->level){
  802b16:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802b19:	8a 00                	mov    (%eax),%al
  802b1b:	0f b6 c0             	movzbl %al,%eax
  802b1e:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802b21:	0f 8c 0b 01 00 00    	jl     802c32 <realloc_block+0x1b5>
		while(cur->level>needed_level){
  802b27:	e9 ed 00 00 00       	jmp    802c19 <realloc_block+0x19c>
			uint32 baddress= (address^BLOCK_SIZE((cur->level-1)));
  802b2c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802b2f:	8a 00                	mov    (%eax),%al
  802b31:	0f b6 c0             	movzbl %al,%eax
  802b34:	48                   	dec    %eax
  802b35:	ba 01 00 00 00       	mov    $0x1,%edx
  802b3a:	88 c1                	mov    %al,%cl
  802b3c:	d3 e2                	shl    %cl,%edx
  802b3e:	89 d0                	mov    %edx,%eax
  802b40:	33 45 e4             	xor    -0x1c(%ebp),%eax
  802b43:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)baddress;
  802b46:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802b49:	89 45 d4             	mov    %eax,-0x2c(%ebp)
			cur->level--;
  802b4c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802b4f:	8a 00                	mov    (%eax),%al
  802b51:	8d 50 ff             	lea    -0x1(%eax),%edx
  802b54:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802b57:	88 10                	mov    %dl,(%eax)
			buddy->level=cur->level;
  802b59:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802b5c:	8a 10                	mov    (%eax),%dl
  802b5e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b61:	88 10                	mov    %dl,(%eax)
			buddy->is_free=1;
  802b63:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b66:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
  802b6a:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802b6e:	75 17                	jne    802b87 <realloc_block+0x10a>
  802b70:	83 ec 04             	sub    $0x4,%esp
  802b73:	68 88 38 80 00       	push   $0x803888
  802b78:	68 b4 00 00 00       	push   $0xb4
  802b7d:	68 ab 38 80 00       	push   $0x8038ab
  802b82:	e8 64 d8 ff ff       	call   8003eb <_panic>
  802b87:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b8a:	8a 00                	mov    (%eax),%al
  802b8c:	0f b6 c0             	movzbl %al,%eax
  802b8f:	c1 e0 04             	shl    $0x4,%eax
  802b92:	05 60 40 80 00       	add    $0x804060,%eax
  802b97:	8b 10                	mov    (%eax),%edx
  802b99:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b9c:	89 50 02             	mov    %edx,0x2(%eax)
  802b9f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ba2:	8b 40 02             	mov    0x2(%eax),%eax
  802ba5:	85 c0                	test   %eax,%eax
  802ba7:	74 1a                	je     802bc3 <realloc_block+0x146>
  802ba9:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bac:	8a 00                	mov    (%eax),%al
  802bae:	0f b6 c0             	movzbl %al,%eax
  802bb1:	c1 e0 04             	shl    $0x4,%eax
  802bb4:	05 60 40 80 00       	add    $0x804060,%eax
  802bb9:	8b 00                	mov    (%eax),%eax
  802bbb:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802bbe:	89 50 06             	mov    %edx,0x6(%eax)
  802bc1:	eb 16                	jmp    802bd9 <realloc_block+0x15c>
  802bc3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bc6:	8a 00                	mov    (%eax),%al
  802bc8:	0f b6 c0             	movzbl %al,%eax
  802bcb:	c1 e0 04             	shl    $0x4,%eax
  802bce:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802bd4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bd7:	89 02                	mov    %eax,(%edx)
  802bd9:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bdc:	8a 00                	mov    (%eax),%al
  802bde:	0f b6 c0             	movzbl %al,%eax
  802be1:	c1 e0 04             	shl    $0x4,%eax
  802be4:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802bea:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bed:	89 02                	mov    %eax,(%edx)
  802bef:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bf2:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802bf9:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bfc:	8a 00                	mov    (%eax),%al
  802bfe:	0f b6 c0             	movzbl %al,%eax
  802c01:	89 c2                	mov    %eax,%edx
  802c03:	c1 e2 04             	shl    $0x4,%edx
  802c06:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802c0c:	8b 12                	mov    (%edx),%edx
  802c0e:	42                   	inc    %edx
  802c0f:	c1 e0 04             	shl    $0x4,%eax
  802c12:	05 6c 40 80 00       	add    $0x80406c,%eax
  802c17:	89 10                	mov    %edx,(%eax)
			break;
		}
	}
	if(needed_level==-1) return NULL;
	if(needed_level<=cur->level){
		while(cur->level>needed_level){
  802c19:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802c1c:	8a 00                	mov    (%eax),%al
  802c1e:	0f b6 c0             	movzbl %al,%eax
  802c21:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802c24:	0f 8f 02 ff ff ff    	jg     802b2c <realloc_block+0xaf>
			cur->level--;
			buddy->level=cur->level;
			buddy->is_free=1;
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
		}
		return va;
  802c2a:	8b 45 08             	mov    0x8(%ebp),%eax
  802c2d:	e9 11 02 00 00       	jmp    802e43 <realloc_block+0x3c6>
	}
	uint32 check_address=address;
  802c32:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802c35:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int check_level=cur->level;
  802c38:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802c3b:	8a 00                	mov    (%eax),%al
  802c3d:	0f b6 c0             	movzbl %al,%eax
  802c40:	89 45 e8             	mov    %eax,-0x18(%ebp)
	while(check_level<needed_level){
  802c43:	eb 42                	jmp    802c87 <realloc_block+0x20a>
		uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  802c45:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802c48:	ba 01 00 00 00       	mov    $0x1,%edx
  802c4d:	88 c1                	mov    %al,%cl
  802c4f:	d3 e2                	shl    %cl,%edx
  802c51:	89 d0                	mov    %edx,%eax
  802c53:	33 45 ec             	xor    -0x14(%ebp),%eax
  802c56:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  802c59:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802c5c:	89 45 cc             	mov    %eax,-0x34(%ebp)
		if(buddy->is_free==1 && buddy->level==check_level){
  802c5f:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802c62:	8a 40 01             	mov    0x1(%eax),%al
  802c65:	3c 01                	cmp    $0x1,%al
  802c67:	75 26                	jne    802c8f <realloc_block+0x212>
  802c69:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802c6c:	8a 00                	mov    (%eax),%al
  802c6e:	0f b6 c0             	movzbl %al,%eax
  802c71:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  802c74:	75 19                	jne    802c8f <realloc_block+0x212>
			if(buddy_address<check_address) check_address=buddy_address;
  802c76:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802c79:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802c7c:	73 06                	jae    802c84 <realloc_block+0x207>
  802c7e:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802c81:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  802c84:	ff 45 e8             	incl   -0x18(%ebp)
		}
		return va;
	}
	uint32 check_address=address;
	int check_level=cur->level;
	while(check_level<needed_level){
  802c87:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802c8a:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802c8d:	7c b6                	jl     802c45 <realloc_block+0x1c8>
			check_level++;
		}
		else break;

	}
	if(check_level==needed_level){
  802c8f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802c92:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802c95:	0f 85 56 01 00 00    	jne    802df1 <realloc_block+0x374>
		check_address=address;
  802c9b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802c9e:	89 45 ec             	mov    %eax,-0x14(%ebp)
		check_level=cur->level;
  802ca1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802ca4:	8a 00                	mov    (%eax),%al
  802ca6:	0f b6 c0             	movzbl %al,%eax
  802ca9:	89 45 e8             	mov    %eax,-0x18(%ebp)
		while(check_level<needed_level){
  802cac:	e9 e4 00 00 00       	jmp    802d95 <realloc_block+0x318>
			uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  802cb1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802cb4:	ba 01 00 00 00       	mov    $0x1,%edx
  802cb9:	88 c1                	mov    %al,%cl
  802cbb:	d3 e2                	shl    %cl,%edx
  802cbd:	89 d0                	mov    %edx,%eax
  802cbf:	33 45 ec             	xor    -0x14(%ebp),%eax
  802cc2:	89 45 c8             	mov    %eax,-0x38(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  802cc5:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802cc8:	89 45 c4             	mov    %eax,-0x3c(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  802ccb:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  802ccf:	75 17                	jne    802ce8 <realloc_block+0x26b>
  802cd1:	83 ec 04             	sub    $0x4,%esp
  802cd4:	68 c3 38 80 00       	push   $0x8038c3
  802cd9:	68 ca 00 00 00       	push   $0xca
  802cde:	68 ab 38 80 00       	push   $0x8038ab
  802ce3:	e8 03 d7 ff ff       	call   8003eb <_panic>
  802ce8:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802ceb:	8b 40 02             	mov    0x2(%eax),%eax
  802cee:	85 c0                	test   %eax,%eax
  802cf0:	74 11                	je     802d03 <realloc_block+0x286>
  802cf2:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802cf5:	8b 40 02             	mov    0x2(%eax),%eax
  802cf8:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802cfb:	8b 52 06             	mov    0x6(%edx),%edx
  802cfe:	89 50 06             	mov    %edx,0x6(%eax)
  802d01:	eb 19                	jmp    802d1c <realloc_block+0x29f>
  802d03:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d06:	8a 00                	mov    (%eax),%al
  802d08:	0f b6 d0             	movzbl %al,%edx
  802d0b:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d0e:	8b 40 06             	mov    0x6(%eax),%eax
  802d11:	c1 e2 04             	shl    $0x4,%edx
  802d14:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802d1a:	89 02                	mov    %eax,(%edx)
  802d1c:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d1f:	8b 40 06             	mov    0x6(%eax),%eax
  802d22:	85 c0                	test   %eax,%eax
  802d24:	74 11                	je     802d37 <realloc_block+0x2ba>
  802d26:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d29:	8b 40 06             	mov    0x6(%eax),%eax
  802d2c:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802d2f:	8b 52 02             	mov    0x2(%edx),%edx
  802d32:	89 50 02             	mov    %edx,0x2(%eax)
  802d35:	eb 19                	jmp    802d50 <realloc_block+0x2d3>
  802d37:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d3a:	8a 00                	mov    (%eax),%al
  802d3c:	0f b6 d0             	movzbl %al,%edx
  802d3f:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d42:	8b 40 02             	mov    0x2(%eax),%eax
  802d45:	c1 e2 04             	shl    $0x4,%edx
  802d48:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802d4e:	89 02                	mov    %eax,(%edx)
  802d50:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d53:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802d5a:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d5d:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802d64:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d67:	8a 00                	mov    (%eax),%al
  802d69:	0f b6 c0             	movzbl %al,%eax
  802d6c:	89 c2                	mov    %eax,%edx
  802d6e:	c1 e2 04             	shl    $0x4,%edx
  802d71:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802d77:	8b 12                	mov    (%edx),%edx
  802d79:	4a                   	dec    %edx
  802d7a:	c1 e0 04             	shl    $0x4,%eax
  802d7d:	05 6c 40 80 00       	add    $0x80406c,%eax
  802d82:	89 10                	mov    %edx,(%eax)
			if(buddy_address<check_address) check_address=buddy_address;
  802d84:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d87:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802d8a:	73 06                	jae    802d92 <realloc_block+0x315>
  802d8c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d8f:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  802d92:	ff 45 e8             	incl   -0x18(%ebp)

	}
	if(check_level==needed_level){
		check_address=address;
		check_level=cur->level;
		while(check_level<needed_level){
  802d95:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802d98:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802d9b:	0f 8c 10 ff ff ff    	jl     802cb1 <realloc_block+0x234>
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
			if(buddy_address<check_address) check_address=buddy_address;
			check_level++;
		}
		void *ret_address= (void *)(check_address+META_DATA_SIZE);
  802da1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802da4:	83 c0 0a             	add    $0xa,%eax
  802da7:	89 45 c0             	mov    %eax,-0x40(%ebp)
		if(va!=ret_address) memmove(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  802daa:	8b 45 08             	mov    0x8(%ebp),%eax
  802dad:	3b 45 c0             	cmp    -0x40(%ebp),%eax
  802db0:	74 23                	je     802dd5 <realloc_block+0x358>
  802db2:	83 ec 0c             	sub    $0xc,%esp
  802db5:	ff 75 08             	pushl  0x8(%ebp)
  802db8:	e8 bb f5 ff ff       	call   802378 <get_block_size>
  802dbd:	83 c4 10             	add    $0x10,%esp
  802dc0:	83 e8 0a             	sub    $0xa,%eax
  802dc3:	83 ec 04             	sub    $0x4,%esp
  802dc6:	50                   	push   %eax
  802dc7:	ff 75 08             	pushl  0x8(%ebp)
  802dca:	ff 75 c0             	pushl  -0x40(%ebp)
  802dcd:	e8 c9 e2 ff ff       	call   80109b <memmove>
  802dd2:	83 c4 10             	add    $0x10,%esp
		struct BlockMetaData *final = (struct BlockMetaData *) check_address;
  802dd5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802dd8:	89 45 bc             	mov    %eax,-0x44(%ebp)
		final->level=needed_level;
  802ddb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802dde:	88 c2                	mov    %al,%dl
  802de0:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802de3:	88 10                	mov    %dl,(%eax)
		final->is_free=0;
  802de5:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802de8:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		return ret_address;
  802dec:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802def:	eb 52                	jmp    802e43 <realloc_block+0x3c6>
	}
	void *ret_address=alloc_block(newSize);
  802df1:	83 ec 0c             	sub    $0xc,%esp
  802df4:	ff 75 0c             	pushl  0xc(%ebp)
  802df7:	e8 ac f5 ff ff       	call   8023a8 <alloc_block>
  802dfc:	83 c4 10             	add    $0x10,%esp
  802dff:	89 45 b8             	mov    %eax,-0x48(%ebp)
	if(ret_address!=NULL){
  802e02:	83 7d b8 00          	cmpl   $0x0,-0x48(%ebp)
  802e06:	74 36                	je     802e3e <realloc_block+0x3c1>
		memcpy(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  802e08:	83 ec 0c             	sub    $0xc,%esp
  802e0b:	ff 75 08             	pushl  0x8(%ebp)
  802e0e:	e8 65 f5 ff ff       	call   802378 <get_block_size>
  802e13:	83 c4 10             	add    $0x10,%esp
  802e16:	83 e8 0a             	sub    $0xa,%eax
  802e19:	83 ec 04             	sub    $0x4,%esp
  802e1c:	50                   	push   %eax
  802e1d:	ff 75 08             	pushl  0x8(%ebp)
  802e20:	ff 75 b8             	pushl  -0x48(%ebp)
  802e23:	e8 fb e1 ff ff       	call   801023 <memcpy>
  802e28:	83 c4 10             	add    $0x10,%esp
		free_block(va);
  802e2b:	83 ec 0c             	sub    $0xc,%esp
  802e2e:	ff 75 08             	pushl  0x8(%ebp)
  802e31:	e8 28 fa ff ff       	call   80285e <free_block>
  802e36:	83 c4 10             	add    $0x10,%esp
		return ret_address;
  802e39:	8b 45 b8             	mov    -0x48(%ebp),%eax
  802e3c:	eb 05                	jmp    802e43 <realloc_block+0x3c6>
	}
	return NULL;
  802e3e:	b8 00 00 00 00       	mov    $0x0,%eax

}
  802e43:	c9                   	leave  
  802e44:	c3                   	ret    
  802e45:	66 90                	xchg   %ax,%ax
  802e47:	90                   	nop

00802e48 <__udivdi3>:
  802e48:	55                   	push   %ebp
  802e49:	57                   	push   %edi
  802e4a:	56                   	push   %esi
  802e4b:	53                   	push   %ebx
  802e4c:	83 ec 1c             	sub    $0x1c,%esp
  802e4f:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  802e53:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  802e57:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802e5b:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  802e5f:	89 ca                	mov    %ecx,%edx
  802e61:	89 f8                	mov    %edi,%eax
  802e63:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  802e67:	85 f6                	test   %esi,%esi
  802e69:	75 2d                	jne    802e98 <__udivdi3+0x50>
  802e6b:	39 cf                	cmp    %ecx,%edi
  802e6d:	77 65                	ja     802ed4 <__udivdi3+0x8c>
  802e6f:	89 fd                	mov    %edi,%ebp
  802e71:	85 ff                	test   %edi,%edi
  802e73:	75 0b                	jne    802e80 <__udivdi3+0x38>
  802e75:	b8 01 00 00 00       	mov    $0x1,%eax
  802e7a:	31 d2                	xor    %edx,%edx
  802e7c:	f7 f7                	div    %edi
  802e7e:	89 c5                	mov    %eax,%ebp
  802e80:	31 d2                	xor    %edx,%edx
  802e82:	89 c8                	mov    %ecx,%eax
  802e84:	f7 f5                	div    %ebp
  802e86:	89 c1                	mov    %eax,%ecx
  802e88:	89 d8                	mov    %ebx,%eax
  802e8a:	f7 f5                	div    %ebp
  802e8c:	89 cf                	mov    %ecx,%edi
  802e8e:	89 fa                	mov    %edi,%edx
  802e90:	83 c4 1c             	add    $0x1c,%esp
  802e93:	5b                   	pop    %ebx
  802e94:	5e                   	pop    %esi
  802e95:	5f                   	pop    %edi
  802e96:	5d                   	pop    %ebp
  802e97:	c3                   	ret    
  802e98:	39 ce                	cmp    %ecx,%esi
  802e9a:	77 28                	ja     802ec4 <__udivdi3+0x7c>
  802e9c:	0f bd fe             	bsr    %esi,%edi
  802e9f:	83 f7 1f             	xor    $0x1f,%edi
  802ea2:	75 40                	jne    802ee4 <__udivdi3+0x9c>
  802ea4:	39 ce                	cmp    %ecx,%esi
  802ea6:	72 0a                	jb     802eb2 <__udivdi3+0x6a>
  802ea8:	3b 44 24 08          	cmp    0x8(%esp),%eax
  802eac:	0f 87 9e 00 00 00    	ja     802f50 <__udivdi3+0x108>
  802eb2:	b8 01 00 00 00       	mov    $0x1,%eax
  802eb7:	89 fa                	mov    %edi,%edx
  802eb9:	83 c4 1c             	add    $0x1c,%esp
  802ebc:	5b                   	pop    %ebx
  802ebd:	5e                   	pop    %esi
  802ebe:	5f                   	pop    %edi
  802ebf:	5d                   	pop    %ebp
  802ec0:	c3                   	ret    
  802ec1:	8d 76 00             	lea    0x0(%esi),%esi
  802ec4:	31 ff                	xor    %edi,%edi
  802ec6:	31 c0                	xor    %eax,%eax
  802ec8:	89 fa                	mov    %edi,%edx
  802eca:	83 c4 1c             	add    $0x1c,%esp
  802ecd:	5b                   	pop    %ebx
  802ece:	5e                   	pop    %esi
  802ecf:	5f                   	pop    %edi
  802ed0:	5d                   	pop    %ebp
  802ed1:	c3                   	ret    
  802ed2:	66 90                	xchg   %ax,%ax
  802ed4:	89 d8                	mov    %ebx,%eax
  802ed6:	f7 f7                	div    %edi
  802ed8:	31 ff                	xor    %edi,%edi
  802eda:	89 fa                	mov    %edi,%edx
  802edc:	83 c4 1c             	add    $0x1c,%esp
  802edf:	5b                   	pop    %ebx
  802ee0:	5e                   	pop    %esi
  802ee1:	5f                   	pop    %edi
  802ee2:	5d                   	pop    %ebp
  802ee3:	c3                   	ret    
  802ee4:	bd 20 00 00 00       	mov    $0x20,%ebp
  802ee9:	89 eb                	mov    %ebp,%ebx
  802eeb:	29 fb                	sub    %edi,%ebx
  802eed:	89 f9                	mov    %edi,%ecx
  802eef:	d3 e6                	shl    %cl,%esi
  802ef1:	89 c5                	mov    %eax,%ebp
  802ef3:	88 d9                	mov    %bl,%cl
  802ef5:	d3 ed                	shr    %cl,%ebp
  802ef7:	89 e9                	mov    %ebp,%ecx
  802ef9:	09 f1                	or     %esi,%ecx
  802efb:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  802eff:	89 f9                	mov    %edi,%ecx
  802f01:	d3 e0                	shl    %cl,%eax
  802f03:	89 c5                	mov    %eax,%ebp
  802f05:	89 d6                	mov    %edx,%esi
  802f07:	88 d9                	mov    %bl,%cl
  802f09:	d3 ee                	shr    %cl,%esi
  802f0b:	89 f9                	mov    %edi,%ecx
  802f0d:	d3 e2                	shl    %cl,%edx
  802f0f:	8b 44 24 08          	mov    0x8(%esp),%eax
  802f13:	88 d9                	mov    %bl,%cl
  802f15:	d3 e8                	shr    %cl,%eax
  802f17:	09 c2                	or     %eax,%edx
  802f19:	89 d0                	mov    %edx,%eax
  802f1b:	89 f2                	mov    %esi,%edx
  802f1d:	f7 74 24 0c          	divl   0xc(%esp)
  802f21:	89 d6                	mov    %edx,%esi
  802f23:	89 c3                	mov    %eax,%ebx
  802f25:	f7 e5                	mul    %ebp
  802f27:	39 d6                	cmp    %edx,%esi
  802f29:	72 19                	jb     802f44 <__udivdi3+0xfc>
  802f2b:	74 0b                	je     802f38 <__udivdi3+0xf0>
  802f2d:	89 d8                	mov    %ebx,%eax
  802f2f:	31 ff                	xor    %edi,%edi
  802f31:	e9 58 ff ff ff       	jmp    802e8e <__udivdi3+0x46>
  802f36:	66 90                	xchg   %ax,%ax
  802f38:	8b 54 24 08          	mov    0x8(%esp),%edx
  802f3c:	89 f9                	mov    %edi,%ecx
  802f3e:	d3 e2                	shl    %cl,%edx
  802f40:	39 c2                	cmp    %eax,%edx
  802f42:	73 e9                	jae    802f2d <__udivdi3+0xe5>
  802f44:	8d 43 ff             	lea    -0x1(%ebx),%eax
  802f47:	31 ff                	xor    %edi,%edi
  802f49:	e9 40 ff ff ff       	jmp    802e8e <__udivdi3+0x46>
  802f4e:	66 90                	xchg   %ax,%ax
  802f50:	31 c0                	xor    %eax,%eax
  802f52:	e9 37 ff ff ff       	jmp    802e8e <__udivdi3+0x46>
  802f57:	90                   	nop

00802f58 <__umoddi3>:
  802f58:	55                   	push   %ebp
  802f59:	57                   	push   %edi
  802f5a:	56                   	push   %esi
  802f5b:	53                   	push   %ebx
  802f5c:	83 ec 1c             	sub    $0x1c,%esp
  802f5f:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  802f63:	8b 74 24 34          	mov    0x34(%esp),%esi
  802f67:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802f6b:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  802f6f:	89 44 24 0c          	mov    %eax,0xc(%esp)
  802f73:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  802f77:	89 f3                	mov    %esi,%ebx
  802f79:	89 fa                	mov    %edi,%edx
  802f7b:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802f7f:	89 34 24             	mov    %esi,(%esp)
  802f82:	85 c0                	test   %eax,%eax
  802f84:	75 1a                	jne    802fa0 <__umoddi3+0x48>
  802f86:	39 f7                	cmp    %esi,%edi
  802f88:	0f 86 a2 00 00 00    	jbe    803030 <__umoddi3+0xd8>
  802f8e:	89 c8                	mov    %ecx,%eax
  802f90:	89 f2                	mov    %esi,%edx
  802f92:	f7 f7                	div    %edi
  802f94:	89 d0                	mov    %edx,%eax
  802f96:	31 d2                	xor    %edx,%edx
  802f98:	83 c4 1c             	add    $0x1c,%esp
  802f9b:	5b                   	pop    %ebx
  802f9c:	5e                   	pop    %esi
  802f9d:	5f                   	pop    %edi
  802f9e:	5d                   	pop    %ebp
  802f9f:	c3                   	ret    
  802fa0:	39 f0                	cmp    %esi,%eax
  802fa2:	0f 87 ac 00 00 00    	ja     803054 <__umoddi3+0xfc>
  802fa8:	0f bd e8             	bsr    %eax,%ebp
  802fab:	83 f5 1f             	xor    $0x1f,%ebp
  802fae:	0f 84 ac 00 00 00    	je     803060 <__umoddi3+0x108>
  802fb4:	bf 20 00 00 00       	mov    $0x20,%edi
  802fb9:	29 ef                	sub    %ebp,%edi
  802fbb:	89 fe                	mov    %edi,%esi
  802fbd:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  802fc1:	89 e9                	mov    %ebp,%ecx
  802fc3:	d3 e0                	shl    %cl,%eax
  802fc5:	89 d7                	mov    %edx,%edi
  802fc7:	89 f1                	mov    %esi,%ecx
  802fc9:	d3 ef                	shr    %cl,%edi
  802fcb:	09 c7                	or     %eax,%edi
  802fcd:	89 e9                	mov    %ebp,%ecx
  802fcf:	d3 e2                	shl    %cl,%edx
  802fd1:	89 14 24             	mov    %edx,(%esp)
  802fd4:	89 d8                	mov    %ebx,%eax
  802fd6:	d3 e0                	shl    %cl,%eax
  802fd8:	89 c2                	mov    %eax,%edx
  802fda:	8b 44 24 08          	mov    0x8(%esp),%eax
  802fde:	d3 e0                	shl    %cl,%eax
  802fe0:	89 44 24 04          	mov    %eax,0x4(%esp)
  802fe4:	8b 44 24 08          	mov    0x8(%esp),%eax
  802fe8:	89 f1                	mov    %esi,%ecx
  802fea:	d3 e8                	shr    %cl,%eax
  802fec:	09 d0                	or     %edx,%eax
  802fee:	d3 eb                	shr    %cl,%ebx
  802ff0:	89 da                	mov    %ebx,%edx
  802ff2:	f7 f7                	div    %edi
  802ff4:	89 d3                	mov    %edx,%ebx
  802ff6:	f7 24 24             	mull   (%esp)
  802ff9:	89 c6                	mov    %eax,%esi
  802ffb:	89 d1                	mov    %edx,%ecx
  802ffd:	39 d3                	cmp    %edx,%ebx
  802fff:	0f 82 87 00 00 00    	jb     80308c <__umoddi3+0x134>
  803005:	0f 84 91 00 00 00    	je     80309c <__umoddi3+0x144>
  80300b:	8b 54 24 04          	mov    0x4(%esp),%edx
  80300f:	29 f2                	sub    %esi,%edx
  803011:	19 cb                	sbb    %ecx,%ebx
  803013:	89 d8                	mov    %ebx,%eax
  803015:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  803019:	d3 e0                	shl    %cl,%eax
  80301b:	89 e9                	mov    %ebp,%ecx
  80301d:	d3 ea                	shr    %cl,%edx
  80301f:	09 d0                	or     %edx,%eax
  803021:	89 e9                	mov    %ebp,%ecx
  803023:	d3 eb                	shr    %cl,%ebx
  803025:	89 da                	mov    %ebx,%edx
  803027:	83 c4 1c             	add    $0x1c,%esp
  80302a:	5b                   	pop    %ebx
  80302b:	5e                   	pop    %esi
  80302c:	5f                   	pop    %edi
  80302d:	5d                   	pop    %ebp
  80302e:	c3                   	ret    
  80302f:	90                   	nop
  803030:	89 fd                	mov    %edi,%ebp
  803032:	85 ff                	test   %edi,%edi
  803034:	75 0b                	jne    803041 <__umoddi3+0xe9>
  803036:	b8 01 00 00 00       	mov    $0x1,%eax
  80303b:	31 d2                	xor    %edx,%edx
  80303d:	f7 f7                	div    %edi
  80303f:	89 c5                	mov    %eax,%ebp
  803041:	89 f0                	mov    %esi,%eax
  803043:	31 d2                	xor    %edx,%edx
  803045:	f7 f5                	div    %ebp
  803047:	89 c8                	mov    %ecx,%eax
  803049:	f7 f5                	div    %ebp
  80304b:	89 d0                	mov    %edx,%eax
  80304d:	e9 44 ff ff ff       	jmp    802f96 <__umoddi3+0x3e>
  803052:	66 90                	xchg   %ax,%ax
  803054:	89 c8                	mov    %ecx,%eax
  803056:	89 f2                	mov    %esi,%edx
  803058:	83 c4 1c             	add    $0x1c,%esp
  80305b:	5b                   	pop    %ebx
  80305c:	5e                   	pop    %esi
  80305d:	5f                   	pop    %edi
  80305e:	5d                   	pop    %ebp
  80305f:	c3                   	ret    
  803060:	3b 04 24             	cmp    (%esp),%eax
  803063:	72 06                	jb     80306b <__umoddi3+0x113>
  803065:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  803069:	77 0f                	ja     80307a <__umoddi3+0x122>
  80306b:	89 f2                	mov    %esi,%edx
  80306d:	29 f9                	sub    %edi,%ecx
  80306f:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  803073:	89 14 24             	mov    %edx,(%esp)
  803076:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80307a:	8b 44 24 04          	mov    0x4(%esp),%eax
  80307e:	8b 14 24             	mov    (%esp),%edx
  803081:	83 c4 1c             	add    $0x1c,%esp
  803084:	5b                   	pop    %ebx
  803085:	5e                   	pop    %esi
  803086:	5f                   	pop    %edi
  803087:	5d                   	pop    %ebp
  803088:	c3                   	ret    
  803089:	8d 76 00             	lea    0x0(%esi),%esi
  80308c:	2b 04 24             	sub    (%esp),%eax
  80308f:	19 fa                	sbb    %edi,%edx
  803091:	89 d1                	mov    %edx,%ecx
  803093:	89 c6                	mov    %eax,%esi
  803095:	e9 71 ff ff ff       	jmp    80300b <__umoddi3+0xb3>
  80309a:	66 90                	xchg   %ax,%ax
  80309c:	39 44 24 04          	cmp    %eax,0x4(%esp)
  8030a0:	72 ea                	jb     80308c <__umoddi3+0x134>
  8030a2:	89 d9                	mov    %ebx,%ecx
  8030a4:	e9 62 ff ff ff       	jmp    80300b <__umoddi3+0xb3>
