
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
  800069:	e8 5c 18 00 00       	call   8018ca <inctst>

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
  800092:	e8 33 18 00 00       	call   8018ca <inctst>
	panic("tst invalid access failed: Attempt to access page that's not exist in page file, neither stack or heap.\nThe env must be killed and shouldn't return here.");
  800097:	83 ec 04             	sub    $0x4,%esp
  80009a:	68 c0 1c 80 00       	push   $0x801cc0
  80009f:	6a 25                	push   $0x25
  8000a1:	68 5c 1d 80 00       	push   $0x801d5c
  8000a6:	e8 7d 02 00 00       	call   800328 <_panic>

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
  8000b7:	e8 06 17 00 00       	call   8017c2 <sys_getenvindex>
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
  80011c:	0f 84 d4 01 00 00    	je     8002f6 <libmain+0x24b>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800122:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800128:	bb fb 1e 80 00       	mov    $0x801efb,%ebx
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
  800160:	e8 5d 18 00 00       	call   8019c2 <sys_utilities>
  800165:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800168:	e8 dd 13 00 00       	call   80154a <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80016d:	83 ec 0c             	sub    $0xc,%esp
  800170:	68 98 1d 80 00       	push   $0x801d98
  800175:	e8 7c 04 00 00       	call   8005f6 <cprintf>
  80017a:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80017d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800180:	85 c0                	test   %eax,%eax
  800182:	74 58                	je     8001dc <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800184:	e8 57 18 00 00       	call   8019e0 <sys_get_optimal_num_faults>
  800189:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80018c:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800192:	bb 5f 1f 80 00       	mov    $0x801f5f,%ebx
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
  8001bf:	e8 fe 17 00 00       	call   8019c2 <sys_utilities>
  8001c4:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8001c7:	83 ec 08             	sub    $0x8,%esp
  8001ca:	ff 75 dc             	pushl  -0x24(%ebp)
  8001cd:	68 c0 1d 80 00       	push   $0x801dc0
  8001d2:	e8 1f 04 00 00       	call   8005f6 <cprintf>
  8001d7:	83 c4 10             	add    $0x10,%esp
  8001da:	eb 59                	jmp    800235 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8001dc:	a1 20 30 80 00       	mov    0x803020,%eax
  8001e1:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  8001e7:	a1 20 30 80 00       	mov    0x803020,%eax
  8001ec:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8001f2:	83 ec 04             	sub    $0x4,%esp
  8001f5:	52                   	push   %edx
  8001f6:	50                   	push   %eax
  8001f7:	68 e4 1d 80 00       	push   $0x801de4
  8001fc:	e8 f5 03 00 00       	call   8005f6 <cprintf>
  800201:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800204:	a1 20 30 80 00       	mov    0x803020,%eax
  800209:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  80020f:	a1 20 30 80 00       	mov    0x803020,%eax
  800214:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  80021a:	a1 20 30 80 00       	mov    0x803020,%eax
  80021f:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  800225:	51                   	push   %ecx
  800226:	52                   	push   %edx
  800227:	50                   	push   %eax
  800228:	68 10 1e 80 00       	push   $0x801e10
  80022d:	e8 c4 03 00 00       	call   8005f6 <cprintf>
  800232:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800235:	a1 20 30 80 00       	mov    0x803020,%eax
  80023a:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  800240:	83 ec 08             	sub    $0x8,%esp
  800243:	50                   	push   %eax
  800244:	68 6d 1e 80 00       	push   $0x801e6d
  800249:	e8 a8 03 00 00       	call   8005f6 <cprintf>
  80024e:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800251:	83 ec 0c             	sub    $0xc,%esp
  800254:	68 86 1e 80 00       	push   $0x801e86
  800259:	e8 98 03 00 00       	call   8005f6 <cprintf>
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
  800283:	68 a2 1e 80 00       	push   $0x801ea2
  800288:	e8 69 03 00 00       	call   8005f6 <cprintf>
  80028d:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800290:	ff 45 e4             	incl   -0x1c(%ebp)
  800293:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800297:	7e d1                	jle    80026a <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800299:	83 ec 0c             	sub    $0xc,%esp
  80029c:	68 b1 1e 80 00       	push   $0x801eb1
  8002a1:	e8 50 03 00 00       	call   8005f6 <cprintf>
  8002a6:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  8002a9:	a1 20 30 80 00       	mov    0x803020,%eax
  8002ae:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  8002b4:	83 ec 08             	sub    $0x8,%esp
  8002b7:	50                   	push   %eax
  8002b8:	68 b8 1e 80 00       	push   $0x801eb8
  8002bd:	e8 34 03 00 00       	call   8005f6 <cprintf>
  8002c2:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  8002c5:	a1 20 30 80 00       	mov    0x803020,%eax
  8002ca:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  8002d0:	83 ec 08             	sub    $0x8,%esp
  8002d3:	50                   	push   %eax
  8002d4:	68 d8 1e 80 00       	push   $0x801ed8
  8002d9:	e8 18 03 00 00       	call   8005f6 <cprintf>
  8002de:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8002e1:	83 ec 0c             	sub    $0xc,%esp
  8002e4:	68 98 1d 80 00       	push   $0x801d98
  8002e9:	e8 08 03 00 00       	call   8005f6 <cprintf>
  8002ee:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8002f1:	e8 6e 12 00 00       	call   801564 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8002f6:	e8 1f 00 00 00       	call   80031a <exit>
}
  8002fb:	90                   	nop
  8002fc:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8002ff:	5b                   	pop    %ebx
  800300:	5e                   	pop    %esi
  800301:	5f                   	pop    %edi
  800302:	5d                   	pop    %ebp
  800303:	c3                   	ret    

00800304 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800304:	55                   	push   %ebp
  800305:	89 e5                	mov    %esp,%ebp
  800307:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  80030a:	83 ec 0c             	sub    $0xc,%esp
  80030d:	6a 00                	push   $0x0
  80030f:	e8 7a 14 00 00       	call   80178e <sys_destroy_env>
  800314:	83 c4 10             	add    $0x10,%esp
}
  800317:	90                   	nop
  800318:	c9                   	leave  
  800319:	c3                   	ret    

0080031a <exit>:

void
exit(void)
{
  80031a:	55                   	push   %ebp
  80031b:	89 e5                	mov    %esp,%ebp
  80031d:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800320:	e8 cf 14 00 00       	call   8017f4 <sys_exit_env>
}
  800325:	90                   	nop
  800326:	c9                   	leave  
  800327:	c3                   	ret    

00800328 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  800328:	55                   	push   %ebp
  800329:	89 e5                	mov    %esp,%ebp
  80032b:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  80032e:	8d 45 10             	lea    0x10(%ebp),%eax
  800331:	83 c0 04             	add    $0x4,%eax
  800334:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  800337:	a1 28 31 80 00       	mov    0x803128,%eax
  80033c:	85 c0                	test   %eax,%eax
  80033e:	74 16                	je     800356 <_panic+0x2e>
		cprintf("%s: ", argv0);
  800340:	a1 28 31 80 00       	mov    0x803128,%eax
  800345:	83 ec 08             	sub    $0x8,%esp
  800348:	50                   	push   %eax
  800349:	68 c4 1f 80 00       	push   $0x801fc4
  80034e:	e8 a3 02 00 00       	call   8005f6 <cprintf>
  800353:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800356:	a1 04 30 80 00       	mov    0x803004,%eax
  80035b:	83 ec 0c             	sub    $0xc,%esp
  80035e:	ff 75 0c             	pushl  0xc(%ebp)
  800361:	ff 75 08             	pushl  0x8(%ebp)
  800364:	50                   	push   %eax
  800365:	68 cc 1f 80 00       	push   $0x801fcc
  80036a:	6a 74                	push   $0x74
  80036c:	e8 b2 02 00 00       	call   800623 <cprintf_colored>
  800371:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  800374:	8b 45 10             	mov    0x10(%ebp),%eax
  800377:	83 ec 08             	sub    $0x8,%esp
  80037a:	ff 75 f4             	pushl  -0xc(%ebp)
  80037d:	50                   	push   %eax
  80037e:	e8 04 02 00 00       	call   800587 <vcprintf>
  800383:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  800386:	83 ec 08             	sub    $0x8,%esp
  800389:	6a 00                	push   $0x0
  80038b:	68 f4 1f 80 00       	push   $0x801ff4
  800390:	e8 f2 01 00 00       	call   800587 <vcprintf>
  800395:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  800398:	e8 7d ff ff ff       	call   80031a <exit>

	// should not return here
	while (1) ;
  80039d:	eb fe                	jmp    80039d <_panic+0x75>

0080039f <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  80039f:	55                   	push   %ebp
  8003a0:	89 e5                	mov    %esp,%ebp
  8003a2:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  8003a5:	a1 20 30 80 00       	mov    0x803020,%eax
  8003aa:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8003b0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003b3:	39 c2                	cmp    %eax,%edx
  8003b5:	74 14                	je     8003cb <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  8003b7:	83 ec 04             	sub    $0x4,%esp
  8003ba:	68 f8 1f 80 00       	push   $0x801ff8
  8003bf:	6a 26                	push   $0x26
  8003c1:	68 44 20 80 00       	push   $0x802044
  8003c6:	e8 5d ff ff ff       	call   800328 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  8003cb:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  8003d2:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8003d9:	e9 c5 00 00 00       	jmp    8004a3 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  8003de:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8003e1:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8003e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8003eb:	01 d0                	add    %edx,%eax
  8003ed:	8b 00                	mov    (%eax),%eax
  8003ef:	85 c0                	test   %eax,%eax
  8003f1:	75 08                	jne    8003fb <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  8003f3:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  8003f6:	e9 a5 00 00 00       	jmp    8004a0 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  8003fb:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800402:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800409:	eb 69                	jmp    800474 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  80040b:	a1 20 30 80 00       	mov    0x803020,%eax
  800410:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800416:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800419:	89 d0                	mov    %edx,%eax
  80041b:	01 c0                	add    %eax,%eax
  80041d:	01 d0                	add    %edx,%eax
  80041f:	c1 e0 03             	shl    $0x3,%eax
  800422:	01 c8                	add    %ecx,%eax
  800424:	8a 40 04             	mov    0x4(%eax),%al
  800427:	84 c0                	test   %al,%al
  800429:	75 46                	jne    800471 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80042b:	a1 20 30 80 00       	mov    0x803020,%eax
  800430:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800436:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800439:	89 d0                	mov    %edx,%eax
  80043b:	01 c0                	add    %eax,%eax
  80043d:	01 d0                	add    %edx,%eax
  80043f:	c1 e0 03             	shl    $0x3,%eax
  800442:	01 c8                	add    %ecx,%eax
  800444:	8b 00                	mov    (%eax),%eax
  800446:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800449:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80044c:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800451:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800453:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800456:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80045d:	8b 45 08             	mov    0x8(%ebp),%eax
  800460:	01 c8                	add    %ecx,%eax
  800462:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800464:	39 c2                	cmp    %eax,%edx
  800466:	75 09                	jne    800471 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800468:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  80046f:	eb 15                	jmp    800486 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800471:	ff 45 e8             	incl   -0x18(%ebp)
  800474:	a1 20 30 80 00       	mov    0x803020,%eax
  800479:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  80047f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800482:	39 c2                	cmp    %eax,%edx
  800484:	77 85                	ja     80040b <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800486:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80048a:	75 14                	jne    8004a0 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  80048c:	83 ec 04             	sub    $0x4,%esp
  80048f:	68 50 20 80 00       	push   $0x802050
  800494:	6a 3a                	push   $0x3a
  800496:	68 44 20 80 00       	push   $0x802044
  80049b:	e8 88 fe ff ff       	call   800328 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  8004a0:	ff 45 f0             	incl   -0x10(%ebp)
  8004a3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8004a6:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8004a9:	0f 8c 2f ff ff ff    	jl     8003de <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  8004af:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8004b6:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8004bd:	eb 26                	jmp    8004e5 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8004bf:	a1 20 30 80 00       	mov    0x803020,%eax
  8004c4:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8004ca:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8004cd:	89 d0                	mov    %edx,%eax
  8004cf:	01 c0                	add    %eax,%eax
  8004d1:	01 d0                	add    %edx,%eax
  8004d3:	c1 e0 03             	shl    $0x3,%eax
  8004d6:	01 c8                	add    %ecx,%eax
  8004d8:	8a 40 04             	mov    0x4(%eax),%al
  8004db:	3c 01                	cmp    $0x1,%al
  8004dd:	75 03                	jne    8004e2 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  8004df:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8004e2:	ff 45 e0             	incl   -0x20(%ebp)
  8004e5:	a1 20 30 80 00       	mov    0x803020,%eax
  8004ea:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8004f0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8004f3:	39 c2                	cmp    %eax,%edx
  8004f5:	77 c8                	ja     8004bf <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  8004f7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8004fa:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8004fd:	74 14                	je     800513 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  8004ff:	83 ec 04             	sub    $0x4,%esp
  800502:	68 a4 20 80 00       	push   $0x8020a4
  800507:	6a 44                	push   $0x44
  800509:	68 44 20 80 00       	push   $0x802044
  80050e:	e8 15 fe ff ff       	call   800328 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800513:	90                   	nop
  800514:	c9                   	leave  
  800515:	c3                   	ret    

00800516 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800516:	55                   	push   %ebp
  800517:	89 e5                	mov    %esp,%ebp
  800519:	53                   	push   %ebx
  80051a:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  80051d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800520:	8b 00                	mov    (%eax),%eax
  800522:	8d 48 01             	lea    0x1(%eax),%ecx
  800525:	8b 55 0c             	mov    0xc(%ebp),%edx
  800528:	89 0a                	mov    %ecx,(%edx)
  80052a:	8b 55 08             	mov    0x8(%ebp),%edx
  80052d:	88 d1                	mov    %dl,%cl
  80052f:	8b 55 0c             	mov    0xc(%ebp),%edx
  800532:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800536:	8b 45 0c             	mov    0xc(%ebp),%eax
  800539:	8b 00                	mov    (%eax),%eax
  80053b:	3d ff 00 00 00       	cmp    $0xff,%eax
  800540:	75 30                	jne    800572 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800542:	8b 15 2c 31 80 00    	mov    0x80312c,%edx
  800548:	a0 40 30 80 00       	mov    0x803040,%al
  80054d:	0f b6 c0             	movzbl %al,%eax
  800550:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800553:	8b 09                	mov    (%ecx),%ecx
  800555:	89 cb                	mov    %ecx,%ebx
  800557:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80055a:	83 c1 08             	add    $0x8,%ecx
  80055d:	52                   	push   %edx
  80055e:	50                   	push   %eax
  80055f:	53                   	push   %ebx
  800560:	51                   	push   %ecx
  800561:	e8 a0 0f 00 00       	call   801506 <sys_cputs>
  800566:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800569:	8b 45 0c             	mov    0xc(%ebp),%eax
  80056c:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800572:	8b 45 0c             	mov    0xc(%ebp),%eax
  800575:	8b 40 04             	mov    0x4(%eax),%eax
  800578:	8d 50 01             	lea    0x1(%eax),%edx
  80057b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80057e:	89 50 04             	mov    %edx,0x4(%eax)
}
  800581:	90                   	nop
  800582:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800585:	c9                   	leave  
  800586:	c3                   	ret    

00800587 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800587:	55                   	push   %ebp
  800588:	89 e5                	mov    %esp,%ebp
  80058a:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800590:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800597:	00 00 00 
	b.cnt = 0;
  80059a:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  8005a1:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  8005a4:	ff 75 0c             	pushl  0xc(%ebp)
  8005a7:	ff 75 08             	pushl  0x8(%ebp)
  8005aa:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8005b0:	50                   	push   %eax
  8005b1:	68 16 05 80 00       	push   $0x800516
  8005b6:	e8 5a 02 00 00       	call   800815 <vprintfmt>
  8005bb:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  8005be:	8b 15 2c 31 80 00    	mov    0x80312c,%edx
  8005c4:	a0 40 30 80 00       	mov    0x803040,%al
  8005c9:	0f b6 c0             	movzbl %al,%eax
  8005cc:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  8005d2:	52                   	push   %edx
  8005d3:	50                   	push   %eax
  8005d4:	51                   	push   %ecx
  8005d5:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8005db:	83 c0 08             	add    $0x8,%eax
  8005de:	50                   	push   %eax
  8005df:	e8 22 0f 00 00       	call   801506 <sys_cputs>
  8005e4:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8005e7:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  8005ee:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  8005f4:	c9                   	leave  
  8005f5:	c3                   	ret    

