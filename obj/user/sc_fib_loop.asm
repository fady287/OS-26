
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
  80005a:	e8 30 17 00 00       	call   80178f <malloc>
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
  80007c:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  800081:	3d 00 10 00 80       	cmp    $0x80001000,%eax
  800086:	76 14                	jbe    80009c <_main+0x64>
		panic("page alloc is invoked!!");
  800088:	83 ec 04             	sub    $0x4,%esp
  80008b:	68 e0 2c 80 00       	push   $0x802ce0
  800090:	6a 16                	push   $0x16
  800092:	68 f8 2c 80 00       	push   $0x802cf8
  800097:	e8 33 03 00 00       	call   8003cf <_panic>

	free(memo);
  80009c:	83 ec 0c             	sub    $0xc,%esp
  80009f:	ff 75 f0             	pushl  -0x10(%ebp)
  8000a2:	e8 2e 19 00 00       	call   8019d5 <free>
  8000a7:	83 c4 10             	add    $0x10,%esp

	atomic_cprintf("Fibonacci #%d = %lld\n",index, res);
  8000aa:	ff 75 ec             	pushl  -0x14(%ebp)
  8000ad:	ff 75 e8             	pushl  -0x18(%ebp)
  8000b0:	ff 75 f4             	pushl  -0xc(%ebp)
  8000b3:	68 0b 2d 80 00       	push   $0x802d0b
  8000b8:	e8 52 06 00 00       	call   80070f <atomic_cprintf>
  8000bd:	83 c4 10             	add    $0x10,%esp
	//To indicate that it's completed successfully
	inctst();
  8000c0:	e8 85 20 00 00       	call   80214a <inctst>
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
  80017a:	e8 c3 1e 00 00       	call   802042 <sys_getenvindex>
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
  8001df:	0f 84 b8 01 00 00    	je     80039d <libmain+0x22f>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8001e5:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8001eb:	bb 60 2e 80 00       	mov    $0x802e60,%ebx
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
  800223:	e8 1a 20 00 00       	call   802242 <sys_utilities>
  800228:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  80022b:	e8 9a 1b 00 00       	call   801dca <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800230:	83 ec 0c             	sub    $0xc,%esp
  800233:	68 3c 2d 80 00       	push   $0x802d3c
  800238:	e8 60 04 00 00       	call   80069d <cprintf>
  80023d:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800240:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800243:	85 c0                	test   %eax,%eax
  800245:	74 58                	je     80029f <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800247:	e8 14 20 00 00       	call   802260 <sys_get_optimal_num_faults>
  80024c:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80024f:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800255:	bb c4 2e 80 00       	mov    $0x802ec4,%ebx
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
  800282:	e8 bb 1f 00 00       	call   802242 <sys_utilities>
  800287:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  80028a:	83 ec 08             	sub    $0x8,%esp
  80028d:	ff 75 dc             	pushl  -0x24(%ebp)
  800290:	68 64 2d 80 00       	push   $0x802d64
  800295:	e8 03 04 00 00       	call   80069d <cprintf>
  80029a:	83 c4 10             	add    $0x10,%esp
  80029d:	eb 59                	jmp    8002f8 <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  80029f:	a1 20 40 80 00       	mov    0x804020,%eax
  8002a4:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  8002aa:	a1 20 40 80 00       	mov    0x804020,%eax
  8002af:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8002b5:	83 ec 04             	sub    $0x4,%esp
  8002b8:	52                   	push   %edx
  8002b9:	50                   	push   %eax
  8002ba:	68 88 2d 80 00       	push   $0x802d88
  8002bf:	e8 d9 03 00 00       	call   80069d <cprintf>
  8002c4:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8002c7:	a1 20 40 80 00       	mov    0x804020,%eax
  8002cc:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  8002d2:	a1 20 40 80 00       	mov    0x804020,%eax
  8002d7:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  8002dd:	a1 20 40 80 00       	mov    0x804020,%eax
  8002e2:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  8002e8:	51                   	push   %ecx
  8002e9:	52                   	push   %edx
  8002ea:	50                   	push   %eax
  8002eb:	68 b0 2d 80 00       	push   $0x802db0
  8002f0:	e8 a8 03 00 00       	call   80069d <cprintf>
  8002f5:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  8002f8:	a1 20 40 80 00       	mov    0x804020,%eax
  8002fd:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  800303:	83 ec 08             	sub    $0x8,%esp
  800306:	50                   	push   %eax
  800307:	68 08 2e 80 00       	push   $0x802e08
  80030c:	e8 8c 03 00 00       	call   80069d <cprintf>
  800311:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  800314:	83 ec 0c             	sub    $0xc,%esp
  800317:	68 1c 2e 80 00       	push   $0x802e1c
  80031c:	e8 7c 03 00 00       	call   80069d <cprintf>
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
  800346:	68 33 2e 80 00       	push   $0x802e33
  80034b:	e8 4d 03 00 00       	call   80069d <cprintf>
  800350:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800353:	ff 45 e4             	incl   -0x1c(%ebp)
  800356:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80035a:	7e d1                	jle    80032d <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  80035c:	83 ec 0c             	sub    $0xc,%esp
  80035f:	68 42 2e 80 00       	push   $0x802e42
  800364:	e8 34 03 00 00       	call   80069d <cprintf>
  800369:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  80036c:	a1 20 40 80 00       	mov    0x804020,%eax
  800371:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  800377:	83 ec 08             	sub    $0x8,%esp
  80037a:	50                   	push   %eax
  80037b:	68 46 2e 80 00       	push   $0x802e46
  800380:	e8 18 03 00 00       	call   80069d <cprintf>
  800385:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800388:	83 ec 0c             	sub    $0xc,%esp
  80038b:	68 3c 2d 80 00       	push   $0x802d3c
  800390:	e8 08 03 00 00       	call   80069d <cprintf>
  800395:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800398:	e8 47 1a 00 00       	call   801de4 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  80039d:	e8 1f 00 00 00       	call   8003c1 <exit>
}
  8003a2:	90                   	nop
  8003a3:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8003a6:	5b                   	pop    %ebx
  8003a7:	5e                   	pop    %esi
  8003a8:	5f                   	pop    %edi
  8003a9:	5d                   	pop    %ebp
  8003aa:	c3                   	ret    

008003ab <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8003ab:	55                   	push   %ebp
  8003ac:	89 e5                	mov    %esp,%ebp
  8003ae:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  8003b1:	83 ec 0c             	sub    $0xc,%esp
  8003b4:	6a 00                	push   $0x0
  8003b6:	e8 53 1c 00 00       	call   80200e <sys_destroy_env>
  8003bb:	83 c4 10             	add    $0x10,%esp
}
  8003be:	90                   	nop
  8003bf:	c9                   	leave  
  8003c0:	c3                   	ret    

008003c1 <exit>:

void
exit(void)
{
  8003c1:	55                   	push   %ebp
  8003c2:	89 e5                	mov    %esp,%ebp
  8003c4:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8003c7:	e8 a8 1c 00 00       	call   802074 <sys_exit_env>
}
  8003cc:	90                   	nop
  8003cd:	c9                   	leave  
  8003ce:	c3                   	ret    

008003cf <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  8003cf:	55                   	push   %ebp
  8003d0:	89 e5                	mov    %esp,%ebp
  8003d2:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  8003d5:	8d 45 10             	lea    0x10(%ebp),%eax
  8003d8:	83 c0 04             	add    $0x4,%eax
  8003db:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8003de:	a1 a8 41 a0 00       	mov    0xa041a8,%eax
  8003e3:	85 c0                	test   %eax,%eax
  8003e5:	74 16                	je     8003fd <_panic+0x2e>
		cprintf("%s: ", argv0);
  8003e7:	a1 a8 41 a0 00       	mov    0xa041a8,%eax
  8003ec:	83 ec 08             	sub    $0x8,%esp
  8003ef:	50                   	push   %eax
  8003f0:	68 28 2f 80 00       	push   $0x802f28
  8003f5:	e8 a3 02 00 00       	call   80069d <cprintf>
  8003fa:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8003fd:	a1 04 40 80 00       	mov    0x804004,%eax
  800402:	83 ec 0c             	sub    $0xc,%esp
  800405:	ff 75 0c             	pushl  0xc(%ebp)
  800408:	ff 75 08             	pushl  0x8(%ebp)
  80040b:	50                   	push   %eax
  80040c:	68 30 2f 80 00       	push   $0x802f30
  800411:	6a 74                	push   $0x74
  800413:	e8 b2 02 00 00       	call   8006ca <cprintf_colored>
  800418:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  80041b:	8b 45 10             	mov    0x10(%ebp),%eax
  80041e:	83 ec 08             	sub    $0x8,%esp
  800421:	ff 75 f4             	pushl  -0xc(%ebp)
  800424:	50                   	push   %eax
  800425:	e8 04 02 00 00       	call   80062e <vcprintf>
  80042a:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  80042d:	83 ec 08             	sub    $0x8,%esp
  800430:	6a 00                	push   $0x0
  800432:	68 58 2f 80 00       	push   $0x802f58
  800437:	e8 f2 01 00 00       	call   80062e <vcprintf>
  80043c:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  80043f:	e8 7d ff ff ff       	call   8003c1 <exit>

	// should not return here
	while (1) ;
  800444:	eb fe                	jmp    800444 <_panic+0x75>

00800446 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800446:	55                   	push   %ebp
  800447:	89 e5                	mov    %esp,%ebp
  800449:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  80044c:	a1 20 40 80 00       	mov    0x804020,%eax
  800451:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800457:	8b 45 0c             	mov    0xc(%ebp),%eax
  80045a:	39 c2                	cmp    %eax,%edx
  80045c:	74 14                	je     800472 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  80045e:	83 ec 04             	sub    $0x4,%esp
  800461:	68 5c 2f 80 00       	push   $0x802f5c
  800466:	6a 26                	push   $0x26
  800468:	68 a8 2f 80 00       	push   $0x802fa8
  80046d:	e8 5d ff ff ff       	call   8003cf <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800472:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800479:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800480:	e9 c5 00 00 00       	jmp    80054a <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800485:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800488:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80048f:	8b 45 08             	mov    0x8(%ebp),%eax
  800492:	01 d0                	add    %edx,%eax
  800494:	8b 00                	mov    (%eax),%eax
  800496:	85 c0                	test   %eax,%eax
  800498:	75 08                	jne    8004a2 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  80049a:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  80049d:	e9 a5 00 00 00       	jmp    800547 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  8004a2:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8004a9:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8004b0:	eb 69                	jmp    80051b <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  8004b2:	a1 20 40 80 00       	mov    0x804020,%eax
  8004b7:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8004bd:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8004c0:	89 d0                	mov    %edx,%eax
  8004c2:	01 c0                	add    %eax,%eax
  8004c4:	01 d0                	add    %edx,%eax
  8004c6:	c1 e0 03             	shl    $0x3,%eax
  8004c9:	01 c8                	add    %ecx,%eax
  8004cb:	8a 40 04             	mov    0x4(%eax),%al
  8004ce:	84 c0                	test   %al,%al
  8004d0:	75 46                	jne    800518 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8004d2:	a1 20 40 80 00       	mov    0x804020,%eax
  8004d7:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8004dd:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8004e0:	89 d0                	mov    %edx,%eax
  8004e2:	01 c0                	add    %eax,%eax
  8004e4:	01 d0                	add    %edx,%eax
  8004e6:	c1 e0 03             	shl    $0x3,%eax
  8004e9:	01 c8                	add    %ecx,%eax
  8004eb:	8b 00                	mov    (%eax),%eax
  8004ed:	89 45 dc             	mov    %eax,-0x24(%ebp)
  8004f0:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8004f3:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8004f8:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  8004fa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8004fd:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800504:	8b 45 08             	mov    0x8(%ebp),%eax
  800507:	01 c8                	add    %ecx,%eax
  800509:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80050b:	39 c2                	cmp    %eax,%edx
  80050d:	75 09                	jne    800518 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  80050f:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800516:	eb 15                	jmp    80052d <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800518:	ff 45 e8             	incl   -0x18(%ebp)
  80051b:	a1 20 40 80 00       	mov    0x804020,%eax
  800520:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800526:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800529:	39 c2                	cmp    %eax,%edx
  80052b:	77 85                	ja     8004b2 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  80052d:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800531:	75 14                	jne    800547 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  800533:	83 ec 04             	sub    $0x4,%esp
  800536:	68 b4 2f 80 00       	push   $0x802fb4
  80053b:	6a 3a                	push   $0x3a
  80053d:	68 a8 2f 80 00       	push   $0x802fa8
  800542:	e8 88 fe ff ff       	call   8003cf <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800547:	ff 45 f0             	incl   -0x10(%ebp)
  80054a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80054d:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800550:	0f 8c 2f ff ff ff    	jl     800485 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800556:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80055d:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800564:	eb 26                	jmp    80058c <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800566:	a1 20 40 80 00       	mov    0x804020,%eax
  80056b:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800571:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800574:	89 d0                	mov    %edx,%eax
  800576:	01 c0                	add    %eax,%eax
  800578:	01 d0                	add    %edx,%eax
  80057a:	c1 e0 03             	shl    $0x3,%eax
  80057d:	01 c8                	add    %ecx,%eax
  80057f:	8a 40 04             	mov    0x4(%eax),%al
  800582:	3c 01                	cmp    $0x1,%al
  800584:	75 03                	jne    800589 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800586:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800589:	ff 45 e0             	incl   -0x20(%ebp)
  80058c:	a1 20 40 80 00       	mov    0x804020,%eax
  800591:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800597:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80059a:	39 c2                	cmp    %eax,%edx
  80059c:	77 c8                	ja     800566 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  80059e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8005a1:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8005a4:	74 14                	je     8005ba <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  8005a6:	83 ec 04             	sub    $0x4,%esp
  8005a9:	68 08 30 80 00       	push   $0x803008
  8005ae:	6a 44                	push   $0x44
  8005b0:	68 a8 2f 80 00       	push   $0x802fa8
  8005b5:	e8 15 fe ff ff       	call   8003cf <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  8005ba:	90                   	nop
  8005bb:	c9                   	leave  
  8005bc:	c3                   	ret    

008005bd <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  8005bd:	55                   	push   %ebp
  8005be:	89 e5                	mov    %esp,%ebp
  8005c0:	53                   	push   %ebx
  8005c1:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  8005c4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005c7:	8b 00                	mov    (%eax),%eax
  8005c9:	8d 48 01             	lea    0x1(%eax),%ecx
  8005cc:	8b 55 0c             	mov    0xc(%ebp),%edx
  8005cf:	89 0a                	mov    %ecx,(%edx)
  8005d1:	8b 55 08             	mov    0x8(%ebp),%edx
  8005d4:	88 d1                	mov    %dl,%cl
  8005d6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8005d9:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  8005dd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005e0:	8b 00                	mov    (%eax),%eax
  8005e2:	3d ff 00 00 00       	cmp    $0xff,%eax
  8005e7:	75 30                	jne    800619 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  8005e9:	8b 15 ac 41 a0 00    	mov    0xa041ac,%edx
  8005ef:	a0 40 40 80 00       	mov    0x804040,%al
  8005f4:	0f b6 c0             	movzbl %al,%eax
  8005f7:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8005fa:	8b 09                	mov    (%ecx),%ecx
  8005fc:	89 cb                	mov    %ecx,%ebx
  8005fe:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800601:	83 c1 08             	add    $0x8,%ecx
  800604:	52                   	push   %edx
  800605:	50                   	push   %eax
  800606:	53                   	push   %ebx
  800607:	51                   	push   %ecx
  800608:	e8 79 17 00 00       	call   801d86 <sys_cputs>
  80060d:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800610:	8b 45 0c             	mov    0xc(%ebp),%eax
  800613:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800619:	8b 45 0c             	mov    0xc(%ebp),%eax
  80061c:	8b 40 04             	mov    0x4(%eax),%eax
  80061f:	8d 50 01             	lea    0x1(%eax),%edx
  800622:	8b 45 0c             	mov    0xc(%ebp),%eax
  800625:	89 50 04             	mov    %edx,0x4(%eax)
}
  800628:	90                   	nop
  800629:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80062c:	c9                   	leave  
  80062d:	c3                   	ret    

0080062e <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  80062e:	55                   	push   %ebp
  80062f:	89 e5                	mov    %esp,%ebp
  800631:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800637:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  80063e:	00 00 00 
	b.cnt = 0;
  800641:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800648:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  80064b:	ff 75 0c             	pushl  0xc(%ebp)
  80064e:	ff 75 08             	pushl  0x8(%ebp)
  800651:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800657:	50                   	push   %eax
  800658:	68 bd 05 80 00       	push   $0x8005bd
  80065d:	e8 5a 02 00 00       	call   8008bc <vprintfmt>
  800662:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800665:	8b 15 ac 41 a0 00    	mov    0xa041ac,%edx
  80066b:	a0 40 40 80 00       	mov    0x804040,%al
  800670:	0f b6 c0             	movzbl %al,%eax
  800673:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800679:	52                   	push   %edx
  80067a:	50                   	push   %eax
  80067b:	51                   	push   %ecx
  80067c:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800682:	83 c0 08             	add    $0x8,%eax
  800685:	50                   	push   %eax
  800686:	e8 fb 16 00 00       	call   801d86 <sys_cputs>
  80068b:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  80068e:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
	return b.cnt;
  800695:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  80069b:	c9                   	leave  
  80069c:	c3                   	ret    

0080069d <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  80069d:	55                   	push   %ebp
  80069e:	89 e5                	mov    %esp,%ebp
  8006a0:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8006a3:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	va_start(ap, fmt);
  8006aa:	8d 45 0c             	lea    0xc(%ebp),%eax
  8006ad:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8006b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8006b3:	83 ec 08             	sub    $0x8,%esp
  8006b6:	ff 75 f4             	pushl  -0xc(%ebp)
  8006b9:	50                   	push   %eax
  8006ba:	e8 6f ff ff ff       	call   80062e <vcprintf>
  8006bf:	83 c4 10             	add    $0x10,%esp
  8006c2:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  8006c5:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8006c8:	c9                   	leave  
  8006c9:	c3                   	ret    

008006ca <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  8006ca:	55                   	push   %ebp
  8006cb:	89 e5                	mov    %esp,%ebp
  8006cd:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8006d0:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	curTextClr = (textClr << 8) ; //set text color by the given value
  8006d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8006da:	c1 e0 08             	shl    $0x8,%eax
  8006dd:	a3 ac 41 a0 00       	mov    %eax,0xa041ac
	va_start(ap, fmt);
  8006e2:	8d 45 0c             	lea    0xc(%ebp),%eax
  8006e5:	83 c0 04             	add    $0x4,%eax
  8006e8:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8006eb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8006ee:	83 ec 08             	sub    $0x8,%esp
  8006f1:	ff 75 f4             	pushl  -0xc(%ebp)
  8006f4:	50                   	push   %eax
  8006f5:	e8 34 ff ff ff       	call   80062e <vcprintf>
  8006fa:	83 c4 10             	add    $0x10,%esp
  8006fd:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800700:	c7 05 ac 41 a0 00 00 	movl   $0x700,0xa041ac
  800707:	07 00 00 

	return cnt;
  80070a:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80070d:	c9                   	leave  
  80070e:	c3                   	ret    

0080070f <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  80070f:	55                   	push   %ebp
  800710:	89 e5                	mov    %esp,%ebp
  800712:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800715:	e8 b0 16 00 00       	call   801dca <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  80071a:	8d 45 0c             	lea    0xc(%ebp),%eax
  80071d:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800720:	8b 45 08             	mov    0x8(%ebp),%eax
  800723:	83 ec 08             	sub    $0x8,%esp
  800726:	ff 75 f4             	pushl  -0xc(%ebp)
  800729:	50                   	push   %eax
  80072a:	e8 ff fe ff ff       	call   80062e <vcprintf>
  80072f:	83 c4 10             	add    $0x10,%esp
  800732:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800735:	e8 aa 16 00 00       	call   801de4 <sys_unlock_cons>
	return cnt;
  80073a:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80073d:	c9                   	leave  
  80073e:	c3                   	ret    

0080073f <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  80073f:	55                   	push   %ebp
  800740:	89 e5                	mov    %esp,%ebp
  800742:	53                   	push   %ebx
  800743:	83 ec 14             	sub    $0x14,%esp
  800746:	8b 45 10             	mov    0x10(%ebp),%eax
  800749:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80074c:	8b 45 14             	mov    0x14(%ebp),%eax
  80074f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800752:	8b 45 18             	mov    0x18(%ebp),%eax
  800755:	ba 00 00 00 00       	mov    $0x0,%edx
  80075a:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80075d:	77 55                	ja     8007b4 <printnum+0x75>
  80075f:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800762:	72 05                	jb     800769 <printnum+0x2a>
  800764:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800767:	77 4b                	ja     8007b4 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800769:	8b 45 1c             	mov    0x1c(%ebp),%eax
  80076c:	8d 58 ff             	lea    -0x1(%eax),%ebx
  80076f:	8b 45 18             	mov    0x18(%ebp),%eax
  800772:	ba 00 00 00 00       	mov    $0x0,%edx
  800777:	52                   	push   %edx
  800778:	50                   	push   %eax
  800779:	ff 75 f4             	pushl  -0xc(%ebp)
  80077c:	ff 75 f0             	pushl  -0x10(%ebp)
  80077f:	e8 f8 22 00 00       	call   802a7c <__udivdi3>
  800784:	83 c4 10             	add    $0x10,%esp
  800787:	83 ec 04             	sub    $0x4,%esp
  80078a:	ff 75 20             	pushl  0x20(%ebp)
  80078d:	53                   	push   %ebx
  80078e:	ff 75 18             	pushl  0x18(%ebp)
  800791:	52                   	push   %edx
  800792:	50                   	push   %eax
  800793:	ff 75 0c             	pushl  0xc(%ebp)
  800796:	ff 75 08             	pushl  0x8(%ebp)
  800799:	e8 a1 ff ff ff       	call   80073f <printnum>
  80079e:	83 c4 20             	add    $0x20,%esp
  8007a1:	eb 1a                	jmp    8007bd <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8007a3:	83 ec 08             	sub    $0x8,%esp
  8007a6:	ff 75 0c             	pushl  0xc(%ebp)
  8007a9:	ff 75 20             	pushl  0x20(%ebp)
  8007ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8007af:	ff d0                	call   *%eax
  8007b1:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  8007b4:	ff 4d 1c             	decl   0x1c(%ebp)
  8007b7:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  8007bb:	7f e6                	jg     8007a3 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8007bd:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8007c0:	bb 00 00 00 00       	mov    $0x0,%ebx
  8007c5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8007c8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8007cb:	53                   	push   %ebx
  8007cc:	51                   	push   %ecx
  8007cd:	52                   	push   %edx
  8007ce:	50                   	push   %eax
  8007cf:	e8 b8 23 00 00       	call   802b8c <__umoddi3>
  8007d4:	83 c4 10             	add    $0x10,%esp
  8007d7:	05 74 32 80 00       	add    $0x803274,%eax
  8007dc:	8a 00                	mov    (%eax),%al
  8007de:	0f be c0             	movsbl %al,%eax
  8007e1:	83 ec 08             	sub    $0x8,%esp
  8007e4:	ff 75 0c             	pushl  0xc(%ebp)
  8007e7:	50                   	push   %eax
  8007e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8007eb:	ff d0                	call   *%eax
  8007ed:	83 c4 10             	add    $0x10,%esp
}
  8007f0:	90                   	nop
  8007f1:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8007f4:	c9                   	leave  
  8007f5:	c3                   	ret    

