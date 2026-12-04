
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
  800041:	e8 74 15 00 00       	call   8015ba <sys_getenvid>
  800046:	89 45 e4             	mov    %eax,-0x1c(%ebp)

	//Sleep on the channel
	char cmd[64] = "__Sleep__";
  800049:	8d 45 a4             	lea    -0x5c(%ebp),%eax
  80004c:	bb da 1c 80 00       	mov    $0x801cda,%ebx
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
  800075:	e8 59 17 00 00       	call   8017d3 <sys_utilities>
  80007a:	83 c4 10             	add    $0x10,%esp

	//indicates wakenup
	inctst();
  80007d:	e8 59 16 00 00       	call   8016db <inctst>

	cprintf_colored(TEXT_light_magenta, ">>> Slave %d is Finished\n", envID);
  800082:	83 ec 04             	sub    $0x4,%esp
  800085:	ff 75 e4             	pushl  -0x1c(%ebp)
  800088:	68 c0 1c 80 00       	push   $0x801cc0
  80008d:	6a 0d                	push   $0xd
  80008f:	e8 a0 03 00 00       	call   800434 <cprintf_colored>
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
  8000b6:	e8 18 15 00 00       	call   8015d3 <sys_getenvindex>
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
  80011b:	0f 84 d4 01 00 00    	je     8002f5 <libmain+0x24b>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800121:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800127:	bb 97 1e 80 00       	mov    $0x801e97,%ebx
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
  80015f:	e8 6f 16 00 00       	call   8017d3 <sys_utilities>
  800164:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800167:	e8 ef 11 00 00       	call   80135b <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80016c:	83 ec 0c             	sub    $0xc,%esp
  80016f:	68 34 1d 80 00       	push   $0x801d34
  800174:	e8 8e 02 00 00       	call   800407 <cprintf>
  800179:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80017c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80017f:	85 c0                	test   %eax,%eax
  800181:	74 58                	je     8001db <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800183:	e8 69 16 00 00       	call   8017f1 <sys_get_optimal_num_faults>
  800188:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80018b:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800191:	bb fb 1e 80 00       	mov    $0x801efb,%ebx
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
  8001be:	e8 10 16 00 00       	call   8017d3 <sys_utilities>
  8001c3:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8001c6:	83 ec 08             	sub    $0x8,%esp
  8001c9:	ff 75 dc             	pushl  -0x24(%ebp)
  8001cc:	68 5c 1d 80 00       	push   $0x801d5c
  8001d1:	e8 31 02 00 00       	call   800407 <cprintf>
  8001d6:	83 c4 10             	add    $0x10,%esp
  8001d9:	eb 59                	jmp    800234 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8001db:	a1 20 30 80 00       	mov    0x803020,%eax
  8001e0:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  8001e6:	a1 20 30 80 00       	mov    0x803020,%eax
  8001eb:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8001f1:	83 ec 04             	sub    $0x4,%esp
  8001f4:	52                   	push   %edx
  8001f5:	50                   	push   %eax
  8001f6:	68 80 1d 80 00       	push   $0x801d80
  8001fb:	e8 07 02 00 00       	call   800407 <cprintf>
  800200:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800203:	a1 20 30 80 00       	mov    0x803020,%eax
  800208:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  80020e:	a1 20 30 80 00       	mov    0x803020,%eax
  800213:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  800219:	a1 20 30 80 00       	mov    0x803020,%eax
  80021e:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  800224:	51                   	push   %ecx
  800225:	52                   	push   %edx
  800226:	50                   	push   %eax
  800227:	68 ac 1d 80 00       	push   $0x801dac
  80022c:	e8 d6 01 00 00       	call   800407 <cprintf>
  800231:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800234:	a1 20 30 80 00       	mov    0x803020,%eax
  800239:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  80023f:	83 ec 08             	sub    $0x8,%esp
  800242:	50                   	push   %eax
  800243:	68 09 1e 80 00       	push   $0x801e09
  800248:	e8 ba 01 00 00       	call   800407 <cprintf>
  80024d:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800250:	83 ec 0c             	sub    $0xc,%esp
  800253:	68 22 1e 80 00       	push   $0x801e22
  800258:	e8 aa 01 00 00       	call   800407 <cprintf>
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
  800282:	68 3e 1e 80 00       	push   $0x801e3e
  800287:	e8 7b 01 00 00       	call   800407 <cprintf>
  80028c:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  80028f:	ff 45 e4             	incl   -0x1c(%ebp)
  800292:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800296:	7e d1                	jle    800269 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800298:	83 ec 0c             	sub    $0xc,%esp
  80029b:	68 4d 1e 80 00       	push   $0x801e4d
  8002a0:	e8 62 01 00 00       	call   800407 <cprintf>
  8002a5:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  8002a8:	a1 20 30 80 00       	mov    0x803020,%eax
  8002ad:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  8002b3:	83 ec 08             	sub    $0x8,%esp
  8002b6:	50                   	push   %eax
  8002b7:	68 54 1e 80 00       	push   $0x801e54
  8002bc:	e8 46 01 00 00       	call   800407 <cprintf>
  8002c1:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  8002c4:	a1 20 30 80 00       	mov    0x803020,%eax
  8002c9:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  8002cf:	83 ec 08             	sub    $0x8,%esp
  8002d2:	50                   	push   %eax
  8002d3:	68 74 1e 80 00       	push   $0x801e74
  8002d8:	e8 2a 01 00 00       	call   800407 <cprintf>
  8002dd:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8002e0:	83 ec 0c             	sub    $0xc,%esp
  8002e3:	68 34 1d 80 00       	push   $0x801d34
  8002e8:	e8 1a 01 00 00       	call   800407 <cprintf>
  8002ed:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8002f0:	e8 80 10 00 00       	call   801375 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8002f5:	e8 1f 00 00 00       	call   800319 <exit>
}
  8002fa:	90                   	nop
  8002fb:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8002fe:	5b                   	pop    %ebx
  8002ff:	5e                   	pop    %esi
  800300:	5f                   	pop    %edi
  800301:	5d                   	pop    %ebp
  800302:	c3                   	ret    

00800303 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800303:	55                   	push   %ebp
  800304:	89 e5                	mov    %esp,%ebp
  800306:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800309:	83 ec 0c             	sub    $0xc,%esp
  80030c:	6a 00                	push   $0x0
  80030e:	e8 8c 12 00 00       	call   80159f <sys_destroy_env>
  800313:	83 c4 10             	add    $0x10,%esp
}
  800316:	90                   	nop
  800317:	c9                   	leave  
  800318:	c3                   	ret    

00800319 <exit>:

void
exit(void)
{
  800319:	55                   	push   %ebp
  80031a:	89 e5                	mov    %esp,%ebp
  80031c:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  80031f:	e8 e1 12 00 00       	call   801605 <sys_exit_env>
}
  800324:	90                   	nop
  800325:	c9                   	leave  
  800326:	c3                   	ret    

00800327 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800327:	55                   	push   %ebp
  800328:	89 e5                	mov    %esp,%ebp
  80032a:	53                   	push   %ebx
  80032b:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  80032e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800331:	8b 00                	mov    (%eax),%eax
  800333:	8d 48 01             	lea    0x1(%eax),%ecx
  800336:	8b 55 0c             	mov    0xc(%ebp),%edx
  800339:	89 0a                	mov    %ecx,(%edx)
  80033b:	8b 55 08             	mov    0x8(%ebp),%edx
  80033e:	88 d1                	mov    %dl,%cl
  800340:	8b 55 0c             	mov    0xc(%ebp),%edx
  800343:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800347:	8b 45 0c             	mov    0xc(%ebp),%eax
  80034a:	8b 00                	mov    (%eax),%eax
  80034c:	3d ff 00 00 00       	cmp    $0xff,%eax
  800351:	75 30                	jne    800383 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800353:	8b 15 28 31 80 00    	mov    0x803128,%edx
  800359:	a0 40 30 80 00       	mov    0x803040,%al
  80035e:	0f b6 c0             	movzbl %al,%eax
  800361:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800364:	8b 09                	mov    (%ecx),%ecx
  800366:	89 cb                	mov    %ecx,%ebx
  800368:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80036b:	83 c1 08             	add    $0x8,%ecx
  80036e:	52                   	push   %edx
  80036f:	50                   	push   %eax
  800370:	53                   	push   %ebx
  800371:	51                   	push   %ecx
  800372:	e8 a0 0f 00 00       	call   801317 <sys_cputs>
  800377:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  80037a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80037d:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800383:	8b 45 0c             	mov    0xc(%ebp),%eax
  800386:	8b 40 04             	mov    0x4(%eax),%eax
  800389:	8d 50 01             	lea    0x1(%eax),%edx
  80038c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80038f:	89 50 04             	mov    %edx,0x4(%eax)
}
  800392:	90                   	nop
  800393:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800396:	c9                   	leave  
  800397:	c3                   	ret    

00800398 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800398:	55                   	push   %ebp
  800399:	89 e5                	mov    %esp,%ebp
  80039b:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  8003a1:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  8003a8:	00 00 00 
	b.cnt = 0;
  8003ab:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  8003b2:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  8003b5:	ff 75 0c             	pushl  0xc(%ebp)
  8003b8:	ff 75 08             	pushl  0x8(%ebp)
  8003bb:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8003c1:	50                   	push   %eax
  8003c2:	68 27 03 80 00       	push   $0x800327
  8003c7:	e8 5a 02 00 00       	call   800626 <vprintfmt>
  8003cc:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  8003cf:	8b 15 28 31 80 00    	mov    0x803128,%edx
  8003d5:	a0 40 30 80 00       	mov    0x803040,%al
  8003da:	0f b6 c0             	movzbl %al,%eax
  8003dd:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  8003e3:	52                   	push   %edx
  8003e4:	50                   	push   %eax
  8003e5:	51                   	push   %ecx
  8003e6:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8003ec:	83 c0 08             	add    $0x8,%eax
  8003ef:	50                   	push   %eax
  8003f0:	e8 22 0f 00 00       	call   801317 <sys_cputs>
  8003f5:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8003f8:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  8003ff:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800405:	c9                   	leave  
  800406:	c3                   	ret    

00800407 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800407:	55                   	push   %ebp
  800408:	89 e5                	mov    %esp,%ebp
  80040a:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80040d:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  800414:	8d 45 0c             	lea    0xc(%ebp),%eax
  800417:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  80041a:	8b 45 08             	mov    0x8(%ebp),%eax
  80041d:	83 ec 08             	sub    $0x8,%esp
  800420:	ff 75 f4             	pushl  -0xc(%ebp)
  800423:	50                   	push   %eax
  800424:	e8 6f ff ff ff       	call   800398 <vcprintf>
  800429:	83 c4 10             	add    $0x10,%esp
  80042c:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  80042f:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800432:	c9                   	leave  
  800433:	c3                   	ret    

00800434 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800434:	55                   	push   %ebp
  800435:	89 e5                	mov    %esp,%ebp
  800437:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80043a:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800441:	8b 45 08             	mov    0x8(%ebp),%eax
  800444:	c1 e0 08             	shl    $0x8,%eax
  800447:	a3 28 31 80 00       	mov    %eax,0x803128
	va_start(ap, fmt);
  80044c:	8d 45 0c             	lea    0xc(%ebp),%eax
  80044f:	83 c0 04             	add    $0x4,%eax
  800452:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800455:	8b 45 0c             	mov    0xc(%ebp),%eax
  800458:	83 ec 08             	sub    $0x8,%esp
  80045b:	ff 75 f4             	pushl  -0xc(%ebp)
  80045e:	50                   	push   %eax
  80045f:	e8 34 ff ff ff       	call   800398 <vcprintf>
  800464:	83 c4 10             	add    $0x10,%esp
  800467:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  80046a:	c7 05 28 31 80 00 00 	movl   $0x700,0x803128
  800471:	07 00 00 

	return cnt;
  800474:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800477:	c9                   	leave  
  800478:	c3                   	ret    

00800479 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800479:	55                   	push   %ebp
  80047a:	89 e5                	mov    %esp,%ebp
  80047c:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  80047f:	e8 d7 0e 00 00       	call   80135b <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800484:	8d 45 0c             	lea    0xc(%ebp),%eax
  800487:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  80048a:	8b 45 08             	mov    0x8(%ebp),%eax
  80048d:	83 ec 08             	sub    $0x8,%esp
  800490:	ff 75 f4             	pushl  -0xc(%ebp)
  800493:	50                   	push   %eax
  800494:	e8 ff fe ff ff       	call   800398 <vcprintf>
  800499:	83 c4 10             	add    $0x10,%esp
  80049c:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  80049f:	e8 d1 0e 00 00       	call   801375 <sys_unlock_cons>
	return cnt;
  8004a4:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8004a7:	c9                   	leave  
  8004a8:	c3                   	ret    

008004a9 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  8004a9:	55                   	push   %ebp
  8004aa:	89 e5                	mov    %esp,%ebp
  8004ac:	53                   	push   %ebx
  8004ad:	83 ec 14             	sub    $0x14,%esp
  8004b0:	8b 45 10             	mov    0x10(%ebp),%eax
  8004b3:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8004b6:	8b 45 14             	mov    0x14(%ebp),%eax
  8004b9:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  8004bc:	8b 45 18             	mov    0x18(%ebp),%eax
  8004bf:	ba 00 00 00 00       	mov    $0x0,%edx
  8004c4:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8004c7:	77 55                	ja     80051e <printnum+0x75>
  8004c9:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8004cc:	72 05                	jb     8004d3 <printnum+0x2a>
  8004ce:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8004d1:	77 4b                	ja     80051e <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  8004d3:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8004d6:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8004d9:	8b 45 18             	mov    0x18(%ebp),%eax
  8004dc:	ba 00 00 00 00       	mov    $0x0,%edx
  8004e1:	52                   	push   %edx
  8004e2:	50                   	push   %eax
  8004e3:	ff 75 f4             	pushl  -0xc(%ebp)
  8004e6:	ff 75 f0             	pushl  -0x10(%ebp)
  8004e9:	e8 62 15 00 00       	call   801a50 <__udivdi3>
  8004ee:	83 c4 10             	add    $0x10,%esp
  8004f1:	83 ec 04             	sub    $0x4,%esp
  8004f4:	ff 75 20             	pushl  0x20(%ebp)
  8004f7:	53                   	push   %ebx
  8004f8:	ff 75 18             	pushl  0x18(%ebp)
  8004fb:	52                   	push   %edx
  8004fc:	50                   	push   %eax
  8004fd:	ff 75 0c             	pushl  0xc(%ebp)
  800500:	ff 75 08             	pushl  0x8(%ebp)
  800503:	e8 a1 ff ff ff       	call   8004a9 <printnum>
  800508:	83 c4 20             	add    $0x20,%esp
  80050b:	eb 1a                	jmp    800527 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  80050d:	83 ec 08             	sub    $0x8,%esp
  800510:	ff 75 0c             	pushl  0xc(%ebp)
  800513:	ff 75 20             	pushl  0x20(%ebp)
  800516:	8b 45 08             	mov    0x8(%ebp),%eax
  800519:	ff d0                	call   *%eax
  80051b:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  80051e:	ff 4d 1c             	decl   0x1c(%ebp)
  800521:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800525:	7f e6                	jg     80050d <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800527:	8b 4d 18             	mov    0x18(%ebp),%ecx
  80052a:	bb 00 00 00 00       	mov    $0x0,%ebx
  80052f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800532:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800535:	53                   	push   %ebx
  800536:	51                   	push   %ecx
  800537:	52                   	push   %edx
  800538:	50                   	push   %eax
  800539:	e8 22 16 00 00       	call   801b60 <__umoddi3>
  80053e:	83 c4 10             	add    $0x10,%esp
  800541:	05 74 21 80 00       	add    $0x802174,%eax
  800546:	8a 00                	mov    (%eax),%al
  800548:	0f be c0             	movsbl %al,%eax
  80054b:	83 ec 08             	sub    $0x8,%esp
  80054e:	ff 75 0c             	pushl  0xc(%ebp)
  800551:	50                   	push   %eax
  800552:	8b 45 08             	mov    0x8(%ebp),%eax
  800555:	ff d0                	call   *%eax
  800557:	83 c4 10             	add    $0x10,%esp
}
  80055a:	90                   	nop
  80055b:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80055e:	c9                   	leave  
  80055f:	c3                   	ret    

