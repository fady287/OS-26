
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
  80005a:	e8 5d 17 00 00       	call   8017bc <malloc>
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
  80008b:	68 60 31 80 00       	push   $0x803160
  800090:	6a 16                	push   $0x16
  800092:	68 78 31 80 00       	push   $0x803178
  800097:	e8 4f 03 00 00       	call   8003eb <_panic>

	free(memo);
  80009c:	83 ec 0c             	sub    $0xc,%esp
  80009f:	ff 75 f0             	pushl  -0x10(%ebp)
  8000a2:	e8 5f 19 00 00       	call   801a06 <free>
  8000a7:	83 c4 10             	add    $0x10,%esp

	atomic_cprintf("Fibonacci #%d = %lld\n",index, res);
  8000aa:	ff 75 ec             	pushl  -0x14(%ebp)
  8000ad:	ff 75 e8             	pushl  -0x18(%ebp)
  8000b0:	ff 75 f4             	pushl  -0xc(%ebp)
  8000b3:	68 8b 31 80 00       	push   $0x80318b
  8000b8:	e8 6e 06 00 00       	call   80072b <atomic_cprintf>
  8000bd:	83 c4 10             	add    $0x10,%esp
	//To indicate that it's completed successfully
	inctst();
  8000c0:	e8 52 21 00 00       	call   802217 <inctst>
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
  80017a:	e8 90 1f 00 00       	call   80210f <sys_getenvindex>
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
  8001eb:	bb 1f 33 80 00       	mov    $0x80331f,%ebx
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
  800223:	e8 e7 20 00 00       	call   80230f <sys_utilities>
  800228:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  80022b:	e8 67 1c 00 00       	call   801e97 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800230:	83 ec 0c             	sub    $0xc,%esp
  800233:	68 bc 31 80 00       	push   $0x8031bc
  800238:	e8 7c 04 00 00       	call   8006b9 <cprintf>
  80023d:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800240:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800243:	85 c0                	test   %eax,%eax
  800245:	74 58                	je     80029f <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800247:	e8 e1 20 00 00       	call   80232d <sys_get_optimal_num_faults>
  80024c:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80024f:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800255:	bb 83 33 80 00       	mov    $0x803383,%ebx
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
  800282:	e8 88 20 00 00       	call   80230f <sys_utilities>
  800287:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  80028a:	83 ec 08             	sub    $0x8,%esp
  80028d:	ff 75 dc             	pushl  -0x24(%ebp)
  800290:	68 e4 31 80 00       	push   $0x8031e4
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
  8002ba:	68 08 32 80 00       	push   $0x803208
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
  8002eb:	68 34 32 80 00       	push   $0x803234
  8002f0:	e8 c4 03 00 00       	call   8006b9 <cprintf>
  8002f5:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  8002f8:	a1 20 40 80 00       	mov    0x804020,%eax
  8002fd:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  800303:	83 ec 08             	sub    $0x8,%esp
  800306:	50                   	push   %eax
  800307:	68 91 32 80 00       	push   $0x803291
  80030c:	e8 a8 03 00 00       	call   8006b9 <cprintf>
  800311:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800314:	83 ec 0c             	sub    $0xc,%esp
  800317:	68 aa 32 80 00       	push   $0x8032aa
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
  800346:	68 c6 32 80 00       	push   $0x8032c6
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
  80035f:	68 d5 32 80 00       	push   $0x8032d5
  800364:	e8 50 03 00 00       	call   8006b9 <cprintf>
  800369:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  80036c:	a1 20 40 80 00       	mov    0x804020,%eax
  800371:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  800377:	83 ec 08             	sub    $0x8,%esp
  80037a:	50                   	push   %eax
  80037b:	68 dc 32 80 00       	push   $0x8032dc
  800380:	e8 34 03 00 00       	call   8006b9 <cprintf>
  800385:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800388:	a1 20 40 80 00       	mov    0x804020,%eax
  80038d:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  800393:	83 ec 08             	sub    $0x8,%esp
  800396:	50                   	push   %eax
  800397:	68 fc 32 80 00       	push   $0x8032fc
  80039c:	e8 18 03 00 00       	call   8006b9 <cprintf>
  8003a1:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8003a4:	83 ec 0c             	sub    $0xc,%esp
  8003a7:	68 bc 31 80 00       	push   $0x8031bc
  8003ac:	e8 08 03 00 00       	call   8006b9 <cprintf>
  8003b1:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8003b4:	e8 f8 1a 00 00       	call   801eb1 <sys_unlock_cons>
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
  8003d2:	e8 04 1d 00 00       	call   8020db <sys_destroy_env>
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
  8003e3:	e8 59 1d 00 00       	call   802141 <sys_exit_env>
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
  80040c:	68 e8 33 80 00       	push   $0x8033e8
  800411:	e8 a3 02 00 00       	call   8006b9 <cprintf>
  800416:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800419:	a1 04 40 80 00       	mov    0x804004,%eax
  80041e:	83 ec 0c             	sub    $0xc,%esp
  800421:	ff 75 0c             	pushl  0xc(%ebp)
  800424:	ff 75 08             	pushl  0x8(%ebp)
  800427:	50                   	push   %eax
  800428:	68 f0 33 80 00       	push   $0x8033f0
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
  80044e:	68 18 34 80 00       	push   $0x803418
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
  80047d:	68 1c 34 80 00       	push   $0x80341c
  800482:	6a 26                	push   $0x26
  800484:	68 68 34 80 00       	push   $0x803468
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
  800552:	68 74 34 80 00       	push   $0x803474
  800557:	6a 3a                	push   $0x3a
  800559:	68 68 34 80 00       	push   $0x803468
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
  8005c5:	68 c8 34 80 00       	push   $0x8034c8
  8005ca:	6a 44                	push   $0x44
  8005cc:	68 68 34 80 00       	push   $0x803468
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
  800624:	e8 2a 18 00 00       	call   801e53 <sys_cputs>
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
  8006a2:	e8 ac 17 00 00       	call   801e53 <sys_cputs>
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
  800731:	e8 61 17 00 00       	call   801e97 <sys_lock_cons>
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
  800751:	e8 5b 17 00 00       	call   801eb1 <sys_unlock_cons>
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
  80079b:	e8 54 27 00 00       	call   802ef4 <__udivdi3>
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
  8007eb:	e8 14 28 00 00       	call   803004 <__umoddi3>
  8007f0:	83 c4 10             	add    $0x10,%esp
  8007f3:	05 34 37 80 00       	add    $0x803734,%eax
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
  800946:	8b 04 85 58 37 80 00 	mov    0x803758(,%eax,4),%eax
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
  800a27:	8b 34 9d a0 35 80 00 	mov    0x8035a0(,%ebx,4),%esi
  800a2e:	85 f6                	test   %esi,%esi
  800a30:	75 19                	jne    800a4b <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800a32:	53                   	push   %ebx
  800a33:	68 45 37 80 00       	push   $0x803745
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
  800a4c:	68 4e 37 80 00       	push   $0x80374e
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
  800a79:	be 51 37 80 00       	mov    $0x803751,%esi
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
  8015ad:	e8 e9 0d 00 00       	call   80239b <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  8015b2:	e8 93 0c 00 00       	call   80224a <sys_get_uheap_strategy>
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
  801612:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801619:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  80161e:	74 1d                	je     80163d <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  801620:	8b 45 08             	mov    0x8(%ebp),%eax
  801623:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  80162a:	8b 55 08             	mov    0x8(%ebp),%edx
  80162d:	8b 14 95 a0 41 98 00 	mov    0x9841a0(,%edx,4),%edx
  801634:	89 14 85 a0 41 98 00 	mov    %edx,0x9841a0(,%eax,4)
  80163b:	eb 0f                	jmp    80164c <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  80163d:	8b 45 08             	mov    0x8(%ebp),%eax
  801640:	8b 04 85 a0 41 98 00 	mov    0x9841a0(,%eax,4),%eax
  801647:	a3 0c 40 80 00       	mov    %eax,0x80400c

    if (uprev[curgap] != UMAXXING)
  80164c:	8b 45 08             	mov    0x8(%ebp),%eax
  80164f:	8b 04 85 a0 41 98 00 	mov    0x9841a0(,%eax,4),%eax
  801656:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  80165b:	74 1d                	je     80167a <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  80165d:	8b 45 08             	mov    0x8(%ebp),%eax
  801660:	8b 04 85 a0 41 98 00 	mov    0x9841a0(,%eax,4),%eax
  801667:	8b 55 08             	mov    0x8(%ebp),%edx
  80166a:	8b 14 95 80 41 90 00 	mov    0x904180(,%edx,4),%edx
  801671:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)
  801678:	eb 0f                	jmp    801689 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  80167a:	8b 45 08             	mov    0x8(%ebp),%eax
  80167d:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801684:	a3 08 40 80 00       	mov    %eax,0x804008

    unext[curgap] = UMAXXING;
  801689:	8b 45 08             	mov    0x8(%ebp),%eax
  80168c:	c7 04 85 80 41 90 00 	movl   $0xa0000000,0x904180(,%eax,4)
  801693:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  801697:	8b 45 08             	mov    0x8(%ebp),%eax
  80169a:	c7 04 85 a0 41 98 00 	movl   $0xa0000000,0x9841a0(,%eax,4)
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
  8016b1:	89 14 85 a0 41 98 00 	mov    %edx,0x9841a0(,%eax,4)

    if (idxafter == UMAXXING)
  8016b8:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  8016bf:	75 1a                	jne    8016db <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  8016c1:	8b 15 08 40 80 00    	mov    0x804008,%edx
  8016c7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016ca:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)
        UFirstGap = curgap;
  8016d1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016d4:	a3 08 40 80 00       	mov    %eax,0x804008
  8016d9:	eb 21                	jmp    8016fc <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  8016db:	8b 45 08             	mov    0x8(%ebp),%eax
  8016de:	8b 14 85 80 41 90 00 	mov    0x904180(,%eax,4),%edx
  8016e5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016e8:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)
        unext[idxafter] = curgap;
  8016ef:	8b 45 08             	mov    0x8(%ebp),%eax
  8016f2:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016f5:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  8016fc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016ff:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801706:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  80170b:	74 16                	je     801723 <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  80170d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801710:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801717:	8b 55 0c             	mov    0xc(%ebp),%edx
  80171a:	89 14 85 a0 41 98 00 	mov    %edx,0x9841a0(,%eax,4)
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
  80173c:	e8 7b 00 00 00       	call   8017bc <malloc>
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
  801768:	c7 04 85 c0 41 a0 00 	movl   $0x1,0xa041c0(,%eax,4)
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
	va = (void*)ROUNDDOWN((uint32)va, PAGE_SIZE);
  80177e:	8b 45 08             	mov    0x8(%ebp),%eax
  801781:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801784:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801787:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  80178c:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 index = ugetindex(va);
  80178f:	ff 75 08             	pushl  0x8(%ebp)
  801792:	e8 46 fe ff ff       	call   8015dd <ugetindex>
  801797:	83 c4 04             	add    $0x4,%esp
  80179a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 0;
  80179d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8017a0:	c7 04 85 c0 41 a0 00 	movl   $0x0,0xa041c0(,%eax,4)
  8017a7:	00 00 00 00 
	free(va);
  8017ab:	83 ec 0c             	sub    $0xc,%esp
  8017ae:	ff 75 08             	pushl  0x8(%ebp)
  8017b1:	e8 50 02 00 00       	call   801a06 <free>
  8017b6:	83 c4 10             	add    $0x10,%esp
}
  8017b9:	90                   	nop
  8017ba:	c9                   	leave  
  8017bb:	c3                   	ret    

