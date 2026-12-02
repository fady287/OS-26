
obj/user/tst_invalid_access_slave4:     file format elf32-i386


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
  800031:	e8 75 00 00 00       	call   8000ab <libmain>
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
	//[4] Not in Page File, Not Stack & Not Heap
	uint32 kilo = 1024;
  80003e:	c7 45 f0 00 04 00 00 	movl   $0x400,-0x10(%ebp)
	{
		//uint32 size = 4*kilo;

		//Successful access to allowed space
		unsigned char *x = (unsigned char *)(0x00200000);
  800045:	c7 45 ec 00 00 20 00 	movl   $0x200000,-0x14(%ebp)

		int i=0;
  80004c:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
		for(;i< 20;i++)
  800053:	eb 0e                	jmp    800063 <_main+0x2b>
		{
			x[i]=-1;
  800055:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800058:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80005b:	01 d0                	add    %edx,%eax
  80005d:	c6 00 ff             	movb   $0xff,(%eax)

		//Successful access to allowed space
		unsigned char *x = (unsigned char *)(0x00200000);

		int i=0;
		for(;i< 20;i++)
  800060:	ff 45 f4             	incl   -0xc(%ebp)
  800063:	83 7d f4 13          	cmpl   $0x13,-0xc(%ebp)
  800067:	7e ec                	jle    800055 <_main+0x1d>
		{
			x[i]=-1;
		}

		inctst();
  800069:	e8 40 18 00 00       	call   8018ae <inctst>

		//Access to NOT allowed space
		x = (unsigned char *)(0x00200000 - 20);
  80006e:	c7 45 ec ec ff 1f 00 	movl   $0x1fffec,-0x14(%ebp)

		i=0;
  800075:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
		for(;i< 20;i++)
  80007c:	eb 0e                	jmp    80008c <_main+0x54>
		{
			x[i]=-1;
  80007e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800081:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800084:	01 d0                	add    %edx,%eax
  800086:	c6 00 ff             	movb   $0xff,(%eax)

		//Access to NOT allowed space
		x = (unsigned char *)(0x00200000 - 20);

		i=0;
		for(;i< 20;i++)
  800089:	ff 45 f4             	incl   -0xc(%ebp)
  80008c:	83 7d f4 13          	cmpl   $0x13,-0xc(%ebp)
  800090:	7e ec                	jle    80007e <_main+0x46>
			x[i]=-1;
		}

	}

	inctst();
  800092:	e8 17 18 00 00       	call   8018ae <inctst>
	panic("tst invalid access failed: Attempt to access page that's not exist in page file, neither stack or heap.\nThe env must be killed and shouldn't return here.");
  800097:	83 ec 04             	sub    $0x4,%esp
  80009a:	68 a0 1c 80 00       	push   $0x801ca0
  80009f:	6a 25                	push   $0x25
  8000a1:	68 3c 1d 80 00       	push   $0x801d3c
  8000a6:	e8 61 02 00 00       	call   80030c <_panic>

008000ab <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  8000ab:	55                   	push   %ebp
  8000ac:	89 e5                	mov    %esp,%ebp
  8000ae:	57                   	push   %edi
  8000af:	56                   	push   %esi
  8000b0:	53                   	push   %ebx
  8000b1:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  8000b7:	e8 ea 16 00 00       	call   8017a6 <sys_getenvindex>
  8000bc:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  8000bf:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8000c2:	89 d0                	mov    %edx,%eax
  8000c4:	c1 e0 03             	shl    $0x3,%eax
  8000c7:	01 d0                	add    %edx,%eax
  8000c9:	c1 e0 07             	shl    $0x7,%eax
  8000cc:	01 d0                	add    %edx,%eax
  8000ce:	c1 e0 02             	shl    $0x2,%eax
  8000d1:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  8000d6:	a3 20 30 80 00       	mov    %eax,0x803020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  8000db:	a1 20 30 80 00       	mov    0x803020,%eax
  8000e0:	8a 40 18             	mov    0x18(%eax),%al
  8000e3:	84 c0                	test   %al,%al
  8000e5:	74 0d                	je     8000f4 <libmain+0x49>
		binaryname = myEnv->prog_name;
  8000e7:	a1 20 30 80 00       	mov    0x803020,%eax
  8000ec:	83 c0 18             	add    $0x18,%eax
  8000ef:	a3 04 30 80 00       	mov    %eax,0x803004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  8000f4:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8000f8:	7e 0a                	jle    800104 <libmain+0x59>
		binaryname = argv[0];
  8000fa:	8b 45 0c             	mov    0xc(%ebp),%eax
  8000fd:	8b 00                	mov    (%eax),%eax
  8000ff:	a3 04 30 80 00       	mov    %eax,0x803004

	// call user main routine
	_main(argc, argv);
  800104:	83 ec 08             	sub    $0x8,%esp
  800107:	ff 75 0c             	pushl  0xc(%ebp)
  80010a:	ff 75 08             	pushl  0x8(%ebp)
  80010d:	e8 26 ff ff ff       	call   800038 <_main>
  800112:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  800115:	a1 00 30 80 00       	mov    0x803000,%eax
  80011a:	85 c0                	test   %eax,%eax
  80011c:	0f 84 b8 01 00 00    	je     8002da <libmain+0x22f>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800122:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800128:	bb 9c 1e 80 00       	mov    $0x801e9c,%ebx
  80012d:	ba 0e 00 00 00       	mov    $0xe,%edx
  800132:	89 c7                	mov    %eax,%edi
  800134:	89 de                	mov    %ebx,%esi
  800136:	89 d1                	mov    %edx,%ecx
  800138:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80013a:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  800140:	b9 56 00 00 00       	mov    $0x56,%ecx
  800145:	b0 00                	mov    $0x0,%al
  800147:	89 d7                	mov    %edx,%edi
  800149:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  80014b:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  800152:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800155:	83 ec 08             	sub    $0x8,%esp
  800158:	50                   	push   %eax
  800159:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80015f:	50                   	push   %eax
  800160:	e8 41 18 00 00       	call   8019a6 <sys_utilities>
  800165:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800168:	e8 c1 13 00 00       	call   80152e <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80016d:	83 ec 0c             	sub    $0xc,%esp
  800170:	68 78 1d 80 00       	push   $0x801d78
  800175:	e8 60 04 00 00       	call   8005da <cprintf>
  80017a:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80017d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800180:	85 c0                	test   %eax,%eax
  800182:	74 58                	je     8001dc <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800184:	e8 3b 18 00 00       	call   8019c4 <sys_get_optimal_num_faults>
  800189:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80018c:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800192:	bb 00 1f 80 00       	mov    $0x801f00,%ebx
  800197:	ba 11 00 00 00       	mov    $0x11,%edx
  80019c:	89 c7                	mov    %eax,%edi
  80019e:	89 de                	mov    %ebx,%esi
  8001a0:	89 d1                	mov    %edx,%ecx
  8001a2:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8001a4:	8d 55 85             	lea    -0x7b(%ebp),%edx
  8001a7:	b9 53 00 00 00       	mov    $0x53,%ecx
  8001ac:	b0 00                	mov    $0x0,%al
  8001ae:	89 d7                	mov    %edx,%edi
  8001b0:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  8001b2:	83 ec 08             	sub    $0x8,%esp
  8001b5:	ff 75 dc             	pushl  -0x24(%ebp)
  8001b8:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8001be:	50                   	push   %eax
  8001bf:	e8 e2 17 00 00       	call   8019a6 <sys_utilities>
  8001c4:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8001c7:	83 ec 08             	sub    $0x8,%esp
  8001ca:	ff 75 dc             	pushl  -0x24(%ebp)
  8001cd:	68 a0 1d 80 00       	push   $0x801da0
  8001d2:	e8 03 04 00 00       	call   8005da <cprintf>
  8001d7:	83 c4 10             	add    $0x10,%esp
  8001da:	eb 59                	jmp    800235 <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8001dc:	a1 20 30 80 00       	mov    0x803020,%eax
  8001e1:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  8001e7:	a1 20 30 80 00       	mov    0x803020,%eax
  8001ec:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8001f2:	83 ec 04             	sub    $0x4,%esp
  8001f5:	52                   	push   %edx
  8001f6:	50                   	push   %eax
  8001f7:	68 c4 1d 80 00       	push   $0x801dc4
  8001fc:	e8 d9 03 00 00       	call   8005da <cprintf>
  800201:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800204:	a1 20 30 80 00       	mov    0x803020,%eax
  800209:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  80020f:	a1 20 30 80 00       	mov    0x803020,%eax
  800214:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  80021a:	a1 20 30 80 00       	mov    0x803020,%eax
  80021f:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  800225:	51                   	push   %ecx
  800226:	52                   	push   %edx
  800227:	50                   	push   %eax
  800228:	68 ec 1d 80 00       	push   $0x801dec
  80022d:	e8 a8 03 00 00       	call   8005da <cprintf>
  800232:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  800235:	a1 20 30 80 00       	mov    0x803020,%eax
  80023a:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  800240:	83 ec 08             	sub    $0x8,%esp
  800243:	50                   	push   %eax
  800244:	68 44 1e 80 00       	push   $0x801e44
  800249:	e8 8c 03 00 00       	call   8005da <cprintf>
  80024e:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  800251:	83 ec 0c             	sub    $0xc,%esp
  800254:	68 58 1e 80 00       	push   $0x801e58
  800259:	e8 7c 03 00 00       	call   8005da <cprintf>
  80025e:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800261:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800268:	eb 29                	jmp    800293 <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  80026a:	a1 20 30 80 00       	mov    0x803020,%eax
  80026f:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800272:	81 c2 74 04 00 00    	add    $0x474,%edx
  800278:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  80027c:	83 ec 04             	sub    $0x4,%esp
  80027f:	50                   	push   %eax
  800280:	ff 75 e4             	pushl  -0x1c(%ebp)
  800283:	68 6f 1e 80 00       	push   $0x801e6f
  800288:	e8 4d 03 00 00       	call   8005da <cprintf>
  80028d:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800290:	ff 45 e4             	incl   -0x1c(%ebp)
  800293:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800297:	7e d1                	jle    80026a <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800299:	83 ec 0c             	sub    $0xc,%esp
  80029c:	68 7e 1e 80 00       	push   $0x801e7e
  8002a1:	e8 34 03 00 00       	call   8005da <cprintf>
  8002a6:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  8002a9:	a1 20 30 80 00       	mov    0x803020,%eax
  8002ae:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  8002b4:	83 ec 08             	sub    $0x8,%esp
  8002b7:	50                   	push   %eax
  8002b8:	68 82 1e 80 00       	push   $0x801e82
  8002bd:	e8 18 03 00 00       	call   8005da <cprintf>
  8002c2:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8002c5:	83 ec 0c             	sub    $0xc,%esp
  8002c8:	68 78 1d 80 00       	push   $0x801d78
  8002cd:	e8 08 03 00 00       	call   8005da <cprintf>
  8002d2:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8002d5:	e8 6e 12 00 00       	call   801548 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8002da:	e8 1f 00 00 00       	call   8002fe <exit>
}
  8002df:	90                   	nop
  8002e0:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8002e3:	5b                   	pop    %ebx
  8002e4:	5e                   	pop    %esi
  8002e5:	5f                   	pop    %edi
  8002e6:	5d                   	pop    %ebp
  8002e7:	c3                   	ret    

008002e8 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8002e8:	55                   	push   %ebp
  8002e9:	89 e5                	mov    %esp,%ebp
  8002eb:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  8002ee:	83 ec 0c             	sub    $0xc,%esp
  8002f1:	6a 00                	push   $0x0
  8002f3:	e8 7a 14 00 00       	call   801772 <sys_destroy_env>
  8002f8:	83 c4 10             	add    $0x10,%esp
}
  8002fb:	90                   	nop
  8002fc:	c9                   	leave  
  8002fd:	c3                   	ret    

008002fe <exit>:

void
exit(void)
{
  8002fe:	55                   	push   %ebp
  8002ff:	89 e5                	mov    %esp,%ebp
  800301:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800304:	e8 cf 14 00 00       	call   8017d8 <sys_exit_env>
}
  800309:	90                   	nop
  80030a:	c9                   	leave  
  80030b:	c3                   	ret    

0080030c <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  80030c:	55                   	push   %ebp
  80030d:	89 e5                	mov    %esp,%ebp
  80030f:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  800312:	8d 45 10             	lea    0x10(%ebp),%eax
  800315:	83 c0 04             	add    $0x4,%eax
  800318:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  80031b:	a1 a8 31 a0 00       	mov    0xa031a8,%eax
  800320:	85 c0                	test   %eax,%eax
  800322:	74 16                	je     80033a <_panic+0x2e>
		cprintf("%s: ", argv0);
  800324:	a1 a8 31 a0 00       	mov    0xa031a8,%eax
  800329:	83 ec 08             	sub    $0x8,%esp
  80032c:	50                   	push   %eax
  80032d:	68 64 1f 80 00       	push   $0x801f64
  800332:	e8 a3 02 00 00       	call   8005da <cprintf>
  800337:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  80033a:	a1 04 30 80 00       	mov    0x803004,%eax
  80033f:	83 ec 0c             	sub    $0xc,%esp
  800342:	ff 75 0c             	pushl  0xc(%ebp)
  800345:	ff 75 08             	pushl  0x8(%ebp)
  800348:	50                   	push   %eax
  800349:	68 6c 1f 80 00       	push   $0x801f6c
  80034e:	6a 74                	push   $0x74
  800350:	e8 b2 02 00 00       	call   800607 <cprintf_colored>
  800355:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  800358:	8b 45 10             	mov    0x10(%ebp),%eax
  80035b:	83 ec 08             	sub    $0x8,%esp
  80035e:	ff 75 f4             	pushl  -0xc(%ebp)
  800361:	50                   	push   %eax
  800362:	e8 04 02 00 00       	call   80056b <vcprintf>
  800367:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  80036a:	83 ec 08             	sub    $0x8,%esp
  80036d:	6a 00                	push   $0x0
  80036f:	68 94 1f 80 00       	push   $0x801f94
  800374:	e8 f2 01 00 00       	call   80056b <vcprintf>
  800379:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  80037c:	e8 7d ff ff ff       	call   8002fe <exit>

	// should not return here
	while (1) ;
  800381:	eb fe                	jmp    800381 <_panic+0x75>

00800383 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800383:	55                   	push   %ebp
  800384:	89 e5                	mov    %esp,%ebp
  800386:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800389:	a1 20 30 80 00       	mov    0x803020,%eax
  80038e:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800394:	8b 45 0c             	mov    0xc(%ebp),%eax
  800397:	39 c2                	cmp    %eax,%edx
  800399:	74 14                	je     8003af <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  80039b:	83 ec 04             	sub    $0x4,%esp
  80039e:	68 98 1f 80 00       	push   $0x801f98
  8003a3:	6a 26                	push   $0x26
  8003a5:	68 e4 1f 80 00       	push   $0x801fe4
  8003aa:	e8 5d ff ff ff       	call   80030c <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  8003af:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  8003b6:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8003bd:	e9 c5 00 00 00       	jmp    800487 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  8003c2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8003c5:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8003cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8003cf:	01 d0                	add    %edx,%eax
  8003d1:	8b 00                	mov    (%eax),%eax
  8003d3:	85 c0                	test   %eax,%eax
  8003d5:	75 08                	jne    8003df <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  8003d7:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  8003da:	e9 a5 00 00 00       	jmp    800484 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  8003df:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8003e6:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8003ed:	eb 69                	jmp    800458 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  8003ef:	a1 20 30 80 00       	mov    0x803020,%eax
  8003f4:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8003fa:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8003fd:	89 d0                	mov    %edx,%eax
  8003ff:	01 c0                	add    %eax,%eax
  800401:	01 d0                	add    %edx,%eax
  800403:	c1 e0 03             	shl    $0x3,%eax
  800406:	01 c8                	add    %ecx,%eax
  800408:	8a 40 04             	mov    0x4(%eax),%al
  80040b:	84 c0                	test   %al,%al
  80040d:	75 46                	jne    800455 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80040f:	a1 20 30 80 00       	mov    0x803020,%eax
  800414:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  80041a:	8b 55 e8             	mov    -0x18(%ebp),%edx
  80041d:	89 d0                	mov    %edx,%eax
  80041f:	01 c0                	add    %eax,%eax
  800421:	01 d0                	add    %edx,%eax
  800423:	c1 e0 03             	shl    $0x3,%eax
  800426:	01 c8                	add    %ecx,%eax
  800428:	8b 00                	mov    (%eax),%eax
  80042a:	89 45 dc             	mov    %eax,-0x24(%ebp)
  80042d:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800430:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800435:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800437:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80043a:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800441:	8b 45 08             	mov    0x8(%ebp),%eax
  800444:	01 c8                	add    %ecx,%eax
  800446:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800448:	39 c2                	cmp    %eax,%edx
  80044a:	75 09                	jne    800455 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  80044c:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800453:	eb 15                	jmp    80046a <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800455:	ff 45 e8             	incl   -0x18(%ebp)
  800458:	a1 20 30 80 00       	mov    0x803020,%eax
  80045d:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800463:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800466:	39 c2                	cmp    %eax,%edx
  800468:	77 85                	ja     8003ef <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  80046a:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80046e:	75 14                	jne    800484 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  800470:	83 ec 04             	sub    $0x4,%esp
  800473:	68 f0 1f 80 00       	push   $0x801ff0
  800478:	6a 3a                	push   $0x3a
  80047a:	68 e4 1f 80 00       	push   $0x801fe4
  80047f:	e8 88 fe ff ff       	call   80030c <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800484:	ff 45 f0             	incl   -0x10(%ebp)
  800487:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80048a:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80048d:	0f 8c 2f ff ff ff    	jl     8003c2 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800493:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80049a:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8004a1:	eb 26                	jmp    8004c9 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8004a3:	a1 20 30 80 00       	mov    0x803020,%eax
  8004a8:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8004ae:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8004b1:	89 d0                	mov    %edx,%eax
  8004b3:	01 c0                	add    %eax,%eax
  8004b5:	01 d0                	add    %edx,%eax
  8004b7:	c1 e0 03             	shl    $0x3,%eax
  8004ba:	01 c8                	add    %ecx,%eax
  8004bc:	8a 40 04             	mov    0x4(%eax),%al
  8004bf:	3c 01                	cmp    $0x1,%al
  8004c1:	75 03                	jne    8004c6 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  8004c3:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8004c6:	ff 45 e0             	incl   -0x20(%ebp)
  8004c9:	a1 20 30 80 00       	mov    0x803020,%eax
  8004ce:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8004d4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8004d7:	39 c2                	cmp    %eax,%edx
  8004d9:	77 c8                	ja     8004a3 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  8004db:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8004de:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8004e1:	74 14                	je     8004f7 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  8004e3:	83 ec 04             	sub    $0x4,%esp
  8004e6:	68 44 20 80 00       	push   $0x802044
  8004eb:	6a 44                	push   $0x44
  8004ed:	68 e4 1f 80 00       	push   $0x801fe4
  8004f2:	e8 15 fe ff ff       	call   80030c <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  8004f7:	90                   	nop
  8004f8:	c9                   	leave  
  8004f9:	c3                   	ret    

