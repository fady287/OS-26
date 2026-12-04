
obj/user/sc_helloWorld:     file format elf32-i386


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
  800031:	e8 36 00 00 00       	call   80006c <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:
// hello, world
#include <inc/lib.h>

void
_main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	83 ec 08             	sub    $0x8,%esp
	extern unsigned char * etext;
	//cprintf("HELLO WORLD , FOS IS SAYING HI :D:D:D %d\n",4);
	atomic_cprintf("HELLO WORLD , FOS IS SAYING HI :D:D:D \n");
  80003e:	83 ec 0c             	sub    $0xc,%esp
  800041:	68 80 1c 80 00       	push   $0x801c80
  800046:	e8 f0 03 00 00       	call   80043b <atomic_cprintf>
  80004b:	83 c4 10             	add    $0x10,%esp
	atomic_cprintf("end of code = %x\n",etext);
  80004e:	a1 71 1c 80 00       	mov    0x801c71,%eax
  800053:	83 ec 08             	sub    $0x8,%esp
  800056:	50                   	push   %eax
  800057:	68 a8 1c 80 00       	push   $0x801ca8
  80005c:	e8 da 03 00 00       	call   80043b <atomic_cprintf>
  800061:	83 c4 10             	add    $0x10,%esp

	inctst();
  800064:	e8 34 16 00 00       	call   80169d <inctst>
}
  800069:	90                   	nop
  80006a:	c9                   	leave  
  80006b:	c3                   	ret    

0080006c <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  80006c:	55                   	push   %ebp
  80006d:	89 e5                	mov    %esp,%ebp
  80006f:	57                   	push   %edi
  800070:	56                   	push   %esi
  800071:	53                   	push   %ebx
  800072:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  800078:	e8 18 15 00 00       	call   801595 <sys_getenvindex>
  80007d:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800080:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800083:	89 d0                	mov    %edx,%eax
  800085:	c1 e0 03             	shl    $0x3,%eax
  800088:	01 d0                	add    %edx,%eax
  80008a:	c1 e0 05             	shl    $0x5,%eax
  80008d:	01 d0                	add    %edx,%eax
  80008f:	c1 e0 04             	shl    $0x4,%eax
  800092:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800097:	a3 20 30 80 00       	mov    %eax,0x803020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  80009c:	a1 20 30 80 00       	mov    0x803020,%eax
  8000a1:	8a 40 18             	mov    0x18(%eax),%al
  8000a4:	84 c0                	test   %al,%al
  8000a6:	74 0d                	je     8000b5 <libmain+0x49>
		binaryname = myEnv->prog_name;
  8000a8:	a1 20 30 80 00       	mov    0x803020,%eax
  8000ad:	83 c0 18             	add    $0x18,%eax
  8000b0:	a3 04 30 80 00       	mov    %eax,0x803004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  8000b5:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8000b9:	7e 0a                	jle    8000c5 <libmain+0x59>
		binaryname = argv[0];
  8000bb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8000be:	8b 00                	mov    (%eax),%eax
  8000c0:	a3 04 30 80 00       	mov    %eax,0x803004

	// call user main routine
	_main(argc, argv);
  8000c5:	83 ec 08             	sub    $0x8,%esp
  8000c8:	ff 75 0c             	pushl  0xc(%ebp)
  8000cb:	ff 75 08             	pushl  0x8(%ebp)
  8000ce:	e8 65 ff ff ff       	call   800038 <_main>
  8000d3:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  8000d6:	a1 00 30 80 00       	mov    0x803000,%eax
  8000db:	85 c0                	test   %eax,%eax
  8000dd:	0f 84 d4 01 00 00    	je     8002b7 <libmain+0x24b>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8000e3:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8000e9:	bb 37 1e 80 00       	mov    $0x801e37,%ebx
  8000ee:	ba 0e 00 00 00       	mov    $0xe,%edx
  8000f3:	89 c7                	mov    %eax,%edi
  8000f5:	89 de                	mov    %ebx,%esi
  8000f7:	89 d1                	mov    %edx,%ecx
  8000f9:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8000fb:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  800101:	b9 56 00 00 00       	mov    $0x56,%ecx
  800106:	b0 00                	mov    $0x0,%al
  800108:	89 d7                	mov    %edx,%edi
  80010a:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  80010c:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  800113:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800116:	83 ec 08             	sub    $0x8,%esp
  800119:	50                   	push   %eax
  80011a:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800120:	50                   	push   %eax
  800121:	e8 6f 16 00 00       	call   801795 <sys_utilities>
  800126:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800129:	e8 ef 11 00 00       	call   80131d <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80012e:	83 ec 0c             	sub    $0xc,%esp
  800131:	68 d4 1c 80 00       	push   $0x801cd4
  800136:	e8 8e 02 00 00       	call   8003c9 <cprintf>
  80013b:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80013e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800141:	85 c0                	test   %eax,%eax
  800143:	74 58                	je     80019d <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800145:	e8 69 16 00 00       	call   8017b3 <sys_get_optimal_num_faults>
  80014a:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80014d:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800153:	bb 9b 1e 80 00       	mov    $0x801e9b,%ebx
  800158:	ba 11 00 00 00       	mov    $0x11,%edx
  80015d:	89 c7                	mov    %eax,%edi
  80015f:	89 de                	mov    %ebx,%esi
  800161:	89 d1                	mov    %edx,%ecx
  800163:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800165:	8d 55 85             	lea    -0x7b(%ebp),%edx
  800168:	b9 53 00 00 00       	mov    $0x53,%ecx
  80016d:	b0 00                	mov    $0x0,%al
  80016f:	89 d7                	mov    %edx,%edi
  800171:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  800173:	83 ec 08             	sub    $0x8,%esp
  800176:	ff 75 dc             	pushl  -0x24(%ebp)
  800179:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80017f:	50                   	push   %eax
  800180:	e8 10 16 00 00       	call   801795 <sys_utilities>
  800185:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800188:	83 ec 08             	sub    $0x8,%esp
  80018b:	ff 75 dc             	pushl  -0x24(%ebp)
  80018e:	68 fc 1c 80 00       	push   $0x801cfc
  800193:	e8 31 02 00 00       	call   8003c9 <cprintf>
  800198:	83 c4 10             	add    $0x10,%esp
  80019b:	eb 59                	jmp    8001f6 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  80019d:	a1 20 30 80 00       	mov    0x803020,%eax
  8001a2:	8b 90 08 12 00 00    	mov    0x1208(%eax),%edx
  8001a8:	a1 20 30 80 00       	mov    0x803020,%eax
  8001ad:	8b 80 ec 11 00 00    	mov    0x11ec(%eax),%eax
  8001b3:	83 ec 04             	sub    $0x4,%esp
  8001b6:	52                   	push   %edx
  8001b7:	50                   	push   %eax
  8001b8:	68 20 1d 80 00       	push   $0x801d20
  8001bd:	e8 07 02 00 00       	call   8003c9 <cprintf>
  8001c2:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8001c5:	a1 20 30 80 00       	mov    0x803020,%eax
  8001ca:	8b 88 f8 11 00 00    	mov    0x11f8(%eax),%ecx
  8001d0:	a1 20 30 80 00       	mov    0x803020,%eax
  8001d5:	8b 90 f4 11 00 00    	mov    0x11f4(%eax),%edx
  8001db:	a1 20 30 80 00       	mov    0x803020,%eax
  8001e0:	8b 80 f0 11 00 00    	mov    0x11f0(%eax),%eax
  8001e6:	51                   	push   %ecx
  8001e7:	52                   	push   %edx
  8001e8:	50                   	push   %eax
  8001e9:	68 4c 1d 80 00       	push   $0x801d4c
  8001ee:	e8 d6 01 00 00       	call   8003c9 <cprintf>
  8001f3:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  8001f6:	a1 20 30 80 00       	mov    0x803020,%eax
  8001fb:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  800201:	83 ec 08             	sub    $0x8,%esp
  800204:	50                   	push   %eax
  800205:	68 a9 1d 80 00       	push   $0x801da9
  80020a:	e8 ba 01 00 00       	call   8003c9 <cprintf>
  80020f:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800212:	83 ec 0c             	sub    $0xc,%esp
  800215:	68 c2 1d 80 00       	push   $0x801dc2
  80021a:	e8 aa 01 00 00       	call   8003c9 <cprintf>
  80021f:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800222:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800229:	eb 29                	jmp    800254 <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  80022b:	a1 20 30 80 00       	mov    0x803020,%eax
  800230:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800233:	81 c2 74 04 00 00    	add    $0x474,%edx
  800239:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  80023d:	83 ec 04             	sub    $0x4,%esp
  800240:	50                   	push   %eax
  800241:	ff 75 e4             	pushl  -0x1c(%ebp)
  800244:	68 de 1d 80 00       	push   $0x801dde
  800249:	e8 7b 01 00 00       	call   8003c9 <cprintf>
  80024e:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800251:	ff 45 e4             	incl   -0x1c(%ebp)
  800254:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  800258:	7e d1                	jle    80022b <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  80025a:	83 ec 0c             	sub    $0xc,%esp
  80025d:	68 ed 1d 80 00       	push   $0x801ded
  800262:	e8 62 01 00 00       	call   8003c9 <cprintf>
  800267:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  80026a:	a1 20 30 80 00       	mov    0x803020,%eax
  80026f:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  800275:	83 ec 08             	sub    $0x8,%esp
  800278:	50                   	push   %eax
  800279:	68 f4 1d 80 00       	push   $0x801df4
  80027e:	e8 46 01 00 00       	call   8003c9 <cprintf>
  800283:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800286:	a1 20 30 80 00       	mov    0x803020,%eax
  80028b:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  800291:	83 ec 08             	sub    $0x8,%esp
  800294:	50                   	push   %eax
  800295:	68 14 1e 80 00       	push   $0x801e14
  80029a:	e8 2a 01 00 00       	call   8003c9 <cprintf>
  80029f:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8002a2:	83 ec 0c             	sub    $0xc,%esp
  8002a5:	68 d4 1c 80 00       	push   $0x801cd4
  8002aa:	e8 1a 01 00 00       	call   8003c9 <cprintf>
  8002af:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8002b2:	e8 80 10 00 00       	call   801337 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8002b7:	e8 1f 00 00 00       	call   8002db <exit>
}
  8002bc:	90                   	nop
  8002bd:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8002c0:	5b                   	pop    %ebx
  8002c1:	5e                   	pop    %esi
  8002c2:	5f                   	pop    %edi
  8002c3:	5d                   	pop    %ebp
  8002c4:	c3                   	ret    

008002c5 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8002c5:	55                   	push   %ebp
  8002c6:	89 e5                	mov    %esp,%ebp
  8002c8:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  8002cb:	83 ec 0c             	sub    $0xc,%esp
  8002ce:	6a 00                	push   $0x0
  8002d0:	e8 8c 12 00 00       	call   801561 <sys_destroy_env>
  8002d5:	83 c4 10             	add    $0x10,%esp
}
  8002d8:	90                   	nop
  8002d9:	c9                   	leave  
  8002da:	c3                   	ret    

008002db <exit>:

void
exit(void)
{
  8002db:	55                   	push   %ebp
  8002dc:	89 e5                	mov    %esp,%ebp
  8002de:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8002e1:	e8 e1 12 00 00       	call   8015c7 <sys_exit_env>
}
  8002e6:	90                   	nop
  8002e7:	c9                   	leave  
  8002e8:	c3                   	ret    

008002e9 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  8002e9:	55                   	push   %ebp
  8002ea:	89 e5                	mov    %esp,%ebp
  8002ec:	53                   	push   %ebx
  8002ed:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  8002f0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8002f3:	8b 00                	mov    (%eax),%eax
  8002f5:	8d 48 01             	lea    0x1(%eax),%ecx
  8002f8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8002fb:	89 0a                	mov    %ecx,(%edx)
  8002fd:	8b 55 08             	mov    0x8(%ebp),%edx
  800300:	88 d1                	mov    %dl,%cl
  800302:	8b 55 0c             	mov    0xc(%ebp),%edx
  800305:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800309:	8b 45 0c             	mov    0xc(%ebp),%eax
  80030c:	8b 00                	mov    (%eax),%eax
  80030e:	3d ff 00 00 00       	cmp    $0xff,%eax
  800313:	75 30                	jne    800345 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800315:	8b 15 28 31 80 00    	mov    0x803128,%edx
  80031b:	a0 40 30 80 00       	mov    0x803040,%al
  800320:	0f b6 c0             	movzbl %al,%eax
  800323:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800326:	8b 09                	mov    (%ecx),%ecx
  800328:	89 cb                	mov    %ecx,%ebx
  80032a:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80032d:	83 c1 08             	add    $0x8,%ecx
  800330:	52                   	push   %edx
  800331:	50                   	push   %eax
  800332:	53                   	push   %ebx
  800333:	51                   	push   %ecx
  800334:	e8 a0 0f 00 00       	call   8012d9 <sys_cputs>
  800339:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  80033c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80033f:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800345:	8b 45 0c             	mov    0xc(%ebp),%eax
  800348:	8b 40 04             	mov    0x4(%eax),%eax
  80034b:	8d 50 01             	lea    0x1(%eax),%edx
  80034e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800351:	89 50 04             	mov    %edx,0x4(%eax)
}
  800354:	90                   	nop
  800355:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800358:	c9                   	leave  
  800359:	c3                   	ret    

0080035a <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  80035a:	55                   	push   %ebp
  80035b:	89 e5                	mov    %esp,%ebp
  80035d:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800363:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  80036a:	00 00 00 
	b.cnt = 0;
  80036d:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800374:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800377:	ff 75 0c             	pushl  0xc(%ebp)
  80037a:	ff 75 08             	pushl  0x8(%ebp)
  80037d:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800383:	50                   	push   %eax
  800384:	68 e9 02 80 00       	push   $0x8002e9
  800389:	e8 5a 02 00 00       	call   8005e8 <vprintfmt>
  80038e:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800391:	8b 15 28 31 80 00    	mov    0x803128,%edx
  800397:	a0 40 30 80 00       	mov    0x803040,%al
  80039c:	0f b6 c0             	movzbl %al,%eax
  80039f:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  8003a5:	52                   	push   %edx
  8003a6:	50                   	push   %eax
  8003a7:	51                   	push   %ecx
  8003a8:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8003ae:	83 c0 08             	add    $0x8,%eax
  8003b1:	50                   	push   %eax
  8003b2:	e8 22 0f 00 00       	call   8012d9 <sys_cputs>
  8003b7:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8003ba:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  8003c1:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  8003c7:	c9                   	leave  
  8003c8:	c3                   	ret    

008003c9 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  8003c9:	55                   	push   %ebp
  8003ca:	89 e5                	mov    %esp,%ebp
  8003cc:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8003cf:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  8003d6:	8d 45 0c             	lea    0xc(%ebp),%eax
  8003d9:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8003dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8003df:	83 ec 08             	sub    $0x8,%esp
  8003e2:	ff 75 f4             	pushl  -0xc(%ebp)
  8003e5:	50                   	push   %eax
  8003e6:	e8 6f ff ff ff       	call   80035a <vcprintf>
  8003eb:	83 c4 10             	add    $0x10,%esp
  8003ee:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  8003f1:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8003f4:	c9                   	leave  
  8003f5:	c3                   	ret    

008003f6 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  8003f6:	55                   	push   %ebp
  8003f7:	89 e5                	mov    %esp,%ebp
  8003f9:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8003fc:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800403:	8b 45 08             	mov    0x8(%ebp),%eax
  800406:	c1 e0 08             	shl    $0x8,%eax
  800409:	a3 28 31 80 00       	mov    %eax,0x803128
	va_start(ap, fmt);
  80040e:	8d 45 0c             	lea    0xc(%ebp),%eax
  800411:	83 c0 04             	add    $0x4,%eax
  800414:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800417:	8b 45 0c             	mov    0xc(%ebp),%eax
  80041a:	83 ec 08             	sub    $0x8,%esp
  80041d:	ff 75 f4             	pushl  -0xc(%ebp)
  800420:	50                   	push   %eax
  800421:	e8 34 ff ff ff       	call   80035a <vcprintf>
  800426:	83 c4 10             	add    $0x10,%esp
  800429:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  80042c:	c7 05 28 31 80 00 00 	movl   $0x700,0x803128
  800433:	07 00 00 

	return cnt;
  800436:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800439:	c9                   	leave  
  80043a:	c3                   	ret    

0080043b <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  80043b:	55                   	push   %ebp
  80043c:	89 e5                	mov    %esp,%ebp
  80043e:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800441:	e8 d7 0e 00 00       	call   80131d <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800446:	8d 45 0c             	lea    0xc(%ebp),%eax
  800449:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  80044c:	8b 45 08             	mov    0x8(%ebp),%eax
  80044f:	83 ec 08             	sub    $0x8,%esp
  800452:	ff 75 f4             	pushl  -0xc(%ebp)
  800455:	50                   	push   %eax
  800456:	e8 ff fe ff ff       	call   80035a <vcprintf>
  80045b:	83 c4 10             	add    $0x10,%esp
  80045e:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800461:	e8 d1 0e 00 00       	call   801337 <sys_unlock_cons>
	return cnt;
  800466:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800469:	c9                   	leave  
  80046a:	c3                   	ret    

