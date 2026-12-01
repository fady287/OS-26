
obj/user/sc_data_on_stack:     file format elf32-i386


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
  800031:	e8 23 00 00 00       	call   800059 <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:
#include <inc/lib.h>


void _main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	81 ec 48 27 00 00    	sub    $0x2748,%esp
	/// Adding array of 512 integer on user stack
	int arr[2512];

	atomic_cprintf("user stack contains 512 integer\n");
  800041:	83 ec 0c             	sub    $0xc,%esp
  800044:	68 60 1c 80 00       	push   $0x801c60
  800049:	e8 be 03 00 00       	call   80040c <atomic_cprintf>
  80004e:	83 c4 10             	add    $0x10,%esp

	inctst();
  800051:	e8 18 16 00 00       	call   80166e <inctst>

	return;
  800056:	90                   	nop
}
  800057:	c9                   	leave  
  800058:	c3                   	ret    

00800059 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  800059:	55                   	push   %ebp
  80005a:	89 e5                	mov    %esp,%ebp
  80005c:	57                   	push   %edi
  80005d:	56                   	push   %esi
  80005e:	53                   	push   %ebx
  80005f:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  800065:	e8 fc 14 00 00       	call   801566 <sys_getenvindex>
  80006a:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  80006d:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800070:	89 d0                	mov    %edx,%eax
  800072:	c1 e0 03             	shl    $0x3,%eax
  800075:	01 d0                	add    %edx,%eax
  800077:	c1 e0 07             	shl    $0x7,%eax
  80007a:	01 d0                	add    %edx,%eax
  80007c:	c1 e0 02             	shl    $0x2,%eax
  80007f:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800084:	a3 20 30 80 00       	mov    %eax,0x803020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800089:	a1 20 30 80 00       	mov    0x803020,%eax
  80008e:	8a 40 18             	mov    0x18(%eax),%al
  800091:	84 c0                	test   %al,%al
  800093:	74 0d                	je     8000a2 <libmain+0x49>
		binaryname = myEnv->prog_name;
  800095:	a1 20 30 80 00       	mov    0x803020,%eax
  80009a:	83 c0 18             	add    $0x18,%eax
  80009d:	a3 04 30 80 00       	mov    %eax,0x803004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  8000a2:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8000a6:	7e 0a                	jle    8000b2 <libmain+0x59>
		binaryname = argv[0];
  8000a8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8000ab:	8b 00                	mov    (%eax),%eax
  8000ad:	a3 04 30 80 00       	mov    %eax,0x803004

	// call user main routine
	_main(argc, argv);
  8000b2:	83 ec 08             	sub    $0x8,%esp
  8000b5:	ff 75 0c             	pushl  0xc(%ebp)
  8000b8:	ff 75 08             	pushl  0x8(%ebp)
  8000bb:	e8 78 ff ff ff       	call   800038 <_main>
  8000c0:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  8000c3:	a1 00 30 80 00       	mov    0x803000,%eax
  8000c8:	85 c0                	test   %eax,%eax
  8000ca:	0f 84 b8 01 00 00    	je     800288 <libmain+0x22f>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8000d0:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8000d6:	bb c0 1d 80 00       	mov    $0x801dc0,%ebx
  8000db:	ba 0e 00 00 00       	mov    $0xe,%edx
  8000e0:	89 c7                	mov    %eax,%edi
  8000e2:	89 de                	mov    %ebx,%esi
  8000e4:	89 d1                	mov    %edx,%ecx
  8000e6:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8000e8:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  8000ee:	b9 56 00 00 00       	mov    $0x56,%ecx
  8000f3:	b0 00                	mov    $0x0,%al
  8000f5:	89 d7                	mov    %edx,%edi
  8000f7:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  8000f9:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  800100:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800103:	83 ec 08             	sub    $0x8,%esp
  800106:	50                   	push   %eax
  800107:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80010d:	50                   	push   %eax
  80010e:	e8 53 16 00 00       	call   801766 <sys_utilities>
  800113:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800116:	e8 d3 11 00 00       	call   8012ee <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80011b:	83 ec 0c             	sub    $0xc,%esp
  80011e:	68 9c 1c 80 00       	push   $0x801c9c
  800123:	e8 72 02 00 00       	call   80039a <cprintf>
  800128:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80012b:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80012e:	85 c0                	test   %eax,%eax
  800130:	74 58                	je     80018a <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800132:	e8 4d 16 00 00       	call   801784 <sys_get_optimal_num_faults>
  800137:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80013a:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800140:	bb 24 1e 80 00       	mov    $0x801e24,%ebx
  800145:	ba 11 00 00 00       	mov    $0x11,%edx
  80014a:	89 c7                	mov    %eax,%edi
  80014c:	89 de                	mov    %ebx,%esi
  80014e:	89 d1                	mov    %edx,%ecx
  800150:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800152:	8d 55 85             	lea    -0x7b(%ebp),%edx
  800155:	b9 53 00 00 00       	mov    $0x53,%ecx
  80015a:	b0 00                	mov    $0x0,%al
  80015c:	89 d7                	mov    %edx,%edi
  80015e:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  800160:	83 ec 08             	sub    $0x8,%esp
  800163:	ff 75 dc             	pushl  -0x24(%ebp)
  800166:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80016c:	50                   	push   %eax
  80016d:	e8 f4 15 00 00       	call   801766 <sys_utilities>
  800172:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800175:	83 ec 08             	sub    $0x8,%esp
  800178:	ff 75 dc             	pushl  -0x24(%ebp)
  80017b:	68 c4 1c 80 00       	push   $0x801cc4
  800180:	e8 15 02 00 00       	call   80039a <cprintf>
  800185:	83 c4 10             	add    $0x10,%esp
  800188:	eb 59                	jmp    8001e3 <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  80018a:	a1 20 30 80 00       	mov    0x803020,%eax
  80018f:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  800195:	a1 20 30 80 00       	mov    0x803020,%eax
  80019a:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8001a0:	83 ec 04             	sub    $0x4,%esp
  8001a3:	52                   	push   %edx
  8001a4:	50                   	push   %eax
  8001a5:	68 e8 1c 80 00       	push   $0x801ce8
  8001aa:	e8 eb 01 00 00       	call   80039a <cprintf>
  8001af:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8001b2:	a1 20 30 80 00       	mov    0x803020,%eax
  8001b7:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  8001bd:	a1 20 30 80 00       	mov    0x803020,%eax
  8001c2:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  8001c8:	a1 20 30 80 00       	mov    0x803020,%eax
  8001cd:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  8001d3:	51                   	push   %ecx
  8001d4:	52                   	push   %edx
  8001d5:	50                   	push   %eax
  8001d6:	68 10 1d 80 00       	push   $0x801d10
  8001db:	e8 ba 01 00 00       	call   80039a <cprintf>
  8001e0:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  8001e3:	a1 20 30 80 00       	mov    0x803020,%eax
  8001e8:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  8001ee:	83 ec 08             	sub    $0x8,%esp
  8001f1:	50                   	push   %eax
  8001f2:	68 68 1d 80 00       	push   $0x801d68
  8001f7:	e8 9e 01 00 00       	call   80039a <cprintf>
  8001fc:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  8001ff:	83 ec 0c             	sub    $0xc,%esp
  800202:	68 7c 1d 80 00       	push   $0x801d7c
  800207:	e8 8e 01 00 00       	call   80039a <cprintf>
  80020c:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  80020f:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800216:	eb 29                	jmp    800241 <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800218:	a1 20 30 80 00       	mov    0x803020,%eax
  80021d:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800220:	81 c2 74 04 00 00    	add    $0x474,%edx
  800226:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  80022a:	83 ec 04             	sub    $0x4,%esp
  80022d:	50                   	push   %eax
  80022e:	ff 75 e4             	pushl  -0x1c(%ebp)
  800231:	68 93 1d 80 00       	push   $0x801d93
  800236:	e8 5f 01 00 00       	call   80039a <cprintf>
  80023b:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  80023e:	ff 45 e4             	incl   -0x1c(%ebp)
  800241:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800245:	7e d1                	jle    800218 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800247:	83 ec 0c             	sub    $0xc,%esp
  80024a:	68 a2 1d 80 00       	push   $0x801da2
  80024f:	e8 46 01 00 00       	call   80039a <cprintf>
  800254:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  800257:	a1 20 30 80 00       	mov    0x803020,%eax
  80025c:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  800262:	83 ec 08             	sub    $0x8,%esp
  800265:	50                   	push   %eax
  800266:	68 a6 1d 80 00       	push   $0x801da6
  80026b:	e8 2a 01 00 00       	call   80039a <cprintf>
  800270:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800273:	83 ec 0c             	sub    $0xc,%esp
  800276:	68 9c 1c 80 00       	push   $0x801c9c
  80027b:	e8 1a 01 00 00       	call   80039a <cprintf>
  800280:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800283:	e8 80 10 00 00       	call   801308 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800288:	e8 1f 00 00 00       	call   8002ac <exit>
}
  80028d:	90                   	nop
  80028e:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800291:	5b                   	pop    %ebx
  800292:	5e                   	pop    %esi
  800293:	5f                   	pop    %edi
  800294:	5d                   	pop    %ebp
  800295:	c3                   	ret    

00800296 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800296:	55                   	push   %ebp
  800297:	89 e5                	mov    %esp,%ebp
  800299:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  80029c:	83 ec 0c             	sub    $0xc,%esp
  80029f:	6a 00                	push   $0x0
  8002a1:	e8 8c 12 00 00       	call   801532 <sys_destroy_env>
  8002a6:	83 c4 10             	add    $0x10,%esp
}
  8002a9:	90                   	nop
  8002aa:	c9                   	leave  
  8002ab:	c3                   	ret    

008002ac <exit>:

void
exit(void)
{
  8002ac:	55                   	push   %ebp
  8002ad:	89 e5                	mov    %esp,%ebp
  8002af:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8002b2:	e8 e1 12 00 00       	call   801598 <sys_exit_env>
}
  8002b7:	90                   	nop
  8002b8:	c9                   	leave  
  8002b9:	c3                   	ret    

008002ba <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  8002ba:	55                   	push   %ebp
  8002bb:	89 e5                	mov    %esp,%ebp
  8002bd:	53                   	push   %ebx
  8002be:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  8002c1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8002c4:	8b 00                	mov    (%eax),%eax
  8002c6:	8d 48 01             	lea    0x1(%eax),%ecx
  8002c9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8002cc:	89 0a                	mov    %ecx,(%edx)
  8002ce:	8b 55 08             	mov    0x8(%ebp),%edx
  8002d1:	88 d1                	mov    %dl,%cl
  8002d3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8002d6:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  8002da:	8b 45 0c             	mov    0xc(%ebp),%eax
  8002dd:	8b 00                	mov    (%eax),%eax
  8002df:	3d ff 00 00 00       	cmp    $0xff,%eax
  8002e4:	75 30                	jne    800316 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  8002e6:	8b 15 a8 31 a0 00    	mov    0xa031a8,%edx
  8002ec:	a0 40 30 80 00       	mov    0x803040,%al
  8002f1:	0f b6 c0             	movzbl %al,%eax
  8002f4:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8002f7:	8b 09                	mov    (%ecx),%ecx
  8002f9:	89 cb                	mov    %ecx,%ebx
  8002fb:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8002fe:	83 c1 08             	add    $0x8,%ecx
  800301:	52                   	push   %edx
  800302:	50                   	push   %eax
  800303:	53                   	push   %ebx
  800304:	51                   	push   %ecx
  800305:	e8 a0 0f 00 00       	call   8012aa <sys_cputs>
  80030a:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  80030d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800310:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800316:	8b 45 0c             	mov    0xc(%ebp),%eax
  800319:	8b 40 04             	mov    0x4(%eax),%eax
  80031c:	8d 50 01             	lea    0x1(%eax),%edx
  80031f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800322:	89 50 04             	mov    %edx,0x4(%eax)
}
  800325:	90                   	nop
  800326:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800329:	c9                   	leave  
  80032a:	c3                   	ret    

0080032b <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  80032b:	55                   	push   %ebp
  80032c:	89 e5                	mov    %esp,%ebp
  80032e:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800334:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  80033b:	00 00 00 
	b.cnt = 0;
  80033e:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800345:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800348:	ff 75 0c             	pushl  0xc(%ebp)
  80034b:	ff 75 08             	pushl  0x8(%ebp)
  80034e:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800354:	50                   	push   %eax
  800355:	68 ba 02 80 00       	push   $0x8002ba
  80035a:	e8 5a 02 00 00       	call   8005b9 <vprintfmt>
  80035f:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800362:	8b 15 a8 31 a0 00    	mov    0xa031a8,%edx
  800368:	a0 40 30 80 00       	mov    0x803040,%al
  80036d:	0f b6 c0             	movzbl %al,%eax
  800370:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800376:	52                   	push   %edx
  800377:	50                   	push   %eax
  800378:	51                   	push   %ecx
  800379:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80037f:	83 c0 08             	add    $0x8,%eax
  800382:	50                   	push   %eax
  800383:	e8 22 0f 00 00       	call   8012aa <sys_cputs>
  800388:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  80038b:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  800392:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800398:	c9                   	leave  
  800399:	c3                   	ret    

0080039a <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  80039a:	55                   	push   %ebp
  80039b:	89 e5                	mov    %esp,%ebp
  80039d:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8003a0:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  8003a7:	8d 45 0c             	lea    0xc(%ebp),%eax
  8003aa:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8003ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8003b0:	83 ec 08             	sub    $0x8,%esp
  8003b3:	ff 75 f4             	pushl  -0xc(%ebp)
  8003b6:	50                   	push   %eax
  8003b7:	e8 6f ff ff ff       	call   80032b <vcprintf>
  8003bc:	83 c4 10             	add    $0x10,%esp
  8003bf:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  8003c2:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8003c5:	c9                   	leave  
  8003c6:	c3                   	ret    

008003c7 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  8003c7:	55                   	push   %ebp
  8003c8:	89 e5                	mov    %esp,%ebp
  8003ca:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8003cd:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  8003d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8003d7:	c1 e0 08             	shl    $0x8,%eax
  8003da:	a3 a8 31 a0 00       	mov    %eax,0xa031a8
	va_start(ap, fmt);
  8003df:	8d 45 0c             	lea    0xc(%ebp),%eax
  8003e2:	83 c0 04             	add    $0x4,%eax
  8003e5:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8003e8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003eb:	83 ec 08             	sub    $0x8,%esp
  8003ee:	ff 75 f4             	pushl  -0xc(%ebp)
  8003f1:	50                   	push   %eax
  8003f2:	e8 34 ff ff ff       	call   80032b <vcprintf>
  8003f7:	83 c4 10             	add    $0x10,%esp
  8003fa:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  8003fd:	c7 05 a8 31 a0 00 00 	movl   $0x700,0xa031a8
  800404:	07 00 00 

	return cnt;
  800407:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80040a:	c9                   	leave  
  80040b:	c3                   	ret    

