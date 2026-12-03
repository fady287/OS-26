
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
  800041:	68 60 1c 80 00       	push   $0x801c60
  800046:	6a 05                	push   $0x5
  800048:	68 70 1c 80 00       	push   $0x801c70
  80004d:	e8 7d 02 00 00       	call   8002cf <_panic>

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
  80005e:	e8 06 17 00 00       	call   801769 <sys_getenvindex>
  800063:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800066:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800069:	89 d0                	mov    %edx,%eax
  80006b:	c1 e0 03             	shl    $0x3,%eax
  80006e:	01 d0                	add    %edx,%eax
  800070:	c1 e0 05             	shl    $0x5,%eax
  800073:	01 d0                	add    %edx,%eax
  800075:	c1 e0 04             	shl    $0x4,%eax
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
  8000c3:	0f 84 d4 01 00 00    	je     80029d <libmain+0x24b>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8000c9:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8000cf:	bb 13 1e 80 00       	mov    $0x801e13,%ebx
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
  800107:	e8 5d 18 00 00       	call   801969 <sys_utilities>
  80010c:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  80010f:	e8 dd 13 00 00       	call   8014f1 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800114:	83 ec 0c             	sub    $0xc,%esp
  800117:	68 b0 1c 80 00       	push   $0x801cb0
  80011c:	e8 7c 04 00 00       	call   80059d <cprintf>
  800121:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800124:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800127:	85 c0                	test   %eax,%eax
  800129:	74 58                	je     800183 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  80012b:	e8 57 18 00 00       	call   801987 <sys_get_optimal_num_faults>
  800130:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800133:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800139:	bb 77 1e 80 00       	mov    $0x801e77,%ebx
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
  800166:	e8 fe 17 00 00       	call   801969 <sys_utilities>
  80016b:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  80016e:	83 ec 08             	sub    $0x8,%esp
  800171:	ff 75 dc             	pushl  -0x24(%ebp)
  800174:	68 d8 1c 80 00       	push   $0x801cd8
  800179:	e8 1f 04 00 00       	call   80059d <cprintf>
  80017e:	83 c4 10             	add    $0x10,%esp
  800181:	eb 59                	jmp    8001dc <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800183:	a1 20 30 80 00       	mov    0x803020,%eax
  800188:	8b 90 08 12 00 00    	mov    0x1208(%eax),%edx
  80018e:	a1 20 30 80 00       	mov    0x803020,%eax
  800193:	8b 80 ec 11 00 00    	mov    0x11ec(%eax),%eax
  800199:	83 ec 04             	sub    $0x4,%esp
  80019c:	52                   	push   %edx
  80019d:	50                   	push   %eax
  80019e:	68 fc 1c 80 00       	push   $0x801cfc
  8001a3:	e8 f5 03 00 00       	call   80059d <cprintf>
  8001a8:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8001ab:	a1 20 30 80 00       	mov    0x803020,%eax
  8001b0:	8b 88 f8 11 00 00    	mov    0x11f8(%eax),%ecx
  8001b6:	a1 20 30 80 00       	mov    0x803020,%eax
  8001bb:	8b 90 f4 11 00 00    	mov    0x11f4(%eax),%edx
  8001c1:	a1 20 30 80 00       	mov    0x803020,%eax
  8001c6:	8b 80 f0 11 00 00    	mov    0x11f0(%eax),%eax
  8001cc:	51                   	push   %ecx
  8001cd:	52                   	push   %edx
  8001ce:	50                   	push   %eax
  8001cf:	68 28 1d 80 00       	push   $0x801d28
  8001d4:	e8 c4 03 00 00       	call   80059d <cprintf>
  8001d9:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  8001dc:	a1 20 30 80 00       	mov    0x803020,%eax
  8001e1:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  8001e7:	83 ec 08             	sub    $0x8,%esp
  8001ea:	50                   	push   %eax
  8001eb:	68 85 1d 80 00       	push   $0x801d85
  8001f0:	e8 a8 03 00 00       	call   80059d <cprintf>
  8001f5:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  8001f8:	83 ec 0c             	sub    $0xc,%esp
  8001fb:	68 9e 1d 80 00       	push   $0x801d9e
  800200:	e8 98 03 00 00       	call   80059d <cprintf>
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
  80022a:	68 ba 1d 80 00       	push   $0x801dba
  80022f:	e8 69 03 00 00       	call   80059d <cprintf>
  800234:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800237:	ff 45 e4             	incl   -0x1c(%ebp)
  80023a:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  80023e:	7e d1                	jle    800211 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800240:	83 ec 0c             	sub    $0xc,%esp
  800243:	68 c9 1d 80 00       	push   $0x801dc9
  800248:	e8 50 03 00 00       	call   80059d <cprintf>
  80024d:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800250:	a1 20 30 80 00       	mov    0x803020,%eax
  800255:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  80025b:	83 ec 08             	sub    $0x8,%esp
  80025e:	50                   	push   %eax
  80025f:	68 d0 1d 80 00       	push   $0x801dd0
  800264:	e8 34 03 00 00       	call   80059d <cprintf>
  800269:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  80026c:	a1 20 30 80 00       	mov    0x803020,%eax
  800271:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  800277:	83 ec 08             	sub    $0x8,%esp
  80027a:	50                   	push   %eax
  80027b:	68 f0 1d 80 00       	push   $0x801df0
  800280:	e8 18 03 00 00       	call   80059d <cprintf>
  800285:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800288:	83 ec 0c             	sub    $0xc,%esp
  80028b:	68 b0 1c 80 00       	push   $0x801cb0
  800290:	e8 08 03 00 00       	call   80059d <cprintf>
  800295:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800298:	e8 6e 12 00 00       	call   80150b <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  80029d:	e8 1f 00 00 00       	call   8002c1 <exit>
}
  8002a2:	90                   	nop
  8002a3:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8002a6:	5b                   	pop    %ebx
  8002a7:	5e                   	pop    %esi
  8002a8:	5f                   	pop    %edi
  8002a9:	5d                   	pop    %ebp
  8002aa:	c3                   	ret    

008002ab <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8002ab:	55                   	push   %ebp
  8002ac:	89 e5                	mov    %esp,%ebp
  8002ae:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  8002b1:	83 ec 0c             	sub    $0xc,%esp
  8002b4:	6a 00                	push   $0x0
  8002b6:	e8 7a 14 00 00       	call   801735 <sys_destroy_env>
  8002bb:	83 c4 10             	add    $0x10,%esp
}
  8002be:	90                   	nop
  8002bf:	c9                   	leave  
  8002c0:	c3                   	ret    

008002c1 <exit>:

void
exit(void)
{
  8002c1:	55                   	push   %ebp
  8002c2:	89 e5                	mov    %esp,%ebp
  8002c4:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8002c7:	e8 cf 14 00 00       	call   80179b <sys_exit_env>
}
  8002cc:	90                   	nop
  8002cd:	c9                   	leave  
  8002ce:	c3                   	ret    

008002cf <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  8002cf:	55                   	push   %ebp
  8002d0:	89 e5                	mov    %esp,%ebp
  8002d2:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  8002d5:	8d 45 10             	lea    0x10(%ebp),%eax
  8002d8:	83 c0 04             	add    $0x4,%eax
  8002db:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8002de:	a1 28 31 80 00       	mov    0x803128,%eax
  8002e3:	85 c0                	test   %eax,%eax
  8002e5:	74 16                	je     8002fd <_panic+0x2e>
		cprintf("%s: ", argv0);
  8002e7:	a1 28 31 80 00       	mov    0x803128,%eax
  8002ec:	83 ec 08             	sub    $0x8,%esp
  8002ef:	50                   	push   %eax
  8002f0:	68 dc 1e 80 00       	push   $0x801edc
  8002f5:	e8 a3 02 00 00       	call   80059d <cprintf>
  8002fa:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8002fd:	a1 04 30 80 00       	mov    0x803004,%eax
  800302:	83 ec 0c             	sub    $0xc,%esp
  800305:	ff 75 0c             	pushl  0xc(%ebp)
  800308:	ff 75 08             	pushl  0x8(%ebp)
  80030b:	50                   	push   %eax
  80030c:	68 e4 1e 80 00       	push   $0x801ee4
  800311:	6a 74                	push   $0x74
  800313:	e8 b2 02 00 00       	call   8005ca <cprintf_colored>
  800318:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  80031b:	8b 45 10             	mov    0x10(%ebp),%eax
  80031e:	83 ec 08             	sub    $0x8,%esp
  800321:	ff 75 f4             	pushl  -0xc(%ebp)
  800324:	50                   	push   %eax
  800325:	e8 04 02 00 00       	call   80052e <vcprintf>
  80032a:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  80032d:	83 ec 08             	sub    $0x8,%esp
  800330:	6a 00                	push   $0x0
  800332:	68 0c 1f 80 00       	push   $0x801f0c
  800337:	e8 f2 01 00 00       	call   80052e <vcprintf>
  80033c:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  80033f:	e8 7d ff ff ff       	call   8002c1 <exit>

	// should not return here
	while (1) ;
  800344:	eb fe                	jmp    800344 <_panic+0x75>

00800346 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800346:	55                   	push   %ebp
  800347:	89 e5                	mov    %esp,%ebp
  800349:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  80034c:	a1 20 30 80 00       	mov    0x803020,%eax
  800351:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800357:	8b 45 0c             	mov    0xc(%ebp),%eax
  80035a:	39 c2                	cmp    %eax,%edx
  80035c:	74 14                	je     800372 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  80035e:	83 ec 04             	sub    $0x4,%esp
  800361:	68 10 1f 80 00       	push   $0x801f10
  800366:	6a 26                	push   $0x26
  800368:	68 5c 1f 80 00       	push   $0x801f5c
  80036d:	e8 5d ff ff ff       	call   8002cf <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800372:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800379:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800380:	e9 c5 00 00 00       	jmp    80044a <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800385:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800388:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80038f:	8b 45 08             	mov    0x8(%ebp),%eax
  800392:	01 d0                	add    %edx,%eax
  800394:	8b 00                	mov    (%eax),%eax
  800396:	85 c0                	test   %eax,%eax
  800398:	75 08                	jne    8003a2 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  80039a:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  80039d:	e9 a5 00 00 00       	jmp    800447 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  8003a2:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8003a9:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8003b0:	eb 69                	jmp    80041b <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  8003b2:	a1 20 30 80 00       	mov    0x803020,%eax
  8003b7:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8003bd:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8003c0:	89 d0                	mov    %edx,%eax
  8003c2:	01 c0                	add    %eax,%eax
  8003c4:	01 d0                	add    %edx,%eax
  8003c6:	c1 e0 03             	shl    $0x3,%eax
  8003c9:	01 c8                	add    %ecx,%eax
  8003cb:	8a 40 04             	mov    0x4(%eax),%al
  8003ce:	84 c0                	test   %al,%al
  8003d0:	75 46                	jne    800418 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8003d2:	a1 20 30 80 00       	mov    0x803020,%eax
  8003d7:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8003dd:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8003e0:	89 d0                	mov    %edx,%eax
  8003e2:	01 c0                	add    %eax,%eax
  8003e4:	01 d0                	add    %edx,%eax
  8003e6:	c1 e0 03             	shl    $0x3,%eax
  8003e9:	01 c8                	add    %ecx,%eax
  8003eb:	8b 00                	mov    (%eax),%eax
  8003ed:	89 45 dc             	mov    %eax,-0x24(%ebp)
  8003f0:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8003f3:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8003f8:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  8003fa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8003fd:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800404:	8b 45 08             	mov    0x8(%ebp),%eax
  800407:	01 c8                	add    %ecx,%eax
  800409:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80040b:	39 c2                	cmp    %eax,%edx
  80040d:	75 09                	jne    800418 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  80040f:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800416:	eb 15                	jmp    80042d <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800418:	ff 45 e8             	incl   -0x18(%ebp)
  80041b:	a1 20 30 80 00       	mov    0x803020,%eax
  800420:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800426:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800429:	39 c2                	cmp    %eax,%edx
  80042b:	77 85                	ja     8003b2 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  80042d:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800431:	75 14                	jne    800447 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  800433:	83 ec 04             	sub    $0x4,%esp
  800436:	68 68 1f 80 00       	push   $0x801f68
  80043b:	6a 3a                	push   $0x3a
  80043d:	68 5c 1f 80 00       	push   $0x801f5c
  800442:	e8 88 fe ff ff       	call   8002cf <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800447:	ff 45 f0             	incl   -0x10(%ebp)
  80044a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80044d:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800450:	0f 8c 2f ff ff ff    	jl     800385 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800456:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80045d:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800464:	eb 26                	jmp    80048c <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800466:	a1 20 30 80 00       	mov    0x803020,%eax
  80046b:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800471:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800474:	89 d0                	mov    %edx,%eax
  800476:	01 c0                	add    %eax,%eax
  800478:	01 d0                	add    %edx,%eax
  80047a:	c1 e0 03             	shl    $0x3,%eax
  80047d:	01 c8                	add    %ecx,%eax
  80047f:	8a 40 04             	mov    0x4(%eax),%al
  800482:	3c 01                	cmp    $0x1,%al
  800484:	75 03                	jne    800489 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800486:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800489:	ff 45 e0             	incl   -0x20(%ebp)
  80048c:	a1 20 30 80 00       	mov    0x803020,%eax
  800491:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800497:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80049a:	39 c2                	cmp    %eax,%edx
  80049c:	77 c8                	ja     800466 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  80049e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8004a1:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8004a4:	74 14                	je     8004ba <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  8004a6:	83 ec 04             	sub    $0x4,%esp
  8004a9:	68 bc 1f 80 00       	push   $0x801fbc
  8004ae:	6a 44                	push   $0x44
  8004b0:	68 5c 1f 80 00       	push   $0x801f5c
  8004b5:	e8 15 fe ff ff       	call   8002cf <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  8004ba:	90                   	nop
  8004bb:	c9                   	leave  
  8004bc:	c3                   	ret    

008004bd <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  8004bd:	55                   	push   %ebp
  8004be:	89 e5                	mov    %esp,%ebp
  8004c0:	53                   	push   %ebx
  8004c1:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  8004c4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8004c7:	8b 00                	mov    (%eax),%eax
  8004c9:	8d 48 01             	lea    0x1(%eax),%ecx
  8004cc:	8b 55 0c             	mov    0xc(%ebp),%edx
  8004cf:	89 0a                	mov    %ecx,(%edx)
  8004d1:	8b 55 08             	mov    0x8(%ebp),%edx
  8004d4:	88 d1                	mov    %dl,%cl
  8004d6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8004d9:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  8004dd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8004e0:	8b 00                	mov    (%eax),%eax
  8004e2:	3d ff 00 00 00       	cmp    $0xff,%eax
  8004e7:	75 30                	jne    800519 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  8004e9:	8b 15 2c 31 80 00    	mov    0x80312c,%edx
  8004ef:	a0 40 30 80 00       	mov    0x803040,%al
  8004f4:	0f b6 c0             	movzbl %al,%eax
  8004f7:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8004fa:	8b 09                	mov    (%ecx),%ecx
  8004fc:	89 cb                	mov    %ecx,%ebx
  8004fe:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800501:	83 c1 08             	add    $0x8,%ecx
  800504:	52                   	push   %edx
  800505:	50                   	push   %eax
  800506:	53                   	push   %ebx
  800507:	51                   	push   %ecx
  800508:	e8 a0 0f 00 00       	call   8014ad <sys_cputs>
  80050d:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800510:	8b 45 0c             	mov    0xc(%ebp),%eax
  800513:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800519:	8b 45 0c             	mov    0xc(%ebp),%eax
  80051c:	8b 40 04             	mov    0x4(%eax),%eax
  80051f:	8d 50 01             	lea    0x1(%eax),%edx
  800522:	8b 45 0c             	mov    0xc(%ebp),%eax
  800525:	89 50 04             	mov    %edx,0x4(%eax)
}
  800528:	90                   	nop
  800529:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80052c:	c9                   	leave  
  80052d:	c3                   	ret    