008004fa <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  8004fa:	55                   	push   %ebp
  8004fb:	89 e5                	mov    %esp,%ebp
  8004fd:	53                   	push   %ebx
  8004fe:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800501:	8b 45 0c             	mov    0xc(%ebp),%eax
  800504:	8b 00                	mov    (%eax),%eax
  800506:	8d 48 01             	lea    0x1(%eax),%ecx
  800509:	8b 55 0c             	mov    0xc(%ebp),%edx
  80050c:	89 0a                	mov    %ecx,(%edx)
  80050e:	8b 55 08             	mov    0x8(%ebp),%edx
  800511:	88 d1                	mov    %dl,%cl
  800513:	8b 55 0c             	mov    0xc(%ebp),%edx
  800516:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  80051a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80051d:	8b 00                	mov    (%eax),%eax
  80051f:	3d ff 00 00 00       	cmp    $0xff,%eax
  800524:	75 30                	jne    800556 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800526:	8b 15 ac 31 a0 00    	mov    0xa031ac,%edx
  80052c:	a0 40 30 80 00       	mov    0x803040,%al
  800531:	0f b6 c0             	movzbl %al,%eax
  800534:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800537:	8b 09                	mov    (%ecx),%ecx
  800539:	89 cb                	mov    %ecx,%ebx
  80053b:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80053e:	83 c1 08             	add    $0x8,%ecx
  800541:	52                   	push   %edx
  800542:	50                   	push   %eax
  800543:	53                   	push   %ebx
  800544:	51                   	push   %ecx
  800545:	e8 a0 0f 00 00       	call   8014ea <sys_cputs>
  80054a:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  80054d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800550:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800556:	8b 45 0c             	mov    0xc(%ebp),%eax
  800559:	8b 40 04             	mov    0x4(%eax),%eax
  80055c:	8d 50 01             	lea    0x1(%eax),%edx
  80055f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800562:	89 50 04             	mov    %edx,0x4(%eax)
}
  800565:	90                   	nop
  800566:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800569:	c9                   	leave  
  80056a:	c3                   	ret    

0080056b <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  80056b:	55                   	push   %ebp
  80056c:	89 e5                	mov    %esp,%ebp
  80056e:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800574:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  80057b:	00 00 00 
	b.cnt = 0;
  80057e:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800585:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800588:	ff 75 0c             	pushl  0xc(%ebp)
  80058b:	ff 75 08             	pushl  0x8(%ebp)
  80058e:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800594:	50                   	push   %eax
  800595:	68 fa 04 80 00       	push   $0x8004fa
  80059a:	e8 5a 02 00 00       	call   8007f9 <vprintfmt>
  80059f:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  8005a2:	8b 15 ac 31 a0 00    	mov    0xa031ac,%edx
  8005a8:	a0 40 30 80 00       	mov    0x803040,%al
  8005ad:	0f b6 c0             	movzbl %al,%eax
  8005b0:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  8005b6:	52                   	push   %edx
  8005b7:	50                   	push   %eax
  8005b8:	51                   	push   %ecx
  8005b9:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8005bf:	83 c0 08             	add    $0x8,%eax
  8005c2:	50                   	push   %eax
  8005c3:	e8 22 0f 00 00       	call   8014ea <sys_cputs>
  8005c8:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8005cb:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  8005d2:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  8005d8:	c9                   	leave  
  8005d9:	c3                   	ret    

008005da <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  8005da:	55                   	push   %ebp
  8005db:	89 e5                	mov    %esp,%ebp
  8005dd:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8005e0:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  8005e7:	8d 45 0c             	lea    0xc(%ebp),%eax
  8005ea:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8005ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8005f0:	83 ec 08             	sub    $0x8,%esp
  8005f3:	ff 75 f4             	pushl  -0xc(%ebp)
  8005f6:	50                   	push   %eax
  8005f7:	e8 6f ff ff ff       	call   80056b <vcprintf>
  8005fc:	83 c4 10             	add    $0x10,%esp
  8005ff:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800602:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800605:	c9                   	leave  
  800606:	c3                   	ret    

00800607 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800607:	55                   	push   %ebp
  800608:	89 e5                	mov    %esp,%ebp
  80060a:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80060d:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800614:	8b 45 08             	mov    0x8(%ebp),%eax
  800617:	c1 e0 08             	shl    $0x8,%eax
  80061a:	a3 ac 31 a0 00       	mov    %eax,0xa031ac
	va_start(ap, fmt);
  80061f:	8d 45 0c             	lea    0xc(%ebp),%eax
  800622:	83 c0 04             	add    $0x4,%eax
  800625:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800628:	8b 45 0c             	mov    0xc(%ebp),%eax
  80062b:	83 ec 08             	sub    $0x8,%esp
  80062e:	ff 75 f4             	pushl  -0xc(%ebp)
  800631:	50                   	push   %eax
  800632:	e8 34 ff ff ff       	call   80056b <vcprintf>
  800637:	83 c4 10             	add    $0x10,%esp
  80063a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  80063d:	c7 05 ac 31 a0 00 00 	movl   $0x700,0xa031ac
  800644:	07 00 00 

	return cnt;
  800647:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80064a:	c9                   	leave  
  80064b:	c3                   	ret    

0080064c <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  80064c:	55                   	push   %ebp
  80064d:	89 e5                	mov    %esp,%ebp
  80064f:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800652:	e8 d7 0e 00 00       	call   80152e <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800657:	8d 45 0c             	lea    0xc(%ebp),%eax
  80065a:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  80065d:	8b 45 08             	mov    0x8(%ebp),%eax
  800660:	83 ec 08             	sub    $0x8,%esp
  800663:	ff 75 f4             	pushl  -0xc(%ebp)
  800666:	50                   	push   %eax
  800667:	e8 ff fe ff ff       	call   80056b <vcprintf>
  80066c:	83 c4 10             	add    $0x10,%esp
  80066f:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800672:	e8 d1 0e 00 00       	call   801548 <sys_unlock_cons>
	return cnt;
  800677:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80067a:	c9                   	leave  
  80067b:	c3                   	ret    

0080067c <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  80067c:	55                   	push   %ebp
  80067d:	89 e5                	mov    %esp,%ebp
  80067f:	53                   	push   %ebx
  800680:	83 ec 14             	sub    $0x14,%esp
  800683:	8b 45 10             	mov    0x10(%ebp),%eax
  800686:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800689:	8b 45 14             	mov    0x14(%ebp),%eax
  80068c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  80068f:	8b 45 18             	mov    0x18(%ebp),%eax
  800692:	ba 00 00 00 00       	mov    $0x0,%edx
  800697:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80069a:	77 55                	ja     8006f1 <printnum+0x75>
  80069c:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80069f:	72 05                	jb     8006a6 <printnum+0x2a>
  8006a1:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8006a4:	77 4b                	ja     8006f1 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  8006a6:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8006a9:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8006ac:	8b 45 18             	mov    0x18(%ebp),%eax
  8006af:	ba 00 00 00 00       	mov    $0x0,%edx
  8006b4:	52                   	push   %edx
  8006b5:	50                   	push   %eax
  8006b6:	ff 75 f4             	pushl  -0xc(%ebp)
  8006b9:	ff 75 f0             	pushl  -0x10(%ebp)
  8006bc:	e8 73 13 00 00       	call   801a34 <__udivdi3>
  8006c1:	83 c4 10             	add    $0x10,%esp
  8006c4:	83 ec 04             	sub    $0x4,%esp
  8006c7:	ff 75 20             	pushl  0x20(%ebp)
  8006ca:	53                   	push   %ebx
  8006cb:	ff 75 18             	pushl  0x18(%ebp)
  8006ce:	52                   	push   %edx
  8006cf:	50                   	push   %eax
  8006d0:	ff 75 0c             	pushl  0xc(%ebp)
  8006d3:	ff 75 08             	pushl  0x8(%ebp)
  8006d6:	e8 a1 ff ff ff       	call   80067c <printnum>
  8006db:	83 c4 20             	add    $0x20,%esp
  8006de:	eb 1a                	jmp    8006fa <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8006e0:	83 ec 08             	sub    $0x8,%esp
  8006e3:	ff 75 0c             	pushl  0xc(%ebp)
  8006e6:	ff 75 20             	pushl  0x20(%ebp)
  8006e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8006ec:	ff d0                	call   *%eax
  8006ee:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  8006f1:	ff 4d 1c             	decl   0x1c(%ebp)
  8006f4:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  8006f8:	7f e6                	jg     8006e0 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8006fa:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8006fd:	bb 00 00 00 00       	mov    $0x0,%ebx
  800702:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800705:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800708:	53                   	push   %ebx
  800709:	51                   	push   %ecx
  80070a:	52                   	push   %edx
  80070b:	50                   	push   %eax
  80070c:	e8 33 14 00 00       	call   801b44 <__umoddi3>
  800711:	83 c4 10             	add    $0x10,%esp
  800714:	05 b4 22 80 00       	add    $0x8022b4,%eax
  800719:	8a 00                	mov    (%eax),%al
  80071b:	0f be c0             	movsbl %al,%eax
  80071e:	83 ec 08             	sub    $0x8,%esp
  800721:	ff 75 0c             	pushl  0xc(%ebp)
  800724:	50                   	push   %eax
  800725:	8b 45 08             	mov    0x8(%ebp),%eax
  800728:	ff d0                	call   *%eax
  80072a:	83 c4 10             	add    $0x10,%esp
}
  80072d:	90                   	nop
  80072e:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800731:	c9                   	leave  
  800732:	c3                   	ret    

00800733 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800733:	55                   	push   %ebp
  800734:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800736:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80073a:	7e 1c                	jle    800758 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  80073c:	8b 45 08             	mov    0x8(%ebp),%eax
  80073f:	8b 00                	mov    (%eax),%eax
  800741:	8d 50 08             	lea    0x8(%eax),%edx
  800744:	8b 45 08             	mov    0x8(%ebp),%eax
  800747:	89 10                	mov    %edx,(%eax)
  800749:	8b 45 08             	mov    0x8(%ebp),%eax
  80074c:	8b 00                	mov    (%eax),%eax
  80074e:	83 e8 08             	sub    $0x8,%eax
  800751:	8b 50 04             	mov    0x4(%eax),%edx
  800754:	8b 00                	mov    (%eax),%eax
  800756:	eb 40                	jmp    800798 <getuint+0x65>
	else if (lflag)
  800758:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80075c:	74 1e                	je     80077c <getuint+0x49>
		return va_arg(*ap, unsigned long);
  80075e:	8b 45 08             	mov    0x8(%ebp),%eax
  800761:	8b 00                	mov    (%eax),%eax
  800763:	8d 50 04             	lea    0x4(%eax),%edx
  800766:	8b 45 08             	mov    0x8(%ebp),%eax
  800769:	89 10                	mov    %edx,(%eax)
  80076b:	8b 45 08             	mov    0x8(%ebp),%eax
  80076e:	8b 00                	mov    (%eax),%eax
  800770:	83 e8 04             	sub    $0x4,%eax
  800773:	8b 00                	mov    (%eax),%eax
  800775:	ba 00 00 00 00       	mov    $0x0,%edx
  80077a:	eb 1c                	jmp    800798 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  80077c:	8b 45 08             	mov    0x8(%ebp),%eax
  80077f:	8b 00                	mov    (%eax),%eax
  800781:	8d 50 04             	lea    0x4(%eax),%edx
  800784:	8b 45 08             	mov    0x8(%ebp),%eax
  800787:	89 10                	mov    %edx,(%eax)
  800789:	8b 45 08             	mov    0x8(%ebp),%eax
  80078c:	8b 00                	mov    (%eax),%eax
  80078e:	83 e8 04             	sub    $0x4,%eax
  800791:	8b 00                	mov    (%eax),%eax
  800793:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800798:	5d                   	pop    %ebp
  800799:	c3                   	ret    

0080079a <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  80079a:	55                   	push   %ebp
  80079b:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80079d:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8007a1:	7e 1c                	jle    8007bf <getint+0x25>
		return va_arg(*ap, long long);
  8007a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8007a6:	8b 00                	mov    (%eax),%eax
  8007a8:	8d 50 08             	lea    0x8(%eax),%edx
  8007ab:	8b 45 08             	mov    0x8(%ebp),%eax
  8007ae:	89 10                	mov    %edx,(%eax)
  8007b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8007b3:	8b 00                	mov    (%eax),%eax
  8007b5:	83 e8 08             	sub    $0x8,%eax
  8007b8:	8b 50 04             	mov    0x4(%eax),%edx
  8007bb:	8b 00                	mov    (%eax),%eax
  8007bd:	eb 38                	jmp    8007f7 <getint+0x5d>
	else if (lflag)
  8007bf:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8007c3:	74 1a                	je     8007df <getint+0x45>
		return va_arg(*ap, long);
  8007c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8007c8:	8b 00                	mov    (%eax),%eax
  8007ca:	8d 50 04             	lea    0x4(%eax),%edx
  8007cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8007d0:	89 10                	mov    %edx,(%eax)
  8007d2:	8b 45 08             	mov    0x8(%ebp),%eax
  8007d5:	8b 00                	mov    (%eax),%eax
  8007d7:	83 e8 04             	sub    $0x4,%eax
  8007da:	8b 00                	mov    (%eax),%eax
  8007dc:	99                   	cltd   
  8007dd:	eb 18                	jmp    8007f7 <getint+0x5d>
	else
		return va_arg(*ap, int);
  8007df:	8b 45 08             	mov    0x8(%ebp),%eax
  8007e2:	8b 00                	mov    (%eax),%eax
  8007e4:	8d 50 04             	lea    0x4(%eax),%edx
  8007e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8007ea:	89 10                	mov    %edx,(%eax)
  8007ec:	8b 45 08             	mov    0x8(%ebp),%eax
  8007ef:	8b 00                	mov    (%eax),%eax
  8007f1:	83 e8 04             	sub    $0x4,%eax
  8007f4:	8b 00                	mov    (%eax),%eax
  8007f6:	99                   	cltd   
}
  8007f7:	5d                   	pop    %ebp
  8007f8:	c3                   	ret    