0080040c <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  80040c:	55                   	push   %ebp
  80040d:	89 e5                	mov    %esp,%ebp
  80040f:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800412:	e8 d7 0e 00 00       	call   8012ee <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800417:	8d 45 0c             	lea    0xc(%ebp),%eax
  80041a:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  80041d:	8b 45 08             	mov    0x8(%ebp),%eax
  800420:	83 ec 08             	sub    $0x8,%esp
  800423:	ff 75 f4             	pushl  -0xc(%ebp)
  800426:	50                   	push   %eax
  800427:	e8 ff fe ff ff       	call   80032b <vcprintf>
  80042c:	83 c4 10             	add    $0x10,%esp
  80042f:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800432:	e8 d1 0e 00 00       	call   801308 <sys_unlock_cons>
	return cnt;
  800437:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80043a:	c9                   	leave  
  80043b:	c3                   	ret    

0080043c <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  80043c:	55                   	push   %ebp
  80043d:	89 e5                	mov    %esp,%ebp
  80043f:	53                   	push   %ebx
  800440:	83 ec 14             	sub    $0x14,%esp
  800443:	8b 45 10             	mov    0x10(%ebp),%eax
  800446:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800449:	8b 45 14             	mov    0x14(%ebp),%eax
  80044c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  80044f:	8b 45 18             	mov    0x18(%ebp),%eax
  800452:	ba 00 00 00 00       	mov    $0x0,%edx
  800457:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80045a:	77 55                	ja     8004b1 <printnum+0x75>
  80045c:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80045f:	72 05                	jb     800466 <printnum+0x2a>
  800461:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800464:	77 4b                	ja     8004b1 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800466:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800469:	8d 58 ff             	lea    -0x1(%eax),%ebx
  80046c:	8b 45 18             	mov    0x18(%ebp),%eax
  80046f:	ba 00 00 00 00       	mov    $0x0,%edx
  800474:	52                   	push   %edx
  800475:	50                   	push   %eax
  800476:	ff 75 f4             	pushl  -0xc(%ebp)
  800479:	ff 75 f0             	pushl  -0x10(%ebp)
  80047c:	e8 5f 15 00 00       	call   8019e0 <__udivdi3>
  800481:	83 c4 10             	add    $0x10,%esp
  800484:	83 ec 04             	sub    $0x4,%esp
  800487:	ff 75 20             	pushl  0x20(%ebp)
  80048a:	53                   	push   %ebx
  80048b:	ff 75 18             	pushl  0x18(%ebp)
  80048e:	52                   	push   %edx
  80048f:	50                   	push   %eax
  800490:	ff 75 0c             	pushl  0xc(%ebp)
  800493:	ff 75 08             	pushl  0x8(%ebp)
  800496:	e8 a1 ff ff ff       	call   80043c <printnum>
  80049b:	83 c4 20             	add    $0x20,%esp
  80049e:	eb 1a                	jmp    8004ba <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8004a0:	83 ec 08             	sub    $0x8,%esp
  8004a3:	ff 75 0c             	pushl  0xc(%ebp)
  8004a6:	ff 75 20             	pushl  0x20(%ebp)
  8004a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8004ac:	ff d0                	call   *%eax
  8004ae:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  8004b1:	ff 4d 1c             	decl   0x1c(%ebp)
  8004b4:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  8004b8:	7f e6                	jg     8004a0 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8004ba:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8004bd:	bb 00 00 00 00       	mov    $0x0,%ebx
  8004c2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8004c5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8004c8:	53                   	push   %ebx
  8004c9:	51                   	push   %ecx
  8004ca:	52                   	push   %edx
  8004cb:	50                   	push   %eax
  8004cc:	e8 1f 16 00 00       	call   801af0 <__umoddi3>
  8004d1:	83 c4 10             	add    $0x10,%esp
  8004d4:	05 b4 20 80 00       	add    $0x8020b4,%eax
  8004d9:	8a 00                	mov    (%eax),%al
  8004db:	0f be c0             	movsbl %al,%eax
  8004de:	83 ec 08             	sub    $0x8,%esp
  8004e1:	ff 75 0c             	pushl  0xc(%ebp)
  8004e4:	50                   	push   %eax
  8004e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8004e8:	ff d0                	call   *%eax
  8004ea:	83 c4 10             	add    $0x10,%esp
}
  8004ed:	90                   	nop
  8004ee:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8004f1:	c9                   	leave  
  8004f2:	c3                   	ret    

008004f3 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  8004f3:	55                   	push   %ebp
  8004f4:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8004f6:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8004fa:	7e 1c                	jle    800518 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  8004fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8004ff:	8b 00                	mov    (%eax),%eax
  800501:	8d 50 08             	lea    0x8(%eax),%edx
  800504:	8b 45 08             	mov    0x8(%ebp),%eax
  800507:	89 10                	mov    %edx,(%eax)
  800509:	8b 45 08             	mov    0x8(%ebp),%eax
  80050c:	8b 00                	mov    (%eax),%eax
  80050e:	83 e8 08             	sub    $0x8,%eax
  800511:	8b 50 04             	mov    0x4(%eax),%edx
  800514:	8b 00                	mov    (%eax),%eax
  800516:	eb 40                	jmp    800558 <getuint+0x65>
	else if (lflag)
  800518:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80051c:	74 1e                	je     80053c <getuint+0x49>
		return va_arg(*ap, unsigned long);
  80051e:	8b 45 08             	mov    0x8(%ebp),%eax
  800521:	8b 00                	mov    (%eax),%eax
  800523:	8d 50 04             	lea    0x4(%eax),%edx
  800526:	8b 45 08             	mov    0x8(%ebp),%eax
  800529:	89 10                	mov    %edx,(%eax)
  80052b:	8b 45 08             	mov    0x8(%ebp),%eax
  80052e:	8b 00                	mov    (%eax),%eax
  800530:	83 e8 04             	sub    $0x4,%eax
  800533:	8b 00                	mov    (%eax),%eax
  800535:	ba 00 00 00 00       	mov    $0x0,%edx
  80053a:	eb 1c                	jmp    800558 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  80053c:	8b 45 08             	mov    0x8(%ebp),%eax
  80053f:	8b 00                	mov    (%eax),%eax
  800541:	8d 50 04             	lea    0x4(%eax),%edx
  800544:	8b 45 08             	mov    0x8(%ebp),%eax
  800547:	89 10                	mov    %edx,(%eax)
  800549:	8b 45 08             	mov    0x8(%ebp),%eax
  80054c:	8b 00                	mov    (%eax),%eax
  80054e:	83 e8 04             	sub    $0x4,%eax
  800551:	8b 00                	mov    (%eax),%eax
  800553:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800558:	5d                   	pop    %ebp
  800559:	c3                   	ret    

0080055a <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  80055a:	55                   	push   %ebp
  80055b:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80055d:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800561:	7e 1c                	jle    80057f <getint+0x25>
		return va_arg(*ap, long long);
  800563:	8b 45 08             	mov    0x8(%ebp),%eax
  800566:	8b 00                	mov    (%eax),%eax
  800568:	8d 50 08             	lea    0x8(%eax),%edx
  80056b:	8b 45 08             	mov    0x8(%ebp),%eax
  80056e:	89 10                	mov    %edx,(%eax)
  800570:	8b 45 08             	mov    0x8(%ebp),%eax
  800573:	8b 00                	mov    (%eax),%eax
  800575:	83 e8 08             	sub    $0x8,%eax
  800578:	8b 50 04             	mov    0x4(%eax),%edx
  80057b:	8b 00                	mov    (%eax),%eax
  80057d:	eb 38                	jmp    8005b7 <getint+0x5d>
	else if (lflag)
  80057f:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800583:	74 1a                	je     80059f <getint+0x45>
		return va_arg(*ap, long);
  800585:	8b 45 08             	mov    0x8(%ebp),%eax
  800588:	8b 00                	mov    (%eax),%eax
  80058a:	8d 50 04             	lea    0x4(%eax),%edx
  80058d:	8b 45 08             	mov    0x8(%ebp),%eax
  800590:	89 10                	mov    %edx,(%eax)
  800592:	8b 45 08             	mov    0x8(%ebp),%eax
  800595:	8b 00                	mov    (%eax),%eax
  800597:	83 e8 04             	sub    $0x4,%eax
  80059a:	8b 00                	mov    (%eax),%eax
  80059c:	99                   	cltd   
  80059d:	eb 18                	jmp    8005b7 <getint+0x5d>
	else
		return va_arg(*ap, int);
  80059f:	8b 45 08             	mov    0x8(%ebp),%eax
  8005a2:	8b 00                	mov    (%eax),%eax
  8005a4:	8d 50 04             	lea    0x4(%eax),%edx
  8005a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8005aa:	89 10                	mov    %edx,(%eax)
  8005ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8005af:	8b 00                	mov    (%eax),%eax
  8005b1:	83 e8 04             	sub    $0x4,%eax
  8005b4:	8b 00                	mov    (%eax),%eax
  8005b6:	99                   	cltd   
}
  8005b7:	5d                   	pop    %ebp
  8005b8:	c3                   	ret    

