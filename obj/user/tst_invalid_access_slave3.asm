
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
  80004e:	e8 33 18 00 00       	call   801886 <inctst>
	panic("tst invalid access failed: Attempt to access a non-reserved (unmarked) user heap page.\nThe env must be killed and shouldn't return here.");
  800053:	83 ec 04             	sub    $0x4,%esp
  800056:	68 80 1c 80 00       	push   $0x801c80
  80005b:	6a 0e                	push   $0xe
  80005d:	68 0c 1d 80 00       	push   $0x801d0c
  800062:	e8 7d 02 00 00       	call   8002e4 <_panic>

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
  800073:	e8 06 17 00 00       	call   80177e <sys_getenvindex>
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
  8000d8:	0f 84 d4 01 00 00    	je     8002b2 <libmain+0x24b>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8000de:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8000e4:	bb ab 1e 80 00       	mov    $0x801eab,%ebx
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
  80011c:	e8 5d 18 00 00       	call   80197e <sys_utilities>
  800121:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800124:	e8 dd 13 00 00       	call   801506 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800129:	83 ec 0c             	sub    $0xc,%esp
  80012c:	68 48 1d 80 00       	push   $0x801d48
  800131:	e8 7c 04 00 00       	call   8005b2 <cprintf>
  800136:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800139:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80013c:	85 c0                	test   %eax,%eax
  80013e:	74 58                	je     800198 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800140:	e8 57 18 00 00       	call   80199c <sys_get_optimal_num_faults>
  800145:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800148:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80014e:	bb 0f 1f 80 00       	mov    $0x801f0f,%ebx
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
  80017b:	e8 fe 17 00 00       	call   80197e <sys_utilities>
  800180:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800183:	83 ec 08             	sub    $0x8,%esp
  800186:	ff 75 dc             	pushl  -0x24(%ebp)
  800189:	68 70 1d 80 00       	push   $0x801d70
  80018e:	e8 1f 04 00 00       	call   8005b2 <cprintf>
  800193:	83 c4 10             	add    $0x10,%esp
  800196:	eb 59                	jmp    8001f1 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800198:	a1 20 30 80 00       	mov    0x803020,%eax
  80019d:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  8001a3:	a1 20 30 80 00       	mov    0x803020,%eax
  8001a8:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8001ae:	83 ec 04             	sub    $0x4,%esp
  8001b1:	52                   	push   %edx
  8001b2:	50                   	push   %eax
  8001b3:	68 94 1d 80 00       	push   $0x801d94
  8001b8:	e8 f5 03 00 00       	call   8005b2 <cprintf>
  8001bd:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8001c0:	a1 20 30 80 00       	mov    0x803020,%eax
  8001c5:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  8001cb:	a1 20 30 80 00       	mov    0x803020,%eax
  8001d0:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  8001d6:	a1 20 30 80 00       	mov    0x803020,%eax
  8001db:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  8001e1:	51                   	push   %ecx
  8001e2:	52                   	push   %edx
  8001e3:	50                   	push   %eax
  8001e4:	68 c0 1d 80 00       	push   $0x801dc0
  8001e9:	e8 c4 03 00 00       	call   8005b2 <cprintf>
  8001ee:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  8001f1:	a1 20 30 80 00       	mov    0x803020,%eax
  8001f6:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  8001fc:	83 ec 08             	sub    $0x8,%esp
  8001ff:	50                   	push   %eax
  800200:	68 1d 1e 80 00       	push   $0x801e1d
  800205:	e8 a8 03 00 00       	call   8005b2 <cprintf>
  80020a:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  80020d:	83 ec 0c             	sub    $0xc,%esp
  800210:	68 36 1e 80 00       	push   $0x801e36
  800215:	e8 98 03 00 00       	call   8005b2 <cprintf>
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
  80023f:	68 52 1e 80 00       	push   $0x801e52
  800244:	e8 69 03 00 00       	call   8005b2 <cprintf>
  800249:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  80024c:	ff 45 e4             	incl   -0x1c(%ebp)
  80024f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800253:	7e d1                	jle    800226 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800255:	83 ec 0c             	sub    $0xc,%esp
  800258:	68 61 1e 80 00       	push   $0x801e61
  80025d:	e8 50 03 00 00       	call   8005b2 <cprintf>
  800262:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800265:	a1 20 30 80 00       	mov    0x803020,%eax
  80026a:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  800270:	83 ec 08             	sub    $0x8,%esp
  800273:	50                   	push   %eax
  800274:	68 68 1e 80 00       	push   $0x801e68
  800279:	e8 34 03 00 00       	call   8005b2 <cprintf>
  80027e:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800281:	a1 20 30 80 00       	mov    0x803020,%eax
  800286:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  80028c:	83 ec 08             	sub    $0x8,%esp
  80028f:	50                   	push   %eax
  800290:	68 88 1e 80 00       	push   $0x801e88
  800295:	e8 18 03 00 00       	call   8005b2 <cprintf>
  80029a:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  80029d:	83 ec 0c             	sub    $0xc,%esp
  8002a0:	68 48 1d 80 00       	push   $0x801d48
  8002a5:	e8 08 03 00 00       	call   8005b2 <cprintf>
  8002aa:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8002ad:	e8 6e 12 00 00       	call   801520 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8002b2:	e8 1f 00 00 00       	call   8002d6 <exit>
}
  8002b7:	90                   	nop
  8002b8:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8002bb:	5b                   	pop    %ebx
  8002bc:	5e                   	pop    %esi
  8002bd:	5f                   	pop    %edi
  8002be:	5d                   	pop    %ebp
  8002bf:	c3                   	ret    

008002c0 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8002c0:	55                   	push   %ebp
  8002c1:	89 e5                	mov    %esp,%ebp
  8002c3:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  8002c6:	83 ec 0c             	sub    $0xc,%esp
  8002c9:	6a 00                	push   $0x0
  8002cb:	e8 7a 14 00 00       	call   80174a <sys_destroy_env>
  8002d0:	83 c4 10             	add    $0x10,%esp
}
  8002d3:	90                   	nop
  8002d4:	c9                   	leave  
  8002d5:	c3                   	ret    

008002d6 <exit>:

void
exit(void)
{
  8002d6:	55                   	push   %ebp
  8002d7:	89 e5                	mov    %esp,%ebp
  8002d9:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8002dc:	e8 cf 14 00 00       	call   8017b0 <sys_exit_env>
}
  8002e1:	90                   	nop
  8002e2:	c9                   	leave  
  8002e3:	c3                   	ret    

008002e4 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  8002e4:	55                   	push   %ebp
  8002e5:	89 e5                	mov    %esp,%ebp
  8002e7:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  8002ea:	8d 45 10             	lea    0x10(%ebp),%eax
  8002ed:	83 c0 04             	add    $0x4,%eax
  8002f0:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8002f3:	a1 28 31 80 00       	mov    0x803128,%eax
  8002f8:	85 c0                	test   %eax,%eax
  8002fa:	74 16                	je     800312 <_panic+0x2e>
		cprintf("%s: ", argv0);
  8002fc:	a1 28 31 80 00       	mov    0x803128,%eax
  800301:	83 ec 08             	sub    $0x8,%esp
  800304:	50                   	push   %eax
  800305:	68 74 1f 80 00       	push   $0x801f74
  80030a:	e8 a3 02 00 00       	call   8005b2 <cprintf>
  80030f:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800312:	a1 04 30 80 00       	mov    0x803004,%eax
  800317:	83 ec 0c             	sub    $0xc,%esp
  80031a:	ff 75 0c             	pushl  0xc(%ebp)
  80031d:	ff 75 08             	pushl  0x8(%ebp)
  800320:	50                   	push   %eax
  800321:	68 7c 1f 80 00       	push   $0x801f7c
  800326:	6a 74                	push   $0x74
  800328:	e8 b2 02 00 00       	call   8005df <cprintf_colored>
  80032d:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  800330:	8b 45 10             	mov    0x10(%ebp),%eax
  800333:	83 ec 08             	sub    $0x8,%esp
  800336:	ff 75 f4             	pushl  -0xc(%ebp)
  800339:	50                   	push   %eax
  80033a:	e8 04 02 00 00       	call   800543 <vcprintf>
  80033f:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  800342:	83 ec 08             	sub    $0x8,%esp
  800345:	6a 00                	push   $0x0
  800347:	68 a4 1f 80 00       	push   $0x801fa4
  80034c:	e8 f2 01 00 00       	call   800543 <vcprintf>
  800351:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  800354:	e8 7d ff ff ff       	call   8002d6 <exit>

	// should not return here
	while (1) ;
  800359:	eb fe                	jmp    800359 <_panic+0x75>

0080035b <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  80035b:	55                   	push   %ebp
  80035c:	89 e5                	mov    %esp,%ebp
  80035e:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800361:	a1 20 30 80 00       	mov    0x803020,%eax
  800366:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  80036c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80036f:	39 c2                	cmp    %eax,%edx
  800371:	74 14                	je     800387 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800373:	83 ec 04             	sub    $0x4,%esp
  800376:	68 a8 1f 80 00       	push   $0x801fa8
  80037b:	6a 26                	push   $0x26
  80037d:	68 f4 1f 80 00       	push   $0x801ff4
  800382:	e8 5d ff ff ff       	call   8002e4 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800387:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  80038e:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800395:	e9 c5 00 00 00       	jmp    80045f <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  80039a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80039d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8003a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8003a7:	01 d0                	add    %edx,%eax
  8003a9:	8b 00                	mov    (%eax),%eax
  8003ab:	85 c0                	test   %eax,%eax
  8003ad:	75 08                	jne    8003b7 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  8003af:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  8003b2:	e9 a5 00 00 00       	jmp    80045c <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  8003b7:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8003be:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8003c5:	eb 69                	jmp    800430 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  8003c7:	a1 20 30 80 00       	mov    0x803020,%eax
  8003cc:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8003d2:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8003d5:	89 d0                	mov    %edx,%eax
  8003d7:	01 c0                	add    %eax,%eax
  8003d9:	01 d0                	add    %edx,%eax
  8003db:	c1 e0 03             	shl    $0x3,%eax
  8003de:	01 c8                	add    %ecx,%eax
  8003e0:	8a 40 04             	mov    0x4(%eax),%al
  8003e3:	84 c0                	test   %al,%al
  8003e5:	75 46                	jne    80042d <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8003e7:	a1 20 30 80 00       	mov    0x803020,%eax
  8003ec:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8003f2:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8003f5:	89 d0                	mov    %edx,%eax
  8003f7:	01 c0                	add    %eax,%eax
  8003f9:	01 d0                	add    %edx,%eax
  8003fb:	c1 e0 03             	shl    $0x3,%eax
  8003fe:	01 c8                	add    %ecx,%eax
  800400:	8b 00                	mov    (%eax),%eax
  800402:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800405:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800408:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  80040d:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  80040f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800412:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800419:	8b 45 08             	mov    0x8(%ebp),%eax
  80041c:	01 c8                	add    %ecx,%eax
  80041e:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800420:	39 c2                	cmp    %eax,%edx
  800422:	75 09                	jne    80042d <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800424:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  80042b:	eb 15                	jmp    800442 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80042d:	ff 45 e8             	incl   -0x18(%ebp)
  800430:	a1 20 30 80 00       	mov    0x803020,%eax
  800435:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  80043b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80043e:	39 c2                	cmp    %eax,%edx
  800440:	77 85                	ja     8003c7 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800442:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800446:	75 14                	jne    80045c <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  800448:	83 ec 04             	sub    $0x4,%esp
  80044b:	68 00 20 80 00       	push   $0x802000
  800450:	6a 3a                	push   $0x3a
  800452:	68 f4 1f 80 00       	push   $0x801ff4
  800457:	e8 88 fe ff ff       	call   8002e4 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  80045c:	ff 45 f0             	incl   -0x10(%ebp)
  80045f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800462:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800465:	0f 8c 2f ff ff ff    	jl     80039a <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  80046b:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800472:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800479:	eb 26                	jmp    8004a1 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  80047b:	a1 20 30 80 00       	mov    0x803020,%eax
  800480:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800486:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800489:	89 d0                	mov    %edx,%eax
  80048b:	01 c0                	add    %eax,%eax
  80048d:	01 d0                	add    %edx,%eax
  80048f:	c1 e0 03             	shl    $0x3,%eax
  800492:	01 c8                	add    %ecx,%eax
  800494:	8a 40 04             	mov    0x4(%eax),%al
  800497:	3c 01                	cmp    $0x1,%al
  800499:	75 03                	jne    80049e <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  80049b:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80049e:	ff 45 e0             	incl   -0x20(%ebp)
  8004a1:	a1 20 30 80 00       	mov    0x803020,%eax
  8004a6:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8004ac:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8004af:	39 c2                	cmp    %eax,%edx
  8004b1:	77 c8                	ja     80047b <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  8004b3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8004b6:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8004b9:	74 14                	je     8004cf <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  8004bb:	83 ec 04             	sub    $0x4,%esp
  8004be:	68 54 20 80 00       	push   $0x802054
  8004c3:	6a 44                	push   $0x44
  8004c5:	68 f4 1f 80 00       	push   $0x801ff4
  8004ca:	e8 15 fe ff ff       	call   8002e4 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  8004cf:	90                   	nop
  8004d0:	c9                   	leave  
  8004d1:	c3                   	ret    

008004d2 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  8004d2:	55                   	push   %ebp
  8004d3:	89 e5                	mov    %esp,%ebp
  8004d5:	53                   	push   %ebx
  8004d6:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  8004d9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8004dc:	8b 00                	mov    (%eax),%eax
  8004de:	8d 48 01             	lea    0x1(%eax),%ecx
  8004e1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8004e4:	89 0a                	mov    %ecx,(%edx)
  8004e6:	8b 55 08             	mov    0x8(%ebp),%edx
  8004e9:	88 d1                	mov    %dl,%cl
  8004eb:	8b 55 0c             	mov    0xc(%ebp),%edx
  8004ee:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  8004f2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8004f5:	8b 00                	mov    (%eax),%eax
  8004f7:	3d ff 00 00 00       	cmp    $0xff,%eax
  8004fc:	75 30                	jne    80052e <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  8004fe:	8b 15 2c 31 80 00    	mov    0x80312c,%edx
  800504:	a0 40 30 80 00       	mov    0x803040,%al
  800509:	0f b6 c0             	movzbl %al,%eax
  80050c:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80050f:	8b 09                	mov    (%ecx),%ecx
  800511:	89 cb                	mov    %ecx,%ebx
  800513:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800516:	83 c1 08             	add    $0x8,%ecx
  800519:	52                   	push   %edx
  80051a:	50                   	push   %eax
  80051b:	53                   	push   %ebx
  80051c:	51                   	push   %ecx
  80051d:	e8 a0 0f 00 00       	call   8014c2 <sys_cputs>
  800522:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800525:	8b 45 0c             	mov    0xc(%ebp),%eax
  800528:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  80052e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800531:	8b 40 04             	mov    0x4(%eax),%eax
  800534:	8d 50 01             	lea    0x1(%eax),%edx
  800537:	8b 45 0c             	mov    0xc(%ebp),%eax
  80053a:	89 50 04             	mov    %edx,0x4(%eax)
}
  80053d:	90                   	nop
  80053e:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800541:	c9                   	leave  
  800542:	c3                   	ret    

00800543 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800543:	55                   	push   %ebp
  800544:	89 e5                	mov    %esp,%ebp
  800546:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  80054c:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800553:	00 00 00 
	b.cnt = 0;
  800556:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  80055d:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800560:	ff 75 0c             	pushl  0xc(%ebp)
  800563:	ff 75 08             	pushl  0x8(%ebp)
  800566:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80056c:	50                   	push   %eax
  80056d:	68 d2 04 80 00       	push   $0x8004d2
  800572:	e8 5a 02 00 00       	call   8007d1 <vprintfmt>
  800577:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  80057a:	8b 15 2c 31 80 00    	mov    0x80312c,%edx
  800580:	a0 40 30 80 00       	mov    0x803040,%al
  800585:	0f b6 c0             	movzbl %al,%eax
  800588:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  80058e:	52                   	push   %edx
  80058f:	50                   	push   %eax
  800590:	51                   	push   %ecx
  800591:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800597:	83 c0 08             	add    $0x8,%eax
  80059a:	50                   	push   %eax
  80059b:	e8 22 0f 00 00       	call   8014c2 <sys_cputs>
  8005a0:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8005a3:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  8005aa:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  8005b0:	c9                   	leave  
  8005b1:	c3                   	ret    

