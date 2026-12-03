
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
  800052:	68 40 2f 80 00       	push   $0x802f40
  800057:	e8 33 0c 00 00       	call   800c8f <atomic_readline>
  80005c:	83 c4 10             	add    $0x10,%esp
	index = strtol(buff1, NULL, 10);
  80005f:	83 ec 04             	sub    $0x4,%esp
  800062:	6a 0a                	push   $0xa
  800064:	6a 00                	push   $0x0
  800066:	8d 85 e8 fe ff ff    	lea    -0x118(%ebp),%eax
  80006c:	50                   	push   %eax
  80006d:	e8 35 11 00 00       	call   8011a7 <strtol>
  800072:	83 c4 10             	add    $0x10,%esp
  800075:	89 45 f4             	mov    %eax,-0xc(%ebp)

	int64 *memo = malloc((index+1) * sizeof(int64));
  800078:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80007b:	40                   	inc    %eax
  80007c:	c1 e0 03             	shl    $0x3,%eax
  80007f:	83 ec 0c             	sub    $0xc,%esp
  800082:	50                   	push   %eax
  800083:	e8 29 17 00 00       	call   8017b1 <malloc>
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
  8000ab:	e8 47 19 00 00       	call   8019f7 <free>
  8000b0:	83 c4 10             	add    $0x10,%esp

	atomic_cprintf("Fibonacci #%d = %lld\n",index, res);
  8000b3:	ff 75 ec             	pushl  -0x14(%ebp)
  8000b6:	ff 75 e8             	pushl  -0x18(%ebp)
  8000b9:	ff 75 f4             	pushl  -0xc(%ebp)
  8000bc:	68 5e 2f 80 00       	push   $0x802f5e
  8000c1:	e8 63 04 00 00       	call   800529 <atomic_cprintf>
  8000c6:	83 c4 10             	add    $0x10,%esp
	//To indicate that it's completed successfully
		inctst();
  8000c9:	e8 9e 20 00 00       	call   80216c <inctst>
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
  800183:	e8 dc 1e 00 00       	call   802064 <sys_getenvindex>
  800188:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  80018b:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80018e:	89 d0                	mov    %edx,%eax
  800190:	c1 e0 03             	shl    $0x3,%eax
  800193:	01 d0                	add    %edx,%eax
  800195:	c1 e0 07             	shl    $0x7,%eax
  800198:	29 d0                	sub    %edx,%eax
  80019a:	c1 e0 02             	shl    $0x2,%eax
  80019d:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  8001a2:	a3 20 40 80 00       	mov    %eax,0x804020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  8001a7:	a1 20 40 80 00       	mov    0x804020,%eax
  8001ac:	8a 40 10             	mov    0x10(%eax),%al
  8001af:	84 c0                	test   %al,%al
  8001b1:	74 0d                	je     8001c0 <libmain+0x49>
		binaryname = myEnv->prog_name;
  8001b3:	a1 20 40 80 00       	mov    0x804020,%eax
  8001b8:	83 c0 10             	add    $0x10,%eax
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
  8001e8:	0f 84 b7 01 00 00    	je     8003a5 <libmain+0x22e>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8001ee:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8001f4:	bb b0 30 80 00       	mov    $0x8030b0,%ebx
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
  80022c:	e8 33 20 00 00       	call   802264 <sys_utilities>
  800231:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800234:	e8 b3 1b 00 00       	call   801dec <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800239:	83 ec 0c             	sub    $0xc,%esp
  80023c:	68 8c 2f 80 00       	push   $0x802f8c
  800241:	e8 71 02 00 00       	call   8004b7 <cprintf>
  800246:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800249:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80024c:	85 c0                	test   %eax,%eax
  80024e:	74 58                	je     8002a8 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800250:	e8 2d 20 00 00       	call   802282 <sys_get_optimal_num_faults>
  800255:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800258:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80025e:	bb 14 31 80 00       	mov    $0x803114,%ebx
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
  80028b:	e8 d4 1f 00 00       	call   802264 <sys_utilities>
  800290:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800293:	83 ec 08             	sub    $0x8,%esp
  800296:	ff 75 dc             	pushl  -0x24(%ebp)
  800299:	68 b4 2f 80 00       	push   $0x802fb4
  80029e:	e8 14 02 00 00       	call   8004b7 <cprintf>
  8002a3:	83 c4 10             	add    $0x10,%esp
  8002a6:	eb 59                	jmp    800301 <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8002a8:	a1 20 40 80 00       	mov    0x804020,%eax
  8002ad:	8b 90 f4 11 00 00    	mov    0x11f4(%eax),%edx
  8002b3:	a1 20 40 80 00       	mov    0x804020,%eax
  8002b8:	8b 80 d8 11 00 00    	mov    0x11d8(%eax),%eax
  8002be:	83 ec 04             	sub    $0x4,%esp
  8002c1:	52                   	push   %edx
  8002c2:	50                   	push   %eax
  8002c3:	68 d8 2f 80 00       	push   $0x802fd8
  8002c8:	e8 ea 01 00 00       	call   8004b7 <cprintf>
  8002cd:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8002d0:	a1 20 40 80 00       	mov    0x804020,%eax
  8002d5:	8b 88 e4 11 00 00    	mov    0x11e4(%eax),%ecx
  8002db:	a1 20 40 80 00       	mov    0x804020,%eax
  8002e0:	8b 90 e0 11 00 00    	mov    0x11e0(%eax),%edx
  8002e6:	a1 20 40 80 00       	mov    0x804020,%eax
  8002eb:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  8002f1:	51                   	push   %ecx
  8002f2:	52                   	push   %edx
  8002f3:	50                   	push   %eax
  8002f4:	68 00 30 80 00       	push   $0x803000
  8002f9:	e8 b9 01 00 00       	call   8004b7 <cprintf>
  8002fe:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  800301:	a1 20 40 80 00       	mov    0x804020,%eax
  800306:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  80030c:	83 ec 08             	sub    $0x8,%esp
  80030f:	50                   	push   %eax
  800310:	68 58 30 80 00       	push   $0x803058
  800315:	e8 9d 01 00 00       	call   8004b7 <cprintf>
  80031a:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  80031d:	83 ec 0c             	sub    $0xc,%esp
  800320:	68 6c 30 80 00       	push   $0x80306c
  800325:	e8 8d 01 00 00       	call   8004b7 <cprintf>
  80032a:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  80032d:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800334:	eb 28                	jmp    80035e <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800336:	a1 20 40 80 00       	mov    0x804020,%eax
  80033b:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80033e:	81 c2 74 04 00 00    	add    $0x474,%edx
  800344:	8b 04 90             	mov    (%eax,%edx,4),%eax
  800347:	83 ec 04             	sub    $0x4,%esp
  80034a:	50                   	push   %eax
  80034b:	ff 75 e4             	pushl  -0x1c(%ebp)
  80034e:	68 83 30 80 00       	push   $0x803083
  800353:	e8 5f 01 00 00       	call   8004b7 <cprintf>
  800358:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  80035b:	ff 45 e4             	incl   -0x1c(%ebp)
  80035e:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800362:	7e d2                	jle    800336 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800364:	83 ec 0c             	sub    $0xc,%esp
  800367:	68 92 30 80 00       	push   $0x803092
  80036c:	e8 46 01 00 00       	call   8004b7 <cprintf>
  800371:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  800374:	a1 20 40 80 00       	mov    0x804020,%eax
  800379:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  80037f:	83 ec 08             	sub    $0x8,%esp
  800382:	50                   	push   %eax
  800383:	68 96 30 80 00       	push   $0x803096
  800388:	e8 2a 01 00 00       	call   8004b7 <cprintf>
  80038d:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800390:	83 ec 0c             	sub    $0xc,%esp
  800393:	68 8c 2f 80 00       	push   $0x802f8c
  800398:	e8 1a 01 00 00       	call   8004b7 <cprintf>
  80039d:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8003a0:	e8 61 1a 00 00       	call   801e06 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8003a5:	e8 1f 00 00 00       	call   8003c9 <exit>
}
  8003aa:	90                   	nop
  8003ab:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8003ae:	5b                   	pop    %ebx
  8003af:	5e                   	pop    %esi
  8003b0:	5f                   	pop    %edi
  8003b1:	5d                   	pop    %ebp
  8003b2:	c3                   	ret    

008003b3 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8003b3:	55                   	push   %ebp
  8003b4:	89 e5                	mov    %esp,%ebp
  8003b6:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  8003b9:	83 ec 0c             	sub    $0xc,%esp
  8003bc:	6a 00                	push   $0x0
  8003be:	e8 6d 1c 00 00       	call   802030 <sys_destroy_env>
  8003c3:	83 c4 10             	add    $0x10,%esp
}
  8003c6:	90                   	nop
  8003c7:	c9                   	leave  
  8003c8:	c3                   	ret    

008003c9 <exit>:

void
exit(void)
{
  8003c9:	55                   	push   %ebp
  8003ca:	89 e5                	mov    %esp,%ebp
  8003cc:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8003cf:	e8 c2 1c 00 00       	call   802096 <sys_exit_env>
}
  8003d4:	90                   	nop
  8003d5:	c9                   	leave  
  8003d6:	c3                   	ret    

008003d7 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  8003d7:	55                   	push   %ebp
  8003d8:	89 e5                	mov    %esp,%ebp
  8003da:	53                   	push   %ebx
  8003db:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  8003de:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003e1:	8b 00                	mov    (%eax),%eax
  8003e3:	8d 48 01             	lea    0x1(%eax),%ecx
  8003e6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8003e9:	89 0a                	mov    %ecx,(%edx)
  8003eb:	8b 55 08             	mov    0x8(%ebp),%edx
  8003ee:	88 d1                	mov    %dl,%cl
  8003f0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8003f3:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  8003f7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003fa:	8b 00                	mov    (%eax),%eax
  8003fc:	3d ff 00 00 00       	cmp    $0xff,%eax
  800401:	75 30                	jne    800433 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800403:	8b 15 28 41 80 00    	mov    0x804128,%edx
  800409:	a0 40 40 80 00       	mov    0x804040,%al
  80040e:	0f b6 c0             	movzbl %al,%eax
  800411:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800414:	8b 09                	mov    (%ecx),%ecx
  800416:	89 cb                	mov    %ecx,%ebx
  800418:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80041b:	83 c1 08             	add    $0x8,%ecx
  80041e:	52                   	push   %edx
  80041f:	50                   	push   %eax
  800420:	53                   	push   %ebx
  800421:	51                   	push   %ecx
  800422:	e8 81 19 00 00       	call   801da8 <sys_cputs>
  800427:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  80042a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80042d:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800433:	8b 45 0c             	mov    0xc(%ebp),%eax
  800436:	8b 40 04             	mov    0x4(%eax),%eax
  800439:	8d 50 01             	lea    0x1(%eax),%edx
  80043c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80043f:	89 50 04             	mov    %edx,0x4(%eax)
}
  800442:	90                   	nop
  800443:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800446:	c9                   	leave  
  800447:	c3                   	ret    

00800448 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800448:	55                   	push   %ebp
  800449:	89 e5                	mov    %esp,%ebp
  80044b:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800451:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800458:	00 00 00 
	b.cnt = 0;
  80045b:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800462:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800465:	ff 75 0c             	pushl  0xc(%ebp)
  800468:	ff 75 08             	pushl  0x8(%ebp)
  80046b:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800471:	50                   	push   %eax
  800472:	68 d7 03 80 00       	push   $0x8003d7
  800477:	e8 5a 02 00 00       	call   8006d6 <vprintfmt>
  80047c:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  80047f:	8b 15 28 41 80 00    	mov    0x804128,%edx
  800485:	a0 40 40 80 00       	mov    0x804040,%al
  80048a:	0f b6 c0             	movzbl %al,%eax
  80048d:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800493:	52                   	push   %edx
  800494:	50                   	push   %eax
  800495:	51                   	push   %ecx
  800496:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80049c:	83 c0 08             	add    $0x8,%eax
  80049f:	50                   	push   %eax
  8004a0:	e8 03 19 00 00       	call   801da8 <sys_cputs>
  8004a5:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8004a8:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
	return b.cnt;
  8004af:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  8004b5:	c9                   	leave  
  8004b6:	c3                   	ret    

008004b7 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  8004b7:	55                   	push   %ebp
  8004b8:	89 e5                	mov    %esp,%ebp
  8004ba:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8004bd:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	va_start(ap, fmt);
  8004c4:	8d 45 0c             	lea    0xc(%ebp),%eax
  8004c7:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8004ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8004cd:	83 ec 08             	sub    $0x8,%esp
  8004d0:	ff 75 f4             	pushl  -0xc(%ebp)
  8004d3:	50                   	push   %eax
  8004d4:	e8 6f ff ff ff       	call   800448 <vcprintf>
  8004d9:	83 c4 10             	add    $0x10,%esp
  8004dc:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  8004df:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8004e2:	c9                   	leave  
  8004e3:	c3                   	ret    

008004e4 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  8004e4:	55                   	push   %ebp
  8004e5:	89 e5                	mov    %esp,%ebp
  8004e7:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8004ea:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	curTextClr = (textClr << 8) ; //set text color by the given value
  8004f1:	8b 45 08             	mov    0x8(%ebp),%eax
  8004f4:	c1 e0 08             	shl    $0x8,%eax
  8004f7:	a3 28 41 80 00       	mov    %eax,0x804128
	va_start(ap, fmt);
  8004fc:	8d 45 0c             	lea    0xc(%ebp),%eax
  8004ff:	83 c0 04             	add    $0x4,%eax
  800502:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800505:	8b 45 0c             	mov    0xc(%ebp),%eax
  800508:	83 ec 08             	sub    $0x8,%esp
  80050b:	ff 75 f4             	pushl  -0xc(%ebp)
  80050e:	50                   	push   %eax
  80050f:	e8 34 ff ff ff       	call   800448 <vcprintf>
  800514:	83 c4 10             	add    $0x10,%esp
  800517:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  80051a:	c7 05 28 41 80 00 00 	movl   $0x700,0x804128
  800521:	07 00 00 

	return cnt;
  800524:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800527:	c9                   	leave  
  800528:	c3                   	ret    

00800529 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800529:	55                   	push   %ebp
  80052a:	89 e5                	mov    %esp,%ebp
  80052c:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  80052f:	e8 b8 18 00 00       	call   801dec <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800534:	8d 45 0c             	lea    0xc(%ebp),%eax
  800537:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  80053a:	8b 45 08             	mov    0x8(%ebp),%eax
  80053d:	83 ec 08             	sub    $0x8,%esp
  800540:	ff 75 f4             	pushl  -0xc(%ebp)
  800543:	50                   	push   %eax
  800544:	e8 ff fe ff ff       	call   800448 <vcprintf>
  800549:	83 c4 10             	add    $0x10,%esp
  80054c:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  80054f:	e8 b2 18 00 00       	call   801e06 <sys_unlock_cons>
	return cnt;
  800554:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800557:	c9                   	leave  
  800558:	c3                   	ret    

00800559 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800559:	55                   	push   %ebp
  80055a:	89 e5                	mov    %esp,%ebp
  80055c:	53                   	push   %ebx
  80055d:	83 ec 14             	sub    $0x14,%esp
  800560:	8b 45 10             	mov    0x10(%ebp),%eax
  800563:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800566:	8b 45 14             	mov    0x14(%ebp),%eax
  800569:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  80056c:	8b 45 18             	mov    0x18(%ebp),%eax
  80056f:	ba 00 00 00 00       	mov    $0x0,%edx
  800574:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800577:	77 55                	ja     8005ce <printnum+0x75>
  800579:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80057c:	72 05                	jb     800583 <printnum+0x2a>
  80057e:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800581:	77 4b                	ja     8005ce <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800583:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800586:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800589:	8b 45 18             	mov    0x18(%ebp),%eax
  80058c:	ba 00 00 00 00       	mov    $0x0,%edx
  800591:	52                   	push   %edx
  800592:	50                   	push   %eax
  800593:	ff 75 f4             	pushl  -0xc(%ebp)
  800596:	ff 75 f0             	pushl  -0x10(%ebp)
  800599:	e8 2e 27 00 00       	call   802ccc <__udivdi3>
  80059e:	83 c4 10             	add    $0x10,%esp
  8005a1:	83 ec 04             	sub    $0x4,%esp
  8005a4:	ff 75 20             	pushl  0x20(%ebp)
  8005a7:	53                   	push   %ebx
  8005a8:	ff 75 18             	pushl  0x18(%ebp)
  8005ab:	52                   	push   %edx
  8005ac:	50                   	push   %eax
  8005ad:	ff 75 0c             	pushl  0xc(%ebp)
  8005b0:	ff 75 08             	pushl  0x8(%ebp)
  8005b3:	e8 a1 ff ff ff       	call   800559 <printnum>
  8005b8:	83 c4 20             	add    $0x20,%esp
  8005bb:	eb 1a                	jmp    8005d7 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8005bd:	83 ec 08             	sub    $0x8,%esp
  8005c0:	ff 75 0c             	pushl  0xc(%ebp)
  8005c3:	ff 75 20             	pushl  0x20(%ebp)
  8005c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8005c9:	ff d0                	call   *%eax
  8005cb:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  8005ce:	ff 4d 1c             	decl   0x1c(%ebp)
  8005d1:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  8005d5:	7f e6                	jg     8005bd <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8005d7:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8005da:	bb 00 00 00 00       	mov    $0x0,%ebx
  8005df:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8005e2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8005e5:	53                   	push   %ebx
  8005e6:	51                   	push   %ecx
  8005e7:	52                   	push   %edx
  8005e8:	50                   	push   %eax
  8005e9:	e8 ee 27 00 00       	call   802ddc <__umoddi3>
  8005ee:	83 c4 10             	add    $0x10,%esp
  8005f1:	05 94 33 80 00       	add    $0x803394,%eax
  8005f6:	8a 00                	mov    (%eax),%al
  8005f8:	0f be c0             	movsbl %al,%eax
  8005fb:	83 ec 08             	sub    $0x8,%esp
  8005fe:	ff 75 0c             	pushl  0xc(%ebp)
  800601:	50                   	push   %eax
  800602:	8b 45 08             	mov    0x8(%ebp),%eax
  800605:	ff d0                	call   *%eax
  800607:	83 c4 10             	add    $0x10,%esp
}
  80060a:	90                   	nop
  80060b:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80060e:	c9                   	leave  
  80060f:	c3                   	ret    

00800610 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800610:	55                   	push   %ebp
  800611:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800613:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800617:	7e 1c                	jle    800635 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800619:	8b 45 08             	mov    0x8(%ebp),%eax
  80061c:	8b 00                	mov    (%eax),%eax
  80061e:	8d 50 08             	lea    0x8(%eax),%edx
  800621:	8b 45 08             	mov    0x8(%ebp),%eax
  800624:	89 10                	mov    %edx,(%eax)
  800626:	8b 45 08             	mov    0x8(%ebp),%eax
  800629:	8b 00                	mov    (%eax),%eax
  80062b:	83 e8 08             	sub    $0x8,%eax
  80062e:	8b 50 04             	mov    0x4(%eax),%edx
  800631:	8b 00                	mov    (%eax),%eax
  800633:	eb 40                	jmp    800675 <getuint+0x65>
	else if (lflag)
  800635:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800639:	74 1e                	je     800659 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  80063b:	8b 45 08             	mov    0x8(%ebp),%eax
  80063e:	8b 00                	mov    (%eax),%eax
  800640:	8d 50 04             	lea    0x4(%eax),%edx
  800643:	8b 45 08             	mov    0x8(%ebp),%eax
  800646:	89 10                	mov    %edx,(%eax)
  800648:	8b 45 08             	mov    0x8(%ebp),%eax
  80064b:	8b 00                	mov    (%eax),%eax
  80064d:	83 e8 04             	sub    $0x4,%eax
  800650:	8b 00                	mov    (%eax),%eax
  800652:	ba 00 00 00 00       	mov    $0x0,%edx
  800657:	eb 1c                	jmp    800675 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800659:	8b 45 08             	mov    0x8(%ebp),%eax
  80065c:	8b 00                	mov    (%eax),%eax
  80065e:	8d 50 04             	lea    0x4(%eax),%edx
  800661:	8b 45 08             	mov    0x8(%ebp),%eax
  800664:	89 10                	mov    %edx,(%eax)
  800666:	8b 45 08             	mov    0x8(%ebp),%eax
  800669:	8b 00                	mov    (%eax),%eax
  80066b:	83 e8 04             	sub    $0x4,%eax
  80066e:	8b 00                	mov    (%eax),%eax
  800670:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800675:	5d                   	pop    %ebp
  800676:	c3                   	ret    

00800677 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800677:	55                   	push   %ebp
  800678:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80067a:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80067e:	7e 1c                	jle    80069c <getint+0x25>
		return va_arg(*ap, long long);
  800680:	8b 45 08             	mov    0x8(%ebp),%eax
  800683:	8b 00                	mov    (%eax),%eax
  800685:	8d 50 08             	lea    0x8(%eax),%edx
  800688:	8b 45 08             	mov    0x8(%ebp),%eax
  80068b:	89 10                	mov    %edx,(%eax)
  80068d:	8b 45 08             	mov    0x8(%ebp),%eax
  800690:	8b 00                	mov    (%eax),%eax
  800692:	83 e8 08             	sub    $0x8,%eax
  800695:	8b 50 04             	mov    0x4(%eax),%edx
  800698:	8b 00                	mov    (%eax),%eax
  80069a:	eb 38                	jmp    8006d4 <getint+0x5d>
	else if (lflag)
  80069c:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8006a0:	74 1a                	je     8006bc <getint+0x45>
		return va_arg(*ap, long);
  8006a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8006a5:	8b 00                	mov    (%eax),%eax
  8006a7:	8d 50 04             	lea    0x4(%eax),%edx
  8006aa:	8b 45 08             	mov    0x8(%ebp),%eax
  8006ad:	89 10                	mov    %edx,(%eax)
  8006af:	8b 45 08             	mov    0x8(%ebp),%eax
  8006b2:	8b 00                	mov    (%eax),%eax
  8006b4:	83 e8 04             	sub    $0x4,%eax
  8006b7:	8b 00                	mov    (%eax),%eax
  8006b9:	99                   	cltd   
  8006ba:	eb 18                	jmp    8006d4 <getint+0x5d>
	else
		return va_arg(*ap, int);
  8006bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8006bf:	8b 00                	mov    (%eax),%eax
  8006c1:	8d 50 04             	lea    0x4(%eax),%edx
  8006c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8006c7:	89 10                	mov    %edx,(%eax)
  8006c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8006cc:	8b 00                	mov    (%eax),%eax
  8006ce:	83 e8 04             	sub    $0x4,%eax
  8006d1:	8b 00                	mov    (%eax),%eax
  8006d3:	99                   	cltd   
}
  8006d4:	5d                   	pop    %ebp
  8006d5:	c3                   	ret    