008007f9 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8007f9:	55                   	push   %ebp
  8007fa:	89 e5                	mov    %esp,%ebp
  8007fc:	56                   	push   %esi
  8007fd:	53                   	push   %ebx
  8007fe:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800801:	eb 17                	jmp    80081a <vprintfmt+0x21>
			if (ch == '\0')
  800803:	85 db                	test   %ebx,%ebx
  800805:	0f 84 c1 03 00 00    	je     800bcc <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  80080b:	83 ec 08             	sub    $0x8,%esp
  80080e:	ff 75 0c             	pushl  0xc(%ebp)
  800811:	53                   	push   %ebx
  800812:	8b 45 08             	mov    0x8(%ebp),%eax
  800815:	ff d0                	call   *%eax
  800817:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  80081a:	8b 45 10             	mov    0x10(%ebp),%eax
  80081d:	8d 50 01             	lea    0x1(%eax),%edx
  800820:	89 55 10             	mov    %edx,0x10(%ebp)
  800823:	8a 00                	mov    (%eax),%al
  800825:	0f b6 d8             	movzbl %al,%ebx
  800828:	83 fb 25             	cmp    $0x25,%ebx
  80082b:	75 d6                	jne    800803 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  80082d:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800831:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800838:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  80083f:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800846:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  80084d:	8b 45 10             	mov    0x10(%ebp),%eax
  800850:	8d 50 01             	lea    0x1(%eax),%edx
  800853:	89 55 10             	mov    %edx,0x10(%ebp)
  800856:	8a 00                	mov    (%eax),%al
  800858:	0f b6 d8             	movzbl %al,%ebx
  80085b:	8d 43 dd             	lea    -0x23(%ebx),%eax
  80085e:	83 f8 5b             	cmp    $0x5b,%eax
  800861:	0f 87 3d 03 00 00    	ja     800ba4 <vprintfmt+0x3ab>
  800867:	8b 04 85 d8 22 80 00 	mov    0x8022d8(,%eax,4),%eax
  80086e:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800870:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800874:	eb d7                	jmp    80084d <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800876:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  80087a:	eb d1                	jmp    80084d <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80087c:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800883:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800886:	89 d0                	mov    %edx,%eax
  800888:	c1 e0 02             	shl    $0x2,%eax
  80088b:	01 d0                	add    %edx,%eax
  80088d:	01 c0                	add    %eax,%eax
  80088f:	01 d8                	add    %ebx,%eax
  800891:	83 e8 30             	sub    $0x30,%eax
  800894:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800897:	8b 45 10             	mov    0x10(%ebp),%eax
  80089a:	8a 00                	mov    (%eax),%al
  80089c:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  80089f:	83 fb 2f             	cmp    $0x2f,%ebx
  8008a2:	7e 3e                	jle    8008e2 <vprintfmt+0xe9>
  8008a4:	83 fb 39             	cmp    $0x39,%ebx
  8008a7:	7f 39                	jg     8008e2 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8008a9:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  8008ac:	eb d5                	jmp    800883 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  8008ae:	8b 45 14             	mov    0x14(%ebp),%eax
  8008b1:	83 c0 04             	add    $0x4,%eax
  8008b4:	89 45 14             	mov    %eax,0x14(%ebp)
  8008b7:	8b 45 14             	mov    0x14(%ebp),%eax
  8008ba:	83 e8 04             	sub    $0x4,%eax
  8008bd:	8b 00                	mov    (%eax),%eax
  8008bf:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  8008c2:	eb 1f                	jmp    8008e3 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  8008c4:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8008c8:	79 83                	jns    80084d <vprintfmt+0x54>
				width = 0;
  8008ca:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  8008d1:	e9 77 ff ff ff       	jmp    80084d <vprintfmt+0x54>

		case '#':
			altflag = 1;
  8008d6:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  8008dd:	e9 6b ff ff ff       	jmp    80084d <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  8008e2:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  8008e3:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8008e7:	0f 89 60 ff ff ff    	jns    80084d <vprintfmt+0x54>
				width = precision, precision = -1;
  8008ed:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8008f0:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8008f3:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  8008fa:	e9 4e ff ff ff       	jmp    80084d <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8008ff:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800902:	e9 46 ff ff ff       	jmp    80084d <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800907:	8b 45 14             	mov    0x14(%ebp),%eax
  80090a:	83 c0 04             	add    $0x4,%eax
  80090d:	89 45 14             	mov    %eax,0x14(%ebp)
  800910:	8b 45 14             	mov    0x14(%ebp),%eax
  800913:	83 e8 04             	sub    $0x4,%eax
  800916:	8b 00                	mov    (%eax),%eax
  800918:	83 ec 08             	sub    $0x8,%esp
  80091b:	ff 75 0c             	pushl  0xc(%ebp)
  80091e:	50                   	push   %eax
  80091f:	8b 45 08             	mov    0x8(%ebp),%eax
  800922:	ff d0                	call   *%eax
  800924:	83 c4 10             	add    $0x10,%esp
			break;
  800927:	e9 9b 02 00 00       	jmp    800bc7 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  80092c:	8b 45 14             	mov    0x14(%ebp),%eax
  80092f:	83 c0 04             	add    $0x4,%eax
  800932:	89 45 14             	mov    %eax,0x14(%ebp)
  800935:	8b 45 14             	mov    0x14(%ebp),%eax
  800938:	83 e8 04             	sub    $0x4,%eax
  80093b:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  80093d:	85 db                	test   %ebx,%ebx
  80093f:	79 02                	jns    800943 <vprintfmt+0x14a>
				err = -err;
  800941:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800943:	83 fb 64             	cmp    $0x64,%ebx
  800946:	7f 0b                	jg     800953 <vprintfmt+0x15a>
  800948:	8b 34 9d 20 21 80 00 	mov    0x802120(,%ebx,4),%esi
  80094f:	85 f6                	test   %esi,%esi
  800951:	75 19                	jne    80096c <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800953:	53                   	push   %ebx
  800954:	68 c5 22 80 00       	push   $0x8022c5
  800959:	ff 75 0c             	pushl  0xc(%ebp)
  80095c:	ff 75 08             	pushl  0x8(%ebp)
  80095f:	e8 70 02 00 00       	call   800bd4 <printfmt>
  800964:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800967:	e9 5b 02 00 00       	jmp    800bc7 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  80096c:	56                   	push   %esi
  80096d:	68 ce 22 80 00       	push   $0x8022ce
  800972:	ff 75 0c             	pushl  0xc(%ebp)
  800975:	ff 75 08             	pushl  0x8(%ebp)
  800978:	e8 57 02 00 00       	call   800bd4 <printfmt>
  80097d:	83 c4 10             	add    $0x10,%esp
			break;
  800980:	e9 42 02 00 00       	jmp    800bc7 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800985:	8b 45 14             	mov    0x14(%ebp),%eax
  800988:	83 c0 04             	add    $0x4,%eax
  80098b:	89 45 14             	mov    %eax,0x14(%ebp)
  80098e:	8b 45 14             	mov    0x14(%ebp),%eax
  800991:	83 e8 04             	sub    $0x4,%eax
  800994:	8b 30                	mov    (%eax),%esi
  800996:	85 f6                	test   %esi,%esi
  800998:	75 05                	jne    80099f <vprintfmt+0x1a6>
				p = "(null)";
  80099a:	be d1 22 80 00       	mov    $0x8022d1,%esi
			if (width > 0 && padc != '-')
  80099f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8009a3:	7e 6d                	jle    800a12 <vprintfmt+0x219>
  8009a5:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  8009a9:	74 67                	je     800a12 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  8009ab:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8009ae:	83 ec 08             	sub    $0x8,%esp
  8009b1:	50                   	push   %eax
  8009b2:	56                   	push   %esi
  8009b3:	e8 1e 03 00 00       	call   800cd6 <strnlen>
  8009b8:	83 c4 10             	add    $0x10,%esp
  8009bb:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  8009be:	eb 16                	jmp    8009d6 <vprintfmt+0x1dd>
					putch(padc, putdat);
  8009c0:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  8009c4:	83 ec 08             	sub    $0x8,%esp
  8009c7:	ff 75 0c             	pushl  0xc(%ebp)
  8009ca:	50                   	push   %eax
  8009cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8009ce:	ff d0                	call   *%eax
  8009d0:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  8009d3:	ff 4d e4             	decl   -0x1c(%ebp)
  8009d6:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8009da:	7f e4                	jg     8009c0 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8009dc:	eb 34                	jmp    800a12 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  8009de:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8009e2:	74 1c                	je     800a00 <vprintfmt+0x207>
  8009e4:	83 fb 1f             	cmp    $0x1f,%ebx
  8009e7:	7e 05                	jle    8009ee <vprintfmt+0x1f5>
  8009e9:	83 fb 7e             	cmp    $0x7e,%ebx
  8009ec:	7e 12                	jle    800a00 <vprintfmt+0x207>
					putch('?', putdat);
  8009ee:	83 ec 08             	sub    $0x8,%esp
  8009f1:	ff 75 0c             	pushl  0xc(%ebp)
  8009f4:	6a 3f                	push   $0x3f
  8009f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8009f9:	ff d0                	call   *%eax
  8009fb:	83 c4 10             	add    $0x10,%esp
  8009fe:	eb 0f                	jmp    800a0f <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800a00:	83 ec 08             	sub    $0x8,%esp
  800a03:	ff 75 0c             	pushl  0xc(%ebp)
  800a06:	53                   	push   %ebx
  800a07:	8b 45 08             	mov    0x8(%ebp),%eax
  800a0a:	ff d0                	call   *%eax
  800a0c:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800a0f:	ff 4d e4             	decl   -0x1c(%ebp)
  800a12:	89 f0                	mov    %esi,%eax
  800a14:	8d 70 01             	lea    0x1(%eax),%esi
  800a17:	8a 00                	mov    (%eax),%al
  800a19:	0f be d8             	movsbl %al,%ebx
  800a1c:	85 db                	test   %ebx,%ebx
  800a1e:	74 24                	je     800a44 <vprintfmt+0x24b>
  800a20:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800a24:	78 b8                	js     8009de <vprintfmt+0x1e5>
  800a26:	ff 4d e0             	decl   -0x20(%ebp)
  800a29:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800a2d:	79 af                	jns    8009de <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800a2f:	eb 13                	jmp    800a44 <vprintfmt+0x24b>
				putch(' ', putdat);
  800a31:	83 ec 08             	sub    $0x8,%esp
  800a34:	ff 75 0c             	pushl  0xc(%ebp)
  800a37:	6a 20                	push   $0x20
  800a39:	8b 45 08             	mov    0x8(%ebp),%eax
  800a3c:	ff d0                	call   *%eax
  800a3e:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800a41:	ff 4d e4             	decl   -0x1c(%ebp)
  800a44:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a48:	7f e7                	jg     800a31 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800a4a:	e9 78 01 00 00       	jmp    800bc7 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800a4f:	83 ec 08             	sub    $0x8,%esp
  800a52:	ff 75 e8             	pushl  -0x18(%ebp)
  800a55:	8d 45 14             	lea    0x14(%ebp),%eax
  800a58:	50                   	push   %eax
  800a59:	e8 3c fd ff ff       	call   80079a <getint>
  800a5e:	83 c4 10             	add    $0x10,%esp
  800a61:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a64:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800a67:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800a6a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800a6d:	85 d2                	test   %edx,%edx
  800a6f:	79 23                	jns    800a94 <vprintfmt+0x29b>
				putch('-', putdat);
  800a71:	83 ec 08             	sub    $0x8,%esp
  800a74:	ff 75 0c             	pushl  0xc(%ebp)
  800a77:	6a 2d                	push   $0x2d
  800a79:	8b 45 08             	mov    0x8(%ebp),%eax
  800a7c:	ff d0                	call   *%eax
  800a7e:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800a81:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800a84:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800a87:	f7 d8                	neg    %eax
  800a89:	83 d2 00             	adc    $0x0,%edx
  800a8c:	f7 da                	neg    %edx
  800a8e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a91:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800a94:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800a9b:	e9 bc 00 00 00       	jmp    800b5c <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800aa0:	83 ec 08             	sub    $0x8,%esp
  800aa3:	ff 75 e8             	pushl  -0x18(%ebp)
  800aa6:	8d 45 14             	lea    0x14(%ebp),%eax
  800aa9:	50                   	push   %eax
  800aaa:	e8 84 fc ff ff       	call   800733 <getuint>
  800aaf:	83 c4 10             	add    $0x10,%esp
  800ab2:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ab5:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800ab8:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800abf:	e9 98 00 00 00       	jmp    800b5c <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800ac4:	83 ec 08             	sub    $0x8,%esp
  800ac7:	ff 75 0c             	pushl  0xc(%ebp)
  800aca:	6a 58                	push   $0x58
  800acc:	8b 45 08             	mov    0x8(%ebp),%eax
  800acf:	ff d0                	call   *%eax
  800ad1:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800ad4:	83 ec 08             	sub    $0x8,%esp
  800ad7:	ff 75 0c             	pushl  0xc(%ebp)
  800ada:	6a 58                	push   $0x58
  800adc:	8b 45 08             	mov    0x8(%ebp),%eax
  800adf:	ff d0                	call   *%eax
  800ae1:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800ae4:	83 ec 08             	sub    $0x8,%esp
  800ae7:	ff 75 0c             	pushl  0xc(%ebp)
  800aea:	6a 58                	push   $0x58
  800aec:	8b 45 08             	mov    0x8(%ebp),%eax
  800aef:	ff d0                	call   *%eax
  800af1:	83 c4 10             	add    $0x10,%esp
			break;
  800af4:	e9 ce 00 00 00       	jmp    800bc7 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800af9:	83 ec 08             	sub    $0x8,%esp
  800afc:	ff 75 0c             	pushl  0xc(%ebp)
  800aff:	6a 30                	push   $0x30
  800b01:	8b 45 08             	mov    0x8(%ebp),%eax
  800b04:	ff d0                	call   *%eax
  800b06:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800b09:	83 ec 08             	sub    $0x8,%esp
  800b0c:	ff 75 0c             	pushl  0xc(%ebp)
  800b0f:	6a 78                	push   $0x78
  800b11:	8b 45 08             	mov    0x8(%ebp),%eax
  800b14:	ff d0                	call   *%eax
  800b16:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800b19:	8b 45 14             	mov    0x14(%ebp),%eax
  800b1c:	83 c0 04             	add    $0x4,%eax
  800b1f:	89 45 14             	mov    %eax,0x14(%ebp)
  800b22:	8b 45 14             	mov    0x14(%ebp),%eax
  800b25:	83 e8 04             	sub    $0x4,%eax
  800b28:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800b2a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b2d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800b34:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800b3b:	eb 1f                	jmp    800b5c <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800b3d:	83 ec 08             	sub    $0x8,%esp
  800b40:	ff 75 e8             	pushl  -0x18(%ebp)
  800b43:	8d 45 14             	lea    0x14(%ebp),%eax
  800b46:	50                   	push   %eax
  800b47:	e8 e7 fb ff ff       	call   800733 <getuint>
  800b4c:	83 c4 10             	add    $0x10,%esp
  800b4f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b52:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800b55:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800b5c:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800b60:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800b63:	83 ec 04             	sub    $0x4,%esp
  800b66:	52                   	push   %edx
  800b67:	ff 75 e4             	pushl  -0x1c(%ebp)
  800b6a:	50                   	push   %eax
  800b6b:	ff 75 f4             	pushl  -0xc(%ebp)
  800b6e:	ff 75 f0             	pushl  -0x10(%ebp)
  800b71:	ff 75 0c             	pushl  0xc(%ebp)
  800b74:	ff 75 08             	pushl  0x8(%ebp)
  800b77:	e8 00 fb ff ff       	call   80067c <printnum>
  800b7c:	83 c4 20             	add    $0x20,%esp
			break;
  800b7f:	eb 46                	jmp    800bc7 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800b81:	83 ec 08             	sub    $0x8,%esp
  800b84:	ff 75 0c             	pushl  0xc(%ebp)
  800b87:	53                   	push   %ebx
  800b88:	8b 45 08             	mov    0x8(%ebp),%eax
  800b8b:	ff d0                	call   *%eax
  800b8d:	83 c4 10             	add    $0x10,%esp
			break;
  800b90:	eb 35                	jmp    800bc7 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800b92:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  800b99:	eb 2c                	jmp    800bc7 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800b9b:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  800ba2:	eb 23                	jmp    800bc7 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800ba4:	83 ec 08             	sub    $0x8,%esp
  800ba7:	ff 75 0c             	pushl  0xc(%ebp)
  800baa:	6a 25                	push   $0x25
  800bac:	8b 45 08             	mov    0x8(%ebp),%eax
  800baf:	ff d0                	call   *%eax
  800bb1:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800bb4:	ff 4d 10             	decl   0x10(%ebp)
  800bb7:	eb 03                	jmp    800bbc <vprintfmt+0x3c3>
  800bb9:	ff 4d 10             	decl   0x10(%ebp)
  800bbc:	8b 45 10             	mov    0x10(%ebp),%eax
  800bbf:	48                   	dec    %eax
  800bc0:	8a 00                	mov    (%eax),%al
  800bc2:	3c 25                	cmp    $0x25,%al
  800bc4:	75 f3                	jne    800bb9 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800bc6:	90                   	nop
		}
	}
  800bc7:	e9 35 fc ff ff       	jmp    800801 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800bcc:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800bcd:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800bd0:	5b                   	pop    %ebx
  800bd1:	5e                   	pop    %esi
  800bd2:	5d                   	pop    %ebp
  800bd3:	c3                   	ret    

00800bd4 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800bd4:	55                   	push   %ebp
  800bd5:	89 e5                	mov    %esp,%ebp
  800bd7:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800bda:	8d 45 10             	lea    0x10(%ebp),%eax
  800bdd:	83 c0 04             	add    $0x4,%eax
  800be0:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800be3:	8b 45 10             	mov    0x10(%ebp),%eax
  800be6:	ff 75 f4             	pushl  -0xc(%ebp)
  800be9:	50                   	push   %eax
  800bea:	ff 75 0c             	pushl  0xc(%ebp)
  800bed:	ff 75 08             	pushl  0x8(%ebp)
  800bf0:	e8 04 fc ff ff       	call   8007f9 <vprintfmt>
  800bf5:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800bf8:	90                   	nop
  800bf9:	c9                   	leave  
  800bfa:	c3                   	ret    