008005b2 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  8005b2:	55                   	push   %ebp
  8005b3:	89 e5                	mov    %esp,%ebp
  8005b5:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8005b8:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  8005bf:	8d 45 0c             	lea    0xc(%ebp),%eax
  8005c2:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8005c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8005c8:	83 ec 08             	sub    $0x8,%esp
  8005cb:	ff 75 f4             	pushl  -0xc(%ebp)
  8005ce:	50                   	push   %eax
  8005cf:	e8 6f ff ff ff       	call   800543 <vcprintf>
  8005d4:	83 c4 10             	add    $0x10,%esp
  8005d7:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  8005da:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8005dd:	c9                   	leave  
  8005de:	c3                   	ret    

008005df <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  8005df:	55                   	push   %ebp
  8005e0:	89 e5                	mov    %esp,%ebp
  8005e2:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8005e5:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  8005ec:	8b 45 08             	mov    0x8(%ebp),%eax
  8005ef:	c1 e0 08             	shl    $0x8,%eax
  8005f2:	a3 2c 31 80 00       	mov    %eax,0x80312c
	va_start(ap, fmt);
  8005f7:	8d 45 0c             	lea    0xc(%ebp),%eax
  8005fa:	83 c0 04             	add    $0x4,%eax
  8005fd:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800600:	8b 45 0c             	mov    0xc(%ebp),%eax
  800603:	83 ec 08             	sub    $0x8,%esp
  800606:	ff 75 f4             	pushl  -0xc(%ebp)
  800609:	50                   	push   %eax
  80060a:	e8 34 ff ff ff       	call   800543 <vcprintf>
  80060f:	83 c4 10             	add    $0x10,%esp
  800612:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800615:	c7 05 2c 31 80 00 00 	movl   $0x700,0x80312c
  80061c:	07 00 00 

	return cnt;
  80061f:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800622:	c9                   	leave  
  800623:	c3                   	ret    

00800624 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800624:	55                   	push   %ebp
  800625:	89 e5                	mov    %esp,%ebp
  800627:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  80062a:	e8 d7 0e 00 00       	call   801506 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  80062f:	8d 45 0c             	lea    0xc(%ebp),%eax
  800632:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800635:	8b 45 08             	mov    0x8(%ebp),%eax
  800638:	83 ec 08             	sub    $0x8,%esp
  80063b:	ff 75 f4             	pushl  -0xc(%ebp)
  80063e:	50                   	push   %eax
  80063f:	e8 ff fe ff ff       	call   800543 <vcprintf>
  800644:	83 c4 10             	add    $0x10,%esp
  800647:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  80064a:	e8 d1 0e 00 00       	call   801520 <sys_unlock_cons>
	return cnt;
  80064f:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800652:	c9                   	leave  
  800653:	c3                   	ret    

00800654 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800654:	55                   	push   %ebp
  800655:	89 e5                	mov    %esp,%ebp
  800657:	53                   	push   %ebx
  800658:	83 ec 14             	sub    $0x14,%esp
  80065b:	8b 45 10             	mov    0x10(%ebp),%eax
  80065e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800661:	8b 45 14             	mov    0x14(%ebp),%eax
  800664:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800667:	8b 45 18             	mov    0x18(%ebp),%eax
  80066a:	ba 00 00 00 00       	mov    $0x0,%edx
  80066f:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800672:	77 55                	ja     8006c9 <printnum+0x75>
  800674:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800677:	72 05                	jb     80067e <printnum+0x2a>
  800679:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80067c:	77 4b                	ja     8006c9 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  80067e:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800681:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800684:	8b 45 18             	mov    0x18(%ebp),%eax
  800687:	ba 00 00 00 00       	mov    $0x0,%edx
  80068c:	52                   	push   %edx
  80068d:	50                   	push   %eax
  80068e:	ff 75 f4             	pushl  -0xc(%ebp)
  800691:	ff 75 f0             	pushl  -0x10(%ebp)
  800694:	e8 73 13 00 00       	call   801a0c <__udivdi3>
  800699:	83 c4 10             	add    $0x10,%esp
  80069c:	83 ec 04             	sub    $0x4,%esp
  80069f:	ff 75 20             	pushl  0x20(%ebp)
  8006a2:	53                   	push   %ebx
  8006a3:	ff 75 18             	pushl  0x18(%ebp)
  8006a6:	52                   	push   %edx
  8006a7:	50                   	push   %eax
  8006a8:	ff 75 0c             	pushl  0xc(%ebp)
  8006ab:	ff 75 08             	pushl  0x8(%ebp)
  8006ae:	e8 a1 ff ff ff       	call   800654 <printnum>
  8006b3:	83 c4 20             	add    $0x20,%esp
  8006b6:	eb 1a                	jmp    8006d2 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8006b8:	83 ec 08             	sub    $0x8,%esp
  8006bb:	ff 75 0c             	pushl  0xc(%ebp)
  8006be:	ff 75 20             	pushl  0x20(%ebp)
  8006c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8006c4:	ff d0                	call   *%eax
  8006c6:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  8006c9:	ff 4d 1c             	decl   0x1c(%ebp)
  8006cc:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  8006d0:	7f e6                	jg     8006b8 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8006d2:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8006d5:	bb 00 00 00 00       	mov    $0x0,%ebx
  8006da:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8006dd:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8006e0:	53                   	push   %ebx
  8006e1:	51                   	push   %ecx
  8006e2:	52                   	push   %edx
  8006e3:	50                   	push   %eax
  8006e4:	e8 33 14 00 00       	call   801b1c <__umoddi3>
  8006e9:	83 c4 10             	add    $0x10,%esp
  8006ec:	05 b4 22 80 00       	add    $0x8022b4,%eax
  8006f1:	8a 00                	mov    (%eax),%al
  8006f3:	0f be c0             	movsbl %al,%eax
  8006f6:	83 ec 08             	sub    $0x8,%esp
  8006f9:	ff 75 0c             	pushl  0xc(%ebp)
  8006fc:	50                   	push   %eax
  8006fd:	8b 45 08             	mov    0x8(%ebp),%eax
  800700:	ff d0                	call   *%eax
  800702:	83 c4 10             	add    $0x10,%esp
}
  800705:	90                   	nop
  800706:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800709:	c9                   	leave  
  80070a:	c3                   	ret    

0080070b <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  80070b:	55                   	push   %ebp
  80070c:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80070e:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800712:	7e 1c                	jle    800730 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800714:	8b 45 08             	mov    0x8(%ebp),%eax
  800717:	8b 00                	mov    (%eax),%eax
  800719:	8d 50 08             	lea    0x8(%eax),%edx
  80071c:	8b 45 08             	mov    0x8(%ebp),%eax
  80071f:	89 10                	mov    %edx,(%eax)
  800721:	8b 45 08             	mov    0x8(%ebp),%eax
  800724:	8b 00                	mov    (%eax),%eax
  800726:	83 e8 08             	sub    $0x8,%eax
  800729:	8b 50 04             	mov    0x4(%eax),%edx
  80072c:	8b 00                	mov    (%eax),%eax
  80072e:	eb 40                	jmp    800770 <getuint+0x65>
	else if (lflag)
  800730:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800734:	74 1e                	je     800754 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800736:	8b 45 08             	mov    0x8(%ebp),%eax
  800739:	8b 00                	mov    (%eax),%eax
  80073b:	8d 50 04             	lea    0x4(%eax),%edx
  80073e:	8b 45 08             	mov    0x8(%ebp),%eax
  800741:	89 10                	mov    %edx,(%eax)
  800743:	8b 45 08             	mov    0x8(%ebp),%eax
  800746:	8b 00                	mov    (%eax),%eax
  800748:	83 e8 04             	sub    $0x4,%eax
  80074b:	8b 00                	mov    (%eax),%eax
  80074d:	ba 00 00 00 00       	mov    $0x0,%edx
  800752:	eb 1c                	jmp    800770 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800754:	8b 45 08             	mov    0x8(%ebp),%eax
  800757:	8b 00                	mov    (%eax),%eax
  800759:	8d 50 04             	lea    0x4(%eax),%edx
  80075c:	8b 45 08             	mov    0x8(%ebp),%eax
  80075f:	89 10                	mov    %edx,(%eax)
  800761:	8b 45 08             	mov    0x8(%ebp),%eax
  800764:	8b 00                	mov    (%eax),%eax
  800766:	83 e8 04             	sub    $0x4,%eax
  800769:	8b 00                	mov    (%eax),%eax
  80076b:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800770:	5d                   	pop    %ebp
  800771:	c3                   	ret    

00800772 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800772:	55                   	push   %ebp
  800773:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800775:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800779:	7e 1c                	jle    800797 <getint+0x25>
		return va_arg(*ap, long long);
  80077b:	8b 45 08             	mov    0x8(%ebp),%eax
  80077e:	8b 00                	mov    (%eax),%eax
  800780:	8d 50 08             	lea    0x8(%eax),%edx
  800783:	8b 45 08             	mov    0x8(%ebp),%eax
  800786:	89 10                	mov    %edx,(%eax)
  800788:	8b 45 08             	mov    0x8(%ebp),%eax
  80078b:	8b 00                	mov    (%eax),%eax
  80078d:	83 e8 08             	sub    $0x8,%eax
  800790:	8b 50 04             	mov    0x4(%eax),%edx
  800793:	8b 00                	mov    (%eax),%eax
  800795:	eb 38                	jmp    8007cf <getint+0x5d>
	else if (lflag)
  800797:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80079b:	74 1a                	je     8007b7 <getint+0x45>
		return va_arg(*ap, long);
  80079d:	8b 45 08             	mov    0x8(%ebp),%eax
  8007a0:	8b 00                	mov    (%eax),%eax
  8007a2:	8d 50 04             	lea    0x4(%eax),%edx
  8007a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8007a8:	89 10                	mov    %edx,(%eax)
  8007aa:	8b 45 08             	mov    0x8(%ebp),%eax
  8007ad:	8b 00                	mov    (%eax),%eax
  8007af:	83 e8 04             	sub    $0x4,%eax
  8007b2:	8b 00                	mov    (%eax),%eax
  8007b4:	99                   	cltd   
  8007b5:	eb 18                	jmp    8007cf <getint+0x5d>
	else
		return va_arg(*ap, int);
  8007b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8007ba:	8b 00                	mov    (%eax),%eax
  8007bc:	8d 50 04             	lea    0x4(%eax),%edx
  8007bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8007c2:	89 10                	mov    %edx,(%eax)
  8007c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8007c7:	8b 00                	mov    (%eax),%eax
  8007c9:	83 e8 04             	sub    $0x4,%eax
  8007cc:	8b 00                	mov    (%eax),%eax
  8007ce:	99                   	cltd   
}
  8007cf:	5d                   	pop    %ebp
  8007d0:	c3                   	ret    