008017bc <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  8017bc:	55                   	push   %ebp
  8017bd:	89 e5                	mov    %esp,%ebp
  8017bf:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8017c2:	e8 d7 fd ff ff       	call   80159e <uheap_init>
	if (size == 0) return NULL ;
  8017c7:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8017cb:	75 0a                	jne    8017d7 <malloc+0x1b>
  8017cd:	b8 00 00 00 00       	mov    $0x0,%eax
  8017d2:	e9 2d 02 00 00       	jmp    801a04 <malloc+0x248>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  8017d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8017da:	83 c0 0a             	add    $0xa,%eax
  8017dd:	3d 00 08 00 00       	cmp    $0x800,%eax
  8017e2:	77 13                	ja     8017f7 <malloc+0x3b>
  8017e4:	83 ec 0c             	sub    $0xc,%esp
  8017e7:	ff 75 08             	pushl  0x8(%ebp)
  8017ea:	e8 66 0c 00 00       	call   802455 <alloc_block>
  8017ef:	83 c4 10             	add    $0x10,%esp
  8017f2:	e9 0d 02 00 00       	jmp    801a04 <malloc+0x248>
	size = ROUNDUP(size, PAGE_SIZE);
  8017f7:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  8017fe:	8b 55 08             	mov    0x8(%ebp),%edx
  801801:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801804:	01 d0                	add    %edx,%eax
  801806:	48                   	dec    %eax
  801807:	89 45 e8             	mov    %eax,-0x18(%ebp)
  80180a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80180d:	ba 00 00 00 00       	mov    $0x0,%edx
  801812:	f7 75 ec             	divl   -0x14(%ebp)
  801815:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801818:	29 d0                	sub    %edx,%eax
  80181a:	89 45 08             	mov    %eax,0x8(%ebp)
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  80181d:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  801824:	76 0a                	jbe    801830 <malloc+0x74>
  801826:	b8 00 00 00 00       	mov    $0x0,%eax
  80182b:	e9 d4 01 00 00       	jmp    801a04 <malloc+0x248>
	uint32 cur, mx = UMAXXING;
  801830:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801837:	a1 08 40 80 00       	mov    0x804008,%eax
  80183c:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80183f:	eb 4b                	jmp    80188c <malloc+0xd0>
	{
		if(usz[cur] == size){
  801841:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801844:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  80184b:	3b 45 08             	cmp    0x8(%ebp),%eax
  80184e:	75 08                	jne    801858 <malloc+0x9c>
			mx = cur;
  801850:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801853:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  801856:	eb 3d                	jmp    801895 <malloc+0xd9>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  801858:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  80185f:	74 18                	je     801879 <malloc+0xbd>
  801861:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801864:	8b 14 85 60 41 88 00 	mov    0x884160(,%eax,4),%edx
  80186b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80186e:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801875:	39 c2                	cmp    %eax,%edx
  801877:	73 06                	jae    80187f <malloc+0xc3>
  801879:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80187c:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	size = ROUNDUP(size, PAGE_SIZE);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  80187f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801882:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801889:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80188c:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801893:	75 ac                	jne    801841 <malloc+0x85>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  801895:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  80189c:	0f 84 a3 00 00 00    	je     801945 <malloc+0x189>
  8018a2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018a5:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  8018ac:	3b 45 08             	cmp    0x8(%ebp),%eax
  8018af:	0f 86 90 00 00 00    	jbe    801945 <malloc+0x189>
		uint32 ret = ugetaddr(mx);
  8018b5:	83 ec 0c             	sub    $0xc,%esp
  8018b8:	ff 75 f0             	pushl  -0x10(%ebp)
  8018bb:	e8 3c fd ff ff       	call   8015fc <ugetaddr>
  8018c0:	83 c4 10             	add    $0x10,%esp
  8018c3:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  8018c6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018c9:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  8018d0:	2b 45 08             	sub    0x8(%ebp),%eax
  8018d3:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  8018d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8018d9:	c1 e8 0c             	shr    $0xc,%eax
  8018dc:	89 c2                	mov    %eax,%edx
  8018de:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018e1:	01 d0                	add    %edx,%eax
  8018e3:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  8018e6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018e9:	8b 04 85 a0 41 98 00 	mov    0x9841a0(,%eax,4),%eax
  8018f0:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  8018f3:	83 ec 0c             	sub    $0xc,%esp
  8018f6:	ff 75 f0             	pushl  -0x10(%ebp)
  8018f9:	e8 0e fd ff ff       	call   80160c <uremgap>
  8018fe:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801901:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801904:	8b 55 08             	mov    0x8(%ebp),%edx
  801907:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
		usz[newadd] = newsz;
  80190e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801911:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801914:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
		uaddgap(prv, newadd);
  80191b:	83 ec 08             	sub    $0x8,%esp
  80191e:	ff 75 dc             	pushl  -0x24(%ebp)
  801921:	ff 75 d8             	pushl  -0x28(%ebp)
  801924:	e8 7f fd ff ff       	call   8016a8 <uaddgap>
  801929:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  80192c:	83 ec 08             	sub    $0x8,%esp
  80192f:	ff 75 08             	pushl  0x8(%ebp)
  801932:	ff 75 e4             	pushl  -0x1c(%ebp)
  801935:	e8 45 0a 00 00       	call   80237f <sys_allocate_user_mem>
  80193a:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  80193d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801940:	e9 bf 00 00 00       	jmp    801a04 <malloc+0x248>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  801945:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  80194c:	74 51                	je     80199f <malloc+0x1e3>
  80194e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801951:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801958:	3b 45 08             	cmp    0x8(%ebp),%eax
  80195b:	75 42                	jne    80199f <malloc+0x1e3>
		uint32 ret = ugetaddr(mx);
  80195d:	83 ec 0c             	sub    $0xc,%esp
  801960:	ff 75 f0             	pushl  -0x10(%ebp)
  801963:	e8 94 fc ff ff       	call   8015fc <ugetaddr>
  801968:	83 c4 10             	add    $0x10,%esp
  80196b:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  80196e:	83 ec 0c             	sub    $0xc,%esp
  801971:	ff 75 f0             	pushl  -0x10(%ebp)
  801974:	e8 93 fc ff ff       	call   80160c <uremgap>
  801979:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  80197c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80197f:	8b 55 08             	mov    0x8(%ebp),%edx
  801982:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
		sys_allocate_user_mem(ret, size);
  801989:	83 ec 08             	sub    $0x8,%esp
  80198c:	ff 75 08             	pushl  0x8(%ebp)
  80198f:	ff 75 d4             	pushl  -0x2c(%ebp)
  801992:	e8 e8 09 00 00       	call   80237f <sys_allocate_user_mem>
  801997:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  80199a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80199d:	eb 65                	jmp    801a04 <malloc+0x248>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  80199f:	a1 4c 40 80 00       	mov    0x80404c,%eax
  8019a4:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  8019a9:	29 c2                	sub    %eax,%edx
  8019ab:	89 d0                	mov    %edx,%eax
  8019ad:	3b 45 08             	cmp    0x8(%ebp),%eax
  8019b0:	73 07                	jae    8019b9 <malloc+0x1fd>
  8019b2:	b8 00 00 00 00       	mov    $0x0,%eax
  8019b7:	eb 4b                	jmp    801a04 <malloc+0x248>
		uint32 ret = uheapPageAllocBreak;
  8019b9:	a1 4c 40 80 00       	mov    0x80404c,%eax
  8019be:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  8019c1:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8019c4:	83 ec 0c             	sub    $0xc,%esp
  8019c7:	50                   	push   %eax
  8019c8:	e8 10 fc ff ff       	call   8015dd <ugetindex>
  8019cd:	83 c4 10             	add    $0x10,%esp
  8019d0:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  8019d3:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8019d6:	8b 55 08             	mov    0x8(%ebp),%edx
  8019d9:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
		uheapPageAllocBreak += size;
  8019e0:	8b 15 4c 40 80 00    	mov    0x80404c,%edx
  8019e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8019e9:	01 d0                	add    %edx,%eax
  8019eb:	a3 4c 40 80 00       	mov    %eax,0x80404c
		sys_allocate_user_mem(ret, size);
  8019f0:	83 ec 08             	sub    $0x8,%esp
  8019f3:	ff 75 08             	pushl  0x8(%ebp)
  8019f6:	ff 75 d0             	pushl  -0x30(%ebp)
  8019f9:	e8 81 09 00 00       	call   80237f <sys_allocate_user_mem>
  8019fe:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801a01:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  801a04:	c9                   	leave  
  801a05:	c3                   	ret    

00801a06 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  801a06:	55                   	push   %ebp
  801a07:	89 e5                	mov    %esp,%ebp
  801a09:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  801a0c:	8b 45 08             	mov    0x8(%ebp),%eax
  801a0f:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801a12:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801a15:	85 c0                	test   %eax,%eax
  801a17:	0f 89 fd 01 00 00    	jns    801c1a <free+0x214>
  801a1d:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801a22:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  801a25:	0f 83 ef 01 00 00    	jae    801c1a <free+0x214>
  801a2b:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801a2f:	0f 84 e5 01 00 00    	je     801c1a <free+0x214>
	uint32 index = ugetindex((void*)va);
  801a35:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801a38:	50                   	push   %eax
  801a39:	e8 9f fb ff ff       	call   8015dd <ugetindex>
  801a3e:	83 c4 04             	add    $0x4,%esp
  801a41:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  801a44:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a47:	8b 04 85 c0 41 a0 00 	mov    0xa041c0(,%eax,4),%eax
  801a4e:	85 c0                	test   %eax,%eax
  801a50:	74 13                	je     801a65 <free+0x5f>
		free_block(virtual_address);
  801a52:	83 ec 0c             	sub    $0xc,%esp
  801a55:	ff 75 08             	pushl  0x8(%ebp)
  801a58:	e8 ae 0e 00 00       	call   80290b <free_block>
  801a5d:	83 c4 10             	add    $0x10,%esp
		return;
  801a60:	e9 b9 01 00 00       	jmp    801c1e <free+0x218>
	}
	uint32 size = usz[index];
  801a65:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a68:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801a6f:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  801a72:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a75:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  801a78:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801a7f:	a1 08 40 80 00       	mov    0x804008,%eax
  801a84:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801a87:	eb 1b                	jmp    801aa4 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  801a89:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a8c:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801a8f:	73 1e                	jae    801aaf <free+0xa9>
  801a91:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a94:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801a97:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a9a:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801aa1:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801aa4:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801aab:	75 dc                	jne    801a89 <free+0x83>
  801aad:	eb 01                	jmp    801ab0 <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  801aaf:	90                   	nop
	}
	uaddgap(insertidx, cur);
  801ab0:	83 ec 08             	sub    $0x8,%esp
  801ab3:	ff 75 e0             	pushl  -0x20(%ebp)
  801ab6:	ff 75 f0             	pushl  -0x10(%ebp)
  801ab9:	e8 ea fb ff ff       	call   8016a8 <uaddgap>
  801abe:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  801ac1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ac4:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801acb:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  801ace:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ad1:	8b 04 85 a0 41 98 00 	mov    0x9841a0(,%eax,4),%eax
  801ad8:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  801adb:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  801ae2:	74 55                	je     801b39 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  801ae4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ae7:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801aee:	c1 e8 0c             	shr    $0xc,%eax
  801af1:	89 c2                	mov    %eax,%edx
  801af3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801af6:	01 d0                	add    %edx,%eax
  801af8:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801afb:	75 3c                	jne    801b39 <free+0x133>
			usz[cur] += usz[nxt];
  801afd:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b00:	8b 14 85 60 41 88 00 	mov    0x884160(,%eax,4),%edx
  801b07:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801b0a:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801b11:	01 c2                	add    %eax,%edx
  801b13:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b16:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
			usz[nxt] = 0;
  801b1d:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801b20:	c7 04 85 60 41 88 00 	movl   $0x0,0x884160(,%eax,4)
  801b27:	00 00 00 00 
			uremgap(nxt);
  801b2b:	83 ec 0c             	sub    $0xc,%esp
  801b2e:	ff 75 dc             	pushl  -0x24(%ebp)
  801b31:	e8 d6 fa ff ff       	call   80160c <uremgap>
  801b36:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  801b39:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  801b40:	74 5b                	je     801b9d <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  801b42:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b45:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801b4c:	c1 e8 0c             	shr    $0xc,%eax
  801b4f:	89 c2                	mov    %eax,%edx
  801b51:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b54:	01 d0                	add    %edx,%eax
  801b56:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801b59:	75 42                	jne    801b9d <free+0x197>
			usz[prv] += usz[cur];
  801b5b:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b5e:	8b 14 85 60 41 88 00 	mov    0x884160(,%eax,4),%edx
  801b65:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b68:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801b6f:	01 c2                	add    %eax,%edx
  801b71:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b74:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
			usz[cur] = 0;
  801b7b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b7e:	c7 04 85 60 41 88 00 	movl   $0x0,0x884160(,%eax,4)
  801b85:	00 00 00 00 
			uremgap(cur);
  801b89:	83 ec 0c             	sub    $0xc,%esp
  801b8c:	ff 75 e0             	pushl  -0x20(%ebp)
  801b8f:	e8 78 fa ff ff       	call   80160c <uremgap>
  801b94:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  801b97:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b9a:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  801b9d:	83 ec 08             	sub    $0x8,%esp
  801ba0:	ff 75 e4             	pushl  -0x1c(%ebp)
  801ba3:	ff 75 ec             	pushl  -0x14(%ebp)
  801ba6:	e8 b8 07 00 00       	call   802363 <sys_free_user_mem>
  801bab:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  801bae:	eb 5c                	jmp    801c0c <free+0x206>
		uint32 tmp = ULastGap;
  801bb0:	a1 0c 40 80 00       	mov    0x80400c,%eax
  801bb5:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  801bb8:	83 ec 0c             	sub    $0xc,%esp
  801bbb:	ff 75 d4             	pushl  -0x2c(%ebp)
  801bbe:	e8 39 fa ff ff       	call   8015fc <ugetaddr>
  801bc3:	83 c4 10             	add    $0x10,%esp
  801bc6:	89 c2                	mov    %eax,%edx
  801bc8:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801bcb:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801bd2:	01 c2                	add    %eax,%edx
  801bd4:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801bd9:	39 c2                	cmp    %eax,%edx
  801bdb:	75 40                	jne    801c1d <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  801bdd:	83 ec 0c             	sub    $0xc,%esp
  801be0:	ff 75 d4             	pushl  -0x2c(%ebp)
  801be3:	e8 14 fa ff ff       	call   8015fc <ugetaddr>
  801be8:	83 c4 10             	add    $0x10,%esp
  801beb:	a3 4c 40 80 00       	mov    %eax,0x80404c
		uremgap(tmp);
  801bf0:	83 ec 0c             	sub    $0xc,%esp
  801bf3:	ff 75 d4             	pushl  -0x2c(%ebp)
  801bf6:	e8 11 fa ff ff       	call   80160c <uremgap>
  801bfb:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  801bfe:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801c01:	c7 04 85 60 41 88 00 	movl   $0x0,0x884160(,%eax,4)
  801c08:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  801c0c:	a1 0c 40 80 00       	mov    0x80400c,%eax
  801c11:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801c16:	75 98                	jne    801bb0 <free+0x1aa>
  801c18:	eb 04                	jmp    801c1e <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801c1a:	90                   	nop
  801c1b:	eb 01                	jmp    801c1e <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  801c1d:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  801c1e:	c9                   	leave  
  801c1f:	c3                   	ret    

00801c20 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  801c20:	55                   	push   %ebp
  801c21:	89 e5                	mov    %esp,%ebp
  801c23:	83 ec 38             	sub    $0x38,%esp
  801c26:	8b 45 10             	mov    0x10(%ebp),%eax
  801c29:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801c2c:	e8 6d f9 ff ff       	call   80159e <uheap_init>
	if (size == 0) return NULL ;
  801c31:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801c35:	75 0a                	jne    801c41 <smalloc+0x21>
  801c37:	b8 00 00 00 00       	mov    $0x0,%eax
  801c3c:	e9 93 00 00 00       	jmp    801cd4 <smalloc+0xb4>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  801c41:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  801c48:	8b 55 0c             	mov    0xc(%ebp),%edx
  801c4b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c4e:	01 d0                	add    %edx,%eax
  801c50:	48                   	dec    %eax
  801c51:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801c54:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c57:	ba 00 00 00 00       	mov    $0x0,%edx
  801c5c:	f7 75 f4             	divl   -0xc(%ebp)
  801c5f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c62:	29 d0                	sub    %edx,%eax
  801c64:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  801c67:	83 ec 0c             	sub    $0xc,%esp
  801c6a:	ff 75 ec             	pushl  -0x14(%ebp)
  801c6d:	e8 4a fb ff ff       	call   8017bc <malloc>
  801c72:	83 c4 10             	add    $0x10,%esp
  801c75:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  801c78:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801c7c:	75 07                	jne    801c85 <smalloc+0x65>
  801c7e:	b8 00 00 00 00       	mov    $0x0,%eax
  801c83:	eb 4f                	jmp    801cd4 <smalloc+0xb4>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  801c85:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  801c89:	ff 75 e8             	pushl  -0x18(%ebp)
  801c8c:	50                   	push   %eax
  801c8d:	ff 75 0c             	pushl  0xc(%ebp)
  801c90:	ff 75 08             	pushl  0x8(%ebp)
  801c93:	e8 87 03 00 00       	call   80201f <sys_create_shared_object>
  801c98:	83 c4 10             	add    $0x10,%esp
  801c9b:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret<=0){
  801c9e:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801ca2:	7f 15                	jg     801cb9 <smalloc+0x99>
		free(va);
  801ca4:	83 ec 0c             	sub    $0xc,%esp
  801ca7:	ff 75 e8             	pushl  -0x18(%ebp)
  801caa:	e8 57 fd ff ff       	call   801a06 <free>
  801caf:	83 c4 10             	add    $0x10,%esp
		return NULL;
  801cb2:	b8 00 00 00 00       	mov    $0x0,%eax
  801cb7:	eb 1b                	jmp    801cd4 <smalloc+0xb4>
	}
	Shared_ID[ugetindex(va)]=ret;
  801cb9:	83 ec 0c             	sub    $0xc,%esp
  801cbc:	ff 75 e8             	pushl  -0x18(%ebp)
  801cbf:	e8 19 f9 ff ff       	call   8015dd <ugetindex>
  801cc4:	83 c4 10             	add    $0x10,%esp
  801cc7:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801cca:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
	return va;
  801cd1:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  801cd4:	c9                   	leave  
  801cd5:	c3                   	ret    

00801cd6 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  801cd6:	55                   	push   %ebp
  801cd7:	89 e5                	mov    %esp,%ebp
  801cd9:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801cdc:	e8 bd f8 ff ff       	call   80159e <uheap_init>
	//==============================================================
	int size = 0;
  801ce1:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int id = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  801ce8:	8b 45 08             	mov    0x8(%ebp),%eax
  801ceb:	83 ec 04             	sub    $0x4,%esp
  801cee:	8d 55 e0             	lea    -0x20(%ebp),%edx
  801cf1:	52                   	push   %edx
  801cf2:	ff 75 0c             	pushl  0xc(%ebp)
  801cf5:	50                   	push   %eax
  801cf6:	e8 4e 03 00 00       	call   802049 <sys_get_share_info>
  801cfb:	83 c4 10             	add    $0x10,%esp
  801cfe:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(id<=0) return NULL;
  801d01:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801d05:	7f 0a                	jg     801d11 <sget+0x3b>
  801d07:	b8 00 00 00 00       	mov    $0x0,%eax
  801d0c:	e9 91 00 00 00       	jmp    801da2 <sget+0xcc>
	size = ROUNDUP(size, PAGE_SIZE);
  801d11:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  801d18:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801d1b:	89 c2                	mov    %eax,%edx
  801d1d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d20:	01 d0                	add    %edx,%eax
  801d22:	48                   	dec    %eax
  801d23:	89 45 ec             	mov    %eax,-0x14(%ebp)
  801d26:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801d29:	ba 00 00 00 00       	mov    $0x0,%edx
  801d2e:	f7 75 f0             	divl   -0x10(%ebp)
  801d31:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801d34:	29 d0                	sub    %edx,%eax
  801d36:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  801d39:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801d3c:	83 ec 0c             	sub    $0xc,%esp
  801d3f:	50                   	push   %eax
  801d40:	e8 77 fa ff ff       	call   8017bc <malloc>
  801d45:	83 c4 10             	add    $0x10,%esp
  801d48:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  801d4b:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801d4f:	75 07                	jne    801d58 <sget+0x82>
  801d51:	b8 00 00 00 00       	mov    $0x0,%eax
  801d56:	eb 4a                	jmp    801da2 <sget+0xcc>
	int ret = sys_get_shared_object(id, va);
  801d58:	83 ec 08             	sub    $0x8,%esp
  801d5b:	ff 75 e8             	pushl  -0x18(%ebp)
  801d5e:	ff 75 f4             	pushl  -0xc(%ebp)
  801d61:	e8 01 03 00 00       	call   802067 <sys_get_shared_object>
  801d66:	83 c4 10             	add    $0x10,%esp
  801d69:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret){
  801d6c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801d70:	74 15                	je     801d87 <sget+0xb1>
		free(va);
  801d72:	83 ec 0c             	sub    $0xc,%esp
  801d75:	ff 75 e8             	pushl  -0x18(%ebp)
  801d78:	e8 89 fc ff ff       	call   801a06 <free>
  801d7d:	83 c4 10             	add    $0x10,%esp
		return NULL;
  801d80:	b8 00 00 00 00       	mov    $0x0,%eax
  801d85:	eb 1b                	jmp    801da2 <sget+0xcc>
	}
	Shared_ID[ugetindex(va)]=id;
  801d87:	83 ec 0c             	sub    $0xc,%esp
  801d8a:	ff 75 e8             	pushl  -0x18(%ebp)
  801d8d:	e8 4b f8 ff ff       	call   8015dd <ugetindex>
  801d92:	83 c4 10             	add    $0x10,%esp
  801d95:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801d98:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
	return va;
  801d9f:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  801da2:	c9                   	leave  
  801da3:	c3                   	ret    