00800560 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800560:	55                   	push   %ebp
  800561:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800563:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800567:	7e 1c                	jle    800585 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800569:	8b 45 08             	mov    0x8(%ebp),%eax
  80056c:	8b 00                	mov    (%eax),%eax
  80056e:	8d 50 08             	lea    0x8(%eax),%edx
  800571:	8b 45 08             	mov    0x8(%ebp),%eax
  800574:	89 10                	mov    %edx,(%eax)
  800576:	8b 45 08             	mov    0x8(%ebp),%eax
  800579:	8b 00                	mov    (%eax),%eax
  80057b:	83 e8 08             	sub    $0x8,%eax
  80057e:	8b 50 04             	mov    0x4(%eax),%edx
  800581:	8b 00                	mov    (%eax),%eax
  800583:	eb 40                	jmp    8005c5 <getuint+0x65>
	else if (lflag)
  800585:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800589:	74 1e                	je     8005a9 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  80058b:	8b 45 08             	mov    0x8(%ebp),%eax
  80058e:	8b 00                	mov    (%eax),%eax
  800590:	8d 50 04             	lea    0x4(%eax),%edx
  800593:	8b 45 08             	mov    0x8(%ebp),%eax
  800596:	89 10                	mov    %edx,(%eax)
  800598:	8b 45 08             	mov    0x8(%ebp),%eax
  80059b:	8b 00                	mov    (%eax),%eax
  80059d:	83 e8 04             	sub    $0x4,%eax
  8005a0:	8b 00                	mov    (%eax),%eax
  8005a2:	ba 00 00 00 00       	mov    $0x0,%edx
  8005a7:	eb 1c                	jmp    8005c5 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  8005a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8005ac:	8b 00                	mov    (%eax),%eax
  8005ae:	8d 50 04             	lea    0x4(%eax),%edx
  8005b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8005b4:	89 10                	mov    %edx,(%eax)
  8005b6:	8b 45 08             	mov    0x8(%ebp),%eax
  8005b9:	8b 00                	mov    (%eax),%eax
  8005bb:	83 e8 04             	sub    $0x4,%eax
  8005be:	8b 00                	mov    (%eax),%eax
  8005c0:	ba 00 00 00 00       	mov    $0x0,%edx
}
  8005c5:	5d                   	pop    %ebp
  8005c6:	c3                   	ret    

008005c7 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  8005c7:	55                   	push   %ebp
  8005c8:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8005ca:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8005ce:	7e 1c                	jle    8005ec <getint+0x25>
		return va_arg(*ap, long long);
  8005d0:	8b 45 08             	mov    0x8(%ebp),%eax
  8005d3:	8b 00                	mov    (%eax),%eax
  8005d5:	8d 50 08             	lea    0x8(%eax),%edx
  8005d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8005db:	89 10                	mov    %edx,(%eax)
  8005dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8005e0:	8b 00                	mov    (%eax),%eax
  8005e2:	83 e8 08             	sub    $0x8,%eax
  8005e5:	8b 50 04             	mov    0x4(%eax),%edx
  8005e8:	8b 00                	mov    (%eax),%eax
  8005ea:	eb 38                	jmp    800624 <getint+0x5d>
	else if (lflag)
  8005ec:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8005f0:	74 1a                	je     80060c <getint+0x45>
		return va_arg(*ap, long);
  8005f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8005f5:	8b 00                	mov    (%eax),%eax
  8005f7:	8d 50 04             	lea    0x4(%eax),%edx
  8005fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8005fd:	89 10                	mov    %edx,(%eax)
  8005ff:	8b 45 08             	mov    0x8(%ebp),%eax
  800602:	8b 00                	mov    (%eax),%eax
  800604:	83 e8 04             	sub    $0x4,%eax
  800607:	8b 00                	mov    (%eax),%eax
  800609:	99                   	cltd   
  80060a:	eb 18                	jmp    800624 <getint+0x5d>
	else
		return va_arg(*ap, int);
  80060c:	8b 45 08             	mov    0x8(%ebp),%eax
  80060f:	8b 00                	mov    (%eax),%eax
  800611:	8d 50 04             	lea    0x4(%eax),%edx
  800614:	8b 45 08             	mov    0x8(%ebp),%eax
  800617:	89 10                	mov    %edx,(%eax)
  800619:	8b 45 08             	mov    0x8(%ebp),%eax
  80061c:	8b 00                	mov    (%eax),%eax
  80061e:	83 e8 04             	sub    $0x4,%eax
  800621:	8b 00                	mov    (%eax),%eax
  800623:	99                   	cltd   
}
  800624:	5d                   	pop    %ebp
  800625:	c3                   	ret    

