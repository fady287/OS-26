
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
  800057:	e8 34 0c 00 00       	call   800c90 <atomic_readline>
  80005c:	83 c4 10             	add    $0x10,%esp
	index = strtol(buff1, NULL, 10);
  80005f:	83 ec 04             	sub    $0x4,%esp
  800062:	6a 0a                	push   $0xa
  800064:	6a 00                	push   $0x0
  800066:	8d 85 e8 fe ff ff    	lea    -0x118(%ebp),%eax
  80006c:	50                   	push   %eax
  80006d:	e8 36 11 00 00       	call   8011a8 <strtol>
  800072:	83 c4 10             	add    $0x10,%esp
  800075:	89 45 f4             	mov    %eax,-0xc(%ebp)

	int64 *memo = malloc((index+1) * sizeof(int64));
  800078:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80007b:	40                   	inc    %eax
  80007c:	c1 e0 03             	shl    $0x3,%eax
  80007f:	83 ec 0c             	sub    $0xc,%esp
  800082:	50                   	push   %eax
  800083:	e8 2a 17 00 00       	call   8017b2 <malloc>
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
  8000ab:	e8 48 19 00 00       	call   8019f8 <free>
  8000b0:	83 c4 10             	add    $0x10,%esp

	atomic_cprintf("Fibonacci #%d = %lld\n",index, res);
  8000b3:	ff 75 ec             	pushl  -0x14(%ebp)
  8000b6:	ff 75 e8             	pushl  -0x18(%ebp)
  8000b9:	ff 75 f4             	pushl  -0xc(%ebp)
  8000bc:	68 5e 2f 80 00       	push   $0x802f5e
  8000c1:	e8 64 04 00 00       	call   80052a <atomic_cprintf>
  8000c6:	83 c4 10             	add    $0x10,%esp
	//To indicate that it's completed successfully
		inctst();
  8000c9:	e8 9f 20 00 00       	call   80216d <inctst>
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
  800183:	e8 dd 1e 00 00       	call   802065 <sys_getenvindex>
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
  8001e8:	0f 84 b8 01 00 00    	je     8003a6 <libmain+0x22f>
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
  80022c:	e8 34 20 00 00       	call   802265 <sys_utilities>
  800231:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800234:	e8 b4 1b 00 00       	call   801ded <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800239:	83 ec 0c             	sub    $0xc,%esp
  80023c:	68 8c 2f 80 00       	push   $0x802f8c
  800241:	e8 72 02 00 00       	call   8004b8 <cprintf>
  800246:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800249:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80024c:	85 c0                	test   %eax,%eax
  80024e:	74 58                	je     8002a8 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800250:	e8 2e 20 00 00       	call   802283 <sys_get_optimal_num_faults>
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
  80028b:	e8 d5 1f 00 00       	call   802265 <sys_utilities>
  800290:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800293:	83 ec 08             	sub    $0x8,%esp
  800296:	ff 75 dc             	pushl  -0x24(%ebp)
  800299:	68 b4 2f 80 00       	push   $0x802fb4
  80029e:	e8 15 02 00 00       	call   8004b8 <cprintf>
  8002a3:	83 c4 10             	add    $0x10,%esp
  8002a6:	eb 59                	jmp    800301 <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8002a8:	a1 20 40 80 00       	mov    0x804020,%eax
  8002ad:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  8002b3:	a1 20 40 80 00       	mov    0x804020,%eax
  8002b8:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8002be:	83 ec 04             	sub    $0x4,%esp
  8002c1:	52                   	push   %edx
  8002c2:	50                   	push   %eax
  8002c3:	68 d8 2f 80 00       	push   $0x802fd8
  8002c8:	e8 eb 01 00 00       	call   8004b8 <cprintf>
  8002cd:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8002d0:	a1 20 40 80 00       	mov    0x804020,%eax
  8002d5:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  8002db:	a1 20 40 80 00       	mov    0x804020,%eax
  8002e0:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  8002e6:	a1 20 40 80 00       	mov    0x804020,%eax
  8002eb:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  8002f1:	51                   	push   %ecx
  8002f2:	52                   	push   %edx
  8002f3:	50                   	push   %eax
  8002f4:	68 00 30 80 00       	push   $0x803000
  8002f9:	e8 ba 01 00 00       	call   8004b8 <cprintf>
  8002fe:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  800301:	a1 20 40 80 00       	mov    0x804020,%eax
  800306:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  80030c:	83 ec 08             	sub    $0x8,%esp
  80030f:	50                   	push   %eax
  800310:	68 58 30 80 00       	push   $0x803058
  800315:	e8 9e 01 00 00       	call   8004b8 <cprintf>
  80031a:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  80031d:	83 ec 0c             	sub    $0xc,%esp
  800320:	68 6c 30 80 00       	push   $0x80306c
  800325:	e8 8e 01 00 00       	call   8004b8 <cprintf>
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
  80034f:	68 83 30 80 00       	push   $0x803083
  800354:	e8 5f 01 00 00       	call   8004b8 <cprintf>
  800359:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  80035c:	ff 45 e4             	incl   -0x1c(%ebp)
  80035f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800363:	7e d1                	jle    800336 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800365:	83 ec 0c             	sub    $0xc,%esp
  800368:	68 92 30 80 00       	push   $0x803092
  80036d:	e8 46 01 00 00       	call   8004b8 <cprintf>
  800372:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  800375:	a1 20 40 80 00       	mov    0x804020,%eax
  80037a:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  800380:	83 ec 08             	sub    $0x8,%esp
  800383:	50                   	push   %eax
  800384:	68 96 30 80 00       	push   $0x803096
  800389:	e8 2a 01 00 00       	call   8004b8 <cprintf>
  80038e:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800391:	83 ec 0c             	sub    $0xc,%esp
  800394:	68 8c 2f 80 00       	push   $0x802f8c
  800399:	e8 1a 01 00 00       	call   8004b8 <cprintf>
  80039e:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8003a1:	e8 61 1a 00 00       	call   801e07 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8003a6:	e8 1f 00 00 00       	call   8003ca <exit>
}
  8003ab:	90                   	nop
  8003ac:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8003af:	5b                   	pop    %ebx
  8003b0:	5e                   	pop    %esi
  8003b1:	5f                   	pop    %edi
  8003b2:	5d                   	pop    %ebp
  8003b3:	c3                   	ret    

008003b4 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8003b4:	55                   	push   %ebp
  8003b5:	89 e5                	mov    %esp,%ebp
  8003b7:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  8003ba:	83 ec 0c             	sub    $0xc,%esp
  8003bd:	6a 00                	push   $0x0
  8003bf:	e8 6d 1c 00 00       	call   802031 <sys_destroy_env>
  8003c4:	83 c4 10             	add    $0x10,%esp
}
  8003c7:	90                   	nop
  8003c8:	c9                   	leave  
  8003c9:	c3                   	ret    

008003ca <exit>:

void
exit(void)
{
  8003ca:	55                   	push   %ebp
  8003cb:	89 e5                	mov    %esp,%ebp
  8003cd:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8003d0:	e8 c2 1c 00 00       	call   802097 <sys_exit_env>
}
  8003d5:	90                   	nop
  8003d6:	c9                   	leave  
  8003d7:	c3                   	ret    

008003d8 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  8003d8:	55                   	push   %ebp
  8003d9:	89 e5                	mov    %esp,%ebp
  8003db:	53                   	push   %ebx
  8003dc:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  8003df:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003e2:	8b 00                	mov    (%eax),%eax
  8003e4:	8d 48 01             	lea    0x1(%eax),%ecx
  8003e7:	8b 55 0c             	mov    0xc(%ebp),%edx
  8003ea:	89 0a                	mov    %ecx,(%edx)
  8003ec:	8b 55 08             	mov    0x8(%ebp),%edx
  8003ef:	88 d1                	mov    %dl,%cl
  8003f1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8003f4:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  8003f8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003fb:	8b 00                	mov    (%eax),%eax
  8003fd:	3d ff 00 00 00       	cmp    $0xff,%eax
  800402:	75 30                	jne    800434 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800404:	8b 15 a8 41 a0 00    	mov    0xa041a8,%edx
  80040a:	a0 40 40 80 00       	mov    0x804040,%al
  80040f:	0f b6 c0             	movzbl %al,%eax
  800412:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800415:	8b 09                	mov    (%ecx),%ecx
  800417:	89 cb                	mov    %ecx,%ebx
  800419:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80041c:	83 c1 08             	add    $0x8,%ecx
  80041f:	52                   	push   %edx
  800420:	50                   	push   %eax
  800421:	53                   	push   %ebx
  800422:	51                   	push   %ecx
  800423:	e8 81 19 00 00       	call   801da9 <sys_cputs>
  800428:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  80042b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80042e:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800434:	8b 45 0c             	mov    0xc(%ebp),%eax
  800437:	8b 40 04             	mov    0x4(%eax),%eax
  80043a:	8d 50 01             	lea    0x1(%eax),%edx
  80043d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800440:	89 50 04             	mov    %edx,0x4(%eax)
}
  800443:	90                   	nop
  800444:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800447:	c9                   	leave  
  800448:	c3                   	ret    

00800449 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800449:	55                   	push   %ebp
  80044a:	89 e5                	mov    %esp,%ebp
  80044c:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800452:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800459:	00 00 00 
	b.cnt = 0;
  80045c:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800463:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800466:	ff 75 0c             	pushl  0xc(%ebp)
  800469:	ff 75 08             	pushl  0x8(%ebp)
  80046c:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800472:	50                   	push   %eax
  800473:	68 d8 03 80 00       	push   $0x8003d8
  800478:	e8 5a 02 00 00       	call   8006d7 <vprintfmt>
  80047d:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800480:	8b 15 a8 41 a0 00    	mov    0xa041a8,%edx
  800486:	a0 40 40 80 00       	mov    0x804040,%al
  80048b:	0f b6 c0             	movzbl %al,%eax
  80048e:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800494:	52                   	push   %edx
  800495:	50                   	push   %eax
  800496:	51                   	push   %ecx
  800497:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80049d:	83 c0 08             	add    $0x8,%eax
  8004a0:	50                   	push   %eax
  8004a1:	e8 03 19 00 00       	call   801da9 <sys_cputs>
  8004a6:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8004a9:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
	return b.cnt;
  8004b0:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  8004b6:	c9                   	leave  
  8004b7:	c3                   	ret    

008004b8 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  8004b8:	55                   	push   %ebp
  8004b9:	89 e5                	mov    %esp,%ebp
  8004bb:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8004be:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	va_start(ap, fmt);
  8004c5:	8d 45 0c             	lea    0xc(%ebp),%eax
  8004c8:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8004cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8004ce:	83 ec 08             	sub    $0x8,%esp
  8004d1:	ff 75 f4             	pushl  -0xc(%ebp)
  8004d4:	50                   	push   %eax
  8004d5:	e8 6f ff ff ff       	call   800449 <vcprintf>
  8004da:	83 c4 10             	add    $0x10,%esp
  8004dd:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  8004e0:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8004e3:	c9                   	leave  
  8004e4:	c3                   	ret    

008004e5 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  8004e5:	55                   	push   %ebp
  8004e6:	89 e5                	mov    %esp,%ebp
  8004e8:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8004eb:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	curTextClr = (textClr << 8) ; //set text color by the given value
  8004f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8004f5:	c1 e0 08             	shl    $0x8,%eax
  8004f8:	a3 a8 41 a0 00       	mov    %eax,0xa041a8
	va_start(ap, fmt);
  8004fd:	8d 45 0c             	lea    0xc(%ebp),%eax
  800500:	83 c0 04             	add    $0x4,%eax
  800503:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800506:	8b 45 0c             	mov    0xc(%ebp),%eax
  800509:	83 ec 08             	sub    $0x8,%esp
  80050c:	ff 75 f4             	pushl  -0xc(%ebp)
  80050f:	50                   	push   %eax
  800510:	e8 34 ff ff ff       	call   800449 <vcprintf>
  800515:	83 c4 10             	add    $0x10,%esp
  800518:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  80051b:	c7 05 a8 41 a0 00 00 	movl   $0x700,0xa041a8
  800522:	07 00 00 

	return cnt;
  800525:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800528:	c9                   	leave  
  800529:	c3                   	ret    

0080052a <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  80052a:	55                   	push   %ebp
  80052b:	89 e5                	mov    %esp,%ebp
  80052d:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800530:	e8 b8 18 00 00       	call   801ded <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800535:	8d 45 0c             	lea    0xc(%ebp),%eax
  800538:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  80053b:	8b 45 08             	mov    0x8(%ebp),%eax
  80053e:	83 ec 08             	sub    $0x8,%esp
  800541:	ff 75 f4             	pushl  -0xc(%ebp)
  800544:	50                   	push   %eax
  800545:	e8 ff fe ff ff       	call   800449 <vcprintf>
  80054a:	83 c4 10             	add    $0x10,%esp
  80054d:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800550:	e8 b2 18 00 00       	call   801e07 <sys_unlock_cons>
	return cnt;
  800555:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800558:	c9                   	leave  
  800559:	c3                   	ret    

0080055a <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  80055a:	55                   	push   %ebp
  80055b:	89 e5                	mov    %esp,%ebp
  80055d:	53                   	push   %ebx
  80055e:	83 ec 14             	sub    $0x14,%esp
  800561:	8b 45 10             	mov    0x10(%ebp),%eax
  800564:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800567:	8b 45 14             	mov    0x14(%ebp),%eax
  80056a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  80056d:	8b 45 18             	mov    0x18(%ebp),%eax
  800570:	ba 00 00 00 00       	mov    $0x0,%edx
  800575:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800578:	77 55                	ja     8005cf <printnum+0x75>
  80057a:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80057d:	72 05                	jb     800584 <printnum+0x2a>
  80057f:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800582:	77 4b                	ja     8005cf <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800584:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800587:	8d 58 ff             	lea    -0x1(%eax),%ebx
  80058a:	8b 45 18             	mov    0x18(%ebp),%eax
  80058d:	ba 00 00 00 00       	mov    $0x0,%edx
  800592:	52                   	push   %edx
  800593:	50                   	push   %eax
  800594:	ff 75 f4             	pushl  -0xc(%ebp)
  800597:	ff 75 f0             	pushl  -0x10(%ebp)
  80059a:	e8 31 27 00 00       	call   802cd0 <__udivdi3>
  80059f:	83 c4 10             	add    $0x10,%esp
  8005a2:	83 ec 04             	sub    $0x4,%esp
  8005a5:	ff 75 20             	pushl  0x20(%ebp)
  8005a8:	53                   	push   %ebx
  8005a9:	ff 75 18             	pushl  0x18(%ebp)
  8005ac:	52                   	push   %edx
  8005ad:	50                   	push   %eax
  8005ae:	ff 75 0c             	pushl  0xc(%ebp)
  8005b1:	ff 75 08             	pushl  0x8(%ebp)
  8005b4:	e8 a1 ff ff ff       	call   80055a <printnum>
  8005b9:	83 c4 20             	add    $0x20,%esp
  8005bc:	eb 1a                	jmp    8005d8 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8005be:	83 ec 08             	sub    $0x8,%esp
  8005c1:	ff 75 0c             	pushl  0xc(%ebp)
  8005c4:	ff 75 20             	pushl  0x20(%ebp)
  8005c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8005ca:	ff d0                	call   *%eax
  8005cc:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  8005cf:	ff 4d 1c             	decl   0x1c(%ebp)
  8005d2:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  8005d6:	7f e6                	jg     8005be <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8005d8:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8005db:	bb 00 00 00 00       	mov    $0x0,%ebx
  8005e0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8005e3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8005e6:	53                   	push   %ebx
  8005e7:	51                   	push   %ecx
  8005e8:	52                   	push   %edx
  8005e9:	50                   	push   %eax
  8005ea:	e8 f1 27 00 00       	call   802de0 <__umoddi3>
  8005ef:	83 c4 10             	add    $0x10,%esp
  8005f2:	05 94 33 80 00       	add    $0x803394,%eax
  8005f7:	8a 00                	mov    (%eax),%al
  8005f9:	0f be c0             	movsbl %al,%eax
  8005fc:	83 ec 08             	sub    $0x8,%esp
  8005ff:	ff 75 0c             	pushl  0xc(%ebp)
  800602:	50                   	push   %eax
  800603:	8b 45 08             	mov    0x8(%ebp),%eax
  800606:	ff d0                	call   *%eax
  800608:	83 c4 10             	add    $0x10,%esp
}
  80060b:	90                   	nop
  80060c:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80060f:	c9                   	leave  
  800610:	c3                   	ret    

00800611 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800611:	55                   	push   %ebp
  800612:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800614:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800618:	7e 1c                	jle    800636 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  80061a:	8b 45 08             	mov    0x8(%ebp),%eax
  80061d:	8b 00                	mov    (%eax),%eax
  80061f:	8d 50 08             	lea    0x8(%eax),%edx
  800622:	8b 45 08             	mov    0x8(%ebp),%eax
  800625:	89 10                	mov    %edx,(%eax)
  800627:	8b 45 08             	mov    0x8(%ebp),%eax
  80062a:	8b 00                	mov    (%eax),%eax
  80062c:	83 e8 08             	sub    $0x8,%eax
  80062f:	8b 50 04             	mov    0x4(%eax),%edx
  800632:	8b 00                	mov    (%eax),%eax
  800634:	eb 40                	jmp    800676 <getuint+0x65>
	else if (lflag)
  800636:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80063a:	74 1e                	je     80065a <getuint+0x49>
		return va_arg(*ap, unsigned long);
  80063c:	8b 45 08             	mov    0x8(%ebp),%eax
  80063f:	8b 00                	mov    (%eax),%eax
  800641:	8d 50 04             	lea    0x4(%eax),%edx
  800644:	8b 45 08             	mov    0x8(%ebp),%eax
  800647:	89 10                	mov    %edx,(%eax)
  800649:	8b 45 08             	mov    0x8(%ebp),%eax
  80064c:	8b 00                	mov    (%eax),%eax
  80064e:	83 e8 04             	sub    $0x4,%eax
  800651:	8b 00                	mov    (%eax),%eax
  800653:	ba 00 00 00 00       	mov    $0x0,%edx
  800658:	eb 1c                	jmp    800676 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  80065a:	8b 45 08             	mov    0x8(%ebp),%eax
  80065d:	8b 00                	mov    (%eax),%eax
  80065f:	8d 50 04             	lea    0x4(%eax),%edx
  800662:	8b 45 08             	mov    0x8(%ebp),%eax
  800665:	89 10                	mov    %edx,(%eax)
  800667:	8b 45 08             	mov    0x8(%ebp),%eax
  80066a:	8b 00                	mov    (%eax),%eax
  80066c:	83 e8 04             	sub    $0x4,%eax
  80066f:	8b 00                	mov    (%eax),%eax
  800671:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800676:	5d                   	pop    %ebp
  800677:	c3                   	ret    

00800678 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800678:	55                   	push   %ebp
  800679:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80067b:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80067f:	7e 1c                	jle    80069d <getint+0x25>
		return va_arg(*ap, long long);
  800681:	8b 45 08             	mov    0x8(%ebp),%eax
  800684:	8b 00                	mov    (%eax),%eax
  800686:	8d 50 08             	lea    0x8(%eax),%edx
  800689:	8b 45 08             	mov    0x8(%ebp),%eax
  80068c:	89 10                	mov    %edx,(%eax)
  80068e:	8b 45 08             	mov    0x8(%ebp),%eax
  800691:	8b 00                	mov    (%eax),%eax
  800693:	83 e8 08             	sub    $0x8,%eax
  800696:	8b 50 04             	mov    0x4(%eax),%edx
  800699:	8b 00                	mov    (%eax),%eax
  80069b:	eb 38                	jmp    8006d5 <getint+0x5d>
	else if (lflag)
  80069d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8006a1:	74 1a                	je     8006bd <getint+0x45>
		return va_arg(*ap, long);
  8006a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8006a6:	8b 00                	mov    (%eax),%eax
  8006a8:	8d 50 04             	lea    0x4(%eax),%edx
  8006ab:	8b 45 08             	mov    0x8(%ebp),%eax
  8006ae:	89 10                	mov    %edx,(%eax)
  8006b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8006b3:	8b 00                	mov    (%eax),%eax
  8006b5:	83 e8 04             	sub    $0x4,%eax
  8006b8:	8b 00                	mov    (%eax),%eax
  8006ba:	99                   	cltd   
  8006bb:	eb 18                	jmp    8006d5 <getint+0x5d>
	else
		return va_arg(*ap, int);
  8006bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8006c0:	8b 00                	mov    (%eax),%eax
  8006c2:	8d 50 04             	lea    0x4(%eax),%edx
  8006c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8006c8:	89 10                	mov    %edx,(%eax)
  8006ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8006cd:	8b 00                	mov    (%eax),%eax
  8006cf:	83 e8 04             	sub    $0x4,%eax
  8006d2:	8b 00                	mov    (%eax),%eax
  8006d4:	99                   	cltd   
}
  8006d5:	5d                   	pop    %ebp
  8006d6:	c3                   	ret    