0080046b <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  80046b:	55                   	push   %ebp
  80046c:	89 e5                	mov    %esp,%ebp
  80046e:	53                   	push   %ebx
  80046f:	83 ec 14             	sub    $0x14,%esp
  800472:	8b 45 10             	mov    0x10(%ebp),%eax
  800475:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800478:	8b 45 14             	mov    0x14(%ebp),%eax
  80047b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  80047e:	8b 45 18             	mov    0x18(%ebp),%eax
  800481:	ba 00 00 00 00       	mov    $0x0,%edx
  800486:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800489:	77 55                	ja     8004e0 <printnum+0x75>
  80048b:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80048e:	72 05                	jb     800495 <printnum+0x2a>
  800490:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800493:	77 4b                	ja     8004e0 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800495:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800498:	8d 58 ff             	lea    -0x1(%eax),%ebx
  80049b:	8b 45 18             	mov    0x18(%ebp),%eax
  80049e:	ba 00 00 00 00       	mov    $0x0,%edx
  8004a3:	52                   	push   %edx
  8004a4:	50                   	push   %eax
  8004a5:	ff 75 f4             	pushl  -0xc(%ebp)
  8004a8:	ff 75 f0             	pushl  -0x10(%ebp)
  8004ab:	e8 60 15 00 00       	call   801a10 <__udivdi3>
  8004b0:	83 c4 10             	add    $0x10,%esp
  8004b3:	83 ec 04             	sub    $0x4,%esp
  8004b6:	ff 75 20             	pushl  0x20(%ebp)
  8004b9:	53                   	push   %ebx
  8004ba:	ff 75 18             	pushl  0x18(%ebp)
  8004bd:	52                   	push   %edx
  8004be:	50                   	push   %eax
  8004bf:	ff 75 0c             	pushl  0xc(%ebp)
  8004c2:	ff 75 08             	pushl  0x8(%ebp)
  8004c5:	e8 a1 ff ff ff       	call   80046b <printnum>
  8004ca:	83 c4 20             	add    $0x20,%esp
  8004cd:	eb 1a                	jmp    8004e9 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8004cf:	83 ec 08             	sub    $0x8,%esp
  8004d2:	ff 75 0c             	pushl  0xc(%ebp)
  8004d5:	ff 75 20             	pushl  0x20(%ebp)
  8004d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8004db:	ff d0                	call   *%eax
  8004dd:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  8004e0:	ff 4d 1c             	decl   0x1c(%ebp)
  8004e3:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  8004e7:	7f e6                	jg     8004cf <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8004e9:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8004ec:	bb 00 00 00 00       	mov    $0x0,%ebx
  8004f1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8004f4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8004f7:	53                   	push   %ebx
  8004f8:	51                   	push   %ecx
  8004f9:	52                   	push   %edx
  8004fa:	50                   	push   %eax
  8004fb:	e8 20 16 00 00       	call   801b20 <__umoddi3>
  800500:	83 c4 10             	add    $0x10,%esp
  800503:	05 14 21 80 00       	add    $0x802114,%eax
  800508:	8a 00                	mov    (%eax),%al
  80050a:	0f be c0             	movsbl %al,%eax
  80050d:	83 ec 08             	sub    $0x8,%esp
  800510:	ff 75 0c             	pushl  0xc(%ebp)
  800513:	50                   	push   %eax
  800514:	8b 45 08             	mov    0x8(%ebp),%eax
  800517:	ff d0                	call   *%eax
  800519:	83 c4 10             	add    $0x10,%esp
}
  80051c:	90                   	nop
  80051d:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800520:	c9                   	leave  
  800521:	c3                   	ret    

00800522 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800522:	55                   	push   %ebp
  800523:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800525:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800529:	7e 1c                	jle    800547 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  80052b:	8b 45 08             	mov    0x8(%ebp),%eax
  80052e:	8b 00                	mov    (%eax),%eax
  800530:	8d 50 08             	lea    0x8(%eax),%edx
  800533:	8b 45 08             	mov    0x8(%ebp),%eax
  800536:	89 10                	mov    %edx,(%eax)
  800538:	8b 45 08             	mov    0x8(%ebp),%eax
  80053b:	8b 00                	mov    (%eax),%eax
  80053d:	83 e8 08             	sub    $0x8,%eax
  800540:	8b 50 04             	mov    0x4(%eax),%edx
  800543:	8b 00                	mov    (%eax),%eax
  800545:	eb 40                	jmp    800587 <getuint+0x65>
	else if (lflag)
  800547:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80054b:	74 1e                	je     80056b <getuint+0x49>
		return va_arg(*ap, unsigned long);
  80054d:	8b 45 08             	mov    0x8(%ebp),%eax
  800550:	8b 00                	mov    (%eax),%eax
  800552:	8d 50 04             	lea    0x4(%eax),%edx
  800555:	8b 45 08             	mov    0x8(%ebp),%eax
  800558:	89 10                	mov    %edx,(%eax)
  80055a:	8b 45 08             	mov    0x8(%ebp),%eax
  80055d:	8b 00                	mov    (%eax),%eax
  80055f:	83 e8 04             	sub    $0x4,%eax
  800562:	8b 00                	mov    (%eax),%eax
  800564:	ba 00 00 00 00       	mov    $0x0,%edx
  800569:	eb 1c                	jmp    800587 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  80056b:	8b 45 08             	mov    0x8(%ebp),%eax
  80056e:	8b 00                	mov    (%eax),%eax
  800570:	8d 50 04             	lea    0x4(%eax),%edx
  800573:	8b 45 08             	mov    0x8(%ebp),%eax
  800576:	89 10                	mov    %edx,(%eax)
  800578:	8b 45 08             	mov    0x8(%ebp),%eax
  80057b:	8b 00                	mov    (%eax),%eax
  80057d:	83 e8 04             	sub    $0x4,%eax
  800580:	8b 00                	mov    (%eax),%eax
  800582:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800587:	5d                   	pop    %ebp
  800588:	c3                   	ret    

00800589 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800589:	55                   	push   %ebp
  80058a:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80058c:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800590:	7e 1c                	jle    8005ae <getint+0x25>
		return va_arg(*ap, long long);
  800592:	8b 45 08             	mov    0x8(%ebp),%eax
  800595:	8b 00                	mov    (%eax),%eax
  800597:	8d 50 08             	lea    0x8(%eax),%edx
  80059a:	8b 45 08             	mov    0x8(%ebp),%eax
  80059d:	89 10                	mov    %edx,(%eax)
  80059f:	8b 45 08             	mov    0x8(%ebp),%eax
  8005a2:	8b 00                	mov    (%eax),%eax
  8005a4:	83 e8 08             	sub    $0x8,%eax
  8005a7:	8b 50 04             	mov    0x4(%eax),%edx
  8005aa:	8b 00                	mov    (%eax),%eax
  8005ac:	eb 38                	jmp    8005e6 <getint+0x5d>
	else if (lflag)
  8005ae:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8005b2:	74 1a                	je     8005ce <getint+0x45>
		return va_arg(*ap, long);
  8005b4:	8b 45 08             	mov    0x8(%ebp),%eax
  8005b7:	8b 00                	mov    (%eax),%eax
  8005b9:	8d 50 04             	lea    0x4(%eax),%edx
  8005bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8005bf:	89 10                	mov    %edx,(%eax)
  8005c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8005c4:	8b 00                	mov    (%eax),%eax
  8005c6:	83 e8 04             	sub    $0x4,%eax
  8005c9:	8b 00                	mov    (%eax),%eax
  8005cb:	99                   	cltd   
  8005cc:	eb 18                	jmp    8005e6 <getint+0x5d>
	else
		return va_arg(*ap, int);
  8005ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8005d1:	8b 00                	mov    (%eax),%eax
  8005d3:	8d 50 04             	lea    0x4(%eax),%edx
  8005d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8005d9:	89 10                	mov    %edx,(%eax)
  8005db:	8b 45 08             	mov    0x8(%ebp),%eax
  8005de:	8b 00                	mov    (%eax),%eax
  8005e0:	83 e8 04             	sub    $0x4,%eax
  8005e3:	8b 00                	mov    (%eax),%eax
  8005e5:	99                   	cltd   
}
  8005e6:	5d                   	pop    %ebp
  8005e7:	c3                   	ret    

008005e8 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8005e8:	55                   	push   %ebp
  8005e9:	89 e5                	mov    %esp,%ebp
  8005eb:	56                   	push   %esi
  8005ec:	53                   	push   %ebx
  8005ed:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8005f0:	eb 17                	jmp    800609 <vprintfmt+0x21>
			if (ch == '\0')
  8005f2:	85 db                	test   %ebx,%ebx
  8005f4:	0f 84 c1 03 00 00    	je     8009bb <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8005fa:	83 ec 08             	sub    $0x8,%esp
  8005fd:	ff 75 0c             	pushl  0xc(%ebp)
  800600:	53                   	push   %ebx
  800601:	8b 45 08             	mov    0x8(%ebp),%eax
  800604:	ff d0                	call   *%eax
  800606:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800609:	8b 45 10             	mov    0x10(%ebp),%eax
  80060c:	8d 50 01             	lea    0x1(%eax),%edx
  80060f:	89 55 10             	mov    %edx,0x10(%ebp)
  800612:	8a 00                	mov    (%eax),%al
  800614:	0f b6 d8             	movzbl %al,%ebx
  800617:	83 fb 25             	cmp    $0x25,%ebx
  80061a:	75 d6                	jne    8005f2 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  80061c:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800620:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800627:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  80062e:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800635:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  80063c:	8b 45 10             	mov    0x10(%ebp),%eax
  80063f:	8d 50 01             	lea    0x1(%eax),%edx
  800642:	89 55 10             	mov    %edx,0x10(%ebp)
  800645:	8a 00                	mov    (%eax),%al
  800647:	0f b6 d8             	movzbl %al,%ebx
  80064a:	8d 43 dd             	lea    -0x23(%ebx),%eax
  80064d:	83 f8 5b             	cmp    $0x5b,%eax
  800650:	0f 87 3d 03 00 00    	ja     800993 <vprintfmt+0x3ab>
  800656:	8b 04 85 38 21 80 00 	mov    0x802138(,%eax,4),%eax
  80065d:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  80065f:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800663:	eb d7                	jmp    80063c <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800665:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800669:	eb d1                	jmp    80063c <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80066b:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800672:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800675:	89 d0                	mov    %edx,%eax
  800677:	c1 e0 02             	shl    $0x2,%eax
  80067a:	01 d0                	add    %edx,%eax
  80067c:	01 c0                	add    %eax,%eax
  80067e:	01 d8                	add    %ebx,%eax
  800680:	83 e8 30             	sub    $0x30,%eax
  800683:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800686:	8b 45 10             	mov    0x10(%ebp),%eax
  800689:	8a 00                	mov    (%eax),%al
  80068b:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  80068e:	83 fb 2f             	cmp    $0x2f,%ebx
  800691:	7e 3e                	jle    8006d1 <vprintfmt+0xe9>
  800693:	83 fb 39             	cmp    $0x39,%ebx
  800696:	7f 39                	jg     8006d1 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800698:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  80069b:	eb d5                	jmp    800672 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  80069d:	8b 45 14             	mov    0x14(%ebp),%eax
  8006a0:	83 c0 04             	add    $0x4,%eax
  8006a3:	89 45 14             	mov    %eax,0x14(%ebp)
  8006a6:	8b 45 14             	mov    0x14(%ebp),%eax
  8006a9:	83 e8 04             	sub    $0x4,%eax
  8006ac:	8b 00                	mov    (%eax),%eax
  8006ae:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  8006b1:	eb 1f                	jmp    8006d2 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  8006b3:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8006b7:	79 83                	jns    80063c <vprintfmt+0x54>
				width = 0;
  8006b9:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  8006c0:	e9 77 ff ff ff       	jmp    80063c <vprintfmt+0x54>

		case '#':
			altflag = 1;
  8006c5:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  8006cc:	e9 6b ff ff ff       	jmp    80063c <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  8006d1:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  8006d2:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8006d6:	0f 89 60 ff ff ff    	jns    80063c <vprintfmt+0x54>
				width = precision, precision = -1;
  8006dc:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8006df:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8006e2:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  8006e9:	e9 4e ff ff ff       	jmp    80063c <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8006ee:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8006f1:	e9 46 ff ff ff       	jmp    80063c <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8006f6:	8b 45 14             	mov    0x14(%ebp),%eax
  8006f9:	83 c0 04             	add    $0x4,%eax
  8006fc:	89 45 14             	mov    %eax,0x14(%ebp)
  8006ff:	8b 45 14             	mov    0x14(%ebp),%eax
  800702:	83 e8 04             	sub    $0x4,%eax
  800705:	8b 00                	mov    (%eax),%eax
  800707:	83 ec 08             	sub    $0x8,%esp
  80070a:	ff 75 0c             	pushl  0xc(%ebp)
  80070d:	50                   	push   %eax
  80070e:	8b 45 08             	mov    0x8(%ebp),%eax
  800711:	ff d0                	call   *%eax
  800713:	83 c4 10             	add    $0x10,%esp
			break;
  800716:	e9 9b 02 00 00       	jmp    8009b6 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  80071b:	8b 45 14             	mov    0x14(%ebp),%eax
  80071e:	83 c0 04             	add    $0x4,%eax
  800721:	89 45 14             	mov    %eax,0x14(%ebp)
  800724:	8b 45 14             	mov    0x14(%ebp),%eax
  800727:	83 e8 04             	sub    $0x4,%eax
  80072a:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  80072c:	85 db                	test   %ebx,%ebx
  80072e:	79 02                	jns    800732 <vprintfmt+0x14a>
				err = -err;
  800730:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800732:	83 fb 64             	cmp    $0x64,%ebx
  800735:	7f 0b                	jg     800742 <vprintfmt+0x15a>
  800737:	8b 34 9d 80 1f 80 00 	mov    0x801f80(,%ebx,4),%esi
  80073e:	85 f6                	test   %esi,%esi
  800740:	75 19                	jne    80075b <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800742:	53                   	push   %ebx
  800743:	68 25 21 80 00       	push   $0x802125
  800748:	ff 75 0c             	pushl  0xc(%ebp)
  80074b:	ff 75 08             	pushl  0x8(%ebp)
  80074e:	e8 70 02 00 00       	call   8009c3 <printfmt>
  800753:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800756:	e9 5b 02 00 00       	jmp    8009b6 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  80075b:	56                   	push   %esi
  80075c:	68 2e 21 80 00       	push   $0x80212e
  800761:	ff 75 0c             	pushl  0xc(%ebp)
  800764:	ff 75 08             	pushl  0x8(%ebp)
  800767:	e8 57 02 00 00       	call   8009c3 <printfmt>
  80076c:	83 c4 10             	add    $0x10,%esp
			break;
  80076f:	e9 42 02 00 00       	jmp    8009b6 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800774:	8b 45 14             	mov    0x14(%ebp),%eax
  800777:	83 c0 04             	add    $0x4,%eax
  80077a:	89 45 14             	mov    %eax,0x14(%ebp)
  80077d:	8b 45 14             	mov    0x14(%ebp),%eax
  800780:	83 e8 04             	sub    $0x4,%eax
  800783:	8b 30                	mov    (%eax),%esi
  800785:	85 f6                	test   %esi,%esi
  800787:	75 05                	jne    80078e <vprintfmt+0x1a6>
				p = "(null)";
  800789:	be 31 21 80 00       	mov    $0x802131,%esi
			if (width > 0 && padc != '-')
  80078e:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800792:	7e 6d                	jle    800801 <vprintfmt+0x219>
  800794:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800798:	74 67                	je     800801 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  80079a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80079d:	83 ec 08             	sub    $0x8,%esp
  8007a0:	50                   	push   %eax
  8007a1:	56                   	push   %esi
  8007a2:	e8 1e 03 00 00       	call   800ac5 <strnlen>
  8007a7:	83 c4 10             	add    $0x10,%esp
  8007aa:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  8007ad:	eb 16                	jmp    8007c5 <vprintfmt+0x1dd>
					putch(padc, putdat);
  8007af:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  8007b3:	83 ec 08             	sub    $0x8,%esp
  8007b6:	ff 75 0c             	pushl  0xc(%ebp)
  8007b9:	50                   	push   %eax
  8007ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8007bd:	ff d0                	call   *%eax
  8007bf:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  8007c2:	ff 4d e4             	decl   -0x1c(%ebp)
  8007c5:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8007c9:	7f e4                	jg     8007af <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8007cb:	eb 34                	jmp    800801 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  8007cd:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8007d1:	74 1c                	je     8007ef <vprintfmt+0x207>
  8007d3:	83 fb 1f             	cmp    $0x1f,%ebx
  8007d6:	7e 05                	jle    8007dd <vprintfmt+0x1f5>
  8007d8:	83 fb 7e             	cmp    $0x7e,%ebx
  8007db:	7e 12                	jle    8007ef <vprintfmt+0x207>
					putch('?', putdat);
  8007dd:	83 ec 08             	sub    $0x8,%esp
  8007e0:	ff 75 0c             	pushl  0xc(%ebp)
  8007e3:	6a 3f                	push   $0x3f
  8007e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8007e8:	ff d0                	call   *%eax
  8007ea:	83 c4 10             	add    $0x10,%esp
  8007ed:	eb 0f                	jmp    8007fe <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8007ef:	83 ec 08             	sub    $0x8,%esp
  8007f2:	ff 75 0c             	pushl  0xc(%ebp)
  8007f5:	53                   	push   %ebx
  8007f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8007f9:	ff d0                	call   *%eax
  8007fb:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8007fe:	ff 4d e4             	decl   -0x1c(%ebp)
  800801:	89 f0                	mov    %esi,%eax
  800803:	8d 70 01             	lea    0x1(%eax),%esi
  800806:	8a 00                	mov    (%eax),%al
  800808:	0f be d8             	movsbl %al,%ebx
  80080b:	85 db                	test   %ebx,%ebx
  80080d:	74 24                	je     800833 <vprintfmt+0x24b>
  80080f:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800813:	78 b8                	js     8007cd <vprintfmt+0x1e5>
  800815:	ff 4d e0             	decl   -0x20(%ebp)
  800818:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80081c:	79 af                	jns    8007cd <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  80081e:	eb 13                	jmp    800833 <vprintfmt+0x24b>
				putch(' ', putdat);
  800820:	83 ec 08             	sub    $0x8,%esp
  800823:	ff 75 0c             	pushl  0xc(%ebp)
  800826:	6a 20                	push   $0x20
  800828:	8b 45 08             	mov    0x8(%ebp),%eax
  80082b:	ff d0                	call   *%eax
  80082d:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800830:	ff 4d e4             	decl   -0x1c(%ebp)
  800833:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800837:	7f e7                	jg     800820 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800839:	e9 78 01 00 00       	jmp    8009b6 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  80083e:	83 ec 08             	sub    $0x8,%esp
  800841:	ff 75 e8             	pushl  -0x18(%ebp)
  800844:	8d 45 14             	lea    0x14(%ebp),%eax
  800847:	50                   	push   %eax
  800848:	e8 3c fd ff ff       	call   800589 <getint>
  80084d:	83 c4 10             	add    $0x10,%esp
  800850:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800853:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800856:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800859:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80085c:	85 d2                	test   %edx,%edx
  80085e:	79 23                	jns    800883 <vprintfmt+0x29b>
				putch('-', putdat);
  800860:	83 ec 08             	sub    $0x8,%esp
  800863:	ff 75 0c             	pushl  0xc(%ebp)
  800866:	6a 2d                	push   $0x2d
  800868:	8b 45 08             	mov    0x8(%ebp),%eax
  80086b:	ff d0                	call   *%eax
  80086d:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800870:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800873:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800876:	f7 d8                	neg    %eax
  800878:	83 d2 00             	adc    $0x0,%edx
  80087b:	f7 da                	neg    %edx
  80087d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800880:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800883:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80088a:	e9 bc 00 00 00       	jmp    80094b <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  80088f:	83 ec 08             	sub    $0x8,%esp
  800892:	ff 75 e8             	pushl  -0x18(%ebp)
  800895:	8d 45 14             	lea    0x14(%ebp),%eax
  800898:	50                   	push   %eax
  800899:	e8 84 fc ff ff       	call   800522 <getuint>
  80089e:	83 c4 10             	add    $0x10,%esp
  8008a1:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8008a4:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  8008a7:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8008ae:	e9 98 00 00 00       	jmp    80094b <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  8008b3:	83 ec 08             	sub    $0x8,%esp
  8008b6:	ff 75 0c             	pushl  0xc(%ebp)
  8008b9:	6a 58                	push   $0x58
  8008bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8008be:	ff d0                	call   *%eax
  8008c0:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8008c3:	83 ec 08             	sub    $0x8,%esp
  8008c6:	ff 75 0c             	pushl  0xc(%ebp)
  8008c9:	6a 58                	push   $0x58
  8008cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8008ce:	ff d0                	call   *%eax
  8008d0:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8008d3:	83 ec 08             	sub    $0x8,%esp
  8008d6:	ff 75 0c             	pushl  0xc(%ebp)
  8008d9:	6a 58                	push   $0x58
  8008db:	8b 45 08             	mov    0x8(%ebp),%eax
  8008de:	ff d0                	call   *%eax
  8008e0:	83 c4 10             	add    $0x10,%esp
			break;
  8008e3:	e9 ce 00 00 00       	jmp    8009b6 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  8008e8:	83 ec 08             	sub    $0x8,%esp
  8008eb:	ff 75 0c             	pushl  0xc(%ebp)
  8008ee:	6a 30                	push   $0x30
  8008f0:	8b 45 08             	mov    0x8(%ebp),%eax
  8008f3:	ff d0                	call   *%eax
  8008f5:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  8008f8:	83 ec 08             	sub    $0x8,%esp
  8008fb:	ff 75 0c             	pushl  0xc(%ebp)
  8008fe:	6a 78                	push   $0x78
  800900:	8b 45 08             	mov    0x8(%ebp),%eax
  800903:	ff d0                	call   *%eax
  800905:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800908:	8b 45 14             	mov    0x14(%ebp),%eax
  80090b:	83 c0 04             	add    $0x4,%eax
  80090e:	89 45 14             	mov    %eax,0x14(%ebp)
  800911:	8b 45 14             	mov    0x14(%ebp),%eax
  800914:	83 e8 04             	sub    $0x4,%eax
  800917:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800919:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80091c:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800923:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  80092a:	eb 1f                	jmp    80094b <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  80092c:	83 ec 08             	sub    $0x8,%esp
  80092f:	ff 75 e8             	pushl  -0x18(%ebp)
  800932:	8d 45 14             	lea    0x14(%ebp),%eax
  800935:	50                   	push   %eax
  800936:	e8 e7 fb ff ff       	call   800522 <getuint>
  80093b:	83 c4 10             	add    $0x10,%esp
  80093e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800941:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800944:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  80094b:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  80094f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800952:	83 ec 04             	sub    $0x4,%esp
  800955:	52                   	push   %edx
  800956:	ff 75 e4             	pushl  -0x1c(%ebp)
  800959:	50                   	push   %eax
  80095a:	ff 75 f4             	pushl  -0xc(%ebp)
  80095d:	ff 75 f0             	pushl  -0x10(%ebp)
  800960:	ff 75 0c             	pushl  0xc(%ebp)
  800963:	ff 75 08             	pushl  0x8(%ebp)
  800966:	e8 00 fb ff ff       	call   80046b <printnum>
  80096b:	83 c4 20             	add    $0x20,%esp
			break;
  80096e:	eb 46                	jmp    8009b6 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800970:	83 ec 08             	sub    $0x8,%esp
  800973:	ff 75 0c             	pushl  0xc(%ebp)
  800976:	53                   	push   %ebx
  800977:	8b 45 08             	mov    0x8(%ebp),%eax
  80097a:	ff d0                	call   *%eax
  80097c:	83 c4 10             	add    $0x10,%esp
			break;
  80097f:	eb 35                	jmp    8009b6 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800981:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  800988:	eb 2c                	jmp    8009b6 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  80098a:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  800991:	eb 23                	jmp    8009b6 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800993:	83 ec 08             	sub    $0x8,%esp
  800996:	ff 75 0c             	pushl  0xc(%ebp)
  800999:	6a 25                	push   $0x25
  80099b:	8b 45 08             	mov    0x8(%ebp),%eax
  80099e:	ff d0                	call   *%eax
  8009a0:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  8009a3:	ff 4d 10             	decl   0x10(%ebp)
  8009a6:	eb 03                	jmp    8009ab <vprintfmt+0x3c3>
  8009a8:	ff 4d 10             	decl   0x10(%ebp)
  8009ab:	8b 45 10             	mov    0x10(%ebp),%eax
  8009ae:	48                   	dec    %eax
  8009af:	8a 00                	mov    (%eax),%al
  8009b1:	3c 25                	cmp    $0x25,%al
  8009b3:	75 f3                	jne    8009a8 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  8009b5:	90                   	nop
		}
	}
  8009b6:	e9 35 fc ff ff       	jmp    8005f0 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  8009bb:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  8009bc:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8009bf:	5b                   	pop    %ebx
  8009c0:	5e                   	pop    %esi
  8009c1:	5d                   	pop    %ebp
  8009c2:	c3                   	ret    