00800626 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800626:	55                   	push   %ebp
  800627:	89 e5                	mov    %esp,%ebp
  800629:	56                   	push   %esi
  80062a:	53                   	push   %ebx
  80062b:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  80062e:	eb 17                	jmp    800647 <vprintfmt+0x21>
			if (ch == '\0')
  800630:	85 db                	test   %ebx,%ebx
  800632:	0f 84 c1 03 00 00    	je     8009f9 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800638:	83 ec 08             	sub    $0x8,%esp
  80063b:	ff 75 0c             	pushl  0xc(%ebp)
  80063e:	53                   	push   %ebx
  80063f:	8b 45 08             	mov    0x8(%ebp),%eax
  800642:	ff d0                	call   *%eax
  800644:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800647:	8b 45 10             	mov    0x10(%ebp),%eax
  80064a:	8d 50 01             	lea    0x1(%eax),%edx
  80064d:	89 55 10             	mov    %edx,0x10(%ebp)
  800650:	8a 00                	mov    (%eax),%al
  800652:	0f b6 d8             	movzbl %al,%ebx
  800655:	83 fb 25             	cmp    $0x25,%ebx
  800658:	75 d6                	jne    800630 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  80065a:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  80065e:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800665:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  80066c:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800673:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  80067a:	8b 45 10             	mov    0x10(%ebp),%eax
  80067d:	8d 50 01             	lea    0x1(%eax),%edx
  800680:	89 55 10             	mov    %edx,0x10(%ebp)
  800683:	8a 00                	mov    (%eax),%al
  800685:	0f b6 d8             	movzbl %al,%ebx
  800688:	8d 43 dd             	lea    -0x23(%ebx),%eax
  80068b:	83 f8 5b             	cmp    $0x5b,%eax
  80068e:	0f 87 3d 03 00 00    	ja     8009d1 <vprintfmt+0x3ab>
  800694:	8b 04 85 98 21 80 00 	mov    0x802198(,%eax,4),%eax
  80069b:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  80069d:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  8006a1:	eb d7                	jmp    80067a <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  8006a3:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  8006a7:	eb d1                	jmp    80067a <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8006a9:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  8006b0:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8006b3:	89 d0                	mov    %edx,%eax
  8006b5:	c1 e0 02             	shl    $0x2,%eax
  8006b8:	01 d0                	add    %edx,%eax
  8006ba:	01 c0                	add    %eax,%eax
  8006bc:	01 d8                	add    %ebx,%eax
  8006be:	83 e8 30             	sub    $0x30,%eax
  8006c1:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  8006c4:	8b 45 10             	mov    0x10(%ebp),%eax
  8006c7:	8a 00                	mov    (%eax),%al
  8006c9:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  8006cc:	83 fb 2f             	cmp    $0x2f,%ebx
  8006cf:	7e 3e                	jle    80070f <vprintfmt+0xe9>
  8006d1:	83 fb 39             	cmp    $0x39,%ebx
  8006d4:	7f 39                	jg     80070f <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8006d6:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  8006d9:	eb d5                	jmp    8006b0 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  8006db:	8b 45 14             	mov    0x14(%ebp),%eax
  8006de:	83 c0 04             	add    $0x4,%eax
  8006e1:	89 45 14             	mov    %eax,0x14(%ebp)
  8006e4:	8b 45 14             	mov    0x14(%ebp),%eax
  8006e7:	83 e8 04             	sub    $0x4,%eax
  8006ea:	8b 00                	mov    (%eax),%eax
  8006ec:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  8006ef:	eb 1f                	jmp    800710 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  8006f1:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8006f5:	79 83                	jns    80067a <vprintfmt+0x54>
				width = 0;
  8006f7:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  8006fe:	e9 77 ff ff ff       	jmp    80067a <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800703:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  80070a:	e9 6b ff ff ff       	jmp    80067a <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  80070f:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800710:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800714:	0f 89 60 ff ff ff    	jns    80067a <vprintfmt+0x54>
				width = precision, precision = -1;
  80071a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80071d:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800720:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800727:	e9 4e ff ff ff       	jmp    80067a <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  80072c:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  80072f:	e9 46 ff ff ff       	jmp    80067a <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800734:	8b 45 14             	mov    0x14(%ebp),%eax
  800737:	83 c0 04             	add    $0x4,%eax
  80073a:	89 45 14             	mov    %eax,0x14(%ebp)
  80073d:	8b 45 14             	mov    0x14(%ebp),%eax
  800740:	83 e8 04             	sub    $0x4,%eax
  800743:	8b 00                	mov    (%eax),%eax
  800745:	83 ec 08             	sub    $0x8,%esp
  800748:	ff 75 0c             	pushl  0xc(%ebp)
  80074b:	50                   	push   %eax
  80074c:	8b 45 08             	mov    0x8(%ebp),%eax
  80074f:	ff d0                	call   *%eax
  800751:	83 c4 10             	add    $0x10,%esp
			break;
  800754:	e9 9b 02 00 00       	jmp    8009f4 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800759:	8b 45 14             	mov    0x14(%ebp),%eax
  80075c:	83 c0 04             	add    $0x4,%eax
  80075f:	89 45 14             	mov    %eax,0x14(%ebp)
  800762:	8b 45 14             	mov    0x14(%ebp),%eax
  800765:	83 e8 04             	sub    $0x4,%eax
  800768:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  80076a:	85 db                	test   %ebx,%ebx
  80076c:	79 02                	jns    800770 <vprintfmt+0x14a>
				err = -err;
  80076e:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800770:	83 fb 64             	cmp    $0x64,%ebx
  800773:	7f 0b                	jg     800780 <vprintfmt+0x15a>
  800775:	8b 34 9d e0 1f 80 00 	mov    0x801fe0(,%ebx,4),%esi
  80077c:	85 f6                	test   %esi,%esi
  80077e:	75 19                	jne    800799 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800780:	53                   	push   %ebx
  800781:	68 85 21 80 00       	push   $0x802185
  800786:	ff 75 0c             	pushl  0xc(%ebp)
  800789:	ff 75 08             	pushl  0x8(%ebp)
  80078c:	e8 70 02 00 00       	call   800a01 <printfmt>
  800791:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800794:	e9 5b 02 00 00       	jmp    8009f4 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800799:	56                   	push   %esi
  80079a:	68 8e 21 80 00       	push   $0x80218e
  80079f:	ff 75 0c             	pushl  0xc(%ebp)
  8007a2:	ff 75 08             	pushl  0x8(%ebp)
  8007a5:	e8 57 02 00 00       	call   800a01 <printfmt>
  8007aa:	83 c4 10             	add    $0x10,%esp
			break;
  8007ad:	e9 42 02 00 00       	jmp    8009f4 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  8007b2:	8b 45 14             	mov    0x14(%ebp),%eax
  8007b5:	83 c0 04             	add    $0x4,%eax
  8007b8:	89 45 14             	mov    %eax,0x14(%ebp)
  8007bb:	8b 45 14             	mov    0x14(%ebp),%eax
  8007be:	83 e8 04             	sub    $0x4,%eax
  8007c1:	8b 30                	mov    (%eax),%esi
  8007c3:	85 f6                	test   %esi,%esi
  8007c5:	75 05                	jne    8007cc <vprintfmt+0x1a6>
				p = "(null)";
  8007c7:	be 91 21 80 00       	mov    $0x802191,%esi
			if (width > 0 && padc != '-')
  8007cc:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8007d0:	7e 6d                	jle    80083f <vprintfmt+0x219>
  8007d2:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  8007d6:	74 67                	je     80083f <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  8007d8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8007db:	83 ec 08             	sub    $0x8,%esp
  8007de:	50                   	push   %eax
  8007df:	56                   	push   %esi
  8007e0:	e8 1e 03 00 00       	call   800b03 <strnlen>
  8007e5:	83 c4 10             	add    $0x10,%esp
  8007e8:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  8007eb:	eb 16                	jmp    800803 <vprintfmt+0x1dd>
					putch(padc, putdat);
  8007ed:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  8007f1:	83 ec 08             	sub    $0x8,%esp
  8007f4:	ff 75 0c             	pushl  0xc(%ebp)
  8007f7:	50                   	push   %eax
  8007f8:	8b 45 08             	mov    0x8(%ebp),%eax
  8007fb:	ff d0                	call   *%eax
  8007fd:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800800:	ff 4d e4             	decl   -0x1c(%ebp)
  800803:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800807:	7f e4                	jg     8007ed <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800809:	eb 34                	jmp    80083f <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  80080b:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  80080f:	74 1c                	je     80082d <vprintfmt+0x207>
  800811:	83 fb 1f             	cmp    $0x1f,%ebx
  800814:	7e 05                	jle    80081b <vprintfmt+0x1f5>
  800816:	83 fb 7e             	cmp    $0x7e,%ebx
  800819:	7e 12                	jle    80082d <vprintfmt+0x207>
					putch('?', putdat);
  80081b:	83 ec 08             	sub    $0x8,%esp
  80081e:	ff 75 0c             	pushl  0xc(%ebp)
  800821:	6a 3f                	push   $0x3f
  800823:	8b 45 08             	mov    0x8(%ebp),%eax
  800826:	ff d0                	call   *%eax
  800828:	83 c4 10             	add    $0x10,%esp
  80082b:	eb 0f                	jmp    80083c <vprintfmt+0x216>
				else
					putch(ch, putdat);
  80082d:	83 ec 08             	sub    $0x8,%esp
  800830:	ff 75 0c             	pushl  0xc(%ebp)
  800833:	53                   	push   %ebx
  800834:	8b 45 08             	mov    0x8(%ebp),%eax
  800837:	ff d0                	call   *%eax
  800839:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  80083c:	ff 4d e4             	decl   -0x1c(%ebp)
  80083f:	89 f0                	mov    %esi,%eax
  800841:	8d 70 01             	lea    0x1(%eax),%esi
  800844:	8a 00                	mov    (%eax),%al
  800846:	0f be d8             	movsbl %al,%ebx
  800849:	85 db                	test   %ebx,%ebx
  80084b:	74 24                	je     800871 <vprintfmt+0x24b>
  80084d:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800851:	78 b8                	js     80080b <vprintfmt+0x1e5>
  800853:	ff 4d e0             	decl   -0x20(%ebp)
  800856:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80085a:	79 af                	jns    80080b <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  80085c:	eb 13                	jmp    800871 <vprintfmt+0x24b>
				putch(' ', putdat);
  80085e:	83 ec 08             	sub    $0x8,%esp
  800861:	ff 75 0c             	pushl  0xc(%ebp)
  800864:	6a 20                	push   $0x20
  800866:	8b 45 08             	mov    0x8(%ebp),%eax
  800869:	ff d0                	call   *%eax
  80086b:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  80086e:	ff 4d e4             	decl   -0x1c(%ebp)
  800871:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800875:	7f e7                	jg     80085e <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800877:	e9 78 01 00 00       	jmp    8009f4 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  80087c:	83 ec 08             	sub    $0x8,%esp
  80087f:	ff 75 e8             	pushl  -0x18(%ebp)
  800882:	8d 45 14             	lea    0x14(%ebp),%eax
  800885:	50                   	push   %eax
  800886:	e8 3c fd ff ff       	call   8005c7 <getint>
  80088b:	83 c4 10             	add    $0x10,%esp
  80088e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800891:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800894:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800897:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80089a:	85 d2                	test   %edx,%edx
  80089c:	79 23                	jns    8008c1 <vprintfmt+0x29b>
				putch('-', putdat);
  80089e:	83 ec 08             	sub    $0x8,%esp
  8008a1:	ff 75 0c             	pushl  0xc(%ebp)
  8008a4:	6a 2d                	push   $0x2d
  8008a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8008a9:	ff d0                	call   *%eax
  8008ab:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  8008ae:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8008b1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8008b4:	f7 d8                	neg    %eax
  8008b6:	83 d2 00             	adc    $0x0,%edx
  8008b9:	f7 da                	neg    %edx
  8008bb:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8008be:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  8008c1:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8008c8:	e9 bc 00 00 00       	jmp    800989 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  8008cd:	83 ec 08             	sub    $0x8,%esp
  8008d0:	ff 75 e8             	pushl  -0x18(%ebp)
  8008d3:	8d 45 14             	lea    0x14(%ebp),%eax
  8008d6:	50                   	push   %eax
  8008d7:	e8 84 fc ff ff       	call   800560 <getuint>
  8008dc:	83 c4 10             	add    $0x10,%esp
  8008df:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8008e2:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  8008e5:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8008ec:	e9 98 00 00 00       	jmp    800989 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  8008f1:	83 ec 08             	sub    $0x8,%esp
  8008f4:	ff 75 0c             	pushl  0xc(%ebp)
  8008f7:	6a 58                	push   $0x58
  8008f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8008fc:	ff d0                	call   *%eax
  8008fe:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800901:	83 ec 08             	sub    $0x8,%esp
  800904:	ff 75 0c             	pushl  0xc(%ebp)
  800907:	6a 58                	push   $0x58
  800909:	8b 45 08             	mov    0x8(%ebp),%eax
  80090c:	ff d0                	call   *%eax
  80090e:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800911:	83 ec 08             	sub    $0x8,%esp
  800914:	ff 75 0c             	pushl  0xc(%ebp)
  800917:	6a 58                	push   $0x58
  800919:	8b 45 08             	mov    0x8(%ebp),%eax
  80091c:	ff d0                	call   *%eax
  80091e:	83 c4 10             	add    $0x10,%esp
			break;
  800921:	e9 ce 00 00 00       	jmp    8009f4 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800926:	83 ec 08             	sub    $0x8,%esp
  800929:	ff 75 0c             	pushl  0xc(%ebp)
  80092c:	6a 30                	push   $0x30
  80092e:	8b 45 08             	mov    0x8(%ebp),%eax
  800931:	ff d0                	call   *%eax
  800933:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800936:	83 ec 08             	sub    $0x8,%esp
  800939:	ff 75 0c             	pushl  0xc(%ebp)
  80093c:	6a 78                	push   $0x78
  80093e:	8b 45 08             	mov    0x8(%ebp),%eax
  800941:	ff d0                	call   *%eax
  800943:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800946:	8b 45 14             	mov    0x14(%ebp),%eax
  800949:	83 c0 04             	add    $0x4,%eax
  80094c:	89 45 14             	mov    %eax,0x14(%ebp)
  80094f:	8b 45 14             	mov    0x14(%ebp),%eax
  800952:	83 e8 04             	sub    $0x4,%eax
  800955:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800957:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80095a:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800961:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800968:	eb 1f                	jmp    800989 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  80096a:	83 ec 08             	sub    $0x8,%esp
  80096d:	ff 75 e8             	pushl  -0x18(%ebp)
  800970:	8d 45 14             	lea    0x14(%ebp),%eax
  800973:	50                   	push   %eax
  800974:	e8 e7 fb ff ff       	call   800560 <getuint>
  800979:	83 c4 10             	add    $0x10,%esp
  80097c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80097f:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800982:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800989:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  80098d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800990:	83 ec 04             	sub    $0x4,%esp
  800993:	52                   	push   %edx
  800994:	ff 75 e4             	pushl  -0x1c(%ebp)
  800997:	50                   	push   %eax
  800998:	ff 75 f4             	pushl  -0xc(%ebp)
  80099b:	ff 75 f0             	pushl  -0x10(%ebp)
  80099e:	ff 75 0c             	pushl  0xc(%ebp)
  8009a1:	ff 75 08             	pushl  0x8(%ebp)
  8009a4:	e8 00 fb ff ff       	call   8004a9 <printnum>
  8009a9:	83 c4 20             	add    $0x20,%esp
			break;
  8009ac:	eb 46                	jmp    8009f4 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  8009ae:	83 ec 08             	sub    $0x8,%esp
  8009b1:	ff 75 0c             	pushl  0xc(%ebp)
  8009b4:	53                   	push   %ebx
  8009b5:	8b 45 08             	mov    0x8(%ebp),%eax
  8009b8:	ff d0                	call   *%eax
  8009ba:	83 c4 10             	add    $0x10,%esp
			break;
  8009bd:	eb 35                	jmp    8009f4 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  8009bf:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  8009c6:	eb 2c                	jmp    8009f4 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  8009c8:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  8009cf:	eb 23                	jmp    8009f4 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  8009d1:	83 ec 08             	sub    $0x8,%esp
  8009d4:	ff 75 0c             	pushl  0xc(%ebp)
  8009d7:	6a 25                	push   $0x25
  8009d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8009dc:	ff d0                	call   *%eax
  8009de:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  8009e1:	ff 4d 10             	decl   0x10(%ebp)
  8009e4:	eb 03                	jmp    8009e9 <vprintfmt+0x3c3>
  8009e6:	ff 4d 10             	decl   0x10(%ebp)
  8009e9:	8b 45 10             	mov    0x10(%ebp),%eax
  8009ec:	48                   	dec    %eax
  8009ed:	8a 00                	mov    (%eax),%al
  8009ef:	3c 25                	cmp    $0x25,%al
  8009f1:	75 f3                	jne    8009e6 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  8009f3:	90                   	nop
		}
	}
  8009f4:	e9 35 fc ff ff       	jmp    80062e <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  8009f9:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  8009fa:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8009fd:	5b                   	pop    %ebx
  8009fe:	5e                   	pop    %esi
  8009ff:	5d                   	pop    %ebp
  800a00:	c3                   	ret    

00800a01 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800a01:	55                   	push   %ebp
  800a02:	89 e5                	mov    %esp,%ebp
  800a04:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800a07:	8d 45 10             	lea    0x10(%ebp),%eax
  800a0a:	83 c0 04             	add    $0x4,%eax
  800a0d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800a10:	8b 45 10             	mov    0x10(%ebp),%eax
  800a13:	ff 75 f4             	pushl  -0xc(%ebp)
  800a16:	50                   	push   %eax
  800a17:	ff 75 0c             	pushl  0xc(%ebp)
  800a1a:	ff 75 08             	pushl  0x8(%ebp)
  800a1d:	e8 04 fc ff ff       	call   800626 <vprintfmt>
  800a22:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800a25:	90                   	nop
  800a26:	c9                   	leave  
  800a27:	c3                   	ret    

00800a28 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800a28:	55                   	push   %ebp
  800a29:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800a2b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a2e:	8b 40 08             	mov    0x8(%eax),%eax
  800a31:	8d 50 01             	lea    0x1(%eax),%edx
  800a34:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a37:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800a3a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a3d:	8b 10                	mov    (%eax),%edx
  800a3f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a42:	8b 40 04             	mov    0x4(%eax),%eax
  800a45:	39 c2                	cmp    %eax,%edx
  800a47:	73 12                	jae    800a5b <sprintputch+0x33>
		*b->buf++ = ch;
  800a49:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a4c:	8b 00                	mov    (%eax),%eax
  800a4e:	8d 48 01             	lea    0x1(%eax),%ecx
  800a51:	8b 55 0c             	mov    0xc(%ebp),%edx
  800a54:	89 0a                	mov    %ecx,(%edx)
  800a56:	8b 55 08             	mov    0x8(%ebp),%edx
  800a59:	88 10                	mov    %dl,(%eax)
}
  800a5b:	90                   	nop
  800a5c:	5d                   	pop    %ebp
  800a5d:	c3                   	ret    

00800a5e <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800a5e:	55                   	push   %ebp
  800a5f:	89 e5                	mov    %esp,%ebp
  800a61:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800a64:	8b 45 08             	mov    0x8(%ebp),%eax
  800a67:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800a6a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a6d:	8d 50 ff             	lea    -0x1(%eax),%edx
  800a70:	8b 45 08             	mov    0x8(%ebp),%eax
  800a73:	01 d0                	add    %edx,%eax
  800a75:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a78:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800a7f:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800a83:	74 06                	je     800a8b <vsnprintf+0x2d>
  800a85:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800a89:	7f 07                	jg     800a92 <vsnprintf+0x34>
		return -E_INVAL;
  800a8b:	b8 03 00 00 00       	mov    $0x3,%eax
  800a90:	eb 20                	jmp    800ab2 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800a92:	ff 75 14             	pushl  0x14(%ebp)
  800a95:	ff 75 10             	pushl  0x10(%ebp)
  800a98:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800a9b:	50                   	push   %eax
  800a9c:	68 28 0a 80 00       	push   $0x800a28
  800aa1:	e8 80 fb ff ff       	call   800626 <vprintfmt>
  800aa6:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800aa9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800aac:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800aaf:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800ab2:	c9                   	leave  
  800ab3:	c3                   	ret    

00800ab4 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800ab4:	55                   	push   %ebp
  800ab5:	89 e5                	mov    %esp,%ebp
  800ab7:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800aba:	8d 45 10             	lea    0x10(%ebp),%eax
  800abd:	83 c0 04             	add    $0x4,%eax
  800ac0:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800ac3:	8b 45 10             	mov    0x10(%ebp),%eax
  800ac6:	ff 75 f4             	pushl  -0xc(%ebp)
  800ac9:	50                   	push   %eax
  800aca:	ff 75 0c             	pushl  0xc(%ebp)
  800acd:	ff 75 08             	pushl  0x8(%ebp)
  800ad0:	e8 89 ff ff ff       	call   800a5e <vsnprintf>
  800ad5:	83 c4 10             	add    $0x10,%esp
  800ad8:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800adb:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800ade:	c9                   	leave  
  800adf:	c3                   	ret    

00800ae0 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800ae0:	55                   	push   %ebp
  800ae1:	89 e5                	mov    %esp,%ebp
  800ae3:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800ae6:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800aed:	eb 06                	jmp    800af5 <strlen+0x15>
		n++;
  800aef:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800af2:	ff 45 08             	incl   0x8(%ebp)
  800af5:	8b 45 08             	mov    0x8(%ebp),%eax
  800af8:	8a 00                	mov    (%eax),%al
  800afa:	84 c0                	test   %al,%al
  800afc:	75 f1                	jne    800aef <strlen+0xf>
		n++;
	return n;
  800afe:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800b01:	c9                   	leave  
  800b02:	c3                   	ret    

00800b03 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800b03:	55                   	push   %ebp
  800b04:	89 e5                	mov    %esp,%ebp
  800b06:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800b09:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800b10:	eb 09                	jmp    800b1b <strnlen+0x18>
		n++;
  800b12:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800b15:	ff 45 08             	incl   0x8(%ebp)
  800b18:	ff 4d 0c             	decl   0xc(%ebp)
  800b1b:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800b1f:	74 09                	je     800b2a <strnlen+0x27>
  800b21:	8b 45 08             	mov    0x8(%ebp),%eax
  800b24:	8a 00                	mov    (%eax),%al
  800b26:	84 c0                	test   %al,%al
  800b28:	75 e8                	jne    800b12 <strnlen+0xf>
		n++;
	return n;
  800b2a:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800b2d:	c9                   	leave  
  800b2e:	c3                   	ret    