008006d7 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8006d7:	55                   	push   %ebp
  8006d8:	89 e5                	mov    %esp,%ebp
  8006da:	56                   	push   %esi
  8006db:	53                   	push   %ebx
  8006dc:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8006df:	eb 17                	jmp    8006f8 <vprintfmt+0x21>
			if (ch == '\0')
  8006e1:	85 db                	test   %ebx,%ebx
  8006e3:	0f 84 c1 03 00 00    	je     800aaa <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8006e9:	83 ec 08             	sub    $0x8,%esp
  8006ec:	ff 75 0c             	pushl  0xc(%ebp)
  8006ef:	53                   	push   %ebx
  8006f0:	8b 45 08             	mov    0x8(%ebp),%eax
  8006f3:	ff d0                	call   *%eax
  8006f5:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8006f8:	8b 45 10             	mov    0x10(%ebp),%eax
  8006fb:	8d 50 01             	lea    0x1(%eax),%edx
  8006fe:	89 55 10             	mov    %edx,0x10(%ebp)
  800701:	8a 00                	mov    (%eax),%al
  800703:	0f b6 d8             	movzbl %al,%ebx
  800706:	83 fb 25             	cmp    $0x25,%ebx
  800709:	75 d6                	jne    8006e1 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  80070b:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  80070f:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800716:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  80071d:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800724:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  80072b:	8b 45 10             	mov    0x10(%ebp),%eax
  80072e:	8d 50 01             	lea    0x1(%eax),%edx
  800731:	89 55 10             	mov    %edx,0x10(%ebp)
  800734:	8a 00                	mov    (%eax),%al
  800736:	0f b6 d8             	movzbl %al,%ebx
  800739:	8d 43 dd             	lea    -0x23(%ebx),%eax
  80073c:	83 f8 5b             	cmp    $0x5b,%eax
  80073f:	0f 87 3d 03 00 00    	ja     800a82 <vprintfmt+0x3ab>
  800745:	8b 04 85 b8 33 80 00 	mov    0x8033b8(,%eax,4),%eax
  80074c:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  80074e:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800752:	eb d7                	jmp    80072b <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800754:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800758:	eb d1                	jmp    80072b <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80075a:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800761:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800764:	89 d0                	mov    %edx,%eax
  800766:	c1 e0 02             	shl    $0x2,%eax
  800769:	01 d0                	add    %edx,%eax
  80076b:	01 c0                	add    %eax,%eax
  80076d:	01 d8                	add    %ebx,%eax
  80076f:	83 e8 30             	sub    $0x30,%eax
  800772:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800775:	8b 45 10             	mov    0x10(%ebp),%eax
  800778:	8a 00                	mov    (%eax),%al
  80077a:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  80077d:	83 fb 2f             	cmp    $0x2f,%ebx
  800780:	7e 3e                	jle    8007c0 <vprintfmt+0xe9>
  800782:	83 fb 39             	cmp    $0x39,%ebx
  800785:	7f 39                	jg     8007c0 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800787:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  80078a:	eb d5                	jmp    800761 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  80078c:	8b 45 14             	mov    0x14(%ebp),%eax
  80078f:	83 c0 04             	add    $0x4,%eax
  800792:	89 45 14             	mov    %eax,0x14(%ebp)
  800795:	8b 45 14             	mov    0x14(%ebp),%eax
  800798:	83 e8 04             	sub    $0x4,%eax
  80079b:	8b 00                	mov    (%eax),%eax
  80079d:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  8007a0:	eb 1f                	jmp    8007c1 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  8007a2:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8007a6:	79 83                	jns    80072b <vprintfmt+0x54>
				width = 0;
  8007a8:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  8007af:	e9 77 ff ff ff       	jmp    80072b <vprintfmt+0x54>

		case '#':
			altflag = 1;
  8007b4:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  8007bb:	e9 6b ff ff ff       	jmp    80072b <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  8007c0:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  8007c1:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8007c5:	0f 89 60 ff ff ff    	jns    80072b <vprintfmt+0x54>
				width = precision, precision = -1;
  8007cb:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8007ce:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8007d1:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  8007d8:	e9 4e ff ff ff       	jmp    80072b <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8007dd:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8007e0:	e9 46 ff ff ff       	jmp    80072b <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8007e5:	8b 45 14             	mov    0x14(%ebp),%eax
  8007e8:	83 c0 04             	add    $0x4,%eax
  8007eb:	89 45 14             	mov    %eax,0x14(%ebp)
  8007ee:	8b 45 14             	mov    0x14(%ebp),%eax
  8007f1:	83 e8 04             	sub    $0x4,%eax
  8007f4:	8b 00                	mov    (%eax),%eax
  8007f6:	83 ec 08             	sub    $0x8,%esp
  8007f9:	ff 75 0c             	pushl  0xc(%ebp)
  8007fc:	50                   	push   %eax
  8007fd:	8b 45 08             	mov    0x8(%ebp),%eax
  800800:	ff d0                	call   *%eax
  800802:	83 c4 10             	add    $0x10,%esp
			break;
  800805:	e9 9b 02 00 00       	jmp    800aa5 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  80080a:	8b 45 14             	mov    0x14(%ebp),%eax
  80080d:	83 c0 04             	add    $0x4,%eax
  800810:	89 45 14             	mov    %eax,0x14(%ebp)
  800813:	8b 45 14             	mov    0x14(%ebp),%eax
  800816:	83 e8 04             	sub    $0x4,%eax
  800819:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  80081b:	85 db                	test   %ebx,%ebx
  80081d:	79 02                	jns    800821 <vprintfmt+0x14a>
				err = -err;
  80081f:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800821:	83 fb 64             	cmp    $0x64,%ebx
  800824:	7f 0b                	jg     800831 <vprintfmt+0x15a>
  800826:	8b 34 9d 00 32 80 00 	mov    0x803200(,%ebx,4),%esi
  80082d:	85 f6                	test   %esi,%esi
  80082f:	75 19                	jne    80084a <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800831:	53                   	push   %ebx
  800832:	68 a5 33 80 00       	push   $0x8033a5
  800837:	ff 75 0c             	pushl  0xc(%ebp)
  80083a:	ff 75 08             	pushl  0x8(%ebp)
  80083d:	e8 70 02 00 00       	call   800ab2 <printfmt>
  800842:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800845:	e9 5b 02 00 00       	jmp    800aa5 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  80084a:	56                   	push   %esi
  80084b:	68 ae 33 80 00       	push   $0x8033ae
  800850:	ff 75 0c             	pushl  0xc(%ebp)
  800853:	ff 75 08             	pushl  0x8(%ebp)
  800856:	e8 57 02 00 00       	call   800ab2 <printfmt>
  80085b:	83 c4 10             	add    $0x10,%esp
			break;
  80085e:	e9 42 02 00 00       	jmp    800aa5 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800863:	8b 45 14             	mov    0x14(%ebp),%eax
  800866:	83 c0 04             	add    $0x4,%eax
  800869:	89 45 14             	mov    %eax,0x14(%ebp)
  80086c:	8b 45 14             	mov    0x14(%ebp),%eax
  80086f:	83 e8 04             	sub    $0x4,%eax
  800872:	8b 30                	mov    (%eax),%esi
  800874:	85 f6                	test   %esi,%esi
  800876:	75 05                	jne    80087d <vprintfmt+0x1a6>
				p = "(null)";
  800878:	be b1 33 80 00       	mov    $0x8033b1,%esi
			if (width > 0 && padc != '-')
  80087d:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800881:	7e 6d                	jle    8008f0 <vprintfmt+0x219>
  800883:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800887:	74 67                	je     8008f0 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800889:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80088c:	83 ec 08             	sub    $0x8,%esp
  80088f:	50                   	push   %eax
  800890:	56                   	push   %esi
  800891:	e8 26 05 00 00       	call   800dbc <strnlen>
  800896:	83 c4 10             	add    $0x10,%esp
  800899:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  80089c:	eb 16                	jmp    8008b4 <vprintfmt+0x1dd>
					putch(padc, putdat);
  80089e:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  8008a2:	83 ec 08             	sub    $0x8,%esp
  8008a5:	ff 75 0c             	pushl  0xc(%ebp)
  8008a8:	50                   	push   %eax
  8008a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8008ac:	ff d0                	call   *%eax
  8008ae:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  8008b1:	ff 4d e4             	decl   -0x1c(%ebp)
  8008b4:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8008b8:	7f e4                	jg     80089e <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8008ba:	eb 34                	jmp    8008f0 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  8008bc:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8008c0:	74 1c                	je     8008de <vprintfmt+0x207>
  8008c2:	83 fb 1f             	cmp    $0x1f,%ebx
  8008c5:	7e 05                	jle    8008cc <vprintfmt+0x1f5>
  8008c7:	83 fb 7e             	cmp    $0x7e,%ebx
  8008ca:	7e 12                	jle    8008de <vprintfmt+0x207>
					putch('?', putdat);
  8008cc:	83 ec 08             	sub    $0x8,%esp
  8008cf:	ff 75 0c             	pushl  0xc(%ebp)
  8008d2:	6a 3f                	push   $0x3f
  8008d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8008d7:	ff d0                	call   *%eax
  8008d9:	83 c4 10             	add    $0x10,%esp
  8008dc:	eb 0f                	jmp    8008ed <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8008de:	83 ec 08             	sub    $0x8,%esp
  8008e1:	ff 75 0c             	pushl  0xc(%ebp)
  8008e4:	53                   	push   %ebx
  8008e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8008e8:	ff d0                	call   *%eax
  8008ea:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8008ed:	ff 4d e4             	decl   -0x1c(%ebp)
  8008f0:	89 f0                	mov    %esi,%eax
  8008f2:	8d 70 01             	lea    0x1(%eax),%esi
  8008f5:	8a 00                	mov    (%eax),%al
  8008f7:	0f be d8             	movsbl %al,%ebx
  8008fa:	85 db                	test   %ebx,%ebx
  8008fc:	74 24                	je     800922 <vprintfmt+0x24b>
  8008fe:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800902:	78 b8                	js     8008bc <vprintfmt+0x1e5>
  800904:	ff 4d e0             	decl   -0x20(%ebp)
  800907:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80090b:	79 af                	jns    8008bc <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  80090d:	eb 13                	jmp    800922 <vprintfmt+0x24b>
				putch(' ', putdat);
  80090f:	83 ec 08             	sub    $0x8,%esp
  800912:	ff 75 0c             	pushl  0xc(%ebp)
  800915:	6a 20                	push   $0x20
  800917:	8b 45 08             	mov    0x8(%ebp),%eax
  80091a:	ff d0                	call   *%eax
  80091c:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  80091f:	ff 4d e4             	decl   -0x1c(%ebp)
  800922:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800926:	7f e7                	jg     80090f <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800928:	e9 78 01 00 00       	jmp    800aa5 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  80092d:	83 ec 08             	sub    $0x8,%esp
  800930:	ff 75 e8             	pushl  -0x18(%ebp)
  800933:	8d 45 14             	lea    0x14(%ebp),%eax
  800936:	50                   	push   %eax
  800937:	e8 3c fd ff ff       	call   800678 <getint>
  80093c:	83 c4 10             	add    $0x10,%esp
  80093f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800942:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800945:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800948:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80094b:	85 d2                	test   %edx,%edx
  80094d:	79 23                	jns    800972 <vprintfmt+0x29b>
				putch('-', putdat);
  80094f:	83 ec 08             	sub    $0x8,%esp
  800952:	ff 75 0c             	pushl  0xc(%ebp)
  800955:	6a 2d                	push   $0x2d
  800957:	8b 45 08             	mov    0x8(%ebp),%eax
  80095a:	ff d0                	call   *%eax
  80095c:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  80095f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800962:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800965:	f7 d8                	neg    %eax
  800967:	83 d2 00             	adc    $0x0,%edx
  80096a:	f7 da                	neg    %edx
  80096c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80096f:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800972:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800979:	e9 bc 00 00 00       	jmp    800a3a <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  80097e:	83 ec 08             	sub    $0x8,%esp
  800981:	ff 75 e8             	pushl  -0x18(%ebp)
  800984:	8d 45 14             	lea    0x14(%ebp),%eax
  800987:	50                   	push   %eax
  800988:	e8 84 fc ff ff       	call   800611 <getuint>
  80098d:	83 c4 10             	add    $0x10,%esp
  800990:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800993:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800996:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80099d:	e9 98 00 00 00       	jmp    800a3a <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  8009a2:	83 ec 08             	sub    $0x8,%esp
  8009a5:	ff 75 0c             	pushl  0xc(%ebp)
  8009a8:	6a 58                	push   $0x58
  8009aa:	8b 45 08             	mov    0x8(%ebp),%eax
  8009ad:	ff d0                	call   *%eax
  8009af:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8009b2:	83 ec 08             	sub    $0x8,%esp
  8009b5:	ff 75 0c             	pushl  0xc(%ebp)
  8009b8:	6a 58                	push   $0x58
  8009ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8009bd:	ff d0                	call   *%eax
  8009bf:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8009c2:	83 ec 08             	sub    $0x8,%esp
  8009c5:	ff 75 0c             	pushl  0xc(%ebp)
  8009c8:	6a 58                	push   $0x58
  8009ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8009cd:	ff d0                	call   *%eax
  8009cf:	83 c4 10             	add    $0x10,%esp
			break;
  8009d2:	e9 ce 00 00 00       	jmp    800aa5 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  8009d7:	83 ec 08             	sub    $0x8,%esp
  8009da:	ff 75 0c             	pushl  0xc(%ebp)
  8009dd:	6a 30                	push   $0x30
  8009df:	8b 45 08             	mov    0x8(%ebp),%eax
  8009e2:	ff d0                	call   *%eax
  8009e4:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  8009e7:	83 ec 08             	sub    $0x8,%esp
  8009ea:	ff 75 0c             	pushl  0xc(%ebp)
  8009ed:	6a 78                	push   $0x78
  8009ef:	8b 45 08             	mov    0x8(%ebp),%eax
  8009f2:	ff d0                	call   *%eax
  8009f4:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  8009f7:	8b 45 14             	mov    0x14(%ebp),%eax
  8009fa:	83 c0 04             	add    $0x4,%eax
  8009fd:	89 45 14             	mov    %eax,0x14(%ebp)
  800a00:	8b 45 14             	mov    0x14(%ebp),%eax
  800a03:	83 e8 04             	sub    $0x4,%eax
  800a06:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800a08:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a0b:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800a12:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800a19:	eb 1f                	jmp    800a3a <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800a1b:	83 ec 08             	sub    $0x8,%esp
  800a1e:	ff 75 e8             	pushl  -0x18(%ebp)
  800a21:	8d 45 14             	lea    0x14(%ebp),%eax
  800a24:	50                   	push   %eax
  800a25:	e8 e7 fb ff ff       	call   800611 <getuint>
  800a2a:	83 c4 10             	add    $0x10,%esp
  800a2d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a30:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800a33:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800a3a:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800a3e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800a41:	83 ec 04             	sub    $0x4,%esp
  800a44:	52                   	push   %edx
  800a45:	ff 75 e4             	pushl  -0x1c(%ebp)
  800a48:	50                   	push   %eax
  800a49:	ff 75 f4             	pushl  -0xc(%ebp)
  800a4c:	ff 75 f0             	pushl  -0x10(%ebp)
  800a4f:	ff 75 0c             	pushl  0xc(%ebp)
  800a52:	ff 75 08             	pushl  0x8(%ebp)
  800a55:	e8 00 fb ff ff       	call   80055a <printnum>
  800a5a:	83 c4 20             	add    $0x20,%esp
			break;
  800a5d:	eb 46                	jmp    800aa5 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800a5f:	83 ec 08             	sub    $0x8,%esp
  800a62:	ff 75 0c             	pushl  0xc(%ebp)
  800a65:	53                   	push   %ebx
  800a66:	8b 45 08             	mov    0x8(%ebp),%eax
  800a69:	ff d0                	call   *%eax
  800a6b:	83 c4 10             	add    $0x10,%esp
			break;
  800a6e:	eb 35                	jmp    800aa5 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800a70:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
			break;
  800a77:	eb 2c                	jmp    800aa5 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800a79:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
			break;
  800a80:	eb 23                	jmp    800aa5 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800a82:	83 ec 08             	sub    $0x8,%esp
  800a85:	ff 75 0c             	pushl  0xc(%ebp)
  800a88:	6a 25                	push   $0x25
  800a8a:	8b 45 08             	mov    0x8(%ebp),%eax
  800a8d:	ff d0                	call   *%eax
  800a8f:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800a92:	ff 4d 10             	decl   0x10(%ebp)
  800a95:	eb 03                	jmp    800a9a <vprintfmt+0x3c3>
  800a97:	ff 4d 10             	decl   0x10(%ebp)
  800a9a:	8b 45 10             	mov    0x10(%ebp),%eax
  800a9d:	48                   	dec    %eax
  800a9e:	8a 00                	mov    (%eax),%al
  800aa0:	3c 25                	cmp    $0x25,%al
  800aa2:	75 f3                	jne    800a97 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800aa4:	90                   	nop
		}
	}
  800aa5:	e9 35 fc ff ff       	jmp    8006df <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800aaa:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800aab:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800aae:	5b                   	pop    %ebx
  800aaf:	5e                   	pop    %esi
  800ab0:	5d                   	pop    %ebp
  800ab1:	c3                   	ret    

00800ab2 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800ab2:	55                   	push   %ebp
  800ab3:	89 e5                	mov    %esp,%ebp
  800ab5:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800ab8:	8d 45 10             	lea    0x10(%ebp),%eax
  800abb:	83 c0 04             	add    $0x4,%eax
  800abe:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800ac1:	8b 45 10             	mov    0x10(%ebp),%eax
  800ac4:	ff 75 f4             	pushl  -0xc(%ebp)
  800ac7:	50                   	push   %eax
  800ac8:	ff 75 0c             	pushl  0xc(%ebp)
  800acb:	ff 75 08             	pushl  0x8(%ebp)
  800ace:	e8 04 fc ff ff       	call   8006d7 <vprintfmt>
  800ad3:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800ad6:	90                   	nop
  800ad7:	c9                   	leave  
  800ad8:	c3                   	ret    

00800ad9 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800ad9:	55                   	push   %ebp
  800ada:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800adc:	8b 45 0c             	mov    0xc(%ebp),%eax
  800adf:	8b 40 08             	mov    0x8(%eax),%eax
  800ae2:	8d 50 01             	lea    0x1(%eax),%edx
  800ae5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ae8:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800aeb:	8b 45 0c             	mov    0xc(%ebp),%eax
  800aee:	8b 10                	mov    (%eax),%edx
  800af0:	8b 45 0c             	mov    0xc(%ebp),%eax
  800af3:	8b 40 04             	mov    0x4(%eax),%eax
  800af6:	39 c2                	cmp    %eax,%edx
  800af8:	73 12                	jae    800b0c <sprintputch+0x33>
		*b->buf++ = ch;
  800afa:	8b 45 0c             	mov    0xc(%ebp),%eax
  800afd:	8b 00                	mov    (%eax),%eax
  800aff:	8d 48 01             	lea    0x1(%eax),%ecx
  800b02:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b05:	89 0a                	mov    %ecx,(%edx)
  800b07:	8b 55 08             	mov    0x8(%ebp),%edx
  800b0a:	88 10                	mov    %dl,(%eax)
}
  800b0c:	90                   	nop
  800b0d:	5d                   	pop    %ebp
  800b0e:	c3                   	ret    

00800b0f <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800b0f:	55                   	push   %ebp
  800b10:	89 e5                	mov    %esp,%ebp
  800b12:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800b15:	8b 45 08             	mov    0x8(%ebp),%eax
  800b18:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800b1b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b1e:	8d 50 ff             	lea    -0x1(%eax),%edx
  800b21:	8b 45 08             	mov    0x8(%ebp),%eax
  800b24:	01 d0                	add    %edx,%eax
  800b26:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b29:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800b30:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800b34:	74 06                	je     800b3c <vsnprintf+0x2d>
  800b36:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800b3a:	7f 07                	jg     800b43 <vsnprintf+0x34>
		return -E_INVAL;
  800b3c:	b8 03 00 00 00       	mov    $0x3,%eax
  800b41:	eb 20                	jmp    800b63 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800b43:	ff 75 14             	pushl  0x14(%ebp)
  800b46:	ff 75 10             	pushl  0x10(%ebp)
  800b49:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800b4c:	50                   	push   %eax
  800b4d:	68 d9 0a 80 00       	push   $0x800ad9
  800b52:	e8 80 fb ff ff       	call   8006d7 <vprintfmt>
  800b57:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800b5a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800b5d:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800b60:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800b63:	c9                   	leave  
  800b64:	c3                   	ret    

00800b65 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800b65:	55                   	push   %ebp
  800b66:	89 e5                	mov    %esp,%ebp
  800b68:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800b6b:	8d 45 10             	lea    0x10(%ebp),%eax
  800b6e:	83 c0 04             	add    $0x4,%eax
  800b71:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800b74:	8b 45 10             	mov    0x10(%ebp),%eax
  800b77:	ff 75 f4             	pushl  -0xc(%ebp)
  800b7a:	50                   	push   %eax
  800b7b:	ff 75 0c             	pushl  0xc(%ebp)
  800b7e:	ff 75 08             	pushl  0x8(%ebp)
  800b81:	e8 89 ff ff ff       	call   800b0f <vsnprintf>
  800b86:	83 c4 10             	add    $0x10,%esp
  800b89:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800b8c:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800b8f:	c9                   	leave  
  800b90:	c3                   	ret    

00800b91 <readline>:
#include <inc/lib.h>

//static char buf[BUFLEN];

void readline(const char *prompt, char* buf)
{
  800b91:	55                   	push   %ebp
  800b92:	89 e5                	mov    %esp,%ebp
  800b94:	83 ec 18             	sub    $0x18,%esp
	int i, c, echoing;

	if (prompt != NULL)
  800b97:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800b9b:	74 13                	je     800bb0 <readline+0x1f>
		cprintf("%s", prompt);
  800b9d:	83 ec 08             	sub    $0x8,%esp
  800ba0:	ff 75 08             	pushl  0x8(%ebp)
  800ba3:	68 28 35 80 00       	push   $0x803528
  800ba8:	e8 0b f9 ff ff       	call   8004b8 <cprintf>
  800bad:	83 c4 10             	add    $0x10,%esp

	i = 0;
  800bb0:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	echoing = iscons(0);
  800bb7:	83 ec 0c             	sub    $0xc,%esp
  800bba:	6a 00                	push   $0x0
  800bbc:	e8 14 1f 00 00       	call   802ad5 <iscons>
  800bc1:	83 c4 10             	add    $0x10,%esp
  800bc4:	89 45 f0             	mov    %eax,-0x10(%ebp)
	while (1) {
		c = getchar();
  800bc7:	e8 f0 1e 00 00       	call   802abc <getchar>
  800bcc:	89 45 ec             	mov    %eax,-0x14(%ebp)
		if (c < 0) {
  800bcf:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800bd3:	79 22                	jns    800bf7 <readline+0x66>
			if (c != -E_EOF)
  800bd5:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  800bd9:	0f 84 ad 00 00 00    	je     800c8c <readline+0xfb>
				cprintf("read error: %e\n", c);
  800bdf:	83 ec 08             	sub    $0x8,%esp
  800be2:	ff 75 ec             	pushl  -0x14(%ebp)
  800be5:	68 2b 35 80 00       	push   $0x80352b
  800bea:	e8 c9 f8 ff ff       	call   8004b8 <cprintf>
  800bef:	83 c4 10             	add    $0x10,%esp
			break;
  800bf2:	e9 95 00 00 00       	jmp    800c8c <readline+0xfb>
		} else if (c >= ' ' && i < BUFLEN-1) {
  800bf7:	83 7d ec 1f          	cmpl   $0x1f,-0x14(%ebp)
  800bfb:	7e 34                	jle    800c31 <readline+0xa0>
  800bfd:	81 7d f4 fe 03 00 00 	cmpl   $0x3fe,-0xc(%ebp)
  800c04:	7f 2b                	jg     800c31 <readline+0xa0>
			if (echoing)
  800c06:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800c0a:	74 0e                	je     800c1a <readline+0x89>
				cputchar(c);
  800c0c:	83 ec 0c             	sub    $0xc,%esp
  800c0f:	ff 75 ec             	pushl  -0x14(%ebp)
  800c12:	e8 86 1e 00 00       	call   802a9d <cputchar>
  800c17:	83 c4 10             	add    $0x10,%esp
			buf[i++] = c;
  800c1a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800c1d:	8d 50 01             	lea    0x1(%eax),%edx
  800c20:	89 55 f4             	mov    %edx,-0xc(%ebp)
  800c23:	89 c2                	mov    %eax,%edx
  800c25:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c28:	01 d0                	add    %edx,%eax
  800c2a:	8b 55 ec             	mov    -0x14(%ebp),%edx
  800c2d:	88 10                	mov    %dl,(%eax)
  800c2f:	eb 56                	jmp    800c87 <readline+0xf6>
		} else if (c == '\b' && i > 0) {
  800c31:	83 7d ec 08          	cmpl   $0x8,-0x14(%ebp)
  800c35:	75 1f                	jne    800c56 <readline+0xc5>
  800c37:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  800c3b:	7e 19                	jle    800c56 <readline+0xc5>
			if (echoing)
  800c3d:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800c41:	74 0e                	je     800c51 <readline+0xc0>
				cputchar(c);
  800c43:	83 ec 0c             	sub    $0xc,%esp
  800c46:	ff 75 ec             	pushl  -0x14(%ebp)
  800c49:	e8 4f 1e 00 00       	call   802a9d <cputchar>
  800c4e:	83 c4 10             	add    $0x10,%esp

			i--;
  800c51:	ff 4d f4             	decl   -0xc(%ebp)
  800c54:	eb 31                	jmp    800c87 <readline+0xf6>
		} else if (c == '\n' || c == '\r') {
  800c56:	83 7d ec 0a          	cmpl   $0xa,-0x14(%ebp)
  800c5a:	74 0a                	je     800c66 <readline+0xd5>
  800c5c:	83 7d ec 0d          	cmpl   $0xd,-0x14(%ebp)
  800c60:	0f 85 61 ff ff ff    	jne    800bc7 <readline+0x36>
			if (echoing)
  800c66:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800c6a:	74 0e                	je     800c7a <readline+0xe9>
				cputchar(c);
  800c6c:	83 ec 0c             	sub    $0xc,%esp
  800c6f:	ff 75 ec             	pushl  -0x14(%ebp)
  800c72:	e8 26 1e 00 00       	call   802a9d <cputchar>
  800c77:	83 c4 10             	add    $0x10,%esp

			buf[i] = 0;
  800c7a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c7d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c80:	01 d0                	add    %edx,%eax
  800c82:	c6 00 00             	movb   $0x0,(%eax)
			break;
  800c85:	eb 06                	jmp    800c8d <readline+0xfc>
		}
	}
  800c87:	e9 3b ff ff ff       	jmp    800bc7 <readline+0x36>
	while (1) {
		c = getchar();
		if (c < 0) {
			if (c != -E_EOF)
				cprintf("read error: %e\n", c);
			break;
  800c8c:	90                   	nop

			buf[i] = 0;
			break;
		}
	}
}
  800c8d:	90                   	nop
  800c8e:	c9                   	leave  
  800c8f:	c3                   	ret    

00800c90 <atomic_readline>:

void atomic_readline(const char *prompt, char* buf)
{
  800c90:	55                   	push   %ebp
  800c91:	89 e5                	mov    %esp,%ebp
  800c93:	83 ec 18             	sub    $0x18,%esp
	sys_lock_cons();
  800c96:	e8 52 11 00 00       	call   801ded <sys_lock_cons>
	{
		int i, c, echoing;

		if (prompt != NULL)
  800c9b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800c9f:	74 13                	je     800cb4 <atomic_readline+0x24>
			cprintf("%s", prompt);
  800ca1:	83 ec 08             	sub    $0x8,%esp
  800ca4:	ff 75 08             	pushl  0x8(%ebp)
  800ca7:	68 28 35 80 00       	push   $0x803528
  800cac:	e8 07 f8 ff ff       	call   8004b8 <cprintf>
  800cb1:	83 c4 10             	add    $0x10,%esp

		i = 0;
  800cb4:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
		echoing = iscons(0);
  800cbb:	83 ec 0c             	sub    $0xc,%esp
  800cbe:	6a 00                	push   $0x0
  800cc0:	e8 10 1e 00 00       	call   802ad5 <iscons>
  800cc5:	83 c4 10             	add    $0x10,%esp
  800cc8:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (1) {
			c = getchar();
  800ccb:	e8 ec 1d 00 00       	call   802abc <getchar>
  800cd0:	89 45 ec             	mov    %eax,-0x14(%ebp)
			if (c < 0) {
  800cd3:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800cd7:	79 22                	jns    800cfb <atomic_readline+0x6b>
				if (c != -E_EOF)
  800cd9:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  800cdd:	0f 84 ad 00 00 00    	je     800d90 <atomic_readline+0x100>
					cprintf("read error: %e\n", c);
  800ce3:	83 ec 08             	sub    $0x8,%esp
  800ce6:	ff 75 ec             	pushl  -0x14(%ebp)
  800ce9:	68 2b 35 80 00       	push   $0x80352b
  800cee:	e8 c5 f7 ff ff       	call   8004b8 <cprintf>
  800cf3:	83 c4 10             	add    $0x10,%esp
				break;
  800cf6:	e9 95 00 00 00       	jmp    800d90 <atomic_readline+0x100>
			} else if (c >= ' ' && i < BUFLEN-1) {
  800cfb:	83 7d ec 1f          	cmpl   $0x1f,-0x14(%ebp)
  800cff:	7e 34                	jle    800d35 <atomic_readline+0xa5>
  800d01:	81 7d f4 fe 03 00 00 	cmpl   $0x3fe,-0xc(%ebp)
  800d08:	7f 2b                	jg     800d35 <atomic_readline+0xa5>
				if (echoing)
  800d0a:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800d0e:	74 0e                	je     800d1e <atomic_readline+0x8e>
					cputchar(c);
  800d10:	83 ec 0c             	sub    $0xc,%esp
  800d13:	ff 75 ec             	pushl  -0x14(%ebp)
  800d16:	e8 82 1d 00 00       	call   802a9d <cputchar>
  800d1b:	83 c4 10             	add    $0x10,%esp
				buf[i++] = c;
  800d1e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800d21:	8d 50 01             	lea    0x1(%eax),%edx
  800d24:	89 55 f4             	mov    %edx,-0xc(%ebp)
  800d27:	89 c2                	mov    %eax,%edx
  800d29:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d2c:	01 d0                	add    %edx,%eax
  800d2e:	8b 55 ec             	mov    -0x14(%ebp),%edx
  800d31:	88 10                	mov    %dl,(%eax)
  800d33:	eb 56                	jmp    800d8b <atomic_readline+0xfb>
			} else if (c == '\b' && i > 0) {
  800d35:	83 7d ec 08          	cmpl   $0x8,-0x14(%ebp)
  800d39:	75 1f                	jne    800d5a <atomic_readline+0xca>
  800d3b:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  800d3f:	7e 19                	jle    800d5a <atomic_readline+0xca>
				if (echoing)
  800d41:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800d45:	74 0e                	je     800d55 <atomic_readline+0xc5>
					cputchar(c);
  800d47:	83 ec 0c             	sub    $0xc,%esp
  800d4a:	ff 75 ec             	pushl  -0x14(%ebp)
  800d4d:	e8 4b 1d 00 00       	call   802a9d <cputchar>
  800d52:	83 c4 10             	add    $0x10,%esp
				i--;
  800d55:	ff 4d f4             	decl   -0xc(%ebp)
  800d58:	eb 31                	jmp    800d8b <atomic_readline+0xfb>
			} else if (c == '\n' || c == '\r') {
  800d5a:	83 7d ec 0a          	cmpl   $0xa,-0x14(%ebp)
  800d5e:	74 0a                	je     800d6a <atomic_readline+0xda>
  800d60:	83 7d ec 0d          	cmpl   $0xd,-0x14(%ebp)
  800d64:	0f 85 61 ff ff ff    	jne    800ccb <atomic_readline+0x3b>
				if (echoing)
  800d6a:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800d6e:	74 0e                	je     800d7e <atomic_readline+0xee>
					cputchar(c);
  800d70:	83 ec 0c             	sub    $0xc,%esp
  800d73:	ff 75 ec             	pushl  -0x14(%ebp)
  800d76:	e8 22 1d 00 00       	call   802a9d <cputchar>
  800d7b:	83 c4 10             	add    $0x10,%esp
				buf[i] = 0;
  800d7e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d81:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d84:	01 d0                	add    %edx,%eax
  800d86:	c6 00 00             	movb   $0x0,(%eax)
				break;
  800d89:	eb 06                	jmp    800d91 <atomic_readline+0x101>
			}
		}
  800d8b:	e9 3b ff ff ff       	jmp    800ccb <atomic_readline+0x3b>
		while (1) {
			c = getchar();
			if (c < 0) {
				if (c != -E_EOF)
					cprintf("read error: %e\n", c);
				break;
  800d90:	90                   	nop
				buf[i] = 0;
				break;
			}
		}
	}
	sys_unlock_cons();
  800d91:	e8 71 10 00 00       	call   801e07 <sys_unlock_cons>
}
  800d96:	90                   	nop
  800d97:	c9                   	leave  
  800d98:	c3                   	ret    

00800d99 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800d99:	55                   	push   %ebp
  800d9a:	89 e5                	mov    %esp,%ebp
  800d9c:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800d9f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800da6:	eb 06                	jmp    800dae <strlen+0x15>
		n++;
  800da8:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800dab:	ff 45 08             	incl   0x8(%ebp)
  800dae:	8b 45 08             	mov    0x8(%ebp),%eax
  800db1:	8a 00                	mov    (%eax),%al
  800db3:	84 c0                	test   %al,%al
  800db5:	75 f1                	jne    800da8 <strlen+0xf>
		n++;
	return n;
  800db7:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800dba:	c9                   	leave  
  800dbb:	c3                   	ret    

00800dbc <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800dbc:	55                   	push   %ebp
  800dbd:	89 e5                	mov    %esp,%ebp
  800dbf:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800dc2:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800dc9:	eb 09                	jmp    800dd4 <strnlen+0x18>
		n++;
  800dcb:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800dce:	ff 45 08             	incl   0x8(%ebp)
  800dd1:	ff 4d 0c             	decl   0xc(%ebp)
  800dd4:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800dd8:	74 09                	je     800de3 <strnlen+0x27>
  800dda:	8b 45 08             	mov    0x8(%ebp),%eax
  800ddd:	8a 00                	mov    (%eax),%al
  800ddf:	84 c0                	test   %al,%al
  800de1:	75 e8                	jne    800dcb <strnlen+0xf>
		n++;
	return n;
  800de3:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800de6:	c9                   	leave  
  800de7:	c3                   	ret    

00800de8 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800de8:	55                   	push   %ebp
  800de9:	89 e5                	mov    %esp,%ebp
  800deb:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800dee:	8b 45 08             	mov    0x8(%ebp),%eax
  800df1:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800df4:	90                   	nop
  800df5:	8b 45 08             	mov    0x8(%ebp),%eax
  800df8:	8d 50 01             	lea    0x1(%eax),%edx
  800dfb:	89 55 08             	mov    %edx,0x8(%ebp)
  800dfe:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e01:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e04:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800e07:	8a 12                	mov    (%edx),%dl
  800e09:	88 10                	mov    %dl,(%eax)
  800e0b:	8a 00                	mov    (%eax),%al
  800e0d:	84 c0                	test   %al,%al
  800e0f:	75 e4                	jne    800df5 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800e11:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800e14:	c9                   	leave  
  800e15:	c3                   	ret    

00800e16 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800e16:	55                   	push   %ebp
  800e17:	89 e5                	mov    %esp,%ebp
  800e19:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800e1c:	8b 45 08             	mov    0x8(%ebp),%eax
  800e1f:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800e22:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800e29:	eb 1f                	jmp    800e4a <strncpy+0x34>
		*dst++ = *src;
  800e2b:	8b 45 08             	mov    0x8(%ebp),%eax
  800e2e:	8d 50 01             	lea    0x1(%eax),%edx
  800e31:	89 55 08             	mov    %edx,0x8(%ebp)
  800e34:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e37:	8a 12                	mov    (%edx),%dl
  800e39:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800e3b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e3e:	8a 00                	mov    (%eax),%al
  800e40:	84 c0                	test   %al,%al
  800e42:	74 03                	je     800e47 <strncpy+0x31>
			src++;
  800e44:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800e47:	ff 45 fc             	incl   -0x4(%ebp)
  800e4a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e4d:	3b 45 10             	cmp    0x10(%ebp),%eax
  800e50:	72 d9                	jb     800e2b <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800e52:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800e55:	c9                   	leave  
  800e56:	c3                   	ret    

00800e57 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800e57:	55                   	push   %ebp
  800e58:	89 e5                	mov    %esp,%ebp
  800e5a:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800e5d:	8b 45 08             	mov    0x8(%ebp),%eax
  800e60:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800e63:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e67:	74 30                	je     800e99 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800e69:	eb 16                	jmp    800e81 <strlcpy+0x2a>
			*dst++ = *src++;
  800e6b:	8b 45 08             	mov    0x8(%ebp),%eax
  800e6e:	8d 50 01             	lea    0x1(%eax),%edx
  800e71:	89 55 08             	mov    %edx,0x8(%ebp)
  800e74:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e77:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e7a:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800e7d:	8a 12                	mov    (%edx),%dl
  800e7f:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800e81:	ff 4d 10             	decl   0x10(%ebp)
  800e84:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e88:	74 09                	je     800e93 <strlcpy+0x3c>
  800e8a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e8d:	8a 00                	mov    (%eax),%al
  800e8f:	84 c0                	test   %al,%al
  800e91:	75 d8                	jne    800e6b <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800e93:	8b 45 08             	mov    0x8(%ebp),%eax
  800e96:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800e99:	8b 55 08             	mov    0x8(%ebp),%edx
  800e9c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e9f:	29 c2                	sub    %eax,%edx
  800ea1:	89 d0                	mov    %edx,%eax
}
  800ea3:	c9                   	leave  
  800ea4:	c3                   	ret    

00800ea5 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800ea5:	55                   	push   %ebp
  800ea6:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800ea8:	eb 06                	jmp    800eb0 <strcmp+0xb>
		p++, q++;
  800eaa:	ff 45 08             	incl   0x8(%ebp)
  800ead:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800eb0:	8b 45 08             	mov    0x8(%ebp),%eax
  800eb3:	8a 00                	mov    (%eax),%al
  800eb5:	84 c0                	test   %al,%al
  800eb7:	74 0e                	je     800ec7 <strcmp+0x22>
  800eb9:	8b 45 08             	mov    0x8(%ebp),%eax
  800ebc:	8a 10                	mov    (%eax),%dl
  800ebe:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ec1:	8a 00                	mov    (%eax),%al
  800ec3:	38 c2                	cmp    %al,%dl
  800ec5:	74 e3                	je     800eaa <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800ec7:	8b 45 08             	mov    0x8(%ebp),%eax
  800eca:	8a 00                	mov    (%eax),%al
  800ecc:	0f b6 d0             	movzbl %al,%edx
  800ecf:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ed2:	8a 00                	mov    (%eax),%al
  800ed4:	0f b6 c0             	movzbl %al,%eax
  800ed7:	29 c2                	sub    %eax,%edx
  800ed9:	89 d0                	mov    %edx,%eax
}
  800edb:	5d                   	pop    %ebp
  800edc:	c3                   	ret    

00800edd <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800edd:	55                   	push   %ebp
  800ede:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800ee0:	eb 09                	jmp    800eeb <strncmp+0xe>
		n--, p++, q++;
  800ee2:	ff 4d 10             	decl   0x10(%ebp)
  800ee5:	ff 45 08             	incl   0x8(%ebp)
  800ee8:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800eeb:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800eef:	74 17                	je     800f08 <strncmp+0x2b>
  800ef1:	8b 45 08             	mov    0x8(%ebp),%eax
  800ef4:	8a 00                	mov    (%eax),%al
  800ef6:	84 c0                	test   %al,%al
  800ef8:	74 0e                	je     800f08 <strncmp+0x2b>
  800efa:	8b 45 08             	mov    0x8(%ebp),%eax
  800efd:	8a 10                	mov    (%eax),%dl
  800eff:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f02:	8a 00                	mov    (%eax),%al
  800f04:	38 c2                	cmp    %al,%dl
  800f06:	74 da                	je     800ee2 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800f08:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f0c:	75 07                	jne    800f15 <strncmp+0x38>
		return 0;
  800f0e:	b8 00 00 00 00       	mov    $0x0,%eax
  800f13:	eb 14                	jmp    800f29 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800f15:	8b 45 08             	mov    0x8(%ebp),%eax
  800f18:	8a 00                	mov    (%eax),%al
  800f1a:	0f b6 d0             	movzbl %al,%edx
  800f1d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f20:	8a 00                	mov    (%eax),%al
  800f22:	0f b6 c0             	movzbl %al,%eax
  800f25:	29 c2                	sub    %eax,%edx
  800f27:	89 d0                	mov    %edx,%eax
}
  800f29:	5d                   	pop    %ebp
  800f2a:	c3                   	ret    

00800f2b <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800f2b:	55                   	push   %ebp
  800f2c:	89 e5                	mov    %esp,%ebp
  800f2e:	83 ec 04             	sub    $0x4,%esp
  800f31:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f34:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800f37:	eb 12                	jmp    800f4b <strchr+0x20>
		if (*s == c)
  800f39:	8b 45 08             	mov    0x8(%ebp),%eax
  800f3c:	8a 00                	mov    (%eax),%al
  800f3e:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800f41:	75 05                	jne    800f48 <strchr+0x1d>
			return (char *) s;
  800f43:	8b 45 08             	mov    0x8(%ebp),%eax
  800f46:	eb 11                	jmp    800f59 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800f48:	ff 45 08             	incl   0x8(%ebp)
  800f4b:	8b 45 08             	mov    0x8(%ebp),%eax
  800f4e:	8a 00                	mov    (%eax),%al
  800f50:	84 c0                	test   %al,%al
  800f52:	75 e5                	jne    800f39 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800f54:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800f59:	c9                   	leave  
  800f5a:	c3                   	ret    

00800f5b <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800f5b:	55                   	push   %ebp
  800f5c:	89 e5                	mov    %esp,%ebp
  800f5e:	83 ec 04             	sub    $0x4,%esp
  800f61:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f64:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800f67:	eb 0d                	jmp    800f76 <strfind+0x1b>
		if (*s == c)
  800f69:	8b 45 08             	mov    0x8(%ebp),%eax
  800f6c:	8a 00                	mov    (%eax),%al
  800f6e:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800f71:	74 0e                	je     800f81 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800f73:	ff 45 08             	incl   0x8(%ebp)
  800f76:	8b 45 08             	mov    0x8(%ebp),%eax
  800f79:	8a 00                	mov    (%eax),%al
  800f7b:	84 c0                	test   %al,%al
  800f7d:	75 ea                	jne    800f69 <strfind+0xe>
  800f7f:	eb 01                	jmp    800f82 <strfind+0x27>
		if (*s == c)
			break;
  800f81:	90                   	nop
	return (char *) s;
  800f82:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f85:	c9                   	leave  
  800f86:	c3                   	ret    

00800f87 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800f87:	55                   	push   %ebp
  800f88:	89 e5                	mov    %esp,%ebp
  800f8a:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800f8d:	8b 45 08             	mov    0x8(%ebp),%eax
  800f90:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800f93:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f97:	76 63                	jbe    800ffc <memset+0x75>
		uint64 data_block = c;
  800f99:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f9c:	99                   	cltd   
  800f9d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800fa0:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800fa3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fa6:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fa9:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800fad:	c1 e0 08             	shl    $0x8,%eax
  800fb0:	09 45 f0             	or     %eax,-0x10(%ebp)
  800fb3:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800fb6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fb9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fbc:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800fc0:	c1 e0 10             	shl    $0x10,%eax
  800fc3:	09 45 f0             	or     %eax,-0x10(%ebp)
  800fc6:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800fc9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fcc:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fcf:	89 c2                	mov    %eax,%edx
  800fd1:	b8 00 00 00 00       	mov    $0x0,%eax
  800fd6:	09 45 f0             	or     %eax,-0x10(%ebp)
  800fd9:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800fdc:	eb 18                	jmp    800ff6 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800fde:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800fe1:	8d 41 08             	lea    0x8(%ecx),%eax
  800fe4:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800fe7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fea:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fed:	89 01                	mov    %eax,(%ecx)
  800fef:	89 51 04             	mov    %edx,0x4(%ecx)
  800ff2:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800ff6:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800ffa:	77 e2                	ja     800fde <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800ffc:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801000:	74 23                	je     801025 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  801002:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801005:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  801008:	eb 0e                	jmp    801018 <memset+0x91>
			*p8++ = (uint8)c;
  80100a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80100d:	8d 50 01             	lea    0x1(%eax),%edx
  801010:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801013:	8b 55 0c             	mov    0xc(%ebp),%edx
  801016:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  801018:	8b 45 10             	mov    0x10(%ebp),%eax
  80101b:	8d 50 ff             	lea    -0x1(%eax),%edx
  80101e:	89 55 10             	mov    %edx,0x10(%ebp)
  801021:	85 c0                	test   %eax,%eax
  801023:	75 e5                	jne    80100a <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  801025:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801028:	c9                   	leave  
  801029:	c3                   	ret    