008006d6 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8006d6:	55                   	push   %ebp
  8006d7:	89 e5                	mov    %esp,%ebp
  8006d9:	56                   	push   %esi
  8006da:	53                   	push   %ebx
  8006db:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8006de:	eb 17                	jmp    8006f7 <vprintfmt+0x21>
			if (ch == '\0')
  8006e0:	85 db                	test   %ebx,%ebx
  8006e2:	0f 84 c1 03 00 00    	je     800aa9 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8006e8:	83 ec 08             	sub    $0x8,%esp
  8006eb:	ff 75 0c             	pushl  0xc(%ebp)
  8006ee:	53                   	push   %ebx
  8006ef:	8b 45 08             	mov    0x8(%ebp),%eax
  8006f2:	ff d0                	call   *%eax
  8006f4:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8006f7:	8b 45 10             	mov    0x10(%ebp),%eax
  8006fa:	8d 50 01             	lea    0x1(%eax),%edx
  8006fd:	89 55 10             	mov    %edx,0x10(%ebp)
  800700:	8a 00                	mov    (%eax),%al
  800702:	0f b6 d8             	movzbl %al,%ebx
  800705:	83 fb 25             	cmp    $0x25,%ebx
  800708:	75 d6                	jne    8006e0 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  80070a:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  80070e:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800715:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  80071c:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800723:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  80072a:	8b 45 10             	mov    0x10(%ebp),%eax
  80072d:	8d 50 01             	lea    0x1(%eax),%edx
  800730:	89 55 10             	mov    %edx,0x10(%ebp)
  800733:	8a 00                	mov    (%eax),%al
  800735:	0f b6 d8             	movzbl %al,%ebx
  800738:	8d 43 dd             	lea    -0x23(%ebx),%eax
  80073b:	83 f8 5b             	cmp    $0x5b,%eax
  80073e:	0f 87 3d 03 00 00    	ja     800a81 <vprintfmt+0x3ab>
  800744:	8b 04 85 b8 33 80 00 	mov    0x8033b8(,%eax,4),%eax
  80074b:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  80074d:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800751:	eb d7                	jmp    80072a <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800753:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800757:	eb d1                	jmp    80072a <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800759:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800760:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800763:	89 d0                	mov    %edx,%eax
  800765:	c1 e0 02             	shl    $0x2,%eax
  800768:	01 d0                	add    %edx,%eax
  80076a:	01 c0                	add    %eax,%eax
  80076c:	01 d8                	add    %ebx,%eax
  80076e:	83 e8 30             	sub    $0x30,%eax
  800771:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800774:	8b 45 10             	mov    0x10(%ebp),%eax
  800777:	8a 00                	mov    (%eax),%al
  800779:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  80077c:	83 fb 2f             	cmp    $0x2f,%ebx
  80077f:	7e 3e                	jle    8007bf <vprintfmt+0xe9>
  800781:	83 fb 39             	cmp    $0x39,%ebx
  800784:	7f 39                	jg     8007bf <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800786:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800789:	eb d5                	jmp    800760 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  80078b:	8b 45 14             	mov    0x14(%ebp),%eax
  80078e:	83 c0 04             	add    $0x4,%eax
  800791:	89 45 14             	mov    %eax,0x14(%ebp)
  800794:	8b 45 14             	mov    0x14(%ebp),%eax
  800797:	83 e8 04             	sub    $0x4,%eax
  80079a:	8b 00                	mov    (%eax),%eax
  80079c:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  80079f:	eb 1f                	jmp    8007c0 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  8007a1:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8007a5:	79 83                	jns    80072a <vprintfmt+0x54>
				width = 0;
  8007a7:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  8007ae:	e9 77 ff ff ff       	jmp    80072a <vprintfmt+0x54>

		case '#':
			altflag = 1;
  8007b3:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  8007ba:	e9 6b ff ff ff       	jmp    80072a <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  8007bf:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  8007c0:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8007c4:	0f 89 60 ff ff ff    	jns    80072a <vprintfmt+0x54>
				width = precision, precision = -1;
  8007ca:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8007cd:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8007d0:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  8007d7:	e9 4e ff ff ff       	jmp    80072a <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8007dc:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8007df:	e9 46 ff ff ff       	jmp    80072a <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8007e4:	8b 45 14             	mov    0x14(%ebp),%eax
  8007e7:	83 c0 04             	add    $0x4,%eax
  8007ea:	89 45 14             	mov    %eax,0x14(%ebp)
  8007ed:	8b 45 14             	mov    0x14(%ebp),%eax
  8007f0:	83 e8 04             	sub    $0x4,%eax
  8007f3:	8b 00                	mov    (%eax),%eax
  8007f5:	83 ec 08             	sub    $0x8,%esp
  8007f8:	ff 75 0c             	pushl  0xc(%ebp)
  8007fb:	50                   	push   %eax
  8007fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8007ff:	ff d0                	call   *%eax
  800801:	83 c4 10             	add    $0x10,%esp
			break;
  800804:	e9 9b 02 00 00       	jmp    800aa4 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800809:	8b 45 14             	mov    0x14(%ebp),%eax
  80080c:	83 c0 04             	add    $0x4,%eax
  80080f:	89 45 14             	mov    %eax,0x14(%ebp)
  800812:	8b 45 14             	mov    0x14(%ebp),%eax
  800815:	83 e8 04             	sub    $0x4,%eax
  800818:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  80081a:	85 db                	test   %ebx,%ebx
  80081c:	79 02                	jns    800820 <vprintfmt+0x14a>
				err = -err;
  80081e:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800820:	83 fb 64             	cmp    $0x64,%ebx
  800823:	7f 0b                	jg     800830 <vprintfmt+0x15a>
  800825:	8b 34 9d 00 32 80 00 	mov    0x803200(,%ebx,4),%esi
  80082c:	85 f6                	test   %esi,%esi
  80082e:	75 19                	jne    800849 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800830:	53                   	push   %ebx
  800831:	68 a5 33 80 00       	push   $0x8033a5
  800836:	ff 75 0c             	pushl  0xc(%ebp)
  800839:	ff 75 08             	pushl  0x8(%ebp)
  80083c:	e8 70 02 00 00       	call   800ab1 <printfmt>
  800841:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800844:	e9 5b 02 00 00       	jmp    800aa4 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800849:	56                   	push   %esi
  80084a:	68 ae 33 80 00       	push   $0x8033ae
  80084f:	ff 75 0c             	pushl  0xc(%ebp)
  800852:	ff 75 08             	pushl  0x8(%ebp)
  800855:	e8 57 02 00 00       	call   800ab1 <printfmt>
  80085a:	83 c4 10             	add    $0x10,%esp
			break;
  80085d:	e9 42 02 00 00       	jmp    800aa4 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800862:	8b 45 14             	mov    0x14(%ebp),%eax
  800865:	83 c0 04             	add    $0x4,%eax
  800868:	89 45 14             	mov    %eax,0x14(%ebp)
  80086b:	8b 45 14             	mov    0x14(%ebp),%eax
  80086e:	83 e8 04             	sub    $0x4,%eax
  800871:	8b 30                	mov    (%eax),%esi
  800873:	85 f6                	test   %esi,%esi
  800875:	75 05                	jne    80087c <vprintfmt+0x1a6>
				p = "(null)";
  800877:	be b1 33 80 00       	mov    $0x8033b1,%esi
			if (width > 0 && padc != '-')
  80087c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800880:	7e 6d                	jle    8008ef <vprintfmt+0x219>
  800882:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800886:	74 67                	je     8008ef <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800888:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80088b:	83 ec 08             	sub    $0x8,%esp
  80088e:	50                   	push   %eax
  80088f:	56                   	push   %esi
  800890:	e8 26 05 00 00       	call   800dbb <strnlen>
  800895:	83 c4 10             	add    $0x10,%esp
  800898:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  80089b:	eb 16                	jmp    8008b3 <vprintfmt+0x1dd>
					putch(padc, putdat);
  80089d:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  8008a1:	83 ec 08             	sub    $0x8,%esp
  8008a4:	ff 75 0c             	pushl  0xc(%ebp)
  8008a7:	50                   	push   %eax
  8008a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8008ab:	ff d0                	call   *%eax
  8008ad:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  8008b0:	ff 4d e4             	decl   -0x1c(%ebp)
  8008b3:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8008b7:	7f e4                	jg     80089d <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8008b9:	eb 34                	jmp    8008ef <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  8008bb:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8008bf:	74 1c                	je     8008dd <vprintfmt+0x207>
  8008c1:	83 fb 1f             	cmp    $0x1f,%ebx
  8008c4:	7e 05                	jle    8008cb <vprintfmt+0x1f5>
  8008c6:	83 fb 7e             	cmp    $0x7e,%ebx
  8008c9:	7e 12                	jle    8008dd <vprintfmt+0x207>
					putch('?', putdat);
  8008cb:	83 ec 08             	sub    $0x8,%esp
  8008ce:	ff 75 0c             	pushl  0xc(%ebp)
  8008d1:	6a 3f                	push   $0x3f
  8008d3:	8b 45 08             	mov    0x8(%ebp),%eax
  8008d6:	ff d0                	call   *%eax
  8008d8:	83 c4 10             	add    $0x10,%esp
  8008db:	eb 0f                	jmp    8008ec <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8008dd:	83 ec 08             	sub    $0x8,%esp
  8008e0:	ff 75 0c             	pushl  0xc(%ebp)
  8008e3:	53                   	push   %ebx
  8008e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8008e7:	ff d0                	call   *%eax
  8008e9:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8008ec:	ff 4d e4             	decl   -0x1c(%ebp)
  8008ef:	89 f0                	mov    %esi,%eax
  8008f1:	8d 70 01             	lea    0x1(%eax),%esi
  8008f4:	8a 00                	mov    (%eax),%al
  8008f6:	0f be d8             	movsbl %al,%ebx
  8008f9:	85 db                	test   %ebx,%ebx
  8008fb:	74 24                	je     800921 <vprintfmt+0x24b>
  8008fd:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800901:	78 b8                	js     8008bb <vprintfmt+0x1e5>
  800903:	ff 4d e0             	decl   -0x20(%ebp)
  800906:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80090a:	79 af                	jns    8008bb <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  80090c:	eb 13                	jmp    800921 <vprintfmt+0x24b>
				putch(' ', putdat);
  80090e:	83 ec 08             	sub    $0x8,%esp
  800911:	ff 75 0c             	pushl  0xc(%ebp)
  800914:	6a 20                	push   $0x20
  800916:	8b 45 08             	mov    0x8(%ebp),%eax
  800919:	ff d0                	call   *%eax
  80091b:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  80091e:	ff 4d e4             	decl   -0x1c(%ebp)
  800921:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800925:	7f e7                	jg     80090e <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800927:	e9 78 01 00 00       	jmp    800aa4 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  80092c:	83 ec 08             	sub    $0x8,%esp
  80092f:	ff 75 e8             	pushl  -0x18(%ebp)
  800932:	8d 45 14             	lea    0x14(%ebp),%eax
  800935:	50                   	push   %eax
  800936:	e8 3c fd ff ff       	call   800677 <getint>
  80093b:	83 c4 10             	add    $0x10,%esp
  80093e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800941:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800944:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800947:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80094a:	85 d2                	test   %edx,%edx
  80094c:	79 23                	jns    800971 <vprintfmt+0x29b>
				putch('-', putdat);
  80094e:	83 ec 08             	sub    $0x8,%esp
  800951:	ff 75 0c             	pushl  0xc(%ebp)
  800954:	6a 2d                	push   $0x2d
  800956:	8b 45 08             	mov    0x8(%ebp),%eax
  800959:	ff d0                	call   *%eax
  80095b:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  80095e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800961:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800964:	f7 d8                	neg    %eax
  800966:	83 d2 00             	adc    $0x0,%edx
  800969:	f7 da                	neg    %edx
  80096b:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80096e:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800971:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800978:	e9 bc 00 00 00       	jmp    800a39 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  80097d:	83 ec 08             	sub    $0x8,%esp
  800980:	ff 75 e8             	pushl  -0x18(%ebp)
  800983:	8d 45 14             	lea    0x14(%ebp),%eax
  800986:	50                   	push   %eax
  800987:	e8 84 fc ff ff       	call   800610 <getuint>
  80098c:	83 c4 10             	add    $0x10,%esp
  80098f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800992:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800995:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80099c:	e9 98 00 00 00       	jmp    800a39 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  8009a1:	83 ec 08             	sub    $0x8,%esp
  8009a4:	ff 75 0c             	pushl  0xc(%ebp)
  8009a7:	6a 58                	push   $0x58
  8009a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8009ac:	ff d0                	call   *%eax
  8009ae:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8009b1:	83 ec 08             	sub    $0x8,%esp
  8009b4:	ff 75 0c             	pushl  0xc(%ebp)
  8009b7:	6a 58                	push   $0x58
  8009b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8009bc:	ff d0                	call   *%eax
  8009be:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8009c1:	83 ec 08             	sub    $0x8,%esp
  8009c4:	ff 75 0c             	pushl  0xc(%ebp)
  8009c7:	6a 58                	push   $0x58
  8009c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8009cc:	ff d0                	call   *%eax
  8009ce:	83 c4 10             	add    $0x10,%esp
			break;
  8009d1:	e9 ce 00 00 00       	jmp    800aa4 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  8009d6:	83 ec 08             	sub    $0x8,%esp
  8009d9:	ff 75 0c             	pushl  0xc(%ebp)
  8009dc:	6a 30                	push   $0x30
  8009de:	8b 45 08             	mov    0x8(%ebp),%eax
  8009e1:	ff d0                	call   *%eax
  8009e3:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  8009e6:	83 ec 08             	sub    $0x8,%esp
  8009e9:	ff 75 0c             	pushl  0xc(%ebp)
  8009ec:	6a 78                	push   $0x78
  8009ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8009f1:	ff d0                	call   *%eax
  8009f3:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  8009f6:	8b 45 14             	mov    0x14(%ebp),%eax
  8009f9:	83 c0 04             	add    $0x4,%eax
  8009fc:	89 45 14             	mov    %eax,0x14(%ebp)
  8009ff:	8b 45 14             	mov    0x14(%ebp),%eax
  800a02:	83 e8 04             	sub    $0x4,%eax
  800a05:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800a07:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a0a:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800a11:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800a18:	eb 1f                	jmp    800a39 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800a1a:	83 ec 08             	sub    $0x8,%esp
  800a1d:	ff 75 e8             	pushl  -0x18(%ebp)
  800a20:	8d 45 14             	lea    0x14(%ebp),%eax
  800a23:	50                   	push   %eax
  800a24:	e8 e7 fb ff ff       	call   800610 <getuint>
  800a29:	83 c4 10             	add    $0x10,%esp
  800a2c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a2f:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800a32:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800a39:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800a3d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800a40:	83 ec 04             	sub    $0x4,%esp
  800a43:	52                   	push   %edx
  800a44:	ff 75 e4             	pushl  -0x1c(%ebp)
  800a47:	50                   	push   %eax
  800a48:	ff 75 f4             	pushl  -0xc(%ebp)
  800a4b:	ff 75 f0             	pushl  -0x10(%ebp)
  800a4e:	ff 75 0c             	pushl  0xc(%ebp)
  800a51:	ff 75 08             	pushl  0x8(%ebp)
  800a54:	e8 00 fb ff ff       	call   800559 <printnum>
  800a59:	83 c4 20             	add    $0x20,%esp
			break;
  800a5c:	eb 46                	jmp    800aa4 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800a5e:	83 ec 08             	sub    $0x8,%esp
  800a61:	ff 75 0c             	pushl  0xc(%ebp)
  800a64:	53                   	push   %ebx
  800a65:	8b 45 08             	mov    0x8(%ebp),%eax
  800a68:	ff d0                	call   *%eax
  800a6a:	83 c4 10             	add    $0x10,%esp
			break;
  800a6d:	eb 35                	jmp    800aa4 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800a6f:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
			break;
  800a76:	eb 2c                	jmp    800aa4 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800a78:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
			break;
  800a7f:	eb 23                	jmp    800aa4 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800a81:	83 ec 08             	sub    $0x8,%esp
  800a84:	ff 75 0c             	pushl  0xc(%ebp)
  800a87:	6a 25                	push   $0x25
  800a89:	8b 45 08             	mov    0x8(%ebp),%eax
  800a8c:	ff d0                	call   *%eax
  800a8e:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800a91:	ff 4d 10             	decl   0x10(%ebp)
  800a94:	eb 03                	jmp    800a99 <vprintfmt+0x3c3>
  800a96:	ff 4d 10             	decl   0x10(%ebp)
  800a99:	8b 45 10             	mov    0x10(%ebp),%eax
  800a9c:	48                   	dec    %eax
  800a9d:	8a 00                	mov    (%eax),%al
  800a9f:	3c 25                	cmp    $0x25,%al
  800aa1:	75 f3                	jne    800a96 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800aa3:	90                   	nop
		}
	}
  800aa4:	e9 35 fc ff ff       	jmp    8006de <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800aa9:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800aaa:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800aad:	5b                   	pop    %ebx
  800aae:	5e                   	pop    %esi
  800aaf:	5d                   	pop    %ebp
  800ab0:	c3                   	ret    

00800ab1 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800ab1:	55                   	push   %ebp
  800ab2:	89 e5                	mov    %esp,%ebp
  800ab4:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800ab7:	8d 45 10             	lea    0x10(%ebp),%eax
  800aba:	83 c0 04             	add    $0x4,%eax
  800abd:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800ac0:	8b 45 10             	mov    0x10(%ebp),%eax
  800ac3:	ff 75 f4             	pushl  -0xc(%ebp)
  800ac6:	50                   	push   %eax
  800ac7:	ff 75 0c             	pushl  0xc(%ebp)
  800aca:	ff 75 08             	pushl  0x8(%ebp)
  800acd:	e8 04 fc ff ff       	call   8006d6 <vprintfmt>
  800ad2:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800ad5:	90                   	nop
  800ad6:	c9                   	leave  
  800ad7:	c3                   	ret    

00800ad8 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800ad8:	55                   	push   %ebp
  800ad9:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800adb:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ade:	8b 40 08             	mov    0x8(%eax),%eax
  800ae1:	8d 50 01             	lea    0x1(%eax),%edx
  800ae4:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ae7:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800aea:	8b 45 0c             	mov    0xc(%ebp),%eax
  800aed:	8b 10                	mov    (%eax),%edx
  800aef:	8b 45 0c             	mov    0xc(%ebp),%eax
  800af2:	8b 40 04             	mov    0x4(%eax),%eax
  800af5:	39 c2                	cmp    %eax,%edx
  800af7:	73 12                	jae    800b0b <sprintputch+0x33>
		*b->buf++ = ch;
  800af9:	8b 45 0c             	mov    0xc(%ebp),%eax
  800afc:	8b 00                	mov    (%eax),%eax
  800afe:	8d 48 01             	lea    0x1(%eax),%ecx
  800b01:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b04:	89 0a                	mov    %ecx,(%edx)
  800b06:	8b 55 08             	mov    0x8(%ebp),%edx
  800b09:	88 10                	mov    %dl,(%eax)
}
  800b0b:	90                   	nop
  800b0c:	5d                   	pop    %ebp
  800b0d:	c3                   	ret    

00800b0e <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800b0e:	55                   	push   %ebp
  800b0f:	89 e5                	mov    %esp,%ebp
  800b11:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800b14:	8b 45 08             	mov    0x8(%ebp),%eax
  800b17:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800b1a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b1d:	8d 50 ff             	lea    -0x1(%eax),%edx
  800b20:	8b 45 08             	mov    0x8(%ebp),%eax
  800b23:	01 d0                	add    %edx,%eax
  800b25:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b28:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800b2f:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800b33:	74 06                	je     800b3b <vsnprintf+0x2d>
  800b35:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800b39:	7f 07                	jg     800b42 <vsnprintf+0x34>
		return -E_INVAL;
  800b3b:	b8 03 00 00 00       	mov    $0x3,%eax
  800b40:	eb 20                	jmp    800b62 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800b42:	ff 75 14             	pushl  0x14(%ebp)
  800b45:	ff 75 10             	pushl  0x10(%ebp)
  800b48:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800b4b:	50                   	push   %eax
  800b4c:	68 d8 0a 80 00       	push   $0x800ad8
  800b51:	e8 80 fb ff ff       	call   8006d6 <vprintfmt>
  800b56:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800b59:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800b5c:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800b5f:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800b62:	c9                   	leave  
  800b63:	c3                   	ret    

00800b64 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800b64:	55                   	push   %ebp
  800b65:	89 e5                	mov    %esp,%ebp
  800b67:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800b6a:	8d 45 10             	lea    0x10(%ebp),%eax
  800b6d:	83 c0 04             	add    $0x4,%eax
  800b70:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800b73:	8b 45 10             	mov    0x10(%ebp),%eax
  800b76:	ff 75 f4             	pushl  -0xc(%ebp)
  800b79:	50                   	push   %eax
  800b7a:	ff 75 0c             	pushl  0xc(%ebp)
  800b7d:	ff 75 08             	pushl  0x8(%ebp)
  800b80:	e8 89 ff ff ff       	call   800b0e <vsnprintf>
  800b85:	83 c4 10             	add    $0x10,%esp
  800b88:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800b8b:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800b8e:	c9                   	leave  
  800b8f:	c3                   	ret    

00800b90 <readline>:
#include <inc/lib.h>

//static char buf[BUFLEN];

void readline(const char *prompt, char* buf)
{
  800b90:	55                   	push   %ebp
  800b91:	89 e5                	mov    %esp,%ebp
  800b93:	83 ec 18             	sub    $0x18,%esp
	int i, c, echoing;

	if (prompt != NULL)
  800b96:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800b9a:	74 13                	je     800baf <readline+0x1f>
		cprintf("%s", prompt);
  800b9c:	83 ec 08             	sub    $0x8,%esp
  800b9f:	ff 75 08             	pushl  0x8(%ebp)
  800ba2:	68 28 35 80 00       	push   $0x803528
  800ba7:	e8 0b f9 ff ff       	call   8004b7 <cprintf>
  800bac:	83 c4 10             	add    $0x10,%esp

	i = 0;
  800baf:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	echoing = iscons(0);
  800bb6:	83 ec 0c             	sub    $0xc,%esp
  800bb9:	6a 00                	push   $0x0
  800bbb:	e8 14 1f 00 00       	call   802ad4 <iscons>
  800bc0:	83 c4 10             	add    $0x10,%esp
  800bc3:	89 45 f0             	mov    %eax,-0x10(%ebp)
	while (1) {
		c = getchar();
  800bc6:	e8 f0 1e 00 00       	call   802abb <getchar>
  800bcb:	89 45 ec             	mov    %eax,-0x14(%ebp)
		if (c < 0) {
  800bce:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800bd2:	79 22                	jns    800bf6 <readline+0x66>
			if (c != -E_EOF)
  800bd4:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  800bd8:	0f 84 ad 00 00 00    	je     800c8b <readline+0xfb>
				cprintf("read error: %e\n", c);
  800bde:	83 ec 08             	sub    $0x8,%esp
  800be1:	ff 75 ec             	pushl  -0x14(%ebp)
  800be4:	68 2b 35 80 00       	push   $0x80352b
  800be9:	e8 c9 f8 ff ff       	call   8004b7 <cprintf>
  800bee:	83 c4 10             	add    $0x10,%esp
			break;
  800bf1:	e9 95 00 00 00       	jmp    800c8b <readline+0xfb>
		} else if (c >= ' ' && i < BUFLEN-1) {
  800bf6:	83 7d ec 1f          	cmpl   $0x1f,-0x14(%ebp)
  800bfa:	7e 34                	jle    800c30 <readline+0xa0>
  800bfc:	81 7d f4 fe 03 00 00 	cmpl   $0x3fe,-0xc(%ebp)
  800c03:	7f 2b                	jg     800c30 <readline+0xa0>
			if (echoing)
  800c05:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800c09:	74 0e                	je     800c19 <readline+0x89>
				cputchar(c);
  800c0b:	83 ec 0c             	sub    $0xc,%esp
  800c0e:	ff 75 ec             	pushl  -0x14(%ebp)
  800c11:	e8 86 1e 00 00       	call   802a9c <cputchar>
  800c16:	83 c4 10             	add    $0x10,%esp
			buf[i++] = c;
  800c19:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800c1c:	8d 50 01             	lea    0x1(%eax),%edx
  800c1f:	89 55 f4             	mov    %edx,-0xc(%ebp)
  800c22:	89 c2                	mov    %eax,%edx
  800c24:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c27:	01 d0                	add    %edx,%eax
  800c29:	8b 55 ec             	mov    -0x14(%ebp),%edx
  800c2c:	88 10                	mov    %dl,(%eax)
  800c2e:	eb 56                	jmp    800c86 <readline+0xf6>
		} else if (c == '\b' && i > 0) {
  800c30:	83 7d ec 08          	cmpl   $0x8,-0x14(%ebp)
  800c34:	75 1f                	jne    800c55 <readline+0xc5>
  800c36:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  800c3a:	7e 19                	jle    800c55 <readline+0xc5>
			if (echoing)
  800c3c:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800c40:	74 0e                	je     800c50 <readline+0xc0>
				cputchar(c);
  800c42:	83 ec 0c             	sub    $0xc,%esp
  800c45:	ff 75 ec             	pushl  -0x14(%ebp)
  800c48:	e8 4f 1e 00 00       	call   802a9c <cputchar>
  800c4d:	83 c4 10             	add    $0x10,%esp

			i--;
  800c50:	ff 4d f4             	decl   -0xc(%ebp)
  800c53:	eb 31                	jmp    800c86 <readline+0xf6>
		} else if (c == '\n' || c == '\r') {
  800c55:	83 7d ec 0a          	cmpl   $0xa,-0x14(%ebp)
  800c59:	74 0a                	je     800c65 <readline+0xd5>
  800c5b:	83 7d ec 0d          	cmpl   $0xd,-0x14(%ebp)
  800c5f:	0f 85 61 ff ff ff    	jne    800bc6 <readline+0x36>
			if (echoing)
  800c65:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800c69:	74 0e                	je     800c79 <readline+0xe9>
				cputchar(c);
  800c6b:	83 ec 0c             	sub    $0xc,%esp
  800c6e:	ff 75 ec             	pushl  -0x14(%ebp)
  800c71:	e8 26 1e 00 00       	call   802a9c <cputchar>
  800c76:	83 c4 10             	add    $0x10,%esp

			buf[i] = 0;
  800c79:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c7c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c7f:	01 d0                	add    %edx,%eax
  800c81:	c6 00 00             	movb   $0x0,(%eax)
			break;
  800c84:	eb 06                	jmp    800c8c <readline+0xfc>
		}
	}
  800c86:	e9 3b ff ff ff       	jmp    800bc6 <readline+0x36>
	while (1) {
		c = getchar();
		if (c < 0) {
			if (c != -E_EOF)
				cprintf("read error: %e\n", c);
			break;
  800c8b:	90                   	nop

			buf[i] = 0;
			break;
		}
	}
}
  800c8c:	90                   	nop
  800c8d:	c9                   	leave  
  800c8e:	c3                   	ret    

00800c8f <atomic_readline>:

