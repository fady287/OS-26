
obj/user/fos_static_data_section:     file format elf32-i386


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
  800031:	e8 1b 00 00 00       	call   800051 <libmain>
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
  800046:	e8 d5 03 00 00       	call   800420 <atomic_cprintf>
  80004b:	83 c4 10             	add    $0x10,%esp
	
	return;	
  80004e:	90                   	nop
}
  80004f:	c9                   	leave  
  800050:	c3                   	ret    

00800051 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  800051:	55                   	push   %ebp
  800052:	89 e5                	mov    %esp,%ebp
  800054:	57                   	push   %edi
  800055:	56                   	push   %esi
  800056:	53                   	push   %ebx
  800057:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  80005d:	e8 18 15 00 00       	call   80157a <sys_getenvindex>
  800062:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800065:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800068:	89 d0                	mov    %edx,%eax
  80006a:	c1 e0 03             	shl    $0x3,%eax
  80006d:	01 d0                	add    %edx,%eax
  80006f:	c1 e0 05             	shl    $0x5,%eax
  800072:	01 d0                	add    %edx,%eax
  800074:	c1 e0 04             	shl    $0x4,%eax
  800077:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  80007c:	a3 20 30 80 00       	mov    %eax,0x803020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800081:	a1 20 30 80 00       	mov    0x803020,%eax
  800086:	8a 40 18             	mov    0x18(%eax),%al
  800089:	84 c0                	test   %al,%al
  80008b:	74 0d                	je     80009a <libmain+0x49>
		binaryname = myEnv->prog_name;
  80008d:	a1 20 30 80 00       	mov    0x803020,%eax
  800092:	83 c0 18             	add    $0x18,%eax
  800095:	a3 04 30 80 00       	mov    %eax,0x803004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  80009a:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80009e:	7e 0a                	jle    8000aa <libmain+0x59>
		binaryname = argv[0];
  8000a0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8000a3:	8b 00                	mov    (%eax),%eax
  8000a5:	a3 04 30 80 00       	mov    %eax,0x803004

	// call user main routine
	_main(argc, argv);
  8000aa:	83 ec 08             	sub    $0x8,%esp
  8000ad:	ff 75 0c             	pushl  0xc(%ebp)
  8000b0:	ff 75 08             	pushl  0x8(%ebp)
  8000b3:	e8 80 ff ff ff       	call   800038 <_main>
  8000b8:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  8000bb:	a1 00 30 80 00       	mov    0x803000,%eax
  8000c0:	85 c0                	test   %eax,%eax
  8000c2:	0f 84 d4 01 00 00    	je     80029c <libmain+0x24b>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8000c8:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8000ce:	bb 07 1e 80 00       	mov    $0x801e07,%ebx
  8000d3:	ba 0e 00 00 00       	mov    $0xe,%edx
  8000d8:	89 c7                	mov    %eax,%edi
  8000da:	89 de                	mov    %ebx,%esi
  8000dc:	89 d1                	mov    %edx,%ecx
  8000de:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8000e0:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  8000e6:	b9 56 00 00 00       	mov    $0x56,%ecx
  8000eb:	b0 00                	mov    $0x0,%al
  8000ed:	89 d7                	mov    %edx,%edi
  8000ef:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  8000f1:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  8000f8:	8d 45 d8             	lea    -0x28(%ebp),%eax
  8000fb:	83 ec 08             	sub    $0x8,%esp
  8000fe:	50                   	push   %eax
  8000ff:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800105:	50                   	push   %eax
  800106:	e8 6f 16 00 00       	call   80177a <sys_utilities>
  80010b:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  80010e:	e8 ef 11 00 00       	call   801302 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800113:	83 ec 0c             	sub    $0xc,%esp
  800116:	68 a4 1c 80 00       	push   $0x801ca4
  80011b:	e8 8e 02 00 00       	call   8003ae <cprintf>
  800120:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800123:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800126:	85 c0                	test   %eax,%eax
  800128:	74 58                	je     800182 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  80012a:	e8 69 16 00 00       	call   801798 <sys_get_optimal_num_faults>
  80012f:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800132:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800138:	bb 6b 1e 80 00       	mov    $0x801e6b,%ebx
  80013d:	ba 11 00 00 00       	mov    $0x11,%edx
  800142:	89 c7                	mov    %eax,%edi
  800144:	89 de                	mov    %ebx,%esi
  800146:	89 d1                	mov    %edx,%ecx
  800148:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80014a:	8d 55 85             	lea    -0x7b(%ebp),%edx
  80014d:	b9 53 00 00 00       	mov    $0x53,%ecx
  800152:	b0 00                	mov    $0x0,%al
  800154:	89 d7                	mov    %edx,%edi
  800156:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  800158:	83 ec 08             	sub    $0x8,%esp
  80015b:	ff 75 dc             	pushl  -0x24(%ebp)
  80015e:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800164:	50                   	push   %eax
  800165:	e8 10 16 00 00       	call   80177a <sys_utilities>
  80016a:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  80016d:	83 ec 08             	sub    $0x8,%esp
  800170:	ff 75 dc             	pushl  -0x24(%ebp)
  800173:	68 cc 1c 80 00       	push   $0x801ccc
  800178:	e8 31 02 00 00       	call   8003ae <cprintf>
  80017d:	83 c4 10             	add    $0x10,%esp
  800180:	eb 59                	jmp    8001db <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800182:	a1 20 30 80 00       	mov    0x803020,%eax
  800187:	8b 90 08 12 00 00    	mov    0x1208(%eax),%edx
  80018d:	a1 20 30 80 00       	mov    0x803020,%eax
  800192:	8b 80 ec 11 00 00    	mov    0x11ec(%eax),%eax
  800198:	83 ec 04             	sub    $0x4,%esp
  80019b:	52                   	push   %edx
  80019c:	50                   	push   %eax
  80019d:	68 f0 1c 80 00       	push   $0x801cf0
  8001a2:	e8 07 02 00 00       	call   8003ae <cprintf>
  8001a7:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8001aa:	a1 20 30 80 00       	mov    0x803020,%eax
  8001af:	8b 88 f8 11 00 00    	mov    0x11f8(%eax),%ecx
  8001b5:	a1 20 30 80 00       	mov    0x803020,%eax
  8001ba:	8b 90 f4 11 00 00    	mov    0x11f4(%eax),%edx
  8001c0:	a1 20 30 80 00       	mov    0x803020,%eax
  8001c5:	8b 80 f0 11 00 00    	mov    0x11f0(%eax),%eax
  8001cb:	51                   	push   %ecx
  8001cc:	52                   	push   %edx
  8001cd:	50                   	push   %eax
  8001ce:	68 1c 1d 80 00       	push   $0x801d1c
  8001d3:	e8 d6 01 00 00       	call   8003ae <cprintf>
  8001d8:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  8001db:	a1 20 30 80 00       	mov    0x803020,%eax
  8001e0:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  8001e6:	83 ec 08             	sub    $0x8,%esp
  8001e9:	50                   	push   %eax
  8001ea:	68 79 1d 80 00       	push   $0x801d79
  8001ef:	e8 ba 01 00 00       	call   8003ae <cprintf>
  8001f4:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  8001f7:	83 ec 0c             	sub    $0xc,%esp
  8001fa:	68 92 1d 80 00       	push   $0x801d92
  8001ff:	e8 aa 01 00 00       	call   8003ae <cprintf>
  800204:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800207:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  80020e:	eb 29                	jmp    800239 <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800210:	a1 20 30 80 00       	mov    0x803020,%eax
  800215:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800218:	81 c2 74 04 00 00    	add    $0x474,%edx
  80021e:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  800222:	83 ec 04             	sub    $0x4,%esp
  800225:	50                   	push   %eax
  800226:	ff 75 e4             	pushl  -0x1c(%ebp)
  800229:	68 ae 1d 80 00       	push   $0x801dae
  80022e:	e8 7b 01 00 00       	call   8003ae <cprintf>
  800233:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800236:	ff 45 e4             	incl   -0x1c(%ebp)
  800239:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  80023d:	7e d1                	jle    800210 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  80023f:	83 ec 0c             	sub    $0xc,%esp
  800242:	68 bd 1d 80 00       	push   $0x801dbd
  800247:	e8 62 01 00 00       	call   8003ae <cprintf>
  80024c:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  80024f:	a1 20 30 80 00       	mov    0x803020,%eax
  800254:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  80025a:	83 ec 08             	sub    $0x8,%esp
  80025d:	50                   	push   %eax
  80025e:	68 c4 1d 80 00       	push   $0x801dc4
  800263:	e8 46 01 00 00       	call   8003ae <cprintf>
  800268:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  80026b:	a1 20 30 80 00       	mov    0x803020,%eax
  800270:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  800276:	83 ec 08             	sub    $0x8,%esp
  800279:	50                   	push   %eax
  80027a:	68 e4 1d 80 00       	push   $0x801de4
  80027f:	e8 2a 01 00 00       	call   8003ae <cprintf>
  800284:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800287:	83 ec 0c             	sub    $0xc,%esp
  80028a:	68 a4 1c 80 00       	push   $0x801ca4
  80028f:	e8 1a 01 00 00       	call   8003ae <cprintf>
  800294:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800297:	e8 80 10 00 00       	call   80131c <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  80029c:	e8 1f 00 00 00       	call   8002c0 <exit>
}
  8002a1:	90                   	nop
  8002a2:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8002a5:	5b                   	pop    %ebx
  8002a6:	5e                   	pop    %esi
  8002a7:	5f                   	pop    %edi
  8002a8:	5d                   	pop    %ebp
  8002a9:	c3                   	ret    

008002aa <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8002aa:	55                   	push   %ebp
  8002ab:	89 e5                	mov    %esp,%ebp
  8002ad:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  8002b0:	83 ec 0c             	sub    $0xc,%esp
  8002b3:	6a 00                	push   $0x0
  8002b5:	e8 8c 12 00 00       	call   801546 <sys_destroy_env>
  8002ba:	83 c4 10             	add    $0x10,%esp
}
  8002bd:	90                   	nop
  8002be:	c9                   	leave  
  8002bf:	c3                   	ret    

008002c0 <exit>:

void
exit(void)
{
  8002c0:	55                   	push   %ebp
  8002c1:	89 e5                	mov    %esp,%ebp
  8002c3:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8002c6:	e8 e1 12 00 00       	call   8015ac <sys_exit_env>
}
  8002cb:	90                   	nop
  8002cc:	c9                   	leave  
  8002cd:	c3                   	ret    

008002ce <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  8002ce:	55                   	push   %ebp
  8002cf:	89 e5                	mov    %esp,%ebp
  8002d1:	53                   	push   %ebx
  8002d2:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  8002d5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8002d8:	8b 00                	mov    (%eax),%eax
  8002da:	8d 48 01             	lea    0x1(%eax),%ecx
  8002dd:	8b 55 0c             	mov    0xc(%ebp),%edx
  8002e0:	89 0a                	mov    %ecx,(%edx)
  8002e2:	8b 55 08             	mov    0x8(%ebp),%edx
  8002e5:	88 d1                	mov    %dl,%cl
  8002e7:	8b 55 0c             	mov    0xc(%ebp),%edx
  8002ea:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  8002ee:	8b 45 0c             	mov    0xc(%ebp),%eax
  8002f1:	8b 00                	mov    (%eax),%eax
  8002f3:	3d ff 00 00 00       	cmp    $0xff,%eax
  8002f8:	75 30                	jne    80032a <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  8002fa:	8b 15 a8 69 81 00    	mov    0x8169a8,%edx
  800300:	a0 c0 68 81 00       	mov    0x8168c0,%al
  800305:	0f b6 c0             	movzbl %al,%eax
  800308:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80030b:	8b 09                	mov    (%ecx),%ecx
  80030d:	89 cb                	mov    %ecx,%ebx
  80030f:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800312:	83 c1 08             	add    $0x8,%ecx
  800315:	52                   	push   %edx
  800316:	50                   	push   %eax
  800317:	53                   	push   %ebx
  800318:	51                   	push   %ecx
  800319:	e8 a0 0f 00 00       	call   8012be <sys_cputs>
  80031e:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800321:	8b 45 0c             	mov    0xc(%ebp),%eax
  800324:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  80032a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80032d:	8b 40 04             	mov    0x4(%eax),%eax
  800330:	8d 50 01             	lea    0x1(%eax),%edx
  800333:	8b 45 0c             	mov    0xc(%ebp),%eax
  800336:	89 50 04             	mov    %edx,0x4(%eax)
}
  800339:	90                   	nop
  80033a:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80033d:	c9                   	leave  
  80033e:	c3                   	ret    

0080033f <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  80033f:	55                   	push   %ebp
  800340:	89 e5                	mov    %esp,%ebp
  800342:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800348:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  80034f:	00 00 00 
	b.cnt = 0;
  800352:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800359:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  80035c:	ff 75 0c             	pushl  0xc(%ebp)
  80035f:	ff 75 08             	pushl  0x8(%ebp)
  800362:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800368:	50                   	push   %eax
  800369:	68 ce 02 80 00       	push   $0x8002ce
  80036e:	e8 5a 02 00 00       	call   8005cd <vprintfmt>
  800373:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800376:	8b 15 a8 69 81 00    	mov    0x8169a8,%edx
  80037c:	a0 c0 68 81 00       	mov    0x8168c0,%al
  800381:	0f b6 c0             	movzbl %al,%eax
  800384:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  80038a:	52                   	push   %edx
  80038b:	50                   	push   %eax
  80038c:	51                   	push   %ecx
  80038d:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800393:	83 c0 08             	add    $0x8,%eax
  800396:	50                   	push   %eax
  800397:	e8 22 0f 00 00       	call   8012be <sys_cputs>
  80039c:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  80039f:	c6 05 c0 68 81 00 00 	movb   $0x0,0x8168c0
	return b.cnt;
  8003a6:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  8003ac:	c9                   	leave  
  8003ad:	c3                   	ret    

008003ae <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  8003ae:	55                   	push   %ebp
  8003af:	89 e5                	mov    %esp,%ebp
  8003b1:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8003b4:	c6 05 c0 68 81 00 01 	movb   $0x1,0x8168c0
	va_start(ap, fmt);
  8003bb:	8d 45 0c             	lea    0xc(%ebp),%eax
  8003be:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8003c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8003c4:	83 ec 08             	sub    $0x8,%esp
  8003c7:	ff 75 f4             	pushl  -0xc(%ebp)
  8003ca:	50                   	push   %eax
  8003cb:	e8 6f ff ff ff       	call   80033f <vcprintf>
  8003d0:	83 c4 10             	add    $0x10,%esp
  8003d3:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  8003d6:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8003d9:	c9                   	leave  
  8003da:	c3                   	ret    

008003db <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  8003db:	55                   	push   %ebp
  8003dc:	89 e5                	mov    %esp,%ebp
  8003de:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8003e1:	c6 05 c0 68 81 00 01 	movb   $0x1,0x8168c0
	curTextClr = (textClr << 8) ; //set text color by the given value
  8003e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8003eb:	c1 e0 08             	shl    $0x8,%eax
  8003ee:	a3 a8 69 81 00       	mov    %eax,0x8169a8
	va_start(ap, fmt);
  8003f3:	8d 45 0c             	lea    0xc(%ebp),%eax
  8003f6:	83 c0 04             	add    $0x4,%eax
  8003f9:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8003fc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003ff:	83 ec 08             	sub    $0x8,%esp
  800402:	ff 75 f4             	pushl  -0xc(%ebp)
  800405:	50                   	push   %eax
  800406:	e8 34 ff ff ff       	call   80033f <vcprintf>
  80040b:	83 c4 10             	add    $0x10,%esp
  80040e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800411:	c7 05 a8 69 81 00 00 	movl   $0x700,0x8169a8
  800418:	07 00 00 

	return cnt;
  80041b:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80041e:	c9                   	leave  
  80041f:	c3                   	ret    

00800420 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800420:	55                   	push   %ebp
  800421:	89 e5                	mov    %esp,%ebp
  800423:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800426:	e8 d7 0e 00 00       	call   801302 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  80042b:	8d 45 0c             	lea    0xc(%ebp),%eax
  80042e:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800431:	8b 45 08             	mov    0x8(%ebp),%eax
  800434:	83 ec 08             	sub    $0x8,%esp
  800437:	ff 75 f4             	pushl  -0xc(%ebp)
  80043a:	50                   	push   %eax
  80043b:	e8 ff fe ff ff       	call   80033f <vcprintf>
  800440:	83 c4 10             	add    $0x10,%esp
  800443:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800446:	e8 d1 0e 00 00       	call   80131c <sys_unlock_cons>
	return cnt;
  80044b:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80044e:	c9                   	leave  
  80044f:	c3                   	ret    

