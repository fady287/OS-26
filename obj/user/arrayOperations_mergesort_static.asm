
obj/user/arrayOperations_mergesort_static:     file format elf32-i386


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
  800031:	e8 1c 00 00 00       	call   800052 <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:
#include <inc/lib.h>

void _main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	83 ec 08             	sub    $0x8,%esp
	panic("Not Implemented");
  80003e:	83 ec 04             	sub    $0x4,%esp
  800041:	68 40 1c 80 00       	push   $0x801c40
  800046:	6a 05                	push   $0x5
  800048:	68 50 1c 80 00       	push   $0x801c50
  80004d:	e8 61 02 00 00       	call   8002b3 <_panic>

00800052 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  800052:	55                   	push   %ebp
  800053:	89 e5                	mov    %esp,%ebp
  800055:	57                   	push   %edi
  800056:	56                   	push   %esi
  800057:	53                   	push   %ebx
  800058:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  80005e:	e8 ea 16 00 00       	call   80174d <sys_getenvindex>
  800063:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800066:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800069:	89 d0                	mov    %edx,%eax
  80006b:	c1 e0 03             	shl    $0x3,%eax
  80006e:	01 d0                	add    %edx,%eax
  800070:	c1 e0 07             	shl    $0x7,%eax
  800073:	01 d0                	add    %edx,%eax
  800075:	c1 e0 02             	shl    $0x2,%eax
  800078:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  80007d:	a3 20 30 80 00       	mov    %eax,0x803020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800082:	a1 20 30 80 00       	mov    0x803020,%eax
  800087:	8a 40 18             	mov    0x18(%eax),%al
  80008a:	84 c0                	test   %al,%al
  80008c:	74 0d                	je     80009b <libmain+0x49>
		binaryname = myEnv->prog_name;
  80008e:	a1 20 30 80 00       	mov    0x803020,%eax
  800093:	83 c0 18             	add    $0x18,%eax
  800096:	a3 04 30 80 00       	mov    %eax,0x803004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  80009b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80009f:	7e 0a                	jle    8000ab <libmain+0x59>
		binaryname = argv[0];
  8000a1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8000a4:	8b 00                	mov    (%eax),%eax
  8000a6:	a3 04 30 80 00       	mov    %eax,0x803004

	// call user main routine
	_main(argc, argv);
  8000ab:	83 ec 08             	sub    $0x8,%esp
  8000ae:	ff 75 0c             	pushl  0xc(%ebp)
  8000b1:	ff 75 08             	pushl  0x8(%ebp)
  8000b4:	e8 7f ff ff ff       	call   800038 <_main>
  8000b9:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  8000bc:	a1 00 30 80 00       	mov    0x803000,%eax
  8000c1:	85 c0                	test   %eax,%eax
  8000c3:	0f 84 b8 01 00 00    	je     800281 <libmain+0x22f>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8000c9:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8000cf:	bb b4 1d 80 00       	mov    $0x801db4,%ebx
  8000d4:	ba 0e 00 00 00       	mov    $0xe,%edx
  8000d9:	89 c7                	mov    %eax,%edi
  8000db:	89 de                	mov    %ebx,%esi
  8000dd:	89 d1                	mov    %edx,%ecx
  8000df:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8000e1:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  8000e7:	b9 56 00 00 00       	mov    $0x56,%ecx
  8000ec:	b0 00                	mov    $0x0,%al
  8000ee:	89 d7                	mov    %edx,%edi
  8000f0:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  8000f2:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  8000f9:	8d 45 d8             	lea    -0x28(%ebp),%eax
  8000fc:	83 ec 08             	sub    $0x8,%esp
  8000ff:	50                   	push   %eax
  800100:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800106:	50                   	push   %eax
  800107:	e8 41 18 00 00       	call   80194d <sys_utilities>
  80010c:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  80010f:	e8 c1 13 00 00       	call   8014d5 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800114:	83 ec 0c             	sub    $0xc,%esp
  800117:	68 90 1c 80 00       	push   $0x801c90
  80011c:	e8 60 04 00 00       	call   800581 <cprintf>
  800121:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800124:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800127:	85 c0                	test   %eax,%eax
  800129:	74 58                	je     800183 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  80012b:	e8 3b 18 00 00       	call   80196b <sys_get_optimal_num_faults>
  800130:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800133:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800139:	bb 18 1e 80 00       	mov    $0x801e18,%ebx
  80013e:	ba 11 00 00 00       	mov    $0x11,%edx
  800143:	89 c7                	mov    %eax,%edi
  800145:	89 de                	mov    %ebx,%esi
  800147:	89 d1                	mov    %edx,%ecx
  800149:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80014b:	8d 55 85             	lea    -0x7b(%ebp),%edx
  80014e:	b9 53 00 00 00       	mov    $0x53,%ecx
  800153:	b0 00                	mov    $0x0,%al
  800155:	89 d7                	mov    %edx,%edi
  800157:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  800159:	83 ec 08             	sub    $0x8,%esp
  80015c:	ff 75 dc             	pushl  -0x24(%ebp)
  80015f:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800165:	50                   	push   %eax
  800166:	e8 e2 17 00 00       	call   80194d <sys_utilities>
  80016b:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  80016e:	83 ec 08             	sub    $0x8,%esp
  800171:	ff 75 dc             	pushl  -0x24(%ebp)
  800174:	68 b8 1c 80 00       	push   $0x801cb8
  800179:	e8 03 04 00 00       	call   800581 <cprintf>
  80017e:	83 c4 10             	add    $0x10,%esp
  800181:	eb 59                	jmp    8001dc <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800183:	a1 20 30 80 00       	mov    0x803020,%eax
  800188:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  80018e:	a1 20 30 80 00       	mov    0x803020,%eax
  800193:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800199:	83 ec 04             	sub    $0x4,%esp
  80019c:	52                   	push   %edx
  80019d:	50                   	push   %eax
  80019e:	68 dc 1c 80 00       	push   $0x801cdc
  8001a3:	e8 d9 03 00 00       	call   800581 <cprintf>
  8001a8:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8001ab:	a1 20 30 80 00       	mov    0x803020,%eax
  8001b0:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  8001b6:	a1 20 30 80 00       	mov    0x803020,%eax
  8001bb:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  8001c1:	a1 20 30 80 00       	mov    0x803020,%eax
  8001c6:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  8001cc:	51                   	push   %ecx
  8001cd:	52                   	push   %edx
  8001ce:	50                   	push   %eax
  8001cf:	68 04 1d 80 00       	push   $0x801d04
  8001d4:	e8 a8 03 00 00       	call   800581 <cprintf>
  8001d9:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  8001dc:	a1 20 30 80 00       	mov    0x803020,%eax
  8001e1:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  8001e7:	83 ec 08             	sub    $0x8,%esp
  8001ea:	50                   	push   %eax
  8001eb:	68 5c 1d 80 00       	push   $0x801d5c
  8001f0:	e8 8c 03 00 00       	call   800581 <cprintf>
  8001f5:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  8001f8:	83 ec 0c             	sub    $0xc,%esp
  8001fb:	68 70 1d 80 00       	push   $0x801d70
  800200:	e8 7c 03 00 00       	call   800581 <cprintf>
  800205:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800208:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  80020f:	eb 29                	jmp    80023a <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800211:	a1 20 30 80 00       	mov    0x803020,%eax
  800216:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800219:	81 c2 74 04 00 00    	add    $0x474,%edx
  80021f:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  800223:	83 ec 04             	sub    $0x4,%esp
  800226:	50                   	push   %eax
  800227:	ff 75 e4             	pushl  -0x1c(%ebp)
  80022a:	68 87 1d 80 00       	push   $0x801d87
  80022f:	e8 4d 03 00 00       	call   800581 <cprintf>
  800234:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800237:	ff 45 e4             	incl   -0x1c(%ebp)
  80023a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80023e:	7e d1                	jle    800211 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800240:	83 ec 0c             	sub    $0xc,%esp
  800243:	68 96 1d 80 00       	push   $0x801d96
  800248:	e8 34 03 00 00       	call   800581 <cprintf>
  80024d:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  800250:	a1 20 30 80 00       	mov    0x803020,%eax
  800255:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  80025b:	83 ec 08             	sub    $0x8,%esp
  80025e:	50                   	push   %eax
  80025f:	68 9a 1d 80 00       	push   $0x801d9a
  800264:	e8 18 03 00 00       	call   800581 <cprintf>
  800269:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  80026c:	83 ec 0c             	sub    $0xc,%esp
  80026f:	68 90 1c 80 00       	push   $0x801c90
  800274:	e8 08 03 00 00       	call   800581 <cprintf>
  800279:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  80027c:	e8 6e 12 00 00       	call   8014ef <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800281:	e8 1f 00 00 00       	call   8002a5 <exit>
}
  800286:	90                   	nop
  800287:	8d 65 f4             	lea    -0xc(%ebp),%esp
  80028a:	5b                   	pop    %ebx
  80028b:	5e                   	pop    %esi
  80028c:	5f                   	pop    %edi
  80028d:	5d                   	pop    %ebp
  80028e:	c3                   	ret    

0080028f <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  80028f:	55                   	push   %ebp
  800290:	89 e5                	mov    %esp,%ebp
  800292:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800295:	83 ec 0c             	sub    $0xc,%esp
  800298:	6a 00                	push   $0x0
  80029a:	e8 7a 14 00 00       	call   801719 <sys_destroy_env>
  80029f:	83 c4 10             	add    $0x10,%esp
}
  8002a2:	90                   	nop
  8002a3:	c9                   	leave  
  8002a4:	c3                   	ret    

008002a5 <exit>:

void
exit(void)
{
  8002a5:	55                   	push   %ebp
  8002a6:	89 e5                	mov    %esp,%ebp
  8002a8:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8002ab:	e8 cf 14 00 00       	call   80177f <sys_exit_env>
}
  8002b0:	90                   	nop
  8002b1:	c9                   	leave  
  8002b2:	c3                   	ret    

008002b3 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  8002b3:	55                   	push   %ebp
  8002b4:	89 e5                	mov    %esp,%ebp
  8002b6:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  8002b9:	8d 45 10             	lea    0x10(%ebp),%eax
  8002bc:	83 c0 04             	add    $0x4,%eax
  8002bf:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8002c2:	a1 a8 31 a0 00       	mov    0xa031a8,%eax
  8002c7:	85 c0                	test   %eax,%eax
  8002c9:	74 16                	je     8002e1 <_panic+0x2e>
		cprintf("%s: ", argv0);
  8002cb:	a1 a8 31 a0 00       	mov    0xa031a8,%eax
  8002d0:	83 ec 08             	sub    $0x8,%esp
  8002d3:	50                   	push   %eax
  8002d4:	68 7c 1e 80 00       	push   $0x801e7c
  8002d9:	e8 a3 02 00 00       	call   800581 <cprintf>
  8002de:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8002e1:	a1 04 30 80 00       	mov    0x803004,%eax
  8002e6:	83 ec 0c             	sub    $0xc,%esp
  8002e9:	ff 75 0c             	pushl  0xc(%ebp)
  8002ec:	ff 75 08             	pushl  0x8(%ebp)
  8002ef:	50                   	push   %eax
  8002f0:	68 84 1e 80 00       	push   $0x801e84
  8002f5:	6a 74                	push   $0x74
  8002f7:	e8 b2 02 00 00       	call   8005ae <cprintf_colored>
  8002fc:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8002ff:	8b 45 10             	mov    0x10(%ebp),%eax
  800302:	83 ec 08             	sub    $0x8,%esp
  800305:	ff 75 f4             	pushl  -0xc(%ebp)
  800308:	50                   	push   %eax
  800309:	e8 04 02 00 00       	call   800512 <vcprintf>
  80030e:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  800311:	83 ec 08             	sub    $0x8,%esp
  800314:	6a 00                	push   $0x0
  800316:	68 ac 1e 80 00       	push   $0x801eac
  80031b:	e8 f2 01 00 00       	call   800512 <vcprintf>
  800320:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  800323:	e8 7d ff ff ff       	call   8002a5 <exit>

	// should not return here
	while (1) ;
  800328:	eb fe                	jmp    800328 <_panic+0x75>

0080032a <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  80032a:	55                   	push   %ebp
  80032b:	89 e5                	mov    %esp,%ebp
  80032d:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800330:	a1 20 30 80 00       	mov    0x803020,%eax
  800335:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  80033b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80033e:	39 c2                	cmp    %eax,%edx
  800340:	74 14                	je     800356 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800342:	83 ec 04             	sub    $0x4,%esp
  800345:	68 b0 1e 80 00       	push   $0x801eb0
  80034a:	6a 26                	push   $0x26
  80034c:	68 fc 1e 80 00       	push   $0x801efc
  800351:	e8 5d ff ff ff       	call   8002b3 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800356:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  80035d:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800364:	e9 c5 00 00 00       	jmp    80042e <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800369:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80036c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800373:	8b 45 08             	mov    0x8(%ebp),%eax
  800376:	01 d0                	add    %edx,%eax
  800378:	8b 00                	mov    (%eax),%eax
  80037a:	85 c0                	test   %eax,%eax
  80037c:	75 08                	jne    800386 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  80037e:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800381:	e9 a5 00 00 00       	jmp    80042b <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800386:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80038d:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800394:	eb 69                	jmp    8003ff <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800396:	a1 20 30 80 00       	mov    0x803020,%eax
  80039b:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8003a1:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8003a4:	89 d0                	mov    %edx,%eax
  8003a6:	01 c0                	add    %eax,%eax
  8003a8:	01 d0                	add    %edx,%eax
  8003aa:	c1 e0 03             	shl    $0x3,%eax
  8003ad:	01 c8                	add    %ecx,%eax
  8003af:	8a 40 04             	mov    0x4(%eax),%al
  8003b2:	84 c0                	test   %al,%al
  8003b4:	75 46                	jne    8003fc <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8003b6:	a1 20 30 80 00       	mov    0x803020,%eax
  8003bb:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8003c1:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8003c4:	89 d0                	mov    %edx,%eax
  8003c6:	01 c0                	add    %eax,%eax
  8003c8:	01 d0                	add    %edx,%eax
  8003ca:	c1 e0 03             	shl    $0x3,%eax
  8003cd:	01 c8                	add    %ecx,%eax
  8003cf:	8b 00                	mov    (%eax),%eax
  8003d1:	89 45 dc             	mov    %eax,-0x24(%ebp)
  8003d4:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8003d7:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8003dc:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  8003de:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8003e1:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8003e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8003eb:	01 c8                	add    %ecx,%eax
  8003ed:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8003ef:	39 c2                	cmp    %eax,%edx
  8003f1:	75 09                	jne    8003fc <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  8003f3:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  8003fa:	eb 15                	jmp    800411 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8003fc:	ff 45 e8             	incl   -0x18(%ebp)
  8003ff:	a1 20 30 80 00       	mov    0x803020,%eax
  800404:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  80040a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80040d:	39 c2                	cmp    %eax,%edx
  80040f:	77 85                	ja     800396 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800411:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800415:	75 14                	jne    80042b <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  800417:	83 ec 04             	sub    $0x4,%esp
  80041a:	68 08 1f 80 00       	push   $0x801f08
  80041f:	6a 3a                	push   $0x3a
  800421:	68 fc 1e 80 00       	push   $0x801efc
  800426:	e8 88 fe ff ff       	call   8002b3 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  80042b:	ff 45 f0             	incl   -0x10(%ebp)
  80042e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800431:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800434:	0f 8c 2f ff ff ff    	jl     800369 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  80043a:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800441:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800448:	eb 26                	jmp    800470 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  80044a:	a1 20 30 80 00       	mov    0x803020,%eax
  80044f:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800455:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800458:	89 d0                	mov    %edx,%eax
  80045a:	01 c0                	add    %eax,%eax
  80045c:	01 d0                	add    %edx,%eax
  80045e:	c1 e0 03             	shl    $0x3,%eax
  800461:	01 c8                	add    %ecx,%eax
  800463:	8a 40 04             	mov    0x4(%eax),%al
  800466:	3c 01                	cmp    $0x1,%al
  800468:	75 03                	jne    80046d <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  80046a:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80046d:	ff 45 e0             	incl   -0x20(%ebp)
  800470:	a1 20 30 80 00       	mov    0x803020,%eax
  800475:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  80047b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80047e:	39 c2                	cmp    %eax,%edx
  800480:	77 c8                	ja     80044a <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800482:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800485:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800488:	74 14                	je     80049e <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  80048a:	83 ec 04             	sub    $0x4,%esp
  80048d:	68 5c 1f 80 00       	push   $0x801f5c
  800492:	6a 44                	push   $0x44
  800494:	68 fc 1e 80 00       	push   $0x801efc
  800499:	e8 15 fe ff ff       	call   8002b3 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  80049e:	90                   	nop
  80049f:	c9                   	leave  
  8004a0:	c3                   	ret    