008005b9 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8005b9:	55                   	push   %ebp
  8005ba:	89 e5                	mov    %esp,%ebp
  8005bc:	56                   	push   %esi
  8005bd:	53                   	push   %ebx
  8005be:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8005c1:	eb 17                	jmp    8005da <vprintfmt+0x21>
			if (ch == '\0')
  8005c3:	85 db                	test   %ebx,%ebx
  8005c5:	0f 84 c1 03 00 00    	je     80098c <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8005cb:	83 ec 08             	sub    $0x8,%esp
  8005ce:	ff 75 0c             	pushl  0xc(%ebp)
  8005d1:	53                   	push   %ebx
  8005d2:	8b 45 08             	mov    0x8(%ebp),%eax
  8005d5:	ff d0                	call   *%eax
  8005d7:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8005da:	8b 45 10             	mov    0x10(%ebp),%eax
  8005dd:	8d 50 01             	lea    0x1(%eax),%edx
  8005e0:	89 55 10             	mov    %edx,0x10(%ebp)
  8005e3:	8a 00                	mov    (%eax),%al
  8005e5:	0f b6 d8             	movzbl %al,%ebx
  8005e8:	83 fb 25             	cmp    $0x25,%ebx
  8005eb:	75 d6                	jne    8005c3 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  8005ed:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  8005f1:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  8005f8:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  8005ff:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800606:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  80060d:	8b 45 10             	mov    0x10(%ebp),%eax
  800610:	8d 50 01             	lea    0x1(%eax),%edx
  800613:	89 55 10             	mov    %edx,0x10(%ebp)
  800616:	8a 00                	mov    (%eax),%al
  800618:	0f b6 d8             	movzbl %al,%ebx
  80061b:	8d 43 dd             	lea    -0x23(%ebx),%eax
  80061e:	83 f8 5b             	cmp    $0x5b,%eax
  800621:	0f 87 3d 03 00 00    	ja     800964 <vprintfmt+0x3ab>
  800627:	8b 04 85 d8 20 80 00 	mov    0x8020d8(,%eax,4),%eax
  80062e:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800630:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800634:	eb d7                	jmp    80060d <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800636:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  80063a:	eb d1                	jmp    80060d <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80063c:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800643:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800646:	89 d0                	mov    %edx,%eax
  800648:	c1 e0 02             	shl    $0x2,%eax
  80064b:	01 d0                	add    %edx,%eax
  80064d:	01 c0                	add    %eax,%eax
  80064f:	01 d8                	add    %ebx,%eax
  800651:	83 e8 30             	sub    $0x30,%eax
  800654:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800657:	8b 45 10             	mov    0x10(%ebp),%eax
  80065a:	8a 00                	mov    (%eax),%al
  80065c:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  80065f:	83 fb 2f             	cmp    $0x2f,%ebx
  800662:	7e 3e                	jle    8006a2 <vprintfmt+0xe9>
  800664:	83 fb 39             	cmp    $0x39,%ebx
  800667:	7f 39                	jg     8006a2 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800669:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  80066c:	eb d5                	jmp    800643 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  80066e:	8b 45 14             	mov    0x14(%ebp),%eax
  800671:	83 c0 04             	add    $0x4,%eax
  800674:	89 45 14             	mov    %eax,0x14(%ebp)
  800677:	8b 45 14             	mov    0x14(%ebp),%eax
  80067a:	83 e8 04             	sub    $0x4,%eax
  80067d:	8b 00                	mov    (%eax),%eax
  80067f:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800682:	eb 1f                	jmp    8006a3 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800684:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800688:	79 83                	jns    80060d <vprintfmt+0x54>
				width = 0;
  80068a:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800691:	e9 77 ff ff ff       	jmp    80060d <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800696:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  80069d:	e9 6b ff ff ff       	jmp    80060d <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  8006a2:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  8006a3:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8006a7:	0f 89 60 ff ff ff    	jns    80060d <vprintfmt+0x54>
				width = precision, precision = -1;
  8006ad:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8006b0:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8006b3:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  8006ba:	e9 4e ff ff ff       	jmp    80060d <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8006bf:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8006c2:	e9 46 ff ff ff       	jmp    80060d <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8006c7:	8b 45 14             	mov    0x14(%ebp),%eax
  8006ca:	83 c0 04             	add    $0x4,%eax
  8006cd:	89 45 14             	mov    %eax,0x14(%ebp)
  8006d0:	8b 45 14             	mov    0x14(%ebp),%eax
  8006d3:	83 e8 04             	sub    $0x4,%eax
  8006d6:	8b 00                	mov    (%eax),%eax
  8006d8:	83 ec 08             	sub    $0x8,%esp
  8006db:	ff 75 0c             	pushl  0xc(%ebp)
  8006de:	50                   	push   %eax
  8006df:	8b 45 08             	mov    0x8(%ebp),%eax
  8006e2:	ff d0                	call   *%eax
  8006e4:	83 c4 10             	add    $0x10,%esp
			break;
  8006e7:	e9 9b 02 00 00       	jmp    800987 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  8006ec:	8b 45 14             	mov    0x14(%ebp),%eax
  8006ef:	83 c0 04             	add    $0x4,%eax
  8006f2:	89 45 14             	mov    %eax,0x14(%ebp)
  8006f5:	8b 45 14             	mov    0x14(%ebp),%eax
  8006f8:	83 e8 04             	sub    $0x4,%eax
  8006fb:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  8006fd:	85 db                	test   %ebx,%ebx
  8006ff:	79 02                	jns    800703 <vprintfmt+0x14a>
				err = -err;
  800701:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800703:	83 fb 64             	cmp    $0x64,%ebx
  800706:	7f 0b                	jg     800713 <vprintfmt+0x15a>
  800708:	8b 34 9d 20 1f 80 00 	mov    0x801f20(,%ebx,4),%esi
  80070f:	85 f6                	test   %esi,%esi
  800711:	75 19                	jne    80072c <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800713:	53                   	push   %ebx
  800714:	68 c5 20 80 00       	push   $0x8020c5
  800719:	ff 75 0c             	pushl  0xc(%ebp)
  80071c:	ff 75 08             	pushl  0x8(%ebp)
  80071f:	e8 70 02 00 00       	call   800994 <printfmt>
  800724:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800727:	e9 5b 02 00 00       	jmp    800987 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  80072c:	56                   	push   %esi
  80072d:	68 ce 20 80 00       	push   $0x8020ce
  800732:	ff 75 0c             	pushl  0xc(%ebp)
  800735:	ff 75 08             	pushl  0x8(%ebp)
  800738:	e8 57 02 00 00       	call   800994 <printfmt>
  80073d:	83 c4 10             	add    $0x10,%esp
			break;
  800740:	e9 42 02 00 00       	jmp    800987 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800745:	8b 45 14             	mov    0x14(%ebp),%eax
  800748:	83 c0 04             	add    $0x4,%eax
  80074b:	89 45 14             	mov    %eax,0x14(%ebp)
  80074e:	8b 45 14             	mov    0x14(%ebp),%eax
  800751:	83 e8 04             	sub    $0x4,%eax
  800754:	8b 30                	mov    (%eax),%esi
  800756:	85 f6                	test   %esi,%esi
  800758:	75 05                	jne    80075f <vprintfmt+0x1a6>
				p = "(null)";
  80075a:	be d1 20 80 00       	mov    $0x8020d1,%esi
			if (width > 0 && padc != '-')
  80075f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800763:	7e 6d                	jle    8007d2 <vprintfmt+0x219>
  800765:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800769:	74 67                	je     8007d2 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  80076b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80076e:	83 ec 08             	sub    $0x8,%esp
  800771:	50                   	push   %eax
  800772:	56                   	push   %esi
  800773:	e8 1e 03 00 00       	call   800a96 <strnlen>
  800778:	83 c4 10             	add    $0x10,%esp
  80077b:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  80077e:	eb 16                	jmp    800796 <vprintfmt+0x1dd>
					putch(padc, putdat);
  800780:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800784:	83 ec 08             	sub    $0x8,%esp
  800787:	ff 75 0c             	pushl  0xc(%ebp)
  80078a:	50                   	push   %eax
  80078b:	8b 45 08             	mov    0x8(%ebp),%eax
  80078e:	ff d0                	call   *%eax
  800790:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800793:	ff 4d e4             	decl   -0x1c(%ebp)
  800796:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80079a:	7f e4                	jg     800780 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  80079c:	eb 34                	jmp    8007d2 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  80079e:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8007a2:	74 1c                	je     8007c0 <vprintfmt+0x207>
  8007a4:	83 fb 1f             	cmp    $0x1f,%ebx
  8007a7:	7e 05                	jle    8007ae <vprintfmt+0x1f5>
  8007a9:	83 fb 7e             	cmp    $0x7e,%ebx
  8007ac:	7e 12                	jle    8007c0 <vprintfmt+0x207>
					putch('?', putdat);
  8007ae:	83 ec 08             	sub    $0x8,%esp
  8007b1:	ff 75 0c             	pushl  0xc(%ebp)
  8007b4:	6a 3f                	push   $0x3f
  8007b6:	8b 45 08             	mov    0x8(%ebp),%eax
  8007b9:	ff d0                	call   *%eax
  8007bb:	83 c4 10             	add    $0x10,%esp
  8007be:	eb 0f                	jmp    8007cf <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8007c0:	83 ec 08             	sub    $0x8,%esp
  8007c3:	ff 75 0c             	pushl  0xc(%ebp)
  8007c6:	53                   	push   %ebx
  8007c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8007ca:	ff d0                	call   *%eax
  8007cc:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8007cf:	ff 4d e4             	decl   -0x1c(%ebp)
  8007d2:	89 f0                	mov    %esi,%eax
  8007d4:	8d 70 01             	lea    0x1(%eax),%esi
  8007d7:	8a 00                	mov    (%eax),%al
  8007d9:	0f be d8             	movsbl %al,%ebx
  8007dc:	85 db                	test   %ebx,%ebx
  8007de:	74 24                	je     800804 <vprintfmt+0x24b>
  8007e0:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8007e4:	78 b8                	js     80079e <vprintfmt+0x1e5>
  8007e6:	ff 4d e0             	decl   -0x20(%ebp)
  8007e9:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8007ed:	79 af                	jns    80079e <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8007ef:	eb 13                	jmp    800804 <vprintfmt+0x24b>
				putch(' ', putdat);
  8007f1:	83 ec 08             	sub    $0x8,%esp
  8007f4:	ff 75 0c             	pushl  0xc(%ebp)
  8007f7:	6a 20                	push   $0x20
  8007f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8007fc:	ff d0                	call   *%eax
  8007fe:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800801:	ff 4d e4             	decl   -0x1c(%ebp)
  800804:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800808:	7f e7                	jg     8007f1 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  80080a:	e9 78 01 00 00       	jmp    800987 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  80080f:	83 ec 08             	sub    $0x8,%esp
  800812:	ff 75 e8             	pushl  -0x18(%ebp)
  800815:	8d 45 14             	lea    0x14(%ebp),%eax
  800818:	50                   	push   %eax
  800819:	e8 3c fd ff ff       	call   80055a <getint>
  80081e:	83 c4 10             	add    $0x10,%esp
  800821:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800824:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800827:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80082a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80082d:	85 d2                	test   %edx,%edx
  80082f:	79 23                	jns    800854 <vprintfmt+0x29b>
				putch('-', putdat);
  800831:	83 ec 08             	sub    $0x8,%esp
  800834:	ff 75 0c             	pushl  0xc(%ebp)
  800837:	6a 2d                	push   $0x2d
  800839:	8b 45 08             	mov    0x8(%ebp),%eax
  80083c:	ff d0                	call   *%eax
  80083e:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800841:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800844:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800847:	f7 d8                	neg    %eax
  800849:	83 d2 00             	adc    $0x0,%edx
  80084c:	f7 da                	neg    %edx
  80084e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800851:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800854:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80085b:	e9 bc 00 00 00       	jmp    80091c <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800860:	83 ec 08             	sub    $0x8,%esp
  800863:	ff 75 e8             	pushl  -0x18(%ebp)
  800866:	8d 45 14             	lea    0x14(%ebp),%eax
  800869:	50                   	push   %eax
  80086a:	e8 84 fc ff ff       	call   8004f3 <getuint>
  80086f:	83 c4 10             	add    $0x10,%esp
  800872:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800875:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800878:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80087f:	e9 98 00 00 00       	jmp    80091c <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800884:	83 ec 08             	sub    $0x8,%esp
  800887:	ff 75 0c             	pushl  0xc(%ebp)
  80088a:	6a 58                	push   $0x58
  80088c:	8b 45 08             	mov    0x8(%ebp),%eax
  80088f:	ff d0                	call   *%eax
  800891:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800894:	83 ec 08             	sub    $0x8,%esp
  800897:	ff 75 0c             	pushl  0xc(%ebp)
  80089a:	6a 58                	push   $0x58
  80089c:	8b 45 08             	mov    0x8(%ebp),%eax
  80089f:	ff d0                	call   *%eax
  8008a1:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8008a4:	83 ec 08             	sub    $0x8,%esp
  8008a7:	ff 75 0c             	pushl  0xc(%ebp)
  8008aa:	6a 58                	push   $0x58
  8008ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8008af:	ff d0                	call   *%eax
  8008b1:	83 c4 10             	add    $0x10,%esp
			break;
  8008b4:	e9 ce 00 00 00       	jmp    800987 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  8008b9:	83 ec 08             	sub    $0x8,%esp
  8008bc:	ff 75 0c             	pushl  0xc(%ebp)
  8008bf:	6a 30                	push   $0x30
  8008c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8008c4:	ff d0                	call   *%eax
  8008c6:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  8008c9:	83 ec 08             	sub    $0x8,%esp
  8008cc:	ff 75 0c             	pushl  0xc(%ebp)
  8008cf:	6a 78                	push   $0x78
  8008d1:	8b 45 08             	mov    0x8(%ebp),%eax
  8008d4:	ff d0                	call   *%eax
  8008d6:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  8008d9:	8b 45 14             	mov    0x14(%ebp),%eax
  8008dc:	83 c0 04             	add    $0x4,%eax
  8008df:	89 45 14             	mov    %eax,0x14(%ebp)
  8008e2:	8b 45 14             	mov    0x14(%ebp),%eax
  8008e5:	83 e8 04             	sub    $0x4,%eax
  8008e8:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  8008ea:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8008ed:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  8008f4:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  8008fb:	eb 1f                	jmp    80091c <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  8008fd:	83 ec 08             	sub    $0x8,%esp
  800900:	ff 75 e8             	pushl  -0x18(%ebp)
  800903:	8d 45 14             	lea    0x14(%ebp),%eax
  800906:	50                   	push   %eax
  800907:	e8 e7 fb ff ff       	call   8004f3 <getuint>
  80090c:	83 c4 10             	add    $0x10,%esp
  80090f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800912:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800915:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  80091c:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800920:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800923:	83 ec 04             	sub    $0x4,%esp
  800926:	52                   	push   %edx
  800927:	ff 75 e4             	pushl  -0x1c(%ebp)
  80092a:	50                   	push   %eax
  80092b:	ff 75 f4             	pushl  -0xc(%ebp)
  80092e:	ff 75 f0             	pushl  -0x10(%ebp)
  800931:	ff 75 0c             	pushl  0xc(%ebp)
  800934:	ff 75 08             	pushl  0x8(%ebp)
  800937:	e8 00 fb ff ff       	call   80043c <printnum>
  80093c:	83 c4 20             	add    $0x20,%esp
			break;
  80093f:	eb 46                	jmp    800987 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800941:	83 ec 08             	sub    $0x8,%esp
  800944:	ff 75 0c             	pushl  0xc(%ebp)
  800947:	53                   	push   %ebx
  800948:	8b 45 08             	mov    0x8(%ebp),%eax
  80094b:	ff d0                	call   *%eax
  80094d:	83 c4 10             	add    $0x10,%esp
			break;
  800950:	eb 35                	jmp    800987 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800952:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  800959:	eb 2c                	jmp    800987 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  80095b:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  800962:	eb 23                	jmp    800987 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800964:	83 ec 08             	sub    $0x8,%esp
  800967:	ff 75 0c             	pushl  0xc(%ebp)
  80096a:	6a 25                	push   $0x25
  80096c:	8b 45 08             	mov    0x8(%ebp),%eax
  80096f:	ff d0                	call   *%eax
  800971:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800974:	ff 4d 10             	decl   0x10(%ebp)
  800977:	eb 03                	jmp    80097c <vprintfmt+0x3c3>
  800979:	ff 4d 10             	decl   0x10(%ebp)
  80097c:	8b 45 10             	mov    0x10(%ebp),%eax
  80097f:	48                   	dec    %eax
  800980:	8a 00                	mov    (%eax),%al
  800982:	3c 25                	cmp    $0x25,%al
  800984:	75 f3                	jne    800979 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800986:	90                   	nop
		}
	}
  800987:	e9 35 fc ff ff       	jmp    8005c1 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  80098c:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  80098d:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800990:	5b                   	pop    %ebx
  800991:	5e                   	pop    %esi
  800992:	5d                   	pop    %ebp
  800993:	c3                   	ret    

00800994 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800994:	55                   	push   %ebp
  800995:	89 e5                	mov    %esp,%ebp
  800997:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  80099a:	8d 45 10             	lea    0x10(%ebp),%eax
  80099d:	83 c0 04             	add    $0x4,%eax
  8009a0:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  8009a3:	8b 45 10             	mov    0x10(%ebp),%eax
  8009a6:	ff 75 f4             	pushl  -0xc(%ebp)
  8009a9:	50                   	push   %eax
  8009aa:	ff 75 0c             	pushl  0xc(%ebp)
  8009ad:	ff 75 08             	pushl  0x8(%ebp)
  8009b0:	e8 04 fc ff ff       	call   8005b9 <vprintfmt>
  8009b5:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  8009b8:	90                   	nop
  8009b9:	c9                   	leave  
  8009ba:	c3                   	ret    

008009bb <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  8009bb:	55                   	push   %ebp
  8009bc:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  8009be:	8b 45 0c             	mov    0xc(%ebp),%eax
  8009c1:	8b 40 08             	mov    0x8(%eax),%eax
  8009c4:	8d 50 01             	lea    0x1(%eax),%edx
  8009c7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8009ca:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  8009cd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8009d0:	8b 10                	mov    (%eax),%edx
  8009d2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8009d5:	8b 40 04             	mov    0x4(%eax),%eax
  8009d8:	39 c2                	cmp    %eax,%edx
  8009da:	73 12                	jae    8009ee <sprintputch+0x33>
		*b->buf++ = ch;
  8009dc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8009df:	8b 00                	mov    (%eax),%eax
  8009e1:	8d 48 01             	lea    0x1(%eax),%ecx
  8009e4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8009e7:	89 0a                	mov    %ecx,(%edx)
  8009e9:	8b 55 08             	mov    0x8(%ebp),%edx
  8009ec:	88 10                	mov    %dl,(%eax)
}
  8009ee:	90                   	nop
  8009ef:	5d                   	pop    %ebp
  8009f0:	c3                   	ret    

008009f1 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  8009f1:	55                   	push   %ebp
  8009f2:	89 e5                	mov    %esp,%ebp
  8009f4:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  8009f7:	8b 45 08             	mov    0x8(%ebp),%eax
  8009fa:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8009fd:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a00:	8d 50 ff             	lea    -0x1(%eax),%edx
  800a03:	8b 45 08             	mov    0x8(%ebp),%eax
  800a06:	01 d0                	add    %edx,%eax
  800a08:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a0b:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800a12:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800a16:	74 06                	je     800a1e <vsnprintf+0x2d>
  800a18:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800a1c:	7f 07                	jg     800a25 <vsnprintf+0x34>
		return -E_INVAL;
  800a1e:	b8 03 00 00 00       	mov    $0x3,%eax
  800a23:	eb 20                	jmp    800a45 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800a25:	ff 75 14             	pushl  0x14(%ebp)
  800a28:	ff 75 10             	pushl  0x10(%ebp)
  800a2b:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800a2e:	50                   	push   %eax
  800a2f:	68 bb 09 80 00       	push   $0x8009bb
  800a34:	e8 80 fb ff ff       	call   8005b9 <vprintfmt>
  800a39:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800a3c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800a3f:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800a42:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800a45:	c9                   	leave  
  800a46:	c3                   	ret    

00800a47 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800a47:	55                   	push   %ebp
  800a48:	89 e5                	mov    %esp,%ebp
  800a4a:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800a4d:	8d 45 10             	lea    0x10(%ebp),%eax
  800a50:	83 c0 04             	add    $0x4,%eax
  800a53:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800a56:	8b 45 10             	mov    0x10(%ebp),%eax
  800a59:	ff 75 f4             	pushl  -0xc(%ebp)
  800a5c:	50                   	push   %eax
  800a5d:	ff 75 0c             	pushl  0xc(%ebp)
  800a60:	ff 75 08             	pushl  0x8(%ebp)
  800a63:	e8 89 ff ff ff       	call   8009f1 <vsnprintf>
  800a68:	83 c4 10             	add    $0x10,%esp
  800a6b:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800a6e:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800a71:	c9                   	leave  
  800a72:	c3                   	ret    