00800450 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800450:	55                   	push   %ebp
  800451:	89 e5                	mov    %esp,%ebp
  800453:	53                   	push   %ebx
  800454:	83 ec 14             	sub    $0x14,%esp
  800457:	8b 45 10             	mov    0x10(%ebp),%eax
  80045a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80045d:	8b 45 14             	mov    0x14(%ebp),%eax
  800460:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800463:	8b 45 18             	mov    0x18(%ebp),%eax
  800466:	ba 00 00 00 00       	mov    $0x0,%edx
  80046b:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80046e:	77 55                	ja     8004c5 <printnum+0x75>
  800470:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800473:	72 05                	jb     80047a <printnum+0x2a>
  800475:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800478:	77 4b                	ja     8004c5 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  80047a:	8b 45 1c             	mov    0x1c(%ebp),%eax
  80047d:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800480:	8b 45 18             	mov    0x18(%ebp),%eax
  800483:	ba 00 00 00 00       	mov    $0x0,%edx
  800488:	52                   	push   %edx
  800489:	50                   	push   %eax
  80048a:	ff 75 f4             	pushl  -0xc(%ebp)
  80048d:	ff 75 f0             	pushl  -0x10(%ebp)
  800490:	e8 5f 15 00 00       	call   8019f4 <__udivdi3>
  800495:	83 c4 10             	add    $0x10,%esp
  800498:	83 ec 04             	sub    $0x4,%esp
  80049b:	ff 75 20             	pushl  0x20(%ebp)
  80049e:	53                   	push   %ebx
  80049f:	ff 75 18             	pushl  0x18(%ebp)
  8004a2:	52                   	push   %edx
  8004a3:	50                   	push   %eax
  8004a4:	ff 75 0c             	pushl  0xc(%ebp)
  8004a7:	ff 75 08             	pushl  0x8(%ebp)
  8004aa:	e8 a1 ff ff ff       	call   800450 <printnum>
  8004af:	83 c4 20             	add    $0x20,%esp
  8004b2:	eb 1a                	jmp    8004ce <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8004b4:	83 ec 08             	sub    $0x8,%esp
  8004b7:	ff 75 0c             	pushl  0xc(%ebp)
  8004ba:	ff 75 20             	pushl  0x20(%ebp)
  8004bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8004c0:	ff d0                	call   *%eax
  8004c2:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  8004c5:	ff 4d 1c             	decl   0x1c(%ebp)
  8004c8:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  8004cc:	7f e6                	jg     8004b4 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8004ce:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8004d1:	bb 00 00 00 00       	mov    $0x0,%ebx
  8004d6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8004d9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8004dc:	53                   	push   %ebx
  8004dd:	51                   	push   %ecx
  8004de:	52                   	push   %edx
  8004df:	50                   	push   %eax
  8004e0:	e8 1f 16 00 00       	call   801b04 <__umoddi3>
  8004e5:	83 c4 10             	add    $0x10,%esp
  8004e8:	05 f4 20 80 00       	add    $0x8020f4,%eax
  8004ed:	8a 00                	mov    (%eax),%al
  8004ef:	0f be c0             	movsbl %al,%eax
  8004f2:	83 ec 08             	sub    $0x8,%esp
  8004f5:	ff 75 0c             	pushl  0xc(%ebp)
  8004f8:	50                   	push   %eax
  8004f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8004fc:	ff d0                	call   *%eax
  8004fe:	83 c4 10             	add    $0x10,%esp
}
  800501:	90                   	nop
  800502:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800505:	c9                   	leave  
  800506:	c3                   	ret    

00800507 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800507:	55                   	push   %ebp
  800508:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80050a:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80050e:	7e 1c                	jle    80052c <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800510:	8b 45 08             	mov    0x8(%ebp),%eax
  800513:	8b 00                	mov    (%eax),%eax
  800515:	8d 50 08             	lea    0x8(%eax),%edx
  800518:	8b 45 08             	mov    0x8(%ebp),%eax
  80051b:	89 10                	mov    %edx,(%eax)
  80051d:	8b 45 08             	mov    0x8(%ebp),%eax
  800520:	8b 00                	mov    (%eax),%eax
  800522:	83 e8 08             	sub    $0x8,%eax
  800525:	8b 50 04             	mov    0x4(%eax),%edx
  800528:	8b 00                	mov    (%eax),%eax
  80052a:	eb 40                	jmp    80056c <getuint+0x65>
	else if (lflag)
  80052c:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800530:	74 1e                	je     800550 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800532:	8b 45 08             	mov    0x8(%ebp),%eax
  800535:	8b 00                	mov    (%eax),%eax
  800537:	8d 50 04             	lea    0x4(%eax),%edx
  80053a:	8b 45 08             	mov    0x8(%ebp),%eax
  80053d:	89 10                	mov    %edx,(%eax)
  80053f:	8b 45 08             	mov    0x8(%ebp),%eax
  800542:	8b 00                	mov    (%eax),%eax
  800544:	83 e8 04             	sub    $0x4,%eax
  800547:	8b 00                	mov    (%eax),%eax
  800549:	ba 00 00 00 00       	mov    $0x0,%edx
  80054e:	eb 1c                	jmp    80056c <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800550:	8b 45 08             	mov    0x8(%ebp),%eax
  800553:	8b 00                	mov    (%eax),%eax
  800555:	8d 50 04             	lea    0x4(%eax),%edx
  800558:	8b 45 08             	mov    0x8(%ebp),%eax
  80055b:	89 10                	mov    %edx,(%eax)
  80055d:	8b 45 08             	mov    0x8(%ebp),%eax
  800560:	8b 00                	mov    (%eax),%eax
  800562:	83 e8 04             	sub    $0x4,%eax
  800565:	8b 00                	mov    (%eax),%eax
  800567:	ba 00 00 00 00       	mov    $0x0,%edx
}
  80056c:	5d                   	pop    %ebp
  80056d:	c3                   	ret    

0080056e <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  80056e:	55                   	push   %ebp
  80056f:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800571:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800575:	7e 1c                	jle    800593 <getint+0x25>
		return va_arg(*ap, long long);
  800577:	8b 45 08             	mov    0x8(%ebp),%eax
  80057a:	8b 00                	mov    (%eax),%eax
  80057c:	8d 50 08             	lea    0x8(%eax),%edx
  80057f:	8b 45 08             	mov    0x8(%ebp),%eax
  800582:	89 10                	mov    %edx,(%eax)
  800584:	8b 45 08             	mov    0x8(%ebp),%eax
  800587:	8b 00                	mov    (%eax),%eax
  800589:	83 e8 08             	sub    $0x8,%eax
  80058c:	8b 50 04             	mov    0x4(%eax),%edx
  80058f:	8b 00                	mov    (%eax),%eax
  800591:	eb 38                	jmp    8005cb <getint+0x5d>
	else if (lflag)
  800593:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800597:	74 1a                	je     8005b3 <getint+0x45>
		return va_arg(*ap, long);
  800599:	8b 45 08             	mov    0x8(%ebp),%eax
  80059c:	8b 00                	mov    (%eax),%eax
  80059e:	8d 50 04             	lea    0x4(%eax),%edx
  8005a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8005a4:	89 10                	mov    %edx,(%eax)
  8005a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8005a9:	8b 00                	mov    (%eax),%eax
  8005ab:	83 e8 04             	sub    $0x4,%eax
  8005ae:	8b 00                	mov    (%eax),%eax
  8005b0:	99                   	cltd   
  8005b1:	eb 18                	jmp    8005cb <getint+0x5d>
	else
		return va_arg(*ap, int);
  8005b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8005b6:	8b 00                	mov    (%eax),%eax
  8005b8:	8d 50 04             	lea    0x4(%eax),%edx
  8005bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8005be:	89 10                	mov    %edx,(%eax)
  8005c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8005c3:	8b 00                	mov    (%eax),%eax
  8005c5:	83 e8 04             	sub    $0x4,%eax
  8005c8:	8b 00                	mov    (%eax),%eax
  8005ca:	99                   	cltd   
}
  8005cb:	5d                   	pop    %ebp
  8005cc:	c3                   	ret    

008005cd <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8005cd:	55                   	push   %ebp
  8005ce:	89 e5                	mov    %esp,%ebp
  8005d0:	56                   	push   %esi
  8005d1:	53                   	push   %ebx
  8005d2:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8005d5:	eb 17                	jmp    8005ee <vprintfmt+0x21>
			if (ch == '\0')
  8005d7:	85 db                	test   %ebx,%ebx
  8005d9:	0f 84 c1 03 00 00    	je     8009a0 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8005df:	83 ec 08             	sub    $0x8,%esp
  8005e2:	ff 75 0c             	pushl  0xc(%ebp)
  8005e5:	53                   	push   %ebx
  8005e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8005e9:	ff d0                	call   *%eax
  8005eb:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8005ee:	8b 45 10             	mov    0x10(%ebp),%eax
  8005f1:	8d 50 01             	lea    0x1(%eax),%edx
  8005f4:	89 55 10             	mov    %edx,0x10(%ebp)
  8005f7:	8a 00                	mov    (%eax),%al
  8005f9:	0f b6 d8             	movzbl %al,%ebx
  8005fc:	83 fb 25             	cmp    $0x25,%ebx
  8005ff:	75 d6                	jne    8005d7 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800601:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800605:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  80060c:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800613:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  80061a:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800621:	8b 45 10             	mov    0x10(%ebp),%eax
  800624:	8d 50 01             	lea    0x1(%eax),%edx
  800627:	89 55 10             	mov    %edx,0x10(%ebp)
  80062a:	8a 00                	mov    (%eax),%al
  80062c:	0f b6 d8             	movzbl %al,%ebx
  80062f:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800632:	83 f8 5b             	cmp    $0x5b,%eax
  800635:	0f 87 3d 03 00 00    	ja     800978 <vprintfmt+0x3ab>
  80063b:	8b 04 85 18 21 80 00 	mov    0x802118(,%eax,4),%eax
  800642:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800644:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800648:	eb d7                	jmp    800621 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  80064a:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  80064e:	eb d1                	jmp    800621 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800650:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800657:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80065a:	89 d0                	mov    %edx,%eax
  80065c:	c1 e0 02             	shl    $0x2,%eax
  80065f:	01 d0                	add    %edx,%eax
  800661:	01 c0                	add    %eax,%eax
  800663:	01 d8                	add    %ebx,%eax
  800665:	83 e8 30             	sub    $0x30,%eax
  800668:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  80066b:	8b 45 10             	mov    0x10(%ebp),%eax
  80066e:	8a 00                	mov    (%eax),%al
  800670:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800673:	83 fb 2f             	cmp    $0x2f,%ebx
  800676:	7e 3e                	jle    8006b6 <vprintfmt+0xe9>
  800678:	83 fb 39             	cmp    $0x39,%ebx
  80067b:	7f 39                	jg     8006b6 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80067d:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800680:	eb d5                	jmp    800657 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800682:	8b 45 14             	mov    0x14(%ebp),%eax
  800685:	83 c0 04             	add    $0x4,%eax
  800688:	89 45 14             	mov    %eax,0x14(%ebp)
  80068b:	8b 45 14             	mov    0x14(%ebp),%eax
  80068e:	83 e8 04             	sub    $0x4,%eax
  800691:	8b 00                	mov    (%eax),%eax
  800693:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800696:	eb 1f                	jmp    8006b7 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800698:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80069c:	79 83                	jns    800621 <vprintfmt+0x54>
				width = 0;
  80069e:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  8006a5:	e9 77 ff ff ff       	jmp    800621 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  8006aa:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  8006b1:	e9 6b ff ff ff       	jmp    800621 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  8006b6:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  8006b7:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8006bb:	0f 89 60 ff ff ff    	jns    800621 <vprintfmt+0x54>
				width = precision, precision = -1;
  8006c1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8006c4:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8006c7:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  8006ce:	e9 4e ff ff ff       	jmp    800621 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8006d3:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8006d6:	e9 46 ff ff ff       	jmp    800621 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8006db:	8b 45 14             	mov    0x14(%ebp),%eax
  8006de:	83 c0 04             	add    $0x4,%eax
  8006e1:	89 45 14             	mov    %eax,0x14(%ebp)
  8006e4:	8b 45 14             	mov    0x14(%ebp),%eax
  8006e7:	83 e8 04             	sub    $0x4,%eax
  8006ea:	8b 00                	mov    (%eax),%eax
  8006ec:	83 ec 08             	sub    $0x8,%esp
  8006ef:	ff 75 0c             	pushl  0xc(%ebp)
  8006f2:	50                   	push   %eax
  8006f3:	8b 45 08             	mov    0x8(%ebp),%eax
  8006f6:	ff d0                	call   *%eax
  8006f8:	83 c4 10             	add    $0x10,%esp
			break;
  8006fb:	e9 9b 02 00 00       	jmp    80099b <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800700:	8b 45 14             	mov    0x14(%ebp),%eax
  800703:	83 c0 04             	add    $0x4,%eax
  800706:	89 45 14             	mov    %eax,0x14(%ebp)
  800709:	8b 45 14             	mov    0x14(%ebp),%eax
  80070c:	83 e8 04             	sub    $0x4,%eax
  80070f:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800711:	85 db                	test   %ebx,%ebx
  800713:	79 02                	jns    800717 <vprintfmt+0x14a>
				err = -err;
  800715:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800717:	83 fb 64             	cmp    $0x64,%ebx
  80071a:	7f 0b                	jg     800727 <vprintfmt+0x15a>
  80071c:	8b 34 9d 60 1f 80 00 	mov    0x801f60(,%ebx,4),%esi
  800723:	85 f6                	test   %esi,%esi
  800725:	75 19                	jne    800740 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800727:	53                   	push   %ebx
  800728:	68 05 21 80 00       	push   $0x802105
  80072d:	ff 75 0c             	pushl  0xc(%ebp)
  800730:	ff 75 08             	pushl  0x8(%ebp)
  800733:	e8 70 02 00 00       	call   8009a8 <printfmt>
  800738:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  80073b:	e9 5b 02 00 00       	jmp    80099b <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800740:	56                   	push   %esi
  800741:	68 0e 21 80 00       	push   $0x80210e
  800746:	ff 75 0c             	pushl  0xc(%ebp)
  800749:	ff 75 08             	pushl  0x8(%ebp)
  80074c:	e8 57 02 00 00       	call   8009a8 <printfmt>
  800751:	83 c4 10             	add    $0x10,%esp
			break;
  800754:	e9 42 02 00 00       	jmp    80099b <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800759:	8b 45 14             	mov    0x14(%ebp),%eax
  80075c:	83 c0 04             	add    $0x4,%eax
  80075f:	89 45 14             	mov    %eax,0x14(%ebp)
  800762:	8b 45 14             	mov    0x14(%ebp),%eax
  800765:	83 e8 04             	sub    $0x4,%eax
  800768:	8b 30                	mov    (%eax),%esi
  80076a:	85 f6                	test   %esi,%esi
  80076c:	75 05                	jne    800773 <vprintfmt+0x1a6>
				p = "(null)";
  80076e:	be 11 21 80 00       	mov    $0x802111,%esi
			if (width > 0 && padc != '-')
  800773:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800777:	7e 6d                	jle    8007e6 <vprintfmt+0x219>
  800779:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  80077d:	74 67                	je     8007e6 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  80077f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800782:	83 ec 08             	sub    $0x8,%esp
  800785:	50                   	push   %eax
  800786:	56                   	push   %esi
  800787:	e8 1e 03 00 00       	call   800aaa <strnlen>
  80078c:	83 c4 10             	add    $0x10,%esp
  80078f:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800792:	eb 16                	jmp    8007aa <vprintfmt+0x1dd>
					putch(padc, putdat);
  800794:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800798:	83 ec 08             	sub    $0x8,%esp
  80079b:	ff 75 0c             	pushl  0xc(%ebp)
  80079e:	50                   	push   %eax
  80079f:	8b 45 08             	mov    0x8(%ebp),%eax
  8007a2:	ff d0                	call   *%eax
  8007a4:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  8007a7:	ff 4d e4             	decl   -0x1c(%ebp)
  8007aa:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8007ae:	7f e4                	jg     800794 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8007b0:	eb 34                	jmp    8007e6 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  8007b2:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8007b6:	74 1c                	je     8007d4 <vprintfmt+0x207>
  8007b8:	83 fb 1f             	cmp    $0x1f,%ebx
  8007bb:	7e 05                	jle    8007c2 <vprintfmt+0x1f5>
  8007bd:	83 fb 7e             	cmp    $0x7e,%ebx
  8007c0:	7e 12                	jle    8007d4 <vprintfmt+0x207>
					putch('?', putdat);
  8007c2:	83 ec 08             	sub    $0x8,%esp
  8007c5:	ff 75 0c             	pushl  0xc(%ebp)
  8007c8:	6a 3f                	push   $0x3f
  8007ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8007cd:	ff d0                	call   *%eax
  8007cf:	83 c4 10             	add    $0x10,%esp
  8007d2:	eb 0f                	jmp    8007e3 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8007d4:	83 ec 08             	sub    $0x8,%esp
  8007d7:	ff 75 0c             	pushl  0xc(%ebp)
  8007da:	53                   	push   %ebx
  8007db:	8b 45 08             	mov    0x8(%ebp),%eax
  8007de:	ff d0                	call   *%eax
  8007e0:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8007e3:	ff 4d e4             	decl   -0x1c(%ebp)
  8007e6:	89 f0                	mov    %esi,%eax
  8007e8:	8d 70 01             	lea    0x1(%eax),%esi
  8007eb:	8a 00                	mov    (%eax),%al
  8007ed:	0f be d8             	movsbl %al,%ebx
  8007f0:	85 db                	test   %ebx,%ebx
  8007f2:	74 24                	je     800818 <vprintfmt+0x24b>
  8007f4:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8007f8:	78 b8                	js     8007b2 <vprintfmt+0x1e5>
  8007fa:	ff 4d e0             	decl   -0x20(%ebp)
  8007fd:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800801:	79 af                	jns    8007b2 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800803:	eb 13                	jmp    800818 <vprintfmt+0x24b>
				putch(' ', putdat);
  800805:	83 ec 08             	sub    $0x8,%esp
  800808:	ff 75 0c             	pushl  0xc(%ebp)
  80080b:	6a 20                	push   $0x20
  80080d:	8b 45 08             	mov    0x8(%ebp),%eax
  800810:	ff d0                	call   *%eax
  800812:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800815:	ff 4d e4             	decl   -0x1c(%ebp)
  800818:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80081c:	7f e7                	jg     800805 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  80081e:	e9 78 01 00 00       	jmp    80099b <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800823:	83 ec 08             	sub    $0x8,%esp
  800826:	ff 75 e8             	pushl  -0x18(%ebp)
  800829:	8d 45 14             	lea    0x14(%ebp),%eax
  80082c:	50                   	push   %eax
  80082d:	e8 3c fd ff ff       	call   80056e <getint>
  800832:	83 c4 10             	add    $0x10,%esp
  800835:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800838:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  80083b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80083e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800841:	85 d2                	test   %edx,%edx
  800843:	79 23                	jns    800868 <vprintfmt+0x29b>
				putch('-', putdat);
  800845:	83 ec 08             	sub    $0x8,%esp
  800848:	ff 75 0c             	pushl  0xc(%ebp)
  80084b:	6a 2d                	push   $0x2d
  80084d:	8b 45 08             	mov    0x8(%ebp),%eax
  800850:	ff d0                	call   *%eax
  800852:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800855:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800858:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80085b:	f7 d8                	neg    %eax
  80085d:	83 d2 00             	adc    $0x0,%edx
  800860:	f7 da                	neg    %edx
  800862:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800865:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800868:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80086f:	e9 bc 00 00 00       	jmp    800930 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800874:	83 ec 08             	sub    $0x8,%esp
  800877:	ff 75 e8             	pushl  -0x18(%ebp)
  80087a:	8d 45 14             	lea    0x14(%ebp),%eax
  80087d:	50                   	push   %eax
  80087e:	e8 84 fc ff ff       	call   800507 <getuint>
  800883:	83 c4 10             	add    $0x10,%esp
  800886:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800889:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  80088c:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800893:	e9 98 00 00 00       	jmp    800930 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800898:	83 ec 08             	sub    $0x8,%esp
  80089b:	ff 75 0c             	pushl  0xc(%ebp)
  80089e:	6a 58                	push   $0x58
  8008a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8008a3:	ff d0                	call   *%eax
  8008a5:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8008a8:	83 ec 08             	sub    $0x8,%esp
  8008ab:	ff 75 0c             	pushl  0xc(%ebp)
  8008ae:	6a 58                	push   $0x58
  8008b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8008b3:	ff d0                	call   *%eax
  8008b5:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8008b8:	83 ec 08             	sub    $0x8,%esp
  8008bb:	ff 75 0c             	pushl  0xc(%ebp)
  8008be:	6a 58                	push   $0x58
  8008c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8008c3:	ff d0                	call   *%eax
  8008c5:	83 c4 10             	add    $0x10,%esp
			break;
  8008c8:	e9 ce 00 00 00       	jmp    80099b <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  8008cd:	83 ec 08             	sub    $0x8,%esp
  8008d0:	ff 75 0c             	pushl  0xc(%ebp)
  8008d3:	6a 30                	push   $0x30
  8008d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8008d8:	ff d0                	call   *%eax
  8008da:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  8008dd:	83 ec 08             	sub    $0x8,%esp
  8008e0:	ff 75 0c             	pushl  0xc(%ebp)
  8008e3:	6a 78                	push   $0x78
  8008e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8008e8:	ff d0                	call   *%eax
  8008ea:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  8008ed:	8b 45 14             	mov    0x14(%ebp),%eax
  8008f0:	83 c0 04             	add    $0x4,%eax
  8008f3:	89 45 14             	mov    %eax,0x14(%ebp)
  8008f6:	8b 45 14             	mov    0x14(%ebp),%eax
  8008f9:	83 e8 04             	sub    $0x4,%eax
  8008fc:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  8008fe:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800901:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800908:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  80090f:	eb 1f                	jmp    800930 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800911:	83 ec 08             	sub    $0x8,%esp
  800914:	ff 75 e8             	pushl  -0x18(%ebp)
  800917:	8d 45 14             	lea    0x14(%ebp),%eax
  80091a:	50                   	push   %eax
  80091b:	e8 e7 fb ff ff       	call   800507 <getuint>
  800920:	83 c4 10             	add    $0x10,%esp
  800923:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800926:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800929:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800930:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800934:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800937:	83 ec 04             	sub    $0x4,%esp
  80093a:	52                   	push   %edx
  80093b:	ff 75 e4             	pushl  -0x1c(%ebp)
  80093e:	50                   	push   %eax
  80093f:	ff 75 f4             	pushl  -0xc(%ebp)
  800942:	ff 75 f0             	pushl  -0x10(%ebp)
  800945:	ff 75 0c             	pushl  0xc(%ebp)
  800948:	ff 75 08             	pushl  0x8(%ebp)
  80094b:	e8 00 fb ff ff       	call   800450 <printnum>
  800950:	83 c4 20             	add    $0x20,%esp
			break;
  800953:	eb 46                	jmp    80099b <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800955:	83 ec 08             	sub    $0x8,%esp
  800958:	ff 75 0c             	pushl  0xc(%ebp)
  80095b:	53                   	push   %ebx
  80095c:	8b 45 08             	mov    0x8(%ebp),%eax
  80095f:	ff d0                	call   *%eax
  800961:	83 c4 10             	add    $0x10,%esp
			break;
  800964:	eb 35                	jmp    80099b <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800966:	c6 05 c0 68 81 00 00 	movb   $0x0,0x8168c0
			break;
  80096d:	eb 2c                	jmp    80099b <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  80096f:	c6 05 c0 68 81 00 01 	movb   $0x1,0x8168c0
			break;
  800976:	eb 23                	jmp    80099b <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800978:	83 ec 08             	sub    $0x8,%esp
  80097b:	ff 75 0c             	pushl  0xc(%ebp)
  80097e:	6a 25                	push   $0x25
  800980:	8b 45 08             	mov    0x8(%ebp),%eax
  800983:	ff d0                	call   *%eax
  800985:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800988:	ff 4d 10             	decl   0x10(%ebp)
  80098b:	eb 03                	jmp    800990 <vprintfmt+0x3c3>
  80098d:	ff 4d 10             	decl   0x10(%ebp)
  800990:	8b 45 10             	mov    0x10(%ebp),%eax
  800993:	48                   	dec    %eax
  800994:	8a 00                	mov    (%eax),%al
  800996:	3c 25                	cmp    $0x25,%al
  800998:	75 f3                	jne    80098d <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  80099a:	90                   	nop
		}
	}
  80099b:	e9 35 fc ff ff       	jmp    8005d5 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  8009a0:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  8009a1:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8009a4:	5b                   	pop    %ebx
  8009a5:	5e                   	pop    %esi
  8009a6:	5d                   	pop    %ebp
  8009a7:	c3                   	ret    