008004a1 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  8004a1:	55                   	push   %ebp
  8004a2:	89 e5                	mov    %esp,%ebp
  8004a4:	53                   	push   %ebx
  8004a5:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  8004a8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8004ab:	8b 00                	mov    (%eax),%eax
  8004ad:	8d 48 01             	lea    0x1(%eax),%ecx
  8004b0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8004b3:	89 0a                	mov    %ecx,(%edx)
  8004b5:	8b 55 08             	mov    0x8(%ebp),%edx
  8004b8:	88 d1                	mov    %dl,%cl
  8004ba:	8b 55 0c             	mov    0xc(%ebp),%edx
  8004bd:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  8004c1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8004c4:	8b 00                	mov    (%eax),%eax
  8004c6:	3d ff 00 00 00       	cmp    $0xff,%eax
  8004cb:	75 30                	jne    8004fd <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  8004cd:	8b 15 ac 31 a0 00    	mov    0xa031ac,%edx
  8004d3:	a0 40 30 80 00       	mov    0x803040,%al
  8004d8:	0f b6 c0             	movzbl %al,%eax
  8004db:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8004de:	8b 09                	mov    (%ecx),%ecx
  8004e0:	89 cb                	mov    %ecx,%ebx
  8004e2:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8004e5:	83 c1 08             	add    $0x8,%ecx
  8004e8:	52                   	push   %edx
  8004e9:	50                   	push   %eax
  8004ea:	53                   	push   %ebx
  8004eb:	51                   	push   %ecx
  8004ec:	e8 a0 0f 00 00       	call   801491 <sys_cputs>
  8004f1:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  8004f4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8004f7:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  8004fd:	8b 45 0c             	mov    0xc(%ebp),%eax
  800500:	8b 40 04             	mov    0x4(%eax),%eax
  800503:	8d 50 01             	lea    0x1(%eax),%edx
  800506:	8b 45 0c             	mov    0xc(%ebp),%eax
  800509:	89 50 04             	mov    %edx,0x4(%eax)
}
  80050c:	90                   	nop
  80050d:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800510:	c9                   	leave  
  800511:	c3                   	ret    

00800512 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800512:	55                   	push   %ebp
  800513:	89 e5                	mov    %esp,%ebp
  800515:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  80051b:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800522:	00 00 00 
	b.cnt = 0;
  800525:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  80052c:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  80052f:	ff 75 0c             	pushl  0xc(%ebp)
  800532:	ff 75 08             	pushl  0x8(%ebp)
  800535:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80053b:	50                   	push   %eax
  80053c:	68 a1 04 80 00       	push   $0x8004a1
  800541:	e8 5a 02 00 00       	call   8007a0 <vprintfmt>
  800546:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800549:	8b 15 ac 31 a0 00    	mov    0xa031ac,%edx
  80054f:	a0 40 30 80 00       	mov    0x803040,%al
  800554:	0f b6 c0             	movzbl %al,%eax
  800557:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  80055d:	52                   	push   %edx
  80055e:	50                   	push   %eax
  80055f:	51                   	push   %ecx
  800560:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800566:	83 c0 08             	add    $0x8,%eax
  800569:	50                   	push   %eax
  80056a:	e8 22 0f 00 00       	call   801491 <sys_cputs>
  80056f:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800572:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  800579:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  80057f:	c9                   	leave  
  800580:	c3                   	ret    

00800581 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800581:	55                   	push   %ebp
  800582:	89 e5                	mov    %esp,%ebp
  800584:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800587:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  80058e:	8d 45 0c             	lea    0xc(%ebp),%eax
  800591:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800594:	8b 45 08             	mov    0x8(%ebp),%eax
  800597:	83 ec 08             	sub    $0x8,%esp
  80059a:	ff 75 f4             	pushl  -0xc(%ebp)
  80059d:	50                   	push   %eax
  80059e:	e8 6f ff ff ff       	call   800512 <vcprintf>
  8005a3:	83 c4 10             	add    $0x10,%esp
  8005a6:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  8005a9:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8005ac:	c9                   	leave  
  8005ad:	c3                   	ret    

008005ae <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  8005ae:	55                   	push   %ebp
  8005af:	89 e5                	mov    %esp,%ebp
  8005b1:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8005b4:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  8005bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8005be:	c1 e0 08             	shl    $0x8,%eax
  8005c1:	a3 ac 31 a0 00       	mov    %eax,0xa031ac
	va_start(ap, fmt);
  8005c6:	8d 45 0c             	lea    0xc(%ebp),%eax
  8005c9:	83 c0 04             	add    $0x4,%eax
  8005cc:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8005cf:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005d2:	83 ec 08             	sub    $0x8,%esp
  8005d5:	ff 75 f4             	pushl  -0xc(%ebp)
  8005d8:	50                   	push   %eax
  8005d9:	e8 34 ff ff ff       	call   800512 <vcprintf>
  8005de:	83 c4 10             	add    $0x10,%esp
  8005e1:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  8005e4:	c7 05 ac 31 a0 00 00 	movl   $0x700,0xa031ac
  8005eb:	07 00 00 

	return cnt;
  8005ee:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8005f1:	c9                   	leave  
  8005f2:	c3                   	ret    

008005f3 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  8005f3:	55                   	push   %ebp
  8005f4:	89 e5                	mov    %esp,%ebp
  8005f6:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  8005f9:	e8 d7 0e 00 00       	call   8014d5 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  8005fe:	8d 45 0c             	lea    0xc(%ebp),%eax
  800601:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800604:	8b 45 08             	mov    0x8(%ebp),%eax
  800607:	83 ec 08             	sub    $0x8,%esp
  80060a:	ff 75 f4             	pushl  -0xc(%ebp)
  80060d:	50                   	push   %eax
  80060e:	e8 ff fe ff ff       	call   800512 <vcprintf>
  800613:	83 c4 10             	add    $0x10,%esp
  800616:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800619:	e8 d1 0e 00 00       	call   8014ef <sys_unlock_cons>
	return cnt;
  80061e:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800621:	c9                   	leave  
  800622:	c3                   	ret    

00800623 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800623:	55                   	push   %ebp
  800624:	89 e5                	mov    %esp,%ebp
  800626:	53                   	push   %ebx
  800627:	83 ec 14             	sub    $0x14,%esp
  80062a:	8b 45 10             	mov    0x10(%ebp),%eax
  80062d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800630:	8b 45 14             	mov    0x14(%ebp),%eax
  800633:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800636:	8b 45 18             	mov    0x18(%ebp),%eax
  800639:	ba 00 00 00 00       	mov    $0x0,%edx
  80063e:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800641:	77 55                	ja     800698 <printnum+0x75>
  800643:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800646:	72 05                	jb     80064d <printnum+0x2a>
  800648:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80064b:	77 4b                	ja     800698 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  80064d:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800650:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800653:	8b 45 18             	mov    0x18(%ebp),%eax
  800656:	ba 00 00 00 00       	mov    $0x0,%edx
  80065b:	52                   	push   %edx
  80065c:	50                   	push   %eax
  80065d:	ff 75 f4             	pushl  -0xc(%ebp)
  800660:	ff 75 f0             	pushl  -0x10(%ebp)
  800663:	e8 74 13 00 00       	call   8019dc <__udivdi3>
  800668:	83 c4 10             	add    $0x10,%esp
  80066b:	83 ec 04             	sub    $0x4,%esp
  80066e:	ff 75 20             	pushl  0x20(%ebp)
  800671:	53                   	push   %ebx
  800672:	ff 75 18             	pushl  0x18(%ebp)
  800675:	52                   	push   %edx
  800676:	50                   	push   %eax
  800677:	ff 75 0c             	pushl  0xc(%ebp)
  80067a:	ff 75 08             	pushl  0x8(%ebp)
  80067d:	e8 a1 ff ff ff       	call   800623 <printnum>
  800682:	83 c4 20             	add    $0x20,%esp
  800685:	eb 1a                	jmp    8006a1 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800687:	83 ec 08             	sub    $0x8,%esp
  80068a:	ff 75 0c             	pushl  0xc(%ebp)
  80068d:	ff 75 20             	pushl  0x20(%ebp)
  800690:	8b 45 08             	mov    0x8(%ebp),%eax
  800693:	ff d0                	call   *%eax
  800695:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800698:	ff 4d 1c             	decl   0x1c(%ebp)
  80069b:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  80069f:	7f e6                	jg     800687 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8006a1:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8006a4:	bb 00 00 00 00       	mov    $0x0,%ebx
  8006a9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8006ac:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8006af:	53                   	push   %ebx
  8006b0:	51                   	push   %ecx
  8006b1:	52                   	push   %edx
  8006b2:	50                   	push   %eax
  8006b3:	e8 34 14 00 00       	call   801aec <__umoddi3>
  8006b8:	83 c4 10             	add    $0x10,%esp
  8006bb:	05 d4 21 80 00       	add    $0x8021d4,%eax
  8006c0:	8a 00                	mov    (%eax),%al
  8006c2:	0f be c0             	movsbl %al,%eax
  8006c5:	83 ec 08             	sub    $0x8,%esp
  8006c8:	ff 75 0c             	pushl  0xc(%ebp)
  8006cb:	50                   	push   %eax
  8006cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8006cf:	ff d0                	call   *%eax
  8006d1:	83 c4 10             	add    $0x10,%esp
}
  8006d4:	90                   	nop
  8006d5:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8006d8:	c9                   	leave  
  8006d9:	c3                   	ret    

008006da <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  8006da:	55                   	push   %ebp
  8006db:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8006dd:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8006e1:	7e 1c                	jle    8006ff <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  8006e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8006e6:	8b 00                	mov    (%eax),%eax
  8006e8:	8d 50 08             	lea    0x8(%eax),%edx
  8006eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8006ee:	89 10                	mov    %edx,(%eax)
  8006f0:	8b 45 08             	mov    0x8(%ebp),%eax
  8006f3:	8b 00                	mov    (%eax),%eax
  8006f5:	83 e8 08             	sub    $0x8,%eax
  8006f8:	8b 50 04             	mov    0x4(%eax),%edx
  8006fb:	8b 00                	mov    (%eax),%eax
  8006fd:	eb 40                	jmp    80073f <getuint+0x65>
	else if (lflag)
  8006ff:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800703:	74 1e                	je     800723 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800705:	8b 45 08             	mov    0x8(%ebp),%eax
  800708:	8b 00                	mov    (%eax),%eax
  80070a:	8d 50 04             	lea    0x4(%eax),%edx
  80070d:	8b 45 08             	mov    0x8(%ebp),%eax
  800710:	89 10                	mov    %edx,(%eax)
  800712:	8b 45 08             	mov    0x8(%ebp),%eax
  800715:	8b 00                	mov    (%eax),%eax
  800717:	83 e8 04             	sub    $0x4,%eax
  80071a:	8b 00                	mov    (%eax),%eax
  80071c:	ba 00 00 00 00       	mov    $0x0,%edx
  800721:	eb 1c                	jmp    80073f <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800723:	8b 45 08             	mov    0x8(%ebp),%eax
  800726:	8b 00                	mov    (%eax),%eax
  800728:	8d 50 04             	lea    0x4(%eax),%edx
  80072b:	8b 45 08             	mov    0x8(%ebp),%eax
  80072e:	89 10                	mov    %edx,(%eax)
  800730:	8b 45 08             	mov    0x8(%ebp),%eax
  800733:	8b 00                	mov    (%eax),%eax
  800735:	83 e8 04             	sub    $0x4,%eax
  800738:	8b 00                	mov    (%eax),%eax
  80073a:	ba 00 00 00 00       	mov    $0x0,%edx
}
  80073f:	5d                   	pop    %ebp
  800740:	c3                   	ret    

00800741 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800741:	55                   	push   %ebp
  800742:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800744:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800748:	7e 1c                	jle    800766 <getint+0x25>
		return va_arg(*ap, long long);
  80074a:	8b 45 08             	mov    0x8(%ebp),%eax
  80074d:	8b 00                	mov    (%eax),%eax
  80074f:	8d 50 08             	lea    0x8(%eax),%edx
  800752:	8b 45 08             	mov    0x8(%ebp),%eax
  800755:	89 10                	mov    %edx,(%eax)
  800757:	8b 45 08             	mov    0x8(%ebp),%eax
  80075a:	8b 00                	mov    (%eax),%eax
  80075c:	83 e8 08             	sub    $0x8,%eax
  80075f:	8b 50 04             	mov    0x4(%eax),%edx
  800762:	8b 00                	mov    (%eax),%eax
  800764:	eb 38                	jmp    80079e <getint+0x5d>
	else if (lflag)
  800766:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80076a:	74 1a                	je     800786 <getint+0x45>
		return va_arg(*ap, long);
  80076c:	8b 45 08             	mov    0x8(%ebp),%eax
  80076f:	8b 00                	mov    (%eax),%eax
  800771:	8d 50 04             	lea    0x4(%eax),%edx
  800774:	8b 45 08             	mov    0x8(%ebp),%eax
  800777:	89 10                	mov    %edx,(%eax)
  800779:	8b 45 08             	mov    0x8(%ebp),%eax
  80077c:	8b 00                	mov    (%eax),%eax
  80077e:	83 e8 04             	sub    $0x4,%eax
  800781:	8b 00                	mov    (%eax),%eax
  800783:	99                   	cltd   
  800784:	eb 18                	jmp    80079e <getint+0x5d>
	else
		return va_arg(*ap, int);
  800786:	8b 45 08             	mov    0x8(%ebp),%eax
  800789:	8b 00                	mov    (%eax),%eax
  80078b:	8d 50 04             	lea    0x4(%eax),%edx
  80078e:	8b 45 08             	mov    0x8(%ebp),%eax
  800791:	89 10                	mov    %edx,(%eax)
  800793:	8b 45 08             	mov    0x8(%ebp),%eax
  800796:	8b 00                	mov    (%eax),%eax
  800798:	83 e8 04             	sub    $0x4,%eax
  80079b:	8b 00                	mov    (%eax),%eax
  80079d:	99                   	cltd   
}
  80079e:	5d                   	pop    %ebp
  80079f:	c3                   	ret    