0080102a <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  80102a:	55                   	push   %ebp
  80102b:	89 e5                	mov    %esp,%ebp
  80102d:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  801030:	8b 45 0c             	mov    0xc(%ebp),%eax
  801033:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  801036:	8b 45 08             	mov    0x8(%ebp),%eax
  801039:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  80103c:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801040:	76 24                	jbe    801066 <memcpy+0x3c>
		while(n >= 8){
  801042:	eb 1c                	jmp    801060 <memcpy+0x36>
			*d64 = *s64;
  801044:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801047:	8b 50 04             	mov    0x4(%eax),%edx
  80104a:	8b 00                	mov    (%eax),%eax
  80104c:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80104f:	89 01                	mov    %eax,(%ecx)
  801051:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  801054:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  801058:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  80105c:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  801060:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801064:	77 de                	ja     801044 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  801066:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80106a:	74 31                	je     80109d <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  80106c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80106f:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  801072:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801075:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  801078:	eb 16                	jmp    801090 <memcpy+0x66>
			*d8++ = *s8++;
  80107a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80107d:	8d 50 01             	lea    0x1(%eax),%edx
  801080:	89 55 f0             	mov    %edx,-0x10(%ebp)
  801083:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801086:	8d 4a 01             	lea    0x1(%edx),%ecx
  801089:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  80108c:	8a 12                	mov    (%edx),%dl
  80108e:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  801090:	8b 45 10             	mov    0x10(%ebp),%eax
  801093:	8d 50 ff             	lea    -0x1(%eax),%edx
  801096:	89 55 10             	mov    %edx,0x10(%ebp)
  801099:	85 c0                	test   %eax,%eax
  80109b:	75 dd                	jne    80107a <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  80109d:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8010a0:	c9                   	leave  
  8010a1:	c3                   	ret    

008010a2 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  8010a2:	55                   	push   %ebp
  8010a3:	89 e5                	mov    %esp,%ebp
  8010a5:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  8010a8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010ab:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  8010ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8010b1:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  8010b4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010b7:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8010ba:	73 50                	jae    80110c <memmove+0x6a>
  8010bc:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8010bf:	8b 45 10             	mov    0x10(%ebp),%eax
  8010c2:	01 d0                	add    %edx,%eax
  8010c4:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8010c7:	76 43                	jbe    80110c <memmove+0x6a>
		s += n;
  8010c9:	8b 45 10             	mov    0x10(%ebp),%eax
  8010cc:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  8010cf:	8b 45 10             	mov    0x10(%ebp),%eax
  8010d2:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  8010d5:	eb 10                	jmp    8010e7 <memmove+0x45>
			*--d = *--s;
  8010d7:	ff 4d f8             	decl   -0x8(%ebp)
  8010da:	ff 4d fc             	decl   -0x4(%ebp)
  8010dd:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010e0:	8a 10                	mov    (%eax),%dl
  8010e2:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010e5:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8010e7:	8b 45 10             	mov    0x10(%ebp),%eax
  8010ea:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010ed:	89 55 10             	mov    %edx,0x10(%ebp)
  8010f0:	85 c0                	test   %eax,%eax
  8010f2:	75 e3                	jne    8010d7 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  8010f4:	eb 23                	jmp    801119 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  8010f6:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010f9:	8d 50 01             	lea    0x1(%eax),%edx
  8010fc:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8010ff:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801102:	8d 4a 01             	lea    0x1(%edx),%ecx
  801105:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  801108:	8a 12                	mov    (%edx),%dl
  80110a:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  80110c:	8b 45 10             	mov    0x10(%ebp),%eax
  80110f:	8d 50 ff             	lea    -0x1(%eax),%edx
  801112:	89 55 10             	mov    %edx,0x10(%ebp)
  801115:	85 c0                	test   %eax,%eax
  801117:	75 dd                	jne    8010f6 <memmove+0x54>
			*d++ = *s++;

	return dst;
  801119:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80111c:	c9                   	leave  
  80111d:	c3                   	ret    

0080111e <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  80111e:	55                   	push   %ebp
  80111f:	89 e5                	mov    %esp,%ebp
  801121:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  801124:	8b 45 08             	mov    0x8(%ebp),%eax
  801127:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  80112a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80112d:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  801130:	eb 2a                	jmp    80115c <memcmp+0x3e>
		if (*s1 != *s2)
  801132:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801135:	8a 10                	mov    (%eax),%dl
  801137:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80113a:	8a 00                	mov    (%eax),%al
  80113c:	38 c2                	cmp    %al,%dl
  80113e:	74 16                	je     801156 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  801140:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801143:	8a 00                	mov    (%eax),%al
  801145:	0f b6 d0             	movzbl %al,%edx
  801148:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80114b:	8a 00                	mov    (%eax),%al
  80114d:	0f b6 c0             	movzbl %al,%eax
  801150:	29 c2                	sub    %eax,%edx
  801152:	89 d0                	mov    %edx,%eax
  801154:	eb 18                	jmp    80116e <memcmp+0x50>
		s1++, s2++;
  801156:	ff 45 fc             	incl   -0x4(%ebp)
  801159:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  80115c:	8b 45 10             	mov    0x10(%ebp),%eax
  80115f:	8d 50 ff             	lea    -0x1(%eax),%edx
  801162:	89 55 10             	mov    %edx,0x10(%ebp)
  801165:	85 c0                	test   %eax,%eax
  801167:	75 c9                	jne    801132 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  801169:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80116e:	c9                   	leave  
  80116f:	c3                   	ret    

00801170 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  801170:	55                   	push   %ebp
  801171:	89 e5                	mov    %esp,%ebp
  801173:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  801176:	8b 55 08             	mov    0x8(%ebp),%edx
  801179:	8b 45 10             	mov    0x10(%ebp),%eax
  80117c:	01 d0                	add    %edx,%eax
  80117e:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801181:	eb 15                	jmp    801198 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801183:	8b 45 08             	mov    0x8(%ebp),%eax
  801186:	8a 00                	mov    (%eax),%al
  801188:	0f b6 d0             	movzbl %al,%edx
  80118b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80118e:	0f b6 c0             	movzbl %al,%eax
  801191:	39 c2                	cmp    %eax,%edx
  801193:	74 0d                	je     8011a2 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  801195:	ff 45 08             	incl   0x8(%ebp)
  801198:	8b 45 08             	mov    0x8(%ebp),%eax
  80119b:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80119e:	72 e3                	jb     801183 <memfind+0x13>
  8011a0:	eb 01                	jmp    8011a3 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  8011a2:	90                   	nop
	return (void *) s;
  8011a3:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8011a6:	c9                   	leave  
  8011a7:	c3                   	ret    

008011a8 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  8011a8:	55                   	push   %ebp
  8011a9:	89 e5                	mov    %esp,%ebp
  8011ab:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  8011ae:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  8011b5:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8011bc:	eb 03                	jmp    8011c1 <strtol+0x19>
		s++;
  8011be:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8011c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8011c4:	8a 00                	mov    (%eax),%al
  8011c6:	3c 20                	cmp    $0x20,%al
  8011c8:	74 f4                	je     8011be <strtol+0x16>
  8011ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8011cd:	8a 00                	mov    (%eax),%al
  8011cf:	3c 09                	cmp    $0x9,%al
  8011d1:	74 eb                	je     8011be <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  8011d3:	8b 45 08             	mov    0x8(%ebp),%eax
  8011d6:	8a 00                	mov    (%eax),%al
  8011d8:	3c 2b                	cmp    $0x2b,%al
  8011da:	75 05                	jne    8011e1 <strtol+0x39>
		s++;
  8011dc:	ff 45 08             	incl   0x8(%ebp)
  8011df:	eb 13                	jmp    8011f4 <strtol+0x4c>
	else if (*s == '-')
  8011e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8011e4:	8a 00                	mov    (%eax),%al
  8011e6:	3c 2d                	cmp    $0x2d,%al
  8011e8:	75 0a                	jne    8011f4 <strtol+0x4c>
		s++, neg = 1;
  8011ea:	ff 45 08             	incl   0x8(%ebp)
  8011ed:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  8011f4:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011f8:	74 06                	je     801200 <strtol+0x58>
  8011fa:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8011fe:	75 20                	jne    801220 <strtol+0x78>
  801200:	8b 45 08             	mov    0x8(%ebp),%eax
  801203:	8a 00                	mov    (%eax),%al
  801205:	3c 30                	cmp    $0x30,%al
  801207:	75 17                	jne    801220 <strtol+0x78>
  801209:	8b 45 08             	mov    0x8(%ebp),%eax
  80120c:	40                   	inc    %eax
  80120d:	8a 00                	mov    (%eax),%al
  80120f:	3c 78                	cmp    $0x78,%al
  801211:	75 0d                	jne    801220 <strtol+0x78>
		s += 2, base = 16;
  801213:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  801217:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  80121e:	eb 28                	jmp    801248 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801220:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801224:	75 15                	jne    80123b <strtol+0x93>
  801226:	8b 45 08             	mov    0x8(%ebp),%eax
  801229:	8a 00                	mov    (%eax),%al
  80122b:	3c 30                	cmp    $0x30,%al
  80122d:	75 0c                	jne    80123b <strtol+0x93>
		s++, base = 8;
  80122f:	ff 45 08             	incl   0x8(%ebp)
  801232:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801239:	eb 0d                	jmp    801248 <strtol+0xa0>
	else if (base == 0)
  80123b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80123f:	75 07                	jne    801248 <strtol+0xa0>
		base = 10;
  801241:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801248:	8b 45 08             	mov    0x8(%ebp),%eax
  80124b:	8a 00                	mov    (%eax),%al
  80124d:	3c 2f                	cmp    $0x2f,%al
  80124f:	7e 19                	jle    80126a <strtol+0xc2>
  801251:	8b 45 08             	mov    0x8(%ebp),%eax
  801254:	8a 00                	mov    (%eax),%al
  801256:	3c 39                	cmp    $0x39,%al
  801258:	7f 10                	jg     80126a <strtol+0xc2>
			dig = *s - '0';
  80125a:	8b 45 08             	mov    0x8(%ebp),%eax
  80125d:	8a 00                	mov    (%eax),%al
  80125f:	0f be c0             	movsbl %al,%eax
  801262:	83 e8 30             	sub    $0x30,%eax
  801265:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801268:	eb 42                	jmp    8012ac <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  80126a:	8b 45 08             	mov    0x8(%ebp),%eax
  80126d:	8a 00                	mov    (%eax),%al
  80126f:	3c 60                	cmp    $0x60,%al
  801271:	7e 19                	jle    80128c <strtol+0xe4>
  801273:	8b 45 08             	mov    0x8(%ebp),%eax
  801276:	8a 00                	mov    (%eax),%al
  801278:	3c 7a                	cmp    $0x7a,%al
  80127a:	7f 10                	jg     80128c <strtol+0xe4>
			dig = *s - 'a' + 10;
  80127c:	8b 45 08             	mov    0x8(%ebp),%eax
  80127f:	8a 00                	mov    (%eax),%al
  801281:	0f be c0             	movsbl %al,%eax
  801284:	83 e8 57             	sub    $0x57,%eax
  801287:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80128a:	eb 20                	jmp    8012ac <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  80128c:	8b 45 08             	mov    0x8(%ebp),%eax
  80128f:	8a 00                	mov    (%eax),%al
  801291:	3c 40                	cmp    $0x40,%al
  801293:	7e 39                	jle    8012ce <strtol+0x126>
  801295:	8b 45 08             	mov    0x8(%ebp),%eax
  801298:	8a 00                	mov    (%eax),%al
  80129a:	3c 5a                	cmp    $0x5a,%al
  80129c:	7f 30                	jg     8012ce <strtol+0x126>
			dig = *s - 'A' + 10;
  80129e:	8b 45 08             	mov    0x8(%ebp),%eax
  8012a1:	8a 00                	mov    (%eax),%al
  8012a3:	0f be c0             	movsbl %al,%eax
  8012a6:	83 e8 37             	sub    $0x37,%eax
  8012a9:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  8012ac:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8012af:	3b 45 10             	cmp    0x10(%ebp),%eax
  8012b2:	7d 19                	jge    8012cd <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  8012b4:	ff 45 08             	incl   0x8(%ebp)
  8012b7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012ba:	0f af 45 10          	imul   0x10(%ebp),%eax
  8012be:	89 c2                	mov    %eax,%edx
  8012c0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8012c3:	01 d0                	add    %edx,%eax
  8012c5:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  8012c8:	e9 7b ff ff ff       	jmp    801248 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  8012cd:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  8012ce:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8012d2:	74 08                	je     8012dc <strtol+0x134>
		*endptr = (char *) s;
  8012d4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012d7:	8b 55 08             	mov    0x8(%ebp),%edx
  8012da:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  8012dc:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8012e0:	74 07                	je     8012e9 <strtol+0x141>
  8012e2:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012e5:	f7 d8                	neg    %eax
  8012e7:	eb 03                	jmp    8012ec <strtol+0x144>
  8012e9:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8012ec:	c9                   	leave  
  8012ed:	c3                   	ret    

008012ee <ltostr>:

void
ltostr(long value, char *str)
{
  8012ee:	55                   	push   %ebp
  8012ef:	89 e5                	mov    %esp,%ebp
  8012f1:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  8012f4:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  8012fb:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801302:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801306:	79 13                	jns    80131b <ltostr+0x2d>
	{
		neg = 1;
  801308:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  80130f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801312:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801315:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801318:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  80131b:	8b 45 08             	mov    0x8(%ebp),%eax
  80131e:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801323:	99                   	cltd   
  801324:	f7 f9                	idiv   %ecx
  801326:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801329:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80132c:	8d 50 01             	lea    0x1(%eax),%edx
  80132f:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801332:	89 c2                	mov    %eax,%edx
  801334:	8b 45 0c             	mov    0xc(%ebp),%eax
  801337:	01 d0                	add    %edx,%eax
  801339:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80133c:	83 c2 30             	add    $0x30,%edx
  80133f:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801341:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801344:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801349:	f7 e9                	imul   %ecx
  80134b:	c1 fa 02             	sar    $0x2,%edx
  80134e:	89 c8                	mov    %ecx,%eax
  801350:	c1 f8 1f             	sar    $0x1f,%eax
  801353:	29 c2                	sub    %eax,%edx
  801355:	89 d0                	mov    %edx,%eax
  801357:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  80135a:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80135e:	75 bb                	jne    80131b <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801360:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801367:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80136a:	48                   	dec    %eax
  80136b:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  80136e:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801372:	74 3d                	je     8013b1 <ltostr+0xc3>
		start = 1 ;
  801374:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  80137b:	eb 34                	jmp    8013b1 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  80137d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801380:	8b 45 0c             	mov    0xc(%ebp),%eax
  801383:	01 d0                	add    %edx,%eax
  801385:	8a 00                	mov    (%eax),%al
  801387:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  80138a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80138d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801390:	01 c2                	add    %eax,%edx
  801392:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801395:	8b 45 0c             	mov    0xc(%ebp),%eax
  801398:	01 c8                	add    %ecx,%eax
  80139a:	8a 00                	mov    (%eax),%al
  80139c:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  80139e:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8013a1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013a4:	01 c2                	add    %eax,%edx
  8013a6:	8a 45 eb             	mov    -0x15(%ebp),%al
  8013a9:	88 02                	mov    %al,(%edx)
		start++ ;
  8013ab:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8013ae:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8013b1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8013b4:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8013b7:	7c c4                	jl     80137d <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  8013b9:	8b 55 f8             	mov    -0x8(%ebp),%edx
  8013bc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013bf:	01 d0                	add    %edx,%eax
  8013c1:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  8013c4:	90                   	nop
  8013c5:	c9                   	leave  
  8013c6:	c3                   	ret    

008013c7 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  8013c7:	55                   	push   %ebp
  8013c8:	89 e5                	mov    %esp,%ebp
  8013ca:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  8013cd:	ff 75 08             	pushl  0x8(%ebp)
  8013d0:	e8 c4 f9 ff ff       	call   800d99 <strlen>
  8013d5:	83 c4 04             	add    $0x4,%esp
  8013d8:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  8013db:	ff 75 0c             	pushl  0xc(%ebp)
  8013de:	e8 b6 f9 ff ff       	call   800d99 <strlen>
  8013e3:	83 c4 04             	add    $0x4,%esp
  8013e6:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  8013e9:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8013f0:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8013f7:	eb 17                	jmp    801410 <strcconcat+0x49>
		final[s] = str1[s] ;
  8013f9:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8013fc:	8b 45 10             	mov    0x10(%ebp),%eax
  8013ff:	01 c2                	add    %eax,%edx
  801401:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801404:	8b 45 08             	mov    0x8(%ebp),%eax
  801407:	01 c8                	add    %ecx,%eax
  801409:	8a 00                	mov    (%eax),%al
  80140b:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  80140d:	ff 45 fc             	incl   -0x4(%ebp)
  801410:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801413:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801416:	7c e1                	jl     8013f9 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801418:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  80141f:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801426:	eb 1f                	jmp    801447 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801428:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80142b:	8d 50 01             	lea    0x1(%eax),%edx
  80142e:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801431:	89 c2                	mov    %eax,%edx
  801433:	8b 45 10             	mov    0x10(%ebp),%eax
  801436:	01 c2                	add    %eax,%edx
  801438:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80143b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80143e:	01 c8                	add    %ecx,%eax
  801440:	8a 00                	mov    (%eax),%al
  801442:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801444:	ff 45 f8             	incl   -0x8(%ebp)
  801447:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80144a:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80144d:	7c d9                	jl     801428 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  80144f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801452:	8b 45 10             	mov    0x10(%ebp),%eax
  801455:	01 d0                	add    %edx,%eax
  801457:	c6 00 00             	movb   $0x0,(%eax)
}
  80145a:	90                   	nop
  80145b:	c9                   	leave  
  80145c:	c3                   	ret    

0080145d <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  80145d:	55                   	push   %ebp
  80145e:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801460:	8b 45 14             	mov    0x14(%ebp),%eax
  801463:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801469:	8b 45 14             	mov    0x14(%ebp),%eax
  80146c:	8b 00                	mov    (%eax),%eax
  80146e:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801475:	8b 45 10             	mov    0x10(%ebp),%eax
  801478:	01 d0                	add    %edx,%eax
  80147a:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801480:	eb 0c                	jmp    80148e <strsplit+0x31>
			*string++ = 0;
  801482:	8b 45 08             	mov    0x8(%ebp),%eax
  801485:	8d 50 01             	lea    0x1(%eax),%edx
  801488:	89 55 08             	mov    %edx,0x8(%ebp)
  80148b:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  80148e:	8b 45 08             	mov    0x8(%ebp),%eax
  801491:	8a 00                	mov    (%eax),%al
  801493:	84 c0                	test   %al,%al
  801495:	74 18                	je     8014af <strsplit+0x52>
  801497:	8b 45 08             	mov    0x8(%ebp),%eax
  80149a:	8a 00                	mov    (%eax),%al
  80149c:	0f be c0             	movsbl %al,%eax
  80149f:	50                   	push   %eax
  8014a0:	ff 75 0c             	pushl  0xc(%ebp)
  8014a3:	e8 83 fa ff ff       	call   800f2b <strchr>
  8014a8:	83 c4 08             	add    $0x8,%esp
  8014ab:	85 c0                	test   %eax,%eax
  8014ad:	75 d3                	jne    801482 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  8014af:	8b 45 08             	mov    0x8(%ebp),%eax
  8014b2:	8a 00                	mov    (%eax),%al
  8014b4:	84 c0                	test   %al,%al
  8014b6:	74 5a                	je     801512 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  8014b8:	8b 45 14             	mov    0x14(%ebp),%eax
  8014bb:	8b 00                	mov    (%eax),%eax
  8014bd:	83 f8 0f             	cmp    $0xf,%eax
  8014c0:	75 07                	jne    8014c9 <strsplit+0x6c>
		{
			return 0;
  8014c2:	b8 00 00 00 00       	mov    $0x0,%eax
  8014c7:	eb 66                	jmp    80152f <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  8014c9:	8b 45 14             	mov    0x14(%ebp),%eax
  8014cc:	8b 00                	mov    (%eax),%eax
  8014ce:	8d 48 01             	lea    0x1(%eax),%ecx
  8014d1:	8b 55 14             	mov    0x14(%ebp),%edx
  8014d4:	89 0a                	mov    %ecx,(%edx)
  8014d6:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8014dd:	8b 45 10             	mov    0x10(%ebp),%eax
  8014e0:	01 c2                	add    %eax,%edx
  8014e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8014e5:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  8014e7:	eb 03                	jmp    8014ec <strsplit+0x8f>
			string++;
  8014e9:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  8014ec:	8b 45 08             	mov    0x8(%ebp),%eax
  8014ef:	8a 00                	mov    (%eax),%al
  8014f1:	84 c0                	test   %al,%al
  8014f3:	74 8b                	je     801480 <strsplit+0x23>
  8014f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8014f8:	8a 00                	mov    (%eax),%al
  8014fa:	0f be c0             	movsbl %al,%eax
  8014fd:	50                   	push   %eax
  8014fe:	ff 75 0c             	pushl  0xc(%ebp)
  801501:	e8 25 fa ff ff       	call   800f2b <strchr>
  801506:	83 c4 08             	add    $0x8,%esp
  801509:	85 c0                	test   %eax,%eax
  80150b:	74 dc                	je     8014e9 <strsplit+0x8c>
			string++;
	}
  80150d:	e9 6e ff ff ff       	jmp    801480 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801512:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801513:	8b 45 14             	mov    0x14(%ebp),%eax
  801516:	8b 00                	mov    (%eax),%eax
  801518:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80151f:	8b 45 10             	mov    0x10(%ebp),%eax
  801522:	01 d0                	add    %edx,%eax
  801524:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  80152a:	b8 01 00 00 00       	mov    $0x1,%eax
}
  80152f:	c9                   	leave  
  801530:	c3                   	ret    

00801531 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801531:	55                   	push   %ebp
  801532:	89 e5                	mov    %esp,%ebp
  801534:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801537:	8b 45 08             	mov    0x8(%ebp),%eax
  80153a:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  80153d:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801544:	eb 4a                	jmp    801590 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801546:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801549:	8b 45 08             	mov    0x8(%ebp),%eax
  80154c:	01 c2                	add    %eax,%edx
  80154e:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801551:	8b 45 0c             	mov    0xc(%ebp),%eax
  801554:	01 c8                	add    %ecx,%eax
  801556:	8a 00                	mov    (%eax),%al
  801558:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  80155a:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80155d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801560:	01 d0                	add    %edx,%eax
  801562:	8a 00                	mov    (%eax),%al
  801564:	3c 40                	cmp    $0x40,%al
  801566:	7e 25                	jle    80158d <str2lower+0x5c>
  801568:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80156b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80156e:	01 d0                	add    %edx,%eax
  801570:	8a 00                	mov    (%eax),%al
  801572:	3c 5a                	cmp    $0x5a,%al
  801574:	7f 17                	jg     80158d <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801576:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801579:	8b 45 08             	mov    0x8(%ebp),%eax
  80157c:	01 d0                	add    %edx,%eax
  80157e:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801581:	8b 55 08             	mov    0x8(%ebp),%edx
  801584:	01 ca                	add    %ecx,%edx
  801586:	8a 12                	mov    (%edx),%dl
  801588:	83 c2 20             	add    $0x20,%edx
  80158b:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  80158d:	ff 45 fc             	incl   -0x4(%ebp)
  801590:	ff 75 0c             	pushl  0xc(%ebp)
  801593:	e8 01 f8 ff ff       	call   800d99 <strlen>
  801598:	83 c4 04             	add    $0x4,%esp
  80159b:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80159e:	7f a6                	jg     801546 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  8015a0:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8015a3:	c9                   	leave  
  8015a4:	c3                   	ret    

008015a5 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  8015a5:	55                   	push   %ebp
  8015a6:	89 e5                	mov    %esp,%ebp
  8015a8:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  8015ab:	a1 10 40 80 00       	mov    0x804010,%eax
  8015b0:	85 c0                	test   %eax,%eax
  8015b2:	74 2d                	je     8015e1 <uheap_init+0x3c>
	{
		buddy_init();
  8015b4:	e8 38 0d 00 00       	call   8022f1 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  8015b9:	e8 e2 0b 00 00       	call   8021a0 <sys_get_uheap_strategy>
  8015be:	a3 b8 40 98 00       	mov    %eax,0x9840b8
		uheapPageAllocStart = USER_HEAP_START;
  8015c3:	c7 05 a0 41 a0 00 00 	movl   $0x80000000,0xa041a0
  8015ca:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  8015cd:	c7 05 d4 40 a0 00 00 	movl   $0x80000000,0xa040d4
  8015d4:	00 00 80 
		__firstTimeFlag = 0;
  8015d7:	c7 05 10 40 80 00 00 	movl   $0x0,0x804010
  8015de:	00 00 00 
	}
}
  8015e1:	90                   	nop
  8015e2:	c9                   	leave  
  8015e3:	c3                   	ret    

008015e4 <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  8015e4:	55                   	push   %ebp
  8015e5:	89 e5                	mov    %esp,%ebp
  8015e7:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  8015ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8015ed:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  8015f0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8015f3:	05 00 00 00 80       	add    $0x80000000,%eax
  8015f8:	c1 e8 0c             	shr    $0xc,%eax
  8015fb:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  8015fe:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801601:	c9                   	leave  
  801602:	c3                   	ret    

00801603 <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  801603:	55                   	push   %ebp
  801604:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  801606:	8b 45 08             	mov    0x8(%ebp),%eax
  801609:	05 00 00 08 00       	add    $0x80000,%eax
  80160e:	c1 e0 0c             	shl    $0xc,%eax
}
  801611:	5d                   	pop    %ebp
  801612:	c3                   	ret    

00801613 <uremgap>:

void uremgap(uint32 curgap)
{
  801613:	55                   	push   %ebp
  801614:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  801616:	8b 45 08             	mov    0x8(%ebp),%eax
  801619:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801620:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801625:	74 1d                	je     801644 <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  801627:	8b 45 08             	mov    0x8(%ebp),%eax
  80162a:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801631:	8b 55 08             	mov    0x8(%ebp),%edx
  801634:	8b 14 95 a0 40 90 00 	mov    0x9040a0(,%edx,4),%edx
  80163b:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)
  801642:	eb 0f                	jmp    801653 <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  801644:	8b 45 08             	mov    0x8(%ebp),%eax
  801647:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  80164e:	a3 0c 40 80 00       	mov    %eax,0x80400c

    if (uprev[curgap] != UMAXXING)
  801653:	8b 45 08             	mov    0x8(%ebp),%eax
  801656:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  80165d:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801662:	74 1d                	je     801681 <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  801664:	8b 45 08             	mov    0x8(%ebp),%eax
  801667:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  80166e:	8b 55 08             	mov    0x8(%ebp),%edx
  801671:	8b 14 95 80 40 88 00 	mov    0x884080(,%edx,4),%edx
  801678:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
  80167f:	eb 0f                	jmp    801690 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  801681:	8b 45 08             	mov    0x8(%ebp),%eax
  801684:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  80168b:	a3 08 40 80 00       	mov    %eax,0x804008

    unext[curgap] = UMAXXING;
  801690:	8b 45 08             	mov    0x8(%ebp),%eax
  801693:	c7 04 85 80 40 88 00 	movl   $0xa0000000,0x884080(,%eax,4)
  80169a:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  80169e:	8b 45 08             	mov    0x8(%ebp),%eax
  8016a1:	c7 04 85 a0 40 90 00 	movl   $0xa0000000,0x9040a0(,%eax,4)
  8016a8:	00 00 00 a0 
}
  8016ac:	90                   	nop
  8016ad:	5d                   	pop    %ebp
  8016ae:	c3                   	ret    

008016af <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  8016af:	55                   	push   %ebp
  8016b0:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  8016b2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016b5:	8b 55 08             	mov    0x8(%ebp),%edx
  8016b8:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)

    if (idxafter == UMAXXING)
  8016bf:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  8016c6:	75 1a                	jne    8016e2 <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  8016c8:	8b 15 08 40 80 00    	mov    0x804008,%edx
  8016ce:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016d1:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
        UFirstGap = curgap;
  8016d8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016db:	a3 08 40 80 00       	mov    %eax,0x804008
  8016e0:	eb 21                	jmp    801703 <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  8016e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8016e5:	8b 14 85 80 40 88 00 	mov    0x884080(,%eax,4),%edx
  8016ec:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016ef:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
        unext[idxafter] = curgap;
  8016f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8016f9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016fc:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  801703:	8b 45 0c             	mov    0xc(%ebp),%eax
  801706:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  80170d:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801712:	74 16                	je     80172a <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  801714:	8b 45 0c             	mov    0xc(%ebp),%eax
  801717:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  80171e:	8b 55 0c             	mov    0xc(%ebp),%edx
  801721:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)
    else
        ULastGap = curgap;
}
  801728:	eb 08                	jmp    801732 <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  80172a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80172d:	a3 0c 40 80 00       	mov    %eax,0x80400c
}
  801732:	90                   	nop
  801733:	5d                   	pop    %ebp
  801734:	c3                   	ret    

00801735 <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  801735:	55                   	push   %ebp
  801736:	89 e5                	mov    %esp,%ebp
  801738:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  80173b:	83 ec 0c             	sub    $0xc,%esp
  80173e:	68 00 10 00 00       	push   $0x1000
  801743:	e8 6a 00 00 00       	call   8017b2 <malloc>
  801748:	83 c4 10             	add    $0x10,%esp
  80174b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  80174e:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801752:	75 07                	jne    80175b <create_buddy_space+0x26>
  801754:	b8 00 00 00 00       	mov    $0x0,%eax
  801759:	eb 22                	jmp    80177d <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  80175b:	83 ec 0c             	sub    $0xc,%esp
  80175e:	ff 75 f4             	pushl  -0xc(%ebp)
  801761:	e8 7e fe ff ff       	call   8015e4 <ugetindex>
  801766:	83 c4 10             	add    $0x10,%esp
  801769:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  80176c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80176f:	c7 04 85 c0 40 98 00 	movl   $0x1,0x9840c0(,%eax,4)
  801776:	01 00 00 00 
	return va;
  80177a:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  80177d:	c9                   	leave  
  80177e:	c3                   	ret    

0080177f <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  80177f:	55                   	push   %ebp
  801780:	89 e5                	mov    %esp,%ebp
  801782:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  801785:	ff 75 08             	pushl  0x8(%ebp)
  801788:	e8 57 fe ff ff       	call   8015e4 <ugetindex>
  80178d:	83 c4 04             	add    $0x4,%esp
  801790:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  801793:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801796:	c7 04 85 c0 40 98 00 	movl   $0x0,0x9840c0(,%eax,4)
  80179d:	00 00 00 00 
	free(va);
  8017a1:	83 ec 0c             	sub    $0xc,%esp
  8017a4:	ff 75 08             	pushl  0x8(%ebp)
  8017a7:	e8 4c 02 00 00       	call   8019f8 <free>
  8017ac:	83 c4 10             	add    $0x10,%esp
}
  8017af:	90                   	nop
  8017b0:	c9                   	leave  
  8017b1:	c3                   	ret    