008005f6 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  8005f6:	55                   	push   %ebp
  8005f7:	89 e5                	mov    %esp,%ebp
  8005f9:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8005fc:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  800603:	8d 45 0c             	lea    0xc(%ebp),%eax
  800606:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800609:	8b 45 08             	mov    0x8(%ebp),%eax
  80060c:	83 ec 08             	sub    $0x8,%esp
  80060f:	ff 75 f4             	pushl  -0xc(%ebp)
  800612:	50                   	push   %eax
  800613:	e8 6f ff ff ff       	call   800587 <vcprintf>
  800618:	83 c4 10             	add    $0x10,%esp
  80061b:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  80061e:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800621:	c9                   	leave  
  800622:	c3                   	ret    

00800623 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800623:	55                   	push   %ebp
  800624:	89 e5                	mov    %esp,%ebp
  800626:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800629:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800630:	8b 45 08             	mov    0x8(%ebp),%eax
  800633:	c1 e0 08             	shl    $0x8,%eax
  800636:	a3 2c 31 80 00       	mov    %eax,0x80312c
	va_start(ap, fmt);
  80063b:	8d 45 0c             	lea    0xc(%ebp),%eax
  80063e:	83 c0 04             	add    $0x4,%eax
  800641:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800644:	8b 45 0c             	mov    0xc(%ebp),%eax
  800647:	83 ec 08             	sub    $0x8,%esp
  80064a:	ff 75 f4             	pushl  -0xc(%ebp)
  80064d:	50                   	push   %eax
  80064e:	e8 34 ff ff ff       	call   800587 <vcprintf>
  800653:	83 c4 10             	add    $0x10,%esp
  800656:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800659:	c7 05 2c 31 80 00 00 	movl   $0x700,0x80312c
  800660:	07 00 00 

	return cnt;
  800663:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800666:	c9                   	leave  
  800667:	c3                   	ret    

00800668 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800668:	55                   	push   %ebp
  800669:	89 e5                	mov    %esp,%ebp
  80066b:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  80066e:	e8 d7 0e 00 00       	call   80154a <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800673:	8d 45 0c             	lea    0xc(%ebp),%eax
  800676:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800679:	8b 45 08             	mov    0x8(%ebp),%eax
  80067c:	83 ec 08             	sub    $0x8,%esp
  80067f:	ff 75 f4             	pushl  -0xc(%ebp)
  800682:	50                   	push   %eax
  800683:	e8 ff fe ff ff       	call   800587 <vcprintf>
  800688:	83 c4 10             	add    $0x10,%esp
  80068b:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  80068e:	e8 d1 0e 00 00       	call   801564 <sys_unlock_cons>
	return cnt;
  800693:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800696:	c9                   	leave  
  800697:	c3                   	ret    

00800698 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800698:	55                   	push   %ebp
  800699:	89 e5                	mov    %esp,%ebp
  80069b:	53                   	push   %ebx
  80069c:	83 ec 14             	sub    $0x14,%esp
  80069f:	8b 45 10             	mov    0x10(%ebp),%eax
  8006a2:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8006a5:	8b 45 14             	mov    0x14(%ebp),%eax
  8006a8:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  8006ab:	8b 45 18             	mov    0x18(%ebp),%eax
  8006ae:	ba 00 00 00 00       	mov    $0x0,%edx
  8006b3:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8006b6:	77 55                	ja     80070d <printnum+0x75>
  8006b8:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8006bb:	72 05                	jb     8006c2 <printnum+0x2a>
  8006bd:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8006c0:	77 4b                	ja     80070d <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  8006c2:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8006c5:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8006c8:	8b 45 18             	mov    0x18(%ebp),%eax
  8006cb:	ba 00 00 00 00       	mov    $0x0,%edx
  8006d0:	52                   	push   %edx
  8006d1:	50                   	push   %eax
  8006d2:	ff 75 f4             	pushl  -0xc(%ebp)
  8006d5:	ff 75 f0             	pushl  -0x10(%ebp)
  8006d8:	e8 73 13 00 00       	call   801a50 <__udivdi3>
  8006dd:	83 c4 10             	add    $0x10,%esp
  8006e0:	83 ec 04             	sub    $0x4,%esp
  8006e3:	ff 75 20             	pushl  0x20(%ebp)
  8006e6:	53                   	push   %ebx
  8006e7:	ff 75 18             	pushl  0x18(%ebp)
  8006ea:	52                   	push   %edx
  8006eb:	50                   	push   %eax
  8006ec:	ff 75 0c             	pushl  0xc(%ebp)
  8006ef:	ff 75 08             	pushl  0x8(%ebp)
  8006f2:	e8 a1 ff ff ff       	call   800698 <printnum>
  8006f7:	83 c4 20             	add    $0x20,%esp
  8006fa:	eb 1a                	jmp    800716 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8006fc:	83 ec 08             	sub    $0x8,%esp
  8006ff:	ff 75 0c             	pushl  0xc(%ebp)
  800702:	ff 75 20             	pushl  0x20(%ebp)
  800705:	8b 45 08             	mov    0x8(%ebp),%eax
  800708:	ff d0                	call   *%eax
  80070a:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  80070d:	ff 4d 1c             	decl   0x1c(%ebp)
  800710:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800714:	7f e6                	jg     8006fc <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800716:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800719:	bb 00 00 00 00       	mov    $0x0,%ebx
  80071e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800721:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800724:	53                   	push   %ebx
  800725:	51                   	push   %ecx
  800726:	52                   	push   %edx
  800727:	50                   	push   %eax
  800728:	e8 33 14 00 00       	call   801b60 <__umoddi3>
  80072d:	83 c4 10             	add    $0x10,%esp
  800730:	05 14 23 80 00       	add    $0x802314,%eax
  800735:	8a 00                	mov    (%eax),%al
  800737:	0f be c0             	movsbl %al,%eax
  80073a:	83 ec 08             	sub    $0x8,%esp
  80073d:	ff 75 0c             	pushl  0xc(%ebp)
  800740:	50                   	push   %eax
  800741:	8b 45 08             	mov    0x8(%ebp),%eax
  800744:	ff d0                	call   *%eax
  800746:	83 c4 10             	add    $0x10,%esp
}
  800749:	90                   	nop
  80074a:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80074d:	c9                   	leave  
  80074e:	c3                   	ret    

0080074f <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  80074f:	55                   	push   %ebp
  800750:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800752:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800756:	7e 1c                	jle    800774 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800758:	8b 45 08             	mov    0x8(%ebp),%eax
  80075b:	8b 00                	mov    (%eax),%eax
  80075d:	8d 50 08             	lea    0x8(%eax),%edx
  800760:	8b 45 08             	mov    0x8(%ebp),%eax
  800763:	89 10                	mov    %edx,(%eax)
  800765:	8b 45 08             	mov    0x8(%ebp),%eax
  800768:	8b 00                	mov    (%eax),%eax
  80076a:	83 e8 08             	sub    $0x8,%eax
  80076d:	8b 50 04             	mov    0x4(%eax),%edx
  800770:	8b 00                	mov    (%eax),%eax
  800772:	eb 40                	jmp    8007b4 <getuint+0x65>
	else if (lflag)
  800774:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800778:	74 1e                	je     800798 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  80077a:	8b 45 08             	mov    0x8(%ebp),%eax
  80077d:	8b 00                	mov    (%eax),%eax
  80077f:	8d 50 04             	lea    0x4(%eax),%edx
  800782:	8b 45 08             	mov    0x8(%ebp),%eax
  800785:	89 10                	mov    %edx,(%eax)
  800787:	8b 45 08             	mov    0x8(%ebp),%eax
  80078a:	8b 00                	mov    (%eax),%eax
  80078c:	83 e8 04             	sub    $0x4,%eax
  80078f:	8b 00                	mov    (%eax),%eax
  800791:	ba 00 00 00 00       	mov    $0x0,%edx
  800796:	eb 1c                	jmp    8007b4 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800798:	8b 45 08             	mov    0x8(%ebp),%eax
  80079b:	8b 00                	mov    (%eax),%eax
  80079d:	8d 50 04             	lea    0x4(%eax),%edx
  8007a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8007a3:	89 10                	mov    %edx,(%eax)
  8007a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8007a8:	8b 00                	mov    (%eax),%eax
  8007aa:	83 e8 04             	sub    $0x4,%eax
  8007ad:	8b 00                	mov    (%eax),%eax
  8007af:	ba 00 00 00 00       	mov    $0x0,%edx
}
  8007b4:	5d                   	pop    %ebp
  8007b5:	c3                   	ret    

008007b6 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  8007b6:	55                   	push   %ebp
  8007b7:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8007b9:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8007bd:	7e 1c                	jle    8007db <getint+0x25>
		return va_arg(*ap, long long);
  8007bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8007c2:	8b 00                	mov    (%eax),%eax
  8007c4:	8d 50 08             	lea    0x8(%eax),%edx
  8007c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8007ca:	89 10                	mov    %edx,(%eax)
  8007cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8007cf:	8b 00                	mov    (%eax),%eax
  8007d1:	83 e8 08             	sub    $0x8,%eax
  8007d4:	8b 50 04             	mov    0x4(%eax),%edx
  8007d7:	8b 00                	mov    (%eax),%eax
  8007d9:	eb 38                	jmp    800813 <getint+0x5d>
	else if (lflag)
  8007db:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8007df:	74 1a                	je     8007fb <getint+0x45>
		return va_arg(*ap, long);
  8007e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8007e4:	8b 00                	mov    (%eax),%eax
  8007e6:	8d 50 04             	lea    0x4(%eax),%edx
  8007e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8007ec:	89 10                	mov    %edx,(%eax)
  8007ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8007f1:	8b 00                	mov    (%eax),%eax
  8007f3:	83 e8 04             	sub    $0x4,%eax
  8007f6:	8b 00                	mov    (%eax),%eax
  8007f8:	99                   	cltd   
  8007f9:	eb 18                	jmp    800813 <getint+0x5d>
	else
		return va_arg(*ap, int);
  8007fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8007fe:	8b 00                	mov    (%eax),%eax
  800800:	8d 50 04             	lea    0x4(%eax),%edx
  800803:	8b 45 08             	mov    0x8(%ebp),%eax
  800806:	89 10                	mov    %edx,(%eax)
  800808:	8b 45 08             	mov    0x8(%ebp),%eax
  80080b:	8b 00                	mov    (%eax),%eax
  80080d:	83 e8 04             	sub    $0x4,%eax
  800810:	8b 00                	mov    (%eax),%eax
  800812:	99                   	cltd   
}
  800813:	5d                   	pop    %ebp
  800814:	c3                   	ret    

