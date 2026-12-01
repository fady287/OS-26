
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
  800041:	68 40 1c 80 00       	push   $0x801c40
  800046:	e8 b9 03 00 00       	call   800404 <atomic_cprintf>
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
  80005d:	e8 fc 14 00 00       	call   80155e <sys_getenvindex>
  800062:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800065:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800068:	89 d0                	mov    %edx,%eax
  80006a:	c1 e0 03             	shl    $0x3,%eax
  80006d:	01 d0                	add    %edx,%eax
  80006f:	c1 e0 07             	shl    $0x7,%eax
  800072:	01 d0                	add    %edx,%eax
  800074:	c1 e0 02             	shl    $0x2,%eax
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
  8000c2:	0f 84 b8 01 00 00    	je     800280 <libmain+0x22f>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8000c8:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8000ce:	bb a8 1d 80 00       	mov    $0x801da8,%ebx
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
  800106:	e8 53 16 00 00       	call   80175e <sys_utilities>
  80010b:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  80010e:	e8 d3 11 00 00       	call   8012e6 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800113:	83 ec 0c             	sub    $0xc,%esp
  800116:	68 84 1c 80 00       	push   $0x801c84
  80011b:	e8 72 02 00 00       	call   800392 <cprintf>
  800120:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800123:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800126:	85 c0                	test   %eax,%eax
  800128:	74 58                	je     800182 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  80012a:	e8 4d 16 00 00       	call   80177c <sys_get_optimal_num_faults>
  80012f:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800132:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800138:	bb 0c 1e 80 00       	mov    $0x801e0c,%ebx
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
  800165:	e8 f4 15 00 00       	call   80175e <sys_utilities>
  80016a:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  80016d:	83 ec 08             	sub    $0x8,%esp
  800170:	ff 75 dc             	pushl  -0x24(%ebp)
  800173:	68 ac 1c 80 00       	push   $0x801cac
  800178:	e8 15 02 00 00       	call   800392 <cprintf>
  80017d:	83 c4 10             	add    $0x10,%esp
  800180:	eb 59                	jmp    8001db <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800182:	a1 20 30 80 00       	mov    0x803020,%eax
  800187:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  80018d:	a1 20 30 80 00       	mov    0x803020,%eax
  800192:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800198:	83 ec 04             	sub    $0x4,%esp
  80019b:	52                   	push   %edx
  80019c:	50                   	push   %eax
  80019d:	68 d0 1c 80 00       	push   $0x801cd0
  8001a2:	e8 eb 01 00 00       	call   800392 <cprintf>
  8001a7:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8001aa:	a1 20 30 80 00       	mov    0x803020,%eax
  8001af:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  8001b5:	a1 20 30 80 00       	mov    0x803020,%eax
  8001ba:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  8001c0:	a1 20 30 80 00       	mov    0x803020,%eax
  8001c5:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  8001cb:	51                   	push   %ecx
  8001cc:	52                   	push   %edx
  8001cd:	50                   	push   %eax
  8001ce:	68 f8 1c 80 00       	push   $0x801cf8
  8001d3:	e8 ba 01 00 00       	call   800392 <cprintf>
  8001d8:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  8001db:	a1 20 30 80 00       	mov    0x803020,%eax
  8001e0:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  8001e6:	83 ec 08             	sub    $0x8,%esp
  8001e9:	50                   	push   %eax
  8001ea:	68 50 1d 80 00       	push   $0x801d50
  8001ef:	e8 9e 01 00 00       	call   800392 <cprintf>
  8001f4:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  8001f7:	83 ec 0c             	sub    $0xc,%esp
  8001fa:	68 64 1d 80 00       	push   $0x801d64
  8001ff:	e8 8e 01 00 00       	call   800392 <cprintf>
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
  800229:	68 7b 1d 80 00       	push   $0x801d7b
  80022e:	e8 5f 01 00 00       	call   800392 <cprintf>
  800233:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800236:	ff 45 e4             	incl   -0x1c(%ebp)
  800239:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80023d:	7e d1                	jle    800210 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  80023f:	83 ec 0c             	sub    $0xc,%esp
  800242:	68 8a 1d 80 00       	push   $0x801d8a
  800247:	e8 46 01 00 00       	call   800392 <cprintf>
  80024c:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  80024f:	a1 20 30 80 00       	mov    0x803020,%eax
  800254:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  80025a:	83 ec 08             	sub    $0x8,%esp
  80025d:	50                   	push   %eax
  80025e:	68 8e 1d 80 00       	push   $0x801d8e
  800263:	e8 2a 01 00 00       	call   800392 <cprintf>
  800268:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  80026b:	83 ec 0c             	sub    $0xc,%esp
  80026e:	68 84 1c 80 00       	push   $0x801c84
  800273:	e8 1a 01 00 00       	call   800392 <cprintf>
  800278:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  80027b:	e8 80 10 00 00       	call   801300 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800280:	e8 1f 00 00 00       	call   8002a4 <exit>
}
  800285:	90                   	nop
  800286:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800289:	5b                   	pop    %ebx
  80028a:	5e                   	pop    %esi
  80028b:	5f                   	pop    %edi
  80028c:	5d                   	pop    %ebp
  80028d:	c3                   	ret    

0080028e <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  80028e:	55                   	push   %ebp
  80028f:	89 e5                	mov    %esp,%ebp
  800291:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800294:	83 ec 0c             	sub    $0xc,%esp
  800297:	6a 00                	push   $0x0
  800299:	e8 8c 12 00 00       	call   80152a <sys_destroy_env>
  80029e:	83 c4 10             	add    $0x10,%esp
}
  8002a1:	90                   	nop
  8002a2:	c9                   	leave  
  8002a3:	c3                   	ret    

008002a4 <exit>:

void
exit(void)
{
  8002a4:	55                   	push   %ebp
  8002a5:	89 e5                	mov    %esp,%ebp
  8002a7:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8002aa:	e8 e1 12 00 00       	call   801590 <sys_exit_env>
}
  8002af:	90                   	nop
  8002b0:	c9                   	leave  
  8002b1:	c3                   	ret    

008002b2 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  8002b2:	55                   	push   %ebp
  8002b3:	89 e5                	mov    %esp,%ebp
  8002b5:	53                   	push   %ebx
  8002b6:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  8002b9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8002bc:	8b 00                	mov    (%eax),%eax
  8002be:	8d 48 01             	lea    0x1(%eax),%ecx
  8002c1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8002c4:	89 0a                	mov    %ecx,(%edx)
  8002c6:	8b 55 08             	mov    0x8(%ebp),%edx
  8002c9:	88 d1                	mov    %dl,%cl
  8002cb:	8b 55 0c             	mov    0xc(%ebp),%edx
  8002ce:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  8002d2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8002d5:	8b 00                	mov    (%eax),%eax
  8002d7:	3d ff 00 00 00       	cmp    $0xff,%eax
  8002dc:	75 30                	jne    80030e <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  8002de:	8b 15 28 6a a1 00    	mov    0xa16a28,%edx
  8002e4:	a0 c0 68 81 00       	mov    0x8168c0,%al
  8002e9:	0f b6 c0             	movzbl %al,%eax
  8002ec:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8002ef:	8b 09                	mov    (%ecx),%ecx
  8002f1:	89 cb                	mov    %ecx,%ebx
  8002f3:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8002f6:	83 c1 08             	add    $0x8,%ecx
  8002f9:	52                   	push   %edx
  8002fa:	50                   	push   %eax
  8002fb:	53                   	push   %ebx
  8002fc:	51                   	push   %ecx
  8002fd:	e8 a0 0f 00 00       	call   8012a2 <sys_cputs>
  800302:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800305:	8b 45 0c             	mov    0xc(%ebp),%eax
  800308:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  80030e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800311:	8b 40 04             	mov    0x4(%eax),%eax
  800314:	8d 50 01             	lea    0x1(%eax),%edx
  800317:	8b 45 0c             	mov    0xc(%ebp),%eax
  80031a:	89 50 04             	mov    %edx,0x4(%eax)
}
  80031d:	90                   	nop
  80031e:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800321:	c9                   	leave  
  800322:	c3                   	ret    

00800323 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800323:	55                   	push   %ebp
  800324:	89 e5                	mov    %esp,%ebp
  800326:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  80032c:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800333:	00 00 00 
	b.cnt = 0;
  800336:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  80033d:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800340:	ff 75 0c             	pushl  0xc(%ebp)
  800343:	ff 75 08             	pushl  0x8(%ebp)
  800346:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80034c:	50                   	push   %eax
  80034d:	68 b2 02 80 00       	push   $0x8002b2
  800352:	e8 5a 02 00 00       	call   8005b1 <vprintfmt>
  800357:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  80035a:	8b 15 28 6a a1 00    	mov    0xa16a28,%edx
  800360:	a0 c0 68 81 00       	mov    0x8168c0,%al
  800365:	0f b6 c0             	movzbl %al,%eax
  800368:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  80036e:	52                   	push   %edx
  80036f:	50                   	push   %eax
  800370:	51                   	push   %ecx
  800371:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800377:	83 c0 08             	add    $0x8,%eax
  80037a:	50                   	push   %eax
  80037b:	e8 22 0f 00 00       	call   8012a2 <sys_cputs>
  800380:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800383:	c6 05 c0 68 81 00 00 	movb   $0x0,0x8168c0
	return b.cnt;
  80038a:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800390:	c9                   	leave  
  800391:	c3                   	ret    

00800392 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800392:	55                   	push   %ebp
  800393:	89 e5                	mov    %esp,%ebp
  800395:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800398:	c6 05 c0 68 81 00 01 	movb   $0x1,0x8168c0
	va_start(ap, fmt);
  80039f:	8d 45 0c             	lea    0xc(%ebp),%eax
  8003a2:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8003a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8003a8:	83 ec 08             	sub    $0x8,%esp
  8003ab:	ff 75 f4             	pushl  -0xc(%ebp)
  8003ae:	50                   	push   %eax
  8003af:	e8 6f ff ff ff       	call   800323 <vcprintf>
  8003b4:	83 c4 10             	add    $0x10,%esp
  8003b7:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  8003ba:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8003bd:	c9                   	leave  
  8003be:	c3                   	ret    

008003bf <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  8003bf:	55                   	push   %ebp
  8003c0:	89 e5                	mov    %esp,%ebp
  8003c2:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8003c5:	c6 05 c0 68 81 00 01 	movb   $0x1,0x8168c0
	curTextClr = (textClr << 8) ; //set text color by the given value
  8003cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8003cf:	c1 e0 08             	shl    $0x8,%eax
  8003d2:	a3 28 6a a1 00       	mov    %eax,0xa16a28
	va_start(ap, fmt);
  8003d7:	8d 45 0c             	lea    0xc(%ebp),%eax
  8003da:	83 c0 04             	add    $0x4,%eax
  8003dd:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8003e0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003e3:	83 ec 08             	sub    $0x8,%esp
  8003e6:	ff 75 f4             	pushl  -0xc(%ebp)
  8003e9:	50                   	push   %eax
  8003ea:	e8 34 ff ff ff       	call   800323 <vcprintf>
  8003ef:	83 c4 10             	add    $0x10,%esp
  8003f2:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  8003f5:	c7 05 28 6a a1 00 00 	movl   $0x700,0xa16a28
  8003fc:	07 00 00 

	return cnt;
  8003ff:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800402:	c9                   	leave  
  800403:	c3                   	ret    

00800404 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800404:	55                   	push   %ebp
  800405:	89 e5                	mov    %esp,%ebp
  800407:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  80040a:	e8 d7 0e 00 00       	call   8012e6 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  80040f:	8d 45 0c             	lea    0xc(%ebp),%eax
  800412:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800415:	8b 45 08             	mov    0x8(%ebp),%eax
  800418:	83 ec 08             	sub    $0x8,%esp
  80041b:	ff 75 f4             	pushl  -0xc(%ebp)
  80041e:	50                   	push   %eax
  80041f:	e8 ff fe ff ff       	call   800323 <vcprintf>
  800424:	83 c4 10             	add    $0x10,%esp
  800427:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  80042a:	e8 d1 0e 00 00       	call   801300 <sys_unlock_cons>
	return cnt;
  80042f:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800432:	c9                   	leave  
  800433:	c3                   	ret    

00800434 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800434:	55                   	push   %ebp
  800435:	89 e5                	mov    %esp,%ebp
  800437:	53                   	push   %ebx
  800438:	83 ec 14             	sub    $0x14,%esp
  80043b:	8b 45 10             	mov    0x10(%ebp),%eax
  80043e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800441:	8b 45 14             	mov    0x14(%ebp),%eax
  800444:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800447:	8b 45 18             	mov    0x18(%ebp),%eax
  80044a:	ba 00 00 00 00       	mov    $0x0,%edx
  80044f:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800452:	77 55                	ja     8004a9 <printnum+0x75>
  800454:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800457:	72 05                	jb     80045e <printnum+0x2a>
  800459:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80045c:	77 4b                	ja     8004a9 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  80045e:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800461:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800464:	8b 45 18             	mov    0x18(%ebp),%eax
  800467:	ba 00 00 00 00       	mov    $0x0,%edx
  80046c:	52                   	push   %edx
  80046d:	50                   	push   %eax
  80046e:	ff 75 f4             	pushl  -0xc(%ebp)
  800471:	ff 75 f0             	pushl  -0x10(%ebp)
  800474:	e8 5f 15 00 00       	call   8019d8 <__udivdi3>
  800479:	83 c4 10             	add    $0x10,%esp
  80047c:	83 ec 04             	sub    $0x4,%esp
  80047f:	ff 75 20             	pushl  0x20(%ebp)
  800482:	53                   	push   %ebx
  800483:	ff 75 18             	pushl  0x18(%ebp)
  800486:	52                   	push   %edx
  800487:	50                   	push   %eax
  800488:	ff 75 0c             	pushl  0xc(%ebp)
  80048b:	ff 75 08             	pushl  0x8(%ebp)
  80048e:	e8 a1 ff ff ff       	call   800434 <printnum>
  800493:	83 c4 20             	add    $0x20,%esp
  800496:	eb 1a                	jmp    8004b2 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800498:	83 ec 08             	sub    $0x8,%esp
  80049b:	ff 75 0c             	pushl  0xc(%ebp)
  80049e:	ff 75 20             	pushl  0x20(%ebp)
  8004a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8004a4:	ff d0                	call   *%eax
  8004a6:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  8004a9:	ff 4d 1c             	decl   0x1c(%ebp)
  8004ac:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  8004b0:	7f e6                	jg     800498 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8004b2:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8004b5:	bb 00 00 00 00       	mov    $0x0,%ebx
  8004ba:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8004bd:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8004c0:	53                   	push   %ebx
  8004c1:	51                   	push   %ecx
  8004c2:	52                   	push   %edx
  8004c3:	50                   	push   %eax
  8004c4:	e8 1f 16 00 00       	call   801ae8 <__umoddi3>
  8004c9:	83 c4 10             	add    $0x10,%esp
  8004cc:	05 94 20 80 00       	add    $0x802094,%eax
  8004d1:	8a 00                	mov    (%eax),%al
  8004d3:	0f be c0             	movsbl %al,%eax
  8004d6:	83 ec 08             	sub    $0x8,%esp
  8004d9:	ff 75 0c             	pushl  0xc(%ebp)
  8004dc:	50                   	push   %eax
  8004dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8004e0:	ff d0                	call   *%eax
  8004e2:	83 c4 10             	add    $0x10,%esp
}
  8004e5:	90                   	nop
  8004e6:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8004e9:	c9                   	leave  
  8004ea:	c3                   	ret    

