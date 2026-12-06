
obj/user/fib_loop:     file format elf32-i386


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
  800031:	e8 41 01 00 00       	call   800177 <libmain>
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
	atomic_readline("Please enter Fibonacci index:", buff1);
  800048:	83 ec 08             	sub    $0x8,%esp
  80004b:	8d 85 e8 fe ff ff    	lea    -0x118(%ebp),%eax
  800051:	50                   	push   %eax
  800052:	68 00 33 80 00       	push   $0x803300
  800057:	e8 50 0c 00 00       	call   800cac <atomic_readline>
  80005c:	83 c4 10             	add    $0x10,%esp
	index = strtol(buff1, NULL, 10);
  80005f:	83 ec 04             	sub    $0x4,%esp
  800062:	6a 0a                	push   $0xa
  800064:	6a 00                	push   $0x0
  800066:	8d 85 e8 fe ff ff    	lea    -0x118(%ebp),%eax
  80006c:	50                   	push   %eax
  80006d:	e8 52 11 00 00       	call   8011c4 <strtol>
  800072:	83 c4 10             	add    $0x10,%esp
  800075:	89 45 f4             	mov    %eax,-0xc(%ebp)

	int64 *memo = malloc((index+1) * sizeof(int64));
  800078:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80007b:	40                   	inc    %eax
  80007c:	c1 e0 03             	shl    $0x3,%eax
  80007f:	83 ec 0c             	sub    $0xc,%esp
  800082:	50                   	push   %eax
  800083:	e8 46 17 00 00       	call   8017ce <malloc>
  800088:	83 c4 10             	add    $0x10,%esp
  80008b:	89 45 f0             	mov    %eax,-0x10(%ebp)

	int64 res = fibonacci(index, memo) ;
  80008e:	83 ec 08             	sub    $0x8,%esp
  800091:	ff 75 f0             	pushl  -0x10(%ebp)
  800094:	ff 75 f4             	pushl  -0xc(%ebp)
  800097:	e8 35 00 00 00       	call   8000d1 <fibonacci>
  80009c:	83 c4 10             	add    $0x10,%esp
  80009f:	89 45 e8             	mov    %eax,-0x18(%ebp)
  8000a2:	89 55 ec             	mov    %edx,-0x14(%ebp)

	free(memo);
  8000a5:	83 ec 0c             	sub    $0xc,%esp
  8000a8:	ff 75 f0             	pushl  -0x10(%ebp)
  8000ab:	e8 68 19 00 00       	call   801a18 <free>
  8000b0:	83 c4 10             	add    $0x10,%esp

	atomic_cprintf("Fibonacci #%d = %lld\n",index, res);
  8000b3:	ff 75 ec             	pushl  -0x14(%ebp)
  8000b6:	ff 75 e8             	pushl  -0x18(%ebp)
  8000b9:	ff 75 f4             	pushl  -0xc(%ebp)
  8000bc:	68 1e 33 80 00       	push   $0x80331e
  8000c1:	e8 80 04 00 00       	call   800546 <atomic_cprintf>
  8000c6:	83 c4 10             	add    $0x10,%esp
	//To indicate that it's completed successfully
		inctst();
  8000c9:	e8 bf 20 00 00       	call   80218d <inctst>
	return;
  8000ce:	90                   	nop
}
  8000cf:	c9                   	leave  
  8000d0:	c3                   	ret    

008000d1 <fibonacci>:


int64 fibonacci(int n, int64 *memo)
{
  8000d1:	55                   	push   %ebp
  8000d2:	89 e5                	mov    %esp,%ebp
  8000d4:	56                   	push   %esi
  8000d5:	53                   	push   %ebx
  8000d6:	83 ec 10             	sub    $0x10,%esp
	for (int i = 0; i <= n; ++i)
  8000d9:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8000e0:	eb 72                	jmp    800154 <fibonacci+0x83>
	{
		if (i <= 1)
  8000e2:	83 7d f4 01          	cmpl   $0x1,-0xc(%ebp)
  8000e6:	7f 1e                	jg     800106 <fibonacci+0x35>
			memo[i] = 1;
  8000e8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8000eb:	8d 14 c5 00 00 00 00 	lea    0x0(,%eax,8),%edx
  8000f2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8000f5:	01 d0                	add    %edx,%eax
  8000f7:	c7 00 01 00 00 00    	movl   $0x1,(%eax)
  8000fd:	c7 40 04 00 00 00 00 	movl   $0x0,0x4(%eax)
  800104:	eb 4b                	jmp    800151 <fibonacci+0x80>
		else
			memo[i] = memo[i-1] + memo[i-2] ;
  800106:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800109:	8d 14 c5 00 00 00 00 	lea    0x0(,%eax,8),%edx
  800110:	8b 45 0c             	mov    0xc(%ebp),%eax
  800113:	8d 34 02             	lea    (%edx,%eax,1),%esi
  800116:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800119:	05 ff ff ff 1f       	add    $0x1fffffff,%eax
  80011e:	8d 14 c5 00 00 00 00 	lea    0x0(,%eax,8),%edx
  800125:	8b 45 0c             	mov    0xc(%ebp),%eax
  800128:	01 d0                	add    %edx,%eax
  80012a:	8b 08                	mov    (%eax),%ecx
  80012c:	8b 58 04             	mov    0x4(%eax),%ebx
  80012f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800132:	05 fe ff ff 1f       	add    $0x1ffffffe,%eax
  800137:	8d 14 c5 00 00 00 00 	lea    0x0(,%eax,8),%edx
  80013e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800141:	01 d0                	add    %edx,%eax
  800143:	8b 50 04             	mov    0x4(%eax),%edx
  800146:	8b 00                	mov    (%eax),%eax
  800148:	01 c8                	add    %ecx,%eax
  80014a:	11 da                	adc    %ebx,%edx
  80014c:	89 06                	mov    %eax,(%esi)
  80014e:	89 56 04             	mov    %edx,0x4(%esi)
}


int64 fibonacci(int n, int64 *memo)
{
	for (int i = 0; i <= n; ++i)
  800151:	ff 45 f4             	incl   -0xc(%ebp)
  800154:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800157:	3b 45 08             	cmp    0x8(%ebp),%eax
  80015a:	7e 86                	jle    8000e2 <fibonacci+0x11>
		if (i <= 1)
			memo[i] = 1;
		else
			memo[i] = memo[i-1] + memo[i-2] ;
	}
	return memo[n];
  80015c:	8b 45 08             	mov    0x8(%ebp),%eax
  80015f:	8d 14 c5 00 00 00 00 	lea    0x0(,%eax,8),%edx
  800166:	8b 45 0c             	mov    0xc(%ebp),%eax
  800169:	01 d0                	add    %edx,%eax
  80016b:	8b 50 04             	mov    0x4(%eax),%edx
  80016e:	8b 00                	mov    (%eax),%eax
}
  800170:	83 c4 10             	add    $0x10,%esp
  800173:	5b                   	pop    %ebx
  800174:	5e                   	pop    %esi
  800175:	5d                   	pop    %ebp
  800176:	c3                   	ret    

00800177 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  800177:	55                   	push   %ebp
  800178:	89 e5                	mov    %esp,%ebp
  80017a:	57                   	push   %edi
  80017b:	56                   	push   %esi
  80017c:	53                   	push   %ebx
  80017d:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  800183:	e8 fd 1e 00 00       	call   802085 <sys_getenvindex>
  800188:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  80018b:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80018e:	89 d0                	mov    %edx,%eax
  800190:	c1 e0 03             	shl    $0x3,%eax
  800193:	01 d0                	add    %edx,%eax
  800195:	c1 e0 07             	shl    $0x7,%eax
  800198:	01 d0                	add    %edx,%eax
  80019a:	c1 e0 02             	shl    $0x2,%eax
  80019d:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  8001a2:	a3 20 40 80 00       	mov    %eax,0x804020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  8001a7:	a1 20 40 80 00       	mov    0x804020,%eax
  8001ac:	8a 40 18             	mov    0x18(%eax),%al
  8001af:	84 c0                	test   %al,%al
  8001b1:	74 0d                	je     8001c0 <libmain+0x49>
		binaryname = myEnv->prog_name;
  8001b3:	a1 20 40 80 00       	mov    0x804020,%eax
  8001b8:	83 c0 18             	add    $0x18,%eax
  8001bb:	a3 04 40 80 00       	mov    %eax,0x804004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  8001c0:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8001c4:	7e 0a                	jle    8001d0 <libmain+0x59>
		binaryname = argv[0];
  8001c6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8001c9:	8b 00                	mov    (%eax),%eax
  8001cb:	a3 04 40 80 00       	mov    %eax,0x804004

	// call user main routine
	_main(argc, argv);
  8001d0:	83 ec 08             	sub    $0x8,%esp
  8001d3:	ff 75 0c             	pushl  0xc(%ebp)
  8001d6:	ff 75 08             	pushl  0x8(%ebp)
  8001d9:	e8 5a fe ff ff       	call   800038 <_main>
  8001de:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  8001e1:	a1 00 40 80 00       	mov    0x804000,%eax
  8001e6:	85 c0                	test   %eax,%eax
  8001e8:	0f 84 d4 01 00 00    	je     8003c2 <libmain+0x24b>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8001ee:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8001f4:	bb af 34 80 00       	mov    $0x8034af,%ebx
  8001f9:	ba 0e 00 00 00       	mov    $0xe,%edx
  8001fe:	89 c7                	mov    %eax,%edi
  800200:	89 de                	mov    %ebx,%esi
  800202:	89 d1                	mov    %edx,%ecx
  800204:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800206:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  80020c:	b9 56 00 00 00       	mov    $0x56,%ecx
  800211:	b0 00                	mov    $0x0,%al
  800213:	89 d7                	mov    %edx,%edi
  800215:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  800217:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  80021e:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800221:	83 ec 08             	sub    $0x8,%esp
  800224:	50                   	push   %eax
  800225:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80022b:	50                   	push   %eax
  80022c:	e8 54 20 00 00       	call   802285 <sys_utilities>
  800231:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800234:	e8 d4 1b 00 00       	call   801e0d <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800239:	83 ec 0c             	sub    $0xc,%esp
  80023c:	68 4c 33 80 00       	push   $0x80334c
  800241:	e8 8e 02 00 00       	call   8004d4 <cprintf>
  800246:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800249:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80024c:	85 c0                	test   %eax,%eax
  80024e:	74 58                	je     8002a8 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800250:	e8 4e 20 00 00       	call   8022a3 <sys_get_optimal_num_faults>
  800255:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800258:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80025e:	bb 13 35 80 00       	mov    $0x803513,%ebx
  800263:	ba 11 00 00 00       	mov    $0x11,%edx
  800268:	89 c7                	mov    %eax,%edi
  80026a:	89 de                	mov    %ebx,%esi
  80026c:	89 d1                	mov    %edx,%ecx
  80026e:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800270:	8d 55 85             	lea    -0x7b(%ebp),%edx
  800273:	b9 53 00 00 00       	mov    $0x53,%ecx
  800278:	b0 00                	mov    $0x0,%al
  80027a:	89 d7                	mov    %edx,%edi
  80027c:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  80027e:	83 ec 08             	sub    $0x8,%esp
  800281:	ff 75 dc             	pushl  -0x24(%ebp)
  800284:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80028a:	50                   	push   %eax
  80028b:	e8 f5 1f 00 00       	call   802285 <sys_utilities>
  800290:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800293:	83 ec 08             	sub    $0x8,%esp
  800296:	ff 75 dc             	pushl  -0x24(%ebp)
  800299:	68 74 33 80 00       	push   $0x803374
  80029e:	e8 31 02 00 00       	call   8004d4 <cprintf>
  8002a3:	83 c4 10             	add    $0x10,%esp
  8002a6:	eb 59                	jmp    800301 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8002a8:	a1 20 40 80 00       	mov    0x804020,%eax
  8002ad:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  8002b3:	a1 20 40 80 00       	mov    0x804020,%eax
  8002b8:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8002be:	83 ec 04             	sub    $0x4,%esp
  8002c1:	52                   	push   %edx
  8002c2:	50                   	push   %eax
  8002c3:	68 98 33 80 00       	push   $0x803398
  8002c8:	e8 07 02 00 00       	call   8004d4 <cprintf>
  8002cd:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8002d0:	a1 20 40 80 00       	mov    0x804020,%eax
  8002d5:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  8002db:	a1 20 40 80 00       	mov    0x804020,%eax
  8002e0:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  8002e6:	a1 20 40 80 00       	mov    0x804020,%eax
  8002eb:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  8002f1:	51                   	push   %ecx
  8002f2:	52                   	push   %edx
  8002f3:	50                   	push   %eax
  8002f4:	68 c4 33 80 00       	push   $0x8033c4
  8002f9:	e8 d6 01 00 00       	call   8004d4 <cprintf>
  8002fe:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800301:	a1 20 40 80 00       	mov    0x804020,%eax
  800306:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  80030c:	83 ec 08             	sub    $0x8,%esp
  80030f:	50                   	push   %eax
  800310:	68 21 34 80 00       	push   $0x803421
  800315:	e8 ba 01 00 00       	call   8004d4 <cprintf>
  80031a:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  80031d:	83 ec 0c             	sub    $0xc,%esp
  800320:	68 3a 34 80 00       	push   $0x80343a
  800325:	e8 aa 01 00 00       	call   8004d4 <cprintf>
  80032a:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  80032d:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800334:	eb 29                	jmp    80035f <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800336:	a1 20 40 80 00       	mov    0x804020,%eax
  80033b:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80033e:	81 c2 74 04 00 00    	add    $0x474,%edx
  800344:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  800348:	83 ec 04             	sub    $0x4,%esp
  80034b:	50                   	push   %eax
  80034c:	ff 75 e4             	pushl  -0x1c(%ebp)
  80034f:	68 56 34 80 00       	push   $0x803456
  800354:	e8 7b 01 00 00       	call   8004d4 <cprintf>
  800359:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  80035c:	ff 45 e4             	incl   -0x1c(%ebp)
  80035f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800363:	7e d1                	jle    800336 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800365:	83 ec 0c             	sub    $0xc,%esp
  800368:	68 65 34 80 00       	push   $0x803465
  80036d:	e8 62 01 00 00       	call   8004d4 <cprintf>
  800372:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800375:	a1 20 40 80 00       	mov    0x804020,%eax
  80037a:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  800380:	83 ec 08             	sub    $0x8,%esp
  800383:	50                   	push   %eax
  800384:	68 6c 34 80 00       	push   $0x80346c
  800389:	e8 46 01 00 00       	call   8004d4 <cprintf>
  80038e:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800391:	a1 20 40 80 00       	mov    0x804020,%eax
  800396:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  80039c:	83 ec 08             	sub    $0x8,%esp
  80039f:	50                   	push   %eax
  8003a0:	68 8c 34 80 00       	push   $0x80348c
  8003a5:	e8 2a 01 00 00       	call   8004d4 <cprintf>
  8003aa:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8003ad:	83 ec 0c             	sub    $0xc,%esp
  8003b0:	68 4c 33 80 00       	push   $0x80334c
  8003b5:	e8 1a 01 00 00       	call   8004d4 <cprintf>
  8003ba:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8003bd:	e8 65 1a 00 00       	call   801e27 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8003c2:	e8 1f 00 00 00       	call   8003e6 <exit>
}
  8003c7:	90                   	nop
  8003c8:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8003cb:	5b                   	pop    %ebx
  8003cc:	5e                   	pop    %esi
  8003cd:	5f                   	pop    %edi
  8003ce:	5d                   	pop    %ebp
  8003cf:	c3                   	ret    

008003d0 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8003d0:	55                   	push   %ebp
  8003d1:	89 e5                	mov    %esp,%ebp
  8003d3:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  8003d6:	83 ec 0c             	sub    $0xc,%esp
  8003d9:	6a 00                	push   $0x0
  8003db:	e8 71 1c 00 00       	call   802051 <sys_destroy_env>
  8003e0:	83 c4 10             	add    $0x10,%esp
}
  8003e3:	90                   	nop
  8003e4:	c9                   	leave  
  8003e5:	c3                   	ret    

008003e6 <exit>:

void
exit(void)
{
  8003e6:	55                   	push   %ebp
  8003e7:	89 e5                	mov    %esp,%ebp
  8003e9:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8003ec:	e8 c6 1c 00 00       	call   8020b7 <sys_exit_env>
}
  8003f1:	90                   	nop
  8003f2:	c9                   	leave  
  8003f3:	c3                   	ret    

008003f4 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  8003f4:	55                   	push   %ebp
  8003f5:	89 e5                	mov    %esp,%ebp
  8003f7:	53                   	push   %ebx
  8003f8:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  8003fb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003fe:	8b 00                	mov    (%eax),%eax
  800400:	8d 48 01             	lea    0x1(%eax),%ecx
  800403:	8b 55 0c             	mov    0xc(%ebp),%edx
  800406:	89 0a                	mov    %ecx,(%edx)
  800408:	8b 55 08             	mov    0x8(%ebp),%edx
  80040b:	88 d1                	mov    %dl,%cl
  80040d:	8b 55 0c             	mov    0xc(%ebp),%edx
  800410:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800414:	8b 45 0c             	mov    0xc(%ebp),%eax
  800417:	8b 00                	mov    (%eax),%eax
  800419:	3d ff 00 00 00       	cmp    $0xff,%eax
  80041e:	75 30                	jne    800450 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800420:	8b 15 28 41 80 00    	mov    0x804128,%edx
  800426:	a0 40 40 80 00       	mov    0x804040,%al
  80042b:	0f b6 c0             	movzbl %al,%eax
  80042e:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800431:	8b 09                	mov    (%ecx),%ecx
  800433:	89 cb                	mov    %ecx,%ebx
  800435:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800438:	83 c1 08             	add    $0x8,%ecx
  80043b:	52                   	push   %edx
  80043c:	50                   	push   %eax
  80043d:	53                   	push   %ebx
  80043e:	51                   	push   %ecx
  80043f:	e8 85 19 00 00       	call   801dc9 <sys_cputs>
  800444:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800447:	8b 45 0c             	mov    0xc(%ebp),%eax
  80044a:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800450:	8b 45 0c             	mov    0xc(%ebp),%eax
  800453:	8b 40 04             	mov    0x4(%eax),%eax
  800456:	8d 50 01             	lea    0x1(%eax),%edx
  800459:	8b 45 0c             	mov    0xc(%ebp),%eax
  80045c:	89 50 04             	mov    %edx,0x4(%eax)
}
  80045f:	90                   	nop
  800460:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800463:	c9                   	leave  
  800464:	c3                   	ret    

00800465 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800465:	55                   	push   %ebp
  800466:	89 e5                	mov    %esp,%ebp
  800468:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  80046e:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800475:	00 00 00 
	b.cnt = 0;
  800478:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  80047f:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800482:	ff 75 0c             	pushl  0xc(%ebp)
  800485:	ff 75 08             	pushl  0x8(%ebp)
  800488:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80048e:	50                   	push   %eax
  80048f:	68 f4 03 80 00       	push   $0x8003f4
  800494:	e8 5a 02 00 00       	call   8006f3 <vprintfmt>
  800499:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  80049c:	8b 15 28 41 80 00    	mov    0x804128,%edx
  8004a2:	a0 40 40 80 00       	mov    0x804040,%al
  8004a7:	0f b6 c0             	movzbl %al,%eax
  8004aa:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  8004b0:	52                   	push   %edx
  8004b1:	50                   	push   %eax
  8004b2:	51                   	push   %ecx
  8004b3:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8004b9:	83 c0 08             	add    $0x8,%eax
  8004bc:	50                   	push   %eax
  8004bd:	e8 07 19 00 00       	call   801dc9 <sys_cputs>
  8004c2:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8004c5:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
	return b.cnt;
  8004cc:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  8004d2:	c9                   	leave  
  8004d3:	c3                   	ret    

008004d4 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  8004d4:	55                   	push   %ebp
  8004d5:	89 e5                	mov    %esp,%ebp
  8004d7:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8004da:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	va_start(ap, fmt);
  8004e1:	8d 45 0c             	lea    0xc(%ebp),%eax
  8004e4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8004e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8004ea:	83 ec 08             	sub    $0x8,%esp
  8004ed:	ff 75 f4             	pushl  -0xc(%ebp)
  8004f0:	50                   	push   %eax
  8004f1:	e8 6f ff ff ff       	call   800465 <vcprintf>
  8004f6:	83 c4 10             	add    $0x10,%esp
  8004f9:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  8004fc:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8004ff:	c9                   	leave  
  800500:	c3                   	ret    

00800501 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800501:	55                   	push   %ebp
  800502:	89 e5                	mov    %esp,%ebp
  800504:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800507:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	curTextClr = (textClr << 8) ; //set text color by the given value
  80050e:	8b 45 08             	mov    0x8(%ebp),%eax
  800511:	c1 e0 08             	shl    $0x8,%eax
  800514:	a3 28 41 80 00       	mov    %eax,0x804128
	va_start(ap, fmt);
  800519:	8d 45 0c             	lea    0xc(%ebp),%eax
  80051c:	83 c0 04             	add    $0x4,%eax
  80051f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800522:	8b 45 0c             	mov    0xc(%ebp),%eax
  800525:	83 ec 08             	sub    $0x8,%esp
  800528:	ff 75 f4             	pushl  -0xc(%ebp)
  80052b:	50                   	push   %eax
  80052c:	e8 34 ff ff ff       	call   800465 <vcprintf>
  800531:	83 c4 10             	add    $0x10,%esp
  800534:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800537:	c7 05 28 41 80 00 00 	movl   $0x700,0x804128
  80053e:	07 00 00 

	return cnt;
  800541:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800544:	c9                   	leave  
  800545:	c3                   	ret    

00800546 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800546:	55                   	push   %ebp
  800547:	89 e5                	mov    %esp,%ebp
  800549:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  80054c:	e8 bc 18 00 00       	call   801e0d <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800551:	8d 45 0c             	lea    0xc(%ebp),%eax
  800554:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800557:	8b 45 08             	mov    0x8(%ebp),%eax
  80055a:	83 ec 08             	sub    $0x8,%esp
  80055d:	ff 75 f4             	pushl  -0xc(%ebp)
  800560:	50                   	push   %eax
  800561:	e8 ff fe ff ff       	call   800465 <vcprintf>
  800566:	83 c4 10             	add    $0x10,%esp
  800569:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  80056c:	e8 b6 18 00 00       	call   801e27 <sys_unlock_cons>
	return cnt;
  800571:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800574:	c9                   	leave  
  800575:	c3                   	ret    

00800576 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800576:	55                   	push   %ebp
  800577:	89 e5                	mov    %esp,%ebp
  800579:	53                   	push   %ebx
  80057a:	83 ec 14             	sub    $0x14,%esp
  80057d:	8b 45 10             	mov    0x10(%ebp),%eax
  800580:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800583:	8b 45 14             	mov    0x14(%ebp),%eax
  800586:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800589:	8b 45 18             	mov    0x18(%ebp),%eax
  80058c:	ba 00 00 00 00       	mov    $0x0,%edx
  800591:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800594:	77 55                	ja     8005eb <printnum+0x75>
  800596:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800599:	72 05                	jb     8005a0 <printnum+0x2a>
  80059b:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80059e:	77 4b                	ja     8005eb <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  8005a0:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8005a3:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8005a6:	8b 45 18             	mov    0x18(%ebp),%eax
  8005a9:	ba 00 00 00 00       	mov    $0x0,%edx
  8005ae:	52                   	push   %edx
  8005af:	50                   	push   %eax
  8005b0:	ff 75 f4             	pushl  -0xc(%ebp)
  8005b3:	ff 75 f0             	pushl  -0x10(%ebp)
  8005b6:	e8 dd 2a 00 00       	call   803098 <__udivdi3>
  8005bb:	83 c4 10             	add    $0x10,%esp
  8005be:	83 ec 04             	sub    $0x4,%esp
  8005c1:	ff 75 20             	pushl  0x20(%ebp)
  8005c4:	53                   	push   %ebx
  8005c5:	ff 75 18             	pushl  0x18(%ebp)
  8005c8:	52                   	push   %edx
  8005c9:	50                   	push   %eax
  8005ca:	ff 75 0c             	pushl  0xc(%ebp)
  8005cd:	ff 75 08             	pushl  0x8(%ebp)
  8005d0:	e8 a1 ff ff ff       	call   800576 <printnum>
  8005d5:	83 c4 20             	add    $0x20,%esp
  8005d8:	eb 1a                	jmp    8005f4 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8005da:	83 ec 08             	sub    $0x8,%esp
  8005dd:	ff 75 0c             	pushl  0xc(%ebp)
  8005e0:	ff 75 20             	pushl  0x20(%ebp)
  8005e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8005e6:	ff d0                	call   *%eax
  8005e8:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  8005eb:	ff 4d 1c             	decl   0x1c(%ebp)
  8005ee:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  8005f2:	7f e6                	jg     8005da <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8005f4:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8005f7:	bb 00 00 00 00       	mov    $0x0,%ebx
  8005fc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8005ff:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800602:	53                   	push   %ebx
  800603:	51                   	push   %ecx
  800604:	52                   	push   %edx
  800605:	50                   	push   %eax
  800606:	e8 9d 2b 00 00       	call   8031a8 <__umoddi3>
  80060b:	83 c4 10             	add    $0x10,%esp
  80060e:	05 94 37 80 00       	add    $0x803794,%eax
  800613:	8a 00                	mov    (%eax),%al
  800615:	0f be c0             	movsbl %al,%eax
  800618:	83 ec 08             	sub    $0x8,%esp
  80061b:	ff 75 0c             	pushl  0xc(%ebp)
  80061e:	50                   	push   %eax
  80061f:	8b 45 08             	mov    0x8(%ebp),%eax
  800622:	ff d0                	call   *%eax
  800624:	83 c4 10             	add    $0x10,%esp
}
  800627:	90                   	nop
  800628:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80062b:	c9                   	leave  
  80062c:	c3                   	ret    

0080062d <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  80062d:	55                   	push   %ebp
  80062e:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800630:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800634:	7e 1c                	jle    800652 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800636:	8b 45 08             	mov    0x8(%ebp),%eax
  800639:	8b 00                	mov    (%eax),%eax
  80063b:	8d 50 08             	lea    0x8(%eax),%edx
  80063e:	8b 45 08             	mov    0x8(%ebp),%eax
  800641:	89 10                	mov    %edx,(%eax)
  800643:	8b 45 08             	mov    0x8(%ebp),%eax
  800646:	8b 00                	mov    (%eax),%eax
  800648:	83 e8 08             	sub    $0x8,%eax
  80064b:	8b 50 04             	mov    0x4(%eax),%edx
  80064e:	8b 00                	mov    (%eax),%eax
  800650:	eb 40                	jmp    800692 <getuint+0x65>
	else if (lflag)
  800652:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800656:	74 1e                	je     800676 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800658:	8b 45 08             	mov    0x8(%ebp),%eax
  80065b:	8b 00                	mov    (%eax),%eax
  80065d:	8d 50 04             	lea    0x4(%eax),%edx
  800660:	8b 45 08             	mov    0x8(%ebp),%eax
  800663:	89 10                	mov    %edx,(%eax)
  800665:	8b 45 08             	mov    0x8(%ebp),%eax
  800668:	8b 00                	mov    (%eax),%eax
  80066a:	83 e8 04             	sub    $0x4,%eax
  80066d:	8b 00                	mov    (%eax),%eax
  80066f:	ba 00 00 00 00       	mov    $0x0,%edx
  800674:	eb 1c                	jmp    800692 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800676:	8b 45 08             	mov    0x8(%ebp),%eax
  800679:	8b 00                	mov    (%eax),%eax
  80067b:	8d 50 04             	lea    0x4(%eax),%edx
  80067e:	8b 45 08             	mov    0x8(%ebp),%eax
  800681:	89 10                	mov    %edx,(%eax)
  800683:	8b 45 08             	mov    0x8(%ebp),%eax
  800686:	8b 00                	mov    (%eax),%eax
  800688:	83 e8 04             	sub    $0x4,%eax
  80068b:	8b 00                	mov    (%eax),%eax
  80068d:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800692:	5d                   	pop    %ebp
  800693:	c3                   	ret    