008007a0 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8007a0:	55                   	push   %ebp
  8007a1:	89 e5                	mov    %esp,%ebp
  8007a3:	56                   	push   %esi
  8007a4:	53                   	push   %ebx
  8007a5:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8007a8:	eb 17                	jmp    8007c1 <vprintfmt+0x21>
			if (ch == '\0')
  8007aa:	85 db                	test   %ebx,%ebx
  8007ac:	0f 84 c1 03 00 00    	je     800b73 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8007b2:	83 ec 08             	sub    $0x8,%esp
  8007b5:	ff 75 0c             	pushl  0xc(%ebp)
  8007b8:	53                   	push   %ebx
  8007b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8007bc:	ff d0                	call   *%eax
  8007be:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8007c1:	8b 45 10             	mov    0x10(%ebp),%eax
  8007c4:	8d 50 01             	lea    0x1(%eax),%edx
  8007c7:	89 55 10             	mov    %edx,0x10(%ebp)
  8007ca:	8a 00                	mov    (%eax),%al
  8007cc:	0f b6 d8             	movzbl %al,%ebx
  8007cf:	83 fb 25             	cmp    $0x25,%ebx
  8007d2:	75 d6                	jne    8007aa <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  8007d4:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  8007d8:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  8007df:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  8007e6:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  8007ed:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  8007f4:	8b 45 10             	mov    0x10(%ebp),%eax
  8007f7:	8d 50 01             	lea    0x1(%eax),%edx
  8007fa:	89 55 10             	mov    %edx,0x10(%ebp)
  8007fd:	8a 00                	mov    (%eax),%al
  8007ff:	0f b6 d8             	movzbl %al,%ebx
  800802:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800805:	83 f8 5b             	cmp    $0x5b,%eax
  800808:	0f 87 3d 03 00 00    	ja     800b4b <vprintfmt+0x3ab>
  80080e:	8b 04 85 f8 21 80 00 	mov    0x8021f8(,%eax,4),%eax
  800815:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800817:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  80081b:	eb d7                	jmp    8007f4 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  80081d:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800821:	eb d1                	jmp    8007f4 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800823:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  80082a:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80082d:	89 d0                	mov    %edx,%eax
  80082f:	c1 e0 02             	shl    $0x2,%eax
  800832:	01 d0                	add    %edx,%eax
  800834:	01 c0                	add    %eax,%eax
  800836:	01 d8                	add    %ebx,%eax
  800838:	83 e8 30             	sub    $0x30,%eax
  80083b:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  80083e:	8b 45 10             	mov    0x10(%ebp),%eax
  800841:	8a 00                	mov    (%eax),%al
  800843:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800846:	83 fb 2f             	cmp    $0x2f,%ebx
  800849:	7e 3e                	jle    800889 <vprintfmt+0xe9>
  80084b:	83 fb 39             	cmp    $0x39,%ebx
  80084e:	7f 39                	jg     800889 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800850:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800853:	eb d5                	jmp    80082a <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800855:	8b 45 14             	mov    0x14(%ebp),%eax
  800858:	83 c0 04             	add    $0x4,%eax
  80085b:	89 45 14             	mov    %eax,0x14(%ebp)
  80085e:	8b 45 14             	mov    0x14(%ebp),%eax
  800861:	83 e8 04             	sub    $0x4,%eax
  800864:	8b 00                	mov    (%eax),%eax
  800866:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800869:	eb 1f                	jmp    80088a <vprintfmt+0xea>

		case '.':
			if (width < 0)
  80086b:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80086f:	79 83                	jns    8007f4 <vprintfmt+0x54>
				width = 0;
  800871:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800878:	e9 77 ff ff ff       	jmp    8007f4 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  80087d:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800884:	e9 6b ff ff ff       	jmp    8007f4 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800889:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  80088a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80088e:	0f 89 60 ff ff ff    	jns    8007f4 <vprintfmt+0x54>
				width = precision, precision = -1;
  800894:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800897:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  80089a:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  8008a1:	e9 4e ff ff ff       	jmp    8007f4 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8008a6:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8008a9:	e9 46 ff ff ff       	jmp    8007f4 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8008ae:	8b 45 14             	mov    0x14(%ebp),%eax
  8008b1:	83 c0 04             	add    $0x4,%eax
  8008b4:	89 45 14             	mov    %eax,0x14(%ebp)
  8008b7:	8b 45 14             	mov    0x14(%ebp),%eax
  8008ba:	83 e8 04             	sub    $0x4,%eax
  8008bd:	8b 00                	mov    (%eax),%eax
  8008bf:	83 ec 08             	sub    $0x8,%esp
  8008c2:	ff 75 0c             	pushl  0xc(%ebp)
  8008c5:	50                   	push   %eax
  8008c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8008c9:	ff d0                	call   *%eax
  8008cb:	83 c4 10             	add    $0x10,%esp
			break;
  8008ce:	e9 9b 02 00 00       	jmp    800b6e <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  8008d3:	8b 45 14             	mov    0x14(%ebp),%eax
  8008d6:	83 c0 04             	add    $0x4,%eax
  8008d9:	89 45 14             	mov    %eax,0x14(%ebp)
  8008dc:	8b 45 14             	mov    0x14(%ebp),%eax
  8008df:	83 e8 04             	sub    $0x4,%eax
  8008e2:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  8008e4:	85 db                	test   %ebx,%ebx
  8008e6:	79 02                	jns    8008ea <vprintfmt+0x14a>
				err = -err;
  8008e8:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  8008ea:	83 fb 64             	cmp    $0x64,%ebx
  8008ed:	7f 0b                	jg     8008fa <vprintfmt+0x15a>
  8008ef:	8b 34 9d 40 20 80 00 	mov    0x802040(,%ebx,4),%esi
  8008f6:	85 f6                	test   %esi,%esi
  8008f8:	75 19                	jne    800913 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  8008fa:	53                   	push   %ebx
  8008fb:	68 e5 21 80 00       	push   $0x8021e5
  800900:	ff 75 0c             	pushl  0xc(%ebp)
  800903:	ff 75 08             	pushl  0x8(%ebp)
  800906:	e8 70 02 00 00       	call   800b7b <printfmt>
  80090b:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  80090e:	e9 5b 02 00 00       	jmp    800b6e <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800913:	56                   	push   %esi
  800914:	68 ee 21 80 00       	push   $0x8021ee
  800919:	ff 75 0c             	pushl  0xc(%ebp)
  80091c:	ff 75 08             	pushl  0x8(%ebp)
  80091f:	e8 57 02 00 00       	call   800b7b <printfmt>
  800924:	83 c4 10             	add    $0x10,%esp
			break;
  800927:	e9 42 02 00 00       	jmp    800b6e <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  80092c:	8b 45 14             	mov    0x14(%ebp),%eax
  80092f:	83 c0 04             	add    $0x4,%eax
  800932:	89 45 14             	mov    %eax,0x14(%ebp)
  800935:	8b 45 14             	mov    0x14(%ebp),%eax
  800938:	83 e8 04             	sub    $0x4,%eax
  80093b:	8b 30                	mov    (%eax),%esi
  80093d:	85 f6                	test   %esi,%esi
  80093f:	75 05                	jne    800946 <vprintfmt+0x1a6>
				p = "(null)";
  800941:	be f1 21 80 00       	mov    $0x8021f1,%esi
			if (width > 0 && padc != '-')
  800946:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80094a:	7e 6d                	jle    8009b9 <vprintfmt+0x219>
  80094c:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800950:	74 67                	je     8009b9 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800952:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800955:	83 ec 08             	sub    $0x8,%esp
  800958:	50                   	push   %eax
  800959:	56                   	push   %esi
  80095a:	e8 1e 03 00 00       	call   800c7d <strnlen>
  80095f:	83 c4 10             	add    $0x10,%esp
  800962:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800965:	eb 16                	jmp    80097d <vprintfmt+0x1dd>
					putch(padc, putdat);
  800967:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  80096b:	83 ec 08             	sub    $0x8,%esp
  80096e:	ff 75 0c             	pushl  0xc(%ebp)
  800971:	50                   	push   %eax
  800972:	8b 45 08             	mov    0x8(%ebp),%eax
  800975:	ff d0                	call   *%eax
  800977:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  80097a:	ff 4d e4             	decl   -0x1c(%ebp)
  80097d:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800981:	7f e4                	jg     800967 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800983:	eb 34                	jmp    8009b9 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800985:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800989:	74 1c                	je     8009a7 <vprintfmt+0x207>
  80098b:	83 fb 1f             	cmp    $0x1f,%ebx
  80098e:	7e 05                	jle    800995 <vprintfmt+0x1f5>
  800990:	83 fb 7e             	cmp    $0x7e,%ebx
  800993:	7e 12                	jle    8009a7 <vprintfmt+0x207>
					putch('?', putdat);
  800995:	83 ec 08             	sub    $0x8,%esp
  800998:	ff 75 0c             	pushl  0xc(%ebp)
  80099b:	6a 3f                	push   $0x3f
  80099d:	8b 45 08             	mov    0x8(%ebp),%eax
  8009a0:	ff d0                	call   *%eax
  8009a2:	83 c4 10             	add    $0x10,%esp
  8009a5:	eb 0f                	jmp    8009b6 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8009a7:	83 ec 08             	sub    $0x8,%esp
  8009aa:	ff 75 0c             	pushl  0xc(%ebp)
  8009ad:	53                   	push   %ebx
  8009ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8009b1:	ff d0                	call   *%eax
  8009b3:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8009b6:	ff 4d e4             	decl   -0x1c(%ebp)
  8009b9:	89 f0                	mov    %esi,%eax
  8009bb:	8d 70 01             	lea    0x1(%eax),%esi
  8009be:	8a 00                	mov    (%eax),%al
  8009c0:	0f be d8             	movsbl %al,%ebx
  8009c3:	85 db                	test   %ebx,%ebx
  8009c5:	74 24                	je     8009eb <vprintfmt+0x24b>
  8009c7:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8009cb:	78 b8                	js     800985 <vprintfmt+0x1e5>
  8009cd:	ff 4d e0             	decl   -0x20(%ebp)
  8009d0:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8009d4:	79 af                	jns    800985 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8009d6:	eb 13                	jmp    8009eb <vprintfmt+0x24b>
				putch(' ', putdat);
  8009d8:	83 ec 08             	sub    $0x8,%esp
  8009db:	ff 75 0c             	pushl  0xc(%ebp)
  8009de:	6a 20                	push   $0x20
  8009e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8009e3:	ff d0                	call   *%eax
  8009e5:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8009e8:	ff 4d e4             	decl   -0x1c(%ebp)
  8009eb:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8009ef:	7f e7                	jg     8009d8 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  8009f1:	e9 78 01 00 00       	jmp    800b6e <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  8009f6:	83 ec 08             	sub    $0x8,%esp
  8009f9:	ff 75 e8             	pushl  -0x18(%ebp)
  8009fc:	8d 45 14             	lea    0x14(%ebp),%eax
  8009ff:	50                   	push   %eax
  800a00:	e8 3c fd ff ff       	call   800741 <getint>
  800a05:	83 c4 10             	add    $0x10,%esp
  800a08:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a0b:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800a0e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800a11:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800a14:	85 d2                	test   %edx,%edx
  800a16:	79 23                	jns    800a3b <vprintfmt+0x29b>
				putch('-', putdat);
  800a18:	83 ec 08             	sub    $0x8,%esp
  800a1b:	ff 75 0c             	pushl  0xc(%ebp)
  800a1e:	6a 2d                	push   $0x2d
  800a20:	8b 45 08             	mov    0x8(%ebp),%eax
  800a23:	ff d0                	call   *%eax
  800a25:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800a28:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800a2b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800a2e:	f7 d8                	neg    %eax
  800a30:	83 d2 00             	adc    $0x0,%edx
  800a33:	f7 da                	neg    %edx
  800a35:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a38:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800a3b:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800a42:	e9 bc 00 00 00       	jmp    800b03 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800a47:	83 ec 08             	sub    $0x8,%esp
  800a4a:	ff 75 e8             	pushl  -0x18(%ebp)
  800a4d:	8d 45 14             	lea    0x14(%ebp),%eax
  800a50:	50                   	push   %eax
  800a51:	e8 84 fc ff ff       	call   8006da <getuint>
  800a56:	83 c4 10             	add    $0x10,%esp
  800a59:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a5c:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800a5f:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800a66:	e9 98 00 00 00       	jmp    800b03 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800a6b:	83 ec 08             	sub    $0x8,%esp
  800a6e:	ff 75 0c             	pushl  0xc(%ebp)
  800a71:	6a 58                	push   $0x58
  800a73:	8b 45 08             	mov    0x8(%ebp),%eax
  800a76:	ff d0                	call   *%eax
  800a78:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800a7b:	83 ec 08             	sub    $0x8,%esp
  800a7e:	ff 75 0c             	pushl  0xc(%ebp)
  800a81:	6a 58                	push   $0x58
  800a83:	8b 45 08             	mov    0x8(%ebp),%eax
  800a86:	ff d0                	call   *%eax
  800a88:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800a8b:	83 ec 08             	sub    $0x8,%esp
  800a8e:	ff 75 0c             	pushl  0xc(%ebp)
  800a91:	6a 58                	push   $0x58
  800a93:	8b 45 08             	mov    0x8(%ebp),%eax
  800a96:	ff d0                	call   *%eax
  800a98:	83 c4 10             	add    $0x10,%esp
			break;
  800a9b:	e9 ce 00 00 00       	jmp    800b6e <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800aa0:	83 ec 08             	sub    $0x8,%esp
  800aa3:	ff 75 0c             	pushl  0xc(%ebp)
  800aa6:	6a 30                	push   $0x30
  800aa8:	8b 45 08             	mov    0x8(%ebp),%eax
  800aab:	ff d0                	call   *%eax
  800aad:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800ab0:	83 ec 08             	sub    $0x8,%esp
  800ab3:	ff 75 0c             	pushl  0xc(%ebp)
  800ab6:	6a 78                	push   $0x78
  800ab8:	8b 45 08             	mov    0x8(%ebp),%eax
  800abb:	ff d0                	call   *%eax
  800abd:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800ac0:	8b 45 14             	mov    0x14(%ebp),%eax
  800ac3:	83 c0 04             	add    $0x4,%eax
  800ac6:	89 45 14             	mov    %eax,0x14(%ebp)
  800ac9:	8b 45 14             	mov    0x14(%ebp),%eax
  800acc:	83 e8 04             	sub    $0x4,%eax
  800acf:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800ad1:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ad4:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800adb:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800ae2:	eb 1f                	jmp    800b03 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800ae4:	83 ec 08             	sub    $0x8,%esp
  800ae7:	ff 75 e8             	pushl  -0x18(%ebp)
  800aea:	8d 45 14             	lea    0x14(%ebp),%eax
  800aed:	50                   	push   %eax
  800aee:	e8 e7 fb ff ff       	call   8006da <getuint>
  800af3:	83 c4 10             	add    $0x10,%esp
  800af6:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800af9:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800afc:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800b03:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800b07:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800b0a:	83 ec 04             	sub    $0x4,%esp
  800b0d:	52                   	push   %edx
  800b0e:	ff 75 e4             	pushl  -0x1c(%ebp)
  800b11:	50                   	push   %eax
  800b12:	ff 75 f4             	pushl  -0xc(%ebp)
  800b15:	ff 75 f0             	pushl  -0x10(%ebp)
  800b18:	ff 75 0c             	pushl  0xc(%ebp)
  800b1b:	ff 75 08             	pushl  0x8(%ebp)
  800b1e:	e8 00 fb ff ff       	call   800623 <printnum>
  800b23:	83 c4 20             	add    $0x20,%esp
			break;
  800b26:	eb 46                	jmp    800b6e <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800b28:	83 ec 08             	sub    $0x8,%esp
  800b2b:	ff 75 0c             	pushl  0xc(%ebp)
  800b2e:	53                   	push   %ebx
  800b2f:	8b 45 08             	mov    0x8(%ebp),%eax
  800b32:	ff d0                	call   *%eax
  800b34:	83 c4 10             	add    $0x10,%esp
			break;
  800b37:	eb 35                	jmp    800b6e <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800b39:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  800b40:	eb 2c                	jmp    800b6e <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800b42:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  800b49:	eb 23                	jmp    800b6e <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800b4b:	83 ec 08             	sub    $0x8,%esp
  800b4e:	ff 75 0c             	pushl  0xc(%ebp)
  800b51:	6a 25                	push   $0x25
  800b53:	8b 45 08             	mov    0x8(%ebp),%eax
  800b56:	ff d0                	call   *%eax
  800b58:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800b5b:	ff 4d 10             	decl   0x10(%ebp)
  800b5e:	eb 03                	jmp    800b63 <vprintfmt+0x3c3>
  800b60:	ff 4d 10             	decl   0x10(%ebp)
  800b63:	8b 45 10             	mov    0x10(%ebp),%eax
  800b66:	48                   	dec    %eax
  800b67:	8a 00                	mov    (%eax),%al
  800b69:	3c 25                	cmp    $0x25,%al
  800b6b:	75 f3                	jne    800b60 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800b6d:	90                   	nop
		}
	}
  800b6e:	e9 35 fc ff ff       	jmp    8007a8 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800b73:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800b74:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800b77:	5b                   	pop    %ebx
  800b78:	5e                   	pop    %esi
  800b79:	5d                   	pop    %ebp
  800b7a:	c3                   	ret    

00800b7b <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800b7b:	55                   	push   %ebp
  800b7c:	89 e5                	mov    %esp,%ebp
  800b7e:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800b81:	8d 45 10             	lea    0x10(%ebp),%eax
  800b84:	83 c0 04             	add    $0x4,%eax
  800b87:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800b8a:	8b 45 10             	mov    0x10(%ebp),%eax
  800b8d:	ff 75 f4             	pushl  -0xc(%ebp)
  800b90:	50                   	push   %eax
  800b91:	ff 75 0c             	pushl  0xc(%ebp)
  800b94:	ff 75 08             	pushl  0x8(%ebp)
  800b97:	e8 04 fc ff ff       	call   8007a0 <vprintfmt>
  800b9c:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800b9f:	90                   	nop
  800ba0:	c9                   	leave  
  800ba1:	c3                   	ret    

00800ba2 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800ba2:	55                   	push   %ebp
  800ba3:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800ba5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ba8:	8b 40 08             	mov    0x8(%eax),%eax
  800bab:	8d 50 01             	lea    0x1(%eax),%edx
  800bae:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bb1:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800bb4:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bb7:	8b 10                	mov    (%eax),%edx
  800bb9:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bbc:	8b 40 04             	mov    0x4(%eax),%eax
  800bbf:	39 c2                	cmp    %eax,%edx
  800bc1:	73 12                	jae    800bd5 <sprintputch+0x33>
		*b->buf++ = ch;
  800bc3:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bc6:	8b 00                	mov    (%eax),%eax
  800bc8:	8d 48 01             	lea    0x1(%eax),%ecx
  800bcb:	8b 55 0c             	mov    0xc(%ebp),%edx
  800bce:	89 0a                	mov    %ecx,(%edx)
  800bd0:	8b 55 08             	mov    0x8(%ebp),%edx
  800bd3:	88 10                	mov    %dl,(%eax)
}
  800bd5:	90                   	nop
  800bd6:	5d                   	pop    %ebp
  800bd7:	c3                   	ret    