void atomic_readline(const char *prompt, char* buf)
{
  800c8f:	55                   	push   %ebp
  800c90:	89 e5                	mov    %esp,%ebp
  800c92:	83 ec 18             	sub    $0x18,%esp
	sys_lock_cons();
  800c95:	e8 52 11 00 00       	call   801dec <sys_lock_cons>
	{
		int i, c, echoing;

		if (prompt != NULL)
  800c9a:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800c9e:	74 13                	je     800cb3 <atomic_readline+0x24>
			cprintf("%s", prompt);
  800ca0:	83 ec 08             	sub    $0x8,%esp
  800ca3:	ff 75 08             	pushl  0x8(%ebp)
  800ca6:	68 28 35 80 00       	push   $0x803528
  800cab:	e8 07 f8 ff ff       	call   8004b7 <cprintf>
  800cb0:	83 c4 10             	add    $0x10,%esp

		i = 0;
  800cb3:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
		echoing = iscons(0);
  800cba:	83 ec 0c             	sub    $0xc,%esp
  800cbd:	6a 00                	push   $0x0
  800cbf:	e8 10 1e 00 00       	call   802ad4 <iscons>
  800cc4:	83 c4 10             	add    $0x10,%esp
  800cc7:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (1) {
			c = getchar();
  800cca:	e8 ec 1d 00 00       	call   802abb <getchar>
  800ccf:	89 45 ec             	mov    %eax,-0x14(%ebp)
			if (c < 0) {
  800cd2:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800cd6:	79 22                	jns    800cfa <atomic_readline+0x6b>
				if (c != -E_EOF)
  800cd8:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  800cdc:	0f 84 ad 00 00 00    	je     800d8f <atomic_readline+0x100>
					cprintf("read error: %e\n", c);
  800ce2:	83 ec 08             	sub    $0x8,%esp
  800ce5:	ff 75 ec             	pushl  -0x14(%ebp)
  800ce8:	68 2b 35 80 00       	push   $0x80352b
  800ced:	e8 c5 f7 ff ff       	call   8004b7 <cprintf>
  800cf2:	83 c4 10             	add    $0x10,%esp
				break;
  800cf5:	e9 95 00 00 00       	jmp    800d8f <atomic_readline+0x100>
			} else if (c >= ' ' && i < BUFLEN-1) {
  800cfa:	83 7d ec 1f          	cmpl   $0x1f,-0x14(%ebp)
  800cfe:	7e 34                	jle    800d34 <atomic_readline+0xa5>
  800d00:	81 7d f4 fe 03 00 00 	cmpl   $0x3fe,-0xc(%ebp)
  800d07:	7f 2b                	jg     800d34 <atomic_readline+0xa5>
				if (echoing)
  800d09:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800d0d:	74 0e                	je     800d1d <atomic_readline+0x8e>
					cputchar(c);
  800d0f:	83 ec 0c             	sub    $0xc,%esp
  800d12:	ff 75 ec             	pushl  -0x14(%ebp)
  800d15:	e8 82 1d 00 00       	call   802a9c <cputchar>
  800d1a:	83 c4 10             	add    $0x10,%esp
				buf[i++] = c;
  800d1d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800d20:	8d 50 01             	lea    0x1(%eax),%edx
  800d23:	89 55 f4             	mov    %edx,-0xc(%ebp)
  800d26:	89 c2                	mov    %eax,%edx
  800d28:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d2b:	01 d0                	add    %edx,%eax
  800d2d:	8b 55 ec             	mov    -0x14(%ebp),%edx
  800d30:	88 10                	mov    %dl,(%eax)
  800d32:	eb 56                	jmp    800d8a <atomic_readline+0xfb>
			} else if (c == '\b' && i > 0) {
  800d34:	83 7d ec 08          	cmpl   $0x8,-0x14(%ebp)
  800d38:	75 1f                	jne    800d59 <atomic_readline+0xca>
  800d3a:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  800d3e:	7e 19                	jle    800d59 <atomic_readline+0xca>
				if (echoing)
  800d40:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800d44:	74 0e                	je     800d54 <atomic_readline+0xc5>
					cputchar(c);
  800d46:	83 ec 0c             	sub    $0xc,%esp
  800d49:	ff 75 ec             	pushl  -0x14(%ebp)
  800d4c:	e8 4b 1d 00 00       	call   802a9c <cputchar>
  800d51:	83 c4 10             	add    $0x10,%esp
				i--;
  800d54:	ff 4d f4             	decl   -0xc(%ebp)
  800d57:	eb 31                	jmp    800d8a <atomic_readline+0xfb>
			} else if (c == '\n' || c == '\r') {
  800d59:	83 7d ec 0a          	cmpl   $0xa,-0x14(%ebp)
  800d5d:	74 0a                	je     800d69 <atomic_readline+0xda>
  800d5f:	83 7d ec 0d          	cmpl   $0xd,-0x14(%ebp)
  800d63:	0f 85 61 ff ff ff    	jne    800cca <atomic_readline+0x3b>
				if (echoing)
  800d69:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800d6d:	74 0e                	je     800d7d <atomic_readline+0xee>
					cputchar(c);
  800d6f:	83 ec 0c             	sub    $0xc,%esp
  800d72:	ff 75 ec             	pushl  -0x14(%ebp)
  800d75:	e8 22 1d 00 00       	call   802a9c <cputchar>
  800d7a:	83 c4 10             	add    $0x10,%esp
				buf[i] = 0;
  800d7d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d80:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d83:	01 d0                	add    %edx,%eax
  800d85:	c6 00 00             	movb   $0x0,(%eax)
				break;
  800d88:	eb 06                	jmp    800d90 <atomic_readline+0x101>
			}
		}
  800d8a:	e9 3b ff ff ff       	jmp    800cca <atomic_readline+0x3b>
		while (1) {
			c = getchar();
			if (c < 0) {
				if (c != -E_EOF)
					cprintf("read error: %e\n", c);
				break;
  800d8f:	90                   	nop
				buf[i] = 0;
				break;
			}
		}
	}
	sys_unlock_cons();
  800d90:	e8 71 10 00 00       	call   801e06 <sys_unlock_cons>
}
  800d95:	90                   	nop
  800d96:	c9                   	leave  
  800d97:	c3                   	ret    

00800d98 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800d98:	55                   	push   %ebp
  800d99:	89 e5                	mov    %esp,%ebp
  800d9b:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800d9e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800da5:	eb 06                	jmp    800dad <strlen+0x15>
		n++;
  800da7:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800daa:	ff 45 08             	incl   0x8(%ebp)
  800dad:	8b 45 08             	mov    0x8(%ebp),%eax
  800db0:	8a 00                	mov    (%eax),%al
  800db2:	84 c0                	test   %al,%al
  800db4:	75 f1                	jne    800da7 <strlen+0xf>
		n++;
	return n;
  800db6:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800db9:	c9                   	leave  
  800dba:	c3                   	ret    

00800dbb <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800dbb:	55                   	push   %ebp
  800dbc:	89 e5                	mov    %esp,%ebp
  800dbe:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800dc1:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800dc8:	eb 09                	jmp    800dd3 <strnlen+0x18>
		n++;
  800dca:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800dcd:	ff 45 08             	incl   0x8(%ebp)
  800dd0:	ff 4d 0c             	decl   0xc(%ebp)
  800dd3:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800dd7:	74 09                	je     800de2 <strnlen+0x27>
  800dd9:	8b 45 08             	mov    0x8(%ebp),%eax
  800ddc:	8a 00                	mov    (%eax),%al
  800dde:	84 c0                	test   %al,%al
  800de0:	75 e8                	jne    800dca <strnlen+0xf>
		n++;
	return n;
  800de2:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800de5:	c9                   	leave  
  800de6:	c3                   	ret    

00800de7 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800de7:	55                   	push   %ebp
  800de8:	89 e5                	mov    %esp,%ebp
  800dea:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800ded:	8b 45 08             	mov    0x8(%ebp),%eax
  800df0:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800df3:	90                   	nop
  800df4:	8b 45 08             	mov    0x8(%ebp),%eax
  800df7:	8d 50 01             	lea    0x1(%eax),%edx
  800dfa:	89 55 08             	mov    %edx,0x8(%ebp)
  800dfd:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e00:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e03:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800e06:	8a 12                	mov    (%edx),%dl
  800e08:	88 10                	mov    %dl,(%eax)
  800e0a:	8a 00                	mov    (%eax),%al
  800e0c:	84 c0                	test   %al,%al
  800e0e:	75 e4                	jne    800df4 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800e10:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800e13:	c9                   	leave  
  800e14:	c3                   	ret    

00800e15 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800e15:	55                   	push   %ebp
  800e16:	89 e5                	mov    %esp,%ebp
  800e18:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800e1b:	8b 45 08             	mov    0x8(%ebp),%eax
  800e1e:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800e21:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800e28:	eb 1f                	jmp    800e49 <strncpy+0x34>
		*dst++ = *src;
  800e2a:	8b 45 08             	mov    0x8(%ebp),%eax
  800e2d:	8d 50 01             	lea    0x1(%eax),%edx
  800e30:	89 55 08             	mov    %edx,0x8(%ebp)
  800e33:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e36:	8a 12                	mov    (%edx),%dl
  800e38:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800e3a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e3d:	8a 00                	mov    (%eax),%al
  800e3f:	84 c0                	test   %al,%al
  800e41:	74 03                	je     800e46 <strncpy+0x31>
			src++;
  800e43:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800e46:	ff 45 fc             	incl   -0x4(%ebp)
  800e49:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e4c:	3b 45 10             	cmp    0x10(%ebp),%eax
  800e4f:	72 d9                	jb     800e2a <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800e51:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800e54:	c9                   	leave  
  800e55:	c3                   	ret    

00800e56 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800e56:	55                   	push   %ebp
  800e57:	89 e5                	mov    %esp,%ebp
  800e59:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800e5c:	8b 45 08             	mov    0x8(%ebp),%eax
  800e5f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800e62:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e66:	74 30                	je     800e98 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800e68:	eb 16                	jmp    800e80 <strlcpy+0x2a>
			*dst++ = *src++;
  800e6a:	8b 45 08             	mov    0x8(%ebp),%eax
  800e6d:	8d 50 01             	lea    0x1(%eax),%edx
  800e70:	89 55 08             	mov    %edx,0x8(%ebp)
  800e73:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e76:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e79:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800e7c:	8a 12                	mov    (%edx),%dl
  800e7e:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800e80:	ff 4d 10             	decl   0x10(%ebp)
  800e83:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e87:	74 09                	je     800e92 <strlcpy+0x3c>
  800e89:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e8c:	8a 00                	mov    (%eax),%al
  800e8e:	84 c0                	test   %al,%al
  800e90:	75 d8                	jne    800e6a <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800e92:	8b 45 08             	mov    0x8(%ebp),%eax
  800e95:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800e98:	8b 55 08             	mov    0x8(%ebp),%edx
  800e9b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e9e:	29 c2                	sub    %eax,%edx
  800ea0:	89 d0                	mov    %edx,%eax
}
  800ea2:	c9                   	leave  
  800ea3:	c3                   	ret    

00800ea4 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800ea4:	55                   	push   %ebp
  800ea5:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800ea7:	eb 06                	jmp    800eaf <strcmp+0xb>
		p++, q++;
  800ea9:	ff 45 08             	incl   0x8(%ebp)
  800eac:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800eaf:	8b 45 08             	mov    0x8(%ebp),%eax
  800eb2:	8a 00                	mov    (%eax),%al
  800eb4:	84 c0                	test   %al,%al
  800eb6:	74 0e                	je     800ec6 <strcmp+0x22>
  800eb8:	8b 45 08             	mov    0x8(%ebp),%eax
  800ebb:	8a 10                	mov    (%eax),%dl
  800ebd:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ec0:	8a 00                	mov    (%eax),%al
  800ec2:	38 c2                	cmp    %al,%dl
  800ec4:	74 e3                	je     800ea9 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800ec6:	8b 45 08             	mov    0x8(%ebp),%eax
  800ec9:	8a 00                	mov    (%eax),%al
  800ecb:	0f b6 d0             	movzbl %al,%edx
  800ece:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ed1:	8a 00                	mov    (%eax),%al
  800ed3:	0f b6 c0             	movzbl %al,%eax
  800ed6:	29 c2                	sub    %eax,%edx
  800ed8:	89 d0                	mov    %edx,%eax
}
  800eda:	5d                   	pop    %ebp
  800edb:	c3                   	ret    

00800edc <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800edc:	55                   	push   %ebp
  800edd:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800edf:	eb 09                	jmp    800eea <strncmp+0xe>
		n--, p++, q++;
  800ee1:	ff 4d 10             	decl   0x10(%ebp)
  800ee4:	ff 45 08             	incl   0x8(%ebp)
  800ee7:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800eea:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800eee:	74 17                	je     800f07 <strncmp+0x2b>
  800ef0:	8b 45 08             	mov    0x8(%ebp),%eax
  800ef3:	8a 00                	mov    (%eax),%al
  800ef5:	84 c0                	test   %al,%al
  800ef7:	74 0e                	je     800f07 <strncmp+0x2b>
  800ef9:	8b 45 08             	mov    0x8(%ebp),%eax
  800efc:	8a 10                	mov    (%eax),%dl
  800efe:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f01:	8a 00                	mov    (%eax),%al
  800f03:	38 c2                	cmp    %al,%dl
  800f05:	74 da                	je     800ee1 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800f07:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f0b:	75 07                	jne    800f14 <strncmp+0x38>
		return 0;
  800f0d:	b8 00 00 00 00       	mov    $0x0,%eax
  800f12:	eb 14                	jmp    800f28 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800f14:	8b 45 08             	mov    0x8(%ebp),%eax
  800f17:	8a 00                	mov    (%eax),%al
  800f19:	0f b6 d0             	movzbl %al,%edx
  800f1c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f1f:	8a 00                	mov    (%eax),%al
  800f21:	0f b6 c0             	movzbl %al,%eax
  800f24:	29 c2                	sub    %eax,%edx
  800f26:	89 d0                	mov    %edx,%eax
}
  800f28:	5d                   	pop    %ebp
  800f29:	c3                   	ret    

00800f2a <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800f2a:	55                   	push   %ebp
  800f2b:	89 e5                	mov    %esp,%ebp
  800f2d:	83 ec 04             	sub    $0x4,%esp
  800f30:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f33:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800f36:	eb 12                	jmp    800f4a <strchr+0x20>
		if (*s == c)
  800f38:	8b 45 08             	mov    0x8(%ebp),%eax
  800f3b:	8a 00                	mov    (%eax),%al
  800f3d:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800f40:	75 05                	jne    800f47 <strchr+0x1d>
			return (char *) s;
  800f42:	8b 45 08             	mov    0x8(%ebp),%eax
  800f45:	eb 11                	jmp    800f58 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800f47:	ff 45 08             	incl   0x8(%ebp)
  800f4a:	8b 45 08             	mov    0x8(%ebp),%eax
  800f4d:	8a 00                	mov    (%eax),%al
  800f4f:	84 c0                	test   %al,%al
  800f51:	75 e5                	jne    800f38 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800f53:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800f58:	c9                   	leave  
  800f59:	c3                   	ret    

00800f5a <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800f5a:	55                   	push   %ebp
  800f5b:	89 e5                	mov    %esp,%ebp
  800f5d:	83 ec 04             	sub    $0x4,%esp
  800f60:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f63:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800f66:	eb 0d                	jmp    800f75 <strfind+0x1b>
		if (*s == c)
  800f68:	8b 45 08             	mov    0x8(%ebp),%eax
  800f6b:	8a 00                	mov    (%eax),%al
  800f6d:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800f70:	74 0e                	je     800f80 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800f72:	ff 45 08             	incl   0x8(%ebp)
  800f75:	8b 45 08             	mov    0x8(%ebp),%eax
  800f78:	8a 00                	mov    (%eax),%al
  800f7a:	84 c0                	test   %al,%al
  800f7c:	75 ea                	jne    800f68 <strfind+0xe>
  800f7e:	eb 01                	jmp    800f81 <strfind+0x27>
		if (*s == c)
			break;
  800f80:	90                   	nop
	return (char *) s;
  800f81:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f84:	c9                   	leave  
  800f85:	c3                   	ret    

00800f86 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800f86:	55                   	push   %ebp
  800f87:	89 e5                	mov    %esp,%ebp
  800f89:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800f8c:	8b 45 08             	mov    0x8(%ebp),%eax
  800f8f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800f92:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f96:	76 63                	jbe    800ffb <memset+0x75>
		uint64 data_block = c;
  800f98:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f9b:	99                   	cltd   
  800f9c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800f9f:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800fa2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fa5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fa8:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800fac:	c1 e0 08             	shl    $0x8,%eax
  800faf:	09 45 f0             	or     %eax,-0x10(%ebp)
  800fb2:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800fb5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fb8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fbb:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800fbf:	c1 e0 10             	shl    $0x10,%eax
  800fc2:	09 45 f0             	or     %eax,-0x10(%ebp)
  800fc5:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800fc8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fcb:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fce:	89 c2                	mov    %eax,%edx
  800fd0:	b8 00 00 00 00       	mov    $0x0,%eax
  800fd5:	09 45 f0             	or     %eax,-0x10(%ebp)
  800fd8:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800fdb:	eb 18                	jmp    800ff5 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800fdd:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800fe0:	8d 41 08             	lea    0x8(%ecx),%eax
  800fe3:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800fe6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fe9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fec:	89 01                	mov    %eax,(%ecx)
  800fee:	89 51 04             	mov    %edx,0x4(%ecx)
  800ff1:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800ff5:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800ff9:	77 e2                	ja     800fdd <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800ffb:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fff:	74 23                	je     801024 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  801001:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801004:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  801007:	eb 0e                	jmp    801017 <memset+0x91>
			*p8++ = (uint8)c;
  801009:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80100c:	8d 50 01             	lea    0x1(%eax),%edx
  80100f:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801012:	8b 55 0c             	mov    0xc(%ebp),%edx
  801015:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  801017:	8b 45 10             	mov    0x10(%ebp),%eax
  80101a:	8d 50 ff             	lea    -0x1(%eax),%edx
  80101d:	89 55 10             	mov    %edx,0x10(%ebp)
  801020:	85 c0                	test   %eax,%eax
  801022:	75 e5                	jne    801009 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  801024:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801027:	c9                   	leave  
  801028:	c3                   	ret    