00800694 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800694:	55                   	push   %ebp
  800695:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800697:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80069b:	7e 1c                	jle    8006b9 <getint+0x25>
		return va_arg(*ap, long long);
  80069d:	8b 45 08             	mov    0x8(%ebp),%eax
  8006a0:	8b 00                	mov    (%eax),%eax
  8006a2:	8d 50 08             	lea    0x8(%eax),%edx
  8006a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8006a8:	89 10                	mov    %edx,(%eax)
  8006aa:	8b 45 08             	mov    0x8(%ebp),%eax
  8006ad:	8b 00                	mov    (%eax),%eax
  8006af:	83 e8 08             	sub    $0x8,%eax
  8006b2:	8b 50 04             	mov    0x4(%eax),%edx
  8006b5:	8b 00                	mov    (%eax),%eax
  8006b7:	eb 38                	jmp    8006f1 <getint+0x5d>
	else if (lflag)
  8006b9:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8006bd:	74 1a                	je     8006d9 <getint+0x45>
		return va_arg(*ap, long);
  8006bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8006c2:	8b 00                	mov    (%eax),%eax
  8006c4:	8d 50 04             	lea    0x4(%eax),%edx
  8006c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8006ca:	89 10                	mov    %edx,(%eax)
  8006cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8006cf:	8b 00                	mov    (%eax),%eax
  8006d1:	83 e8 04             	sub    $0x4,%eax
  8006d4:	8b 00                	mov    (%eax),%eax
  8006d6:	99                   	cltd   
  8006d7:	eb 18                	jmp    8006f1 <getint+0x5d>
	else
		return va_arg(*ap, int);
  8006d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8006dc:	8b 00                	mov    (%eax),%eax
  8006de:	8d 50 04             	lea    0x4(%eax),%edx
  8006e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8006e4:	89 10                	mov    %edx,(%eax)
  8006e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8006e9:	8b 00                	mov    (%eax),%eax
  8006eb:	83 e8 04             	sub    $0x4,%eax
  8006ee:	8b 00                	mov    (%eax),%eax
  8006f0:	99                   	cltd   
}
  8006f1:	5d                   	pop    %ebp
  8006f2:	c3                   	ret    

008006f3 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8006f3:	55                   	push   %ebp
  8006f4:	89 e5                	mov    %esp,%ebp
  8006f6:	56                   	push   %esi
  8006f7:	53                   	push   %ebx
  8006f8:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8006fb:	eb 17                	jmp    800714 <vprintfmt+0x21>
			if (ch == '\0')
  8006fd:	85 db                	test   %ebx,%ebx
  8006ff:	0f 84 c1 03 00 00    	je     800ac6 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800705:	83 ec 08             	sub    $0x8,%esp
  800708:	ff 75 0c             	pushl  0xc(%ebp)
  80070b:	53                   	push   %ebx
  80070c:	8b 45 08             	mov    0x8(%ebp),%eax
  80070f:	ff d0                	call   *%eax
  800711:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800714:	8b 45 10             	mov    0x10(%ebp),%eax
  800717:	8d 50 01             	lea    0x1(%eax),%edx
  80071a:	89 55 10             	mov    %edx,0x10(%ebp)
  80071d:	8a 00                	mov    (%eax),%al
  80071f:	0f b6 d8             	movzbl %al,%ebx
  800722:	83 fb 25             	cmp    $0x25,%ebx
  800725:	75 d6                	jne    8006fd <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800727:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  80072b:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800732:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800739:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800740:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800747:	8b 45 10             	mov    0x10(%ebp),%eax
  80074a:	8d 50 01             	lea    0x1(%eax),%edx
  80074d:	89 55 10             	mov    %edx,0x10(%ebp)
  800750:	8a 00                	mov    (%eax),%al
  800752:	0f b6 d8             	movzbl %al,%ebx
  800755:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800758:	83 f8 5b             	cmp    $0x5b,%eax
  80075b:	0f 87 3d 03 00 00    	ja     800a9e <vprintfmt+0x3ab>
  800761:	8b 04 85 b8 37 80 00 	mov    0x8037b8(,%eax,4),%eax
  800768:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  80076a:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  80076e:	eb d7                	jmp    800747 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800770:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800774:	eb d1                	jmp    800747 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800776:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  80077d:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800780:	89 d0                	mov    %edx,%eax
  800782:	c1 e0 02             	shl    $0x2,%eax
  800785:	01 d0                	add    %edx,%eax
  800787:	01 c0                	add    %eax,%eax
  800789:	01 d8                	add    %ebx,%eax
  80078b:	83 e8 30             	sub    $0x30,%eax
  80078e:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800791:	8b 45 10             	mov    0x10(%ebp),%eax
  800794:	8a 00                	mov    (%eax),%al
  800796:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800799:	83 fb 2f             	cmp    $0x2f,%ebx
  80079c:	7e 3e                	jle    8007dc <vprintfmt+0xe9>
  80079e:	83 fb 39             	cmp    $0x39,%ebx
  8007a1:	7f 39                	jg     8007dc <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8007a3:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  8007a6:	eb d5                	jmp    80077d <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  8007a8:	8b 45 14             	mov    0x14(%ebp),%eax
  8007ab:	83 c0 04             	add    $0x4,%eax
  8007ae:	89 45 14             	mov    %eax,0x14(%ebp)
  8007b1:	8b 45 14             	mov    0x14(%ebp),%eax
  8007b4:	83 e8 04             	sub    $0x4,%eax
  8007b7:	8b 00                	mov    (%eax),%eax
  8007b9:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  8007bc:	eb 1f                	jmp    8007dd <vprintfmt+0xea>

		case '.':
			if (width < 0)
  8007be:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8007c2:	79 83                	jns    800747 <vprintfmt+0x54>
				width = 0;
  8007c4:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  8007cb:	e9 77 ff ff ff       	jmp    800747 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  8007d0:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  8007d7:	e9 6b ff ff ff       	jmp    800747 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  8007dc:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  8007dd:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8007e1:	0f 89 60 ff ff ff    	jns    800747 <vprintfmt+0x54>
				width = precision, precision = -1;
  8007e7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8007ea:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8007ed:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  8007f4:	e9 4e ff ff ff       	jmp    800747 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8007f9:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8007fc:	e9 46 ff ff ff       	jmp    800747 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800801:	8b 45 14             	mov    0x14(%ebp),%eax
  800804:	83 c0 04             	add    $0x4,%eax
  800807:	89 45 14             	mov    %eax,0x14(%ebp)
  80080a:	8b 45 14             	mov    0x14(%ebp),%eax
  80080d:	83 e8 04             	sub    $0x4,%eax
  800810:	8b 00                	mov    (%eax),%eax
  800812:	83 ec 08             	sub    $0x8,%esp
  800815:	ff 75 0c             	pushl  0xc(%ebp)
  800818:	50                   	push   %eax
  800819:	8b 45 08             	mov    0x8(%ebp),%eax
  80081c:	ff d0                	call   *%eax
  80081e:	83 c4 10             	add    $0x10,%esp
			break;
  800821:	e9 9b 02 00 00       	jmp    800ac1 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800826:	8b 45 14             	mov    0x14(%ebp),%eax
  800829:	83 c0 04             	add    $0x4,%eax
  80082c:	89 45 14             	mov    %eax,0x14(%ebp)
  80082f:	8b 45 14             	mov    0x14(%ebp),%eax
  800832:	83 e8 04             	sub    $0x4,%eax
  800835:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800837:	85 db                	test   %ebx,%ebx
  800839:	79 02                	jns    80083d <vprintfmt+0x14a>
				err = -err;
  80083b:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  80083d:	83 fb 64             	cmp    $0x64,%ebx
  800840:	7f 0b                	jg     80084d <vprintfmt+0x15a>
  800842:	8b 34 9d 00 36 80 00 	mov    0x803600(,%ebx,4),%esi
  800849:	85 f6                	test   %esi,%esi
  80084b:	75 19                	jne    800866 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  80084d:	53                   	push   %ebx
  80084e:	68 a5 37 80 00       	push   $0x8037a5
  800853:	ff 75 0c             	pushl  0xc(%ebp)
  800856:	ff 75 08             	pushl  0x8(%ebp)
  800859:	e8 70 02 00 00       	call   800ace <printfmt>
  80085e:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800861:	e9 5b 02 00 00       	jmp    800ac1 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800866:	56                   	push   %esi
  800867:	68 ae 37 80 00       	push   $0x8037ae
  80086c:	ff 75 0c             	pushl  0xc(%ebp)
  80086f:	ff 75 08             	pushl  0x8(%ebp)
  800872:	e8 57 02 00 00       	call   800ace <printfmt>
  800877:	83 c4 10             	add    $0x10,%esp
			break;
  80087a:	e9 42 02 00 00       	jmp    800ac1 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  80087f:	8b 45 14             	mov    0x14(%ebp),%eax
  800882:	83 c0 04             	add    $0x4,%eax
  800885:	89 45 14             	mov    %eax,0x14(%ebp)
  800888:	8b 45 14             	mov    0x14(%ebp),%eax
  80088b:	83 e8 04             	sub    $0x4,%eax
  80088e:	8b 30                	mov    (%eax),%esi
  800890:	85 f6                	test   %esi,%esi
  800892:	75 05                	jne    800899 <vprintfmt+0x1a6>
				p = "(null)";
  800894:	be b1 37 80 00       	mov    $0x8037b1,%esi
			if (width > 0 && padc != '-')
  800899:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80089d:	7e 6d                	jle    80090c <vprintfmt+0x219>
  80089f:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  8008a3:	74 67                	je     80090c <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  8008a5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8008a8:	83 ec 08             	sub    $0x8,%esp
  8008ab:	50                   	push   %eax
  8008ac:	56                   	push   %esi
  8008ad:	e8 26 05 00 00       	call   800dd8 <strnlen>
  8008b2:	83 c4 10             	add    $0x10,%esp
  8008b5:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  8008b8:	eb 16                	jmp    8008d0 <vprintfmt+0x1dd>
					putch(padc, putdat);
  8008ba:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  8008be:	83 ec 08             	sub    $0x8,%esp
  8008c1:	ff 75 0c             	pushl  0xc(%ebp)
  8008c4:	50                   	push   %eax
  8008c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8008c8:	ff d0                	call   *%eax
  8008ca:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  8008cd:	ff 4d e4             	decl   -0x1c(%ebp)
  8008d0:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8008d4:	7f e4                	jg     8008ba <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8008d6:	eb 34                	jmp    80090c <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  8008d8:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8008dc:	74 1c                	je     8008fa <vprintfmt+0x207>
  8008de:	83 fb 1f             	cmp    $0x1f,%ebx
  8008e1:	7e 05                	jle    8008e8 <vprintfmt+0x1f5>
  8008e3:	83 fb 7e             	cmp    $0x7e,%ebx
  8008e6:	7e 12                	jle    8008fa <vprintfmt+0x207>
					putch('?', putdat);
  8008e8:	83 ec 08             	sub    $0x8,%esp
  8008eb:	ff 75 0c             	pushl  0xc(%ebp)
  8008ee:	6a 3f                	push   $0x3f
  8008f0:	8b 45 08             	mov    0x8(%ebp),%eax
  8008f3:	ff d0                	call   *%eax
  8008f5:	83 c4 10             	add    $0x10,%esp
  8008f8:	eb 0f                	jmp    800909 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8008fa:	83 ec 08             	sub    $0x8,%esp
  8008fd:	ff 75 0c             	pushl  0xc(%ebp)
  800900:	53                   	push   %ebx
  800901:	8b 45 08             	mov    0x8(%ebp),%eax
  800904:	ff d0                	call   *%eax
  800906:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800909:	ff 4d e4             	decl   -0x1c(%ebp)
  80090c:	89 f0                	mov    %esi,%eax
  80090e:	8d 70 01             	lea    0x1(%eax),%esi
  800911:	8a 00                	mov    (%eax),%al
  800913:	0f be d8             	movsbl %al,%ebx
  800916:	85 db                	test   %ebx,%ebx
  800918:	74 24                	je     80093e <vprintfmt+0x24b>
  80091a:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80091e:	78 b8                	js     8008d8 <vprintfmt+0x1e5>
  800920:	ff 4d e0             	decl   -0x20(%ebp)
  800923:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800927:	79 af                	jns    8008d8 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800929:	eb 13                	jmp    80093e <vprintfmt+0x24b>
				putch(' ', putdat);
  80092b:	83 ec 08             	sub    $0x8,%esp
  80092e:	ff 75 0c             	pushl  0xc(%ebp)
  800931:	6a 20                	push   $0x20
  800933:	8b 45 08             	mov    0x8(%ebp),%eax
  800936:	ff d0                	call   *%eax
  800938:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  80093b:	ff 4d e4             	decl   -0x1c(%ebp)
  80093e:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800942:	7f e7                	jg     80092b <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800944:	e9 78 01 00 00       	jmp    800ac1 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800949:	83 ec 08             	sub    $0x8,%esp
  80094c:	ff 75 e8             	pushl  -0x18(%ebp)
  80094f:	8d 45 14             	lea    0x14(%ebp),%eax
  800952:	50                   	push   %eax
  800953:	e8 3c fd ff ff       	call   800694 <getint>
  800958:	83 c4 10             	add    $0x10,%esp
  80095b:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80095e:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800961:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800964:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800967:	85 d2                	test   %edx,%edx
  800969:	79 23                	jns    80098e <vprintfmt+0x29b>
				putch('-', putdat);
  80096b:	83 ec 08             	sub    $0x8,%esp
  80096e:	ff 75 0c             	pushl  0xc(%ebp)
  800971:	6a 2d                	push   $0x2d
  800973:	8b 45 08             	mov    0x8(%ebp),%eax
  800976:	ff d0                	call   *%eax
  800978:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  80097b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80097e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800981:	f7 d8                	neg    %eax
  800983:	83 d2 00             	adc    $0x0,%edx
  800986:	f7 da                	neg    %edx
  800988:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80098b:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  80098e:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800995:	e9 bc 00 00 00       	jmp    800a56 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  80099a:	83 ec 08             	sub    $0x8,%esp
  80099d:	ff 75 e8             	pushl  -0x18(%ebp)
  8009a0:	8d 45 14             	lea    0x14(%ebp),%eax
  8009a3:	50                   	push   %eax
  8009a4:	e8 84 fc ff ff       	call   80062d <getuint>
  8009a9:	83 c4 10             	add    $0x10,%esp
  8009ac:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8009af:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  8009b2:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8009b9:	e9 98 00 00 00       	jmp    800a56 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  8009be:	83 ec 08             	sub    $0x8,%esp
  8009c1:	ff 75 0c             	pushl  0xc(%ebp)
  8009c4:	6a 58                	push   $0x58
  8009c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8009c9:	ff d0                	call   *%eax
  8009cb:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8009ce:	83 ec 08             	sub    $0x8,%esp
  8009d1:	ff 75 0c             	pushl  0xc(%ebp)
  8009d4:	6a 58                	push   $0x58
  8009d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8009d9:	ff d0                	call   *%eax
  8009db:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8009de:	83 ec 08             	sub    $0x8,%esp
  8009e1:	ff 75 0c             	pushl  0xc(%ebp)
  8009e4:	6a 58                	push   $0x58
  8009e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8009e9:	ff d0                	call   *%eax
  8009eb:	83 c4 10             	add    $0x10,%esp
			break;
  8009ee:	e9 ce 00 00 00       	jmp    800ac1 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  8009f3:	83 ec 08             	sub    $0x8,%esp
  8009f6:	ff 75 0c             	pushl  0xc(%ebp)
  8009f9:	6a 30                	push   $0x30
  8009fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8009fe:	ff d0                	call   *%eax
  800a00:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800a03:	83 ec 08             	sub    $0x8,%esp
  800a06:	ff 75 0c             	pushl  0xc(%ebp)
  800a09:	6a 78                	push   $0x78
  800a0b:	8b 45 08             	mov    0x8(%ebp),%eax
  800a0e:	ff d0                	call   *%eax
  800a10:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800a13:	8b 45 14             	mov    0x14(%ebp),%eax
  800a16:	83 c0 04             	add    $0x4,%eax
  800a19:	89 45 14             	mov    %eax,0x14(%ebp)
  800a1c:	8b 45 14             	mov    0x14(%ebp),%eax
  800a1f:	83 e8 04             	sub    $0x4,%eax
  800a22:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800a24:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a27:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800a2e:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800a35:	eb 1f                	jmp    800a56 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800a37:	83 ec 08             	sub    $0x8,%esp
  800a3a:	ff 75 e8             	pushl  -0x18(%ebp)
  800a3d:	8d 45 14             	lea    0x14(%ebp),%eax
  800a40:	50                   	push   %eax
  800a41:	e8 e7 fb ff ff       	call   80062d <getuint>
  800a46:	83 c4 10             	add    $0x10,%esp
  800a49:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a4c:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800a4f:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800a56:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800a5a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800a5d:	83 ec 04             	sub    $0x4,%esp
  800a60:	52                   	push   %edx
  800a61:	ff 75 e4             	pushl  -0x1c(%ebp)
  800a64:	50                   	push   %eax
  800a65:	ff 75 f4             	pushl  -0xc(%ebp)
  800a68:	ff 75 f0             	pushl  -0x10(%ebp)
  800a6b:	ff 75 0c             	pushl  0xc(%ebp)
  800a6e:	ff 75 08             	pushl  0x8(%ebp)
  800a71:	e8 00 fb ff ff       	call   800576 <printnum>
  800a76:	83 c4 20             	add    $0x20,%esp
			break;
  800a79:	eb 46                	jmp    800ac1 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800a7b:	83 ec 08             	sub    $0x8,%esp
  800a7e:	ff 75 0c             	pushl  0xc(%ebp)
  800a81:	53                   	push   %ebx
  800a82:	8b 45 08             	mov    0x8(%ebp),%eax
  800a85:	ff d0                	call   *%eax
  800a87:	83 c4 10             	add    $0x10,%esp
			break;
  800a8a:	eb 35                	jmp    800ac1 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800a8c:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
			break;
  800a93:	eb 2c                	jmp    800ac1 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800a95:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
			break;
  800a9c:	eb 23                	jmp    800ac1 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800a9e:	83 ec 08             	sub    $0x8,%esp
  800aa1:	ff 75 0c             	pushl  0xc(%ebp)
  800aa4:	6a 25                	push   $0x25
  800aa6:	8b 45 08             	mov    0x8(%ebp),%eax
  800aa9:	ff d0                	call   *%eax
  800aab:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800aae:	ff 4d 10             	decl   0x10(%ebp)
  800ab1:	eb 03                	jmp    800ab6 <vprintfmt+0x3c3>
  800ab3:	ff 4d 10             	decl   0x10(%ebp)
  800ab6:	8b 45 10             	mov    0x10(%ebp),%eax
  800ab9:	48                   	dec    %eax
  800aba:	8a 00                	mov    (%eax),%al
  800abc:	3c 25                	cmp    $0x25,%al
  800abe:	75 f3                	jne    800ab3 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800ac0:	90                   	nop
		}
	}
  800ac1:	e9 35 fc ff ff       	jmp    8006fb <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800ac6:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800ac7:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800aca:	5b                   	pop    %ebx
  800acb:	5e                   	pop    %esi
  800acc:	5d                   	pop    %ebp
  800acd:	c3                   	ret    

00800ace <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800ace:	55                   	push   %ebp
  800acf:	89 e5                	mov    %esp,%ebp
  800ad1:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800ad4:	8d 45 10             	lea    0x10(%ebp),%eax
  800ad7:	83 c0 04             	add    $0x4,%eax
  800ada:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800add:	8b 45 10             	mov    0x10(%ebp),%eax
  800ae0:	ff 75 f4             	pushl  -0xc(%ebp)
  800ae3:	50                   	push   %eax
  800ae4:	ff 75 0c             	pushl  0xc(%ebp)
  800ae7:	ff 75 08             	pushl  0x8(%ebp)
  800aea:	e8 04 fc ff ff       	call   8006f3 <vprintfmt>
  800aef:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800af2:	90                   	nop
  800af3:	c9                   	leave  
  800af4:	c3                   	ret    

00800af5 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800af5:	55                   	push   %ebp
  800af6:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800af8:	8b 45 0c             	mov    0xc(%ebp),%eax
  800afb:	8b 40 08             	mov    0x8(%eax),%eax
  800afe:	8d 50 01             	lea    0x1(%eax),%edx
  800b01:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b04:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800b07:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b0a:	8b 10                	mov    (%eax),%edx
  800b0c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b0f:	8b 40 04             	mov    0x4(%eax),%eax
  800b12:	39 c2                	cmp    %eax,%edx
  800b14:	73 12                	jae    800b28 <sprintputch+0x33>
		*b->buf++ = ch;
  800b16:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b19:	8b 00                	mov    (%eax),%eax
  800b1b:	8d 48 01             	lea    0x1(%eax),%ecx
  800b1e:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b21:	89 0a                	mov    %ecx,(%edx)
  800b23:	8b 55 08             	mov    0x8(%ebp),%edx
  800b26:	88 10                	mov    %dl,(%eax)
}
  800b28:	90                   	nop
  800b29:	5d                   	pop    %ebp
  800b2a:	c3                   	ret    

00800b2b <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800b2b:	55                   	push   %ebp
  800b2c:	89 e5                	mov    %esp,%ebp
  800b2e:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800b31:	8b 45 08             	mov    0x8(%ebp),%eax
  800b34:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800b37:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b3a:	8d 50 ff             	lea    -0x1(%eax),%edx
  800b3d:	8b 45 08             	mov    0x8(%ebp),%eax
  800b40:	01 d0                	add    %edx,%eax
  800b42:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b45:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800b4c:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800b50:	74 06                	je     800b58 <vsnprintf+0x2d>
  800b52:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800b56:	7f 07                	jg     800b5f <vsnprintf+0x34>
		return -E_INVAL;
  800b58:	b8 03 00 00 00       	mov    $0x3,%eax
  800b5d:	eb 20                	jmp    800b7f <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800b5f:	ff 75 14             	pushl  0x14(%ebp)
  800b62:	ff 75 10             	pushl  0x10(%ebp)
  800b65:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800b68:	50                   	push   %eax
  800b69:	68 f5 0a 80 00       	push   $0x800af5
  800b6e:	e8 80 fb ff ff       	call   8006f3 <vprintfmt>
  800b73:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800b76:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800b79:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800b7c:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800b7f:	c9                   	leave  
  800b80:	c3                   	ret    

00800b81 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800b81:	55                   	push   %ebp
  800b82:	89 e5                	mov    %esp,%ebp
  800b84:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800b87:	8d 45 10             	lea    0x10(%ebp),%eax
  800b8a:	83 c0 04             	add    $0x4,%eax
  800b8d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800b90:	8b 45 10             	mov    0x10(%ebp),%eax
  800b93:	ff 75 f4             	pushl  -0xc(%ebp)
  800b96:	50                   	push   %eax
  800b97:	ff 75 0c             	pushl  0xc(%ebp)
  800b9a:	ff 75 08             	pushl  0x8(%ebp)
  800b9d:	e8 89 ff ff ff       	call   800b2b <vsnprintf>
  800ba2:	83 c4 10             	add    $0x10,%esp
  800ba5:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800ba8:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800bab:	c9                   	leave  
  800bac:	c3                   	ret    

00800bad <readline>:
#include <inc/lib.h>

//static char buf[BUFLEN];

void readline(const char *prompt, char* buf)
{
  800bad:	55                   	push   %ebp
  800bae:	89 e5                	mov    %esp,%ebp
  800bb0:	83 ec 18             	sub    $0x18,%esp
	int i, c, echoing;

	if (prompt != NULL)
  800bb3:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800bb7:	74 13                	je     800bcc <readline+0x1f>
		cprintf("%s", prompt);
  800bb9:	83 ec 08             	sub    $0x8,%esp
  800bbc:	ff 75 08             	pushl  0x8(%ebp)
  800bbf:	68 28 39 80 00       	push   $0x803928
  800bc4:	e8 0b f9 ff ff       	call   8004d4 <cprintf>
  800bc9:	83 c4 10             	add    $0x10,%esp

	i = 0;
  800bcc:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	echoing = iscons(0);
  800bd3:	83 ec 0c             	sub    $0xc,%esp
  800bd6:	6a 00                	push   $0x0
  800bd8:	e8 c3 22 00 00       	call   802ea0 <iscons>
  800bdd:	83 c4 10             	add    $0x10,%esp
  800be0:	89 45 f0             	mov    %eax,-0x10(%ebp)
	while (1) {
		c = getchar();
  800be3:	e8 9f 22 00 00       	call   802e87 <getchar>
  800be8:	89 45 ec             	mov    %eax,-0x14(%ebp)
		if (c < 0) {
  800beb:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800bef:	79 22                	jns    800c13 <readline+0x66>
			if (c != -E_EOF)
  800bf1:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  800bf5:	0f 84 ad 00 00 00    	je     800ca8 <readline+0xfb>
				cprintf("read error: %e\n", c);
  800bfb:	83 ec 08             	sub    $0x8,%esp
  800bfe:	ff 75 ec             	pushl  -0x14(%ebp)
  800c01:	68 2b 39 80 00       	push   $0x80392b
  800c06:	e8 c9 f8 ff ff       	call   8004d4 <cprintf>
  800c0b:	83 c4 10             	add    $0x10,%esp
			break;
  800c0e:	e9 95 00 00 00       	jmp    800ca8 <readline+0xfb>
		} else if (c >= ' ' && i < BUFLEN-1) {
  800c13:	83 7d ec 1f          	cmpl   $0x1f,-0x14(%ebp)
  800c17:	7e 34                	jle    800c4d <readline+0xa0>
  800c19:	81 7d f4 fe 03 00 00 	cmpl   $0x3fe,-0xc(%ebp)
  800c20:	7f 2b                	jg     800c4d <readline+0xa0>
			if (echoing)
  800c22:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800c26:	74 0e                	je     800c36 <readline+0x89>
				cputchar(c);
  800c28:	83 ec 0c             	sub    $0xc,%esp
  800c2b:	ff 75 ec             	pushl  -0x14(%ebp)
  800c2e:	e8 35 22 00 00       	call   802e68 <cputchar>
  800c33:	83 c4 10             	add    $0x10,%esp
			buf[i++] = c;
  800c36:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800c39:	8d 50 01             	lea    0x1(%eax),%edx
  800c3c:	89 55 f4             	mov    %edx,-0xc(%ebp)
  800c3f:	89 c2                	mov    %eax,%edx
  800c41:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c44:	01 d0                	add    %edx,%eax
  800c46:	8b 55 ec             	mov    -0x14(%ebp),%edx
  800c49:	88 10                	mov    %dl,(%eax)
  800c4b:	eb 56                	jmp    800ca3 <readline+0xf6>
		} else if (c == '\b' && i > 0) {
  800c4d:	83 7d ec 08          	cmpl   $0x8,-0x14(%ebp)
  800c51:	75 1f                	jne    800c72 <readline+0xc5>
  800c53:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  800c57:	7e 19                	jle    800c72 <readline+0xc5>
			if (echoing)
  800c59:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800c5d:	74 0e                	je     800c6d <readline+0xc0>
				cputchar(c);
  800c5f:	83 ec 0c             	sub    $0xc,%esp
  800c62:	ff 75 ec             	pushl  -0x14(%ebp)
  800c65:	e8 fe 21 00 00       	call   802e68 <cputchar>
  800c6a:	83 c4 10             	add    $0x10,%esp

			i--;
  800c6d:	ff 4d f4             	decl   -0xc(%ebp)
  800c70:	eb 31                	jmp    800ca3 <readline+0xf6>
		} else if (c == '\n' || c == '\r') {
  800c72:	83 7d ec 0a          	cmpl   $0xa,-0x14(%ebp)
  800c76:	74 0a                	je     800c82 <readline+0xd5>
  800c78:	83 7d ec 0d          	cmpl   $0xd,-0x14(%ebp)
  800c7c:	0f 85 61 ff ff ff    	jne    800be3 <readline+0x36>
			if (echoing)
  800c82:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800c86:	74 0e                	je     800c96 <readline+0xe9>
				cputchar(c);
  800c88:	83 ec 0c             	sub    $0xc,%esp
  800c8b:	ff 75 ec             	pushl  -0x14(%ebp)
  800c8e:	e8 d5 21 00 00       	call   802e68 <cputchar>
  800c93:	83 c4 10             	add    $0x10,%esp

			buf[i] = 0;
  800c96:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c99:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c9c:	01 d0                	add    %edx,%eax
  800c9e:	c6 00 00             	movb   $0x0,(%eax)
			break;
  800ca1:	eb 06                	jmp    800ca9 <readline+0xfc>
		}
	}
  800ca3:	e9 3b ff ff ff       	jmp    800be3 <readline+0x36>
	while (1) {
		c = getchar();
		if (c < 0) {
			if (c != -E_EOF)
				cprintf("read error: %e\n", c);
			break;
  800ca8:	90                   	nop

			buf[i] = 0;
			break;
		}
	}
}
  800ca9:	90                   	nop
  800caa:	c9                   	leave  
  800cab:	c3                   	ret    

00800cac <atomic_readline>:

void atomic_readline(const char *prompt, char* buf)
{
  800cac:	55                   	push   %ebp
  800cad:	89 e5                	mov    %esp,%ebp
  800caf:	83 ec 18             	sub    $0x18,%esp
	sys_lock_cons();
  800cb2:	e8 56 11 00 00       	call   801e0d <sys_lock_cons>
	{
		int i, c, echoing;

		if (prompt != NULL)
  800cb7:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800cbb:	74 13                	je     800cd0 <atomic_readline+0x24>
			cprintf("%s", prompt);
  800cbd:	83 ec 08             	sub    $0x8,%esp
  800cc0:	ff 75 08             	pushl  0x8(%ebp)
  800cc3:	68 28 39 80 00       	push   $0x803928
  800cc8:	e8 07 f8 ff ff       	call   8004d4 <cprintf>
  800ccd:	83 c4 10             	add    $0x10,%esp

		i = 0;
  800cd0:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
		echoing = iscons(0);
  800cd7:	83 ec 0c             	sub    $0xc,%esp
  800cda:	6a 00                	push   $0x0
  800cdc:	e8 bf 21 00 00       	call   802ea0 <iscons>
  800ce1:	83 c4 10             	add    $0x10,%esp
  800ce4:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (1) {
			c = getchar();
  800ce7:	e8 9b 21 00 00       	call   802e87 <getchar>
  800cec:	89 45 ec             	mov    %eax,-0x14(%ebp)
			if (c < 0) {
  800cef:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800cf3:	79 22                	jns    800d17 <atomic_readline+0x6b>
				if (c != -E_EOF)
  800cf5:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  800cf9:	0f 84 ad 00 00 00    	je     800dac <atomic_readline+0x100>
					cprintf("read error: %e\n", c);
  800cff:	83 ec 08             	sub    $0x8,%esp
  800d02:	ff 75 ec             	pushl  -0x14(%ebp)
  800d05:	68 2b 39 80 00       	push   $0x80392b
  800d0a:	e8 c5 f7 ff ff       	call   8004d4 <cprintf>
  800d0f:	83 c4 10             	add    $0x10,%esp
				break;
  800d12:	e9 95 00 00 00       	jmp    800dac <atomic_readline+0x100>
			} else if (c >= ' ' && i < BUFLEN-1) {
  800d17:	83 7d ec 1f          	cmpl   $0x1f,-0x14(%ebp)
  800d1b:	7e 34                	jle    800d51 <atomic_readline+0xa5>
  800d1d:	81 7d f4 fe 03 00 00 	cmpl   $0x3fe,-0xc(%ebp)
  800d24:	7f 2b                	jg     800d51 <atomic_readline+0xa5>
				if (echoing)
  800d26:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800d2a:	74 0e                	je     800d3a <atomic_readline+0x8e>
					cputchar(c);
  800d2c:	83 ec 0c             	sub    $0xc,%esp
  800d2f:	ff 75 ec             	pushl  -0x14(%ebp)
  800d32:	e8 31 21 00 00       	call   802e68 <cputchar>
  800d37:	83 c4 10             	add    $0x10,%esp
				buf[i++] = c;
  800d3a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800d3d:	8d 50 01             	lea    0x1(%eax),%edx
  800d40:	89 55 f4             	mov    %edx,-0xc(%ebp)
  800d43:	89 c2                	mov    %eax,%edx
  800d45:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d48:	01 d0                	add    %edx,%eax
  800d4a:	8b 55 ec             	mov    -0x14(%ebp),%edx
  800d4d:	88 10                	mov    %dl,(%eax)
  800d4f:	eb 56                	jmp    800da7 <atomic_readline+0xfb>
			} else if (c == '\b' && i > 0) {
  800d51:	83 7d ec 08          	cmpl   $0x8,-0x14(%ebp)
  800d55:	75 1f                	jne    800d76 <atomic_readline+0xca>
  800d57:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  800d5b:	7e 19                	jle    800d76 <atomic_readline+0xca>
				if (echoing)
  800d5d:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800d61:	74 0e                	je     800d71 <atomic_readline+0xc5>
					cputchar(c);
  800d63:	83 ec 0c             	sub    $0xc,%esp
  800d66:	ff 75 ec             	pushl  -0x14(%ebp)
  800d69:	e8 fa 20 00 00       	call   802e68 <cputchar>
  800d6e:	83 c4 10             	add    $0x10,%esp
				i--;
  800d71:	ff 4d f4             	decl   -0xc(%ebp)
  800d74:	eb 31                	jmp    800da7 <atomic_readline+0xfb>
			} else if (c == '\n' || c == '\r') {
  800d76:	83 7d ec 0a          	cmpl   $0xa,-0x14(%ebp)
  800d7a:	74 0a                	je     800d86 <atomic_readline+0xda>
  800d7c:	83 7d ec 0d          	cmpl   $0xd,-0x14(%ebp)
  800d80:	0f 85 61 ff ff ff    	jne    800ce7 <atomic_readline+0x3b>
				if (echoing)
  800d86:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800d8a:	74 0e                	je     800d9a <atomic_readline+0xee>
					cputchar(c);
  800d8c:	83 ec 0c             	sub    $0xc,%esp
  800d8f:	ff 75 ec             	pushl  -0x14(%ebp)
  800d92:	e8 d1 20 00 00       	call   802e68 <cputchar>
  800d97:	83 c4 10             	add    $0x10,%esp
				buf[i] = 0;
  800d9a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d9d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800da0:	01 d0                	add    %edx,%eax
  800da2:	c6 00 00             	movb   $0x0,(%eax)
				break;
  800da5:	eb 06                	jmp    800dad <atomic_readline+0x101>
			}
		}
  800da7:	e9 3b ff ff ff       	jmp    800ce7 <atomic_readline+0x3b>
		while (1) {
			c = getchar();
			if (c < 0) {
				if (c != -E_EOF)
					cprintf("read error: %e\n", c);
				break;
  800dac:	90                   	nop
				buf[i] = 0;
				break;
			}
		}
	}
	sys_unlock_cons();
  800dad:	e8 75 10 00 00       	call   801e27 <sys_unlock_cons>
}
  800db2:	90                   	nop
  800db3:	c9                   	leave  
  800db4:	c3                   	ret    

00800db5 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800db5:	55                   	push   %ebp
  800db6:	89 e5                	mov    %esp,%ebp
  800db8:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800dbb:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800dc2:	eb 06                	jmp    800dca <strlen+0x15>
		n++;
  800dc4:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800dc7:	ff 45 08             	incl   0x8(%ebp)
  800dca:	8b 45 08             	mov    0x8(%ebp),%eax
  800dcd:	8a 00                	mov    (%eax),%al
  800dcf:	84 c0                	test   %al,%al
  800dd1:	75 f1                	jne    800dc4 <strlen+0xf>
		n++;
	return n;
  800dd3:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800dd6:	c9                   	leave  
  800dd7:	c3                   	ret    

00800dd8 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800dd8:	55                   	push   %ebp
  800dd9:	89 e5                	mov    %esp,%ebp
  800ddb:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800dde:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800de5:	eb 09                	jmp    800df0 <strnlen+0x18>
		n++;
  800de7:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800dea:	ff 45 08             	incl   0x8(%ebp)
  800ded:	ff 4d 0c             	decl   0xc(%ebp)
  800df0:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800df4:	74 09                	je     800dff <strnlen+0x27>
  800df6:	8b 45 08             	mov    0x8(%ebp),%eax
  800df9:	8a 00                	mov    (%eax),%al
  800dfb:	84 c0                	test   %al,%al
  800dfd:	75 e8                	jne    800de7 <strnlen+0xf>
		n++;
	return n;
  800dff:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800e02:	c9                   	leave  
  800e03:	c3                   	ret    

00800e04 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800e04:	55                   	push   %ebp
  800e05:	89 e5                	mov    %esp,%ebp
  800e07:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800e0a:	8b 45 08             	mov    0x8(%ebp),%eax
  800e0d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800e10:	90                   	nop
  800e11:	8b 45 08             	mov    0x8(%ebp),%eax
  800e14:	8d 50 01             	lea    0x1(%eax),%edx
  800e17:	89 55 08             	mov    %edx,0x8(%ebp)
  800e1a:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e1d:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e20:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800e23:	8a 12                	mov    (%edx),%dl
  800e25:	88 10                	mov    %dl,(%eax)
  800e27:	8a 00                	mov    (%eax),%al
  800e29:	84 c0                	test   %al,%al
  800e2b:	75 e4                	jne    800e11 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800e2d:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800e30:	c9                   	leave  
  800e31:	c3                   	ret    

00800e32 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800e32:	55                   	push   %ebp
  800e33:	89 e5                	mov    %esp,%ebp
  800e35:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800e38:	8b 45 08             	mov    0x8(%ebp),%eax
  800e3b:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800e3e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800e45:	eb 1f                	jmp    800e66 <strncpy+0x34>
		*dst++ = *src;
  800e47:	8b 45 08             	mov    0x8(%ebp),%eax
  800e4a:	8d 50 01             	lea    0x1(%eax),%edx
  800e4d:	89 55 08             	mov    %edx,0x8(%ebp)
  800e50:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e53:	8a 12                	mov    (%edx),%dl
  800e55:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800e57:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e5a:	8a 00                	mov    (%eax),%al
  800e5c:	84 c0                	test   %al,%al
  800e5e:	74 03                	je     800e63 <strncpy+0x31>
			src++;
  800e60:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800e63:	ff 45 fc             	incl   -0x4(%ebp)
  800e66:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e69:	3b 45 10             	cmp    0x10(%ebp),%eax
  800e6c:	72 d9                	jb     800e47 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800e6e:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800e71:	c9                   	leave  
  800e72:	c3                   	ret    

00800e73 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800e73:	55                   	push   %ebp
  800e74:	89 e5                	mov    %esp,%ebp
  800e76:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800e79:	8b 45 08             	mov    0x8(%ebp),%eax
  800e7c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800e7f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e83:	74 30                	je     800eb5 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800e85:	eb 16                	jmp    800e9d <strlcpy+0x2a>
			*dst++ = *src++;
  800e87:	8b 45 08             	mov    0x8(%ebp),%eax
  800e8a:	8d 50 01             	lea    0x1(%eax),%edx
  800e8d:	89 55 08             	mov    %edx,0x8(%ebp)
  800e90:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e93:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e96:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800e99:	8a 12                	mov    (%edx),%dl
  800e9b:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800e9d:	ff 4d 10             	decl   0x10(%ebp)
  800ea0:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ea4:	74 09                	je     800eaf <strlcpy+0x3c>
  800ea6:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ea9:	8a 00                	mov    (%eax),%al
  800eab:	84 c0                	test   %al,%al
  800ead:	75 d8                	jne    800e87 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800eaf:	8b 45 08             	mov    0x8(%ebp),%eax
  800eb2:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800eb5:	8b 55 08             	mov    0x8(%ebp),%edx
  800eb8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800ebb:	29 c2                	sub    %eax,%edx
  800ebd:	89 d0                	mov    %edx,%eax
}
  800ebf:	c9                   	leave  
  800ec0:	c3                   	ret    

00800ec1 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800ec1:	55                   	push   %ebp
  800ec2:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800ec4:	eb 06                	jmp    800ecc <strcmp+0xb>
		p++, q++;
  800ec6:	ff 45 08             	incl   0x8(%ebp)
  800ec9:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800ecc:	8b 45 08             	mov    0x8(%ebp),%eax
  800ecf:	8a 00                	mov    (%eax),%al
  800ed1:	84 c0                	test   %al,%al
  800ed3:	74 0e                	je     800ee3 <strcmp+0x22>
  800ed5:	8b 45 08             	mov    0x8(%ebp),%eax
  800ed8:	8a 10                	mov    (%eax),%dl
  800eda:	8b 45 0c             	mov    0xc(%ebp),%eax
  800edd:	8a 00                	mov    (%eax),%al
  800edf:	38 c2                	cmp    %al,%dl
  800ee1:	74 e3                	je     800ec6 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800ee3:	8b 45 08             	mov    0x8(%ebp),%eax
  800ee6:	8a 00                	mov    (%eax),%al
  800ee8:	0f b6 d0             	movzbl %al,%edx
  800eeb:	8b 45 0c             	mov    0xc(%ebp),%eax
  800eee:	8a 00                	mov    (%eax),%al
  800ef0:	0f b6 c0             	movzbl %al,%eax
  800ef3:	29 c2                	sub    %eax,%edx
  800ef5:	89 d0                	mov    %edx,%eax
}
  800ef7:	5d                   	pop    %ebp
  800ef8:	c3                   	ret    

00800ef9 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800ef9:	55                   	push   %ebp
  800efa:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800efc:	eb 09                	jmp    800f07 <strncmp+0xe>
		n--, p++, q++;
  800efe:	ff 4d 10             	decl   0x10(%ebp)
  800f01:	ff 45 08             	incl   0x8(%ebp)
  800f04:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800f07:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f0b:	74 17                	je     800f24 <strncmp+0x2b>
  800f0d:	8b 45 08             	mov    0x8(%ebp),%eax
  800f10:	8a 00                	mov    (%eax),%al
  800f12:	84 c0                	test   %al,%al
  800f14:	74 0e                	je     800f24 <strncmp+0x2b>
  800f16:	8b 45 08             	mov    0x8(%ebp),%eax
  800f19:	8a 10                	mov    (%eax),%dl
  800f1b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f1e:	8a 00                	mov    (%eax),%al
  800f20:	38 c2                	cmp    %al,%dl
  800f22:	74 da                	je     800efe <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800f24:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f28:	75 07                	jne    800f31 <strncmp+0x38>
		return 0;
  800f2a:	b8 00 00 00 00       	mov    $0x0,%eax
  800f2f:	eb 14                	jmp    800f45 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800f31:	8b 45 08             	mov    0x8(%ebp),%eax
  800f34:	8a 00                	mov    (%eax),%al
  800f36:	0f b6 d0             	movzbl %al,%edx
  800f39:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f3c:	8a 00                	mov    (%eax),%al
  800f3e:	0f b6 c0             	movzbl %al,%eax
  800f41:	29 c2                	sub    %eax,%edx
  800f43:	89 d0                	mov    %edx,%eax
}
  800f45:	5d                   	pop    %ebp
  800f46:	c3                   	ret    

00800f47 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800f47:	55                   	push   %ebp
  800f48:	89 e5                	mov    %esp,%ebp
  800f4a:	83 ec 04             	sub    $0x4,%esp
  800f4d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f50:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800f53:	eb 12                	jmp    800f67 <strchr+0x20>
		if (*s == c)
  800f55:	8b 45 08             	mov    0x8(%ebp),%eax
  800f58:	8a 00                	mov    (%eax),%al
  800f5a:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800f5d:	75 05                	jne    800f64 <strchr+0x1d>
			return (char *) s;
  800f5f:	8b 45 08             	mov    0x8(%ebp),%eax
  800f62:	eb 11                	jmp    800f75 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800f64:	ff 45 08             	incl   0x8(%ebp)
  800f67:	8b 45 08             	mov    0x8(%ebp),%eax
  800f6a:	8a 00                	mov    (%eax),%al
  800f6c:	84 c0                	test   %al,%al
  800f6e:	75 e5                	jne    800f55 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800f70:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800f75:	c9                   	leave  
  800f76:	c3                   	ret    

00800f77 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800f77:	55                   	push   %ebp
  800f78:	89 e5                	mov    %esp,%ebp
  800f7a:	83 ec 04             	sub    $0x4,%esp
  800f7d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f80:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800f83:	eb 0d                	jmp    800f92 <strfind+0x1b>
		if (*s == c)
  800f85:	8b 45 08             	mov    0x8(%ebp),%eax
  800f88:	8a 00                	mov    (%eax),%al
  800f8a:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800f8d:	74 0e                	je     800f9d <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800f8f:	ff 45 08             	incl   0x8(%ebp)
  800f92:	8b 45 08             	mov    0x8(%ebp),%eax
  800f95:	8a 00                	mov    (%eax),%al
  800f97:	84 c0                	test   %al,%al
  800f99:	75 ea                	jne    800f85 <strfind+0xe>
  800f9b:	eb 01                	jmp    800f9e <strfind+0x27>
		if (*s == c)
			break;
  800f9d:	90                   	nop
	return (char *) s;
  800f9e:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800fa1:	c9                   	leave  
  800fa2:	c3                   	ret    

00800fa3 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800fa3:	55                   	push   %ebp
  800fa4:	89 e5                	mov    %esp,%ebp
  800fa6:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800fa9:	8b 45 08             	mov    0x8(%ebp),%eax
  800fac:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800faf:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800fb3:	76 63                	jbe    801018 <memset+0x75>
		uint64 data_block = c;
  800fb5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fb8:	99                   	cltd   
  800fb9:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800fbc:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800fbf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fc2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fc5:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800fc9:	c1 e0 08             	shl    $0x8,%eax
  800fcc:	09 45 f0             	or     %eax,-0x10(%ebp)
  800fcf:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800fd2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fd5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fd8:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800fdc:	c1 e0 10             	shl    $0x10,%eax
  800fdf:	09 45 f0             	or     %eax,-0x10(%ebp)
  800fe2:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800fe5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fe8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800feb:	89 c2                	mov    %eax,%edx
  800fed:	b8 00 00 00 00       	mov    $0x0,%eax
  800ff2:	09 45 f0             	or     %eax,-0x10(%ebp)
  800ff5:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800ff8:	eb 18                	jmp    801012 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800ffa:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800ffd:	8d 41 08             	lea    0x8(%ecx),%eax
  801000:	89 45 fc             	mov    %eax,-0x4(%ebp)
  801003:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801006:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801009:	89 01                	mov    %eax,(%ecx)
  80100b:	89 51 04             	mov    %edx,0x4(%ecx)
  80100e:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  801012:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801016:	77 e2                	ja     800ffa <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  801018:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80101c:	74 23                	je     801041 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  80101e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801021:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  801024:	eb 0e                	jmp    801034 <memset+0x91>
			*p8++ = (uint8)c;
  801026:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801029:	8d 50 01             	lea    0x1(%eax),%edx
  80102c:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80102f:	8b 55 0c             	mov    0xc(%ebp),%edx
  801032:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  801034:	8b 45 10             	mov    0x10(%ebp),%eax
  801037:	8d 50 ff             	lea    -0x1(%eax),%edx
  80103a:	89 55 10             	mov    %edx,0x10(%ebp)
  80103d:	85 c0                	test   %eax,%eax
  80103f:	75 e5                	jne    801026 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  801041:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801044:	c9                   	leave  
  801045:	c3                   	ret    

