
obj/user/sc_static_data_section:     file format elf32-i386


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
  800031:	e8 20 00 00 00       	call   800056 <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:

/// Adding array of 20000 integer on user data section
int arr[20000];

void _main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	83 ec 08             	sub    $0x8,%esp
	atomic_cprintf("user data section contains 20,000 integer\n");
  80003e:	83 ec 0c             	sub    $0xc,%esp
  800041:	68 60 1c 80 00       	push   $0x801c60
  800046:	e8 be 03 00 00       	call   800409 <atomic_cprintf>
  80004b:	83 c4 10             	add    $0x10,%esp
	inctst();
  80004e:	e8 18 16 00 00       	call   80166b <inctst>
	return;
  800053:	90                   	nop
}
  800054:	c9                   	leave  
  800055:	c3                   	ret    

00800056 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  800056:	55                   	push   %ebp
  800057:	89 e5                	mov    %esp,%ebp
  800059:	57                   	push   %edi
  80005a:	56                   	push   %esi
  80005b:	53                   	push   %ebx
  80005c:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  800062:	e8 fc 14 00 00       	call   801563 <sys_getenvindex>
  800067:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  80006a:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80006d:	89 d0                	mov    %edx,%eax
  80006f:	c1 e0 03             	shl    $0x3,%eax
  800072:	01 d0                	add    %edx,%eax
  800074:	c1 e0 07             	shl    $0x7,%eax
  800077:	01 d0                	add    %edx,%eax
  800079:	c1 e0 02             	shl    $0x2,%eax
  80007c:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800081:	a3 20 30 80 00       	mov    %eax,0x803020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800086:	a1 20 30 80 00       	mov    0x803020,%eax
  80008b:	8a 40 18             	mov    0x18(%eax),%al
  80008e:	84 c0                	test   %al,%al
  800090:	74 0d                	je     80009f <libmain+0x49>
		binaryname = myEnv->prog_name;
  800092:	a1 20 30 80 00       	mov    0x803020,%eax
  800097:	83 c0 18             	add    $0x18,%eax
  80009a:	a3 04 30 80 00       	mov    %eax,0x803004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  80009f:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8000a3:	7e 0a                	jle    8000af <libmain+0x59>
		binaryname = argv[0];
  8000a5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8000a8:	8b 00                	mov    (%eax),%eax
  8000aa:	a3 04 30 80 00       	mov    %eax,0x803004

	// call user main routine
	_main(argc, argv);
  8000af:	83 ec 08             	sub    $0x8,%esp
  8000b2:	ff 75 0c             	pushl  0xc(%ebp)
  8000b5:	ff 75 08             	pushl  0x8(%ebp)
  8000b8:	e8 7b ff ff ff       	call   800038 <_main>
  8000bd:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  8000c0:	a1 00 30 80 00       	mov    0x803000,%eax
  8000c5:	85 c0                	test   %eax,%eax
  8000c7:	0f 84 b8 01 00 00    	je     800285 <libmain+0x22f>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8000cd:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8000d3:	bb c8 1d 80 00       	mov    $0x801dc8,%ebx
  8000d8:	ba 0e 00 00 00       	mov    $0xe,%edx
  8000dd:	89 c7                	mov    %eax,%edi
  8000df:	89 de                	mov    %ebx,%esi
  8000e1:	89 d1                	mov    %edx,%ecx
  8000e3:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8000e5:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  8000eb:	b9 56 00 00 00       	mov    $0x56,%ecx
  8000f0:	b0 00                	mov    $0x0,%al
  8000f2:	89 d7                	mov    %edx,%edi
  8000f4:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  8000f6:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  8000fd:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800100:	83 ec 08             	sub    $0x8,%esp
  800103:	50                   	push   %eax
  800104:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80010a:	50                   	push   %eax
  80010b:	e8 53 16 00 00       	call   801763 <sys_utilities>
  800110:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800113:	e8 d3 11 00 00       	call   8012eb <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800118:	83 ec 0c             	sub    $0xc,%esp
  80011b:	68 a4 1c 80 00       	push   $0x801ca4
  800120:	e8 72 02 00 00       	call   800397 <cprintf>
  800125:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800128:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80012b:	85 c0                	test   %eax,%eax
  80012d:	74 58                	je     800187 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  80012f:	e8 4d 16 00 00       	call   801781 <sys_get_optimal_num_faults>
  800134:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800137:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80013d:	bb 2c 1e 80 00       	mov    $0x801e2c,%ebx
  800142:	ba 11 00 00 00       	mov    $0x11,%edx
  800147:	89 c7                	mov    %eax,%edi
  800149:	89 de                	mov    %ebx,%esi
  80014b:	89 d1                	mov    %edx,%ecx
  80014d:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80014f:	8d 55 85             	lea    -0x7b(%ebp),%edx
  800152:	b9 53 00 00 00       	mov    $0x53,%ecx
  800157:	b0 00                	mov    $0x0,%al
  800159:	89 d7                	mov    %edx,%edi
  80015b:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  80015d:	83 ec 08             	sub    $0x8,%esp
  800160:	ff 75 dc             	pushl  -0x24(%ebp)
  800163:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800169:	50                   	push   %eax
  80016a:	e8 f4 15 00 00       	call   801763 <sys_utilities>
  80016f:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800172:	83 ec 08             	sub    $0x8,%esp
  800175:	ff 75 dc             	pushl  -0x24(%ebp)
  800178:	68 cc 1c 80 00       	push   $0x801ccc
  80017d:	e8 15 02 00 00       	call   800397 <cprintf>
  800182:	83 c4 10             	add    $0x10,%esp
  800185:	eb 59                	jmp    8001e0 <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800187:	a1 20 30 80 00       	mov    0x803020,%eax
  80018c:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  800192:	a1 20 30 80 00       	mov    0x803020,%eax
  800197:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  80019d:	83 ec 04             	sub    $0x4,%esp
  8001a0:	52                   	push   %edx
  8001a1:	50                   	push   %eax
  8001a2:	68 f0 1c 80 00       	push   $0x801cf0
  8001a7:	e8 eb 01 00 00       	call   800397 <cprintf>
  8001ac:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8001af:	a1 20 30 80 00       	mov    0x803020,%eax
  8001b4:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  8001ba:	a1 20 30 80 00       	mov    0x803020,%eax
  8001bf:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  8001c5:	a1 20 30 80 00       	mov    0x803020,%eax
  8001ca:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  8001d0:	51                   	push   %ecx
  8001d1:	52                   	push   %edx
  8001d2:	50                   	push   %eax
  8001d3:	68 18 1d 80 00       	push   $0x801d18
  8001d8:	e8 ba 01 00 00       	call   800397 <cprintf>
  8001dd:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  8001e0:	a1 20 30 80 00       	mov    0x803020,%eax
  8001e5:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  8001eb:	83 ec 08             	sub    $0x8,%esp
  8001ee:	50                   	push   %eax
  8001ef:	68 70 1d 80 00       	push   $0x801d70
  8001f4:	e8 9e 01 00 00       	call   800397 <cprintf>
  8001f9:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  8001fc:	83 ec 0c             	sub    $0xc,%esp
  8001ff:	68 84 1d 80 00       	push   $0x801d84
  800204:	e8 8e 01 00 00       	call   800397 <cprintf>
  800209:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  80020c:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800213:	eb 29                	jmp    80023e <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800215:	a1 20 30 80 00       	mov    0x803020,%eax
  80021a:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80021d:	81 c2 74 04 00 00    	add    $0x474,%edx
  800223:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  800227:	83 ec 04             	sub    $0x4,%esp
  80022a:	50                   	push   %eax
  80022b:	ff 75 e4             	pushl  -0x1c(%ebp)
  80022e:	68 9b 1d 80 00       	push   $0x801d9b
  800233:	e8 5f 01 00 00       	call   800397 <cprintf>
  800238:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  80023b:	ff 45 e4             	incl   -0x1c(%ebp)
  80023e:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800242:	7e d1                	jle    800215 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800244:	83 ec 0c             	sub    $0xc,%esp
  800247:	68 aa 1d 80 00       	push   $0x801daa
  80024c:	e8 46 01 00 00       	call   800397 <cprintf>
  800251:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  800254:	a1 20 30 80 00       	mov    0x803020,%eax
  800259:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  80025f:	83 ec 08             	sub    $0x8,%esp
  800262:	50                   	push   %eax
  800263:	68 ae 1d 80 00       	push   $0x801dae
  800268:	e8 2a 01 00 00       	call   800397 <cprintf>
  80026d:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800270:	83 ec 0c             	sub    $0xc,%esp
  800273:	68 a4 1c 80 00       	push   $0x801ca4
  800278:	e8 1a 01 00 00       	call   800397 <cprintf>
  80027d:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800280:	e8 80 10 00 00       	call   801305 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800285:	e8 1f 00 00 00       	call   8002a9 <exit>
}
  80028a:	90                   	nop
  80028b:	8d 65 f4             	lea    -0xc(%ebp),%esp
  80028e:	5b                   	pop    %ebx
  80028f:	5e                   	pop    %esi
  800290:	5f                   	pop    %edi
  800291:	5d                   	pop    %ebp
  800292:	c3                   	ret    

00800293 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800293:	55                   	push   %ebp
  800294:	89 e5                	mov    %esp,%ebp
  800296:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800299:	83 ec 0c             	sub    $0xc,%esp
  80029c:	6a 00                	push   $0x0
  80029e:	e8 8c 12 00 00       	call   80152f <sys_destroy_env>
  8002a3:	83 c4 10             	add    $0x10,%esp
}
  8002a6:	90                   	nop
  8002a7:	c9                   	leave  
  8002a8:	c3                   	ret    

008002a9 <exit>:

void
exit(void)
{
  8002a9:	55                   	push   %ebp
  8002aa:	89 e5                	mov    %esp,%ebp
  8002ac:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8002af:	e8 e1 12 00 00       	call   801595 <sys_exit_env>
}
  8002b4:	90                   	nop
  8002b5:	c9                   	leave  
  8002b6:	c3                   	ret    

008002b7 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  8002b7:	55                   	push   %ebp
  8002b8:	89 e5                	mov    %esp,%ebp
  8002ba:	53                   	push   %ebx
  8002bb:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  8002be:	8b 45 0c             	mov    0xc(%ebp),%eax
  8002c1:	8b 00                	mov    (%eax),%eax
  8002c3:	8d 48 01             	lea    0x1(%eax),%ecx
  8002c6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8002c9:	89 0a                	mov    %ecx,(%edx)
  8002cb:	8b 55 08             	mov    0x8(%ebp),%edx
  8002ce:	88 d1                	mov    %dl,%cl
  8002d0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8002d3:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  8002d7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8002da:	8b 00                	mov    (%eax),%eax
  8002dc:	3d ff 00 00 00       	cmp    $0xff,%eax
  8002e1:	75 30                	jne    800313 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  8002e3:	8b 15 28 6a a1 00    	mov    0xa16a28,%edx
  8002e9:	a0 c0 68 81 00       	mov    0x8168c0,%al
  8002ee:	0f b6 c0             	movzbl %al,%eax
  8002f1:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8002f4:	8b 09                	mov    (%ecx),%ecx
  8002f6:	89 cb                	mov    %ecx,%ebx
  8002f8:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8002fb:	83 c1 08             	add    $0x8,%ecx
  8002fe:	52                   	push   %edx
  8002ff:	50                   	push   %eax
  800300:	53                   	push   %ebx
  800301:	51                   	push   %ecx
  800302:	e8 a0 0f 00 00       	call   8012a7 <sys_cputs>
  800307:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  80030a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80030d:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800313:	8b 45 0c             	mov    0xc(%ebp),%eax
  800316:	8b 40 04             	mov    0x4(%eax),%eax
  800319:	8d 50 01             	lea    0x1(%eax),%edx
  80031c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80031f:	89 50 04             	mov    %edx,0x4(%eax)
}
  800322:	90                   	nop
  800323:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800326:	c9                   	leave  
  800327:	c3                   	ret    

00800328 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800328:	55                   	push   %ebp
  800329:	89 e5                	mov    %esp,%ebp
  80032b:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800331:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800338:	00 00 00 
	b.cnt = 0;
  80033b:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800342:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800345:	ff 75 0c             	pushl  0xc(%ebp)
  800348:	ff 75 08             	pushl  0x8(%ebp)
  80034b:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800351:	50                   	push   %eax
  800352:	68 b7 02 80 00       	push   $0x8002b7
  800357:	e8 5a 02 00 00       	call   8005b6 <vprintfmt>
  80035c:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  80035f:	8b 15 28 6a a1 00    	mov    0xa16a28,%edx
  800365:	a0 c0 68 81 00       	mov    0x8168c0,%al
  80036a:	0f b6 c0             	movzbl %al,%eax
  80036d:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800373:	52                   	push   %edx
  800374:	50                   	push   %eax
  800375:	51                   	push   %ecx
  800376:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80037c:	83 c0 08             	add    $0x8,%eax
  80037f:	50                   	push   %eax
  800380:	e8 22 0f 00 00       	call   8012a7 <sys_cputs>
  800385:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800388:	c6 05 c0 68 81 00 00 	movb   $0x0,0x8168c0
	return b.cnt;
  80038f:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800395:	c9                   	leave  
  800396:	c3                   	ret    

00800397 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800397:	55                   	push   %ebp
  800398:	89 e5                	mov    %esp,%ebp
  80039a:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80039d:	c6 05 c0 68 81 00 01 	movb   $0x1,0x8168c0
	va_start(ap, fmt);
  8003a4:	8d 45 0c             	lea    0xc(%ebp),%eax
  8003a7:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8003aa:	8b 45 08             	mov    0x8(%ebp),%eax
  8003ad:	83 ec 08             	sub    $0x8,%esp
  8003b0:	ff 75 f4             	pushl  -0xc(%ebp)
  8003b3:	50                   	push   %eax
  8003b4:	e8 6f ff ff ff       	call   800328 <vcprintf>
  8003b9:	83 c4 10             	add    $0x10,%esp
  8003bc:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  8003bf:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8003c2:	c9                   	leave  
  8003c3:	c3                   	ret    

008003c4 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  8003c4:	55                   	push   %ebp
  8003c5:	89 e5                	mov    %esp,%ebp
  8003c7:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8003ca:	c6 05 c0 68 81 00 01 	movb   $0x1,0x8168c0
	curTextClr = (textClr << 8) ; //set text color by the given value
  8003d1:	8b 45 08             	mov    0x8(%ebp),%eax
  8003d4:	c1 e0 08             	shl    $0x8,%eax
  8003d7:	a3 28 6a a1 00       	mov    %eax,0xa16a28
	va_start(ap, fmt);
  8003dc:	8d 45 0c             	lea    0xc(%ebp),%eax
  8003df:	83 c0 04             	add    $0x4,%eax
  8003e2:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8003e5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003e8:	83 ec 08             	sub    $0x8,%esp
  8003eb:	ff 75 f4             	pushl  -0xc(%ebp)
  8003ee:	50                   	push   %eax
  8003ef:	e8 34 ff ff ff       	call   800328 <vcprintf>
  8003f4:	83 c4 10             	add    $0x10,%esp
  8003f7:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  8003fa:	c7 05 28 6a a1 00 00 	movl   $0x700,0xa16a28
  800401:	07 00 00 

	return cnt;
  800404:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800407:	c9                   	leave  
  800408:	c3                   	ret    

00800409 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800409:	55                   	push   %ebp
  80040a:	89 e5                	mov    %esp,%ebp
  80040c:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  80040f:	e8 d7 0e 00 00       	call   8012eb <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800414:	8d 45 0c             	lea    0xc(%ebp),%eax
  800417:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  80041a:	8b 45 08             	mov    0x8(%ebp),%eax
  80041d:	83 ec 08             	sub    $0x8,%esp
  800420:	ff 75 f4             	pushl  -0xc(%ebp)
  800423:	50                   	push   %eax
  800424:	e8 ff fe ff ff       	call   800328 <vcprintf>
  800429:	83 c4 10             	add    $0x10,%esp
  80042c:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  80042f:	e8 d1 0e 00 00       	call   801305 <sys_unlock_cons>
	return cnt;
  800434:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800437:	c9                   	leave  
  800438:	c3                   	ret    