008009c3 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  8009c3:	55                   	push   %ebp
  8009c4:	89 e5                	mov    %esp,%ebp
  8009c6:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  8009c9:	8d 45 10             	lea    0x10(%ebp),%eax
  8009cc:	83 c0 04             	add    $0x4,%eax
  8009cf:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  8009d2:	8b 45 10             	mov    0x10(%ebp),%eax
  8009d5:	ff 75 f4             	pushl  -0xc(%ebp)
  8009d8:	50                   	push   %eax
  8009d9:	ff 75 0c             	pushl  0xc(%ebp)
  8009dc:	ff 75 08             	pushl  0x8(%ebp)
  8009df:	e8 04 fc ff ff       	call   8005e8 <vprintfmt>
  8009e4:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  8009e7:	90                   	nop
  8009e8:	c9                   	leave  
  8009e9:	c3                   	ret    

008009ea <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  8009ea:	55                   	push   %ebp
  8009eb:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  8009ed:	8b 45 0c             	mov    0xc(%ebp),%eax
  8009f0:	8b 40 08             	mov    0x8(%eax),%eax
  8009f3:	8d 50 01             	lea    0x1(%eax),%edx
  8009f6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8009f9:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  8009fc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8009ff:	8b 10                	mov    (%eax),%edx
  800a01:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a04:	8b 40 04             	mov    0x4(%eax),%eax
  800a07:	39 c2                	cmp    %eax,%edx
  800a09:	73 12                	jae    800a1d <sprintputch+0x33>
		*b->buf++ = ch;
  800a0b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a0e:	8b 00                	mov    (%eax),%eax
  800a10:	8d 48 01             	lea    0x1(%eax),%ecx
  800a13:	8b 55 0c             	mov    0xc(%ebp),%edx
  800a16:	89 0a                	mov    %ecx,(%edx)
  800a18:	8b 55 08             	mov    0x8(%ebp),%edx
  800a1b:	88 10                	mov    %dl,(%eax)
}
  800a1d:	90                   	nop
  800a1e:	5d                   	pop    %ebp
  800a1f:	c3                   	ret    

00800a20 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800a20:	55                   	push   %ebp
  800a21:	89 e5                	mov    %esp,%ebp
  800a23:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800a26:	8b 45 08             	mov    0x8(%ebp),%eax
  800a29:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800a2c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a2f:	8d 50 ff             	lea    -0x1(%eax),%edx
  800a32:	8b 45 08             	mov    0x8(%ebp),%eax
  800a35:	01 d0                	add    %edx,%eax
  800a37:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a3a:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800a41:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800a45:	74 06                	je     800a4d <vsnprintf+0x2d>
  800a47:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800a4b:	7f 07                	jg     800a54 <vsnprintf+0x34>
		return -E_INVAL;
  800a4d:	b8 03 00 00 00       	mov    $0x3,%eax
  800a52:	eb 20                	jmp    800a74 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800a54:	ff 75 14             	pushl  0x14(%ebp)
  800a57:	ff 75 10             	pushl  0x10(%ebp)
  800a5a:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800a5d:	50                   	push   %eax
  800a5e:	68 ea 09 80 00       	push   $0x8009ea
  800a63:	e8 80 fb ff ff       	call   8005e8 <vprintfmt>
  800a68:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800a6b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800a6e:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800a71:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800a74:	c9                   	leave  
  800a75:	c3                   	ret    

00800a76 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800a76:	55                   	push   %ebp
  800a77:	89 e5                	mov    %esp,%ebp
  800a79:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800a7c:	8d 45 10             	lea    0x10(%ebp),%eax
  800a7f:	83 c0 04             	add    $0x4,%eax
  800a82:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800a85:	8b 45 10             	mov    0x10(%ebp),%eax
  800a88:	ff 75 f4             	pushl  -0xc(%ebp)
  800a8b:	50                   	push   %eax
  800a8c:	ff 75 0c             	pushl  0xc(%ebp)
  800a8f:	ff 75 08             	pushl  0x8(%ebp)
  800a92:	e8 89 ff ff ff       	call   800a20 <vsnprintf>
  800a97:	83 c4 10             	add    $0x10,%esp
  800a9a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800a9d:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800aa0:	c9                   	leave  
  800aa1:	c3                   	ret    

00800aa2 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800aa2:	55                   	push   %ebp
  800aa3:	89 e5                	mov    %esp,%ebp
  800aa5:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800aa8:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800aaf:	eb 06                	jmp    800ab7 <strlen+0x15>
		n++;
  800ab1:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800ab4:	ff 45 08             	incl   0x8(%ebp)
  800ab7:	8b 45 08             	mov    0x8(%ebp),%eax
  800aba:	8a 00                	mov    (%eax),%al
  800abc:	84 c0                	test   %al,%al
  800abe:	75 f1                	jne    800ab1 <strlen+0xf>
		n++;
	return n;
  800ac0:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800ac3:	c9                   	leave  
  800ac4:	c3                   	ret    

00800ac5 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800ac5:	55                   	push   %ebp
  800ac6:	89 e5                	mov    %esp,%ebp
  800ac8:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800acb:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800ad2:	eb 09                	jmp    800add <strnlen+0x18>
		n++;
  800ad4:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800ad7:	ff 45 08             	incl   0x8(%ebp)
  800ada:	ff 4d 0c             	decl   0xc(%ebp)
  800add:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800ae1:	74 09                	je     800aec <strnlen+0x27>
  800ae3:	8b 45 08             	mov    0x8(%ebp),%eax
  800ae6:	8a 00                	mov    (%eax),%al
  800ae8:	84 c0                	test   %al,%al
  800aea:	75 e8                	jne    800ad4 <strnlen+0xf>
		n++;
	return n;
  800aec:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800aef:	c9                   	leave  
  800af0:	c3                   	ret    

00800af1 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800af1:	55                   	push   %ebp
  800af2:	89 e5                	mov    %esp,%ebp
  800af4:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800af7:	8b 45 08             	mov    0x8(%ebp),%eax
  800afa:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800afd:	90                   	nop
  800afe:	8b 45 08             	mov    0x8(%ebp),%eax
  800b01:	8d 50 01             	lea    0x1(%eax),%edx
  800b04:	89 55 08             	mov    %edx,0x8(%ebp)
  800b07:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b0a:	8d 4a 01             	lea    0x1(%edx),%ecx
  800b0d:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800b10:	8a 12                	mov    (%edx),%dl
  800b12:	88 10                	mov    %dl,(%eax)
  800b14:	8a 00                	mov    (%eax),%al
  800b16:	84 c0                	test   %al,%al
  800b18:	75 e4                	jne    800afe <strcpy+0xd>
		/* do nothing */;
	return ret;
  800b1a:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800b1d:	c9                   	leave  
  800b1e:	c3                   	ret    

00800b1f <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800b1f:	55                   	push   %ebp
  800b20:	89 e5                	mov    %esp,%ebp
  800b22:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800b25:	8b 45 08             	mov    0x8(%ebp),%eax
  800b28:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800b2b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800b32:	eb 1f                	jmp    800b53 <strncpy+0x34>
		*dst++ = *src;
  800b34:	8b 45 08             	mov    0x8(%ebp),%eax
  800b37:	8d 50 01             	lea    0x1(%eax),%edx
  800b3a:	89 55 08             	mov    %edx,0x8(%ebp)
  800b3d:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b40:	8a 12                	mov    (%edx),%dl
  800b42:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800b44:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b47:	8a 00                	mov    (%eax),%al
  800b49:	84 c0                	test   %al,%al
  800b4b:	74 03                	je     800b50 <strncpy+0x31>
			src++;
  800b4d:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800b50:	ff 45 fc             	incl   -0x4(%ebp)
  800b53:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800b56:	3b 45 10             	cmp    0x10(%ebp),%eax
  800b59:	72 d9                	jb     800b34 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800b5b:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800b5e:	c9                   	leave  
  800b5f:	c3                   	ret    

00800b60 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800b60:	55                   	push   %ebp
  800b61:	89 e5                	mov    %esp,%ebp
  800b63:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800b66:	8b 45 08             	mov    0x8(%ebp),%eax
  800b69:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800b6c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800b70:	74 30                	je     800ba2 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800b72:	eb 16                	jmp    800b8a <strlcpy+0x2a>
			*dst++ = *src++;
  800b74:	8b 45 08             	mov    0x8(%ebp),%eax
  800b77:	8d 50 01             	lea    0x1(%eax),%edx
  800b7a:	89 55 08             	mov    %edx,0x8(%ebp)
  800b7d:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b80:	8d 4a 01             	lea    0x1(%edx),%ecx
  800b83:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800b86:	8a 12                	mov    (%edx),%dl
  800b88:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800b8a:	ff 4d 10             	decl   0x10(%ebp)
  800b8d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800b91:	74 09                	je     800b9c <strlcpy+0x3c>
  800b93:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b96:	8a 00                	mov    (%eax),%al
  800b98:	84 c0                	test   %al,%al
  800b9a:	75 d8                	jne    800b74 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800b9c:	8b 45 08             	mov    0x8(%ebp),%eax
  800b9f:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800ba2:	8b 55 08             	mov    0x8(%ebp),%edx
  800ba5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800ba8:	29 c2                	sub    %eax,%edx
  800baa:	89 d0                	mov    %edx,%eax
}
  800bac:	c9                   	leave  
  800bad:	c3                   	ret    

