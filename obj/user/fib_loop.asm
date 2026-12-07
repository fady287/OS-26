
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
  800052:	68 c0 33 80 00       	push   $0x8033c0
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
  800083:	e8 57 17 00 00       	call   8017df <malloc>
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
  8000ab:	e8 79 19 00 00       	call   801a29 <free>
  8000b0:	83 c4 10             	add    $0x10,%esp

	atomic_cprintf("Fibonacci #%d = %lld\n",index, res);
  8000b3:	ff 75 ec             	pushl  -0x14(%ebp)
  8000b6:	ff 75 e8             	pushl  -0x18(%ebp)
  8000b9:	ff 75 f4             	pushl  -0xc(%ebp)
  8000bc:	68 de 33 80 00       	push   $0x8033de
  8000c1:	e8 80 04 00 00       	call   800546 <atomic_cprintf>
  8000c6:	83 c4 10             	add    $0x10,%esp
	//To indicate that it's completed successfully
		inctst();
  8000c9:	e8 6c 21 00 00       	call   80223a <inctst>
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
  800183:	e8 aa 1f 00 00       	call   802132 <sys_getenvindex>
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
  8001f4:	bb 6f 35 80 00       	mov    $0x80356f,%ebx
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
  80022c:	e8 01 21 00 00       	call   802332 <sys_utilities>
  800231:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800234:	e8 81 1c 00 00       	call   801eba <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800239:	83 ec 0c             	sub    $0xc,%esp
  80023c:	68 0c 34 80 00       	push   $0x80340c
  800241:	e8 8e 02 00 00       	call   8004d4 <cprintf>
  800246:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800249:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80024c:	85 c0                	test   %eax,%eax
  80024e:	74 58                	je     8002a8 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800250:	e8 fb 20 00 00       	call   802350 <sys_get_optimal_num_faults>
  800255:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800258:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80025e:	bb d3 35 80 00       	mov    $0x8035d3,%ebx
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
  80028b:	e8 a2 20 00 00       	call   802332 <sys_utilities>
  800290:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800293:	83 ec 08             	sub    $0x8,%esp
  800296:	ff 75 dc             	pushl  -0x24(%ebp)
  800299:	68 34 34 80 00       	push   $0x803434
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
  8002c3:	68 58 34 80 00       	push   $0x803458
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
  8002f4:	68 84 34 80 00       	push   $0x803484
  8002f9:	e8 d6 01 00 00       	call   8004d4 <cprintf>
  8002fe:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800301:	a1 20 40 80 00       	mov    0x804020,%eax
  800306:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  80030c:	83 ec 08             	sub    $0x8,%esp
  80030f:	50                   	push   %eax
  800310:	68 e1 34 80 00       	push   $0x8034e1
  800315:	e8 ba 01 00 00       	call   8004d4 <cprintf>
  80031a:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  80031d:	83 ec 0c             	sub    $0xc,%esp
  800320:	68 fa 34 80 00       	push   $0x8034fa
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
  80034f:	68 16 35 80 00       	push   $0x803516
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
  800368:	68 25 35 80 00       	push   $0x803525
  80036d:	e8 62 01 00 00       	call   8004d4 <cprintf>
  800372:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800375:	a1 20 40 80 00       	mov    0x804020,%eax
  80037a:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  800380:	83 ec 08             	sub    $0x8,%esp
  800383:	50                   	push   %eax
  800384:	68 2c 35 80 00       	push   $0x80352c
  800389:	e8 46 01 00 00       	call   8004d4 <cprintf>
  80038e:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800391:	a1 20 40 80 00       	mov    0x804020,%eax
  800396:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  80039c:	83 ec 08             	sub    $0x8,%esp
  80039f:	50                   	push   %eax
  8003a0:	68 4c 35 80 00       	push   $0x80354c
  8003a5:	e8 2a 01 00 00       	call   8004d4 <cprintf>
  8003aa:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8003ad:	83 ec 0c             	sub    $0xc,%esp
  8003b0:	68 0c 34 80 00       	push   $0x80340c
  8003b5:	e8 1a 01 00 00       	call   8004d4 <cprintf>
  8003ba:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8003bd:	e8 12 1b 00 00       	call   801ed4 <sys_unlock_cons>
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
  8003db:	e8 1e 1d 00 00       	call   8020fe <sys_destroy_env>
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
  8003ec:	e8 73 1d 00 00       	call   802164 <sys_exit_env>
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
  80043f:	e8 32 1a 00 00       	call   801e76 <sys_cputs>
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
  8004bd:	e8 b4 19 00 00       	call   801e76 <sys_cputs>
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
  80054c:	e8 69 19 00 00       	call   801eba <sys_lock_cons>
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
  80056c:	e8 63 19 00 00       	call   801ed4 <sys_unlock_cons>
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
  8005b6:	e8 8d 2b 00 00       	call   803148 <__udivdi3>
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
  800606:	e8 4d 2c 00 00       	call   803258 <__umoddi3>
  80060b:	83 c4 10             	add    $0x10,%esp
  80060e:	05 54 38 80 00       	add    $0x803854,%eax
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
  800761:	8b 04 85 78 38 80 00 	mov    0x803878(,%eax,4),%eax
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
  800842:	8b 34 9d c0 36 80 00 	mov    0x8036c0(,%ebx,4),%esi
  800849:	85 f6                	test   %esi,%esi
  80084b:	75 19                	jne    800866 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  80084d:	53                   	push   %ebx
  80084e:	68 65 38 80 00       	push   $0x803865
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
  800867:	68 6e 38 80 00       	push   $0x80386e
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
  800894:	be 71 38 80 00       	mov    $0x803871,%esi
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
  800bbf:	68 e8 39 80 00       	push   $0x8039e8
  800bc4:	e8 0b f9 ff ff       	call   8004d4 <cprintf>
  800bc9:	83 c4 10             	add    $0x10,%esp

	i = 0;
  800bcc:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	echoing = iscons(0);
  800bd3:	83 ec 0c             	sub    $0xc,%esp
  800bd6:	6a 00                	push   $0x0
  800bd8:	e8 70 23 00 00       	call   802f4d <iscons>
  800bdd:	83 c4 10             	add    $0x10,%esp
  800be0:	89 45 f0             	mov    %eax,-0x10(%ebp)
	while (1) {
		c = getchar();
  800be3:	e8 4c 23 00 00       	call   802f34 <getchar>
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
  800c01:	68 eb 39 80 00       	push   $0x8039eb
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
  800c2e:	e8 e2 22 00 00       	call   802f15 <cputchar>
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
  800c65:	e8 ab 22 00 00       	call   802f15 <cputchar>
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
  800c8e:	e8 82 22 00 00       	call   802f15 <cputchar>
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
  800cb2:	e8 03 12 00 00       	call   801eba <sys_lock_cons>
	{
		int i, c, echoing;

		if (prompt != NULL)
  800cb7:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800cbb:	74 13                	je     800cd0 <atomic_readline+0x24>
			cprintf("%s", prompt);
  800cbd:	83 ec 08             	sub    $0x8,%esp
  800cc0:	ff 75 08             	pushl  0x8(%ebp)
  800cc3:	68 e8 39 80 00       	push   $0x8039e8
  800cc8:	e8 07 f8 ff ff       	call   8004d4 <cprintf>
  800ccd:	83 c4 10             	add    $0x10,%esp

		i = 0;
  800cd0:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
		echoing = iscons(0);
  800cd7:	83 ec 0c             	sub    $0xc,%esp
  800cda:	6a 00                	push   $0x0
  800cdc:	e8 6c 22 00 00       	call   802f4d <iscons>
  800ce1:	83 c4 10             	add    $0x10,%esp
  800ce4:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (1) {
			c = getchar();
  800ce7:	e8 48 22 00 00       	call   802f34 <getchar>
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
  800d05:	68 eb 39 80 00       	push   $0x8039eb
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
  800d32:	e8 de 21 00 00       	call   802f15 <cputchar>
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
  800d69:	e8 a7 21 00 00       	call   802f15 <cputchar>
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
  800d92:	e8 7e 21 00 00       	call   802f15 <cputchar>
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
  800dad:	e8 22 11 00 00       	call   801ed4 <sys_unlock_cons>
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
  8015d0:	e8 e9 0d 00 00       	call   8023be <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  8015d5:	e8 93 0c 00 00       	call   80226d <sys_get_uheap_strategy>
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
  801635:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  80163c:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801641:	74 1d                	je     801660 <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  801643:	8b 45 08             	mov    0x8(%ebp),%eax
  801646:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  80164d:	8b 55 08             	mov    0x8(%ebp),%edx
  801650:	8b 14 95 a0 41 98 00 	mov    0x9841a0(,%edx,4),%edx
  801657:	89 14 85 a0 41 98 00 	mov    %edx,0x9841a0(,%eax,4)
  80165e:	eb 0f                	jmp    80166f <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  801660:	8b 45 08             	mov    0x8(%ebp),%eax
  801663:	8b 04 85 a0 41 98 00 	mov    0x9841a0(,%eax,4),%eax
  80166a:	a3 0c 40 80 00       	mov    %eax,0x80400c

    if (uprev[curgap] != UMAXXING)
  80166f:	8b 45 08             	mov    0x8(%ebp),%eax
  801672:	8b 04 85 a0 41 98 00 	mov    0x9841a0(,%eax,4),%eax
  801679:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  80167e:	74 1d                	je     80169d <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  801680:	8b 45 08             	mov    0x8(%ebp),%eax
  801683:	8b 04 85 a0 41 98 00 	mov    0x9841a0(,%eax,4),%eax
  80168a:	8b 55 08             	mov    0x8(%ebp),%edx
  80168d:	8b 14 95 80 41 90 00 	mov    0x904180(,%edx,4),%edx
  801694:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)
  80169b:	eb 0f                	jmp    8016ac <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  80169d:	8b 45 08             	mov    0x8(%ebp),%eax
  8016a0:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  8016a7:	a3 08 40 80 00       	mov    %eax,0x804008

    unext[curgap] = UMAXXING;
  8016ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8016af:	c7 04 85 80 41 90 00 	movl   $0xa0000000,0x904180(,%eax,4)
  8016b6:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  8016ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8016bd:	c7 04 85 a0 41 98 00 	movl   $0xa0000000,0x9841a0(,%eax,4)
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
  8016d4:	89 14 85 a0 41 98 00 	mov    %edx,0x9841a0(,%eax,4)

    if (idxafter == UMAXXING)
  8016db:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  8016e2:	75 1a                	jne    8016fe <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  8016e4:	8b 15 08 40 80 00    	mov    0x804008,%edx
  8016ea:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016ed:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)
        UFirstGap = curgap;
  8016f4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016f7:	a3 08 40 80 00       	mov    %eax,0x804008
  8016fc:	eb 21                	jmp    80171f <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  8016fe:	8b 45 08             	mov    0x8(%ebp),%eax
  801701:	8b 14 85 80 41 90 00 	mov    0x904180(,%eax,4),%edx
  801708:	8b 45 0c             	mov    0xc(%ebp),%eax
  80170b:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)
        unext[idxafter] = curgap;
  801712:	8b 45 08             	mov    0x8(%ebp),%eax
  801715:	8b 55 0c             	mov    0xc(%ebp),%edx
  801718:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  80171f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801722:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801729:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  80172e:	74 16                	je     801746 <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  801730:	8b 45 0c             	mov    0xc(%ebp),%eax
  801733:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  80173a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80173d:	89 14 85 a0 41 98 00 	mov    %edx,0x9841a0(,%eax,4)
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
  80175f:	e8 7b 00 00 00       	call   8017df <malloc>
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
  80178b:	c7 04 85 c0 41 a0 00 	movl   $0x1,0xa041c0(,%eax,4)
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
	va = (void*)ROUNDDOWN((uint32)va, PAGE_SIZE);
  8017a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8017a4:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8017a7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8017aa:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8017af:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 index = ugetindex(va);
  8017b2:	ff 75 08             	pushl  0x8(%ebp)
  8017b5:	e8 46 fe ff ff       	call   801600 <ugetindex>
  8017ba:	83 c4 04             	add    $0x4,%esp
  8017bd:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 0;
  8017c0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8017c3:	c7 04 85 c0 41 a0 00 	movl   $0x0,0xa041c0(,%eax,4)
  8017ca:	00 00 00 00 
	free(va);
  8017ce:	83 ec 0c             	sub    $0xc,%esp
  8017d1:	ff 75 08             	pushl  0x8(%ebp)
  8017d4:	e8 50 02 00 00       	call   801a29 <free>
  8017d9:	83 c4 10             	add    $0x10,%esp
}
  8017dc:	90                   	nop
  8017dd:	c9                   	leave  
  8017de:	c3                   	ret    