00800a73 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800a73:	55                   	push   %ebp
  800a74:	89 e5                	mov    %esp,%ebp
  800a76:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800a79:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800a80:	eb 06                	jmp    800a88 <strlen+0x15>
		n++;
  800a82:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800a85:	ff 45 08             	incl   0x8(%ebp)
  800a88:	8b 45 08             	mov    0x8(%ebp),%eax
  800a8b:	8a 00                	mov    (%eax),%al
  800a8d:	84 c0                	test   %al,%al
  800a8f:	75 f1                	jne    800a82 <strlen+0xf>
		n++;
	return n;
  800a91:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800a94:	c9                   	leave  
  800a95:	c3                   	ret    

00800a96 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800a96:	55                   	push   %ebp
  800a97:	89 e5                	mov    %esp,%ebp
  800a99:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800a9c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800aa3:	eb 09                	jmp    800aae <strnlen+0x18>
		n++;
  800aa5:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800aa8:	ff 45 08             	incl   0x8(%ebp)
  800aab:	ff 4d 0c             	decl   0xc(%ebp)
  800aae:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800ab2:	74 09                	je     800abd <strnlen+0x27>
  800ab4:	8b 45 08             	mov    0x8(%ebp),%eax
  800ab7:	8a 00                	mov    (%eax),%al
  800ab9:	84 c0                	test   %al,%al
  800abb:	75 e8                	jne    800aa5 <strnlen+0xf>
		n++;
	return n;
  800abd:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800ac0:	c9                   	leave  
  800ac1:	c3                   	ret    

00800ac2 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800ac2:	55                   	push   %ebp
  800ac3:	89 e5                	mov    %esp,%ebp
  800ac5:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800ac8:	8b 45 08             	mov    0x8(%ebp),%eax
  800acb:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800ace:	90                   	nop
  800acf:	8b 45 08             	mov    0x8(%ebp),%eax
  800ad2:	8d 50 01             	lea    0x1(%eax),%edx
  800ad5:	89 55 08             	mov    %edx,0x8(%ebp)
  800ad8:	8b 55 0c             	mov    0xc(%ebp),%edx
  800adb:	8d 4a 01             	lea    0x1(%edx),%ecx
  800ade:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800ae1:	8a 12                	mov    (%edx),%dl
  800ae3:	88 10                	mov    %dl,(%eax)
  800ae5:	8a 00                	mov    (%eax),%al
  800ae7:	84 c0                	test   %al,%al
  800ae9:	75 e4                	jne    800acf <strcpy+0xd>
		/* do nothing */;
	return ret;
  800aeb:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800aee:	c9                   	leave  
  800aef:	c3                   	ret    

00800af0 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800af0:	55                   	push   %ebp
  800af1:	89 e5                	mov    %esp,%ebp
  800af3:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800af6:	8b 45 08             	mov    0x8(%ebp),%eax
  800af9:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800afc:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800b03:	eb 1f                	jmp    800b24 <strncpy+0x34>
		*dst++ = *src;
  800b05:	8b 45 08             	mov    0x8(%ebp),%eax
  800b08:	8d 50 01             	lea    0x1(%eax),%edx
  800b0b:	89 55 08             	mov    %edx,0x8(%ebp)
  800b0e:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b11:	8a 12                	mov    (%edx),%dl
  800b13:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800b15:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b18:	8a 00                	mov    (%eax),%al
  800b1a:	84 c0                	test   %al,%al
  800b1c:	74 03                	je     800b21 <strncpy+0x31>
			src++;
  800b1e:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800b21:	ff 45 fc             	incl   -0x4(%ebp)
  800b24:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800b27:	3b 45 10             	cmp    0x10(%ebp),%eax
  800b2a:	72 d9                	jb     800b05 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800b2c:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800b2f:	c9                   	leave  
  800b30:	c3                   	ret    

00800b31 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800b31:	55                   	push   %ebp
  800b32:	89 e5                	mov    %esp,%ebp
  800b34:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800b37:	8b 45 08             	mov    0x8(%ebp),%eax
  800b3a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800b3d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800b41:	74 30                	je     800b73 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800b43:	eb 16                	jmp    800b5b <strlcpy+0x2a>
			*dst++ = *src++;
  800b45:	8b 45 08             	mov    0x8(%ebp),%eax
  800b48:	8d 50 01             	lea    0x1(%eax),%edx
  800b4b:	89 55 08             	mov    %edx,0x8(%ebp)
  800b4e:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b51:	8d 4a 01             	lea    0x1(%edx),%ecx
  800b54:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800b57:	8a 12                	mov    (%edx),%dl
  800b59:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800b5b:	ff 4d 10             	decl   0x10(%ebp)
  800b5e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800b62:	74 09                	je     800b6d <strlcpy+0x3c>
  800b64:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b67:	8a 00                	mov    (%eax),%al
  800b69:	84 c0                	test   %al,%al
  800b6b:	75 d8                	jne    800b45 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800b6d:	8b 45 08             	mov    0x8(%ebp),%eax
  800b70:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800b73:	8b 55 08             	mov    0x8(%ebp),%edx
  800b76:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800b79:	29 c2                	sub    %eax,%edx
  800b7b:	89 d0                	mov    %edx,%eax
}
  800b7d:	c9                   	leave  
  800b7e:	c3                   	ret    

00800b7f <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800b7f:	55                   	push   %ebp
  800b80:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800b82:	eb 06                	jmp    800b8a <strcmp+0xb>
		p++, q++;
  800b84:	ff 45 08             	incl   0x8(%ebp)
  800b87:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800b8a:	8b 45 08             	mov    0x8(%ebp),%eax
  800b8d:	8a 00                	mov    (%eax),%al
  800b8f:	84 c0                	test   %al,%al
  800b91:	74 0e                	je     800ba1 <strcmp+0x22>
  800b93:	8b 45 08             	mov    0x8(%ebp),%eax
  800b96:	8a 10                	mov    (%eax),%dl
  800b98:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b9b:	8a 00                	mov    (%eax),%al
  800b9d:	38 c2                	cmp    %al,%dl
  800b9f:	74 e3                	je     800b84 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800ba1:	8b 45 08             	mov    0x8(%ebp),%eax
  800ba4:	8a 00                	mov    (%eax),%al
  800ba6:	0f b6 d0             	movzbl %al,%edx
  800ba9:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bac:	8a 00                	mov    (%eax),%al
  800bae:	0f b6 c0             	movzbl %al,%eax
  800bb1:	29 c2                	sub    %eax,%edx
  800bb3:	89 d0                	mov    %edx,%eax
}
  800bb5:	5d                   	pop    %ebp
  800bb6:	c3                   	ret    

00800bb7 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800bb7:	55                   	push   %ebp
  800bb8:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800bba:	eb 09                	jmp    800bc5 <strncmp+0xe>
		n--, p++, q++;
  800bbc:	ff 4d 10             	decl   0x10(%ebp)
  800bbf:	ff 45 08             	incl   0x8(%ebp)
  800bc2:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800bc5:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800bc9:	74 17                	je     800be2 <strncmp+0x2b>
  800bcb:	8b 45 08             	mov    0x8(%ebp),%eax
  800bce:	8a 00                	mov    (%eax),%al
  800bd0:	84 c0                	test   %al,%al
  800bd2:	74 0e                	je     800be2 <strncmp+0x2b>
  800bd4:	8b 45 08             	mov    0x8(%ebp),%eax
  800bd7:	8a 10                	mov    (%eax),%dl
  800bd9:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bdc:	8a 00                	mov    (%eax),%al
  800bde:	38 c2                	cmp    %al,%dl
  800be0:	74 da                	je     800bbc <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800be2:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800be6:	75 07                	jne    800bef <strncmp+0x38>
		return 0;
  800be8:	b8 00 00 00 00       	mov    $0x0,%eax
  800bed:	eb 14                	jmp    800c03 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800bef:	8b 45 08             	mov    0x8(%ebp),%eax
  800bf2:	8a 00                	mov    (%eax),%al
  800bf4:	0f b6 d0             	movzbl %al,%edx
  800bf7:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bfa:	8a 00                	mov    (%eax),%al
  800bfc:	0f b6 c0             	movzbl %al,%eax
  800bff:	29 c2                	sub    %eax,%edx
  800c01:	89 d0                	mov    %edx,%eax
}
  800c03:	5d                   	pop    %ebp
  800c04:	c3                   	ret    

00800c05 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800c05:	55                   	push   %ebp
  800c06:	89 e5                	mov    %esp,%ebp
  800c08:	83 ec 04             	sub    $0x4,%esp
  800c0b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c0e:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800c11:	eb 12                	jmp    800c25 <strchr+0x20>
		if (*s == c)
  800c13:	8b 45 08             	mov    0x8(%ebp),%eax
  800c16:	8a 00                	mov    (%eax),%al
  800c18:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800c1b:	75 05                	jne    800c22 <strchr+0x1d>
			return (char *) s;
  800c1d:	8b 45 08             	mov    0x8(%ebp),%eax
  800c20:	eb 11                	jmp    800c33 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800c22:	ff 45 08             	incl   0x8(%ebp)
  800c25:	8b 45 08             	mov    0x8(%ebp),%eax
  800c28:	8a 00                	mov    (%eax),%al
  800c2a:	84 c0                	test   %al,%al
  800c2c:	75 e5                	jne    800c13 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800c2e:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800c33:	c9                   	leave  
  800c34:	c3                   	ret    

00800c35 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800c35:	55                   	push   %ebp
  800c36:	89 e5                	mov    %esp,%ebp
  800c38:	83 ec 04             	sub    $0x4,%esp
  800c3b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c3e:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800c41:	eb 0d                	jmp    800c50 <strfind+0x1b>
		if (*s == c)
  800c43:	8b 45 08             	mov    0x8(%ebp),%eax
  800c46:	8a 00                	mov    (%eax),%al
  800c48:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800c4b:	74 0e                	je     800c5b <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800c4d:	ff 45 08             	incl   0x8(%ebp)
  800c50:	8b 45 08             	mov    0x8(%ebp),%eax
  800c53:	8a 00                	mov    (%eax),%al
  800c55:	84 c0                	test   %al,%al
  800c57:	75 ea                	jne    800c43 <strfind+0xe>
  800c59:	eb 01                	jmp    800c5c <strfind+0x27>
		if (*s == c)
			break;
  800c5b:	90                   	nop
	return (char *) s;
  800c5c:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800c5f:	c9                   	leave  
  800c60:	c3                   	ret    

00800c61 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800c61:	55                   	push   %ebp
  800c62:	89 e5                	mov    %esp,%ebp
  800c64:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800c67:	8b 45 08             	mov    0x8(%ebp),%eax
  800c6a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800c6d:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800c71:	76 63                	jbe    800cd6 <memset+0x75>
		uint64 data_block = c;
  800c73:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c76:	99                   	cltd   
  800c77:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c7a:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800c7d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c80:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c83:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800c87:	c1 e0 08             	shl    $0x8,%eax
  800c8a:	09 45 f0             	or     %eax,-0x10(%ebp)
  800c8d:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800c90:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c93:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c96:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800c9a:	c1 e0 10             	shl    $0x10,%eax
  800c9d:	09 45 f0             	or     %eax,-0x10(%ebp)
  800ca0:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800ca3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ca6:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800ca9:	89 c2                	mov    %eax,%edx
  800cab:	b8 00 00 00 00       	mov    $0x0,%eax
  800cb0:	09 45 f0             	or     %eax,-0x10(%ebp)
  800cb3:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800cb6:	eb 18                	jmp    800cd0 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800cb8:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800cbb:	8d 41 08             	lea    0x8(%ecx),%eax
  800cbe:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800cc1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800cc4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800cc7:	89 01                	mov    %eax,(%ecx)
  800cc9:	89 51 04             	mov    %edx,0x4(%ecx)
  800ccc:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800cd0:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800cd4:	77 e2                	ja     800cb8 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800cd6:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800cda:	74 23                	je     800cff <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800cdc:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800cdf:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800ce2:	eb 0e                	jmp    800cf2 <memset+0x91>
			*p8++ = (uint8)c;
  800ce4:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800ce7:	8d 50 01             	lea    0x1(%eax),%edx
  800cea:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800ced:	8b 55 0c             	mov    0xc(%ebp),%edx
  800cf0:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800cf2:	8b 45 10             	mov    0x10(%ebp),%eax
  800cf5:	8d 50 ff             	lea    -0x1(%eax),%edx
  800cf8:	89 55 10             	mov    %edx,0x10(%ebp)
  800cfb:	85 c0                	test   %eax,%eax
  800cfd:	75 e5                	jne    800ce4 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800cff:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800d02:	c9                   	leave  
  800d03:	c3                   	ret    