00800439 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800439:	55                   	push   %ebp
  80043a:	89 e5                	mov    %esp,%ebp
  80043c:	53                   	push   %ebx
  80043d:	83 ec 14             	sub    $0x14,%esp
  800440:	8b 45 10             	mov    0x10(%ebp),%eax
  800443:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800446:	8b 45 14             	mov    0x14(%ebp),%eax
  800449:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  80044c:	8b 45 18             	mov    0x18(%ebp),%eax
  80044f:	ba 00 00 00 00       	mov    $0x0,%edx
  800454:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800457:	77 55                	ja     8004ae <printnum+0x75>
  800459:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80045c:	72 05                	jb     800463 <printnum+0x2a>
  80045e:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800461:	77 4b                	ja     8004ae <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800463:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800466:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800469:	8b 45 18             	mov    0x18(%ebp),%eax
  80046c:	ba 00 00 00 00       	mov    $0x0,%edx
  800471:	52                   	push   %edx
  800472:	50                   	push   %eax
  800473:	ff 75 f4             	pushl  -0xc(%ebp)
  800476:	ff 75 f0             	pushl  -0x10(%ebp)
  800479:	e8 62 15 00 00       	call   8019e0 <__udivdi3>
  80047e:	83 c4 10             	add    $0x10,%esp
  800481:	83 ec 04             	sub    $0x4,%esp
  800484:	ff 75 20             	pushl  0x20(%ebp)
  800487:	53                   	push   %ebx
  800488:	ff 75 18             	pushl  0x18(%ebp)
  80048b:	52                   	push   %edx
  80048c:	50                   	push   %eax
  80048d:	ff 75 0c             	pushl  0xc(%ebp)
  800490:	ff 75 08             	pushl  0x8(%ebp)
  800493:	e8 a1 ff ff ff       	call   800439 <printnum>
  800498:	83 c4 20             	add    $0x20,%esp
  80049b:	eb 1a                	jmp    8004b7 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  80049d:	83 ec 08             	sub    $0x8,%esp
  8004a0:	ff 75 0c             	pushl  0xc(%ebp)
  8004a3:	ff 75 20             	pushl  0x20(%ebp)
  8004a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8004a9:	ff d0                	call   *%eax
  8004ab:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  8004ae:	ff 4d 1c             	decl   0x1c(%ebp)
  8004b1:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  8004b5:	7f e6                	jg     80049d <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8004b7:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8004ba:	bb 00 00 00 00       	mov    $0x0,%ebx
  8004bf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8004c2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8004c5:	53                   	push   %ebx
  8004c6:	51                   	push   %ecx
  8004c7:	52                   	push   %edx
  8004c8:	50                   	push   %eax
  8004c9:	e8 22 16 00 00       	call   801af0 <__umoddi3>
  8004ce:	83 c4 10             	add    $0x10,%esp
  8004d1:	05 b4 20 80 00       	add    $0x8020b4,%eax
  8004d6:	8a 00                	mov    (%eax),%al
  8004d8:	0f be c0             	movsbl %al,%eax
  8004db:	83 ec 08             	sub    $0x8,%esp
  8004de:	ff 75 0c             	pushl  0xc(%ebp)
  8004e1:	50                   	push   %eax
  8004e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8004e5:	ff d0                	call   *%eax
  8004e7:	83 c4 10             	add    $0x10,%esp
}
  8004ea:	90                   	nop
  8004eb:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8004ee:	c9                   	leave  
  8004ef:	c3                   	ret    

008004f0 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  8004f0:	55                   	push   %ebp
  8004f1:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8004f3:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8004f7:	7e 1c                	jle    800515 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  8004f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8004fc:	8b 00                	mov    (%eax),%eax
  8004fe:	8d 50 08             	lea    0x8(%eax),%edx
  800501:	8b 45 08             	mov    0x8(%ebp),%eax
  800504:	89 10                	mov    %edx,(%eax)
  800506:	8b 45 08             	mov    0x8(%ebp),%eax
  800509:	8b 00                	mov    (%eax),%eax
  80050b:	83 e8 08             	sub    $0x8,%eax
  80050e:	8b 50 04             	mov    0x4(%eax),%edx
  800511:	8b 00                	mov    (%eax),%eax
  800513:	eb 40                	jmp    800555 <getuint+0x65>
	else if (lflag)
  800515:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800519:	74 1e                	je     800539 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  80051b:	8b 45 08             	mov    0x8(%ebp),%eax
  80051e:	8b 00                	mov    (%eax),%eax
  800520:	8d 50 04             	lea    0x4(%eax),%edx
  800523:	8b 45 08             	mov    0x8(%ebp),%eax
  800526:	89 10                	mov    %edx,(%eax)
  800528:	8b 45 08             	mov    0x8(%ebp),%eax
  80052b:	8b 00                	mov    (%eax),%eax
  80052d:	83 e8 04             	sub    $0x4,%eax
  800530:	8b 00                	mov    (%eax),%eax
  800532:	ba 00 00 00 00       	mov    $0x0,%edx
  800537:	eb 1c                	jmp    800555 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800539:	8b 45 08             	mov    0x8(%ebp),%eax
  80053c:	8b 00                	mov    (%eax),%eax
  80053e:	8d 50 04             	lea    0x4(%eax),%edx
  800541:	8b 45 08             	mov    0x8(%ebp),%eax
  800544:	89 10                	mov    %edx,(%eax)
  800546:	8b 45 08             	mov    0x8(%ebp),%eax
  800549:	8b 00                	mov    (%eax),%eax
  80054b:	83 e8 04             	sub    $0x4,%eax
  80054e:	8b 00                	mov    (%eax),%eax
  800550:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800555:	5d                   	pop    %ebp
  800556:	c3                   	ret    

00800557 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800557:	55                   	push   %ebp
  800558:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80055a:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80055e:	7e 1c                	jle    80057c <getint+0x25>
		return va_arg(*ap, long long);
  800560:	8b 45 08             	mov    0x8(%ebp),%eax
  800563:	8b 00                	mov    (%eax),%eax
  800565:	8d 50 08             	lea    0x8(%eax),%edx
  800568:	8b 45 08             	mov    0x8(%ebp),%eax
  80056b:	89 10                	mov    %edx,(%eax)
  80056d:	8b 45 08             	mov    0x8(%ebp),%eax
  800570:	8b 00                	mov    (%eax),%eax
  800572:	83 e8 08             	sub    $0x8,%eax
  800575:	8b 50 04             	mov    0x4(%eax),%edx
  800578:	8b 00                	mov    (%eax),%eax
  80057a:	eb 38                	jmp    8005b4 <getint+0x5d>
	else if (lflag)
  80057c:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800580:	74 1a                	je     80059c <getint+0x45>
		return va_arg(*ap, long);
  800582:	8b 45 08             	mov    0x8(%ebp),%eax
  800585:	8b 00                	mov    (%eax),%eax
  800587:	8d 50 04             	lea    0x4(%eax),%edx
  80058a:	8b 45 08             	mov    0x8(%ebp),%eax
  80058d:	89 10                	mov    %edx,(%eax)
  80058f:	8b 45 08             	mov    0x8(%ebp),%eax
  800592:	8b 00                	mov    (%eax),%eax
  800594:	83 e8 04             	sub    $0x4,%eax
  800597:	8b 00                	mov    (%eax),%eax
  800599:	99                   	cltd   
  80059a:	eb 18                	jmp    8005b4 <getint+0x5d>
	else
		return va_arg(*ap, int);
  80059c:	8b 45 08             	mov    0x8(%ebp),%eax
  80059f:	8b 00                	mov    (%eax),%eax
  8005a1:	8d 50 04             	lea    0x4(%eax),%edx
  8005a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8005a7:	89 10                	mov    %edx,(%eax)
  8005a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8005ac:	8b 00                	mov    (%eax),%eax
  8005ae:	83 e8 04             	sub    $0x4,%eax
  8005b1:	8b 00                	mov    (%eax),%eax
  8005b3:	99                   	cltd   
}
  8005b4:	5d                   	pop    %ebp
  8005b5:	c3                   	ret    

008005b6 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8005b6:	55                   	push   %ebp
  8005b7:	89 e5                	mov    %esp,%ebp
  8005b9:	56                   	push   %esi
  8005ba:	53                   	push   %ebx
  8005bb:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8005be:	eb 17                	jmp    8005d7 <vprintfmt+0x21>
			if (ch == '\0')
  8005c0:	85 db                	test   %ebx,%ebx
  8005c2:	0f 84 c1 03 00 00    	je     800989 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8005c8:	83 ec 08             	sub    $0x8,%esp
  8005cb:	ff 75 0c             	pushl  0xc(%ebp)
  8005ce:	53                   	push   %ebx
  8005cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8005d2:	ff d0                	call   *%eax
  8005d4:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8005d7:	8b 45 10             	mov    0x10(%ebp),%eax
  8005da:	8d 50 01             	lea    0x1(%eax),%edx
  8005dd:	89 55 10             	mov    %edx,0x10(%ebp)
  8005e0:	8a 00                	mov    (%eax),%al
  8005e2:	0f b6 d8             	movzbl %al,%ebx
  8005e5:	83 fb 25             	cmp    $0x25,%ebx
  8005e8:	75 d6                	jne    8005c0 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  8005ea:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  8005ee:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  8005f5:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  8005fc:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800603:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  80060a:	8b 45 10             	mov    0x10(%ebp),%eax
  80060d:	8d 50 01             	lea    0x1(%eax),%edx
  800610:	89 55 10             	mov    %edx,0x10(%ebp)
  800613:	8a 00                	mov    (%eax),%al
  800615:	0f b6 d8             	movzbl %al,%ebx
  800618:	8d 43 dd             	lea    -0x23(%ebx),%eax
  80061b:	83 f8 5b             	cmp    $0x5b,%eax
  80061e:	0f 87 3d 03 00 00    	ja     800961 <vprintfmt+0x3ab>
  800624:	8b 04 85 d8 20 80 00 	mov    0x8020d8(,%eax,4),%eax
  80062b:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  80062d:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800631:	eb d7                	jmp    80060a <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800633:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800637:	eb d1                	jmp    80060a <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800639:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800640:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800643:	89 d0                	mov    %edx,%eax
  800645:	c1 e0 02             	shl    $0x2,%eax
  800648:	01 d0                	add    %edx,%eax
  80064a:	01 c0                	add    %eax,%eax
  80064c:	01 d8                	add    %ebx,%eax
  80064e:	83 e8 30             	sub    $0x30,%eax
  800651:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800654:	8b 45 10             	mov    0x10(%ebp),%eax
  800657:	8a 00                	mov    (%eax),%al
  800659:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  80065c:	83 fb 2f             	cmp    $0x2f,%ebx
  80065f:	7e 3e                	jle    80069f <vprintfmt+0xe9>
  800661:	83 fb 39             	cmp    $0x39,%ebx
  800664:	7f 39                	jg     80069f <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800666:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800669:	eb d5                	jmp    800640 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  80066b:	8b 45 14             	mov    0x14(%ebp),%eax
  80066e:	83 c0 04             	add    $0x4,%eax
  800671:	89 45 14             	mov    %eax,0x14(%ebp)
  800674:	8b 45 14             	mov    0x14(%ebp),%eax
  800677:	83 e8 04             	sub    $0x4,%eax
  80067a:	8b 00                	mov    (%eax),%eax
  80067c:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  80067f:	eb 1f                	jmp    8006a0 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800681:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800685:	79 83                	jns    80060a <vprintfmt+0x54>
				width = 0;
  800687:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  80068e:	e9 77 ff ff ff       	jmp    80060a <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800693:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  80069a:	e9 6b ff ff ff       	jmp    80060a <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  80069f:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  8006a0:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8006a4:	0f 89 60 ff ff ff    	jns    80060a <vprintfmt+0x54>
				width = precision, precision = -1;
  8006aa:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8006ad:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8006b0:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  8006b7:	e9 4e ff ff ff       	jmp    80060a <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8006bc:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8006bf:	e9 46 ff ff ff       	jmp    80060a <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8006c4:	8b 45 14             	mov    0x14(%ebp),%eax
  8006c7:	83 c0 04             	add    $0x4,%eax
  8006ca:	89 45 14             	mov    %eax,0x14(%ebp)
  8006cd:	8b 45 14             	mov    0x14(%ebp),%eax
  8006d0:	83 e8 04             	sub    $0x4,%eax
  8006d3:	8b 00                	mov    (%eax),%eax
  8006d5:	83 ec 08             	sub    $0x8,%esp
  8006d8:	ff 75 0c             	pushl  0xc(%ebp)
  8006db:	50                   	push   %eax
  8006dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8006df:	ff d0                	call   *%eax
  8006e1:	83 c4 10             	add    $0x10,%esp
			break;
  8006e4:	e9 9b 02 00 00       	jmp    800984 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  8006e9:	8b 45 14             	mov    0x14(%ebp),%eax
  8006ec:	83 c0 04             	add    $0x4,%eax
  8006ef:	89 45 14             	mov    %eax,0x14(%ebp)
  8006f2:	8b 45 14             	mov    0x14(%ebp),%eax
  8006f5:	83 e8 04             	sub    $0x4,%eax
  8006f8:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  8006fa:	85 db                	test   %ebx,%ebx
  8006fc:	79 02                	jns    800700 <vprintfmt+0x14a>
				err = -err;
  8006fe:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800700:	83 fb 64             	cmp    $0x64,%ebx
  800703:	7f 0b                	jg     800710 <vprintfmt+0x15a>
  800705:	8b 34 9d 20 1f 80 00 	mov    0x801f20(,%ebx,4),%esi
  80070c:	85 f6                	test   %esi,%esi
  80070e:	75 19                	jne    800729 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800710:	53                   	push   %ebx
  800711:	68 c5 20 80 00       	push   $0x8020c5
  800716:	ff 75 0c             	pushl  0xc(%ebp)
  800719:	ff 75 08             	pushl  0x8(%ebp)
  80071c:	e8 70 02 00 00       	call   800991 <printfmt>
  800721:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800724:	e9 5b 02 00 00       	jmp    800984 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800729:	56                   	push   %esi
  80072a:	68 ce 20 80 00       	push   $0x8020ce
  80072f:	ff 75 0c             	pushl  0xc(%ebp)
  800732:	ff 75 08             	pushl  0x8(%ebp)
  800735:	e8 57 02 00 00       	call   800991 <printfmt>
  80073a:	83 c4 10             	add    $0x10,%esp
			break;
  80073d:	e9 42 02 00 00       	jmp    800984 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800742:	8b 45 14             	mov    0x14(%ebp),%eax
  800745:	83 c0 04             	add    $0x4,%eax
  800748:	89 45 14             	mov    %eax,0x14(%ebp)
  80074b:	8b 45 14             	mov    0x14(%ebp),%eax
  80074e:	83 e8 04             	sub    $0x4,%eax
  800751:	8b 30                	mov    (%eax),%esi
  800753:	85 f6                	test   %esi,%esi
  800755:	75 05                	jne    80075c <vprintfmt+0x1a6>
				p = "(null)";
  800757:	be d1 20 80 00       	mov    $0x8020d1,%esi
			if (width > 0 && padc != '-')
  80075c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800760:	7e 6d                	jle    8007cf <vprintfmt+0x219>
  800762:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800766:	74 67                	je     8007cf <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800768:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80076b:	83 ec 08             	sub    $0x8,%esp
  80076e:	50                   	push   %eax
  80076f:	56                   	push   %esi
  800770:	e8 1e 03 00 00       	call   800a93 <strnlen>
  800775:	83 c4 10             	add    $0x10,%esp
  800778:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  80077b:	eb 16                	jmp    800793 <vprintfmt+0x1dd>
					putch(padc, putdat);
  80077d:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800781:	83 ec 08             	sub    $0x8,%esp
  800784:	ff 75 0c             	pushl  0xc(%ebp)
  800787:	50                   	push   %eax
  800788:	8b 45 08             	mov    0x8(%ebp),%eax
  80078b:	ff d0                	call   *%eax
  80078d:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800790:	ff 4d e4             	decl   -0x1c(%ebp)
  800793:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800797:	7f e4                	jg     80077d <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800799:	eb 34                	jmp    8007cf <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  80079b:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  80079f:	74 1c                	je     8007bd <vprintfmt+0x207>
  8007a1:	83 fb 1f             	cmp    $0x1f,%ebx
  8007a4:	7e 05                	jle    8007ab <vprintfmt+0x1f5>
  8007a6:	83 fb 7e             	cmp    $0x7e,%ebx
  8007a9:	7e 12                	jle    8007bd <vprintfmt+0x207>
					putch('?', putdat);
  8007ab:	83 ec 08             	sub    $0x8,%esp
  8007ae:	ff 75 0c             	pushl  0xc(%ebp)
  8007b1:	6a 3f                	push   $0x3f
  8007b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8007b6:	ff d0                	call   *%eax
  8007b8:	83 c4 10             	add    $0x10,%esp
  8007bb:	eb 0f                	jmp    8007cc <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8007bd:	83 ec 08             	sub    $0x8,%esp
  8007c0:	ff 75 0c             	pushl  0xc(%ebp)
  8007c3:	53                   	push   %ebx
  8007c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8007c7:	ff d0                	call   *%eax
  8007c9:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8007cc:	ff 4d e4             	decl   -0x1c(%ebp)
  8007cf:	89 f0                	mov    %esi,%eax
  8007d1:	8d 70 01             	lea    0x1(%eax),%esi
  8007d4:	8a 00                	mov    (%eax),%al
  8007d6:	0f be d8             	movsbl %al,%ebx
  8007d9:	85 db                	test   %ebx,%ebx
  8007db:	74 24                	je     800801 <vprintfmt+0x24b>
  8007dd:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8007e1:	78 b8                	js     80079b <vprintfmt+0x1e5>
  8007e3:	ff 4d e0             	decl   -0x20(%ebp)
  8007e6:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8007ea:	79 af                	jns    80079b <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8007ec:	eb 13                	jmp    800801 <vprintfmt+0x24b>
				putch(' ', putdat);
  8007ee:	83 ec 08             	sub    $0x8,%esp
  8007f1:	ff 75 0c             	pushl  0xc(%ebp)
  8007f4:	6a 20                	push   $0x20
  8007f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8007f9:	ff d0                	call   *%eax
  8007fb:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8007fe:	ff 4d e4             	decl   -0x1c(%ebp)
  800801:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800805:	7f e7                	jg     8007ee <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800807:	e9 78 01 00 00       	jmp    800984 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  80080c:	83 ec 08             	sub    $0x8,%esp
  80080f:	ff 75 e8             	pushl  -0x18(%ebp)
  800812:	8d 45 14             	lea    0x14(%ebp),%eax
  800815:	50                   	push   %eax
  800816:	e8 3c fd ff ff       	call   800557 <getint>
  80081b:	83 c4 10             	add    $0x10,%esp
  80081e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800821:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800824:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800827:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80082a:	85 d2                	test   %edx,%edx
  80082c:	79 23                	jns    800851 <vprintfmt+0x29b>
				putch('-', putdat);
  80082e:	83 ec 08             	sub    $0x8,%esp
  800831:	ff 75 0c             	pushl  0xc(%ebp)
  800834:	6a 2d                	push   $0x2d
  800836:	8b 45 08             	mov    0x8(%ebp),%eax
  800839:	ff d0                	call   *%eax
  80083b:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  80083e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800841:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800844:	f7 d8                	neg    %eax
  800846:	83 d2 00             	adc    $0x0,%edx
  800849:	f7 da                	neg    %edx
  80084b:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80084e:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800851:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800858:	e9 bc 00 00 00       	jmp    800919 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  80085d:	83 ec 08             	sub    $0x8,%esp
  800860:	ff 75 e8             	pushl  -0x18(%ebp)
  800863:	8d 45 14             	lea    0x14(%ebp),%eax
  800866:	50                   	push   %eax
  800867:	e8 84 fc ff ff       	call   8004f0 <getuint>
  80086c:	83 c4 10             	add    $0x10,%esp
  80086f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800872:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800875:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80087c:	e9 98 00 00 00       	jmp    800919 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800881:	83 ec 08             	sub    $0x8,%esp
  800884:	ff 75 0c             	pushl  0xc(%ebp)
  800887:	6a 58                	push   $0x58
  800889:	8b 45 08             	mov    0x8(%ebp),%eax
  80088c:	ff d0                	call   *%eax
  80088e:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800891:	83 ec 08             	sub    $0x8,%esp
  800894:	ff 75 0c             	pushl  0xc(%ebp)
  800897:	6a 58                	push   $0x58
  800899:	8b 45 08             	mov    0x8(%ebp),%eax
  80089c:	ff d0                	call   *%eax
  80089e:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8008a1:	83 ec 08             	sub    $0x8,%esp
  8008a4:	ff 75 0c             	pushl  0xc(%ebp)
  8008a7:	6a 58                	push   $0x58
  8008a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8008ac:	ff d0                	call   *%eax
  8008ae:	83 c4 10             	add    $0x10,%esp
			break;
  8008b1:	e9 ce 00 00 00       	jmp    800984 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  8008b6:	83 ec 08             	sub    $0x8,%esp
  8008b9:	ff 75 0c             	pushl  0xc(%ebp)
  8008bc:	6a 30                	push   $0x30
  8008be:	8b 45 08             	mov    0x8(%ebp),%eax
  8008c1:	ff d0                	call   *%eax
  8008c3:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  8008c6:	83 ec 08             	sub    $0x8,%esp
  8008c9:	ff 75 0c             	pushl  0xc(%ebp)
  8008cc:	6a 78                	push   $0x78
  8008ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8008d1:	ff d0                	call   *%eax
  8008d3:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  8008d6:	8b 45 14             	mov    0x14(%ebp),%eax
  8008d9:	83 c0 04             	add    $0x4,%eax
  8008dc:	89 45 14             	mov    %eax,0x14(%ebp)
  8008df:	8b 45 14             	mov    0x14(%ebp),%eax
  8008e2:	83 e8 04             	sub    $0x4,%eax
  8008e5:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  8008e7:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8008ea:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  8008f1:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  8008f8:	eb 1f                	jmp    800919 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  8008fa:	83 ec 08             	sub    $0x8,%esp
  8008fd:	ff 75 e8             	pushl  -0x18(%ebp)
  800900:	8d 45 14             	lea    0x14(%ebp),%eax
  800903:	50                   	push   %eax
  800904:	e8 e7 fb ff ff       	call   8004f0 <getuint>
  800909:	83 c4 10             	add    $0x10,%esp
  80090c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80090f:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800912:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800919:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  80091d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800920:	83 ec 04             	sub    $0x4,%esp
  800923:	52                   	push   %edx
  800924:	ff 75 e4             	pushl  -0x1c(%ebp)
  800927:	50                   	push   %eax
  800928:	ff 75 f4             	pushl  -0xc(%ebp)
  80092b:	ff 75 f0             	pushl  -0x10(%ebp)
  80092e:	ff 75 0c             	pushl  0xc(%ebp)
  800931:	ff 75 08             	pushl  0x8(%ebp)
  800934:	e8 00 fb ff ff       	call   800439 <printnum>
  800939:	83 c4 20             	add    $0x20,%esp
			break;
  80093c:	eb 46                	jmp    800984 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  80093e:	83 ec 08             	sub    $0x8,%esp
  800941:	ff 75 0c             	pushl  0xc(%ebp)
  800944:	53                   	push   %ebx
  800945:	8b 45 08             	mov    0x8(%ebp),%eax
  800948:	ff d0                	call   *%eax
  80094a:	83 c4 10             	add    $0x10,%esp
			break;
  80094d:	eb 35                	jmp    800984 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  80094f:	c6 05 c0 68 81 00 00 	movb   $0x0,0x8168c0
			break;
  800956:	eb 2c                	jmp    800984 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800958:	c6 05 c0 68 81 00 01 	movb   $0x1,0x8168c0
			break;
  80095f:	eb 23                	jmp    800984 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800961:	83 ec 08             	sub    $0x8,%esp
  800964:	ff 75 0c             	pushl  0xc(%ebp)
  800967:	6a 25                	push   $0x25
  800969:	8b 45 08             	mov    0x8(%ebp),%eax
  80096c:	ff d0                	call   *%eax
  80096e:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800971:	ff 4d 10             	decl   0x10(%ebp)
  800974:	eb 03                	jmp    800979 <vprintfmt+0x3c3>
  800976:	ff 4d 10             	decl   0x10(%ebp)
  800979:	8b 45 10             	mov    0x10(%ebp),%eax
  80097c:	48                   	dec    %eax
  80097d:	8a 00                	mov    (%eax),%al
  80097f:	3c 25                	cmp    $0x25,%al
  800981:	75 f3                	jne    800976 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800983:	90                   	nop
		}
	}
  800984:	e9 35 fc ff ff       	jmp    8005be <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800989:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  80098a:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80098d:	5b                   	pop    %ebx
  80098e:	5e                   	pop    %esi
  80098f:	5d                   	pop    %ebp
  800990:	c3                   	ret    

