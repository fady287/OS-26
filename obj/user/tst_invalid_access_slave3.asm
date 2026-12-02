
obj/user/tst_invalid_access_slave3:     file format elf32-i386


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
  800031:	e8 31 00 00 00       	call   800067 <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:
/************************************************************/

#include <inc/lib.h>

void _main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	83 ec 18             	sub    $0x18,%esp
	//[1] Non=reserved User Heap
	uint32 *ptr = (uint32*)(USER_HEAP_START + DYN_ALLOC_MAX_SIZE + PAGE_SIZE);
  80003e:	c7 45 f4 00 10 00 80 	movl   $0x80001000,-0xc(%ebp)
	*ptr = 100 ;
  800045:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800048:	c7 00 64 00 00 00    	movl   $0x64,(%eax)

	inctst();
  80004e:	e8 17 18 00 00       	call   80186a <inctst>
	panic("tst invalid access failed: Attempt to access a non-reserved (unmarked) user heap page.\nThe env must be killed and shouldn't return here.");
  800053:	83 ec 04             	sub    $0x4,%esp
  800056:	68 60 1c 80 00       	push   $0x801c60
  80005b:	6a 0e                	push   $0xe
  80005d:	68 ec 1c 80 00       	push   $0x801cec
  800062:	e8 61 02 00 00       	call   8002c8 <_panic>

00800067 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  800067:	55                   	push   %ebp
  800068:	89 e5                	mov    %esp,%ebp
  80006a:	57                   	push   %edi
  80006b:	56                   	push   %esi
  80006c:	53                   	push   %ebx
  80006d:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  800073:	e8 ea 16 00 00       	call   801762 <sys_getenvindex>
  800078:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  80007b:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80007e:	89 d0                	mov    %edx,%eax
  800080:	c1 e0 03             	shl    $0x3,%eax
  800083:	01 d0                	add    %edx,%eax
  800085:	c1 e0 07             	shl    $0x7,%eax
  800088:	01 d0                	add    %edx,%eax
  80008a:	c1 e0 02             	shl    $0x2,%eax
  80008d:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800092:	a3 20 30 80 00       	mov    %eax,0x803020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800097:	a1 20 30 80 00       	mov    0x803020,%eax
  80009c:	8a 40 18             	mov    0x18(%eax),%al
  80009f:	84 c0                	test   %al,%al
  8000a1:	74 0d                	je     8000b0 <libmain+0x49>
		binaryname = myEnv->prog_name;
  8000a3:	a1 20 30 80 00       	mov    0x803020,%eax
  8000a8:	83 c0 18             	add    $0x18,%eax
  8000ab:	a3 04 30 80 00       	mov    %eax,0x803004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  8000b0:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8000b4:	7e 0a                	jle    8000c0 <libmain+0x59>
		binaryname = argv[0];
  8000b6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8000b9:	8b 00                	mov    (%eax),%eax
  8000bb:	a3 04 30 80 00       	mov    %eax,0x803004

	// call user main routine
	_main(argc, argv);
  8000c0:	83 ec 08             	sub    $0x8,%esp
  8000c3:	ff 75 0c             	pushl  0xc(%ebp)
  8000c6:	ff 75 08             	pushl  0x8(%ebp)
  8000c9:	e8 6a ff ff ff       	call   800038 <_main>
  8000ce:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  8000d1:	a1 00 30 80 00       	mov    0x803000,%eax
  8000d6:	85 c0                	test   %eax,%eax
  8000d8:	0f 84 b8 01 00 00    	je     800296 <libmain+0x22f>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8000de:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8000e4:	bb 4c 1e 80 00       	mov    $0x801e4c,%ebx
  8000e9:	ba 0e 00 00 00       	mov    $0xe,%edx
  8000ee:	89 c7                	mov    %eax,%edi
  8000f0:	89 de                	mov    %ebx,%esi
  8000f2:	89 d1                	mov    %edx,%ecx
  8000f4:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8000f6:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  8000fc:	b9 56 00 00 00       	mov    $0x56,%ecx
  800101:	b0 00                	mov    $0x0,%al
  800103:	89 d7                	mov    %edx,%edi
  800105:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  800107:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  80010e:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800111:	83 ec 08             	sub    $0x8,%esp
  800114:	50                   	push   %eax
  800115:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80011b:	50                   	push   %eax
  80011c:	e8 41 18 00 00       	call   801962 <sys_utilities>
  800121:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800124:	e8 c1 13 00 00       	call   8014ea <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800129:	83 ec 0c             	sub    $0xc,%esp
  80012c:	68 28 1d 80 00       	push   $0x801d28
  800131:	e8 60 04 00 00       	call   800596 <cprintf>
  800136:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800139:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80013c:	85 c0                	test   %eax,%eax
  80013e:	74 58                	je     800198 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800140:	e8 3b 18 00 00       	call   801980 <sys_get_optimal_num_faults>
  800145:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800148:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80014e:	bb b0 1e 80 00       	mov    $0x801eb0,%ebx
  800153:	ba 11 00 00 00       	mov    $0x11,%edx
  800158:	89 c7                	mov    %eax,%edi
  80015a:	89 de                	mov    %ebx,%esi
  80015c:	89 d1                	mov    %edx,%ecx
  80015e:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800160:	8d 55 85             	lea    -0x7b(%ebp),%edx
  800163:	b9 53 00 00 00       	mov    $0x53,%ecx
  800168:	b0 00                	mov    $0x0,%al
  80016a:	89 d7                	mov    %edx,%edi
  80016c:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  80016e:	83 ec 08             	sub    $0x8,%esp
  800171:	ff 75 dc             	pushl  -0x24(%ebp)
  800174:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80017a:	50                   	push   %eax
  80017b:	e8 e2 17 00 00       	call   801962 <sys_utilities>
  800180:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800183:	83 ec 08             	sub    $0x8,%esp
  800186:	ff 75 dc             	pushl  -0x24(%ebp)
  800189:	68 50 1d 80 00       	push   $0x801d50
  80018e:	e8 03 04 00 00       	call   800596 <cprintf>
  800193:	83 c4 10             	add    $0x10,%esp
  800196:	eb 59                	jmp    8001f1 <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800198:	a1 20 30 80 00       	mov    0x803020,%eax
  80019d:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  8001a3:	a1 20 30 80 00       	mov    0x803020,%eax
  8001a8:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8001ae:	83 ec 04             	sub    $0x4,%esp
  8001b1:	52                   	push   %edx
  8001b2:	50                   	push   %eax
  8001b3:	68 74 1d 80 00       	push   $0x801d74
  8001b8:	e8 d9 03 00 00       	call   800596 <cprintf>
  8001bd:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8001c0:	a1 20 30 80 00       	mov    0x803020,%eax
  8001c5:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  8001cb:	a1 20 30 80 00       	mov    0x803020,%eax
  8001d0:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  8001d6:	a1 20 30 80 00       	mov    0x803020,%eax
  8001db:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  8001e1:	51                   	push   %ecx
  8001e2:	52                   	push   %edx
  8001e3:	50                   	push   %eax
  8001e4:	68 9c 1d 80 00       	push   $0x801d9c
  8001e9:	e8 a8 03 00 00       	call   800596 <cprintf>
  8001ee:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  8001f1:	a1 20 30 80 00       	mov    0x803020,%eax
  8001f6:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  8001fc:	83 ec 08             	sub    $0x8,%esp
  8001ff:	50                   	push   %eax
  800200:	68 f4 1d 80 00       	push   $0x801df4
  800205:	e8 8c 03 00 00       	call   800596 <cprintf>
  80020a:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  80020d:	83 ec 0c             	sub    $0xc,%esp
  800210:	68 08 1e 80 00       	push   $0x801e08
  800215:	e8 7c 03 00 00       	call   800596 <cprintf>
  80021a:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  80021d:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800224:	eb 29                	jmp    80024f <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800226:	a1 20 30 80 00       	mov    0x803020,%eax
  80022b:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80022e:	81 c2 74 04 00 00    	add    $0x474,%edx
  800234:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  800238:	83 ec 04             	sub    $0x4,%esp
  80023b:	50                   	push   %eax
  80023c:	ff 75 e4             	pushl  -0x1c(%ebp)
  80023f:	68 1f 1e 80 00       	push   $0x801e1f
  800244:	e8 4d 03 00 00       	call   800596 <cprintf>
  800249:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  80024c:	ff 45 e4             	incl   -0x1c(%ebp)
  80024f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800253:	7e d1                	jle    800226 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800255:	83 ec 0c             	sub    $0xc,%esp
  800258:	68 2e 1e 80 00       	push   $0x801e2e
  80025d:	e8 34 03 00 00       	call   800596 <cprintf>
  800262:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  800265:	a1 20 30 80 00       	mov    0x803020,%eax
  80026a:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  800270:	83 ec 08             	sub    $0x8,%esp
  800273:	50                   	push   %eax
  800274:	68 32 1e 80 00       	push   $0x801e32
  800279:	e8 18 03 00 00       	call   800596 <cprintf>
  80027e:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800281:	83 ec 0c             	sub    $0xc,%esp
  800284:	68 28 1d 80 00       	push   $0x801d28
  800289:	e8 08 03 00 00       	call   800596 <cprintf>
  80028e:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800291:	e8 6e 12 00 00       	call   801504 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800296:	e8 1f 00 00 00       	call   8002ba <exit>
}
  80029b:	90                   	nop
  80029c:	8d 65 f4             	lea    -0xc(%ebp),%esp
  80029f:	5b                   	pop    %ebx
  8002a0:	5e                   	pop    %esi
  8002a1:	5f                   	pop    %edi
  8002a2:	5d                   	pop    %ebp
  8002a3:	c3                   	ret    

008002a4 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8002a4:	55                   	push   %ebp
  8002a5:	89 e5                	mov    %esp,%ebp
  8002a7:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  8002aa:	83 ec 0c             	sub    $0xc,%esp
  8002ad:	6a 00                	push   $0x0
  8002af:	e8 7a 14 00 00       	call   80172e <sys_destroy_env>
  8002b4:	83 c4 10             	add    $0x10,%esp
}
  8002b7:	90                   	nop
  8002b8:	c9                   	leave  
  8002b9:	c3                   	ret    

008002ba <exit>:

void
exit(void)
{
  8002ba:	55                   	push   %ebp
  8002bb:	89 e5                	mov    %esp,%ebp
  8002bd:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8002c0:	e8 cf 14 00 00       	call   801794 <sys_exit_env>
}
  8002c5:	90                   	nop
  8002c6:	c9                   	leave  
  8002c7:	c3                   	ret    

008002c8 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  8002c8:	55                   	push   %ebp
  8002c9:	89 e5                	mov    %esp,%ebp
  8002cb:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  8002ce:	8d 45 10             	lea    0x10(%ebp),%eax
  8002d1:	83 c0 04             	add    $0x4,%eax
  8002d4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8002d7:	a1 a8 31 a0 00       	mov    0xa031a8,%eax
  8002dc:	85 c0                	test   %eax,%eax
  8002de:	74 16                	je     8002f6 <_panic+0x2e>
		cprintf("%s: ", argv0);
  8002e0:	a1 a8 31 a0 00       	mov    0xa031a8,%eax
  8002e5:	83 ec 08             	sub    $0x8,%esp
  8002e8:	50                   	push   %eax
  8002e9:	68 14 1f 80 00       	push   $0x801f14
  8002ee:	e8 a3 02 00 00       	call   800596 <cprintf>
  8002f3:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8002f6:	a1 04 30 80 00       	mov    0x803004,%eax
  8002fb:	83 ec 0c             	sub    $0xc,%esp
  8002fe:	ff 75 0c             	pushl  0xc(%ebp)
  800301:	ff 75 08             	pushl  0x8(%ebp)
  800304:	50                   	push   %eax
  800305:	68 1c 1f 80 00       	push   $0x801f1c
  80030a:	6a 74                	push   $0x74
  80030c:	e8 b2 02 00 00       	call   8005c3 <cprintf_colored>
  800311:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  800314:	8b 45 10             	mov    0x10(%ebp),%eax
  800317:	83 ec 08             	sub    $0x8,%esp
  80031a:	ff 75 f4             	pushl  -0xc(%ebp)
  80031d:	50                   	push   %eax
  80031e:	e8 04 02 00 00       	call   800527 <vcprintf>
  800323:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  800326:	83 ec 08             	sub    $0x8,%esp
  800329:	6a 00                	push   $0x0
  80032b:	68 44 1f 80 00       	push   $0x801f44
  800330:	e8 f2 01 00 00       	call   800527 <vcprintf>
  800335:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  800338:	e8 7d ff ff ff       	call   8002ba <exit>

	// should not return here
	while (1) ;
  80033d:	eb fe                	jmp    80033d <_panic+0x75>

0080033f <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  80033f:	55                   	push   %ebp
  800340:	89 e5                	mov    %esp,%ebp
  800342:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800345:	a1 20 30 80 00       	mov    0x803020,%eax
  80034a:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800350:	8b 45 0c             	mov    0xc(%ebp),%eax
  800353:	39 c2                	cmp    %eax,%edx
  800355:	74 14                	je     80036b <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800357:	83 ec 04             	sub    $0x4,%esp
  80035a:	68 48 1f 80 00       	push   $0x801f48
  80035f:	6a 26                	push   $0x26
  800361:	68 94 1f 80 00       	push   $0x801f94
  800366:	e8 5d ff ff ff       	call   8002c8 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  80036b:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800372:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800379:	e9 c5 00 00 00       	jmp    800443 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  80037e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800381:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800388:	8b 45 08             	mov    0x8(%ebp),%eax
  80038b:	01 d0                	add    %edx,%eax
  80038d:	8b 00                	mov    (%eax),%eax
  80038f:	85 c0                	test   %eax,%eax
  800391:	75 08                	jne    80039b <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800393:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800396:	e9 a5 00 00 00       	jmp    800440 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  80039b:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8003a2:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8003a9:	eb 69                	jmp    800414 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  8003ab:	a1 20 30 80 00       	mov    0x803020,%eax
  8003b0:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8003b6:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8003b9:	89 d0                	mov    %edx,%eax
  8003bb:	01 c0                	add    %eax,%eax
  8003bd:	01 d0                	add    %edx,%eax
  8003bf:	c1 e0 03             	shl    $0x3,%eax
  8003c2:	01 c8                	add    %ecx,%eax
  8003c4:	8a 40 04             	mov    0x4(%eax),%al
  8003c7:	84 c0                	test   %al,%al
  8003c9:	75 46                	jne    800411 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8003cb:	a1 20 30 80 00       	mov    0x803020,%eax
  8003d0:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8003d6:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8003d9:	89 d0                	mov    %edx,%eax
  8003db:	01 c0                	add    %eax,%eax
  8003dd:	01 d0                	add    %edx,%eax
  8003df:	c1 e0 03             	shl    $0x3,%eax
  8003e2:	01 c8                	add    %ecx,%eax
  8003e4:	8b 00                	mov    (%eax),%eax
  8003e6:	89 45 dc             	mov    %eax,-0x24(%ebp)
  8003e9:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8003ec:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8003f1:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  8003f3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8003f6:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8003fd:	8b 45 08             	mov    0x8(%ebp),%eax
  800400:	01 c8                	add    %ecx,%eax
  800402:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800404:	39 c2                	cmp    %eax,%edx
  800406:	75 09                	jne    800411 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800408:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  80040f:	eb 15                	jmp    800426 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800411:	ff 45 e8             	incl   -0x18(%ebp)
  800414:	a1 20 30 80 00       	mov    0x803020,%eax
  800419:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  80041f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800422:	39 c2                	cmp    %eax,%edx
  800424:	77 85                	ja     8003ab <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800426:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80042a:	75 14                	jne    800440 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  80042c:	83 ec 04             	sub    $0x4,%esp
  80042f:	68 a0 1f 80 00       	push   $0x801fa0
  800434:	6a 3a                	push   $0x3a
  800436:	68 94 1f 80 00       	push   $0x801f94
  80043b:	e8 88 fe ff ff       	call   8002c8 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800440:	ff 45 f0             	incl   -0x10(%ebp)
  800443:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800446:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800449:	0f 8c 2f ff ff ff    	jl     80037e <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  80044f:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800456:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  80045d:	eb 26                	jmp    800485 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  80045f:	a1 20 30 80 00       	mov    0x803020,%eax
  800464:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  80046a:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80046d:	89 d0                	mov    %edx,%eax
  80046f:	01 c0                	add    %eax,%eax
  800471:	01 d0                	add    %edx,%eax
  800473:	c1 e0 03             	shl    $0x3,%eax
  800476:	01 c8                	add    %ecx,%eax
  800478:	8a 40 04             	mov    0x4(%eax),%al
  80047b:	3c 01                	cmp    $0x1,%al
  80047d:	75 03                	jne    800482 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  80047f:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800482:	ff 45 e0             	incl   -0x20(%ebp)
  800485:	a1 20 30 80 00       	mov    0x803020,%eax
  80048a:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800490:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800493:	39 c2                	cmp    %eax,%edx
  800495:	77 c8                	ja     80045f <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800497:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80049a:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  80049d:	74 14                	je     8004b3 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  80049f:	83 ec 04             	sub    $0x4,%esp
  8004a2:	68 f4 1f 80 00       	push   $0x801ff4
  8004a7:	6a 44                	push   $0x44
  8004a9:	68 94 1f 80 00       	push   $0x801f94
  8004ae:	e8 15 fe ff ff       	call   8002c8 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  8004b3:	90                   	nop
  8004b4:	c9                   	leave  
  8004b5:	c3                   	ret    