00800b2f <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800b2f:	55                   	push   %ebp
  800b30:	89 e5                	mov    %esp,%ebp
  800b32:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800b35:	8b 45 08             	mov    0x8(%ebp),%eax
  800b38:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800b3b:	90                   	nop
  800b3c:	8b 45 08             	mov    0x8(%ebp),%eax
  800b3f:	8d 50 01             	lea    0x1(%eax),%edx
  800b42:	89 55 08             	mov    %edx,0x8(%ebp)
  800b45:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b48:	8d 4a 01             	lea    0x1(%edx),%ecx
  800b4b:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800b4e:	8a 12                	mov    (%edx),%dl
  800b50:	88 10                	mov    %dl,(%eax)
  800b52:	8a 00                	mov    (%eax),%al
  800b54:	84 c0                	test   %al,%al
  800b56:	75 e4                	jne    800b3c <strcpy+0xd>
		/* do nothing */;
	return ret;
  800b58:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800b5b:	c9                   	leave  
  800b5c:	c3                   	ret    

00800b5d <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800b5d:	55                   	push   %ebp
  800b5e:	89 e5                	mov    %esp,%ebp
  800b60:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800b63:	8b 45 08             	mov    0x8(%ebp),%eax
  800b66:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800b69:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800b70:	eb 1f                	jmp    800b91 <strncpy+0x34>
		*dst++ = *src;
  800b72:	8b 45 08             	mov    0x8(%ebp),%eax
  800b75:	8d 50 01             	lea    0x1(%eax),%edx
  800b78:	89 55 08             	mov    %edx,0x8(%ebp)
  800b7b:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b7e:	8a 12                	mov    (%edx),%dl
  800b80:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800b82:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b85:	8a 00                	mov    (%eax),%al
  800b87:	84 c0                	test   %al,%al
  800b89:	74 03                	je     800b8e <strncpy+0x31>
			src++;
  800b8b:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800b8e:	ff 45 fc             	incl   -0x4(%ebp)
  800b91:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800b94:	3b 45 10             	cmp    0x10(%ebp),%eax
  800b97:	72 d9                	jb     800b72 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800b99:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800b9c:	c9                   	leave  
  800b9d:	c3                   	ret    

00800b9e <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800b9e:	55                   	push   %ebp
  800b9f:	89 e5                	mov    %esp,%ebp
  800ba1:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800ba4:	8b 45 08             	mov    0x8(%ebp),%eax
  800ba7:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800baa:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800bae:	74 30                	je     800be0 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800bb0:	eb 16                	jmp    800bc8 <strlcpy+0x2a>
			*dst++ = *src++;
  800bb2:	8b 45 08             	mov    0x8(%ebp),%eax
  800bb5:	8d 50 01             	lea    0x1(%eax),%edx
  800bb8:	89 55 08             	mov    %edx,0x8(%ebp)
  800bbb:	8b 55 0c             	mov    0xc(%ebp),%edx
  800bbe:	8d 4a 01             	lea    0x1(%edx),%ecx
  800bc1:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800bc4:	8a 12                	mov    (%edx),%dl
  800bc6:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800bc8:	ff 4d 10             	decl   0x10(%ebp)
  800bcb:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800bcf:	74 09                	je     800bda <strlcpy+0x3c>
  800bd1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bd4:	8a 00                	mov    (%eax),%al
  800bd6:	84 c0                	test   %al,%al
  800bd8:	75 d8                	jne    800bb2 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800bda:	8b 45 08             	mov    0x8(%ebp),%eax
  800bdd:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800be0:	8b 55 08             	mov    0x8(%ebp),%edx
  800be3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800be6:	29 c2                	sub    %eax,%edx
  800be8:	89 d0                	mov    %edx,%eax
}
  800bea:	c9                   	leave  
  800beb:	c3                   	ret    

00800bec <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800bec:	55                   	push   %ebp
  800bed:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800bef:	eb 06                	jmp    800bf7 <strcmp+0xb>
		p++, q++;
  800bf1:	ff 45 08             	incl   0x8(%ebp)
  800bf4:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800bf7:	8b 45 08             	mov    0x8(%ebp),%eax
  800bfa:	8a 00                	mov    (%eax),%al
  800bfc:	84 c0                	test   %al,%al
  800bfe:	74 0e                	je     800c0e <strcmp+0x22>
  800c00:	8b 45 08             	mov    0x8(%ebp),%eax
  800c03:	8a 10                	mov    (%eax),%dl
  800c05:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c08:	8a 00                	mov    (%eax),%al
  800c0a:	38 c2                	cmp    %al,%dl
  800c0c:	74 e3                	je     800bf1 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800c0e:	8b 45 08             	mov    0x8(%ebp),%eax
  800c11:	8a 00                	mov    (%eax),%al
  800c13:	0f b6 d0             	movzbl %al,%edx
  800c16:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c19:	8a 00                	mov    (%eax),%al
  800c1b:	0f b6 c0             	movzbl %al,%eax
  800c1e:	29 c2                	sub    %eax,%edx
  800c20:	89 d0                	mov    %edx,%eax
}
  800c22:	5d                   	pop    %ebp
  800c23:	c3                   	ret    

00800c24 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800c24:	55                   	push   %ebp
  800c25:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800c27:	eb 09                	jmp    800c32 <strncmp+0xe>
		n--, p++, q++;
  800c29:	ff 4d 10             	decl   0x10(%ebp)
  800c2c:	ff 45 08             	incl   0x8(%ebp)
  800c2f:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800c32:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800c36:	74 17                	je     800c4f <strncmp+0x2b>
  800c38:	8b 45 08             	mov    0x8(%ebp),%eax
  800c3b:	8a 00                	mov    (%eax),%al
  800c3d:	84 c0                	test   %al,%al
  800c3f:	74 0e                	je     800c4f <strncmp+0x2b>
  800c41:	8b 45 08             	mov    0x8(%ebp),%eax
  800c44:	8a 10                	mov    (%eax),%dl
  800c46:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c49:	8a 00                	mov    (%eax),%al
  800c4b:	38 c2                	cmp    %al,%dl
  800c4d:	74 da                	je     800c29 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800c4f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800c53:	75 07                	jne    800c5c <strncmp+0x38>
		return 0;
  800c55:	b8 00 00 00 00       	mov    $0x0,%eax
  800c5a:	eb 14                	jmp    800c70 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800c5c:	8b 45 08             	mov    0x8(%ebp),%eax
  800c5f:	8a 00                	mov    (%eax),%al
  800c61:	0f b6 d0             	movzbl %al,%edx
  800c64:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c67:	8a 00                	mov    (%eax),%al
  800c69:	0f b6 c0             	movzbl %al,%eax
  800c6c:	29 c2                	sub    %eax,%edx
  800c6e:	89 d0                	mov    %edx,%eax
}
  800c70:	5d                   	pop    %ebp
  800c71:	c3                   	ret    

00800c72 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800c72:	55                   	push   %ebp
  800c73:	89 e5                	mov    %esp,%ebp
  800c75:	83 ec 04             	sub    $0x4,%esp
  800c78:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c7b:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800c7e:	eb 12                	jmp    800c92 <strchr+0x20>
		if (*s == c)
  800c80:	8b 45 08             	mov    0x8(%ebp),%eax
  800c83:	8a 00                	mov    (%eax),%al
  800c85:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800c88:	75 05                	jne    800c8f <strchr+0x1d>
			return (char *) s;
  800c8a:	8b 45 08             	mov    0x8(%ebp),%eax
  800c8d:	eb 11                	jmp    800ca0 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800c8f:	ff 45 08             	incl   0x8(%ebp)
  800c92:	8b 45 08             	mov    0x8(%ebp),%eax
  800c95:	8a 00                	mov    (%eax),%al
  800c97:	84 c0                	test   %al,%al
  800c99:	75 e5                	jne    800c80 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800c9b:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800ca0:	c9                   	leave  
  800ca1:	c3                   	ret    

00800ca2 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800ca2:	55                   	push   %ebp
  800ca3:	89 e5                	mov    %esp,%ebp
  800ca5:	83 ec 04             	sub    $0x4,%esp
  800ca8:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cab:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800cae:	eb 0d                	jmp    800cbd <strfind+0x1b>
		if (*s == c)
  800cb0:	8b 45 08             	mov    0x8(%ebp),%eax
  800cb3:	8a 00                	mov    (%eax),%al
  800cb5:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800cb8:	74 0e                	je     800cc8 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800cba:	ff 45 08             	incl   0x8(%ebp)
  800cbd:	8b 45 08             	mov    0x8(%ebp),%eax
  800cc0:	8a 00                	mov    (%eax),%al
  800cc2:	84 c0                	test   %al,%al
  800cc4:	75 ea                	jne    800cb0 <strfind+0xe>
  800cc6:	eb 01                	jmp    800cc9 <strfind+0x27>
		if (*s == c)
			break;
  800cc8:	90                   	nop
	return (char *) s;
  800cc9:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800ccc:	c9                   	leave  
  800ccd:	c3                   	ret    

00800cce <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800cce:	55                   	push   %ebp
  800ccf:	89 e5                	mov    %esp,%ebp
  800cd1:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800cd4:	8b 45 08             	mov    0x8(%ebp),%eax
  800cd7:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800cda:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800cde:	76 63                	jbe    800d43 <memset+0x75>
		uint64 data_block = c;
  800ce0:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ce3:	99                   	cltd   
  800ce4:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ce7:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800cea:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ced:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800cf0:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800cf4:	c1 e0 08             	shl    $0x8,%eax
  800cf7:	09 45 f0             	or     %eax,-0x10(%ebp)
  800cfa:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800cfd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d00:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d03:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800d07:	c1 e0 10             	shl    $0x10,%eax
  800d0a:	09 45 f0             	or     %eax,-0x10(%ebp)
  800d0d:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800d10:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d13:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d16:	89 c2                	mov    %eax,%edx
  800d18:	b8 00 00 00 00       	mov    $0x0,%eax
  800d1d:	09 45 f0             	or     %eax,-0x10(%ebp)
  800d20:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800d23:	eb 18                	jmp    800d3d <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800d25:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800d28:	8d 41 08             	lea    0x8(%ecx),%eax
  800d2b:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800d2e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d31:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d34:	89 01                	mov    %eax,(%ecx)
  800d36:	89 51 04             	mov    %edx,0x4(%ecx)
  800d39:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800d3d:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800d41:	77 e2                	ja     800d25 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800d43:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800d47:	74 23                	je     800d6c <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800d49:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d4c:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800d4f:	eb 0e                	jmp    800d5f <memset+0x91>
			*p8++ = (uint8)c;
  800d51:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800d54:	8d 50 01             	lea    0x1(%eax),%edx
  800d57:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800d5a:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d5d:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800d5f:	8b 45 10             	mov    0x10(%ebp),%eax
  800d62:	8d 50 ff             	lea    -0x1(%eax),%edx
  800d65:	89 55 10             	mov    %edx,0x10(%ebp)
  800d68:	85 c0                	test   %eax,%eax
  800d6a:	75 e5                	jne    800d51 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800d6c:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800d6f:	c9                   	leave  
  800d70:	c3                   	ret    