00800815 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800815:	55                   	push   %ebp
  800816:	89 e5                	mov    %esp,%ebp
  800818:	56                   	push   %esi
  800819:	53                   	push   %ebx
  80081a:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  80081d:	eb 17                	jmp    800836 <vprintfmt+0x21>
			if (ch == '\0')
  80081f:	85 db                	test   %ebx,%ebx
  800821:	0f 84 c1 03 00 00    	je     800be8 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800827:	83 ec 08             	sub    $0x8,%esp
  80082a:	ff 75 0c             	pushl  0xc(%ebp)
  80082d:	53                   	push   %ebx
  80082e:	8b 45 08             	mov    0x8(%ebp),%eax
  800831:	ff d0                	call   *%eax
  800833:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800836:	8b 45 10             	mov    0x10(%ebp),%eax
  800839:	8d 50 01             	lea    0x1(%eax),%edx
  80083c:	89 55 10             	mov    %edx,0x10(%ebp)
  80083f:	8a 00                	mov    (%eax),%al
  800841:	0f b6 d8             	movzbl %al,%ebx
  800844:	83 fb 25             	cmp    $0x25,%ebx
  800847:	75 d6                	jne    80081f <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800849:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  80084d:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800854:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  80085b:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800862:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800869:	8b 45 10             	mov    0x10(%ebp),%eax
  80086c:	8d 50 01             	lea    0x1(%eax),%edx
  80086f:	89 55 10             	mov    %edx,0x10(%ebp)
  800872:	8a 00                	mov    (%eax),%al
  800874:	0f b6 d8             	movzbl %al,%ebx
  800877:	8d 43 dd             	lea    -0x23(%ebx),%eax
  80087a:	83 f8 5b             	cmp    $0x5b,%eax
  80087d:	0f 87 3d 03 00 00    	ja     800bc0 <vprintfmt+0x3ab>
  800883:	8b 04 85 38 23 80 00 	mov    0x802338(,%eax,4),%eax
  80088a:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  80088c:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800890:	eb d7                	jmp    800869 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800892:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800896:	eb d1                	jmp    800869 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800898:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  80089f:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8008a2:	89 d0                	mov    %edx,%eax
  8008a4:	c1 e0 02             	shl    $0x2,%eax
  8008a7:	01 d0                	add    %edx,%eax
  8008a9:	01 c0                	add    %eax,%eax
  8008ab:	01 d8                	add    %ebx,%eax
  8008ad:	83 e8 30             	sub    $0x30,%eax
  8008b0:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  8008b3:	8b 45 10             	mov    0x10(%ebp),%eax
  8008b6:	8a 00                	mov    (%eax),%al
  8008b8:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  8008bb:	83 fb 2f             	cmp    $0x2f,%ebx
  8008be:	7e 3e                	jle    8008fe <vprintfmt+0xe9>
  8008c0:	83 fb 39             	cmp    $0x39,%ebx
  8008c3:	7f 39                	jg     8008fe <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8008c5:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  8008c8:	eb d5                	jmp    80089f <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  8008ca:	8b 45 14             	mov    0x14(%ebp),%eax
  8008cd:	83 c0 04             	add    $0x4,%eax
  8008d0:	89 45 14             	mov    %eax,0x14(%ebp)
  8008d3:	8b 45 14             	mov    0x14(%ebp),%eax
  8008d6:	83 e8 04             	sub    $0x4,%eax
  8008d9:	8b 00                	mov    (%eax),%eax
  8008db:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  8008de:	eb 1f                	jmp    8008ff <vprintfmt+0xea>

		case '.':
			if (width < 0)
  8008e0:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8008e4:	79 83                	jns    800869 <vprintfmt+0x54>
				width = 0;
  8008e6:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  8008ed:	e9 77 ff ff ff       	jmp    800869 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  8008f2:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  8008f9:	e9 6b ff ff ff       	jmp    800869 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  8008fe:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  8008ff:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800903:	0f 89 60 ff ff ff    	jns    800869 <vprintfmt+0x54>
				width = precision, precision = -1;
  800909:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80090c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  80090f:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800916:	e9 4e ff ff ff       	jmp    800869 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  80091b:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  80091e:	e9 46 ff ff ff       	jmp    800869 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800923:	8b 45 14             	mov    0x14(%ebp),%eax
  800926:	83 c0 04             	add    $0x4,%eax
  800929:	89 45 14             	mov    %eax,0x14(%ebp)
  80092c:	8b 45 14             	mov    0x14(%ebp),%eax
  80092f:	83 e8 04             	sub    $0x4,%eax
  800932:	8b 00                	mov    (%eax),%eax
  800934:	83 ec 08             	sub    $0x8,%esp
  800937:	ff 75 0c             	pushl  0xc(%ebp)
  80093a:	50                   	push   %eax
  80093b:	8b 45 08             	mov    0x8(%ebp),%eax
  80093e:	ff d0                	call   *%eax
  800940:	83 c4 10             	add    $0x10,%esp
			break;
  800943:	e9 9b 02 00 00       	jmp    800be3 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800948:	8b 45 14             	mov    0x14(%ebp),%eax
  80094b:	83 c0 04             	add    $0x4,%eax
  80094e:	89 45 14             	mov    %eax,0x14(%ebp)
  800951:	8b 45 14             	mov    0x14(%ebp),%eax
  800954:	83 e8 04             	sub    $0x4,%eax
  800957:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800959:	85 db                	test   %ebx,%ebx
  80095b:	79 02                	jns    80095f <vprintfmt+0x14a>
				err = -err;
  80095d:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  80095f:	83 fb 64             	cmp    $0x64,%ebx
  800962:	7f 0b                	jg     80096f <vprintfmt+0x15a>
  800964:	8b 34 9d 80 21 80 00 	mov    0x802180(,%ebx,4),%esi
  80096b:	85 f6                	test   %esi,%esi
  80096d:	75 19                	jne    800988 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  80096f:	53                   	push   %ebx
  800970:	68 25 23 80 00       	push   $0x802325
  800975:	ff 75 0c             	pushl  0xc(%ebp)
  800978:	ff 75 08             	pushl  0x8(%ebp)
  80097b:	e8 70 02 00 00       	call   800bf0 <printfmt>
  800980:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800983:	e9 5b 02 00 00       	jmp    800be3 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800988:	56                   	push   %esi
  800989:	68 2e 23 80 00       	push   $0x80232e
  80098e:	ff 75 0c             	pushl  0xc(%ebp)
  800991:	ff 75 08             	pushl  0x8(%ebp)
  800994:	e8 57 02 00 00       	call   800bf0 <printfmt>
  800999:	83 c4 10             	add    $0x10,%esp
			break;
  80099c:	e9 42 02 00 00       	jmp    800be3 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  8009a1:	8b 45 14             	mov    0x14(%ebp),%eax
  8009a4:	83 c0 04             	add    $0x4,%eax
  8009a7:	89 45 14             	mov    %eax,0x14(%ebp)
  8009aa:	8b 45 14             	mov    0x14(%ebp),%eax
  8009ad:	83 e8 04             	sub    $0x4,%eax
  8009b0:	8b 30                	mov    (%eax),%esi
  8009b2:	85 f6                	test   %esi,%esi
  8009b4:	75 05                	jne    8009bb <vprintfmt+0x1a6>
				p = "(null)";
  8009b6:	be 31 23 80 00       	mov    $0x802331,%esi
			if (width > 0 && padc != '-')
  8009bb:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8009bf:	7e 6d                	jle    800a2e <vprintfmt+0x219>
  8009c1:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  8009c5:	74 67                	je     800a2e <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  8009c7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8009ca:	83 ec 08             	sub    $0x8,%esp
  8009cd:	50                   	push   %eax
  8009ce:	56                   	push   %esi
  8009cf:	e8 1e 03 00 00       	call   800cf2 <strnlen>
  8009d4:	83 c4 10             	add    $0x10,%esp
  8009d7:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  8009da:	eb 16                	jmp    8009f2 <vprintfmt+0x1dd>
					putch(padc, putdat);
  8009dc:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  8009e0:	83 ec 08             	sub    $0x8,%esp
  8009e3:	ff 75 0c             	pushl  0xc(%ebp)
  8009e6:	50                   	push   %eax
  8009e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8009ea:	ff d0                	call   *%eax
  8009ec:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  8009ef:	ff 4d e4             	decl   -0x1c(%ebp)
  8009f2:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8009f6:	7f e4                	jg     8009dc <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8009f8:	eb 34                	jmp    800a2e <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  8009fa:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8009fe:	74 1c                	je     800a1c <vprintfmt+0x207>
  800a00:	83 fb 1f             	cmp    $0x1f,%ebx
  800a03:	7e 05                	jle    800a0a <vprintfmt+0x1f5>
  800a05:	83 fb 7e             	cmp    $0x7e,%ebx
  800a08:	7e 12                	jle    800a1c <vprintfmt+0x207>
					putch('?', putdat);
  800a0a:	83 ec 08             	sub    $0x8,%esp
  800a0d:	ff 75 0c             	pushl  0xc(%ebp)
  800a10:	6a 3f                	push   $0x3f
  800a12:	8b 45 08             	mov    0x8(%ebp),%eax
  800a15:	ff d0                	call   *%eax
  800a17:	83 c4 10             	add    $0x10,%esp
  800a1a:	eb 0f                	jmp    800a2b <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800a1c:	83 ec 08             	sub    $0x8,%esp
  800a1f:	ff 75 0c             	pushl  0xc(%ebp)
  800a22:	53                   	push   %ebx
  800a23:	8b 45 08             	mov    0x8(%ebp),%eax
  800a26:	ff d0                	call   *%eax
  800a28:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800a2b:	ff 4d e4             	decl   -0x1c(%ebp)
  800a2e:	89 f0                	mov    %esi,%eax
  800a30:	8d 70 01             	lea    0x1(%eax),%esi
  800a33:	8a 00                	mov    (%eax),%al
  800a35:	0f be d8             	movsbl %al,%ebx
  800a38:	85 db                	test   %ebx,%ebx
  800a3a:	74 24                	je     800a60 <vprintfmt+0x24b>
  800a3c:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800a40:	78 b8                	js     8009fa <vprintfmt+0x1e5>
  800a42:	ff 4d e0             	decl   -0x20(%ebp)
  800a45:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800a49:	79 af                	jns    8009fa <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800a4b:	eb 13                	jmp    800a60 <vprintfmt+0x24b>
				putch(' ', putdat);
  800a4d:	83 ec 08             	sub    $0x8,%esp
  800a50:	ff 75 0c             	pushl  0xc(%ebp)
  800a53:	6a 20                	push   $0x20
  800a55:	8b 45 08             	mov    0x8(%ebp),%eax
  800a58:	ff d0                	call   *%eax
  800a5a:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800a5d:	ff 4d e4             	decl   -0x1c(%ebp)
  800a60:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800a64:	7f e7                	jg     800a4d <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800a66:	e9 78 01 00 00       	jmp    800be3 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800a6b:	83 ec 08             	sub    $0x8,%esp
  800a6e:	ff 75 e8             	pushl  -0x18(%ebp)
  800a71:	8d 45 14             	lea    0x14(%ebp),%eax
  800a74:	50                   	push   %eax
  800a75:	e8 3c fd ff ff       	call   8007b6 <getint>
  800a7a:	83 c4 10             	add    $0x10,%esp
  800a7d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a80:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800a83:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800a86:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800a89:	85 d2                	test   %edx,%edx
  800a8b:	79 23                	jns    800ab0 <vprintfmt+0x29b>
				putch('-', putdat);
  800a8d:	83 ec 08             	sub    $0x8,%esp
  800a90:	ff 75 0c             	pushl  0xc(%ebp)
  800a93:	6a 2d                	push   $0x2d
  800a95:	8b 45 08             	mov    0x8(%ebp),%eax
  800a98:	ff d0                	call   *%eax
  800a9a:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800a9d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800aa0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800aa3:	f7 d8                	neg    %eax
  800aa5:	83 d2 00             	adc    $0x0,%edx
  800aa8:	f7 da                	neg    %edx
  800aaa:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800aad:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800ab0:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800ab7:	e9 bc 00 00 00       	jmp    800b78 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800abc:	83 ec 08             	sub    $0x8,%esp
  800abf:	ff 75 e8             	pushl  -0x18(%ebp)
  800ac2:	8d 45 14             	lea    0x14(%ebp),%eax
  800ac5:	50                   	push   %eax
  800ac6:	e8 84 fc ff ff       	call   80074f <getuint>
  800acb:	83 c4 10             	add    $0x10,%esp
  800ace:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ad1:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800ad4:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800adb:	e9 98 00 00 00       	jmp    800b78 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800ae0:	83 ec 08             	sub    $0x8,%esp
  800ae3:	ff 75 0c             	pushl  0xc(%ebp)
  800ae6:	6a 58                	push   $0x58
  800ae8:	8b 45 08             	mov    0x8(%ebp),%eax
  800aeb:	ff d0                	call   *%eax
  800aed:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800af0:	83 ec 08             	sub    $0x8,%esp
  800af3:	ff 75 0c             	pushl  0xc(%ebp)
  800af6:	6a 58                	push   $0x58
  800af8:	8b 45 08             	mov    0x8(%ebp),%eax
  800afb:	ff d0                	call   *%eax
  800afd:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800b00:	83 ec 08             	sub    $0x8,%esp
  800b03:	ff 75 0c             	pushl  0xc(%ebp)
  800b06:	6a 58                	push   $0x58
  800b08:	8b 45 08             	mov    0x8(%ebp),%eax
  800b0b:	ff d0                	call   *%eax
  800b0d:	83 c4 10             	add    $0x10,%esp
			break;
  800b10:	e9 ce 00 00 00       	jmp    800be3 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800b15:	83 ec 08             	sub    $0x8,%esp
  800b18:	ff 75 0c             	pushl  0xc(%ebp)
  800b1b:	6a 30                	push   $0x30
  800b1d:	8b 45 08             	mov    0x8(%ebp),%eax
  800b20:	ff d0                	call   *%eax
  800b22:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800b25:	83 ec 08             	sub    $0x8,%esp
  800b28:	ff 75 0c             	pushl  0xc(%ebp)
  800b2b:	6a 78                	push   $0x78
  800b2d:	8b 45 08             	mov    0x8(%ebp),%eax
  800b30:	ff d0                	call   *%eax
  800b32:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800b35:	8b 45 14             	mov    0x14(%ebp),%eax
  800b38:	83 c0 04             	add    $0x4,%eax
  800b3b:	89 45 14             	mov    %eax,0x14(%ebp)
  800b3e:	8b 45 14             	mov    0x14(%ebp),%eax
  800b41:	83 e8 04             	sub    $0x4,%eax
  800b44:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800b46:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b49:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800b50:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800b57:	eb 1f                	jmp    800b78 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800b59:	83 ec 08             	sub    $0x8,%esp
  800b5c:	ff 75 e8             	pushl  -0x18(%ebp)
  800b5f:	8d 45 14             	lea    0x14(%ebp),%eax
  800b62:	50                   	push   %eax
  800b63:	e8 e7 fb ff ff       	call   80074f <getuint>
  800b68:	83 c4 10             	add    $0x10,%esp
  800b6b:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800b6e:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800b71:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800b78:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800b7c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800b7f:	83 ec 04             	sub    $0x4,%esp
  800b82:	52                   	push   %edx
  800b83:	ff 75 e4             	pushl  -0x1c(%ebp)
  800b86:	50                   	push   %eax
  800b87:	ff 75 f4             	pushl  -0xc(%ebp)
  800b8a:	ff 75 f0             	pushl  -0x10(%ebp)
  800b8d:	ff 75 0c             	pushl  0xc(%ebp)
  800b90:	ff 75 08             	pushl  0x8(%ebp)
  800b93:	e8 00 fb ff ff       	call   800698 <printnum>
  800b98:	83 c4 20             	add    $0x20,%esp
			break;
  800b9b:	eb 46                	jmp    800be3 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800b9d:	83 ec 08             	sub    $0x8,%esp
  800ba0:	ff 75 0c             	pushl  0xc(%ebp)
  800ba3:	53                   	push   %ebx
  800ba4:	8b 45 08             	mov    0x8(%ebp),%eax
  800ba7:	ff d0                	call   *%eax
  800ba9:	83 c4 10             	add    $0x10,%esp
			break;
  800bac:	eb 35                	jmp    800be3 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800bae:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  800bb5:	eb 2c                	jmp    800be3 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800bb7:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  800bbe:	eb 23                	jmp    800be3 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800bc0:	83 ec 08             	sub    $0x8,%esp
  800bc3:	ff 75 0c             	pushl  0xc(%ebp)
  800bc6:	6a 25                	push   $0x25
  800bc8:	8b 45 08             	mov    0x8(%ebp),%eax
  800bcb:	ff d0                	call   *%eax
  800bcd:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800bd0:	ff 4d 10             	decl   0x10(%ebp)
  800bd3:	eb 03                	jmp    800bd8 <vprintfmt+0x3c3>
  800bd5:	ff 4d 10             	decl   0x10(%ebp)
  800bd8:	8b 45 10             	mov    0x10(%ebp),%eax
  800bdb:	48                   	dec    %eax
  800bdc:	8a 00                	mov    (%eax),%al
  800bde:	3c 25                	cmp    $0x25,%al
  800be0:	75 f3                	jne    800bd5 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800be2:	90                   	nop
		}
	}
  800be3:	e9 35 fc ff ff       	jmp    80081d <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800be8:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800be9:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800bec:	5b                   	pop    %ebx
  800bed:	5e                   	pop    %esi
  800bee:	5d                   	pop    %ebp
  800bef:	c3                   	ret    

00800bf0 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800bf0:	55                   	push   %ebp
  800bf1:	89 e5                	mov    %esp,%ebp
  800bf3:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800bf6:	8d 45 10             	lea    0x10(%ebp),%eax
  800bf9:	83 c0 04             	add    $0x4,%eax
  800bfc:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800bff:	8b 45 10             	mov    0x10(%ebp),%eax
  800c02:	ff 75 f4             	pushl  -0xc(%ebp)
  800c05:	50                   	push   %eax
  800c06:	ff 75 0c             	pushl  0xc(%ebp)
  800c09:	ff 75 08             	pushl  0x8(%ebp)
  800c0c:	e8 04 fc ff ff       	call   800815 <vprintfmt>
  800c11:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800c14:	90                   	nop
  800c15:	c9                   	leave  
  800c16:	c3                   	ret    

00800c17 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800c17:	55                   	push   %ebp
  800c18:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800c1a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c1d:	8b 40 08             	mov    0x8(%eax),%eax
  800c20:	8d 50 01             	lea    0x1(%eax),%edx
  800c23:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c26:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800c29:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c2c:	8b 10                	mov    (%eax),%edx
  800c2e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c31:	8b 40 04             	mov    0x4(%eax),%eax
  800c34:	39 c2                	cmp    %eax,%edx
  800c36:	73 12                	jae    800c4a <sprintputch+0x33>
		*b->buf++ = ch;
  800c38:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c3b:	8b 00                	mov    (%eax),%eax
  800c3d:	8d 48 01             	lea    0x1(%eax),%ecx
  800c40:	8b 55 0c             	mov    0xc(%ebp),%edx
  800c43:	89 0a                	mov    %ecx,(%edx)
  800c45:	8b 55 08             	mov    0x8(%ebp),%edx
  800c48:	88 10                	mov    %dl,(%eax)
}
  800c4a:	90                   	nop
  800c4b:	5d                   	pop    %ebp
  800c4c:	c3                   	ret    

00800c4d <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800c4d:	55                   	push   %ebp
  800c4e:	89 e5                	mov    %esp,%ebp
  800c50:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800c53:	8b 45 08             	mov    0x8(%ebp),%eax
  800c56:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800c59:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c5c:	8d 50 ff             	lea    -0x1(%eax),%edx
  800c5f:	8b 45 08             	mov    0x8(%ebp),%eax
  800c62:	01 d0                	add    %edx,%eax
  800c64:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c67:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800c6e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800c72:	74 06                	je     800c7a <vsnprintf+0x2d>
  800c74:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800c78:	7f 07                	jg     800c81 <vsnprintf+0x34>
		return -E_INVAL;
  800c7a:	b8 03 00 00 00       	mov    $0x3,%eax
  800c7f:	eb 20                	jmp    800ca1 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800c81:	ff 75 14             	pushl  0x14(%ebp)
  800c84:	ff 75 10             	pushl  0x10(%ebp)
  800c87:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800c8a:	50                   	push   %eax
  800c8b:	68 17 0c 80 00       	push   $0x800c17
  800c90:	e8 80 fb ff ff       	call   800815 <vprintfmt>
  800c95:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800c98:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800c9b:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800c9e:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800ca1:	c9                   	leave  
  800ca2:	c3                   	ret    

00800ca3 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800ca3:	55                   	push   %ebp
  800ca4:	89 e5                	mov    %esp,%ebp
  800ca6:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800ca9:	8d 45 10             	lea    0x10(%ebp),%eax
  800cac:	83 c0 04             	add    $0x4,%eax
  800caf:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800cb2:	8b 45 10             	mov    0x10(%ebp),%eax
  800cb5:	ff 75 f4             	pushl  -0xc(%ebp)
  800cb8:	50                   	push   %eax
  800cb9:	ff 75 0c             	pushl  0xc(%ebp)
  800cbc:	ff 75 08             	pushl  0x8(%ebp)
  800cbf:	e8 89 ff ff ff       	call   800c4d <vsnprintf>
  800cc4:	83 c4 10             	add    $0x10,%esp
  800cc7:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800cca:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800ccd:	c9                   	leave  
  800cce:	c3                   	ret    

00800ccf <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800ccf:	55                   	push   %ebp
  800cd0:	89 e5                	mov    %esp,%ebp
  800cd2:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800cd5:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800cdc:	eb 06                	jmp    800ce4 <strlen+0x15>
		n++;
  800cde:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800ce1:	ff 45 08             	incl   0x8(%ebp)
  800ce4:	8b 45 08             	mov    0x8(%ebp),%eax
  800ce7:	8a 00                	mov    (%eax),%al
  800ce9:	84 c0                	test   %al,%al
  800ceb:	75 f1                	jne    800cde <strlen+0xf>
		n++;
	return n;
  800ced:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800cf0:	c9                   	leave  
  800cf1:	c3                   	ret    