008017df <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  8017df:	55                   	push   %ebp
  8017e0:	89 e5                	mov    %esp,%ebp
  8017e2:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8017e5:	e8 d7 fd ff ff       	call   8015c1 <uheap_init>
	if (size == 0) return NULL ;
  8017ea:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8017ee:	75 0a                	jne    8017fa <malloc+0x1b>
  8017f0:	b8 00 00 00 00       	mov    $0x0,%eax
  8017f5:	e9 2d 02 00 00       	jmp    801a27 <malloc+0x248>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  8017fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8017fd:	83 c0 0a             	add    $0xa,%eax
  801800:	3d 00 08 00 00       	cmp    $0x800,%eax
  801805:	77 13                	ja     80181a <malloc+0x3b>
  801807:	83 ec 0c             	sub    $0xc,%esp
  80180a:	ff 75 08             	pushl  0x8(%ebp)
  80180d:	e8 66 0c 00 00       	call   802478 <alloc_block>
  801812:	83 c4 10             	add    $0x10,%esp
  801815:	e9 0d 02 00 00       	jmp    801a27 <malloc+0x248>
	size = ROUNDUP(size, PAGE_SIZE);
  80181a:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  801821:	8b 55 08             	mov    0x8(%ebp),%edx
  801824:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801827:	01 d0                	add    %edx,%eax
  801829:	48                   	dec    %eax
  80182a:	89 45 e8             	mov    %eax,-0x18(%ebp)
  80182d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801830:	ba 00 00 00 00       	mov    $0x0,%edx
  801835:	f7 75 ec             	divl   -0x14(%ebp)
  801838:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80183b:	29 d0                	sub    %edx,%eax
  80183d:	89 45 08             	mov    %eax,0x8(%ebp)
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  801840:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  801847:	76 0a                	jbe    801853 <malloc+0x74>
  801849:	b8 00 00 00 00       	mov    $0x0,%eax
  80184e:	e9 d4 01 00 00       	jmp    801a27 <malloc+0x248>
	uint32 cur, mx = UMAXXING;
  801853:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  80185a:	a1 08 40 80 00       	mov    0x804008,%eax
  80185f:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801862:	eb 4b                	jmp    8018af <malloc+0xd0>
	{
		if(usz[cur] == size){
  801864:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801867:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  80186e:	3b 45 08             	cmp    0x8(%ebp),%eax
  801871:	75 08                	jne    80187b <malloc+0x9c>
			mx = cur;
  801873:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801876:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  801879:	eb 3d                	jmp    8018b8 <malloc+0xd9>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  80187b:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801882:	74 18                	je     80189c <malloc+0xbd>
  801884:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801887:	8b 14 85 60 41 88 00 	mov    0x884160(,%eax,4),%edx
  80188e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801891:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801898:	39 c2                	cmp    %eax,%edx
  80189a:	73 06                	jae    8018a2 <malloc+0xc3>
  80189c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80189f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	size = ROUNDUP(size, PAGE_SIZE);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  8018a2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8018a5:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  8018ac:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8018af:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  8018b6:	75 ac                	jne    801864 <malloc+0x85>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  8018b8:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  8018bf:	0f 84 a3 00 00 00    	je     801968 <malloc+0x189>
  8018c5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018c8:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  8018cf:	3b 45 08             	cmp    0x8(%ebp),%eax
  8018d2:	0f 86 90 00 00 00    	jbe    801968 <malloc+0x189>
		uint32 ret = ugetaddr(mx);
  8018d8:	83 ec 0c             	sub    $0xc,%esp
  8018db:	ff 75 f0             	pushl  -0x10(%ebp)
  8018de:	e8 3c fd ff ff       	call   80161f <ugetaddr>
  8018e3:	83 c4 10             	add    $0x10,%esp
  8018e6:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  8018e9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018ec:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  8018f3:	2b 45 08             	sub    0x8(%ebp),%eax
  8018f6:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  8018f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8018fc:	c1 e8 0c             	shr    $0xc,%eax
  8018ff:	89 c2                	mov    %eax,%edx
  801901:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801904:	01 d0                	add    %edx,%eax
  801906:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  801909:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80190c:	8b 04 85 a0 41 98 00 	mov    0x9841a0(,%eax,4),%eax
  801913:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  801916:	83 ec 0c             	sub    $0xc,%esp
  801919:	ff 75 f0             	pushl  -0x10(%ebp)
  80191c:	e8 0e fd ff ff       	call   80162f <uremgap>
  801921:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801924:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801927:	8b 55 08             	mov    0x8(%ebp),%edx
  80192a:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
		usz[newadd] = newsz;
  801931:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801934:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801937:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
		uaddgap(prv, newadd);
  80193e:	83 ec 08             	sub    $0x8,%esp
  801941:	ff 75 dc             	pushl  -0x24(%ebp)
  801944:	ff 75 d8             	pushl  -0x28(%ebp)
  801947:	e8 7f fd ff ff       	call   8016cb <uaddgap>
  80194c:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  80194f:	83 ec 08             	sub    $0x8,%esp
  801952:	ff 75 08             	pushl  0x8(%ebp)
  801955:	ff 75 e4             	pushl  -0x1c(%ebp)
  801958:	e8 45 0a 00 00       	call   8023a2 <sys_allocate_user_mem>
  80195d:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801960:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801963:	e9 bf 00 00 00       	jmp    801a27 <malloc+0x248>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  801968:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  80196f:	74 51                	je     8019c2 <malloc+0x1e3>
  801971:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801974:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  80197b:	3b 45 08             	cmp    0x8(%ebp),%eax
  80197e:	75 42                	jne    8019c2 <malloc+0x1e3>
		uint32 ret = ugetaddr(mx);
  801980:	83 ec 0c             	sub    $0xc,%esp
  801983:	ff 75 f0             	pushl  -0x10(%ebp)
  801986:	e8 94 fc ff ff       	call   80161f <ugetaddr>
  80198b:	83 c4 10             	add    $0x10,%esp
  80198e:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  801991:	83 ec 0c             	sub    $0xc,%esp
  801994:	ff 75 f0             	pushl  -0x10(%ebp)
  801997:	e8 93 fc ff ff       	call   80162f <uremgap>
  80199c:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  80199f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8019a2:	8b 55 08             	mov    0x8(%ebp),%edx
  8019a5:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
		sys_allocate_user_mem(ret, size);
  8019ac:	83 ec 08             	sub    $0x8,%esp
  8019af:	ff 75 08             	pushl  0x8(%ebp)
  8019b2:	ff 75 d4             	pushl  -0x2c(%ebp)
  8019b5:	e8 e8 09 00 00       	call   8023a2 <sys_allocate_user_mem>
  8019ba:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8019bd:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8019c0:	eb 65                	jmp    801a27 <malloc+0x248>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  8019c2:	a1 4c 40 80 00       	mov    0x80404c,%eax
  8019c7:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  8019cc:	29 c2                	sub    %eax,%edx
  8019ce:	89 d0                	mov    %edx,%eax
  8019d0:	3b 45 08             	cmp    0x8(%ebp),%eax
  8019d3:	73 07                	jae    8019dc <malloc+0x1fd>
  8019d5:	b8 00 00 00 00       	mov    $0x0,%eax
  8019da:	eb 4b                	jmp    801a27 <malloc+0x248>
		uint32 ret = uheapPageAllocBreak;
  8019dc:	a1 4c 40 80 00       	mov    0x80404c,%eax
  8019e1:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  8019e4:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8019e7:	83 ec 0c             	sub    $0xc,%esp
  8019ea:	50                   	push   %eax
  8019eb:	e8 10 fc ff ff       	call   801600 <ugetindex>
  8019f0:	83 c4 10             	add    $0x10,%esp
  8019f3:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  8019f6:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8019f9:	8b 55 08             	mov    0x8(%ebp),%edx
  8019fc:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
		uheapPageAllocBreak += size;
  801a03:	8b 15 4c 40 80 00    	mov    0x80404c,%edx
  801a09:	8b 45 08             	mov    0x8(%ebp),%eax
  801a0c:	01 d0                	add    %edx,%eax
  801a0e:	a3 4c 40 80 00       	mov    %eax,0x80404c
		sys_allocate_user_mem(ret, size);
  801a13:	83 ec 08             	sub    $0x8,%esp
  801a16:	ff 75 08             	pushl  0x8(%ebp)
  801a19:	ff 75 d0             	pushl  -0x30(%ebp)
  801a1c:	e8 81 09 00 00       	call   8023a2 <sys_allocate_user_mem>
  801a21:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801a24:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  801a27:	c9                   	leave  
  801a28:	c3                   	ret    

00801a29 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  801a29:	55                   	push   %ebp
  801a2a:	89 e5                	mov    %esp,%ebp
  801a2c:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  801a2f:	8b 45 08             	mov    0x8(%ebp),%eax
  801a32:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801a35:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801a38:	85 c0                	test   %eax,%eax
  801a3a:	0f 89 fd 01 00 00    	jns    801c3d <free+0x214>
  801a40:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801a45:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  801a48:	0f 83 ef 01 00 00    	jae    801c3d <free+0x214>
  801a4e:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801a52:	0f 84 e5 01 00 00    	je     801c3d <free+0x214>
	uint32 index = ugetindex((void*)va);
  801a58:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801a5b:	50                   	push   %eax
  801a5c:	e8 9f fb ff ff       	call   801600 <ugetindex>
  801a61:	83 c4 04             	add    $0x4,%esp
  801a64:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  801a67:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a6a:	8b 04 85 c0 41 a0 00 	mov    0xa041c0(,%eax,4),%eax
  801a71:	85 c0                	test   %eax,%eax
  801a73:	74 13                	je     801a88 <free+0x5f>
		free_block(virtual_address);
  801a75:	83 ec 0c             	sub    $0xc,%esp
  801a78:	ff 75 08             	pushl  0x8(%ebp)
  801a7b:	e8 ae 0e 00 00       	call   80292e <free_block>
  801a80:	83 c4 10             	add    $0x10,%esp
		return;
  801a83:	e9 b9 01 00 00       	jmp    801c41 <free+0x218>
	}
	uint32 size = usz[index];
  801a88:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a8b:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801a92:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  801a95:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a98:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  801a9b:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801aa2:	a1 08 40 80 00       	mov    0x804008,%eax
  801aa7:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801aaa:	eb 1b                	jmp    801ac7 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  801aac:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801aaf:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801ab2:	73 1e                	jae    801ad2 <free+0xa9>
  801ab4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ab7:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801aba:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801abd:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801ac4:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801ac7:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801ace:	75 dc                	jne    801aac <free+0x83>
  801ad0:	eb 01                	jmp    801ad3 <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  801ad2:	90                   	nop
	}
	uaddgap(insertidx, cur);
  801ad3:	83 ec 08             	sub    $0x8,%esp
  801ad6:	ff 75 e0             	pushl  -0x20(%ebp)
  801ad9:	ff 75 f0             	pushl  -0x10(%ebp)
  801adc:	e8 ea fb ff ff       	call   8016cb <uaddgap>
  801ae1:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  801ae4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ae7:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801aee:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  801af1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801af4:	8b 04 85 a0 41 98 00 	mov    0x9841a0(,%eax,4),%eax
  801afb:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  801afe:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  801b05:	74 55                	je     801b5c <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  801b07:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b0a:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801b11:	c1 e8 0c             	shr    $0xc,%eax
  801b14:	89 c2                	mov    %eax,%edx
  801b16:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b19:	01 d0                	add    %edx,%eax
  801b1b:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801b1e:	75 3c                	jne    801b5c <free+0x133>
			usz[cur] += usz[nxt];
  801b20:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b23:	8b 14 85 60 41 88 00 	mov    0x884160(,%eax,4),%edx
  801b2a:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801b2d:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801b34:	01 c2                	add    %eax,%edx
  801b36:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b39:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
			usz[nxt] = 0;
  801b40:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801b43:	c7 04 85 60 41 88 00 	movl   $0x0,0x884160(,%eax,4)
  801b4a:	00 00 00 00 
			uremgap(nxt);
  801b4e:	83 ec 0c             	sub    $0xc,%esp
  801b51:	ff 75 dc             	pushl  -0x24(%ebp)
  801b54:	e8 d6 fa ff ff       	call   80162f <uremgap>
  801b59:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  801b5c:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  801b63:	74 5b                	je     801bc0 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  801b65:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b68:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801b6f:	c1 e8 0c             	shr    $0xc,%eax
  801b72:	89 c2                	mov    %eax,%edx
  801b74:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b77:	01 d0                	add    %edx,%eax
  801b79:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801b7c:	75 42                	jne    801bc0 <free+0x197>
			usz[prv] += usz[cur];
  801b7e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b81:	8b 14 85 60 41 88 00 	mov    0x884160(,%eax,4),%edx
  801b88:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b8b:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801b92:	01 c2                	add    %eax,%edx
  801b94:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b97:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
			usz[cur] = 0;
  801b9e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ba1:	c7 04 85 60 41 88 00 	movl   $0x0,0x884160(,%eax,4)
  801ba8:	00 00 00 00 
			uremgap(cur);
  801bac:	83 ec 0c             	sub    $0xc,%esp
  801baf:	ff 75 e0             	pushl  -0x20(%ebp)
  801bb2:	e8 78 fa ff ff       	call   80162f <uremgap>
  801bb7:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  801bba:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801bbd:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  801bc0:	83 ec 08             	sub    $0x8,%esp
  801bc3:	ff 75 e4             	pushl  -0x1c(%ebp)
  801bc6:	ff 75 ec             	pushl  -0x14(%ebp)
  801bc9:	e8 b8 07 00 00       	call   802386 <sys_free_user_mem>
  801bce:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  801bd1:	eb 5c                	jmp    801c2f <free+0x206>
		uint32 tmp = ULastGap;
  801bd3:	a1 0c 40 80 00       	mov    0x80400c,%eax
  801bd8:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  801bdb:	83 ec 0c             	sub    $0xc,%esp
  801bde:	ff 75 d4             	pushl  -0x2c(%ebp)
  801be1:	e8 39 fa ff ff       	call   80161f <ugetaddr>
  801be6:	83 c4 10             	add    $0x10,%esp
  801be9:	89 c2                	mov    %eax,%edx
  801beb:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801bee:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801bf5:	01 c2                	add    %eax,%edx
  801bf7:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801bfc:	39 c2                	cmp    %eax,%edx
  801bfe:	75 40                	jne    801c40 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  801c00:	83 ec 0c             	sub    $0xc,%esp
  801c03:	ff 75 d4             	pushl  -0x2c(%ebp)
  801c06:	e8 14 fa ff ff       	call   80161f <ugetaddr>
  801c0b:	83 c4 10             	add    $0x10,%esp
  801c0e:	a3 4c 40 80 00       	mov    %eax,0x80404c
		uremgap(tmp);
  801c13:	83 ec 0c             	sub    $0xc,%esp
  801c16:	ff 75 d4             	pushl  -0x2c(%ebp)
  801c19:	e8 11 fa ff ff       	call   80162f <uremgap>
  801c1e:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  801c21:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801c24:	c7 04 85 60 41 88 00 	movl   $0x0,0x884160(,%eax,4)
  801c2b:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  801c2f:	a1 0c 40 80 00       	mov    0x80400c,%eax
  801c34:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801c39:	75 98                	jne    801bd3 <free+0x1aa>
  801c3b:	eb 04                	jmp    801c41 <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801c3d:	90                   	nop
  801c3e:	eb 01                	jmp    801c41 <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  801c40:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  801c41:	c9                   	leave  
  801c42:	c3                   	ret    

00801c43 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  801c43:	55                   	push   %ebp
  801c44:	89 e5                	mov    %esp,%ebp
  801c46:	83 ec 38             	sub    $0x38,%esp
  801c49:	8b 45 10             	mov    0x10(%ebp),%eax
  801c4c:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801c4f:	e8 6d f9 ff ff       	call   8015c1 <uheap_init>
	if (size == 0) return NULL ;
  801c54:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801c58:	75 0a                	jne    801c64 <smalloc+0x21>
  801c5a:	b8 00 00 00 00       	mov    $0x0,%eax
  801c5f:	e9 93 00 00 00       	jmp    801cf7 <smalloc+0xb4>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  801c64:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  801c6b:	8b 55 0c             	mov    0xc(%ebp),%edx
  801c6e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c71:	01 d0                	add    %edx,%eax
  801c73:	48                   	dec    %eax
  801c74:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801c77:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c7a:	ba 00 00 00 00       	mov    $0x0,%edx
  801c7f:	f7 75 f4             	divl   -0xc(%ebp)
  801c82:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c85:	29 d0                	sub    %edx,%eax
  801c87:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  801c8a:	83 ec 0c             	sub    $0xc,%esp
  801c8d:	ff 75 ec             	pushl  -0x14(%ebp)
  801c90:	e8 4a fb ff ff       	call   8017df <malloc>
  801c95:	83 c4 10             	add    $0x10,%esp
  801c98:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  801c9b:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801c9f:	75 07                	jne    801ca8 <smalloc+0x65>
  801ca1:	b8 00 00 00 00       	mov    $0x0,%eax
  801ca6:	eb 4f                	jmp    801cf7 <smalloc+0xb4>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  801ca8:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  801cac:	ff 75 e8             	pushl  -0x18(%ebp)
  801caf:	50                   	push   %eax
  801cb0:	ff 75 0c             	pushl  0xc(%ebp)
  801cb3:	ff 75 08             	pushl  0x8(%ebp)
  801cb6:	e8 87 03 00 00       	call   802042 <sys_create_shared_object>
  801cbb:	83 c4 10             	add    $0x10,%esp
  801cbe:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret<=0){
  801cc1:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801cc5:	7f 15                	jg     801cdc <smalloc+0x99>
		free(va);
  801cc7:	83 ec 0c             	sub    $0xc,%esp
  801cca:	ff 75 e8             	pushl  -0x18(%ebp)
  801ccd:	e8 57 fd ff ff       	call   801a29 <free>
  801cd2:	83 c4 10             	add    $0x10,%esp
		return NULL;
  801cd5:	b8 00 00 00 00       	mov    $0x0,%eax
  801cda:	eb 1b                	jmp    801cf7 <smalloc+0xb4>
	}
	Shared_ID[ugetindex(va)]=ret;
  801cdc:	83 ec 0c             	sub    $0xc,%esp
  801cdf:	ff 75 e8             	pushl  -0x18(%ebp)
  801ce2:	e8 19 f9 ff ff       	call   801600 <ugetindex>
  801ce7:	83 c4 10             	add    $0x10,%esp
  801cea:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801ced:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
	return va;
  801cf4:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  801cf7:	c9                   	leave  
  801cf8:	c3                   	ret    

00801cf9 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  801cf9:	55                   	push   %ebp
  801cfa:	89 e5                	mov    %esp,%ebp
  801cfc:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801cff:	e8 bd f8 ff ff       	call   8015c1 <uheap_init>
	//==============================================================
	int size = 0;
  801d04:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int id = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  801d0b:	8b 45 08             	mov    0x8(%ebp),%eax
  801d0e:	83 ec 04             	sub    $0x4,%esp
  801d11:	8d 55 e0             	lea    -0x20(%ebp),%edx
  801d14:	52                   	push   %edx
  801d15:	ff 75 0c             	pushl  0xc(%ebp)
  801d18:	50                   	push   %eax
  801d19:	e8 4e 03 00 00       	call   80206c <sys_get_share_info>
  801d1e:	83 c4 10             	add    $0x10,%esp
  801d21:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(id<=0) return NULL;
  801d24:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801d28:	7f 0a                	jg     801d34 <sget+0x3b>
  801d2a:	b8 00 00 00 00       	mov    $0x0,%eax
  801d2f:	e9 91 00 00 00       	jmp    801dc5 <sget+0xcc>
	size = ROUNDUP(size, PAGE_SIZE);
  801d34:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  801d3b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801d3e:	89 c2                	mov    %eax,%edx
  801d40:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d43:	01 d0                	add    %edx,%eax
  801d45:	48                   	dec    %eax
  801d46:	89 45 ec             	mov    %eax,-0x14(%ebp)
  801d49:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801d4c:	ba 00 00 00 00       	mov    $0x0,%edx
  801d51:	f7 75 f0             	divl   -0x10(%ebp)
  801d54:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801d57:	29 d0                	sub    %edx,%eax
  801d59:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  801d5c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801d5f:	83 ec 0c             	sub    $0xc,%esp
  801d62:	50                   	push   %eax
  801d63:	e8 77 fa ff ff       	call   8017df <malloc>
  801d68:	83 c4 10             	add    $0x10,%esp
  801d6b:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  801d6e:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801d72:	75 07                	jne    801d7b <sget+0x82>
  801d74:	b8 00 00 00 00       	mov    $0x0,%eax
  801d79:	eb 4a                	jmp    801dc5 <sget+0xcc>
	int ret = sys_get_shared_object(id, va);
  801d7b:	83 ec 08             	sub    $0x8,%esp
  801d7e:	ff 75 e8             	pushl  -0x18(%ebp)
  801d81:	ff 75 f4             	pushl  -0xc(%ebp)
  801d84:	e8 01 03 00 00       	call   80208a <sys_get_shared_object>
  801d89:	83 c4 10             	add    $0x10,%esp
  801d8c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret){
  801d8f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801d93:	74 15                	je     801daa <sget+0xb1>
		free(va);
  801d95:	83 ec 0c             	sub    $0xc,%esp
  801d98:	ff 75 e8             	pushl  -0x18(%ebp)
  801d9b:	e8 89 fc ff ff       	call   801a29 <free>
  801da0:	83 c4 10             	add    $0x10,%esp
		return NULL;
  801da3:	b8 00 00 00 00       	mov    $0x0,%eax
  801da8:	eb 1b                	jmp    801dc5 <sget+0xcc>
	}
	Shared_ID[ugetindex(va)]=id;
  801daa:	83 ec 0c             	sub    $0xc,%esp
  801dad:	ff 75 e8             	pushl  -0x18(%ebp)
  801db0:	e8 4b f8 ff ff       	call   801600 <ugetindex>
  801db5:	83 c4 10             	add    $0x10,%esp
  801db8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801dbb:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
	return va;
  801dc2:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  801dc5:	c9                   	leave  
  801dc6:	c3                   	ret    