008004b6 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  8004b6:	55                   	push   %ebp
  8004b7:	89 e5                	mov    %esp,%ebp
  8004b9:	53                   	push   %ebx
  8004ba:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  8004bd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8004c0:	8b 00                	mov    (%eax),%eax
  8004c2:	8d 48 01             	lea    0x1(%eax),%ecx
  8004c5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8004c8:	89 0a                	mov    %ecx,(%edx)
  8004ca:	8b 55 08             	mov    0x8(%ebp),%edx
  8004cd:	88 d1                	mov    %dl,%cl
  8004cf:	8b 55 0c             	mov    0xc(%ebp),%edx
  8004d2:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  8004d6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8004d9:	8b 00                	mov    (%eax),%eax
  8004db:	3d ff 00 00 00       	cmp    $0xff,%eax
  8004e0:	75 30                	jne    800512 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  8004e2:	8b 15 ac 31 a0 00    	mov    0xa031ac,%edx
  8004e8:	a0 40 30 80 00       	mov    0x803040,%al
  8004ed:	0f b6 c0             	movzbl %al,%eax
  8004f0:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8004f3:	8b 09                	mov    (%ecx),%ecx
  8004f5:	89 cb                	mov    %ecx,%ebx
  8004f7:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8004fa:	83 c1 08             	add    $0x8,%ecx
  8004fd:	52                   	push   %edx
  8004fe:	50                   	push   %eax
  8004ff:	53                   	push   %ebx
  800500:	51                   	push   %ecx
  800501:	e8 a0 0f 00 00       	call   8014a6 <sys_cputs>
  800506:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800509:	8b 45 0c             	mov    0xc(%ebp),%eax
  80050c:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800512:	8b 45 0c             	mov    0xc(%ebp),%eax
  800515:	8b 40 04             	mov    0x4(%eax),%eax
  800518:	8d 50 01             	lea    0x1(%eax),%edx
  80051b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80051e:	89 50 04             	mov    %edx,0x4(%eax)
}
  800521:	90                   	nop
  800522:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800525:	c9                   	leave  
  800526:	c3                   	ret    

00800527 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800527:	55                   	push   %ebp
  800528:	89 e5                	mov    %esp,%ebp
  80052a:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800530:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800537:	00 00 00 
	b.cnt = 0;
  80053a:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800541:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800544:	ff 75 0c             	pushl  0xc(%ebp)
  800547:	ff 75 08             	pushl  0x8(%ebp)
  80054a:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800550:	50                   	push   %eax
  800551:	68 b6 04 80 00       	push   $0x8004b6
  800556:	e8 5a 02 00 00       	call   8007b5 <vprintfmt>
  80055b:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  80055e:	8b 15 ac 31 a0 00    	mov    0xa031ac,%edx
  800564:	a0 40 30 80 00       	mov    0x803040,%al
  800569:	0f b6 c0             	movzbl %al,%eax
  80056c:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800572:	52                   	push   %edx
  800573:	50                   	push   %eax
  800574:	51                   	push   %ecx
  800575:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80057b:	83 c0 08             	add    $0x8,%eax
  80057e:	50                   	push   %eax
  80057f:	e8 22 0f 00 00       	call   8014a6 <sys_cputs>
  800584:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800587:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  80058e:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800594:	c9                   	leave  
  800595:	c3                   	ret    

00800596 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800596:	55                   	push   %ebp
  800597:	89 e5                	mov    %esp,%ebp
  800599:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80059c:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  8005a3:	8d 45 0c             	lea    0xc(%ebp),%eax
  8005a6:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8005a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8005ac:	83 ec 08             	sub    $0x8,%esp
  8005af:	ff 75 f4             	pushl  -0xc(%ebp)
  8005b2:	50                   	push   %eax
  8005b3:	e8 6f ff ff ff       	call   800527 <vcprintf>
  8005b8:	83 c4 10             	add    $0x10,%esp
  8005bb:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  8005be:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8005c1:	c9                   	leave  
  8005c2:	c3                   	ret    

008005c3 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  8005c3:	55                   	push   %ebp
  8005c4:	89 e5                	mov    %esp,%ebp
  8005c6:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8005c9:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  8005d0:	8b 45 08             	mov    0x8(%ebp),%eax
  8005d3:	c1 e0 08             	shl    $0x8,%eax
  8005d6:	a3 ac 31 a0 00       	mov    %eax,0xa031ac
	va_start(ap, fmt);
  8005db:	8d 45 0c             	lea    0xc(%ebp),%eax
  8005de:	83 c0 04             	add    $0x4,%eax
  8005e1:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8005e4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005e7:	83 ec 08             	sub    $0x8,%esp
  8005ea:	ff 75 f4             	pushl  -0xc(%ebp)
  8005ed:	50                   	push   %eax
  8005ee:	e8 34 ff ff ff       	call   800527 <vcprintf>
  8005f3:	83 c4 10             	add    $0x10,%esp
  8005f6:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  8005f9:	c7 05 ac 31 a0 00 00 	movl   $0x700,0xa031ac
  800600:	07 00 00 

	return cnt;
  800603:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800606:	c9                   	leave  
  800607:	c3                   	ret    

00800608 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800608:	55                   	push   %ebp
  800609:	89 e5                	mov    %esp,%ebp
  80060b:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  80060e:	e8 d7 0e 00 00       	call   8014ea <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800613:	8d 45 0c             	lea    0xc(%ebp),%eax
  800616:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800619:	8b 45 08             	mov    0x8(%ebp),%eax
  80061c:	83 ec 08             	sub    $0x8,%esp
  80061f:	ff 75 f4             	pushl  -0xc(%ebp)
  800622:	50                   	push   %eax
  800623:	e8 ff fe ff ff       	call   800527 <vcprintf>
  800628:	83 c4 10             	add    $0x10,%esp
  80062b:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  80062e:	e8 d1 0e 00 00       	call   801504 <sys_unlock_cons>
	return cnt;
  800633:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800636:	c9                   	leave  
  800637:	c3                   	ret    

00800638 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800638:	55                   	push   %ebp
  800639:	89 e5                	mov    %esp,%ebp
  80063b:	53                   	push   %ebx
  80063c:	83 ec 14             	sub    $0x14,%esp
  80063f:	8b 45 10             	mov    0x10(%ebp),%eax
  800642:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800645:	8b 45 14             	mov    0x14(%ebp),%eax
  800648:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  80064b:	8b 45 18             	mov    0x18(%ebp),%eax
  80064e:	ba 00 00 00 00       	mov    $0x0,%edx
  800653:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800656:	77 55                	ja     8006ad <printnum+0x75>
  800658:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80065b:	72 05                	jb     800662 <printnum+0x2a>
  80065d:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800660:	77 4b                	ja     8006ad <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800662:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800665:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800668:	8b 45 18             	mov    0x18(%ebp),%eax
  80066b:	ba 00 00 00 00       	mov    $0x0,%edx
  800670:	52                   	push   %edx
  800671:	50                   	push   %eax
  800672:	ff 75 f4             	pushl  -0xc(%ebp)
  800675:	ff 75 f0             	pushl  -0x10(%ebp)
  800678:	e8 73 13 00 00       	call   8019f0 <__udivdi3>
  80067d:	83 c4 10             	add    $0x10,%esp
  800680:	83 ec 04             	sub    $0x4,%esp
  800683:	ff 75 20             	pushl  0x20(%ebp)
  800686:	53                   	push   %ebx
  800687:	ff 75 18             	pushl  0x18(%ebp)
  80068a:	52                   	push   %edx
  80068b:	50                   	push   %eax
  80068c:	ff 75 0c             	pushl  0xc(%ebp)
  80068f:	ff 75 08             	pushl  0x8(%ebp)
  800692:	e8 a1 ff ff ff       	call   800638 <printnum>
  800697:	83 c4 20             	add    $0x20,%esp
  80069a:	eb 1a                	jmp    8006b6 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  80069c:	83 ec 08             	sub    $0x8,%esp
  80069f:	ff 75 0c             	pushl  0xc(%ebp)
  8006a2:	ff 75 20             	pushl  0x20(%ebp)
  8006a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8006a8:	ff d0                	call   *%eax
  8006aa:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  8006ad:	ff 4d 1c             	decl   0x1c(%ebp)
  8006b0:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  8006b4:	7f e6                	jg     80069c <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8006b6:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8006b9:	bb 00 00 00 00       	mov    $0x0,%ebx
  8006be:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8006c1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8006c4:	53                   	push   %ebx
  8006c5:	51                   	push   %ecx
  8006c6:	52                   	push   %edx
  8006c7:	50                   	push   %eax
  8006c8:	e8 33 14 00 00       	call   801b00 <__umoddi3>
  8006cd:	83 c4 10             	add    $0x10,%esp
  8006d0:	05 54 22 80 00       	add    $0x802254,%eax
  8006d5:	8a 00                	mov    (%eax),%al
  8006d7:	0f be c0             	movsbl %al,%eax
  8006da:	83 ec 08             	sub    $0x8,%esp
  8006dd:	ff 75 0c             	pushl  0xc(%ebp)
  8006e0:	50                   	push   %eax
  8006e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8006e4:	ff d0                	call   *%eax
  8006e6:	83 c4 10             	add    $0x10,%esp
}
  8006e9:	90                   	nop
  8006ea:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8006ed:	c9                   	leave  
  8006ee:	c3                   	ret    

008006ef <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  8006ef:	55                   	push   %ebp
  8006f0:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8006f2:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8006f6:	7e 1c                	jle    800714 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  8006f8:	8b 45 08             	mov    0x8(%ebp),%eax
  8006fb:	8b 00                	mov    (%eax),%eax
  8006fd:	8d 50 08             	lea    0x8(%eax),%edx
  800700:	8b 45 08             	mov    0x8(%ebp),%eax
  800703:	89 10                	mov    %edx,(%eax)
  800705:	8b 45 08             	mov    0x8(%ebp),%eax
  800708:	8b 00                	mov    (%eax),%eax
  80070a:	83 e8 08             	sub    $0x8,%eax
  80070d:	8b 50 04             	mov    0x4(%eax),%edx
  800710:	8b 00                	mov    (%eax),%eax
  800712:	eb 40                	jmp    800754 <getuint+0x65>
	else if (lflag)
  800714:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800718:	74 1e                	je     800738 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  80071a:	8b 45 08             	mov    0x8(%ebp),%eax
  80071d:	8b 00                	mov    (%eax),%eax
  80071f:	8d 50 04             	lea    0x4(%eax),%edx
  800722:	8b 45 08             	mov    0x8(%ebp),%eax
  800725:	89 10                	mov    %edx,(%eax)
  800727:	8b 45 08             	mov    0x8(%ebp),%eax
  80072a:	8b 00                	mov    (%eax),%eax
  80072c:	83 e8 04             	sub    $0x4,%eax
  80072f:	8b 00                	mov    (%eax),%eax
  800731:	ba 00 00 00 00       	mov    $0x0,%edx
  800736:	eb 1c                	jmp    800754 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800738:	8b 45 08             	mov    0x8(%ebp),%eax
  80073b:	8b 00                	mov    (%eax),%eax
  80073d:	8d 50 04             	lea    0x4(%eax),%edx
  800740:	8b 45 08             	mov    0x8(%ebp),%eax
  800743:	89 10                	mov    %edx,(%eax)
  800745:	8b 45 08             	mov    0x8(%ebp),%eax
  800748:	8b 00                	mov    (%eax),%eax
  80074a:	83 e8 04             	sub    $0x4,%eax
  80074d:	8b 00                	mov    (%eax),%eax
  80074f:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800754:	5d                   	pop    %ebp
  800755:	c3                   	ret    

00800756 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800756:	55                   	push   %ebp
  800757:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800759:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80075d:	7e 1c                	jle    80077b <getint+0x25>
		return va_arg(*ap, long long);
  80075f:	8b 45 08             	mov    0x8(%ebp),%eax
  800762:	8b 00                	mov    (%eax),%eax
  800764:	8d 50 08             	lea    0x8(%eax),%edx
  800767:	8b 45 08             	mov    0x8(%ebp),%eax
  80076a:	89 10                	mov    %edx,(%eax)
  80076c:	8b 45 08             	mov    0x8(%ebp),%eax
  80076f:	8b 00                	mov    (%eax),%eax
  800771:	83 e8 08             	sub    $0x8,%eax
  800774:	8b 50 04             	mov    0x4(%eax),%edx
  800777:	8b 00                	mov    (%eax),%eax
  800779:	eb 38                	jmp    8007b3 <getint+0x5d>
	else if (lflag)
  80077b:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80077f:	74 1a                	je     80079b <getint+0x45>
		return va_arg(*ap, long);
  800781:	8b 45 08             	mov    0x8(%ebp),%eax
  800784:	8b 00                	mov    (%eax),%eax
  800786:	8d 50 04             	lea    0x4(%eax),%edx
  800789:	8b 45 08             	mov    0x8(%ebp),%eax
  80078c:	89 10                	mov    %edx,(%eax)
  80078e:	8b 45 08             	mov    0x8(%ebp),%eax
  800791:	8b 00                	mov    (%eax),%eax
  800793:	83 e8 04             	sub    $0x4,%eax
  800796:	8b 00                	mov    (%eax),%eax
  800798:	99                   	cltd   
  800799:	eb 18                	jmp    8007b3 <getint+0x5d>
	else
		return va_arg(*ap, int);
  80079b:	8b 45 08             	mov    0x8(%ebp),%eax
  80079e:	8b 00                	mov    (%eax),%eax
  8007a0:	8d 50 04             	lea    0x4(%eax),%edx
  8007a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8007a6:	89 10                	mov    %edx,(%eax)
  8007a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8007ab:	8b 00                	mov    (%eax),%eax
  8007ad:	83 e8 04             	sub    $0x4,%eax
  8007b0:	8b 00                	mov    (%eax),%eax
  8007b2:	99                   	cltd   
}
  8007b3:	5d                   	pop    %ebp
  8007b4:	c3                   	ret    