008007f6 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  8007f6:	55                   	push   %ebp
  8007f7:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8007f9:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8007fd:	7e 1c                	jle    80081b <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  8007ff:	8b 45 08             	mov    0x8(%ebp),%eax
  800802:	8b 00                	mov    (%eax),%eax
  800804:	8d 50 08             	lea    0x8(%eax),%edx
  800807:	8b 45 08             	mov    0x8(%ebp),%eax
  80080a:	89 10                	mov    %edx,(%eax)
  80080c:	8b 45 08             	mov    0x8(%ebp),%eax
  80080f:	8b 00                	mov    (%eax),%eax
  800811:	83 e8 08             	sub    $0x8,%eax
  800814:	8b 50 04             	mov    0x4(%eax),%edx
  800817:	8b 00                	mov    (%eax),%eax
  800819:	eb 40                	jmp    80085b <getuint+0x65>
	else if (lflag)
  80081b:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80081f:	74 1e                	je     80083f <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800821:	8b 45 08             	mov    0x8(%ebp),%eax
  800824:	8b 00                	mov    (%eax),%eax
  800826:	8d 50 04             	lea    0x4(%eax),%edx
  800829:	8b 45 08             	mov    0x8(%ebp),%eax
  80082c:	89 10                	mov    %edx,(%eax)
  80082e:	8b 45 08             	mov    0x8(%ebp),%eax
  800831:	8b 00                	mov    (%eax),%eax
  800833:	83 e8 04             	sub    $0x4,%eax
  800836:	8b 00                	mov    (%eax),%eax
  800838:	ba 00 00 00 00       	mov    $0x0,%edx
  80083d:	eb 1c                	jmp    80085b <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  80083f:	8b 45 08             	mov    0x8(%ebp),%eax
  800842:	8b 00                	mov    (%eax),%eax
  800844:	8d 50 04             	lea    0x4(%eax),%edx
  800847:	8b 45 08             	mov    0x8(%ebp),%eax
  80084a:	89 10                	mov    %edx,(%eax)
  80084c:	8b 45 08             	mov    0x8(%ebp),%eax
  80084f:	8b 00                	mov    (%eax),%eax
  800851:	83 e8 04             	sub    $0x4,%eax
  800854:	8b 00                	mov    (%eax),%eax
  800856:	ba 00 00 00 00       	mov    $0x0,%edx
}
  80085b:	5d                   	pop    %ebp
  80085c:	c3                   	ret    

0080085d <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  80085d:	55                   	push   %ebp
  80085e:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800860:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800864:	7e 1c                	jle    800882 <getint+0x25>
		return va_arg(*ap, long long);
  800866:	8b 45 08             	mov    0x8(%ebp),%eax
  800869:	8b 00                	mov    (%eax),%eax
  80086b:	8d 50 08             	lea    0x8(%eax),%edx
  80086e:	8b 45 08             	mov    0x8(%ebp),%eax
  800871:	89 10                	mov    %edx,(%eax)
  800873:	8b 45 08             	mov    0x8(%ebp),%eax
  800876:	8b 00                	mov    (%eax),%eax
  800878:	83 e8 08             	sub    $0x8,%eax
  80087b:	8b 50 04             	mov    0x4(%eax),%edx
  80087e:	8b 00                	mov    (%eax),%eax
  800880:	eb 38                	jmp    8008ba <getint+0x5d>
	else if (lflag)
  800882:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800886:	74 1a                	je     8008a2 <getint+0x45>
		return va_arg(*ap, long);
  800888:	8b 45 08             	mov    0x8(%ebp),%eax
  80088b:	8b 00                	mov    (%eax),%eax
  80088d:	8d 50 04             	lea    0x4(%eax),%edx
  800890:	8b 45 08             	mov    0x8(%ebp),%eax
  800893:	89 10                	mov    %edx,(%eax)
  800895:	8b 45 08             	mov    0x8(%ebp),%eax
  800898:	8b 00                	mov    (%eax),%eax
  80089a:	83 e8 04             	sub    $0x4,%eax
  80089d:	8b 00                	mov    (%eax),%eax
  80089f:	99                   	cltd   
  8008a0:	eb 18                	jmp    8008ba <getint+0x5d>
	else
		return va_arg(*ap, int);
  8008a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8008a5:	8b 00                	mov    (%eax),%eax
  8008a7:	8d 50 04             	lea    0x4(%eax),%edx
  8008aa:	8b 45 08             	mov    0x8(%ebp),%eax
  8008ad:	89 10                	mov    %edx,(%eax)
  8008af:	8b 45 08             	mov    0x8(%ebp),%eax
  8008b2:	8b 00                	mov    (%eax),%eax
  8008b4:	83 e8 04             	sub    $0x4,%eax
  8008b7:	8b 00                	mov    (%eax),%eax
  8008b9:	99                   	cltd   
}
  8008ba:	5d                   	pop    %ebp
  8008bb:	c3                   	ret    

008008bc <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8008bc:	55                   	push   %ebp
  8008bd:	89 e5                	mov    %esp,%ebp
  8008bf:	56                   	push   %esi
  8008c0:	53                   	push   %ebx
  8008c1:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8008c4:	eb 17                	jmp    8008dd <vprintfmt+0x21>
			if (ch == '\0')
  8008c6:	85 db                	test   %ebx,%ebx
  8008c8:	0f 84 c1 03 00 00    	je     800c8f <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8008ce:	83 ec 08             	sub    $0x8,%esp
  8008d1:	ff 75 0c             	pushl  0xc(%ebp)
  8008d4:	53                   	push   %ebx
  8008d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8008d8:	ff d0                	call   *%eax
  8008da:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8008dd:	8b 45 10             	mov    0x10(%ebp),%eax
  8008e0:	8d 50 01             	lea    0x1(%eax),%edx
  8008e3:	89 55 10             	mov    %edx,0x10(%ebp)
  8008e6:	8a 00                	mov    (%eax),%al
  8008e8:	0f b6 d8             	movzbl %al,%ebx
  8008eb:	83 fb 25             	cmp    $0x25,%ebx
  8008ee:	75 d6                	jne    8008c6 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  8008f0:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  8008f4:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  8008fb:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800902:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800909:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800910:	8b 45 10             	mov    0x10(%ebp),%eax
  800913:	8d 50 01             	lea    0x1(%eax),%edx
  800916:	89 55 10             	mov    %edx,0x10(%ebp)
  800919:	8a 00                	mov    (%eax),%al
  80091b:	0f b6 d8             	movzbl %al,%ebx
  80091e:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800921:	83 f8 5b             	cmp    $0x5b,%eax
  800924:	0f 87 3d 03 00 00    	ja     800c67 <vprintfmt+0x3ab>
  80092a:	8b 04 85 98 32 80 00 	mov    0x803298(,%eax,4),%eax
  800931:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800933:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800937:	eb d7                	jmp    800910 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800939:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  80093d:	eb d1                	jmp    800910 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80093f:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800946:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800949:	89 d0                	mov    %edx,%eax
  80094b:	c1 e0 02             	shl    $0x2,%eax
  80094e:	01 d0                	add    %edx,%eax
  800950:	01 c0                	add    %eax,%eax
  800952:	01 d8                	add    %ebx,%eax
  800954:	83 e8 30             	sub    $0x30,%eax
  800957:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  80095a:	8b 45 10             	mov    0x10(%ebp),%eax
  80095d:	8a 00                	mov    (%eax),%al
  80095f:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800962:	83 fb 2f             	cmp    $0x2f,%ebx
  800965:	7e 3e                	jle    8009a5 <vprintfmt+0xe9>
  800967:	83 fb 39             	cmp    $0x39,%ebx
  80096a:	7f 39                	jg     8009a5 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80096c:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  80096f:	eb d5                	jmp    800946 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800971:	8b 45 14             	mov    0x14(%ebp),%eax
  800974:	83 c0 04             	add    $0x4,%eax
  800977:	89 45 14             	mov    %eax,0x14(%ebp)
  80097a:	8b 45 14             	mov    0x14(%ebp),%eax
  80097d:	83 e8 04             	sub    $0x4,%eax
  800980:	8b 00                	mov    (%eax),%eax
  800982:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800985:	eb 1f                	jmp    8009a6 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800987:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80098b:	79 83                	jns    800910 <vprintfmt+0x54>
				width = 0;
  80098d:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800994:	e9 77 ff ff ff       	jmp    800910 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800999:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  8009a0:	e9 6b ff ff ff       	jmp    800910 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  8009a5:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  8009a6:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8009aa:	0f 89 60 ff ff ff    	jns    800910 <vprintfmt+0x54>
				width = precision, precision = -1;
  8009b0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8009b3:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8009b6:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  8009bd:	e9 4e ff ff ff       	jmp    800910 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8009c2:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8009c5:	e9 46 ff ff ff       	jmp    800910 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8009ca:	8b 45 14             	mov    0x14(%ebp),%eax
  8009cd:	83 c0 04             	add    $0x4,%eax
  8009d0:	89 45 14             	mov    %eax,0x14(%ebp)
  8009d3:	8b 45 14             	mov    0x14(%ebp),%eax
  8009d6:	83 e8 04             	sub    $0x4,%eax
  8009d9:	8b 00                	mov    (%eax),%eax
  8009db:	83 ec 08             	sub    $0x8,%esp
  8009de:	ff 75 0c             	pushl  0xc(%ebp)
  8009e1:	50                   	push   %eax
  8009e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8009e5:	ff d0                	call   *%eax
  8009e7:	83 c4 10             	add    $0x10,%esp
			break;
  8009ea:	e9 9b 02 00 00       	jmp    800c8a <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  8009ef:	8b 45 14             	mov    0x14(%ebp),%eax
  8009f2:	83 c0 04             	add    $0x4,%eax
  8009f5:	89 45 14             	mov    %eax,0x14(%ebp)
  8009f8:	8b 45 14             	mov    0x14(%ebp),%eax
  8009fb:	83 e8 04             	sub    $0x4,%eax
  8009fe:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800a00:	85 db                	test   %ebx,%ebx
  800a02:	79 02                	jns    800a06 <vprintfmt+0x14a>
				err = -err;
  800a04:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800a06:	83 fb 64             	cmp    $0x64,%ebx
  800a09:	7f 0b                	jg     800a16 <vprintfmt+0x15a>
  800a0b:	8b 34 9d e0 30 80 00 	mov    0x8030e0(,%ebx,4),%esi
  800a12:	85 f6                	test   %esi,%esi
  800a14:	75 19                	jne    800a2f <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800a16:	53                   	push   %ebx
  800a17:	68 85 32 80 00       	push   $0x803285
  800a1c:	ff 75 0c             	pushl  0xc(%ebp)
  800a1f:	ff 75 08             	pushl  0x8(%ebp)
  800a22:	e8 70 02 00 00       	call   800c97 <printfmt>
  800a27:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800a2a:	e9 5b 02 00 00       	jmp    800c8a <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800a2f:	56                   	push   %esi
  800a30:	68 8e 32 80 00       	push   $0x80328e
  800a35:	ff 75 0c             	pushl  0xc(%ebp)
  800a38:	ff 75 08             	pushl  0x8(%ebp)
  800a3b:	e8 57 02 00 00       	call   800c97 <printfmt>
  800a40:	83 c4 10             	add    $0x10,%esp
			break;
  800a43:	e9 42 02 00 00       	jmp    800c8a <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800a48:	8b 45 14             	mov    0x14(%ebp),%eax
  800a4b:	83 c0 04             	add    $0x4,%eax
  800a4e:	89 45 14             	mov    %eax,0x14(%ebp)
  800a51:	8b 45 14             	mov    0x14(%ebp),%eax
  800a54:	83 e8 04             	sub    $0x4,%eax
  800a57:	8b 30                	mov    (%eax),%esi
  800a59:	85 f6                	test   %esi,%esi
  800a5b:	75 05                	jne    800a62 <vprintfmt+0x1a6>
				p = "(null)";
  800a5d:	be 91 32 80 00       	mov    $0x803291,%esi
			if (width > 0 && padc != '-')
  800a62:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a66:	7e 6d                	jle    800ad5 <vprintfmt+0x219>
  800a68:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800a6c:	74 67                	je     800ad5 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800a6e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800a71:	83 ec 08             	sub    $0x8,%esp
  800a74:	50                   	push   %eax
  800a75:	56                   	push   %esi
  800a76:	e8 1e 03 00 00       	call   800d99 <strnlen>
  800a7b:	83 c4 10             	add    $0x10,%esp
  800a7e:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800a81:	eb 16                	jmp    800a99 <vprintfmt+0x1dd>
					putch(padc, putdat);
  800a83:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800a87:	83 ec 08             	sub    $0x8,%esp
  800a8a:	ff 75 0c             	pushl  0xc(%ebp)
  800a8d:	50                   	push   %eax
  800a8e:	8b 45 08             	mov    0x8(%ebp),%eax
  800a91:	ff d0                	call   *%eax
  800a93:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800a96:	ff 4d e4             	decl   -0x1c(%ebp)
  800a99:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a9d:	7f e4                	jg     800a83 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800a9f:	eb 34                	jmp    800ad5 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800aa1:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800aa5:	74 1c                	je     800ac3 <vprintfmt+0x207>
  800aa7:	83 fb 1f             	cmp    $0x1f,%ebx
  800aaa:	7e 05                	jle    800ab1 <vprintfmt+0x1f5>
  800aac:	83 fb 7e             	cmp    $0x7e,%ebx
  800aaf:	7e 12                	jle    800ac3 <vprintfmt+0x207>
					putch('?', putdat);
  800ab1:	83 ec 08             	sub    $0x8,%esp
  800ab4:	ff 75 0c             	pushl  0xc(%ebp)
  800ab7:	6a 3f                	push   $0x3f
  800ab9:	8b 45 08             	mov    0x8(%ebp),%eax
  800abc:	ff d0                	call   *%eax
  800abe:	83 c4 10             	add    $0x10,%esp
  800ac1:	eb 0f                	jmp    800ad2 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800ac3:	83 ec 08             	sub    $0x8,%esp
  800ac6:	ff 75 0c             	pushl  0xc(%ebp)
  800ac9:	53                   	push   %ebx
  800aca:	8b 45 08             	mov    0x8(%ebp),%eax
  800acd:	ff d0                	call   *%eax
  800acf:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800ad2:	ff 4d e4             	decl   -0x1c(%ebp)
  800ad5:	89 f0                	mov    %esi,%eax
  800ad7:	8d 70 01             	lea    0x1(%eax),%esi
  800ada:	8a 00                	mov    (%eax),%al
  800adc:	0f be d8             	movsbl %al,%ebx
  800adf:	85 db                	test   %ebx,%ebx
  800ae1:	74 24                	je     800b07 <vprintfmt+0x24b>
  800ae3:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800ae7:	78 b8                	js     800aa1 <vprintfmt+0x1e5>
  800ae9:	ff 4d e0             	decl   -0x20(%ebp)
  800aec:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800af0:	79 af                	jns    800aa1 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800af2:	eb 13                	jmp    800b07 <vprintfmt+0x24b>
				putch(' ', putdat);
  800af4:	83 ec 08             	sub    $0x8,%esp
  800af7:	ff 75 0c             	pushl  0xc(%ebp)
  800afa:	6a 20                	push   $0x20
  800afc:	8b 45 08             	mov    0x8(%ebp),%eax
  800aff:	ff d0                	call   *%eax
  800b01:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800b04:	ff 4d e4             	decl   -0x1c(%ebp)
  800b07:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800b0b:	7f e7                	jg     800af4 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800b0d:	e9 78 01 00 00       	jmp    800c8a <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800b12:	83 ec 08             	sub    $0x8,%esp
  800b15:	ff 75 e8             	pushl  -0x18(%ebp)
  800b18:	8d 45 14             	lea    0x14(%ebp),%eax
  800b1b:	50                   	push   %eax
  800b1c:	e8 3c fd ff ff       	call   80085d <getint>
  800b21:	83 c4 10             	add    $0x10,%esp
  800b24:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b27:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800b2a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b2d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800b30:	85 d2                	test   %edx,%edx
  800b32:	79 23                	jns    800b57 <vprintfmt+0x29b>
				putch('-', putdat);
  800b34:	83 ec 08             	sub    $0x8,%esp
  800b37:	ff 75 0c             	pushl  0xc(%ebp)
  800b3a:	6a 2d                	push   $0x2d
  800b3c:	8b 45 08             	mov    0x8(%ebp),%eax
  800b3f:	ff d0                	call   *%eax
  800b41:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800b44:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b47:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800b4a:	f7 d8                	neg    %eax
  800b4c:	83 d2 00             	adc    $0x0,%edx
  800b4f:	f7 da                	neg    %edx
  800b51:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b54:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800b57:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800b5e:	e9 bc 00 00 00       	jmp    800c1f <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800b63:	83 ec 08             	sub    $0x8,%esp
  800b66:	ff 75 e8             	pushl  -0x18(%ebp)
  800b69:	8d 45 14             	lea    0x14(%ebp),%eax
  800b6c:	50                   	push   %eax
  800b6d:	e8 84 fc ff ff       	call   8007f6 <getuint>
  800b72:	83 c4 10             	add    $0x10,%esp
  800b75:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b78:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800b7b:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800b82:	e9 98 00 00 00       	jmp    800c1f <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800b87:	83 ec 08             	sub    $0x8,%esp
  800b8a:	ff 75 0c             	pushl  0xc(%ebp)
  800b8d:	6a 58                	push   $0x58
  800b8f:	8b 45 08             	mov    0x8(%ebp),%eax
  800b92:	ff d0                	call   *%eax
  800b94:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800b97:	83 ec 08             	sub    $0x8,%esp
  800b9a:	ff 75 0c             	pushl  0xc(%ebp)
  800b9d:	6a 58                	push   $0x58
  800b9f:	8b 45 08             	mov    0x8(%ebp),%eax
  800ba2:	ff d0                	call   *%eax
  800ba4:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800ba7:	83 ec 08             	sub    $0x8,%esp
  800baa:	ff 75 0c             	pushl  0xc(%ebp)
  800bad:	6a 58                	push   $0x58
  800baf:	8b 45 08             	mov    0x8(%ebp),%eax
  800bb2:	ff d0                	call   *%eax
  800bb4:	83 c4 10             	add    $0x10,%esp
			break;
  800bb7:	e9 ce 00 00 00       	jmp    800c8a <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800bbc:	83 ec 08             	sub    $0x8,%esp
  800bbf:	ff 75 0c             	pushl  0xc(%ebp)
  800bc2:	6a 30                	push   $0x30
  800bc4:	8b 45 08             	mov    0x8(%ebp),%eax
  800bc7:	ff d0                	call   *%eax
  800bc9:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800bcc:	83 ec 08             	sub    $0x8,%esp
  800bcf:	ff 75 0c             	pushl  0xc(%ebp)
  800bd2:	6a 78                	push   $0x78
  800bd4:	8b 45 08             	mov    0x8(%ebp),%eax
  800bd7:	ff d0                	call   *%eax
  800bd9:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800bdc:	8b 45 14             	mov    0x14(%ebp),%eax
  800bdf:	83 c0 04             	add    $0x4,%eax
  800be2:	89 45 14             	mov    %eax,0x14(%ebp)
  800be5:	8b 45 14             	mov    0x14(%ebp),%eax
  800be8:	83 e8 04             	sub    $0x4,%eax
  800beb:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800bed:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800bf0:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800bf7:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800bfe:	eb 1f                	jmp    800c1f <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800c00:	83 ec 08             	sub    $0x8,%esp
  800c03:	ff 75 e8             	pushl  -0x18(%ebp)
  800c06:	8d 45 14             	lea    0x14(%ebp),%eax
  800c09:	50                   	push   %eax
  800c0a:	e8 e7 fb ff ff       	call   8007f6 <getuint>
  800c0f:	83 c4 10             	add    $0x10,%esp
  800c12:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c15:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800c18:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800c1f:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800c23:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800c26:	83 ec 04             	sub    $0x4,%esp
  800c29:	52                   	push   %edx
  800c2a:	ff 75 e4             	pushl  -0x1c(%ebp)
  800c2d:	50                   	push   %eax
  800c2e:	ff 75 f4             	pushl  -0xc(%ebp)
  800c31:	ff 75 f0             	pushl  -0x10(%ebp)
  800c34:	ff 75 0c             	pushl  0xc(%ebp)
  800c37:	ff 75 08             	pushl  0x8(%ebp)
  800c3a:	e8 00 fb ff ff       	call   80073f <printnum>
  800c3f:	83 c4 20             	add    $0x20,%esp
			break;
  800c42:	eb 46                	jmp    800c8a <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800c44:	83 ec 08             	sub    $0x8,%esp
  800c47:	ff 75 0c             	pushl  0xc(%ebp)
  800c4a:	53                   	push   %ebx
  800c4b:	8b 45 08             	mov    0x8(%ebp),%eax
  800c4e:	ff d0                	call   *%eax
  800c50:	83 c4 10             	add    $0x10,%esp
			break;
  800c53:	eb 35                	jmp    800c8a <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800c55:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
			break;
  800c5c:	eb 2c                	jmp    800c8a <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800c5e:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
			break;
  800c65:	eb 23                	jmp    800c8a <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800c67:	83 ec 08             	sub    $0x8,%esp
  800c6a:	ff 75 0c             	pushl  0xc(%ebp)
  800c6d:	6a 25                	push   $0x25
  800c6f:	8b 45 08             	mov    0x8(%ebp),%eax
  800c72:	ff d0                	call   *%eax
  800c74:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800c77:	ff 4d 10             	decl   0x10(%ebp)
  800c7a:	eb 03                	jmp    800c7f <vprintfmt+0x3c3>
  800c7c:	ff 4d 10             	decl   0x10(%ebp)
  800c7f:	8b 45 10             	mov    0x10(%ebp),%eax
  800c82:	48                   	dec    %eax
  800c83:	8a 00                	mov    (%eax),%al
  800c85:	3c 25                	cmp    $0x25,%al
  800c87:	75 f3                	jne    800c7c <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800c89:	90                   	nop
		}
	}
  800c8a:	e9 35 fc ff ff       	jmp    8008c4 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800c8f:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800c90:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800c93:	5b                   	pop    %ebx
  800c94:	5e                   	pop    %esi
  800c95:	5d                   	pop    %ebp
  800c96:	c3                   	ret    

00800c97 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800c97:	55                   	push   %ebp
  800c98:	89 e5                	mov    %esp,%ebp
  800c9a:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800c9d:	8d 45 10             	lea    0x10(%ebp),%eax
  800ca0:	83 c0 04             	add    $0x4,%eax
  800ca3:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800ca6:	8b 45 10             	mov    0x10(%ebp),%eax
  800ca9:	ff 75 f4             	pushl  -0xc(%ebp)
  800cac:	50                   	push   %eax
  800cad:	ff 75 0c             	pushl  0xc(%ebp)
  800cb0:	ff 75 08             	pushl  0x8(%ebp)
  800cb3:	e8 04 fc ff ff       	call   8008bc <vprintfmt>
  800cb8:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800cbb:	90                   	nop
  800cbc:	c9                   	leave  
  800cbd:	c3                   	ret    