00800d71 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800d71:	55                   	push   %ebp
  800d72:	89 e5                	mov    %esp,%ebp
  800d74:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800d77:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d7a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800d7d:	8b 45 08             	mov    0x8(%ebp),%eax
  800d80:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800d83:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800d87:	76 24                	jbe    800dad <memcpy+0x3c>
		while(n >= 8){
  800d89:	eb 1c                	jmp    800da7 <memcpy+0x36>
			*d64 = *s64;
  800d8b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d8e:	8b 50 04             	mov    0x4(%eax),%edx
  800d91:	8b 00                	mov    (%eax),%eax
  800d93:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  800d96:	89 01                	mov    %eax,(%ecx)
  800d98:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  800d9b:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  800d9f:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  800da3:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  800da7:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800dab:	77 de                	ja     800d8b <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  800dad:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800db1:	74 31                	je     800de4 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  800db3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800db6:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  800db9:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800dbc:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  800dbf:	eb 16                	jmp    800dd7 <memcpy+0x66>
			*d8++ = *s8++;
  800dc1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800dc4:	8d 50 01             	lea    0x1(%eax),%edx
  800dc7:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800dca:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800dcd:	8d 4a 01             	lea    0x1(%edx),%ecx
  800dd0:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  800dd3:	8a 12                	mov    (%edx),%dl
  800dd5:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  800dd7:	8b 45 10             	mov    0x10(%ebp),%eax
  800dda:	8d 50 ff             	lea    -0x1(%eax),%edx
  800ddd:	89 55 10             	mov    %edx,0x10(%ebp)
  800de0:	85 c0                	test   %eax,%eax
  800de2:	75 dd                	jne    800dc1 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  800de4:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800de7:	c9                   	leave  
  800de8:	c3                   	ret    

00800de9 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  800de9:	55                   	push   %ebp
  800dea:	89 e5                	mov    %esp,%ebp
  800dec:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  800def:	8b 45 0c             	mov    0xc(%ebp),%eax
  800df2:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  800df5:	8b 45 08             	mov    0x8(%ebp),%eax
  800df8:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  800dfb:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800dfe:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800e01:	73 50                	jae    800e53 <memmove+0x6a>
  800e03:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800e06:	8b 45 10             	mov    0x10(%ebp),%eax
  800e09:	01 d0                	add    %edx,%eax
  800e0b:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800e0e:	76 43                	jbe    800e53 <memmove+0x6a>
		s += n;
  800e10:	8b 45 10             	mov    0x10(%ebp),%eax
  800e13:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  800e16:	8b 45 10             	mov    0x10(%ebp),%eax
  800e19:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  800e1c:	eb 10                	jmp    800e2e <memmove+0x45>
			*--d = *--s;
  800e1e:	ff 4d f8             	decl   -0x8(%ebp)
  800e21:	ff 4d fc             	decl   -0x4(%ebp)
  800e24:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e27:	8a 10                	mov    (%eax),%dl
  800e29:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e2c:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  800e2e:	8b 45 10             	mov    0x10(%ebp),%eax
  800e31:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e34:	89 55 10             	mov    %edx,0x10(%ebp)
  800e37:	85 c0                	test   %eax,%eax
  800e39:	75 e3                	jne    800e1e <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  800e3b:	eb 23                	jmp    800e60 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  800e3d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e40:	8d 50 01             	lea    0x1(%eax),%edx
  800e43:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800e46:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800e49:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e4c:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  800e4f:	8a 12                	mov    (%edx),%dl
  800e51:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  800e53:	8b 45 10             	mov    0x10(%ebp),%eax
  800e56:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e59:	89 55 10             	mov    %edx,0x10(%ebp)
  800e5c:	85 c0                	test   %eax,%eax
  800e5e:	75 dd                	jne    800e3d <memmove+0x54>
			*d++ = *s++;

	return dst;
  800e60:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800e63:	c9                   	leave  
  800e64:	c3                   	ret    

00800e65 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  800e65:	55                   	push   %ebp
  800e66:	89 e5                	mov    %esp,%ebp
  800e68:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  800e6b:	8b 45 08             	mov    0x8(%ebp),%eax
  800e6e:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  800e71:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e74:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  800e77:	eb 2a                	jmp    800ea3 <memcmp+0x3e>
		if (*s1 != *s2)
  800e79:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e7c:	8a 10                	mov    (%eax),%dl
  800e7e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e81:	8a 00                	mov    (%eax),%al
  800e83:	38 c2                	cmp    %al,%dl
  800e85:	74 16                	je     800e9d <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  800e87:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e8a:	8a 00                	mov    (%eax),%al
  800e8c:	0f b6 d0             	movzbl %al,%edx
  800e8f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e92:	8a 00                	mov    (%eax),%al
  800e94:	0f b6 c0             	movzbl %al,%eax
  800e97:	29 c2                	sub    %eax,%edx
  800e99:	89 d0                	mov    %edx,%eax
  800e9b:	eb 18                	jmp    800eb5 <memcmp+0x50>
		s1++, s2++;
  800e9d:	ff 45 fc             	incl   -0x4(%ebp)
  800ea0:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  800ea3:	8b 45 10             	mov    0x10(%ebp),%eax
  800ea6:	8d 50 ff             	lea    -0x1(%eax),%edx
  800ea9:	89 55 10             	mov    %edx,0x10(%ebp)
  800eac:	85 c0                	test   %eax,%eax
  800eae:	75 c9                	jne    800e79 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  800eb0:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800eb5:	c9                   	leave  
  800eb6:	c3                   	ret    

00800eb7 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  800eb7:	55                   	push   %ebp
  800eb8:	89 e5                	mov    %esp,%ebp
  800eba:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  800ebd:	8b 55 08             	mov    0x8(%ebp),%edx
  800ec0:	8b 45 10             	mov    0x10(%ebp),%eax
  800ec3:	01 d0                	add    %edx,%eax
  800ec5:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  800ec8:	eb 15                	jmp    800edf <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  800eca:	8b 45 08             	mov    0x8(%ebp),%eax
  800ecd:	8a 00                	mov    (%eax),%al
  800ecf:	0f b6 d0             	movzbl %al,%edx
  800ed2:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ed5:	0f b6 c0             	movzbl %al,%eax
  800ed8:	39 c2                	cmp    %eax,%edx
  800eda:	74 0d                	je     800ee9 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  800edc:	ff 45 08             	incl   0x8(%ebp)
  800edf:	8b 45 08             	mov    0x8(%ebp),%eax
  800ee2:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  800ee5:	72 e3                	jb     800eca <memfind+0x13>
  800ee7:	eb 01                	jmp    800eea <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  800ee9:	90                   	nop
	return (void *) s;
  800eea:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800eed:	c9                   	leave  
  800eee:	c3                   	ret    

00800eef <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  800eef:	55                   	push   %ebp
  800ef0:	89 e5                	mov    %esp,%ebp
  800ef2:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  800ef5:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  800efc:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  800f03:	eb 03                	jmp    800f08 <strtol+0x19>
		s++;
  800f05:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  800f08:	8b 45 08             	mov    0x8(%ebp),%eax
  800f0b:	8a 00                	mov    (%eax),%al
  800f0d:	3c 20                	cmp    $0x20,%al
  800f0f:	74 f4                	je     800f05 <strtol+0x16>
  800f11:	8b 45 08             	mov    0x8(%ebp),%eax
  800f14:	8a 00                	mov    (%eax),%al
  800f16:	3c 09                	cmp    $0x9,%al
  800f18:	74 eb                	je     800f05 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  800f1a:	8b 45 08             	mov    0x8(%ebp),%eax
  800f1d:	8a 00                	mov    (%eax),%al
  800f1f:	3c 2b                	cmp    $0x2b,%al
  800f21:	75 05                	jne    800f28 <strtol+0x39>
		s++;
  800f23:	ff 45 08             	incl   0x8(%ebp)
  800f26:	eb 13                	jmp    800f3b <strtol+0x4c>
	else if (*s == '-')
  800f28:	8b 45 08             	mov    0x8(%ebp),%eax
  800f2b:	8a 00                	mov    (%eax),%al
  800f2d:	3c 2d                	cmp    $0x2d,%al
  800f2f:	75 0a                	jne    800f3b <strtol+0x4c>
		s++, neg = 1;
  800f31:	ff 45 08             	incl   0x8(%ebp)
  800f34:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  800f3b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f3f:	74 06                	je     800f47 <strtol+0x58>
  800f41:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  800f45:	75 20                	jne    800f67 <strtol+0x78>
  800f47:	8b 45 08             	mov    0x8(%ebp),%eax
  800f4a:	8a 00                	mov    (%eax),%al
  800f4c:	3c 30                	cmp    $0x30,%al
  800f4e:	75 17                	jne    800f67 <strtol+0x78>
  800f50:	8b 45 08             	mov    0x8(%ebp),%eax
  800f53:	40                   	inc    %eax
  800f54:	8a 00                	mov    (%eax),%al
  800f56:	3c 78                	cmp    $0x78,%al
  800f58:	75 0d                	jne    800f67 <strtol+0x78>
		s += 2, base = 16;
  800f5a:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  800f5e:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  800f65:	eb 28                	jmp    800f8f <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  800f67:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f6b:	75 15                	jne    800f82 <strtol+0x93>
  800f6d:	8b 45 08             	mov    0x8(%ebp),%eax
  800f70:	8a 00                	mov    (%eax),%al
  800f72:	3c 30                	cmp    $0x30,%al
  800f74:	75 0c                	jne    800f82 <strtol+0x93>
		s++, base = 8;
  800f76:	ff 45 08             	incl   0x8(%ebp)
  800f79:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  800f80:	eb 0d                	jmp    800f8f <strtol+0xa0>
	else if (base == 0)
  800f82:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f86:	75 07                	jne    800f8f <strtol+0xa0>
		base = 10;
  800f88:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  800f8f:	8b 45 08             	mov    0x8(%ebp),%eax
  800f92:	8a 00                	mov    (%eax),%al
  800f94:	3c 2f                	cmp    $0x2f,%al
  800f96:	7e 19                	jle    800fb1 <strtol+0xc2>
  800f98:	8b 45 08             	mov    0x8(%ebp),%eax
  800f9b:	8a 00                	mov    (%eax),%al
  800f9d:	3c 39                	cmp    $0x39,%al
  800f9f:	7f 10                	jg     800fb1 <strtol+0xc2>
			dig = *s - '0';
  800fa1:	8b 45 08             	mov    0x8(%ebp),%eax
  800fa4:	8a 00                	mov    (%eax),%al
  800fa6:	0f be c0             	movsbl %al,%eax
  800fa9:	83 e8 30             	sub    $0x30,%eax
  800fac:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800faf:	eb 42                	jmp    800ff3 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  800fb1:	8b 45 08             	mov    0x8(%ebp),%eax
  800fb4:	8a 00                	mov    (%eax),%al
  800fb6:	3c 60                	cmp    $0x60,%al
  800fb8:	7e 19                	jle    800fd3 <strtol+0xe4>
  800fba:	8b 45 08             	mov    0x8(%ebp),%eax
  800fbd:	8a 00                	mov    (%eax),%al
  800fbf:	3c 7a                	cmp    $0x7a,%al
  800fc1:	7f 10                	jg     800fd3 <strtol+0xe4>
			dig = *s - 'a' + 10;
  800fc3:	8b 45 08             	mov    0x8(%ebp),%eax
  800fc6:	8a 00                	mov    (%eax),%al
  800fc8:	0f be c0             	movsbl %al,%eax
  800fcb:	83 e8 57             	sub    $0x57,%eax
  800fce:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800fd1:	eb 20                	jmp    800ff3 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  800fd3:	8b 45 08             	mov    0x8(%ebp),%eax
  800fd6:	8a 00                	mov    (%eax),%al
  800fd8:	3c 40                	cmp    $0x40,%al
  800fda:	7e 39                	jle    801015 <strtol+0x126>
  800fdc:	8b 45 08             	mov    0x8(%ebp),%eax
  800fdf:	8a 00                	mov    (%eax),%al
  800fe1:	3c 5a                	cmp    $0x5a,%al
  800fe3:	7f 30                	jg     801015 <strtol+0x126>
			dig = *s - 'A' + 10;
  800fe5:	8b 45 08             	mov    0x8(%ebp),%eax
  800fe8:	8a 00                	mov    (%eax),%al
  800fea:	0f be c0             	movsbl %al,%eax
  800fed:	83 e8 37             	sub    $0x37,%eax
  800ff0:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  800ff3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800ff6:	3b 45 10             	cmp    0x10(%ebp),%eax
  800ff9:	7d 19                	jge    801014 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  800ffb:	ff 45 08             	incl   0x8(%ebp)
  800ffe:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801001:	0f af 45 10          	imul   0x10(%ebp),%eax
  801005:	89 c2                	mov    %eax,%edx
  801007:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80100a:	01 d0                	add    %edx,%eax
  80100c:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  80100f:	e9 7b ff ff ff       	jmp    800f8f <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801014:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801015:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801019:	74 08                	je     801023 <strtol+0x134>
		*endptr = (char *) s;
  80101b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80101e:	8b 55 08             	mov    0x8(%ebp),%edx
  801021:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801023:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801027:	74 07                	je     801030 <strtol+0x141>
  801029:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80102c:	f7 d8                	neg    %eax
  80102e:	eb 03                	jmp    801033 <strtol+0x144>
  801030:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801033:	c9                   	leave  
  801034:	c3                   	ret    

00801035 <ltostr>:

void
ltostr(long value, char *str)
{
  801035:	55                   	push   %ebp
  801036:	89 e5                	mov    %esp,%ebp
  801038:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  80103b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801042:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801049:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80104d:	79 13                	jns    801062 <ltostr+0x2d>
	{
		neg = 1;
  80104f:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801056:	8b 45 0c             	mov    0xc(%ebp),%eax
  801059:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  80105c:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  80105f:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801062:	8b 45 08             	mov    0x8(%ebp),%eax
  801065:	b9 0a 00 00 00       	mov    $0xa,%ecx
  80106a:	99                   	cltd   
  80106b:	f7 f9                	idiv   %ecx
  80106d:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801070:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801073:	8d 50 01             	lea    0x1(%eax),%edx
  801076:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801079:	89 c2                	mov    %eax,%edx
  80107b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80107e:	01 d0                	add    %edx,%eax
  801080:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801083:	83 c2 30             	add    $0x30,%edx
  801086:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801088:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80108b:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801090:	f7 e9                	imul   %ecx
  801092:	c1 fa 02             	sar    $0x2,%edx
  801095:	89 c8                	mov    %ecx,%eax
  801097:	c1 f8 1f             	sar    $0x1f,%eax
  80109a:	29 c2                	sub    %eax,%edx
  80109c:	89 d0                	mov    %edx,%eax
  80109e:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8010a1:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8010a5:	75 bb                	jne    801062 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  8010a7:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  8010ae:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010b1:	48                   	dec    %eax
  8010b2:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  8010b5:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8010b9:	74 3d                	je     8010f8 <ltostr+0xc3>
		start = 1 ;
  8010bb:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8010c2:	eb 34                	jmp    8010f8 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8010c4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010c7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010ca:	01 d0                	add    %edx,%eax
  8010cc:	8a 00                	mov    (%eax),%al
  8010ce:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8010d1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010d4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010d7:	01 c2                	add    %eax,%edx
  8010d9:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8010dc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010df:	01 c8                	add    %ecx,%eax
  8010e1:	8a 00                	mov    (%eax),%al
  8010e3:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  8010e5:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8010e8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010eb:	01 c2                	add    %eax,%edx
  8010ed:	8a 45 eb             	mov    -0x15(%ebp),%al
  8010f0:	88 02                	mov    %al,(%edx)
		start++ ;
  8010f2:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8010f5:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8010f8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8010fb:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8010fe:	7c c4                	jl     8010c4 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801100:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801103:	8b 45 0c             	mov    0xc(%ebp),%eax
  801106:	01 d0                	add    %edx,%eax
  801108:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  80110b:	90                   	nop
  80110c:	c9                   	leave  
  80110d:	c3                   	ret    

0080110e <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  80110e:	55                   	push   %ebp
  80110f:	89 e5                	mov    %esp,%ebp
  801111:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801114:	ff 75 08             	pushl  0x8(%ebp)
  801117:	e8 c4 f9 ff ff       	call   800ae0 <strlen>
  80111c:	83 c4 04             	add    $0x4,%esp
  80111f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801122:	ff 75 0c             	pushl  0xc(%ebp)
  801125:	e8 b6 f9 ff ff       	call   800ae0 <strlen>
  80112a:	83 c4 04             	add    $0x4,%esp
  80112d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801130:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801137:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80113e:	eb 17                	jmp    801157 <strcconcat+0x49>
		final[s] = str1[s] ;
  801140:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801143:	8b 45 10             	mov    0x10(%ebp),%eax
  801146:	01 c2                	add    %eax,%edx
  801148:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80114b:	8b 45 08             	mov    0x8(%ebp),%eax
  80114e:	01 c8                	add    %ecx,%eax
  801150:	8a 00                	mov    (%eax),%al
  801152:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801154:	ff 45 fc             	incl   -0x4(%ebp)
  801157:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80115a:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80115d:	7c e1                	jl     801140 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  80115f:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801166:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  80116d:	eb 1f                	jmp    80118e <strcconcat+0x80>
		final[s++] = str2[i] ;
  80116f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801172:	8d 50 01             	lea    0x1(%eax),%edx
  801175:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801178:	89 c2                	mov    %eax,%edx
  80117a:	8b 45 10             	mov    0x10(%ebp),%eax
  80117d:	01 c2                	add    %eax,%edx
  80117f:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801182:	8b 45 0c             	mov    0xc(%ebp),%eax
  801185:	01 c8                	add    %ecx,%eax
  801187:	8a 00                	mov    (%eax),%al
  801189:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  80118b:	ff 45 f8             	incl   -0x8(%ebp)
  80118e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801191:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801194:	7c d9                	jl     80116f <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801196:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801199:	8b 45 10             	mov    0x10(%ebp),%eax
  80119c:	01 d0                	add    %edx,%eax
  80119e:	c6 00 00             	movb   $0x0,(%eax)
}
  8011a1:	90                   	nop
  8011a2:	c9                   	leave  
  8011a3:	c3                   	ret    

008011a4 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  8011a4:	55                   	push   %ebp
  8011a5:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  8011a7:	8b 45 14             	mov    0x14(%ebp),%eax
  8011aa:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  8011b0:	8b 45 14             	mov    0x14(%ebp),%eax
  8011b3:	8b 00                	mov    (%eax),%eax
  8011b5:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8011bc:	8b 45 10             	mov    0x10(%ebp),%eax
  8011bf:	01 d0                	add    %edx,%eax
  8011c1:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8011c7:	eb 0c                	jmp    8011d5 <strsplit+0x31>
			*string++ = 0;
  8011c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8011cc:	8d 50 01             	lea    0x1(%eax),%edx
  8011cf:	89 55 08             	mov    %edx,0x8(%ebp)
  8011d2:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8011d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8011d8:	8a 00                	mov    (%eax),%al
  8011da:	84 c0                	test   %al,%al
  8011dc:	74 18                	je     8011f6 <strsplit+0x52>
  8011de:	8b 45 08             	mov    0x8(%ebp),%eax
  8011e1:	8a 00                	mov    (%eax),%al
  8011e3:	0f be c0             	movsbl %al,%eax
  8011e6:	50                   	push   %eax
  8011e7:	ff 75 0c             	pushl  0xc(%ebp)
  8011ea:	e8 83 fa ff ff       	call   800c72 <strchr>
  8011ef:	83 c4 08             	add    $0x8,%esp
  8011f2:	85 c0                	test   %eax,%eax
  8011f4:	75 d3                	jne    8011c9 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  8011f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8011f9:	8a 00                	mov    (%eax),%al
  8011fb:	84 c0                	test   %al,%al
  8011fd:	74 5a                	je     801259 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  8011ff:	8b 45 14             	mov    0x14(%ebp),%eax
  801202:	8b 00                	mov    (%eax),%eax
  801204:	83 f8 0f             	cmp    $0xf,%eax
  801207:	75 07                	jne    801210 <strsplit+0x6c>
		{
			return 0;
  801209:	b8 00 00 00 00       	mov    $0x0,%eax
  80120e:	eb 66                	jmp    801276 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801210:	8b 45 14             	mov    0x14(%ebp),%eax
  801213:	8b 00                	mov    (%eax),%eax
  801215:	8d 48 01             	lea    0x1(%eax),%ecx
  801218:	8b 55 14             	mov    0x14(%ebp),%edx
  80121b:	89 0a                	mov    %ecx,(%edx)
  80121d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801224:	8b 45 10             	mov    0x10(%ebp),%eax
  801227:	01 c2                	add    %eax,%edx
  801229:	8b 45 08             	mov    0x8(%ebp),%eax
  80122c:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  80122e:	eb 03                	jmp    801233 <strsplit+0x8f>
			string++;
  801230:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801233:	8b 45 08             	mov    0x8(%ebp),%eax
  801236:	8a 00                	mov    (%eax),%al
  801238:	84 c0                	test   %al,%al
  80123a:	74 8b                	je     8011c7 <strsplit+0x23>
  80123c:	8b 45 08             	mov    0x8(%ebp),%eax
  80123f:	8a 00                	mov    (%eax),%al
  801241:	0f be c0             	movsbl %al,%eax
  801244:	50                   	push   %eax
  801245:	ff 75 0c             	pushl  0xc(%ebp)
  801248:	e8 25 fa ff ff       	call   800c72 <strchr>
  80124d:	83 c4 08             	add    $0x8,%esp
  801250:	85 c0                	test   %eax,%eax
  801252:	74 dc                	je     801230 <strsplit+0x8c>
			string++;
	}
  801254:	e9 6e ff ff ff       	jmp    8011c7 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801259:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  80125a:	8b 45 14             	mov    0x14(%ebp),%eax
  80125d:	8b 00                	mov    (%eax),%eax
  80125f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801266:	8b 45 10             	mov    0x10(%ebp),%eax
  801269:	01 d0                	add    %edx,%eax
  80126b:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801271:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801276:	c9                   	leave  
  801277:	c3                   	ret    

00801278 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801278:	55                   	push   %ebp
  801279:	89 e5                	mov    %esp,%ebp
  80127b:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  80127e:	8b 45 08             	mov    0x8(%ebp),%eax
  801281:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801284:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80128b:	eb 4a                	jmp    8012d7 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  80128d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801290:	8b 45 08             	mov    0x8(%ebp),%eax
  801293:	01 c2                	add    %eax,%edx
  801295:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801298:	8b 45 0c             	mov    0xc(%ebp),%eax
  80129b:	01 c8                	add    %ecx,%eax
  80129d:	8a 00                	mov    (%eax),%al
  80129f:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  8012a1:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8012a4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012a7:	01 d0                	add    %edx,%eax
  8012a9:	8a 00                	mov    (%eax),%al
  8012ab:	3c 40                	cmp    $0x40,%al
  8012ad:	7e 25                	jle    8012d4 <str2lower+0x5c>
  8012af:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8012b2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012b5:	01 d0                	add    %edx,%eax
  8012b7:	8a 00                	mov    (%eax),%al
  8012b9:	3c 5a                	cmp    $0x5a,%al
  8012bb:	7f 17                	jg     8012d4 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8012bd:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8012c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8012c3:	01 d0                	add    %edx,%eax
  8012c5:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8012c8:	8b 55 08             	mov    0x8(%ebp),%edx
  8012cb:	01 ca                	add    %ecx,%edx
  8012cd:	8a 12                	mov    (%edx),%dl
  8012cf:	83 c2 20             	add    $0x20,%edx
  8012d2:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8012d4:	ff 45 fc             	incl   -0x4(%ebp)
  8012d7:	ff 75 0c             	pushl  0xc(%ebp)
  8012da:	e8 01 f8 ff ff       	call   800ae0 <strlen>
  8012df:	83 c4 04             	add    $0x4,%esp
  8012e2:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8012e5:	7f a6                	jg     80128d <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  8012e7:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8012ea:	c9                   	leave  
  8012eb:	c3                   	ret    

008012ec <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8012ec:	55                   	push   %ebp
  8012ed:	89 e5                	mov    %esp,%ebp
  8012ef:	57                   	push   %edi
  8012f0:	56                   	push   %esi
  8012f1:	53                   	push   %ebx
  8012f2:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8012f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8012f8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8012fb:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8012fe:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801301:	8b 7d 18             	mov    0x18(%ebp),%edi
  801304:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801307:	cd 30                	int    $0x30
  801309:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  80130c:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80130f:	83 c4 10             	add    $0x10,%esp
  801312:	5b                   	pop    %ebx
  801313:	5e                   	pop    %esi
  801314:	5f                   	pop    %edi
  801315:	5d                   	pop    %ebp
  801316:	c3                   	ret    

00801317 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801317:	55                   	push   %ebp
  801318:	89 e5                	mov    %esp,%ebp
  80131a:	83 ec 04             	sub    $0x4,%esp
  80131d:	8b 45 10             	mov    0x10(%ebp),%eax
  801320:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801323:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801326:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80132a:	8b 45 08             	mov    0x8(%ebp),%eax
  80132d:	6a 00                	push   $0x0
  80132f:	51                   	push   %ecx
  801330:	52                   	push   %edx
  801331:	ff 75 0c             	pushl  0xc(%ebp)
  801334:	50                   	push   %eax
  801335:	6a 00                	push   $0x0
  801337:	e8 b0 ff ff ff       	call   8012ec <syscall>
  80133c:	83 c4 18             	add    $0x18,%esp
}
  80133f:	90                   	nop
  801340:	c9                   	leave  
  801341:	c3                   	ret    

00801342 <sys_cgetc>:

int
sys_cgetc(void)
{
  801342:	55                   	push   %ebp
  801343:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801345:	6a 00                	push   $0x0
  801347:	6a 00                	push   $0x0
  801349:	6a 00                	push   $0x0
  80134b:	6a 00                	push   $0x0
  80134d:	6a 00                	push   $0x0
  80134f:	6a 02                	push   $0x2
  801351:	e8 96 ff ff ff       	call   8012ec <syscall>
  801356:	83 c4 18             	add    $0x18,%esp
}
  801359:	c9                   	leave  
  80135a:	c3                   	ret    

0080135b <sys_lock_cons>:

void sys_lock_cons(void)
{
  80135b:	55                   	push   %ebp
  80135c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  80135e:	6a 00                	push   $0x0
  801360:	6a 00                	push   $0x0
  801362:	6a 00                	push   $0x0
  801364:	6a 00                	push   $0x0
  801366:	6a 00                	push   $0x0
  801368:	6a 03                	push   $0x3
  80136a:	e8 7d ff ff ff       	call   8012ec <syscall>
  80136f:	83 c4 18             	add    $0x18,%esp
}
  801372:	90                   	nop
  801373:	c9                   	leave  
  801374:	c3                   	ret    

00801375 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801375:	55                   	push   %ebp
  801376:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801378:	6a 00                	push   $0x0
  80137a:	6a 00                	push   $0x0
  80137c:	6a 00                	push   $0x0
  80137e:	6a 00                	push   $0x0
  801380:	6a 00                	push   $0x0
  801382:	6a 04                	push   $0x4
  801384:	e8 63 ff ff ff       	call   8012ec <syscall>
  801389:	83 c4 18             	add    $0x18,%esp
}
  80138c:	90                   	nop
  80138d:	c9                   	leave  
  80138e:	c3                   	ret    