008004eb <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  8004eb:	55                   	push   %ebp
  8004ec:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8004ee:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8004f2:	7e 1c                	jle    800510 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  8004f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8004f7:	8b 00                	mov    (%eax),%eax
  8004f9:	8d 50 08             	lea    0x8(%eax),%edx
  8004fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8004ff:	89 10                	mov    %edx,(%eax)
  800501:	8b 45 08             	mov    0x8(%ebp),%eax
  800504:	8b 00                	mov    (%eax),%eax
  800506:	83 e8 08             	sub    $0x8,%eax
  800509:	8b 50 04             	mov    0x4(%eax),%edx
  80050c:	8b 00                	mov    (%eax),%eax
  80050e:	eb 40                	jmp    800550 <getuint+0x65>
	else if (lflag)
  800510:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800514:	74 1e                	je     800534 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800516:	8b 45 08             	mov    0x8(%ebp),%eax
  800519:	8b 00                	mov    (%eax),%eax
  80051b:	8d 50 04             	lea    0x4(%eax),%edx
  80051e:	8b 45 08             	mov    0x8(%ebp),%eax
  800521:	89 10                	mov    %edx,(%eax)
  800523:	8b 45 08             	mov    0x8(%ebp),%eax
  800526:	8b 00                	mov    (%eax),%eax
  800528:	83 e8 04             	sub    $0x4,%eax
  80052b:	8b 00                	mov    (%eax),%eax
  80052d:	ba 00 00 00 00       	mov    $0x0,%edx
  800532:	eb 1c                	jmp    800550 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800534:	8b 45 08             	mov    0x8(%ebp),%eax
  800537:	8b 00                	mov    (%eax),%eax
  800539:	8d 50 04             	lea    0x4(%eax),%edx
  80053c:	8b 45 08             	mov    0x8(%ebp),%eax
  80053f:	89 10                	mov    %edx,(%eax)
  800541:	8b 45 08             	mov    0x8(%ebp),%eax
  800544:	8b 00                	mov    (%eax),%eax
  800546:	83 e8 04             	sub    $0x4,%eax
  800549:	8b 00                	mov    (%eax),%eax
  80054b:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800550:	5d                   	pop    %ebp
  800551:	c3                   	ret    

00800552 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800552:	55                   	push   %ebp
  800553:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800555:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800559:	7e 1c                	jle    800577 <getint+0x25>
		return va_arg(*ap, long long);
  80055b:	8b 45 08             	mov    0x8(%ebp),%eax
  80055e:	8b 00                	mov    (%eax),%eax
  800560:	8d 50 08             	lea    0x8(%eax),%edx
  800563:	8b 45 08             	mov    0x8(%ebp),%eax
  800566:	89 10                	mov    %edx,(%eax)
  800568:	8b 45 08             	mov    0x8(%ebp),%eax
  80056b:	8b 00                	mov    (%eax),%eax
  80056d:	83 e8 08             	sub    $0x8,%eax
  800570:	8b 50 04             	mov    0x4(%eax),%edx
  800573:	8b 00                	mov    (%eax),%eax
  800575:	eb 38                	jmp    8005af <getint+0x5d>
	else if (lflag)
  800577:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80057b:	74 1a                	je     800597 <getint+0x45>
		return va_arg(*ap, long);
  80057d:	8b 45 08             	mov    0x8(%ebp),%eax
  800580:	8b 00                	mov    (%eax),%eax
  800582:	8d 50 04             	lea    0x4(%eax),%edx
  800585:	8b 45 08             	mov    0x8(%ebp),%eax
  800588:	89 10                	mov    %edx,(%eax)
  80058a:	8b 45 08             	mov    0x8(%ebp),%eax
  80058d:	8b 00                	mov    (%eax),%eax
  80058f:	83 e8 04             	sub    $0x4,%eax
  800592:	8b 00                	mov    (%eax),%eax
  800594:	99                   	cltd   
  800595:	eb 18                	jmp    8005af <getint+0x5d>
	else
		return va_arg(*ap, int);
  800597:	8b 45 08             	mov    0x8(%ebp),%eax
  80059a:	8b 00                	mov    (%eax),%eax
  80059c:	8d 50 04             	lea    0x4(%eax),%edx
  80059f:	8b 45 08             	mov    0x8(%ebp),%eax
  8005a2:	89 10                	mov    %edx,(%eax)
  8005a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8005a7:	8b 00                	mov    (%eax),%eax
  8005a9:	83 e8 04             	sub    $0x4,%eax
  8005ac:	8b 00                	mov    (%eax),%eax
  8005ae:	99                   	cltd   
}
  8005af:	5d                   	pop    %ebp
  8005b0:	c3                   	ret    

008005b1 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8005b1:	55                   	push   %ebp
  8005b2:	89 e5                	mov    %esp,%ebp
  8005b4:	56                   	push   %esi
  8005b5:	53                   	push   %ebx
  8005b6:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8005b9:	eb 17                	jmp    8005d2 <vprintfmt+0x21>
			if (ch == '\0')
  8005bb:	85 db                	test   %ebx,%ebx
  8005bd:	0f 84 c1 03 00 00    	je     800984 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8005c3:	83 ec 08             	sub    $0x8,%esp
  8005c6:	ff 75 0c             	pushl  0xc(%ebp)
  8005c9:	53                   	push   %ebx
  8005ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8005cd:	ff d0                	call   *%eax
  8005cf:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8005d2:	8b 45 10             	mov    0x10(%ebp),%eax
  8005d5:	8d 50 01             	lea    0x1(%eax),%edx
  8005d8:	89 55 10             	mov    %edx,0x10(%ebp)
  8005db:	8a 00                	mov    (%eax),%al
  8005dd:	0f b6 d8             	movzbl %al,%ebx
  8005e0:	83 fb 25             	cmp    $0x25,%ebx
  8005e3:	75 d6                	jne    8005bb <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  8005e5:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  8005e9:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  8005f0:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  8005f7:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  8005fe:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800605:	8b 45 10             	mov    0x10(%ebp),%eax
  800608:	8d 50 01             	lea    0x1(%eax),%edx
  80060b:	89 55 10             	mov    %edx,0x10(%ebp)
  80060e:	8a 00                	mov    (%eax),%al
  800610:	0f b6 d8             	movzbl %al,%ebx
  800613:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800616:	83 f8 5b             	cmp    $0x5b,%eax
  800619:	0f 87 3d 03 00 00    	ja     80095c <vprintfmt+0x3ab>
  80061f:	8b 04 85 b8 20 80 00 	mov    0x8020b8(,%eax,4),%eax
  800626:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800628:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  80062c:	eb d7                	jmp    800605 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  80062e:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800632:	eb d1                	jmp    800605 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800634:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  80063b:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80063e:	89 d0                	mov    %edx,%eax
  800640:	c1 e0 02             	shl    $0x2,%eax
  800643:	01 d0                	add    %edx,%eax
  800645:	01 c0                	add    %eax,%eax
  800647:	01 d8                	add    %ebx,%eax
  800649:	83 e8 30             	sub    $0x30,%eax
  80064c:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  80064f:	8b 45 10             	mov    0x10(%ebp),%eax
  800652:	8a 00                	mov    (%eax),%al
  800654:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800657:	83 fb 2f             	cmp    $0x2f,%ebx
  80065a:	7e 3e                	jle    80069a <vprintfmt+0xe9>
  80065c:	83 fb 39             	cmp    $0x39,%ebx
  80065f:	7f 39                	jg     80069a <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800661:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800664:	eb d5                	jmp    80063b <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800666:	8b 45 14             	mov    0x14(%ebp),%eax
  800669:	83 c0 04             	add    $0x4,%eax
  80066c:	89 45 14             	mov    %eax,0x14(%ebp)
  80066f:	8b 45 14             	mov    0x14(%ebp),%eax
  800672:	83 e8 04             	sub    $0x4,%eax
  800675:	8b 00                	mov    (%eax),%eax
  800677:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  80067a:	eb 1f                	jmp    80069b <vprintfmt+0xea>

		case '.':
			if (width < 0)
  80067c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800680:	79 83                	jns    800605 <vprintfmt+0x54>
				width = 0;
  800682:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800689:	e9 77 ff ff ff       	jmp    800605 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  80068e:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800695:	e9 6b ff ff ff       	jmp    800605 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  80069a:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  80069b:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80069f:	0f 89 60 ff ff ff    	jns    800605 <vprintfmt+0x54>
				width = precision, precision = -1;
  8006a5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8006a8:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8006ab:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  8006b2:	e9 4e ff ff ff       	jmp    800605 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8006b7:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8006ba:	e9 46 ff ff ff       	jmp    800605 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8006bf:	8b 45 14             	mov    0x14(%ebp),%eax
  8006c2:	83 c0 04             	add    $0x4,%eax
  8006c5:	89 45 14             	mov    %eax,0x14(%ebp)
  8006c8:	8b 45 14             	mov    0x14(%ebp),%eax
  8006cb:	83 e8 04             	sub    $0x4,%eax
  8006ce:	8b 00                	mov    (%eax),%eax
  8006d0:	83 ec 08             	sub    $0x8,%esp
  8006d3:	ff 75 0c             	pushl  0xc(%ebp)
  8006d6:	50                   	push   %eax
  8006d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8006da:	ff d0                	call   *%eax
  8006dc:	83 c4 10             	add    $0x10,%esp
			break;
  8006df:	e9 9b 02 00 00       	jmp    80097f <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  8006e4:	8b 45 14             	mov    0x14(%ebp),%eax
  8006e7:	83 c0 04             	add    $0x4,%eax
  8006ea:	89 45 14             	mov    %eax,0x14(%ebp)
  8006ed:	8b 45 14             	mov    0x14(%ebp),%eax
  8006f0:	83 e8 04             	sub    $0x4,%eax
  8006f3:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  8006f5:	85 db                	test   %ebx,%ebx
  8006f7:	79 02                	jns    8006fb <vprintfmt+0x14a>
				err = -err;
  8006f9:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  8006fb:	83 fb 64             	cmp    $0x64,%ebx
  8006fe:	7f 0b                	jg     80070b <vprintfmt+0x15a>
  800700:	8b 34 9d 00 1f 80 00 	mov    0x801f00(,%ebx,4),%esi
  800707:	85 f6                	test   %esi,%esi
  800709:	75 19                	jne    800724 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  80070b:	53                   	push   %ebx
  80070c:	68 a5 20 80 00       	push   $0x8020a5
  800711:	ff 75 0c             	pushl  0xc(%ebp)
  800714:	ff 75 08             	pushl  0x8(%ebp)
  800717:	e8 70 02 00 00       	call   80098c <printfmt>
  80071c:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  80071f:	e9 5b 02 00 00       	jmp    80097f <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800724:	56                   	push   %esi
  800725:	68 ae 20 80 00       	push   $0x8020ae
  80072a:	ff 75 0c             	pushl  0xc(%ebp)
  80072d:	ff 75 08             	pushl  0x8(%ebp)
  800730:	e8 57 02 00 00       	call   80098c <printfmt>
  800735:	83 c4 10             	add    $0x10,%esp
			break;
  800738:	e9 42 02 00 00       	jmp    80097f <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  80073d:	8b 45 14             	mov    0x14(%ebp),%eax
  800740:	83 c0 04             	add    $0x4,%eax
  800743:	89 45 14             	mov    %eax,0x14(%ebp)
  800746:	8b 45 14             	mov    0x14(%ebp),%eax
  800749:	83 e8 04             	sub    $0x4,%eax
  80074c:	8b 30                	mov    (%eax),%esi
  80074e:	85 f6                	test   %esi,%esi
  800750:	75 05                	jne    800757 <vprintfmt+0x1a6>
				p = "(null)";
  800752:	be b1 20 80 00       	mov    $0x8020b1,%esi
			if (width > 0 && padc != '-')
  800757:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80075b:	7e 6d                	jle    8007ca <vprintfmt+0x219>
  80075d:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800761:	74 67                	je     8007ca <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800763:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800766:	83 ec 08             	sub    $0x8,%esp
  800769:	50                   	push   %eax
  80076a:	56                   	push   %esi
  80076b:	e8 1e 03 00 00       	call   800a8e <strnlen>
  800770:	83 c4 10             	add    $0x10,%esp
  800773:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800776:	eb 16                	jmp    80078e <vprintfmt+0x1dd>
					putch(padc, putdat);
  800778:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  80077c:	83 ec 08             	sub    $0x8,%esp
  80077f:	ff 75 0c             	pushl  0xc(%ebp)
  800782:	50                   	push   %eax
  800783:	8b 45 08             	mov    0x8(%ebp),%eax
  800786:	ff d0                	call   *%eax
  800788:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  80078b:	ff 4d e4             	decl   -0x1c(%ebp)
  80078e:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800792:	7f e4                	jg     800778 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800794:	eb 34                	jmp    8007ca <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800796:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  80079a:	74 1c                	je     8007b8 <vprintfmt+0x207>
  80079c:	83 fb 1f             	cmp    $0x1f,%ebx
  80079f:	7e 05                	jle    8007a6 <vprintfmt+0x1f5>
  8007a1:	83 fb 7e             	cmp    $0x7e,%ebx
  8007a4:	7e 12                	jle    8007b8 <vprintfmt+0x207>
					putch('?', putdat);
  8007a6:	83 ec 08             	sub    $0x8,%esp
  8007a9:	ff 75 0c             	pushl  0xc(%ebp)
  8007ac:	6a 3f                	push   $0x3f
  8007ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8007b1:	ff d0                	call   *%eax
  8007b3:	83 c4 10             	add    $0x10,%esp
  8007b6:	eb 0f                	jmp    8007c7 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8007b8:	83 ec 08             	sub    $0x8,%esp
  8007bb:	ff 75 0c             	pushl  0xc(%ebp)
  8007be:	53                   	push   %ebx
  8007bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8007c2:	ff d0                	call   *%eax
  8007c4:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8007c7:	ff 4d e4             	decl   -0x1c(%ebp)
  8007ca:	89 f0                	mov    %esi,%eax
  8007cc:	8d 70 01             	lea    0x1(%eax),%esi
  8007cf:	8a 00                	mov    (%eax),%al
  8007d1:	0f be d8             	movsbl %al,%ebx
  8007d4:	85 db                	test   %ebx,%ebx
  8007d6:	74 24                	je     8007fc <vprintfmt+0x24b>
  8007d8:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8007dc:	78 b8                	js     800796 <vprintfmt+0x1e5>
  8007de:	ff 4d e0             	decl   -0x20(%ebp)
  8007e1:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8007e5:	79 af                	jns    800796 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8007e7:	eb 13                	jmp    8007fc <vprintfmt+0x24b>
				putch(' ', putdat);
  8007e9:	83 ec 08             	sub    $0x8,%esp
  8007ec:	ff 75 0c             	pushl  0xc(%ebp)
  8007ef:	6a 20                	push   $0x20
  8007f1:	8b 45 08             	mov    0x8(%ebp),%eax
  8007f4:	ff d0                	call   *%eax
  8007f6:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8007f9:	ff 4d e4             	decl   -0x1c(%ebp)
  8007fc:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800800:	7f e7                	jg     8007e9 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800802:	e9 78 01 00 00       	jmp    80097f <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800807:	83 ec 08             	sub    $0x8,%esp
  80080a:	ff 75 e8             	pushl  -0x18(%ebp)
  80080d:	8d 45 14             	lea    0x14(%ebp),%eax
  800810:	50                   	push   %eax
  800811:	e8 3c fd ff ff       	call   800552 <getint>
  800816:	83 c4 10             	add    $0x10,%esp
  800819:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80081c:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  80081f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800822:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800825:	85 d2                	test   %edx,%edx
  800827:	79 23                	jns    80084c <vprintfmt+0x29b>
				putch('-', putdat);
  800829:	83 ec 08             	sub    $0x8,%esp
  80082c:	ff 75 0c             	pushl  0xc(%ebp)
  80082f:	6a 2d                	push   $0x2d
  800831:	8b 45 08             	mov    0x8(%ebp),%eax
  800834:	ff d0                	call   *%eax
  800836:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800839:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80083c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80083f:	f7 d8                	neg    %eax
  800841:	83 d2 00             	adc    $0x0,%edx
  800844:	f7 da                	neg    %edx
  800846:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800849:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  80084c:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800853:	e9 bc 00 00 00       	jmp    800914 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800858:	83 ec 08             	sub    $0x8,%esp
  80085b:	ff 75 e8             	pushl  -0x18(%ebp)
  80085e:	8d 45 14             	lea    0x14(%ebp),%eax
  800861:	50                   	push   %eax
  800862:	e8 84 fc ff ff       	call   8004eb <getuint>
  800867:	83 c4 10             	add    $0x10,%esp
  80086a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80086d:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800870:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800877:	e9 98 00 00 00       	jmp    800914 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  80087c:	83 ec 08             	sub    $0x8,%esp
  80087f:	ff 75 0c             	pushl  0xc(%ebp)
  800882:	6a 58                	push   $0x58
  800884:	8b 45 08             	mov    0x8(%ebp),%eax
  800887:	ff d0                	call   *%eax
  800889:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  80088c:	83 ec 08             	sub    $0x8,%esp
  80088f:	ff 75 0c             	pushl  0xc(%ebp)
  800892:	6a 58                	push   $0x58
  800894:	8b 45 08             	mov    0x8(%ebp),%eax
  800897:	ff d0                	call   *%eax
  800899:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  80089c:	83 ec 08             	sub    $0x8,%esp
  80089f:	ff 75 0c             	pushl  0xc(%ebp)
  8008a2:	6a 58                	push   $0x58
  8008a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8008a7:	ff d0                	call   *%eax
  8008a9:	83 c4 10             	add    $0x10,%esp
			break;
  8008ac:	e9 ce 00 00 00       	jmp    80097f <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  8008b1:	83 ec 08             	sub    $0x8,%esp
  8008b4:	ff 75 0c             	pushl  0xc(%ebp)
  8008b7:	6a 30                	push   $0x30
  8008b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8008bc:	ff d0                	call   *%eax
  8008be:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  8008c1:	83 ec 08             	sub    $0x8,%esp
  8008c4:	ff 75 0c             	pushl  0xc(%ebp)
  8008c7:	6a 78                	push   $0x78
  8008c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8008cc:	ff d0                	call   *%eax
  8008ce:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  8008d1:	8b 45 14             	mov    0x14(%ebp),%eax
  8008d4:	83 c0 04             	add    $0x4,%eax
  8008d7:	89 45 14             	mov    %eax,0x14(%ebp)
  8008da:	8b 45 14             	mov    0x14(%ebp),%eax
  8008dd:	83 e8 04             	sub    $0x4,%eax
  8008e0:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  8008e2:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8008e5:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  8008ec:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  8008f3:	eb 1f                	jmp    800914 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  8008f5:	83 ec 08             	sub    $0x8,%esp
  8008f8:	ff 75 e8             	pushl  -0x18(%ebp)
  8008fb:	8d 45 14             	lea    0x14(%ebp),%eax
  8008fe:	50                   	push   %eax
  8008ff:	e8 e7 fb ff ff       	call   8004eb <getuint>
  800904:	83 c4 10             	add    $0x10,%esp
  800907:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80090a:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  80090d:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800914:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800918:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80091b:	83 ec 04             	sub    $0x4,%esp
  80091e:	52                   	push   %edx
  80091f:	ff 75 e4             	pushl  -0x1c(%ebp)
  800922:	50                   	push   %eax
  800923:	ff 75 f4             	pushl  -0xc(%ebp)
  800926:	ff 75 f0             	pushl  -0x10(%ebp)
  800929:	ff 75 0c             	pushl  0xc(%ebp)
  80092c:	ff 75 08             	pushl  0x8(%ebp)
  80092f:	e8 00 fb ff ff       	call   800434 <printnum>
  800934:	83 c4 20             	add    $0x20,%esp
			break;
  800937:	eb 46                	jmp    80097f <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800939:	83 ec 08             	sub    $0x8,%esp
  80093c:	ff 75 0c             	pushl  0xc(%ebp)
  80093f:	53                   	push   %ebx
  800940:	8b 45 08             	mov    0x8(%ebp),%eax
  800943:	ff d0                	call   *%eax
  800945:	83 c4 10             	add    $0x10,%esp
			break;
  800948:	eb 35                	jmp    80097f <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  80094a:	c6 05 c0 68 81 00 00 	movb   $0x0,0x8168c0
			break;
  800951:	eb 2c                	jmp    80097f <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800953:	c6 05 c0 68 81 00 01 	movb   $0x1,0x8168c0
			break;
  80095a:	eb 23                	jmp    80097f <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  80095c:	83 ec 08             	sub    $0x8,%esp
  80095f:	ff 75 0c             	pushl  0xc(%ebp)
  800962:	6a 25                	push   $0x25
  800964:	8b 45 08             	mov    0x8(%ebp),%eax
  800967:	ff d0                	call   *%eax
  800969:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  80096c:	ff 4d 10             	decl   0x10(%ebp)
  80096f:	eb 03                	jmp    800974 <vprintfmt+0x3c3>
  800971:	ff 4d 10             	decl   0x10(%ebp)
  800974:	8b 45 10             	mov    0x10(%ebp),%eax
  800977:	48                   	dec    %eax
  800978:	8a 00                	mov    (%eax),%al
  80097a:	3c 25                	cmp    $0x25,%al
  80097c:	75 f3                	jne    800971 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  80097e:	90                   	nop
		}
	}
  80097f:	e9 35 fc ff ff       	jmp    8005b9 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800984:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800985:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800988:	5b                   	pop    %ebx
  800989:	5e                   	pop    %esi
  80098a:	5d                   	pop    %ebp
  80098b:	c3                   	ret    