008007d1 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8007d1:	55                   	push   %ebp
  8007d2:	89 e5                	mov    %esp,%ebp
  8007d4:	56                   	push   %esi
  8007d5:	53                   	push   %ebx
  8007d6:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8007d9:	eb 17                	jmp    8007f2 <vprintfmt+0x21>
			if (ch == '\0')
  8007db:	85 db                	test   %ebx,%ebx
  8007dd:	0f 84 c1 03 00 00    	je     800ba4 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8007e3:	83 ec 08             	sub    $0x8,%esp
  8007e6:	ff 75 0c             	pushl  0xc(%ebp)
  8007e9:	53                   	push   %ebx
  8007ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8007ed:	ff d0                	call   *%eax
  8007ef:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8007f2:	8b 45 10             	mov    0x10(%ebp),%eax
  8007f5:	8d 50 01             	lea    0x1(%eax),%edx
  8007f8:	89 55 10             	mov    %edx,0x10(%ebp)
  8007fb:	8a 00                	mov    (%eax),%al
  8007fd:	0f b6 d8             	movzbl %al,%ebx
  800800:	83 fb 25             	cmp    $0x25,%ebx
  800803:	75 d6                	jne    8007db <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800805:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800809:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800810:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800817:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  80081e:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800825:	8b 45 10             	mov    0x10(%ebp),%eax
  800828:	8d 50 01             	lea    0x1(%eax),%edx
  80082b:	89 55 10             	mov    %edx,0x10(%ebp)
  80082e:	8a 00                	mov    (%eax),%al
  800830:	0f b6 d8             	movzbl %al,%ebx
  800833:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800836:	83 f8 5b             	cmp    $0x5b,%eax
  800839:	0f 87 3d 03 00 00    	ja     800b7c <vprintfmt+0x3ab>
  80083f:	8b 04 85 d8 22 80 00 	mov    0x8022d8(,%eax,4),%eax
  800846:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800848:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  80084c:	eb d7                	jmp    800825 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  80084e:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800852:	eb d1                	jmp    800825 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800854:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  80085b:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80085e:	89 d0                	mov    %edx,%eax
  800860:	c1 e0 02             	shl    $0x2,%eax
  800863:	01 d0                	add    %edx,%eax
  800865:	01 c0                	add    %eax,%eax
  800867:	01 d8                	add    %ebx,%eax
  800869:	83 e8 30             	sub    $0x30,%eax
  80086c:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  80086f:	8b 45 10             	mov    0x10(%ebp),%eax
  800872:	8a 00                	mov    (%eax),%al
  800874:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800877:	83 fb 2f             	cmp    $0x2f,%ebx
  80087a:	7e 3e                	jle    8008ba <vprintfmt+0xe9>
  80087c:	83 fb 39             	cmp    $0x39,%ebx
  80087f:	7f 39                	jg     8008ba <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800881:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800884:	eb d5                	jmp    80085b <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800886:	8b 45 14             	mov    0x14(%ebp),%eax
  800889:	83 c0 04             	add    $0x4,%eax
  80088c:	89 45 14             	mov    %eax,0x14(%ebp)
  80088f:	8b 45 14             	mov    0x14(%ebp),%eax
  800892:	83 e8 04             	sub    $0x4,%eax
  800895:	8b 00                	mov    (%eax),%eax
  800897:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  80089a:	eb 1f                	jmp    8008bb <vprintfmt+0xea>

		case '.':
			if (width < 0)
  80089c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8008a0:	79 83                	jns    800825 <vprintfmt+0x54>
				width = 0;
  8008a2:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  8008a9:	e9 77 ff ff ff       	jmp    800825 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  8008ae:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  8008b5:	e9 6b ff ff ff       	jmp    800825 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  8008ba:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  8008bb:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8008bf:	0f 89 60 ff ff ff    	jns    800825 <vprintfmt+0x54>
				width = precision, precision = -1;
  8008c5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8008c8:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8008cb:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  8008d2:	e9 4e ff ff ff       	jmp    800825 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8008d7:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8008da:	e9 46 ff ff ff       	jmp    800825 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8008df:	8b 45 14             	mov    0x14(%ebp),%eax
  8008e2:	83 c0 04             	add    $0x4,%eax
  8008e5:	89 45 14             	mov    %eax,0x14(%ebp)
  8008e8:	8b 45 14             	mov    0x14(%ebp),%eax
  8008eb:	83 e8 04             	sub    $0x4,%eax
  8008ee:	8b 00                	mov    (%eax),%eax
  8008f0:	83 ec 08             	sub    $0x8,%esp
  8008f3:	ff 75 0c             	pushl  0xc(%ebp)
  8008f6:	50                   	push   %eax
  8008f7:	8b 45 08             	mov    0x8(%ebp),%eax
  8008fa:	ff d0                	call   *%eax
  8008fc:	83 c4 10             	add    $0x10,%esp
			break;
  8008ff:	e9 9b 02 00 00       	jmp    800b9f <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800904:	8b 45 14             	mov    0x14(%ebp),%eax
  800907:	83 c0 04             	add    $0x4,%eax
  80090a:	89 45 14             	mov    %eax,0x14(%ebp)
  80090d:	8b 45 14             	mov    0x14(%ebp),%eax
  800910:	83 e8 04             	sub    $0x4,%eax
  800913:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800915:	85 db                	test   %ebx,%ebx
  800917:	79 02                	jns    80091b <vprintfmt+0x14a>
				err = -err;
  800919:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  80091b:	83 fb 64             	cmp    $0x64,%ebx
  80091e:	7f 0b                	jg     80092b <vprintfmt+0x15a>
  800920:	8b 34 9d 20 21 80 00 	mov    0x802120(,%ebx,4),%esi
  800927:	85 f6                	test   %esi,%esi
  800929:	75 19                	jne    800944 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  80092b:	53                   	push   %ebx
  80092c:	68 c5 22 80 00       	push   $0x8022c5
  800931:	ff 75 0c             	pushl  0xc(%ebp)
  800934:	ff 75 08             	pushl  0x8(%ebp)
  800937:	e8 70 02 00 00       	call   800bac <printfmt>
  80093c:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  80093f:	e9 5b 02 00 00       	jmp    800b9f <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800944:	56                   	push   %esi
  800945:	68 ce 22 80 00       	push   $0x8022ce
  80094a:	ff 75 0c             	pushl  0xc(%ebp)
  80094d:	ff 75 08             	pushl  0x8(%ebp)
  800950:	e8 57 02 00 00       	call   800bac <printfmt>
  800955:	83 c4 10             	add    $0x10,%esp
			break;
  800958:	e9 42 02 00 00       	jmp    800b9f <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  80095d:	8b 45 14             	mov    0x14(%ebp),%eax
  800960:	83 c0 04             	add    $0x4,%eax
  800963:	89 45 14             	mov    %eax,0x14(%ebp)
  800966:	8b 45 14             	mov    0x14(%ebp),%eax
  800969:	83 e8 04             	sub    $0x4,%eax
  80096c:	8b 30                	mov    (%eax),%esi
  80096e:	85 f6                	test   %esi,%esi
  800970:	75 05                	jne    800977 <vprintfmt+0x1a6>
				p = "(null)";
  800972:	be d1 22 80 00       	mov    $0x8022d1,%esi
			if (width > 0 && padc != '-')
  800977:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80097b:	7e 6d                	jle    8009ea <vprintfmt+0x219>
  80097d:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800981:	74 67                	je     8009ea <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800983:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800986:	83 ec 08             	sub    $0x8,%esp
  800989:	50                   	push   %eax
  80098a:	56                   	push   %esi
  80098b:	e8 1e 03 00 00       	call   800cae <strnlen>
  800990:	83 c4 10             	add    $0x10,%esp
  800993:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800996:	eb 16                	jmp    8009ae <vprintfmt+0x1dd>
					putch(padc, putdat);
  800998:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  80099c:	83 ec 08             	sub    $0x8,%esp
  80099f:	ff 75 0c             	pushl  0xc(%ebp)
  8009a2:	50                   	push   %eax
  8009a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8009a6:	ff d0                	call   *%eax
  8009a8:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  8009ab:	ff 4d e4             	decl   -0x1c(%ebp)
  8009ae:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8009b2:	7f e4                	jg     800998 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8009b4:	eb 34                	jmp    8009ea <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  8009b6:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8009ba:	74 1c                	je     8009d8 <vprintfmt+0x207>
  8009bc:	83 fb 1f             	cmp    $0x1f,%ebx
  8009bf:	7e 05                	jle    8009c6 <vprintfmt+0x1f5>
  8009c1:	83 fb 7e             	cmp    $0x7e,%ebx
  8009c4:	7e 12                	jle    8009d8 <vprintfmt+0x207>
					putch('?', putdat);
  8009c6:	83 ec 08             	sub    $0x8,%esp
  8009c9:	ff 75 0c             	pushl  0xc(%ebp)
  8009cc:	6a 3f                	push   $0x3f
  8009ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8009d1:	ff d0                	call   *%eax
  8009d3:	83 c4 10             	add    $0x10,%esp
  8009d6:	eb 0f                	jmp    8009e7 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8009d8:	83 ec 08             	sub    $0x8,%esp
  8009db:	ff 75 0c             	pushl  0xc(%ebp)
  8009de:	53                   	push   %ebx
  8009df:	8b 45 08             	mov    0x8(%ebp),%eax
  8009e2:	ff d0                	call   *%eax
  8009e4:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8009e7:	ff 4d e4             	decl   -0x1c(%ebp)
  8009ea:	89 f0                	mov    %esi,%eax
  8009ec:	8d 70 01             	lea    0x1(%eax),%esi
  8009ef:	8a 00                	mov    (%eax),%al
  8009f1:	0f be d8             	movsbl %al,%ebx
  8009f4:	85 db                	test   %ebx,%ebx
  8009f6:	74 24                	je     800a1c <vprintfmt+0x24b>
  8009f8:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8009fc:	78 b8                	js     8009b6 <vprintfmt+0x1e5>
  8009fe:	ff 4d e0             	decl   -0x20(%ebp)
  800a01:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800a05:	79 af                	jns    8009b6 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800a07:	eb 13                	jmp    800a1c <vprintfmt+0x24b>
				putch(' ', putdat);
  800a09:	83 ec 08             	sub    $0x8,%esp
  800a0c:	ff 75 0c             	pushl  0xc(%ebp)
  800a0f:	6a 20                	push   $0x20
  800a11:	8b 45 08             	mov    0x8(%ebp),%eax
  800a14:	ff d0                	call   *%eax
  800a16:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800a19:	ff 4d e4             	decl   -0x1c(%ebp)
  800a1c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a20:	7f e7                	jg     800a09 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800a22:	e9 78 01 00 00       	jmp    800b9f <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800a27:	83 ec 08             	sub    $0x8,%esp
  800a2a:	ff 75 e8             	pushl  -0x18(%ebp)
  800a2d:	8d 45 14             	lea    0x14(%ebp),%eax
  800a30:	50                   	push   %eax
  800a31:	e8 3c fd ff ff       	call   800772 <getint>
  800a36:	83 c4 10             	add    $0x10,%esp
  800a39:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a3c:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800a3f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800a42:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800a45:	85 d2                	test   %edx,%edx
  800a47:	79 23                	jns    800a6c <vprintfmt+0x29b>
				putch('-', putdat);
  800a49:	83 ec 08             	sub    $0x8,%esp
  800a4c:	ff 75 0c             	pushl  0xc(%ebp)
  800a4f:	6a 2d                	push   $0x2d
  800a51:	8b 45 08             	mov    0x8(%ebp),%eax
  800a54:	ff d0                	call   *%eax
  800a56:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800a59:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800a5c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800a5f:	f7 d8                	neg    %eax
  800a61:	83 d2 00             	adc    $0x0,%edx
  800a64:	f7 da                	neg    %edx
  800a66:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a69:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800a6c:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800a73:	e9 bc 00 00 00       	jmp    800b34 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800a78:	83 ec 08             	sub    $0x8,%esp
  800a7b:	ff 75 e8             	pushl  -0x18(%ebp)
  800a7e:	8d 45 14             	lea    0x14(%ebp),%eax
  800a81:	50                   	push   %eax
  800a82:	e8 84 fc ff ff       	call   80070b <getuint>
  800a87:	83 c4 10             	add    $0x10,%esp
  800a8a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a8d:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800a90:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800a97:	e9 98 00 00 00       	jmp    800b34 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800a9c:	83 ec 08             	sub    $0x8,%esp
  800a9f:	ff 75 0c             	pushl  0xc(%ebp)
  800aa2:	6a 58                	push   $0x58
  800aa4:	8b 45 08             	mov    0x8(%ebp),%eax
  800aa7:	ff d0                	call   *%eax
  800aa9:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800aac:	83 ec 08             	sub    $0x8,%esp
  800aaf:	ff 75 0c             	pushl  0xc(%ebp)
  800ab2:	6a 58                	push   $0x58
  800ab4:	8b 45 08             	mov    0x8(%ebp),%eax
  800ab7:	ff d0                	call   *%eax
  800ab9:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800abc:	83 ec 08             	sub    $0x8,%esp
  800abf:	ff 75 0c             	pushl  0xc(%ebp)
  800ac2:	6a 58                	push   $0x58
  800ac4:	8b 45 08             	mov    0x8(%ebp),%eax
  800ac7:	ff d0                	call   *%eax
  800ac9:	83 c4 10             	add    $0x10,%esp
			break;
  800acc:	e9 ce 00 00 00       	jmp    800b9f <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800ad1:	83 ec 08             	sub    $0x8,%esp
  800ad4:	ff 75 0c             	pushl  0xc(%ebp)
  800ad7:	6a 30                	push   $0x30
  800ad9:	8b 45 08             	mov    0x8(%ebp),%eax
  800adc:	ff d0                	call   *%eax
  800ade:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800ae1:	83 ec 08             	sub    $0x8,%esp
  800ae4:	ff 75 0c             	pushl  0xc(%ebp)
  800ae7:	6a 78                	push   $0x78
  800ae9:	8b 45 08             	mov    0x8(%ebp),%eax
  800aec:	ff d0                	call   *%eax
  800aee:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800af1:	8b 45 14             	mov    0x14(%ebp),%eax
  800af4:	83 c0 04             	add    $0x4,%eax
  800af7:	89 45 14             	mov    %eax,0x14(%ebp)
  800afa:	8b 45 14             	mov    0x14(%ebp),%eax
  800afd:	83 e8 04             	sub    $0x4,%eax
  800b00:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800b02:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b05:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800b0c:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800b13:	eb 1f                	jmp    800b34 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800b15:	83 ec 08             	sub    $0x8,%esp
  800b18:	ff 75 e8             	pushl  -0x18(%ebp)
  800b1b:	8d 45 14             	lea    0x14(%ebp),%eax
  800b1e:	50                   	push   %eax
  800b1f:	e8 e7 fb ff ff       	call   80070b <getuint>
  800b24:	83 c4 10             	add    $0x10,%esp
  800b27:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b2a:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800b2d:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800b34:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800b38:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800b3b:	83 ec 04             	sub    $0x4,%esp
  800b3e:	52                   	push   %edx
  800b3f:	ff 75 e4             	pushl  -0x1c(%ebp)
  800b42:	50                   	push   %eax
  800b43:	ff 75 f4             	pushl  -0xc(%ebp)
  800b46:	ff 75 f0             	pushl  -0x10(%ebp)
  800b49:	ff 75 0c             	pushl  0xc(%ebp)
  800b4c:	ff 75 08             	pushl  0x8(%ebp)
  800b4f:	e8 00 fb ff ff       	call   800654 <printnum>
  800b54:	83 c4 20             	add    $0x20,%esp
			break;
  800b57:	eb 46                	jmp    800b9f <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800b59:	83 ec 08             	sub    $0x8,%esp
  800b5c:	ff 75 0c             	pushl  0xc(%ebp)
  800b5f:	53                   	push   %ebx
  800b60:	8b 45 08             	mov    0x8(%ebp),%eax
  800b63:	ff d0                	call   *%eax
  800b65:	83 c4 10             	add    $0x10,%esp
			break;
  800b68:	eb 35                	jmp    800b9f <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800b6a:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  800b71:	eb 2c                	jmp    800b9f <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800b73:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  800b7a:	eb 23                	jmp    800b9f <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800b7c:	83 ec 08             	sub    $0x8,%esp
  800b7f:	ff 75 0c             	pushl  0xc(%ebp)
  800b82:	6a 25                	push   $0x25
  800b84:	8b 45 08             	mov    0x8(%ebp),%eax
  800b87:	ff d0                	call   *%eax
  800b89:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800b8c:	ff 4d 10             	decl   0x10(%ebp)
  800b8f:	eb 03                	jmp    800b94 <vprintfmt+0x3c3>
  800b91:	ff 4d 10             	decl   0x10(%ebp)
  800b94:	8b 45 10             	mov    0x10(%ebp),%eax
  800b97:	48                   	dec    %eax
  800b98:	8a 00                	mov    (%eax),%al
  800b9a:	3c 25                	cmp    $0x25,%al
  800b9c:	75 f3                	jne    800b91 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800b9e:	90                   	nop
		}
	}
  800b9f:	e9 35 fc ff ff       	jmp    8007d9 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800ba4:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800ba5:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800ba8:	5b                   	pop    %ebx
  800ba9:	5e                   	pop    %esi
  800baa:	5d                   	pop    %ebp
  800bab:	c3                   	ret    

00800bac <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800bac:	55                   	push   %ebp
  800bad:	89 e5                	mov    %esp,%ebp
  800baf:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800bb2:	8d 45 10             	lea    0x10(%ebp),%eax
  800bb5:	83 c0 04             	add    $0x4,%eax
  800bb8:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800bbb:	8b 45 10             	mov    0x10(%ebp),%eax
  800bbe:	ff 75 f4             	pushl  -0xc(%ebp)
  800bc1:	50                   	push   %eax
  800bc2:	ff 75 0c             	pushl  0xc(%ebp)
  800bc5:	ff 75 08             	pushl  0x8(%ebp)
  800bc8:	e8 04 fc ff ff       	call   8007d1 <vprintfmt>
  800bcd:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800bd0:	90                   	nop
  800bd1:	c9                   	leave  
  800bd2:	c3                   	ret    

00800bd3 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800bd3:	55                   	push   %ebp
  800bd4:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800bd6:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bd9:	8b 40 08             	mov    0x8(%eax),%eax
  800bdc:	8d 50 01             	lea    0x1(%eax),%edx
  800bdf:	8b 45 0c             	mov    0xc(%ebp),%eax
  800be2:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800be5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800be8:	8b 10                	mov    (%eax),%edx
  800bea:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bed:	8b 40 04             	mov    0x4(%eax),%eax
  800bf0:	39 c2                	cmp    %eax,%edx
  800bf2:	73 12                	jae    800c06 <sprintputch+0x33>
		*b->buf++ = ch;
  800bf4:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bf7:	8b 00                	mov    (%eax),%eax
  800bf9:	8d 48 01             	lea    0x1(%eax),%ecx
  800bfc:	8b 55 0c             	mov    0xc(%ebp),%edx
  800bff:	89 0a                	mov    %ecx,(%edx)
  800c01:	8b 55 08             	mov    0x8(%ebp),%edx
  800c04:	88 10                	mov    %dl,(%eax)
}
  800c06:	90                   	nop
  800c07:	5d                   	pop    %ebp
  800c08:	c3                   	ret    

00800c09 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800c09:	55                   	push   %ebp
  800c0a:	89 e5                	mov    %esp,%ebp
  800c0c:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800c0f:	8b 45 08             	mov    0x8(%ebp),%eax
  800c12:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800c15:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c18:	8d 50 ff             	lea    -0x1(%eax),%edx
  800c1b:	8b 45 08             	mov    0x8(%ebp),%eax
  800c1e:	01 d0                	add    %edx,%eax
  800c20:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c23:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800c2a:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800c2e:	74 06                	je     800c36 <vsnprintf+0x2d>
  800c30:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800c34:	7f 07                	jg     800c3d <vsnprintf+0x34>
		return -E_INVAL;
  800c36:	b8 03 00 00 00       	mov    $0x3,%eax
  800c3b:	eb 20                	jmp    800c5d <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800c3d:	ff 75 14             	pushl  0x14(%ebp)
  800c40:	ff 75 10             	pushl  0x10(%ebp)
  800c43:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800c46:	50                   	push   %eax
  800c47:	68 d3 0b 80 00       	push   $0x800bd3
  800c4c:	e8 80 fb ff ff       	call   8007d1 <vprintfmt>
  800c51:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800c54:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800c57:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800c5a:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800c5d:	c9                   	leave  
  800c5e:	c3                   	ret    

00800c5f <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800c5f:	55                   	push   %ebp
  800c60:	89 e5                	mov    %esp,%ebp
  800c62:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800c65:	8d 45 10             	lea    0x10(%ebp),%eax
  800c68:	83 c0 04             	add    $0x4,%eax
  800c6b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800c6e:	8b 45 10             	mov    0x10(%ebp),%eax
  800c71:	ff 75 f4             	pushl  -0xc(%ebp)
  800c74:	50                   	push   %eax
  800c75:	ff 75 0c             	pushl  0xc(%ebp)
  800c78:	ff 75 08             	pushl  0x8(%ebp)
  800c7b:	e8 89 ff ff ff       	call   800c09 <vsnprintf>
  800c80:	83 c4 10             	add    $0x10,%esp
  800c83:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800c86:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800c89:	c9                   	leave  
  800c8a:	c3                   	ret    

00800c8b <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800c8b:	55                   	push   %ebp
  800c8c:	89 e5                	mov    %esp,%ebp
  800c8e:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800c91:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800c98:	eb 06                	jmp    800ca0 <strlen+0x15>
		n++;
  800c9a:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800c9d:	ff 45 08             	incl   0x8(%ebp)
  800ca0:	8b 45 08             	mov    0x8(%ebp),%eax
  800ca3:	8a 00                	mov    (%eax),%al
  800ca5:	84 c0                	test   %al,%al
  800ca7:	75 f1                	jne    800c9a <strlen+0xf>
		n++;
	return n;
  800ca9:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800cac:	c9                   	leave  
  800cad:	c3                   	ret    