00801dc7 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  801dc7:	55                   	push   %ebp
  801dc8:	89 e5                	mov    %esp,%ebp
  801dca:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
  801dcd:	8b 45 08             	mov    0x8(%ebp),%eax
  801dd0:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  801dd3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801dd6:	85 c0                	test   %eax,%eax
  801dd8:	79 6b                	jns    801e45 <sfree+0x7e>
  801dda:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801ddf:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  801de2:	73 61                	jae    801e45 <sfree+0x7e>
  801de4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801de7:	25 ff 0f 00 00       	and    $0xfff,%eax
  801dec:	85 c0                	test   %eax,%eax
  801dee:	75 55                	jne    801e45 <sfree+0x7e>
	uint32 i = ugetindex(virtual_address);
  801df0:	ff 75 08             	pushl  0x8(%ebp)
  801df3:	e8 08 f8 ff ff       	call   801600 <ugetindex>
  801df8:	83 c4 04             	add    $0x4,%esp
  801dfb:	89 45 f0             	mov    %eax,-0x10(%ebp)
	uint32 id = Shared_ID[i];
  801dfe:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e01:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801e08:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  801e0b:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801e0f:	74 37                	je     801e48 <sfree+0x81>
  801e11:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801e14:	83 ec 08             	sub    $0x8,%esp
  801e17:	ff 75 08             	pushl  0x8(%ebp)
  801e1a:	50                   	push   %eax
  801e1b:	e8 87 02 00 00       	call   8020a7 <sys_delete_shared_object>
  801e20:	83 c4 10             	add    $0x10,%esp
  801e23:	85 c0                	test   %eax,%eax
  801e25:	75 21                	jne    801e48 <sfree+0x81>
	Shared_ID[i]=0;
  801e27:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e2a:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801e31:	00 00 00 00 
	free(virtual_address);
  801e35:	83 ec 0c             	sub    $0xc,%esp
  801e38:	ff 75 08             	pushl  0x8(%ebp)
  801e3b:	e8 e9 fb ff ff       	call   801a29 <free>
  801e40:	83 c4 10             	add    $0x10,%esp
  801e43:	eb 04                	jmp    801e49 <sfree+0x82>
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  801e45:	90                   	nop
  801e46:	eb 01                	jmp    801e49 <sfree+0x82>
	uint32 i = ugetindex(virtual_address);
	uint32 id = Shared_ID[i];
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  801e48:	90                   	nop
	Shared_ID[i]=0;
	free(virtual_address);
}
  801e49:	c9                   	leave  
  801e4a:	c3                   	ret    

00801e4b <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801e4b:	55                   	push   %ebp
  801e4c:	89 e5                	mov    %esp,%ebp
  801e4e:	57                   	push   %edi
  801e4f:	56                   	push   %esi
  801e50:	53                   	push   %ebx
  801e51:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801e54:	8b 45 08             	mov    0x8(%ebp),%eax
  801e57:	8b 55 0c             	mov    0xc(%ebp),%edx
  801e5a:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801e5d:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801e60:	8b 7d 18             	mov    0x18(%ebp),%edi
  801e63:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801e66:	cd 30                	int    $0x30
  801e68:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801e6b:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801e6e:	83 c4 10             	add    $0x10,%esp
  801e71:	5b                   	pop    %ebx
  801e72:	5e                   	pop    %esi
  801e73:	5f                   	pop    %edi
  801e74:	5d                   	pop    %ebp
  801e75:	c3                   	ret    

00801e76 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801e76:	55                   	push   %ebp
  801e77:	89 e5                	mov    %esp,%ebp
  801e79:	83 ec 04             	sub    $0x4,%esp
  801e7c:	8b 45 10             	mov    0x10(%ebp),%eax
  801e7f:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801e82:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801e85:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801e89:	8b 45 08             	mov    0x8(%ebp),%eax
  801e8c:	6a 00                	push   $0x0
  801e8e:	51                   	push   %ecx
  801e8f:	52                   	push   %edx
  801e90:	ff 75 0c             	pushl  0xc(%ebp)
  801e93:	50                   	push   %eax
  801e94:	6a 00                	push   $0x0
  801e96:	e8 b0 ff ff ff       	call   801e4b <syscall>
  801e9b:	83 c4 18             	add    $0x18,%esp
}
  801e9e:	90                   	nop
  801e9f:	c9                   	leave  
  801ea0:	c3                   	ret    

00801ea1 <sys_cgetc>:

int
sys_cgetc(void)
{
  801ea1:	55                   	push   %ebp
  801ea2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801ea4:	6a 00                	push   $0x0
  801ea6:	6a 00                	push   $0x0
  801ea8:	6a 00                	push   $0x0
  801eaa:	6a 00                	push   $0x0
  801eac:	6a 00                	push   $0x0
  801eae:	6a 02                	push   $0x2
  801eb0:	e8 96 ff ff ff       	call   801e4b <syscall>
  801eb5:	83 c4 18             	add    $0x18,%esp
}
  801eb8:	c9                   	leave  
  801eb9:	c3                   	ret    

00801eba <sys_lock_cons>:

void sys_lock_cons(void)
{
  801eba:	55                   	push   %ebp
  801ebb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801ebd:	6a 00                	push   $0x0
  801ebf:	6a 00                	push   $0x0
  801ec1:	6a 00                	push   $0x0
  801ec3:	6a 00                	push   $0x0
  801ec5:	6a 00                	push   $0x0
  801ec7:	6a 03                	push   $0x3
  801ec9:	e8 7d ff ff ff       	call   801e4b <syscall>
  801ece:	83 c4 18             	add    $0x18,%esp
}
  801ed1:	90                   	nop
  801ed2:	c9                   	leave  
  801ed3:	c3                   	ret    

00801ed4 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801ed4:	55                   	push   %ebp
  801ed5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801ed7:	6a 00                	push   $0x0
  801ed9:	6a 00                	push   $0x0
  801edb:	6a 00                	push   $0x0
  801edd:	6a 00                	push   $0x0
  801edf:	6a 00                	push   $0x0
  801ee1:	6a 04                	push   $0x4
  801ee3:	e8 63 ff ff ff       	call   801e4b <syscall>
  801ee8:	83 c4 18             	add    $0x18,%esp
}
  801eeb:	90                   	nop
  801eec:	c9                   	leave  
  801eed:	c3                   	ret    

00801eee <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801eee:	55                   	push   %ebp
  801eef:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801ef1:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ef4:	8b 45 08             	mov    0x8(%ebp),%eax
  801ef7:	6a 00                	push   $0x0
  801ef9:	6a 00                	push   $0x0
  801efb:	6a 00                	push   $0x0
  801efd:	52                   	push   %edx
  801efe:	50                   	push   %eax
  801eff:	6a 08                	push   $0x8
  801f01:	e8 45 ff ff ff       	call   801e4b <syscall>
  801f06:	83 c4 18             	add    $0x18,%esp
}
  801f09:	c9                   	leave  
  801f0a:	c3                   	ret    

00801f0b <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801f0b:	55                   	push   %ebp
  801f0c:	89 e5                	mov    %esp,%ebp
  801f0e:	56                   	push   %esi
  801f0f:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801f10:	8b 75 18             	mov    0x18(%ebp),%esi
  801f13:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801f16:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801f19:	8b 55 0c             	mov    0xc(%ebp),%edx
  801f1c:	8b 45 08             	mov    0x8(%ebp),%eax
  801f1f:	56                   	push   %esi
  801f20:	53                   	push   %ebx
  801f21:	51                   	push   %ecx
  801f22:	52                   	push   %edx
  801f23:	50                   	push   %eax
  801f24:	6a 09                	push   $0x9
  801f26:	e8 20 ff ff ff       	call   801e4b <syscall>
  801f2b:	83 c4 18             	add    $0x18,%esp
}
  801f2e:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801f31:	5b                   	pop    %ebx
  801f32:	5e                   	pop    %esi
  801f33:	5d                   	pop    %ebp
  801f34:	c3                   	ret    

00801f35 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801f35:	55                   	push   %ebp
  801f36:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801f38:	6a 00                	push   $0x0
  801f3a:	6a 00                	push   $0x0
  801f3c:	6a 00                	push   $0x0
  801f3e:	6a 00                	push   $0x0
  801f40:	ff 75 08             	pushl  0x8(%ebp)
  801f43:	6a 0a                	push   $0xa
  801f45:	e8 01 ff ff ff       	call   801e4b <syscall>
  801f4a:	83 c4 18             	add    $0x18,%esp
}
  801f4d:	c9                   	leave  
  801f4e:	c3                   	ret    

00801f4f <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801f4f:	55                   	push   %ebp
  801f50:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801f52:	6a 00                	push   $0x0
  801f54:	6a 00                	push   $0x0
  801f56:	6a 00                	push   $0x0
  801f58:	ff 75 0c             	pushl  0xc(%ebp)
  801f5b:	ff 75 08             	pushl  0x8(%ebp)
  801f5e:	6a 0b                	push   $0xb
  801f60:	e8 e6 fe ff ff       	call   801e4b <syscall>
  801f65:	83 c4 18             	add    $0x18,%esp
}
  801f68:	c9                   	leave  
  801f69:	c3                   	ret    

00801f6a <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801f6a:	55                   	push   %ebp
  801f6b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801f6d:	6a 00                	push   $0x0
  801f6f:	6a 00                	push   $0x0
  801f71:	6a 00                	push   $0x0
  801f73:	6a 00                	push   $0x0
  801f75:	6a 00                	push   $0x0
  801f77:	6a 0c                	push   $0xc
  801f79:	e8 cd fe ff ff       	call   801e4b <syscall>
  801f7e:	83 c4 18             	add    $0x18,%esp
}
  801f81:	c9                   	leave  
  801f82:	c3                   	ret    

00801f83 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801f83:	55                   	push   %ebp
  801f84:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801f86:	6a 00                	push   $0x0
  801f88:	6a 00                	push   $0x0
  801f8a:	6a 00                	push   $0x0
  801f8c:	6a 00                	push   $0x0
  801f8e:	6a 00                	push   $0x0
  801f90:	6a 0d                	push   $0xd
  801f92:	e8 b4 fe ff ff       	call   801e4b <syscall>
  801f97:	83 c4 18             	add    $0x18,%esp
}
  801f9a:	c9                   	leave  
  801f9b:	c3                   	ret    

00801f9c <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801f9c:	55                   	push   %ebp
  801f9d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801f9f:	6a 00                	push   $0x0
  801fa1:	6a 00                	push   $0x0
  801fa3:	6a 00                	push   $0x0
  801fa5:	6a 00                	push   $0x0
  801fa7:	6a 00                	push   $0x0
  801fa9:	6a 0e                	push   $0xe
  801fab:	e8 9b fe ff ff       	call   801e4b <syscall>
  801fb0:	83 c4 18             	add    $0x18,%esp
}
  801fb3:	c9                   	leave  
  801fb4:	c3                   	ret    

00801fb5 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801fb5:	55                   	push   %ebp
  801fb6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801fb8:	6a 00                	push   $0x0
  801fba:	6a 00                	push   $0x0
  801fbc:	6a 00                	push   $0x0
  801fbe:	6a 00                	push   $0x0
  801fc0:	6a 00                	push   $0x0
  801fc2:	6a 0f                	push   $0xf
  801fc4:	e8 82 fe ff ff       	call   801e4b <syscall>
  801fc9:	83 c4 18             	add    $0x18,%esp
}
  801fcc:	c9                   	leave  
  801fcd:	c3                   	ret    

00801fce <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801fce:	55                   	push   %ebp
  801fcf:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801fd1:	6a 00                	push   $0x0
  801fd3:	6a 00                	push   $0x0
  801fd5:	6a 00                	push   $0x0
  801fd7:	6a 00                	push   $0x0
  801fd9:	ff 75 08             	pushl  0x8(%ebp)
  801fdc:	6a 10                	push   $0x10
  801fde:	e8 68 fe ff ff       	call   801e4b <syscall>
  801fe3:	83 c4 18             	add    $0x18,%esp
}
  801fe6:	c9                   	leave  
  801fe7:	c3                   	ret    

00801fe8 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801fe8:	55                   	push   %ebp
  801fe9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801feb:	6a 00                	push   $0x0
  801fed:	6a 00                	push   $0x0
  801fef:	6a 00                	push   $0x0
  801ff1:	6a 00                	push   $0x0
  801ff3:	6a 00                	push   $0x0
  801ff5:	6a 11                	push   $0x11
  801ff7:	e8 4f fe ff ff       	call   801e4b <syscall>
  801ffc:	83 c4 18             	add    $0x18,%esp
}
  801fff:	90                   	nop
  802000:	c9                   	leave  
  802001:	c3                   	ret    

00802002 <sys_cputc>:

void
sys_cputc(const char c)
{
  802002:	55                   	push   %ebp
  802003:	89 e5                	mov    %esp,%ebp
  802005:	83 ec 04             	sub    $0x4,%esp
  802008:	8b 45 08             	mov    0x8(%ebp),%eax
  80200b:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  80200e:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802012:	6a 00                	push   $0x0
  802014:	6a 00                	push   $0x0
  802016:	6a 00                	push   $0x0
  802018:	6a 00                	push   $0x0
  80201a:	50                   	push   %eax
  80201b:	6a 01                	push   $0x1
  80201d:	e8 29 fe ff ff       	call   801e4b <syscall>
  802022:	83 c4 18             	add    $0x18,%esp
}
  802025:	90                   	nop
  802026:	c9                   	leave  
  802027:	c3                   	ret    

00802028 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  802028:	55                   	push   %ebp
  802029:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  80202b:	6a 00                	push   $0x0
  80202d:	6a 00                	push   $0x0
  80202f:	6a 00                	push   $0x0
  802031:	6a 00                	push   $0x0
  802033:	6a 00                	push   $0x0
  802035:	6a 14                	push   $0x14
  802037:	e8 0f fe ff ff       	call   801e4b <syscall>
  80203c:	83 c4 18             	add    $0x18,%esp
}
  80203f:	90                   	nop
  802040:	c9                   	leave  
  802041:	c3                   	ret    

00802042 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  802042:	55                   	push   %ebp
  802043:	89 e5                	mov    %esp,%ebp
  802045:	83 ec 04             	sub    $0x4,%esp
  802048:	8b 45 10             	mov    0x10(%ebp),%eax
  80204b:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  80204e:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802051:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802055:	8b 45 08             	mov    0x8(%ebp),%eax
  802058:	6a 00                	push   $0x0
  80205a:	51                   	push   %ecx
  80205b:	52                   	push   %edx
  80205c:	ff 75 0c             	pushl  0xc(%ebp)
  80205f:	50                   	push   %eax
  802060:	6a 15                	push   $0x15
  802062:	e8 e4 fd ff ff       	call   801e4b <syscall>
  802067:	83 c4 18             	add    $0x18,%esp
}
  80206a:	c9                   	leave  
  80206b:	c3                   	ret    

0080206c <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  80206c:	55                   	push   %ebp
  80206d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  80206f:	8b 55 10             	mov    0x10(%ebp),%edx
  802072:	8b 45 0c             	mov    0xc(%ebp),%eax
  802075:	6a 00                	push   $0x0
  802077:	6a 00                	push   $0x0
  802079:	52                   	push   %edx
  80207a:	50                   	push   %eax
  80207b:	ff 75 08             	pushl  0x8(%ebp)
  80207e:	6a 16                	push   $0x16
  802080:	e8 c6 fd ff ff       	call   801e4b <syscall>
  802085:	83 c4 18             	add    $0x18,%esp
}
  802088:	c9                   	leave  
  802089:	c3                   	ret    

0080208a <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  80208a:	55                   	push   %ebp
  80208b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80208d:	8b 55 0c             	mov    0xc(%ebp),%edx
  802090:	8b 45 08             	mov    0x8(%ebp),%eax
  802093:	6a 00                	push   $0x0
  802095:	6a 00                	push   $0x0
  802097:	6a 00                	push   $0x0
  802099:	52                   	push   %edx
  80209a:	50                   	push   %eax
  80209b:	6a 17                	push   $0x17
  80209d:	e8 a9 fd ff ff       	call   801e4b <syscall>
  8020a2:	83 c4 18             	add    $0x18,%esp
}
  8020a5:	c9                   	leave  
  8020a6:	c3                   	ret    

008020a7 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  8020a7:	55                   	push   %ebp
  8020a8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8020aa:	8b 55 0c             	mov    0xc(%ebp),%edx
  8020ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8020b0:	6a 00                	push   $0x0
  8020b2:	6a 00                	push   $0x0
  8020b4:	6a 00                	push   $0x0
  8020b6:	52                   	push   %edx
  8020b7:	50                   	push   %eax
  8020b8:	6a 18                	push   $0x18
  8020ba:	e8 8c fd ff ff       	call   801e4b <syscall>
  8020bf:	83 c4 18             	add    $0x18,%esp
}
  8020c2:	c9                   	leave  
  8020c3:	c3                   	ret    