00800d04 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800d04:	55                   	push   %ebp
  800d05:	89 e5                	mov    %esp,%ebp
  800d07:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800d0a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d0d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800d10:	8b 45 08             	mov    0x8(%ebp),%eax
  800d13:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800d16:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800d1a:	76 24                	jbe    800d40 <memcpy+0x3c>
		while(n >= 8){
  800d1c:	eb 1c                	jmp    800d3a <memcpy+0x36>
			*d64 = *s64;
  800d1e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d21:	8b 50 04             	mov    0x4(%eax),%edx
  800d24:	8b 00                	mov    (%eax),%eax
  800d26:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  800d29:	89 01                	mov    %eax,(%ecx)
  800d2b:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  800d2e:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  800d32:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  800d36:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  800d3a:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800d3e:	77 de                	ja     800d1e <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  800d40:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800d44:	74 31                	je     800d77 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  800d46:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d49:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  800d4c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800d4f:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  800d52:	eb 16                	jmp    800d6a <memcpy+0x66>
			*d8++ = *s8++;
  800d54:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d57:	8d 50 01             	lea    0x1(%eax),%edx
  800d5a:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800d5d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d60:	8d 4a 01             	lea    0x1(%edx),%ecx
  800d63:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  800d66:	8a 12                	mov    (%edx),%dl
  800d68:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  800d6a:	8b 45 10             	mov    0x10(%ebp),%eax
  800d6d:	8d 50 ff             	lea    -0x1(%eax),%edx
  800d70:	89 55 10             	mov    %edx,0x10(%ebp)
  800d73:	85 c0                	test   %eax,%eax
  800d75:	75 dd                	jne    800d54 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  800d77:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800d7a:	c9                   	leave  
  800d7b:	c3                   	ret    

00800d7c <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  800d7c:	55                   	push   %ebp
  800d7d:	89 e5                	mov    %esp,%ebp
  800d7f:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  800d82:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d85:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  800d88:	8b 45 08             	mov    0x8(%ebp),%eax
  800d8b:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  800d8e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d91:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800d94:	73 50                	jae    800de6 <memmove+0x6a>
  800d96:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800d99:	8b 45 10             	mov    0x10(%ebp),%eax
  800d9c:	01 d0                	add    %edx,%eax
  800d9e:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800da1:	76 43                	jbe    800de6 <memmove+0x6a>
		s += n;
  800da3:	8b 45 10             	mov    0x10(%ebp),%eax
  800da6:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  800da9:	8b 45 10             	mov    0x10(%ebp),%eax
  800dac:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  800daf:	eb 10                	jmp    800dc1 <memmove+0x45>
			*--d = *--s;
  800db1:	ff 4d f8             	decl   -0x8(%ebp)
  800db4:	ff 4d fc             	decl   -0x4(%ebp)
  800db7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800dba:	8a 10                	mov    (%eax),%dl
  800dbc:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800dbf:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  800dc1:	8b 45 10             	mov    0x10(%ebp),%eax
  800dc4:	8d 50 ff             	lea    -0x1(%eax),%edx
  800dc7:	89 55 10             	mov    %edx,0x10(%ebp)
  800dca:	85 c0                	test   %eax,%eax
  800dcc:	75 e3                	jne    800db1 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  800dce:	eb 23                	jmp    800df3 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  800dd0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800dd3:	8d 50 01             	lea    0x1(%eax),%edx
  800dd6:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800dd9:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800ddc:	8d 4a 01             	lea    0x1(%edx),%ecx
  800ddf:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  800de2:	8a 12                	mov    (%edx),%dl
  800de4:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  800de6:	8b 45 10             	mov    0x10(%ebp),%eax
  800de9:	8d 50 ff             	lea    -0x1(%eax),%edx
  800dec:	89 55 10             	mov    %edx,0x10(%ebp)
  800def:	85 c0                	test   %eax,%eax
  800df1:	75 dd                	jne    800dd0 <memmove+0x54>
			*d++ = *s++;

	return dst;
  800df3:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800df6:	c9                   	leave  
  800df7:	c3                   	ret    

00800df8 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  800df8:	55                   	push   %ebp
  800df9:	89 e5                	mov    %esp,%ebp
  800dfb:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  800dfe:	8b 45 08             	mov    0x8(%ebp),%eax
  800e01:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  800e04:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e07:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  800e0a:	eb 2a                	jmp    800e36 <memcmp+0x3e>
		if (*s1 != *s2)
  800e0c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e0f:	8a 10                	mov    (%eax),%dl
  800e11:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e14:	8a 00                	mov    (%eax),%al
  800e16:	38 c2                	cmp    %al,%dl
  800e18:	74 16                	je     800e30 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  800e1a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e1d:	8a 00                	mov    (%eax),%al
  800e1f:	0f b6 d0             	movzbl %al,%edx
  800e22:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e25:	8a 00                	mov    (%eax),%al
  800e27:	0f b6 c0             	movzbl %al,%eax
  800e2a:	29 c2                	sub    %eax,%edx
  800e2c:	89 d0                	mov    %edx,%eax
  800e2e:	eb 18                	jmp    800e48 <memcmp+0x50>
		s1++, s2++;
  800e30:	ff 45 fc             	incl   -0x4(%ebp)
  800e33:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  800e36:	8b 45 10             	mov    0x10(%ebp),%eax
  800e39:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e3c:	89 55 10             	mov    %edx,0x10(%ebp)
  800e3f:	85 c0                	test   %eax,%eax
  800e41:	75 c9                	jne    800e0c <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  800e43:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800e48:	c9                   	leave  
  800e49:	c3                   	ret    

00800e4a <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  800e4a:	55                   	push   %ebp
  800e4b:	89 e5                	mov    %esp,%ebp
  800e4d:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  800e50:	8b 55 08             	mov    0x8(%ebp),%edx
  800e53:	8b 45 10             	mov    0x10(%ebp),%eax
  800e56:	01 d0                	add    %edx,%eax
  800e58:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  800e5b:	eb 15                	jmp    800e72 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  800e5d:	8b 45 08             	mov    0x8(%ebp),%eax
  800e60:	8a 00                	mov    (%eax),%al
  800e62:	0f b6 d0             	movzbl %al,%edx
  800e65:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e68:	0f b6 c0             	movzbl %al,%eax
  800e6b:	39 c2                	cmp    %eax,%edx
  800e6d:	74 0d                	je     800e7c <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  800e6f:	ff 45 08             	incl   0x8(%ebp)
  800e72:	8b 45 08             	mov    0x8(%ebp),%eax
  800e75:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  800e78:	72 e3                	jb     800e5d <memfind+0x13>
  800e7a:	eb 01                	jmp    800e7d <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  800e7c:	90                   	nop
	return (void *) s;
  800e7d:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800e80:	c9                   	leave  
  800e81:	c3                   	ret    

00800e82 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  800e82:	55                   	push   %ebp
  800e83:	89 e5                	mov    %esp,%ebp
  800e85:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  800e88:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  800e8f:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  800e96:	eb 03                	jmp    800e9b <strtol+0x19>
		s++;
  800e98:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  800e9b:	8b 45 08             	mov    0x8(%ebp),%eax
  800e9e:	8a 00                	mov    (%eax),%al
  800ea0:	3c 20                	cmp    $0x20,%al
  800ea2:	74 f4                	je     800e98 <strtol+0x16>
  800ea4:	8b 45 08             	mov    0x8(%ebp),%eax
  800ea7:	8a 00                	mov    (%eax),%al
  800ea9:	3c 09                	cmp    $0x9,%al
  800eab:	74 eb                	je     800e98 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  800ead:	8b 45 08             	mov    0x8(%ebp),%eax
  800eb0:	8a 00                	mov    (%eax),%al
  800eb2:	3c 2b                	cmp    $0x2b,%al
  800eb4:	75 05                	jne    800ebb <strtol+0x39>
		s++;
  800eb6:	ff 45 08             	incl   0x8(%ebp)
  800eb9:	eb 13                	jmp    800ece <strtol+0x4c>
	else if (*s == '-')
  800ebb:	8b 45 08             	mov    0x8(%ebp),%eax
  800ebe:	8a 00                	mov    (%eax),%al
  800ec0:	3c 2d                	cmp    $0x2d,%al
  800ec2:	75 0a                	jne    800ece <strtol+0x4c>
		s++, neg = 1;
  800ec4:	ff 45 08             	incl   0x8(%ebp)
  800ec7:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  800ece:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ed2:	74 06                	je     800eda <strtol+0x58>
  800ed4:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  800ed8:	75 20                	jne    800efa <strtol+0x78>
  800eda:	8b 45 08             	mov    0x8(%ebp),%eax
  800edd:	8a 00                	mov    (%eax),%al
  800edf:	3c 30                	cmp    $0x30,%al
  800ee1:	75 17                	jne    800efa <strtol+0x78>
  800ee3:	8b 45 08             	mov    0x8(%ebp),%eax
  800ee6:	40                   	inc    %eax
  800ee7:	8a 00                	mov    (%eax),%al
  800ee9:	3c 78                	cmp    $0x78,%al
  800eeb:	75 0d                	jne    800efa <strtol+0x78>
		s += 2, base = 16;
  800eed:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  800ef1:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  800ef8:	eb 28                	jmp    800f22 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  800efa:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800efe:	75 15                	jne    800f15 <strtol+0x93>
  800f00:	8b 45 08             	mov    0x8(%ebp),%eax
  800f03:	8a 00                	mov    (%eax),%al
  800f05:	3c 30                	cmp    $0x30,%al
  800f07:	75 0c                	jne    800f15 <strtol+0x93>
		s++, base = 8;
  800f09:	ff 45 08             	incl   0x8(%ebp)
  800f0c:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  800f13:	eb 0d                	jmp    800f22 <strtol+0xa0>
	else if (base == 0)
  800f15:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f19:	75 07                	jne    800f22 <strtol+0xa0>
		base = 10;
  800f1b:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  800f22:	8b 45 08             	mov    0x8(%ebp),%eax
  800f25:	8a 00                	mov    (%eax),%al
  800f27:	3c 2f                	cmp    $0x2f,%al
  800f29:	7e 19                	jle    800f44 <strtol+0xc2>
  800f2b:	8b 45 08             	mov    0x8(%ebp),%eax
  800f2e:	8a 00                	mov    (%eax),%al
  800f30:	3c 39                	cmp    $0x39,%al
  800f32:	7f 10                	jg     800f44 <strtol+0xc2>
			dig = *s - '0';
  800f34:	8b 45 08             	mov    0x8(%ebp),%eax
  800f37:	8a 00                	mov    (%eax),%al
  800f39:	0f be c0             	movsbl %al,%eax
  800f3c:	83 e8 30             	sub    $0x30,%eax
  800f3f:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800f42:	eb 42                	jmp    800f86 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  800f44:	8b 45 08             	mov    0x8(%ebp),%eax
  800f47:	8a 00                	mov    (%eax),%al
  800f49:	3c 60                	cmp    $0x60,%al
  800f4b:	7e 19                	jle    800f66 <strtol+0xe4>
  800f4d:	8b 45 08             	mov    0x8(%ebp),%eax
  800f50:	8a 00                	mov    (%eax),%al
  800f52:	3c 7a                	cmp    $0x7a,%al
  800f54:	7f 10                	jg     800f66 <strtol+0xe4>
			dig = *s - 'a' + 10;
  800f56:	8b 45 08             	mov    0x8(%ebp),%eax
  800f59:	8a 00                	mov    (%eax),%al
  800f5b:	0f be c0             	movsbl %al,%eax
  800f5e:	83 e8 57             	sub    $0x57,%eax
  800f61:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800f64:	eb 20                	jmp    800f86 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  800f66:	8b 45 08             	mov    0x8(%ebp),%eax
  800f69:	8a 00                	mov    (%eax),%al
  800f6b:	3c 40                	cmp    $0x40,%al
  800f6d:	7e 39                	jle    800fa8 <strtol+0x126>
  800f6f:	8b 45 08             	mov    0x8(%ebp),%eax
  800f72:	8a 00                	mov    (%eax),%al
  800f74:	3c 5a                	cmp    $0x5a,%al
  800f76:	7f 30                	jg     800fa8 <strtol+0x126>
			dig = *s - 'A' + 10;
  800f78:	8b 45 08             	mov    0x8(%ebp),%eax
  800f7b:	8a 00                	mov    (%eax),%al
  800f7d:	0f be c0             	movsbl %al,%eax
  800f80:	83 e8 37             	sub    $0x37,%eax
  800f83:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  800f86:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800f89:	3b 45 10             	cmp    0x10(%ebp),%eax
  800f8c:	7d 19                	jge    800fa7 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  800f8e:	ff 45 08             	incl   0x8(%ebp)
  800f91:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800f94:	0f af 45 10          	imul   0x10(%ebp),%eax
  800f98:	89 c2                	mov    %eax,%edx
  800f9a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800f9d:	01 d0                	add    %edx,%eax
  800f9f:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  800fa2:	e9 7b ff ff ff       	jmp    800f22 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  800fa7:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  800fa8:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800fac:	74 08                	je     800fb6 <strtol+0x134>
		*endptr = (char *) s;
  800fae:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fb1:	8b 55 08             	mov    0x8(%ebp),%edx
  800fb4:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  800fb6:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  800fba:	74 07                	je     800fc3 <strtol+0x141>
  800fbc:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800fbf:	f7 d8                	neg    %eax
  800fc1:	eb 03                	jmp    800fc6 <strtol+0x144>
  800fc3:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800fc6:	c9                   	leave  
  800fc7:	c3                   	ret    

00800fc8 <ltostr>:

void
ltostr(long value, char *str)
{
  800fc8:	55                   	push   %ebp
  800fc9:	89 e5                	mov    %esp,%ebp
  800fcb:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  800fce:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  800fd5:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  800fdc:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800fe0:	79 13                	jns    800ff5 <ltostr+0x2d>
	{
		neg = 1;
  800fe2:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  800fe9:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fec:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  800fef:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  800ff2:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  800ff5:	8b 45 08             	mov    0x8(%ebp),%eax
  800ff8:	b9 0a 00 00 00       	mov    $0xa,%ecx
  800ffd:	99                   	cltd   
  800ffe:	f7 f9                	idiv   %ecx
  801000:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801003:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801006:	8d 50 01             	lea    0x1(%eax),%edx
  801009:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80100c:	89 c2                	mov    %eax,%edx
  80100e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801011:	01 d0                	add    %edx,%eax
  801013:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801016:	83 c2 30             	add    $0x30,%edx
  801019:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  80101b:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80101e:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801023:	f7 e9                	imul   %ecx
  801025:	c1 fa 02             	sar    $0x2,%edx
  801028:	89 c8                	mov    %ecx,%eax
  80102a:	c1 f8 1f             	sar    $0x1f,%eax
  80102d:	29 c2                	sub    %eax,%edx
  80102f:	89 d0                	mov    %edx,%eax
  801031:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801034:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801038:	75 bb                	jne    800ff5 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  80103a:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801041:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801044:	48                   	dec    %eax
  801045:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801048:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80104c:	74 3d                	je     80108b <ltostr+0xc3>
		start = 1 ;
  80104e:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801055:	eb 34                	jmp    80108b <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801057:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80105a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80105d:	01 d0                	add    %edx,%eax
  80105f:	8a 00                	mov    (%eax),%al
  801061:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801064:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801067:	8b 45 0c             	mov    0xc(%ebp),%eax
  80106a:	01 c2                	add    %eax,%edx
  80106c:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  80106f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801072:	01 c8                	add    %ecx,%eax
  801074:	8a 00                	mov    (%eax),%al
  801076:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801078:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80107b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80107e:	01 c2                	add    %eax,%edx
  801080:	8a 45 eb             	mov    -0x15(%ebp),%al
  801083:	88 02                	mov    %al,(%edx)
		start++ ;
  801085:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801088:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  80108b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80108e:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801091:	7c c4                	jl     801057 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801093:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801096:	8b 45 0c             	mov    0xc(%ebp),%eax
  801099:	01 d0                	add    %edx,%eax
  80109b:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  80109e:	90                   	nop
  80109f:	c9                   	leave  
  8010a0:	c3                   	ret    

008010a1 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  8010a1:	55                   	push   %ebp
  8010a2:	89 e5                	mov    %esp,%ebp
  8010a4:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  8010a7:	ff 75 08             	pushl  0x8(%ebp)
  8010aa:	e8 c4 f9 ff ff       	call   800a73 <strlen>
  8010af:	83 c4 04             	add    $0x4,%esp
  8010b2:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  8010b5:	ff 75 0c             	pushl  0xc(%ebp)
  8010b8:	e8 b6 f9 ff ff       	call   800a73 <strlen>
  8010bd:	83 c4 04             	add    $0x4,%esp
  8010c0:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  8010c3:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8010ca:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8010d1:	eb 17                	jmp    8010ea <strcconcat+0x49>
		final[s] = str1[s] ;
  8010d3:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8010d6:	8b 45 10             	mov    0x10(%ebp),%eax
  8010d9:	01 c2                	add    %eax,%edx
  8010db:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8010de:	8b 45 08             	mov    0x8(%ebp),%eax
  8010e1:	01 c8                	add    %ecx,%eax
  8010e3:	8a 00                	mov    (%eax),%al
  8010e5:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  8010e7:	ff 45 fc             	incl   -0x4(%ebp)
  8010ea:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010ed:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8010f0:	7c e1                	jl     8010d3 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  8010f2:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  8010f9:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801100:	eb 1f                	jmp    801121 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801102:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801105:	8d 50 01             	lea    0x1(%eax),%edx
  801108:	89 55 fc             	mov    %edx,-0x4(%ebp)
  80110b:	89 c2                	mov    %eax,%edx
  80110d:	8b 45 10             	mov    0x10(%ebp),%eax
  801110:	01 c2                	add    %eax,%edx
  801112:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801115:	8b 45 0c             	mov    0xc(%ebp),%eax
  801118:	01 c8                	add    %ecx,%eax
  80111a:	8a 00                	mov    (%eax),%al
  80111c:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  80111e:	ff 45 f8             	incl   -0x8(%ebp)
  801121:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801124:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801127:	7c d9                	jl     801102 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801129:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80112c:	8b 45 10             	mov    0x10(%ebp),%eax
  80112f:	01 d0                	add    %edx,%eax
  801131:	c6 00 00             	movb   $0x0,(%eax)
}
  801134:	90                   	nop
  801135:	c9                   	leave  
  801136:	c3                   	ret    

00801137 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801137:	55                   	push   %ebp
  801138:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  80113a:	8b 45 14             	mov    0x14(%ebp),%eax
  80113d:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801143:	8b 45 14             	mov    0x14(%ebp),%eax
  801146:	8b 00                	mov    (%eax),%eax
  801148:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80114f:	8b 45 10             	mov    0x10(%ebp),%eax
  801152:	01 d0                	add    %edx,%eax
  801154:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  80115a:	eb 0c                	jmp    801168 <strsplit+0x31>
			*string++ = 0;
  80115c:	8b 45 08             	mov    0x8(%ebp),%eax
  80115f:	8d 50 01             	lea    0x1(%eax),%edx
  801162:	89 55 08             	mov    %edx,0x8(%ebp)
  801165:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801168:	8b 45 08             	mov    0x8(%ebp),%eax
  80116b:	8a 00                	mov    (%eax),%al
  80116d:	84 c0                	test   %al,%al
  80116f:	74 18                	je     801189 <strsplit+0x52>
  801171:	8b 45 08             	mov    0x8(%ebp),%eax
  801174:	8a 00                	mov    (%eax),%al
  801176:	0f be c0             	movsbl %al,%eax
  801179:	50                   	push   %eax
  80117a:	ff 75 0c             	pushl  0xc(%ebp)
  80117d:	e8 83 fa ff ff       	call   800c05 <strchr>
  801182:	83 c4 08             	add    $0x8,%esp
  801185:	85 c0                	test   %eax,%eax
  801187:	75 d3                	jne    80115c <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801189:	8b 45 08             	mov    0x8(%ebp),%eax
  80118c:	8a 00                	mov    (%eax),%al
  80118e:	84 c0                	test   %al,%al
  801190:	74 5a                	je     8011ec <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801192:	8b 45 14             	mov    0x14(%ebp),%eax
  801195:	8b 00                	mov    (%eax),%eax
  801197:	83 f8 0f             	cmp    $0xf,%eax
  80119a:	75 07                	jne    8011a3 <strsplit+0x6c>
		{
			return 0;
  80119c:	b8 00 00 00 00       	mov    $0x0,%eax
  8011a1:	eb 66                	jmp    801209 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  8011a3:	8b 45 14             	mov    0x14(%ebp),%eax
  8011a6:	8b 00                	mov    (%eax),%eax
  8011a8:	8d 48 01             	lea    0x1(%eax),%ecx
  8011ab:	8b 55 14             	mov    0x14(%ebp),%edx
  8011ae:	89 0a                	mov    %ecx,(%edx)
  8011b0:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8011b7:	8b 45 10             	mov    0x10(%ebp),%eax
  8011ba:	01 c2                	add    %eax,%edx
  8011bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8011bf:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  8011c1:	eb 03                	jmp    8011c6 <strsplit+0x8f>
			string++;
  8011c3:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  8011c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8011c9:	8a 00                	mov    (%eax),%al
  8011cb:	84 c0                	test   %al,%al
  8011cd:	74 8b                	je     80115a <strsplit+0x23>
  8011cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8011d2:	8a 00                	mov    (%eax),%al
  8011d4:	0f be c0             	movsbl %al,%eax
  8011d7:	50                   	push   %eax
  8011d8:	ff 75 0c             	pushl  0xc(%ebp)
  8011db:	e8 25 fa ff ff       	call   800c05 <strchr>
  8011e0:	83 c4 08             	add    $0x8,%esp
  8011e3:	85 c0                	test   %eax,%eax
  8011e5:	74 dc                	je     8011c3 <strsplit+0x8c>
			string++;
	}
  8011e7:	e9 6e ff ff ff       	jmp    80115a <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  8011ec:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  8011ed:	8b 45 14             	mov    0x14(%ebp),%eax
  8011f0:	8b 00                	mov    (%eax),%eax
  8011f2:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8011f9:	8b 45 10             	mov    0x10(%ebp),%eax
  8011fc:	01 d0                	add    %edx,%eax
  8011fe:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801204:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801209:	c9                   	leave  
  80120a:	c3                   	ret    

0080120b <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  80120b:	55                   	push   %ebp
  80120c:	89 e5                	mov    %esp,%ebp
  80120e:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801211:	8b 45 08             	mov    0x8(%ebp),%eax
  801214:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801217:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80121e:	eb 4a                	jmp    80126a <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801220:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801223:	8b 45 08             	mov    0x8(%ebp),%eax
  801226:	01 c2                	add    %eax,%edx
  801228:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80122b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80122e:	01 c8                	add    %ecx,%eax
  801230:	8a 00                	mov    (%eax),%al
  801232:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801234:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801237:	8b 45 0c             	mov    0xc(%ebp),%eax
  80123a:	01 d0                	add    %edx,%eax
  80123c:	8a 00                	mov    (%eax),%al
  80123e:	3c 40                	cmp    $0x40,%al
  801240:	7e 25                	jle    801267 <str2lower+0x5c>
  801242:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801245:	8b 45 0c             	mov    0xc(%ebp),%eax
  801248:	01 d0                	add    %edx,%eax
  80124a:	8a 00                	mov    (%eax),%al
  80124c:	3c 5a                	cmp    $0x5a,%al
  80124e:	7f 17                	jg     801267 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801250:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801253:	8b 45 08             	mov    0x8(%ebp),%eax
  801256:	01 d0                	add    %edx,%eax
  801258:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80125b:	8b 55 08             	mov    0x8(%ebp),%edx
  80125e:	01 ca                	add    %ecx,%edx
  801260:	8a 12                	mov    (%edx),%dl
  801262:	83 c2 20             	add    $0x20,%edx
  801265:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801267:	ff 45 fc             	incl   -0x4(%ebp)
  80126a:	ff 75 0c             	pushl  0xc(%ebp)
  80126d:	e8 01 f8 ff ff       	call   800a73 <strlen>
  801272:	83 c4 04             	add    $0x4,%esp
  801275:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801278:	7f a6                	jg     801220 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  80127a:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80127d:	c9                   	leave  
  80127e:	c3                   	ret    

0080127f <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  80127f:	55                   	push   %ebp
  801280:	89 e5                	mov    %esp,%ebp
  801282:	57                   	push   %edi
  801283:	56                   	push   %esi
  801284:	53                   	push   %ebx
  801285:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801288:	8b 45 08             	mov    0x8(%ebp),%eax
  80128b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80128e:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801291:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801294:	8b 7d 18             	mov    0x18(%ebp),%edi
  801297:	8b 75 1c             	mov    0x1c(%ebp),%esi
  80129a:	cd 30                	int    $0x30
  80129c:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  80129f:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8012a2:	83 c4 10             	add    $0x10,%esp
  8012a5:	5b                   	pop    %ebx
  8012a6:	5e                   	pop    %esi
  8012a7:	5f                   	pop    %edi
  8012a8:	5d                   	pop    %ebp
  8012a9:	c3                   	ret    

008012aa <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  8012aa:	55                   	push   %ebp
  8012ab:	89 e5                	mov    %esp,%ebp
  8012ad:	83 ec 04             	sub    $0x4,%esp
  8012b0:	8b 45 10             	mov    0x10(%ebp),%eax
  8012b3:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  8012b6:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8012b9:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8012bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8012c0:	6a 00                	push   $0x0
  8012c2:	51                   	push   %ecx
  8012c3:	52                   	push   %edx
  8012c4:	ff 75 0c             	pushl  0xc(%ebp)
  8012c7:	50                   	push   %eax
  8012c8:	6a 00                	push   $0x0
  8012ca:	e8 b0 ff ff ff       	call   80127f <syscall>
  8012cf:	83 c4 18             	add    $0x18,%esp
}
  8012d2:	90                   	nop
  8012d3:	c9                   	leave  
  8012d4:	c3                   	ret    

008012d5 <sys_cgetc>:

int
sys_cgetc(void)
{
  8012d5:	55                   	push   %ebp
  8012d6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8012d8:	6a 00                	push   $0x0
  8012da:	6a 00                	push   $0x0
  8012dc:	6a 00                	push   $0x0
  8012de:	6a 00                	push   $0x0
  8012e0:	6a 00                	push   $0x0
  8012e2:	6a 02                	push   $0x2
  8012e4:	e8 96 ff ff ff       	call   80127f <syscall>
  8012e9:	83 c4 18             	add    $0x18,%esp
}
  8012ec:	c9                   	leave  
  8012ed:	c3                   	ret    

008012ee <sys_lock_cons>:

void sys_lock_cons(void)
{
  8012ee:	55                   	push   %ebp
  8012ef:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  8012f1:	6a 00                	push   $0x0
  8012f3:	6a 00                	push   $0x0
  8012f5:	6a 00                	push   $0x0
  8012f7:	6a 00                	push   $0x0
  8012f9:	6a 00                	push   $0x0
  8012fb:	6a 03                	push   $0x3
  8012fd:	e8 7d ff ff ff       	call   80127f <syscall>
  801302:	83 c4 18             	add    $0x18,%esp
}
  801305:	90                   	nop
  801306:	c9                   	leave  
  801307:	c3                   	ret    

00801308 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801308:	55                   	push   %ebp
  801309:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  80130b:	6a 00                	push   $0x0
  80130d:	6a 00                	push   $0x0
  80130f:	6a 00                	push   $0x0
  801311:	6a 00                	push   $0x0
  801313:	6a 00                	push   $0x0
  801315:	6a 04                	push   $0x4
  801317:	e8 63 ff ff ff       	call   80127f <syscall>
  80131c:	83 c4 18             	add    $0x18,%esp
}
  80131f:	90                   	nop
  801320:	c9                   	leave  
  801321:	c3                   	ret    