00801da4 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  801da4:	55                   	push   %ebp
  801da5:	89 e5                	mov    %esp,%ebp
  801da7:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
  801daa:	8b 45 08             	mov    0x8(%ebp),%eax
  801dad:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  801db0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801db3:	85 c0                	test   %eax,%eax
  801db5:	79 6b                	jns    801e22 <sfree+0x7e>
  801db7:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801dbc:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  801dbf:	73 61                	jae    801e22 <sfree+0x7e>
  801dc1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801dc4:	25 ff 0f 00 00       	and    $0xfff,%eax
  801dc9:	85 c0                	test   %eax,%eax
  801dcb:	75 55                	jne    801e22 <sfree+0x7e>
	uint32 i = ugetindex(virtual_address);
  801dcd:	ff 75 08             	pushl  0x8(%ebp)
  801dd0:	e8 08 f8 ff ff       	call   8015dd <ugetindex>
  801dd5:	83 c4 04             	add    $0x4,%esp
  801dd8:	89 45 f0             	mov    %eax,-0x10(%ebp)
	uint32 id = Shared_ID[i];
  801ddb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801dde:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801de5:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  801de8:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801dec:	74 37                	je     801e25 <sfree+0x81>
  801dee:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801df1:	83 ec 08             	sub    $0x8,%esp
  801df4:	ff 75 08             	pushl  0x8(%ebp)
  801df7:	50                   	push   %eax
  801df8:	e8 87 02 00 00       	call   802084 <sys_delete_shared_object>
  801dfd:	83 c4 10             	add    $0x10,%esp
  801e00:	85 c0                	test   %eax,%eax
  801e02:	75 21                	jne    801e25 <sfree+0x81>
	Shared_ID[i]=0;
  801e04:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e07:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801e0e:	00 00 00 00 
	free(virtual_address);
  801e12:	83 ec 0c             	sub    $0xc,%esp
  801e15:	ff 75 08             	pushl  0x8(%ebp)
  801e18:	e8 e9 fb ff ff       	call   801a06 <free>
  801e1d:	83 c4 10             	add    $0x10,%esp
  801e20:	eb 04                	jmp    801e26 <sfree+0x82>
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  801e22:	90                   	nop
  801e23:	eb 01                	jmp    801e26 <sfree+0x82>
	uint32 i = ugetindex(virtual_address);
	uint32 id = Shared_ID[i];
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  801e25:	90                   	nop
	Shared_ID[i]=0;
	free(virtual_address);
}
  801e26:	c9                   	leave  
  801e27:	c3                   	ret    

00801e28 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801e28:	55                   	push   %ebp
  801e29:	89 e5                	mov    %esp,%ebp
  801e2b:	57                   	push   %edi
  801e2c:	56                   	push   %esi
  801e2d:	53                   	push   %ebx
  801e2e:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801e31:	8b 45 08             	mov    0x8(%ebp),%eax
  801e34:	8b 55 0c             	mov    0xc(%ebp),%edx
  801e37:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801e3a:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801e3d:	8b 7d 18             	mov    0x18(%ebp),%edi
  801e40:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801e43:	cd 30                	int    $0x30
  801e45:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801e48:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801e4b:	83 c4 10             	add    $0x10,%esp
  801e4e:	5b                   	pop    %ebx
  801e4f:	5e                   	pop    %esi
  801e50:	5f                   	pop    %edi
  801e51:	5d                   	pop    %ebp
  801e52:	c3                   	ret    

00801e53 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801e53:	55                   	push   %ebp
  801e54:	89 e5                	mov    %esp,%ebp
  801e56:	83 ec 04             	sub    $0x4,%esp
  801e59:	8b 45 10             	mov    0x10(%ebp),%eax
  801e5c:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801e5f:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801e62:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801e66:	8b 45 08             	mov    0x8(%ebp),%eax
  801e69:	6a 00                	push   $0x0
  801e6b:	51                   	push   %ecx
  801e6c:	52                   	push   %edx
  801e6d:	ff 75 0c             	pushl  0xc(%ebp)
  801e70:	50                   	push   %eax
  801e71:	6a 00                	push   $0x0
  801e73:	e8 b0 ff ff ff       	call   801e28 <syscall>
  801e78:	83 c4 18             	add    $0x18,%esp
}
  801e7b:	90                   	nop
  801e7c:	c9                   	leave  
  801e7d:	c3                   	ret    

00801e7e <sys_cgetc>:

int
sys_cgetc(void)
{
  801e7e:	55                   	push   %ebp
  801e7f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801e81:	6a 00                	push   $0x0
  801e83:	6a 00                	push   $0x0
  801e85:	6a 00                	push   $0x0
  801e87:	6a 00                	push   $0x0
  801e89:	6a 00                	push   $0x0
  801e8b:	6a 02                	push   $0x2
  801e8d:	e8 96 ff ff ff       	call   801e28 <syscall>
  801e92:	83 c4 18             	add    $0x18,%esp
}
  801e95:	c9                   	leave  
  801e96:	c3                   	ret    

00801e97 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801e97:	55                   	push   %ebp
  801e98:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801e9a:	6a 00                	push   $0x0
  801e9c:	6a 00                	push   $0x0
  801e9e:	6a 00                	push   $0x0
  801ea0:	6a 00                	push   $0x0
  801ea2:	6a 00                	push   $0x0
  801ea4:	6a 03                	push   $0x3
  801ea6:	e8 7d ff ff ff       	call   801e28 <syscall>
  801eab:	83 c4 18             	add    $0x18,%esp
}
  801eae:	90                   	nop
  801eaf:	c9                   	leave  
  801eb0:	c3                   	ret    

00801eb1 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801eb1:	55                   	push   %ebp
  801eb2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801eb4:	6a 00                	push   $0x0
  801eb6:	6a 00                	push   $0x0
  801eb8:	6a 00                	push   $0x0
  801eba:	6a 00                	push   $0x0
  801ebc:	6a 00                	push   $0x0
  801ebe:	6a 04                	push   $0x4
  801ec0:	e8 63 ff ff ff       	call   801e28 <syscall>
  801ec5:	83 c4 18             	add    $0x18,%esp
}
  801ec8:	90                   	nop
  801ec9:	c9                   	leave  
  801eca:	c3                   	ret    

00801ecb <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801ecb:	55                   	push   %ebp
  801ecc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801ece:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ed1:	8b 45 08             	mov    0x8(%ebp),%eax
  801ed4:	6a 00                	push   $0x0
  801ed6:	6a 00                	push   $0x0
  801ed8:	6a 00                	push   $0x0
  801eda:	52                   	push   %edx
  801edb:	50                   	push   %eax
  801edc:	6a 08                	push   $0x8
  801ede:	e8 45 ff ff ff       	call   801e28 <syscall>
  801ee3:	83 c4 18             	add    $0x18,%esp
}
  801ee6:	c9                   	leave  
  801ee7:	c3                   	ret    

00801ee8 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801ee8:	55                   	push   %ebp
  801ee9:	89 e5                	mov    %esp,%ebp
  801eeb:	56                   	push   %esi
  801eec:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801eed:	8b 75 18             	mov    0x18(%ebp),%esi
  801ef0:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801ef3:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801ef6:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ef9:	8b 45 08             	mov    0x8(%ebp),%eax
  801efc:	56                   	push   %esi
  801efd:	53                   	push   %ebx
  801efe:	51                   	push   %ecx
  801eff:	52                   	push   %edx
  801f00:	50                   	push   %eax
  801f01:	6a 09                	push   $0x9
  801f03:	e8 20 ff ff ff       	call   801e28 <syscall>
  801f08:	83 c4 18             	add    $0x18,%esp
}
  801f0b:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801f0e:	5b                   	pop    %ebx
  801f0f:	5e                   	pop    %esi
  801f10:	5d                   	pop    %ebp
  801f11:	c3                   	ret    

00801f12 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801f12:	55                   	push   %ebp
  801f13:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801f15:	6a 00                	push   $0x0
  801f17:	6a 00                	push   $0x0
  801f19:	6a 00                	push   $0x0
  801f1b:	6a 00                	push   $0x0
  801f1d:	ff 75 08             	pushl  0x8(%ebp)
  801f20:	6a 0a                	push   $0xa
  801f22:	e8 01 ff ff ff       	call   801e28 <syscall>
  801f27:	83 c4 18             	add    $0x18,%esp
}
  801f2a:	c9                   	leave  
  801f2b:	c3                   	ret    

00801f2c <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801f2c:	55                   	push   %ebp
  801f2d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801f2f:	6a 00                	push   $0x0
  801f31:	6a 00                	push   $0x0
  801f33:	6a 00                	push   $0x0
  801f35:	ff 75 0c             	pushl  0xc(%ebp)
  801f38:	ff 75 08             	pushl  0x8(%ebp)
  801f3b:	6a 0b                	push   $0xb
  801f3d:	e8 e6 fe ff ff       	call   801e28 <syscall>
  801f42:	83 c4 18             	add    $0x18,%esp
}
  801f45:	c9                   	leave  
  801f46:	c3                   	ret    

00801f47 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801f47:	55                   	push   %ebp
  801f48:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801f4a:	6a 00                	push   $0x0
  801f4c:	6a 00                	push   $0x0
  801f4e:	6a 00                	push   $0x0
  801f50:	6a 00                	push   $0x0
  801f52:	6a 00                	push   $0x0
  801f54:	6a 0c                	push   $0xc
  801f56:	e8 cd fe ff ff       	call   801e28 <syscall>
  801f5b:	83 c4 18             	add    $0x18,%esp
}
  801f5e:	c9                   	leave  
  801f5f:	c3                   	ret    

00801f60 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801f60:	55                   	push   %ebp
  801f61:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801f63:	6a 00                	push   $0x0
  801f65:	6a 00                	push   $0x0
  801f67:	6a 00                	push   $0x0
  801f69:	6a 00                	push   $0x0
  801f6b:	6a 00                	push   $0x0
  801f6d:	6a 0d                	push   $0xd
  801f6f:	e8 b4 fe ff ff       	call   801e28 <syscall>
  801f74:	83 c4 18             	add    $0x18,%esp
}
  801f77:	c9                   	leave  
  801f78:	c3                   	ret    

00801f79 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801f79:	55                   	push   %ebp
  801f7a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801f7c:	6a 00                	push   $0x0
  801f7e:	6a 00                	push   $0x0
  801f80:	6a 00                	push   $0x0
  801f82:	6a 00                	push   $0x0
  801f84:	6a 00                	push   $0x0
  801f86:	6a 0e                	push   $0xe
  801f88:	e8 9b fe ff ff       	call   801e28 <syscall>
  801f8d:	83 c4 18             	add    $0x18,%esp
}
  801f90:	c9                   	leave  
  801f91:	c3                   	ret    

00801f92 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801f92:	55                   	push   %ebp
  801f93:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801f95:	6a 00                	push   $0x0
  801f97:	6a 00                	push   $0x0
  801f99:	6a 00                	push   $0x0
  801f9b:	6a 00                	push   $0x0
  801f9d:	6a 00                	push   $0x0
  801f9f:	6a 0f                	push   $0xf
  801fa1:	e8 82 fe ff ff       	call   801e28 <syscall>
  801fa6:	83 c4 18             	add    $0x18,%esp
}
  801fa9:	c9                   	leave  
  801faa:	c3                   	ret    

00801fab <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801fab:	55                   	push   %ebp
  801fac:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801fae:	6a 00                	push   $0x0
  801fb0:	6a 00                	push   $0x0
  801fb2:	6a 00                	push   $0x0
  801fb4:	6a 00                	push   $0x0
  801fb6:	ff 75 08             	pushl  0x8(%ebp)
  801fb9:	6a 10                	push   $0x10
  801fbb:	e8 68 fe ff ff       	call   801e28 <syscall>
  801fc0:	83 c4 18             	add    $0x18,%esp
}
  801fc3:	c9                   	leave  
  801fc4:	c3                   	ret    

00801fc5 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801fc5:	55                   	push   %ebp
  801fc6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801fc8:	6a 00                	push   $0x0
  801fca:	6a 00                	push   $0x0
  801fcc:	6a 00                	push   $0x0
  801fce:	6a 00                	push   $0x0
  801fd0:	6a 00                	push   $0x0
  801fd2:	6a 11                	push   $0x11
  801fd4:	e8 4f fe ff ff       	call   801e28 <syscall>
  801fd9:	83 c4 18             	add    $0x18,%esp
}
  801fdc:	90                   	nop
  801fdd:	c9                   	leave  
  801fde:	c3                   	ret    

00801fdf <sys_cputc>:

void
sys_cputc(const char c)
{
  801fdf:	55                   	push   %ebp
  801fe0:	89 e5                	mov    %esp,%ebp
  801fe2:	83 ec 04             	sub    $0x4,%esp
  801fe5:	8b 45 08             	mov    0x8(%ebp),%eax
  801fe8:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801feb:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801fef:	6a 00                	push   $0x0
  801ff1:	6a 00                	push   $0x0
  801ff3:	6a 00                	push   $0x0
  801ff5:	6a 00                	push   $0x0
  801ff7:	50                   	push   %eax
  801ff8:	6a 01                	push   $0x1
  801ffa:	e8 29 fe ff ff       	call   801e28 <syscall>
  801fff:	83 c4 18             	add    $0x18,%esp
}
  802002:	90                   	nop
  802003:	c9                   	leave  
  802004:	c3                   	ret    

00802005 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  802005:	55                   	push   %ebp
  802006:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  802008:	6a 00                	push   $0x0
  80200a:	6a 00                	push   $0x0
  80200c:	6a 00                	push   $0x0
  80200e:	6a 00                	push   $0x0
  802010:	6a 00                	push   $0x0
  802012:	6a 14                	push   $0x14
  802014:	e8 0f fe ff ff       	call   801e28 <syscall>
  802019:	83 c4 18             	add    $0x18,%esp
}
  80201c:	90                   	nop
  80201d:	c9                   	leave  
  80201e:	c3                   	ret    

0080201f <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  80201f:	55                   	push   %ebp
  802020:	89 e5                	mov    %esp,%ebp
  802022:	83 ec 04             	sub    $0x4,%esp
  802025:	8b 45 10             	mov    0x10(%ebp),%eax
  802028:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  80202b:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80202e:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802032:	8b 45 08             	mov    0x8(%ebp),%eax
  802035:	6a 00                	push   $0x0
  802037:	51                   	push   %ecx
  802038:	52                   	push   %edx
  802039:	ff 75 0c             	pushl  0xc(%ebp)
  80203c:	50                   	push   %eax
  80203d:	6a 15                	push   $0x15
  80203f:	e8 e4 fd ff ff       	call   801e28 <syscall>
  802044:	83 c4 18             	add    $0x18,%esp
}
  802047:	c9                   	leave  
  802048:	c3                   	ret    