008020c4 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8020c4:	55                   	push   %ebp
  8020c5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8020c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8020ca:	6a 00                	push   $0x0
  8020cc:	ff 75 14             	pushl  0x14(%ebp)
  8020cf:	ff 75 10             	pushl  0x10(%ebp)
  8020d2:	ff 75 0c             	pushl  0xc(%ebp)
  8020d5:	50                   	push   %eax
  8020d6:	6a 19                	push   $0x19
  8020d8:	e8 6e fd ff ff       	call   801e4b <syscall>
  8020dd:	83 c4 18             	add    $0x18,%esp
}
  8020e0:	c9                   	leave  
  8020e1:	c3                   	ret    

008020e2 <sys_run_env>:

void sys_run_env(int32 envId)
{
  8020e2:	55                   	push   %ebp
  8020e3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8020e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8020e8:	6a 00                	push   $0x0
  8020ea:	6a 00                	push   $0x0
  8020ec:	6a 00                	push   $0x0
  8020ee:	6a 00                	push   $0x0
  8020f0:	50                   	push   %eax
  8020f1:	6a 1a                	push   $0x1a
  8020f3:	e8 53 fd ff ff       	call   801e4b <syscall>
  8020f8:	83 c4 18             	add    $0x18,%esp
}
  8020fb:	90                   	nop
  8020fc:	c9                   	leave  
  8020fd:	c3                   	ret    

008020fe <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8020fe:	55                   	push   %ebp
  8020ff:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  802101:	8b 45 08             	mov    0x8(%ebp),%eax
  802104:	6a 00                	push   $0x0
  802106:	6a 00                	push   $0x0
  802108:	6a 00                	push   $0x0
  80210a:	6a 00                	push   $0x0
  80210c:	50                   	push   %eax
  80210d:	6a 1b                	push   $0x1b
  80210f:	e8 37 fd ff ff       	call   801e4b <syscall>
  802114:	83 c4 18             	add    $0x18,%esp
}
  802117:	c9                   	leave  
  802118:	c3                   	ret    

00802119 <sys_getenvid>:

int32 sys_getenvid(void)
{
  802119:	55                   	push   %ebp
  80211a:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  80211c:	6a 00                	push   $0x0
  80211e:	6a 00                	push   $0x0
  802120:	6a 00                	push   $0x0
  802122:	6a 00                	push   $0x0
  802124:	6a 00                	push   $0x0
  802126:	6a 05                	push   $0x5
  802128:	e8 1e fd ff ff       	call   801e4b <syscall>
  80212d:	83 c4 18             	add    $0x18,%esp
}
  802130:	c9                   	leave  
  802131:	c3                   	ret    

00802132 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  802132:	55                   	push   %ebp
  802133:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  802135:	6a 00                	push   $0x0
  802137:	6a 00                	push   $0x0
  802139:	6a 00                	push   $0x0
  80213b:	6a 00                	push   $0x0
  80213d:	6a 00                	push   $0x0
  80213f:	6a 06                	push   $0x6
  802141:	e8 05 fd ff ff       	call   801e4b <syscall>
  802146:	83 c4 18             	add    $0x18,%esp
}
  802149:	c9                   	leave  
  80214a:	c3                   	ret    

0080214b <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  80214b:	55                   	push   %ebp
  80214c:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  80214e:	6a 00                	push   $0x0
  802150:	6a 00                	push   $0x0
  802152:	6a 00                	push   $0x0
  802154:	6a 00                	push   $0x0
  802156:	6a 00                	push   $0x0
  802158:	6a 07                	push   $0x7
  80215a:	e8 ec fc ff ff       	call   801e4b <syscall>
  80215f:	83 c4 18             	add    $0x18,%esp
}
  802162:	c9                   	leave  
  802163:	c3                   	ret    

00802164 <sys_exit_env>:


void sys_exit_env(void)
{
  802164:	55                   	push   %ebp
  802165:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  802167:	6a 00                	push   $0x0
  802169:	6a 00                	push   $0x0
  80216b:	6a 00                	push   $0x0
  80216d:	6a 00                	push   $0x0
  80216f:	6a 00                	push   $0x0
  802171:	6a 1c                	push   $0x1c
  802173:	e8 d3 fc ff ff       	call   801e4b <syscall>
  802178:	83 c4 18             	add    $0x18,%esp
}
  80217b:	90                   	nop
  80217c:	c9                   	leave  
  80217d:	c3                   	ret    

0080217e <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  80217e:	55                   	push   %ebp
  80217f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  802181:	6a 00                	push   $0x0
  802183:	6a 00                	push   $0x0
  802185:	ff 75 10             	pushl  0x10(%ebp)
  802188:	ff 75 0c             	pushl  0xc(%ebp)
  80218b:	ff 75 08             	pushl  0x8(%ebp)
  80218e:	6a 13                	push   $0x13
  802190:	e8 b6 fc ff ff       	call   801e4b <syscall>
  802195:	83 c4 18             	add    $0x18,%esp
	return ;
  802198:	90                   	nop
}
  802199:	c9                   	leave  
  80219a:	c3                   	ret    

0080219b <sys_rcr2>:
uint32 sys_rcr2()
{
  80219b:	55                   	push   %ebp
  80219c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  80219e:	6a 00                	push   $0x0
  8021a0:	6a 00                	push   $0x0
  8021a2:	6a 00                	push   $0x0
  8021a4:	6a 00                	push   $0x0
  8021a6:	6a 00                	push   $0x0
  8021a8:	6a 1e                	push   $0x1e
  8021aa:	e8 9c fc ff ff       	call   801e4b <syscall>
  8021af:	83 c4 18             	add    $0x18,%esp
}
  8021b2:	c9                   	leave  
  8021b3:	c3                   	ret    

008021b4 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8021b4:	55                   	push   %ebp
  8021b5:	89 e5                	mov    %esp,%ebp
  8021b7:	83 ec 04             	sub    $0x4,%esp
  8021ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8021bd:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8021c0:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8021c4:	6a 00                	push   $0x0
  8021c6:	6a 00                	push   $0x0
  8021c8:	6a 00                	push   $0x0
  8021ca:	6a 00                	push   $0x0
  8021cc:	50                   	push   %eax
  8021cd:	6a 1f                	push   $0x1f
  8021cf:	e8 77 fc ff ff       	call   801e4b <syscall>
  8021d4:	83 c4 18             	add    $0x18,%esp
	return ;
  8021d7:	90                   	nop
}
  8021d8:	c9                   	leave  
  8021d9:	c3                   	ret    

008021da <rsttst>:
void rsttst()
{
  8021da:	55                   	push   %ebp
  8021db:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8021dd:	6a 00                	push   $0x0
  8021df:	6a 00                	push   $0x0
  8021e1:	6a 00                	push   $0x0
  8021e3:	6a 00                	push   $0x0
  8021e5:	6a 00                	push   $0x0
  8021e7:	6a 21                	push   $0x21
  8021e9:	e8 5d fc ff ff       	call   801e4b <syscall>
  8021ee:	83 c4 18             	add    $0x18,%esp
	return ;
  8021f1:	90                   	nop
}
  8021f2:	c9                   	leave  
  8021f3:	c3                   	ret    

008021f4 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8021f4:	55                   	push   %ebp
  8021f5:	89 e5                	mov    %esp,%ebp
  8021f7:	83 ec 04             	sub    $0x4,%esp
  8021fa:	8b 45 14             	mov    0x14(%ebp),%eax
  8021fd:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  802200:	8b 55 18             	mov    0x18(%ebp),%edx
  802203:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802207:	52                   	push   %edx
  802208:	50                   	push   %eax
  802209:	ff 75 10             	pushl  0x10(%ebp)
  80220c:	ff 75 0c             	pushl  0xc(%ebp)
  80220f:	ff 75 08             	pushl  0x8(%ebp)
  802212:	6a 20                	push   $0x20
  802214:	e8 32 fc ff ff       	call   801e4b <syscall>
  802219:	83 c4 18             	add    $0x18,%esp
	return ;
  80221c:	90                   	nop
}
  80221d:	c9                   	leave  
  80221e:	c3                   	ret    

0080221f <chktst>:
void chktst(uint32 n)
{
  80221f:	55                   	push   %ebp
  802220:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  802222:	6a 00                	push   $0x0
  802224:	6a 00                	push   $0x0
  802226:	6a 00                	push   $0x0
  802228:	6a 00                	push   $0x0
  80222a:	ff 75 08             	pushl  0x8(%ebp)
  80222d:	6a 22                	push   $0x22
  80222f:	e8 17 fc ff ff       	call   801e4b <syscall>
  802234:	83 c4 18             	add    $0x18,%esp
	return ;
  802237:	90                   	nop
}
  802238:	c9                   	leave  
  802239:	c3                   	ret    

0080223a <inctst>:

void inctst()
{
  80223a:	55                   	push   %ebp
  80223b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  80223d:	6a 00                	push   $0x0
  80223f:	6a 00                	push   $0x0
  802241:	6a 00                	push   $0x0
  802243:	6a 00                	push   $0x0
  802245:	6a 00                	push   $0x0
  802247:	6a 23                	push   $0x23
  802249:	e8 fd fb ff ff       	call   801e4b <syscall>
  80224e:	83 c4 18             	add    $0x18,%esp
	return ;
  802251:	90                   	nop
}
  802252:	c9                   	leave  
  802253:	c3                   	ret    

00802254 <gettst>:
uint32 gettst()
{
  802254:	55                   	push   %ebp
  802255:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  802257:	6a 00                	push   $0x0
  802259:	6a 00                	push   $0x0
  80225b:	6a 00                	push   $0x0
  80225d:	6a 00                	push   $0x0
  80225f:	6a 00                	push   $0x0
  802261:	6a 24                	push   $0x24
  802263:	e8 e3 fb ff ff       	call   801e4b <syscall>
  802268:	83 c4 18             	add    $0x18,%esp
}
  80226b:	c9                   	leave  
  80226c:	c3                   	ret    

0080226d <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  80226d:	55                   	push   %ebp
  80226e:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  802270:	6a 00                	push   $0x0
  802272:	6a 00                	push   $0x0
  802274:	6a 00                	push   $0x0
  802276:	6a 00                	push   $0x0
  802278:	6a 00                	push   $0x0
  80227a:	6a 25                	push   $0x25
  80227c:	e8 ca fb ff ff       	call   801e4b <syscall>
  802281:	83 c4 18             	add    $0x18,%esp
  802284:	a3 48 40 80 00       	mov    %eax,0x804048
	return uheapPlaceStrategy ;
  802289:	a1 48 40 80 00       	mov    0x804048,%eax
}
  80228e:	c9                   	leave  
  80228f:	c3                   	ret    

00802290 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  802290:	55                   	push   %ebp
  802291:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  802293:	8b 45 08             	mov    0x8(%ebp),%eax
  802296:	a3 48 40 80 00       	mov    %eax,0x804048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  80229b:	6a 00                	push   $0x0
  80229d:	6a 00                	push   $0x0
  80229f:	6a 00                	push   $0x0
  8022a1:	6a 00                	push   $0x0
  8022a3:	ff 75 08             	pushl  0x8(%ebp)
  8022a6:	6a 26                	push   $0x26
  8022a8:	e8 9e fb ff ff       	call   801e4b <syscall>
  8022ad:	83 c4 18             	add    $0x18,%esp
	return ;
  8022b0:	90                   	nop
}
  8022b1:	c9                   	leave  
  8022b2:	c3                   	ret    

008022b3 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8022b3:	55                   	push   %ebp
  8022b4:	89 e5                	mov    %esp,%ebp
  8022b6:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8022b7:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8022ba:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8022bd:	8b 55 0c             	mov    0xc(%ebp),%edx
  8022c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8022c3:	6a 00                	push   $0x0
  8022c5:	53                   	push   %ebx
  8022c6:	51                   	push   %ecx
  8022c7:	52                   	push   %edx
  8022c8:	50                   	push   %eax
  8022c9:	6a 27                	push   $0x27
  8022cb:	e8 7b fb ff ff       	call   801e4b <syscall>
  8022d0:	83 c4 18             	add    $0x18,%esp
}
  8022d3:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8022d6:	c9                   	leave  
  8022d7:	c3                   	ret    

008022d8 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8022d8:	55                   	push   %ebp
  8022d9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8022db:	8b 55 0c             	mov    0xc(%ebp),%edx
  8022de:	8b 45 08             	mov    0x8(%ebp),%eax
  8022e1:	6a 00                	push   $0x0
  8022e3:	6a 00                	push   $0x0
  8022e5:	6a 00                	push   $0x0
  8022e7:	52                   	push   %edx
  8022e8:	50                   	push   %eax
  8022e9:	6a 28                	push   $0x28
  8022eb:	e8 5b fb ff ff       	call   801e4b <syscall>
  8022f0:	83 c4 18             	add    $0x18,%esp
}
  8022f3:	c9                   	leave  
  8022f4:	c3                   	ret    

008022f5 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8022f5:	55                   	push   %ebp
  8022f6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8022f8:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8022fb:	8b 55 0c             	mov    0xc(%ebp),%edx
  8022fe:	8b 45 08             	mov    0x8(%ebp),%eax
  802301:	6a 00                	push   $0x0
  802303:	51                   	push   %ecx
  802304:	ff 75 10             	pushl  0x10(%ebp)
  802307:	52                   	push   %edx
  802308:	50                   	push   %eax
  802309:	6a 29                	push   $0x29
  80230b:	e8 3b fb ff ff       	call   801e4b <syscall>
  802310:	83 c4 18             	add    $0x18,%esp
}
  802313:	c9                   	leave  
  802314:	c3                   	ret    

00802315 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  802315:	55                   	push   %ebp
  802316:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  802318:	6a 00                	push   $0x0
  80231a:	6a 00                	push   $0x0
  80231c:	ff 75 10             	pushl  0x10(%ebp)
  80231f:	ff 75 0c             	pushl  0xc(%ebp)
  802322:	ff 75 08             	pushl  0x8(%ebp)
  802325:	6a 12                	push   $0x12
  802327:	e8 1f fb ff ff       	call   801e4b <syscall>
  80232c:	83 c4 18             	add    $0x18,%esp
	return ;
  80232f:	90                   	nop
}
  802330:	c9                   	leave  
  802331:	c3                   	ret    

00802332 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  802332:	55                   	push   %ebp
  802333:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  802335:	8b 55 0c             	mov    0xc(%ebp),%edx
  802338:	8b 45 08             	mov    0x8(%ebp),%eax
  80233b:	6a 00                	push   $0x0
  80233d:	6a 00                	push   $0x0
  80233f:	6a 00                	push   $0x0
  802341:	52                   	push   %edx
  802342:	50                   	push   %eax
  802343:	6a 2a                	push   $0x2a
  802345:	e8 01 fb ff ff       	call   801e4b <syscall>
  80234a:	83 c4 18             	add    $0x18,%esp
	return;
  80234d:	90                   	nop
}
  80234e:	c9                   	leave  
  80234f:	c3                   	ret    

00802350 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802350:	55                   	push   %ebp
  802351:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  802353:	6a 00                	push   $0x0
  802355:	6a 00                	push   $0x0
  802357:	6a 00                	push   $0x0
  802359:	6a 00                	push   $0x0
  80235b:	6a 00                	push   $0x0
  80235d:	6a 2b                	push   $0x2b
  80235f:	e8 e7 fa ff ff       	call   801e4b <syscall>
  802364:	83 c4 18             	add    $0x18,%esp
}
  802367:	c9                   	leave  
  802368:	c3                   	ret    

00802369 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802369:	55                   	push   %ebp
  80236a:	89 e5                	mov    %esp,%ebp
  80236c:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  80236f:	83 ec 04             	sub    $0x4,%esp
  802372:	68 fb 39 80 00       	push   $0x8039fb
  802377:	68 0a 01 00 00       	push   $0x10a
  80237c:	68 0b 3a 80 00       	push   $0x803a0b
  802381:	e8 d1 0b 00 00       	call   802f57 <_panic>

00802386 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802386:	55                   	push   %ebp
  802387:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802389:	6a 00                	push   $0x0
  80238b:	6a 00                	push   $0x0
  80238d:	6a 00                	push   $0x0
  80238f:	ff 75 0c             	pushl  0xc(%ebp)
  802392:	ff 75 08             	pushl  0x8(%ebp)
  802395:	6a 33                	push   $0x33
  802397:	e8 af fa ff ff       	call   801e4b <syscall>
  80239c:	83 c4 18             	add    $0x18,%esp
	return;
  80239f:	90                   	nop
}
  8023a0:	c9                   	leave  
  8023a1:	c3                   	ret    

008023a2 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  8023a2:	55                   	push   %ebp
  8023a3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  8023a5:	6a 00                	push   $0x0
  8023a7:	6a 00                	push   $0x0
  8023a9:	6a 00                	push   $0x0
  8023ab:	ff 75 0c             	pushl  0xc(%ebp)
  8023ae:	ff 75 08             	pushl  0x8(%ebp)
  8023b1:	6a 34                	push   $0x34
  8023b3:	e8 93 fa ff ff       	call   801e4b <syscall>
  8023b8:	83 c4 18             	add    $0x18,%esp
	return ;
  8023bb:	90                   	nop
}
  8023bc:	c9                   	leave  
  8023bd:	c3                   	ret    