00801029 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  801029:	55                   	push   %ebp
  80102a:	89 e5                	mov    %esp,%ebp
  80102c:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  80102f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801032:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  801035:	8b 45 08             	mov    0x8(%ebp),%eax
  801038:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  80103b:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80103f:	76 24                	jbe    801065 <memcpy+0x3c>
		while(n >= 8){
  801041:	eb 1c                	jmp    80105f <memcpy+0x36>
			*d64 = *s64;
  801043:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801046:	8b 50 04             	mov    0x4(%eax),%edx
  801049:	8b 00                	mov    (%eax),%eax
  80104b:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80104e:	89 01                	mov    %eax,(%ecx)
  801050:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  801053:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  801057:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  80105b:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  80105f:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801063:	77 de                	ja     801043 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  801065:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801069:	74 31                	je     80109c <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  80106b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80106e:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  801071:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801074:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  801077:	eb 16                	jmp    80108f <memcpy+0x66>
			*d8++ = *s8++;
  801079:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80107c:	8d 50 01             	lea    0x1(%eax),%edx
  80107f:	89 55 f0             	mov    %edx,-0x10(%ebp)
  801082:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801085:	8d 4a 01             	lea    0x1(%edx),%ecx
  801088:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  80108b:	8a 12                	mov    (%edx),%dl
  80108d:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  80108f:	8b 45 10             	mov    0x10(%ebp),%eax
  801092:	8d 50 ff             	lea    -0x1(%eax),%edx
  801095:	89 55 10             	mov    %edx,0x10(%ebp)
  801098:	85 c0                	test   %eax,%eax
  80109a:	75 dd                	jne    801079 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  80109c:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80109f:	c9                   	leave  
  8010a0:	c3                   	ret    

008010a1 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  8010a1:	55                   	push   %ebp
  8010a2:	89 e5                	mov    %esp,%ebp
  8010a4:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  8010a7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010aa:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  8010ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8010b0:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  8010b3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010b6:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8010b9:	73 50                	jae    80110b <memmove+0x6a>
  8010bb:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8010be:	8b 45 10             	mov    0x10(%ebp),%eax
  8010c1:	01 d0                	add    %edx,%eax
  8010c3:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8010c6:	76 43                	jbe    80110b <memmove+0x6a>
		s += n;
  8010c8:	8b 45 10             	mov    0x10(%ebp),%eax
  8010cb:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  8010ce:	8b 45 10             	mov    0x10(%ebp),%eax
  8010d1:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  8010d4:	eb 10                	jmp    8010e6 <memmove+0x45>
			*--d = *--s;
  8010d6:	ff 4d f8             	decl   -0x8(%ebp)
  8010d9:	ff 4d fc             	decl   -0x4(%ebp)
  8010dc:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010df:	8a 10                	mov    (%eax),%dl
  8010e1:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010e4:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8010e6:	8b 45 10             	mov    0x10(%ebp),%eax
  8010e9:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010ec:	89 55 10             	mov    %edx,0x10(%ebp)
  8010ef:	85 c0                	test   %eax,%eax
  8010f1:	75 e3                	jne    8010d6 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  8010f3:	eb 23                	jmp    801118 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  8010f5:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010f8:	8d 50 01             	lea    0x1(%eax),%edx
  8010fb:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8010fe:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801101:	8d 4a 01             	lea    0x1(%edx),%ecx
  801104:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  801107:	8a 12                	mov    (%edx),%dl
  801109:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  80110b:	8b 45 10             	mov    0x10(%ebp),%eax
  80110e:	8d 50 ff             	lea    -0x1(%eax),%edx
  801111:	89 55 10             	mov    %edx,0x10(%ebp)
  801114:	85 c0                	test   %eax,%eax
  801116:	75 dd                	jne    8010f5 <memmove+0x54>
			*d++ = *s++;

	return dst;
  801118:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80111b:	c9                   	leave  
  80111c:	c3                   	ret    

0080111d <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  80111d:	55                   	push   %ebp
  80111e:	89 e5                	mov    %esp,%ebp
  801120:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  801123:	8b 45 08             	mov    0x8(%ebp),%eax
  801126:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  801129:	8b 45 0c             	mov    0xc(%ebp),%eax
  80112c:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  80112f:	eb 2a                	jmp    80115b <memcmp+0x3e>
		if (*s1 != *s2)
  801131:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801134:	8a 10                	mov    (%eax),%dl
  801136:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801139:	8a 00                	mov    (%eax),%al
  80113b:	38 c2                	cmp    %al,%dl
  80113d:	74 16                	je     801155 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  80113f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801142:	8a 00                	mov    (%eax),%al
  801144:	0f b6 d0             	movzbl %al,%edx
  801147:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80114a:	8a 00                	mov    (%eax),%al
  80114c:	0f b6 c0             	movzbl %al,%eax
  80114f:	29 c2                	sub    %eax,%edx
  801151:	89 d0                	mov    %edx,%eax
  801153:	eb 18                	jmp    80116d <memcmp+0x50>
		s1++, s2++;
  801155:	ff 45 fc             	incl   -0x4(%ebp)
  801158:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  80115b:	8b 45 10             	mov    0x10(%ebp),%eax
  80115e:	8d 50 ff             	lea    -0x1(%eax),%edx
  801161:	89 55 10             	mov    %edx,0x10(%ebp)
  801164:	85 c0                	test   %eax,%eax
  801166:	75 c9                	jne    801131 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  801168:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80116d:	c9                   	leave  
  80116e:	c3                   	ret    

0080116f <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  80116f:	55                   	push   %ebp
  801170:	89 e5                	mov    %esp,%ebp
  801172:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  801175:	8b 55 08             	mov    0x8(%ebp),%edx
  801178:	8b 45 10             	mov    0x10(%ebp),%eax
  80117b:	01 d0                	add    %edx,%eax
  80117d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801180:	eb 15                	jmp    801197 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801182:	8b 45 08             	mov    0x8(%ebp),%eax
  801185:	8a 00                	mov    (%eax),%al
  801187:	0f b6 d0             	movzbl %al,%edx
  80118a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80118d:	0f b6 c0             	movzbl %al,%eax
  801190:	39 c2                	cmp    %eax,%edx
  801192:	74 0d                	je     8011a1 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  801194:	ff 45 08             	incl   0x8(%ebp)
  801197:	8b 45 08             	mov    0x8(%ebp),%eax
  80119a:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80119d:	72 e3                	jb     801182 <memfind+0x13>
  80119f:	eb 01                	jmp    8011a2 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  8011a1:	90                   	nop
	return (void *) s;
  8011a2:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8011a5:	c9                   	leave  
  8011a6:	c3                   	ret    

008011a7 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  8011a7:	55                   	push   %ebp
  8011a8:	89 e5                	mov    %esp,%ebp
  8011aa:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  8011ad:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  8011b4:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8011bb:	eb 03                	jmp    8011c0 <strtol+0x19>
		s++;
  8011bd:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8011c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8011c3:	8a 00                	mov    (%eax),%al
  8011c5:	3c 20                	cmp    $0x20,%al
  8011c7:	74 f4                	je     8011bd <strtol+0x16>
  8011c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8011cc:	8a 00                	mov    (%eax),%al
  8011ce:	3c 09                	cmp    $0x9,%al
  8011d0:	74 eb                	je     8011bd <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  8011d2:	8b 45 08             	mov    0x8(%ebp),%eax
  8011d5:	8a 00                	mov    (%eax),%al
  8011d7:	3c 2b                	cmp    $0x2b,%al
  8011d9:	75 05                	jne    8011e0 <strtol+0x39>
		s++;
  8011db:	ff 45 08             	incl   0x8(%ebp)
  8011de:	eb 13                	jmp    8011f3 <strtol+0x4c>
	else if (*s == '-')
  8011e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8011e3:	8a 00                	mov    (%eax),%al
  8011e5:	3c 2d                	cmp    $0x2d,%al
  8011e7:	75 0a                	jne    8011f3 <strtol+0x4c>
		s++, neg = 1;
  8011e9:	ff 45 08             	incl   0x8(%ebp)
  8011ec:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  8011f3:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011f7:	74 06                	je     8011ff <strtol+0x58>
  8011f9:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8011fd:	75 20                	jne    80121f <strtol+0x78>
  8011ff:	8b 45 08             	mov    0x8(%ebp),%eax
  801202:	8a 00                	mov    (%eax),%al
  801204:	3c 30                	cmp    $0x30,%al
  801206:	75 17                	jne    80121f <strtol+0x78>
  801208:	8b 45 08             	mov    0x8(%ebp),%eax
  80120b:	40                   	inc    %eax
  80120c:	8a 00                	mov    (%eax),%al
  80120e:	3c 78                	cmp    $0x78,%al
  801210:	75 0d                	jne    80121f <strtol+0x78>
		s += 2, base = 16;
  801212:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  801216:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  80121d:	eb 28                	jmp    801247 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  80121f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801223:	75 15                	jne    80123a <strtol+0x93>
  801225:	8b 45 08             	mov    0x8(%ebp),%eax
  801228:	8a 00                	mov    (%eax),%al
  80122a:	3c 30                	cmp    $0x30,%al
  80122c:	75 0c                	jne    80123a <strtol+0x93>
		s++, base = 8;
  80122e:	ff 45 08             	incl   0x8(%ebp)
  801231:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801238:	eb 0d                	jmp    801247 <strtol+0xa0>
	else if (base == 0)
  80123a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80123e:	75 07                	jne    801247 <strtol+0xa0>
		base = 10;
  801240:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801247:	8b 45 08             	mov    0x8(%ebp),%eax
  80124a:	8a 00                	mov    (%eax),%al
  80124c:	3c 2f                	cmp    $0x2f,%al
  80124e:	7e 19                	jle    801269 <strtol+0xc2>
  801250:	8b 45 08             	mov    0x8(%ebp),%eax
  801253:	8a 00                	mov    (%eax),%al
  801255:	3c 39                	cmp    $0x39,%al
  801257:	7f 10                	jg     801269 <strtol+0xc2>
			dig = *s - '0';
  801259:	8b 45 08             	mov    0x8(%ebp),%eax
  80125c:	8a 00                	mov    (%eax),%al
  80125e:	0f be c0             	movsbl %al,%eax
  801261:	83 e8 30             	sub    $0x30,%eax
  801264:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801267:	eb 42                	jmp    8012ab <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801269:	8b 45 08             	mov    0x8(%ebp),%eax
  80126c:	8a 00                	mov    (%eax),%al
  80126e:	3c 60                	cmp    $0x60,%al
  801270:	7e 19                	jle    80128b <strtol+0xe4>
  801272:	8b 45 08             	mov    0x8(%ebp),%eax
  801275:	8a 00                	mov    (%eax),%al
  801277:	3c 7a                	cmp    $0x7a,%al
  801279:	7f 10                	jg     80128b <strtol+0xe4>
			dig = *s - 'a' + 10;
  80127b:	8b 45 08             	mov    0x8(%ebp),%eax
  80127e:	8a 00                	mov    (%eax),%al
  801280:	0f be c0             	movsbl %al,%eax
  801283:	83 e8 57             	sub    $0x57,%eax
  801286:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801289:	eb 20                	jmp    8012ab <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  80128b:	8b 45 08             	mov    0x8(%ebp),%eax
  80128e:	8a 00                	mov    (%eax),%al
  801290:	3c 40                	cmp    $0x40,%al
  801292:	7e 39                	jle    8012cd <strtol+0x126>
  801294:	8b 45 08             	mov    0x8(%ebp),%eax
  801297:	8a 00                	mov    (%eax),%al
  801299:	3c 5a                	cmp    $0x5a,%al
  80129b:	7f 30                	jg     8012cd <strtol+0x126>
			dig = *s - 'A' + 10;
  80129d:	8b 45 08             	mov    0x8(%ebp),%eax
  8012a0:	8a 00                	mov    (%eax),%al
  8012a2:	0f be c0             	movsbl %al,%eax
  8012a5:	83 e8 37             	sub    $0x37,%eax
  8012a8:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  8012ab:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8012ae:	3b 45 10             	cmp    0x10(%ebp),%eax
  8012b1:	7d 19                	jge    8012cc <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  8012b3:	ff 45 08             	incl   0x8(%ebp)
  8012b6:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012b9:	0f af 45 10          	imul   0x10(%ebp),%eax
  8012bd:	89 c2                	mov    %eax,%edx
  8012bf:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8012c2:	01 d0                	add    %edx,%eax
  8012c4:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  8012c7:	e9 7b ff ff ff       	jmp    801247 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  8012cc:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  8012cd:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8012d1:	74 08                	je     8012db <strtol+0x134>
		*endptr = (char *) s;
  8012d3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012d6:	8b 55 08             	mov    0x8(%ebp),%edx
  8012d9:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  8012db:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8012df:	74 07                	je     8012e8 <strtol+0x141>
  8012e1:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012e4:	f7 d8                	neg    %eax
  8012e6:	eb 03                	jmp    8012eb <strtol+0x144>
  8012e8:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8012eb:	c9                   	leave  
  8012ec:	c3                   	ret    

008012ed <ltostr>:

void
ltostr(long value, char *str)
{
  8012ed:	55                   	push   %ebp
  8012ee:	89 e5                	mov    %esp,%ebp
  8012f0:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  8012f3:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  8012fa:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801301:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801305:	79 13                	jns    80131a <ltostr+0x2d>
	{
		neg = 1;
  801307:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  80130e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801311:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801314:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801317:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  80131a:	8b 45 08             	mov    0x8(%ebp),%eax
  80131d:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801322:	99                   	cltd   
  801323:	f7 f9                	idiv   %ecx
  801325:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801328:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80132b:	8d 50 01             	lea    0x1(%eax),%edx
  80132e:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801331:	89 c2                	mov    %eax,%edx
  801333:	8b 45 0c             	mov    0xc(%ebp),%eax
  801336:	01 d0                	add    %edx,%eax
  801338:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80133b:	83 c2 30             	add    $0x30,%edx
  80133e:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801340:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801343:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801348:	f7 e9                	imul   %ecx
  80134a:	c1 fa 02             	sar    $0x2,%edx
  80134d:	89 c8                	mov    %ecx,%eax
  80134f:	c1 f8 1f             	sar    $0x1f,%eax
  801352:	29 c2                	sub    %eax,%edx
  801354:	89 d0                	mov    %edx,%eax
  801356:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801359:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80135d:	75 bb                	jne    80131a <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  80135f:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801366:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801369:	48                   	dec    %eax
  80136a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  80136d:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801371:	74 3d                	je     8013b0 <ltostr+0xc3>
		start = 1 ;
  801373:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  80137a:	eb 34                	jmp    8013b0 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  80137c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80137f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801382:	01 d0                	add    %edx,%eax
  801384:	8a 00                	mov    (%eax),%al
  801386:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801389:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80138c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80138f:	01 c2                	add    %eax,%edx
  801391:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801394:	8b 45 0c             	mov    0xc(%ebp),%eax
  801397:	01 c8                	add    %ecx,%eax
  801399:	8a 00                	mov    (%eax),%al
  80139b:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  80139d:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8013a0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013a3:	01 c2                	add    %eax,%edx
  8013a5:	8a 45 eb             	mov    -0x15(%ebp),%al
  8013a8:	88 02                	mov    %al,(%edx)
		start++ ;
  8013aa:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8013ad:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8013b0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8013b3:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8013b6:	7c c4                	jl     80137c <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  8013b8:	8b 55 f8             	mov    -0x8(%ebp),%edx
  8013bb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013be:	01 d0                	add    %edx,%eax
  8013c0:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  8013c3:	90                   	nop
  8013c4:	c9                   	leave  
  8013c5:	c3                   	ret    

008013c6 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  8013c6:	55                   	push   %ebp
  8013c7:	89 e5                	mov    %esp,%ebp
  8013c9:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  8013cc:	ff 75 08             	pushl  0x8(%ebp)
  8013cf:	e8 c4 f9 ff ff       	call   800d98 <strlen>
  8013d4:	83 c4 04             	add    $0x4,%esp
  8013d7:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  8013da:	ff 75 0c             	pushl  0xc(%ebp)
  8013dd:	e8 b6 f9 ff ff       	call   800d98 <strlen>
  8013e2:	83 c4 04             	add    $0x4,%esp
  8013e5:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  8013e8:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8013ef:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8013f6:	eb 17                	jmp    80140f <strcconcat+0x49>
		final[s] = str1[s] ;
  8013f8:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8013fb:	8b 45 10             	mov    0x10(%ebp),%eax
  8013fe:	01 c2                	add    %eax,%edx
  801400:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801403:	8b 45 08             	mov    0x8(%ebp),%eax
  801406:	01 c8                	add    %ecx,%eax
  801408:	8a 00                	mov    (%eax),%al
  80140a:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  80140c:	ff 45 fc             	incl   -0x4(%ebp)
  80140f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801412:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801415:	7c e1                	jl     8013f8 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801417:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  80141e:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801425:	eb 1f                	jmp    801446 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801427:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80142a:	8d 50 01             	lea    0x1(%eax),%edx
  80142d:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801430:	89 c2                	mov    %eax,%edx
  801432:	8b 45 10             	mov    0x10(%ebp),%eax
  801435:	01 c2                	add    %eax,%edx
  801437:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80143a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80143d:	01 c8                	add    %ecx,%eax
  80143f:	8a 00                	mov    (%eax),%al
  801441:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801443:	ff 45 f8             	incl   -0x8(%ebp)
  801446:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801449:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80144c:	7c d9                	jl     801427 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  80144e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801451:	8b 45 10             	mov    0x10(%ebp),%eax
  801454:	01 d0                	add    %edx,%eax
  801456:	c6 00 00             	movb   $0x0,(%eax)
}
  801459:	90                   	nop
  80145a:	c9                   	leave  
  80145b:	c3                   	ret    

0080145c <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  80145c:	55                   	push   %ebp
  80145d:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  80145f:	8b 45 14             	mov    0x14(%ebp),%eax
  801462:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801468:	8b 45 14             	mov    0x14(%ebp),%eax
  80146b:	8b 00                	mov    (%eax),%eax
  80146d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801474:	8b 45 10             	mov    0x10(%ebp),%eax
  801477:	01 d0                	add    %edx,%eax
  801479:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  80147f:	eb 0c                	jmp    80148d <strsplit+0x31>
			*string++ = 0;
  801481:	8b 45 08             	mov    0x8(%ebp),%eax
  801484:	8d 50 01             	lea    0x1(%eax),%edx
  801487:	89 55 08             	mov    %edx,0x8(%ebp)
  80148a:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  80148d:	8b 45 08             	mov    0x8(%ebp),%eax
  801490:	8a 00                	mov    (%eax),%al
  801492:	84 c0                	test   %al,%al
  801494:	74 18                	je     8014ae <strsplit+0x52>
  801496:	8b 45 08             	mov    0x8(%ebp),%eax
  801499:	8a 00                	mov    (%eax),%al
  80149b:	0f be c0             	movsbl %al,%eax
  80149e:	50                   	push   %eax
  80149f:	ff 75 0c             	pushl  0xc(%ebp)
  8014a2:	e8 83 fa ff ff       	call   800f2a <strchr>
  8014a7:	83 c4 08             	add    $0x8,%esp
  8014aa:	85 c0                	test   %eax,%eax
  8014ac:	75 d3                	jne    801481 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  8014ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8014b1:	8a 00                	mov    (%eax),%al
  8014b3:	84 c0                	test   %al,%al
  8014b5:	74 5a                	je     801511 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  8014b7:	8b 45 14             	mov    0x14(%ebp),%eax
  8014ba:	8b 00                	mov    (%eax),%eax
  8014bc:	83 f8 0f             	cmp    $0xf,%eax
  8014bf:	75 07                	jne    8014c8 <strsplit+0x6c>
		{
			return 0;
  8014c1:	b8 00 00 00 00       	mov    $0x0,%eax
  8014c6:	eb 66                	jmp    80152e <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  8014c8:	8b 45 14             	mov    0x14(%ebp),%eax
  8014cb:	8b 00                	mov    (%eax),%eax
  8014cd:	8d 48 01             	lea    0x1(%eax),%ecx
  8014d0:	8b 55 14             	mov    0x14(%ebp),%edx
  8014d3:	89 0a                	mov    %ecx,(%edx)
  8014d5:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8014dc:	8b 45 10             	mov    0x10(%ebp),%eax
  8014df:	01 c2                	add    %eax,%edx
  8014e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8014e4:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  8014e6:	eb 03                	jmp    8014eb <strsplit+0x8f>
			string++;
  8014e8:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  8014eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8014ee:	8a 00                	mov    (%eax),%al
  8014f0:	84 c0                	test   %al,%al
  8014f2:	74 8b                	je     80147f <strsplit+0x23>
  8014f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8014f7:	8a 00                	mov    (%eax),%al
  8014f9:	0f be c0             	movsbl %al,%eax
  8014fc:	50                   	push   %eax
  8014fd:	ff 75 0c             	pushl  0xc(%ebp)
  801500:	e8 25 fa ff ff       	call   800f2a <strchr>
  801505:	83 c4 08             	add    $0x8,%esp
  801508:	85 c0                	test   %eax,%eax
  80150a:	74 dc                	je     8014e8 <strsplit+0x8c>
			string++;
	}
  80150c:	e9 6e ff ff ff       	jmp    80147f <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801511:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801512:	8b 45 14             	mov    0x14(%ebp),%eax
  801515:	8b 00                	mov    (%eax),%eax
  801517:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80151e:	8b 45 10             	mov    0x10(%ebp),%eax
  801521:	01 d0                	add    %edx,%eax
  801523:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801529:	b8 01 00 00 00       	mov    $0x1,%eax
}
  80152e:	c9                   	leave  
  80152f:	c3                   	ret    

00801530 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801530:	55                   	push   %ebp
  801531:	89 e5                	mov    %esp,%ebp
  801533:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801536:	8b 45 08             	mov    0x8(%ebp),%eax
  801539:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  80153c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801543:	eb 4a                	jmp    80158f <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801545:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801548:	8b 45 08             	mov    0x8(%ebp),%eax
  80154b:	01 c2                	add    %eax,%edx
  80154d:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801550:	8b 45 0c             	mov    0xc(%ebp),%eax
  801553:	01 c8                	add    %ecx,%eax
  801555:	8a 00                	mov    (%eax),%al
  801557:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801559:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80155c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80155f:	01 d0                	add    %edx,%eax
  801561:	8a 00                	mov    (%eax),%al
  801563:	3c 40                	cmp    $0x40,%al
  801565:	7e 25                	jle    80158c <str2lower+0x5c>
  801567:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80156a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80156d:	01 d0                	add    %edx,%eax
  80156f:	8a 00                	mov    (%eax),%al
  801571:	3c 5a                	cmp    $0x5a,%al
  801573:	7f 17                	jg     80158c <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801575:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801578:	8b 45 08             	mov    0x8(%ebp),%eax
  80157b:	01 d0                	add    %edx,%eax
  80157d:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801580:	8b 55 08             	mov    0x8(%ebp),%edx
  801583:	01 ca                	add    %ecx,%edx
  801585:	8a 12                	mov    (%edx),%dl
  801587:	83 c2 20             	add    $0x20,%edx
  80158a:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  80158c:	ff 45 fc             	incl   -0x4(%ebp)
  80158f:	ff 75 0c             	pushl  0xc(%ebp)
  801592:	e8 01 f8 ff ff       	call   800d98 <strlen>
  801597:	83 c4 04             	add    $0x4,%esp
  80159a:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80159d:	7f a6                	jg     801545 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  80159f:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8015a2:	c9                   	leave  
  8015a3:	c3                   	ret    

008015a4 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  8015a4:	55                   	push   %ebp
  8015a5:	89 e5                	mov    %esp,%ebp
  8015a7:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  8015aa:	a1 10 40 80 00       	mov    0x804010,%eax
  8015af:	85 c0                	test   %eax,%eax
  8015b1:	74 2d                	je     8015e0 <uheap_init+0x3c>
	{
		buddy_init();
  8015b3:	e8 38 0d 00 00       	call   8022f0 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  8015b8:	e8 e2 0b 00 00       	call   80219f <sys_get_uheap_strategy>
  8015bd:	a3 48 40 80 00       	mov    %eax,0x804048
		uheapPageAllocStart = USER_HEAP_START;
  8015c2:	c7 05 20 41 80 00 00 	movl   $0x80000000,0x804120
  8015c9:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  8015cc:	c7 05 4c 40 80 00 00 	movl   $0x80000000,0x80404c
  8015d3:	00 00 80 
		__firstTimeFlag = 0;
  8015d6:	c7 05 10 40 80 00 00 	movl   $0x0,0x804010
  8015dd:	00 00 00 
	}
}
  8015e0:	90                   	nop
  8015e1:	c9                   	leave  
  8015e2:	c3                   	ret    

008015e3 <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  8015e3:	55                   	push   %ebp
  8015e4:	89 e5                	mov    %esp,%ebp
  8015e6:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  8015e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8015ec:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  8015ef:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8015f2:	05 00 00 00 80       	add    $0x80000000,%eax
  8015f7:	c1 e8 0c             	shr    $0xc,%eax
  8015fa:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  8015fd:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801600:	c9                   	leave  
  801601:	c3                   	ret    

00801602 <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  801602:	55                   	push   %ebp
  801603:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  801605:	8b 45 08             	mov    0x8(%ebp),%eax
  801608:	05 00 00 08 00       	add    $0x80000,%eax
  80160d:	c1 e0 0c             	shl    $0xc,%eax
}
  801610:	5d                   	pop    %ebp
  801611:	c3                   	ret    

00801612 <uremgap>:

void uremgap(uint32 curgap)
{
  801612:	55                   	push   %ebp
  801613:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  801615:	8b 45 08             	mov    0x8(%ebp),%eax
  801618:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  80161f:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801624:	74 1d                	je     801643 <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  801626:	8b 45 08             	mov    0x8(%ebp),%eax
  801629:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801630:	8b 55 08             	mov    0x8(%ebp),%edx
  801633:	8b 14 95 80 41 90 00 	mov    0x904180(,%edx,4),%edx
  80163a:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)
  801641:	eb 0f                	jmp    801652 <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  801643:	8b 45 08             	mov    0x8(%ebp),%eax
  801646:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  80164d:	a3 0c 40 80 00       	mov    %eax,0x80400c

    if (uprev[curgap] != UMAXXING)
  801652:	8b 45 08             	mov    0x8(%ebp),%eax
  801655:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  80165c:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801661:	74 1d                	je     801680 <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  801663:	8b 45 08             	mov    0x8(%ebp),%eax
  801666:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  80166d:	8b 55 08             	mov    0x8(%ebp),%edx
  801670:	8b 14 95 60 41 88 00 	mov    0x884160(,%edx,4),%edx
  801677:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
  80167e:	eb 0f                	jmp    80168f <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  801680:	8b 45 08             	mov    0x8(%ebp),%eax
  801683:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  80168a:	a3 08 40 80 00       	mov    %eax,0x804008

    unext[curgap] = UMAXXING;
  80168f:	8b 45 08             	mov    0x8(%ebp),%eax
  801692:	c7 04 85 60 41 88 00 	movl   $0xa0000000,0x884160(,%eax,4)
  801699:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  80169d:	8b 45 08             	mov    0x8(%ebp),%eax
  8016a0:	c7 04 85 80 41 90 00 	movl   $0xa0000000,0x904180(,%eax,4)
  8016a7:	00 00 00 a0 
}
  8016ab:	90                   	nop
  8016ac:	5d                   	pop    %ebp
  8016ad:	c3                   	ret    

008016ae <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  8016ae:	55                   	push   %ebp
  8016af:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  8016b1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016b4:	8b 55 08             	mov    0x8(%ebp),%edx
  8016b7:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)

    if (idxafter == UMAXXING)
  8016be:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  8016c5:	75 1a                	jne    8016e1 <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  8016c7:	8b 15 08 40 80 00    	mov    0x804008,%edx
  8016cd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016d0:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
        UFirstGap = curgap;
  8016d7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016da:	a3 08 40 80 00       	mov    %eax,0x804008
  8016df:	eb 21                	jmp    801702 <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  8016e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8016e4:	8b 14 85 60 41 88 00 	mov    0x884160(,%eax,4),%edx
  8016eb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016ee:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
        unext[idxafter] = curgap;
  8016f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8016f8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016fb:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  801702:	8b 45 0c             	mov    0xc(%ebp),%eax
  801705:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  80170c:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801711:	74 16                	je     801729 <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  801713:	8b 45 0c             	mov    0xc(%ebp),%eax
  801716:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  80171d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801720:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)
    else
        ULastGap = curgap;
}
  801727:	eb 08                	jmp    801731 <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  801729:	8b 45 0c             	mov    0xc(%ebp),%eax
  80172c:	a3 0c 40 80 00       	mov    %eax,0x80400c
}
  801731:	90                   	nop
  801732:	5d                   	pop    %ebp
  801733:	c3                   	ret    

00801734 <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  801734:	55                   	push   %ebp
  801735:	89 e5                	mov    %esp,%ebp
  801737:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  80173a:	83 ec 0c             	sub    $0xc,%esp
  80173d:	68 00 10 00 00       	push   $0x1000
  801742:	e8 6a 00 00 00       	call   8017b1 <malloc>
  801747:	83 c4 10             	add    $0x10,%esp
  80174a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  80174d:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801751:	75 07                	jne    80175a <create_buddy_space+0x26>
  801753:	b8 00 00 00 00       	mov    $0x0,%eax
  801758:	eb 22                	jmp    80177c <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  80175a:	83 ec 0c             	sub    $0xc,%esp
  80175d:	ff 75 f4             	pushl  -0xc(%ebp)
  801760:	e8 7e fe ff ff       	call   8015e3 <ugetindex>
  801765:	83 c4 10             	add    $0x10,%esp
  801768:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  80176b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80176e:	c7 04 85 a0 41 98 00 	movl   $0x1,0x9841a0(,%eax,4)
  801775:	01 00 00 00 
	return va;
  801779:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  80177c:	c9                   	leave  
  80177d:	c3                   	ret    

0080177e <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  80177e:	55                   	push   %ebp
  80177f:	89 e5                	mov    %esp,%ebp
  801781:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  801784:	ff 75 08             	pushl  0x8(%ebp)
  801787:	e8 57 fe ff ff       	call   8015e3 <ugetindex>
  80178c:	83 c4 04             	add    $0x4,%esp
  80178f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  801792:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801795:	c7 04 85 a0 41 98 00 	movl   $0x0,0x9841a0(,%eax,4)
  80179c:	00 00 00 00 
	free(va);
  8017a0:	83 ec 0c             	sub    $0xc,%esp
  8017a3:	ff 75 08             	pushl  0x8(%ebp)
  8017a6:	e8 4c 02 00 00       	call   8019f7 <free>
  8017ab:	83 c4 10             	add    $0x10,%esp
}
  8017ae:	90                   	nop
  8017af:	c9                   	leave  
  8017b0:	c3                   	ret    

