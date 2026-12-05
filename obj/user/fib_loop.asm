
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
  800052:	68 c0 32 80 00       	push   $0x8032c0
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
  8000ab:	e8 64 19 00 00       	call   801a14 <free>
  8000b0:	83 c4 10             	add    $0x10,%esp

	atomic_cprintf("Fibonacci #%d = %lld\n",index, res);
  8000b3:	ff 75 ec             	pushl  -0x14(%ebp)
  8000b6:	ff 75 e8             	pushl  -0x18(%ebp)
  8000b9:	ff 75 f4             	pushl  -0xc(%ebp)
  8000bc:	68 de 32 80 00       	push   $0x8032de
  8000c1:	e8 80 04 00 00       	call   800546 <atomic_cprintf>
  8000c6:	83 c4 10             	add    $0x10,%esp
	//To indicate that it's completed successfully
		inctst();
  8000c9:	e8 bb 20 00 00       	call   802189 <inctst>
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
  800183:	e8 f9 1e 00 00       	call   802081 <sys_getenvindex>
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
  8001f4:	bb 6f 34 80 00       	mov    $0x80346f,%ebx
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
  80022c:	e8 50 20 00 00       	call   802281 <sys_utilities>
  800231:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800234:	e8 d0 1b 00 00       	call   801e09 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800239:	83 ec 0c             	sub    $0xc,%esp
  80023c:	68 0c 33 80 00       	push   $0x80330c
  800241:	e8 8e 02 00 00       	call   8004d4 <cprintf>
  800246:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800249:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80024c:	85 c0                	test   %eax,%eax
  80024e:	74 58                	je     8002a8 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800250:	e8 4a 20 00 00       	call   80229f <sys_get_optimal_num_faults>
  800255:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800258:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80025e:	bb d3 34 80 00       	mov    $0x8034d3,%ebx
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
  80028b:	e8 f1 1f 00 00       	call   802281 <sys_utilities>
  800290:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800293:	83 ec 08             	sub    $0x8,%esp
  800296:	ff 75 dc             	pushl  -0x24(%ebp)
  800299:	68 34 33 80 00       	push   $0x803334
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
  8002c3:	68 58 33 80 00       	push   $0x803358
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
  8002f4:	68 84 33 80 00       	push   $0x803384
  8002f9:	e8 d6 01 00 00       	call   8004d4 <cprintf>
  8002fe:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800301:	a1 20 40 80 00       	mov    0x804020,%eax
  800306:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  80030c:	83 ec 08             	sub    $0x8,%esp
  80030f:	50                   	push   %eax
  800310:	68 e1 33 80 00       	push   $0x8033e1
  800315:	e8 ba 01 00 00       	call   8004d4 <cprintf>
  80031a:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  80031d:	83 ec 0c             	sub    $0xc,%esp
  800320:	68 fa 33 80 00       	push   $0x8033fa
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
  80034f:	68 16 34 80 00       	push   $0x803416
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
  800368:	68 25 34 80 00       	push   $0x803425
  80036d:	e8 62 01 00 00       	call   8004d4 <cprintf>
  800372:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800375:	a1 20 40 80 00       	mov    0x804020,%eax
  80037a:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  800380:	83 ec 08             	sub    $0x8,%esp
  800383:	50                   	push   %eax
  800384:	68 2c 34 80 00       	push   $0x80342c
  800389:	e8 46 01 00 00       	call   8004d4 <cprintf>
  80038e:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800391:	a1 20 40 80 00       	mov    0x804020,%eax
  800396:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  80039c:	83 ec 08             	sub    $0x8,%esp
  80039f:	50                   	push   %eax
  8003a0:	68 4c 34 80 00       	push   $0x80344c
  8003a5:	e8 2a 01 00 00       	call   8004d4 <cprintf>
  8003aa:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8003ad:	83 ec 0c             	sub    $0xc,%esp
  8003b0:	68 0c 33 80 00       	push   $0x80330c
  8003b5:	e8 1a 01 00 00       	call   8004d4 <cprintf>
  8003ba:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8003bd:	e8 61 1a 00 00       	call   801e23 <sys_unlock_cons>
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
  8003db:	e8 6d 1c 00 00       	call   80204d <sys_destroy_env>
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
  8003ec:	e8 c2 1c 00 00       	call   8020b3 <sys_exit_env>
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
  80043f:	e8 81 19 00 00       	call   801dc5 <sys_cputs>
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
  8004bd:	e8 03 19 00 00       	call   801dc5 <sys_cputs>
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
  80054c:	e8 b8 18 00 00       	call   801e09 <sys_lock_cons>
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
  80056c:	e8 b2 18 00 00       	call   801e23 <sys_unlock_cons>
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
  8005b6:	e8 8d 2a 00 00       	call   803048 <__udivdi3>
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
  800606:	e8 4d 2b 00 00       	call   803158 <__umoddi3>
  80060b:	83 c4 10             	add    $0x10,%esp
  80060e:	05 54 37 80 00       	add    $0x803754,%eax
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
  800761:	8b 04 85 78 37 80 00 	mov    0x803778(,%eax,4),%eax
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
  800842:	8b 34 9d c0 35 80 00 	mov    0x8035c0(,%ebx,4),%esi
  800849:	85 f6                	test   %esi,%esi
  80084b:	75 19                	jne    800866 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  80084d:	53                   	push   %ebx
  80084e:	68 65 37 80 00       	push   $0x803765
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
  800867:	68 6e 37 80 00       	push   $0x80376e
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
  800894:	be 71 37 80 00       	mov    $0x803771,%esi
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
  800bbf:	68 e8 38 80 00       	push   $0x8038e8
  800bc4:	e8 0b f9 ff ff       	call   8004d4 <cprintf>
  800bc9:	83 c4 10             	add    $0x10,%esp

	i = 0;
  800bcc:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	echoing = iscons(0);
  800bd3:	83 ec 0c             	sub    $0xc,%esp
  800bd6:	6a 00                	push   $0x0
  800bd8:	e8 71 22 00 00       	call   802e4e <iscons>
  800bdd:	83 c4 10             	add    $0x10,%esp
  800be0:	89 45 f0             	mov    %eax,-0x10(%ebp)
	while (1) {
		c = getchar();
  800be3:	e8 4d 22 00 00       	call   802e35 <getchar>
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
  800c01:	68 eb 38 80 00       	push   $0x8038eb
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
  800c2e:	e8 e3 21 00 00       	call   802e16 <cputchar>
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
  800c65:	e8 ac 21 00 00       	call   802e16 <cputchar>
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
  800c8e:	e8 83 21 00 00       	call   802e16 <cputchar>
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
  800cb2:	e8 52 11 00 00       	call   801e09 <sys_lock_cons>
	{
		int i, c, echoing;

		if (prompt != NULL)
  800cb7:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800cbb:	74 13                	je     800cd0 <atomic_readline+0x24>
			cprintf("%s", prompt);
  800cbd:	83 ec 08             	sub    $0x8,%esp
  800cc0:	ff 75 08             	pushl  0x8(%ebp)
  800cc3:	68 e8 38 80 00       	push   $0x8038e8
  800cc8:	e8 07 f8 ff ff       	call   8004d4 <cprintf>
  800ccd:	83 c4 10             	add    $0x10,%esp

		i = 0;
  800cd0:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
		echoing = iscons(0);
  800cd7:	83 ec 0c             	sub    $0xc,%esp
  800cda:	6a 00                	push   $0x0
  800cdc:	e8 6d 21 00 00       	call   802e4e <iscons>
  800ce1:	83 c4 10             	add    $0x10,%esp
  800ce4:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (1) {
			c = getchar();
  800ce7:	e8 49 21 00 00       	call   802e35 <getchar>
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
  800d05:	68 eb 38 80 00       	push   $0x8038eb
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
  800d32:	e8 df 20 00 00       	call   802e16 <cputchar>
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
  800d69:	e8 a8 20 00 00       	call   802e16 <cputchar>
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
  800d92:	e8 7f 20 00 00       	call   802e16 <cputchar>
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
  800dad:	e8 71 10 00 00       	call   801e23 <sys_unlock_cons>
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
  8015d0:	e8 38 0d 00 00       	call   80230d <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  8015d5:	e8 e2 0b 00 00       	call   8021bc <sys_get_uheap_strategy>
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
  8017c3:	e8 4c 02 00 00       	call   801a14 <free>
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
  8017e4:	e9 29 02 00 00       	jmp    801a12 <malloc+0x244>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  8017e9:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  8017f0:	77 13                	ja     801805 <malloc+0x37>
  8017f2:	83 ec 0c             	sub    $0xc,%esp
  8017f5:	ff 75 08             	pushl  0x8(%ebp)
  8017f8:	e8 ca 0b 00 00       	call   8023c7 <alloc_block>
  8017fd:	83 c4 10             	add    $0x10,%esp
  801800:	e9 0d 02 00 00       	jmp    801a12 <malloc+0x244>
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  801805:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  80180c:	76 0a                	jbe    801818 <malloc+0x4a>
  80180e:	b8 00 00 00 00       	mov    $0x0,%eax
  801813:	e9 fa 01 00 00       	jmp    801a12 <malloc+0x244>
	size = ROUNDUP(size, PAGE_SIZE);
  801818:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  80181f:	8b 55 08             	mov    0x8(%ebp),%edx
  801822:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801825:	01 d0                	add    %edx,%eax
  801827:	48                   	dec    %eax
  801828:	89 45 e8             	mov    %eax,-0x18(%ebp)
  80182b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80182e:	ba 00 00 00 00       	mov    $0x0,%edx
  801833:	f7 75 ec             	divl   -0x14(%ebp)
  801836:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801839:	29 d0                	sub    %edx,%eax
  80183b:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 cur, mx = UMAXXING;
  80183e:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801845:	a1 08 40 80 00       	mov    0x804008,%eax
  80184a:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80184d:	eb 4b                	jmp    80189a <malloc+0xcc>
	{
		if(usz[cur] == size){
  80184f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801852:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801859:	3b 45 08             	cmp    0x8(%ebp),%eax
  80185c:	75 08                	jne    801866 <malloc+0x98>
			mx = cur;
  80185e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801861:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  801864:	eb 3d                	jmp    8018a3 <malloc+0xd5>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  801866:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  80186d:	74 18                	je     801887 <malloc+0xb9>
  80186f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801872:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  801879:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80187c:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801883:	39 c2                	cmp    %eax,%edx
  801885:	73 06                	jae    80188d <malloc+0xbf>
  801887:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80188a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	size = ROUNDUP(size, PAGE_SIZE);
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  80188d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801890:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801897:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80189a:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  8018a1:	75 ac                	jne    80184f <malloc+0x81>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  8018a3:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  8018aa:	0f 84 a3 00 00 00    	je     801953 <malloc+0x185>
  8018b0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018b3:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8018ba:	3b 45 08             	cmp    0x8(%ebp),%eax
  8018bd:	0f 86 90 00 00 00    	jbe    801953 <malloc+0x185>
		uint32 ret = ugetaddr(mx);
  8018c3:	83 ec 0c             	sub    $0xc,%esp
  8018c6:	ff 75 f0             	pushl  -0x10(%ebp)
  8018c9:	e8 51 fd ff ff       	call   80161f <ugetaddr>
  8018ce:	83 c4 10             	add    $0x10,%esp
  8018d1:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  8018d4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018d7:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8018de:	2b 45 08             	sub    0x8(%ebp),%eax
  8018e1:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  8018e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8018e7:	c1 e8 0c             	shr    $0xc,%eax
  8018ea:	89 c2                	mov    %eax,%edx
  8018ec:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018ef:	01 d0                	add    %edx,%eax
  8018f1:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  8018f4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018f7:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  8018fe:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  801901:	83 ec 0c             	sub    $0xc,%esp
  801904:	ff 75 f0             	pushl  -0x10(%ebp)
  801907:	e8 23 fd ff ff       	call   80162f <uremgap>
  80190c:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  80190f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801912:	8b 55 08             	mov    0x8(%ebp),%edx
  801915:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		usz[newadd] = newsz;
  80191c:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80191f:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801922:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		uaddgap(prv, newadd);
  801929:	83 ec 08             	sub    $0x8,%esp
  80192c:	ff 75 dc             	pushl  -0x24(%ebp)
  80192f:	ff 75 d8             	pushl  -0x28(%ebp)
  801932:	e8 94 fd ff ff       	call   8016cb <uaddgap>
  801937:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  80193a:	83 ec 08             	sub    $0x8,%esp
  80193d:	ff 75 08             	pushl  0x8(%ebp)
  801940:	ff 75 e4             	pushl  -0x1c(%ebp)
  801943:	e8 a9 09 00 00       	call   8022f1 <sys_allocate_user_mem>
  801948:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  80194b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80194e:	e9 bf 00 00 00       	jmp    801a12 <malloc+0x244>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  801953:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  80195a:	74 51                	je     8019ad <malloc+0x1df>
  80195c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80195f:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801966:	3b 45 08             	cmp    0x8(%ebp),%eax
  801969:	75 42                	jne    8019ad <malloc+0x1df>
		uint32 ret = ugetaddr(mx);
  80196b:	83 ec 0c             	sub    $0xc,%esp
  80196e:	ff 75 f0             	pushl  -0x10(%ebp)
  801971:	e8 a9 fc ff ff       	call   80161f <ugetaddr>
  801976:	83 c4 10             	add    $0x10,%esp
  801979:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  80197c:	83 ec 0c             	sub    $0xc,%esp
  80197f:	ff 75 f0             	pushl  -0x10(%ebp)
  801982:	e8 a8 fc ff ff       	call   80162f <uremgap>
  801987:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  80198a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80198d:	8b 55 08             	mov    0x8(%ebp),%edx
  801990:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		sys_allocate_user_mem(ret, size);
  801997:	83 ec 08             	sub    $0x8,%esp
  80199a:	ff 75 08             	pushl  0x8(%ebp)
  80199d:	ff 75 d4             	pushl  -0x2c(%ebp)
  8019a0:	e8 4c 09 00 00       	call   8022f1 <sys_allocate_user_mem>
  8019a5:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8019a8:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8019ab:	eb 65                	jmp    801a12 <malloc+0x244>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  8019ad:	a1 4c 40 80 00       	mov    0x80404c,%eax
  8019b2:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  8019b7:	29 c2                	sub    %eax,%edx
  8019b9:	89 d0                	mov    %edx,%eax
  8019bb:	3b 45 08             	cmp    0x8(%ebp),%eax
  8019be:	73 07                	jae    8019c7 <malloc+0x1f9>
  8019c0:	b8 00 00 00 00       	mov    $0x0,%eax
  8019c5:	eb 4b                	jmp    801a12 <malloc+0x244>
		uint32 ret = uheapPageAllocBreak;
  8019c7:	a1 4c 40 80 00       	mov    0x80404c,%eax
  8019cc:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  8019cf:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8019d2:	83 ec 0c             	sub    $0xc,%esp
  8019d5:	50                   	push   %eax
  8019d6:	e8 25 fc ff ff       	call   801600 <ugetindex>
  8019db:	83 c4 10             	add    $0x10,%esp
  8019de:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  8019e1:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8019e4:	8b 55 08             	mov    0x8(%ebp),%edx
  8019e7:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		uheapPageAllocBreak += size;
  8019ee:	8b 15 4c 40 80 00    	mov    0x80404c,%edx
  8019f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8019f7:	01 d0                	add    %edx,%eax
  8019f9:	a3 4c 40 80 00       	mov    %eax,0x80404c
		sys_allocate_user_mem(ret, size);
  8019fe:	83 ec 08             	sub    $0x8,%esp
  801a01:	ff 75 08             	pushl  0x8(%ebp)
  801a04:	ff 75 d0             	pushl  -0x30(%ebp)
  801a07:	e8 e5 08 00 00       	call   8022f1 <sys_allocate_user_mem>
  801a0c:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801a0f:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  801a12:	c9                   	leave  
  801a13:	c3                   	ret    

00801a14 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  801a14:	55                   	push   %ebp
  801a15:	89 e5                	mov    %esp,%ebp
  801a17:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  801a1a:	8b 45 08             	mov    0x8(%ebp),%eax
  801a1d:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801a20:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801a23:	85 c0                	test   %eax,%eax
  801a25:	0f 89 fd 01 00 00    	jns    801c28 <free+0x214>
  801a2b:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801a30:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  801a33:	0f 83 ef 01 00 00    	jae    801c28 <free+0x214>
  801a39:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801a3d:	0f 84 e5 01 00 00    	je     801c28 <free+0x214>
	uint32 index = ugetindex((void*)va);
  801a43:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801a46:	50                   	push   %eax
  801a47:	e8 b4 fb ff ff       	call   801600 <ugetindex>
  801a4c:	83 c4 04             	add    $0x4,%esp
  801a4f:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  801a52:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a55:	8b 04 85 a0 41 98 00 	mov    0x9841a0(,%eax,4),%eax
  801a5c:	85 c0                	test   %eax,%eax
  801a5e:	74 13                	je     801a73 <free+0x5f>
		free_block(virtual_address);
  801a60:	83 ec 0c             	sub    $0xc,%esp
  801a63:	ff 75 08             	pushl  0x8(%ebp)
  801a66:	e8 12 0e 00 00       	call   80287d <free_block>
  801a6b:	83 c4 10             	add    $0x10,%esp
		return;
  801a6e:	e9 b9 01 00 00       	jmp    801c2c <free+0x218>
	}
	uint32 size = usz[index];
  801a73:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a76:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801a7d:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  801a80:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a83:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  801a86:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801a8d:	a1 08 40 80 00       	mov    0x804008,%eax
  801a92:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801a95:	eb 1b                	jmp    801ab2 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  801a97:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a9a:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801a9d:	73 1e                	jae    801abd <free+0xa9>
  801a9f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801aa2:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801aa5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801aa8:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801aaf:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801ab2:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801ab9:	75 dc                	jne    801a97 <free+0x83>
  801abb:	eb 01                	jmp    801abe <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  801abd:	90                   	nop
	}
	uaddgap(insertidx, cur);
  801abe:	83 ec 08             	sub    $0x8,%esp
  801ac1:	ff 75 e0             	pushl  -0x20(%ebp)
  801ac4:	ff 75 f0             	pushl  -0x10(%ebp)
  801ac7:	e8 ff fb ff ff       	call   8016cb <uaddgap>
  801acc:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  801acf:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ad2:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801ad9:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  801adc:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801adf:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801ae6:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  801ae9:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  801af0:	74 55                	je     801b47 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  801af2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801af5:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801afc:	c1 e8 0c             	shr    $0xc,%eax
  801aff:	89 c2                	mov    %eax,%edx
  801b01:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b04:	01 d0                	add    %edx,%eax
  801b06:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801b09:	75 3c                	jne    801b47 <free+0x133>
			usz[cur] += usz[nxt];
  801b0b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b0e:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  801b15:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801b18:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801b1f:	01 c2                	add    %eax,%edx
  801b21:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b24:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
			usz[nxt] = 0;
  801b2b:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801b2e:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801b35:	00 00 00 00 
			uremgap(nxt);
  801b39:	83 ec 0c             	sub    $0xc,%esp
  801b3c:	ff 75 dc             	pushl  -0x24(%ebp)
  801b3f:	e8 eb fa ff ff       	call   80162f <uremgap>
  801b44:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  801b47:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  801b4e:	74 5b                	je     801bab <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  801b50:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b53:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801b5a:	c1 e8 0c             	shr    $0xc,%eax
  801b5d:	89 c2                	mov    %eax,%edx
  801b5f:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b62:	01 d0                	add    %edx,%eax
  801b64:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801b67:	75 42                	jne    801bab <free+0x197>
			usz[prv] += usz[cur];
  801b69:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b6c:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  801b73:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b76:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801b7d:	01 c2                	add    %eax,%edx
  801b7f:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b82:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
			usz[cur] = 0;
  801b89:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b8c:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801b93:	00 00 00 00 
			uremgap(cur);
  801b97:	83 ec 0c             	sub    $0xc,%esp
  801b9a:	ff 75 e0             	pushl  -0x20(%ebp)
  801b9d:	e8 8d fa ff ff       	call   80162f <uremgap>
  801ba2:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  801ba5:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801ba8:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  801bab:	83 ec 08             	sub    $0x8,%esp
  801bae:	ff 75 e4             	pushl  -0x1c(%ebp)
  801bb1:	ff 75 ec             	pushl  -0x14(%ebp)
  801bb4:	e8 1c 07 00 00       	call   8022d5 <sys_free_user_mem>
  801bb9:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  801bbc:	eb 5c                	jmp    801c1a <free+0x206>
		uint32 tmp = ULastGap;
  801bbe:	a1 0c 40 80 00       	mov    0x80400c,%eax
  801bc3:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  801bc6:	83 ec 0c             	sub    $0xc,%esp
  801bc9:	ff 75 d4             	pushl  -0x2c(%ebp)
  801bcc:	e8 4e fa ff ff       	call   80161f <ugetaddr>
  801bd1:	83 c4 10             	add    $0x10,%esp
  801bd4:	89 c2                	mov    %eax,%edx
  801bd6:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801bd9:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801be0:	01 c2                	add    %eax,%edx
  801be2:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801be7:	39 c2                	cmp    %eax,%edx
  801be9:	75 40                	jne    801c2b <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  801beb:	83 ec 0c             	sub    $0xc,%esp
  801bee:	ff 75 d4             	pushl  -0x2c(%ebp)
  801bf1:	e8 29 fa ff ff       	call   80161f <ugetaddr>
  801bf6:	83 c4 10             	add    $0x10,%esp
  801bf9:	a3 4c 40 80 00       	mov    %eax,0x80404c
		uremgap(tmp);
  801bfe:	83 ec 0c             	sub    $0xc,%esp
  801c01:	ff 75 d4             	pushl  -0x2c(%ebp)
  801c04:	e8 26 fa ff ff       	call   80162f <uremgap>
  801c09:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  801c0c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801c0f:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801c16:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  801c1a:	a1 0c 40 80 00       	mov    0x80400c,%eax
  801c1f:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801c24:	75 98                	jne    801bbe <free+0x1aa>
  801c26:	eb 04                	jmp    801c2c <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801c28:	90                   	nop
  801c29:	eb 01                	jmp    801c2c <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  801c2b:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  801c2c:	c9                   	leave  
  801c2d:	c3                   	ret    

00801c2e <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  801c2e:	55                   	push   %ebp
  801c2f:	89 e5                	mov    %esp,%ebp
  801c31:	83 ec 38             	sub    $0x38,%esp
  801c34:	8b 45 10             	mov    0x10(%ebp),%eax
  801c37:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801c3a:	e8 82 f9 ff ff       	call   8015c1 <uheap_init>
	if (size == 0) return NULL ;
  801c3f:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801c43:	75 0a                	jne    801c4f <smalloc+0x21>
  801c45:	b8 00 00 00 00       	mov    $0x0,%eax
  801c4a:	e9 87 00 00 00       	jmp    801cd6 <smalloc+0xa8>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  801c4f:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  801c56:	8b 55 0c             	mov    0xc(%ebp),%edx
  801c59:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c5c:	01 d0                	add    %edx,%eax
  801c5e:	48                   	dec    %eax
  801c5f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801c62:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c65:	ba 00 00 00 00       	mov    $0x0,%edx
  801c6a:	f7 75 f4             	divl   -0xc(%ebp)
  801c6d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c70:	29 d0                	sub    %edx,%eax
  801c72:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  801c75:	83 ec 0c             	sub    $0xc,%esp
  801c78:	ff 75 ec             	pushl  -0x14(%ebp)
  801c7b:	e8 4e fb ff ff       	call   8017ce <malloc>
  801c80:	83 c4 10             	add    $0x10,%esp
  801c83:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  801c86:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801c8a:	75 07                	jne    801c93 <smalloc+0x65>
  801c8c:	b8 00 00 00 00       	mov    $0x0,%eax
  801c91:	eb 43                	jmp    801cd6 <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  801c93:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  801c97:	ff 75 e8             	pushl  -0x18(%ebp)
  801c9a:	50                   	push   %eax
  801c9b:	ff 75 0c             	pushl  0xc(%ebp)
  801c9e:	ff 75 08             	pushl  0x8(%ebp)
  801ca1:	e8 eb 02 00 00       	call   801f91 <sys_create_shared_object>
  801ca6:	83 c4 10             	add    $0x10,%esp
  801ca9:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  801cac:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  801cb0:	74 0c                	je     801cbe <smalloc+0x90>
  801cb2:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  801cb6:	74 06                	je     801cbe <smalloc+0x90>
  801cb8:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  801cbc:	75 15                	jne    801cd3 <smalloc+0xa5>
		free(va);
  801cbe:	83 ec 0c             	sub    $0xc,%esp
  801cc1:	ff 75 e8             	pushl  -0x18(%ebp)
  801cc4:	e8 4b fd ff ff       	call   801a14 <free>
  801cc9:	83 c4 10             	add    $0x10,%esp
		return NULL;
  801ccc:	b8 00 00 00 00       	mov    $0x0,%eax
  801cd1:	eb 03                	jmp    801cd6 <smalloc+0xa8>
	}
	return va;
  801cd3:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  801cd6:	c9                   	leave  
  801cd7:	c3                   	ret    

00801cd8 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  801cd8:	55                   	push   %ebp
  801cd9:	89 e5                	mov    %esp,%ebp
  801cdb:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801cde:	e8 de f8 ff ff       	call   8015c1 <uheap_init>
	//==============================================================
	int size = 0;
  801ce3:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  801cea:	8b 45 08             	mov    0x8(%ebp),%eax
  801ced:	83 ec 04             	sub    $0x4,%esp
  801cf0:	8d 55 e0             	lea    -0x20(%ebp),%edx
  801cf3:	52                   	push   %edx
  801cf4:	ff 75 0c             	pushl  0xc(%ebp)
  801cf7:	50                   	push   %eax
  801cf8:	e8 be 02 00 00       	call   801fbb <sys_get_share_info>
  801cfd:	83 c4 10             	add    $0x10,%esp
  801d00:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  801d03:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  801d07:	75 07                	jne    801d10 <sget+0x38>
  801d09:	b8 00 00 00 00       	mov    $0x0,%eax
  801d0e:	eb 6b                	jmp    801d7b <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  801d10:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  801d17:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801d1a:	89 c2                	mov    %eax,%edx
  801d1c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d1f:	01 d0                	add    %edx,%eax
  801d21:	48                   	dec    %eax
  801d22:	89 45 ec             	mov    %eax,-0x14(%ebp)
  801d25:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801d28:	ba 00 00 00 00       	mov    $0x0,%edx
  801d2d:	f7 75 f0             	divl   -0x10(%ebp)
  801d30:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801d33:	29 d0                	sub    %edx,%eax
  801d35:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  801d38:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801d3b:	83 ec 0c             	sub    $0xc,%esp
  801d3e:	50                   	push   %eax
  801d3f:	e8 8a fa ff ff       	call   8017ce <malloc>
  801d44:	83 c4 10             	add    $0x10,%esp
  801d47:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  801d4a:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801d4e:	75 07                	jne    801d57 <sget+0x7f>
  801d50:	b8 00 00 00 00       	mov    $0x0,%eax
  801d55:	eb 24                	jmp    801d7b <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  801d57:	83 ec 08             	sub    $0x8,%esp
  801d5a:	ff 75 e8             	pushl  -0x18(%ebp)
  801d5d:	ff 75 f4             	pushl  -0xc(%ebp)
  801d60:	e8 74 02 00 00       	call   801fd9 <sys_get_shared_object>
  801d65:	83 c4 10             	add    $0x10,%esp
  801d68:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  801d6b:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801d6f:	75 05                	jne    801d76 <sget+0x9e>
  801d71:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d74:	eb 05                	jmp    801d7b <sget+0xa3>
	else return NULL;
  801d76:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801d7b:	c9                   	leave  
  801d7c:	c3                   	ret    

00801d7d <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  801d7d:	55                   	push   %ebp
  801d7e:	89 e5                	mov    %esp,%ebp
  801d80:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  801d83:	83 ec 04             	sub    $0x4,%esp
  801d86:	68 fc 38 80 00       	push   $0x8038fc
  801d8b:	68 0f 01 00 00       	push   $0x10f
  801d90:	68 20 39 80 00       	push   $0x803920
  801d95:	e8 be 10 00 00       	call   802e58 <_panic>

00801d9a <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801d9a:	55                   	push   %ebp
  801d9b:	89 e5                	mov    %esp,%ebp
  801d9d:	57                   	push   %edi
  801d9e:	56                   	push   %esi
  801d9f:	53                   	push   %ebx
  801da0:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801da3:	8b 45 08             	mov    0x8(%ebp),%eax
  801da6:	8b 55 0c             	mov    0xc(%ebp),%edx
  801da9:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801dac:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801daf:	8b 7d 18             	mov    0x18(%ebp),%edi
  801db2:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801db5:	cd 30                	int    $0x30
  801db7:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801dba:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801dbd:	83 c4 10             	add    $0x10,%esp
  801dc0:	5b                   	pop    %ebx
  801dc1:	5e                   	pop    %esi
  801dc2:	5f                   	pop    %edi
  801dc3:	5d                   	pop    %ebp
  801dc4:	c3                   	ret    

00801dc5 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801dc5:	55                   	push   %ebp
  801dc6:	89 e5                	mov    %esp,%ebp
  801dc8:	83 ec 04             	sub    $0x4,%esp
  801dcb:	8b 45 10             	mov    0x10(%ebp),%eax
  801dce:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801dd1:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801dd4:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801dd8:	8b 45 08             	mov    0x8(%ebp),%eax
  801ddb:	6a 00                	push   $0x0
  801ddd:	51                   	push   %ecx
  801dde:	52                   	push   %edx
  801ddf:	ff 75 0c             	pushl  0xc(%ebp)
  801de2:	50                   	push   %eax
  801de3:	6a 00                	push   $0x0
  801de5:	e8 b0 ff ff ff       	call   801d9a <syscall>
  801dea:	83 c4 18             	add    $0x18,%esp
}
  801ded:	90                   	nop
  801dee:	c9                   	leave  
  801def:	c3                   	ret    

00801df0 <sys_cgetc>:

int
sys_cgetc(void)
{
  801df0:	55                   	push   %ebp
  801df1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801df3:	6a 00                	push   $0x0
  801df5:	6a 00                	push   $0x0
  801df7:	6a 00                	push   $0x0
  801df9:	6a 00                	push   $0x0
  801dfb:	6a 00                	push   $0x0
  801dfd:	6a 02                	push   $0x2
  801dff:	e8 96 ff ff ff       	call   801d9a <syscall>
  801e04:	83 c4 18             	add    $0x18,%esp
}
  801e07:	c9                   	leave  
  801e08:	c3                   	ret    

00801e09 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801e09:	55                   	push   %ebp
  801e0a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801e0c:	6a 00                	push   $0x0
  801e0e:	6a 00                	push   $0x0
  801e10:	6a 00                	push   $0x0
  801e12:	6a 00                	push   $0x0
  801e14:	6a 00                	push   $0x0
  801e16:	6a 03                	push   $0x3
  801e18:	e8 7d ff ff ff       	call   801d9a <syscall>
  801e1d:	83 c4 18             	add    $0x18,%esp
}
  801e20:	90                   	nop
  801e21:	c9                   	leave  
  801e22:	c3                   	ret    