008023be <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  8023be:	55                   	push   %ebp
  8023bf:	89 e5                	mov    %esp,%ebp
  8023c1:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8023c4:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  8023cb:	eb 36                	jmp    802403 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  8023cd:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8023d0:	c1 e0 04             	shl    $0x4,%eax
  8023d3:	05 60 40 80 00       	add    $0x804060,%eax
  8023d8:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8023de:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8023e1:	c1 e0 04             	shl    $0x4,%eax
  8023e4:	05 64 40 80 00       	add    $0x804064,%eax
  8023e9:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8023ef:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8023f2:	c1 e0 04             	shl    $0x4,%eax
  8023f5:	05 6c 40 80 00       	add    $0x80406c,%eax
  8023fa:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802400:	ff 45 fc             	incl   -0x4(%ebp)
  802403:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  802407:	7e c4                	jle    8023cd <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802409:	90                   	nop
  80240a:	c9                   	leave  
  80240b:	c3                   	ret    

0080240c <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  80240c:	55                   	push   %ebp
  80240d:	89 e5                	mov    %esp,%ebp
  80240f:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802412:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802419:	eb 24                	jmp    80243f <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  80241b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80241e:	c1 e0 04             	shl    $0x4,%eax
  802421:	05 6c 40 80 00       	add    $0x80406c,%eax
  802426:	8b 00                	mov    (%eax),%eax
  802428:	83 ec 04             	sub    $0x4,%esp
  80242b:	50                   	push   %eax
  80242c:	ff 75 f4             	pushl  -0xc(%ebp)
  80242f:	68 1c 3a 80 00       	push   $0x803a1c
  802434:	e8 9b e0 ff ff       	call   8004d4 <cprintf>
  802439:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  80243c:	ff 45 f4             	incl   -0xc(%ebp)
  80243f:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802443:	7e d6                	jle    80241b <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802445:	90                   	nop
  802446:	c9                   	leave  
  802447:	c3                   	ret    

00802448 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  802448:	55                   	push   %ebp
  802449:	89 e5                	mov    %esp,%ebp
  80244b:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  80244e:	8b 45 08             	mov    0x8(%ebp),%eax
  802451:	83 e8 0a             	sub    $0xa,%eax
  802454:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  802457:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80245a:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  80245d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802460:	8a 00                	mov    (%eax),%al
  802462:	0f b6 c0             	movzbl %al,%eax
  802465:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  802468:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80246b:	ba 01 00 00 00       	mov    $0x1,%edx
  802470:	88 c1                	mov    %al,%cl
  802472:	d3 e2                	shl    %cl,%edx
  802474:	89 d0                	mov    %edx,%eax

}
  802476:	c9                   	leave  
  802477:	c3                   	ret    

00802478 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  802478:	55                   	push   %ebp
  802479:	89 e5                	mov    %esp,%ebp
  80247b:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  80247e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802482:	75 0a                	jne    80248e <alloc_block+0x16>
  802484:	b8 00 00 00 00       	mov    $0x0,%eax
  802489:	e9 9e 04 00 00       	jmp    80292c <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  80248e:	8b 45 08             	mov    0x8(%ebp),%eax
  802491:	83 c0 0a             	add    $0xa,%eax
  802494:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802497:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  80249e:	eb 1e                	jmp    8024be <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  8024a0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8024a3:	ba 01 00 00 00       	mov    $0x1,%edx
  8024a8:	88 c1                	mov    %al,%cl
  8024aa:	d3 e2                	shl    %cl,%edx
  8024ac:	89 d0                	mov    %edx,%eax
  8024ae:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8024b1:	72 08                	jb     8024bb <alloc_block+0x43>
			level=i;
  8024b3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8024b6:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  8024b9:	eb 09                	jmp    8024c4 <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  8024bb:	ff 45 f0             	incl   -0x10(%ebp)
  8024be:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  8024c2:	7e dc                	jle    8024a0 <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  8024c4:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  8024cb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8024ce:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8024d1:	eb 23                	jmp    8024f6 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  8024d3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8024d6:	c1 e0 04             	shl    $0x4,%eax
  8024d9:	05 6c 40 80 00       	add    $0x80406c,%eax
  8024de:	8b 00                	mov    (%eax),%eax
  8024e0:	85 c0                	test   %eax,%eax
  8024e2:	74 0f                	je     8024f3 <alloc_block+0x7b>
			found = 1;
  8024e4:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  8024eb:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8024ee:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  8024f1:	eb 09                	jmp    8024fc <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  8024f3:	ff 45 e4             	incl   -0x1c(%ebp)
  8024f6:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  8024fa:	7e d7                	jle    8024d3 <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  8024fc:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802500:	0f 85 4e 03 00 00    	jne    802854 <alloc_block+0x3dc>

		void *address = create_buddy_space();
  802506:	e8 46 f2 ff ff       	call   801751 <create_buddy_space>
  80250b:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  80250e:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802512:	75 0a                	jne    80251e <alloc_block+0xa6>
  802514:	b8 00 00 00 00       	mov    $0x0,%eax
  802519:	e9 0e 04 00 00       	jmp    80292c <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  80251e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802521:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  802524:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802527:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  80252a:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80252d:	05 00 08 00 00       	add    $0x800,%eax
  802532:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  802535:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802538:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  80253b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80253e:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  802542:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802545:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  802548:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80254b:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  80254f:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802552:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  802555:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  802559:	75 14                	jne    80256f <alloc_block+0xf7>
  80255b:	83 ec 04             	sub    $0x4,%esp
  80255e:	68 2c 3a 80 00       	push   $0x803a2c
  802563:	6a 5a                	push   $0x5a
  802565:	68 4f 3a 80 00       	push   $0x803a4f
  80256a:	e8 e8 09 00 00       	call   802f57 <_panic>
  80256f:	8b 15 10 41 80 00    	mov    0x804110,%edx
  802575:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802578:	89 50 02             	mov    %edx,0x2(%eax)
  80257b:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80257e:	8b 40 02             	mov    0x2(%eax),%eax
  802581:	85 c0                	test   %eax,%eax
  802583:	74 0d                	je     802592 <alloc_block+0x11a>
  802585:	a1 10 41 80 00       	mov    0x804110,%eax
  80258a:	8b 55 cc             	mov    -0x34(%ebp),%edx
  80258d:	89 50 06             	mov    %edx,0x6(%eax)
  802590:	eb 08                	jmp    80259a <alloc_block+0x122>
  802592:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802595:	a3 14 41 80 00       	mov    %eax,0x804114
  80259a:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80259d:	a3 10 41 80 00       	mov    %eax,0x804110
  8025a2:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8025a5:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8025ac:	a1 1c 41 80 00       	mov    0x80411c,%eax
  8025b1:	40                   	inc    %eax
  8025b2:	a3 1c 41 80 00       	mov    %eax,0x80411c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  8025b7:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  8025bb:	75 14                	jne    8025d1 <alloc_block+0x159>
  8025bd:	83 ec 04             	sub    $0x4,%esp
  8025c0:	68 2c 3a 80 00       	push   $0x803a2c
  8025c5:	6a 5b                	push   $0x5b
  8025c7:	68 4f 3a 80 00       	push   $0x803a4f
  8025cc:	e8 86 09 00 00       	call   802f57 <_panic>
  8025d1:	8b 15 10 41 80 00    	mov    0x804110,%edx
  8025d7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8025da:	89 50 02             	mov    %edx,0x2(%eax)
  8025dd:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8025e0:	8b 40 02             	mov    0x2(%eax),%eax
  8025e3:	85 c0                	test   %eax,%eax
  8025e5:	74 0d                	je     8025f4 <alloc_block+0x17c>
  8025e7:	a1 10 41 80 00       	mov    0x804110,%eax
  8025ec:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8025ef:	89 50 06             	mov    %edx,0x6(%eax)
  8025f2:	eb 08                	jmp    8025fc <alloc_block+0x184>
  8025f4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8025f7:	a3 14 41 80 00       	mov    %eax,0x804114
  8025fc:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8025ff:	a3 10 41 80 00       	mov    %eax,0x804110
  802604:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802607:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80260e:	a1 1c 41 80 00       	mov    0x80411c,%eax
  802613:	40                   	inc    %eax
  802614:	a3 1c 41 80 00       	mov    %eax,0x80411c
		first_free_level=BUDDY_UPPER_LEVEL;
  802619:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  802620:	e9 2f 02 00 00       	jmp    802854 <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  802625:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802628:	c1 e0 04             	shl    $0x4,%eax
  80262b:	05 60 40 80 00       	add    $0x804060,%eax
  802630:	8b 00                	mov    (%eax),%eax
  802632:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  802635:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802639:	75 14                	jne    80264f <alloc_block+0x1d7>
  80263b:	83 ec 04             	sub    $0x4,%esp
  80263e:	68 67 3a 80 00       	push   $0x803a67
  802643:	6a 62                	push   $0x62
  802645:	68 4f 3a 80 00       	push   $0x803a4f
  80264a:	e8 08 09 00 00       	call   802f57 <_panic>
  80264f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802652:	8b 40 02             	mov    0x2(%eax),%eax
  802655:	85 c0                	test   %eax,%eax
  802657:	74 11                	je     80266a <alloc_block+0x1f2>
  802659:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80265c:	8b 40 02             	mov    0x2(%eax),%eax
  80265f:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802662:	8b 52 06             	mov    0x6(%edx),%edx
  802665:	89 50 06             	mov    %edx,0x6(%eax)
  802668:	eb 14                	jmp    80267e <alloc_block+0x206>
  80266a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80266d:	8b 40 06             	mov    0x6(%eax),%eax
  802670:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802673:	c1 e2 04             	shl    $0x4,%edx
  802676:	81 c2 64 40 80 00    	add    $0x804064,%edx
  80267c:	89 02                	mov    %eax,(%edx)
  80267e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802681:	8b 40 06             	mov    0x6(%eax),%eax
  802684:	85 c0                	test   %eax,%eax
  802686:	74 11                	je     802699 <alloc_block+0x221>
  802688:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80268b:	8b 40 06             	mov    0x6(%eax),%eax
  80268e:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802691:	8b 52 02             	mov    0x2(%edx),%edx
  802694:	89 50 02             	mov    %edx,0x2(%eax)
  802697:	eb 14                	jmp    8026ad <alloc_block+0x235>
  802699:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80269c:	8b 40 02             	mov    0x2(%eax),%eax
  80269f:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8026a2:	c1 e2 04             	shl    $0x4,%edx
  8026a5:	81 c2 60 40 80 00    	add    $0x804060,%edx
  8026ab:	89 02                	mov    %eax,(%edx)
  8026ad:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8026b0:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8026b7:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8026ba:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8026c1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026c4:	c1 e0 04             	shl    $0x4,%eax
  8026c7:	05 6c 40 80 00       	add    $0x80406c,%eax
  8026cc:	8b 00                	mov    (%eax),%eax
  8026ce:	8d 50 ff             	lea    -0x1(%eax),%edx
  8026d1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026d4:	c1 e0 04             	shl    $0x4,%eax
  8026d7:	05 6c 40 80 00       	add    $0x80406c,%eax
  8026dc:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  8026de:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026e1:	48                   	dec    %eax
  8026e2:	ba 01 00 00 00       	mov    $0x1,%edx
  8026e7:	88 c1                	mov    %al,%cl
  8026e9:	d3 e2                	shl    %cl,%edx
  8026eb:	89 d0                	mov    %edx,%eax
  8026ed:	89 c2                	mov    %eax,%edx
  8026ef:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8026f2:	31 d0                	xor    %edx,%eax
  8026f4:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  8026f7:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8026fa:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  8026fd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802700:	8d 50 ff             	lea    -0x1(%eax),%edx
  802703:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802706:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  802708:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80270b:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  80270f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802712:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802716:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802719:	8d 50 ff             	lea    -0x1(%eax),%edx
  80271c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80271f:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  802721:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802725:	75 14                	jne    80273b <alloc_block+0x2c3>
  802727:	83 ec 04             	sub    $0x4,%esp
  80272a:	68 2c 3a 80 00       	push   $0x803a2c
  80272f:	6a 69                	push   $0x69
  802731:	68 4f 3a 80 00       	push   $0x803a4f
  802736:	e8 1c 08 00 00       	call   802f57 <_panic>
  80273b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80273e:	48                   	dec    %eax
  80273f:	c1 e0 04             	shl    $0x4,%eax
  802742:	05 60 40 80 00       	add    $0x804060,%eax
  802747:	8b 10                	mov    (%eax),%edx
  802749:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80274c:	89 50 02             	mov    %edx,0x2(%eax)
  80274f:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802752:	8b 40 02             	mov    0x2(%eax),%eax
  802755:	85 c0                	test   %eax,%eax
  802757:	74 16                	je     80276f <alloc_block+0x2f7>
  802759:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80275c:	48                   	dec    %eax
  80275d:	c1 e0 04             	shl    $0x4,%eax
  802760:	05 60 40 80 00       	add    $0x804060,%eax
  802765:	8b 00                	mov    (%eax),%eax
  802767:	8b 55 c0             	mov    -0x40(%ebp),%edx
  80276a:	89 50 06             	mov    %edx,0x6(%eax)
  80276d:	eb 12                	jmp    802781 <alloc_block+0x309>
  80276f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802772:	48                   	dec    %eax
  802773:	c1 e0 04             	shl    $0x4,%eax
  802776:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  80277c:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80277f:	89 02                	mov    %eax,(%edx)
  802781:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802784:	48                   	dec    %eax
  802785:	c1 e0 04             	shl    $0x4,%eax
  802788:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  80278e:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802791:	89 02                	mov    %eax,(%edx)
  802793:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802796:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80279d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8027a0:	48                   	dec    %eax
  8027a1:	89 c2                	mov    %eax,%edx
  8027a3:	c1 e2 04             	shl    $0x4,%edx
  8027a6:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  8027ac:	8b 12                	mov    (%edx),%edx
  8027ae:	42                   	inc    %edx
  8027af:	c1 e0 04             	shl    $0x4,%eax
  8027b2:	05 6c 40 80 00       	add    $0x80406c,%eax
  8027b7:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  8027b9:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  8027bd:	75 14                	jne    8027d3 <alloc_block+0x35b>
  8027bf:	83 ec 04             	sub    $0x4,%esp
  8027c2:	68 2c 3a 80 00       	push   $0x803a2c
  8027c7:	6a 6a                	push   $0x6a
  8027c9:	68 4f 3a 80 00       	push   $0x803a4f
  8027ce:	e8 84 07 00 00       	call   802f57 <_panic>
  8027d3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8027d6:	48                   	dec    %eax
  8027d7:	c1 e0 04             	shl    $0x4,%eax
  8027da:	05 60 40 80 00       	add    $0x804060,%eax
  8027df:	8b 10                	mov    (%eax),%edx
  8027e1:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8027e4:	89 50 02             	mov    %edx,0x2(%eax)
  8027e7:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8027ea:	8b 40 02             	mov    0x2(%eax),%eax
  8027ed:	85 c0                	test   %eax,%eax
  8027ef:	74 16                	je     802807 <alloc_block+0x38f>
  8027f1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8027f4:	48                   	dec    %eax
  8027f5:	c1 e0 04             	shl    $0x4,%eax
  8027f8:	05 60 40 80 00       	add    $0x804060,%eax
  8027fd:	8b 00                	mov    (%eax),%eax
  8027ff:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802802:	89 50 06             	mov    %edx,0x6(%eax)
  802805:	eb 12                	jmp    802819 <alloc_block+0x3a1>
  802807:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80280a:	48                   	dec    %eax
  80280b:	c1 e0 04             	shl    $0x4,%eax
  80280e:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802814:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802817:	89 02                	mov    %eax,(%edx)
  802819:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80281c:	48                   	dec    %eax
  80281d:	c1 e0 04             	shl    $0x4,%eax
  802820:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802826:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802829:	89 02                	mov    %eax,(%edx)
  80282b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80282e:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802835:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802838:	48                   	dec    %eax
  802839:	89 c2                	mov    %eax,%edx
  80283b:	c1 e2 04             	shl    $0x4,%edx
  80283e:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802844:	8b 12                	mov    (%edx),%edx
  802846:	42                   	inc    %edx
  802847:	c1 e0 04             	shl    $0x4,%eax
  80284a:	05 6c 40 80 00       	add    $0x80406c,%eax
  80284f:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  802851:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  802854:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802857:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80285a:	0f 87 c5 fd ff ff    	ja     802625 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  802860:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802863:	c1 e0 04             	shl    $0x4,%eax
  802866:	05 60 40 80 00       	add    $0x804060,%eax
  80286b:	8b 00                	mov    (%eax),%eax
  80286d:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  802870:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  802874:	75 14                	jne    80288a <alloc_block+0x412>
  802876:	83 ec 04             	sub    $0x4,%esp
  802879:	68 67 3a 80 00       	push   $0x803a67
  80287e:	6a 6e                	push   $0x6e
  802880:	68 4f 3a 80 00       	push   $0x803a4f
  802885:	e8 cd 06 00 00       	call   802f57 <_panic>
  80288a:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80288d:	8b 40 02             	mov    0x2(%eax),%eax
  802890:	85 c0                	test   %eax,%eax
  802892:	74 11                	je     8028a5 <alloc_block+0x42d>
  802894:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802897:	8b 40 02             	mov    0x2(%eax),%eax
  80289a:	8b 55 bc             	mov    -0x44(%ebp),%edx
  80289d:	8b 52 06             	mov    0x6(%edx),%edx
  8028a0:	89 50 06             	mov    %edx,0x6(%eax)
  8028a3:	eb 14                	jmp    8028b9 <alloc_block+0x441>
  8028a5:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8028a8:	8b 40 06             	mov    0x6(%eax),%eax
  8028ab:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8028ae:	c1 e2 04             	shl    $0x4,%edx
  8028b1:	81 c2 64 40 80 00    	add    $0x804064,%edx
  8028b7:	89 02                	mov    %eax,(%edx)
  8028b9:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8028bc:	8b 40 06             	mov    0x6(%eax),%eax
  8028bf:	85 c0                	test   %eax,%eax
  8028c1:	74 11                	je     8028d4 <alloc_block+0x45c>
  8028c3:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8028c6:	8b 40 06             	mov    0x6(%eax),%eax
  8028c9:	8b 55 bc             	mov    -0x44(%ebp),%edx
  8028cc:	8b 52 02             	mov    0x2(%edx),%edx
  8028cf:	89 50 02             	mov    %edx,0x2(%eax)
  8028d2:	eb 14                	jmp    8028e8 <alloc_block+0x470>
  8028d4:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8028d7:	8b 40 02             	mov    0x2(%eax),%eax
  8028da:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8028dd:	c1 e2 04             	shl    $0x4,%edx
  8028e0:	81 c2 60 40 80 00    	add    $0x804060,%edx
  8028e6:	89 02                	mov    %eax,(%edx)
  8028e8:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8028eb:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8028f2:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8028f5:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8028fc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028ff:	c1 e0 04             	shl    $0x4,%eax
  802902:	05 6c 40 80 00       	add    $0x80406c,%eax
  802907:	8b 00                	mov    (%eax),%eax
  802909:	8d 50 ff             	lea    -0x1(%eax),%edx
  80290c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80290f:	c1 e0 04             	shl    $0x4,%eax
  802912:	05 6c 40 80 00       	add    $0x80406c,%eax
  802917:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  802919:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80291c:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  802920:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802923:	83 c0 0a             	add    $0xa,%eax
  802926:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  802929:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  80292c:	c9                   	leave  
  80292d:	c3                   	ret    