00800bd8 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800bd8:	55                   	push   %ebp
  800bd9:	89 e5                	mov    %esp,%ebp
  800bdb:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800bde:	8b 45 08             	mov    0x8(%ebp),%eax
  800be1:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800be4:	8b 45 0c             	mov    0xc(%ebp),%eax
  800be7:	8d 50 ff             	lea    -0x1(%eax),%edx
  800bea:	8b 45 08             	mov    0x8(%ebp),%eax
  800bed:	01 d0                	add    %edx,%eax
  800bef:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800bf2:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800bf9:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800bfd:	74 06                	je     800c05 <vsnprintf+0x2d>
  800bff:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800c03:	7f 07                	jg     800c0c <vsnprintf+0x34>
		return -E_INVAL;
  800c05:	b8 03 00 00 00       	mov    $0x3,%eax
  800c0a:	eb 20                	jmp    800c2c <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800c0c:	ff 75 14             	pushl  0x14(%ebp)
  800c0f:	ff 75 10             	pushl  0x10(%ebp)
  800c12:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800c15:	50                   	push   %eax
  800c16:	68 a2 0b 80 00       	push   $0x800ba2
  800c1b:	e8 80 fb ff ff       	call   8007a0 <vprintfmt>
  800c20:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800c23:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800c26:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800c29:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800c2c:	c9                   	leave  
  800c2d:	c3                   	ret    

00800c2e <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800c2e:	55                   	push   %ebp
  800c2f:	89 e5                	mov    %esp,%ebp
  800c31:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800c34:	8d 45 10             	lea    0x10(%ebp),%eax
  800c37:	83 c0 04             	add    $0x4,%eax
  800c3a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800c3d:	8b 45 10             	mov    0x10(%ebp),%eax
  800c40:	ff 75 f4             	pushl  -0xc(%ebp)
  800c43:	50                   	push   %eax
  800c44:	ff 75 0c             	pushl  0xc(%ebp)
  800c47:	ff 75 08             	pushl  0x8(%ebp)
  800c4a:	e8 89 ff ff ff       	call   800bd8 <vsnprintf>
  800c4f:	83 c4 10             	add    $0x10,%esp
  800c52:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800c55:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800c58:	c9                   	leave  
  800c59:	c3                   	ret    

00800c5a <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800c5a:	55                   	push   %ebp
  800c5b:	89 e5                	mov    %esp,%ebp
  800c5d:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800c60:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800c67:	eb 06                	jmp    800c6f <strlen+0x15>
		n++;
  800c69:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800c6c:	ff 45 08             	incl   0x8(%ebp)
  800c6f:	8b 45 08             	mov    0x8(%ebp),%eax
  800c72:	8a 00                	mov    (%eax),%al
  800c74:	84 c0                	test   %al,%al
  800c76:	75 f1                	jne    800c69 <strlen+0xf>
		n++;
	return n;
  800c78:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800c7b:	c9                   	leave  
  800c7c:	c3                   	ret    

00800c7d <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800c7d:	55                   	push   %ebp
  800c7e:	89 e5                	mov    %esp,%ebp
  800c80:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800c83:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800c8a:	eb 09                	jmp    800c95 <strnlen+0x18>
		n++;
  800c8c:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800c8f:	ff 45 08             	incl   0x8(%ebp)
  800c92:	ff 4d 0c             	decl   0xc(%ebp)
  800c95:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800c99:	74 09                	je     800ca4 <strnlen+0x27>
  800c9b:	8b 45 08             	mov    0x8(%ebp),%eax
  800c9e:	8a 00                	mov    (%eax),%al
  800ca0:	84 c0                	test   %al,%al
  800ca2:	75 e8                	jne    800c8c <strnlen+0xf>
		n++;
	return n;
  800ca4:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800ca7:	c9                   	leave  
  800ca8:	c3                   	ret    

00800ca9 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800ca9:	55                   	push   %ebp
  800caa:	89 e5                	mov    %esp,%ebp
  800cac:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800caf:	8b 45 08             	mov    0x8(%ebp),%eax
  800cb2:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800cb5:	90                   	nop
  800cb6:	8b 45 08             	mov    0x8(%ebp),%eax
  800cb9:	8d 50 01             	lea    0x1(%eax),%edx
  800cbc:	89 55 08             	mov    %edx,0x8(%ebp)
  800cbf:	8b 55 0c             	mov    0xc(%ebp),%edx
  800cc2:	8d 4a 01             	lea    0x1(%edx),%ecx
  800cc5:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800cc8:	8a 12                	mov    (%edx),%dl
  800cca:	88 10                	mov    %dl,(%eax)
  800ccc:	8a 00                	mov    (%eax),%al
  800cce:	84 c0                	test   %al,%al
  800cd0:	75 e4                	jne    800cb6 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800cd2:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800cd5:	c9                   	leave  
  800cd6:	c3                   	ret    

00800cd7 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800cd7:	55                   	push   %ebp
  800cd8:	89 e5                	mov    %esp,%ebp
  800cda:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800cdd:	8b 45 08             	mov    0x8(%ebp),%eax
  800ce0:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800ce3:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800cea:	eb 1f                	jmp    800d0b <strncpy+0x34>
		*dst++ = *src;
  800cec:	8b 45 08             	mov    0x8(%ebp),%eax
  800cef:	8d 50 01             	lea    0x1(%eax),%edx
  800cf2:	89 55 08             	mov    %edx,0x8(%ebp)
  800cf5:	8b 55 0c             	mov    0xc(%ebp),%edx
  800cf8:	8a 12                	mov    (%edx),%dl
  800cfa:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800cfc:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cff:	8a 00                	mov    (%eax),%al
  800d01:	84 c0                	test   %al,%al
  800d03:	74 03                	je     800d08 <strncpy+0x31>
			src++;
  800d05:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800d08:	ff 45 fc             	incl   -0x4(%ebp)
  800d0b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d0e:	3b 45 10             	cmp    0x10(%ebp),%eax
  800d11:	72 d9                	jb     800cec <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800d13:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800d16:	c9                   	leave  
  800d17:	c3                   	ret    

00800d18 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800d18:	55                   	push   %ebp
  800d19:	89 e5                	mov    %esp,%ebp
  800d1b:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800d1e:	8b 45 08             	mov    0x8(%ebp),%eax
  800d21:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800d24:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800d28:	74 30                	je     800d5a <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800d2a:	eb 16                	jmp    800d42 <strlcpy+0x2a>
			*dst++ = *src++;
  800d2c:	8b 45 08             	mov    0x8(%ebp),%eax
  800d2f:	8d 50 01             	lea    0x1(%eax),%edx
  800d32:	89 55 08             	mov    %edx,0x8(%ebp)
  800d35:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d38:	8d 4a 01             	lea    0x1(%edx),%ecx
  800d3b:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800d3e:	8a 12                	mov    (%edx),%dl
  800d40:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800d42:	ff 4d 10             	decl   0x10(%ebp)
  800d45:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800d49:	74 09                	je     800d54 <strlcpy+0x3c>
  800d4b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d4e:	8a 00                	mov    (%eax),%al
  800d50:	84 c0                	test   %al,%al
  800d52:	75 d8                	jne    800d2c <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800d54:	8b 45 08             	mov    0x8(%ebp),%eax
  800d57:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800d5a:	8b 55 08             	mov    0x8(%ebp),%edx
  800d5d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d60:	29 c2                	sub    %eax,%edx
  800d62:	89 d0                	mov    %edx,%eax
}
  800d64:	c9                   	leave  
  800d65:	c3                   	ret    

00800d66 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800d66:	55                   	push   %ebp
  800d67:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800d69:	eb 06                	jmp    800d71 <strcmp+0xb>
		p++, q++;
  800d6b:	ff 45 08             	incl   0x8(%ebp)
  800d6e:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800d71:	8b 45 08             	mov    0x8(%ebp),%eax
  800d74:	8a 00                	mov    (%eax),%al
  800d76:	84 c0                	test   %al,%al
  800d78:	74 0e                	je     800d88 <strcmp+0x22>
  800d7a:	8b 45 08             	mov    0x8(%ebp),%eax
  800d7d:	8a 10                	mov    (%eax),%dl
  800d7f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d82:	8a 00                	mov    (%eax),%al
  800d84:	38 c2                	cmp    %al,%dl
  800d86:	74 e3                	je     800d6b <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800d88:	8b 45 08             	mov    0x8(%ebp),%eax
  800d8b:	8a 00                	mov    (%eax),%al
  800d8d:	0f b6 d0             	movzbl %al,%edx
  800d90:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d93:	8a 00                	mov    (%eax),%al
  800d95:	0f b6 c0             	movzbl %al,%eax
  800d98:	29 c2                	sub    %eax,%edx
  800d9a:	89 d0                	mov    %edx,%eax
}
  800d9c:	5d                   	pop    %ebp
  800d9d:	c3                   	ret    

00800d9e <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800d9e:	55                   	push   %ebp
  800d9f:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800da1:	eb 09                	jmp    800dac <strncmp+0xe>
		n--, p++, q++;
  800da3:	ff 4d 10             	decl   0x10(%ebp)
  800da6:	ff 45 08             	incl   0x8(%ebp)
  800da9:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800dac:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800db0:	74 17                	je     800dc9 <strncmp+0x2b>
  800db2:	8b 45 08             	mov    0x8(%ebp),%eax
  800db5:	8a 00                	mov    (%eax),%al
  800db7:	84 c0                	test   %al,%al
  800db9:	74 0e                	je     800dc9 <strncmp+0x2b>
  800dbb:	8b 45 08             	mov    0x8(%ebp),%eax
  800dbe:	8a 10                	mov    (%eax),%dl
  800dc0:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dc3:	8a 00                	mov    (%eax),%al
  800dc5:	38 c2                	cmp    %al,%dl
  800dc7:	74 da                	je     800da3 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800dc9:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800dcd:	75 07                	jne    800dd6 <strncmp+0x38>
		return 0;
  800dcf:	b8 00 00 00 00       	mov    $0x0,%eax
  800dd4:	eb 14                	jmp    800dea <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800dd6:	8b 45 08             	mov    0x8(%ebp),%eax
  800dd9:	8a 00                	mov    (%eax),%al
  800ddb:	0f b6 d0             	movzbl %al,%edx
  800dde:	8b 45 0c             	mov    0xc(%ebp),%eax
  800de1:	8a 00                	mov    (%eax),%al
  800de3:	0f b6 c0             	movzbl %al,%eax
  800de6:	29 c2                	sub    %eax,%edx
  800de8:	89 d0                	mov    %edx,%eax
}
  800dea:	5d                   	pop    %ebp
  800deb:	c3                   	ret    

00800dec <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800dec:	55                   	push   %ebp
  800ded:	89 e5                	mov    %esp,%ebp
  800def:	83 ec 04             	sub    $0x4,%esp
  800df2:	8b 45 0c             	mov    0xc(%ebp),%eax
  800df5:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800df8:	eb 12                	jmp    800e0c <strchr+0x20>
		if (*s == c)
  800dfa:	8b 45 08             	mov    0x8(%ebp),%eax
  800dfd:	8a 00                	mov    (%eax),%al
  800dff:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800e02:	75 05                	jne    800e09 <strchr+0x1d>
			return (char *) s;
  800e04:	8b 45 08             	mov    0x8(%ebp),%eax
  800e07:	eb 11                	jmp    800e1a <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800e09:	ff 45 08             	incl   0x8(%ebp)
  800e0c:	8b 45 08             	mov    0x8(%ebp),%eax
  800e0f:	8a 00                	mov    (%eax),%al
  800e11:	84 c0                	test   %al,%al
  800e13:	75 e5                	jne    800dfa <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800e15:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800e1a:	c9                   	leave  
  800e1b:	c3                   	ret    

00800e1c <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800e1c:	55                   	push   %ebp
  800e1d:	89 e5                	mov    %esp,%ebp
  800e1f:	83 ec 04             	sub    $0x4,%esp
  800e22:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e25:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800e28:	eb 0d                	jmp    800e37 <strfind+0x1b>
		if (*s == c)
  800e2a:	8b 45 08             	mov    0x8(%ebp),%eax
  800e2d:	8a 00                	mov    (%eax),%al
  800e2f:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800e32:	74 0e                	je     800e42 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800e34:	ff 45 08             	incl   0x8(%ebp)
  800e37:	8b 45 08             	mov    0x8(%ebp),%eax
  800e3a:	8a 00                	mov    (%eax),%al
  800e3c:	84 c0                	test   %al,%al
  800e3e:	75 ea                	jne    800e2a <strfind+0xe>
  800e40:	eb 01                	jmp    800e43 <strfind+0x27>
		if (*s == c)
			break;
  800e42:	90                   	nop
	return (char *) s;
  800e43:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800e46:	c9                   	leave  
  800e47:	c3                   	ret    

00800e48 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800e48:	55                   	push   %ebp
  800e49:	89 e5                	mov    %esp,%ebp
  800e4b:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800e4e:	8b 45 08             	mov    0x8(%ebp),%eax
  800e51:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800e54:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800e58:	76 63                	jbe    800ebd <memset+0x75>
		uint64 data_block = c;
  800e5a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e5d:	99                   	cltd   
  800e5e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800e61:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800e64:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800e67:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800e6a:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800e6e:	c1 e0 08             	shl    $0x8,%eax
  800e71:	09 45 f0             	or     %eax,-0x10(%ebp)
  800e74:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800e77:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800e7a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800e7d:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800e81:	c1 e0 10             	shl    $0x10,%eax
  800e84:	09 45 f0             	or     %eax,-0x10(%ebp)
  800e87:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800e8a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800e8d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800e90:	89 c2                	mov    %eax,%edx
  800e92:	b8 00 00 00 00       	mov    $0x0,%eax
  800e97:	09 45 f0             	or     %eax,-0x10(%ebp)
  800e9a:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800e9d:	eb 18                	jmp    800eb7 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800e9f:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800ea2:	8d 41 08             	lea    0x8(%ecx),%eax
  800ea5:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800ea8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800eab:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800eae:	89 01                	mov    %eax,(%ecx)
  800eb0:	89 51 04             	mov    %edx,0x4(%ecx)
  800eb3:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800eb7:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800ebb:	77 e2                	ja     800e9f <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800ebd:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ec1:	74 23                	je     800ee6 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800ec3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800ec6:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800ec9:	eb 0e                	jmp    800ed9 <memset+0x91>
			*p8++ = (uint8)c;
  800ecb:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800ece:	8d 50 01             	lea    0x1(%eax),%edx
  800ed1:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800ed4:	8b 55 0c             	mov    0xc(%ebp),%edx
  800ed7:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800ed9:	8b 45 10             	mov    0x10(%ebp),%eax
  800edc:	8d 50 ff             	lea    -0x1(%eax),%edx
  800edf:	89 55 10             	mov    %edx,0x10(%ebp)
  800ee2:	85 c0                	test   %eax,%eax
  800ee4:	75 e5                	jne    800ecb <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800ee6:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800ee9:	c9                   	leave  
  800eea:	c3                   	ret    