00801e23 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801e23:	55                   	push   %ebp
  801e24:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801e26:	6a 00                	push   $0x0
  801e28:	6a 00                	push   $0x0
  801e2a:	6a 00                	push   $0x0
  801e2c:	6a 00                	push   $0x0
  801e2e:	6a 00                	push   $0x0
  801e30:	6a 04                	push   $0x4
  801e32:	e8 63 ff ff ff       	call   801d9a <syscall>
  801e37:	83 c4 18             	add    $0x18,%esp
}
  801e3a:	90                   	nop
  801e3b:	c9                   	leave  
  801e3c:	c3                   	ret    

00801e3d <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801e3d:	55                   	push   %ebp
  801e3e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801e40:	8b 55 0c             	mov    0xc(%ebp),%edx
  801e43:	8b 45 08             	mov    0x8(%ebp),%eax
  801e46:	6a 00                	push   $0x0
  801e48:	6a 00                	push   $0x0
  801e4a:	6a 00                	push   $0x0
  801e4c:	52                   	push   %edx
  801e4d:	50                   	push   %eax
  801e4e:	6a 08                	push   $0x8
  801e50:	e8 45 ff ff ff       	call   801d9a <syscall>
  801e55:	83 c4 18             	add    $0x18,%esp
}
  801e58:	c9                   	leave  
  801e59:	c3                   	ret    