008007b5 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8007b5:	55                   	push   %ebp
  8007b6:	89 e5                	mov    %esp,%ebp
  8007b8:	56                   	push   %esi
  8007b9:	53                   	push   %ebx
  8007ba:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8007bd:	eb 17                	jmp    8007d6 <vprintfmt+0x21>
			if (ch == '\0')
  8007bf:	85 db                	test   %ebx,%ebx
  8007c1:	0f 84 c1 03 00 00    	je     800b88 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8007c7:	83 ec 08             	sub    $0x8,%esp
  8007ca:	ff 75 0c             	pushl  0xc(%ebp)
  8007cd:	53                   	push   %ebx
  8007ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8007d1:	ff d0                	call   *%eax
  8007d3:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8007d6:	8b 45 10             	mov    0x10(%ebp),%eax
  8007d9:	8d 50 01             	lea    0x1(%eax),%edx
  8007dc:	89 55 10             	mov    %edx,0x10(%ebp)
  8007df:	8a 00                	mov    (%eax),%al
  8007e1:	0f b6 d8             	movzbl %al,%ebx
  8007e4:	83 fb 25             	cmp    $0x25,%ebx
  8007e7:	75 d6                	jne    8007bf <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  8007e9:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  8007ed:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  8007f4:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  8007fb:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800802:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800809:	8b 45 10             	mov    0x10(%ebp),%eax
  80080c:	8d 50 01             	lea    0x1(%eax),%edx
  80080f:	89 55 10             	mov    %edx,0x10(%ebp)
  800812:	8a 00                	mov    (%eax),%al
  800814:	0f b6 d8             	movzbl %al,%ebx
  800817:	8d 43 dd             	lea    -0x23(%ebx),%eax
  80081a:	83 f8 5b             	cmp    $0x5b,%eax
  80081d:	0f 87 3d 03 00 00    	ja     800b60 <vprintfmt+0x3ab>
  800823:	8b 04 85 78 22 80 00 	mov    0x802278(,%eax,4),%eax
  80082a:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  80082c:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800830:	eb d7                	jmp    800809 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800832:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800836:	eb d1                	jmp    800809 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800838:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  80083f:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800842:	89 d0                	mov    %edx,%eax
  800844:	c1 e0 02             	shl    $0x2,%eax
  800847:	01 d0                	add    %edx,%eax
  800849:	01 c0                	add    %eax,%eax
  80084b:	01 d8                	add    %ebx,%eax
  80084d:	83 e8 30             	sub    $0x30,%eax
  800850:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800853:	8b 45 10             	mov    0x10(%ebp),%eax
  800856:	8a 00                	mov    (%eax),%al
  800858:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  80085b:	83 fb 2f             	cmp    $0x2f,%ebx
  80085e:	7e 3e                	jle    80089e <vprintfmt+0xe9>
  800860:	83 fb 39             	cmp    $0x39,%ebx
  800863:	7f 39                	jg     80089e <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800865:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800868:	eb d5                	jmp    80083f <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  80086a:	8b 45 14             	mov    0x14(%ebp),%eax
  80086d:	83 c0 04             	add    $0x4,%eax
  800870:	89 45 14             	mov    %eax,0x14(%ebp)
  800873:	8b 45 14             	mov    0x14(%ebp),%eax
  800876:	83 e8 04             	sub    $0x4,%eax
  800879:	8b 00                	mov    (%eax),%eax
  80087b:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  80087e:	eb 1f                	jmp    80089f <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800880:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800884:	79 83                	jns    800809 <vprintfmt+0x54>
				width = 0;
  800886:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  80088d:	e9 77 ff ff ff       	jmp    800809 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800892:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800899:	e9 6b ff ff ff       	jmp    800809 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  80089e:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  80089f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8008a3:	0f 89 60 ff ff ff    	jns    800809 <vprintfmt+0x54>
				width = precision, precision = -1;
  8008a9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8008ac:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8008af:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  8008b6:	e9 4e ff ff ff       	jmp    800809 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8008bb:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8008be:	e9 46 ff ff ff       	jmp    800809 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8008c3:	8b 45 14             	mov    0x14(%ebp),%eax
  8008c6:	83 c0 04             	add    $0x4,%eax
  8008c9:	89 45 14             	mov    %eax,0x14(%ebp)
  8008cc:	8b 45 14             	mov    0x14(%ebp),%eax
  8008cf:	83 e8 04             	sub    $0x4,%eax
  8008d2:	8b 00                	mov    (%eax),%eax
  8008d4:	83 ec 08             	sub    $0x8,%esp
  8008d7:	ff 75 0c             	pushl  0xc(%ebp)
  8008da:	50                   	push   %eax
  8008db:	8b 45 08             	mov    0x8(%ebp),%eax
  8008de:	ff d0                	call   *%eax
  8008e0:	83 c4 10             	add    $0x10,%esp
			break;
  8008e3:	e9 9b 02 00 00       	jmp    800b83 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  8008e8:	8b 45 14             	mov    0x14(%ebp),%eax
  8008eb:	83 c0 04             	add    $0x4,%eax
  8008ee:	89 45 14             	mov    %eax,0x14(%ebp)
  8008f1:	8b 45 14             	mov    0x14(%ebp),%eax
  8008f4:	83 e8 04             	sub    $0x4,%eax
  8008f7:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  8008f9:	85 db                	test   %ebx,%ebx
  8008fb:	79 02                	jns    8008ff <vprintfmt+0x14a>
				err = -err;
  8008fd:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  8008ff:	83 fb 64             	cmp    $0x64,%ebx
  800902:	7f 0b                	jg     80090f <vprintfmt+0x15a>
  800904:	8b 34 9d c0 20 80 00 	mov    0x8020c0(,%ebx,4),%esi
  80090b:	85 f6                	test   %esi,%esi
  80090d:	75 19                	jne    800928 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  80090f:	53                   	push   %ebx
  800910:	68 65 22 80 00       	push   $0x802265
  800915:	ff 75 0c             	pushl  0xc(%ebp)
  800918:	ff 75 08             	pushl  0x8(%ebp)
  80091b:	e8 70 02 00 00       	call   800b90 <printfmt>
  800920:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800923:	e9 5b 02 00 00       	jmp    800b83 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800928:	56                   	push   %esi
  800929:	68 6e 22 80 00       	push   $0x80226e
  80092e:	ff 75 0c             	pushl  0xc(%ebp)
  800931:	ff 75 08             	pushl  0x8(%ebp)
  800934:	e8 57 02 00 00       	call   800b90 <printfmt>
  800939:	83 c4 10             	add    $0x10,%esp
			break;
  80093c:	e9 42 02 00 00       	jmp    800b83 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800941:	8b 45 14             	mov    0x14(%ebp),%eax
  800944:	83 c0 04             	add    $0x4,%eax
  800947:	89 45 14             	mov    %eax,0x14(%ebp)
  80094a:	8b 45 14             	mov    0x14(%ebp),%eax
  80094d:	83 e8 04             	sub    $0x4,%eax
  800950:	8b 30                	mov    (%eax),%esi
  800952:	85 f6                	test   %esi,%esi
  800954:	75 05                	jne    80095b <vprintfmt+0x1a6>
				p = "(null)";
  800956:	be 71 22 80 00       	mov    $0x802271,%esi
			if (width > 0 && padc != '-')
  80095b:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80095f:	7e 6d                	jle    8009ce <vprintfmt+0x219>
  800961:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800965:	74 67                	je     8009ce <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800967:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80096a:	83 ec 08             	sub    $0x8,%esp
  80096d:	50                   	push   %eax
  80096e:	56                   	push   %esi
  80096f:	e8 1e 03 00 00       	call   800c92 <strnlen>
  800974:	83 c4 10             	add    $0x10,%esp
  800977:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  80097a:	eb 16                	jmp    800992 <vprintfmt+0x1dd>
					putch(padc, putdat);
  80097c:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800980:	83 ec 08             	sub    $0x8,%esp
  800983:	ff 75 0c             	pushl  0xc(%ebp)
  800986:	50                   	push   %eax
  800987:	8b 45 08             	mov    0x8(%ebp),%eax
  80098a:	ff d0                	call   *%eax
  80098c:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  80098f:	ff 4d e4             	decl   -0x1c(%ebp)
  800992:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800996:	7f e4                	jg     80097c <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800998:	eb 34                	jmp    8009ce <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  80099a:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  80099e:	74 1c                	je     8009bc <vprintfmt+0x207>
  8009a0:	83 fb 1f             	cmp    $0x1f,%ebx
  8009a3:	7e 05                	jle    8009aa <vprintfmt+0x1f5>
  8009a5:	83 fb 7e             	cmp    $0x7e,%ebx
  8009a8:	7e 12                	jle    8009bc <vprintfmt+0x207>
					putch('?', putdat);
  8009aa:	83 ec 08             	sub    $0x8,%esp
  8009ad:	ff 75 0c             	pushl  0xc(%ebp)
  8009b0:	6a 3f                	push   $0x3f
  8009b2:	8b 45 08             	mov    0x8(%ebp),%eax
  8009b5:	ff d0                	call   *%eax
  8009b7:	83 c4 10             	add    $0x10,%esp
  8009ba:	eb 0f                	jmp    8009cb <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8009bc:	83 ec 08             	sub    $0x8,%esp
  8009bf:	ff 75 0c             	pushl  0xc(%ebp)
  8009c2:	53                   	push   %ebx
  8009c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8009c6:	ff d0                	call   *%eax
  8009c8:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8009cb:	ff 4d e4             	decl   -0x1c(%ebp)
  8009ce:	89 f0                	mov    %esi,%eax
  8009d0:	8d 70 01             	lea    0x1(%eax),%esi
  8009d3:	8a 00                	mov    (%eax),%al
  8009d5:	0f be d8             	movsbl %al,%ebx
  8009d8:	85 db                	test   %ebx,%ebx
  8009da:	74 24                	je     800a00 <vprintfmt+0x24b>
  8009dc:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8009e0:	78 b8                	js     80099a <vprintfmt+0x1e5>
  8009e2:	ff 4d e0             	decl   -0x20(%ebp)
  8009e5:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8009e9:	79 af                	jns    80099a <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8009eb:	eb 13                	jmp    800a00 <vprintfmt+0x24b>
				putch(' ', putdat);
  8009ed:	83 ec 08             	sub    $0x8,%esp
  8009f0:	ff 75 0c             	pushl  0xc(%ebp)
  8009f3:	6a 20                	push   $0x20
  8009f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8009f8:	ff d0                	call   *%eax
  8009fa:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8009fd:	ff 4d e4             	decl   -0x1c(%ebp)
  800a00:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a04:	7f e7                	jg     8009ed <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800a06:	e9 78 01 00 00       	jmp    800b83 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800a0b:	83 ec 08             	sub    $0x8,%esp
  800a0e:	ff 75 e8             	pushl  -0x18(%ebp)
  800a11:	8d 45 14             	lea    0x14(%ebp),%eax
  800a14:	50                   	push   %eax
  800a15:	e8 3c fd ff ff       	call   800756 <getint>
  800a1a:	83 c4 10             	add    $0x10,%esp
  800a1d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a20:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800a23:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800a26:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800a29:	85 d2                	test   %edx,%edx
  800a2b:	79 23                	jns    800a50 <vprintfmt+0x29b>
				putch('-', putdat);
  800a2d:	83 ec 08             	sub    $0x8,%esp
  800a30:	ff 75 0c             	pushl  0xc(%ebp)
  800a33:	6a 2d                	push   $0x2d
  800a35:	8b 45 08             	mov    0x8(%ebp),%eax
  800a38:	ff d0                	call   *%eax
  800a3a:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800a3d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800a40:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800a43:	f7 d8                	neg    %eax
  800a45:	83 d2 00             	adc    $0x0,%edx
  800a48:	f7 da                	neg    %edx
  800a4a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a4d:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800a50:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800a57:	e9 bc 00 00 00       	jmp    800b18 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800a5c:	83 ec 08             	sub    $0x8,%esp
  800a5f:	ff 75 e8             	pushl  -0x18(%ebp)
  800a62:	8d 45 14             	lea    0x14(%ebp),%eax
  800a65:	50                   	push   %eax
  800a66:	e8 84 fc ff ff       	call   8006ef <getuint>
  800a6b:	83 c4 10             	add    $0x10,%esp
  800a6e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a71:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800a74:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800a7b:	e9 98 00 00 00       	jmp    800b18 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800a80:	83 ec 08             	sub    $0x8,%esp
  800a83:	ff 75 0c             	pushl  0xc(%ebp)
  800a86:	6a 58                	push   $0x58
  800a88:	8b 45 08             	mov    0x8(%ebp),%eax
  800a8b:	ff d0                	call   *%eax
  800a8d:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800a90:	83 ec 08             	sub    $0x8,%esp
  800a93:	ff 75 0c             	pushl  0xc(%ebp)
  800a96:	6a 58                	push   $0x58
  800a98:	8b 45 08             	mov    0x8(%ebp),%eax
  800a9b:	ff d0                	call   *%eax
  800a9d:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800aa0:	83 ec 08             	sub    $0x8,%esp
  800aa3:	ff 75 0c             	pushl  0xc(%ebp)
  800aa6:	6a 58                	push   $0x58
  800aa8:	8b 45 08             	mov    0x8(%ebp),%eax
  800aab:	ff d0                	call   *%eax
  800aad:	83 c4 10             	add    $0x10,%esp
			break;
  800ab0:	e9 ce 00 00 00       	jmp    800b83 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800ab5:	83 ec 08             	sub    $0x8,%esp
  800ab8:	ff 75 0c             	pushl  0xc(%ebp)
  800abb:	6a 30                	push   $0x30
  800abd:	8b 45 08             	mov    0x8(%ebp),%eax
  800ac0:	ff d0                	call   *%eax
  800ac2:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800ac5:	83 ec 08             	sub    $0x8,%esp
  800ac8:	ff 75 0c             	pushl  0xc(%ebp)
  800acb:	6a 78                	push   $0x78
  800acd:	8b 45 08             	mov    0x8(%ebp),%eax
  800ad0:	ff d0                	call   *%eax
  800ad2:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800ad5:	8b 45 14             	mov    0x14(%ebp),%eax
  800ad8:	83 c0 04             	add    $0x4,%eax
  800adb:	89 45 14             	mov    %eax,0x14(%ebp)
  800ade:	8b 45 14             	mov    0x14(%ebp),%eax
  800ae1:	83 e8 04             	sub    $0x4,%eax
  800ae4:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800ae6:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ae9:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800af0:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800af7:	eb 1f                	jmp    800b18 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800af9:	83 ec 08             	sub    $0x8,%esp
  800afc:	ff 75 e8             	pushl  -0x18(%ebp)
  800aff:	8d 45 14             	lea    0x14(%ebp),%eax
  800b02:	50                   	push   %eax
  800b03:	e8 e7 fb ff ff       	call   8006ef <getuint>
  800b08:	83 c4 10             	add    $0x10,%esp
  800b0b:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b0e:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800b11:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800b18:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800b1c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800b1f:	83 ec 04             	sub    $0x4,%esp
  800b22:	52                   	push   %edx
  800b23:	ff 75 e4             	pushl  -0x1c(%ebp)
  800b26:	50                   	push   %eax
  800b27:	ff 75 f4             	pushl  -0xc(%ebp)
  800b2a:	ff 75 f0             	pushl  -0x10(%ebp)
  800b2d:	ff 75 0c             	pushl  0xc(%ebp)
  800b30:	ff 75 08             	pushl  0x8(%ebp)
  800b33:	e8 00 fb ff ff       	call   800638 <printnum>
  800b38:	83 c4 20             	add    $0x20,%esp
			break;
  800b3b:	eb 46                	jmp    800b83 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800b3d:	83 ec 08             	sub    $0x8,%esp
  800b40:	ff 75 0c             	pushl  0xc(%ebp)
  800b43:	53                   	push   %ebx
  800b44:	8b 45 08             	mov    0x8(%ebp),%eax
  800b47:	ff d0                	call   *%eax
  800b49:	83 c4 10             	add    $0x10,%esp
			break;
  800b4c:	eb 35                	jmp    800b83 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800b4e:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  800b55:	eb 2c                	jmp    800b83 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800b57:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  800b5e:	eb 23                	jmp    800b83 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800b60:	83 ec 08             	sub    $0x8,%esp
  800b63:	ff 75 0c             	pushl  0xc(%ebp)
  800b66:	6a 25                	push   $0x25
  800b68:	8b 45 08             	mov    0x8(%ebp),%eax
  800b6b:	ff d0                	call   *%eax
  800b6d:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800b70:	ff 4d 10             	decl   0x10(%ebp)
  800b73:	eb 03                	jmp    800b78 <vprintfmt+0x3c3>
  800b75:	ff 4d 10             	decl   0x10(%ebp)
  800b78:	8b 45 10             	mov    0x10(%ebp),%eax
  800b7b:	48                   	dec    %eax
  800b7c:	8a 00                	mov    (%eax),%al
  800b7e:	3c 25                	cmp    $0x25,%al
  800b80:	75 f3                	jne    800b75 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800b82:	90                   	nop
		}
	}
  800b83:	e9 35 fc ff ff       	jmp    8007bd <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800b88:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800b89:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800b8c:	5b                   	pop    %ebx
  800b8d:	5e                   	pop    %esi
  800b8e:	5d                   	pop    %ebp
  800b8f:	c3                   	ret    

00800b90 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800b90:	55                   	push   %ebp
  800b91:	89 e5                	mov    %esp,%ebp
  800b93:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800b96:	8d 45 10             	lea    0x10(%ebp),%eax
  800b99:	83 c0 04             	add    $0x4,%eax
  800b9c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800b9f:	8b 45 10             	mov    0x10(%ebp),%eax
  800ba2:	ff 75 f4             	pushl  -0xc(%ebp)
  800ba5:	50                   	push   %eax
  800ba6:	ff 75 0c             	pushl  0xc(%ebp)
  800ba9:	ff 75 08             	pushl  0x8(%ebp)
  800bac:	e8 04 fc ff ff       	call   8007b5 <vprintfmt>
  800bb1:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800bb4:	90                   	nop
  800bb5:	c9                   	leave  
  800bb6:	c3                   	ret    

00800bb7 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800bb7:	55                   	push   %ebp
  800bb8:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800bba:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bbd:	8b 40 08             	mov    0x8(%eax),%eax
  800bc0:	8d 50 01             	lea    0x1(%eax),%edx
  800bc3:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bc6:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800bc9:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bcc:	8b 10                	mov    (%eax),%edx
  800bce:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bd1:	8b 40 04             	mov    0x4(%eax),%eax
  800bd4:	39 c2                	cmp    %eax,%edx
  800bd6:	73 12                	jae    800bea <sprintputch+0x33>
		*b->buf++ = ch;
  800bd8:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bdb:	8b 00                	mov    (%eax),%eax
  800bdd:	8d 48 01             	lea    0x1(%eax),%ecx
  800be0:	8b 55 0c             	mov    0xc(%ebp),%edx
  800be3:	89 0a                	mov    %ecx,(%edx)
  800be5:	8b 55 08             	mov    0x8(%ebp),%edx
  800be8:	88 10                	mov    %dl,(%eax)
}
  800bea:	90                   	nop
  800beb:	5d                   	pop    %ebp
  800bec:	c3                   	ret    