00800bae <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800bae:	55                   	push   %ebp
  800baf:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800bb1:	eb 06                	jmp    800bb9 <strcmp+0xb>
		p++, q++;
  800bb3:	ff 45 08             	incl   0x8(%ebp)
  800bb6:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800bb9:	8b 45 08             	mov    0x8(%ebp),%eax
  800bbc:	8a 00                	mov    (%eax),%al
  800bbe:	84 c0                	test   %al,%al
  800bc0:	74 0e                	je     800bd0 <strcmp+0x22>
  800bc2:	8b 45 08             	mov    0x8(%ebp),%eax
  800bc5:	8a 10                	mov    (%eax),%dl
  800bc7:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bca:	8a 00                	mov    (%eax),%al
  800bcc:	38 c2                	cmp    %al,%dl
  800bce:	74 e3                	je     800bb3 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800bd0:	8b 45 08             	mov    0x8(%ebp),%eax
  800bd3:	8a 00                	mov    (%eax),%al
  800bd5:	0f b6 d0             	movzbl %al,%edx
  800bd8:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bdb:	8a 00                	mov    (%eax),%al
  800bdd:	0f b6 c0             	movzbl %al,%eax
  800be0:	29 c2                	sub    %eax,%edx
  800be2:	89 d0                	mov    %edx,%eax
}
  800be4:	5d                   	pop    %ebp
  800be5:	c3                   	ret    

00800be6 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800be6:	55                   	push   %ebp
  800be7:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800be9:	eb 09                	jmp    800bf4 <strncmp+0xe>
		n--, p++, q++;
  800beb:	ff 4d 10             	decl   0x10(%ebp)
  800bee:	ff 45 08             	incl   0x8(%ebp)
  800bf1:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800bf4:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800bf8:	74 17                	je     800c11 <strncmp+0x2b>
  800bfa:	8b 45 08             	mov    0x8(%ebp),%eax
  800bfd:	8a 00                	mov    (%eax),%al
  800bff:	84 c0                	test   %al,%al
  800c01:	74 0e                	je     800c11 <strncmp+0x2b>
  800c03:	8b 45 08             	mov    0x8(%ebp),%eax
  800c06:	8a 10                	mov    (%eax),%dl
  800c08:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c0b:	8a 00                	mov    (%eax),%al
  800c0d:	38 c2                	cmp    %al,%dl
  800c0f:	74 da                	je     800beb <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800c11:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800c15:	75 07                	jne    800c1e <strncmp+0x38>
		return 0;
  800c17:	b8 00 00 00 00       	mov    $0x0,%eax
  800c1c:	eb 14                	jmp    800c32 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800c1e:	8b 45 08             	mov    0x8(%ebp),%eax
  800c21:	8a 00                	mov    (%eax),%al
  800c23:	0f b6 d0             	movzbl %al,%edx
  800c26:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c29:	8a 00                	mov    (%eax),%al
  800c2b:	0f b6 c0             	movzbl %al,%eax
  800c2e:	29 c2                	sub    %eax,%edx
  800c30:	89 d0                	mov    %edx,%eax
}
  800c32:	5d                   	pop    %ebp
  800c33:	c3                   	ret    

00800c34 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800c34:	55                   	push   %ebp
  800c35:	89 e5                	mov    %esp,%ebp
  800c37:	83 ec 04             	sub    $0x4,%esp
  800c3a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c3d:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800c40:	eb 12                	jmp    800c54 <strchr+0x20>
		if (*s == c)
  800c42:	8b 45 08             	mov    0x8(%ebp),%eax
  800c45:	8a 00                	mov    (%eax),%al
  800c47:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800c4a:	75 05                	jne    800c51 <strchr+0x1d>
			return (char *) s;
  800c4c:	8b 45 08             	mov    0x8(%ebp),%eax
  800c4f:	eb 11                	jmp    800c62 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800c51:	ff 45 08             	incl   0x8(%ebp)
  800c54:	8b 45 08             	mov    0x8(%ebp),%eax
  800c57:	8a 00                	mov    (%eax),%al
  800c59:	84 c0                	test   %al,%al
  800c5b:	75 e5                	jne    800c42 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800c5d:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800c62:	c9                   	leave  
  800c63:	c3                   	ret    

00800c64 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800c64:	55                   	push   %ebp
  800c65:	89 e5                	mov    %esp,%ebp
  800c67:	83 ec 04             	sub    $0x4,%esp
  800c6a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c6d:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800c70:	eb 0d                	jmp    800c7f <strfind+0x1b>
		if (*s == c)
  800c72:	8b 45 08             	mov    0x8(%ebp),%eax
  800c75:	8a 00                	mov    (%eax),%al
  800c77:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800c7a:	74 0e                	je     800c8a <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800c7c:	ff 45 08             	incl   0x8(%ebp)
  800c7f:	8b 45 08             	mov    0x8(%ebp),%eax
  800c82:	8a 00                	mov    (%eax),%al
  800c84:	84 c0                	test   %al,%al
  800c86:	75 ea                	jne    800c72 <strfind+0xe>
  800c88:	eb 01                	jmp    800c8b <strfind+0x27>
		if (*s == c)
			break;
  800c8a:	90                   	nop
	return (char *) s;
  800c8b:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800c8e:	c9                   	leave  
  800c8f:	c3                   	ret    

00800c90 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800c90:	55                   	push   %ebp
  800c91:	89 e5                	mov    %esp,%ebp
  800c93:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800c96:	8b 45 08             	mov    0x8(%ebp),%eax
  800c99:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800c9c:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800ca0:	76 63                	jbe    800d05 <memset+0x75>
		uint64 data_block = c;
  800ca2:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ca5:	99                   	cltd   
  800ca6:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ca9:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800cac:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800caf:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800cb2:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800cb6:	c1 e0 08             	shl    $0x8,%eax
  800cb9:	09 45 f0             	or     %eax,-0x10(%ebp)
  800cbc:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800cbf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800cc2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800cc5:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800cc9:	c1 e0 10             	shl    $0x10,%eax
  800ccc:	09 45 f0             	or     %eax,-0x10(%ebp)
  800ccf:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800cd2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800cd5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800cd8:	89 c2                	mov    %eax,%edx
  800cda:	b8 00 00 00 00       	mov    $0x0,%eax
  800cdf:	09 45 f0             	or     %eax,-0x10(%ebp)
  800ce2:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800ce5:	eb 18                	jmp    800cff <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800ce7:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800cea:	8d 41 08             	lea    0x8(%ecx),%eax
  800ced:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800cf0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800cf3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800cf6:	89 01                	mov    %eax,(%ecx)
  800cf8:	89 51 04             	mov    %edx,0x4(%ecx)
  800cfb:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800cff:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800d03:	77 e2                	ja     800ce7 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800d05:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800d09:	74 23                	je     800d2e <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800d0b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d0e:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800d11:	eb 0e                	jmp    800d21 <memset+0x91>
			*p8++ = (uint8)c;
  800d13:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800d16:	8d 50 01             	lea    0x1(%eax),%edx
  800d19:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800d1c:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d1f:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800d21:	8b 45 10             	mov    0x10(%ebp),%eax
  800d24:	8d 50 ff             	lea    -0x1(%eax),%edx
  800d27:	89 55 10             	mov    %edx,0x10(%ebp)
  800d2a:	85 c0                	test   %eax,%eax
  800d2c:	75 e5                	jne    800d13 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800d2e:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800d31:	c9                   	leave  
  800d32:	c3                   	ret    

