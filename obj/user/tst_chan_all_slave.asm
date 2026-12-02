
obj/user/tst_chan_all_slave:     file format elf32-i386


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
  800031:	e8 74 00 00 00       	call   8000aa <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:
#include <inc/lib.h>
extern volatile bool printStats ;

void
_main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	57                   	push   %edi
  80003c:	56                   	push   %esi
  80003d:	53                   	push   %ebx
  80003e:	83 ec 5c             	sub    $0x5c,%esp
	int envID = sys_getenvid();
  800041:	e8 58 15 00 00       	call   80159e <sys_getenvid>
  800046:	89 45 e4             	mov    %eax,-0x1c(%ebp)

	//Sleep on the channel
	char cmd[64] = "__Sleep__";
  800049:	8d 45 a4             	lea    -0x5c(%ebp),%eax
  80004c:	bb ba 1c 80 00       	mov    $0x801cba,%ebx
  800051:	ba 0a 00 00 00       	mov    $0xa,%edx
  800056:	89 c7                	mov    %eax,%edi
  800058:	89 de                	mov    %ebx,%esi
  80005a:	89 d1                	mov    %edx,%ecx
  80005c:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80005e:	8d 55 ae             	lea    -0x52(%ebp),%edx
  800061:	b9 36 00 00 00       	mov    $0x36,%ecx
  800066:	b0 00                	mov    $0x0,%al
  800068:	89 d7                	mov    %edx,%edi
  80006a:	f3 aa                	rep stos %al,%es:(%edi)
	sys_utilities(cmd, 0);
  80006c:	83 ec 08             	sub    $0x8,%esp
  80006f:	6a 00                	push   $0x0
  800071:	8d 45 a4             	lea    -0x5c(%ebp),%eax
  800074:	50                   	push   %eax
  800075:	e8 3d 17 00 00       	call   8017b7 <sys_utilities>
  80007a:	83 c4 10             	add    $0x10,%esp

	//indicates wakenup
	inctst();
  80007d:	e8 3d 16 00 00       	call   8016bf <inctst>

	cprintf_colored(TEXT_light_magenta, ">>> Slave %d is Finished\n", envID);
  800082:	83 ec 04             	sub    $0x4,%esp
  800085:	ff 75 e4             	pushl  -0x1c(%ebp)
  800088:	68 a0 1c 80 00       	push   $0x801ca0
  80008d:	6a 0d                	push   $0xd
  80008f:	e8 84 03 00 00       	call   800418 <cprintf_colored>
  800094:	83 c4 10             	add    $0x10,%esp
	printStats = 0;
  800097:	c7 05 00 30 80 00 00 	movl   $0x0,0x803000
  80009e:	00 00 00 

	return;
  8000a1:	90                   	nop
}
  8000a2:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8000a5:	5b                   	pop    %ebx
  8000a6:	5e                   	pop    %esi
  8000a7:	5f                   	pop    %edi
  8000a8:	5d                   	pop    %ebp
  8000a9:	c3                   	ret    

008000aa <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  8000aa:	55                   	push   %ebp
  8000ab:	89 e5                	mov    %esp,%ebp
  8000ad:	57                   	push   %edi
  8000ae:	56                   	push   %esi
  8000af:	53                   	push   %ebx
  8000b0:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  8000b6:	e8 fc 14 00 00       	call   8015b7 <sys_getenvindex>
  8000bb:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  8000be:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8000c1:	89 d0                	mov    %edx,%eax
  8000c3:	c1 e0 03             	shl    $0x3,%eax
  8000c6:	01 d0                	add    %edx,%eax
  8000c8:	c1 e0 07             	shl    $0x7,%eax
  8000cb:	01 d0                	add    %edx,%eax
  8000cd:	c1 e0 02             	shl    $0x2,%eax
  8000d0:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  8000d5:	a3 20 30 80 00       	mov    %eax,0x803020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  8000da:	a1 20 30 80 00       	mov    0x803020,%eax
  8000df:	8a 40 18             	mov    0x18(%eax),%al
  8000e2:	84 c0                	test   %al,%al
  8000e4:	74 0d                	je     8000f3 <libmain+0x49>
		binaryname = myEnv->prog_name;
  8000e6:	a1 20 30 80 00       	mov    0x803020,%eax
  8000eb:	83 c0 18             	add    $0x18,%eax
  8000ee:	a3 04 30 80 00       	mov    %eax,0x803004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  8000f3:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8000f7:	7e 0a                	jle    800103 <libmain+0x59>
		binaryname = argv[0];
  8000f9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8000fc:	8b 00                	mov    (%eax),%eax
  8000fe:	a3 04 30 80 00       	mov    %eax,0x803004

	// call user main routine
	_main(argc, argv);
  800103:	83 ec 08             	sub    $0x8,%esp
  800106:	ff 75 0c             	pushl  0xc(%ebp)
  800109:	ff 75 08             	pushl  0x8(%ebp)
  80010c:	e8 27 ff ff ff       	call   800038 <_main>
  800111:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  800114:	a1 00 30 80 00       	mov    0x803000,%eax
  800119:	85 c0                	test   %eax,%eax
  80011b:	0f 84 b8 01 00 00    	je     8002d9 <libmain+0x22f>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800121:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800127:	bb 38 1e 80 00       	mov    $0x801e38,%ebx
  80012c:	ba 0e 00 00 00       	mov    $0xe,%edx
  800131:	89 c7                	mov    %eax,%edi
  800133:	89 de                	mov    %ebx,%esi
  800135:	89 d1                	mov    %edx,%ecx
  800137:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800139:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  80013f:	b9 56 00 00 00       	mov    $0x56,%ecx
  800144:	b0 00                	mov    $0x0,%al
  800146:	89 d7                	mov    %edx,%edi
  800148:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  80014a:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  800151:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800154:	83 ec 08             	sub    $0x8,%esp
  800157:	50                   	push   %eax
  800158:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80015e:	50                   	push   %eax
  80015f:	e8 53 16 00 00       	call   8017b7 <sys_utilities>
  800164:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800167:	e8 d3 11 00 00       	call   80133f <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80016c:	83 ec 0c             	sub    $0xc,%esp
  80016f:	68 14 1d 80 00       	push   $0x801d14
  800174:	e8 72 02 00 00       	call   8003eb <cprintf>
  800179:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80017c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80017f:	85 c0                	test   %eax,%eax
  800181:	74 58                	je     8001db <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800183:	e8 4d 16 00 00       	call   8017d5 <sys_get_optimal_num_faults>
  800188:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80018b:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800191:	bb 9c 1e 80 00       	mov    $0x801e9c,%ebx
  800196:	ba 11 00 00 00       	mov    $0x11,%edx
  80019b:	89 c7                	mov    %eax,%edi
  80019d:	89 de                	mov    %ebx,%esi
  80019f:	89 d1                	mov    %edx,%ecx
  8001a1:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8001a3:	8d 55 85             	lea    -0x7b(%ebp),%edx
  8001a6:	b9 53 00 00 00       	mov    $0x53,%ecx
  8001ab:	b0 00                	mov    $0x0,%al
  8001ad:	89 d7                	mov    %edx,%edi
  8001af:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  8001b1:	83 ec 08             	sub    $0x8,%esp
  8001b4:	ff 75 dc             	pushl  -0x24(%ebp)
  8001b7:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8001bd:	50                   	push   %eax
  8001be:	e8 f4 15 00 00       	call   8017b7 <sys_utilities>
  8001c3:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8001c6:	83 ec 08             	sub    $0x8,%esp
  8001c9:	ff 75 dc             	pushl  -0x24(%ebp)
  8001cc:	68 3c 1d 80 00       	push   $0x801d3c
  8001d1:	e8 15 02 00 00       	call   8003eb <cprintf>
  8001d6:	83 c4 10             	add    $0x10,%esp
  8001d9:	eb 59                	jmp    800234 <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8001db:	a1 20 30 80 00       	mov    0x803020,%eax
  8001e0:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  8001e6:	a1 20 30 80 00       	mov    0x803020,%eax
  8001eb:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8001f1:	83 ec 04             	sub    $0x4,%esp
  8001f4:	52                   	push   %edx
  8001f5:	50                   	push   %eax
  8001f6:	68 60 1d 80 00       	push   $0x801d60
  8001fb:	e8 eb 01 00 00       	call   8003eb <cprintf>
  800200:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800203:	a1 20 30 80 00       	mov    0x803020,%eax
  800208:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  80020e:	a1 20 30 80 00       	mov    0x803020,%eax
  800213:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  800219:	a1 20 30 80 00       	mov    0x803020,%eax
  80021e:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  800224:	51                   	push   %ecx
  800225:	52                   	push   %edx
  800226:	50                   	push   %eax
  800227:	68 88 1d 80 00       	push   $0x801d88
  80022c:	e8 ba 01 00 00       	call   8003eb <cprintf>
  800231:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  800234:	a1 20 30 80 00       	mov    0x803020,%eax
  800239:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  80023f:	83 ec 08             	sub    $0x8,%esp
  800242:	50                   	push   %eax
  800243:	68 e0 1d 80 00       	push   $0x801de0
  800248:	e8 9e 01 00 00       	call   8003eb <cprintf>
  80024d:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  800250:	83 ec 0c             	sub    $0xc,%esp
  800253:	68 f4 1d 80 00       	push   $0x801df4
  800258:	e8 8e 01 00 00       	call   8003eb <cprintf>
  80025d:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800260:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800267:	eb 29                	jmp    800292 <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800269:	a1 20 30 80 00       	mov    0x803020,%eax
  80026e:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800271:	81 c2 74 04 00 00    	add    $0x474,%edx
  800277:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  80027b:	83 ec 04             	sub    $0x4,%esp
  80027e:	50                   	push   %eax
  80027f:	ff 75 e4             	pushl  -0x1c(%ebp)
  800282:	68 0b 1e 80 00       	push   $0x801e0b
  800287:	e8 5f 01 00 00       	call   8003eb <cprintf>
  80028c:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  80028f:	ff 45 e4             	incl   -0x1c(%ebp)
  800292:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800296:	7e d1                	jle    800269 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800298:	83 ec 0c             	sub    $0xc,%esp
  80029b:	68 1a 1e 80 00       	push   $0x801e1a
  8002a0:	e8 46 01 00 00       	call   8003eb <cprintf>
  8002a5:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  8002a8:	a1 20 30 80 00       	mov    0x803020,%eax
  8002ad:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  8002b3:	83 ec 08             	sub    $0x8,%esp
  8002b6:	50                   	push   %eax
  8002b7:	68 1e 1e 80 00       	push   $0x801e1e
  8002bc:	e8 2a 01 00 00       	call   8003eb <cprintf>
  8002c1:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8002c4:	83 ec 0c             	sub    $0xc,%esp
  8002c7:	68 14 1d 80 00       	push   $0x801d14
  8002cc:	e8 1a 01 00 00       	call   8003eb <cprintf>
  8002d1:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8002d4:	e8 80 10 00 00       	call   801359 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8002d9:	e8 1f 00 00 00       	call   8002fd <exit>
}
  8002de:	90                   	nop
  8002df:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8002e2:	5b                   	pop    %ebx
  8002e3:	5e                   	pop    %esi
  8002e4:	5f                   	pop    %edi
  8002e5:	5d                   	pop    %ebp
  8002e6:	c3                   	ret    

008002e7 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8002e7:	55                   	push   %ebp
  8002e8:	89 e5                	mov    %esp,%ebp
  8002ea:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  8002ed:	83 ec 0c             	sub    $0xc,%esp
  8002f0:	6a 00                	push   $0x0
  8002f2:	e8 8c 12 00 00       	call   801583 <sys_destroy_env>
  8002f7:	83 c4 10             	add    $0x10,%esp
}
  8002fa:	90                   	nop
  8002fb:	c9                   	leave  
  8002fc:	c3                   	ret    

008002fd <exit>:

void
exit(void)
{
  8002fd:	55                   	push   %ebp
  8002fe:	89 e5                	mov    %esp,%ebp
  800300:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800303:	e8 e1 12 00 00       	call   8015e9 <sys_exit_env>
}
  800308:	90                   	nop
  800309:	c9                   	leave  
  80030a:	c3                   	ret    

0080030b <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  80030b:	55                   	push   %ebp
  80030c:	89 e5                	mov    %esp,%ebp
  80030e:	53                   	push   %ebx
  80030f:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800312:	8b 45 0c             	mov    0xc(%ebp),%eax
  800315:	8b 00                	mov    (%eax),%eax
  800317:	8d 48 01             	lea    0x1(%eax),%ecx
  80031a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80031d:	89 0a                	mov    %ecx,(%edx)
  80031f:	8b 55 08             	mov    0x8(%ebp),%edx
  800322:	88 d1                	mov    %dl,%cl
  800324:	8b 55 0c             	mov    0xc(%ebp),%edx
  800327:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  80032b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80032e:	8b 00                	mov    (%eax),%eax
  800330:	3d ff 00 00 00       	cmp    $0xff,%eax
  800335:	75 30                	jne    800367 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800337:	8b 15 a8 31 a0 00    	mov    0xa031a8,%edx
  80033d:	a0 40 30 80 00       	mov    0x803040,%al
  800342:	0f b6 c0             	movzbl %al,%eax
  800345:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800348:	8b 09                	mov    (%ecx),%ecx
  80034a:	89 cb                	mov    %ecx,%ebx
  80034c:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80034f:	83 c1 08             	add    $0x8,%ecx
  800352:	52                   	push   %edx
  800353:	50                   	push   %eax
  800354:	53                   	push   %ebx
  800355:	51                   	push   %ecx
  800356:	e8 a0 0f 00 00       	call   8012fb <sys_cputs>
  80035b:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  80035e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800361:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800367:	8b 45 0c             	mov    0xc(%ebp),%eax
  80036a:	8b 40 04             	mov    0x4(%eax),%eax
  80036d:	8d 50 01             	lea    0x1(%eax),%edx
  800370:	8b 45 0c             	mov    0xc(%ebp),%eax
  800373:	89 50 04             	mov    %edx,0x4(%eax)
}
  800376:	90                   	nop
  800377:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80037a:	c9                   	leave  
  80037b:	c3                   	ret    

0080037c <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  80037c:	55                   	push   %ebp
  80037d:	89 e5                	mov    %esp,%ebp
  80037f:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800385:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  80038c:	00 00 00 
	b.cnt = 0;
  80038f:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800396:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800399:	ff 75 0c             	pushl  0xc(%ebp)
  80039c:	ff 75 08             	pushl  0x8(%ebp)
  80039f:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8003a5:	50                   	push   %eax
  8003a6:	68 0b 03 80 00       	push   $0x80030b
  8003ab:	e8 5a 02 00 00       	call   80060a <vprintfmt>
  8003b0:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  8003b3:	8b 15 a8 31 a0 00    	mov    0xa031a8,%edx
  8003b9:	a0 40 30 80 00       	mov    0x803040,%al
  8003be:	0f b6 c0             	movzbl %al,%eax
  8003c1:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  8003c7:	52                   	push   %edx
  8003c8:	50                   	push   %eax
  8003c9:	51                   	push   %ecx
  8003ca:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8003d0:	83 c0 08             	add    $0x8,%eax
  8003d3:	50                   	push   %eax
  8003d4:	e8 22 0f 00 00       	call   8012fb <sys_cputs>
  8003d9:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8003dc:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  8003e3:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  8003e9:	c9                   	leave  
  8003ea:	c3                   	ret    