00800eeb <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800eeb:	55                   	push   %ebp
  800eec:	89 e5                	mov    %esp,%ebp
  800eee:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800ef1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ef4:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800ef7:	8b 45 08             	mov    0x8(%ebp),%eax
  800efa:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800efd:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f01:	76 24                	jbe    800f27 <memcpy+0x3c>
		while(n >= 8){
  800f03:	eb 1c                	jmp    800f21 <memcpy+0x36>
			*d64 = *s64;
  800f05:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f08:	8b 50 04             	mov    0x4(%eax),%edx
  800f0b:	8b 00                	mov    (%eax),%eax
  800f0d:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  800f10:	89 01                	mov    %eax,(%ecx)
  800f12:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  800f15:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  800f19:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  800f1d:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  800f21:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f25:	77 de                	ja     800f05 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  800f27:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f2b:	74 31                	je     800f5e <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  800f2d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f30:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  800f33:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800f36:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  800f39:	eb 16                	jmp    800f51 <memcpy+0x66>
			*d8++ = *s8++;
  800f3b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f3e:	8d 50 01             	lea    0x1(%eax),%edx
  800f41:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800f44:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f47:	8d 4a 01             	lea    0x1(%edx),%ecx
  800f4a:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  800f4d:	8a 12                	mov    (%edx),%dl
  800f4f:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  800f51:	8b 45 10             	mov    0x10(%ebp),%eax
  800f54:	8d 50 ff             	lea    -0x1(%eax),%edx
  800f57:	89 55 10             	mov    %edx,0x10(%ebp)
  800f5a:	85 c0                	test   %eax,%eax
  800f5c:	75 dd                	jne    800f3b <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  800f5e:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f61:	c9                   	leave  
  800f62:	c3                   	ret    

00800f63 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  800f63:	55                   	push   %ebp
  800f64:	89 e5                	mov    %esp,%ebp
  800f66:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  800f69:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f6c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  800f6f:	8b 45 08             	mov    0x8(%ebp),%eax
  800f72:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  800f75:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f78:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800f7b:	73 50                	jae    800fcd <memmove+0x6a>
  800f7d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800f80:	8b 45 10             	mov    0x10(%ebp),%eax
  800f83:	01 d0                	add    %edx,%eax
  800f85:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800f88:	76 43                	jbe    800fcd <memmove+0x6a>
		s += n;
  800f8a:	8b 45 10             	mov    0x10(%ebp),%eax
  800f8d:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  800f90:	8b 45 10             	mov    0x10(%ebp),%eax
  800f93:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  800f96:	eb 10                	jmp    800fa8 <memmove+0x45>
			*--d = *--s;
  800f98:	ff 4d f8             	decl   -0x8(%ebp)
  800f9b:	ff 4d fc             	decl   -0x4(%ebp)
  800f9e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fa1:	8a 10                	mov    (%eax),%dl
  800fa3:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800fa6:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  800fa8:	8b 45 10             	mov    0x10(%ebp),%eax
  800fab:	8d 50 ff             	lea    -0x1(%eax),%edx
  800fae:	89 55 10             	mov    %edx,0x10(%ebp)
  800fb1:	85 c0                	test   %eax,%eax
  800fb3:	75 e3                	jne    800f98 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  800fb5:	eb 23                	jmp    800fda <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  800fb7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800fba:	8d 50 01             	lea    0x1(%eax),%edx
  800fbd:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800fc0:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800fc3:	8d 4a 01             	lea    0x1(%edx),%ecx
  800fc6:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  800fc9:	8a 12                	mov    (%edx),%dl
  800fcb:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  800fcd:	8b 45 10             	mov    0x10(%ebp),%eax
  800fd0:	8d 50 ff             	lea    -0x1(%eax),%edx
  800fd3:	89 55 10             	mov    %edx,0x10(%ebp)
  800fd6:	85 c0                	test   %eax,%eax
  800fd8:	75 dd                	jne    800fb7 <memmove+0x54>
			*d++ = *s++;

	return dst;
  800fda:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800fdd:	c9                   	leave  
  800fde:	c3                   	ret    

00800fdf <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  800fdf:	55                   	push   %ebp
  800fe0:	89 e5                	mov    %esp,%ebp
  800fe2:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  800fe5:	8b 45 08             	mov    0x8(%ebp),%eax
  800fe8:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  800feb:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fee:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  800ff1:	eb 2a                	jmp    80101d <memcmp+0x3e>
		if (*s1 != *s2)
  800ff3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800ff6:	8a 10                	mov    (%eax),%dl
  800ff8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800ffb:	8a 00                	mov    (%eax),%al
  800ffd:	38 c2                	cmp    %al,%dl
  800fff:	74 16                	je     801017 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  801001:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801004:	8a 00                	mov    (%eax),%al
  801006:	0f b6 d0             	movzbl %al,%edx
  801009:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80100c:	8a 00                	mov    (%eax),%al
  80100e:	0f b6 c0             	movzbl %al,%eax
  801011:	29 c2                	sub    %eax,%edx
  801013:	89 d0                	mov    %edx,%eax
  801015:	eb 18                	jmp    80102f <memcmp+0x50>
		s1++, s2++;
  801017:	ff 45 fc             	incl   -0x4(%ebp)
  80101a:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  80101d:	8b 45 10             	mov    0x10(%ebp),%eax
  801020:	8d 50 ff             	lea    -0x1(%eax),%edx
  801023:	89 55 10             	mov    %edx,0x10(%ebp)
  801026:	85 c0                	test   %eax,%eax
  801028:	75 c9                	jne    800ff3 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  80102a:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80102f:	c9                   	leave  
  801030:	c3                   	ret    

00801031 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  801031:	55                   	push   %ebp
  801032:	89 e5                	mov    %esp,%ebp
  801034:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  801037:	8b 55 08             	mov    0x8(%ebp),%edx
  80103a:	8b 45 10             	mov    0x10(%ebp),%eax
  80103d:	01 d0                	add    %edx,%eax
  80103f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801042:	eb 15                	jmp    801059 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801044:	8b 45 08             	mov    0x8(%ebp),%eax
  801047:	8a 00                	mov    (%eax),%al
  801049:	0f b6 d0             	movzbl %al,%edx
  80104c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80104f:	0f b6 c0             	movzbl %al,%eax
  801052:	39 c2                	cmp    %eax,%edx
  801054:	74 0d                	je     801063 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  801056:	ff 45 08             	incl   0x8(%ebp)
  801059:	8b 45 08             	mov    0x8(%ebp),%eax
  80105c:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80105f:	72 e3                	jb     801044 <memfind+0x13>
  801061:	eb 01                	jmp    801064 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801063:	90                   	nop
	return (void *) s;
  801064:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801067:	c9                   	leave  
  801068:	c3                   	ret    

00801069 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  801069:	55                   	push   %ebp
  80106a:	89 e5                	mov    %esp,%ebp
  80106c:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  80106f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801076:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80107d:	eb 03                	jmp    801082 <strtol+0x19>
		s++;
  80107f:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801082:	8b 45 08             	mov    0x8(%ebp),%eax
  801085:	8a 00                	mov    (%eax),%al
  801087:	3c 20                	cmp    $0x20,%al
  801089:	74 f4                	je     80107f <strtol+0x16>
  80108b:	8b 45 08             	mov    0x8(%ebp),%eax
  80108e:	8a 00                	mov    (%eax),%al
  801090:	3c 09                	cmp    $0x9,%al
  801092:	74 eb                	je     80107f <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801094:	8b 45 08             	mov    0x8(%ebp),%eax
  801097:	8a 00                	mov    (%eax),%al
  801099:	3c 2b                	cmp    $0x2b,%al
  80109b:	75 05                	jne    8010a2 <strtol+0x39>
		s++;
  80109d:	ff 45 08             	incl   0x8(%ebp)
  8010a0:	eb 13                	jmp    8010b5 <strtol+0x4c>
	else if (*s == '-')
  8010a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8010a5:	8a 00                	mov    (%eax),%al
  8010a7:	3c 2d                	cmp    $0x2d,%al
  8010a9:	75 0a                	jne    8010b5 <strtol+0x4c>
		s++, neg = 1;
  8010ab:	ff 45 08             	incl   0x8(%ebp)
  8010ae:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  8010b5:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8010b9:	74 06                	je     8010c1 <strtol+0x58>
  8010bb:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8010bf:	75 20                	jne    8010e1 <strtol+0x78>
  8010c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8010c4:	8a 00                	mov    (%eax),%al
  8010c6:	3c 30                	cmp    $0x30,%al
  8010c8:	75 17                	jne    8010e1 <strtol+0x78>
  8010ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8010cd:	40                   	inc    %eax
  8010ce:	8a 00                	mov    (%eax),%al
  8010d0:	3c 78                	cmp    $0x78,%al
  8010d2:	75 0d                	jne    8010e1 <strtol+0x78>
		s += 2, base = 16;
  8010d4:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  8010d8:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  8010df:	eb 28                	jmp    801109 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  8010e1:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8010e5:	75 15                	jne    8010fc <strtol+0x93>
  8010e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8010ea:	8a 00                	mov    (%eax),%al
  8010ec:	3c 30                	cmp    $0x30,%al
  8010ee:	75 0c                	jne    8010fc <strtol+0x93>
		s++, base = 8;
  8010f0:	ff 45 08             	incl   0x8(%ebp)
  8010f3:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  8010fa:	eb 0d                	jmp    801109 <strtol+0xa0>
	else if (base == 0)
  8010fc:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801100:	75 07                	jne    801109 <strtol+0xa0>
		base = 10;
  801102:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801109:	8b 45 08             	mov    0x8(%ebp),%eax
  80110c:	8a 00                	mov    (%eax),%al
  80110e:	3c 2f                	cmp    $0x2f,%al
  801110:	7e 19                	jle    80112b <strtol+0xc2>
  801112:	8b 45 08             	mov    0x8(%ebp),%eax
  801115:	8a 00                	mov    (%eax),%al
  801117:	3c 39                	cmp    $0x39,%al
  801119:	7f 10                	jg     80112b <strtol+0xc2>
			dig = *s - '0';
  80111b:	8b 45 08             	mov    0x8(%ebp),%eax
  80111e:	8a 00                	mov    (%eax),%al
  801120:	0f be c0             	movsbl %al,%eax
  801123:	83 e8 30             	sub    $0x30,%eax
  801126:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801129:	eb 42                	jmp    80116d <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  80112b:	8b 45 08             	mov    0x8(%ebp),%eax
  80112e:	8a 00                	mov    (%eax),%al
  801130:	3c 60                	cmp    $0x60,%al
  801132:	7e 19                	jle    80114d <strtol+0xe4>
  801134:	8b 45 08             	mov    0x8(%ebp),%eax
  801137:	8a 00                	mov    (%eax),%al
  801139:	3c 7a                	cmp    $0x7a,%al
  80113b:	7f 10                	jg     80114d <strtol+0xe4>
			dig = *s - 'a' + 10;
  80113d:	8b 45 08             	mov    0x8(%ebp),%eax
  801140:	8a 00                	mov    (%eax),%al
  801142:	0f be c0             	movsbl %al,%eax
  801145:	83 e8 57             	sub    $0x57,%eax
  801148:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80114b:	eb 20                	jmp    80116d <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  80114d:	8b 45 08             	mov    0x8(%ebp),%eax
  801150:	8a 00                	mov    (%eax),%al
  801152:	3c 40                	cmp    $0x40,%al
  801154:	7e 39                	jle    80118f <strtol+0x126>
  801156:	8b 45 08             	mov    0x8(%ebp),%eax
  801159:	8a 00                	mov    (%eax),%al
  80115b:	3c 5a                	cmp    $0x5a,%al
  80115d:	7f 30                	jg     80118f <strtol+0x126>
			dig = *s - 'A' + 10;
  80115f:	8b 45 08             	mov    0x8(%ebp),%eax
  801162:	8a 00                	mov    (%eax),%al
  801164:	0f be c0             	movsbl %al,%eax
  801167:	83 e8 37             	sub    $0x37,%eax
  80116a:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  80116d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801170:	3b 45 10             	cmp    0x10(%ebp),%eax
  801173:	7d 19                	jge    80118e <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801175:	ff 45 08             	incl   0x8(%ebp)
  801178:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80117b:	0f af 45 10          	imul   0x10(%ebp),%eax
  80117f:	89 c2                	mov    %eax,%edx
  801181:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801184:	01 d0                	add    %edx,%eax
  801186:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801189:	e9 7b ff ff ff       	jmp    801109 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  80118e:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  80118f:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801193:	74 08                	je     80119d <strtol+0x134>
		*endptr = (char *) s;
  801195:	8b 45 0c             	mov    0xc(%ebp),%eax
  801198:	8b 55 08             	mov    0x8(%ebp),%edx
  80119b:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  80119d:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8011a1:	74 07                	je     8011aa <strtol+0x141>
  8011a3:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011a6:	f7 d8                	neg    %eax
  8011a8:	eb 03                	jmp    8011ad <strtol+0x144>
  8011aa:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8011ad:	c9                   	leave  
  8011ae:	c3                   	ret    

008011af <ltostr>:

void
ltostr(long value, char *str)
{
  8011af:	55                   	push   %ebp
  8011b0:	89 e5                	mov    %esp,%ebp
  8011b2:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  8011b5:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  8011bc:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8011c3:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8011c7:	79 13                	jns    8011dc <ltostr+0x2d>
	{
		neg = 1;
  8011c9:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  8011d0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011d3:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  8011d6:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  8011d9:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  8011dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8011df:	b9 0a 00 00 00       	mov    $0xa,%ecx
  8011e4:	99                   	cltd   
  8011e5:	f7 f9                	idiv   %ecx
  8011e7:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  8011ea:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011ed:	8d 50 01             	lea    0x1(%eax),%edx
  8011f0:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8011f3:	89 c2                	mov    %eax,%edx
  8011f5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011f8:	01 d0                	add    %edx,%eax
  8011fa:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8011fd:	83 c2 30             	add    $0x30,%edx
  801200:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801202:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801205:	b8 67 66 66 66       	mov    $0x66666667,%eax
  80120a:	f7 e9                	imul   %ecx
  80120c:	c1 fa 02             	sar    $0x2,%edx
  80120f:	89 c8                	mov    %ecx,%eax
  801211:	c1 f8 1f             	sar    $0x1f,%eax
  801214:	29 c2                	sub    %eax,%edx
  801216:	89 d0                	mov    %edx,%eax
  801218:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  80121b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80121f:	75 bb                	jne    8011dc <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801221:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801228:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80122b:	48                   	dec    %eax
  80122c:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  80122f:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801233:	74 3d                	je     801272 <ltostr+0xc3>
		start = 1 ;
  801235:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  80123c:	eb 34                	jmp    801272 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  80123e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801241:	8b 45 0c             	mov    0xc(%ebp),%eax
  801244:	01 d0                	add    %edx,%eax
  801246:	8a 00                	mov    (%eax),%al
  801248:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  80124b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80124e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801251:	01 c2                	add    %eax,%edx
  801253:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801256:	8b 45 0c             	mov    0xc(%ebp),%eax
  801259:	01 c8                	add    %ecx,%eax
  80125b:	8a 00                	mov    (%eax),%al
  80125d:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  80125f:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801262:	8b 45 0c             	mov    0xc(%ebp),%eax
  801265:	01 c2                	add    %eax,%edx
  801267:	8a 45 eb             	mov    -0x15(%ebp),%al
  80126a:	88 02                	mov    %al,(%edx)
		start++ ;
  80126c:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  80126f:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801272:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801275:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801278:	7c c4                	jl     80123e <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  80127a:	8b 55 f8             	mov    -0x8(%ebp),%edx
  80127d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801280:	01 d0                	add    %edx,%eax
  801282:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801285:	90                   	nop
  801286:	c9                   	leave  
  801287:	c3                   	ret    

00801288 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801288:	55                   	push   %ebp
  801289:	89 e5                	mov    %esp,%ebp
  80128b:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  80128e:	ff 75 08             	pushl  0x8(%ebp)
  801291:	e8 c4 f9 ff ff       	call   800c5a <strlen>
  801296:	83 c4 04             	add    $0x4,%esp
  801299:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  80129c:	ff 75 0c             	pushl  0xc(%ebp)
  80129f:	e8 b6 f9 ff ff       	call   800c5a <strlen>
  8012a4:	83 c4 04             	add    $0x4,%esp
  8012a7:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  8012aa:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8012b1:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8012b8:	eb 17                	jmp    8012d1 <strcconcat+0x49>
		final[s] = str1[s] ;
  8012ba:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8012bd:	8b 45 10             	mov    0x10(%ebp),%eax
  8012c0:	01 c2                	add    %eax,%edx
  8012c2:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8012c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8012c8:	01 c8                	add    %ecx,%eax
  8012ca:	8a 00                	mov    (%eax),%al
  8012cc:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  8012ce:	ff 45 fc             	incl   -0x4(%ebp)
  8012d1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8012d4:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8012d7:	7c e1                	jl     8012ba <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  8012d9:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  8012e0:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8012e7:	eb 1f                	jmp    801308 <strcconcat+0x80>
		final[s++] = str2[i] ;
  8012e9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8012ec:	8d 50 01             	lea    0x1(%eax),%edx
  8012ef:	89 55 fc             	mov    %edx,-0x4(%ebp)
  8012f2:	89 c2                	mov    %eax,%edx
  8012f4:	8b 45 10             	mov    0x10(%ebp),%eax
  8012f7:	01 c2                	add    %eax,%edx
  8012f9:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8012fc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012ff:	01 c8                	add    %ecx,%eax
  801301:	8a 00                	mov    (%eax),%al
  801303:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801305:	ff 45 f8             	incl   -0x8(%ebp)
  801308:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80130b:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80130e:	7c d9                	jl     8012e9 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801310:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801313:	8b 45 10             	mov    0x10(%ebp),%eax
  801316:	01 d0                	add    %edx,%eax
  801318:	c6 00 00             	movb   $0x0,(%eax)
}
  80131b:	90                   	nop
  80131c:	c9                   	leave  
  80131d:	c3                   	ret    

0080131e <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  80131e:	55                   	push   %ebp
  80131f:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801321:	8b 45 14             	mov    0x14(%ebp),%eax
  801324:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  80132a:	8b 45 14             	mov    0x14(%ebp),%eax
  80132d:	8b 00                	mov    (%eax),%eax
  80132f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801336:	8b 45 10             	mov    0x10(%ebp),%eax
  801339:	01 d0                	add    %edx,%eax
  80133b:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801341:	eb 0c                	jmp    80134f <strsplit+0x31>
			*string++ = 0;
  801343:	8b 45 08             	mov    0x8(%ebp),%eax
  801346:	8d 50 01             	lea    0x1(%eax),%edx
  801349:	89 55 08             	mov    %edx,0x8(%ebp)
  80134c:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  80134f:	8b 45 08             	mov    0x8(%ebp),%eax
  801352:	8a 00                	mov    (%eax),%al
  801354:	84 c0                	test   %al,%al
  801356:	74 18                	je     801370 <strsplit+0x52>
  801358:	8b 45 08             	mov    0x8(%ebp),%eax
  80135b:	8a 00                	mov    (%eax),%al
  80135d:	0f be c0             	movsbl %al,%eax
  801360:	50                   	push   %eax
  801361:	ff 75 0c             	pushl  0xc(%ebp)
  801364:	e8 83 fa ff ff       	call   800dec <strchr>
  801369:	83 c4 08             	add    $0x8,%esp
  80136c:	85 c0                	test   %eax,%eax
  80136e:	75 d3                	jne    801343 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801370:	8b 45 08             	mov    0x8(%ebp),%eax
  801373:	8a 00                	mov    (%eax),%al
  801375:	84 c0                	test   %al,%al
  801377:	74 5a                	je     8013d3 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801379:	8b 45 14             	mov    0x14(%ebp),%eax
  80137c:	8b 00                	mov    (%eax),%eax
  80137e:	83 f8 0f             	cmp    $0xf,%eax
  801381:	75 07                	jne    80138a <strsplit+0x6c>
		{
			return 0;
  801383:	b8 00 00 00 00       	mov    $0x0,%eax
  801388:	eb 66                	jmp    8013f0 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  80138a:	8b 45 14             	mov    0x14(%ebp),%eax
  80138d:	8b 00                	mov    (%eax),%eax
  80138f:	8d 48 01             	lea    0x1(%eax),%ecx
  801392:	8b 55 14             	mov    0x14(%ebp),%edx
  801395:	89 0a                	mov    %ecx,(%edx)
  801397:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80139e:	8b 45 10             	mov    0x10(%ebp),%eax
  8013a1:	01 c2                	add    %eax,%edx
  8013a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8013a6:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  8013a8:	eb 03                	jmp    8013ad <strsplit+0x8f>
			string++;
  8013aa:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  8013ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8013b0:	8a 00                	mov    (%eax),%al
  8013b2:	84 c0                	test   %al,%al
  8013b4:	74 8b                	je     801341 <strsplit+0x23>
  8013b6:	8b 45 08             	mov    0x8(%ebp),%eax
  8013b9:	8a 00                	mov    (%eax),%al
  8013bb:	0f be c0             	movsbl %al,%eax
  8013be:	50                   	push   %eax
  8013bf:	ff 75 0c             	pushl  0xc(%ebp)
  8013c2:	e8 25 fa ff ff       	call   800dec <strchr>
  8013c7:	83 c4 08             	add    $0x8,%esp
  8013ca:	85 c0                	test   %eax,%eax
  8013cc:	74 dc                	je     8013aa <strsplit+0x8c>
			string++;
	}
  8013ce:	e9 6e ff ff ff       	jmp    801341 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  8013d3:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  8013d4:	8b 45 14             	mov    0x14(%ebp),%eax
  8013d7:	8b 00                	mov    (%eax),%eax
  8013d9:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8013e0:	8b 45 10             	mov    0x10(%ebp),%eax
  8013e3:	01 d0                	add    %edx,%eax
  8013e5:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  8013eb:	b8 01 00 00 00       	mov    $0x1,%eax
}
  8013f0:	c9                   	leave  
  8013f1:	c3                   	ret    

008013f2 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  8013f2:	55                   	push   %ebp
  8013f3:	89 e5                	mov    %esp,%ebp
  8013f5:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  8013f8:	8b 45 08             	mov    0x8(%ebp),%eax
  8013fb:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  8013fe:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801405:	eb 4a                	jmp    801451 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801407:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80140a:	8b 45 08             	mov    0x8(%ebp),%eax
  80140d:	01 c2                	add    %eax,%edx
  80140f:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801412:	8b 45 0c             	mov    0xc(%ebp),%eax
  801415:	01 c8                	add    %ecx,%eax
  801417:	8a 00                	mov    (%eax),%al
  801419:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  80141b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80141e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801421:	01 d0                	add    %edx,%eax
  801423:	8a 00                	mov    (%eax),%al
  801425:	3c 40                	cmp    $0x40,%al
  801427:	7e 25                	jle    80144e <str2lower+0x5c>
  801429:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80142c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80142f:	01 d0                	add    %edx,%eax
  801431:	8a 00                	mov    (%eax),%al
  801433:	3c 5a                	cmp    $0x5a,%al
  801435:	7f 17                	jg     80144e <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801437:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80143a:	8b 45 08             	mov    0x8(%ebp),%eax
  80143d:	01 d0                	add    %edx,%eax
  80143f:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801442:	8b 55 08             	mov    0x8(%ebp),%edx
  801445:	01 ca                	add    %ecx,%edx
  801447:	8a 12                	mov    (%edx),%dl
  801449:	83 c2 20             	add    $0x20,%edx
  80144c:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  80144e:	ff 45 fc             	incl   -0x4(%ebp)
  801451:	ff 75 0c             	pushl  0xc(%ebp)
  801454:	e8 01 f8 ff ff       	call   800c5a <strlen>
  801459:	83 c4 04             	add    $0x4,%esp
  80145c:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80145f:	7f a6                	jg     801407 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801461:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801464:	c9                   	leave  
  801465:	c3                   	ret    

00801466 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801466:	55                   	push   %ebp
  801467:	89 e5                	mov    %esp,%ebp
  801469:	57                   	push   %edi
  80146a:	56                   	push   %esi
  80146b:	53                   	push   %ebx
  80146c:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  80146f:	8b 45 08             	mov    0x8(%ebp),%eax
  801472:	8b 55 0c             	mov    0xc(%ebp),%edx
  801475:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801478:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80147b:	8b 7d 18             	mov    0x18(%ebp),%edi
  80147e:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801481:	cd 30                	int    $0x30
  801483:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801486:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801489:	83 c4 10             	add    $0x10,%esp
  80148c:	5b                   	pop    %ebx
  80148d:	5e                   	pop    %esi
  80148e:	5f                   	pop    %edi
  80148f:	5d                   	pop    %ebp
  801490:	c3                   	ret    

00801491 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801491:	55                   	push   %ebp
  801492:	89 e5                	mov    %esp,%ebp
  801494:	83 ec 04             	sub    $0x4,%esp
  801497:	8b 45 10             	mov    0x10(%ebp),%eax
  80149a:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  80149d:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8014a0:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8014a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8014a7:	6a 00                	push   $0x0
  8014a9:	51                   	push   %ecx
  8014aa:	52                   	push   %edx
  8014ab:	ff 75 0c             	pushl  0xc(%ebp)
  8014ae:	50                   	push   %eax
  8014af:	6a 00                	push   $0x0
  8014b1:	e8 b0 ff ff ff       	call   801466 <syscall>
  8014b6:	83 c4 18             	add    $0x18,%esp
}
  8014b9:	90                   	nop
  8014ba:	c9                   	leave  
  8014bb:	c3                   	ret    