008009a8 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  8009a8:	55                   	push   %ebp
  8009a9:	89 e5                	mov    %esp,%ebp
  8009ab:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  8009ae:	8d 45 10             	lea    0x10(%ebp),%eax
  8009b1:	83 c0 04             	add    $0x4,%eax
  8009b4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  8009b7:	8b 45 10             	mov    0x10(%ebp),%eax
  8009ba:	ff 75 f4             	pushl  -0xc(%ebp)
  8009bd:	50                   	push   %eax
  8009be:	ff 75 0c             	pushl  0xc(%ebp)
  8009c1:	ff 75 08             	pushl  0x8(%ebp)
  8009c4:	e8 04 fc ff ff       	call   8005cd <vprintfmt>
  8009c9:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  8009cc:	90                   	nop
  8009cd:	c9                   	leave  
  8009ce:	c3                   	ret    

008009cf <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  8009cf:	55                   	push   %ebp
  8009d0:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  8009d2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8009d5:	8b 40 08             	mov    0x8(%eax),%eax
  8009d8:	8d 50 01             	lea    0x1(%eax),%edx
  8009db:	8b 45 0c             	mov    0xc(%ebp),%eax
  8009de:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  8009e1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8009e4:	8b 10                	mov    (%eax),%edx
  8009e6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8009e9:	8b 40 04             	mov    0x4(%eax),%eax
  8009ec:	39 c2                	cmp    %eax,%edx
  8009ee:	73 12                	jae    800a02 <sprintputch+0x33>
		*b->buf++ = ch;
  8009f0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8009f3:	8b 00                	mov    (%eax),%eax
  8009f5:	8d 48 01             	lea    0x1(%eax),%ecx
  8009f8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8009fb:	89 0a                	mov    %ecx,(%edx)
  8009fd:	8b 55 08             	mov    0x8(%ebp),%edx
  800a00:	88 10                	mov    %dl,(%eax)
}
  800a02:	90                   	nop
  800a03:	5d                   	pop    %ebp
  800a04:	c3                   	ret    

00800a05 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800a05:	55                   	push   %ebp
  800a06:	89 e5                	mov    %esp,%ebp
  800a08:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800a0b:	8b 45 08             	mov    0x8(%ebp),%eax
  800a0e:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800a11:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a14:	8d 50 ff             	lea    -0x1(%eax),%edx
  800a17:	8b 45 08             	mov    0x8(%ebp),%eax
  800a1a:	01 d0                	add    %edx,%eax
  800a1c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a1f:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800a26:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800a2a:	74 06                	je     800a32 <vsnprintf+0x2d>
  800a2c:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800a30:	7f 07                	jg     800a39 <vsnprintf+0x34>
		return -E_INVAL;
  800a32:	b8 03 00 00 00       	mov    $0x3,%eax
  800a37:	eb 20                	jmp    800a59 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800a39:	ff 75 14             	pushl  0x14(%ebp)
  800a3c:	ff 75 10             	pushl  0x10(%ebp)
  800a3f:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800a42:	50                   	push   %eax
  800a43:	68 cf 09 80 00       	push   $0x8009cf
  800a48:	e8 80 fb ff ff       	call   8005cd <vprintfmt>
  800a4d:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800a50:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800a53:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800a56:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800a59:	c9                   	leave  
  800a5a:	c3                   	ret    

00800a5b <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800a5b:	55                   	push   %ebp
  800a5c:	89 e5                	mov    %esp,%ebp
  800a5e:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800a61:	8d 45 10             	lea    0x10(%ebp),%eax
  800a64:	83 c0 04             	add    $0x4,%eax
  800a67:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800a6a:	8b 45 10             	mov    0x10(%ebp),%eax
  800a6d:	ff 75 f4             	pushl  -0xc(%ebp)
  800a70:	50                   	push   %eax
  800a71:	ff 75 0c             	pushl  0xc(%ebp)
  800a74:	ff 75 08             	pushl  0x8(%ebp)
  800a77:	e8 89 ff ff ff       	call   800a05 <vsnprintf>
  800a7c:	83 c4 10             	add    $0x10,%esp
  800a7f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800a82:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800a85:	c9                   	leave  
  800a86:	c3                   	ret    

00800a87 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800a87:	55                   	push   %ebp
  800a88:	89 e5                	mov    %esp,%ebp
  800a8a:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800a8d:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800a94:	eb 06                	jmp    800a9c <strlen+0x15>
		n++;
  800a96:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800a99:	ff 45 08             	incl   0x8(%ebp)
  800a9c:	8b 45 08             	mov    0x8(%ebp),%eax
  800a9f:	8a 00                	mov    (%eax),%al
  800aa1:	84 c0                	test   %al,%al
  800aa3:	75 f1                	jne    800a96 <strlen+0xf>
		n++;
	return n;
  800aa5:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800aa8:	c9                   	leave  
  800aa9:	c3                   	ret    

00800aaa <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800aaa:	55                   	push   %ebp
  800aab:	89 e5                	mov    %esp,%ebp
  800aad:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800ab0:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800ab7:	eb 09                	jmp    800ac2 <strnlen+0x18>
		n++;
  800ab9:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800abc:	ff 45 08             	incl   0x8(%ebp)
  800abf:	ff 4d 0c             	decl   0xc(%ebp)
  800ac2:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800ac6:	74 09                	je     800ad1 <strnlen+0x27>
  800ac8:	8b 45 08             	mov    0x8(%ebp),%eax
  800acb:	8a 00                	mov    (%eax),%al
  800acd:	84 c0                	test   %al,%al
  800acf:	75 e8                	jne    800ab9 <strnlen+0xf>
		n++;
	return n;
  800ad1:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800ad4:	c9                   	leave  
  800ad5:	c3                   	ret    

00800ad6 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800ad6:	55                   	push   %ebp
  800ad7:	89 e5                	mov    %esp,%ebp
  800ad9:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800adc:	8b 45 08             	mov    0x8(%ebp),%eax
  800adf:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800ae2:	90                   	nop
  800ae3:	8b 45 08             	mov    0x8(%ebp),%eax
  800ae6:	8d 50 01             	lea    0x1(%eax),%edx
  800ae9:	89 55 08             	mov    %edx,0x8(%ebp)
  800aec:	8b 55 0c             	mov    0xc(%ebp),%edx
  800aef:	8d 4a 01             	lea    0x1(%edx),%ecx
  800af2:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800af5:	8a 12                	mov    (%edx),%dl
  800af7:	88 10                	mov    %dl,(%eax)
  800af9:	8a 00                	mov    (%eax),%al
  800afb:	84 c0                	test   %al,%al
  800afd:	75 e4                	jne    800ae3 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800aff:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800b02:	c9                   	leave  
  800b03:	c3                   	ret    

00800b04 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800b04:	55                   	push   %ebp
  800b05:	89 e5                	mov    %esp,%ebp
  800b07:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800b0a:	8b 45 08             	mov    0x8(%ebp),%eax
  800b0d:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800b10:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800b17:	eb 1f                	jmp    800b38 <strncpy+0x34>
		*dst++ = *src;
  800b19:	8b 45 08             	mov    0x8(%ebp),%eax
  800b1c:	8d 50 01             	lea    0x1(%eax),%edx
  800b1f:	89 55 08             	mov    %edx,0x8(%ebp)
  800b22:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b25:	8a 12                	mov    (%edx),%dl
  800b27:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800b29:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b2c:	8a 00                	mov    (%eax),%al
  800b2e:	84 c0                	test   %al,%al
  800b30:	74 03                	je     800b35 <strncpy+0x31>
			src++;
  800b32:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800b35:	ff 45 fc             	incl   -0x4(%ebp)
  800b38:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800b3b:	3b 45 10             	cmp    0x10(%ebp),%eax
  800b3e:	72 d9                	jb     800b19 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800b40:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800b43:	c9                   	leave  
  800b44:	c3                   	ret    

00800b45 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800b45:	55                   	push   %ebp
  800b46:	89 e5                	mov    %esp,%ebp
  800b48:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800b4b:	8b 45 08             	mov    0x8(%ebp),%eax
  800b4e:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800b51:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800b55:	74 30                	je     800b87 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800b57:	eb 16                	jmp    800b6f <strlcpy+0x2a>
			*dst++ = *src++;
  800b59:	8b 45 08             	mov    0x8(%ebp),%eax
  800b5c:	8d 50 01             	lea    0x1(%eax),%edx
  800b5f:	89 55 08             	mov    %edx,0x8(%ebp)
  800b62:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b65:	8d 4a 01             	lea    0x1(%edx),%ecx
  800b68:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800b6b:	8a 12                	mov    (%edx),%dl
  800b6d:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800b6f:	ff 4d 10             	decl   0x10(%ebp)
  800b72:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800b76:	74 09                	je     800b81 <strlcpy+0x3c>
  800b78:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b7b:	8a 00                	mov    (%eax),%al
  800b7d:	84 c0                	test   %al,%al
  800b7f:	75 d8                	jne    800b59 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800b81:	8b 45 08             	mov    0x8(%ebp),%eax
  800b84:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800b87:	8b 55 08             	mov    0x8(%ebp),%edx
  800b8a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800b8d:	29 c2                	sub    %eax,%edx
  800b8f:	89 d0                	mov    %edx,%eax
}
  800b91:	c9                   	leave  
  800b92:	c3                   	ret    