0080138f <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  80138f:	55                   	push   %ebp
  801390:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801392:	8b 55 0c             	mov    0xc(%ebp),%edx
  801395:	8b 45 08             	mov    0x8(%ebp),%eax
  801398:	6a 00                	push   $0x0
  80139a:	6a 00                	push   $0x0
  80139c:	6a 00                	push   $0x0
  80139e:	52                   	push   %edx
  80139f:	50                   	push   %eax
  8013a0:	6a 08                	push   $0x8
  8013a2:	e8 45 ff ff ff       	call   8012ec <syscall>
  8013a7:	83 c4 18             	add    $0x18,%esp
}
  8013aa:	c9                   	leave  
  8013ab:	c3                   	ret    

008013ac <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8013ac:	55                   	push   %ebp
  8013ad:	89 e5                	mov    %esp,%ebp
  8013af:	56                   	push   %esi
  8013b0:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8013b1:	8b 75 18             	mov    0x18(%ebp),%esi
  8013b4:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8013b7:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8013ba:	8b 55 0c             	mov    0xc(%ebp),%edx
  8013bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8013c0:	56                   	push   %esi
  8013c1:	53                   	push   %ebx
  8013c2:	51                   	push   %ecx
  8013c3:	52                   	push   %edx
  8013c4:	50                   	push   %eax
  8013c5:	6a 09                	push   $0x9
  8013c7:	e8 20 ff ff ff       	call   8012ec <syscall>
  8013cc:	83 c4 18             	add    $0x18,%esp
}
  8013cf:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8013d2:	5b                   	pop    %ebx
  8013d3:	5e                   	pop    %esi
  8013d4:	5d                   	pop    %ebp
  8013d5:	c3                   	ret    

008013d6 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8013d6:	55                   	push   %ebp
  8013d7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8013d9:	6a 00                	push   $0x0
  8013db:	6a 00                	push   $0x0
  8013dd:	6a 00                	push   $0x0
  8013df:	6a 00                	push   $0x0
  8013e1:	ff 75 08             	pushl  0x8(%ebp)
  8013e4:	6a 0a                	push   $0xa
  8013e6:	e8 01 ff ff ff       	call   8012ec <syscall>
  8013eb:	83 c4 18             	add    $0x18,%esp
}
  8013ee:	c9                   	leave  
  8013ef:	c3                   	ret    

008013f0 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8013f0:	55                   	push   %ebp
  8013f1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8013f3:	6a 00                	push   $0x0
  8013f5:	6a 00                	push   $0x0
  8013f7:	6a 00                	push   $0x0
  8013f9:	ff 75 0c             	pushl  0xc(%ebp)
  8013fc:	ff 75 08             	pushl  0x8(%ebp)
  8013ff:	6a 0b                	push   $0xb
  801401:	e8 e6 fe ff ff       	call   8012ec <syscall>
  801406:	83 c4 18             	add    $0x18,%esp
}
  801409:	c9                   	leave  
  80140a:	c3                   	ret    

0080140b <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  80140b:	55                   	push   %ebp
  80140c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  80140e:	6a 00                	push   $0x0
  801410:	6a 00                	push   $0x0
  801412:	6a 00                	push   $0x0
  801414:	6a 00                	push   $0x0
  801416:	6a 00                	push   $0x0
  801418:	6a 0c                	push   $0xc
  80141a:	e8 cd fe ff ff       	call   8012ec <syscall>
  80141f:	83 c4 18             	add    $0x18,%esp
}
  801422:	c9                   	leave  
  801423:	c3                   	ret    

00801424 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801424:	55                   	push   %ebp
  801425:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801427:	6a 00                	push   $0x0
  801429:	6a 00                	push   $0x0
  80142b:	6a 00                	push   $0x0
  80142d:	6a 00                	push   $0x0
  80142f:	6a 00                	push   $0x0
  801431:	6a 0d                	push   $0xd
  801433:	e8 b4 fe ff ff       	call   8012ec <syscall>
  801438:	83 c4 18             	add    $0x18,%esp
}
  80143b:	c9                   	leave  
  80143c:	c3                   	ret    

0080143d <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  80143d:	55                   	push   %ebp
  80143e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801440:	6a 00                	push   $0x0
  801442:	6a 00                	push   $0x0
  801444:	6a 00                	push   $0x0
  801446:	6a 00                	push   $0x0
  801448:	6a 00                	push   $0x0
  80144a:	6a 0e                	push   $0xe
  80144c:	e8 9b fe ff ff       	call   8012ec <syscall>
  801451:	83 c4 18             	add    $0x18,%esp
}
  801454:	c9                   	leave  
  801455:	c3                   	ret    

00801456 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801456:	55                   	push   %ebp
  801457:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801459:	6a 00                	push   $0x0
  80145b:	6a 00                	push   $0x0
  80145d:	6a 00                	push   $0x0
  80145f:	6a 00                	push   $0x0
  801461:	6a 00                	push   $0x0
  801463:	6a 0f                	push   $0xf
  801465:	e8 82 fe ff ff       	call   8012ec <syscall>
  80146a:	83 c4 18             	add    $0x18,%esp
}
  80146d:	c9                   	leave  
  80146e:	c3                   	ret    

0080146f <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  80146f:	55                   	push   %ebp
  801470:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801472:	6a 00                	push   $0x0
  801474:	6a 00                	push   $0x0
  801476:	6a 00                	push   $0x0
  801478:	6a 00                	push   $0x0
  80147a:	ff 75 08             	pushl  0x8(%ebp)
  80147d:	6a 10                	push   $0x10
  80147f:	e8 68 fe ff ff       	call   8012ec <syscall>
  801484:	83 c4 18             	add    $0x18,%esp
}
  801487:	c9                   	leave  
  801488:	c3                   	ret    