00800bfb <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800bfb:	55                   	push   %ebp
  800bfc:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800bfe:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c01:	8b 40 08             	mov    0x8(%eax),%eax
  800c04:	8d 50 01             	lea    0x1(%eax),%edx
  800c07:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c0a:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800c0d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c10:	8b 10                	mov    (%eax),%edx
  800c12:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c15:	8b 40 04             	mov    0x4(%eax),%eax
  800c18:	39 c2                	cmp    %eax,%edx
  800c1a:	73 12                	jae    800c2e <sprintputch+0x33>
		*b->buf++ = ch;
  800c1c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c1f:	8b 00                	mov    (%eax),%eax
  800c21:	8d 48 01             	lea    0x1(%eax),%ecx
  800c24:	8b 55 0c             	mov    0xc(%ebp),%edx
  800c27:	89 0a                	mov    %ecx,(%edx)
  800c29:	8b 55 08             	mov    0x8(%ebp),%edx
  800c2c:	88 10                	mov    %dl,(%eax)
}
  800c2e:	90                   	nop
  800c2f:	5d                   	pop    %ebp
  800c30:	c3                   	ret    

00800c31 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800c31:	55                   	push   %ebp
  800c32:	89 e5                	mov    %esp,%ebp
  800c34:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800c37:	8b 45 08             	mov    0x8(%ebp),%eax
  800c3a:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800c3d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c40:	8d 50 ff             	lea    -0x1(%eax),%edx
  800c43:	8b 45 08             	mov    0x8(%ebp),%eax
  800c46:	01 d0                	add    %edx,%eax
  800c48:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c4b:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800c52:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800c56:	74 06                	je     800c5e <vsnprintf+0x2d>
  800c58:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800c5c:	7f 07                	jg     800c65 <vsnprintf+0x34>
		return -E_INVAL;
  800c5e:	b8 03 00 00 00       	mov    $0x3,%eax
  800c63:	eb 20                	jmp    800c85 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800c65:	ff 75 14             	pushl  0x14(%ebp)
  800c68:	ff 75 10             	pushl  0x10(%ebp)
  800c6b:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800c6e:	50                   	push   %eax
  800c6f:	68 fb 0b 80 00       	push   $0x800bfb
  800c74:	e8 80 fb ff ff       	call   8007f9 <vprintfmt>
  800c79:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800c7c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800c7f:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800c82:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800c85:	c9                   	leave  
  800c86:	c3                   	ret    

00800c87 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800c87:	55                   	push   %ebp
  800c88:	89 e5                	mov    %esp,%ebp
  800c8a:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800c8d:	8d 45 10             	lea    0x10(%ebp),%eax
  800c90:	83 c0 04             	add    $0x4,%eax
  800c93:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800c96:	8b 45 10             	mov    0x10(%ebp),%eax
  800c99:	ff 75 f4             	pushl  -0xc(%ebp)
  800c9c:	50                   	push   %eax
  800c9d:	ff 75 0c             	pushl  0xc(%ebp)
  800ca0:	ff 75 08             	pushl  0x8(%ebp)
  800ca3:	e8 89 ff ff ff       	call   800c31 <vsnprintf>
  800ca8:	83 c4 10             	add    $0x10,%esp
  800cab:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800cae:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800cb1:	c9                   	leave  
  800cb2:	c3                   	ret    

00800cb3 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800cb3:	55                   	push   %ebp
  800cb4:	89 e5                	mov    %esp,%ebp
  800cb6:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800cb9:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800cc0:	eb 06                	jmp    800cc8 <strlen+0x15>
		n++;
  800cc2:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800cc5:	ff 45 08             	incl   0x8(%ebp)
  800cc8:	8b 45 08             	mov    0x8(%ebp),%eax
  800ccb:	8a 00                	mov    (%eax),%al
  800ccd:	84 c0                	test   %al,%al
  800ccf:	75 f1                	jne    800cc2 <strlen+0xf>
		n++;
	return n;
  800cd1:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800cd4:	c9                   	leave  
  800cd5:	c3                   	ret    

00800cd6 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800cd6:	55                   	push   %ebp
  800cd7:	89 e5                	mov    %esp,%ebp
  800cd9:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800cdc:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800ce3:	eb 09                	jmp    800cee <strnlen+0x18>
		n++;
  800ce5:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800ce8:	ff 45 08             	incl   0x8(%ebp)
  800ceb:	ff 4d 0c             	decl   0xc(%ebp)
  800cee:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800cf2:	74 09                	je     800cfd <strnlen+0x27>
  800cf4:	8b 45 08             	mov    0x8(%ebp),%eax
  800cf7:	8a 00                	mov    (%eax),%al
  800cf9:	84 c0                	test   %al,%al
  800cfb:	75 e8                	jne    800ce5 <strnlen+0xf>
		n++;
	return n;
  800cfd:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d00:	c9                   	leave  
  800d01:	c3                   	ret    

00800d02 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800d02:	55                   	push   %ebp
  800d03:	89 e5                	mov    %esp,%ebp
  800d05:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800d08:	8b 45 08             	mov    0x8(%ebp),%eax
  800d0b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800d0e:	90                   	nop
  800d0f:	8b 45 08             	mov    0x8(%ebp),%eax
  800d12:	8d 50 01             	lea    0x1(%eax),%edx
  800d15:	89 55 08             	mov    %edx,0x8(%ebp)
  800d18:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d1b:	8d 4a 01             	lea    0x1(%edx),%ecx
  800d1e:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800d21:	8a 12                	mov    (%edx),%dl
  800d23:	88 10                	mov    %dl,(%eax)
  800d25:	8a 00                	mov    (%eax),%al
  800d27:	84 c0                	test   %al,%al
  800d29:	75 e4                	jne    800d0f <strcpy+0xd>
		/* do nothing */;
	return ret;
  800d2b:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d2e:	c9                   	leave  
  800d2f:	c3                   	ret    

00800d30 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800d30:	55                   	push   %ebp
  800d31:	89 e5                	mov    %esp,%ebp
  800d33:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800d36:	8b 45 08             	mov    0x8(%ebp),%eax
  800d39:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800d3c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d43:	eb 1f                	jmp    800d64 <strncpy+0x34>
		*dst++ = *src;
  800d45:	8b 45 08             	mov    0x8(%ebp),%eax
  800d48:	8d 50 01             	lea    0x1(%eax),%edx
  800d4b:	89 55 08             	mov    %edx,0x8(%ebp)
  800d4e:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d51:	8a 12                	mov    (%edx),%dl
  800d53:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800d55:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d58:	8a 00                	mov    (%eax),%al
  800d5a:	84 c0                	test   %al,%al
  800d5c:	74 03                	je     800d61 <strncpy+0x31>
			src++;
  800d5e:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800d61:	ff 45 fc             	incl   -0x4(%ebp)
  800d64:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d67:	3b 45 10             	cmp    0x10(%ebp),%eax
  800d6a:	72 d9                	jb     800d45 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800d6c:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800d6f:	c9                   	leave  
  800d70:	c3                   	ret    

00800d71 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800d71:	55                   	push   %ebp
  800d72:	89 e5                	mov    %esp,%ebp
  800d74:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800d77:	8b 45 08             	mov    0x8(%ebp),%eax
  800d7a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800d7d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800d81:	74 30                	je     800db3 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800d83:	eb 16                	jmp    800d9b <strlcpy+0x2a>
			*dst++ = *src++;
  800d85:	8b 45 08             	mov    0x8(%ebp),%eax
  800d88:	8d 50 01             	lea    0x1(%eax),%edx
  800d8b:	89 55 08             	mov    %edx,0x8(%ebp)
  800d8e:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d91:	8d 4a 01             	lea    0x1(%edx),%ecx
  800d94:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800d97:	8a 12                	mov    (%edx),%dl
  800d99:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800d9b:	ff 4d 10             	decl   0x10(%ebp)
  800d9e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800da2:	74 09                	je     800dad <strlcpy+0x3c>
  800da4:	8b 45 0c             	mov    0xc(%ebp),%eax
  800da7:	8a 00                	mov    (%eax),%al
  800da9:	84 c0                	test   %al,%al
  800dab:	75 d8                	jne    800d85 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800dad:	8b 45 08             	mov    0x8(%ebp),%eax
  800db0:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800db3:	8b 55 08             	mov    0x8(%ebp),%edx
  800db6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800db9:	29 c2                	sub    %eax,%edx
  800dbb:	89 d0                	mov    %edx,%eax
}
  800dbd:	c9                   	leave  
  800dbe:	c3                   	ret    

00800dbf <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800dbf:	55                   	push   %ebp
  800dc0:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800dc2:	eb 06                	jmp    800dca <strcmp+0xb>
		p++, q++;
  800dc4:	ff 45 08             	incl   0x8(%ebp)
  800dc7:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800dca:	8b 45 08             	mov    0x8(%ebp),%eax
  800dcd:	8a 00                	mov    (%eax),%al
  800dcf:	84 c0                	test   %al,%al
  800dd1:	74 0e                	je     800de1 <strcmp+0x22>
  800dd3:	8b 45 08             	mov    0x8(%ebp),%eax
  800dd6:	8a 10                	mov    (%eax),%dl
  800dd8:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ddb:	8a 00                	mov    (%eax),%al
  800ddd:	38 c2                	cmp    %al,%dl
  800ddf:	74 e3                	je     800dc4 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800de1:	8b 45 08             	mov    0x8(%ebp),%eax
  800de4:	8a 00                	mov    (%eax),%al
  800de6:	0f b6 d0             	movzbl %al,%edx
  800de9:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dec:	8a 00                	mov    (%eax),%al
  800dee:	0f b6 c0             	movzbl %al,%eax
  800df1:	29 c2                	sub    %eax,%edx
  800df3:	89 d0                	mov    %edx,%eax
}
  800df5:	5d                   	pop    %ebp
  800df6:	c3                   	ret    

00800df7 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800df7:	55                   	push   %ebp
  800df8:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800dfa:	eb 09                	jmp    800e05 <strncmp+0xe>
		n--, p++, q++;
  800dfc:	ff 4d 10             	decl   0x10(%ebp)
  800dff:	ff 45 08             	incl   0x8(%ebp)
  800e02:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800e05:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e09:	74 17                	je     800e22 <strncmp+0x2b>
  800e0b:	8b 45 08             	mov    0x8(%ebp),%eax
  800e0e:	8a 00                	mov    (%eax),%al
  800e10:	84 c0                	test   %al,%al
  800e12:	74 0e                	je     800e22 <strncmp+0x2b>
  800e14:	8b 45 08             	mov    0x8(%ebp),%eax
  800e17:	8a 10                	mov    (%eax),%dl
  800e19:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e1c:	8a 00                	mov    (%eax),%al
  800e1e:	38 c2                	cmp    %al,%dl
  800e20:	74 da                	je     800dfc <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800e22:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e26:	75 07                	jne    800e2f <strncmp+0x38>
		return 0;
  800e28:	b8 00 00 00 00       	mov    $0x0,%eax
  800e2d:	eb 14                	jmp    800e43 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800e2f:	8b 45 08             	mov    0x8(%ebp),%eax
  800e32:	8a 00                	mov    (%eax),%al
  800e34:	0f b6 d0             	movzbl %al,%edx
  800e37:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e3a:	8a 00                	mov    (%eax),%al
  800e3c:	0f b6 c0             	movzbl %al,%eax
  800e3f:	29 c2                	sub    %eax,%edx
  800e41:	89 d0                	mov    %edx,%eax
}
  800e43:	5d                   	pop    %ebp
  800e44:	c3                   	ret    

00800e45 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800e45:	55                   	push   %ebp
  800e46:	89 e5                	mov    %esp,%ebp
  800e48:	83 ec 04             	sub    $0x4,%esp
  800e4b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e4e:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800e51:	eb 12                	jmp    800e65 <strchr+0x20>
		if (*s == c)
  800e53:	8b 45 08             	mov    0x8(%ebp),%eax
  800e56:	8a 00                	mov    (%eax),%al
  800e58:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800e5b:	75 05                	jne    800e62 <strchr+0x1d>
			return (char *) s;
  800e5d:	8b 45 08             	mov    0x8(%ebp),%eax
  800e60:	eb 11                	jmp    800e73 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800e62:	ff 45 08             	incl   0x8(%ebp)
  800e65:	8b 45 08             	mov    0x8(%ebp),%eax
  800e68:	8a 00                	mov    (%eax),%al
  800e6a:	84 c0                	test   %al,%al
  800e6c:	75 e5                	jne    800e53 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800e6e:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800e73:	c9                   	leave  
  800e74:	c3                   	ret    

00800e75 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800e75:	55                   	push   %ebp
  800e76:	89 e5                	mov    %esp,%ebp
  800e78:	83 ec 04             	sub    $0x4,%esp
  800e7b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e7e:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800e81:	eb 0d                	jmp    800e90 <strfind+0x1b>
		if (*s == c)
  800e83:	8b 45 08             	mov    0x8(%ebp),%eax
  800e86:	8a 00                	mov    (%eax),%al
  800e88:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800e8b:	74 0e                	je     800e9b <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800e8d:	ff 45 08             	incl   0x8(%ebp)
  800e90:	8b 45 08             	mov    0x8(%ebp),%eax
  800e93:	8a 00                	mov    (%eax),%al
  800e95:	84 c0                	test   %al,%al
  800e97:	75 ea                	jne    800e83 <strfind+0xe>
  800e99:	eb 01                	jmp    800e9c <strfind+0x27>
		if (*s == c)
			break;
  800e9b:	90                   	nop
	return (char *) s;
  800e9c:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800e9f:	c9                   	leave  
  800ea0:	c3                   	ret    

00800ea1 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800ea1:	55                   	push   %ebp
  800ea2:	89 e5                	mov    %esp,%ebp
  800ea4:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800ea7:	8b 45 08             	mov    0x8(%ebp),%eax
  800eaa:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800ead:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800eb1:	76 63                	jbe    800f16 <memset+0x75>
		uint64 data_block = c;
  800eb3:	8b 45 0c             	mov    0xc(%ebp),%eax
  800eb6:	99                   	cltd   
  800eb7:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800eba:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800ebd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ec0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800ec3:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800ec7:	c1 e0 08             	shl    $0x8,%eax
  800eca:	09 45 f0             	or     %eax,-0x10(%ebp)
  800ecd:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800ed0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ed3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800ed6:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800eda:	c1 e0 10             	shl    $0x10,%eax
  800edd:	09 45 f0             	or     %eax,-0x10(%ebp)
  800ee0:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800ee3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ee6:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800ee9:	89 c2                	mov    %eax,%edx
  800eeb:	b8 00 00 00 00       	mov    $0x0,%eax
  800ef0:	09 45 f0             	or     %eax,-0x10(%ebp)
  800ef3:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800ef6:	eb 18                	jmp    800f10 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800ef8:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800efb:	8d 41 08             	lea    0x8(%ecx),%eax
  800efe:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800f01:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f04:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f07:	89 01                	mov    %eax,(%ecx)
  800f09:	89 51 04             	mov    %edx,0x4(%ecx)
  800f0c:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800f10:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f14:	77 e2                	ja     800ef8 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800f16:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f1a:	74 23                	je     800f3f <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800f1c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f1f:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800f22:	eb 0e                	jmp    800f32 <memset+0x91>
			*p8++ = (uint8)c;
  800f24:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800f27:	8d 50 01             	lea    0x1(%eax),%edx
  800f2a:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800f2d:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f30:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800f32:	8b 45 10             	mov    0x10(%ebp),%eax
  800f35:	8d 50 ff             	lea    -0x1(%eax),%edx
  800f38:	89 55 10             	mov    %edx,0x10(%ebp)
  800f3b:	85 c0                	test   %eax,%eax
  800f3d:	75 e5                	jne    800f24 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800f3f:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f42:	c9                   	leave  
  800f43:	c3                   	ret    