008017b2 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  8017b2:	55                   	push   %ebp
  8017b3:	89 e5                	mov    %esp,%ebp
  8017b5:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8017b8:	e8 e8 fd ff ff       	call   8015a5 <uheap_init>
	if (size == 0) return NULL ;
  8017bd:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8017c1:	75 0a                	jne    8017cd <malloc+0x1b>
  8017c3:	b8 00 00 00 00       	mov    $0x0,%eax
  8017c8:	e9 29 02 00 00       	jmp    8019f6 <malloc+0x244>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  8017cd:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  8017d4:	77 13                	ja     8017e9 <malloc+0x37>
  8017d6:	83 ec 0c             	sub    $0xc,%esp
  8017d9:	ff 75 08             	pushl  0x8(%ebp)
  8017dc:	e8 ca 0b 00 00       	call   8023ab <alloc_block>
  8017e1:	83 c4 10             	add    $0x10,%esp
  8017e4:	e9 0d 02 00 00       	jmp    8019f6 <malloc+0x244>
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  8017e9:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  8017f0:	76 0a                	jbe    8017fc <malloc+0x4a>
  8017f2:	b8 00 00 00 00       	mov    $0x0,%eax
  8017f7:	e9 fa 01 00 00       	jmp    8019f6 <malloc+0x244>
	size = ROUNDUP(size, PAGE_SIZE);
  8017fc:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  801803:	8b 55 08             	mov    0x8(%ebp),%edx
  801806:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801809:	01 d0                	add    %edx,%eax
  80180b:	48                   	dec    %eax
  80180c:	89 45 e8             	mov    %eax,-0x18(%ebp)
  80180f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801812:	ba 00 00 00 00       	mov    $0x0,%edx
  801817:	f7 75 ec             	divl   -0x14(%ebp)
  80181a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80181d:	29 d0                	sub    %edx,%eax
  80181f:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 cur, mx = UMAXXING;
  801822:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801829:	a1 08 40 80 00       	mov    0x804008,%eax
  80182e:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801831:	eb 4b                	jmp    80187e <malloc+0xcc>
	{
		if(usz[cur] == size){
  801833:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801836:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  80183d:	3b 45 08             	cmp    0x8(%ebp),%eax
  801840:	75 08                	jne    80184a <malloc+0x98>
			mx = cur;
  801842:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801845:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  801848:	eb 3d                	jmp    801887 <malloc+0xd5>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  80184a:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801851:	74 18                	je     80186b <malloc+0xb9>
  801853:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801856:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  80185d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801860:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801867:	39 c2                	cmp    %eax,%edx
  801869:	73 06                	jae    801871 <malloc+0xbf>
  80186b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80186e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	size = ROUNDUP(size, PAGE_SIZE);
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801871:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801874:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  80187b:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80187e:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801885:	75 ac                	jne    801833 <malloc+0x81>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  801887:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  80188e:	0f 84 a3 00 00 00    	je     801937 <malloc+0x185>
  801894:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801897:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  80189e:	3b 45 08             	cmp    0x8(%ebp),%eax
  8018a1:	0f 86 90 00 00 00    	jbe    801937 <malloc+0x185>
		uint32 ret = ugetaddr(mx);
  8018a7:	83 ec 0c             	sub    $0xc,%esp
  8018aa:	ff 75 f0             	pushl  -0x10(%ebp)
  8018ad:	e8 51 fd ff ff       	call   801603 <ugetaddr>
  8018b2:	83 c4 10             	add    $0x10,%esp
  8018b5:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  8018b8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018bb:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  8018c2:	2b 45 08             	sub    0x8(%ebp),%eax
  8018c5:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  8018c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8018cb:	c1 e8 0c             	shr    $0xc,%eax
  8018ce:	89 c2                	mov    %eax,%edx
  8018d0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018d3:	01 d0                	add    %edx,%eax
  8018d5:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  8018d8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018db:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  8018e2:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  8018e5:	83 ec 0c             	sub    $0xc,%esp
  8018e8:	ff 75 f0             	pushl  -0x10(%ebp)
  8018eb:	e8 23 fd ff ff       	call   801613 <uremgap>
  8018f0:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  8018f3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018f6:	8b 55 08             	mov    0x8(%ebp),%edx
  8018f9:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		usz[newadd] = newsz;
  801900:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801903:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801906:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		uaddgap(prv, newadd);
  80190d:	83 ec 08             	sub    $0x8,%esp
  801910:	ff 75 dc             	pushl  -0x24(%ebp)
  801913:	ff 75 d8             	pushl  -0x28(%ebp)
  801916:	e8 94 fd ff ff       	call   8016af <uaddgap>
  80191b:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  80191e:	83 ec 08             	sub    $0x8,%esp
  801921:	ff 75 08             	pushl  0x8(%ebp)
  801924:	ff 75 e4             	pushl  -0x1c(%ebp)
  801927:	e8 a9 09 00 00       	call   8022d5 <sys_allocate_user_mem>
  80192c:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  80192f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801932:	e9 bf 00 00 00       	jmp    8019f6 <malloc+0x244>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  801937:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  80193e:	74 51                	je     801991 <malloc+0x1df>
  801940:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801943:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  80194a:	3b 45 08             	cmp    0x8(%ebp),%eax
  80194d:	75 42                	jne    801991 <malloc+0x1df>
		uint32 ret = ugetaddr(mx);
  80194f:	83 ec 0c             	sub    $0xc,%esp
  801952:	ff 75 f0             	pushl  -0x10(%ebp)
  801955:	e8 a9 fc ff ff       	call   801603 <ugetaddr>
  80195a:	83 c4 10             	add    $0x10,%esp
  80195d:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  801960:	83 ec 0c             	sub    $0xc,%esp
  801963:	ff 75 f0             	pushl  -0x10(%ebp)
  801966:	e8 a8 fc ff ff       	call   801613 <uremgap>
  80196b:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  80196e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801971:	8b 55 08             	mov    0x8(%ebp),%edx
  801974:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		sys_allocate_user_mem(ret, size);
  80197b:	83 ec 08             	sub    $0x8,%esp
  80197e:	ff 75 08             	pushl  0x8(%ebp)
  801981:	ff 75 d4             	pushl  -0x2c(%ebp)
  801984:	e8 4c 09 00 00       	call   8022d5 <sys_allocate_user_mem>
  801989:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  80198c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80198f:	eb 65                	jmp    8019f6 <malloc+0x244>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  801991:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  801996:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  80199b:	29 c2                	sub    %eax,%edx
  80199d:	89 d0                	mov    %edx,%eax
  80199f:	3b 45 08             	cmp    0x8(%ebp),%eax
  8019a2:	73 07                	jae    8019ab <malloc+0x1f9>
  8019a4:	b8 00 00 00 00       	mov    $0x0,%eax
  8019a9:	eb 4b                	jmp    8019f6 <malloc+0x244>
		uint32 ret = uheapPageAllocBreak;
  8019ab:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  8019b0:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  8019b3:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8019b6:	83 ec 0c             	sub    $0xc,%esp
  8019b9:	50                   	push   %eax
  8019ba:	e8 25 fc ff ff       	call   8015e4 <ugetindex>
  8019bf:	83 c4 10             	add    $0x10,%esp
  8019c2:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  8019c5:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8019c8:	8b 55 08             	mov    0x8(%ebp),%edx
  8019cb:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		uheapPageAllocBreak += size;
  8019d2:	8b 15 d4 40 a0 00    	mov    0xa040d4,%edx
  8019d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8019db:	01 d0                	add    %edx,%eax
  8019dd:	a3 d4 40 a0 00       	mov    %eax,0xa040d4
		sys_allocate_user_mem(ret, size);
  8019e2:	83 ec 08             	sub    $0x8,%esp
  8019e5:	ff 75 08             	pushl  0x8(%ebp)
  8019e8:	ff 75 d0             	pushl  -0x30(%ebp)
  8019eb:	e8 e5 08 00 00       	call   8022d5 <sys_allocate_user_mem>
  8019f0:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8019f3:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  8019f6:	c9                   	leave  
  8019f7:	c3                   	ret    

008019f8 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  8019f8:	55                   	push   %ebp
  8019f9:	89 e5                	mov    %esp,%ebp
  8019fb:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  8019fe:	8b 45 08             	mov    0x8(%ebp),%eax
  801a01:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801a04:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801a07:	85 c0                	test   %eax,%eax
  801a09:	0f 89 fd 01 00 00    	jns    801c0c <free+0x214>
  801a0f:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  801a14:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  801a17:	0f 83 ef 01 00 00    	jae    801c0c <free+0x214>
  801a1d:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801a21:	0f 84 e5 01 00 00    	je     801c0c <free+0x214>
	uint32 index = ugetindex((void*)va);
  801a27:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801a2a:	50                   	push   %eax
  801a2b:	e8 b4 fb ff ff       	call   8015e4 <ugetindex>
  801a30:	83 c4 04             	add    $0x4,%esp
  801a33:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  801a36:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a39:	8b 04 85 c0 40 98 00 	mov    0x9840c0(,%eax,4),%eax
  801a40:	85 c0                	test   %eax,%eax
  801a42:	74 13                	je     801a57 <free+0x5f>
		free_block(virtual_address);
  801a44:	83 ec 0c             	sub    $0xc,%esp
  801a47:	ff 75 08             	pushl  0x8(%ebp)
  801a4a:	e8 12 0e 00 00       	call   802861 <free_block>
  801a4f:	83 c4 10             	add    $0x10,%esp
		return;
  801a52:	e9 b9 01 00 00       	jmp    801c10 <free+0x218>
	}
	uint32 size = usz[index];
  801a57:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a5a:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801a61:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  801a64:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a67:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  801a6a:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801a71:	a1 08 40 80 00       	mov    0x804008,%eax
  801a76:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801a79:	eb 1b                	jmp    801a96 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  801a7b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a7e:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801a81:	73 1e                	jae    801aa1 <free+0xa9>
  801a83:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a86:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  801a89:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a8c:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801a93:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801a96:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801a9d:	75 dc                	jne    801a7b <free+0x83>
  801a9f:	eb 01                	jmp    801aa2 <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  801aa1:	90                   	nop
	}
	uaddgap(insertidx, cur);
  801aa2:	83 ec 08             	sub    $0x8,%esp
  801aa5:	ff 75 e0             	pushl  -0x20(%ebp)
  801aa8:	ff 75 f0             	pushl  -0x10(%ebp)
  801aab:	e8 ff fb ff ff       	call   8016af <uaddgap>
  801ab0:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  801ab3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ab6:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801abd:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  801ac0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ac3:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801aca:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  801acd:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  801ad4:	74 55                	je     801b2b <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  801ad6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ad9:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801ae0:	c1 e8 0c             	shr    $0xc,%eax
  801ae3:	89 c2                	mov    %eax,%edx
  801ae5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801ae8:	01 d0                	add    %edx,%eax
  801aea:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801aed:	75 3c                	jne    801b2b <free+0x133>
			usz[cur] += usz[nxt];
  801aef:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801af2:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  801af9:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801afc:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801b03:	01 c2                	add    %eax,%edx
  801b05:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b08:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
			usz[nxt] = 0;
  801b0f:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801b12:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  801b19:	00 00 00 00 
			uremgap(nxt);
  801b1d:	83 ec 0c             	sub    $0xc,%esp
  801b20:	ff 75 dc             	pushl  -0x24(%ebp)
  801b23:	e8 eb fa ff ff       	call   801613 <uremgap>
  801b28:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  801b2b:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  801b32:	74 5b                	je     801b8f <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  801b34:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b37:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801b3e:	c1 e8 0c             	shr    $0xc,%eax
  801b41:	89 c2                	mov    %eax,%edx
  801b43:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b46:	01 d0                	add    %edx,%eax
  801b48:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801b4b:	75 42                	jne    801b8f <free+0x197>
			usz[prv] += usz[cur];
  801b4d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b50:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  801b57:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b5a:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801b61:	01 c2                	add    %eax,%edx
  801b63:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b66:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
			usz[cur] = 0;
  801b6d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b70:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  801b77:	00 00 00 00 
			uremgap(cur);
  801b7b:	83 ec 0c             	sub    $0xc,%esp
  801b7e:	ff 75 e0             	pushl  -0x20(%ebp)
  801b81:	e8 8d fa ff ff       	call   801613 <uremgap>
  801b86:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  801b89:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b8c:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  801b8f:	83 ec 08             	sub    $0x8,%esp
  801b92:	ff 75 e4             	pushl  -0x1c(%ebp)
  801b95:	ff 75 ec             	pushl  -0x14(%ebp)
  801b98:	e8 1c 07 00 00       	call   8022b9 <sys_free_user_mem>
  801b9d:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  801ba0:	eb 5c                	jmp    801bfe <free+0x206>
		uint32 tmp = ULastGap;
  801ba2:	a1 0c 40 80 00       	mov    0x80400c,%eax
  801ba7:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  801baa:	83 ec 0c             	sub    $0xc,%esp
  801bad:	ff 75 d4             	pushl  -0x2c(%ebp)
  801bb0:	e8 4e fa ff ff       	call   801603 <ugetaddr>
  801bb5:	83 c4 10             	add    $0x10,%esp
  801bb8:	89 c2                	mov    %eax,%edx
  801bba:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801bbd:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801bc4:	01 c2                	add    %eax,%edx
  801bc6:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  801bcb:	39 c2                	cmp    %eax,%edx
  801bcd:	75 40                	jne    801c0f <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  801bcf:	83 ec 0c             	sub    $0xc,%esp
  801bd2:	ff 75 d4             	pushl  -0x2c(%ebp)
  801bd5:	e8 29 fa ff ff       	call   801603 <ugetaddr>
  801bda:	83 c4 10             	add    $0x10,%esp
  801bdd:	a3 d4 40 a0 00       	mov    %eax,0xa040d4
		uremgap(tmp);
  801be2:	83 ec 0c             	sub    $0xc,%esp
  801be5:	ff 75 d4             	pushl  -0x2c(%ebp)
  801be8:	e8 26 fa ff ff       	call   801613 <uremgap>
  801bed:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  801bf0:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801bf3:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  801bfa:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  801bfe:	a1 0c 40 80 00       	mov    0x80400c,%eax
  801c03:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801c08:	75 98                	jne    801ba2 <free+0x1aa>
  801c0a:	eb 04                	jmp    801c10 <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801c0c:	90                   	nop
  801c0d:	eb 01                	jmp    801c10 <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  801c0f:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  801c10:	c9                   	leave  
  801c11:	c3                   	ret    

00801c12 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  801c12:	55                   	push   %ebp
  801c13:	89 e5                	mov    %esp,%ebp
  801c15:	83 ec 38             	sub    $0x38,%esp
  801c18:	8b 45 10             	mov    0x10(%ebp),%eax
  801c1b:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801c1e:	e8 82 f9 ff ff       	call   8015a5 <uheap_init>
	if (size == 0) return NULL ;
  801c23:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801c27:	75 0a                	jne    801c33 <smalloc+0x21>
  801c29:	b8 00 00 00 00       	mov    $0x0,%eax
  801c2e:	e9 87 00 00 00       	jmp    801cba <smalloc+0xa8>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  801c33:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  801c3a:	8b 55 0c             	mov    0xc(%ebp),%edx
  801c3d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c40:	01 d0                	add    %edx,%eax
  801c42:	48                   	dec    %eax
  801c43:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801c46:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c49:	ba 00 00 00 00       	mov    $0x0,%edx
  801c4e:	f7 75 f4             	divl   -0xc(%ebp)
  801c51:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c54:	29 d0                	sub    %edx,%eax
  801c56:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  801c59:	83 ec 0c             	sub    $0xc,%esp
  801c5c:	ff 75 ec             	pushl  -0x14(%ebp)
  801c5f:	e8 4e fb ff ff       	call   8017b2 <malloc>
  801c64:	83 c4 10             	add    $0x10,%esp
  801c67:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  801c6a:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801c6e:	75 07                	jne    801c77 <smalloc+0x65>
  801c70:	b8 00 00 00 00       	mov    $0x0,%eax
  801c75:	eb 43                	jmp    801cba <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  801c77:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  801c7b:	ff 75 e8             	pushl  -0x18(%ebp)
  801c7e:	50                   	push   %eax
  801c7f:	ff 75 0c             	pushl  0xc(%ebp)
  801c82:	ff 75 08             	pushl  0x8(%ebp)
  801c85:	e8 eb 02 00 00       	call   801f75 <sys_create_shared_object>
  801c8a:	83 c4 10             	add    $0x10,%esp
  801c8d:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  801c90:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  801c94:	74 0c                	je     801ca2 <smalloc+0x90>
  801c96:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  801c9a:	74 06                	je     801ca2 <smalloc+0x90>
  801c9c:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  801ca0:	75 15                	jne    801cb7 <smalloc+0xa5>
		free(va);
  801ca2:	83 ec 0c             	sub    $0xc,%esp
  801ca5:	ff 75 e8             	pushl  -0x18(%ebp)
  801ca8:	e8 4b fd ff ff       	call   8019f8 <free>
  801cad:	83 c4 10             	add    $0x10,%esp
		return NULL;
  801cb0:	b8 00 00 00 00       	mov    $0x0,%eax
  801cb5:	eb 03                	jmp    801cba <smalloc+0xa8>
	}
	return va;
  801cb7:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  801cba:	c9                   	leave  
  801cbb:	c3                   	ret    

00801cbc <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  801cbc:	55                   	push   %ebp
  801cbd:	89 e5                	mov    %esp,%ebp
  801cbf:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801cc2:	e8 de f8 ff ff       	call   8015a5 <uheap_init>
	//==============================================================
	int size = 0;
  801cc7:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  801cce:	8b 45 08             	mov    0x8(%ebp),%eax
  801cd1:	83 ec 04             	sub    $0x4,%esp
  801cd4:	8d 55 e0             	lea    -0x20(%ebp),%edx
  801cd7:	52                   	push   %edx
  801cd8:	ff 75 0c             	pushl  0xc(%ebp)
  801cdb:	50                   	push   %eax
  801cdc:	e8 be 02 00 00       	call   801f9f <sys_get_share_info>
  801ce1:	83 c4 10             	add    $0x10,%esp
  801ce4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  801ce7:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  801ceb:	75 07                	jne    801cf4 <sget+0x38>
  801ced:	b8 00 00 00 00       	mov    $0x0,%eax
  801cf2:	eb 6b                	jmp    801d5f <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  801cf4:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  801cfb:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801cfe:	89 c2                	mov    %eax,%edx
  801d00:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d03:	01 d0                	add    %edx,%eax
  801d05:	48                   	dec    %eax
  801d06:	89 45 ec             	mov    %eax,-0x14(%ebp)
  801d09:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801d0c:	ba 00 00 00 00       	mov    $0x0,%edx
  801d11:	f7 75 f0             	divl   -0x10(%ebp)
  801d14:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801d17:	29 d0                	sub    %edx,%eax
  801d19:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  801d1c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801d1f:	83 ec 0c             	sub    $0xc,%esp
  801d22:	50                   	push   %eax
  801d23:	e8 8a fa ff ff       	call   8017b2 <malloc>
  801d28:	83 c4 10             	add    $0x10,%esp
  801d2b:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  801d2e:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801d32:	75 07                	jne    801d3b <sget+0x7f>
  801d34:	b8 00 00 00 00       	mov    $0x0,%eax
  801d39:	eb 24                	jmp    801d5f <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  801d3b:	83 ec 08             	sub    $0x8,%esp
  801d3e:	ff 75 e8             	pushl  -0x18(%ebp)
  801d41:	ff 75 f4             	pushl  -0xc(%ebp)
  801d44:	e8 74 02 00 00       	call   801fbd <sys_get_shared_object>
  801d49:	83 c4 10             	add    $0x10,%esp
  801d4c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  801d4f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801d53:	75 05                	jne    801d5a <sget+0x9e>
  801d55:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d58:	eb 05                	jmp    801d5f <sget+0xa3>
	else return NULL;
  801d5a:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801d5f:	c9                   	leave  
  801d60:	c3                   	ret    

00801d61 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  801d61:	55                   	push   %ebp
  801d62:	89 e5                	mov    %esp,%ebp
  801d64:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  801d67:	83 ec 04             	sub    $0x4,%esp
  801d6a:	68 3c 35 80 00       	push   $0x80353c
  801d6f:	68 0b 01 00 00       	push   $0x10b
  801d74:	68 60 35 80 00       	push   $0x803560
  801d79:	e8 61 0d 00 00       	call   802adf <_panic>

00801d7e <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801d7e:	55                   	push   %ebp
  801d7f:	89 e5                	mov    %esp,%ebp
  801d81:	57                   	push   %edi
  801d82:	56                   	push   %esi
  801d83:	53                   	push   %ebx
  801d84:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801d87:	8b 45 08             	mov    0x8(%ebp),%eax
  801d8a:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d8d:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801d90:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801d93:	8b 7d 18             	mov    0x18(%ebp),%edi
  801d96:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801d99:	cd 30                	int    $0x30
  801d9b:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801d9e:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801da1:	83 c4 10             	add    $0x10,%esp
  801da4:	5b                   	pop    %ebx
  801da5:	5e                   	pop    %esi
  801da6:	5f                   	pop    %edi
  801da7:	5d                   	pop    %ebp
  801da8:	c3                   	ret    

00801da9 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801da9:	55                   	push   %ebp
  801daa:	89 e5                	mov    %esp,%ebp
  801dac:	83 ec 04             	sub    $0x4,%esp
  801daf:	8b 45 10             	mov    0x10(%ebp),%eax
  801db2:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801db5:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801db8:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801dbc:	8b 45 08             	mov    0x8(%ebp),%eax
  801dbf:	6a 00                	push   $0x0
  801dc1:	51                   	push   %ecx
  801dc2:	52                   	push   %edx
  801dc3:	ff 75 0c             	pushl  0xc(%ebp)
  801dc6:	50                   	push   %eax
  801dc7:	6a 00                	push   $0x0
  801dc9:	e8 b0 ff ff ff       	call   801d7e <syscall>
  801dce:	83 c4 18             	add    $0x18,%esp
}
  801dd1:	90                   	nop
  801dd2:	c9                   	leave  
  801dd3:	c3                   	ret    

00801dd4 <sys_cgetc>:

int
sys_cgetc(void)
{
  801dd4:	55                   	push   %ebp
  801dd5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801dd7:	6a 00                	push   $0x0
  801dd9:	6a 00                	push   $0x0
  801ddb:	6a 00                	push   $0x0
  801ddd:	6a 00                	push   $0x0
  801ddf:	6a 00                	push   $0x0
  801de1:	6a 02                	push   $0x2
  801de3:	e8 96 ff ff ff       	call   801d7e <syscall>
  801de8:	83 c4 18             	add    $0x18,%esp
}
  801deb:	c9                   	leave  
  801dec:	c3                   	ret    

00801ded <sys_lock_cons>:

void sys_lock_cons(void)
{
  801ded:	55                   	push   %ebp
  801dee:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801df0:	6a 00                	push   $0x0
  801df2:	6a 00                	push   $0x0
  801df4:	6a 00                	push   $0x0
  801df6:	6a 00                	push   $0x0
  801df8:	6a 00                	push   $0x0
  801dfa:	6a 03                	push   $0x3
  801dfc:	e8 7d ff ff ff       	call   801d7e <syscall>
  801e01:	83 c4 18             	add    $0x18,%esp
}
  801e04:	90                   	nop
  801e05:	c9                   	leave  
  801e06:	c3                   	ret    

00801e07 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801e07:	55                   	push   %ebp
  801e08:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801e0a:	6a 00                	push   $0x0
  801e0c:	6a 00                	push   $0x0
  801e0e:	6a 00                	push   $0x0
  801e10:	6a 00                	push   $0x0
  801e12:	6a 00                	push   $0x0
  801e14:	6a 04                	push   $0x4
  801e16:	e8 63 ff ff ff       	call   801d7e <syscall>
  801e1b:	83 c4 18             	add    $0x18,%esp
}
  801e1e:	90                   	nop
  801e1f:	c9                   	leave  
  801e20:	c3                   	ret    

00801e21 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801e21:	55                   	push   %ebp
  801e22:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801e24:	8b 55 0c             	mov    0xc(%ebp),%edx
  801e27:	8b 45 08             	mov    0x8(%ebp),%eax
  801e2a:	6a 00                	push   $0x0
  801e2c:	6a 00                	push   $0x0
  801e2e:	6a 00                	push   $0x0
  801e30:	52                   	push   %edx
  801e31:	50                   	push   %eax
  801e32:	6a 08                	push   $0x8
  801e34:	e8 45 ff ff ff       	call   801d7e <syscall>
  801e39:	83 c4 18             	add    $0x18,%esp
}
  801e3c:	c9                   	leave  
  801e3d:	c3                   	ret    

00801e3e <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801e3e:	55                   	push   %ebp
  801e3f:	89 e5                	mov    %esp,%ebp
  801e41:	56                   	push   %esi
  801e42:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801e43:	8b 75 18             	mov    0x18(%ebp),%esi
  801e46:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801e49:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801e4c:	8b 55 0c             	mov    0xc(%ebp),%edx
  801e4f:	8b 45 08             	mov    0x8(%ebp),%eax
  801e52:	56                   	push   %esi
  801e53:	53                   	push   %ebx
  801e54:	51                   	push   %ecx
  801e55:	52                   	push   %edx
  801e56:	50                   	push   %eax
  801e57:	6a 09                	push   $0x9
  801e59:	e8 20 ff ff ff       	call   801d7e <syscall>
  801e5e:	83 c4 18             	add    $0x18,%esp
}
  801e61:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801e64:	5b                   	pop    %ebx
  801e65:	5e                   	pop    %esi
  801e66:	5d                   	pop    %ebp
  801e67:	c3                   	ret    

00801e68 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801e68:	55                   	push   %ebp
  801e69:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801e6b:	6a 00                	push   $0x0
  801e6d:	6a 00                	push   $0x0
  801e6f:	6a 00                	push   $0x0
  801e71:	6a 00                	push   $0x0
  801e73:	ff 75 08             	pushl  0x8(%ebp)
  801e76:	6a 0a                	push   $0xa
  801e78:	e8 01 ff ff ff       	call   801d7e <syscall>
  801e7d:	83 c4 18             	add    $0x18,%esp
}
  801e80:	c9                   	leave  
  801e81:	c3                   	ret    

00801e82 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801e82:	55                   	push   %ebp
  801e83:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801e85:	6a 00                	push   $0x0
  801e87:	6a 00                	push   $0x0
  801e89:	6a 00                	push   $0x0
  801e8b:	ff 75 0c             	pushl  0xc(%ebp)
  801e8e:	ff 75 08             	pushl  0x8(%ebp)
  801e91:	6a 0b                	push   $0xb
  801e93:	e8 e6 fe ff ff       	call   801d7e <syscall>
  801e98:	83 c4 18             	add    $0x18,%esp
}
  801e9b:	c9                   	leave  
  801e9c:	c3                   	ret    

00801e9d <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801e9d:	55                   	push   %ebp
  801e9e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801ea0:	6a 00                	push   $0x0
  801ea2:	6a 00                	push   $0x0
  801ea4:	6a 00                	push   $0x0
  801ea6:	6a 00                	push   $0x0
  801ea8:	6a 00                	push   $0x0
  801eaa:	6a 0c                	push   $0xc
  801eac:	e8 cd fe ff ff       	call   801d7e <syscall>
  801eb1:	83 c4 18             	add    $0x18,%esp
}
  801eb4:	c9                   	leave  
  801eb5:	c3                   	ret    