008014bc <sys_cgetc>:

int
sys_cgetc(void)
{
  8014bc:	55                   	push   %ebp
  8014bd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8014bf:	6a 00                	push   $0x0
  8014c1:	6a 00                	push   $0x0
  8014c3:	6a 00                	push   $0x0
  8014c5:	6a 00                	push   $0x0
  8014c7:	6a 00                	push   $0x0
  8014c9:	6a 02                	push   $0x2
  8014cb:	e8 96 ff ff ff       	call   801466 <syscall>
  8014d0:	83 c4 18             	add    $0x18,%esp
}
  8014d3:	c9                   	leave  
  8014d4:	c3                   	ret    

008014d5 <sys_lock_cons>:

void sys_lock_cons(void)
{
  8014d5:	55                   	push   %ebp
  8014d6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  8014d8:	6a 00                	push   $0x0
  8014da:	6a 00                	push   $0x0
  8014dc:	6a 00                	push   $0x0
  8014de:	6a 00                	push   $0x0
  8014e0:	6a 00                	push   $0x0
  8014e2:	6a 03                	push   $0x3
  8014e4:	e8 7d ff ff ff       	call   801466 <syscall>
  8014e9:	83 c4 18             	add    $0x18,%esp
}
  8014ec:	90                   	nop
  8014ed:	c9                   	leave  
  8014ee:	c3                   	ret    

008014ef <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8014ef:	55                   	push   %ebp
  8014f0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8014f2:	6a 00                	push   $0x0
  8014f4:	6a 00                	push   $0x0
  8014f6:	6a 00                	push   $0x0
  8014f8:	6a 00                	push   $0x0
  8014fa:	6a 00                	push   $0x0
  8014fc:	6a 04                	push   $0x4
  8014fe:	e8 63 ff ff ff       	call   801466 <syscall>
  801503:	83 c4 18             	add    $0x18,%esp
}
  801506:	90                   	nop
  801507:	c9                   	leave  
  801508:	c3                   	ret    

00801509 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801509:	55                   	push   %ebp
  80150a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  80150c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80150f:	8b 45 08             	mov    0x8(%ebp),%eax
  801512:	6a 00                	push   $0x0
  801514:	6a 00                	push   $0x0
  801516:	6a 00                	push   $0x0
  801518:	52                   	push   %edx
  801519:	50                   	push   %eax
  80151a:	6a 08                	push   $0x8
  80151c:	e8 45 ff ff ff       	call   801466 <syscall>
  801521:	83 c4 18             	add    $0x18,%esp
}
  801524:	c9                   	leave  
  801525:	c3                   	ret    

00801526 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801526:	55                   	push   %ebp
  801527:	89 e5                	mov    %esp,%ebp
  801529:	56                   	push   %esi
  80152a:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  80152b:	8b 75 18             	mov    0x18(%ebp),%esi
  80152e:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801531:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801534:	8b 55 0c             	mov    0xc(%ebp),%edx
  801537:	8b 45 08             	mov    0x8(%ebp),%eax
  80153a:	56                   	push   %esi
  80153b:	53                   	push   %ebx
  80153c:	51                   	push   %ecx
  80153d:	52                   	push   %edx
  80153e:	50                   	push   %eax
  80153f:	6a 09                	push   $0x9
  801541:	e8 20 ff ff ff       	call   801466 <syscall>
  801546:	83 c4 18             	add    $0x18,%esp
}
  801549:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80154c:	5b                   	pop    %ebx
  80154d:	5e                   	pop    %esi
  80154e:	5d                   	pop    %ebp
  80154f:	c3                   	ret    

00801550 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801550:	55                   	push   %ebp
  801551:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801553:	6a 00                	push   $0x0
  801555:	6a 00                	push   $0x0
  801557:	6a 00                	push   $0x0
  801559:	6a 00                	push   $0x0
  80155b:	ff 75 08             	pushl  0x8(%ebp)
  80155e:	6a 0a                	push   $0xa
  801560:	e8 01 ff ff ff       	call   801466 <syscall>
  801565:	83 c4 18             	add    $0x18,%esp
}
  801568:	c9                   	leave  
  801569:	c3                   	ret    

0080156a <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  80156a:	55                   	push   %ebp
  80156b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  80156d:	6a 00                	push   $0x0
  80156f:	6a 00                	push   $0x0
  801571:	6a 00                	push   $0x0
  801573:	ff 75 0c             	pushl  0xc(%ebp)
  801576:	ff 75 08             	pushl  0x8(%ebp)
  801579:	6a 0b                	push   $0xb
  80157b:	e8 e6 fe ff ff       	call   801466 <syscall>
  801580:	83 c4 18             	add    $0x18,%esp
}
  801583:	c9                   	leave  
  801584:	c3                   	ret    

00801585 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801585:	55                   	push   %ebp
  801586:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801588:	6a 00                	push   $0x0
  80158a:	6a 00                	push   $0x0
  80158c:	6a 00                	push   $0x0
  80158e:	6a 00                	push   $0x0
  801590:	6a 00                	push   $0x0
  801592:	6a 0c                	push   $0xc
  801594:	e8 cd fe ff ff       	call   801466 <syscall>
  801599:	83 c4 18             	add    $0x18,%esp
}
  80159c:	c9                   	leave  
  80159d:	c3                   	ret    

0080159e <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  80159e:	55                   	push   %ebp
  80159f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8015a1:	6a 00                	push   $0x0
  8015a3:	6a 00                	push   $0x0
  8015a5:	6a 00                	push   $0x0
  8015a7:	6a 00                	push   $0x0
  8015a9:	6a 00                	push   $0x0
  8015ab:	6a 0d                	push   $0xd
  8015ad:	e8 b4 fe ff ff       	call   801466 <syscall>
  8015b2:	83 c4 18             	add    $0x18,%esp
}
  8015b5:	c9                   	leave  
  8015b6:	c3                   	ret    

008015b7 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  8015b7:	55                   	push   %ebp
  8015b8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  8015ba:	6a 00                	push   $0x0
  8015bc:	6a 00                	push   $0x0
  8015be:	6a 00                	push   $0x0
  8015c0:	6a 00                	push   $0x0
  8015c2:	6a 00                	push   $0x0
  8015c4:	6a 0e                	push   $0xe
  8015c6:	e8 9b fe ff ff       	call   801466 <syscall>
  8015cb:	83 c4 18             	add    $0x18,%esp
}
  8015ce:	c9                   	leave  
  8015cf:	c3                   	ret    

008015d0 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8015d0:	55                   	push   %ebp
  8015d1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  8015d3:	6a 00                	push   $0x0
  8015d5:	6a 00                	push   $0x0
  8015d7:	6a 00                	push   $0x0
  8015d9:	6a 00                	push   $0x0
  8015db:	6a 00                	push   $0x0
  8015dd:	6a 0f                	push   $0xf
  8015df:	e8 82 fe ff ff       	call   801466 <syscall>
  8015e4:	83 c4 18             	add    $0x18,%esp
}
  8015e7:	c9                   	leave  
  8015e8:	c3                   	ret    

008015e9 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8015e9:	55                   	push   %ebp
  8015ea:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8015ec:	6a 00                	push   $0x0
  8015ee:	6a 00                	push   $0x0
  8015f0:	6a 00                	push   $0x0
  8015f2:	6a 00                	push   $0x0
  8015f4:	ff 75 08             	pushl  0x8(%ebp)
  8015f7:	6a 10                	push   $0x10
  8015f9:	e8 68 fe ff ff       	call   801466 <syscall>
  8015fe:	83 c4 18             	add    $0x18,%esp
}
  801601:	c9                   	leave  
  801602:	c3                   	ret    

00801603 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801603:	55                   	push   %ebp
  801604:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801606:	6a 00                	push   $0x0
  801608:	6a 00                	push   $0x0
  80160a:	6a 00                	push   $0x0
  80160c:	6a 00                	push   $0x0
  80160e:	6a 00                	push   $0x0
  801610:	6a 11                	push   $0x11
  801612:	e8 4f fe ff ff       	call   801466 <syscall>
  801617:	83 c4 18             	add    $0x18,%esp
}
  80161a:	90                   	nop
  80161b:	c9                   	leave  
  80161c:	c3                   	ret    

0080161d <sys_cputc>:

void
sys_cputc(const char c)
{
  80161d:	55                   	push   %ebp
  80161e:	89 e5                	mov    %esp,%ebp
  801620:	83 ec 04             	sub    $0x4,%esp
  801623:	8b 45 08             	mov    0x8(%ebp),%eax
  801626:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801629:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80162d:	6a 00                	push   $0x0
  80162f:	6a 00                	push   $0x0
  801631:	6a 00                	push   $0x0
  801633:	6a 00                	push   $0x0
  801635:	50                   	push   %eax
  801636:	6a 01                	push   $0x1
  801638:	e8 29 fe ff ff       	call   801466 <syscall>
  80163d:	83 c4 18             	add    $0x18,%esp
}
  801640:	90                   	nop
  801641:	c9                   	leave  
  801642:	c3                   	ret    

00801643 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801643:	55                   	push   %ebp
  801644:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801646:	6a 00                	push   $0x0
  801648:	6a 00                	push   $0x0
  80164a:	6a 00                	push   $0x0
  80164c:	6a 00                	push   $0x0
  80164e:	6a 00                	push   $0x0
  801650:	6a 14                	push   $0x14
  801652:	e8 0f fe ff ff       	call   801466 <syscall>
  801657:	83 c4 18             	add    $0x18,%esp
}
  80165a:	90                   	nop
  80165b:	c9                   	leave  
  80165c:	c3                   	ret    

0080165d <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  80165d:	55                   	push   %ebp
  80165e:	89 e5                	mov    %esp,%ebp
  801660:	83 ec 04             	sub    $0x4,%esp
  801663:	8b 45 10             	mov    0x10(%ebp),%eax
  801666:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801669:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80166c:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801670:	8b 45 08             	mov    0x8(%ebp),%eax
  801673:	6a 00                	push   $0x0
  801675:	51                   	push   %ecx
  801676:	52                   	push   %edx
  801677:	ff 75 0c             	pushl  0xc(%ebp)
  80167a:	50                   	push   %eax
  80167b:	6a 15                	push   $0x15
  80167d:	e8 e4 fd ff ff       	call   801466 <syscall>
  801682:	83 c4 18             	add    $0x18,%esp
}
  801685:	c9                   	leave  
  801686:	c3                   	ret    