008003eb <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  8003eb:	55                   	push   %ebp
  8003ec:	89 e5                	mov    %esp,%ebp
  8003ee:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8003f1:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  8003f8:	8d 45 0c             	lea    0xc(%ebp),%eax
  8003fb:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8003fe:	8b 45 08             	mov    0x8(%ebp),%eax
  800401:	83 ec 08             	sub    $0x8,%esp
  800404:	ff 75 f4             	pushl  -0xc(%ebp)
  800407:	50                   	push   %eax
  800408:	e8 6f ff ff ff       	call   80037c <vcprintf>
  80040d:	83 c4 10             	add    $0x10,%esp
  800410:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800413:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800416:	c9                   	leave  
  800417:	c3                   	ret    

00800418 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800418:	55                   	push   %ebp
  800419:	89 e5                	mov    %esp,%ebp
  80041b:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80041e:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800425:	8b 45 08             	mov    0x8(%ebp),%eax
  800428:	c1 e0 08             	shl    $0x8,%eax
  80042b:	a3 a8 31 a0 00       	mov    %eax,0xa031a8
	va_start(ap, fmt);
  800430:	8d 45 0c             	lea    0xc(%ebp),%eax
  800433:	83 c0 04             	add    $0x4,%eax
  800436:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800439:	8b 45 0c             	mov    0xc(%ebp),%eax
  80043c:	83 ec 08             	sub    $0x8,%esp
  80043f:	ff 75 f4             	pushl  -0xc(%ebp)
  800442:	50                   	push   %eax
  800443:	e8 34 ff ff ff       	call   80037c <vcprintf>
  800448:	83 c4 10             	add    $0x10,%esp
  80044b:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  80044e:	c7 05 a8 31 a0 00 00 	movl   $0x700,0xa031a8
  800455:	07 00 00 

	return cnt;
  800458:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80045b:	c9                   	leave  
  80045c:	c3                   	ret    

0080045d <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  80045d:	55                   	push   %ebp
  80045e:	89 e5                	mov    %esp,%ebp
  800460:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800463:	e8 d7 0e 00 00       	call   80133f <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800468:	8d 45 0c             	lea    0xc(%ebp),%eax
  80046b:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  80046e:	8b 45 08             	mov    0x8(%ebp),%eax
  800471:	83 ec 08             	sub    $0x8,%esp
  800474:	ff 75 f4             	pushl  -0xc(%ebp)
  800477:	50                   	push   %eax
  800478:	e8 ff fe ff ff       	call   80037c <vcprintf>
  80047d:	83 c4 10             	add    $0x10,%esp
  800480:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800483:	e8 d1 0e 00 00       	call   801359 <sys_unlock_cons>
	return cnt;
  800488:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80048b:	c9                   	leave  
  80048c:	c3                   	ret    

0080048d <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  80048d:	55                   	push   %ebp
  80048e:	89 e5                	mov    %esp,%ebp
  800490:	53                   	push   %ebx
  800491:	83 ec 14             	sub    $0x14,%esp
  800494:	8b 45 10             	mov    0x10(%ebp),%eax
  800497:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80049a:	8b 45 14             	mov    0x14(%ebp),%eax
  80049d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  8004a0:	8b 45 18             	mov    0x18(%ebp),%eax
  8004a3:	ba 00 00 00 00       	mov    $0x0,%edx
  8004a8:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8004ab:	77 55                	ja     800502 <printnum+0x75>
  8004ad:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8004b0:	72 05                	jb     8004b7 <printnum+0x2a>
  8004b2:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8004b5:	77 4b                	ja     800502 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  8004b7:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8004ba:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8004bd:	8b 45 18             	mov    0x18(%ebp),%eax
  8004c0:	ba 00 00 00 00       	mov    $0x0,%edx
  8004c5:	52                   	push   %edx
  8004c6:	50                   	push   %eax
  8004c7:	ff 75 f4             	pushl  -0xc(%ebp)
  8004ca:	ff 75 f0             	pushl  -0x10(%ebp)
  8004cd:	e8 62 15 00 00       	call   801a34 <__udivdi3>
  8004d2:	83 c4 10             	add    $0x10,%esp
  8004d5:	83 ec 04             	sub    $0x4,%esp
  8004d8:	ff 75 20             	pushl  0x20(%ebp)
  8004db:	53                   	push   %ebx
  8004dc:	ff 75 18             	pushl  0x18(%ebp)
  8004df:	52                   	push   %edx
  8004e0:	50                   	push   %eax
  8004e1:	ff 75 0c             	pushl  0xc(%ebp)
  8004e4:	ff 75 08             	pushl  0x8(%ebp)
  8004e7:	e8 a1 ff ff ff       	call   80048d <printnum>
  8004ec:	83 c4 20             	add    $0x20,%esp
  8004ef:	eb 1a                	jmp    80050b <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8004f1:	83 ec 08             	sub    $0x8,%esp
  8004f4:	ff 75 0c             	pushl  0xc(%ebp)
  8004f7:	ff 75 20             	pushl  0x20(%ebp)
  8004fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8004fd:	ff d0                	call   *%eax
  8004ff:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800502:	ff 4d 1c             	decl   0x1c(%ebp)
  800505:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800509:	7f e6                	jg     8004f1 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  80050b:	8b 4d 18             	mov    0x18(%ebp),%ecx
  80050e:	bb 00 00 00 00       	mov    $0x0,%ebx
  800513:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800516:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800519:	53                   	push   %ebx
  80051a:	51                   	push   %ecx
  80051b:	52                   	push   %edx
  80051c:	50                   	push   %eax
  80051d:	e8 22 16 00 00       	call   801b44 <__umoddi3>
  800522:	83 c4 10             	add    $0x10,%esp
  800525:	05 14 21 80 00       	add    $0x802114,%eax
  80052a:	8a 00                	mov    (%eax),%al
  80052c:	0f be c0             	movsbl %al,%eax
  80052f:	83 ec 08             	sub    $0x8,%esp
  800532:	ff 75 0c             	pushl  0xc(%ebp)
  800535:	50                   	push   %eax
  800536:	8b 45 08             	mov    0x8(%ebp),%eax
  800539:	ff d0                	call   *%eax
  80053b:	83 c4 10             	add    $0x10,%esp
}
  80053e:	90                   	nop
  80053f:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800542:	c9                   	leave  
  800543:	c3                   	ret    

00800544 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800544:	55                   	push   %ebp
  800545:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800547:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80054b:	7e 1c                	jle    800569 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  80054d:	8b 45 08             	mov    0x8(%ebp),%eax
  800550:	8b 00                	mov    (%eax),%eax
  800552:	8d 50 08             	lea    0x8(%eax),%edx
  800555:	8b 45 08             	mov    0x8(%ebp),%eax
  800558:	89 10                	mov    %edx,(%eax)
  80055a:	8b 45 08             	mov    0x8(%ebp),%eax
  80055d:	8b 00                	mov    (%eax),%eax
  80055f:	83 e8 08             	sub    $0x8,%eax
  800562:	8b 50 04             	mov    0x4(%eax),%edx
  800565:	8b 00                	mov    (%eax),%eax
  800567:	eb 40                	jmp    8005a9 <getuint+0x65>
	else if (lflag)
  800569:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80056d:	74 1e                	je     80058d <getuint+0x49>
		return va_arg(*ap, unsigned long);
  80056f:	8b 45 08             	mov    0x8(%ebp),%eax
  800572:	8b 00                	mov    (%eax),%eax
  800574:	8d 50 04             	lea    0x4(%eax),%edx
  800577:	8b 45 08             	mov    0x8(%ebp),%eax
  80057a:	89 10                	mov    %edx,(%eax)
  80057c:	8b 45 08             	mov    0x8(%ebp),%eax
  80057f:	8b 00                	mov    (%eax),%eax
  800581:	83 e8 04             	sub    $0x4,%eax
  800584:	8b 00                	mov    (%eax),%eax
  800586:	ba 00 00 00 00       	mov    $0x0,%edx
  80058b:	eb 1c                	jmp    8005a9 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  80058d:	8b 45 08             	mov    0x8(%ebp),%eax
  800590:	8b 00                	mov    (%eax),%eax
  800592:	8d 50 04             	lea    0x4(%eax),%edx
  800595:	8b 45 08             	mov    0x8(%ebp),%eax
  800598:	89 10                	mov    %edx,(%eax)
  80059a:	8b 45 08             	mov    0x8(%ebp),%eax
  80059d:	8b 00                	mov    (%eax),%eax
  80059f:	83 e8 04             	sub    $0x4,%eax
  8005a2:	8b 00                	mov    (%eax),%eax
  8005a4:	ba 00 00 00 00       	mov    $0x0,%edx
}
  8005a9:	5d                   	pop    %ebp
  8005aa:	c3                   	ret    

008005ab <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  8005ab:	55                   	push   %ebp
  8005ac:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8005ae:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8005b2:	7e 1c                	jle    8005d0 <getint+0x25>
		return va_arg(*ap, long long);
  8005b4:	8b 45 08             	mov    0x8(%ebp),%eax
  8005b7:	8b 00                	mov    (%eax),%eax
  8005b9:	8d 50 08             	lea    0x8(%eax),%edx
  8005bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8005bf:	89 10                	mov    %edx,(%eax)
  8005c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8005c4:	8b 00                	mov    (%eax),%eax
  8005c6:	83 e8 08             	sub    $0x8,%eax
  8005c9:	8b 50 04             	mov    0x4(%eax),%edx
  8005cc:	8b 00                	mov    (%eax),%eax
  8005ce:	eb 38                	jmp    800608 <getint+0x5d>
	else if (lflag)
  8005d0:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8005d4:	74 1a                	je     8005f0 <getint+0x45>
		return va_arg(*ap, long);
  8005d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8005d9:	8b 00                	mov    (%eax),%eax
  8005db:	8d 50 04             	lea    0x4(%eax),%edx
  8005de:	8b 45 08             	mov    0x8(%ebp),%eax
  8005e1:	89 10                	mov    %edx,(%eax)
  8005e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8005e6:	8b 00                	mov    (%eax),%eax
  8005e8:	83 e8 04             	sub    $0x4,%eax
  8005eb:	8b 00                	mov    (%eax),%eax
  8005ed:	99                   	cltd   
  8005ee:	eb 18                	jmp    800608 <getint+0x5d>
	else
		return va_arg(*ap, int);
  8005f0:	8b 45 08             	mov    0x8(%ebp),%eax
  8005f3:	8b 00                	mov    (%eax),%eax
  8005f5:	8d 50 04             	lea    0x4(%eax),%edx
  8005f8:	8b 45 08             	mov    0x8(%ebp),%eax
  8005fb:	89 10                	mov    %edx,(%eax)
  8005fd:	8b 45 08             	mov    0x8(%ebp),%eax
  800600:	8b 00                	mov    (%eax),%eax
  800602:	83 e8 04             	sub    $0x4,%eax
  800605:	8b 00                	mov    (%eax),%eax
  800607:	99                   	cltd   
}
  800608:	5d                   	pop    %ebp
  800609:	c3                   	ret    