00800d33 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800d33:	55                   	push   %ebp
  800d34:	89 e5                	mov    %esp,%ebp
  800d36:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800d39:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d3c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800d3f:	8b 45 08             	mov    0x8(%ebp),%eax
  800d42:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800d45:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800d49:	76 24                	jbe    800d6f <memcpy+0x3c>
		while(n >= 8){
  800d4b:	eb 1c                	jmp    800d69 <memcpy+0x36>
			*d64 = *s64;
  800d4d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d50:	8b 50 04             	mov    0x4(%eax),%edx
  800d53:	8b 00                	mov    (%eax),%eax
  800d55:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  800d58:	89 01                	mov    %eax,(%ecx)
  800d5a:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  800d5d:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  800d61:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  800d65:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  800d69:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800d6d:	77 de                	ja     800d4d <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  800d6f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800d73:	74 31                	je     800da6 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  800d75:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d78:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  800d7b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800d7e:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  800d81:	eb 16                	jmp    800d99 <memcpy+0x66>
			*d8++ = *s8++;
  800d83:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d86:	8d 50 01             	lea    0x1(%eax),%edx
  800d89:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800d8c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d8f:	8d 4a 01             	lea    0x1(%edx),%ecx
  800d92:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  800d95:	8a 12                	mov    (%edx),%dl
  800d97:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  800d99:	8b 45 10             	mov    0x10(%ebp),%eax
  800d9c:	8d 50 ff             	lea    -0x1(%eax),%edx
  800d9f:	89 55 10             	mov    %edx,0x10(%ebp)
  800da2:	85 c0                	test   %eax,%eax
  800da4:	75 dd                	jne    800d83 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  800da6:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800da9:	c9                   	leave  
  800daa:	c3                   	ret    

00800dab <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  800dab:	55                   	push   %ebp
  800dac:	89 e5                	mov    %esp,%ebp
  800dae:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  800db1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800db4:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  800db7:	8b 45 08             	mov    0x8(%ebp),%eax
  800dba:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  800dbd:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800dc0:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800dc3:	73 50                	jae    800e15 <memmove+0x6a>
  800dc5:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800dc8:	8b 45 10             	mov    0x10(%ebp),%eax
  800dcb:	01 d0                	add    %edx,%eax
  800dcd:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800dd0:	76 43                	jbe    800e15 <memmove+0x6a>
		s += n;
  800dd2:	8b 45 10             	mov    0x10(%ebp),%eax
  800dd5:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  800dd8:	8b 45 10             	mov    0x10(%ebp),%eax
  800ddb:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  800dde:	eb 10                	jmp    800df0 <memmove+0x45>
			*--d = *--s;
  800de0:	ff 4d f8             	decl   -0x8(%ebp)
  800de3:	ff 4d fc             	decl   -0x4(%ebp)
  800de6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800de9:	8a 10                	mov    (%eax),%dl
  800deb:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800dee:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  800df0:	8b 45 10             	mov    0x10(%ebp),%eax
  800df3:	8d 50 ff             	lea    -0x1(%eax),%edx
  800df6:	89 55 10             	mov    %edx,0x10(%ebp)
  800df9:	85 c0                	test   %eax,%eax
  800dfb:	75 e3                	jne    800de0 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  800dfd:	eb 23                	jmp    800e22 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  800dff:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e02:	8d 50 01             	lea    0x1(%eax),%edx
  800e05:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800e08:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800e0b:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e0e:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  800e11:	8a 12                	mov    (%edx),%dl
  800e13:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  800e15:	8b 45 10             	mov    0x10(%ebp),%eax
  800e18:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e1b:	89 55 10             	mov    %edx,0x10(%ebp)
  800e1e:	85 c0                	test   %eax,%eax
  800e20:	75 dd                	jne    800dff <memmove+0x54>
			*d++ = *s++;

	return dst;
  800e22:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800e25:	c9                   	leave  
  800e26:	c3                   	ret    

00800e27 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  800e27:	55                   	push   %ebp
  800e28:	89 e5                	mov    %esp,%ebp
  800e2a:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  800e2d:	8b 45 08             	mov    0x8(%ebp),%eax
  800e30:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  800e33:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e36:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  800e39:	eb 2a                	jmp    800e65 <memcmp+0x3e>
		if (*s1 != *s2)
  800e3b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e3e:	8a 10                	mov    (%eax),%dl
  800e40:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e43:	8a 00                	mov    (%eax),%al
  800e45:	38 c2                	cmp    %al,%dl
  800e47:	74 16                	je     800e5f <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  800e49:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e4c:	8a 00                	mov    (%eax),%al
  800e4e:	0f b6 d0             	movzbl %al,%edx
  800e51:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e54:	8a 00                	mov    (%eax),%al
  800e56:	0f b6 c0             	movzbl %al,%eax
  800e59:	29 c2                	sub    %eax,%edx
  800e5b:	89 d0                	mov    %edx,%eax
  800e5d:	eb 18                	jmp    800e77 <memcmp+0x50>
		s1++, s2++;
  800e5f:	ff 45 fc             	incl   -0x4(%ebp)
  800e62:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  800e65:	8b 45 10             	mov    0x10(%ebp),%eax
  800e68:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e6b:	89 55 10             	mov    %edx,0x10(%ebp)
  800e6e:	85 c0                	test   %eax,%eax
  800e70:	75 c9                	jne    800e3b <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  800e72:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800e77:	c9                   	leave  
  800e78:	c3                   	ret    

00800e79 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  800e79:	55                   	push   %ebp
  800e7a:	89 e5                	mov    %esp,%ebp
  800e7c:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  800e7f:	8b 55 08             	mov    0x8(%ebp),%edx
  800e82:	8b 45 10             	mov    0x10(%ebp),%eax
  800e85:	01 d0                	add    %edx,%eax
  800e87:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  800e8a:	eb 15                	jmp    800ea1 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  800e8c:	8b 45 08             	mov    0x8(%ebp),%eax
  800e8f:	8a 00                	mov    (%eax),%al
  800e91:	0f b6 d0             	movzbl %al,%edx
  800e94:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e97:	0f b6 c0             	movzbl %al,%eax
  800e9a:	39 c2                	cmp    %eax,%edx
  800e9c:	74 0d                	je     800eab <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  800e9e:	ff 45 08             	incl   0x8(%ebp)
  800ea1:	8b 45 08             	mov    0x8(%ebp),%eax
  800ea4:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  800ea7:	72 e3                	jb     800e8c <memfind+0x13>
  800ea9:	eb 01                	jmp    800eac <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  800eab:	90                   	nop
	return (void *) s;
  800eac:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800eaf:	c9                   	leave  
  800eb0:	c3                   	ret    

00800eb1 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  800eb1:	55                   	push   %ebp
  800eb2:	89 e5                	mov    %esp,%ebp
  800eb4:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  800eb7:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  800ebe:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  800ec5:	eb 03                	jmp    800eca <strtol+0x19>
		s++;
  800ec7:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  800eca:	8b 45 08             	mov    0x8(%ebp),%eax
  800ecd:	8a 00                	mov    (%eax),%al
  800ecf:	3c 20                	cmp    $0x20,%al
  800ed1:	74 f4                	je     800ec7 <strtol+0x16>
  800ed3:	8b 45 08             	mov    0x8(%ebp),%eax
  800ed6:	8a 00                	mov    (%eax),%al
  800ed8:	3c 09                	cmp    $0x9,%al
  800eda:	74 eb                	je     800ec7 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  800edc:	8b 45 08             	mov    0x8(%ebp),%eax
  800edf:	8a 00                	mov    (%eax),%al
  800ee1:	3c 2b                	cmp    $0x2b,%al
  800ee3:	75 05                	jne    800eea <strtol+0x39>
		s++;
  800ee5:	ff 45 08             	incl   0x8(%ebp)
  800ee8:	eb 13                	jmp    800efd <strtol+0x4c>
	else if (*s == '-')
  800eea:	8b 45 08             	mov    0x8(%ebp),%eax
  800eed:	8a 00                	mov    (%eax),%al
  800eef:	3c 2d                	cmp    $0x2d,%al
  800ef1:	75 0a                	jne    800efd <strtol+0x4c>
		s++, neg = 1;
  800ef3:	ff 45 08             	incl   0x8(%ebp)
  800ef6:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  800efd:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f01:	74 06                	je     800f09 <strtol+0x58>
  800f03:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  800f07:	75 20                	jne    800f29 <strtol+0x78>
  800f09:	8b 45 08             	mov    0x8(%ebp),%eax
  800f0c:	8a 00                	mov    (%eax),%al
  800f0e:	3c 30                	cmp    $0x30,%al
  800f10:	75 17                	jne    800f29 <strtol+0x78>
  800f12:	8b 45 08             	mov    0x8(%ebp),%eax
  800f15:	40                   	inc    %eax
  800f16:	8a 00                	mov    (%eax),%al
  800f18:	3c 78                	cmp    $0x78,%al
  800f1a:	75 0d                	jne    800f29 <strtol+0x78>
		s += 2, base = 16;
  800f1c:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  800f20:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  800f27:	eb 28                	jmp    800f51 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  800f29:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f2d:	75 15                	jne    800f44 <strtol+0x93>
  800f2f:	8b 45 08             	mov    0x8(%ebp),%eax
  800f32:	8a 00                	mov    (%eax),%al
  800f34:	3c 30                	cmp    $0x30,%al
  800f36:	75 0c                	jne    800f44 <strtol+0x93>
		s++, base = 8;
  800f38:	ff 45 08             	incl   0x8(%ebp)
  800f3b:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  800f42:	eb 0d                	jmp    800f51 <strtol+0xa0>
	else if (base == 0)
  800f44:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f48:	75 07                	jne    800f51 <strtol+0xa0>
		base = 10;
  800f4a:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  800f51:	8b 45 08             	mov    0x8(%ebp),%eax
  800f54:	8a 00                	mov    (%eax),%al
  800f56:	3c 2f                	cmp    $0x2f,%al
  800f58:	7e 19                	jle    800f73 <strtol+0xc2>
  800f5a:	8b 45 08             	mov    0x8(%ebp),%eax
  800f5d:	8a 00                	mov    (%eax),%al
  800f5f:	3c 39                	cmp    $0x39,%al
  800f61:	7f 10                	jg     800f73 <strtol+0xc2>
			dig = *s - '0';
  800f63:	8b 45 08             	mov    0x8(%ebp),%eax
  800f66:	8a 00                	mov    (%eax),%al
  800f68:	0f be c0             	movsbl %al,%eax
  800f6b:	83 e8 30             	sub    $0x30,%eax
  800f6e:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800f71:	eb 42                	jmp    800fb5 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  800f73:	8b 45 08             	mov    0x8(%ebp),%eax
  800f76:	8a 00                	mov    (%eax),%al
  800f78:	3c 60                	cmp    $0x60,%al
  800f7a:	7e 19                	jle    800f95 <strtol+0xe4>
  800f7c:	8b 45 08             	mov    0x8(%ebp),%eax
  800f7f:	8a 00                	mov    (%eax),%al
  800f81:	3c 7a                	cmp    $0x7a,%al
  800f83:	7f 10                	jg     800f95 <strtol+0xe4>
			dig = *s - 'a' + 10;
  800f85:	8b 45 08             	mov    0x8(%ebp),%eax
  800f88:	8a 00                	mov    (%eax),%al
  800f8a:	0f be c0             	movsbl %al,%eax
  800f8d:	83 e8 57             	sub    $0x57,%eax
  800f90:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800f93:	eb 20                	jmp    800fb5 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  800f95:	8b 45 08             	mov    0x8(%ebp),%eax
  800f98:	8a 00                	mov    (%eax),%al
  800f9a:	3c 40                	cmp    $0x40,%al
  800f9c:	7e 39                	jle    800fd7 <strtol+0x126>
  800f9e:	8b 45 08             	mov    0x8(%ebp),%eax
  800fa1:	8a 00                	mov    (%eax),%al
  800fa3:	3c 5a                	cmp    $0x5a,%al
  800fa5:	7f 30                	jg     800fd7 <strtol+0x126>
			dig = *s - 'A' + 10;
  800fa7:	8b 45 08             	mov    0x8(%ebp),%eax
  800faa:	8a 00                	mov    (%eax),%al
  800fac:	0f be c0             	movsbl %al,%eax
  800faf:	83 e8 37             	sub    $0x37,%eax
  800fb2:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  800fb5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800fb8:	3b 45 10             	cmp    0x10(%ebp),%eax
  800fbb:	7d 19                	jge    800fd6 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  800fbd:	ff 45 08             	incl   0x8(%ebp)
  800fc0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800fc3:	0f af 45 10          	imul   0x10(%ebp),%eax
  800fc7:	89 c2                	mov    %eax,%edx
  800fc9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800fcc:	01 d0                	add    %edx,%eax
  800fce:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  800fd1:	e9 7b ff ff ff       	jmp    800f51 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  800fd6:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  800fd7:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800fdb:	74 08                	je     800fe5 <strtol+0x134>
		*endptr = (char *) s;
  800fdd:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fe0:	8b 55 08             	mov    0x8(%ebp),%edx
  800fe3:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  800fe5:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  800fe9:	74 07                	je     800ff2 <strtol+0x141>
  800feb:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800fee:	f7 d8                	neg    %eax
  800ff0:	eb 03                	jmp    800ff5 <strtol+0x144>
  800ff2:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800ff5:	c9                   	leave  
  800ff6:	c3                   	ret    

00800ff7 <ltostr>:

void
ltostr(long value, char *str)
{
  800ff7:	55                   	push   %ebp
  800ff8:	89 e5                	mov    %esp,%ebp
  800ffa:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  800ffd:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801004:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  80100b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80100f:	79 13                	jns    801024 <ltostr+0x2d>
	{
		neg = 1;
  801011:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801018:	8b 45 0c             	mov    0xc(%ebp),%eax
  80101b:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  80101e:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801021:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801024:	8b 45 08             	mov    0x8(%ebp),%eax
  801027:	b9 0a 00 00 00       	mov    $0xa,%ecx
  80102c:	99                   	cltd   
  80102d:	f7 f9                	idiv   %ecx
  80102f:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801032:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801035:	8d 50 01             	lea    0x1(%eax),%edx
  801038:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80103b:	89 c2                	mov    %eax,%edx
  80103d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801040:	01 d0                	add    %edx,%eax
  801042:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801045:	83 c2 30             	add    $0x30,%edx
  801048:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  80104a:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80104d:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801052:	f7 e9                	imul   %ecx
  801054:	c1 fa 02             	sar    $0x2,%edx
  801057:	89 c8                	mov    %ecx,%eax
  801059:	c1 f8 1f             	sar    $0x1f,%eax
  80105c:	29 c2                	sub    %eax,%edx
  80105e:	89 d0                	mov    %edx,%eax
  801060:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801063:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801067:	75 bb                	jne    801024 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801069:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801070:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801073:	48                   	dec    %eax
  801074:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801077:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80107b:	74 3d                	je     8010ba <ltostr+0xc3>
		start = 1 ;
  80107d:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801084:	eb 34                	jmp    8010ba <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801086:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801089:	8b 45 0c             	mov    0xc(%ebp),%eax
  80108c:	01 d0                	add    %edx,%eax
  80108e:	8a 00                	mov    (%eax),%al
  801090:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801093:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801096:	8b 45 0c             	mov    0xc(%ebp),%eax
  801099:	01 c2                	add    %eax,%edx
  80109b:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  80109e:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010a1:	01 c8                	add    %ecx,%eax
  8010a3:	8a 00                	mov    (%eax),%al
  8010a5:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  8010a7:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8010aa:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010ad:	01 c2                	add    %eax,%edx
  8010af:	8a 45 eb             	mov    -0x15(%ebp),%al
  8010b2:	88 02                	mov    %al,(%edx)
		start++ ;
  8010b4:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8010b7:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8010ba:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8010bd:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8010c0:	7c c4                	jl     801086 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  8010c2:	8b 55 f8             	mov    -0x8(%ebp),%edx
  8010c5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010c8:	01 d0                	add    %edx,%eax
  8010ca:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  8010cd:	90                   	nop
  8010ce:	c9                   	leave  
  8010cf:	c3                   	ret    

008010d0 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  8010d0:	55                   	push   %ebp
  8010d1:	89 e5                	mov    %esp,%ebp
  8010d3:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  8010d6:	ff 75 08             	pushl  0x8(%ebp)
  8010d9:	e8 c4 f9 ff ff       	call   800aa2 <strlen>
  8010de:	83 c4 04             	add    $0x4,%esp
  8010e1:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  8010e4:	ff 75 0c             	pushl  0xc(%ebp)
  8010e7:	e8 b6 f9 ff ff       	call   800aa2 <strlen>
  8010ec:	83 c4 04             	add    $0x4,%esp
  8010ef:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  8010f2:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8010f9:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801100:	eb 17                	jmp    801119 <strcconcat+0x49>
		final[s] = str1[s] ;
  801102:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801105:	8b 45 10             	mov    0x10(%ebp),%eax
  801108:	01 c2                	add    %eax,%edx
  80110a:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80110d:	8b 45 08             	mov    0x8(%ebp),%eax
  801110:	01 c8                	add    %ecx,%eax
  801112:	8a 00                	mov    (%eax),%al
  801114:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801116:	ff 45 fc             	incl   -0x4(%ebp)
  801119:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80111c:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80111f:	7c e1                	jl     801102 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801121:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801128:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  80112f:	eb 1f                	jmp    801150 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801131:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801134:	8d 50 01             	lea    0x1(%eax),%edx
  801137:	89 55 fc             	mov    %edx,-0x4(%ebp)
  80113a:	89 c2                	mov    %eax,%edx
  80113c:	8b 45 10             	mov    0x10(%ebp),%eax
  80113f:	01 c2                	add    %eax,%edx
  801141:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801144:	8b 45 0c             	mov    0xc(%ebp),%eax
  801147:	01 c8                	add    %ecx,%eax
  801149:	8a 00                	mov    (%eax),%al
  80114b:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  80114d:	ff 45 f8             	incl   -0x8(%ebp)
  801150:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801153:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801156:	7c d9                	jl     801131 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801158:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80115b:	8b 45 10             	mov    0x10(%ebp),%eax
  80115e:	01 d0                	add    %edx,%eax
  801160:	c6 00 00             	movb   $0x0,(%eax)
}
  801163:	90                   	nop
  801164:	c9                   	leave  
  801165:	c3                   	ret    

00801166 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801166:	55                   	push   %ebp
  801167:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801169:	8b 45 14             	mov    0x14(%ebp),%eax
  80116c:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801172:	8b 45 14             	mov    0x14(%ebp),%eax
  801175:	8b 00                	mov    (%eax),%eax
  801177:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80117e:	8b 45 10             	mov    0x10(%ebp),%eax
  801181:	01 d0                	add    %edx,%eax
  801183:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801189:	eb 0c                	jmp    801197 <strsplit+0x31>
			*string++ = 0;
  80118b:	8b 45 08             	mov    0x8(%ebp),%eax
  80118e:	8d 50 01             	lea    0x1(%eax),%edx
  801191:	89 55 08             	mov    %edx,0x8(%ebp)
  801194:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801197:	8b 45 08             	mov    0x8(%ebp),%eax
  80119a:	8a 00                	mov    (%eax),%al
  80119c:	84 c0                	test   %al,%al
  80119e:	74 18                	je     8011b8 <strsplit+0x52>
  8011a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8011a3:	8a 00                	mov    (%eax),%al
  8011a5:	0f be c0             	movsbl %al,%eax
  8011a8:	50                   	push   %eax
  8011a9:	ff 75 0c             	pushl  0xc(%ebp)
  8011ac:	e8 83 fa ff ff       	call   800c34 <strchr>
  8011b1:	83 c4 08             	add    $0x8,%esp
  8011b4:	85 c0                	test   %eax,%eax
  8011b6:	75 d3                	jne    80118b <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  8011b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8011bb:	8a 00                	mov    (%eax),%al
  8011bd:	84 c0                	test   %al,%al
  8011bf:	74 5a                	je     80121b <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  8011c1:	8b 45 14             	mov    0x14(%ebp),%eax
  8011c4:	8b 00                	mov    (%eax),%eax
  8011c6:	83 f8 0f             	cmp    $0xf,%eax
  8011c9:	75 07                	jne    8011d2 <strsplit+0x6c>
		{
			return 0;
  8011cb:	b8 00 00 00 00       	mov    $0x0,%eax
  8011d0:	eb 66                	jmp    801238 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  8011d2:	8b 45 14             	mov    0x14(%ebp),%eax
  8011d5:	8b 00                	mov    (%eax),%eax
  8011d7:	8d 48 01             	lea    0x1(%eax),%ecx
  8011da:	8b 55 14             	mov    0x14(%ebp),%edx
  8011dd:	89 0a                	mov    %ecx,(%edx)
  8011df:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8011e6:	8b 45 10             	mov    0x10(%ebp),%eax
  8011e9:	01 c2                	add    %eax,%edx
  8011eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ee:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  8011f0:	eb 03                	jmp    8011f5 <strsplit+0x8f>
			string++;
  8011f2:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  8011f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8011f8:	8a 00                	mov    (%eax),%al
  8011fa:	84 c0                	test   %al,%al
  8011fc:	74 8b                	je     801189 <strsplit+0x23>
  8011fe:	8b 45 08             	mov    0x8(%ebp),%eax
  801201:	8a 00                	mov    (%eax),%al
  801203:	0f be c0             	movsbl %al,%eax
  801206:	50                   	push   %eax
  801207:	ff 75 0c             	pushl  0xc(%ebp)
  80120a:	e8 25 fa ff ff       	call   800c34 <strchr>
  80120f:	83 c4 08             	add    $0x8,%esp
  801212:	85 c0                	test   %eax,%eax
  801214:	74 dc                	je     8011f2 <strsplit+0x8c>
			string++;
	}
  801216:	e9 6e ff ff ff       	jmp    801189 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  80121b:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  80121c:	8b 45 14             	mov    0x14(%ebp),%eax
  80121f:	8b 00                	mov    (%eax),%eax
  801221:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801228:	8b 45 10             	mov    0x10(%ebp),%eax
  80122b:	01 d0                	add    %edx,%eax
  80122d:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801233:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801238:	c9                   	leave  
  801239:	c3                   	ret    

0080123a <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  80123a:	55                   	push   %ebp
  80123b:	89 e5                	mov    %esp,%ebp
  80123d:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801240:	8b 45 08             	mov    0x8(%ebp),%eax
  801243:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801246:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80124d:	eb 4a                	jmp    801299 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  80124f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801252:	8b 45 08             	mov    0x8(%ebp),%eax
  801255:	01 c2                	add    %eax,%edx
  801257:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80125a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80125d:	01 c8                	add    %ecx,%eax
  80125f:	8a 00                	mov    (%eax),%al
  801261:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801263:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801266:	8b 45 0c             	mov    0xc(%ebp),%eax
  801269:	01 d0                	add    %edx,%eax
  80126b:	8a 00                	mov    (%eax),%al
  80126d:	3c 40                	cmp    $0x40,%al
  80126f:	7e 25                	jle    801296 <str2lower+0x5c>
  801271:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801274:	8b 45 0c             	mov    0xc(%ebp),%eax
  801277:	01 d0                	add    %edx,%eax
  801279:	8a 00                	mov    (%eax),%al
  80127b:	3c 5a                	cmp    $0x5a,%al
  80127d:	7f 17                	jg     801296 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  80127f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801282:	8b 45 08             	mov    0x8(%ebp),%eax
  801285:	01 d0                	add    %edx,%eax
  801287:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80128a:	8b 55 08             	mov    0x8(%ebp),%edx
  80128d:	01 ca                	add    %ecx,%edx
  80128f:	8a 12                	mov    (%edx),%dl
  801291:	83 c2 20             	add    $0x20,%edx
  801294:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801296:	ff 45 fc             	incl   -0x4(%ebp)
  801299:	ff 75 0c             	pushl  0xc(%ebp)
  80129c:	e8 01 f8 ff ff       	call   800aa2 <strlen>
  8012a1:	83 c4 04             	add    $0x4,%esp
  8012a4:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8012a7:	7f a6                	jg     80124f <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  8012a9:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8012ac:	c9                   	leave  
  8012ad:	c3                   	ret    

008012ae <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8012ae:	55                   	push   %ebp
  8012af:	89 e5                	mov    %esp,%ebp
  8012b1:	57                   	push   %edi
  8012b2:	56                   	push   %esi
  8012b3:	53                   	push   %ebx
  8012b4:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8012b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8012ba:	8b 55 0c             	mov    0xc(%ebp),%edx
  8012bd:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8012c0:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8012c3:	8b 7d 18             	mov    0x18(%ebp),%edi
  8012c6:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8012c9:	cd 30                	int    $0x30
  8012cb:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8012ce:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8012d1:	83 c4 10             	add    $0x10,%esp
  8012d4:	5b                   	pop    %ebx
  8012d5:	5e                   	pop    %esi
  8012d6:	5f                   	pop    %edi
  8012d7:	5d                   	pop    %ebp
  8012d8:	c3                   	ret    

008012d9 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  8012d9:	55                   	push   %ebp
  8012da:	89 e5                	mov    %esp,%ebp
  8012dc:	83 ec 04             	sub    $0x4,%esp
  8012df:	8b 45 10             	mov    0x10(%ebp),%eax
  8012e2:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  8012e5:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8012e8:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8012ec:	8b 45 08             	mov    0x8(%ebp),%eax
  8012ef:	6a 00                	push   $0x0
  8012f1:	51                   	push   %ecx
  8012f2:	52                   	push   %edx
  8012f3:	ff 75 0c             	pushl  0xc(%ebp)
  8012f6:	50                   	push   %eax
  8012f7:	6a 00                	push   $0x0
  8012f9:	e8 b0 ff ff ff       	call   8012ae <syscall>
  8012fe:	83 c4 18             	add    $0x18,%esp
}
  801301:	90                   	nop
  801302:	c9                   	leave  
  801303:	c3                   	ret    

00801304 <sys_cgetc>:

int
sys_cgetc(void)
{
  801304:	55                   	push   %ebp
  801305:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801307:	6a 00                	push   $0x0
  801309:	6a 00                	push   $0x0
  80130b:	6a 00                	push   $0x0
  80130d:	6a 00                	push   $0x0
  80130f:	6a 00                	push   $0x0
  801311:	6a 02                	push   $0x2
  801313:	e8 96 ff ff ff       	call   8012ae <syscall>
  801318:	83 c4 18             	add    $0x18,%esp
}
  80131b:	c9                   	leave  
  80131c:	c3                   	ret    

0080131d <sys_lock_cons>:

void sys_lock_cons(void)
{
  80131d:	55                   	push   %ebp
  80131e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801320:	6a 00                	push   $0x0
  801322:	6a 00                	push   $0x0
  801324:	6a 00                	push   $0x0
  801326:	6a 00                	push   $0x0
  801328:	6a 00                	push   $0x0
  80132a:	6a 03                	push   $0x3
  80132c:	e8 7d ff ff ff       	call   8012ae <syscall>
  801331:	83 c4 18             	add    $0x18,%esp
}
  801334:	90                   	nop
  801335:	c9                   	leave  
  801336:	c3                   	ret    

00801337 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801337:	55                   	push   %ebp
  801338:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  80133a:	6a 00                	push   $0x0
  80133c:	6a 00                	push   $0x0
  80133e:	6a 00                	push   $0x0
  801340:	6a 00                	push   $0x0
  801342:	6a 00                	push   $0x0
  801344:	6a 04                	push   $0x4
  801346:	e8 63 ff ff ff       	call   8012ae <syscall>
  80134b:	83 c4 18             	add    $0x18,%esp
}
  80134e:	90                   	nop
  80134f:	c9                   	leave  
  801350:	c3                   	ret    