00800b93 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800b93:	55                   	push   %ebp
  800b94:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800b96:	eb 06                	jmp    800b9e <strcmp+0xb>
		p++, q++;
  800b98:	ff 45 08             	incl   0x8(%ebp)
  800b9b:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800b9e:	8b 45 08             	mov    0x8(%ebp),%eax
  800ba1:	8a 00                	mov    (%eax),%al
  800ba3:	84 c0                	test   %al,%al
  800ba5:	74 0e                	je     800bb5 <strcmp+0x22>
  800ba7:	8b 45 08             	mov    0x8(%ebp),%eax
  800baa:	8a 10                	mov    (%eax),%dl
  800bac:	8b 45 0c             	mov    0xc(%ebp),%eax
  800baf:	8a 00                	mov    (%eax),%al
  800bb1:	38 c2                	cmp    %al,%dl
  800bb3:	74 e3                	je     800b98 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800bb5:	8b 45 08             	mov    0x8(%ebp),%eax
  800bb8:	8a 00                	mov    (%eax),%al
  800bba:	0f b6 d0             	movzbl %al,%edx
  800bbd:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bc0:	8a 00                	mov    (%eax),%al
  800bc2:	0f b6 c0             	movzbl %al,%eax
  800bc5:	29 c2                	sub    %eax,%edx
  800bc7:	89 d0                	mov    %edx,%eax
}
  800bc9:	5d                   	pop    %ebp
  800bca:	c3                   	ret    

00800bcb <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800bcb:	55                   	push   %ebp
  800bcc:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800bce:	eb 09                	jmp    800bd9 <strncmp+0xe>
		n--, p++, q++;
  800bd0:	ff 4d 10             	decl   0x10(%ebp)
  800bd3:	ff 45 08             	incl   0x8(%ebp)
  800bd6:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800bd9:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800bdd:	74 17                	je     800bf6 <strncmp+0x2b>
  800bdf:	8b 45 08             	mov    0x8(%ebp),%eax
  800be2:	8a 00                	mov    (%eax),%al
  800be4:	84 c0                	test   %al,%al
  800be6:	74 0e                	je     800bf6 <strncmp+0x2b>
  800be8:	8b 45 08             	mov    0x8(%ebp),%eax
  800beb:	8a 10                	mov    (%eax),%dl
  800bed:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bf0:	8a 00                	mov    (%eax),%al
  800bf2:	38 c2                	cmp    %al,%dl
  800bf4:	74 da                	je     800bd0 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800bf6:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800bfa:	75 07                	jne    800c03 <strncmp+0x38>
		return 0;
  800bfc:	b8 00 00 00 00       	mov    $0x0,%eax
  800c01:	eb 14                	jmp    800c17 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800c03:	8b 45 08             	mov    0x8(%ebp),%eax
  800c06:	8a 00                	mov    (%eax),%al
  800c08:	0f b6 d0             	movzbl %al,%edx
  800c0b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c0e:	8a 00                	mov    (%eax),%al
  800c10:	0f b6 c0             	movzbl %al,%eax
  800c13:	29 c2                	sub    %eax,%edx
  800c15:	89 d0                	mov    %edx,%eax
}
  800c17:	5d                   	pop    %ebp
  800c18:	c3                   	ret    

00800c19 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800c19:	55                   	push   %ebp
  800c1a:	89 e5                	mov    %esp,%ebp
  800c1c:	83 ec 04             	sub    $0x4,%esp
  800c1f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c22:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800c25:	eb 12                	jmp    800c39 <strchr+0x20>
		if (*s == c)
  800c27:	8b 45 08             	mov    0x8(%ebp),%eax
  800c2a:	8a 00                	mov    (%eax),%al
  800c2c:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800c2f:	75 05                	jne    800c36 <strchr+0x1d>
			return (char *) s;
  800c31:	8b 45 08             	mov    0x8(%ebp),%eax
  800c34:	eb 11                	jmp    800c47 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800c36:	ff 45 08             	incl   0x8(%ebp)
  800c39:	8b 45 08             	mov    0x8(%ebp),%eax
  800c3c:	8a 00                	mov    (%eax),%al
  800c3e:	84 c0                	test   %al,%al
  800c40:	75 e5                	jne    800c27 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800c42:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800c47:	c9                   	leave  
  800c48:	c3                   	ret    

00800c49 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800c49:	55                   	push   %ebp
  800c4a:	89 e5                	mov    %esp,%ebp
  800c4c:	83 ec 04             	sub    $0x4,%esp
  800c4f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c52:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800c55:	eb 0d                	jmp    800c64 <strfind+0x1b>
		if (*s == c)
  800c57:	8b 45 08             	mov    0x8(%ebp),%eax
  800c5a:	8a 00                	mov    (%eax),%al
  800c5c:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800c5f:	74 0e                	je     800c6f <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800c61:	ff 45 08             	incl   0x8(%ebp)
  800c64:	8b 45 08             	mov    0x8(%ebp),%eax
  800c67:	8a 00                	mov    (%eax),%al
  800c69:	84 c0                	test   %al,%al
  800c6b:	75 ea                	jne    800c57 <strfind+0xe>
  800c6d:	eb 01                	jmp    800c70 <strfind+0x27>
		if (*s == c)
			break;
  800c6f:	90                   	nop
	return (char *) s;
  800c70:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800c73:	c9                   	leave  
  800c74:	c3                   	ret    

00800c75 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800c75:	55                   	push   %ebp
  800c76:	89 e5                	mov    %esp,%ebp
  800c78:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800c7b:	8b 45 08             	mov    0x8(%ebp),%eax
  800c7e:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800c81:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800c85:	76 63                	jbe    800cea <memset+0x75>
		uint64 data_block = c;
  800c87:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c8a:	99                   	cltd   
  800c8b:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c8e:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800c91:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c94:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c97:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800c9b:	c1 e0 08             	shl    $0x8,%eax
  800c9e:	09 45 f0             	or     %eax,-0x10(%ebp)
  800ca1:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800ca4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ca7:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800caa:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800cae:	c1 e0 10             	shl    $0x10,%eax
  800cb1:	09 45 f0             	or     %eax,-0x10(%ebp)
  800cb4:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800cb7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800cba:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800cbd:	89 c2                	mov    %eax,%edx
  800cbf:	b8 00 00 00 00       	mov    $0x0,%eax
  800cc4:	09 45 f0             	or     %eax,-0x10(%ebp)
  800cc7:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800cca:	eb 18                	jmp    800ce4 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800ccc:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800ccf:	8d 41 08             	lea    0x8(%ecx),%eax
  800cd2:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800cd5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800cd8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800cdb:	89 01                	mov    %eax,(%ecx)
  800cdd:	89 51 04             	mov    %edx,0x4(%ecx)
  800ce0:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800ce4:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800ce8:	77 e2                	ja     800ccc <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800cea:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800cee:	74 23                	je     800d13 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800cf0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800cf3:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800cf6:	eb 0e                	jmp    800d06 <memset+0x91>
			*p8++ = (uint8)c;
  800cf8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800cfb:	8d 50 01             	lea    0x1(%eax),%edx
  800cfe:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800d01:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d04:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800d06:	8b 45 10             	mov    0x10(%ebp),%eax
  800d09:	8d 50 ff             	lea    -0x1(%eax),%edx
  800d0c:	89 55 10             	mov    %edx,0x10(%ebp)
  800d0f:	85 c0                	test   %eax,%eax
  800d11:	75 e5                	jne    800cf8 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800d13:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800d16:	c9                   	leave  
  800d17:	c3                   	ret    