00800991 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800991:	55                   	push   %ebp
  800992:	89 e5                	mov    %esp,%ebp
  800994:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800997:	8d 45 10             	lea    0x10(%ebp),%eax
  80099a:	83 c0 04             	add    $0x4,%eax
  80099d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  8009a0:	8b 45 10             	mov    0x10(%ebp),%eax
  8009a3:	ff 75 f4             	pushl  -0xc(%ebp)
  8009a6:	50                   	push   %eax
  8009a7:	ff 75 0c             	pushl  0xc(%ebp)
  8009aa:	ff 75 08             	pushl  0x8(%ebp)
  8009ad:	e8 04 fc ff ff       	call   8005b6 <vprintfmt>
  8009b2:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  8009b5:	90                   	nop
  8009b6:	c9                   	leave  
  8009b7:	c3                   	ret    

008009b8 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  8009b8:	55                   	push   %ebp
  8009b9:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  8009bb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8009be:	8b 40 08             	mov    0x8(%eax),%eax
  8009c1:	8d 50 01             	lea    0x1(%eax),%edx
  8009c4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8009c7:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  8009ca:	8b 45 0c             	mov    0xc(%ebp),%eax
  8009cd:	8b 10                	mov    (%eax),%edx
  8009cf:	8b 45 0c             	mov    0xc(%ebp),%eax
  8009d2:	8b 40 04             	mov    0x4(%eax),%eax
  8009d5:	39 c2                	cmp    %eax,%edx
  8009d7:	73 12                	jae    8009eb <sprintputch+0x33>
		*b->buf++ = ch;
  8009d9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8009dc:	8b 00                	mov    (%eax),%eax
  8009de:	8d 48 01             	lea    0x1(%eax),%ecx
  8009e1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8009e4:	89 0a                	mov    %ecx,(%edx)
  8009e6:	8b 55 08             	mov    0x8(%ebp),%edx
  8009e9:	88 10                	mov    %dl,(%eax)
}
  8009eb:	90                   	nop
  8009ec:	5d                   	pop    %ebp
  8009ed:	c3                   	ret    

008009ee <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  8009ee:	55                   	push   %ebp
  8009ef:	89 e5                	mov    %esp,%ebp
  8009f1:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  8009f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8009f7:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8009fa:	8b 45 0c             	mov    0xc(%ebp),%eax
  8009fd:	8d 50 ff             	lea    -0x1(%eax),%edx
  800a00:	8b 45 08             	mov    0x8(%ebp),%eax
  800a03:	01 d0                	add    %edx,%eax
  800a05:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a08:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800a0f:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800a13:	74 06                	je     800a1b <vsnprintf+0x2d>
  800a15:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800a19:	7f 07                	jg     800a22 <vsnprintf+0x34>
		return -E_INVAL;
  800a1b:	b8 03 00 00 00       	mov    $0x3,%eax
  800a20:	eb 20                	jmp    800a42 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800a22:	ff 75 14             	pushl  0x14(%ebp)
  800a25:	ff 75 10             	pushl  0x10(%ebp)
  800a28:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800a2b:	50                   	push   %eax
  800a2c:	68 b8 09 80 00       	push   $0x8009b8
  800a31:	e8 80 fb ff ff       	call   8005b6 <vprintfmt>
  800a36:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800a39:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800a3c:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800a3f:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800a42:	c9                   	leave  
  800a43:	c3                   	ret    

00800a44 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800a44:	55                   	push   %ebp
  800a45:	89 e5                	mov    %esp,%ebp
  800a47:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800a4a:	8d 45 10             	lea    0x10(%ebp),%eax
  800a4d:	83 c0 04             	add    $0x4,%eax
  800a50:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800a53:	8b 45 10             	mov    0x10(%ebp),%eax
  800a56:	ff 75 f4             	pushl  -0xc(%ebp)
  800a59:	50                   	push   %eax
  800a5a:	ff 75 0c             	pushl  0xc(%ebp)
  800a5d:	ff 75 08             	pushl  0x8(%ebp)
  800a60:	e8 89 ff ff ff       	call   8009ee <vsnprintf>
  800a65:	83 c4 10             	add    $0x10,%esp
  800a68:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800a6b:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800a6e:	c9                   	leave  
  800a6f:	c3                   	ret    

00800a70 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800a70:	55                   	push   %ebp
  800a71:	89 e5                	mov    %esp,%ebp
  800a73:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800a76:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800a7d:	eb 06                	jmp    800a85 <strlen+0x15>
		n++;
  800a7f:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800a82:	ff 45 08             	incl   0x8(%ebp)
  800a85:	8b 45 08             	mov    0x8(%ebp),%eax
  800a88:	8a 00                	mov    (%eax),%al
  800a8a:	84 c0                	test   %al,%al
  800a8c:	75 f1                	jne    800a7f <strlen+0xf>
		n++;
	return n;
  800a8e:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800a91:	c9                   	leave  
  800a92:	c3                   	ret    

00800a93 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800a93:	55                   	push   %ebp
  800a94:	89 e5                	mov    %esp,%ebp
  800a96:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800a99:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800aa0:	eb 09                	jmp    800aab <strnlen+0x18>
		n++;
  800aa2:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800aa5:	ff 45 08             	incl   0x8(%ebp)
  800aa8:	ff 4d 0c             	decl   0xc(%ebp)
  800aab:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800aaf:	74 09                	je     800aba <strnlen+0x27>
  800ab1:	8b 45 08             	mov    0x8(%ebp),%eax
  800ab4:	8a 00                	mov    (%eax),%al
  800ab6:	84 c0                	test   %al,%al
  800ab8:	75 e8                	jne    800aa2 <strnlen+0xf>
		n++;
	return n;
  800aba:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800abd:	c9                   	leave  
  800abe:	c3                   	ret    

00800abf <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800abf:	55                   	push   %ebp
  800ac0:	89 e5                	mov    %esp,%ebp
  800ac2:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800ac5:	8b 45 08             	mov    0x8(%ebp),%eax
  800ac8:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800acb:	90                   	nop
  800acc:	8b 45 08             	mov    0x8(%ebp),%eax
  800acf:	8d 50 01             	lea    0x1(%eax),%edx
  800ad2:	89 55 08             	mov    %edx,0x8(%ebp)
  800ad5:	8b 55 0c             	mov    0xc(%ebp),%edx
  800ad8:	8d 4a 01             	lea    0x1(%edx),%ecx
  800adb:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800ade:	8a 12                	mov    (%edx),%dl
  800ae0:	88 10                	mov    %dl,(%eax)
  800ae2:	8a 00                	mov    (%eax),%al
  800ae4:	84 c0                	test   %al,%al
  800ae6:	75 e4                	jne    800acc <strcpy+0xd>
		/* do nothing */;
	return ret;
  800ae8:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800aeb:	c9                   	leave  
  800aec:	c3                   	ret    

00800aed <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800aed:	55                   	push   %ebp
  800aee:	89 e5                	mov    %esp,%ebp
  800af0:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800af3:	8b 45 08             	mov    0x8(%ebp),%eax
  800af6:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800af9:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800b00:	eb 1f                	jmp    800b21 <strncpy+0x34>
		*dst++ = *src;
  800b02:	8b 45 08             	mov    0x8(%ebp),%eax
  800b05:	8d 50 01             	lea    0x1(%eax),%edx
  800b08:	89 55 08             	mov    %edx,0x8(%ebp)
  800b0b:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b0e:	8a 12                	mov    (%edx),%dl
  800b10:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800b12:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b15:	8a 00                	mov    (%eax),%al
  800b17:	84 c0                	test   %al,%al
  800b19:	74 03                	je     800b1e <strncpy+0x31>
			src++;
  800b1b:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800b1e:	ff 45 fc             	incl   -0x4(%ebp)
  800b21:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800b24:	3b 45 10             	cmp    0x10(%ebp),%eax
  800b27:	72 d9                	jb     800b02 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800b29:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800b2c:	c9                   	leave  
  800b2d:	c3                   	ret    

00800b2e <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800b2e:	55                   	push   %ebp
  800b2f:	89 e5                	mov    %esp,%ebp
  800b31:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800b34:	8b 45 08             	mov    0x8(%ebp),%eax
  800b37:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800b3a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800b3e:	74 30                	je     800b70 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800b40:	eb 16                	jmp    800b58 <strlcpy+0x2a>
			*dst++ = *src++;
  800b42:	8b 45 08             	mov    0x8(%ebp),%eax
  800b45:	8d 50 01             	lea    0x1(%eax),%edx
  800b48:	89 55 08             	mov    %edx,0x8(%ebp)
  800b4b:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b4e:	8d 4a 01             	lea    0x1(%edx),%ecx
  800b51:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800b54:	8a 12                	mov    (%edx),%dl
  800b56:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800b58:	ff 4d 10             	decl   0x10(%ebp)
  800b5b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800b5f:	74 09                	je     800b6a <strlcpy+0x3c>
  800b61:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b64:	8a 00                	mov    (%eax),%al
  800b66:	84 c0                	test   %al,%al
  800b68:	75 d8                	jne    800b42 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800b6a:	8b 45 08             	mov    0x8(%ebp),%eax
  800b6d:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800b70:	8b 55 08             	mov    0x8(%ebp),%edx
  800b73:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800b76:	29 c2                	sub    %eax,%edx
  800b78:	89 d0                	mov    %edx,%eax
}
  800b7a:	c9                   	leave  
  800b7b:	c3                   	ret    