00801322 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801322:	55                   	push   %ebp
  801323:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801325:	8b 55 0c             	mov    0xc(%ebp),%edx
  801328:	8b 45 08             	mov    0x8(%ebp),%eax
  80132b:	6a 00                	push   $0x0
  80132d:	6a 00                	push   $0x0
  80132f:	6a 00                	push   $0x0
  801331:	52                   	push   %edx
  801332:	50                   	push   %eax
  801333:	6a 08                	push   $0x8
  801335:	e8 45 ff ff ff       	call   80127f <syscall>
  80133a:	83 c4 18             	add    $0x18,%esp
}
  80133d:	c9                   	leave  
  80133e:	c3                   	ret    

0080133f <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  80133f:	55                   	push   %ebp
  801340:	89 e5                	mov    %esp,%ebp
  801342:	56                   	push   %esi
  801343:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801344:	8b 75 18             	mov    0x18(%ebp),%esi
  801347:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80134a:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80134d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801350:	8b 45 08             	mov    0x8(%ebp),%eax
  801353:	56                   	push   %esi
  801354:	53                   	push   %ebx
  801355:	51                   	push   %ecx
  801356:	52                   	push   %edx
  801357:	50                   	push   %eax
  801358:	6a 09                	push   $0x9
  80135a:	e8 20 ff ff ff       	call   80127f <syscall>
  80135f:	83 c4 18             	add    $0x18,%esp
}
  801362:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801365:	5b                   	pop    %ebx
  801366:	5e                   	pop    %esi
  801367:	5d                   	pop    %ebp
  801368:	c3                   	ret    

00801369 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801369:	55                   	push   %ebp
  80136a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  80136c:	6a 00                	push   $0x0
  80136e:	6a 00                	push   $0x0
  801370:	6a 00                	push   $0x0
  801372:	6a 00                	push   $0x0
  801374:	ff 75 08             	pushl  0x8(%ebp)
  801377:	6a 0a                	push   $0xa
  801379:	e8 01 ff ff ff       	call   80127f <syscall>
  80137e:	83 c4 18             	add    $0x18,%esp
}
  801381:	c9                   	leave  
  801382:	c3                   	ret    

00801383 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801383:	55                   	push   %ebp
  801384:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801386:	6a 00                	push   $0x0
  801388:	6a 00                	push   $0x0
  80138a:	6a 00                	push   $0x0
  80138c:	ff 75 0c             	pushl  0xc(%ebp)
  80138f:	ff 75 08             	pushl  0x8(%ebp)
  801392:	6a 0b                	push   $0xb
  801394:	e8 e6 fe ff ff       	call   80127f <syscall>
  801399:	83 c4 18             	add    $0x18,%esp
}
  80139c:	c9                   	leave  
  80139d:	c3                   	ret    

0080139e <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  80139e:	55                   	push   %ebp
  80139f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8013a1:	6a 00                	push   $0x0
  8013a3:	6a 00                	push   $0x0
  8013a5:	6a 00                	push   $0x0
  8013a7:	6a 00                	push   $0x0
  8013a9:	6a 00                	push   $0x0
  8013ab:	6a 0c                	push   $0xc
  8013ad:	e8 cd fe ff ff       	call   80127f <syscall>
  8013b2:	83 c4 18             	add    $0x18,%esp
}
  8013b5:	c9                   	leave  
  8013b6:	c3                   	ret    

008013b7 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8013b7:	55                   	push   %ebp
  8013b8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8013ba:	6a 00                	push   $0x0
  8013bc:	6a 00                	push   $0x0
  8013be:	6a 00                	push   $0x0
  8013c0:	6a 00                	push   $0x0
  8013c2:	6a 00                	push   $0x0
  8013c4:	6a 0d                	push   $0xd
  8013c6:	e8 b4 fe ff ff       	call   80127f <syscall>
  8013cb:	83 c4 18             	add    $0x18,%esp
}
  8013ce:	c9                   	leave  
  8013cf:	c3                   	ret    

008013d0 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  8013d0:	55                   	push   %ebp
  8013d1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  8013d3:	6a 00                	push   $0x0
  8013d5:	6a 00                	push   $0x0
  8013d7:	6a 00                	push   $0x0
  8013d9:	6a 00                	push   $0x0
  8013db:	6a 00                	push   $0x0
  8013dd:	6a 0e                	push   $0xe
  8013df:	e8 9b fe ff ff       	call   80127f <syscall>
  8013e4:	83 c4 18             	add    $0x18,%esp
}
  8013e7:	c9                   	leave  
  8013e8:	c3                   	ret    