00801e5a <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801e5a:	55                   	push   %ebp
  801e5b:	89 e5                	mov    %esp,%ebp
  801e5d:	56                   	push   %esi
  801e5e:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801e5f:	8b 75 18             	mov    0x18(%ebp),%esi
  801e62:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801e65:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801e68:	8b 55 0c             	mov    0xc(%ebp),%edx
  801e6b:	8b 45 08             	mov    0x8(%ebp),%eax
  801e6e:	56                   	push   %esi
  801e6f:	53                   	push   %ebx
  801e70:	51                   	push   %ecx
  801e71:	52                   	push   %edx
  801e72:	50                   	push   %eax
  801e73:	6a 09                	push   $0x9
  801e75:	e8 20 ff ff ff       	call   801d9a <syscall>
  801e7a:	83 c4 18             	add    $0x18,%esp
}
  801e7d:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801e80:	5b                   	pop    %ebx
  801e81:	5e                   	pop    %esi
  801e82:	5d                   	pop    %ebp
  801e83:	c3                   	ret    

00801e84 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801e84:	55                   	push   %ebp
  801e85:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801e87:	6a 00                	push   $0x0
  801e89:	6a 00                	push   $0x0
  801e8b:	6a 00                	push   $0x0
  801e8d:	6a 00                	push   $0x0
  801e8f:	ff 75 08             	pushl  0x8(%ebp)
  801e92:	6a 0a                	push   $0xa
  801e94:	e8 01 ff ff ff       	call   801d9a <syscall>
  801e99:	83 c4 18             	add    $0x18,%esp
}
  801e9c:	c9                   	leave  
  801e9d:	c3                   	ret    

00801e9e <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801e9e:	55                   	push   %ebp
  801e9f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801ea1:	6a 00                	push   $0x0
  801ea3:	6a 00                	push   $0x0
  801ea5:	6a 00                	push   $0x0
  801ea7:	ff 75 0c             	pushl  0xc(%ebp)
  801eaa:	ff 75 08             	pushl  0x8(%ebp)
  801ead:	6a 0b                	push   $0xb
  801eaf:	e8 e6 fe ff ff       	call   801d9a <syscall>
  801eb4:	83 c4 18             	add    $0x18,%esp
}
  801eb7:	c9                   	leave  
  801eb8:	c3                   	ret    

00801eb9 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801eb9:	55                   	push   %ebp
  801eba:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801ebc:	6a 00                	push   $0x0
  801ebe:	6a 00                	push   $0x0
  801ec0:	6a 00                	push   $0x0
  801ec2:	6a 00                	push   $0x0
  801ec4:	6a 00                	push   $0x0
  801ec6:	6a 0c                	push   $0xc
  801ec8:	e8 cd fe ff ff       	call   801d9a <syscall>
  801ecd:	83 c4 18             	add    $0x18,%esp
}
  801ed0:	c9                   	leave  
  801ed1:	c3                   	ret    

00801ed2 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801ed2:	55                   	push   %ebp
  801ed3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801ed5:	6a 00                	push   $0x0
  801ed7:	6a 00                	push   $0x0
  801ed9:	6a 00                	push   $0x0
  801edb:	6a 00                	push   $0x0
  801edd:	6a 00                	push   $0x0
  801edf:	6a 0d                	push   $0xd
  801ee1:	e8 b4 fe ff ff       	call   801d9a <syscall>
  801ee6:	83 c4 18             	add    $0x18,%esp
}
  801ee9:	c9                   	leave  
  801eea:	c3                   	ret    

00801eeb <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801eeb:	55                   	push   %ebp
  801eec:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801eee:	6a 00                	push   $0x0
  801ef0:	6a 00                	push   $0x0
  801ef2:	6a 00                	push   $0x0
  801ef4:	6a 00                	push   $0x0
  801ef6:	6a 00                	push   $0x0
  801ef8:	6a 0e                	push   $0xe
  801efa:	e8 9b fe ff ff       	call   801d9a <syscall>
  801eff:	83 c4 18             	add    $0x18,%esp
}
  801f02:	c9                   	leave  
  801f03:	c3                   	ret    

00801f04 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801f04:	55                   	push   %ebp
  801f05:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801f07:	6a 00                	push   $0x0
  801f09:	6a 00                	push   $0x0
  801f0b:	6a 00                	push   $0x0
  801f0d:	6a 00                	push   $0x0
  801f0f:	6a 00                	push   $0x0
  801f11:	6a 0f                	push   $0xf
  801f13:	e8 82 fe ff ff       	call   801d9a <syscall>
  801f18:	83 c4 18             	add    $0x18,%esp
}
  801f1b:	c9                   	leave  
  801f1c:	c3                   	ret    

00801f1d <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801f1d:	55                   	push   %ebp
  801f1e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801f20:	6a 00                	push   $0x0
  801f22:	6a 00                	push   $0x0
  801f24:	6a 00                	push   $0x0
  801f26:	6a 00                	push   $0x0
  801f28:	ff 75 08             	pushl  0x8(%ebp)
  801f2b:	6a 10                	push   $0x10
  801f2d:	e8 68 fe ff ff       	call   801d9a <syscall>
  801f32:	83 c4 18             	add    $0x18,%esp
}
  801f35:	c9                   	leave  
  801f36:	c3                   	ret    

00801f37 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801f37:	55                   	push   %ebp
  801f38:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801f3a:	6a 00                	push   $0x0
  801f3c:	6a 00                	push   $0x0
  801f3e:	6a 00                	push   $0x0
  801f40:	6a 00                	push   $0x0
  801f42:	6a 00                	push   $0x0
  801f44:	6a 11                	push   $0x11
  801f46:	e8 4f fe ff ff       	call   801d9a <syscall>
  801f4b:	83 c4 18             	add    $0x18,%esp
}
  801f4e:	90                   	nop
  801f4f:	c9                   	leave  
  801f50:	c3                   	ret    

00801f51 <sys_cputc>:

void
sys_cputc(const char c)
{
  801f51:	55                   	push   %ebp
  801f52:	89 e5                	mov    %esp,%ebp
  801f54:	83 ec 04             	sub    $0x4,%esp
  801f57:	8b 45 08             	mov    0x8(%ebp),%eax
  801f5a:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801f5d:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801f61:	6a 00                	push   $0x0
  801f63:	6a 00                	push   $0x0
  801f65:	6a 00                	push   $0x0
  801f67:	6a 00                	push   $0x0
  801f69:	50                   	push   %eax
  801f6a:	6a 01                	push   $0x1
  801f6c:	e8 29 fe ff ff       	call   801d9a <syscall>
  801f71:	83 c4 18             	add    $0x18,%esp
}
  801f74:	90                   	nop
  801f75:	c9                   	leave  
  801f76:	c3                   	ret    

00801f77 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801f77:	55                   	push   %ebp
  801f78:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801f7a:	6a 00                	push   $0x0
  801f7c:	6a 00                	push   $0x0
  801f7e:	6a 00                	push   $0x0
  801f80:	6a 00                	push   $0x0
  801f82:	6a 00                	push   $0x0
  801f84:	6a 14                	push   $0x14
  801f86:	e8 0f fe ff ff       	call   801d9a <syscall>
  801f8b:	83 c4 18             	add    $0x18,%esp
}
  801f8e:	90                   	nop
  801f8f:	c9                   	leave  
  801f90:	c3                   	ret    

00801f91 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801f91:	55                   	push   %ebp
  801f92:	89 e5                	mov    %esp,%ebp
  801f94:	83 ec 04             	sub    $0x4,%esp
  801f97:	8b 45 10             	mov    0x10(%ebp),%eax
  801f9a:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801f9d:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801fa0:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801fa4:	8b 45 08             	mov    0x8(%ebp),%eax
  801fa7:	6a 00                	push   $0x0
  801fa9:	51                   	push   %ecx
  801faa:	52                   	push   %edx
  801fab:	ff 75 0c             	pushl  0xc(%ebp)
  801fae:	50                   	push   %eax
  801faf:	6a 15                	push   $0x15
  801fb1:	e8 e4 fd ff ff       	call   801d9a <syscall>
  801fb6:	83 c4 18             	add    $0x18,%esp
}
  801fb9:	c9                   	leave  
  801fba:	c3                   	ret    

00801fbb <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801fbb:	55                   	push   %ebp
  801fbc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801fbe:	8b 55 10             	mov    0x10(%ebp),%edx
  801fc1:	8b 45 0c             	mov    0xc(%ebp),%eax
  801fc4:	6a 00                	push   $0x0
  801fc6:	6a 00                	push   $0x0
  801fc8:	52                   	push   %edx
  801fc9:	50                   	push   %eax
  801fca:	ff 75 08             	pushl  0x8(%ebp)
  801fcd:	6a 16                	push   $0x16
  801fcf:	e8 c6 fd ff ff       	call   801d9a <syscall>
  801fd4:	83 c4 18             	add    $0x18,%esp
}
  801fd7:	c9                   	leave  
  801fd8:	c3                   	ret    

00801fd9 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801fd9:	55                   	push   %ebp
  801fda:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801fdc:	8b 55 0c             	mov    0xc(%ebp),%edx
  801fdf:	8b 45 08             	mov    0x8(%ebp),%eax
  801fe2:	6a 00                	push   $0x0
  801fe4:	6a 00                	push   $0x0
  801fe6:	6a 00                	push   $0x0
  801fe8:	52                   	push   %edx
  801fe9:	50                   	push   %eax
  801fea:	6a 17                	push   $0x17
  801fec:	e8 a9 fd ff ff       	call   801d9a <syscall>
  801ff1:	83 c4 18             	add    $0x18,%esp
}
  801ff4:	c9                   	leave  
  801ff5:	c3                   	ret    

00801ff6 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801ff6:	55                   	push   %ebp
  801ff7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801ff9:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ffc:	8b 45 08             	mov    0x8(%ebp),%eax
  801fff:	6a 00                	push   $0x0
  802001:	6a 00                	push   $0x0
  802003:	6a 00                	push   $0x0
  802005:	52                   	push   %edx
  802006:	50                   	push   %eax
  802007:	6a 18                	push   $0x18
  802009:	e8 8c fd ff ff       	call   801d9a <syscall>
  80200e:	83 c4 18             	add    $0x18,%esp
}
  802011:	c9                   	leave  
  802012:	c3                   	ret    

00802013 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  802013:	55                   	push   %ebp
  802014:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  802016:	8b 45 08             	mov    0x8(%ebp),%eax
  802019:	6a 00                	push   $0x0
  80201b:	ff 75 14             	pushl  0x14(%ebp)
  80201e:	ff 75 10             	pushl  0x10(%ebp)
  802021:	ff 75 0c             	pushl  0xc(%ebp)
  802024:	50                   	push   %eax
  802025:	6a 19                	push   $0x19
  802027:	e8 6e fd ff ff       	call   801d9a <syscall>
  80202c:	83 c4 18             	add    $0x18,%esp
}
  80202f:	c9                   	leave  
  802030:	c3                   	ret    

00802031 <sys_run_env>:

void sys_run_env(int32 envId)
{
  802031:	55                   	push   %ebp
  802032:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  802034:	8b 45 08             	mov    0x8(%ebp),%eax
  802037:	6a 00                	push   $0x0
  802039:	6a 00                	push   $0x0
  80203b:	6a 00                	push   $0x0
  80203d:	6a 00                	push   $0x0
  80203f:	50                   	push   %eax
  802040:	6a 1a                	push   $0x1a
  802042:	e8 53 fd ff ff       	call   801d9a <syscall>
  802047:	83 c4 18             	add    $0x18,%esp
}
  80204a:	90                   	nop
  80204b:	c9                   	leave  
  80204c:	c3                   	ret    

0080204d <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  80204d:	55                   	push   %ebp
  80204e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  802050:	8b 45 08             	mov    0x8(%ebp),%eax
  802053:	6a 00                	push   $0x0
  802055:	6a 00                	push   $0x0
  802057:	6a 00                	push   $0x0
  802059:	6a 00                	push   $0x0
  80205b:	50                   	push   %eax
  80205c:	6a 1b                	push   $0x1b
  80205e:	e8 37 fd ff ff       	call   801d9a <syscall>
  802063:	83 c4 18             	add    $0x18,%esp
}
  802066:	c9                   	leave  
  802067:	c3                   	ret    

00802068 <sys_getenvid>:

int32 sys_getenvid(void)
{
  802068:	55                   	push   %ebp
  802069:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  80206b:	6a 00                	push   $0x0
  80206d:	6a 00                	push   $0x0
  80206f:	6a 00                	push   $0x0
  802071:	6a 00                	push   $0x0
  802073:	6a 00                	push   $0x0
  802075:	6a 05                	push   $0x5
  802077:	e8 1e fd ff ff       	call   801d9a <syscall>
  80207c:	83 c4 18             	add    $0x18,%esp
}
  80207f:	c9                   	leave  
  802080:	c3                   	ret    

00802081 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  802081:	55                   	push   %ebp
  802082:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  802084:	6a 00                	push   $0x0
  802086:	6a 00                	push   $0x0
  802088:	6a 00                	push   $0x0
  80208a:	6a 00                	push   $0x0
  80208c:	6a 00                	push   $0x0
  80208e:	6a 06                	push   $0x6
  802090:	e8 05 fd ff ff       	call   801d9a <syscall>
  802095:	83 c4 18             	add    $0x18,%esp
}
  802098:	c9                   	leave  
  802099:	c3                   	ret    

0080209a <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  80209a:	55                   	push   %ebp
  80209b:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  80209d:	6a 00                	push   $0x0
  80209f:	6a 00                	push   $0x0
  8020a1:	6a 00                	push   $0x0
  8020a3:	6a 00                	push   $0x0
  8020a5:	6a 00                	push   $0x0
  8020a7:	6a 07                	push   $0x7
  8020a9:	e8 ec fc ff ff       	call   801d9a <syscall>
  8020ae:	83 c4 18             	add    $0x18,%esp
}
  8020b1:	c9                   	leave  
  8020b2:	c3                   	ret    

008020b3 <sys_exit_env>:


void sys_exit_env(void)
{
  8020b3:	55                   	push   %ebp
  8020b4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8020b6:	6a 00                	push   $0x0
  8020b8:	6a 00                	push   $0x0
  8020ba:	6a 00                	push   $0x0
  8020bc:	6a 00                	push   $0x0
  8020be:	6a 00                	push   $0x0
  8020c0:	6a 1c                	push   $0x1c
  8020c2:	e8 d3 fc ff ff       	call   801d9a <syscall>
  8020c7:	83 c4 18             	add    $0x18,%esp
}
  8020ca:	90                   	nop
  8020cb:	c9                   	leave  
  8020cc:	c3                   	ret    

008020cd <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8020cd:	55                   	push   %ebp
  8020ce:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8020d0:	6a 00                	push   $0x0
  8020d2:	6a 00                	push   $0x0
  8020d4:	ff 75 10             	pushl  0x10(%ebp)
  8020d7:	ff 75 0c             	pushl  0xc(%ebp)
  8020da:	ff 75 08             	pushl  0x8(%ebp)
  8020dd:	6a 13                	push   $0x13
  8020df:	e8 b6 fc ff ff       	call   801d9a <syscall>
  8020e4:	83 c4 18             	add    $0x18,%esp
	return ;
  8020e7:	90                   	nop
}
  8020e8:	c9                   	leave  
  8020e9:	c3                   	ret    