00800bed <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800bed:	55                   	push   %ebp
  800bee:	89 e5                	mov    %esp,%ebp
  800bf0:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800bf3:	8b 45 08             	mov    0x8(%ebp),%eax
  800bf6:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800bf9:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bfc:	8d 50 ff             	lea    -0x1(%eax),%edx
  800bff:	8b 45 08             	mov    0x8(%ebp),%eax
  800c02:	01 d0                	add    %edx,%eax
  800c04:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c07:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800c0e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800c12:	74 06                	je     800c1a <vsnprintf+0x2d>
  800c14:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800c18:	7f 07                	jg     800c21 <vsnprintf+0x34>
		return -E_INVAL;
  800c1a:	b8 03 00 00 00       	mov    $0x3,%eax
  800c1f:	eb 20                	jmp    800c41 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800c21:	ff 75 14             	pushl  0x14(%ebp)
  800c24:	ff 75 10             	pushl  0x10(%ebp)
  800c27:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800c2a:	50                   	push   %eax
  800c2b:	68 b7 0b 80 00       	push   $0x800bb7
  800c30:	e8 80 fb ff ff       	call   8007b5 <vprintfmt>
  800c35:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800c38:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800c3b:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800c3e:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800c41:	c9                   	leave  
  800c42:	c3                   	ret    

00800c43 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800c43:	55                   	push   %ebp
  800c44:	89 e5                	mov    %esp,%ebp
  800c46:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800c49:	8d 45 10             	lea    0x10(%ebp),%eax
  800c4c:	83 c0 04             	add    $0x4,%eax
  800c4f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800c52:	8b 45 10             	mov    0x10(%ebp),%eax
  800c55:	ff 75 f4             	pushl  -0xc(%ebp)
  800c58:	50                   	push   %eax
  800c59:	ff 75 0c             	pushl  0xc(%ebp)
  800c5c:	ff 75 08             	pushl  0x8(%ebp)
  800c5f:	e8 89 ff ff ff       	call   800bed <vsnprintf>
  800c64:	83 c4 10             	add    $0x10,%esp
  800c67:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800c6a:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800c6d:	c9                   	leave  
  800c6e:	c3                   	ret    

00800c6f <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800c6f:	55                   	push   %ebp
  800c70:	89 e5                	mov    %esp,%ebp
  800c72:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800c75:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800c7c:	eb 06                	jmp    800c84 <strlen+0x15>
		n++;
  800c7e:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800c81:	ff 45 08             	incl   0x8(%ebp)
  800c84:	8b 45 08             	mov    0x8(%ebp),%eax
  800c87:	8a 00                	mov    (%eax),%al
  800c89:	84 c0                	test   %al,%al
  800c8b:	75 f1                	jne    800c7e <strlen+0xf>
		n++;
	return n;
  800c8d:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800c90:	c9                   	leave  
  800c91:	c3                   	ret    

00800c92 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800c92:	55                   	push   %ebp
  800c93:	89 e5                	mov    %esp,%ebp
  800c95:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800c98:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800c9f:	eb 09                	jmp    800caa <strnlen+0x18>
		n++;
  800ca1:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800ca4:	ff 45 08             	incl   0x8(%ebp)
  800ca7:	ff 4d 0c             	decl   0xc(%ebp)
  800caa:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800cae:	74 09                	je     800cb9 <strnlen+0x27>
  800cb0:	8b 45 08             	mov    0x8(%ebp),%eax
  800cb3:	8a 00                	mov    (%eax),%al
  800cb5:	84 c0                	test   %al,%al
  800cb7:	75 e8                	jne    800ca1 <strnlen+0xf>
		n++;
	return n;
  800cb9:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800cbc:	c9                   	leave  
  800cbd:	c3                   	ret    

00800cbe <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800cbe:	55                   	push   %ebp
  800cbf:	89 e5                	mov    %esp,%ebp
  800cc1:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800cc4:	8b 45 08             	mov    0x8(%ebp),%eax
  800cc7:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800cca:	90                   	nop
  800ccb:	8b 45 08             	mov    0x8(%ebp),%eax
  800cce:	8d 50 01             	lea    0x1(%eax),%edx
  800cd1:	89 55 08             	mov    %edx,0x8(%ebp)
  800cd4:	8b 55 0c             	mov    0xc(%ebp),%edx
  800cd7:	8d 4a 01             	lea    0x1(%edx),%ecx
  800cda:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800cdd:	8a 12                	mov    (%edx),%dl
  800cdf:	88 10                	mov    %dl,(%eax)
  800ce1:	8a 00                	mov    (%eax),%al
  800ce3:	84 c0                	test   %al,%al
  800ce5:	75 e4                	jne    800ccb <strcpy+0xd>
		/* do nothing */;
	return ret;
  800ce7:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800cea:	c9                   	leave  
  800ceb:	c3                   	ret    

00800cec <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800cec:	55                   	push   %ebp
  800ced:	89 e5                	mov    %esp,%ebp
  800cef:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800cf2:	8b 45 08             	mov    0x8(%ebp),%eax
  800cf5:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800cf8:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800cff:	eb 1f                	jmp    800d20 <strncpy+0x34>
		*dst++ = *src;
  800d01:	8b 45 08             	mov    0x8(%ebp),%eax
  800d04:	8d 50 01             	lea    0x1(%eax),%edx
  800d07:	89 55 08             	mov    %edx,0x8(%ebp)
  800d0a:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d0d:	8a 12                	mov    (%edx),%dl
  800d0f:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800d11:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d14:	8a 00                	mov    (%eax),%al
  800d16:	84 c0                	test   %al,%al
  800d18:	74 03                	je     800d1d <strncpy+0x31>
			src++;
  800d1a:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800d1d:	ff 45 fc             	incl   -0x4(%ebp)
  800d20:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d23:	3b 45 10             	cmp    0x10(%ebp),%eax
  800d26:	72 d9                	jb     800d01 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800d28:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800d2b:	c9                   	leave  
  800d2c:	c3                   	ret    

00800d2d <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800d2d:	55                   	push   %ebp
  800d2e:	89 e5                	mov    %esp,%ebp
  800d30:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800d33:	8b 45 08             	mov    0x8(%ebp),%eax
  800d36:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800d39:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800d3d:	74 30                	je     800d6f <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800d3f:	eb 16                	jmp    800d57 <strlcpy+0x2a>
			*dst++ = *src++;
  800d41:	8b 45 08             	mov    0x8(%ebp),%eax
  800d44:	8d 50 01             	lea    0x1(%eax),%edx
  800d47:	89 55 08             	mov    %edx,0x8(%ebp)
  800d4a:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d4d:	8d 4a 01             	lea    0x1(%edx),%ecx
  800d50:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800d53:	8a 12                	mov    (%edx),%dl
  800d55:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800d57:	ff 4d 10             	decl   0x10(%ebp)
  800d5a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800d5e:	74 09                	je     800d69 <strlcpy+0x3c>
  800d60:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d63:	8a 00                	mov    (%eax),%al
  800d65:	84 c0                	test   %al,%al
  800d67:	75 d8                	jne    800d41 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800d69:	8b 45 08             	mov    0x8(%ebp),%eax
  800d6c:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800d6f:	8b 55 08             	mov    0x8(%ebp),%edx
  800d72:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d75:	29 c2                	sub    %eax,%edx
  800d77:	89 d0                	mov    %edx,%eax
}
  800d79:	c9                   	leave  
  800d7a:	c3                   	ret    

00800d7b <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800d7b:	55                   	push   %ebp
  800d7c:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800d7e:	eb 06                	jmp    800d86 <strcmp+0xb>
		p++, q++;
  800d80:	ff 45 08             	incl   0x8(%ebp)
  800d83:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800d86:	8b 45 08             	mov    0x8(%ebp),%eax
  800d89:	8a 00                	mov    (%eax),%al
  800d8b:	84 c0                	test   %al,%al
  800d8d:	74 0e                	je     800d9d <strcmp+0x22>
  800d8f:	8b 45 08             	mov    0x8(%ebp),%eax
  800d92:	8a 10                	mov    (%eax),%dl
  800d94:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d97:	8a 00                	mov    (%eax),%al
  800d99:	38 c2                	cmp    %al,%dl
  800d9b:	74 e3                	je     800d80 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800d9d:	8b 45 08             	mov    0x8(%ebp),%eax
  800da0:	8a 00                	mov    (%eax),%al
  800da2:	0f b6 d0             	movzbl %al,%edx
  800da5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800da8:	8a 00                	mov    (%eax),%al
  800daa:	0f b6 c0             	movzbl %al,%eax
  800dad:	29 c2                	sub    %eax,%edx
  800daf:	89 d0                	mov    %edx,%eax
}
  800db1:	5d                   	pop    %ebp
  800db2:	c3                   	ret    

00800db3 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800db3:	55                   	push   %ebp
  800db4:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800db6:	eb 09                	jmp    800dc1 <strncmp+0xe>
		n--, p++, q++;
  800db8:	ff 4d 10             	decl   0x10(%ebp)
  800dbb:	ff 45 08             	incl   0x8(%ebp)
  800dbe:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800dc1:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800dc5:	74 17                	je     800dde <strncmp+0x2b>
  800dc7:	8b 45 08             	mov    0x8(%ebp),%eax
  800dca:	8a 00                	mov    (%eax),%al
  800dcc:	84 c0                	test   %al,%al
  800dce:	74 0e                	je     800dde <strncmp+0x2b>
  800dd0:	8b 45 08             	mov    0x8(%ebp),%eax
  800dd3:	8a 10                	mov    (%eax),%dl
  800dd5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dd8:	8a 00                	mov    (%eax),%al
  800dda:	38 c2                	cmp    %al,%dl
  800ddc:	74 da                	je     800db8 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800dde:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800de2:	75 07                	jne    800deb <strncmp+0x38>
		return 0;
  800de4:	b8 00 00 00 00       	mov    $0x0,%eax
  800de9:	eb 14                	jmp    800dff <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800deb:	8b 45 08             	mov    0x8(%ebp),%eax
  800dee:	8a 00                	mov    (%eax),%al
  800df0:	0f b6 d0             	movzbl %al,%edx
  800df3:	8b 45 0c             	mov    0xc(%ebp),%eax
  800df6:	8a 00                	mov    (%eax),%al
  800df8:	0f b6 c0             	movzbl %al,%eax
  800dfb:	29 c2                	sub    %eax,%edx
  800dfd:	89 d0                	mov    %edx,%eax
}
  800dff:	5d                   	pop    %ebp
  800e00:	c3                   	ret    

00800e01 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800e01:	55                   	push   %ebp
  800e02:	89 e5                	mov    %esp,%ebp
  800e04:	83 ec 04             	sub    $0x4,%esp
  800e07:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e0a:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800e0d:	eb 12                	jmp    800e21 <strchr+0x20>
		if (*s == c)
  800e0f:	8b 45 08             	mov    0x8(%ebp),%eax
  800e12:	8a 00                	mov    (%eax),%al
  800e14:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800e17:	75 05                	jne    800e1e <strchr+0x1d>
			return (char *) s;
  800e19:	8b 45 08             	mov    0x8(%ebp),%eax
  800e1c:	eb 11                	jmp    800e2f <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800e1e:	ff 45 08             	incl   0x8(%ebp)
  800e21:	8b 45 08             	mov    0x8(%ebp),%eax
  800e24:	8a 00                	mov    (%eax),%al
  800e26:	84 c0                	test   %al,%al
  800e28:	75 e5                	jne    800e0f <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800e2a:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800e2f:	c9                   	leave  
  800e30:	c3                   	ret    

00800e31 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800e31:	55                   	push   %ebp
  800e32:	89 e5                	mov    %esp,%ebp
  800e34:	83 ec 04             	sub    $0x4,%esp
  800e37:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e3a:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800e3d:	eb 0d                	jmp    800e4c <strfind+0x1b>
		if (*s == c)
  800e3f:	8b 45 08             	mov    0x8(%ebp),%eax
  800e42:	8a 00                	mov    (%eax),%al
  800e44:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800e47:	74 0e                	je     800e57 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800e49:	ff 45 08             	incl   0x8(%ebp)
  800e4c:	8b 45 08             	mov    0x8(%ebp),%eax
  800e4f:	8a 00                	mov    (%eax),%al
  800e51:	84 c0                	test   %al,%al
  800e53:	75 ea                	jne    800e3f <strfind+0xe>
  800e55:	eb 01                	jmp    800e58 <strfind+0x27>
		if (*s == c)
			break;
  800e57:	90                   	nop
	return (char *) s;
  800e58:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800e5b:	c9                   	leave  
  800e5c:	c3                   	ret    

00800e5d <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800e5d:	55                   	push   %ebp
  800e5e:	89 e5                	mov    %esp,%ebp
  800e60:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800e63:	8b 45 08             	mov    0x8(%ebp),%eax
  800e66:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800e69:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800e6d:	76 63                	jbe    800ed2 <memset+0x75>
		uint64 data_block = c;
  800e6f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e72:	99                   	cltd   
  800e73:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800e76:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800e79:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800e7c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800e7f:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800e83:	c1 e0 08             	shl    $0x8,%eax
  800e86:	09 45 f0             	or     %eax,-0x10(%ebp)
  800e89:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800e8c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800e8f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800e92:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800e96:	c1 e0 10             	shl    $0x10,%eax
  800e99:	09 45 f0             	or     %eax,-0x10(%ebp)
  800e9c:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800e9f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ea2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800ea5:	89 c2                	mov    %eax,%edx
  800ea7:	b8 00 00 00 00       	mov    $0x0,%eax
  800eac:	09 45 f0             	or     %eax,-0x10(%ebp)
  800eaf:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800eb2:	eb 18                	jmp    800ecc <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800eb4:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800eb7:	8d 41 08             	lea    0x8(%ecx),%eax
  800eba:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800ebd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ec0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800ec3:	89 01                	mov    %eax,(%ecx)
  800ec5:	89 51 04             	mov    %edx,0x4(%ecx)
  800ec8:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800ecc:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800ed0:	77 e2                	ja     800eb4 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800ed2:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ed6:	74 23                	je     800efb <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800ed8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800edb:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800ede:	eb 0e                	jmp    800eee <memset+0x91>
			*p8++ = (uint8)c;
  800ee0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800ee3:	8d 50 01             	lea    0x1(%eax),%edx
  800ee6:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800ee9:	8b 55 0c             	mov    0xc(%ebp),%edx
  800eec:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800eee:	8b 45 10             	mov    0x10(%ebp),%eax
  800ef1:	8d 50 ff             	lea    -0x1(%eax),%edx
  800ef4:	89 55 10             	mov    %edx,0x10(%ebp)
  800ef7:	85 c0                	test   %eax,%eax
  800ef9:	75 e5                	jne    800ee0 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800efb:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800efe:	c9                   	leave  
  800eff:	c3                   	ret    