00801489 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801489:	55                   	push   %ebp
  80148a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  80148c:	6a 00                	push   $0x0
  80148e:	6a 00                	push   $0x0
  801490:	6a 00                	push   $0x0
  801492:	6a 00                	push   $0x0
  801494:	6a 00                	push   $0x0
  801496:	6a 11                	push   $0x11
  801498:	e8 4f fe ff ff       	call   8012ec <syscall>
  80149d:	83 c4 18             	add    $0x18,%esp
}
  8014a0:	90                   	nop
  8014a1:	c9                   	leave  
  8014a2:	c3                   	ret    

008014a3 <sys_cputc>:

void
sys_cputc(const char c)
{
  8014a3:	55                   	push   %ebp
  8014a4:	89 e5                	mov    %esp,%ebp
  8014a6:	83 ec 04             	sub    $0x4,%esp
  8014a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8014ac:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8014af:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8014b3:	6a 00                	push   $0x0
  8014b5:	6a 00                	push   $0x0
  8014b7:	6a 00                	push   $0x0
  8014b9:	6a 00                	push   $0x0
  8014bb:	50                   	push   %eax
  8014bc:	6a 01                	push   $0x1
  8014be:	e8 29 fe ff ff       	call   8012ec <syscall>
  8014c3:	83 c4 18             	add    $0x18,%esp
}
  8014c6:	90                   	nop
  8014c7:	c9                   	leave  
  8014c8:	c3                   	ret    

008014c9 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8014c9:	55                   	push   %ebp
  8014ca:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8014cc:	6a 00                	push   $0x0
  8014ce:	6a 00                	push   $0x0
  8014d0:	6a 00                	push   $0x0
  8014d2:	6a 00                	push   $0x0
  8014d4:	6a 00                	push   $0x0
  8014d6:	6a 14                	push   $0x14
  8014d8:	e8 0f fe ff ff       	call   8012ec <syscall>
  8014dd:	83 c4 18             	add    $0x18,%esp
}
  8014e0:	90                   	nop
  8014e1:	c9                   	leave  
  8014e2:	c3                   	ret    

008014e3 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8014e3:	55                   	push   %ebp
  8014e4:	89 e5                	mov    %esp,%ebp
  8014e6:	83 ec 04             	sub    $0x4,%esp
  8014e9:	8b 45 10             	mov    0x10(%ebp),%eax
  8014ec:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8014ef:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8014f2:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8014f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8014f9:	6a 00                	push   $0x0
  8014fb:	51                   	push   %ecx
  8014fc:	52                   	push   %edx
  8014fd:	ff 75 0c             	pushl  0xc(%ebp)
  801500:	50                   	push   %eax
  801501:	6a 15                	push   $0x15
  801503:	e8 e4 fd ff ff       	call   8012ec <syscall>
  801508:	83 c4 18             	add    $0x18,%esp
}
  80150b:	c9                   	leave  
  80150c:	c3                   	ret    

0080150d <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  80150d:	55                   	push   %ebp
  80150e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801510:	8b 55 10             	mov    0x10(%ebp),%edx
  801513:	8b 45 0c             	mov    0xc(%ebp),%eax
  801516:	6a 00                	push   $0x0
  801518:	6a 00                	push   $0x0
  80151a:	52                   	push   %edx
  80151b:	50                   	push   %eax
  80151c:	ff 75 08             	pushl  0x8(%ebp)
  80151f:	6a 16                	push   $0x16
  801521:	e8 c6 fd ff ff       	call   8012ec <syscall>
  801526:	83 c4 18             	add    $0x18,%esp
}
  801529:	c9                   	leave  
  80152a:	c3                   	ret    

0080152b <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  80152b:	55                   	push   %ebp
  80152c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80152e:	8b 55 0c             	mov    0xc(%ebp),%edx
  801531:	8b 45 08             	mov    0x8(%ebp),%eax
  801534:	6a 00                	push   $0x0
  801536:	6a 00                	push   $0x0
  801538:	6a 00                	push   $0x0
  80153a:	52                   	push   %edx
  80153b:	50                   	push   %eax
  80153c:	6a 17                	push   $0x17
  80153e:	e8 a9 fd ff ff       	call   8012ec <syscall>
  801543:	83 c4 18             	add    $0x18,%esp
}
  801546:	c9                   	leave  
  801547:	c3                   	ret    

00801548 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801548:	55                   	push   %ebp
  801549:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80154b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80154e:	8b 45 08             	mov    0x8(%ebp),%eax
  801551:	6a 00                	push   $0x0
  801553:	6a 00                	push   $0x0
  801555:	6a 00                	push   $0x0
  801557:	52                   	push   %edx
  801558:	50                   	push   %eax
  801559:	6a 18                	push   $0x18
  80155b:	e8 8c fd ff ff       	call   8012ec <syscall>
  801560:	83 c4 18             	add    $0x18,%esp
}
  801563:	c9                   	leave  
  801564:	c3                   	ret    

00801565 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801565:	55                   	push   %ebp
  801566:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801568:	8b 45 08             	mov    0x8(%ebp),%eax
  80156b:	6a 00                	push   $0x0
  80156d:	ff 75 14             	pushl  0x14(%ebp)
  801570:	ff 75 10             	pushl  0x10(%ebp)
  801573:	ff 75 0c             	pushl  0xc(%ebp)
  801576:	50                   	push   %eax
  801577:	6a 19                	push   $0x19
  801579:	e8 6e fd ff ff       	call   8012ec <syscall>
  80157e:	83 c4 18             	add    $0x18,%esp
}
  801581:	c9                   	leave  
  801582:	c3                   	ret    

00801583 <sys_run_env>:

void sys_run_env(int32 envId)
{
  801583:	55                   	push   %ebp
  801584:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801586:	8b 45 08             	mov    0x8(%ebp),%eax
  801589:	6a 00                	push   $0x0
  80158b:	6a 00                	push   $0x0
  80158d:	6a 00                	push   $0x0
  80158f:	6a 00                	push   $0x0
  801591:	50                   	push   %eax
  801592:	6a 1a                	push   $0x1a
  801594:	e8 53 fd ff ff       	call   8012ec <syscall>
  801599:	83 c4 18             	add    $0x18,%esp
}
  80159c:	90                   	nop
  80159d:	c9                   	leave  
  80159e:	c3                   	ret    

0080159f <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  80159f:	55                   	push   %ebp
  8015a0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8015a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8015a5:	6a 00                	push   $0x0
  8015a7:	6a 00                	push   $0x0
  8015a9:	6a 00                	push   $0x0
  8015ab:	6a 00                	push   $0x0
  8015ad:	50                   	push   %eax
  8015ae:	6a 1b                	push   $0x1b
  8015b0:	e8 37 fd ff ff       	call   8012ec <syscall>
  8015b5:	83 c4 18             	add    $0x18,%esp
}
  8015b8:	c9                   	leave  
  8015b9:	c3                   	ret    

008015ba <sys_getenvid>:

int32 sys_getenvid(void)
{
  8015ba:	55                   	push   %ebp
  8015bb:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8015bd:	6a 00                	push   $0x0
  8015bf:	6a 00                	push   $0x0
  8015c1:	6a 00                	push   $0x0
  8015c3:	6a 00                	push   $0x0
  8015c5:	6a 00                	push   $0x0
  8015c7:	6a 05                	push   $0x5
  8015c9:	e8 1e fd ff ff       	call   8012ec <syscall>
  8015ce:	83 c4 18             	add    $0x18,%esp
}
  8015d1:	c9                   	leave  
  8015d2:	c3                   	ret    

008015d3 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8015d3:	55                   	push   %ebp
  8015d4:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8015d6:	6a 00                	push   $0x0
  8015d8:	6a 00                	push   $0x0
  8015da:	6a 00                	push   $0x0
  8015dc:	6a 00                	push   $0x0
  8015de:	6a 00                	push   $0x0
  8015e0:	6a 06                	push   $0x6
  8015e2:	e8 05 fd ff ff       	call   8012ec <syscall>
  8015e7:	83 c4 18             	add    $0x18,%esp
}
  8015ea:	c9                   	leave  
  8015eb:	c3                   	ret    

008015ec <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8015ec:	55                   	push   %ebp
  8015ed:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8015ef:	6a 00                	push   $0x0
  8015f1:	6a 00                	push   $0x0
  8015f3:	6a 00                	push   $0x0
  8015f5:	6a 00                	push   $0x0
  8015f7:	6a 00                	push   $0x0
  8015f9:	6a 07                	push   $0x7
  8015fb:	e8 ec fc ff ff       	call   8012ec <syscall>
  801600:	83 c4 18             	add    $0x18,%esp
}
  801603:	c9                   	leave  
  801604:	c3                   	ret    

00801605 <sys_exit_env>:


void sys_exit_env(void)
{
  801605:	55                   	push   %ebp
  801606:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801608:	6a 00                	push   $0x0
  80160a:	6a 00                	push   $0x0
  80160c:	6a 00                	push   $0x0
  80160e:	6a 00                	push   $0x0
  801610:	6a 00                	push   $0x0
  801612:	6a 1c                	push   $0x1c
  801614:	e8 d3 fc ff ff       	call   8012ec <syscall>
  801619:	83 c4 18             	add    $0x18,%esp
}
  80161c:	90                   	nop
  80161d:	c9                   	leave  
  80161e:	c3                   	ret    

0080161f <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  80161f:	55                   	push   %ebp
  801620:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801622:	6a 00                	push   $0x0
  801624:	6a 00                	push   $0x0
  801626:	ff 75 10             	pushl  0x10(%ebp)
  801629:	ff 75 0c             	pushl  0xc(%ebp)
  80162c:	ff 75 08             	pushl  0x8(%ebp)
  80162f:	6a 13                	push   $0x13
  801631:	e8 b6 fc ff ff       	call   8012ec <syscall>
  801636:	83 c4 18             	add    $0x18,%esp
	return ;
  801639:	90                   	nop
}
  80163a:	c9                   	leave  
  80163b:	c3                   	ret    

0080163c <sys_rcr2>:
uint32 sys_rcr2()
{
  80163c:	55                   	push   %ebp
  80163d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  80163f:	6a 00                	push   $0x0
  801641:	6a 00                	push   $0x0
  801643:	6a 00                	push   $0x0
  801645:	6a 00                	push   $0x0
  801647:	6a 00                	push   $0x0
  801649:	6a 1e                	push   $0x1e
  80164b:	e8 9c fc ff ff       	call   8012ec <syscall>
  801650:	83 c4 18             	add    $0x18,%esp
}
  801653:	c9                   	leave  
  801654:	c3                   	ret    

00801655 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801655:	55                   	push   %ebp
  801656:	89 e5                	mov    %esp,%ebp
  801658:	83 ec 04             	sub    $0x4,%esp
  80165b:	8b 45 08             	mov    0x8(%ebp),%eax
  80165e:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801661:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801665:	6a 00                	push   $0x0
  801667:	6a 00                	push   $0x0
  801669:	6a 00                	push   $0x0
  80166b:	6a 00                	push   $0x0
  80166d:	50                   	push   %eax
  80166e:	6a 1f                	push   $0x1f
  801670:	e8 77 fc ff ff       	call   8012ec <syscall>
  801675:	83 c4 18             	add    $0x18,%esp
	return ;
  801678:	90                   	nop
}
  801679:	c9                   	leave  
  80167a:	c3                   	ret    

0080167b <rsttst>:
void rsttst()
{
  80167b:	55                   	push   %ebp
  80167c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  80167e:	6a 00                	push   $0x0
  801680:	6a 00                	push   $0x0
  801682:	6a 00                	push   $0x0
  801684:	6a 00                	push   $0x0
  801686:	6a 00                	push   $0x0
  801688:	6a 21                	push   $0x21
  80168a:	e8 5d fc ff ff       	call   8012ec <syscall>
  80168f:	83 c4 18             	add    $0x18,%esp
	return ;
  801692:	90                   	nop
}
  801693:	c9                   	leave  
  801694:	c3                   	ret    

00801695 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801695:	55                   	push   %ebp
  801696:	89 e5                	mov    %esp,%ebp
  801698:	83 ec 04             	sub    $0x4,%esp
  80169b:	8b 45 14             	mov    0x14(%ebp),%eax
  80169e:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8016a1:	8b 55 18             	mov    0x18(%ebp),%edx
  8016a4:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8016a8:	52                   	push   %edx
  8016a9:	50                   	push   %eax
  8016aa:	ff 75 10             	pushl  0x10(%ebp)
  8016ad:	ff 75 0c             	pushl  0xc(%ebp)
  8016b0:	ff 75 08             	pushl  0x8(%ebp)
  8016b3:	6a 20                	push   $0x20
  8016b5:	e8 32 fc ff ff       	call   8012ec <syscall>
  8016ba:	83 c4 18             	add    $0x18,%esp
	return ;
  8016bd:	90                   	nop
}
  8016be:	c9                   	leave  
  8016bf:	c3                   	ret    

008016c0 <chktst>:
void chktst(uint32 n)
{
  8016c0:	55                   	push   %ebp
  8016c1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8016c3:	6a 00                	push   $0x0
  8016c5:	6a 00                	push   $0x0
  8016c7:	6a 00                	push   $0x0
  8016c9:	6a 00                	push   $0x0
  8016cb:	ff 75 08             	pushl  0x8(%ebp)
  8016ce:	6a 22                	push   $0x22
  8016d0:	e8 17 fc ff ff       	call   8012ec <syscall>
  8016d5:	83 c4 18             	add    $0x18,%esp
	return ;
  8016d8:	90                   	nop
}
  8016d9:	c9                   	leave  
  8016da:	c3                   	ret    

008016db <inctst>:

void inctst()
{
  8016db:	55                   	push   %ebp
  8016dc:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  8016de:	6a 00                	push   $0x0
  8016e0:	6a 00                	push   $0x0
  8016e2:	6a 00                	push   $0x0
  8016e4:	6a 00                	push   $0x0
  8016e6:	6a 00                	push   $0x0
  8016e8:	6a 23                	push   $0x23
  8016ea:	e8 fd fb ff ff       	call   8012ec <syscall>
  8016ef:	83 c4 18             	add    $0x18,%esp
	return ;
  8016f2:	90                   	nop
}
  8016f3:	c9                   	leave  
  8016f4:	c3                   	ret    