00800cbe <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800cbe:	55                   	push   %ebp
  800cbf:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800cc1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cc4:	8b 40 08             	mov    0x8(%eax),%eax
  800cc7:	8d 50 01             	lea    0x1(%eax),%edx
  800cca:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ccd:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800cd0:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cd3:	8b 10                	mov    (%eax),%edx
  800cd5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cd8:	8b 40 04             	mov    0x4(%eax),%eax
  800cdb:	39 c2                	cmp    %eax,%edx
  800cdd:	73 12                	jae    800cf1 <sprintputch+0x33>
		*b->buf++ = ch;
  800cdf:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ce2:	8b 00                	mov    (%eax),%eax
  800ce4:	8d 48 01             	lea    0x1(%eax),%ecx
  800ce7:	8b 55 0c             	mov    0xc(%ebp),%edx
  800cea:	89 0a                	mov    %ecx,(%edx)
  800cec:	8b 55 08             	mov    0x8(%ebp),%edx
  800cef:	88 10                	mov    %dl,(%eax)
}
  800cf1:	90                   	nop
  800cf2:	5d                   	pop    %ebp
  800cf3:	c3                   	ret    

00800cf4 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800cf4:	55                   	push   %ebp
  800cf5:	89 e5                	mov    %esp,%ebp
  800cf7:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800cfa:	8b 45 08             	mov    0x8(%ebp),%eax
  800cfd:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800d00:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d03:	8d 50 ff             	lea    -0x1(%eax),%edx
  800d06:	8b 45 08             	mov    0x8(%ebp),%eax
  800d09:	01 d0                	add    %edx,%eax
  800d0b:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d0e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800d15:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800d19:	74 06                	je     800d21 <vsnprintf+0x2d>
  800d1b:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800d1f:	7f 07                	jg     800d28 <vsnprintf+0x34>
		return -E_INVAL;
  800d21:	b8 03 00 00 00       	mov    $0x3,%eax
  800d26:	eb 20                	jmp    800d48 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800d28:	ff 75 14             	pushl  0x14(%ebp)
  800d2b:	ff 75 10             	pushl  0x10(%ebp)
  800d2e:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800d31:	50                   	push   %eax
  800d32:	68 be 0c 80 00       	push   $0x800cbe
  800d37:	e8 80 fb ff ff       	call   8008bc <vprintfmt>
  800d3c:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800d3f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800d42:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800d45:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800d48:	c9                   	leave  
  800d49:	c3                   	ret    

00800d4a <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800d4a:	55                   	push   %ebp
  800d4b:	89 e5                	mov    %esp,%ebp
  800d4d:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800d50:	8d 45 10             	lea    0x10(%ebp),%eax
  800d53:	83 c0 04             	add    $0x4,%eax
  800d56:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800d59:	8b 45 10             	mov    0x10(%ebp),%eax
  800d5c:	ff 75 f4             	pushl  -0xc(%ebp)
  800d5f:	50                   	push   %eax
  800d60:	ff 75 0c             	pushl  0xc(%ebp)
  800d63:	ff 75 08             	pushl  0x8(%ebp)
  800d66:	e8 89 ff ff ff       	call   800cf4 <vsnprintf>
  800d6b:	83 c4 10             	add    $0x10,%esp
  800d6e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800d71:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d74:	c9                   	leave  
  800d75:	c3                   	ret    

00800d76 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800d76:	55                   	push   %ebp
  800d77:	89 e5                	mov    %esp,%ebp
  800d79:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800d7c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d83:	eb 06                	jmp    800d8b <strlen+0x15>
		n++;
  800d85:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800d88:	ff 45 08             	incl   0x8(%ebp)
  800d8b:	8b 45 08             	mov    0x8(%ebp),%eax
  800d8e:	8a 00                	mov    (%eax),%al
  800d90:	84 c0                	test   %al,%al
  800d92:	75 f1                	jne    800d85 <strlen+0xf>
		n++;
	return n;
  800d94:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d97:	c9                   	leave  
  800d98:	c3                   	ret    

00800d99 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800d99:	55                   	push   %ebp
  800d9a:	89 e5                	mov    %esp,%ebp
  800d9c:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800d9f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800da6:	eb 09                	jmp    800db1 <strnlen+0x18>
		n++;
  800da8:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800dab:	ff 45 08             	incl   0x8(%ebp)
  800dae:	ff 4d 0c             	decl   0xc(%ebp)
  800db1:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800db5:	74 09                	je     800dc0 <strnlen+0x27>
  800db7:	8b 45 08             	mov    0x8(%ebp),%eax
  800dba:	8a 00                	mov    (%eax),%al
  800dbc:	84 c0                	test   %al,%al
  800dbe:	75 e8                	jne    800da8 <strnlen+0xf>
		n++;
	return n;
  800dc0:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800dc3:	c9                   	leave  
  800dc4:	c3                   	ret    

00800dc5 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800dc5:	55                   	push   %ebp
  800dc6:	89 e5                	mov    %esp,%ebp
  800dc8:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800dcb:	8b 45 08             	mov    0x8(%ebp),%eax
  800dce:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800dd1:	90                   	nop
  800dd2:	8b 45 08             	mov    0x8(%ebp),%eax
  800dd5:	8d 50 01             	lea    0x1(%eax),%edx
  800dd8:	89 55 08             	mov    %edx,0x8(%ebp)
  800ddb:	8b 55 0c             	mov    0xc(%ebp),%edx
  800dde:	8d 4a 01             	lea    0x1(%edx),%ecx
  800de1:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800de4:	8a 12                	mov    (%edx),%dl
  800de6:	88 10                	mov    %dl,(%eax)
  800de8:	8a 00                	mov    (%eax),%al
  800dea:	84 c0                	test   %al,%al
  800dec:	75 e4                	jne    800dd2 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800dee:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800df1:	c9                   	leave  
  800df2:	c3                   	ret    

00800df3 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800df3:	55                   	push   %ebp
  800df4:	89 e5                	mov    %esp,%ebp
  800df6:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800df9:	8b 45 08             	mov    0x8(%ebp),%eax
  800dfc:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800dff:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800e06:	eb 1f                	jmp    800e27 <strncpy+0x34>
		*dst++ = *src;
  800e08:	8b 45 08             	mov    0x8(%ebp),%eax
  800e0b:	8d 50 01             	lea    0x1(%eax),%edx
  800e0e:	89 55 08             	mov    %edx,0x8(%ebp)
  800e11:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e14:	8a 12                	mov    (%edx),%dl
  800e16:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800e18:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e1b:	8a 00                	mov    (%eax),%al
  800e1d:	84 c0                	test   %al,%al
  800e1f:	74 03                	je     800e24 <strncpy+0x31>
			src++;
  800e21:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800e24:	ff 45 fc             	incl   -0x4(%ebp)
  800e27:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e2a:	3b 45 10             	cmp    0x10(%ebp),%eax
  800e2d:	72 d9                	jb     800e08 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800e2f:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800e32:	c9                   	leave  
  800e33:	c3                   	ret    

00800e34 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800e34:	55                   	push   %ebp
  800e35:	89 e5                	mov    %esp,%ebp
  800e37:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800e3a:	8b 45 08             	mov    0x8(%ebp),%eax
  800e3d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800e40:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e44:	74 30                	je     800e76 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800e46:	eb 16                	jmp    800e5e <strlcpy+0x2a>
			*dst++ = *src++;
  800e48:	8b 45 08             	mov    0x8(%ebp),%eax
  800e4b:	8d 50 01             	lea    0x1(%eax),%edx
  800e4e:	89 55 08             	mov    %edx,0x8(%ebp)
  800e51:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e54:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e57:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800e5a:	8a 12                	mov    (%edx),%dl
  800e5c:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800e5e:	ff 4d 10             	decl   0x10(%ebp)
  800e61:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e65:	74 09                	je     800e70 <strlcpy+0x3c>
  800e67:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e6a:	8a 00                	mov    (%eax),%al
  800e6c:	84 c0                	test   %al,%al
  800e6e:	75 d8                	jne    800e48 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800e70:	8b 45 08             	mov    0x8(%ebp),%eax
  800e73:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800e76:	8b 55 08             	mov    0x8(%ebp),%edx
  800e79:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e7c:	29 c2                	sub    %eax,%edx
  800e7e:	89 d0                	mov    %edx,%eax
}
  800e80:	c9                   	leave  
  800e81:	c3                   	ret    

00800e82 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800e82:	55                   	push   %ebp
  800e83:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800e85:	eb 06                	jmp    800e8d <strcmp+0xb>
		p++, q++;
  800e87:	ff 45 08             	incl   0x8(%ebp)
  800e8a:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800e8d:	8b 45 08             	mov    0x8(%ebp),%eax
  800e90:	8a 00                	mov    (%eax),%al
  800e92:	84 c0                	test   %al,%al
  800e94:	74 0e                	je     800ea4 <strcmp+0x22>
  800e96:	8b 45 08             	mov    0x8(%ebp),%eax
  800e99:	8a 10                	mov    (%eax),%dl
  800e9b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e9e:	8a 00                	mov    (%eax),%al
  800ea0:	38 c2                	cmp    %al,%dl
  800ea2:	74 e3                	je     800e87 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800ea4:	8b 45 08             	mov    0x8(%ebp),%eax
  800ea7:	8a 00                	mov    (%eax),%al
  800ea9:	0f b6 d0             	movzbl %al,%edx
  800eac:	8b 45 0c             	mov    0xc(%ebp),%eax
  800eaf:	8a 00                	mov    (%eax),%al
  800eb1:	0f b6 c0             	movzbl %al,%eax
  800eb4:	29 c2                	sub    %eax,%edx
  800eb6:	89 d0                	mov    %edx,%eax
}
  800eb8:	5d                   	pop    %ebp
  800eb9:	c3                   	ret    

00800eba <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800eba:	55                   	push   %ebp
  800ebb:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800ebd:	eb 09                	jmp    800ec8 <strncmp+0xe>
		n--, p++, q++;
  800ebf:	ff 4d 10             	decl   0x10(%ebp)
  800ec2:	ff 45 08             	incl   0x8(%ebp)
  800ec5:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800ec8:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ecc:	74 17                	je     800ee5 <strncmp+0x2b>
  800ece:	8b 45 08             	mov    0x8(%ebp),%eax
  800ed1:	8a 00                	mov    (%eax),%al
  800ed3:	84 c0                	test   %al,%al
  800ed5:	74 0e                	je     800ee5 <strncmp+0x2b>
  800ed7:	8b 45 08             	mov    0x8(%ebp),%eax
  800eda:	8a 10                	mov    (%eax),%dl
  800edc:	8b 45 0c             	mov    0xc(%ebp),%eax
  800edf:	8a 00                	mov    (%eax),%al
  800ee1:	38 c2                	cmp    %al,%dl
  800ee3:	74 da                	je     800ebf <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800ee5:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ee9:	75 07                	jne    800ef2 <strncmp+0x38>
		return 0;
  800eeb:	b8 00 00 00 00       	mov    $0x0,%eax
  800ef0:	eb 14                	jmp    800f06 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800ef2:	8b 45 08             	mov    0x8(%ebp),%eax
  800ef5:	8a 00                	mov    (%eax),%al
  800ef7:	0f b6 d0             	movzbl %al,%edx
  800efa:	8b 45 0c             	mov    0xc(%ebp),%eax
  800efd:	8a 00                	mov    (%eax),%al
  800eff:	0f b6 c0             	movzbl %al,%eax
  800f02:	29 c2                	sub    %eax,%edx
  800f04:	89 d0                	mov    %edx,%eax
}
  800f06:	5d                   	pop    %ebp
  800f07:	c3                   	ret    

00800f08 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800f08:	55                   	push   %ebp
  800f09:	89 e5                	mov    %esp,%ebp
  800f0b:	83 ec 04             	sub    $0x4,%esp
  800f0e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f11:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800f14:	eb 12                	jmp    800f28 <strchr+0x20>
		if (*s == c)
  800f16:	8b 45 08             	mov    0x8(%ebp),%eax
  800f19:	8a 00                	mov    (%eax),%al
  800f1b:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800f1e:	75 05                	jne    800f25 <strchr+0x1d>
			return (char *) s;
  800f20:	8b 45 08             	mov    0x8(%ebp),%eax
  800f23:	eb 11                	jmp    800f36 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800f25:	ff 45 08             	incl   0x8(%ebp)
  800f28:	8b 45 08             	mov    0x8(%ebp),%eax
  800f2b:	8a 00                	mov    (%eax),%al
  800f2d:	84 c0                	test   %al,%al
  800f2f:	75 e5                	jne    800f16 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800f31:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800f36:	c9                   	leave  
  800f37:	c3                   	ret    

00800f38 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800f38:	55                   	push   %ebp
  800f39:	89 e5                	mov    %esp,%ebp
  800f3b:	83 ec 04             	sub    $0x4,%esp
  800f3e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f41:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800f44:	eb 0d                	jmp    800f53 <strfind+0x1b>
		if (*s == c)
  800f46:	8b 45 08             	mov    0x8(%ebp),%eax
  800f49:	8a 00                	mov    (%eax),%al
  800f4b:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800f4e:	74 0e                	je     800f5e <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800f50:	ff 45 08             	incl   0x8(%ebp)
  800f53:	8b 45 08             	mov    0x8(%ebp),%eax
  800f56:	8a 00                	mov    (%eax),%al
  800f58:	84 c0                	test   %al,%al
  800f5a:	75 ea                	jne    800f46 <strfind+0xe>
  800f5c:	eb 01                	jmp    800f5f <strfind+0x27>
		if (*s == c)
			break;
  800f5e:	90                   	nop
	return (char *) s;
  800f5f:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f62:	c9                   	leave  
  800f63:	c3                   	ret    

00800f64 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800f64:	55                   	push   %ebp
  800f65:	89 e5                	mov    %esp,%ebp
  800f67:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800f6a:	8b 45 08             	mov    0x8(%ebp),%eax
  800f6d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800f70:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f74:	76 63                	jbe    800fd9 <memset+0x75>
		uint64 data_block = c;
  800f76:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f79:	99                   	cltd   
  800f7a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800f7d:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800f80:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f83:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f86:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800f8a:	c1 e0 08             	shl    $0x8,%eax
  800f8d:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f90:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800f93:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f96:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f99:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800f9d:	c1 e0 10             	shl    $0x10,%eax
  800fa0:	09 45 f0             	or     %eax,-0x10(%ebp)
  800fa3:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800fa6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fa9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fac:	89 c2                	mov    %eax,%edx
  800fae:	b8 00 00 00 00       	mov    $0x0,%eax
  800fb3:	09 45 f0             	or     %eax,-0x10(%ebp)
  800fb6:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800fb9:	eb 18                	jmp    800fd3 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800fbb:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800fbe:	8d 41 08             	lea    0x8(%ecx),%eax
  800fc1:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800fc4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fc7:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fca:	89 01                	mov    %eax,(%ecx)
  800fcc:	89 51 04             	mov    %edx,0x4(%ecx)
  800fcf:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800fd3:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800fd7:	77 e2                	ja     800fbb <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800fd9:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fdd:	74 23                	je     801002 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800fdf:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fe2:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800fe5:	eb 0e                	jmp    800ff5 <memset+0x91>
			*p8++ = (uint8)c;
  800fe7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800fea:	8d 50 01             	lea    0x1(%eax),%edx
  800fed:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800ff0:	8b 55 0c             	mov    0xc(%ebp),%edx
  800ff3:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800ff5:	8b 45 10             	mov    0x10(%ebp),%eax
  800ff8:	8d 50 ff             	lea    -0x1(%eax),%edx
  800ffb:	89 55 10             	mov    %edx,0x10(%ebp)
  800ffe:	85 c0                	test   %eax,%eax
  801000:	75 e5                	jne    800fe7 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  801002:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801005:	c9                   	leave  
  801006:	c3                   	ret    