00800b7c <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800b7c:	55                   	push   %ebp
  800b7d:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800b7f:	eb 06                	jmp    800b87 <strcmp+0xb>
		p++, q++;
  800b81:	ff 45 08             	incl   0x8(%ebp)
  800b84:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800b87:	8b 45 08             	mov    0x8(%ebp),%eax
  800b8a:	8a 00                	mov    (%eax),%al
  800b8c:	84 c0                	test   %al,%al
  800b8e:	74 0e                	je     800b9e <strcmp+0x22>
  800b90:	8b 45 08             	mov    0x8(%ebp),%eax
  800b93:	8a 10                	mov    (%eax),%dl
  800b95:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b98:	8a 00                	mov    (%eax),%al
  800b9a:	38 c2                	cmp    %al,%dl
  800b9c:	74 e3                	je     800b81 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800b9e:	8b 45 08             	mov    0x8(%ebp),%eax
  800ba1:	8a 00                	mov    (%eax),%al
  800ba3:	0f b6 d0             	movzbl %al,%edx
  800ba6:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ba9:	8a 00                	mov    (%eax),%al
  800bab:	0f b6 c0             	movzbl %al,%eax
  800bae:	29 c2                	sub    %eax,%edx
  800bb0:	89 d0                	mov    %edx,%eax
}
  800bb2:	5d                   	pop    %ebp
  800bb3:	c3                   	ret    

00800bb4 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800bb4:	55                   	push   %ebp
  800bb5:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800bb7:	eb 09                	jmp    800bc2 <strncmp+0xe>
		n--, p++, q++;
  800bb9:	ff 4d 10             	decl   0x10(%ebp)
  800bbc:	ff 45 08             	incl   0x8(%ebp)
  800bbf:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800bc2:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800bc6:	74 17                	je     800bdf <strncmp+0x2b>
  800bc8:	8b 45 08             	mov    0x8(%ebp),%eax
  800bcb:	8a 00                	mov    (%eax),%al
  800bcd:	84 c0                	test   %al,%al
  800bcf:	74 0e                	je     800bdf <strncmp+0x2b>
  800bd1:	8b 45 08             	mov    0x8(%ebp),%eax
  800bd4:	8a 10                	mov    (%eax),%dl
  800bd6:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bd9:	8a 00                	mov    (%eax),%al
  800bdb:	38 c2                	cmp    %al,%dl
  800bdd:	74 da                	je     800bb9 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800bdf:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800be3:	75 07                	jne    800bec <strncmp+0x38>
		return 0;
  800be5:	b8 00 00 00 00       	mov    $0x0,%eax
  800bea:	eb 14                	jmp    800c00 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800bec:	8b 45 08             	mov    0x8(%ebp),%eax
  800bef:	8a 00                	mov    (%eax),%al
  800bf1:	0f b6 d0             	movzbl %al,%edx
  800bf4:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bf7:	8a 00                	mov    (%eax),%al
  800bf9:	0f b6 c0             	movzbl %al,%eax
  800bfc:	29 c2                	sub    %eax,%edx
  800bfe:	89 d0                	mov    %edx,%eax
}
  800c00:	5d                   	pop    %ebp
  800c01:	c3                   	ret    

00800c02 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800c02:	55                   	push   %ebp
  800c03:	89 e5                	mov    %esp,%ebp
  800c05:	83 ec 04             	sub    $0x4,%esp
  800c08:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c0b:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800c0e:	eb 12                	jmp    800c22 <strchr+0x20>
		if (*s == c)
  800c10:	8b 45 08             	mov    0x8(%ebp),%eax
  800c13:	8a 00                	mov    (%eax),%al
  800c15:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800c18:	75 05                	jne    800c1f <strchr+0x1d>
			return (char *) s;
  800c1a:	8b 45 08             	mov    0x8(%ebp),%eax
  800c1d:	eb 11                	jmp    800c30 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800c1f:	ff 45 08             	incl   0x8(%ebp)
  800c22:	8b 45 08             	mov    0x8(%ebp),%eax
  800c25:	8a 00                	mov    (%eax),%al
  800c27:	84 c0                	test   %al,%al
  800c29:	75 e5                	jne    800c10 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800c2b:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800c30:	c9                   	leave  
  800c31:	c3                   	ret    

00800c32 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800c32:	55                   	push   %ebp
  800c33:	89 e5                	mov    %esp,%ebp
  800c35:	83 ec 04             	sub    $0x4,%esp
  800c38:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c3b:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800c3e:	eb 0d                	jmp    800c4d <strfind+0x1b>
		if (*s == c)
  800c40:	8b 45 08             	mov    0x8(%ebp),%eax
  800c43:	8a 00                	mov    (%eax),%al
  800c45:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800c48:	74 0e                	je     800c58 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800c4a:	ff 45 08             	incl   0x8(%ebp)
  800c4d:	8b 45 08             	mov    0x8(%ebp),%eax
  800c50:	8a 00                	mov    (%eax),%al
  800c52:	84 c0                	test   %al,%al
  800c54:	75 ea                	jne    800c40 <strfind+0xe>
  800c56:	eb 01                	jmp    800c59 <strfind+0x27>
		if (*s == c)
			break;
  800c58:	90                   	nop
	return (char *) s;
  800c59:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800c5c:	c9                   	leave  
  800c5d:	c3                   	ret    

00800c5e <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800c5e:	55                   	push   %ebp
  800c5f:	89 e5                	mov    %esp,%ebp
  800c61:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800c64:	8b 45 08             	mov    0x8(%ebp),%eax
  800c67:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800c6a:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800c6e:	76 63                	jbe    800cd3 <memset+0x75>
		uint64 data_block = c;
  800c70:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c73:	99                   	cltd   
  800c74:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c77:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800c7a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c7d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c80:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800c84:	c1 e0 08             	shl    $0x8,%eax
  800c87:	09 45 f0             	or     %eax,-0x10(%ebp)
  800c8a:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800c8d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c90:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c93:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800c97:	c1 e0 10             	shl    $0x10,%eax
  800c9a:	09 45 f0             	or     %eax,-0x10(%ebp)
  800c9d:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800ca0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ca3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800ca6:	89 c2                	mov    %eax,%edx
  800ca8:	b8 00 00 00 00       	mov    $0x0,%eax
  800cad:	09 45 f0             	or     %eax,-0x10(%ebp)
  800cb0:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800cb3:	eb 18                	jmp    800ccd <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800cb5:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800cb8:	8d 41 08             	lea    0x8(%ecx),%eax
  800cbb:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800cbe:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800cc1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800cc4:	89 01                	mov    %eax,(%ecx)
  800cc6:	89 51 04             	mov    %edx,0x4(%ecx)
  800cc9:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800ccd:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800cd1:	77 e2                	ja     800cb5 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800cd3:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800cd7:	74 23                	je     800cfc <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800cd9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800cdc:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800cdf:	eb 0e                	jmp    800cef <memset+0x91>
			*p8++ = (uint8)c;
  800ce1:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800ce4:	8d 50 01             	lea    0x1(%eax),%edx
  800ce7:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800cea:	8b 55 0c             	mov    0xc(%ebp),%edx
  800ced:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800cef:	8b 45 10             	mov    0x10(%ebp),%eax
  800cf2:	8d 50 ff             	lea    -0x1(%eax),%edx
  800cf5:	89 55 10             	mov    %edx,0x10(%ebp)
  800cf8:	85 c0                	test   %eax,%eax
  800cfa:	75 e5                	jne    800ce1 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800cfc:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800cff:	c9                   	leave  
  800d00:	c3                   	ret    