00801046 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  801046:	55                   	push   %ebp
  801047:	89 e5                	mov    %esp,%ebp
  801049:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  80104c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80104f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  801052:	8b 45 08             	mov    0x8(%ebp),%eax
  801055:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  801058:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80105c:	76 24                	jbe    801082 <memcpy+0x3c>
		while(n >= 8){
  80105e:	eb 1c                	jmp    80107c <memcpy+0x36>
			*d64 = *s64;
  801060:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801063:	8b 50 04             	mov    0x4(%eax),%edx
  801066:	8b 00                	mov    (%eax),%eax
  801068:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80106b:	89 01                	mov    %eax,(%ecx)
  80106d:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  801070:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  801074:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  801078:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  80107c:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801080:	77 de                	ja     801060 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  801082:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801086:	74 31                	je     8010b9 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  801088:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80108b:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  80108e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801091:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  801094:	eb 16                	jmp    8010ac <memcpy+0x66>
			*d8++ = *s8++;
  801096:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801099:	8d 50 01             	lea    0x1(%eax),%edx
  80109c:	89 55 f0             	mov    %edx,-0x10(%ebp)
  80109f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010a2:	8d 4a 01             	lea    0x1(%edx),%ecx
  8010a5:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  8010a8:	8a 12                	mov    (%edx),%dl
  8010aa:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  8010ac:	8b 45 10             	mov    0x10(%ebp),%eax
  8010af:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010b2:	89 55 10             	mov    %edx,0x10(%ebp)
  8010b5:	85 c0                	test   %eax,%eax
  8010b7:	75 dd                	jne    801096 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  8010b9:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8010bc:	c9                   	leave  
  8010bd:	c3                   	ret    

008010be <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  8010be:	55                   	push   %ebp
  8010bf:	89 e5                	mov    %esp,%ebp
  8010c1:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  8010c4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010c7:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  8010ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8010cd:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  8010d0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010d3:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8010d6:	73 50                	jae    801128 <memmove+0x6a>
  8010d8:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8010db:	8b 45 10             	mov    0x10(%ebp),%eax
  8010de:	01 d0                	add    %edx,%eax
  8010e0:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8010e3:	76 43                	jbe    801128 <memmove+0x6a>
		s += n;
  8010e5:	8b 45 10             	mov    0x10(%ebp),%eax
  8010e8:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  8010eb:	8b 45 10             	mov    0x10(%ebp),%eax
  8010ee:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  8010f1:	eb 10                	jmp    801103 <memmove+0x45>
			*--d = *--s;
  8010f3:	ff 4d f8             	decl   -0x8(%ebp)
  8010f6:	ff 4d fc             	decl   -0x4(%ebp)
  8010f9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010fc:	8a 10                	mov    (%eax),%dl
  8010fe:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801101:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  801103:	8b 45 10             	mov    0x10(%ebp),%eax
  801106:	8d 50 ff             	lea    -0x1(%eax),%edx
  801109:	89 55 10             	mov    %edx,0x10(%ebp)
  80110c:	85 c0                	test   %eax,%eax
  80110e:	75 e3                	jne    8010f3 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  801110:	eb 23                	jmp    801135 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  801112:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801115:	8d 50 01             	lea    0x1(%eax),%edx
  801118:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80111b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80111e:	8d 4a 01             	lea    0x1(%edx),%ecx
  801121:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  801124:	8a 12                	mov    (%edx),%dl
  801126:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  801128:	8b 45 10             	mov    0x10(%ebp),%eax
  80112b:	8d 50 ff             	lea    -0x1(%eax),%edx
  80112e:	89 55 10             	mov    %edx,0x10(%ebp)
  801131:	85 c0                	test   %eax,%eax
  801133:	75 dd                	jne    801112 <memmove+0x54>
			*d++ = *s++;

	return dst;
  801135:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801138:	c9                   	leave  
  801139:	c3                   	ret    

0080113a <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  80113a:	55                   	push   %ebp
  80113b:	89 e5                	mov    %esp,%ebp
  80113d:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  801140:	8b 45 08             	mov    0x8(%ebp),%eax
  801143:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  801146:	8b 45 0c             	mov    0xc(%ebp),%eax
  801149:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  80114c:	eb 2a                	jmp    801178 <memcmp+0x3e>
		if (*s1 != *s2)
  80114e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801151:	8a 10                	mov    (%eax),%dl
  801153:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801156:	8a 00                	mov    (%eax),%al
  801158:	38 c2                	cmp    %al,%dl
  80115a:	74 16                	je     801172 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  80115c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80115f:	8a 00                	mov    (%eax),%al
  801161:	0f b6 d0             	movzbl %al,%edx
  801164:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801167:	8a 00                	mov    (%eax),%al
  801169:	0f b6 c0             	movzbl %al,%eax
  80116c:	29 c2                	sub    %eax,%edx
  80116e:	89 d0                	mov    %edx,%eax
  801170:	eb 18                	jmp    80118a <memcmp+0x50>
		s1++, s2++;
  801172:	ff 45 fc             	incl   -0x4(%ebp)
  801175:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801178:	8b 45 10             	mov    0x10(%ebp),%eax
  80117b:	8d 50 ff             	lea    -0x1(%eax),%edx
  80117e:	89 55 10             	mov    %edx,0x10(%ebp)
  801181:	85 c0                	test   %eax,%eax
  801183:	75 c9                	jne    80114e <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  801185:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80118a:	c9                   	leave  
  80118b:	c3                   	ret    

0080118c <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  80118c:	55                   	push   %ebp
  80118d:	89 e5                	mov    %esp,%ebp
  80118f:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  801192:	8b 55 08             	mov    0x8(%ebp),%edx
  801195:	8b 45 10             	mov    0x10(%ebp),%eax
  801198:	01 d0                	add    %edx,%eax
  80119a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  80119d:	eb 15                	jmp    8011b4 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  80119f:	8b 45 08             	mov    0x8(%ebp),%eax
  8011a2:	8a 00                	mov    (%eax),%al
  8011a4:	0f b6 d0             	movzbl %al,%edx
  8011a7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011aa:	0f b6 c0             	movzbl %al,%eax
  8011ad:	39 c2                	cmp    %eax,%edx
  8011af:	74 0d                	je     8011be <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  8011b1:	ff 45 08             	incl   0x8(%ebp)
  8011b4:	8b 45 08             	mov    0x8(%ebp),%eax
  8011b7:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8011ba:	72 e3                	jb     80119f <memfind+0x13>
  8011bc:	eb 01                	jmp    8011bf <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  8011be:	90                   	nop
	return (void *) s;
  8011bf:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8011c2:	c9                   	leave  
  8011c3:	c3                   	ret    

008011c4 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  8011c4:	55                   	push   %ebp
  8011c5:	89 e5                	mov    %esp,%ebp
  8011c7:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  8011ca:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  8011d1:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8011d8:	eb 03                	jmp    8011dd <strtol+0x19>
		s++;
  8011da:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8011dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8011e0:	8a 00                	mov    (%eax),%al
  8011e2:	3c 20                	cmp    $0x20,%al
  8011e4:	74 f4                	je     8011da <strtol+0x16>
  8011e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8011e9:	8a 00                	mov    (%eax),%al
  8011eb:	3c 09                	cmp    $0x9,%al
  8011ed:	74 eb                	je     8011da <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  8011ef:	8b 45 08             	mov    0x8(%ebp),%eax
  8011f2:	8a 00                	mov    (%eax),%al
  8011f4:	3c 2b                	cmp    $0x2b,%al
  8011f6:	75 05                	jne    8011fd <strtol+0x39>
		s++;
  8011f8:	ff 45 08             	incl   0x8(%ebp)
  8011fb:	eb 13                	jmp    801210 <strtol+0x4c>
	else if (*s == '-')
  8011fd:	8b 45 08             	mov    0x8(%ebp),%eax
  801200:	8a 00                	mov    (%eax),%al
  801202:	3c 2d                	cmp    $0x2d,%al
  801204:	75 0a                	jne    801210 <strtol+0x4c>
		s++, neg = 1;
  801206:	ff 45 08             	incl   0x8(%ebp)
  801209:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801210:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801214:	74 06                	je     80121c <strtol+0x58>
  801216:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  80121a:	75 20                	jne    80123c <strtol+0x78>
  80121c:	8b 45 08             	mov    0x8(%ebp),%eax
  80121f:	8a 00                	mov    (%eax),%al
  801221:	3c 30                	cmp    $0x30,%al
  801223:	75 17                	jne    80123c <strtol+0x78>
  801225:	8b 45 08             	mov    0x8(%ebp),%eax
  801228:	40                   	inc    %eax
  801229:	8a 00                	mov    (%eax),%al
  80122b:	3c 78                	cmp    $0x78,%al
  80122d:	75 0d                	jne    80123c <strtol+0x78>
		s += 2, base = 16;
  80122f:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  801233:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  80123a:	eb 28                	jmp    801264 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  80123c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801240:	75 15                	jne    801257 <strtol+0x93>
  801242:	8b 45 08             	mov    0x8(%ebp),%eax
  801245:	8a 00                	mov    (%eax),%al
  801247:	3c 30                	cmp    $0x30,%al
  801249:	75 0c                	jne    801257 <strtol+0x93>
		s++, base = 8;
  80124b:	ff 45 08             	incl   0x8(%ebp)
  80124e:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801255:	eb 0d                	jmp    801264 <strtol+0xa0>
	else if (base == 0)
  801257:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80125b:	75 07                	jne    801264 <strtol+0xa0>
		base = 10;
  80125d:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801264:	8b 45 08             	mov    0x8(%ebp),%eax
  801267:	8a 00                	mov    (%eax),%al
  801269:	3c 2f                	cmp    $0x2f,%al
  80126b:	7e 19                	jle    801286 <strtol+0xc2>
  80126d:	8b 45 08             	mov    0x8(%ebp),%eax
  801270:	8a 00                	mov    (%eax),%al
  801272:	3c 39                	cmp    $0x39,%al
  801274:	7f 10                	jg     801286 <strtol+0xc2>
			dig = *s - '0';
  801276:	8b 45 08             	mov    0x8(%ebp),%eax
  801279:	8a 00                	mov    (%eax),%al
  80127b:	0f be c0             	movsbl %al,%eax
  80127e:	83 e8 30             	sub    $0x30,%eax
  801281:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801284:	eb 42                	jmp    8012c8 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801286:	8b 45 08             	mov    0x8(%ebp),%eax
  801289:	8a 00                	mov    (%eax),%al
  80128b:	3c 60                	cmp    $0x60,%al
  80128d:	7e 19                	jle    8012a8 <strtol+0xe4>
  80128f:	8b 45 08             	mov    0x8(%ebp),%eax
  801292:	8a 00                	mov    (%eax),%al
  801294:	3c 7a                	cmp    $0x7a,%al
  801296:	7f 10                	jg     8012a8 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801298:	8b 45 08             	mov    0x8(%ebp),%eax
  80129b:	8a 00                	mov    (%eax),%al
  80129d:	0f be c0             	movsbl %al,%eax
  8012a0:	83 e8 57             	sub    $0x57,%eax
  8012a3:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8012a6:	eb 20                	jmp    8012c8 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  8012a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8012ab:	8a 00                	mov    (%eax),%al
  8012ad:	3c 40                	cmp    $0x40,%al
  8012af:	7e 39                	jle    8012ea <strtol+0x126>
  8012b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8012b4:	8a 00                	mov    (%eax),%al
  8012b6:	3c 5a                	cmp    $0x5a,%al
  8012b8:	7f 30                	jg     8012ea <strtol+0x126>
			dig = *s - 'A' + 10;
  8012ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8012bd:	8a 00                	mov    (%eax),%al
  8012bf:	0f be c0             	movsbl %al,%eax
  8012c2:	83 e8 37             	sub    $0x37,%eax
  8012c5:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  8012c8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8012cb:	3b 45 10             	cmp    0x10(%ebp),%eax
  8012ce:	7d 19                	jge    8012e9 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  8012d0:	ff 45 08             	incl   0x8(%ebp)
  8012d3:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012d6:	0f af 45 10          	imul   0x10(%ebp),%eax
  8012da:	89 c2                	mov    %eax,%edx
  8012dc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8012df:	01 d0                	add    %edx,%eax
  8012e1:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  8012e4:	e9 7b ff ff ff       	jmp    801264 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  8012e9:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  8012ea:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8012ee:	74 08                	je     8012f8 <strtol+0x134>
		*endptr = (char *) s;
  8012f0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012f3:	8b 55 08             	mov    0x8(%ebp),%edx
  8012f6:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  8012f8:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8012fc:	74 07                	je     801305 <strtol+0x141>
  8012fe:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801301:	f7 d8                	neg    %eax
  801303:	eb 03                	jmp    801308 <strtol+0x144>
  801305:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801308:	c9                   	leave  
  801309:	c3                   	ret    

0080130a <ltostr>:

void
ltostr(long value, char *str)
{
  80130a:	55                   	push   %ebp
  80130b:	89 e5                	mov    %esp,%ebp
  80130d:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801310:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801317:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  80131e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801322:	79 13                	jns    801337 <ltostr+0x2d>
	{
		neg = 1;
  801324:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  80132b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80132e:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801331:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801334:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801337:	8b 45 08             	mov    0x8(%ebp),%eax
  80133a:	b9 0a 00 00 00       	mov    $0xa,%ecx
  80133f:	99                   	cltd   
  801340:	f7 f9                	idiv   %ecx
  801342:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801345:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801348:	8d 50 01             	lea    0x1(%eax),%edx
  80134b:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80134e:	89 c2                	mov    %eax,%edx
  801350:	8b 45 0c             	mov    0xc(%ebp),%eax
  801353:	01 d0                	add    %edx,%eax
  801355:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801358:	83 c2 30             	add    $0x30,%edx
  80135b:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  80135d:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801360:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801365:	f7 e9                	imul   %ecx
  801367:	c1 fa 02             	sar    $0x2,%edx
  80136a:	89 c8                	mov    %ecx,%eax
  80136c:	c1 f8 1f             	sar    $0x1f,%eax
  80136f:	29 c2                	sub    %eax,%edx
  801371:	89 d0                	mov    %edx,%eax
  801373:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801376:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80137a:	75 bb                	jne    801337 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  80137c:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801383:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801386:	48                   	dec    %eax
  801387:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  80138a:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80138e:	74 3d                	je     8013cd <ltostr+0xc3>
		start = 1 ;
  801390:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801397:	eb 34                	jmp    8013cd <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801399:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80139c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80139f:	01 d0                	add    %edx,%eax
  8013a1:	8a 00                	mov    (%eax),%al
  8013a3:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8013a6:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8013a9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013ac:	01 c2                	add    %eax,%edx
  8013ae:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8013b1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013b4:	01 c8                	add    %ecx,%eax
  8013b6:	8a 00                	mov    (%eax),%al
  8013b8:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  8013ba:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8013bd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013c0:	01 c2                	add    %eax,%edx
  8013c2:	8a 45 eb             	mov    -0x15(%ebp),%al
  8013c5:	88 02                	mov    %al,(%edx)
		start++ ;
  8013c7:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8013ca:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8013cd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8013d0:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8013d3:	7c c4                	jl     801399 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  8013d5:	8b 55 f8             	mov    -0x8(%ebp),%edx
  8013d8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013db:	01 d0                	add    %edx,%eax
  8013dd:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  8013e0:	90                   	nop
  8013e1:	c9                   	leave  
  8013e2:	c3                   	ret    

008013e3 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  8013e3:	55                   	push   %ebp
  8013e4:	89 e5                	mov    %esp,%ebp
  8013e6:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  8013e9:	ff 75 08             	pushl  0x8(%ebp)
  8013ec:	e8 c4 f9 ff ff       	call   800db5 <strlen>
  8013f1:	83 c4 04             	add    $0x4,%esp
  8013f4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  8013f7:	ff 75 0c             	pushl  0xc(%ebp)
  8013fa:	e8 b6 f9 ff ff       	call   800db5 <strlen>
  8013ff:	83 c4 04             	add    $0x4,%esp
  801402:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801405:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  80140c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801413:	eb 17                	jmp    80142c <strcconcat+0x49>
		final[s] = str1[s] ;
  801415:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801418:	8b 45 10             	mov    0x10(%ebp),%eax
  80141b:	01 c2                	add    %eax,%edx
  80141d:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801420:	8b 45 08             	mov    0x8(%ebp),%eax
  801423:	01 c8                	add    %ecx,%eax
  801425:	8a 00                	mov    (%eax),%al
  801427:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801429:	ff 45 fc             	incl   -0x4(%ebp)
  80142c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80142f:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801432:	7c e1                	jl     801415 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801434:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  80143b:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801442:	eb 1f                	jmp    801463 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801444:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801447:	8d 50 01             	lea    0x1(%eax),%edx
  80144a:	89 55 fc             	mov    %edx,-0x4(%ebp)
  80144d:	89 c2                	mov    %eax,%edx
  80144f:	8b 45 10             	mov    0x10(%ebp),%eax
  801452:	01 c2                	add    %eax,%edx
  801454:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801457:	8b 45 0c             	mov    0xc(%ebp),%eax
  80145a:	01 c8                	add    %ecx,%eax
  80145c:	8a 00                	mov    (%eax),%al
  80145e:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801460:	ff 45 f8             	incl   -0x8(%ebp)
  801463:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801466:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801469:	7c d9                	jl     801444 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  80146b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80146e:	8b 45 10             	mov    0x10(%ebp),%eax
  801471:	01 d0                	add    %edx,%eax
  801473:	c6 00 00             	movb   $0x0,(%eax)
}
  801476:	90                   	nop
  801477:	c9                   	leave  
  801478:	c3                   	ret    

00801479 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801479:	55                   	push   %ebp
  80147a:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  80147c:	8b 45 14             	mov    0x14(%ebp),%eax
  80147f:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801485:	8b 45 14             	mov    0x14(%ebp),%eax
  801488:	8b 00                	mov    (%eax),%eax
  80148a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801491:	8b 45 10             	mov    0x10(%ebp),%eax
  801494:	01 d0                	add    %edx,%eax
  801496:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  80149c:	eb 0c                	jmp    8014aa <strsplit+0x31>
			*string++ = 0;
  80149e:	8b 45 08             	mov    0x8(%ebp),%eax
  8014a1:	8d 50 01             	lea    0x1(%eax),%edx
  8014a4:	89 55 08             	mov    %edx,0x8(%ebp)
  8014a7:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8014aa:	8b 45 08             	mov    0x8(%ebp),%eax
  8014ad:	8a 00                	mov    (%eax),%al
  8014af:	84 c0                	test   %al,%al
  8014b1:	74 18                	je     8014cb <strsplit+0x52>
  8014b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8014b6:	8a 00                	mov    (%eax),%al
  8014b8:	0f be c0             	movsbl %al,%eax
  8014bb:	50                   	push   %eax
  8014bc:	ff 75 0c             	pushl  0xc(%ebp)
  8014bf:	e8 83 fa ff ff       	call   800f47 <strchr>
  8014c4:	83 c4 08             	add    $0x8,%esp
  8014c7:	85 c0                	test   %eax,%eax
  8014c9:	75 d3                	jne    80149e <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  8014cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8014ce:	8a 00                	mov    (%eax),%al
  8014d0:	84 c0                	test   %al,%al
  8014d2:	74 5a                	je     80152e <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  8014d4:	8b 45 14             	mov    0x14(%ebp),%eax
  8014d7:	8b 00                	mov    (%eax),%eax
  8014d9:	83 f8 0f             	cmp    $0xf,%eax
  8014dc:	75 07                	jne    8014e5 <strsplit+0x6c>
		{
			return 0;
  8014de:	b8 00 00 00 00       	mov    $0x0,%eax
  8014e3:	eb 66                	jmp    80154b <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  8014e5:	8b 45 14             	mov    0x14(%ebp),%eax
  8014e8:	8b 00                	mov    (%eax),%eax
  8014ea:	8d 48 01             	lea    0x1(%eax),%ecx
  8014ed:	8b 55 14             	mov    0x14(%ebp),%edx
  8014f0:	89 0a                	mov    %ecx,(%edx)
  8014f2:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8014f9:	8b 45 10             	mov    0x10(%ebp),%eax
  8014fc:	01 c2                	add    %eax,%edx
  8014fe:	8b 45 08             	mov    0x8(%ebp),%eax
  801501:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801503:	eb 03                	jmp    801508 <strsplit+0x8f>
			string++;
  801505:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801508:	8b 45 08             	mov    0x8(%ebp),%eax
  80150b:	8a 00                	mov    (%eax),%al
  80150d:	84 c0                	test   %al,%al
  80150f:	74 8b                	je     80149c <strsplit+0x23>
  801511:	8b 45 08             	mov    0x8(%ebp),%eax
  801514:	8a 00                	mov    (%eax),%al
  801516:	0f be c0             	movsbl %al,%eax
  801519:	50                   	push   %eax
  80151a:	ff 75 0c             	pushl  0xc(%ebp)
  80151d:	e8 25 fa ff ff       	call   800f47 <strchr>
  801522:	83 c4 08             	add    $0x8,%esp
  801525:	85 c0                	test   %eax,%eax
  801527:	74 dc                	je     801505 <strsplit+0x8c>
			string++;
	}
  801529:	e9 6e ff ff ff       	jmp    80149c <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  80152e:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  80152f:	8b 45 14             	mov    0x14(%ebp),%eax
  801532:	8b 00                	mov    (%eax),%eax
  801534:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80153b:	8b 45 10             	mov    0x10(%ebp),%eax
  80153e:	01 d0                	add    %edx,%eax
  801540:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801546:	b8 01 00 00 00       	mov    $0x1,%eax
}
  80154b:	c9                   	leave  
  80154c:	c3                   	ret    

0080154d <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  80154d:	55                   	push   %ebp
  80154e:	89 e5                	mov    %esp,%ebp
  801550:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801553:	8b 45 08             	mov    0x8(%ebp),%eax
  801556:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801559:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801560:	eb 4a                	jmp    8015ac <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801562:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801565:	8b 45 08             	mov    0x8(%ebp),%eax
  801568:	01 c2                	add    %eax,%edx
  80156a:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80156d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801570:	01 c8                	add    %ecx,%eax
  801572:	8a 00                	mov    (%eax),%al
  801574:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801576:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801579:	8b 45 0c             	mov    0xc(%ebp),%eax
  80157c:	01 d0                	add    %edx,%eax
  80157e:	8a 00                	mov    (%eax),%al
  801580:	3c 40                	cmp    $0x40,%al
  801582:	7e 25                	jle    8015a9 <str2lower+0x5c>
  801584:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801587:	8b 45 0c             	mov    0xc(%ebp),%eax
  80158a:	01 d0                	add    %edx,%eax
  80158c:	8a 00                	mov    (%eax),%al
  80158e:	3c 5a                	cmp    $0x5a,%al
  801590:	7f 17                	jg     8015a9 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801592:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801595:	8b 45 08             	mov    0x8(%ebp),%eax
  801598:	01 d0                	add    %edx,%eax
  80159a:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80159d:	8b 55 08             	mov    0x8(%ebp),%edx
  8015a0:	01 ca                	add    %ecx,%edx
  8015a2:	8a 12                	mov    (%edx),%dl
  8015a4:	83 c2 20             	add    $0x20,%edx
  8015a7:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8015a9:	ff 45 fc             	incl   -0x4(%ebp)
  8015ac:	ff 75 0c             	pushl  0xc(%ebp)
  8015af:	e8 01 f8 ff ff       	call   800db5 <strlen>
  8015b4:	83 c4 04             	add    $0x4,%esp
  8015b7:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8015ba:	7f a6                	jg     801562 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  8015bc:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8015bf:	c9                   	leave  
  8015c0:	c3                   	ret    

008015c1 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  8015c1:	55                   	push   %ebp
  8015c2:	89 e5                	mov    %esp,%ebp
  8015c4:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  8015c7:	a1 10 40 80 00       	mov    0x804010,%eax
  8015cc:	85 c0                	test   %eax,%eax
  8015ce:	74 2d                	je     8015fd <uheap_init+0x3c>
	{
		buddy_init();
  8015d0:	e8 3c 0d 00 00       	call   802311 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  8015d5:	e8 e6 0b 00 00       	call   8021c0 <sys_get_uheap_strategy>
  8015da:	a3 48 40 80 00       	mov    %eax,0x804048
		uheapPageAllocStart = USER_HEAP_START;
  8015df:	c7 05 20 41 80 00 00 	movl   $0x80000000,0x804120
  8015e6:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  8015e9:	c7 05 4c 40 80 00 00 	movl   $0x80000000,0x80404c
  8015f0:	00 00 80 
		__firstTimeFlag = 0;
  8015f3:	c7 05 10 40 80 00 00 	movl   $0x0,0x804010
  8015fa:	00 00 00 
	}
}
  8015fd:	90                   	nop
  8015fe:	c9                   	leave  
  8015ff:	c3                   	ret    

00801600 <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  801600:	55                   	push   %ebp
  801601:	89 e5                	mov    %esp,%ebp
  801603:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  801606:	8b 45 08             	mov    0x8(%ebp),%eax
  801609:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  80160c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80160f:	05 00 00 00 80       	add    $0x80000000,%eax
  801614:	c1 e8 0c             	shr    $0xc,%eax
  801617:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  80161a:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80161d:	c9                   	leave  
  80161e:	c3                   	ret    

0080161f <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  80161f:	55                   	push   %ebp
  801620:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  801622:	8b 45 08             	mov    0x8(%ebp),%eax
  801625:	05 00 00 08 00       	add    $0x80000,%eax
  80162a:	c1 e0 0c             	shl    $0xc,%eax
}
  80162d:	5d                   	pop    %ebp
  80162e:	c3                   	ret    

0080162f <uremgap>:

void uremgap(uint32 curgap)
{
  80162f:	55                   	push   %ebp
  801630:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  801632:	8b 45 08             	mov    0x8(%ebp),%eax
  801635:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  80163c:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801641:	74 1d                	je     801660 <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  801643:	8b 45 08             	mov    0x8(%ebp),%eax
  801646:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  80164d:	8b 55 08             	mov    0x8(%ebp),%edx
  801650:	8b 14 95 80 41 90 00 	mov    0x904180(,%edx,4),%edx
  801657:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)
  80165e:	eb 0f                	jmp    80166f <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  801660:	8b 45 08             	mov    0x8(%ebp),%eax
  801663:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  80166a:	a3 0c 40 80 00       	mov    %eax,0x80400c

    if (uprev[curgap] != UMAXXING)
  80166f:	8b 45 08             	mov    0x8(%ebp),%eax
  801672:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801679:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  80167e:	74 1d                	je     80169d <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  801680:	8b 45 08             	mov    0x8(%ebp),%eax
  801683:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  80168a:	8b 55 08             	mov    0x8(%ebp),%edx
  80168d:	8b 14 95 60 41 88 00 	mov    0x884160(,%edx,4),%edx
  801694:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
  80169b:	eb 0f                	jmp    8016ac <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  80169d:	8b 45 08             	mov    0x8(%ebp),%eax
  8016a0:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  8016a7:	a3 08 40 80 00       	mov    %eax,0x804008

    unext[curgap] = UMAXXING;
  8016ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8016af:	c7 04 85 60 41 88 00 	movl   $0xa0000000,0x884160(,%eax,4)
  8016b6:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  8016ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8016bd:	c7 04 85 80 41 90 00 	movl   $0xa0000000,0x904180(,%eax,4)
  8016c4:	00 00 00 a0 
}
  8016c8:	90                   	nop
  8016c9:	5d                   	pop    %ebp
  8016ca:	c3                   	ret    

008016cb <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  8016cb:	55                   	push   %ebp
  8016cc:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  8016ce:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016d1:	8b 55 08             	mov    0x8(%ebp),%edx
  8016d4:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)

    if (idxafter == UMAXXING)
  8016db:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  8016e2:	75 1a                	jne    8016fe <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  8016e4:	8b 15 08 40 80 00    	mov    0x804008,%edx
  8016ea:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016ed:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
        UFirstGap = curgap;
  8016f4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016f7:	a3 08 40 80 00       	mov    %eax,0x804008
  8016fc:	eb 21                	jmp    80171f <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  8016fe:	8b 45 08             	mov    0x8(%ebp),%eax
  801701:	8b 14 85 60 41 88 00 	mov    0x884160(,%eax,4),%edx
  801708:	8b 45 0c             	mov    0xc(%ebp),%eax
  80170b:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
        unext[idxafter] = curgap;
  801712:	8b 45 08             	mov    0x8(%ebp),%eax
  801715:	8b 55 0c             	mov    0xc(%ebp),%edx
  801718:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  80171f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801722:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801729:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  80172e:	74 16                	je     801746 <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  801730:	8b 45 0c             	mov    0xc(%ebp),%eax
  801733:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  80173a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80173d:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)
    else
        ULastGap = curgap;
}
  801744:	eb 08                	jmp    80174e <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  801746:	8b 45 0c             	mov    0xc(%ebp),%eax
  801749:	a3 0c 40 80 00       	mov    %eax,0x80400c
}
  80174e:	90                   	nop
  80174f:	5d                   	pop    %ebp
  801750:	c3                   	ret    

00801751 <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  801751:	55                   	push   %ebp
  801752:	89 e5                	mov    %esp,%ebp
  801754:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  801757:	83 ec 0c             	sub    $0xc,%esp
  80175a:	68 00 10 00 00       	push   $0x1000
  80175f:	e8 6a 00 00 00       	call   8017ce <malloc>
  801764:	83 c4 10             	add    $0x10,%esp
  801767:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  80176a:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80176e:	75 07                	jne    801777 <create_buddy_space+0x26>
  801770:	b8 00 00 00 00       	mov    $0x0,%eax
  801775:	eb 22                	jmp    801799 <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  801777:	83 ec 0c             	sub    $0xc,%esp
  80177a:	ff 75 f4             	pushl  -0xc(%ebp)
  80177d:	e8 7e fe ff ff       	call   801600 <ugetindex>
  801782:	83 c4 10             	add    $0x10,%esp
  801785:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  801788:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80178b:	c7 04 85 a0 41 98 00 	movl   $0x1,0x9841a0(,%eax,4)
  801792:	01 00 00 00 
	return va;
  801796:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801799:	c9                   	leave  
  80179a:	c3                   	ret    

0080179b <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  80179b:	55                   	push   %ebp
  80179c:	89 e5                	mov    %esp,%ebp
  80179e:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  8017a1:	ff 75 08             	pushl  0x8(%ebp)
  8017a4:	e8 57 fe ff ff       	call   801600 <ugetindex>
  8017a9:	83 c4 04             	add    $0x4,%esp
  8017ac:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  8017af:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8017b2:	c7 04 85 a0 41 98 00 	movl   $0x0,0x9841a0(,%eax,4)
  8017b9:	00 00 00 00 
	free(va);
  8017bd:	83 ec 0c             	sub    $0xc,%esp
  8017c0:	ff 75 08             	pushl  0x8(%ebp)
  8017c3:	e8 50 02 00 00       	call   801a18 <free>
  8017c8:	83 c4 10             	add    $0x10,%esp
}
  8017cb:	90                   	nop
  8017cc:	c9                   	leave  
  8017cd:	c3                   	ret    

008017ce <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  8017ce:	55                   	push   %ebp
  8017cf:	89 e5                	mov    %esp,%ebp
  8017d1:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8017d4:	e8 e8 fd ff ff       	call   8015c1 <uheap_init>
	if (size == 0) return NULL ;
  8017d9:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8017dd:	75 0a                	jne    8017e9 <malloc+0x1b>
  8017df:	b8 00 00 00 00       	mov    $0x0,%eax
  8017e4:	e9 2d 02 00 00       	jmp    801a16 <malloc+0x248>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  8017e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8017ec:	83 c0 0a             	add    $0xa,%eax
  8017ef:	3d 00 08 00 00       	cmp    $0x800,%eax
  8017f4:	77 13                	ja     801809 <malloc+0x3b>
  8017f6:	83 ec 0c             	sub    $0xc,%esp
  8017f9:	ff 75 08             	pushl  0x8(%ebp)
  8017fc:	e8 ca 0b 00 00       	call   8023cb <alloc_block>
  801801:	83 c4 10             	add    $0x10,%esp
  801804:	e9 0d 02 00 00       	jmp    801a16 <malloc+0x248>
	size = ROUNDUP(size, PAGE_SIZE);
  801809:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  801810:	8b 55 08             	mov    0x8(%ebp),%edx
  801813:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801816:	01 d0                	add    %edx,%eax
  801818:	48                   	dec    %eax
  801819:	89 45 e8             	mov    %eax,-0x18(%ebp)
  80181c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80181f:	ba 00 00 00 00       	mov    $0x0,%edx
  801824:	f7 75 ec             	divl   -0x14(%ebp)
  801827:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80182a:	29 d0                	sub    %edx,%eax
  80182c:	89 45 08             	mov    %eax,0x8(%ebp)
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  80182f:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  801836:	76 0a                	jbe    801842 <malloc+0x74>
  801838:	b8 00 00 00 00       	mov    $0x0,%eax
  80183d:	e9 d4 01 00 00       	jmp    801a16 <malloc+0x248>
	uint32 cur, mx = UMAXXING;
  801842:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801849:	a1 08 40 80 00       	mov    0x804008,%eax
  80184e:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801851:	eb 4b                	jmp    80189e <malloc+0xd0>
	{
		if(usz[cur] == size){
  801853:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801856:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  80185d:	3b 45 08             	cmp    0x8(%ebp),%eax
  801860:	75 08                	jne    80186a <malloc+0x9c>
			mx = cur;
  801862:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801865:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  801868:	eb 3d                	jmp    8018a7 <malloc+0xd9>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  80186a:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801871:	74 18                	je     80188b <malloc+0xbd>
  801873:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801876:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  80187d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801880:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801887:	39 c2                	cmp    %eax,%edx
  801889:	73 06                	jae    801891 <malloc+0xc3>
  80188b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80188e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	size = ROUNDUP(size, PAGE_SIZE);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801891:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801894:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  80189b:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80189e:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  8018a5:	75 ac                	jne    801853 <malloc+0x85>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  8018a7:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  8018ae:	0f 84 a3 00 00 00    	je     801957 <malloc+0x189>
  8018b4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018b7:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8018be:	3b 45 08             	cmp    0x8(%ebp),%eax
  8018c1:	0f 86 90 00 00 00    	jbe    801957 <malloc+0x189>
		uint32 ret = ugetaddr(mx);
  8018c7:	83 ec 0c             	sub    $0xc,%esp
  8018ca:	ff 75 f0             	pushl  -0x10(%ebp)
  8018cd:	e8 4d fd ff ff       	call   80161f <ugetaddr>
  8018d2:	83 c4 10             	add    $0x10,%esp
  8018d5:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  8018d8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018db:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8018e2:	2b 45 08             	sub    0x8(%ebp),%eax
  8018e5:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  8018e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8018eb:	c1 e8 0c             	shr    $0xc,%eax
  8018ee:	89 c2                	mov    %eax,%edx
  8018f0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018f3:	01 d0                	add    %edx,%eax
  8018f5:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  8018f8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018fb:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801902:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  801905:	83 ec 0c             	sub    $0xc,%esp
  801908:	ff 75 f0             	pushl  -0x10(%ebp)
  80190b:	e8 1f fd ff ff       	call   80162f <uremgap>
  801910:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801913:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801916:	8b 55 08             	mov    0x8(%ebp),%edx
  801919:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		usz[newadd] = newsz;
  801920:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801923:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801926:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		uaddgap(prv, newadd);
  80192d:	83 ec 08             	sub    $0x8,%esp
  801930:	ff 75 dc             	pushl  -0x24(%ebp)
  801933:	ff 75 d8             	pushl  -0x28(%ebp)
  801936:	e8 90 fd ff ff       	call   8016cb <uaddgap>
  80193b:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  80193e:	83 ec 08             	sub    $0x8,%esp
  801941:	ff 75 08             	pushl  0x8(%ebp)
  801944:	ff 75 e4             	pushl  -0x1c(%ebp)
  801947:	e8 a9 09 00 00       	call   8022f5 <sys_allocate_user_mem>
  80194c:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  80194f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801952:	e9 bf 00 00 00       	jmp    801a16 <malloc+0x248>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  801957:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  80195e:	74 51                	je     8019b1 <malloc+0x1e3>
  801960:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801963:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  80196a:	3b 45 08             	cmp    0x8(%ebp),%eax
  80196d:	75 42                	jne    8019b1 <malloc+0x1e3>
		uint32 ret = ugetaddr(mx);
  80196f:	83 ec 0c             	sub    $0xc,%esp
  801972:	ff 75 f0             	pushl  -0x10(%ebp)
  801975:	e8 a5 fc ff ff       	call   80161f <ugetaddr>
  80197a:	83 c4 10             	add    $0x10,%esp
  80197d:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  801980:	83 ec 0c             	sub    $0xc,%esp
  801983:	ff 75 f0             	pushl  -0x10(%ebp)
  801986:	e8 a4 fc ff ff       	call   80162f <uremgap>
  80198b:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  80198e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801991:	8b 55 08             	mov    0x8(%ebp),%edx
  801994:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		sys_allocate_user_mem(ret, size);
  80199b:	83 ec 08             	sub    $0x8,%esp
  80199e:	ff 75 08             	pushl  0x8(%ebp)
  8019a1:	ff 75 d4             	pushl  -0x2c(%ebp)
  8019a4:	e8 4c 09 00 00       	call   8022f5 <sys_allocate_user_mem>
  8019a9:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8019ac:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8019af:	eb 65                	jmp    801a16 <malloc+0x248>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  8019b1:	a1 4c 40 80 00       	mov    0x80404c,%eax
  8019b6:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  8019bb:	29 c2                	sub    %eax,%edx
  8019bd:	89 d0                	mov    %edx,%eax
  8019bf:	3b 45 08             	cmp    0x8(%ebp),%eax
  8019c2:	73 07                	jae    8019cb <malloc+0x1fd>
  8019c4:	b8 00 00 00 00       	mov    $0x0,%eax
  8019c9:	eb 4b                	jmp    801a16 <malloc+0x248>
		uint32 ret = uheapPageAllocBreak;
  8019cb:	a1 4c 40 80 00       	mov    0x80404c,%eax
  8019d0:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  8019d3:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8019d6:	83 ec 0c             	sub    $0xc,%esp
  8019d9:	50                   	push   %eax
  8019da:	e8 21 fc ff ff       	call   801600 <ugetindex>
  8019df:	83 c4 10             	add    $0x10,%esp
  8019e2:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  8019e5:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8019e8:	8b 55 08             	mov    0x8(%ebp),%edx
  8019eb:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		uheapPageAllocBreak += size;
  8019f2:	8b 15 4c 40 80 00    	mov    0x80404c,%edx
  8019f8:	8b 45 08             	mov    0x8(%ebp),%eax
  8019fb:	01 d0                	add    %edx,%eax
  8019fd:	a3 4c 40 80 00       	mov    %eax,0x80404c
		sys_allocate_user_mem(ret, size);
  801a02:	83 ec 08             	sub    $0x8,%esp
  801a05:	ff 75 08             	pushl  0x8(%ebp)
  801a08:	ff 75 d0             	pushl  -0x30(%ebp)
  801a0b:	e8 e5 08 00 00       	call   8022f5 <sys_allocate_user_mem>
  801a10:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801a13:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  801a16:	c9                   	leave  
  801a17:	c3                   	ret    

00801a18 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  801a18:	55                   	push   %ebp
  801a19:	89 e5                	mov    %esp,%ebp
  801a1b:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  801a1e:	8b 45 08             	mov    0x8(%ebp),%eax
  801a21:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801a24:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801a27:	85 c0                	test   %eax,%eax
  801a29:	0f 89 fd 01 00 00    	jns    801c2c <free+0x214>
  801a2f:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801a34:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  801a37:	0f 83 ef 01 00 00    	jae    801c2c <free+0x214>
  801a3d:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801a41:	0f 84 e5 01 00 00    	je     801c2c <free+0x214>
	uint32 index = ugetindex((void*)va);
  801a47:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801a4a:	50                   	push   %eax
  801a4b:	e8 b0 fb ff ff       	call   801600 <ugetindex>
  801a50:	83 c4 04             	add    $0x4,%esp
  801a53:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  801a56:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a59:	8b 04 85 a0 41 98 00 	mov    0x9841a0(,%eax,4),%eax
  801a60:	85 c0                	test   %eax,%eax
  801a62:	74 13                	je     801a77 <free+0x5f>
		free_block(virtual_address);
  801a64:	83 ec 0c             	sub    $0xc,%esp
  801a67:	ff 75 08             	pushl  0x8(%ebp)
  801a6a:	e8 12 0e 00 00       	call   802881 <free_block>
  801a6f:	83 c4 10             	add    $0x10,%esp
		return;
  801a72:	e9 b9 01 00 00       	jmp    801c30 <free+0x218>
	}
	uint32 size = usz[index];
  801a77:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a7a:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801a81:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  801a84:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a87:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  801a8a:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801a91:	a1 08 40 80 00       	mov    0x804008,%eax
  801a96:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801a99:	eb 1b                	jmp    801ab6 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  801a9b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a9e:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801aa1:	73 1e                	jae    801ac1 <free+0xa9>
  801aa3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801aa6:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801aa9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801aac:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801ab3:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801ab6:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801abd:	75 dc                	jne    801a9b <free+0x83>
  801abf:	eb 01                	jmp    801ac2 <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  801ac1:	90                   	nop
	}
	uaddgap(insertidx, cur);
  801ac2:	83 ec 08             	sub    $0x8,%esp
  801ac5:	ff 75 e0             	pushl  -0x20(%ebp)
  801ac8:	ff 75 f0             	pushl  -0x10(%ebp)
  801acb:	e8 fb fb ff ff       	call   8016cb <uaddgap>
  801ad0:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  801ad3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ad6:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801add:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  801ae0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ae3:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801aea:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  801aed:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  801af4:	74 55                	je     801b4b <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  801af6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801af9:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801b00:	c1 e8 0c             	shr    $0xc,%eax
  801b03:	89 c2                	mov    %eax,%edx
  801b05:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b08:	01 d0                	add    %edx,%eax
  801b0a:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801b0d:	75 3c                	jne    801b4b <free+0x133>
			usz[cur] += usz[nxt];
  801b0f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b12:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  801b19:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801b1c:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801b23:	01 c2                	add    %eax,%edx
  801b25:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b28:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
			usz[nxt] = 0;
  801b2f:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801b32:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801b39:	00 00 00 00 
			uremgap(nxt);
  801b3d:	83 ec 0c             	sub    $0xc,%esp
  801b40:	ff 75 dc             	pushl  -0x24(%ebp)
  801b43:	e8 e7 fa ff ff       	call   80162f <uremgap>
  801b48:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  801b4b:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  801b52:	74 5b                	je     801baf <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  801b54:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b57:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801b5e:	c1 e8 0c             	shr    $0xc,%eax
  801b61:	89 c2                	mov    %eax,%edx
  801b63:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b66:	01 d0                	add    %edx,%eax
  801b68:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801b6b:	75 42                	jne    801baf <free+0x197>
			usz[prv] += usz[cur];
  801b6d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b70:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  801b77:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b7a:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801b81:	01 c2                	add    %eax,%edx
  801b83:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b86:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
			usz[cur] = 0;
  801b8d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b90:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801b97:	00 00 00 00 
			uremgap(cur);
  801b9b:	83 ec 0c             	sub    $0xc,%esp
  801b9e:	ff 75 e0             	pushl  -0x20(%ebp)
  801ba1:	e8 89 fa ff ff       	call   80162f <uremgap>
  801ba6:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  801ba9:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801bac:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  801baf:	83 ec 08             	sub    $0x8,%esp
  801bb2:	ff 75 e4             	pushl  -0x1c(%ebp)
  801bb5:	ff 75 ec             	pushl  -0x14(%ebp)
  801bb8:	e8 1c 07 00 00       	call   8022d9 <sys_free_user_mem>
  801bbd:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  801bc0:	eb 5c                	jmp    801c1e <free+0x206>
		uint32 tmp = ULastGap;
  801bc2:	a1 0c 40 80 00       	mov    0x80400c,%eax
  801bc7:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  801bca:	83 ec 0c             	sub    $0xc,%esp
  801bcd:	ff 75 d4             	pushl  -0x2c(%ebp)
  801bd0:	e8 4a fa ff ff       	call   80161f <ugetaddr>
  801bd5:	83 c4 10             	add    $0x10,%esp
  801bd8:	89 c2                	mov    %eax,%edx
  801bda:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801bdd:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801be4:	01 c2                	add    %eax,%edx
  801be6:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801beb:	39 c2                	cmp    %eax,%edx
  801bed:	75 40                	jne    801c2f <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  801bef:	83 ec 0c             	sub    $0xc,%esp
  801bf2:	ff 75 d4             	pushl  -0x2c(%ebp)
  801bf5:	e8 25 fa ff ff       	call   80161f <ugetaddr>
  801bfa:	83 c4 10             	add    $0x10,%esp
  801bfd:	a3 4c 40 80 00       	mov    %eax,0x80404c
		uremgap(tmp);
  801c02:	83 ec 0c             	sub    $0xc,%esp
  801c05:	ff 75 d4             	pushl  -0x2c(%ebp)
  801c08:	e8 22 fa ff ff       	call   80162f <uremgap>
  801c0d:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  801c10:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801c13:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801c1a:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  801c1e:	a1 0c 40 80 00       	mov    0x80400c,%eax
  801c23:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801c28:	75 98                	jne    801bc2 <free+0x1aa>
  801c2a:	eb 04                	jmp    801c30 <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801c2c:	90                   	nop
  801c2d:	eb 01                	jmp    801c30 <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  801c2f:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  801c30:	c9                   	leave  
  801c31:	c3                   	ret    