008016f5 <gettst>:
uint32 gettst()
{
  8016f5:	55                   	push   %ebp
  8016f6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  8016f8:	6a 00                	push   $0x0
  8016fa:	6a 00                	push   $0x0
  8016fc:	6a 00                	push   $0x0
  8016fe:	6a 00                	push   $0x0
  801700:	6a 00                	push   $0x0
  801702:	6a 24                	push   $0x24
  801704:	e8 e3 fb ff ff       	call   8012ec <syscall>
  801709:	83 c4 18             	add    $0x18,%esp
}
  80170c:	c9                   	leave  
  80170d:	c3                   	ret    

0080170e <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  80170e:	55                   	push   %ebp
  80170f:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801711:	6a 00                	push   $0x0
  801713:	6a 00                	push   $0x0
  801715:	6a 00                	push   $0x0
  801717:	6a 00                	push   $0x0
  801719:	6a 00                	push   $0x0
  80171b:	6a 25                	push   $0x25
  80171d:	e8 ca fb ff ff       	call   8012ec <syscall>
  801722:	83 c4 18             	add    $0x18,%esp
  801725:	a3 48 30 80 00       	mov    %eax,0x803048
	return uheapPlaceStrategy ;
  80172a:	a1 48 30 80 00       	mov    0x803048,%eax
}
  80172f:	c9                   	leave  
  801730:	c3                   	ret    

00801731 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801731:	55                   	push   %ebp
  801732:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801734:	8b 45 08             	mov    0x8(%ebp),%eax
  801737:	a3 48 30 80 00       	mov    %eax,0x803048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  80173c:	6a 00                	push   $0x0
  80173e:	6a 00                	push   $0x0
  801740:	6a 00                	push   $0x0
  801742:	6a 00                	push   $0x0
  801744:	ff 75 08             	pushl  0x8(%ebp)
  801747:	6a 26                	push   $0x26
  801749:	e8 9e fb ff ff       	call   8012ec <syscall>
  80174e:	83 c4 18             	add    $0x18,%esp
	return ;
  801751:	90                   	nop
}
  801752:	c9                   	leave  
  801753:	c3                   	ret    

00801754 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801754:	55                   	push   %ebp
  801755:	89 e5                	mov    %esp,%ebp
  801757:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801758:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80175b:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80175e:	8b 55 0c             	mov    0xc(%ebp),%edx
  801761:	8b 45 08             	mov    0x8(%ebp),%eax
  801764:	6a 00                	push   $0x0
  801766:	53                   	push   %ebx
  801767:	51                   	push   %ecx
  801768:	52                   	push   %edx
  801769:	50                   	push   %eax
  80176a:	6a 27                	push   $0x27
  80176c:	e8 7b fb ff ff       	call   8012ec <syscall>
  801771:	83 c4 18             	add    $0x18,%esp
}
  801774:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801777:	c9                   	leave  
  801778:	c3                   	ret    

00801779 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801779:	55                   	push   %ebp
  80177a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  80177c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80177f:	8b 45 08             	mov    0x8(%ebp),%eax
  801782:	6a 00                	push   $0x0
  801784:	6a 00                	push   $0x0
  801786:	6a 00                	push   $0x0
  801788:	52                   	push   %edx
  801789:	50                   	push   %eax
  80178a:	6a 28                	push   $0x28
  80178c:	e8 5b fb ff ff       	call   8012ec <syscall>
  801791:	83 c4 18             	add    $0x18,%esp
}
  801794:	c9                   	leave  
  801795:	c3                   	ret    

00801796 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801796:	55                   	push   %ebp
  801797:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801799:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80179c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80179f:	8b 45 08             	mov    0x8(%ebp),%eax
  8017a2:	6a 00                	push   $0x0
  8017a4:	51                   	push   %ecx
  8017a5:	ff 75 10             	pushl  0x10(%ebp)
  8017a8:	52                   	push   %edx
  8017a9:	50                   	push   %eax
  8017aa:	6a 29                	push   $0x29
  8017ac:	e8 3b fb ff ff       	call   8012ec <syscall>
  8017b1:	83 c4 18             	add    $0x18,%esp
}
  8017b4:	c9                   	leave  
  8017b5:	c3                   	ret    

008017b6 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8017b6:	55                   	push   %ebp
  8017b7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8017b9:	6a 00                	push   $0x0
  8017bb:	6a 00                	push   $0x0
  8017bd:	ff 75 10             	pushl  0x10(%ebp)
  8017c0:	ff 75 0c             	pushl  0xc(%ebp)
  8017c3:	ff 75 08             	pushl  0x8(%ebp)
  8017c6:	6a 12                	push   $0x12
  8017c8:	e8 1f fb ff ff       	call   8012ec <syscall>
  8017cd:	83 c4 18             	add    $0x18,%esp
	return ;
  8017d0:	90                   	nop
}
  8017d1:	c9                   	leave  
  8017d2:	c3                   	ret    

008017d3 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  8017d3:	55                   	push   %ebp
  8017d4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  8017d6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8017dc:	6a 00                	push   $0x0
  8017de:	6a 00                	push   $0x0
  8017e0:	6a 00                	push   $0x0
  8017e2:	52                   	push   %edx
  8017e3:	50                   	push   %eax
  8017e4:	6a 2a                	push   $0x2a
  8017e6:	e8 01 fb ff ff       	call   8012ec <syscall>
  8017eb:	83 c4 18             	add    $0x18,%esp
	return;
  8017ee:	90                   	nop
}
  8017ef:	c9                   	leave  
  8017f0:	c3                   	ret    

008017f1 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  8017f1:	55                   	push   %ebp
  8017f2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  8017f4:	6a 00                	push   $0x0
  8017f6:	6a 00                	push   $0x0
  8017f8:	6a 00                	push   $0x0
  8017fa:	6a 00                	push   $0x0
  8017fc:	6a 00                	push   $0x0
  8017fe:	6a 2b                	push   $0x2b
  801800:	e8 e7 fa ff ff       	call   8012ec <syscall>
  801805:	83 c4 18             	add    $0x18,%esp
}
  801808:	c9                   	leave  
  801809:	c3                   	ret    

0080180a <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  80180a:	55                   	push   %ebp
  80180b:	89 e5                	mov    %esp,%ebp
  80180d:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801810:	83 ec 04             	sub    $0x4,%esp
  801813:	68 08 23 80 00       	push   $0x802308
  801818:	68 0a 01 00 00       	push   $0x10a
  80181d:	68 18 23 80 00       	push   $0x802318
  801822:	e8 38 00 00 00       	call   80185f <_panic>

00801827 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801827:	55                   	push   %ebp
  801828:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  80182a:	6a 00                	push   $0x0
  80182c:	6a 00                	push   $0x0
  80182e:	6a 00                	push   $0x0
  801830:	ff 75 0c             	pushl  0xc(%ebp)
  801833:	ff 75 08             	pushl  0x8(%ebp)
  801836:	6a 33                	push   $0x33
  801838:	e8 af fa ff ff       	call   8012ec <syscall>
  80183d:	83 c4 18             	add    $0x18,%esp
	return;
  801840:	90                   	nop
}
  801841:	c9                   	leave  
  801842:	c3                   	ret    

00801843 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801843:	55                   	push   %ebp
  801844:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801846:	6a 00                	push   $0x0
  801848:	6a 00                	push   $0x0
  80184a:	6a 00                	push   $0x0
  80184c:	ff 75 0c             	pushl  0xc(%ebp)
  80184f:	ff 75 08             	pushl  0x8(%ebp)
  801852:	6a 34                	push   $0x34
  801854:	e8 93 fa ff ff       	call   8012ec <syscall>
  801859:	83 c4 18             	add    $0x18,%esp
	return ;
  80185c:	90                   	nop
}
  80185d:	c9                   	leave  
  80185e:	c3                   	ret    

0080185f <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  80185f:	55                   	push   %ebp
  801860:	89 e5                	mov    %esp,%ebp
  801862:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  801865:	8d 45 10             	lea    0x10(%ebp),%eax
  801868:	83 c0 04             	add    $0x4,%eax
  80186b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  80186e:	a1 2c 31 80 00       	mov    0x80312c,%eax
  801873:	85 c0                	test   %eax,%eax
  801875:	74 16                	je     80188d <_panic+0x2e>
		cprintf("%s: ", argv0);
  801877:	a1 2c 31 80 00       	mov    0x80312c,%eax
  80187c:	83 ec 08             	sub    $0x8,%esp
  80187f:	50                   	push   %eax
  801880:	68 28 23 80 00       	push   $0x802328
  801885:	e8 7d eb ff ff       	call   800407 <cprintf>
  80188a:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  80188d:	a1 04 30 80 00       	mov    0x803004,%eax
  801892:	83 ec 0c             	sub    $0xc,%esp
  801895:	ff 75 0c             	pushl  0xc(%ebp)
  801898:	ff 75 08             	pushl  0x8(%ebp)
  80189b:	50                   	push   %eax
  80189c:	68 30 23 80 00       	push   $0x802330
  8018a1:	6a 74                	push   $0x74
  8018a3:	e8 8c eb ff ff       	call   800434 <cprintf_colored>
  8018a8:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8018ab:	8b 45 10             	mov    0x10(%ebp),%eax
  8018ae:	83 ec 08             	sub    $0x8,%esp
  8018b1:	ff 75 f4             	pushl  -0xc(%ebp)
  8018b4:	50                   	push   %eax
  8018b5:	e8 de ea ff ff       	call   800398 <vcprintf>
  8018ba:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8018bd:	83 ec 08             	sub    $0x8,%esp
  8018c0:	6a 00                	push   $0x0
  8018c2:	68 58 23 80 00       	push   $0x802358
  8018c7:	e8 cc ea ff ff       	call   800398 <vcprintf>
  8018cc:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  8018cf:	e8 45 ea ff ff       	call   800319 <exit>

	// should not return here
	while (1) ;
  8018d4:	eb fe                	jmp    8018d4 <_panic+0x75>

008018d6 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  8018d6:	55                   	push   %ebp
  8018d7:	89 e5                	mov    %esp,%ebp
  8018d9:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  8018dc:	a1 20 30 80 00       	mov    0x803020,%eax
  8018e1:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8018e7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018ea:	39 c2                	cmp    %eax,%edx
  8018ec:	74 14                	je     801902 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  8018ee:	83 ec 04             	sub    $0x4,%esp
  8018f1:	68 5c 23 80 00       	push   $0x80235c
  8018f6:	6a 26                	push   $0x26
  8018f8:	68 a8 23 80 00       	push   $0x8023a8
  8018fd:	e8 5d ff ff ff       	call   80185f <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  801902:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  801909:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801910:	e9 c5 00 00 00       	jmp    8019da <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  801915:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801918:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80191f:	8b 45 08             	mov    0x8(%ebp),%eax
  801922:	01 d0                	add    %edx,%eax
  801924:	8b 00                	mov    (%eax),%eax
  801926:	85 c0                	test   %eax,%eax
  801928:	75 08                	jne    801932 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  80192a:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  80192d:	e9 a5 00 00 00       	jmp    8019d7 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  801932:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801939:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  801940:	eb 69                	jmp    8019ab <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  801942:	a1 20 30 80 00       	mov    0x803020,%eax
  801947:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  80194d:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801950:	89 d0                	mov    %edx,%eax
  801952:	01 c0                	add    %eax,%eax
  801954:	01 d0                	add    %edx,%eax
  801956:	c1 e0 03             	shl    $0x3,%eax
  801959:	01 c8                	add    %ecx,%eax
  80195b:	8a 40 04             	mov    0x4(%eax),%al
  80195e:	84 c0                	test   %al,%al
  801960:	75 46                	jne    8019a8 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801962:	a1 20 30 80 00       	mov    0x803020,%eax
  801967:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  80196d:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801970:	89 d0                	mov    %edx,%eax
  801972:	01 c0                	add    %eax,%eax
  801974:	01 d0                	add    %edx,%eax
  801976:	c1 e0 03             	shl    $0x3,%eax
  801979:	01 c8                	add    %ecx,%eax
  80197b:	8b 00                	mov    (%eax),%eax
  80197d:	89 45 dc             	mov    %eax,-0x24(%ebp)
  801980:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801983:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801988:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  80198a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80198d:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  801994:	8b 45 08             	mov    0x8(%ebp),%eax
  801997:	01 c8                	add    %ecx,%eax
  801999:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80199b:	39 c2                	cmp    %eax,%edx
  80199d:	75 09                	jne    8019a8 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  80199f:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  8019a6:	eb 15                	jmp    8019bd <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8019a8:	ff 45 e8             	incl   -0x18(%ebp)
  8019ab:	a1 20 30 80 00       	mov    0x803020,%eax
  8019b0:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8019b6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8019b9:	39 c2                	cmp    %eax,%edx
  8019bb:	77 85                	ja     801942 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  8019bd:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8019c1:	75 14                	jne    8019d7 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  8019c3:	83 ec 04             	sub    $0x4,%esp
  8019c6:	68 b4 23 80 00       	push   $0x8023b4
  8019cb:	6a 3a                	push   $0x3a
  8019cd:	68 a8 23 80 00       	push   $0x8023a8
  8019d2:	e8 88 fe ff ff       	call   80185f <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  8019d7:	ff 45 f0             	incl   -0x10(%ebp)
  8019da:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8019dd:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8019e0:	0f 8c 2f ff ff ff    	jl     801915 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  8019e6:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8019ed:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8019f4:	eb 26                	jmp    801a1c <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8019f6:	a1 20 30 80 00       	mov    0x803020,%eax
  8019fb:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801a01:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801a04:	89 d0                	mov    %edx,%eax
  801a06:	01 c0                	add    %eax,%eax
  801a08:	01 d0                	add    %edx,%eax
  801a0a:	c1 e0 03             	shl    $0x3,%eax
  801a0d:	01 c8                	add    %ecx,%eax
  801a0f:	8a 40 04             	mov    0x4(%eax),%al
  801a12:	3c 01                	cmp    $0x1,%al
  801a14:	75 03                	jne    801a19 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  801a16:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801a19:	ff 45 e0             	incl   -0x20(%ebp)
  801a1c:	a1 20 30 80 00       	mov    0x803020,%eax
  801a21:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801a27:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a2a:	39 c2                	cmp    %eax,%edx
  801a2c:	77 c8                	ja     8019f6 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  801a2e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a31:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  801a34:	74 14                	je     801a4a <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  801a36:	83 ec 04             	sub    $0x4,%esp
  801a39:	68 08 24 80 00       	push   $0x802408
  801a3e:	6a 44                	push   $0x44
  801a40:	68 a8 23 80 00       	push   $0x8023a8
  801a45:	e8 15 fe ff ff       	call   80185f <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  801a4a:	90                   	nop
  801a4b:	c9                   	leave  
  801a4c:	c3                   	ret    
  801a4d:	66 90                	xchg   %ax,%ax
  801a4f:	90                   	nop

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