00800d18 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800d18:	55                   	push   %ebp
  800d19:	89 e5                	mov    %esp,%ebp
  800d1b:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800d1e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d21:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800d24:	8b 45 08             	mov    0x8(%ebp),%eax
  800d27:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800d2a:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800d2e:	76 24                	jbe    800d54 <memcpy+0x3c>
		while(n >= 8){
  800d30:	eb 1c                	jmp    800d4e <memcpy+0x36>
			*d64 = *s64;
  800d32:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d35:	8b 50 04             	mov    0x4(%eax),%edx
  800d38:	8b 00                	mov    (%eax),%eax
  800d3a:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  800d3d:	89 01                	mov    %eax,(%ecx)
  800d3f:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  800d42:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  800d46:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  800d4a:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  800d4e:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800d52:	77 de                	ja     800d32 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  800d54:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800d58:	74 31                	je     800d8b <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  800d5a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d5d:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  800d60:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800d63:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  800d66:	eb 16                	jmp    800d7e <memcpy+0x66>
			*d8++ = *s8++;
  800d68:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d6b:	8d 50 01             	lea    0x1(%eax),%edx
  800d6e:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800d71:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d74:	8d 4a 01             	lea    0x1(%edx),%ecx
  800d77:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  800d7a:	8a 12                	mov    (%edx),%dl
  800d7c:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  800d7e:	8b 45 10             	mov    0x10(%ebp),%eax
  800d81:	8d 50 ff             	lea    -0x1(%eax),%edx
  800d84:	89 55 10             	mov    %edx,0x10(%ebp)
  800d87:	85 c0                	test   %eax,%eax
  800d89:	75 dd                	jne    800d68 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  800d8b:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800d8e:	c9                   	leave  
  800d8f:	c3                   	ret    

00800d90 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  800d90:	55                   	push   %ebp
  800d91:	89 e5                	mov    %esp,%ebp
  800d93:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  800d96:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d99:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  800d9c:	8b 45 08             	mov    0x8(%ebp),%eax
  800d9f:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  800da2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800da5:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800da8:	73 50                	jae    800dfa <memmove+0x6a>
  800daa:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800dad:	8b 45 10             	mov    0x10(%ebp),%eax
  800db0:	01 d0                	add    %edx,%eax
  800db2:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800db5:	76 43                	jbe    800dfa <memmove+0x6a>
		s += n;
  800db7:	8b 45 10             	mov    0x10(%ebp),%eax
  800dba:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  800dbd:	8b 45 10             	mov    0x10(%ebp),%eax
  800dc0:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  800dc3:	eb 10                	jmp    800dd5 <memmove+0x45>
			*--d = *--s;
  800dc5:	ff 4d f8             	decl   -0x8(%ebp)
  800dc8:	ff 4d fc             	decl   -0x4(%ebp)
  800dcb:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800dce:	8a 10                	mov    (%eax),%dl
  800dd0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800dd3:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  800dd5:	8b 45 10             	mov    0x10(%ebp),%eax
  800dd8:	8d 50 ff             	lea    -0x1(%eax),%edx
  800ddb:	89 55 10             	mov    %edx,0x10(%ebp)
  800dde:	85 c0                	test   %eax,%eax
  800de0:	75 e3                	jne    800dc5 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  800de2:	eb 23                	jmp    800e07 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  800de4:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800de7:	8d 50 01             	lea    0x1(%eax),%edx
  800dea:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800ded:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800df0:	8d 4a 01             	lea    0x1(%edx),%ecx
  800df3:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  800df6:	8a 12                	mov    (%edx),%dl
  800df8:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  800dfa:	8b 45 10             	mov    0x10(%ebp),%eax
  800dfd:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e00:	89 55 10             	mov    %edx,0x10(%ebp)
  800e03:	85 c0                	test   %eax,%eax
  800e05:	75 dd                	jne    800de4 <memmove+0x54>
			*d++ = *s++;

	return dst;
  800e07:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800e0a:	c9                   	leave  
  800e0b:	c3                   	ret    

00800e0c <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  800e0c:	55                   	push   %ebp
  800e0d:	89 e5                	mov    %esp,%ebp
  800e0f:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  800e12:	8b 45 08             	mov    0x8(%ebp),%eax
  800e15:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  800e18:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e1b:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  800e1e:	eb 2a                	jmp    800e4a <memcmp+0x3e>
		if (*s1 != *s2)
  800e20:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e23:	8a 10                	mov    (%eax),%dl
  800e25:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e28:	8a 00                	mov    (%eax),%al
  800e2a:	38 c2                	cmp    %al,%dl
  800e2c:	74 16                	je     800e44 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  800e2e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e31:	8a 00                	mov    (%eax),%al
  800e33:	0f b6 d0             	movzbl %al,%edx
  800e36:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e39:	8a 00                	mov    (%eax),%al
  800e3b:	0f b6 c0             	movzbl %al,%eax
  800e3e:	29 c2                	sub    %eax,%edx
  800e40:	89 d0                	mov    %edx,%eax
  800e42:	eb 18                	jmp    800e5c <memcmp+0x50>
		s1++, s2++;
  800e44:	ff 45 fc             	incl   -0x4(%ebp)
  800e47:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  800e4a:	8b 45 10             	mov    0x10(%ebp),%eax
  800e4d:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e50:	89 55 10             	mov    %edx,0x10(%ebp)
  800e53:	85 c0                	test   %eax,%eax
  800e55:	75 c9                	jne    800e20 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  800e57:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800e5c:	c9                   	leave  
  800e5d:	c3                   	ret    

00800e5e <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  800e5e:	55                   	push   %ebp
  800e5f:	89 e5                	mov    %esp,%ebp
  800e61:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  800e64:	8b 55 08             	mov    0x8(%ebp),%edx
  800e67:	8b 45 10             	mov    0x10(%ebp),%eax
  800e6a:	01 d0                	add    %edx,%eax
  800e6c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  800e6f:	eb 15                	jmp    800e86 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  800e71:	8b 45 08             	mov    0x8(%ebp),%eax
  800e74:	8a 00                	mov    (%eax),%al
  800e76:	0f b6 d0             	movzbl %al,%edx
  800e79:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e7c:	0f b6 c0             	movzbl %al,%eax
  800e7f:	39 c2                	cmp    %eax,%edx
  800e81:	74 0d                	je     800e90 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  800e83:	ff 45 08             	incl   0x8(%ebp)
  800e86:	8b 45 08             	mov    0x8(%ebp),%eax
  800e89:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  800e8c:	72 e3                	jb     800e71 <memfind+0x13>
  800e8e:	eb 01                	jmp    800e91 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  800e90:	90                   	nop
	return (void *) s;
  800e91:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800e94:	c9                   	leave  
  800e95:	c3                   	ret    

00800e96 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  800e96:	55                   	push   %ebp
  800e97:	89 e5                	mov    %esp,%ebp
  800e99:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  800e9c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  800ea3:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  800eaa:	eb 03                	jmp    800eaf <strtol+0x19>
		s++;
  800eac:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  800eaf:	8b 45 08             	mov    0x8(%ebp),%eax
  800eb2:	8a 00                	mov    (%eax),%al
  800eb4:	3c 20                	cmp    $0x20,%al
  800eb6:	74 f4                	je     800eac <strtol+0x16>
  800eb8:	8b 45 08             	mov    0x8(%ebp),%eax
  800ebb:	8a 00                	mov    (%eax),%al
  800ebd:	3c 09                	cmp    $0x9,%al
  800ebf:	74 eb                	je     800eac <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  800ec1:	8b 45 08             	mov    0x8(%ebp),%eax
  800ec4:	8a 00                	mov    (%eax),%al
  800ec6:	3c 2b                	cmp    $0x2b,%al
  800ec8:	75 05                	jne    800ecf <strtol+0x39>
		s++;
  800eca:	ff 45 08             	incl   0x8(%ebp)
  800ecd:	eb 13                	jmp    800ee2 <strtol+0x4c>
	else if (*s == '-')
  800ecf:	8b 45 08             	mov    0x8(%ebp),%eax
  800ed2:	8a 00                	mov    (%eax),%al
  800ed4:	3c 2d                	cmp    $0x2d,%al
  800ed6:	75 0a                	jne    800ee2 <strtol+0x4c>
		s++, neg = 1;
  800ed8:	ff 45 08             	incl   0x8(%ebp)
  800edb:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  800ee2:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ee6:	74 06                	je     800eee <strtol+0x58>
  800ee8:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  800eec:	75 20                	jne    800f0e <strtol+0x78>
  800eee:	8b 45 08             	mov    0x8(%ebp),%eax
  800ef1:	8a 00                	mov    (%eax),%al
  800ef3:	3c 30                	cmp    $0x30,%al
  800ef5:	75 17                	jne    800f0e <strtol+0x78>
  800ef7:	8b 45 08             	mov    0x8(%ebp),%eax
  800efa:	40                   	inc    %eax
  800efb:	8a 00                	mov    (%eax),%al
  800efd:	3c 78                	cmp    $0x78,%al
  800eff:	75 0d                	jne    800f0e <strtol+0x78>
		s += 2, base = 16;
  800f01:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  800f05:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  800f0c:	eb 28                	jmp    800f36 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  800f0e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f12:	75 15                	jne    800f29 <strtol+0x93>
  800f14:	8b 45 08             	mov    0x8(%ebp),%eax
  800f17:	8a 00                	mov    (%eax),%al
  800f19:	3c 30                	cmp    $0x30,%al
  800f1b:	75 0c                	jne    800f29 <strtol+0x93>
		s++, base = 8;
  800f1d:	ff 45 08             	incl   0x8(%ebp)
  800f20:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  800f27:	eb 0d                	jmp    800f36 <strtol+0xa0>
	else if (base == 0)
  800f29:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f2d:	75 07                	jne    800f36 <strtol+0xa0>
		base = 10;
  800f2f:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  800f36:	8b 45 08             	mov    0x8(%ebp),%eax
  800f39:	8a 00                	mov    (%eax),%al
  800f3b:	3c 2f                	cmp    $0x2f,%al
  800f3d:	7e 19                	jle    800f58 <strtol+0xc2>
  800f3f:	8b 45 08             	mov    0x8(%ebp),%eax
  800f42:	8a 00                	mov    (%eax),%al
  800f44:	3c 39                	cmp    $0x39,%al
  800f46:	7f 10                	jg     800f58 <strtol+0xc2>
			dig = *s - '0';
  800f48:	8b 45 08             	mov    0x8(%ebp),%eax
  800f4b:	8a 00                	mov    (%eax),%al
  800f4d:	0f be c0             	movsbl %al,%eax
  800f50:	83 e8 30             	sub    $0x30,%eax
  800f53:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800f56:	eb 42                	jmp    800f9a <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  800f58:	8b 45 08             	mov    0x8(%ebp),%eax
  800f5b:	8a 00                	mov    (%eax),%al
  800f5d:	3c 60                	cmp    $0x60,%al
  800f5f:	7e 19                	jle    800f7a <strtol+0xe4>
  800f61:	8b 45 08             	mov    0x8(%ebp),%eax
  800f64:	8a 00                	mov    (%eax),%al
  800f66:	3c 7a                	cmp    $0x7a,%al
  800f68:	7f 10                	jg     800f7a <strtol+0xe4>
			dig = *s - 'a' + 10;
  800f6a:	8b 45 08             	mov    0x8(%ebp),%eax
  800f6d:	8a 00                	mov    (%eax),%al
  800f6f:	0f be c0             	movsbl %al,%eax
  800f72:	83 e8 57             	sub    $0x57,%eax
  800f75:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800f78:	eb 20                	jmp    800f9a <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  800f7a:	8b 45 08             	mov    0x8(%ebp),%eax
  800f7d:	8a 00                	mov    (%eax),%al
  800f7f:	3c 40                	cmp    $0x40,%al
  800f81:	7e 39                	jle    800fbc <strtol+0x126>
  800f83:	8b 45 08             	mov    0x8(%ebp),%eax
  800f86:	8a 00                	mov    (%eax),%al
  800f88:	3c 5a                	cmp    $0x5a,%al
  800f8a:	7f 30                	jg     800fbc <strtol+0x126>
			dig = *s - 'A' + 10;
  800f8c:	8b 45 08             	mov    0x8(%ebp),%eax
  800f8f:	8a 00                	mov    (%eax),%al
  800f91:	0f be c0             	movsbl %al,%eax
  800f94:	83 e8 37             	sub    $0x37,%eax
  800f97:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  800f9a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800f9d:	3b 45 10             	cmp    0x10(%ebp),%eax
  800fa0:	7d 19                	jge    800fbb <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  800fa2:	ff 45 08             	incl   0x8(%ebp)
  800fa5:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800fa8:	0f af 45 10          	imul   0x10(%ebp),%eax
  800fac:	89 c2                	mov    %eax,%edx
  800fae:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800fb1:	01 d0                	add    %edx,%eax
  800fb3:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  800fb6:	e9 7b ff ff ff       	jmp    800f36 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  800fbb:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  800fbc:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800fc0:	74 08                	je     800fca <strtol+0x134>
		*endptr = (char *) s;
  800fc2:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fc5:	8b 55 08             	mov    0x8(%ebp),%edx
  800fc8:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  800fca:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  800fce:	74 07                	je     800fd7 <strtol+0x141>
  800fd0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800fd3:	f7 d8                	neg    %eax
  800fd5:	eb 03                	jmp    800fda <strtol+0x144>
  800fd7:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800fda:	c9                   	leave  
  800fdb:	c3                   	ret    

00800fdc <ltostr>:

void
ltostr(long value, char *str)
{
  800fdc:	55                   	push   %ebp
  800fdd:	89 e5                	mov    %esp,%ebp
  800fdf:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  800fe2:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  800fe9:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  800ff0:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800ff4:	79 13                	jns    801009 <ltostr+0x2d>
	{
		neg = 1;
  800ff6:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  800ffd:	8b 45 0c             	mov    0xc(%ebp),%eax
  801000:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801003:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801006:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801009:	8b 45 08             	mov    0x8(%ebp),%eax
  80100c:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801011:	99                   	cltd   
  801012:	f7 f9                	idiv   %ecx
  801014:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801017:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80101a:	8d 50 01             	lea    0x1(%eax),%edx
  80101d:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801020:	89 c2                	mov    %eax,%edx
  801022:	8b 45 0c             	mov    0xc(%ebp),%eax
  801025:	01 d0                	add    %edx,%eax
  801027:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80102a:	83 c2 30             	add    $0x30,%edx
  80102d:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  80102f:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801032:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801037:	f7 e9                	imul   %ecx
  801039:	c1 fa 02             	sar    $0x2,%edx
  80103c:	89 c8                	mov    %ecx,%eax
  80103e:	c1 f8 1f             	sar    $0x1f,%eax
  801041:	29 c2                	sub    %eax,%edx
  801043:	89 d0                	mov    %edx,%eax
  801045:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801048:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80104c:	75 bb                	jne    801009 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  80104e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801055:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801058:	48                   	dec    %eax
  801059:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  80105c:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801060:	74 3d                	je     80109f <ltostr+0xc3>
		start = 1 ;
  801062:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801069:	eb 34                	jmp    80109f <ltostr+0xc3>
	{
		char tmp = str[start] ;
  80106b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80106e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801071:	01 d0                	add    %edx,%eax
  801073:	8a 00                	mov    (%eax),%al
  801075:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801078:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80107b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80107e:	01 c2                	add    %eax,%edx
  801080:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801083:	8b 45 0c             	mov    0xc(%ebp),%eax
  801086:	01 c8                	add    %ecx,%eax
  801088:	8a 00                	mov    (%eax),%al
  80108a:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  80108c:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80108f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801092:	01 c2                	add    %eax,%edx
  801094:	8a 45 eb             	mov    -0x15(%ebp),%al
  801097:	88 02                	mov    %al,(%edx)
		start++ ;
  801099:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  80109c:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  80109f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8010a2:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8010a5:	7c c4                	jl     80106b <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  8010a7:	8b 55 f8             	mov    -0x8(%ebp),%edx
  8010aa:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010ad:	01 d0                	add    %edx,%eax
  8010af:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  8010b2:	90                   	nop
  8010b3:	c9                   	leave  
  8010b4:	c3                   	ret    

008010b5 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  8010b5:	55                   	push   %ebp
  8010b6:	89 e5                	mov    %esp,%ebp
  8010b8:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  8010bb:	ff 75 08             	pushl  0x8(%ebp)
  8010be:	e8 c4 f9 ff ff       	call   800a87 <strlen>
  8010c3:	83 c4 04             	add    $0x4,%esp
  8010c6:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  8010c9:	ff 75 0c             	pushl  0xc(%ebp)
  8010cc:	e8 b6 f9 ff ff       	call   800a87 <strlen>
  8010d1:	83 c4 04             	add    $0x4,%esp
  8010d4:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  8010d7:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8010de:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8010e5:	eb 17                	jmp    8010fe <strcconcat+0x49>
		final[s] = str1[s] ;
  8010e7:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8010ea:	8b 45 10             	mov    0x10(%ebp),%eax
  8010ed:	01 c2                	add    %eax,%edx
  8010ef:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8010f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8010f5:	01 c8                	add    %ecx,%eax
  8010f7:	8a 00                	mov    (%eax),%al
  8010f9:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  8010fb:	ff 45 fc             	incl   -0x4(%ebp)
  8010fe:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801101:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801104:	7c e1                	jl     8010e7 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801106:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  80110d:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801114:	eb 1f                	jmp    801135 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801116:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801119:	8d 50 01             	lea    0x1(%eax),%edx
  80111c:	89 55 fc             	mov    %edx,-0x4(%ebp)
  80111f:	89 c2                	mov    %eax,%edx
  801121:	8b 45 10             	mov    0x10(%ebp),%eax
  801124:	01 c2                	add    %eax,%edx
  801126:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801129:	8b 45 0c             	mov    0xc(%ebp),%eax
  80112c:	01 c8                	add    %ecx,%eax
  80112e:	8a 00                	mov    (%eax),%al
  801130:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801132:	ff 45 f8             	incl   -0x8(%ebp)
  801135:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801138:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80113b:	7c d9                	jl     801116 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  80113d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801140:	8b 45 10             	mov    0x10(%ebp),%eax
  801143:	01 d0                	add    %edx,%eax
  801145:	c6 00 00             	movb   $0x0,(%eax)
}
  801148:	90                   	nop
  801149:	c9                   	leave  
  80114a:	c3                   	ret    

0080114b <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  80114b:	55                   	push   %ebp
  80114c:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  80114e:	8b 45 14             	mov    0x14(%ebp),%eax
  801151:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801157:	8b 45 14             	mov    0x14(%ebp),%eax
  80115a:	8b 00                	mov    (%eax),%eax
  80115c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801163:	8b 45 10             	mov    0x10(%ebp),%eax
  801166:	01 d0                	add    %edx,%eax
  801168:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  80116e:	eb 0c                	jmp    80117c <strsplit+0x31>
			*string++ = 0;
  801170:	8b 45 08             	mov    0x8(%ebp),%eax
  801173:	8d 50 01             	lea    0x1(%eax),%edx
  801176:	89 55 08             	mov    %edx,0x8(%ebp)
  801179:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  80117c:	8b 45 08             	mov    0x8(%ebp),%eax
  80117f:	8a 00                	mov    (%eax),%al
  801181:	84 c0                	test   %al,%al
  801183:	74 18                	je     80119d <strsplit+0x52>
  801185:	8b 45 08             	mov    0x8(%ebp),%eax
  801188:	8a 00                	mov    (%eax),%al
  80118a:	0f be c0             	movsbl %al,%eax
  80118d:	50                   	push   %eax
  80118e:	ff 75 0c             	pushl  0xc(%ebp)
  801191:	e8 83 fa ff ff       	call   800c19 <strchr>
  801196:	83 c4 08             	add    $0x8,%esp
  801199:	85 c0                	test   %eax,%eax
  80119b:	75 d3                	jne    801170 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  80119d:	8b 45 08             	mov    0x8(%ebp),%eax
  8011a0:	8a 00                	mov    (%eax),%al
  8011a2:	84 c0                	test   %al,%al
  8011a4:	74 5a                	je     801200 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  8011a6:	8b 45 14             	mov    0x14(%ebp),%eax
  8011a9:	8b 00                	mov    (%eax),%eax
  8011ab:	83 f8 0f             	cmp    $0xf,%eax
  8011ae:	75 07                	jne    8011b7 <strsplit+0x6c>
		{
			return 0;
  8011b0:	b8 00 00 00 00       	mov    $0x0,%eax
  8011b5:	eb 66                	jmp    80121d <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  8011b7:	8b 45 14             	mov    0x14(%ebp),%eax
  8011ba:	8b 00                	mov    (%eax),%eax
  8011bc:	8d 48 01             	lea    0x1(%eax),%ecx
  8011bf:	8b 55 14             	mov    0x14(%ebp),%edx
  8011c2:	89 0a                	mov    %ecx,(%edx)
  8011c4:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8011cb:	8b 45 10             	mov    0x10(%ebp),%eax
  8011ce:	01 c2                	add    %eax,%edx
  8011d0:	8b 45 08             	mov    0x8(%ebp),%eax
  8011d3:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  8011d5:	eb 03                	jmp    8011da <strsplit+0x8f>
			string++;
  8011d7:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  8011da:	8b 45 08             	mov    0x8(%ebp),%eax
  8011dd:	8a 00                	mov    (%eax),%al
  8011df:	84 c0                	test   %al,%al
  8011e1:	74 8b                	je     80116e <strsplit+0x23>
  8011e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8011e6:	8a 00                	mov    (%eax),%al
  8011e8:	0f be c0             	movsbl %al,%eax
  8011eb:	50                   	push   %eax
  8011ec:	ff 75 0c             	pushl  0xc(%ebp)
  8011ef:	e8 25 fa ff ff       	call   800c19 <strchr>
  8011f4:	83 c4 08             	add    $0x8,%esp
  8011f7:	85 c0                	test   %eax,%eax
  8011f9:	74 dc                	je     8011d7 <strsplit+0x8c>
			string++;
	}
  8011fb:	e9 6e ff ff ff       	jmp    80116e <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801200:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801201:	8b 45 14             	mov    0x14(%ebp),%eax
  801204:	8b 00                	mov    (%eax),%eax
  801206:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80120d:	8b 45 10             	mov    0x10(%ebp),%eax
  801210:	01 d0                	add    %edx,%eax
  801212:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801218:	b8 01 00 00 00       	mov    $0x1,%eax
}
  80121d:	c9                   	leave  
  80121e:	c3                   	ret    

0080121f <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  80121f:	55                   	push   %ebp
  801220:	89 e5                	mov    %esp,%ebp
  801222:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801225:	8b 45 08             	mov    0x8(%ebp),%eax
  801228:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  80122b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801232:	eb 4a                	jmp    80127e <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801234:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801237:	8b 45 08             	mov    0x8(%ebp),%eax
  80123a:	01 c2                	add    %eax,%edx
  80123c:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80123f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801242:	01 c8                	add    %ecx,%eax
  801244:	8a 00                	mov    (%eax),%al
  801246:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801248:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80124b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80124e:	01 d0                	add    %edx,%eax
  801250:	8a 00                	mov    (%eax),%al
  801252:	3c 40                	cmp    $0x40,%al
  801254:	7e 25                	jle    80127b <str2lower+0x5c>
  801256:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801259:	8b 45 0c             	mov    0xc(%ebp),%eax
  80125c:	01 d0                	add    %edx,%eax
  80125e:	8a 00                	mov    (%eax),%al
  801260:	3c 5a                	cmp    $0x5a,%al
  801262:	7f 17                	jg     80127b <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801264:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801267:	8b 45 08             	mov    0x8(%ebp),%eax
  80126a:	01 d0                	add    %edx,%eax
  80126c:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80126f:	8b 55 08             	mov    0x8(%ebp),%edx
  801272:	01 ca                	add    %ecx,%edx
  801274:	8a 12                	mov    (%edx),%dl
  801276:	83 c2 20             	add    $0x20,%edx
  801279:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  80127b:	ff 45 fc             	incl   -0x4(%ebp)
  80127e:	ff 75 0c             	pushl  0xc(%ebp)
  801281:	e8 01 f8 ff ff       	call   800a87 <strlen>
  801286:	83 c4 04             	add    $0x4,%esp
  801289:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80128c:	7f a6                	jg     801234 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  80128e:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801291:	c9                   	leave  
  801292:	c3                   	ret    

00801293 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801293:	55                   	push   %ebp
  801294:	89 e5                	mov    %esp,%ebp
  801296:	57                   	push   %edi
  801297:	56                   	push   %esi
  801298:	53                   	push   %ebx
  801299:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  80129c:	8b 45 08             	mov    0x8(%ebp),%eax
  80129f:	8b 55 0c             	mov    0xc(%ebp),%edx
  8012a2:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8012a5:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8012a8:	8b 7d 18             	mov    0x18(%ebp),%edi
  8012ab:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8012ae:	cd 30                	int    $0x30
  8012b0:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8012b3:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8012b6:	83 c4 10             	add    $0x10,%esp
  8012b9:	5b                   	pop    %ebx
  8012ba:	5e                   	pop    %esi
  8012bb:	5f                   	pop    %edi
  8012bc:	5d                   	pop    %ebp
  8012bd:	c3                   	ret    

008012be <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  8012be:	55                   	push   %ebp
  8012bf:	89 e5                	mov    %esp,%ebp
  8012c1:	83 ec 04             	sub    $0x4,%esp
  8012c4:	8b 45 10             	mov    0x10(%ebp),%eax
  8012c7:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  8012ca:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8012cd:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8012d1:	8b 45 08             	mov    0x8(%ebp),%eax
  8012d4:	6a 00                	push   $0x0
  8012d6:	51                   	push   %ecx
  8012d7:	52                   	push   %edx
  8012d8:	ff 75 0c             	pushl  0xc(%ebp)
  8012db:	50                   	push   %eax
  8012dc:	6a 00                	push   $0x0
  8012de:	e8 b0 ff ff ff       	call   801293 <syscall>
  8012e3:	83 c4 18             	add    $0x18,%esp
}
  8012e6:	90                   	nop
  8012e7:	c9                   	leave  
  8012e8:	c3                   	ret    

008012e9 <sys_cgetc>:

int
sys_cgetc(void)
{
  8012e9:	55                   	push   %ebp
  8012ea:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8012ec:	6a 00                	push   $0x0
  8012ee:	6a 00                	push   $0x0
  8012f0:	6a 00                	push   $0x0
  8012f2:	6a 00                	push   $0x0
  8012f4:	6a 00                	push   $0x0
  8012f6:	6a 02                	push   $0x2
  8012f8:	e8 96 ff ff ff       	call   801293 <syscall>
  8012fd:	83 c4 18             	add    $0x18,%esp
}
  801300:	c9                   	leave  
  801301:	c3                   	ret    

00801302 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801302:	55                   	push   %ebp
  801303:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801305:	6a 00                	push   $0x0
  801307:	6a 00                	push   $0x0
  801309:	6a 00                	push   $0x0
  80130b:	6a 00                	push   $0x0
  80130d:	6a 00                	push   $0x0
  80130f:	6a 03                	push   $0x3
  801311:	e8 7d ff ff ff       	call   801293 <syscall>
  801316:	83 c4 18             	add    $0x18,%esp
}
  801319:	90                   	nop
  80131a:	c9                   	leave  
  80131b:	c3                   	ret    