008017b1 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  8017b1:	55                   	push   %ebp
  8017b2:	89 e5                	mov    %esp,%ebp
  8017b4:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8017b7:	e8 e8 fd ff ff       	call   8015a4 <uheap_init>
	if (size == 0) return NULL ;
  8017bc:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8017c0:	75 0a                	jne    8017cc <malloc+0x1b>
  8017c2:	b8 00 00 00 00       	mov    $0x0,%eax
  8017c7:	e9 29 02 00 00       	jmp    8019f5 <malloc+0x244>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  8017cc:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  8017d3:	77 13                	ja     8017e8 <malloc+0x37>
  8017d5:	83 ec 0c             	sub    $0xc,%esp
  8017d8:	ff 75 08             	pushl  0x8(%ebp)
  8017db:	e8 ca 0b 00 00       	call   8023aa <alloc_block>
  8017e0:	83 c4 10             	add    $0x10,%esp
  8017e3:	e9 0d 02 00 00       	jmp    8019f5 <malloc+0x244>
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  8017e8:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  8017ef:	76 0a                	jbe    8017fb <malloc+0x4a>
  8017f1:	b8 00 00 00 00       	mov    $0x0,%eax
  8017f6:	e9 fa 01 00 00       	jmp    8019f5 <malloc+0x244>
	size = ROUNDUP(size, PAGE_SIZE);
  8017fb:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  801802:	8b 55 08             	mov    0x8(%ebp),%edx
  801805:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801808:	01 d0                	add    %edx,%eax
  80180a:	48                   	dec    %eax
  80180b:	89 45 e8             	mov    %eax,-0x18(%ebp)
  80180e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801811:	ba 00 00 00 00       	mov    $0x0,%edx
  801816:	f7 75 ec             	divl   -0x14(%ebp)
  801819:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80181c:	29 d0                	sub    %edx,%eax
  80181e:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 cur, mx = UMAXXING;
  801821:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801828:	a1 08 40 80 00       	mov    0x804008,%eax
  80182d:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801830:	eb 4b                	jmp    80187d <malloc+0xcc>
	{
		if(usz[cur] == size){
  801832:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801835:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  80183c:	3b 45 08             	cmp    0x8(%ebp),%eax
  80183f:	75 08                	jne    801849 <malloc+0x98>
			mx = cur;
  801841:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801844:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  801847:	eb 3d                	jmp    801886 <malloc+0xd5>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  801849:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801850:	74 18                	je     80186a <malloc+0xb9>
  801852:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801855:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  80185c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80185f:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801866:	39 c2                	cmp    %eax,%edx
  801868:	73 06                	jae    801870 <malloc+0xbf>
  80186a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80186d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	size = ROUNDUP(size, PAGE_SIZE);
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801870:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801873:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  80187a:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80187d:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801884:	75 ac                	jne    801832 <malloc+0x81>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  801886:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  80188d:	0f 84 a3 00 00 00    	je     801936 <malloc+0x185>
  801893:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801896:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  80189d:	3b 45 08             	cmp    0x8(%ebp),%eax
  8018a0:	0f 86 90 00 00 00    	jbe    801936 <malloc+0x185>
		uint32 ret = ugetaddr(mx);
  8018a6:	83 ec 0c             	sub    $0xc,%esp
  8018a9:	ff 75 f0             	pushl  -0x10(%ebp)
  8018ac:	e8 51 fd ff ff       	call   801602 <ugetaddr>
  8018b1:	83 c4 10             	add    $0x10,%esp
  8018b4:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  8018b7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018ba:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8018c1:	2b 45 08             	sub    0x8(%ebp),%eax
  8018c4:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  8018c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8018ca:	c1 e8 0c             	shr    $0xc,%eax
  8018cd:	89 c2                	mov    %eax,%edx
  8018cf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018d2:	01 d0                	add    %edx,%eax
  8018d4:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  8018d7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018da:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  8018e1:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  8018e4:	83 ec 0c             	sub    $0xc,%esp
  8018e7:	ff 75 f0             	pushl  -0x10(%ebp)
  8018ea:	e8 23 fd ff ff       	call   801612 <uremgap>
  8018ef:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  8018f2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018f5:	8b 55 08             	mov    0x8(%ebp),%edx
  8018f8:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		usz[newadd] = newsz;
  8018ff:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801902:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801905:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		uaddgap(prv, newadd);
  80190c:	83 ec 08             	sub    $0x8,%esp
  80190f:	ff 75 dc             	pushl  -0x24(%ebp)
  801912:	ff 75 d8             	pushl  -0x28(%ebp)
  801915:	e8 94 fd ff ff       	call   8016ae <uaddgap>
  80191a:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  80191d:	83 ec 08             	sub    $0x8,%esp
  801920:	ff 75 08             	pushl  0x8(%ebp)
  801923:	ff 75 e4             	pushl  -0x1c(%ebp)
  801926:	e8 a9 09 00 00       	call   8022d4 <sys_allocate_user_mem>
  80192b:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  80192e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801931:	e9 bf 00 00 00       	jmp    8019f5 <malloc+0x244>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  801936:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  80193d:	74 51                	je     801990 <malloc+0x1df>
  80193f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801942:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801949:	3b 45 08             	cmp    0x8(%ebp),%eax
  80194c:	75 42                	jne    801990 <malloc+0x1df>
		uint32 ret = ugetaddr(mx);
  80194e:	83 ec 0c             	sub    $0xc,%esp
  801951:	ff 75 f0             	pushl  -0x10(%ebp)
  801954:	e8 a9 fc ff ff       	call   801602 <ugetaddr>
  801959:	83 c4 10             	add    $0x10,%esp
  80195c:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  80195f:	83 ec 0c             	sub    $0xc,%esp
  801962:	ff 75 f0             	pushl  -0x10(%ebp)
  801965:	e8 a8 fc ff ff       	call   801612 <uremgap>
  80196a:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  80196d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801970:	8b 55 08             	mov    0x8(%ebp),%edx
  801973:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		sys_allocate_user_mem(ret, size);
  80197a:	83 ec 08             	sub    $0x8,%esp
  80197d:	ff 75 08             	pushl  0x8(%ebp)
  801980:	ff 75 d4             	pushl  -0x2c(%ebp)
  801983:	e8 4c 09 00 00       	call   8022d4 <sys_allocate_user_mem>
  801988:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  80198b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80198e:	eb 65                	jmp    8019f5 <malloc+0x244>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  801990:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801995:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  80199a:	29 c2                	sub    %eax,%edx
  80199c:	89 d0                	mov    %edx,%eax
  80199e:	3b 45 08             	cmp    0x8(%ebp),%eax
  8019a1:	73 07                	jae    8019aa <malloc+0x1f9>
  8019a3:	b8 00 00 00 00       	mov    $0x0,%eax
  8019a8:	eb 4b                	jmp    8019f5 <malloc+0x244>
		uint32 ret = uheapPageAllocBreak;
  8019aa:	a1 4c 40 80 00       	mov    0x80404c,%eax
  8019af:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  8019b2:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8019b5:	83 ec 0c             	sub    $0xc,%esp
  8019b8:	50                   	push   %eax
  8019b9:	e8 25 fc ff ff       	call   8015e3 <ugetindex>
  8019be:	83 c4 10             	add    $0x10,%esp
  8019c1:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  8019c4:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8019c7:	8b 55 08             	mov    0x8(%ebp),%edx
  8019ca:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		uheapPageAllocBreak += size;
  8019d1:	8b 15 4c 40 80 00    	mov    0x80404c,%edx
  8019d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8019da:	01 d0                	add    %edx,%eax
  8019dc:	a3 4c 40 80 00       	mov    %eax,0x80404c
		sys_allocate_user_mem(ret, size);
  8019e1:	83 ec 08             	sub    $0x8,%esp
  8019e4:	ff 75 08             	pushl  0x8(%ebp)
  8019e7:	ff 75 d0             	pushl  -0x30(%ebp)
  8019ea:	e8 e5 08 00 00       	call   8022d4 <sys_allocate_user_mem>
  8019ef:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8019f2:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  8019f5:	c9                   	leave  
  8019f6:	c3                   	ret    

008019f7 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  8019f7:	55                   	push   %ebp
  8019f8:	89 e5                	mov    %esp,%ebp
  8019fa:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  8019fd:	8b 45 08             	mov    0x8(%ebp),%eax
  801a00:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801a03:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801a06:	85 c0                	test   %eax,%eax
  801a08:	0f 89 fd 01 00 00    	jns    801c0b <free+0x214>
  801a0e:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801a13:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  801a16:	0f 83 ef 01 00 00    	jae    801c0b <free+0x214>
  801a1c:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801a20:	0f 84 e5 01 00 00    	je     801c0b <free+0x214>
	uint32 index = ugetindex((void*)va);
  801a26:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801a29:	50                   	push   %eax
  801a2a:	e8 b4 fb ff ff       	call   8015e3 <ugetindex>
  801a2f:	83 c4 04             	add    $0x4,%esp
  801a32:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  801a35:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a38:	8b 04 85 a0 41 98 00 	mov    0x9841a0(,%eax,4),%eax
  801a3f:	85 c0                	test   %eax,%eax
  801a41:	74 13                	je     801a56 <free+0x5f>
		free_block(virtual_address);
  801a43:	83 ec 0c             	sub    $0xc,%esp
  801a46:	ff 75 08             	pushl  0x8(%ebp)
  801a49:	e8 12 0e 00 00       	call   802860 <free_block>
  801a4e:	83 c4 10             	add    $0x10,%esp
		return;
  801a51:	e9 b9 01 00 00       	jmp    801c0f <free+0x218>
	}
	uint32 size = usz[index];
  801a56:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a59:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801a60:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  801a63:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a66:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  801a69:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801a70:	a1 08 40 80 00       	mov    0x804008,%eax
  801a75:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801a78:	eb 1b                	jmp    801a95 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  801a7a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a7d:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801a80:	73 1e                	jae    801aa0 <free+0xa9>
  801a82:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a85:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801a88:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a8b:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801a92:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801a95:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801a9c:	75 dc                	jne    801a7a <free+0x83>
  801a9e:	eb 01                	jmp    801aa1 <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  801aa0:	90                   	nop
	}
	uaddgap(insertidx, cur);
  801aa1:	83 ec 08             	sub    $0x8,%esp
  801aa4:	ff 75 e0             	pushl  -0x20(%ebp)
  801aa7:	ff 75 f0             	pushl  -0x10(%ebp)
  801aaa:	e8 ff fb ff ff       	call   8016ae <uaddgap>
  801aaf:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  801ab2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ab5:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801abc:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  801abf:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ac2:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801ac9:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  801acc:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  801ad3:	74 55                	je     801b2a <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  801ad5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ad8:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801adf:	c1 e8 0c             	shr    $0xc,%eax
  801ae2:	89 c2                	mov    %eax,%edx
  801ae4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ae7:	01 d0                	add    %edx,%eax
  801ae9:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801aec:	75 3c                	jne    801b2a <free+0x133>
			usz[cur] += usz[nxt];
  801aee:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801af1:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  801af8:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801afb:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801b02:	01 c2                	add    %eax,%edx
  801b04:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b07:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
			usz[nxt] = 0;
  801b0e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801b11:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801b18:	00 00 00 00 
			uremgap(nxt);
  801b1c:	83 ec 0c             	sub    $0xc,%esp
  801b1f:	ff 75 dc             	pushl  -0x24(%ebp)
  801b22:	e8 eb fa ff ff       	call   801612 <uremgap>
  801b27:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  801b2a:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  801b31:	74 5b                	je     801b8e <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  801b33:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b36:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801b3d:	c1 e8 0c             	shr    $0xc,%eax
  801b40:	89 c2                	mov    %eax,%edx
  801b42:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b45:	01 d0                	add    %edx,%eax
  801b47:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801b4a:	75 42                	jne    801b8e <free+0x197>
			usz[prv] += usz[cur];
  801b4c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b4f:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  801b56:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b59:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801b60:	01 c2                	add    %eax,%edx
  801b62:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b65:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
			usz[cur] = 0;
  801b6c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b6f:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801b76:	00 00 00 00 
			uremgap(cur);
  801b7a:	83 ec 0c             	sub    $0xc,%esp
  801b7d:	ff 75 e0             	pushl  -0x20(%ebp)
  801b80:	e8 8d fa ff ff       	call   801612 <uremgap>
  801b85:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  801b88:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b8b:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  801b8e:	83 ec 08             	sub    $0x8,%esp
  801b91:	ff 75 e4             	pushl  -0x1c(%ebp)
  801b94:	ff 75 ec             	pushl  -0x14(%ebp)
  801b97:	e8 1c 07 00 00       	call   8022b8 <sys_free_user_mem>
  801b9c:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  801b9f:	eb 5c                	jmp    801bfd <free+0x206>
		uint32 tmp = ULastGap;
  801ba1:	a1 0c 40 80 00       	mov    0x80400c,%eax
  801ba6:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  801ba9:	83 ec 0c             	sub    $0xc,%esp
  801bac:	ff 75 d4             	pushl  -0x2c(%ebp)
  801baf:	e8 4e fa ff ff       	call   801602 <ugetaddr>
  801bb4:	83 c4 10             	add    $0x10,%esp
  801bb7:	89 c2                	mov    %eax,%edx
  801bb9:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801bbc:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801bc3:	01 c2                	add    %eax,%edx
  801bc5:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801bca:	39 c2                	cmp    %eax,%edx
  801bcc:	75 40                	jne    801c0e <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  801bce:	83 ec 0c             	sub    $0xc,%esp
  801bd1:	ff 75 d4             	pushl  -0x2c(%ebp)
  801bd4:	e8 29 fa ff ff       	call   801602 <ugetaddr>
  801bd9:	83 c4 10             	add    $0x10,%esp
  801bdc:	a3 4c 40 80 00       	mov    %eax,0x80404c
		uremgap(tmp);
  801be1:	83 ec 0c             	sub    $0xc,%esp
  801be4:	ff 75 d4             	pushl  -0x2c(%ebp)
  801be7:	e8 26 fa ff ff       	call   801612 <uremgap>
  801bec:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  801bef:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801bf2:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801bf9:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  801bfd:	a1 0c 40 80 00       	mov    0x80400c,%eax
  801c02:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801c07:	75 98                	jne    801ba1 <free+0x1aa>
  801c09:	eb 04                	jmp    801c0f <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801c0b:	90                   	nop
  801c0c:	eb 01                	jmp    801c0f <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  801c0e:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  801c0f:	c9                   	leave  
  801c10:	c3                   	ret    

00801c11 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  801c11:	55                   	push   %ebp
  801c12:	89 e5                	mov    %esp,%ebp
  801c14:	83 ec 38             	sub    $0x38,%esp
  801c17:	8b 45 10             	mov    0x10(%ebp),%eax
  801c1a:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801c1d:	e8 82 f9 ff ff       	call   8015a4 <uheap_init>
	if (size == 0) return NULL ;
  801c22:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801c26:	75 0a                	jne    801c32 <smalloc+0x21>
  801c28:	b8 00 00 00 00       	mov    $0x0,%eax
  801c2d:	e9 87 00 00 00       	jmp    801cb9 <smalloc+0xa8>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  801c32:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  801c39:	8b 55 0c             	mov    0xc(%ebp),%edx
  801c3c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c3f:	01 d0                	add    %edx,%eax
  801c41:	48                   	dec    %eax
  801c42:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801c45:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c48:	ba 00 00 00 00       	mov    $0x0,%edx
  801c4d:	f7 75 f4             	divl   -0xc(%ebp)
  801c50:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c53:	29 d0                	sub    %edx,%eax
  801c55:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  801c58:	83 ec 0c             	sub    $0xc,%esp
  801c5b:	ff 75 ec             	pushl  -0x14(%ebp)
  801c5e:	e8 4e fb ff ff       	call   8017b1 <malloc>
  801c63:	83 c4 10             	add    $0x10,%esp
  801c66:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  801c69:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801c6d:	75 07                	jne    801c76 <smalloc+0x65>
  801c6f:	b8 00 00 00 00       	mov    $0x0,%eax
  801c74:	eb 43                	jmp    801cb9 <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  801c76:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  801c7a:	ff 75 e8             	pushl  -0x18(%ebp)
  801c7d:	50                   	push   %eax
  801c7e:	ff 75 0c             	pushl  0xc(%ebp)
  801c81:	ff 75 08             	pushl  0x8(%ebp)
  801c84:	e8 eb 02 00 00       	call   801f74 <sys_create_shared_object>
  801c89:	83 c4 10             	add    $0x10,%esp
  801c8c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  801c8f:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  801c93:	74 0c                	je     801ca1 <smalloc+0x90>
  801c95:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  801c99:	74 06                	je     801ca1 <smalloc+0x90>
  801c9b:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  801c9f:	75 15                	jne    801cb6 <smalloc+0xa5>
		free(va);
  801ca1:	83 ec 0c             	sub    $0xc,%esp
  801ca4:	ff 75 e8             	pushl  -0x18(%ebp)
  801ca7:	e8 4b fd ff ff       	call   8019f7 <free>
  801cac:	83 c4 10             	add    $0x10,%esp
		return NULL;
  801caf:	b8 00 00 00 00       	mov    $0x0,%eax
  801cb4:	eb 03                	jmp    801cb9 <smalloc+0xa8>
	}
	return va;
  801cb6:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  801cb9:	c9                   	leave  
  801cba:	c3                   	ret    

00801cbb <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  801cbb:	55                   	push   %ebp
  801cbc:	89 e5                	mov    %esp,%ebp
  801cbe:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801cc1:	e8 de f8 ff ff       	call   8015a4 <uheap_init>
	//==============================================================
	int size = 0;
  801cc6:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  801ccd:	8b 45 08             	mov    0x8(%ebp),%eax
  801cd0:	83 ec 04             	sub    $0x4,%esp
  801cd3:	8d 55 e0             	lea    -0x20(%ebp),%edx
  801cd6:	52                   	push   %edx
  801cd7:	ff 75 0c             	pushl  0xc(%ebp)
  801cda:	50                   	push   %eax
  801cdb:	e8 be 02 00 00       	call   801f9e <sys_get_share_info>
  801ce0:	83 c4 10             	add    $0x10,%esp
  801ce3:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  801ce6:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  801cea:	75 07                	jne    801cf3 <sget+0x38>
  801cec:	b8 00 00 00 00       	mov    $0x0,%eax
  801cf1:	eb 6b                	jmp    801d5e <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  801cf3:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  801cfa:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801cfd:	89 c2                	mov    %eax,%edx
  801cff:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d02:	01 d0                	add    %edx,%eax
  801d04:	48                   	dec    %eax
  801d05:	89 45 ec             	mov    %eax,-0x14(%ebp)
  801d08:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801d0b:	ba 00 00 00 00       	mov    $0x0,%edx
  801d10:	f7 75 f0             	divl   -0x10(%ebp)
  801d13:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801d16:	29 d0                	sub    %edx,%eax
  801d18:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  801d1b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801d1e:	83 ec 0c             	sub    $0xc,%esp
  801d21:	50                   	push   %eax
  801d22:	e8 8a fa ff ff       	call   8017b1 <malloc>
  801d27:	83 c4 10             	add    $0x10,%esp
  801d2a:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  801d2d:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801d31:	75 07                	jne    801d3a <sget+0x7f>
  801d33:	b8 00 00 00 00       	mov    $0x0,%eax
  801d38:	eb 24                	jmp    801d5e <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  801d3a:	83 ec 08             	sub    $0x8,%esp
  801d3d:	ff 75 e8             	pushl  -0x18(%ebp)
  801d40:	ff 75 f4             	pushl  -0xc(%ebp)
  801d43:	e8 74 02 00 00       	call   801fbc <sys_get_shared_object>
  801d48:	83 c4 10             	add    $0x10,%esp
  801d4b:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  801d4e:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801d52:	75 05                	jne    801d59 <sget+0x9e>
  801d54:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d57:	eb 05                	jmp    801d5e <sget+0xa3>
	else return NULL;
  801d59:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801d5e:	c9                   	leave  
  801d5f:	c3                   	ret    

00801d60 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  801d60:	55                   	push   %ebp
  801d61:	89 e5                	mov    %esp,%ebp
  801d63:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  801d66:	83 ec 04             	sub    $0x4,%esp
  801d69:	68 3c 35 80 00       	push   $0x80353c
  801d6e:	68 10 01 00 00       	push   $0x110
  801d73:	68 60 35 80 00       	push   $0x803560
  801d78:	e8 61 0d 00 00       	call   802ade <_panic>

00801d7d <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801d7d:	55                   	push   %ebp
  801d7e:	89 e5                	mov    %esp,%ebp
  801d80:	57                   	push   %edi
  801d81:	56                   	push   %esi
  801d82:	53                   	push   %ebx
  801d83:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801d86:	8b 45 08             	mov    0x8(%ebp),%eax
  801d89:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d8c:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801d8f:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801d92:	8b 7d 18             	mov    0x18(%ebp),%edi
  801d95:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801d98:	cd 30                	int    $0x30
  801d9a:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801d9d:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801da0:	83 c4 10             	add    $0x10,%esp
  801da3:	5b                   	pop    %ebx
  801da4:	5e                   	pop    %esi
  801da5:	5f                   	pop    %edi
  801da6:	5d                   	pop    %ebp
  801da7:	c3                   	ret    

00801da8 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801da8:	55                   	push   %ebp
  801da9:	89 e5                	mov    %esp,%ebp
  801dab:	83 ec 04             	sub    $0x4,%esp
  801dae:	8b 45 10             	mov    0x10(%ebp),%eax
  801db1:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801db4:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801db7:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801dbb:	8b 45 08             	mov    0x8(%ebp),%eax
  801dbe:	6a 00                	push   $0x0
  801dc0:	51                   	push   %ecx
  801dc1:	52                   	push   %edx
  801dc2:	ff 75 0c             	pushl  0xc(%ebp)
  801dc5:	50                   	push   %eax
  801dc6:	6a 00                	push   $0x0
  801dc8:	e8 b0 ff ff ff       	call   801d7d <syscall>
  801dcd:	83 c4 18             	add    $0x18,%esp
}
  801dd0:	90                   	nop
  801dd1:	c9                   	leave  
  801dd2:	c3                   	ret    

00801dd3 <sys_cgetc>:

int
sys_cgetc(void)
{
  801dd3:	55                   	push   %ebp
  801dd4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801dd6:	6a 00                	push   $0x0
  801dd8:	6a 00                	push   $0x0
  801dda:	6a 00                	push   $0x0
  801ddc:	6a 00                	push   $0x0
  801dde:	6a 00                	push   $0x0
  801de0:	6a 02                	push   $0x2
  801de2:	e8 96 ff ff ff       	call   801d7d <syscall>
  801de7:	83 c4 18             	add    $0x18,%esp
}
  801dea:	c9                   	leave  
  801deb:	c3                   	ret    

00801dec <sys_lock_cons>:

void sys_lock_cons(void)
{
  801dec:	55                   	push   %ebp
  801ded:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801def:	6a 00                	push   $0x0
  801df1:	6a 00                	push   $0x0
  801df3:	6a 00                	push   $0x0
  801df5:	6a 00                	push   $0x0
  801df7:	6a 00                	push   $0x0
  801df9:	6a 03                	push   $0x3
  801dfb:	e8 7d ff ff ff       	call   801d7d <syscall>
  801e00:	83 c4 18             	add    $0x18,%esp
}
  801e03:	90                   	nop
  801e04:	c9                   	leave  
  801e05:	c3                   	ret    

00801e06 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801e06:	55                   	push   %ebp
  801e07:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801e09:	6a 00                	push   $0x0
  801e0b:	6a 00                	push   $0x0
  801e0d:	6a 00                	push   $0x0
  801e0f:	6a 00                	push   $0x0
  801e11:	6a 00                	push   $0x0
  801e13:	6a 04                	push   $0x4
  801e15:	e8 63 ff ff ff       	call   801d7d <syscall>
  801e1a:	83 c4 18             	add    $0x18,%esp
}
  801e1d:	90                   	nop
  801e1e:	c9                   	leave  
  801e1f:	c3                   	ret    

00801e20 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801e20:	55                   	push   %ebp
  801e21:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801e23:	8b 55 0c             	mov    0xc(%ebp),%edx
  801e26:	8b 45 08             	mov    0x8(%ebp),%eax
  801e29:	6a 00                	push   $0x0
  801e2b:	6a 00                	push   $0x0
  801e2d:	6a 00                	push   $0x0
  801e2f:	52                   	push   %edx
  801e30:	50                   	push   %eax
  801e31:	6a 08                	push   $0x8
  801e33:	e8 45 ff ff ff       	call   801d7d <syscall>
  801e38:	83 c4 18             	add    $0x18,%esp
}
  801e3b:	c9                   	leave  
  801e3c:	c3                   	ret    

00801e3d <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801e3d:	55                   	push   %ebp
  801e3e:	89 e5                	mov    %esp,%ebp
  801e40:	56                   	push   %esi
  801e41:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801e42:	8b 75 18             	mov    0x18(%ebp),%esi
  801e45:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801e48:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801e4b:	8b 55 0c             	mov    0xc(%ebp),%edx
  801e4e:	8b 45 08             	mov    0x8(%ebp),%eax
  801e51:	56                   	push   %esi
  801e52:	53                   	push   %ebx
  801e53:	51                   	push   %ecx
  801e54:	52                   	push   %edx
  801e55:	50                   	push   %eax
  801e56:	6a 09                	push   $0x9
  801e58:	e8 20 ff ff ff       	call   801d7d <syscall>
  801e5d:	83 c4 18             	add    $0x18,%esp
}
  801e60:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801e63:	5b                   	pop    %ebx
  801e64:	5e                   	pop    %esi
  801e65:	5d                   	pop    %ebp
  801e66:	c3                   	ret    

00801e67 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801e67:	55                   	push   %ebp
  801e68:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801e6a:	6a 00                	push   $0x0
  801e6c:	6a 00                	push   $0x0
  801e6e:	6a 00                	push   $0x0
  801e70:	6a 00                	push   $0x0
  801e72:	ff 75 08             	pushl  0x8(%ebp)
  801e75:	6a 0a                	push   $0xa
  801e77:	e8 01 ff ff ff       	call   801d7d <syscall>
  801e7c:	83 c4 18             	add    $0x18,%esp
}
  801e7f:	c9                   	leave  
  801e80:	c3                   	ret    

00801e81 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801e81:	55                   	push   %ebp
  801e82:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801e84:	6a 00                	push   $0x0
  801e86:	6a 00                	push   $0x0
  801e88:	6a 00                	push   $0x0
  801e8a:	ff 75 0c             	pushl  0xc(%ebp)
  801e8d:	ff 75 08             	pushl  0x8(%ebp)
  801e90:	6a 0b                	push   $0xb
  801e92:	e8 e6 fe ff ff       	call   801d7d <syscall>
  801e97:	83 c4 18             	add    $0x18,%esp
}
  801e9a:	c9                   	leave  
  801e9b:	c3                   	ret    

00801e9c <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801e9c:	55                   	push   %ebp
  801e9d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801e9f:	6a 00                	push   $0x0
  801ea1:	6a 00                	push   $0x0
  801ea3:	6a 00                	push   $0x0
  801ea5:	6a 00                	push   $0x0
  801ea7:	6a 00                	push   $0x0
  801ea9:	6a 0c                	push   $0xc
  801eab:	e8 cd fe ff ff       	call   801d7d <syscall>
  801eb0:	83 c4 18             	add    $0x18,%esp
}
  801eb3:	c9                   	leave  
  801eb4:	c3                   	ret    

00801eb5 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801eb5:	55                   	push   %ebp
  801eb6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801eb8:	6a 00                	push   $0x0
  801eba:	6a 00                	push   $0x0
  801ebc:	6a 00                	push   $0x0
  801ebe:	6a 00                	push   $0x0
  801ec0:	6a 00                	push   $0x0
  801ec2:	6a 0d                	push   $0xd
  801ec4:	e8 b4 fe ff ff       	call   801d7d <syscall>
  801ec9:	83 c4 18             	add    $0x18,%esp
}
  801ecc:	c9                   	leave  
  801ecd:	c3                   	ret    