00801687 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801687:	55                   	push   %ebp
  801688:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  80168a:	8b 55 10             	mov    0x10(%ebp),%edx
  80168d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801690:	6a 00                	push   $0x0
  801692:	6a 00                	push   $0x0
  801694:	52                   	push   %edx
  801695:	50                   	push   %eax
  801696:	ff 75 08             	pushl  0x8(%ebp)
  801699:	6a 16                	push   $0x16
  80169b:	e8 c6 fd ff ff       	call   801466 <syscall>
  8016a0:	83 c4 18             	add    $0x18,%esp
}
  8016a3:	c9                   	leave  
  8016a4:	c3                   	ret    

008016a5 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8016a5:	55                   	push   %ebp
  8016a6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8016a8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016ab:	8b 45 08             	mov    0x8(%ebp),%eax
  8016ae:	6a 00                	push   $0x0
  8016b0:	6a 00                	push   $0x0
  8016b2:	6a 00                	push   $0x0
  8016b4:	52                   	push   %edx
  8016b5:	50                   	push   %eax
  8016b6:	6a 17                	push   $0x17
  8016b8:	e8 a9 fd ff ff       	call   801466 <syscall>
  8016bd:	83 c4 18             	add    $0x18,%esp
}
  8016c0:	c9                   	leave  
  8016c1:	c3                   	ret    

008016c2 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  8016c2:	55                   	push   %ebp
  8016c3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8016c5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8016cb:	6a 00                	push   $0x0
  8016cd:	6a 00                	push   $0x0
  8016cf:	6a 00                	push   $0x0
  8016d1:	52                   	push   %edx
  8016d2:	50                   	push   %eax
  8016d3:	6a 18                	push   $0x18
  8016d5:	e8 8c fd ff ff       	call   801466 <syscall>
  8016da:	83 c4 18             	add    $0x18,%esp
}
  8016dd:	c9                   	leave  
  8016de:	c3                   	ret    

008016df <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8016df:	55                   	push   %ebp
  8016e0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8016e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8016e5:	6a 00                	push   $0x0
  8016e7:	ff 75 14             	pushl  0x14(%ebp)
  8016ea:	ff 75 10             	pushl  0x10(%ebp)
  8016ed:	ff 75 0c             	pushl  0xc(%ebp)
  8016f0:	50                   	push   %eax
  8016f1:	6a 19                	push   $0x19
  8016f3:	e8 6e fd ff ff       	call   801466 <syscall>
  8016f8:	83 c4 18             	add    $0x18,%esp
}
  8016fb:	c9                   	leave  
  8016fc:	c3                   	ret    

008016fd <sys_run_env>:

void sys_run_env(int32 envId)
{
  8016fd:	55                   	push   %ebp
  8016fe:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801700:	8b 45 08             	mov    0x8(%ebp),%eax
  801703:	6a 00                	push   $0x0
  801705:	6a 00                	push   $0x0
  801707:	6a 00                	push   $0x0
  801709:	6a 00                	push   $0x0
  80170b:	50                   	push   %eax
  80170c:	6a 1a                	push   $0x1a
  80170e:	e8 53 fd ff ff       	call   801466 <syscall>
  801713:	83 c4 18             	add    $0x18,%esp
}
  801716:	90                   	nop
  801717:	c9                   	leave  
  801718:	c3                   	ret    

00801719 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801719:	55                   	push   %ebp
  80171a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  80171c:	8b 45 08             	mov    0x8(%ebp),%eax
  80171f:	6a 00                	push   $0x0
  801721:	6a 00                	push   $0x0
  801723:	6a 00                	push   $0x0
  801725:	6a 00                	push   $0x0
  801727:	50                   	push   %eax
  801728:	6a 1b                	push   $0x1b
  80172a:	e8 37 fd ff ff       	call   801466 <syscall>
  80172f:	83 c4 18             	add    $0x18,%esp
}
  801732:	c9                   	leave  
  801733:	c3                   	ret    

00801734 <sys_getenvid>:

int32 sys_getenvid(void)
{
  801734:	55                   	push   %ebp
  801735:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  801737:	6a 00                	push   $0x0
  801739:	6a 00                	push   $0x0
  80173b:	6a 00                	push   $0x0
  80173d:	6a 00                	push   $0x0
  80173f:	6a 00                	push   $0x0
  801741:	6a 05                	push   $0x5
  801743:	e8 1e fd ff ff       	call   801466 <syscall>
  801748:	83 c4 18             	add    $0x18,%esp
}
  80174b:	c9                   	leave  
  80174c:	c3                   	ret    

0080174d <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  80174d:	55                   	push   %ebp
  80174e:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801750:	6a 00                	push   $0x0
  801752:	6a 00                	push   $0x0
  801754:	6a 00                	push   $0x0
  801756:	6a 00                	push   $0x0
  801758:	6a 00                	push   $0x0
  80175a:	6a 06                	push   $0x6
  80175c:	e8 05 fd ff ff       	call   801466 <syscall>
  801761:	83 c4 18             	add    $0x18,%esp
}
  801764:	c9                   	leave  
  801765:	c3                   	ret    

00801766 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801766:	55                   	push   %ebp
  801767:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801769:	6a 00                	push   $0x0
  80176b:	6a 00                	push   $0x0
  80176d:	6a 00                	push   $0x0
  80176f:	6a 00                	push   $0x0
  801771:	6a 00                	push   $0x0
  801773:	6a 07                	push   $0x7
  801775:	e8 ec fc ff ff       	call   801466 <syscall>
  80177a:	83 c4 18             	add    $0x18,%esp
}
  80177d:	c9                   	leave  
  80177e:	c3                   	ret    

0080177f <sys_exit_env>:


void sys_exit_env(void)
{
  80177f:	55                   	push   %ebp
  801780:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801782:	6a 00                	push   $0x0
  801784:	6a 00                	push   $0x0
  801786:	6a 00                	push   $0x0
  801788:	6a 00                	push   $0x0
  80178a:	6a 00                	push   $0x0
  80178c:	6a 1c                	push   $0x1c
  80178e:	e8 d3 fc ff ff       	call   801466 <syscall>
  801793:	83 c4 18             	add    $0x18,%esp
}
  801796:	90                   	nop
  801797:	c9                   	leave  
  801798:	c3                   	ret    

00801799 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  801799:	55                   	push   %ebp
  80179a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  80179c:	6a 00                	push   $0x0
  80179e:	6a 00                	push   $0x0
  8017a0:	ff 75 10             	pushl  0x10(%ebp)
  8017a3:	ff 75 0c             	pushl  0xc(%ebp)
  8017a6:	ff 75 08             	pushl  0x8(%ebp)
  8017a9:	6a 13                	push   $0x13
  8017ab:	e8 b6 fc ff ff       	call   801466 <syscall>
  8017b0:	83 c4 18             	add    $0x18,%esp
	return ;
  8017b3:	90                   	nop
}
  8017b4:	c9                   	leave  
  8017b5:	c3                   	ret    

008017b6 <sys_rcr2>:
uint32 sys_rcr2()
{
  8017b6:	55                   	push   %ebp
  8017b7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8017b9:	6a 00                	push   $0x0
  8017bb:	6a 00                	push   $0x0
  8017bd:	6a 00                	push   $0x0
  8017bf:	6a 00                	push   $0x0
  8017c1:	6a 00                	push   $0x0
  8017c3:	6a 1e                	push   $0x1e
  8017c5:	e8 9c fc ff ff       	call   801466 <syscall>
  8017ca:	83 c4 18             	add    $0x18,%esp
}
  8017cd:	c9                   	leave  
  8017ce:	c3                   	ret    

008017cf <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8017cf:	55                   	push   %ebp
  8017d0:	89 e5                	mov    %esp,%ebp
  8017d2:	83 ec 04             	sub    $0x4,%esp
  8017d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8017d8:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8017db:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8017df:	6a 00                	push   $0x0
  8017e1:	6a 00                	push   $0x0
  8017e3:	6a 00                	push   $0x0
  8017e5:	6a 00                	push   $0x0
  8017e7:	50                   	push   %eax
  8017e8:	6a 1f                	push   $0x1f
  8017ea:	e8 77 fc ff ff       	call   801466 <syscall>
  8017ef:	83 c4 18             	add    $0x18,%esp
	return ;
  8017f2:	90                   	nop
}
  8017f3:	c9                   	leave  
  8017f4:	c3                   	ret    

008017f5 <rsttst>:
void rsttst()
{
  8017f5:	55                   	push   %ebp
  8017f6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8017f8:	6a 00                	push   $0x0
  8017fa:	6a 00                	push   $0x0
  8017fc:	6a 00                	push   $0x0
  8017fe:	6a 00                	push   $0x0
  801800:	6a 00                	push   $0x0
  801802:	6a 21                	push   $0x21
  801804:	e8 5d fc ff ff       	call   801466 <syscall>
  801809:	83 c4 18             	add    $0x18,%esp
	return ;
  80180c:	90                   	nop
}
  80180d:	c9                   	leave  
  80180e:	c3                   	ret    

0080180f <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  80180f:	55                   	push   %ebp
  801810:	89 e5                	mov    %esp,%ebp
  801812:	83 ec 04             	sub    $0x4,%esp
  801815:	8b 45 14             	mov    0x14(%ebp),%eax
  801818:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  80181b:	8b 55 18             	mov    0x18(%ebp),%edx
  80181e:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801822:	52                   	push   %edx
  801823:	50                   	push   %eax
  801824:	ff 75 10             	pushl  0x10(%ebp)
  801827:	ff 75 0c             	pushl  0xc(%ebp)
  80182a:	ff 75 08             	pushl  0x8(%ebp)
  80182d:	6a 20                	push   $0x20
  80182f:	e8 32 fc ff ff       	call   801466 <syscall>
  801834:	83 c4 18             	add    $0x18,%esp
	return ;
  801837:	90                   	nop
}
  801838:	c9                   	leave  
  801839:	c3                   	ret    

0080183a <chktst>:
void chktst(uint32 n)
{
  80183a:	55                   	push   %ebp
  80183b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  80183d:	6a 00                	push   $0x0
  80183f:	6a 00                	push   $0x0
  801841:	6a 00                	push   $0x0
  801843:	6a 00                	push   $0x0
  801845:	ff 75 08             	pushl  0x8(%ebp)
  801848:	6a 22                	push   $0x22
  80184a:	e8 17 fc ff ff       	call   801466 <syscall>
  80184f:	83 c4 18             	add    $0x18,%esp
	return ;
  801852:	90                   	nop
}
  801853:	c9                   	leave  
  801854:	c3                   	ret    

00801855 <inctst>:

void inctst()
{
  801855:	55                   	push   %ebp
  801856:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801858:	6a 00                	push   $0x0
  80185a:	6a 00                	push   $0x0
  80185c:	6a 00                	push   $0x0
  80185e:	6a 00                	push   $0x0
  801860:	6a 00                	push   $0x0
  801862:	6a 23                	push   $0x23
  801864:	e8 fd fb ff ff       	call   801466 <syscall>
  801869:	83 c4 18             	add    $0x18,%esp
	return ;
  80186c:	90                   	nop
}
  80186d:	c9                   	leave  
  80186e:	c3                   	ret    

0080186f <gettst>:
uint32 gettst()
{
  80186f:	55                   	push   %ebp
  801870:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801872:	6a 00                	push   $0x0
  801874:	6a 00                	push   $0x0
  801876:	6a 00                	push   $0x0
  801878:	6a 00                	push   $0x0
  80187a:	6a 00                	push   $0x0
  80187c:	6a 24                	push   $0x24
  80187e:	e8 e3 fb ff ff       	call   801466 <syscall>
  801883:	83 c4 18             	add    $0x18,%esp
}
  801886:	c9                   	leave  
  801887:	c3                   	ret    

00801888 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801888:	55                   	push   %ebp
  801889:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  80188b:	6a 00                	push   $0x0
  80188d:	6a 00                	push   $0x0
  80188f:	6a 00                	push   $0x0
  801891:	6a 00                	push   $0x0
  801893:	6a 00                	push   $0x0
  801895:	6a 25                	push   $0x25
  801897:	e8 ca fb ff ff       	call   801466 <syscall>
  80189c:	83 c4 18             	add    $0x18,%esp
  80189f:	a3 b8 30 98 00       	mov    %eax,0x9830b8
	return uheapPlaceStrategy ;
  8018a4:	a1 b8 30 98 00       	mov    0x9830b8,%eax
}
  8018a9:	c9                   	leave  
  8018aa:	c3                   	ret    

008018ab <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  8018ab:	55                   	push   %ebp
  8018ac:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8018ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8018b1:	a3 b8 30 98 00       	mov    %eax,0x9830b8
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8018b6:	6a 00                	push   $0x0
  8018b8:	6a 00                	push   $0x0
  8018ba:	6a 00                	push   $0x0
  8018bc:	6a 00                	push   $0x0
  8018be:	ff 75 08             	pushl  0x8(%ebp)
  8018c1:	6a 26                	push   $0x26
  8018c3:	e8 9e fb ff ff       	call   801466 <syscall>
  8018c8:	83 c4 18             	add    $0x18,%esp
	return ;
  8018cb:	90                   	nop
}
  8018cc:	c9                   	leave  
  8018cd:	c3                   	ret    

008018ce <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8018ce:	55                   	push   %ebp
  8018cf:	89 e5                	mov    %esp,%ebp
  8018d1:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8018d2:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8018d5:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8018d8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8018db:	8b 45 08             	mov    0x8(%ebp),%eax
  8018de:	6a 00                	push   $0x0
  8018e0:	53                   	push   %ebx
  8018e1:	51                   	push   %ecx
  8018e2:	52                   	push   %edx
  8018e3:	50                   	push   %eax
  8018e4:	6a 27                	push   $0x27
  8018e6:	e8 7b fb ff ff       	call   801466 <syscall>
  8018eb:	83 c4 18             	add    $0x18,%esp
}
  8018ee:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8018f1:	c9                   	leave  
  8018f2:	c3                   	ret    

008018f3 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8018f3:	55                   	push   %ebp
  8018f4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8018f6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8018f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8018fc:	6a 00                	push   $0x0
  8018fe:	6a 00                	push   $0x0
  801900:	6a 00                	push   $0x0
  801902:	52                   	push   %edx
  801903:	50                   	push   %eax
  801904:	6a 28                	push   $0x28
  801906:	e8 5b fb ff ff       	call   801466 <syscall>
  80190b:	83 c4 18             	add    $0x18,%esp
}
  80190e:	c9                   	leave  
  80190f:	c3                   	ret    

00801910 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801910:	55                   	push   %ebp
  801911:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801913:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801916:	8b 55 0c             	mov    0xc(%ebp),%edx
  801919:	8b 45 08             	mov    0x8(%ebp),%eax
  80191c:	6a 00                	push   $0x0
  80191e:	51                   	push   %ecx
  80191f:	ff 75 10             	pushl  0x10(%ebp)
  801922:	52                   	push   %edx
  801923:	50                   	push   %eax
  801924:	6a 29                	push   $0x29
  801926:	e8 3b fb ff ff       	call   801466 <syscall>
  80192b:	83 c4 18             	add    $0x18,%esp
}
  80192e:	c9                   	leave  
  80192f:	c3                   	ret    

00801930 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801930:	55                   	push   %ebp
  801931:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801933:	6a 00                	push   $0x0
  801935:	6a 00                	push   $0x0
  801937:	ff 75 10             	pushl  0x10(%ebp)
  80193a:	ff 75 0c             	pushl  0xc(%ebp)
  80193d:	ff 75 08             	pushl  0x8(%ebp)
  801940:	6a 12                	push   $0x12
  801942:	e8 1f fb ff ff       	call   801466 <syscall>
  801947:	83 c4 18             	add    $0x18,%esp
	return ;
  80194a:	90                   	nop
}
  80194b:	c9                   	leave  
  80194c:	c3                   	ret    

0080194d <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  80194d:	55                   	push   %ebp
  80194e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801950:	8b 55 0c             	mov    0xc(%ebp),%edx
  801953:	8b 45 08             	mov    0x8(%ebp),%eax
  801956:	6a 00                	push   $0x0
  801958:	6a 00                	push   $0x0
  80195a:	6a 00                	push   $0x0
  80195c:	52                   	push   %edx
  80195d:	50                   	push   %eax
  80195e:	6a 2a                	push   $0x2a
  801960:	e8 01 fb ff ff       	call   801466 <syscall>
  801965:	83 c4 18             	add    $0x18,%esp
	return;
  801968:	90                   	nop
}
  801969:	c9                   	leave  
  80196a:	c3                   	ret    

0080196b <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  80196b:	55                   	push   %ebp
  80196c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  80196e:	6a 00                	push   $0x0
  801970:	6a 00                	push   $0x0
  801972:	6a 00                	push   $0x0
  801974:	6a 00                	push   $0x0
  801976:	6a 00                	push   $0x0
  801978:	6a 2b                	push   $0x2b
  80197a:	e8 e7 fa ff ff       	call   801466 <syscall>
  80197f:	83 c4 18             	add    $0x18,%esp
}
  801982:	c9                   	leave  
  801983:	c3                   	ret    