00802049 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  802049:	55                   	push   %ebp
  80204a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  80204c:	8b 55 10             	mov    0x10(%ebp),%edx
  80204f:	8b 45 0c             	mov    0xc(%ebp),%eax
  802052:	6a 00                	push   $0x0
  802054:	6a 00                	push   $0x0
  802056:	52                   	push   %edx
  802057:	50                   	push   %eax
  802058:	ff 75 08             	pushl  0x8(%ebp)
  80205b:	6a 16                	push   $0x16
  80205d:	e8 c6 fd ff ff       	call   801e28 <syscall>
  802062:	83 c4 18             	add    $0x18,%esp
}
  802065:	c9                   	leave  
  802066:	c3                   	ret    

00802067 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  802067:	55                   	push   %ebp
  802068:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80206a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80206d:	8b 45 08             	mov    0x8(%ebp),%eax
  802070:	6a 00                	push   $0x0
  802072:	6a 00                	push   $0x0
  802074:	6a 00                	push   $0x0
  802076:	52                   	push   %edx
  802077:	50                   	push   %eax
  802078:	6a 17                	push   $0x17
  80207a:	e8 a9 fd ff ff       	call   801e28 <syscall>
  80207f:	83 c4 18             	add    $0x18,%esp
}
  802082:	c9                   	leave  
  802083:	c3                   	ret    

00802084 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  802084:	55                   	push   %ebp
  802085:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802087:	8b 55 0c             	mov    0xc(%ebp),%edx
  80208a:	8b 45 08             	mov    0x8(%ebp),%eax
  80208d:	6a 00                	push   $0x0
  80208f:	6a 00                	push   $0x0
  802091:	6a 00                	push   $0x0
  802093:	52                   	push   %edx
  802094:	50                   	push   %eax
  802095:	6a 18                	push   $0x18
  802097:	e8 8c fd ff ff       	call   801e28 <syscall>
  80209c:	83 c4 18             	add    $0x18,%esp
}
  80209f:	c9                   	leave  
  8020a0:	c3                   	ret    

008020a1 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8020a1:	55                   	push   %ebp
  8020a2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8020a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8020a7:	6a 00                	push   $0x0
  8020a9:	ff 75 14             	pushl  0x14(%ebp)
  8020ac:	ff 75 10             	pushl  0x10(%ebp)
  8020af:	ff 75 0c             	pushl  0xc(%ebp)
  8020b2:	50                   	push   %eax
  8020b3:	6a 19                	push   $0x19
  8020b5:	e8 6e fd ff ff       	call   801e28 <syscall>
  8020ba:	83 c4 18             	add    $0x18,%esp
}
  8020bd:	c9                   	leave  
  8020be:	c3                   	ret    

008020bf <sys_run_env>:

void sys_run_env(int32 envId)
{
  8020bf:	55                   	push   %ebp
  8020c0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8020c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8020c5:	6a 00                	push   $0x0
  8020c7:	6a 00                	push   $0x0
  8020c9:	6a 00                	push   $0x0
  8020cb:	6a 00                	push   $0x0
  8020cd:	50                   	push   %eax
  8020ce:	6a 1a                	push   $0x1a
  8020d0:	e8 53 fd ff ff       	call   801e28 <syscall>
  8020d5:	83 c4 18             	add    $0x18,%esp
}
  8020d8:	90                   	nop
  8020d9:	c9                   	leave  
  8020da:	c3                   	ret    

008020db <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8020db:	55                   	push   %ebp
  8020dc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8020de:	8b 45 08             	mov    0x8(%ebp),%eax
  8020e1:	6a 00                	push   $0x0
  8020e3:	6a 00                	push   $0x0
  8020e5:	6a 00                	push   $0x0
  8020e7:	6a 00                	push   $0x0
  8020e9:	50                   	push   %eax
  8020ea:	6a 1b                	push   $0x1b
  8020ec:	e8 37 fd ff ff       	call   801e28 <syscall>
  8020f1:	83 c4 18             	add    $0x18,%esp
}
  8020f4:	c9                   	leave  
  8020f5:	c3                   	ret    

008020f6 <sys_getenvid>:

int32 sys_getenvid(void)
{
  8020f6:	55                   	push   %ebp
  8020f7:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8020f9:	6a 00                	push   $0x0
  8020fb:	6a 00                	push   $0x0
  8020fd:	6a 00                	push   $0x0
  8020ff:	6a 00                	push   $0x0
  802101:	6a 00                	push   $0x0
  802103:	6a 05                	push   $0x5
  802105:	e8 1e fd ff ff       	call   801e28 <syscall>
  80210a:	83 c4 18             	add    $0x18,%esp
}
  80210d:	c9                   	leave  
  80210e:	c3                   	ret    

0080210f <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  80210f:	55                   	push   %ebp
  802110:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  802112:	6a 00                	push   $0x0
  802114:	6a 00                	push   $0x0
  802116:	6a 00                	push   $0x0
  802118:	6a 00                	push   $0x0
  80211a:	6a 00                	push   $0x0
  80211c:	6a 06                	push   $0x6
  80211e:	e8 05 fd ff ff       	call   801e28 <syscall>
  802123:	83 c4 18             	add    $0x18,%esp
}
  802126:	c9                   	leave  
  802127:	c3                   	ret    

00802128 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  802128:	55                   	push   %ebp
  802129:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  80212b:	6a 00                	push   $0x0
  80212d:	6a 00                	push   $0x0
  80212f:	6a 00                	push   $0x0
  802131:	6a 00                	push   $0x0
  802133:	6a 00                	push   $0x0
  802135:	6a 07                	push   $0x7
  802137:	e8 ec fc ff ff       	call   801e28 <syscall>
  80213c:	83 c4 18             	add    $0x18,%esp
}
  80213f:	c9                   	leave  
  802140:	c3                   	ret    

00802141 <sys_exit_env>:


void sys_exit_env(void)
{
  802141:	55                   	push   %ebp
  802142:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  802144:	6a 00                	push   $0x0
  802146:	6a 00                	push   $0x0
  802148:	6a 00                	push   $0x0
  80214a:	6a 00                	push   $0x0
  80214c:	6a 00                	push   $0x0
  80214e:	6a 1c                	push   $0x1c
  802150:	e8 d3 fc ff ff       	call   801e28 <syscall>
  802155:	83 c4 18             	add    $0x18,%esp
}
  802158:	90                   	nop
  802159:	c9                   	leave  
  80215a:	c3                   	ret    

0080215b <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  80215b:	55                   	push   %ebp
  80215c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  80215e:	6a 00                	push   $0x0
  802160:	6a 00                	push   $0x0
  802162:	ff 75 10             	pushl  0x10(%ebp)
  802165:	ff 75 0c             	pushl  0xc(%ebp)
  802168:	ff 75 08             	pushl  0x8(%ebp)
  80216b:	6a 13                	push   $0x13
  80216d:	e8 b6 fc ff ff       	call   801e28 <syscall>
  802172:	83 c4 18             	add    $0x18,%esp
	return ;
  802175:	90                   	nop
}
  802176:	c9                   	leave  
  802177:	c3                   	ret    

00802178 <sys_rcr2>:
uint32 sys_rcr2()
{
  802178:	55                   	push   %ebp
  802179:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  80217b:	6a 00                	push   $0x0
  80217d:	6a 00                	push   $0x0
  80217f:	6a 00                	push   $0x0
  802181:	6a 00                	push   $0x0
  802183:	6a 00                	push   $0x0
  802185:	6a 1e                	push   $0x1e
  802187:	e8 9c fc ff ff       	call   801e28 <syscall>
  80218c:	83 c4 18             	add    $0x18,%esp
}
  80218f:	c9                   	leave  
  802190:	c3                   	ret    

00802191 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  802191:	55                   	push   %ebp
  802192:	89 e5                	mov    %esp,%ebp
  802194:	83 ec 04             	sub    $0x4,%esp
  802197:	8b 45 08             	mov    0x8(%ebp),%eax
  80219a:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  80219d:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8021a1:	6a 00                	push   $0x0
  8021a3:	6a 00                	push   $0x0
  8021a5:	6a 00                	push   $0x0
  8021a7:	6a 00                	push   $0x0
  8021a9:	50                   	push   %eax
  8021aa:	6a 1f                	push   $0x1f
  8021ac:	e8 77 fc ff ff       	call   801e28 <syscall>
  8021b1:	83 c4 18             	add    $0x18,%esp
	return ;
  8021b4:	90                   	nop
}
  8021b5:	c9                   	leave  
  8021b6:	c3                   	ret    

008021b7 <rsttst>:
void rsttst()
{
  8021b7:	55                   	push   %ebp
  8021b8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8021ba:	6a 00                	push   $0x0
  8021bc:	6a 00                	push   $0x0
  8021be:	6a 00                	push   $0x0
  8021c0:	6a 00                	push   $0x0
  8021c2:	6a 00                	push   $0x0
  8021c4:	6a 21                	push   $0x21
  8021c6:	e8 5d fc ff ff       	call   801e28 <syscall>
  8021cb:	83 c4 18             	add    $0x18,%esp
	return ;
  8021ce:	90                   	nop
}
  8021cf:	c9                   	leave  
  8021d0:	c3                   	ret    

008021d1 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8021d1:	55                   	push   %ebp
  8021d2:	89 e5                	mov    %esp,%ebp
  8021d4:	83 ec 04             	sub    $0x4,%esp
  8021d7:	8b 45 14             	mov    0x14(%ebp),%eax
  8021da:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8021dd:	8b 55 18             	mov    0x18(%ebp),%edx
  8021e0:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8021e4:	52                   	push   %edx
  8021e5:	50                   	push   %eax
  8021e6:	ff 75 10             	pushl  0x10(%ebp)
  8021e9:	ff 75 0c             	pushl  0xc(%ebp)
  8021ec:	ff 75 08             	pushl  0x8(%ebp)
  8021ef:	6a 20                	push   $0x20
  8021f1:	e8 32 fc ff ff       	call   801e28 <syscall>
  8021f6:	83 c4 18             	add    $0x18,%esp
	return ;
  8021f9:	90                   	nop
}
  8021fa:	c9                   	leave  
  8021fb:	c3                   	ret    

008021fc <chktst>:
void chktst(uint32 n)
{
  8021fc:	55                   	push   %ebp
  8021fd:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8021ff:	6a 00                	push   $0x0
  802201:	6a 00                	push   $0x0
  802203:	6a 00                	push   $0x0
  802205:	6a 00                	push   $0x0
  802207:	ff 75 08             	pushl  0x8(%ebp)
  80220a:	6a 22                	push   $0x22
  80220c:	e8 17 fc ff ff       	call   801e28 <syscall>
  802211:	83 c4 18             	add    $0x18,%esp
	return ;
  802214:	90                   	nop
}
  802215:	c9                   	leave  
  802216:	c3                   	ret    

00802217 <inctst>:

void inctst()
{
  802217:	55                   	push   %ebp
  802218:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  80221a:	6a 00                	push   $0x0
  80221c:	6a 00                	push   $0x0
  80221e:	6a 00                	push   $0x0
  802220:	6a 00                	push   $0x0
  802222:	6a 00                	push   $0x0
  802224:	6a 23                	push   $0x23
  802226:	e8 fd fb ff ff       	call   801e28 <syscall>
  80222b:	83 c4 18             	add    $0x18,%esp
	return ;
  80222e:	90                   	nop
}
  80222f:	c9                   	leave  
  802230:	c3                   	ret    

00802231 <gettst>:
uint32 gettst()
{
  802231:	55                   	push   %ebp
  802232:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  802234:	6a 00                	push   $0x0
  802236:	6a 00                	push   $0x0
  802238:	6a 00                	push   $0x0
  80223a:	6a 00                	push   $0x0
  80223c:	6a 00                	push   $0x0
  80223e:	6a 24                	push   $0x24
  802240:	e8 e3 fb ff ff       	call   801e28 <syscall>
  802245:	83 c4 18             	add    $0x18,%esp
}
  802248:	c9                   	leave  
  802249:	c3                   	ret    

0080224a <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  80224a:	55                   	push   %ebp
  80224b:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  80224d:	6a 00                	push   $0x0
  80224f:	6a 00                	push   $0x0
  802251:	6a 00                	push   $0x0
  802253:	6a 00                	push   $0x0
  802255:	6a 00                	push   $0x0
  802257:	6a 25                	push   $0x25
  802259:	e8 ca fb ff ff       	call   801e28 <syscall>
  80225e:	83 c4 18             	add    $0x18,%esp
  802261:	a3 48 40 80 00       	mov    %eax,0x804048
	return uheapPlaceStrategy ;
  802266:	a1 48 40 80 00       	mov    0x804048,%eax
}
  80226b:	c9                   	leave  
  80226c:	c3                   	ret    

0080226d <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  80226d:	55                   	push   %ebp
  80226e:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  802270:	8b 45 08             	mov    0x8(%ebp),%eax
  802273:	a3 48 40 80 00       	mov    %eax,0x804048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  802278:	6a 00                	push   $0x0
  80227a:	6a 00                	push   $0x0
  80227c:	6a 00                	push   $0x0
  80227e:	6a 00                	push   $0x0
  802280:	ff 75 08             	pushl  0x8(%ebp)
  802283:	6a 26                	push   $0x26
  802285:	e8 9e fb ff ff       	call   801e28 <syscall>
  80228a:	83 c4 18             	add    $0x18,%esp
	return ;
  80228d:	90                   	nop
}
  80228e:	c9                   	leave  
  80228f:	c3                   	ret    

00802290 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  802290:	55                   	push   %ebp
  802291:	89 e5                	mov    %esp,%ebp
  802293:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  802294:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802297:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80229a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80229d:	8b 45 08             	mov    0x8(%ebp),%eax
  8022a0:	6a 00                	push   $0x0
  8022a2:	53                   	push   %ebx
  8022a3:	51                   	push   %ecx
  8022a4:	52                   	push   %edx
  8022a5:	50                   	push   %eax
  8022a6:	6a 27                	push   $0x27
  8022a8:	e8 7b fb ff ff       	call   801e28 <syscall>
  8022ad:	83 c4 18             	add    $0x18,%esp
}
  8022b0:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8022b3:	c9                   	leave  
  8022b4:	c3                   	ret    

008022b5 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8022b5:	55                   	push   %ebp
  8022b6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8022b8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8022bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8022be:	6a 00                	push   $0x0
  8022c0:	6a 00                	push   $0x0
  8022c2:	6a 00                	push   $0x0
  8022c4:	52                   	push   %edx
  8022c5:	50                   	push   %eax
  8022c6:	6a 28                	push   $0x28
  8022c8:	e8 5b fb ff ff       	call   801e28 <syscall>
  8022cd:	83 c4 18             	add    $0x18,%esp
}
  8022d0:	c9                   	leave  
  8022d1:	c3                   	ret    

008022d2 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8022d2:	55                   	push   %ebp
  8022d3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8022d5:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8022d8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8022db:	8b 45 08             	mov    0x8(%ebp),%eax
  8022de:	6a 00                	push   $0x0
  8022e0:	51                   	push   %ecx
  8022e1:	ff 75 10             	pushl  0x10(%ebp)
  8022e4:	52                   	push   %edx
  8022e5:	50                   	push   %eax
  8022e6:	6a 29                	push   $0x29
  8022e8:	e8 3b fb ff ff       	call   801e28 <syscall>
  8022ed:	83 c4 18             	add    $0x18,%esp
}
  8022f0:	c9                   	leave  
  8022f1:	c3                   	ret    

008022f2 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8022f2:	55                   	push   %ebp
  8022f3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8022f5:	6a 00                	push   $0x0
  8022f7:	6a 00                	push   $0x0
  8022f9:	ff 75 10             	pushl  0x10(%ebp)
  8022fc:	ff 75 0c             	pushl  0xc(%ebp)
  8022ff:	ff 75 08             	pushl  0x8(%ebp)
  802302:	6a 12                	push   $0x12
  802304:	e8 1f fb ff ff       	call   801e28 <syscall>
  802309:	83 c4 18             	add    $0x18,%esp
	return ;
  80230c:	90                   	nop
}
  80230d:	c9                   	leave  
  80230e:	c3                   	ret    