0080098c <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  80098c:	55                   	push   %ebp
  80098d:	89 e5                	mov    %esp,%ebp
  80098f:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800992:	8d 45 10             	lea    0x10(%ebp),%eax
  800995:	83 c0 04             	add    $0x4,%eax
  800998:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  80099b:	8b 45 10             	mov    0x10(%ebp),%eax
  80099e:	ff 75 f4             	pushl  -0xc(%ebp)
  8009a1:	50                   	push   %eax
  8009a2:	ff 75 0c             	pushl  0xc(%ebp)
  8009a5:	ff 75 08             	pushl  0x8(%ebp)
  8009a8:	e8 04 fc ff ff       	call   8005b1 <vprintfmt>
  8009ad:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  8009b0:	90                   	nop
  8009b1:	c9                   	leave  
  8009b2:	c3                   	ret    

008009b3 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  8009b3:	55                   	push   %ebp
  8009b4:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  8009b6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8009b9:	8b 40 08             	mov    0x8(%eax),%eax
  8009bc:	8d 50 01             	lea    0x1(%eax),%edx
  8009bf:	8b 45 0c             	mov    0xc(%ebp),%eax
  8009c2:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  8009c5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8009c8:	8b 10                	mov    (%eax),%edx
  8009ca:	8b 45 0c             	mov    0xc(%ebp),%eax
  8009cd:	8b 40 04             	mov    0x4(%eax),%eax
  8009d0:	39 c2                	cmp    %eax,%edx
  8009d2:	73 12                	jae    8009e6 <sprintputch+0x33>
		*b->buf++ = ch;
  8009d4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8009d7:	8b 00                	mov    (%eax),%eax
  8009d9:	8d 48 01             	lea    0x1(%eax),%ecx
  8009dc:	8b 55 0c             	mov    0xc(%ebp),%edx
  8009df:	89 0a                	mov    %ecx,(%edx)
  8009e1:	8b 55 08             	mov    0x8(%ebp),%edx
  8009e4:	88 10                	mov    %dl,(%eax)
}
  8009e6:	90                   	nop
  8009e7:	5d                   	pop    %ebp
  8009e8:	c3                   	ret    

008009e9 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  8009e9:	55                   	push   %ebp
  8009ea:	89 e5                	mov    %esp,%ebp
  8009ec:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  8009ef:	8b 45 08             	mov    0x8(%ebp),%eax
  8009f2:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8009f5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8009f8:	8d 50 ff             	lea    -0x1(%eax),%edx
  8009fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8009fe:	01 d0                	add    %edx,%eax
  800a00:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a03:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800a0a:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800a0e:	74 06                	je     800a16 <vsnprintf+0x2d>
  800a10:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800a14:	7f 07                	jg     800a1d <vsnprintf+0x34>
		return -E_INVAL;
  800a16:	b8 03 00 00 00       	mov    $0x3,%eax
  800a1b:	eb 20                	jmp    800a3d <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800a1d:	ff 75 14             	pushl  0x14(%ebp)
  800a20:	ff 75 10             	pushl  0x10(%ebp)
  800a23:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800a26:	50                   	push   %eax
  800a27:	68 b3 09 80 00       	push   $0x8009b3
  800a2c:	e8 80 fb ff ff       	call   8005b1 <vprintfmt>
  800a31:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800a34:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800a37:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800a3a:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800a3d:	c9                   	leave  
  800a3e:	c3                   	ret    

00800a3f <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800a3f:	55                   	push   %ebp
  800a40:	89 e5                	mov    %esp,%ebp
  800a42:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800a45:	8d 45 10             	lea    0x10(%ebp),%eax
  800a48:	83 c0 04             	add    $0x4,%eax
  800a4b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800a4e:	8b 45 10             	mov    0x10(%ebp),%eax
  800a51:	ff 75 f4             	pushl  -0xc(%ebp)
  800a54:	50                   	push   %eax
  800a55:	ff 75 0c             	pushl  0xc(%ebp)
  800a58:	ff 75 08             	pushl  0x8(%ebp)
  800a5b:	e8 89 ff ff ff       	call   8009e9 <vsnprintf>
  800a60:	83 c4 10             	add    $0x10,%esp
  800a63:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800a66:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800a69:	c9                   	leave  
  800a6a:	c3                   	ret    

00800a6b <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800a6b:	55                   	push   %ebp
  800a6c:	89 e5                	mov    %esp,%ebp
  800a6e:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800a71:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800a78:	eb 06                	jmp    800a80 <strlen+0x15>
		n++;
  800a7a:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800a7d:	ff 45 08             	incl   0x8(%ebp)
  800a80:	8b 45 08             	mov    0x8(%ebp),%eax
  800a83:	8a 00                	mov    (%eax),%al
  800a85:	84 c0                	test   %al,%al
  800a87:	75 f1                	jne    800a7a <strlen+0xf>
		n++;
	return n;
  800a89:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800a8c:	c9                   	leave  
  800a8d:	c3                   	ret    

00800a8e <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800a8e:	55                   	push   %ebp
  800a8f:	89 e5                	mov    %esp,%ebp
  800a91:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800a94:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800a9b:	eb 09                	jmp    800aa6 <strnlen+0x18>
		n++;
  800a9d:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800aa0:	ff 45 08             	incl   0x8(%ebp)
  800aa3:	ff 4d 0c             	decl   0xc(%ebp)
  800aa6:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800aaa:	74 09                	je     800ab5 <strnlen+0x27>
  800aac:	8b 45 08             	mov    0x8(%ebp),%eax
  800aaf:	8a 00                	mov    (%eax),%al
  800ab1:	84 c0                	test   %al,%al
  800ab3:	75 e8                	jne    800a9d <strnlen+0xf>
		n++;
	return n;
  800ab5:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800ab8:	c9                   	leave  
  800ab9:	c3                   	ret    

00800aba <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800aba:	55                   	push   %ebp
  800abb:	89 e5                	mov    %esp,%ebp
  800abd:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800ac0:	8b 45 08             	mov    0x8(%ebp),%eax
  800ac3:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800ac6:	90                   	nop
  800ac7:	8b 45 08             	mov    0x8(%ebp),%eax
  800aca:	8d 50 01             	lea    0x1(%eax),%edx
  800acd:	89 55 08             	mov    %edx,0x8(%ebp)
  800ad0:	8b 55 0c             	mov    0xc(%ebp),%edx
  800ad3:	8d 4a 01             	lea    0x1(%edx),%ecx
  800ad6:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800ad9:	8a 12                	mov    (%edx),%dl
  800adb:	88 10                	mov    %dl,(%eax)
  800add:	8a 00                	mov    (%eax),%al
  800adf:	84 c0                	test   %al,%al
  800ae1:	75 e4                	jne    800ac7 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800ae3:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800ae6:	c9                   	leave  
  800ae7:	c3                   	ret    

00800ae8 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800ae8:	55                   	push   %ebp
  800ae9:	89 e5                	mov    %esp,%ebp
  800aeb:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800aee:	8b 45 08             	mov    0x8(%ebp),%eax
  800af1:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800af4:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800afb:	eb 1f                	jmp    800b1c <strncpy+0x34>
		*dst++ = *src;
  800afd:	8b 45 08             	mov    0x8(%ebp),%eax
  800b00:	8d 50 01             	lea    0x1(%eax),%edx
  800b03:	89 55 08             	mov    %edx,0x8(%ebp)
  800b06:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b09:	8a 12                	mov    (%edx),%dl
  800b0b:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800b0d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b10:	8a 00                	mov    (%eax),%al
  800b12:	84 c0                	test   %al,%al
  800b14:	74 03                	je     800b19 <strncpy+0x31>
			src++;
  800b16:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800b19:	ff 45 fc             	incl   -0x4(%ebp)
  800b1c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800b1f:	3b 45 10             	cmp    0x10(%ebp),%eax
  800b22:	72 d9                	jb     800afd <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800b24:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800b27:	c9                   	leave  
  800b28:	c3                   	ret    

00800b29 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800b29:	55                   	push   %ebp
  800b2a:	89 e5                	mov    %esp,%ebp
  800b2c:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800b2f:	8b 45 08             	mov    0x8(%ebp),%eax
  800b32:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800b35:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800b39:	74 30                	je     800b6b <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800b3b:	eb 16                	jmp    800b53 <strlcpy+0x2a>
			*dst++ = *src++;
  800b3d:	8b 45 08             	mov    0x8(%ebp),%eax
  800b40:	8d 50 01             	lea    0x1(%eax),%edx
  800b43:	89 55 08             	mov    %edx,0x8(%ebp)
  800b46:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b49:	8d 4a 01             	lea    0x1(%edx),%ecx
  800b4c:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800b4f:	8a 12                	mov    (%edx),%dl
  800b51:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800b53:	ff 4d 10             	decl   0x10(%ebp)
  800b56:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800b5a:	74 09                	je     800b65 <strlcpy+0x3c>
  800b5c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b5f:	8a 00                	mov    (%eax),%al
  800b61:	84 c0                	test   %al,%al
  800b63:	75 d8                	jne    800b3d <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800b65:	8b 45 08             	mov    0x8(%ebp),%eax
  800b68:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800b6b:	8b 55 08             	mov    0x8(%ebp),%edx
  800b6e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800b71:	29 c2                	sub    %eax,%edx
  800b73:	89 d0                	mov    %edx,%eax
}
  800b75:	c9                   	leave  
  800b76:	c3                   	ret    

00800b77 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800b77:	55                   	push   %ebp
  800b78:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800b7a:	eb 06                	jmp    800b82 <strcmp+0xb>
		p++, q++;
  800b7c:	ff 45 08             	incl   0x8(%ebp)
  800b7f:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800b82:	8b 45 08             	mov    0x8(%ebp),%eax
  800b85:	8a 00                	mov    (%eax),%al
  800b87:	84 c0                	test   %al,%al
  800b89:	74 0e                	je     800b99 <strcmp+0x22>
  800b8b:	8b 45 08             	mov    0x8(%ebp),%eax
  800b8e:	8a 10                	mov    (%eax),%dl
  800b90:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b93:	8a 00                	mov    (%eax),%al
  800b95:	38 c2                	cmp    %al,%dl
  800b97:	74 e3                	je     800b7c <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800b99:	8b 45 08             	mov    0x8(%ebp),%eax
  800b9c:	8a 00                	mov    (%eax),%al
  800b9e:	0f b6 d0             	movzbl %al,%edx
  800ba1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ba4:	8a 00                	mov    (%eax),%al
  800ba6:	0f b6 c0             	movzbl %al,%eax
  800ba9:	29 c2                	sub    %eax,%edx
  800bab:	89 d0                	mov    %edx,%eax
}
  800bad:	5d                   	pop    %ebp
  800bae:	c3                   	ret    

00800baf <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800baf:	55                   	push   %ebp
  800bb0:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800bb2:	eb 09                	jmp    800bbd <strncmp+0xe>
		n--, p++, q++;
  800bb4:	ff 4d 10             	decl   0x10(%ebp)
  800bb7:	ff 45 08             	incl   0x8(%ebp)
  800bba:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800bbd:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800bc1:	74 17                	je     800bda <strncmp+0x2b>
  800bc3:	8b 45 08             	mov    0x8(%ebp),%eax
  800bc6:	8a 00                	mov    (%eax),%al
  800bc8:	84 c0                	test   %al,%al
  800bca:	74 0e                	je     800bda <strncmp+0x2b>
  800bcc:	8b 45 08             	mov    0x8(%ebp),%eax
  800bcf:	8a 10                	mov    (%eax),%dl
  800bd1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bd4:	8a 00                	mov    (%eax),%al
  800bd6:	38 c2                	cmp    %al,%dl
  800bd8:	74 da                	je     800bb4 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800bda:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800bde:	75 07                	jne    800be7 <strncmp+0x38>
		return 0;
  800be0:	b8 00 00 00 00       	mov    $0x0,%eax
  800be5:	eb 14                	jmp    800bfb <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800be7:	8b 45 08             	mov    0x8(%ebp),%eax
  800bea:	8a 00                	mov    (%eax),%al
  800bec:	0f b6 d0             	movzbl %al,%edx
  800bef:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bf2:	8a 00                	mov    (%eax),%al
  800bf4:	0f b6 c0             	movzbl %al,%eax
  800bf7:	29 c2                	sub    %eax,%edx
  800bf9:	89 d0                	mov    %edx,%eax
}
  800bfb:	5d                   	pop    %ebp
  800bfc:	c3                   	ret    