00800cf2 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800cf2:	55                   	push   %ebp
  800cf3:	89 e5                	mov    %esp,%ebp
  800cf5:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800cf8:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800cff:	eb 09                	jmp    800d0a <strnlen+0x18>
		n++;
  800d01:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800d04:	ff 45 08             	incl   0x8(%ebp)
  800d07:	ff 4d 0c             	decl   0xc(%ebp)
  800d0a:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800d0e:	74 09                	je     800d19 <strnlen+0x27>
  800d10:	8b 45 08             	mov    0x8(%ebp),%eax
  800d13:	8a 00                	mov    (%eax),%al
  800d15:	84 c0                	test   %al,%al
  800d17:	75 e8                	jne    800d01 <strnlen+0xf>
		n++;
	return n;
  800d19:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d1c:	c9                   	leave  
  800d1d:	c3                   	ret    

00800d1e <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800d1e:	55                   	push   %ebp
  800d1f:	89 e5                	mov    %esp,%ebp
  800d21:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800d24:	8b 45 08             	mov    0x8(%ebp),%eax
  800d27:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800d2a:	90                   	nop
  800d2b:	8b 45 08             	mov    0x8(%ebp),%eax
  800d2e:	8d 50 01             	lea    0x1(%eax),%edx
  800d31:	89 55 08             	mov    %edx,0x8(%ebp)
  800d34:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d37:	8d 4a 01             	lea    0x1(%edx),%ecx
  800d3a:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800d3d:	8a 12                	mov    (%edx),%dl
  800d3f:	88 10                	mov    %dl,(%eax)
  800d41:	8a 00                	mov    (%eax),%al
  800d43:	84 c0                	test   %al,%al
  800d45:	75 e4                	jne    800d2b <strcpy+0xd>
		/* do nothing */;
	return ret;
  800d47:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d4a:	c9                   	leave  
  800d4b:	c3                   	ret    

00800d4c <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800d4c:	55                   	push   %ebp
  800d4d:	89 e5                	mov    %esp,%ebp
  800d4f:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800d52:	8b 45 08             	mov    0x8(%ebp),%eax
  800d55:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800d58:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d5f:	eb 1f                	jmp    800d80 <strncpy+0x34>
		*dst++ = *src;
  800d61:	8b 45 08             	mov    0x8(%ebp),%eax
  800d64:	8d 50 01             	lea    0x1(%eax),%edx
  800d67:	89 55 08             	mov    %edx,0x8(%ebp)
  800d6a:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d6d:	8a 12                	mov    (%edx),%dl
  800d6f:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800d71:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d74:	8a 00                	mov    (%eax),%al
  800d76:	84 c0                	test   %al,%al
  800d78:	74 03                	je     800d7d <strncpy+0x31>
			src++;
  800d7a:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800d7d:	ff 45 fc             	incl   -0x4(%ebp)
  800d80:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d83:	3b 45 10             	cmp    0x10(%ebp),%eax
  800d86:	72 d9                	jb     800d61 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800d88:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800d8b:	c9                   	leave  
  800d8c:	c3                   	ret    

00800d8d <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800d8d:	55                   	push   %ebp
  800d8e:	89 e5                	mov    %esp,%ebp
  800d90:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800d93:	8b 45 08             	mov    0x8(%ebp),%eax
  800d96:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800d99:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800d9d:	74 30                	je     800dcf <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800d9f:	eb 16                	jmp    800db7 <strlcpy+0x2a>
			*dst++ = *src++;
  800da1:	8b 45 08             	mov    0x8(%ebp),%eax
  800da4:	8d 50 01             	lea    0x1(%eax),%edx
  800da7:	89 55 08             	mov    %edx,0x8(%ebp)
  800daa:	8b 55 0c             	mov    0xc(%ebp),%edx
  800dad:	8d 4a 01             	lea    0x1(%edx),%ecx
  800db0:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800db3:	8a 12                	mov    (%edx),%dl
  800db5:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800db7:	ff 4d 10             	decl   0x10(%ebp)
  800dba:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800dbe:	74 09                	je     800dc9 <strlcpy+0x3c>
  800dc0:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dc3:	8a 00                	mov    (%eax),%al
  800dc5:	84 c0                	test   %al,%al
  800dc7:	75 d8                	jne    800da1 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800dc9:	8b 45 08             	mov    0x8(%ebp),%eax
  800dcc:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800dcf:	8b 55 08             	mov    0x8(%ebp),%edx
  800dd2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800dd5:	29 c2                	sub    %eax,%edx
  800dd7:	89 d0                	mov    %edx,%eax
}
  800dd9:	c9                   	leave  
  800dda:	c3                   	ret    

00800ddb <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800ddb:	55                   	push   %ebp
  800ddc:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800dde:	eb 06                	jmp    800de6 <strcmp+0xb>
		p++, q++;
  800de0:	ff 45 08             	incl   0x8(%ebp)
  800de3:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800de6:	8b 45 08             	mov    0x8(%ebp),%eax
  800de9:	8a 00                	mov    (%eax),%al
  800deb:	84 c0                	test   %al,%al
  800ded:	74 0e                	je     800dfd <strcmp+0x22>
  800def:	8b 45 08             	mov    0x8(%ebp),%eax
  800df2:	8a 10                	mov    (%eax),%dl
  800df4:	8b 45 0c             	mov    0xc(%ebp),%eax
  800df7:	8a 00                	mov    (%eax),%al
  800df9:	38 c2                	cmp    %al,%dl
  800dfb:	74 e3                	je     800de0 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800dfd:	8b 45 08             	mov    0x8(%ebp),%eax
  800e00:	8a 00                	mov    (%eax),%al
  800e02:	0f b6 d0             	movzbl %al,%edx
  800e05:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e08:	8a 00                	mov    (%eax),%al
  800e0a:	0f b6 c0             	movzbl %al,%eax
  800e0d:	29 c2                	sub    %eax,%edx
  800e0f:	89 d0                	mov    %edx,%eax
}
  800e11:	5d                   	pop    %ebp
  800e12:	c3                   	ret    

00800e13 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800e13:	55                   	push   %ebp
  800e14:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800e16:	eb 09                	jmp    800e21 <strncmp+0xe>
		n--, p++, q++;
  800e18:	ff 4d 10             	decl   0x10(%ebp)
  800e1b:	ff 45 08             	incl   0x8(%ebp)
  800e1e:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800e21:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e25:	74 17                	je     800e3e <strncmp+0x2b>
  800e27:	8b 45 08             	mov    0x8(%ebp),%eax
  800e2a:	8a 00                	mov    (%eax),%al
  800e2c:	84 c0                	test   %al,%al
  800e2e:	74 0e                	je     800e3e <strncmp+0x2b>
  800e30:	8b 45 08             	mov    0x8(%ebp),%eax
  800e33:	8a 10                	mov    (%eax),%dl
  800e35:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e38:	8a 00                	mov    (%eax),%al
  800e3a:	38 c2                	cmp    %al,%dl
  800e3c:	74 da                	je     800e18 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800e3e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e42:	75 07                	jne    800e4b <strncmp+0x38>
		return 0;
  800e44:	b8 00 00 00 00       	mov    $0x0,%eax
  800e49:	eb 14                	jmp    800e5f <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800e4b:	8b 45 08             	mov    0x8(%ebp),%eax
  800e4e:	8a 00                	mov    (%eax),%al
  800e50:	0f b6 d0             	movzbl %al,%edx
  800e53:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e56:	8a 00                	mov    (%eax),%al
  800e58:	0f b6 c0             	movzbl %al,%eax
  800e5b:	29 c2                	sub    %eax,%edx
  800e5d:	89 d0                	mov    %edx,%eax
}
  800e5f:	5d                   	pop    %ebp
  800e60:	c3                   	ret    

00800e61 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800e61:	55                   	push   %ebp
  800e62:	89 e5                	mov    %esp,%ebp
  800e64:	83 ec 04             	sub    $0x4,%esp
  800e67:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e6a:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800e6d:	eb 12                	jmp    800e81 <strchr+0x20>
		if (*s == c)
  800e6f:	8b 45 08             	mov    0x8(%ebp),%eax
  800e72:	8a 00                	mov    (%eax),%al
  800e74:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800e77:	75 05                	jne    800e7e <strchr+0x1d>
			return (char *) s;
  800e79:	8b 45 08             	mov    0x8(%ebp),%eax
  800e7c:	eb 11                	jmp    800e8f <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800e7e:	ff 45 08             	incl   0x8(%ebp)
  800e81:	8b 45 08             	mov    0x8(%ebp),%eax
  800e84:	8a 00                	mov    (%eax),%al
  800e86:	84 c0                	test   %al,%al
  800e88:	75 e5                	jne    800e6f <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800e8a:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800e8f:	c9                   	leave  
  800e90:	c3                   	ret    

00800e91 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800e91:	55                   	push   %ebp
  800e92:	89 e5                	mov    %esp,%ebp
  800e94:	83 ec 04             	sub    $0x4,%esp
  800e97:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e9a:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800e9d:	eb 0d                	jmp    800eac <strfind+0x1b>
		if (*s == c)
  800e9f:	8b 45 08             	mov    0x8(%ebp),%eax
  800ea2:	8a 00                	mov    (%eax),%al
  800ea4:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800ea7:	74 0e                	je     800eb7 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800ea9:	ff 45 08             	incl   0x8(%ebp)
  800eac:	8b 45 08             	mov    0x8(%ebp),%eax
  800eaf:	8a 00                	mov    (%eax),%al
  800eb1:	84 c0                	test   %al,%al
  800eb3:	75 ea                	jne    800e9f <strfind+0xe>
  800eb5:	eb 01                	jmp    800eb8 <strfind+0x27>
		if (*s == c)
			break;
  800eb7:	90                   	nop
	return (char *) s;
  800eb8:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800ebb:	c9                   	leave  
  800ebc:	c3                   	ret    

00800ebd <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800ebd:	55                   	push   %ebp
  800ebe:	89 e5                	mov    %esp,%ebp
  800ec0:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800ec3:	8b 45 08             	mov    0x8(%ebp),%eax
  800ec6:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800ec9:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800ecd:	76 63                	jbe    800f32 <memset+0x75>
		uint64 data_block = c;
  800ecf:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ed2:	99                   	cltd   
  800ed3:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ed6:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800ed9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800edc:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800edf:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800ee3:	c1 e0 08             	shl    $0x8,%eax
  800ee6:	09 45 f0             	or     %eax,-0x10(%ebp)
  800ee9:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800eec:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800eef:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800ef2:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800ef6:	c1 e0 10             	shl    $0x10,%eax
  800ef9:	09 45 f0             	or     %eax,-0x10(%ebp)
  800efc:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800eff:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f02:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f05:	89 c2                	mov    %eax,%edx
  800f07:	b8 00 00 00 00       	mov    $0x0,%eax
  800f0c:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f0f:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800f12:	eb 18                	jmp    800f2c <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800f14:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800f17:	8d 41 08             	lea    0x8(%ecx),%eax
  800f1a:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800f1d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f20:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f23:	89 01                	mov    %eax,(%ecx)
  800f25:	89 51 04             	mov    %edx,0x4(%ecx)
  800f28:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800f2c:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f30:	77 e2                	ja     800f14 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800f32:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f36:	74 23                	je     800f5b <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800f38:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f3b:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800f3e:	eb 0e                	jmp    800f4e <memset+0x91>
			*p8++ = (uint8)c;
  800f40:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800f43:	8d 50 01             	lea    0x1(%eax),%edx
  800f46:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800f49:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f4c:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800f4e:	8b 45 10             	mov    0x10(%ebp),%eax
  800f51:	8d 50 ff             	lea    -0x1(%eax),%edx
  800f54:	89 55 10             	mov    %edx,0x10(%ebp)
  800f57:	85 c0                	test   %eax,%eax
  800f59:	75 e5                	jne    800f40 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800f5b:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f5e:	c9                   	leave  
  800f5f:	c3                   	ret    