00801007 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  801007:	55                   	push   %ebp
  801008:	89 e5                	mov    %esp,%ebp
  80100a:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  80100d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801010:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  801013:	8b 45 08             	mov    0x8(%ebp),%eax
  801016:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  801019:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80101d:	76 24                	jbe    801043 <memcpy+0x3c>
		while(n >= 8){
  80101f:	eb 1c                	jmp    80103d <memcpy+0x36>
			*d64 = *s64;
  801021:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801024:	8b 50 04             	mov    0x4(%eax),%edx
  801027:	8b 00                	mov    (%eax),%eax
  801029:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80102c:	89 01                	mov    %eax,(%ecx)
  80102e:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  801031:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  801035:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  801039:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  80103d:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801041:	77 de                	ja     801021 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  801043:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801047:	74 31                	je     80107a <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  801049:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80104c:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  80104f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801052:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  801055:	eb 16                	jmp    80106d <memcpy+0x66>
			*d8++ = *s8++;
  801057:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80105a:	8d 50 01             	lea    0x1(%eax),%edx
  80105d:	89 55 f0             	mov    %edx,-0x10(%ebp)
  801060:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801063:	8d 4a 01             	lea    0x1(%edx),%ecx
  801066:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  801069:	8a 12                	mov    (%edx),%dl
  80106b:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  80106d:	8b 45 10             	mov    0x10(%ebp),%eax
  801070:	8d 50 ff             	lea    -0x1(%eax),%edx
  801073:	89 55 10             	mov    %edx,0x10(%ebp)
  801076:	85 c0                	test   %eax,%eax
  801078:	75 dd                	jne    801057 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  80107a:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80107d:	c9                   	leave  
  80107e:	c3                   	ret    

0080107f <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  80107f:	55                   	push   %ebp
  801080:	89 e5                	mov    %esp,%ebp
  801082:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  801085:	8b 45 0c             	mov    0xc(%ebp),%eax
  801088:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  80108b:	8b 45 08             	mov    0x8(%ebp),%eax
  80108e:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801091:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801094:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801097:	73 50                	jae    8010e9 <memmove+0x6a>
  801099:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80109c:	8b 45 10             	mov    0x10(%ebp),%eax
  80109f:	01 d0                	add    %edx,%eax
  8010a1:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8010a4:	76 43                	jbe    8010e9 <memmove+0x6a>
		s += n;
  8010a6:	8b 45 10             	mov    0x10(%ebp),%eax
  8010a9:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  8010ac:	8b 45 10             	mov    0x10(%ebp),%eax
  8010af:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  8010b2:	eb 10                	jmp    8010c4 <memmove+0x45>
			*--d = *--s;
  8010b4:	ff 4d f8             	decl   -0x8(%ebp)
  8010b7:	ff 4d fc             	decl   -0x4(%ebp)
  8010ba:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010bd:	8a 10                	mov    (%eax),%dl
  8010bf:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010c2:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8010c4:	8b 45 10             	mov    0x10(%ebp),%eax
  8010c7:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010ca:	89 55 10             	mov    %edx,0x10(%ebp)
  8010cd:	85 c0                	test   %eax,%eax
  8010cf:	75 e3                	jne    8010b4 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  8010d1:	eb 23                	jmp    8010f6 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  8010d3:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010d6:	8d 50 01             	lea    0x1(%eax),%edx
  8010d9:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8010dc:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8010df:	8d 4a 01             	lea    0x1(%edx),%ecx
  8010e2:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8010e5:	8a 12                	mov    (%edx),%dl
  8010e7:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8010e9:	8b 45 10             	mov    0x10(%ebp),%eax
  8010ec:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010ef:	89 55 10             	mov    %edx,0x10(%ebp)
  8010f2:	85 c0                	test   %eax,%eax
  8010f4:	75 dd                	jne    8010d3 <memmove+0x54>
			*d++ = *s++;

	return dst;
  8010f6:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8010f9:	c9                   	leave  
  8010fa:	c3                   	ret    

008010fb <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  8010fb:	55                   	push   %ebp
  8010fc:	89 e5                	mov    %esp,%ebp
  8010fe:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  801101:	8b 45 08             	mov    0x8(%ebp),%eax
  801104:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  801107:	8b 45 0c             	mov    0xc(%ebp),%eax
  80110a:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  80110d:	eb 2a                	jmp    801139 <memcmp+0x3e>
		if (*s1 != *s2)
  80110f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801112:	8a 10                	mov    (%eax),%dl
  801114:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801117:	8a 00                	mov    (%eax),%al
  801119:	38 c2                	cmp    %al,%dl
  80111b:	74 16                	je     801133 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  80111d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801120:	8a 00                	mov    (%eax),%al
  801122:	0f b6 d0             	movzbl %al,%edx
  801125:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801128:	8a 00                	mov    (%eax),%al
  80112a:	0f b6 c0             	movzbl %al,%eax
  80112d:	29 c2                	sub    %eax,%edx
  80112f:	89 d0                	mov    %edx,%eax
  801131:	eb 18                	jmp    80114b <memcmp+0x50>
		s1++, s2++;
  801133:	ff 45 fc             	incl   -0x4(%ebp)
  801136:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801139:	8b 45 10             	mov    0x10(%ebp),%eax
  80113c:	8d 50 ff             	lea    -0x1(%eax),%edx
  80113f:	89 55 10             	mov    %edx,0x10(%ebp)
  801142:	85 c0                	test   %eax,%eax
  801144:	75 c9                	jne    80110f <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  801146:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80114b:	c9                   	leave  
  80114c:	c3                   	ret    

0080114d <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  80114d:	55                   	push   %ebp
  80114e:	89 e5                	mov    %esp,%ebp
  801150:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  801153:	8b 55 08             	mov    0x8(%ebp),%edx
  801156:	8b 45 10             	mov    0x10(%ebp),%eax
  801159:	01 d0                	add    %edx,%eax
  80115b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  80115e:	eb 15                	jmp    801175 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801160:	8b 45 08             	mov    0x8(%ebp),%eax
  801163:	8a 00                	mov    (%eax),%al
  801165:	0f b6 d0             	movzbl %al,%edx
  801168:	8b 45 0c             	mov    0xc(%ebp),%eax
  80116b:	0f b6 c0             	movzbl %al,%eax
  80116e:	39 c2                	cmp    %eax,%edx
  801170:	74 0d                	je     80117f <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  801172:	ff 45 08             	incl   0x8(%ebp)
  801175:	8b 45 08             	mov    0x8(%ebp),%eax
  801178:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80117b:	72 e3                	jb     801160 <memfind+0x13>
  80117d:	eb 01                	jmp    801180 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  80117f:	90                   	nop
	return (void *) s;
  801180:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801183:	c9                   	leave  
  801184:	c3                   	ret    

00801185 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  801185:	55                   	push   %ebp
  801186:	89 e5                	mov    %esp,%ebp
  801188:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  80118b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801192:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801199:	eb 03                	jmp    80119e <strtol+0x19>
		s++;
  80119b:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80119e:	8b 45 08             	mov    0x8(%ebp),%eax
  8011a1:	8a 00                	mov    (%eax),%al
  8011a3:	3c 20                	cmp    $0x20,%al
  8011a5:	74 f4                	je     80119b <strtol+0x16>
  8011a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8011aa:	8a 00                	mov    (%eax),%al
  8011ac:	3c 09                	cmp    $0x9,%al
  8011ae:	74 eb                	je     80119b <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  8011b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8011b3:	8a 00                	mov    (%eax),%al
  8011b5:	3c 2b                	cmp    $0x2b,%al
  8011b7:	75 05                	jne    8011be <strtol+0x39>
		s++;
  8011b9:	ff 45 08             	incl   0x8(%ebp)
  8011bc:	eb 13                	jmp    8011d1 <strtol+0x4c>
	else if (*s == '-')
  8011be:	8b 45 08             	mov    0x8(%ebp),%eax
  8011c1:	8a 00                	mov    (%eax),%al
  8011c3:	3c 2d                	cmp    $0x2d,%al
  8011c5:	75 0a                	jne    8011d1 <strtol+0x4c>
		s++, neg = 1;
  8011c7:	ff 45 08             	incl   0x8(%ebp)
  8011ca:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  8011d1:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011d5:	74 06                	je     8011dd <strtol+0x58>
  8011d7:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8011db:	75 20                	jne    8011fd <strtol+0x78>
  8011dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8011e0:	8a 00                	mov    (%eax),%al
  8011e2:	3c 30                	cmp    $0x30,%al
  8011e4:	75 17                	jne    8011fd <strtol+0x78>
  8011e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8011e9:	40                   	inc    %eax
  8011ea:	8a 00                	mov    (%eax),%al
  8011ec:	3c 78                	cmp    $0x78,%al
  8011ee:	75 0d                	jne    8011fd <strtol+0x78>
		s += 2, base = 16;
  8011f0:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  8011f4:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  8011fb:	eb 28                	jmp    801225 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  8011fd:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801201:	75 15                	jne    801218 <strtol+0x93>
  801203:	8b 45 08             	mov    0x8(%ebp),%eax
  801206:	8a 00                	mov    (%eax),%al
  801208:	3c 30                	cmp    $0x30,%al
  80120a:	75 0c                	jne    801218 <strtol+0x93>
		s++, base = 8;
  80120c:	ff 45 08             	incl   0x8(%ebp)
  80120f:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801216:	eb 0d                	jmp    801225 <strtol+0xa0>
	else if (base == 0)
  801218:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80121c:	75 07                	jne    801225 <strtol+0xa0>
		base = 10;
  80121e:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801225:	8b 45 08             	mov    0x8(%ebp),%eax
  801228:	8a 00                	mov    (%eax),%al
  80122a:	3c 2f                	cmp    $0x2f,%al
  80122c:	7e 19                	jle    801247 <strtol+0xc2>
  80122e:	8b 45 08             	mov    0x8(%ebp),%eax
  801231:	8a 00                	mov    (%eax),%al
  801233:	3c 39                	cmp    $0x39,%al
  801235:	7f 10                	jg     801247 <strtol+0xc2>
			dig = *s - '0';
  801237:	8b 45 08             	mov    0x8(%ebp),%eax
  80123a:	8a 00                	mov    (%eax),%al
  80123c:	0f be c0             	movsbl %al,%eax
  80123f:	83 e8 30             	sub    $0x30,%eax
  801242:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801245:	eb 42                	jmp    801289 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801247:	8b 45 08             	mov    0x8(%ebp),%eax
  80124a:	8a 00                	mov    (%eax),%al
  80124c:	3c 60                	cmp    $0x60,%al
  80124e:	7e 19                	jle    801269 <strtol+0xe4>
  801250:	8b 45 08             	mov    0x8(%ebp),%eax
  801253:	8a 00                	mov    (%eax),%al
  801255:	3c 7a                	cmp    $0x7a,%al
  801257:	7f 10                	jg     801269 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801259:	8b 45 08             	mov    0x8(%ebp),%eax
  80125c:	8a 00                	mov    (%eax),%al
  80125e:	0f be c0             	movsbl %al,%eax
  801261:	83 e8 57             	sub    $0x57,%eax
  801264:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801267:	eb 20                	jmp    801289 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801269:	8b 45 08             	mov    0x8(%ebp),%eax
  80126c:	8a 00                	mov    (%eax),%al
  80126e:	3c 40                	cmp    $0x40,%al
  801270:	7e 39                	jle    8012ab <strtol+0x126>
  801272:	8b 45 08             	mov    0x8(%ebp),%eax
  801275:	8a 00                	mov    (%eax),%al
  801277:	3c 5a                	cmp    $0x5a,%al
  801279:	7f 30                	jg     8012ab <strtol+0x126>
			dig = *s - 'A' + 10;
  80127b:	8b 45 08             	mov    0x8(%ebp),%eax
  80127e:	8a 00                	mov    (%eax),%al
  801280:	0f be c0             	movsbl %al,%eax
  801283:	83 e8 37             	sub    $0x37,%eax
  801286:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801289:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80128c:	3b 45 10             	cmp    0x10(%ebp),%eax
  80128f:	7d 19                	jge    8012aa <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801291:	ff 45 08             	incl   0x8(%ebp)
  801294:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801297:	0f af 45 10          	imul   0x10(%ebp),%eax
  80129b:	89 c2                	mov    %eax,%edx
  80129d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8012a0:	01 d0                	add    %edx,%eax
  8012a2:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  8012a5:	e9 7b ff ff ff       	jmp    801225 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  8012aa:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  8012ab:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8012af:	74 08                	je     8012b9 <strtol+0x134>
		*endptr = (char *) s;
  8012b1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012b4:	8b 55 08             	mov    0x8(%ebp),%edx
  8012b7:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  8012b9:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8012bd:	74 07                	je     8012c6 <strtol+0x141>
  8012bf:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012c2:	f7 d8                	neg    %eax
  8012c4:	eb 03                	jmp    8012c9 <strtol+0x144>
  8012c6:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8012c9:	c9                   	leave  
  8012ca:	c3                   	ret    

008012cb <ltostr>:

void
ltostr(long value, char *str)
{
  8012cb:	55                   	push   %ebp
  8012cc:	89 e5                	mov    %esp,%ebp
  8012ce:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  8012d1:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  8012d8:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8012df:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8012e3:	79 13                	jns    8012f8 <ltostr+0x2d>
	{
		neg = 1;
  8012e5:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  8012ec:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012ef:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  8012f2:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  8012f5:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  8012f8:	8b 45 08             	mov    0x8(%ebp),%eax
  8012fb:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801300:	99                   	cltd   
  801301:	f7 f9                	idiv   %ecx
  801303:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801306:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801309:	8d 50 01             	lea    0x1(%eax),%edx
  80130c:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80130f:	89 c2                	mov    %eax,%edx
  801311:	8b 45 0c             	mov    0xc(%ebp),%eax
  801314:	01 d0                	add    %edx,%eax
  801316:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801319:	83 c2 30             	add    $0x30,%edx
  80131c:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  80131e:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801321:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801326:	f7 e9                	imul   %ecx
  801328:	c1 fa 02             	sar    $0x2,%edx
  80132b:	89 c8                	mov    %ecx,%eax
  80132d:	c1 f8 1f             	sar    $0x1f,%eax
  801330:	29 c2                	sub    %eax,%edx
  801332:	89 d0                	mov    %edx,%eax
  801334:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801337:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80133b:	75 bb                	jne    8012f8 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  80133d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801344:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801347:	48                   	dec    %eax
  801348:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  80134b:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80134f:	74 3d                	je     80138e <ltostr+0xc3>
		start = 1 ;
  801351:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801358:	eb 34                	jmp    80138e <ltostr+0xc3>
	{
		char tmp = str[start] ;
  80135a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80135d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801360:	01 d0                	add    %edx,%eax
  801362:	8a 00                	mov    (%eax),%al
  801364:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801367:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80136a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80136d:	01 c2                	add    %eax,%edx
  80136f:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801372:	8b 45 0c             	mov    0xc(%ebp),%eax
  801375:	01 c8                	add    %ecx,%eax
  801377:	8a 00                	mov    (%eax),%al
  801379:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  80137b:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80137e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801381:	01 c2                	add    %eax,%edx
  801383:	8a 45 eb             	mov    -0x15(%ebp),%al
  801386:	88 02                	mov    %al,(%edx)
		start++ ;
  801388:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  80138b:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  80138e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801391:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801394:	7c c4                	jl     80135a <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801396:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801399:	8b 45 0c             	mov    0xc(%ebp),%eax
  80139c:	01 d0                	add    %edx,%eax
  80139e:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  8013a1:	90                   	nop
  8013a2:	c9                   	leave  
  8013a3:	c3                   	ret    

008013a4 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  8013a4:	55                   	push   %ebp
  8013a5:	89 e5                	mov    %esp,%ebp
  8013a7:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  8013aa:	ff 75 08             	pushl  0x8(%ebp)
  8013ad:	e8 c4 f9 ff ff       	call   800d76 <strlen>
  8013b2:	83 c4 04             	add    $0x4,%esp
  8013b5:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  8013b8:	ff 75 0c             	pushl  0xc(%ebp)
  8013bb:	e8 b6 f9 ff ff       	call   800d76 <strlen>
  8013c0:	83 c4 04             	add    $0x4,%esp
  8013c3:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  8013c6:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8013cd:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8013d4:	eb 17                	jmp    8013ed <strcconcat+0x49>
		final[s] = str1[s] ;
  8013d6:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8013d9:	8b 45 10             	mov    0x10(%ebp),%eax
  8013dc:	01 c2                	add    %eax,%edx
  8013de:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8013e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8013e4:	01 c8                	add    %ecx,%eax
  8013e6:	8a 00                	mov    (%eax),%al
  8013e8:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  8013ea:	ff 45 fc             	incl   -0x4(%ebp)
  8013ed:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8013f0:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8013f3:	7c e1                	jl     8013d6 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  8013f5:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  8013fc:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801403:	eb 1f                	jmp    801424 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801405:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801408:	8d 50 01             	lea    0x1(%eax),%edx
  80140b:	89 55 fc             	mov    %edx,-0x4(%ebp)
  80140e:	89 c2                	mov    %eax,%edx
  801410:	8b 45 10             	mov    0x10(%ebp),%eax
  801413:	01 c2                	add    %eax,%edx
  801415:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801418:	8b 45 0c             	mov    0xc(%ebp),%eax
  80141b:	01 c8                	add    %ecx,%eax
  80141d:	8a 00                	mov    (%eax),%al
  80141f:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801421:	ff 45 f8             	incl   -0x8(%ebp)
  801424:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801427:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80142a:	7c d9                	jl     801405 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  80142c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80142f:	8b 45 10             	mov    0x10(%ebp),%eax
  801432:	01 d0                	add    %edx,%eax
  801434:	c6 00 00             	movb   $0x0,(%eax)
}
  801437:	90                   	nop
  801438:	c9                   	leave  
  801439:	c3                   	ret    

0080143a <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  80143a:	55                   	push   %ebp
  80143b:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  80143d:	8b 45 14             	mov    0x14(%ebp),%eax
  801440:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801446:	8b 45 14             	mov    0x14(%ebp),%eax
  801449:	8b 00                	mov    (%eax),%eax
  80144b:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801452:	8b 45 10             	mov    0x10(%ebp),%eax
  801455:	01 d0                	add    %edx,%eax
  801457:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  80145d:	eb 0c                	jmp    80146b <strsplit+0x31>
			*string++ = 0;
  80145f:	8b 45 08             	mov    0x8(%ebp),%eax
  801462:	8d 50 01             	lea    0x1(%eax),%edx
  801465:	89 55 08             	mov    %edx,0x8(%ebp)
  801468:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  80146b:	8b 45 08             	mov    0x8(%ebp),%eax
  80146e:	8a 00                	mov    (%eax),%al
  801470:	84 c0                	test   %al,%al
  801472:	74 18                	je     80148c <strsplit+0x52>
  801474:	8b 45 08             	mov    0x8(%ebp),%eax
  801477:	8a 00                	mov    (%eax),%al
  801479:	0f be c0             	movsbl %al,%eax
  80147c:	50                   	push   %eax
  80147d:	ff 75 0c             	pushl  0xc(%ebp)
  801480:	e8 83 fa ff ff       	call   800f08 <strchr>
  801485:	83 c4 08             	add    $0x8,%esp
  801488:	85 c0                	test   %eax,%eax
  80148a:	75 d3                	jne    80145f <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  80148c:	8b 45 08             	mov    0x8(%ebp),%eax
  80148f:	8a 00                	mov    (%eax),%al
  801491:	84 c0                	test   %al,%al
  801493:	74 5a                	je     8014ef <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801495:	8b 45 14             	mov    0x14(%ebp),%eax
  801498:	8b 00                	mov    (%eax),%eax
  80149a:	83 f8 0f             	cmp    $0xf,%eax
  80149d:	75 07                	jne    8014a6 <strsplit+0x6c>
		{
			return 0;
  80149f:	b8 00 00 00 00       	mov    $0x0,%eax
  8014a4:	eb 66                	jmp    80150c <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  8014a6:	8b 45 14             	mov    0x14(%ebp),%eax
  8014a9:	8b 00                	mov    (%eax),%eax
  8014ab:	8d 48 01             	lea    0x1(%eax),%ecx
  8014ae:	8b 55 14             	mov    0x14(%ebp),%edx
  8014b1:	89 0a                	mov    %ecx,(%edx)
  8014b3:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8014ba:	8b 45 10             	mov    0x10(%ebp),%eax
  8014bd:	01 c2                	add    %eax,%edx
  8014bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8014c2:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  8014c4:	eb 03                	jmp    8014c9 <strsplit+0x8f>
			string++;
  8014c6:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  8014c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8014cc:	8a 00                	mov    (%eax),%al
  8014ce:	84 c0                	test   %al,%al
  8014d0:	74 8b                	je     80145d <strsplit+0x23>
  8014d2:	8b 45 08             	mov    0x8(%ebp),%eax
  8014d5:	8a 00                	mov    (%eax),%al
  8014d7:	0f be c0             	movsbl %al,%eax
  8014da:	50                   	push   %eax
  8014db:	ff 75 0c             	pushl  0xc(%ebp)
  8014de:	e8 25 fa ff ff       	call   800f08 <strchr>
  8014e3:	83 c4 08             	add    $0x8,%esp
  8014e6:	85 c0                	test   %eax,%eax
  8014e8:	74 dc                	je     8014c6 <strsplit+0x8c>
			string++;
	}
  8014ea:	e9 6e ff ff ff       	jmp    80145d <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  8014ef:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  8014f0:	8b 45 14             	mov    0x14(%ebp),%eax
  8014f3:	8b 00                	mov    (%eax),%eax
  8014f5:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8014fc:	8b 45 10             	mov    0x10(%ebp),%eax
  8014ff:	01 d0                	add    %edx,%eax
  801501:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801507:	b8 01 00 00 00       	mov    $0x1,%eax
}
  80150c:	c9                   	leave  
  80150d:	c3                   	ret    

0080150e <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  80150e:	55                   	push   %ebp
  80150f:	89 e5                	mov    %esp,%ebp
  801511:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801514:	8b 45 08             	mov    0x8(%ebp),%eax
  801517:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  80151a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801521:	eb 4a                	jmp    80156d <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801523:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801526:	8b 45 08             	mov    0x8(%ebp),%eax
  801529:	01 c2                	add    %eax,%edx
  80152b:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80152e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801531:	01 c8                	add    %ecx,%eax
  801533:	8a 00                	mov    (%eax),%al
  801535:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801537:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80153a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80153d:	01 d0                	add    %edx,%eax
  80153f:	8a 00                	mov    (%eax),%al
  801541:	3c 40                	cmp    $0x40,%al
  801543:	7e 25                	jle    80156a <str2lower+0x5c>
  801545:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801548:	8b 45 0c             	mov    0xc(%ebp),%eax
  80154b:	01 d0                	add    %edx,%eax
  80154d:	8a 00                	mov    (%eax),%al
  80154f:	3c 5a                	cmp    $0x5a,%al
  801551:	7f 17                	jg     80156a <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801553:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801556:	8b 45 08             	mov    0x8(%ebp),%eax
  801559:	01 d0                	add    %edx,%eax
  80155b:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80155e:	8b 55 08             	mov    0x8(%ebp),%edx
  801561:	01 ca                	add    %ecx,%edx
  801563:	8a 12                	mov    (%edx),%dl
  801565:	83 c2 20             	add    $0x20,%edx
  801568:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  80156a:	ff 45 fc             	incl   -0x4(%ebp)
  80156d:	ff 75 0c             	pushl  0xc(%ebp)
  801570:	e8 01 f8 ff ff       	call   800d76 <strlen>
  801575:	83 c4 04             	add    $0x4,%esp
  801578:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80157b:	7f a6                	jg     801523 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  80157d:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801580:	c9                   	leave  
  801581:	c3                   	ret    

00801582 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  801582:	55                   	push   %ebp
  801583:	89 e5                	mov    %esp,%ebp
  801585:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  801588:	a1 10 40 80 00       	mov    0x804010,%eax
  80158d:	85 c0                	test   %eax,%eax
  80158f:	74 2d                	je     8015be <uheap_init+0x3c>
	{
		buddy_init();
  801591:	e8 38 0d 00 00       	call   8022ce <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801596:	e8 e2 0b 00 00       	call   80217d <sys_get_uheap_strategy>
  80159b:	a3 b8 40 98 00       	mov    %eax,0x9840b8
		uheapPageAllocStart = USER_HEAP_START;
  8015a0:	c7 05 a0 41 a0 00 00 	movl   $0x80000000,0xa041a0
  8015a7:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  8015aa:	c7 05 d4 40 a0 00 00 	movl   $0x80000000,0xa040d4
  8015b1:	00 00 80 
		__firstTimeFlag = 0;
  8015b4:	c7 05 10 40 80 00 00 	movl   $0x0,0x804010
  8015bb:	00 00 00 
	}
}
  8015be:	90                   	nop
  8015bf:	c9                   	leave  
  8015c0:	c3                   	ret    

008015c1 <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  8015c1:	55                   	push   %ebp
  8015c2:	89 e5                	mov    %esp,%ebp
  8015c4:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  8015c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8015ca:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  8015cd:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8015d0:	05 00 00 00 80       	add    $0x80000000,%eax
  8015d5:	c1 e8 0c             	shr    $0xc,%eax
  8015d8:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  8015db:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8015de:	c9                   	leave  
  8015df:	c3                   	ret    

008015e0 <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  8015e0:	55                   	push   %ebp
  8015e1:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  8015e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8015e6:	05 00 00 08 00       	add    $0x80000,%eax
  8015eb:	c1 e0 0c             	shl    $0xc,%eax
}
  8015ee:	5d                   	pop    %ebp
  8015ef:	c3                   	ret    

008015f0 <uremgap>:

void uremgap(uint32 curgap)
{
  8015f0:	55                   	push   %ebp
  8015f1:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  8015f3:	8b 45 08             	mov    0x8(%ebp),%eax
  8015f6:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  8015fd:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801602:	74 1d                	je     801621 <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  801604:	8b 45 08             	mov    0x8(%ebp),%eax
  801607:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  80160e:	8b 55 08             	mov    0x8(%ebp),%edx
  801611:	8b 14 95 a0 40 90 00 	mov    0x9040a0(,%edx,4),%edx
  801618:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)
  80161f:	eb 0f                	jmp    801630 <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  801621:	8b 45 08             	mov    0x8(%ebp),%eax
  801624:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  80162b:	a3 0c 40 80 00       	mov    %eax,0x80400c

    if (uprev[curgap] != UMAXXING)
  801630:	8b 45 08             	mov    0x8(%ebp),%eax
  801633:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  80163a:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  80163f:	74 1d                	je     80165e <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  801641:	8b 45 08             	mov    0x8(%ebp),%eax
  801644:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  80164b:	8b 55 08             	mov    0x8(%ebp),%edx
  80164e:	8b 14 95 80 40 88 00 	mov    0x884080(,%edx,4),%edx
  801655:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
  80165c:	eb 0f                	jmp    80166d <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  80165e:	8b 45 08             	mov    0x8(%ebp),%eax
  801661:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801668:	a3 08 40 80 00       	mov    %eax,0x804008

    unext[curgap] = UMAXXING;
  80166d:	8b 45 08             	mov    0x8(%ebp),%eax
  801670:	c7 04 85 80 40 88 00 	movl   $0xa0000000,0x884080(,%eax,4)
  801677:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  80167b:	8b 45 08             	mov    0x8(%ebp),%eax
  80167e:	c7 04 85 a0 40 90 00 	movl   $0xa0000000,0x9040a0(,%eax,4)
  801685:	00 00 00 a0 
}
  801689:	90                   	nop
  80168a:	5d                   	pop    %ebp
  80168b:	c3                   	ret    

0080168c <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  80168c:	55                   	push   %ebp
  80168d:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  80168f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801692:	8b 55 08             	mov    0x8(%ebp),%edx
  801695:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)

    if (idxafter == UMAXXING)
  80169c:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  8016a3:	75 1a                	jne    8016bf <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  8016a5:	8b 15 08 40 80 00    	mov    0x804008,%edx
  8016ab:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016ae:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
        UFirstGap = curgap;
  8016b5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016b8:	a3 08 40 80 00       	mov    %eax,0x804008
  8016bd:	eb 21                	jmp    8016e0 <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  8016bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8016c2:	8b 14 85 80 40 88 00 	mov    0x884080(,%eax,4),%edx
  8016c9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016cc:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
        unext[idxafter] = curgap;
  8016d3:	8b 45 08             	mov    0x8(%ebp),%eax
  8016d6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016d9:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  8016e0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016e3:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  8016ea:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8016ef:	74 16                	je     801707 <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  8016f1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016f4:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  8016fb:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016fe:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)
    else
        ULastGap = curgap;
}
  801705:	eb 08                	jmp    80170f <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  801707:	8b 45 0c             	mov    0xc(%ebp),%eax
  80170a:	a3 0c 40 80 00       	mov    %eax,0x80400c
}
  80170f:	90                   	nop
  801710:	5d                   	pop    %ebp
  801711:	c3                   	ret    

00801712 <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  801712:	55                   	push   %ebp
  801713:	89 e5                	mov    %esp,%ebp
  801715:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  801718:	83 ec 0c             	sub    $0xc,%esp
  80171b:	68 00 10 00 00       	push   $0x1000
  801720:	e8 6a 00 00 00       	call   80178f <malloc>
  801725:	83 c4 10             	add    $0x10,%esp
  801728:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  80172b:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80172f:	75 07                	jne    801738 <create_buddy_space+0x26>
  801731:	b8 00 00 00 00       	mov    $0x0,%eax
  801736:	eb 22                	jmp    80175a <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  801738:	83 ec 0c             	sub    $0xc,%esp
  80173b:	ff 75 f4             	pushl  -0xc(%ebp)
  80173e:	e8 7e fe ff ff       	call   8015c1 <ugetindex>
  801743:	83 c4 10             	add    $0x10,%esp
  801746:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  801749:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80174c:	c7 04 85 c0 40 98 00 	movl   $0x1,0x9840c0(,%eax,4)
  801753:	01 00 00 00 
	return va;
  801757:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  80175a:	c9                   	leave  
  80175b:	c3                   	ret    

0080175c <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  80175c:	55                   	push   %ebp
  80175d:	89 e5                	mov    %esp,%ebp
  80175f:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  801762:	ff 75 08             	pushl  0x8(%ebp)
  801765:	e8 57 fe ff ff       	call   8015c1 <ugetindex>
  80176a:	83 c4 04             	add    $0x4,%esp
  80176d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  801770:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801773:	c7 04 85 c0 40 98 00 	movl   $0x0,0x9840c0(,%eax,4)
  80177a:	00 00 00 00 
	free(va);
  80177e:	83 ec 0c             	sub    $0xc,%esp
  801781:	ff 75 08             	pushl  0x8(%ebp)
  801784:	e8 4c 02 00 00       	call   8019d5 <free>
  801789:	83 c4 10             	add    $0x10,%esp
}
  80178c:	90                   	nop
  80178d:	c9                   	leave  
  80178e:	c3                   	ret    