0080052e <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  80052e:	55                   	push   %ebp
  80052f:	89 e5                	mov    %esp,%ebp
  800531:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800537:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  80053e:	00 00 00 
	b.cnt = 0;
  800541:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800548:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  80054b:	ff 75 0c             	pushl  0xc(%ebp)
  80054e:	ff 75 08             	pushl  0x8(%ebp)
  800551:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800557:	50                   	push   %eax
  800558:	68 bd 04 80 00       	push   $0x8004bd
  80055d:	e8 5a 02 00 00       	call   8007bc <vprintfmt>
  800562:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800565:	8b 15 2c 31 80 00    	mov    0x80312c,%edx
  80056b:	a0 40 30 80 00       	mov    0x803040,%al
  800570:	0f b6 c0             	movzbl %al,%eax
  800573:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800579:	52                   	push   %edx
  80057a:	50                   	push   %eax
  80057b:	51                   	push   %ecx
  80057c:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800582:	83 c0 08             	add    $0x8,%eax
  800585:	50                   	push   %eax
  800586:	e8 22 0f 00 00       	call   8014ad <sys_cputs>
  80058b:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  80058e:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  800595:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  80059b:	c9                   	leave  
  80059c:	c3                   	ret    

0080059d <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  80059d:	55                   	push   %ebp
  80059e:	89 e5                	mov    %esp,%ebp
  8005a0:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8005a3:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  8005aa:	8d 45 0c             	lea    0xc(%ebp),%eax
  8005ad:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8005b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8005b3:	83 ec 08             	sub    $0x8,%esp
  8005b6:	ff 75 f4             	pushl  -0xc(%ebp)
  8005b9:	50                   	push   %eax
  8005ba:	e8 6f ff ff ff       	call   80052e <vcprintf>
  8005bf:	83 c4 10             	add    $0x10,%esp
  8005c2:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  8005c5:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8005c8:	c9                   	leave  
  8005c9:	c3                   	ret    

008005ca <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  8005ca:	55                   	push   %ebp
  8005cb:	89 e5                	mov    %esp,%ebp
  8005cd:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8005d0:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  8005d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8005da:	c1 e0 08             	shl    $0x8,%eax
  8005dd:	a3 2c 31 80 00       	mov    %eax,0x80312c
	va_start(ap, fmt);
  8005e2:	8d 45 0c             	lea    0xc(%ebp),%eax
  8005e5:	83 c0 04             	add    $0x4,%eax
  8005e8:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8005eb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005ee:	83 ec 08             	sub    $0x8,%esp
  8005f1:	ff 75 f4             	pushl  -0xc(%ebp)
  8005f4:	50                   	push   %eax
  8005f5:	e8 34 ff ff ff       	call   80052e <vcprintf>
  8005fa:	83 c4 10             	add    $0x10,%esp
  8005fd:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800600:	c7 05 2c 31 80 00 00 	movl   $0x700,0x80312c
  800607:	07 00 00 

	return cnt;
  80060a:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80060d:	c9                   	leave  
  80060e:	c3                   	ret    

0080060f <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  80060f:	55                   	push   %ebp
  800610:	89 e5                	mov    %esp,%ebp
  800612:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800615:	e8 d7 0e 00 00       	call   8014f1 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  80061a:	8d 45 0c             	lea    0xc(%ebp),%eax
  80061d:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800620:	8b 45 08             	mov    0x8(%ebp),%eax
  800623:	83 ec 08             	sub    $0x8,%esp
  800626:	ff 75 f4             	pushl  -0xc(%ebp)
  800629:	50                   	push   %eax
  80062a:	e8 ff fe ff ff       	call   80052e <vcprintf>
  80062f:	83 c4 10             	add    $0x10,%esp
  800632:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800635:	e8 d1 0e 00 00       	call   80150b <sys_unlock_cons>
	return cnt;
  80063a:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80063d:	c9                   	leave  
  80063e:	c3                   	ret    

0080063f <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  80063f:	55                   	push   %ebp
  800640:	89 e5                	mov    %esp,%ebp
  800642:	53                   	push   %ebx
  800643:	83 ec 14             	sub    $0x14,%esp
  800646:	8b 45 10             	mov    0x10(%ebp),%eax
  800649:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80064c:	8b 45 14             	mov    0x14(%ebp),%eax
  80064f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800652:	8b 45 18             	mov    0x18(%ebp),%eax
  800655:	ba 00 00 00 00       	mov    $0x0,%edx
  80065a:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80065d:	77 55                	ja     8006b4 <printnum+0x75>
  80065f:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800662:	72 05                	jb     800669 <printnum+0x2a>
  800664:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800667:	77 4b                	ja     8006b4 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800669:	8b 45 1c             	mov    0x1c(%ebp),%eax
  80066c:	8d 58 ff             	lea    -0x1(%eax),%ebx
  80066f:	8b 45 18             	mov    0x18(%ebp),%eax
  800672:	ba 00 00 00 00       	mov    $0x0,%edx
  800677:	52                   	push   %edx
  800678:	50                   	push   %eax
  800679:	ff 75 f4             	pushl  -0xc(%ebp)
  80067c:	ff 75 f0             	pushl  -0x10(%ebp)
  80067f:	e8 74 13 00 00       	call   8019f8 <__udivdi3>
  800684:	83 c4 10             	add    $0x10,%esp
  800687:	83 ec 04             	sub    $0x4,%esp
  80068a:	ff 75 20             	pushl  0x20(%ebp)
  80068d:	53                   	push   %ebx
  80068e:	ff 75 18             	pushl  0x18(%ebp)
  800691:	52                   	push   %edx
  800692:	50                   	push   %eax
  800693:	ff 75 0c             	pushl  0xc(%ebp)
  800696:	ff 75 08             	pushl  0x8(%ebp)
  800699:	e8 a1 ff ff ff       	call   80063f <printnum>
  80069e:	83 c4 20             	add    $0x20,%esp
  8006a1:	eb 1a                	jmp    8006bd <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8006a3:	83 ec 08             	sub    $0x8,%esp
  8006a6:	ff 75 0c             	pushl  0xc(%ebp)
  8006a9:	ff 75 20             	pushl  0x20(%ebp)
  8006ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8006af:	ff d0                	call   *%eax
  8006b1:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  8006b4:	ff 4d 1c             	decl   0x1c(%ebp)
  8006b7:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  8006bb:	7f e6                	jg     8006a3 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8006bd:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8006c0:	bb 00 00 00 00       	mov    $0x0,%ebx
  8006c5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8006c8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8006cb:	53                   	push   %ebx
  8006cc:	51                   	push   %ecx
  8006cd:	52                   	push   %edx
  8006ce:	50                   	push   %eax
  8006cf:	e8 34 14 00 00       	call   801b08 <__umoddi3>
  8006d4:	83 c4 10             	add    $0x10,%esp
  8006d7:	05 34 22 80 00       	add    $0x802234,%eax
  8006dc:	8a 00                	mov    (%eax),%al
  8006de:	0f be c0             	movsbl %al,%eax
  8006e1:	83 ec 08             	sub    $0x8,%esp
  8006e4:	ff 75 0c             	pushl  0xc(%ebp)
  8006e7:	50                   	push   %eax
  8006e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8006eb:	ff d0                	call   *%eax
  8006ed:	83 c4 10             	add    $0x10,%esp
}
  8006f0:	90                   	nop
  8006f1:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8006f4:	c9                   	leave  
  8006f5:	c3                   	ret    

008006f6 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  8006f6:	55                   	push   %ebp
  8006f7:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8006f9:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8006fd:	7e 1c                	jle    80071b <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  8006ff:	8b 45 08             	mov    0x8(%ebp),%eax
  800702:	8b 00                	mov    (%eax),%eax
  800704:	8d 50 08             	lea    0x8(%eax),%edx
  800707:	8b 45 08             	mov    0x8(%ebp),%eax
  80070a:	89 10                	mov    %edx,(%eax)
  80070c:	8b 45 08             	mov    0x8(%ebp),%eax
  80070f:	8b 00                	mov    (%eax),%eax
  800711:	83 e8 08             	sub    $0x8,%eax
  800714:	8b 50 04             	mov    0x4(%eax),%edx
  800717:	8b 00                	mov    (%eax),%eax
  800719:	eb 40                	jmp    80075b <getuint+0x65>
	else if (lflag)
  80071b:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80071f:	74 1e                	je     80073f <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800721:	8b 45 08             	mov    0x8(%ebp),%eax
  800724:	8b 00                	mov    (%eax),%eax
  800726:	8d 50 04             	lea    0x4(%eax),%edx
  800729:	8b 45 08             	mov    0x8(%ebp),%eax
  80072c:	89 10                	mov    %edx,(%eax)
  80072e:	8b 45 08             	mov    0x8(%ebp),%eax
  800731:	8b 00                	mov    (%eax),%eax
  800733:	83 e8 04             	sub    $0x4,%eax
  800736:	8b 00                	mov    (%eax),%eax
  800738:	ba 00 00 00 00       	mov    $0x0,%edx
  80073d:	eb 1c                	jmp    80075b <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  80073f:	8b 45 08             	mov    0x8(%ebp),%eax
  800742:	8b 00                	mov    (%eax),%eax
  800744:	8d 50 04             	lea    0x4(%eax),%edx
  800747:	8b 45 08             	mov    0x8(%ebp),%eax
  80074a:	89 10                	mov    %edx,(%eax)
  80074c:	8b 45 08             	mov    0x8(%ebp),%eax
  80074f:	8b 00                	mov    (%eax),%eax
  800751:	83 e8 04             	sub    $0x4,%eax
  800754:	8b 00                	mov    (%eax),%eax
  800756:	ba 00 00 00 00       	mov    $0x0,%edx
}
  80075b:	5d                   	pop    %ebp
  80075c:	c3                   	ret    

0080075d <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  80075d:	55                   	push   %ebp
  80075e:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800760:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800764:	7e 1c                	jle    800782 <getint+0x25>
		return va_arg(*ap, long long);
  800766:	8b 45 08             	mov    0x8(%ebp),%eax
  800769:	8b 00                	mov    (%eax),%eax
  80076b:	8d 50 08             	lea    0x8(%eax),%edx
  80076e:	8b 45 08             	mov    0x8(%ebp),%eax
  800771:	89 10                	mov    %edx,(%eax)
  800773:	8b 45 08             	mov    0x8(%ebp),%eax
  800776:	8b 00                	mov    (%eax),%eax
  800778:	83 e8 08             	sub    $0x8,%eax
  80077b:	8b 50 04             	mov    0x4(%eax),%edx
  80077e:	8b 00                	mov    (%eax),%eax
  800780:	eb 38                	jmp    8007ba <getint+0x5d>
	else if (lflag)
  800782:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800786:	74 1a                	je     8007a2 <getint+0x45>
		return va_arg(*ap, long);
  800788:	8b 45 08             	mov    0x8(%ebp),%eax
  80078b:	8b 00                	mov    (%eax),%eax
  80078d:	8d 50 04             	lea    0x4(%eax),%edx
  800790:	8b 45 08             	mov    0x8(%ebp),%eax
  800793:	89 10                	mov    %edx,(%eax)
  800795:	8b 45 08             	mov    0x8(%ebp),%eax
  800798:	8b 00                	mov    (%eax),%eax
  80079a:	83 e8 04             	sub    $0x4,%eax
  80079d:	8b 00                	mov    (%eax),%eax
  80079f:	99                   	cltd   
  8007a0:	eb 18                	jmp    8007ba <getint+0x5d>
	else
		return va_arg(*ap, int);
  8007a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8007a5:	8b 00                	mov    (%eax),%eax
  8007a7:	8d 50 04             	lea    0x4(%eax),%edx
  8007aa:	8b 45 08             	mov    0x8(%ebp),%eax
  8007ad:	89 10                	mov    %edx,(%eax)
  8007af:	8b 45 08             	mov    0x8(%ebp),%eax
  8007b2:	8b 00                	mov    (%eax),%eax
  8007b4:	83 e8 04             	sub    $0x4,%eax
  8007b7:	8b 00                	mov    (%eax),%eax
  8007b9:	99                   	cltd   
}
  8007ba:	5d                   	pop    %ebp
  8007bb:	c3                   	ret    