00800f44 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800f44:	55                   	push   %ebp
  800f45:	89 e5                	mov    %esp,%ebp
  800f47:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800f4a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f4d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800f50:	8b 45 08             	mov    0x8(%ebp),%eax
  800f53:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800f56:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f5a:	76 24                	jbe    800f80 <memcpy+0x3c>
		while(n >= 8){
  800f5c:	eb 1c                	jmp    800f7a <memcpy+0x36>
			*d64 = *s64;
  800f5e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f61:	8b 50 04             	mov    0x4(%eax),%edx
  800f64:	8b 00                	mov    (%eax),%eax
  800f66:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  800f69:	89 01                	mov    %eax,(%ecx)
  800f6b:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  800f6e:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  800f72:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  800f76:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  800f7a:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f7e:	77 de                	ja     800f5e <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  800f80:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f84:	74 31                	je     800fb7 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  800f86:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f89:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  800f8c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800f8f:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  800f92:	eb 16                	jmp    800faa <memcpy+0x66>
			*d8++ = *s8++;
  800f94:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f97:	8d 50 01             	lea    0x1(%eax),%edx
  800f9a:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800f9d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fa0:	8d 4a 01             	lea    0x1(%edx),%ecx
  800fa3:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  800fa6:	8a 12                	mov    (%edx),%dl
  800fa8:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  800faa:	8b 45 10             	mov    0x10(%ebp),%eax
  800fad:	8d 50 ff             	lea    -0x1(%eax),%edx
  800fb0:	89 55 10             	mov    %edx,0x10(%ebp)
  800fb3:	85 c0                	test   %eax,%eax
  800fb5:	75 dd                	jne    800f94 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  800fb7:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800fba:	c9                   	leave  
  800fbb:	c3                   	ret    

00800fbc <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  800fbc:	55                   	push   %ebp
  800fbd:	89 e5                	mov    %esp,%ebp
  800fbf:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  800fc2:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fc5:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  800fc8:	8b 45 08             	mov    0x8(%ebp),%eax
  800fcb:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  800fce:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fd1:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800fd4:	73 50                	jae    801026 <memmove+0x6a>
  800fd6:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800fd9:	8b 45 10             	mov    0x10(%ebp),%eax
  800fdc:	01 d0                	add    %edx,%eax
  800fde:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800fe1:	76 43                	jbe    801026 <memmove+0x6a>
		s += n;
  800fe3:	8b 45 10             	mov    0x10(%ebp),%eax
  800fe6:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  800fe9:	8b 45 10             	mov    0x10(%ebp),%eax
  800fec:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  800fef:	eb 10                	jmp    801001 <memmove+0x45>
			*--d = *--s;
  800ff1:	ff 4d f8             	decl   -0x8(%ebp)
  800ff4:	ff 4d fc             	decl   -0x4(%ebp)
  800ff7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800ffa:	8a 10                	mov    (%eax),%dl
  800ffc:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800fff:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  801001:	8b 45 10             	mov    0x10(%ebp),%eax
  801004:	8d 50 ff             	lea    -0x1(%eax),%edx
  801007:	89 55 10             	mov    %edx,0x10(%ebp)
  80100a:	85 c0                	test   %eax,%eax
  80100c:	75 e3                	jne    800ff1 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  80100e:	eb 23                	jmp    801033 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  801010:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801013:	8d 50 01             	lea    0x1(%eax),%edx
  801016:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801019:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80101c:	8d 4a 01             	lea    0x1(%edx),%ecx
  80101f:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  801022:	8a 12                	mov    (%edx),%dl
  801024:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  801026:	8b 45 10             	mov    0x10(%ebp),%eax
  801029:	8d 50 ff             	lea    -0x1(%eax),%edx
  80102c:	89 55 10             	mov    %edx,0x10(%ebp)
  80102f:	85 c0                	test   %eax,%eax
  801031:	75 dd                	jne    801010 <memmove+0x54>
			*d++ = *s++;

	return dst;
  801033:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801036:	c9                   	leave  
  801037:	c3                   	ret    

00801038 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801038:	55                   	push   %ebp
  801039:	89 e5                	mov    %esp,%ebp
  80103b:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  80103e:	8b 45 08             	mov    0x8(%ebp),%eax
  801041:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  801044:	8b 45 0c             	mov    0xc(%ebp),%eax
  801047:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  80104a:	eb 2a                	jmp    801076 <memcmp+0x3e>
		if (*s1 != *s2)
  80104c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80104f:	8a 10                	mov    (%eax),%dl
  801051:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801054:	8a 00                	mov    (%eax),%al
  801056:	38 c2                	cmp    %al,%dl
  801058:	74 16                	je     801070 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  80105a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80105d:	8a 00                	mov    (%eax),%al
  80105f:	0f b6 d0             	movzbl %al,%edx
  801062:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801065:	8a 00                	mov    (%eax),%al
  801067:	0f b6 c0             	movzbl %al,%eax
  80106a:	29 c2                	sub    %eax,%edx
  80106c:	89 d0                	mov    %edx,%eax
  80106e:	eb 18                	jmp    801088 <memcmp+0x50>
		s1++, s2++;
  801070:	ff 45 fc             	incl   -0x4(%ebp)
  801073:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801076:	8b 45 10             	mov    0x10(%ebp),%eax
  801079:	8d 50 ff             	lea    -0x1(%eax),%edx
  80107c:	89 55 10             	mov    %edx,0x10(%ebp)
  80107f:	85 c0                	test   %eax,%eax
  801081:	75 c9                	jne    80104c <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  801083:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801088:	c9                   	leave  
  801089:	c3                   	ret    

0080108a <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  80108a:	55                   	push   %ebp
  80108b:	89 e5                	mov    %esp,%ebp
  80108d:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  801090:	8b 55 08             	mov    0x8(%ebp),%edx
  801093:	8b 45 10             	mov    0x10(%ebp),%eax
  801096:	01 d0                	add    %edx,%eax
  801098:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  80109b:	eb 15                	jmp    8010b2 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  80109d:	8b 45 08             	mov    0x8(%ebp),%eax
  8010a0:	8a 00                	mov    (%eax),%al
  8010a2:	0f b6 d0             	movzbl %al,%edx
  8010a5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010a8:	0f b6 c0             	movzbl %al,%eax
  8010ab:	39 c2                	cmp    %eax,%edx
  8010ad:	74 0d                	je     8010bc <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  8010af:	ff 45 08             	incl   0x8(%ebp)
  8010b2:	8b 45 08             	mov    0x8(%ebp),%eax
  8010b5:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8010b8:	72 e3                	jb     80109d <memfind+0x13>
  8010ba:	eb 01                	jmp    8010bd <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  8010bc:	90                   	nop
	return (void *) s;
  8010bd:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8010c0:	c9                   	leave  
  8010c1:	c3                   	ret    

008010c2 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  8010c2:	55                   	push   %ebp
  8010c3:	89 e5                	mov    %esp,%ebp
  8010c5:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  8010c8:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  8010cf:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8010d6:	eb 03                	jmp    8010db <strtol+0x19>
		s++;
  8010d8:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8010db:	8b 45 08             	mov    0x8(%ebp),%eax
  8010de:	8a 00                	mov    (%eax),%al
  8010e0:	3c 20                	cmp    $0x20,%al
  8010e2:	74 f4                	je     8010d8 <strtol+0x16>
  8010e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8010e7:	8a 00                	mov    (%eax),%al
  8010e9:	3c 09                	cmp    $0x9,%al
  8010eb:	74 eb                	je     8010d8 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  8010ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8010f0:	8a 00                	mov    (%eax),%al
  8010f2:	3c 2b                	cmp    $0x2b,%al
  8010f4:	75 05                	jne    8010fb <strtol+0x39>
		s++;
  8010f6:	ff 45 08             	incl   0x8(%ebp)
  8010f9:	eb 13                	jmp    80110e <strtol+0x4c>
	else if (*s == '-')
  8010fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8010fe:	8a 00                	mov    (%eax),%al
  801100:	3c 2d                	cmp    $0x2d,%al
  801102:	75 0a                	jne    80110e <strtol+0x4c>
		s++, neg = 1;
  801104:	ff 45 08             	incl   0x8(%ebp)
  801107:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  80110e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801112:	74 06                	je     80111a <strtol+0x58>
  801114:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801118:	75 20                	jne    80113a <strtol+0x78>
  80111a:	8b 45 08             	mov    0x8(%ebp),%eax
  80111d:	8a 00                	mov    (%eax),%al
  80111f:	3c 30                	cmp    $0x30,%al
  801121:	75 17                	jne    80113a <strtol+0x78>
  801123:	8b 45 08             	mov    0x8(%ebp),%eax
  801126:	40                   	inc    %eax
  801127:	8a 00                	mov    (%eax),%al
  801129:	3c 78                	cmp    $0x78,%al
  80112b:	75 0d                	jne    80113a <strtol+0x78>
		s += 2, base = 16;
  80112d:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  801131:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801138:	eb 28                	jmp    801162 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  80113a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80113e:	75 15                	jne    801155 <strtol+0x93>
  801140:	8b 45 08             	mov    0x8(%ebp),%eax
  801143:	8a 00                	mov    (%eax),%al
  801145:	3c 30                	cmp    $0x30,%al
  801147:	75 0c                	jne    801155 <strtol+0x93>
		s++, base = 8;
  801149:	ff 45 08             	incl   0x8(%ebp)
  80114c:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801153:	eb 0d                	jmp    801162 <strtol+0xa0>
	else if (base == 0)
  801155:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801159:	75 07                	jne    801162 <strtol+0xa0>
		base = 10;
  80115b:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801162:	8b 45 08             	mov    0x8(%ebp),%eax
  801165:	8a 00                	mov    (%eax),%al
  801167:	3c 2f                	cmp    $0x2f,%al
  801169:	7e 19                	jle    801184 <strtol+0xc2>
  80116b:	8b 45 08             	mov    0x8(%ebp),%eax
  80116e:	8a 00                	mov    (%eax),%al
  801170:	3c 39                	cmp    $0x39,%al
  801172:	7f 10                	jg     801184 <strtol+0xc2>
			dig = *s - '0';
  801174:	8b 45 08             	mov    0x8(%ebp),%eax
  801177:	8a 00                	mov    (%eax),%al
  801179:	0f be c0             	movsbl %al,%eax
  80117c:	83 e8 30             	sub    $0x30,%eax
  80117f:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801182:	eb 42                	jmp    8011c6 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801184:	8b 45 08             	mov    0x8(%ebp),%eax
  801187:	8a 00                	mov    (%eax),%al
  801189:	3c 60                	cmp    $0x60,%al
  80118b:	7e 19                	jle    8011a6 <strtol+0xe4>
  80118d:	8b 45 08             	mov    0x8(%ebp),%eax
  801190:	8a 00                	mov    (%eax),%al
  801192:	3c 7a                	cmp    $0x7a,%al
  801194:	7f 10                	jg     8011a6 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801196:	8b 45 08             	mov    0x8(%ebp),%eax
  801199:	8a 00                	mov    (%eax),%al
  80119b:	0f be c0             	movsbl %al,%eax
  80119e:	83 e8 57             	sub    $0x57,%eax
  8011a1:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8011a4:	eb 20                	jmp    8011c6 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  8011a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8011a9:	8a 00                	mov    (%eax),%al
  8011ab:	3c 40                	cmp    $0x40,%al
  8011ad:	7e 39                	jle    8011e8 <strtol+0x126>
  8011af:	8b 45 08             	mov    0x8(%ebp),%eax
  8011b2:	8a 00                	mov    (%eax),%al
  8011b4:	3c 5a                	cmp    $0x5a,%al
  8011b6:	7f 30                	jg     8011e8 <strtol+0x126>
			dig = *s - 'A' + 10;
  8011b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8011bb:	8a 00                	mov    (%eax),%al
  8011bd:	0f be c0             	movsbl %al,%eax
  8011c0:	83 e8 37             	sub    $0x37,%eax
  8011c3:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  8011c6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8011c9:	3b 45 10             	cmp    0x10(%ebp),%eax
  8011cc:	7d 19                	jge    8011e7 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  8011ce:	ff 45 08             	incl   0x8(%ebp)
  8011d1:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011d4:	0f af 45 10          	imul   0x10(%ebp),%eax
  8011d8:	89 c2                	mov    %eax,%edx
  8011da:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8011dd:	01 d0                	add    %edx,%eax
  8011df:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  8011e2:	e9 7b ff ff ff       	jmp    801162 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  8011e7:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  8011e8:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8011ec:	74 08                	je     8011f6 <strtol+0x134>
		*endptr = (char *) s;
  8011ee:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011f1:	8b 55 08             	mov    0x8(%ebp),%edx
  8011f4:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  8011f6:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8011fa:	74 07                	je     801203 <strtol+0x141>
  8011fc:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011ff:	f7 d8                	neg    %eax
  801201:	eb 03                	jmp    801206 <strtol+0x144>
  801203:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801206:	c9                   	leave  
  801207:	c3                   	ret    

00801208 <ltostr>:

void
ltostr(long value, char *str)
{
  801208:	55                   	push   %ebp
  801209:	89 e5                	mov    %esp,%ebp
  80120b:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  80120e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801215:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  80121c:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801220:	79 13                	jns    801235 <ltostr+0x2d>
	{
		neg = 1;
  801222:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801229:	8b 45 0c             	mov    0xc(%ebp),%eax
  80122c:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  80122f:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801232:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801235:	8b 45 08             	mov    0x8(%ebp),%eax
  801238:	b9 0a 00 00 00       	mov    $0xa,%ecx
  80123d:	99                   	cltd   
  80123e:	f7 f9                	idiv   %ecx
  801240:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801243:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801246:	8d 50 01             	lea    0x1(%eax),%edx
  801249:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80124c:	89 c2                	mov    %eax,%edx
  80124e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801251:	01 d0                	add    %edx,%eax
  801253:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801256:	83 c2 30             	add    $0x30,%edx
  801259:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  80125b:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80125e:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801263:	f7 e9                	imul   %ecx
  801265:	c1 fa 02             	sar    $0x2,%edx
  801268:	89 c8                	mov    %ecx,%eax
  80126a:	c1 f8 1f             	sar    $0x1f,%eax
  80126d:	29 c2                	sub    %eax,%edx
  80126f:	89 d0                	mov    %edx,%eax
  801271:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801274:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801278:	75 bb                	jne    801235 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  80127a:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801281:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801284:	48                   	dec    %eax
  801285:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801288:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80128c:	74 3d                	je     8012cb <ltostr+0xc3>
		start = 1 ;
  80128e:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801295:	eb 34                	jmp    8012cb <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801297:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80129a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80129d:	01 d0                	add    %edx,%eax
  80129f:	8a 00                	mov    (%eax),%al
  8012a1:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8012a4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8012a7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012aa:	01 c2                	add    %eax,%edx
  8012ac:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8012af:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012b2:	01 c8                	add    %ecx,%eax
  8012b4:	8a 00                	mov    (%eax),%al
  8012b6:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  8012b8:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8012bb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012be:	01 c2                	add    %eax,%edx
  8012c0:	8a 45 eb             	mov    -0x15(%ebp),%al
  8012c3:	88 02                	mov    %al,(%edx)
		start++ ;
  8012c5:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8012c8:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8012cb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8012ce:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8012d1:	7c c4                	jl     801297 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  8012d3:	8b 55 f8             	mov    -0x8(%ebp),%edx
  8012d6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012d9:	01 d0                	add    %edx,%eax
  8012db:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  8012de:	90                   	nop
  8012df:	c9                   	leave  
  8012e0:	c3                   	ret    

008012e1 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  8012e1:	55                   	push   %ebp
  8012e2:	89 e5                	mov    %esp,%ebp
  8012e4:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  8012e7:	ff 75 08             	pushl  0x8(%ebp)
  8012ea:	e8 c4 f9 ff ff       	call   800cb3 <strlen>
  8012ef:	83 c4 04             	add    $0x4,%esp
  8012f2:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  8012f5:	ff 75 0c             	pushl  0xc(%ebp)
  8012f8:	e8 b6 f9 ff ff       	call   800cb3 <strlen>
  8012fd:	83 c4 04             	add    $0x4,%esp
  801300:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801303:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  80130a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801311:	eb 17                	jmp    80132a <strcconcat+0x49>
		final[s] = str1[s] ;
  801313:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801316:	8b 45 10             	mov    0x10(%ebp),%eax
  801319:	01 c2                	add    %eax,%edx
  80131b:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80131e:	8b 45 08             	mov    0x8(%ebp),%eax
  801321:	01 c8                	add    %ecx,%eax
  801323:	8a 00                	mov    (%eax),%al
  801325:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801327:	ff 45 fc             	incl   -0x4(%ebp)
  80132a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80132d:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801330:	7c e1                	jl     801313 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801332:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801339:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801340:	eb 1f                	jmp    801361 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801342:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801345:	8d 50 01             	lea    0x1(%eax),%edx
  801348:	89 55 fc             	mov    %edx,-0x4(%ebp)
  80134b:	89 c2                	mov    %eax,%edx
  80134d:	8b 45 10             	mov    0x10(%ebp),%eax
  801350:	01 c2                	add    %eax,%edx
  801352:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801355:	8b 45 0c             	mov    0xc(%ebp),%eax
  801358:	01 c8                	add    %ecx,%eax
  80135a:	8a 00                	mov    (%eax),%al
  80135c:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  80135e:	ff 45 f8             	incl   -0x8(%ebp)
  801361:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801364:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801367:	7c d9                	jl     801342 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801369:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80136c:	8b 45 10             	mov    0x10(%ebp),%eax
  80136f:	01 d0                	add    %edx,%eax
  801371:	c6 00 00             	movb   $0x0,(%eax)
}
  801374:	90                   	nop
  801375:	c9                   	leave  
  801376:	c3                   	ret    

00801377 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801377:	55                   	push   %ebp
  801378:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  80137a:	8b 45 14             	mov    0x14(%ebp),%eax
  80137d:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801383:	8b 45 14             	mov    0x14(%ebp),%eax
  801386:	8b 00                	mov    (%eax),%eax
  801388:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80138f:	8b 45 10             	mov    0x10(%ebp),%eax
  801392:	01 d0                	add    %edx,%eax
  801394:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  80139a:	eb 0c                	jmp    8013a8 <strsplit+0x31>
			*string++ = 0;
  80139c:	8b 45 08             	mov    0x8(%ebp),%eax
  80139f:	8d 50 01             	lea    0x1(%eax),%edx
  8013a2:	89 55 08             	mov    %edx,0x8(%ebp)
  8013a5:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8013a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8013ab:	8a 00                	mov    (%eax),%al
  8013ad:	84 c0                	test   %al,%al
  8013af:	74 18                	je     8013c9 <strsplit+0x52>
  8013b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8013b4:	8a 00                	mov    (%eax),%al
  8013b6:	0f be c0             	movsbl %al,%eax
  8013b9:	50                   	push   %eax
  8013ba:	ff 75 0c             	pushl  0xc(%ebp)
  8013bd:	e8 83 fa ff ff       	call   800e45 <strchr>
  8013c2:	83 c4 08             	add    $0x8,%esp
  8013c5:	85 c0                	test   %eax,%eax
  8013c7:	75 d3                	jne    80139c <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  8013c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8013cc:	8a 00                	mov    (%eax),%al
  8013ce:	84 c0                	test   %al,%al
  8013d0:	74 5a                	je     80142c <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  8013d2:	8b 45 14             	mov    0x14(%ebp),%eax
  8013d5:	8b 00                	mov    (%eax),%eax
  8013d7:	83 f8 0f             	cmp    $0xf,%eax
  8013da:	75 07                	jne    8013e3 <strsplit+0x6c>
		{
			return 0;
  8013dc:	b8 00 00 00 00       	mov    $0x0,%eax
  8013e1:	eb 66                	jmp    801449 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  8013e3:	8b 45 14             	mov    0x14(%ebp),%eax
  8013e6:	8b 00                	mov    (%eax),%eax
  8013e8:	8d 48 01             	lea    0x1(%eax),%ecx
  8013eb:	8b 55 14             	mov    0x14(%ebp),%edx
  8013ee:	89 0a                	mov    %ecx,(%edx)
  8013f0:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8013f7:	8b 45 10             	mov    0x10(%ebp),%eax
  8013fa:	01 c2                	add    %eax,%edx
  8013fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8013ff:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801401:	eb 03                	jmp    801406 <strsplit+0x8f>
			string++;
  801403:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801406:	8b 45 08             	mov    0x8(%ebp),%eax
  801409:	8a 00                	mov    (%eax),%al
  80140b:	84 c0                	test   %al,%al
  80140d:	74 8b                	je     80139a <strsplit+0x23>
  80140f:	8b 45 08             	mov    0x8(%ebp),%eax
  801412:	8a 00                	mov    (%eax),%al
  801414:	0f be c0             	movsbl %al,%eax
  801417:	50                   	push   %eax
  801418:	ff 75 0c             	pushl  0xc(%ebp)
  80141b:	e8 25 fa ff ff       	call   800e45 <strchr>
  801420:	83 c4 08             	add    $0x8,%esp
  801423:	85 c0                	test   %eax,%eax
  801425:	74 dc                	je     801403 <strsplit+0x8c>
			string++;
	}
  801427:	e9 6e ff ff ff       	jmp    80139a <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  80142c:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  80142d:	8b 45 14             	mov    0x14(%ebp),%eax
  801430:	8b 00                	mov    (%eax),%eax
  801432:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801439:	8b 45 10             	mov    0x10(%ebp),%eax
  80143c:	01 d0                	add    %edx,%eax
  80143e:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801444:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801449:	c9                   	leave  
  80144a:	c3                   	ret    

0080144b <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  80144b:	55                   	push   %ebp
  80144c:	89 e5                	mov    %esp,%ebp
  80144e:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801451:	8b 45 08             	mov    0x8(%ebp),%eax
  801454:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801457:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80145e:	eb 4a                	jmp    8014aa <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801460:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801463:	8b 45 08             	mov    0x8(%ebp),%eax
  801466:	01 c2                	add    %eax,%edx
  801468:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80146b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80146e:	01 c8                	add    %ecx,%eax
  801470:	8a 00                	mov    (%eax),%al
  801472:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801474:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801477:	8b 45 0c             	mov    0xc(%ebp),%eax
  80147a:	01 d0                	add    %edx,%eax
  80147c:	8a 00                	mov    (%eax),%al
  80147e:	3c 40                	cmp    $0x40,%al
  801480:	7e 25                	jle    8014a7 <str2lower+0x5c>
  801482:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801485:	8b 45 0c             	mov    0xc(%ebp),%eax
  801488:	01 d0                	add    %edx,%eax
  80148a:	8a 00                	mov    (%eax),%al
  80148c:	3c 5a                	cmp    $0x5a,%al
  80148e:	7f 17                	jg     8014a7 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801490:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801493:	8b 45 08             	mov    0x8(%ebp),%eax
  801496:	01 d0                	add    %edx,%eax
  801498:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80149b:	8b 55 08             	mov    0x8(%ebp),%edx
  80149e:	01 ca                	add    %ecx,%edx
  8014a0:	8a 12                	mov    (%edx),%dl
  8014a2:	83 c2 20             	add    $0x20,%edx
  8014a5:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8014a7:	ff 45 fc             	incl   -0x4(%ebp)
  8014aa:	ff 75 0c             	pushl  0xc(%ebp)
  8014ad:	e8 01 f8 ff ff       	call   800cb3 <strlen>
  8014b2:	83 c4 04             	add    $0x4,%esp
  8014b5:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8014b8:	7f a6                	jg     801460 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  8014ba:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8014bd:	c9                   	leave  
  8014be:	c3                   	ret    

008014bf <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8014bf:	55                   	push   %ebp
  8014c0:	89 e5                	mov    %esp,%ebp
  8014c2:	57                   	push   %edi
  8014c3:	56                   	push   %esi
  8014c4:	53                   	push   %ebx
  8014c5:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8014c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8014cb:	8b 55 0c             	mov    0xc(%ebp),%edx
  8014ce:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8014d1:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8014d4:	8b 7d 18             	mov    0x18(%ebp),%edi
  8014d7:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8014da:	cd 30                	int    $0x30
  8014dc:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8014df:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8014e2:	83 c4 10             	add    $0x10,%esp
  8014e5:	5b                   	pop    %ebx
  8014e6:	5e                   	pop    %esi
  8014e7:	5f                   	pop    %edi
  8014e8:	5d                   	pop    %ebp
  8014e9:	c3                   	ret    

008014ea <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  8014ea:	55                   	push   %ebp
  8014eb:	89 e5                	mov    %esp,%ebp
  8014ed:	83 ec 04             	sub    $0x4,%esp
  8014f0:	8b 45 10             	mov    0x10(%ebp),%eax
  8014f3:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  8014f6:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8014f9:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8014fd:	8b 45 08             	mov    0x8(%ebp),%eax
  801500:	6a 00                	push   $0x0
  801502:	51                   	push   %ecx
  801503:	52                   	push   %edx
  801504:	ff 75 0c             	pushl  0xc(%ebp)
  801507:	50                   	push   %eax
  801508:	6a 00                	push   $0x0
  80150a:	e8 b0 ff ff ff       	call   8014bf <syscall>
  80150f:	83 c4 18             	add    $0x18,%esp
}
  801512:	90                   	nop
  801513:	c9                   	leave  
  801514:	c3                   	ret    

00801515 <sys_cgetc>:

int
sys_cgetc(void)
{
  801515:	55                   	push   %ebp
  801516:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801518:	6a 00                	push   $0x0
  80151a:	6a 00                	push   $0x0
  80151c:	6a 00                	push   $0x0
  80151e:	6a 00                	push   $0x0
  801520:	6a 00                	push   $0x0
  801522:	6a 02                	push   $0x2
  801524:	e8 96 ff ff ff       	call   8014bf <syscall>
  801529:	83 c4 18             	add    $0x18,%esp
}
  80152c:	c9                   	leave  
  80152d:	c3                   	ret    

0080152e <sys_lock_cons>:

void sys_lock_cons(void)
{
  80152e:	55                   	push   %ebp
  80152f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801531:	6a 00                	push   $0x0
  801533:	6a 00                	push   $0x0
  801535:	6a 00                	push   $0x0
  801537:	6a 00                	push   $0x0
  801539:	6a 00                	push   $0x0
  80153b:	6a 03                	push   $0x3
  80153d:	e8 7d ff ff ff       	call   8014bf <syscall>
  801542:	83 c4 18             	add    $0x18,%esp
}
  801545:	90                   	nop
  801546:	c9                   	leave  
  801547:	c3                   	ret    

00801548 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801548:	55                   	push   %ebp
  801549:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  80154b:	6a 00                	push   $0x0
  80154d:	6a 00                	push   $0x0
  80154f:	6a 00                	push   $0x0
  801551:	6a 00                	push   $0x0
  801553:	6a 00                	push   $0x0
  801555:	6a 04                	push   $0x4
  801557:	e8 63 ff ff ff       	call   8014bf <syscall>
  80155c:	83 c4 18             	add    $0x18,%esp
}
  80155f:	90                   	nop
  801560:	c9                   	leave  
  801561:	c3                   	ret    