00801eb6 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801eb6:	55                   	push   %ebp
  801eb7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801eb9:	6a 00                	push   $0x0
  801ebb:	6a 00                	push   $0x0
  801ebd:	6a 00                	push   $0x0
  801ebf:	6a 00                	push   $0x0
  801ec1:	6a 00                	push   $0x0
  801ec3:	6a 0d                	push   $0xd
  801ec5:	e8 b4 fe ff ff       	call   801d7e <syscall>
  801eca:	83 c4 18             	add    $0x18,%esp
}
  801ecd:	c9                   	leave  
  801ece:	c3                   	ret    

00801ecf <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801ecf:	55                   	push   %ebp
  801ed0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801ed2:	6a 00                	push   $0x0
  801ed4:	6a 00                	push   $0x0
  801ed6:	6a 00                	push   $0x0
  801ed8:	6a 00                	push   $0x0
  801eda:	6a 00                	push   $0x0
  801edc:	6a 0e                	push   $0xe
  801ede:	e8 9b fe ff ff       	call   801d7e <syscall>
  801ee3:	83 c4 18             	add    $0x18,%esp
}
  801ee6:	c9                   	leave  
  801ee7:	c3                   	ret    

00801ee8 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801ee8:	55                   	push   %ebp
  801ee9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801eeb:	6a 00                	push   $0x0
  801eed:	6a 00                	push   $0x0
  801eef:	6a 00                	push   $0x0
  801ef1:	6a 00                	push   $0x0
  801ef3:	6a 00                	push   $0x0
  801ef5:	6a 0f                	push   $0xf
  801ef7:	e8 82 fe ff ff       	call   801d7e <syscall>
  801efc:	83 c4 18             	add    $0x18,%esp
}
  801eff:	c9                   	leave  
  801f00:	c3                   	ret    

00801f01 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801f01:	55                   	push   %ebp
  801f02:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801f04:	6a 00                	push   $0x0
  801f06:	6a 00                	push   $0x0
  801f08:	6a 00                	push   $0x0
  801f0a:	6a 00                	push   $0x0
  801f0c:	ff 75 08             	pushl  0x8(%ebp)
  801f0f:	6a 10                	push   $0x10
  801f11:	e8 68 fe ff ff       	call   801d7e <syscall>
  801f16:	83 c4 18             	add    $0x18,%esp
}
  801f19:	c9                   	leave  
  801f1a:	c3                   	ret    

00801f1b <sys_scarce_memory>:

void sys_scarce_memory()
{
  801f1b:	55                   	push   %ebp
  801f1c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801f1e:	6a 00                	push   $0x0
  801f20:	6a 00                	push   $0x0
  801f22:	6a 00                	push   $0x0
  801f24:	6a 00                	push   $0x0
  801f26:	6a 00                	push   $0x0
  801f28:	6a 11                	push   $0x11
  801f2a:	e8 4f fe ff ff       	call   801d7e <syscall>
  801f2f:	83 c4 18             	add    $0x18,%esp
}
  801f32:	90                   	nop
  801f33:	c9                   	leave  
  801f34:	c3                   	ret    

00801f35 <sys_cputc>:

void
sys_cputc(const char c)
{
  801f35:	55                   	push   %ebp
  801f36:	89 e5                	mov    %esp,%ebp
  801f38:	83 ec 04             	sub    $0x4,%esp
  801f3b:	8b 45 08             	mov    0x8(%ebp),%eax
  801f3e:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801f41:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801f45:	6a 00                	push   $0x0
  801f47:	6a 00                	push   $0x0
  801f49:	6a 00                	push   $0x0
  801f4b:	6a 00                	push   $0x0
  801f4d:	50                   	push   %eax
  801f4e:	6a 01                	push   $0x1
  801f50:	e8 29 fe ff ff       	call   801d7e <syscall>
  801f55:	83 c4 18             	add    $0x18,%esp
}
  801f58:	90                   	nop
  801f59:	c9                   	leave  
  801f5a:	c3                   	ret    

00801f5b <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801f5b:	55                   	push   %ebp
  801f5c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801f5e:	6a 00                	push   $0x0
  801f60:	6a 00                	push   $0x0
  801f62:	6a 00                	push   $0x0
  801f64:	6a 00                	push   $0x0
  801f66:	6a 00                	push   $0x0
  801f68:	6a 14                	push   $0x14
  801f6a:	e8 0f fe ff ff       	call   801d7e <syscall>
  801f6f:	83 c4 18             	add    $0x18,%esp
}
  801f72:	90                   	nop
  801f73:	c9                   	leave  
  801f74:	c3                   	ret    

00801f75 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801f75:	55                   	push   %ebp
  801f76:	89 e5                	mov    %esp,%ebp
  801f78:	83 ec 04             	sub    $0x4,%esp
  801f7b:	8b 45 10             	mov    0x10(%ebp),%eax
  801f7e:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801f81:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801f84:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801f88:	8b 45 08             	mov    0x8(%ebp),%eax
  801f8b:	6a 00                	push   $0x0
  801f8d:	51                   	push   %ecx
  801f8e:	52                   	push   %edx
  801f8f:	ff 75 0c             	pushl  0xc(%ebp)
  801f92:	50                   	push   %eax
  801f93:	6a 15                	push   $0x15
  801f95:	e8 e4 fd ff ff       	call   801d7e <syscall>
  801f9a:	83 c4 18             	add    $0x18,%esp
}
  801f9d:	c9                   	leave  
  801f9e:	c3                   	ret    

00801f9f <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801f9f:	55                   	push   %ebp
  801fa0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801fa2:	8b 55 10             	mov    0x10(%ebp),%edx
  801fa5:	8b 45 0c             	mov    0xc(%ebp),%eax
  801fa8:	6a 00                	push   $0x0
  801faa:	6a 00                	push   $0x0
  801fac:	52                   	push   %edx
  801fad:	50                   	push   %eax
  801fae:	ff 75 08             	pushl  0x8(%ebp)
  801fb1:	6a 16                	push   $0x16
  801fb3:	e8 c6 fd ff ff       	call   801d7e <syscall>
  801fb8:	83 c4 18             	add    $0x18,%esp
}
  801fbb:	c9                   	leave  
  801fbc:	c3                   	ret    

00801fbd <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801fbd:	55                   	push   %ebp
  801fbe:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801fc0:	8b 55 0c             	mov    0xc(%ebp),%edx
  801fc3:	8b 45 08             	mov    0x8(%ebp),%eax
  801fc6:	6a 00                	push   $0x0
  801fc8:	6a 00                	push   $0x0
  801fca:	6a 00                	push   $0x0
  801fcc:	52                   	push   %edx
  801fcd:	50                   	push   %eax
  801fce:	6a 17                	push   $0x17
  801fd0:	e8 a9 fd ff ff       	call   801d7e <syscall>
  801fd5:	83 c4 18             	add    $0x18,%esp
}
  801fd8:	c9                   	leave  
  801fd9:	c3                   	ret    

00801fda <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801fda:	55                   	push   %ebp
  801fdb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801fdd:	8b 55 0c             	mov    0xc(%ebp),%edx
  801fe0:	8b 45 08             	mov    0x8(%ebp),%eax
  801fe3:	6a 00                	push   $0x0
  801fe5:	6a 00                	push   $0x0
  801fe7:	6a 00                	push   $0x0
  801fe9:	52                   	push   %edx
  801fea:	50                   	push   %eax
  801feb:	6a 18                	push   $0x18
  801fed:	e8 8c fd ff ff       	call   801d7e <syscall>
  801ff2:	83 c4 18             	add    $0x18,%esp
}
  801ff5:	c9                   	leave  
  801ff6:	c3                   	ret    

00801ff7 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801ff7:	55                   	push   %ebp
  801ff8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801ffa:	8b 45 08             	mov    0x8(%ebp),%eax
  801ffd:	6a 00                	push   $0x0
  801fff:	ff 75 14             	pushl  0x14(%ebp)
  802002:	ff 75 10             	pushl  0x10(%ebp)
  802005:	ff 75 0c             	pushl  0xc(%ebp)
  802008:	50                   	push   %eax
  802009:	6a 19                	push   $0x19
  80200b:	e8 6e fd ff ff       	call   801d7e <syscall>
  802010:	83 c4 18             	add    $0x18,%esp
}
  802013:	c9                   	leave  
  802014:	c3                   	ret    

00802015 <sys_run_env>:

void sys_run_env(int32 envId)
{
  802015:	55                   	push   %ebp
  802016:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  802018:	8b 45 08             	mov    0x8(%ebp),%eax
  80201b:	6a 00                	push   $0x0
  80201d:	6a 00                	push   $0x0
  80201f:	6a 00                	push   $0x0
  802021:	6a 00                	push   $0x0
  802023:	50                   	push   %eax
  802024:	6a 1a                	push   $0x1a
  802026:	e8 53 fd ff ff       	call   801d7e <syscall>
  80202b:	83 c4 18             	add    $0x18,%esp
}
  80202e:	90                   	nop
  80202f:	c9                   	leave  
  802030:	c3                   	ret    

00802031 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  802031:	55                   	push   %ebp
  802032:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  802034:	8b 45 08             	mov    0x8(%ebp),%eax
  802037:	6a 00                	push   $0x0
  802039:	6a 00                	push   $0x0
  80203b:	6a 00                	push   $0x0
  80203d:	6a 00                	push   $0x0
  80203f:	50                   	push   %eax
  802040:	6a 1b                	push   $0x1b
  802042:	e8 37 fd ff ff       	call   801d7e <syscall>
  802047:	83 c4 18             	add    $0x18,%esp
}
  80204a:	c9                   	leave  
  80204b:	c3                   	ret    

0080204c <sys_getenvid>:

int32 sys_getenvid(void)
{
  80204c:	55                   	push   %ebp
  80204d:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  80204f:	6a 00                	push   $0x0
  802051:	6a 00                	push   $0x0
  802053:	6a 00                	push   $0x0
  802055:	6a 00                	push   $0x0
  802057:	6a 00                	push   $0x0
  802059:	6a 05                	push   $0x5
  80205b:	e8 1e fd ff ff       	call   801d7e <syscall>
  802060:	83 c4 18             	add    $0x18,%esp
}
  802063:	c9                   	leave  
  802064:	c3                   	ret    

00802065 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  802065:	55                   	push   %ebp
  802066:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  802068:	6a 00                	push   $0x0
  80206a:	6a 00                	push   $0x0
  80206c:	6a 00                	push   $0x0
  80206e:	6a 00                	push   $0x0
  802070:	6a 00                	push   $0x0
  802072:	6a 06                	push   $0x6
  802074:	e8 05 fd ff ff       	call   801d7e <syscall>
  802079:	83 c4 18             	add    $0x18,%esp
}
  80207c:	c9                   	leave  
  80207d:	c3                   	ret    

0080207e <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  80207e:	55                   	push   %ebp
  80207f:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  802081:	6a 00                	push   $0x0
  802083:	6a 00                	push   $0x0
  802085:	6a 00                	push   $0x0
  802087:	6a 00                	push   $0x0
  802089:	6a 00                	push   $0x0
  80208b:	6a 07                	push   $0x7
  80208d:	e8 ec fc ff ff       	call   801d7e <syscall>
  802092:	83 c4 18             	add    $0x18,%esp
}
  802095:	c9                   	leave  
  802096:	c3                   	ret    

00802097 <sys_exit_env>:


void sys_exit_env(void)
{
  802097:	55                   	push   %ebp
  802098:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  80209a:	6a 00                	push   $0x0
  80209c:	6a 00                	push   $0x0
  80209e:	6a 00                	push   $0x0
  8020a0:	6a 00                	push   $0x0
  8020a2:	6a 00                	push   $0x0
  8020a4:	6a 1c                	push   $0x1c
  8020a6:	e8 d3 fc ff ff       	call   801d7e <syscall>
  8020ab:	83 c4 18             	add    $0x18,%esp
}
  8020ae:	90                   	nop
  8020af:	c9                   	leave  
  8020b0:	c3                   	ret    

008020b1 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8020b1:	55                   	push   %ebp
  8020b2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8020b4:	6a 00                	push   $0x0
  8020b6:	6a 00                	push   $0x0
  8020b8:	ff 75 10             	pushl  0x10(%ebp)
  8020bb:	ff 75 0c             	pushl  0xc(%ebp)
  8020be:	ff 75 08             	pushl  0x8(%ebp)
  8020c1:	6a 13                	push   $0x13
  8020c3:	e8 b6 fc ff ff       	call   801d7e <syscall>
  8020c8:	83 c4 18             	add    $0x18,%esp
	return ;
  8020cb:	90                   	nop
}
  8020cc:	c9                   	leave  
  8020cd:	c3                   	ret    

008020ce <sys_rcr2>:
uint32 sys_rcr2()
{
  8020ce:	55                   	push   %ebp
  8020cf:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8020d1:	6a 00                	push   $0x0
  8020d3:	6a 00                	push   $0x0
  8020d5:	6a 00                	push   $0x0
  8020d7:	6a 00                	push   $0x0
  8020d9:	6a 00                	push   $0x0
  8020db:	6a 1e                	push   $0x1e
  8020dd:	e8 9c fc ff ff       	call   801d7e <syscall>
  8020e2:	83 c4 18             	add    $0x18,%esp
}
  8020e5:	c9                   	leave  
  8020e6:	c3                   	ret    

008020e7 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8020e7:	55                   	push   %ebp
  8020e8:	89 e5                	mov    %esp,%ebp
  8020ea:	83 ec 04             	sub    $0x4,%esp
  8020ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8020f0:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8020f3:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8020f7:	6a 00                	push   $0x0
  8020f9:	6a 00                	push   $0x0
  8020fb:	6a 00                	push   $0x0
  8020fd:	6a 00                	push   $0x0
  8020ff:	50                   	push   %eax
  802100:	6a 1f                	push   $0x1f
  802102:	e8 77 fc ff ff       	call   801d7e <syscall>
  802107:	83 c4 18             	add    $0x18,%esp
	return ;
  80210a:	90                   	nop
}
  80210b:	c9                   	leave  
  80210c:	c3                   	ret    

0080210d <rsttst>:
void rsttst()
{
  80210d:	55                   	push   %ebp
  80210e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  802110:	6a 00                	push   $0x0
  802112:	6a 00                	push   $0x0
  802114:	6a 00                	push   $0x0
  802116:	6a 00                	push   $0x0
  802118:	6a 00                	push   $0x0
  80211a:	6a 21                	push   $0x21
  80211c:	e8 5d fc ff ff       	call   801d7e <syscall>
  802121:	83 c4 18             	add    $0x18,%esp
	return ;
  802124:	90                   	nop
}
  802125:	c9                   	leave  
  802126:	c3                   	ret    

00802127 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  802127:	55                   	push   %ebp
  802128:	89 e5                	mov    %esp,%ebp
  80212a:	83 ec 04             	sub    $0x4,%esp
  80212d:	8b 45 14             	mov    0x14(%ebp),%eax
  802130:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  802133:	8b 55 18             	mov    0x18(%ebp),%edx
  802136:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80213a:	52                   	push   %edx
  80213b:	50                   	push   %eax
  80213c:	ff 75 10             	pushl  0x10(%ebp)
  80213f:	ff 75 0c             	pushl  0xc(%ebp)
  802142:	ff 75 08             	pushl  0x8(%ebp)
  802145:	6a 20                	push   $0x20
  802147:	e8 32 fc ff ff       	call   801d7e <syscall>
  80214c:	83 c4 18             	add    $0x18,%esp
	return ;
  80214f:	90                   	nop
}
  802150:	c9                   	leave  
  802151:	c3                   	ret    

00802152 <chktst>:
void chktst(uint32 n)
{
  802152:	55                   	push   %ebp
  802153:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  802155:	6a 00                	push   $0x0
  802157:	6a 00                	push   $0x0
  802159:	6a 00                	push   $0x0
  80215b:	6a 00                	push   $0x0
  80215d:	ff 75 08             	pushl  0x8(%ebp)
  802160:	6a 22                	push   $0x22
  802162:	e8 17 fc ff ff       	call   801d7e <syscall>
  802167:	83 c4 18             	add    $0x18,%esp
	return ;
  80216a:	90                   	nop
}
  80216b:	c9                   	leave  
  80216c:	c3                   	ret    

0080216d <inctst>:

void inctst()
{
  80216d:	55                   	push   %ebp
  80216e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  802170:	6a 00                	push   $0x0
  802172:	6a 00                	push   $0x0
  802174:	6a 00                	push   $0x0
  802176:	6a 00                	push   $0x0
  802178:	6a 00                	push   $0x0
  80217a:	6a 23                	push   $0x23
  80217c:	e8 fd fb ff ff       	call   801d7e <syscall>
  802181:	83 c4 18             	add    $0x18,%esp
	return ;
  802184:	90                   	nop
}
  802185:	c9                   	leave  
  802186:	c3                   	ret    

00802187 <gettst>:
uint32 gettst()
{
  802187:	55                   	push   %ebp
  802188:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  80218a:	6a 00                	push   $0x0
  80218c:	6a 00                	push   $0x0
  80218e:	6a 00                	push   $0x0
  802190:	6a 00                	push   $0x0
  802192:	6a 00                	push   $0x0
  802194:	6a 24                	push   $0x24
  802196:	e8 e3 fb ff ff       	call   801d7e <syscall>
  80219b:	83 c4 18             	add    $0x18,%esp
}
  80219e:	c9                   	leave  
  80219f:	c3                   	ret    

008021a0 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  8021a0:	55                   	push   %ebp
  8021a1:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  8021a3:	6a 00                	push   $0x0
  8021a5:	6a 00                	push   $0x0
  8021a7:	6a 00                	push   $0x0
  8021a9:	6a 00                	push   $0x0
  8021ab:	6a 00                	push   $0x0
  8021ad:	6a 25                	push   $0x25
  8021af:	e8 ca fb ff ff       	call   801d7e <syscall>
  8021b4:	83 c4 18             	add    $0x18,%esp
  8021b7:	a3 b8 40 98 00       	mov    %eax,0x9840b8
	return uheapPlaceStrategy ;
  8021bc:	a1 b8 40 98 00       	mov    0x9840b8,%eax
}
  8021c1:	c9                   	leave  
  8021c2:	c3                   	ret    

008021c3 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  8021c3:	55                   	push   %ebp
  8021c4:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8021c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8021c9:	a3 b8 40 98 00       	mov    %eax,0x9840b8
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8021ce:	6a 00                	push   $0x0
  8021d0:	6a 00                	push   $0x0
  8021d2:	6a 00                	push   $0x0
  8021d4:	6a 00                	push   $0x0
  8021d6:	ff 75 08             	pushl  0x8(%ebp)
  8021d9:	6a 26                	push   $0x26
  8021db:	e8 9e fb ff ff       	call   801d7e <syscall>
  8021e0:	83 c4 18             	add    $0x18,%esp
	return ;
  8021e3:	90                   	nop
}
  8021e4:	c9                   	leave  
  8021e5:	c3                   	ret    

008021e6 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8021e6:	55                   	push   %ebp
  8021e7:	89 e5                	mov    %esp,%ebp
  8021e9:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8021ea:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8021ed:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8021f0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8021f3:	8b 45 08             	mov    0x8(%ebp),%eax
  8021f6:	6a 00                	push   $0x0
  8021f8:	53                   	push   %ebx
  8021f9:	51                   	push   %ecx
  8021fa:	52                   	push   %edx
  8021fb:	50                   	push   %eax
  8021fc:	6a 27                	push   $0x27
  8021fe:	e8 7b fb ff ff       	call   801d7e <syscall>
  802203:	83 c4 18             	add    $0x18,%esp
}
  802206:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802209:	c9                   	leave  
  80220a:	c3                   	ret    

0080220b <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  80220b:	55                   	push   %ebp
  80220c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  80220e:	8b 55 0c             	mov    0xc(%ebp),%edx
  802211:	8b 45 08             	mov    0x8(%ebp),%eax
  802214:	6a 00                	push   $0x0
  802216:	6a 00                	push   $0x0
  802218:	6a 00                	push   $0x0
  80221a:	52                   	push   %edx
  80221b:	50                   	push   %eax
  80221c:	6a 28                	push   $0x28
  80221e:	e8 5b fb ff ff       	call   801d7e <syscall>
  802223:	83 c4 18             	add    $0x18,%esp
}
  802226:	c9                   	leave  
  802227:	c3                   	ret    

00802228 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  802228:	55                   	push   %ebp
  802229:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  80222b:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80222e:	8b 55 0c             	mov    0xc(%ebp),%edx
  802231:	8b 45 08             	mov    0x8(%ebp),%eax
  802234:	6a 00                	push   $0x0
  802236:	51                   	push   %ecx
  802237:	ff 75 10             	pushl  0x10(%ebp)
  80223a:	52                   	push   %edx
  80223b:	50                   	push   %eax
  80223c:	6a 29                	push   $0x29
  80223e:	e8 3b fb ff ff       	call   801d7e <syscall>
  802243:	83 c4 18             	add    $0x18,%esp
}
  802246:	c9                   	leave  
  802247:	c3                   	ret    

00802248 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  802248:	55                   	push   %ebp
  802249:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  80224b:	6a 00                	push   $0x0
  80224d:	6a 00                	push   $0x0
  80224f:	ff 75 10             	pushl  0x10(%ebp)
  802252:	ff 75 0c             	pushl  0xc(%ebp)
  802255:	ff 75 08             	pushl  0x8(%ebp)
  802258:	6a 12                	push   $0x12
  80225a:	e8 1f fb ff ff       	call   801d7e <syscall>
  80225f:	83 c4 18             	add    $0x18,%esp
	return ;
  802262:	90                   	nop
}
  802263:	c9                   	leave  
  802264:	c3                   	ret    

00802265 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  802265:	55                   	push   %ebp
  802266:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  802268:	8b 55 0c             	mov    0xc(%ebp),%edx
  80226b:	8b 45 08             	mov    0x8(%ebp),%eax
  80226e:	6a 00                	push   $0x0
  802270:	6a 00                	push   $0x0
  802272:	6a 00                	push   $0x0
  802274:	52                   	push   %edx
  802275:	50                   	push   %eax
  802276:	6a 2a                	push   $0x2a
  802278:	e8 01 fb ff ff       	call   801d7e <syscall>
  80227d:	83 c4 18             	add    $0x18,%esp
	return;
  802280:	90                   	nop
}
  802281:	c9                   	leave  
  802282:	c3                   	ret    

00802283 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802283:	55                   	push   %ebp
  802284:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  802286:	6a 00                	push   $0x0
  802288:	6a 00                	push   $0x0
  80228a:	6a 00                	push   $0x0
  80228c:	6a 00                	push   $0x0
  80228e:	6a 00                	push   $0x0
  802290:	6a 2b                	push   $0x2b
  802292:	e8 e7 fa ff ff       	call   801d7e <syscall>
  802297:	83 c4 18             	add    $0x18,%esp
}
  80229a:	c9                   	leave  
  80229b:	c3                   	ret    

0080229c <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  80229c:	55                   	push   %ebp
  80229d:	89 e5                	mov    %esp,%ebp
  80229f:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  8022a2:	83 ec 04             	sub    $0x4,%esp
  8022a5:	68 6c 35 80 00       	push   $0x80356c
  8022aa:	68 0a 01 00 00       	push   $0x10a
  8022af:	68 7c 35 80 00       	push   $0x80357c
  8022b4:	e8 26 08 00 00       	call   802adf <_panic>

008022b9 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  8022b9:	55                   	push   %ebp
  8022ba:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  8022bc:	6a 00                	push   $0x0
  8022be:	6a 00                	push   $0x0
  8022c0:	6a 00                	push   $0x0
  8022c2:	ff 75 0c             	pushl  0xc(%ebp)
  8022c5:	ff 75 08             	pushl  0x8(%ebp)
  8022c8:	6a 33                	push   $0x33
  8022ca:	e8 af fa ff ff       	call   801d7e <syscall>
  8022cf:	83 c4 18             	add    $0x18,%esp
	return;
  8022d2:	90                   	nop
}
  8022d3:	c9                   	leave  
  8022d4:	c3                   	ret    

008022d5 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  8022d5:	55                   	push   %ebp
  8022d6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  8022d8:	6a 00                	push   $0x0
  8022da:	6a 00                	push   $0x0
  8022dc:	6a 00                	push   $0x0
  8022de:	ff 75 0c             	pushl  0xc(%ebp)
  8022e1:	ff 75 08             	pushl  0x8(%ebp)
  8022e4:	6a 34                	push   $0x34
  8022e6:	e8 93 fa ff ff       	call   801d7e <syscall>
  8022eb:	83 c4 18             	add    $0x18,%esp
	return ;
  8022ee:	90                   	nop
}
  8022ef:	c9                   	leave  
  8022f0:	c3                   	ret    

008022f1 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  8022f1:	55                   	push   %ebp
  8022f2:	89 e5                	mov    %esp,%ebp
  8022f4:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8022f7:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  8022fe:	eb 36                	jmp    802336 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  802300:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802303:	c1 e0 04             	shl    $0x4,%eax
  802306:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  80230b:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802311:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802314:	c1 e0 04             	shl    $0x4,%eax
  802317:	05 e4 40 a0 00       	add    $0xa040e4,%eax
  80231c:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802322:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802325:	c1 e0 04             	shl    $0x4,%eax
  802328:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  80232d:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802333:	ff 45 fc             	incl   -0x4(%ebp)
  802336:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  80233a:	7e c4                	jle    802300 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  80233c:	90                   	nop
  80233d:	c9                   	leave  
  80233e:	c3                   	ret    