0080178f <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  80178f:	55                   	push   %ebp
  801790:	89 e5                	mov    %esp,%ebp
  801792:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801795:	e8 e8 fd ff ff       	call   801582 <uheap_init>
	if (size == 0) return NULL ;
  80179a:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80179e:	75 0a                	jne    8017aa <malloc+0x1b>
  8017a0:	b8 00 00 00 00       	mov    $0x0,%eax
  8017a5:	e9 29 02 00 00       	jmp    8019d3 <malloc+0x244>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  8017aa:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  8017b1:	77 13                	ja     8017c6 <malloc+0x37>
  8017b3:	83 ec 0c             	sub    $0xc,%esp
  8017b6:	ff 75 08             	pushl  0x8(%ebp)
  8017b9:	e8 ca 0b 00 00       	call   802388 <alloc_block>
  8017be:	83 c4 10             	add    $0x10,%esp
  8017c1:	e9 0d 02 00 00       	jmp    8019d3 <malloc+0x244>
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  8017c6:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  8017cd:	76 0a                	jbe    8017d9 <malloc+0x4a>
  8017cf:	b8 00 00 00 00       	mov    $0x0,%eax
  8017d4:	e9 fa 01 00 00       	jmp    8019d3 <malloc+0x244>
	size = ROUNDUP(size, PAGE_SIZE);
  8017d9:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  8017e0:	8b 55 08             	mov    0x8(%ebp),%edx
  8017e3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8017e6:	01 d0                	add    %edx,%eax
  8017e8:	48                   	dec    %eax
  8017e9:	89 45 e8             	mov    %eax,-0x18(%ebp)
  8017ec:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8017ef:	ba 00 00 00 00       	mov    $0x0,%edx
  8017f4:	f7 75 ec             	divl   -0x14(%ebp)
  8017f7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8017fa:	29 d0                	sub    %edx,%eax
  8017fc:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 cur, mx = UMAXXING;
  8017ff:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801806:	a1 08 40 80 00       	mov    0x804008,%eax
  80180b:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80180e:	eb 4b                	jmp    80185b <malloc+0xcc>
	{
		if(usz[cur] == size){
  801810:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801813:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  80181a:	3b 45 08             	cmp    0x8(%ebp),%eax
  80181d:	75 08                	jne    801827 <malloc+0x98>
			mx = cur;
  80181f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801822:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  801825:	eb 3d                	jmp    801864 <malloc+0xd5>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  801827:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  80182e:	74 18                	je     801848 <malloc+0xb9>
  801830:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801833:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  80183a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80183d:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801844:	39 c2                	cmp    %eax,%edx
  801846:	73 06                	jae    80184e <malloc+0xbf>
  801848:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80184b:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	size = ROUNDUP(size, PAGE_SIZE);
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  80184e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801851:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801858:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80185b:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801862:	75 ac                	jne    801810 <malloc+0x81>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  801864:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  80186b:	0f 84 a3 00 00 00    	je     801914 <malloc+0x185>
  801871:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801874:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  80187b:	3b 45 08             	cmp    0x8(%ebp),%eax
  80187e:	0f 86 90 00 00 00    	jbe    801914 <malloc+0x185>
		uint32 ret = ugetaddr(mx);
  801884:	83 ec 0c             	sub    $0xc,%esp
  801887:	ff 75 f0             	pushl  -0x10(%ebp)
  80188a:	e8 51 fd ff ff       	call   8015e0 <ugetaddr>
  80188f:	83 c4 10             	add    $0x10,%esp
  801892:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  801895:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801898:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  80189f:	2b 45 08             	sub    0x8(%ebp),%eax
  8018a2:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  8018a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8018a8:	c1 e8 0c             	shr    $0xc,%eax
  8018ab:	89 c2                	mov    %eax,%edx
  8018ad:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018b0:	01 d0                	add    %edx,%eax
  8018b2:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  8018b5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018b8:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  8018bf:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  8018c2:	83 ec 0c             	sub    $0xc,%esp
  8018c5:	ff 75 f0             	pushl  -0x10(%ebp)
  8018c8:	e8 23 fd ff ff       	call   8015f0 <uremgap>
  8018cd:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  8018d0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018d3:	8b 55 08             	mov    0x8(%ebp),%edx
  8018d6:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		usz[newadd] = newsz;
  8018dd:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8018e0:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8018e3:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		uaddgap(prv, newadd);
  8018ea:	83 ec 08             	sub    $0x8,%esp
  8018ed:	ff 75 dc             	pushl  -0x24(%ebp)
  8018f0:	ff 75 d8             	pushl  -0x28(%ebp)
  8018f3:	e8 94 fd ff ff       	call   80168c <uaddgap>
  8018f8:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  8018fb:	83 ec 08             	sub    $0x8,%esp
  8018fe:	ff 75 08             	pushl  0x8(%ebp)
  801901:	ff 75 e4             	pushl  -0x1c(%ebp)
  801904:	e8 a9 09 00 00       	call   8022b2 <sys_allocate_user_mem>
  801909:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  80190c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80190f:	e9 bf 00 00 00       	jmp    8019d3 <malloc+0x244>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  801914:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  80191b:	74 51                	je     80196e <malloc+0x1df>
  80191d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801920:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801927:	3b 45 08             	cmp    0x8(%ebp),%eax
  80192a:	75 42                	jne    80196e <malloc+0x1df>
		uint32 ret = ugetaddr(mx);
  80192c:	83 ec 0c             	sub    $0xc,%esp
  80192f:	ff 75 f0             	pushl  -0x10(%ebp)
  801932:	e8 a9 fc ff ff       	call   8015e0 <ugetaddr>
  801937:	83 c4 10             	add    $0x10,%esp
  80193a:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  80193d:	83 ec 0c             	sub    $0xc,%esp
  801940:	ff 75 f0             	pushl  -0x10(%ebp)
  801943:	e8 a8 fc ff ff       	call   8015f0 <uremgap>
  801948:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  80194b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80194e:	8b 55 08             	mov    0x8(%ebp),%edx
  801951:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		sys_allocate_user_mem(ret, size);
  801958:	83 ec 08             	sub    $0x8,%esp
  80195b:	ff 75 08             	pushl  0x8(%ebp)
  80195e:	ff 75 d4             	pushl  -0x2c(%ebp)
  801961:	e8 4c 09 00 00       	call   8022b2 <sys_allocate_user_mem>
  801966:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801969:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80196c:	eb 65                	jmp    8019d3 <malloc+0x244>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  80196e:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  801973:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801978:	29 c2                	sub    %eax,%edx
  80197a:	89 d0                	mov    %edx,%eax
  80197c:	3b 45 08             	cmp    0x8(%ebp),%eax
  80197f:	73 07                	jae    801988 <malloc+0x1f9>
  801981:	b8 00 00 00 00       	mov    $0x0,%eax
  801986:	eb 4b                	jmp    8019d3 <malloc+0x244>
		uint32 ret = uheapPageAllocBreak;
  801988:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  80198d:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  801990:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801993:	83 ec 0c             	sub    $0xc,%esp
  801996:	50                   	push   %eax
  801997:	e8 25 fc ff ff       	call   8015c1 <ugetindex>
  80199c:	83 c4 10             	add    $0x10,%esp
  80199f:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  8019a2:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8019a5:	8b 55 08             	mov    0x8(%ebp),%edx
  8019a8:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		uheapPageAllocBreak += size;
  8019af:	8b 15 d4 40 a0 00    	mov    0xa040d4,%edx
  8019b5:	8b 45 08             	mov    0x8(%ebp),%eax
  8019b8:	01 d0                	add    %edx,%eax
  8019ba:	a3 d4 40 a0 00       	mov    %eax,0xa040d4
		sys_allocate_user_mem(ret, size);
  8019bf:	83 ec 08             	sub    $0x8,%esp
  8019c2:	ff 75 08             	pushl  0x8(%ebp)
  8019c5:	ff 75 d0             	pushl  -0x30(%ebp)
  8019c8:	e8 e5 08 00 00       	call   8022b2 <sys_allocate_user_mem>
  8019cd:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8019d0:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  8019d3:	c9                   	leave  
  8019d4:	c3                   	ret    

008019d5 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  8019d5:	55                   	push   %ebp
  8019d6:	89 e5                	mov    %esp,%ebp
  8019d8:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  8019db:	8b 45 08             	mov    0x8(%ebp),%eax
  8019de:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8019e1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8019e4:	85 c0                	test   %eax,%eax
  8019e6:	0f 89 fd 01 00 00    	jns    801be9 <free+0x214>
  8019ec:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  8019f1:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  8019f4:	0f 83 ef 01 00 00    	jae    801be9 <free+0x214>
  8019fa:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8019fe:	0f 84 e5 01 00 00    	je     801be9 <free+0x214>
	uint32 index = ugetindex((void*)va);
  801a04:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801a07:	50                   	push   %eax
  801a08:	e8 b4 fb ff ff       	call   8015c1 <ugetindex>
  801a0d:	83 c4 04             	add    $0x4,%esp
  801a10:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  801a13:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a16:	8b 04 85 c0 40 98 00 	mov    0x9840c0(,%eax,4),%eax
  801a1d:	85 c0                	test   %eax,%eax
  801a1f:	74 13                	je     801a34 <free+0x5f>
		free_block(virtual_address);
  801a21:	83 ec 0c             	sub    $0xc,%esp
  801a24:	ff 75 08             	pushl  0x8(%ebp)
  801a27:	e8 12 0e 00 00       	call   80283e <free_block>
  801a2c:	83 c4 10             	add    $0x10,%esp
		return;
  801a2f:	e9 b9 01 00 00       	jmp    801bed <free+0x218>
	}
	uint32 size = usz[index];
  801a34:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a37:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801a3e:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  801a41:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a44:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  801a47:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801a4e:	a1 08 40 80 00       	mov    0x804008,%eax
  801a53:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801a56:	eb 1b                	jmp    801a73 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  801a58:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a5b:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801a5e:	73 1e                	jae    801a7e <free+0xa9>
  801a60:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a63:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801a66:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a69:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801a70:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801a73:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801a7a:	75 dc                	jne    801a58 <free+0x83>
  801a7c:	eb 01                	jmp    801a7f <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  801a7e:	90                   	nop
	}
	uaddgap(insertidx, cur);
  801a7f:	83 ec 08             	sub    $0x8,%esp
  801a82:	ff 75 e0             	pushl  -0x20(%ebp)
  801a85:	ff 75 f0             	pushl  -0x10(%ebp)
  801a88:	e8 ff fb ff ff       	call   80168c <uaddgap>
  801a8d:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  801a90:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a93:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801a9a:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  801a9d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801aa0:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801aa7:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  801aaa:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  801ab1:	74 55                	je     801b08 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  801ab3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ab6:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801abd:	c1 e8 0c             	shr    $0xc,%eax
  801ac0:	89 c2                	mov    %eax,%edx
  801ac2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ac5:	01 d0                	add    %edx,%eax
  801ac7:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801aca:	75 3c                	jne    801b08 <free+0x133>
			usz[cur] += usz[nxt];
  801acc:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801acf:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  801ad6:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801ad9:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801ae0:	01 c2                	add    %eax,%edx
  801ae2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ae5:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
			usz[nxt] = 0;
  801aec:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801aef:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  801af6:	00 00 00 00 
			uremgap(nxt);
  801afa:	83 ec 0c             	sub    $0xc,%esp
  801afd:	ff 75 dc             	pushl  -0x24(%ebp)
  801b00:	e8 eb fa ff ff       	call   8015f0 <uremgap>
  801b05:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  801b08:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  801b0f:	74 5b                	je     801b6c <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  801b11:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b14:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801b1b:	c1 e8 0c             	shr    $0xc,%eax
  801b1e:	89 c2                	mov    %eax,%edx
  801b20:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b23:	01 d0                	add    %edx,%eax
  801b25:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801b28:	75 42                	jne    801b6c <free+0x197>
			usz[prv] += usz[cur];
  801b2a:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b2d:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  801b34:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b37:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801b3e:	01 c2                	add    %eax,%edx
  801b40:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b43:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
			usz[cur] = 0;
  801b4a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b4d:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  801b54:	00 00 00 00 
			uremgap(cur);
  801b58:	83 ec 0c             	sub    $0xc,%esp
  801b5b:	ff 75 e0             	pushl  -0x20(%ebp)
  801b5e:	e8 8d fa ff ff       	call   8015f0 <uremgap>
  801b63:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  801b66:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b69:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  801b6c:	83 ec 08             	sub    $0x8,%esp
  801b6f:	ff 75 e4             	pushl  -0x1c(%ebp)
  801b72:	ff 75 ec             	pushl  -0x14(%ebp)
  801b75:	e8 1c 07 00 00       	call   802296 <sys_free_user_mem>
  801b7a:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  801b7d:	eb 5c                	jmp    801bdb <free+0x206>
		uint32 tmp = ULastGap;
  801b7f:	a1 0c 40 80 00       	mov    0x80400c,%eax
  801b84:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  801b87:	83 ec 0c             	sub    $0xc,%esp
  801b8a:	ff 75 d4             	pushl  -0x2c(%ebp)
  801b8d:	e8 4e fa ff ff       	call   8015e0 <ugetaddr>
  801b92:	83 c4 10             	add    $0x10,%esp
  801b95:	89 c2                	mov    %eax,%edx
  801b97:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801b9a:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801ba1:	01 c2                	add    %eax,%edx
  801ba3:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  801ba8:	39 c2                	cmp    %eax,%edx
  801baa:	75 40                	jne    801bec <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  801bac:	83 ec 0c             	sub    $0xc,%esp
  801baf:	ff 75 d4             	pushl  -0x2c(%ebp)
  801bb2:	e8 29 fa ff ff       	call   8015e0 <ugetaddr>
  801bb7:	83 c4 10             	add    $0x10,%esp
  801bba:	a3 d4 40 a0 00       	mov    %eax,0xa040d4
		uremgap(tmp);
  801bbf:	83 ec 0c             	sub    $0xc,%esp
  801bc2:	ff 75 d4             	pushl  -0x2c(%ebp)
  801bc5:	e8 26 fa ff ff       	call   8015f0 <uremgap>
  801bca:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  801bcd:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801bd0:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  801bd7:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  801bdb:	a1 0c 40 80 00       	mov    0x80400c,%eax
  801be0:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801be5:	75 98                	jne    801b7f <free+0x1aa>
  801be7:	eb 04                	jmp    801bed <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801be9:	90                   	nop
  801bea:	eb 01                	jmp    801bed <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  801bec:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  801bed:	c9                   	leave  
  801bee:	c3                   	ret    

00801bef <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  801bef:	55                   	push   %ebp
  801bf0:	89 e5                	mov    %esp,%ebp
  801bf2:	83 ec 38             	sub    $0x38,%esp
  801bf5:	8b 45 10             	mov    0x10(%ebp),%eax
  801bf8:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801bfb:	e8 82 f9 ff ff       	call   801582 <uheap_init>
	if (size == 0) return NULL ;
  801c00:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801c04:	75 0a                	jne    801c10 <smalloc+0x21>
  801c06:	b8 00 00 00 00       	mov    $0x0,%eax
  801c0b:	e9 87 00 00 00       	jmp    801c97 <smalloc+0xa8>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  801c10:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  801c17:	8b 55 0c             	mov    0xc(%ebp),%edx
  801c1a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c1d:	01 d0                	add    %edx,%eax
  801c1f:	48                   	dec    %eax
  801c20:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801c23:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c26:	ba 00 00 00 00       	mov    $0x0,%edx
  801c2b:	f7 75 f4             	divl   -0xc(%ebp)
  801c2e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c31:	29 d0                	sub    %edx,%eax
  801c33:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  801c36:	83 ec 0c             	sub    $0xc,%esp
  801c39:	ff 75 ec             	pushl  -0x14(%ebp)
  801c3c:	e8 4e fb ff ff       	call   80178f <malloc>
  801c41:	83 c4 10             	add    $0x10,%esp
  801c44:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  801c47:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801c4b:	75 07                	jne    801c54 <smalloc+0x65>
  801c4d:	b8 00 00 00 00       	mov    $0x0,%eax
  801c52:	eb 43                	jmp    801c97 <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  801c54:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  801c58:	ff 75 e8             	pushl  -0x18(%ebp)
  801c5b:	50                   	push   %eax
  801c5c:	ff 75 0c             	pushl  0xc(%ebp)
  801c5f:	ff 75 08             	pushl  0x8(%ebp)
  801c62:	e8 eb 02 00 00       	call   801f52 <sys_create_shared_object>
  801c67:	83 c4 10             	add    $0x10,%esp
  801c6a:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  801c6d:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  801c71:	74 0c                	je     801c7f <smalloc+0x90>
  801c73:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  801c77:	74 06                	je     801c7f <smalloc+0x90>
  801c79:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  801c7d:	75 15                	jne    801c94 <smalloc+0xa5>
		free(va);
  801c7f:	83 ec 0c             	sub    $0xc,%esp
  801c82:	ff 75 e8             	pushl  -0x18(%ebp)
  801c85:	e8 4b fd ff ff       	call   8019d5 <free>
  801c8a:	83 c4 10             	add    $0x10,%esp
		return NULL;
  801c8d:	b8 00 00 00 00       	mov    $0x0,%eax
  801c92:	eb 03                	jmp    801c97 <smalloc+0xa8>
	}
	return va;
  801c94:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  801c97:	c9                   	leave  
  801c98:	c3                   	ret    

00801c99 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  801c99:	55                   	push   %ebp
  801c9a:	89 e5                	mov    %esp,%ebp
  801c9c:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801c9f:	e8 de f8 ff ff       	call   801582 <uheap_init>
	//==============================================================
	int size = 0;
  801ca4:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  801cab:	8b 45 08             	mov    0x8(%ebp),%eax
  801cae:	83 ec 04             	sub    $0x4,%esp
  801cb1:	8d 55 e0             	lea    -0x20(%ebp),%edx
  801cb4:	52                   	push   %edx
  801cb5:	ff 75 0c             	pushl  0xc(%ebp)
  801cb8:	50                   	push   %eax
  801cb9:	e8 be 02 00 00       	call   801f7c <sys_get_share_info>
  801cbe:	83 c4 10             	add    $0x10,%esp
  801cc1:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  801cc4:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  801cc8:	75 07                	jne    801cd1 <sget+0x38>
  801cca:	b8 00 00 00 00       	mov    $0x0,%eax
  801ccf:	eb 6b                	jmp    801d3c <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  801cd1:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  801cd8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801cdb:	89 c2                	mov    %eax,%edx
  801cdd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ce0:	01 d0                	add    %edx,%eax
  801ce2:	48                   	dec    %eax
  801ce3:	89 45 ec             	mov    %eax,-0x14(%ebp)
  801ce6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801ce9:	ba 00 00 00 00       	mov    $0x0,%edx
  801cee:	f7 75 f0             	divl   -0x10(%ebp)
  801cf1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801cf4:	29 d0                	sub    %edx,%eax
  801cf6:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  801cf9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801cfc:	83 ec 0c             	sub    $0xc,%esp
  801cff:	50                   	push   %eax
  801d00:	e8 8a fa ff ff       	call   80178f <malloc>
  801d05:	83 c4 10             	add    $0x10,%esp
  801d08:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  801d0b:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801d0f:	75 07                	jne    801d18 <sget+0x7f>
  801d11:	b8 00 00 00 00       	mov    $0x0,%eax
  801d16:	eb 24                	jmp    801d3c <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  801d18:	83 ec 08             	sub    $0x8,%esp
  801d1b:	ff 75 e8             	pushl  -0x18(%ebp)
  801d1e:	ff 75 f4             	pushl  -0xc(%ebp)
  801d21:	e8 74 02 00 00       	call   801f9a <sys_get_shared_object>
  801d26:	83 c4 10             	add    $0x10,%esp
  801d29:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  801d2c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801d30:	75 05                	jne    801d37 <sget+0x9e>
  801d32:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d35:	eb 05                	jmp    801d3c <sget+0xa3>
	else return NULL;
  801d37:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801d3c:	c9                   	leave  
  801d3d:	c3                   	ret    

00801d3e <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  801d3e:	55                   	push   %ebp
  801d3f:	89 e5                	mov    %esp,%ebp
  801d41:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  801d44:	83 ec 04             	sub    $0x4,%esp
  801d47:	68 08 34 80 00       	push   $0x803408
  801d4c:	68 0b 01 00 00       	push   $0x10b
  801d51:	68 2c 34 80 00       	push   $0x80342c
  801d56:	e8 74 e6 ff ff       	call   8003cf <_panic>

00801d5b <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801d5b:	55                   	push   %ebp
  801d5c:	89 e5                	mov    %esp,%ebp
  801d5e:	57                   	push   %edi
  801d5f:	56                   	push   %esi
  801d60:	53                   	push   %ebx
  801d61:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801d64:	8b 45 08             	mov    0x8(%ebp),%eax
  801d67:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d6a:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801d6d:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801d70:	8b 7d 18             	mov    0x18(%ebp),%edi
  801d73:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801d76:	cd 30                	int    $0x30
  801d78:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801d7b:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801d7e:	83 c4 10             	add    $0x10,%esp
  801d81:	5b                   	pop    %ebx
  801d82:	5e                   	pop    %esi
  801d83:	5f                   	pop    %edi
  801d84:	5d                   	pop    %ebp
  801d85:	c3                   	ret    

00801d86 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801d86:	55                   	push   %ebp
  801d87:	89 e5                	mov    %esp,%ebp
  801d89:	83 ec 04             	sub    $0x4,%esp
  801d8c:	8b 45 10             	mov    0x10(%ebp),%eax
  801d8f:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801d92:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801d95:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801d99:	8b 45 08             	mov    0x8(%ebp),%eax
  801d9c:	6a 00                	push   $0x0
  801d9e:	51                   	push   %ecx
  801d9f:	52                   	push   %edx
  801da0:	ff 75 0c             	pushl  0xc(%ebp)
  801da3:	50                   	push   %eax
  801da4:	6a 00                	push   $0x0
  801da6:	e8 b0 ff ff ff       	call   801d5b <syscall>
  801dab:	83 c4 18             	add    $0x18,%esp
}
  801dae:	90                   	nop
  801daf:	c9                   	leave  
  801db0:	c3                   	ret    

00801db1 <sys_cgetc>:

int
sys_cgetc(void)
{
  801db1:	55                   	push   %ebp
  801db2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801db4:	6a 00                	push   $0x0
  801db6:	6a 00                	push   $0x0
  801db8:	6a 00                	push   $0x0
  801dba:	6a 00                	push   $0x0
  801dbc:	6a 00                	push   $0x0
  801dbe:	6a 02                	push   $0x2
  801dc0:	e8 96 ff ff ff       	call   801d5b <syscall>
  801dc5:	83 c4 18             	add    $0x18,%esp
}
  801dc8:	c9                   	leave  
  801dc9:	c3                   	ret    

00801dca <sys_lock_cons>:

void sys_lock_cons(void)
{
  801dca:	55                   	push   %ebp
  801dcb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801dcd:	6a 00                	push   $0x0
  801dcf:	6a 00                	push   $0x0
  801dd1:	6a 00                	push   $0x0
  801dd3:	6a 00                	push   $0x0
  801dd5:	6a 00                	push   $0x0
  801dd7:	6a 03                	push   $0x3
  801dd9:	e8 7d ff ff ff       	call   801d5b <syscall>
  801dde:	83 c4 18             	add    $0x18,%esp
}
  801de1:	90                   	nop
  801de2:	c9                   	leave  
  801de3:	c3                   	ret    