00800bfd <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800bfd:	55                   	push   %ebp
  800bfe:	89 e5                	mov    %esp,%ebp
  800c00:	83 ec 04             	sub    $0x4,%esp
  800c03:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c06:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800c09:	eb 12                	jmp    800c1d <strchr+0x20>
		if (*s == c)
  800c0b:	8b 45 08             	mov    0x8(%ebp),%eax
  800c0e:	8a 00                	mov    (%eax),%al
  800c10:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800c13:	75 05                	jne    800c1a <strchr+0x1d>
			return (char *) s;
  800c15:	8b 45 08             	mov    0x8(%ebp),%eax
  800c18:	eb 11                	jmp    800c2b <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800c1a:	ff 45 08             	incl   0x8(%ebp)
  800c1d:	8b 45 08             	mov    0x8(%ebp),%eax
  800c20:	8a 00                	mov    (%eax),%al
  800c22:	84 c0                	test   %al,%al
  800c24:	75 e5                	jne    800c0b <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800c26:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800c2b:	c9                   	leave  
  800c2c:	c3                   	ret    

00800c2d <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800c2d:	55                   	push   %ebp
  800c2e:	89 e5                	mov    %esp,%ebp
  800c30:	83 ec 04             	sub    $0x4,%esp
  800c33:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c36:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800c39:	eb 0d                	jmp    800c48 <strfind+0x1b>
		if (*s == c)
  800c3b:	8b 45 08             	mov    0x8(%ebp),%eax
  800c3e:	8a 00                	mov    (%eax),%al
  800c40:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800c43:	74 0e                	je     800c53 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800c45:	ff 45 08             	incl   0x8(%ebp)
  800c48:	8b 45 08             	mov    0x8(%ebp),%eax
  800c4b:	8a 00                	mov    (%eax),%al
  800c4d:	84 c0                	test   %al,%al
  800c4f:	75 ea                	jne    800c3b <strfind+0xe>
  800c51:	eb 01                	jmp    800c54 <strfind+0x27>
		if (*s == c)
			break;
  800c53:	90                   	nop
	return (char *) s;
  800c54:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800c57:	c9                   	leave  
  800c58:	c3                   	ret    

00800c59 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800c59:	55                   	push   %ebp
  800c5a:	89 e5                	mov    %esp,%ebp
  800c5c:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800c5f:	8b 45 08             	mov    0x8(%ebp),%eax
  800c62:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800c65:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800c69:	76 63                	jbe    800cce <memset+0x75>
		uint64 data_block = c;
  800c6b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c6e:	99                   	cltd   
  800c6f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c72:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800c75:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c78:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c7b:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800c7f:	c1 e0 08             	shl    $0x8,%eax
  800c82:	09 45 f0             	or     %eax,-0x10(%ebp)
  800c85:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800c88:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c8b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c8e:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800c92:	c1 e0 10             	shl    $0x10,%eax
  800c95:	09 45 f0             	or     %eax,-0x10(%ebp)
  800c98:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800c9b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c9e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800ca1:	89 c2                	mov    %eax,%edx
  800ca3:	b8 00 00 00 00       	mov    $0x0,%eax
  800ca8:	09 45 f0             	or     %eax,-0x10(%ebp)
  800cab:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800cae:	eb 18                	jmp    800cc8 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800cb0:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800cb3:	8d 41 08             	lea    0x8(%ecx),%eax
  800cb6:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800cb9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800cbc:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800cbf:	89 01                	mov    %eax,(%ecx)
  800cc1:	89 51 04             	mov    %edx,0x4(%ecx)
  800cc4:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800cc8:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800ccc:	77 e2                	ja     800cb0 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800cce:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800cd2:	74 23                	je     800cf7 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800cd4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800cd7:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800cda:	eb 0e                	jmp    800cea <memset+0x91>
			*p8++ = (uint8)c;
  800cdc:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800cdf:	8d 50 01             	lea    0x1(%eax),%edx
  800ce2:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800ce5:	8b 55 0c             	mov    0xc(%ebp),%edx
  800ce8:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800cea:	8b 45 10             	mov    0x10(%ebp),%eax
  800ced:	8d 50 ff             	lea    -0x1(%eax),%edx
  800cf0:	89 55 10             	mov    %edx,0x10(%ebp)
  800cf3:	85 c0                	test   %eax,%eax
  800cf5:	75 e5                	jne    800cdc <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800cf7:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800cfa:	c9                   	leave  
  800cfb:	c3                   	ret    