0080060a <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  80060a:	55                   	push   %ebp
  80060b:	89 e5                	mov    %esp,%ebp
  80060d:	56                   	push   %esi
  80060e:	53                   	push   %ebx
  80060f:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800612:	eb 17                	jmp    80062b <vprintfmt+0x21>
			if (ch == '\0')
  800614:	85 db                	test   %ebx,%ebx
  800616:	0f 84 c1 03 00 00    	je     8009dd <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  80061c:	83 ec 08             	sub    $0x8,%esp
  80061f:	ff 75 0c             	pushl  0xc(%ebp)
  800622:	53                   	push   %ebx
  800623:	8b 45 08             	mov    0x8(%ebp),%eax
  800626:	ff d0                	call   *%eax
  800628:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  80062b:	8b 45 10             	mov    0x10(%ebp),%eax
  80062e:	8d 50 01             	lea    0x1(%eax),%edx
  800631:	89 55 10             	mov    %edx,0x10(%ebp)
  800634:	8a 00                	mov    (%eax),%al
  800636:	0f b6 d8             	movzbl %al,%ebx
  800639:	83 fb 25             	cmp    $0x25,%ebx
  80063c:	75 d6                	jne    800614 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  80063e:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800642:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800649:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800650:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800657:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  80065e:	8b 45 10             	mov    0x10(%ebp),%eax
  800661:	8d 50 01             	lea    0x1(%eax),%edx
  800664:	89 55 10             	mov    %edx,0x10(%ebp)
  800667:	8a 00                	mov    (%eax),%al
  800669:	0f b6 d8             	movzbl %al,%ebx
  80066c:	8d 43 dd             	lea    -0x23(%ebx),%eax
  80066f:	83 f8 5b             	cmp    $0x5b,%eax
  800672:	0f 87 3d 03 00 00    	ja     8009b5 <vprintfmt+0x3ab>
  800678:	8b 04 85 38 21 80 00 	mov    0x802138(,%eax,4),%eax
  80067f:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800681:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800685:	eb d7                	jmp    80065e <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800687:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  80068b:	eb d1                	jmp    80065e <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80068d:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800694:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800697:	89 d0                	mov    %edx,%eax
  800699:	c1 e0 02             	shl    $0x2,%eax
  80069c:	01 d0                	add    %edx,%eax
  80069e:	01 c0                	add    %eax,%eax
  8006a0:	01 d8                	add    %ebx,%eax
  8006a2:	83 e8 30             	sub    $0x30,%eax
  8006a5:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  8006a8:	8b 45 10             	mov    0x10(%ebp),%eax
  8006ab:	8a 00                	mov    (%eax),%al
  8006ad:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  8006b0:	83 fb 2f             	cmp    $0x2f,%ebx
  8006b3:	7e 3e                	jle    8006f3 <vprintfmt+0xe9>
  8006b5:	83 fb 39             	cmp    $0x39,%ebx
  8006b8:	7f 39                	jg     8006f3 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8006ba:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  8006bd:	eb d5                	jmp    800694 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  8006bf:	8b 45 14             	mov    0x14(%ebp),%eax
  8006c2:	83 c0 04             	add    $0x4,%eax
  8006c5:	89 45 14             	mov    %eax,0x14(%ebp)
  8006c8:	8b 45 14             	mov    0x14(%ebp),%eax
  8006cb:	83 e8 04             	sub    $0x4,%eax
  8006ce:	8b 00                	mov    (%eax),%eax
  8006d0:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  8006d3:	eb 1f                	jmp    8006f4 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  8006d5:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8006d9:	79 83                	jns    80065e <vprintfmt+0x54>
				width = 0;
  8006db:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  8006e2:	e9 77 ff ff ff       	jmp    80065e <vprintfmt+0x54>

		case '#':
			altflag = 1;
  8006e7:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  8006ee:	e9 6b ff ff ff       	jmp    80065e <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  8006f3:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  8006f4:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8006f8:	0f 89 60 ff ff ff    	jns    80065e <vprintfmt+0x54>
				width = precision, precision = -1;
  8006fe:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800701:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800704:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  80070b:	e9 4e ff ff ff       	jmp    80065e <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800710:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800713:	e9 46 ff ff ff       	jmp    80065e <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800718:	8b 45 14             	mov    0x14(%ebp),%eax
  80071b:	83 c0 04             	add    $0x4,%eax
  80071e:	89 45 14             	mov    %eax,0x14(%ebp)
  800721:	8b 45 14             	mov    0x14(%ebp),%eax
  800724:	83 e8 04             	sub    $0x4,%eax
  800727:	8b 00                	mov    (%eax),%eax
  800729:	83 ec 08             	sub    $0x8,%esp
  80072c:	ff 75 0c             	pushl  0xc(%ebp)
  80072f:	50                   	push   %eax
  800730:	8b 45 08             	mov    0x8(%ebp),%eax
  800733:	ff d0                	call   *%eax
  800735:	83 c4 10             	add    $0x10,%esp
			break;
  800738:	e9 9b 02 00 00       	jmp    8009d8 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  80073d:	8b 45 14             	mov    0x14(%ebp),%eax
  800740:	83 c0 04             	add    $0x4,%eax
  800743:	89 45 14             	mov    %eax,0x14(%ebp)
  800746:	8b 45 14             	mov    0x14(%ebp),%eax
  800749:	83 e8 04             	sub    $0x4,%eax
  80074c:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  80074e:	85 db                	test   %ebx,%ebx
  800750:	79 02                	jns    800754 <vprintfmt+0x14a>
				err = -err;
  800752:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800754:	83 fb 64             	cmp    $0x64,%ebx
  800757:	7f 0b                	jg     800764 <vprintfmt+0x15a>
  800759:	8b 34 9d 80 1f 80 00 	mov    0x801f80(,%ebx,4),%esi
  800760:	85 f6                	test   %esi,%esi
  800762:	75 19                	jne    80077d <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800764:	53                   	push   %ebx
  800765:	68 25 21 80 00       	push   $0x802125
  80076a:	ff 75 0c             	pushl  0xc(%ebp)
  80076d:	ff 75 08             	pushl  0x8(%ebp)
  800770:	e8 70 02 00 00       	call   8009e5 <printfmt>
  800775:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800778:	e9 5b 02 00 00       	jmp    8009d8 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  80077d:	56                   	push   %esi
  80077e:	68 2e 21 80 00       	push   $0x80212e
  800783:	ff 75 0c             	pushl  0xc(%ebp)
  800786:	ff 75 08             	pushl  0x8(%ebp)
  800789:	e8 57 02 00 00       	call   8009e5 <printfmt>
  80078e:	83 c4 10             	add    $0x10,%esp
			break;
  800791:	e9 42 02 00 00       	jmp    8009d8 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800796:	8b 45 14             	mov    0x14(%ebp),%eax
  800799:	83 c0 04             	add    $0x4,%eax
  80079c:	89 45 14             	mov    %eax,0x14(%ebp)
  80079f:	8b 45 14             	mov    0x14(%ebp),%eax
  8007a2:	83 e8 04             	sub    $0x4,%eax
  8007a5:	8b 30                	mov    (%eax),%esi
  8007a7:	85 f6                	test   %esi,%esi
  8007a9:	75 05                	jne    8007b0 <vprintfmt+0x1a6>
				p = "(null)";
  8007ab:	be 31 21 80 00       	mov    $0x802131,%esi
			if (width > 0 && padc != '-')
  8007b0:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8007b4:	7e 6d                	jle    800823 <vprintfmt+0x219>
  8007b6:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  8007ba:	74 67                	je     800823 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  8007bc:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8007bf:	83 ec 08             	sub    $0x8,%esp
  8007c2:	50                   	push   %eax
  8007c3:	56                   	push   %esi
  8007c4:	e8 1e 03 00 00       	call   800ae7 <strnlen>
  8007c9:	83 c4 10             	add    $0x10,%esp
  8007cc:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  8007cf:	eb 16                	jmp    8007e7 <vprintfmt+0x1dd>
					putch(padc, putdat);
  8007d1:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  8007d5:	83 ec 08             	sub    $0x8,%esp
  8007d8:	ff 75 0c             	pushl  0xc(%ebp)
  8007db:	50                   	push   %eax
  8007dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8007df:	ff d0                	call   *%eax
  8007e1:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  8007e4:	ff 4d e4             	decl   -0x1c(%ebp)
  8007e7:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8007eb:	7f e4                	jg     8007d1 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8007ed:	eb 34                	jmp    800823 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  8007ef:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8007f3:	74 1c                	je     800811 <vprintfmt+0x207>
  8007f5:	83 fb 1f             	cmp    $0x1f,%ebx
  8007f8:	7e 05                	jle    8007ff <vprintfmt+0x1f5>
  8007fa:	83 fb 7e             	cmp    $0x7e,%ebx
  8007fd:	7e 12                	jle    800811 <vprintfmt+0x207>
					putch('?', putdat);
  8007ff:	83 ec 08             	sub    $0x8,%esp
  800802:	ff 75 0c             	pushl  0xc(%ebp)
  800805:	6a 3f                	push   $0x3f
  800807:	8b 45 08             	mov    0x8(%ebp),%eax
  80080a:	ff d0                	call   *%eax
  80080c:	83 c4 10             	add    $0x10,%esp
  80080f:	eb 0f                	jmp    800820 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800811:	83 ec 08             	sub    $0x8,%esp
  800814:	ff 75 0c             	pushl  0xc(%ebp)
  800817:	53                   	push   %ebx
  800818:	8b 45 08             	mov    0x8(%ebp),%eax
  80081b:	ff d0                	call   *%eax
  80081d:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800820:	ff 4d e4             	decl   -0x1c(%ebp)
  800823:	89 f0                	mov    %esi,%eax
  800825:	8d 70 01             	lea    0x1(%eax),%esi
  800828:	8a 00                	mov    (%eax),%al
  80082a:	0f be d8             	movsbl %al,%ebx
  80082d:	85 db                	test   %ebx,%ebx
  80082f:	74 24                	je     800855 <vprintfmt+0x24b>
  800831:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800835:	78 b8                	js     8007ef <vprintfmt+0x1e5>
  800837:	ff 4d e0             	decl   -0x20(%ebp)
  80083a:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80083e:	79 af                	jns    8007ef <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800840:	eb 13                	jmp    800855 <vprintfmt+0x24b>
				putch(' ', putdat);
  800842:	83 ec 08             	sub    $0x8,%esp
  800845:	ff 75 0c             	pushl  0xc(%ebp)
  800848:	6a 20                	push   $0x20
  80084a:	8b 45 08             	mov    0x8(%ebp),%eax
  80084d:	ff d0                	call   *%eax
  80084f:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800852:	ff 4d e4             	decl   -0x1c(%ebp)
  800855:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800859:	7f e7                	jg     800842 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  80085b:	e9 78 01 00 00       	jmp    8009d8 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800860:	83 ec 08             	sub    $0x8,%esp
  800863:	ff 75 e8             	pushl  -0x18(%ebp)
  800866:	8d 45 14             	lea    0x14(%ebp),%eax
  800869:	50                   	push   %eax
  80086a:	e8 3c fd ff ff       	call   8005ab <getint>
  80086f:	83 c4 10             	add    $0x10,%esp
  800872:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800875:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800878:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80087b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80087e:	85 d2                	test   %edx,%edx
  800880:	79 23                	jns    8008a5 <vprintfmt+0x29b>
				putch('-', putdat);
  800882:	83 ec 08             	sub    $0x8,%esp
  800885:	ff 75 0c             	pushl  0xc(%ebp)
  800888:	6a 2d                	push   $0x2d
  80088a:	8b 45 08             	mov    0x8(%ebp),%eax
  80088d:	ff d0                	call   *%eax
  80088f:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800892:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800895:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800898:	f7 d8                	neg    %eax
  80089a:	83 d2 00             	adc    $0x0,%edx
  80089d:	f7 da                	neg    %edx
  80089f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8008a2:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  8008a5:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8008ac:	e9 bc 00 00 00       	jmp    80096d <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  8008b1:	83 ec 08             	sub    $0x8,%esp
  8008b4:	ff 75 e8             	pushl  -0x18(%ebp)
  8008b7:	8d 45 14             	lea    0x14(%ebp),%eax
  8008ba:	50                   	push   %eax
  8008bb:	e8 84 fc ff ff       	call   800544 <getuint>
  8008c0:	83 c4 10             	add    $0x10,%esp
  8008c3:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8008c6:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  8008c9:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8008d0:	e9 98 00 00 00       	jmp    80096d <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  8008d5:	83 ec 08             	sub    $0x8,%esp
  8008d8:	ff 75 0c             	pushl  0xc(%ebp)
  8008db:	6a 58                	push   $0x58
  8008dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8008e0:	ff d0                	call   *%eax
  8008e2:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8008e5:	83 ec 08             	sub    $0x8,%esp
  8008e8:	ff 75 0c             	pushl  0xc(%ebp)
  8008eb:	6a 58                	push   $0x58
  8008ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8008f0:	ff d0                	call   *%eax
  8008f2:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8008f5:	83 ec 08             	sub    $0x8,%esp
  8008f8:	ff 75 0c             	pushl  0xc(%ebp)
  8008fb:	6a 58                	push   $0x58
  8008fd:	8b 45 08             	mov    0x8(%ebp),%eax
  800900:	ff d0                	call   *%eax
  800902:	83 c4 10             	add    $0x10,%esp
			break;
  800905:	e9 ce 00 00 00       	jmp    8009d8 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  80090a:	83 ec 08             	sub    $0x8,%esp
  80090d:	ff 75 0c             	pushl  0xc(%ebp)
  800910:	6a 30                	push   $0x30
  800912:	8b 45 08             	mov    0x8(%ebp),%eax
  800915:	ff d0                	call   *%eax
  800917:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  80091a:	83 ec 08             	sub    $0x8,%esp
  80091d:	ff 75 0c             	pushl  0xc(%ebp)
  800920:	6a 78                	push   $0x78
  800922:	8b 45 08             	mov    0x8(%ebp),%eax
  800925:	ff d0                	call   *%eax
  800927:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  80092a:	8b 45 14             	mov    0x14(%ebp),%eax
  80092d:	83 c0 04             	add    $0x4,%eax
  800930:	89 45 14             	mov    %eax,0x14(%ebp)
  800933:	8b 45 14             	mov    0x14(%ebp),%eax
  800936:	83 e8 04             	sub    $0x4,%eax
  800939:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  80093b:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80093e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800945:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  80094c:	eb 1f                	jmp    80096d <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  80094e:	83 ec 08             	sub    $0x8,%esp
  800951:	ff 75 e8             	pushl  -0x18(%ebp)
  800954:	8d 45 14             	lea    0x14(%ebp),%eax
  800957:	50                   	push   %eax
  800958:	e8 e7 fb ff ff       	call   800544 <getuint>
  80095d:	83 c4 10             	add    $0x10,%esp
  800960:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800963:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800966:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  80096d:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800971:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800974:	83 ec 04             	sub    $0x4,%esp
  800977:	52                   	push   %edx
  800978:	ff 75 e4             	pushl  -0x1c(%ebp)
  80097b:	50                   	push   %eax
  80097c:	ff 75 f4             	pushl  -0xc(%ebp)
  80097f:	ff 75 f0             	pushl  -0x10(%ebp)
  800982:	ff 75 0c             	pushl  0xc(%ebp)
  800985:	ff 75 08             	pushl  0x8(%ebp)
  800988:	e8 00 fb ff ff       	call   80048d <printnum>
  80098d:	83 c4 20             	add    $0x20,%esp
			break;
  800990:	eb 46                	jmp    8009d8 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800992:	83 ec 08             	sub    $0x8,%esp
  800995:	ff 75 0c             	pushl  0xc(%ebp)
  800998:	53                   	push   %ebx
  800999:	8b 45 08             	mov    0x8(%ebp),%eax
  80099c:	ff d0                	call   *%eax
  80099e:	83 c4 10             	add    $0x10,%esp
			break;
  8009a1:	eb 35                	jmp    8009d8 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  8009a3:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  8009aa:	eb 2c                	jmp    8009d8 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  8009ac:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  8009b3:	eb 23                	jmp    8009d8 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  8009b5:	83 ec 08             	sub    $0x8,%esp
  8009b8:	ff 75 0c             	pushl  0xc(%ebp)
  8009bb:	6a 25                	push   $0x25
  8009bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8009c0:	ff d0                	call   *%eax
  8009c2:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  8009c5:	ff 4d 10             	decl   0x10(%ebp)
  8009c8:	eb 03                	jmp    8009cd <vprintfmt+0x3c3>
  8009ca:	ff 4d 10             	decl   0x10(%ebp)
  8009cd:	8b 45 10             	mov    0x10(%ebp),%eax
  8009d0:	48                   	dec    %eax
  8009d1:	8a 00                	mov    (%eax),%al
  8009d3:	3c 25                	cmp    $0x25,%al
  8009d5:	75 f3                	jne    8009ca <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  8009d7:	90                   	nop
		}
	}
  8009d8:	e9 35 fc ff ff       	jmp    800612 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  8009dd:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  8009de:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8009e1:	5b                   	pop    %ebx
  8009e2:	5e                   	pop    %esi
  8009e3:	5d                   	pop    %ebp
  8009e4:	c3                   	ret    

008009e5 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  8009e5:	55                   	push   %ebp
  8009e6:	89 e5                	mov    %esp,%ebp
  8009e8:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  8009eb:	8d 45 10             	lea    0x10(%ebp),%eax
  8009ee:	83 c0 04             	add    $0x4,%eax
  8009f1:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  8009f4:	8b 45 10             	mov    0x10(%ebp),%eax
  8009f7:	ff 75 f4             	pushl  -0xc(%ebp)
  8009fa:	50                   	push   %eax
  8009fb:	ff 75 0c             	pushl  0xc(%ebp)
  8009fe:	ff 75 08             	pushl  0x8(%ebp)
  800a01:	e8 04 fc ff ff       	call   80060a <vprintfmt>
  800a06:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800a09:	90                   	nop
  800a0a:	c9                   	leave  
  800a0b:	c3                   	ret    

00800a0c <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800a0c:	55                   	push   %ebp
  800a0d:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800a0f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a12:	8b 40 08             	mov    0x8(%eax),%eax
  800a15:	8d 50 01             	lea    0x1(%eax),%edx
  800a18:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a1b:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800a1e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a21:	8b 10                	mov    (%eax),%edx
  800a23:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a26:	8b 40 04             	mov    0x4(%eax),%eax
  800a29:	39 c2                	cmp    %eax,%edx
  800a2b:	73 12                	jae    800a3f <sprintputch+0x33>
		*b->buf++ = ch;
  800a2d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a30:	8b 00                	mov    (%eax),%eax
  800a32:	8d 48 01             	lea    0x1(%eax),%ecx
  800a35:	8b 55 0c             	mov    0xc(%ebp),%edx
  800a38:	89 0a                	mov    %ecx,(%edx)
  800a3a:	8b 55 08             	mov    0x8(%ebp),%edx
  800a3d:	88 10                	mov    %dl,(%eax)
}
  800a3f:	90                   	nop
  800a40:	5d                   	pop    %ebp
  800a41:	c3                   	ret    

00800a42 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800a42:	55                   	push   %ebp
  800a43:	89 e5                	mov    %esp,%ebp
  800a45:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800a48:	8b 45 08             	mov    0x8(%ebp),%eax
  800a4b:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800a4e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a51:	8d 50 ff             	lea    -0x1(%eax),%edx
  800a54:	8b 45 08             	mov    0x8(%ebp),%eax
  800a57:	01 d0                	add    %edx,%eax
  800a59:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a5c:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800a63:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800a67:	74 06                	je     800a6f <vsnprintf+0x2d>
  800a69:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800a6d:	7f 07                	jg     800a76 <vsnprintf+0x34>
		return -E_INVAL;
  800a6f:	b8 03 00 00 00       	mov    $0x3,%eax
  800a74:	eb 20                	jmp    800a96 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800a76:	ff 75 14             	pushl  0x14(%ebp)
  800a79:	ff 75 10             	pushl  0x10(%ebp)
  800a7c:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800a7f:	50                   	push   %eax
  800a80:	68 0c 0a 80 00       	push   $0x800a0c
  800a85:	e8 80 fb ff ff       	call   80060a <vprintfmt>
  800a8a:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800a8d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800a90:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800a93:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800a96:	c9                   	leave  
  800a97:	c3                   	ret    