00800f60 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800f60:	55                   	push   %ebp
  800f61:	89 e5                	mov    %esp,%ebp
  800f63:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800f66:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f69:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800f6c:	8b 45 08             	mov    0x8(%ebp),%eax
  800f6f:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800f72:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f76:	76 24                	jbe    800f9c <memcpy+0x3c>
		while(n >= 8){
  800f78:	eb 1c                	jmp    800f96 <memcpy+0x36>
			*d64 = *s64;
  800f7a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f7d:	8b 50 04             	mov    0x4(%eax),%edx
  800f80:	8b 00                	mov    (%eax),%eax
  800f82:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  800f85:	89 01                	mov    %eax,(%ecx)
  800f87:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  800f8a:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  800f8e:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  800f92:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  800f96:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f9a:	77 de                	ja     800f7a <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  800f9c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fa0:	74 31                	je     800fd3 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  800fa2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fa5:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  800fa8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800fab:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  800fae:	eb 16                	jmp    800fc6 <memcpy+0x66>
			*d8++ = *s8++;
  800fb0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fb3:	8d 50 01             	lea    0x1(%eax),%edx
  800fb6:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800fb9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fbc:	8d 4a 01             	lea    0x1(%edx),%ecx
  800fbf:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  800fc2:	8a 12                	mov    (%edx),%dl
  800fc4:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  800fc6:	8b 45 10             	mov    0x10(%ebp),%eax
  800fc9:	8d 50 ff             	lea    -0x1(%eax),%edx
  800fcc:	89 55 10             	mov    %edx,0x10(%ebp)
  800fcf:	85 c0                	test   %eax,%eax
  800fd1:	75 dd                	jne    800fb0 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  800fd3:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800fd6:	c9                   	leave  
  800fd7:	c3                   	ret    

00800fd8 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  800fd8:	55                   	push   %ebp
  800fd9:	89 e5                	mov    %esp,%ebp
  800fdb:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  800fde:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fe1:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  800fe4:	8b 45 08             	mov    0x8(%ebp),%eax
  800fe7:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  800fea:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fed:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800ff0:	73 50                	jae    801042 <memmove+0x6a>
  800ff2:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800ff5:	8b 45 10             	mov    0x10(%ebp),%eax
  800ff8:	01 d0                	add    %edx,%eax
  800ffa:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800ffd:	76 43                	jbe    801042 <memmove+0x6a>
		s += n;
  800fff:	8b 45 10             	mov    0x10(%ebp),%eax
  801002:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801005:	8b 45 10             	mov    0x10(%ebp),%eax
  801008:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  80100b:	eb 10                	jmp    80101d <memmove+0x45>
			*--d = *--s;
  80100d:	ff 4d f8             	decl   -0x8(%ebp)
  801010:	ff 4d fc             	decl   -0x4(%ebp)
  801013:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801016:	8a 10                	mov    (%eax),%dl
  801018:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80101b:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  80101d:	8b 45 10             	mov    0x10(%ebp),%eax
  801020:	8d 50 ff             	lea    -0x1(%eax),%edx
  801023:	89 55 10             	mov    %edx,0x10(%ebp)
  801026:	85 c0                	test   %eax,%eax
  801028:	75 e3                	jne    80100d <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  80102a:	eb 23                	jmp    80104f <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  80102c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80102f:	8d 50 01             	lea    0x1(%eax),%edx
  801032:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801035:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801038:	8d 4a 01             	lea    0x1(%edx),%ecx
  80103b:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  80103e:	8a 12                	mov    (%edx),%dl
  801040:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  801042:	8b 45 10             	mov    0x10(%ebp),%eax
  801045:	8d 50 ff             	lea    -0x1(%eax),%edx
  801048:	89 55 10             	mov    %edx,0x10(%ebp)
  80104b:	85 c0                	test   %eax,%eax
  80104d:	75 dd                	jne    80102c <memmove+0x54>
			*d++ = *s++;

	return dst;
  80104f:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801052:	c9                   	leave  
  801053:	c3                   	ret    

00801054 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801054:	55                   	push   %ebp
  801055:	89 e5                	mov    %esp,%ebp
  801057:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  80105a:	8b 45 08             	mov    0x8(%ebp),%eax
  80105d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  801060:	8b 45 0c             	mov    0xc(%ebp),%eax
  801063:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  801066:	eb 2a                	jmp    801092 <memcmp+0x3e>
		if (*s1 != *s2)
  801068:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80106b:	8a 10                	mov    (%eax),%dl
  80106d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801070:	8a 00                	mov    (%eax),%al
  801072:	38 c2                	cmp    %al,%dl
  801074:	74 16                	je     80108c <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  801076:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801079:	8a 00                	mov    (%eax),%al
  80107b:	0f b6 d0             	movzbl %al,%edx
  80107e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801081:	8a 00                	mov    (%eax),%al
  801083:	0f b6 c0             	movzbl %al,%eax
  801086:	29 c2                	sub    %eax,%edx
  801088:	89 d0                	mov    %edx,%eax
  80108a:	eb 18                	jmp    8010a4 <memcmp+0x50>
		s1++, s2++;
  80108c:	ff 45 fc             	incl   -0x4(%ebp)
  80108f:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801092:	8b 45 10             	mov    0x10(%ebp),%eax
  801095:	8d 50 ff             	lea    -0x1(%eax),%edx
  801098:	89 55 10             	mov    %edx,0x10(%ebp)
  80109b:	85 c0                	test   %eax,%eax
  80109d:	75 c9                	jne    801068 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  80109f:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8010a4:	c9                   	leave  
  8010a5:	c3                   	ret    

008010a6 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  8010a6:	55                   	push   %ebp
  8010a7:	89 e5                	mov    %esp,%ebp
  8010a9:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  8010ac:	8b 55 08             	mov    0x8(%ebp),%edx
  8010af:	8b 45 10             	mov    0x10(%ebp),%eax
  8010b2:	01 d0                	add    %edx,%eax
  8010b4:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  8010b7:	eb 15                	jmp    8010ce <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  8010b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8010bc:	8a 00                	mov    (%eax),%al
  8010be:	0f b6 d0             	movzbl %al,%edx
  8010c1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010c4:	0f b6 c0             	movzbl %al,%eax
  8010c7:	39 c2                	cmp    %eax,%edx
  8010c9:	74 0d                	je     8010d8 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  8010cb:	ff 45 08             	incl   0x8(%ebp)
  8010ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8010d1:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8010d4:	72 e3                	jb     8010b9 <memfind+0x13>
  8010d6:	eb 01                	jmp    8010d9 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  8010d8:	90                   	nop
	return (void *) s;
  8010d9:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8010dc:	c9                   	leave  
  8010dd:	c3                   	ret    

008010de <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  8010de:	55                   	push   %ebp
  8010df:	89 e5                	mov    %esp,%ebp
  8010e1:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  8010e4:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  8010eb:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8010f2:	eb 03                	jmp    8010f7 <strtol+0x19>
		s++;
  8010f4:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8010f7:	8b 45 08             	mov    0x8(%ebp),%eax
  8010fa:	8a 00                	mov    (%eax),%al
  8010fc:	3c 20                	cmp    $0x20,%al
  8010fe:	74 f4                	je     8010f4 <strtol+0x16>
  801100:	8b 45 08             	mov    0x8(%ebp),%eax
  801103:	8a 00                	mov    (%eax),%al
  801105:	3c 09                	cmp    $0x9,%al
  801107:	74 eb                	je     8010f4 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801109:	8b 45 08             	mov    0x8(%ebp),%eax
  80110c:	8a 00                	mov    (%eax),%al
  80110e:	3c 2b                	cmp    $0x2b,%al
  801110:	75 05                	jne    801117 <strtol+0x39>
		s++;
  801112:	ff 45 08             	incl   0x8(%ebp)
  801115:	eb 13                	jmp    80112a <strtol+0x4c>
	else if (*s == '-')
  801117:	8b 45 08             	mov    0x8(%ebp),%eax
  80111a:	8a 00                	mov    (%eax),%al
  80111c:	3c 2d                	cmp    $0x2d,%al
  80111e:	75 0a                	jne    80112a <strtol+0x4c>
		s++, neg = 1;
  801120:	ff 45 08             	incl   0x8(%ebp)
  801123:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  80112a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80112e:	74 06                	je     801136 <strtol+0x58>
  801130:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801134:	75 20                	jne    801156 <strtol+0x78>
  801136:	8b 45 08             	mov    0x8(%ebp),%eax
  801139:	8a 00                	mov    (%eax),%al
  80113b:	3c 30                	cmp    $0x30,%al
  80113d:	75 17                	jne    801156 <strtol+0x78>
  80113f:	8b 45 08             	mov    0x8(%ebp),%eax
  801142:	40                   	inc    %eax
  801143:	8a 00                	mov    (%eax),%al
  801145:	3c 78                	cmp    $0x78,%al
  801147:	75 0d                	jne    801156 <strtol+0x78>
		s += 2, base = 16;
  801149:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  80114d:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801154:	eb 28                	jmp    80117e <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801156:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80115a:	75 15                	jne    801171 <strtol+0x93>
  80115c:	8b 45 08             	mov    0x8(%ebp),%eax
  80115f:	8a 00                	mov    (%eax),%al
  801161:	3c 30                	cmp    $0x30,%al
  801163:	75 0c                	jne    801171 <strtol+0x93>
		s++, base = 8;
  801165:	ff 45 08             	incl   0x8(%ebp)
  801168:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  80116f:	eb 0d                	jmp    80117e <strtol+0xa0>
	else if (base == 0)
  801171:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801175:	75 07                	jne    80117e <strtol+0xa0>
		base = 10;
  801177:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  80117e:	8b 45 08             	mov    0x8(%ebp),%eax
  801181:	8a 00                	mov    (%eax),%al
  801183:	3c 2f                	cmp    $0x2f,%al
  801185:	7e 19                	jle    8011a0 <strtol+0xc2>
  801187:	8b 45 08             	mov    0x8(%ebp),%eax
  80118a:	8a 00                	mov    (%eax),%al
  80118c:	3c 39                	cmp    $0x39,%al
  80118e:	7f 10                	jg     8011a0 <strtol+0xc2>
			dig = *s - '0';
  801190:	8b 45 08             	mov    0x8(%ebp),%eax
  801193:	8a 00                	mov    (%eax),%al
  801195:	0f be c0             	movsbl %al,%eax
  801198:	83 e8 30             	sub    $0x30,%eax
  80119b:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80119e:	eb 42                	jmp    8011e2 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  8011a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8011a3:	8a 00                	mov    (%eax),%al
  8011a5:	3c 60                	cmp    $0x60,%al
  8011a7:	7e 19                	jle    8011c2 <strtol+0xe4>
  8011a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ac:	8a 00                	mov    (%eax),%al
  8011ae:	3c 7a                	cmp    $0x7a,%al
  8011b0:	7f 10                	jg     8011c2 <strtol+0xe4>
			dig = *s - 'a' + 10;
  8011b2:	8b 45 08             	mov    0x8(%ebp),%eax
  8011b5:	8a 00                	mov    (%eax),%al
  8011b7:	0f be c0             	movsbl %al,%eax
  8011ba:	83 e8 57             	sub    $0x57,%eax
  8011bd:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8011c0:	eb 20                	jmp    8011e2 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  8011c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8011c5:	8a 00                	mov    (%eax),%al
  8011c7:	3c 40                	cmp    $0x40,%al
  8011c9:	7e 39                	jle    801204 <strtol+0x126>
  8011cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ce:	8a 00                	mov    (%eax),%al
  8011d0:	3c 5a                	cmp    $0x5a,%al
  8011d2:	7f 30                	jg     801204 <strtol+0x126>
			dig = *s - 'A' + 10;
  8011d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8011d7:	8a 00                	mov    (%eax),%al
  8011d9:	0f be c0             	movsbl %al,%eax
  8011dc:	83 e8 37             	sub    $0x37,%eax
  8011df:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  8011e2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8011e5:	3b 45 10             	cmp    0x10(%ebp),%eax
  8011e8:	7d 19                	jge    801203 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  8011ea:	ff 45 08             	incl   0x8(%ebp)
  8011ed:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011f0:	0f af 45 10          	imul   0x10(%ebp),%eax
  8011f4:	89 c2                	mov    %eax,%edx
  8011f6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8011f9:	01 d0                	add    %edx,%eax
  8011fb:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  8011fe:	e9 7b ff ff ff       	jmp    80117e <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801203:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801204:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801208:	74 08                	je     801212 <strtol+0x134>
		*endptr = (char *) s;
  80120a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80120d:	8b 55 08             	mov    0x8(%ebp),%edx
  801210:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801212:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801216:	74 07                	je     80121f <strtol+0x141>
  801218:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80121b:	f7 d8                	neg    %eax
  80121d:	eb 03                	jmp    801222 <strtol+0x144>
  80121f:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801222:	c9                   	leave  
  801223:	c3                   	ret    

00801224 <ltostr>:

void
ltostr(long value, char *str)
{
  801224:	55                   	push   %ebp
  801225:	89 e5                	mov    %esp,%ebp
  801227:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  80122a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801231:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801238:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80123c:	79 13                	jns    801251 <ltostr+0x2d>
	{
		neg = 1;
  80123e:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801245:	8b 45 0c             	mov    0xc(%ebp),%eax
  801248:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  80124b:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  80124e:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801251:	8b 45 08             	mov    0x8(%ebp),%eax
  801254:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801259:	99                   	cltd   
  80125a:	f7 f9                	idiv   %ecx
  80125c:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  80125f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801262:	8d 50 01             	lea    0x1(%eax),%edx
  801265:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801268:	89 c2                	mov    %eax,%edx
  80126a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80126d:	01 d0                	add    %edx,%eax
  80126f:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801272:	83 c2 30             	add    $0x30,%edx
  801275:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801277:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80127a:	b8 67 66 66 66       	mov    $0x66666667,%eax
  80127f:	f7 e9                	imul   %ecx
  801281:	c1 fa 02             	sar    $0x2,%edx
  801284:	89 c8                	mov    %ecx,%eax
  801286:	c1 f8 1f             	sar    $0x1f,%eax
  801289:	29 c2                	sub    %eax,%edx
  80128b:	89 d0                	mov    %edx,%eax
  80128d:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801290:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801294:	75 bb                	jne    801251 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801296:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  80129d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012a0:	48                   	dec    %eax
  8012a1:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  8012a4:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8012a8:	74 3d                	je     8012e7 <ltostr+0xc3>
		start = 1 ;
  8012aa:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8012b1:	eb 34                	jmp    8012e7 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8012b3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8012b6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012b9:	01 d0                	add    %edx,%eax
  8012bb:	8a 00                	mov    (%eax),%al
  8012bd:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8012c0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8012c3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012c6:	01 c2                	add    %eax,%edx
  8012c8:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8012cb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012ce:	01 c8                	add    %ecx,%eax
  8012d0:	8a 00                	mov    (%eax),%al
  8012d2:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  8012d4:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8012d7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012da:	01 c2                	add    %eax,%edx
  8012dc:	8a 45 eb             	mov    -0x15(%ebp),%al
  8012df:	88 02                	mov    %al,(%edx)
		start++ ;
  8012e1:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8012e4:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8012e7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8012ea:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8012ed:	7c c4                	jl     8012b3 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  8012ef:	8b 55 f8             	mov    -0x8(%ebp),%edx
  8012f2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012f5:	01 d0                	add    %edx,%eax
  8012f7:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  8012fa:	90                   	nop
  8012fb:	c9                   	leave  
  8012fc:	c3                   	ret    

008012fd <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  8012fd:	55                   	push   %ebp
  8012fe:	89 e5                	mov    %esp,%ebp
  801300:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801303:	ff 75 08             	pushl  0x8(%ebp)
  801306:	e8 c4 f9 ff ff       	call   800ccf <strlen>
  80130b:	83 c4 04             	add    $0x4,%esp
  80130e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801311:	ff 75 0c             	pushl  0xc(%ebp)
  801314:	e8 b6 f9 ff ff       	call   800ccf <strlen>
  801319:	83 c4 04             	add    $0x4,%esp
  80131c:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  80131f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801326:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80132d:	eb 17                	jmp    801346 <strcconcat+0x49>
		final[s] = str1[s] ;
  80132f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801332:	8b 45 10             	mov    0x10(%ebp),%eax
  801335:	01 c2                	add    %eax,%edx
  801337:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80133a:	8b 45 08             	mov    0x8(%ebp),%eax
  80133d:	01 c8                	add    %ecx,%eax
  80133f:	8a 00                	mov    (%eax),%al
  801341:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801343:	ff 45 fc             	incl   -0x4(%ebp)
  801346:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801349:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80134c:	7c e1                	jl     80132f <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  80134e:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801355:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  80135c:	eb 1f                	jmp    80137d <strcconcat+0x80>
		final[s++] = str2[i] ;
  80135e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801361:	8d 50 01             	lea    0x1(%eax),%edx
  801364:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801367:	89 c2                	mov    %eax,%edx
  801369:	8b 45 10             	mov    0x10(%ebp),%eax
  80136c:	01 c2                	add    %eax,%edx
  80136e:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801371:	8b 45 0c             	mov    0xc(%ebp),%eax
  801374:	01 c8                	add    %ecx,%eax
  801376:	8a 00                	mov    (%eax),%al
  801378:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  80137a:	ff 45 f8             	incl   -0x8(%ebp)
  80137d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801380:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801383:	7c d9                	jl     80135e <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801385:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801388:	8b 45 10             	mov    0x10(%ebp),%eax
  80138b:	01 d0                	add    %edx,%eax
  80138d:	c6 00 00             	movb   $0x0,(%eax)
}
  801390:	90                   	nop
  801391:	c9                   	leave  
  801392:	c3                   	ret    

00801393 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801393:	55                   	push   %ebp
  801394:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801396:	8b 45 14             	mov    0x14(%ebp),%eax
  801399:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  80139f:	8b 45 14             	mov    0x14(%ebp),%eax
  8013a2:	8b 00                	mov    (%eax),%eax
  8013a4:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8013ab:	8b 45 10             	mov    0x10(%ebp),%eax
  8013ae:	01 d0                	add    %edx,%eax
  8013b0:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8013b6:	eb 0c                	jmp    8013c4 <strsplit+0x31>
			*string++ = 0;
  8013b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8013bb:	8d 50 01             	lea    0x1(%eax),%edx
  8013be:	89 55 08             	mov    %edx,0x8(%ebp)
  8013c1:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8013c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8013c7:	8a 00                	mov    (%eax),%al
  8013c9:	84 c0                	test   %al,%al
  8013cb:	74 18                	je     8013e5 <strsplit+0x52>
  8013cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8013d0:	8a 00                	mov    (%eax),%al
  8013d2:	0f be c0             	movsbl %al,%eax
  8013d5:	50                   	push   %eax
  8013d6:	ff 75 0c             	pushl  0xc(%ebp)
  8013d9:	e8 83 fa ff ff       	call   800e61 <strchr>
  8013de:	83 c4 08             	add    $0x8,%esp
  8013e1:	85 c0                	test   %eax,%eax
  8013e3:	75 d3                	jne    8013b8 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  8013e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8013e8:	8a 00                	mov    (%eax),%al
  8013ea:	84 c0                	test   %al,%al
  8013ec:	74 5a                	je     801448 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  8013ee:	8b 45 14             	mov    0x14(%ebp),%eax
  8013f1:	8b 00                	mov    (%eax),%eax
  8013f3:	83 f8 0f             	cmp    $0xf,%eax
  8013f6:	75 07                	jne    8013ff <strsplit+0x6c>
		{
			return 0;
  8013f8:	b8 00 00 00 00       	mov    $0x0,%eax
  8013fd:	eb 66                	jmp    801465 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  8013ff:	8b 45 14             	mov    0x14(%ebp),%eax
  801402:	8b 00                	mov    (%eax),%eax
  801404:	8d 48 01             	lea    0x1(%eax),%ecx
  801407:	8b 55 14             	mov    0x14(%ebp),%edx
  80140a:	89 0a                	mov    %ecx,(%edx)
  80140c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801413:	8b 45 10             	mov    0x10(%ebp),%eax
  801416:	01 c2                	add    %eax,%edx
  801418:	8b 45 08             	mov    0x8(%ebp),%eax
  80141b:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  80141d:	eb 03                	jmp    801422 <strsplit+0x8f>
			string++;
  80141f:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801422:	8b 45 08             	mov    0x8(%ebp),%eax
  801425:	8a 00                	mov    (%eax),%al
  801427:	84 c0                	test   %al,%al
  801429:	74 8b                	je     8013b6 <strsplit+0x23>
  80142b:	8b 45 08             	mov    0x8(%ebp),%eax
  80142e:	8a 00                	mov    (%eax),%al
  801430:	0f be c0             	movsbl %al,%eax
  801433:	50                   	push   %eax
  801434:	ff 75 0c             	pushl  0xc(%ebp)
  801437:	e8 25 fa ff ff       	call   800e61 <strchr>
  80143c:	83 c4 08             	add    $0x8,%esp
  80143f:	85 c0                	test   %eax,%eax
  801441:	74 dc                	je     80141f <strsplit+0x8c>
			string++;
	}
  801443:	e9 6e ff ff ff       	jmp    8013b6 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801448:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801449:	8b 45 14             	mov    0x14(%ebp),%eax
  80144c:	8b 00                	mov    (%eax),%eax
  80144e:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801455:	8b 45 10             	mov    0x10(%ebp),%eax
  801458:	01 d0                	add    %edx,%eax
  80145a:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801460:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801465:	c9                   	leave  
  801466:	c3                   	ret    

00801467 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801467:	55                   	push   %ebp
  801468:	89 e5                	mov    %esp,%ebp
  80146a:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  80146d:	8b 45 08             	mov    0x8(%ebp),%eax
  801470:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801473:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80147a:	eb 4a                	jmp    8014c6 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  80147c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80147f:	8b 45 08             	mov    0x8(%ebp),%eax
  801482:	01 c2                	add    %eax,%edx
  801484:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801487:	8b 45 0c             	mov    0xc(%ebp),%eax
  80148a:	01 c8                	add    %ecx,%eax
  80148c:	8a 00                	mov    (%eax),%al
  80148e:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801490:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801493:	8b 45 0c             	mov    0xc(%ebp),%eax
  801496:	01 d0                	add    %edx,%eax
  801498:	8a 00                	mov    (%eax),%al
  80149a:	3c 40                	cmp    $0x40,%al
  80149c:	7e 25                	jle    8014c3 <str2lower+0x5c>
  80149e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014a1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014a4:	01 d0                	add    %edx,%eax
  8014a6:	8a 00                	mov    (%eax),%al
  8014a8:	3c 5a                	cmp    $0x5a,%al
  8014aa:	7f 17                	jg     8014c3 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8014ac:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014af:	8b 45 08             	mov    0x8(%ebp),%eax
  8014b2:	01 d0                	add    %edx,%eax
  8014b4:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8014b7:	8b 55 08             	mov    0x8(%ebp),%edx
  8014ba:	01 ca                	add    %ecx,%edx
  8014bc:	8a 12                	mov    (%edx),%dl
  8014be:	83 c2 20             	add    $0x20,%edx
  8014c1:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8014c3:	ff 45 fc             	incl   -0x4(%ebp)
  8014c6:	ff 75 0c             	pushl  0xc(%ebp)
  8014c9:	e8 01 f8 ff ff       	call   800ccf <strlen>
  8014ce:	83 c4 04             	add    $0x4,%esp
  8014d1:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8014d4:	7f a6                	jg     80147c <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  8014d6:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8014d9:	c9                   	leave  
  8014da:	c3                   	ret    

008014db <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8014db:	55                   	push   %ebp
  8014dc:	89 e5                	mov    %esp,%ebp
  8014de:	57                   	push   %edi
  8014df:	56                   	push   %esi
  8014e0:	53                   	push   %ebx
  8014e1:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8014e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8014e7:	8b 55 0c             	mov    0xc(%ebp),%edx
  8014ea:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8014ed:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8014f0:	8b 7d 18             	mov    0x18(%ebp),%edi
  8014f3:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8014f6:	cd 30                	int    $0x30
  8014f8:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8014fb:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8014fe:	83 c4 10             	add    $0x10,%esp
  801501:	5b                   	pop    %ebx
  801502:	5e                   	pop    %esi
  801503:	5f                   	pop    %edi
  801504:	5d                   	pop    %ebp
  801505:	c3                   	ret    

00801506 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801506:	55                   	push   %ebp
  801507:	89 e5                	mov    %esp,%ebp
  801509:	83 ec 04             	sub    $0x4,%esp
  80150c:	8b 45 10             	mov    0x10(%ebp),%eax
  80150f:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801512:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801515:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801519:	8b 45 08             	mov    0x8(%ebp),%eax
  80151c:	6a 00                	push   $0x0
  80151e:	51                   	push   %ecx
  80151f:	52                   	push   %edx
  801520:	ff 75 0c             	pushl  0xc(%ebp)
  801523:	50                   	push   %eax
  801524:	6a 00                	push   $0x0
  801526:	e8 b0 ff ff ff       	call   8014db <syscall>
  80152b:	83 c4 18             	add    $0x18,%esp
}
  80152e:	90                   	nop
  80152f:	c9                   	leave  
  801530:	c3                   	ret    

00801531 <sys_cgetc>:

int
sys_cgetc(void)
{
  801531:	55                   	push   %ebp
  801532:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801534:	6a 00                	push   $0x0
  801536:	6a 00                	push   $0x0
  801538:	6a 00                	push   $0x0
  80153a:	6a 00                	push   $0x0
  80153c:	6a 00                	push   $0x0
  80153e:	6a 02                	push   $0x2
  801540:	e8 96 ff ff ff       	call   8014db <syscall>
  801545:	83 c4 18             	add    $0x18,%esp
}
  801548:	c9                   	leave  
  801549:	c3                   	ret    

0080154a <sys_lock_cons>:

void sys_lock_cons(void)
{
  80154a:	55                   	push   %ebp
  80154b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  80154d:	6a 00                	push   $0x0
  80154f:	6a 00                	push   $0x0
  801551:	6a 00                	push   $0x0
  801553:	6a 00                	push   $0x0
  801555:	6a 00                	push   $0x0
  801557:	6a 03                	push   $0x3
  801559:	e8 7d ff ff ff       	call   8014db <syscall>
  80155e:	83 c4 18             	add    $0x18,%esp
}
  801561:	90                   	nop
  801562:	c9                   	leave  
  801563:	c3                   	ret    

00801564 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801564:	55                   	push   %ebp
  801565:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801567:	6a 00                	push   $0x0
  801569:	6a 00                	push   $0x0
  80156b:	6a 00                	push   $0x0
  80156d:	6a 00                	push   $0x0
  80156f:	6a 00                	push   $0x0
  801571:	6a 04                	push   $0x4
  801573:	e8 63 ff ff ff       	call   8014db <syscall>
  801578:	83 c4 18             	add    $0x18,%esp
}
  80157b:	90                   	nop
  80157c:	c9                   	leave  
  80157d:	c3                   	ret    