00800cfc <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800cfc:	55                   	push   %ebp
  800cfd:	89 e5                	mov    %esp,%ebp
  800cff:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800d02:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d05:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800d08:	8b 45 08             	mov    0x8(%ebp),%eax
  800d0b:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800d0e:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800d12:	76 24                	jbe    800d38 <memcpy+0x3c>
		while(n >= 8){
  800d14:	eb 1c                	jmp    800d32 <memcpy+0x36>
			*d64 = *s64;
  800d16:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d19:	8b 50 04             	mov    0x4(%eax),%edx
  800d1c:	8b 00                	mov    (%eax),%eax
  800d1e:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  800d21:	89 01                	mov    %eax,(%ecx)
  800d23:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  800d26:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  800d2a:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  800d2e:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  800d32:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800d36:	77 de                	ja     800d16 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  800d38:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800d3c:	74 31                	je     800d6f <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  800d3e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d41:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  800d44:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800d47:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  800d4a:	eb 16                	jmp    800d62 <memcpy+0x66>
			*d8++ = *s8++;
  800d4c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d4f:	8d 50 01             	lea    0x1(%eax),%edx
  800d52:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800d55:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d58:	8d 4a 01             	lea    0x1(%edx),%ecx
  800d5b:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  800d5e:	8a 12                	mov    (%edx),%dl
  800d60:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  800d62:	8b 45 10             	mov    0x10(%ebp),%eax
  800d65:	8d 50 ff             	lea    -0x1(%eax),%edx
  800d68:	89 55 10             	mov    %edx,0x10(%ebp)
  800d6b:	85 c0                	test   %eax,%eax
  800d6d:	75 dd                	jne    800d4c <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  800d6f:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800d72:	c9                   	leave  
  800d73:	c3                   	ret    

00800d74 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  800d74:	55                   	push   %ebp
  800d75:	89 e5                	mov    %esp,%ebp
  800d77:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  800d7a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d7d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  800d80:	8b 45 08             	mov    0x8(%ebp),%eax
  800d83:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  800d86:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d89:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800d8c:	73 50                	jae    800dde <memmove+0x6a>
  800d8e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800d91:	8b 45 10             	mov    0x10(%ebp),%eax
  800d94:	01 d0                	add    %edx,%eax
  800d96:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800d99:	76 43                	jbe    800dde <memmove+0x6a>
		s += n;
  800d9b:	8b 45 10             	mov    0x10(%ebp),%eax
  800d9e:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  800da1:	8b 45 10             	mov    0x10(%ebp),%eax
  800da4:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  800da7:	eb 10                	jmp    800db9 <memmove+0x45>
			*--d = *--s;
  800da9:	ff 4d f8             	decl   -0x8(%ebp)
  800dac:	ff 4d fc             	decl   -0x4(%ebp)
  800daf:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800db2:	8a 10                	mov    (%eax),%dl
  800db4:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800db7:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  800db9:	8b 45 10             	mov    0x10(%ebp),%eax
  800dbc:	8d 50 ff             	lea    -0x1(%eax),%edx
  800dbf:	89 55 10             	mov    %edx,0x10(%ebp)
  800dc2:	85 c0                	test   %eax,%eax
  800dc4:	75 e3                	jne    800da9 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  800dc6:	eb 23                	jmp    800deb <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  800dc8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800dcb:	8d 50 01             	lea    0x1(%eax),%edx
  800dce:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800dd1:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800dd4:	8d 4a 01             	lea    0x1(%edx),%ecx
  800dd7:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  800dda:	8a 12                	mov    (%edx),%dl
  800ddc:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  800dde:	8b 45 10             	mov    0x10(%ebp),%eax
  800de1:	8d 50 ff             	lea    -0x1(%eax),%edx
  800de4:	89 55 10             	mov    %edx,0x10(%ebp)
  800de7:	85 c0                	test   %eax,%eax
  800de9:	75 dd                	jne    800dc8 <memmove+0x54>
			*d++ = *s++;

	return dst;
  800deb:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800dee:	c9                   	leave  
  800def:	c3                   	ret    

00800df0 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  800df0:	55                   	push   %ebp
  800df1:	89 e5                	mov    %esp,%ebp
  800df3:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  800df6:	8b 45 08             	mov    0x8(%ebp),%eax
  800df9:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  800dfc:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dff:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  800e02:	eb 2a                	jmp    800e2e <memcmp+0x3e>
		if (*s1 != *s2)
  800e04:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e07:	8a 10                	mov    (%eax),%dl
  800e09:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e0c:	8a 00                	mov    (%eax),%al
  800e0e:	38 c2                	cmp    %al,%dl
  800e10:	74 16                	je     800e28 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  800e12:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e15:	8a 00                	mov    (%eax),%al
  800e17:	0f b6 d0             	movzbl %al,%edx
  800e1a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e1d:	8a 00                	mov    (%eax),%al
  800e1f:	0f b6 c0             	movzbl %al,%eax
  800e22:	29 c2                	sub    %eax,%edx
  800e24:	89 d0                	mov    %edx,%eax
  800e26:	eb 18                	jmp    800e40 <memcmp+0x50>
		s1++, s2++;
  800e28:	ff 45 fc             	incl   -0x4(%ebp)
  800e2b:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  800e2e:	8b 45 10             	mov    0x10(%ebp),%eax
  800e31:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e34:	89 55 10             	mov    %edx,0x10(%ebp)
  800e37:	85 c0                	test   %eax,%eax
  800e39:	75 c9                	jne    800e04 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  800e3b:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800e40:	c9                   	leave  
  800e41:	c3                   	ret    

00800e42 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  800e42:	55                   	push   %ebp
  800e43:	89 e5                	mov    %esp,%ebp
  800e45:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  800e48:	8b 55 08             	mov    0x8(%ebp),%edx
  800e4b:	8b 45 10             	mov    0x10(%ebp),%eax
  800e4e:	01 d0                	add    %edx,%eax
  800e50:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  800e53:	eb 15                	jmp    800e6a <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  800e55:	8b 45 08             	mov    0x8(%ebp),%eax
  800e58:	8a 00                	mov    (%eax),%al
  800e5a:	0f b6 d0             	movzbl %al,%edx
  800e5d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e60:	0f b6 c0             	movzbl %al,%eax
  800e63:	39 c2                	cmp    %eax,%edx
  800e65:	74 0d                	je     800e74 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  800e67:	ff 45 08             	incl   0x8(%ebp)
  800e6a:	8b 45 08             	mov    0x8(%ebp),%eax
  800e6d:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  800e70:	72 e3                	jb     800e55 <memfind+0x13>
  800e72:	eb 01                	jmp    800e75 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  800e74:	90                   	nop
	return (void *) s;
  800e75:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800e78:	c9                   	leave  
  800e79:	c3                   	ret    

00800e7a <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  800e7a:	55                   	push   %ebp
  800e7b:	89 e5                	mov    %esp,%ebp
  800e7d:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  800e80:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  800e87:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  800e8e:	eb 03                	jmp    800e93 <strtol+0x19>
		s++;
  800e90:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  800e93:	8b 45 08             	mov    0x8(%ebp),%eax
  800e96:	8a 00                	mov    (%eax),%al
  800e98:	3c 20                	cmp    $0x20,%al
  800e9a:	74 f4                	je     800e90 <strtol+0x16>
  800e9c:	8b 45 08             	mov    0x8(%ebp),%eax
  800e9f:	8a 00                	mov    (%eax),%al
  800ea1:	3c 09                	cmp    $0x9,%al
  800ea3:	74 eb                	je     800e90 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  800ea5:	8b 45 08             	mov    0x8(%ebp),%eax
  800ea8:	8a 00                	mov    (%eax),%al
  800eaa:	3c 2b                	cmp    $0x2b,%al
  800eac:	75 05                	jne    800eb3 <strtol+0x39>
		s++;
  800eae:	ff 45 08             	incl   0x8(%ebp)
  800eb1:	eb 13                	jmp    800ec6 <strtol+0x4c>
	else if (*s == '-')
  800eb3:	8b 45 08             	mov    0x8(%ebp),%eax
  800eb6:	8a 00                	mov    (%eax),%al
  800eb8:	3c 2d                	cmp    $0x2d,%al
  800eba:	75 0a                	jne    800ec6 <strtol+0x4c>
		s++, neg = 1;
  800ebc:	ff 45 08             	incl   0x8(%ebp)
  800ebf:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  800ec6:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800eca:	74 06                	je     800ed2 <strtol+0x58>
  800ecc:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  800ed0:	75 20                	jne    800ef2 <strtol+0x78>
  800ed2:	8b 45 08             	mov    0x8(%ebp),%eax
  800ed5:	8a 00                	mov    (%eax),%al
  800ed7:	3c 30                	cmp    $0x30,%al
  800ed9:	75 17                	jne    800ef2 <strtol+0x78>
  800edb:	8b 45 08             	mov    0x8(%ebp),%eax
  800ede:	40                   	inc    %eax
  800edf:	8a 00                	mov    (%eax),%al
  800ee1:	3c 78                	cmp    $0x78,%al
  800ee3:	75 0d                	jne    800ef2 <strtol+0x78>
		s += 2, base = 16;
  800ee5:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  800ee9:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  800ef0:	eb 28                	jmp    800f1a <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  800ef2:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ef6:	75 15                	jne    800f0d <strtol+0x93>
  800ef8:	8b 45 08             	mov    0x8(%ebp),%eax
  800efb:	8a 00                	mov    (%eax),%al
  800efd:	3c 30                	cmp    $0x30,%al
  800eff:	75 0c                	jne    800f0d <strtol+0x93>
		s++, base = 8;
  800f01:	ff 45 08             	incl   0x8(%ebp)
  800f04:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  800f0b:	eb 0d                	jmp    800f1a <strtol+0xa0>
	else if (base == 0)
  800f0d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f11:	75 07                	jne    800f1a <strtol+0xa0>
		base = 10;
  800f13:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  800f1a:	8b 45 08             	mov    0x8(%ebp),%eax
  800f1d:	8a 00                	mov    (%eax),%al
  800f1f:	3c 2f                	cmp    $0x2f,%al
  800f21:	7e 19                	jle    800f3c <strtol+0xc2>
  800f23:	8b 45 08             	mov    0x8(%ebp),%eax
  800f26:	8a 00                	mov    (%eax),%al
  800f28:	3c 39                	cmp    $0x39,%al
  800f2a:	7f 10                	jg     800f3c <strtol+0xc2>
			dig = *s - '0';
  800f2c:	8b 45 08             	mov    0x8(%ebp),%eax
  800f2f:	8a 00                	mov    (%eax),%al
  800f31:	0f be c0             	movsbl %al,%eax
  800f34:	83 e8 30             	sub    $0x30,%eax
  800f37:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800f3a:	eb 42                	jmp    800f7e <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  800f3c:	8b 45 08             	mov    0x8(%ebp),%eax
  800f3f:	8a 00                	mov    (%eax),%al
  800f41:	3c 60                	cmp    $0x60,%al
  800f43:	7e 19                	jle    800f5e <strtol+0xe4>
  800f45:	8b 45 08             	mov    0x8(%ebp),%eax
  800f48:	8a 00                	mov    (%eax),%al
  800f4a:	3c 7a                	cmp    $0x7a,%al
  800f4c:	7f 10                	jg     800f5e <strtol+0xe4>
			dig = *s - 'a' + 10;
  800f4e:	8b 45 08             	mov    0x8(%ebp),%eax
  800f51:	8a 00                	mov    (%eax),%al
  800f53:	0f be c0             	movsbl %al,%eax
  800f56:	83 e8 57             	sub    $0x57,%eax
  800f59:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800f5c:	eb 20                	jmp    800f7e <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  800f5e:	8b 45 08             	mov    0x8(%ebp),%eax
  800f61:	8a 00                	mov    (%eax),%al
  800f63:	3c 40                	cmp    $0x40,%al
  800f65:	7e 39                	jle    800fa0 <strtol+0x126>
  800f67:	8b 45 08             	mov    0x8(%ebp),%eax
  800f6a:	8a 00                	mov    (%eax),%al
  800f6c:	3c 5a                	cmp    $0x5a,%al
  800f6e:	7f 30                	jg     800fa0 <strtol+0x126>
			dig = *s - 'A' + 10;
  800f70:	8b 45 08             	mov    0x8(%ebp),%eax
  800f73:	8a 00                	mov    (%eax),%al
  800f75:	0f be c0             	movsbl %al,%eax
  800f78:	83 e8 37             	sub    $0x37,%eax
  800f7b:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  800f7e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800f81:	3b 45 10             	cmp    0x10(%ebp),%eax
  800f84:	7d 19                	jge    800f9f <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  800f86:	ff 45 08             	incl   0x8(%ebp)
  800f89:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800f8c:	0f af 45 10          	imul   0x10(%ebp),%eax
  800f90:	89 c2                	mov    %eax,%edx
  800f92:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800f95:	01 d0                	add    %edx,%eax
  800f97:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  800f9a:	e9 7b ff ff ff       	jmp    800f1a <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  800f9f:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  800fa0:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800fa4:	74 08                	je     800fae <strtol+0x134>
		*endptr = (char *) s;
  800fa6:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fa9:	8b 55 08             	mov    0x8(%ebp),%edx
  800fac:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  800fae:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  800fb2:	74 07                	je     800fbb <strtol+0x141>
  800fb4:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800fb7:	f7 d8                	neg    %eax
  800fb9:	eb 03                	jmp    800fbe <strtol+0x144>
  800fbb:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800fbe:	c9                   	leave  
  800fbf:	c3                   	ret    

00800fc0 <ltostr>:

void
ltostr(long value, char *str)
{
  800fc0:	55                   	push   %ebp
  800fc1:	89 e5                	mov    %esp,%ebp
  800fc3:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  800fc6:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  800fcd:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  800fd4:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800fd8:	79 13                	jns    800fed <ltostr+0x2d>
	{
		neg = 1;
  800fda:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  800fe1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fe4:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  800fe7:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  800fea:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  800fed:	8b 45 08             	mov    0x8(%ebp),%eax
  800ff0:	b9 0a 00 00 00       	mov    $0xa,%ecx
  800ff5:	99                   	cltd   
  800ff6:	f7 f9                	idiv   %ecx
  800ff8:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  800ffb:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800ffe:	8d 50 01             	lea    0x1(%eax),%edx
  801001:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801004:	89 c2                	mov    %eax,%edx
  801006:	8b 45 0c             	mov    0xc(%ebp),%eax
  801009:	01 d0                	add    %edx,%eax
  80100b:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80100e:	83 c2 30             	add    $0x30,%edx
  801011:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801013:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801016:	b8 67 66 66 66       	mov    $0x66666667,%eax
  80101b:	f7 e9                	imul   %ecx
  80101d:	c1 fa 02             	sar    $0x2,%edx
  801020:	89 c8                	mov    %ecx,%eax
  801022:	c1 f8 1f             	sar    $0x1f,%eax
  801025:	29 c2                	sub    %eax,%edx
  801027:	89 d0                	mov    %edx,%eax
  801029:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  80102c:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801030:	75 bb                	jne    800fed <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801032:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801039:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80103c:	48                   	dec    %eax
  80103d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801040:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801044:	74 3d                	je     801083 <ltostr+0xc3>
		start = 1 ;
  801046:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  80104d:	eb 34                	jmp    801083 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  80104f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801052:	8b 45 0c             	mov    0xc(%ebp),%eax
  801055:	01 d0                	add    %edx,%eax
  801057:	8a 00                	mov    (%eax),%al
  801059:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  80105c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80105f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801062:	01 c2                	add    %eax,%edx
  801064:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801067:	8b 45 0c             	mov    0xc(%ebp),%eax
  80106a:	01 c8                	add    %ecx,%eax
  80106c:	8a 00                	mov    (%eax),%al
  80106e:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801070:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801073:	8b 45 0c             	mov    0xc(%ebp),%eax
  801076:	01 c2                	add    %eax,%edx
  801078:	8a 45 eb             	mov    -0x15(%ebp),%al
  80107b:	88 02                	mov    %al,(%edx)
		start++ ;
  80107d:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801080:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801083:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801086:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801089:	7c c4                	jl     80104f <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  80108b:	8b 55 f8             	mov    -0x8(%ebp),%edx
  80108e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801091:	01 d0                	add    %edx,%eax
  801093:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801096:	90                   	nop
  801097:	c9                   	leave  
  801098:	c3                   	ret    

00801099 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801099:	55                   	push   %ebp
  80109a:	89 e5                	mov    %esp,%ebp
  80109c:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  80109f:	ff 75 08             	pushl  0x8(%ebp)
  8010a2:	e8 c4 f9 ff ff       	call   800a6b <strlen>
  8010a7:	83 c4 04             	add    $0x4,%esp
  8010aa:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  8010ad:	ff 75 0c             	pushl  0xc(%ebp)
  8010b0:	e8 b6 f9 ff ff       	call   800a6b <strlen>
  8010b5:	83 c4 04             	add    $0x4,%esp
  8010b8:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  8010bb:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8010c2:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8010c9:	eb 17                	jmp    8010e2 <strcconcat+0x49>
		final[s] = str1[s] ;
  8010cb:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8010ce:	8b 45 10             	mov    0x10(%ebp),%eax
  8010d1:	01 c2                	add    %eax,%edx
  8010d3:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8010d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8010d9:	01 c8                	add    %ecx,%eax
  8010db:	8a 00                	mov    (%eax),%al
  8010dd:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  8010df:	ff 45 fc             	incl   -0x4(%ebp)
  8010e2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010e5:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8010e8:	7c e1                	jl     8010cb <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  8010ea:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  8010f1:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8010f8:	eb 1f                	jmp    801119 <strcconcat+0x80>
		final[s++] = str2[i] ;
  8010fa:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010fd:	8d 50 01             	lea    0x1(%eax),%edx
  801100:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801103:	89 c2                	mov    %eax,%edx
  801105:	8b 45 10             	mov    0x10(%ebp),%eax
  801108:	01 c2                	add    %eax,%edx
  80110a:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80110d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801110:	01 c8                	add    %ecx,%eax
  801112:	8a 00                	mov    (%eax),%al
  801114:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801116:	ff 45 f8             	incl   -0x8(%ebp)
  801119:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80111c:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80111f:	7c d9                	jl     8010fa <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801121:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801124:	8b 45 10             	mov    0x10(%ebp),%eax
  801127:	01 d0                	add    %edx,%eax
  801129:	c6 00 00             	movb   $0x0,(%eax)
}
  80112c:	90                   	nop
  80112d:	c9                   	leave  
  80112e:	c3                   	ret    

0080112f <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  80112f:	55                   	push   %ebp
  801130:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801132:	8b 45 14             	mov    0x14(%ebp),%eax
  801135:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  80113b:	8b 45 14             	mov    0x14(%ebp),%eax
  80113e:	8b 00                	mov    (%eax),%eax
  801140:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801147:	8b 45 10             	mov    0x10(%ebp),%eax
  80114a:	01 d0                	add    %edx,%eax
  80114c:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801152:	eb 0c                	jmp    801160 <strsplit+0x31>
			*string++ = 0;
  801154:	8b 45 08             	mov    0x8(%ebp),%eax
  801157:	8d 50 01             	lea    0x1(%eax),%edx
  80115a:	89 55 08             	mov    %edx,0x8(%ebp)
  80115d:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801160:	8b 45 08             	mov    0x8(%ebp),%eax
  801163:	8a 00                	mov    (%eax),%al
  801165:	84 c0                	test   %al,%al
  801167:	74 18                	je     801181 <strsplit+0x52>
  801169:	8b 45 08             	mov    0x8(%ebp),%eax
  80116c:	8a 00                	mov    (%eax),%al
  80116e:	0f be c0             	movsbl %al,%eax
  801171:	50                   	push   %eax
  801172:	ff 75 0c             	pushl  0xc(%ebp)
  801175:	e8 83 fa ff ff       	call   800bfd <strchr>
  80117a:	83 c4 08             	add    $0x8,%esp
  80117d:	85 c0                	test   %eax,%eax
  80117f:	75 d3                	jne    801154 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801181:	8b 45 08             	mov    0x8(%ebp),%eax
  801184:	8a 00                	mov    (%eax),%al
  801186:	84 c0                	test   %al,%al
  801188:	74 5a                	je     8011e4 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  80118a:	8b 45 14             	mov    0x14(%ebp),%eax
  80118d:	8b 00                	mov    (%eax),%eax
  80118f:	83 f8 0f             	cmp    $0xf,%eax
  801192:	75 07                	jne    80119b <strsplit+0x6c>
		{
			return 0;
  801194:	b8 00 00 00 00       	mov    $0x0,%eax
  801199:	eb 66                	jmp    801201 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  80119b:	8b 45 14             	mov    0x14(%ebp),%eax
  80119e:	8b 00                	mov    (%eax),%eax
  8011a0:	8d 48 01             	lea    0x1(%eax),%ecx
  8011a3:	8b 55 14             	mov    0x14(%ebp),%edx
  8011a6:	89 0a                	mov    %ecx,(%edx)
  8011a8:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8011af:	8b 45 10             	mov    0x10(%ebp),%eax
  8011b2:	01 c2                	add    %eax,%edx
  8011b4:	8b 45 08             	mov    0x8(%ebp),%eax
  8011b7:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  8011b9:	eb 03                	jmp    8011be <strsplit+0x8f>
			string++;
  8011bb:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  8011be:	8b 45 08             	mov    0x8(%ebp),%eax
  8011c1:	8a 00                	mov    (%eax),%al
  8011c3:	84 c0                	test   %al,%al
  8011c5:	74 8b                	je     801152 <strsplit+0x23>
  8011c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ca:	8a 00                	mov    (%eax),%al
  8011cc:	0f be c0             	movsbl %al,%eax
  8011cf:	50                   	push   %eax
  8011d0:	ff 75 0c             	pushl  0xc(%ebp)
  8011d3:	e8 25 fa ff ff       	call   800bfd <strchr>
  8011d8:	83 c4 08             	add    $0x8,%esp
  8011db:	85 c0                	test   %eax,%eax
  8011dd:	74 dc                	je     8011bb <strsplit+0x8c>
			string++;
	}
  8011df:	e9 6e ff ff ff       	jmp    801152 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  8011e4:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  8011e5:	8b 45 14             	mov    0x14(%ebp),%eax
  8011e8:	8b 00                	mov    (%eax),%eax
  8011ea:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8011f1:	8b 45 10             	mov    0x10(%ebp),%eax
  8011f4:	01 d0                	add    %edx,%eax
  8011f6:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  8011fc:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801201:	c9                   	leave  
  801202:	c3                   	ret    

00801203 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801203:	55                   	push   %ebp
  801204:	89 e5                	mov    %esp,%ebp
  801206:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801209:	8b 45 08             	mov    0x8(%ebp),%eax
  80120c:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  80120f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801216:	eb 4a                	jmp    801262 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801218:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80121b:	8b 45 08             	mov    0x8(%ebp),%eax
  80121e:	01 c2                	add    %eax,%edx
  801220:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801223:	8b 45 0c             	mov    0xc(%ebp),%eax
  801226:	01 c8                	add    %ecx,%eax
  801228:	8a 00                	mov    (%eax),%al
  80122a:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  80122c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80122f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801232:	01 d0                	add    %edx,%eax
  801234:	8a 00                	mov    (%eax),%al
  801236:	3c 40                	cmp    $0x40,%al
  801238:	7e 25                	jle    80125f <str2lower+0x5c>
  80123a:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80123d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801240:	01 d0                	add    %edx,%eax
  801242:	8a 00                	mov    (%eax),%al
  801244:	3c 5a                	cmp    $0x5a,%al
  801246:	7f 17                	jg     80125f <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801248:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80124b:	8b 45 08             	mov    0x8(%ebp),%eax
  80124e:	01 d0                	add    %edx,%eax
  801250:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801253:	8b 55 08             	mov    0x8(%ebp),%edx
  801256:	01 ca                	add    %ecx,%edx
  801258:	8a 12                	mov    (%edx),%dl
  80125a:	83 c2 20             	add    $0x20,%edx
  80125d:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  80125f:	ff 45 fc             	incl   -0x4(%ebp)
  801262:	ff 75 0c             	pushl  0xc(%ebp)
  801265:	e8 01 f8 ff ff       	call   800a6b <strlen>
  80126a:	83 c4 04             	add    $0x4,%esp
  80126d:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801270:	7f a6                	jg     801218 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801272:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801275:	c9                   	leave  
  801276:	c3                   	ret    

00801277 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801277:	55                   	push   %ebp
  801278:	89 e5                	mov    %esp,%ebp
  80127a:	57                   	push   %edi
  80127b:	56                   	push   %esi
  80127c:	53                   	push   %ebx
  80127d:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801280:	8b 45 08             	mov    0x8(%ebp),%eax
  801283:	8b 55 0c             	mov    0xc(%ebp),%edx
  801286:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801289:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80128c:	8b 7d 18             	mov    0x18(%ebp),%edi
  80128f:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801292:	cd 30                	int    $0x30
  801294:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801297:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80129a:	83 c4 10             	add    $0x10,%esp
  80129d:	5b                   	pop    %ebx
  80129e:	5e                   	pop    %esi
  80129f:	5f                   	pop    %edi
  8012a0:	5d                   	pop    %ebp
  8012a1:	c3                   	ret    

008012a2 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  8012a2:	55                   	push   %ebp
  8012a3:	89 e5                	mov    %esp,%ebp
  8012a5:	83 ec 04             	sub    $0x4,%esp
  8012a8:	8b 45 10             	mov    0x10(%ebp),%eax
  8012ab:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  8012ae:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8012b1:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8012b5:	8b 45 08             	mov    0x8(%ebp),%eax
  8012b8:	6a 00                	push   $0x0
  8012ba:	51                   	push   %ecx
  8012bb:	52                   	push   %edx
  8012bc:	ff 75 0c             	pushl  0xc(%ebp)
  8012bf:	50                   	push   %eax
  8012c0:	6a 00                	push   $0x0
  8012c2:	e8 b0 ff ff ff       	call   801277 <syscall>
  8012c7:	83 c4 18             	add    $0x18,%esp
}
  8012ca:	90                   	nop
  8012cb:	c9                   	leave  
  8012cc:	c3                   	ret    

008012cd <sys_cgetc>:

int
sys_cgetc(void)
{
  8012cd:	55                   	push   %ebp
  8012ce:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8012d0:	6a 00                	push   $0x0
  8012d2:	6a 00                	push   $0x0
  8012d4:	6a 00                	push   $0x0
  8012d6:	6a 00                	push   $0x0
  8012d8:	6a 00                	push   $0x0
  8012da:	6a 02                	push   $0x2
  8012dc:	e8 96 ff ff ff       	call   801277 <syscall>
  8012e1:	83 c4 18             	add    $0x18,%esp
}
  8012e4:	c9                   	leave  
  8012e5:	c3                   	ret    

008012e6 <sys_lock_cons>:

void sys_lock_cons(void)
{
  8012e6:	55                   	push   %ebp
  8012e7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  8012e9:	6a 00                	push   $0x0
  8012eb:	6a 00                	push   $0x0
  8012ed:	6a 00                	push   $0x0
  8012ef:	6a 00                	push   $0x0
  8012f1:	6a 00                	push   $0x0
  8012f3:	6a 03                	push   $0x3
  8012f5:	e8 7d ff ff ff       	call   801277 <syscall>
  8012fa:	83 c4 18             	add    $0x18,%esp
}
  8012fd:	90                   	nop
  8012fe:	c9                   	leave  
  8012ff:	c3                   	ret    

00801300 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801300:	55                   	push   %ebp
  801301:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801303:	6a 00                	push   $0x0
  801305:	6a 00                	push   $0x0
  801307:	6a 00                	push   $0x0
  801309:	6a 00                	push   $0x0
  80130b:	6a 00                	push   $0x0
  80130d:	6a 04                	push   $0x4
  80130f:	e8 63 ff ff ff       	call   801277 <syscall>
  801314:	83 c4 18             	add    $0x18,%esp
}
  801317:	90                   	nop
  801318:	c9                   	leave  
  801319:	c3                   	ret    