00801c32 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  801c32:	55                   	push   %ebp
  801c33:	89 e5                	mov    %esp,%ebp
  801c35:	83 ec 38             	sub    $0x38,%esp
  801c38:	8b 45 10             	mov    0x10(%ebp),%eax
  801c3b:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801c3e:	e8 7e f9 ff ff       	call   8015c1 <uheap_init>
	if (size == 0) return NULL ;
  801c43:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801c47:	75 0a                	jne    801c53 <smalloc+0x21>
  801c49:	b8 00 00 00 00       	mov    $0x0,%eax
  801c4e:	e9 87 00 00 00       	jmp    801cda <smalloc+0xa8>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  801c53:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  801c5a:	8b 55 0c             	mov    0xc(%ebp),%edx
  801c5d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c60:	01 d0                	add    %edx,%eax
  801c62:	48                   	dec    %eax
  801c63:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801c66:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c69:	ba 00 00 00 00       	mov    $0x0,%edx
  801c6e:	f7 75 f4             	divl   -0xc(%ebp)
  801c71:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c74:	29 d0                	sub    %edx,%eax
  801c76:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  801c79:	83 ec 0c             	sub    $0xc,%esp
  801c7c:	ff 75 ec             	pushl  -0x14(%ebp)
  801c7f:	e8 4a fb ff ff       	call   8017ce <malloc>
  801c84:	83 c4 10             	add    $0x10,%esp
  801c87:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  801c8a:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801c8e:	75 07                	jne    801c97 <smalloc+0x65>
  801c90:	b8 00 00 00 00       	mov    $0x0,%eax
  801c95:	eb 43                	jmp    801cda <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  801c97:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  801c9b:	ff 75 e8             	pushl  -0x18(%ebp)
  801c9e:	50                   	push   %eax
  801c9f:	ff 75 0c             	pushl  0xc(%ebp)
  801ca2:	ff 75 08             	pushl  0x8(%ebp)
  801ca5:	e8 eb 02 00 00       	call   801f95 <sys_create_shared_object>
  801caa:	83 c4 10             	add    $0x10,%esp
  801cad:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  801cb0:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  801cb4:	74 0c                	je     801cc2 <smalloc+0x90>
  801cb6:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  801cba:	74 06                	je     801cc2 <smalloc+0x90>
  801cbc:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  801cc0:	75 15                	jne    801cd7 <smalloc+0xa5>
		free(va);
  801cc2:	83 ec 0c             	sub    $0xc,%esp
  801cc5:	ff 75 e8             	pushl  -0x18(%ebp)
  801cc8:	e8 4b fd ff ff       	call   801a18 <free>
  801ccd:	83 c4 10             	add    $0x10,%esp
		return NULL;
  801cd0:	b8 00 00 00 00       	mov    $0x0,%eax
  801cd5:	eb 03                	jmp    801cda <smalloc+0xa8>
	}
	return va;
  801cd7:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  801cda:	c9                   	leave  
  801cdb:	c3                   	ret    

00801cdc <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  801cdc:	55                   	push   %ebp
  801cdd:	89 e5                	mov    %esp,%ebp
  801cdf:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801ce2:	e8 da f8 ff ff       	call   8015c1 <uheap_init>
	//==============================================================
	int size = 0;
  801ce7:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  801cee:	8b 45 08             	mov    0x8(%ebp),%eax
  801cf1:	83 ec 04             	sub    $0x4,%esp
  801cf4:	8d 55 e0             	lea    -0x20(%ebp),%edx
  801cf7:	52                   	push   %edx
  801cf8:	ff 75 0c             	pushl  0xc(%ebp)
  801cfb:	50                   	push   %eax
  801cfc:	e8 be 02 00 00       	call   801fbf <sys_get_share_info>
  801d01:	83 c4 10             	add    $0x10,%esp
  801d04:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  801d07:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  801d0b:	75 07                	jne    801d14 <sget+0x38>
  801d0d:	b8 00 00 00 00       	mov    $0x0,%eax
  801d12:	eb 6b                	jmp    801d7f <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  801d14:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  801d1b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801d1e:	89 c2                	mov    %eax,%edx
  801d20:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d23:	01 d0                	add    %edx,%eax
  801d25:	48                   	dec    %eax
  801d26:	89 45 ec             	mov    %eax,-0x14(%ebp)
  801d29:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801d2c:	ba 00 00 00 00       	mov    $0x0,%edx
  801d31:	f7 75 f0             	divl   -0x10(%ebp)
  801d34:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801d37:	29 d0                	sub    %edx,%eax
  801d39:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  801d3c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801d3f:	83 ec 0c             	sub    $0xc,%esp
  801d42:	50                   	push   %eax
  801d43:	e8 86 fa ff ff       	call   8017ce <malloc>
  801d48:	83 c4 10             	add    $0x10,%esp
  801d4b:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  801d4e:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801d52:	75 07                	jne    801d5b <sget+0x7f>
  801d54:	b8 00 00 00 00       	mov    $0x0,%eax
  801d59:	eb 24                	jmp    801d7f <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  801d5b:	83 ec 08             	sub    $0x8,%esp
  801d5e:	ff 75 e8             	pushl  -0x18(%ebp)
  801d61:	ff 75 f4             	pushl  -0xc(%ebp)
  801d64:	e8 74 02 00 00       	call   801fdd <sys_get_shared_object>
  801d69:	83 c4 10             	add    $0x10,%esp
  801d6c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  801d6f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801d73:	75 05                	jne    801d7a <sget+0x9e>
  801d75:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d78:	eb 05                	jmp    801d7f <sget+0xa3>
	else return NULL;
  801d7a:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801d7f:	c9                   	leave  
  801d80:	c3                   	ret    

00801d81 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  801d81:	55                   	push   %ebp
  801d82:	89 e5                	mov    %esp,%ebp
  801d84:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  801d87:	83 ec 04             	sub    $0x4,%esp
  801d8a:	68 3c 39 80 00       	push   $0x80393c
  801d8f:	68 0f 01 00 00       	push   $0x10f
  801d94:	68 60 39 80 00       	push   $0x803960
  801d99:	e8 0c 11 00 00       	call   802eaa <_panic>

00801d9e <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801d9e:	55                   	push   %ebp
  801d9f:	89 e5                	mov    %esp,%ebp
  801da1:	57                   	push   %edi
  801da2:	56                   	push   %esi
  801da3:	53                   	push   %ebx
  801da4:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801da7:	8b 45 08             	mov    0x8(%ebp),%eax
  801daa:	8b 55 0c             	mov    0xc(%ebp),%edx
  801dad:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801db0:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801db3:	8b 7d 18             	mov    0x18(%ebp),%edi
  801db6:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801db9:	cd 30                	int    $0x30
  801dbb:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801dbe:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801dc1:	83 c4 10             	add    $0x10,%esp
  801dc4:	5b                   	pop    %ebx
  801dc5:	5e                   	pop    %esi
  801dc6:	5f                   	pop    %edi
  801dc7:	5d                   	pop    %ebp
  801dc8:	c3                   	ret    

00801dc9 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801dc9:	55                   	push   %ebp
  801dca:	89 e5                	mov    %esp,%ebp
  801dcc:	83 ec 04             	sub    $0x4,%esp
  801dcf:	8b 45 10             	mov    0x10(%ebp),%eax
  801dd2:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801dd5:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801dd8:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801ddc:	8b 45 08             	mov    0x8(%ebp),%eax
  801ddf:	6a 00                	push   $0x0
  801de1:	51                   	push   %ecx
  801de2:	52                   	push   %edx
  801de3:	ff 75 0c             	pushl  0xc(%ebp)
  801de6:	50                   	push   %eax
  801de7:	6a 00                	push   $0x0
  801de9:	e8 b0 ff ff ff       	call   801d9e <syscall>
  801dee:	83 c4 18             	add    $0x18,%esp
}
  801df1:	90                   	nop
  801df2:	c9                   	leave  
  801df3:	c3                   	ret    

00801df4 <sys_cgetc>:

int
sys_cgetc(void)
{
  801df4:	55                   	push   %ebp
  801df5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801df7:	6a 00                	push   $0x0
  801df9:	6a 00                	push   $0x0
  801dfb:	6a 00                	push   $0x0
  801dfd:	6a 00                	push   $0x0
  801dff:	6a 00                	push   $0x0
  801e01:	6a 02                	push   $0x2
  801e03:	e8 96 ff ff ff       	call   801d9e <syscall>
  801e08:	83 c4 18             	add    $0x18,%esp
}
  801e0b:	c9                   	leave  
  801e0c:	c3                   	ret    

00801e0d <sys_lock_cons>:

void sys_lock_cons(void)
{
  801e0d:	55                   	push   %ebp
  801e0e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801e10:	6a 00                	push   $0x0
  801e12:	6a 00                	push   $0x0
  801e14:	6a 00                	push   $0x0
  801e16:	6a 00                	push   $0x0
  801e18:	6a 00                	push   $0x0
  801e1a:	6a 03                	push   $0x3
  801e1c:	e8 7d ff ff ff       	call   801d9e <syscall>
  801e21:	83 c4 18             	add    $0x18,%esp
}
  801e24:	90                   	nop
  801e25:	c9                   	leave  
  801e26:	c3                   	ret    

00801e27 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801e27:	55                   	push   %ebp
  801e28:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801e2a:	6a 00                	push   $0x0
  801e2c:	6a 00                	push   $0x0
  801e2e:	6a 00                	push   $0x0
  801e30:	6a 00                	push   $0x0
  801e32:	6a 00                	push   $0x0
  801e34:	6a 04                	push   $0x4
  801e36:	e8 63 ff ff ff       	call   801d9e <syscall>
  801e3b:	83 c4 18             	add    $0x18,%esp
}
  801e3e:	90                   	nop
  801e3f:	c9                   	leave  
  801e40:	c3                   	ret    

00801e41 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801e41:	55                   	push   %ebp
  801e42:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801e44:	8b 55 0c             	mov    0xc(%ebp),%edx
  801e47:	8b 45 08             	mov    0x8(%ebp),%eax
  801e4a:	6a 00                	push   $0x0
  801e4c:	6a 00                	push   $0x0
  801e4e:	6a 00                	push   $0x0
  801e50:	52                   	push   %edx
  801e51:	50                   	push   %eax
  801e52:	6a 08                	push   $0x8
  801e54:	e8 45 ff ff ff       	call   801d9e <syscall>
  801e59:	83 c4 18             	add    $0x18,%esp
}
  801e5c:	c9                   	leave  
  801e5d:	c3                   	ret    

00801e5e <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801e5e:	55                   	push   %ebp
  801e5f:	89 e5                	mov    %esp,%ebp
  801e61:	56                   	push   %esi
  801e62:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801e63:	8b 75 18             	mov    0x18(%ebp),%esi
  801e66:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801e69:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801e6c:	8b 55 0c             	mov    0xc(%ebp),%edx
  801e6f:	8b 45 08             	mov    0x8(%ebp),%eax
  801e72:	56                   	push   %esi
  801e73:	53                   	push   %ebx
  801e74:	51                   	push   %ecx
  801e75:	52                   	push   %edx
  801e76:	50                   	push   %eax
  801e77:	6a 09                	push   $0x9
  801e79:	e8 20 ff ff ff       	call   801d9e <syscall>
  801e7e:	83 c4 18             	add    $0x18,%esp
}
  801e81:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801e84:	5b                   	pop    %ebx
  801e85:	5e                   	pop    %esi
  801e86:	5d                   	pop    %ebp
  801e87:	c3                   	ret    

00801e88 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801e88:	55                   	push   %ebp
  801e89:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801e8b:	6a 00                	push   $0x0
  801e8d:	6a 00                	push   $0x0
  801e8f:	6a 00                	push   $0x0
  801e91:	6a 00                	push   $0x0
  801e93:	ff 75 08             	pushl  0x8(%ebp)
  801e96:	6a 0a                	push   $0xa
  801e98:	e8 01 ff ff ff       	call   801d9e <syscall>
  801e9d:	83 c4 18             	add    $0x18,%esp
}
  801ea0:	c9                   	leave  
  801ea1:	c3                   	ret    

00801ea2 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801ea2:	55                   	push   %ebp
  801ea3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801ea5:	6a 00                	push   $0x0
  801ea7:	6a 00                	push   $0x0
  801ea9:	6a 00                	push   $0x0
  801eab:	ff 75 0c             	pushl  0xc(%ebp)
  801eae:	ff 75 08             	pushl  0x8(%ebp)
  801eb1:	6a 0b                	push   $0xb
  801eb3:	e8 e6 fe ff ff       	call   801d9e <syscall>
  801eb8:	83 c4 18             	add    $0x18,%esp
}
  801ebb:	c9                   	leave  
  801ebc:	c3                   	ret    

00801ebd <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801ebd:	55                   	push   %ebp
  801ebe:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801ec0:	6a 00                	push   $0x0
  801ec2:	6a 00                	push   $0x0
  801ec4:	6a 00                	push   $0x0
  801ec6:	6a 00                	push   $0x0
  801ec8:	6a 00                	push   $0x0
  801eca:	6a 0c                	push   $0xc
  801ecc:	e8 cd fe ff ff       	call   801d9e <syscall>
  801ed1:	83 c4 18             	add    $0x18,%esp
}
  801ed4:	c9                   	leave  
  801ed5:	c3                   	ret    

00801ed6 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801ed6:	55                   	push   %ebp
  801ed7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801ed9:	6a 00                	push   $0x0
  801edb:	6a 00                	push   $0x0
  801edd:	6a 00                	push   $0x0
  801edf:	6a 00                	push   $0x0
  801ee1:	6a 00                	push   $0x0
  801ee3:	6a 0d                	push   $0xd
  801ee5:	e8 b4 fe ff ff       	call   801d9e <syscall>
  801eea:	83 c4 18             	add    $0x18,%esp
}
  801eed:	c9                   	leave  
  801eee:	c3                   	ret    

00801eef <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801eef:	55                   	push   %ebp
  801ef0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801ef2:	6a 00                	push   $0x0
  801ef4:	6a 00                	push   $0x0
  801ef6:	6a 00                	push   $0x0
  801ef8:	6a 00                	push   $0x0
  801efa:	6a 00                	push   $0x0
  801efc:	6a 0e                	push   $0xe
  801efe:	e8 9b fe ff ff       	call   801d9e <syscall>
  801f03:	83 c4 18             	add    $0x18,%esp
}
  801f06:	c9                   	leave  
  801f07:	c3                   	ret    

00801f08 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801f08:	55                   	push   %ebp
  801f09:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801f0b:	6a 00                	push   $0x0
  801f0d:	6a 00                	push   $0x0
  801f0f:	6a 00                	push   $0x0
  801f11:	6a 00                	push   $0x0
  801f13:	6a 00                	push   $0x0
  801f15:	6a 0f                	push   $0xf
  801f17:	e8 82 fe ff ff       	call   801d9e <syscall>
  801f1c:	83 c4 18             	add    $0x18,%esp
}
  801f1f:	c9                   	leave  
  801f20:	c3                   	ret    

00801f21 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801f21:	55                   	push   %ebp
  801f22:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801f24:	6a 00                	push   $0x0
  801f26:	6a 00                	push   $0x0
  801f28:	6a 00                	push   $0x0
  801f2a:	6a 00                	push   $0x0
  801f2c:	ff 75 08             	pushl  0x8(%ebp)
  801f2f:	6a 10                	push   $0x10
  801f31:	e8 68 fe ff ff       	call   801d9e <syscall>
  801f36:	83 c4 18             	add    $0x18,%esp
}
  801f39:	c9                   	leave  
  801f3a:	c3                   	ret    

00801f3b <sys_scarce_memory>:

void sys_scarce_memory()
{
  801f3b:	55                   	push   %ebp
  801f3c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801f3e:	6a 00                	push   $0x0
  801f40:	6a 00                	push   $0x0
  801f42:	6a 00                	push   $0x0
  801f44:	6a 00                	push   $0x0
  801f46:	6a 00                	push   $0x0
  801f48:	6a 11                	push   $0x11
  801f4a:	e8 4f fe ff ff       	call   801d9e <syscall>
  801f4f:	83 c4 18             	add    $0x18,%esp
}
  801f52:	90                   	nop
  801f53:	c9                   	leave  
  801f54:	c3                   	ret    

00801f55 <sys_cputc>:

void
sys_cputc(const char c)
{
  801f55:	55                   	push   %ebp
  801f56:	89 e5                	mov    %esp,%ebp
  801f58:	83 ec 04             	sub    $0x4,%esp
  801f5b:	8b 45 08             	mov    0x8(%ebp),%eax
  801f5e:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801f61:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801f65:	6a 00                	push   $0x0
  801f67:	6a 00                	push   $0x0
  801f69:	6a 00                	push   $0x0
  801f6b:	6a 00                	push   $0x0
  801f6d:	50                   	push   %eax
  801f6e:	6a 01                	push   $0x1
  801f70:	e8 29 fe ff ff       	call   801d9e <syscall>
  801f75:	83 c4 18             	add    $0x18,%esp
}
  801f78:	90                   	nop
  801f79:	c9                   	leave  
  801f7a:	c3                   	ret    

00801f7b <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801f7b:	55                   	push   %ebp
  801f7c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801f7e:	6a 00                	push   $0x0
  801f80:	6a 00                	push   $0x0
  801f82:	6a 00                	push   $0x0
  801f84:	6a 00                	push   $0x0
  801f86:	6a 00                	push   $0x0
  801f88:	6a 14                	push   $0x14
  801f8a:	e8 0f fe ff ff       	call   801d9e <syscall>
  801f8f:	83 c4 18             	add    $0x18,%esp
}
  801f92:	90                   	nop
  801f93:	c9                   	leave  
  801f94:	c3                   	ret    

00801f95 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801f95:	55                   	push   %ebp
  801f96:	89 e5                	mov    %esp,%ebp
  801f98:	83 ec 04             	sub    $0x4,%esp
  801f9b:	8b 45 10             	mov    0x10(%ebp),%eax
  801f9e:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801fa1:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801fa4:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801fa8:	8b 45 08             	mov    0x8(%ebp),%eax
  801fab:	6a 00                	push   $0x0
  801fad:	51                   	push   %ecx
  801fae:	52                   	push   %edx
  801faf:	ff 75 0c             	pushl  0xc(%ebp)
  801fb2:	50                   	push   %eax
  801fb3:	6a 15                	push   $0x15
  801fb5:	e8 e4 fd ff ff       	call   801d9e <syscall>
  801fba:	83 c4 18             	add    $0x18,%esp
}
  801fbd:	c9                   	leave  
  801fbe:	c3                   	ret    

00801fbf <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801fbf:	55                   	push   %ebp
  801fc0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801fc2:	8b 55 10             	mov    0x10(%ebp),%edx
  801fc5:	8b 45 0c             	mov    0xc(%ebp),%eax
  801fc8:	6a 00                	push   $0x0
  801fca:	6a 00                	push   $0x0
  801fcc:	52                   	push   %edx
  801fcd:	50                   	push   %eax
  801fce:	ff 75 08             	pushl  0x8(%ebp)
  801fd1:	6a 16                	push   $0x16
  801fd3:	e8 c6 fd ff ff       	call   801d9e <syscall>
  801fd8:	83 c4 18             	add    $0x18,%esp
}
  801fdb:	c9                   	leave  
  801fdc:	c3                   	ret    

00801fdd <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801fdd:	55                   	push   %ebp
  801fde:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801fe0:	8b 55 0c             	mov    0xc(%ebp),%edx
  801fe3:	8b 45 08             	mov    0x8(%ebp),%eax
  801fe6:	6a 00                	push   $0x0
  801fe8:	6a 00                	push   $0x0
  801fea:	6a 00                	push   $0x0
  801fec:	52                   	push   %edx
  801fed:	50                   	push   %eax
  801fee:	6a 17                	push   $0x17
  801ff0:	e8 a9 fd ff ff       	call   801d9e <syscall>
  801ff5:	83 c4 18             	add    $0x18,%esp
}
  801ff8:	c9                   	leave  
  801ff9:	c3                   	ret    

00801ffa <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801ffa:	55                   	push   %ebp
  801ffb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801ffd:	8b 55 0c             	mov    0xc(%ebp),%edx
  802000:	8b 45 08             	mov    0x8(%ebp),%eax
  802003:	6a 00                	push   $0x0
  802005:	6a 00                	push   $0x0
  802007:	6a 00                	push   $0x0
  802009:	52                   	push   %edx
  80200a:	50                   	push   %eax
  80200b:	6a 18                	push   $0x18
  80200d:	e8 8c fd ff ff       	call   801d9e <syscall>
  802012:	83 c4 18             	add    $0x18,%esp
}
  802015:	c9                   	leave  
  802016:	c3                   	ret    

00802017 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  802017:	55                   	push   %ebp
  802018:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  80201a:	8b 45 08             	mov    0x8(%ebp),%eax
  80201d:	6a 00                	push   $0x0
  80201f:	ff 75 14             	pushl  0x14(%ebp)
  802022:	ff 75 10             	pushl  0x10(%ebp)
  802025:	ff 75 0c             	pushl  0xc(%ebp)
  802028:	50                   	push   %eax
  802029:	6a 19                	push   $0x19
  80202b:	e8 6e fd ff ff       	call   801d9e <syscall>
  802030:	83 c4 18             	add    $0x18,%esp
}
  802033:	c9                   	leave  
  802034:	c3                   	ret    

00802035 <sys_run_env>:

void sys_run_env(int32 envId)
{
  802035:	55                   	push   %ebp
  802036:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  802038:	8b 45 08             	mov    0x8(%ebp),%eax
  80203b:	6a 00                	push   $0x0
  80203d:	6a 00                	push   $0x0
  80203f:	6a 00                	push   $0x0
  802041:	6a 00                	push   $0x0
  802043:	50                   	push   %eax
  802044:	6a 1a                	push   $0x1a
  802046:	e8 53 fd ff ff       	call   801d9e <syscall>
  80204b:	83 c4 18             	add    $0x18,%esp
}
  80204e:	90                   	nop
  80204f:	c9                   	leave  
  802050:	c3                   	ret    

00802051 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  802051:	55                   	push   %ebp
  802052:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  802054:	8b 45 08             	mov    0x8(%ebp),%eax
  802057:	6a 00                	push   $0x0
  802059:	6a 00                	push   $0x0
  80205b:	6a 00                	push   $0x0
  80205d:	6a 00                	push   $0x0
  80205f:	50                   	push   %eax
  802060:	6a 1b                	push   $0x1b
  802062:	e8 37 fd ff ff       	call   801d9e <syscall>
  802067:	83 c4 18             	add    $0x18,%esp
}
  80206a:	c9                   	leave  
  80206b:	c3                   	ret    

0080206c <sys_getenvid>:

int32 sys_getenvid(void)
{
  80206c:	55                   	push   %ebp
  80206d:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  80206f:	6a 00                	push   $0x0
  802071:	6a 00                	push   $0x0
  802073:	6a 00                	push   $0x0
  802075:	6a 00                	push   $0x0
  802077:	6a 00                	push   $0x0
  802079:	6a 05                	push   $0x5
  80207b:	e8 1e fd ff ff       	call   801d9e <syscall>
  802080:	83 c4 18             	add    $0x18,%esp
}
  802083:	c9                   	leave  
  802084:	c3                   	ret    

00802085 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  802085:	55                   	push   %ebp
  802086:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  802088:	6a 00                	push   $0x0
  80208a:	6a 00                	push   $0x0
  80208c:	6a 00                	push   $0x0
  80208e:	6a 00                	push   $0x0
  802090:	6a 00                	push   $0x0
  802092:	6a 06                	push   $0x6
  802094:	e8 05 fd ff ff       	call   801d9e <syscall>
  802099:	83 c4 18             	add    $0x18,%esp
}
  80209c:	c9                   	leave  
  80209d:	c3                   	ret    

0080209e <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  80209e:	55                   	push   %ebp
  80209f:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8020a1:	6a 00                	push   $0x0
  8020a3:	6a 00                	push   $0x0
  8020a5:	6a 00                	push   $0x0
  8020a7:	6a 00                	push   $0x0
  8020a9:	6a 00                	push   $0x0
  8020ab:	6a 07                	push   $0x7
  8020ad:	e8 ec fc ff ff       	call   801d9e <syscall>
  8020b2:	83 c4 18             	add    $0x18,%esp
}
  8020b5:	c9                   	leave  
  8020b6:	c3                   	ret    

008020b7 <sys_exit_env>:


void sys_exit_env(void)
{
  8020b7:	55                   	push   %ebp
  8020b8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8020ba:	6a 00                	push   $0x0
  8020bc:	6a 00                	push   $0x0
  8020be:	6a 00                	push   $0x0
  8020c0:	6a 00                	push   $0x0
  8020c2:	6a 00                	push   $0x0
  8020c4:	6a 1c                	push   $0x1c
  8020c6:	e8 d3 fc ff ff       	call   801d9e <syscall>
  8020cb:	83 c4 18             	add    $0x18,%esp
}
  8020ce:	90                   	nop
  8020cf:	c9                   	leave  
  8020d0:	c3                   	ret    

008020d1 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8020d1:	55                   	push   %ebp
  8020d2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8020d4:	6a 00                	push   $0x0
  8020d6:	6a 00                	push   $0x0
  8020d8:	ff 75 10             	pushl  0x10(%ebp)
  8020db:	ff 75 0c             	pushl  0xc(%ebp)
  8020de:	ff 75 08             	pushl  0x8(%ebp)
  8020e1:	6a 13                	push   $0x13
  8020e3:	e8 b6 fc ff ff       	call   801d9e <syscall>
  8020e8:	83 c4 18             	add    $0x18,%esp
	return ;
  8020eb:	90                   	nop
}
  8020ec:	c9                   	leave  
  8020ed:	c3                   	ret    

008020ee <sys_rcr2>:
uint32 sys_rcr2()
{
  8020ee:	55                   	push   %ebp
  8020ef:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8020f1:	6a 00                	push   $0x0
  8020f3:	6a 00                	push   $0x0
  8020f5:	6a 00                	push   $0x0
  8020f7:	6a 00                	push   $0x0
  8020f9:	6a 00                	push   $0x0
  8020fb:	6a 1e                	push   $0x1e
  8020fd:	e8 9c fc ff ff       	call   801d9e <syscall>
  802102:	83 c4 18             	add    $0x18,%esp
}
  802105:	c9                   	leave  
  802106:	c3                   	ret    

00802107 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  802107:	55                   	push   %ebp
  802108:	89 e5                	mov    %esp,%ebp
  80210a:	83 ec 04             	sub    $0x4,%esp
  80210d:	8b 45 08             	mov    0x8(%ebp),%eax
  802110:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  802113:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  802117:	6a 00                	push   $0x0
  802119:	6a 00                	push   $0x0
  80211b:	6a 00                	push   $0x0
  80211d:	6a 00                	push   $0x0
  80211f:	50                   	push   %eax
  802120:	6a 1f                	push   $0x1f
  802122:	e8 77 fc ff ff       	call   801d9e <syscall>
  802127:	83 c4 18             	add    $0x18,%esp
	return ;
  80212a:	90                   	nop
}
  80212b:	c9                   	leave  
  80212c:	c3                   	ret    

0080212d <rsttst>:
void rsttst()
{
  80212d:	55                   	push   %ebp
  80212e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  802130:	6a 00                	push   $0x0
  802132:	6a 00                	push   $0x0
  802134:	6a 00                	push   $0x0
  802136:	6a 00                	push   $0x0
  802138:	6a 00                	push   $0x0
  80213a:	6a 21                	push   $0x21
  80213c:	e8 5d fc ff ff       	call   801d9e <syscall>
  802141:	83 c4 18             	add    $0x18,%esp
	return ;
  802144:	90                   	nop
}
  802145:	c9                   	leave  
  802146:	c3                   	ret    

00802147 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  802147:	55                   	push   %ebp
  802148:	89 e5                	mov    %esp,%ebp
  80214a:	83 ec 04             	sub    $0x4,%esp
  80214d:	8b 45 14             	mov    0x14(%ebp),%eax
  802150:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  802153:	8b 55 18             	mov    0x18(%ebp),%edx
  802156:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80215a:	52                   	push   %edx
  80215b:	50                   	push   %eax
  80215c:	ff 75 10             	pushl  0x10(%ebp)
  80215f:	ff 75 0c             	pushl  0xc(%ebp)
  802162:	ff 75 08             	pushl  0x8(%ebp)
  802165:	6a 20                	push   $0x20
  802167:	e8 32 fc ff ff       	call   801d9e <syscall>
  80216c:	83 c4 18             	add    $0x18,%esp
	return ;
  80216f:	90                   	nop
}
  802170:	c9                   	leave  
  802171:	c3                   	ret    

00802172 <chktst>:
void chktst(uint32 n)
{
  802172:	55                   	push   %ebp
  802173:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  802175:	6a 00                	push   $0x0
  802177:	6a 00                	push   $0x0
  802179:	6a 00                	push   $0x0
  80217b:	6a 00                	push   $0x0
  80217d:	ff 75 08             	pushl  0x8(%ebp)
  802180:	6a 22                	push   $0x22
  802182:	e8 17 fc ff ff       	call   801d9e <syscall>
  802187:	83 c4 18             	add    $0x18,%esp
	return ;
  80218a:	90                   	nop
}
  80218b:	c9                   	leave  
  80218c:	c3                   	ret    

0080218d <inctst>:

void inctst()
{
  80218d:	55                   	push   %ebp
  80218e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  802190:	6a 00                	push   $0x0
  802192:	6a 00                	push   $0x0
  802194:	6a 00                	push   $0x0
  802196:	6a 00                	push   $0x0
  802198:	6a 00                	push   $0x0
  80219a:	6a 23                	push   $0x23
  80219c:	e8 fd fb ff ff       	call   801d9e <syscall>
  8021a1:	83 c4 18             	add    $0x18,%esp
	return ;
  8021a4:	90                   	nop
}
  8021a5:	c9                   	leave  
  8021a6:	c3                   	ret    

008021a7 <gettst>:
uint32 gettst()
{
  8021a7:	55                   	push   %ebp
  8021a8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  8021aa:	6a 00                	push   $0x0
  8021ac:	6a 00                	push   $0x0
  8021ae:	6a 00                	push   $0x0
  8021b0:	6a 00                	push   $0x0
  8021b2:	6a 00                	push   $0x0
  8021b4:	6a 24                	push   $0x24
  8021b6:	e8 e3 fb ff ff       	call   801d9e <syscall>
  8021bb:	83 c4 18             	add    $0x18,%esp
}
  8021be:	c9                   	leave  
  8021bf:	c3                   	ret    

008021c0 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  8021c0:	55                   	push   %ebp
  8021c1:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  8021c3:	6a 00                	push   $0x0
  8021c5:	6a 00                	push   $0x0
  8021c7:	6a 00                	push   $0x0
  8021c9:	6a 00                	push   $0x0
  8021cb:	6a 00                	push   $0x0
  8021cd:	6a 25                	push   $0x25
  8021cf:	e8 ca fb ff ff       	call   801d9e <syscall>
  8021d4:	83 c4 18             	add    $0x18,%esp
  8021d7:	a3 48 40 80 00       	mov    %eax,0x804048
	return uheapPlaceStrategy ;
  8021dc:	a1 48 40 80 00       	mov    0x804048,%eax
}
  8021e1:	c9                   	leave  
  8021e2:	c3                   	ret    

008021e3 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  8021e3:	55                   	push   %ebp
  8021e4:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8021e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8021e9:	a3 48 40 80 00       	mov    %eax,0x804048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8021ee:	6a 00                	push   $0x0
  8021f0:	6a 00                	push   $0x0
  8021f2:	6a 00                	push   $0x0
  8021f4:	6a 00                	push   $0x0
  8021f6:	ff 75 08             	pushl  0x8(%ebp)
  8021f9:	6a 26                	push   $0x26
  8021fb:	e8 9e fb ff ff       	call   801d9e <syscall>
  802200:	83 c4 18             	add    $0x18,%esp
	return ;
  802203:	90                   	nop
}
  802204:	c9                   	leave  
  802205:	c3                   	ret    

00802206 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  802206:	55                   	push   %ebp
  802207:	89 e5                	mov    %esp,%ebp
  802209:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  80220a:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80220d:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802210:	8b 55 0c             	mov    0xc(%ebp),%edx
  802213:	8b 45 08             	mov    0x8(%ebp),%eax
  802216:	6a 00                	push   $0x0
  802218:	53                   	push   %ebx
  802219:	51                   	push   %ecx
  80221a:	52                   	push   %edx
  80221b:	50                   	push   %eax
  80221c:	6a 27                	push   $0x27
  80221e:	e8 7b fb ff ff       	call   801d9e <syscall>
  802223:	83 c4 18             	add    $0x18,%esp
}
  802226:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802229:	c9                   	leave  
  80222a:	c3                   	ret    

0080222b <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  80222b:	55                   	push   %ebp
  80222c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  80222e:	8b 55 0c             	mov    0xc(%ebp),%edx
  802231:	8b 45 08             	mov    0x8(%ebp),%eax
  802234:	6a 00                	push   $0x0
  802236:	6a 00                	push   $0x0
  802238:	6a 00                	push   $0x0
  80223a:	52                   	push   %edx
  80223b:	50                   	push   %eax
  80223c:	6a 28                	push   $0x28
  80223e:	e8 5b fb ff ff       	call   801d9e <syscall>
  802243:	83 c4 18             	add    $0x18,%esp
}
  802246:	c9                   	leave  
  802247:	c3                   	ret    

00802248 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  802248:	55                   	push   %ebp
  802249:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  80224b:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80224e:	8b 55 0c             	mov    0xc(%ebp),%edx
  802251:	8b 45 08             	mov    0x8(%ebp),%eax
  802254:	6a 00                	push   $0x0
  802256:	51                   	push   %ecx
  802257:	ff 75 10             	pushl  0x10(%ebp)
  80225a:	52                   	push   %edx
  80225b:	50                   	push   %eax
  80225c:	6a 29                	push   $0x29
  80225e:	e8 3b fb ff ff       	call   801d9e <syscall>
  802263:	83 c4 18             	add    $0x18,%esp
}
  802266:	c9                   	leave  
  802267:	c3                   	ret    

00802268 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  802268:	55                   	push   %ebp
  802269:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  80226b:	6a 00                	push   $0x0
  80226d:	6a 00                	push   $0x0
  80226f:	ff 75 10             	pushl  0x10(%ebp)
  802272:	ff 75 0c             	pushl  0xc(%ebp)
  802275:	ff 75 08             	pushl  0x8(%ebp)
  802278:	6a 12                	push   $0x12
  80227a:	e8 1f fb ff ff       	call   801d9e <syscall>
  80227f:	83 c4 18             	add    $0x18,%esp
	return ;
  802282:	90                   	nop
}
  802283:	c9                   	leave  
  802284:	c3                   	ret    

00802285 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  802285:	55                   	push   %ebp
  802286:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  802288:	8b 55 0c             	mov    0xc(%ebp),%edx
  80228b:	8b 45 08             	mov    0x8(%ebp),%eax
  80228e:	6a 00                	push   $0x0
  802290:	6a 00                	push   $0x0
  802292:	6a 00                	push   $0x0
  802294:	52                   	push   %edx
  802295:	50                   	push   %eax
  802296:	6a 2a                	push   $0x2a
  802298:	e8 01 fb ff ff       	call   801d9e <syscall>
  80229d:	83 c4 18             	add    $0x18,%esp
	return;
  8022a0:	90                   	nop
}
  8022a1:	c9                   	leave  
  8022a2:	c3                   	ret    

008022a3 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  8022a3:	55                   	push   %ebp
  8022a4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  8022a6:	6a 00                	push   $0x0
  8022a8:	6a 00                	push   $0x0
  8022aa:	6a 00                	push   $0x0
  8022ac:	6a 00                	push   $0x0
  8022ae:	6a 00                	push   $0x0
  8022b0:	6a 2b                	push   $0x2b
  8022b2:	e8 e7 fa ff ff       	call   801d9e <syscall>
  8022b7:	83 c4 18             	add    $0x18,%esp
}
  8022ba:	c9                   	leave  
  8022bb:	c3                   	ret    

008022bc <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  8022bc:	55                   	push   %ebp
  8022bd:	89 e5                	mov    %esp,%ebp
  8022bf:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  8022c2:	83 ec 04             	sub    $0x4,%esp
  8022c5:	68 6c 39 80 00       	push   $0x80396c
  8022ca:	68 0a 01 00 00       	push   $0x10a
  8022cf:	68 7c 39 80 00       	push   $0x80397c
  8022d4:	e8 d1 0b 00 00       	call   802eaa <_panic>

008022d9 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  8022d9:	55                   	push   %ebp
  8022da:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  8022dc:	6a 00                	push   $0x0
  8022de:	6a 00                	push   $0x0
  8022e0:	6a 00                	push   $0x0
  8022e2:	ff 75 0c             	pushl  0xc(%ebp)
  8022e5:	ff 75 08             	pushl  0x8(%ebp)
  8022e8:	6a 33                	push   $0x33
  8022ea:	e8 af fa ff ff       	call   801d9e <syscall>
  8022ef:	83 c4 18             	add    $0x18,%esp
	return;
  8022f2:	90                   	nop
}
  8022f3:	c9                   	leave  
  8022f4:	c3                   	ret    

008022f5 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  8022f5:	55                   	push   %ebp
  8022f6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  8022f8:	6a 00                	push   $0x0
  8022fa:	6a 00                	push   $0x0
  8022fc:	6a 00                	push   $0x0
  8022fe:	ff 75 0c             	pushl  0xc(%ebp)
  802301:	ff 75 08             	pushl  0x8(%ebp)
  802304:	6a 34                	push   $0x34
  802306:	e8 93 fa ff ff       	call   801d9e <syscall>
  80230b:	83 c4 18             	add    $0x18,%esp
	return ;
  80230e:	90                   	nop
}
  80230f:	c9                   	leave  
  802310:	c3                   	ret    

00802311 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802311:	55                   	push   %ebp
  802312:	89 e5                	mov    %esp,%ebp
  802314:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802317:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  80231e:	eb 36                	jmp    802356 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  802320:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802323:	c1 e0 04             	shl    $0x4,%eax
  802326:	05 60 40 80 00       	add    $0x804060,%eax
  80232b:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802331:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802334:	c1 e0 04             	shl    $0x4,%eax
  802337:	05 64 40 80 00       	add    $0x804064,%eax
  80233c:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802342:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802345:	c1 e0 04             	shl    $0x4,%eax
  802348:	05 6c 40 80 00       	add    $0x80406c,%eax
  80234d:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802353:	ff 45 fc             	incl   -0x4(%ebp)
  802356:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  80235a:	7e c4                	jle    802320 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  80235c:	90                   	nop
  80235d:	c9                   	leave  
  80235e:	c3                   	ret    

0080235f <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  80235f:	55                   	push   %ebp
  802360:	89 e5                	mov    %esp,%ebp
  802362:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802365:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  80236c:	eb 24                	jmp    802392 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  80236e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802371:	c1 e0 04             	shl    $0x4,%eax
  802374:	05 6c 40 80 00       	add    $0x80406c,%eax
  802379:	8b 00                	mov    (%eax),%eax
  80237b:	83 ec 04             	sub    $0x4,%esp
  80237e:	50                   	push   %eax
  80237f:	ff 75 f4             	pushl  -0xc(%ebp)
  802382:	68 8c 39 80 00       	push   $0x80398c
  802387:	e8 48 e1 ff ff       	call   8004d4 <cprintf>
  80238c:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  80238f:	ff 45 f4             	incl   -0xc(%ebp)
  802392:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802396:	7e d6                	jle    80236e <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802398:	90                   	nop
  802399:	c9                   	leave  
  80239a:	c3                   	ret    

0080239b <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  80239b:	55                   	push   %ebp
  80239c:	89 e5                	mov    %esp,%ebp
  80239e:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  8023a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8023a4:	83 e8 0a             	sub    $0xa,%eax
  8023a7:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  8023aa:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8023ad:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  8023b0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8023b3:	8a 00                	mov    (%eax),%al
  8023b5:	0f b6 c0             	movzbl %al,%eax
  8023b8:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  8023bb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8023be:	ba 01 00 00 00       	mov    $0x1,%edx
  8023c3:	88 c1                	mov    %al,%cl
  8023c5:	d3 e2                	shl    %cl,%edx
  8023c7:	89 d0                	mov    %edx,%eax

}
  8023c9:	c9                   	leave  
  8023ca:	c3                   	ret    

008023cb <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  8023cb:	55                   	push   %ebp
  8023cc:	89 e5                	mov    %esp,%ebp
  8023ce:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  8023d1:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8023d5:	75 0a                	jne    8023e1 <alloc_block+0x16>
  8023d7:	b8 00 00 00 00       	mov    $0x0,%eax
  8023dc:	e9 9e 04 00 00       	jmp    80287f <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  8023e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8023e4:	83 c0 0a             	add    $0xa,%eax
  8023e7:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  8023ea:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  8023f1:	eb 1e                	jmp    802411 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  8023f3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023f6:	ba 01 00 00 00       	mov    $0x1,%edx
  8023fb:	88 c1                	mov    %al,%cl
  8023fd:	d3 e2                	shl    %cl,%edx
  8023ff:	89 d0                	mov    %edx,%eax
  802401:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802404:	72 08                	jb     80240e <alloc_block+0x43>
			level=i;
  802406:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802409:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  80240c:	eb 09                	jmp    802417 <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  80240e:	ff 45 f0             	incl   -0x10(%ebp)
  802411:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802415:	7e dc                	jle    8023f3 <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  802417:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  80241e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802421:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  802424:	eb 23                	jmp    802449 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  802426:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802429:	c1 e0 04             	shl    $0x4,%eax
  80242c:	05 6c 40 80 00       	add    $0x80406c,%eax
  802431:	8b 00                	mov    (%eax),%eax
  802433:	85 c0                	test   %eax,%eax
  802435:	74 0f                	je     802446 <alloc_block+0x7b>
			found = 1;
  802437:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  80243e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802441:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  802444:	eb 09                	jmp    80244f <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802446:	ff 45 e4             	incl   -0x1c(%ebp)
  802449:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  80244d:	7e d7                	jle    802426 <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  80244f:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802453:	0f 85 4e 03 00 00    	jne    8027a7 <alloc_block+0x3dc>

		void *address = create_buddy_space();
  802459:	e8 f3 f2 ff ff       	call   801751 <create_buddy_space>
  80245e:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  802461:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802465:	75 0a                	jne    802471 <alloc_block+0xa6>
  802467:	b8 00 00 00 00       	mov    $0x0,%eax
  80246c:	e9 0e 04 00 00       	jmp    80287f <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  802471:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802474:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  802477:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80247a:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  80247d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802480:	05 00 08 00 00       	add    $0x800,%eax
  802485:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  802488:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80248b:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  80248e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802491:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  802495:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802498:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  80249b:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80249e:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  8024a2:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8024a5:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  8024a8:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  8024ac:	75 14                	jne    8024c2 <alloc_block+0xf7>
  8024ae:	83 ec 04             	sub    $0x4,%esp
  8024b1:	68 9c 39 80 00       	push   $0x80399c
  8024b6:	6a 5a                	push   $0x5a
  8024b8:	68 bf 39 80 00       	push   $0x8039bf
  8024bd:	e8 e8 09 00 00       	call   802eaa <_panic>
  8024c2:	8b 15 10 41 80 00    	mov    0x804110,%edx
  8024c8:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8024cb:	89 50 02             	mov    %edx,0x2(%eax)
  8024ce:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8024d1:	8b 40 02             	mov    0x2(%eax),%eax
  8024d4:	85 c0                	test   %eax,%eax
  8024d6:	74 0d                	je     8024e5 <alloc_block+0x11a>
  8024d8:	a1 10 41 80 00       	mov    0x804110,%eax
  8024dd:	8b 55 cc             	mov    -0x34(%ebp),%edx
  8024e0:	89 50 06             	mov    %edx,0x6(%eax)
  8024e3:	eb 08                	jmp    8024ed <alloc_block+0x122>
  8024e5:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8024e8:	a3 14 41 80 00       	mov    %eax,0x804114
  8024ed:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8024f0:	a3 10 41 80 00       	mov    %eax,0x804110
  8024f5:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8024f8:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8024ff:	a1 1c 41 80 00       	mov    0x80411c,%eax
  802504:	40                   	inc    %eax
  802505:	a3 1c 41 80 00       	mov    %eax,0x80411c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  80250a:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  80250e:	75 14                	jne    802524 <alloc_block+0x159>
  802510:	83 ec 04             	sub    $0x4,%esp
  802513:	68 9c 39 80 00       	push   $0x80399c
  802518:	6a 5b                	push   $0x5b
  80251a:	68 bf 39 80 00       	push   $0x8039bf
  80251f:	e8 86 09 00 00       	call   802eaa <_panic>
  802524:	8b 15 10 41 80 00    	mov    0x804110,%edx
  80252a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80252d:	89 50 02             	mov    %edx,0x2(%eax)
  802530:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802533:	8b 40 02             	mov    0x2(%eax),%eax
  802536:	85 c0                	test   %eax,%eax
  802538:	74 0d                	je     802547 <alloc_block+0x17c>
  80253a:	a1 10 41 80 00       	mov    0x804110,%eax
  80253f:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802542:	89 50 06             	mov    %edx,0x6(%eax)
  802545:	eb 08                	jmp    80254f <alloc_block+0x184>
  802547:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80254a:	a3 14 41 80 00       	mov    %eax,0x804114
  80254f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802552:	a3 10 41 80 00       	mov    %eax,0x804110
  802557:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80255a:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802561:	a1 1c 41 80 00       	mov    0x80411c,%eax
  802566:	40                   	inc    %eax
  802567:	a3 1c 41 80 00       	mov    %eax,0x80411c
		first_free_level=BUDDY_UPPER_LEVEL;
  80256c:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  802573:	e9 2f 02 00 00       	jmp    8027a7 <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  802578:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80257b:	c1 e0 04             	shl    $0x4,%eax
  80257e:	05 60 40 80 00       	add    $0x804060,%eax
  802583:	8b 00                	mov    (%eax),%eax
  802585:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  802588:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  80258c:	75 14                	jne    8025a2 <alloc_block+0x1d7>
  80258e:	83 ec 04             	sub    $0x4,%esp
  802591:	68 d7 39 80 00       	push   $0x8039d7
  802596:	6a 62                	push   $0x62
  802598:	68 bf 39 80 00       	push   $0x8039bf
  80259d:	e8 08 09 00 00       	call   802eaa <_panic>
  8025a2:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025a5:	8b 40 02             	mov    0x2(%eax),%eax
  8025a8:	85 c0                	test   %eax,%eax
  8025aa:	74 11                	je     8025bd <alloc_block+0x1f2>
  8025ac:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025af:	8b 40 02             	mov    0x2(%eax),%eax
  8025b2:	8b 55 c8             	mov    -0x38(%ebp),%edx
  8025b5:	8b 52 06             	mov    0x6(%edx),%edx
  8025b8:	89 50 06             	mov    %edx,0x6(%eax)
  8025bb:	eb 14                	jmp    8025d1 <alloc_block+0x206>
  8025bd:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025c0:	8b 40 06             	mov    0x6(%eax),%eax
  8025c3:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8025c6:	c1 e2 04             	shl    $0x4,%edx
  8025c9:	81 c2 64 40 80 00    	add    $0x804064,%edx
  8025cf:	89 02                	mov    %eax,(%edx)
  8025d1:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025d4:	8b 40 06             	mov    0x6(%eax),%eax
  8025d7:	85 c0                	test   %eax,%eax
  8025d9:	74 11                	je     8025ec <alloc_block+0x221>
  8025db:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025de:	8b 40 06             	mov    0x6(%eax),%eax
  8025e1:	8b 55 c8             	mov    -0x38(%ebp),%edx
  8025e4:	8b 52 02             	mov    0x2(%edx),%edx
  8025e7:	89 50 02             	mov    %edx,0x2(%eax)
  8025ea:	eb 14                	jmp    802600 <alloc_block+0x235>
  8025ec:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025ef:	8b 40 02             	mov    0x2(%eax),%eax
  8025f2:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8025f5:	c1 e2 04             	shl    $0x4,%edx
  8025f8:	81 c2 60 40 80 00    	add    $0x804060,%edx
  8025fe:	89 02                	mov    %eax,(%edx)
  802600:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802603:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80260a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80260d:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802614:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802617:	c1 e0 04             	shl    $0x4,%eax
  80261a:	05 6c 40 80 00       	add    $0x80406c,%eax
  80261f:	8b 00                	mov    (%eax),%eax
  802621:	8d 50 ff             	lea    -0x1(%eax),%edx
  802624:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802627:	c1 e0 04             	shl    $0x4,%eax
  80262a:	05 6c 40 80 00       	add    $0x80406c,%eax
  80262f:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  802631:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802634:	48                   	dec    %eax
  802635:	ba 01 00 00 00       	mov    $0x1,%edx
  80263a:	88 c1                	mov    %al,%cl
  80263c:	d3 e2                	shl    %cl,%edx
  80263e:	89 d0                	mov    %edx,%eax
  802640:	89 c2                	mov    %eax,%edx
  802642:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802645:	31 d0                	xor    %edx,%eax
  802647:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  80264a:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80264d:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  802650:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802653:	8d 50 ff             	lea    -0x1(%eax),%edx
  802656:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802659:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  80265b:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80265e:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  802662:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802665:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802669:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80266c:	8d 50 ff             	lea    -0x1(%eax),%edx
  80266f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802672:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  802674:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802678:	75 14                	jne    80268e <alloc_block+0x2c3>
  80267a:	83 ec 04             	sub    $0x4,%esp
  80267d:	68 9c 39 80 00       	push   $0x80399c
  802682:	6a 69                	push   $0x69
  802684:	68 bf 39 80 00       	push   $0x8039bf
  802689:	e8 1c 08 00 00       	call   802eaa <_panic>
  80268e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802691:	48                   	dec    %eax
  802692:	c1 e0 04             	shl    $0x4,%eax
  802695:	05 60 40 80 00       	add    $0x804060,%eax
  80269a:	8b 10                	mov    (%eax),%edx
  80269c:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80269f:	89 50 02             	mov    %edx,0x2(%eax)
  8026a2:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8026a5:	8b 40 02             	mov    0x2(%eax),%eax
  8026a8:	85 c0                	test   %eax,%eax
  8026aa:	74 16                	je     8026c2 <alloc_block+0x2f7>
  8026ac:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026af:	48                   	dec    %eax
  8026b0:	c1 e0 04             	shl    $0x4,%eax
  8026b3:	05 60 40 80 00       	add    $0x804060,%eax
  8026b8:	8b 00                	mov    (%eax),%eax
  8026ba:	8b 55 c0             	mov    -0x40(%ebp),%edx
  8026bd:	89 50 06             	mov    %edx,0x6(%eax)
  8026c0:	eb 12                	jmp    8026d4 <alloc_block+0x309>
  8026c2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026c5:	48                   	dec    %eax
  8026c6:	c1 e0 04             	shl    $0x4,%eax
  8026c9:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  8026cf:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8026d2:	89 02                	mov    %eax,(%edx)
  8026d4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026d7:	48                   	dec    %eax
  8026d8:	c1 e0 04             	shl    $0x4,%eax
  8026db:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  8026e1:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8026e4:	89 02                	mov    %eax,(%edx)
  8026e6:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8026e9:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8026f0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026f3:	48                   	dec    %eax
  8026f4:	89 c2                	mov    %eax,%edx
  8026f6:	c1 e2 04             	shl    $0x4,%edx
  8026f9:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  8026ff:	8b 12                	mov    (%edx),%edx
  802701:	42                   	inc    %edx
  802702:	c1 e0 04             	shl    $0x4,%eax
  802705:	05 6c 40 80 00       	add    $0x80406c,%eax
  80270a:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  80270c:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802710:	75 14                	jne    802726 <alloc_block+0x35b>
  802712:	83 ec 04             	sub    $0x4,%esp
  802715:	68 9c 39 80 00       	push   $0x80399c
  80271a:	6a 6a                	push   $0x6a
  80271c:	68 bf 39 80 00       	push   $0x8039bf
  802721:	e8 84 07 00 00       	call   802eaa <_panic>
  802726:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802729:	48                   	dec    %eax
  80272a:	c1 e0 04             	shl    $0x4,%eax
  80272d:	05 60 40 80 00       	add    $0x804060,%eax
  802732:	8b 10                	mov    (%eax),%edx
  802734:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802737:	89 50 02             	mov    %edx,0x2(%eax)
  80273a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80273d:	8b 40 02             	mov    0x2(%eax),%eax
  802740:	85 c0                	test   %eax,%eax
  802742:	74 16                	je     80275a <alloc_block+0x38f>
  802744:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802747:	48                   	dec    %eax
  802748:	c1 e0 04             	shl    $0x4,%eax
  80274b:	05 60 40 80 00       	add    $0x804060,%eax
  802750:	8b 00                	mov    (%eax),%eax
  802752:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802755:	89 50 06             	mov    %edx,0x6(%eax)
  802758:	eb 12                	jmp    80276c <alloc_block+0x3a1>
  80275a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80275d:	48                   	dec    %eax
  80275e:	c1 e0 04             	shl    $0x4,%eax
  802761:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802767:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80276a:	89 02                	mov    %eax,(%edx)
  80276c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80276f:	48                   	dec    %eax
  802770:	c1 e0 04             	shl    $0x4,%eax
  802773:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802779:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80277c:	89 02                	mov    %eax,(%edx)
  80277e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802781:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802788:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80278b:	48                   	dec    %eax
  80278c:	89 c2                	mov    %eax,%edx
  80278e:	c1 e2 04             	shl    $0x4,%edx
  802791:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802797:	8b 12                	mov    (%edx),%edx
  802799:	42                   	inc    %edx
  80279a:	c1 e0 04             	shl    $0x4,%eax
  80279d:	05 6c 40 80 00       	add    $0x80406c,%eax
  8027a2:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  8027a4:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  8027a7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8027aa:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8027ad:	0f 87 c5 fd ff ff    	ja     802578 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  8027b3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8027b6:	c1 e0 04             	shl    $0x4,%eax
  8027b9:	05 60 40 80 00       	add    $0x804060,%eax
  8027be:	8b 00                	mov    (%eax),%eax
  8027c0:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  8027c3:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  8027c7:	75 14                	jne    8027dd <alloc_block+0x412>
  8027c9:	83 ec 04             	sub    $0x4,%esp
  8027cc:	68 d7 39 80 00       	push   $0x8039d7
  8027d1:	6a 6e                	push   $0x6e
  8027d3:	68 bf 39 80 00       	push   $0x8039bf
  8027d8:	e8 cd 06 00 00       	call   802eaa <_panic>
  8027dd:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8027e0:	8b 40 02             	mov    0x2(%eax),%eax
  8027e3:	85 c0                	test   %eax,%eax
  8027e5:	74 11                	je     8027f8 <alloc_block+0x42d>
  8027e7:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8027ea:	8b 40 02             	mov    0x2(%eax),%eax
  8027ed:	8b 55 bc             	mov    -0x44(%ebp),%edx
  8027f0:	8b 52 06             	mov    0x6(%edx),%edx
  8027f3:	89 50 06             	mov    %edx,0x6(%eax)
  8027f6:	eb 14                	jmp    80280c <alloc_block+0x441>
  8027f8:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8027fb:	8b 40 06             	mov    0x6(%eax),%eax
  8027fe:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802801:	c1 e2 04             	shl    $0x4,%edx
  802804:	81 c2 64 40 80 00    	add    $0x804064,%edx
  80280a:	89 02                	mov    %eax,(%edx)
  80280c:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80280f:	8b 40 06             	mov    0x6(%eax),%eax
  802812:	85 c0                	test   %eax,%eax
  802814:	74 11                	je     802827 <alloc_block+0x45c>
  802816:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802819:	8b 40 06             	mov    0x6(%eax),%eax
  80281c:	8b 55 bc             	mov    -0x44(%ebp),%edx
  80281f:	8b 52 02             	mov    0x2(%edx),%edx
  802822:	89 50 02             	mov    %edx,0x2(%eax)
  802825:	eb 14                	jmp    80283b <alloc_block+0x470>
  802827:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80282a:	8b 40 02             	mov    0x2(%eax),%eax
  80282d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802830:	c1 e2 04             	shl    $0x4,%edx
  802833:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802839:	89 02                	mov    %eax,(%edx)
  80283b:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80283e:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802845:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802848:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80284f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802852:	c1 e0 04             	shl    $0x4,%eax
  802855:	05 6c 40 80 00       	add    $0x80406c,%eax
  80285a:	8b 00                	mov    (%eax),%eax
  80285c:	8d 50 ff             	lea    -0x1(%eax),%edx
  80285f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802862:	c1 e0 04             	shl    $0x4,%eax
  802865:	05 6c 40 80 00       	add    $0x80406c,%eax
  80286a:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  80286c:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80286f:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  802873:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802876:	83 c0 0a             	add    $0xa,%eax
  802879:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  80287c:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  80287f:	c9                   	leave  
  802880:	c3                   	ret    