00800a98 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800a98:	55                   	push   %ebp
  800a99:	89 e5                	mov    %esp,%ebp
  800a9b:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800a9e:	8d 45 10             	lea    0x10(%ebp),%eax
  800aa1:	83 c0 04             	add    $0x4,%eax
  800aa4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800aa7:	8b 45 10             	mov    0x10(%ebp),%eax
  800aaa:	ff 75 f4             	pushl  -0xc(%ebp)
  800aad:	50                   	push   %eax
  800aae:	ff 75 0c             	pushl  0xc(%ebp)
  800ab1:	ff 75 08             	pushl  0x8(%ebp)
  800ab4:	e8 89 ff ff ff       	call   800a42 <vsnprintf>
  800ab9:	83 c4 10             	add    $0x10,%esp
  800abc:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800abf:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800ac2:	c9                   	leave  
  800ac3:	c3                   	ret    

00800ac4 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800ac4:	55                   	push   %ebp
  800ac5:	89 e5                	mov    %esp,%ebp
  800ac7:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800aca:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800ad1:	eb 06                	jmp    800ad9 <strlen+0x15>
		n++;
  800ad3:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800ad6:	ff 45 08             	incl   0x8(%ebp)
  800ad9:	8b 45 08             	mov    0x8(%ebp),%eax
  800adc:	8a 00                	mov    (%eax),%al
  800ade:	84 c0                	test   %al,%al
  800ae0:	75 f1                	jne    800ad3 <strlen+0xf>
		n++;
	return n;
  800ae2:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800ae5:	c9                   	leave  
  800ae6:	c3                   	ret    

00800ae7 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800ae7:	55                   	push   %ebp
  800ae8:	89 e5                	mov    %esp,%ebp
  800aea:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800aed:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800af4:	eb 09                	jmp    800aff <strnlen+0x18>
		n++;
  800af6:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800af9:	ff 45 08             	incl   0x8(%ebp)
  800afc:	ff 4d 0c             	decl   0xc(%ebp)
  800aff:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800b03:	74 09                	je     800b0e <strnlen+0x27>
  800b05:	8b 45 08             	mov    0x8(%ebp),%eax
  800b08:	8a 00                	mov    (%eax),%al
  800b0a:	84 c0                	test   %al,%al
  800b0c:	75 e8                	jne    800af6 <strnlen+0xf>
		n++;
	return n;
  800b0e:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800b11:	c9                   	leave  
  800b12:	c3                   	ret    

00800b13 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800b13:	55                   	push   %ebp
  800b14:	89 e5                	mov    %esp,%ebp
  800b16:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800b19:	8b 45 08             	mov    0x8(%ebp),%eax
  800b1c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800b1f:	90                   	nop
  800b20:	8b 45 08             	mov    0x8(%ebp),%eax
  800b23:	8d 50 01             	lea    0x1(%eax),%edx
  800b26:	89 55 08             	mov    %edx,0x8(%ebp)
  800b29:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b2c:	8d 4a 01             	lea    0x1(%edx),%ecx
  800b2f:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800b32:	8a 12                	mov    (%edx),%dl
  800b34:	88 10                	mov    %dl,(%eax)
  800b36:	8a 00                	mov    (%eax),%al
  800b38:	84 c0                	test   %al,%al
  800b3a:	75 e4                	jne    800b20 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800b3c:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800b3f:	c9                   	leave  
  800b40:	c3                   	ret    

00800b41 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800b41:	55                   	push   %ebp
  800b42:	89 e5                	mov    %esp,%ebp
  800b44:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800b47:	8b 45 08             	mov    0x8(%ebp),%eax
  800b4a:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800b4d:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800b54:	eb 1f                	jmp    800b75 <strncpy+0x34>
		*dst++ = *src;
  800b56:	8b 45 08             	mov    0x8(%ebp),%eax
  800b59:	8d 50 01             	lea    0x1(%eax),%edx
  800b5c:	89 55 08             	mov    %edx,0x8(%ebp)
  800b5f:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b62:	8a 12                	mov    (%edx),%dl
  800b64:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800b66:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b69:	8a 00                	mov    (%eax),%al
  800b6b:	84 c0                	test   %al,%al
  800b6d:	74 03                	je     800b72 <strncpy+0x31>
			src++;
  800b6f:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800b72:	ff 45 fc             	incl   -0x4(%ebp)
  800b75:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800b78:	3b 45 10             	cmp    0x10(%ebp),%eax
  800b7b:	72 d9                	jb     800b56 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800b7d:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800b80:	c9                   	leave  
  800b81:	c3                   	ret    

00800b82 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800b82:	55                   	push   %ebp
  800b83:	89 e5                	mov    %esp,%ebp
  800b85:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800b88:	8b 45 08             	mov    0x8(%ebp),%eax
  800b8b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800b8e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800b92:	74 30                	je     800bc4 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800b94:	eb 16                	jmp    800bac <strlcpy+0x2a>
			*dst++ = *src++;
  800b96:	8b 45 08             	mov    0x8(%ebp),%eax
  800b99:	8d 50 01             	lea    0x1(%eax),%edx
  800b9c:	89 55 08             	mov    %edx,0x8(%ebp)
  800b9f:	8b 55 0c             	mov    0xc(%ebp),%edx
  800ba2:	8d 4a 01             	lea    0x1(%edx),%ecx
  800ba5:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800ba8:	8a 12                	mov    (%edx),%dl
  800baa:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800bac:	ff 4d 10             	decl   0x10(%ebp)
  800baf:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800bb3:	74 09                	je     800bbe <strlcpy+0x3c>
  800bb5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bb8:	8a 00                	mov    (%eax),%al
  800bba:	84 c0                	test   %al,%al
  800bbc:	75 d8                	jne    800b96 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800bbe:	8b 45 08             	mov    0x8(%ebp),%eax
  800bc1:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800bc4:	8b 55 08             	mov    0x8(%ebp),%edx
  800bc7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800bca:	29 c2                	sub    %eax,%edx
  800bcc:	89 d0                	mov    %edx,%eax
}
  800bce:	c9                   	leave  
  800bcf:	c3                   	ret    

00800bd0 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800bd0:	55                   	push   %ebp
  800bd1:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800bd3:	eb 06                	jmp    800bdb <strcmp+0xb>
		p++, q++;
  800bd5:	ff 45 08             	incl   0x8(%ebp)
  800bd8:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800bdb:	8b 45 08             	mov    0x8(%ebp),%eax
  800bde:	8a 00                	mov    (%eax),%al
  800be0:	84 c0                	test   %al,%al
  800be2:	74 0e                	je     800bf2 <strcmp+0x22>
  800be4:	8b 45 08             	mov    0x8(%ebp),%eax
  800be7:	8a 10                	mov    (%eax),%dl
  800be9:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bec:	8a 00                	mov    (%eax),%al
  800bee:	38 c2                	cmp    %al,%dl
  800bf0:	74 e3                	je     800bd5 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800bf2:	8b 45 08             	mov    0x8(%ebp),%eax
  800bf5:	8a 00                	mov    (%eax),%al
  800bf7:	0f b6 d0             	movzbl %al,%edx
  800bfa:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bfd:	8a 00                	mov    (%eax),%al
  800bff:	0f b6 c0             	movzbl %al,%eax
  800c02:	29 c2                	sub    %eax,%edx
  800c04:	89 d0                	mov    %edx,%eax
}
  800c06:	5d                   	pop    %ebp
  800c07:	c3                   	ret    

00800c08 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800c08:	55                   	push   %ebp
  800c09:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800c0b:	eb 09                	jmp    800c16 <strncmp+0xe>
		n--, p++, q++;
  800c0d:	ff 4d 10             	decl   0x10(%ebp)
  800c10:	ff 45 08             	incl   0x8(%ebp)
  800c13:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800c16:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800c1a:	74 17                	je     800c33 <strncmp+0x2b>
  800c1c:	8b 45 08             	mov    0x8(%ebp),%eax
  800c1f:	8a 00                	mov    (%eax),%al
  800c21:	84 c0                	test   %al,%al
  800c23:	74 0e                	je     800c33 <strncmp+0x2b>
  800c25:	8b 45 08             	mov    0x8(%ebp),%eax
  800c28:	8a 10                	mov    (%eax),%dl
  800c2a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c2d:	8a 00                	mov    (%eax),%al
  800c2f:	38 c2                	cmp    %al,%dl
  800c31:	74 da                	je     800c0d <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800c33:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800c37:	75 07                	jne    800c40 <strncmp+0x38>
		return 0;
  800c39:	b8 00 00 00 00       	mov    $0x0,%eax
  800c3e:	eb 14                	jmp    800c54 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800c40:	8b 45 08             	mov    0x8(%ebp),%eax
  800c43:	8a 00                	mov    (%eax),%al
  800c45:	0f b6 d0             	movzbl %al,%edx
  800c48:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c4b:	8a 00                	mov    (%eax),%al
  800c4d:	0f b6 c0             	movzbl %al,%eax
  800c50:	29 c2                	sub    %eax,%edx
  800c52:	89 d0                	mov    %edx,%eax
}
  800c54:	5d                   	pop    %ebp
  800c55:	c3                   	ret    

00800c56 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800c56:	55                   	push   %ebp
  800c57:	89 e5                	mov    %esp,%ebp
  800c59:	83 ec 04             	sub    $0x4,%esp
  800c5c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c5f:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800c62:	eb 12                	jmp    800c76 <strchr+0x20>
		if (*s == c)
  800c64:	8b 45 08             	mov    0x8(%ebp),%eax
  800c67:	8a 00                	mov    (%eax),%al
  800c69:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800c6c:	75 05                	jne    800c73 <strchr+0x1d>
			return (char *) s;
  800c6e:	8b 45 08             	mov    0x8(%ebp),%eax
  800c71:	eb 11                	jmp    800c84 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800c73:	ff 45 08             	incl   0x8(%ebp)
  800c76:	8b 45 08             	mov    0x8(%ebp),%eax
  800c79:	8a 00                	mov    (%eax),%al
  800c7b:	84 c0                	test   %al,%al
  800c7d:	75 e5                	jne    800c64 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800c7f:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800c84:	c9                   	leave  
  800c85:	c3                   	ret    

00800c86 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800c86:	55                   	push   %ebp
  800c87:	89 e5                	mov    %esp,%ebp
  800c89:	83 ec 04             	sub    $0x4,%esp
  800c8c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c8f:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800c92:	eb 0d                	jmp    800ca1 <strfind+0x1b>
		if (*s == c)
  800c94:	8b 45 08             	mov    0x8(%ebp),%eax
  800c97:	8a 00                	mov    (%eax),%al
  800c99:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800c9c:	74 0e                	je     800cac <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800c9e:	ff 45 08             	incl   0x8(%ebp)
  800ca1:	8b 45 08             	mov    0x8(%ebp),%eax
  800ca4:	8a 00                	mov    (%eax),%al
  800ca6:	84 c0                	test   %al,%al
  800ca8:	75 ea                	jne    800c94 <strfind+0xe>
  800caa:	eb 01                	jmp    800cad <strfind+0x27>
		if (*s == c)
			break;
  800cac:	90                   	nop
	return (char *) s;
  800cad:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800cb0:	c9                   	leave  
  800cb1:	c3                   	ret    

00800cb2 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800cb2:	55                   	push   %ebp
  800cb3:	89 e5                	mov    %esp,%ebp
  800cb5:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800cb8:	8b 45 08             	mov    0x8(%ebp),%eax
  800cbb:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800cbe:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800cc2:	76 63                	jbe    800d27 <memset+0x75>
		uint64 data_block = c;
  800cc4:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cc7:	99                   	cltd   
  800cc8:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ccb:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800cce:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800cd1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800cd4:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800cd8:	c1 e0 08             	shl    $0x8,%eax
  800cdb:	09 45 f0             	or     %eax,-0x10(%ebp)
  800cde:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800ce1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ce4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800ce7:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800ceb:	c1 e0 10             	shl    $0x10,%eax
  800cee:	09 45 f0             	or     %eax,-0x10(%ebp)
  800cf1:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800cf4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800cf7:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800cfa:	89 c2                	mov    %eax,%edx
  800cfc:	b8 00 00 00 00       	mov    $0x0,%eax
  800d01:	09 45 f0             	or     %eax,-0x10(%ebp)
  800d04:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800d07:	eb 18                	jmp    800d21 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800d09:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800d0c:	8d 41 08             	lea    0x8(%ecx),%eax
  800d0f:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800d12:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d15:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d18:	89 01                	mov    %eax,(%ecx)
  800d1a:	89 51 04             	mov    %edx,0x4(%ecx)
  800d1d:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800d21:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800d25:	77 e2                	ja     800d09 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800d27:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800d2b:	74 23                	je     800d50 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800d2d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d30:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800d33:	eb 0e                	jmp    800d43 <memset+0x91>
			*p8++ = (uint8)c;
  800d35:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800d38:	8d 50 01             	lea    0x1(%eax),%edx
  800d3b:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800d3e:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d41:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800d43:	8b 45 10             	mov    0x10(%ebp),%eax
  800d46:	8d 50 ff             	lea    -0x1(%eax),%edx
  800d49:	89 55 10             	mov    %edx,0x10(%ebp)
  800d4c:	85 c0                	test   %eax,%eax
  800d4e:	75 e5                	jne    800d35 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800d50:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800d53:	c9                   	leave  
  800d54:	c3                   	ret    