00801351 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801351:	55                   	push   %ebp
  801352:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801354:	8b 55 0c             	mov    0xc(%ebp),%edx
  801357:	8b 45 08             	mov    0x8(%ebp),%eax
  80135a:	6a 00                	push   $0x0
  80135c:	6a 00                	push   $0x0
  80135e:	6a 00                	push   $0x0
  801360:	52                   	push   %edx
  801361:	50                   	push   %eax
  801362:	6a 08                	push   $0x8
  801364:	e8 45 ff ff ff       	call   8012ae <syscall>
  801369:	83 c4 18             	add    $0x18,%esp
}
  80136c:	c9                   	leave  
  80136d:	c3                   	ret    

0080136e <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  80136e:	55                   	push   %ebp
  80136f:	89 e5                	mov    %esp,%ebp
  801371:	56                   	push   %esi
  801372:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801373:	8b 75 18             	mov    0x18(%ebp),%esi
  801376:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801379:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80137c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80137f:	8b 45 08             	mov    0x8(%ebp),%eax
  801382:	56                   	push   %esi
  801383:	53                   	push   %ebx
  801384:	51                   	push   %ecx
  801385:	52                   	push   %edx
  801386:	50                   	push   %eax
  801387:	6a 09                	push   $0x9
  801389:	e8 20 ff ff ff       	call   8012ae <syscall>
  80138e:	83 c4 18             	add    $0x18,%esp
}
  801391:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801394:	5b                   	pop    %ebx
  801395:	5e                   	pop    %esi
  801396:	5d                   	pop    %ebp
  801397:	c3                   	ret    

00801398 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801398:	55                   	push   %ebp
  801399:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  80139b:	6a 00                	push   $0x0
  80139d:	6a 00                	push   $0x0
  80139f:	6a 00                	push   $0x0
  8013a1:	6a 00                	push   $0x0
  8013a3:	ff 75 08             	pushl  0x8(%ebp)
  8013a6:	6a 0a                	push   $0xa
  8013a8:	e8 01 ff ff ff       	call   8012ae <syscall>
  8013ad:	83 c4 18             	add    $0x18,%esp
}
  8013b0:	c9                   	leave  
  8013b1:	c3                   	ret    

008013b2 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8013b2:	55                   	push   %ebp
  8013b3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8013b5:	6a 00                	push   $0x0
  8013b7:	6a 00                	push   $0x0
  8013b9:	6a 00                	push   $0x0
  8013bb:	ff 75 0c             	pushl  0xc(%ebp)
  8013be:	ff 75 08             	pushl  0x8(%ebp)
  8013c1:	6a 0b                	push   $0xb
  8013c3:	e8 e6 fe ff ff       	call   8012ae <syscall>
  8013c8:	83 c4 18             	add    $0x18,%esp
}
  8013cb:	c9                   	leave  
  8013cc:	c3                   	ret    

008013cd <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8013cd:	55                   	push   %ebp
  8013ce:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8013d0:	6a 00                	push   $0x0
  8013d2:	6a 00                	push   $0x0
  8013d4:	6a 00                	push   $0x0
  8013d6:	6a 00                	push   $0x0
  8013d8:	6a 00                	push   $0x0
  8013da:	6a 0c                	push   $0xc
  8013dc:	e8 cd fe ff ff       	call   8012ae <syscall>
  8013e1:	83 c4 18             	add    $0x18,%esp
}
  8013e4:	c9                   	leave  
  8013e5:	c3                   	ret    

008013e6 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8013e6:	55                   	push   %ebp
  8013e7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8013e9:	6a 00                	push   $0x0
  8013eb:	6a 00                	push   $0x0
  8013ed:	6a 00                	push   $0x0
  8013ef:	6a 00                	push   $0x0
  8013f1:	6a 00                	push   $0x0
  8013f3:	6a 0d                	push   $0xd
  8013f5:	e8 b4 fe ff ff       	call   8012ae <syscall>
  8013fa:	83 c4 18             	add    $0x18,%esp
}
  8013fd:	c9                   	leave  
  8013fe:	c3                   	ret    

008013ff <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  8013ff:	55                   	push   %ebp
  801400:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801402:	6a 00                	push   $0x0
  801404:	6a 00                	push   $0x0
  801406:	6a 00                	push   $0x0
  801408:	6a 00                	push   $0x0
  80140a:	6a 00                	push   $0x0
  80140c:	6a 0e                	push   $0xe
  80140e:	e8 9b fe ff ff       	call   8012ae <syscall>
  801413:	83 c4 18             	add    $0x18,%esp
}
  801416:	c9                   	leave  
  801417:	c3                   	ret    

00801418 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801418:	55                   	push   %ebp
  801419:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  80141b:	6a 00                	push   $0x0
  80141d:	6a 00                	push   $0x0
  80141f:	6a 00                	push   $0x0
  801421:	6a 00                	push   $0x0
  801423:	6a 00                	push   $0x0
  801425:	6a 0f                	push   $0xf
  801427:	e8 82 fe ff ff       	call   8012ae <syscall>
  80142c:	83 c4 18             	add    $0x18,%esp
}
  80142f:	c9                   	leave  
  801430:	c3                   	ret    

00801431 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801431:	55                   	push   %ebp
  801432:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801434:	6a 00                	push   $0x0
  801436:	6a 00                	push   $0x0
  801438:	6a 00                	push   $0x0
  80143a:	6a 00                	push   $0x0
  80143c:	ff 75 08             	pushl  0x8(%ebp)
  80143f:	6a 10                	push   $0x10
  801441:	e8 68 fe ff ff       	call   8012ae <syscall>
  801446:	83 c4 18             	add    $0x18,%esp
}
  801449:	c9                   	leave  
  80144a:	c3                   	ret    

0080144b <sys_scarce_memory>:

void sys_scarce_memory()
{
  80144b:	55                   	push   %ebp
  80144c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  80144e:	6a 00                	push   $0x0
  801450:	6a 00                	push   $0x0
  801452:	6a 00                	push   $0x0
  801454:	6a 00                	push   $0x0
  801456:	6a 00                	push   $0x0
  801458:	6a 11                	push   $0x11
  80145a:	e8 4f fe ff ff       	call   8012ae <syscall>
  80145f:	83 c4 18             	add    $0x18,%esp
}
  801462:	90                   	nop
  801463:	c9                   	leave  
  801464:	c3                   	ret    

00801465 <sys_cputc>:

void
sys_cputc(const char c)
{
  801465:	55                   	push   %ebp
  801466:	89 e5                	mov    %esp,%ebp
  801468:	83 ec 04             	sub    $0x4,%esp
  80146b:	8b 45 08             	mov    0x8(%ebp),%eax
  80146e:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801471:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801475:	6a 00                	push   $0x0
  801477:	6a 00                	push   $0x0
  801479:	6a 00                	push   $0x0
  80147b:	6a 00                	push   $0x0
  80147d:	50                   	push   %eax
  80147e:	6a 01                	push   $0x1
  801480:	e8 29 fe ff ff       	call   8012ae <syscall>
  801485:	83 c4 18             	add    $0x18,%esp
}
  801488:	90                   	nop
  801489:	c9                   	leave  
  80148a:	c3                   	ret    

0080148b <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  80148b:	55                   	push   %ebp
  80148c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  80148e:	6a 00                	push   $0x0
  801490:	6a 00                	push   $0x0
  801492:	6a 00                	push   $0x0
  801494:	6a 00                	push   $0x0
  801496:	6a 00                	push   $0x0
  801498:	6a 14                	push   $0x14
  80149a:	e8 0f fe ff ff       	call   8012ae <syscall>
  80149f:	83 c4 18             	add    $0x18,%esp
}
  8014a2:	90                   	nop
  8014a3:	c9                   	leave  
  8014a4:	c3                   	ret    

008014a5 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8014a5:	55                   	push   %ebp
  8014a6:	89 e5                	mov    %esp,%ebp
  8014a8:	83 ec 04             	sub    $0x4,%esp
  8014ab:	8b 45 10             	mov    0x10(%ebp),%eax
  8014ae:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8014b1:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8014b4:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8014b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8014bb:	6a 00                	push   $0x0
  8014bd:	51                   	push   %ecx
  8014be:	52                   	push   %edx
  8014bf:	ff 75 0c             	pushl  0xc(%ebp)
  8014c2:	50                   	push   %eax
  8014c3:	6a 15                	push   $0x15
  8014c5:	e8 e4 fd ff ff       	call   8012ae <syscall>
  8014ca:	83 c4 18             	add    $0x18,%esp
}
  8014cd:	c9                   	leave  
  8014ce:	c3                   	ret    

008014cf <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8014cf:	55                   	push   %ebp
  8014d0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8014d2:	8b 55 10             	mov    0x10(%ebp),%edx
  8014d5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014d8:	6a 00                	push   $0x0
  8014da:	6a 00                	push   $0x0
  8014dc:	52                   	push   %edx
  8014dd:	50                   	push   %eax
  8014de:	ff 75 08             	pushl  0x8(%ebp)
  8014e1:	6a 16                	push   $0x16
  8014e3:	e8 c6 fd ff ff       	call   8012ae <syscall>
  8014e8:	83 c4 18             	add    $0x18,%esp
}
  8014eb:	c9                   	leave  
  8014ec:	c3                   	ret    

008014ed <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8014ed:	55                   	push   %ebp
  8014ee:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8014f0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8014f3:	8b 45 08             	mov    0x8(%ebp),%eax
  8014f6:	6a 00                	push   $0x0
  8014f8:	6a 00                	push   $0x0
  8014fa:	6a 00                	push   $0x0
  8014fc:	52                   	push   %edx
  8014fd:	50                   	push   %eax
  8014fe:	6a 17                	push   $0x17
  801500:	e8 a9 fd ff ff       	call   8012ae <syscall>
  801505:	83 c4 18             	add    $0x18,%esp
}
  801508:	c9                   	leave  
  801509:	c3                   	ret    

0080150a <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  80150a:	55                   	push   %ebp
  80150b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80150d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801510:	8b 45 08             	mov    0x8(%ebp),%eax
  801513:	6a 00                	push   $0x0
  801515:	6a 00                	push   $0x0
  801517:	6a 00                	push   $0x0
  801519:	52                   	push   %edx
  80151a:	50                   	push   %eax
  80151b:	6a 18                	push   $0x18
  80151d:	e8 8c fd ff ff       	call   8012ae <syscall>
  801522:	83 c4 18             	add    $0x18,%esp
}
  801525:	c9                   	leave  
  801526:	c3                   	ret    

00801527 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801527:	55                   	push   %ebp
  801528:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  80152a:	8b 45 08             	mov    0x8(%ebp),%eax
  80152d:	6a 00                	push   $0x0
  80152f:	ff 75 14             	pushl  0x14(%ebp)
  801532:	ff 75 10             	pushl  0x10(%ebp)
  801535:	ff 75 0c             	pushl  0xc(%ebp)
  801538:	50                   	push   %eax
  801539:	6a 19                	push   $0x19
  80153b:	e8 6e fd ff ff       	call   8012ae <syscall>
  801540:	83 c4 18             	add    $0x18,%esp
}
  801543:	c9                   	leave  
  801544:	c3                   	ret    

00801545 <sys_run_env>:

void sys_run_env(int32 envId)
{
  801545:	55                   	push   %ebp
  801546:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801548:	8b 45 08             	mov    0x8(%ebp),%eax
  80154b:	6a 00                	push   $0x0
  80154d:	6a 00                	push   $0x0
  80154f:	6a 00                	push   $0x0
  801551:	6a 00                	push   $0x0
  801553:	50                   	push   %eax
  801554:	6a 1a                	push   $0x1a
  801556:	e8 53 fd ff ff       	call   8012ae <syscall>
  80155b:	83 c4 18             	add    $0x18,%esp
}
  80155e:	90                   	nop
  80155f:	c9                   	leave  
  801560:	c3                   	ret    

00801561 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801561:	55                   	push   %ebp
  801562:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801564:	8b 45 08             	mov    0x8(%ebp),%eax
  801567:	6a 00                	push   $0x0
  801569:	6a 00                	push   $0x0
  80156b:	6a 00                	push   $0x0
  80156d:	6a 00                	push   $0x0
  80156f:	50                   	push   %eax
  801570:	6a 1b                	push   $0x1b
  801572:	e8 37 fd ff ff       	call   8012ae <syscall>
  801577:	83 c4 18             	add    $0x18,%esp
}
  80157a:	c9                   	leave  
  80157b:	c3                   	ret    

0080157c <sys_getenvid>:

int32 sys_getenvid(void)
{
  80157c:	55                   	push   %ebp
  80157d:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  80157f:	6a 00                	push   $0x0
  801581:	6a 00                	push   $0x0
  801583:	6a 00                	push   $0x0
  801585:	6a 00                	push   $0x0
  801587:	6a 00                	push   $0x0
  801589:	6a 05                	push   $0x5
  80158b:	e8 1e fd ff ff       	call   8012ae <syscall>
  801590:	83 c4 18             	add    $0x18,%esp
}
  801593:	c9                   	leave  
  801594:	c3                   	ret    

00801595 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801595:	55                   	push   %ebp
  801596:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801598:	6a 00                	push   $0x0
  80159a:	6a 00                	push   $0x0
  80159c:	6a 00                	push   $0x0
  80159e:	6a 00                	push   $0x0
  8015a0:	6a 00                	push   $0x0
  8015a2:	6a 06                	push   $0x6
  8015a4:	e8 05 fd ff ff       	call   8012ae <syscall>
  8015a9:	83 c4 18             	add    $0x18,%esp
}
  8015ac:	c9                   	leave  
  8015ad:	c3                   	ret    

008015ae <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8015ae:	55                   	push   %ebp
  8015af:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8015b1:	6a 00                	push   $0x0
  8015b3:	6a 00                	push   $0x0
  8015b5:	6a 00                	push   $0x0
  8015b7:	6a 00                	push   $0x0
  8015b9:	6a 00                	push   $0x0
  8015bb:	6a 07                	push   $0x7
  8015bd:	e8 ec fc ff ff       	call   8012ae <syscall>
  8015c2:	83 c4 18             	add    $0x18,%esp
}
  8015c5:	c9                   	leave  
  8015c6:	c3                   	ret    

008015c7 <sys_exit_env>:


void sys_exit_env(void)
{
  8015c7:	55                   	push   %ebp
  8015c8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8015ca:	6a 00                	push   $0x0
  8015cc:	6a 00                	push   $0x0
  8015ce:	6a 00                	push   $0x0
  8015d0:	6a 00                	push   $0x0
  8015d2:	6a 00                	push   $0x0
  8015d4:	6a 1c                	push   $0x1c
  8015d6:	e8 d3 fc ff ff       	call   8012ae <syscall>
  8015db:	83 c4 18             	add    $0x18,%esp
}
  8015de:	90                   	nop
  8015df:	c9                   	leave  
  8015e0:	c3                   	ret    

008015e1 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8015e1:	55                   	push   %ebp
  8015e2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8015e4:	6a 00                	push   $0x0
  8015e6:	6a 00                	push   $0x0
  8015e8:	ff 75 10             	pushl  0x10(%ebp)
  8015eb:	ff 75 0c             	pushl  0xc(%ebp)
  8015ee:	ff 75 08             	pushl  0x8(%ebp)
  8015f1:	6a 13                	push   $0x13
  8015f3:	e8 b6 fc ff ff       	call   8012ae <syscall>
  8015f8:	83 c4 18             	add    $0x18,%esp
	return ;
  8015fb:	90                   	nop
}
  8015fc:	c9                   	leave  
  8015fd:	c3                   	ret    