00800d01 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800d01:	55                   	push   %ebp
  800d02:	89 e5                	mov    %esp,%ebp
  800d04:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800d07:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d0a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800d0d:	8b 45 08             	mov    0x8(%ebp),%eax
  800d10:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800d13:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800d17:	76 24                	jbe    800d3d <memcpy+0x3c>
		while(n >= 8){
  800d19:	eb 1c                	jmp    800d37 <memcpy+0x36>
			*d64 = *s64;
  800d1b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d1e:	8b 50 04             	mov    0x4(%eax),%edx
  800d21:	8b 00                	mov    (%eax),%eax
  800d23:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  800d26:	89 01                	mov    %eax,(%ecx)
  800d28:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  800d2b:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  800d2f:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  800d33:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  800d37:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800d3b:	77 de                	ja     800d1b <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  800d3d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800d41:	74 31                	je     800d74 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  800d43:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d46:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  800d49:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800d4c:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  800d4f:	eb 16                	jmp    800d67 <memcpy+0x66>
			*d8++ = *s8++;
  800d51:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d54:	8d 50 01             	lea    0x1(%eax),%edx
  800d57:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800d5a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d5d:	8d 4a 01             	lea    0x1(%edx),%ecx
  800d60:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  800d63:	8a 12                	mov    (%edx),%dl
  800d65:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  800d67:	8b 45 10             	mov    0x10(%ebp),%eax
  800d6a:	8d 50 ff             	lea    -0x1(%eax),%edx
  800d6d:	89 55 10             	mov    %edx,0x10(%ebp)
  800d70:	85 c0                	test   %eax,%eax
  800d72:	75 dd                	jne    800d51 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  800d74:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800d77:	c9                   	leave  
  800d78:	c3                   	ret    

00800d79 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  800d79:	55                   	push   %ebp
  800d7a:	89 e5                	mov    %esp,%ebp
  800d7c:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  800d7f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d82:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  800d85:	8b 45 08             	mov    0x8(%ebp),%eax
  800d88:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  800d8b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d8e:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800d91:	73 50                	jae    800de3 <memmove+0x6a>
  800d93:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800d96:	8b 45 10             	mov    0x10(%ebp),%eax
  800d99:	01 d0                	add    %edx,%eax
  800d9b:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800d9e:	76 43                	jbe    800de3 <memmove+0x6a>
		s += n;
  800da0:	8b 45 10             	mov    0x10(%ebp),%eax
  800da3:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  800da6:	8b 45 10             	mov    0x10(%ebp),%eax
  800da9:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  800dac:	eb 10                	jmp    800dbe <memmove+0x45>
			*--d = *--s;
  800dae:	ff 4d f8             	decl   -0x8(%ebp)
  800db1:	ff 4d fc             	decl   -0x4(%ebp)
  800db4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800db7:	8a 10                	mov    (%eax),%dl
  800db9:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800dbc:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  800dbe:	8b 45 10             	mov    0x10(%ebp),%eax
  800dc1:	8d 50 ff             	lea    -0x1(%eax),%edx
  800dc4:	89 55 10             	mov    %edx,0x10(%ebp)
  800dc7:	85 c0                	test   %eax,%eax
  800dc9:	75 e3                	jne    800dae <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  800dcb:	eb 23                	jmp    800df0 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  800dcd:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800dd0:	8d 50 01             	lea    0x1(%eax),%edx
  800dd3:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800dd6:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800dd9:	8d 4a 01             	lea    0x1(%edx),%ecx
  800ddc:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  800ddf:	8a 12                	mov    (%edx),%dl
  800de1:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  800de3:	8b 45 10             	mov    0x10(%ebp),%eax
  800de6:	8d 50 ff             	lea    -0x1(%eax),%edx
  800de9:	89 55 10             	mov    %edx,0x10(%ebp)
  800dec:	85 c0                	test   %eax,%eax
  800dee:	75 dd                	jne    800dcd <memmove+0x54>
			*d++ = *s++;

	return dst;
  800df0:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800df3:	c9                   	leave  
  800df4:	c3                   	ret    

00800df5 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  800df5:	55                   	push   %ebp
  800df6:	89 e5                	mov    %esp,%ebp
  800df8:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  800dfb:	8b 45 08             	mov    0x8(%ebp),%eax
  800dfe:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  800e01:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e04:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  800e07:	eb 2a                	jmp    800e33 <memcmp+0x3e>
		if (*s1 != *s2)
  800e09:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e0c:	8a 10                	mov    (%eax),%dl
  800e0e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e11:	8a 00                	mov    (%eax),%al
  800e13:	38 c2                	cmp    %al,%dl
  800e15:	74 16                	je     800e2d <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  800e17:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e1a:	8a 00                	mov    (%eax),%al
  800e1c:	0f b6 d0             	movzbl %al,%edx
  800e1f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e22:	8a 00                	mov    (%eax),%al
  800e24:	0f b6 c0             	movzbl %al,%eax
  800e27:	29 c2                	sub    %eax,%edx
  800e29:	89 d0                	mov    %edx,%eax
  800e2b:	eb 18                	jmp    800e45 <memcmp+0x50>
		s1++, s2++;
  800e2d:	ff 45 fc             	incl   -0x4(%ebp)
  800e30:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  800e33:	8b 45 10             	mov    0x10(%ebp),%eax
  800e36:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e39:	89 55 10             	mov    %edx,0x10(%ebp)
  800e3c:	85 c0                	test   %eax,%eax
  800e3e:	75 c9                	jne    800e09 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  800e40:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800e45:	c9                   	leave  
  800e46:	c3                   	ret    

00800e47 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  800e47:	55                   	push   %ebp
  800e48:	89 e5                	mov    %esp,%ebp
  800e4a:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  800e4d:	8b 55 08             	mov    0x8(%ebp),%edx
  800e50:	8b 45 10             	mov    0x10(%ebp),%eax
  800e53:	01 d0                	add    %edx,%eax
  800e55:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  800e58:	eb 15                	jmp    800e6f <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  800e5a:	8b 45 08             	mov    0x8(%ebp),%eax
  800e5d:	8a 00                	mov    (%eax),%al
  800e5f:	0f b6 d0             	movzbl %al,%edx
  800e62:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e65:	0f b6 c0             	movzbl %al,%eax
  800e68:	39 c2                	cmp    %eax,%edx
  800e6a:	74 0d                	je     800e79 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  800e6c:	ff 45 08             	incl   0x8(%ebp)
  800e6f:	8b 45 08             	mov    0x8(%ebp),%eax
  800e72:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  800e75:	72 e3                	jb     800e5a <memfind+0x13>
  800e77:	eb 01                	jmp    800e7a <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  800e79:	90                   	nop
	return (void *) s;
  800e7a:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800e7d:	c9                   	leave  
  800e7e:	c3                   	ret    

00800e7f <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  800e7f:	55                   	push   %ebp
  800e80:	89 e5                	mov    %esp,%ebp
  800e82:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  800e85:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  800e8c:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  800e93:	eb 03                	jmp    800e98 <strtol+0x19>
		s++;
  800e95:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  800e98:	8b 45 08             	mov    0x8(%ebp),%eax
  800e9b:	8a 00                	mov    (%eax),%al
  800e9d:	3c 20                	cmp    $0x20,%al
  800e9f:	74 f4                	je     800e95 <strtol+0x16>
  800ea1:	8b 45 08             	mov    0x8(%ebp),%eax
  800ea4:	8a 00                	mov    (%eax),%al
  800ea6:	3c 09                	cmp    $0x9,%al
  800ea8:	74 eb                	je     800e95 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  800eaa:	8b 45 08             	mov    0x8(%ebp),%eax
  800ead:	8a 00                	mov    (%eax),%al
  800eaf:	3c 2b                	cmp    $0x2b,%al
  800eb1:	75 05                	jne    800eb8 <strtol+0x39>
		s++;
  800eb3:	ff 45 08             	incl   0x8(%ebp)
  800eb6:	eb 13                	jmp    800ecb <strtol+0x4c>
	else if (*s == '-')
  800eb8:	8b 45 08             	mov    0x8(%ebp),%eax
  800ebb:	8a 00                	mov    (%eax),%al
  800ebd:	3c 2d                	cmp    $0x2d,%al
  800ebf:	75 0a                	jne    800ecb <strtol+0x4c>
		s++, neg = 1;
  800ec1:	ff 45 08             	incl   0x8(%ebp)
  800ec4:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  800ecb:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ecf:	74 06                	je     800ed7 <strtol+0x58>
  800ed1:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  800ed5:	75 20                	jne    800ef7 <strtol+0x78>
  800ed7:	8b 45 08             	mov    0x8(%ebp),%eax
  800eda:	8a 00                	mov    (%eax),%al
  800edc:	3c 30                	cmp    $0x30,%al
  800ede:	75 17                	jne    800ef7 <strtol+0x78>
  800ee0:	8b 45 08             	mov    0x8(%ebp),%eax
  800ee3:	40                   	inc    %eax
  800ee4:	8a 00                	mov    (%eax),%al
  800ee6:	3c 78                	cmp    $0x78,%al
  800ee8:	75 0d                	jne    800ef7 <strtol+0x78>
		s += 2, base = 16;
  800eea:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  800eee:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  800ef5:	eb 28                	jmp    800f1f <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  800ef7:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800efb:	75 15                	jne    800f12 <strtol+0x93>
  800efd:	8b 45 08             	mov    0x8(%ebp),%eax
  800f00:	8a 00                	mov    (%eax),%al
  800f02:	3c 30                	cmp    $0x30,%al
  800f04:	75 0c                	jne    800f12 <strtol+0x93>
		s++, base = 8;
  800f06:	ff 45 08             	incl   0x8(%ebp)
  800f09:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  800f10:	eb 0d                	jmp    800f1f <strtol+0xa0>
	else if (base == 0)
  800f12:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f16:	75 07                	jne    800f1f <strtol+0xa0>
		base = 10;
  800f18:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  800f1f:	8b 45 08             	mov    0x8(%ebp),%eax
  800f22:	8a 00                	mov    (%eax),%al
  800f24:	3c 2f                	cmp    $0x2f,%al
  800f26:	7e 19                	jle    800f41 <strtol+0xc2>
  800f28:	8b 45 08             	mov    0x8(%ebp),%eax
  800f2b:	8a 00                	mov    (%eax),%al
  800f2d:	3c 39                	cmp    $0x39,%al
  800f2f:	7f 10                	jg     800f41 <strtol+0xc2>
			dig = *s - '0';
  800f31:	8b 45 08             	mov    0x8(%ebp),%eax
  800f34:	8a 00                	mov    (%eax),%al
  800f36:	0f be c0             	movsbl %al,%eax
  800f39:	83 e8 30             	sub    $0x30,%eax
  800f3c:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800f3f:	eb 42                	jmp    800f83 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  800f41:	8b 45 08             	mov    0x8(%ebp),%eax
  800f44:	8a 00                	mov    (%eax),%al
  800f46:	3c 60                	cmp    $0x60,%al
  800f48:	7e 19                	jle    800f63 <strtol+0xe4>
  800f4a:	8b 45 08             	mov    0x8(%ebp),%eax
  800f4d:	8a 00                	mov    (%eax),%al
  800f4f:	3c 7a                	cmp    $0x7a,%al
  800f51:	7f 10                	jg     800f63 <strtol+0xe4>
			dig = *s - 'a' + 10;
  800f53:	8b 45 08             	mov    0x8(%ebp),%eax
  800f56:	8a 00                	mov    (%eax),%al
  800f58:	0f be c0             	movsbl %al,%eax
  800f5b:	83 e8 57             	sub    $0x57,%eax
  800f5e:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800f61:	eb 20                	jmp    800f83 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  800f63:	8b 45 08             	mov    0x8(%ebp),%eax
  800f66:	8a 00                	mov    (%eax),%al
  800f68:	3c 40                	cmp    $0x40,%al
  800f6a:	7e 39                	jle    800fa5 <strtol+0x126>
  800f6c:	8b 45 08             	mov    0x8(%ebp),%eax
  800f6f:	8a 00                	mov    (%eax),%al
  800f71:	3c 5a                	cmp    $0x5a,%al
  800f73:	7f 30                	jg     800fa5 <strtol+0x126>
			dig = *s - 'A' + 10;
  800f75:	8b 45 08             	mov    0x8(%ebp),%eax
  800f78:	8a 00                	mov    (%eax),%al
  800f7a:	0f be c0             	movsbl %al,%eax
  800f7d:	83 e8 37             	sub    $0x37,%eax
  800f80:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  800f83:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800f86:	3b 45 10             	cmp    0x10(%ebp),%eax
  800f89:	7d 19                	jge    800fa4 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  800f8b:	ff 45 08             	incl   0x8(%ebp)
  800f8e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800f91:	0f af 45 10          	imul   0x10(%ebp),%eax
  800f95:	89 c2                	mov    %eax,%edx
  800f97:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800f9a:	01 d0                	add    %edx,%eax
  800f9c:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  800f9f:	e9 7b ff ff ff       	jmp    800f1f <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  800fa4:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  800fa5:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800fa9:	74 08                	je     800fb3 <strtol+0x134>
		*endptr = (char *) s;
  800fab:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fae:	8b 55 08             	mov    0x8(%ebp),%edx
  800fb1:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  800fb3:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  800fb7:	74 07                	je     800fc0 <strtol+0x141>
  800fb9:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800fbc:	f7 d8                	neg    %eax
  800fbe:	eb 03                	jmp    800fc3 <strtol+0x144>
  800fc0:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800fc3:	c9                   	leave  
  800fc4:	c3                   	ret    

00800fc5 <ltostr>:

void
ltostr(long value, char *str)
{
  800fc5:	55                   	push   %ebp
  800fc6:	89 e5                	mov    %esp,%ebp
  800fc8:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  800fcb:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  800fd2:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  800fd9:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800fdd:	79 13                	jns    800ff2 <ltostr+0x2d>
	{
		neg = 1;
  800fdf:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  800fe6:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fe9:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  800fec:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  800fef:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  800ff2:	8b 45 08             	mov    0x8(%ebp),%eax
  800ff5:	b9 0a 00 00 00       	mov    $0xa,%ecx
  800ffa:	99                   	cltd   
  800ffb:	f7 f9                	idiv   %ecx
  800ffd:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801000:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801003:	8d 50 01             	lea    0x1(%eax),%edx
  801006:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801009:	89 c2                	mov    %eax,%edx
  80100b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80100e:	01 d0                	add    %edx,%eax
  801010:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801013:	83 c2 30             	add    $0x30,%edx
  801016:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801018:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80101b:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801020:	f7 e9                	imul   %ecx
  801022:	c1 fa 02             	sar    $0x2,%edx
  801025:	89 c8                	mov    %ecx,%eax
  801027:	c1 f8 1f             	sar    $0x1f,%eax
  80102a:	29 c2                	sub    %eax,%edx
  80102c:	89 d0                	mov    %edx,%eax
  80102e:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801031:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801035:	75 bb                	jne    800ff2 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801037:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  80103e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801041:	48                   	dec    %eax
  801042:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801045:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801049:	74 3d                	je     801088 <ltostr+0xc3>
		start = 1 ;
  80104b:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801052:	eb 34                	jmp    801088 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801054:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801057:	8b 45 0c             	mov    0xc(%ebp),%eax
  80105a:	01 d0                	add    %edx,%eax
  80105c:	8a 00                	mov    (%eax),%al
  80105e:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801061:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801064:	8b 45 0c             	mov    0xc(%ebp),%eax
  801067:	01 c2                	add    %eax,%edx
  801069:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  80106c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80106f:	01 c8                	add    %ecx,%eax
  801071:	8a 00                	mov    (%eax),%al
  801073:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801075:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801078:	8b 45 0c             	mov    0xc(%ebp),%eax
  80107b:	01 c2                	add    %eax,%edx
  80107d:	8a 45 eb             	mov    -0x15(%ebp),%al
  801080:	88 02                	mov    %al,(%edx)
		start++ ;
  801082:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801085:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801088:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80108b:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80108e:	7c c4                	jl     801054 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801090:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801093:	8b 45 0c             	mov    0xc(%ebp),%eax
  801096:	01 d0                	add    %edx,%eax
  801098:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  80109b:	90                   	nop
  80109c:	c9                   	leave  
  80109d:	c3                   	ret    

0080109e <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  80109e:	55                   	push   %ebp
  80109f:	89 e5                	mov    %esp,%ebp
  8010a1:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  8010a4:	ff 75 08             	pushl  0x8(%ebp)
  8010a7:	e8 c4 f9 ff ff       	call   800a70 <strlen>
  8010ac:	83 c4 04             	add    $0x4,%esp
  8010af:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  8010b2:	ff 75 0c             	pushl  0xc(%ebp)
  8010b5:	e8 b6 f9 ff ff       	call   800a70 <strlen>
  8010ba:	83 c4 04             	add    $0x4,%esp
  8010bd:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  8010c0:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8010c7:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8010ce:	eb 17                	jmp    8010e7 <strcconcat+0x49>
		final[s] = str1[s] ;
  8010d0:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8010d3:	8b 45 10             	mov    0x10(%ebp),%eax
  8010d6:	01 c2                	add    %eax,%edx
  8010d8:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8010db:	8b 45 08             	mov    0x8(%ebp),%eax
  8010de:	01 c8                	add    %ecx,%eax
  8010e0:	8a 00                	mov    (%eax),%al
  8010e2:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  8010e4:	ff 45 fc             	incl   -0x4(%ebp)
  8010e7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010ea:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8010ed:	7c e1                	jl     8010d0 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  8010ef:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  8010f6:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8010fd:	eb 1f                	jmp    80111e <strcconcat+0x80>
		final[s++] = str2[i] ;
  8010ff:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801102:	8d 50 01             	lea    0x1(%eax),%edx
  801105:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801108:	89 c2                	mov    %eax,%edx
  80110a:	8b 45 10             	mov    0x10(%ebp),%eax
  80110d:	01 c2                	add    %eax,%edx
  80110f:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801112:	8b 45 0c             	mov    0xc(%ebp),%eax
  801115:	01 c8                	add    %ecx,%eax
  801117:	8a 00                	mov    (%eax),%al
  801119:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  80111b:	ff 45 f8             	incl   -0x8(%ebp)
  80111e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801121:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801124:	7c d9                	jl     8010ff <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801126:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801129:	8b 45 10             	mov    0x10(%ebp),%eax
  80112c:	01 d0                	add    %edx,%eax
  80112e:	c6 00 00             	movb   $0x0,(%eax)
}
  801131:	90                   	nop
  801132:	c9                   	leave  
  801133:	c3                   	ret    

00801134 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801134:	55                   	push   %ebp
  801135:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801137:	8b 45 14             	mov    0x14(%ebp),%eax
  80113a:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801140:	8b 45 14             	mov    0x14(%ebp),%eax
  801143:	8b 00                	mov    (%eax),%eax
  801145:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80114c:	8b 45 10             	mov    0x10(%ebp),%eax
  80114f:	01 d0                	add    %edx,%eax
  801151:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801157:	eb 0c                	jmp    801165 <strsplit+0x31>
			*string++ = 0;
  801159:	8b 45 08             	mov    0x8(%ebp),%eax
  80115c:	8d 50 01             	lea    0x1(%eax),%edx
  80115f:	89 55 08             	mov    %edx,0x8(%ebp)
  801162:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801165:	8b 45 08             	mov    0x8(%ebp),%eax
  801168:	8a 00                	mov    (%eax),%al
  80116a:	84 c0                	test   %al,%al
  80116c:	74 18                	je     801186 <strsplit+0x52>
  80116e:	8b 45 08             	mov    0x8(%ebp),%eax
  801171:	8a 00                	mov    (%eax),%al
  801173:	0f be c0             	movsbl %al,%eax
  801176:	50                   	push   %eax
  801177:	ff 75 0c             	pushl  0xc(%ebp)
  80117a:	e8 83 fa ff ff       	call   800c02 <strchr>
  80117f:	83 c4 08             	add    $0x8,%esp
  801182:	85 c0                	test   %eax,%eax
  801184:	75 d3                	jne    801159 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801186:	8b 45 08             	mov    0x8(%ebp),%eax
  801189:	8a 00                	mov    (%eax),%al
  80118b:	84 c0                	test   %al,%al
  80118d:	74 5a                	je     8011e9 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  80118f:	8b 45 14             	mov    0x14(%ebp),%eax
  801192:	8b 00                	mov    (%eax),%eax
  801194:	83 f8 0f             	cmp    $0xf,%eax
  801197:	75 07                	jne    8011a0 <strsplit+0x6c>
		{
			return 0;
  801199:	b8 00 00 00 00       	mov    $0x0,%eax
  80119e:	eb 66                	jmp    801206 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  8011a0:	8b 45 14             	mov    0x14(%ebp),%eax
  8011a3:	8b 00                	mov    (%eax),%eax
  8011a5:	8d 48 01             	lea    0x1(%eax),%ecx
  8011a8:	8b 55 14             	mov    0x14(%ebp),%edx
  8011ab:	89 0a                	mov    %ecx,(%edx)
  8011ad:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8011b4:	8b 45 10             	mov    0x10(%ebp),%eax
  8011b7:	01 c2                	add    %eax,%edx
  8011b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8011bc:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  8011be:	eb 03                	jmp    8011c3 <strsplit+0x8f>
			string++;
  8011c0:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  8011c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8011c6:	8a 00                	mov    (%eax),%al
  8011c8:	84 c0                	test   %al,%al
  8011ca:	74 8b                	je     801157 <strsplit+0x23>
  8011cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8011cf:	8a 00                	mov    (%eax),%al
  8011d1:	0f be c0             	movsbl %al,%eax
  8011d4:	50                   	push   %eax
  8011d5:	ff 75 0c             	pushl  0xc(%ebp)
  8011d8:	e8 25 fa ff ff       	call   800c02 <strchr>
  8011dd:	83 c4 08             	add    $0x8,%esp
  8011e0:	85 c0                	test   %eax,%eax
  8011e2:	74 dc                	je     8011c0 <strsplit+0x8c>
			string++;
	}
  8011e4:	e9 6e ff ff ff       	jmp    801157 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  8011e9:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  8011ea:	8b 45 14             	mov    0x14(%ebp),%eax
  8011ed:	8b 00                	mov    (%eax),%eax
  8011ef:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8011f6:	8b 45 10             	mov    0x10(%ebp),%eax
  8011f9:	01 d0                	add    %edx,%eax
  8011fb:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801201:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801206:	c9                   	leave  
  801207:	c3                   	ret    

00801208 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801208:	55                   	push   %ebp
  801209:	89 e5                	mov    %esp,%ebp
  80120b:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  80120e:	8b 45 08             	mov    0x8(%ebp),%eax
  801211:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801214:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80121b:	eb 4a                	jmp    801267 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  80121d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801220:	8b 45 08             	mov    0x8(%ebp),%eax
  801223:	01 c2                	add    %eax,%edx
  801225:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801228:	8b 45 0c             	mov    0xc(%ebp),%eax
  80122b:	01 c8                	add    %ecx,%eax
  80122d:	8a 00                	mov    (%eax),%al
  80122f:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801231:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801234:	8b 45 0c             	mov    0xc(%ebp),%eax
  801237:	01 d0                	add    %edx,%eax
  801239:	8a 00                	mov    (%eax),%al
  80123b:	3c 40                	cmp    $0x40,%al
  80123d:	7e 25                	jle    801264 <str2lower+0x5c>
  80123f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801242:	8b 45 0c             	mov    0xc(%ebp),%eax
  801245:	01 d0                	add    %edx,%eax
  801247:	8a 00                	mov    (%eax),%al
  801249:	3c 5a                	cmp    $0x5a,%al
  80124b:	7f 17                	jg     801264 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  80124d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801250:	8b 45 08             	mov    0x8(%ebp),%eax
  801253:	01 d0                	add    %edx,%eax
  801255:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801258:	8b 55 08             	mov    0x8(%ebp),%edx
  80125b:	01 ca                	add    %ecx,%edx
  80125d:	8a 12                	mov    (%edx),%dl
  80125f:	83 c2 20             	add    $0x20,%edx
  801262:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801264:	ff 45 fc             	incl   -0x4(%ebp)
  801267:	ff 75 0c             	pushl  0xc(%ebp)
  80126a:	e8 01 f8 ff ff       	call   800a70 <strlen>
  80126f:	83 c4 04             	add    $0x4,%esp
  801272:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801275:	7f a6                	jg     80121d <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801277:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80127a:	c9                   	leave  
  80127b:	c3                   	ret    

0080127c <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  80127c:	55                   	push   %ebp
  80127d:	89 e5                	mov    %esp,%ebp
  80127f:	57                   	push   %edi
  801280:	56                   	push   %esi
  801281:	53                   	push   %ebx
  801282:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801285:	8b 45 08             	mov    0x8(%ebp),%eax
  801288:	8b 55 0c             	mov    0xc(%ebp),%edx
  80128b:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80128e:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801291:	8b 7d 18             	mov    0x18(%ebp),%edi
  801294:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801297:	cd 30                	int    $0x30
  801299:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  80129c:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80129f:	83 c4 10             	add    $0x10,%esp
  8012a2:	5b                   	pop    %ebx
  8012a3:	5e                   	pop    %esi
  8012a4:	5f                   	pop    %edi
  8012a5:	5d                   	pop    %ebp
  8012a6:	c3                   	ret    

008012a7 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  8012a7:	55                   	push   %ebp
  8012a8:	89 e5                	mov    %esp,%ebp
  8012aa:	83 ec 04             	sub    $0x4,%esp
  8012ad:	8b 45 10             	mov    0x10(%ebp),%eax
  8012b0:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  8012b3:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8012b6:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8012ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8012bd:	6a 00                	push   $0x0
  8012bf:	51                   	push   %ecx
  8012c0:	52                   	push   %edx
  8012c1:	ff 75 0c             	pushl  0xc(%ebp)
  8012c4:	50                   	push   %eax
  8012c5:	6a 00                	push   $0x0
  8012c7:	e8 b0 ff ff ff       	call   80127c <syscall>
  8012cc:	83 c4 18             	add    $0x18,%esp
}
  8012cf:	90                   	nop
  8012d0:	c9                   	leave  
  8012d1:	c3                   	ret    

008012d2 <sys_cgetc>:

int
sys_cgetc(void)
{
  8012d2:	55                   	push   %ebp
  8012d3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8012d5:	6a 00                	push   $0x0
  8012d7:	6a 00                	push   $0x0
  8012d9:	6a 00                	push   $0x0
  8012db:	6a 00                	push   $0x0
  8012dd:	6a 00                	push   $0x0
  8012df:	6a 02                	push   $0x2
  8012e1:	e8 96 ff ff ff       	call   80127c <syscall>
  8012e6:	83 c4 18             	add    $0x18,%esp
}
  8012e9:	c9                   	leave  
  8012ea:	c3                   	ret    

008012eb <sys_lock_cons>:

void sys_lock_cons(void)
{
  8012eb:	55                   	push   %ebp
  8012ec:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  8012ee:	6a 00                	push   $0x0
  8012f0:	6a 00                	push   $0x0
  8012f2:	6a 00                	push   $0x0
  8012f4:	6a 00                	push   $0x0
  8012f6:	6a 00                	push   $0x0
  8012f8:	6a 03                	push   $0x3
  8012fa:	e8 7d ff ff ff       	call   80127c <syscall>
  8012ff:	83 c4 18             	add    $0x18,%esp
}
  801302:	90                   	nop
  801303:	c9                   	leave  
  801304:	c3                   	ret    

00801305 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801305:	55                   	push   %ebp
  801306:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801308:	6a 00                	push   $0x0
  80130a:	6a 00                	push   $0x0
  80130c:	6a 00                	push   $0x0
  80130e:	6a 00                	push   $0x0
  801310:	6a 00                	push   $0x0
  801312:	6a 04                	push   $0x4
  801314:	e8 63 ff ff ff       	call   80127c <syscall>
  801319:	83 c4 18             	add    $0x18,%esp
}
  80131c:	90                   	nop
  80131d:	c9                   	leave  
  80131e:	c3                   	ret    