0080131c <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  80131c:	55                   	push   %ebp
  80131d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  80131f:	6a 00                	push   $0x0
  801321:	6a 00                	push   $0x0
  801323:	6a 00                	push   $0x0
  801325:	6a 00                	push   $0x0
  801327:	6a 00                	push   $0x0
  801329:	6a 04                	push   $0x4
  80132b:	e8 63 ff ff ff       	call   801293 <syscall>
  801330:	83 c4 18             	add    $0x18,%esp
}
  801333:	90                   	nop
  801334:	c9                   	leave  
  801335:	c3                   	ret    

00801336 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801336:	55                   	push   %ebp
  801337:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801339:	8b 55 0c             	mov    0xc(%ebp),%edx
  80133c:	8b 45 08             	mov    0x8(%ebp),%eax
  80133f:	6a 00                	push   $0x0
  801341:	6a 00                	push   $0x0
  801343:	6a 00                	push   $0x0
  801345:	52                   	push   %edx
  801346:	50                   	push   %eax
  801347:	6a 08                	push   $0x8
  801349:	e8 45 ff ff ff       	call   801293 <syscall>
  80134e:	83 c4 18             	add    $0x18,%esp
}
  801351:	c9                   	leave  
  801352:	c3                   	ret    

00801353 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801353:	55                   	push   %ebp
  801354:	89 e5                	mov    %esp,%ebp
  801356:	56                   	push   %esi
  801357:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801358:	8b 75 18             	mov    0x18(%ebp),%esi
  80135b:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80135e:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801361:	8b 55 0c             	mov    0xc(%ebp),%edx
  801364:	8b 45 08             	mov    0x8(%ebp),%eax
  801367:	56                   	push   %esi
  801368:	53                   	push   %ebx
  801369:	51                   	push   %ecx
  80136a:	52                   	push   %edx
  80136b:	50                   	push   %eax
  80136c:	6a 09                	push   $0x9
  80136e:	e8 20 ff ff ff       	call   801293 <syscall>
  801373:	83 c4 18             	add    $0x18,%esp
}
  801376:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801379:	5b                   	pop    %ebx
  80137a:	5e                   	pop    %esi
  80137b:	5d                   	pop    %ebp
  80137c:	c3                   	ret    

0080137d <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  80137d:	55                   	push   %ebp
  80137e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801380:	6a 00                	push   $0x0
  801382:	6a 00                	push   $0x0
  801384:	6a 00                	push   $0x0
  801386:	6a 00                	push   $0x0
  801388:	ff 75 08             	pushl  0x8(%ebp)
  80138b:	6a 0a                	push   $0xa
  80138d:	e8 01 ff ff ff       	call   801293 <syscall>
  801392:	83 c4 18             	add    $0x18,%esp
}
  801395:	c9                   	leave  
  801396:	c3                   	ret    

00801397 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801397:	55                   	push   %ebp
  801398:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  80139a:	6a 00                	push   $0x0
  80139c:	6a 00                	push   $0x0
  80139e:	6a 00                	push   $0x0
  8013a0:	ff 75 0c             	pushl  0xc(%ebp)
  8013a3:	ff 75 08             	pushl  0x8(%ebp)
  8013a6:	6a 0b                	push   $0xb
  8013a8:	e8 e6 fe ff ff       	call   801293 <syscall>
  8013ad:	83 c4 18             	add    $0x18,%esp
}
  8013b0:	c9                   	leave  
  8013b1:	c3                   	ret    

008013b2 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8013b2:	55                   	push   %ebp
  8013b3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8013b5:	6a 00                	push   $0x0
  8013b7:	6a 00                	push   $0x0
  8013b9:	6a 00                	push   $0x0
  8013bb:	6a 00                	push   $0x0
  8013bd:	6a 00                	push   $0x0
  8013bf:	6a 0c                	push   $0xc
  8013c1:	e8 cd fe ff ff       	call   801293 <syscall>
  8013c6:	83 c4 18             	add    $0x18,%esp
}
  8013c9:	c9                   	leave  
  8013ca:	c3                   	ret    

008013cb <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8013cb:	55                   	push   %ebp
  8013cc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8013ce:	6a 00                	push   $0x0
  8013d0:	6a 00                	push   $0x0
  8013d2:	6a 00                	push   $0x0
  8013d4:	6a 00                	push   $0x0
  8013d6:	6a 00                	push   $0x0
  8013d8:	6a 0d                	push   $0xd
  8013da:	e8 b4 fe ff ff       	call   801293 <syscall>
  8013df:	83 c4 18             	add    $0x18,%esp
}
  8013e2:	c9                   	leave  
  8013e3:	c3                   	ret    

008013e4 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  8013e4:	55                   	push   %ebp
  8013e5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  8013e7:	6a 00                	push   $0x0
  8013e9:	6a 00                	push   $0x0
  8013eb:	6a 00                	push   $0x0
  8013ed:	6a 00                	push   $0x0
  8013ef:	6a 00                	push   $0x0
  8013f1:	6a 0e                	push   $0xe
  8013f3:	e8 9b fe ff ff       	call   801293 <syscall>
  8013f8:	83 c4 18             	add    $0x18,%esp
}
  8013fb:	c9                   	leave  
  8013fc:	c3                   	ret    

008013fd <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8013fd:	55                   	push   %ebp
  8013fe:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801400:	6a 00                	push   $0x0
  801402:	6a 00                	push   $0x0
  801404:	6a 00                	push   $0x0
  801406:	6a 00                	push   $0x0
  801408:	6a 00                	push   $0x0
  80140a:	6a 0f                	push   $0xf
  80140c:	e8 82 fe ff ff       	call   801293 <syscall>
  801411:	83 c4 18             	add    $0x18,%esp
}
  801414:	c9                   	leave  
  801415:	c3                   	ret    

00801416 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801416:	55                   	push   %ebp
  801417:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801419:	6a 00                	push   $0x0
  80141b:	6a 00                	push   $0x0
  80141d:	6a 00                	push   $0x0
  80141f:	6a 00                	push   $0x0
  801421:	ff 75 08             	pushl  0x8(%ebp)
  801424:	6a 10                	push   $0x10
  801426:	e8 68 fe ff ff       	call   801293 <syscall>
  80142b:	83 c4 18             	add    $0x18,%esp
}
  80142e:	c9                   	leave  
  80142f:	c3                   	ret    

00801430 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801430:	55                   	push   %ebp
  801431:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801433:	6a 00                	push   $0x0
  801435:	6a 00                	push   $0x0
  801437:	6a 00                	push   $0x0
  801439:	6a 00                	push   $0x0
  80143b:	6a 00                	push   $0x0
  80143d:	6a 11                	push   $0x11
  80143f:	e8 4f fe ff ff       	call   801293 <syscall>
  801444:	83 c4 18             	add    $0x18,%esp
}
  801447:	90                   	nop
  801448:	c9                   	leave  
  801449:	c3                   	ret    

0080144a <sys_cputc>:

void
sys_cputc(const char c)
{
  80144a:	55                   	push   %ebp
  80144b:	89 e5                	mov    %esp,%ebp
  80144d:	83 ec 04             	sub    $0x4,%esp
  801450:	8b 45 08             	mov    0x8(%ebp),%eax
  801453:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801456:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80145a:	6a 00                	push   $0x0
  80145c:	6a 00                	push   $0x0
  80145e:	6a 00                	push   $0x0
  801460:	6a 00                	push   $0x0
  801462:	50                   	push   %eax
  801463:	6a 01                	push   $0x1
  801465:	e8 29 fe ff ff       	call   801293 <syscall>
  80146a:	83 c4 18             	add    $0x18,%esp
}
  80146d:	90                   	nop
  80146e:	c9                   	leave  
  80146f:	c3                   	ret    

00801470 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801470:	55                   	push   %ebp
  801471:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801473:	6a 00                	push   $0x0
  801475:	6a 00                	push   $0x0
  801477:	6a 00                	push   $0x0
  801479:	6a 00                	push   $0x0
  80147b:	6a 00                	push   $0x0
  80147d:	6a 14                	push   $0x14
  80147f:	e8 0f fe ff ff       	call   801293 <syscall>
  801484:	83 c4 18             	add    $0x18,%esp
}
  801487:	90                   	nop
  801488:	c9                   	leave  
  801489:	c3                   	ret    

0080148a <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  80148a:	55                   	push   %ebp
  80148b:	89 e5                	mov    %esp,%ebp
  80148d:	83 ec 04             	sub    $0x4,%esp
  801490:	8b 45 10             	mov    0x10(%ebp),%eax
  801493:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801496:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801499:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80149d:	8b 45 08             	mov    0x8(%ebp),%eax
  8014a0:	6a 00                	push   $0x0
  8014a2:	51                   	push   %ecx
  8014a3:	52                   	push   %edx
  8014a4:	ff 75 0c             	pushl  0xc(%ebp)
  8014a7:	50                   	push   %eax
  8014a8:	6a 15                	push   $0x15
  8014aa:	e8 e4 fd ff ff       	call   801293 <syscall>
  8014af:	83 c4 18             	add    $0x18,%esp
}
  8014b2:	c9                   	leave  
  8014b3:	c3                   	ret    

008014b4 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8014b4:	55                   	push   %ebp
  8014b5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8014b7:	8b 55 10             	mov    0x10(%ebp),%edx
  8014ba:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014bd:	6a 00                	push   $0x0
  8014bf:	6a 00                	push   $0x0
  8014c1:	52                   	push   %edx
  8014c2:	50                   	push   %eax
  8014c3:	ff 75 08             	pushl  0x8(%ebp)
  8014c6:	6a 16                	push   $0x16
  8014c8:	e8 c6 fd ff ff       	call   801293 <syscall>
  8014cd:	83 c4 18             	add    $0x18,%esp
}
  8014d0:	c9                   	leave  
  8014d1:	c3                   	ret    

008014d2 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8014d2:	55                   	push   %ebp
  8014d3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8014d5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8014d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8014db:	6a 00                	push   $0x0
  8014dd:	6a 00                	push   $0x0
  8014df:	6a 00                	push   $0x0
  8014e1:	52                   	push   %edx
  8014e2:	50                   	push   %eax
  8014e3:	6a 17                	push   $0x17
  8014e5:	e8 a9 fd ff ff       	call   801293 <syscall>
  8014ea:	83 c4 18             	add    $0x18,%esp
}
  8014ed:	c9                   	leave  
  8014ee:	c3                   	ret    

008014ef <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  8014ef:	55                   	push   %ebp
  8014f0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8014f2:	8b 55 0c             	mov    0xc(%ebp),%edx
  8014f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8014f8:	6a 00                	push   $0x0
  8014fa:	6a 00                	push   $0x0
  8014fc:	6a 00                	push   $0x0
  8014fe:	52                   	push   %edx
  8014ff:	50                   	push   %eax
  801500:	6a 18                	push   $0x18
  801502:	e8 8c fd ff ff       	call   801293 <syscall>
  801507:	83 c4 18             	add    $0x18,%esp
}
  80150a:	c9                   	leave  
  80150b:	c3                   	ret    

0080150c <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  80150c:	55                   	push   %ebp
  80150d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  80150f:	8b 45 08             	mov    0x8(%ebp),%eax
  801512:	6a 00                	push   $0x0
  801514:	ff 75 14             	pushl  0x14(%ebp)
  801517:	ff 75 10             	pushl  0x10(%ebp)
  80151a:	ff 75 0c             	pushl  0xc(%ebp)
  80151d:	50                   	push   %eax
  80151e:	6a 19                	push   $0x19
  801520:	e8 6e fd ff ff       	call   801293 <syscall>
  801525:	83 c4 18             	add    $0x18,%esp
}
  801528:	c9                   	leave  
  801529:	c3                   	ret    

0080152a <sys_run_env>:

void sys_run_env(int32 envId)
{
  80152a:	55                   	push   %ebp
  80152b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  80152d:	8b 45 08             	mov    0x8(%ebp),%eax
  801530:	6a 00                	push   $0x0
  801532:	6a 00                	push   $0x0
  801534:	6a 00                	push   $0x0
  801536:	6a 00                	push   $0x0
  801538:	50                   	push   %eax
  801539:	6a 1a                	push   $0x1a
  80153b:	e8 53 fd ff ff       	call   801293 <syscall>
  801540:	83 c4 18             	add    $0x18,%esp
}
  801543:	90                   	nop
  801544:	c9                   	leave  
  801545:	c3                   	ret    

00801546 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801546:	55                   	push   %ebp
  801547:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801549:	8b 45 08             	mov    0x8(%ebp),%eax
  80154c:	6a 00                	push   $0x0
  80154e:	6a 00                	push   $0x0
  801550:	6a 00                	push   $0x0
  801552:	6a 00                	push   $0x0
  801554:	50                   	push   %eax
  801555:	6a 1b                	push   $0x1b
  801557:	e8 37 fd ff ff       	call   801293 <syscall>
  80155c:	83 c4 18             	add    $0x18,%esp
}
  80155f:	c9                   	leave  
  801560:	c3                   	ret    

00801561 <sys_getenvid>:

int32 sys_getenvid(void)
{
  801561:	55                   	push   %ebp
  801562:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  801564:	6a 00                	push   $0x0
  801566:	6a 00                	push   $0x0
  801568:	6a 00                	push   $0x0
  80156a:	6a 00                	push   $0x0
  80156c:	6a 00                	push   $0x0
  80156e:	6a 05                	push   $0x5
  801570:	e8 1e fd ff ff       	call   801293 <syscall>
  801575:	83 c4 18             	add    $0x18,%esp
}
  801578:	c9                   	leave  
  801579:	c3                   	ret    

0080157a <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  80157a:	55                   	push   %ebp
  80157b:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  80157d:	6a 00                	push   $0x0
  80157f:	6a 00                	push   $0x0
  801581:	6a 00                	push   $0x0
  801583:	6a 00                	push   $0x0
  801585:	6a 00                	push   $0x0
  801587:	6a 06                	push   $0x6
  801589:	e8 05 fd ff ff       	call   801293 <syscall>
  80158e:	83 c4 18             	add    $0x18,%esp
}
  801591:	c9                   	leave  
  801592:	c3                   	ret    

00801593 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801593:	55                   	push   %ebp
  801594:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801596:	6a 00                	push   $0x0
  801598:	6a 00                	push   $0x0
  80159a:	6a 00                	push   $0x0
  80159c:	6a 00                	push   $0x0
  80159e:	6a 00                	push   $0x0
  8015a0:	6a 07                	push   $0x7
  8015a2:	e8 ec fc ff ff       	call   801293 <syscall>
  8015a7:	83 c4 18             	add    $0x18,%esp
}
  8015aa:	c9                   	leave  
  8015ab:	c3                   	ret    

008015ac <sys_exit_env>:


void sys_exit_env(void)
{
  8015ac:	55                   	push   %ebp
  8015ad:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8015af:	6a 00                	push   $0x0
  8015b1:	6a 00                	push   $0x0
  8015b3:	6a 00                	push   $0x0
  8015b5:	6a 00                	push   $0x0
  8015b7:	6a 00                	push   $0x0
  8015b9:	6a 1c                	push   $0x1c
  8015bb:	e8 d3 fc ff ff       	call   801293 <syscall>
  8015c0:	83 c4 18             	add    $0x18,%esp
}
  8015c3:	90                   	nop
  8015c4:	c9                   	leave  
  8015c5:	c3                   	ret    

008015c6 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8015c6:	55                   	push   %ebp
  8015c7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8015c9:	6a 00                	push   $0x0
  8015cb:	6a 00                	push   $0x0
  8015cd:	ff 75 10             	pushl  0x10(%ebp)
  8015d0:	ff 75 0c             	pushl  0xc(%ebp)
  8015d3:	ff 75 08             	pushl  0x8(%ebp)
  8015d6:	6a 13                	push   $0x13
  8015d8:	e8 b6 fc ff ff       	call   801293 <syscall>
  8015dd:	83 c4 18             	add    $0x18,%esp
	return ;
  8015e0:	90                   	nop
}
  8015e1:	c9                   	leave  
  8015e2:	c3                   	ret    