0080292e <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  80292e:	55                   	push   %ebp
  80292f:	89 e5                	mov    %esp,%ebp
  802931:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  802934:	8b 45 08             	mov    0x8(%ebp),%eax
  802937:	83 e8 0a             	sub    $0xa,%eax
  80293a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  80293d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802940:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  802943:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802946:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  80294a:	e9 1a 01 00 00       	jmp    802a69 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  80294f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802952:	83 c0 0a             	add    $0xa,%eax
  802955:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  802958:	ff 75 ec             	pushl  -0x14(%ebp)
  80295b:	e8 e8 fa ff ff       	call   802448 <get_block_size>
  802960:	83 c4 04             	add    $0x4,%esp
  802963:	33 45 f4             	xor    -0xc(%ebp),%eax
  802966:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  802969:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80296c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  80296f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802972:	8a 40 01             	mov    0x1(%eax),%al
  802975:	3c 01                	cmp    $0x1,%al
  802977:	0f 85 f9 00 00 00    	jne    802a76 <free_block+0x148>
  80297d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802980:	8a 10                	mov    (%eax),%dl
  802982:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802985:	8a 00                	mov    (%eax),%al
  802987:	38 c2                	cmp    %al,%dl
  802989:	0f 85 e7 00 00 00    	jne    802a76 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  80298f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802992:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802995:	73 06                	jae    80299d <free_block+0x6f>
  802997:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80299a:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  80299d:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8029a1:	75 17                	jne    8029ba <free_block+0x8c>
  8029a3:	83 ec 04             	sub    $0x4,%esp
  8029a6:	68 67 3a 80 00       	push   $0x803a67
  8029ab:	68 83 00 00 00       	push   $0x83
  8029b0:	68 4f 3a 80 00       	push   $0x803a4f
  8029b5:	e8 9d 05 00 00       	call   802f57 <_panic>
  8029ba:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029bd:	8b 40 02             	mov    0x2(%eax),%eax
  8029c0:	85 c0                	test   %eax,%eax
  8029c2:	74 11                	je     8029d5 <free_block+0xa7>
  8029c4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029c7:	8b 40 02             	mov    0x2(%eax),%eax
  8029ca:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8029cd:	8b 52 06             	mov    0x6(%edx),%edx
  8029d0:	89 50 06             	mov    %edx,0x6(%eax)
  8029d3:	eb 19                	jmp    8029ee <free_block+0xc0>
  8029d5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029d8:	8a 00                	mov    (%eax),%al
  8029da:	0f b6 d0             	movzbl %al,%edx
  8029dd:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029e0:	8b 40 06             	mov    0x6(%eax),%eax
  8029e3:	c1 e2 04             	shl    $0x4,%edx
  8029e6:	81 c2 64 40 80 00    	add    $0x804064,%edx
  8029ec:	89 02                	mov    %eax,(%edx)
  8029ee:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029f1:	8b 40 06             	mov    0x6(%eax),%eax
  8029f4:	85 c0                	test   %eax,%eax
  8029f6:	74 11                	je     802a09 <free_block+0xdb>
  8029f8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029fb:	8b 40 06             	mov    0x6(%eax),%eax
  8029fe:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802a01:	8b 52 02             	mov    0x2(%edx),%edx
  802a04:	89 50 02             	mov    %edx,0x2(%eax)
  802a07:	eb 19                	jmp    802a22 <free_block+0xf4>
  802a09:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a0c:	8a 00                	mov    (%eax),%al
  802a0e:	0f b6 d0             	movzbl %al,%edx
  802a11:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a14:	8b 40 02             	mov    0x2(%eax),%eax
  802a17:	c1 e2 04             	shl    $0x4,%edx
  802a1a:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802a20:	89 02                	mov    %eax,(%edx)
  802a22:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a25:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802a2c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a2f:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802a36:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a39:	8a 00                	mov    (%eax),%al
  802a3b:	0f b6 c0             	movzbl %al,%eax
  802a3e:	89 c2                	mov    %eax,%edx
  802a40:	c1 e2 04             	shl    $0x4,%edx
  802a43:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802a49:	8b 12                	mov    (%edx),%edx
  802a4b:	4a                   	dec    %edx
  802a4c:	c1 e0 04             	shl    $0x4,%eax
  802a4f:	05 6c 40 80 00       	add    $0x80406c,%eax
  802a54:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  802a56:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a59:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  802a5c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a5f:	8a 00                	mov    (%eax),%al
  802a61:	8d 50 01             	lea    0x1(%eax),%edx
  802a64:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a67:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802a69:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a6c:	8a 00                	mov    (%eax),%al
  802a6e:	3c 0b                	cmp    $0xb,%al
  802a70:	0f 86 d9 fe ff ff    	jbe    80294f <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  802a76:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a79:	8a 00                	mov    (%eax),%al
  802a7b:	3c 0b                	cmp    $0xb,%al
  802a7d:	76 1c                	jbe    802a9b <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802a7f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a82:	83 c0 0a             	add    $0xa,%eax
  802a85:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  802a88:	83 ec 0c             	sub    $0xc,%esp
  802a8b:	ff 75 e0             	pushl  -0x20(%ebp)
  802a8e:	e8 08 ed ff ff       	call   80179b <delete_buddy_space>
  802a93:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  802a96:	e9 af 00 00 00       	jmp    802b4a <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  802a9b:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  802a9f:	75 17                	jne    802ab8 <free_block+0x18a>
  802aa1:	83 ec 04             	sub    $0x4,%esp
  802aa4:	68 2c 3a 80 00       	push   $0x803a2c
  802aa9:	68 8d 00 00 00       	push   $0x8d
  802aae:	68 4f 3a 80 00       	push   $0x803a4f
  802ab3:	e8 9f 04 00 00       	call   802f57 <_panic>
  802ab8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802abb:	8a 00                	mov    (%eax),%al
  802abd:	0f b6 c0             	movzbl %al,%eax
  802ac0:	c1 e0 04             	shl    $0x4,%eax
  802ac3:	05 60 40 80 00       	add    $0x804060,%eax
  802ac8:	8b 10                	mov    (%eax),%edx
  802aca:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802acd:	89 50 02             	mov    %edx,0x2(%eax)
  802ad0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ad3:	8b 40 02             	mov    0x2(%eax),%eax
  802ad6:	85 c0                	test   %eax,%eax
  802ad8:	74 1a                	je     802af4 <free_block+0x1c6>
  802ada:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802add:	8a 00                	mov    (%eax),%al
  802adf:	0f b6 c0             	movzbl %al,%eax
  802ae2:	c1 e0 04             	shl    $0x4,%eax
  802ae5:	05 60 40 80 00       	add    $0x804060,%eax
  802aea:	8b 00                	mov    (%eax),%eax
  802aec:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802aef:	89 50 06             	mov    %edx,0x6(%eax)
  802af2:	eb 16                	jmp    802b0a <free_block+0x1dc>
  802af4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802af7:	8a 00                	mov    (%eax),%al
  802af9:	0f b6 c0             	movzbl %al,%eax
  802afc:	c1 e0 04             	shl    $0x4,%eax
  802aff:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802b05:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b08:	89 02                	mov    %eax,(%edx)
  802b0a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b0d:	8a 00                	mov    (%eax),%al
  802b0f:	0f b6 c0             	movzbl %al,%eax
  802b12:	c1 e0 04             	shl    $0x4,%eax
  802b15:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802b1b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b1e:	89 02                	mov    %eax,(%edx)
  802b20:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b23:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802b2a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b2d:	8a 00                	mov    (%eax),%al
  802b2f:	0f b6 c0             	movzbl %al,%eax
  802b32:	89 c2                	mov    %eax,%edx
  802b34:	c1 e2 04             	shl    $0x4,%edx
  802b37:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802b3d:	8b 12                	mov    (%edx),%edx
  802b3f:	42                   	inc    %edx
  802b40:	c1 e0 04             	shl    $0x4,%eax
  802b43:	05 6c 40 80 00       	add    $0x80406c,%eax
  802b48:	89 10                	mov    %edx,(%eax)
}
  802b4a:	90                   	nop
  802b4b:	c9                   	leave  
  802b4c:	c3                   	ret    