00801de4 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801de4:	55                   	push   %ebp
  801de5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801de7:	6a 00                	push   $0x0
  801de9:	6a 00                	push   $0x0
  801deb:	6a 00                	push   $0x0
  801ded:	6a 00                	push   $0x0
  801def:	6a 00                	push   $0x0
  801df1:	6a 04                	push   $0x4
  801df3:	e8 63 ff ff ff       	call   801d5b <syscall>
  801df8:	83 c4 18             	add    $0x18,%esp
}
  801dfb:	90                   	nop
  801dfc:	c9                   	leave  
  801dfd:	c3                   	ret    

00801dfe <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801dfe:	55                   	push   %ebp
  801dff:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801e01:	8b 55 0c             	mov    0xc(%ebp),%edx
  801e04:	8b 45 08             	mov    0x8(%ebp),%eax
  801e07:	6a 00                	push   $0x0
  801e09:	6a 00                	push   $0x0
  801e0b:	6a 00                	push   $0x0
  801e0d:	52                   	push   %edx
  801e0e:	50                   	push   %eax
  801e0f:	6a 08                	push   $0x8
  801e11:	e8 45 ff ff ff       	call   801d5b <syscall>
  801e16:	83 c4 18             	add    $0x18,%esp
}
  801e19:	c9                   	leave  
  801e1a:	c3                   	ret    

00801e1b <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801e1b:	55                   	push   %ebp
  801e1c:	89 e5                	mov    %esp,%ebp
  801e1e:	56                   	push   %esi
  801e1f:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801e20:	8b 75 18             	mov    0x18(%ebp),%esi
  801e23:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801e26:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801e29:	8b 55 0c             	mov    0xc(%ebp),%edx
  801e2c:	8b 45 08             	mov    0x8(%ebp),%eax
  801e2f:	56                   	push   %esi
  801e30:	53                   	push   %ebx
  801e31:	51                   	push   %ecx
  801e32:	52                   	push   %edx
  801e33:	50                   	push   %eax
  801e34:	6a 09                	push   $0x9
  801e36:	e8 20 ff ff ff       	call   801d5b <syscall>
  801e3b:	83 c4 18             	add    $0x18,%esp
}
  801e3e:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801e41:	5b                   	pop    %ebx
  801e42:	5e                   	pop    %esi
  801e43:	5d                   	pop    %ebp
  801e44:	c3                   	ret    

00801e45 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801e45:	55                   	push   %ebp
  801e46:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801e48:	6a 00                	push   $0x0
  801e4a:	6a 00                	push   $0x0
  801e4c:	6a 00                	push   $0x0
  801e4e:	6a 00                	push   $0x0
  801e50:	ff 75 08             	pushl  0x8(%ebp)
  801e53:	6a 0a                	push   $0xa
  801e55:	e8 01 ff ff ff       	call   801d5b <syscall>
  801e5a:	83 c4 18             	add    $0x18,%esp
}
  801e5d:	c9                   	leave  
  801e5e:	c3                   	ret    

00801e5f <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801e5f:	55                   	push   %ebp
  801e60:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801e62:	6a 00                	push   $0x0
  801e64:	6a 00                	push   $0x0
  801e66:	6a 00                	push   $0x0
  801e68:	ff 75 0c             	pushl  0xc(%ebp)
  801e6b:	ff 75 08             	pushl  0x8(%ebp)
  801e6e:	6a 0b                	push   $0xb
  801e70:	e8 e6 fe ff ff       	call   801d5b <syscall>
  801e75:	83 c4 18             	add    $0x18,%esp
}
  801e78:	c9                   	leave  
  801e79:	c3                   	ret    

00801e7a <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801e7a:	55                   	push   %ebp
  801e7b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801e7d:	6a 00                	push   $0x0
  801e7f:	6a 00                	push   $0x0
  801e81:	6a 00                	push   $0x0
  801e83:	6a 00                	push   $0x0
  801e85:	6a 00                	push   $0x0
  801e87:	6a 0c                	push   $0xc
  801e89:	e8 cd fe ff ff       	call   801d5b <syscall>
  801e8e:	83 c4 18             	add    $0x18,%esp
}
  801e91:	c9                   	leave  
  801e92:	c3                   	ret    

00801e93 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801e93:	55                   	push   %ebp
  801e94:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801e96:	6a 00                	push   $0x0
  801e98:	6a 00                	push   $0x0
  801e9a:	6a 00                	push   $0x0
  801e9c:	6a 00                	push   $0x0
  801e9e:	6a 00                	push   $0x0
  801ea0:	6a 0d                	push   $0xd
  801ea2:	e8 b4 fe ff ff       	call   801d5b <syscall>
  801ea7:	83 c4 18             	add    $0x18,%esp
}
  801eaa:	c9                   	leave  
  801eab:	c3                   	ret    

00801eac <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801eac:	55                   	push   %ebp
  801ead:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801eaf:	6a 00                	push   $0x0
  801eb1:	6a 00                	push   $0x0
  801eb3:	6a 00                	push   $0x0
  801eb5:	6a 00                	push   $0x0
  801eb7:	6a 00                	push   $0x0
  801eb9:	6a 0e                	push   $0xe
  801ebb:	e8 9b fe ff ff       	call   801d5b <syscall>
  801ec0:	83 c4 18             	add    $0x18,%esp
}
  801ec3:	c9                   	leave  
  801ec4:	c3                   	ret    

00801ec5 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801ec5:	55                   	push   %ebp
  801ec6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801ec8:	6a 00                	push   $0x0
  801eca:	6a 00                	push   $0x0
  801ecc:	6a 00                	push   $0x0
  801ece:	6a 00                	push   $0x0
  801ed0:	6a 00                	push   $0x0
  801ed2:	6a 0f                	push   $0xf
  801ed4:	e8 82 fe ff ff       	call   801d5b <syscall>
  801ed9:	83 c4 18             	add    $0x18,%esp
}
  801edc:	c9                   	leave  
  801edd:	c3                   	ret    

00801ede <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801ede:	55                   	push   %ebp
  801edf:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801ee1:	6a 00                	push   $0x0
  801ee3:	6a 00                	push   $0x0
  801ee5:	6a 00                	push   $0x0
  801ee7:	6a 00                	push   $0x0
  801ee9:	ff 75 08             	pushl  0x8(%ebp)
  801eec:	6a 10                	push   $0x10
  801eee:	e8 68 fe ff ff       	call   801d5b <syscall>
  801ef3:	83 c4 18             	add    $0x18,%esp
}
  801ef6:	c9                   	leave  
  801ef7:	c3                   	ret    

00801ef8 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801ef8:	55                   	push   %ebp
  801ef9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801efb:	6a 00                	push   $0x0
  801efd:	6a 00                	push   $0x0
  801eff:	6a 00                	push   $0x0
  801f01:	6a 00                	push   $0x0
  801f03:	6a 00                	push   $0x0
  801f05:	6a 11                	push   $0x11
  801f07:	e8 4f fe ff ff       	call   801d5b <syscall>
  801f0c:	83 c4 18             	add    $0x18,%esp
}
  801f0f:	90                   	nop
  801f10:	c9                   	leave  
  801f11:	c3                   	ret    

00801f12 <sys_cputc>:

void
sys_cputc(const char c)
{
  801f12:	55                   	push   %ebp
  801f13:	89 e5                	mov    %esp,%ebp
  801f15:	83 ec 04             	sub    $0x4,%esp
  801f18:	8b 45 08             	mov    0x8(%ebp),%eax
  801f1b:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801f1e:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801f22:	6a 00                	push   $0x0
  801f24:	6a 00                	push   $0x0
  801f26:	6a 00                	push   $0x0
  801f28:	6a 00                	push   $0x0
  801f2a:	50                   	push   %eax
  801f2b:	6a 01                	push   $0x1
  801f2d:	e8 29 fe ff ff       	call   801d5b <syscall>
  801f32:	83 c4 18             	add    $0x18,%esp
}
  801f35:	90                   	nop
  801f36:	c9                   	leave  
  801f37:	c3                   	ret    

00801f38 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801f38:	55                   	push   %ebp
  801f39:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801f3b:	6a 00                	push   $0x0
  801f3d:	6a 00                	push   $0x0
  801f3f:	6a 00                	push   $0x0
  801f41:	6a 00                	push   $0x0
  801f43:	6a 00                	push   $0x0
  801f45:	6a 14                	push   $0x14
  801f47:	e8 0f fe ff ff       	call   801d5b <syscall>
  801f4c:	83 c4 18             	add    $0x18,%esp
}
  801f4f:	90                   	nop
  801f50:	c9                   	leave  
  801f51:	c3                   	ret    

00801f52 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801f52:	55                   	push   %ebp
  801f53:	89 e5                	mov    %esp,%ebp
  801f55:	83 ec 04             	sub    $0x4,%esp
  801f58:	8b 45 10             	mov    0x10(%ebp),%eax
  801f5b:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801f5e:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801f61:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801f65:	8b 45 08             	mov    0x8(%ebp),%eax
  801f68:	6a 00                	push   $0x0
  801f6a:	51                   	push   %ecx
  801f6b:	52                   	push   %edx
  801f6c:	ff 75 0c             	pushl  0xc(%ebp)
  801f6f:	50                   	push   %eax
  801f70:	6a 15                	push   $0x15
  801f72:	e8 e4 fd ff ff       	call   801d5b <syscall>
  801f77:	83 c4 18             	add    $0x18,%esp
}
  801f7a:	c9                   	leave  
  801f7b:	c3                   	ret    

00801f7c <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801f7c:	55                   	push   %ebp
  801f7d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801f7f:	8b 55 10             	mov    0x10(%ebp),%edx
  801f82:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f85:	6a 00                	push   $0x0
  801f87:	6a 00                	push   $0x0
  801f89:	52                   	push   %edx
  801f8a:	50                   	push   %eax
  801f8b:	ff 75 08             	pushl  0x8(%ebp)
  801f8e:	6a 16                	push   $0x16
  801f90:	e8 c6 fd ff ff       	call   801d5b <syscall>
  801f95:	83 c4 18             	add    $0x18,%esp
}
  801f98:	c9                   	leave  
  801f99:	c3                   	ret    

00801f9a <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801f9a:	55                   	push   %ebp
  801f9b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801f9d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801fa0:	8b 45 08             	mov    0x8(%ebp),%eax
  801fa3:	6a 00                	push   $0x0
  801fa5:	6a 00                	push   $0x0
  801fa7:	6a 00                	push   $0x0
  801fa9:	52                   	push   %edx
  801faa:	50                   	push   %eax
  801fab:	6a 17                	push   $0x17
  801fad:	e8 a9 fd ff ff       	call   801d5b <syscall>
  801fb2:	83 c4 18             	add    $0x18,%esp
}
  801fb5:	c9                   	leave  
  801fb6:	c3                   	ret    

00801fb7 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801fb7:	55                   	push   %ebp
  801fb8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801fba:	8b 55 0c             	mov    0xc(%ebp),%edx
  801fbd:	8b 45 08             	mov    0x8(%ebp),%eax
  801fc0:	6a 00                	push   $0x0
  801fc2:	6a 00                	push   $0x0
  801fc4:	6a 00                	push   $0x0
  801fc6:	52                   	push   %edx
  801fc7:	50                   	push   %eax
  801fc8:	6a 18                	push   $0x18
  801fca:	e8 8c fd ff ff       	call   801d5b <syscall>
  801fcf:	83 c4 18             	add    $0x18,%esp
}
  801fd2:	c9                   	leave  
  801fd3:	c3                   	ret    

00801fd4 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801fd4:	55                   	push   %ebp
  801fd5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801fd7:	8b 45 08             	mov    0x8(%ebp),%eax
  801fda:	6a 00                	push   $0x0
  801fdc:	ff 75 14             	pushl  0x14(%ebp)
  801fdf:	ff 75 10             	pushl  0x10(%ebp)
  801fe2:	ff 75 0c             	pushl  0xc(%ebp)
  801fe5:	50                   	push   %eax
  801fe6:	6a 19                	push   $0x19
  801fe8:	e8 6e fd ff ff       	call   801d5b <syscall>
  801fed:	83 c4 18             	add    $0x18,%esp
}
  801ff0:	c9                   	leave  
  801ff1:	c3                   	ret    

00801ff2 <sys_run_env>:

void sys_run_env(int32 envId)
{
  801ff2:	55                   	push   %ebp
  801ff3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801ff5:	8b 45 08             	mov    0x8(%ebp),%eax
  801ff8:	6a 00                	push   $0x0
  801ffa:	6a 00                	push   $0x0
  801ffc:	6a 00                	push   $0x0
  801ffe:	6a 00                	push   $0x0
  802000:	50                   	push   %eax
  802001:	6a 1a                	push   $0x1a
  802003:	e8 53 fd ff ff       	call   801d5b <syscall>
  802008:	83 c4 18             	add    $0x18,%esp
}
  80200b:	90                   	nop
  80200c:	c9                   	leave  
  80200d:	c3                   	ret    

0080200e <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  80200e:	55                   	push   %ebp
  80200f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  802011:	8b 45 08             	mov    0x8(%ebp),%eax
  802014:	6a 00                	push   $0x0
  802016:	6a 00                	push   $0x0
  802018:	6a 00                	push   $0x0
  80201a:	6a 00                	push   $0x0
  80201c:	50                   	push   %eax
  80201d:	6a 1b                	push   $0x1b
  80201f:	e8 37 fd ff ff       	call   801d5b <syscall>
  802024:	83 c4 18             	add    $0x18,%esp
}
  802027:	c9                   	leave  
  802028:	c3                   	ret    

00802029 <sys_getenvid>:

int32 sys_getenvid(void)
{
  802029:	55                   	push   %ebp
  80202a:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  80202c:	6a 00                	push   $0x0
  80202e:	6a 00                	push   $0x0
  802030:	6a 00                	push   $0x0
  802032:	6a 00                	push   $0x0
  802034:	6a 00                	push   $0x0
  802036:	6a 05                	push   $0x5
  802038:	e8 1e fd ff ff       	call   801d5b <syscall>
  80203d:	83 c4 18             	add    $0x18,%esp
}
  802040:	c9                   	leave  
  802041:	c3                   	ret    

00802042 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  802042:	55                   	push   %ebp
  802043:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  802045:	6a 00                	push   $0x0
  802047:	6a 00                	push   $0x0
  802049:	6a 00                	push   $0x0
  80204b:	6a 00                	push   $0x0
  80204d:	6a 00                	push   $0x0
  80204f:	6a 06                	push   $0x6
  802051:	e8 05 fd ff ff       	call   801d5b <syscall>
  802056:	83 c4 18             	add    $0x18,%esp
}
  802059:	c9                   	leave  
  80205a:	c3                   	ret    

0080205b <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  80205b:	55                   	push   %ebp
  80205c:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  80205e:	6a 00                	push   $0x0
  802060:	6a 00                	push   $0x0
  802062:	6a 00                	push   $0x0
  802064:	6a 00                	push   $0x0
  802066:	6a 00                	push   $0x0
  802068:	6a 07                	push   $0x7
  80206a:	e8 ec fc ff ff       	call   801d5b <syscall>
  80206f:	83 c4 18             	add    $0x18,%esp
}
  802072:	c9                   	leave  
  802073:	c3                   	ret    

00802074 <sys_exit_env>:


void sys_exit_env(void)
{
  802074:	55                   	push   %ebp
  802075:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  802077:	6a 00                	push   $0x0
  802079:	6a 00                	push   $0x0
  80207b:	6a 00                	push   $0x0
  80207d:	6a 00                	push   $0x0
  80207f:	6a 00                	push   $0x0
  802081:	6a 1c                	push   $0x1c
  802083:	e8 d3 fc ff ff       	call   801d5b <syscall>
  802088:	83 c4 18             	add    $0x18,%esp
}
  80208b:	90                   	nop
  80208c:	c9                   	leave  
  80208d:	c3                   	ret    

0080208e <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  80208e:	55                   	push   %ebp
  80208f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  802091:	6a 00                	push   $0x0
  802093:	6a 00                	push   $0x0
  802095:	ff 75 10             	pushl  0x10(%ebp)
  802098:	ff 75 0c             	pushl  0xc(%ebp)
  80209b:	ff 75 08             	pushl  0x8(%ebp)
  80209e:	6a 13                	push   $0x13
  8020a0:	e8 b6 fc ff ff       	call   801d5b <syscall>
  8020a5:	83 c4 18             	add    $0x18,%esp
	return ;
  8020a8:	90                   	nop
}
  8020a9:	c9                   	leave  
  8020aa:	c3                   	ret    

008020ab <sys_rcr2>:
uint32 sys_rcr2()
{
  8020ab:	55                   	push   %ebp
  8020ac:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8020ae:	6a 00                	push   $0x0
  8020b0:	6a 00                	push   $0x0
  8020b2:	6a 00                	push   $0x0
  8020b4:	6a 00                	push   $0x0
  8020b6:	6a 00                	push   $0x0
  8020b8:	6a 1e                	push   $0x1e
  8020ba:	e8 9c fc ff ff       	call   801d5b <syscall>
  8020bf:	83 c4 18             	add    $0x18,%esp
}
  8020c2:	c9                   	leave  
  8020c3:	c3                   	ret    

008020c4 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8020c4:	55                   	push   %ebp
  8020c5:	89 e5                	mov    %esp,%ebp
  8020c7:	83 ec 04             	sub    $0x4,%esp
  8020ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8020cd:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8020d0:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8020d4:	6a 00                	push   $0x0
  8020d6:	6a 00                	push   $0x0
  8020d8:	6a 00                	push   $0x0
  8020da:	6a 00                	push   $0x0
  8020dc:	50                   	push   %eax
  8020dd:	6a 1f                	push   $0x1f
  8020df:	e8 77 fc ff ff       	call   801d5b <syscall>
  8020e4:	83 c4 18             	add    $0x18,%esp
	return ;
  8020e7:	90                   	nop
}
  8020e8:	c9                   	leave  
  8020e9:	c3                   	ret    

008020ea <rsttst>:
void rsttst()
{
  8020ea:	55                   	push   %ebp
  8020eb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8020ed:	6a 00                	push   $0x0
  8020ef:	6a 00                	push   $0x0
  8020f1:	6a 00                	push   $0x0
  8020f3:	6a 00                	push   $0x0
  8020f5:	6a 00                	push   $0x0
  8020f7:	6a 21                	push   $0x21
  8020f9:	e8 5d fc ff ff       	call   801d5b <syscall>
  8020fe:	83 c4 18             	add    $0x18,%esp
	return ;
  802101:	90                   	nop
}
  802102:	c9                   	leave  
  802103:	c3                   	ret    

00802104 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  802104:	55                   	push   %ebp
  802105:	89 e5                	mov    %esp,%ebp
  802107:	83 ec 04             	sub    $0x4,%esp
  80210a:	8b 45 14             	mov    0x14(%ebp),%eax
  80210d:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  802110:	8b 55 18             	mov    0x18(%ebp),%edx
  802113:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802117:	52                   	push   %edx
  802118:	50                   	push   %eax
  802119:	ff 75 10             	pushl  0x10(%ebp)
  80211c:	ff 75 0c             	pushl  0xc(%ebp)
  80211f:	ff 75 08             	pushl  0x8(%ebp)
  802122:	6a 20                	push   $0x20
  802124:	e8 32 fc ff ff       	call   801d5b <syscall>
  802129:	83 c4 18             	add    $0x18,%esp
	return ;
  80212c:	90                   	nop
}
  80212d:	c9                   	leave  
  80212e:	c3                   	ret    

0080212f <chktst>:
void chktst(uint32 n)
{
  80212f:	55                   	push   %ebp
  802130:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  802132:	6a 00                	push   $0x0
  802134:	6a 00                	push   $0x0
  802136:	6a 00                	push   $0x0
  802138:	6a 00                	push   $0x0
  80213a:	ff 75 08             	pushl  0x8(%ebp)
  80213d:	6a 22                	push   $0x22
  80213f:	e8 17 fc ff ff       	call   801d5b <syscall>
  802144:	83 c4 18             	add    $0x18,%esp
	return ;
  802147:	90                   	nop
}
  802148:	c9                   	leave  
  802149:	c3                   	ret    

0080214a <inctst>:

void inctst()
{
  80214a:	55                   	push   %ebp
  80214b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  80214d:	6a 00                	push   $0x0
  80214f:	6a 00                	push   $0x0
  802151:	6a 00                	push   $0x0
  802153:	6a 00                	push   $0x0
  802155:	6a 00                	push   $0x0
  802157:	6a 23                	push   $0x23
  802159:	e8 fd fb ff ff       	call   801d5b <syscall>
  80215e:	83 c4 18             	add    $0x18,%esp
	return ;
  802161:	90                   	nop
}
  802162:	c9                   	leave  
  802163:	c3                   	ret    

00802164 <gettst>:
uint32 gettst()
{
  802164:	55                   	push   %ebp
  802165:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  802167:	6a 00                	push   $0x0
  802169:	6a 00                	push   $0x0
  80216b:	6a 00                	push   $0x0
  80216d:	6a 00                	push   $0x0
  80216f:	6a 00                	push   $0x0
  802171:	6a 24                	push   $0x24
  802173:	e8 e3 fb ff ff       	call   801d5b <syscall>
  802178:	83 c4 18             	add    $0x18,%esp
}
  80217b:	c9                   	leave  
  80217c:	c3                   	ret    

0080217d <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  80217d:	55                   	push   %ebp
  80217e:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  802180:	6a 00                	push   $0x0
  802182:	6a 00                	push   $0x0
  802184:	6a 00                	push   $0x0
  802186:	6a 00                	push   $0x0
  802188:	6a 00                	push   $0x0
  80218a:	6a 25                	push   $0x25
  80218c:	e8 ca fb ff ff       	call   801d5b <syscall>
  802191:	83 c4 18             	add    $0x18,%esp
  802194:	a3 b8 40 98 00       	mov    %eax,0x9840b8
	return uheapPlaceStrategy ;
  802199:	a1 b8 40 98 00       	mov    0x9840b8,%eax
}
  80219e:	c9                   	leave  
  80219f:	c3                   	ret    

008021a0 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  8021a0:	55                   	push   %ebp
  8021a1:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8021a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8021a6:	a3 b8 40 98 00       	mov    %eax,0x9840b8
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8021ab:	6a 00                	push   $0x0
  8021ad:	6a 00                	push   $0x0
  8021af:	6a 00                	push   $0x0
  8021b1:	6a 00                	push   $0x0
  8021b3:	ff 75 08             	pushl  0x8(%ebp)
  8021b6:	6a 26                	push   $0x26
  8021b8:	e8 9e fb ff ff       	call   801d5b <syscall>
  8021bd:	83 c4 18             	add    $0x18,%esp
	return ;
  8021c0:	90                   	nop
}
  8021c1:	c9                   	leave  
  8021c2:	c3                   	ret    

008021c3 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8021c3:	55                   	push   %ebp
  8021c4:	89 e5                	mov    %esp,%ebp
  8021c6:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8021c7:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8021ca:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8021cd:	8b 55 0c             	mov    0xc(%ebp),%edx
  8021d0:	8b 45 08             	mov    0x8(%ebp),%eax
  8021d3:	6a 00                	push   $0x0
  8021d5:	53                   	push   %ebx
  8021d6:	51                   	push   %ecx
  8021d7:	52                   	push   %edx
  8021d8:	50                   	push   %eax
  8021d9:	6a 27                	push   $0x27
  8021db:	e8 7b fb ff ff       	call   801d5b <syscall>
  8021e0:	83 c4 18             	add    $0x18,%esp
}
  8021e3:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8021e6:	c9                   	leave  
  8021e7:	c3                   	ret    