00801984 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801984:	55                   	push   %ebp
  801985:	89 e5                	mov    %esp,%ebp
  801987:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  80198a:	83 ec 04             	sub    $0x4,%esp
  80198d:	68 68 23 80 00       	push   $0x802368
  801992:	68 0a 01 00 00       	push   $0x10a
  801997:	68 78 23 80 00       	push   $0x802378
  80199c:	e8 12 e9 ff ff       	call   8002b3 <_panic>

008019a1 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  8019a1:	55                   	push   %ebp
  8019a2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  8019a4:	6a 00                	push   $0x0
  8019a6:	6a 00                	push   $0x0
  8019a8:	6a 00                	push   $0x0
  8019aa:	ff 75 0c             	pushl  0xc(%ebp)
  8019ad:	ff 75 08             	pushl  0x8(%ebp)
  8019b0:	6a 33                	push   $0x33
  8019b2:	e8 af fa ff ff       	call   801466 <syscall>
  8019b7:	83 c4 18             	add    $0x18,%esp
	return;
  8019ba:	90                   	nop
}
  8019bb:	c9                   	leave  
  8019bc:	c3                   	ret    

008019bd <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  8019bd:	55                   	push   %ebp
  8019be:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  8019c0:	6a 00                	push   $0x0
  8019c2:	6a 00                	push   $0x0
  8019c4:	6a 00                	push   $0x0
  8019c6:	ff 75 0c             	pushl  0xc(%ebp)
  8019c9:	ff 75 08             	pushl  0x8(%ebp)
  8019cc:	6a 34                	push   $0x34
  8019ce:	e8 93 fa ff ff       	call   801466 <syscall>
  8019d3:	83 c4 18             	add    $0x18,%esp
	return ;
  8019d6:	90                   	nop
}
  8019d7:	c9                   	leave  
  8019d8:	c3                   	ret    
  8019d9:	66 90                	xchg   %ax,%ax
  8019db:	90                   	nop

008019dc <__udivdi3>:
  8019dc:	55                   	push   %ebp
  8019dd:	57                   	push   %edi
  8019de:	56                   	push   %esi
  8019df:	53                   	push   %ebx
  8019e0:	83 ec 1c             	sub    $0x1c,%esp
  8019e3:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  8019e7:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  8019eb:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8019ef:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  8019f3:	89 ca                	mov    %ecx,%edx
  8019f5:	89 f8                	mov    %edi,%eax
  8019f7:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  8019fb:	85 f6                	test   %esi,%esi
  8019fd:	75 2d                	jne    801a2c <__udivdi3+0x50>
  8019ff:	39 cf                	cmp    %ecx,%edi
  801a01:	77 65                	ja     801a68 <__udivdi3+0x8c>
  801a03:	89 fd                	mov    %edi,%ebp
  801a05:	85 ff                	test   %edi,%edi
  801a07:	75 0b                	jne    801a14 <__udivdi3+0x38>
  801a09:	b8 01 00 00 00       	mov    $0x1,%eax
  801a0e:	31 d2                	xor    %edx,%edx
  801a10:	f7 f7                	div    %edi
  801a12:	89 c5                	mov    %eax,%ebp
  801a14:	31 d2                	xor    %edx,%edx
  801a16:	89 c8                	mov    %ecx,%eax
  801a18:	f7 f5                	div    %ebp
  801a1a:	89 c1                	mov    %eax,%ecx
  801a1c:	89 d8                	mov    %ebx,%eax
  801a1e:	f7 f5                	div    %ebp
  801a20:	89 cf                	mov    %ecx,%edi
  801a22:	89 fa                	mov    %edi,%edx
  801a24:	83 c4 1c             	add    $0x1c,%esp
  801a27:	5b                   	pop    %ebx
  801a28:	5e                   	pop    %esi
  801a29:	5f                   	pop    %edi
  801a2a:	5d                   	pop    %ebp
  801a2b:	c3                   	ret    
  801a2c:	39 ce                	cmp    %ecx,%esi
  801a2e:	77 28                	ja     801a58 <__udivdi3+0x7c>
  801a30:	0f bd fe             	bsr    %esi,%edi
  801a33:	83 f7 1f             	xor    $0x1f,%edi
  801a36:	75 40                	jne    801a78 <__udivdi3+0x9c>
  801a38:	39 ce                	cmp    %ecx,%esi
  801a3a:	72 0a                	jb     801a46 <__udivdi3+0x6a>
  801a3c:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801a40:	0f 87 9e 00 00 00    	ja     801ae4 <__udivdi3+0x108>
  801a46:	b8 01 00 00 00       	mov    $0x1,%eax
  801a4b:	89 fa                	mov    %edi,%edx
  801a4d:	83 c4 1c             	add    $0x1c,%esp
  801a50:	5b                   	pop    %ebx
  801a51:	5e                   	pop    %esi
  801a52:	5f                   	pop    %edi
  801a53:	5d                   	pop    %ebp
  801a54:	c3                   	ret    
  801a55:	8d 76 00             	lea    0x0(%esi),%esi
  801a58:	31 ff                	xor    %edi,%edi
  801a5a:	31 c0                	xor    %eax,%eax
  801a5c:	89 fa                	mov    %edi,%edx
  801a5e:	83 c4 1c             	add    $0x1c,%esp
  801a61:	5b                   	pop    %ebx
  801a62:	5e                   	pop    %esi
  801a63:	5f                   	pop    %edi
  801a64:	5d                   	pop    %ebp
  801a65:	c3                   	ret    
  801a66:	66 90                	xchg   %ax,%ax
  801a68:	89 d8                	mov    %ebx,%eax
  801a6a:	f7 f7                	div    %edi
  801a6c:	31 ff                	xor    %edi,%edi
  801a6e:	89 fa                	mov    %edi,%edx
  801a70:	83 c4 1c             	add    $0x1c,%esp
  801a73:	5b                   	pop    %ebx
  801a74:	5e                   	pop    %esi
  801a75:	5f                   	pop    %edi
  801a76:	5d                   	pop    %ebp
  801a77:	c3                   	ret    
  801a78:	bd 20 00 00 00       	mov    $0x20,%ebp
  801a7d:	89 eb                	mov    %ebp,%ebx
  801a7f:	29 fb                	sub    %edi,%ebx
  801a81:	89 f9                	mov    %edi,%ecx
  801a83:	d3 e6                	shl    %cl,%esi
  801a85:	89 c5                	mov    %eax,%ebp
  801a87:	88 d9                	mov    %bl,%cl
  801a89:	d3 ed                	shr    %cl,%ebp
  801a8b:	89 e9                	mov    %ebp,%ecx
  801a8d:	09 f1                	or     %esi,%ecx
  801a8f:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801a93:	89 f9                	mov    %edi,%ecx
  801a95:	d3 e0                	shl    %cl,%eax
  801a97:	89 c5                	mov    %eax,%ebp
  801a99:	89 d6                	mov    %edx,%esi
  801a9b:	88 d9                	mov    %bl,%cl
  801a9d:	d3 ee                	shr    %cl,%esi
  801a9f:	89 f9                	mov    %edi,%ecx
  801aa1:	d3 e2                	shl    %cl,%edx
  801aa3:	8b 44 24 08          	mov    0x8(%esp),%eax
  801aa7:	88 d9                	mov    %bl,%cl
  801aa9:	d3 e8                	shr    %cl,%eax
  801aab:	09 c2                	or     %eax,%edx
  801aad:	89 d0                	mov    %edx,%eax
  801aaf:	89 f2                	mov    %esi,%edx
  801ab1:	f7 74 24 0c          	divl   0xc(%esp)
  801ab5:	89 d6                	mov    %edx,%esi
  801ab7:	89 c3                	mov    %eax,%ebx
  801ab9:	f7 e5                	mul    %ebp
  801abb:	39 d6                	cmp    %edx,%esi
  801abd:	72 19                	jb     801ad8 <__udivdi3+0xfc>
  801abf:	74 0b                	je     801acc <__udivdi3+0xf0>
  801ac1:	89 d8                	mov    %ebx,%eax
  801ac3:	31 ff                	xor    %edi,%edi
  801ac5:	e9 58 ff ff ff       	jmp    801a22 <__udivdi3+0x46>
  801aca:	66 90                	xchg   %ax,%ax
  801acc:	8b 54 24 08          	mov    0x8(%esp),%edx
  801ad0:	89 f9                	mov    %edi,%ecx
  801ad2:	d3 e2                	shl    %cl,%edx
  801ad4:	39 c2                	cmp    %eax,%edx
  801ad6:	73 e9                	jae    801ac1 <__udivdi3+0xe5>
  801ad8:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801adb:	31 ff                	xor    %edi,%edi
  801add:	e9 40 ff ff ff       	jmp    801a22 <__udivdi3+0x46>
  801ae2:	66 90                	xchg   %ax,%ax
  801ae4:	31 c0                	xor    %eax,%eax
  801ae6:	e9 37 ff ff ff       	jmp    801a22 <__udivdi3+0x46>
  801aeb:	90                   	nop

00801aec <__umoddi3>:
  801aec:	55                   	push   %ebp
  801aed:	57                   	push   %edi
  801aee:	56                   	push   %esi
  801aef:	53                   	push   %ebx
  801af0:	83 ec 1c             	sub    $0x1c,%esp
  801af3:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801af7:	8b 74 24 34          	mov    0x34(%esp),%esi
  801afb:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801aff:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801b03:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801b07:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801b0b:	89 f3                	mov    %esi,%ebx
  801b0d:	89 fa                	mov    %edi,%edx
  801b0f:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801b13:	89 34 24             	mov    %esi,(%esp)
  801b16:	85 c0                	test   %eax,%eax
  801b18:	75 1a                	jne    801b34 <__umoddi3+0x48>
  801b1a:	39 f7                	cmp    %esi,%edi
  801b1c:	0f 86 a2 00 00 00    	jbe    801bc4 <__umoddi3+0xd8>
  801b22:	89 c8                	mov    %ecx,%eax
  801b24:	89 f2                	mov    %esi,%edx
  801b26:	f7 f7                	div    %edi
  801b28:	89 d0                	mov    %edx,%eax
  801b2a:	31 d2                	xor    %edx,%edx
  801b2c:	83 c4 1c             	add    $0x1c,%esp
  801b2f:	5b                   	pop    %ebx
  801b30:	5e                   	pop    %esi
  801b31:	5f                   	pop    %edi
  801b32:	5d                   	pop    %ebp
  801b33:	c3                   	ret    
  801b34:	39 f0                	cmp    %esi,%eax
  801b36:	0f 87 ac 00 00 00    	ja     801be8 <__umoddi3+0xfc>
  801b3c:	0f bd e8             	bsr    %eax,%ebp
  801b3f:	83 f5 1f             	xor    $0x1f,%ebp
  801b42:	0f 84 ac 00 00 00    	je     801bf4 <__umoddi3+0x108>
  801b48:	bf 20 00 00 00       	mov    $0x20,%edi
  801b4d:	29 ef                	sub    %ebp,%edi
  801b4f:	89 fe                	mov    %edi,%esi
  801b51:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801b55:	89 e9                	mov    %ebp,%ecx
  801b57:	d3 e0                	shl    %cl,%eax
  801b59:	89 d7                	mov    %edx,%edi
  801b5b:	89 f1                	mov    %esi,%ecx
  801b5d:	d3 ef                	shr    %cl,%edi
  801b5f:	09 c7                	or     %eax,%edi
  801b61:	89 e9                	mov    %ebp,%ecx
  801b63:	d3 e2                	shl    %cl,%edx
  801b65:	89 14 24             	mov    %edx,(%esp)
  801b68:	89 d8                	mov    %ebx,%eax
  801b6a:	d3 e0                	shl    %cl,%eax
  801b6c:	89 c2                	mov    %eax,%edx
  801b6e:	8b 44 24 08          	mov    0x8(%esp),%eax
  801b72:	d3 e0                	shl    %cl,%eax
  801b74:	89 44 24 04          	mov    %eax,0x4(%esp)
  801b78:	8b 44 24 08          	mov    0x8(%esp),%eax
  801b7c:	89 f1                	mov    %esi,%ecx
  801b7e:	d3 e8                	shr    %cl,%eax
  801b80:	09 d0                	or     %edx,%eax
  801b82:	d3 eb                	shr    %cl,%ebx
  801b84:	89 da                	mov    %ebx,%edx
  801b86:	f7 f7                	div    %edi
  801b88:	89 d3                	mov    %edx,%ebx
  801b8a:	f7 24 24             	mull   (%esp)
  801b8d:	89 c6                	mov    %eax,%esi
  801b8f:	89 d1                	mov    %edx,%ecx
  801b91:	39 d3                	cmp    %edx,%ebx
  801b93:	0f 82 87 00 00 00    	jb     801c20 <__umoddi3+0x134>
  801b99:	0f 84 91 00 00 00    	je     801c30 <__umoddi3+0x144>
  801b9f:	8b 54 24 04          	mov    0x4(%esp),%edx
  801ba3:	29 f2                	sub    %esi,%edx
  801ba5:	19 cb                	sbb    %ecx,%ebx
  801ba7:	89 d8                	mov    %ebx,%eax
  801ba9:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801bad:	d3 e0                	shl    %cl,%eax
  801baf:	89 e9                	mov    %ebp,%ecx
  801bb1:	d3 ea                	shr    %cl,%edx
  801bb3:	09 d0                	or     %edx,%eax
  801bb5:	89 e9                	mov    %ebp,%ecx
  801bb7:	d3 eb                	shr    %cl,%ebx
  801bb9:	89 da                	mov    %ebx,%edx
  801bbb:	83 c4 1c             	add    $0x1c,%esp
  801bbe:	5b                   	pop    %ebx
  801bbf:	5e                   	pop    %esi
  801bc0:	5f                   	pop    %edi
  801bc1:	5d                   	pop    %ebp
  801bc2:	c3                   	ret    
  801bc3:	90                   	nop
  801bc4:	89 fd                	mov    %edi,%ebp
  801bc6:	85 ff                	test   %edi,%edi
  801bc8:	75 0b                	jne    801bd5 <__umoddi3+0xe9>
  801bca:	b8 01 00 00 00       	mov    $0x1,%eax
  801bcf:	31 d2                	xor    %edx,%edx
  801bd1:	f7 f7                	div    %edi
  801bd3:	89 c5                	mov    %eax,%ebp
  801bd5:	89 f0                	mov    %esi,%eax
  801bd7:	31 d2                	xor    %edx,%edx
  801bd9:	f7 f5                	div    %ebp
  801bdb:	89 c8                	mov    %ecx,%eax
  801bdd:	f7 f5                	div    %ebp
  801bdf:	89 d0                	mov    %edx,%eax
  801be1:	e9 44 ff ff ff       	jmp    801b2a <__umoddi3+0x3e>
  801be6:	66 90                	xchg   %ax,%ax
  801be8:	89 c8                	mov    %ecx,%eax
  801bea:	89 f2                	mov    %esi,%edx
  801bec:	83 c4 1c             	add    $0x1c,%esp
  801bef:	5b                   	pop    %ebx
  801bf0:	5e                   	pop    %esi
  801bf1:	5f                   	pop    %edi
  801bf2:	5d                   	pop    %ebp
  801bf3:	c3                   	ret    
  801bf4:	3b 04 24             	cmp    (%esp),%eax
  801bf7:	72 06                	jb     801bff <__umoddi3+0x113>
  801bf9:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801bfd:	77 0f                	ja     801c0e <__umoddi3+0x122>
  801bff:	89 f2                	mov    %esi,%edx
  801c01:	29 f9                	sub    %edi,%ecx
  801c03:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801c07:	89 14 24             	mov    %edx,(%esp)
  801c0a:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801c0e:	8b 44 24 04          	mov    0x4(%esp),%eax
  801c12:	8b 14 24             	mov    (%esp),%edx
  801c15:	83 c4 1c             	add    $0x1c,%esp
  801c18:	5b                   	pop    %ebx
  801c19:	5e                   	pop    %esi
  801c1a:	5f                   	pop    %edi
  801c1b:	5d                   	pop    %ebp
  801c1c:	c3                   	ret    
  801c1d:	8d 76 00             	lea    0x0(%esi),%esi
  801c20:	2b 04 24             	sub    (%esp),%eax
  801c23:	19 fa                	sbb    %edi,%edx
  801c25:	89 d1                	mov    %edx,%ecx
  801c27:	89 c6                	mov    %eax,%esi
  801c29:	e9 71 ff ff ff       	jmp    801b9f <__umoddi3+0xb3>
  801c2e:	66 90                	xchg   %ax,%ax
  801c30:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801c34:	72 ea                	jb     801c20 <__umoddi3+0x134>
  801c36:	89 d9                	mov    %ebx,%ecx
  801c38:	e9 62 ff ff ff       	jmp    801b9f <__umoddi3+0xb3>