0080131a <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  80131a:	55                   	push   %ebp
  80131b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  80131d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801320:	8b 45 08             	mov    0x8(%ebp),%eax
  801323:	6a 00                	push   $0x0
  801325:	6a 00                	push   $0x0
  801327:	6a 00                	push   $0x0
  801329:	52                   	push   %edx
  80132a:	50                   	push   %eax
  80132b:	6a 08                	push   $0x8
  80132d:	e8 45 ff ff ff       	call   801277 <syscall>
  801332:	83 c4 18             	add    $0x18,%esp
}
  801335:	c9                   	leave  
  801336:	c3                   	ret    

00801337 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801337:	55                   	push   %ebp
  801338:	89 e5                	mov    %esp,%ebp
  80133a:	56                   	push   %esi
  80133b:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  80133c:	8b 75 18             	mov    0x18(%ebp),%esi
  80133f:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801342:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801345:	8b 55 0c             	mov    0xc(%ebp),%edx
  801348:	8b 45 08             	mov    0x8(%ebp),%eax
  80134b:	56                   	push   %esi
  80134c:	53                   	push   %ebx
  80134d:	51                   	push   %ecx
  80134e:	52                   	push   %edx
  80134f:	50                   	push   %eax
  801350:	6a 09                	push   $0x9
  801352:	e8 20 ff ff ff       	call   801277 <syscall>
  801357:	83 c4 18             	add    $0x18,%esp
}
  80135a:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80135d:	5b                   	pop    %ebx
  80135e:	5e                   	pop    %esi
  80135f:	5d                   	pop    %ebp
  801360:	c3                   	ret    

00801361 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801361:	55                   	push   %ebp
  801362:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801364:	6a 00                	push   $0x0
  801366:	6a 00                	push   $0x0
  801368:	6a 00                	push   $0x0
  80136a:	6a 00                	push   $0x0
  80136c:	ff 75 08             	pushl  0x8(%ebp)
  80136f:	6a 0a                	push   $0xa
  801371:	e8 01 ff ff ff       	call   801277 <syscall>
  801376:	83 c4 18             	add    $0x18,%esp
}
  801379:	c9                   	leave  
  80137a:	c3                   	ret    

0080137b <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  80137b:	55                   	push   %ebp
  80137c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  80137e:	6a 00                	push   $0x0
  801380:	6a 00                	push   $0x0
  801382:	6a 00                	push   $0x0
  801384:	ff 75 0c             	pushl  0xc(%ebp)
  801387:	ff 75 08             	pushl  0x8(%ebp)
  80138a:	6a 0b                	push   $0xb
  80138c:	e8 e6 fe ff ff       	call   801277 <syscall>
  801391:	83 c4 18             	add    $0x18,%esp
}
  801394:	c9                   	leave  
  801395:	c3                   	ret    

00801396 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801396:	55                   	push   %ebp
  801397:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801399:	6a 00                	push   $0x0
  80139b:	6a 00                	push   $0x0
  80139d:	6a 00                	push   $0x0
  80139f:	6a 00                	push   $0x0
  8013a1:	6a 00                	push   $0x0
  8013a3:	6a 0c                	push   $0xc
  8013a5:	e8 cd fe ff ff       	call   801277 <syscall>
  8013aa:	83 c4 18             	add    $0x18,%esp
}
  8013ad:	c9                   	leave  
  8013ae:	c3                   	ret    

008013af <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8013af:	55                   	push   %ebp
  8013b0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8013b2:	6a 00                	push   $0x0
  8013b4:	6a 00                	push   $0x0
  8013b6:	6a 00                	push   $0x0
  8013b8:	6a 00                	push   $0x0
  8013ba:	6a 00                	push   $0x0
  8013bc:	6a 0d                	push   $0xd
  8013be:	e8 b4 fe ff ff       	call   801277 <syscall>
  8013c3:	83 c4 18             	add    $0x18,%esp
}
  8013c6:	c9                   	leave  
  8013c7:	c3                   	ret    

008013c8 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  8013c8:	55                   	push   %ebp
  8013c9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  8013cb:	6a 00                	push   $0x0
  8013cd:	6a 00                	push   $0x0
  8013cf:	6a 00                	push   $0x0
  8013d1:	6a 00                	push   $0x0
  8013d3:	6a 00                	push   $0x0
  8013d5:	6a 0e                	push   $0xe
  8013d7:	e8 9b fe ff ff       	call   801277 <syscall>
  8013dc:	83 c4 18             	add    $0x18,%esp
}
  8013df:	c9                   	leave  
  8013e0:	c3                   	ret    

008013e1 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8013e1:	55                   	push   %ebp
  8013e2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  8013e4:	6a 00                	push   $0x0
  8013e6:	6a 00                	push   $0x0
  8013e8:	6a 00                	push   $0x0
  8013ea:	6a 00                	push   $0x0
  8013ec:	6a 00                	push   $0x0
  8013ee:	6a 0f                	push   $0xf
  8013f0:	e8 82 fe ff ff       	call   801277 <syscall>
  8013f5:	83 c4 18             	add    $0x18,%esp
}
  8013f8:	c9                   	leave  
  8013f9:	c3                   	ret    

008013fa <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8013fa:	55                   	push   %ebp
  8013fb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8013fd:	6a 00                	push   $0x0
  8013ff:	6a 00                	push   $0x0
  801401:	6a 00                	push   $0x0
  801403:	6a 00                	push   $0x0
  801405:	ff 75 08             	pushl  0x8(%ebp)
  801408:	6a 10                	push   $0x10
  80140a:	e8 68 fe ff ff       	call   801277 <syscall>
  80140f:	83 c4 18             	add    $0x18,%esp
}
  801412:	c9                   	leave  
  801413:	c3                   	ret    

00801414 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801414:	55                   	push   %ebp
  801415:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801417:	6a 00                	push   $0x0
  801419:	6a 00                	push   $0x0
  80141b:	6a 00                	push   $0x0
  80141d:	6a 00                	push   $0x0
  80141f:	6a 00                	push   $0x0
  801421:	6a 11                	push   $0x11
  801423:	e8 4f fe ff ff       	call   801277 <syscall>
  801428:	83 c4 18             	add    $0x18,%esp
}
  80142b:	90                   	nop
  80142c:	c9                   	leave  
  80142d:	c3                   	ret    

0080142e <sys_cputc>:

void
sys_cputc(const char c)
{
  80142e:	55                   	push   %ebp
  80142f:	89 e5                	mov    %esp,%ebp
  801431:	83 ec 04             	sub    $0x4,%esp
  801434:	8b 45 08             	mov    0x8(%ebp),%eax
  801437:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  80143a:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80143e:	6a 00                	push   $0x0
  801440:	6a 00                	push   $0x0
  801442:	6a 00                	push   $0x0
  801444:	6a 00                	push   $0x0
  801446:	50                   	push   %eax
  801447:	6a 01                	push   $0x1
  801449:	e8 29 fe ff ff       	call   801277 <syscall>
  80144e:	83 c4 18             	add    $0x18,%esp
}
  801451:	90                   	nop
  801452:	c9                   	leave  
  801453:	c3                   	ret    

00801454 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801454:	55                   	push   %ebp
  801455:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801457:	6a 00                	push   $0x0
  801459:	6a 00                	push   $0x0
  80145b:	6a 00                	push   $0x0
  80145d:	6a 00                	push   $0x0
  80145f:	6a 00                	push   $0x0
  801461:	6a 14                	push   $0x14
  801463:	e8 0f fe ff ff       	call   801277 <syscall>
  801468:	83 c4 18             	add    $0x18,%esp
}
  80146b:	90                   	nop
  80146c:	c9                   	leave  
  80146d:	c3                   	ret    

0080146e <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  80146e:	55                   	push   %ebp
  80146f:	89 e5                	mov    %esp,%ebp
  801471:	83 ec 04             	sub    $0x4,%esp
  801474:	8b 45 10             	mov    0x10(%ebp),%eax
  801477:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  80147a:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80147d:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801481:	8b 45 08             	mov    0x8(%ebp),%eax
  801484:	6a 00                	push   $0x0
  801486:	51                   	push   %ecx
  801487:	52                   	push   %edx
  801488:	ff 75 0c             	pushl  0xc(%ebp)
  80148b:	50                   	push   %eax
  80148c:	6a 15                	push   $0x15
  80148e:	e8 e4 fd ff ff       	call   801277 <syscall>
  801493:	83 c4 18             	add    $0x18,%esp
}
  801496:	c9                   	leave  
  801497:	c3                   	ret    

00801498 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801498:	55                   	push   %ebp
  801499:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  80149b:	8b 55 10             	mov    0x10(%ebp),%edx
  80149e:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014a1:	6a 00                	push   $0x0
  8014a3:	6a 00                	push   $0x0
  8014a5:	52                   	push   %edx
  8014a6:	50                   	push   %eax
  8014a7:	ff 75 08             	pushl  0x8(%ebp)
  8014aa:	6a 16                	push   $0x16
  8014ac:	e8 c6 fd ff ff       	call   801277 <syscall>
  8014b1:	83 c4 18             	add    $0x18,%esp
}
  8014b4:	c9                   	leave  
  8014b5:	c3                   	ret    

008014b6 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8014b6:	55                   	push   %ebp
  8014b7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8014b9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8014bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8014bf:	6a 00                	push   $0x0
  8014c1:	6a 00                	push   $0x0
  8014c3:	6a 00                	push   $0x0
  8014c5:	52                   	push   %edx
  8014c6:	50                   	push   %eax
  8014c7:	6a 17                	push   $0x17
  8014c9:	e8 a9 fd ff ff       	call   801277 <syscall>
  8014ce:	83 c4 18             	add    $0x18,%esp
}
  8014d1:	c9                   	leave  
  8014d2:	c3                   	ret    

008014d3 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  8014d3:	55                   	push   %ebp
  8014d4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8014d6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8014d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8014dc:	6a 00                	push   $0x0
  8014de:	6a 00                	push   $0x0
  8014e0:	6a 00                	push   $0x0
  8014e2:	52                   	push   %edx
  8014e3:	50                   	push   %eax
  8014e4:	6a 18                	push   $0x18
  8014e6:	e8 8c fd ff ff       	call   801277 <syscall>
  8014eb:	83 c4 18             	add    $0x18,%esp
}
  8014ee:	c9                   	leave  
  8014ef:	c3                   	ret    

008014f0 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8014f0:	55                   	push   %ebp
  8014f1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8014f3:	8b 45 08             	mov    0x8(%ebp),%eax
  8014f6:	6a 00                	push   $0x0
  8014f8:	ff 75 14             	pushl  0x14(%ebp)
  8014fb:	ff 75 10             	pushl  0x10(%ebp)
  8014fe:	ff 75 0c             	pushl  0xc(%ebp)
  801501:	50                   	push   %eax
  801502:	6a 19                	push   $0x19
  801504:	e8 6e fd ff ff       	call   801277 <syscall>
  801509:	83 c4 18             	add    $0x18,%esp
}
  80150c:	c9                   	leave  
  80150d:	c3                   	ret    

0080150e <sys_run_env>:

void sys_run_env(int32 envId)
{
  80150e:	55                   	push   %ebp
  80150f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801511:	8b 45 08             	mov    0x8(%ebp),%eax
  801514:	6a 00                	push   $0x0
  801516:	6a 00                	push   $0x0
  801518:	6a 00                	push   $0x0
  80151a:	6a 00                	push   $0x0
  80151c:	50                   	push   %eax
  80151d:	6a 1a                	push   $0x1a
  80151f:	e8 53 fd ff ff       	call   801277 <syscall>
  801524:	83 c4 18             	add    $0x18,%esp
}
  801527:	90                   	nop
  801528:	c9                   	leave  
  801529:	c3                   	ret    

0080152a <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  80152a:	55                   	push   %ebp
  80152b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  80152d:	8b 45 08             	mov    0x8(%ebp),%eax
  801530:	6a 00                	push   $0x0
  801532:	6a 00                	push   $0x0
  801534:	6a 00                	push   $0x0
  801536:	6a 00                	push   $0x0
  801538:	50                   	push   %eax
  801539:	6a 1b                	push   $0x1b
  80153b:	e8 37 fd ff ff       	call   801277 <syscall>
  801540:	83 c4 18             	add    $0x18,%esp
}
  801543:	c9                   	leave  
  801544:	c3                   	ret    

00801545 <sys_getenvid>:

int32 sys_getenvid(void)
{
  801545:	55                   	push   %ebp
  801546:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  801548:	6a 00                	push   $0x0
  80154a:	6a 00                	push   $0x0
  80154c:	6a 00                	push   $0x0
  80154e:	6a 00                	push   $0x0
  801550:	6a 00                	push   $0x0
  801552:	6a 05                	push   $0x5
  801554:	e8 1e fd ff ff       	call   801277 <syscall>
  801559:	83 c4 18             	add    $0x18,%esp
}
  80155c:	c9                   	leave  
  80155d:	c3                   	ret    

0080155e <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  80155e:	55                   	push   %ebp
  80155f:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801561:	6a 00                	push   $0x0
  801563:	6a 00                	push   $0x0
  801565:	6a 00                	push   $0x0
  801567:	6a 00                	push   $0x0
  801569:	6a 00                	push   $0x0
  80156b:	6a 06                	push   $0x6
  80156d:	e8 05 fd ff ff       	call   801277 <syscall>
  801572:	83 c4 18             	add    $0x18,%esp
}
  801575:	c9                   	leave  
  801576:	c3                   	ret    

00801577 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801577:	55                   	push   %ebp
  801578:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  80157a:	6a 00                	push   $0x0
  80157c:	6a 00                	push   $0x0
  80157e:	6a 00                	push   $0x0
  801580:	6a 00                	push   $0x0
  801582:	6a 00                	push   $0x0
  801584:	6a 07                	push   $0x7
  801586:	e8 ec fc ff ff       	call   801277 <syscall>
  80158b:	83 c4 18             	add    $0x18,%esp
}
  80158e:	c9                   	leave  
  80158f:	c3                   	ret    

00801590 <sys_exit_env>:


void sys_exit_env(void)
{
  801590:	55                   	push   %ebp
  801591:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801593:	6a 00                	push   $0x0
  801595:	6a 00                	push   $0x0
  801597:	6a 00                	push   $0x0
  801599:	6a 00                	push   $0x0
  80159b:	6a 00                	push   $0x0
  80159d:	6a 1c                	push   $0x1c
  80159f:	e8 d3 fc ff ff       	call   801277 <syscall>
  8015a4:	83 c4 18             	add    $0x18,%esp
}
  8015a7:	90                   	nop
  8015a8:	c9                   	leave  
  8015a9:	c3                   	ret    

008015aa <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8015aa:	55                   	push   %ebp
  8015ab:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8015ad:	6a 00                	push   $0x0
  8015af:	6a 00                	push   $0x0
  8015b1:	ff 75 10             	pushl  0x10(%ebp)
  8015b4:	ff 75 0c             	pushl  0xc(%ebp)
  8015b7:	ff 75 08             	pushl  0x8(%ebp)
  8015ba:	6a 13                	push   $0x13
  8015bc:	e8 b6 fc ff ff       	call   801277 <syscall>
  8015c1:	83 c4 18             	add    $0x18,%esp
	return ;
  8015c4:	90                   	nop
}
  8015c5:	c9                   	leave  
  8015c6:	c3                   	ret    

008015c7 <sys_rcr2>:
uint32 sys_rcr2()
{
  8015c7:	55                   	push   %ebp
  8015c8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8015ca:	6a 00                	push   $0x0
  8015cc:	6a 00                	push   $0x0
  8015ce:	6a 00                	push   $0x0
  8015d0:	6a 00                	push   $0x0
  8015d2:	6a 00                	push   $0x0
  8015d4:	6a 1e                	push   $0x1e
  8015d6:	e8 9c fc ff ff       	call   801277 <syscall>
  8015db:	83 c4 18             	add    $0x18,%esp
}
  8015de:	c9                   	leave  
  8015df:	c3                   	ret    

008015e0 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8015e0:	55                   	push   %ebp
  8015e1:	89 e5                	mov    %esp,%ebp
  8015e3:	83 ec 04             	sub    $0x4,%esp
  8015e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8015e9:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8015ec:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8015f0:	6a 00                	push   $0x0
  8015f2:	6a 00                	push   $0x0
  8015f4:	6a 00                	push   $0x0
  8015f6:	6a 00                	push   $0x0
  8015f8:	50                   	push   %eax
  8015f9:	6a 1f                	push   $0x1f
  8015fb:	e8 77 fc ff ff       	call   801277 <syscall>
  801600:	83 c4 18             	add    $0x18,%esp
	return ;
  801603:	90                   	nop
}
  801604:	c9                   	leave  
  801605:	c3                   	ret    