0080230f <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  80230f:	55                   	push   %ebp
  802310:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  802312:	8b 55 0c             	mov    0xc(%ebp),%edx
  802315:	8b 45 08             	mov    0x8(%ebp),%eax
  802318:	6a 00                	push   $0x0
  80231a:	6a 00                	push   $0x0
  80231c:	6a 00                	push   $0x0
  80231e:	52                   	push   %edx
  80231f:	50                   	push   %eax
  802320:	6a 2a                	push   $0x2a
  802322:	e8 01 fb ff ff       	call   801e28 <syscall>
  802327:	83 c4 18             	add    $0x18,%esp
	return;
  80232a:	90                   	nop
}
  80232b:	c9                   	leave  
  80232c:	c3                   	ret    

0080232d <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  80232d:	55                   	push   %ebp
  80232e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  802330:	6a 00                	push   $0x0
  802332:	6a 00                	push   $0x0
  802334:	6a 00                	push   $0x0
  802336:	6a 00                	push   $0x0
  802338:	6a 00                	push   $0x0
  80233a:	6a 2b                	push   $0x2b
  80233c:	e8 e7 fa ff ff       	call   801e28 <syscall>
  802341:	83 c4 18             	add    $0x18,%esp
}
  802344:	c9                   	leave  
  802345:	c3                   	ret    

00802346 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802346:	55                   	push   %ebp
  802347:	89 e5                	mov    %esp,%ebp
  802349:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  80234c:	83 ec 04             	sub    $0x4,%esp
  80234f:	68 c8 38 80 00       	push   $0x8038c8
  802354:	68 0a 01 00 00       	push   $0x10a
  802359:	68 d8 38 80 00       	push   $0x8038d8
  80235e:	e8 88 e0 ff ff       	call   8003eb <_panic>

00802363 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802363:	55                   	push   %ebp
  802364:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802366:	6a 00                	push   $0x0
  802368:	6a 00                	push   $0x0
  80236a:	6a 00                	push   $0x0
  80236c:	ff 75 0c             	pushl  0xc(%ebp)
  80236f:	ff 75 08             	pushl  0x8(%ebp)
  802372:	6a 33                	push   $0x33
  802374:	e8 af fa ff ff       	call   801e28 <syscall>
  802379:	83 c4 18             	add    $0x18,%esp
	return;
  80237c:	90                   	nop
}
  80237d:	c9                   	leave  
  80237e:	c3                   	ret    

0080237f <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  80237f:	55                   	push   %ebp
  802380:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  802382:	6a 00                	push   $0x0
  802384:	6a 00                	push   $0x0
  802386:	6a 00                	push   $0x0
  802388:	ff 75 0c             	pushl  0xc(%ebp)
  80238b:	ff 75 08             	pushl  0x8(%ebp)
  80238e:	6a 34                	push   $0x34
  802390:	e8 93 fa ff ff       	call   801e28 <syscall>
  802395:	83 c4 18             	add    $0x18,%esp
	return ;
  802398:	90                   	nop
}
  802399:	c9                   	leave  
  80239a:	c3                   	ret    

0080239b <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  80239b:	55                   	push   %ebp
  80239c:	89 e5                	mov    %esp,%ebp
  80239e:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8023a1:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  8023a8:	eb 36                	jmp    8023e0 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  8023aa:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8023ad:	c1 e0 04             	shl    $0x4,%eax
  8023b0:	05 60 40 80 00       	add    $0x804060,%eax
  8023b5:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8023bb:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8023be:	c1 e0 04             	shl    $0x4,%eax
  8023c1:	05 64 40 80 00       	add    $0x804064,%eax
  8023c6:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8023cc:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8023cf:	c1 e0 04             	shl    $0x4,%eax
  8023d2:	05 6c 40 80 00       	add    $0x80406c,%eax
  8023d7:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8023dd:	ff 45 fc             	incl   -0x4(%ebp)
  8023e0:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  8023e4:	7e c4                	jle    8023aa <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  8023e6:	90                   	nop
  8023e7:	c9                   	leave  
  8023e8:	c3                   	ret    

008023e9 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  8023e9:	55                   	push   %ebp
  8023ea:	89 e5                	mov    %esp,%ebp
  8023ec:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8023ef:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  8023f6:	eb 24                	jmp    80241c <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  8023f8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8023fb:	c1 e0 04             	shl    $0x4,%eax
  8023fe:	05 6c 40 80 00       	add    $0x80406c,%eax
  802403:	8b 00                	mov    (%eax),%eax
  802405:	83 ec 04             	sub    $0x4,%esp
  802408:	50                   	push   %eax
  802409:	ff 75 f4             	pushl  -0xc(%ebp)
  80240c:	68 e8 38 80 00       	push   $0x8038e8
  802411:	e8 a3 e2 ff ff       	call   8006b9 <cprintf>
  802416:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802419:	ff 45 f4             	incl   -0xc(%ebp)
  80241c:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802420:	7e d6                	jle    8023f8 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802422:	90                   	nop
  802423:	c9                   	leave  
  802424:	c3                   	ret    

00802425 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  802425:	55                   	push   %ebp
  802426:	89 e5                	mov    %esp,%ebp
  802428:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  80242b:	8b 45 08             	mov    0x8(%ebp),%eax
  80242e:	83 e8 0a             	sub    $0xa,%eax
  802431:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  802434:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802437:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  80243a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80243d:	8a 00                	mov    (%eax),%al
  80243f:	0f b6 c0             	movzbl %al,%eax
  802442:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  802445:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802448:	ba 01 00 00 00       	mov    $0x1,%edx
  80244d:	88 c1                	mov    %al,%cl
  80244f:	d3 e2                	shl    %cl,%edx
  802451:	89 d0                	mov    %edx,%eax

}
  802453:	c9                   	leave  
  802454:	c3                   	ret    

00802455 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  802455:	55                   	push   %ebp
  802456:	89 e5                	mov    %esp,%ebp
  802458:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  80245b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80245f:	75 0a                	jne    80246b <alloc_block+0x16>
  802461:	b8 00 00 00 00       	mov    $0x0,%eax
  802466:	e9 9e 04 00 00       	jmp    802909 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  80246b:	8b 45 08             	mov    0x8(%ebp),%eax
  80246e:	83 c0 0a             	add    $0xa,%eax
  802471:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802474:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  80247b:	eb 1e                	jmp    80249b <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  80247d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802480:	ba 01 00 00 00       	mov    $0x1,%edx
  802485:	88 c1                	mov    %al,%cl
  802487:	d3 e2                	shl    %cl,%edx
  802489:	89 d0                	mov    %edx,%eax
  80248b:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80248e:	72 08                	jb     802498 <alloc_block+0x43>
			level=i;
  802490:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802493:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802496:	eb 09                	jmp    8024a1 <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802498:	ff 45 f0             	incl   -0x10(%ebp)
  80249b:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  80249f:	7e dc                	jle    80247d <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  8024a1:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  8024a8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8024ab:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8024ae:	eb 23                	jmp    8024d3 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  8024b0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8024b3:	c1 e0 04             	shl    $0x4,%eax
  8024b6:	05 6c 40 80 00       	add    $0x80406c,%eax
  8024bb:	8b 00                	mov    (%eax),%eax
  8024bd:	85 c0                	test   %eax,%eax
  8024bf:	74 0f                	je     8024d0 <alloc_block+0x7b>
			found = 1;
  8024c1:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  8024c8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8024cb:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  8024ce:	eb 09                	jmp    8024d9 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  8024d0:	ff 45 e4             	incl   -0x1c(%ebp)
  8024d3:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  8024d7:	7e d7                	jle    8024b0 <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  8024d9:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8024dd:	0f 85 4e 03 00 00    	jne    802831 <alloc_block+0x3dc>

		void *address = create_buddy_space();
  8024e3:	e8 46 f2 ff ff       	call   80172e <create_buddy_space>
  8024e8:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  8024eb:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8024ef:	75 0a                	jne    8024fb <alloc_block+0xa6>
  8024f1:	b8 00 00 00 00       	mov    $0x0,%eax
  8024f6:	e9 0e 04 00 00       	jmp    802909 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  8024fb:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8024fe:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  802501:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802504:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802507:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80250a:	05 00 08 00 00       	add    $0x800,%eax
  80250f:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  802512:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802515:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  802518:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80251b:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  80251f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802522:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  802525:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802528:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  80252c:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80252f:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  802532:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  802536:	75 14                	jne    80254c <alloc_block+0xf7>
  802538:	83 ec 04             	sub    $0x4,%esp
  80253b:	68 f8 38 80 00       	push   $0x8038f8
  802540:	6a 5a                	push   $0x5a
  802542:	68 1b 39 80 00       	push   $0x80391b
  802547:	e8 9f de ff ff       	call   8003eb <_panic>
  80254c:	8b 15 10 41 80 00    	mov    0x804110,%edx
  802552:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802555:	89 50 02             	mov    %edx,0x2(%eax)
  802558:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80255b:	8b 40 02             	mov    0x2(%eax),%eax
  80255e:	85 c0                	test   %eax,%eax
  802560:	74 0d                	je     80256f <alloc_block+0x11a>
  802562:	a1 10 41 80 00       	mov    0x804110,%eax
  802567:	8b 55 cc             	mov    -0x34(%ebp),%edx
  80256a:	89 50 06             	mov    %edx,0x6(%eax)
  80256d:	eb 08                	jmp    802577 <alloc_block+0x122>
  80256f:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802572:	a3 14 41 80 00       	mov    %eax,0x804114
  802577:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80257a:	a3 10 41 80 00       	mov    %eax,0x804110
  80257f:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802582:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802589:	a1 1c 41 80 00       	mov    0x80411c,%eax
  80258e:	40                   	inc    %eax
  80258f:	a3 1c 41 80 00       	mov    %eax,0x80411c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  802594:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802598:	75 14                	jne    8025ae <alloc_block+0x159>
  80259a:	83 ec 04             	sub    $0x4,%esp
  80259d:	68 f8 38 80 00       	push   $0x8038f8
  8025a2:	6a 5b                	push   $0x5b
  8025a4:	68 1b 39 80 00       	push   $0x80391b
  8025a9:	e8 3d de ff ff       	call   8003eb <_panic>
  8025ae:	8b 15 10 41 80 00    	mov    0x804110,%edx
  8025b4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8025b7:	89 50 02             	mov    %edx,0x2(%eax)
  8025ba:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8025bd:	8b 40 02             	mov    0x2(%eax),%eax
  8025c0:	85 c0                	test   %eax,%eax
  8025c2:	74 0d                	je     8025d1 <alloc_block+0x17c>
  8025c4:	a1 10 41 80 00       	mov    0x804110,%eax
  8025c9:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8025cc:	89 50 06             	mov    %edx,0x6(%eax)
  8025cf:	eb 08                	jmp    8025d9 <alloc_block+0x184>
  8025d1:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8025d4:	a3 14 41 80 00       	mov    %eax,0x804114
  8025d9:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8025dc:	a3 10 41 80 00       	mov    %eax,0x804110
  8025e1:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8025e4:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8025eb:	a1 1c 41 80 00       	mov    0x80411c,%eax
  8025f0:	40                   	inc    %eax
  8025f1:	a3 1c 41 80 00       	mov    %eax,0x80411c
		first_free_level=BUDDY_UPPER_LEVEL;
  8025f6:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  8025fd:	e9 2f 02 00 00       	jmp    802831 <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  802602:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802605:	c1 e0 04             	shl    $0x4,%eax
  802608:	05 60 40 80 00       	add    $0x804060,%eax
  80260d:	8b 00                	mov    (%eax),%eax
  80260f:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  802612:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802616:	75 14                	jne    80262c <alloc_block+0x1d7>
  802618:	83 ec 04             	sub    $0x4,%esp
  80261b:	68 33 39 80 00       	push   $0x803933
  802620:	6a 62                	push   $0x62
  802622:	68 1b 39 80 00       	push   $0x80391b
  802627:	e8 bf dd ff ff       	call   8003eb <_panic>
  80262c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80262f:	8b 40 02             	mov    0x2(%eax),%eax
  802632:	85 c0                	test   %eax,%eax
  802634:	74 11                	je     802647 <alloc_block+0x1f2>
  802636:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802639:	8b 40 02             	mov    0x2(%eax),%eax
  80263c:	8b 55 c8             	mov    -0x38(%ebp),%edx
  80263f:	8b 52 06             	mov    0x6(%edx),%edx
  802642:	89 50 06             	mov    %edx,0x6(%eax)
  802645:	eb 14                	jmp    80265b <alloc_block+0x206>
  802647:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80264a:	8b 40 06             	mov    0x6(%eax),%eax
  80264d:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802650:	c1 e2 04             	shl    $0x4,%edx
  802653:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802659:	89 02                	mov    %eax,(%edx)
  80265b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80265e:	8b 40 06             	mov    0x6(%eax),%eax
  802661:	85 c0                	test   %eax,%eax
  802663:	74 11                	je     802676 <alloc_block+0x221>
  802665:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802668:	8b 40 06             	mov    0x6(%eax),%eax
  80266b:	8b 55 c8             	mov    -0x38(%ebp),%edx
  80266e:	8b 52 02             	mov    0x2(%edx),%edx
  802671:	89 50 02             	mov    %edx,0x2(%eax)
  802674:	eb 14                	jmp    80268a <alloc_block+0x235>
  802676:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802679:	8b 40 02             	mov    0x2(%eax),%eax
  80267c:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80267f:	c1 e2 04             	shl    $0x4,%edx
  802682:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802688:	89 02                	mov    %eax,(%edx)
  80268a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80268d:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802694:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802697:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80269e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026a1:	c1 e0 04             	shl    $0x4,%eax
  8026a4:	05 6c 40 80 00       	add    $0x80406c,%eax
  8026a9:	8b 00                	mov    (%eax),%eax
  8026ab:	8d 50 ff             	lea    -0x1(%eax),%edx
  8026ae:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026b1:	c1 e0 04             	shl    $0x4,%eax
  8026b4:	05 6c 40 80 00       	add    $0x80406c,%eax
  8026b9:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  8026bb:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026be:	48                   	dec    %eax
  8026bf:	ba 01 00 00 00       	mov    $0x1,%edx
  8026c4:	88 c1                	mov    %al,%cl
  8026c6:	d3 e2                	shl    %cl,%edx
  8026c8:	89 d0                	mov    %edx,%eax
  8026ca:	89 c2                	mov    %eax,%edx
  8026cc:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8026cf:	31 d0                	xor    %edx,%eax
  8026d1:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  8026d4:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8026d7:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  8026da:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026dd:	8d 50 ff             	lea    -0x1(%eax),%edx
  8026e0:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8026e3:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  8026e5:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8026e8:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  8026ec:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8026ef:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  8026f3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026f6:	8d 50 ff             	lea    -0x1(%eax),%edx
  8026f9:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8026fc:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  8026fe:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802702:	75 14                	jne    802718 <alloc_block+0x2c3>
  802704:	83 ec 04             	sub    $0x4,%esp
  802707:	68 f8 38 80 00       	push   $0x8038f8
  80270c:	6a 69                	push   $0x69
  80270e:	68 1b 39 80 00       	push   $0x80391b
  802713:	e8 d3 dc ff ff       	call   8003eb <_panic>
  802718:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80271b:	48                   	dec    %eax
  80271c:	c1 e0 04             	shl    $0x4,%eax
  80271f:	05 60 40 80 00       	add    $0x804060,%eax
  802724:	8b 10                	mov    (%eax),%edx
  802726:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802729:	89 50 02             	mov    %edx,0x2(%eax)
  80272c:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80272f:	8b 40 02             	mov    0x2(%eax),%eax
  802732:	85 c0                	test   %eax,%eax
  802734:	74 16                	je     80274c <alloc_block+0x2f7>
  802736:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802739:	48                   	dec    %eax
  80273a:	c1 e0 04             	shl    $0x4,%eax
  80273d:	05 60 40 80 00       	add    $0x804060,%eax
  802742:	8b 00                	mov    (%eax),%eax
  802744:	8b 55 c0             	mov    -0x40(%ebp),%edx
  802747:	89 50 06             	mov    %edx,0x6(%eax)
  80274a:	eb 12                	jmp    80275e <alloc_block+0x309>
  80274c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80274f:	48                   	dec    %eax
  802750:	c1 e0 04             	shl    $0x4,%eax
  802753:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802759:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80275c:	89 02                	mov    %eax,(%edx)
  80275e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802761:	48                   	dec    %eax
  802762:	c1 e0 04             	shl    $0x4,%eax
  802765:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  80276b:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80276e:	89 02                	mov    %eax,(%edx)
  802770:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802773:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80277a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80277d:	48                   	dec    %eax
  80277e:	89 c2                	mov    %eax,%edx
  802780:	c1 e2 04             	shl    $0x4,%edx
  802783:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802789:	8b 12                	mov    (%edx),%edx
  80278b:	42                   	inc    %edx
  80278c:	c1 e0 04             	shl    $0x4,%eax
  80278f:	05 6c 40 80 00       	add    $0x80406c,%eax
  802794:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  802796:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  80279a:	75 14                	jne    8027b0 <alloc_block+0x35b>
  80279c:	83 ec 04             	sub    $0x4,%esp
  80279f:	68 f8 38 80 00       	push   $0x8038f8
  8027a4:	6a 6a                	push   $0x6a
  8027a6:	68 1b 39 80 00       	push   $0x80391b
  8027ab:	e8 3b dc ff ff       	call   8003eb <_panic>
  8027b0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8027b3:	48                   	dec    %eax
  8027b4:	c1 e0 04             	shl    $0x4,%eax
  8027b7:	05 60 40 80 00       	add    $0x804060,%eax
  8027bc:	8b 10                	mov    (%eax),%edx
  8027be:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8027c1:	89 50 02             	mov    %edx,0x2(%eax)
  8027c4:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8027c7:	8b 40 02             	mov    0x2(%eax),%eax
  8027ca:	85 c0                	test   %eax,%eax
  8027cc:	74 16                	je     8027e4 <alloc_block+0x38f>
  8027ce:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8027d1:	48                   	dec    %eax
  8027d2:	c1 e0 04             	shl    $0x4,%eax
  8027d5:	05 60 40 80 00       	add    $0x804060,%eax
  8027da:	8b 00                	mov    (%eax),%eax
  8027dc:	8b 55 c8             	mov    -0x38(%ebp),%edx
  8027df:	89 50 06             	mov    %edx,0x6(%eax)
  8027e2:	eb 12                	jmp    8027f6 <alloc_block+0x3a1>
  8027e4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8027e7:	48                   	dec    %eax
  8027e8:	c1 e0 04             	shl    $0x4,%eax
  8027eb:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  8027f1:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8027f4:	89 02                	mov    %eax,(%edx)
  8027f6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8027f9:	48                   	dec    %eax
  8027fa:	c1 e0 04             	shl    $0x4,%eax
  8027fd:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802803:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802806:	89 02                	mov    %eax,(%edx)
  802808:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80280b:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802812:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802815:	48                   	dec    %eax
  802816:	89 c2                	mov    %eax,%edx
  802818:	c1 e2 04             	shl    $0x4,%edx
  80281b:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802821:	8b 12                	mov    (%edx),%edx
  802823:	42                   	inc    %edx
  802824:	c1 e0 04             	shl    $0x4,%eax
  802827:	05 6c 40 80 00       	add    $0x80406c,%eax
  80282c:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  80282e:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  802831:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802834:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802837:	0f 87 c5 fd ff ff    	ja     802602 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  80283d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802840:	c1 e0 04             	shl    $0x4,%eax
  802843:	05 60 40 80 00       	add    $0x804060,%eax
  802848:	8b 00                	mov    (%eax),%eax
  80284a:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  80284d:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  802851:	75 14                	jne    802867 <alloc_block+0x412>
  802853:	83 ec 04             	sub    $0x4,%esp
  802856:	68 33 39 80 00       	push   $0x803933
  80285b:	6a 6e                	push   $0x6e
  80285d:	68 1b 39 80 00       	push   $0x80391b
  802862:	e8 84 db ff ff       	call   8003eb <_panic>
  802867:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80286a:	8b 40 02             	mov    0x2(%eax),%eax
  80286d:	85 c0                	test   %eax,%eax
  80286f:	74 11                	je     802882 <alloc_block+0x42d>
  802871:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802874:	8b 40 02             	mov    0x2(%eax),%eax
  802877:	8b 55 bc             	mov    -0x44(%ebp),%edx
  80287a:	8b 52 06             	mov    0x6(%edx),%edx
  80287d:	89 50 06             	mov    %edx,0x6(%eax)
  802880:	eb 14                	jmp    802896 <alloc_block+0x441>
  802882:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802885:	8b 40 06             	mov    0x6(%eax),%eax
  802888:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80288b:	c1 e2 04             	shl    $0x4,%edx
  80288e:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802894:	89 02                	mov    %eax,(%edx)
  802896:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802899:	8b 40 06             	mov    0x6(%eax),%eax
  80289c:	85 c0                	test   %eax,%eax
  80289e:	74 11                	je     8028b1 <alloc_block+0x45c>
  8028a0:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8028a3:	8b 40 06             	mov    0x6(%eax),%eax
  8028a6:	8b 55 bc             	mov    -0x44(%ebp),%edx
  8028a9:	8b 52 02             	mov    0x2(%edx),%edx
  8028ac:	89 50 02             	mov    %edx,0x2(%eax)
  8028af:	eb 14                	jmp    8028c5 <alloc_block+0x470>
  8028b1:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8028b4:	8b 40 02             	mov    0x2(%eax),%eax
  8028b7:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8028ba:	c1 e2 04             	shl    $0x4,%edx
  8028bd:	81 c2 60 40 80 00    	add    $0x804060,%edx
  8028c3:	89 02                	mov    %eax,(%edx)
  8028c5:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8028c8:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8028cf:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8028d2:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8028d9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028dc:	c1 e0 04             	shl    $0x4,%eax
  8028df:	05 6c 40 80 00       	add    $0x80406c,%eax
  8028e4:	8b 00                	mov    (%eax),%eax
  8028e6:	8d 50 ff             	lea    -0x1(%eax),%edx
  8028e9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028ec:	c1 e0 04             	shl    $0x4,%eax
  8028ef:	05 6c 40 80 00       	add    $0x80406c,%eax
  8028f4:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  8028f6:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8028f9:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  8028fd:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802900:	83 c0 0a             	add    $0xa,%eax
  802903:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  802906:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  802909:	c9                   	leave  
  80290a:	c3                   	ret    