008020ea <sys_rcr2>:
uint32 sys_rcr2()
{
  8020ea:	55                   	push   %ebp
  8020eb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8020ed:	6a 00                	push   $0x0
  8020ef:	6a 00                	push   $0x0
  8020f1:	6a 00                	push   $0x0
  8020f3:	6a 00                	push   $0x0
  8020f5:	6a 00                	push   $0x0
  8020f7:	6a 1e                	push   $0x1e
  8020f9:	e8 9c fc ff ff       	call   801d9a <syscall>
  8020fe:	83 c4 18             	add    $0x18,%esp
}
  802101:	c9                   	leave  
  802102:	c3                   	ret    

00802103 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  802103:	55                   	push   %ebp
  802104:	89 e5                	mov    %esp,%ebp
  802106:	83 ec 04             	sub    $0x4,%esp
  802109:	8b 45 08             	mov    0x8(%ebp),%eax
  80210c:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  80210f:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  802113:	6a 00                	push   $0x0
  802115:	6a 00                	push   $0x0
  802117:	6a 00                	push   $0x0
  802119:	6a 00                	push   $0x0
  80211b:	50                   	push   %eax
  80211c:	6a 1f                	push   $0x1f
  80211e:	e8 77 fc ff ff       	call   801d9a <syscall>
  802123:	83 c4 18             	add    $0x18,%esp
	return ;
  802126:	90                   	nop
}
  802127:	c9                   	leave  
  802128:	c3                   	ret    

00802129 <rsttst>:
void rsttst()
{
  802129:	55                   	push   %ebp
  80212a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  80212c:	6a 00                	push   $0x0
  80212e:	6a 00                	push   $0x0
  802130:	6a 00                	push   $0x0
  802132:	6a 00                	push   $0x0
  802134:	6a 00                	push   $0x0
  802136:	6a 21                	push   $0x21
  802138:	e8 5d fc ff ff       	call   801d9a <syscall>
  80213d:	83 c4 18             	add    $0x18,%esp
	return ;
  802140:	90                   	nop
}
  802141:	c9                   	leave  
  802142:	c3                   	ret    

00802143 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  802143:	55                   	push   %ebp
  802144:	89 e5                	mov    %esp,%ebp
  802146:	83 ec 04             	sub    $0x4,%esp
  802149:	8b 45 14             	mov    0x14(%ebp),%eax
  80214c:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  80214f:	8b 55 18             	mov    0x18(%ebp),%edx
  802152:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802156:	52                   	push   %edx
  802157:	50                   	push   %eax
  802158:	ff 75 10             	pushl  0x10(%ebp)
  80215b:	ff 75 0c             	pushl  0xc(%ebp)
  80215e:	ff 75 08             	pushl  0x8(%ebp)
  802161:	6a 20                	push   $0x20
  802163:	e8 32 fc ff ff       	call   801d9a <syscall>
  802168:	83 c4 18             	add    $0x18,%esp
	return ;
  80216b:	90                   	nop
}
  80216c:	c9                   	leave  
  80216d:	c3                   	ret    

0080216e <chktst>:
void chktst(uint32 n)
{
  80216e:	55                   	push   %ebp
  80216f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  802171:	6a 00                	push   $0x0
  802173:	6a 00                	push   $0x0
  802175:	6a 00                	push   $0x0
  802177:	6a 00                	push   $0x0
  802179:	ff 75 08             	pushl  0x8(%ebp)
  80217c:	6a 22                	push   $0x22
  80217e:	e8 17 fc ff ff       	call   801d9a <syscall>
  802183:	83 c4 18             	add    $0x18,%esp
	return ;
  802186:	90                   	nop
}
  802187:	c9                   	leave  
  802188:	c3                   	ret    

00802189 <inctst>:

void inctst()
{
  802189:	55                   	push   %ebp
  80218a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  80218c:	6a 00                	push   $0x0
  80218e:	6a 00                	push   $0x0
  802190:	6a 00                	push   $0x0
  802192:	6a 00                	push   $0x0
  802194:	6a 00                	push   $0x0
  802196:	6a 23                	push   $0x23
  802198:	e8 fd fb ff ff       	call   801d9a <syscall>
  80219d:	83 c4 18             	add    $0x18,%esp
	return ;
  8021a0:	90                   	nop
}
  8021a1:	c9                   	leave  
  8021a2:	c3                   	ret    

008021a3 <gettst>:
uint32 gettst()
{
  8021a3:	55                   	push   %ebp
  8021a4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  8021a6:	6a 00                	push   $0x0
  8021a8:	6a 00                	push   $0x0
  8021aa:	6a 00                	push   $0x0
  8021ac:	6a 00                	push   $0x0
  8021ae:	6a 00                	push   $0x0
  8021b0:	6a 24                	push   $0x24
  8021b2:	e8 e3 fb ff ff       	call   801d9a <syscall>
  8021b7:	83 c4 18             	add    $0x18,%esp
}
  8021ba:	c9                   	leave  
  8021bb:	c3                   	ret    

008021bc <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  8021bc:	55                   	push   %ebp
  8021bd:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  8021bf:	6a 00                	push   $0x0
  8021c1:	6a 00                	push   $0x0
  8021c3:	6a 00                	push   $0x0
  8021c5:	6a 00                	push   $0x0
  8021c7:	6a 00                	push   $0x0
  8021c9:	6a 25                	push   $0x25
  8021cb:	e8 ca fb ff ff       	call   801d9a <syscall>
  8021d0:	83 c4 18             	add    $0x18,%esp
  8021d3:	a3 48 40 80 00       	mov    %eax,0x804048
	return uheapPlaceStrategy ;
  8021d8:	a1 48 40 80 00       	mov    0x804048,%eax
}
  8021dd:	c9                   	leave  
  8021de:	c3                   	ret    

008021df <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  8021df:	55                   	push   %ebp
  8021e0:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8021e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8021e5:	a3 48 40 80 00       	mov    %eax,0x804048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8021ea:	6a 00                	push   $0x0
  8021ec:	6a 00                	push   $0x0
  8021ee:	6a 00                	push   $0x0
  8021f0:	6a 00                	push   $0x0
  8021f2:	ff 75 08             	pushl  0x8(%ebp)
  8021f5:	6a 26                	push   $0x26
  8021f7:	e8 9e fb ff ff       	call   801d9a <syscall>
  8021fc:	83 c4 18             	add    $0x18,%esp
	return ;
  8021ff:	90                   	nop
}
  802200:	c9                   	leave  
  802201:	c3                   	ret    

00802202 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  802202:	55                   	push   %ebp
  802203:	89 e5                	mov    %esp,%ebp
  802205:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  802206:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802209:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80220c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80220f:	8b 45 08             	mov    0x8(%ebp),%eax
  802212:	6a 00                	push   $0x0
  802214:	53                   	push   %ebx
  802215:	51                   	push   %ecx
  802216:	52                   	push   %edx
  802217:	50                   	push   %eax
  802218:	6a 27                	push   $0x27
  80221a:	e8 7b fb ff ff       	call   801d9a <syscall>
  80221f:	83 c4 18             	add    $0x18,%esp
}
  802222:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802225:	c9                   	leave  
  802226:	c3                   	ret    

00802227 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  802227:	55                   	push   %ebp
  802228:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  80222a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80222d:	8b 45 08             	mov    0x8(%ebp),%eax
  802230:	6a 00                	push   $0x0
  802232:	6a 00                	push   $0x0
  802234:	6a 00                	push   $0x0
  802236:	52                   	push   %edx
  802237:	50                   	push   %eax
  802238:	6a 28                	push   $0x28
  80223a:	e8 5b fb ff ff       	call   801d9a <syscall>
  80223f:	83 c4 18             	add    $0x18,%esp
}
  802242:	c9                   	leave  
  802243:	c3                   	ret    

00802244 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  802244:	55                   	push   %ebp
  802245:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  802247:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80224a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80224d:	8b 45 08             	mov    0x8(%ebp),%eax
  802250:	6a 00                	push   $0x0
  802252:	51                   	push   %ecx
  802253:	ff 75 10             	pushl  0x10(%ebp)
  802256:	52                   	push   %edx
  802257:	50                   	push   %eax
  802258:	6a 29                	push   $0x29
  80225a:	e8 3b fb ff ff       	call   801d9a <syscall>
  80225f:	83 c4 18             	add    $0x18,%esp
}
  802262:	c9                   	leave  
  802263:	c3                   	ret    

00802264 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  802264:	55                   	push   %ebp
  802265:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  802267:	6a 00                	push   $0x0
  802269:	6a 00                	push   $0x0
  80226b:	ff 75 10             	pushl  0x10(%ebp)
  80226e:	ff 75 0c             	pushl  0xc(%ebp)
  802271:	ff 75 08             	pushl  0x8(%ebp)
  802274:	6a 12                	push   $0x12
  802276:	e8 1f fb ff ff       	call   801d9a <syscall>
  80227b:	83 c4 18             	add    $0x18,%esp
	return ;
  80227e:	90                   	nop
}
  80227f:	c9                   	leave  
  802280:	c3                   	ret    

00802281 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  802281:	55                   	push   %ebp
  802282:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  802284:	8b 55 0c             	mov    0xc(%ebp),%edx
  802287:	8b 45 08             	mov    0x8(%ebp),%eax
  80228a:	6a 00                	push   $0x0
  80228c:	6a 00                	push   $0x0
  80228e:	6a 00                	push   $0x0
  802290:	52                   	push   %edx
  802291:	50                   	push   %eax
  802292:	6a 2a                	push   $0x2a
  802294:	e8 01 fb ff ff       	call   801d9a <syscall>
  802299:	83 c4 18             	add    $0x18,%esp
	return;
  80229c:	90                   	nop
}
  80229d:	c9                   	leave  
  80229e:	c3                   	ret    

0080229f <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  80229f:	55                   	push   %ebp
  8022a0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  8022a2:	6a 00                	push   $0x0
  8022a4:	6a 00                	push   $0x0
  8022a6:	6a 00                	push   $0x0
  8022a8:	6a 00                	push   $0x0
  8022aa:	6a 00                	push   $0x0
  8022ac:	6a 2b                	push   $0x2b
  8022ae:	e8 e7 fa ff ff       	call   801d9a <syscall>
  8022b3:	83 c4 18             	add    $0x18,%esp
}
  8022b6:	c9                   	leave  
  8022b7:	c3                   	ret    

008022b8 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  8022b8:	55                   	push   %ebp
  8022b9:	89 e5                	mov    %esp,%ebp
  8022bb:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  8022be:	83 ec 04             	sub    $0x4,%esp
  8022c1:	68 2c 39 80 00       	push   $0x80392c
  8022c6:	68 0a 01 00 00       	push   $0x10a
  8022cb:	68 3c 39 80 00       	push   $0x80393c
  8022d0:	e8 83 0b 00 00       	call   802e58 <_panic>

008022d5 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  8022d5:	55                   	push   %ebp
  8022d6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  8022d8:	6a 00                	push   $0x0
  8022da:	6a 00                	push   $0x0
  8022dc:	6a 00                	push   $0x0
  8022de:	ff 75 0c             	pushl  0xc(%ebp)
  8022e1:	ff 75 08             	pushl  0x8(%ebp)
  8022e4:	6a 33                	push   $0x33
  8022e6:	e8 af fa ff ff       	call   801d9a <syscall>
  8022eb:	83 c4 18             	add    $0x18,%esp
	return;
  8022ee:	90                   	nop
}
  8022ef:	c9                   	leave  
  8022f0:	c3                   	ret    

008022f1 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  8022f1:	55                   	push   %ebp
  8022f2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  8022f4:	6a 00                	push   $0x0
  8022f6:	6a 00                	push   $0x0
  8022f8:	6a 00                	push   $0x0
  8022fa:	ff 75 0c             	pushl  0xc(%ebp)
  8022fd:	ff 75 08             	pushl  0x8(%ebp)
  802300:	6a 34                	push   $0x34
  802302:	e8 93 fa ff ff       	call   801d9a <syscall>
  802307:	83 c4 18             	add    $0x18,%esp
	return ;
  80230a:	90                   	nop
}
  80230b:	c9                   	leave  
  80230c:	c3                   	ret    

0080230d <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  80230d:	55                   	push   %ebp
  80230e:	89 e5                	mov    %esp,%ebp
  802310:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802313:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  80231a:	eb 36                	jmp    802352 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  80231c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80231f:	c1 e0 04             	shl    $0x4,%eax
  802322:	05 60 40 80 00       	add    $0x804060,%eax
  802327:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  80232d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802330:	c1 e0 04             	shl    $0x4,%eax
  802333:	05 64 40 80 00       	add    $0x804064,%eax
  802338:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  80233e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802341:	c1 e0 04             	shl    $0x4,%eax
  802344:	05 6c 40 80 00       	add    $0x80406c,%eax
  802349:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  80234f:	ff 45 fc             	incl   -0x4(%ebp)
  802352:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  802356:	7e c4                	jle    80231c <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802358:	90                   	nop
  802359:	c9                   	leave  
  80235a:	c3                   	ret    

0080235b <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  80235b:	55                   	push   %ebp
  80235c:	89 e5                	mov    %esp,%ebp
  80235e:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802361:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802368:	eb 24                	jmp    80238e <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  80236a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80236d:	c1 e0 04             	shl    $0x4,%eax
  802370:	05 6c 40 80 00       	add    $0x80406c,%eax
  802375:	8b 00                	mov    (%eax),%eax
  802377:	83 ec 04             	sub    $0x4,%esp
  80237a:	50                   	push   %eax
  80237b:	ff 75 f4             	pushl  -0xc(%ebp)
  80237e:	68 4c 39 80 00       	push   $0x80394c
  802383:	e8 4c e1 ff ff       	call   8004d4 <cprintf>
  802388:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  80238b:	ff 45 f4             	incl   -0xc(%ebp)
  80238e:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802392:	7e d6                	jle    80236a <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802394:	90                   	nop
  802395:	c9                   	leave  
  802396:	c3                   	ret    

00802397 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  802397:	55                   	push   %ebp
  802398:	89 e5                	mov    %esp,%ebp
  80239a:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  80239d:	8b 45 08             	mov    0x8(%ebp),%eax
  8023a0:	83 e8 0a             	sub    $0xa,%eax
  8023a3:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  8023a6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8023a9:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  8023ac:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8023af:	8a 00                	mov    (%eax),%al
  8023b1:	0f b6 c0             	movzbl %al,%eax
  8023b4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  8023b7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8023ba:	ba 01 00 00 00       	mov    $0x1,%edx
  8023bf:	88 c1                	mov    %al,%cl
  8023c1:	d3 e2                	shl    %cl,%edx
  8023c3:	89 d0                	mov    %edx,%eax

}
  8023c5:	c9                   	leave  
  8023c6:	c3                   	ret    