00801ece <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801ece:	55                   	push   %ebp
  801ecf:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801ed1:	6a 00                	push   $0x0
  801ed3:	6a 00                	push   $0x0
  801ed5:	6a 00                	push   $0x0
  801ed7:	6a 00                	push   $0x0
  801ed9:	6a 00                	push   $0x0
  801edb:	6a 0e                	push   $0xe
  801edd:	e8 9b fe ff ff       	call   801d7d <syscall>
  801ee2:	83 c4 18             	add    $0x18,%esp
}
  801ee5:	c9                   	leave  
  801ee6:	c3                   	ret    

00801ee7 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801ee7:	55                   	push   %ebp
  801ee8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801eea:	6a 00                	push   $0x0
  801eec:	6a 00                	push   $0x0
  801eee:	6a 00                	push   $0x0
  801ef0:	6a 00                	push   $0x0
  801ef2:	6a 00                	push   $0x0
  801ef4:	6a 0f                	push   $0xf
  801ef6:	e8 82 fe ff ff       	call   801d7d <syscall>
  801efb:	83 c4 18             	add    $0x18,%esp
}
  801efe:	c9                   	leave  
  801eff:	c3                   	ret    

00801f00 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801f00:	55                   	push   %ebp
  801f01:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801f03:	6a 00                	push   $0x0
  801f05:	6a 00                	push   $0x0
  801f07:	6a 00                	push   $0x0
  801f09:	6a 00                	push   $0x0
  801f0b:	ff 75 08             	pushl  0x8(%ebp)
  801f0e:	6a 10                	push   $0x10
  801f10:	e8 68 fe ff ff       	call   801d7d <syscall>
  801f15:	83 c4 18             	add    $0x18,%esp
}
  801f18:	c9                   	leave  
  801f19:	c3                   	ret    

00801f1a <sys_scarce_memory>:

void sys_scarce_memory()
{
  801f1a:	55                   	push   %ebp
  801f1b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801f1d:	6a 00                	push   $0x0
  801f1f:	6a 00                	push   $0x0
  801f21:	6a 00                	push   $0x0
  801f23:	6a 00                	push   $0x0
  801f25:	6a 00                	push   $0x0
  801f27:	6a 11                	push   $0x11
  801f29:	e8 4f fe ff ff       	call   801d7d <syscall>
  801f2e:	83 c4 18             	add    $0x18,%esp
}
  801f31:	90                   	nop
  801f32:	c9                   	leave  
  801f33:	c3                   	ret    

00801f34 <sys_cputc>:

void
sys_cputc(const char c)
{
  801f34:	55                   	push   %ebp
  801f35:	89 e5                	mov    %esp,%ebp
  801f37:	83 ec 04             	sub    $0x4,%esp
  801f3a:	8b 45 08             	mov    0x8(%ebp),%eax
  801f3d:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801f40:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801f44:	6a 00                	push   $0x0
  801f46:	6a 00                	push   $0x0
  801f48:	6a 00                	push   $0x0
  801f4a:	6a 00                	push   $0x0
  801f4c:	50                   	push   %eax
  801f4d:	6a 01                	push   $0x1
  801f4f:	e8 29 fe ff ff       	call   801d7d <syscall>
  801f54:	83 c4 18             	add    $0x18,%esp
}
  801f57:	90                   	nop
  801f58:	c9                   	leave  
  801f59:	c3                   	ret    

00801f5a <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801f5a:	55                   	push   %ebp
  801f5b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801f5d:	6a 00                	push   $0x0
  801f5f:	6a 00                	push   $0x0
  801f61:	6a 00                	push   $0x0
  801f63:	6a 00                	push   $0x0
  801f65:	6a 00                	push   $0x0
  801f67:	6a 14                	push   $0x14
  801f69:	e8 0f fe ff ff       	call   801d7d <syscall>
  801f6e:	83 c4 18             	add    $0x18,%esp
}
  801f71:	90                   	nop
  801f72:	c9                   	leave  
  801f73:	c3                   	ret    

00801f74 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801f74:	55                   	push   %ebp
  801f75:	89 e5                	mov    %esp,%ebp
  801f77:	83 ec 04             	sub    $0x4,%esp
  801f7a:	8b 45 10             	mov    0x10(%ebp),%eax
  801f7d:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801f80:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801f83:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801f87:	8b 45 08             	mov    0x8(%ebp),%eax
  801f8a:	6a 00                	push   $0x0
  801f8c:	51                   	push   %ecx
  801f8d:	52                   	push   %edx
  801f8e:	ff 75 0c             	pushl  0xc(%ebp)
  801f91:	50                   	push   %eax
  801f92:	6a 15                	push   $0x15
  801f94:	e8 e4 fd ff ff       	call   801d7d <syscall>
  801f99:	83 c4 18             	add    $0x18,%esp
}
  801f9c:	c9                   	leave  
  801f9d:	c3                   	ret    

00801f9e <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801f9e:	55                   	push   %ebp
  801f9f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801fa1:	8b 55 10             	mov    0x10(%ebp),%edx
  801fa4:	8b 45 0c             	mov    0xc(%ebp),%eax
  801fa7:	6a 00                	push   $0x0
  801fa9:	6a 00                	push   $0x0
  801fab:	52                   	push   %edx
  801fac:	50                   	push   %eax
  801fad:	ff 75 08             	pushl  0x8(%ebp)
  801fb0:	6a 16                	push   $0x16
  801fb2:	e8 c6 fd ff ff       	call   801d7d <syscall>
  801fb7:	83 c4 18             	add    $0x18,%esp
}
  801fba:	c9                   	leave  
  801fbb:	c3                   	ret    

00801fbc <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801fbc:	55                   	push   %ebp
  801fbd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801fbf:	8b 55 0c             	mov    0xc(%ebp),%edx
  801fc2:	8b 45 08             	mov    0x8(%ebp),%eax
  801fc5:	6a 00                	push   $0x0
  801fc7:	6a 00                	push   $0x0
  801fc9:	6a 00                	push   $0x0
  801fcb:	52                   	push   %edx
  801fcc:	50                   	push   %eax
  801fcd:	6a 17                	push   $0x17
  801fcf:	e8 a9 fd ff ff       	call   801d7d <syscall>
  801fd4:	83 c4 18             	add    $0x18,%esp
}
  801fd7:	c9                   	leave  
  801fd8:	c3                   	ret    

00801fd9 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801fd9:	55                   	push   %ebp
  801fda:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801fdc:	8b 55 0c             	mov    0xc(%ebp),%edx
  801fdf:	8b 45 08             	mov    0x8(%ebp),%eax
  801fe2:	6a 00                	push   $0x0
  801fe4:	6a 00                	push   $0x0
  801fe6:	6a 00                	push   $0x0
  801fe8:	52                   	push   %edx
  801fe9:	50                   	push   %eax
  801fea:	6a 18                	push   $0x18
  801fec:	e8 8c fd ff ff       	call   801d7d <syscall>
  801ff1:	83 c4 18             	add    $0x18,%esp
}
  801ff4:	c9                   	leave  
  801ff5:	c3                   	ret    

00801ff6 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801ff6:	55                   	push   %ebp
  801ff7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801ff9:	8b 45 08             	mov    0x8(%ebp),%eax
  801ffc:	6a 00                	push   $0x0
  801ffe:	ff 75 14             	pushl  0x14(%ebp)
  802001:	ff 75 10             	pushl  0x10(%ebp)
  802004:	ff 75 0c             	pushl  0xc(%ebp)
  802007:	50                   	push   %eax
  802008:	6a 19                	push   $0x19
  80200a:	e8 6e fd ff ff       	call   801d7d <syscall>
  80200f:	83 c4 18             	add    $0x18,%esp
}
  802012:	c9                   	leave  
  802013:	c3                   	ret    

00802014 <sys_run_env>:

void sys_run_env(int32 envId)
{
  802014:	55                   	push   %ebp
  802015:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  802017:	8b 45 08             	mov    0x8(%ebp),%eax
  80201a:	6a 00                	push   $0x0
  80201c:	6a 00                	push   $0x0
  80201e:	6a 00                	push   $0x0
  802020:	6a 00                	push   $0x0
  802022:	50                   	push   %eax
  802023:	6a 1a                	push   $0x1a
  802025:	e8 53 fd ff ff       	call   801d7d <syscall>
  80202a:	83 c4 18             	add    $0x18,%esp
}
  80202d:	90                   	nop
  80202e:	c9                   	leave  
  80202f:	c3                   	ret    

00802030 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  802030:	55                   	push   %ebp
  802031:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  802033:	8b 45 08             	mov    0x8(%ebp),%eax
  802036:	6a 00                	push   $0x0
  802038:	6a 00                	push   $0x0
  80203a:	6a 00                	push   $0x0
  80203c:	6a 00                	push   $0x0
  80203e:	50                   	push   %eax
  80203f:	6a 1b                	push   $0x1b
  802041:	e8 37 fd ff ff       	call   801d7d <syscall>
  802046:	83 c4 18             	add    $0x18,%esp
}
  802049:	c9                   	leave  
  80204a:	c3                   	ret    

0080204b <sys_getenvid>:

int32 sys_getenvid(void)
{
  80204b:	55                   	push   %ebp
  80204c:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  80204e:	6a 00                	push   $0x0
  802050:	6a 00                	push   $0x0
  802052:	6a 00                	push   $0x0
  802054:	6a 00                	push   $0x0
  802056:	6a 00                	push   $0x0
  802058:	6a 05                	push   $0x5
  80205a:	e8 1e fd ff ff       	call   801d7d <syscall>
  80205f:	83 c4 18             	add    $0x18,%esp
}
  802062:	c9                   	leave  
  802063:	c3                   	ret    

00802064 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  802064:	55                   	push   %ebp
  802065:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  802067:	6a 00                	push   $0x0
  802069:	6a 00                	push   $0x0
  80206b:	6a 00                	push   $0x0
  80206d:	6a 00                	push   $0x0
  80206f:	6a 00                	push   $0x0
  802071:	6a 06                	push   $0x6
  802073:	e8 05 fd ff ff       	call   801d7d <syscall>
  802078:	83 c4 18             	add    $0x18,%esp
}
  80207b:	c9                   	leave  
  80207c:	c3                   	ret    

0080207d <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  80207d:	55                   	push   %ebp
  80207e:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  802080:	6a 00                	push   $0x0
  802082:	6a 00                	push   $0x0
  802084:	6a 00                	push   $0x0
  802086:	6a 00                	push   $0x0
  802088:	6a 00                	push   $0x0
  80208a:	6a 07                	push   $0x7
  80208c:	e8 ec fc ff ff       	call   801d7d <syscall>
  802091:	83 c4 18             	add    $0x18,%esp
}
  802094:	c9                   	leave  
  802095:	c3                   	ret    

00802096 <sys_exit_env>:


void sys_exit_env(void)
{
  802096:	55                   	push   %ebp
  802097:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  802099:	6a 00                	push   $0x0
  80209b:	6a 00                	push   $0x0
  80209d:	6a 00                	push   $0x0
  80209f:	6a 00                	push   $0x0
  8020a1:	6a 00                	push   $0x0
  8020a3:	6a 1c                	push   $0x1c
  8020a5:	e8 d3 fc ff ff       	call   801d7d <syscall>
  8020aa:	83 c4 18             	add    $0x18,%esp
}
  8020ad:	90                   	nop
  8020ae:	c9                   	leave  
  8020af:	c3                   	ret    

008020b0 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8020b0:	55                   	push   %ebp
  8020b1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8020b3:	6a 00                	push   $0x0
  8020b5:	6a 00                	push   $0x0
  8020b7:	ff 75 10             	pushl  0x10(%ebp)
  8020ba:	ff 75 0c             	pushl  0xc(%ebp)
  8020bd:	ff 75 08             	pushl  0x8(%ebp)
  8020c0:	6a 13                	push   $0x13
  8020c2:	e8 b6 fc ff ff       	call   801d7d <syscall>
  8020c7:	83 c4 18             	add    $0x18,%esp
	return ;
  8020ca:	90                   	nop
}
  8020cb:	c9                   	leave  
  8020cc:	c3                   	ret    

008020cd <sys_rcr2>:
uint32 sys_rcr2()
{
  8020cd:	55                   	push   %ebp
  8020ce:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8020d0:	6a 00                	push   $0x0
  8020d2:	6a 00                	push   $0x0
  8020d4:	6a 00                	push   $0x0
  8020d6:	6a 00                	push   $0x0
  8020d8:	6a 00                	push   $0x0
  8020da:	6a 1e                	push   $0x1e
  8020dc:	e8 9c fc ff ff       	call   801d7d <syscall>
  8020e1:	83 c4 18             	add    $0x18,%esp
}
  8020e4:	c9                   	leave  
  8020e5:	c3                   	ret    

008020e6 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8020e6:	55                   	push   %ebp
  8020e7:	89 e5                	mov    %esp,%ebp
  8020e9:	83 ec 04             	sub    $0x4,%esp
  8020ec:	8b 45 08             	mov    0x8(%ebp),%eax
  8020ef:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8020f2:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8020f6:	6a 00                	push   $0x0
  8020f8:	6a 00                	push   $0x0
  8020fa:	6a 00                	push   $0x0
  8020fc:	6a 00                	push   $0x0
  8020fe:	50                   	push   %eax
  8020ff:	6a 1f                	push   $0x1f
  802101:	e8 77 fc ff ff       	call   801d7d <syscall>
  802106:	83 c4 18             	add    $0x18,%esp
	return ;
  802109:	90                   	nop
}
  80210a:	c9                   	leave  
  80210b:	c3                   	ret    

0080210c <rsttst>:
void rsttst()
{
  80210c:	55                   	push   %ebp
  80210d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  80210f:	6a 00                	push   $0x0
  802111:	6a 00                	push   $0x0
  802113:	6a 00                	push   $0x0
  802115:	6a 00                	push   $0x0
  802117:	6a 00                	push   $0x0
  802119:	6a 21                	push   $0x21
  80211b:	e8 5d fc ff ff       	call   801d7d <syscall>
  802120:	83 c4 18             	add    $0x18,%esp
	return ;
  802123:	90                   	nop
}
  802124:	c9                   	leave  
  802125:	c3                   	ret    

00802126 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  802126:	55                   	push   %ebp
  802127:	89 e5                	mov    %esp,%ebp
  802129:	83 ec 04             	sub    $0x4,%esp
  80212c:	8b 45 14             	mov    0x14(%ebp),%eax
  80212f:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  802132:	8b 55 18             	mov    0x18(%ebp),%edx
  802135:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802139:	52                   	push   %edx
  80213a:	50                   	push   %eax
  80213b:	ff 75 10             	pushl  0x10(%ebp)
  80213e:	ff 75 0c             	pushl  0xc(%ebp)
  802141:	ff 75 08             	pushl  0x8(%ebp)
  802144:	6a 20                	push   $0x20
  802146:	e8 32 fc ff ff       	call   801d7d <syscall>
  80214b:	83 c4 18             	add    $0x18,%esp
	return ;
  80214e:	90                   	nop
}
  80214f:	c9                   	leave  
  802150:	c3                   	ret    

00802151 <chktst>:
void chktst(uint32 n)
{
  802151:	55                   	push   %ebp
  802152:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  802154:	6a 00                	push   $0x0
  802156:	6a 00                	push   $0x0
  802158:	6a 00                	push   $0x0
  80215a:	6a 00                	push   $0x0
  80215c:	ff 75 08             	pushl  0x8(%ebp)
  80215f:	6a 22                	push   $0x22
  802161:	e8 17 fc ff ff       	call   801d7d <syscall>
  802166:	83 c4 18             	add    $0x18,%esp
	return ;
  802169:	90                   	nop
}
  80216a:	c9                   	leave  
  80216b:	c3                   	ret    

0080216c <inctst>:

void inctst()
{
  80216c:	55                   	push   %ebp
  80216d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  80216f:	6a 00                	push   $0x0
  802171:	6a 00                	push   $0x0
  802173:	6a 00                	push   $0x0
  802175:	6a 00                	push   $0x0
  802177:	6a 00                	push   $0x0
  802179:	6a 23                	push   $0x23
  80217b:	e8 fd fb ff ff       	call   801d7d <syscall>
  802180:	83 c4 18             	add    $0x18,%esp
	return ;
  802183:	90                   	nop
}
  802184:	c9                   	leave  
  802185:	c3                   	ret    

00802186 <gettst>:
uint32 gettst()
{
  802186:	55                   	push   %ebp
  802187:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  802189:	6a 00                	push   $0x0
  80218b:	6a 00                	push   $0x0
  80218d:	6a 00                	push   $0x0
  80218f:	6a 00                	push   $0x0
  802191:	6a 00                	push   $0x0
  802193:	6a 24                	push   $0x24
  802195:	e8 e3 fb ff ff       	call   801d7d <syscall>
  80219a:	83 c4 18             	add    $0x18,%esp
}
  80219d:	c9                   	leave  
  80219e:	c3                   	ret    

0080219f <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  80219f:	55                   	push   %ebp
  8021a0:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  8021a2:	6a 00                	push   $0x0
  8021a4:	6a 00                	push   $0x0
  8021a6:	6a 00                	push   $0x0
  8021a8:	6a 00                	push   $0x0
  8021aa:	6a 00                	push   $0x0
  8021ac:	6a 25                	push   $0x25
  8021ae:	e8 ca fb ff ff       	call   801d7d <syscall>
  8021b3:	83 c4 18             	add    $0x18,%esp
  8021b6:	a3 48 40 80 00       	mov    %eax,0x804048
	return uheapPlaceStrategy ;
  8021bb:	a1 48 40 80 00       	mov    0x804048,%eax
}
  8021c0:	c9                   	leave  
  8021c1:	c3                   	ret    

008021c2 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  8021c2:	55                   	push   %ebp
  8021c3:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8021c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8021c8:	a3 48 40 80 00       	mov    %eax,0x804048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8021cd:	6a 00                	push   $0x0
  8021cf:	6a 00                	push   $0x0
  8021d1:	6a 00                	push   $0x0
  8021d3:	6a 00                	push   $0x0
  8021d5:	ff 75 08             	pushl  0x8(%ebp)
  8021d8:	6a 26                	push   $0x26
  8021da:	e8 9e fb ff ff       	call   801d7d <syscall>
  8021df:	83 c4 18             	add    $0x18,%esp
	return ;
  8021e2:	90                   	nop
}
  8021e3:	c9                   	leave  
  8021e4:	c3                   	ret    

008021e5 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8021e5:	55                   	push   %ebp
  8021e6:	89 e5                	mov    %esp,%ebp
  8021e8:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8021e9:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8021ec:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8021ef:	8b 55 0c             	mov    0xc(%ebp),%edx
  8021f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8021f5:	6a 00                	push   $0x0
  8021f7:	53                   	push   %ebx
  8021f8:	51                   	push   %ecx
  8021f9:	52                   	push   %edx
  8021fa:	50                   	push   %eax
  8021fb:	6a 27                	push   $0x27
  8021fd:	e8 7b fb ff ff       	call   801d7d <syscall>
  802202:	83 c4 18             	add    $0x18,%esp
}
  802205:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802208:	c9                   	leave  
  802209:	c3                   	ret    

0080220a <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  80220a:	55                   	push   %ebp
  80220b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  80220d:	8b 55 0c             	mov    0xc(%ebp),%edx
  802210:	8b 45 08             	mov    0x8(%ebp),%eax
  802213:	6a 00                	push   $0x0
  802215:	6a 00                	push   $0x0
  802217:	6a 00                	push   $0x0
  802219:	52                   	push   %edx
  80221a:	50                   	push   %eax
  80221b:	6a 28                	push   $0x28
  80221d:	e8 5b fb ff ff       	call   801d7d <syscall>
  802222:	83 c4 18             	add    $0x18,%esp
}
  802225:	c9                   	leave  
  802226:	c3                   	ret    

00802227 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  802227:	55                   	push   %ebp
  802228:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  80222a:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80222d:	8b 55 0c             	mov    0xc(%ebp),%edx
  802230:	8b 45 08             	mov    0x8(%ebp),%eax
  802233:	6a 00                	push   $0x0
  802235:	51                   	push   %ecx
  802236:	ff 75 10             	pushl  0x10(%ebp)
  802239:	52                   	push   %edx
  80223a:	50                   	push   %eax
  80223b:	6a 29                	push   $0x29
  80223d:	e8 3b fb ff ff       	call   801d7d <syscall>
  802242:	83 c4 18             	add    $0x18,%esp
}
  802245:	c9                   	leave  
  802246:	c3                   	ret    

00802247 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  802247:	55                   	push   %ebp
  802248:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  80224a:	6a 00                	push   $0x0
  80224c:	6a 00                	push   $0x0
  80224e:	ff 75 10             	pushl  0x10(%ebp)
  802251:	ff 75 0c             	pushl  0xc(%ebp)
  802254:	ff 75 08             	pushl  0x8(%ebp)
  802257:	6a 12                	push   $0x12
  802259:	e8 1f fb ff ff       	call   801d7d <syscall>
  80225e:	83 c4 18             	add    $0x18,%esp
	return ;
  802261:	90                   	nop
}
  802262:	c9                   	leave  
  802263:	c3                   	ret    

00802264 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  802264:	55                   	push   %ebp
  802265:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  802267:	8b 55 0c             	mov    0xc(%ebp),%edx
  80226a:	8b 45 08             	mov    0x8(%ebp),%eax
  80226d:	6a 00                	push   $0x0
  80226f:	6a 00                	push   $0x0
  802271:	6a 00                	push   $0x0
  802273:	52                   	push   %edx
  802274:	50                   	push   %eax
  802275:	6a 2a                	push   $0x2a
  802277:	e8 01 fb ff ff       	call   801d7d <syscall>
  80227c:	83 c4 18             	add    $0x18,%esp
	return;
  80227f:	90                   	nop
}
  802280:	c9                   	leave  
  802281:	c3                   	ret    

00802282 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802282:	55                   	push   %ebp
  802283:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  802285:	6a 00                	push   $0x0
  802287:	6a 00                	push   $0x0
  802289:	6a 00                	push   $0x0
  80228b:	6a 00                	push   $0x0
  80228d:	6a 00                	push   $0x0
  80228f:	6a 2b                	push   $0x2b
  802291:	e8 e7 fa ff ff       	call   801d7d <syscall>
  802296:	83 c4 18             	add    $0x18,%esp
}
  802299:	c9                   	leave  
  80229a:	c3                   	ret    

0080229b <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  80229b:	55                   	push   %ebp
  80229c:	89 e5                	mov    %esp,%ebp
  80229e:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  8022a1:	83 ec 04             	sub    $0x4,%esp
  8022a4:	68 6c 35 80 00       	push   $0x80356c
  8022a9:	68 0a 01 00 00       	push   $0x10a
  8022ae:	68 7c 35 80 00       	push   $0x80357c
  8022b3:	e8 26 08 00 00       	call   802ade <_panic>

008022b8 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  8022b8:	55                   	push   %ebp
  8022b9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  8022bb:	6a 00                	push   $0x0
  8022bd:	6a 00                	push   $0x0
  8022bf:	6a 00                	push   $0x0
  8022c1:	ff 75 0c             	pushl  0xc(%ebp)
  8022c4:	ff 75 08             	pushl  0x8(%ebp)
  8022c7:	6a 33                	push   $0x33
  8022c9:	e8 af fa ff ff       	call   801d7d <syscall>
  8022ce:	83 c4 18             	add    $0x18,%esp
	return;
  8022d1:	90                   	nop
}
  8022d2:	c9                   	leave  
  8022d3:	c3                   	ret    

008022d4 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  8022d4:	55                   	push   %ebp
  8022d5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  8022d7:	6a 00                	push   $0x0
  8022d9:	6a 00                	push   $0x0
  8022db:	6a 00                	push   $0x0
  8022dd:	ff 75 0c             	pushl  0xc(%ebp)
  8022e0:	ff 75 08             	pushl  0x8(%ebp)
  8022e3:	6a 34                	push   $0x34
  8022e5:	e8 93 fa ff ff       	call   801d7d <syscall>
  8022ea:	83 c4 18             	add    $0x18,%esp
	return ;
  8022ed:	90                   	nop
}
  8022ee:	c9                   	leave  
  8022ef:	c3                   	ret    

008022f0 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  8022f0:	55                   	push   %ebp
  8022f1:	89 e5                	mov    %esp,%ebp
  8022f3:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8022f6:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  8022fd:	eb 36                	jmp    802335 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  8022ff:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802302:	c1 e0 04             	shl    $0x4,%eax
  802305:	05 60 40 80 00       	add    $0x804060,%eax
  80230a:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802310:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802313:	c1 e0 04             	shl    $0x4,%eax
  802316:	05 64 40 80 00       	add    $0x804064,%eax
  80231b:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802321:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802324:	c1 e0 04             	shl    $0x4,%eax
  802327:	05 6c 40 80 00       	add    $0x80406c,%eax
  80232c:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802332:	ff 45 fc             	incl   -0x4(%ebp)
  802335:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  802339:	7e c4                	jle    8022ff <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  80233b:	90                   	nop
  80233c:	c9                   	leave  
  80233d:	c3                   	ret    