00800f00 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800f00:	55                   	push   %ebp
  800f01:	89 e5                	mov    %esp,%ebp
  800f03:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800f06:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f09:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800f0c:	8b 45 08             	mov    0x8(%ebp),%eax
  800f0f:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800f12:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f16:	76 24                	jbe    800f3c <memcpy+0x3c>
		while(n >= 8){
  800f18:	eb 1c                	jmp    800f36 <memcpy+0x36>
			*d64 = *s64;
  800f1a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f1d:	8b 50 04             	mov    0x4(%eax),%edx
  800f20:	8b 00                	mov    (%eax),%eax
  800f22:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  800f25:	89 01                	mov    %eax,(%ecx)
  800f27:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  800f2a:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  800f2e:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  800f32:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  800f36:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f3a:	77 de                	ja     800f1a <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  800f3c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f40:	74 31                	je     800f73 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  800f42:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f45:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  800f48:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800f4b:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  800f4e:	eb 16                	jmp    800f66 <memcpy+0x66>
			*d8++ = *s8++;
  800f50:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f53:	8d 50 01             	lea    0x1(%eax),%edx
  800f56:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800f59:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f5c:	8d 4a 01             	lea    0x1(%edx),%ecx
  800f5f:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  800f62:	8a 12                	mov    (%edx),%dl
  800f64:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  800f66:	8b 45 10             	mov    0x10(%ebp),%eax
  800f69:	8d 50 ff             	lea    -0x1(%eax),%edx
  800f6c:	89 55 10             	mov    %edx,0x10(%ebp)
  800f6f:	85 c0                	test   %eax,%eax
  800f71:	75 dd                	jne    800f50 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  800f73:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f76:	c9                   	leave  
  800f77:	c3                   	ret    

00800f78 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  800f78:	55                   	push   %ebp
  800f79:	89 e5                	mov    %esp,%ebp
  800f7b:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  800f7e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f81:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  800f84:	8b 45 08             	mov    0x8(%ebp),%eax
  800f87:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  800f8a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f8d:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800f90:	73 50                	jae    800fe2 <memmove+0x6a>
  800f92:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800f95:	8b 45 10             	mov    0x10(%ebp),%eax
  800f98:	01 d0                	add    %edx,%eax
  800f9a:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800f9d:	76 43                	jbe    800fe2 <memmove+0x6a>
		s += n;
  800f9f:	8b 45 10             	mov    0x10(%ebp),%eax
  800fa2:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  800fa5:	8b 45 10             	mov    0x10(%ebp),%eax
  800fa8:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  800fab:	eb 10                	jmp    800fbd <memmove+0x45>
			*--d = *--s;
  800fad:	ff 4d f8             	decl   -0x8(%ebp)
  800fb0:	ff 4d fc             	decl   -0x4(%ebp)
  800fb3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fb6:	8a 10                	mov    (%eax),%dl
  800fb8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800fbb:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  800fbd:	8b 45 10             	mov    0x10(%ebp),%eax
  800fc0:	8d 50 ff             	lea    -0x1(%eax),%edx
  800fc3:	89 55 10             	mov    %edx,0x10(%ebp)
  800fc6:	85 c0                	test   %eax,%eax
  800fc8:	75 e3                	jne    800fad <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  800fca:	eb 23                	jmp    800fef <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  800fcc:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800fcf:	8d 50 01             	lea    0x1(%eax),%edx
  800fd2:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800fd5:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800fd8:	8d 4a 01             	lea    0x1(%edx),%ecx
  800fdb:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  800fde:	8a 12                	mov    (%edx),%dl
  800fe0:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  800fe2:	8b 45 10             	mov    0x10(%ebp),%eax
  800fe5:	8d 50 ff             	lea    -0x1(%eax),%edx
  800fe8:	89 55 10             	mov    %edx,0x10(%ebp)
  800feb:	85 c0                	test   %eax,%eax
  800fed:	75 dd                	jne    800fcc <memmove+0x54>
			*d++ = *s++;

	return dst;
  800fef:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800ff2:	c9                   	leave  
  800ff3:	c3                   	ret    

00800ff4 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  800ff4:	55                   	push   %ebp
  800ff5:	89 e5                	mov    %esp,%ebp
  800ff7:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  800ffa:	8b 45 08             	mov    0x8(%ebp),%eax
  800ffd:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  801000:	8b 45 0c             	mov    0xc(%ebp),%eax
  801003:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  801006:	eb 2a                	jmp    801032 <memcmp+0x3e>
		if (*s1 != *s2)
  801008:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80100b:	8a 10                	mov    (%eax),%dl
  80100d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801010:	8a 00                	mov    (%eax),%al
  801012:	38 c2                	cmp    %al,%dl
  801014:	74 16                	je     80102c <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  801016:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801019:	8a 00                	mov    (%eax),%al
  80101b:	0f b6 d0             	movzbl %al,%edx
  80101e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801021:	8a 00                	mov    (%eax),%al
  801023:	0f b6 c0             	movzbl %al,%eax
  801026:	29 c2                	sub    %eax,%edx
  801028:	89 d0                	mov    %edx,%eax
  80102a:	eb 18                	jmp    801044 <memcmp+0x50>
		s1++, s2++;
  80102c:	ff 45 fc             	incl   -0x4(%ebp)
  80102f:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801032:	8b 45 10             	mov    0x10(%ebp),%eax
  801035:	8d 50 ff             	lea    -0x1(%eax),%edx
  801038:	89 55 10             	mov    %edx,0x10(%ebp)
  80103b:	85 c0                	test   %eax,%eax
  80103d:	75 c9                	jne    801008 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  80103f:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801044:	c9                   	leave  
  801045:	c3                   	ret    

00801046 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  801046:	55                   	push   %ebp
  801047:	89 e5                	mov    %esp,%ebp
  801049:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  80104c:	8b 55 08             	mov    0x8(%ebp),%edx
  80104f:	8b 45 10             	mov    0x10(%ebp),%eax
  801052:	01 d0                	add    %edx,%eax
  801054:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801057:	eb 15                	jmp    80106e <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801059:	8b 45 08             	mov    0x8(%ebp),%eax
  80105c:	8a 00                	mov    (%eax),%al
  80105e:	0f b6 d0             	movzbl %al,%edx
  801061:	8b 45 0c             	mov    0xc(%ebp),%eax
  801064:	0f b6 c0             	movzbl %al,%eax
  801067:	39 c2                	cmp    %eax,%edx
  801069:	74 0d                	je     801078 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  80106b:	ff 45 08             	incl   0x8(%ebp)
  80106e:	8b 45 08             	mov    0x8(%ebp),%eax
  801071:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801074:	72 e3                	jb     801059 <memfind+0x13>
  801076:	eb 01                	jmp    801079 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801078:	90                   	nop
	return (void *) s;
  801079:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80107c:	c9                   	leave  
  80107d:	c3                   	ret    

0080107e <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  80107e:	55                   	push   %ebp
  80107f:	89 e5                	mov    %esp,%ebp
  801081:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801084:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  80108b:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801092:	eb 03                	jmp    801097 <strtol+0x19>
		s++;
  801094:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801097:	8b 45 08             	mov    0x8(%ebp),%eax
  80109a:	8a 00                	mov    (%eax),%al
  80109c:	3c 20                	cmp    $0x20,%al
  80109e:	74 f4                	je     801094 <strtol+0x16>
  8010a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8010a3:	8a 00                	mov    (%eax),%al
  8010a5:	3c 09                	cmp    $0x9,%al
  8010a7:	74 eb                	je     801094 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  8010a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8010ac:	8a 00                	mov    (%eax),%al
  8010ae:	3c 2b                	cmp    $0x2b,%al
  8010b0:	75 05                	jne    8010b7 <strtol+0x39>
		s++;
  8010b2:	ff 45 08             	incl   0x8(%ebp)
  8010b5:	eb 13                	jmp    8010ca <strtol+0x4c>
	else if (*s == '-')
  8010b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8010ba:	8a 00                	mov    (%eax),%al
  8010bc:	3c 2d                	cmp    $0x2d,%al
  8010be:	75 0a                	jne    8010ca <strtol+0x4c>
		s++, neg = 1;
  8010c0:	ff 45 08             	incl   0x8(%ebp)
  8010c3:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  8010ca:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8010ce:	74 06                	je     8010d6 <strtol+0x58>
  8010d0:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8010d4:	75 20                	jne    8010f6 <strtol+0x78>
  8010d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8010d9:	8a 00                	mov    (%eax),%al
  8010db:	3c 30                	cmp    $0x30,%al
  8010dd:	75 17                	jne    8010f6 <strtol+0x78>
  8010df:	8b 45 08             	mov    0x8(%ebp),%eax
  8010e2:	40                   	inc    %eax
  8010e3:	8a 00                	mov    (%eax),%al
  8010e5:	3c 78                	cmp    $0x78,%al
  8010e7:	75 0d                	jne    8010f6 <strtol+0x78>
		s += 2, base = 16;
  8010e9:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  8010ed:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  8010f4:	eb 28                	jmp    80111e <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  8010f6:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8010fa:	75 15                	jne    801111 <strtol+0x93>
  8010fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8010ff:	8a 00                	mov    (%eax),%al
  801101:	3c 30                	cmp    $0x30,%al
  801103:	75 0c                	jne    801111 <strtol+0x93>
		s++, base = 8;
  801105:	ff 45 08             	incl   0x8(%ebp)
  801108:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  80110f:	eb 0d                	jmp    80111e <strtol+0xa0>
	else if (base == 0)
  801111:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801115:	75 07                	jne    80111e <strtol+0xa0>
		base = 10;
  801117:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  80111e:	8b 45 08             	mov    0x8(%ebp),%eax
  801121:	8a 00                	mov    (%eax),%al
  801123:	3c 2f                	cmp    $0x2f,%al
  801125:	7e 19                	jle    801140 <strtol+0xc2>
  801127:	8b 45 08             	mov    0x8(%ebp),%eax
  80112a:	8a 00                	mov    (%eax),%al
  80112c:	3c 39                	cmp    $0x39,%al
  80112e:	7f 10                	jg     801140 <strtol+0xc2>
			dig = *s - '0';
  801130:	8b 45 08             	mov    0x8(%ebp),%eax
  801133:	8a 00                	mov    (%eax),%al
  801135:	0f be c0             	movsbl %al,%eax
  801138:	83 e8 30             	sub    $0x30,%eax
  80113b:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80113e:	eb 42                	jmp    801182 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801140:	8b 45 08             	mov    0x8(%ebp),%eax
  801143:	8a 00                	mov    (%eax),%al
  801145:	3c 60                	cmp    $0x60,%al
  801147:	7e 19                	jle    801162 <strtol+0xe4>
  801149:	8b 45 08             	mov    0x8(%ebp),%eax
  80114c:	8a 00                	mov    (%eax),%al
  80114e:	3c 7a                	cmp    $0x7a,%al
  801150:	7f 10                	jg     801162 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801152:	8b 45 08             	mov    0x8(%ebp),%eax
  801155:	8a 00                	mov    (%eax),%al
  801157:	0f be c0             	movsbl %al,%eax
  80115a:	83 e8 57             	sub    $0x57,%eax
  80115d:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801160:	eb 20                	jmp    801182 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801162:	8b 45 08             	mov    0x8(%ebp),%eax
  801165:	8a 00                	mov    (%eax),%al
  801167:	3c 40                	cmp    $0x40,%al
  801169:	7e 39                	jle    8011a4 <strtol+0x126>
  80116b:	8b 45 08             	mov    0x8(%ebp),%eax
  80116e:	8a 00                	mov    (%eax),%al
  801170:	3c 5a                	cmp    $0x5a,%al
  801172:	7f 30                	jg     8011a4 <strtol+0x126>
			dig = *s - 'A' + 10;
  801174:	8b 45 08             	mov    0x8(%ebp),%eax
  801177:	8a 00                	mov    (%eax),%al
  801179:	0f be c0             	movsbl %al,%eax
  80117c:	83 e8 37             	sub    $0x37,%eax
  80117f:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801182:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801185:	3b 45 10             	cmp    0x10(%ebp),%eax
  801188:	7d 19                	jge    8011a3 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  80118a:	ff 45 08             	incl   0x8(%ebp)
  80118d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801190:	0f af 45 10          	imul   0x10(%ebp),%eax
  801194:	89 c2                	mov    %eax,%edx
  801196:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801199:	01 d0                	add    %edx,%eax
  80119b:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  80119e:	e9 7b ff ff ff       	jmp    80111e <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  8011a3:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  8011a4:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8011a8:	74 08                	je     8011b2 <strtol+0x134>
		*endptr = (char *) s;
  8011aa:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011ad:	8b 55 08             	mov    0x8(%ebp),%edx
  8011b0:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  8011b2:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8011b6:	74 07                	je     8011bf <strtol+0x141>
  8011b8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011bb:	f7 d8                	neg    %eax
  8011bd:	eb 03                	jmp    8011c2 <strtol+0x144>
  8011bf:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8011c2:	c9                   	leave  
  8011c3:	c3                   	ret    

008011c4 <ltostr>:

void
ltostr(long value, char *str)
{
  8011c4:	55                   	push   %ebp
  8011c5:	89 e5                	mov    %esp,%ebp
  8011c7:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  8011ca:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  8011d1:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8011d8:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8011dc:	79 13                	jns    8011f1 <ltostr+0x2d>
	{
		neg = 1;
  8011de:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  8011e5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011e8:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  8011eb:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  8011ee:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  8011f1:	8b 45 08             	mov    0x8(%ebp),%eax
  8011f4:	b9 0a 00 00 00       	mov    $0xa,%ecx
  8011f9:	99                   	cltd   
  8011fa:	f7 f9                	idiv   %ecx
  8011fc:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  8011ff:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801202:	8d 50 01             	lea    0x1(%eax),%edx
  801205:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801208:	89 c2                	mov    %eax,%edx
  80120a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80120d:	01 d0                	add    %edx,%eax
  80120f:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801212:	83 c2 30             	add    $0x30,%edx
  801215:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801217:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80121a:	b8 67 66 66 66       	mov    $0x66666667,%eax
  80121f:	f7 e9                	imul   %ecx
  801221:	c1 fa 02             	sar    $0x2,%edx
  801224:	89 c8                	mov    %ecx,%eax
  801226:	c1 f8 1f             	sar    $0x1f,%eax
  801229:	29 c2                	sub    %eax,%edx
  80122b:	89 d0                	mov    %edx,%eax
  80122d:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801230:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801234:	75 bb                	jne    8011f1 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801236:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  80123d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801240:	48                   	dec    %eax
  801241:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801244:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801248:	74 3d                	je     801287 <ltostr+0xc3>
		start = 1 ;
  80124a:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801251:	eb 34                	jmp    801287 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801253:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801256:	8b 45 0c             	mov    0xc(%ebp),%eax
  801259:	01 d0                	add    %edx,%eax
  80125b:	8a 00                	mov    (%eax),%al
  80125d:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801260:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801263:	8b 45 0c             	mov    0xc(%ebp),%eax
  801266:	01 c2                	add    %eax,%edx
  801268:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  80126b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80126e:	01 c8                	add    %ecx,%eax
  801270:	8a 00                	mov    (%eax),%al
  801272:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801274:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801277:	8b 45 0c             	mov    0xc(%ebp),%eax
  80127a:	01 c2                	add    %eax,%edx
  80127c:	8a 45 eb             	mov    -0x15(%ebp),%al
  80127f:	88 02                	mov    %al,(%edx)
		start++ ;
  801281:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801284:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801287:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80128a:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80128d:	7c c4                	jl     801253 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  80128f:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801292:	8b 45 0c             	mov    0xc(%ebp),%eax
  801295:	01 d0                	add    %edx,%eax
  801297:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  80129a:	90                   	nop
  80129b:	c9                   	leave  
  80129c:	c3                   	ret    

0080129d <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  80129d:	55                   	push   %ebp
  80129e:	89 e5                	mov    %esp,%ebp
  8012a0:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  8012a3:	ff 75 08             	pushl  0x8(%ebp)
  8012a6:	e8 c4 f9 ff ff       	call   800c6f <strlen>
  8012ab:	83 c4 04             	add    $0x4,%esp
  8012ae:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  8012b1:	ff 75 0c             	pushl  0xc(%ebp)
  8012b4:	e8 b6 f9 ff ff       	call   800c6f <strlen>
  8012b9:	83 c4 04             	add    $0x4,%esp
  8012bc:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  8012bf:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8012c6:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8012cd:	eb 17                	jmp    8012e6 <strcconcat+0x49>
		final[s] = str1[s] ;
  8012cf:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8012d2:	8b 45 10             	mov    0x10(%ebp),%eax
  8012d5:	01 c2                	add    %eax,%edx
  8012d7:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8012da:	8b 45 08             	mov    0x8(%ebp),%eax
  8012dd:	01 c8                	add    %ecx,%eax
  8012df:	8a 00                	mov    (%eax),%al
  8012e1:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  8012e3:	ff 45 fc             	incl   -0x4(%ebp)
  8012e6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8012e9:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8012ec:	7c e1                	jl     8012cf <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  8012ee:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  8012f5:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8012fc:	eb 1f                	jmp    80131d <strcconcat+0x80>
		final[s++] = str2[i] ;
  8012fe:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801301:	8d 50 01             	lea    0x1(%eax),%edx
  801304:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801307:	89 c2                	mov    %eax,%edx
  801309:	8b 45 10             	mov    0x10(%ebp),%eax
  80130c:	01 c2                	add    %eax,%edx
  80130e:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801311:	8b 45 0c             	mov    0xc(%ebp),%eax
  801314:	01 c8                	add    %ecx,%eax
  801316:	8a 00                	mov    (%eax),%al
  801318:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  80131a:	ff 45 f8             	incl   -0x8(%ebp)
  80131d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801320:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801323:	7c d9                	jl     8012fe <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801325:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801328:	8b 45 10             	mov    0x10(%ebp),%eax
  80132b:	01 d0                	add    %edx,%eax
  80132d:	c6 00 00             	movb   $0x0,(%eax)
}
  801330:	90                   	nop
  801331:	c9                   	leave  
  801332:	c3                   	ret    

00801333 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801333:	55                   	push   %ebp
  801334:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801336:	8b 45 14             	mov    0x14(%ebp),%eax
  801339:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  80133f:	8b 45 14             	mov    0x14(%ebp),%eax
  801342:	8b 00                	mov    (%eax),%eax
  801344:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80134b:	8b 45 10             	mov    0x10(%ebp),%eax
  80134e:	01 d0                	add    %edx,%eax
  801350:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801356:	eb 0c                	jmp    801364 <strsplit+0x31>
			*string++ = 0;
  801358:	8b 45 08             	mov    0x8(%ebp),%eax
  80135b:	8d 50 01             	lea    0x1(%eax),%edx
  80135e:	89 55 08             	mov    %edx,0x8(%ebp)
  801361:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801364:	8b 45 08             	mov    0x8(%ebp),%eax
  801367:	8a 00                	mov    (%eax),%al
  801369:	84 c0                	test   %al,%al
  80136b:	74 18                	je     801385 <strsplit+0x52>
  80136d:	8b 45 08             	mov    0x8(%ebp),%eax
  801370:	8a 00                	mov    (%eax),%al
  801372:	0f be c0             	movsbl %al,%eax
  801375:	50                   	push   %eax
  801376:	ff 75 0c             	pushl  0xc(%ebp)
  801379:	e8 83 fa ff ff       	call   800e01 <strchr>
  80137e:	83 c4 08             	add    $0x8,%esp
  801381:	85 c0                	test   %eax,%eax
  801383:	75 d3                	jne    801358 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801385:	8b 45 08             	mov    0x8(%ebp),%eax
  801388:	8a 00                	mov    (%eax),%al
  80138a:	84 c0                	test   %al,%al
  80138c:	74 5a                	je     8013e8 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  80138e:	8b 45 14             	mov    0x14(%ebp),%eax
  801391:	8b 00                	mov    (%eax),%eax
  801393:	83 f8 0f             	cmp    $0xf,%eax
  801396:	75 07                	jne    80139f <strsplit+0x6c>
		{
			return 0;
  801398:	b8 00 00 00 00       	mov    $0x0,%eax
  80139d:	eb 66                	jmp    801405 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  80139f:	8b 45 14             	mov    0x14(%ebp),%eax
  8013a2:	8b 00                	mov    (%eax),%eax
  8013a4:	8d 48 01             	lea    0x1(%eax),%ecx
  8013a7:	8b 55 14             	mov    0x14(%ebp),%edx
  8013aa:	89 0a                	mov    %ecx,(%edx)
  8013ac:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8013b3:	8b 45 10             	mov    0x10(%ebp),%eax
  8013b6:	01 c2                	add    %eax,%edx
  8013b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8013bb:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  8013bd:	eb 03                	jmp    8013c2 <strsplit+0x8f>
			string++;
  8013bf:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  8013c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8013c5:	8a 00                	mov    (%eax),%al
  8013c7:	84 c0                	test   %al,%al
  8013c9:	74 8b                	je     801356 <strsplit+0x23>
  8013cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8013ce:	8a 00                	mov    (%eax),%al
  8013d0:	0f be c0             	movsbl %al,%eax
  8013d3:	50                   	push   %eax
  8013d4:	ff 75 0c             	pushl  0xc(%ebp)
  8013d7:	e8 25 fa ff ff       	call   800e01 <strchr>
  8013dc:	83 c4 08             	add    $0x8,%esp
  8013df:	85 c0                	test   %eax,%eax
  8013e1:	74 dc                	je     8013bf <strsplit+0x8c>
			string++;
	}
  8013e3:	e9 6e ff ff ff       	jmp    801356 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  8013e8:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  8013e9:	8b 45 14             	mov    0x14(%ebp),%eax
  8013ec:	8b 00                	mov    (%eax),%eax
  8013ee:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8013f5:	8b 45 10             	mov    0x10(%ebp),%eax
  8013f8:	01 d0                	add    %edx,%eax
  8013fa:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801400:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801405:	c9                   	leave  
  801406:	c3                   	ret    

00801407 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801407:	55                   	push   %ebp
  801408:	89 e5                	mov    %esp,%ebp
  80140a:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  80140d:	8b 45 08             	mov    0x8(%ebp),%eax
  801410:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801413:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80141a:	eb 4a                	jmp    801466 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  80141c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80141f:	8b 45 08             	mov    0x8(%ebp),%eax
  801422:	01 c2                	add    %eax,%edx
  801424:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801427:	8b 45 0c             	mov    0xc(%ebp),%eax
  80142a:	01 c8                	add    %ecx,%eax
  80142c:	8a 00                	mov    (%eax),%al
  80142e:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801430:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801433:	8b 45 0c             	mov    0xc(%ebp),%eax
  801436:	01 d0                	add    %edx,%eax
  801438:	8a 00                	mov    (%eax),%al
  80143a:	3c 40                	cmp    $0x40,%al
  80143c:	7e 25                	jle    801463 <str2lower+0x5c>
  80143e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801441:	8b 45 0c             	mov    0xc(%ebp),%eax
  801444:	01 d0                	add    %edx,%eax
  801446:	8a 00                	mov    (%eax),%al
  801448:	3c 5a                	cmp    $0x5a,%al
  80144a:	7f 17                	jg     801463 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  80144c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80144f:	8b 45 08             	mov    0x8(%ebp),%eax
  801452:	01 d0                	add    %edx,%eax
  801454:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801457:	8b 55 08             	mov    0x8(%ebp),%edx
  80145a:	01 ca                	add    %ecx,%edx
  80145c:	8a 12                	mov    (%edx),%dl
  80145e:	83 c2 20             	add    $0x20,%edx
  801461:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801463:	ff 45 fc             	incl   -0x4(%ebp)
  801466:	ff 75 0c             	pushl  0xc(%ebp)
  801469:	e8 01 f8 ff ff       	call   800c6f <strlen>
  80146e:	83 c4 04             	add    $0x4,%esp
  801471:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801474:	7f a6                	jg     80141c <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801476:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801479:	c9                   	leave  
  80147a:	c3                   	ret    

0080147b <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  80147b:	55                   	push   %ebp
  80147c:	89 e5                	mov    %esp,%ebp
  80147e:	57                   	push   %edi
  80147f:	56                   	push   %esi
  801480:	53                   	push   %ebx
  801481:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801484:	8b 45 08             	mov    0x8(%ebp),%eax
  801487:	8b 55 0c             	mov    0xc(%ebp),%edx
  80148a:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80148d:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801490:	8b 7d 18             	mov    0x18(%ebp),%edi
  801493:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801496:	cd 30                	int    $0x30
  801498:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  80149b:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80149e:	83 c4 10             	add    $0x10,%esp
  8014a1:	5b                   	pop    %ebx
  8014a2:	5e                   	pop    %esi
  8014a3:	5f                   	pop    %edi
  8014a4:	5d                   	pop    %ebp
  8014a5:	c3                   	ret    

008014a6 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  8014a6:	55                   	push   %ebp
  8014a7:	89 e5                	mov    %esp,%ebp
  8014a9:	83 ec 04             	sub    $0x4,%esp
  8014ac:	8b 45 10             	mov    0x10(%ebp),%eax
  8014af:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  8014b2:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8014b5:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8014b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8014bc:	6a 00                	push   $0x0
  8014be:	51                   	push   %ecx
  8014bf:	52                   	push   %edx
  8014c0:	ff 75 0c             	pushl  0xc(%ebp)
  8014c3:	50                   	push   %eax
  8014c4:	6a 00                	push   $0x0
  8014c6:	e8 b0 ff ff ff       	call   80147b <syscall>
  8014cb:	83 c4 18             	add    $0x18,%esp
}
  8014ce:	90                   	nop
  8014cf:	c9                   	leave  
  8014d0:	c3                   	ret    

008014d1 <sys_cgetc>:

int
sys_cgetc(void)
{
  8014d1:	55                   	push   %ebp
  8014d2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8014d4:	6a 00                	push   $0x0
  8014d6:	6a 00                	push   $0x0
  8014d8:	6a 00                	push   $0x0
  8014da:	6a 00                	push   $0x0
  8014dc:	6a 00                	push   $0x0
  8014de:	6a 02                	push   $0x2
  8014e0:	e8 96 ff ff ff       	call   80147b <syscall>
  8014e5:	83 c4 18             	add    $0x18,%esp
}
  8014e8:	c9                   	leave  
  8014e9:	c3                   	ret    

008014ea <sys_lock_cons>:

void sys_lock_cons(void)
{
  8014ea:	55                   	push   %ebp
  8014eb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  8014ed:	6a 00                	push   $0x0
  8014ef:	6a 00                	push   $0x0
  8014f1:	6a 00                	push   $0x0
  8014f3:	6a 00                	push   $0x0
  8014f5:	6a 00                	push   $0x0
  8014f7:	6a 03                	push   $0x3
  8014f9:	e8 7d ff ff ff       	call   80147b <syscall>
  8014fe:	83 c4 18             	add    $0x18,%esp
}
  801501:	90                   	nop
  801502:	c9                   	leave  
  801503:	c3                   	ret    

00801504 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801504:	55                   	push   %ebp
  801505:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801507:	6a 00                	push   $0x0
  801509:	6a 00                	push   $0x0
  80150b:	6a 00                	push   $0x0
  80150d:	6a 00                	push   $0x0
  80150f:	6a 00                	push   $0x0
  801511:	6a 04                	push   $0x4
  801513:	e8 63 ff ff ff       	call   80147b <syscall>
  801518:	83 c4 18             	add    $0x18,%esp
}
  80151b:	90                   	nop
  80151c:	c9                   	leave  
  80151d:	c3                   	ret    