00802881 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  802881:	55                   	push   %ebp
  802882:	89 e5                	mov    %esp,%ebp
  802884:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  802887:	8b 45 08             	mov    0x8(%ebp),%eax
  80288a:	83 e8 0a             	sub    $0xa,%eax
  80288d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  802890:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802893:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  802896:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802899:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  80289d:	e9 1a 01 00 00       	jmp    8029bc <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  8028a2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028a5:	83 c0 0a             	add    $0xa,%eax
  8028a8:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  8028ab:	ff 75 ec             	pushl  -0x14(%ebp)
  8028ae:	e8 e8 fa ff ff       	call   80239b <get_block_size>
  8028b3:	83 c4 04             	add    $0x4,%esp
  8028b6:	33 45 f4             	xor    -0xc(%ebp),%eax
  8028b9:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  8028bc:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8028bf:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  8028c2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028c5:	8a 40 01             	mov    0x1(%eax),%al
  8028c8:	3c 01                	cmp    $0x1,%al
  8028ca:	0f 85 f9 00 00 00    	jne    8029c9 <free_block+0x148>
  8028d0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028d3:	8a 10                	mov    (%eax),%dl
  8028d5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028d8:	8a 00                	mov    (%eax),%al
  8028da:	38 c2                	cmp    %al,%dl
  8028dc:	0f 85 e7 00 00 00    	jne    8029c9 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  8028e2:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8028e5:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8028e8:	73 06                	jae    8028f0 <free_block+0x6f>
  8028ea:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8028ed:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  8028f0:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8028f4:	75 17                	jne    80290d <free_block+0x8c>
  8028f6:	83 ec 04             	sub    $0x4,%esp
  8028f9:	68 d7 39 80 00       	push   $0x8039d7
  8028fe:	68 83 00 00 00       	push   $0x83
  802903:	68 bf 39 80 00       	push   $0x8039bf
  802908:	e8 9d 05 00 00       	call   802eaa <_panic>
  80290d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802910:	8b 40 02             	mov    0x2(%eax),%eax
  802913:	85 c0                	test   %eax,%eax
  802915:	74 11                	je     802928 <free_block+0xa7>
  802917:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80291a:	8b 40 02             	mov    0x2(%eax),%eax
  80291d:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802920:	8b 52 06             	mov    0x6(%edx),%edx
  802923:	89 50 06             	mov    %edx,0x6(%eax)
  802926:	eb 19                	jmp    802941 <free_block+0xc0>
  802928:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80292b:	8a 00                	mov    (%eax),%al
  80292d:	0f b6 d0             	movzbl %al,%edx
  802930:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802933:	8b 40 06             	mov    0x6(%eax),%eax
  802936:	c1 e2 04             	shl    $0x4,%edx
  802939:	81 c2 64 40 80 00    	add    $0x804064,%edx
  80293f:	89 02                	mov    %eax,(%edx)
  802941:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802944:	8b 40 06             	mov    0x6(%eax),%eax
  802947:	85 c0                	test   %eax,%eax
  802949:	74 11                	je     80295c <free_block+0xdb>
  80294b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80294e:	8b 40 06             	mov    0x6(%eax),%eax
  802951:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802954:	8b 52 02             	mov    0x2(%edx),%edx
  802957:	89 50 02             	mov    %edx,0x2(%eax)
  80295a:	eb 19                	jmp    802975 <free_block+0xf4>
  80295c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80295f:	8a 00                	mov    (%eax),%al
  802961:	0f b6 d0             	movzbl %al,%edx
  802964:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802967:	8b 40 02             	mov    0x2(%eax),%eax
  80296a:	c1 e2 04             	shl    $0x4,%edx
  80296d:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802973:	89 02                	mov    %eax,(%edx)
  802975:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802978:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80297f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802982:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802989:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80298c:	8a 00                	mov    (%eax),%al
  80298e:	0f b6 c0             	movzbl %al,%eax
  802991:	89 c2                	mov    %eax,%edx
  802993:	c1 e2 04             	shl    $0x4,%edx
  802996:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  80299c:	8b 12                	mov    (%edx),%edx
  80299e:	4a                   	dec    %edx
  80299f:	c1 e0 04             	shl    $0x4,%eax
  8029a2:	05 6c 40 80 00       	add    $0x80406c,%eax
  8029a7:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  8029a9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029ac:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  8029af:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029b2:	8a 00                	mov    (%eax),%al
  8029b4:	8d 50 01             	lea    0x1(%eax),%edx
  8029b7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029ba:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  8029bc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029bf:	8a 00                	mov    (%eax),%al
  8029c1:	3c 0b                	cmp    $0xb,%al
  8029c3:	0f 86 d9 fe ff ff    	jbe    8028a2 <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  8029c9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029cc:	8a 00                	mov    (%eax),%al
  8029ce:	3c 0b                	cmp    $0xb,%al
  8029d0:	76 1c                	jbe    8029ee <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  8029d2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029d5:	83 c0 0a             	add    $0xa,%eax
  8029d8:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  8029db:	83 ec 0c             	sub    $0xc,%esp
  8029de:	ff 75 e0             	pushl  -0x20(%ebp)
  8029e1:	e8 b5 ed ff ff       	call   80179b <delete_buddy_space>
  8029e6:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  8029e9:	e9 af 00 00 00       	jmp    802a9d <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  8029ee:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8029f2:	75 17                	jne    802a0b <free_block+0x18a>
  8029f4:	83 ec 04             	sub    $0x4,%esp
  8029f7:	68 9c 39 80 00       	push   $0x80399c
  8029fc:	68 8d 00 00 00       	push   $0x8d
  802a01:	68 bf 39 80 00       	push   $0x8039bf
  802a06:	e8 9f 04 00 00       	call   802eaa <_panic>
  802a0b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a0e:	8a 00                	mov    (%eax),%al
  802a10:	0f b6 c0             	movzbl %al,%eax
  802a13:	c1 e0 04             	shl    $0x4,%eax
  802a16:	05 60 40 80 00       	add    $0x804060,%eax
  802a1b:	8b 10                	mov    (%eax),%edx
  802a1d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a20:	89 50 02             	mov    %edx,0x2(%eax)
  802a23:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a26:	8b 40 02             	mov    0x2(%eax),%eax
  802a29:	85 c0                	test   %eax,%eax
  802a2b:	74 1a                	je     802a47 <free_block+0x1c6>
  802a2d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a30:	8a 00                	mov    (%eax),%al
  802a32:	0f b6 c0             	movzbl %al,%eax
  802a35:	c1 e0 04             	shl    $0x4,%eax
  802a38:	05 60 40 80 00       	add    $0x804060,%eax
  802a3d:	8b 00                	mov    (%eax),%eax
  802a3f:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802a42:	89 50 06             	mov    %edx,0x6(%eax)
  802a45:	eb 16                	jmp    802a5d <free_block+0x1dc>
  802a47:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a4a:	8a 00                	mov    (%eax),%al
  802a4c:	0f b6 c0             	movzbl %al,%eax
  802a4f:	c1 e0 04             	shl    $0x4,%eax
  802a52:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802a58:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a5b:	89 02                	mov    %eax,(%edx)
  802a5d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a60:	8a 00                	mov    (%eax),%al
  802a62:	0f b6 c0             	movzbl %al,%eax
  802a65:	c1 e0 04             	shl    $0x4,%eax
  802a68:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802a6e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a71:	89 02                	mov    %eax,(%edx)
  802a73:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a76:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802a7d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a80:	8a 00                	mov    (%eax),%al
  802a82:	0f b6 c0             	movzbl %al,%eax
  802a85:	89 c2                	mov    %eax,%edx
  802a87:	c1 e2 04             	shl    $0x4,%edx
  802a8a:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802a90:	8b 12                	mov    (%edx),%edx
  802a92:	42                   	inc    %edx
  802a93:	c1 e0 04             	shl    $0x4,%eax
  802a96:	05 6c 40 80 00       	add    $0x80406c,%eax
  802a9b:	89 10                	mov    %edx,(%eax)
}
  802a9d:	90                   	nop
  802a9e:	c9                   	leave  
  802a9f:	c3                   	ret    