00800cae <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800cae:	55                   	push   %ebp
  800caf:	89 e5                	mov    %esp,%ebp
  800cb1:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800cb4:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800cbb:	eb 09                	jmp    800cc6 <strnlen+0x18>
		n++;
  800cbd:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800cc0:	ff 45 08             	incl   0x8(%ebp)
  800cc3:	ff 4d 0c             	decl   0xc(%ebp)
  800cc6:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800cca:	74 09                	je     800cd5 <strnlen+0x27>
  800ccc:	8b 45 08             	mov    0x8(%ebp),%eax
  800ccf:	8a 00                	mov    (%eax),%al
  800cd1:	84 c0                	test   %al,%al
  800cd3:	75 e8                	jne    800cbd <strnlen+0xf>
		n++;
	return n;
  800cd5:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800cd8:	c9                   	leave  
  800cd9:	c3                   	ret    

00800cda <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800cda:	55                   	push   %ebp
  800cdb:	89 e5                	mov    %esp,%ebp
  800cdd:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800ce0:	8b 45 08             	mov    0x8(%ebp),%eax
  800ce3:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800ce6:	90                   	nop
  800ce7:	8b 45 08             	mov    0x8(%ebp),%eax
  800cea:	8d 50 01             	lea    0x1(%eax),%edx
  800ced:	89 55 08             	mov    %edx,0x8(%ebp)
  800cf0:	8b 55 0c             	mov    0xc(%ebp),%edx
  800cf3:	8d 4a 01             	lea    0x1(%edx),%ecx
  800cf6:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800cf9:	8a 12                	mov    (%edx),%dl
  800cfb:	88 10                	mov    %dl,(%eax)
  800cfd:	8a 00                	mov    (%eax),%al
  800cff:	84 c0                	test   %al,%al
  800d01:	75 e4                	jne    800ce7 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800d03:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d06:	c9                   	leave  
  800d07:	c3                   	ret    

00800d08 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800d08:	55                   	push   %ebp
  800d09:	89 e5                	mov    %esp,%ebp
  800d0b:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800d0e:	8b 45 08             	mov    0x8(%ebp),%eax
  800d11:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800d14:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d1b:	eb 1f                	jmp    800d3c <strncpy+0x34>
		*dst++ = *src;
  800d1d:	8b 45 08             	mov    0x8(%ebp),%eax
  800d20:	8d 50 01             	lea    0x1(%eax),%edx
  800d23:	89 55 08             	mov    %edx,0x8(%ebp)
  800d26:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d29:	8a 12                	mov    (%edx),%dl
  800d2b:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800d2d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d30:	8a 00                	mov    (%eax),%al
  800d32:	84 c0                	test   %al,%al
  800d34:	74 03                	je     800d39 <strncpy+0x31>
			src++;
  800d36:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800d39:	ff 45 fc             	incl   -0x4(%ebp)
  800d3c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d3f:	3b 45 10             	cmp    0x10(%ebp),%eax
  800d42:	72 d9                	jb     800d1d <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800d44:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800d47:	c9                   	leave  
  800d48:	c3                   	ret    

00800d49 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800d49:	55                   	push   %ebp
  800d4a:	89 e5                	mov    %esp,%ebp
  800d4c:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800d4f:	8b 45 08             	mov    0x8(%ebp),%eax
  800d52:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800d55:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800d59:	74 30                	je     800d8b <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800d5b:	eb 16                	jmp    800d73 <strlcpy+0x2a>
			*dst++ = *src++;
  800d5d:	8b 45 08             	mov    0x8(%ebp),%eax
  800d60:	8d 50 01             	lea    0x1(%eax),%edx
  800d63:	89 55 08             	mov    %edx,0x8(%ebp)
  800d66:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d69:	8d 4a 01             	lea    0x1(%edx),%ecx
  800d6c:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800d6f:	8a 12                	mov    (%edx),%dl
  800d71:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800d73:	ff 4d 10             	decl   0x10(%ebp)
  800d76:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800d7a:	74 09                	je     800d85 <strlcpy+0x3c>
  800d7c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d7f:	8a 00                	mov    (%eax),%al
  800d81:	84 c0                	test   %al,%al
  800d83:	75 d8                	jne    800d5d <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800d85:	8b 45 08             	mov    0x8(%ebp),%eax
  800d88:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800d8b:	8b 55 08             	mov    0x8(%ebp),%edx
  800d8e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d91:	29 c2                	sub    %eax,%edx
  800d93:	89 d0                	mov    %edx,%eax
}
  800d95:	c9                   	leave  
  800d96:	c3                   	ret    

00800d97 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800d97:	55                   	push   %ebp
  800d98:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800d9a:	eb 06                	jmp    800da2 <strcmp+0xb>
		p++, q++;
  800d9c:	ff 45 08             	incl   0x8(%ebp)
  800d9f:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800da2:	8b 45 08             	mov    0x8(%ebp),%eax
  800da5:	8a 00                	mov    (%eax),%al
  800da7:	84 c0                	test   %al,%al
  800da9:	74 0e                	je     800db9 <strcmp+0x22>
  800dab:	8b 45 08             	mov    0x8(%ebp),%eax
  800dae:	8a 10                	mov    (%eax),%dl
  800db0:	8b 45 0c             	mov    0xc(%ebp),%eax
  800db3:	8a 00                	mov    (%eax),%al
  800db5:	38 c2                	cmp    %al,%dl
  800db7:	74 e3                	je     800d9c <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800db9:	8b 45 08             	mov    0x8(%ebp),%eax
  800dbc:	8a 00                	mov    (%eax),%al
  800dbe:	0f b6 d0             	movzbl %al,%edx
  800dc1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dc4:	8a 00                	mov    (%eax),%al
  800dc6:	0f b6 c0             	movzbl %al,%eax
  800dc9:	29 c2                	sub    %eax,%edx
  800dcb:	89 d0                	mov    %edx,%eax
}
  800dcd:	5d                   	pop    %ebp
  800dce:	c3                   	ret    

00800dcf <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800dcf:	55                   	push   %ebp
  800dd0:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800dd2:	eb 09                	jmp    800ddd <strncmp+0xe>
		n--, p++, q++;
  800dd4:	ff 4d 10             	decl   0x10(%ebp)
  800dd7:	ff 45 08             	incl   0x8(%ebp)
  800dda:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800ddd:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800de1:	74 17                	je     800dfa <strncmp+0x2b>
  800de3:	8b 45 08             	mov    0x8(%ebp),%eax
  800de6:	8a 00                	mov    (%eax),%al
  800de8:	84 c0                	test   %al,%al
  800dea:	74 0e                	je     800dfa <strncmp+0x2b>
  800dec:	8b 45 08             	mov    0x8(%ebp),%eax
  800def:	8a 10                	mov    (%eax),%dl
  800df1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800df4:	8a 00                	mov    (%eax),%al
  800df6:	38 c2                	cmp    %al,%dl
  800df8:	74 da                	je     800dd4 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800dfa:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800dfe:	75 07                	jne    800e07 <strncmp+0x38>
		return 0;
  800e00:	b8 00 00 00 00       	mov    $0x0,%eax
  800e05:	eb 14                	jmp    800e1b <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800e07:	8b 45 08             	mov    0x8(%ebp),%eax
  800e0a:	8a 00                	mov    (%eax),%al
  800e0c:	0f b6 d0             	movzbl %al,%edx
  800e0f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e12:	8a 00                	mov    (%eax),%al
  800e14:	0f b6 c0             	movzbl %al,%eax
  800e17:	29 c2                	sub    %eax,%edx
  800e19:	89 d0                	mov    %edx,%eax
}
  800e1b:	5d                   	pop    %ebp
  800e1c:	c3                   	ret    

00800e1d <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800e1d:	55                   	push   %ebp
  800e1e:	89 e5                	mov    %esp,%ebp
  800e20:	83 ec 04             	sub    $0x4,%esp
  800e23:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e26:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800e29:	eb 12                	jmp    800e3d <strchr+0x20>
		if (*s == c)
  800e2b:	8b 45 08             	mov    0x8(%ebp),%eax
  800e2e:	8a 00                	mov    (%eax),%al
  800e30:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800e33:	75 05                	jne    800e3a <strchr+0x1d>
			return (char *) s;
  800e35:	8b 45 08             	mov    0x8(%ebp),%eax
  800e38:	eb 11                	jmp    800e4b <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800e3a:	ff 45 08             	incl   0x8(%ebp)
  800e3d:	8b 45 08             	mov    0x8(%ebp),%eax
  800e40:	8a 00                	mov    (%eax),%al
  800e42:	84 c0                	test   %al,%al
  800e44:	75 e5                	jne    800e2b <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800e46:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800e4b:	c9                   	leave  
  800e4c:	c3                   	ret    

00800e4d <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800e4d:	55                   	push   %ebp
  800e4e:	89 e5                	mov    %esp,%ebp
  800e50:	83 ec 04             	sub    $0x4,%esp
  800e53:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e56:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800e59:	eb 0d                	jmp    800e68 <strfind+0x1b>
		if (*s == c)
  800e5b:	8b 45 08             	mov    0x8(%ebp),%eax
  800e5e:	8a 00                	mov    (%eax),%al
  800e60:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800e63:	74 0e                	je     800e73 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800e65:	ff 45 08             	incl   0x8(%ebp)
  800e68:	8b 45 08             	mov    0x8(%ebp),%eax
  800e6b:	8a 00                	mov    (%eax),%al
  800e6d:	84 c0                	test   %al,%al
  800e6f:	75 ea                	jne    800e5b <strfind+0xe>
  800e71:	eb 01                	jmp    800e74 <strfind+0x27>
		if (*s == c)
			break;
  800e73:	90                   	nop
	return (char *) s;
  800e74:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800e77:	c9                   	leave  
  800e78:	c3                   	ret    

00800e79 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800e79:	55                   	push   %ebp
  800e7a:	89 e5                	mov    %esp,%ebp
  800e7c:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800e7f:	8b 45 08             	mov    0x8(%ebp),%eax
  800e82:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800e85:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800e89:	76 63                	jbe    800eee <memset+0x75>
		uint64 data_block = c;
  800e8b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e8e:	99                   	cltd   
  800e8f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800e92:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800e95:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800e98:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800e9b:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800e9f:	c1 e0 08             	shl    $0x8,%eax
  800ea2:	09 45 f0             	or     %eax,-0x10(%ebp)
  800ea5:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800ea8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800eab:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800eae:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800eb2:	c1 e0 10             	shl    $0x10,%eax
  800eb5:	09 45 f0             	or     %eax,-0x10(%ebp)
  800eb8:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800ebb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ebe:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800ec1:	89 c2                	mov    %eax,%edx
  800ec3:	b8 00 00 00 00       	mov    $0x0,%eax
  800ec8:	09 45 f0             	or     %eax,-0x10(%ebp)
  800ecb:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800ece:	eb 18                	jmp    800ee8 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800ed0:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800ed3:	8d 41 08             	lea    0x8(%ecx),%eax
  800ed6:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800ed9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800edc:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800edf:	89 01                	mov    %eax,(%ecx)
  800ee1:	89 51 04             	mov    %edx,0x4(%ecx)
  800ee4:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800ee8:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800eec:	77 e2                	ja     800ed0 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800eee:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ef2:	74 23                	je     800f17 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800ef4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800ef7:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800efa:	eb 0e                	jmp    800f0a <memset+0x91>
			*p8++ = (uint8)c;
  800efc:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800eff:	8d 50 01             	lea    0x1(%eax),%edx
  800f02:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800f05:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f08:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800f0a:	8b 45 10             	mov    0x10(%ebp),%eax
  800f0d:	8d 50 ff             	lea    -0x1(%eax),%edx
  800f10:	89 55 10             	mov    %edx,0x10(%ebp)
  800f13:	85 c0                	test   %eax,%eax
  800f15:	75 e5                	jne    800efc <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800f17:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f1a:	c9                   	leave  
  800f1b:	c3                   	ret    