008023c7 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  8023c7:	55                   	push   %ebp
  8023c8:	89 e5                	mov    %esp,%ebp
  8023ca:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  8023cd:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8023d1:	75 0a                	jne    8023dd <alloc_block+0x16>
  8023d3:	b8 00 00 00 00       	mov    $0x0,%eax
  8023d8:	e9 9e 04 00 00       	jmp    80287b <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  8023dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8023e0:	83 c0 0a             	add    $0xa,%eax
  8023e3:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  8023e6:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  8023ed:	eb 1e                	jmp    80240d <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  8023ef:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023f2:	ba 01 00 00 00       	mov    $0x1,%edx
  8023f7:	88 c1                	mov    %al,%cl
  8023f9:	d3 e2                	shl    %cl,%edx
  8023fb:	89 d0                	mov    %edx,%eax
  8023fd:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802400:	72 08                	jb     80240a <alloc_block+0x43>
			level=i;
  802402:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802405:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802408:	eb 09                	jmp    802413 <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  80240a:	ff 45 f0             	incl   -0x10(%ebp)
  80240d:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802411:	7e dc                	jle    8023ef <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  802413:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  80241a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80241d:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  802420:	eb 23                	jmp    802445 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  802422:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802425:	c1 e0 04             	shl    $0x4,%eax
  802428:	05 6c 40 80 00       	add    $0x80406c,%eax
  80242d:	8b 00                	mov    (%eax),%eax
  80242f:	85 c0                	test   %eax,%eax
  802431:	74 0f                	je     802442 <alloc_block+0x7b>
			found = 1;
  802433:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  80243a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80243d:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  802440:	eb 09                	jmp    80244b <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802442:	ff 45 e4             	incl   -0x1c(%ebp)
  802445:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  802449:	7e d7                	jle    802422 <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  80244b:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80244f:	0f 85 4e 03 00 00    	jne    8027a3 <alloc_block+0x3dc>

		void *address = create_buddy_space();
  802455:	e8 f7 f2 ff ff       	call   801751 <create_buddy_space>
  80245a:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  80245d:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802461:	75 0a                	jne    80246d <alloc_block+0xa6>
  802463:	b8 00 00 00 00       	mov    $0x0,%eax
  802468:	e9 0e 04 00 00       	jmp    80287b <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  80246d:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802470:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  802473:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802476:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802479:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80247c:	05 00 08 00 00       	add    $0x800,%eax
  802481:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  802484:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802487:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  80248a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80248d:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  802491:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802494:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  802497:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80249a:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  80249e:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8024a1:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  8024a4:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  8024a8:	75 14                	jne    8024be <alloc_block+0xf7>
  8024aa:	83 ec 04             	sub    $0x4,%esp
  8024ad:	68 5c 39 80 00       	push   $0x80395c
  8024b2:	6a 5a                	push   $0x5a
  8024b4:	68 7f 39 80 00       	push   $0x80397f
  8024b9:	e8 9a 09 00 00       	call   802e58 <_panic>
  8024be:	8b 15 10 41 80 00    	mov    0x804110,%edx
  8024c4:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8024c7:	89 50 02             	mov    %edx,0x2(%eax)
  8024ca:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8024cd:	8b 40 02             	mov    0x2(%eax),%eax
  8024d0:	85 c0                	test   %eax,%eax
  8024d2:	74 0d                	je     8024e1 <alloc_block+0x11a>
  8024d4:	a1 10 41 80 00       	mov    0x804110,%eax
  8024d9:	8b 55 cc             	mov    -0x34(%ebp),%edx
  8024dc:	89 50 06             	mov    %edx,0x6(%eax)
  8024df:	eb 08                	jmp    8024e9 <alloc_block+0x122>
  8024e1:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8024e4:	a3 14 41 80 00       	mov    %eax,0x804114
  8024e9:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8024ec:	a3 10 41 80 00       	mov    %eax,0x804110
  8024f1:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8024f4:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8024fb:	a1 1c 41 80 00       	mov    0x80411c,%eax
  802500:	40                   	inc    %eax
  802501:	a3 1c 41 80 00       	mov    %eax,0x80411c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  802506:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  80250a:	75 14                	jne    802520 <alloc_block+0x159>
  80250c:	83 ec 04             	sub    $0x4,%esp
  80250f:	68 5c 39 80 00       	push   $0x80395c
  802514:	6a 5b                	push   $0x5b
  802516:	68 7f 39 80 00       	push   $0x80397f
  80251b:	e8 38 09 00 00       	call   802e58 <_panic>
  802520:	8b 15 10 41 80 00    	mov    0x804110,%edx
  802526:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802529:	89 50 02             	mov    %edx,0x2(%eax)
  80252c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80252f:	8b 40 02             	mov    0x2(%eax),%eax
  802532:	85 c0                	test   %eax,%eax
  802534:	74 0d                	je     802543 <alloc_block+0x17c>
  802536:	a1 10 41 80 00       	mov    0x804110,%eax
  80253b:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  80253e:	89 50 06             	mov    %edx,0x6(%eax)
  802541:	eb 08                	jmp    80254b <alloc_block+0x184>
  802543:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802546:	a3 14 41 80 00       	mov    %eax,0x804114
  80254b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80254e:	a3 10 41 80 00       	mov    %eax,0x804110
  802553:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802556:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80255d:	a1 1c 41 80 00       	mov    0x80411c,%eax
  802562:	40                   	inc    %eax
  802563:	a3 1c 41 80 00       	mov    %eax,0x80411c
		first_free_level=BUDDY_UPPER_LEVEL;
  802568:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  80256f:	e9 2f 02 00 00       	jmp    8027a3 <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  802574:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802577:	c1 e0 04             	shl    $0x4,%eax
  80257a:	05 60 40 80 00       	add    $0x804060,%eax
  80257f:	8b 00                	mov    (%eax),%eax
  802581:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  802584:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802588:	75 14                	jne    80259e <alloc_block+0x1d7>
  80258a:	83 ec 04             	sub    $0x4,%esp
  80258d:	68 97 39 80 00       	push   $0x803997
  802592:	6a 62                	push   $0x62
  802594:	68 7f 39 80 00       	push   $0x80397f
  802599:	e8 ba 08 00 00       	call   802e58 <_panic>
  80259e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025a1:	8b 40 02             	mov    0x2(%eax),%eax
  8025a4:	85 c0                	test   %eax,%eax
  8025a6:	74 11                	je     8025b9 <alloc_block+0x1f2>
  8025a8:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025ab:	8b 40 02             	mov    0x2(%eax),%eax
  8025ae:	8b 55 c8             	mov    -0x38(%ebp),%edx
  8025b1:	8b 52 06             	mov    0x6(%edx),%edx
  8025b4:	89 50 06             	mov    %edx,0x6(%eax)
  8025b7:	eb 14                	jmp    8025cd <alloc_block+0x206>
  8025b9:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025bc:	8b 40 06             	mov    0x6(%eax),%eax
  8025bf:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8025c2:	c1 e2 04             	shl    $0x4,%edx
  8025c5:	81 c2 64 40 80 00    	add    $0x804064,%edx
  8025cb:	89 02                	mov    %eax,(%edx)
  8025cd:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025d0:	8b 40 06             	mov    0x6(%eax),%eax
  8025d3:	85 c0                	test   %eax,%eax
  8025d5:	74 11                	je     8025e8 <alloc_block+0x221>
  8025d7:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025da:	8b 40 06             	mov    0x6(%eax),%eax
  8025dd:	8b 55 c8             	mov    -0x38(%ebp),%edx
  8025e0:	8b 52 02             	mov    0x2(%edx),%edx
  8025e3:	89 50 02             	mov    %edx,0x2(%eax)
  8025e6:	eb 14                	jmp    8025fc <alloc_block+0x235>
  8025e8:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025eb:	8b 40 02             	mov    0x2(%eax),%eax
  8025ee:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8025f1:	c1 e2 04             	shl    $0x4,%edx
  8025f4:	81 c2 60 40 80 00    	add    $0x804060,%edx
  8025fa:	89 02                	mov    %eax,(%edx)
  8025fc:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025ff:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802606:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802609:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802610:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802613:	c1 e0 04             	shl    $0x4,%eax
  802616:	05 6c 40 80 00       	add    $0x80406c,%eax
  80261b:	8b 00                	mov    (%eax),%eax
  80261d:	8d 50 ff             	lea    -0x1(%eax),%edx
  802620:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802623:	c1 e0 04             	shl    $0x4,%eax
  802626:	05 6c 40 80 00       	add    $0x80406c,%eax
  80262b:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  80262d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802630:	48                   	dec    %eax
  802631:	ba 01 00 00 00       	mov    $0x1,%edx
  802636:	88 c1                	mov    %al,%cl
  802638:	d3 e2                	shl    %cl,%edx
  80263a:	89 d0                	mov    %edx,%eax
  80263c:	89 c2                	mov    %eax,%edx
  80263e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802641:	31 d0                	xor    %edx,%eax
  802643:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  802646:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802649:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  80264c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80264f:	8d 50 ff             	lea    -0x1(%eax),%edx
  802652:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802655:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  802657:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80265a:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  80265e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802661:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802665:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802668:	8d 50 ff             	lea    -0x1(%eax),%edx
  80266b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80266e:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  802670:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802674:	75 14                	jne    80268a <alloc_block+0x2c3>
  802676:	83 ec 04             	sub    $0x4,%esp
  802679:	68 5c 39 80 00       	push   $0x80395c
  80267e:	6a 69                	push   $0x69
  802680:	68 7f 39 80 00       	push   $0x80397f
  802685:	e8 ce 07 00 00       	call   802e58 <_panic>
  80268a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80268d:	48                   	dec    %eax
  80268e:	c1 e0 04             	shl    $0x4,%eax
  802691:	05 60 40 80 00       	add    $0x804060,%eax
  802696:	8b 10                	mov    (%eax),%edx
  802698:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80269b:	89 50 02             	mov    %edx,0x2(%eax)
  80269e:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8026a1:	8b 40 02             	mov    0x2(%eax),%eax
  8026a4:	85 c0                	test   %eax,%eax
  8026a6:	74 16                	je     8026be <alloc_block+0x2f7>
  8026a8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026ab:	48                   	dec    %eax
  8026ac:	c1 e0 04             	shl    $0x4,%eax
  8026af:	05 60 40 80 00       	add    $0x804060,%eax
  8026b4:	8b 00                	mov    (%eax),%eax
  8026b6:	8b 55 c0             	mov    -0x40(%ebp),%edx
  8026b9:	89 50 06             	mov    %edx,0x6(%eax)
  8026bc:	eb 12                	jmp    8026d0 <alloc_block+0x309>
  8026be:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026c1:	48                   	dec    %eax
  8026c2:	c1 e0 04             	shl    $0x4,%eax
  8026c5:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  8026cb:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8026ce:	89 02                	mov    %eax,(%edx)
  8026d0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026d3:	48                   	dec    %eax
  8026d4:	c1 e0 04             	shl    $0x4,%eax
  8026d7:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  8026dd:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8026e0:	89 02                	mov    %eax,(%edx)
  8026e2:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8026e5:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8026ec:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026ef:	48                   	dec    %eax
  8026f0:	89 c2                	mov    %eax,%edx
  8026f2:	c1 e2 04             	shl    $0x4,%edx
  8026f5:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  8026fb:	8b 12                	mov    (%edx),%edx
  8026fd:	42                   	inc    %edx
  8026fe:	c1 e0 04             	shl    $0x4,%eax
  802701:	05 6c 40 80 00       	add    $0x80406c,%eax
  802706:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  802708:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  80270c:	75 14                	jne    802722 <alloc_block+0x35b>
  80270e:	83 ec 04             	sub    $0x4,%esp
  802711:	68 5c 39 80 00       	push   $0x80395c
  802716:	6a 6a                	push   $0x6a
  802718:	68 7f 39 80 00       	push   $0x80397f
  80271d:	e8 36 07 00 00       	call   802e58 <_panic>
  802722:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802725:	48                   	dec    %eax
  802726:	c1 e0 04             	shl    $0x4,%eax
  802729:	05 60 40 80 00       	add    $0x804060,%eax
  80272e:	8b 10                	mov    (%eax),%edx
  802730:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802733:	89 50 02             	mov    %edx,0x2(%eax)
  802736:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802739:	8b 40 02             	mov    0x2(%eax),%eax
  80273c:	85 c0                	test   %eax,%eax
  80273e:	74 16                	je     802756 <alloc_block+0x38f>
  802740:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802743:	48                   	dec    %eax
  802744:	c1 e0 04             	shl    $0x4,%eax
  802747:	05 60 40 80 00       	add    $0x804060,%eax
  80274c:	8b 00                	mov    (%eax),%eax
  80274e:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802751:	89 50 06             	mov    %edx,0x6(%eax)
  802754:	eb 12                	jmp    802768 <alloc_block+0x3a1>
  802756:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802759:	48                   	dec    %eax
  80275a:	c1 e0 04             	shl    $0x4,%eax
  80275d:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802763:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802766:	89 02                	mov    %eax,(%edx)
  802768:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80276b:	48                   	dec    %eax
  80276c:	c1 e0 04             	shl    $0x4,%eax
  80276f:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802775:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802778:	89 02                	mov    %eax,(%edx)
  80277a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80277d:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802784:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802787:	48                   	dec    %eax
  802788:	89 c2                	mov    %eax,%edx
  80278a:	c1 e2 04             	shl    $0x4,%edx
  80278d:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802793:	8b 12                	mov    (%edx),%edx
  802795:	42                   	inc    %edx
  802796:	c1 e0 04             	shl    $0x4,%eax
  802799:	05 6c 40 80 00       	add    $0x80406c,%eax
  80279e:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  8027a0:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  8027a3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8027a6:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8027a9:	0f 87 c5 fd ff ff    	ja     802574 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  8027af:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8027b2:	c1 e0 04             	shl    $0x4,%eax
  8027b5:	05 60 40 80 00       	add    $0x804060,%eax
  8027ba:	8b 00                	mov    (%eax),%eax
  8027bc:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  8027bf:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  8027c3:	75 14                	jne    8027d9 <alloc_block+0x412>
  8027c5:	83 ec 04             	sub    $0x4,%esp
  8027c8:	68 97 39 80 00       	push   $0x803997
  8027cd:	6a 6e                	push   $0x6e
  8027cf:	68 7f 39 80 00       	push   $0x80397f
  8027d4:	e8 7f 06 00 00       	call   802e58 <_panic>
  8027d9:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8027dc:	8b 40 02             	mov    0x2(%eax),%eax
  8027df:	85 c0                	test   %eax,%eax
  8027e1:	74 11                	je     8027f4 <alloc_block+0x42d>
  8027e3:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8027e6:	8b 40 02             	mov    0x2(%eax),%eax
  8027e9:	8b 55 bc             	mov    -0x44(%ebp),%edx
  8027ec:	8b 52 06             	mov    0x6(%edx),%edx
  8027ef:	89 50 06             	mov    %edx,0x6(%eax)
  8027f2:	eb 14                	jmp    802808 <alloc_block+0x441>
  8027f4:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8027f7:	8b 40 06             	mov    0x6(%eax),%eax
  8027fa:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8027fd:	c1 e2 04             	shl    $0x4,%edx
  802800:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802806:	89 02                	mov    %eax,(%edx)
  802808:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80280b:	8b 40 06             	mov    0x6(%eax),%eax
  80280e:	85 c0                	test   %eax,%eax
  802810:	74 11                	je     802823 <alloc_block+0x45c>
  802812:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802815:	8b 40 06             	mov    0x6(%eax),%eax
  802818:	8b 55 bc             	mov    -0x44(%ebp),%edx
  80281b:	8b 52 02             	mov    0x2(%edx),%edx
  80281e:	89 50 02             	mov    %edx,0x2(%eax)
  802821:	eb 14                	jmp    802837 <alloc_block+0x470>
  802823:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802826:	8b 40 02             	mov    0x2(%eax),%eax
  802829:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80282c:	c1 e2 04             	shl    $0x4,%edx
  80282f:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802835:	89 02                	mov    %eax,(%edx)
  802837:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80283a:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802841:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802844:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80284b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80284e:	c1 e0 04             	shl    $0x4,%eax
  802851:	05 6c 40 80 00       	add    $0x80406c,%eax
  802856:	8b 00                	mov    (%eax),%eax
  802858:	8d 50 ff             	lea    -0x1(%eax),%edx
  80285b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80285e:	c1 e0 04             	shl    $0x4,%eax
  802861:	05 6c 40 80 00       	add    $0x80406c,%eax
  802866:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  802868:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80286b:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  80286f:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802872:	83 c0 0a             	add    $0xa,%eax
  802875:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  802878:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  80287b:	c9                   	leave  
  80287c:	c3                   	ret    