0080131f <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  80131f:	55                   	push   %ebp
  801320:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801322:	8b 55 0c             	mov    0xc(%ebp),%edx
  801325:	8b 45 08             	mov    0x8(%ebp),%eax
  801328:	6a 00                	push   $0x0
  80132a:	6a 00                	push   $0x0
  80132c:	6a 00                	push   $0x0
  80132e:	52                   	push   %edx
  80132f:	50                   	push   %eax
  801330:	6a 08                	push   $0x8
  801332:	e8 45 ff ff ff       	call   80127c <syscall>
  801337:	83 c4 18             	add    $0x18,%esp
}
  80133a:	c9                   	leave  
  80133b:	c3                   	ret    

0080133c <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  80133c:	55                   	push   %ebp
  80133d:	89 e5                	mov    %esp,%ebp
  80133f:	56                   	push   %esi
  801340:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801341:	8b 75 18             	mov    0x18(%ebp),%esi
  801344:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801347:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80134a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80134d:	8b 45 08             	mov    0x8(%ebp),%eax
  801350:	56                   	push   %esi
  801351:	53                   	push   %ebx
  801352:	51                   	push   %ecx
  801353:	52                   	push   %edx
  801354:	50                   	push   %eax
  801355:	6a 09                	push   $0x9
  801357:	e8 20 ff ff ff       	call   80127c <syscall>
  80135c:	83 c4 18             	add    $0x18,%esp
}
  80135f:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801362:	5b                   	pop    %ebx
  801363:	5e                   	pop    %esi
  801364:	5d                   	pop    %ebp
  801365:	c3                   	ret    

00801366 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801366:	55                   	push   %ebp
  801367:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801369:	6a 00                	push   $0x0
  80136b:	6a 00                	push   $0x0
  80136d:	6a 00                	push   $0x0
  80136f:	6a 00                	push   $0x0
  801371:	ff 75 08             	pushl  0x8(%ebp)
  801374:	6a 0a                	push   $0xa
  801376:	e8 01 ff ff ff       	call   80127c <syscall>
  80137b:	83 c4 18             	add    $0x18,%esp
}
  80137e:	c9                   	leave  
  80137f:	c3                   	ret    

00801380 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801380:	55                   	push   %ebp
  801381:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801383:	6a 00                	push   $0x0
  801385:	6a 00                	push   $0x0
  801387:	6a 00                	push   $0x0
  801389:	ff 75 0c             	pushl  0xc(%ebp)
  80138c:	ff 75 08             	pushl  0x8(%ebp)
  80138f:	6a 0b                	push   $0xb
  801391:	e8 e6 fe ff ff       	call   80127c <syscall>
  801396:	83 c4 18             	add    $0x18,%esp
}
  801399:	c9                   	leave  
  80139a:	c3                   	ret    

0080139b <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  80139b:	55                   	push   %ebp
  80139c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  80139e:	6a 00                	push   $0x0
  8013a0:	6a 00                	push   $0x0
  8013a2:	6a 00                	push   $0x0
  8013a4:	6a 00                	push   $0x0
  8013a6:	6a 00                	push   $0x0
  8013a8:	6a 0c                	push   $0xc
  8013aa:	e8 cd fe ff ff       	call   80127c <syscall>
  8013af:	83 c4 18             	add    $0x18,%esp
}
  8013b2:	c9                   	leave  
  8013b3:	c3                   	ret    

008013b4 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8013b4:	55                   	push   %ebp
  8013b5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8013b7:	6a 00                	push   $0x0
  8013b9:	6a 00                	push   $0x0
  8013bb:	6a 00                	push   $0x0
  8013bd:	6a 00                	push   $0x0
  8013bf:	6a 00                	push   $0x0
  8013c1:	6a 0d                	push   $0xd
  8013c3:	e8 b4 fe ff ff       	call   80127c <syscall>
  8013c8:	83 c4 18             	add    $0x18,%esp
}
  8013cb:	c9                   	leave  
  8013cc:	c3                   	ret    

008013cd <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  8013cd:	55                   	push   %ebp
  8013ce:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  8013d0:	6a 00                	push   $0x0
  8013d2:	6a 00                	push   $0x0
  8013d4:	6a 00                	push   $0x0
  8013d6:	6a 00                	push   $0x0
  8013d8:	6a 00                	push   $0x0
  8013da:	6a 0e                	push   $0xe
  8013dc:	e8 9b fe ff ff       	call   80127c <syscall>
  8013e1:	83 c4 18             	add    $0x18,%esp
}
  8013e4:	c9                   	leave  
  8013e5:	c3                   	ret    

008013e6 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8013e6:	55                   	push   %ebp
  8013e7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  8013e9:	6a 00                	push   $0x0
  8013eb:	6a 00                	push   $0x0
  8013ed:	6a 00                	push   $0x0
  8013ef:	6a 00                	push   $0x0
  8013f1:	6a 00                	push   $0x0
  8013f3:	6a 0f                	push   $0xf
  8013f5:	e8 82 fe ff ff       	call   80127c <syscall>
  8013fa:	83 c4 18             	add    $0x18,%esp
}
  8013fd:	c9                   	leave  
  8013fe:	c3                   	ret    

008013ff <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8013ff:	55                   	push   %ebp
  801400:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801402:	6a 00                	push   $0x0
  801404:	6a 00                	push   $0x0
  801406:	6a 00                	push   $0x0
  801408:	6a 00                	push   $0x0
  80140a:	ff 75 08             	pushl  0x8(%ebp)
  80140d:	6a 10                	push   $0x10
  80140f:	e8 68 fe ff ff       	call   80127c <syscall>
  801414:	83 c4 18             	add    $0x18,%esp
}
  801417:	c9                   	leave  
  801418:	c3                   	ret    

00801419 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801419:	55                   	push   %ebp
  80141a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  80141c:	6a 00                	push   $0x0
  80141e:	6a 00                	push   $0x0
  801420:	6a 00                	push   $0x0
  801422:	6a 00                	push   $0x0
  801424:	6a 00                	push   $0x0
  801426:	6a 11                	push   $0x11
  801428:	e8 4f fe ff ff       	call   80127c <syscall>
  80142d:	83 c4 18             	add    $0x18,%esp
}
  801430:	90                   	nop
  801431:	c9                   	leave  
  801432:	c3                   	ret    

00801433 <sys_cputc>:

void
sys_cputc(const char c)
{
  801433:	55                   	push   %ebp
  801434:	89 e5                	mov    %esp,%ebp
  801436:	83 ec 04             	sub    $0x4,%esp
  801439:	8b 45 08             	mov    0x8(%ebp),%eax
  80143c:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  80143f:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801443:	6a 00                	push   $0x0
  801445:	6a 00                	push   $0x0
  801447:	6a 00                	push   $0x0
  801449:	6a 00                	push   $0x0
  80144b:	50                   	push   %eax
  80144c:	6a 01                	push   $0x1
  80144e:	e8 29 fe ff ff       	call   80127c <syscall>
  801453:	83 c4 18             	add    $0x18,%esp
}
  801456:	90                   	nop
  801457:	c9                   	leave  
  801458:	c3                   	ret    

00801459 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801459:	55                   	push   %ebp
  80145a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  80145c:	6a 00                	push   $0x0
  80145e:	6a 00                	push   $0x0
  801460:	6a 00                	push   $0x0
  801462:	6a 00                	push   $0x0
  801464:	6a 00                	push   $0x0
  801466:	6a 14                	push   $0x14
  801468:	e8 0f fe ff ff       	call   80127c <syscall>
  80146d:	83 c4 18             	add    $0x18,%esp
}
  801470:	90                   	nop
  801471:	c9                   	leave  
  801472:	c3                   	ret    

00801473 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801473:	55                   	push   %ebp
  801474:	89 e5                	mov    %esp,%ebp
  801476:	83 ec 04             	sub    $0x4,%esp
  801479:	8b 45 10             	mov    0x10(%ebp),%eax
  80147c:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  80147f:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801482:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801486:	8b 45 08             	mov    0x8(%ebp),%eax
  801489:	6a 00                	push   $0x0
  80148b:	51                   	push   %ecx
  80148c:	52                   	push   %edx
  80148d:	ff 75 0c             	pushl  0xc(%ebp)
  801490:	50                   	push   %eax
  801491:	6a 15                	push   $0x15
  801493:	e8 e4 fd ff ff       	call   80127c <syscall>
  801498:	83 c4 18             	add    $0x18,%esp
}
  80149b:	c9                   	leave  
  80149c:	c3                   	ret    

0080149d <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  80149d:	55                   	push   %ebp
  80149e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8014a0:	8b 55 10             	mov    0x10(%ebp),%edx
  8014a3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014a6:	6a 00                	push   $0x0
  8014a8:	6a 00                	push   $0x0
  8014aa:	52                   	push   %edx
  8014ab:	50                   	push   %eax
  8014ac:	ff 75 08             	pushl  0x8(%ebp)
  8014af:	6a 16                	push   $0x16
  8014b1:	e8 c6 fd ff ff       	call   80127c <syscall>
  8014b6:	83 c4 18             	add    $0x18,%esp
}
  8014b9:	c9                   	leave  
  8014ba:	c3                   	ret    

008014bb <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8014bb:	55                   	push   %ebp
  8014bc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8014be:	8b 55 0c             	mov    0xc(%ebp),%edx
  8014c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8014c4:	6a 00                	push   $0x0
  8014c6:	6a 00                	push   $0x0
  8014c8:	6a 00                	push   $0x0
  8014ca:	52                   	push   %edx
  8014cb:	50                   	push   %eax
  8014cc:	6a 17                	push   $0x17
  8014ce:	e8 a9 fd ff ff       	call   80127c <syscall>
  8014d3:	83 c4 18             	add    $0x18,%esp
}
  8014d6:	c9                   	leave  
  8014d7:	c3                   	ret    

008014d8 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  8014d8:	55                   	push   %ebp
  8014d9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8014db:	8b 55 0c             	mov    0xc(%ebp),%edx
  8014de:	8b 45 08             	mov    0x8(%ebp),%eax
  8014e1:	6a 00                	push   $0x0
  8014e3:	6a 00                	push   $0x0
  8014e5:	6a 00                	push   $0x0
  8014e7:	52                   	push   %edx
  8014e8:	50                   	push   %eax
  8014e9:	6a 18                	push   $0x18
  8014eb:	e8 8c fd ff ff       	call   80127c <syscall>
  8014f0:	83 c4 18             	add    $0x18,%esp
}
  8014f3:	c9                   	leave  
  8014f4:	c3                   	ret    

008014f5 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8014f5:	55                   	push   %ebp
  8014f6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8014f8:	8b 45 08             	mov    0x8(%ebp),%eax
  8014fb:	6a 00                	push   $0x0
  8014fd:	ff 75 14             	pushl  0x14(%ebp)
  801500:	ff 75 10             	pushl  0x10(%ebp)
  801503:	ff 75 0c             	pushl  0xc(%ebp)
  801506:	50                   	push   %eax
  801507:	6a 19                	push   $0x19
  801509:	e8 6e fd ff ff       	call   80127c <syscall>
  80150e:	83 c4 18             	add    $0x18,%esp
}
  801511:	c9                   	leave  
  801512:	c3                   	ret    

00801513 <sys_run_env>:

void sys_run_env(int32 envId)
{
  801513:	55                   	push   %ebp
  801514:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801516:	8b 45 08             	mov    0x8(%ebp),%eax
  801519:	6a 00                	push   $0x0
  80151b:	6a 00                	push   $0x0
  80151d:	6a 00                	push   $0x0
  80151f:	6a 00                	push   $0x0
  801521:	50                   	push   %eax
  801522:	6a 1a                	push   $0x1a
  801524:	e8 53 fd ff ff       	call   80127c <syscall>
  801529:	83 c4 18             	add    $0x18,%esp
}
  80152c:	90                   	nop
  80152d:	c9                   	leave  
  80152e:	c3                   	ret    

0080152f <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  80152f:	55                   	push   %ebp
  801530:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801532:	8b 45 08             	mov    0x8(%ebp),%eax
  801535:	6a 00                	push   $0x0
  801537:	6a 00                	push   $0x0
  801539:	6a 00                	push   $0x0
  80153b:	6a 00                	push   $0x0
  80153d:	50                   	push   %eax
  80153e:	6a 1b                	push   $0x1b
  801540:	e8 37 fd ff ff       	call   80127c <syscall>
  801545:	83 c4 18             	add    $0x18,%esp
}
  801548:	c9                   	leave  
  801549:	c3                   	ret    

0080154a <sys_getenvid>:

int32 sys_getenvid(void)
{
  80154a:	55                   	push   %ebp
  80154b:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  80154d:	6a 00                	push   $0x0
  80154f:	6a 00                	push   $0x0
  801551:	6a 00                	push   $0x0
  801553:	6a 00                	push   $0x0
  801555:	6a 00                	push   $0x0
  801557:	6a 05                	push   $0x5
  801559:	e8 1e fd ff ff       	call   80127c <syscall>
  80155e:	83 c4 18             	add    $0x18,%esp
}
  801561:	c9                   	leave  
  801562:	c3                   	ret    

00801563 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801563:	55                   	push   %ebp
  801564:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801566:	6a 00                	push   $0x0
  801568:	6a 00                	push   $0x0
  80156a:	6a 00                	push   $0x0
  80156c:	6a 00                	push   $0x0
  80156e:	6a 00                	push   $0x0
  801570:	6a 06                	push   $0x6
  801572:	e8 05 fd ff ff       	call   80127c <syscall>
  801577:	83 c4 18             	add    $0x18,%esp
}
  80157a:	c9                   	leave  
  80157b:	c3                   	ret    

0080157c <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  80157c:	55                   	push   %ebp
  80157d:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  80157f:	6a 00                	push   $0x0
  801581:	6a 00                	push   $0x0
  801583:	6a 00                	push   $0x0
  801585:	6a 00                	push   $0x0
  801587:	6a 00                	push   $0x0
  801589:	6a 07                	push   $0x7
  80158b:	e8 ec fc ff ff       	call   80127c <syscall>
  801590:	83 c4 18             	add    $0x18,%esp
}
  801593:	c9                   	leave  
  801594:	c3                   	ret    

00801595 <sys_exit_env>:


void sys_exit_env(void)
{
  801595:	55                   	push   %ebp
  801596:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801598:	6a 00                	push   $0x0
  80159a:	6a 00                	push   $0x0
  80159c:	6a 00                	push   $0x0
  80159e:	6a 00                	push   $0x0
  8015a0:	6a 00                	push   $0x0
  8015a2:	6a 1c                	push   $0x1c
  8015a4:	e8 d3 fc ff ff       	call   80127c <syscall>
  8015a9:	83 c4 18             	add    $0x18,%esp
}
  8015ac:	90                   	nop
  8015ad:	c9                   	leave  
  8015ae:	c3                   	ret    

008015af <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8015af:	55                   	push   %ebp
  8015b0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8015b2:	6a 00                	push   $0x0
  8015b4:	6a 00                	push   $0x0
  8015b6:	ff 75 10             	pushl  0x10(%ebp)
  8015b9:	ff 75 0c             	pushl  0xc(%ebp)
  8015bc:	ff 75 08             	pushl  0x8(%ebp)
  8015bf:	6a 13                	push   $0x13
  8015c1:	e8 b6 fc ff ff       	call   80127c <syscall>
  8015c6:	83 c4 18             	add    $0x18,%esp
	return ;
  8015c9:	90                   	nop
}
  8015ca:	c9                   	leave  
  8015cb:	c3                   	ret    