00800f1c <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800f1c:	55                   	push   %ebp
  800f1d:	89 e5                	mov    %esp,%ebp
  800f1f:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800f22:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f25:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800f28:	8b 45 08             	mov    0x8(%ebp),%eax
  800f2b:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800f2e:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f32:	76 24                	jbe    800f58 <memcpy+0x3c>
		while(n >= 8){
  800f34:	eb 1c                	jmp    800f52 <memcpy+0x36>
			*d64 = *s64;
  800f36:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f39:	8b 50 04             	mov    0x4(%eax),%edx
  800f3c:	8b 00                	mov    (%eax),%eax
  800f3e:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  800f41:	89 01                	mov    %eax,(%ecx)
  800f43:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  800f46:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  800f4a:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  800f4e:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  800f52:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f56:	77 de                	ja     800f36 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  800f58:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f5c:	74 31                	je     800f8f <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  800f5e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f61:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  800f64:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800f67:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  800f6a:	eb 16                	jmp    800f82 <memcpy+0x66>
			*d8++ = *s8++;
  800f6c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f6f:	8d 50 01             	lea    0x1(%eax),%edx
  800f72:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800f75:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f78:	8d 4a 01             	lea    0x1(%edx),%ecx
  800f7b:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  800f7e:	8a 12                	mov    (%edx),%dl
  800f80:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  800f82:	8b 45 10             	mov    0x10(%ebp),%eax
  800f85:	8d 50 ff             	lea    -0x1(%eax),%edx
  800f88:	89 55 10             	mov    %edx,0x10(%ebp)
  800f8b:	85 c0                	test   %eax,%eax
  800f8d:	75 dd                	jne    800f6c <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  800f8f:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f92:	c9                   	leave  
  800f93:	c3                   	ret    

00800f94 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  800f94:	55                   	push   %ebp
  800f95:	89 e5                	mov    %esp,%ebp
  800f97:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  800f9a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f9d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  800fa0:	8b 45 08             	mov    0x8(%ebp),%eax
  800fa3:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  800fa6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fa9:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800fac:	73 50                	jae    800ffe <memmove+0x6a>
  800fae:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800fb1:	8b 45 10             	mov    0x10(%ebp),%eax
  800fb4:	01 d0                	add    %edx,%eax
  800fb6:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800fb9:	76 43                	jbe    800ffe <memmove+0x6a>
		s += n;
  800fbb:	8b 45 10             	mov    0x10(%ebp),%eax
  800fbe:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  800fc1:	8b 45 10             	mov    0x10(%ebp),%eax
  800fc4:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  800fc7:	eb 10                	jmp    800fd9 <memmove+0x45>
			*--d = *--s;
  800fc9:	ff 4d f8             	decl   -0x8(%ebp)
  800fcc:	ff 4d fc             	decl   -0x4(%ebp)
  800fcf:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fd2:	8a 10                	mov    (%eax),%dl
  800fd4:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800fd7:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  800fd9:	8b 45 10             	mov    0x10(%ebp),%eax
  800fdc:	8d 50 ff             	lea    -0x1(%eax),%edx
  800fdf:	89 55 10             	mov    %edx,0x10(%ebp)
  800fe2:	85 c0                	test   %eax,%eax
  800fe4:	75 e3                	jne    800fc9 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  800fe6:	eb 23                	jmp    80100b <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  800fe8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800feb:	8d 50 01             	lea    0x1(%eax),%edx
  800fee:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800ff1:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800ff4:	8d 4a 01             	lea    0x1(%edx),%ecx
  800ff7:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  800ffa:	8a 12                	mov    (%edx),%dl
  800ffc:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  800ffe:	8b 45 10             	mov    0x10(%ebp),%eax
  801001:	8d 50 ff             	lea    -0x1(%eax),%edx
  801004:	89 55 10             	mov    %edx,0x10(%ebp)
  801007:	85 c0                	test   %eax,%eax
  801009:	75 dd                	jne    800fe8 <memmove+0x54>
			*d++ = *s++;

	return dst;
  80100b:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80100e:	c9                   	leave  
  80100f:	c3                   	ret    

00801010 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801010:	55                   	push   %ebp
  801011:	89 e5                	mov    %esp,%ebp
  801013:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  801016:	8b 45 08             	mov    0x8(%ebp),%eax
  801019:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  80101c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80101f:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  801022:	eb 2a                	jmp    80104e <memcmp+0x3e>
		if (*s1 != *s2)
  801024:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801027:	8a 10                	mov    (%eax),%dl
  801029:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80102c:	8a 00                	mov    (%eax),%al
  80102e:	38 c2                	cmp    %al,%dl
  801030:	74 16                	je     801048 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  801032:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801035:	8a 00                	mov    (%eax),%al
  801037:	0f b6 d0             	movzbl %al,%edx
  80103a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80103d:	8a 00                	mov    (%eax),%al
  80103f:	0f b6 c0             	movzbl %al,%eax
  801042:	29 c2                	sub    %eax,%edx
  801044:	89 d0                	mov    %edx,%eax
  801046:	eb 18                	jmp    801060 <memcmp+0x50>
		s1++, s2++;
  801048:	ff 45 fc             	incl   -0x4(%ebp)
  80104b:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  80104e:	8b 45 10             	mov    0x10(%ebp),%eax
  801051:	8d 50 ff             	lea    -0x1(%eax),%edx
  801054:	89 55 10             	mov    %edx,0x10(%ebp)
  801057:	85 c0                	test   %eax,%eax
  801059:	75 c9                	jne    801024 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  80105b:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801060:	c9                   	leave  
  801061:	c3                   	ret    

00801062 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  801062:	55                   	push   %ebp
  801063:	89 e5                	mov    %esp,%ebp
  801065:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  801068:	8b 55 08             	mov    0x8(%ebp),%edx
  80106b:	8b 45 10             	mov    0x10(%ebp),%eax
  80106e:	01 d0                	add    %edx,%eax
  801070:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801073:	eb 15                	jmp    80108a <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801075:	8b 45 08             	mov    0x8(%ebp),%eax
  801078:	8a 00                	mov    (%eax),%al
  80107a:	0f b6 d0             	movzbl %al,%edx
  80107d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801080:	0f b6 c0             	movzbl %al,%eax
  801083:	39 c2                	cmp    %eax,%edx
  801085:	74 0d                	je     801094 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  801087:	ff 45 08             	incl   0x8(%ebp)
  80108a:	8b 45 08             	mov    0x8(%ebp),%eax
  80108d:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801090:	72 e3                	jb     801075 <memfind+0x13>
  801092:	eb 01                	jmp    801095 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801094:	90                   	nop
	return (void *) s;
  801095:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801098:	c9                   	leave  
  801099:	c3                   	ret    

0080109a <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  80109a:	55                   	push   %ebp
  80109b:	89 e5                	mov    %esp,%ebp
  80109d:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  8010a0:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  8010a7:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8010ae:	eb 03                	jmp    8010b3 <strtol+0x19>
		s++;
  8010b0:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8010b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8010b6:	8a 00                	mov    (%eax),%al
  8010b8:	3c 20                	cmp    $0x20,%al
  8010ba:	74 f4                	je     8010b0 <strtol+0x16>
  8010bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8010bf:	8a 00                	mov    (%eax),%al
  8010c1:	3c 09                	cmp    $0x9,%al
  8010c3:	74 eb                	je     8010b0 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  8010c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8010c8:	8a 00                	mov    (%eax),%al
  8010ca:	3c 2b                	cmp    $0x2b,%al
  8010cc:	75 05                	jne    8010d3 <strtol+0x39>
		s++;
  8010ce:	ff 45 08             	incl   0x8(%ebp)
  8010d1:	eb 13                	jmp    8010e6 <strtol+0x4c>
	else if (*s == '-')
  8010d3:	8b 45 08             	mov    0x8(%ebp),%eax
  8010d6:	8a 00                	mov    (%eax),%al
  8010d8:	3c 2d                	cmp    $0x2d,%al
  8010da:	75 0a                	jne    8010e6 <strtol+0x4c>
		s++, neg = 1;
  8010dc:	ff 45 08             	incl   0x8(%ebp)
  8010df:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  8010e6:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8010ea:	74 06                	je     8010f2 <strtol+0x58>
  8010ec:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8010f0:	75 20                	jne    801112 <strtol+0x78>
  8010f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8010f5:	8a 00                	mov    (%eax),%al
  8010f7:	3c 30                	cmp    $0x30,%al
  8010f9:	75 17                	jne    801112 <strtol+0x78>
  8010fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8010fe:	40                   	inc    %eax
  8010ff:	8a 00                	mov    (%eax),%al
  801101:	3c 78                	cmp    $0x78,%al
  801103:	75 0d                	jne    801112 <strtol+0x78>
		s += 2, base = 16;
  801105:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  801109:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801110:	eb 28                	jmp    80113a <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801112:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801116:	75 15                	jne    80112d <strtol+0x93>
  801118:	8b 45 08             	mov    0x8(%ebp),%eax
  80111b:	8a 00                	mov    (%eax),%al
  80111d:	3c 30                	cmp    $0x30,%al
  80111f:	75 0c                	jne    80112d <strtol+0x93>
		s++, base = 8;
  801121:	ff 45 08             	incl   0x8(%ebp)
  801124:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  80112b:	eb 0d                	jmp    80113a <strtol+0xa0>
	else if (base == 0)
  80112d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801131:	75 07                	jne    80113a <strtol+0xa0>
		base = 10;
  801133:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  80113a:	8b 45 08             	mov    0x8(%ebp),%eax
  80113d:	8a 00                	mov    (%eax),%al
  80113f:	3c 2f                	cmp    $0x2f,%al
  801141:	7e 19                	jle    80115c <strtol+0xc2>
  801143:	8b 45 08             	mov    0x8(%ebp),%eax
  801146:	8a 00                	mov    (%eax),%al
  801148:	3c 39                	cmp    $0x39,%al
  80114a:	7f 10                	jg     80115c <strtol+0xc2>
			dig = *s - '0';
  80114c:	8b 45 08             	mov    0x8(%ebp),%eax
  80114f:	8a 00                	mov    (%eax),%al
  801151:	0f be c0             	movsbl %al,%eax
  801154:	83 e8 30             	sub    $0x30,%eax
  801157:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80115a:	eb 42                	jmp    80119e <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  80115c:	8b 45 08             	mov    0x8(%ebp),%eax
  80115f:	8a 00                	mov    (%eax),%al
  801161:	3c 60                	cmp    $0x60,%al
  801163:	7e 19                	jle    80117e <strtol+0xe4>
  801165:	8b 45 08             	mov    0x8(%ebp),%eax
  801168:	8a 00                	mov    (%eax),%al
  80116a:	3c 7a                	cmp    $0x7a,%al
  80116c:	7f 10                	jg     80117e <strtol+0xe4>
			dig = *s - 'a' + 10;
  80116e:	8b 45 08             	mov    0x8(%ebp),%eax
  801171:	8a 00                	mov    (%eax),%al
  801173:	0f be c0             	movsbl %al,%eax
  801176:	83 e8 57             	sub    $0x57,%eax
  801179:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80117c:	eb 20                	jmp    80119e <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  80117e:	8b 45 08             	mov    0x8(%ebp),%eax
  801181:	8a 00                	mov    (%eax),%al
  801183:	3c 40                	cmp    $0x40,%al
  801185:	7e 39                	jle    8011c0 <strtol+0x126>
  801187:	8b 45 08             	mov    0x8(%ebp),%eax
  80118a:	8a 00                	mov    (%eax),%al
  80118c:	3c 5a                	cmp    $0x5a,%al
  80118e:	7f 30                	jg     8011c0 <strtol+0x126>
			dig = *s - 'A' + 10;
  801190:	8b 45 08             	mov    0x8(%ebp),%eax
  801193:	8a 00                	mov    (%eax),%al
  801195:	0f be c0             	movsbl %al,%eax
  801198:	83 e8 37             	sub    $0x37,%eax
  80119b:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  80119e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8011a1:	3b 45 10             	cmp    0x10(%ebp),%eax
  8011a4:	7d 19                	jge    8011bf <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  8011a6:	ff 45 08             	incl   0x8(%ebp)
  8011a9:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011ac:	0f af 45 10          	imul   0x10(%ebp),%eax
  8011b0:	89 c2                	mov    %eax,%edx
  8011b2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8011b5:	01 d0                	add    %edx,%eax
  8011b7:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  8011ba:	e9 7b ff ff ff       	jmp    80113a <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  8011bf:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  8011c0:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8011c4:	74 08                	je     8011ce <strtol+0x134>
		*endptr = (char *) s;
  8011c6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011c9:	8b 55 08             	mov    0x8(%ebp),%edx
  8011cc:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  8011ce:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8011d2:	74 07                	je     8011db <strtol+0x141>
  8011d4:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011d7:	f7 d8                	neg    %eax
  8011d9:	eb 03                	jmp    8011de <strtol+0x144>
  8011db:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8011de:	c9                   	leave  
  8011df:	c3                   	ret    

008011e0 <ltostr>:

void
ltostr(long value, char *str)
{
  8011e0:	55                   	push   %ebp
  8011e1:	89 e5                	mov    %esp,%ebp
  8011e3:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  8011e6:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  8011ed:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8011f4:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8011f8:	79 13                	jns    80120d <ltostr+0x2d>
	{
		neg = 1;
  8011fa:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801201:	8b 45 0c             	mov    0xc(%ebp),%eax
  801204:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801207:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  80120a:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  80120d:	8b 45 08             	mov    0x8(%ebp),%eax
  801210:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801215:	99                   	cltd   
  801216:	f7 f9                	idiv   %ecx
  801218:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  80121b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80121e:	8d 50 01             	lea    0x1(%eax),%edx
  801221:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801224:	89 c2                	mov    %eax,%edx
  801226:	8b 45 0c             	mov    0xc(%ebp),%eax
  801229:	01 d0                	add    %edx,%eax
  80122b:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80122e:	83 c2 30             	add    $0x30,%edx
  801231:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801233:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801236:	b8 67 66 66 66       	mov    $0x66666667,%eax
  80123b:	f7 e9                	imul   %ecx
  80123d:	c1 fa 02             	sar    $0x2,%edx
  801240:	89 c8                	mov    %ecx,%eax
  801242:	c1 f8 1f             	sar    $0x1f,%eax
  801245:	29 c2                	sub    %eax,%edx
  801247:	89 d0                	mov    %edx,%eax
  801249:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  80124c:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801250:	75 bb                	jne    80120d <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801252:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801259:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80125c:	48                   	dec    %eax
  80125d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801260:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801264:	74 3d                	je     8012a3 <ltostr+0xc3>
		start = 1 ;
  801266:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  80126d:	eb 34                	jmp    8012a3 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  80126f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801272:	8b 45 0c             	mov    0xc(%ebp),%eax
  801275:	01 d0                	add    %edx,%eax
  801277:	8a 00                	mov    (%eax),%al
  801279:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  80127c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80127f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801282:	01 c2                	add    %eax,%edx
  801284:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801287:	8b 45 0c             	mov    0xc(%ebp),%eax
  80128a:	01 c8                	add    %ecx,%eax
  80128c:	8a 00                	mov    (%eax),%al
  80128e:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801290:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801293:	8b 45 0c             	mov    0xc(%ebp),%eax
  801296:	01 c2                	add    %eax,%edx
  801298:	8a 45 eb             	mov    -0x15(%ebp),%al
  80129b:	88 02                	mov    %al,(%edx)
		start++ ;
  80129d:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8012a0:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8012a3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8012a6:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8012a9:	7c c4                	jl     80126f <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  8012ab:	8b 55 f8             	mov    -0x8(%ebp),%edx
  8012ae:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012b1:	01 d0                	add    %edx,%eax
  8012b3:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  8012b6:	90                   	nop
  8012b7:	c9                   	leave  
  8012b8:	c3                   	ret    

008012b9 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  8012b9:	55                   	push   %ebp
  8012ba:	89 e5                	mov    %esp,%ebp
  8012bc:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  8012bf:	ff 75 08             	pushl  0x8(%ebp)
  8012c2:	e8 c4 f9 ff ff       	call   800c8b <strlen>
  8012c7:	83 c4 04             	add    $0x4,%esp
  8012ca:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  8012cd:	ff 75 0c             	pushl  0xc(%ebp)
  8012d0:	e8 b6 f9 ff ff       	call   800c8b <strlen>
  8012d5:	83 c4 04             	add    $0x4,%esp
  8012d8:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  8012db:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8012e2:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8012e9:	eb 17                	jmp    801302 <strcconcat+0x49>
		final[s] = str1[s] ;
  8012eb:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8012ee:	8b 45 10             	mov    0x10(%ebp),%eax
  8012f1:	01 c2                	add    %eax,%edx
  8012f3:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8012f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8012f9:	01 c8                	add    %ecx,%eax
  8012fb:	8a 00                	mov    (%eax),%al
  8012fd:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  8012ff:	ff 45 fc             	incl   -0x4(%ebp)
  801302:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801305:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801308:	7c e1                	jl     8012eb <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  80130a:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801311:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801318:	eb 1f                	jmp    801339 <strcconcat+0x80>
		final[s++] = str2[i] ;
  80131a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80131d:	8d 50 01             	lea    0x1(%eax),%edx
  801320:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801323:	89 c2                	mov    %eax,%edx
  801325:	8b 45 10             	mov    0x10(%ebp),%eax
  801328:	01 c2                	add    %eax,%edx
  80132a:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80132d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801330:	01 c8                	add    %ecx,%eax
  801332:	8a 00                	mov    (%eax),%al
  801334:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801336:	ff 45 f8             	incl   -0x8(%ebp)
  801339:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80133c:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80133f:	7c d9                	jl     80131a <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801341:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801344:	8b 45 10             	mov    0x10(%ebp),%eax
  801347:	01 d0                	add    %edx,%eax
  801349:	c6 00 00             	movb   $0x0,(%eax)
}
  80134c:	90                   	nop
  80134d:	c9                   	leave  
  80134e:	c3                   	ret    

0080134f <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  80134f:	55                   	push   %ebp
  801350:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801352:	8b 45 14             	mov    0x14(%ebp),%eax
  801355:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  80135b:	8b 45 14             	mov    0x14(%ebp),%eax
  80135e:	8b 00                	mov    (%eax),%eax
  801360:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801367:	8b 45 10             	mov    0x10(%ebp),%eax
  80136a:	01 d0                	add    %edx,%eax
  80136c:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801372:	eb 0c                	jmp    801380 <strsplit+0x31>
			*string++ = 0;
  801374:	8b 45 08             	mov    0x8(%ebp),%eax
  801377:	8d 50 01             	lea    0x1(%eax),%edx
  80137a:	89 55 08             	mov    %edx,0x8(%ebp)
  80137d:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801380:	8b 45 08             	mov    0x8(%ebp),%eax
  801383:	8a 00                	mov    (%eax),%al
  801385:	84 c0                	test   %al,%al
  801387:	74 18                	je     8013a1 <strsplit+0x52>
  801389:	8b 45 08             	mov    0x8(%ebp),%eax
  80138c:	8a 00                	mov    (%eax),%al
  80138e:	0f be c0             	movsbl %al,%eax
  801391:	50                   	push   %eax
  801392:	ff 75 0c             	pushl  0xc(%ebp)
  801395:	e8 83 fa ff ff       	call   800e1d <strchr>
  80139a:	83 c4 08             	add    $0x8,%esp
  80139d:	85 c0                	test   %eax,%eax
  80139f:	75 d3                	jne    801374 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  8013a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8013a4:	8a 00                	mov    (%eax),%al
  8013a6:	84 c0                	test   %al,%al
  8013a8:	74 5a                	je     801404 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  8013aa:	8b 45 14             	mov    0x14(%ebp),%eax
  8013ad:	8b 00                	mov    (%eax),%eax
  8013af:	83 f8 0f             	cmp    $0xf,%eax
  8013b2:	75 07                	jne    8013bb <strsplit+0x6c>
		{
			return 0;
  8013b4:	b8 00 00 00 00       	mov    $0x0,%eax
  8013b9:	eb 66                	jmp    801421 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  8013bb:	8b 45 14             	mov    0x14(%ebp),%eax
  8013be:	8b 00                	mov    (%eax),%eax
  8013c0:	8d 48 01             	lea    0x1(%eax),%ecx
  8013c3:	8b 55 14             	mov    0x14(%ebp),%edx
  8013c6:	89 0a                	mov    %ecx,(%edx)
  8013c8:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8013cf:	8b 45 10             	mov    0x10(%ebp),%eax
  8013d2:	01 c2                	add    %eax,%edx
  8013d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8013d7:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  8013d9:	eb 03                	jmp    8013de <strsplit+0x8f>
			string++;
  8013db:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  8013de:	8b 45 08             	mov    0x8(%ebp),%eax
  8013e1:	8a 00                	mov    (%eax),%al
  8013e3:	84 c0                	test   %al,%al
  8013e5:	74 8b                	je     801372 <strsplit+0x23>
  8013e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8013ea:	8a 00                	mov    (%eax),%al
  8013ec:	0f be c0             	movsbl %al,%eax
  8013ef:	50                   	push   %eax
  8013f0:	ff 75 0c             	pushl  0xc(%ebp)
  8013f3:	e8 25 fa ff ff       	call   800e1d <strchr>
  8013f8:	83 c4 08             	add    $0x8,%esp
  8013fb:	85 c0                	test   %eax,%eax
  8013fd:	74 dc                	je     8013db <strsplit+0x8c>
			string++;
	}
  8013ff:	e9 6e ff ff ff       	jmp    801372 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801404:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801405:	8b 45 14             	mov    0x14(%ebp),%eax
  801408:	8b 00                	mov    (%eax),%eax
  80140a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801411:	8b 45 10             	mov    0x10(%ebp),%eax
  801414:	01 d0                	add    %edx,%eax
  801416:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  80141c:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801421:	c9                   	leave  
  801422:	c3                   	ret    

00801423 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801423:	55                   	push   %ebp
  801424:	89 e5                	mov    %esp,%ebp
  801426:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801429:	8b 45 08             	mov    0x8(%ebp),%eax
  80142c:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  80142f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801436:	eb 4a                	jmp    801482 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801438:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80143b:	8b 45 08             	mov    0x8(%ebp),%eax
  80143e:	01 c2                	add    %eax,%edx
  801440:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801443:	8b 45 0c             	mov    0xc(%ebp),%eax
  801446:	01 c8                	add    %ecx,%eax
  801448:	8a 00                	mov    (%eax),%al
  80144a:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  80144c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80144f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801452:	01 d0                	add    %edx,%eax
  801454:	8a 00                	mov    (%eax),%al
  801456:	3c 40                	cmp    $0x40,%al
  801458:	7e 25                	jle    80147f <str2lower+0x5c>
  80145a:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80145d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801460:	01 d0                	add    %edx,%eax
  801462:	8a 00                	mov    (%eax),%al
  801464:	3c 5a                	cmp    $0x5a,%al
  801466:	7f 17                	jg     80147f <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801468:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80146b:	8b 45 08             	mov    0x8(%ebp),%eax
  80146e:	01 d0                	add    %edx,%eax
  801470:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801473:	8b 55 08             	mov    0x8(%ebp),%edx
  801476:	01 ca                	add    %ecx,%edx
  801478:	8a 12                	mov    (%edx),%dl
  80147a:	83 c2 20             	add    $0x20,%edx
  80147d:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  80147f:	ff 45 fc             	incl   -0x4(%ebp)
  801482:	ff 75 0c             	pushl  0xc(%ebp)
  801485:	e8 01 f8 ff ff       	call   800c8b <strlen>
  80148a:	83 c4 04             	add    $0x4,%esp
  80148d:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801490:	7f a6                	jg     801438 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801492:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801495:	c9                   	leave  
  801496:	c3                   	ret    

00801497 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801497:	55                   	push   %ebp
  801498:	89 e5                	mov    %esp,%ebp
  80149a:	57                   	push   %edi
  80149b:	56                   	push   %esi
  80149c:	53                   	push   %ebx
  80149d:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8014a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8014a3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8014a6:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8014a9:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8014ac:	8b 7d 18             	mov    0x18(%ebp),%edi
  8014af:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8014b2:	cd 30                	int    $0x30
  8014b4:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8014b7:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8014ba:	83 c4 10             	add    $0x10,%esp
  8014bd:	5b                   	pop    %ebx
  8014be:	5e                   	pop    %esi
  8014bf:	5f                   	pop    %edi
  8014c0:	5d                   	pop    %ebp
  8014c1:	c3                   	ret    

008014c2 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  8014c2:	55                   	push   %ebp
  8014c3:	89 e5                	mov    %esp,%ebp
  8014c5:	83 ec 04             	sub    $0x4,%esp
  8014c8:	8b 45 10             	mov    0x10(%ebp),%eax
  8014cb:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  8014ce:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8014d1:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8014d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8014d8:	6a 00                	push   $0x0
  8014da:	51                   	push   %ecx
  8014db:	52                   	push   %edx
  8014dc:	ff 75 0c             	pushl  0xc(%ebp)
  8014df:	50                   	push   %eax
  8014e0:	6a 00                	push   $0x0
  8014e2:	e8 b0 ff ff ff       	call   801497 <syscall>
  8014e7:	83 c4 18             	add    $0x18,%esp
}
  8014ea:	90                   	nop
  8014eb:	c9                   	leave  
  8014ec:	c3                   	ret    

008014ed <sys_cgetc>:

int
sys_cgetc(void)
{
  8014ed:	55                   	push   %ebp
  8014ee:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8014f0:	6a 00                	push   $0x0
  8014f2:	6a 00                	push   $0x0
  8014f4:	6a 00                	push   $0x0
  8014f6:	6a 00                	push   $0x0
  8014f8:	6a 00                	push   $0x0
  8014fa:	6a 02                	push   $0x2
  8014fc:	e8 96 ff ff ff       	call   801497 <syscall>
  801501:	83 c4 18             	add    $0x18,%esp
}
  801504:	c9                   	leave  
  801505:	c3                   	ret    

00801506 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801506:	55                   	push   %ebp
  801507:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801509:	6a 00                	push   $0x0
  80150b:	6a 00                	push   $0x0
  80150d:	6a 00                	push   $0x0
  80150f:	6a 00                	push   $0x0
  801511:	6a 00                	push   $0x0
  801513:	6a 03                	push   $0x3
  801515:	e8 7d ff ff ff       	call   801497 <syscall>
  80151a:	83 c4 18             	add    $0x18,%esp
}
  80151d:	90                   	nop
  80151e:	c9                   	leave  
  80151f:	c3                   	ret    