0080157e <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  80157e:	55                   	push   %ebp
  80157f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801581:	8b 55 0c             	mov    0xc(%ebp),%edx
  801584:	8b 45 08             	mov    0x8(%ebp),%eax
  801587:	6a 00                	push   $0x0
  801589:	6a 00                	push   $0x0
  80158b:	6a 00                	push   $0x0
  80158d:	52                   	push   %edx
  80158e:	50                   	push   %eax
  80158f:	6a 08                	push   $0x8
  801591:	e8 45 ff ff ff       	call   8014db <syscall>
  801596:	83 c4 18             	add    $0x18,%esp
}
  801599:	c9                   	leave  
  80159a:	c3                   	ret    

0080159b <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  80159b:	55                   	push   %ebp
  80159c:	89 e5                	mov    %esp,%ebp
  80159e:	56                   	push   %esi
  80159f:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8015a0:	8b 75 18             	mov    0x18(%ebp),%esi
  8015a3:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8015a6:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8015a9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8015ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8015af:	56                   	push   %esi
  8015b0:	53                   	push   %ebx
  8015b1:	51                   	push   %ecx
  8015b2:	52                   	push   %edx
  8015b3:	50                   	push   %eax
  8015b4:	6a 09                	push   $0x9
  8015b6:	e8 20 ff ff ff       	call   8014db <syscall>
  8015bb:	83 c4 18             	add    $0x18,%esp
}
  8015be:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8015c1:	5b                   	pop    %ebx
  8015c2:	5e                   	pop    %esi
  8015c3:	5d                   	pop    %ebp
  8015c4:	c3                   	ret    

008015c5 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8015c5:	55                   	push   %ebp
  8015c6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8015c8:	6a 00                	push   $0x0
  8015ca:	6a 00                	push   $0x0
  8015cc:	6a 00                	push   $0x0
  8015ce:	6a 00                	push   $0x0
  8015d0:	ff 75 08             	pushl  0x8(%ebp)
  8015d3:	6a 0a                	push   $0xa
  8015d5:	e8 01 ff ff ff       	call   8014db <syscall>
  8015da:	83 c4 18             	add    $0x18,%esp
}
  8015dd:	c9                   	leave  
  8015de:	c3                   	ret    

008015df <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8015df:	55                   	push   %ebp
  8015e0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8015e2:	6a 00                	push   $0x0
  8015e4:	6a 00                	push   $0x0
  8015e6:	6a 00                	push   $0x0
  8015e8:	ff 75 0c             	pushl  0xc(%ebp)
  8015eb:	ff 75 08             	pushl  0x8(%ebp)
  8015ee:	6a 0b                	push   $0xb
  8015f0:	e8 e6 fe ff ff       	call   8014db <syscall>
  8015f5:	83 c4 18             	add    $0x18,%esp
}
  8015f8:	c9                   	leave  
  8015f9:	c3                   	ret    

008015fa <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8015fa:	55                   	push   %ebp
  8015fb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8015fd:	6a 00                	push   $0x0
  8015ff:	6a 00                	push   $0x0
  801601:	6a 00                	push   $0x0
  801603:	6a 00                	push   $0x0
  801605:	6a 00                	push   $0x0
  801607:	6a 0c                	push   $0xc
  801609:	e8 cd fe ff ff       	call   8014db <syscall>
  80160e:	83 c4 18             	add    $0x18,%esp
}
  801611:	c9                   	leave  
  801612:	c3                   	ret    

00801613 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801613:	55                   	push   %ebp
  801614:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801616:	6a 00                	push   $0x0
  801618:	6a 00                	push   $0x0
  80161a:	6a 00                	push   $0x0
  80161c:	6a 00                	push   $0x0
  80161e:	6a 00                	push   $0x0
  801620:	6a 0d                	push   $0xd
  801622:	e8 b4 fe ff ff       	call   8014db <syscall>
  801627:	83 c4 18             	add    $0x18,%esp
}
  80162a:	c9                   	leave  
  80162b:	c3                   	ret    

0080162c <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  80162c:	55                   	push   %ebp
  80162d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  80162f:	6a 00                	push   $0x0
  801631:	6a 00                	push   $0x0
  801633:	6a 00                	push   $0x0
  801635:	6a 00                	push   $0x0
  801637:	6a 00                	push   $0x0
  801639:	6a 0e                	push   $0xe
  80163b:	e8 9b fe ff ff       	call   8014db <syscall>
  801640:	83 c4 18             	add    $0x18,%esp
}
  801643:	c9                   	leave  
  801644:	c3                   	ret    

00801645 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801645:	55                   	push   %ebp
  801646:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801648:	6a 00                	push   $0x0
  80164a:	6a 00                	push   $0x0
  80164c:	6a 00                	push   $0x0
  80164e:	6a 00                	push   $0x0
  801650:	6a 00                	push   $0x0
  801652:	6a 0f                	push   $0xf
  801654:	e8 82 fe ff ff       	call   8014db <syscall>
  801659:	83 c4 18             	add    $0x18,%esp
}
  80165c:	c9                   	leave  
  80165d:	c3                   	ret    

0080165e <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  80165e:	55                   	push   %ebp
  80165f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801661:	6a 00                	push   $0x0
  801663:	6a 00                	push   $0x0
  801665:	6a 00                	push   $0x0
  801667:	6a 00                	push   $0x0
  801669:	ff 75 08             	pushl  0x8(%ebp)
  80166c:	6a 10                	push   $0x10
  80166e:	e8 68 fe ff ff       	call   8014db <syscall>
  801673:	83 c4 18             	add    $0x18,%esp
}
  801676:	c9                   	leave  
  801677:	c3                   	ret    

00801678 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801678:	55                   	push   %ebp
  801679:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  80167b:	6a 00                	push   $0x0
  80167d:	6a 00                	push   $0x0
  80167f:	6a 00                	push   $0x0
  801681:	6a 00                	push   $0x0
  801683:	6a 00                	push   $0x0
  801685:	6a 11                	push   $0x11
  801687:	e8 4f fe ff ff       	call   8014db <syscall>
  80168c:	83 c4 18             	add    $0x18,%esp
}
  80168f:	90                   	nop
  801690:	c9                   	leave  
  801691:	c3                   	ret    

00801692 <sys_cputc>:

void
sys_cputc(const char c)
{
  801692:	55                   	push   %ebp
  801693:	89 e5                	mov    %esp,%ebp
  801695:	83 ec 04             	sub    $0x4,%esp
  801698:	8b 45 08             	mov    0x8(%ebp),%eax
  80169b:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  80169e:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8016a2:	6a 00                	push   $0x0
  8016a4:	6a 00                	push   $0x0
  8016a6:	6a 00                	push   $0x0
  8016a8:	6a 00                	push   $0x0
  8016aa:	50                   	push   %eax
  8016ab:	6a 01                	push   $0x1
  8016ad:	e8 29 fe ff ff       	call   8014db <syscall>
  8016b2:	83 c4 18             	add    $0x18,%esp
}
  8016b5:	90                   	nop
  8016b6:	c9                   	leave  
  8016b7:	c3                   	ret    

008016b8 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8016b8:	55                   	push   %ebp
  8016b9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8016bb:	6a 00                	push   $0x0
  8016bd:	6a 00                	push   $0x0
  8016bf:	6a 00                	push   $0x0
  8016c1:	6a 00                	push   $0x0
  8016c3:	6a 00                	push   $0x0
  8016c5:	6a 14                	push   $0x14
  8016c7:	e8 0f fe ff ff       	call   8014db <syscall>
  8016cc:	83 c4 18             	add    $0x18,%esp
}
  8016cf:	90                   	nop
  8016d0:	c9                   	leave  
  8016d1:	c3                   	ret    

008016d2 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8016d2:	55                   	push   %ebp
  8016d3:	89 e5                	mov    %esp,%ebp
  8016d5:	83 ec 04             	sub    $0x4,%esp
  8016d8:	8b 45 10             	mov    0x10(%ebp),%eax
  8016db:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8016de:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8016e1:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8016e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8016e8:	6a 00                	push   $0x0
  8016ea:	51                   	push   %ecx
  8016eb:	52                   	push   %edx
  8016ec:	ff 75 0c             	pushl  0xc(%ebp)
  8016ef:	50                   	push   %eax
  8016f0:	6a 15                	push   $0x15
  8016f2:	e8 e4 fd ff ff       	call   8014db <syscall>
  8016f7:	83 c4 18             	add    $0x18,%esp
}
  8016fa:	c9                   	leave  
  8016fb:	c3                   	ret    

008016fc <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8016fc:	55                   	push   %ebp
  8016fd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8016ff:	8b 55 10             	mov    0x10(%ebp),%edx
  801702:	8b 45 0c             	mov    0xc(%ebp),%eax
  801705:	6a 00                	push   $0x0
  801707:	6a 00                	push   $0x0
  801709:	52                   	push   %edx
  80170a:	50                   	push   %eax
  80170b:	ff 75 08             	pushl  0x8(%ebp)
  80170e:	6a 16                	push   $0x16
  801710:	e8 c6 fd ff ff       	call   8014db <syscall>
  801715:	83 c4 18             	add    $0x18,%esp
}
  801718:	c9                   	leave  
  801719:	c3                   	ret    

0080171a <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  80171a:	55                   	push   %ebp
  80171b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80171d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801720:	8b 45 08             	mov    0x8(%ebp),%eax
  801723:	6a 00                	push   $0x0
  801725:	6a 00                	push   $0x0
  801727:	6a 00                	push   $0x0
  801729:	52                   	push   %edx
  80172a:	50                   	push   %eax
  80172b:	6a 17                	push   $0x17
  80172d:	e8 a9 fd ff ff       	call   8014db <syscall>
  801732:	83 c4 18             	add    $0x18,%esp
}
  801735:	c9                   	leave  
  801736:	c3                   	ret    