00801562 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801562:	55                   	push   %ebp
  801563:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801565:	8b 55 0c             	mov    0xc(%ebp),%edx
  801568:	8b 45 08             	mov    0x8(%ebp),%eax
  80156b:	6a 00                	push   $0x0
  80156d:	6a 00                	push   $0x0
  80156f:	6a 00                	push   $0x0
  801571:	52                   	push   %edx
  801572:	50                   	push   %eax
  801573:	6a 08                	push   $0x8
  801575:	e8 45 ff ff ff       	call   8014bf <syscall>
  80157a:	83 c4 18             	add    $0x18,%esp
}
  80157d:	c9                   	leave  
  80157e:	c3                   	ret    

0080157f <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  80157f:	55                   	push   %ebp
  801580:	89 e5                	mov    %esp,%ebp
  801582:	56                   	push   %esi
  801583:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801584:	8b 75 18             	mov    0x18(%ebp),%esi
  801587:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80158a:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80158d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801590:	8b 45 08             	mov    0x8(%ebp),%eax
  801593:	56                   	push   %esi
  801594:	53                   	push   %ebx
  801595:	51                   	push   %ecx
  801596:	52                   	push   %edx
  801597:	50                   	push   %eax
  801598:	6a 09                	push   $0x9
  80159a:	e8 20 ff ff ff       	call   8014bf <syscall>
  80159f:	83 c4 18             	add    $0x18,%esp
}
  8015a2:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8015a5:	5b                   	pop    %ebx
  8015a6:	5e                   	pop    %esi
  8015a7:	5d                   	pop    %ebp
  8015a8:	c3                   	ret    

008015a9 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8015a9:	55                   	push   %ebp
  8015aa:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8015ac:	6a 00                	push   $0x0
  8015ae:	6a 00                	push   $0x0
  8015b0:	6a 00                	push   $0x0
  8015b2:	6a 00                	push   $0x0
  8015b4:	ff 75 08             	pushl  0x8(%ebp)
  8015b7:	6a 0a                	push   $0xa
  8015b9:	e8 01 ff ff ff       	call   8014bf <syscall>
  8015be:	83 c4 18             	add    $0x18,%esp
}
  8015c1:	c9                   	leave  
  8015c2:	c3                   	ret    

008015c3 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8015c3:	55                   	push   %ebp
  8015c4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8015c6:	6a 00                	push   $0x0
  8015c8:	6a 00                	push   $0x0
  8015ca:	6a 00                	push   $0x0
  8015cc:	ff 75 0c             	pushl  0xc(%ebp)
  8015cf:	ff 75 08             	pushl  0x8(%ebp)
  8015d2:	6a 0b                	push   $0xb
  8015d4:	e8 e6 fe ff ff       	call   8014bf <syscall>
  8015d9:	83 c4 18             	add    $0x18,%esp
}
  8015dc:	c9                   	leave  
  8015dd:	c3                   	ret    

008015de <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8015de:	55                   	push   %ebp
  8015df:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8015e1:	6a 00                	push   $0x0
  8015e3:	6a 00                	push   $0x0
  8015e5:	6a 00                	push   $0x0
  8015e7:	6a 00                	push   $0x0
  8015e9:	6a 00                	push   $0x0
  8015eb:	6a 0c                	push   $0xc
  8015ed:	e8 cd fe ff ff       	call   8014bf <syscall>
  8015f2:	83 c4 18             	add    $0x18,%esp
}
  8015f5:	c9                   	leave  
  8015f6:	c3                   	ret    

008015f7 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8015f7:	55                   	push   %ebp
  8015f8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8015fa:	6a 00                	push   $0x0
  8015fc:	6a 00                	push   $0x0
  8015fe:	6a 00                	push   $0x0
  801600:	6a 00                	push   $0x0
  801602:	6a 00                	push   $0x0
  801604:	6a 0d                	push   $0xd
  801606:	e8 b4 fe ff ff       	call   8014bf <syscall>
  80160b:	83 c4 18             	add    $0x18,%esp
}
  80160e:	c9                   	leave  
  80160f:	c3                   	ret    

00801610 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801610:	55                   	push   %ebp
  801611:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801613:	6a 00                	push   $0x0
  801615:	6a 00                	push   $0x0
  801617:	6a 00                	push   $0x0
  801619:	6a 00                	push   $0x0
  80161b:	6a 00                	push   $0x0
  80161d:	6a 0e                	push   $0xe
  80161f:	e8 9b fe ff ff       	call   8014bf <syscall>
  801624:	83 c4 18             	add    $0x18,%esp
}
  801627:	c9                   	leave  
  801628:	c3                   	ret    

00801629 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801629:	55                   	push   %ebp
  80162a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  80162c:	6a 00                	push   $0x0
  80162e:	6a 00                	push   $0x0
  801630:	6a 00                	push   $0x0
  801632:	6a 00                	push   $0x0
  801634:	6a 00                	push   $0x0
  801636:	6a 0f                	push   $0xf
  801638:	e8 82 fe ff ff       	call   8014bf <syscall>
  80163d:	83 c4 18             	add    $0x18,%esp
}
  801640:	c9                   	leave  
  801641:	c3                   	ret    

00801642 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801642:	55                   	push   %ebp
  801643:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801645:	6a 00                	push   $0x0
  801647:	6a 00                	push   $0x0
  801649:	6a 00                	push   $0x0
  80164b:	6a 00                	push   $0x0
  80164d:	ff 75 08             	pushl  0x8(%ebp)
  801650:	6a 10                	push   $0x10
  801652:	e8 68 fe ff ff       	call   8014bf <syscall>
  801657:	83 c4 18             	add    $0x18,%esp
}
  80165a:	c9                   	leave  
  80165b:	c3                   	ret    

0080165c <sys_scarce_memory>:

void sys_scarce_memory()
{
  80165c:	55                   	push   %ebp
  80165d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  80165f:	6a 00                	push   $0x0
  801661:	6a 00                	push   $0x0
  801663:	6a 00                	push   $0x0
  801665:	6a 00                	push   $0x0
  801667:	6a 00                	push   $0x0
  801669:	6a 11                	push   $0x11
  80166b:	e8 4f fe ff ff       	call   8014bf <syscall>
  801670:	83 c4 18             	add    $0x18,%esp
}
  801673:	90                   	nop
  801674:	c9                   	leave  
  801675:	c3                   	ret    

00801676 <sys_cputc>:

void
sys_cputc(const char c)
{
  801676:	55                   	push   %ebp
  801677:	89 e5                	mov    %esp,%ebp
  801679:	83 ec 04             	sub    $0x4,%esp
  80167c:	8b 45 08             	mov    0x8(%ebp),%eax
  80167f:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801682:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801686:	6a 00                	push   $0x0
  801688:	6a 00                	push   $0x0
  80168a:	6a 00                	push   $0x0
  80168c:	6a 00                	push   $0x0
  80168e:	50                   	push   %eax
  80168f:	6a 01                	push   $0x1
  801691:	e8 29 fe ff ff       	call   8014bf <syscall>
  801696:	83 c4 18             	add    $0x18,%esp
}
  801699:	90                   	nop
  80169a:	c9                   	leave  
  80169b:	c3                   	ret    

0080169c <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  80169c:	55                   	push   %ebp
  80169d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  80169f:	6a 00                	push   $0x0
  8016a1:	6a 00                	push   $0x0
  8016a3:	6a 00                	push   $0x0
  8016a5:	6a 00                	push   $0x0
  8016a7:	6a 00                	push   $0x0
  8016a9:	6a 14                	push   $0x14
  8016ab:	e8 0f fe ff ff       	call   8014bf <syscall>
  8016b0:	83 c4 18             	add    $0x18,%esp
}
  8016b3:	90                   	nop
  8016b4:	c9                   	leave  
  8016b5:	c3                   	ret    

008016b6 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8016b6:	55                   	push   %ebp
  8016b7:	89 e5                	mov    %esp,%ebp
  8016b9:	83 ec 04             	sub    $0x4,%esp
  8016bc:	8b 45 10             	mov    0x10(%ebp),%eax
  8016bf:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8016c2:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8016c5:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8016c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8016cc:	6a 00                	push   $0x0
  8016ce:	51                   	push   %ecx
  8016cf:	52                   	push   %edx
  8016d0:	ff 75 0c             	pushl  0xc(%ebp)
  8016d3:	50                   	push   %eax
  8016d4:	6a 15                	push   $0x15
  8016d6:	e8 e4 fd ff ff       	call   8014bf <syscall>
  8016db:	83 c4 18             	add    $0x18,%esp
}
  8016de:	c9                   	leave  
  8016df:	c3                   	ret    