00801606 <rsttst>:
void rsttst()
{
  801606:	55                   	push   %ebp
  801607:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801609:	6a 00                	push   $0x0
  80160b:	6a 00                	push   $0x0
  80160d:	6a 00                	push   $0x0
  80160f:	6a 00                	push   $0x0
  801611:	6a 00                	push   $0x0
  801613:	6a 21                	push   $0x21
  801615:	e8 5d fc ff ff       	call   801277 <syscall>
  80161a:	83 c4 18             	add    $0x18,%esp
	return ;
  80161d:	90                   	nop
}
  80161e:	c9                   	leave  
  80161f:	c3                   	ret    

00801620 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801620:	55                   	push   %ebp
  801621:	89 e5                	mov    %esp,%ebp
  801623:	83 ec 04             	sub    $0x4,%esp
  801626:	8b 45 14             	mov    0x14(%ebp),%eax
  801629:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  80162c:	8b 55 18             	mov    0x18(%ebp),%edx
  80162f:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801633:	52                   	push   %edx
  801634:	50                   	push   %eax
  801635:	ff 75 10             	pushl  0x10(%ebp)
  801638:	ff 75 0c             	pushl  0xc(%ebp)
  80163b:	ff 75 08             	pushl  0x8(%ebp)
  80163e:	6a 20                	push   $0x20
  801640:	e8 32 fc ff ff       	call   801277 <syscall>
  801645:	83 c4 18             	add    $0x18,%esp
	return ;
  801648:	90                   	nop
}
  801649:	c9                   	leave  
  80164a:	c3                   	ret    

0080164b <chktst>:
void chktst(uint32 n)
{
  80164b:	55                   	push   %ebp
  80164c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  80164e:	6a 00                	push   $0x0
  801650:	6a 00                	push   $0x0
  801652:	6a 00                	push   $0x0
  801654:	6a 00                	push   $0x0
  801656:	ff 75 08             	pushl  0x8(%ebp)
  801659:	6a 22                	push   $0x22
  80165b:	e8 17 fc ff ff       	call   801277 <syscall>
  801660:	83 c4 18             	add    $0x18,%esp
	return ;
  801663:	90                   	nop
}
  801664:	c9                   	leave  
  801665:	c3                   	ret    

00801666 <inctst>:

void inctst()
{
  801666:	55                   	push   %ebp
  801667:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801669:	6a 00                	push   $0x0
  80166b:	6a 00                	push   $0x0
  80166d:	6a 00                	push   $0x0
  80166f:	6a 00                	push   $0x0
  801671:	6a 00                	push   $0x0
  801673:	6a 23                	push   $0x23
  801675:	e8 fd fb ff ff       	call   801277 <syscall>
  80167a:	83 c4 18             	add    $0x18,%esp
	return ;
  80167d:	90                   	nop
}
  80167e:	c9                   	leave  
  80167f:	c3                   	ret    

00801680 <gettst>:
uint32 gettst()
{
  801680:	55                   	push   %ebp
  801681:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801683:	6a 00                	push   $0x0
  801685:	6a 00                	push   $0x0
  801687:	6a 00                	push   $0x0
  801689:	6a 00                	push   $0x0
  80168b:	6a 00                	push   $0x0
  80168d:	6a 24                	push   $0x24
  80168f:	e8 e3 fb ff ff       	call   801277 <syscall>
  801694:	83 c4 18             	add    $0x18,%esp
}
  801697:	c9                   	leave  
  801698:	c3                   	ret    

00801699 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801699:	55                   	push   %ebp
  80169a:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  80169c:	6a 00                	push   $0x0
  80169e:	6a 00                	push   $0x0
  8016a0:	6a 00                	push   $0x0
  8016a2:	6a 00                	push   $0x0
  8016a4:	6a 00                	push   $0x0
  8016a6:	6a 25                	push   $0x25
  8016a8:	e8 ca fb ff ff       	call   801277 <syscall>
  8016ad:	83 c4 18             	add    $0x18,%esp
  8016b0:	a3 38 69 99 00       	mov    %eax,0x996938
	return uheapPlaceStrategy ;
  8016b5:	a1 38 69 99 00       	mov    0x996938,%eax
}
  8016ba:	c9                   	leave  
  8016bb:	c3                   	ret    

008016bc <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  8016bc:	55                   	push   %ebp
  8016bd:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8016bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8016c2:	a3 38 69 99 00       	mov    %eax,0x996938
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8016c7:	6a 00                	push   $0x0
  8016c9:	6a 00                	push   $0x0
  8016cb:	6a 00                	push   $0x0
  8016cd:	6a 00                	push   $0x0
  8016cf:	ff 75 08             	pushl  0x8(%ebp)
  8016d2:	6a 26                	push   $0x26
  8016d4:	e8 9e fb ff ff       	call   801277 <syscall>
  8016d9:	83 c4 18             	add    $0x18,%esp
	return ;
  8016dc:	90                   	nop
}
  8016dd:	c9                   	leave  
  8016de:	c3                   	ret    

008016df <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8016df:	55                   	push   %ebp
  8016e0:	89 e5                	mov    %esp,%ebp
  8016e2:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8016e3:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8016e6:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8016e9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016ec:	8b 45 08             	mov    0x8(%ebp),%eax
  8016ef:	6a 00                	push   $0x0
  8016f1:	53                   	push   %ebx
  8016f2:	51                   	push   %ecx
  8016f3:	52                   	push   %edx
  8016f4:	50                   	push   %eax
  8016f5:	6a 27                	push   $0x27
  8016f7:	e8 7b fb ff ff       	call   801277 <syscall>
  8016fc:	83 c4 18             	add    $0x18,%esp
}
  8016ff:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801702:	c9                   	leave  
  801703:	c3                   	ret    

00801704 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801704:	55                   	push   %ebp
  801705:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801707:	8b 55 0c             	mov    0xc(%ebp),%edx
  80170a:	8b 45 08             	mov    0x8(%ebp),%eax
  80170d:	6a 00                	push   $0x0
  80170f:	6a 00                	push   $0x0
  801711:	6a 00                	push   $0x0
  801713:	52                   	push   %edx
  801714:	50                   	push   %eax
  801715:	6a 28                	push   $0x28
  801717:	e8 5b fb ff ff       	call   801277 <syscall>
  80171c:	83 c4 18             	add    $0x18,%esp
}
  80171f:	c9                   	leave  
  801720:	c3                   	ret    

00801721 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801721:	55                   	push   %ebp
  801722:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801724:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801727:	8b 55 0c             	mov    0xc(%ebp),%edx
  80172a:	8b 45 08             	mov    0x8(%ebp),%eax
  80172d:	6a 00                	push   $0x0
  80172f:	51                   	push   %ecx
  801730:	ff 75 10             	pushl  0x10(%ebp)
  801733:	52                   	push   %edx
  801734:	50                   	push   %eax
  801735:	6a 29                	push   $0x29
  801737:	e8 3b fb ff ff       	call   801277 <syscall>
  80173c:	83 c4 18             	add    $0x18,%esp
}
  80173f:	c9                   	leave  
  801740:	c3                   	ret    

00801741 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801741:	55                   	push   %ebp
  801742:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801744:	6a 00                	push   $0x0
  801746:	6a 00                	push   $0x0
  801748:	ff 75 10             	pushl  0x10(%ebp)
  80174b:	ff 75 0c             	pushl  0xc(%ebp)
  80174e:	ff 75 08             	pushl  0x8(%ebp)
  801751:	6a 12                	push   $0x12
  801753:	e8 1f fb ff ff       	call   801277 <syscall>
  801758:	83 c4 18             	add    $0x18,%esp
	return ;
  80175b:	90                   	nop
}
  80175c:	c9                   	leave  
  80175d:	c3                   	ret    

0080175e <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  80175e:	55                   	push   %ebp
  80175f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801761:	8b 55 0c             	mov    0xc(%ebp),%edx
  801764:	8b 45 08             	mov    0x8(%ebp),%eax
  801767:	6a 00                	push   $0x0
  801769:	6a 00                	push   $0x0
  80176b:	6a 00                	push   $0x0
  80176d:	52                   	push   %edx
  80176e:	50                   	push   %eax
  80176f:	6a 2a                	push   $0x2a
  801771:	e8 01 fb ff ff       	call   801277 <syscall>
  801776:	83 c4 18             	add    $0x18,%esp
	return;
  801779:	90                   	nop
}
  80177a:	c9                   	leave  
  80177b:	c3                   	ret    

0080177c <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  80177c:	55                   	push   %ebp
  80177d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  80177f:	6a 00                	push   $0x0
  801781:	6a 00                	push   $0x0
  801783:	6a 00                	push   $0x0
  801785:	6a 00                	push   $0x0
  801787:	6a 00                	push   $0x0
  801789:	6a 2b                	push   $0x2b
  80178b:	e8 e7 fa ff ff       	call   801277 <syscall>
  801790:	83 c4 18             	add    $0x18,%esp
}
  801793:	c9                   	leave  
  801794:	c3                   	ret    

00801795 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801795:	55                   	push   %ebp
  801796:	89 e5                	mov    %esp,%ebp
  801798:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  80179b:	83 ec 04             	sub    $0x4,%esp
  80179e:	68 28 22 80 00       	push   $0x802228
  8017a3:	68 0a 01 00 00       	push   $0x10a
  8017a8:	68 38 22 80 00       	push   $0x802238
  8017ad:	e8 38 00 00 00       	call   8017ea <_panic>

008017b2 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  8017b2:	55                   	push   %ebp
  8017b3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  8017b5:	6a 00                	push   $0x0
  8017b7:	6a 00                	push   $0x0
  8017b9:	6a 00                	push   $0x0
  8017bb:	ff 75 0c             	pushl  0xc(%ebp)
  8017be:	ff 75 08             	pushl  0x8(%ebp)
  8017c1:	6a 33                	push   $0x33
  8017c3:	e8 af fa ff ff       	call   801277 <syscall>
  8017c8:	83 c4 18             	add    $0x18,%esp
	return;
  8017cb:	90                   	nop
}
  8017cc:	c9                   	leave  
  8017cd:	c3                   	ret    

008017ce <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  8017ce:	55                   	push   %ebp
  8017cf:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  8017d1:	6a 00                	push   $0x0
  8017d3:	6a 00                	push   $0x0
  8017d5:	6a 00                	push   $0x0
  8017d7:	ff 75 0c             	pushl  0xc(%ebp)
  8017da:	ff 75 08             	pushl  0x8(%ebp)
  8017dd:	6a 34                	push   $0x34
  8017df:	e8 93 fa ff ff       	call   801277 <syscall>
  8017e4:	83 c4 18             	add    $0x18,%esp
	return ;
  8017e7:	90                   	nop
}
  8017e8:	c9                   	leave  
  8017e9:	c3                   	ret    

008017ea <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  8017ea:	55                   	push   %ebp
  8017eb:	89 e5                	mov    %esp,%ebp
  8017ed:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  8017f0:	8d 45 10             	lea    0x10(%ebp),%eax
  8017f3:	83 c0 04             	add    $0x4,%eax
  8017f6:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8017f9:	a1 2c 6a a1 00       	mov    0xa16a2c,%eax
  8017fe:	85 c0                	test   %eax,%eax
  801800:	74 16                	je     801818 <_panic+0x2e>
		cprintf("%s: ", argv0);
  801802:	a1 2c 6a a1 00       	mov    0xa16a2c,%eax
  801807:	83 ec 08             	sub    $0x8,%esp
  80180a:	50                   	push   %eax
  80180b:	68 48 22 80 00       	push   $0x802248
  801810:	e8 7d eb ff ff       	call   800392 <cprintf>
  801815:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  801818:	a1 04 30 80 00       	mov    0x803004,%eax
  80181d:	83 ec 0c             	sub    $0xc,%esp
  801820:	ff 75 0c             	pushl  0xc(%ebp)
  801823:	ff 75 08             	pushl  0x8(%ebp)
  801826:	50                   	push   %eax
  801827:	68 50 22 80 00       	push   $0x802250
  80182c:	6a 74                	push   $0x74
  80182e:	e8 8c eb ff ff       	call   8003bf <cprintf_colored>
  801833:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  801836:	8b 45 10             	mov    0x10(%ebp),%eax
  801839:	83 ec 08             	sub    $0x8,%esp
  80183c:	ff 75 f4             	pushl  -0xc(%ebp)
  80183f:	50                   	push   %eax
  801840:	e8 de ea ff ff       	call   800323 <vcprintf>
  801845:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  801848:	83 ec 08             	sub    $0x8,%esp
  80184b:	6a 00                	push   $0x0
  80184d:	68 78 22 80 00       	push   $0x802278
  801852:	e8 cc ea ff ff       	call   800323 <vcprintf>
  801857:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  80185a:	e8 45 ea ff ff       	call   8002a4 <exit>

	// should not return here
	while (1) ;
  80185f:	eb fe                	jmp    80185f <_panic+0x75>

00801861 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  801861:	55                   	push   %ebp
  801862:	89 e5                	mov    %esp,%ebp
  801864:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  801867:	a1 20 30 80 00       	mov    0x803020,%eax
  80186c:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801872:	8b 45 0c             	mov    0xc(%ebp),%eax
  801875:	39 c2                	cmp    %eax,%edx
  801877:	74 14                	je     80188d <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  801879:	83 ec 04             	sub    $0x4,%esp
  80187c:	68 7c 22 80 00       	push   $0x80227c
  801881:	6a 26                	push   $0x26
  801883:	68 c8 22 80 00       	push   $0x8022c8
  801888:	e8 5d ff ff ff       	call   8017ea <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  80188d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  801894:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80189b:	e9 c5 00 00 00       	jmp    801965 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  8018a0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018a3:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8018aa:	8b 45 08             	mov    0x8(%ebp),%eax
  8018ad:	01 d0                	add    %edx,%eax
  8018af:	8b 00                	mov    (%eax),%eax
  8018b1:	85 c0                	test   %eax,%eax
  8018b3:	75 08                	jne    8018bd <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  8018b5:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  8018b8:	e9 a5 00 00 00       	jmp    801962 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  8018bd:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8018c4:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8018cb:	eb 69                	jmp    801936 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  8018cd:	a1 20 30 80 00       	mov    0x803020,%eax
  8018d2:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8018d8:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8018db:	89 d0                	mov    %edx,%eax
  8018dd:	01 c0                	add    %eax,%eax
  8018df:	01 d0                	add    %edx,%eax
  8018e1:	c1 e0 03             	shl    $0x3,%eax
  8018e4:	01 c8                	add    %ecx,%eax
  8018e6:	8a 40 04             	mov    0x4(%eax),%al
  8018e9:	84 c0                	test   %al,%al
  8018eb:	75 46                	jne    801933 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8018ed:	a1 20 30 80 00       	mov    0x803020,%eax
  8018f2:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8018f8:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8018fb:	89 d0                	mov    %edx,%eax
  8018fd:	01 c0                	add    %eax,%eax
  8018ff:	01 d0                	add    %edx,%eax
  801901:	c1 e0 03             	shl    $0x3,%eax
  801904:	01 c8                	add    %ecx,%eax
  801906:	8b 00                	mov    (%eax),%eax
  801908:	89 45 dc             	mov    %eax,-0x24(%ebp)
  80190b:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80190e:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801913:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  801915:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801918:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80191f:	8b 45 08             	mov    0x8(%ebp),%eax
  801922:	01 c8                	add    %ecx,%eax
  801924:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801926:	39 c2                	cmp    %eax,%edx
  801928:	75 09                	jne    801933 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  80192a:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  801931:	eb 15                	jmp    801948 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801933:	ff 45 e8             	incl   -0x18(%ebp)
  801936:	a1 20 30 80 00       	mov    0x803020,%eax
  80193b:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801941:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801944:	39 c2                	cmp    %eax,%edx
  801946:	77 85                	ja     8018cd <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  801948:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80194c:	75 14                	jne    801962 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  80194e:	83 ec 04             	sub    $0x4,%esp
  801951:	68 d4 22 80 00       	push   $0x8022d4
  801956:	6a 3a                	push   $0x3a
  801958:	68 c8 22 80 00       	push   $0x8022c8
  80195d:	e8 88 fe ff ff       	call   8017ea <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  801962:	ff 45 f0             	incl   -0x10(%ebp)
  801965:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801968:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80196b:	0f 8c 2f ff ff ff    	jl     8018a0 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  801971:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801978:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  80197f:	eb 26                	jmp    8019a7 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  801981:	a1 20 30 80 00       	mov    0x803020,%eax
  801986:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  80198c:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80198f:	89 d0                	mov    %edx,%eax
  801991:	01 c0                	add    %eax,%eax
  801993:	01 d0                	add    %edx,%eax
  801995:	c1 e0 03             	shl    $0x3,%eax
  801998:	01 c8                	add    %ecx,%eax
  80199a:	8a 40 04             	mov    0x4(%eax),%al
  80199d:	3c 01                	cmp    $0x1,%al
  80199f:	75 03                	jne    8019a4 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  8019a1:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8019a4:	ff 45 e0             	incl   -0x20(%ebp)
  8019a7:	a1 20 30 80 00       	mov    0x803020,%eax
  8019ac:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8019b2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8019b5:	39 c2                	cmp    %eax,%edx
  8019b7:	77 c8                	ja     801981 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  8019b9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8019bc:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8019bf:	74 14                	je     8019d5 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  8019c1:	83 ec 04             	sub    $0x4,%esp
  8019c4:	68 28 23 80 00       	push   $0x802328
  8019c9:	6a 44                	push   $0x44
  8019cb:	68 c8 22 80 00       	push   $0x8022c8
  8019d0:	e8 15 fe ff ff       	call   8017ea <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  8019d5:	90                   	nop
  8019d6:	c9                   	leave  
  8019d7:	c3                   	ret    