0080290b <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  80290b:	55                   	push   %ebp
  80290c:	89 e5                	mov    %esp,%ebp
  80290e:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  802911:	8b 45 08             	mov    0x8(%ebp),%eax
  802914:	83 e8 0a             	sub    $0xa,%eax
  802917:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  80291a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80291d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  802920:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802923:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802927:	e9 1a 01 00 00       	jmp    802a46 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  80292c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80292f:	83 c0 0a             	add    $0xa,%eax
  802932:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  802935:	ff 75 ec             	pushl  -0x14(%ebp)
  802938:	e8 e8 fa ff ff       	call   802425 <get_block_size>
  80293d:	83 c4 04             	add    $0x4,%esp
  802940:	33 45 f4             	xor    -0xc(%ebp),%eax
  802943:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  802946:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802949:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  80294c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80294f:	8a 40 01             	mov    0x1(%eax),%al
  802952:	3c 01                	cmp    $0x1,%al
  802954:	0f 85 f9 00 00 00    	jne    802a53 <free_block+0x148>
  80295a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80295d:	8a 10                	mov    (%eax),%dl
  80295f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802962:	8a 00                	mov    (%eax),%al
  802964:	38 c2                	cmp    %al,%dl
  802966:	0f 85 e7 00 00 00    	jne    802a53 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  80296c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80296f:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802972:	73 06                	jae    80297a <free_block+0x6f>
  802974:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802977:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  80297a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80297e:	75 17                	jne    802997 <free_block+0x8c>
  802980:	83 ec 04             	sub    $0x4,%esp
  802983:	68 33 39 80 00       	push   $0x803933
  802988:	68 83 00 00 00       	push   $0x83
  80298d:	68 1b 39 80 00       	push   $0x80391b
  802992:	e8 54 da ff ff       	call   8003eb <_panic>
  802997:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80299a:	8b 40 02             	mov    0x2(%eax),%eax
  80299d:	85 c0                	test   %eax,%eax
  80299f:	74 11                	je     8029b2 <free_block+0xa7>
  8029a1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029a4:	8b 40 02             	mov    0x2(%eax),%eax
  8029a7:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8029aa:	8b 52 06             	mov    0x6(%edx),%edx
  8029ad:	89 50 06             	mov    %edx,0x6(%eax)
  8029b0:	eb 19                	jmp    8029cb <free_block+0xc0>
  8029b2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029b5:	8a 00                	mov    (%eax),%al
  8029b7:	0f b6 d0             	movzbl %al,%edx
  8029ba:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029bd:	8b 40 06             	mov    0x6(%eax),%eax
  8029c0:	c1 e2 04             	shl    $0x4,%edx
  8029c3:	81 c2 64 40 80 00    	add    $0x804064,%edx
  8029c9:	89 02                	mov    %eax,(%edx)
  8029cb:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029ce:	8b 40 06             	mov    0x6(%eax),%eax
  8029d1:	85 c0                	test   %eax,%eax
  8029d3:	74 11                	je     8029e6 <free_block+0xdb>
  8029d5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029d8:	8b 40 06             	mov    0x6(%eax),%eax
  8029db:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8029de:	8b 52 02             	mov    0x2(%edx),%edx
  8029e1:	89 50 02             	mov    %edx,0x2(%eax)
  8029e4:	eb 19                	jmp    8029ff <free_block+0xf4>
  8029e6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029e9:	8a 00                	mov    (%eax),%al
  8029eb:	0f b6 d0             	movzbl %al,%edx
  8029ee:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029f1:	8b 40 02             	mov    0x2(%eax),%eax
  8029f4:	c1 e2 04             	shl    $0x4,%edx
  8029f7:	81 c2 60 40 80 00    	add    $0x804060,%edx
  8029fd:	89 02                	mov    %eax,(%edx)
  8029ff:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a02:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802a09:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a0c:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802a13:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a16:	8a 00                	mov    (%eax),%al
  802a18:	0f b6 c0             	movzbl %al,%eax
  802a1b:	89 c2                	mov    %eax,%edx
  802a1d:	c1 e2 04             	shl    $0x4,%edx
  802a20:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802a26:	8b 12                	mov    (%edx),%edx
  802a28:	4a                   	dec    %edx
  802a29:	c1 e0 04             	shl    $0x4,%eax
  802a2c:	05 6c 40 80 00       	add    $0x80406c,%eax
  802a31:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  802a33:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a36:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  802a39:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a3c:	8a 00                	mov    (%eax),%al
  802a3e:	8d 50 01             	lea    0x1(%eax),%edx
  802a41:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a44:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802a46:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a49:	8a 00                	mov    (%eax),%al
  802a4b:	3c 0b                	cmp    $0xb,%al
  802a4d:	0f 86 d9 fe ff ff    	jbe    80292c <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  802a53:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a56:	8a 00                	mov    (%eax),%al
  802a58:	3c 0b                	cmp    $0xb,%al
  802a5a:	76 1c                	jbe    802a78 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802a5c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a5f:	83 c0 0a             	add    $0xa,%eax
  802a62:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  802a65:	83 ec 0c             	sub    $0xc,%esp
  802a68:	ff 75 e0             	pushl  -0x20(%ebp)
  802a6b:	e8 08 ed ff ff       	call   801778 <delete_buddy_space>
  802a70:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  802a73:	e9 af 00 00 00       	jmp    802b27 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  802a78:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  802a7c:	75 17                	jne    802a95 <free_block+0x18a>
  802a7e:	83 ec 04             	sub    $0x4,%esp
  802a81:	68 f8 38 80 00       	push   $0x8038f8
  802a86:	68 8d 00 00 00       	push   $0x8d
  802a8b:	68 1b 39 80 00       	push   $0x80391b
  802a90:	e8 56 d9 ff ff       	call   8003eb <_panic>
  802a95:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a98:	8a 00                	mov    (%eax),%al
  802a9a:	0f b6 c0             	movzbl %al,%eax
  802a9d:	c1 e0 04             	shl    $0x4,%eax
  802aa0:	05 60 40 80 00       	add    $0x804060,%eax
  802aa5:	8b 10                	mov    (%eax),%edx
  802aa7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802aaa:	89 50 02             	mov    %edx,0x2(%eax)
  802aad:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ab0:	8b 40 02             	mov    0x2(%eax),%eax
  802ab3:	85 c0                	test   %eax,%eax
  802ab5:	74 1a                	je     802ad1 <free_block+0x1c6>
  802ab7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802aba:	8a 00                	mov    (%eax),%al
  802abc:	0f b6 c0             	movzbl %al,%eax
  802abf:	c1 e0 04             	shl    $0x4,%eax
  802ac2:	05 60 40 80 00       	add    $0x804060,%eax
  802ac7:	8b 00                	mov    (%eax),%eax
  802ac9:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802acc:	89 50 06             	mov    %edx,0x6(%eax)
  802acf:	eb 16                	jmp    802ae7 <free_block+0x1dc>
  802ad1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ad4:	8a 00                	mov    (%eax),%al
  802ad6:	0f b6 c0             	movzbl %al,%eax
  802ad9:	c1 e0 04             	shl    $0x4,%eax
  802adc:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802ae2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ae5:	89 02                	mov    %eax,(%edx)
  802ae7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802aea:	8a 00                	mov    (%eax),%al
  802aec:	0f b6 c0             	movzbl %al,%eax
  802aef:	c1 e0 04             	shl    $0x4,%eax
  802af2:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802af8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802afb:	89 02                	mov    %eax,(%edx)
  802afd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b00:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802b07:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b0a:	8a 00                	mov    (%eax),%al
  802b0c:	0f b6 c0             	movzbl %al,%eax
  802b0f:	89 c2                	mov    %eax,%edx
  802b11:	c1 e2 04             	shl    $0x4,%edx
  802b14:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802b1a:	8b 12                	mov    (%edx),%edx
  802b1c:	42                   	inc    %edx
  802b1d:	c1 e0 04             	shl    $0x4,%eax
  802b20:	05 6c 40 80 00       	add    $0x80406c,%eax
  802b25:	89 10                	mov    %edx,(%eax)
}
  802b27:	90                   	nop
  802b28:	c9                   	leave  
  802b29:	c3                   	ret    