008007bc <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8007bc:	55                   	push   %ebp
  8007bd:	89 e5                	mov    %esp,%ebp
  8007bf:	56                   	push   %esi
  8007c0:	53                   	push   %ebx
  8007c1:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8007c4:	eb 17                	jmp    8007dd <vprintfmt+0x21>
			if (ch == '\0')
  8007c6:	85 db                	test   %ebx,%ebx
  8007c8:	0f 84 c1 03 00 00    	je     800b8f <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8007ce:	83 ec 08             	sub    $0x8,%esp
  8007d1:	ff 75 0c             	pushl  0xc(%ebp)
  8007d4:	53                   	push   %ebx
  8007d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8007d8:	ff d0                	call   *%eax
  8007da:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8007dd:	8b 45 10             	mov    0x10(%ebp),%eax
  8007e0:	8d 50 01             	lea    0x1(%eax),%edx
  8007e3:	89 55 10             	mov    %edx,0x10(%ebp)
  8007e6:	8a 00                	mov    (%eax),%al
  8007e8:	0f b6 d8             	movzbl %al,%ebx
  8007eb:	83 fb 25             	cmp    $0x25,%ebx
  8007ee:	75 d6                	jne    8007c6 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  8007f0:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  8007f4:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  8007fb:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800802:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800809:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800810:	8b 45 10             	mov    0x10(%ebp),%eax
  800813:	8d 50 01             	lea    0x1(%eax),%edx
  800816:	89 55 10             	mov    %edx,0x10(%ebp)
  800819:	8a 00                	mov    (%eax),%al
  80081b:	0f b6 d8             	movzbl %al,%ebx
  80081e:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800821:	83 f8 5b             	cmp    $0x5b,%eax
  800824:	0f 87 3d 03 00 00    	ja     800b67 <vprintfmt+0x3ab>
  80082a:	8b 04 85 58 22 80 00 	mov    0x802258(,%eax,4),%eax
  800831:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800833:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800837:	eb d7                	jmp    800810 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800839:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  80083d:	eb d1                	jmp    800810 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80083f:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800846:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800849:	89 d0                	mov    %edx,%eax
  80084b:	c1 e0 02             	shl    $0x2,%eax
  80084e:	01 d0                	add    %edx,%eax
  800850:	01 c0                	add    %eax,%eax
  800852:	01 d8                	add    %ebx,%eax
  800854:	83 e8 30             	sub    $0x30,%eax
  800857:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  80085a:	8b 45 10             	mov    0x10(%ebp),%eax
  80085d:	8a 00                	mov    (%eax),%al
  80085f:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800862:	83 fb 2f             	cmp    $0x2f,%ebx
  800865:	7e 3e                	jle    8008a5 <vprintfmt+0xe9>
  800867:	83 fb 39             	cmp    $0x39,%ebx
  80086a:	7f 39                	jg     8008a5 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80086c:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  80086f:	eb d5                	jmp    800846 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800871:	8b 45 14             	mov    0x14(%ebp),%eax
  800874:	83 c0 04             	add    $0x4,%eax
  800877:	89 45 14             	mov    %eax,0x14(%ebp)
  80087a:	8b 45 14             	mov    0x14(%ebp),%eax
  80087d:	83 e8 04             	sub    $0x4,%eax
  800880:	8b 00                	mov    (%eax),%eax
  800882:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800885:	eb 1f                	jmp    8008a6 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800887:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80088b:	79 83                	jns    800810 <vprintfmt+0x54>
				width = 0;
  80088d:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800894:	e9 77 ff ff ff       	jmp    800810 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800899:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  8008a0:	e9 6b ff ff ff       	jmp    800810 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  8008a5:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  8008a6:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8008aa:	0f 89 60 ff ff ff    	jns    800810 <vprintfmt+0x54>
				width = precision, precision = -1;
  8008b0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8008b3:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8008b6:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  8008bd:	e9 4e ff ff ff       	jmp    800810 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8008c2:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8008c5:	e9 46 ff ff ff       	jmp    800810 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8008ca:	8b 45 14             	mov    0x14(%ebp),%eax
  8008cd:	83 c0 04             	add    $0x4,%eax
  8008d0:	89 45 14             	mov    %eax,0x14(%ebp)
  8008d3:	8b 45 14             	mov    0x14(%ebp),%eax
  8008d6:	83 e8 04             	sub    $0x4,%eax
  8008d9:	8b 00                	mov    (%eax),%eax
  8008db:	83 ec 08             	sub    $0x8,%esp
  8008de:	ff 75 0c             	pushl  0xc(%ebp)
  8008e1:	50                   	push   %eax
  8008e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8008e5:	ff d0                	call   *%eax
  8008e7:	83 c4 10             	add    $0x10,%esp
			break;
  8008ea:	e9 9b 02 00 00       	jmp    800b8a <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  8008ef:	8b 45 14             	mov    0x14(%ebp),%eax
  8008f2:	83 c0 04             	add    $0x4,%eax
  8008f5:	89 45 14             	mov    %eax,0x14(%ebp)
  8008f8:	8b 45 14             	mov    0x14(%ebp),%eax
  8008fb:	83 e8 04             	sub    $0x4,%eax
  8008fe:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800900:	85 db                	test   %ebx,%ebx
  800902:	79 02                	jns    800906 <vprintfmt+0x14a>
				err = -err;
  800904:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800906:	83 fb 64             	cmp    $0x64,%ebx
  800909:	7f 0b                	jg     800916 <vprintfmt+0x15a>
  80090b:	8b 34 9d a0 20 80 00 	mov    0x8020a0(,%ebx,4),%esi
  800912:	85 f6                	test   %esi,%esi
  800914:	75 19                	jne    80092f <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800916:	53                   	push   %ebx
  800917:	68 45 22 80 00       	push   $0x802245
  80091c:	ff 75 0c             	pushl  0xc(%ebp)
  80091f:	ff 75 08             	pushl  0x8(%ebp)
  800922:	e8 70 02 00 00       	call   800b97 <printfmt>
  800927:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  80092a:	e9 5b 02 00 00       	jmp    800b8a <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  80092f:	56                   	push   %esi
  800930:	68 4e 22 80 00       	push   $0x80224e
  800935:	ff 75 0c             	pushl  0xc(%ebp)
  800938:	ff 75 08             	pushl  0x8(%ebp)
  80093b:	e8 57 02 00 00       	call   800b97 <printfmt>
  800940:	83 c4 10             	add    $0x10,%esp
			break;
  800943:	e9 42 02 00 00       	jmp    800b8a <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800948:	8b 45 14             	mov    0x14(%ebp),%eax
  80094b:	83 c0 04             	add    $0x4,%eax
  80094e:	89 45 14             	mov    %eax,0x14(%ebp)
  800951:	8b 45 14             	mov    0x14(%ebp),%eax
  800954:	83 e8 04             	sub    $0x4,%eax
  800957:	8b 30                	mov    (%eax),%esi
  800959:	85 f6                	test   %esi,%esi
  80095b:	75 05                	jne    800962 <vprintfmt+0x1a6>
				p = "(null)";
  80095d:	be 51 22 80 00       	mov    $0x802251,%esi
			if (width > 0 && padc != '-')
  800962:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800966:	7e 6d                	jle    8009d5 <vprintfmt+0x219>
  800968:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  80096c:	74 67                	je     8009d5 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  80096e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800971:	83 ec 08             	sub    $0x8,%esp
  800974:	50                   	push   %eax
  800975:	56                   	push   %esi
  800976:	e8 1e 03 00 00       	call   800c99 <strnlen>
  80097b:	83 c4 10             	add    $0x10,%esp
  80097e:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800981:	eb 16                	jmp    800999 <vprintfmt+0x1dd>
					putch(padc, putdat);
  800983:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800987:	83 ec 08             	sub    $0x8,%esp
  80098a:	ff 75 0c             	pushl  0xc(%ebp)
  80098d:	50                   	push   %eax
  80098e:	8b 45 08             	mov    0x8(%ebp),%eax
  800991:	ff d0                	call   *%eax
  800993:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800996:	ff 4d e4             	decl   -0x1c(%ebp)
  800999:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80099d:	7f e4                	jg     800983 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  80099f:	eb 34                	jmp    8009d5 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  8009a1:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8009a5:	74 1c                	je     8009c3 <vprintfmt+0x207>
  8009a7:	83 fb 1f             	cmp    $0x1f,%ebx
  8009aa:	7e 05                	jle    8009b1 <vprintfmt+0x1f5>
  8009ac:	83 fb 7e             	cmp    $0x7e,%ebx
  8009af:	7e 12                	jle    8009c3 <vprintfmt+0x207>
					putch('?', putdat);
  8009b1:	83 ec 08             	sub    $0x8,%esp
  8009b4:	ff 75 0c             	pushl  0xc(%ebp)
  8009b7:	6a 3f                	push   $0x3f
  8009b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8009bc:	ff d0                	call   *%eax
  8009be:	83 c4 10             	add    $0x10,%esp
  8009c1:	eb 0f                	jmp    8009d2 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8009c3:	83 ec 08             	sub    $0x8,%esp
  8009c6:	ff 75 0c             	pushl  0xc(%ebp)
  8009c9:	53                   	push   %ebx
  8009ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8009cd:	ff d0                	call   *%eax
  8009cf:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8009d2:	ff 4d e4             	decl   -0x1c(%ebp)
  8009d5:	89 f0                	mov    %esi,%eax
  8009d7:	8d 70 01             	lea    0x1(%eax),%esi
  8009da:	8a 00                	mov    (%eax),%al
  8009dc:	0f be d8             	movsbl %al,%ebx
  8009df:	85 db                	test   %ebx,%ebx
  8009e1:	74 24                	je     800a07 <vprintfmt+0x24b>
  8009e3:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8009e7:	78 b8                	js     8009a1 <vprintfmt+0x1e5>
  8009e9:	ff 4d e0             	decl   -0x20(%ebp)
  8009ec:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8009f0:	79 af                	jns    8009a1 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8009f2:	eb 13                	jmp    800a07 <vprintfmt+0x24b>
				putch(' ', putdat);
  8009f4:	83 ec 08             	sub    $0x8,%esp
  8009f7:	ff 75 0c             	pushl  0xc(%ebp)
  8009fa:	6a 20                	push   $0x20
  8009fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8009ff:	ff d0                	call   *%eax
  800a01:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800a04:	ff 4d e4             	decl   -0x1c(%ebp)
  800a07:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a0b:	7f e7                	jg     8009f4 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800a0d:	e9 78 01 00 00       	jmp    800b8a <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800a12:	83 ec 08             	sub    $0x8,%esp
  800a15:	ff 75 e8             	pushl  -0x18(%ebp)
  800a18:	8d 45 14             	lea    0x14(%ebp),%eax
  800a1b:	50                   	push   %eax
  800a1c:	e8 3c fd ff ff       	call   80075d <getint>
  800a21:	83 c4 10             	add    $0x10,%esp
  800a24:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a27:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800a2a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800a2d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800a30:	85 d2                	test   %edx,%edx
  800a32:	79 23                	jns    800a57 <vprintfmt+0x29b>
				putch('-', putdat);
  800a34:	83 ec 08             	sub    $0x8,%esp
  800a37:	ff 75 0c             	pushl  0xc(%ebp)
  800a3a:	6a 2d                	push   $0x2d
  800a3c:	8b 45 08             	mov    0x8(%ebp),%eax
  800a3f:	ff d0                	call   *%eax
  800a41:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800a44:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800a47:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800a4a:	f7 d8                	neg    %eax
  800a4c:	83 d2 00             	adc    $0x0,%edx
  800a4f:	f7 da                	neg    %edx
  800a51:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a54:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800a57:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800a5e:	e9 bc 00 00 00       	jmp    800b1f <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800a63:	83 ec 08             	sub    $0x8,%esp
  800a66:	ff 75 e8             	pushl  -0x18(%ebp)
  800a69:	8d 45 14             	lea    0x14(%ebp),%eax
  800a6c:	50                   	push   %eax
  800a6d:	e8 84 fc ff ff       	call   8006f6 <getuint>
  800a72:	83 c4 10             	add    $0x10,%esp
  800a75:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a78:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800a7b:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800a82:	e9 98 00 00 00       	jmp    800b1f <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800a87:	83 ec 08             	sub    $0x8,%esp
  800a8a:	ff 75 0c             	pushl  0xc(%ebp)
  800a8d:	6a 58                	push   $0x58
  800a8f:	8b 45 08             	mov    0x8(%ebp),%eax
  800a92:	ff d0                	call   *%eax
  800a94:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800a97:	83 ec 08             	sub    $0x8,%esp
  800a9a:	ff 75 0c             	pushl  0xc(%ebp)
  800a9d:	6a 58                	push   $0x58
  800a9f:	8b 45 08             	mov    0x8(%ebp),%eax
  800aa2:	ff d0                	call   *%eax
  800aa4:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800aa7:	83 ec 08             	sub    $0x8,%esp
  800aaa:	ff 75 0c             	pushl  0xc(%ebp)
  800aad:	6a 58                	push   $0x58
  800aaf:	8b 45 08             	mov    0x8(%ebp),%eax
  800ab2:	ff d0                	call   *%eax
  800ab4:	83 c4 10             	add    $0x10,%esp
			break;
  800ab7:	e9 ce 00 00 00       	jmp    800b8a <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800abc:	83 ec 08             	sub    $0x8,%esp
  800abf:	ff 75 0c             	pushl  0xc(%ebp)
  800ac2:	6a 30                	push   $0x30
  800ac4:	8b 45 08             	mov    0x8(%ebp),%eax
  800ac7:	ff d0                	call   *%eax
  800ac9:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800acc:	83 ec 08             	sub    $0x8,%esp
  800acf:	ff 75 0c             	pushl  0xc(%ebp)
  800ad2:	6a 78                	push   $0x78
  800ad4:	8b 45 08             	mov    0x8(%ebp),%eax
  800ad7:	ff d0                	call   *%eax
  800ad9:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800adc:	8b 45 14             	mov    0x14(%ebp),%eax
  800adf:	83 c0 04             	add    $0x4,%eax
  800ae2:	89 45 14             	mov    %eax,0x14(%ebp)
  800ae5:	8b 45 14             	mov    0x14(%ebp),%eax
  800ae8:	83 e8 04             	sub    $0x4,%eax
  800aeb:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800aed:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800af0:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800af7:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800afe:	eb 1f                	jmp    800b1f <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800b00:	83 ec 08             	sub    $0x8,%esp
  800b03:	ff 75 e8             	pushl  -0x18(%ebp)
  800b06:	8d 45 14             	lea    0x14(%ebp),%eax
  800b09:	50                   	push   %eax
  800b0a:	e8 e7 fb ff ff       	call   8006f6 <getuint>
  800b0f:	83 c4 10             	add    $0x10,%esp
  800b12:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b15:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800b18:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800b1f:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800b23:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800b26:	83 ec 04             	sub    $0x4,%esp
  800b29:	52                   	push   %edx
  800b2a:	ff 75 e4             	pushl  -0x1c(%ebp)
  800b2d:	50                   	push   %eax
  800b2e:	ff 75 f4             	pushl  -0xc(%ebp)
  800b31:	ff 75 f0             	pushl  -0x10(%ebp)
  800b34:	ff 75 0c             	pushl  0xc(%ebp)
  800b37:	ff 75 08             	pushl  0x8(%ebp)
  800b3a:	e8 00 fb ff ff       	call   80063f <printnum>
  800b3f:	83 c4 20             	add    $0x20,%esp
			break;
  800b42:	eb 46                	jmp    800b8a <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800b44:	83 ec 08             	sub    $0x8,%esp
  800b47:	ff 75 0c             	pushl  0xc(%ebp)
  800b4a:	53                   	push   %ebx
  800b4b:	8b 45 08             	mov    0x8(%ebp),%eax
  800b4e:	ff d0                	call   *%eax
  800b50:	83 c4 10             	add    $0x10,%esp
			break;
  800b53:	eb 35                	jmp    800b8a <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800b55:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  800b5c:	eb 2c                	jmp    800b8a <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800b5e:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  800b65:	eb 23                	jmp    800b8a <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800b67:	83 ec 08             	sub    $0x8,%esp
  800b6a:	ff 75 0c             	pushl  0xc(%ebp)
  800b6d:	6a 25                	push   $0x25
  800b6f:	8b 45 08             	mov    0x8(%ebp),%eax
  800b72:	ff d0                	call   *%eax
  800b74:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800b77:	ff 4d 10             	decl   0x10(%ebp)
  800b7a:	eb 03                	jmp    800b7f <vprintfmt+0x3c3>
  800b7c:	ff 4d 10             	decl   0x10(%ebp)
  800b7f:	8b 45 10             	mov    0x10(%ebp),%eax
  800b82:	48                   	dec    %eax
  800b83:	8a 00                	mov    (%eax),%al
  800b85:	3c 25                	cmp    $0x25,%al
  800b87:	75 f3                	jne    800b7c <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800b89:	90                   	nop
		}
	}
  800b8a:	e9 35 fc ff ff       	jmp    8007c4 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800b8f:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800b90:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800b93:	5b                   	pop    %ebx
  800b94:	5e                   	pop    %esi
  800b95:	5d                   	pop    %ebp
  800b96:	c3                   	ret    

00800b97 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800b97:	55                   	push   %ebp
  800b98:	89 e5                	mov    %esp,%ebp
  800b9a:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800b9d:	8d 45 10             	lea    0x10(%ebp),%eax
  800ba0:	83 c0 04             	add    $0x4,%eax
  800ba3:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800ba6:	8b 45 10             	mov    0x10(%ebp),%eax
  800ba9:	ff 75 f4             	pushl  -0xc(%ebp)
  800bac:	50                   	push   %eax
  800bad:	ff 75 0c             	pushl  0xc(%ebp)
  800bb0:	ff 75 08             	pushl  0x8(%ebp)
  800bb3:	e8 04 fc ff ff       	call   8007bc <vprintfmt>
  800bb8:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800bbb:	90                   	nop
  800bbc:	c9                   	leave  
  800bbd:	c3                   	ret    

00800bbe <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800bbe:	55                   	push   %ebp
  800bbf:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800bc1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bc4:	8b 40 08             	mov    0x8(%eax),%eax
  800bc7:	8d 50 01             	lea    0x1(%eax),%edx
  800bca:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bcd:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800bd0:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bd3:	8b 10                	mov    (%eax),%edx
  800bd5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bd8:	8b 40 04             	mov    0x4(%eax),%eax
  800bdb:	39 c2                	cmp    %eax,%edx
  800bdd:	73 12                	jae    800bf1 <sprintputch+0x33>
		*b->buf++ = ch;
  800bdf:	8b 45 0c             	mov    0xc(%ebp),%eax
  800be2:	8b 00                	mov    (%eax),%eax
  800be4:	8d 48 01             	lea    0x1(%eax),%ecx
  800be7:	8b 55 0c             	mov    0xc(%ebp),%edx
  800bea:	89 0a                	mov    %ecx,(%edx)
  800bec:	8b 55 08             	mov    0x8(%ebp),%edx
  800bef:	88 10                	mov    %dl,(%eax)
}
  800bf1:	90                   	nop
  800bf2:	5d                   	pop    %ebp
  800bf3:	c3                   	ret    

00800bf4 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800bf4:	55                   	push   %ebp
  800bf5:	89 e5                	mov    %esp,%ebp
  800bf7:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800bfa:	8b 45 08             	mov    0x8(%ebp),%eax
  800bfd:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800c00:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c03:	8d 50 ff             	lea    -0x1(%eax),%edx
  800c06:	8b 45 08             	mov    0x8(%ebp),%eax
  800c09:	01 d0                	add    %edx,%eax
  800c0b:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c0e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800c15:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800c19:	74 06                	je     800c21 <vsnprintf+0x2d>
  800c1b:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800c1f:	7f 07                	jg     800c28 <vsnprintf+0x34>
		return -E_INVAL;
  800c21:	b8 03 00 00 00       	mov    $0x3,%eax
  800c26:	eb 20                	jmp    800c48 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800c28:	ff 75 14             	pushl  0x14(%ebp)
  800c2b:	ff 75 10             	pushl  0x10(%ebp)
  800c2e:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800c31:	50                   	push   %eax
  800c32:	68 be 0b 80 00       	push   $0x800bbe
  800c37:	e8 80 fb ff ff       	call   8007bc <vprintfmt>
  800c3c:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800c3f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800c42:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800c45:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800c48:	c9                   	leave  
  800c49:	c3                   	ret    

00800c4a <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800c4a:	55                   	push   %ebp
  800c4b:	89 e5                	mov    %esp,%ebp
  800c4d:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800c50:	8d 45 10             	lea    0x10(%ebp),%eax
  800c53:	83 c0 04             	add    $0x4,%eax
  800c56:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800c59:	8b 45 10             	mov    0x10(%ebp),%eax
  800c5c:	ff 75 f4             	pushl  -0xc(%ebp)
  800c5f:	50                   	push   %eax
  800c60:	ff 75 0c             	pushl  0xc(%ebp)
  800c63:	ff 75 08             	pushl  0x8(%ebp)
  800c66:	e8 89 ff ff ff       	call   800bf4 <vsnprintf>
  800c6b:	83 c4 10             	add    $0x10,%esp
  800c6e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800c71:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800c74:	c9                   	leave  
  800c75:	c3                   	ret    