008016e0 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8016e0:	55                   	push   %ebp
  8016e1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8016e3:	8b 55 10             	mov    0x10(%ebp),%edx
  8016e6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016e9:	6a 00                	push   $0x0
  8016eb:	6a 00                	push   $0x0
  8016ed:	52                   	push   %edx
  8016ee:	50                   	push   %eax
  8016ef:	ff 75 08             	pushl  0x8(%ebp)
  8016f2:	6a 16                	push   $0x16
  8016f4:	e8 c6 fd ff ff       	call   8014bf <syscall>
  8016f9:	83 c4 18             	add    $0x18,%esp
}
  8016fc:	c9                   	leave  
  8016fd:	c3                   	ret    

008016fe <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8016fe:	55                   	push   %ebp
  8016ff:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801701:	8b 55 0c             	mov    0xc(%ebp),%edx
  801704:	8b 45 08             	mov    0x8(%ebp),%eax
  801707:	6a 00                	push   $0x0
  801709:	6a 00                	push   $0x0
  80170b:	6a 00                	push   $0x0
  80170d:	52                   	push   %edx
  80170e:	50                   	push   %eax
  80170f:	6a 17                	push   $0x17
  801711:	e8 a9 fd ff ff       	call   8014bf <syscall>
  801716:	83 c4 18             	add    $0x18,%esp
}
  801719:	c9                   	leave  
  80171a:	c3                   	ret    

0080171b <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  80171b:	55                   	push   %ebp
  80171c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80171e:	8b 55 0c             	mov    0xc(%ebp),%edx
  801721:	8b 45 08             	mov    0x8(%ebp),%eax
  801724:	6a 00                	push   $0x0
  801726:	6a 00                	push   $0x0
  801728:	6a 00                	push   $0x0
  80172a:	52                   	push   %edx
  80172b:	50                   	push   %eax
  80172c:	6a 18                	push   $0x18
  80172e:	e8 8c fd ff ff       	call   8014bf <syscall>
  801733:	83 c4 18             	add    $0x18,%esp
}
  801736:	c9                   	leave  
  801737:	c3                   	ret    

00801738 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801738:	55                   	push   %ebp
  801739:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  80173b:	8b 45 08             	mov    0x8(%ebp),%eax
  80173e:	6a 00                	push   $0x0
  801740:	ff 75 14             	pushl  0x14(%ebp)
  801743:	ff 75 10             	pushl  0x10(%ebp)
  801746:	ff 75 0c             	pushl  0xc(%ebp)
  801749:	50                   	push   %eax
  80174a:	6a 19                	push   $0x19
  80174c:	e8 6e fd ff ff       	call   8014bf <syscall>
  801751:	83 c4 18             	add    $0x18,%esp
}
  801754:	c9                   	leave  
  801755:	c3                   	ret    

00801756 <sys_run_env>:

void sys_run_env(int32 envId)
{
  801756:	55                   	push   %ebp
  801757:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801759:	8b 45 08             	mov    0x8(%ebp),%eax
  80175c:	6a 00                	push   $0x0
  80175e:	6a 00                	push   $0x0
  801760:	6a 00                	push   $0x0
  801762:	6a 00                	push   $0x0
  801764:	50                   	push   %eax
  801765:	6a 1a                	push   $0x1a
  801767:	e8 53 fd ff ff       	call   8014bf <syscall>
  80176c:	83 c4 18             	add    $0x18,%esp
}
  80176f:	90                   	nop
  801770:	c9                   	leave  
  801771:	c3                   	ret    

00801772 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801772:	55                   	push   %ebp
  801773:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801775:	8b 45 08             	mov    0x8(%ebp),%eax
  801778:	6a 00                	push   $0x0
  80177a:	6a 00                	push   $0x0
  80177c:	6a 00                	push   $0x0
  80177e:	6a 00                	push   $0x0
  801780:	50                   	push   %eax
  801781:	6a 1b                	push   $0x1b
  801783:	e8 37 fd ff ff       	call   8014bf <syscall>
  801788:	83 c4 18             	add    $0x18,%esp
}
  80178b:	c9                   	leave  
  80178c:	c3                   	ret    

0080178d <sys_getenvid>:

int32 sys_getenvid(void)
{
  80178d:	55                   	push   %ebp
  80178e:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  801790:	6a 00                	push   $0x0
  801792:	6a 00                	push   $0x0
  801794:	6a 00                	push   $0x0
  801796:	6a 00                	push   $0x0
  801798:	6a 00                	push   $0x0
  80179a:	6a 05                	push   $0x5
  80179c:	e8 1e fd ff ff       	call   8014bf <syscall>
  8017a1:	83 c4 18             	add    $0x18,%esp
}
  8017a4:	c9                   	leave  
  8017a5:	c3                   	ret    

008017a6 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8017a6:	55                   	push   %ebp
  8017a7:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8017a9:	6a 00                	push   $0x0
  8017ab:	6a 00                	push   $0x0
  8017ad:	6a 00                	push   $0x0
  8017af:	6a 00                	push   $0x0
  8017b1:	6a 00                	push   $0x0
  8017b3:	6a 06                	push   $0x6
  8017b5:	e8 05 fd ff ff       	call   8014bf <syscall>
  8017ba:	83 c4 18             	add    $0x18,%esp
}
  8017bd:	c9                   	leave  
  8017be:	c3                   	ret    

008017bf <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8017bf:	55                   	push   %ebp
  8017c0:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8017c2:	6a 00                	push   $0x0
  8017c4:	6a 00                	push   $0x0
  8017c6:	6a 00                	push   $0x0
  8017c8:	6a 00                	push   $0x0
  8017ca:	6a 00                	push   $0x0
  8017cc:	6a 07                	push   $0x7
  8017ce:	e8 ec fc ff ff       	call   8014bf <syscall>
  8017d3:	83 c4 18             	add    $0x18,%esp
}
  8017d6:	c9                   	leave  
  8017d7:	c3                   	ret    

008017d8 <sys_exit_env>:


void sys_exit_env(void)
{
  8017d8:	55                   	push   %ebp
  8017d9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8017db:	6a 00                	push   $0x0
  8017dd:	6a 00                	push   $0x0
  8017df:	6a 00                	push   $0x0
  8017e1:	6a 00                	push   $0x0
  8017e3:	6a 00                	push   $0x0
  8017e5:	6a 1c                	push   $0x1c
  8017e7:	e8 d3 fc ff ff       	call   8014bf <syscall>
  8017ec:	83 c4 18             	add    $0x18,%esp
}
  8017ef:	90                   	nop
  8017f0:	c9                   	leave  
  8017f1:	c3                   	ret    

008017f2 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8017f2:	55                   	push   %ebp
  8017f3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8017f5:	6a 00                	push   $0x0
  8017f7:	6a 00                	push   $0x0
  8017f9:	ff 75 10             	pushl  0x10(%ebp)
  8017fc:	ff 75 0c             	pushl  0xc(%ebp)
  8017ff:	ff 75 08             	pushl  0x8(%ebp)
  801802:	6a 13                	push   $0x13
  801804:	e8 b6 fc ff ff       	call   8014bf <syscall>
  801809:	83 c4 18             	add    $0x18,%esp
	return ;
  80180c:	90                   	nop
}
  80180d:	c9                   	leave  
  80180e:	c3                   	ret    

0080180f <sys_rcr2>:
uint32 sys_rcr2()
{
  80180f:	55                   	push   %ebp
  801810:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801812:	6a 00                	push   $0x0
  801814:	6a 00                	push   $0x0
  801816:	6a 00                	push   $0x0
  801818:	6a 00                	push   $0x0
  80181a:	6a 00                	push   $0x0
  80181c:	6a 1e                	push   $0x1e
  80181e:	e8 9c fc ff ff       	call   8014bf <syscall>
  801823:	83 c4 18             	add    $0x18,%esp
}
  801826:	c9                   	leave  
  801827:	c3                   	ret    

00801828 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801828:	55                   	push   %ebp
  801829:	89 e5                	mov    %esp,%ebp
  80182b:	83 ec 04             	sub    $0x4,%esp
  80182e:	8b 45 08             	mov    0x8(%ebp),%eax
  801831:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801834:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801838:	6a 00                	push   $0x0
  80183a:	6a 00                	push   $0x0
  80183c:	6a 00                	push   $0x0
  80183e:	6a 00                	push   $0x0
  801840:	50                   	push   %eax
  801841:	6a 1f                	push   $0x1f
  801843:	e8 77 fc ff ff       	call   8014bf <syscall>
  801848:	83 c4 18             	add    $0x18,%esp
	return ;
  80184b:	90                   	nop
}
  80184c:	c9                   	leave  
  80184d:	c3                   	ret    

0080184e <rsttst>:
void rsttst()
{
  80184e:	55                   	push   %ebp
  80184f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801851:	6a 00                	push   $0x0
  801853:	6a 00                	push   $0x0
  801855:	6a 00                	push   $0x0
  801857:	6a 00                	push   $0x0
  801859:	6a 00                	push   $0x0
  80185b:	6a 21                	push   $0x21
  80185d:	e8 5d fc ff ff       	call   8014bf <syscall>
  801862:	83 c4 18             	add    $0x18,%esp
	return ;
  801865:	90                   	nop
}
  801866:	c9                   	leave  
  801867:	c3                   	ret    

00801868 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801868:	55                   	push   %ebp
  801869:	89 e5                	mov    %esp,%ebp
  80186b:	83 ec 04             	sub    $0x4,%esp
  80186e:	8b 45 14             	mov    0x14(%ebp),%eax
  801871:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801874:	8b 55 18             	mov    0x18(%ebp),%edx
  801877:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80187b:	52                   	push   %edx
  80187c:	50                   	push   %eax
  80187d:	ff 75 10             	pushl  0x10(%ebp)
  801880:	ff 75 0c             	pushl  0xc(%ebp)
  801883:	ff 75 08             	pushl  0x8(%ebp)
  801886:	6a 20                	push   $0x20
  801888:	e8 32 fc ff ff       	call   8014bf <syscall>
  80188d:	83 c4 18             	add    $0x18,%esp
	return ;
  801890:	90                   	nop
}
  801891:	c9                   	leave  
  801892:	c3                   	ret    

00801893 <chktst>:
void chktst(uint32 n)
{
  801893:	55                   	push   %ebp
  801894:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801896:	6a 00                	push   $0x0
  801898:	6a 00                	push   $0x0
  80189a:	6a 00                	push   $0x0
  80189c:	6a 00                	push   $0x0
  80189e:	ff 75 08             	pushl  0x8(%ebp)
  8018a1:	6a 22                	push   $0x22
  8018a3:	e8 17 fc ff ff       	call   8014bf <syscall>
  8018a8:	83 c4 18             	add    $0x18,%esp
	return ;
  8018ab:	90                   	nop
}
  8018ac:	c9                   	leave  
  8018ad:	c3                   	ret    

008018ae <inctst>:

void inctst()
{
  8018ae:	55                   	push   %ebp
  8018af:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  8018b1:	6a 00                	push   $0x0
  8018b3:	6a 00                	push   $0x0
  8018b5:	6a 00                	push   $0x0
  8018b7:	6a 00                	push   $0x0
  8018b9:	6a 00                	push   $0x0
  8018bb:	6a 23                	push   $0x23
  8018bd:	e8 fd fb ff ff       	call   8014bf <syscall>
  8018c2:	83 c4 18             	add    $0x18,%esp
	return ;
  8018c5:	90                   	nop
}
  8018c6:	c9                   	leave  
  8018c7:	c3                   	ret    

008018c8 <gettst>:
uint32 gettst()
{
  8018c8:	55                   	push   %ebp
  8018c9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  8018cb:	6a 00                	push   $0x0
  8018cd:	6a 00                	push   $0x0
  8018cf:	6a 00                	push   $0x0
  8018d1:	6a 00                	push   $0x0
  8018d3:	6a 00                	push   $0x0
  8018d5:	6a 24                	push   $0x24
  8018d7:	e8 e3 fb ff ff       	call   8014bf <syscall>
  8018dc:	83 c4 18             	add    $0x18,%esp
}
  8018df:	c9                   	leave  
  8018e0:	c3                   	ret    

008018e1 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  8018e1:	55                   	push   %ebp
  8018e2:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  8018e4:	6a 00                	push   $0x0
  8018e6:	6a 00                	push   $0x0
  8018e8:	6a 00                	push   $0x0
  8018ea:	6a 00                	push   $0x0
  8018ec:	6a 00                	push   $0x0
  8018ee:	6a 25                	push   $0x25
  8018f0:	e8 ca fb ff ff       	call   8014bf <syscall>
  8018f5:	83 c4 18             	add    $0x18,%esp
  8018f8:	a3 b8 30 98 00       	mov    %eax,0x9830b8
	return uheapPlaceStrategy ;
  8018fd:	a1 b8 30 98 00       	mov    0x9830b8,%eax
}
  801902:	c9                   	leave  
  801903:	c3                   	ret    

00801904 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801904:	55                   	push   %ebp
  801905:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801907:	8b 45 08             	mov    0x8(%ebp),%eax
  80190a:	a3 b8 30 98 00       	mov    %eax,0x9830b8
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  80190f:	6a 00                	push   $0x0
  801911:	6a 00                	push   $0x0
  801913:	6a 00                	push   $0x0
  801915:	6a 00                	push   $0x0
  801917:	ff 75 08             	pushl  0x8(%ebp)
  80191a:	6a 26                	push   $0x26
  80191c:	e8 9e fb ff ff       	call   8014bf <syscall>
  801921:	83 c4 18             	add    $0x18,%esp
	return ;
  801924:	90                   	nop
}
  801925:	c9                   	leave  
  801926:	c3                   	ret    

00801927 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801927:	55                   	push   %ebp
  801928:	89 e5                	mov    %esp,%ebp
  80192a:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  80192b:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80192e:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801931:	8b 55 0c             	mov    0xc(%ebp),%edx
  801934:	8b 45 08             	mov    0x8(%ebp),%eax
  801937:	6a 00                	push   $0x0
  801939:	53                   	push   %ebx
  80193a:	51                   	push   %ecx
  80193b:	52                   	push   %edx
  80193c:	50                   	push   %eax
  80193d:	6a 27                	push   $0x27
  80193f:	e8 7b fb ff ff       	call   8014bf <syscall>
  801944:	83 c4 18             	add    $0x18,%esp
}
  801947:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80194a:	c9                   	leave  
  80194b:	c3                   	ret    

0080194c <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  80194c:	55                   	push   %ebp
  80194d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  80194f:	8b 55 0c             	mov    0xc(%ebp),%edx
  801952:	8b 45 08             	mov    0x8(%ebp),%eax
  801955:	6a 00                	push   $0x0
  801957:	6a 00                	push   $0x0
  801959:	6a 00                	push   $0x0
  80195b:	52                   	push   %edx
  80195c:	50                   	push   %eax
  80195d:	6a 28                	push   $0x28
  80195f:	e8 5b fb ff ff       	call   8014bf <syscall>
  801964:	83 c4 18             	add    $0x18,%esp
}
  801967:	c9                   	leave  
  801968:	c3                   	ret    

00801969 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801969:	55                   	push   %ebp
  80196a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  80196c:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80196f:	8b 55 0c             	mov    0xc(%ebp),%edx
  801972:	8b 45 08             	mov    0x8(%ebp),%eax
  801975:	6a 00                	push   $0x0
  801977:	51                   	push   %ecx
  801978:	ff 75 10             	pushl  0x10(%ebp)
  80197b:	52                   	push   %edx
  80197c:	50                   	push   %eax
  80197d:	6a 29                	push   $0x29
  80197f:	e8 3b fb ff ff       	call   8014bf <syscall>
  801984:	83 c4 18             	add    $0x18,%esp
}
  801987:	c9                   	leave  
  801988:	c3                   	ret    

00801989 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801989:	55                   	push   %ebp
  80198a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  80198c:	6a 00                	push   $0x0
  80198e:	6a 00                	push   $0x0
  801990:	ff 75 10             	pushl  0x10(%ebp)
  801993:	ff 75 0c             	pushl  0xc(%ebp)
  801996:	ff 75 08             	pushl  0x8(%ebp)
  801999:	6a 12                	push   $0x12
  80199b:	e8 1f fb ff ff       	call   8014bf <syscall>
  8019a0:	83 c4 18             	add    $0x18,%esp
	return ;
  8019a3:	90                   	nop
}
  8019a4:	c9                   	leave  
  8019a5:	c3                   	ret    

008019a6 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  8019a6:	55                   	push   %ebp
  8019a7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  8019a9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8019ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8019af:	6a 00                	push   $0x0
  8019b1:	6a 00                	push   $0x0
  8019b3:	6a 00                	push   $0x0
  8019b5:	52                   	push   %edx
  8019b6:	50                   	push   %eax
  8019b7:	6a 2a                	push   $0x2a
  8019b9:	e8 01 fb ff ff       	call   8014bf <syscall>
  8019be:	83 c4 18             	add    $0x18,%esp
	return;
  8019c1:	90                   	nop
}
  8019c2:	c9                   	leave  
  8019c3:	c3                   	ret    