00801737 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801737:	55                   	push   %ebp
  801738:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80173a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80173d:	8b 45 08             	mov    0x8(%ebp),%eax
  801740:	6a 00                	push   $0x0
  801742:	6a 00                	push   $0x0
  801744:	6a 00                	push   $0x0
  801746:	52                   	push   %edx
  801747:	50                   	push   %eax
  801748:	6a 18                	push   $0x18
  80174a:	e8 8c fd ff ff       	call   8014db <syscall>
  80174f:	83 c4 18             	add    $0x18,%esp
}
  801752:	c9                   	leave  
  801753:	c3                   	ret    

00801754 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801754:	55                   	push   %ebp
  801755:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801757:	8b 45 08             	mov    0x8(%ebp),%eax
  80175a:	6a 00                	push   $0x0
  80175c:	ff 75 14             	pushl  0x14(%ebp)
  80175f:	ff 75 10             	pushl  0x10(%ebp)
  801762:	ff 75 0c             	pushl  0xc(%ebp)
  801765:	50                   	push   %eax
  801766:	6a 19                	push   $0x19
  801768:	e8 6e fd ff ff       	call   8014db <syscall>
  80176d:	83 c4 18             	add    $0x18,%esp
}
  801770:	c9                   	leave  
  801771:	c3                   	ret    

00801772 <sys_run_env>:

void sys_run_env(int32 envId)
{
  801772:	55                   	push   %ebp
  801773:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801775:	8b 45 08             	mov    0x8(%ebp),%eax
  801778:	6a 00                	push   $0x0
  80177a:	6a 00                	push   $0x0
  80177c:	6a 00                	push   $0x0
  80177e:	6a 00                	push   $0x0
  801780:	50                   	push   %eax
  801781:	6a 1a                	push   $0x1a
  801783:	e8 53 fd ff ff       	call   8014db <syscall>
  801788:	83 c4 18             	add    $0x18,%esp
}
  80178b:	90                   	nop
  80178c:	c9                   	leave  
  80178d:	c3                   	ret    

0080178e <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  80178e:	55                   	push   %ebp
  80178f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801791:	8b 45 08             	mov    0x8(%ebp),%eax
  801794:	6a 00                	push   $0x0
  801796:	6a 00                	push   $0x0
  801798:	6a 00                	push   $0x0
  80179a:	6a 00                	push   $0x0
  80179c:	50                   	push   %eax
  80179d:	6a 1b                	push   $0x1b
  80179f:	e8 37 fd ff ff       	call   8014db <syscall>
  8017a4:	83 c4 18             	add    $0x18,%esp
}
  8017a7:	c9                   	leave  
  8017a8:	c3                   	ret    

008017a9 <sys_getenvid>:

int32 sys_getenvid(void)
{
  8017a9:	55                   	push   %ebp
  8017aa:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8017ac:	6a 00                	push   $0x0
  8017ae:	6a 00                	push   $0x0
  8017b0:	6a 00                	push   $0x0
  8017b2:	6a 00                	push   $0x0
  8017b4:	6a 00                	push   $0x0
  8017b6:	6a 05                	push   $0x5
  8017b8:	e8 1e fd ff ff       	call   8014db <syscall>
  8017bd:	83 c4 18             	add    $0x18,%esp
}
  8017c0:	c9                   	leave  
  8017c1:	c3                   	ret    

008017c2 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8017c2:	55                   	push   %ebp
  8017c3:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8017c5:	6a 00                	push   $0x0
  8017c7:	6a 00                	push   $0x0
  8017c9:	6a 00                	push   $0x0
  8017cb:	6a 00                	push   $0x0
  8017cd:	6a 00                	push   $0x0
  8017cf:	6a 06                	push   $0x6
  8017d1:	e8 05 fd ff ff       	call   8014db <syscall>
  8017d6:	83 c4 18             	add    $0x18,%esp
}
  8017d9:	c9                   	leave  
  8017da:	c3                   	ret    

008017db <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8017db:	55                   	push   %ebp
  8017dc:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8017de:	6a 00                	push   $0x0
  8017e0:	6a 00                	push   $0x0
  8017e2:	6a 00                	push   $0x0
  8017e4:	6a 00                	push   $0x0
  8017e6:	6a 00                	push   $0x0
  8017e8:	6a 07                	push   $0x7
  8017ea:	e8 ec fc ff ff       	call   8014db <syscall>
  8017ef:	83 c4 18             	add    $0x18,%esp
}
  8017f2:	c9                   	leave  
  8017f3:	c3                   	ret    

008017f4 <sys_exit_env>:


void sys_exit_env(void)
{
  8017f4:	55                   	push   %ebp
  8017f5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8017f7:	6a 00                	push   $0x0
  8017f9:	6a 00                	push   $0x0
  8017fb:	6a 00                	push   $0x0
  8017fd:	6a 00                	push   $0x0
  8017ff:	6a 00                	push   $0x0
  801801:	6a 1c                	push   $0x1c
  801803:	e8 d3 fc ff ff       	call   8014db <syscall>
  801808:	83 c4 18             	add    $0x18,%esp
}
  80180b:	90                   	nop
  80180c:	c9                   	leave  
  80180d:	c3                   	ret    

0080180e <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  80180e:	55                   	push   %ebp
  80180f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801811:	6a 00                	push   $0x0
  801813:	6a 00                	push   $0x0
  801815:	ff 75 10             	pushl  0x10(%ebp)
  801818:	ff 75 0c             	pushl  0xc(%ebp)
  80181b:	ff 75 08             	pushl  0x8(%ebp)
  80181e:	6a 13                	push   $0x13
  801820:	e8 b6 fc ff ff       	call   8014db <syscall>
  801825:	83 c4 18             	add    $0x18,%esp
	return ;
  801828:	90                   	nop
}
  801829:	c9                   	leave  
  80182a:	c3                   	ret    

0080182b <sys_rcr2>:
uint32 sys_rcr2()
{
  80182b:	55                   	push   %ebp
  80182c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  80182e:	6a 00                	push   $0x0
  801830:	6a 00                	push   $0x0
  801832:	6a 00                	push   $0x0
  801834:	6a 00                	push   $0x0
  801836:	6a 00                	push   $0x0
  801838:	6a 1e                	push   $0x1e
  80183a:	e8 9c fc ff ff       	call   8014db <syscall>
  80183f:	83 c4 18             	add    $0x18,%esp
}
  801842:	c9                   	leave  
  801843:	c3                   	ret    

00801844 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801844:	55                   	push   %ebp
  801845:	89 e5                	mov    %esp,%ebp
  801847:	83 ec 04             	sub    $0x4,%esp
  80184a:	8b 45 08             	mov    0x8(%ebp),%eax
  80184d:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801850:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801854:	6a 00                	push   $0x0
  801856:	6a 00                	push   $0x0
  801858:	6a 00                	push   $0x0
  80185a:	6a 00                	push   $0x0
  80185c:	50                   	push   %eax
  80185d:	6a 1f                	push   $0x1f
  80185f:	e8 77 fc ff ff       	call   8014db <syscall>
  801864:	83 c4 18             	add    $0x18,%esp
	return ;
  801867:	90                   	nop
}
  801868:	c9                   	leave  
  801869:	c3                   	ret    

0080186a <rsttst>:
void rsttst()
{
  80186a:	55                   	push   %ebp
  80186b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  80186d:	6a 00                	push   $0x0
  80186f:	6a 00                	push   $0x0
  801871:	6a 00                	push   $0x0
  801873:	6a 00                	push   $0x0
  801875:	6a 00                	push   $0x0
  801877:	6a 21                	push   $0x21
  801879:	e8 5d fc ff ff       	call   8014db <syscall>
  80187e:	83 c4 18             	add    $0x18,%esp
	return ;
  801881:	90                   	nop
}
  801882:	c9                   	leave  
  801883:	c3                   	ret    

00801884 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801884:	55                   	push   %ebp
  801885:	89 e5                	mov    %esp,%ebp
  801887:	83 ec 04             	sub    $0x4,%esp
  80188a:	8b 45 14             	mov    0x14(%ebp),%eax
  80188d:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801890:	8b 55 18             	mov    0x18(%ebp),%edx
  801893:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801897:	52                   	push   %edx
  801898:	50                   	push   %eax
  801899:	ff 75 10             	pushl  0x10(%ebp)
  80189c:	ff 75 0c             	pushl  0xc(%ebp)
  80189f:	ff 75 08             	pushl  0x8(%ebp)
  8018a2:	6a 20                	push   $0x20
  8018a4:	e8 32 fc ff ff       	call   8014db <syscall>
  8018a9:	83 c4 18             	add    $0x18,%esp
	return ;
  8018ac:	90                   	nop
}
  8018ad:	c9                   	leave  
  8018ae:	c3                   	ret    

008018af <chktst>:
void chktst(uint32 n)
{
  8018af:	55                   	push   %ebp
  8018b0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8018b2:	6a 00                	push   $0x0
  8018b4:	6a 00                	push   $0x0
  8018b6:	6a 00                	push   $0x0
  8018b8:	6a 00                	push   $0x0
  8018ba:	ff 75 08             	pushl  0x8(%ebp)
  8018bd:	6a 22                	push   $0x22
  8018bf:	e8 17 fc ff ff       	call   8014db <syscall>
  8018c4:	83 c4 18             	add    $0x18,%esp
	return ;
  8018c7:	90                   	nop
}
  8018c8:	c9                   	leave  
  8018c9:	c3                   	ret    

008018ca <inctst>:

void inctst()
{
  8018ca:	55                   	push   %ebp
  8018cb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  8018cd:	6a 00                	push   $0x0
  8018cf:	6a 00                	push   $0x0
  8018d1:	6a 00                	push   $0x0
  8018d3:	6a 00                	push   $0x0
  8018d5:	6a 00                	push   $0x0
  8018d7:	6a 23                	push   $0x23
  8018d9:	e8 fd fb ff ff       	call   8014db <syscall>
  8018de:	83 c4 18             	add    $0x18,%esp
	return ;
  8018e1:	90                   	nop
}
  8018e2:	c9                   	leave  
  8018e3:	c3                   	ret    

008018e4 <gettst>:
uint32 gettst()
{
  8018e4:	55                   	push   %ebp
  8018e5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  8018e7:	6a 00                	push   $0x0
  8018e9:	6a 00                	push   $0x0
  8018eb:	6a 00                	push   $0x0
  8018ed:	6a 00                	push   $0x0
  8018ef:	6a 00                	push   $0x0
  8018f1:	6a 24                	push   $0x24
  8018f3:	e8 e3 fb ff ff       	call   8014db <syscall>
  8018f8:	83 c4 18             	add    $0x18,%esp
}
  8018fb:	c9                   	leave  
  8018fc:	c3                   	ret    

008018fd <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  8018fd:	55                   	push   %ebp
  8018fe:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801900:	6a 00                	push   $0x0
  801902:	6a 00                	push   $0x0
  801904:	6a 00                	push   $0x0
  801906:	6a 00                	push   $0x0
  801908:	6a 00                	push   $0x0
  80190a:	6a 25                	push   $0x25
  80190c:	e8 ca fb ff ff       	call   8014db <syscall>
  801911:	83 c4 18             	add    $0x18,%esp
  801914:	a3 48 30 80 00       	mov    %eax,0x803048
	return uheapPlaceStrategy ;
  801919:	a1 48 30 80 00       	mov    0x803048,%eax
}
  80191e:	c9                   	leave  
  80191f:	c3                   	ret    

00801920 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801920:	55                   	push   %ebp
  801921:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801923:	8b 45 08             	mov    0x8(%ebp),%eax
  801926:	a3 48 30 80 00       	mov    %eax,0x803048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  80192b:	6a 00                	push   $0x0
  80192d:	6a 00                	push   $0x0
  80192f:	6a 00                	push   $0x0
  801931:	6a 00                	push   $0x0
  801933:	ff 75 08             	pushl  0x8(%ebp)
  801936:	6a 26                	push   $0x26
  801938:	e8 9e fb ff ff       	call   8014db <syscall>
  80193d:	83 c4 18             	add    $0x18,%esp
	return ;
  801940:	90                   	nop
}
  801941:	c9                   	leave  
  801942:	c3                   	ret    

00801943 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801943:	55                   	push   %ebp
  801944:	89 e5                	mov    %esp,%ebp
  801946:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801947:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80194a:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80194d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801950:	8b 45 08             	mov    0x8(%ebp),%eax
  801953:	6a 00                	push   $0x0
  801955:	53                   	push   %ebx
  801956:	51                   	push   %ecx
  801957:	52                   	push   %edx
  801958:	50                   	push   %eax
  801959:	6a 27                	push   $0x27
  80195b:	e8 7b fb ff ff       	call   8014db <syscall>
  801960:	83 c4 18             	add    $0x18,%esp
}
  801963:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801966:	c9                   	leave  
  801967:	c3                   	ret    

00801968 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801968:	55                   	push   %ebp
  801969:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  80196b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80196e:	8b 45 08             	mov    0x8(%ebp),%eax
  801971:	6a 00                	push   $0x0
  801973:	6a 00                	push   $0x0
  801975:	6a 00                	push   $0x0
  801977:	52                   	push   %edx
  801978:	50                   	push   %eax
  801979:	6a 28                	push   $0x28
  80197b:	e8 5b fb ff ff       	call   8014db <syscall>
  801980:	83 c4 18             	add    $0x18,%esp
}
  801983:	c9                   	leave  
  801984:	c3                   	ret    

00801985 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801985:	55                   	push   %ebp
  801986:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801988:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80198b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80198e:	8b 45 08             	mov    0x8(%ebp),%eax
  801991:	6a 00                	push   $0x0
  801993:	51                   	push   %ecx
  801994:	ff 75 10             	pushl  0x10(%ebp)
  801997:	52                   	push   %edx
  801998:	50                   	push   %eax
  801999:	6a 29                	push   $0x29
  80199b:	e8 3b fb ff ff       	call   8014db <syscall>
  8019a0:	83 c4 18             	add    $0x18,%esp
}
  8019a3:	c9                   	leave  
  8019a4:	c3                   	ret    

008019a5 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8019a5:	55                   	push   %ebp
  8019a6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8019a8:	6a 00                	push   $0x0
  8019aa:	6a 00                	push   $0x0
  8019ac:	ff 75 10             	pushl  0x10(%ebp)
  8019af:	ff 75 0c             	pushl  0xc(%ebp)
  8019b2:	ff 75 08             	pushl  0x8(%ebp)
  8019b5:	6a 12                	push   $0x12
  8019b7:	e8 1f fb ff ff       	call   8014db <syscall>
  8019bc:	83 c4 18             	add    $0x18,%esp
	return ;
  8019bf:	90                   	nop
}
  8019c0:	c9                   	leave  
  8019c1:	c3                   	ret    

008019c2 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  8019c2:	55                   	push   %ebp
  8019c3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  8019c5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8019c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8019cb:	6a 00                	push   $0x0
  8019cd:	6a 00                	push   $0x0
  8019cf:	6a 00                	push   $0x0
  8019d1:	52                   	push   %edx
  8019d2:	50                   	push   %eax
  8019d3:	6a 2a                	push   $0x2a
  8019d5:	e8 01 fb ff ff       	call   8014db <syscall>
  8019da:	83 c4 18             	add    $0x18,%esp
	return;
  8019dd:	90                   	nop
}
  8019de:	c9                   	leave  
  8019df:	c3                   	ret    

008019e0 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  8019e0:	55                   	push   %ebp
  8019e1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  8019e3:	6a 00                	push   $0x0
  8019e5:	6a 00                	push   $0x0
  8019e7:	6a 00                	push   $0x0
  8019e9:	6a 00                	push   $0x0
  8019eb:	6a 00                	push   $0x0
  8019ed:	6a 2b                	push   $0x2b
  8019ef:	e8 e7 fa ff ff       	call   8014db <syscall>
  8019f4:	83 c4 18             	add    $0x18,%esp
}
  8019f7:	c9                   	leave  
  8019f8:	c3                   	ret    

008019f9 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  8019f9:	55                   	push   %ebp
  8019fa:	89 e5                	mov    %esp,%ebp
  8019fc:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  8019ff:	83 ec 04             	sub    $0x4,%esp
  801a02:	68 a8 24 80 00       	push   $0x8024a8
  801a07:	68 0a 01 00 00       	push   $0x10a
  801a0c:	68 b8 24 80 00       	push   $0x8024b8
  801a11:	e8 12 e9 ff ff       	call   800328 <_panic>