00800d55 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800d55:	55                   	push   %ebp
  800d56:	89 e5                	mov    %esp,%ebp
  800d58:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800d5b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d5e:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800d61:	8b 45 08             	mov    0x8(%ebp),%eax
  800d64:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800d67:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800d6b:	76 24                	jbe    800d91 <memcpy+0x3c>
		while(n >= 8){
  800d6d:	eb 1c                	jmp    800d8b <memcpy+0x36>
			*d64 = *s64;
  800d6f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d72:	8b 50 04             	mov    0x4(%eax),%edx
  800d75:	8b 00                	mov    (%eax),%eax
  800d77:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  800d7a:	89 01                	mov    %eax,(%ecx)
  800d7c:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  800d7f:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  800d83:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  800d87:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  800d8b:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800d8f:	77 de                	ja     800d6f <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  800d91:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800d95:	74 31                	je     800dc8 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  800d97:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d9a:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  800d9d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800da0:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  800da3:	eb 16                	jmp    800dbb <memcpy+0x66>
			*d8++ = *s8++;
  800da5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800da8:	8d 50 01             	lea    0x1(%eax),%edx
  800dab:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800dae:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800db1:	8d 4a 01             	lea    0x1(%edx),%ecx
  800db4:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  800db7:	8a 12                	mov    (%edx),%dl
  800db9:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  800dbb:	8b 45 10             	mov    0x10(%ebp),%eax
  800dbe:	8d 50 ff             	lea    -0x1(%eax),%edx
  800dc1:	89 55 10             	mov    %edx,0x10(%ebp)
  800dc4:	85 c0                	test   %eax,%eax
  800dc6:	75 dd                	jne    800da5 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  800dc8:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800dcb:	c9                   	leave  
  800dcc:	c3                   	ret    

00800dcd <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  800dcd:	55                   	push   %ebp
  800dce:	89 e5                	mov    %esp,%ebp
  800dd0:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  800dd3:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dd6:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  800dd9:	8b 45 08             	mov    0x8(%ebp),%eax
  800ddc:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  800ddf:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800de2:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800de5:	73 50                	jae    800e37 <memmove+0x6a>
  800de7:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800dea:	8b 45 10             	mov    0x10(%ebp),%eax
  800ded:	01 d0                	add    %edx,%eax
  800def:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800df2:	76 43                	jbe    800e37 <memmove+0x6a>
		s += n;
  800df4:	8b 45 10             	mov    0x10(%ebp),%eax
  800df7:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  800dfa:	8b 45 10             	mov    0x10(%ebp),%eax
  800dfd:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  800e00:	eb 10                	jmp    800e12 <memmove+0x45>
			*--d = *--s;
  800e02:	ff 4d f8             	decl   -0x8(%ebp)
  800e05:	ff 4d fc             	decl   -0x4(%ebp)
  800e08:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e0b:	8a 10                	mov    (%eax),%dl
  800e0d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e10:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  800e12:	8b 45 10             	mov    0x10(%ebp),%eax
  800e15:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e18:	89 55 10             	mov    %edx,0x10(%ebp)
  800e1b:	85 c0                	test   %eax,%eax
  800e1d:	75 e3                	jne    800e02 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  800e1f:	eb 23                	jmp    800e44 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  800e21:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e24:	8d 50 01             	lea    0x1(%eax),%edx
  800e27:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800e2a:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800e2d:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e30:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  800e33:	8a 12                	mov    (%edx),%dl
  800e35:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  800e37:	8b 45 10             	mov    0x10(%ebp),%eax
  800e3a:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e3d:	89 55 10             	mov    %edx,0x10(%ebp)
  800e40:	85 c0                	test   %eax,%eax
  800e42:	75 dd                	jne    800e21 <memmove+0x54>
			*d++ = *s++;

	return dst;
  800e44:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800e47:	c9                   	leave  
  800e48:	c3                   	ret    

00800e49 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  800e49:	55                   	push   %ebp
  800e4a:	89 e5                	mov    %esp,%ebp
  800e4c:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  800e4f:	8b 45 08             	mov    0x8(%ebp),%eax
  800e52:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  800e55:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e58:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  800e5b:	eb 2a                	jmp    800e87 <memcmp+0x3e>
		if (*s1 != *s2)
  800e5d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e60:	8a 10                	mov    (%eax),%dl
  800e62:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e65:	8a 00                	mov    (%eax),%al
  800e67:	38 c2                	cmp    %al,%dl
  800e69:	74 16                	je     800e81 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  800e6b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e6e:	8a 00                	mov    (%eax),%al
  800e70:	0f b6 d0             	movzbl %al,%edx
  800e73:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e76:	8a 00                	mov    (%eax),%al
  800e78:	0f b6 c0             	movzbl %al,%eax
  800e7b:	29 c2                	sub    %eax,%edx
  800e7d:	89 d0                	mov    %edx,%eax
  800e7f:	eb 18                	jmp    800e99 <memcmp+0x50>
		s1++, s2++;
  800e81:	ff 45 fc             	incl   -0x4(%ebp)
  800e84:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  800e87:	8b 45 10             	mov    0x10(%ebp),%eax
  800e8a:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e8d:	89 55 10             	mov    %edx,0x10(%ebp)
  800e90:	85 c0                	test   %eax,%eax
  800e92:	75 c9                	jne    800e5d <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  800e94:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800e99:	c9                   	leave  
  800e9a:	c3                   	ret    

00800e9b <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  800e9b:	55                   	push   %ebp
  800e9c:	89 e5                	mov    %esp,%ebp
  800e9e:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  800ea1:	8b 55 08             	mov    0x8(%ebp),%edx
  800ea4:	8b 45 10             	mov    0x10(%ebp),%eax
  800ea7:	01 d0                	add    %edx,%eax
  800ea9:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  800eac:	eb 15                	jmp    800ec3 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  800eae:	8b 45 08             	mov    0x8(%ebp),%eax
  800eb1:	8a 00                	mov    (%eax),%al
  800eb3:	0f b6 d0             	movzbl %al,%edx
  800eb6:	8b 45 0c             	mov    0xc(%ebp),%eax
  800eb9:	0f b6 c0             	movzbl %al,%eax
  800ebc:	39 c2                	cmp    %eax,%edx
  800ebe:	74 0d                	je     800ecd <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  800ec0:	ff 45 08             	incl   0x8(%ebp)
  800ec3:	8b 45 08             	mov    0x8(%ebp),%eax
  800ec6:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  800ec9:	72 e3                	jb     800eae <memfind+0x13>
  800ecb:	eb 01                	jmp    800ece <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  800ecd:	90                   	nop
	return (void *) s;
  800ece:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800ed1:	c9                   	leave  
  800ed2:	c3                   	ret    

00800ed3 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  800ed3:	55                   	push   %ebp
  800ed4:	89 e5                	mov    %esp,%ebp
  800ed6:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  800ed9:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  800ee0:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  800ee7:	eb 03                	jmp    800eec <strtol+0x19>
		s++;
  800ee9:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  800eec:	8b 45 08             	mov    0x8(%ebp),%eax
  800eef:	8a 00                	mov    (%eax),%al
  800ef1:	3c 20                	cmp    $0x20,%al
  800ef3:	74 f4                	je     800ee9 <strtol+0x16>
  800ef5:	8b 45 08             	mov    0x8(%ebp),%eax
  800ef8:	8a 00                	mov    (%eax),%al
  800efa:	3c 09                	cmp    $0x9,%al
  800efc:	74 eb                	je     800ee9 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  800efe:	8b 45 08             	mov    0x8(%ebp),%eax
  800f01:	8a 00                	mov    (%eax),%al
  800f03:	3c 2b                	cmp    $0x2b,%al
  800f05:	75 05                	jne    800f0c <strtol+0x39>
		s++;
  800f07:	ff 45 08             	incl   0x8(%ebp)
  800f0a:	eb 13                	jmp    800f1f <strtol+0x4c>
	else if (*s == '-')
  800f0c:	8b 45 08             	mov    0x8(%ebp),%eax
  800f0f:	8a 00                	mov    (%eax),%al
  800f11:	3c 2d                	cmp    $0x2d,%al
  800f13:	75 0a                	jne    800f1f <strtol+0x4c>
		s++, neg = 1;
  800f15:	ff 45 08             	incl   0x8(%ebp)
  800f18:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  800f1f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f23:	74 06                	je     800f2b <strtol+0x58>
  800f25:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  800f29:	75 20                	jne    800f4b <strtol+0x78>
  800f2b:	8b 45 08             	mov    0x8(%ebp),%eax
  800f2e:	8a 00                	mov    (%eax),%al
  800f30:	3c 30                	cmp    $0x30,%al
  800f32:	75 17                	jne    800f4b <strtol+0x78>
  800f34:	8b 45 08             	mov    0x8(%ebp),%eax
  800f37:	40                   	inc    %eax
  800f38:	8a 00                	mov    (%eax),%al
  800f3a:	3c 78                	cmp    $0x78,%al
  800f3c:	75 0d                	jne    800f4b <strtol+0x78>
		s += 2, base = 16;
  800f3e:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  800f42:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  800f49:	eb 28                	jmp    800f73 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  800f4b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f4f:	75 15                	jne    800f66 <strtol+0x93>
  800f51:	8b 45 08             	mov    0x8(%ebp),%eax
  800f54:	8a 00                	mov    (%eax),%al
  800f56:	3c 30                	cmp    $0x30,%al
  800f58:	75 0c                	jne    800f66 <strtol+0x93>
		s++, base = 8;
  800f5a:	ff 45 08             	incl   0x8(%ebp)
  800f5d:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  800f64:	eb 0d                	jmp    800f73 <strtol+0xa0>
	else if (base == 0)
  800f66:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f6a:	75 07                	jne    800f73 <strtol+0xa0>
		base = 10;
  800f6c:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  800f73:	8b 45 08             	mov    0x8(%ebp),%eax
  800f76:	8a 00                	mov    (%eax),%al
  800f78:	3c 2f                	cmp    $0x2f,%al
  800f7a:	7e 19                	jle    800f95 <strtol+0xc2>
  800f7c:	8b 45 08             	mov    0x8(%ebp),%eax
  800f7f:	8a 00                	mov    (%eax),%al
  800f81:	3c 39                	cmp    $0x39,%al
  800f83:	7f 10                	jg     800f95 <strtol+0xc2>
			dig = *s - '0';
  800f85:	8b 45 08             	mov    0x8(%ebp),%eax
  800f88:	8a 00                	mov    (%eax),%al
  800f8a:	0f be c0             	movsbl %al,%eax
  800f8d:	83 e8 30             	sub    $0x30,%eax
  800f90:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800f93:	eb 42                	jmp    800fd7 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  800f95:	8b 45 08             	mov    0x8(%ebp),%eax
  800f98:	8a 00                	mov    (%eax),%al
  800f9a:	3c 60                	cmp    $0x60,%al
  800f9c:	7e 19                	jle    800fb7 <strtol+0xe4>
  800f9e:	8b 45 08             	mov    0x8(%ebp),%eax
  800fa1:	8a 00                	mov    (%eax),%al
  800fa3:	3c 7a                	cmp    $0x7a,%al
  800fa5:	7f 10                	jg     800fb7 <strtol+0xe4>
			dig = *s - 'a' + 10;
  800fa7:	8b 45 08             	mov    0x8(%ebp),%eax
  800faa:	8a 00                	mov    (%eax),%al
  800fac:	0f be c0             	movsbl %al,%eax
  800faf:	83 e8 57             	sub    $0x57,%eax
  800fb2:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800fb5:	eb 20                	jmp    800fd7 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  800fb7:	8b 45 08             	mov    0x8(%ebp),%eax
  800fba:	8a 00                	mov    (%eax),%al
  800fbc:	3c 40                	cmp    $0x40,%al
  800fbe:	7e 39                	jle    800ff9 <strtol+0x126>
  800fc0:	8b 45 08             	mov    0x8(%ebp),%eax
  800fc3:	8a 00                	mov    (%eax),%al
  800fc5:	3c 5a                	cmp    $0x5a,%al
  800fc7:	7f 30                	jg     800ff9 <strtol+0x126>
			dig = *s - 'A' + 10;
  800fc9:	8b 45 08             	mov    0x8(%ebp),%eax
  800fcc:	8a 00                	mov    (%eax),%al
  800fce:	0f be c0             	movsbl %al,%eax
  800fd1:	83 e8 37             	sub    $0x37,%eax
  800fd4:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  800fd7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800fda:	3b 45 10             	cmp    0x10(%ebp),%eax
  800fdd:	7d 19                	jge    800ff8 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  800fdf:	ff 45 08             	incl   0x8(%ebp)
  800fe2:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800fe5:	0f af 45 10          	imul   0x10(%ebp),%eax
  800fe9:	89 c2                	mov    %eax,%edx
  800feb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800fee:	01 d0                	add    %edx,%eax
  800ff0:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  800ff3:	e9 7b ff ff ff       	jmp    800f73 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  800ff8:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  800ff9:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800ffd:	74 08                	je     801007 <strtol+0x134>
		*endptr = (char *) s;
  800fff:	8b 45 0c             	mov    0xc(%ebp),%eax
  801002:	8b 55 08             	mov    0x8(%ebp),%edx
  801005:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801007:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80100b:	74 07                	je     801014 <strtol+0x141>
  80100d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801010:	f7 d8                	neg    %eax
  801012:	eb 03                	jmp    801017 <strtol+0x144>
  801014:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801017:	c9                   	leave  
  801018:	c3                   	ret    

00801019 <ltostr>:

void
ltostr(long value, char *str)
{
  801019:	55                   	push   %ebp
  80101a:	89 e5                	mov    %esp,%ebp
  80101c:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  80101f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801026:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  80102d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801031:	79 13                	jns    801046 <ltostr+0x2d>
	{
		neg = 1;
  801033:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  80103a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80103d:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801040:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801043:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801046:	8b 45 08             	mov    0x8(%ebp),%eax
  801049:	b9 0a 00 00 00       	mov    $0xa,%ecx
  80104e:	99                   	cltd   
  80104f:	f7 f9                	idiv   %ecx
  801051:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801054:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801057:	8d 50 01             	lea    0x1(%eax),%edx
  80105a:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80105d:	89 c2                	mov    %eax,%edx
  80105f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801062:	01 d0                	add    %edx,%eax
  801064:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801067:	83 c2 30             	add    $0x30,%edx
  80106a:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  80106c:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80106f:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801074:	f7 e9                	imul   %ecx
  801076:	c1 fa 02             	sar    $0x2,%edx
  801079:	89 c8                	mov    %ecx,%eax
  80107b:	c1 f8 1f             	sar    $0x1f,%eax
  80107e:	29 c2                	sub    %eax,%edx
  801080:	89 d0                	mov    %edx,%eax
  801082:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801085:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801089:	75 bb                	jne    801046 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  80108b:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801092:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801095:	48                   	dec    %eax
  801096:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801099:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80109d:	74 3d                	je     8010dc <ltostr+0xc3>
		start = 1 ;
  80109f:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8010a6:	eb 34                	jmp    8010dc <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8010a8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010ab:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010ae:	01 d0                	add    %edx,%eax
  8010b0:	8a 00                	mov    (%eax),%al
  8010b2:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8010b5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010b8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010bb:	01 c2                	add    %eax,%edx
  8010bd:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8010c0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010c3:	01 c8                	add    %ecx,%eax
  8010c5:	8a 00                	mov    (%eax),%al
  8010c7:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  8010c9:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8010cc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010cf:	01 c2                	add    %eax,%edx
  8010d1:	8a 45 eb             	mov    -0x15(%ebp),%al
  8010d4:	88 02                	mov    %al,(%edx)
		start++ ;
  8010d6:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8010d9:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8010dc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8010df:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8010e2:	7c c4                	jl     8010a8 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  8010e4:	8b 55 f8             	mov    -0x8(%ebp),%edx
  8010e7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010ea:	01 d0                	add    %edx,%eax
  8010ec:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  8010ef:	90                   	nop
  8010f0:	c9                   	leave  
  8010f1:	c3                   	ret    

008010f2 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  8010f2:	55                   	push   %ebp
  8010f3:	89 e5                	mov    %esp,%ebp
  8010f5:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  8010f8:	ff 75 08             	pushl  0x8(%ebp)
  8010fb:	e8 c4 f9 ff ff       	call   800ac4 <strlen>
  801100:	83 c4 04             	add    $0x4,%esp
  801103:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801106:	ff 75 0c             	pushl  0xc(%ebp)
  801109:	e8 b6 f9 ff ff       	call   800ac4 <strlen>
  80110e:	83 c4 04             	add    $0x4,%esp
  801111:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801114:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  80111b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801122:	eb 17                	jmp    80113b <strcconcat+0x49>
		final[s] = str1[s] ;
  801124:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801127:	8b 45 10             	mov    0x10(%ebp),%eax
  80112a:	01 c2                	add    %eax,%edx
  80112c:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80112f:	8b 45 08             	mov    0x8(%ebp),%eax
  801132:	01 c8                	add    %ecx,%eax
  801134:	8a 00                	mov    (%eax),%al
  801136:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801138:	ff 45 fc             	incl   -0x4(%ebp)
  80113b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80113e:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801141:	7c e1                	jl     801124 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801143:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  80114a:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801151:	eb 1f                	jmp    801172 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801153:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801156:	8d 50 01             	lea    0x1(%eax),%edx
  801159:	89 55 fc             	mov    %edx,-0x4(%ebp)
  80115c:	89 c2                	mov    %eax,%edx
  80115e:	8b 45 10             	mov    0x10(%ebp),%eax
  801161:	01 c2                	add    %eax,%edx
  801163:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801166:	8b 45 0c             	mov    0xc(%ebp),%eax
  801169:	01 c8                	add    %ecx,%eax
  80116b:	8a 00                	mov    (%eax),%al
  80116d:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  80116f:	ff 45 f8             	incl   -0x8(%ebp)
  801172:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801175:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801178:	7c d9                	jl     801153 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  80117a:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80117d:	8b 45 10             	mov    0x10(%ebp),%eax
  801180:	01 d0                	add    %edx,%eax
  801182:	c6 00 00             	movb   $0x0,(%eax)
}
  801185:	90                   	nop
  801186:	c9                   	leave  
  801187:	c3                   	ret    

00801188 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801188:	55                   	push   %ebp
  801189:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  80118b:	8b 45 14             	mov    0x14(%ebp),%eax
  80118e:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801194:	8b 45 14             	mov    0x14(%ebp),%eax
  801197:	8b 00                	mov    (%eax),%eax
  801199:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8011a0:	8b 45 10             	mov    0x10(%ebp),%eax
  8011a3:	01 d0                	add    %edx,%eax
  8011a5:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8011ab:	eb 0c                	jmp    8011b9 <strsplit+0x31>
			*string++ = 0;
  8011ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8011b0:	8d 50 01             	lea    0x1(%eax),%edx
  8011b3:	89 55 08             	mov    %edx,0x8(%ebp)
  8011b6:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8011b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8011bc:	8a 00                	mov    (%eax),%al
  8011be:	84 c0                	test   %al,%al
  8011c0:	74 18                	je     8011da <strsplit+0x52>
  8011c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8011c5:	8a 00                	mov    (%eax),%al
  8011c7:	0f be c0             	movsbl %al,%eax
  8011ca:	50                   	push   %eax
  8011cb:	ff 75 0c             	pushl  0xc(%ebp)
  8011ce:	e8 83 fa ff ff       	call   800c56 <strchr>
  8011d3:	83 c4 08             	add    $0x8,%esp
  8011d6:	85 c0                	test   %eax,%eax
  8011d8:	75 d3                	jne    8011ad <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  8011da:	8b 45 08             	mov    0x8(%ebp),%eax
  8011dd:	8a 00                	mov    (%eax),%al
  8011df:	84 c0                	test   %al,%al
  8011e1:	74 5a                	je     80123d <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  8011e3:	8b 45 14             	mov    0x14(%ebp),%eax
  8011e6:	8b 00                	mov    (%eax),%eax
  8011e8:	83 f8 0f             	cmp    $0xf,%eax
  8011eb:	75 07                	jne    8011f4 <strsplit+0x6c>
		{
			return 0;
  8011ed:	b8 00 00 00 00       	mov    $0x0,%eax
  8011f2:	eb 66                	jmp    80125a <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  8011f4:	8b 45 14             	mov    0x14(%ebp),%eax
  8011f7:	8b 00                	mov    (%eax),%eax
  8011f9:	8d 48 01             	lea    0x1(%eax),%ecx
  8011fc:	8b 55 14             	mov    0x14(%ebp),%edx
  8011ff:	89 0a                	mov    %ecx,(%edx)
  801201:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801208:	8b 45 10             	mov    0x10(%ebp),%eax
  80120b:	01 c2                	add    %eax,%edx
  80120d:	8b 45 08             	mov    0x8(%ebp),%eax
  801210:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801212:	eb 03                	jmp    801217 <strsplit+0x8f>
			string++;
  801214:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801217:	8b 45 08             	mov    0x8(%ebp),%eax
  80121a:	8a 00                	mov    (%eax),%al
  80121c:	84 c0                	test   %al,%al
  80121e:	74 8b                	je     8011ab <strsplit+0x23>
  801220:	8b 45 08             	mov    0x8(%ebp),%eax
  801223:	8a 00                	mov    (%eax),%al
  801225:	0f be c0             	movsbl %al,%eax
  801228:	50                   	push   %eax
  801229:	ff 75 0c             	pushl  0xc(%ebp)
  80122c:	e8 25 fa ff ff       	call   800c56 <strchr>
  801231:	83 c4 08             	add    $0x8,%esp
  801234:	85 c0                	test   %eax,%eax
  801236:	74 dc                	je     801214 <strsplit+0x8c>
			string++;
	}
  801238:	e9 6e ff ff ff       	jmp    8011ab <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  80123d:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  80123e:	8b 45 14             	mov    0x14(%ebp),%eax
  801241:	8b 00                	mov    (%eax),%eax
  801243:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80124a:	8b 45 10             	mov    0x10(%ebp),%eax
  80124d:	01 d0                	add    %edx,%eax
  80124f:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801255:	b8 01 00 00 00       	mov    $0x1,%eax
}
  80125a:	c9                   	leave  
  80125b:	c3                   	ret    

0080125c <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  80125c:	55                   	push   %ebp
  80125d:	89 e5                	mov    %esp,%ebp
  80125f:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801262:	8b 45 08             	mov    0x8(%ebp),%eax
  801265:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801268:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80126f:	eb 4a                	jmp    8012bb <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801271:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801274:	8b 45 08             	mov    0x8(%ebp),%eax
  801277:	01 c2                	add    %eax,%edx
  801279:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80127c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80127f:	01 c8                	add    %ecx,%eax
  801281:	8a 00                	mov    (%eax),%al
  801283:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801285:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801288:	8b 45 0c             	mov    0xc(%ebp),%eax
  80128b:	01 d0                	add    %edx,%eax
  80128d:	8a 00                	mov    (%eax),%al
  80128f:	3c 40                	cmp    $0x40,%al
  801291:	7e 25                	jle    8012b8 <str2lower+0x5c>
  801293:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801296:	8b 45 0c             	mov    0xc(%ebp),%eax
  801299:	01 d0                	add    %edx,%eax
  80129b:	8a 00                	mov    (%eax),%al
  80129d:	3c 5a                	cmp    $0x5a,%al
  80129f:	7f 17                	jg     8012b8 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8012a1:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8012a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8012a7:	01 d0                	add    %edx,%eax
  8012a9:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8012ac:	8b 55 08             	mov    0x8(%ebp),%edx
  8012af:	01 ca                	add    %ecx,%edx
  8012b1:	8a 12                	mov    (%edx),%dl
  8012b3:	83 c2 20             	add    $0x20,%edx
  8012b6:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8012b8:	ff 45 fc             	incl   -0x4(%ebp)
  8012bb:	ff 75 0c             	pushl  0xc(%ebp)
  8012be:	e8 01 f8 ff ff       	call   800ac4 <strlen>
  8012c3:	83 c4 04             	add    $0x4,%esp
  8012c6:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8012c9:	7f a6                	jg     801271 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  8012cb:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8012ce:	c9                   	leave  
  8012cf:	c3                   	ret    

008012d0 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8012d0:	55                   	push   %ebp
  8012d1:	89 e5                	mov    %esp,%ebp
  8012d3:	57                   	push   %edi
  8012d4:	56                   	push   %esi
  8012d5:	53                   	push   %ebx
  8012d6:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8012d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8012dc:	8b 55 0c             	mov    0xc(%ebp),%edx
  8012df:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8012e2:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8012e5:	8b 7d 18             	mov    0x18(%ebp),%edi
  8012e8:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8012eb:	cd 30                	int    $0x30
  8012ed:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8012f0:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8012f3:	83 c4 10             	add    $0x10,%esp
  8012f6:	5b                   	pop    %ebx
  8012f7:	5e                   	pop    %esi
  8012f8:	5f                   	pop    %edi
  8012f9:	5d                   	pop    %ebp
  8012fa:	c3                   	ret    

008012fb <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  8012fb:	55                   	push   %ebp
  8012fc:	89 e5                	mov    %esp,%ebp
  8012fe:	83 ec 04             	sub    $0x4,%esp
  801301:	8b 45 10             	mov    0x10(%ebp),%eax
  801304:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801307:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80130a:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80130e:	8b 45 08             	mov    0x8(%ebp),%eax
  801311:	6a 00                	push   $0x0
  801313:	51                   	push   %ecx
  801314:	52                   	push   %edx
  801315:	ff 75 0c             	pushl  0xc(%ebp)
  801318:	50                   	push   %eax
  801319:	6a 00                	push   $0x0
  80131b:	e8 b0 ff ff ff       	call   8012d0 <syscall>
  801320:	83 c4 18             	add    $0x18,%esp
}
  801323:	90                   	nop
  801324:	c9                   	leave  
  801325:	c3                   	ret    