008019c4 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  8019c4:	55                   	push   %ebp
  8019c5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  8019c7:	6a 00                	push   $0x0
  8019c9:	6a 00                	push   $0x0
  8019cb:	6a 00                	push   $0x0
  8019cd:	6a 00                	push   $0x0
  8019cf:	6a 00                	push   $0x0
  8019d1:	6a 2b                	push   $0x2b
  8019d3:	e8 e7 fa ff ff       	call   8014bf <syscall>
  8019d8:	83 c4 18             	add    $0x18,%esp
}
  8019db:	c9                   	leave  
  8019dc:	c3                   	ret    

008019dd <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  8019dd:	55                   	push   %ebp
  8019de:	89 e5                	mov    %esp,%ebp
  8019e0:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  8019e3:	83 ec 04             	sub    $0x4,%esp
  8019e6:	68 48 24 80 00       	push   $0x802448
  8019eb:	68 0a 01 00 00       	push   $0x10a
  8019f0:	68 58 24 80 00       	push   $0x802458
  8019f5:	e8 12 e9 ff ff       	call   80030c <_panic>

008019fa <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  8019fa:	55                   	push   %ebp
  8019fb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  8019fd:	6a 00                	push   $0x0
  8019ff:	6a 00                	push   $0x0
  801a01:	6a 00                	push   $0x0
  801a03:	ff 75 0c             	pushl  0xc(%ebp)
  801a06:	ff 75 08             	pushl  0x8(%ebp)
  801a09:	6a 33                	push   $0x33
  801a0b:	e8 af fa ff ff       	call   8014bf <syscall>
  801a10:	83 c4 18             	add    $0x18,%esp
	return;
  801a13:	90                   	nop
}
  801a14:	c9                   	leave  
  801a15:	c3                   	ret    

00801a16 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801a16:	55                   	push   %ebp
  801a17:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801a19:	6a 00                	push   $0x0
  801a1b:	6a 00                	push   $0x0
  801a1d:	6a 00                	push   $0x0
  801a1f:	ff 75 0c             	pushl  0xc(%ebp)
  801a22:	ff 75 08             	pushl  0x8(%ebp)
  801a25:	6a 34                	push   $0x34
  801a27:	e8 93 fa ff ff       	call   8014bf <syscall>
  801a2c:	83 c4 18             	add    $0x18,%esp
	return ;
  801a2f:	90                   	nop
}
  801a30:	c9                   	leave  
  801a31:	c3                   	ret    
  801a32:	66 90                	xchg   %ax,%ax

00801a34 <__udivdi3>:
  801a34:	55                   	push   %ebp
  801a35:	57                   	push   %edi
  801a36:	56                   	push   %esi
  801a37:	53                   	push   %ebx
  801a38:	83 ec 1c             	sub    $0x1c,%esp
  801a3b:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801a3f:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801a43:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801a47:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801a4b:	89 ca                	mov    %ecx,%edx
  801a4d:	89 f8                	mov    %edi,%eax
  801a4f:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801a53:	85 f6                	test   %esi,%esi
  801a55:	75 2d                	jne    801a84 <__udivdi3+0x50>
  801a57:	39 cf                	cmp    %ecx,%edi
  801a59:	77 65                	ja     801ac0 <__udivdi3+0x8c>
  801a5b:	89 fd                	mov    %edi,%ebp
  801a5d:	85 ff                	test   %edi,%edi
  801a5f:	75 0b                	jne    801a6c <__udivdi3+0x38>
  801a61:	b8 01 00 00 00       	mov    $0x1,%eax
  801a66:	31 d2                	xor    %edx,%edx
  801a68:	f7 f7                	div    %edi
  801a6a:	89 c5                	mov    %eax,%ebp
  801a6c:	31 d2                	xor    %edx,%edx
  801a6e:	89 c8                	mov    %ecx,%eax
  801a70:	f7 f5                	div    %ebp
  801a72:	89 c1                	mov    %eax,%ecx
  801a74:	89 d8                	mov    %ebx,%eax
  801a76:	f7 f5                	div    %ebp
  801a78:	89 cf                	mov    %ecx,%edi
  801a7a:	89 fa                	mov    %edi,%edx
  801a7c:	83 c4 1c             	add    $0x1c,%esp
  801a7f:	5b                   	pop    %ebx
  801a80:	5e                   	pop    %esi
  801a81:	5f                   	pop    %edi
  801a82:	5d                   	pop    %ebp
  801a83:	c3                   	ret    
  801a84:	39 ce                	cmp    %ecx,%esi
  801a86:	77 28                	ja     801ab0 <__udivdi3+0x7c>
  801a88:	0f bd fe             	bsr    %esi,%edi
  801a8b:	83 f7 1f             	xor    $0x1f,%edi
  801a8e:	75 40                	jne    801ad0 <__udivdi3+0x9c>
  801a90:	39 ce                	cmp    %ecx,%esi
  801a92:	72 0a                	jb     801a9e <__udivdi3+0x6a>
  801a94:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801a98:	0f 87 9e 00 00 00    	ja     801b3c <__udivdi3+0x108>
  801a9e:	b8 01 00 00 00       	mov    $0x1,%eax
  801aa3:	89 fa                	mov    %edi,%edx
  801aa5:	83 c4 1c             	add    $0x1c,%esp
  801aa8:	5b                   	pop    %ebx
  801aa9:	5e                   	pop    %esi
  801aaa:	5f                   	pop    %edi
  801aab:	5d                   	pop    %ebp
  801aac:	c3                   	ret    
  801aad:	8d 76 00             	lea    0x0(%esi),%esi
  801ab0:	31 ff                	xor    %edi,%edi
  801ab2:	31 c0                	xor    %eax,%eax
  801ab4:	89 fa                	mov    %edi,%edx
  801ab6:	83 c4 1c             	add    $0x1c,%esp
  801ab9:	5b                   	pop    %ebx
  801aba:	5e                   	pop    %esi
  801abb:	5f                   	pop    %edi
  801abc:	5d                   	pop    %ebp
  801abd:	c3                   	ret    
  801abe:	66 90                	xchg   %ax,%ax
  801ac0:	89 d8                	mov    %ebx,%eax
  801ac2:	f7 f7                	div    %edi
  801ac4:	31 ff                	xor    %edi,%edi
  801ac6:	89 fa                	mov    %edi,%edx
  801ac8:	83 c4 1c             	add    $0x1c,%esp
  801acb:	5b                   	pop    %ebx
  801acc:	5e                   	pop    %esi
  801acd:	5f                   	pop    %edi
  801ace:	5d                   	pop    %ebp
  801acf:	c3                   	ret    
  801ad0:	bd 20 00 00 00       	mov    $0x20,%ebp
  801ad5:	89 eb                	mov    %ebp,%ebx
  801ad7:	29 fb                	sub    %edi,%ebx
  801ad9:	89 f9                	mov    %edi,%ecx
  801adb:	d3 e6                	shl    %cl,%esi
  801add:	89 c5                	mov    %eax,%ebp
  801adf:	88 d9                	mov    %bl,%cl
  801ae1:	d3 ed                	shr    %cl,%ebp
  801ae3:	89 e9                	mov    %ebp,%ecx
  801ae5:	09 f1                	or     %esi,%ecx
  801ae7:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801aeb:	89 f9                	mov    %edi,%ecx
  801aed:	d3 e0                	shl    %cl,%eax
  801aef:	89 c5                	mov    %eax,%ebp
  801af1:	89 d6                	mov    %edx,%esi
  801af3:	88 d9                	mov    %bl,%cl
  801af5:	d3 ee                	shr    %cl,%esi
  801af7:	89 f9                	mov    %edi,%ecx
  801af9:	d3 e2                	shl    %cl,%edx
  801afb:	8b 44 24 08          	mov    0x8(%esp),%eax
  801aff:	88 d9                	mov    %bl,%cl
  801b01:	d3 e8                	shr    %cl,%eax
  801b03:	09 c2                	or     %eax,%edx
  801b05:	89 d0                	mov    %edx,%eax
  801b07:	89 f2                	mov    %esi,%edx
  801b09:	f7 74 24 0c          	divl   0xc(%esp)
  801b0d:	89 d6                	mov    %edx,%esi
  801b0f:	89 c3                	mov    %eax,%ebx
  801b11:	f7 e5                	mul    %ebp
  801b13:	39 d6                	cmp    %edx,%esi
  801b15:	72 19                	jb     801b30 <__udivdi3+0xfc>
  801b17:	74 0b                	je     801b24 <__udivdi3+0xf0>
  801b19:	89 d8                	mov    %ebx,%eax
  801b1b:	31 ff                	xor    %edi,%edi
  801b1d:	e9 58 ff ff ff       	jmp    801a7a <__udivdi3+0x46>
  801b22:	66 90                	xchg   %ax,%ax
  801b24:	8b 54 24 08          	mov    0x8(%esp),%edx
  801b28:	89 f9                	mov    %edi,%ecx
  801b2a:	d3 e2                	shl    %cl,%edx
  801b2c:	39 c2                	cmp    %eax,%edx
  801b2e:	73 e9                	jae    801b19 <__udivdi3+0xe5>
  801b30:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801b33:	31 ff                	xor    %edi,%edi
  801b35:	e9 40 ff ff ff       	jmp    801a7a <__udivdi3+0x46>
  801b3a:	66 90                	xchg   %ax,%ax
  801b3c:	31 c0                	xor    %eax,%eax
  801b3e:	e9 37 ff ff ff       	jmp    801a7a <__udivdi3+0x46>
  801b43:	90                   	nop

00801b44 <__umoddi3>:
  801b44:	55                   	push   %ebp
  801b45:	57                   	push   %edi
  801b46:	56                   	push   %esi
  801b47:	53                   	push   %ebx
  801b48:	83 ec 1c             	sub    $0x1c,%esp
  801b4b:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801b4f:	8b 74 24 34          	mov    0x34(%esp),%esi
  801b53:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801b57:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801b5b:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801b5f:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801b63:	89 f3                	mov    %esi,%ebx
  801b65:	89 fa                	mov    %edi,%edx
  801b67:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801b6b:	89 34 24             	mov    %esi,(%esp)
  801b6e:	85 c0                	test   %eax,%eax
  801b70:	75 1a                	jne    801b8c <__umoddi3+0x48>
  801b72:	39 f7                	cmp    %esi,%edi
  801b74:	0f 86 a2 00 00 00    	jbe    801c1c <__umoddi3+0xd8>
  801b7a:	89 c8                	mov    %ecx,%eax
  801b7c:	89 f2                	mov    %esi,%edx
  801b7e:	f7 f7                	div    %edi
  801b80:	89 d0                	mov    %edx,%eax
  801b82:	31 d2                	xor    %edx,%edx
  801b84:	83 c4 1c             	add    $0x1c,%esp
  801b87:	5b                   	pop    %ebx
  801b88:	5e                   	pop    %esi
  801b89:	5f                   	pop    %edi
  801b8a:	5d                   	pop    %ebp
  801b8b:	c3                   	ret    
  801b8c:	39 f0                	cmp    %esi,%eax
  801b8e:	0f 87 ac 00 00 00    	ja     801c40 <__umoddi3+0xfc>
  801b94:	0f bd e8             	bsr    %eax,%ebp
  801b97:	83 f5 1f             	xor    $0x1f,%ebp
  801b9a:	0f 84 ac 00 00 00    	je     801c4c <__umoddi3+0x108>
  801ba0:	bf 20 00 00 00       	mov    $0x20,%edi
  801ba5:	29 ef                	sub    %ebp,%edi
  801ba7:	89 fe                	mov    %edi,%esi
  801ba9:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801bad:	89 e9                	mov    %ebp,%ecx
  801baf:	d3 e0                	shl    %cl,%eax
  801bb1:	89 d7                	mov    %edx,%edi
  801bb3:	89 f1                	mov    %esi,%ecx
  801bb5:	d3 ef                	shr    %cl,%edi
  801bb7:	09 c7                	or     %eax,%edi
  801bb9:	89 e9                	mov    %ebp,%ecx
  801bbb:	d3 e2                	shl    %cl,%edx
  801bbd:	89 14 24             	mov    %edx,(%esp)
  801bc0:	89 d8                	mov    %ebx,%eax
  801bc2:	d3 e0                	shl    %cl,%eax
  801bc4:	89 c2                	mov    %eax,%edx
  801bc6:	8b 44 24 08          	mov    0x8(%esp),%eax
  801bca:	d3 e0                	shl    %cl,%eax
  801bcc:	89 44 24 04          	mov    %eax,0x4(%esp)
  801bd0:	8b 44 24 08          	mov    0x8(%esp),%eax
  801bd4:	89 f1                	mov    %esi,%ecx
  801bd6:	d3 e8                	shr    %cl,%eax
  801bd8:	09 d0                	or     %edx,%eax
  801bda:	d3 eb                	shr    %cl,%ebx
  801bdc:	89 da                	mov    %ebx,%edx
  801bde:	f7 f7                	div    %edi
  801be0:	89 d3                	mov    %edx,%ebx
  801be2:	f7 24 24             	mull   (%esp)
  801be5:	89 c6                	mov    %eax,%esi
  801be7:	89 d1                	mov    %edx,%ecx
  801be9:	39 d3                	cmp    %edx,%ebx
  801beb:	0f 82 87 00 00 00    	jb     801c78 <__umoddi3+0x134>
  801bf1:	0f 84 91 00 00 00    	je     801c88 <__umoddi3+0x144>
  801bf7:	8b 54 24 04          	mov    0x4(%esp),%edx
  801bfb:	29 f2                	sub    %esi,%edx
  801bfd:	19 cb                	sbb    %ecx,%ebx
  801bff:	89 d8                	mov    %ebx,%eax
  801c01:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801c05:	d3 e0                	shl    %cl,%eax
  801c07:	89 e9                	mov    %ebp,%ecx
  801c09:	d3 ea                	shr    %cl,%edx
  801c0b:	09 d0                	or     %edx,%eax
  801c0d:	89 e9                	mov    %ebp,%ecx
  801c0f:	d3 eb                	shr    %cl,%ebx
  801c11:	89 da                	mov    %ebx,%edx
  801c13:	83 c4 1c             	add    $0x1c,%esp
  801c16:	5b                   	pop    %ebx
  801c17:	5e                   	pop    %esi
  801c18:	5f                   	pop    %edi
  801c19:	5d                   	pop    %ebp
  801c1a:	c3                   	ret    
  801c1b:	90                   	nop
  801c1c:	89 fd                	mov    %edi,%ebp
  801c1e:	85 ff                	test   %edi,%edi
  801c20:	75 0b                	jne    801c2d <__umoddi3+0xe9>
  801c22:	b8 01 00 00 00       	mov    $0x1,%eax
  801c27:	31 d2                	xor    %edx,%edx
  801c29:	f7 f7                	div    %edi
  801c2b:	89 c5                	mov    %eax,%ebp
  801c2d:	89 f0                	mov    %esi,%eax
  801c2f:	31 d2                	xor    %edx,%edx
  801c31:	f7 f5                	div    %ebp
  801c33:	89 c8                	mov    %ecx,%eax
  801c35:	f7 f5                	div    %ebp
  801c37:	89 d0                	mov    %edx,%eax
  801c39:	e9 44 ff ff ff       	jmp    801b82 <__umoddi3+0x3e>
  801c3e:	66 90                	xchg   %ax,%ax
  801c40:	89 c8                	mov    %ecx,%eax
  801c42:	89 f2                	mov    %esi,%edx
  801c44:	83 c4 1c             	add    $0x1c,%esp
  801c47:	5b                   	pop    %ebx
  801c48:	5e                   	pop    %esi
  801c49:	5f                   	pop    %edi
  801c4a:	5d                   	pop    %ebp
  801c4b:	c3                   	ret    
  801c4c:	3b 04 24             	cmp    (%esp),%eax
  801c4f:	72 06                	jb     801c57 <__umoddi3+0x113>
  801c51:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801c55:	77 0f                	ja     801c66 <__umoddi3+0x122>
  801c57:	89 f2                	mov    %esi,%edx
  801c59:	29 f9                	sub    %edi,%ecx
  801c5b:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801c5f:	89 14 24             	mov    %edx,(%esp)
  801c62:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801c66:	8b 44 24 04          	mov    0x4(%esp),%eax
  801c6a:	8b 14 24             	mov    (%esp),%edx
  801c6d:	83 c4 1c             	add    $0x1c,%esp
  801c70:	5b                   	pop    %ebx
  801c71:	5e                   	pop    %esi
  801c72:	5f                   	pop    %edi
  801c73:	5d                   	pop    %ebp
  801c74:	c3                   	ret    
  801c75:	8d 76 00             	lea    0x0(%esi),%esi
  801c78:	2b 04 24             	sub    (%esp),%eax
  801c7b:	19 fa                	sbb    %edi,%edx
  801c7d:	89 d1                	mov    %edx,%ecx
  801c7f:	89 c6                	mov    %eax,%esi
  801c81:	e9 71 ff ff ff       	jmp    801bf7 <__umoddi3+0xb3>
  801c86:	66 90                	xchg   %ax,%ax
  801c88:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801c8c:	72 ea                	jb     801c78 <__umoddi3+0x134>
  801c8e:	89 d9                	mov    %ebx,%ecx
  801c90:	e9 62 ff ff ff       	jmp    801bf7 <__umoddi3+0xb3>