008015e3 <sys_rcr2>:
uint32 sys_rcr2()
{
  8015e3:	55                   	push   %ebp
  8015e4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8015e6:	6a 00                	push   $0x0
  8015e8:	6a 00                	push   $0x0
  8015ea:	6a 00                	push   $0x0
  8015ec:	6a 00                	push   $0x0
  8015ee:	6a 00                	push   $0x0
  8015f0:	6a 1e                	push   $0x1e
  8015f2:	e8 9c fc ff ff       	call   801293 <syscall>
  8015f7:	83 c4 18             	add    $0x18,%esp
}
  8015fa:	c9                   	leave  
  8015fb:	c3                   	ret    

008015fc <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8015fc:	55                   	push   %ebp
  8015fd:	89 e5                	mov    %esp,%ebp
  8015ff:	83 ec 04             	sub    $0x4,%esp
  801602:	8b 45 08             	mov    0x8(%ebp),%eax
  801605:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801608:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  80160c:	6a 00                	push   $0x0
  80160e:	6a 00                	push   $0x0
  801610:	6a 00                	push   $0x0
  801612:	6a 00                	push   $0x0
  801614:	50                   	push   %eax
  801615:	6a 1f                	push   $0x1f
  801617:	e8 77 fc ff ff       	call   801293 <syscall>
  80161c:	83 c4 18             	add    $0x18,%esp
	return ;
  80161f:	90                   	nop
}
  801620:	c9                   	leave  
  801621:	c3                   	ret    

00801622 <rsttst>:
void rsttst()
{
  801622:	55                   	push   %ebp
  801623:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801625:	6a 00                	push   $0x0
  801627:	6a 00                	push   $0x0
  801629:	6a 00                	push   $0x0
  80162b:	6a 00                	push   $0x0
  80162d:	6a 00                	push   $0x0
  80162f:	6a 21                	push   $0x21
  801631:	e8 5d fc ff ff       	call   801293 <syscall>
  801636:	83 c4 18             	add    $0x18,%esp
	return ;
  801639:	90                   	nop
}
  80163a:	c9                   	leave  
  80163b:	c3                   	ret    

0080163c <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  80163c:	55                   	push   %ebp
  80163d:	89 e5                	mov    %esp,%ebp
  80163f:	83 ec 04             	sub    $0x4,%esp
  801642:	8b 45 14             	mov    0x14(%ebp),%eax
  801645:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801648:	8b 55 18             	mov    0x18(%ebp),%edx
  80164b:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80164f:	52                   	push   %edx
  801650:	50                   	push   %eax
  801651:	ff 75 10             	pushl  0x10(%ebp)
  801654:	ff 75 0c             	pushl  0xc(%ebp)
  801657:	ff 75 08             	pushl  0x8(%ebp)
  80165a:	6a 20                	push   $0x20
  80165c:	e8 32 fc ff ff       	call   801293 <syscall>
  801661:	83 c4 18             	add    $0x18,%esp
	return ;
  801664:	90                   	nop
}
  801665:	c9                   	leave  
  801666:	c3                   	ret    

00801667 <chktst>:
void chktst(uint32 n)
{
  801667:	55                   	push   %ebp
  801668:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  80166a:	6a 00                	push   $0x0
  80166c:	6a 00                	push   $0x0
  80166e:	6a 00                	push   $0x0
  801670:	6a 00                	push   $0x0
  801672:	ff 75 08             	pushl  0x8(%ebp)
  801675:	6a 22                	push   $0x22
  801677:	e8 17 fc ff ff       	call   801293 <syscall>
  80167c:	83 c4 18             	add    $0x18,%esp
	return ;
  80167f:	90                   	nop
}
  801680:	c9                   	leave  
  801681:	c3                   	ret    

00801682 <inctst>:

void inctst()
{
  801682:	55                   	push   %ebp
  801683:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801685:	6a 00                	push   $0x0
  801687:	6a 00                	push   $0x0
  801689:	6a 00                	push   $0x0
  80168b:	6a 00                	push   $0x0
  80168d:	6a 00                	push   $0x0
  80168f:	6a 23                	push   $0x23
  801691:	e8 fd fb ff ff       	call   801293 <syscall>
  801696:	83 c4 18             	add    $0x18,%esp
	return ;
  801699:	90                   	nop
}
  80169a:	c9                   	leave  
  80169b:	c3                   	ret    

0080169c <gettst>:
uint32 gettst()
{
  80169c:	55                   	push   %ebp
  80169d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  80169f:	6a 00                	push   $0x0
  8016a1:	6a 00                	push   $0x0
  8016a3:	6a 00                	push   $0x0
  8016a5:	6a 00                	push   $0x0
  8016a7:	6a 00                	push   $0x0
  8016a9:	6a 24                	push   $0x24
  8016ab:	e8 e3 fb ff ff       	call   801293 <syscall>
  8016b0:	83 c4 18             	add    $0x18,%esp
}
  8016b3:	c9                   	leave  
  8016b4:	c3                   	ret    

008016b5 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  8016b5:	55                   	push   %ebp
  8016b6:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  8016b8:	6a 00                	push   $0x0
  8016ba:	6a 00                	push   $0x0
  8016bc:	6a 00                	push   $0x0
  8016be:	6a 00                	push   $0x0
  8016c0:	6a 00                	push   $0x0
  8016c2:	6a 25                	push   $0x25
  8016c4:	e8 ca fb ff ff       	call   801293 <syscall>
  8016c9:	83 c4 18             	add    $0x18,%esp
  8016cc:	a3 c8 68 81 00       	mov    %eax,0x8168c8
	return uheapPlaceStrategy ;
  8016d1:	a1 c8 68 81 00       	mov    0x8168c8,%eax
}
  8016d6:	c9                   	leave  
  8016d7:	c3                   	ret    

008016d8 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  8016d8:	55                   	push   %ebp
  8016d9:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8016db:	8b 45 08             	mov    0x8(%ebp),%eax
  8016de:	a3 c8 68 81 00       	mov    %eax,0x8168c8
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8016e3:	6a 00                	push   $0x0
  8016e5:	6a 00                	push   $0x0
  8016e7:	6a 00                	push   $0x0
  8016e9:	6a 00                	push   $0x0
  8016eb:	ff 75 08             	pushl  0x8(%ebp)
  8016ee:	6a 26                	push   $0x26
  8016f0:	e8 9e fb ff ff       	call   801293 <syscall>
  8016f5:	83 c4 18             	add    $0x18,%esp
	return ;
  8016f8:	90                   	nop
}
  8016f9:	c9                   	leave  
  8016fa:	c3                   	ret    

008016fb <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8016fb:	55                   	push   %ebp
  8016fc:	89 e5                	mov    %esp,%ebp
  8016fe:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8016ff:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801702:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801705:	8b 55 0c             	mov    0xc(%ebp),%edx
  801708:	8b 45 08             	mov    0x8(%ebp),%eax
  80170b:	6a 00                	push   $0x0
  80170d:	53                   	push   %ebx
  80170e:	51                   	push   %ecx
  80170f:	52                   	push   %edx
  801710:	50                   	push   %eax
  801711:	6a 27                	push   $0x27
  801713:	e8 7b fb ff ff       	call   801293 <syscall>
  801718:	83 c4 18             	add    $0x18,%esp
}
  80171b:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80171e:	c9                   	leave  
  80171f:	c3                   	ret    

00801720 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801720:	55                   	push   %ebp
  801721:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801723:	8b 55 0c             	mov    0xc(%ebp),%edx
  801726:	8b 45 08             	mov    0x8(%ebp),%eax
  801729:	6a 00                	push   $0x0
  80172b:	6a 00                	push   $0x0
  80172d:	6a 00                	push   $0x0
  80172f:	52                   	push   %edx
  801730:	50                   	push   %eax
  801731:	6a 28                	push   $0x28
  801733:	e8 5b fb ff ff       	call   801293 <syscall>
  801738:	83 c4 18             	add    $0x18,%esp
}
  80173b:	c9                   	leave  
  80173c:	c3                   	ret    

0080173d <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  80173d:	55                   	push   %ebp
  80173e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801740:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801743:	8b 55 0c             	mov    0xc(%ebp),%edx
  801746:	8b 45 08             	mov    0x8(%ebp),%eax
  801749:	6a 00                	push   $0x0
  80174b:	51                   	push   %ecx
  80174c:	ff 75 10             	pushl  0x10(%ebp)
  80174f:	52                   	push   %edx
  801750:	50                   	push   %eax
  801751:	6a 29                	push   $0x29
  801753:	e8 3b fb ff ff       	call   801293 <syscall>
  801758:	83 c4 18             	add    $0x18,%esp
}
  80175b:	c9                   	leave  
  80175c:	c3                   	ret    

0080175d <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  80175d:	55                   	push   %ebp
  80175e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801760:	6a 00                	push   $0x0
  801762:	6a 00                	push   $0x0
  801764:	ff 75 10             	pushl  0x10(%ebp)
  801767:	ff 75 0c             	pushl  0xc(%ebp)
  80176a:	ff 75 08             	pushl  0x8(%ebp)
  80176d:	6a 12                	push   $0x12
  80176f:	e8 1f fb ff ff       	call   801293 <syscall>
  801774:	83 c4 18             	add    $0x18,%esp
	return ;
  801777:	90                   	nop
}
  801778:	c9                   	leave  
  801779:	c3                   	ret    

0080177a <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  80177a:	55                   	push   %ebp
  80177b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  80177d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801780:	8b 45 08             	mov    0x8(%ebp),%eax
  801783:	6a 00                	push   $0x0
  801785:	6a 00                	push   $0x0
  801787:	6a 00                	push   $0x0
  801789:	52                   	push   %edx
  80178a:	50                   	push   %eax
  80178b:	6a 2a                	push   $0x2a
  80178d:	e8 01 fb ff ff       	call   801293 <syscall>
  801792:	83 c4 18             	add    $0x18,%esp
	return;
  801795:	90                   	nop
}
  801796:	c9                   	leave  
  801797:	c3                   	ret    

00801798 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801798:	55                   	push   %ebp
  801799:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  80179b:	6a 00                	push   $0x0
  80179d:	6a 00                	push   $0x0
  80179f:	6a 00                	push   $0x0
  8017a1:	6a 00                	push   $0x0
  8017a3:	6a 00                	push   $0x0
  8017a5:	6a 2b                	push   $0x2b
  8017a7:	e8 e7 fa ff ff       	call   801293 <syscall>
  8017ac:	83 c4 18             	add    $0x18,%esp
}
  8017af:	c9                   	leave  
  8017b0:	c3                   	ret    

008017b1 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  8017b1:	55                   	push   %ebp
  8017b2:	89 e5                	mov    %esp,%ebp
  8017b4:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  8017b7:	83 ec 04             	sub    $0x4,%esp
  8017ba:	68 88 22 80 00       	push   $0x802288
  8017bf:	68 0a 01 00 00       	push   $0x10a
  8017c4:	68 98 22 80 00       	push   $0x802298
  8017c9:	e8 38 00 00 00       	call   801806 <_panic>

008017ce <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  8017ce:	55                   	push   %ebp
  8017cf:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  8017d1:	6a 00                	push   $0x0
  8017d3:	6a 00                	push   $0x0
  8017d5:	6a 00                	push   $0x0
  8017d7:	ff 75 0c             	pushl  0xc(%ebp)
  8017da:	ff 75 08             	pushl  0x8(%ebp)
  8017dd:	6a 33                	push   $0x33
  8017df:	e8 af fa ff ff       	call   801293 <syscall>
  8017e4:	83 c4 18             	add    $0x18,%esp
	return;
  8017e7:	90                   	nop
}
  8017e8:	c9                   	leave  
  8017e9:	c3                   	ret    

008017ea <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  8017ea:	55                   	push   %ebp
  8017eb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  8017ed:	6a 00                	push   $0x0
  8017ef:	6a 00                	push   $0x0
  8017f1:	6a 00                	push   $0x0
  8017f3:	ff 75 0c             	pushl  0xc(%ebp)
  8017f6:	ff 75 08             	pushl  0x8(%ebp)
  8017f9:	6a 34                	push   $0x34
  8017fb:	e8 93 fa ff ff       	call   801293 <syscall>
  801800:	83 c4 18             	add    $0x18,%esp
	return ;
  801803:	90                   	nop
}
  801804:	c9                   	leave  
  801805:	c3                   	ret    

00801806 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  801806:	55                   	push   %ebp
  801807:	89 e5                	mov    %esp,%ebp
  801809:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  80180c:	8d 45 10             	lea    0x10(%ebp),%eax
  80180f:	83 c0 04             	add    $0x4,%eax
  801812:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  801815:	a1 ac 69 81 00       	mov    0x8169ac,%eax
  80181a:	85 c0                	test   %eax,%eax
  80181c:	74 16                	je     801834 <_panic+0x2e>
		cprintf("%s: ", argv0);
  80181e:	a1 ac 69 81 00       	mov    0x8169ac,%eax
  801823:	83 ec 08             	sub    $0x8,%esp
  801826:	50                   	push   %eax
  801827:	68 a8 22 80 00       	push   $0x8022a8
  80182c:	e8 7d eb ff ff       	call   8003ae <cprintf>
  801831:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  801834:	a1 04 30 80 00       	mov    0x803004,%eax
  801839:	83 ec 0c             	sub    $0xc,%esp
  80183c:	ff 75 0c             	pushl  0xc(%ebp)
  80183f:	ff 75 08             	pushl  0x8(%ebp)
  801842:	50                   	push   %eax
  801843:	68 b0 22 80 00       	push   $0x8022b0
  801848:	6a 74                	push   $0x74
  80184a:	e8 8c eb ff ff       	call   8003db <cprintf_colored>
  80184f:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  801852:	8b 45 10             	mov    0x10(%ebp),%eax
  801855:	83 ec 08             	sub    $0x8,%esp
  801858:	ff 75 f4             	pushl  -0xc(%ebp)
  80185b:	50                   	push   %eax
  80185c:	e8 de ea ff ff       	call   80033f <vcprintf>
  801861:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  801864:	83 ec 08             	sub    $0x8,%esp
  801867:	6a 00                	push   $0x0
  801869:	68 d8 22 80 00       	push   $0x8022d8
  80186e:	e8 cc ea ff ff       	call   80033f <vcprintf>
  801873:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  801876:	e8 45 ea ff ff       	call   8002c0 <exit>

	// should not return here
	while (1) ;
  80187b:	eb fe                	jmp    80187b <_panic+0x75>

0080187d <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  80187d:	55                   	push   %ebp
  80187e:	89 e5                	mov    %esp,%ebp
  801880:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  801883:	a1 20 30 80 00       	mov    0x803020,%eax
  801888:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  80188e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801891:	39 c2                	cmp    %eax,%edx
  801893:	74 14                	je     8018a9 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  801895:	83 ec 04             	sub    $0x4,%esp
  801898:	68 dc 22 80 00       	push   $0x8022dc
  80189d:	6a 26                	push   $0x26
  80189f:	68 28 23 80 00       	push   $0x802328
  8018a4:	e8 5d ff ff ff       	call   801806 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  8018a9:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  8018b0:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8018b7:	e9 c5 00 00 00       	jmp    801981 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  8018bc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018bf:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8018c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8018c9:	01 d0                	add    %edx,%eax
  8018cb:	8b 00                	mov    (%eax),%eax
  8018cd:	85 c0                	test   %eax,%eax
  8018cf:	75 08                	jne    8018d9 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  8018d1:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  8018d4:	e9 a5 00 00 00       	jmp    80197e <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  8018d9:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8018e0:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8018e7:	eb 69                	jmp    801952 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  8018e9:	a1 20 30 80 00       	mov    0x803020,%eax
  8018ee:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8018f4:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8018f7:	89 d0                	mov    %edx,%eax
  8018f9:	01 c0                	add    %eax,%eax
  8018fb:	01 d0                	add    %edx,%eax
  8018fd:	c1 e0 03             	shl    $0x3,%eax
  801900:	01 c8                	add    %ecx,%eax
  801902:	8a 40 04             	mov    0x4(%eax),%al
  801905:	84 c0                	test   %al,%al
  801907:	75 46                	jne    80194f <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801909:	a1 20 30 80 00       	mov    0x803020,%eax
  80190e:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801914:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801917:	89 d0                	mov    %edx,%eax
  801919:	01 c0                	add    %eax,%eax
  80191b:	01 d0                	add    %edx,%eax
  80191d:	c1 e0 03             	shl    $0x3,%eax
  801920:	01 c8                	add    %ecx,%eax
  801922:	8b 00                	mov    (%eax),%eax
  801924:	89 45 dc             	mov    %eax,-0x24(%ebp)
  801927:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80192a:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  80192f:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  801931:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801934:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80193b:	8b 45 08             	mov    0x8(%ebp),%eax
  80193e:	01 c8                	add    %ecx,%eax
  801940:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801942:	39 c2                	cmp    %eax,%edx
  801944:	75 09                	jne    80194f <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  801946:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  80194d:	eb 15                	jmp    801964 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80194f:	ff 45 e8             	incl   -0x18(%ebp)
  801952:	a1 20 30 80 00       	mov    0x803020,%eax
  801957:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  80195d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801960:	39 c2                	cmp    %eax,%edx
  801962:	77 85                	ja     8018e9 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  801964:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801968:	75 14                	jne    80197e <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  80196a:	83 ec 04             	sub    $0x4,%esp
  80196d:	68 34 23 80 00       	push   $0x802334
  801972:	6a 3a                	push   $0x3a
  801974:	68 28 23 80 00       	push   $0x802328
  801979:	e8 88 fe ff ff       	call   801806 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  80197e:	ff 45 f0             	incl   -0x10(%ebp)
  801981:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801984:	3b 45 0c             	cmp    0xc(%ebp),%eax
  801987:	0f 8c 2f ff ff ff    	jl     8018bc <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  80198d:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801994:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  80199b:	eb 26                	jmp    8019c3 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  80199d:	a1 20 30 80 00       	mov    0x803020,%eax
  8019a2:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8019a8:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8019ab:	89 d0                	mov    %edx,%eax
  8019ad:	01 c0                	add    %eax,%eax
  8019af:	01 d0                	add    %edx,%eax
  8019b1:	c1 e0 03             	shl    $0x3,%eax
  8019b4:	01 c8                	add    %ecx,%eax
  8019b6:	8a 40 04             	mov    0x4(%eax),%al
  8019b9:	3c 01                	cmp    $0x1,%al
  8019bb:	75 03                	jne    8019c0 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  8019bd:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8019c0:	ff 45 e0             	incl   -0x20(%ebp)
  8019c3:	a1 20 30 80 00       	mov    0x803020,%eax
  8019c8:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8019ce:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8019d1:	39 c2                	cmp    %eax,%edx
  8019d3:	77 c8                	ja     80199d <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  8019d5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8019d8:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8019db:	74 14                	je     8019f1 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  8019dd:	83 ec 04             	sub    $0x4,%esp
  8019e0:	68 88 23 80 00       	push   $0x802388
  8019e5:	6a 44                	push   $0x44
  8019e7:	68 28 23 80 00       	push   $0x802328
  8019ec:	e8 15 fe ff ff       	call   801806 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  8019f1:	90                   	nop
  8019f2:	c9                   	leave  
  8019f3:	c3                   	ret    