00801a16 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801a16:	55                   	push   %ebp
  801a17:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801a19:	6a 00                	push   $0x0
  801a1b:	6a 00                	push   $0x0
  801a1d:	6a 00                	push   $0x0
  801a1f:	ff 75 0c             	pushl  0xc(%ebp)
  801a22:	ff 75 08             	pushl  0x8(%ebp)
  801a25:	6a 33                	push   $0x33
  801a27:	e8 af fa ff ff       	call   8014db <syscall>
  801a2c:	83 c4 18             	add    $0x18,%esp
	return;
  801a2f:	90                   	nop
}
  801a30:	c9                   	leave  
  801a31:	c3                   	ret    

00801a32 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801a32:	55                   	push   %ebp
  801a33:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801a35:	6a 00                	push   $0x0
  801a37:	6a 00                	push   $0x0
  801a39:	6a 00                	push   $0x0
  801a3b:	ff 75 0c             	pushl  0xc(%ebp)
  801a3e:	ff 75 08             	pushl  0x8(%ebp)
  801a41:	6a 34                	push   $0x34
  801a43:	e8 93 fa ff ff       	call   8014db <syscall>
  801a48:	83 c4 18             	add    $0x18,%esp
	return ;
  801a4b:	90                   	nop
}
  801a4c:	c9                   	leave  
  801a4d:	c3                   	ret    
  801a4e:	66 90                	xchg   %ax,%ax

00801a50 <__udivdi3>:
  801a50:	55                   	push   %ebp
  801a51:	57                   	push   %edi
  801a52:	56                   	push   %esi
  801a53:	53                   	push   %ebx
  801a54:	83 ec 1c             	sub    $0x1c,%esp
  801a57:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801a5b:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801a5f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801a63:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801a67:	89 ca                	mov    %ecx,%edx
  801a69:	89 f8                	mov    %edi,%eax
  801a6b:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801a6f:	85 f6                	test   %esi,%esi
  801a71:	75 2d                	jne    801aa0 <__udivdi3+0x50>
  801a73:	39 cf                	cmp    %ecx,%edi
  801a75:	77 65                	ja     801adc <__udivdi3+0x8c>
  801a77:	89 fd                	mov    %edi,%ebp
  801a79:	85 ff                	test   %edi,%edi
  801a7b:	75 0b                	jne    801a88 <__udivdi3+0x38>
  801a7d:	b8 01 00 00 00       	mov    $0x1,%eax
  801a82:	31 d2                	xor    %edx,%edx
  801a84:	f7 f7                	div    %edi
  801a86:	89 c5                	mov    %eax,%ebp
  801a88:	31 d2                	xor    %edx,%edx
  801a8a:	89 c8                	mov    %ecx,%eax
  801a8c:	f7 f5                	div    %ebp
  801a8e:	89 c1                	mov    %eax,%ecx
  801a90:	89 d8                	mov    %ebx,%eax
  801a92:	f7 f5                	div    %ebp
  801a94:	89 cf                	mov    %ecx,%edi
  801a96:	89 fa                	mov    %edi,%edx
  801a98:	83 c4 1c             	add    $0x1c,%esp
  801a9b:	5b                   	pop    %ebx
  801a9c:	5e                   	pop    %esi
  801a9d:	5f                   	pop    %edi
  801a9e:	5d                   	pop    %ebp
  801a9f:	c3                   	ret    
  801aa0:	39 ce                	cmp    %ecx,%esi
  801aa2:	77 28                	ja     801acc <__udivdi3+0x7c>
  801aa4:	0f bd fe             	bsr    %esi,%edi
  801aa7:	83 f7 1f             	xor    $0x1f,%edi
  801aaa:	75 40                	jne    801aec <__udivdi3+0x9c>
  801aac:	39 ce                	cmp    %ecx,%esi
  801aae:	72 0a                	jb     801aba <__udivdi3+0x6a>
  801ab0:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801ab4:	0f 87 9e 00 00 00    	ja     801b58 <__udivdi3+0x108>
  801aba:	b8 01 00 00 00       	mov    $0x1,%eax
  801abf:	89 fa                	mov    %edi,%edx
  801ac1:	83 c4 1c             	add    $0x1c,%esp
  801ac4:	5b                   	pop    %ebx
  801ac5:	5e                   	pop    %esi
  801ac6:	5f                   	pop    %edi
  801ac7:	5d                   	pop    %ebp
  801ac8:	c3                   	ret    
  801ac9:	8d 76 00             	lea    0x0(%esi),%esi
  801acc:	31 ff                	xor    %edi,%edi
  801ace:	31 c0                	xor    %eax,%eax
  801ad0:	89 fa                	mov    %edi,%edx
  801ad2:	83 c4 1c             	add    $0x1c,%esp
  801ad5:	5b                   	pop    %ebx
  801ad6:	5e                   	pop    %esi
  801ad7:	5f                   	pop    %edi
  801ad8:	5d                   	pop    %ebp
  801ad9:	c3                   	ret    
  801ada:	66 90                	xchg   %ax,%ax
  801adc:	89 d8                	mov    %ebx,%eax
  801ade:	f7 f7                	div    %edi
  801ae0:	31 ff                	xor    %edi,%edi
  801ae2:	89 fa                	mov    %edi,%edx
  801ae4:	83 c4 1c             	add    $0x1c,%esp
  801ae7:	5b                   	pop    %ebx
  801ae8:	5e                   	pop    %esi
  801ae9:	5f                   	pop    %edi
  801aea:	5d                   	pop    %ebp
  801aeb:	c3                   	ret    
  801aec:	bd 20 00 00 00       	mov    $0x20,%ebp
  801af1:	89 eb                	mov    %ebp,%ebx
  801af3:	29 fb                	sub    %edi,%ebx
  801af5:	89 f9                	mov    %edi,%ecx
  801af7:	d3 e6                	shl    %cl,%esi
  801af9:	89 c5                	mov    %eax,%ebp
  801afb:	88 d9                	mov    %bl,%cl
  801afd:	d3 ed                	shr    %cl,%ebp
  801aff:	89 e9                	mov    %ebp,%ecx
  801b01:	09 f1                	or     %esi,%ecx
  801b03:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801b07:	89 f9                	mov    %edi,%ecx
  801b09:	d3 e0                	shl    %cl,%eax
  801b0b:	89 c5                	mov    %eax,%ebp
  801b0d:	89 d6                	mov    %edx,%esi
  801b0f:	88 d9                	mov    %bl,%cl
  801b11:	d3 ee                	shr    %cl,%esi
  801b13:	89 f9                	mov    %edi,%ecx
  801b15:	d3 e2                	shl    %cl,%edx
  801b17:	8b 44 24 08          	mov    0x8(%esp),%eax
  801b1b:	88 d9                	mov    %bl,%cl
  801b1d:	d3 e8                	shr    %cl,%eax
  801b1f:	09 c2                	or     %eax,%edx
  801b21:	89 d0                	mov    %edx,%eax
  801b23:	89 f2                	mov    %esi,%edx
  801b25:	f7 74 24 0c          	divl   0xc(%esp)
  801b29:	89 d6                	mov    %edx,%esi
  801b2b:	89 c3                	mov    %eax,%ebx
  801b2d:	f7 e5                	mul    %ebp
  801b2f:	39 d6                	cmp    %edx,%esi
  801b31:	72 19                	jb     801b4c <__udivdi3+0xfc>
  801b33:	74 0b                	je     801b40 <__udivdi3+0xf0>
  801b35:	89 d8                	mov    %ebx,%eax
  801b37:	31 ff                	xor    %edi,%edi
  801b39:	e9 58 ff ff ff       	jmp    801a96 <__udivdi3+0x46>
  801b3e:	66 90                	xchg   %ax,%ax
  801b40:	8b 54 24 08          	mov    0x8(%esp),%edx
  801b44:	89 f9                	mov    %edi,%ecx
  801b46:	d3 e2                	shl    %cl,%edx
  801b48:	39 c2                	cmp    %eax,%edx
  801b4a:	73 e9                	jae    801b35 <__udivdi3+0xe5>
  801b4c:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801b4f:	31 ff                	xor    %edi,%edi
  801b51:	e9 40 ff ff ff       	jmp    801a96 <__udivdi3+0x46>
  801b56:	66 90                	xchg   %ax,%ax
  801b58:	31 c0                	xor    %eax,%eax
  801b5a:	e9 37 ff ff ff       	jmp    801a96 <__udivdi3+0x46>
  801b5f:	90                   	nop

00801b60 <__umoddi3>:
  801b60:	55                   	push   %ebp
  801b61:	57                   	push   %edi
  801b62:	56                   	push   %esi
  801b63:	53                   	push   %ebx
  801b64:	83 ec 1c             	sub    $0x1c,%esp
  801b67:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801b6b:	8b 74 24 34          	mov    0x34(%esp),%esi
  801b6f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801b73:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801b77:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801b7b:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801b7f:	89 f3                	mov    %esi,%ebx
  801b81:	89 fa                	mov    %edi,%edx
  801b83:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801b87:	89 34 24             	mov    %esi,(%esp)
  801b8a:	85 c0                	test   %eax,%eax
  801b8c:	75 1a                	jne    801ba8 <__umoddi3+0x48>
  801b8e:	39 f7                	cmp    %esi,%edi
  801b90:	0f 86 a2 00 00 00    	jbe    801c38 <__umoddi3+0xd8>
  801b96:	89 c8                	mov    %ecx,%eax
  801b98:	89 f2                	mov    %esi,%edx
  801b9a:	f7 f7                	div    %edi
  801b9c:	89 d0                	mov    %edx,%eax
  801b9e:	31 d2                	xor    %edx,%edx
  801ba0:	83 c4 1c             	add    $0x1c,%esp
  801ba3:	5b                   	pop    %ebx
  801ba4:	5e                   	pop    %esi
  801ba5:	5f                   	pop    %edi
  801ba6:	5d                   	pop    %ebp
  801ba7:	c3                   	ret    
  801ba8:	39 f0                	cmp    %esi,%eax
  801baa:	0f 87 ac 00 00 00    	ja     801c5c <__umoddi3+0xfc>
  801bb0:	0f bd e8             	bsr    %eax,%ebp
  801bb3:	83 f5 1f             	xor    $0x1f,%ebp
  801bb6:	0f 84 ac 00 00 00    	je     801c68 <__umoddi3+0x108>
  801bbc:	bf 20 00 00 00       	mov    $0x20,%edi
  801bc1:	29 ef                	sub    %ebp,%edi
  801bc3:	89 fe                	mov    %edi,%esi
  801bc5:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801bc9:	89 e9                	mov    %ebp,%ecx
  801bcb:	d3 e0                	shl    %cl,%eax
  801bcd:	89 d7                	mov    %edx,%edi
  801bcf:	89 f1                	mov    %esi,%ecx
  801bd1:	d3 ef                	shr    %cl,%edi
  801bd3:	09 c7                	or     %eax,%edi
  801bd5:	89 e9                	mov    %ebp,%ecx
  801bd7:	d3 e2                	shl    %cl,%edx
  801bd9:	89 14 24             	mov    %edx,(%esp)
  801bdc:	89 d8                	mov    %ebx,%eax
  801bde:	d3 e0                	shl    %cl,%eax
  801be0:	89 c2                	mov    %eax,%edx
  801be2:	8b 44 24 08          	mov    0x8(%esp),%eax
  801be6:	d3 e0                	shl    %cl,%eax
  801be8:	89 44 24 04          	mov    %eax,0x4(%esp)
  801bec:	8b 44 24 08          	mov    0x8(%esp),%eax
  801bf0:	89 f1                	mov    %esi,%ecx
  801bf2:	d3 e8                	shr    %cl,%eax
  801bf4:	09 d0                	or     %edx,%eax
  801bf6:	d3 eb                	shr    %cl,%ebx
  801bf8:	89 da                	mov    %ebx,%edx
  801bfa:	f7 f7                	div    %edi
  801bfc:	89 d3                	mov    %edx,%ebx
  801bfe:	f7 24 24             	mull   (%esp)
  801c01:	89 c6                	mov    %eax,%esi
  801c03:	89 d1                	mov    %edx,%ecx
  801c05:	39 d3                	cmp    %edx,%ebx
  801c07:	0f 82 87 00 00 00    	jb     801c94 <__umoddi3+0x134>
  801c0d:	0f 84 91 00 00 00    	je     801ca4 <__umoddi3+0x144>
  801c13:	8b 54 24 04          	mov    0x4(%esp),%edx
  801c17:	29 f2                	sub    %esi,%edx
  801c19:	19 cb                	sbb    %ecx,%ebx
  801c1b:	89 d8                	mov    %ebx,%eax
  801c1d:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801c21:	d3 e0                	shl    %cl,%eax
  801c23:	89 e9                	mov    %ebp,%ecx
  801c25:	d3 ea                	shr    %cl,%edx
  801c27:	09 d0                	or     %edx,%eax
  801c29:	89 e9                	mov    %ebp,%ecx
  801c2b:	d3 eb                	shr    %cl,%ebx
  801c2d:	89 da                	mov    %ebx,%edx
  801c2f:	83 c4 1c             	add    $0x1c,%esp
  801c32:	5b                   	pop    %ebx
  801c33:	5e                   	pop    %esi
  801c34:	5f                   	pop    %edi
  801c35:	5d                   	pop    %ebp
  801c36:	c3                   	ret    
  801c37:	90                   	nop
  801c38:	89 fd                	mov    %edi,%ebp
  801c3a:	85 ff                	test   %edi,%edi
  801c3c:	75 0b                	jne    801c49 <__umoddi3+0xe9>
  801c3e:	b8 01 00 00 00       	mov    $0x1,%eax
  801c43:	31 d2                	xor    %edx,%edx
  801c45:	f7 f7                	div    %edi
  801c47:	89 c5                	mov    %eax,%ebp
  801c49:	89 f0                	mov    %esi,%eax
  801c4b:	31 d2                	xor    %edx,%edx
  801c4d:	f7 f5                	div    %ebp
  801c4f:	89 c8                	mov    %ecx,%eax
  801c51:	f7 f5                	div    %ebp
  801c53:	89 d0                	mov    %edx,%eax
  801c55:	e9 44 ff ff ff       	jmp    801b9e <__umoddi3+0x3e>
  801c5a:	66 90                	xchg   %ax,%ax
  801c5c:	89 c8                	mov    %ecx,%eax
  801c5e:	89 f2                	mov    %esi,%edx
  801c60:	83 c4 1c             	add    $0x1c,%esp
  801c63:	5b                   	pop    %ebx
  801c64:	5e                   	pop    %esi
  801c65:	5f                   	pop    %edi
  801c66:	5d                   	pop    %ebp
  801c67:	c3                   	ret    
  801c68:	3b 04 24             	cmp    (%esp),%eax
  801c6b:	72 06                	jb     801c73 <__umoddi3+0x113>
  801c6d:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801c71:	77 0f                	ja     801c82 <__umoddi3+0x122>
  801c73:	89 f2                	mov    %esi,%edx
  801c75:	29 f9                	sub    %edi,%ecx
  801c77:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801c7b:	89 14 24             	mov    %edx,(%esp)
  801c7e:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801c82:	8b 44 24 04          	mov    0x4(%esp),%eax
  801c86:	8b 14 24             	mov    (%esp),%edx
  801c89:	83 c4 1c             	add    $0x1c,%esp
  801c8c:	5b                   	pop    %ebx
  801c8d:	5e                   	pop    %esi
  801c8e:	5f                   	pop    %edi
  801c8f:	5d                   	pop    %ebp
  801c90:	c3                   	ret    
  801c91:	8d 76 00             	lea    0x0(%esi),%esi
  801c94:	2b 04 24             	sub    (%esp),%eax
  801c97:	19 fa                	sbb    %edi,%edx
  801c99:	89 d1                	mov    %edx,%ecx
  801c9b:	89 c6                	mov    %eax,%esi
  801c9d:	e9 71 ff ff ff       	jmp    801c13 <__umoddi3+0xb3>
  801ca2:	66 90                	xchg   %ax,%ax
  801ca4:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801ca8:	72 ea                	jb     801c94 <__umoddi3+0x134>
  801caa:	89 d9                	mov    %ebx,%ecx
  801cac:	e9 62 ff ff ff       	jmp    801c13 <__umoddi3+0xb3>