008015fe <sys_rcr2>:
uint32 sys_rcr2()
{
  8015fe:	55                   	push   %ebp
  8015ff:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801601:	6a 00                	push   $0x0
  801603:	6a 00                	push   $0x0
  801605:	6a 00                	push   $0x0
  801607:	6a 00                	push   $0x0
  801609:	6a 00                	push   $0x0
  80160b:	6a 1e                	push   $0x1e
  80160d:	e8 9c fc ff ff       	call   8012ae <syscall>
  801612:	83 c4 18             	add    $0x18,%esp
}
  801615:	c9                   	leave  
  801616:	c3                   	ret    

00801617 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801617:	55                   	push   %ebp
  801618:	89 e5                	mov    %esp,%ebp
  80161a:	83 ec 04             	sub    $0x4,%esp
  80161d:	8b 45 08             	mov    0x8(%ebp),%eax
  801620:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801623:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801627:	6a 00                	push   $0x0
  801629:	6a 00                	push   $0x0
  80162b:	6a 00                	push   $0x0
  80162d:	6a 00                	push   $0x0
  80162f:	50                   	push   %eax
  801630:	6a 1f                	push   $0x1f
  801632:	e8 77 fc ff ff       	call   8012ae <syscall>
  801637:	83 c4 18             	add    $0x18,%esp
	return ;
  80163a:	90                   	nop
}
  80163b:	c9                   	leave  
  80163c:	c3                   	ret    

0080163d <rsttst>:
void rsttst()
{
  80163d:	55                   	push   %ebp
  80163e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801640:	6a 00                	push   $0x0
  801642:	6a 00                	push   $0x0
  801644:	6a 00                	push   $0x0
  801646:	6a 00                	push   $0x0
  801648:	6a 00                	push   $0x0
  80164a:	6a 21                	push   $0x21
  80164c:	e8 5d fc ff ff       	call   8012ae <syscall>
  801651:	83 c4 18             	add    $0x18,%esp
	return ;
  801654:	90                   	nop
}
  801655:	c9                   	leave  
  801656:	c3                   	ret    

00801657 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801657:	55                   	push   %ebp
  801658:	89 e5                	mov    %esp,%ebp
  80165a:	83 ec 04             	sub    $0x4,%esp
  80165d:	8b 45 14             	mov    0x14(%ebp),%eax
  801660:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801663:	8b 55 18             	mov    0x18(%ebp),%edx
  801666:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80166a:	52                   	push   %edx
  80166b:	50                   	push   %eax
  80166c:	ff 75 10             	pushl  0x10(%ebp)
  80166f:	ff 75 0c             	pushl  0xc(%ebp)
  801672:	ff 75 08             	pushl  0x8(%ebp)
  801675:	6a 20                	push   $0x20
  801677:	e8 32 fc ff ff       	call   8012ae <syscall>
  80167c:	83 c4 18             	add    $0x18,%esp
	return ;
  80167f:	90                   	nop
}
  801680:	c9                   	leave  
  801681:	c3                   	ret    

00801682 <chktst>:
void chktst(uint32 n)
{
  801682:	55                   	push   %ebp
  801683:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801685:	6a 00                	push   $0x0
  801687:	6a 00                	push   $0x0
  801689:	6a 00                	push   $0x0
  80168b:	6a 00                	push   $0x0
  80168d:	ff 75 08             	pushl  0x8(%ebp)
  801690:	6a 22                	push   $0x22
  801692:	e8 17 fc ff ff       	call   8012ae <syscall>
  801697:	83 c4 18             	add    $0x18,%esp
	return ;
  80169a:	90                   	nop
}
  80169b:	c9                   	leave  
  80169c:	c3                   	ret    

0080169d <inctst>:

void inctst()
{
  80169d:	55                   	push   %ebp
  80169e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  8016a0:	6a 00                	push   $0x0
  8016a2:	6a 00                	push   $0x0
  8016a4:	6a 00                	push   $0x0
  8016a6:	6a 00                	push   $0x0
  8016a8:	6a 00                	push   $0x0
  8016aa:	6a 23                	push   $0x23
  8016ac:	e8 fd fb ff ff       	call   8012ae <syscall>
  8016b1:	83 c4 18             	add    $0x18,%esp
	return ;
  8016b4:	90                   	nop
}
  8016b5:	c9                   	leave  
  8016b6:	c3                   	ret    

008016b7 <gettst>:
uint32 gettst()
{
  8016b7:	55                   	push   %ebp
  8016b8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  8016ba:	6a 00                	push   $0x0
  8016bc:	6a 00                	push   $0x0
  8016be:	6a 00                	push   $0x0
  8016c0:	6a 00                	push   $0x0
  8016c2:	6a 00                	push   $0x0
  8016c4:	6a 24                	push   $0x24
  8016c6:	e8 e3 fb ff ff       	call   8012ae <syscall>
  8016cb:	83 c4 18             	add    $0x18,%esp
}
  8016ce:	c9                   	leave  
  8016cf:	c3                   	ret    

008016d0 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  8016d0:	55                   	push   %ebp
  8016d1:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  8016d3:	6a 00                	push   $0x0
  8016d5:	6a 00                	push   $0x0
  8016d7:	6a 00                	push   $0x0
  8016d9:	6a 00                	push   $0x0
  8016db:	6a 00                	push   $0x0
  8016dd:	6a 25                	push   $0x25
  8016df:	e8 ca fb ff ff       	call   8012ae <syscall>
  8016e4:	83 c4 18             	add    $0x18,%esp
  8016e7:	a3 48 30 80 00       	mov    %eax,0x803048
	return uheapPlaceStrategy ;
  8016ec:	a1 48 30 80 00       	mov    0x803048,%eax
}
  8016f1:	c9                   	leave  
  8016f2:	c3                   	ret    

008016f3 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  8016f3:	55                   	push   %ebp
  8016f4:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8016f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8016f9:	a3 48 30 80 00       	mov    %eax,0x803048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8016fe:	6a 00                	push   $0x0
  801700:	6a 00                	push   $0x0
  801702:	6a 00                	push   $0x0
  801704:	6a 00                	push   $0x0
  801706:	ff 75 08             	pushl  0x8(%ebp)
  801709:	6a 26                	push   $0x26
  80170b:	e8 9e fb ff ff       	call   8012ae <syscall>
  801710:	83 c4 18             	add    $0x18,%esp
	return ;
  801713:	90                   	nop
}
  801714:	c9                   	leave  
  801715:	c3                   	ret    

00801716 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801716:	55                   	push   %ebp
  801717:	89 e5                	mov    %esp,%ebp
  801719:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  80171a:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80171d:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801720:	8b 55 0c             	mov    0xc(%ebp),%edx
  801723:	8b 45 08             	mov    0x8(%ebp),%eax
  801726:	6a 00                	push   $0x0
  801728:	53                   	push   %ebx
  801729:	51                   	push   %ecx
  80172a:	52                   	push   %edx
  80172b:	50                   	push   %eax
  80172c:	6a 27                	push   $0x27
  80172e:	e8 7b fb ff ff       	call   8012ae <syscall>
  801733:	83 c4 18             	add    $0x18,%esp
}
  801736:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801739:	c9                   	leave  
  80173a:	c3                   	ret    

0080173b <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  80173b:	55                   	push   %ebp
  80173c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  80173e:	8b 55 0c             	mov    0xc(%ebp),%edx
  801741:	8b 45 08             	mov    0x8(%ebp),%eax
  801744:	6a 00                	push   $0x0
  801746:	6a 00                	push   $0x0
  801748:	6a 00                	push   $0x0
  80174a:	52                   	push   %edx
  80174b:	50                   	push   %eax
  80174c:	6a 28                	push   $0x28
  80174e:	e8 5b fb ff ff       	call   8012ae <syscall>
  801753:	83 c4 18             	add    $0x18,%esp
}
  801756:	c9                   	leave  
  801757:	c3                   	ret    

00801758 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801758:	55                   	push   %ebp
  801759:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  80175b:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80175e:	8b 55 0c             	mov    0xc(%ebp),%edx
  801761:	8b 45 08             	mov    0x8(%ebp),%eax
  801764:	6a 00                	push   $0x0
  801766:	51                   	push   %ecx
  801767:	ff 75 10             	pushl  0x10(%ebp)
  80176a:	52                   	push   %edx
  80176b:	50                   	push   %eax
  80176c:	6a 29                	push   $0x29
  80176e:	e8 3b fb ff ff       	call   8012ae <syscall>
  801773:	83 c4 18             	add    $0x18,%esp
}
  801776:	c9                   	leave  
  801777:	c3                   	ret    

00801778 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801778:	55                   	push   %ebp
  801779:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  80177b:	6a 00                	push   $0x0
  80177d:	6a 00                	push   $0x0
  80177f:	ff 75 10             	pushl  0x10(%ebp)
  801782:	ff 75 0c             	pushl  0xc(%ebp)
  801785:	ff 75 08             	pushl  0x8(%ebp)
  801788:	6a 12                	push   $0x12
  80178a:	e8 1f fb ff ff       	call   8012ae <syscall>
  80178f:	83 c4 18             	add    $0x18,%esp
	return ;
  801792:	90                   	nop
}
  801793:	c9                   	leave  
  801794:	c3                   	ret    

00801795 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801795:	55                   	push   %ebp
  801796:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801798:	8b 55 0c             	mov    0xc(%ebp),%edx
  80179b:	8b 45 08             	mov    0x8(%ebp),%eax
  80179e:	6a 00                	push   $0x0
  8017a0:	6a 00                	push   $0x0
  8017a2:	6a 00                	push   $0x0
  8017a4:	52                   	push   %edx
  8017a5:	50                   	push   %eax
  8017a6:	6a 2a                	push   $0x2a
  8017a8:	e8 01 fb ff ff       	call   8012ae <syscall>
  8017ad:	83 c4 18             	add    $0x18,%esp
	return;
  8017b0:	90                   	nop
}
  8017b1:	c9                   	leave  
  8017b2:	c3                   	ret    

008017b3 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  8017b3:	55                   	push   %ebp
  8017b4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  8017b6:	6a 00                	push   $0x0
  8017b8:	6a 00                	push   $0x0
  8017ba:	6a 00                	push   $0x0
  8017bc:	6a 00                	push   $0x0
  8017be:	6a 00                	push   $0x0
  8017c0:	6a 2b                	push   $0x2b
  8017c2:	e8 e7 fa ff ff       	call   8012ae <syscall>
  8017c7:	83 c4 18             	add    $0x18,%esp
}
  8017ca:	c9                   	leave  
  8017cb:	c3                   	ret    

008017cc <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  8017cc:	55                   	push   %ebp
  8017cd:	89 e5                	mov    %esp,%ebp
  8017cf:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  8017d2:	83 ec 04             	sub    $0x4,%esp
  8017d5:	68 a8 22 80 00       	push   $0x8022a8
  8017da:	68 0a 01 00 00       	push   $0x10a
  8017df:	68 b8 22 80 00       	push   $0x8022b8
  8017e4:	e8 38 00 00 00       	call   801821 <_panic>

008017e9 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  8017e9:	55                   	push   %ebp
  8017ea:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  8017ec:	6a 00                	push   $0x0
  8017ee:	6a 00                	push   $0x0
  8017f0:	6a 00                	push   $0x0
  8017f2:	ff 75 0c             	pushl  0xc(%ebp)
  8017f5:	ff 75 08             	pushl  0x8(%ebp)
  8017f8:	6a 33                	push   $0x33
  8017fa:	e8 af fa ff ff       	call   8012ae <syscall>
  8017ff:	83 c4 18             	add    $0x18,%esp
	return;
  801802:	90                   	nop
}
  801803:	c9                   	leave  
  801804:	c3                   	ret    

00801805 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801805:	55                   	push   %ebp
  801806:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801808:	6a 00                	push   $0x0
  80180a:	6a 00                	push   $0x0
  80180c:	6a 00                	push   $0x0
  80180e:	ff 75 0c             	pushl  0xc(%ebp)
  801811:	ff 75 08             	pushl  0x8(%ebp)
  801814:	6a 34                	push   $0x34
  801816:	e8 93 fa ff ff       	call   8012ae <syscall>
  80181b:	83 c4 18             	add    $0x18,%esp
	return ;
  80181e:	90                   	nop
}
  80181f:	c9                   	leave  
  801820:	c3                   	ret    

00801821 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  801821:	55                   	push   %ebp
  801822:	89 e5                	mov    %esp,%ebp
  801824:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  801827:	8d 45 10             	lea    0x10(%ebp),%eax
  80182a:	83 c0 04             	add    $0x4,%eax
  80182d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  801830:	a1 2c 31 80 00       	mov    0x80312c,%eax
  801835:	85 c0                	test   %eax,%eax
  801837:	74 16                	je     80184f <_panic+0x2e>
		cprintf("%s: ", argv0);
  801839:	a1 2c 31 80 00       	mov    0x80312c,%eax
  80183e:	83 ec 08             	sub    $0x8,%esp
  801841:	50                   	push   %eax
  801842:	68 c8 22 80 00       	push   $0x8022c8
  801847:	e8 7d eb ff ff       	call   8003c9 <cprintf>
  80184c:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  80184f:	a1 04 30 80 00       	mov    0x803004,%eax
  801854:	83 ec 0c             	sub    $0xc,%esp
  801857:	ff 75 0c             	pushl  0xc(%ebp)
  80185a:	ff 75 08             	pushl  0x8(%ebp)
  80185d:	50                   	push   %eax
  80185e:	68 d0 22 80 00       	push   $0x8022d0
  801863:	6a 74                	push   $0x74
  801865:	e8 8c eb ff ff       	call   8003f6 <cprintf_colored>
  80186a:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  80186d:	8b 45 10             	mov    0x10(%ebp),%eax
  801870:	83 ec 08             	sub    $0x8,%esp
  801873:	ff 75 f4             	pushl  -0xc(%ebp)
  801876:	50                   	push   %eax
  801877:	e8 de ea ff ff       	call   80035a <vcprintf>
  80187c:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  80187f:	83 ec 08             	sub    $0x8,%esp
  801882:	6a 00                	push   $0x0
  801884:	68 f8 22 80 00       	push   $0x8022f8
  801889:	e8 cc ea ff ff       	call   80035a <vcprintf>
  80188e:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  801891:	e8 45 ea ff ff       	call   8002db <exit>

	// should not return here
	while (1) ;
  801896:	eb fe                	jmp    801896 <_panic+0x75>

00801898 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  801898:	55                   	push   %ebp
  801899:	89 e5                	mov    %esp,%ebp
  80189b:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  80189e:	a1 20 30 80 00       	mov    0x803020,%eax
  8018a3:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8018a9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018ac:	39 c2                	cmp    %eax,%edx
  8018ae:	74 14                	je     8018c4 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  8018b0:	83 ec 04             	sub    $0x4,%esp
  8018b3:	68 fc 22 80 00       	push   $0x8022fc
  8018b8:	6a 26                	push   $0x26
  8018ba:	68 48 23 80 00       	push   $0x802348
  8018bf:	e8 5d ff ff ff       	call   801821 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  8018c4:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  8018cb:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8018d2:	e9 c5 00 00 00       	jmp    80199c <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  8018d7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018da:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8018e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8018e4:	01 d0                	add    %edx,%eax
  8018e6:	8b 00                	mov    (%eax),%eax
  8018e8:	85 c0                	test   %eax,%eax
  8018ea:	75 08                	jne    8018f4 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  8018ec:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  8018ef:	e9 a5 00 00 00       	jmp    801999 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  8018f4:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8018fb:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  801902:	eb 69                	jmp    80196d <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  801904:	a1 20 30 80 00       	mov    0x803020,%eax
  801909:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  80190f:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801912:	89 d0                	mov    %edx,%eax
  801914:	01 c0                	add    %eax,%eax
  801916:	01 d0                	add    %edx,%eax
  801918:	c1 e0 03             	shl    $0x3,%eax
  80191b:	01 c8                	add    %ecx,%eax
  80191d:	8a 40 04             	mov    0x4(%eax),%al
  801920:	84 c0                	test   %al,%al
  801922:	75 46                	jne    80196a <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801924:	a1 20 30 80 00       	mov    0x803020,%eax
  801929:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  80192f:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801932:	89 d0                	mov    %edx,%eax
  801934:	01 c0                	add    %eax,%eax
  801936:	01 d0                	add    %edx,%eax
  801938:	c1 e0 03             	shl    $0x3,%eax
  80193b:	01 c8                	add    %ecx,%eax
  80193d:	8b 00                	mov    (%eax),%eax
  80193f:	89 45 dc             	mov    %eax,-0x24(%ebp)
  801942:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801945:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  80194a:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  80194c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80194f:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  801956:	8b 45 08             	mov    0x8(%ebp),%eax
  801959:	01 c8                	add    %ecx,%eax
  80195b:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80195d:	39 c2                	cmp    %eax,%edx
  80195f:	75 09                	jne    80196a <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  801961:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  801968:	eb 15                	jmp    80197f <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80196a:	ff 45 e8             	incl   -0x18(%ebp)
  80196d:	a1 20 30 80 00       	mov    0x803020,%eax
  801972:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801978:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80197b:	39 c2                	cmp    %eax,%edx
  80197d:	77 85                	ja     801904 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  80197f:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801983:	75 14                	jne    801999 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  801985:	83 ec 04             	sub    $0x4,%esp
  801988:	68 54 23 80 00       	push   $0x802354
  80198d:	6a 3a                	push   $0x3a
  80198f:	68 48 23 80 00       	push   $0x802348
  801994:	e8 88 fe ff ff       	call   801821 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  801999:	ff 45 f0             	incl   -0x10(%ebp)
  80199c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80199f:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8019a2:	0f 8c 2f ff ff ff    	jl     8018d7 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  8019a8:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8019af:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8019b6:	eb 26                	jmp    8019de <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8019b8:	a1 20 30 80 00       	mov    0x803020,%eax
  8019bd:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8019c3:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8019c6:	89 d0                	mov    %edx,%eax
  8019c8:	01 c0                	add    %eax,%eax
  8019ca:	01 d0                	add    %edx,%eax
  8019cc:	c1 e0 03             	shl    $0x3,%eax
  8019cf:	01 c8                	add    %ecx,%eax
  8019d1:	8a 40 04             	mov    0x4(%eax),%al
  8019d4:	3c 01                	cmp    $0x1,%al
  8019d6:	75 03                	jne    8019db <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  8019d8:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8019db:	ff 45 e0             	incl   -0x20(%ebp)
  8019de:	a1 20 30 80 00       	mov    0x803020,%eax
  8019e3:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8019e9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8019ec:	39 c2                	cmp    %eax,%edx
  8019ee:	77 c8                	ja     8019b8 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  8019f0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8019f3:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8019f6:	74 14                	je     801a0c <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  8019f8:	83 ec 04             	sub    $0x4,%esp
  8019fb:	68 a8 23 80 00       	push   $0x8023a8
  801a00:	6a 44                	push   $0x44
  801a02:	68 48 23 80 00       	push   $0x802348
  801a07:	e8 15 fe ff ff       	call   801821 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  801a0c:	90                   	nop
  801a0d:	c9                   	leave  
  801a0e:	c3                   	ret    
  801a0f:	90                   	nop