00801520 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801520:	55                   	push   %ebp
  801521:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801523:	6a 00                	push   $0x0
  801525:	6a 00                	push   $0x0
  801527:	6a 00                	push   $0x0
  801529:	6a 00                	push   $0x0
  80152b:	6a 00                	push   $0x0
  80152d:	6a 04                	push   $0x4
  80152f:	e8 63 ff ff ff       	call   801497 <syscall>
  801534:	83 c4 18             	add    $0x18,%esp
}
  801537:	90                   	nop
  801538:	c9                   	leave  
  801539:	c3                   	ret    

0080153a <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  80153a:	55                   	push   %ebp
  80153b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  80153d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801540:	8b 45 08             	mov    0x8(%ebp),%eax
  801543:	6a 00                	push   $0x0
  801545:	6a 00                	push   $0x0
  801547:	6a 00                	push   $0x0
  801549:	52                   	push   %edx
  80154a:	50                   	push   %eax
  80154b:	6a 08                	push   $0x8
  80154d:	e8 45 ff ff ff       	call   801497 <syscall>
  801552:	83 c4 18             	add    $0x18,%esp
}
  801555:	c9                   	leave  
  801556:	c3                   	ret    

00801557 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801557:	55                   	push   %ebp
  801558:	89 e5                	mov    %esp,%ebp
  80155a:	56                   	push   %esi
  80155b:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  80155c:	8b 75 18             	mov    0x18(%ebp),%esi
  80155f:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801562:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801565:	8b 55 0c             	mov    0xc(%ebp),%edx
  801568:	8b 45 08             	mov    0x8(%ebp),%eax
  80156b:	56                   	push   %esi
  80156c:	53                   	push   %ebx
  80156d:	51                   	push   %ecx
  80156e:	52                   	push   %edx
  80156f:	50                   	push   %eax
  801570:	6a 09                	push   $0x9
  801572:	e8 20 ff ff ff       	call   801497 <syscall>
  801577:	83 c4 18             	add    $0x18,%esp
}
  80157a:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80157d:	5b                   	pop    %ebx
  80157e:	5e                   	pop    %esi
  80157f:	5d                   	pop    %ebp
  801580:	c3                   	ret    

00801581 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801581:	55                   	push   %ebp
  801582:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801584:	6a 00                	push   $0x0
  801586:	6a 00                	push   $0x0
  801588:	6a 00                	push   $0x0
  80158a:	6a 00                	push   $0x0
  80158c:	ff 75 08             	pushl  0x8(%ebp)
  80158f:	6a 0a                	push   $0xa
  801591:	e8 01 ff ff ff       	call   801497 <syscall>
  801596:	83 c4 18             	add    $0x18,%esp
}
  801599:	c9                   	leave  
  80159a:	c3                   	ret    

0080159b <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  80159b:	55                   	push   %ebp
  80159c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  80159e:	6a 00                	push   $0x0
  8015a0:	6a 00                	push   $0x0
  8015a2:	6a 00                	push   $0x0
  8015a4:	ff 75 0c             	pushl  0xc(%ebp)
  8015a7:	ff 75 08             	pushl  0x8(%ebp)
  8015aa:	6a 0b                	push   $0xb
  8015ac:	e8 e6 fe ff ff       	call   801497 <syscall>
  8015b1:	83 c4 18             	add    $0x18,%esp
}
  8015b4:	c9                   	leave  
  8015b5:	c3                   	ret    

008015b6 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8015b6:	55                   	push   %ebp
  8015b7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8015b9:	6a 00                	push   $0x0
  8015bb:	6a 00                	push   $0x0
  8015bd:	6a 00                	push   $0x0
  8015bf:	6a 00                	push   $0x0
  8015c1:	6a 00                	push   $0x0
  8015c3:	6a 0c                	push   $0xc
  8015c5:	e8 cd fe ff ff       	call   801497 <syscall>
  8015ca:	83 c4 18             	add    $0x18,%esp
}
  8015cd:	c9                   	leave  
  8015ce:	c3                   	ret    

008015cf <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8015cf:	55                   	push   %ebp
  8015d0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8015d2:	6a 00                	push   $0x0
  8015d4:	6a 00                	push   $0x0
  8015d6:	6a 00                	push   $0x0
  8015d8:	6a 00                	push   $0x0
  8015da:	6a 00                	push   $0x0
  8015dc:	6a 0d                	push   $0xd
  8015de:	e8 b4 fe ff ff       	call   801497 <syscall>
  8015e3:	83 c4 18             	add    $0x18,%esp
}
  8015e6:	c9                   	leave  
  8015e7:	c3                   	ret    

008015e8 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  8015e8:	55                   	push   %ebp
  8015e9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  8015eb:	6a 00                	push   $0x0
  8015ed:	6a 00                	push   $0x0
  8015ef:	6a 00                	push   $0x0
  8015f1:	6a 00                	push   $0x0
  8015f3:	6a 00                	push   $0x0
  8015f5:	6a 0e                	push   $0xe
  8015f7:	e8 9b fe ff ff       	call   801497 <syscall>
  8015fc:	83 c4 18             	add    $0x18,%esp
}
  8015ff:	c9                   	leave  
  801600:	c3                   	ret    

00801601 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801601:	55                   	push   %ebp
  801602:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801604:	6a 00                	push   $0x0
  801606:	6a 00                	push   $0x0
  801608:	6a 00                	push   $0x0
  80160a:	6a 00                	push   $0x0
  80160c:	6a 00                	push   $0x0
  80160e:	6a 0f                	push   $0xf
  801610:	e8 82 fe ff ff       	call   801497 <syscall>
  801615:	83 c4 18             	add    $0x18,%esp
}
  801618:	c9                   	leave  
  801619:	c3                   	ret    

0080161a <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  80161a:	55                   	push   %ebp
  80161b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  80161d:	6a 00                	push   $0x0
  80161f:	6a 00                	push   $0x0
  801621:	6a 00                	push   $0x0
  801623:	6a 00                	push   $0x0
  801625:	ff 75 08             	pushl  0x8(%ebp)
  801628:	6a 10                	push   $0x10
  80162a:	e8 68 fe ff ff       	call   801497 <syscall>
  80162f:	83 c4 18             	add    $0x18,%esp
}
  801632:	c9                   	leave  
  801633:	c3                   	ret    

00801634 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801634:	55                   	push   %ebp
  801635:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801637:	6a 00                	push   $0x0
  801639:	6a 00                	push   $0x0
  80163b:	6a 00                	push   $0x0
  80163d:	6a 00                	push   $0x0
  80163f:	6a 00                	push   $0x0
  801641:	6a 11                	push   $0x11
  801643:	e8 4f fe ff ff       	call   801497 <syscall>
  801648:	83 c4 18             	add    $0x18,%esp
}
  80164b:	90                   	nop
  80164c:	c9                   	leave  
  80164d:	c3                   	ret    

0080164e <sys_cputc>:

void
sys_cputc(const char c)
{
  80164e:	55                   	push   %ebp
  80164f:	89 e5                	mov    %esp,%ebp
  801651:	83 ec 04             	sub    $0x4,%esp
  801654:	8b 45 08             	mov    0x8(%ebp),%eax
  801657:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  80165a:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80165e:	6a 00                	push   $0x0
  801660:	6a 00                	push   $0x0
  801662:	6a 00                	push   $0x0
  801664:	6a 00                	push   $0x0
  801666:	50                   	push   %eax
  801667:	6a 01                	push   $0x1
  801669:	e8 29 fe ff ff       	call   801497 <syscall>
  80166e:	83 c4 18             	add    $0x18,%esp
}
  801671:	90                   	nop
  801672:	c9                   	leave  
  801673:	c3                   	ret    

00801674 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801674:	55                   	push   %ebp
  801675:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801677:	6a 00                	push   $0x0
  801679:	6a 00                	push   $0x0
  80167b:	6a 00                	push   $0x0
  80167d:	6a 00                	push   $0x0
  80167f:	6a 00                	push   $0x0
  801681:	6a 14                	push   $0x14
  801683:	e8 0f fe ff ff       	call   801497 <syscall>
  801688:	83 c4 18             	add    $0x18,%esp
}
  80168b:	90                   	nop
  80168c:	c9                   	leave  
  80168d:	c3                   	ret    

0080168e <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  80168e:	55                   	push   %ebp
  80168f:	89 e5                	mov    %esp,%ebp
  801691:	83 ec 04             	sub    $0x4,%esp
  801694:	8b 45 10             	mov    0x10(%ebp),%eax
  801697:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  80169a:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80169d:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8016a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8016a4:	6a 00                	push   $0x0
  8016a6:	51                   	push   %ecx
  8016a7:	52                   	push   %edx
  8016a8:	ff 75 0c             	pushl  0xc(%ebp)
  8016ab:	50                   	push   %eax
  8016ac:	6a 15                	push   $0x15
  8016ae:	e8 e4 fd ff ff       	call   801497 <syscall>
  8016b3:	83 c4 18             	add    $0x18,%esp
}
  8016b6:	c9                   	leave  
  8016b7:	c3                   	ret    

008016b8 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8016b8:	55                   	push   %ebp
  8016b9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8016bb:	8b 55 10             	mov    0x10(%ebp),%edx
  8016be:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016c1:	6a 00                	push   $0x0
  8016c3:	6a 00                	push   $0x0
  8016c5:	52                   	push   %edx
  8016c6:	50                   	push   %eax
  8016c7:	ff 75 08             	pushl  0x8(%ebp)
  8016ca:	6a 16                	push   $0x16
  8016cc:	e8 c6 fd ff ff       	call   801497 <syscall>
  8016d1:	83 c4 18             	add    $0x18,%esp
}
  8016d4:	c9                   	leave  
  8016d5:	c3                   	ret    

008016d6 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8016d6:	55                   	push   %ebp
  8016d7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8016d9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8016df:	6a 00                	push   $0x0
  8016e1:	6a 00                	push   $0x0
  8016e3:	6a 00                	push   $0x0
  8016e5:	52                   	push   %edx
  8016e6:	50                   	push   %eax
  8016e7:	6a 17                	push   $0x17
  8016e9:	e8 a9 fd ff ff       	call   801497 <syscall>
  8016ee:	83 c4 18             	add    $0x18,%esp
}
  8016f1:	c9                   	leave  
  8016f2:	c3                   	ret    