008015cc <sys_rcr2>:
uint32 sys_rcr2()
{
  8015cc:	55                   	push   %ebp
  8015cd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8015cf:	6a 00                	push   $0x0
  8015d1:	6a 00                	push   $0x0
  8015d3:	6a 00                	push   $0x0
  8015d5:	6a 00                	push   $0x0
  8015d7:	6a 00                	push   $0x0
  8015d9:	6a 1e                	push   $0x1e
  8015db:	e8 9c fc ff ff       	call   80127c <syscall>
  8015e0:	83 c4 18             	add    $0x18,%esp
}
  8015e3:	c9                   	leave  
  8015e4:	c3                   	ret    

008015e5 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8015e5:	55                   	push   %ebp
  8015e6:	89 e5                	mov    %esp,%ebp
  8015e8:	83 ec 04             	sub    $0x4,%esp
  8015eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8015ee:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8015f1:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8015f5:	6a 00                	push   $0x0
  8015f7:	6a 00                	push   $0x0
  8015f9:	6a 00                	push   $0x0
  8015fb:	6a 00                	push   $0x0
  8015fd:	50                   	push   %eax
  8015fe:	6a 1f                	push   $0x1f
  801600:	e8 77 fc ff ff       	call   80127c <syscall>
  801605:	83 c4 18             	add    $0x18,%esp
	return ;
  801608:	90                   	nop
}
  801609:	c9                   	leave  
  80160a:	c3                   	ret    

0080160b <rsttst>:
void rsttst()
{
  80160b:	55                   	push   %ebp
  80160c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  80160e:	6a 00                	push   $0x0
  801610:	6a 00                	push   $0x0
  801612:	6a 00                	push   $0x0
  801614:	6a 00                	push   $0x0
  801616:	6a 00                	push   $0x0
  801618:	6a 21                	push   $0x21
  80161a:	e8 5d fc ff ff       	call   80127c <syscall>
  80161f:	83 c4 18             	add    $0x18,%esp
	return ;
  801622:	90                   	nop
}
  801623:	c9                   	leave  
  801624:	c3                   	ret    

00801625 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801625:	55                   	push   %ebp
  801626:	89 e5                	mov    %esp,%ebp
  801628:	83 ec 04             	sub    $0x4,%esp
  80162b:	8b 45 14             	mov    0x14(%ebp),%eax
  80162e:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801631:	8b 55 18             	mov    0x18(%ebp),%edx
  801634:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801638:	52                   	push   %edx
  801639:	50                   	push   %eax
  80163a:	ff 75 10             	pushl  0x10(%ebp)
  80163d:	ff 75 0c             	pushl  0xc(%ebp)
  801640:	ff 75 08             	pushl  0x8(%ebp)
  801643:	6a 20                	push   $0x20
  801645:	e8 32 fc ff ff       	call   80127c <syscall>
  80164a:	83 c4 18             	add    $0x18,%esp
	return ;
  80164d:	90                   	nop
}
  80164e:	c9                   	leave  
  80164f:	c3                   	ret    

00801650 <chktst>:
void chktst(uint32 n)
{
  801650:	55                   	push   %ebp
  801651:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801653:	6a 00                	push   $0x0
  801655:	6a 00                	push   $0x0
  801657:	6a 00                	push   $0x0
  801659:	6a 00                	push   $0x0
  80165b:	ff 75 08             	pushl  0x8(%ebp)
  80165e:	6a 22                	push   $0x22
  801660:	e8 17 fc ff ff       	call   80127c <syscall>
  801665:	83 c4 18             	add    $0x18,%esp
	return ;
  801668:	90                   	nop
}
  801669:	c9                   	leave  
  80166a:	c3                   	ret    

0080166b <inctst>:

void inctst()
{
  80166b:	55                   	push   %ebp
  80166c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  80166e:	6a 00                	push   $0x0
  801670:	6a 00                	push   $0x0
  801672:	6a 00                	push   $0x0
  801674:	6a 00                	push   $0x0
  801676:	6a 00                	push   $0x0
  801678:	6a 23                	push   $0x23
  80167a:	e8 fd fb ff ff       	call   80127c <syscall>
  80167f:	83 c4 18             	add    $0x18,%esp
	return ;
  801682:	90                   	nop
}
  801683:	c9                   	leave  
  801684:	c3                   	ret    

00801685 <gettst>:
uint32 gettst()
{
  801685:	55                   	push   %ebp
  801686:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801688:	6a 00                	push   $0x0
  80168a:	6a 00                	push   $0x0
  80168c:	6a 00                	push   $0x0
  80168e:	6a 00                	push   $0x0
  801690:	6a 00                	push   $0x0
  801692:	6a 24                	push   $0x24
  801694:	e8 e3 fb ff ff       	call   80127c <syscall>
  801699:	83 c4 18             	add    $0x18,%esp
}
  80169c:	c9                   	leave  
  80169d:	c3                   	ret    

0080169e <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  80169e:	55                   	push   %ebp
  80169f:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  8016a1:	6a 00                	push   $0x0
  8016a3:	6a 00                	push   $0x0
  8016a5:	6a 00                	push   $0x0
  8016a7:	6a 00                	push   $0x0
  8016a9:	6a 00                	push   $0x0
  8016ab:	6a 25                	push   $0x25
  8016ad:	e8 ca fb ff ff       	call   80127c <syscall>
  8016b2:	83 c4 18             	add    $0x18,%esp
  8016b5:	a3 38 69 99 00       	mov    %eax,0x996938
	return uheapPlaceStrategy ;
  8016ba:	a1 38 69 99 00       	mov    0x996938,%eax
}
  8016bf:	c9                   	leave  
  8016c0:	c3                   	ret    

008016c1 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  8016c1:	55                   	push   %ebp
  8016c2:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8016c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8016c7:	a3 38 69 99 00       	mov    %eax,0x996938
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8016cc:	6a 00                	push   $0x0
  8016ce:	6a 00                	push   $0x0
  8016d0:	6a 00                	push   $0x0
  8016d2:	6a 00                	push   $0x0
  8016d4:	ff 75 08             	pushl  0x8(%ebp)
  8016d7:	6a 26                	push   $0x26
  8016d9:	e8 9e fb ff ff       	call   80127c <syscall>
  8016de:	83 c4 18             	add    $0x18,%esp
	return ;
  8016e1:	90                   	nop
}
  8016e2:	c9                   	leave  
  8016e3:	c3                   	ret    

008016e4 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8016e4:	55                   	push   %ebp
  8016e5:	89 e5                	mov    %esp,%ebp
  8016e7:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8016e8:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8016eb:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8016ee:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016f1:	8b 45 08             	mov    0x8(%ebp),%eax
  8016f4:	6a 00                	push   $0x0
  8016f6:	53                   	push   %ebx
  8016f7:	51                   	push   %ecx
  8016f8:	52                   	push   %edx
  8016f9:	50                   	push   %eax
  8016fa:	6a 27                	push   $0x27
  8016fc:	e8 7b fb ff ff       	call   80127c <syscall>
  801701:	83 c4 18             	add    $0x18,%esp
}
  801704:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801707:	c9                   	leave  
  801708:	c3                   	ret    

00801709 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801709:	55                   	push   %ebp
  80170a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  80170c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80170f:	8b 45 08             	mov    0x8(%ebp),%eax
  801712:	6a 00                	push   $0x0
  801714:	6a 00                	push   $0x0
  801716:	6a 00                	push   $0x0
  801718:	52                   	push   %edx
  801719:	50                   	push   %eax
  80171a:	6a 28                	push   $0x28
  80171c:	e8 5b fb ff ff       	call   80127c <syscall>
  801721:	83 c4 18             	add    $0x18,%esp
}
  801724:	c9                   	leave  
  801725:	c3                   	ret    

00801726 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801726:	55                   	push   %ebp
  801727:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801729:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80172c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80172f:	8b 45 08             	mov    0x8(%ebp),%eax
  801732:	6a 00                	push   $0x0
  801734:	51                   	push   %ecx
  801735:	ff 75 10             	pushl  0x10(%ebp)
  801738:	52                   	push   %edx
  801739:	50                   	push   %eax
  80173a:	6a 29                	push   $0x29
  80173c:	e8 3b fb ff ff       	call   80127c <syscall>
  801741:	83 c4 18             	add    $0x18,%esp
}
  801744:	c9                   	leave  
  801745:	c3                   	ret    

00801746 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801746:	55                   	push   %ebp
  801747:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801749:	6a 00                	push   $0x0
  80174b:	6a 00                	push   $0x0
  80174d:	ff 75 10             	pushl  0x10(%ebp)
  801750:	ff 75 0c             	pushl  0xc(%ebp)
  801753:	ff 75 08             	pushl  0x8(%ebp)
  801756:	6a 12                	push   $0x12
  801758:	e8 1f fb ff ff       	call   80127c <syscall>
  80175d:	83 c4 18             	add    $0x18,%esp
	return ;
  801760:	90                   	nop
}
  801761:	c9                   	leave  
  801762:	c3                   	ret    

00801763 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801763:	55                   	push   %ebp
  801764:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801766:	8b 55 0c             	mov    0xc(%ebp),%edx
  801769:	8b 45 08             	mov    0x8(%ebp),%eax
  80176c:	6a 00                	push   $0x0
  80176e:	6a 00                	push   $0x0
  801770:	6a 00                	push   $0x0
  801772:	52                   	push   %edx
  801773:	50                   	push   %eax
  801774:	6a 2a                	push   $0x2a
  801776:	e8 01 fb ff ff       	call   80127c <syscall>
  80177b:	83 c4 18             	add    $0x18,%esp
	return;
  80177e:	90                   	nop
}
  80177f:	c9                   	leave  
  801780:	c3                   	ret    

00801781 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801781:	55                   	push   %ebp
  801782:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801784:	6a 00                	push   $0x0
  801786:	6a 00                	push   $0x0
  801788:	6a 00                	push   $0x0
  80178a:	6a 00                	push   $0x0
  80178c:	6a 00                	push   $0x0
  80178e:	6a 2b                	push   $0x2b
  801790:	e8 e7 fa ff ff       	call   80127c <syscall>
  801795:	83 c4 18             	add    $0x18,%esp
}
  801798:	c9                   	leave  
  801799:	c3                   	ret    

0080179a <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  80179a:	55                   	push   %ebp
  80179b:	89 e5                	mov    %esp,%ebp
  80179d:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  8017a0:	83 ec 04             	sub    $0x4,%esp
  8017a3:	68 48 22 80 00       	push   $0x802248
  8017a8:	68 0a 01 00 00       	push   $0x10a
  8017ad:	68 58 22 80 00       	push   $0x802258
  8017b2:	e8 38 00 00 00       	call   8017ef <_panic>

008017b7 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  8017b7:	55                   	push   %ebp
  8017b8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  8017ba:	6a 00                	push   $0x0
  8017bc:	6a 00                	push   $0x0
  8017be:	6a 00                	push   $0x0
  8017c0:	ff 75 0c             	pushl  0xc(%ebp)
  8017c3:	ff 75 08             	pushl  0x8(%ebp)
  8017c6:	6a 33                	push   $0x33
  8017c8:	e8 af fa ff ff       	call   80127c <syscall>
  8017cd:	83 c4 18             	add    $0x18,%esp
	return;
  8017d0:	90                   	nop
}
  8017d1:	c9                   	leave  
  8017d2:	c3                   	ret    

008017d3 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  8017d3:	55                   	push   %ebp
  8017d4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  8017d6:	6a 00                	push   $0x0
  8017d8:	6a 00                	push   $0x0
  8017da:	6a 00                	push   $0x0
  8017dc:	ff 75 0c             	pushl  0xc(%ebp)
  8017df:	ff 75 08             	pushl  0x8(%ebp)
  8017e2:	6a 34                	push   $0x34
  8017e4:	e8 93 fa ff ff       	call   80127c <syscall>
  8017e9:	83 c4 18             	add    $0x18,%esp
	return ;
  8017ec:	90                   	nop
}
  8017ed:	c9                   	leave  
  8017ee:	c3                   	ret    

008017ef <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  8017ef:	55                   	push   %ebp
  8017f0:	89 e5                	mov    %esp,%ebp
  8017f2:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  8017f5:	8d 45 10             	lea    0x10(%ebp),%eax
  8017f8:	83 c0 04             	add    $0x4,%eax
  8017fb:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8017fe:	a1 2c 6a a1 00       	mov    0xa16a2c,%eax
  801803:	85 c0                	test   %eax,%eax
  801805:	74 16                	je     80181d <_panic+0x2e>
		cprintf("%s: ", argv0);
  801807:	a1 2c 6a a1 00       	mov    0xa16a2c,%eax
  80180c:	83 ec 08             	sub    $0x8,%esp
  80180f:	50                   	push   %eax
  801810:	68 68 22 80 00       	push   $0x802268
  801815:	e8 7d eb ff ff       	call   800397 <cprintf>
  80181a:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  80181d:	a1 04 30 80 00       	mov    0x803004,%eax
  801822:	83 ec 0c             	sub    $0xc,%esp
  801825:	ff 75 0c             	pushl  0xc(%ebp)
  801828:	ff 75 08             	pushl  0x8(%ebp)
  80182b:	50                   	push   %eax
  80182c:	68 70 22 80 00       	push   $0x802270
  801831:	6a 74                	push   $0x74
  801833:	e8 8c eb ff ff       	call   8003c4 <cprintf_colored>
  801838:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  80183b:	8b 45 10             	mov    0x10(%ebp),%eax
  80183e:	83 ec 08             	sub    $0x8,%esp
  801841:	ff 75 f4             	pushl  -0xc(%ebp)
  801844:	50                   	push   %eax
  801845:	e8 de ea ff ff       	call   800328 <vcprintf>
  80184a:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  80184d:	83 ec 08             	sub    $0x8,%esp
  801850:	6a 00                	push   $0x0
  801852:	68 98 22 80 00       	push   $0x802298
  801857:	e8 cc ea ff ff       	call   800328 <vcprintf>
  80185c:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  80185f:	e8 45 ea ff ff       	call   8002a9 <exit>

	// should not return here
	while (1) ;
  801864:	eb fe                	jmp    801864 <_panic+0x75>

00801866 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  801866:	55                   	push   %ebp
  801867:	89 e5                	mov    %esp,%ebp
  801869:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  80186c:	a1 20 30 80 00       	mov    0x803020,%eax
  801871:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801877:	8b 45 0c             	mov    0xc(%ebp),%eax
  80187a:	39 c2                	cmp    %eax,%edx
  80187c:	74 14                	je     801892 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  80187e:	83 ec 04             	sub    $0x4,%esp
  801881:	68 9c 22 80 00       	push   $0x80229c
  801886:	6a 26                	push   $0x26
  801888:	68 e8 22 80 00       	push   $0x8022e8
  80188d:	e8 5d ff ff ff       	call   8017ef <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  801892:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  801899:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8018a0:	e9 c5 00 00 00       	jmp    80196a <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  8018a5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018a8:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8018af:	8b 45 08             	mov    0x8(%ebp),%eax
  8018b2:	01 d0                	add    %edx,%eax
  8018b4:	8b 00                	mov    (%eax),%eax
  8018b6:	85 c0                	test   %eax,%eax
  8018b8:	75 08                	jne    8018c2 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  8018ba:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  8018bd:	e9 a5 00 00 00       	jmp    801967 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  8018c2:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8018c9:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8018d0:	eb 69                	jmp    80193b <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  8018d2:	a1 20 30 80 00       	mov    0x803020,%eax
  8018d7:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8018dd:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8018e0:	89 d0                	mov    %edx,%eax
  8018e2:	01 c0                	add    %eax,%eax
  8018e4:	01 d0                	add    %edx,%eax
  8018e6:	c1 e0 03             	shl    $0x3,%eax
  8018e9:	01 c8                	add    %ecx,%eax
  8018eb:	8a 40 04             	mov    0x4(%eax),%al
  8018ee:	84 c0                	test   %al,%al
  8018f0:	75 46                	jne    801938 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8018f2:	a1 20 30 80 00       	mov    0x803020,%eax
  8018f7:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8018fd:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801900:	89 d0                	mov    %edx,%eax
  801902:	01 c0                	add    %eax,%eax
  801904:	01 d0                	add    %edx,%eax
  801906:	c1 e0 03             	shl    $0x3,%eax
  801909:	01 c8                	add    %ecx,%eax
  80190b:	8b 00                	mov    (%eax),%eax
  80190d:	89 45 dc             	mov    %eax,-0x24(%ebp)
  801910:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801913:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801918:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  80191a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80191d:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  801924:	8b 45 08             	mov    0x8(%ebp),%eax
  801927:	01 c8                	add    %ecx,%eax
  801929:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80192b:	39 c2                	cmp    %eax,%edx
  80192d:	75 09                	jne    801938 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  80192f:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  801936:	eb 15                	jmp    80194d <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801938:	ff 45 e8             	incl   -0x18(%ebp)
  80193b:	a1 20 30 80 00       	mov    0x803020,%eax
  801940:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801946:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801949:	39 c2                	cmp    %eax,%edx
  80194b:	77 85                	ja     8018d2 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  80194d:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801951:	75 14                	jne    801967 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  801953:	83 ec 04             	sub    $0x4,%esp
  801956:	68 f4 22 80 00       	push   $0x8022f4
  80195b:	6a 3a                	push   $0x3a
  80195d:	68 e8 22 80 00       	push   $0x8022e8
  801962:	e8 88 fe ff ff       	call   8017ef <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  801967:	ff 45 f0             	incl   -0x10(%ebp)
  80196a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80196d:	3b 45 0c             	cmp    0xc(%ebp),%eax
  801970:	0f 8c 2f ff ff ff    	jl     8018a5 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  801976:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80197d:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  801984:	eb 26                	jmp    8019ac <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  801986:	a1 20 30 80 00       	mov    0x803020,%eax
  80198b:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801991:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801994:	89 d0                	mov    %edx,%eax
  801996:	01 c0                	add    %eax,%eax
  801998:	01 d0                	add    %edx,%eax
  80199a:	c1 e0 03             	shl    $0x3,%eax
  80199d:	01 c8                	add    %ecx,%eax
  80199f:	8a 40 04             	mov    0x4(%eax),%al
  8019a2:	3c 01                	cmp    $0x1,%al
  8019a4:	75 03                	jne    8019a9 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  8019a6:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8019a9:	ff 45 e0             	incl   -0x20(%ebp)
  8019ac:	a1 20 30 80 00       	mov    0x803020,%eax
  8019b1:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8019b7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8019ba:	39 c2                	cmp    %eax,%edx
  8019bc:	77 c8                	ja     801986 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  8019be:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8019c1:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8019c4:	74 14                	je     8019da <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  8019c6:	83 ec 04             	sub    $0x4,%esp
  8019c9:	68 48 23 80 00       	push   $0x802348
  8019ce:	6a 44                	push   $0x44
  8019d0:	68 e8 22 80 00       	push   $0x8022e8
  8019d5:	e8 15 fe ff ff       	call   8017ef <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  8019da:	90                   	nop
  8019db:	c9                   	leave  
  8019dc:	c3                   	ret    
  8019dd:	66 90                	xchg   %ax,%ax
  8019df:	90                   	nop