0080233e <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  80233e:	55                   	push   %ebp
  80233f:	89 e5                	mov    %esp,%ebp
  802341:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802344:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  80234b:	eb 24                	jmp    802371 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  80234d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802350:	c1 e0 04             	shl    $0x4,%eax
  802353:	05 6c 40 80 00       	add    $0x80406c,%eax
  802358:	8b 00                	mov    (%eax),%eax
  80235a:	83 ec 04             	sub    $0x4,%esp
  80235d:	50                   	push   %eax
  80235e:	ff 75 f4             	pushl  -0xc(%ebp)
  802361:	68 8c 35 80 00       	push   $0x80358c
  802366:	e8 4c e1 ff ff       	call   8004b7 <cprintf>
  80236b:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  80236e:	ff 45 f4             	incl   -0xc(%ebp)
  802371:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802375:	7e d6                	jle    80234d <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802377:	90                   	nop
  802378:	c9                   	leave  
  802379:	c3                   	ret    

0080237a <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  80237a:	55                   	push   %ebp
  80237b:	89 e5                	mov    %esp,%ebp
  80237d:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  802380:	8b 45 08             	mov    0x8(%ebp),%eax
  802383:	83 e8 0a             	sub    $0xa,%eax
  802386:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  802389:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80238c:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  80238f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802392:	8a 00                	mov    (%eax),%al
  802394:	0f b6 c0             	movzbl %al,%eax
  802397:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  80239a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80239d:	ba 01 00 00 00       	mov    $0x1,%edx
  8023a2:	88 c1                	mov    %al,%cl
  8023a4:	d3 e2                	shl    %cl,%edx
  8023a6:	89 d0                	mov    %edx,%eax

}
  8023a8:	c9                   	leave  
  8023a9:	c3                   	ret    

008023aa <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  8023aa:	55                   	push   %ebp
  8023ab:	89 e5                	mov    %esp,%ebp
  8023ad:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  8023b0:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8023b4:	75 0a                	jne    8023c0 <alloc_block+0x16>
  8023b6:	b8 00 00 00 00       	mov    $0x0,%eax
  8023bb:	e9 9e 04 00 00       	jmp    80285e <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  8023c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8023c3:	83 c0 0a             	add    $0xa,%eax
  8023c6:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  8023c9:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  8023d0:	eb 1e                	jmp    8023f0 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  8023d2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023d5:	ba 01 00 00 00       	mov    $0x1,%edx
  8023da:	88 c1                	mov    %al,%cl
  8023dc:	d3 e2                	shl    %cl,%edx
  8023de:	89 d0                	mov    %edx,%eax
  8023e0:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8023e3:	72 08                	jb     8023ed <alloc_block+0x43>
			level=i;
  8023e5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023e8:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  8023eb:	eb 09                	jmp    8023f6 <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  8023ed:	ff 45 f0             	incl   -0x10(%ebp)
  8023f0:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  8023f4:	7e dc                	jle    8023d2 <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  8023f6:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  8023fd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802400:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  802403:	eb 23                	jmp    802428 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  802405:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802408:	c1 e0 04             	shl    $0x4,%eax
  80240b:	05 6c 40 80 00       	add    $0x80406c,%eax
  802410:	8b 00                	mov    (%eax),%eax
  802412:	85 c0                	test   %eax,%eax
  802414:	74 0f                	je     802425 <alloc_block+0x7b>
			found = 1;
  802416:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  80241d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802420:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  802423:	eb 09                	jmp    80242e <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802425:	ff 45 e4             	incl   -0x1c(%ebp)
  802428:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  80242c:	7e d7                	jle    802405 <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  80242e:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802432:	0f 85 4e 03 00 00    	jne    802786 <alloc_block+0x3dc>

		void *address = create_buddy_space();
  802438:	e8 f7 f2 ff ff       	call   801734 <create_buddy_space>
  80243d:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  802440:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802444:	75 0a                	jne    802450 <alloc_block+0xa6>
  802446:	b8 00 00 00 00       	mov    $0x0,%eax
  80244b:	e9 0e 04 00 00       	jmp    80285e <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  802450:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802453:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  802456:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802459:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  80245c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80245f:	05 00 08 00 00       	add    $0x800,%eax
  802464:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  802467:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80246a:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  80246d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802470:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  802474:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802477:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  80247a:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80247d:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  802481:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802484:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  802487:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  80248b:	75 14                	jne    8024a1 <alloc_block+0xf7>
  80248d:	83 ec 04             	sub    $0x4,%esp
  802490:	68 9c 35 80 00       	push   $0x80359c
  802495:	6a 5a                	push   $0x5a
  802497:	68 bf 35 80 00       	push   $0x8035bf
  80249c:	e8 3d 06 00 00       	call   802ade <_panic>
  8024a1:	8b 15 10 41 80 00    	mov    0x804110,%edx
  8024a7:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8024aa:	89 50 02             	mov    %edx,0x2(%eax)
  8024ad:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8024b0:	8b 40 02             	mov    0x2(%eax),%eax
  8024b3:	85 c0                	test   %eax,%eax
  8024b5:	74 0d                	je     8024c4 <alloc_block+0x11a>
  8024b7:	a1 10 41 80 00       	mov    0x804110,%eax
  8024bc:	8b 55 cc             	mov    -0x34(%ebp),%edx
  8024bf:	89 50 06             	mov    %edx,0x6(%eax)
  8024c2:	eb 08                	jmp    8024cc <alloc_block+0x122>
  8024c4:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8024c7:	a3 14 41 80 00       	mov    %eax,0x804114
  8024cc:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8024cf:	a3 10 41 80 00       	mov    %eax,0x804110
  8024d4:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8024d7:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8024de:	a1 1c 41 80 00       	mov    0x80411c,%eax
  8024e3:	40                   	inc    %eax
  8024e4:	a3 1c 41 80 00       	mov    %eax,0x80411c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  8024e9:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  8024ed:	75 14                	jne    802503 <alloc_block+0x159>
  8024ef:	83 ec 04             	sub    $0x4,%esp
  8024f2:	68 9c 35 80 00       	push   $0x80359c
  8024f7:	6a 5b                	push   $0x5b
  8024f9:	68 bf 35 80 00       	push   $0x8035bf
  8024fe:	e8 db 05 00 00       	call   802ade <_panic>
  802503:	8b 15 10 41 80 00    	mov    0x804110,%edx
  802509:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80250c:	89 50 02             	mov    %edx,0x2(%eax)
  80250f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802512:	8b 40 02             	mov    0x2(%eax),%eax
  802515:	85 c0                	test   %eax,%eax
  802517:	74 0d                	je     802526 <alloc_block+0x17c>
  802519:	a1 10 41 80 00       	mov    0x804110,%eax
  80251e:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802521:	89 50 06             	mov    %edx,0x6(%eax)
  802524:	eb 08                	jmp    80252e <alloc_block+0x184>
  802526:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802529:	a3 14 41 80 00       	mov    %eax,0x804114
  80252e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802531:	a3 10 41 80 00       	mov    %eax,0x804110
  802536:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802539:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802540:	a1 1c 41 80 00       	mov    0x80411c,%eax
  802545:	40                   	inc    %eax
  802546:	a3 1c 41 80 00       	mov    %eax,0x80411c
		first_free_level=BUDDY_UPPER_LEVEL;
  80254b:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  802552:	e9 2f 02 00 00       	jmp    802786 <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  802557:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80255a:	c1 e0 04             	shl    $0x4,%eax
  80255d:	05 60 40 80 00       	add    $0x804060,%eax
  802562:	8b 00                	mov    (%eax),%eax
  802564:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  802567:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  80256b:	75 14                	jne    802581 <alloc_block+0x1d7>
  80256d:	83 ec 04             	sub    $0x4,%esp
  802570:	68 d7 35 80 00       	push   $0x8035d7
  802575:	6a 62                	push   $0x62
  802577:	68 bf 35 80 00       	push   $0x8035bf
  80257c:	e8 5d 05 00 00       	call   802ade <_panic>
  802581:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802584:	8b 40 02             	mov    0x2(%eax),%eax
  802587:	85 c0                	test   %eax,%eax
  802589:	74 11                	je     80259c <alloc_block+0x1f2>
  80258b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80258e:	8b 40 02             	mov    0x2(%eax),%eax
  802591:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802594:	8b 52 06             	mov    0x6(%edx),%edx
  802597:	89 50 06             	mov    %edx,0x6(%eax)
  80259a:	eb 14                	jmp    8025b0 <alloc_block+0x206>
  80259c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80259f:	8b 40 06             	mov    0x6(%eax),%eax
  8025a2:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8025a5:	c1 e2 04             	shl    $0x4,%edx
  8025a8:	81 c2 64 40 80 00    	add    $0x804064,%edx
  8025ae:	89 02                	mov    %eax,(%edx)
  8025b0:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025b3:	8b 40 06             	mov    0x6(%eax),%eax
  8025b6:	85 c0                	test   %eax,%eax
  8025b8:	74 11                	je     8025cb <alloc_block+0x221>
  8025ba:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025bd:	8b 40 06             	mov    0x6(%eax),%eax
  8025c0:	8b 55 c8             	mov    -0x38(%ebp),%edx
  8025c3:	8b 52 02             	mov    0x2(%edx),%edx
  8025c6:	89 50 02             	mov    %edx,0x2(%eax)
  8025c9:	eb 14                	jmp    8025df <alloc_block+0x235>
  8025cb:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025ce:	8b 40 02             	mov    0x2(%eax),%eax
  8025d1:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8025d4:	c1 e2 04             	shl    $0x4,%edx
  8025d7:	81 c2 60 40 80 00    	add    $0x804060,%edx
  8025dd:	89 02                	mov    %eax,(%edx)
  8025df:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025e2:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8025e9:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025ec:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8025f3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025f6:	c1 e0 04             	shl    $0x4,%eax
  8025f9:	05 6c 40 80 00       	add    $0x80406c,%eax
  8025fe:	8b 00                	mov    (%eax),%eax
  802600:	8d 50 ff             	lea    -0x1(%eax),%edx
  802603:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802606:	c1 e0 04             	shl    $0x4,%eax
  802609:	05 6c 40 80 00       	add    $0x80406c,%eax
  80260e:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  802610:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802613:	48                   	dec    %eax
  802614:	ba 01 00 00 00       	mov    $0x1,%edx
  802619:	88 c1                	mov    %al,%cl
  80261b:	d3 e2                	shl    %cl,%edx
  80261d:	89 d0                	mov    %edx,%eax
  80261f:	89 c2                	mov    %eax,%edx
  802621:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802624:	31 d0                	xor    %edx,%eax
  802626:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  802629:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80262c:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  80262f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802632:	8d 50 ff             	lea    -0x1(%eax),%edx
  802635:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802638:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  80263a:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80263d:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  802641:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802644:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802648:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80264b:	8d 50 ff             	lea    -0x1(%eax),%edx
  80264e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802651:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  802653:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802657:	75 14                	jne    80266d <alloc_block+0x2c3>
  802659:	83 ec 04             	sub    $0x4,%esp
  80265c:	68 9c 35 80 00       	push   $0x80359c
  802661:	6a 69                	push   $0x69
  802663:	68 bf 35 80 00       	push   $0x8035bf
  802668:	e8 71 04 00 00       	call   802ade <_panic>
  80266d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802670:	48                   	dec    %eax
  802671:	c1 e0 04             	shl    $0x4,%eax
  802674:	05 60 40 80 00       	add    $0x804060,%eax
  802679:	8b 10                	mov    (%eax),%edx
  80267b:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80267e:	89 50 02             	mov    %edx,0x2(%eax)
  802681:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802684:	8b 40 02             	mov    0x2(%eax),%eax
  802687:	85 c0                	test   %eax,%eax
  802689:	74 16                	je     8026a1 <alloc_block+0x2f7>
  80268b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80268e:	48                   	dec    %eax
  80268f:	c1 e0 04             	shl    $0x4,%eax
  802692:	05 60 40 80 00       	add    $0x804060,%eax
  802697:	8b 00                	mov    (%eax),%eax
  802699:	8b 55 c0             	mov    -0x40(%ebp),%edx
  80269c:	89 50 06             	mov    %edx,0x6(%eax)
  80269f:	eb 12                	jmp    8026b3 <alloc_block+0x309>
  8026a1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026a4:	48                   	dec    %eax
  8026a5:	c1 e0 04             	shl    $0x4,%eax
  8026a8:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  8026ae:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8026b1:	89 02                	mov    %eax,(%edx)
  8026b3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026b6:	48                   	dec    %eax
  8026b7:	c1 e0 04             	shl    $0x4,%eax
  8026ba:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  8026c0:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8026c3:	89 02                	mov    %eax,(%edx)
  8026c5:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8026c8:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8026cf:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026d2:	48                   	dec    %eax
  8026d3:	89 c2                	mov    %eax,%edx
  8026d5:	c1 e2 04             	shl    $0x4,%edx
  8026d8:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  8026de:	8b 12                	mov    (%edx),%edx
  8026e0:	42                   	inc    %edx
  8026e1:	c1 e0 04             	shl    $0x4,%eax
  8026e4:	05 6c 40 80 00       	add    $0x80406c,%eax
  8026e9:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  8026eb:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  8026ef:	75 14                	jne    802705 <alloc_block+0x35b>
  8026f1:	83 ec 04             	sub    $0x4,%esp
  8026f4:	68 9c 35 80 00       	push   $0x80359c
  8026f9:	6a 6a                	push   $0x6a
  8026fb:	68 bf 35 80 00       	push   $0x8035bf
  802700:	e8 d9 03 00 00       	call   802ade <_panic>
  802705:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802708:	48                   	dec    %eax
  802709:	c1 e0 04             	shl    $0x4,%eax
  80270c:	05 60 40 80 00       	add    $0x804060,%eax
  802711:	8b 10                	mov    (%eax),%edx
  802713:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802716:	89 50 02             	mov    %edx,0x2(%eax)
  802719:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80271c:	8b 40 02             	mov    0x2(%eax),%eax
  80271f:	85 c0                	test   %eax,%eax
  802721:	74 16                	je     802739 <alloc_block+0x38f>
  802723:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802726:	48                   	dec    %eax
  802727:	c1 e0 04             	shl    $0x4,%eax
  80272a:	05 60 40 80 00       	add    $0x804060,%eax
  80272f:	8b 00                	mov    (%eax),%eax
  802731:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802734:	89 50 06             	mov    %edx,0x6(%eax)
  802737:	eb 12                	jmp    80274b <alloc_block+0x3a1>
  802739:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80273c:	48                   	dec    %eax
  80273d:	c1 e0 04             	shl    $0x4,%eax
  802740:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802746:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802749:	89 02                	mov    %eax,(%edx)
  80274b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80274e:	48                   	dec    %eax
  80274f:	c1 e0 04             	shl    $0x4,%eax
  802752:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802758:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80275b:	89 02                	mov    %eax,(%edx)
  80275d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802760:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802767:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80276a:	48                   	dec    %eax
  80276b:	89 c2                	mov    %eax,%edx
  80276d:	c1 e2 04             	shl    $0x4,%edx
  802770:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802776:	8b 12                	mov    (%edx),%edx
  802778:	42                   	inc    %edx
  802779:	c1 e0 04             	shl    $0x4,%eax
  80277c:	05 6c 40 80 00       	add    $0x80406c,%eax
  802781:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  802783:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  802786:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802789:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80278c:	0f 87 c5 fd ff ff    	ja     802557 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  802792:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802795:	c1 e0 04             	shl    $0x4,%eax
  802798:	05 60 40 80 00       	add    $0x804060,%eax
  80279d:	8b 00                	mov    (%eax),%eax
  80279f:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  8027a2:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  8027a6:	75 14                	jne    8027bc <alloc_block+0x412>
  8027a8:	83 ec 04             	sub    $0x4,%esp
  8027ab:	68 d7 35 80 00       	push   $0x8035d7
  8027b0:	6a 6e                	push   $0x6e
  8027b2:	68 bf 35 80 00       	push   $0x8035bf
  8027b7:	e8 22 03 00 00       	call   802ade <_panic>
  8027bc:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8027bf:	8b 40 02             	mov    0x2(%eax),%eax
  8027c2:	85 c0                	test   %eax,%eax
  8027c4:	74 11                	je     8027d7 <alloc_block+0x42d>
  8027c6:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8027c9:	8b 40 02             	mov    0x2(%eax),%eax
  8027cc:	8b 55 bc             	mov    -0x44(%ebp),%edx
  8027cf:	8b 52 06             	mov    0x6(%edx),%edx
  8027d2:	89 50 06             	mov    %edx,0x6(%eax)
  8027d5:	eb 14                	jmp    8027eb <alloc_block+0x441>
  8027d7:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8027da:	8b 40 06             	mov    0x6(%eax),%eax
  8027dd:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8027e0:	c1 e2 04             	shl    $0x4,%edx
  8027e3:	81 c2 64 40 80 00    	add    $0x804064,%edx
  8027e9:	89 02                	mov    %eax,(%edx)
  8027eb:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8027ee:	8b 40 06             	mov    0x6(%eax),%eax
  8027f1:	85 c0                	test   %eax,%eax
  8027f3:	74 11                	je     802806 <alloc_block+0x45c>
  8027f5:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8027f8:	8b 40 06             	mov    0x6(%eax),%eax
  8027fb:	8b 55 bc             	mov    -0x44(%ebp),%edx
  8027fe:	8b 52 02             	mov    0x2(%edx),%edx
  802801:	89 50 02             	mov    %edx,0x2(%eax)
  802804:	eb 14                	jmp    80281a <alloc_block+0x470>
  802806:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802809:	8b 40 02             	mov    0x2(%eax),%eax
  80280c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80280f:	c1 e2 04             	shl    $0x4,%edx
  802812:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802818:	89 02                	mov    %eax,(%edx)
  80281a:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80281d:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802824:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802827:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80282e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802831:	c1 e0 04             	shl    $0x4,%eax
  802834:	05 6c 40 80 00       	add    $0x80406c,%eax
  802839:	8b 00                	mov    (%eax),%eax
  80283b:	8d 50 ff             	lea    -0x1(%eax),%edx
  80283e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802841:	c1 e0 04             	shl    $0x4,%eax
  802844:	05 6c 40 80 00       	add    $0x80406c,%eax
  802849:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  80284b:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80284e:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  802852:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802855:	83 c0 0a             	add    $0xa,%eax
  802858:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  80285b:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  80285e:	c9                   	leave  
  80285f:	c3                   	ret    

00802860 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  802860:	55                   	push   %ebp
  802861:	89 e5                	mov    %esp,%ebp
  802863:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  802866:	8b 45 08             	mov    0x8(%ebp),%eax
  802869:	83 e8 0a             	sub    $0xa,%eax
  80286c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  80286f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802872:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  802875:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802878:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  80287c:	e9 1a 01 00 00       	jmp    80299b <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802881:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802884:	83 c0 0a             	add    $0xa,%eax
  802887:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  80288a:	ff 75 ec             	pushl  -0x14(%ebp)
  80288d:	e8 e8 fa ff ff       	call   80237a <get_block_size>
  802892:	83 c4 04             	add    $0x4,%esp
  802895:	33 45 f4             	xor    -0xc(%ebp),%eax
  802898:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  80289b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80289e:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  8028a1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028a4:	8a 40 01             	mov    0x1(%eax),%al
  8028a7:	3c 01                	cmp    $0x1,%al
  8028a9:	0f 85 f9 00 00 00    	jne    8029a8 <free_block+0x148>
  8028af:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028b2:	8a 10                	mov    (%eax),%dl
  8028b4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028b7:	8a 00                	mov    (%eax),%al
  8028b9:	38 c2                	cmp    %al,%dl
  8028bb:	0f 85 e7 00 00 00    	jne    8029a8 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  8028c1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8028c4:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8028c7:	73 06                	jae    8028cf <free_block+0x6f>
  8028c9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8028cc:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  8028cf:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8028d3:	75 17                	jne    8028ec <free_block+0x8c>
  8028d5:	83 ec 04             	sub    $0x4,%esp
  8028d8:	68 d7 35 80 00       	push   $0x8035d7
  8028dd:	68 83 00 00 00       	push   $0x83
  8028e2:	68 bf 35 80 00       	push   $0x8035bf
  8028e7:	e8 f2 01 00 00       	call   802ade <_panic>
  8028ec:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028ef:	8b 40 02             	mov    0x2(%eax),%eax
  8028f2:	85 c0                	test   %eax,%eax
  8028f4:	74 11                	je     802907 <free_block+0xa7>
  8028f6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028f9:	8b 40 02             	mov    0x2(%eax),%eax
  8028fc:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8028ff:	8b 52 06             	mov    0x6(%edx),%edx
  802902:	89 50 06             	mov    %edx,0x6(%eax)
  802905:	eb 19                	jmp    802920 <free_block+0xc0>
  802907:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80290a:	8a 00                	mov    (%eax),%al
  80290c:	0f b6 d0             	movzbl %al,%edx
  80290f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802912:	8b 40 06             	mov    0x6(%eax),%eax
  802915:	c1 e2 04             	shl    $0x4,%edx
  802918:	81 c2 64 40 80 00    	add    $0x804064,%edx
  80291e:	89 02                	mov    %eax,(%edx)
  802920:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802923:	8b 40 06             	mov    0x6(%eax),%eax
  802926:	85 c0                	test   %eax,%eax
  802928:	74 11                	je     80293b <free_block+0xdb>
  80292a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80292d:	8b 40 06             	mov    0x6(%eax),%eax
  802930:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802933:	8b 52 02             	mov    0x2(%edx),%edx
  802936:	89 50 02             	mov    %edx,0x2(%eax)
  802939:	eb 19                	jmp    802954 <free_block+0xf4>
  80293b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80293e:	8a 00                	mov    (%eax),%al
  802940:	0f b6 d0             	movzbl %al,%edx
  802943:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802946:	8b 40 02             	mov    0x2(%eax),%eax
  802949:	c1 e2 04             	shl    $0x4,%edx
  80294c:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802952:	89 02                	mov    %eax,(%edx)
  802954:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802957:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80295e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802961:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802968:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80296b:	8a 00                	mov    (%eax),%al
  80296d:	0f b6 c0             	movzbl %al,%eax
  802970:	89 c2                	mov    %eax,%edx
  802972:	c1 e2 04             	shl    $0x4,%edx
  802975:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  80297b:	8b 12                	mov    (%edx),%edx
  80297d:	4a                   	dec    %edx
  80297e:	c1 e0 04             	shl    $0x4,%eax
  802981:	05 6c 40 80 00       	add    $0x80406c,%eax
  802986:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  802988:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80298b:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  80298e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802991:	8a 00                	mov    (%eax),%al
  802993:	8d 50 01             	lea    0x1(%eax),%edx
  802996:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802999:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  80299b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80299e:	8a 00                	mov    (%eax),%al
  8029a0:	3c 0b                	cmp    $0xb,%al
  8029a2:	0f 86 d9 fe ff ff    	jbe    802881 <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  8029a8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029ab:	8a 00                	mov    (%eax),%al
  8029ad:	3c 0b                	cmp    $0xb,%al
  8029af:	76 1c                	jbe    8029cd <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  8029b1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029b4:	83 c0 0a             	add    $0xa,%eax
  8029b7:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  8029ba:	83 ec 0c             	sub    $0xc,%esp
  8029bd:	ff 75 e0             	pushl  -0x20(%ebp)
  8029c0:	e8 b9 ed ff ff       	call   80177e <delete_buddy_space>
  8029c5:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  8029c8:	e9 af 00 00 00       	jmp    802a7c <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  8029cd:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8029d1:	75 17                	jne    8029ea <free_block+0x18a>
  8029d3:	83 ec 04             	sub    $0x4,%esp
  8029d6:	68 9c 35 80 00       	push   $0x80359c
  8029db:	68 8d 00 00 00       	push   $0x8d
  8029e0:	68 bf 35 80 00       	push   $0x8035bf
  8029e5:	e8 f4 00 00 00       	call   802ade <_panic>
  8029ea:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029ed:	8a 00                	mov    (%eax),%al
  8029ef:	0f b6 c0             	movzbl %al,%eax
  8029f2:	c1 e0 04             	shl    $0x4,%eax
  8029f5:	05 60 40 80 00       	add    $0x804060,%eax
  8029fa:	8b 10                	mov    (%eax),%edx
  8029fc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029ff:	89 50 02             	mov    %edx,0x2(%eax)
  802a02:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a05:	8b 40 02             	mov    0x2(%eax),%eax
  802a08:	85 c0                	test   %eax,%eax
  802a0a:	74 1a                	je     802a26 <free_block+0x1c6>
  802a0c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a0f:	8a 00                	mov    (%eax),%al
  802a11:	0f b6 c0             	movzbl %al,%eax
  802a14:	c1 e0 04             	shl    $0x4,%eax
  802a17:	05 60 40 80 00       	add    $0x804060,%eax
  802a1c:	8b 00                	mov    (%eax),%eax
  802a1e:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802a21:	89 50 06             	mov    %edx,0x6(%eax)
  802a24:	eb 16                	jmp    802a3c <free_block+0x1dc>
  802a26:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a29:	8a 00                	mov    (%eax),%al
  802a2b:	0f b6 c0             	movzbl %al,%eax
  802a2e:	c1 e0 04             	shl    $0x4,%eax
  802a31:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802a37:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a3a:	89 02                	mov    %eax,(%edx)
  802a3c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a3f:	8a 00                	mov    (%eax),%al
  802a41:	0f b6 c0             	movzbl %al,%eax
  802a44:	c1 e0 04             	shl    $0x4,%eax
  802a47:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802a4d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a50:	89 02                	mov    %eax,(%edx)
  802a52:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a55:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802a5c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a5f:	8a 00                	mov    (%eax),%al
  802a61:	0f b6 c0             	movzbl %al,%eax
  802a64:	89 c2                	mov    %eax,%edx
  802a66:	c1 e2 04             	shl    $0x4,%edx
  802a69:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802a6f:	8b 12                	mov    (%edx),%edx
  802a71:	42                   	inc    %edx
  802a72:	c1 e0 04             	shl    $0x4,%eax
  802a75:	05 6c 40 80 00       	add    $0x80406c,%eax
  802a7a:	89 10                	mov    %edx,(%eax)
}
  802a7c:	90                   	nop
  802a7d:	c9                   	leave  
  802a7e:	c3                   	ret    