00801326 <sys_cgetc>:

int
sys_cgetc(void)
{
  801326:	55                   	push   %ebp
  801327:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801329:	6a 00                	push   $0x0
  80132b:	6a 00                	push   $0x0
  80132d:	6a 00                	push   $0x0
  80132f:	6a 00                	push   $0x0
  801331:	6a 00                	push   $0x0
  801333:	6a 02                	push   $0x2
  801335:	e8 96 ff ff ff       	call   8012d0 <syscall>
  80133a:	83 c4 18             	add    $0x18,%esp
}
  80133d:	c9                   	leave  
  80133e:	c3                   	ret    

0080133f <sys_lock_cons>:

void sys_lock_cons(void)
{
  80133f:	55                   	push   %ebp
  801340:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801342:	6a 00                	push   $0x0
  801344:	6a 00                	push   $0x0
  801346:	6a 00                	push   $0x0
  801348:	6a 00                	push   $0x0
  80134a:	6a 00                	push   $0x0
  80134c:	6a 03                	push   $0x3
  80134e:	e8 7d ff ff ff       	call   8012d0 <syscall>
  801353:	83 c4 18             	add    $0x18,%esp
}
  801356:	90                   	nop
  801357:	c9                   	leave  
  801358:	c3                   	ret    

00801359 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801359:	55                   	push   %ebp
  80135a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  80135c:	6a 00                	push   $0x0
  80135e:	6a 00                	push   $0x0
  801360:	6a 00                	push   $0x0
  801362:	6a 00                	push   $0x0
  801364:	6a 00                	push   $0x0
  801366:	6a 04                	push   $0x4
  801368:	e8 63 ff ff ff       	call   8012d0 <syscall>
  80136d:	83 c4 18             	add    $0x18,%esp
}
  801370:	90                   	nop
  801371:	c9                   	leave  
  801372:	c3                   	ret    

00801373 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801373:	55                   	push   %ebp
  801374:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801376:	8b 55 0c             	mov    0xc(%ebp),%edx
  801379:	8b 45 08             	mov    0x8(%ebp),%eax
  80137c:	6a 00                	push   $0x0
  80137e:	6a 00                	push   $0x0
  801380:	6a 00                	push   $0x0
  801382:	52                   	push   %edx
  801383:	50                   	push   %eax
  801384:	6a 08                	push   $0x8
  801386:	e8 45 ff ff ff       	call   8012d0 <syscall>
  80138b:	83 c4 18             	add    $0x18,%esp
}
  80138e:	c9                   	leave  
  80138f:	c3                   	ret    

00801390 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801390:	55                   	push   %ebp
  801391:	89 e5                	mov    %esp,%ebp
  801393:	56                   	push   %esi
  801394:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801395:	8b 75 18             	mov    0x18(%ebp),%esi
  801398:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80139b:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80139e:	8b 55 0c             	mov    0xc(%ebp),%edx
  8013a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8013a4:	56                   	push   %esi
  8013a5:	53                   	push   %ebx
  8013a6:	51                   	push   %ecx
  8013a7:	52                   	push   %edx
  8013a8:	50                   	push   %eax
  8013a9:	6a 09                	push   $0x9
  8013ab:	e8 20 ff ff ff       	call   8012d0 <syscall>
  8013b0:	83 c4 18             	add    $0x18,%esp
}
  8013b3:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8013b6:	5b                   	pop    %ebx
  8013b7:	5e                   	pop    %esi
  8013b8:	5d                   	pop    %ebp
  8013b9:	c3                   	ret    

008013ba <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8013ba:	55                   	push   %ebp
  8013bb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8013bd:	6a 00                	push   $0x0
  8013bf:	6a 00                	push   $0x0
  8013c1:	6a 00                	push   $0x0
  8013c3:	6a 00                	push   $0x0
  8013c5:	ff 75 08             	pushl  0x8(%ebp)
  8013c8:	6a 0a                	push   $0xa
  8013ca:	e8 01 ff ff ff       	call   8012d0 <syscall>
  8013cf:	83 c4 18             	add    $0x18,%esp
}
  8013d2:	c9                   	leave  
  8013d3:	c3                   	ret    

008013d4 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8013d4:	55                   	push   %ebp
  8013d5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8013d7:	6a 00                	push   $0x0
  8013d9:	6a 00                	push   $0x0
  8013db:	6a 00                	push   $0x0
  8013dd:	ff 75 0c             	pushl  0xc(%ebp)
  8013e0:	ff 75 08             	pushl  0x8(%ebp)
  8013e3:	6a 0b                	push   $0xb
  8013e5:	e8 e6 fe ff ff       	call   8012d0 <syscall>
  8013ea:	83 c4 18             	add    $0x18,%esp
}
  8013ed:	c9                   	leave  
  8013ee:	c3                   	ret    

008013ef <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8013ef:	55                   	push   %ebp
  8013f0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8013f2:	6a 00                	push   $0x0
  8013f4:	6a 00                	push   $0x0
  8013f6:	6a 00                	push   $0x0
  8013f8:	6a 00                	push   $0x0
  8013fa:	6a 00                	push   $0x0
  8013fc:	6a 0c                	push   $0xc
  8013fe:	e8 cd fe ff ff       	call   8012d0 <syscall>
  801403:	83 c4 18             	add    $0x18,%esp
}
  801406:	c9                   	leave  
  801407:	c3                   	ret    

00801408 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801408:	55                   	push   %ebp
  801409:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  80140b:	6a 00                	push   $0x0
  80140d:	6a 00                	push   $0x0
  80140f:	6a 00                	push   $0x0
  801411:	6a 00                	push   $0x0
  801413:	6a 00                	push   $0x0
  801415:	6a 0d                	push   $0xd
  801417:	e8 b4 fe ff ff       	call   8012d0 <syscall>
  80141c:	83 c4 18             	add    $0x18,%esp
}
  80141f:	c9                   	leave  
  801420:	c3                   	ret    

00801421 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801421:	55                   	push   %ebp
  801422:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801424:	6a 00                	push   $0x0
  801426:	6a 00                	push   $0x0
  801428:	6a 00                	push   $0x0
  80142a:	6a 00                	push   $0x0
  80142c:	6a 00                	push   $0x0
  80142e:	6a 0e                	push   $0xe
  801430:	e8 9b fe ff ff       	call   8012d0 <syscall>
  801435:	83 c4 18             	add    $0x18,%esp
}
  801438:	c9                   	leave  
  801439:	c3                   	ret    