0080151e <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  80151e:	55                   	push   %ebp
  80151f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801521:	8b 55 0c             	mov    0xc(%ebp),%edx
  801524:	8b 45 08             	mov    0x8(%ebp),%eax
  801527:	6a 00                	push   $0x0
  801529:	6a 00                	push   $0x0
  80152b:	6a 00                	push   $0x0
  80152d:	52                   	push   %edx
  80152e:	50                   	push   %eax
  80152f:	6a 08                	push   $0x8
  801531:	e8 45 ff ff ff       	call   80147b <syscall>
  801536:	83 c4 18             	add    $0x18,%esp
}
  801539:	c9                   	leave  
  80153a:	c3                   	ret    

0080153b <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  80153b:	55                   	push   %ebp
  80153c:	89 e5                	mov    %esp,%ebp
  80153e:	56                   	push   %esi
  80153f:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801540:	8b 75 18             	mov    0x18(%ebp),%esi
  801543:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801546:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801549:	8b 55 0c             	mov    0xc(%ebp),%edx
  80154c:	8b 45 08             	mov    0x8(%ebp),%eax
  80154f:	56                   	push   %esi
  801550:	53                   	push   %ebx
  801551:	51                   	push   %ecx
  801552:	52                   	push   %edx
  801553:	50                   	push   %eax
  801554:	6a 09                	push   $0x9
  801556:	e8 20 ff ff ff       	call   80147b <syscall>
  80155b:	83 c4 18             	add    $0x18,%esp
}
  80155e:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801561:	5b                   	pop    %ebx
  801562:	5e                   	pop    %esi
  801563:	5d                   	pop    %ebp
  801564:	c3                   	ret    

00801565 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801565:	55                   	push   %ebp
  801566:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801568:	6a 00                	push   $0x0
  80156a:	6a 00                	push   $0x0
  80156c:	6a 00                	push   $0x0
  80156e:	6a 00                	push   $0x0
  801570:	ff 75 08             	pushl  0x8(%ebp)
  801573:	6a 0a                	push   $0xa
  801575:	e8 01 ff ff ff       	call   80147b <syscall>
  80157a:	83 c4 18             	add    $0x18,%esp
}
  80157d:	c9                   	leave  
  80157e:	c3                   	ret    

0080157f <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  80157f:	55                   	push   %ebp
  801580:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801582:	6a 00                	push   $0x0
  801584:	6a 00                	push   $0x0
  801586:	6a 00                	push   $0x0
  801588:	ff 75 0c             	pushl  0xc(%ebp)
  80158b:	ff 75 08             	pushl  0x8(%ebp)
  80158e:	6a 0b                	push   $0xb
  801590:	e8 e6 fe ff ff       	call   80147b <syscall>
  801595:	83 c4 18             	add    $0x18,%esp
}
  801598:	c9                   	leave  
  801599:	c3                   	ret    

0080159a <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  80159a:	55                   	push   %ebp
  80159b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  80159d:	6a 00                	push   $0x0
  80159f:	6a 00                	push   $0x0
  8015a1:	6a 00                	push   $0x0
  8015a3:	6a 00                	push   $0x0
  8015a5:	6a 00                	push   $0x0
  8015a7:	6a 0c                	push   $0xc
  8015a9:	e8 cd fe ff ff       	call   80147b <syscall>
  8015ae:	83 c4 18             	add    $0x18,%esp
}
  8015b1:	c9                   	leave  
  8015b2:	c3                   	ret    

008015b3 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8015b3:	55                   	push   %ebp
  8015b4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8015b6:	6a 00                	push   $0x0
  8015b8:	6a 00                	push   $0x0
  8015ba:	6a 00                	push   $0x0
  8015bc:	6a 00                	push   $0x0
  8015be:	6a 00                	push   $0x0
  8015c0:	6a 0d                	push   $0xd
  8015c2:	e8 b4 fe ff ff       	call   80147b <syscall>
  8015c7:	83 c4 18             	add    $0x18,%esp
}
  8015ca:	c9                   	leave  
  8015cb:	c3                   	ret    

008015cc <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  8015cc:	55                   	push   %ebp
  8015cd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  8015cf:	6a 00                	push   $0x0
  8015d1:	6a 00                	push   $0x0
  8015d3:	6a 00                	push   $0x0
  8015d5:	6a 00                	push   $0x0
  8015d7:	6a 00                	push   $0x0
  8015d9:	6a 0e                	push   $0xe
  8015db:	e8 9b fe ff ff       	call   80147b <syscall>
  8015e0:	83 c4 18             	add    $0x18,%esp
}
  8015e3:	c9                   	leave  
  8015e4:	c3                   	ret    

008015e5 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8015e5:	55                   	push   %ebp
  8015e6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  8015e8:	6a 00                	push   $0x0
  8015ea:	6a 00                	push   $0x0
  8015ec:	6a 00                	push   $0x0
  8015ee:	6a 00                	push   $0x0
  8015f0:	6a 00                	push   $0x0
  8015f2:	6a 0f                	push   $0xf
  8015f4:	e8 82 fe ff ff       	call   80147b <syscall>
  8015f9:	83 c4 18             	add    $0x18,%esp
}
  8015fc:	c9                   	leave  
  8015fd:	c3                   	ret    

008015fe <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8015fe:	55                   	push   %ebp
  8015ff:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801601:	6a 00                	push   $0x0
  801603:	6a 00                	push   $0x0
  801605:	6a 00                	push   $0x0
  801607:	6a 00                	push   $0x0
  801609:	ff 75 08             	pushl  0x8(%ebp)
  80160c:	6a 10                	push   $0x10
  80160e:	e8 68 fe ff ff       	call   80147b <syscall>
  801613:	83 c4 18             	add    $0x18,%esp
}
  801616:	c9                   	leave  
  801617:	c3                   	ret    

00801618 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801618:	55                   	push   %ebp
  801619:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  80161b:	6a 00                	push   $0x0
  80161d:	6a 00                	push   $0x0
  80161f:	6a 00                	push   $0x0
  801621:	6a 00                	push   $0x0
  801623:	6a 00                	push   $0x0
  801625:	6a 11                	push   $0x11
  801627:	e8 4f fe ff ff       	call   80147b <syscall>
  80162c:	83 c4 18             	add    $0x18,%esp
}
  80162f:	90                   	nop
  801630:	c9                   	leave  
  801631:	c3                   	ret    

00801632 <sys_cputc>:

void
sys_cputc(const char c)
{
  801632:	55                   	push   %ebp
  801633:	89 e5                	mov    %esp,%ebp
  801635:	83 ec 04             	sub    $0x4,%esp
  801638:	8b 45 08             	mov    0x8(%ebp),%eax
  80163b:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  80163e:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801642:	6a 00                	push   $0x0
  801644:	6a 00                	push   $0x0
  801646:	6a 00                	push   $0x0
  801648:	6a 00                	push   $0x0
  80164a:	50                   	push   %eax
  80164b:	6a 01                	push   $0x1
  80164d:	e8 29 fe ff ff       	call   80147b <syscall>
  801652:	83 c4 18             	add    $0x18,%esp
}
  801655:	90                   	nop
  801656:	c9                   	leave  
  801657:	c3                   	ret    

00801658 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801658:	55                   	push   %ebp
  801659:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  80165b:	6a 00                	push   $0x0
  80165d:	6a 00                	push   $0x0
  80165f:	6a 00                	push   $0x0
  801661:	6a 00                	push   $0x0
  801663:	6a 00                	push   $0x0
  801665:	6a 14                	push   $0x14
  801667:	e8 0f fe ff ff       	call   80147b <syscall>
  80166c:	83 c4 18             	add    $0x18,%esp
}
  80166f:	90                   	nop
  801670:	c9                   	leave  
  801671:	c3                   	ret    

00801672 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801672:	55                   	push   %ebp
  801673:	89 e5                	mov    %esp,%ebp
  801675:	83 ec 04             	sub    $0x4,%esp
  801678:	8b 45 10             	mov    0x10(%ebp),%eax
  80167b:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  80167e:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801681:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801685:	8b 45 08             	mov    0x8(%ebp),%eax
  801688:	6a 00                	push   $0x0
  80168a:	51                   	push   %ecx
  80168b:	52                   	push   %edx
  80168c:	ff 75 0c             	pushl  0xc(%ebp)
  80168f:	50                   	push   %eax
  801690:	6a 15                	push   $0x15
  801692:	e8 e4 fd ff ff       	call   80147b <syscall>
  801697:	83 c4 18             	add    $0x18,%esp
}
  80169a:	c9                   	leave  
  80169b:	c3                   	ret    