008021e8 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8021e8:	55                   	push   %ebp
  8021e9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8021eb:	8b 55 0c             	mov    0xc(%ebp),%edx
  8021ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8021f1:	6a 00                	push   $0x0
  8021f3:	6a 00                	push   $0x0
  8021f5:	6a 00                	push   $0x0
  8021f7:	52                   	push   %edx
  8021f8:	50                   	push   %eax
  8021f9:	6a 28                	push   $0x28
  8021fb:	e8 5b fb ff ff       	call   801d5b <syscall>
  802200:	83 c4 18             	add    $0x18,%esp
}
  802203:	c9                   	leave  
  802204:	c3                   	ret    

00802205 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  802205:	55                   	push   %ebp
  802206:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  802208:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80220b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80220e:	8b 45 08             	mov    0x8(%ebp),%eax
  802211:	6a 00                	push   $0x0
  802213:	51                   	push   %ecx
  802214:	ff 75 10             	pushl  0x10(%ebp)
  802217:	52                   	push   %edx
  802218:	50                   	push   %eax
  802219:	6a 29                	push   $0x29
  80221b:	e8 3b fb ff ff       	call   801d5b <syscall>
  802220:	83 c4 18             	add    $0x18,%esp
}
  802223:	c9                   	leave  
  802224:	c3                   	ret    

00802225 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  802225:	55                   	push   %ebp
  802226:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  802228:	6a 00                	push   $0x0
  80222a:	6a 00                	push   $0x0
  80222c:	ff 75 10             	pushl  0x10(%ebp)
  80222f:	ff 75 0c             	pushl  0xc(%ebp)
  802232:	ff 75 08             	pushl  0x8(%ebp)
  802235:	6a 12                	push   $0x12
  802237:	e8 1f fb ff ff       	call   801d5b <syscall>
  80223c:	83 c4 18             	add    $0x18,%esp
	return ;
  80223f:	90                   	nop
}
  802240:	c9                   	leave  
  802241:	c3                   	ret    

00802242 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  802242:	55                   	push   %ebp
  802243:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  802245:	8b 55 0c             	mov    0xc(%ebp),%edx
  802248:	8b 45 08             	mov    0x8(%ebp),%eax
  80224b:	6a 00                	push   $0x0
  80224d:	6a 00                	push   $0x0
  80224f:	6a 00                	push   $0x0
  802251:	52                   	push   %edx
  802252:	50                   	push   %eax
  802253:	6a 2a                	push   $0x2a
  802255:	e8 01 fb ff ff       	call   801d5b <syscall>
  80225a:	83 c4 18             	add    $0x18,%esp
	return;
  80225d:	90                   	nop
}
  80225e:	c9                   	leave  
  80225f:	c3                   	ret    

00802260 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802260:	55                   	push   %ebp
  802261:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  802263:	6a 00                	push   $0x0
  802265:	6a 00                	push   $0x0
  802267:	6a 00                	push   $0x0
  802269:	6a 00                	push   $0x0
  80226b:	6a 00                	push   $0x0
  80226d:	6a 2b                	push   $0x2b
  80226f:	e8 e7 fa ff ff       	call   801d5b <syscall>
  802274:	83 c4 18             	add    $0x18,%esp
}
  802277:	c9                   	leave  
  802278:	c3                   	ret    

00802279 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802279:	55                   	push   %ebp
  80227a:	89 e5                	mov    %esp,%ebp
  80227c:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  80227f:	83 ec 04             	sub    $0x4,%esp
  802282:	68 38 34 80 00       	push   $0x803438
  802287:	68 0a 01 00 00       	push   $0x10a
  80228c:	68 48 34 80 00       	push   $0x803448
  802291:	e8 39 e1 ff ff       	call   8003cf <_panic>

00802296 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802296:	55                   	push   %ebp
  802297:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802299:	6a 00                	push   $0x0
  80229b:	6a 00                	push   $0x0
  80229d:	6a 00                	push   $0x0
  80229f:	ff 75 0c             	pushl  0xc(%ebp)
  8022a2:	ff 75 08             	pushl  0x8(%ebp)
  8022a5:	6a 33                	push   $0x33
  8022a7:	e8 af fa ff ff       	call   801d5b <syscall>
  8022ac:	83 c4 18             	add    $0x18,%esp
	return;
  8022af:	90                   	nop
}
  8022b0:	c9                   	leave  
  8022b1:	c3                   	ret    

008022b2 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  8022b2:	55                   	push   %ebp
  8022b3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  8022b5:	6a 00                	push   $0x0
  8022b7:	6a 00                	push   $0x0
  8022b9:	6a 00                	push   $0x0
  8022bb:	ff 75 0c             	pushl  0xc(%ebp)
  8022be:	ff 75 08             	pushl  0x8(%ebp)
  8022c1:	6a 34                	push   $0x34
  8022c3:	e8 93 fa ff ff       	call   801d5b <syscall>
  8022c8:	83 c4 18             	add    $0x18,%esp
	return ;
  8022cb:	90                   	nop
}
  8022cc:	c9                   	leave  
  8022cd:	c3                   	ret    

008022ce <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  8022ce:	55                   	push   %ebp
  8022cf:	89 e5                	mov    %esp,%ebp
  8022d1:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8022d4:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  8022db:	eb 36                	jmp    802313 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  8022dd:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8022e0:	c1 e0 04             	shl    $0x4,%eax
  8022e3:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  8022e8:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8022ee:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8022f1:	c1 e0 04             	shl    $0x4,%eax
  8022f4:	05 e4 40 a0 00       	add    $0xa040e4,%eax
  8022f9:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8022ff:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802302:	c1 e0 04             	shl    $0x4,%eax
  802305:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  80230a:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802310:	ff 45 fc             	incl   -0x4(%ebp)
  802313:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  802317:	7e c4                	jle    8022dd <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802319:	90                   	nop
  80231a:	c9                   	leave  
  80231b:	c3                   	ret    

0080231c <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  80231c:	55                   	push   %ebp
  80231d:	89 e5                	mov    %esp,%ebp
  80231f:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802322:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802329:	eb 24                	jmp    80234f <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  80232b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80232e:	c1 e0 04             	shl    $0x4,%eax
  802331:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802336:	8b 00                	mov    (%eax),%eax
  802338:	83 ec 04             	sub    $0x4,%esp
  80233b:	50                   	push   %eax
  80233c:	ff 75 f4             	pushl  -0xc(%ebp)
  80233f:	68 58 34 80 00       	push   $0x803458
  802344:	e8 54 e3 ff ff       	call   80069d <cprintf>
  802349:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  80234c:	ff 45 f4             	incl   -0xc(%ebp)
  80234f:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802353:	7e d6                	jle    80232b <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802355:	90                   	nop
  802356:	c9                   	leave  
  802357:	c3                   	ret    

00802358 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  802358:	55                   	push   %ebp
  802359:	89 e5                	mov    %esp,%ebp
  80235b:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  80235e:	8b 45 08             	mov    0x8(%ebp),%eax
  802361:	83 e8 0a             	sub    $0xa,%eax
  802364:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  802367:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80236a:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  80236d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802370:	8a 00                	mov    (%eax),%al
  802372:	0f b6 c0             	movzbl %al,%eax
  802375:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  802378:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80237b:	ba 01 00 00 00       	mov    $0x1,%edx
  802380:	88 c1                	mov    %al,%cl
  802382:	d3 e2                	shl    %cl,%edx
  802384:	89 d0                	mov    %edx,%eax

}
  802386:	c9                   	leave  
  802387:	c3                   	ret    

00802388 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  802388:	55                   	push   %ebp
  802389:	89 e5                	mov    %esp,%ebp
  80238b:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  80238e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802392:	75 0a                	jne    80239e <alloc_block+0x16>
  802394:	b8 00 00 00 00       	mov    $0x0,%eax
  802399:	e9 9e 04 00 00       	jmp    80283c <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  80239e:	8b 45 08             	mov    0x8(%ebp),%eax
  8023a1:	83 c0 0a             	add    $0xa,%eax
  8023a4:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  8023a7:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  8023ae:	eb 1e                	jmp    8023ce <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  8023b0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023b3:	ba 01 00 00 00       	mov    $0x1,%edx
  8023b8:	88 c1                	mov    %al,%cl
  8023ba:	d3 e2                	shl    %cl,%edx
  8023bc:	89 d0                	mov    %edx,%eax
  8023be:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8023c1:	72 08                	jb     8023cb <alloc_block+0x43>
			level=i;
  8023c3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023c6:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  8023c9:	eb 09                	jmp    8023d4 <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  8023cb:	ff 45 f0             	incl   -0x10(%ebp)
  8023ce:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  8023d2:	7e dc                	jle    8023b0 <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  8023d4:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  8023db:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8023de:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8023e1:	eb 23                	jmp    802406 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  8023e3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8023e6:	c1 e0 04             	shl    $0x4,%eax
  8023e9:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  8023ee:	8b 00                	mov    (%eax),%eax
  8023f0:	85 c0                	test   %eax,%eax
  8023f2:	74 0f                	je     802403 <alloc_block+0x7b>
			found = 1;
  8023f4:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  8023fb:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8023fe:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  802401:	eb 09                	jmp    80240c <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802403:	ff 45 e4             	incl   -0x1c(%ebp)
  802406:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  80240a:	7e d7                	jle    8023e3 <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  80240c:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802410:	0f 85 4e 03 00 00    	jne    802764 <alloc_block+0x3dc>

		void *address = create_buddy_space();
  802416:	e8 f7 f2 ff ff       	call   801712 <create_buddy_space>
  80241b:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  80241e:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802422:	75 0a                	jne    80242e <alloc_block+0xa6>
  802424:	b8 00 00 00 00       	mov    $0x0,%eax
  802429:	e9 0e 04 00 00       	jmp    80283c <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  80242e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802431:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  802434:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802437:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  80243a:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80243d:	05 00 08 00 00       	add    $0x800,%eax
  802442:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  802445:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802448:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  80244b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80244e:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  802452:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802455:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  802458:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80245b:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  80245f:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802462:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  802465:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  802469:	75 14                	jne    80247f <alloc_block+0xf7>
  80246b:	83 ec 04             	sub    $0x4,%esp
  80246e:	68 68 34 80 00       	push   $0x803468
  802473:	6a 5a                	push   $0x5a
  802475:	68 8b 34 80 00       	push   $0x80348b
  80247a:	e8 50 df ff ff       	call   8003cf <_panic>
  80247f:	8b 15 90 41 a0 00    	mov    0xa04190,%edx
  802485:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802488:	89 50 02             	mov    %edx,0x2(%eax)
  80248b:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80248e:	8b 40 02             	mov    0x2(%eax),%eax
  802491:	85 c0                	test   %eax,%eax
  802493:	74 0d                	je     8024a2 <alloc_block+0x11a>
  802495:	a1 90 41 a0 00       	mov    0xa04190,%eax
  80249a:	8b 55 cc             	mov    -0x34(%ebp),%edx
  80249d:	89 50 06             	mov    %edx,0x6(%eax)
  8024a0:	eb 08                	jmp    8024aa <alloc_block+0x122>
  8024a2:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8024a5:	a3 94 41 a0 00       	mov    %eax,0xa04194
  8024aa:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8024ad:	a3 90 41 a0 00       	mov    %eax,0xa04190
  8024b2:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8024b5:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8024bc:	a1 9c 41 a0 00       	mov    0xa0419c,%eax
  8024c1:	40                   	inc    %eax
  8024c2:	a3 9c 41 a0 00       	mov    %eax,0xa0419c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  8024c7:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  8024cb:	75 14                	jne    8024e1 <alloc_block+0x159>
  8024cd:	83 ec 04             	sub    $0x4,%esp
  8024d0:	68 68 34 80 00       	push   $0x803468
  8024d5:	6a 5b                	push   $0x5b
  8024d7:	68 8b 34 80 00       	push   $0x80348b
  8024dc:	e8 ee de ff ff       	call   8003cf <_panic>
  8024e1:	8b 15 90 41 a0 00    	mov    0xa04190,%edx
  8024e7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8024ea:	89 50 02             	mov    %edx,0x2(%eax)
  8024ed:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8024f0:	8b 40 02             	mov    0x2(%eax),%eax
  8024f3:	85 c0                	test   %eax,%eax
  8024f5:	74 0d                	je     802504 <alloc_block+0x17c>
  8024f7:	a1 90 41 a0 00       	mov    0xa04190,%eax
  8024fc:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8024ff:	89 50 06             	mov    %edx,0x6(%eax)
  802502:	eb 08                	jmp    80250c <alloc_block+0x184>
  802504:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802507:	a3 94 41 a0 00       	mov    %eax,0xa04194
  80250c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80250f:	a3 90 41 a0 00       	mov    %eax,0xa04190
  802514:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802517:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80251e:	a1 9c 41 a0 00       	mov    0xa0419c,%eax
  802523:	40                   	inc    %eax
  802524:	a3 9c 41 a0 00       	mov    %eax,0xa0419c
		first_free_level=BUDDY_UPPER_LEVEL;
  802529:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  802530:	e9 2f 02 00 00       	jmp    802764 <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  802535:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802538:	c1 e0 04             	shl    $0x4,%eax
  80253b:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802540:	8b 00                	mov    (%eax),%eax
  802542:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  802545:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802549:	75 14                	jne    80255f <alloc_block+0x1d7>
  80254b:	83 ec 04             	sub    $0x4,%esp
  80254e:	68 a3 34 80 00       	push   $0x8034a3
  802553:	6a 62                	push   $0x62
  802555:	68 8b 34 80 00       	push   $0x80348b
  80255a:	e8 70 de ff ff       	call   8003cf <_panic>
  80255f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802562:	8b 40 02             	mov    0x2(%eax),%eax
  802565:	85 c0                	test   %eax,%eax
  802567:	74 11                	je     80257a <alloc_block+0x1f2>
  802569:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80256c:	8b 40 02             	mov    0x2(%eax),%eax
  80256f:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802572:	8b 52 06             	mov    0x6(%edx),%edx
  802575:	89 50 06             	mov    %edx,0x6(%eax)
  802578:	eb 14                	jmp    80258e <alloc_block+0x206>
  80257a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80257d:	8b 40 06             	mov    0x6(%eax),%eax
  802580:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802583:	c1 e2 04             	shl    $0x4,%edx
  802586:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  80258c:	89 02                	mov    %eax,(%edx)
  80258e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802591:	8b 40 06             	mov    0x6(%eax),%eax
  802594:	85 c0                	test   %eax,%eax
  802596:	74 11                	je     8025a9 <alloc_block+0x221>
  802598:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80259b:	8b 40 06             	mov    0x6(%eax),%eax
  80259e:	8b 55 c8             	mov    -0x38(%ebp),%edx
  8025a1:	8b 52 02             	mov    0x2(%edx),%edx
  8025a4:	89 50 02             	mov    %edx,0x2(%eax)
  8025a7:	eb 14                	jmp    8025bd <alloc_block+0x235>
  8025a9:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025ac:	8b 40 02             	mov    0x2(%eax),%eax
  8025af:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8025b2:	c1 e2 04             	shl    $0x4,%edx
  8025b5:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  8025bb:	89 02                	mov    %eax,(%edx)
  8025bd:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025c0:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8025c7:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025ca:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8025d1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025d4:	c1 e0 04             	shl    $0x4,%eax
  8025d7:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  8025dc:	8b 00                	mov    (%eax),%eax
  8025de:	8d 50 ff             	lea    -0x1(%eax),%edx
  8025e1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025e4:	c1 e0 04             	shl    $0x4,%eax
  8025e7:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  8025ec:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  8025ee:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025f1:	48                   	dec    %eax
  8025f2:	ba 01 00 00 00       	mov    $0x1,%edx
  8025f7:	88 c1                	mov    %al,%cl
  8025f9:	d3 e2                	shl    %cl,%edx
  8025fb:	89 d0                	mov    %edx,%eax
  8025fd:	89 c2                	mov    %eax,%edx
  8025ff:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802602:	31 d0                	xor    %edx,%eax
  802604:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  802607:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80260a:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  80260d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802610:	8d 50 ff             	lea    -0x1(%eax),%edx
  802613:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802616:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  802618:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80261b:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  80261f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802622:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802626:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802629:	8d 50 ff             	lea    -0x1(%eax),%edx
  80262c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80262f:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  802631:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802635:	75 14                	jne    80264b <alloc_block+0x2c3>
  802637:	83 ec 04             	sub    $0x4,%esp
  80263a:	68 68 34 80 00       	push   $0x803468
  80263f:	6a 69                	push   $0x69
  802641:	68 8b 34 80 00       	push   $0x80348b
  802646:	e8 84 dd ff ff       	call   8003cf <_panic>
  80264b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80264e:	48                   	dec    %eax
  80264f:	c1 e0 04             	shl    $0x4,%eax
  802652:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802657:	8b 10                	mov    (%eax),%edx
  802659:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80265c:	89 50 02             	mov    %edx,0x2(%eax)
  80265f:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802662:	8b 40 02             	mov    0x2(%eax),%eax
  802665:	85 c0                	test   %eax,%eax
  802667:	74 16                	je     80267f <alloc_block+0x2f7>
  802669:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80266c:	48                   	dec    %eax
  80266d:	c1 e0 04             	shl    $0x4,%eax
  802670:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802675:	8b 00                	mov    (%eax),%eax
  802677:	8b 55 c0             	mov    -0x40(%ebp),%edx
  80267a:	89 50 06             	mov    %edx,0x6(%eax)
  80267d:	eb 12                	jmp    802691 <alloc_block+0x309>
  80267f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802682:	48                   	dec    %eax
  802683:	c1 e0 04             	shl    $0x4,%eax
  802686:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  80268c:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80268f:	89 02                	mov    %eax,(%edx)
  802691:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802694:	48                   	dec    %eax
  802695:	c1 e0 04             	shl    $0x4,%eax
  802698:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  80269e:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8026a1:	89 02                	mov    %eax,(%edx)
  8026a3:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8026a6:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8026ad:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026b0:	48                   	dec    %eax
  8026b1:	89 c2                	mov    %eax,%edx
  8026b3:	c1 e2 04             	shl    $0x4,%edx
  8026b6:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  8026bc:	8b 12                	mov    (%edx),%edx
  8026be:	42                   	inc    %edx
  8026bf:	c1 e0 04             	shl    $0x4,%eax
  8026c2:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  8026c7:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  8026c9:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  8026cd:	75 14                	jne    8026e3 <alloc_block+0x35b>
  8026cf:	83 ec 04             	sub    $0x4,%esp
  8026d2:	68 68 34 80 00       	push   $0x803468
  8026d7:	6a 6a                	push   $0x6a
  8026d9:	68 8b 34 80 00       	push   $0x80348b
  8026de:	e8 ec dc ff ff       	call   8003cf <_panic>
  8026e3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026e6:	48                   	dec    %eax
  8026e7:	c1 e0 04             	shl    $0x4,%eax
  8026ea:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  8026ef:	8b 10                	mov    (%eax),%edx
  8026f1:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8026f4:	89 50 02             	mov    %edx,0x2(%eax)
  8026f7:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8026fa:	8b 40 02             	mov    0x2(%eax),%eax
  8026fd:	85 c0                	test   %eax,%eax
  8026ff:	74 16                	je     802717 <alloc_block+0x38f>
  802701:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802704:	48                   	dec    %eax
  802705:	c1 e0 04             	shl    $0x4,%eax
  802708:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  80270d:	8b 00                	mov    (%eax),%eax
  80270f:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802712:	89 50 06             	mov    %edx,0x6(%eax)
  802715:	eb 12                	jmp    802729 <alloc_block+0x3a1>
  802717:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80271a:	48                   	dec    %eax
  80271b:	c1 e0 04             	shl    $0x4,%eax
  80271e:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  802724:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802727:	89 02                	mov    %eax,(%edx)
  802729:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80272c:	48                   	dec    %eax
  80272d:	c1 e0 04             	shl    $0x4,%eax
  802730:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  802736:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802739:	89 02                	mov    %eax,(%edx)
  80273b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80273e:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802745:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802748:	48                   	dec    %eax
  802749:	89 c2                	mov    %eax,%edx
  80274b:	c1 e2 04             	shl    $0x4,%edx
  80274e:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802754:	8b 12                	mov    (%edx),%edx
  802756:	42                   	inc    %edx
  802757:	c1 e0 04             	shl    $0x4,%eax
  80275a:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  80275f:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  802761:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  802764:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802767:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80276a:	0f 87 c5 fd ff ff    	ja     802535 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  802770:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802773:	c1 e0 04             	shl    $0x4,%eax
  802776:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  80277b:	8b 00                	mov    (%eax),%eax
  80277d:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  802780:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  802784:	75 14                	jne    80279a <alloc_block+0x412>
  802786:	83 ec 04             	sub    $0x4,%esp
  802789:	68 a3 34 80 00       	push   $0x8034a3
  80278e:	6a 6e                	push   $0x6e
  802790:	68 8b 34 80 00       	push   $0x80348b
  802795:	e8 35 dc ff ff       	call   8003cf <_panic>
  80279a:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80279d:	8b 40 02             	mov    0x2(%eax),%eax
  8027a0:	85 c0                	test   %eax,%eax
  8027a2:	74 11                	je     8027b5 <alloc_block+0x42d>
  8027a4:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8027a7:	8b 40 02             	mov    0x2(%eax),%eax
  8027aa:	8b 55 bc             	mov    -0x44(%ebp),%edx
  8027ad:	8b 52 06             	mov    0x6(%edx),%edx
  8027b0:	89 50 06             	mov    %edx,0x6(%eax)
  8027b3:	eb 14                	jmp    8027c9 <alloc_block+0x441>
  8027b5:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8027b8:	8b 40 06             	mov    0x6(%eax),%eax
  8027bb:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8027be:	c1 e2 04             	shl    $0x4,%edx
  8027c1:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  8027c7:	89 02                	mov    %eax,(%edx)
  8027c9:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8027cc:	8b 40 06             	mov    0x6(%eax),%eax
  8027cf:	85 c0                	test   %eax,%eax
  8027d1:	74 11                	je     8027e4 <alloc_block+0x45c>
  8027d3:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8027d6:	8b 40 06             	mov    0x6(%eax),%eax
  8027d9:	8b 55 bc             	mov    -0x44(%ebp),%edx
  8027dc:	8b 52 02             	mov    0x2(%edx),%edx
  8027df:	89 50 02             	mov    %edx,0x2(%eax)
  8027e2:	eb 14                	jmp    8027f8 <alloc_block+0x470>
  8027e4:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8027e7:	8b 40 02             	mov    0x2(%eax),%eax
  8027ea:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8027ed:	c1 e2 04             	shl    $0x4,%edx
  8027f0:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  8027f6:	89 02                	mov    %eax,(%edx)
  8027f8:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8027fb:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802802:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802805:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80280c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80280f:	c1 e0 04             	shl    $0x4,%eax
  802812:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802817:	8b 00                	mov    (%eax),%eax
  802819:	8d 50 ff             	lea    -0x1(%eax),%edx
  80281c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80281f:	c1 e0 04             	shl    $0x4,%eax
  802822:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802827:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  802829:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80282c:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  802830:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802833:	83 c0 0a             	add    $0xa,%eax
  802836:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  802839:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  80283c:	c9                   	leave  
  80283d:	c3                   	ret    