0080143a <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  80143a:	55                   	push   %ebp
  80143b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  80143d:	6a 00                	push   $0x0
  80143f:	6a 00                	push   $0x0
  801441:	6a 00                	push   $0x0
  801443:	6a 00                	push   $0x0
  801445:	6a 00                	push   $0x0
  801447:	6a 0f                	push   $0xf
  801449:	e8 82 fe ff ff       	call   8012d0 <syscall>
  80144e:	83 c4 18             	add    $0x18,%esp
}
  801451:	c9                   	leave  
  801452:	c3                   	ret    

00801453 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801453:	55                   	push   %ebp
  801454:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801456:	6a 00                	push   $0x0
  801458:	6a 00                	push   $0x0
  80145a:	6a 00                	push   $0x0
  80145c:	6a 00                	push   $0x0
  80145e:	ff 75 08             	pushl  0x8(%ebp)
  801461:	6a 10                	push   $0x10
  801463:	e8 68 fe ff ff       	call   8012d0 <syscall>
  801468:	83 c4 18             	add    $0x18,%esp
}
  80146b:	c9                   	leave  
  80146c:	c3                   	ret    

0080146d <sys_scarce_memory>:

void sys_scarce_memory()
{
  80146d:	55                   	push   %ebp
  80146e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801470:	6a 00                	push   $0x0
  801472:	6a 00                	push   $0x0
  801474:	6a 00                	push   $0x0
  801476:	6a 00                	push   $0x0
  801478:	6a 00                	push   $0x0
  80147a:	6a 11                	push   $0x11
  80147c:	e8 4f fe ff ff       	call   8012d0 <syscall>
  801481:	83 c4 18             	add    $0x18,%esp
}
  801484:	90                   	nop
  801485:	c9                   	leave  
  801486:	c3                   	ret    

00801487 <sys_cputc>:

void
sys_cputc(const char c)
{
  801487:	55                   	push   %ebp
  801488:	89 e5                	mov    %esp,%ebp
  80148a:	83 ec 04             	sub    $0x4,%esp
  80148d:	8b 45 08             	mov    0x8(%ebp),%eax
  801490:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801493:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801497:	6a 00                	push   $0x0
  801499:	6a 00                	push   $0x0
  80149b:	6a 00                	push   $0x0
  80149d:	6a 00                	push   $0x0
  80149f:	50                   	push   %eax
  8014a0:	6a 01                	push   $0x1
  8014a2:	e8 29 fe ff ff       	call   8012d0 <syscall>
  8014a7:	83 c4 18             	add    $0x18,%esp
}
  8014aa:	90                   	nop
  8014ab:	c9                   	leave  
  8014ac:	c3                   	ret    

008014ad <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8014ad:	55                   	push   %ebp
  8014ae:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8014b0:	6a 00                	push   $0x0
  8014b2:	6a 00                	push   $0x0
  8014b4:	6a 00                	push   $0x0
  8014b6:	6a 00                	push   $0x0
  8014b8:	6a 00                	push   $0x0
  8014ba:	6a 14                	push   $0x14
  8014bc:	e8 0f fe ff ff       	call   8012d0 <syscall>
  8014c1:	83 c4 18             	add    $0x18,%esp
}
  8014c4:	90                   	nop
  8014c5:	c9                   	leave  
  8014c6:	c3                   	ret    

008014c7 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8014c7:	55                   	push   %ebp
  8014c8:	89 e5                	mov    %esp,%ebp
  8014ca:	83 ec 04             	sub    $0x4,%esp
  8014cd:	8b 45 10             	mov    0x10(%ebp),%eax
  8014d0:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8014d3:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8014d6:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8014da:	8b 45 08             	mov    0x8(%ebp),%eax
  8014dd:	6a 00                	push   $0x0
  8014df:	51                   	push   %ecx
  8014e0:	52                   	push   %edx
  8014e1:	ff 75 0c             	pushl  0xc(%ebp)
  8014e4:	50                   	push   %eax
  8014e5:	6a 15                	push   $0x15
  8014e7:	e8 e4 fd ff ff       	call   8012d0 <syscall>
  8014ec:	83 c4 18             	add    $0x18,%esp
}
  8014ef:	c9                   	leave  
  8014f0:	c3                   	ret    

008014f1 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8014f1:	55                   	push   %ebp
  8014f2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8014f4:	8b 55 10             	mov    0x10(%ebp),%edx
  8014f7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014fa:	6a 00                	push   $0x0
  8014fc:	6a 00                	push   $0x0
  8014fe:	52                   	push   %edx
  8014ff:	50                   	push   %eax
  801500:	ff 75 08             	pushl  0x8(%ebp)
  801503:	6a 16                	push   $0x16
  801505:	e8 c6 fd ff ff       	call   8012d0 <syscall>
  80150a:	83 c4 18             	add    $0x18,%esp
}
  80150d:	c9                   	leave  
  80150e:	c3                   	ret    

0080150f <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  80150f:	55                   	push   %ebp
  801510:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801512:	8b 55 0c             	mov    0xc(%ebp),%edx
  801515:	8b 45 08             	mov    0x8(%ebp),%eax
  801518:	6a 00                	push   $0x0
  80151a:	6a 00                	push   $0x0
  80151c:	6a 00                	push   $0x0
  80151e:	52                   	push   %edx
  80151f:	50                   	push   %eax
  801520:	6a 17                	push   $0x17
  801522:	e8 a9 fd ff ff       	call   8012d0 <syscall>
  801527:	83 c4 18             	add    $0x18,%esp
}
  80152a:	c9                   	leave  
  80152b:	c3                   	ret    

0080152c <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  80152c:	55                   	push   %ebp
  80152d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80152f:	8b 55 0c             	mov    0xc(%ebp),%edx
  801532:	8b 45 08             	mov    0x8(%ebp),%eax
  801535:	6a 00                	push   $0x0
  801537:	6a 00                	push   $0x0
  801539:	6a 00                	push   $0x0
  80153b:	52                   	push   %edx
  80153c:	50                   	push   %eax
  80153d:	6a 18                	push   $0x18
  80153f:	e8 8c fd ff ff       	call   8012d0 <syscall>
  801544:	83 c4 18             	add    $0x18,%esp
}
  801547:	c9                   	leave  
  801548:	c3                   	ret    

00801549 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801549:	55                   	push   %ebp
  80154a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  80154c:	8b 45 08             	mov    0x8(%ebp),%eax
  80154f:	6a 00                	push   $0x0
  801551:	ff 75 14             	pushl  0x14(%ebp)
  801554:	ff 75 10             	pushl  0x10(%ebp)
  801557:	ff 75 0c             	pushl  0xc(%ebp)
  80155a:	50                   	push   %eax
  80155b:	6a 19                	push   $0x19
  80155d:	e8 6e fd ff ff       	call   8012d0 <syscall>
  801562:	83 c4 18             	add    $0x18,%esp
}
  801565:	c9                   	leave  
  801566:	c3                   	ret    

00801567 <sys_run_env>:

void sys_run_env(int32 envId)
{
  801567:	55                   	push   %ebp
  801568:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  80156a:	8b 45 08             	mov    0x8(%ebp),%eax
  80156d:	6a 00                	push   $0x0
  80156f:	6a 00                	push   $0x0
  801571:	6a 00                	push   $0x0
  801573:	6a 00                	push   $0x0
  801575:	50                   	push   %eax
  801576:	6a 1a                	push   $0x1a
  801578:	e8 53 fd ff ff       	call   8012d0 <syscall>
  80157d:	83 c4 18             	add    $0x18,%esp
}
  801580:	90                   	nop
  801581:	c9                   	leave  
  801582:	c3                   	ret    

00801583 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801583:	55                   	push   %ebp
  801584:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801586:	8b 45 08             	mov    0x8(%ebp),%eax
  801589:	6a 00                	push   $0x0
  80158b:	6a 00                	push   $0x0
  80158d:	6a 00                	push   $0x0
  80158f:	6a 00                	push   $0x0
  801591:	50                   	push   %eax
  801592:	6a 1b                	push   $0x1b
  801594:	e8 37 fd ff ff       	call   8012d0 <syscall>
  801599:	83 c4 18             	add    $0x18,%esp
}
  80159c:	c9                   	leave  
  80159d:	c3                   	ret    

0080159e <sys_getenvid>:

int32 sys_getenvid(void)
{
  80159e:	55                   	push   %ebp
  80159f:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8015a1:	6a 00                	push   $0x0
  8015a3:	6a 00                	push   $0x0
  8015a5:	6a 00                	push   $0x0
  8015a7:	6a 00                	push   $0x0
  8015a9:	6a 00                	push   $0x0
  8015ab:	6a 05                	push   $0x5
  8015ad:	e8 1e fd ff ff       	call   8012d0 <syscall>
  8015b2:	83 c4 18             	add    $0x18,%esp
}
  8015b5:	c9                   	leave  
  8015b6:	c3                   	ret    

008015b7 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8015b7:	55                   	push   %ebp
  8015b8:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8015ba:	6a 00                	push   $0x0
  8015bc:	6a 00                	push   $0x0
  8015be:	6a 00                	push   $0x0
  8015c0:	6a 00                	push   $0x0
  8015c2:	6a 00                	push   $0x0
  8015c4:	6a 06                	push   $0x6
  8015c6:	e8 05 fd ff ff       	call   8012d0 <syscall>
  8015cb:	83 c4 18             	add    $0x18,%esp
}
  8015ce:	c9                   	leave  
  8015cf:	c3                   	ret    

008015d0 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8015d0:	55                   	push   %ebp
  8015d1:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8015d3:	6a 00                	push   $0x0
  8015d5:	6a 00                	push   $0x0
  8015d7:	6a 00                	push   $0x0
  8015d9:	6a 00                	push   $0x0
  8015db:	6a 00                	push   $0x0
  8015dd:	6a 07                	push   $0x7
  8015df:	e8 ec fc ff ff       	call   8012d0 <syscall>
  8015e4:	83 c4 18             	add    $0x18,%esp
}
  8015e7:	c9                   	leave  
  8015e8:	c3                   	ret    

008015e9 <sys_exit_env>:


void sys_exit_env(void)
{
  8015e9:	55                   	push   %ebp
  8015ea:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8015ec:	6a 00                	push   $0x0
  8015ee:	6a 00                	push   $0x0
  8015f0:	6a 00                	push   $0x0
  8015f2:	6a 00                	push   $0x0
  8015f4:	6a 00                	push   $0x0
  8015f6:	6a 1c                	push   $0x1c
  8015f8:	e8 d3 fc ff ff       	call   8012d0 <syscall>
  8015fd:	83 c4 18             	add    $0x18,%esp
}
  801600:	90                   	nop
  801601:	c9                   	leave  
  801602:	c3                   	ret    

00801603 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  801603:	55                   	push   %ebp
  801604:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801606:	6a 00                	push   $0x0
  801608:	6a 00                	push   $0x0
  80160a:	ff 75 10             	pushl  0x10(%ebp)
  80160d:	ff 75 0c             	pushl  0xc(%ebp)
  801610:	ff 75 08             	pushl  0x8(%ebp)
  801613:	6a 13                	push   $0x13
  801615:	e8 b6 fc ff ff       	call   8012d0 <syscall>
  80161a:	83 c4 18             	add    $0x18,%esp
	return ;
  80161d:	90                   	nop
}
  80161e:	c9                   	leave  
  80161f:	c3                   	ret    

00801620 <sys_rcr2>:
uint32 sys_rcr2()
{
  801620:	55                   	push   %ebp
  801621:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801623:	6a 00                	push   $0x0
  801625:	6a 00                	push   $0x0
  801627:	6a 00                	push   $0x0
  801629:	6a 00                	push   $0x0
  80162b:	6a 00                	push   $0x0
  80162d:	6a 1e                	push   $0x1e
  80162f:	e8 9c fc ff ff       	call   8012d0 <syscall>
  801634:	83 c4 18             	add    $0x18,%esp
}
  801637:	c9                   	leave  
  801638:	c3                   	ret    

00801639 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801639:	55                   	push   %ebp
  80163a:	89 e5                	mov    %esp,%ebp
  80163c:	83 ec 04             	sub    $0x4,%esp
  80163f:	8b 45 08             	mov    0x8(%ebp),%eax
  801642:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801645:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801649:	6a 00                	push   $0x0
  80164b:	6a 00                	push   $0x0
  80164d:	6a 00                	push   $0x0
  80164f:	6a 00                	push   $0x0
  801651:	50                   	push   %eax
  801652:	6a 1f                	push   $0x1f
  801654:	e8 77 fc ff ff       	call   8012d0 <syscall>
  801659:	83 c4 18             	add    $0x18,%esp
	return ;
  80165c:	90                   	nop
}
  80165d:	c9                   	leave  
  80165e:	c3                   	ret    

0080165f <rsttst>:
void rsttst()
{
  80165f:	55                   	push   %ebp
  801660:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801662:	6a 00                	push   $0x0
  801664:	6a 00                	push   $0x0
  801666:	6a 00                	push   $0x0
  801668:	6a 00                	push   $0x0
  80166a:	6a 00                	push   $0x0
  80166c:	6a 21                	push   $0x21
  80166e:	e8 5d fc ff ff       	call   8012d0 <syscall>
  801673:	83 c4 18             	add    $0x18,%esp
	return ;
  801676:	90                   	nop
}
  801677:	c9                   	leave  
  801678:	c3                   	ret    

00801679 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801679:	55                   	push   %ebp
  80167a:	89 e5                	mov    %esp,%ebp
  80167c:	83 ec 04             	sub    $0x4,%esp
  80167f:	8b 45 14             	mov    0x14(%ebp),%eax
  801682:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801685:	8b 55 18             	mov    0x18(%ebp),%edx
  801688:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80168c:	52                   	push   %edx
  80168d:	50                   	push   %eax
  80168e:	ff 75 10             	pushl  0x10(%ebp)
  801691:	ff 75 0c             	pushl  0xc(%ebp)
  801694:	ff 75 08             	pushl  0x8(%ebp)
  801697:	6a 20                	push   $0x20
  801699:	e8 32 fc ff ff       	call   8012d0 <syscall>
  80169e:	83 c4 18             	add    $0x18,%esp
	return ;
  8016a1:	90                   	nop
}
  8016a2:	c9                   	leave  
  8016a3:	c3                   	ret    

008016a4 <chktst>:
void chktst(uint32 n)
{
  8016a4:	55                   	push   %ebp
  8016a5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8016a7:	6a 00                	push   $0x0
  8016a9:	6a 00                	push   $0x0
  8016ab:	6a 00                	push   $0x0
  8016ad:	6a 00                	push   $0x0
  8016af:	ff 75 08             	pushl  0x8(%ebp)
  8016b2:	6a 22                	push   $0x22
  8016b4:	e8 17 fc ff ff       	call   8012d0 <syscall>
  8016b9:	83 c4 18             	add    $0x18,%esp
	return ;
  8016bc:	90                   	nop
}
  8016bd:	c9                   	leave  
  8016be:	c3                   	ret    

008016bf <inctst>:

void inctst()
{
  8016bf:	55                   	push   %ebp
  8016c0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  8016c2:	6a 00                	push   $0x0
  8016c4:	6a 00                	push   $0x0
  8016c6:	6a 00                	push   $0x0
  8016c8:	6a 00                	push   $0x0
  8016ca:	6a 00                	push   $0x0
  8016cc:	6a 23                	push   $0x23
  8016ce:	e8 fd fb ff ff       	call   8012d0 <syscall>
  8016d3:	83 c4 18             	add    $0x18,%esp
	return ;
  8016d6:	90                   	nop
}
  8016d7:	c9                   	leave  
  8016d8:	c3                   	ret    