00800c76 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800c76:	55                   	push   %ebp
  800c77:	89 e5                	mov    %esp,%ebp
  800c79:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800c7c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800c83:	eb 06                	jmp    800c8b <strlen+0x15>
		n++;
  800c85:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800c88:	ff 45 08             	incl   0x8(%ebp)
  800c8b:	8b 45 08             	mov    0x8(%ebp),%eax
  800c8e:	8a 00                	mov    (%eax),%al
  800c90:	84 c0                	test   %al,%al
  800c92:	75 f1                	jne    800c85 <strlen+0xf>
		n++;
	return n;
  800c94:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800c97:	c9                   	leave  
  800c98:	c3                   	ret    

00800c99 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800c99:	55                   	push   %ebp
  800c9a:	89 e5                	mov    %esp,%ebp
  800c9c:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800c9f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800ca6:	eb 09                	jmp    800cb1 <strnlen+0x18>
		n++;
  800ca8:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800cab:	ff 45 08             	incl   0x8(%ebp)
  800cae:	ff 4d 0c             	decl   0xc(%ebp)
  800cb1:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800cb5:	74 09                	je     800cc0 <strnlen+0x27>
  800cb7:	8b 45 08             	mov    0x8(%ebp),%eax
  800cba:	8a 00                	mov    (%eax),%al
  800cbc:	84 c0                	test   %al,%al
  800cbe:	75 e8                	jne    800ca8 <strnlen+0xf>
		n++;
	return n;
  800cc0:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800cc3:	c9                   	leave  
  800cc4:	c3                   	ret    

00800cc5 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800cc5:	55                   	push   %ebp
  800cc6:	89 e5                	mov    %esp,%ebp
  800cc8:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800ccb:	8b 45 08             	mov    0x8(%ebp),%eax
  800cce:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800cd1:	90                   	nop
  800cd2:	8b 45 08             	mov    0x8(%ebp),%eax
  800cd5:	8d 50 01             	lea    0x1(%eax),%edx
  800cd8:	89 55 08             	mov    %edx,0x8(%ebp)
  800cdb:	8b 55 0c             	mov    0xc(%ebp),%edx
  800cde:	8d 4a 01             	lea    0x1(%edx),%ecx
  800ce1:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800ce4:	8a 12                	mov    (%edx),%dl
  800ce6:	88 10                	mov    %dl,(%eax)
  800ce8:	8a 00                	mov    (%eax),%al
  800cea:	84 c0                	test   %al,%al
  800cec:	75 e4                	jne    800cd2 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800cee:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800cf1:	c9                   	leave  
  800cf2:	c3                   	ret    

00800cf3 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800cf3:	55                   	push   %ebp
  800cf4:	89 e5                	mov    %esp,%ebp
  800cf6:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800cf9:	8b 45 08             	mov    0x8(%ebp),%eax
  800cfc:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800cff:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d06:	eb 1f                	jmp    800d27 <strncpy+0x34>
		*dst++ = *src;
  800d08:	8b 45 08             	mov    0x8(%ebp),%eax
  800d0b:	8d 50 01             	lea    0x1(%eax),%edx
  800d0e:	89 55 08             	mov    %edx,0x8(%ebp)
  800d11:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d14:	8a 12                	mov    (%edx),%dl
  800d16:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800d18:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d1b:	8a 00                	mov    (%eax),%al
  800d1d:	84 c0                	test   %al,%al
  800d1f:	74 03                	je     800d24 <strncpy+0x31>
			src++;
  800d21:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800d24:	ff 45 fc             	incl   -0x4(%ebp)
  800d27:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d2a:	3b 45 10             	cmp    0x10(%ebp),%eax
  800d2d:	72 d9                	jb     800d08 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800d2f:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800d32:	c9                   	leave  
  800d33:	c3                   	ret    

00800d34 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800d34:	55                   	push   %ebp
  800d35:	89 e5                	mov    %esp,%ebp
  800d37:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800d3a:	8b 45 08             	mov    0x8(%ebp),%eax
  800d3d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800d40:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800d44:	74 30                	je     800d76 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800d46:	eb 16                	jmp    800d5e <strlcpy+0x2a>
			*dst++ = *src++;
  800d48:	8b 45 08             	mov    0x8(%ebp),%eax
  800d4b:	8d 50 01             	lea    0x1(%eax),%edx
  800d4e:	89 55 08             	mov    %edx,0x8(%ebp)
  800d51:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d54:	8d 4a 01             	lea    0x1(%edx),%ecx
  800d57:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800d5a:	8a 12                	mov    (%edx),%dl
  800d5c:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800d5e:	ff 4d 10             	decl   0x10(%ebp)
  800d61:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800d65:	74 09                	je     800d70 <strlcpy+0x3c>
  800d67:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d6a:	8a 00                	mov    (%eax),%al
  800d6c:	84 c0                	test   %al,%al
  800d6e:	75 d8                	jne    800d48 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800d70:	8b 45 08             	mov    0x8(%ebp),%eax
  800d73:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800d76:	8b 55 08             	mov    0x8(%ebp),%edx
  800d79:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d7c:	29 c2                	sub    %eax,%edx
  800d7e:	89 d0                	mov    %edx,%eax
}
  800d80:	c9                   	leave  
  800d81:	c3                   	ret    

00800d82 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800d82:	55                   	push   %ebp
  800d83:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800d85:	eb 06                	jmp    800d8d <strcmp+0xb>
		p++, q++;
  800d87:	ff 45 08             	incl   0x8(%ebp)
  800d8a:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800d8d:	8b 45 08             	mov    0x8(%ebp),%eax
  800d90:	8a 00                	mov    (%eax),%al
  800d92:	84 c0                	test   %al,%al
  800d94:	74 0e                	je     800da4 <strcmp+0x22>
  800d96:	8b 45 08             	mov    0x8(%ebp),%eax
  800d99:	8a 10                	mov    (%eax),%dl
  800d9b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d9e:	8a 00                	mov    (%eax),%al
  800da0:	38 c2                	cmp    %al,%dl
  800da2:	74 e3                	je     800d87 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800da4:	8b 45 08             	mov    0x8(%ebp),%eax
  800da7:	8a 00                	mov    (%eax),%al
  800da9:	0f b6 d0             	movzbl %al,%edx
  800dac:	8b 45 0c             	mov    0xc(%ebp),%eax
  800daf:	8a 00                	mov    (%eax),%al
  800db1:	0f b6 c0             	movzbl %al,%eax
  800db4:	29 c2                	sub    %eax,%edx
  800db6:	89 d0                	mov    %edx,%eax
}
  800db8:	5d                   	pop    %ebp
  800db9:	c3                   	ret    

00800dba <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800dba:	55                   	push   %ebp
  800dbb:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800dbd:	eb 09                	jmp    800dc8 <strncmp+0xe>
		n--, p++, q++;
  800dbf:	ff 4d 10             	decl   0x10(%ebp)
  800dc2:	ff 45 08             	incl   0x8(%ebp)
  800dc5:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800dc8:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800dcc:	74 17                	je     800de5 <strncmp+0x2b>
  800dce:	8b 45 08             	mov    0x8(%ebp),%eax
  800dd1:	8a 00                	mov    (%eax),%al
  800dd3:	84 c0                	test   %al,%al
  800dd5:	74 0e                	je     800de5 <strncmp+0x2b>
  800dd7:	8b 45 08             	mov    0x8(%ebp),%eax
  800dda:	8a 10                	mov    (%eax),%dl
  800ddc:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ddf:	8a 00                	mov    (%eax),%al
  800de1:	38 c2                	cmp    %al,%dl
  800de3:	74 da                	je     800dbf <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800de5:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800de9:	75 07                	jne    800df2 <strncmp+0x38>
		return 0;
  800deb:	b8 00 00 00 00       	mov    $0x0,%eax
  800df0:	eb 14                	jmp    800e06 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800df2:	8b 45 08             	mov    0x8(%ebp),%eax
  800df5:	8a 00                	mov    (%eax),%al
  800df7:	0f b6 d0             	movzbl %al,%edx
  800dfa:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dfd:	8a 00                	mov    (%eax),%al
  800dff:	0f b6 c0             	movzbl %al,%eax
  800e02:	29 c2                	sub    %eax,%edx
  800e04:	89 d0                	mov    %edx,%eax
}
  800e06:	5d                   	pop    %ebp
  800e07:	c3                   	ret    

00800e08 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800e08:	55                   	push   %ebp
  800e09:	89 e5                	mov    %esp,%ebp
  800e0b:	83 ec 04             	sub    $0x4,%esp
  800e0e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e11:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800e14:	eb 12                	jmp    800e28 <strchr+0x20>
		if (*s == c)
  800e16:	8b 45 08             	mov    0x8(%ebp),%eax
  800e19:	8a 00                	mov    (%eax),%al
  800e1b:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800e1e:	75 05                	jne    800e25 <strchr+0x1d>
			return (char *) s;
  800e20:	8b 45 08             	mov    0x8(%ebp),%eax
  800e23:	eb 11                	jmp    800e36 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800e25:	ff 45 08             	incl   0x8(%ebp)
  800e28:	8b 45 08             	mov    0x8(%ebp),%eax
  800e2b:	8a 00                	mov    (%eax),%al
  800e2d:	84 c0                	test   %al,%al
  800e2f:	75 e5                	jne    800e16 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800e31:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800e36:	c9                   	leave  
  800e37:	c3                   	ret    

00800e38 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800e38:	55                   	push   %ebp
  800e39:	89 e5                	mov    %esp,%ebp
  800e3b:	83 ec 04             	sub    $0x4,%esp
  800e3e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e41:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800e44:	eb 0d                	jmp    800e53 <strfind+0x1b>
		if (*s == c)
  800e46:	8b 45 08             	mov    0x8(%ebp),%eax
  800e49:	8a 00                	mov    (%eax),%al
  800e4b:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800e4e:	74 0e                	je     800e5e <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800e50:	ff 45 08             	incl   0x8(%ebp)
  800e53:	8b 45 08             	mov    0x8(%ebp),%eax
  800e56:	8a 00                	mov    (%eax),%al
  800e58:	84 c0                	test   %al,%al
  800e5a:	75 ea                	jne    800e46 <strfind+0xe>
  800e5c:	eb 01                	jmp    800e5f <strfind+0x27>
		if (*s == c)
			break;
  800e5e:	90                   	nop
	return (char *) s;
  800e5f:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800e62:	c9                   	leave  
  800e63:	c3                   	ret    

00800e64 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800e64:	55                   	push   %ebp
  800e65:	89 e5                	mov    %esp,%ebp
  800e67:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800e6a:	8b 45 08             	mov    0x8(%ebp),%eax
  800e6d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800e70:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800e74:	76 63                	jbe    800ed9 <memset+0x75>
		uint64 data_block = c;
  800e76:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e79:	99                   	cltd   
  800e7a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800e7d:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800e80:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800e83:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800e86:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800e8a:	c1 e0 08             	shl    $0x8,%eax
  800e8d:	09 45 f0             	or     %eax,-0x10(%ebp)
  800e90:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800e93:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800e96:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800e99:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800e9d:	c1 e0 10             	shl    $0x10,%eax
  800ea0:	09 45 f0             	or     %eax,-0x10(%ebp)
  800ea3:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800ea6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ea9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800eac:	89 c2                	mov    %eax,%edx
  800eae:	b8 00 00 00 00       	mov    $0x0,%eax
  800eb3:	09 45 f0             	or     %eax,-0x10(%ebp)
  800eb6:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800eb9:	eb 18                	jmp    800ed3 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800ebb:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800ebe:	8d 41 08             	lea    0x8(%ecx),%eax
  800ec1:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800ec4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ec7:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800eca:	89 01                	mov    %eax,(%ecx)
  800ecc:	89 51 04             	mov    %edx,0x4(%ecx)
  800ecf:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800ed3:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800ed7:	77 e2                	ja     800ebb <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800ed9:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800edd:	74 23                	je     800f02 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800edf:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800ee2:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800ee5:	eb 0e                	jmp    800ef5 <memset+0x91>
			*p8++ = (uint8)c;
  800ee7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800eea:	8d 50 01             	lea    0x1(%eax),%edx
  800eed:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800ef0:	8b 55 0c             	mov    0xc(%ebp),%edx
  800ef3:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800ef5:	8b 45 10             	mov    0x10(%ebp),%eax
  800ef8:	8d 50 ff             	lea    -0x1(%eax),%edx
  800efb:	89 55 10             	mov    %edx,0x10(%ebp)
  800efe:	85 c0                	test   %eax,%eax
  800f00:	75 e5                	jne    800ee7 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800f02:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f05:	c9                   	leave  
  800f06:	c3                   	ret    