008019e0 <__udivdi3>:
  8019e0:	55                   	push   %ebp
  8019e1:	57                   	push   %edi
  8019e2:	56                   	push   %esi
  8019e3:	53                   	push   %ebx
  8019e4:	83 ec 1c             	sub    $0x1c,%esp
  8019e7:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  8019eb:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  8019ef:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8019f3:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  8019f7:	89 ca                	mov    %ecx,%edx
  8019f9:	89 f8                	mov    %edi,%eax
  8019fb:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  8019ff:	85 f6                	test   %esi,%esi
  801a01:	75 2d                	jne    801a30 <__udivdi3+0x50>
  801a03:	39 cf                	cmp    %ecx,%edi
  801a05:	77 65                	ja     801a6c <__udivdi3+0x8c>
  801a07:	89 fd                	mov    %edi,%ebp
  801a09:	85 ff                	test   %edi,%edi
  801a0b:	75 0b                	jne    801a18 <__udivdi3+0x38>
  801a0d:	b8 01 00 00 00       	mov    $0x1,%eax
  801a12:	31 d2                	xor    %edx,%edx
  801a14:	f7 f7                	div    %edi
  801a16:	89 c5                	mov    %eax,%ebp
  801a18:	31 d2                	xor    %edx,%edx
  801a1a:	89 c8                	mov    %ecx,%eax
  801a1c:	f7 f5                	div    %ebp
  801a1e:	89 c1                	mov    %eax,%ecx
  801a20:	89 d8                	mov    %ebx,%eax
  801a22:	f7 f5                	div    %ebp
  801a24:	89 cf                	mov    %ecx,%edi
  801a26:	89 fa                	mov    %edi,%edx
  801a28:	83 c4 1c             	add    $0x1c,%esp
  801a2b:	5b                   	pop    %ebx
  801a2c:	5e                   	pop    %esi
  801a2d:	5f                   	pop    %edi
  801a2e:	5d                   	pop    %ebp
  801a2f:	c3                   	ret    
  801a30:	39 ce                	cmp    %ecx,%esi
  801a32:	77 28                	ja     801a5c <__udivdi3+0x7c>
  801a34:	0f bd fe             	bsr    %esi,%edi
  801a37:	83 f7 1f             	xor    $0x1f,%edi
  801a3a:	75 40                	jne    801a7c <__udivdi3+0x9c>
  801a3c:	39 ce                	cmp    %ecx,%esi
  801a3e:	72 0a                	jb     801a4a <__udivdi3+0x6a>
  801a40:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801a44:	0f 87 9e 00 00 00    	ja     801ae8 <__udivdi3+0x108>
  801a4a:	b8 01 00 00 00       	mov    $0x1,%eax
  801a4f:	89 fa                	mov    %edi,%edx
  801a51:	83 c4 1c             	add    $0x1c,%esp
  801a54:	5b                   	pop    %ebx
  801a55:	5e                   	pop    %esi
  801a56:	5f                   	pop    %edi
  801a57:	5d                   	pop    %ebp
  801a58:	c3                   	ret    
  801a59:	8d 76 00             	lea    0x0(%esi),%esi
  801a5c:	31 ff                	xor    %edi,%edi
  801a5e:	31 c0                	xor    %eax,%eax
  801a60:	89 fa                	mov    %edi,%edx
  801a62:	83 c4 1c             	add    $0x1c,%esp
  801a65:	5b                   	pop    %ebx
  801a66:	5e                   	pop    %esi
  801a67:	5f                   	pop    %edi
  801a68:	5d                   	pop    %ebp
  801a69:	c3                   	ret    
  801a6a:	66 90                	xchg   %ax,%ax
  801a6c:	89 d8                	mov    %ebx,%eax
  801a6e:	f7 f7                	div    %edi
  801a70:	31 ff                	xor    %edi,%edi
  801a72:	89 fa                	mov    %edi,%edx
  801a74:	83 c4 1c             	add    $0x1c,%esp
  801a77:	5b                   	pop    %ebx
  801a78:	5e                   	pop    %esi
  801a79:	5f                   	pop    %edi
  801a7a:	5d                   	pop    %ebp
  801a7b:	c3                   	ret    
  801a7c:	bd 20 00 00 00       	mov    $0x20,%ebp
  801a81:	89 eb                	mov    %ebp,%ebx
  801a83:	29 fb                	sub    %edi,%ebx
  801a85:	89 f9                	mov    %edi,%ecx
  801a87:	d3 e6                	shl    %cl,%esi
  801a89:	89 c5                	mov    %eax,%ebp
  801a8b:	88 d9                	mov    %bl,%cl
  801a8d:	d3 ed                	shr    %cl,%ebp
  801a8f:	89 e9                	mov    %ebp,%ecx
  801a91:	09 f1                	or     %esi,%ecx
  801a93:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801a97:	89 f9                	mov    %edi,%ecx
  801a99:	d3 e0                	shl    %cl,%eax
  801a9b:	89 c5                	mov    %eax,%ebp
  801a9d:	89 d6                	mov    %edx,%esi
  801a9f:	88 d9                	mov    %bl,%cl
  801aa1:	d3 ee                	shr    %cl,%esi
  801aa3:	89 f9                	mov    %edi,%ecx
  801aa5:	d3 e2                	shl    %cl,%edx
  801aa7:	8b 44 24 08          	mov    0x8(%esp),%eax
  801aab:	88 d9                	mov    %bl,%cl
  801aad:	d3 e8                	shr    %cl,%eax
  801aaf:	09 c2                	or     %eax,%edx
  801ab1:	89 d0                	mov    %edx,%eax
  801ab3:	89 f2                	mov    %esi,%edx
  801ab5:	f7 74 24 0c          	divl   0xc(%esp)
  801ab9:	89 d6                	mov    %edx,%esi
  801abb:	89 c3                	mov    %eax,%ebx
  801abd:	f7 e5                	mul    %ebp
  801abf:	39 d6                	cmp    %edx,%esi
  801ac1:	72 19                	jb     801adc <__udivdi3+0xfc>
  801ac3:	74 0b                	je     801ad0 <__udivdi3+0xf0>
  801ac5:	89 d8                	mov    %ebx,%eax
  801ac7:	31 ff                	xor    %edi,%edi
  801ac9:	e9 58 ff ff ff       	jmp    801a26 <__udivdi3+0x46>
  801ace:	66 90                	xchg   %ax,%ax
  801ad0:	8b 54 24 08          	mov    0x8(%esp),%edx
  801ad4:	89 f9                	mov    %edi,%ecx
  801ad6:	d3 e2                	shl    %cl,%edx
  801ad8:	39 c2                	cmp    %eax,%edx
  801ada:	73 e9                	jae    801ac5 <__udivdi3+0xe5>
  801adc:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801adf:	31 ff                	xor    %edi,%edi
  801ae1:	e9 40 ff ff ff       	jmp    801a26 <__udivdi3+0x46>
  801ae6:	66 90                	xchg   %ax,%ax
  801ae8:	31 c0                	xor    %eax,%eax
  801aea:	e9 37 ff ff ff       	jmp    801a26 <__udivdi3+0x46>
  801aef:	90                   	nop

00801af0 <__umoddi3>:
  801af0:	55                   	push   %ebp
  801af1:	57                   	push   %edi
  801af2:	56                   	push   %esi
  801af3:	53                   	push   %ebx
  801af4:	83 ec 1c             	sub    $0x1c,%esp
  801af7:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801afb:	8b 74 24 34          	mov    0x34(%esp),%esi
  801aff:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801b03:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801b07:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801b0b:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801b0f:	89 f3                	mov    %esi,%ebx
  801b11:	89 fa                	mov    %edi,%edx
  801b13:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801b17:	89 34 24             	mov    %esi,(%esp)
  801b1a:	85 c0                	test   %eax,%eax
  801b1c:	75 1a                	jne    801b38 <__umoddi3+0x48>
  801b1e:	39 f7                	cmp    %esi,%edi
  801b20:	0f 86 a2 00 00 00    	jbe    801bc8 <__umoddi3+0xd8>
  801b26:	89 c8                	mov    %ecx,%eax
  801b28:	89 f2                	mov    %esi,%edx
  801b2a:	f7 f7                	div    %edi
  801b2c:	89 d0                	mov    %edx,%eax
  801b2e:	31 d2                	xor    %edx,%edx
  801b30:	83 c4 1c             	add    $0x1c,%esp
  801b33:	5b                   	pop    %ebx
  801b34:	5e                   	pop    %esi
  801b35:	5f                   	pop    %edi
  801b36:	5d                   	pop    %ebp
  801b37:	c3                   	ret    
  801b38:	39 f0                	cmp    %esi,%eax
  801b3a:	0f 87 ac 00 00 00    	ja     801bec <__umoddi3+0xfc>
  801b40:	0f bd e8             	bsr    %eax,%ebp
  801b43:	83 f5 1f             	xor    $0x1f,%ebp
  801b46:	0f 84 ac 00 00 00    	je     801bf8 <__umoddi3+0x108>
  801b4c:	bf 20 00 00 00       	mov    $0x20,%edi
  801b51:	29 ef                	sub    %ebp,%edi
  801b53:	89 fe                	mov    %edi,%esi
  801b55:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801b59:	89 e9                	mov    %ebp,%ecx
  801b5b:	d3 e0                	shl    %cl,%eax
  801b5d:	89 d7                	mov    %edx,%edi
  801b5f:	89 f1                	mov    %esi,%ecx
  801b61:	d3 ef                	shr    %cl,%edi
  801b63:	09 c7                	or     %eax,%edi
  801b65:	89 e9                	mov    %ebp,%ecx
  801b67:	d3 e2                	shl    %cl,%edx
  801b69:	89 14 24             	mov    %edx,(%esp)
  801b6c:	89 d8                	mov    %ebx,%eax
  801b6e:	d3 e0                	shl    %cl,%eax
  801b70:	89 c2                	mov    %eax,%edx
  801b72:	8b 44 24 08          	mov    0x8(%esp),%eax
  801b76:	d3 e0                	shl    %cl,%eax
  801b78:	89 44 24 04          	mov    %eax,0x4(%esp)
  801b7c:	8b 44 24 08          	mov    0x8(%esp),%eax
  801b80:	89 f1                	mov    %esi,%ecx
  801b82:	d3 e8                	shr    %cl,%eax
  801b84:	09 d0                	or     %edx,%eax
  801b86:	d3 eb                	shr    %cl,%ebx
  801b88:	89 da                	mov    %ebx,%edx
  801b8a:	f7 f7                	div    %edi
  801b8c:	89 d3                	mov    %edx,%ebx
  801b8e:	f7 24 24             	mull   (%esp)
  801b91:	89 c6                	mov    %eax,%esi
  801b93:	89 d1                	mov    %edx,%ecx
  801b95:	39 d3                	cmp    %edx,%ebx
  801b97:	0f 82 87 00 00 00    	jb     801c24 <__umoddi3+0x134>
  801b9d:	0f 84 91 00 00 00    	je     801c34 <__umoddi3+0x144>
  801ba3:	8b 54 24 04          	mov    0x4(%esp),%edx
  801ba7:	29 f2                	sub    %esi,%edx
  801ba9:	19 cb                	sbb    %ecx,%ebx
  801bab:	89 d8                	mov    %ebx,%eax
  801bad:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801bb1:	d3 e0                	shl    %cl,%eax
  801bb3:	89 e9                	mov    %ebp,%ecx
  801bb5:	d3 ea                	shr    %cl,%edx
  801bb7:	09 d0                	or     %edx,%eax
  801bb9:	89 e9                	mov    %ebp,%ecx
  801bbb:	d3 eb                	shr    %cl,%ebx
  801bbd:	89 da                	mov    %ebx,%edx
  801bbf:	83 c4 1c             	add    $0x1c,%esp
  801bc2:	5b                   	pop    %ebx
  801bc3:	5e                   	pop    %esi
  801bc4:	5f                   	pop    %edi
  801bc5:	5d                   	pop    %ebp
  801bc6:	c3                   	ret    
  801bc7:	90                   	nop
  801bc8:	89 fd                	mov    %edi,%ebp
  801bca:	85 ff                	test   %edi,%edi
  801bcc:	75 0b                	jne    801bd9 <__umoddi3+0xe9>
  801bce:	b8 01 00 00 00       	mov    $0x1,%eax
  801bd3:	31 d2                	xor    %edx,%edx
  801bd5:	f7 f7                	div    %edi
  801bd7:	89 c5                	mov    %eax,%ebp
  801bd9:	89 f0                	mov    %esi,%eax
  801bdb:	31 d2                	xor    %edx,%edx
  801bdd:	f7 f5                	div    %ebp
  801bdf:	89 c8                	mov    %ecx,%eax
  801be1:	f7 f5                	div    %ebp
  801be3:	89 d0                	mov    %edx,%eax
  801be5:	e9 44 ff ff ff       	jmp    801b2e <__umoddi3+0x3e>
  801bea:	66 90                	xchg   %ax,%ax
  801bec:	89 c8                	mov    %ecx,%eax
  801bee:	89 f2                	mov    %esi,%edx
  801bf0:	83 c4 1c             	add    $0x1c,%esp
  801bf3:	5b                   	pop    %ebx
  801bf4:	5e                   	pop    %esi
  801bf5:	5f                   	pop    %edi
  801bf6:	5d                   	pop    %ebp
  801bf7:	c3                   	ret    
  801bf8:	3b 04 24             	cmp    (%esp),%eax
  801bfb:	72 06                	jb     801c03 <__umoddi3+0x113>
  801bfd:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801c01:	77 0f                	ja     801c12 <__umoddi3+0x122>
  801c03:	89 f2                	mov    %esi,%edx
  801c05:	29 f9                	sub    %edi,%ecx
  801c07:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801c0b:	89 14 24             	mov    %edx,(%esp)
  801c0e:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801c12:	8b 44 24 04          	mov    0x4(%esp),%eax
  801c16:	8b 14 24             	mov    (%esp),%edx
  801c19:	83 c4 1c             	add    $0x1c,%esp
  801c1c:	5b                   	pop    %ebx
  801c1d:	5e                   	pop    %esi
  801c1e:	5f                   	pop    %edi
  801c1f:	5d                   	pop    %ebp
  801c20:	c3                   	ret    
  801c21:	8d 76 00             	lea    0x0(%esi),%esi
  801c24:	2b 04 24             	sub    (%esp),%eax
  801c27:	19 fa                	sbb    %edi,%edx
  801c29:	89 d1                	mov    %edx,%ecx
  801c2b:	89 c6                	mov    %eax,%esi
  801c2d:	e9 71 ff ff ff       	jmp    801ba3 <__umoddi3+0xb3>
  801c32:	66 90                	xchg   %ax,%ax
  801c34:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801c38:	72 ea                	jb     801c24 <__umoddi3+0x134>
  801c3a:	89 d9                	mov    %ebx,%ecx
  801c3c:	e9 62 ff ff ff       	jmp    801ba3 <__umoddi3+0xb3>