0080233f <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  80233f:	55                   	push   %ebp
  802340:	89 e5                	mov    %esp,%ebp
  802342:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802345:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  80234c:	eb 24                	jmp    802372 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  80234e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802351:	c1 e0 04             	shl    $0x4,%eax
  802354:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802359:	8b 00                	mov    (%eax),%eax
  80235b:	83 ec 04             	sub    $0x4,%esp
  80235e:	50                   	push   %eax
  80235f:	ff 75 f4             	pushl  -0xc(%ebp)
  802362:	68 8c 35 80 00       	push   $0x80358c
  802367:	e8 4c e1 ff ff       	call   8004b8 <cprintf>
  80236c:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  80236f:	ff 45 f4             	incl   -0xc(%ebp)
  802372:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802376:	7e d6                	jle    80234e <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802378:	90                   	nop
  802379:	c9                   	leave  
  80237a:	c3                   	ret    

0080237b <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  80237b:	55                   	push   %ebp
  80237c:	89 e5                	mov    %esp,%ebp
  80237e:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  802381:	8b 45 08             	mov    0x8(%ebp),%eax
  802384:	83 e8 0a             	sub    $0xa,%eax
  802387:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  80238a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80238d:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  802390:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802393:	8a 00                	mov    (%eax),%al
  802395:	0f b6 c0             	movzbl %al,%eax
  802398:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  80239b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80239e:	ba 01 00 00 00       	mov    $0x1,%edx
  8023a3:	88 c1                	mov    %al,%cl
  8023a5:	d3 e2                	shl    %cl,%edx
  8023a7:	89 d0                	mov    %edx,%eax

}
  8023a9:	c9                   	leave  
  8023aa:	c3                   	ret    

008023ab <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  8023ab:	55                   	push   %ebp
  8023ac:	89 e5                	mov    %esp,%ebp
  8023ae:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  8023b1:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8023b5:	75 0a                	jne    8023c1 <alloc_block+0x16>
  8023b7:	b8 00 00 00 00       	mov    $0x0,%eax
  8023bc:	e9 9e 04 00 00       	jmp    80285f <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  8023c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8023c4:	83 c0 0a             	add    $0xa,%eax
  8023c7:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  8023ca:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  8023d1:	eb 1e                	jmp    8023f1 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  8023d3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023d6:	ba 01 00 00 00       	mov    $0x1,%edx
  8023db:	88 c1                	mov    %al,%cl
  8023dd:	d3 e2                	shl    %cl,%edx
  8023df:	89 d0                	mov    %edx,%eax
  8023e1:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8023e4:	72 08                	jb     8023ee <alloc_block+0x43>
			level=i;
  8023e6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023e9:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  8023ec:	eb 09                	jmp    8023f7 <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  8023ee:	ff 45 f0             	incl   -0x10(%ebp)
  8023f1:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  8023f5:	7e dc                	jle    8023d3 <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  8023f7:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  8023fe:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802401:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  802404:	eb 23                	jmp    802429 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  802406:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802409:	c1 e0 04             	shl    $0x4,%eax
  80240c:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802411:	8b 00                	mov    (%eax),%eax
  802413:	85 c0                	test   %eax,%eax
  802415:	74 0f                	je     802426 <alloc_block+0x7b>
			found = 1;
  802417:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  80241e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802421:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  802424:	eb 09                	jmp    80242f <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802426:	ff 45 e4             	incl   -0x1c(%ebp)
  802429:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  80242d:	7e d7                	jle    802406 <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  80242f:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802433:	0f 85 4e 03 00 00    	jne    802787 <alloc_block+0x3dc>

		void *address = create_buddy_space();
  802439:	e8 f7 f2 ff ff       	call   801735 <create_buddy_space>
  80243e:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  802441:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802445:	75 0a                	jne    802451 <alloc_block+0xa6>
  802447:	b8 00 00 00 00       	mov    $0x0,%eax
  80244c:	e9 0e 04 00 00       	jmp    80285f <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  802451:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802454:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  802457:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80245a:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  80245d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802460:	05 00 08 00 00       	add    $0x800,%eax
  802465:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  802468:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80246b:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  80246e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802471:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  802475:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802478:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  80247b:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80247e:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  802482:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802485:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  802488:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  80248c:	75 14                	jne    8024a2 <alloc_block+0xf7>
  80248e:	83 ec 04             	sub    $0x4,%esp
  802491:	68 9c 35 80 00       	push   $0x80359c
  802496:	6a 5a                	push   $0x5a
  802498:	68 bf 35 80 00       	push   $0x8035bf
  80249d:	e8 3d 06 00 00       	call   802adf <_panic>
  8024a2:	8b 15 90 41 a0 00    	mov    0xa04190,%edx
  8024a8:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8024ab:	89 50 02             	mov    %edx,0x2(%eax)
  8024ae:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8024b1:	8b 40 02             	mov    0x2(%eax),%eax
  8024b4:	85 c0                	test   %eax,%eax
  8024b6:	74 0d                	je     8024c5 <alloc_block+0x11a>
  8024b8:	a1 90 41 a0 00       	mov    0xa04190,%eax
  8024bd:	8b 55 cc             	mov    -0x34(%ebp),%edx
  8024c0:	89 50 06             	mov    %edx,0x6(%eax)
  8024c3:	eb 08                	jmp    8024cd <alloc_block+0x122>
  8024c5:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8024c8:	a3 94 41 a0 00       	mov    %eax,0xa04194
  8024cd:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8024d0:	a3 90 41 a0 00       	mov    %eax,0xa04190
  8024d5:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8024d8:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8024df:	a1 9c 41 a0 00       	mov    0xa0419c,%eax
  8024e4:	40                   	inc    %eax
  8024e5:	a3 9c 41 a0 00       	mov    %eax,0xa0419c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  8024ea:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  8024ee:	75 14                	jne    802504 <alloc_block+0x159>
  8024f0:	83 ec 04             	sub    $0x4,%esp
  8024f3:	68 9c 35 80 00       	push   $0x80359c
  8024f8:	6a 5b                	push   $0x5b
  8024fa:	68 bf 35 80 00       	push   $0x8035bf
  8024ff:	e8 db 05 00 00       	call   802adf <_panic>
  802504:	8b 15 90 41 a0 00    	mov    0xa04190,%edx
  80250a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80250d:	89 50 02             	mov    %edx,0x2(%eax)
  802510:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802513:	8b 40 02             	mov    0x2(%eax),%eax
  802516:	85 c0                	test   %eax,%eax
  802518:	74 0d                	je     802527 <alloc_block+0x17c>
  80251a:	a1 90 41 a0 00       	mov    0xa04190,%eax
  80251f:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802522:	89 50 06             	mov    %edx,0x6(%eax)
  802525:	eb 08                	jmp    80252f <alloc_block+0x184>
  802527:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80252a:	a3 94 41 a0 00       	mov    %eax,0xa04194
  80252f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802532:	a3 90 41 a0 00       	mov    %eax,0xa04190
  802537:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80253a:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802541:	a1 9c 41 a0 00       	mov    0xa0419c,%eax
  802546:	40                   	inc    %eax
  802547:	a3 9c 41 a0 00       	mov    %eax,0xa0419c
		first_free_level=BUDDY_UPPER_LEVEL;
  80254c:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  802553:	e9 2f 02 00 00       	jmp    802787 <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  802558:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80255b:	c1 e0 04             	shl    $0x4,%eax
  80255e:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802563:	8b 00                	mov    (%eax),%eax
  802565:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  802568:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  80256c:	75 14                	jne    802582 <alloc_block+0x1d7>
  80256e:	83 ec 04             	sub    $0x4,%esp
  802571:	68 d7 35 80 00       	push   $0x8035d7
  802576:	6a 62                	push   $0x62
  802578:	68 bf 35 80 00       	push   $0x8035bf
  80257d:	e8 5d 05 00 00       	call   802adf <_panic>
  802582:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802585:	8b 40 02             	mov    0x2(%eax),%eax
  802588:	85 c0                	test   %eax,%eax
  80258a:	74 11                	je     80259d <alloc_block+0x1f2>
  80258c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80258f:	8b 40 02             	mov    0x2(%eax),%eax
  802592:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802595:	8b 52 06             	mov    0x6(%edx),%edx
  802598:	89 50 06             	mov    %edx,0x6(%eax)
  80259b:	eb 14                	jmp    8025b1 <alloc_block+0x206>
  80259d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025a0:	8b 40 06             	mov    0x6(%eax),%eax
  8025a3:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8025a6:	c1 e2 04             	shl    $0x4,%edx
  8025a9:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  8025af:	89 02                	mov    %eax,(%edx)
  8025b1:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025b4:	8b 40 06             	mov    0x6(%eax),%eax
  8025b7:	85 c0                	test   %eax,%eax
  8025b9:	74 11                	je     8025cc <alloc_block+0x221>
  8025bb:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025be:	8b 40 06             	mov    0x6(%eax),%eax
  8025c1:	8b 55 c8             	mov    -0x38(%ebp),%edx
  8025c4:	8b 52 02             	mov    0x2(%edx),%edx
  8025c7:	89 50 02             	mov    %edx,0x2(%eax)
  8025ca:	eb 14                	jmp    8025e0 <alloc_block+0x235>
  8025cc:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025cf:	8b 40 02             	mov    0x2(%eax),%eax
  8025d2:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8025d5:	c1 e2 04             	shl    $0x4,%edx
  8025d8:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  8025de:	89 02                	mov    %eax,(%edx)
  8025e0:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025e3:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8025ea:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8025ed:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8025f4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025f7:	c1 e0 04             	shl    $0x4,%eax
  8025fa:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  8025ff:	8b 00                	mov    (%eax),%eax
  802601:	8d 50 ff             	lea    -0x1(%eax),%edx
  802604:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802607:	c1 e0 04             	shl    $0x4,%eax
  80260a:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  80260f:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  802611:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802614:	48                   	dec    %eax
  802615:	ba 01 00 00 00       	mov    $0x1,%edx
  80261a:	88 c1                	mov    %al,%cl
  80261c:	d3 e2                	shl    %cl,%edx
  80261e:	89 d0                	mov    %edx,%eax
  802620:	89 c2                	mov    %eax,%edx
  802622:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802625:	31 d0                	xor    %edx,%eax
  802627:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  80262a:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80262d:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  802630:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802633:	8d 50 ff             	lea    -0x1(%eax),%edx
  802636:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802639:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  80263b:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80263e:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  802642:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802645:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802649:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80264c:	8d 50 ff             	lea    -0x1(%eax),%edx
  80264f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802652:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  802654:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802658:	75 14                	jne    80266e <alloc_block+0x2c3>
  80265a:	83 ec 04             	sub    $0x4,%esp
  80265d:	68 9c 35 80 00       	push   $0x80359c
  802662:	6a 69                	push   $0x69
  802664:	68 bf 35 80 00       	push   $0x8035bf
  802669:	e8 71 04 00 00       	call   802adf <_panic>
  80266e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802671:	48                   	dec    %eax
  802672:	c1 e0 04             	shl    $0x4,%eax
  802675:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  80267a:	8b 10                	mov    (%eax),%edx
  80267c:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80267f:	89 50 02             	mov    %edx,0x2(%eax)
  802682:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802685:	8b 40 02             	mov    0x2(%eax),%eax
  802688:	85 c0                	test   %eax,%eax
  80268a:	74 16                	je     8026a2 <alloc_block+0x2f7>
  80268c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80268f:	48                   	dec    %eax
  802690:	c1 e0 04             	shl    $0x4,%eax
  802693:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802698:	8b 00                	mov    (%eax),%eax
  80269a:	8b 55 c0             	mov    -0x40(%ebp),%edx
  80269d:	89 50 06             	mov    %edx,0x6(%eax)
  8026a0:	eb 12                	jmp    8026b4 <alloc_block+0x309>
  8026a2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026a5:	48                   	dec    %eax
  8026a6:	c1 e0 04             	shl    $0x4,%eax
  8026a9:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  8026af:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8026b2:	89 02                	mov    %eax,(%edx)
  8026b4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026b7:	48                   	dec    %eax
  8026b8:	c1 e0 04             	shl    $0x4,%eax
  8026bb:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  8026c1:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8026c4:	89 02                	mov    %eax,(%edx)
  8026c6:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8026c9:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8026d0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8026d3:	48                   	dec    %eax
  8026d4:	89 c2                	mov    %eax,%edx
  8026d6:	c1 e2 04             	shl    $0x4,%edx
  8026d9:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  8026df:	8b 12                	mov    (%edx),%edx
  8026e1:	42                   	inc    %edx
  8026e2:	c1 e0 04             	shl    $0x4,%eax
  8026e5:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  8026ea:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  8026ec:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  8026f0:	75 14                	jne    802706 <alloc_block+0x35b>
  8026f2:	83 ec 04             	sub    $0x4,%esp
  8026f5:	68 9c 35 80 00       	push   $0x80359c
  8026fa:	6a 6a                	push   $0x6a
  8026fc:	68 bf 35 80 00       	push   $0x8035bf
  802701:	e8 d9 03 00 00       	call   802adf <_panic>
  802706:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802709:	48                   	dec    %eax
  80270a:	c1 e0 04             	shl    $0x4,%eax
  80270d:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802712:	8b 10                	mov    (%eax),%edx
  802714:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802717:	89 50 02             	mov    %edx,0x2(%eax)
  80271a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80271d:	8b 40 02             	mov    0x2(%eax),%eax
  802720:	85 c0                	test   %eax,%eax
  802722:	74 16                	je     80273a <alloc_block+0x38f>
  802724:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802727:	48                   	dec    %eax
  802728:	c1 e0 04             	shl    $0x4,%eax
  80272b:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802730:	8b 00                	mov    (%eax),%eax
  802732:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802735:	89 50 06             	mov    %edx,0x6(%eax)
  802738:	eb 12                	jmp    80274c <alloc_block+0x3a1>
  80273a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80273d:	48                   	dec    %eax
  80273e:	c1 e0 04             	shl    $0x4,%eax
  802741:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  802747:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80274a:	89 02                	mov    %eax,(%edx)
  80274c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80274f:	48                   	dec    %eax
  802750:	c1 e0 04             	shl    $0x4,%eax
  802753:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  802759:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80275c:	89 02                	mov    %eax,(%edx)
  80275e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802761:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802768:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80276b:	48                   	dec    %eax
  80276c:	89 c2                	mov    %eax,%edx
  80276e:	c1 e2 04             	shl    $0x4,%edx
  802771:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802777:	8b 12                	mov    (%edx),%edx
  802779:	42                   	inc    %edx
  80277a:	c1 e0 04             	shl    $0x4,%eax
  80277d:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802782:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  802784:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  802787:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80278a:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80278d:	0f 87 c5 fd ff ff    	ja     802558 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  802793:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802796:	c1 e0 04             	shl    $0x4,%eax
  802799:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  80279e:	8b 00                	mov    (%eax),%eax
  8027a0:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  8027a3:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  8027a7:	75 14                	jne    8027bd <alloc_block+0x412>
  8027a9:	83 ec 04             	sub    $0x4,%esp
  8027ac:	68 d7 35 80 00       	push   $0x8035d7
  8027b1:	6a 6e                	push   $0x6e
  8027b3:	68 bf 35 80 00       	push   $0x8035bf
  8027b8:	e8 22 03 00 00       	call   802adf <_panic>
  8027bd:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8027c0:	8b 40 02             	mov    0x2(%eax),%eax
  8027c3:	85 c0                	test   %eax,%eax
  8027c5:	74 11                	je     8027d8 <alloc_block+0x42d>
  8027c7:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8027ca:	8b 40 02             	mov    0x2(%eax),%eax
  8027cd:	8b 55 bc             	mov    -0x44(%ebp),%edx
  8027d0:	8b 52 06             	mov    0x6(%edx),%edx
  8027d3:	89 50 06             	mov    %edx,0x6(%eax)
  8027d6:	eb 14                	jmp    8027ec <alloc_block+0x441>
  8027d8:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8027db:	8b 40 06             	mov    0x6(%eax),%eax
  8027de:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8027e1:	c1 e2 04             	shl    $0x4,%edx
  8027e4:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  8027ea:	89 02                	mov    %eax,(%edx)
  8027ec:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8027ef:	8b 40 06             	mov    0x6(%eax),%eax
  8027f2:	85 c0                	test   %eax,%eax
  8027f4:	74 11                	je     802807 <alloc_block+0x45c>
  8027f6:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8027f9:	8b 40 06             	mov    0x6(%eax),%eax
  8027fc:	8b 55 bc             	mov    -0x44(%ebp),%edx
  8027ff:	8b 52 02             	mov    0x2(%edx),%edx
  802802:	89 50 02             	mov    %edx,0x2(%eax)
  802805:	eb 14                	jmp    80281b <alloc_block+0x470>
  802807:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80280a:	8b 40 02             	mov    0x2(%eax),%eax
  80280d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802810:	c1 e2 04             	shl    $0x4,%edx
  802813:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  802819:	89 02                	mov    %eax,(%edx)
  80281b:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80281e:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802825:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802828:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80282f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802832:	c1 e0 04             	shl    $0x4,%eax
  802835:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  80283a:	8b 00                	mov    (%eax),%eax
  80283c:	8d 50 ff             	lea    -0x1(%eax),%edx
  80283f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802842:	c1 e0 04             	shl    $0x4,%eax
  802845:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  80284a:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  80284c:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80284f:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  802853:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802856:	83 c0 0a             	add    $0xa,%eax
  802859:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  80285c:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  80285f:	c9                   	leave  
  802860:	c3                   	ret    

00802861 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  802861:	55                   	push   %ebp
  802862:	89 e5                	mov    %esp,%ebp
  802864:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  802867:	8b 45 08             	mov    0x8(%ebp),%eax
  80286a:	83 e8 0a             	sub    $0xa,%eax
  80286d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  802870:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802873:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  802876:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802879:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  80287d:	e9 1a 01 00 00       	jmp    80299c <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802882:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802885:	83 c0 0a             	add    $0xa,%eax
  802888:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  80288b:	ff 75 ec             	pushl  -0x14(%ebp)
  80288e:	e8 e8 fa ff ff       	call   80237b <get_block_size>
  802893:	83 c4 04             	add    $0x4,%esp
  802896:	33 45 f4             	xor    -0xc(%ebp),%eax
  802899:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  80289c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80289f:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  8028a2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028a5:	8a 40 01             	mov    0x1(%eax),%al
  8028a8:	3c 01                	cmp    $0x1,%al
  8028aa:	0f 85 f9 00 00 00    	jne    8029a9 <free_block+0x148>
  8028b0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028b3:	8a 10                	mov    (%eax),%dl
  8028b5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028b8:	8a 00                	mov    (%eax),%al
  8028ba:	38 c2                	cmp    %al,%dl
  8028bc:	0f 85 e7 00 00 00    	jne    8029a9 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  8028c2:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8028c5:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8028c8:	73 06                	jae    8028d0 <free_block+0x6f>
  8028ca:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8028cd:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  8028d0:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8028d4:	75 17                	jne    8028ed <free_block+0x8c>
  8028d6:	83 ec 04             	sub    $0x4,%esp
  8028d9:	68 d7 35 80 00       	push   $0x8035d7
  8028de:	68 83 00 00 00       	push   $0x83
  8028e3:	68 bf 35 80 00       	push   $0x8035bf
  8028e8:	e8 f2 01 00 00       	call   802adf <_panic>
  8028ed:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028f0:	8b 40 02             	mov    0x2(%eax),%eax
  8028f3:	85 c0                	test   %eax,%eax
  8028f5:	74 11                	je     802908 <free_block+0xa7>
  8028f7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028fa:	8b 40 02             	mov    0x2(%eax),%eax
  8028fd:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802900:	8b 52 06             	mov    0x6(%edx),%edx
  802903:	89 50 06             	mov    %edx,0x6(%eax)
  802906:	eb 19                	jmp    802921 <free_block+0xc0>
  802908:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80290b:	8a 00                	mov    (%eax),%al
  80290d:	0f b6 d0             	movzbl %al,%edx
  802910:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802913:	8b 40 06             	mov    0x6(%eax),%eax
  802916:	c1 e2 04             	shl    $0x4,%edx
  802919:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  80291f:	89 02                	mov    %eax,(%edx)
  802921:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802924:	8b 40 06             	mov    0x6(%eax),%eax
  802927:	85 c0                	test   %eax,%eax
  802929:	74 11                	je     80293c <free_block+0xdb>
  80292b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80292e:	8b 40 06             	mov    0x6(%eax),%eax
  802931:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802934:	8b 52 02             	mov    0x2(%edx),%edx
  802937:	89 50 02             	mov    %edx,0x2(%eax)
  80293a:	eb 19                	jmp    802955 <free_block+0xf4>
  80293c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80293f:	8a 00                	mov    (%eax),%al
  802941:	0f b6 d0             	movzbl %al,%edx
  802944:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802947:	8b 40 02             	mov    0x2(%eax),%eax
  80294a:	c1 e2 04             	shl    $0x4,%edx
  80294d:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  802953:	89 02                	mov    %eax,(%edx)
  802955:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802958:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80295f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802962:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802969:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80296c:	8a 00                	mov    (%eax),%al
  80296e:	0f b6 c0             	movzbl %al,%eax
  802971:	89 c2                	mov    %eax,%edx
  802973:	c1 e2 04             	shl    $0x4,%edx
  802976:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  80297c:	8b 12                	mov    (%edx),%edx
  80297e:	4a                   	dec    %edx
  80297f:	c1 e0 04             	shl    $0x4,%eax
  802982:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802987:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  802989:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80298c:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  80298f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802992:	8a 00                	mov    (%eax),%al
  802994:	8d 50 01             	lea    0x1(%eax),%edx
  802997:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80299a:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  80299c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80299f:	8a 00                	mov    (%eax),%al
  8029a1:	3c 0b                	cmp    $0xb,%al
  8029a3:	0f 86 d9 fe ff ff    	jbe    802882 <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  8029a9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029ac:	8a 00                	mov    (%eax),%al
  8029ae:	3c 0b                	cmp    $0xb,%al
  8029b0:	76 1c                	jbe    8029ce <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  8029b2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029b5:	83 c0 0a             	add    $0xa,%eax
  8029b8:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  8029bb:	83 ec 0c             	sub    $0xc,%esp
  8029be:	ff 75 e0             	pushl  -0x20(%ebp)
  8029c1:	e8 b9 ed ff ff       	call   80177f <delete_buddy_space>
  8029c6:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  8029c9:	e9 af 00 00 00       	jmp    802a7d <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  8029ce:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8029d2:	75 17                	jne    8029eb <free_block+0x18a>
  8029d4:	83 ec 04             	sub    $0x4,%esp
  8029d7:	68 9c 35 80 00       	push   $0x80359c
  8029dc:	68 8d 00 00 00       	push   $0x8d
  8029e1:	68 bf 35 80 00       	push   $0x8035bf
  8029e6:	e8 f4 00 00 00       	call   802adf <_panic>
  8029eb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029ee:	8a 00                	mov    (%eax),%al
  8029f0:	0f b6 c0             	movzbl %al,%eax
  8029f3:	c1 e0 04             	shl    $0x4,%eax
  8029f6:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  8029fb:	8b 10                	mov    (%eax),%edx
  8029fd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a00:	89 50 02             	mov    %edx,0x2(%eax)
  802a03:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a06:	8b 40 02             	mov    0x2(%eax),%eax
  802a09:	85 c0                	test   %eax,%eax
  802a0b:	74 1a                	je     802a27 <free_block+0x1c6>
  802a0d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a10:	8a 00                	mov    (%eax),%al
  802a12:	0f b6 c0             	movzbl %al,%eax
  802a15:	c1 e0 04             	shl    $0x4,%eax
  802a18:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802a1d:	8b 00                	mov    (%eax),%eax
  802a1f:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802a22:	89 50 06             	mov    %edx,0x6(%eax)
  802a25:	eb 16                	jmp    802a3d <free_block+0x1dc>
  802a27:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a2a:	8a 00                	mov    (%eax),%al
  802a2c:	0f b6 c0             	movzbl %al,%eax
  802a2f:	c1 e0 04             	shl    $0x4,%eax
  802a32:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  802a38:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a3b:	89 02                	mov    %eax,(%edx)
  802a3d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a40:	8a 00                	mov    (%eax),%al
  802a42:	0f b6 c0             	movzbl %al,%eax
  802a45:	c1 e0 04             	shl    $0x4,%eax
  802a48:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  802a4e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a51:	89 02                	mov    %eax,(%edx)
  802a53:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a56:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802a5d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a60:	8a 00                	mov    (%eax),%al
  802a62:	0f b6 c0             	movzbl %al,%eax
  802a65:	89 c2                	mov    %eax,%edx
  802a67:	c1 e2 04             	shl    $0x4,%edx
  802a6a:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802a70:	8b 12                	mov    (%edx),%edx
  802a72:	42                   	inc    %edx
  802a73:	c1 e0 04             	shl    $0x4,%eax
  802a76:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802a7b:	89 10                	mov    %edx,(%eax)
}
  802a7d:	90                   	nop
  802a7e:	c9                   	leave  
  802a7f:	c3                   	ret    