008019d8 <__udivdi3>:
  8019d8:	55                   	push   %ebp
  8019d9:	57                   	push   %edi
  8019da:	56                   	push   %esi
  8019db:	53                   	push   %ebx
  8019dc:	83 ec 1c             	sub    $0x1c,%esp
  8019df:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  8019e3:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  8019e7:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8019eb:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  8019ef:	89 ca                	mov    %ecx,%edx
  8019f1:	89 f8                	mov    %edi,%eax
  8019f3:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  8019f7:	85 f6                	test   %esi,%esi
  8019f9:	75 2d                	jne    801a28 <__udivdi3+0x50>
  8019fb:	39 cf                	cmp    %ecx,%edi
  8019fd:	77 65                	ja     801a64 <__udivdi3+0x8c>
  8019ff:	89 fd                	mov    %edi,%ebp
  801a01:	85 ff                	test   %edi,%edi
  801a03:	75 0b                	jne    801a10 <__udivdi3+0x38>
  801a05:	b8 01 00 00 00       	mov    $0x1,%eax
  801a0a:	31 d2                	xor    %edx,%edx
  801a0c:	f7 f7                	div    %edi
  801a0e:	89 c5                	mov    %eax,%ebp
  801a10:	31 d2                	xor    %edx,%edx
  801a12:	89 c8                	mov    %ecx,%eax
  801a14:	f7 f5                	div    %ebp
  801a16:	89 c1                	mov    %eax,%ecx
  801a18:	89 d8                	mov    %ebx,%eax
  801a1a:	f7 f5                	div    %ebp
  801a1c:	89 cf                	mov    %ecx,%edi
  801a1e:	89 fa                	mov    %edi,%edx
  801a20:	83 c4 1c             	add    $0x1c,%esp
  801a23:	5b                   	pop    %ebx
  801a24:	5e                   	pop    %esi
  801a25:	5f                   	pop    %edi
  801a26:	5d                   	pop    %ebp
  801a27:	c3                   	ret    
  801a28:	39 ce                	cmp    %ecx,%esi
  801a2a:	77 28                	ja     801a54 <__udivdi3+0x7c>
  801a2c:	0f bd fe             	bsr    %esi,%edi
  801a2f:	83 f7 1f             	xor    $0x1f,%edi
  801a32:	75 40                	jne    801a74 <__udivdi3+0x9c>
  801a34:	39 ce                	cmp    %ecx,%esi
  801a36:	72 0a                	jb     801a42 <__udivdi3+0x6a>
  801a38:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801a3c:	0f 87 9e 00 00 00    	ja     801ae0 <__udivdi3+0x108>
  801a42:	b8 01 00 00 00       	mov    $0x1,%eax
  801a47:	89 fa                	mov    %edi,%edx
  801a49:	83 c4 1c             	add    $0x1c,%esp
  801a4c:	5b                   	pop    %ebx
  801a4d:	5e                   	pop    %esi
  801a4e:	5f                   	pop    %edi
  801a4f:	5d                   	pop    %ebp
  801a50:	c3                   	ret    
  801a51:	8d 76 00             	lea    0x0(%esi),%esi
  801a54:	31 ff                	xor    %edi,%edi
  801a56:	31 c0                	xor    %eax,%eax
  801a58:	89 fa                	mov    %edi,%edx
  801a5a:	83 c4 1c             	add    $0x1c,%esp
  801a5d:	5b                   	pop    %ebx
  801a5e:	5e                   	pop    %esi
  801a5f:	5f                   	pop    %edi
  801a60:	5d                   	pop    %ebp
  801a61:	c3                   	ret    
  801a62:	66 90                	xchg   %ax,%ax
  801a64:	89 d8                	mov    %ebx,%eax
  801a66:	f7 f7                	div    %edi
  801a68:	31 ff                	xor    %edi,%edi
  801a6a:	89 fa                	mov    %edi,%edx
  801a6c:	83 c4 1c             	add    $0x1c,%esp
  801a6f:	5b                   	pop    %ebx
  801a70:	5e                   	pop    %esi
  801a71:	5f                   	pop    %edi
  801a72:	5d                   	pop    %ebp
  801a73:	c3                   	ret    
  801a74:	bd 20 00 00 00       	mov    $0x20,%ebp
  801a79:	89 eb                	mov    %ebp,%ebx
  801a7b:	29 fb                	sub    %edi,%ebx
  801a7d:	89 f9                	mov    %edi,%ecx
  801a7f:	d3 e6                	shl    %cl,%esi
  801a81:	89 c5                	mov    %eax,%ebp
  801a83:	88 d9                	mov    %bl,%cl
  801a85:	d3 ed                	shr    %cl,%ebp
  801a87:	89 e9                	mov    %ebp,%ecx
  801a89:	09 f1                	or     %esi,%ecx
  801a8b:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801a8f:	89 f9                	mov    %edi,%ecx
  801a91:	d3 e0                	shl    %cl,%eax
  801a93:	89 c5                	mov    %eax,%ebp
  801a95:	89 d6                	mov    %edx,%esi
  801a97:	88 d9                	mov    %bl,%cl
  801a99:	d3 ee                	shr    %cl,%esi
  801a9b:	89 f9                	mov    %edi,%ecx
  801a9d:	d3 e2                	shl    %cl,%edx
  801a9f:	8b 44 24 08          	mov    0x8(%esp),%eax
  801aa3:	88 d9                	mov    %bl,%cl
  801aa5:	d3 e8                	shr    %cl,%eax
  801aa7:	09 c2                	or     %eax,%edx
  801aa9:	89 d0                	mov    %edx,%eax
  801aab:	89 f2                	mov    %esi,%edx
  801aad:	f7 74 24 0c          	divl   0xc(%esp)
  801ab1:	89 d6                	mov    %edx,%esi
  801ab3:	89 c3                	mov    %eax,%ebx
  801ab5:	f7 e5                	mul    %ebp
  801ab7:	39 d6                	cmp    %edx,%esi
  801ab9:	72 19                	jb     801ad4 <__udivdi3+0xfc>
  801abb:	74 0b                	je     801ac8 <__udivdi3+0xf0>
  801abd:	89 d8                	mov    %ebx,%eax
  801abf:	31 ff                	xor    %edi,%edi
  801ac1:	e9 58 ff ff ff       	jmp    801a1e <__udivdi3+0x46>
  801ac6:	66 90                	xchg   %ax,%ax
  801ac8:	8b 54 24 08          	mov    0x8(%esp),%edx
  801acc:	89 f9                	mov    %edi,%ecx
  801ace:	d3 e2                	shl    %cl,%edx
  801ad0:	39 c2                	cmp    %eax,%edx
  801ad2:	73 e9                	jae    801abd <__udivdi3+0xe5>
  801ad4:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801ad7:	31 ff                	xor    %edi,%edi
  801ad9:	e9 40 ff ff ff       	jmp    801a1e <__udivdi3+0x46>
  801ade:	66 90                	xchg   %ax,%ax
  801ae0:	31 c0                	xor    %eax,%eax
  801ae2:	e9 37 ff ff ff       	jmp    801a1e <__udivdi3+0x46>
  801ae7:	90                   	nop

00801ae8 <__umoddi3>:
  801ae8:	55                   	push   %ebp
  801ae9:	57                   	push   %edi
  801aea:	56                   	push   %esi
  801aeb:	53                   	push   %ebx
  801aec:	83 ec 1c             	sub    $0x1c,%esp
  801aef:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801af3:	8b 74 24 34          	mov    0x34(%esp),%esi
  801af7:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801afb:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801aff:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801b03:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801b07:	89 f3                	mov    %esi,%ebx
  801b09:	89 fa                	mov    %edi,%edx
  801b0b:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801b0f:	89 34 24             	mov    %esi,(%esp)
  801b12:	85 c0                	test   %eax,%eax
  801b14:	75 1a                	jne    801b30 <__umoddi3+0x48>
  801b16:	39 f7                	cmp    %esi,%edi
  801b18:	0f 86 a2 00 00 00    	jbe    801bc0 <__umoddi3+0xd8>
  801b1e:	89 c8                	mov    %ecx,%eax
  801b20:	89 f2                	mov    %esi,%edx
  801b22:	f7 f7                	div    %edi
  801b24:	89 d0                	mov    %edx,%eax
  801b26:	31 d2                	xor    %edx,%edx
  801b28:	83 c4 1c             	add    $0x1c,%esp
  801b2b:	5b                   	pop    %ebx
  801b2c:	5e                   	pop    %esi
  801b2d:	5f                   	pop    %edi
  801b2e:	5d                   	pop    %ebp
  801b2f:	c3                   	ret    
  801b30:	39 f0                	cmp    %esi,%eax
  801b32:	0f 87 ac 00 00 00    	ja     801be4 <__umoddi3+0xfc>
  801b38:	0f bd e8             	bsr    %eax,%ebp
  801b3b:	83 f5 1f             	xor    $0x1f,%ebp
  801b3e:	0f 84 ac 00 00 00    	je     801bf0 <__umoddi3+0x108>
  801b44:	bf 20 00 00 00       	mov    $0x20,%edi
  801b49:	29 ef                	sub    %ebp,%edi
  801b4b:	89 fe                	mov    %edi,%esi
  801b4d:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801b51:	89 e9                	mov    %ebp,%ecx
  801b53:	d3 e0                	shl    %cl,%eax
  801b55:	89 d7                	mov    %edx,%edi
  801b57:	89 f1                	mov    %esi,%ecx
  801b59:	d3 ef                	shr    %cl,%edi
  801b5b:	09 c7                	or     %eax,%edi
  801b5d:	89 e9                	mov    %ebp,%ecx
  801b5f:	d3 e2                	shl    %cl,%edx
  801b61:	89 14 24             	mov    %edx,(%esp)
  801b64:	89 d8                	mov    %ebx,%eax
  801b66:	d3 e0                	shl    %cl,%eax
  801b68:	89 c2                	mov    %eax,%edx
  801b6a:	8b 44 24 08          	mov    0x8(%esp),%eax
  801b6e:	d3 e0                	shl    %cl,%eax
  801b70:	89 44 24 04          	mov    %eax,0x4(%esp)
  801b74:	8b 44 24 08          	mov    0x8(%esp),%eax
  801b78:	89 f1                	mov    %esi,%ecx
  801b7a:	d3 e8                	shr    %cl,%eax
  801b7c:	09 d0                	or     %edx,%eax
  801b7e:	d3 eb                	shr    %cl,%ebx
  801b80:	89 da                	mov    %ebx,%edx
  801b82:	f7 f7                	div    %edi
  801b84:	89 d3                	mov    %edx,%ebx
  801b86:	f7 24 24             	mull   (%esp)
  801b89:	89 c6                	mov    %eax,%esi
  801b8b:	89 d1                	mov    %edx,%ecx
  801b8d:	39 d3                	cmp    %edx,%ebx
  801b8f:	0f 82 87 00 00 00    	jb     801c1c <__umoddi3+0x134>
  801b95:	0f 84 91 00 00 00    	je     801c2c <__umoddi3+0x144>
  801b9b:	8b 54 24 04          	mov    0x4(%esp),%edx
  801b9f:	29 f2                	sub    %esi,%edx
  801ba1:	19 cb                	sbb    %ecx,%ebx
  801ba3:	89 d8                	mov    %ebx,%eax
  801ba5:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801ba9:	d3 e0                	shl    %cl,%eax
  801bab:	89 e9                	mov    %ebp,%ecx
  801bad:	d3 ea                	shr    %cl,%edx
  801baf:	09 d0                	or     %edx,%eax
  801bb1:	89 e9                	mov    %ebp,%ecx
  801bb3:	d3 eb                	shr    %cl,%ebx
  801bb5:	89 da                	mov    %ebx,%edx
  801bb7:	83 c4 1c             	add    $0x1c,%esp
  801bba:	5b                   	pop    %ebx
  801bbb:	5e                   	pop    %esi
  801bbc:	5f                   	pop    %edi
  801bbd:	5d                   	pop    %ebp
  801bbe:	c3                   	ret    
  801bbf:	90                   	nop
  801bc0:	89 fd                	mov    %edi,%ebp
  801bc2:	85 ff                	test   %edi,%edi
  801bc4:	75 0b                	jne    801bd1 <__umoddi3+0xe9>
  801bc6:	b8 01 00 00 00       	mov    $0x1,%eax
  801bcb:	31 d2                	xor    %edx,%edx
  801bcd:	f7 f7                	div    %edi
  801bcf:	89 c5                	mov    %eax,%ebp
  801bd1:	89 f0                	mov    %esi,%eax
  801bd3:	31 d2                	xor    %edx,%edx
  801bd5:	f7 f5                	div    %ebp
  801bd7:	89 c8                	mov    %ecx,%eax
  801bd9:	f7 f5                	div    %ebp
  801bdb:	89 d0                	mov    %edx,%eax
  801bdd:	e9 44 ff ff ff       	jmp    801b26 <__umoddi3+0x3e>
  801be2:	66 90                	xchg   %ax,%ax
  801be4:	89 c8                	mov    %ecx,%eax
  801be6:	89 f2                	mov    %esi,%edx
  801be8:	83 c4 1c             	add    $0x1c,%esp
  801beb:	5b                   	pop    %ebx
  801bec:	5e                   	pop    %esi
  801bed:	5f                   	pop    %edi
  801bee:	5d                   	pop    %ebp
  801bef:	c3                   	ret    
  801bf0:	3b 04 24             	cmp    (%esp),%eax
  801bf3:	72 06                	jb     801bfb <__umoddi3+0x113>
  801bf5:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801bf9:	77 0f                	ja     801c0a <__umoddi3+0x122>
  801bfb:	89 f2                	mov    %esi,%edx
  801bfd:	29 f9                	sub    %edi,%ecx
  801bff:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801c03:	89 14 24             	mov    %edx,(%esp)
  801c06:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801c0a:	8b 44 24 04          	mov    0x4(%esp),%eax
  801c0e:	8b 14 24             	mov    (%esp),%edx
  801c11:	83 c4 1c             	add    $0x1c,%esp
  801c14:	5b                   	pop    %ebx
  801c15:	5e                   	pop    %esi
  801c16:	5f                   	pop    %edi
  801c17:	5d                   	pop    %ebp
  801c18:	c3                   	ret    
  801c19:	8d 76 00             	lea    0x0(%esi),%esi
  801c1c:	2b 04 24             	sub    (%esp),%eax
  801c1f:	19 fa                	sbb    %edi,%edx
  801c21:	89 d1                	mov    %edx,%ecx
  801c23:	89 c6                	mov    %eax,%esi
  801c25:	e9 71 ff ff ff       	jmp    801b9b <__umoddi3+0xb3>
  801c2a:	66 90                	xchg   %ax,%ax
  801c2c:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801c30:	72 ea                	jb     801c1c <__umoddi3+0x134>
  801c32:	89 d9                	mov    %ebx,%ecx
  801c34:	e9 62 ff ff ff       	jmp    801b9b <__umoddi3+0xb3>