00802a7f <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  802a7f:	55                   	push   %ebp
  802a80:	89 e5                	mov    %esp,%ebp
  802a82:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  802a85:	83 ec 04             	sub    $0x4,%esp
  802a88:	68 f8 35 80 00       	push   $0x8035f8
  802a8d:	68 9c 00 00 00       	push   $0x9c
  802a92:	68 bf 35 80 00       	push   $0x8035bf
  802a97:	e8 42 00 00 00       	call   802ade <_panic>

00802a9c <cputchar>:
#include <inc/lib.h>


void
cputchar(int ch)
{
  802a9c:	55                   	push   %ebp
  802a9d:	89 e5                	mov    %esp,%ebp
  802a9f:	83 ec 18             	sub    $0x18,%esp
	char c = ch;
  802aa2:	8b 45 08             	mov    0x8(%ebp),%eax
  802aa5:	88 45 f7             	mov    %al,-0x9(%ebp)

	// Unlike standard Unix's putchar,
	// the cputchar function _always_ outputs to the system console.
	//sys_cputs(&c, 1);

	sys_cputc(c);
  802aa8:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  802aac:	83 ec 0c             	sub    $0xc,%esp
  802aaf:	50                   	push   %eax
  802ab0:	e8 7f f4 ff ff       	call   801f34 <sys_cputc>
  802ab5:	83 c4 10             	add    $0x10,%esp
}
  802ab8:	90                   	nop
  802ab9:	c9                   	leave  
  802aba:	c3                   	ret    

00802abb <getchar>:


int
getchar(void)
{
  802abb:	55                   	push   %ebp
  802abc:	89 e5                	mov    %esp,%ebp
  802abe:	83 ec 18             	sub    $0x18,%esp
	int c;
	while ((c = sys_cgetc()) == 0);
  802ac1:	e8 0d f3 ff ff       	call   801dd3 <sys_cgetc>
  802ac6:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802ac9:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802acd:	74 f2                	je     802ac1 <getchar+0x6>
	return c;
  802acf:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  802ad2:	c9                   	leave  
  802ad3:	c3                   	ret    

00802ad4 <iscons>:

int iscons(int fdnum)
{
  802ad4:	55                   	push   %ebp
  802ad5:	89 e5                	mov    %esp,%ebp
	// used by readline
	return 1;
  802ad7:	b8 01 00 00 00       	mov    $0x1,%eax
}
  802adc:	5d                   	pop    %ebp
  802add:	c3                   	ret    

00802ade <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  802ade:	55                   	push   %ebp
  802adf:	89 e5                	mov    %esp,%ebp
  802ae1:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  802ae4:	8d 45 10             	lea    0x10(%ebp),%eax
  802ae7:	83 c0 04             	add    $0x4,%eax
  802aea:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  802aed:	a1 b4 41 a0 00       	mov    0xa041b4,%eax
  802af2:	85 c0                	test   %eax,%eax
  802af4:	74 16                	je     802b0c <_panic+0x2e>
		cprintf("%s: ", argv0);
  802af6:	a1 b4 41 a0 00       	mov    0xa041b4,%eax
  802afb:	83 ec 08             	sub    $0x8,%esp
  802afe:	50                   	push   %eax
  802aff:	68 1c 36 80 00       	push   $0x80361c
  802b04:	e8 ae d9 ff ff       	call   8004b7 <cprintf>
  802b09:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  802b0c:	a1 04 40 80 00       	mov    0x804004,%eax
  802b11:	83 ec 0c             	sub    $0xc,%esp
  802b14:	ff 75 0c             	pushl  0xc(%ebp)
  802b17:	ff 75 08             	pushl  0x8(%ebp)
  802b1a:	50                   	push   %eax
  802b1b:	68 24 36 80 00       	push   $0x803624
  802b20:	6a 74                	push   $0x74
  802b22:	e8 bd d9 ff ff       	call   8004e4 <cprintf_colored>
  802b27:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  802b2a:	8b 45 10             	mov    0x10(%ebp),%eax
  802b2d:	83 ec 08             	sub    $0x8,%esp
  802b30:	ff 75 f4             	pushl  -0xc(%ebp)
  802b33:	50                   	push   %eax
  802b34:	e8 0f d9 ff ff       	call   800448 <vcprintf>
  802b39:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  802b3c:	83 ec 08             	sub    $0x8,%esp
  802b3f:	6a 00                	push   $0x0
  802b41:	68 4c 36 80 00       	push   $0x80364c
  802b46:	e8 fd d8 ff ff       	call   800448 <vcprintf>
  802b4b:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  802b4e:	e8 76 d8 ff ff       	call   8003c9 <exit>

	// should not return here
	while (1) ;
  802b53:	eb fe                	jmp    802b53 <_panic+0x75>

00802b55 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  802b55:	55                   	push   %ebp
  802b56:	89 e5                	mov    %esp,%ebp
  802b58:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  802b5b:	a1 20 40 80 00       	mov    0x804020,%eax
  802b60:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  802b66:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b69:	39 c2                	cmp    %eax,%edx
  802b6b:	74 14                	je     802b81 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  802b6d:	83 ec 04             	sub    $0x4,%esp
  802b70:	68 50 36 80 00       	push   $0x803650
  802b75:	6a 26                	push   $0x26
  802b77:	68 9c 36 80 00       	push   $0x80369c
  802b7c:	e8 5d ff ff ff       	call   802ade <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  802b81:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  802b88:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  802b8f:	e9 c5 00 00 00       	jmp    802c59 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  802b94:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b97:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802b9e:	8b 45 08             	mov    0x8(%ebp),%eax
  802ba1:	01 d0                	add    %edx,%eax
  802ba3:	8b 00                	mov    (%eax),%eax
  802ba5:	85 c0                	test   %eax,%eax
  802ba7:	75 08                	jne    802bb1 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  802ba9:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  802bac:	e9 a5 00 00 00       	jmp    802c56 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  802bb1:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802bb8:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  802bbf:	eb 69                	jmp    802c2a <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  802bc1:	a1 20 40 80 00       	mov    0x804020,%eax
  802bc6:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  802bcc:	8b 55 e8             	mov    -0x18(%ebp),%edx
  802bcf:	89 d0                	mov    %edx,%eax
  802bd1:	01 c0                	add    %eax,%eax
  802bd3:	01 d0                	add    %edx,%eax
  802bd5:	c1 e0 03             	shl    $0x3,%eax
  802bd8:	01 c8                	add    %ecx,%eax
  802bda:	8a 40 04             	mov    0x4(%eax),%al
  802bdd:	84 c0                	test   %al,%al
  802bdf:	75 46                	jne    802c27 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  802be1:	a1 20 40 80 00       	mov    0x804020,%eax
  802be6:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  802bec:	8b 55 e8             	mov    -0x18(%ebp),%edx
  802bef:	89 d0                	mov    %edx,%eax
  802bf1:	01 c0                	add    %eax,%eax
  802bf3:	01 d0                	add    %edx,%eax
  802bf5:	c1 e0 03             	shl    $0x3,%eax
  802bf8:	01 c8                	add    %ecx,%eax
  802bfa:	8b 00                	mov    (%eax),%eax
  802bfc:	89 45 dc             	mov    %eax,-0x24(%ebp)
  802bff:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802c02:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  802c07:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  802c09:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802c0c:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  802c13:	8b 45 08             	mov    0x8(%ebp),%eax
  802c16:	01 c8                	add    %ecx,%eax
  802c18:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  802c1a:	39 c2                	cmp    %eax,%edx
  802c1c:	75 09                	jne    802c27 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  802c1e:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  802c25:	eb 15                	jmp    802c3c <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802c27:	ff 45 e8             	incl   -0x18(%ebp)
  802c2a:	a1 20 40 80 00       	mov    0x804020,%eax
  802c2f:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  802c35:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802c38:	39 c2                	cmp    %eax,%edx
  802c3a:	77 85                	ja     802bc1 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  802c3c:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  802c40:	75 14                	jne    802c56 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  802c42:	83 ec 04             	sub    $0x4,%esp
  802c45:	68 a8 36 80 00       	push   $0x8036a8
  802c4a:	6a 3a                	push   $0x3a
  802c4c:	68 9c 36 80 00       	push   $0x80369c
  802c51:	e8 88 fe ff ff       	call   802ade <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  802c56:	ff 45 f0             	incl   -0x10(%ebp)
  802c59:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802c5c:	3b 45 0c             	cmp    0xc(%ebp),%eax
  802c5f:	0f 8c 2f ff ff ff    	jl     802b94 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  802c65:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802c6c:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  802c73:	eb 26                	jmp    802c9b <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  802c75:	a1 20 40 80 00       	mov    0x804020,%eax
  802c7a:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  802c80:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802c83:	89 d0                	mov    %edx,%eax
  802c85:	01 c0                	add    %eax,%eax
  802c87:	01 d0                	add    %edx,%eax
  802c89:	c1 e0 03             	shl    $0x3,%eax
  802c8c:	01 c8                	add    %ecx,%eax
  802c8e:	8a 40 04             	mov    0x4(%eax),%al
  802c91:	3c 01                	cmp    $0x1,%al
  802c93:	75 03                	jne    802c98 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  802c95:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802c98:	ff 45 e0             	incl   -0x20(%ebp)
  802c9b:	a1 20 40 80 00       	mov    0x804020,%eax
  802ca0:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  802ca6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802ca9:	39 c2                	cmp    %eax,%edx
  802cab:	77 c8                	ja     802c75 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  802cad:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802cb0:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  802cb3:	74 14                	je     802cc9 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  802cb5:	83 ec 04             	sub    $0x4,%esp
  802cb8:	68 fc 36 80 00       	push   $0x8036fc
  802cbd:	6a 44                	push   $0x44
  802cbf:	68 9c 36 80 00       	push   $0x80369c
  802cc4:	e8 15 fe ff ff       	call   802ade <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  802cc9:	90                   	nop
  802cca:	c9                   	leave  
  802ccb:	c3                   	ret    

00802ccc <__udivdi3>:
  802ccc:	55                   	push   %ebp
  802ccd:	57                   	push   %edi
  802cce:	56                   	push   %esi
  802ccf:	53                   	push   %ebx
  802cd0:	83 ec 1c             	sub    $0x1c,%esp
  802cd3:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  802cd7:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  802cdb:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802cdf:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  802ce3:	89 ca                	mov    %ecx,%edx
  802ce5:	89 f8                	mov    %edi,%eax
  802ce7:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  802ceb:	85 f6                	test   %esi,%esi
  802ced:	75 2d                	jne    802d1c <__udivdi3+0x50>
  802cef:	39 cf                	cmp    %ecx,%edi
  802cf1:	77 65                	ja     802d58 <__udivdi3+0x8c>
  802cf3:	89 fd                	mov    %edi,%ebp
  802cf5:	85 ff                	test   %edi,%edi
  802cf7:	75 0b                	jne    802d04 <__udivdi3+0x38>
  802cf9:	b8 01 00 00 00       	mov    $0x1,%eax
  802cfe:	31 d2                	xor    %edx,%edx
  802d00:	f7 f7                	div    %edi
  802d02:	89 c5                	mov    %eax,%ebp
  802d04:	31 d2                	xor    %edx,%edx
  802d06:	89 c8                	mov    %ecx,%eax
  802d08:	f7 f5                	div    %ebp
  802d0a:	89 c1                	mov    %eax,%ecx
  802d0c:	89 d8                	mov    %ebx,%eax
  802d0e:	f7 f5                	div    %ebp
  802d10:	89 cf                	mov    %ecx,%edi
  802d12:	89 fa                	mov    %edi,%edx
  802d14:	83 c4 1c             	add    $0x1c,%esp
  802d17:	5b                   	pop    %ebx
  802d18:	5e                   	pop    %esi
  802d19:	5f                   	pop    %edi
  802d1a:	5d                   	pop    %ebp
  802d1b:	c3                   	ret    
  802d1c:	39 ce                	cmp    %ecx,%esi
  802d1e:	77 28                	ja     802d48 <__udivdi3+0x7c>
  802d20:	0f bd fe             	bsr    %esi,%edi
  802d23:	83 f7 1f             	xor    $0x1f,%edi
  802d26:	75 40                	jne    802d68 <__udivdi3+0x9c>
  802d28:	39 ce                	cmp    %ecx,%esi
  802d2a:	72 0a                	jb     802d36 <__udivdi3+0x6a>
  802d2c:	3b 44 24 08          	cmp    0x8(%esp),%eax
  802d30:	0f 87 9e 00 00 00    	ja     802dd4 <__udivdi3+0x108>
  802d36:	b8 01 00 00 00       	mov    $0x1,%eax
  802d3b:	89 fa                	mov    %edi,%edx
  802d3d:	83 c4 1c             	add    $0x1c,%esp
  802d40:	5b                   	pop    %ebx
  802d41:	5e                   	pop    %esi
  802d42:	5f                   	pop    %edi
  802d43:	5d                   	pop    %ebp
  802d44:	c3                   	ret    
  802d45:	8d 76 00             	lea    0x0(%esi),%esi
  802d48:	31 ff                	xor    %edi,%edi
  802d4a:	31 c0                	xor    %eax,%eax
  802d4c:	89 fa                	mov    %edi,%edx
  802d4e:	83 c4 1c             	add    $0x1c,%esp
  802d51:	5b                   	pop    %ebx
  802d52:	5e                   	pop    %esi
  802d53:	5f                   	pop    %edi
  802d54:	5d                   	pop    %ebp
  802d55:	c3                   	ret    
  802d56:	66 90                	xchg   %ax,%ax
  802d58:	89 d8                	mov    %ebx,%eax
  802d5a:	f7 f7                	div    %edi
  802d5c:	31 ff                	xor    %edi,%edi
  802d5e:	89 fa                	mov    %edi,%edx
  802d60:	83 c4 1c             	add    $0x1c,%esp
  802d63:	5b                   	pop    %ebx
  802d64:	5e                   	pop    %esi
  802d65:	5f                   	pop    %edi
  802d66:	5d                   	pop    %ebp
  802d67:	c3                   	ret    
  802d68:	bd 20 00 00 00       	mov    $0x20,%ebp
  802d6d:	89 eb                	mov    %ebp,%ebx
  802d6f:	29 fb                	sub    %edi,%ebx
  802d71:	89 f9                	mov    %edi,%ecx
  802d73:	d3 e6                	shl    %cl,%esi
  802d75:	89 c5                	mov    %eax,%ebp
  802d77:	88 d9                	mov    %bl,%cl
  802d79:	d3 ed                	shr    %cl,%ebp
  802d7b:	89 e9                	mov    %ebp,%ecx
  802d7d:	09 f1                	or     %esi,%ecx
  802d7f:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  802d83:	89 f9                	mov    %edi,%ecx
  802d85:	d3 e0                	shl    %cl,%eax
  802d87:	89 c5                	mov    %eax,%ebp
  802d89:	89 d6                	mov    %edx,%esi
  802d8b:	88 d9                	mov    %bl,%cl
  802d8d:	d3 ee                	shr    %cl,%esi
  802d8f:	89 f9                	mov    %edi,%ecx
  802d91:	d3 e2                	shl    %cl,%edx
  802d93:	8b 44 24 08          	mov    0x8(%esp),%eax
  802d97:	88 d9                	mov    %bl,%cl
  802d99:	d3 e8                	shr    %cl,%eax
  802d9b:	09 c2                	or     %eax,%edx
  802d9d:	89 d0                	mov    %edx,%eax
  802d9f:	89 f2                	mov    %esi,%edx
  802da1:	f7 74 24 0c          	divl   0xc(%esp)
  802da5:	89 d6                	mov    %edx,%esi
  802da7:	89 c3                	mov    %eax,%ebx
  802da9:	f7 e5                	mul    %ebp
  802dab:	39 d6                	cmp    %edx,%esi
  802dad:	72 19                	jb     802dc8 <__udivdi3+0xfc>
  802daf:	74 0b                	je     802dbc <__udivdi3+0xf0>
  802db1:	89 d8                	mov    %ebx,%eax
  802db3:	31 ff                	xor    %edi,%edi
  802db5:	e9 58 ff ff ff       	jmp    802d12 <__udivdi3+0x46>
  802dba:	66 90                	xchg   %ax,%ax
  802dbc:	8b 54 24 08          	mov    0x8(%esp),%edx
  802dc0:	89 f9                	mov    %edi,%ecx
  802dc2:	d3 e2                	shl    %cl,%edx
  802dc4:	39 c2                	cmp    %eax,%edx
  802dc6:	73 e9                	jae    802db1 <__udivdi3+0xe5>
  802dc8:	8d 43 ff             	lea    -0x1(%ebx),%eax
  802dcb:	31 ff                	xor    %edi,%edi
  802dcd:	e9 40 ff ff ff       	jmp    802d12 <__udivdi3+0x46>
  802dd2:	66 90                	xchg   %ax,%ax
  802dd4:	31 c0                	xor    %eax,%eax
  802dd6:	e9 37 ff ff ff       	jmp    802d12 <__udivdi3+0x46>
  802ddb:	90                   	nop

00802ddc <__umoddi3>:
  802ddc:	55                   	push   %ebp
  802ddd:	57                   	push   %edi
  802dde:	56                   	push   %esi
  802ddf:	53                   	push   %ebx
  802de0:	83 ec 1c             	sub    $0x1c,%esp
  802de3:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  802de7:	8b 74 24 34          	mov    0x34(%esp),%esi
  802deb:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802def:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  802df3:	89 44 24 0c          	mov    %eax,0xc(%esp)
  802df7:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  802dfb:	89 f3                	mov    %esi,%ebx
  802dfd:	89 fa                	mov    %edi,%edx
  802dff:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802e03:	89 34 24             	mov    %esi,(%esp)
  802e06:	85 c0                	test   %eax,%eax
  802e08:	75 1a                	jne    802e24 <__umoddi3+0x48>
  802e0a:	39 f7                	cmp    %esi,%edi
  802e0c:	0f 86 a2 00 00 00    	jbe    802eb4 <__umoddi3+0xd8>
  802e12:	89 c8                	mov    %ecx,%eax
  802e14:	89 f2                	mov    %esi,%edx
  802e16:	f7 f7                	div    %edi
  802e18:	89 d0                	mov    %edx,%eax
  802e1a:	31 d2                	xor    %edx,%edx
  802e1c:	83 c4 1c             	add    $0x1c,%esp
  802e1f:	5b                   	pop    %ebx
  802e20:	5e                   	pop    %esi
  802e21:	5f                   	pop    %edi
  802e22:	5d                   	pop    %ebp
  802e23:	c3                   	ret    
  802e24:	39 f0                	cmp    %esi,%eax
  802e26:	0f 87 ac 00 00 00    	ja     802ed8 <__umoddi3+0xfc>
  802e2c:	0f bd e8             	bsr    %eax,%ebp
  802e2f:	83 f5 1f             	xor    $0x1f,%ebp
  802e32:	0f 84 ac 00 00 00    	je     802ee4 <__umoddi3+0x108>
  802e38:	bf 20 00 00 00       	mov    $0x20,%edi
  802e3d:	29 ef                	sub    %ebp,%edi
  802e3f:	89 fe                	mov    %edi,%esi
  802e41:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  802e45:	89 e9                	mov    %ebp,%ecx
  802e47:	d3 e0                	shl    %cl,%eax
  802e49:	89 d7                	mov    %edx,%edi
  802e4b:	89 f1                	mov    %esi,%ecx
  802e4d:	d3 ef                	shr    %cl,%edi
  802e4f:	09 c7                	or     %eax,%edi
  802e51:	89 e9                	mov    %ebp,%ecx
  802e53:	d3 e2                	shl    %cl,%edx
  802e55:	89 14 24             	mov    %edx,(%esp)
  802e58:	89 d8                	mov    %ebx,%eax
  802e5a:	d3 e0                	shl    %cl,%eax
  802e5c:	89 c2                	mov    %eax,%edx
  802e5e:	8b 44 24 08          	mov    0x8(%esp),%eax
  802e62:	d3 e0                	shl    %cl,%eax
  802e64:	89 44 24 04          	mov    %eax,0x4(%esp)
  802e68:	8b 44 24 08          	mov    0x8(%esp),%eax
  802e6c:	89 f1                	mov    %esi,%ecx
  802e6e:	d3 e8                	shr    %cl,%eax
  802e70:	09 d0                	or     %edx,%eax
  802e72:	d3 eb                	shr    %cl,%ebx
  802e74:	89 da                	mov    %ebx,%edx
  802e76:	f7 f7                	div    %edi
  802e78:	89 d3                	mov    %edx,%ebx
  802e7a:	f7 24 24             	mull   (%esp)
  802e7d:	89 c6                	mov    %eax,%esi
  802e7f:	89 d1                	mov    %edx,%ecx
  802e81:	39 d3                	cmp    %edx,%ebx
  802e83:	0f 82 87 00 00 00    	jb     802f10 <__umoddi3+0x134>
  802e89:	0f 84 91 00 00 00    	je     802f20 <__umoddi3+0x144>
  802e8f:	8b 54 24 04          	mov    0x4(%esp),%edx
  802e93:	29 f2                	sub    %esi,%edx
  802e95:	19 cb                	sbb    %ecx,%ebx
  802e97:	89 d8                	mov    %ebx,%eax
  802e99:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  802e9d:	d3 e0                	shl    %cl,%eax
  802e9f:	89 e9                	mov    %ebp,%ecx
  802ea1:	d3 ea                	shr    %cl,%edx
  802ea3:	09 d0                	or     %edx,%eax
  802ea5:	89 e9                	mov    %ebp,%ecx
  802ea7:	d3 eb                	shr    %cl,%ebx
  802ea9:	89 da                	mov    %ebx,%edx
  802eab:	83 c4 1c             	add    $0x1c,%esp
  802eae:	5b                   	pop    %ebx
  802eaf:	5e                   	pop    %esi
  802eb0:	5f                   	pop    %edi
  802eb1:	5d                   	pop    %ebp
  802eb2:	c3                   	ret    
  802eb3:	90                   	nop
  802eb4:	89 fd                	mov    %edi,%ebp
  802eb6:	85 ff                	test   %edi,%edi
  802eb8:	75 0b                	jne    802ec5 <__umoddi3+0xe9>
  802eba:	b8 01 00 00 00       	mov    $0x1,%eax
  802ebf:	31 d2                	xor    %edx,%edx
  802ec1:	f7 f7                	div    %edi
  802ec3:	89 c5                	mov    %eax,%ebp
  802ec5:	89 f0                	mov    %esi,%eax
  802ec7:	31 d2                	xor    %edx,%edx
  802ec9:	f7 f5                	div    %ebp
  802ecb:	89 c8                	mov    %ecx,%eax
  802ecd:	f7 f5                	div    %ebp
  802ecf:	89 d0                	mov    %edx,%eax
  802ed1:	e9 44 ff ff ff       	jmp    802e1a <__umoddi3+0x3e>
  802ed6:	66 90                	xchg   %ax,%ax
  802ed8:	89 c8                	mov    %ecx,%eax
  802eda:	89 f2                	mov    %esi,%edx
  802edc:	83 c4 1c             	add    $0x1c,%esp
  802edf:	5b                   	pop    %ebx
  802ee0:	5e                   	pop    %esi
  802ee1:	5f                   	pop    %edi
  802ee2:	5d                   	pop    %ebp
  802ee3:	c3                   	ret    
  802ee4:	3b 04 24             	cmp    (%esp),%eax
  802ee7:	72 06                	jb     802eef <__umoddi3+0x113>
  802ee9:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  802eed:	77 0f                	ja     802efe <__umoddi3+0x122>
  802eef:	89 f2                	mov    %esi,%edx
  802ef1:	29 f9                	sub    %edi,%ecx
  802ef3:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  802ef7:	89 14 24             	mov    %edx,(%esp)
  802efa:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802efe:	8b 44 24 04          	mov    0x4(%esp),%eax
  802f02:	8b 14 24             	mov    (%esp),%edx
  802f05:	83 c4 1c             	add    $0x1c,%esp
  802f08:	5b                   	pop    %ebx
  802f09:	5e                   	pop    %esi
  802f0a:	5f                   	pop    %edi
  802f0b:	5d                   	pop    %ebp
  802f0c:	c3                   	ret    
  802f0d:	8d 76 00             	lea    0x0(%esi),%esi
  802f10:	2b 04 24             	sub    (%esp),%eax
  802f13:	19 fa                	sbb    %edi,%edx
  802f15:	89 d1                	mov    %edx,%ecx
  802f17:	89 c6                	mov    %eax,%esi
  802f19:	e9 71 ff ff ff       	jmp    802e8f <__umoddi3+0xb3>
  802f1e:	66 90                	xchg   %ax,%ax
  802f20:	39 44 24 04          	cmp    %eax,0x4(%esp)
  802f24:	72 ea                	jb     802f10 <__umoddi3+0x134>
  802f26:	89 d9                	mov    %ebx,%ecx
  802f28:	e9 62 ff ff ff       	jmp    802e8f <__umoddi3+0xb3>