0080283e <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  80283e:	55                   	push   %ebp
  80283f:	89 e5                	mov    %esp,%ebp
  802841:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  802844:	8b 45 08             	mov    0x8(%ebp),%eax
  802847:	83 e8 0a             	sub    $0xa,%eax
  80284a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  80284d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802850:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  802853:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802856:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  80285a:	e9 1a 01 00 00       	jmp    802979 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  80285f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802862:	83 c0 0a             	add    $0xa,%eax
  802865:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  802868:	ff 75 ec             	pushl  -0x14(%ebp)
  80286b:	e8 e8 fa ff ff       	call   802358 <get_block_size>
  802870:	83 c4 04             	add    $0x4,%esp
  802873:	33 45 f4             	xor    -0xc(%ebp),%eax
  802876:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  802879:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80287c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  80287f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802882:	8a 40 01             	mov    0x1(%eax),%al
  802885:	3c 01                	cmp    $0x1,%al
  802887:	0f 85 f9 00 00 00    	jne    802986 <free_block+0x148>
  80288d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802890:	8a 10                	mov    (%eax),%dl
  802892:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802895:	8a 00                	mov    (%eax),%al
  802897:	38 c2                	cmp    %al,%dl
  802899:	0f 85 e7 00 00 00    	jne    802986 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  80289f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8028a2:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8028a5:	73 06                	jae    8028ad <free_block+0x6f>
  8028a7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8028aa:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  8028ad:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8028b1:	75 17                	jne    8028ca <free_block+0x8c>
  8028b3:	83 ec 04             	sub    $0x4,%esp
  8028b6:	68 a3 34 80 00       	push   $0x8034a3
  8028bb:	68 83 00 00 00       	push   $0x83
  8028c0:	68 8b 34 80 00       	push   $0x80348b
  8028c5:	e8 05 db ff ff       	call   8003cf <_panic>
  8028ca:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028cd:	8b 40 02             	mov    0x2(%eax),%eax
  8028d0:	85 c0                	test   %eax,%eax
  8028d2:	74 11                	je     8028e5 <free_block+0xa7>
  8028d4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028d7:	8b 40 02             	mov    0x2(%eax),%eax
  8028da:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8028dd:	8b 52 06             	mov    0x6(%edx),%edx
  8028e0:	89 50 06             	mov    %edx,0x6(%eax)
  8028e3:	eb 19                	jmp    8028fe <free_block+0xc0>
  8028e5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028e8:	8a 00                	mov    (%eax),%al
  8028ea:	0f b6 d0             	movzbl %al,%edx
  8028ed:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028f0:	8b 40 06             	mov    0x6(%eax),%eax
  8028f3:	c1 e2 04             	shl    $0x4,%edx
  8028f6:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  8028fc:	89 02                	mov    %eax,(%edx)
  8028fe:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802901:	8b 40 06             	mov    0x6(%eax),%eax
  802904:	85 c0                	test   %eax,%eax
  802906:	74 11                	je     802919 <free_block+0xdb>
  802908:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80290b:	8b 40 06             	mov    0x6(%eax),%eax
  80290e:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802911:	8b 52 02             	mov    0x2(%edx),%edx
  802914:	89 50 02             	mov    %edx,0x2(%eax)
  802917:	eb 19                	jmp    802932 <free_block+0xf4>
  802919:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80291c:	8a 00                	mov    (%eax),%al
  80291e:	0f b6 d0             	movzbl %al,%edx
  802921:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802924:	8b 40 02             	mov    0x2(%eax),%eax
  802927:	c1 e2 04             	shl    $0x4,%edx
  80292a:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  802930:	89 02                	mov    %eax,(%edx)
  802932:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802935:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80293c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80293f:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802946:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802949:	8a 00                	mov    (%eax),%al
  80294b:	0f b6 c0             	movzbl %al,%eax
  80294e:	89 c2                	mov    %eax,%edx
  802950:	c1 e2 04             	shl    $0x4,%edx
  802953:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802959:	8b 12                	mov    (%edx),%edx
  80295b:	4a                   	dec    %edx
  80295c:	c1 e0 04             	shl    $0x4,%eax
  80295f:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802964:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  802966:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802969:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  80296c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80296f:	8a 00                	mov    (%eax),%al
  802971:	8d 50 01             	lea    0x1(%eax),%edx
  802974:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802977:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802979:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80297c:	8a 00                	mov    (%eax),%al
  80297e:	3c 0b                	cmp    $0xb,%al
  802980:	0f 86 d9 fe ff ff    	jbe    80285f <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  802986:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802989:	8a 00                	mov    (%eax),%al
  80298b:	3c 0b                	cmp    $0xb,%al
  80298d:	76 1c                	jbe    8029ab <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  80298f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802992:	83 c0 0a             	add    $0xa,%eax
  802995:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  802998:	83 ec 0c             	sub    $0xc,%esp
  80299b:	ff 75 e0             	pushl  -0x20(%ebp)
  80299e:	e8 b9 ed ff ff       	call   80175c <delete_buddy_space>
  8029a3:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  8029a6:	e9 af 00 00 00       	jmp    802a5a <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  8029ab:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8029af:	75 17                	jne    8029c8 <free_block+0x18a>
  8029b1:	83 ec 04             	sub    $0x4,%esp
  8029b4:	68 68 34 80 00       	push   $0x803468
  8029b9:	68 8d 00 00 00       	push   $0x8d
  8029be:	68 8b 34 80 00       	push   $0x80348b
  8029c3:	e8 07 da ff ff       	call   8003cf <_panic>
  8029c8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029cb:	8a 00                	mov    (%eax),%al
  8029cd:	0f b6 c0             	movzbl %al,%eax
  8029d0:	c1 e0 04             	shl    $0x4,%eax
  8029d3:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  8029d8:	8b 10                	mov    (%eax),%edx
  8029da:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029dd:	89 50 02             	mov    %edx,0x2(%eax)
  8029e0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029e3:	8b 40 02             	mov    0x2(%eax),%eax
  8029e6:	85 c0                	test   %eax,%eax
  8029e8:	74 1a                	je     802a04 <free_block+0x1c6>
  8029ea:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029ed:	8a 00                	mov    (%eax),%al
  8029ef:	0f b6 c0             	movzbl %al,%eax
  8029f2:	c1 e0 04             	shl    $0x4,%eax
  8029f5:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  8029fa:	8b 00                	mov    (%eax),%eax
  8029fc:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8029ff:	89 50 06             	mov    %edx,0x6(%eax)
  802a02:	eb 16                	jmp    802a1a <free_block+0x1dc>
  802a04:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a07:	8a 00                	mov    (%eax),%al
  802a09:	0f b6 c0             	movzbl %al,%eax
  802a0c:	c1 e0 04             	shl    $0x4,%eax
  802a0f:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  802a15:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a18:	89 02                	mov    %eax,(%edx)
  802a1a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a1d:	8a 00                	mov    (%eax),%al
  802a1f:	0f b6 c0             	movzbl %al,%eax
  802a22:	c1 e0 04             	shl    $0x4,%eax
  802a25:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  802a2b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a2e:	89 02                	mov    %eax,(%edx)
  802a30:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a33:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802a3a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a3d:	8a 00                	mov    (%eax),%al
  802a3f:	0f b6 c0             	movzbl %al,%eax
  802a42:	89 c2                	mov    %eax,%edx
  802a44:	c1 e2 04             	shl    $0x4,%edx
  802a47:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802a4d:	8b 12                	mov    (%edx),%edx
  802a4f:	42                   	inc    %edx
  802a50:	c1 e0 04             	shl    $0x4,%eax
  802a53:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802a58:	89 10                	mov    %edx,(%eax)
}
  802a5a:	90                   	nop
  802a5b:	c9                   	leave  
  802a5c:	c3                   	ret    

00802a5d <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  802a5d:	55                   	push   %ebp
  802a5e:	89 e5                	mov    %esp,%ebp
  802a60:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  802a63:	83 ec 04             	sub    $0x4,%esp
  802a66:	68 c4 34 80 00       	push   $0x8034c4
  802a6b:	68 9c 00 00 00       	push   $0x9c
  802a70:	68 8b 34 80 00       	push   $0x80348b
  802a75:	e8 55 d9 ff ff       	call   8003cf <_panic>
  802a7a:	66 90                	xchg   %ax,%ax

00802a7c <__udivdi3>:
  802a7c:	55                   	push   %ebp
  802a7d:	57                   	push   %edi
  802a7e:	56                   	push   %esi
  802a7f:	53                   	push   %ebx
  802a80:	83 ec 1c             	sub    $0x1c,%esp
  802a83:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  802a87:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  802a8b:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802a8f:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  802a93:	89 ca                	mov    %ecx,%edx
  802a95:	89 f8                	mov    %edi,%eax
  802a97:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  802a9b:	85 f6                	test   %esi,%esi
  802a9d:	75 2d                	jne    802acc <__udivdi3+0x50>
  802a9f:	39 cf                	cmp    %ecx,%edi
  802aa1:	77 65                	ja     802b08 <__udivdi3+0x8c>
  802aa3:	89 fd                	mov    %edi,%ebp
  802aa5:	85 ff                	test   %edi,%edi
  802aa7:	75 0b                	jne    802ab4 <__udivdi3+0x38>
  802aa9:	b8 01 00 00 00       	mov    $0x1,%eax
  802aae:	31 d2                	xor    %edx,%edx
  802ab0:	f7 f7                	div    %edi
  802ab2:	89 c5                	mov    %eax,%ebp
  802ab4:	31 d2                	xor    %edx,%edx
  802ab6:	89 c8                	mov    %ecx,%eax
  802ab8:	f7 f5                	div    %ebp
  802aba:	89 c1                	mov    %eax,%ecx
  802abc:	89 d8                	mov    %ebx,%eax
  802abe:	f7 f5                	div    %ebp
  802ac0:	89 cf                	mov    %ecx,%edi
  802ac2:	89 fa                	mov    %edi,%edx
  802ac4:	83 c4 1c             	add    $0x1c,%esp
  802ac7:	5b                   	pop    %ebx
  802ac8:	5e                   	pop    %esi
  802ac9:	5f                   	pop    %edi
  802aca:	5d                   	pop    %ebp
  802acb:	c3                   	ret    
  802acc:	39 ce                	cmp    %ecx,%esi
  802ace:	77 28                	ja     802af8 <__udivdi3+0x7c>
  802ad0:	0f bd fe             	bsr    %esi,%edi
  802ad3:	83 f7 1f             	xor    $0x1f,%edi
  802ad6:	75 40                	jne    802b18 <__udivdi3+0x9c>
  802ad8:	39 ce                	cmp    %ecx,%esi
  802ada:	72 0a                	jb     802ae6 <__udivdi3+0x6a>
  802adc:	3b 44 24 08          	cmp    0x8(%esp),%eax
  802ae0:	0f 87 9e 00 00 00    	ja     802b84 <__udivdi3+0x108>
  802ae6:	b8 01 00 00 00       	mov    $0x1,%eax
  802aeb:	89 fa                	mov    %edi,%edx
  802aed:	83 c4 1c             	add    $0x1c,%esp
  802af0:	5b                   	pop    %ebx
  802af1:	5e                   	pop    %esi
  802af2:	5f                   	pop    %edi
  802af3:	5d                   	pop    %ebp
  802af4:	c3                   	ret    
  802af5:	8d 76 00             	lea    0x0(%esi),%esi
  802af8:	31 ff                	xor    %edi,%edi
  802afa:	31 c0                	xor    %eax,%eax
  802afc:	89 fa                	mov    %edi,%edx
  802afe:	83 c4 1c             	add    $0x1c,%esp
  802b01:	5b                   	pop    %ebx
  802b02:	5e                   	pop    %esi
  802b03:	5f                   	pop    %edi
  802b04:	5d                   	pop    %ebp
  802b05:	c3                   	ret    
  802b06:	66 90                	xchg   %ax,%ax
  802b08:	89 d8                	mov    %ebx,%eax
  802b0a:	f7 f7                	div    %edi
  802b0c:	31 ff                	xor    %edi,%edi
  802b0e:	89 fa                	mov    %edi,%edx
  802b10:	83 c4 1c             	add    $0x1c,%esp
  802b13:	5b                   	pop    %ebx
  802b14:	5e                   	pop    %esi
  802b15:	5f                   	pop    %edi
  802b16:	5d                   	pop    %ebp
  802b17:	c3                   	ret    
  802b18:	bd 20 00 00 00       	mov    $0x20,%ebp
  802b1d:	89 eb                	mov    %ebp,%ebx
  802b1f:	29 fb                	sub    %edi,%ebx
  802b21:	89 f9                	mov    %edi,%ecx
  802b23:	d3 e6                	shl    %cl,%esi
  802b25:	89 c5                	mov    %eax,%ebp
  802b27:	88 d9                	mov    %bl,%cl
  802b29:	d3 ed                	shr    %cl,%ebp
  802b2b:	89 e9                	mov    %ebp,%ecx
  802b2d:	09 f1                	or     %esi,%ecx
  802b2f:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  802b33:	89 f9                	mov    %edi,%ecx
  802b35:	d3 e0                	shl    %cl,%eax
  802b37:	89 c5                	mov    %eax,%ebp
  802b39:	89 d6                	mov    %edx,%esi
  802b3b:	88 d9                	mov    %bl,%cl
  802b3d:	d3 ee                	shr    %cl,%esi
  802b3f:	89 f9                	mov    %edi,%ecx
  802b41:	d3 e2                	shl    %cl,%edx
  802b43:	8b 44 24 08          	mov    0x8(%esp),%eax
  802b47:	88 d9                	mov    %bl,%cl
  802b49:	d3 e8                	shr    %cl,%eax
  802b4b:	09 c2                	or     %eax,%edx
  802b4d:	89 d0                	mov    %edx,%eax
  802b4f:	89 f2                	mov    %esi,%edx
  802b51:	f7 74 24 0c          	divl   0xc(%esp)
  802b55:	89 d6                	mov    %edx,%esi
  802b57:	89 c3                	mov    %eax,%ebx
  802b59:	f7 e5                	mul    %ebp
  802b5b:	39 d6                	cmp    %edx,%esi
  802b5d:	72 19                	jb     802b78 <__udivdi3+0xfc>
  802b5f:	74 0b                	je     802b6c <__udivdi3+0xf0>
  802b61:	89 d8                	mov    %ebx,%eax
  802b63:	31 ff                	xor    %edi,%edi
  802b65:	e9 58 ff ff ff       	jmp    802ac2 <__udivdi3+0x46>
  802b6a:	66 90                	xchg   %ax,%ax
  802b6c:	8b 54 24 08          	mov    0x8(%esp),%edx
  802b70:	89 f9                	mov    %edi,%ecx
  802b72:	d3 e2                	shl    %cl,%edx
  802b74:	39 c2                	cmp    %eax,%edx
  802b76:	73 e9                	jae    802b61 <__udivdi3+0xe5>
  802b78:	8d 43 ff             	lea    -0x1(%ebx),%eax
  802b7b:	31 ff                	xor    %edi,%edi
  802b7d:	e9 40 ff ff ff       	jmp    802ac2 <__udivdi3+0x46>
  802b82:	66 90                	xchg   %ax,%ax
  802b84:	31 c0                	xor    %eax,%eax
  802b86:	e9 37 ff ff ff       	jmp    802ac2 <__udivdi3+0x46>
  802b8b:	90                   	nop

00802b8c <__umoddi3>:
  802b8c:	55                   	push   %ebp
  802b8d:	57                   	push   %edi
  802b8e:	56                   	push   %esi
  802b8f:	53                   	push   %ebx
  802b90:	83 ec 1c             	sub    $0x1c,%esp
  802b93:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  802b97:	8b 74 24 34          	mov    0x34(%esp),%esi
  802b9b:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802b9f:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  802ba3:	89 44 24 0c          	mov    %eax,0xc(%esp)
  802ba7:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  802bab:	89 f3                	mov    %esi,%ebx
  802bad:	89 fa                	mov    %edi,%edx
  802baf:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802bb3:	89 34 24             	mov    %esi,(%esp)
  802bb6:	85 c0                	test   %eax,%eax
  802bb8:	75 1a                	jne    802bd4 <__umoddi3+0x48>
  802bba:	39 f7                	cmp    %esi,%edi
  802bbc:	0f 86 a2 00 00 00    	jbe    802c64 <__umoddi3+0xd8>
  802bc2:	89 c8                	mov    %ecx,%eax
  802bc4:	89 f2                	mov    %esi,%edx
  802bc6:	f7 f7                	div    %edi
  802bc8:	89 d0                	mov    %edx,%eax
  802bca:	31 d2                	xor    %edx,%edx
  802bcc:	83 c4 1c             	add    $0x1c,%esp
  802bcf:	5b                   	pop    %ebx
  802bd0:	5e                   	pop    %esi
  802bd1:	5f                   	pop    %edi
  802bd2:	5d                   	pop    %ebp
  802bd3:	c3                   	ret    
  802bd4:	39 f0                	cmp    %esi,%eax
  802bd6:	0f 87 ac 00 00 00    	ja     802c88 <__umoddi3+0xfc>
  802bdc:	0f bd e8             	bsr    %eax,%ebp
  802bdf:	83 f5 1f             	xor    $0x1f,%ebp
  802be2:	0f 84 ac 00 00 00    	je     802c94 <__umoddi3+0x108>
  802be8:	bf 20 00 00 00       	mov    $0x20,%edi
  802bed:	29 ef                	sub    %ebp,%edi
  802bef:	89 fe                	mov    %edi,%esi
  802bf1:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  802bf5:	89 e9                	mov    %ebp,%ecx
  802bf7:	d3 e0                	shl    %cl,%eax
  802bf9:	89 d7                	mov    %edx,%edi
  802bfb:	89 f1                	mov    %esi,%ecx
  802bfd:	d3 ef                	shr    %cl,%edi
  802bff:	09 c7                	or     %eax,%edi
  802c01:	89 e9                	mov    %ebp,%ecx
  802c03:	d3 e2                	shl    %cl,%edx
  802c05:	89 14 24             	mov    %edx,(%esp)
  802c08:	89 d8                	mov    %ebx,%eax
  802c0a:	d3 e0                	shl    %cl,%eax
  802c0c:	89 c2                	mov    %eax,%edx
  802c0e:	8b 44 24 08          	mov    0x8(%esp),%eax
  802c12:	d3 e0                	shl    %cl,%eax
  802c14:	89 44 24 04          	mov    %eax,0x4(%esp)
  802c18:	8b 44 24 08          	mov    0x8(%esp),%eax
  802c1c:	89 f1                	mov    %esi,%ecx
  802c1e:	d3 e8                	shr    %cl,%eax
  802c20:	09 d0                	or     %edx,%eax
  802c22:	d3 eb                	shr    %cl,%ebx
  802c24:	89 da                	mov    %ebx,%edx
  802c26:	f7 f7                	div    %edi
  802c28:	89 d3                	mov    %edx,%ebx
  802c2a:	f7 24 24             	mull   (%esp)
  802c2d:	89 c6                	mov    %eax,%esi
  802c2f:	89 d1                	mov    %edx,%ecx
  802c31:	39 d3                	cmp    %edx,%ebx
  802c33:	0f 82 87 00 00 00    	jb     802cc0 <__umoddi3+0x134>
  802c39:	0f 84 91 00 00 00    	je     802cd0 <__umoddi3+0x144>
  802c3f:	8b 54 24 04          	mov    0x4(%esp),%edx
  802c43:	29 f2                	sub    %esi,%edx
  802c45:	19 cb                	sbb    %ecx,%ebx
  802c47:	89 d8                	mov    %ebx,%eax
  802c49:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  802c4d:	d3 e0                	shl    %cl,%eax
  802c4f:	89 e9                	mov    %ebp,%ecx
  802c51:	d3 ea                	shr    %cl,%edx
  802c53:	09 d0                	or     %edx,%eax
  802c55:	89 e9                	mov    %ebp,%ecx
  802c57:	d3 eb                	shr    %cl,%ebx
  802c59:	89 da                	mov    %ebx,%edx
  802c5b:	83 c4 1c             	add    $0x1c,%esp
  802c5e:	5b                   	pop    %ebx
  802c5f:	5e                   	pop    %esi
  802c60:	5f                   	pop    %edi
  802c61:	5d                   	pop    %ebp
  802c62:	c3                   	ret    
  802c63:	90                   	nop
  802c64:	89 fd                	mov    %edi,%ebp
  802c66:	85 ff                	test   %edi,%edi
  802c68:	75 0b                	jne    802c75 <__umoddi3+0xe9>
  802c6a:	b8 01 00 00 00       	mov    $0x1,%eax
  802c6f:	31 d2                	xor    %edx,%edx
  802c71:	f7 f7                	div    %edi
  802c73:	89 c5                	mov    %eax,%ebp
  802c75:	89 f0                	mov    %esi,%eax
  802c77:	31 d2                	xor    %edx,%edx
  802c79:	f7 f5                	div    %ebp
  802c7b:	89 c8                	mov    %ecx,%eax
  802c7d:	f7 f5                	div    %ebp
  802c7f:	89 d0                	mov    %edx,%eax
  802c81:	e9 44 ff ff ff       	jmp    802bca <__umoddi3+0x3e>
  802c86:	66 90                	xchg   %ax,%ax
  802c88:	89 c8                	mov    %ecx,%eax
  802c8a:	89 f2                	mov    %esi,%edx
  802c8c:	83 c4 1c             	add    $0x1c,%esp
  802c8f:	5b                   	pop    %ebx
  802c90:	5e                   	pop    %esi
  802c91:	5f                   	pop    %edi
  802c92:	5d                   	pop    %ebp
  802c93:	c3                   	ret    
  802c94:	3b 04 24             	cmp    (%esp),%eax
  802c97:	72 06                	jb     802c9f <__umoddi3+0x113>
  802c99:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  802c9d:	77 0f                	ja     802cae <__umoddi3+0x122>
  802c9f:	89 f2                	mov    %esi,%edx
  802ca1:	29 f9                	sub    %edi,%ecx
  802ca3:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  802ca7:	89 14 24             	mov    %edx,(%esp)
  802caa:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802cae:	8b 44 24 04          	mov    0x4(%esp),%eax
  802cb2:	8b 14 24             	mov    (%esp),%edx
  802cb5:	83 c4 1c             	add    $0x1c,%esp
  802cb8:	5b                   	pop    %ebx
  802cb9:	5e                   	pop    %esi
  802cba:	5f                   	pop    %edi
  802cbb:	5d                   	pop    %ebp
  802cbc:	c3                   	ret    
  802cbd:	8d 76 00             	lea    0x0(%esi),%esi
  802cc0:	2b 04 24             	sub    (%esp),%eax
  802cc3:	19 fa                	sbb    %edi,%edx
  802cc5:	89 d1                	mov    %edx,%ecx
  802cc7:	89 c6                	mov    %eax,%esi
  802cc9:	e9 71 ff ff ff       	jmp    802c3f <__umoddi3+0xb3>
  802cce:	66 90                	xchg   %ax,%ax
  802cd0:	39 44 24 04          	cmp    %eax,0x4(%esp)
  802cd4:	72 ea                	jb     802cc0 <__umoddi3+0x134>
  802cd6:	89 d9                	mov    %ebx,%ecx
  802cd8:	e9 62 ff ff ff       	jmp    802c3f <__umoddi3+0xb3>