0080169c <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  80169c:	55                   	push   %ebp
  80169d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  80169f:	8b 55 10             	mov    0x10(%ebp),%edx
  8016a2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016a5:	6a 00                	push   $0x0
  8016a7:	6a 00                	push   $0x0
  8016a9:	52                   	push   %edx
  8016aa:	50                   	push   %eax
  8016ab:	ff 75 08             	pushl  0x8(%ebp)
  8016ae:	6a 16                	push   $0x16
  8016b0:	e8 c6 fd ff ff       	call   80147b <syscall>
  8016b5:	83 c4 18             	add    $0x18,%esp
}
  8016b8:	c9                   	leave  
  8016b9:	c3                   	ret    

008016ba <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8016ba:	55                   	push   %ebp
  8016bb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8016bd:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8016c3:	6a 00                	push   $0x0
  8016c5:	6a 00                	push   $0x0
  8016c7:	6a 00                	push   $0x0
  8016c9:	52                   	push   %edx
  8016ca:	50                   	push   %eax
  8016cb:	6a 17                	push   $0x17
  8016cd:	e8 a9 fd ff ff       	call   80147b <syscall>
  8016d2:	83 c4 18             	add    $0x18,%esp
}
  8016d5:	c9                   	leave  
  8016d6:	c3                   	ret    

008016d7 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  8016d7:	55                   	push   %ebp
  8016d8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8016da:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8016e0:	6a 00                	push   $0x0
  8016e2:	6a 00                	push   $0x0
  8016e4:	6a 00                	push   $0x0
  8016e6:	52                   	push   %edx
  8016e7:	50                   	push   %eax
  8016e8:	6a 18                	push   $0x18
  8016ea:	e8 8c fd ff ff       	call   80147b <syscall>
  8016ef:	83 c4 18             	add    $0x18,%esp
}
  8016f2:	c9                   	leave  
  8016f3:	c3                   	ret    

008016f4 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8016f4:	55                   	push   %ebp
  8016f5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8016f7:	8b 45 08             	mov    0x8(%ebp),%eax
  8016fa:	6a 00                	push   $0x0
  8016fc:	ff 75 14             	pushl  0x14(%ebp)
  8016ff:	ff 75 10             	pushl  0x10(%ebp)
  801702:	ff 75 0c             	pushl  0xc(%ebp)
  801705:	50                   	push   %eax
  801706:	6a 19                	push   $0x19
  801708:	e8 6e fd ff ff       	call   80147b <syscall>
  80170d:	83 c4 18             	add    $0x18,%esp
}
  801710:	c9                   	leave  
  801711:	c3                   	ret    

00801712 <sys_run_env>:

void sys_run_env(int32 envId)
{
  801712:	55                   	push   %ebp
  801713:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801715:	8b 45 08             	mov    0x8(%ebp),%eax
  801718:	6a 00                	push   $0x0
  80171a:	6a 00                	push   $0x0
  80171c:	6a 00                	push   $0x0
  80171e:	6a 00                	push   $0x0
  801720:	50                   	push   %eax
  801721:	6a 1a                	push   $0x1a
  801723:	e8 53 fd ff ff       	call   80147b <syscall>
  801728:	83 c4 18             	add    $0x18,%esp
}
  80172b:	90                   	nop
  80172c:	c9                   	leave  
  80172d:	c3                   	ret    

0080172e <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  80172e:	55                   	push   %ebp
  80172f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801731:	8b 45 08             	mov    0x8(%ebp),%eax
  801734:	6a 00                	push   $0x0
  801736:	6a 00                	push   $0x0
  801738:	6a 00                	push   $0x0
  80173a:	6a 00                	push   $0x0
  80173c:	50                   	push   %eax
  80173d:	6a 1b                	push   $0x1b
  80173f:	e8 37 fd ff ff       	call   80147b <syscall>
  801744:	83 c4 18             	add    $0x18,%esp
}
  801747:	c9                   	leave  
  801748:	c3                   	ret    

00801749 <sys_getenvid>:

int32 sys_getenvid(void)
{
  801749:	55                   	push   %ebp
  80174a:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  80174c:	6a 00                	push   $0x0
  80174e:	6a 00                	push   $0x0
  801750:	6a 00                	push   $0x0
  801752:	6a 00                	push   $0x0
  801754:	6a 00                	push   $0x0
  801756:	6a 05                	push   $0x5
  801758:	e8 1e fd ff ff       	call   80147b <syscall>
  80175d:	83 c4 18             	add    $0x18,%esp
}
  801760:	c9                   	leave  
  801761:	c3                   	ret    

00801762 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801762:	55                   	push   %ebp
  801763:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801765:	6a 00                	push   $0x0
  801767:	6a 00                	push   $0x0
  801769:	6a 00                	push   $0x0
  80176b:	6a 00                	push   $0x0
  80176d:	6a 00                	push   $0x0
  80176f:	6a 06                	push   $0x6
  801771:	e8 05 fd ff ff       	call   80147b <syscall>
  801776:	83 c4 18             	add    $0x18,%esp
}
  801779:	c9                   	leave  
  80177a:	c3                   	ret    

0080177b <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  80177b:	55                   	push   %ebp
  80177c:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  80177e:	6a 00                	push   $0x0
  801780:	6a 00                	push   $0x0
  801782:	6a 00                	push   $0x0
  801784:	6a 00                	push   $0x0
  801786:	6a 00                	push   $0x0
  801788:	6a 07                	push   $0x7
  80178a:	e8 ec fc ff ff       	call   80147b <syscall>
  80178f:	83 c4 18             	add    $0x18,%esp
}
  801792:	c9                   	leave  
  801793:	c3                   	ret    

00801794 <sys_exit_env>:


void sys_exit_env(void)
{
  801794:	55                   	push   %ebp
  801795:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801797:	6a 00                	push   $0x0
  801799:	6a 00                	push   $0x0
  80179b:	6a 00                	push   $0x0
  80179d:	6a 00                	push   $0x0
  80179f:	6a 00                	push   $0x0
  8017a1:	6a 1c                	push   $0x1c
  8017a3:	e8 d3 fc ff ff       	call   80147b <syscall>
  8017a8:	83 c4 18             	add    $0x18,%esp
}
  8017ab:	90                   	nop
  8017ac:	c9                   	leave  
  8017ad:	c3                   	ret    

008017ae <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8017ae:	55                   	push   %ebp
  8017af:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8017b1:	6a 00                	push   $0x0
  8017b3:	6a 00                	push   $0x0
  8017b5:	ff 75 10             	pushl  0x10(%ebp)
  8017b8:	ff 75 0c             	pushl  0xc(%ebp)
  8017bb:	ff 75 08             	pushl  0x8(%ebp)
  8017be:	6a 13                	push   $0x13
  8017c0:	e8 b6 fc ff ff       	call   80147b <syscall>
  8017c5:	83 c4 18             	add    $0x18,%esp
	return ;
  8017c8:	90                   	nop
}
  8017c9:	c9                   	leave  
  8017ca:	c3                   	ret    

008017cb <sys_rcr2>:
uint32 sys_rcr2()
{
  8017cb:	55                   	push   %ebp
  8017cc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8017ce:	6a 00                	push   $0x0
  8017d0:	6a 00                	push   $0x0
  8017d2:	6a 00                	push   $0x0
  8017d4:	6a 00                	push   $0x0
  8017d6:	6a 00                	push   $0x0
  8017d8:	6a 1e                	push   $0x1e
  8017da:	e8 9c fc ff ff       	call   80147b <syscall>
  8017df:	83 c4 18             	add    $0x18,%esp
}
  8017e2:	c9                   	leave  
  8017e3:	c3                   	ret    

008017e4 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8017e4:	55                   	push   %ebp
  8017e5:	89 e5                	mov    %esp,%ebp
  8017e7:	83 ec 04             	sub    $0x4,%esp
  8017ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8017ed:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8017f0:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8017f4:	6a 00                	push   $0x0
  8017f6:	6a 00                	push   $0x0
  8017f8:	6a 00                	push   $0x0
  8017fa:	6a 00                	push   $0x0
  8017fc:	50                   	push   %eax
  8017fd:	6a 1f                	push   $0x1f
  8017ff:	e8 77 fc ff ff       	call   80147b <syscall>
  801804:	83 c4 18             	add    $0x18,%esp
	return ;
  801807:	90                   	nop
}
  801808:	c9                   	leave  
  801809:	c3                   	ret    

0080180a <rsttst>:
void rsttst()
{
  80180a:	55                   	push   %ebp
  80180b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  80180d:	6a 00                	push   $0x0
  80180f:	6a 00                	push   $0x0
  801811:	6a 00                	push   $0x0
  801813:	6a 00                	push   $0x0
  801815:	6a 00                	push   $0x0
  801817:	6a 21                	push   $0x21
  801819:	e8 5d fc ff ff       	call   80147b <syscall>
  80181e:	83 c4 18             	add    $0x18,%esp
	return ;
  801821:	90                   	nop
}
  801822:	c9                   	leave  
  801823:	c3                   	ret    

00801824 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801824:	55                   	push   %ebp
  801825:	89 e5                	mov    %esp,%ebp
  801827:	83 ec 04             	sub    $0x4,%esp
  80182a:	8b 45 14             	mov    0x14(%ebp),%eax
  80182d:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801830:	8b 55 18             	mov    0x18(%ebp),%edx
  801833:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801837:	52                   	push   %edx
  801838:	50                   	push   %eax
  801839:	ff 75 10             	pushl  0x10(%ebp)
  80183c:	ff 75 0c             	pushl  0xc(%ebp)
  80183f:	ff 75 08             	pushl  0x8(%ebp)
  801842:	6a 20                	push   $0x20
  801844:	e8 32 fc ff ff       	call   80147b <syscall>
  801849:	83 c4 18             	add    $0x18,%esp
	return ;
  80184c:	90                   	nop
}
  80184d:	c9                   	leave  
  80184e:	c3                   	ret    

0080184f <chktst>:
void chktst(uint32 n)
{
  80184f:	55                   	push   %ebp
  801850:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801852:	6a 00                	push   $0x0
  801854:	6a 00                	push   $0x0
  801856:	6a 00                	push   $0x0
  801858:	6a 00                	push   $0x0
  80185a:	ff 75 08             	pushl  0x8(%ebp)
  80185d:	6a 22                	push   $0x22
  80185f:	e8 17 fc ff ff       	call   80147b <syscall>
  801864:	83 c4 18             	add    $0x18,%esp
	return ;
  801867:	90                   	nop
}
  801868:	c9                   	leave  
  801869:	c3                   	ret    

0080186a <inctst>:

void inctst()
{
  80186a:	55                   	push   %ebp
  80186b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  80186d:	6a 00                	push   $0x0
  80186f:	6a 00                	push   $0x0
  801871:	6a 00                	push   $0x0
  801873:	6a 00                	push   $0x0
  801875:	6a 00                	push   $0x0
  801877:	6a 23                	push   $0x23
  801879:	e8 fd fb ff ff       	call   80147b <syscall>
  80187e:	83 c4 18             	add    $0x18,%esp
	return ;
  801881:	90                   	nop
}
  801882:	c9                   	leave  
  801883:	c3                   	ret    

00801884 <gettst>:
uint32 gettst()
{
  801884:	55                   	push   %ebp
  801885:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801887:	6a 00                	push   $0x0
  801889:	6a 00                	push   $0x0
  80188b:	6a 00                	push   $0x0
  80188d:	6a 00                	push   $0x0
  80188f:	6a 00                	push   $0x0
  801891:	6a 24                	push   $0x24
  801893:	e8 e3 fb ff ff       	call   80147b <syscall>
  801898:	83 c4 18             	add    $0x18,%esp
}
  80189b:	c9                   	leave  
  80189c:	c3                   	ret    

0080189d <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  80189d:	55                   	push   %ebp
  80189e:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  8018a0:	6a 00                	push   $0x0
  8018a2:	6a 00                	push   $0x0
  8018a4:	6a 00                	push   $0x0
  8018a6:	6a 00                	push   $0x0
  8018a8:	6a 00                	push   $0x0
  8018aa:	6a 25                	push   $0x25
  8018ac:	e8 ca fb ff ff       	call   80147b <syscall>
  8018b1:	83 c4 18             	add    $0x18,%esp
  8018b4:	a3 b8 30 98 00       	mov    %eax,0x9830b8
	return uheapPlaceStrategy ;
  8018b9:	a1 b8 30 98 00       	mov    0x9830b8,%eax
}
  8018be:	c9                   	leave  
  8018bf:	c3                   	ret    

008018c0 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  8018c0:	55                   	push   %ebp
  8018c1:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8018c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8018c6:	a3 b8 30 98 00       	mov    %eax,0x9830b8
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8018cb:	6a 00                	push   $0x0
  8018cd:	6a 00                	push   $0x0
  8018cf:	6a 00                	push   $0x0
  8018d1:	6a 00                	push   $0x0
  8018d3:	ff 75 08             	pushl  0x8(%ebp)
  8018d6:	6a 26                	push   $0x26
  8018d8:	e8 9e fb ff ff       	call   80147b <syscall>
  8018dd:	83 c4 18             	add    $0x18,%esp
	return ;
  8018e0:	90                   	nop
}
  8018e1:	c9                   	leave  
  8018e2:	c3                   	ret    

008018e3 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8018e3:	55                   	push   %ebp
  8018e4:	89 e5                	mov    %esp,%ebp
  8018e6:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8018e7:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8018ea:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8018ed:	8b 55 0c             	mov    0xc(%ebp),%edx
  8018f0:	8b 45 08             	mov    0x8(%ebp),%eax
  8018f3:	6a 00                	push   $0x0
  8018f5:	53                   	push   %ebx
  8018f6:	51                   	push   %ecx
  8018f7:	52                   	push   %edx
  8018f8:	50                   	push   %eax
  8018f9:	6a 27                	push   $0x27
  8018fb:	e8 7b fb ff ff       	call   80147b <syscall>
  801900:	83 c4 18             	add    $0x18,%esp
}
  801903:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801906:	c9                   	leave  
  801907:	c3                   	ret    

00801908 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801908:	55                   	push   %ebp
  801909:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  80190b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80190e:	8b 45 08             	mov    0x8(%ebp),%eax
  801911:	6a 00                	push   $0x0
  801913:	6a 00                	push   $0x0
  801915:	6a 00                	push   $0x0
  801917:	52                   	push   %edx
  801918:	50                   	push   %eax
  801919:	6a 28                	push   $0x28
  80191b:	e8 5b fb ff ff       	call   80147b <syscall>
  801920:	83 c4 18             	add    $0x18,%esp
}
  801923:	c9                   	leave  
  801924:	c3                   	ret    

00801925 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801925:	55                   	push   %ebp
  801926:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801928:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80192b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80192e:	8b 45 08             	mov    0x8(%ebp),%eax
  801931:	6a 00                	push   $0x0
  801933:	51                   	push   %ecx
  801934:	ff 75 10             	pushl  0x10(%ebp)
  801937:	52                   	push   %edx
  801938:	50                   	push   %eax
  801939:	6a 29                	push   $0x29
  80193b:	e8 3b fb ff ff       	call   80147b <syscall>
  801940:	83 c4 18             	add    $0x18,%esp
}
  801943:	c9                   	leave  
  801944:	c3                   	ret    

00801945 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801945:	55                   	push   %ebp
  801946:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801948:	6a 00                	push   $0x0
  80194a:	6a 00                	push   $0x0
  80194c:	ff 75 10             	pushl  0x10(%ebp)
  80194f:	ff 75 0c             	pushl  0xc(%ebp)
  801952:	ff 75 08             	pushl  0x8(%ebp)
  801955:	6a 12                	push   $0x12
  801957:	e8 1f fb ff ff       	call   80147b <syscall>
  80195c:	83 c4 18             	add    $0x18,%esp
	return ;
  80195f:	90                   	nop
}
  801960:	c9                   	leave  
  801961:	c3                   	ret    

00801962 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801962:	55                   	push   %ebp
  801963:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801965:	8b 55 0c             	mov    0xc(%ebp),%edx
  801968:	8b 45 08             	mov    0x8(%ebp),%eax
  80196b:	6a 00                	push   $0x0
  80196d:	6a 00                	push   $0x0
  80196f:	6a 00                	push   $0x0
  801971:	52                   	push   %edx
  801972:	50                   	push   %eax
  801973:	6a 2a                	push   $0x2a
  801975:	e8 01 fb ff ff       	call   80147b <syscall>
  80197a:	83 c4 18             	add    $0x18,%esp
	return;
  80197d:	90                   	nop
}
  80197e:	c9                   	leave  
  80197f:	c3                   	ret    

00801980 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801980:	55                   	push   %ebp
  801981:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801983:	6a 00                	push   $0x0
  801985:	6a 00                	push   $0x0
  801987:	6a 00                	push   $0x0
  801989:	6a 00                	push   $0x0
  80198b:	6a 00                	push   $0x0
  80198d:	6a 2b                	push   $0x2b
  80198f:	e8 e7 fa ff ff       	call   80147b <syscall>
  801994:	83 c4 18             	add    $0x18,%esp
}
  801997:	c9                   	leave  
  801998:	c3                   	ret    