008013e9 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8013e9:	55                   	push   %ebp
  8013ea:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  8013ec:	6a 00                	push   $0x0
  8013ee:	6a 00                	push   $0x0
  8013f0:	6a 00                	push   $0x0
  8013f2:	6a 00                	push   $0x0
  8013f4:	6a 00                	push   $0x0
  8013f6:	6a 0f                	push   $0xf
  8013f8:	e8 82 fe ff ff       	call   80127f <syscall>
  8013fd:	83 c4 18             	add    $0x18,%esp
}
  801400:	c9                   	leave  
  801401:	c3                   	ret    

00801402 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801402:	55                   	push   %ebp
  801403:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801405:	6a 00                	push   $0x0
  801407:	6a 00                	push   $0x0
  801409:	6a 00                	push   $0x0
  80140b:	6a 00                	push   $0x0
  80140d:	ff 75 08             	pushl  0x8(%ebp)
  801410:	6a 10                	push   $0x10
  801412:	e8 68 fe ff ff       	call   80127f <syscall>
  801417:	83 c4 18             	add    $0x18,%esp
}
  80141a:	c9                   	leave  
  80141b:	c3                   	ret    

0080141c <sys_scarce_memory>:

void sys_scarce_memory()
{
  80141c:	55                   	push   %ebp
  80141d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  80141f:	6a 00                	push   $0x0
  801421:	6a 00                	push   $0x0
  801423:	6a 00                	push   $0x0
  801425:	6a 00                	push   $0x0
  801427:	6a 00                	push   $0x0
  801429:	6a 11                	push   $0x11
  80142b:	e8 4f fe ff ff       	call   80127f <syscall>
  801430:	83 c4 18             	add    $0x18,%esp
}
  801433:	90                   	nop
  801434:	c9                   	leave  
  801435:	c3                   	ret    

00801436 <sys_cputc>:

void
sys_cputc(const char c)
{
  801436:	55                   	push   %ebp
  801437:	89 e5                	mov    %esp,%ebp
  801439:	83 ec 04             	sub    $0x4,%esp
  80143c:	8b 45 08             	mov    0x8(%ebp),%eax
  80143f:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801442:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801446:	6a 00                	push   $0x0
  801448:	6a 00                	push   $0x0
  80144a:	6a 00                	push   $0x0
  80144c:	6a 00                	push   $0x0
  80144e:	50                   	push   %eax
  80144f:	6a 01                	push   $0x1
  801451:	e8 29 fe ff ff       	call   80127f <syscall>
  801456:	83 c4 18             	add    $0x18,%esp
}
  801459:	90                   	nop
  80145a:	c9                   	leave  
  80145b:	c3                   	ret    

0080145c <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  80145c:	55                   	push   %ebp
  80145d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  80145f:	6a 00                	push   $0x0
  801461:	6a 00                	push   $0x0
  801463:	6a 00                	push   $0x0
  801465:	6a 00                	push   $0x0
  801467:	6a 00                	push   $0x0
  801469:	6a 14                	push   $0x14
  80146b:	e8 0f fe ff ff       	call   80127f <syscall>
  801470:	83 c4 18             	add    $0x18,%esp
}
  801473:	90                   	nop
  801474:	c9                   	leave  
  801475:	c3                   	ret    

00801476 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801476:	55                   	push   %ebp
  801477:	89 e5                	mov    %esp,%ebp
  801479:	83 ec 04             	sub    $0x4,%esp
  80147c:	8b 45 10             	mov    0x10(%ebp),%eax
  80147f:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801482:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801485:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801489:	8b 45 08             	mov    0x8(%ebp),%eax
  80148c:	6a 00                	push   $0x0
  80148e:	51                   	push   %ecx
  80148f:	52                   	push   %edx
  801490:	ff 75 0c             	pushl  0xc(%ebp)
  801493:	50                   	push   %eax
  801494:	6a 15                	push   $0x15
  801496:	e8 e4 fd ff ff       	call   80127f <syscall>
  80149b:	83 c4 18             	add    $0x18,%esp
}
  80149e:	c9                   	leave  
  80149f:	c3                   	ret    

008014a0 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8014a0:	55                   	push   %ebp
  8014a1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8014a3:	8b 55 10             	mov    0x10(%ebp),%edx
  8014a6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014a9:	6a 00                	push   $0x0
  8014ab:	6a 00                	push   $0x0
  8014ad:	52                   	push   %edx
  8014ae:	50                   	push   %eax
  8014af:	ff 75 08             	pushl  0x8(%ebp)
  8014b2:	6a 16                	push   $0x16
  8014b4:	e8 c6 fd ff ff       	call   80127f <syscall>
  8014b9:	83 c4 18             	add    $0x18,%esp
}
  8014bc:	c9                   	leave  
  8014bd:	c3                   	ret    

008014be <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8014be:	55                   	push   %ebp
  8014bf:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8014c1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8014c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8014c7:	6a 00                	push   $0x0
  8014c9:	6a 00                	push   $0x0
  8014cb:	6a 00                	push   $0x0
  8014cd:	52                   	push   %edx
  8014ce:	50                   	push   %eax
  8014cf:	6a 17                	push   $0x17
  8014d1:	e8 a9 fd ff ff       	call   80127f <syscall>
  8014d6:	83 c4 18             	add    $0x18,%esp
}
  8014d9:	c9                   	leave  
  8014da:	c3                   	ret    

008014db <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  8014db:	55                   	push   %ebp
  8014dc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8014de:	8b 55 0c             	mov    0xc(%ebp),%edx
  8014e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8014e4:	6a 00                	push   $0x0
  8014e6:	6a 00                	push   $0x0
  8014e8:	6a 00                	push   $0x0
  8014ea:	52                   	push   %edx
  8014eb:	50                   	push   %eax
  8014ec:	6a 18                	push   $0x18
  8014ee:	e8 8c fd ff ff       	call   80127f <syscall>
  8014f3:	83 c4 18             	add    $0x18,%esp
}
  8014f6:	c9                   	leave  
  8014f7:	c3                   	ret    

008014f8 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8014f8:	55                   	push   %ebp
  8014f9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8014fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8014fe:	6a 00                	push   $0x0
  801500:	ff 75 14             	pushl  0x14(%ebp)
  801503:	ff 75 10             	pushl  0x10(%ebp)
  801506:	ff 75 0c             	pushl  0xc(%ebp)
  801509:	50                   	push   %eax
  80150a:	6a 19                	push   $0x19
  80150c:	e8 6e fd ff ff       	call   80127f <syscall>
  801511:	83 c4 18             	add    $0x18,%esp
}
  801514:	c9                   	leave  
  801515:	c3                   	ret    

00801516 <sys_run_env>:

void sys_run_env(int32 envId)
{
  801516:	55                   	push   %ebp
  801517:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801519:	8b 45 08             	mov    0x8(%ebp),%eax
  80151c:	6a 00                	push   $0x0
  80151e:	6a 00                	push   $0x0
  801520:	6a 00                	push   $0x0
  801522:	6a 00                	push   $0x0
  801524:	50                   	push   %eax
  801525:	6a 1a                	push   $0x1a
  801527:	e8 53 fd ff ff       	call   80127f <syscall>
  80152c:	83 c4 18             	add    $0x18,%esp
}
  80152f:	90                   	nop
  801530:	c9                   	leave  
  801531:	c3                   	ret    

00801532 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801532:	55                   	push   %ebp
  801533:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801535:	8b 45 08             	mov    0x8(%ebp),%eax
  801538:	6a 00                	push   $0x0
  80153a:	6a 00                	push   $0x0
  80153c:	6a 00                	push   $0x0
  80153e:	6a 00                	push   $0x0
  801540:	50                   	push   %eax
  801541:	6a 1b                	push   $0x1b
  801543:	e8 37 fd ff ff       	call   80127f <syscall>
  801548:	83 c4 18             	add    $0x18,%esp
}
  80154b:	c9                   	leave  
  80154c:	c3                   	ret    

0080154d <sys_getenvid>:

int32 sys_getenvid(void)
{
  80154d:	55                   	push   %ebp
  80154e:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  801550:	6a 00                	push   $0x0
  801552:	6a 00                	push   $0x0
  801554:	6a 00                	push   $0x0
  801556:	6a 00                	push   $0x0
  801558:	6a 00                	push   $0x0
  80155a:	6a 05                	push   $0x5
  80155c:	e8 1e fd ff ff       	call   80127f <syscall>
  801561:	83 c4 18             	add    $0x18,%esp
}
  801564:	c9                   	leave  
  801565:	c3                   	ret    

00801566 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801566:	55                   	push   %ebp
  801567:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801569:	6a 00                	push   $0x0
  80156b:	6a 00                	push   $0x0
  80156d:	6a 00                	push   $0x0
  80156f:	6a 00                	push   $0x0
  801571:	6a 00                	push   $0x0
  801573:	6a 06                	push   $0x6
  801575:	e8 05 fd ff ff       	call   80127f <syscall>
  80157a:	83 c4 18             	add    $0x18,%esp
}
  80157d:	c9                   	leave  
  80157e:	c3                   	ret    

0080157f <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  80157f:	55                   	push   %ebp
  801580:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801582:	6a 00                	push   $0x0
  801584:	6a 00                	push   $0x0
  801586:	6a 00                	push   $0x0
  801588:	6a 00                	push   $0x0
  80158a:	6a 00                	push   $0x0
  80158c:	6a 07                	push   $0x7
  80158e:	e8 ec fc ff ff       	call   80127f <syscall>
  801593:	83 c4 18             	add    $0x18,%esp
}
  801596:	c9                   	leave  
  801597:	c3                   	ret    

00801598 <sys_exit_env>:


void sys_exit_env(void)
{
  801598:	55                   	push   %ebp
  801599:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  80159b:	6a 00                	push   $0x0
  80159d:	6a 00                	push   $0x0
  80159f:	6a 00                	push   $0x0
  8015a1:	6a 00                	push   $0x0
  8015a3:	6a 00                	push   $0x0
  8015a5:	6a 1c                	push   $0x1c
  8015a7:	e8 d3 fc ff ff       	call   80127f <syscall>
  8015ac:	83 c4 18             	add    $0x18,%esp
}
  8015af:	90                   	nop
  8015b0:	c9                   	leave  
  8015b1:	c3                   	ret    

008015b2 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8015b2:	55                   	push   %ebp
  8015b3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8015b5:	6a 00                	push   $0x0
  8015b7:	6a 00                	push   $0x0
  8015b9:	ff 75 10             	pushl  0x10(%ebp)
  8015bc:	ff 75 0c             	pushl  0xc(%ebp)
  8015bf:	ff 75 08             	pushl  0x8(%ebp)
  8015c2:	6a 13                	push   $0x13
  8015c4:	e8 b6 fc ff ff       	call   80127f <syscall>
  8015c9:	83 c4 18             	add    $0x18,%esp
	return ;
  8015cc:	90                   	nop
}
  8015cd:	c9                   	leave  
  8015ce:	c3                   	ret    

008015cf <sys_rcr2>:
uint32 sys_rcr2()
{
  8015cf:	55                   	push   %ebp
  8015d0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8015d2:	6a 00                	push   $0x0
  8015d4:	6a 00                	push   $0x0
  8015d6:	6a 00                	push   $0x0
  8015d8:	6a 00                	push   $0x0
  8015da:	6a 00                	push   $0x0
  8015dc:	6a 1e                	push   $0x1e
  8015de:	e8 9c fc ff ff       	call   80127f <syscall>
  8015e3:	83 c4 18             	add    $0x18,%esp
}
  8015e6:	c9                   	leave  
  8015e7:	c3                   	ret    

008015e8 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8015e8:	55                   	push   %ebp
  8015e9:	89 e5                	mov    %esp,%ebp
  8015eb:	83 ec 04             	sub    $0x4,%esp
  8015ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8015f1:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8015f4:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8015f8:	6a 00                	push   $0x0
  8015fa:	6a 00                	push   $0x0
  8015fc:	6a 00                	push   $0x0
  8015fe:	6a 00                	push   $0x0
  801600:	50                   	push   %eax
  801601:	6a 1f                	push   $0x1f
  801603:	e8 77 fc ff ff       	call   80127f <syscall>
  801608:	83 c4 18             	add    $0x18,%esp
	return ;
  80160b:	90                   	nop
}
  80160c:	c9                   	leave  
  80160d:	c3                   	ret    

0080160e <rsttst>:
void rsttst()
{
  80160e:	55                   	push   %ebp
  80160f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801611:	6a 00                	push   $0x0
  801613:	6a 00                	push   $0x0
  801615:	6a 00                	push   $0x0
  801617:	6a 00                	push   $0x0
  801619:	6a 00                	push   $0x0
  80161b:	6a 21                	push   $0x21
  80161d:	e8 5d fc ff ff       	call   80127f <syscall>
  801622:	83 c4 18             	add    $0x18,%esp
	return ;
  801625:	90                   	nop
}
  801626:	c9                   	leave  
  801627:	c3                   	ret    

00801628 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801628:	55                   	push   %ebp
  801629:	89 e5                	mov    %esp,%ebp
  80162b:	83 ec 04             	sub    $0x4,%esp
  80162e:	8b 45 14             	mov    0x14(%ebp),%eax
  801631:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801634:	8b 55 18             	mov    0x18(%ebp),%edx
  801637:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80163b:	52                   	push   %edx
  80163c:	50                   	push   %eax
  80163d:	ff 75 10             	pushl  0x10(%ebp)
  801640:	ff 75 0c             	pushl  0xc(%ebp)
  801643:	ff 75 08             	pushl  0x8(%ebp)
  801646:	6a 20                	push   $0x20
  801648:	e8 32 fc ff ff       	call   80127f <syscall>
  80164d:	83 c4 18             	add    $0x18,%esp
	return ;
  801650:	90                   	nop
}
  801651:	c9                   	leave  
  801652:	c3                   	ret    

00801653 <chktst>:
void chktst(uint32 n)
{
  801653:	55                   	push   %ebp
  801654:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801656:	6a 00                	push   $0x0
  801658:	6a 00                	push   $0x0
  80165a:	6a 00                	push   $0x0
  80165c:	6a 00                	push   $0x0
  80165e:	ff 75 08             	pushl  0x8(%ebp)
  801661:	6a 22                	push   $0x22
  801663:	e8 17 fc ff ff       	call   80127f <syscall>
  801668:	83 c4 18             	add    $0x18,%esp
	return ;
  80166b:	90                   	nop
}
  80166c:	c9                   	leave  
  80166d:	c3                   	ret    

0080166e <inctst>:

void inctst()
{
  80166e:	55                   	push   %ebp
  80166f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801671:	6a 00                	push   $0x0
  801673:	6a 00                	push   $0x0
  801675:	6a 00                	push   $0x0
  801677:	6a 00                	push   $0x0
  801679:	6a 00                	push   $0x0
  80167b:	6a 23                	push   $0x23
  80167d:	e8 fd fb ff ff       	call   80127f <syscall>
  801682:	83 c4 18             	add    $0x18,%esp
	return ;
  801685:	90                   	nop
}
  801686:	c9                   	leave  
  801687:	c3                   	ret    