00802aa0 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  802aa0:	55                   	push   %ebp
  802aa1:	89 e5                	mov    %esp,%ebp
  802aa3:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if(va==NULL) return alloc_block(newSize);
  802aa6:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802aaa:	75 13                	jne    802abf <realloc_block+0x1f>
  802aac:	83 ec 0c             	sub    $0xc,%esp
  802aaf:	ff 75 0c             	pushl  0xc(%ebp)
  802ab2:	e8 14 f9 ff ff       	call   8023cb <alloc_block>
  802ab7:	83 c4 10             	add    $0x10,%esp
  802aba:	e9 a7 03 00 00       	jmp    802e66 <realloc_block+0x3c6>
	if(newSize==0){
  802abf:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802ac3:	75 18                	jne    802add <realloc_block+0x3d>
		free_block(va);
  802ac5:	83 ec 0c             	sub    $0xc,%esp
  802ac8:	ff 75 08             	pushl  0x8(%ebp)
  802acb:	e8 b1 fd ff ff       	call   802881 <free_block>
  802ad0:	83 c4 10             	add    $0x10,%esp
		return NULL;
  802ad3:	b8 00 00 00 00       	mov    $0x0,%eax
  802ad8:	e9 89 03 00 00       	jmp    802e66 <realloc_block+0x3c6>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
  802add:	8b 45 08             	mov    0x8(%ebp),%eax
  802ae0:	83 e8 0a             	sub    $0xa,%eax
  802ae3:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
  802ae6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ae9:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 real_size= newSize+META_DATA_SIZE;
  802aec:	8b 45 0c             	mov    0xc(%ebp),%eax
  802aef:	83 c0 0a             	add    $0xa,%eax
  802af2:	89 45 dc             	mov    %eax,-0x24(%ebp)
	int needed_level=-1;
  802af5:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  802afc:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802b03:	eb 1e                	jmp    802b23 <realloc_block+0x83>
		if(BLOCK_SIZE(i)>=real_size){
  802b05:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b08:	ba 01 00 00 00       	mov    $0x1,%edx
  802b0d:	88 c1                	mov    %al,%cl
  802b0f:	d3 e2                	shl    %cl,%edx
  802b11:	89 d0                	mov    %edx,%eax
  802b13:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  802b16:	72 08                	jb     802b20 <realloc_block+0x80>
			needed_level=i;
  802b18:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b1b:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802b1e:	eb 09                	jmp    802b29 <realloc_block+0x89>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
	uint32 real_size= newSize+META_DATA_SIZE;
	int needed_level=-1;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  802b20:	ff 45 f0             	incl   -0x10(%ebp)
  802b23:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802b27:	7e dc                	jle    802b05 <realloc_block+0x65>
		if(BLOCK_SIZE(i)>=real_size){
			needed_level=i;
			break;
		}
	}
	if(needed_level==-1) return NULL;
  802b29:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  802b2d:	75 0a                	jne    802b39 <realloc_block+0x99>
  802b2f:	b8 00 00 00 00       	mov    $0x0,%eax
  802b34:	e9 2d 03 00 00       	jmp    802e66 <realloc_block+0x3c6>
	if(needed_level<=cur->level){
  802b39:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802b3c:	8a 00                	mov    (%eax),%al
  802b3e:	0f b6 c0             	movzbl %al,%eax
  802b41:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802b44:	0f 8c 0b 01 00 00    	jl     802c55 <realloc_block+0x1b5>
		while(cur->level>needed_level){
  802b4a:	e9 ed 00 00 00       	jmp    802c3c <realloc_block+0x19c>
			uint32 baddress= (address^BLOCK_SIZE((cur->level-1)));
  802b4f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802b52:	8a 00                	mov    (%eax),%al
  802b54:	0f b6 c0             	movzbl %al,%eax
  802b57:	48                   	dec    %eax
  802b58:	ba 01 00 00 00       	mov    $0x1,%edx
  802b5d:	88 c1                	mov    %al,%cl
  802b5f:	d3 e2                	shl    %cl,%edx
  802b61:	89 d0                	mov    %edx,%eax
  802b63:	33 45 e4             	xor    -0x1c(%ebp),%eax
  802b66:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)baddress;
  802b69:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802b6c:	89 45 d4             	mov    %eax,-0x2c(%ebp)
			cur->level--;
  802b6f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802b72:	8a 00                	mov    (%eax),%al
  802b74:	8d 50 ff             	lea    -0x1(%eax),%edx
  802b77:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802b7a:	88 10                	mov    %dl,(%eax)
			buddy->level=cur->level;
  802b7c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802b7f:	8a 10                	mov    (%eax),%dl
  802b81:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b84:	88 10                	mov    %dl,(%eax)
			buddy->is_free=1;
  802b86:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b89:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
  802b8d:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802b91:	75 17                	jne    802baa <realloc_block+0x10a>
  802b93:	83 ec 04             	sub    $0x4,%esp
  802b96:	68 9c 39 80 00       	push   $0x80399c
  802b9b:	68 b4 00 00 00       	push   $0xb4
  802ba0:	68 bf 39 80 00       	push   $0x8039bf
  802ba5:	e8 00 03 00 00       	call   802eaa <_panic>
  802baa:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bad:	8a 00                	mov    (%eax),%al
  802baf:	0f b6 c0             	movzbl %al,%eax
  802bb2:	c1 e0 04             	shl    $0x4,%eax
  802bb5:	05 60 40 80 00       	add    $0x804060,%eax
  802bba:	8b 10                	mov    (%eax),%edx
  802bbc:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bbf:	89 50 02             	mov    %edx,0x2(%eax)
  802bc2:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bc5:	8b 40 02             	mov    0x2(%eax),%eax
  802bc8:	85 c0                	test   %eax,%eax
  802bca:	74 1a                	je     802be6 <realloc_block+0x146>
  802bcc:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bcf:	8a 00                	mov    (%eax),%al
  802bd1:	0f b6 c0             	movzbl %al,%eax
  802bd4:	c1 e0 04             	shl    $0x4,%eax
  802bd7:	05 60 40 80 00       	add    $0x804060,%eax
  802bdc:	8b 00                	mov    (%eax),%eax
  802bde:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802be1:	89 50 06             	mov    %edx,0x6(%eax)
  802be4:	eb 16                	jmp    802bfc <realloc_block+0x15c>
  802be6:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802be9:	8a 00                	mov    (%eax),%al
  802beb:	0f b6 c0             	movzbl %al,%eax
  802bee:	c1 e0 04             	shl    $0x4,%eax
  802bf1:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802bf7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bfa:	89 02                	mov    %eax,(%edx)
  802bfc:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bff:	8a 00                	mov    (%eax),%al
  802c01:	0f b6 c0             	movzbl %al,%eax
  802c04:	c1 e0 04             	shl    $0x4,%eax
  802c07:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802c0d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c10:	89 02                	mov    %eax,(%edx)
  802c12:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c15:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802c1c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c1f:	8a 00                	mov    (%eax),%al
  802c21:	0f b6 c0             	movzbl %al,%eax
  802c24:	89 c2                	mov    %eax,%edx
  802c26:	c1 e2 04             	shl    $0x4,%edx
  802c29:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802c2f:	8b 12                	mov    (%edx),%edx
  802c31:	42                   	inc    %edx
  802c32:	c1 e0 04             	shl    $0x4,%eax
  802c35:	05 6c 40 80 00       	add    $0x80406c,%eax
  802c3a:	89 10                	mov    %edx,(%eax)
			break;
		}
	}
	if(needed_level==-1) return NULL;
	if(needed_level<=cur->level){
		while(cur->level>needed_level){
  802c3c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802c3f:	8a 00                	mov    (%eax),%al
  802c41:	0f b6 c0             	movzbl %al,%eax
  802c44:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802c47:	0f 8f 02 ff ff ff    	jg     802b4f <realloc_block+0xaf>
			cur->level--;
			buddy->level=cur->level;
			buddy->is_free=1;
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
		}
		return va;
  802c4d:	8b 45 08             	mov    0x8(%ebp),%eax
  802c50:	e9 11 02 00 00       	jmp    802e66 <realloc_block+0x3c6>
	}
	uint32 check_address=address;
  802c55:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802c58:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int check_level=cur->level;
  802c5b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802c5e:	8a 00                	mov    (%eax),%al
  802c60:	0f b6 c0             	movzbl %al,%eax
  802c63:	89 45 e8             	mov    %eax,-0x18(%ebp)
	while(check_level<needed_level){
  802c66:	eb 42                	jmp    802caa <realloc_block+0x20a>
		uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  802c68:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802c6b:	ba 01 00 00 00       	mov    $0x1,%edx
  802c70:	88 c1                	mov    %al,%cl
  802c72:	d3 e2                	shl    %cl,%edx
  802c74:	89 d0                	mov    %edx,%eax
  802c76:	33 45 ec             	xor    -0x14(%ebp),%eax
  802c79:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  802c7c:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802c7f:	89 45 cc             	mov    %eax,-0x34(%ebp)
		if(buddy->is_free==1 && buddy->level==check_level){
  802c82:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802c85:	8a 40 01             	mov    0x1(%eax),%al
  802c88:	3c 01                	cmp    $0x1,%al
  802c8a:	75 26                	jne    802cb2 <realloc_block+0x212>
  802c8c:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802c8f:	8a 00                	mov    (%eax),%al
  802c91:	0f b6 c0             	movzbl %al,%eax
  802c94:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  802c97:	75 19                	jne    802cb2 <realloc_block+0x212>
			if(buddy_address<check_address) check_address=buddy_address;
  802c99:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802c9c:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802c9f:	73 06                	jae    802ca7 <realloc_block+0x207>
  802ca1:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802ca4:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  802ca7:	ff 45 e8             	incl   -0x18(%ebp)
		}
		return va;
	}
	uint32 check_address=address;
	int check_level=cur->level;
	while(check_level<needed_level){
  802caa:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802cad:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802cb0:	7c b6                	jl     802c68 <realloc_block+0x1c8>
			check_level++;
		}
		else break;

	}
	if(check_level==needed_level){
  802cb2:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802cb5:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802cb8:	0f 85 56 01 00 00    	jne    802e14 <realloc_block+0x374>
		check_address=address;
  802cbe:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802cc1:	89 45 ec             	mov    %eax,-0x14(%ebp)
		check_level=cur->level;
  802cc4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802cc7:	8a 00                	mov    (%eax),%al
  802cc9:	0f b6 c0             	movzbl %al,%eax
  802ccc:	89 45 e8             	mov    %eax,-0x18(%ebp)
		while(check_level<needed_level){
  802ccf:	e9 e4 00 00 00       	jmp    802db8 <realloc_block+0x318>
			uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  802cd4:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802cd7:	ba 01 00 00 00       	mov    $0x1,%edx
  802cdc:	88 c1                	mov    %al,%cl
  802cde:	d3 e2                	shl    %cl,%edx
  802ce0:	89 d0                	mov    %edx,%eax
  802ce2:	33 45 ec             	xor    -0x14(%ebp),%eax
  802ce5:	89 45 c8             	mov    %eax,-0x38(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  802ce8:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ceb:	89 45 c4             	mov    %eax,-0x3c(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  802cee:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  802cf2:	75 17                	jne    802d0b <realloc_block+0x26b>
  802cf4:	83 ec 04             	sub    $0x4,%esp
  802cf7:	68 d7 39 80 00       	push   $0x8039d7
  802cfc:	68 ca 00 00 00       	push   $0xca
  802d01:	68 bf 39 80 00       	push   $0x8039bf
  802d06:	e8 9f 01 00 00       	call   802eaa <_panic>
  802d0b:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d0e:	8b 40 02             	mov    0x2(%eax),%eax
  802d11:	85 c0                	test   %eax,%eax
  802d13:	74 11                	je     802d26 <realloc_block+0x286>
  802d15:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d18:	8b 40 02             	mov    0x2(%eax),%eax
  802d1b:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802d1e:	8b 52 06             	mov    0x6(%edx),%edx
  802d21:	89 50 06             	mov    %edx,0x6(%eax)
  802d24:	eb 19                	jmp    802d3f <realloc_block+0x29f>
  802d26:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d29:	8a 00                	mov    (%eax),%al
  802d2b:	0f b6 d0             	movzbl %al,%edx
  802d2e:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d31:	8b 40 06             	mov    0x6(%eax),%eax
  802d34:	c1 e2 04             	shl    $0x4,%edx
  802d37:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802d3d:	89 02                	mov    %eax,(%edx)
  802d3f:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d42:	8b 40 06             	mov    0x6(%eax),%eax
  802d45:	85 c0                	test   %eax,%eax
  802d47:	74 11                	je     802d5a <realloc_block+0x2ba>
  802d49:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d4c:	8b 40 06             	mov    0x6(%eax),%eax
  802d4f:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802d52:	8b 52 02             	mov    0x2(%edx),%edx
  802d55:	89 50 02             	mov    %edx,0x2(%eax)
  802d58:	eb 19                	jmp    802d73 <realloc_block+0x2d3>
  802d5a:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d5d:	8a 00                	mov    (%eax),%al
  802d5f:	0f b6 d0             	movzbl %al,%edx
  802d62:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d65:	8b 40 02             	mov    0x2(%eax),%eax
  802d68:	c1 e2 04             	shl    $0x4,%edx
  802d6b:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802d71:	89 02                	mov    %eax,(%edx)
  802d73:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d76:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802d7d:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d80:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802d87:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d8a:	8a 00                	mov    (%eax),%al
  802d8c:	0f b6 c0             	movzbl %al,%eax
  802d8f:	89 c2                	mov    %eax,%edx
  802d91:	c1 e2 04             	shl    $0x4,%edx
  802d94:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802d9a:	8b 12                	mov    (%edx),%edx
  802d9c:	4a                   	dec    %edx
  802d9d:	c1 e0 04             	shl    $0x4,%eax
  802da0:	05 6c 40 80 00       	add    $0x80406c,%eax
  802da5:	89 10                	mov    %edx,(%eax)
			if(buddy_address<check_address) check_address=buddy_address;
  802da7:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802daa:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802dad:	73 06                	jae    802db5 <realloc_block+0x315>
  802daf:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802db2:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  802db5:	ff 45 e8             	incl   -0x18(%ebp)

	}
	if(check_level==needed_level){
		check_address=address;
		check_level=cur->level;
		while(check_level<needed_level){
  802db8:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802dbb:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802dbe:	0f 8c 10 ff ff ff    	jl     802cd4 <realloc_block+0x234>
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
			if(buddy_address<check_address) check_address=buddy_address;
			check_level++;
		}
		void *ret_address= (void *)(check_address+META_DATA_SIZE);
  802dc4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802dc7:	83 c0 0a             	add    $0xa,%eax
  802dca:	89 45 c0             	mov    %eax,-0x40(%ebp)
		if(va!=ret_address) memmove(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  802dcd:	8b 45 08             	mov    0x8(%ebp),%eax
  802dd0:	3b 45 c0             	cmp    -0x40(%ebp),%eax
  802dd3:	74 23                	je     802df8 <realloc_block+0x358>
  802dd5:	83 ec 0c             	sub    $0xc,%esp
  802dd8:	ff 75 08             	pushl  0x8(%ebp)
  802ddb:	e8 bb f5 ff ff       	call   80239b <get_block_size>
  802de0:	83 c4 10             	add    $0x10,%esp
  802de3:	83 e8 0a             	sub    $0xa,%eax
  802de6:	83 ec 04             	sub    $0x4,%esp
  802de9:	50                   	push   %eax
  802dea:	ff 75 08             	pushl  0x8(%ebp)
  802ded:	ff 75 c0             	pushl  -0x40(%ebp)
  802df0:	e8 c9 e2 ff ff       	call   8010be <memmove>
  802df5:	83 c4 10             	add    $0x10,%esp
		struct BlockMetaData *final = (struct BlockMetaData *) check_address;
  802df8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802dfb:	89 45 bc             	mov    %eax,-0x44(%ebp)
		final->level=needed_level;
  802dfe:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e01:	88 c2                	mov    %al,%dl
  802e03:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e06:	88 10                	mov    %dl,(%eax)
		final->is_free=0;
  802e08:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e0b:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		return ret_address;
  802e0f:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802e12:	eb 52                	jmp    802e66 <realloc_block+0x3c6>
	}
	void *ret_address=alloc_block(newSize);
  802e14:	83 ec 0c             	sub    $0xc,%esp
  802e17:	ff 75 0c             	pushl  0xc(%ebp)
  802e1a:	e8 ac f5 ff ff       	call   8023cb <alloc_block>
  802e1f:	83 c4 10             	add    $0x10,%esp
  802e22:	89 45 b8             	mov    %eax,-0x48(%ebp)
	if(ret_address!=NULL){
  802e25:	83 7d b8 00          	cmpl   $0x0,-0x48(%ebp)
  802e29:	74 36                	je     802e61 <realloc_block+0x3c1>
		memcpy(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  802e2b:	83 ec 0c             	sub    $0xc,%esp
  802e2e:	ff 75 08             	pushl  0x8(%ebp)
  802e31:	e8 65 f5 ff ff       	call   80239b <get_block_size>
  802e36:	83 c4 10             	add    $0x10,%esp
  802e39:	83 e8 0a             	sub    $0xa,%eax
  802e3c:	83 ec 04             	sub    $0x4,%esp
  802e3f:	50                   	push   %eax
  802e40:	ff 75 08             	pushl  0x8(%ebp)
  802e43:	ff 75 b8             	pushl  -0x48(%ebp)
  802e46:	e8 fb e1 ff ff       	call   801046 <memcpy>
  802e4b:	83 c4 10             	add    $0x10,%esp
		free_block(va);
  802e4e:	83 ec 0c             	sub    $0xc,%esp
  802e51:	ff 75 08             	pushl  0x8(%ebp)
  802e54:	e8 28 fa ff ff       	call   802881 <free_block>
  802e59:	83 c4 10             	add    $0x10,%esp
		return ret_address;
  802e5c:	8b 45 b8             	mov    -0x48(%ebp),%eax
  802e5f:	eb 05                	jmp    802e66 <realloc_block+0x3c6>
	}
	return NULL;
  802e61:	b8 00 00 00 00       	mov    $0x0,%eax

}
  802e66:	c9                   	leave  
  802e67:	c3                   	ret    

00802e68 <cputchar>:
#include <inc/lib.h>


void
cputchar(int ch)
{
  802e68:	55                   	push   %ebp
  802e69:	89 e5                	mov    %esp,%ebp
  802e6b:	83 ec 18             	sub    $0x18,%esp
	char c = ch;
  802e6e:	8b 45 08             	mov    0x8(%ebp),%eax
  802e71:	88 45 f7             	mov    %al,-0x9(%ebp)

	// Unlike standard Unix's putchar,
	// the cputchar function _always_ outputs to the system console.
	//sys_cputs(&c, 1);

	sys_cputc(c);
  802e74:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  802e78:	83 ec 0c             	sub    $0xc,%esp
  802e7b:	50                   	push   %eax
  802e7c:	e8 d4 f0 ff ff       	call   801f55 <sys_cputc>
  802e81:	83 c4 10             	add    $0x10,%esp
}
  802e84:	90                   	nop
  802e85:	c9                   	leave  
  802e86:	c3                   	ret    

00802e87 <getchar>:


int
getchar(void)
{
  802e87:	55                   	push   %ebp
  802e88:	89 e5                	mov    %esp,%ebp
  802e8a:	83 ec 18             	sub    $0x18,%esp
	int c;
	while ((c = sys_cgetc()) == 0);
  802e8d:	e8 62 ef ff ff       	call   801df4 <sys_cgetc>
  802e92:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802e95:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802e99:	74 f2                	je     802e8d <getchar+0x6>
	return c;
  802e9b:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  802e9e:	c9                   	leave  
  802e9f:	c3                   	ret    

00802ea0 <iscons>:

int iscons(int fdnum)
{
  802ea0:	55                   	push   %ebp
  802ea1:	89 e5                	mov    %esp,%ebp
	// used by readline
	return 1;
  802ea3:	b8 01 00 00 00       	mov    $0x1,%eax
}
  802ea8:	5d                   	pop    %ebp
  802ea9:	c3                   	ret    

00802eaa <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  802eaa:	55                   	push   %ebp
  802eab:	89 e5                	mov    %esp,%ebp
  802ead:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  802eb0:	8d 45 10             	lea    0x10(%ebp),%eax
  802eb3:	83 c0 04             	add    $0x4,%eax
  802eb6:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  802eb9:	a1 b4 41 a0 00       	mov    0xa041b4,%eax
  802ebe:	85 c0                	test   %eax,%eax
  802ec0:	74 16                	je     802ed8 <_panic+0x2e>
		cprintf("%s: ", argv0);
  802ec2:	a1 b4 41 a0 00       	mov    0xa041b4,%eax
  802ec7:	83 ec 08             	sub    $0x8,%esp
  802eca:	50                   	push   %eax
  802ecb:	68 f8 39 80 00       	push   $0x8039f8
  802ed0:	e8 ff d5 ff ff       	call   8004d4 <cprintf>
  802ed5:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  802ed8:	a1 04 40 80 00       	mov    0x804004,%eax
  802edd:	83 ec 0c             	sub    $0xc,%esp
  802ee0:	ff 75 0c             	pushl  0xc(%ebp)
  802ee3:	ff 75 08             	pushl  0x8(%ebp)
  802ee6:	50                   	push   %eax
  802ee7:	68 00 3a 80 00       	push   $0x803a00
  802eec:	6a 74                	push   $0x74
  802eee:	e8 0e d6 ff ff       	call   800501 <cprintf_colored>
  802ef3:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  802ef6:	8b 45 10             	mov    0x10(%ebp),%eax
  802ef9:	83 ec 08             	sub    $0x8,%esp
  802efc:	ff 75 f4             	pushl  -0xc(%ebp)
  802eff:	50                   	push   %eax
  802f00:	e8 60 d5 ff ff       	call   800465 <vcprintf>
  802f05:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  802f08:	83 ec 08             	sub    $0x8,%esp
  802f0b:	6a 00                	push   $0x0
  802f0d:	68 28 3a 80 00       	push   $0x803a28
  802f12:	e8 4e d5 ff ff       	call   800465 <vcprintf>
  802f17:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  802f1a:	e8 c7 d4 ff ff       	call   8003e6 <exit>

	// should not return here
	while (1) ;
  802f1f:	eb fe                	jmp    802f1f <_panic+0x75>

00802f21 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  802f21:	55                   	push   %ebp
  802f22:	89 e5                	mov    %esp,%ebp
  802f24:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  802f27:	a1 20 40 80 00       	mov    0x804020,%eax
  802f2c:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  802f32:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f35:	39 c2                	cmp    %eax,%edx
  802f37:	74 14                	je     802f4d <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  802f39:	83 ec 04             	sub    $0x4,%esp
  802f3c:	68 2c 3a 80 00       	push   $0x803a2c
  802f41:	6a 26                	push   $0x26
  802f43:	68 78 3a 80 00       	push   $0x803a78
  802f48:	e8 5d ff ff ff       	call   802eaa <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  802f4d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  802f54:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  802f5b:	e9 c5 00 00 00       	jmp    803025 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  802f60:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f63:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802f6a:	8b 45 08             	mov    0x8(%ebp),%eax
  802f6d:	01 d0                	add    %edx,%eax
  802f6f:	8b 00                	mov    (%eax),%eax
  802f71:	85 c0                	test   %eax,%eax
  802f73:	75 08                	jne    802f7d <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  802f75:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  802f78:	e9 a5 00 00 00       	jmp    803022 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  802f7d:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802f84:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  802f8b:	eb 69                	jmp    802ff6 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  802f8d:	a1 20 40 80 00       	mov    0x804020,%eax
  802f92:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  802f98:	8b 55 e8             	mov    -0x18(%ebp),%edx
  802f9b:	89 d0                	mov    %edx,%eax
  802f9d:	01 c0                	add    %eax,%eax
  802f9f:	01 d0                	add    %edx,%eax
  802fa1:	c1 e0 03             	shl    $0x3,%eax
  802fa4:	01 c8                	add    %ecx,%eax
  802fa6:	8a 40 04             	mov    0x4(%eax),%al
  802fa9:	84 c0                	test   %al,%al
  802fab:	75 46                	jne    802ff3 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  802fad:	a1 20 40 80 00       	mov    0x804020,%eax
  802fb2:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  802fb8:	8b 55 e8             	mov    -0x18(%ebp),%edx
  802fbb:	89 d0                	mov    %edx,%eax
  802fbd:	01 c0                	add    %eax,%eax
  802fbf:	01 d0                	add    %edx,%eax
  802fc1:	c1 e0 03             	shl    $0x3,%eax
  802fc4:	01 c8                	add    %ecx,%eax
  802fc6:	8b 00                	mov    (%eax),%eax
  802fc8:	89 45 dc             	mov    %eax,-0x24(%ebp)
  802fcb:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802fce:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  802fd3:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  802fd5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fd8:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  802fdf:	8b 45 08             	mov    0x8(%ebp),%eax
  802fe2:	01 c8                	add    %ecx,%eax
  802fe4:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  802fe6:	39 c2                	cmp    %eax,%edx
  802fe8:	75 09                	jne    802ff3 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  802fea:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  802ff1:	eb 15                	jmp    803008 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802ff3:	ff 45 e8             	incl   -0x18(%ebp)
  802ff6:	a1 20 40 80 00       	mov    0x804020,%eax
  802ffb:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  803001:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803004:	39 c2                	cmp    %eax,%edx
  803006:	77 85                	ja     802f8d <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  803008:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80300c:	75 14                	jne    803022 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  80300e:	83 ec 04             	sub    $0x4,%esp
  803011:	68 84 3a 80 00       	push   $0x803a84
  803016:	6a 3a                	push   $0x3a
  803018:	68 78 3a 80 00       	push   $0x803a78
  80301d:	e8 88 fe ff ff       	call   802eaa <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  803022:	ff 45 f0             	incl   -0x10(%ebp)
  803025:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803028:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80302b:	0f 8c 2f ff ff ff    	jl     802f60 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  803031:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  803038:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  80303f:	eb 26                	jmp    803067 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  803041:	a1 20 40 80 00       	mov    0x804020,%eax
  803046:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  80304c:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80304f:	89 d0                	mov    %edx,%eax
  803051:	01 c0                	add    %eax,%eax
  803053:	01 d0                	add    %edx,%eax
  803055:	c1 e0 03             	shl    $0x3,%eax
  803058:	01 c8                	add    %ecx,%eax
  80305a:	8a 40 04             	mov    0x4(%eax),%al
  80305d:	3c 01                	cmp    $0x1,%al
  80305f:	75 03                	jne    803064 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  803061:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  803064:	ff 45 e0             	incl   -0x20(%ebp)
  803067:	a1 20 40 80 00       	mov    0x804020,%eax
  80306c:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  803072:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803075:	39 c2                	cmp    %eax,%edx
  803077:	77 c8                	ja     803041 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  803079:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80307c:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  80307f:	74 14                	je     803095 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  803081:	83 ec 04             	sub    $0x4,%esp
  803084:	68 d8 3a 80 00       	push   $0x803ad8
  803089:	6a 44                	push   $0x44
  80308b:	68 78 3a 80 00       	push   $0x803a78
  803090:	e8 15 fe ff ff       	call   802eaa <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  803095:	90                   	nop
  803096:	c9                   	leave  
  803097:	c3                   	ret    

00803098 <__udivdi3>:
  803098:	55                   	push   %ebp
  803099:	57                   	push   %edi
  80309a:	56                   	push   %esi
  80309b:	53                   	push   %ebx
  80309c:	83 ec 1c             	sub    $0x1c,%esp
  80309f:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  8030a3:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  8030a7:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8030ab:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  8030af:	89 ca                	mov    %ecx,%edx
  8030b1:	89 f8                	mov    %edi,%eax
  8030b3:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  8030b7:	85 f6                	test   %esi,%esi
  8030b9:	75 2d                	jne    8030e8 <__udivdi3+0x50>
  8030bb:	39 cf                	cmp    %ecx,%edi
  8030bd:	77 65                	ja     803124 <__udivdi3+0x8c>
  8030bf:	89 fd                	mov    %edi,%ebp
  8030c1:	85 ff                	test   %edi,%edi
  8030c3:	75 0b                	jne    8030d0 <__udivdi3+0x38>
  8030c5:	b8 01 00 00 00       	mov    $0x1,%eax
  8030ca:	31 d2                	xor    %edx,%edx
  8030cc:	f7 f7                	div    %edi
  8030ce:	89 c5                	mov    %eax,%ebp
  8030d0:	31 d2                	xor    %edx,%edx
  8030d2:	89 c8                	mov    %ecx,%eax
  8030d4:	f7 f5                	div    %ebp
  8030d6:	89 c1                	mov    %eax,%ecx
  8030d8:	89 d8                	mov    %ebx,%eax
  8030da:	f7 f5                	div    %ebp
  8030dc:	89 cf                	mov    %ecx,%edi
  8030de:	89 fa                	mov    %edi,%edx
  8030e0:	83 c4 1c             	add    $0x1c,%esp
  8030e3:	5b                   	pop    %ebx
  8030e4:	5e                   	pop    %esi
  8030e5:	5f                   	pop    %edi
  8030e6:	5d                   	pop    %ebp
  8030e7:	c3                   	ret    
  8030e8:	39 ce                	cmp    %ecx,%esi
  8030ea:	77 28                	ja     803114 <__udivdi3+0x7c>
  8030ec:	0f bd fe             	bsr    %esi,%edi
  8030ef:	83 f7 1f             	xor    $0x1f,%edi
  8030f2:	75 40                	jne    803134 <__udivdi3+0x9c>
  8030f4:	39 ce                	cmp    %ecx,%esi
  8030f6:	72 0a                	jb     803102 <__udivdi3+0x6a>
  8030f8:	3b 44 24 08          	cmp    0x8(%esp),%eax
  8030fc:	0f 87 9e 00 00 00    	ja     8031a0 <__udivdi3+0x108>
  803102:	b8 01 00 00 00       	mov    $0x1,%eax
  803107:	89 fa                	mov    %edi,%edx
  803109:	83 c4 1c             	add    $0x1c,%esp
  80310c:	5b                   	pop    %ebx
  80310d:	5e                   	pop    %esi
  80310e:	5f                   	pop    %edi
  80310f:	5d                   	pop    %ebp
  803110:	c3                   	ret    
  803111:	8d 76 00             	lea    0x0(%esi),%esi
  803114:	31 ff                	xor    %edi,%edi
  803116:	31 c0                	xor    %eax,%eax
  803118:	89 fa                	mov    %edi,%edx
  80311a:	83 c4 1c             	add    $0x1c,%esp
  80311d:	5b                   	pop    %ebx
  80311e:	5e                   	pop    %esi
  80311f:	5f                   	pop    %edi
  803120:	5d                   	pop    %ebp
  803121:	c3                   	ret    
  803122:	66 90                	xchg   %ax,%ax
  803124:	89 d8                	mov    %ebx,%eax
  803126:	f7 f7                	div    %edi
  803128:	31 ff                	xor    %edi,%edi
  80312a:	89 fa                	mov    %edi,%edx
  80312c:	83 c4 1c             	add    $0x1c,%esp
  80312f:	5b                   	pop    %ebx
  803130:	5e                   	pop    %esi
  803131:	5f                   	pop    %edi
  803132:	5d                   	pop    %ebp
  803133:	c3                   	ret    
  803134:	bd 20 00 00 00       	mov    $0x20,%ebp
  803139:	89 eb                	mov    %ebp,%ebx
  80313b:	29 fb                	sub    %edi,%ebx
  80313d:	89 f9                	mov    %edi,%ecx
  80313f:	d3 e6                	shl    %cl,%esi
  803141:	89 c5                	mov    %eax,%ebp
  803143:	88 d9                	mov    %bl,%cl
  803145:	d3 ed                	shr    %cl,%ebp
  803147:	89 e9                	mov    %ebp,%ecx
  803149:	09 f1                	or     %esi,%ecx
  80314b:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  80314f:	89 f9                	mov    %edi,%ecx
  803151:	d3 e0                	shl    %cl,%eax
  803153:	89 c5                	mov    %eax,%ebp
  803155:	89 d6                	mov    %edx,%esi
  803157:	88 d9                	mov    %bl,%cl
  803159:	d3 ee                	shr    %cl,%esi
  80315b:	89 f9                	mov    %edi,%ecx
  80315d:	d3 e2                	shl    %cl,%edx
  80315f:	8b 44 24 08          	mov    0x8(%esp),%eax
  803163:	88 d9                	mov    %bl,%cl
  803165:	d3 e8                	shr    %cl,%eax
  803167:	09 c2                	or     %eax,%edx
  803169:	89 d0                	mov    %edx,%eax
  80316b:	89 f2                	mov    %esi,%edx
  80316d:	f7 74 24 0c          	divl   0xc(%esp)
  803171:	89 d6                	mov    %edx,%esi
  803173:	89 c3                	mov    %eax,%ebx
  803175:	f7 e5                	mul    %ebp
  803177:	39 d6                	cmp    %edx,%esi
  803179:	72 19                	jb     803194 <__udivdi3+0xfc>
  80317b:	74 0b                	je     803188 <__udivdi3+0xf0>
  80317d:	89 d8                	mov    %ebx,%eax
  80317f:	31 ff                	xor    %edi,%edi
  803181:	e9 58 ff ff ff       	jmp    8030de <__udivdi3+0x46>
  803186:	66 90                	xchg   %ax,%ax
  803188:	8b 54 24 08          	mov    0x8(%esp),%edx
  80318c:	89 f9                	mov    %edi,%ecx
  80318e:	d3 e2                	shl    %cl,%edx
  803190:	39 c2                	cmp    %eax,%edx
  803192:	73 e9                	jae    80317d <__udivdi3+0xe5>
  803194:	8d 43 ff             	lea    -0x1(%ebx),%eax
  803197:	31 ff                	xor    %edi,%edi
  803199:	e9 40 ff ff ff       	jmp    8030de <__udivdi3+0x46>
  80319e:	66 90                	xchg   %ax,%ax
  8031a0:	31 c0                	xor    %eax,%eax
  8031a2:	e9 37 ff ff ff       	jmp    8030de <__udivdi3+0x46>
  8031a7:	90                   	nop

008031a8 <__umoddi3>:
  8031a8:	55                   	push   %ebp
  8031a9:	57                   	push   %edi
  8031aa:	56                   	push   %esi
  8031ab:	53                   	push   %ebx
  8031ac:	83 ec 1c             	sub    $0x1c,%esp
  8031af:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  8031b3:	8b 74 24 34          	mov    0x34(%esp),%esi
  8031b7:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8031bb:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  8031bf:	89 44 24 0c          	mov    %eax,0xc(%esp)
  8031c3:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  8031c7:	89 f3                	mov    %esi,%ebx
  8031c9:	89 fa                	mov    %edi,%edx
  8031cb:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8031cf:	89 34 24             	mov    %esi,(%esp)
  8031d2:	85 c0                	test   %eax,%eax
  8031d4:	75 1a                	jne    8031f0 <__umoddi3+0x48>
  8031d6:	39 f7                	cmp    %esi,%edi
  8031d8:	0f 86 a2 00 00 00    	jbe    803280 <__umoddi3+0xd8>
  8031de:	89 c8                	mov    %ecx,%eax
  8031e0:	89 f2                	mov    %esi,%edx
  8031e2:	f7 f7                	div    %edi
  8031e4:	89 d0                	mov    %edx,%eax
  8031e6:	31 d2                	xor    %edx,%edx
  8031e8:	83 c4 1c             	add    $0x1c,%esp
  8031eb:	5b                   	pop    %ebx
  8031ec:	5e                   	pop    %esi
  8031ed:	5f                   	pop    %edi
  8031ee:	5d                   	pop    %ebp
  8031ef:	c3                   	ret    
  8031f0:	39 f0                	cmp    %esi,%eax
  8031f2:	0f 87 ac 00 00 00    	ja     8032a4 <__umoddi3+0xfc>
  8031f8:	0f bd e8             	bsr    %eax,%ebp
  8031fb:	83 f5 1f             	xor    $0x1f,%ebp
  8031fe:	0f 84 ac 00 00 00    	je     8032b0 <__umoddi3+0x108>
  803204:	bf 20 00 00 00       	mov    $0x20,%edi
  803209:	29 ef                	sub    %ebp,%edi
  80320b:	89 fe                	mov    %edi,%esi
  80320d:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  803211:	89 e9                	mov    %ebp,%ecx
  803213:	d3 e0                	shl    %cl,%eax
  803215:	89 d7                	mov    %edx,%edi
  803217:	89 f1                	mov    %esi,%ecx
  803219:	d3 ef                	shr    %cl,%edi
  80321b:	09 c7                	or     %eax,%edi
  80321d:	89 e9                	mov    %ebp,%ecx
  80321f:	d3 e2                	shl    %cl,%edx
  803221:	89 14 24             	mov    %edx,(%esp)
  803224:	89 d8                	mov    %ebx,%eax
  803226:	d3 e0                	shl    %cl,%eax
  803228:	89 c2                	mov    %eax,%edx
  80322a:	8b 44 24 08          	mov    0x8(%esp),%eax
  80322e:	d3 e0                	shl    %cl,%eax
  803230:	89 44 24 04          	mov    %eax,0x4(%esp)
  803234:	8b 44 24 08          	mov    0x8(%esp),%eax
  803238:	89 f1                	mov    %esi,%ecx
  80323a:	d3 e8                	shr    %cl,%eax
  80323c:	09 d0                	or     %edx,%eax
  80323e:	d3 eb                	shr    %cl,%ebx
  803240:	89 da                	mov    %ebx,%edx
  803242:	f7 f7                	div    %edi
  803244:	89 d3                	mov    %edx,%ebx
  803246:	f7 24 24             	mull   (%esp)
  803249:	89 c6                	mov    %eax,%esi
  80324b:	89 d1                	mov    %edx,%ecx
  80324d:	39 d3                	cmp    %edx,%ebx
  80324f:	0f 82 87 00 00 00    	jb     8032dc <__umoddi3+0x134>
  803255:	0f 84 91 00 00 00    	je     8032ec <__umoddi3+0x144>
  80325b:	8b 54 24 04          	mov    0x4(%esp),%edx
  80325f:	29 f2                	sub    %esi,%edx
  803261:	19 cb                	sbb    %ecx,%ebx
  803263:	89 d8                	mov    %ebx,%eax
  803265:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  803269:	d3 e0                	shl    %cl,%eax
  80326b:	89 e9                	mov    %ebp,%ecx
  80326d:	d3 ea                	shr    %cl,%edx
  80326f:	09 d0                	or     %edx,%eax
  803271:	89 e9                	mov    %ebp,%ecx
  803273:	d3 eb                	shr    %cl,%ebx
  803275:	89 da                	mov    %ebx,%edx
  803277:	83 c4 1c             	add    $0x1c,%esp
  80327a:	5b                   	pop    %ebx
  80327b:	5e                   	pop    %esi
  80327c:	5f                   	pop    %edi
  80327d:	5d                   	pop    %ebp
  80327e:	c3                   	ret    
  80327f:	90                   	nop
  803280:	89 fd                	mov    %edi,%ebp
  803282:	85 ff                	test   %edi,%edi
  803284:	75 0b                	jne    803291 <__umoddi3+0xe9>
  803286:	b8 01 00 00 00       	mov    $0x1,%eax
  80328b:	31 d2                	xor    %edx,%edx
  80328d:	f7 f7                	div    %edi
  80328f:	89 c5                	mov    %eax,%ebp
  803291:	89 f0                	mov    %esi,%eax
  803293:	31 d2                	xor    %edx,%edx
  803295:	f7 f5                	div    %ebp
  803297:	89 c8                	mov    %ecx,%eax
  803299:	f7 f5                	div    %ebp
  80329b:	89 d0                	mov    %edx,%eax
  80329d:	e9 44 ff ff ff       	jmp    8031e6 <__umoddi3+0x3e>
  8032a2:	66 90                	xchg   %ax,%ax
  8032a4:	89 c8                	mov    %ecx,%eax
  8032a6:	89 f2                	mov    %esi,%edx
  8032a8:	83 c4 1c             	add    $0x1c,%esp
  8032ab:	5b                   	pop    %ebx
  8032ac:	5e                   	pop    %esi
  8032ad:	5f                   	pop    %edi
  8032ae:	5d                   	pop    %ebp
  8032af:	c3                   	ret    
  8032b0:	3b 04 24             	cmp    (%esp),%eax
  8032b3:	72 06                	jb     8032bb <__umoddi3+0x113>
  8032b5:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  8032b9:	77 0f                	ja     8032ca <__umoddi3+0x122>
  8032bb:	89 f2                	mov    %esi,%edx
  8032bd:	29 f9                	sub    %edi,%ecx
  8032bf:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  8032c3:	89 14 24             	mov    %edx,(%esp)
  8032c6:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8032ca:	8b 44 24 04          	mov    0x4(%esp),%eax
  8032ce:	8b 14 24             	mov    (%esp),%edx
  8032d1:	83 c4 1c             	add    $0x1c,%esp
  8032d4:	5b                   	pop    %ebx
  8032d5:	5e                   	pop    %esi
  8032d6:	5f                   	pop    %edi
  8032d7:	5d                   	pop    %ebp
  8032d8:	c3                   	ret    
  8032d9:	8d 76 00             	lea    0x0(%esi),%esi
  8032dc:	2b 04 24             	sub    (%esp),%eax
  8032df:	19 fa                	sbb    %edi,%edx
  8032e1:	89 d1                	mov    %edx,%ecx
  8032e3:	89 c6                	mov    %eax,%esi
  8032e5:	e9 71 ff ff ff       	jmp    80325b <__umoddi3+0xb3>
  8032ea:	66 90                	xchg   %ax,%ax
  8032ec:	39 44 24 04          	cmp    %eax,0x4(%esp)
  8032f0:	72 ea                	jb     8032dc <__umoddi3+0x134>
  8032f2:	89 d9                	mov    %ebx,%ecx
  8032f4:	e9 62 ff ff ff       	jmp    80325b <__umoddi3+0xb3>