00801a10 <__udivdi3>:
  801a10:	55                   	push   %ebp
  801a11:	57                   	push   %edi
  801a12:	56                   	push   %esi
  801a13:	53                   	push   %ebx
  801a14:	83 ec 1c             	sub    $0x1c,%esp
  801a17:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801a1b:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801a1f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801a23:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801a27:	89 ca                	mov    %ecx,%edx
  801a29:	89 f8                	mov    %edi,%eax
  801a2b:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801a2f:	85 f6                	test   %esi,%esi
  801a31:	75 2d                	jne    801a60 <__udivdi3+0x50>
  801a33:	39 cf                	cmp    %ecx,%edi
  801a35:	77 65                	ja     801a9c <__udivdi3+0x8c>
  801a37:	89 fd                	mov    %edi,%ebp
  801a39:	85 ff                	test   %edi,%edi
  801a3b:	75 0b                	jne    801a48 <__udivdi3+0x38>
  801a3d:	b8 01 00 00 00       	mov    $0x1,%eax
  801a42:	31 d2                	xor    %edx,%edx
  801a44:	f7 f7                	div    %edi
  801a46:	89 c5                	mov    %eax,%ebp
  801a48:	31 d2                	xor    %edx,%edx
  801a4a:	89 c8                	mov    %ecx,%eax
  801a4c:	f7 f5                	div    %ebp
  801a4e:	89 c1                	mov    %eax,%ecx
  801a50:	89 d8                	mov    %ebx,%eax
  801a52:	f7 f5                	div    %ebp
  801a54:	89 cf                	mov    %ecx,%edi
  801a56:	89 fa                	mov    %edi,%edx
  801a58:	83 c4 1c             	add    $0x1c,%esp
  801a5b:	5b                   	pop    %ebx
  801a5c:	5e                   	pop    %esi
  801a5d:	5f                   	pop    %edi
  801a5e:	5d                   	pop    %ebp
  801a5f:	c3                   	ret    
  801a60:	39 ce                	cmp    %ecx,%esi
  801a62:	77 28                	ja     801a8c <__udivdi3+0x7c>
  801a64:	0f bd fe             	bsr    %esi,%edi
  801a67:	83 f7 1f             	xor    $0x1f,%edi
  801a6a:	75 40                	jne    801aac <__udivdi3+0x9c>
  801a6c:	39 ce                	cmp    %ecx,%esi
  801a6e:	72 0a                	jb     801a7a <__udivdi3+0x6a>
  801a70:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801a74:	0f 87 9e 00 00 00    	ja     801b18 <__udivdi3+0x108>
  801a7a:	b8 01 00 00 00       	mov    $0x1,%eax
  801a7f:	89 fa                	mov    %edi,%edx
  801a81:	83 c4 1c             	add    $0x1c,%esp
  801a84:	5b                   	pop    %ebx
  801a85:	5e                   	pop    %esi
  801a86:	5f                   	pop    %edi
  801a87:	5d                   	pop    %ebp
  801a88:	c3                   	ret    
  801a89:	8d 76 00             	lea    0x0(%esi),%esi
  801a8c:	31 ff                	xor    %edi,%edi
  801a8e:	31 c0                	xor    %eax,%eax
  801a90:	89 fa                	mov    %edi,%edx
  801a92:	83 c4 1c             	add    $0x1c,%esp
  801a95:	5b                   	pop    %ebx
  801a96:	5e                   	pop    %esi
  801a97:	5f                   	pop    %edi
  801a98:	5d                   	pop    %ebp
  801a99:	c3                   	ret    
  801a9a:	66 90                	xchg   %ax,%ax
  801a9c:	89 d8                	mov    %ebx,%eax
  801a9e:	f7 f7                	div    %edi
  801aa0:	31 ff                	xor    %edi,%edi
  801aa2:	89 fa                	mov    %edi,%edx
  801aa4:	83 c4 1c             	add    $0x1c,%esp
  801aa7:	5b                   	pop    %ebx
  801aa8:	5e                   	pop    %esi
  801aa9:	5f                   	pop    %edi
  801aaa:	5d                   	pop    %ebp
  801aab:	c3                   	ret    
  801aac:	bd 20 00 00 00       	mov    $0x20,%ebp
  801ab1:	89 eb                	mov    %ebp,%ebx
  801ab3:	29 fb                	sub    %edi,%ebx
  801ab5:	89 f9                	mov    %edi,%ecx
  801ab7:	d3 e6                	shl    %cl,%esi
  801ab9:	89 c5                	mov    %eax,%ebp
  801abb:	88 d9                	mov    %bl,%cl
  801abd:	d3 ed                	shr    %cl,%ebp
  801abf:	89 e9                	mov    %ebp,%ecx
  801ac1:	09 f1                	or     %esi,%ecx
  801ac3:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801ac7:	89 f9                	mov    %edi,%ecx
  801ac9:	d3 e0                	shl    %cl,%eax
  801acb:	89 c5                	mov    %eax,%ebp
  801acd:	89 d6                	mov    %edx,%esi
  801acf:	88 d9                	mov    %bl,%cl
  801ad1:	d3 ee                	shr    %cl,%esi
  801ad3:	89 f9                	mov    %edi,%ecx
  801ad5:	d3 e2                	shl    %cl,%edx
  801ad7:	8b 44 24 08          	mov    0x8(%esp),%eax
  801adb:	88 d9                	mov    %bl,%cl
  801add:	d3 e8                	shr    %cl,%eax
  801adf:	09 c2                	or     %eax,%edx
  801ae1:	89 d0                	mov    %edx,%eax
  801ae3:	89 f2                	mov    %esi,%edx
  801ae5:	f7 74 24 0c          	divl   0xc(%esp)
  801ae9:	89 d6                	mov    %edx,%esi
  801aeb:	89 c3                	mov    %eax,%ebx
  801aed:	f7 e5                	mul    %ebp
  801aef:	39 d6                	cmp    %edx,%esi
  801af1:	72 19                	jb     801b0c <__udivdi3+0xfc>
  801af3:	74 0b                	je     801b00 <__udivdi3+0xf0>
  801af5:	89 d8                	mov    %ebx,%eax
  801af7:	31 ff                	xor    %edi,%edi
  801af9:	e9 58 ff ff ff       	jmp    801a56 <__udivdi3+0x46>
  801afe:	66 90                	xchg   %ax,%ax
  801b00:	8b 54 24 08          	mov    0x8(%esp),%edx
  801b04:	89 f9                	mov    %edi,%ecx
  801b06:	d3 e2                	shl    %cl,%edx
  801b08:	39 c2                	cmp    %eax,%edx
  801b0a:	73 e9                	jae    801af5 <__udivdi3+0xe5>
  801b0c:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801b0f:	31 ff                	xor    %edi,%edi
  801b11:	e9 40 ff ff ff       	jmp    801a56 <__udivdi3+0x46>
  801b16:	66 90                	xchg   %ax,%ax
  801b18:	31 c0                	xor    %eax,%eax
  801b1a:	e9 37 ff ff ff       	jmp    801a56 <__udivdi3+0x46>
  801b1f:	90                   	nop

00801b20 <__umoddi3>:
  801b20:	55                   	push   %ebp
  801b21:	57                   	push   %edi
  801b22:	56                   	push   %esi
  801b23:	53                   	push   %ebx
  801b24:	83 ec 1c             	sub    $0x1c,%esp
  801b27:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801b2b:	8b 74 24 34          	mov    0x34(%esp),%esi
  801b2f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801b33:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801b37:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801b3b:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801b3f:	89 f3                	mov    %esi,%ebx
  801b41:	89 fa                	mov    %edi,%edx
  801b43:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801b47:	89 34 24             	mov    %esi,(%esp)
  801b4a:	85 c0                	test   %eax,%eax
  801b4c:	75 1a                	jne    801b68 <__umoddi3+0x48>
  801b4e:	39 f7                	cmp    %esi,%edi
  801b50:	0f 86 a2 00 00 00    	jbe    801bf8 <__umoddi3+0xd8>
  801b56:	89 c8                	mov    %ecx,%eax
  801b58:	89 f2                	mov    %esi,%edx
  801b5a:	f7 f7                	div    %edi
  801b5c:	89 d0                	mov    %edx,%eax
  801b5e:	31 d2                	xor    %edx,%edx
  801b60:	83 c4 1c             	add    $0x1c,%esp
  801b63:	5b                   	pop    %ebx
  801b64:	5e                   	pop    %esi
  801b65:	5f                   	pop    %edi
  801b66:	5d                   	pop    %ebp
  801b67:	c3                   	ret    
  801b68:	39 f0                	cmp    %esi,%eax
  801b6a:	0f 87 ac 00 00 00    	ja     801c1c <__umoddi3+0xfc>
  801b70:	0f bd e8             	bsr    %eax,%ebp
  801b73:	83 f5 1f             	xor    $0x1f,%ebp
  801b76:	0f 84 ac 00 00 00    	je     801c28 <__umoddi3+0x108>
  801b7c:	bf 20 00 00 00       	mov    $0x20,%edi
  801b81:	29 ef                	sub    %ebp,%edi
  801b83:	89 fe                	mov    %edi,%esi
  801b85:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801b89:	89 e9                	mov    %ebp,%ecx
  801b8b:	d3 e0                	shl    %cl,%eax
  801b8d:	89 d7                	mov    %edx,%edi
  801b8f:	89 f1                	mov    %esi,%ecx
  801b91:	d3 ef                	shr    %cl,%edi
  801b93:	09 c7                	or     %eax,%edi
  801b95:	89 e9                	mov    %ebp,%ecx
  801b97:	d3 e2                	shl    %cl,%edx
  801b99:	89 14 24             	mov    %edx,(%esp)
  801b9c:	89 d8                	mov    %ebx,%eax
  801b9e:	d3 e0                	shl    %cl,%eax
  801ba0:	89 c2                	mov    %eax,%edx
  801ba2:	8b 44 24 08          	mov    0x8(%esp),%eax
  801ba6:	d3 e0                	shl    %cl,%eax
  801ba8:	89 44 24 04          	mov    %eax,0x4(%esp)
  801bac:	8b 44 24 08          	mov    0x8(%esp),%eax
  801bb0:	89 f1                	mov    %esi,%ecx
  801bb2:	d3 e8                	shr    %cl,%eax
  801bb4:	09 d0                	or     %edx,%eax
  801bb6:	d3 eb                	shr    %cl,%ebx
  801bb8:	89 da                	mov    %ebx,%edx
  801bba:	f7 f7                	div    %edi
  801bbc:	89 d3                	mov    %edx,%ebx
  801bbe:	f7 24 24             	mull   (%esp)
  801bc1:	89 c6                	mov    %eax,%esi
  801bc3:	89 d1                	mov    %edx,%ecx
  801bc5:	39 d3                	cmp    %edx,%ebx
  801bc7:	0f 82 87 00 00 00    	jb     801c54 <__umoddi3+0x134>
  801bcd:	0f 84 91 00 00 00    	je     801c64 <__umoddi3+0x144>
  801bd3:	8b 54 24 04          	mov    0x4(%esp),%edx
  801bd7:	29 f2                	sub    %esi,%edx
  801bd9:	19 cb                	sbb    %ecx,%ebx
  801bdb:	89 d8                	mov    %ebx,%eax
  801bdd:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801be1:	d3 e0                	shl    %cl,%eax
  801be3:	89 e9                	mov    %ebp,%ecx
  801be5:	d3 ea                	shr    %cl,%edx
  801be7:	09 d0                	or     %edx,%eax
  801be9:	89 e9                	mov    %ebp,%ecx
  801beb:	d3 eb                	shr    %cl,%ebx
  801bed:	89 da                	mov    %ebx,%edx
  801bef:	83 c4 1c             	add    $0x1c,%esp
  801bf2:	5b                   	pop    %ebx
  801bf3:	5e                   	pop    %esi
  801bf4:	5f                   	pop    %edi
  801bf5:	5d                   	pop    %ebp
  801bf6:	c3                   	ret    
  801bf7:	90                   	nop
  801bf8:	89 fd                	mov    %edi,%ebp
  801bfa:	85 ff                	test   %edi,%edi
  801bfc:	75 0b                	jne    801c09 <__umoddi3+0xe9>
  801bfe:	b8 01 00 00 00       	mov    $0x1,%eax
  801c03:	31 d2                	xor    %edx,%edx
  801c05:	f7 f7                	div    %edi
  801c07:	89 c5                	mov    %eax,%ebp
  801c09:	89 f0                	mov    %esi,%eax
  801c0b:	31 d2                	xor    %edx,%edx
  801c0d:	f7 f5                	div    %ebp
  801c0f:	89 c8                	mov    %ecx,%eax
  801c11:	f7 f5                	div    %ebp
  801c13:	89 d0                	mov    %edx,%eax
  801c15:	e9 44 ff ff ff       	jmp    801b5e <__umoddi3+0x3e>
  801c1a:	66 90                	xchg   %ax,%ax
  801c1c:	89 c8                	mov    %ecx,%eax
  801c1e:	89 f2                	mov    %esi,%edx
  801c20:	83 c4 1c             	add    $0x1c,%esp
  801c23:	5b                   	pop    %ebx
  801c24:	5e                   	pop    %esi
  801c25:	5f                   	pop    %edi
  801c26:	5d                   	pop    %ebp
  801c27:	c3                   	ret    
  801c28:	3b 04 24             	cmp    (%esp),%eax
  801c2b:	72 06                	jb     801c33 <__umoddi3+0x113>
  801c2d:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801c31:	77 0f                	ja     801c42 <__umoddi3+0x122>
  801c33:	89 f2                	mov    %esi,%edx
  801c35:	29 f9                	sub    %edi,%ecx
  801c37:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801c3b:	89 14 24             	mov    %edx,(%esp)
  801c3e:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801c42:	8b 44 24 04          	mov    0x4(%esp),%eax
  801c46:	8b 14 24             	mov    (%esp),%edx
  801c49:	83 c4 1c             	add    $0x1c,%esp
  801c4c:	5b                   	pop    %ebx
  801c4d:	5e                   	pop    %esi
  801c4e:	5f                   	pop    %edi
  801c4f:	5d                   	pop    %ebp
  801c50:	c3                   	ret    
  801c51:	8d 76 00             	lea    0x0(%esi),%esi
  801c54:	2b 04 24             	sub    (%esp),%eax
  801c57:	19 fa                	sbb    %edi,%edx
  801c59:	89 d1                	mov    %edx,%ecx
  801c5b:	89 c6                	mov    %eax,%esi
  801c5d:	e9 71 ff ff ff       	jmp    801bd3 <__umoddi3+0xb3>
  801c62:	66 90                	xchg   %ax,%ax
  801c64:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801c68:	72 ea                	jb     801c54 <__umoddi3+0x134>
  801c6a:	89 d9                	mov    %ebx,%ecx
  801c6c:	e9 62 ff ff ff       	jmp    801bd3 <__umoddi3+0xb3>