0080287d <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  80287d:	55                   	push   %ebp
  80287e:	89 e5                	mov    %esp,%ebp
  802880:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  802883:	8b 45 08             	mov    0x8(%ebp),%eax
  802886:	83 e8 0a             	sub    $0xa,%eax
  802889:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  80288c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80288f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  802892:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802895:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802899:	e9 1a 01 00 00       	jmp    8029b8 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  80289e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028a1:	83 c0 0a             	add    $0xa,%eax
  8028a4:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  8028a7:	ff 75 ec             	pushl  -0x14(%ebp)
  8028aa:	e8 e8 fa ff ff       	call   802397 <get_block_size>
  8028af:	83 c4 04             	add    $0x4,%esp
  8028b2:	33 45 f4             	xor    -0xc(%ebp),%eax
  8028b5:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  8028b8:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8028bb:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  8028be:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028c1:	8a 40 01             	mov    0x1(%eax),%al
  8028c4:	3c 01                	cmp    $0x1,%al
  8028c6:	0f 85 f9 00 00 00    	jne    8029c5 <free_block+0x148>
  8028cc:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028cf:	8a 10                	mov    (%eax),%dl
  8028d1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028d4:	8a 00                	mov    (%eax),%al
  8028d6:	38 c2                	cmp    %al,%dl
  8028d8:	0f 85 e7 00 00 00    	jne    8029c5 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  8028de:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8028e1:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8028e4:	73 06                	jae    8028ec <free_block+0x6f>
  8028e6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8028e9:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  8028ec:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8028f0:	75 17                	jne    802909 <free_block+0x8c>
  8028f2:	83 ec 04             	sub    $0x4,%esp
  8028f5:	68 97 39 80 00       	push   $0x803997
  8028fa:	68 83 00 00 00       	push   $0x83
  8028ff:	68 7f 39 80 00       	push   $0x80397f
  802904:	e8 4f 05 00 00       	call   802e58 <_panic>
  802909:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80290c:	8b 40 02             	mov    0x2(%eax),%eax
  80290f:	85 c0                	test   %eax,%eax
  802911:	74 11                	je     802924 <free_block+0xa7>
  802913:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802916:	8b 40 02             	mov    0x2(%eax),%eax
  802919:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80291c:	8b 52 06             	mov    0x6(%edx),%edx
  80291f:	89 50 06             	mov    %edx,0x6(%eax)
  802922:	eb 19                	jmp    80293d <free_block+0xc0>
  802924:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802927:	8a 00                	mov    (%eax),%al
  802929:	0f b6 d0             	movzbl %al,%edx
  80292c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80292f:	8b 40 06             	mov    0x6(%eax),%eax
  802932:	c1 e2 04             	shl    $0x4,%edx
  802935:	81 c2 64 40 80 00    	add    $0x804064,%edx
  80293b:	89 02                	mov    %eax,(%edx)
  80293d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802940:	8b 40 06             	mov    0x6(%eax),%eax
  802943:	85 c0                	test   %eax,%eax
  802945:	74 11                	je     802958 <free_block+0xdb>
  802947:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80294a:	8b 40 06             	mov    0x6(%eax),%eax
  80294d:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802950:	8b 52 02             	mov    0x2(%edx),%edx
  802953:	89 50 02             	mov    %edx,0x2(%eax)
  802956:	eb 19                	jmp    802971 <free_block+0xf4>
  802958:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80295b:	8a 00                	mov    (%eax),%al
  80295d:	0f b6 d0             	movzbl %al,%edx
  802960:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802963:	8b 40 02             	mov    0x2(%eax),%eax
  802966:	c1 e2 04             	shl    $0x4,%edx
  802969:	81 c2 60 40 80 00    	add    $0x804060,%edx
  80296f:	89 02                	mov    %eax,(%edx)
  802971:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802974:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80297b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80297e:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802985:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802988:	8a 00                	mov    (%eax),%al
  80298a:	0f b6 c0             	movzbl %al,%eax
  80298d:	89 c2                	mov    %eax,%edx
  80298f:	c1 e2 04             	shl    $0x4,%edx
  802992:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802998:	8b 12                	mov    (%edx),%edx
  80299a:	4a                   	dec    %edx
  80299b:	c1 e0 04             	shl    $0x4,%eax
  80299e:	05 6c 40 80 00       	add    $0x80406c,%eax
  8029a3:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  8029a5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029a8:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  8029ab:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029ae:	8a 00                	mov    (%eax),%al
  8029b0:	8d 50 01             	lea    0x1(%eax),%edx
  8029b3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029b6:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  8029b8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029bb:	8a 00                	mov    (%eax),%al
  8029bd:	3c 0b                	cmp    $0xb,%al
  8029bf:	0f 86 d9 fe ff ff    	jbe    80289e <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  8029c5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029c8:	8a 00                	mov    (%eax),%al
  8029ca:	3c 0b                	cmp    $0xb,%al
  8029cc:	76 1c                	jbe    8029ea <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  8029ce:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029d1:	83 c0 0a             	add    $0xa,%eax
  8029d4:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  8029d7:	83 ec 0c             	sub    $0xc,%esp
  8029da:	ff 75 e0             	pushl  -0x20(%ebp)
  8029dd:	e8 b9 ed ff ff       	call   80179b <delete_buddy_space>
  8029e2:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  8029e5:	e9 af 00 00 00       	jmp    802a99 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  8029ea:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8029ee:	75 17                	jne    802a07 <free_block+0x18a>
  8029f0:	83 ec 04             	sub    $0x4,%esp
  8029f3:	68 5c 39 80 00       	push   $0x80395c
  8029f8:	68 8d 00 00 00       	push   $0x8d
  8029fd:	68 7f 39 80 00       	push   $0x80397f
  802a02:	e8 51 04 00 00       	call   802e58 <_panic>
  802a07:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a0a:	8a 00                	mov    (%eax),%al
  802a0c:	0f b6 c0             	movzbl %al,%eax
  802a0f:	c1 e0 04             	shl    $0x4,%eax
  802a12:	05 60 40 80 00       	add    $0x804060,%eax
  802a17:	8b 10                	mov    (%eax),%edx
  802a19:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a1c:	89 50 02             	mov    %edx,0x2(%eax)
  802a1f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a22:	8b 40 02             	mov    0x2(%eax),%eax
  802a25:	85 c0                	test   %eax,%eax
  802a27:	74 1a                	je     802a43 <free_block+0x1c6>
  802a29:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a2c:	8a 00                	mov    (%eax),%al
  802a2e:	0f b6 c0             	movzbl %al,%eax
  802a31:	c1 e0 04             	shl    $0x4,%eax
  802a34:	05 60 40 80 00       	add    $0x804060,%eax
  802a39:	8b 00                	mov    (%eax),%eax
  802a3b:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802a3e:	89 50 06             	mov    %edx,0x6(%eax)
  802a41:	eb 16                	jmp    802a59 <free_block+0x1dc>
  802a43:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a46:	8a 00                	mov    (%eax),%al
  802a48:	0f b6 c0             	movzbl %al,%eax
  802a4b:	c1 e0 04             	shl    $0x4,%eax
  802a4e:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802a54:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a57:	89 02                	mov    %eax,(%edx)
  802a59:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a5c:	8a 00                	mov    (%eax),%al
  802a5e:	0f b6 c0             	movzbl %al,%eax
  802a61:	c1 e0 04             	shl    $0x4,%eax
  802a64:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802a6a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a6d:	89 02                	mov    %eax,(%edx)
  802a6f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a72:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802a79:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a7c:	8a 00                	mov    (%eax),%al
  802a7e:	0f b6 c0             	movzbl %al,%eax
  802a81:	89 c2                	mov    %eax,%edx
  802a83:	c1 e2 04             	shl    $0x4,%edx
  802a86:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802a8c:	8b 12                	mov    (%edx),%edx
  802a8e:	42                   	inc    %edx
  802a8f:	c1 e0 04             	shl    $0x4,%eax
  802a92:	05 6c 40 80 00       	add    $0x80406c,%eax
  802a97:	89 10                	mov    %edx,(%eax)
}
  802a99:	90                   	nop
  802a9a:	c9                   	leave  
  802a9b:	c3                   	ret    