00802b2a <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  802b2a:	55                   	push   %ebp
  802b2b:	89 e5                	mov    %esp,%ebp
  802b2d:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if(va==NULL) return alloc_block(newSize);
  802b30:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802b34:	75 13                	jne    802b49 <realloc_block+0x1f>
  802b36:	83 ec 0c             	sub    $0xc,%esp
  802b39:	ff 75 0c             	pushl  0xc(%ebp)
  802b3c:	e8 14 f9 ff ff       	call   802455 <alloc_block>
  802b41:	83 c4 10             	add    $0x10,%esp
  802b44:	e9 a7 03 00 00       	jmp    802ef0 <realloc_block+0x3c6>
	if(newSize==0){
  802b49:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802b4d:	75 18                	jne    802b67 <realloc_block+0x3d>
		free_block(va);
  802b4f:	83 ec 0c             	sub    $0xc,%esp
  802b52:	ff 75 08             	pushl  0x8(%ebp)
  802b55:	e8 b1 fd ff ff       	call   80290b <free_block>
  802b5a:	83 c4 10             	add    $0x10,%esp
		return NULL;
  802b5d:	b8 00 00 00 00       	mov    $0x0,%eax
  802b62:	e9 89 03 00 00       	jmp    802ef0 <realloc_block+0x3c6>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
  802b67:	8b 45 08             	mov    0x8(%ebp),%eax
  802b6a:	83 e8 0a             	sub    $0xa,%eax
  802b6d:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
  802b70:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802b73:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 real_size= newSize+META_DATA_SIZE;
  802b76:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b79:	83 c0 0a             	add    $0xa,%eax
  802b7c:	89 45 dc             	mov    %eax,-0x24(%ebp)
	int needed_level=-1;
  802b7f:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  802b86:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802b8d:	eb 1e                	jmp    802bad <realloc_block+0x83>
		if(BLOCK_SIZE(i)>=real_size){
  802b8f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b92:	ba 01 00 00 00       	mov    $0x1,%edx
  802b97:	88 c1                	mov    %al,%cl
  802b99:	d3 e2                	shl    %cl,%edx
  802b9b:	89 d0                	mov    %edx,%eax
  802b9d:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  802ba0:	72 08                	jb     802baa <realloc_block+0x80>
			needed_level=i;
  802ba2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ba5:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802ba8:	eb 09                	jmp    802bb3 <realloc_block+0x89>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
	uint32 real_size= newSize+META_DATA_SIZE;
	int needed_level=-1;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  802baa:	ff 45 f0             	incl   -0x10(%ebp)
  802bad:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802bb1:	7e dc                	jle    802b8f <realloc_block+0x65>
		if(BLOCK_SIZE(i)>=real_size){
			needed_level=i;
			break;
		}
	}
	if(needed_level==-1) return NULL;
  802bb3:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  802bb7:	75 0a                	jne    802bc3 <realloc_block+0x99>
  802bb9:	b8 00 00 00 00       	mov    $0x0,%eax
  802bbe:	e9 2d 03 00 00       	jmp    802ef0 <realloc_block+0x3c6>
	if(needed_level<=cur->level){
  802bc3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802bc6:	8a 00                	mov    (%eax),%al
  802bc8:	0f b6 c0             	movzbl %al,%eax
  802bcb:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802bce:	0f 8c 0b 01 00 00    	jl     802cdf <realloc_block+0x1b5>
		while(cur->level>needed_level){
  802bd4:	e9 ed 00 00 00       	jmp    802cc6 <realloc_block+0x19c>
			uint32 baddress= (address^BLOCK_SIZE((cur->level-1)));
  802bd9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802bdc:	8a 00                	mov    (%eax),%al
  802bde:	0f b6 c0             	movzbl %al,%eax
  802be1:	48                   	dec    %eax
  802be2:	ba 01 00 00 00       	mov    $0x1,%edx
  802be7:	88 c1                	mov    %al,%cl
  802be9:	d3 e2                	shl    %cl,%edx
  802beb:	89 d0                	mov    %edx,%eax
  802bed:	33 45 e4             	xor    -0x1c(%ebp),%eax
  802bf0:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)baddress;
  802bf3:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802bf6:	89 45 d4             	mov    %eax,-0x2c(%ebp)
			cur->level--;
  802bf9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802bfc:	8a 00                	mov    (%eax),%al
  802bfe:	8d 50 ff             	lea    -0x1(%eax),%edx
  802c01:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802c04:	88 10                	mov    %dl,(%eax)
			buddy->level=cur->level;
  802c06:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802c09:	8a 10                	mov    (%eax),%dl
  802c0b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c0e:	88 10                	mov    %dl,(%eax)
			buddy->is_free=1;
  802c10:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c13:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
  802c17:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802c1b:	75 17                	jne    802c34 <realloc_block+0x10a>
  802c1d:	83 ec 04             	sub    $0x4,%esp
  802c20:	68 f8 38 80 00       	push   $0x8038f8
  802c25:	68 b4 00 00 00       	push   $0xb4
  802c2a:	68 1b 39 80 00       	push   $0x80391b
  802c2f:	e8 b7 d7 ff ff       	call   8003eb <_panic>
  802c34:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c37:	8a 00                	mov    (%eax),%al
  802c39:	0f b6 c0             	movzbl %al,%eax
  802c3c:	c1 e0 04             	shl    $0x4,%eax
  802c3f:	05 60 40 80 00       	add    $0x804060,%eax
  802c44:	8b 10                	mov    (%eax),%edx
  802c46:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c49:	89 50 02             	mov    %edx,0x2(%eax)
  802c4c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c4f:	8b 40 02             	mov    0x2(%eax),%eax
  802c52:	85 c0                	test   %eax,%eax
  802c54:	74 1a                	je     802c70 <realloc_block+0x146>
  802c56:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c59:	8a 00                	mov    (%eax),%al
  802c5b:	0f b6 c0             	movzbl %al,%eax
  802c5e:	c1 e0 04             	shl    $0x4,%eax
  802c61:	05 60 40 80 00       	add    $0x804060,%eax
  802c66:	8b 00                	mov    (%eax),%eax
  802c68:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802c6b:	89 50 06             	mov    %edx,0x6(%eax)
  802c6e:	eb 16                	jmp    802c86 <realloc_block+0x15c>
  802c70:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c73:	8a 00                	mov    (%eax),%al
  802c75:	0f b6 c0             	movzbl %al,%eax
  802c78:	c1 e0 04             	shl    $0x4,%eax
  802c7b:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802c81:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c84:	89 02                	mov    %eax,(%edx)
  802c86:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c89:	8a 00                	mov    (%eax),%al
  802c8b:	0f b6 c0             	movzbl %al,%eax
  802c8e:	c1 e0 04             	shl    $0x4,%eax
  802c91:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802c97:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c9a:	89 02                	mov    %eax,(%edx)
  802c9c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c9f:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802ca6:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ca9:	8a 00                	mov    (%eax),%al
  802cab:	0f b6 c0             	movzbl %al,%eax
  802cae:	89 c2                	mov    %eax,%edx
  802cb0:	c1 e2 04             	shl    $0x4,%edx
  802cb3:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802cb9:	8b 12                	mov    (%edx),%edx
  802cbb:	42                   	inc    %edx
  802cbc:	c1 e0 04             	shl    $0x4,%eax
  802cbf:	05 6c 40 80 00       	add    $0x80406c,%eax
  802cc4:	89 10                	mov    %edx,(%eax)
			break;
		}
	}
	if(needed_level==-1) return NULL;
	if(needed_level<=cur->level){
		while(cur->level>needed_level){
  802cc6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802cc9:	8a 00                	mov    (%eax),%al
  802ccb:	0f b6 c0             	movzbl %al,%eax
  802cce:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802cd1:	0f 8f 02 ff ff ff    	jg     802bd9 <realloc_block+0xaf>
			cur->level--;
			buddy->level=cur->level;
			buddy->is_free=1;
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
		}
		return va;
  802cd7:	8b 45 08             	mov    0x8(%ebp),%eax
  802cda:	e9 11 02 00 00       	jmp    802ef0 <realloc_block+0x3c6>
	}
	uint32 check_address=address;
  802cdf:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ce2:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int check_level=cur->level;
  802ce5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802ce8:	8a 00                	mov    (%eax),%al
  802cea:	0f b6 c0             	movzbl %al,%eax
  802ced:	89 45 e8             	mov    %eax,-0x18(%ebp)
	while(check_level<needed_level){
  802cf0:	eb 42                	jmp    802d34 <realloc_block+0x20a>
		uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  802cf2:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802cf5:	ba 01 00 00 00       	mov    $0x1,%edx
  802cfa:	88 c1                	mov    %al,%cl
  802cfc:	d3 e2                	shl    %cl,%edx
  802cfe:	89 d0                	mov    %edx,%eax
  802d00:	33 45 ec             	xor    -0x14(%ebp),%eax
  802d03:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  802d06:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802d09:	89 45 cc             	mov    %eax,-0x34(%ebp)
		if(buddy->is_free==1 && buddy->level==check_level){
  802d0c:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802d0f:	8a 40 01             	mov    0x1(%eax),%al
  802d12:	3c 01                	cmp    $0x1,%al
  802d14:	75 26                	jne    802d3c <realloc_block+0x212>
  802d16:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802d19:	8a 00                	mov    (%eax),%al
  802d1b:	0f b6 c0             	movzbl %al,%eax
  802d1e:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  802d21:	75 19                	jne    802d3c <realloc_block+0x212>
			if(buddy_address<check_address) check_address=buddy_address;
  802d23:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802d26:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802d29:	73 06                	jae    802d31 <realloc_block+0x207>
  802d2b:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802d2e:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  802d31:	ff 45 e8             	incl   -0x18(%ebp)
		}
		return va;
	}
	uint32 check_address=address;
	int check_level=cur->level;
	while(check_level<needed_level){
  802d34:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802d37:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802d3a:	7c b6                	jl     802cf2 <realloc_block+0x1c8>
			check_level++;
		}
		else break;

	}
	if(check_level==needed_level){
  802d3c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802d3f:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802d42:	0f 85 56 01 00 00    	jne    802e9e <realloc_block+0x374>
		check_address=address;
  802d48:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d4b:	89 45 ec             	mov    %eax,-0x14(%ebp)
		check_level=cur->level;
  802d4e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802d51:	8a 00                	mov    (%eax),%al
  802d53:	0f b6 c0             	movzbl %al,%eax
  802d56:	89 45 e8             	mov    %eax,-0x18(%ebp)
		while(check_level<needed_level){
  802d59:	e9 e4 00 00 00       	jmp    802e42 <realloc_block+0x318>
			uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  802d5e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802d61:	ba 01 00 00 00       	mov    $0x1,%edx
  802d66:	88 c1                	mov    %al,%cl
  802d68:	d3 e2                	shl    %cl,%edx
  802d6a:	89 d0                	mov    %edx,%eax
  802d6c:	33 45 ec             	xor    -0x14(%ebp),%eax
  802d6f:	89 45 c8             	mov    %eax,-0x38(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  802d72:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d75:	89 45 c4             	mov    %eax,-0x3c(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  802d78:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  802d7c:	75 17                	jne    802d95 <realloc_block+0x26b>
  802d7e:	83 ec 04             	sub    $0x4,%esp
  802d81:	68 33 39 80 00       	push   $0x803933
  802d86:	68 ca 00 00 00       	push   $0xca
  802d8b:	68 1b 39 80 00       	push   $0x80391b
  802d90:	e8 56 d6 ff ff       	call   8003eb <_panic>
  802d95:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d98:	8b 40 02             	mov    0x2(%eax),%eax
  802d9b:	85 c0                	test   %eax,%eax
  802d9d:	74 11                	je     802db0 <realloc_block+0x286>
  802d9f:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802da2:	8b 40 02             	mov    0x2(%eax),%eax
  802da5:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802da8:	8b 52 06             	mov    0x6(%edx),%edx
  802dab:	89 50 06             	mov    %edx,0x6(%eax)
  802dae:	eb 19                	jmp    802dc9 <realloc_block+0x29f>
  802db0:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802db3:	8a 00                	mov    (%eax),%al
  802db5:	0f b6 d0             	movzbl %al,%edx
  802db8:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802dbb:	8b 40 06             	mov    0x6(%eax),%eax
  802dbe:	c1 e2 04             	shl    $0x4,%edx
  802dc1:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802dc7:	89 02                	mov    %eax,(%edx)
  802dc9:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802dcc:	8b 40 06             	mov    0x6(%eax),%eax
  802dcf:	85 c0                	test   %eax,%eax
  802dd1:	74 11                	je     802de4 <realloc_block+0x2ba>
  802dd3:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802dd6:	8b 40 06             	mov    0x6(%eax),%eax
  802dd9:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802ddc:	8b 52 02             	mov    0x2(%edx),%edx
  802ddf:	89 50 02             	mov    %edx,0x2(%eax)
  802de2:	eb 19                	jmp    802dfd <realloc_block+0x2d3>
  802de4:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802de7:	8a 00                	mov    (%eax),%al
  802de9:	0f b6 d0             	movzbl %al,%edx
  802dec:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802def:	8b 40 02             	mov    0x2(%eax),%eax
  802df2:	c1 e2 04             	shl    $0x4,%edx
  802df5:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802dfb:	89 02                	mov    %eax,(%edx)
  802dfd:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802e00:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802e07:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802e0a:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802e11:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802e14:	8a 00                	mov    (%eax),%al
  802e16:	0f b6 c0             	movzbl %al,%eax
  802e19:	89 c2                	mov    %eax,%edx
  802e1b:	c1 e2 04             	shl    $0x4,%edx
  802e1e:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802e24:	8b 12                	mov    (%edx),%edx
  802e26:	4a                   	dec    %edx
  802e27:	c1 e0 04             	shl    $0x4,%eax
  802e2a:	05 6c 40 80 00       	add    $0x80406c,%eax
  802e2f:	89 10                	mov    %edx,(%eax)
			if(buddy_address<check_address) check_address=buddy_address;
  802e31:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e34:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802e37:	73 06                	jae    802e3f <realloc_block+0x315>
  802e39:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e3c:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  802e3f:	ff 45 e8             	incl   -0x18(%ebp)

	}
	if(check_level==needed_level){
		check_address=address;
		check_level=cur->level;
		while(check_level<needed_level){
  802e42:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802e45:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802e48:	0f 8c 10 ff ff ff    	jl     802d5e <realloc_block+0x234>
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
			if(buddy_address<check_address) check_address=buddy_address;
			check_level++;
		}
		void *ret_address= (void *)(check_address+META_DATA_SIZE);
  802e4e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e51:	83 c0 0a             	add    $0xa,%eax
  802e54:	89 45 c0             	mov    %eax,-0x40(%ebp)
		if(va!=ret_address) memmove(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  802e57:	8b 45 08             	mov    0x8(%ebp),%eax
  802e5a:	3b 45 c0             	cmp    -0x40(%ebp),%eax
  802e5d:	74 23                	je     802e82 <realloc_block+0x358>
  802e5f:	83 ec 0c             	sub    $0xc,%esp
  802e62:	ff 75 08             	pushl  0x8(%ebp)
  802e65:	e8 bb f5 ff ff       	call   802425 <get_block_size>
  802e6a:	83 c4 10             	add    $0x10,%esp
  802e6d:	83 e8 0a             	sub    $0xa,%eax
  802e70:	83 ec 04             	sub    $0x4,%esp
  802e73:	50                   	push   %eax
  802e74:	ff 75 08             	pushl  0x8(%ebp)
  802e77:	ff 75 c0             	pushl  -0x40(%ebp)
  802e7a:	e8 1c e2 ff ff       	call   80109b <memmove>
  802e7f:	83 c4 10             	add    $0x10,%esp
		struct BlockMetaData *final = (struct BlockMetaData *) check_address;
  802e82:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e85:	89 45 bc             	mov    %eax,-0x44(%ebp)
		final->level=needed_level;
  802e88:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e8b:	88 c2                	mov    %al,%dl
  802e8d:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e90:	88 10                	mov    %dl,(%eax)
		final->is_free=0;
  802e92:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e95:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		return ret_address;
  802e99:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802e9c:	eb 52                	jmp    802ef0 <realloc_block+0x3c6>
	}
	void *ret_address=alloc_block(newSize);
  802e9e:	83 ec 0c             	sub    $0xc,%esp
  802ea1:	ff 75 0c             	pushl  0xc(%ebp)
  802ea4:	e8 ac f5 ff ff       	call   802455 <alloc_block>
  802ea9:	83 c4 10             	add    $0x10,%esp
  802eac:	89 45 b8             	mov    %eax,-0x48(%ebp)
	if(ret_address!=NULL){
  802eaf:	83 7d b8 00          	cmpl   $0x0,-0x48(%ebp)
  802eb3:	74 36                	je     802eeb <realloc_block+0x3c1>
		memcpy(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  802eb5:	83 ec 0c             	sub    $0xc,%esp
  802eb8:	ff 75 08             	pushl  0x8(%ebp)
  802ebb:	e8 65 f5 ff ff       	call   802425 <get_block_size>
  802ec0:	83 c4 10             	add    $0x10,%esp
  802ec3:	83 e8 0a             	sub    $0xa,%eax
  802ec6:	83 ec 04             	sub    $0x4,%esp
  802ec9:	50                   	push   %eax
  802eca:	ff 75 08             	pushl  0x8(%ebp)
  802ecd:	ff 75 b8             	pushl  -0x48(%ebp)
  802ed0:	e8 4e e1 ff ff       	call   801023 <memcpy>
  802ed5:	83 c4 10             	add    $0x10,%esp
		free_block(va);
  802ed8:	83 ec 0c             	sub    $0xc,%esp
  802edb:	ff 75 08             	pushl  0x8(%ebp)
  802ede:	e8 28 fa ff ff       	call   80290b <free_block>
  802ee3:	83 c4 10             	add    $0x10,%esp
		return ret_address;
  802ee6:	8b 45 b8             	mov    -0x48(%ebp),%eax
  802ee9:	eb 05                	jmp    802ef0 <realloc_block+0x3c6>
	}
	return NULL;
  802eeb:	b8 00 00 00 00       	mov    $0x0,%eax

}
  802ef0:	c9                   	leave  
  802ef1:	c3                   	ret    
  802ef2:	66 90                	xchg   %ax,%ax

00802ef4 <__udivdi3>:
  802ef4:	55                   	push   %ebp
  802ef5:	57                   	push   %edi
  802ef6:	56                   	push   %esi
  802ef7:	53                   	push   %ebx
  802ef8:	83 ec 1c             	sub    $0x1c,%esp
  802efb:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  802eff:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  802f03:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802f07:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  802f0b:	89 ca                	mov    %ecx,%edx
  802f0d:	89 f8                	mov    %edi,%eax
  802f0f:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  802f13:	85 f6                	test   %esi,%esi
  802f15:	75 2d                	jne    802f44 <__udivdi3+0x50>
  802f17:	39 cf                	cmp    %ecx,%edi
  802f19:	77 65                	ja     802f80 <__udivdi3+0x8c>
  802f1b:	89 fd                	mov    %edi,%ebp
  802f1d:	85 ff                	test   %edi,%edi
  802f1f:	75 0b                	jne    802f2c <__udivdi3+0x38>
  802f21:	b8 01 00 00 00       	mov    $0x1,%eax
  802f26:	31 d2                	xor    %edx,%edx
  802f28:	f7 f7                	div    %edi
  802f2a:	89 c5                	mov    %eax,%ebp
  802f2c:	31 d2                	xor    %edx,%edx
  802f2e:	89 c8                	mov    %ecx,%eax
  802f30:	f7 f5                	div    %ebp
  802f32:	89 c1                	mov    %eax,%ecx
  802f34:	89 d8                	mov    %ebx,%eax
  802f36:	f7 f5                	div    %ebp
  802f38:	89 cf                	mov    %ecx,%edi
  802f3a:	89 fa                	mov    %edi,%edx
  802f3c:	83 c4 1c             	add    $0x1c,%esp
  802f3f:	5b                   	pop    %ebx
  802f40:	5e                   	pop    %esi
  802f41:	5f                   	pop    %edi
  802f42:	5d                   	pop    %ebp
  802f43:	c3                   	ret    
  802f44:	39 ce                	cmp    %ecx,%esi
  802f46:	77 28                	ja     802f70 <__udivdi3+0x7c>
  802f48:	0f bd fe             	bsr    %esi,%edi
  802f4b:	83 f7 1f             	xor    $0x1f,%edi
  802f4e:	75 40                	jne    802f90 <__udivdi3+0x9c>
  802f50:	39 ce                	cmp    %ecx,%esi
  802f52:	72 0a                	jb     802f5e <__udivdi3+0x6a>
  802f54:	3b 44 24 08          	cmp    0x8(%esp),%eax
  802f58:	0f 87 9e 00 00 00    	ja     802ffc <__udivdi3+0x108>
  802f5e:	b8 01 00 00 00       	mov    $0x1,%eax
  802f63:	89 fa                	mov    %edi,%edx
  802f65:	83 c4 1c             	add    $0x1c,%esp
  802f68:	5b                   	pop    %ebx
  802f69:	5e                   	pop    %esi
  802f6a:	5f                   	pop    %edi
  802f6b:	5d                   	pop    %ebp
  802f6c:	c3                   	ret    
  802f6d:	8d 76 00             	lea    0x0(%esi),%esi
  802f70:	31 ff                	xor    %edi,%edi
  802f72:	31 c0                	xor    %eax,%eax
  802f74:	89 fa                	mov    %edi,%edx
  802f76:	83 c4 1c             	add    $0x1c,%esp
  802f79:	5b                   	pop    %ebx
  802f7a:	5e                   	pop    %esi
  802f7b:	5f                   	pop    %edi
  802f7c:	5d                   	pop    %ebp
  802f7d:	c3                   	ret    
  802f7e:	66 90                	xchg   %ax,%ax
  802f80:	89 d8                	mov    %ebx,%eax
  802f82:	f7 f7                	div    %edi
  802f84:	31 ff                	xor    %edi,%edi
  802f86:	89 fa                	mov    %edi,%edx
  802f88:	83 c4 1c             	add    $0x1c,%esp
  802f8b:	5b                   	pop    %ebx
  802f8c:	5e                   	pop    %esi
  802f8d:	5f                   	pop    %edi
  802f8e:	5d                   	pop    %ebp
  802f8f:	c3                   	ret    
  802f90:	bd 20 00 00 00       	mov    $0x20,%ebp
  802f95:	89 eb                	mov    %ebp,%ebx
  802f97:	29 fb                	sub    %edi,%ebx
  802f99:	89 f9                	mov    %edi,%ecx
  802f9b:	d3 e6                	shl    %cl,%esi
  802f9d:	89 c5                	mov    %eax,%ebp
  802f9f:	88 d9                	mov    %bl,%cl
  802fa1:	d3 ed                	shr    %cl,%ebp
  802fa3:	89 e9                	mov    %ebp,%ecx
  802fa5:	09 f1                	or     %esi,%ecx
  802fa7:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  802fab:	89 f9                	mov    %edi,%ecx
  802fad:	d3 e0                	shl    %cl,%eax
  802faf:	89 c5                	mov    %eax,%ebp
  802fb1:	89 d6                	mov    %edx,%esi
  802fb3:	88 d9                	mov    %bl,%cl
  802fb5:	d3 ee                	shr    %cl,%esi
  802fb7:	89 f9                	mov    %edi,%ecx
  802fb9:	d3 e2                	shl    %cl,%edx
  802fbb:	8b 44 24 08          	mov    0x8(%esp),%eax
  802fbf:	88 d9                	mov    %bl,%cl
  802fc1:	d3 e8                	shr    %cl,%eax
  802fc3:	09 c2                	or     %eax,%edx
  802fc5:	89 d0                	mov    %edx,%eax
  802fc7:	89 f2                	mov    %esi,%edx
  802fc9:	f7 74 24 0c          	divl   0xc(%esp)
  802fcd:	89 d6                	mov    %edx,%esi
  802fcf:	89 c3                	mov    %eax,%ebx
  802fd1:	f7 e5                	mul    %ebp
  802fd3:	39 d6                	cmp    %edx,%esi
  802fd5:	72 19                	jb     802ff0 <__udivdi3+0xfc>
  802fd7:	74 0b                	je     802fe4 <__udivdi3+0xf0>
  802fd9:	89 d8                	mov    %ebx,%eax
  802fdb:	31 ff                	xor    %edi,%edi
  802fdd:	e9 58 ff ff ff       	jmp    802f3a <__udivdi3+0x46>
  802fe2:	66 90                	xchg   %ax,%ax
  802fe4:	8b 54 24 08          	mov    0x8(%esp),%edx
  802fe8:	89 f9                	mov    %edi,%ecx
  802fea:	d3 e2                	shl    %cl,%edx
  802fec:	39 c2                	cmp    %eax,%edx
  802fee:	73 e9                	jae    802fd9 <__udivdi3+0xe5>
  802ff0:	8d 43 ff             	lea    -0x1(%ebx),%eax
  802ff3:	31 ff                	xor    %edi,%edi
  802ff5:	e9 40 ff ff ff       	jmp    802f3a <__udivdi3+0x46>
  802ffa:	66 90                	xchg   %ax,%ax
  802ffc:	31 c0                	xor    %eax,%eax
  802ffe:	e9 37 ff ff ff       	jmp    802f3a <__udivdi3+0x46>
  803003:	90                   	nop

00803004 <__umoddi3>:
  803004:	55                   	push   %ebp
  803005:	57                   	push   %edi
  803006:	56                   	push   %esi
  803007:	53                   	push   %ebx
  803008:	83 ec 1c             	sub    $0x1c,%esp
  80300b:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  80300f:	8b 74 24 34          	mov    0x34(%esp),%esi
  803013:	8b 7c 24 38          	mov    0x38(%esp),%edi
  803017:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  80301b:	89 44 24 0c          	mov    %eax,0xc(%esp)
  80301f:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  803023:	89 f3                	mov    %esi,%ebx
  803025:	89 fa                	mov    %edi,%edx
  803027:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80302b:	89 34 24             	mov    %esi,(%esp)
  80302e:	85 c0                	test   %eax,%eax
  803030:	75 1a                	jne    80304c <__umoddi3+0x48>
  803032:	39 f7                	cmp    %esi,%edi
  803034:	0f 86 a2 00 00 00    	jbe    8030dc <__umoddi3+0xd8>
  80303a:	89 c8                	mov    %ecx,%eax
  80303c:	89 f2                	mov    %esi,%edx
  80303e:	f7 f7                	div    %edi
  803040:	89 d0                	mov    %edx,%eax
  803042:	31 d2                	xor    %edx,%edx
  803044:	83 c4 1c             	add    $0x1c,%esp
  803047:	5b                   	pop    %ebx
  803048:	5e                   	pop    %esi
  803049:	5f                   	pop    %edi
  80304a:	5d                   	pop    %ebp
  80304b:	c3                   	ret    
  80304c:	39 f0                	cmp    %esi,%eax
  80304e:	0f 87 ac 00 00 00    	ja     803100 <__umoddi3+0xfc>
  803054:	0f bd e8             	bsr    %eax,%ebp
  803057:	83 f5 1f             	xor    $0x1f,%ebp
  80305a:	0f 84 ac 00 00 00    	je     80310c <__umoddi3+0x108>
  803060:	bf 20 00 00 00       	mov    $0x20,%edi
  803065:	29 ef                	sub    %ebp,%edi
  803067:	89 fe                	mov    %edi,%esi
  803069:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  80306d:	89 e9                	mov    %ebp,%ecx
  80306f:	d3 e0                	shl    %cl,%eax
  803071:	89 d7                	mov    %edx,%edi
  803073:	89 f1                	mov    %esi,%ecx
  803075:	d3 ef                	shr    %cl,%edi
  803077:	09 c7                	or     %eax,%edi
  803079:	89 e9                	mov    %ebp,%ecx
  80307b:	d3 e2                	shl    %cl,%edx
  80307d:	89 14 24             	mov    %edx,(%esp)
  803080:	89 d8                	mov    %ebx,%eax
  803082:	d3 e0                	shl    %cl,%eax
  803084:	89 c2                	mov    %eax,%edx
  803086:	8b 44 24 08          	mov    0x8(%esp),%eax
  80308a:	d3 e0                	shl    %cl,%eax
  80308c:	89 44 24 04          	mov    %eax,0x4(%esp)
  803090:	8b 44 24 08          	mov    0x8(%esp),%eax
  803094:	89 f1                	mov    %esi,%ecx
  803096:	d3 e8                	shr    %cl,%eax
  803098:	09 d0                	or     %edx,%eax
  80309a:	d3 eb                	shr    %cl,%ebx
  80309c:	89 da                	mov    %ebx,%edx
  80309e:	f7 f7                	div    %edi
  8030a0:	89 d3                	mov    %edx,%ebx
  8030a2:	f7 24 24             	mull   (%esp)
  8030a5:	89 c6                	mov    %eax,%esi
  8030a7:	89 d1                	mov    %edx,%ecx
  8030a9:	39 d3                	cmp    %edx,%ebx
  8030ab:	0f 82 87 00 00 00    	jb     803138 <__umoddi3+0x134>
  8030b1:	0f 84 91 00 00 00    	je     803148 <__umoddi3+0x144>
  8030b7:	8b 54 24 04          	mov    0x4(%esp),%edx
  8030bb:	29 f2                	sub    %esi,%edx
  8030bd:	19 cb                	sbb    %ecx,%ebx
  8030bf:	89 d8                	mov    %ebx,%eax
  8030c1:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  8030c5:	d3 e0                	shl    %cl,%eax
  8030c7:	89 e9                	mov    %ebp,%ecx
  8030c9:	d3 ea                	shr    %cl,%edx
  8030cb:	09 d0                	or     %edx,%eax
  8030cd:	89 e9                	mov    %ebp,%ecx
  8030cf:	d3 eb                	shr    %cl,%ebx
  8030d1:	89 da                	mov    %ebx,%edx
  8030d3:	83 c4 1c             	add    $0x1c,%esp
  8030d6:	5b                   	pop    %ebx
  8030d7:	5e                   	pop    %esi
  8030d8:	5f                   	pop    %edi
  8030d9:	5d                   	pop    %ebp
  8030da:	c3                   	ret    
  8030db:	90                   	nop
  8030dc:	89 fd                	mov    %edi,%ebp
  8030de:	85 ff                	test   %edi,%edi
  8030e0:	75 0b                	jne    8030ed <__umoddi3+0xe9>
  8030e2:	b8 01 00 00 00       	mov    $0x1,%eax
  8030e7:	31 d2                	xor    %edx,%edx
  8030e9:	f7 f7                	div    %edi
  8030eb:	89 c5                	mov    %eax,%ebp
  8030ed:	89 f0                	mov    %esi,%eax
  8030ef:	31 d2                	xor    %edx,%edx
  8030f1:	f7 f5                	div    %ebp
  8030f3:	89 c8                	mov    %ecx,%eax
  8030f5:	f7 f5                	div    %ebp
  8030f7:	89 d0                	mov    %edx,%eax
  8030f9:	e9 44 ff ff ff       	jmp    803042 <__umoddi3+0x3e>
  8030fe:	66 90                	xchg   %ax,%ax
  803100:	89 c8                	mov    %ecx,%eax
  803102:	89 f2                	mov    %esi,%edx
  803104:	83 c4 1c             	add    $0x1c,%esp
  803107:	5b                   	pop    %ebx
  803108:	5e                   	pop    %esi
  803109:	5f                   	pop    %edi
  80310a:	5d                   	pop    %ebp
  80310b:	c3                   	ret    
  80310c:	3b 04 24             	cmp    (%esp),%eax
  80310f:	72 06                	jb     803117 <__umoddi3+0x113>
  803111:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  803115:	77 0f                	ja     803126 <__umoddi3+0x122>
  803117:	89 f2                	mov    %esi,%edx
  803119:	29 f9                	sub    %edi,%ecx
  80311b:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  80311f:	89 14 24             	mov    %edx,(%esp)
  803122:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  803126:	8b 44 24 04          	mov    0x4(%esp),%eax
  80312a:	8b 14 24             	mov    (%esp),%edx
  80312d:	83 c4 1c             	add    $0x1c,%esp
  803130:	5b                   	pop    %ebx
  803131:	5e                   	pop    %esi
  803132:	5f                   	pop    %edi
  803133:	5d                   	pop    %ebp
  803134:	c3                   	ret    
  803135:	8d 76 00             	lea    0x0(%esi),%esi
  803138:	2b 04 24             	sub    (%esp),%eax
  80313b:	19 fa                	sbb    %edi,%edx
  80313d:	89 d1                	mov    %edx,%ecx
  80313f:	89 c6                	mov    %eax,%esi
  803141:	e9 71 ff ff ff       	jmp    8030b7 <__umoddi3+0xb3>
  803146:	66 90                	xchg   %ax,%ax
  803148:	39 44 24 04          	cmp    %eax,0x4(%esp)
  80314c:	72 ea                	jb     803138 <__umoddi3+0x134>
  80314e:	89 d9                	mov    %ebx,%ecx
  803150:	e9 62 ff ff ff       	jmp    8030b7 <__umoddi3+0xb3>