00802b4d <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  802b4d:	55                   	push   %ebp
  802b4e:	89 e5                	mov    %esp,%ebp
  802b50:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if(va==NULL) return alloc_block(newSize);
  802b53:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802b57:	75 13                	jne    802b6c <realloc_block+0x1f>
  802b59:	83 ec 0c             	sub    $0xc,%esp
  802b5c:	ff 75 0c             	pushl  0xc(%ebp)
  802b5f:	e8 14 f9 ff ff       	call   802478 <alloc_block>
  802b64:	83 c4 10             	add    $0x10,%esp
  802b67:	e9 a7 03 00 00       	jmp    802f13 <realloc_block+0x3c6>
	if(newSize==0){
  802b6c:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802b70:	75 18                	jne    802b8a <realloc_block+0x3d>
		free_block(va);
  802b72:	83 ec 0c             	sub    $0xc,%esp
  802b75:	ff 75 08             	pushl  0x8(%ebp)
  802b78:	e8 b1 fd ff ff       	call   80292e <free_block>
  802b7d:	83 c4 10             	add    $0x10,%esp
		return NULL;
  802b80:	b8 00 00 00 00       	mov    $0x0,%eax
  802b85:	e9 89 03 00 00       	jmp    802f13 <realloc_block+0x3c6>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
  802b8a:	8b 45 08             	mov    0x8(%ebp),%eax
  802b8d:	83 e8 0a             	sub    $0xa,%eax
  802b90:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
  802b93:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802b96:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 real_size= newSize+META_DATA_SIZE;
  802b99:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b9c:	83 c0 0a             	add    $0xa,%eax
  802b9f:	89 45 dc             	mov    %eax,-0x24(%ebp)
	int needed_level=-1;
  802ba2:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  802ba9:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802bb0:	eb 1e                	jmp    802bd0 <realloc_block+0x83>
		if(BLOCK_SIZE(i)>=real_size){
  802bb2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802bb5:	ba 01 00 00 00       	mov    $0x1,%edx
  802bba:	88 c1                	mov    %al,%cl
  802bbc:	d3 e2                	shl    %cl,%edx
  802bbe:	89 d0                	mov    %edx,%eax
  802bc0:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  802bc3:	72 08                	jb     802bcd <realloc_block+0x80>
			needed_level=i;
  802bc5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802bc8:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802bcb:	eb 09                	jmp    802bd6 <realloc_block+0x89>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
	uint32 real_size= newSize+META_DATA_SIZE;
	int needed_level=-1;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  802bcd:	ff 45 f0             	incl   -0x10(%ebp)
  802bd0:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802bd4:	7e dc                	jle    802bb2 <realloc_block+0x65>
		if(BLOCK_SIZE(i)>=real_size){
			needed_level=i;
			break;
		}
	}
	if(needed_level==-1) return NULL;
  802bd6:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  802bda:	75 0a                	jne    802be6 <realloc_block+0x99>
  802bdc:	b8 00 00 00 00       	mov    $0x0,%eax
  802be1:	e9 2d 03 00 00       	jmp    802f13 <realloc_block+0x3c6>
	if(needed_level<=cur->level){
  802be6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802be9:	8a 00                	mov    (%eax),%al
  802beb:	0f b6 c0             	movzbl %al,%eax
  802bee:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802bf1:	0f 8c 0b 01 00 00    	jl     802d02 <realloc_block+0x1b5>
		while(cur->level>needed_level){
  802bf7:	e9 ed 00 00 00       	jmp    802ce9 <realloc_block+0x19c>
			uint32 baddress= (address^BLOCK_SIZE((cur->level-1)));
  802bfc:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802bff:	8a 00                	mov    (%eax),%al
  802c01:	0f b6 c0             	movzbl %al,%eax
  802c04:	48                   	dec    %eax
  802c05:	ba 01 00 00 00       	mov    $0x1,%edx
  802c0a:	88 c1                	mov    %al,%cl
  802c0c:	d3 e2                	shl    %cl,%edx
  802c0e:	89 d0                	mov    %edx,%eax
  802c10:	33 45 e4             	xor    -0x1c(%ebp),%eax
  802c13:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)baddress;
  802c16:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802c19:	89 45 d4             	mov    %eax,-0x2c(%ebp)
			cur->level--;
  802c1c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802c1f:	8a 00                	mov    (%eax),%al
  802c21:	8d 50 ff             	lea    -0x1(%eax),%edx
  802c24:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802c27:	88 10                	mov    %dl,(%eax)
			buddy->level=cur->level;
  802c29:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802c2c:	8a 10                	mov    (%eax),%dl
  802c2e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c31:	88 10                	mov    %dl,(%eax)
			buddy->is_free=1;
  802c33:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c36:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
  802c3a:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802c3e:	75 17                	jne    802c57 <realloc_block+0x10a>
  802c40:	83 ec 04             	sub    $0x4,%esp
  802c43:	68 2c 3a 80 00       	push   $0x803a2c
  802c48:	68 b4 00 00 00       	push   $0xb4
  802c4d:	68 4f 3a 80 00       	push   $0x803a4f
  802c52:	e8 00 03 00 00       	call   802f57 <_panic>
  802c57:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c5a:	8a 00                	mov    (%eax),%al
  802c5c:	0f b6 c0             	movzbl %al,%eax
  802c5f:	c1 e0 04             	shl    $0x4,%eax
  802c62:	05 60 40 80 00       	add    $0x804060,%eax
  802c67:	8b 10                	mov    (%eax),%edx
  802c69:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c6c:	89 50 02             	mov    %edx,0x2(%eax)
  802c6f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c72:	8b 40 02             	mov    0x2(%eax),%eax
  802c75:	85 c0                	test   %eax,%eax
  802c77:	74 1a                	je     802c93 <realloc_block+0x146>
  802c79:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c7c:	8a 00                	mov    (%eax),%al
  802c7e:	0f b6 c0             	movzbl %al,%eax
  802c81:	c1 e0 04             	shl    $0x4,%eax
  802c84:	05 60 40 80 00       	add    $0x804060,%eax
  802c89:	8b 00                	mov    (%eax),%eax
  802c8b:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802c8e:	89 50 06             	mov    %edx,0x6(%eax)
  802c91:	eb 16                	jmp    802ca9 <realloc_block+0x15c>
  802c93:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c96:	8a 00                	mov    (%eax),%al
  802c98:	0f b6 c0             	movzbl %al,%eax
  802c9b:	c1 e0 04             	shl    $0x4,%eax
  802c9e:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802ca4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ca7:	89 02                	mov    %eax,(%edx)
  802ca9:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802cac:	8a 00                	mov    (%eax),%al
  802cae:	0f b6 c0             	movzbl %al,%eax
  802cb1:	c1 e0 04             	shl    $0x4,%eax
  802cb4:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802cba:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802cbd:	89 02                	mov    %eax,(%edx)
  802cbf:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802cc2:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802cc9:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ccc:	8a 00                	mov    (%eax),%al
  802cce:	0f b6 c0             	movzbl %al,%eax
  802cd1:	89 c2                	mov    %eax,%edx
  802cd3:	c1 e2 04             	shl    $0x4,%edx
  802cd6:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802cdc:	8b 12                	mov    (%edx),%edx
  802cde:	42                   	inc    %edx
  802cdf:	c1 e0 04             	shl    $0x4,%eax
  802ce2:	05 6c 40 80 00       	add    $0x80406c,%eax
  802ce7:	89 10                	mov    %edx,(%eax)
			break;
		}
	}
	if(needed_level==-1) return NULL;
	if(needed_level<=cur->level){
		while(cur->level>needed_level){
  802ce9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802cec:	8a 00                	mov    (%eax),%al
  802cee:	0f b6 c0             	movzbl %al,%eax
  802cf1:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802cf4:	0f 8f 02 ff ff ff    	jg     802bfc <realloc_block+0xaf>
			cur->level--;
			buddy->level=cur->level;
			buddy->is_free=1;
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
		}
		return va;
  802cfa:	8b 45 08             	mov    0x8(%ebp),%eax
  802cfd:	e9 11 02 00 00       	jmp    802f13 <realloc_block+0x3c6>
	}
	uint32 check_address=address;
  802d02:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d05:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int check_level=cur->level;
  802d08:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802d0b:	8a 00                	mov    (%eax),%al
  802d0d:	0f b6 c0             	movzbl %al,%eax
  802d10:	89 45 e8             	mov    %eax,-0x18(%ebp)
	while(check_level<needed_level){
  802d13:	eb 42                	jmp    802d57 <realloc_block+0x20a>
		uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  802d15:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802d18:	ba 01 00 00 00       	mov    $0x1,%edx
  802d1d:	88 c1                	mov    %al,%cl
  802d1f:	d3 e2                	shl    %cl,%edx
  802d21:	89 d0                	mov    %edx,%eax
  802d23:	33 45 ec             	xor    -0x14(%ebp),%eax
  802d26:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  802d29:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802d2c:	89 45 cc             	mov    %eax,-0x34(%ebp)
		if(buddy->is_free==1 && buddy->level==check_level){
  802d2f:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802d32:	8a 40 01             	mov    0x1(%eax),%al
  802d35:	3c 01                	cmp    $0x1,%al
  802d37:	75 26                	jne    802d5f <realloc_block+0x212>
  802d39:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802d3c:	8a 00                	mov    (%eax),%al
  802d3e:	0f b6 c0             	movzbl %al,%eax
  802d41:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  802d44:	75 19                	jne    802d5f <realloc_block+0x212>
			if(buddy_address<check_address) check_address=buddy_address;
  802d46:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802d49:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802d4c:	73 06                	jae    802d54 <realloc_block+0x207>
  802d4e:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802d51:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  802d54:	ff 45 e8             	incl   -0x18(%ebp)
		}
		return va;
	}
	uint32 check_address=address;
	int check_level=cur->level;
	while(check_level<needed_level){
  802d57:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802d5a:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802d5d:	7c b6                	jl     802d15 <realloc_block+0x1c8>
			check_level++;
		}
		else break;

	}
	if(check_level==needed_level){
  802d5f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802d62:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802d65:	0f 85 56 01 00 00    	jne    802ec1 <realloc_block+0x374>
		check_address=address;
  802d6b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d6e:	89 45 ec             	mov    %eax,-0x14(%ebp)
		check_level=cur->level;
  802d71:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802d74:	8a 00                	mov    (%eax),%al
  802d76:	0f b6 c0             	movzbl %al,%eax
  802d79:	89 45 e8             	mov    %eax,-0x18(%ebp)
		while(check_level<needed_level){
  802d7c:	e9 e4 00 00 00       	jmp    802e65 <realloc_block+0x318>
			uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  802d81:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802d84:	ba 01 00 00 00       	mov    $0x1,%edx
  802d89:	88 c1                	mov    %al,%cl
  802d8b:	d3 e2                	shl    %cl,%edx
  802d8d:	89 d0                	mov    %edx,%eax
  802d8f:	33 45 ec             	xor    -0x14(%ebp),%eax
  802d92:	89 45 c8             	mov    %eax,-0x38(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  802d95:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d98:	89 45 c4             	mov    %eax,-0x3c(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  802d9b:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  802d9f:	75 17                	jne    802db8 <realloc_block+0x26b>
  802da1:	83 ec 04             	sub    $0x4,%esp
  802da4:	68 67 3a 80 00       	push   $0x803a67
  802da9:	68 ca 00 00 00       	push   $0xca
  802dae:	68 4f 3a 80 00       	push   $0x803a4f
  802db3:	e8 9f 01 00 00       	call   802f57 <_panic>
  802db8:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802dbb:	8b 40 02             	mov    0x2(%eax),%eax
  802dbe:	85 c0                	test   %eax,%eax
  802dc0:	74 11                	je     802dd3 <realloc_block+0x286>
  802dc2:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802dc5:	8b 40 02             	mov    0x2(%eax),%eax
  802dc8:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802dcb:	8b 52 06             	mov    0x6(%edx),%edx
  802dce:	89 50 06             	mov    %edx,0x6(%eax)
  802dd1:	eb 19                	jmp    802dec <realloc_block+0x29f>
  802dd3:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802dd6:	8a 00                	mov    (%eax),%al
  802dd8:	0f b6 d0             	movzbl %al,%edx
  802ddb:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802dde:	8b 40 06             	mov    0x6(%eax),%eax
  802de1:	c1 e2 04             	shl    $0x4,%edx
  802de4:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802dea:	89 02                	mov    %eax,(%edx)
  802dec:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802def:	8b 40 06             	mov    0x6(%eax),%eax
  802df2:	85 c0                	test   %eax,%eax
  802df4:	74 11                	je     802e07 <realloc_block+0x2ba>
  802df6:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802df9:	8b 40 06             	mov    0x6(%eax),%eax
  802dfc:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802dff:	8b 52 02             	mov    0x2(%edx),%edx
  802e02:	89 50 02             	mov    %edx,0x2(%eax)
  802e05:	eb 19                	jmp    802e20 <realloc_block+0x2d3>
  802e07:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802e0a:	8a 00                	mov    (%eax),%al
  802e0c:	0f b6 d0             	movzbl %al,%edx
  802e0f:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802e12:	8b 40 02             	mov    0x2(%eax),%eax
  802e15:	c1 e2 04             	shl    $0x4,%edx
  802e18:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802e1e:	89 02                	mov    %eax,(%edx)
  802e20:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802e23:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802e2a:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802e2d:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802e34:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802e37:	8a 00                	mov    (%eax),%al
  802e39:	0f b6 c0             	movzbl %al,%eax
  802e3c:	89 c2                	mov    %eax,%edx
  802e3e:	c1 e2 04             	shl    $0x4,%edx
  802e41:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802e47:	8b 12                	mov    (%edx),%edx
  802e49:	4a                   	dec    %edx
  802e4a:	c1 e0 04             	shl    $0x4,%eax
  802e4d:	05 6c 40 80 00       	add    $0x80406c,%eax
  802e52:	89 10                	mov    %edx,(%eax)
			if(buddy_address<check_address) check_address=buddy_address;
  802e54:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e57:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802e5a:	73 06                	jae    802e62 <realloc_block+0x315>
  802e5c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e5f:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  802e62:	ff 45 e8             	incl   -0x18(%ebp)

	}
	if(check_level==needed_level){
		check_address=address;
		check_level=cur->level;
		while(check_level<needed_level){
  802e65:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802e68:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802e6b:	0f 8c 10 ff ff ff    	jl     802d81 <realloc_block+0x234>
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
			if(buddy_address<check_address) check_address=buddy_address;
			check_level++;
		}
		void *ret_address= (void *)(check_address+META_DATA_SIZE);
  802e71:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e74:	83 c0 0a             	add    $0xa,%eax
  802e77:	89 45 c0             	mov    %eax,-0x40(%ebp)
		if(va!=ret_address) memmove(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  802e7a:	8b 45 08             	mov    0x8(%ebp),%eax
  802e7d:	3b 45 c0             	cmp    -0x40(%ebp),%eax
  802e80:	74 23                	je     802ea5 <realloc_block+0x358>
  802e82:	83 ec 0c             	sub    $0xc,%esp
  802e85:	ff 75 08             	pushl  0x8(%ebp)
  802e88:	e8 bb f5 ff ff       	call   802448 <get_block_size>
  802e8d:	83 c4 10             	add    $0x10,%esp
  802e90:	83 e8 0a             	sub    $0xa,%eax
  802e93:	83 ec 04             	sub    $0x4,%esp
  802e96:	50                   	push   %eax
  802e97:	ff 75 08             	pushl  0x8(%ebp)
  802e9a:	ff 75 c0             	pushl  -0x40(%ebp)
  802e9d:	e8 1c e2 ff ff       	call   8010be <memmove>
  802ea2:	83 c4 10             	add    $0x10,%esp
		struct BlockMetaData *final = (struct BlockMetaData *) check_address;
  802ea5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ea8:	89 45 bc             	mov    %eax,-0x44(%ebp)
		final->level=needed_level;
  802eab:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802eae:	88 c2                	mov    %al,%dl
  802eb0:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802eb3:	88 10                	mov    %dl,(%eax)
		final->is_free=0;
  802eb5:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802eb8:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		return ret_address;
  802ebc:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802ebf:	eb 52                	jmp    802f13 <realloc_block+0x3c6>
	}
	void *ret_address=alloc_block(newSize);
  802ec1:	83 ec 0c             	sub    $0xc,%esp
  802ec4:	ff 75 0c             	pushl  0xc(%ebp)
  802ec7:	e8 ac f5 ff ff       	call   802478 <alloc_block>
  802ecc:	83 c4 10             	add    $0x10,%esp
  802ecf:	89 45 b8             	mov    %eax,-0x48(%ebp)
	if(ret_address!=NULL){
  802ed2:	83 7d b8 00          	cmpl   $0x0,-0x48(%ebp)
  802ed6:	74 36                	je     802f0e <realloc_block+0x3c1>
		memcpy(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  802ed8:	83 ec 0c             	sub    $0xc,%esp
  802edb:	ff 75 08             	pushl  0x8(%ebp)
  802ede:	e8 65 f5 ff ff       	call   802448 <get_block_size>
  802ee3:	83 c4 10             	add    $0x10,%esp
  802ee6:	83 e8 0a             	sub    $0xa,%eax
  802ee9:	83 ec 04             	sub    $0x4,%esp
  802eec:	50                   	push   %eax
  802eed:	ff 75 08             	pushl  0x8(%ebp)
  802ef0:	ff 75 b8             	pushl  -0x48(%ebp)
  802ef3:	e8 4e e1 ff ff       	call   801046 <memcpy>
  802ef8:	83 c4 10             	add    $0x10,%esp
		free_block(va);
  802efb:	83 ec 0c             	sub    $0xc,%esp
  802efe:	ff 75 08             	pushl  0x8(%ebp)
  802f01:	e8 28 fa ff ff       	call   80292e <free_block>
  802f06:	83 c4 10             	add    $0x10,%esp
		return ret_address;
  802f09:	8b 45 b8             	mov    -0x48(%ebp),%eax
  802f0c:	eb 05                	jmp    802f13 <realloc_block+0x3c6>
	}
	return NULL;
  802f0e:	b8 00 00 00 00       	mov    $0x0,%eax

}
  802f13:	c9                   	leave  
  802f14:	c3                   	ret    

00802f15 <cputchar>:
#include <inc/lib.h>


void
cputchar(int ch)
{
  802f15:	55                   	push   %ebp
  802f16:	89 e5                	mov    %esp,%ebp
  802f18:	83 ec 18             	sub    $0x18,%esp
	char c = ch;
  802f1b:	8b 45 08             	mov    0x8(%ebp),%eax
  802f1e:	88 45 f7             	mov    %al,-0x9(%ebp)

	// Unlike standard Unix's putchar,
	// the cputchar function _always_ outputs to the system console.
	//sys_cputs(&c, 1);

	sys_cputc(c);
  802f21:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  802f25:	83 ec 0c             	sub    $0xc,%esp
  802f28:	50                   	push   %eax
  802f29:	e8 d4 f0 ff ff       	call   802002 <sys_cputc>
  802f2e:	83 c4 10             	add    $0x10,%esp
}
  802f31:	90                   	nop
  802f32:	c9                   	leave  
  802f33:	c3                   	ret    

00802f34 <getchar>:


int
getchar(void)
{
  802f34:	55                   	push   %ebp
  802f35:	89 e5                	mov    %esp,%ebp
  802f37:	83 ec 18             	sub    $0x18,%esp
	int c;
	while ((c = sys_cgetc()) == 0);
  802f3a:	e8 62 ef ff ff       	call   801ea1 <sys_cgetc>
  802f3f:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802f42:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802f46:	74 f2                	je     802f3a <getchar+0x6>
	return c;
  802f48:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  802f4b:	c9                   	leave  
  802f4c:	c3                   	ret    

00802f4d <iscons>:

int iscons(int fdnum)
{
  802f4d:	55                   	push   %ebp
  802f4e:	89 e5                	mov    %esp,%ebp
	// used by readline
	return 1;
  802f50:	b8 01 00 00 00       	mov    $0x1,%eax
}
  802f55:	5d                   	pop    %ebp
  802f56:	c3                   	ret    

00802f57 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  802f57:	55                   	push   %ebp
  802f58:	89 e5                	mov    %esp,%ebp
  802f5a:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  802f5d:	8d 45 10             	lea    0x10(%ebp),%eax
  802f60:	83 c0 04             	add    $0x4,%eax
  802f63:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  802f66:	a1 d4 41 a8 00       	mov    0xa841d4,%eax
  802f6b:	85 c0                	test   %eax,%eax
  802f6d:	74 16                	je     802f85 <_panic+0x2e>
		cprintf("%s: ", argv0);
  802f6f:	a1 d4 41 a8 00       	mov    0xa841d4,%eax
  802f74:	83 ec 08             	sub    $0x8,%esp
  802f77:	50                   	push   %eax
  802f78:	68 88 3a 80 00       	push   $0x803a88
  802f7d:	e8 52 d5 ff ff       	call   8004d4 <cprintf>
  802f82:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  802f85:	a1 04 40 80 00       	mov    0x804004,%eax
  802f8a:	83 ec 0c             	sub    $0xc,%esp
  802f8d:	ff 75 0c             	pushl  0xc(%ebp)
  802f90:	ff 75 08             	pushl  0x8(%ebp)
  802f93:	50                   	push   %eax
  802f94:	68 90 3a 80 00       	push   $0x803a90
  802f99:	6a 74                	push   $0x74
  802f9b:	e8 61 d5 ff ff       	call   800501 <cprintf_colored>
  802fa0:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  802fa3:	8b 45 10             	mov    0x10(%ebp),%eax
  802fa6:	83 ec 08             	sub    $0x8,%esp
  802fa9:	ff 75 f4             	pushl  -0xc(%ebp)
  802fac:	50                   	push   %eax
  802fad:	e8 b3 d4 ff ff       	call   800465 <vcprintf>
  802fb2:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  802fb5:	83 ec 08             	sub    $0x8,%esp
  802fb8:	6a 00                	push   $0x0
  802fba:	68 b8 3a 80 00       	push   $0x803ab8
  802fbf:	e8 a1 d4 ff ff       	call   800465 <vcprintf>
  802fc4:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  802fc7:	e8 1a d4 ff ff       	call   8003e6 <exit>

	// should not return here
	while (1) ;
  802fcc:	eb fe                	jmp    802fcc <_panic+0x75>

00802fce <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  802fce:	55                   	push   %ebp
  802fcf:	89 e5                	mov    %esp,%ebp
  802fd1:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  802fd4:	a1 20 40 80 00       	mov    0x804020,%eax
  802fd9:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  802fdf:	8b 45 0c             	mov    0xc(%ebp),%eax
  802fe2:	39 c2                	cmp    %eax,%edx
  802fe4:	74 14                	je     802ffa <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  802fe6:	83 ec 04             	sub    $0x4,%esp
  802fe9:	68 bc 3a 80 00       	push   $0x803abc
  802fee:	6a 26                	push   $0x26
  802ff0:	68 08 3b 80 00       	push   $0x803b08
  802ff5:	e8 5d ff ff ff       	call   802f57 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  802ffa:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  803001:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  803008:	e9 c5 00 00 00       	jmp    8030d2 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  80300d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803010:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  803017:	8b 45 08             	mov    0x8(%ebp),%eax
  80301a:	01 d0                	add    %edx,%eax
  80301c:	8b 00                	mov    (%eax),%eax
  80301e:	85 c0                	test   %eax,%eax
  803020:	75 08                	jne    80302a <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  803022:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  803025:	e9 a5 00 00 00       	jmp    8030cf <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  80302a:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  803031:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  803038:	eb 69                	jmp    8030a3 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  80303a:	a1 20 40 80 00       	mov    0x804020,%eax
  80303f:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  803045:	8b 55 e8             	mov    -0x18(%ebp),%edx
  803048:	89 d0                	mov    %edx,%eax
  80304a:	01 c0                	add    %eax,%eax
  80304c:	01 d0                	add    %edx,%eax
  80304e:	c1 e0 03             	shl    $0x3,%eax
  803051:	01 c8                	add    %ecx,%eax
  803053:	8a 40 04             	mov    0x4(%eax),%al
  803056:	84 c0                	test   %al,%al
  803058:	75 46                	jne    8030a0 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80305a:	a1 20 40 80 00       	mov    0x804020,%eax
  80305f:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  803065:	8b 55 e8             	mov    -0x18(%ebp),%edx
  803068:	89 d0                	mov    %edx,%eax
  80306a:	01 c0                	add    %eax,%eax
  80306c:	01 d0                	add    %edx,%eax
  80306e:	c1 e0 03             	shl    $0x3,%eax
  803071:	01 c8                	add    %ecx,%eax
  803073:	8b 00                	mov    (%eax),%eax
  803075:	89 45 dc             	mov    %eax,-0x24(%ebp)
  803078:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80307b:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  803080:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  803082:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803085:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80308c:	8b 45 08             	mov    0x8(%ebp),%eax
  80308f:	01 c8                	add    %ecx,%eax
  803091:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  803093:	39 c2                	cmp    %eax,%edx
  803095:	75 09                	jne    8030a0 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  803097:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  80309e:	eb 15                	jmp    8030b5 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8030a0:	ff 45 e8             	incl   -0x18(%ebp)
  8030a3:	a1 20 40 80 00       	mov    0x804020,%eax
  8030a8:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8030ae:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8030b1:	39 c2                	cmp    %eax,%edx
  8030b3:	77 85                	ja     80303a <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  8030b5:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8030b9:	75 14                	jne    8030cf <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  8030bb:	83 ec 04             	sub    $0x4,%esp
  8030be:	68 14 3b 80 00       	push   $0x803b14
  8030c3:	6a 3a                	push   $0x3a
  8030c5:	68 08 3b 80 00       	push   $0x803b08
  8030ca:	e8 88 fe ff ff       	call   802f57 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  8030cf:	ff 45 f0             	incl   -0x10(%ebp)
  8030d2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030d5:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8030d8:	0f 8c 2f ff ff ff    	jl     80300d <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  8030de:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8030e5:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8030ec:	eb 26                	jmp    803114 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8030ee:	a1 20 40 80 00       	mov    0x804020,%eax
  8030f3:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8030f9:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8030fc:	89 d0                	mov    %edx,%eax
  8030fe:	01 c0                	add    %eax,%eax
  803100:	01 d0                	add    %edx,%eax
  803102:	c1 e0 03             	shl    $0x3,%eax
  803105:	01 c8                	add    %ecx,%eax
  803107:	8a 40 04             	mov    0x4(%eax),%al
  80310a:	3c 01                	cmp    $0x1,%al
  80310c:	75 03                	jne    803111 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  80310e:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  803111:	ff 45 e0             	incl   -0x20(%ebp)
  803114:	a1 20 40 80 00       	mov    0x804020,%eax
  803119:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  80311f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803122:	39 c2                	cmp    %eax,%edx
  803124:	77 c8                	ja     8030ee <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  803126:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803129:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  80312c:	74 14                	je     803142 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  80312e:	83 ec 04             	sub    $0x4,%esp
  803131:	68 68 3b 80 00       	push   $0x803b68
  803136:	6a 44                	push   $0x44
  803138:	68 08 3b 80 00       	push   $0x803b08
  80313d:	e8 15 fe ff ff       	call   802f57 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  803142:	90                   	nop
  803143:	c9                   	leave  
  803144:	c3                   	ret    
  803145:	66 90                	xchg   %ax,%ax
  803147:	90                   	nop

00803148 <__udivdi3>:
  803148:	55                   	push   %ebp
  803149:	57                   	push   %edi
  80314a:	56                   	push   %esi
  80314b:	53                   	push   %ebx
  80314c:	83 ec 1c             	sub    $0x1c,%esp
  80314f:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  803153:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  803157:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80315b:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  80315f:	89 ca                	mov    %ecx,%edx
  803161:	89 f8                	mov    %edi,%eax
  803163:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  803167:	85 f6                	test   %esi,%esi
  803169:	75 2d                	jne    803198 <__udivdi3+0x50>
  80316b:	39 cf                	cmp    %ecx,%edi
  80316d:	77 65                	ja     8031d4 <__udivdi3+0x8c>
  80316f:	89 fd                	mov    %edi,%ebp
  803171:	85 ff                	test   %edi,%edi
  803173:	75 0b                	jne    803180 <__udivdi3+0x38>
  803175:	b8 01 00 00 00       	mov    $0x1,%eax
  80317a:	31 d2                	xor    %edx,%edx
  80317c:	f7 f7                	div    %edi
  80317e:	89 c5                	mov    %eax,%ebp
  803180:	31 d2                	xor    %edx,%edx
  803182:	89 c8                	mov    %ecx,%eax
  803184:	f7 f5                	div    %ebp
  803186:	89 c1                	mov    %eax,%ecx
  803188:	89 d8                	mov    %ebx,%eax
  80318a:	f7 f5                	div    %ebp
  80318c:	89 cf                	mov    %ecx,%edi
  80318e:	89 fa                	mov    %edi,%edx
  803190:	83 c4 1c             	add    $0x1c,%esp
  803193:	5b                   	pop    %ebx
  803194:	5e                   	pop    %esi
  803195:	5f                   	pop    %edi
  803196:	5d                   	pop    %ebp
  803197:	c3                   	ret    
  803198:	39 ce                	cmp    %ecx,%esi
  80319a:	77 28                	ja     8031c4 <__udivdi3+0x7c>
  80319c:	0f bd fe             	bsr    %esi,%edi
  80319f:	83 f7 1f             	xor    $0x1f,%edi
  8031a2:	75 40                	jne    8031e4 <__udivdi3+0x9c>
  8031a4:	39 ce                	cmp    %ecx,%esi
  8031a6:	72 0a                	jb     8031b2 <__udivdi3+0x6a>
  8031a8:	3b 44 24 08          	cmp    0x8(%esp),%eax
  8031ac:	0f 87 9e 00 00 00    	ja     803250 <__udivdi3+0x108>
  8031b2:	b8 01 00 00 00       	mov    $0x1,%eax
  8031b7:	89 fa                	mov    %edi,%edx
  8031b9:	83 c4 1c             	add    $0x1c,%esp
  8031bc:	5b                   	pop    %ebx
  8031bd:	5e                   	pop    %esi
  8031be:	5f                   	pop    %edi
  8031bf:	5d                   	pop    %ebp
  8031c0:	c3                   	ret    
  8031c1:	8d 76 00             	lea    0x0(%esi),%esi
  8031c4:	31 ff                	xor    %edi,%edi
  8031c6:	31 c0                	xor    %eax,%eax
  8031c8:	89 fa                	mov    %edi,%edx
  8031ca:	83 c4 1c             	add    $0x1c,%esp
  8031cd:	5b                   	pop    %ebx
  8031ce:	5e                   	pop    %esi
  8031cf:	5f                   	pop    %edi
  8031d0:	5d                   	pop    %ebp
  8031d1:	c3                   	ret    
  8031d2:	66 90                	xchg   %ax,%ax
  8031d4:	89 d8                	mov    %ebx,%eax
  8031d6:	f7 f7                	div    %edi
  8031d8:	31 ff                	xor    %edi,%edi
  8031da:	89 fa                	mov    %edi,%edx
  8031dc:	83 c4 1c             	add    $0x1c,%esp
  8031df:	5b                   	pop    %ebx
  8031e0:	5e                   	pop    %esi
  8031e1:	5f                   	pop    %edi
  8031e2:	5d                   	pop    %ebp
  8031e3:	c3                   	ret    
  8031e4:	bd 20 00 00 00       	mov    $0x20,%ebp
  8031e9:	89 eb                	mov    %ebp,%ebx
  8031eb:	29 fb                	sub    %edi,%ebx
  8031ed:	89 f9                	mov    %edi,%ecx
  8031ef:	d3 e6                	shl    %cl,%esi
  8031f1:	89 c5                	mov    %eax,%ebp
  8031f3:	88 d9                	mov    %bl,%cl
  8031f5:	d3 ed                	shr    %cl,%ebp
  8031f7:	89 e9                	mov    %ebp,%ecx
  8031f9:	09 f1                	or     %esi,%ecx
  8031fb:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  8031ff:	89 f9                	mov    %edi,%ecx
  803201:	d3 e0                	shl    %cl,%eax
  803203:	89 c5                	mov    %eax,%ebp
  803205:	89 d6                	mov    %edx,%esi
  803207:	88 d9                	mov    %bl,%cl
  803209:	d3 ee                	shr    %cl,%esi
  80320b:	89 f9                	mov    %edi,%ecx
  80320d:	d3 e2                	shl    %cl,%edx
  80320f:	8b 44 24 08          	mov    0x8(%esp),%eax
  803213:	88 d9                	mov    %bl,%cl
  803215:	d3 e8                	shr    %cl,%eax
  803217:	09 c2                	or     %eax,%edx
  803219:	89 d0                	mov    %edx,%eax
  80321b:	89 f2                	mov    %esi,%edx
  80321d:	f7 74 24 0c          	divl   0xc(%esp)
  803221:	89 d6                	mov    %edx,%esi
  803223:	89 c3                	mov    %eax,%ebx
  803225:	f7 e5                	mul    %ebp
  803227:	39 d6                	cmp    %edx,%esi
  803229:	72 19                	jb     803244 <__udivdi3+0xfc>
  80322b:	74 0b                	je     803238 <__udivdi3+0xf0>
  80322d:	89 d8                	mov    %ebx,%eax
  80322f:	31 ff                	xor    %edi,%edi
  803231:	e9 58 ff ff ff       	jmp    80318e <__udivdi3+0x46>
  803236:	66 90                	xchg   %ax,%ax
  803238:	8b 54 24 08          	mov    0x8(%esp),%edx
  80323c:	89 f9                	mov    %edi,%ecx
  80323e:	d3 e2                	shl    %cl,%edx
  803240:	39 c2                	cmp    %eax,%edx
  803242:	73 e9                	jae    80322d <__udivdi3+0xe5>
  803244:	8d 43 ff             	lea    -0x1(%ebx),%eax
  803247:	31 ff                	xor    %edi,%edi
  803249:	e9 40 ff ff ff       	jmp    80318e <__udivdi3+0x46>
  80324e:	66 90                	xchg   %ax,%ax
  803250:	31 c0                	xor    %eax,%eax
  803252:	e9 37 ff ff ff       	jmp    80318e <__udivdi3+0x46>
  803257:	90                   	nop

00803258 <__umoddi3>:
  803258:	55                   	push   %ebp
  803259:	57                   	push   %edi
  80325a:	56                   	push   %esi
  80325b:	53                   	push   %ebx
  80325c:	83 ec 1c             	sub    $0x1c,%esp
  80325f:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  803263:	8b 74 24 34          	mov    0x34(%esp),%esi
  803267:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80326b:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  80326f:	89 44 24 0c          	mov    %eax,0xc(%esp)
  803273:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  803277:	89 f3                	mov    %esi,%ebx
  803279:	89 fa                	mov    %edi,%edx
  80327b:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80327f:	89 34 24             	mov    %esi,(%esp)
  803282:	85 c0                	test   %eax,%eax
  803284:	75 1a                	jne    8032a0 <__umoddi3+0x48>
  803286:	39 f7                	cmp    %esi,%edi
  803288:	0f 86 a2 00 00 00    	jbe    803330 <__umoddi3+0xd8>
  80328e:	89 c8                	mov    %ecx,%eax
  803290:	89 f2                	mov    %esi,%edx
  803292:	f7 f7                	div    %edi
  803294:	89 d0                	mov    %edx,%eax
  803296:	31 d2                	xor    %edx,%edx
  803298:	83 c4 1c             	add    $0x1c,%esp
  80329b:	5b                   	pop    %ebx
  80329c:	5e                   	pop    %esi
  80329d:	5f                   	pop    %edi
  80329e:	5d                   	pop    %ebp
  80329f:	c3                   	ret    
  8032a0:	39 f0                	cmp    %esi,%eax
  8032a2:	0f 87 ac 00 00 00    	ja     803354 <__umoddi3+0xfc>
  8032a8:	0f bd e8             	bsr    %eax,%ebp
  8032ab:	83 f5 1f             	xor    $0x1f,%ebp
  8032ae:	0f 84 ac 00 00 00    	je     803360 <__umoddi3+0x108>
  8032b4:	bf 20 00 00 00       	mov    $0x20,%edi
  8032b9:	29 ef                	sub    %ebp,%edi
  8032bb:	89 fe                	mov    %edi,%esi
  8032bd:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  8032c1:	89 e9                	mov    %ebp,%ecx
  8032c3:	d3 e0                	shl    %cl,%eax
  8032c5:	89 d7                	mov    %edx,%edi
  8032c7:	89 f1                	mov    %esi,%ecx
  8032c9:	d3 ef                	shr    %cl,%edi
  8032cb:	09 c7                	or     %eax,%edi
  8032cd:	89 e9                	mov    %ebp,%ecx
  8032cf:	d3 e2                	shl    %cl,%edx
  8032d1:	89 14 24             	mov    %edx,(%esp)
  8032d4:	89 d8                	mov    %ebx,%eax
  8032d6:	d3 e0                	shl    %cl,%eax
  8032d8:	89 c2                	mov    %eax,%edx
  8032da:	8b 44 24 08          	mov    0x8(%esp),%eax
  8032de:	d3 e0                	shl    %cl,%eax
  8032e0:	89 44 24 04          	mov    %eax,0x4(%esp)
  8032e4:	8b 44 24 08          	mov    0x8(%esp),%eax
  8032e8:	89 f1                	mov    %esi,%ecx
  8032ea:	d3 e8                	shr    %cl,%eax
  8032ec:	09 d0                	or     %edx,%eax
  8032ee:	d3 eb                	shr    %cl,%ebx
  8032f0:	89 da                	mov    %ebx,%edx
  8032f2:	f7 f7                	div    %edi
  8032f4:	89 d3                	mov    %edx,%ebx
  8032f6:	f7 24 24             	mull   (%esp)
  8032f9:	89 c6                	mov    %eax,%esi
  8032fb:	89 d1                	mov    %edx,%ecx
  8032fd:	39 d3                	cmp    %edx,%ebx
  8032ff:	0f 82 87 00 00 00    	jb     80338c <__umoddi3+0x134>
  803305:	0f 84 91 00 00 00    	je     80339c <__umoddi3+0x144>
  80330b:	8b 54 24 04          	mov    0x4(%esp),%edx
  80330f:	29 f2                	sub    %esi,%edx
  803311:	19 cb                	sbb    %ecx,%ebx
  803313:	89 d8                	mov    %ebx,%eax
  803315:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  803319:	d3 e0                	shl    %cl,%eax
  80331b:	89 e9                	mov    %ebp,%ecx
  80331d:	d3 ea                	shr    %cl,%edx
  80331f:	09 d0                	or     %edx,%eax
  803321:	89 e9                	mov    %ebp,%ecx
  803323:	d3 eb                	shr    %cl,%ebx
  803325:	89 da                	mov    %ebx,%edx
  803327:	83 c4 1c             	add    $0x1c,%esp
  80332a:	5b                   	pop    %ebx
  80332b:	5e                   	pop    %esi
  80332c:	5f                   	pop    %edi
  80332d:	5d                   	pop    %ebp
  80332e:	c3                   	ret    
  80332f:	90                   	nop
  803330:	89 fd                	mov    %edi,%ebp
  803332:	85 ff                	test   %edi,%edi
  803334:	75 0b                	jne    803341 <__umoddi3+0xe9>
  803336:	b8 01 00 00 00       	mov    $0x1,%eax
  80333b:	31 d2                	xor    %edx,%edx
  80333d:	f7 f7                	div    %edi
  80333f:	89 c5                	mov    %eax,%ebp
  803341:	89 f0                	mov    %esi,%eax
  803343:	31 d2                	xor    %edx,%edx
  803345:	f7 f5                	div    %ebp
  803347:	89 c8                	mov    %ecx,%eax
  803349:	f7 f5                	div    %ebp
  80334b:	89 d0                	mov    %edx,%eax
  80334d:	e9 44 ff ff ff       	jmp    803296 <__umoddi3+0x3e>
  803352:	66 90                	xchg   %ax,%ax
  803354:	89 c8                	mov    %ecx,%eax
  803356:	89 f2                	mov    %esi,%edx
  803358:	83 c4 1c             	add    $0x1c,%esp
  80335b:	5b                   	pop    %ebx
  80335c:	5e                   	pop    %esi
  80335d:	5f                   	pop    %edi
  80335e:	5d                   	pop    %ebp
  80335f:	c3                   	ret    
  803360:	3b 04 24             	cmp    (%esp),%eax
  803363:	72 06                	jb     80336b <__umoddi3+0x113>
  803365:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  803369:	77 0f                	ja     80337a <__umoddi3+0x122>
  80336b:	89 f2                	mov    %esi,%edx
  80336d:	29 f9                	sub    %edi,%ecx
  80336f:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  803373:	89 14 24             	mov    %edx,(%esp)
  803376:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80337a:	8b 44 24 04          	mov    0x4(%esp),%eax
  80337e:	8b 14 24             	mov    (%esp),%edx
  803381:	83 c4 1c             	add    $0x1c,%esp
  803384:	5b                   	pop    %ebx
  803385:	5e                   	pop    %esi
  803386:	5f                   	pop    %edi
  803387:	5d                   	pop    %ebp
  803388:	c3                   	ret    
  803389:	8d 76 00             	lea    0x0(%esi),%esi
  80338c:	2b 04 24             	sub    (%esp),%eax
  80338f:	19 fa                	sbb    %edi,%edx
  803391:	89 d1                	mov    %edx,%ecx
  803393:	89 c6                	mov    %eax,%esi
  803395:	e9 71 ff ff ff       	jmp    80330b <__umoddi3+0xb3>
  80339a:	66 90                	xchg   %ax,%ax
  80339c:	39 44 24 04          	cmp    %eax,0x4(%esp)
  8033a0:	72 ea                	jb     80338c <__umoddi3+0x134>
  8033a2:	89 d9                	mov    %ebx,%ecx
  8033a4:	e9 62 ff ff ff       	jmp    80330b <__umoddi3+0xb3>