00800f07 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800f07:	55                   	push   %ebp
  800f08:	89 e5                	mov    %esp,%ebp
  800f0a:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800f0d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f10:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800f13:	8b 45 08             	mov    0x8(%ebp),%eax
  800f16:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800f19:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f1d:	76 24                	jbe    800f43 <memcpy+0x3c>
		while(n >= 8){
  800f1f:	eb 1c                	jmp    800f3d <memcpy+0x36>
			*d64 = *s64;
  800f21:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f24:	8b 50 04             	mov    0x4(%eax),%edx
  800f27:	8b 00                	mov    (%eax),%eax
  800f29:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  800f2c:	89 01                	mov    %eax,(%ecx)
  800f2e:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  800f31:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  800f35:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  800f39:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  800f3d:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f41:	77 de                	ja     800f21 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  800f43:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f47:	74 31                	je     800f7a <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  800f49:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f4c:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  800f4f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800f52:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  800f55:	eb 16                	jmp    800f6d <memcpy+0x66>
			*d8++ = *s8++;
  800f57:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f5a:	8d 50 01             	lea    0x1(%eax),%edx
  800f5d:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800f60:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f63:	8d 4a 01             	lea    0x1(%edx),%ecx
  800f66:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  800f69:	8a 12                	mov    (%edx),%dl
  800f6b:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  800f6d:	8b 45 10             	mov    0x10(%ebp),%eax
  800f70:	8d 50 ff             	lea    -0x1(%eax),%edx
  800f73:	89 55 10             	mov    %edx,0x10(%ebp)
  800f76:	85 c0                	test   %eax,%eax
  800f78:	75 dd                	jne    800f57 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  800f7a:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f7d:	c9                   	leave  
  800f7e:	c3                   	ret    

00800f7f <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  800f7f:	55                   	push   %ebp
  800f80:	89 e5                	mov    %esp,%ebp
  800f82:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  800f85:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f88:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  800f8b:	8b 45 08             	mov    0x8(%ebp),%eax
  800f8e:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  800f91:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f94:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800f97:	73 50                	jae    800fe9 <memmove+0x6a>
  800f99:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800f9c:	8b 45 10             	mov    0x10(%ebp),%eax
  800f9f:	01 d0                	add    %edx,%eax
  800fa1:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800fa4:	76 43                	jbe    800fe9 <memmove+0x6a>
		s += n;
  800fa6:	8b 45 10             	mov    0x10(%ebp),%eax
  800fa9:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  800fac:	8b 45 10             	mov    0x10(%ebp),%eax
  800faf:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  800fb2:	eb 10                	jmp    800fc4 <memmove+0x45>
			*--d = *--s;
  800fb4:	ff 4d f8             	decl   -0x8(%ebp)
  800fb7:	ff 4d fc             	decl   -0x4(%ebp)
  800fba:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fbd:	8a 10                	mov    (%eax),%dl
  800fbf:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800fc2:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  800fc4:	8b 45 10             	mov    0x10(%ebp),%eax
  800fc7:	8d 50 ff             	lea    -0x1(%eax),%edx
  800fca:	89 55 10             	mov    %edx,0x10(%ebp)
  800fcd:	85 c0                	test   %eax,%eax
  800fcf:	75 e3                	jne    800fb4 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  800fd1:	eb 23                	jmp    800ff6 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  800fd3:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800fd6:	8d 50 01             	lea    0x1(%eax),%edx
  800fd9:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800fdc:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800fdf:	8d 4a 01             	lea    0x1(%edx),%ecx
  800fe2:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  800fe5:	8a 12                	mov    (%edx),%dl
  800fe7:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  800fe9:	8b 45 10             	mov    0x10(%ebp),%eax
  800fec:	8d 50 ff             	lea    -0x1(%eax),%edx
  800fef:	89 55 10             	mov    %edx,0x10(%ebp)
  800ff2:	85 c0                	test   %eax,%eax
  800ff4:	75 dd                	jne    800fd3 <memmove+0x54>
			*d++ = *s++;

	return dst;
  800ff6:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800ff9:	c9                   	leave  
  800ffa:	c3                   	ret    

00800ffb <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  800ffb:	55                   	push   %ebp
  800ffc:	89 e5                	mov    %esp,%ebp
  800ffe:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  801001:	8b 45 08             	mov    0x8(%ebp),%eax
  801004:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  801007:	8b 45 0c             	mov    0xc(%ebp),%eax
  80100a:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  80100d:	eb 2a                	jmp    801039 <memcmp+0x3e>
		if (*s1 != *s2)
  80100f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801012:	8a 10                	mov    (%eax),%dl
  801014:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801017:	8a 00                	mov    (%eax),%al
  801019:	38 c2                	cmp    %al,%dl
  80101b:	74 16                	je     801033 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  80101d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801020:	8a 00                	mov    (%eax),%al
  801022:	0f b6 d0             	movzbl %al,%edx
  801025:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801028:	8a 00                	mov    (%eax),%al
  80102a:	0f b6 c0             	movzbl %al,%eax
  80102d:	29 c2                	sub    %eax,%edx
  80102f:	89 d0                	mov    %edx,%eax
  801031:	eb 18                	jmp    80104b <memcmp+0x50>
		s1++, s2++;
  801033:	ff 45 fc             	incl   -0x4(%ebp)
  801036:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801039:	8b 45 10             	mov    0x10(%ebp),%eax
  80103c:	8d 50 ff             	lea    -0x1(%eax),%edx
  80103f:	89 55 10             	mov    %edx,0x10(%ebp)
  801042:	85 c0                	test   %eax,%eax
  801044:	75 c9                	jne    80100f <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  801046:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80104b:	c9                   	leave  
  80104c:	c3                   	ret    

0080104d <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  80104d:	55                   	push   %ebp
  80104e:	89 e5                	mov    %esp,%ebp
  801050:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  801053:	8b 55 08             	mov    0x8(%ebp),%edx
  801056:	8b 45 10             	mov    0x10(%ebp),%eax
  801059:	01 d0                	add    %edx,%eax
  80105b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  80105e:	eb 15                	jmp    801075 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801060:	8b 45 08             	mov    0x8(%ebp),%eax
  801063:	8a 00                	mov    (%eax),%al
  801065:	0f b6 d0             	movzbl %al,%edx
  801068:	8b 45 0c             	mov    0xc(%ebp),%eax
  80106b:	0f b6 c0             	movzbl %al,%eax
  80106e:	39 c2                	cmp    %eax,%edx
  801070:	74 0d                	je     80107f <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  801072:	ff 45 08             	incl   0x8(%ebp)
  801075:	8b 45 08             	mov    0x8(%ebp),%eax
  801078:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80107b:	72 e3                	jb     801060 <memfind+0x13>
  80107d:	eb 01                	jmp    801080 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  80107f:	90                   	nop
	return (void *) s;
  801080:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801083:	c9                   	leave  
  801084:	c3                   	ret    

00801085 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  801085:	55                   	push   %ebp
  801086:	89 e5                	mov    %esp,%ebp
  801088:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  80108b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801092:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801099:	eb 03                	jmp    80109e <strtol+0x19>
		s++;
  80109b:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80109e:	8b 45 08             	mov    0x8(%ebp),%eax
  8010a1:	8a 00                	mov    (%eax),%al
  8010a3:	3c 20                	cmp    $0x20,%al
  8010a5:	74 f4                	je     80109b <strtol+0x16>
  8010a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8010aa:	8a 00                	mov    (%eax),%al
  8010ac:	3c 09                	cmp    $0x9,%al
  8010ae:	74 eb                	je     80109b <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  8010b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8010b3:	8a 00                	mov    (%eax),%al
  8010b5:	3c 2b                	cmp    $0x2b,%al
  8010b7:	75 05                	jne    8010be <strtol+0x39>
		s++;
  8010b9:	ff 45 08             	incl   0x8(%ebp)
  8010bc:	eb 13                	jmp    8010d1 <strtol+0x4c>
	else if (*s == '-')
  8010be:	8b 45 08             	mov    0x8(%ebp),%eax
  8010c1:	8a 00                	mov    (%eax),%al
  8010c3:	3c 2d                	cmp    $0x2d,%al
  8010c5:	75 0a                	jne    8010d1 <strtol+0x4c>
		s++, neg = 1;
  8010c7:	ff 45 08             	incl   0x8(%ebp)
  8010ca:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  8010d1:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8010d5:	74 06                	je     8010dd <strtol+0x58>
  8010d7:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8010db:	75 20                	jne    8010fd <strtol+0x78>
  8010dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8010e0:	8a 00                	mov    (%eax),%al
  8010e2:	3c 30                	cmp    $0x30,%al
  8010e4:	75 17                	jne    8010fd <strtol+0x78>
  8010e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8010e9:	40                   	inc    %eax
  8010ea:	8a 00                	mov    (%eax),%al
  8010ec:	3c 78                	cmp    $0x78,%al
  8010ee:	75 0d                	jne    8010fd <strtol+0x78>
		s += 2, base = 16;
  8010f0:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  8010f4:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  8010fb:	eb 28                	jmp    801125 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  8010fd:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801101:	75 15                	jne    801118 <strtol+0x93>
  801103:	8b 45 08             	mov    0x8(%ebp),%eax
  801106:	8a 00                	mov    (%eax),%al
  801108:	3c 30                	cmp    $0x30,%al
  80110a:	75 0c                	jne    801118 <strtol+0x93>
		s++, base = 8;
  80110c:	ff 45 08             	incl   0x8(%ebp)
  80110f:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801116:	eb 0d                	jmp    801125 <strtol+0xa0>
	else if (base == 0)
  801118:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80111c:	75 07                	jne    801125 <strtol+0xa0>
		base = 10;
  80111e:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801125:	8b 45 08             	mov    0x8(%ebp),%eax
  801128:	8a 00                	mov    (%eax),%al
  80112a:	3c 2f                	cmp    $0x2f,%al
  80112c:	7e 19                	jle    801147 <strtol+0xc2>
  80112e:	8b 45 08             	mov    0x8(%ebp),%eax
  801131:	8a 00                	mov    (%eax),%al
  801133:	3c 39                	cmp    $0x39,%al
  801135:	7f 10                	jg     801147 <strtol+0xc2>
			dig = *s - '0';
  801137:	8b 45 08             	mov    0x8(%ebp),%eax
  80113a:	8a 00                	mov    (%eax),%al
  80113c:	0f be c0             	movsbl %al,%eax
  80113f:	83 e8 30             	sub    $0x30,%eax
  801142:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801145:	eb 42                	jmp    801189 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801147:	8b 45 08             	mov    0x8(%ebp),%eax
  80114a:	8a 00                	mov    (%eax),%al
  80114c:	3c 60                	cmp    $0x60,%al
  80114e:	7e 19                	jle    801169 <strtol+0xe4>
  801150:	8b 45 08             	mov    0x8(%ebp),%eax
  801153:	8a 00                	mov    (%eax),%al
  801155:	3c 7a                	cmp    $0x7a,%al
  801157:	7f 10                	jg     801169 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801159:	8b 45 08             	mov    0x8(%ebp),%eax
  80115c:	8a 00                	mov    (%eax),%al
  80115e:	0f be c0             	movsbl %al,%eax
  801161:	83 e8 57             	sub    $0x57,%eax
  801164:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801167:	eb 20                	jmp    801189 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801169:	8b 45 08             	mov    0x8(%ebp),%eax
  80116c:	8a 00                	mov    (%eax),%al
  80116e:	3c 40                	cmp    $0x40,%al
  801170:	7e 39                	jle    8011ab <strtol+0x126>
  801172:	8b 45 08             	mov    0x8(%ebp),%eax
  801175:	8a 00                	mov    (%eax),%al
  801177:	3c 5a                	cmp    $0x5a,%al
  801179:	7f 30                	jg     8011ab <strtol+0x126>
			dig = *s - 'A' + 10;
  80117b:	8b 45 08             	mov    0x8(%ebp),%eax
  80117e:	8a 00                	mov    (%eax),%al
  801180:	0f be c0             	movsbl %al,%eax
  801183:	83 e8 37             	sub    $0x37,%eax
  801186:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801189:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80118c:	3b 45 10             	cmp    0x10(%ebp),%eax
  80118f:	7d 19                	jge    8011aa <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801191:	ff 45 08             	incl   0x8(%ebp)
  801194:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801197:	0f af 45 10          	imul   0x10(%ebp),%eax
  80119b:	89 c2                	mov    %eax,%edx
  80119d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8011a0:	01 d0                	add    %edx,%eax
  8011a2:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  8011a5:	e9 7b ff ff ff       	jmp    801125 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  8011aa:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  8011ab:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8011af:	74 08                	je     8011b9 <strtol+0x134>
		*endptr = (char *) s;
  8011b1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011b4:	8b 55 08             	mov    0x8(%ebp),%edx
  8011b7:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  8011b9:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8011bd:	74 07                	je     8011c6 <strtol+0x141>
  8011bf:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011c2:	f7 d8                	neg    %eax
  8011c4:	eb 03                	jmp    8011c9 <strtol+0x144>
  8011c6:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8011c9:	c9                   	leave  
  8011ca:	c3                   	ret    

008011cb <ltostr>:

void
ltostr(long value, char *str)
{
  8011cb:	55                   	push   %ebp
  8011cc:	89 e5                	mov    %esp,%ebp
  8011ce:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  8011d1:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  8011d8:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8011df:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8011e3:	79 13                	jns    8011f8 <ltostr+0x2d>
	{
		neg = 1;
  8011e5:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  8011ec:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011ef:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  8011f2:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  8011f5:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  8011f8:	8b 45 08             	mov    0x8(%ebp),%eax
  8011fb:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801200:	99                   	cltd   
  801201:	f7 f9                	idiv   %ecx
  801203:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801206:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801209:	8d 50 01             	lea    0x1(%eax),%edx
  80120c:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80120f:	89 c2                	mov    %eax,%edx
  801211:	8b 45 0c             	mov    0xc(%ebp),%eax
  801214:	01 d0                	add    %edx,%eax
  801216:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801219:	83 c2 30             	add    $0x30,%edx
  80121c:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  80121e:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801221:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801226:	f7 e9                	imul   %ecx
  801228:	c1 fa 02             	sar    $0x2,%edx
  80122b:	89 c8                	mov    %ecx,%eax
  80122d:	c1 f8 1f             	sar    $0x1f,%eax
  801230:	29 c2                	sub    %eax,%edx
  801232:	89 d0                	mov    %edx,%eax
  801234:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801237:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80123b:	75 bb                	jne    8011f8 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  80123d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801244:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801247:	48                   	dec    %eax
  801248:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  80124b:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80124f:	74 3d                	je     80128e <ltostr+0xc3>
		start = 1 ;
  801251:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801258:	eb 34                	jmp    80128e <ltostr+0xc3>
	{
		char tmp = str[start] ;
  80125a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80125d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801260:	01 d0                	add    %edx,%eax
  801262:	8a 00                	mov    (%eax),%al
  801264:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801267:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80126a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80126d:	01 c2                	add    %eax,%edx
  80126f:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801272:	8b 45 0c             	mov    0xc(%ebp),%eax
  801275:	01 c8                	add    %ecx,%eax
  801277:	8a 00                	mov    (%eax),%al
  801279:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  80127b:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80127e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801281:	01 c2                	add    %eax,%edx
  801283:	8a 45 eb             	mov    -0x15(%ebp),%al
  801286:	88 02                	mov    %al,(%edx)
		start++ ;
  801288:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  80128b:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  80128e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801291:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801294:	7c c4                	jl     80125a <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801296:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801299:	8b 45 0c             	mov    0xc(%ebp),%eax
  80129c:	01 d0                	add    %edx,%eax
  80129e:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  8012a1:	90                   	nop
  8012a2:	c9                   	leave  
  8012a3:	c3                   	ret    

008012a4 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  8012a4:	55                   	push   %ebp
  8012a5:	89 e5                	mov    %esp,%ebp
  8012a7:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  8012aa:	ff 75 08             	pushl  0x8(%ebp)
  8012ad:	e8 c4 f9 ff ff       	call   800c76 <strlen>
  8012b2:	83 c4 04             	add    $0x4,%esp
  8012b5:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  8012b8:	ff 75 0c             	pushl  0xc(%ebp)
  8012bb:	e8 b6 f9 ff ff       	call   800c76 <strlen>
  8012c0:	83 c4 04             	add    $0x4,%esp
  8012c3:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  8012c6:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8012cd:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8012d4:	eb 17                	jmp    8012ed <strcconcat+0x49>
		final[s] = str1[s] ;
  8012d6:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8012d9:	8b 45 10             	mov    0x10(%ebp),%eax
  8012dc:	01 c2                	add    %eax,%edx
  8012de:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8012e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8012e4:	01 c8                	add    %ecx,%eax
  8012e6:	8a 00                	mov    (%eax),%al
  8012e8:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  8012ea:	ff 45 fc             	incl   -0x4(%ebp)
  8012ed:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8012f0:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8012f3:	7c e1                	jl     8012d6 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  8012f5:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  8012fc:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801303:	eb 1f                	jmp    801324 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801305:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801308:	8d 50 01             	lea    0x1(%eax),%edx
  80130b:	89 55 fc             	mov    %edx,-0x4(%ebp)
  80130e:	89 c2                	mov    %eax,%edx
  801310:	8b 45 10             	mov    0x10(%ebp),%eax
  801313:	01 c2                	add    %eax,%edx
  801315:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801318:	8b 45 0c             	mov    0xc(%ebp),%eax
  80131b:	01 c8                	add    %ecx,%eax
  80131d:	8a 00                	mov    (%eax),%al
  80131f:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801321:	ff 45 f8             	incl   -0x8(%ebp)
  801324:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801327:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80132a:	7c d9                	jl     801305 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  80132c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80132f:	8b 45 10             	mov    0x10(%ebp),%eax
  801332:	01 d0                	add    %edx,%eax
  801334:	c6 00 00             	movb   $0x0,(%eax)
}
  801337:	90                   	nop
  801338:	c9                   	leave  
  801339:	c3                   	ret    

0080133a <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  80133a:	55                   	push   %ebp
  80133b:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  80133d:	8b 45 14             	mov    0x14(%ebp),%eax
  801340:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801346:	8b 45 14             	mov    0x14(%ebp),%eax
  801349:	8b 00                	mov    (%eax),%eax
  80134b:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801352:	8b 45 10             	mov    0x10(%ebp),%eax
  801355:	01 d0                	add    %edx,%eax
  801357:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  80135d:	eb 0c                	jmp    80136b <strsplit+0x31>
			*string++ = 0;
  80135f:	8b 45 08             	mov    0x8(%ebp),%eax
  801362:	8d 50 01             	lea    0x1(%eax),%edx
  801365:	89 55 08             	mov    %edx,0x8(%ebp)
  801368:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  80136b:	8b 45 08             	mov    0x8(%ebp),%eax
  80136e:	8a 00                	mov    (%eax),%al
  801370:	84 c0                	test   %al,%al
  801372:	74 18                	je     80138c <strsplit+0x52>
  801374:	8b 45 08             	mov    0x8(%ebp),%eax
  801377:	8a 00                	mov    (%eax),%al
  801379:	0f be c0             	movsbl %al,%eax
  80137c:	50                   	push   %eax
  80137d:	ff 75 0c             	pushl  0xc(%ebp)
  801380:	e8 83 fa ff ff       	call   800e08 <strchr>
  801385:	83 c4 08             	add    $0x8,%esp
  801388:	85 c0                	test   %eax,%eax
  80138a:	75 d3                	jne    80135f <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  80138c:	8b 45 08             	mov    0x8(%ebp),%eax
  80138f:	8a 00                	mov    (%eax),%al
  801391:	84 c0                	test   %al,%al
  801393:	74 5a                	je     8013ef <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801395:	8b 45 14             	mov    0x14(%ebp),%eax
  801398:	8b 00                	mov    (%eax),%eax
  80139a:	83 f8 0f             	cmp    $0xf,%eax
  80139d:	75 07                	jne    8013a6 <strsplit+0x6c>
		{
			return 0;
  80139f:	b8 00 00 00 00       	mov    $0x0,%eax
  8013a4:	eb 66                	jmp    80140c <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  8013a6:	8b 45 14             	mov    0x14(%ebp),%eax
  8013a9:	8b 00                	mov    (%eax),%eax
  8013ab:	8d 48 01             	lea    0x1(%eax),%ecx
  8013ae:	8b 55 14             	mov    0x14(%ebp),%edx
  8013b1:	89 0a                	mov    %ecx,(%edx)
  8013b3:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8013ba:	8b 45 10             	mov    0x10(%ebp),%eax
  8013bd:	01 c2                	add    %eax,%edx
  8013bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8013c2:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  8013c4:	eb 03                	jmp    8013c9 <strsplit+0x8f>
			string++;
  8013c6:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  8013c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8013cc:	8a 00                	mov    (%eax),%al
  8013ce:	84 c0                	test   %al,%al
  8013d0:	74 8b                	je     80135d <strsplit+0x23>
  8013d2:	8b 45 08             	mov    0x8(%ebp),%eax
  8013d5:	8a 00                	mov    (%eax),%al
  8013d7:	0f be c0             	movsbl %al,%eax
  8013da:	50                   	push   %eax
  8013db:	ff 75 0c             	pushl  0xc(%ebp)
  8013de:	e8 25 fa ff ff       	call   800e08 <strchr>
  8013e3:	83 c4 08             	add    $0x8,%esp
  8013e6:	85 c0                	test   %eax,%eax
  8013e8:	74 dc                	je     8013c6 <strsplit+0x8c>
			string++;
	}
  8013ea:	e9 6e ff ff ff       	jmp    80135d <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  8013ef:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  8013f0:	8b 45 14             	mov    0x14(%ebp),%eax
  8013f3:	8b 00                	mov    (%eax),%eax
  8013f5:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8013fc:	8b 45 10             	mov    0x10(%ebp),%eax
  8013ff:	01 d0                	add    %edx,%eax
  801401:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801407:	b8 01 00 00 00       	mov    $0x1,%eax
}
  80140c:	c9                   	leave  
  80140d:	c3                   	ret    

0080140e <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  80140e:	55                   	push   %ebp
  80140f:	89 e5                	mov    %esp,%ebp
  801411:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801414:	8b 45 08             	mov    0x8(%ebp),%eax
  801417:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  80141a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801421:	eb 4a                	jmp    80146d <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801423:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801426:	8b 45 08             	mov    0x8(%ebp),%eax
  801429:	01 c2                	add    %eax,%edx
  80142b:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80142e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801431:	01 c8                	add    %ecx,%eax
  801433:	8a 00                	mov    (%eax),%al
  801435:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801437:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80143a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80143d:	01 d0                	add    %edx,%eax
  80143f:	8a 00                	mov    (%eax),%al
  801441:	3c 40                	cmp    $0x40,%al
  801443:	7e 25                	jle    80146a <str2lower+0x5c>
  801445:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801448:	8b 45 0c             	mov    0xc(%ebp),%eax
  80144b:	01 d0                	add    %edx,%eax
  80144d:	8a 00                	mov    (%eax),%al
  80144f:	3c 5a                	cmp    $0x5a,%al
  801451:	7f 17                	jg     80146a <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801453:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801456:	8b 45 08             	mov    0x8(%ebp),%eax
  801459:	01 d0                	add    %edx,%eax
  80145b:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80145e:	8b 55 08             	mov    0x8(%ebp),%edx
  801461:	01 ca                	add    %ecx,%edx
  801463:	8a 12                	mov    (%edx),%dl
  801465:	83 c2 20             	add    $0x20,%edx
  801468:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  80146a:	ff 45 fc             	incl   -0x4(%ebp)
  80146d:	ff 75 0c             	pushl  0xc(%ebp)
  801470:	e8 01 f8 ff ff       	call   800c76 <strlen>
  801475:	83 c4 04             	add    $0x4,%esp
  801478:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80147b:	7f a6                	jg     801423 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  80147d:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801480:	c9                   	leave  
  801481:	c3                   	ret    

00801482 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801482:	55                   	push   %ebp
  801483:	89 e5                	mov    %esp,%ebp
  801485:	57                   	push   %edi
  801486:	56                   	push   %esi
  801487:	53                   	push   %ebx
  801488:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  80148b:	8b 45 08             	mov    0x8(%ebp),%eax
  80148e:	8b 55 0c             	mov    0xc(%ebp),%edx
  801491:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801494:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801497:	8b 7d 18             	mov    0x18(%ebp),%edi
  80149a:	8b 75 1c             	mov    0x1c(%ebp),%esi
  80149d:	cd 30                	int    $0x30
  80149f:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8014a2:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8014a5:	83 c4 10             	add    $0x10,%esp
  8014a8:	5b                   	pop    %ebx
  8014a9:	5e                   	pop    %esi
  8014aa:	5f                   	pop    %edi
  8014ab:	5d                   	pop    %ebp
  8014ac:	c3                   	ret    

008014ad <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  8014ad:	55                   	push   %ebp
  8014ae:	89 e5                	mov    %esp,%ebp
  8014b0:	83 ec 04             	sub    $0x4,%esp
  8014b3:	8b 45 10             	mov    0x10(%ebp),%eax
  8014b6:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  8014b9:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8014bc:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8014c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8014c3:	6a 00                	push   $0x0
  8014c5:	51                   	push   %ecx
  8014c6:	52                   	push   %edx
  8014c7:	ff 75 0c             	pushl  0xc(%ebp)
  8014ca:	50                   	push   %eax
  8014cb:	6a 00                	push   $0x0
  8014cd:	e8 b0 ff ff ff       	call   801482 <syscall>
  8014d2:	83 c4 18             	add    $0x18,%esp
}
  8014d5:	90                   	nop
  8014d6:	c9                   	leave  
  8014d7:	c3                   	ret    

008014d8 <sys_cgetc>:

int
sys_cgetc(void)
{
  8014d8:	55                   	push   %ebp
  8014d9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8014db:	6a 00                	push   $0x0
  8014dd:	6a 00                	push   $0x0
  8014df:	6a 00                	push   $0x0
  8014e1:	6a 00                	push   $0x0
  8014e3:	6a 00                	push   $0x0
  8014e5:	6a 02                	push   $0x2
  8014e7:	e8 96 ff ff ff       	call   801482 <syscall>
  8014ec:	83 c4 18             	add    $0x18,%esp
}
  8014ef:	c9                   	leave  
  8014f0:	c3                   	ret    

008014f1 <sys_lock_cons>:

void sys_lock_cons(void)
{
  8014f1:	55                   	push   %ebp
  8014f2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  8014f4:	6a 00                	push   $0x0
  8014f6:	6a 00                	push   $0x0
  8014f8:	6a 00                	push   $0x0
  8014fa:	6a 00                	push   $0x0
  8014fc:	6a 00                	push   $0x0
  8014fe:	6a 03                	push   $0x3
  801500:	e8 7d ff ff ff       	call   801482 <syscall>
  801505:	83 c4 18             	add    $0x18,%esp
}
  801508:	90                   	nop
  801509:	c9                   	leave  
  80150a:	c3                   	ret    

0080150b <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  80150b:	55                   	push   %ebp
  80150c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  80150e:	6a 00                	push   $0x0
  801510:	6a 00                	push   $0x0
  801512:	6a 00                	push   $0x0
  801514:	6a 00                	push   $0x0
  801516:	6a 00                	push   $0x0
  801518:	6a 04                	push   $0x4
  80151a:	e8 63 ff ff ff       	call   801482 <syscall>
  80151f:	83 c4 18             	add    $0x18,%esp
}
  801522:	90                   	nop
  801523:	c9                   	leave  
  801524:	c3                   	ret    