008016f3 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  8016f3:	55                   	push   %ebp
  8016f4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8016f6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8016fc:	6a 00                	push   $0x0
  8016fe:	6a 00                	push   $0x0
  801700:	6a 00                	push   $0x0
  801702:	52                   	push   %edx
  801703:	50                   	push   %eax
  801704:	6a 18                	push   $0x18
  801706:	e8 8c fd ff ff       	call   801497 <syscall>
  80170b:	83 c4 18             	add    $0x18,%esp
}
  80170e:	c9                   	leave  
  80170f:	c3                   	ret    

00801710 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801710:	55                   	push   %ebp
  801711:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801713:	8b 45 08             	mov    0x8(%ebp),%eax
  801716:	6a 00                	push   $0x0
  801718:	ff 75 14             	pushl  0x14(%ebp)
  80171b:	ff 75 10             	pushl  0x10(%ebp)
  80171e:	ff 75 0c             	pushl  0xc(%ebp)
  801721:	50                   	push   %eax
  801722:	6a 19                	push   $0x19
  801724:	e8 6e fd ff ff       	call   801497 <syscall>
  801729:	83 c4 18             	add    $0x18,%esp
}
  80172c:	c9                   	leave  
  80172d:	c3                   	ret    

0080172e <sys_run_env>:

void sys_run_env(int32 envId)
{
  80172e:	55                   	push   %ebp
  80172f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801731:	8b 45 08             	mov    0x8(%ebp),%eax
  801734:	6a 00                	push   $0x0
  801736:	6a 00                	push   $0x0
  801738:	6a 00                	push   $0x0
  80173a:	6a 00                	push   $0x0
  80173c:	50                   	push   %eax
  80173d:	6a 1a                	push   $0x1a
  80173f:	e8 53 fd ff ff       	call   801497 <syscall>
  801744:	83 c4 18             	add    $0x18,%esp
}
  801747:	90                   	nop
  801748:	c9                   	leave  
  801749:	c3                   	ret    

0080174a <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  80174a:	55                   	push   %ebp
  80174b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  80174d:	8b 45 08             	mov    0x8(%ebp),%eax
  801750:	6a 00                	push   $0x0
  801752:	6a 00                	push   $0x0
  801754:	6a 00                	push   $0x0
  801756:	6a 00                	push   $0x0
  801758:	50                   	push   %eax
  801759:	6a 1b                	push   $0x1b
  80175b:	e8 37 fd ff ff       	call   801497 <syscall>
  801760:	83 c4 18             	add    $0x18,%esp
}
  801763:	c9                   	leave  
  801764:	c3                   	ret    

00801765 <sys_getenvid>:

int32 sys_getenvid(void)
{
  801765:	55                   	push   %ebp
  801766:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  801768:	6a 00                	push   $0x0
  80176a:	6a 00                	push   $0x0
  80176c:	6a 00                	push   $0x0
  80176e:	6a 00                	push   $0x0
  801770:	6a 00                	push   $0x0
  801772:	6a 05                	push   $0x5
  801774:	e8 1e fd ff ff       	call   801497 <syscall>
  801779:	83 c4 18             	add    $0x18,%esp
}
  80177c:	c9                   	leave  
  80177d:	c3                   	ret    

0080177e <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  80177e:	55                   	push   %ebp
  80177f:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801781:	6a 00                	push   $0x0
  801783:	6a 00                	push   $0x0
  801785:	6a 00                	push   $0x0
  801787:	6a 00                	push   $0x0
  801789:	6a 00                	push   $0x0
  80178b:	6a 06                	push   $0x6
  80178d:	e8 05 fd ff ff       	call   801497 <syscall>
  801792:	83 c4 18             	add    $0x18,%esp
}
  801795:	c9                   	leave  
  801796:	c3                   	ret    

00801797 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801797:	55                   	push   %ebp
  801798:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  80179a:	6a 00                	push   $0x0
  80179c:	6a 00                	push   $0x0
  80179e:	6a 00                	push   $0x0
  8017a0:	6a 00                	push   $0x0
  8017a2:	6a 00                	push   $0x0
  8017a4:	6a 07                	push   $0x7
  8017a6:	e8 ec fc ff ff       	call   801497 <syscall>
  8017ab:	83 c4 18             	add    $0x18,%esp
}
  8017ae:	c9                   	leave  
  8017af:	c3                   	ret    

008017b0 <sys_exit_env>:


void sys_exit_env(void)
{
  8017b0:	55                   	push   %ebp
  8017b1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8017b3:	6a 00                	push   $0x0
  8017b5:	6a 00                	push   $0x0
  8017b7:	6a 00                	push   $0x0
  8017b9:	6a 00                	push   $0x0
  8017bb:	6a 00                	push   $0x0
  8017bd:	6a 1c                	push   $0x1c
  8017bf:	e8 d3 fc ff ff       	call   801497 <syscall>
  8017c4:	83 c4 18             	add    $0x18,%esp
}
  8017c7:	90                   	nop
  8017c8:	c9                   	leave  
  8017c9:	c3                   	ret    

008017ca <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8017ca:	55                   	push   %ebp
  8017cb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8017cd:	6a 00                	push   $0x0
  8017cf:	6a 00                	push   $0x0
  8017d1:	ff 75 10             	pushl  0x10(%ebp)
  8017d4:	ff 75 0c             	pushl  0xc(%ebp)
  8017d7:	ff 75 08             	pushl  0x8(%ebp)
  8017da:	6a 13                	push   $0x13
  8017dc:	e8 b6 fc ff ff       	call   801497 <syscall>
  8017e1:	83 c4 18             	add    $0x18,%esp
	return ;
  8017e4:	90                   	nop
}
  8017e5:	c9                   	leave  
  8017e6:	c3                   	ret    

008017e7 <sys_rcr2>:
uint32 sys_rcr2()
{
  8017e7:	55                   	push   %ebp
  8017e8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8017ea:	6a 00                	push   $0x0
  8017ec:	6a 00                	push   $0x0
  8017ee:	6a 00                	push   $0x0
  8017f0:	6a 00                	push   $0x0
  8017f2:	6a 00                	push   $0x0
  8017f4:	6a 1e                	push   $0x1e
  8017f6:	e8 9c fc ff ff       	call   801497 <syscall>
  8017fb:	83 c4 18             	add    $0x18,%esp
}
  8017fe:	c9                   	leave  
  8017ff:	c3                   	ret    

00801800 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801800:	55                   	push   %ebp
  801801:	89 e5                	mov    %esp,%ebp
  801803:	83 ec 04             	sub    $0x4,%esp
  801806:	8b 45 08             	mov    0x8(%ebp),%eax
  801809:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  80180c:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801810:	6a 00                	push   $0x0
  801812:	6a 00                	push   $0x0
  801814:	6a 00                	push   $0x0
  801816:	6a 00                	push   $0x0
  801818:	50                   	push   %eax
  801819:	6a 1f                	push   $0x1f
  80181b:	e8 77 fc ff ff       	call   801497 <syscall>
  801820:	83 c4 18             	add    $0x18,%esp
	return ;
  801823:	90                   	nop
}
  801824:	c9                   	leave  
  801825:	c3                   	ret    

00801826 <rsttst>:
void rsttst()
{
  801826:	55                   	push   %ebp
  801827:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801829:	6a 00                	push   $0x0
  80182b:	6a 00                	push   $0x0
  80182d:	6a 00                	push   $0x0
  80182f:	6a 00                	push   $0x0
  801831:	6a 00                	push   $0x0
  801833:	6a 21                	push   $0x21
  801835:	e8 5d fc ff ff       	call   801497 <syscall>
  80183a:	83 c4 18             	add    $0x18,%esp
	return ;
  80183d:	90                   	nop
}
  80183e:	c9                   	leave  
  80183f:	c3                   	ret    

00801840 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801840:	55                   	push   %ebp
  801841:	89 e5                	mov    %esp,%ebp
  801843:	83 ec 04             	sub    $0x4,%esp
  801846:	8b 45 14             	mov    0x14(%ebp),%eax
  801849:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  80184c:	8b 55 18             	mov    0x18(%ebp),%edx
  80184f:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801853:	52                   	push   %edx
  801854:	50                   	push   %eax
  801855:	ff 75 10             	pushl  0x10(%ebp)
  801858:	ff 75 0c             	pushl  0xc(%ebp)
  80185b:	ff 75 08             	pushl  0x8(%ebp)
  80185e:	6a 20                	push   $0x20
  801860:	e8 32 fc ff ff       	call   801497 <syscall>
  801865:	83 c4 18             	add    $0x18,%esp
	return ;
  801868:	90                   	nop
}
  801869:	c9                   	leave  
  80186a:	c3                   	ret    

0080186b <chktst>:
void chktst(uint32 n)
{
  80186b:	55                   	push   %ebp
  80186c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  80186e:	6a 00                	push   $0x0
  801870:	6a 00                	push   $0x0
  801872:	6a 00                	push   $0x0
  801874:	6a 00                	push   $0x0
  801876:	ff 75 08             	pushl  0x8(%ebp)
  801879:	6a 22                	push   $0x22
  80187b:	e8 17 fc ff ff       	call   801497 <syscall>
  801880:	83 c4 18             	add    $0x18,%esp
	return ;
  801883:	90                   	nop
}
  801884:	c9                   	leave  
  801885:	c3                   	ret    

00801886 <inctst>:

void inctst()
{
  801886:	55                   	push   %ebp
  801887:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801889:	6a 00                	push   $0x0
  80188b:	6a 00                	push   $0x0
  80188d:	6a 00                	push   $0x0
  80188f:	6a 00                	push   $0x0
  801891:	6a 00                	push   $0x0
  801893:	6a 23                	push   $0x23
  801895:	e8 fd fb ff ff       	call   801497 <syscall>
  80189a:	83 c4 18             	add    $0x18,%esp
	return ;
  80189d:	90                   	nop
}
  80189e:	c9                   	leave  
  80189f:	c3                   	ret    

008018a0 <gettst>:
uint32 gettst()
{
  8018a0:	55                   	push   %ebp
  8018a1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  8018a3:	6a 00                	push   $0x0
  8018a5:	6a 00                	push   $0x0
  8018a7:	6a 00                	push   $0x0
  8018a9:	6a 00                	push   $0x0
  8018ab:	6a 00                	push   $0x0
  8018ad:	6a 24                	push   $0x24
  8018af:	e8 e3 fb ff ff       	call   801497 <syscall>
  8018b4:	83 c4 18             	add    $0x18,%esp
}
  8018b7:	c9                   	leave  
  8018b8:	c3                   	ret    

008018b9 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  8018b9:	55                   	push   %ebp
  8018ba:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  8018bc:	6a 00                	push   $0x0
  8018be:	6a 00                	push   $0x0
  8018c0:	6a 00                	push   $0x0
  8018c2:	6a 00                	push   $0x0
  8018c4:	6a 00                	push   $0x0
  8018c6:	6a 25                	push   $0x25
  8018c8:	e8 ca fb ff ff       	call   801497 <syscall>
  8018cd:	83 c4 18             	add    $0x18,%esp
  8018d0:	a3 48 30 80 00       	mov    %eax,0x803048
	return uheapPlaceStrategy ;
  8018d5:	a1 48 30 80 00       	mov    0x803048,%eax
}
  8018da:	c9                   	leave  
  8018db:	c3                   	ret    

008018dc <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  8018dc:	55                   	push   %ebp
  8018dd:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8018df:	8b 45 08             	mov    0x8(%ebp),%eax
  8018e2:	a3 48 30 80 00       	mov    %eax,0x803048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8018e7:	6a 00                	push   $0x0
  8018e9:	6a 00                	push   $0x0
  8018eb:	6a 00                	push   $0x0
  8018ed:	6a 00                	push   $0x0
  8018ef:	ff 75 08             	pushl  0x8(%ebp)
  8018f2:	6a 26                	push   $0x26
  8018f4:	e8 9e fb ff ff       	call   801497 <syscall>
  8018f9:	83 c4 18             	add    $0x18,%esp
	return ;
  8018fc:	90                   	nop
}
  8018fd:	c9                   	leave  
  8018fe:	c3                   	ret    

008018ff <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8018ff:	55                   	push   %ebp
  801900:	89 e5                	mov    %esp,%ebp
  801902:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801903:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801906:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801909:	8b 55 0c             	mov    0xc(%ebp),%edx
  80190c:	8b 45 08             	mov    0x8(%ebp),%eax
  80190f:	6a 00                	push   $0x0
  801911:	53                   	push   %ebx
  801912:	51                   	push   %ecx
  801913:	52                   	push   %edx
  801914:	50                   	push   %eax
  801915:	6a 27                	push   $0x27
  801917:	e8 7b fb ff ff       	call   801497 <syscall>
  80191c:	83 c4 18             	add    $0x18,%esp
}
  80191f:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801922:	c9                   	leave  
  801923:	c3                   	ret    

00801924 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801924:	55                   	push   %ebp
  801925:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801927:	8b 55 0c             	mov    0xc(%ebp),%edx
  80192a:	8b 45 08             	mov    0x8(%ebp),%eax
  80192d:	6a 00                	push   $0x0
  80192f:	6a 00                	push   $0x0
  801931:	6a 00                	push   $0x0
  801933:	52                   	push   %edx
  801934:	50                   	push   %eax
  801935:	6a 28                	push   $0x28
  801937:	e8 5b fb ff ff       	call   801497 <syscall>
  80193c:	83 c4 18             	add    $0x18,%esp
}
  80193f:	c9                   	leave  
  801940:	c3                   	ret    

00801941 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801941:	55                   	push   %ebp
  801942:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801944:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801947:	8b 55 0c             	mov    0xc(%ebp),%edx
  80194a:	8b 45 08             	mov    0x8(%ebp),%eax
  80194d:	6a 00                	push   $0x0
  80194f:	51                   	push   %ecx
  801950:	ff 75 10             	pushl  0x10(%ebp)
  801953:	52                   	push   %edx
  801954:	50                   	push   %eax
  801955:	6a 29                	push   $0x29
  801957:	e8 3b fb ff ff       	call   801497 <syscall>
  80195c:	83 c4 18             	add    $0x18,%esp
}
  80195f:	c9                   	leave  
  801960:	c3                   	ret    

00801961 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801961:	55                   	push   %ebp
  801962:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801964:	6a 00                	push   $0x0
  801966:	6a 00                	push   $0x0
  801968:	ff 75 10             	pushl  0x10(%ebp)
  80196b:	ff 75 0c             	pushl  0xc(%ebp)
  80196e:	ff 75 08             	pushl  0x8(%ebp)
  801971:	6a 12                	push   $0x12
  801973:	e8 1f fb ff ff       	call   801497 <syscall>
  801978:	83 c4 18             	add    $0x18,%esp
	return ;
  80197b:	90                   	nop
}
  80197c:	c9                   	leave  
  80197d:	c3                   	ret    

0080197e <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  80197e:	55                   	push   %ebp
  80197f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801981:	8b 55 0c             	mov    0xc(%ebp),%edx
  801984:	8b 45 08             	mov    0x8(%ebp),%eax
  801987:	6a 00                	push   $0x0
  801989:	6a 00                	push   $0x0
  80198b:	6a 00                	push   $0x0
  80198d:	52                   	push   %edx
  80198e:	50                   	push   %eax
  80198f:	6a 2a                	push   $0x2a
  801991:	e8 01 fb ff ff       	call   801497 <syscall>
  801996:	83 c4 18             	add    $0x18,%esp
	return;
  801999:	90                   	nop
}
  80199a:	c9                   	leave  
  80199b:	c3                   	ret    

0080199c <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  80199c:	55                   	push   %ebp
  80199d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  80199f:	6a 00                	push   $0x0
  8019a1:	6a 00                	push   $0x0
  8019a3:	6a 00                	push   $0x0
  8019a5:	6a 00                	push   $0x0
  8019a7:	6a 00                	push   $0x0
  8019a9:	6a 2b                	push   $0x2b
  8019ab:	e8 e7 fa ff ff       	call   801497 <syscall>
  8019b0:	83 c4 18             	add    $0x18,%esp
}
  8019b3:	c9                   	leave  
  8019b4:	c3                   	ret    

008019b5 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  8019b5:	55                   	push   %ebp
  8019b6:	89 e5                	mov    %esp,%ebp
  8019b8:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  8019bb:	83 ec 04             	sub    $0x4,%esp
  8019be:	68 48 24 80 00       	push   $0x802448
  8019c3:	68 0a 01 00 00       	push   $0x10a
  8019c8:	68 58 24 80 00       	push   $0x802458
  8019cd:	e8 12 e9 ff ff       	call   8002e4 <_panic>