008016d9 <gettst>:
uint32 gettst()
{
  8016d9:	55                   	push   %ebp
  8016da:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  8016dc:	6a 00                	push   $0x0
  8016de:	6a 00                	push   $0x0
  8016e0:	6a 00                	push   $0x0
  8016e2:	6a 00                	push   $0x0
  8016e4:	6a 00                	push   $0x0
  8016e6:	6a 24                	push   $0x24
  8016e8:	e8 e3 fb ff ff       	call   8012d0 <syscall>
  8016ed:	83 c4 18             	add    $0x18,%esp
}
  8016f0:	c9                   	leave  
  8016f1:	c3                   	ret    

008016f2 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  8016f2:	55                   	push   %ebp
  8016f3:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  8016f5:	6a 00                	push   $0x0
  8016f7:	6a 00                	push   $0x0
  8016f9:	6a 00                	push   $0x0
  8016fb:	6a 00                	push   $0x0
  8016fd:	6a 00                	push   $0x0
  8016ff:	6a 25                	push   $0x25
  801701:	e8 ca fb ff ff       	call   8012d0 <syscall>
  801706:	83 c4 18             	add    $0x18,%esp
  801709:	a3 b8 30 98 00       	mov    %eax,0x9830b8
	return uheapPlaceStrategy ;
  80170e:	a1 b8 30 98 00       	mov    0x9830b8,%eax
}
  801713:	c9                   	leave  
  801714:	c3                   	ret    

00801715 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801715:	55                   	push   %ebp
  801716:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801718:	8b 45 08             	mov    0x8(%ebp),%eax
  80171b:	a3 b8 30 98 00       	mov    %eax,0x9830b8
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  801720:	6a 00                	push   $0x0
  801722:	6a 00                	push   $0x0
  801724:	6a 00                	push   $0x0
  801726:	6a 00                	push   $0x0
  801728:	ff 75 08             	pushl  0x8(%ebp)
  80172b:	6a 26                	push   $0x26
  80172d:	e8 9e fb ff ff       	call   8012d0 <syscall>
  801732:	83 c4 18             	add    $0x18,%esp
	return ;
  801735:	90                   	nop
}
  801736:	c9                   	leave  
  801737:	c3                   	ret    

00801738 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801738:	55                   	push   %ebp
  801739:	89 e5                	mov    %esp,%ebp
  80173b:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  80173c:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80173f:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801742:	8b 55 0c             	mov    0xc(%ebp),%edx
  801745:	8b 45 08             	mov    0x8(%ebp),%eax
  801748:	6a 00                	push   $0x0
  80174a:	53                   	push   %ebx
  80174b:	51                   	push   %ecx
  80174c:	52                   	push   %edx
  80174d:	50                   	push   %eax
  80174e:	6a 27                	push   $0x27
  801750:	e8 7b fb ff ff       	call   8012d0 <syscall>
  801755:	83 c4 18             	add    $0x18,%esp
}
  801758:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80175b:	c9                   	leave  
  80175c:	c3                   	ret    

0080175d <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  80175d:	55                   	push   %ebp
  80175e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801760:	8b 55 0c             	mov    0xc(%ebp),%edx
  801763:	8b 45 08             	mov    0x8(%ebp),%eax
  801766:	6a 00                	push   $0x0
  801768:	6a 00                	push   $0x0
  80176a:	6a 00                	push   $0x0
  80176c:	52                   	push   %edx
  80176d:	50                   	push   %eax
  80176e:	6a 28                	push   $0x28
  801770:	e8 5b fb ff ff       	call   8012d0 <syscall>
  801775:	83 c4 18             	add    $0x18,%esp
}
  801778:	c9                   	leave  
  801779:	c3                   	ret    

0080177a <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  80177a:	55                   	push   %ebp
  80177b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  80177d:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801780:	8b 55 0c             	mov    0xc(%ebp),%edx
  801783:	8b 45 08             	mov    0x8(%ebp),%eax
  801786:	6a 00                	push   $0x0
  801788:	51                   	push   %ecx
  801789:	ff 75 10             	pushl  0x10(%ebp)
  80178c:	52                   	push   %edx
  80178d:	50                   	push   %eax
  80178e:	6a 29                	push   $0x29
  801790:	e8 3b fb ff ff       	call   8012d0 <syscall>
  801795:	83 c4 18             	add    $0x18,%esp
}
  801798:	c9                   	leave  
  801799:	c3                   	ret    

0080179a <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  80179a:	55                   	push   %ebp
  80179b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  80179d:	6a 00                	push   $0x0
  80179f:	6a 00                	push   $0x0
  8017a1:	ff 75 10             	pushl  0x10(%ebp)
  8017a4:	ff 75 0c             	pushl  0xc(%ebp)
  8017a7:	ff 75 08             	pushl  0x8(%ebp)
  8017aa:	6a 12                	push   $0x12
  8017ac:	e8 1f fb ff ff       	call   8012d0 <syscall>
  8017b1:	83 c4 18             	add    $0x18,%esp
	return ;
  8017b4:	90                   	nop
}
  8017b5:	c9                   	leave  
  8017b6:	c3                   	ret    

008017b7 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  8017b7:	55                   	push   %ebp
  8017b8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  8017ba:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8017c0:	6a 00                	push   $0x0
  8017c2:	6a 00                	push   $0x0
  8017c4:	6a 00                	push   $0x0
  8017c6:	52                   	push   %edx
  8017c7:	50                   	push   %eax
  8017c8:	6a 2a                	push   $0x2a
  8017ca:	e8 01 fb ff ff       	call   8012d0 <syscall>
  8017cf:	83 c4 18             	add    $0x18,%esp
	return;
  8017d2:	90                   	nop
}
  8017d3:	c9                   	leave  
  8017d4:	c3                   	ret    

008017d5 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  8017d5:	55                   	push   %ebp
  8017d6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  8017d8:	6a 00                	push   $0x0
  8017da:	6a 00                	push   $0x0
  8017dc:	6a 00                	push   $0x0
  8017de:	6a 00                	push   $0x0
  8017e0:	6a 00                	push   $0x0
  8017e2:	6a 2b                	push   $0x2b
  8017e4:	e8 e7 fa ff ff       	call   8012d0 <syscall>
  8017e9:	83 c4 18             	add    $0x18,%esp
}
  8017ec:	c9                   	leave  
  8017ed:	c3                   	ret    

008017ee <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  8017ee:	55                   	push   %ebp
  8017ef:	89 e5                	mov    %esp,%ebp
  8017f1:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  8017f4:	83 ec 04             	sub    $0x4,%esp
  8017f7:	68 a8 22 80 00       	push   $0x8022a8
  8017fc:	68 0a 01 00 00       	push   $0x10a
  801801:	68 b8 22 80 00       	push   $0x8022b8
  801806:	e8 38 00 00 00       	call   801843 <_panic>

0080180b <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  80180b:	55                   	push   %ebp
  80180c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  80180e:	6a 00                	push   $0x0
  801810:	6a 00                	push   $0x0
  801812:	6a 00                	push   $0x0
  801814:	ff 75 0c             	pushl  0xc(%ebp)
  801817:	ff 75 08             	pushl  0x8(%ebp)
  80181a:	6a 33                	push   $0x33
  80181c:	e8 af fa ff ff       	call   8012d0 <syscall>
  801821:	83 c4 18             	add    $0x18,%esp
	return;
  801824:	90                   	nop
}
  801825:	c9                   	leave  
  801826:	c3                   	ret    

00801827 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801827:	55                   	push   %ebp
  801828:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  80182a:	6a 00                	push   $0x0
  80182c:	6a 00                	push   $0x0
  80182e:	6a 00                	push   $0x0
  801830:	ff 75 0c             	pushl  0xc(%ebp)
  801833:	ff 75 08             	pushl  0x8(%ebp)
  801836:	6a 34                	push   $0x34
  801838:	e8 93 fa ff ff       	call   8012d0 <syscall>
  80183d:	83 c4 18             	add    $0x18,%esp
	return ;
  801840:	90                   	nop
}
  801841:	c9                   	leave  
  801842:	c3                   	ret    

00801843 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  801843:	55                   	push   %ebp
  801844:	89 e5                	mov    %esp,%ebp
  801846:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  801849:	8d 45 10             	lea    0x10(%ebp),%eax
  80184c:	83 c0 04             	add    $0x4,%eax
  80184f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  801852:	a1 ac 31 a0 00       	mov    0xa031ac,%eax
  801857:	85 c0                	test   %eax,%eax
  801859:	74 16                	je     801871 <_panic+0x2e>
		cprintf("%s: ", argv0);
  80185b:	a1 ac 31 a0 00       	mov    0xa031ac,%eax
  801860:	83 ec 08             	sub    $0x8,%esp
  801863:	50                   	push   %eax
  801864:	68 c8 22 80 00       	push   $0x8022c8
  801869:	e8 7d eb ff ff       	call   8003eb <cprintf>
  80186e:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  801871:	a1 04 30 80 00       	mov    0x803004,%eax
  801876:	83 ec 0c             	sub    $0xc,%esp
  801879:	ff 75 0c             	pushl  0xc(%ebp)
  80187c:	ff 75 08             	pushl  0x8(%ebp)
  80187f:	50                   	push   %eax
  801880:	68 d0 22 80 00       	push   $0x8022d0
  801885:	6a 74                	push   $0x74
  801887:	e8 8c eb ff ff       	call   800418 <cprintf_colored>
  80188c:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  80188f:	8b 45 10             	mov    0x10(%ebp),%eax
  801892:	83 ec 08             	sub    $0x8,%esp
  801895:	ff 75 f4             	pushl  -0xc(%ebp)
  801898:	50                   	push   %eax
  801899:	e8 de ea ff ff       	call   80037c <vcprintf>
  80189e:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8018a1:	83 ec 08             	sub    $0x8,%esp
  8018a4:	6a 00                	push   $0x0
  8018a6:	68 f8 22 80 00       	push   $0x8022f8
  8018ab:	e8 cc ea ff ff       	call   80037c <vcprintf>
  8018b0:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  8018b3:	e8 45 ea ff ff       	call   8002fd <exit>

	// should not return here
	while (1) ;
  8018b8:	eb fe                	jmp    8018b8 <_panic+0x75>

008018ba <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  8018ba:	55                   	push   %ebp
  8018bb:	89 e5                	mov    %esp,%ebp
  8018bd:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  8018c0:	a1 20 30 80 00       	mov    0x803020,%eax
  8018c5:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8018cb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018ce:	39 c2                	cmp    %eax,%edx
  8018d0:	74 14                	je     8018e6 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  8018d2:	83 ec 04             	sub    $0x4,%esp
  8018d5:	68 fc 22 80 00       	push   $0x8022fc
  8018da:	6a 26                	push   $0x26
  8018dc:	68 48 23 80 00       	push   $0x802348
  8018e1:	e8 5d ff ff ff       	call   801843 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  8018e6:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  8018ed:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8018f4:	e9 c5 00 00 00       	jmp    8019be <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  8018f9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018fc:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801903:	8b 45 08             	mov    0x8(%ebp),%eax
  801906:	01 d0                	add    %edx,%eax
  801908:	8b 00                	mov    (%eax),%eax
  80190a:	85 c0                	test   %eax,%eax
  80190c:	75 08                	jne    801916 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  80190e:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  801911:	e9 a5 00 00 00       	jmp    8019bb <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  801916:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80191d:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  801924:	eb 69                	jmp    80198f <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  801926:	a1 20 30 80 00       	mov    0x803020,%eax
  80192b:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801931:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801934:	89 d0                	mov    %edx,%eax
  801936:	01 c0                	add    %eax,%eax
  801938:	01 d0                	add    %edx,%eax
  80193a:	c1 e0 03             	shl    $0x3,%eax
  80193d:	01 c8                	add    %ecx,%eax
  80193f:	8a 40 04             	mov    0x4(%eax),%al
  801942:	84 c0                	test   %al,%al
  801944:	75 46                	jne    80198c <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801946:	a1 20 30 80 00       	mov    0x803020,%eax
  80194b:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801951:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801954:	89 d0                	mov    %edx,%eax
  801956:	01 c0                	add    %eax,%eax
  801958:	01 d0                	add    %edx,%eax
  80195a:	c1 e0 03             	shl    $0x3,%eax
  80195d:	01 c8                	add    %ecx,%eax
  80195f:	8b 00                	mov    (%eax),%eax
  801961:	89 45 dc             	mov    %eax,-0x24(%ebp)
  801964:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801967:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  80196c:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  80196e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801971:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  801978:	8b 45 08             	mov    0x8(%ebp),%eax
  80197b:	01 c8                	add    %ecx,%eax
  80197d:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80197f:	39 c2                	cmp    %eax,%edx
  801981:	75 09                	jne    80198c <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  801983:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  80198a:	eb 15                	jmp    8019a1 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80198c:	ff 45 e8             	incl   -0x18(%ebp)
  80198f:	a1 20 30 80 00       	mov    0x803020,%eax
  801994:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  80199a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80199d:	39 c2                	cmp    %eax,%edx
  80199f:	77 85                	ja     801926 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  8019a1:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8019a5:	75 14                	jne    8019bb <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  8019a7:	83 ec 04             	sub    $0x4,%esp
  8019aa:	68 54 23 80 00       	push   $0x802354
  8019af:	6a 3a                	push   $0x3a
  8019b1:	68 48 23 80 00       	push   $0x802348
  8019b6:	e8 88 fe ff ff       	call   801843 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  8019bb:	ff 45 f0             	incl   -0x10(%ebp)
  8019be:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8019c1:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8019c4:	0f 8c 2f ff ff ff    	jl     8018f9 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  8019ca:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8019d1:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8019d8:	eb 26                	jmp    801a00 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8019da:	a1 20 30 80 00       	mov    0x803020,%eax
  8019df:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8019e5:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8019e8:	89 d0                	mov    %edx,%eax
  8019ea:	01 c0                	add    %eax,%eax
  8019ec:	01 d0                	add    %edx,%eax
  8019ee:	c1 e0 03             	shl    $0x3,%eax
  8019f1:	01 c8                	add    %ecx,%eax
  8019f3:	8a 40 04             	mov    0x4(%eax),%al
  8019f6:	3c 01                	cmp    $0x1,%al
  8019f8:	75 03                	jne    8019fd <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  8019fa:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8019fd:	ff 45 e0             	incl   -0x20(%ebp)
  801a00:	a1 20 30 80 00       	mov    0x803020,%eax
  801a05:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801a0b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a0e:	39 c2                	cmp    %eax,%edx
  801a10:	77 c8                	ja     8019da <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  801a12:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a15:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  801a18:	74 14                	je     801a2e <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  801a1a:	83 ec 04             	sub    $0x4,%esp
  801a1d:	68 a8 23 80 00       	push   $0x8023a8
  801a22:	6a 44                	push   $0x44
  801a24:	68 48 23 80 00       	push   $0x802348
  801a29:	e8 15 fe ff ff       	call   801843 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  801a2e:	90                   	nop
  801a2f:	c9                   	leave  
  801a30:	c3                   	ret    
  801a31:	66 90                	xchg   %ax,%ax
  801a33:	90                   	nop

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