00801525 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801525:	55                   	push   %ebp
  801526:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801528:	8b 55 0c             	mov    0xc(%ebp),%edx
  80152b:	8b 45 08             	mov    0x8(%ebp),%eax
  80152e:	6a 00                	push   $0x0
  801530:	6a 00                	push   $0x0
  801532:	6a 00                	push   $0x0
  801534:	52                   	push   %edx
  801535:	50                   	push   %eax
  801536:	6a 08                	push   $0x8
  801538:	e8 45 ff ff ff       	call   801482 <syscall>
  80153d:	83 c4 18             	add    $0x18,%esp
}
  801540:	c9                   	leave  
  801541:	c3                   	ret    

00801542 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801542:	55                   	push   %ebp
  801543:	89 e5                	mov    %esp,%ebp
  801545:	56                   	push   %esi
  801546:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801547:	8b 75 18             	mov    0x18(%ebp),%esi
  80154a:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80154d:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801550:	8b 55 0c             	mov    0xc(%ebp),%edx
  801553:	8b 45 08             	mov    0x8(%ebp),%eax
  801556:	56                   	push   %esi
  801557:	53                   	push   %ebx
  801558:	51                   	push   %ecx
  801559:	52                   	push   %edx
  80155a:	50                   	push   %eax
  80155b:	6a 09                	push   $0x9
  80155d:	e8 20 ff ff ff       	call   801482 <syscall>
  801562:	83 c4 18             	add    $0x18,%esp
}
  801565:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801568:	5b                   	pop    %ebx
  801569:	5e                   	pop    %esi
  80156a:	5d                   	pop    %ebp
  80156b:	c3                   	ret    

0080156c <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  80156c:	55                   	push   %ebp
  80156d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  80156f:	6a 00                	push   $0x0
  801571:	6a 00                	push   $0x0
  801573:	6a 00                	push   $0x0
  801575:	6a 00                	push   $0x0
  801577:	ff 75 08             	pushl  0x8(%ebp)
  80157a:	6a 0a                	push   $0xa
  80157c:	e8 01 ff ff ff       	call   801482 <syscall>
  801581:	83 c4 18             	add    $0x18,%esp
}
  801584:	c9                   	leave  
  801585:	c3                   	ret    

00801586 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801586:	55                   	push   %ebp
  801587:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801589:	6a 00                	push   $0x0
  80158b:	6a 00                	push   $0x0
  80158d:	6a 00                	push   $0x0
  80158f:	ff 75 0c             	pushl  0xc(%ebp)
  801592:	ff 75 08             	pushl  0x8(%ebp)
  801595:	6a 0b                	push   $0xb
  801597:	e8 e6 fe ff ff       	call   801482 <syscall>
  80159c:	83 c4 18             	add    $0x18,%esp
}
  80159f:	c9                   	leave  
  8015a0:	c3                   	ret    

008015a1 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8015a1:	55                   	push   %ebp
  8015a2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8015a4:	6a 00                	push   $0x0
  8015a6:	6a 00                	push   $0x0
  8015a8:	6a 00                	push   $0x0
  8015aa:	6a 00                	push   $0x0
  8015ac:	6a 00                	push   $0x0
  8015ae:	6a 0c                	push   $0xc
  8015b0:	e8 cd fe ff ff       	call   801482 <syscall>
  8015b5:	83 c4 18             	add    $0x18,%esp
}
  8015b8:	c9                   	leave  
  8015b9:	c3                   	ret    

008015ba <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8015ba:	55                   	push   %ebp
  8015bb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8015bd:	6a 00                	push   $0x0
  8015bf:	6a 00                	push   $0x0
  8015c1:	6a 00                	push   $0x0
  8015c3:	6a 00                	push   $0x0
  8015c5:	6a 00                	push   $0x0
  8015c7:	6a 0d                	push   $0xd
  8015c9:	e8 b4 fe ff ff       	call   801482 <syscall>
  8015ce:	83 c4 18             	add    $0x18,%esp
}
  8015d1:	c9                   	leave  
  8015d2:	c3                   	ret    

008015d3 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  8015d3:	55                   	push   %ebp
  8015d4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  8015d6:	6a 00                	push   $0x0
  8015d8:	6a 00                	push   $0x0
  8015da:	6a 00                	push   $0x0
  8015dc:	6a 00                	push   $0x0
  8015de:	6a 00                	push   $0x0
  8015e0:	6a 0e                	push   $0xe
  8015e2:	e8 9b fe ff ff       	call   801482 <syscall>
  8015e7:	83 c4 18             	add    $0x18,%esp
}
  8015ea:	c9                   	leave  
  8015eb:	c3                   	ret    

008015ec <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8015ec:	55                   	push   %ebp
  8015ed:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  8015ef:	6a 00                	push   $0x0
  8015f1:	6a 00                	push   $0x0
  8015f3:	6a 00                	push   $0x0
  8015f5:	6a 00                	push   $0x0
  8015f7:	6a 00                	push   $0x0
  8015f9:	6a 0f                	push   $0xf
  8015fb:	e8 82 fe ff ff       	call   801482 <syscall>
  801600:	83 c4 18             	add    $0x18,%esp
}
  801603:	c9                   	leave  
  801604:	c3                   	ret    

00801605 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801605:	55                   	push   %ebp
  801606:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801608:	6a 00                	push   $0x0
  80160a:	6a 00                	push   $0x0
  80160c:	6a 00                	push   $0x0
  80160e:	6a 00                	push   $0x0
  801610:	ff 75 08             	pushl  0x8(%ebp)
  801613:	6a 10                	push   $0x10
  801615:	e8 68 fe ff ff       	call   801482 <syscall>
  80161a:	83 c4 18             	add    $0x18,%esp
}
  80161d:	c9                   	leave  
  80161e:	c3                   	ret    

0080161f <sys_scarce_memory>:

void sys_scarce_memory()
{
  80161f:	55                   	push   %ebp
  801620:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801622:	6a 00                	push   $0x0
  801624:	6a 00                	push   $0x0
  801626:	6a 00                	push   $0x0
  801628:	6a 00                	push   $0x0
  80162a:	6a 00                	push   $0x0
  80162c:	6a 11                	push   $0x11
  80162e:	e8 4f fe ff ff       	call   801482 <syscall>
  801633:	83 c4 18             	add    $0x18,%esp
}
  801636:	90                   	nop
  801637:	c9                   	leave  
  801638:	c3                   	ret    

00801639 <sys_cputc>:

void
sys_cputc(const char c)
{
  801639:	55                   	push   %ebp
  80163a:	89 e5                	mov    %esp,%ebp
  80163c:	83 ec 04             	sub    $0x4,%esp
  80163f:	8b 45 08             	mov    0x8(%ebp),%eax
  801642:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801645:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801649:	6a 00                	push   $0x0
  80164b:	6a 00                	push   $0x0
  80164d:	6a 00                	push   $0x0
  80164f:	6a 00                	push   $0x0
  801651:	50                   	push   %eax
  801652:	6a 01                	push   $0x1
  801654:	e8 29 fe ff ff       	call   801482 <syscall>
  801659:	83 c4 18             	add    $0x18,%esp
}
  80165c:	90                   	nop
  80165d:	c9                   	leave  
  80165e:	c3                   	ret    

0080165f <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  80165f:	55                   	push   %ebp
  801660:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801662:	6a 00                	push   $0x0
  801664:	6a 00                	push   $0x0
  801666:	6a 00                	push   $0x0
  801668:	6a 00                	push   $0x0
  80166a:	6a 00                	push   $0x0
  80166c:	6a 14                	push   $0x14
  80166e:	e8 0f fe ff ff       	call   801482 <syscall>
  801673:	83 c4 18             	add    $0x18,%esp
}
  801676:	90                   	nop
  801677:	c9                   	leave  
  801678:	c3                   	ret    

00801679 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801679:	55                   	push   %ebp
  80167a:	89 e5                	mov    %esp,%ebp
  80167c:	83 ec 04             	sub    $0x4,%esp
  80167f:	8b 45 10             	mov    0x10(%ebp),%eax
  801682:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801685:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801688:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80168c:	8b 45 08             	mov    0x8(%ebp),%eax
  80168f:	6a 00                	push   $0x0
  801691:	51                   	push   %ecx
  801692:	52                   	push   %edx
  801693:	ff 75 0c             	pushl  0xc(%ebp)
  801696:	50                   	push   %eax
  801697:	6a 15                	push   $0x15
  801699:	e8 e4 fd ff ff       	call   801482 <syscall>
  80169e:	83 c4 18             	add    $0x18,%esp
}
  8016a1:	c9                   	leave  
  8016a2:	c3                   	ret    

008016a3 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8016a3:	55                   	push   %ebp
  8016a4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8016a6:	8b 55 10             	mov    0x10(%ebp),%edx
  8016a9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016ac:	6a 00                	push   $0x0
  8016ae:	6a 00                	push   $0x0
  8016b0:	52                   	push   %edx
  8016b1:	50                   	push   %eax
  8016b2:	ff 75 08             	pushl  0x8(%ebp)
  8016b5:	6a 16                	push   $0x16
  8016b7:	e8 c6 fd ff ff       	call   801482 <syscall>
  8016bc:	83 c4 18             	add    $0x18,%esp
}
  8016bf:	c9                   	leave  
  8016c0:	c3                   	ret    