008019d2 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  8019d2:	55                   	push   %ebp
  8019d3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  8019d5:	6a 00                	push   $0x0
  8019d7:	6a 00                	push   $0x0
  8019d9:	6a 00                	push   $0x0
  8019db:	ff 75 0c             	pushl  0xc(%ebp)
  8019de:	ff 75 08             	pushl  0x8(%ebp)
  8019e1:	6a 33                	push   $0x33
  8019e3:	e8 af fa ff ff       	call   801497 <syscall>
  8019e8:	83 c4 18             	add    $0x18,%esp
	return;
  8019eb:	90                   	nop
}
  8019ec:	c9                   	leave  
  8019ed:	c3                   	ret    

008019ee <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  8019ee:	55                   	push   %ebp
  8019ef:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  8019f1:	6a 00                	push   $0x0
  8019f3:	6a 00                	push   $0x0
  8019f5:	6a 00                	push   $0x0
  8019f7:	ff 75 0c             	pushl  0xc(%ebp)
  8019fa:	ff 75 08             	pushl  0x8(%ebp)
  8019fd:	6a 34                	push   $0x34
  8019ff:	e8 93 fa ff ff       	call   801497 <syscall>
  801a04:	83 c4 18             	add    $0x18,%esp
	return ;
  801a07:	90                   	nop
}
  801a08:	c9                   	leave  
  801a09:	c3                   	ret    
  801a0a:	66 90                	xchg   %ax,%ax

00801a0c <__udivdi3>:
  801a0c:	55                   	push   %ebp
  801a0d:	57                   	push   %edi
  801a0e:	56                   	push   %esi
  801a0f:	53                   	push   %ebx
  801a10:	83 ec 1c             	sub    $0x1c,%esp
  801a13:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801a17:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801a1b:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801a1f:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801a23:	89 ca                	mov    %ecx,%edx
  801a25:	89 f8                	mov    %edi,%eax
  801a27:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801a2b:	85 f6                	test   %esi,%esi
  801a2d:	75 2d                	jne    801a5c <__udivdi3+0x50>
  801a2f:	39 cf                	cmp    %ecx,%edi
  801a31:	77 65                	ja     801a98 <__udivdi3+0x8c>
  801a33:	89 fd                	mov    %edi,%ebp
  801a35:	85 ff                	test   %edi,%edi
  801a37:	75 0b                	jne    801a44 <__udivdi3+0x38>
  801a39:	b8 01 00 00 00       	mov    $0x1,%eax
  801a3e:	31 d2                	xor    %edx,%edx
  801a40:	f7 f7                	div    %edi
  801a42:	89 c5                	mov    %eax,%ebp
  801a44:	31 d2                	xor    %edx,%edx
  801a46:	89 c8                	mov    %ecx,%eax
  801a48:	f7 f5                	div    %ebp
  801a4a:	89 c1                	mov    %eax,%ecx
  801a4c:	89 d8                	mov    %ebx,%eax
  801a4e:	f7 f5                	div    %ebp
  801a50:	89 cf                	mov    %ecx,%edi
  801a52:	89 fa                	mov    %edi,%edx
  801a54:	83 c4 1c             	add    $0x1c,%esp
  801a57:	5b                   	pop    %ebx
  801a58:	5e                   	pop    %esi
  801a59:	5f                   	pop    %edi
  801a5a:	5d                   	pop    %ebp
  801a5b:	c3                   	ret    
  801a5c:	39 ce                	cmp    %ecx,%esi
  801a5e:	77 28                	ja     801a88 <__udivdi3+0x7c>
  801a60:	0f bd fe             	bsr    %esi,%edi
  801a63:	83 f7 1f             	xor    $0x1f,%edi
  801a66:	75 40                	jne    801aa8 <__udivdi3+0x9c>
  801a68:	39 ce                	cmp    %ecx,%esi
  801a6a:	72 0a                	jb     801a76 <__udivdi3+0x6a>
  801a6c:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801a70:	0f 87 9e 00 00 00    	ja     801b14 <__udivdi3+0x108>
  801a76:	b8 01 00 00 00       	mov    $0x1,%eax
  801a7b:	89 fa                	mov    %edi,%edx
  801a7d:	83 c4 1c             	add    $0x1c,%esp
  801a80:	5b                   	pop    %ebx
  801a81:	5e                   	pop    %esi
  801a82:	5f                   	pop    %edi
  801a83:	5d                   	pop    %ebp
  801a84:	c3                   	ret    
  801a85:	8d 76 00             	lea    0x0(%esi),%esi
  801a88:	31 ff                	xor    %edi,%edi
  801a8a:	31 c0                	xor    %eax,%eax
  801a8c:	89 fa                	mov    %edi,%edx
  801a8e:	83 c4 1c             	add    $0x1c,%esp
  801a91:	5b                   	pop    %ebx
  801a92:	5e                   	pop    %esi
  801a93:	5f                   	pop    %edi
  801a94:	5d                   	pop    %ebp
  801a95:	c3                   	ret    
  801a96:	66 90                	xchg   %ax,%ax
  801a98:	89 d8                	mov    %ebx,%eax
  801a9a:	f7 f7                	div    %edi
  801a9c:	31 ff                	xor    %edi,%edi
  801a9e:	89 fa                	mov    %edi,%edx
  801aa0:	83 c4 1c             	add    $0x1c,%esp
  801aa3:	5b                   	pop    %ebx
  801aa4:	5e                   	pop    %esi
  801aa5:	5f                   	pop    %edi
  801aa6:	5d                   	pop    %ebp
  801aa7:	c3                   	ret    
  801aa8:	bd 20 00 00 00       	mov    $0x20,%ebp
  801aad:	89 eb                	mov    %ebp,%ebx
  801aaf:	29 fb                	sub    %edi,%ebx
  801ab1:	89 f9                	mov    %edi,%ecx
  801ab3:	d3 e6                	shl    %cl,%esi
  801ab5:	89 c5                	mov    %eax,%ebp
  801ab7:	88 d9                	mov    %bl,%cl
  801ab9:	d3 ed                	shr    %cl,%ebp
  801abb:	89 e9                	mov    %ebp,%ecx
  801abd:	09 f1                	or     %esi,%ecx
  801abf:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801ac3:	89 f9                	mov    %edi,%ecx
  801ac5:	d3 e0                	shl    %cl,%eax
  801ac7:	89 c5                	mov    %eax,%ebp
  801ac9:	89 d6                	mov    %edx,%esi
  801acb:	88 d9                	mov    %bl,%cl
  801acd:	d3 ee                	shr    %cl,%esi
  801acf:	89 f9                	mov    %edi,%ecx
  801ad1:	d3 e2                	shl    %cl,%edx
  801ad3:	8b 44 24 08          	mov    0x8(%esp),%eax
  801ad7:	88 d9                	mov    %bl,%cl
  801ad9:	d3 e8                	shr    %cl,%eax
  801adb:	09 c2                	or     %eax,%edx
  801add:	89 d0                	mov    %edx,%eax
  801adf:	89 f2                	mov    %esi,%edx
  801ae1:	f7 74 24 0c          	divl   0xc(%esp)
  801ae5:	89 d6                	mov    %edx,%esi
  801ae7:	89 c3                	mov    %eax,%ebx
  801ae9:	f7 e5                	mul    %ebp
  801aeb:	39 d6                	cmp    %edx,%esi
  801aed:	72 19                	jb     801b08 <__udivdi3+0xfc>
  801aef:	74 0b                	je     801afc <__udivdi3+0xf0>
  801af1:	89 d8                	mov    %ebx,%eax
  801af3:	31 ff                	xor    %edi,%edi
  801af5:	e9 58 ff ff ff       	jmp    801a52 <__udivdi3+0x46>
  801afa:	66 90                	xchg   %ax,%ax
  801afc:	8b 54 24 08          	mov    0x8(%esp),%edx
  801b00:	89 f9                	mov    %edi,%ecx
  801b02:	d3 e2                	shl    %cl,%edx
  801b04:	39 c2                	cmp    %eax,%edx
  801b06:	73 e9                	jae    801af1 <__udivdi3+0xe5>
  801b08:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801b0b:	31 ff                	xor    %edi,%edi
  801b0d:	e9 40 ff ff ff       	jmp    801a52 <__udivdi3+0x46>
  801b12:	66 90                	xchg   %ax,%ax
  801b14:	31 c0                	xor    %eax,%eax
  801b16:	e9 37 ff ff ff       	jmp    801a52 <__udivdi3+0x46>
  801b1b:	90                   	nop

00801b1c <__umoddi3>:
  801b1c:	55                   	push   %ebp
  801b1d:	57                   	push   %edi
  801b1e:	56                   	push   %esi
  801b1f:	53                   	push   %ebx
  801b20:	83 ec 1c             	sub    $0x1c,%esp
  801b23:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801b27:	8b 74 24 34          	mov    0x34(%esp),%esi
  801b2b:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801b2f:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801b33:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801b37:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801b3b:	89 f3                	mov    %esi,%ebx
  801b3d:	89 fa                	mov    %edi,%edx
  801b3f:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801b43:	89 34 24             	mov    %esi,(%esp)
  801b46:	85 c0                	test   %eax,%eax
  801b48:	75 1a                	jne    801b64 <__umoddi3+0x48>
  801b4a:	39 f7                	cmp    %esi,%edi
  801b4c:	0f 86 a2 00 00 00    	jbe    801bf4 <__umoddi3+0xd8>
  801b52:	89 c8                	mov    %ecx,%eax
  801b54:	89 f2                	mov    %esi,%edx
  801b56:	f7 f7                	div    %edi
  801b58:	89 d0                	mov    %edx,%eax
  801b5a:	31 d2                	xor    %edx,%edx
  801b5c:	83 c4 1c             	add    $0x1c,%esp
  801b5f:	5b                   	pop    %ebx
  801b60:	5e                   	pop    %esi
  801b61:	5f                   	pop    %edi
  801b62:	5d                   	pop    %ebp
  801b63:	c3                   	ret    
  801b64:	39 f0                	cmp    %esi,%eax
  801b66:	0f 87 ac 00 00 00    	ja     801c18 <__umoddi3+0xfc>
  801b6c:	0f bd e8             	bsr    %eax,%ebp
  801b6f:	83 f5 1f             	xor    $0x1f,%ebp
  801b72:	0f 84 ac 00 00 00    	je     801c24 <__umoddi3+0x108>
  801b78:	bf 20 00 00 00       	mov    $0x20,%edi
  801b7d:	29 ef                	sub    %ebp,%edi
  801b7f:	89 fe                	mov    %edi,%esi
  801b81:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801b85:	89 e9                	mov    %ebp,%ecx
  801b87:	d3 e0                	shl    %cl,%eax
  801b89:	89 d7                	mov    %edx,%edi
  801b8b:	89 f1                	mov    %esi,%ecx
  801b8d:	d3 ef                	shr    %cl,%edi
  801b8f:	09 c7                	or     %eax,%edi
  801b91:	89 e9                	mov    %ebp,%ecx
  801b93:	d3 e2                	shl    %cl,%edx
  801b95:	89 14 24             	mov    %edx,(%esp)
  801b98:	89 d8                	mov    %ebx,%eax
  801b9a:	d3 e0                	shl    %cl,%eax
  801b9c:	89 c2                	mov    %eax,%edx
  801b9e:	8b 44 24 08          	mov    0x8(%esp),%eax
  801ba2:	d3 e0                	shl    %cl,%eax
  801ba4:	89 44 24 04          	mov    %eax,0x4(%esp)
  801ba8:	8b 44 24 08          	mov    0x8(%esp),%eax
  801bac:	89 f1                	mov    %esi,%ecx
  801bae:	d3 e8                	shr    %cl,%eax
  801bb0:	09 d0                	or     %edx,%eax
  801bb2:	d3 eb                	shr    %cl,%ebx
  801bb4:	89 da                	mov    %ebx,%edx
  801bb6:	f7 f7                	div    %edi
  801bb8:	89 d3                	mov    %edx,%ebx
  801bba:	f7 24 24             	mull   (%esp)
  801bbd:	89 c6                	mov    %eax,%esi
  801bbf:	89 d1                	mov    %edx,%ecx
  801bc1:	39 d3                	cmp    %edx,%ebx
  801bc3:	0f 82 87 00 00 00    	jb     801c50 <__umoddi3+0x134>
  801bc9:	0f 84 91 00 00 00    	je     801c60 <__umoddi3+0x144>
  801bcf:	8b 54 24 04          	mov    0x4(%esp),%edx
  801bd3:	29 f2                	sub    %esi,%edx
  801bd5:	19 cb                	sbb    %ecx,%ebx
  801bd7:	89 d8                	mov    %ebx,%eax
  801bd9:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801bdd:	d3 e0                	shl    %cl,%eax
  801bdf:	89 e9                	mov    %ebp,%ecx
  801be1:	d3 ea                	shr    %cl,%edx
  801be3:	09 d0                	or     %edx,%eax
  801be5:	89 e9                	mov    %ebp,%ecx
  801be7:	d3 eb                	shr    %cl,%ebx
  801be9:	89 da                	mov    %ebx,%edx
  801beb:	83 c4 1c             	add    $0x1c,%esp
  801bee:	5b                   	pop    %ebx
  801bef:	5e                   	pop    %esi
  801bf0:	5f                   	pop    %edi
  801bf1:	5d                   	pop    %ebp
  801bf2:	c3                   	ret    
  801bf3:	90                   	nop
  801bf4:	89 fd                	mov    %edi,%ebp
  801bf6:	85 ff                	test   %edi,%edi
  801bf8:	75 0b                	jne    801c05 <__umoddi3+0xe9>
  801bfa:	b8 01 00 00 00       	mov    $0x1,%eax
  801bff:	31 d2                	xor    %edx,%edx
  801c01:	f7 f7                	div    %edi
  801c03:	89 c5                	mov    %eax,%ebp
  801c05:	89 f0                	mov    %esi,%eax
  801c07:	31 d2                	xor    %edx,%edx
  801c09:	f7 f5                	div    %ebp
  801c0b:	89 c8                	mov    %ecx,%eax
  801c0d:	f7 f5                	div    %ebp
  801c0f:	89 d0                	mov    %edx,%eax
  801c11:	e9 44 ff ff ff       	jmp    801b5a <__umoddi3+0x3e>
  801c16:	66 90                	xchg   %ax,%ax
  801c18:	89 c8                	mov    %ecx,%eax
  801c1a:	89 f2                	mov    %esi,%edx
  801c1c:	83 c4 1c             	add    $0x1c,%esp
  801c1f:	5b                   	pop    %ebx
  801c20:	5e                   	pop    %esi
  801c21:	5f                   	pop    %edi
  801c22:	5d                   	pop    %ebp
  801c23:	c3                   	ret    
  801c24:	3b 04 24             	cmp    (%esp),%eax
  801c27:	72 06                	jb     801c2f <__umoddi3+0x113>
  801c29:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801c2d:	77 0f                	ja     801c3e <__umoddi3+0x122>
  801c2f:	89 f2                	mov    %esi,%edx
  801c31:	29 f9                	sub    %edi,%ecx
  801c33:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801c37:	89 14 24             	mov    %edx,(%esp)
  801c3a:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801c3e:	8b 44 24 04          	mov    0x4(%esp),%eax
  801c42:	8b 14 24             	mov    (%esp),%edx
  801c45:	83 c4 1c             	add    $0x1c,%esp
  801c48:	5b                   	pop    %ebx
  801c49:	5e                   	pop    %esi
  801c4a:	5f                   	pop    %edi
  801c4b:	5d                   	pop    %ebp
  801c4c:	c3                   	ret    
  801c4d:	8d 76 00             	lea    0x0(%esi),%esi
  801c50:	2b 04 24             	sub    (%esp),%eax
  801c53:	19 fa                	sbb    %edi,%edx
  801c55:	89 d1                	mov    %edx,%ecx
  801c57:	89 c6                	mov    %eax,%esi
  801c59:	e9 71 ff ff ff       	jmp    801bcf <__umoddi3+0xb3>
  801c5e:	66 90                	xchg   %ax,%ax
  801c60:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801c64:	72 ea                	jb     801c50 <__umoddi3+0x134>
  801c66:	89 d9                	mov    %ebx,%ecx
  801c68:	e9 62 ff ff ff       	jmp    801bcf <__umoddi3+0xb3>