00802a80 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  802a80:	55                   	push   %ebp
  802a81:	89 e5                	mov    %esp,%ebp
  802a83:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  802a86:	83 ec 04             	sub    $0x4,%esp
  802a89:	68 f8 35 80 00       	push   $0x8035f8
  802a8e:	68 9c 00 00 00       	push   $0x9c
  802a93:	68 bf 35 80 00       	push   $0x8035bf
  802a98:	e8 42 00 00 00       	call   802adf <_panic>

00802a9d <cputchar>:
#include <inc/lib.h>


void
cputchar(int ch)
{
  802a9d:	55                   	push   %ebp
  802a9e:	89 e5                	mov    %esp,%ebp
  802aa0:	83 ec 18             	sub    $0x18,%esp
	char c = ch;
  802aa3:	8b 45 08             	mov    0x8(%ebp),%eax
  802aa6:	88 45 f7             	mov    %al,-0x9(%ebp)

	// Unlike standard Unix's putchar,
	// the cputchar function _always_ outputs to the system console.
	//sys_cputs(&c, 1);

	sys_cputc(c);
  802aa9:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  802aad:	83 ec 0c             	sub    $0xc,%esp
  802ab0:	50                   	push   %eax
  802ab1:	e8 7f f4 ff ff       	call   801f35 <sys_cputc>
  802ab6:	83 c4 10             	add    $0x10,%esp
}
  802ab9:	90                   	nop
  802aba:	c9                   	leave  
  802abb:	c3                   	ret    

00802abc <getchar>:


int
getchar(void)
{
  802abc:	55                   	push   %ebp
  802abd:	89 e5                	mov    %esp,%ebp
  802abf:	83 ec 18             	sub    $0x18,%esp
	int c;
	while ((c = sys_cgetc()) == 0);
  802ac2:	e8 0d f3 ff ff       	call   801dd4 <sys_cgetc>
  802ac7:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802aca:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802ace:	74 f2                	je     802ac2 <getchar+0x6>
	return c;
  802ad0:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  802ad3:	c9                   	leave  
  802ad4:	c3                   	ret    

00802ad5 <iscons>:

int iscons(int fdnum)
{
  802ad5:	55                   	push   %ebp
  802ad6:	89 e5                	mov    %esp,%ebp
	// used by readline
	return 1;
  802ad8:	b8 01 00 00 00       	mov    $0x1,%eax
}
  802add:	5d                   	pop    %ebp
  802ade:	c3                   	ret    

00802adf <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  802adf:	55                   	push   %ebp
  802ae0:	89 e5                	mov    %esp,%ebp
  802ae2:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  802ae5:	8d 45 10             	lea    0x10(%ebp),%eax
  802ae8:	83 c0 04             	add    $0x4,%eax
  802aeb:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  802aee:	a1 ac 41 a0 00       	mov    0xa041ac,%eax
  802af3:	85 c0                	test   %eax,%eax
  802af5:	74 16                	je     802b0d <_panic+0x2e>
		cprintf("%s: ", argv0);
  802af7:	a1 ac 41 a0 00       	mov    0xa041ac,%eax
  802afc:	83 ec 08             	sub    $0x8,%esp
  802aff:	50                   	push   %eax
  802b00:	68 1c 36 80 00       	push   $0x80361c
  802b05:	e8 ae d9 ff ff       	call   8004b8 <cprintf>
  802b0a:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  802b0d:	a1 04 40 80 00       	mov    0x804004,%eax
  802b12:	83 ec 0c             	sub    $0xc,%esp
  802b15:	ff 75 0c             	pushl  0xc(%ebp)
  802b18:	ff 75 08             	pushl  0x8(%ebp)
  802b1b:	50                   	push   %eax
  802b1c:	68 24 36 80 00       	push   $0x803624
  802b21:	6a 74                	push   $0x74
  802b23:	e8 bd d9 ff ff       	call   8004e5 <cprintf_colored>
  802b28:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  802b2b:	8b 45 10             	mov    0x10(%ebp),%eax
  802b2e:	83 ec 08             	sub    $0x8,%esp
  802b31:	ff 75 f4             	pushl  -0xc(%ebp)
  802b34:	50                   	push   %eax
  802b35:	e8 0f d9 ff ff       	call   800449 <vcprintf>
  802b3a:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  802b3d:	83 ec 08             	sub    $0x8,%esp
  802b40:	6a 00                	push   $0x0
  802b42:	68 4c 36 80 00       	push   $0x80364c
  802b47:	e8 fd d8 ff ff       	call   800449 <vcprintf>
  802b4c:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  802b4f:	e8 76 d8 ff ff       	call   8003ca <exit>

	// should not return here
	while (1) ;
  802b54:	eb fe                	jmp    802b54 <_panic+0x75>

00802b56 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  802b56:	55                   	push   %ebp
  802b57:	89 e5                	mov    %esp,%ebp
  802b59:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  802b5c:	a1 20 40 80 00       	mov    0x804020,%eax
  802b61:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  802b67:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b6a:	39 c2                	cmp    %eax,%edx
  802b6c:	74 14                	je     802b82 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  802b6e:	83 ec 04             	sub    $0x4,%esp
  802b71:	68 50 36 80 00       	push   $0x803650
  802b76:	6a 26                	push   $0x26
  802b78:	68 9c 36 80 00       	push   $0x80369c
  802b7d:	e8 5d ff ff ff       	call   802adf <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  802b82:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  802b89:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  802b90:	e9 c5 00 00 00       	jmp    802c5a <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  802b95:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b98:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802b9f:	8b 45 08             	mov    0x8(%ebp),%eax
  802ba2:	01 d0                	add    %edx,%eax
  802ba4:	8b 00                	mov    (%eax),%eax
  802ba6:	85 c0                	test   %eax,%eax
  802ba8:	75 08                	jne    802bb2 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  802baa:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  802bad:	e9 a5 00 00 00       	jmp    802c57 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  802bb2:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802bb9:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  802bc0:	eb 69                	jmp    802c2b <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  802bc2:	a1 20 40 80 00       	mov    0x804020,%eax
  802bc7:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  802bcd:	8b 55 e8             	mov    -0x18(%ebp),%edx
  802bd0:	89 d0                	mov    %edx,%eax
  802bd2:	01 c0                	add    %eax,%eax
  802bd4:	01 d0                	add    %edx,%eax
  802bd6:	c1 e0 03             	shl    $0x3,%eax
  802bd9:	01 c8                	add    %ecx,%eax
  802bdb:	8a 40 04             	mov    0x4(%eax),%al
  802bde:	84 c0                	test   %al,%al
  802be0:	75 46                	jne    802c28 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  802be2:	a1 20 40 80 00       	mov    0x804020,%eax
  802be7:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  802bed:	8b 55 e8             	mov    -0x18(%ebp),%edx
  802bf0:	89 d0                	mov    %edx,%eax
  802bf2:	01 c0                	add    %eax,%eax
  802bf4:	01 d0                	add    %edx,%eax
  802bf6:	c1 e0 03             	shl    $0x3,%eax
  802bf9:	01 c8                	add    %ecx,%eax
  802bfb:	8b 00                	mov    (%eax),%eax
  802bfd:	89 45 dc             	mov    %eax,-0x24(%ebp)
  802c00:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802c03:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  802c08:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  802c0a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802c0d:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  802c14:	8b 45 08             	mov    0x8(%ebp),%eax
  802c17:	01 c8                	add    %ecx,%eax
  802c19:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  802c1b:	39 c2                	cmp    %eax,%edx
  802c1d:	75 09                	jne    802c28 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  802c1f:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  802c26:	eb 15                	jmp    802c3d <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802c28:	ff 45 e8             	incl   -0x18(%ebp)
  802c2b:	a1 20 40 80 00       	mov    0x804020,%eax
  802c30:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  802c36:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802c39:	39 c2                	cmp    %eax,%edx
  802c3b:	77 85                	ja     802bc2 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  802c3d:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  802c41:	75 14                	jne    802c57 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  802c43:	83 ec 04             	sub    $0x4,%esp
  802c46:	68 a8 36 80 00       	push   $0x8036a8
  802c4b:	6a 3a                	push   $0x3a
  802c4d:	68 9c 36 80 00       	push   $0x80369c
  802c52:	e8 88 fe ff ff       	call   802adf <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  802c57:	ff 45 f0             	incl   -0x10(%ebp)
  802c5a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802c5d:	3b 45 0c             	cmp    0xc(%ebp),%eax
  802c60:	0f 8c 2f ff ff ff    	jl     802b95 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  802c66:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802c6d:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  802c74:	eb 26                	jmp    802c9c <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  802c76:	a1 20 40 80 00       	mov    0x804020,%eax
  802c7b:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  802c81:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802c84:	89 d0                	mov    %edx,%eax
  802c86:	01 c0                	add    %eax,%eax
  802c88:	01 d0                	add    %edx,%eax
  802c8a:	c1 e0 03             	shl    $0x3,%eax
  802c8d:	01 c8                	add    %ecx,%eax
  802c8f:	8a 40 04             	mov    0x4(%eax),%al
  802c92:	3c 01                	cmp    $0x1,%al
  802c94:	75 03                	jne    802c99 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  802c96:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802c99:	ff 45 e0             	incl   -0x20(%ebp)
  802c9c:	a1 20 40 80 00       	mov    0x804020,%eax
  802ca1:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  802ca7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802caa:	39 c2                	cmp    %eax,%edx
  802cac:	77 c8                	ja     802c76 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  802cae:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802cb1:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  802cb4:	74 14                	je     802cca <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  802cb6:	83 ec 04             	sub    $0x4,%esp
  802cb9:	68 fc 36 80 00       	push   $0x8036fc
  802cbe:	6a 44                	push   $0x44
  802cc0:	68 9c 36 80 00       	push   $0x80369c
  802cc5:	e8 15 fe ff ff       	call   802adf <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  802cca:	90                   	nop
  802ccb:	c9                   	leave  
  802ccc:	c3                   	ret    
  802ccd:	66 90                	xchg   %ax,%ax
  802ccf:	90                   	nop

00802cd0 <__udivdi3>:
  802cd0:	55                   	push   %ebp
  802cd1:	57                   	push   %edi
  802cd2:	56                   	push   %esi
  802cd3:	53                   	push   %ebx
  802cd4:	83 ec 1c             	sub    $0x1c,%esp
  802cd7:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  802cdb:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  802cdf:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802ce3:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  802ce7:	89 ca                	mov    %ecx,%edx
  802ce9:	89 f8                	mov    %edi,%eax
  802ceb:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  802cef:	85 f6                	test   %esi,%esi
  802cf1:	75 2d                	jne    802d20 <__udivdi3+0x50>
  802cf3:	39 cf                	cmp    %ecx,%edi
  802cf5:	77 65                	ja     802d5c <__udivdi3+0x8c>
  802cf7:	89 fd                	mov    %edi,%ebp
  802cf9:	85 ff                	test   %edi,%edi
  802cfb:	75 0b                	jne    802d08 <__udivdi3+0x38>
  802cfd:	b8 01 00 00 00       	mov    $0x1,%eax
  802d02:	31 d2                	xor    %edx,%edx
  802d04:	f7 f7                	div    %edi
  802d06:	89 c5                	mov    %eax,%ebp
  802d08:	31 d2                	xor    %edx,%edx
  802d0a:	89 c8                	mov    %ecx,%eax
  802d0c:	f7 f5                	div    %ebp
  802d0e:	89 c1                	mov    %eax,%ecx
  802d10:	89 d8                	mov    %ebx,%eax
  802d12:	f7 f5                	div    %ebp
  802d14:	89 cf                	mov    %ecx,%edi
  802d16:	89 fa                	mov    %edi,%edx
  802d18:	83 c4 1c             	add    $0x1c,%esp
  802d1b:	5b                   	pop    %ebx
  802d1c:	5e                   	pop    %esi
  802d1d:	5f                   	pop    %edi
  802d1e:	5d                   	pop    %ebp
  802d1f:	c3                   	ret    
  802d20:	39 ce                	cmp    %ecx,%esi
  802d22:	77 28                	ja     802d4c <__udivdi3+0x7c>
  802d24:	0f bd fe             	bsr    %esi,%edi
  802d27:	83 f7 1f             	xor    $0x1f,%edi
  802d2a:	75 40                	jne    802d6c <__udivdi3+0x9c>
  802d2c:	39 ce                	cmp    %ecx,%esi
  802d2e:	72 0a                	jb     802d3a <__udivdi3+0x6a>
  802d30:	3b 44 24 08          	cmp    0x8(%esp),%eax
  802d34:	0f 87 9e 00 00 00    	ja     802dd8 <__udivdi3+0x108>
  802d3a:	b8 01 00 00 00       	mov    $0x1,%eax
  802d3f:	89 fa                	mov    %edi,%edx
  802d41:	83 c4 1c             	add    $0x1c,%esp
  802d44:	5b                   	pop    %ebx
  802d45:	5e                   	pop    %esi
  802d46:	5f                   	pop    %edi
  802d47:	5d                   	pop    %ebp
  802d48:	c3                   	ret    
  802d49:	8d 76 00             	lea    0x0(%esi),%esi
  802d4c:	31 ff                	xor    %edi,%edi
  802d4e:	31 c0                	xor    %eax,%eax
  802d50:	89 fa                	mov    %edi,%edx
  802d52:	83 c4 1c             	add    $0x1c,%esp
  802d55:	5b                   	pop    %ebx
  802d56:	5e                   	pop    %esi
  802d57:	5f                   	pop    %edi
  802d58:	5d                   	pop    %ebp
  802d59:	c3                   	ret    
  802d5a:	66 90                	xchg   %ax,%ax
  802d5c:	89 d8                	mov    %ebx,%eax
  802d5e:	f7 f7                	div    %edi
  802d60:	31 ff                	xor    %edi,%edi
  802d62:	89 fa                	mov    %edi,%edx
  802d64:	83 c4 1c             	add    $0x1c,%esp
  802d67:	5b                   	pop    %ebx
  802d68:	5e                   	pop    %esi
  802d69:	5f                   	pop    %edi
  802d6a:	5d                   	pop    %ebp
  802d6b:	c3                   	ret    
  802d6c:	bd 20 00 00 00       	mov    $0x20,%ebp
  802d71:	89 eb                	mov    %ebp,%ebx
  802d73:	29 fb                	sub    %edi,%ebx
  802d75:	89 f9                	mov    %edi,%ecx
  802d77:	d3 e6                	shl    %cl,%esi
  802d79:	89 c5                	mov    %eax,%ebp
  802d7b:	88 d9                	mov    %bl,%cl
  802d7d:	d3 ed                	shr    %cl,%ebp
  802d7f:	89 e9                	mov    %ebp,%ecx
  802d81:	09 f1                	or     %esi,%ecx
  802d83:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  802d87:	89 f9                	mov    %edi,%ecx
  802d89:	d3 e0                	shl    %cl,%eax
  802d8b:	89 c5                	mov    %eax,%ebp
  802d8d:	89 d6                	mov    %edx,%esi
  802d8f:	88 d9                	mov    %bl,%cl
  802d91:	d3 ee                	shr    %cl,%esi
  802d93:	89 f9                	mov    %edi,%ecx
  802d95:	d3 e2                	shl    %cl,%edx
  802d97:	8b 44 24 08          	mov    0x8(%esp),%eax
  802d9b:	88 d9                	mov    %bl,%cl
  802d9d:	d3 e8                	shr    %cl,%eax
  802d9f:	09 c2                	or     %eax,%edx
  802da1:	89 d0                	mov    %edx,%eax
  802da3:	89 f2                	mov    %esi,%edx
  802da5:	f7 74 24 0c          	divl   0xc(%esp)
  802da9:	89 d6                	mov    %edx,%esi
  802dab:	89 c3                	mov    %eax,%ebx
  802dad:	f7 e5                	mul    %ebp
  802daf:	39 d6                	cmp    %edx,%esi
  802db1:	72 19                	jb     802dcc <__udivdi3+0xfc>
  802db3:	74 0b                	je     802dc0 <__udivdi3+0xf0>
  802db5:	89 d8                	mov    %ebx,%eax
  802db7:	31 ff                	xor    %edi,%edi
  802db9:	e9 58 ff ff ff       	jmp    802d16 <__udivdi3+0x46>
  802dbe:	66 90                	xchg   %ax,%ax
  802dc0:	8b 54 24 08          	mov    0x8(%esp),%edx
  802dc4:	89 f9                	mov    %edi,%ecx
  802dc6:	d3 e2                	shl    %cl,%edx
  802dc8:	39 c2                	cmp    %eax,%edx
  802dca:	73 e9                	jae    802db5 <__udivdi3+0xe5>
  802dcc:	8d 43 ff             	lea    -0x1(%ebx),%eax
  802dcf:	31 ff                	xor    %edi,%edi
  802dd1:	e9 40 ff ff ff       	jmp    802d16 <__udivdi3+0x46>
  802dd6:	66 90                	xchg   %ax,%ax
  802dd8:	31 c0                	xor    %eax,%eax
  802dda:	e9 37 ff ff ff       	jmp    802d16 <__udivdi3+0x46>
  802ddf:	90                   	nop

00802de0 <__umoddi3>:
  802de0:	55                   	push   %ebp
  802de1:	57                   	push   %edi
  802de2:	56                   	push   %esi
  802de3:	53                   	push   %ebx
  802de4:	83 ec 1c             	sub    $0x1c,%esp
  802de7:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  802deb:	8b 74 24 34          	mov    0x34(%esp),%esi
  802def:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802df3:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  802df7:	89 44 24 0c          	mov    %eax,0xc(%esp)
  802dfb:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  802dff:	89 f3                	mov    %esi,%ebx
  802e01:	89 fa                	mov    %edi,%edx
  802e03:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802e07:	89 34 24             	mov    %esi,(%esp)
  802e0a:	85 c0                	test   %eax,%eax
  802e0c:	75 1a                	jne    802e28 <__umoddi3+0x48>
  802e0e:	39 f7                	cmp    %esi,%edi
  802e10:	0f 86 a2 00 00 00    	jbe    802eb8 <__umoddi3+0xd8>
  802e16:	89 c8                	mov    %ecx,%eax
  802e18:	89 f2                	mov    %esi,%edx
  802e1a:	f7 f7                	div    %edi
  802e1c:	89 d0                	mov    %edx,%eax
  802e1e:	31 d2                	xor    %edx,%edx
  802e20:	83 c4 1c             	add    $0x1c,%esp
  802e23:	5b                   	pop    %ebx
  802e24:	5e                   	pop    %esi
  802e25:	5f                   	pop    %edi
  802e26:	5d                   	pop    %ebp
  802e27:	c3                   	ret    
  802e28:	39 f0                	cmp    %esi,%eax
  802e2a:	0f 87 ac 00 00 00    	ja     802edc <__umoddi3+0xfc>
  802e30:	0f bd e8             	bsr    %eax,%ebp
  802e33:	83 f5 1f             	xor    $0x1f,%ebp
  802e36:	0f 84 ac 00 00 00    	je     802ee8 <__umoddi3+0x108>
  802e3c:	bf 20 00 00 00       	mov    $0x20,%edi
  802e41:	29 ef                	sub    %ebp,%edi
  802e43:	89 fe                	mov    %edi,%esi
  802e45:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  802e49:	89 e9                	mov    %ebp,%ecx
  802e4b:	d3 e0                	shl    %cl,%eax
  802e4d:	89 d7                	mov    %edx,%edi
  802e4f:	89 f1                	mov    %esi,%ecx
  802e51:	d3 ef                	shr    %cl,%edi
  802e53:	09 c7                	or     %eax,%edi
  802e55:	89 e9                	mov    %ebp,%ecx
  802e57:	d3 e2                	shl    %cl,%edx
  802e59:	89 14 24             	mov    %edx,(%esp)
  802e5c:	89 d8                	mov    %ebx,%eax
  802e5e:	d3 e0                	shl    %cl,%eax
  802e60:	89 c2                	mov    %eax,%edx
  802e62:	8b 44 24 08          	mov    0x8(%esp),%eax
  802e66:	d3 e0                	shl    %cl,%eax
  802e68:	89 44 24 04          	mov    %eax,0x4(%esp)
  802e6c:	8b 44 24 08          	mov    0x8(%esp),%eax
  802e70:	89 f1                	mov    %esi,%ecx
  802e72:	d3 e8                	shr    %cl,%eax
  802e74:	09 d0                	or     %edx,%eax
  802e76:	d3 eb                	shr    %cl,%ebx
  802e78:	89 da                	mov    %ebx,%edx
  802e7a:	f7 f7                	div    %edi
  802e7c:	89 d3                	mov    %edx,%ebx
  802e7e:	f7 24 24             	mull   (%esp)
  802e81:	89 c6                	mov    %eax,%esi
  802e83:	89 d1                	mov    %edx,%ecx
  802e85:	39 d3                	cmp    %edx,%ebx
  802e87:	0f 82 87 00 00 00    	jb     802f14 <__umoddi3+0x134>
  802e8d:	0f 84 91 00 00 00    	je     802f24 <__umoddi3+0x144>
  802e93:	8b 54 24 04          	mov    0x4(%esp),%edx
  802e97:	29 f2                	sub    %esi,%edx
  802e99:	19 cb                	sbb    %ecx,%ebx
  802e9b:	89 d8                	mov    %ebx,%eax
  802e9d:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  802ea1:	d3 e0                	shl    %cl,%eax
  802ea3:	89 e9                	mov    %ebp,%ecx
  802ea5:	d3 ea                	shr    %cl,%edx
  802ea7:	09 d0                	or     %edx,%eax
  802ea9:	89 e9                	mov    %ebp,%ecx
  802eab:	d3 eb                	shr    %cl,%ebx
  802ead:	89 da                	mov    %ebx,%edx
  802eaf:	83 c4 1c             	add    $0x1c,%esp
  802eb2:	5b                   	pop    %ebx
  802eb3:	5e                   	pop    %esi
  802eb4:	5f                   	pop    %edi
  802eb5:	5d                   	pop    %ebp
  802eb6:	c3                   	ret    
  802eb7:	90                   	nop
  802eb8:	89 fd                	mov    %edi,%ebp
  802eba:	85 ff                	test   %edi,%edi
  802ebc:	75 0b                	jne    802ec9 <__umoddi3+0xe9>
  802ebe:	b8 01 00 00 00       	mov    $0x1,%eax
  802ec3:	31 d2                	xor    %edx,%edx
  802ec5:	f7 f7                	div    %edi
  802ec7:	89 c5                	mov    %eax,%ebp
  802ec9:	89 f0                	mov    %esi,%eax
  802ecb:	31 d2                	xor    %edx,%edx
  802ecd:	f7 f5                	div    %ebp
  802ecf:	89 c8                	mov    %ecx,%eax
  802ed1:	f7 f5                	div    %ebp
  802ed3:	89 d0                	mov    %edx,%eax
  802ed5:	e9 44 ff ff ff       	jmp    802e1e <__umoddi3+0x3e>
  802eda:	66 90                	xchg   %ax,%ax
  802edc:	89 c8                	mov    %ecx,%eax
  802ede:	89 f2                	mov    %esi,%edx
  802ee0:	83 c4 1c             	add    $0x1c,%esp
  802ee3:	5b                   	pop    %ebx
  802ee4:	5e                   	pop    %esi
  802ee5:	5f                   	pop    %edi
  802ee6:	5d                   	pop    %ebp
  802ee7:	c3                   	ret    
  802ee8:	3b 04 24             	cmp    (%esp),%eax
  802eeb:	72 06                	jb     802ef3 <__umoddi3+0x113>
  802eed:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  802ef1:	77 0f                	ja     802f02 <__umoddi3+0x122>
  802ef3:	89 f2                	mov    %esi,%edx
  802ef5:	29 f9                	sub    %edi,%ecx
  802ef7:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  802efb:	89 14 24             	mov    %edx,(%esp)
  802efe:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802f02:	8b 44 24 04          	mov    0x4(%esp),%eax
  802f06:	8b 14 24             	mov    (%esp),%edx
  802f09:	83 c4 1c             	add    $0x1c,%esp
  802f0c:	5b                   	pop    %ebx
  802f0d:	5e                   	pop    %esi
  802f0e:	5f                   	pop    %edi
  802f0f:	5d                   	pop    %ebp
  802f10:	c3                   	ret    
  802f11:	8d 76 00             	lea    0x0(%esi),%esi
  802f14:	2b 04 24             	sub    (%esp),%eax
  802f17:	19 fa                	sbb    %edi,%edx
  802f19:	89 d1                	mov    %edx,%ecx
  802f1b:	89 c6                	mov    %eax,%esi
  802f1d:	e9 71 ff ff ff       	jmp    802e93 <__umoddi3+0xb3>
  802f22:	66 90                	xchg   %ax,%ax
  802f24:	39 44 24 04          	cmp    %eax,0x4(%esp)
  802f28:	72 ea                	jb     802f14 <__umoddi3+0x134>
  802f2a:	89 d9                	mov    %ebx,%ecx
  802f2c:	e9 62 ff ff ff       	jmp    802e93 <__umoddi3+0xb3>