008016c1 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8016c1:	55                   	push   %ebp
  8016c2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8016c4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8016ca:	6a 00                	push   $0x0
  8016cc:	6a 00                	push   $0x0
  8016ce:	6a 00                	push   $0x0
  8016d0:	52                   	push   %edx
  8016d1:	50                   	push   %eax
  8016d2:	6a 17                	push   $0x17
  8016d4:	e8 a9 fd ff ff       	call   801482 <syscall>
  8016d9:	83 c4 18             	add    $0x18,%esp
}
  8016dc:	c9                   	leave  
  8016dd:	c3                   	ret    

008016de <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  8016de:	55                   	push   %ebp
  8016df:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8016e1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8016e7:	6a 00                	push   $0x0
  8016e9:	6a 00                	push   $0x0
  8016eb:	6a 00                	push   $0x0
  8016ed:	52                   	push   %edx
  8016ee:	50                   	push   %eax
  8016ef:	6a 18                	push   $0x18
  8016f1:	e8 8c fd ff ff       	call   801482 <syscall>
  8016f6:	83 c4 18             	add    $0x18,%esp
}
  8016f9:	c9                   	leave  
  8016fa:	c3                   	ret    

008016fb <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8016fb:	55                   	push   %ebp
  8016fc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8016fe:	8b 45 08             	mov    0x8(%ebp),%eax
  801701:	6a 00                	push   $0x0
  801703:	ff 75 14             	pushl  0x14(%ebp)
  801706:	ff 75 10             	pushl  0x10(%ebp)
  801709:	ff 75 0c             	pushl  0xc(%ebp)
  80170c:	50                   	push   %eax
  80170d:	6a 19                	push   $0x19
  80170f:	e8 6e fd ff ff       	call   801482 <syscall>
  801714:	83 c4 18             	add    $0x18,%esp
}
  801717:	c9                   	leave  
  801718:	c3                   	ret    

00801719 <sys_run_env>:

void sys_run_env(int32 envId)
{
  801719:	55                   	push   %ebp
  80171a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  80171c:	8b 45 08             	mov    0x8(%ebp),%eax
  80171f:	6a 00                	push   $0x0
  801721:	6a 00                	push   $0x0
  801723:	6a 00                	push   $0x0
  801725:	6a 00                	push   $0x0
  801727:	50                   	push   %eax
  801728:	6a 1a                	push   $0x1a
  80172a:	e8 53 fd ff ff       	call   801482 <syscall>
  80172f:	83 c4 18             	add    $0x18,%esp
}
  801732:	90                   	nop
  801733:	c9                   	leave  
  801734:	c3                   	ret    

00801735 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801735:	55                   	push   %ebp
  801736:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801738:	8b 45 08             	mov    0x8(%ebp),%eax
  80173b:	6a 00                	push   $0x0
  80173d:	6a 00                	push   $0x0
  80173f:	6a 00                	push   $0x0
  801741:	6a 00                	push   $0x0
  801743:	50                   	push   %eax
  801744:	6a 1b                	push   $0x1b
  801746:	e8 37 fd ff ff       	call   801482 <syscall>
  80174b:	83 c4 18             	add    $0x18,%esp
}
  80174e:	c9                   	leave  
  80174f:	c3                   	ret    

00801750 <sys_getenvid>:

int32 sys_getenvid(void)
{
  801750:	55                   	push   %ebp
  801751:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  801753:	6a 00                	push   $0x0
  801755:	6a 00                	push   $0x0
  801757:	6a 00                	push   $0x0
  801759:	6a 00                	push   $0x0
  80175b:	6a 00                	push   $0x0
  80175d:	6a 05                	push   $0x5
  80175f:	e8 1e fd ff ff       	call   801482 <syscall>
  801764:	83 c4 18             	add    $0x18,%esp
}
  801767:	c9                   	leave  
  801768:	c3                   	ret    

00801769 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801769:	55                   	push   %ebp
  80176a:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  80176c:	6a 00                	push   $0x0
  80176e:	6a 00                	push   $0x0
  801770:	6a 00                	push   $0x0
  801772:	6a 00                	push   $0x0
  801774:	6a 00                	push   $0x0
  801776:	6a 06                	push   $0x6
  801778:	e8 05 fd ff ff       	call   801482 <syscall>
  80177d:	83 c4 18             	add    $0x18,%esp
}
  801780:	c9                   	leave  
  801781:	c3                   	ret    

00801782 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801782:	55                   	push   %ebp
  801783:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801785:	6a 00                	push   $0x0
  801787:	6a 00                	push   $0x0
  801789:	6a 00                	push   $0x0
  80178b:	6a 00                	push   $0x0
  80178d:	6a 00                	push   $0x0
  80178f:	6a 07                	push   $0x7
  801791:	e8 ec fc ff ff       	call   801482 <syscall>
  801796:	83 c4 18             	add    $0x18,%esp
}
  801799:	c9                   	leave  
  80179a:	c3                   	ret    

0080179b <sys_exit_env>:


void sys_exit_env(void)
{
  80179b:	55                   	push   %ebp
  80179c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  80179e:	6a 00                	push   $0x0
  8017a0:	6a 00                	push   $0x0
  8017a2:	6a 00                	push   $0x0
  8017a4:	6a 00                	push   $0x0
  8017a6:	6a 00                	push   $0x0
  8017a8:	6a 1c                	push   $0x1c
  8017aa:	e8 d3 fc ff ff       	call   801482 <syscall>
  8017af:	83 c4 18             	add    $0x18,%esp
}
  8017b2:	90                   	nop
  8017b3:	c9                   	leave  
  8017b4:	c3                   	ret    

008017b5 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8017b5:	55                   	push   %ebp
  8017b6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8017b8:	6a 00                	push   $0x0
  8017ba:	6a 00                	push   $0x0
  8017bc:	ff 75 10             	pushl  0x10(%ebp)
  8017bf:	ff 75 0c             	pushl  0xc(%ebp)
  8017c2:	ff 75 08             	pushl  0x8(%ebp)
  8017c5:	6a 13                	push   $0x13
  8017c7:	e8 b6 fc ff ff       	call   801482 <syscall>
  8017cc:	83 c4 18             	add    $0x18,%esp
	return ;
  8017cf:	90                   	nop
}
  8017d0:	c9                   	leave  
  8017d1:	c3                   	ret    

008017d2 <sys_rcr2>:
uint32 sys_rcr2()
{
  8017d2:	55                   	push   %ebp
  8017d3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8017d5:	6a 00                	push   $0x0
  8017d7:	6a 00                	push   $0x0
  8017d9:	6a 00                	push   $0x0
  8017db:	6a 00                	push   $0x0
  8017dd:	6a 00                	push   $0x0
  8017df:	6a 1e                	push   $0x1e
  8017e1:	e8 9c fc ff ff       	call   801482 <syscall>
  8017e6:	83 c4 18             	add    $0x18,%esp
}
  8017e9:	c9                   	leave  
  8017ea:	c3                   	ret    

008017eb <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8017eb:	55                   	push   %ebp
  8017ec:	89 e5                	mov    %esp,%ebp
  8017ee:	83 ec 04             	sub    $0x4,%esp
  8017f1:	8b 45 08             	mov    0x8(%ebp),%eax
  8017f4:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8017f7:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8017fb:	6a 00                	push   $0x0
  8017fd:	6a 00                	push   $0x0
  8017ff:	6a 00                	push   $0x0
  801801:	6a 00                	push   $0x0
  801803:	50                   	push   %eax
  801804:	6a 1f                	push   $0x1f
  801806:	e8 77 fc ff ff       	call   801482 <syscall>
  80180b:	83 c4 18             	add    $0x18,%esp
	return ;
  80180e:	90                   	nop
}
  80180f:	c9                   	leave  
  801810:	c3                   	ret    

00801811 <rsttst>:
void rsttst()
{
  801811:	55                   	push   %ebp
  801812:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801814:	6a 00                	push   $0x0
  801816:	6a 00                	push   $0x0
  801818:	6a 00                	push   $0x0
  80181a:	6a 00                	push   $0x0
  80181c:	6a 00                	push   $0x0
  80181e:	6a 21                	push   $0x21
  801820:	e8 5d fc ff ff       	call   801482 <syscall>
  801825:	83 c4 18             	add    $0x18,%esp
	return ;
  801828:	90                   	nop
}
  801829:	c9                   	leave  
  80182a:	c3                   	ret    

0080182b <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  80182b:	55                   	push   %ebp
  80182c:	89 e5                	mov    %esp,%ebp
  80182e:	83 ec 04             	sub    $0x4,%esp
  801831:	8b 45 14             	mov    0x14(%ebp),%eax
  801834:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801837:	8b 55 18             	mov    0x18(%ebp),%edx
  80183a:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80183e:	52                   	push   %edx
  80183f:	50                   	push   %eax
  801840:	ff 75 10             	pushl  0x10(%ebp)
  801843:	ff 75 0c             	pushl  0xc(%ebp)
  801846:	ff 75 08             	pushl  0x8(%ebp)
  801849:	6a 20                	push   $0x20
  80184b:	e8 32 fc ff ff       	call   801482 <syscall>
  801850:	83 c4 18             	add    $0x18,%esp
	return ;
  801853:	90                   	nop
}
  801854:	c9                   	leave  
  801855:	c3                   	ret    

00801856 <chktst>:
void chktst(uint32 n)
{
  801856:	55                   	push   %ebp
  801857:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801859:	6a 00                	push   $0x0
  80185b:	6a 00                	push   $0x0
  80185d:	6a 00                	push   $0x0
  80185f:	6a 00                	push   $0x0
  801861:	ff 75 08             	pushl  0x8(%ebp)
  801864:	6a 22                	push   $0x22
  801866:	e8 17 fc ff ff       	call   801482 <syscall>
  80186b:	83 c4 18             	add    $0x18,%esp
	return ;
  80186e:	90                   	nop
}
  80186f:	c9                   	leave  
  801870:	c3                   	ret    

00801871 <inctst>:

void inctst()
{
  801871:	55                   	push   %ebp
  801872:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801874:	6a 00                	push   $0x0
  801876:	6a 00                	push   $0x0
  801878:	6a 00                	push   $0x0
  80187a:	6a 00                	push   $0x0
  80187c:	6a 00                	push   $0x0
  80187e:	6a 23                	push   $0x23
  801880:	e8 fd fb ff ff       	call   801482 <syscall>
  801885:	83 c4 18             	add    $0x18,%esp
	return ;
  801888:	90                   	nop
}
  801889:	c9                   	leave  
  80188a:	c3                   	ret    

0080188b <gettst>:
uint32 gettst()
{
  80188b:	55                   	push   %ebp
  80188c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  80188e:	6a 00                	push   $0x0
  801890:	6a 00                	push   $0x0
  801892:	6a 00                	push   $0x0
  801894:	6a 00                	push   $0x0
  801896:	6a 00                	push   $0x0
  801898:	6a 24                	push   $0x24
  80189a:	e8 e3 fb ff ff       	call   801482 <syscall>
  80189f:	83 c4 18             	add    $0x18,%esp
}
  8018a2:	c9                   	leave  
  8018a3:	c3                   	ret    

008018a4 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  8018a4:	55                   	push   %ebp
  8018a5:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  8018a7:	6a 00                	push   $0x0
  8018a9:	6a 00                	push   $0x0
  8018ab:	6a 00                	push   $0x0
  8018ad:	6a 00                	push   $0x0
  8018af:	6a 00                	push   $0x0
  8018b1:	6a 25                	push   $0x25
  8018b3:	e8 ca fb ff ff       	call   801482 <syscall>
  8018b8:	83 c4 18             	add    $0x18,%esp
  8018bb:	a3 48 30 80 00       	mov    %eax,0x803048
	return uheapPlaceStrategy ;
  8018c0:	a1 48 30 80 00       	mov    0x803048,%eax
}
  8018c5:	c9                   	leave  
  8018c6:	c3                   	ret    

008018c7 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  8018c7:	55                   	push   %ebp
  8018c8:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8018ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8018cd:	a3 48 30 80 00       	mov    %eax,0x803048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8018d2:	6a 00                	push   $0x0
  8018d4:	6a 00                	push   $0x0
  8018d6:	6a 00                	push   $0x0
  8018d8:	6a 00                	push   $0x0
  8018da:	ff 75 08             	pushl  0x8(%ebp)
  8018dd:	6a 26                	push   $0x26
  8018df:	e8 9e fb ff ff       	call   801482 <syscall>
  8018e4:	83 c4 18             	add    $0x18,%esp
	return ;
  8018e7:	90                   	nop
}
  8018e8:	c9                   	leave  
  8018e9:	c3                   	ret    

008018ea <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8018ea:	55                   	push   %ebp
  8018eb:	89 e5                	mov    %esp,%ebp
  8018ed:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8018ee:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8018f1:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8018f4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8018f7:	8b 45 08             	mov    0x8(%ebp),%eax
  8018fa:	6a 00                	push   $0x0
  8018fc:	53                   	push   %ebx
  8018fd:	51                   	push   %ecx
  8018fe:	52                   	push   %edx
  8018ff:	50                   	push   %eax
  801900:	6a 27                	push   $0x27
  801902:	e8 7b fb ff ff       	call   801482 <syscall>
  801907:	83 c4 18             	add    $0x18,%esp
}
  80190a:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80190d:	c9                   	leave  
  80190e:	c3                   	ret    

0080190f <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  80190f:	55                   	push   %ebp
  801910:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801912:	8b 55 0c             	mov    0xc(%ebp),%edx
  801915:	8b 45 08             	mov    0x8(%ebp),%eax
  801918:	6a 00                	push   $0x0
  80191a:	6a 00                	push   $0x0
  80191c:	6a 00                	push   $0x0
  80191e:	52                   	push   %edx
  80191f:	50                   	push   %eax
  801920:	6a 28                	push   $0x28
  801922:	e8 5b fb ff ff       	call   801482 <syscall>
  801927:	83 c4 18             	add    $0x18,%esp
}
  80192a:	c9                   	leave  
  80192b:	c3                   	ret    

0080192c <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  80192c:	55                   	push   %ebp
  80192d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  80192f:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801932:	8b 55 0c             	mov    0xc(%ebp),%edx
  801935:	8b 45 08             	mov    0x8(%ebp),%eax
  801938:	6a 00                	push   $0x0
  80193a:	51                   	push   %ecx
  80193b:	ff 75 10             	pushl  0x10(%ebp)
  80193e:	52                   	push   %edx
  80193f:	50                   	push   %eax
  801940:	6a 29                	push   $0x29
  801942:	e8 3b fb ff ff       	call   801482 <syscall>
  801947:	83 c4 18             	add    $0x18,%esp
}
  80194a:	c9                   	leave  
  80194b:	c3                   	ret    

0080194c <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  80194c:	55                   	push   %ebp
  80194d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  80194f:	6a 00                	push   $0x0
  801951:	6a 00                	push   $0x0
  801953:	ff 75 10             	pushl  0x10(%ebp)
  801956:	ff 75 0c             	pushl  0xc(%ebp)
  801959:	ff 75 08             	pushl  0x8(%ebp)
  80195c:	6a 12                	push   $0x12
  80195e:	e8 1f fb ff ff       	call   801482 <syscall>
  801963:	83 c4 18             	add    $0x18,%esp
	return ;
  801966:	90                   	nop
}
  801967:	c9                   	leave  
  801968:	c3                   	ret    

00801969 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801969:	55                   	push   %ebp
  80196a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  80196c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80196f:	8b 45 08             	mov    0x8(%ebp),%eax
  801972:	6a 00                	push   $0x0
  801974:	6a 00                	push   $0x0
  801976:	6a 00                	push   $0x0
  801978:	52                   	push   %edx
  801979:	50                   	push   %eax
  80197a:	6a 2a                	push   $0x2a
  80197c:	e8 01 fb ff ff       	call   801482 <syscall>
  801981:	83 c4 18             	add    $0x18,%esp
	return;
  801984:	90                   	nop
}
  801985:	c9                   	leave  
  801986:	c3                   	ret    

00801987 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801987:	55                   	push   %ebp
  801988:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  80198a:	6a 00                	push   $0x0
  80198c:	6a 00                	push   $0x0
  80198e:	6a 00                	push   $0x0
  801990:	6a 00                	push   $0x0
  801992:	6a 00                	push   $0x0
  801994:	6a 2b                	push   $0x2b
  801996:	e8 e7 fa ff ff       	call   801482 <syscall>
  80199b:	83 c4 18             	add    $0x18,%esp
}
  80199e:	c9                   	leave  
  80199f:	c3                   	ret    

008019a0 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  8019a0:	55                   	push   %ebp
  8019a1:	89 e5                	mov    %esp,%ebp
  8019a3:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  8019a6:	83 ec 04             	sub    $0x4,%esp
  8019a9:	68 c8 23 80 00       	push   $0x8023c8
  8019ae:	68 0a 01 00 00       	push   $0x10a
  8019b3:	68 d8 23 80 00       	push   $0x8023d8
  8019b8:	e8 12 e9 ff ff       	call   8002cf <_panic>