00802a9c <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  802a9c:	55                   	push   %ebp
  802a9d:	89 e5                	mov    %esp,%ebp
  802a9f:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	uint32 address = (uint32) va - META_DATA_SIZE;
  802aa2:	8b 45 08             	mov    0x8(%ebp),%eax
  802aa5:	83 e8 0a             	sub    $0xa,%eax
  802aa8:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
  802aab:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802aae:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 real_size= newSize+META_DATA_SIZE;
  802ab1:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ab4:	83 c0 0a             	add    $0xa,%eax
  802ab7:	89 45 dc             	mov    %eax,-0x24(%ebp)
	int needed_level;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  802aba:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802ac1:	eb 1e                	jmp    802ae1 <realloc_block+0x45>
		if(BLOCK_SIZE(i)>=real_size){
  802ac3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ac6:	ba 01 00 00 00       	mov    $0x1,%edx
  802acb:	88 c1                	mov    %al,%cl
  802acd:	d3 e2                	shl    %cl,%edx
  802acf:	89 d0                	mov    %edx,%eax
  802ad1:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  802ad4:	72 08                	jb     802ade <realloc_block+0x42>
			needed_level=i;
  802ad6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ad9:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802adc:	eb 09                	jmp    802ae7 <realloc_block+0x4b>
	//panic("realloc_block() Not implemented yet");
	uint32 address = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
	uint32 real_size= newSize+META_DATA_SIZE;
	int needed_level;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  802ade:	ff 45 f0             	incl   -0x10(%ebp)
  802ae1:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802ae5:	7e dc                	jle    802ac3 <realloc_block+0x27>
		if(BLOCK_SIZE(i)>=real_size){
			needed_level=i;
			break;
		}
	}
	if(needed_level<=cur->level){
  802ae7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802aea:	8a 00                	mov    (%eax),%al
  802aec:	0f b6 c0             	movzbl %al,%eax
  802aef:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802af2:	0f 8c 0b 01 00 00    	jl     802c03 <realloc_block+0x167>
		while(cur->level>needed_level){
  802af8:	e9 ed 00 00 00       	jmp    802bea <realloc_block+0x14e>
			uint32 baddress= (address^BLOCK_SIZE(((cur->level)-1)));
  802afd:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802b00:	8a 00                	mov    (%eax),%al
  802b02:	0f b6 c0             	movzbl %al,%eax
  802b05:	48                   	dec    %eax
  802b06:	ba 01 00 00 00       	mov    $0x1,%edx
  802b0b:	88 c1                	mov    %al,%cl
  802b0d:	d3 e2                	shl    %cl,%edx
  802b0f:	89 d0                	mov    %edx,%eax
  802b11:	33 45 e4             	xor    -0x1c(%ebp),%eax
  802b14:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)baddress;
  802b17:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802b1a:	89 45 d4             	mov    %eax,-0x2c(%ebp)
			cur->level--;
  802b1d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802b20:	8a 00                	mov    (%eax),%al
  802b22:	8d 50 ff             	lea    -0x1(%eax),%edx
  802b25:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802b28:	88 10                	mov    %dl,(%eax)
			buddy->level=cur->level;
  802b2a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802b2d:	8a 10                	mov    (%eax),%dl
  802b2f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b32:	88 10                	mov    %dl,(%eax)
			buddy->is_free=1;
  802b34:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b37:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
  802b3b:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802b3f:	75 17                	jne    802b58 <realloc_block+0xbc>
  802b41:	83 ec 04             	sub    $0x4,%esp
  802b44:	68 5c 39 80 00       	push   $0x80395c
  802b49:	68 ae 00 00 00       	push   $0xae
  802b4e:	68 7f 39 80 00       	push   $0x80397f
  802b53:	e8 00 03 00 00       	call   802e58 <_panic>
  802b58:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b5b:	8a 00                	mov    (%eax),%al
  802b5d:	0f b6 c0             	movzbl %al,%eax
  802b60:	c1 e0 04             	shl    $0x4,%eax
  802b63:	05 60 40 80 00       	add    $0x804060,%eax
  802b68:	8b 10                	mov    (%eax),%edx
  802b6a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b6d:	89 50 02             	mov    %edx,0x2(%eax)
  802b70:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b73:	8b 40 02             	mov    0x2(%eax),%eax
  802b76:	85 c0                	test   %eax,%eax
  802b78:	74 1a                	je     802b94 <realloc_block+0xf8>
  802b7a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b7d:	8a 00                	mov    (%eax),%al
  802b7f:	0f b6 c0             	movzbl %al,%eax
  802b82:	c1 e0 04             	shl    $0x4,%eax
  802b85:	05 60 40 80 00       	add    $0x804060,%eax
  802b8a:	8b 00                	mov    (%eax),%eax
  802b8c:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802b8f:	89 50 06             	mov    %edx,0x6(%eax)
  802b92:	eb 16                	jmp    802baa <realloc_block+0x10e>
  802b94:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b97:	8a 00                	mov    (%eax),%al
  802b99:	0f b6 c0             	movzbl %al,%eax
  802b9c:	c1 e0 04             	shl    $0x4,%eax
  802b9f:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802ba5:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ba8:	89 02                	mov    %eax,(%edx)
  802baa:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bad:	8a 00                	mov    (%eax),%al
  802baf:	0f b6 c0             	movzbl %al,%eax
  802bb2:	c1 e0 04             	shl    $0x4,%eax
  802bb5:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802bbb:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bbe:	89 02                	mov    %eax,(%edx)
  802bc0:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bc3:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802bca:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bcd:	8a 00                	mov    (%eax),%al
  802bcf:	0f b6 c0             	movzbl %al,%eax
  802bd2:	89 c2                	mov    %eax,%edx
  802bd4:	c1 e2 04             	shl    $0x4,%edx
  802bd7:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802bdd:	8b 12                	mov    (%edx),%edx
  802bdf:	42                   	inc    %edx
  802be0:	c1 e0 04             	shl    $0x4,%eax
  802be3:	05 6c 40 80 00       	add    $0x80406c,%eax
  802be8:	89 10                	mov    %edx,(%eax)
			needed_level=i;
			break;
		}
	}
	if(needed_level<=cur->level){
		while(cur->level>needed_level){
  802bea:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802bed:	8a 00                	mov    (%eax),%al
  802bef:	0f b6 c0             	movzbl %al,%eax
  802bf2:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802bf5:	0f 8f 02 ff ff ff    	jg     802afd <realloc_block+0x61>
			cur->level--;
			buddy->level=cur->level;
			buddy->is_free=1;
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
		}
		return va;
  802bfb:	8b 45 08             	mov    0x8(%ebp),%eax
  802bfe:	e9 11 02 00 00       	jmp    802e14 <realloc_block+0x378>
	}
	uint32 check_address=address;
  802c03:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802c06:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int check_level=cur->level;
  802c09:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802c0c:	8a 00                	mov    (%eax),%al
  802c0e:	0f b6 c0             	movzbl %al,%eax
  802c11:	89 45 e8             	mov    %eax,-0x18(%ebp)
	while(check_level<needed_level){
  802c14:	eb 42                	jmp    802c58 <realloc_block+0x1bc>
		uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  802c16:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802c19:	ba 01 00 00 00       	mov    $0x1,%edx
  802c1e:	88 c1                	mov    %al,%cl
  802c20:	d3 e2                	shl    %cl,%edx
  802c22:	89 d0                	mov    %edx,%eax
  802c24:	33 45 ec             	xor    -0x14(%ebp),%eax
  802c27:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  802c2a:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802c2d:	89 45 cc             	mov    %eax,-0x34(%ebp)
		if(buddy->is_free==1 && buddy->level==check_level){
  802c30:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802c33:	8a 40 01             	mov    0x1(%eax),%al
  802c36:	3c 01                	cmp    $0x1,%al
  802c38:	75 26                	jne    802c60 <realloc_block+0x1c4>
  802c3a:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802c3d:	8a 00                	mov    (%eax),%al
  802c3f:	0f b6 c0             	movzbl %al,%eax
  802c42:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  802c45:	75 19                	jne    802c60 <realloc_block+0x1c4>
			if(buddy_address<check_address) check_address=buddy_address;
  802c47:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802c4a:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802c4d:	73 06                	jae    802c55 <realloc_block+0x1b9>
  802c4f:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802c52:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  802c55:	ff 45 e8             	incl   -0x18(%ebp)
		}
		return va;
	}
	uint32 check_address=address;
	int check_level=cur->level;
	while(check_level<needed_level){
  802c58:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802c5b:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802c5e:	7c b6                	jl     802c16 <realloc_block+0x17a>
			check_level++;
		}
		else break;

	}
	if(check_level==needed_level){
  802c60:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802c63:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802c66:	0f 85 56 01 00 00    	jne    802dc2 <realloc_block+0x326>
		check_address=address;
  802c6c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802c6f:	89 45 ec             	mov    %eax,-0x14(%ebp)
		check_level=cur->level;
  802c72:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802c75:	8a 00                	mov    (%eax),%al
  802c77:	0f b6 c0             	movzbl %al,%eax
  802c7a:	89 45 e8             	mov    %eax,-0x18(%ebp)
		while(check_level<needed_level){
  802c7d:	e9 e4 00 00 00       	jmp    802d66 <realloc_block+0x2ca>
			uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  802c82:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802c85:	ba 01 00 00 00       	mov    $0x1,%edx
  802c8a:	88 c1                	mov    %al,%cl
  802c8c:	d3 e2                	shl    %cl,%edx
  802c8e:	89 d0                	mov    %edx,%eax
  802c90:	33 45 ec             	xor    -0x14(%ebp),%eax
  802c93:	89 45 c8             	mov    %eax,-0x38(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  802c96:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c99:	89 45 c4             	mov    %eax,-0x3c(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  802c9c:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  802ca0:	75 17                	jne    802cb9 <realloc_block+0x21d>
  802ca2:	83 ec 04             	sub    $0x4,%esp
  802ca5:	68 97 39 80 00       	push   $0x803997
  802caa:	68 c4 00 00 00       	push   $0xc4
  802caf:	68 7f 39 80 00       	push   $0x80397f
  802cb4:	e8 9f 01 00 00       	call   802e58 <_panic>
  802cb9:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802cbc:	8b 40 02             	mov    0x2(%eax),%eax
  802cbf:	85 c0                	test   %eax,%eax
  802cc1:	74 11                	je     802cd4 <realloc_block+0x238>
  802cc3:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802cc6:	8b 40 02             	mov    0x2(%eax),%eax
  802cc9:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802ccc:	8b 52 06             	mov    0x6(%edx),%edx
  802ccf:	89 50 06             	mov    %edx,0x6(%eax)
  802cd2:	eb 19                	jmp    802ced <realloc_block+0x251>
  802cd4:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802cd7:	8a 00                	mov    (%eax),%al
  802cd9:	0f b6 d0             	movzbl %al,%edx
  802cdc:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802cdf:	8b 40 06             	mov    0x6(%eax),%eax
  802ce2:	c1 e2 04             	shl    $0x4,%edx
  802ce5:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802ceb:	89 02                	mov    %eax,(%edx)
  802ced:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802cf0:	8b 40 06             	mov    0x6(%eax),%eax
  802cf3:	85 c0                	test   %eax,%eax
  802cf5:	74 11                	je     802d08 <realloc_block+0x26c>
  802cf7:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802cfa:	8b 40 06             	mov    0x6(%eax),%eax
  802cfd:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802d00:	8b 52 02             	mov    0x2(%edx),%edx
  802d03:	89 50 02             	mov    %edx,0x2(%eax)
  802d06:	eb 19                	jmp    802d21 <realloc_block+0x285>
  802d08:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d0b:	8a 00                	mov    (%eax),%al
  802d0d:	0f b6 d0             	movzbl %al,%edx
  802d10:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d13:	8b 40 02             	mov    0x2(%eax),%eax
  802d16:	c1 e2 04             	shl    $0x4,%edx
  802d19:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802d1f:	89 02                	mov    %eax,(%edx)
  802d21:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d24:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802d2b:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d2e:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802d35:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d38:	8a 00                	mov    (%eax),%al
  802d3a:	0f b6 c0             	movzbl %al,%eax
  802d3d:	89 c2                	mov    %eax,%edx
  802d3f:	c1 e2 04             	shl    $0x4,%edx
  802d42:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802d48:	8b 12                	mov    (%edx),%edx
  802d4a:	4a                   	dec    %edx
  802d4b:	c1 e0 04             	shl    $0x4,%eax
  802d4e:	05 6c 40 80 00       	add    $0x80406c,%eax
  802d53:	89 10                	mov    %edx,(%eax)
			if(buddy_address<check_address) check_address=buddy_address;
  802d55:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d58:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802d5b:	73 06                	jae    802d63 <realloc_block+0x2c7>
  802d5d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d60:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  802d63:	ff 45 e8             	incl   -0x18(%ebp)

	}
	if(check_level==needed_level){
		check_address=address;
		check_level=cur->level;
		while(check_level<needed_level){
  802d66:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802d69:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802d6c:	0f 8c 10 ff ff ff    	jl     802c82 <realloc_block+0x1e6>
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
			if(buddy_address<check_address) check_address=buddy_address;
			check_level++;
		}
		void *ret_address= (void *)(check_address+META_DATA_SIZE);
  802d72:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d75:	83 c0 0a             	add    $0xa,%eax
  802d78:	89 45 c0             	mov    %eax,-0x40(%ebp)
		if(va!=ret_address) memmove(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  802d7b:	8b 45 08             	mov    0x8(%ebp),%eax
  802d7e:	3b 45 c0             	cmp    -0x40(%ebp),%eax
  802d81:	74 23                	je     802da6 <realloc_block+0x30a>
  802d83:	83 ec 0c             	sub    $0xc,%esp
  802d86:	ff 75 08             	pushl  0x8(%ebp)
  802d89:	e8 09 f6 ff ff       	call   802397 <get_block_size>
  802d8e:	83 c4 10             	add    $0x10,%esp
  802d91:	83 e8 0a             	sub    $0xa,%eax
  802d94:	83 ec 04             	sub    $0x4,%esp
  802d97:	50                   	push   %eax
  802d98:	ff 75 08             	pushl  0x8(%ebp)
  802d9b:	ff 75 c0             	pushl  -0x40(%ebp)
  802d9e:	e8 1b e3 ff ff       	call   8010be <memmove>
  802da3:	83 c4 10             	add    $0x10,%esp
		struct BlockMetaData *final = (struct BlockMetaData *) check_address;
  802da6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802da9:	89 45 bc             	mov    %eax,-0x44(%ebp)
		final->level=needed_level;
  802dac:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802daf:	88 c2                	mov    %al,%dl
  802db1:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802db4:	88 10                	mov    %dl,(%eax)
		final->is_free=0;
  802db6:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802db9:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		return ret_address;
  802dbd:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802dc0:	eb 52                	jmp    802e14 <realloc_block+0x378>
	}
	void *ret_address=alloc_block(newSize);
  802dc2:	83 ec 0c             	sub    $0xc,%esp
  802dc5:	ff 75 0c             	pushl  0xc(%ebp)
  802dc8:	e8 fa f5 ff ff       	call   8023c7 <alloc_block>
  802dcd:	83 c4 10             	add    $0x10,%esp
  802dd0:	89 45 b8             	mov    %eax,-0x48(%ebp)
	if(ret_address!=NULL){
  802dd3:	83 7d b8 00          	cmpl   $0x0,-0x48(%ebp)
  802dd7:	74 36                	je     802e0f <realloc_block+0x373>
		memcpy(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  802dd9:	83 ec 0c             	sub    $0xc,%esp
  802ddc:	ff 75 08             	pushl  0x8(%ebp)
  802ddf:	e8 b3 f5 ff ff       	call   802397 <get_block_size>
  802de4:	83 c4 10             	add    $0x10,%esp
  802de7:	83 e8 0a             	sub    $0xa,%eax
  802dea:	83 ec 04             	sub    $0x4,%esp
  802ded:	50                   	push   %eax
  802dee:	ff 75 08             	pushl  0x8(%ebp)
  802df1:	ff 75 b8             	pushl  -0x48(%ebp)
  802df4:	e8 4d e2 ff ff       	call   801046 <memcpy>
  802df9:	83 c4 10             	add    $0x10,%esp
		free_block(va);
  802dfc:	83 ec 0c             	sub    $0xc,%esp
  802dff:	ff 75 08             	pushl  0x8(%ebp)
  802e02:	e8 76 fa ff ff       	call   80287d <free_block>
  802e07:	83 c4 10             	add    $0x10,%esp
		return ret_address;
  802e0a:	8b 45 b8             	mov    -0x48(%ebp),%eax
  802e0d:	eb 05                	jmp    802e14 <realloc_block+0x378>
	}
	return NULL;
  802e0f:	b8 00 00 00 00       	mov    $0x0,%eax

}
  802e14:	c9                   	leave  
  802e15:	c3                   	ret    

00802e16 <cputchar>:
#include <inc/lib.h>


void
cputchar(int ch)
{
  802e16:	55                   	push   %ebp
  802e17:	89 e5                	mov    %esp,%ebp
  802e19:	83 ec 18             	sub    $0x18,%esp
	char c = ch;
  802e1c:	8b 45 08             	mov    0x8(%ebp),%eax
  802e1f:	88 45 f7             	mov    %al,-0x9(%ebp)

	// Unlike standard Unix's putchar,
	// the cputchar function _always_ outputs to the system console.
	//sys_cputs(&c, 1);

	sys_cputc(c);
  802e22:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  802e26:	83 ec 0c             	sub    $0xc,%esp
  802e29:	50                   	push   %eax
  802e2a:	e8 22 f1 ff ff       	call   801f51 <sys_cputc>
  802e2f:	83 c4 10             	add    $0x10,%esp
}
  802e32:	90                   	nop
  802e33:	c9                   	leave  
  802e34:	c3                   	ret    

00802e35 <getchar>:


int
getchar(void)
{
  802e35:	55                   	push   %ebp
  802e36:	89 e5                	mov    %esp,%ebp
  802e38:	83 ec 18             	sub    $0x18,%esp
	int c;
	while ((c = sys_cgetc()) == 0);
  802e3b:	e8 b0 ef ff ff       	call   801df0 <sys_cgetc>
  802e40:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802e43:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802e47:	74 f2                	je     802e3b <getchar+0x6>
	return c;
  802e49:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  802e4c:	c9                   	leave  
  802e4d:	c3                   	ret    

00802e4e <iscons>:

int iscons(int fdnum)
{
  802e4e:	55                   	push   %ebp
  802e4f:	89 e5                	mov    %esp,%ebp
	// used by readline
	return 1;
  802e51:	b8 01 00 00 00       	mov    $0x1,%eax
}
  802e56:	5d                   	pop    %ebp
  802e57:	c3                   	ret    

00802e58 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  802e58:	55                   	push   %ebp
  802e59:	89 e5                	mov    %esp,%ebp
  802e5b:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  802e5e:	8d 45 10             	lea    0x10(%ebp),%eax
  802e61:	83 c0 04             	add    $0x4,%eax
  802e64:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  802e67:	a1 b4 41 a0 00       	mov    0xa041b4,%eax
  802e6c:	85 c0                	test   %eax,%eax
  802e6e:	74 16                	je     802e86 <_panic+0x2e>
		cprintf("%s: ", argv0);
  802e70:	a1 b4 41 a0 00       	mov    0xa041b4,%eax
  802e75:	83 ec 08             	sub    $0x8,%esp
  802e78:	50                   	push   %eax
  802e79:	68 b8 39 80 00       	push   $0x8039b8
  802e7e:	e8 51 d6 ff ff       	call   8004d4 <cprintf>
  802e83:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  802e86:	a1 04 40 80 00       	mov    0x804004,%eax
  802e8b:	83 ec 0c             	sub    $0xc,%esp
  802e8e:	ff 75 0c             	pushl  0xc(%ebp)
  802e91:	ff 75 08             	pushl  0x8(%ebp)
  802e94:	50                   	push   %eax
  802e95:	68 c0 39 80 00       	push   $0x8039c0
  802e9a:	6a 74                	push   $0x74
  802e9c:	e8 60 d6 ff ff       	call   800501 <cprintf_colored>
  802ea1:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  802ea4:	8b 45 10             	mov    0x10(%ebp),%eax
  802ea7:	83 ec 08             	sub    $0x8,%esp
  802eaa:	ff 75 f4             	pushl  -0xc(%ebp)
  802ead:	50                   	push   %eax
  802eae:	e8 b2 d5 ff ff       	call   800465 <vcprintf>
  802eb3:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  802eb6:	83 ec 08             	sub    $0x8,%esp
  802eb9:	6a 00                	push   $0x0
  802ebb:	68 e8 39 80 00       	push   $0x8039e8
  802ec0:	e8 a0 d5 ff ff       	call   800465 <vcprintf>
  802ec5:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  802ec8:	e8 19 d5 ff ff       	call   8003e6 <exit>

	// should not return here
	while (1) ;
  802ecd:	eb fe                	jmp    802ecd <_panic+0x75>

00802ecf <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  802ecf:	55                   	push   %ebp
  802ed0:	89 e5                	mov    %esp,%ebp
  802ed2:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  802ed5:	a1 20 40 80 00       	mov    0x804020,%eax
  802eda:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  802ee0:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ee3:	39 c2                	cmp    %eax,%edx
  802ee5:	74 14                	je     802efb <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  802ee7:	83 ec 04             	sub    $0x4,%esp
  802eea:	68 ec 39 80 00       	push   $0x8039ec
  802eef:	6a 26                	push   $0x26
  802ef1:	68 38 3a 80 00       	push   $0x803a38
  802ef6:	e8 5d ff ff ff       	call   802e58 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  802efb:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  802f02:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  802f09:	e9 c5 00 00 00       	jmp    802fd3 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  802f0e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f11:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802f18:	8b 45 08             	mov    0x8(%ebp),%eax
  802f1b:	01 d0                	add    %edx,%eax
  802f1d:	8b 00                	mov    (%eax),%eax
  802f1f:	85 c0                	test   %eax,%eax
  802f21:	75 08                	jne    802f2b <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  802f23:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  802f26:	e9 a5 00 00 00       	jmp    802fd0 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  802f2b:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802f32:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  802f39:	eb 69                	jmp    802fa4 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  802f3b:	a1 20 40 80 00       	mov    0x804020,%eax
  802f40:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  802f46:	8b 55 e8             	mov    -0x18(%ebp),%edx
  802f49:	89 d0                	mov    %edx,%eax
  802f4b:	01 c0                	add    %eax,%eax
  802f4d:	01 d0                	add    %edx,%eax
  802f4f:	c1 e0 03             	shl    $0x3,%eax
  802f52:	01 c8                	add    %ecx,%eax
  802f54:	8a 40 04             	mov    0x4(%eax),%al
  802f57:	84 c0                	test   %al,%al
  802f59:	75 46                	jne    802fa1 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  802f5b:	a1 20 40 80 00       	mov    0x804020,%eax
  802f60:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  802f66:	8b 55 e8             	mov    -0x18(%ebp),%edx
  802f69:	89 d0                	mov    %edx,%eax
  802f6b:	01 c0                	add    %eax,%eax
  802f6d:	01 d0                	add    %edx,%eax
  802f6f:	c1 e0 03             	shl    $0x3,%eax
  802f72:	01 c8                	add    %ecx,%eax
  802f74:	8b 00                	mov    (%eax),%eax
  802f76:	89 45 dc             	mov    %eax,-0x24(%ebp)
  802f79:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802f7c:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  802f81:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  802f83:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f86:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  802f8d:	8b 45 08             	mov    0x8(%ebp),%eax
  802f90:	01 c8                	add    %ecx,%eax
  802f92:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  802f94:	39 c2                	cmp    %eax,%edx
  802f96:	75 09                	jne    802fa1 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  802f98:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  802f9f:	eb 15                	jmp    802fb6 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802fa1:	ff 45 e8             	incl   -0x18(%ebp)
  802fa4:	a1 20 40 80 00       	mov    0x804020,%eax
  802fa9:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  802faf:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802fb2:	39 c2                	cmp    %eax,%edx
  802fb4:	77 85                	ja     802f3b <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  802fb6:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  802fba:	75 14                	jne    802fd0 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  802fbc:	83 ec 04             	sub    $0x4,%esp
  802fbf:	68 44 3a 80 00       	push   $0x803a44
  802fc4:	6a 3a                	push   $0x3a
  802fc6:	68 38 3a 80 00       	push   $0x803a38
  802fcb:	e8 88 fe ff ff       	call   802e58 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  802fd0:	ff 45 f0             	incl   -0x10(%ebp)
  802fd3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fd6:	3b 45 0c             	cmp    0xc(%ebp),%eax
  802fd9:	0f 8c 2f ff ff ff    	jl     802f0e <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  802fdf:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802fe6:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  802fed:	eb 26                	jmp    803015 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  802fef:	a1 20 40 80 00       	mov    0x804020,%eax
  802ff4:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  802ffa:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802ffd:	89 d0                	mov    %edx,%eax
  802fff:	01 c0                	add    %eax,%eax
  803001:	01 d0                	add    %edx,%eax
  803003:	c1 e0 03             	shl    $0x3,%eax
  803006:	01 c8                	add    %ecx,%eax
  803008:	8a 40 04             	mov    0x4(%eax),%al
  80300b:	3c 01                	cmp    $0x1,%al
  80300d:	75 03                	jne    803012 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  80300f:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  803012:	ff 45 e0             	incl   -0x20(%ebp)
  803015:	a1 20 40 80 00       	mov    0x804020,%eax
  80301a:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  803020:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803023:	39 c2                	cmp    %eax,%edx
  803025:	77 c8                	ja     802fef <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  803027:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80302a:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  80302d:	74 14                	je     803043 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  80302f:	83 ec 04             	sub    $0x4,%esp
  803032:	68 98 3a 80 00       	push   $0x803a98
  803037:	6a 44                	push   $0x44
  803039:	68 38 3a 80 00       	push   $0x803a38
  80303e:	e8 15 fe ff ff       	call   802e58 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  803043:	90                   	nop
  803044:	c9                   	leave  
  803045:	c3                   	ret    
  803046:	66 90                	xchg   %ax,%ax

00803048 <__udivdi3>:
  803048:	55                   	push   %ebp
  803049:	57                   	push   %edi
  80304a:	56                   	push   %esi
  80304b:	53                   	push   %ebx
  80304c:	83 ec 1c             	sub    $0x1c,%esp
  80304f:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  803053:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  803057:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80305b:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  80305f:	89 ca                	mov    %ecx,%edx
  803061:	89 f8                	mov    %edi,%eax
  803063:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  803067:	85 f6                	test   %esi,%esi
  803069:	75 2d                	jne    803098 <__udivdi3+0x50>
  80306b:	39 cf                	cmp    %ecx,%edi
  80306d:	77 65                	ja     8030d4 <__udivdi3+0x8c>
  80306f:	89 fd                	mov    %edi,%ebp
  803071:	85 ff                	test   %edi,%edi
  803073:	75 0b                	jne    803080 <__udivdi3+0x38>
  803075:	b8 01 00 00 00       	mov    $0x1,%eax
  80307a:	31 d2                	xor    %edx,%edx
  80307c:	f7 f7                	div    %edi
  80307e:	89 c5                	mov    %eax,%ebp
  803080:	31 d2                	xor    %edx,%edx
  803082:	89 c8                	mov    %ecx,%eax
  803084:	f7 f5                	div    %ebp
  803086:	89 c1                	mov    %eax,%ecx
  803088:	89 d8                	mov    %ebx,%eax
  80308a:	f7 f5                	div    %ebp
  80308c:	89 cf                	mov    %ecx,%edi
  80308e:	89 fa                	mov    %edi,%edx
  803090:	83 c4 1c             	add    $0x1c,%esp
  803093:	5b                   	pop    %ebx
  803094:	5e                   	pop    %esi
  803095:	5f                   	pop    %edi
  803096:	5d                   	pop    %ebp
  803097:	c3                   	ret    
  803098:	39 ce                	cmp    %ecx,%esi
  80309a:	77 28                	ja     8030c4 <__udivdi3+0x7c>
  80309c:	0f bd fe             	bsr    %esi,%edi
  80309f:	83 f7 1f             	xor    $0x1f,%edi
  8030a2:	75 40                	jne    8030e4 <__udivdi3+0x9c>
  8030a4:	39 ce                	cmp    %ecx,%esi
  8030a6:	72 0a                	jb     8030b2 <__udivdi3+0x6a>
  8030a8:	3b 44 24 08          	cmp    0x8(%esp),%eax
  8030ac:	0f 87 9e 00 00 00    	ja     803150 <__udivdi3+0x108>
  8030b2:	b8 01 00 00 00       	mov    $0x1,%eax
  8030b7:	89 fa                	mov    %edi,%edx
  8030b9:	83 c4 1c             	add    $0x1c,%esp
  8030bc:	5b                   	pop    %ebx
  8030bd:	5e                   	pop    %esi
  8030be:	5f                   	pop    %edi
  8030bf:	5d                   	pop    %ebp
  8030c0:	c3                   	ret    
  8030c1:	8d 76 00             	lea    0x0(%esi),%esi
  8030c4:	31 ff                	xor    %edi,%edi
  8030c6:	31 c0                	xor    %eax,%eax
  8030c8:	89 fa                	mov    %edi,%edx
  8030ca:	83 c4 1c             	add    $0x1c,%esp
  8030cd:	5b                   	pop    %ebx
  8030ce:	5e                   	pop    %esi
  8030cf:	5f                   	pop    %edi
  8030d0:	5d                   	pop    %ebp
  8030d1:	c3                   	ret    
  8030d2:	66 90                	xchg   %ax,%ax
  8030d4:	89 d8                	mov    %ebx,%eax
  8030d6:	f7 f7                	div    %edi
  8030d8:	31 ff                	xor    %edi,%edi
  8030da:	89 fa                	mov    %edi,%edx
  8030dc:	83 c4 1c             	add    $0x1c,%esp
  8030df:	5b                   	pop    %ebx
  8030e0:	5e                   	pop    %esi
  8030e1:	5f                   	pop    %edi
  8030e2:	5d                   	pop    %ebp
  8030e3:	c3                   	ret    
  8030e4:	bd 20 00 00 00       	mov    $0x20,%ebp
  8030e9:	89 eb                	mov    %ebp,%ebx
  8030eb:	29 fb                	sub    %edi,%ebx
  8030ed:	89 f9                	mov    %edi,%ecx
  8030ef:	d3 e6                	shl    %cl,%esi
  8030f1:	89 c5                	mov    %eax,%ebp
  8030f3:	88 d9                	mov    %bl,%cl
  8030f5:	d3 ed                	shr    %cl,%ebp
  8030f7:	89 e9                	mov    %ebp,%ecx
  8030f9:	09 f1                	or     %esi,%ecx
  8030fb:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  8030ff:	89 f9                	mov    %edi,%ecx
  803101:	d3 e0                	shl    %cl,%eax
  803103:	89 c5                	mov    %eax,%ebp
  803105:	89 d6                	mov    %edx,%esi
  803107:	88 d9                	mov    %bl,%cl
  803109:	d3 ee                	shr    %cl,%esi
  80310b:	89 f9                	mov    %edi,%ecx
  80310d:	d3 e2                	shl    %cl,%edx
  80310f:	8b 44 24 08          	mov    0x8(%esp),%eax
  803113:	88 d9                	mov    %bl,%cl
  803115:	d3 e8                	shr    %cl,%eax
  803117:	09 c2                	or     %eax,%edx
  803119:	89 d0                	mov    %edx,%eax
  80311b:	89 f2                	mov    %esi,%edx
  80311d:	f7 74 24 0c          	divl   0xc(%esp)
  803121:	89 d6                	mov    %edx,%esi
  803123:	89 c3                	mov    %eax,%ebx
  803125:	f7 e5                	mul    %ebp
  803127:	39 d6                	cmp    %edx,%esi
  803129:	72 19                	jb     803144 <__udivdi3+0xfc>
  80312b:	74 0b                	je     803138 <__udivdi3+0xf0>
  80312d:	89 d8                	mov    %ebx,%eax
  80312f:	31 ff                	xor    %edi,%edi
  803131:	e9 58 ff ff ff       	jmp    80308e <__udivdi3+0x46>
  803136:	66 90                	xchg   %ax,%ax
  803138:	8b 54 24 08          	mov    0x8(%esp),%edx
  80313c:	89 f9                	mov    %edi,%ecx
  80313e:	d3 e2                	shl    %cl,%edx
  803140:	39 c2                	cmp    %eax,%edx
  803142:	73 e9                	jae    80312d <__udivdi3+0xe5>
  803144:	8d 43 ff             	lea    -0x1(%ebx),%eax
  803147:	31 ff                	xor    %edi,%edi
  803149:	e9 40 ff ff ff       	jmp    80308e <__udivdi3+0x46>
  80314e:	66 90                	xchg   %ax,%ax
  803150:	31 c0                	xor    %eax,%eax
  803152:	e9 37 ff ff ff       	jmp    80308e <__udivdi3+0x46>
  803157:	90                   	nop

00803158 <__umoddi3>:
  803158:	55                   	push   %ebp
  803159:	57                   	push   %edi
  80315a:	56                   	push   %esi
  80315b:	53                   	push   %ebx
  80315c:	83 ec 1c             	sub    $0x1c,%esp
  80315f:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  803163:	8b 74 24 34          	mov    0x34(%esp),%esi
  803167:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80316b:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  80316f:	89 44 24 0c          	mov    %eax,0xc(%esp)
  803173:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  803177:	89 f3                	mov    %esi,%ebx
  803179:	89 fa                	mov    %edi,%edx
  80317b:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80317f:	89 34 24             	mov    %esi,(%esp)
  803182:	85 c0                	test   %eax,%eax
  803184:	75 1a                	jne    8031a0 <__umoddi3+0x48>
  803186:	39 f7                	cmp    %esi,%edi
  803188:	0f 86 a2 00 00 00    	jbe    803230 <__umoddi3+0xd8>
  80318e:	89 c8                	mov    %ecx,%eax
  803190:	89 f2                	mov    %esi,%edx
  803192:	f7 f7                	div    %edi
  803194:	89 d0                	mov    %edx,%eax
  803196:	31 d2                	xor    %edx,%edx
  803198:	83 c4 1c             	add    $0x1c,%esp
  80319b:	5b                   	pop    %ebx
  80319c:	5e                   	pop    %esi
  80319d:	5f                   	pop    %edi
  80319e:	5d                   	pop    %ebp
  80319f:	c3                   	ret    
  8031a0:	39 f0                	cmp    %esi,%eax
  8031a2:	0f 87 ac 00 00 00    	ja     803254 <__umoddi3+0xfc>
  8031a8:	0f bd e8             	bsr    %eax,%ebp
  8031ab:	83 f5 1f             	xor    $0x1f,%ebp
  8031ae:	0f 84 ac 00 00 00    	je     803260 <__umoddi3+0x108>
  8031b4:	bf 20 00 00 00       	mov    $0x20,%edi
  8031b9:	29 ef                	sub    %ebp,%edi
  8031bb:	89 fe                	mov    %edi,%esi
  8031bd:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  8031c1:	89 e9                	mov    %ebp,%ecx
  8031c3:	d3 e0                	shl    %cl,%eax
  8031c5:	89 d7                	mov    %edx,%edi
  8031c7:	89 f1                	mov    %esi,%ecx
  8031c9:	d3 ef                	shr    %cl,%edi
  8031cb:	09 c7                	or     %eax,%edi
  8031cd:	89 e9                	mov    %ebp,%ecx
  8031cf:	d3 e2                	shl    %cl,%edx
  8031d1:	89 14 24             	mov    %edx,(%esp)
  8031d4:	89 d8                	mov    %ebx,%eax
  8031d6:	d3 e0                	shl    %cl,%eax
  8031d8:	89 c2                	mov    %eax,%edx
  8031da:	8b 44 24 08          	mov    0x8(%esp),%eax
  8031de:	d3 e0                	shl    %cl,%eax
  8031e0:	89 44 24 04          	mov    %eax,0x4(%esp)
  8031e4:	8b 44 24 08          	mov    0x8(%esp),%eax
  8031e8:	89 f1                	mov    %esi,%ecx
  8031ea:	d3 e8                	shr    %cl,%eax
  8031ec:	09 d0                	or     %edx,%eax
  8031ee:	d3 eb                	shr    %cl,%ebx
  8031f0:	89 da                	mov    %ebx,%edx
  8031f2:	f7 f7                	div    %edi
  8031f4:	89 d3                	mov    %edx,%ebx
  8031f6:	f7 24 24             	mull   (%esp)
  8031f9:	89 c6                	mov    %eax,%esi
  8031fb:	89 d1                	mov    %edx,%ecx
  8031fd:	39 d3                	cmp    %edx,%ebx
  8031ff:	0f 82 87 00 00 00    	jb     80328c <__umoddi3+0x134>
  803205:	0f 84 91 00 00 00    	je     80329c <__umoddi3+0x144>
  80320b:	8b 54 24 04          	mov    0x4(%esp),%edx
  80320f:	29 f2                	sub    %esi,%edx
  803211:	19 cb                	sbb    %ecx,%ebx
  803213:	89 d8                	mov    %ebx,%eax
  803215:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  803219:	d3 e0                	shl    %cl,%eax
  80321b:	89 e9                	mov    %ebp,%ecx
  80321d:	d3 ea                	shr    %cl,%edx
  80321f:	09 d0                	or     %edx,%eax
  803221:	89 e9                	mov    %ebp,%ecx
  803223:	d3 eb                	shr    %cl,%ebx
  803225:	89 da                	mov    %ebx,%edx
  803227:	83 c4 1c             	add    $0x1c,%esp
  80322a:	5b                   	pop    %ebx
  80322b:	5e                   	pop    %esi
  80322c:	5f                   	pop    %edi
  80322d:	5d                   	pop    %ebp
  80322e:	c3                   	ret    
  80322f:	90                   	nop
  803230:	89 fd                	mov    %edi,%ebp
  803232:	85 ff                	test   %edi,%edi
  803234:	75 0b                	jne    803241 <__umoddi3+0xe9>
  803236:	b8 01 00 00 00       	mov    $0x1,%eax
  80323b:	31 d2                	xor    %edx,%edx
  80323d:	f7 f7                	div    %edi
  80323f:	89 c5                	mov    %eax,%ebp
  803241:	89 f0                	mov    %esi,%eax
  803243:	31 d2                	xor    %edx,%edx
  803245:	f7 f5                	div    %ebp
  803247:	89 c8                	mov    %ecx,%eax
  803249:	f7 f5                	div    %ebp
  80324b:	89 d0                	mov    %edx,%eax
  80324d:	e9 44 ff ff ff       	jmp    803196 <__umoddi3+0x3e>
  803252:	66 90                	xchg   %ax,%ax
  803254:	89 c8                	mov    %ecx,%eax
  803256:	89 f2                	mov    %esi,%edx
  803258:	83 c4 1c             	add    $0x1c,%esp
  80325b:	5b                   	pop    %ebx
  80325c:	5e                   	pop    %esi
  80325d:	5f                   	pop    %edi
  80325e:	5d                   	pop    %ebp
  80325f:	c3                   	ret    
  803260:	3b 04 24             	cmp    (%esp),%eax
  803263:	72 06                	jb     80326b <__umoddi3+0x113>
  803265:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  803269:	77 0f                	ja     80327a <__umoddi3+0x122>
  80326b:	89 f2                	mov    %esi,%edx
  80326d:	29 f9                	sub    %edi,%ecx
  80326f:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  803273:	89 14 24             	mov    %edx,(%esp)
  803276:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80327a:	8b 44 24 04          	mov    0x4(%esp),%eax
  80327e:	8b 14 24             	mov    (%esp),%edx
  803281:	83 c4 1c             	add    $0x1c,%esp
  803284:	5b                   	pop    %ebx
  803285:	5e                   	pop    %esi
  803286:	5f                   	pop    %edi
  803287:	5d                   	pop    %ebp
  803288:	c3                   	ret    
  803289:	8d 76 00             	lea    0x0(%esi),%esi
  80328c:	2b 04 24             	sub    (%esp),%eax
  80328f:	19 fa                	sbb    %edi,%edx
  803291:	89 d1                	mov    %edx,%ecx
  803293:	89 c6                	mov    %eax,%esi
  803295:	e9 71 ff ff ff       	jmp    80320b <__umoddi3+0xb3>
  80329a:	66 90                	xchg   %ax,%ax
  80329c:	39 44 24 04          	cmp    %eax,0x4(%esp)
  8032a0:	72 ea                	jb     80328c <__umoddi3+0x134>
  8032a2:	89 d9                	mov    %ebx,%ecx
  8032a4:	e9 62 ff ff ff       	jmp    80320b <__umoddi3+0xb3>