00801999 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801999:	55                   	push   %ebp
  80199a:	89 e5                	mov    %esp,%ebp
  80199c:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  80199f:	83 ec 04             	sub    $0x4,%esp
  8019a2:	68 e8 23 80 00       	push   $0x8023e8
  8019a7:	68 0a 01 00 00       	push   $0x10a
  8019ac:	68 f8 23 80 00       	push   $0x8023f8
  8019b1:	e8 12 e9 ff ff       	call   8002c8 <_panic>

008019b6 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  8019b6:	55                   	push   %ebp
  8019b7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  8019b9:	6a 00                	push   $0x0
  8019bb:	6a 00                	push   $0x0
  8019bd:	6a 00                	push   $0x0
  8019bf:	ff 75 0c             	pushl  0xc(%ebp)
  8019c2:	ff 75 08             	pushl  0x8(%ebp)
  8019c5:	6a 33                	push   $0x33
  8019c7:	e8 af fa ff ff       	call   80147b <syscall>
  8019cc:	83 c4 18             	add    $0x18,%esp
	return;
  8019cf:	90                   	nop
}
  8019d0:	c9                   	leave  
  8019d1:	c3                   	ret    

008019d2 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  8019d2:	55                   	push   %ebp
  8019d3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  8019d5:	6a 00                	push   $0x0
  8019d7:	6a 00                	push   $0x0
  8019d9:	6a 00                	push   $0x0
  8019db:	ff 75 0c             	pushl  0xc(%ebp)
  8019de:	ff 75 08             	pushl  0x8(%ebp)
  8019e1:	6a 34                	push   $0x34
  8019e3:	e8 93 fa ff ff       	call   80147b <syscall>
  8019e8:	83 c4 18             	add    $0x18,%esp
	return ;
  8019eb:	90                   	nop
}
  8019ec:	c9                   	leave  
  8019ed:	c3                   	ret    
  8019ee:	66 90                	xchg   %ax,%ax

008019f0 <__udivdi3>:
  8019f0:	55                   	push   %ebp
  8019f1:	57                   	push   %edi
  8019f2:	56                   	push   %esi
  8019f3:	53                   	push   %ebx
  8019f4:	83 ec 1c             	sub    $0x1c,%esp
  8019f7:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  8019fb:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  8019ff:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801a03:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801a07:	89 ca                	mov    %ecx,%edx
  801a09:	89 f8                	mov    %edi,%eax
  801a0b:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801a0f:	85 f6                	test   %esi,%esi
  801a11:	75 2d                	jne    801a40 <__udivdi3+0x50>
  801a13:	39 cf                	cmp    %ecx,%edi
  801a15:	77 65                	ja     801a7c <__udivdi3+0x8c>
  801a17:	89 fd                	mov    %edi,%ebp
  801a19:	85 ff                	test   %edi,%edi
  801a1b:	75 0b                	jne    801a28 <__udivdi3+0x38>
  801a1d:	b8 01 00 00 00       	mov    $0x1,%eax
  801a22:	31 d2                	xor    %edx,%edx
  801a24:	f7 f7                	div    %edi
  801a26:	89 c5                	mov    %eax,%ebp
  801a28:	31 d2                	xor    %edx,%edx
  801a2a:	89 c8                	mov    %ecx,%eax
  801a2c:	f7 f5                	div    %ebp
  801a2e:	89 c1                	mov    %eax,%ecx
  801a30:	89 d8                	mov    %ebx,%eax
  801a32:	f7 f5                	div    %ebp
  801a34:	89 cf                	mov    %ecx,%edi
  801a36:	89 fa                	mov    %edi,%edx
  801a38:	83 c4 1c             	add    $0x1c,%esp
  801a3b:	5b                   	pop    %ebx
  801a3c:	5e                   	pop    %esi
  801a3d:	5f                   	pop    %edi
  801a3e:	5d                   	pop    %ebp
  801a3f:	c3                   	ret    
  801a40:	39 ce                	cmp    %ecx,%esi
  801a42:	77 28                	ja     801a6c <__udivdi3+0x7c>
  801a44:	0f bd fe             	bsr    %esi,%edi
  801a47:	83 f7 1f             	xor    $0x1f,%edi
  801a4a:	75 40                	jne    801a8c <__udivdi3+0x9c>
  801a4c:	39 ce                	cmp    %ecx,%esi
  801a4e:	72 0a                	jb     801a5a <__udivdi3+0x6a>
  801a50:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801a54:	0f 87 9e 00 00 00    	ja     801af8 <__udivdi3+0x108>
  801a5a:	b8 01 00 00 00       	mov    $0x1,%eax
  801a5f:	89 fa                	mov    %edi,%edx
  801a61:	83 c4 1c             	add    $0x1c,%esp
  801a64:	5b                   	pop    %ebx
  801a65:	5e                   	pop    %esi
  801a66:	5f                   	pop    %edi
  801a67:	5d                   	pop    %ebp
  801a68:	c3                   	ret    
  801a69:	8d 76 00             	lea    0x0(%esi),%esi
  801a6c:	31 ff                	xor    %edi,%edi
  801a6e:	31 c0                	xor    %eax,%eax
  801a70:	89 fa                	mov    %edi,%edx
  801a72:	83 c4 1c             	add    $0x1c,%esp
  801a75:	5b                   	pop    %ebx
  801a76:	5e                   	pop    %esi
  801a77:	5f                   	pop    %edi
  801a78:	5d                   	pop    %ebp
  801a79:	c3                   	ret    
  801a7a:	66 90                	xchg   %ax,%ax
  801a7c:	89 d8                	mov    %ebx,%eax
  801a7e:	f7 f7                	div    %edi
  801a80:	31 ff                	xor    %edi,%edi
  801a82:	89 fa                	mov    %edi,%edx
  801a84:	83 c4 1c             	add    $0x1c,%esp
  801a87:	5b                   	pop    %ebx
  801a88:	5e                   	pop    %esi
  801a89:	5f                   	pop    %edi
  801a8a:	5d                   	pop    %ebp
  801a8b:	c3                   	ret    
  801a8c:	bd 20 00 00 00       	mov    $0x20,%ebp
  801a91:	89 eb                	mov    %ebp,%ebx
  801a93:	29 fb                	sub    %edi,%ebx
  801a95:	89 f9                	mov    %edi,%ecx
  801a97:	d3 e6                	shl    %cl,%esi
  801a99:	89 c5                	mov    %eax,%ebp
  801a9b:	88 d9                	mov    %bl,%cl
  801a9d:	d3 ed                	shr    %cl,%ebp
  801a9f:	89 e9                	mov    %ebp,%ecx
  801aa1:	09 f1                	or     %esi,%ecx
  801aa3:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801aa7:	89 f9                	mov    %edi,%ecx
  801aa9:	d3 e0                	shl    %cl,%eax
  801aab:	89 c5                	mov    %eax,%ebp
  801aad:	89 d6                	mov    %edx,%esi
  801aaf:	88 d9                	mov    %bl,%cl
  801ab1:	d3 ee                	shr    %cl,%esi
  801ab3:	89 f9                	mov    %edi,%ecx
  801ab5:	d3 e2                	shl    %cl,%edx
  801ab7:	8b 44 24 08          	mov    0x8(%esp),%eax
  801abb:	88 d9                	mov    %bl,%cl
  801abd:	d3 e8                	shr    %cl,%eax
  801abf:	09 c2                	or     %eax,%edx
  801ac1:	89 d0                	mov    %edx,%eax
  801ac3:	89 f2                	mov    %esi,%edx
  801ac5:	f7 74 24 0c          	divl   0xc(%esp)
  801ac9:	89 d6                	mov    %edx,%esi
  801acb:	89 c3                	mov    %eax,%ebx
  801acd:	f7 e5                	mul    %ebp
  801acf:	39 d6                	cmp    %edx,%esi
  801ad1:	72 19                	jb     801aec <__udivdi3+0xfc>
  801ad3:	74 0b                	je     801ae0 <__udivdi3+0xf0>
  801ad5:	89 d8                	mov    %ebx,%eax
  801ad7:	31 ff                	xor    %edi,%edi
  801ad9:	e9 58 ff ff ff       	jmp    801a36 <__udivdi3+0x46>
  801ade:	66 90                	xchg   %ax,%ax
  801ae0:	8b 54 24 08          	mov    0x8(%esp),%edx
  801ae4:	89 f9                	mov    %edi,%ecx
  801ae6:	d3 e2                	shl    %cl,%edx
  801ae8:	39 c2                	cmp    %eax,%edx
  801aea:	73 e9                	jae    801ad5 <__udivdi3+0xe5>
  801aec:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801aef:	31 ff                	xor    %edi,%edi
  801af1:	e9 40 ff ff ff       	jmp    801a36 <__udivdi3+0x46>
  801af6:	66 90                	xchg   %ax,%ax
  801af8:	31 c0                	xor    %eax,%eax
  801afa:	e9 37 ff ff ff       	jmp    801a36 <__udivdi3+0x46>
  801aff:	90                   	nop

00801b00 <__umoddi3>:
  801b00:	55                   	push   %ebp
  801b01:	57                   	push   %edi
  801b02:	56                   	push   %esi
  801b03:	53                   	push   %ebx
  801b04:	83 ec 1c             	sub    $0x1c,%esp
  801b07:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801b0b:	8b 74 24 34          	mov    0x34(%esp),%esi
  801b0f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801b13:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801b17:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801b1b:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801b1f:	89 f3                	mov    %esi,%ebx
  801b21:	89 fa                	mov    %edi,%edx
  801b23:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801b27:	89 34 24             	mov    %esi,(%esp)
  801b2a:	85 c0                	test   %eax,%eax
  801b2c:	75 1a                	jne    801b48 <__umoddi3+0x48>
  801b2e:	39 f7                	cmp    %esi,%edi
  801b30:	0f 86 a2 00 00 00    	jbe    801bd8 <__umoddi3+0xd8>
  801b36:	89 c8                	mov    %ecx,%eax
  801b38:	89 f2                	mov    %esi,%edx
  801b3a:	f7 f7                	div    %edi
  801b3c:	89 d0                	mov    %edx,%eax
  801b3e:	31 d2                	xor    %edx,%edx
  801b40:	83 c4 1c             	add    $0x1c,%esp
  801b43:	5b                   	pop    %ebx
  801b44:	5e                   	pop    %esi
  801b45:	5f                   	pop    %edi
  801b46:	5d                   	pop    %ebp
  801b47:	c3                   	ret    
  801b48:	39 f0                	cmp    %esi,%eax
  801b4a:	0f 87 ac 00 00 00    	ja     801bfc <__umoddi3+0xfc>
  801b50:	0f bd e8             	bsr    %eax,%ebp
  801b53:	83 f5 1f             	xor    $0x1f,%ebp
  801b56:	0f 84 ac 00 00 00    	je     801c08 <__umoddi3+0x108>
  801b5c:	bf 20 00 00 00       	mov    $0x20,%edi
  801b61:	29 ef                	sub    %ebp,%edi
  801b63:	89 fe                	mov    %edi,%esi
  801b65:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801b69:	89 e9                	mov    %ebp,%ecx
  801b6b:	d3 e0                	shl    %cl,%eax
  801b6d:	89 d7                	mov    %edx,%edi
  801b6f:	89 f1                	mov    %esi,%ecx
  801b71:	d3 ef                	shr    %cl,%edi
  801b73:	09 c7                	or     %eax,%edi
  801b75:	89 e9                	mov    %ebp,%ecx
  801b77:	d3 e2                	shl    %cl,%edx
  801b79:	89 14 24             	mov    %edx,(%esp)
  801b7c:	89 d8                	mov    %ebx,%eax
  801b7e:	d3 e0                	shl    %cl,%eax
  801b80:	89 c2                	mov    %eax,%edx
  801b82:	8b 44 24 08          	mov    0x8(%esp),%eax
  801b86:	d3 e0                	shl    %cl,%eax
  801b88:	89 44 24 04          	mov    %eax,0x4(%esp)
  801b8c:	8b 44 24 08          	mov    0x8(%esp),%eax
  801b90:	89 f1                	mov    %esi,%ecx
  801b92:	d3 e8                	shr    %cl,%eax
  801b94:	09 d0                	or     %edx,%eax
  801b96:	d3 eb                	shr    %cl,%ebx
  801b98:	89 da                	mov    %ebx,%edx
  801b9a:	f7 f7                	div    %edi
  801b9c:	89 d3                	mov    %edx,%ebx
  801b9e:	f7 24 24             	mull   (%esp)
  801ba1:	89 c6                	mov    %eax,%esi
  801ba3:	89 d1                	mov    %edx,%ecx
  801ba5:	39 d3                	cmp    %edx,%ebx
  801ba7:	0f 82 87 00 00 00    	jb     801c34 <__umoddi3+0x134>
  801bad:	0f 84 91 00 00 00    	je     801c44 <__umoddi3+0x144>
  801bb3:	8b 54 24 04          	mov    0x4(%esp),%edx
  801bb7:	29 f2                	sub    %esi,%edx
  801bb9:	19 cb                	sbb    %ecx,%ebx
  801bbb:	89 d8                	mov    %ebx,%eax
  801bbd:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801bc1:	d3 e0                	shl    %cl,%eax
  801bc3:	89 e9                	mov    %ebp,%ecx
  801bc5:	d3 ea                	shr    %cl,%edx
  801bc7:	09 d0                	or     %edx,%eax
  801bc9:	89 e9                	mov    %ebp,%ecx
  801bcb:	d3 eb                	shr    %cl,%ebx
  801bcd:	89 da                	mov    %ebx,%edx
  801bcf:	83 c4 1c             	add    $0x1c,%esp
  801bd2:	5b                   	pop    %ebx
  801bd3:	5e                   	pop    %esi
  801bd4:	5f                   	pop    %edi
  801bd5:	5d                   	pop    %ebp
  801bd6:	c3                   	ret    
  801bd7:	90                   	nop
  801bd8:	89 fd                	mov    %edi,%ebp
  801bda:	85 ff                	test   %edi,%edi
  801bdc:	75 0b                	jne    801be9 <__umoddi3+0xe9>
  801bde:	b8 01 00 00 00       	mov    $0x1,%eax
  801be3:	31 d2                	xor    %edx,%edx
  801be5:	f7 f7                	div    %edi
  801be7:	89 c5                	mov    %eax,%ebp
  801be9:	89 f0                	mov    %esi,%eax
  801beb:	31 d2                	xor    %edx,%edx
  801bed:	f7 f5                	div    %ebp
  801bef:	89 c8                	mov    %ecx,%eax
  801bf1:	f7 f5                	div    %ebp
  801bf3:	89 d0                	mov    %edx,%eax
  801bf5:	e9 44 ff ff ff       	jmp    801b3e <__umoddi3+0x3e>
  801bfa:	66 90                	xchg   %ax,%ax
  801bfc:	89 c8                	mov    %ecx,%eax
  801bfe:	89 f2                	mov    %esi,%edx
  801c00:	83 c4 1c             	add    $0x1c,%esp
  801c03:	5b                   	pop    %ebx
  801c04:	5e                   	pop    %esi
  801c05:	5f                   	pop    %edi
  801c06:	5d                   	pop    %ebp
  801c07:	c3                   	ret    
  801c08:	3b 04 24             	cmp    (%esp),%eax
  801c0b:	72 06                	jb     801c13 <__umoddi3+0x113>
  801c0d:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801c11:	77 0f                	ja     801c22 <__umoddi3+0x122>
  801c13:	89 f2                	mov    %esi,%edx
  801c15:	29 f9                	sub    %edi,%ecx
  801c17:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801c1b:	89 14 24             	mov    %edx,(%esp)
  801c1e:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801c22:	8b 44 24 04          	mov    0x4(%esp),%eax
  801c26:	8b 14 24             	mov    (%esp),%edx
  801c29:	83 c4 1c             	add    $0x1c,%esp
  801c2c:	5b                   	pop    %ebx
  801c2d:	5e                   	pop    %esi
  801c2e:	5f                   	pop    %edi
  801c2f:	5d                   	pop    %ebp
  801c30:	c3                   	ret    
  801c31:	8d 76 00             	lea    0x0(%esi),%esi
  801c34:	2b 04 24             	sub    (%esp),%eax
  801c37:	19 fa                	sbb    %edi,%edx
  801c39:	89 d1                	mov    %edx,%ecx
  801c3b:	89 c6                	mov    %eax,%esi
  801c3d:	e9 71 ff ff ff       	jmp    801bb3 <__umoddi3+0xb3>
  801c42:	66 90                	xchg   %ax,%ax
  801c44:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801c48:	72 ea                	jb     801c34 <__umoddi3+0x134>
  801c4a:	89 d9                	mov    %ebx,%ecx
  801c4c:	e9 62 ff ff ff       	jmp    801bb3 <__umoddi3+0xb3>