008019f4 <__udivdi3>:
  8019f4:	55                   	push   %ebp
  8019f5:	57                   	push   %edi
  8019f6:	56                   	push   %esi
  8019f7:	53                   	push   %ebx
  8019f8:	83 ec 1c             	sub    $0x1c,%esp
  8019fb:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  8019ff:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801a03:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801a07:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801a0b:	89 ca                	mov    %ecx,%edx
  801a0d:	89 f8                	mov    %edi,%eax
  801a0f:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801a13:	85 f6                	test   %esi,%esi
  801a15:	75 2d                	jne    801a44 <__udivdi3+0x50>
  801a17:	39 cf                	cmp    %ecx,%edi
  801a19:	77 65                	ja     801a80 <__udivdi3+0x8c>
  801a1b:	89 fd                	mov    %edi,%ebp
  801a1d:	85 ff                	test   %edi,%edi
  801a1f:	75 0b                	jne    801a2c <__udivdi3+0x38>
  801a21:	b8 01 00 00 00       	mov    $0x1,%eax
  801a26:	31 d2                	xor    %edx,%edx
  801a28:	f7 f7                	div    %edi
  801a2a:	89 c5                	mov    %eax,%ebp
  801a2c:	31 d2                	xor    %edx,%edx
  801a2e:	89 c8                	mov    %ecx,%eax
  801a30:	f7 f5                	div    %ebp
  801a32:	89 c1                	mov    %eax,%ecx
  801a34:	89 d8                	mov    %ebx,%eax
  801a36:	f7 f5                	div    %ebp
  801a38:	89 cf                	mov    %ecx,%edi
  801a3a:	89 fa                	mov    %edi,%edx
  801a3c:	83 c4 1c             	add    $0x1c,%esp
  801a3f:	5b                   	pop    %ebx
  801a40:	5e                   	pop    %esi
  801a41:	5f                   	pop    %edi
  801a42:	5d                   	pop    %ebp
  801a43:	c3                   	ret    
  801a44:	39 ce                	cmp    %ecx,%esi
  801a46:	77 28                	ja     801a70 <__udivdi3+0x7c>
  801a48:	0f bd fe             	bsr    %esi,%edi
  801a4b:	83 f7 1f             	xor    $0x1f,%edi
  801a4e:	75 40                	jne    801a90 <__udivdi3+0x9c>
  801a50:	39 ce                	cmp    %ecx,%esi
  801a52:	72 0a                	jb     801a5e <__udivdi3+0x6a>
  801a54:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801a58:	0f 87 9e 00 00 00    	ja     801afc <__udivdi3+0x108>
  801a5e:	b8 01 00 00 00       	mov    $0x1,%eax
  801a63:	89 fa                	mov    %edi,%edx
  801a65:	83 c4 1c             	add    $0x1c,%esp
  801a68:	5b                   	pop    %ebx
  801a69:	5e                   	pop    %esi
  801a6a:	5f                   	pop    %edi
  801a6b:	5d                   	pop    %ebp
  801a6c:	c3                   	ret    
  801a6d:	8d 76 00             	lea    0x0(%esi),%esi
  801a70:	31 ff                	xor    %edi,%edi
  801a72:	31 c0                	xor    %eax,%eax
  801a74:	89 fa                	mov    %edi,%edx
  801a76:	83 c4 1c             	add    $0x1c,%esp
  801a79:	5b                   	pop    %ebx
  801a7a:	5e                   	pop    %esi
  801a7b:	5f                   	pop    %edi
  801a7c:	5d                   	pop    %ebp
  801a7d:	c3                   	ret    
  801a7e:	66 90                	xchg   %ax,%ax
  801a80:	89 d8                	mov    %ebx,%eax
  801a82:	f7 f7                	div    %edi
  801a84:	31 ff                	xor    %edi,%edi
  801a86:	89 fa                	mov    %edi,%edx
  801a88:	83 c4 1c             	add    $0x1c,%esp
  801a8b:	5b                   	pop    %ebx
  801a8c:	5e                   	pop    %esi
  801a8d:	5f                   	pop    %edi
  801a8e:	5d                   	pop    %ebp
  801a8f:	c3                   	ret    
  801a90:	bd 20 00 00 00       	mov    $0x20,%ebp
  801a95:	89 eb                	mov    %ebp,%ebx
  801a97:	29 fb                	sub    %edi,%ebx
  801a99:	89 f9                	mov    %edi,%ecx
  801a9b:	d3 e6                	shl    %cl,%esi
  801a9d:	89 c5                	mov    %eax,%ebp
  801a9f:	88 d9                	mov    %bl,%cl
  801aa1:	d3 ed                	shr    %cl,%ebp
  801aa3:	89 e9                	mov    %ebp,%ecx
  801aa5:	09 f1                	or     %esi,%ecx
  801aa7:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801aab:	89 f9                	mov    %edi,%ecx
  801aad:	d3 e0                	shl    %cl,%eax
  801aaf:	89 c5                	mov    %eax,%ebp
  801ab1:	89 d6                	mov    %edx,%esi
  801ab3:	88 d9                	mov    %bl,%cl
  801ab5:	d3 ee                	shr    %cl,%esi
  801ab7:	89 f9                	mov    %edi,%ecx
  801ab9:	d3 e2                	shl    %cl,%edx
  801abb:	8b 44 24 08          	mov    0x8(%esp),%eax
  801abf:	88 d9                	mov    %bl,%cl
  801ac1:	d3 e8                	shr    %cl,%eax
  801ac3:	09 c2                	or     %eax,%edx
  801ac5:	89 d0                	mov    %edx,%eax
  801ac7:	89 f2                	mov    %esi,%edx
  801ac9:	f7 74 24 0c          	divl   0xc(%esp)
  801acd:	89 d6                	mov    %edx,%esi
  801acf:	89 c3                	mov    %eax,%ebx
  801ad1:	f7 e5                	mul    %ebp
  801ad3:	39 d6                	cmp    %edx,%esi
  801ad5:	72 19                	jb     801af0 <__udivdi3+0xfc>
  801ad7:	74 0b                	je     801ae4 <__udivdi3+0xf0>
  801ad9:	89 d8                	mov    %ebx,%eax
  801adb:	31 ff                	xor    %edi,%edi
  801add:	e9 58 ff ff ff       	jmp    801a3a <__udivdi3+0x46>
  801ae2:	66 90                	xchg   %ax,%ax
  801ae4:	8b 54 24 08          	mov    0x8(%esp),%edx
  801ae8:	89 f9                	mov    %edi,%ecx
  801aea:	d3 e2                	shl    %cl,%edx
  801aec:	39 c2                	cmp    %eax,%edx
  801aee:	73 e9                	jae    801ad9 <__udivdi3+0xe5>
  801af0:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801af3:	31 ff                	xor    %edi,%edi
  801af5:	e9 40 ff ff ff       	jmp    801a3a <__udivdi3+0x46>
  801afa:	66 90                	xchg   %ax,%ax
  801afc:	31 c0                	xor    %eax,%eax
  801afe:	e9 37 ff ff ff       	jmp    801a3a <__udivdi3+0x46>
  801b03:	90                   	nop

00801b04 <__umoddi3>:
  801b04:	55                   	push   %ebp
  801b05:	57                   	push   %edi
  801b06:	56                   	push   %esi
  801b07:	53                   	push   %ebx
  801b08:	83 ec 1c             	sub    $0x1c,%esp
  801b0b:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801b0f:	8b 74 24 34          	mov    0x34(%esp),%esi
  801b13:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801b17:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801b1b:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801b1f:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801b23:	89 f3                	mov    %esi,%ebx
  801b25:	89 fa                	mov    %edi,%edx
  801b27:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801b2b:	89 34 24             	mov    %esi,(%esp)
  801b2e:	85 c0                	test   %eax,%eax
  801b30:	75 1a                	jne    801b4c <__umoddi3+0x48>
  801b32:	39 f7                	cmp    %esi,%edi
  801b34:	0f 86 a2 00 00 00    	jbe    801bdc <__umoddi3+0xd8>
  801b3a:	89 c8                	mov    %ecx,%eax
  801b3c:	89 f2                	mov    %esi,%edx
  801b3e:	f7 f7                	div    %edi
  801b40:	89 d0                	mov    %edx,%eax
  801b42:	31 d2                	xor    %edx,%edx
  801b44:	83 c4 1c             	add    $0x1c,%esp
  801b47:	5b                   	pop    %ebx
  801b48:	5e                   	pop    %esi
  801b49:	5f                   	pop    %edi
  801b4a:	5d                   	pop    %ebp
  801b4b:	c3                   	ret    
  801b4c:	39 f0                	cmp    %esi,%eax
  801b4e:	0f 87 ac 00 00 00    	ja     801c00 <__umoddi3+0xfc>
  801b54:	0f bd e8             	bsr    %eax,%ebp
  801b57:	83 f5 1f             	xor    $0x1f,%ebp
  801b5a:	0f 84 ac 00 00 00    	je     801c0c <__umoddi3+0x108>
  801b60:	bf 20 00 00 00       	mov    $0x20,%edi
  801b65:	29 ef                	sub    %ebp,%edi
  801b67:	89 fe                	mov    %edi,%esi
  801b69:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801b6d:	89 e9                	mov    %ebp,%ecx
  801b6f:	d3 e0                	shl    %cl,%eax
  801b71:	89 d7                	mov    %edx,%edi
  801b73:	89 f1                	mov    %esi,%ecx
  801b75:	d3 ef                	shr    %cl,%edi
  801b77:	09 c7                	or     %eax,%edi
  801b79:	89 e9                	mov    %ebp,%ecx
  801b7b:	d3 e2                	shl    %cl,%edx
  801b7d:	89 14 24             	mov    %edx,(%esp)
  801b80:	89 d8                	mov    %ebx,%eax
  801b82:	d3 e0                	shl    %cl,%eax
  801b84:	89 c2                	mov    %eax,%edx
  801b86:	8b 44 24 08          	mov    0x8(%esp),%eax
  801b8a:	d3 e0                	shl    %cl,%eax
  801b8c:	89 44 24 04          	mov    %eax,0x4(%esp)
  801b90:	8b 44 24 08          	mov    0x8(%esp),%eax
  801b94:	89 f1                	mov    %esi,%ecx
  801b96:	d3 e8                	shr    %cl,%eax
  801b98:	09 d0                	or     %edx,%eax
  801b9a:	d3 eb                	shr    %cl,%ebx
  801b9c:	89 da                	mov    %ebx,%edx
  801b9e:	f7 f7                	div    %edi
  801ba0:	89 d3                	mov    %edx,%ebx
  801ba2:	f7 24 24             	mull   (%esp)
  801ba5:	89 c6                	mov    %eax,%esi
  801ba7:	89 d1                	mov    %edx,%ecx
  801ba9:	39 d3                	cmp    %edx,%ebx
  801bab:	0f 82 87 00 00 00    	jb     801c38 <__umoddi3+0x134>
  801bb1:	0f 84 91 00 00 00    	je     801c48 <__umoddi3+0x144>
  801bb7:	8b 54 24 04          	mov    0x4(%esp),%edx
  801bbb:	29 f2                	sub    %esi,%edx
  801bbd:	19 cb                	sbb    %ecx,%ebx
  801bbf:	89 d8                	mov    %ebx,%eax
  801bc1:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801bc5:	d3 e0                	shl    %cl,%eax
  801bc7:	89 e9                	mov    %ebp,%ecx
  801bc9:	d3 ea                	shr    %cl,%edx
  801bcb:	09 d0                	or     %edx,%eax
  801bcd:	89 e9                	mov    %ebp,%ecx
  801bcf:	d3 eb                	shr    %cl,%ebx
  801bd1:	89 da                	mov    %ebx,%edx
  801bd3:	83 c4 1c             	add    $0x1c,%esp
  801bd6:	5b                   	pop    %ebx
  801bd7:	5e                   	pop    %esi
  801bd8:	5f                   	pop    %edi
  801bd9:	5d                   	pop    %ebp
  801bda:	c3                   	ret    
  801bdb:	90                   	nop
  801bdc:	89 fd                	mov    %edi,%ebp
  801bde:	85 ff                	test   %edi,%edi
  801be0:	75 0b                	jne    801bed <__umoddi3+0xe9>
  801be2:	b8 01 00 00 00       	mov    $0x1,%eax
  801be7:	31 d2                	xor    %edx,%edx
  801be9:	f7 f7                	div    %edi
  801beb:	89 c5                	mov    %eax,%ebp
  801bed:	89 f0                	mov    %esi,%eax
  801bef:	31 d2                	xor    %edx,%edx
  801bf1:	f7 f5                	div    %ebp
  801bf3:	89 c8                	mov    %ecx,%eax
  801bf5:	f7 f5                	div    %ebp
  801bf7:	89 d0                	mov    %edx,%eax
  801bf9:	e9 44 ff ff ff       	jmp    801b42 <__umoddi3+0x3e>
  801bfe:	66 90                	xchg   %ax,%ax
  801c00:	89 c8                	mov    %ecx,%eax
  801c02:	89 f2                	mov    %esi,%edx
  801c04:	83 c4 1c             	add    $0x1c,%esp
  801c07:	5b                   	pop    %ebx
  801c08:	5e                   	pop    %esi
  801c09:	5f                   	pop    %edi
  801c0a:	5d                   	pop    %ebp
  801c0b:	c3                   	ret    
  801c0c:	3b 04 24             	cmp    (%esp),%eax
  801c0f:	72 06                	jb     801c17 <__umoddi3+0x113>
  801c11:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801c15:	77 0f                	ja     801c26 <__umoddi3+0x122>
  801c17:	89 f2                	mov    %esi,%edx
  801c19:	29 f9                	sub    %edi,%ecx
  801c1b:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801c1f:	89 14 24             	mov    %edx,(%esp)
  801c22:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801c26:	8b 44 24 04          	mov    0x4(%esp),%eax
  801c2a:	8b 14 24             	mov    (%esp),%edx
  801c2d:	83 c4 1c             	add    $0x1c,%esp
  801c30:	5b                   	pop    %ebx
  801c31:	5e                   	pop    %esi
  801c32:	5f                   	pop    %edi
  801c33:	5d                   	pop    %ebp
  801c34:	c3                   	ret    
  801c35:	8d 76 00             	lea    0x0(%esi),%esi
  801c38:	2b 04 24             	sub    (%esp),%eax
  801c3b:	19 fa                	sbb    %edi,%edx
  801c3d:	89 d1                	mov    %edx,%ecx
  801c3f:	89 c6                	mov    %eax,%esi
  801c41:	e9 71 ff ff ff       	jmp    801bb7 <__umoddi3+0xb3>
  801c46:	66 90                	xchg   %ax,%ax
  801c48:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801c4c:	72 ea                	jb     801c38 <__umoddi3+0x134>
  801c4e:	89 d9                	mov    %ebx,%ecx
  801c50:	e9 62 ff ff ff       	jmp    801bb7 <__umoddi3+0xb3>