00801688 <gettst>:
uint32 gettst()
{
  801688:	55                   	push   %ebp
  801689:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  80168b:	6a 00                	push   $0x0
  80168d:	6a 00                	push   $0x0
  80168f:	6a 00                	push   $0x0
  801691:	6a 00                	push   $0x0
  801693:	6a 00                	push   $0x0
  801695:	6a 24                	push   $0x24
  801697:	e8 e3 fb ff ff       	call   80127f <syscall>
  80169c:	83 c4 18             	add    $0x18,%esp
}
  80169f:	c9                   	leave  
  8016a0:	c3                   	ret    

008016a1 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  8016a1:	55                   	push   %ebp
  8016a2:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  8016a4:	6a 00                	push   $0x0
  8016a6:	6a 00                	push   $0x0
  8016a8:	6a 00                	push   $0x0
  8016aa:	6a 00                	push   $0x0
  8016ac:	6a 00                	push   $0x0
  8016ae:	6a 25                	push   $0x25
  8016b0:	e8 ca fb ff ff       	call   80127f <syscall>
  8016b5:	83 c4 18             	add    $0x18,%esp
  8016b8:	a3 b8 30 98 00       	mov    %eax,0x9830b8
	return uheapPlaceStrategy ;
  8016bd:	a1 b8 30 98 00       	mov    0x9830b8,%eax
}
  8016c2:	c9                   	leave  
  8016c3:	c3                   	ret    

008016c4 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  8016c4:	55                   	push   %ebp
  8016c5:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8016c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8016ca:	a3 b8 30 98 00       	mov    %eax,0x9830b8
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8016cf:	6a 00                	push   $0x0
  8016d1:	6a 00                	push   $0x0
  8016d3:	6a 00                	push   $0x0
  8016d5:	6a 00                	push   $0x0
  8016d7:	ff 75 08             	pushl  0x8(%ebp)
  8016da:	6a 26                	push   $0x26
  8016dc:	e8 9e fb ff ff       	call   80127f <syscall>
  8016e1:	83 c4 18             	add    $0x18,%esp
	return ;
  8016e4:	90                   	nop
}
  8016e5:	c9                   	leave  
  8016e6:	c3                   	ret    

008016e7 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8016e7:	55                   	push   %ebp
  8016e8:	89 e5                	mov    %esp,%ebp
  8016ea:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8016eb:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8016ee:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8016f1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8016f7:	6a 00                	push   $0x0
  8016f9:	53                   	push   %ebx
  8016fa:	51                   	push   %ecx
  8016fb:	52                   	push   %edx
  8016fc:	50                   	push   %eax
  8016fd:	6a 27                	push   $0x27
  8016ff:	e8 7b fb ff ff       	call   80127f <syscall>
  801704:	83 c4 18             	add    $0x18,%esp
}
  801707:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80170a:	c9                   	leave  
  80170b:	c3                   	ret    

0080170c <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  80170c:	55                   	push   %ebp
  80170d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  80170f:	8b 55 0c             	mov    0xc(%ebp),%edx
  801712:	8b 45 08             	mov    0x8(%ebp),%eax
  801715:	6a 00                	push   $0x0
  801717:	6a 00                	push   $0x0
  801719:	6a 00                	push   $0x0
  80171b:	52                   	push   %edx
  80171c:	50                   	push   %eax
  80171d:	6a 28                	push   $0x28
  80171f:	e8 5b fb ff ff       	call   80127f <syscall>
  801724:	83 c4 18             	add    $0x18,%esp
}
  801727:	c9                   	leave  
  801728:	c3                   	ret    

00801729 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801729:	55                   	push   %ebp
  80172a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  80172c:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80172f:	8b 55 0c             	mov    0xc(%ebp),%edx
  801732:	8b 45 08             	mov    0x8(%ebp),%eax
  801735:	6a 00                	push   $0x0
  801737:	51                   	push   %ecx
  801738:	ff 75 10             	pushl  0x10(%ebp)
  80173b:	52                   	push   %edx
  80173c:	50                   	push   %eax
  80173d:	6a 29                	push   $0x29
  80173f:	e8 3b fb ff ff       	call   80127f <syscall>
  801744:	83 c4 18             	add    $0x18,%esp
}
  801747:	c9                   	leave  
  801748:	c3                   	ret    

00801749 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801749:	55                   	push   %ebp
  80174a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  80174c:	6a 00                	push   $0x0
  80174e:	6a 00                	push   $0x0
  801750:	ff 75 10             	pushl  0x10(%ebp)
  801753:	ff 75 0c             	pushl  0xc(%ebp)
  801756:	ff 75 08             	pushl  0x8(%ebp)
  801759:	6a 12                	push   $0x12
  80175b:	e8 1f fb ff ff       	call   80127f <syscall>
  801760:	83 c4 18             	add    $0x18,%esp
	return ;
  801763:	90                   	nop
}
  801764:	c9                   	leave  
  801765:	c3                   	ret    

00801766 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801766:	55                   	push   %ebp
  801767:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801769:	8b 55 0c             	mov    0xc(%ebp),%edx
  80176c:	8b 45 08             	mov    0x8(%ebp),%eax
  80176f:	6a 00                	push   $0x0
  801771:	6a 00                	push   $0x0
  801773:	6a 00                	push   $0x0
  801775:	52                   	push   %edx
  801776:	50                   	push   %eax
  801777:	6a 2a                	push   $0x2a
  801779:	e8 01 fb ff ff       	call   80127f <syscall>
  80177e:	83 c4 18             	add    $0x18,%esp
	return;
  801781:	90                   	nop
}
  801782:	c9                   	leave  
  801783:	c3                   	ret    

00801784 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801784:	55                   	push   %ebp
  801785:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801787:	6a 00                	push   $0x0
  801789:	6a 00                	push   $0x0
  80178b:	6a 00                	push   $0x0
  80178d:	6a 00                	push   $0x0
  80178f:	6a 00                	push   $0x0
  801791:	6a 2b                	push   $0x2b
  801793:	e8 e7 fa ff ff       	call   80127f <syscall>
  801798:	83 c4 18             	add    $0x18,%esp
}
  80179b:	c9                   	leave  
  80179c:	c3                   	ret    

0080179d <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  80179d:	55                   	push   %ebp
  80179e:	89 e5                	mov    %esp,%ebp
  8017a0:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  8017a3:	83 ec 04             	sub    $0x4,%esp
  8017a6:	68 48 22 80 00       	push   $0x802248
  8017ab:	68 0a 01 00 00       	push   $0x10a
  8017b0:	68 58 22 80 00       	push   $0x802258
  8017b5:	e8 38 00 00 00       	call   8017f2 <_panic>

008017ba <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  8017ba:	55                   	push   %ebp
  8017bb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  8017bd:	6a 00                	push   $0x0
  8017bf:	6a 00                	push   $0x0
  8017c1:	6a 00                	push   $0x0
  8017c3:	ff 75 0c             	pushl  0xc(%ebp)
  8017c6:	ff 75 08             	pushl  0x8(%ebp)
  8017c9:	6a 33                	push   $0x33
  8017cb:	e8 af fa ff ff       	call   80127f <syscall>
  8017d0:	83 c4 18             	add    $0x18,%esp
	return;
  8017d3:	90                   	nop
}
  8017d4:	c9                   	leave  
  8017d5:	c3                   	ret    

008017d6 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  8017d6:	55                   	push   %ebp
  8017d7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  8017d9:	6a 00                	push   $0x0
  8017db:	6a 00                	push   $0x0
  8017dd:	6a 00                	push   $0x0
  8017df:	ff 75 0c             	pushl  0xc(%ebp)
  8017e2:	ff 75 08             	pushl  0x8(%ebp)
  8017e5:	6a 34                	push   $0x34
  8017e7:	e8 93 fa ff ff       	call   80127f <syscall>
  8017ec:	83 c4 18             	add    $0x18,%esp
	return ;
  8017ef:	90                   	nop
}
  8017f0:	c9                   	leave  
  8017f1:	c3                   	ret    

008017f2 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  8017f2:	55                   	push   %ebp
  8017f3:	89 e5                	mov    %esp,%ebp
  8017f5:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  8017f8:	8d 45 10             	lea    0x10(%ebp),%eax
  8017fb:	83 c0 04             	add    $0x4,%eax
  8017fe:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  801801:	a1 ac 31 a0 00       	mov    0xa031ac,%eax
  801806:	85 c0                	test   %eax,%eax
  801808:	74 16                	je     801820 <_panic+0x2e>
		cprintf("%s: ", argv0);
  80180a:	a1 ac 31 a0 00       	mov    0xa031ac,%eax
  80180f:	83 ec 08             	sub    $0x8,%esp
  801812:	50                   	push   %eax
  801813:	68 68 22 80 00       	push   $0x802268
  801818:	e8 7d eb ff ff       	call   80039a <cprintf>
  80181d:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  801820:	a1 04 30 80 00       	mov    0x803004,%eax
  801825:	83 ec 0c             	sub    $0xc,%esp
  801828:	ff 75 0c             	pushl  0xc(%ebp)
  80182b:	ff 75 08             	pushl  0x8(%ebp)
  80182e:	50                   	push   %eax
  80182f:	68 70 22 80 00       	push   $0x802270
  801834:	6a 74                	push   $0x74
  801836:	e8 8c eb ff ff       	call   8003c7 <cprintf_colored>
  80183b:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  80183e:	8b 45 10             	mov    0x10(%ebp),%eax
  801841:	83 ec 08             	sub    $0x8,%esp
  801844:	ff 75 f4             	pushl  -0xc(%ebp)
  801847:	50                   	push   %eax
  801848:	e8 de ea ff ff       	call   80032b <vcprintf>
  80184d:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  801850:	83 ec 08             	sub    $0x8,%esp
  801853:	6a 00                	push   $0x0
  801855:	68 98 22 80 00       	push   $0x802298
  80185a:	e8 cc ea ff ff       	call   80032b <vcprintf>
  80185f:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  801862:	e8 45 ea ff ff       	call   8002ac <exit>

	// should not return here
	while (1) ;
  801867:	eb fe                	jmp    801867 <_panic+0x75>

00801869 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  801869:	55                   	push   %ebp
  80186a:	89 e5                	mov    %esp,%ebp
  80186c:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  80186f:	a1 20 30 80 00       	mov    0x803020,%eax
  801874:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  80187a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80187d:	39 c2                	cmp    %eax,%edx
  80187f:	74 14                	je     801895 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  801881:	83 ec 04             	sub    $0x4,%esp
  801884:	68 9c 22 80 00       	push   $0x80229c
  801889:	6a 26                	push   $0x26
  80188b:	68 e8 22 80 00       	push   $0x8022e8
  801890:	e8 5d ff ff ff       	call   8017f2 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  801895:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  80189c:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8018a3:	e9 c5 00 00 00       	jmp    80196d <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  8018a8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018ab:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8018b2:	8b 45 08             	mov    0x8(%ebp),%eax
  8018b5:	01 d0                	add    %edx,%eax
  8018b7:	8b 00                	mov    (%eax),%eax
  8018b9:	85 c0                	test   %eax,%eax
  8018bb:	75 08                	jne    8018c5 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  8018bd:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  8018c0:	e9 a5 00 00 00       	jmp    80196a <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  8018c5:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8018cc:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8018d3:	eb 69                	jmp    80193e <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  8018d5:	a1 20 30 80 00       	mov    0x803020,%eax
  8018da:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8018e0:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8018e3:	89 d0                	mov    %edx,%eax
  8018e5:	01 c0                	add    %eax,%eax
  8018e7:	01 d0                	add    %edx,%eax
  8018e9:	c1 e0 03             	shl    $0x3,%eax
  8018ec:	01 c8                	add    %ecx,%eax
  8018ee:	8a 40 04             	mov    0x4(%eax),%al
  8018f1:	84 c0                	test   %al,%al
  8018f3:	75 46                	jne    80193b <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8018f5:	a1 20 30 80 00       	mov    0x803020,%eax
  8018fa:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801900:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801903:	89 d0                	mov    %edx,%eax
  801905:	01 c0                	add    %eax,%eax
  801907:	01 d0                	add    %edx,%eax
  801909:	c1 e0 03             	shl    $0x3,%eax
  80190c:	01 c8                	add    %ecx,%eax
  80190e:	8b 00                	mov    (%eax),%eax
  801910:	89 45 dc             	mov    %eax,-0x24(%ebp)
  801913:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801916:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  80191b:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  80191d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801920:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  801927:	8b 45 08             	mov    0x8(%ebp),%eax
  80192a:	01 c8                	add    %ecx,%eax
  80192c:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80192e:	39 c2                	cmp    %eax,%edx
  801930:	75 09                	jne    80193b <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  801932:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  801939:	eb 15                	jmp    801950 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80193b:	ff 45 e8             	incl   -0x18(%ebp)
  80193e:	a1 20 30 80 00       	mov    0x803020,%eax
  801943:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801949:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80194c:	39 c2                	cmp    %eax,%edx
  80194e:	77 85                	ja     8018d5 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  801950:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801954:	75 14                	jne    80196a <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  801956:	83 ec 04             	sub    $0x4,%esp
  801959:	68 f4 22 80 00       	push   $0x8022f4
  80195e:	6a 3a                	push   $0x3a
  801960:	68 e8 22 80 00       	push   $0x8022e8
  801965:	e8 88 fe ff ff       	call   8017f2 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  80196a:	ff 45 f0             	incl   -0x10(%ebp)
  80196d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801970:	3b 45 0c             	cmp    0xc(%ebp),%eax
  801973:	0f 8c 2f ff ff ff    	jl     8018a8 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  801979:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801980:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  801987:	eb 26                	jmp    8019af <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  801989:	a1 20 30 80 00       	mov    0x803020,%eax
  80198e:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801994:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801997:	89 d0                	mov    %edx,%eax
  801999:	01 c0                	add    %eax,%eax
  80199b:	01 d0                	add    %edx,%eax
  80199d:	c1 e0 03             	shl    $0x3,%eax
  8019a0:	01 c8                	add    %ecx,%eax
  8019a2:	8a 40 04             	mov    0x4(%eax),%al
  8019a5:	3c 01                	cmp    $0x1,%al
  8019a7:	75 03                	jne    8019ac <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  8019a9:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8019ac:	ff 45 e0             	incl   -0x20(%ebp)
  8019af:	a1 20 30 80 00       	mov    0x803020,%eax
  8019b4:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8019ba:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8019bd:	39 c2                	cmp    %eax,%edx
  8019bf:	77 c8                	ja     801989 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  8019c1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8019c4:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8019c7:	74 14                	je     8019dd <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  8019c9:	83 ec 04             	sub    $0x4,%esp
  8019cc:	68 48 23 80 00       	push   $0x802348
  8019d1:	6a 44                	push   $0x44
  8019d3:	68 e8 22 80 00       	push   $0x8022e8
  8019d8:	e8 15 fe ff ff       	call   8017f2 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  8019dd:	90                   	nop
  8019de:	c9                   	leave  
  8019df:	c3                   	ret    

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