008019bd <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  8019bd:	55                   	push   %ebp
  8019be:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  8019c0:	6a 00                	push   $0x0
  8019c2:	6a 00                	push   $0x0
  8019c4:	6a 00                	push   $0x0
  8019c6:	ff 75 0c             	pushl  0xc(%ebp)
  8019c9:	ff 75 08             	pushl  0x8(%ebp)
  8019cc:	6a 33                	push   $0x33
  8019ce:	e8 af fa ff ff       	call   801482 <syscall>
  8019d3:	83 c4 18             	add    $0x18,%esp
	return;
  8019d6:	90                   	nop
}
  8019d7:	c9                   	leave  
  8019d8:	c3                   	ret    

008019d9 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  8019d9:	55                   	push   %ebp
  8019da:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  8019dc:	6a 00                	push   $0x0
  8019de:	6a 00                	push   $0x0
  8019e0:	6a 00                	push   $0x0
  8019e2:	ff 75 0c             	pushl  0xc(%ebp)
  8019e5:	ff 75 08             	pushl  0x8(%ebp)
  8019e8:	6a 34                	push   $0x34
  8019ea:	e8 93 fa ff ff       	call   801482 <syscall>
  8019ef:	83 c4 18             	add    $0x18,%esp
	return ;
  8019f2:	90                   	nop
}
  8019f3:	c9                   	leave  
  8019f4:	c3                   	ret    
  8019f5:	66 90                	xchg   %ax,%ax
  8019f7:	90                   	nop

008019f8 <__udivdi3>:
  8019f8:	55                   	push   %ebp
  8019f9:	57                   	push   %edi
  8019fa:	56                   	push   %esi
  8019fb:	53                   	push   %ebx
  8019fc:	83 ec 1c             	sub    $0x1c,%esp
  8019ff:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801a03:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801a07:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801a0b:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801a0f:	89 ca                	mov    %ecx,%edx
  801a11:	89 f8                	mov    %edi,%eax
  801a13:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801a17:	85 f6                	test   %esi,%esi
  801a19:	75 2d                	jne    801a48 <__udivdi3+0x50>
  801a1b:	39 cf                	cmp    %ecx,%edi
  801a1d:	77 65                	ja     801a84 <__udivdi3+0x8c>
  801a1f:	89 fd                	mov    %edi,%ebp
  801a21:	85 ff                	test   %edi,%edi
  801a23:	75 0b                	jne    801a30 <__udivdi3+0x38>
  801a25:	b8 01 00 00 00       	mov    $0x1,%eax
  801a2a:	31 d2                	xor    %edx,%edx
  801a2c:	f7 f7                	div    %edi
  801a2e:	89 c5                	mov    %eax,%ebp
  801a30:	31 d2                	xor    %edx,%edx
  801a32:	89 c8                	mov    %ecx,%eax
  801a34:	f7 f5                	div    %ebp
  801a36:	89 c1                	mov    %eax,%ecx
  801a38:	89 d8                	mov    %ebx,%eax
  801a3a:	f7 f5                	div    %ebp
  801a3c:	89 cf                	mov    %ecx,%edi
  801a3e:	89 fa                	mov    %edi,%edx
  801a40:	83 c4 1c             	add    $0x1c,%esp
  801a43:	5b                   	pop    %ebx
  801a44:	5e                   	pop    %esi
  801a45:	5f                   	pop    %edi
  801a46:	5d                   	pop    %ebp
  801a47:	c3                   	ret    
  801a48:	39 ce                	cmp    %ecx,%esi
  801a4a:	77 28                	ja     801a74 <__udivdi3+0x7c>
  801a4c:	0f bd fe             	bsr    %esi,%edi
  801a4f:	83 f7 1f             	xor    $0x1f,%edi
  801a52:	75 40                	jne    801a94 <__udivdi3+0x9c>
  801a54:	39 ce                	cmp    %ecx,%esi
  801a56:	72 0a                	jb     801a62 <__udivdi3+0x6a>
  801a58:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801a5c:	0f 87 9e 00 00 00    	ja     801b00 <__udivdi3+0x108>
  801a62:	b8 01 00 00 00       	mov    $0x1,%eax
  801a67:	89 fa                	mov    %edi,%edx
  801a69:	83 c4 1c             	add    $0x1c,%esp
  801a6c:	5b                   	pop    %ebx
  801a6d:	5e                   	pop    %esi
  801a6e:	5f                   	pop    %edi
  801a6f:	5d                   	pop    %ebp
  801a70:	c3                   	ret    
  801a71:	8d 76 00             	lea    0x0(%esi),%esi
  801a74:	31 ff                	xor    %edi,%edi
  801a76:	31 c0                	xor    %eax,%eax
  801a78:	89 fa                	mov    %edi,%edx
  801a7a:	83 c4 1c             	add    $0x1c,%esp
  801a7d:	5b                   	pop    %ebx
  801a7e:	5e                   	pop    %esi
  801a7f:	5f                   	pop    %edi
  801a80:	5d                   	pop    %ebp
  801a81:	c3                   	ret    
  801a82:	66 90                	xchg   %ax,%ax
  801a84:	89 d8                	mov    %ebx,%eax
  801a86:	f7 f7                	div    %edi
  801a88:	31 ff                	xor    %edi,%edi
  801a8a:	89 fa                	mov    %edi,%edx
  801a8c:	83 c4 1c             	add    $0x1c,%esp
  801a8f:	5b                   	pop    %ebx
  801a90:	5e                   	pop    %esi
  801a91:	5f                   	pop    %edi
  801a92:	5d                   	pop    %ebp
  801a93:	c3                   	ret    
  801a94:	bd 20 00 00 00       	mov    $0x20,%ebp
  801a99:	89 eb                	mov    %ebp,%ebx
  801a9b:	29 fb                	sub    %edi,%ebx
  801a9d:	89 f9                	mov    %edi,%ecx
  801a9f:	d3 e6                	shl    %cl,%esi
  801aa1:	89 c5                	mov    %eax,%ebp
  801aa3:	88 d9                	mov    %bl,%cl
  801aa5:	d3 ed                	shr    %cl,%ebp
  801aa7:	89 e9                	mov    %ebp,%ecx
  801aa9:	09 f1                	or     %esi,%ecx
  801aab:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801aaf:	89 f9                	mov    %edi,%ecx
  801ab1:	d3 e0                	shl    %cl,%eax
  801ab3:	89 c5                	mov    %eax,%ebp
  801ab5:	89 d6                	mov    %edx,%esi
  801ab7:	88 d9                	mov    %bl,%cl
  801ab9:	d3 ee                	shr    %cl,%esi
  801abb:	89 f9                	mov    %edi,%ecx
  801abd:	d3 e2                	shl    %cl,%edx
  801abf:	8b 44 24 08          	mov    0x8(%esp),%eax
  801ac3:	88 d9                	mov    %bl,%cl
  801ac5:	d3 e8                	shr    %cl,%eax
  801ac7:	09 c2                	or     %eax,%edx
  801ac9:	89 d0                	mov    %edx,%eax
  801acb:	89 f2                	mov    %esi,%edx
  801acd:	f7 74 24 0c          	divl   0xc(%esp)
  801ad1:	89 d6                	mov    %edx,%esi
  801ad3:	89 c3                	mov    %eax,%ebx
  801ad5:	f7 e5                	mul    %ebp
  801ad7:	39 d6                	cmp    %edx,%esi
  801ad9:	72 19                	jb     801af4 <__udivdi3+0xfc>
  801adb:	74 0b                	je     801ae8 <__udivdi3+0xf0>
  801add:	89 d8                	mov    %ebx,%eax
  801adf:	31 ff                	xor    %edi,%edi
  801ae1:	e9 58 ff ff ff       	jmp    801a3e <__udivdi3+0x46>
  801ae6:	66 90                	xchg   %ax,%ax
  801ae8:	8b 54 24 08          	mov    0x8(%esp),%edx
  801aec:	89 f9                	mov    %edi,%ecx
  801aee:	d3 e2                	shl    %cl,%edx
  801af0:	39 c2                	cmp    %eax,%edx
  801af2:	73 e9                	jae    801add <__udivdi3+0xe5>
  801af4:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801af7:	31 ff                	xor    %edi,%edi
  801af9:	e9 40 ff ff ff       	jmp    801a3e <__udivdi3+0x46>
  801afe:	66 90                	xchg   %ax,%ax
  801b00:	31 c0                	xor    %eax,%eax
  801b02:	e9 37 ff ff ff       	jmp    801a3e <__udivdi3+0x46>
  801b07:	90                   	nop

00801b08 <__umoddi3>:
  801b08:	55                   	push   %ebp
  801b09:	57                   	push   %edi
  801b0a:	56                   	push   %esi
  801b0b:	53                   	push   %ebx
  801b0c:	83 ec 1c             	sub    $0x1c,%esp
  801b0f:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801b13:	8b 74 24 34          	mov    0x34(%esp),%esi
  801b17:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801b1b:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801b1f:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801b23:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801b27:	89 f3                	mov    %esi,%ebx
  801b29:	89 fa                	mov    %edi,%edx
  801b2b:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801b2f:	89 34 24             	mov    %esi,(%esp)
  801b32:	85 c0                	test   %eax,%eax
  801b34:	75 1a                	jne    801b50 <__umoddi3+0x48>
  801b36:	39 f7                	cmp    %esi,%edi
  801b38:	0f 86 a2 00 00 00    	jbe    801be0 <__umoddi3+0xd8>
  801b3e:	89 c8                	mov    %ecx,%eax
  801b40:	89 f2                	mov    %esi,%edx
  801b42:	f7 f7                	div    %edi
  801b44:	89 d0                	mov    %edx,%eax
  801b46:	31 d2                	xor    %edx,%edx
  801b48:	83 c4 1c             	add    $0x1c,%esp
  801b4b:	5b                   	pop    %ebx
  801b4c:	5e                   	pop    %esi
  801b4d:	5f                   	pop    %edi
  801b4e:	5d                   	pop    %ebp
  801b4f:	c3                   	ret    
  801b50:	39 f0                	cmp    %esi,%eax
  801b52:	0f 87 ac 00 00 00    	ja     801c04 <__umoddi3+0xfc>
  801b58:	0f bd e8             	bsr    %eax,%ebp
  801b5b:	83 f5 1f             	xor    $0x1f,%ebp
  801b5e:	0f 84 ac 00 00 00    	je     801c10 <__umoddi3+0x108>
  801b64:	bf 20 00 00 00       	mov    $0x20,%edi
  801b69:	29 ef                	sub    %ebp,%edi
  801b6b:	89 fe                	mov    %edi,%esi
  801b6d:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801b71:	89 e9                	mov    %ebp,%ecx
  801b73:	d3 e0                	shl    %cl,%eax
  801b75:	89 d7                	mov    %edx,%edi
  801b77:	89 f1                	mov    %esi,%ecx
  801b79:	d3 ef                	shr    %cl,%edi
  801b7b:	09 c7                	or     %eax,%edi
  801b7d:	89 e9                	mov    %ebp,%ecx
  801b7f:	d3 e2                	shl    %cl,%edx
  801b81:	89 14 24             	mov    %edx,(%esp)
  801b84:	89 d8                	mov    %ebx,%eax
  801b86:	d3 e0                	shl    %cl,%eax
  801b88:	89 c2                	mov    %eax,%edx
  801b8a:	8b 44 24 08          	mov    0x8(%esp),%eax
  801b8e:	d3 e0                	shl    %cl,%eax
  801b90:	89 44 24 04          	mov    %eax,0x4(%esp)
  801b94:	8b 44 24 08          	mov    0x8(%esp),%eax
  801b98:	89 f1                	mov    %esi,%ecx
  801b9a:	d3 e8                	shr    %cl,%eax
  801b9c:	09 d0                	or     %edx,%eax
  801b9e:	d3 eb                	shr    %cl,%ebx
  801ba0:	89 da                	mov    %ebx,%edx
  801ba2:	f7 f7                	div    %edi
  801ba4:	89 d3                	mov    %edx,%ebx
  801ba6:	f7 24 24             	mull   (%esp)
  801ba9:	89 c6                	mov    %eax,%esi
  801bab:	89 d1                	mov    %edx,%ecx
  801bad:	39 d3                	cmp    %edx,%ebx
  801baf:	0f 82 87 00 00 00    	jb     801c3c <__umoddi3+0x134>
  801bb5:	0f 84 91 00 00 00    	je     801c4c <__umoddi3+0x144>
  801bbb:	8b 54 24 04          	mov    0x4(%esp),%edx
  801bbf:	29 f2                	sub    %esi,%edx
  801bc1:	19 cb                	sbb    %ecx,%ebx
  801bc3:	89 d8                	mov    %ebx,%eax
  801bc5:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801bc9:	d3 e0                	shl    %cl,%eax
  801bcb:	89 e9                	mov    %ebp,%ecx
  801bcd:	d3 ea                	shr    %cl,%edx
  801bcf:	09 d0                	or     %edx,%eax
  801bd1:	89 e9                	mov    %ebp,%ecx
  801bd3:	d3 eb                	shr    %cl,%ebx
  801bd5:	89 da                	mov    %ebx,%edx
  801bd7:	83 c4 1c             	add    $0x1c,%esp
  801bda:	5b                   	pop    %ebx
  801bdb:	5e                   	pop    %esi
  801bdc:	5f                   	pop    %edi
  801bdd:	5d                   	pop    %ebp
  801bde:	c3                   	ret    
  801bdf:	90                   	nop
  801be0:	89 fd                	mov    %edi,%ebp
  801be2:	85 ff                	test   %edi,%edi
  801be4:	75 0b                	jne    801bf1 <__umoddi3+0xe9>
  801be6:	b8 01 00 00 00       	mov    $0x1,%eax
  801beb:	31 d2                	xor    %edx,%edx
  801bed:	f7 f7                	div    %edi
  801bef:	89 c5                	mov    %eax,%ebp
  801bf1:	89 f0                	mov    %esi,%eax
  801bf3:	31 d2                	xor    %edx,%edx
  801bf5:	f7 f5                	div    %ebp
  801bf7:	89 c8                	mov    %ecx,%eax
  801bf9:	f7 f5                	div    %ebp
  801bfb:	89 d0                	mov    %edx,%eax
  801bfd:	e9 44 ff ff ff       	jmp    801b46 <__umoddi3+0x3e>
  801c02:	66 90                	xchg   %ax,%ax
  801c04:	89 c8                	mov    %ecx,%eax
  801c06:	89 f2                	mov    %esi,%edx
  801c08:	83 c4 1c             	add    $0x1c,%esp
  801c0b:	5b                   	pop    %ebx
  801c0c:	5e                   	pop    %esi
  801c0d:	5f                   	pop    %edi
  801c0e:	5d                   	pop    %ebp
  801c0f:	c3                   	ret    
  801c10:	3b 04 24             	cmp    (%esp),%eax
  801c13:	72 06                	jb     801c1b <__umoddi3+0x113>
  801c15:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801c19:	77 0f                	ja     801c2a <__umoddi3+0x122>
  801c1b:	89 f2                	mov    %esi,%edx
  801c1d:	29 f9                	sub    %edi,%ecx
  801c1f:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801c23:	89 14 24             	mov    %edx,(%esp)
  801c26:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801c2a:	8b 44 24 04          	mov    0x4(%esp),%eax
  801c2e:	8b 14 24             	mov    (%esp),%edx
  801c31:	83 c4 1c             	add    $0x1c,%esp
  801c34:	5b                   	pop    %ebx
  801c35:	5e                   	pop    %esi
  801c36:	5f                   	pop    %edi
  801c37:	5d                   	pop    %ebp
  801c38:	c3                   	ret    
  801c39:	8d 76 00             	lea    0x0(%esi),%esi
  801c3c:	2b 04 24             	sub    (%esp),%eax
  801c3f:	19 fa                	sbb    %edi,%edx
  801c41:	89 d1                	mov    %edx,%ecx
  801c43:	89 c6                	mov    %eax,%esi
  801c45:	e9 71 ff ff ff       	jmp    801bbb <__umoddi3+0xb3>
  801c4a:	66 90                	xchg   %ax,%ax
  801c4c:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801c50:	72 ea                	jb     801c3c <__umoddi3+0x134>
  801c52:	89 d9                	mov    %ebx,%ecx
  801c54:	e9 62 ff ff ff       	jmp    801bbb <__umoddi3+0xb3>
