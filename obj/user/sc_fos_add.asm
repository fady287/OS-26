
obj/user/sc_fos_add:     file format elf32-i386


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
  800031:	e8 65 00 00 00       	call   80009b <libmain>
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
  80003b:	83 ec 18             	sub    $0x18,%esp

	int i1=0;
  80003e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int i2=0;
  800045:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)

	i1 = strtol("1", NULL, 10);
  80004c:	83 ec 04             	sub    $0x4,%esp
  80004f:	6a 0a                	push   $0xa
  800051:	6a 00                	push   $0x0
  800053:	68 a0 1c 80 00       	push   $0x801ca0
  800058:	e8 67 0e 00 00       	call   800ec4 <strtol>
  80005d:	83 c4 10             	add    $0x10,%esp
  800060:	89 45 f4             	mov    %eax,-0xc(%ebp)
	i2 = strtol("2", NULL, 10);
  800063:	83 ec 04             	sub    $0x4,%esp
  800066:	6a 0a                	push   $0xa
  800068:	6a 00                	push   $0x0
  80006a:	68 a2 1c 80 00       	push   $0x801ca2
  80006f:	e8 50 0e 00 00       	call   800ec4 <strtol>
  800074:	83 c4 10             	add    $0x10,%esp
  800077:	89 45 f0             	mov    %eax,-0x10(%ebp)

	atomic_cprintf("number 1 + number 2 = %d\n",i1+i2);
  80007a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80007d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800080:	01 d0                	add    %edx,%eax
  800082:	83 ec 08             	sub    $0x8,%esp
  800085:	50                   	push   %eax
  800086:	68 a4 1c 80 00       	push   $0x801ca4
  80008b:	e8 be 03 00 00       	call   80044e <atomic_cprintf>
  800090:	83 c4 10             	add    $0x10,%esp
	//cprintf("number 1 + number 2 = \n");

	inctst();
  800093:	e8 18 16 00 00       	call   8016b0 <inctst>
	return;
  800098:	90                   	nop
}
  800099:	c9                   	leave  
  80009a:	c3                   	ret    

0080009b <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  80009b:	55                   	push   %ebp
  80009c:	89 e5                	mov    %esp,%ebp
  80009e:	57                   	push   %edi
  80009f:	56                   	push   %esi
  8000a0:	53                   	push   %ebx
  8000a1:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  8000a7:	e8 fc 14 00 00       	call   8015a8 <sys_getenvindex>
  8000ac:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  8000af:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8000b2:	89 d0                	mov    %edx,%eax
  8000b4:	c1 e0 03             	shl    $0x3,%eax
  8000b7:	01 d0                	add    %edx,%eax
  8000b9:	c1 e0 07             	shl    $0x7,%eax
  8000bc:	01 d0                	add    %edx,%eax
  8000be:	c1 e0 02             	shl    $0x2,%eax
  8000c1:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  8000c6:	a3 20 30 80 00       	mov    %eax,0x803020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  8000cb:	a1 20 30 80 00       	mov    0x803020,%eax
  8000d0:	8a 40 18             	mov    0x18(%eax),%al
  8000d3:	84 c0                	test   %al,%al
  8000d5:	74 0d                	je     8000e4 <libmain+0x49>
		binaryname = myEnv->prog_name;
  8000d7:	a1 20 30 80 00       	mov    0x803020,%eax
  8000dc:	83 c0 18             	add    $0x18,%eax
  8000df:	a3 04 30 80 00       	mov    %eax,0x803004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  8000e4:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8000e8:	7e 0a                	jle    8000f4 <libmain+0x59>
		binaryname = argv[0];
  8000ea:	8b 45 0c             	mov    0xc(%ebp),%eax
  8000ed:	8b 00                	mov    (%eax),%eax
  8000ef:	a3 04 30 80 00       	mov    %eax,0x803004

	// call user main routine
	_main(argc, argv);
  8000f4:	83 ec 08             	sub    $0x8,%esp
  8000f7:	ff 75 0c             	pushl  0xc(%ebp)
  8000fa:	ff 75 08             	pushl  0x8(%ebp)
  8000fd:	e8 36 ff ff ff       	call   800038 <_main>
  800102:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  800105:	a1 00 30 80 00       	mov    0x803000,%eax
  80010a:	85 c0                	test   %eax,%eax
  80010c:	0f 84 b8 01 00 00    	je     8002ca <libmain+0x22f>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800112:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800118:	bb fc 1d 80 00       	mov    $0x801dfc,%ebx
  80011d:	ba 0e 00 00 00       	mov    $0xe,%edx
  800122:	89 c7                	mov    %eax,%edi
  800124:	89 de                	mov    %ebx,%esi
  800126:	89 d1                	mov    %edx,%ecx
  800128:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80012a:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  800130:	b9 56 00 00 00       	mov    $0x56,%ecx
  800135:	b0 00                	mov    $0x0,%al
  800137:	89 d7                	mov    %edx,%edi
  800139:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  80013b:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  800142:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800145:	83 ec 08             	sub    $0x8,%esp
  800148:	50                   	push   %eax
  800149:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80014f:	50                   	push   %eax
  800150:	e8 53 16 00 00       	call   8017a8 <sys_utilities>
  800155:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800158:	e8 d3 11 00 00       	call   801330 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80015d:	83 ec 0c             	sub    $0xc,%esp
  800160:	68 d8 1c 80 00       	push   $0x801cd8
  800165:	e8 72 02 00 00       	call   8003dc <cprintf>
  80016a:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80016d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800170:	85 c0                	test   %eax,%eax
  800172:	74 58                	je     8001cc <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800174:	e8 4d 16 00 00       	call   8017c6 <sys_get_optimal_num_faults>
  800179:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80017c:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800182:	bb 60 1e 80 00       	mov    $0x801e60,%ebx
  800187:	ba 11 00 00 00       	mov    $0x11,%edx
  80018c:	89 c7                	mov    %eax,%edi
  80018e:	89 de                	mov    %ebx,%esi
  800190:	89 d1                	mov    %edx,%ecx
  800192:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800194:	8d 55 85             	lea    -0x7b(%ebp),%edx
  800197:	b9 53 00 00 00       	mov    $0x53,%ecx
  80019c:	b0 00                	mov    $0x0,%al
  80019e:	89 d7                	mov    %edx,%edi
  8001a0:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  8001a2:	83 ec 08             	sub    $0x8,%esp
  8001a5:	ff 75 dc             	pushl  -0x24(%ebp)
  8001a8:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8001ae:	50                   	push   %eax
  8001af:	e8 f4 15 00 00       	call   8017a8 <sys_utilities>
  8001b4:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8001b7:	83 ec 08             	sub    $0x8,%esp
  8001ba:	ff 75 dc             	pushl  -0x24(%ebp)
  8001bd:	68 00 1d 80 00       	push   $0x801d00
  8001c2:	e8 15 02 00 00       	call   8003dc <cprintf>
  8001c7:	83 c4 10             	add    $0x10,%esp
  8001ca:	eb 59                	jmp    800225 <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8001cc:	a1 20 30 80 00       	mov    0x803020,%eax
  8001d1:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  8001d7:	a1 20 30 80 00       	mov    0x803020,%eax
  8001dc:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8001e2:	83 ec 04             	sub    $0x4,%esp
  8001e5:	52                   	push   %edx
  8001e6:	50                   	push   %eax
  8001e7:	68 24 1d 80 00       	push   $0x801d24
  8001ec:	e8 eb 01 00 00       	call   8003dc <cprintf>
  8001f1:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8001f4:	a1 20 30 80 00       	mov    0x803020,%eax
  8001f9:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  8001ff:	a1 20 30 80 00       	mov    0x803020,%eax
  800204:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  80020a:	a1 20 30 80 00       	mov    0x803020,%eax
  80020f:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  800215:	51                   	push   %ecx
  800216:	52                   	push   %edx
  800217:	50                   	push   %eax
  800218:	68 4c 1d 80 00       	push   $0x801d4c
  80021d:	e8 ba 01 00 00       	call   8003dc <cprintf>
  800222:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  800225:	a1 20 30 80 00       	mov    0x803020,%eax
  80022a:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  800230:	83 ec 08             	sub    $0x8,%esp
  800233:	50                   	push   %eax
  800234:	68 a4 1d 80 00       	push   $0x801da4
  800239:	e8 9e 01 00 00       	call   8003dc <cprintf>
  80023e:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  800241:	83 ec 0c             	sub    $0xc,%esp
  800244:	68 b8 1d 80 00       	push   $0x801db8
  800249:	e8 8e 01 00 00       	call   8003dc <cprintf>
  80024e:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800251:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800258:	eb 29                	jmp    800283 <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  80025a:	a1 20 30 80 00       	mov    0x803020,%eax
  80025f:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800262:	81 c2 74 04 00 00    	add    $0x474,%edx
  800268:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  80026c:	83 ec 04             	sub    $0x4,%esp
  80026f:	50                   	push   %eax
  800270:	ff 75 e4             	pushl  -0x1c(%ebp)
  800273:	68 cf 1d 80 00       	push   $0x801dcf
  800278:	e8 5f 01 00 00       	call   8003dc <cprintf>
  80027d:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800280:	ff 45 e4             	incl   -0x1c(%ebp)
  800283:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800287:	7e d1                	jle    80025a <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800289:	83 ec 0c             	sub    $0xc,%esp
  80028c:	68 de 1d 80 00       	push   $0x801dde
  800291:	e8 46 01 00 00       	call   8003dc <cprintf>
  800296:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  800299:	a1 20 30 80 00       	mov    0x803020,%eax
  80029e:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  8002a4:	83 ec 08             	sub    $0x8,%esp
  8002a7:	50                   	push   %eax
  8002a8:	68 e2 1d 80 00       	push   $0x801de2
  8002ad:	e8 2a 01 00 00       	call   8003dc <cprintf>
  8002b2:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8002b5:	83 ec 0c             	sub    $0xc,%esp
  8002b8:	68 d8 1c 80 00       	push   $0x801cd8
  8002bd:	e8 1a 01 00 00       	call   8003dc <cprintf>
  8002c2:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8002c5:	e8 80 10 00 00       	call   80134a <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8002ca:	e8 1f 00 00 00       	call   8002ee <exit>
}
  8002cf:	90                   	nop
  8002d0:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8002d3:	5b                   	pop    %ebx
  8002d4:	5e                   	pop    %esi
  8002d5:	5f                   	pop    %edi
  8002d6:	5d                   	pop    %ebp
  8002d7:	c3                   	ret    

008002d8 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8002d8:	55                   	push   %ebp
  8002d9:	89 e5                	mov    %esp,%ebp
  8002db:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  8002de:	83 ec 0c             	sub    $0xc,%esp
  8002e1:	6a 00                	push   $0x0
  8002e3:	e8 8c 12 00 00       	call   801574 <sys_destroy_env>
  8002e8:	83 c4 10             	add    $0x10,%esp
}
  8002eb:	90                   	nop
  8002ec:	c9                   	leave  
  8002ed:	c3                   	ret    

008002ee <exit>:

void
exit(void)
{
  8002ee:	55                   	push   %ebp
  8002ef:	89 e5                	mov    %esp,%ebp
  8002f1:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8002f4:	e8 e1 12 00 00       	call   8015da <sys_exit_env>
}
  8002f9:	90                   	nop
  8002fa:	c9                   	leave  
  8002fb:	c3                   	ret    

008002fc <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  8002fc:	55                   	push   %ebp
  8002fd:	89 e5                	mov    %esp,%ebp
  8002ff:	53                   	push   %ebx
  800300:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800303:	8b 45 0c             	mov    0xc(%ebp),%eax
  800306:	8b 00                	mov    (%eax),%eax
  800308:	8d 48 01             	lea    0x1(%eax),%ecx
  80030b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80030e:	89 0a                	mov    %ecx,(%edx)
  800310:	8b 55 08             	mov    0x8(%ebp),%edx
  800313:	88 d1                	mov    %dl,%cl
  800315:	8b 55 0c             	mov    0xc(%ebp),%edx
  800318:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  80031c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80031f:	8b 00                	mov    (%eax),%eax
  800321:	3d ff 00 00 00       	cmp    $0xff,%eax
  800326:	75 30                	jne    800358 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800328:	8b 15 a8 31 a0 00    	mov    0xa031a8,%edx
  80032e:	a0 40 30 80 00       	mov    0x803040,%al
  800333:	0f b6 c0             	movzbl %al,%eax
  800336:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800339:	8b 09                	mov    (%ecx),%ecx
  80033b:	89 cb                	mov    %ecx,%ebx
  80033d:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800340:	83 c1 08             	add    $0x8,%ecx
  800343:	52                   	push   %edx
  800344:	50                   	push   %eax
  800345:	53                   	push   %ebx
  800346:	51                   	push   %ecx
  800347:	e8 a0 0f 00 00       	call   8012ec <sys_cputs>
  80034c:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  80034f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800352:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800358:	8b 45 0c             	mov    0xc(%ebp),%eax
  80035b:	8b 40 04             	mov    0x4(%eax),%eax
  80035e:	8d 50 01             	lea    0x1(%eax),%edx
  800361:	8b 45 0c             	mov    0xc(%ebp),%eax
  800364:	89 50 04             	mov    %edx,0x4(%eax)
}
  800367:	90                   	nop
  800368:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80036b:	c9                   	leave  
  80036c:	c3                   	ret    

0080036d <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  80036d:	55                   	push   %ebp
  80036e:	89 e5                	mov    %esp,%ebp
  800370:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800376:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  80037d:	00 00 00 
	b.cnt = 0;
  800380:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800387:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  80038a:	ff 75 0c             	pushl  0xc(%ebp)
  80038d:	ff 75 08             	pushl  0x8(%ebp)
  800390:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800396:	50                   	push   %eax
  800397:	68 fc 02 80 00       	push   $0x8002fc
  80039c:	e8 5a 02 00 00       	call   8005fb <vprintfmt>
  8003a1:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  8003a4:	8b 15 a8 31 a0 00    	mov    0xa031a8,%edx
  8003aa:	a0 40 30 80 00       	mov    0x803040,%al
  8003af:	0f b6 c0             	movzbl %al,%eax
  8003b2:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  8003b8:	52                   	push   %edx
  8003b9:	50                   	push   %eax
  8003ba:	51                   	push   %ecx
  8003bb:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8003c1:	83 c0 08             	add    $0x8,%eax
  8003c4:	50                   	push   %eax
  8003c5:	e8 22 0f 00 00       	call   8012ec <sys_cputs>
  8003ca:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8003cd:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  8003d4:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  8003da:	c9                   	leave  
  8003db:	c3                   	ret    

008003dc <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  8003dc:	55                   	push   %ebp
  8003dd:	89 e5                	mov    %esp,%ebp
  8003df:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8003e2:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  8003e9:	8d 45 0c             	lea    0xc(%ebp),%eax
  8003ec:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8003ef:	8b 45 08             	mov    0x8(%ebp),%eax
  8003f2:	83 ec 08             	sub    $0x8,%esp
  8003f5:	ff 75 f4             	pushl  -0xc(%ebp)
  8003f8:	50                   	push   %eax
  8003f9:	e8 6f ff ff ff       	call   80036d <vcprintf>
  8003fe:	83 c4 10             	add    $0x10,%esp
  800401:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800404:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800407:	c9                   	leave  
  800408:	c3                   	ret    

00800409 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800409:	55                   	push   %ebp
  80040a:	89 e5                	mov    %esp,%ebp
  80040c:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80040f:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800416:	8b 45 08             	mov    0x8(%ebp),%eax
  800419:	c1 e0 08             	shl    $0x8,%eax
  80041c:	a3 a8 31 a0 00       	mov    %eax,0xa031a8
	va_start(ap, fmt);
  800421:	8d 45 0c             	lea    0xc(%ebp),%eax
  800424:	83 c0 04             	add    $0x4,%eax
  800427:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  80042a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80042d:	83 ec 08             	sub    $0x8,%esp
  800430:	ff 75 f4             	pushl  -0xc(%ebp)
  800433:	50                   	push   %eax
  800434:	e8 34 ff ff ff       	call   80036d <vcprintf>
  800439:	83 c4 10             	add    $0x10,%esp
  80043c:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  80043f:	c7 05 a8 31 a0 00 00 	movl   $0x700,0xa031a8
  800446:	07 00 00 

	return cnt;
  800449:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80044c:	c9                   	leave  
  80044d:	c3                   	ret    

0080044e <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  80044e:	55                   	push   %ebp
  80044f:	89 e5                	mov    %esp,%ebp
  800451:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800454:	e8 d7 0e 00 00       	call   801330 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800459:	8d 45 0c             	lea    0xc(%ebp),%eax
  80045c:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  80045f:	8b 45 08             	mov    0x8(%ebp),%eax
  800462:	83 ec 08             	sub    $0x8,%esp
  800465:	ff 75 f4             	pushl  -0xc(%ebp)
  800468:	50                   	push   %eax
  800469:	e8 ff fe ff ff       	call   80036d <vcprintf>
  80046e:	83 c4 10             	add    $0x10,%esp
  800471:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800474:	e8 d1 0e 00 00       	call   80134a <sys_unlock_cons>
	return cnt;
  800479:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80047c:	c9                   	leave  
  80047d:	c3                   	ret    

0080047e <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  80047e:	55                   	push   %ebp
  80047f:	89 e5                	mov    %esp,%ebp
  800481:	53                   	push   %ebx
  800482:	83 ec 14             	sub    $0x14,%esp
  800485:	8b 45 10             	mov    0x10(%ebp),%eax
  800488:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80048b:	8b 45 14             	mov    0x14(%ebp),%eax
  80048e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800491:	8b 45 18             	mov    0x18(%ebp),%eax
  800494:	ba 00 00 00 00       	mov    $0x0,%edx
  800499:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80049c:	77 55                	ja     8004f3 <printnum+0x75>
  80049e:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8004a1:	72 05                	jb     8004a8 <printnum+0x2a>
  8004a3:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8004a6:	77 4b                	ja     8004f3 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  8004a8:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8004ab:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8004ae:	8b 45 18             	mov    0x18(%ebp),%eax
  8004b1:	ba 00 00 00 00       	mov    $0x0,%edx
  8004b6:	52                   	push   %edx
  8004b7:	50                   	push   %eax
  8004b8:	ff 75 f4             	pushl  -0xc(%ebp)
  8004bb:	ff 75 f0             	pushl  -0x10(%ebp)
  8004be:	e8 61 15 00 00       	call   801a24 <__udivdi3>
  8004c3:	83 c4 10             	add    $0x10,%esp
  8004c6:	83 ec 04             	sub    $0x4,%esp
  8004c9:	ff 75 20             	pushl  0x20(%ebp)
  8004cc:	53                   	push   %ebx
  8004cd:	ff 75 18             	pushl  0x18(%ebp)
  8004d0:	52                   	push   %edx
  8004d1:	50                   	push   %eax
  8004d2:	ff 75 0c             	pushl  0xc(%ebp)
  8004d5:	ff 75 08             	pushl  0x8(%ebp)
  8004d8:	e8 a1 ff ff ff       	call   80047e <printnum>
  8004dd:	83 c4 20             	add    $0x20,%esp
  8004e0:	eb 1a                	jmp    8004fc <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8004e2:	83 ec 08             	sub    $0x8,%esp
  8004e5:	ff 75 0c             	pushl  0xc(%ebp)
  8004e8:	ff 75 20             	pushl  0x20(%ebp)
  8004eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8004ee:	ff d0                	call   *%eax
  8004f0:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  8004f3:	ff 4d 1c             	decl   0x1c(%ebp)
  8004f6:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  8004fa:	7f e6                	jg     8004e2 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8004fc:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8004ff:	bb 00 00 00 00       	mov    $0x0,%ebx
  800504:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800507:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80050a:	53                   	push   %ebx
  80050b:	51                   	push   %ecx
  80050c:	52                   	push   %edx
  80050d:	50                   	push   %eax
  80050e:	e8 21 16 00 00       	call   801b34 <__umoddi3>
  800513:	83 c4 10             	add    $0x10,%esp
  800516:	05 f4 20 80 00       	add    $0x8020f4,%eax
  80051b:	8a 00                	mov    (%eax),%al
  80051d:	0f be c0             	movsbl %al,%eax
  800520:	83 ec 08             	sub    $0x8,%esp
  800523:	ff 75 0c             	pushl  0xc(%ebp)
  800526:	50                   	push   %eax
  800527:	8b 45 08             	mov    0x8(%ebp),%eax
  80052a:	ff d0                	call   *%eax
  80052c:	83 c4 10             	add    $0x10,%esp
}
  80052f:	90                   	nop
  800530:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800533:	c9                   	leave  
  800534:	c3                   	ret    

00800535 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800535:	55                   	push   %ebp
  800536:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800538:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80053c:	7e 1c                	jle    80055a <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  80053e:	8b 45 08             	mov    0x8(%ebp),%eax
  800541:	8b 00                	mov    (%eax),%eax
  800543:	8d 50 08             	lea    0x8(%eax),%edx
  800546:	8b 45 08             	mov    0x8(%ebp),%eax
  800549:	89 10                	mov    %edx,(%eax)
  80054b:	8b 45 08             	mov    0x8(%ebp),%eax
  80054e:	8b 00                	mov    (%eax),%eax
  800550:	83 e8 08             	sub    $0x8,%eax
  800553:	8b 50 04             	mov    0x4(%eax),%edx
  800556:	8b 00                	mov    (%eax),%eax
  800558:	eb 40                	jmp    80059a <getuint+0x65>
	else if (lflag)
  80055a:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80055e:	74 1e                	je     80057e <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800560:	8b 45 08             	mov    0x8(%ebp),%eax
  800563:	8b 00                	mov    (%eax),%eax
  800565:	8d 50 04             	lea    0x4(%eax),%edx
  800568:	8b 45 08             	mov    0x8(%ebp),%eax
  80056b:	89 10                	mov    %edx,(%eax)
  80056d:	8b 45 08             	mov    0x8(%ebp),%eax
  800570:	8b 00                	mov    (%eax),%eax
  800572:	83 e8 04             	sub    $0x4,%eax
  800575:	8b 00                	mov    (%eax),%eax
  800577:	ba 00 00 00 00       	mov    $0x0,%edx
  80057c:	eb 1c                	jmp    80059a <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  80057e:	8b 45 08             	mov    0x8(%ebp),%eax
  800581:	8b 00                	mov    (%eax),%eax
  800583:	8d 50 04             	lea    0x4(%eax),%edx
  800586:	8b 45 08             	mov    0x8(%ebp),%eax
  800589:	89 10                	mov    %edx,(%eax)
  80058b:	8b 45 08             	mov    0x8(%ebp),%eax
  80058e:	8b 00                	mov    (%eax),%eax
  800590:	83 e8 04             	sub    $0x4,%eax
  800593:	8b 00                	mov    (%eax),%eax
  800595:	ba 00 00 00 00       	mov    $0x0,%edx
}
  80059a:	5d                   	pop    %ebp
  80059b:	c3                   	ret    

0080059c <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  80059c:	55                   	push   %ebp
  80059d:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80059f:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8005a3:	7e 1c                	jle    8005c1 <getint+0x25>
		return va_arg(*ap, long long);
  8005a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8005a8:	8b 00                	mov    (%eax),%eax
  8005aa:	8d 50 08             	lea    0x8(%eax),%edx
  8005ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8005b0:	89 10                	mov    %edx,(%eax)
  8005b2:	8b 45 08             	mov    0x8(%ebp),%eax
  8005b5:	8b 00                	mov    (%eax),%eax
  8005b7:	83 e8 08             	sub    $0x8,%eax
  8005ba:	8b 50 04             	mov    0x4(%eax),%edx
  8005bd:	8b 00                	mov    (%eax),%eax
  8005bf:	eb 38                	jmp    8005f9 <getint+0x5d>
	else if (lflag)
  8005c1:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8005c5:	74 1a                	je     8005e1 <getint+0x45>
		return va_arg(*ap, long);
  8005c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8005ca:	8b 00                	mov    (%eax),%eax
  8005cc:	8d 50 04             	lea    0x4(%eax),%edx
  8005cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8005d2:	89 10                	mov    %edx,(%eax)
  8005d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8005d7:	8b 00                	mov    (%eax),%eax
  8005d9:	83 e8 04             	sub    $0x4,%eax
  8005dc:	8b 00                	mov    (%eax),%eax
  8005de:	99                   	cltd   
  8005df:	eb 18                	jmp    8005f9 <getint+0x5d>
	else
		return va_arg(*ap, int);
  8005e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8005e4:	8b 00                	mov    (%eax),%eax
  8005e6:	8d 50 04             	lea    0x4(%eax),%edx
  8005e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8005ec:	89 10                	mov    %edx,(%eax)
  8005ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8005f1:	8b 00                	mov    (%eax),%eax
  8005f3:	83 e8 04             	sub    $0x4,%eax
  8005f6:	8b 00                	mov    (%eax),%eax
  8005f8:	99                   	cltd   
}
  8005f9:	5d                   	pop    %ebp
  8005fa:	c3                   	ret    

008005fb <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8005fb:	55                   	push   %ebp
  8005fc:	89 e5                	mov    %esp,%ebp
  8005fe:	56                   	push   %esi
  8005ff:	53                   	push   %ebx
  800600:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800603:	eb 17                	jmp    80061c <vprintfmt+0x21>
			if (ch == '\0')
  800605:	85 db                	test   %ebx,%ebx
  800607:	0f 84 c1 03 00 00    	je     8009ce <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  80060d:	83 ec 08             	sub    $0x8,%esp
  800610:	ff 75 0c             	pushl  0xc(%ebp)
  800613:	53                   	push   %ebx
  800614:	8b 45 08             	mov    0x8(%ebp),%eax
  800617:	ff d0                	call   *%eax
  800619:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  80061c:	8b 45 10             	mov    0x10(%ebp),%eax
  80061f:	8d 50 01             	lea    0x1(%eax),%edx
  800622:	89 55 10             	mov    %edx,0x10(%ebp)
  800625:	8a 00                	mov    (%eax),%al
  800627:	0f b6 d8             	movzbl %al,%ebx
  80062a:	83 fb 25             	cmp    $0x25,%ebx
  80062d:	75 d6                	jne    800605 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  80062f:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800633:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  80063a:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800641:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800648:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  80064f:	8b 45 10             	mov    0x10(%ebp),%eax
  800652:	8d 50 01             	lea    0x1(%eax),%edx
  800655:	89 55 10             	mov    %edx,0x10(%ebp)
  800658:	8a 00                	mov    (%eax),%al
  80065a:	0f b6 d8             	movzbl %al,%ebx
  80065d:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800660:	83 f8 5b             	cmp    $0x5b,%eax
  800663:	0f 87 3d 03 00 00    	ja     8009a6 <vprintfmt+0x3ab>
  800669:	8b 04 85 18 21 80 00 	mov    0x802118(,%eax,4),%eax
  800670:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800672:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800676:	eb d7                	jmp    80064f <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800678:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  80067c:	eb d1                	jmp    80064f <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80067e:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800685:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800688:	89 d0                	mov    %edx,%eax
  80068a:	c1 e0 02             	shl    $0x2,%eax
  80068d:	01 d0                	add    %edx,%eax
  80068f:	01 c0                	add    %eax,%eax
  800691:	01 d8                	add    %ebx,%eax
  800693:	83 e8 30             	sub    $0x30,%eax
  800696:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800699:	8b 45 10             	mov    0x10(%ebp),%eax
  80069c:	8a 00                	mov    (%eax),%al
  80069e:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  8006a1:	83 fb 2f             	cmp    $0x2f,%ebx
  8006a4:	7e 3e                	jle    8006e4 <vprintfmt+0xe9>
  8006a6:	83 fb 39             	cmp    $0x39,%ebx
  8006a9:	7f 39                	jg     8006e4 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8006ab:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  8006ae:	eb d5                	jmp    800685 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  8006b0:	8b 45 14             	mov    0x14(%ebp),%eax
  8006b3:	83 c0 04             	add    $0x4,%eax
  8006b6:	89 45 14             	mov    %eax,0x14(%ebp)
  8006b9:	8b 45 14             	mov    0x14(%ebp),%eax
  8006bc:	83 e8 04             	sub    $0x4,%eax
  8006bf:	8b 00                	mov    (%eax),%eax
  8006c1:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  8006c4:	eb 1f                	jmp    8006e5 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  8006c6:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8006ca:	79 83                	jns    80064f <vprintfmt+0x54>
				width = 0;
  8006cc:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  8006d3:	e9 77 ff ff ff       	jmp    80064f <vprintfmt+0x54>

		case '#':
			altflag = 1;
  8006d8:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  8006df:	e9 6b ff ff ff       	jmp    80064f <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  8006e4:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  8006e5:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8006e9:	0f 89 60 ff ff ff    	jns    80064f <vprintfmt+0x54>
				width = precision, precision = -1;
  8006ef:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8006f2:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8006f5:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  8006fc:	e9 4e ff ff ff       	jmp    80064f <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800701:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800704:	e9 46 ff ff ff       	jmp    80064f <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800709:	8b 45 14             	mov    0x14(%ebp),%eax
  80070c:	83 c0 04             	add    $0x4,%eax
  80070f:	89 45 14             	mov    %eax,0x14(%ebp)
  800712:	8b 45 14             	mov    0x14(%ebp),%eax
  800715:	83 e8 04             	sub    $0x4,%eax
  800718:	8b 00                	mov    (%eax),%eax
  80071a:	83 ec 08             	sub    $0x8,%esp
  80071d:	ff 75 0c             	pushl  0xc(%ebp)
  800720:	50                   	push   %eax
  800721:	8b 45 08             	mov    0x8(%ebp),%eax
  800724:	ff d0                	call   *%eax
  800726:	83 c4 10             	add    $0x10,%esp
			break;
  800729:	e9 9b 02 00 00       	jmp    8009c9 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  80072e:	8b 45 14             	mov    0x14(%ebp),%eax
  800731:	83 c0 04             	add    $0x4,%eax
  800734:	89 45 14             	mov    %eax,0x14(%ebp)
  800737:	8b 45 14             	mov    0x14(%ebp),%eax
  80073a:	83 e8 04             	sub    $0x4,%eax
  80073d:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  80073f:	85 db                	test   %ebx,%ebx
  800741:	79 02                	jns    800745 <vprintfmt+0x14a>
				err = -err;
  800743:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800745:	83 fb 64             	cmp    $0x64,%ebx
  800748:	7f 0b                	jg     800755 <vprintfmt+0x15a>
  80074a:	8b 34 9d 60 1f 80 00 	mov    0x801f60(,%ebx,4),%esi
  800751:	85 f6                	test   %esi,%esi
  800753:	75 19                	jne    80076e <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800755:	53                   	push   %ebx
  800756:	68 05 21 80 00       	push   $0x802105
  80075b:	ff 75 0c             	pushl  0xc(%ebp)
  80075e:	ff 75 08             	pushl  0x8(%ebp)
  800761:	e8 70 02 00 00       	call   8009d6 <printfmt>
  800766:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800769:	e9 5b 02 00 00       	jmp    8009c9 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  80076e:	56                   	push   %esi
  80076f:	68 0e 21 80 00       	push   $0x80210e
  800774:	ff 75 0c             	pushl  0xc(%ebp)
  800777:	ff 75 08             	pushl  0x8(%ebp)
  80077a:	e8 57 02 00 00       	call   8009d6 <printfmt>
  80077f:	83 c4 10             	add    $0x10,%esp
			break;
  800782:	e9 42 02 00 00       	jmp    8009c9 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800787:	8b 45 14             	mov    0x14(%ebp),%eax
  80078a:	83 c0 04             	add    $0x4,%eax
  80078d:	89 45 14             	mov    %eax,0x14(%ebp)
  800790:	8b 45 14             	mov    0x14(%ebp),%eax
  800793:	83 e8 04             	sub    $0x4,%eax
  800796:	8b 30                	mov    (%eax),%esi
  800798:	85 f6                	test   %esi,%esi
  80079a:	75 05                	jne    8007a1 <vprintfmt+0x1a6>
				p = "(null)";
  80079c:	be 11 21 80 00       	mov    $0x802111,%esi
			if (width > 0 && padc != '-')
  8007a1:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8007a5:	7e 6d                	jle    800814 <vprintfmt+0x219>
  8007a7:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  8007ab:	74 67                	je     800814 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  8007ad:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8007b0:	83 ec 08             	sub    $0x8,%esp
  8007b3:	50                   	push   %eax
  8007b4:	56                   	push   %esi
  8007b5:	e8 1e 03 00 00       	call   800ad8 <strnlen>
  8007ba:	83 c4 10             	add    $0x10,%esp
  8007bd:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  8007c0:	eb 16                	jmp    8007d8 <vprintfmt+0x1dd>
					putch(padc, putdat);
  8007c2:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  8007c6:	83 ec 08             	sub    $0x8,%esp
  8007c9:	ff 75 0c             	pushl  0xc(%ebp)
  8007cc:	50                   	push   %eax
  8007cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8007d0:	ff d0                	call   *%eax
  8007d2:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  8007d5:	ff 4d e4             	decl   -0x1c(%ebp)
  8007d8:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8007dc:	7f e4                	jg     8007c2 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8007de:	eb 34                	jmp    800814 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  8007e0:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8007e4:	74 1c                	je     800802 <vprintfmt+0x207>
  8007e6:	83 fb 1f             	cmp    $0x1f,%ebx
  8007e9:	7e 05                	jle    8007f0 <vprintfmt+0x1f5>
  8007eb:	83 fb 7e             	cmp    $0x7e,%ebx
  8007ee:	7e 12                	jle    800802 <vprintfmt+0x207>
					putch('?', putdat);
  8007f0:	83 ec 08             	sub    $0x8,%esp
  8007f3:	ff 75 0c             	pushl  0xc(%ebp)
  8007f6:	6a 3f                	push   $0x3f
  8007f8:	8b 45 08             	mov    0x8(%ebp),%eax
  8007fb:	ff d0                	call   *%eax
  8007fd:	83 c4 10             	add    $0x10,%esp
  800800:	eb 0f                	jmp    800811 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800802:	83 ec 08             	sub    $0x8,%esp
  800805:	ff 75 0c             	pushl  0xc(%ebp)
  800808:	53                   	push   %ebx
  800809:	8b 45 08             	mov    0x8(%ebp),%eax
  80080c:	ff d0                	call   *%eax
  80080e:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800811:	ff 4d e4             	decl   -0x1c(%ebp)
  800814:	89 f0                	mov    %esi,%eax
  800816:	8d 70 01             	lea    0x1(%eax),%esi
  800819:	8a 00                	mov    (%eax),%al
  80081b:	0f be d8             	movsbl %al,%ebx
  80081e:	85 db                	test   %ebx,%ebx
  800820:	74 24                	je     800846 <vprintfmt+0x24b>
  800822:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800826:	78 b8                	js     8007e0 <vprintfmt+0x1e5>
  800828:	ff 4d e0             	decl   -0x20(%ebp)
  80082b:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80082f:	79 af                	jns    8007e0 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800831:	eb 13                	jmp    800846 <vprintfmt+0x24b>
				putch(' ', putdat);
  800833:	83 ec 08             	sub    $0x8,%esp
  800836:	ff 75 0c             	pushl  0xc(%ebp)
  800839:	6a 20                	push   $0x20
  80083b:	8b 45 08             	mov    0x8(%ebp),%eax
  80083e:	ff d0                	call   *%eax
  800840:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800843:	ff 4d e4             	decl   -0x1c(%ebp)
  800846:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80084a:	7f e7                	jg     800833 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  80084c:	e9 78 01 00 00       	jmp    8009c9 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800851:	83 ec 08             	sub    $0x8,%esp
  800854:	ff 75 e8             	pushl  -0x18(%ebp)
  800857:	8d 45 14             	lea    0x14(%ebp),%eax
  80085a:	50                   	push   %eax
  80085b:	e8 3c fd ff ff       	call   80059c <getint>
  800860:	83 c4 10             	add    $0x10,%esp
  800863:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800866:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800869:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80086c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80086f:	85 d2                	test   %edx,%edx
  800871:	79 23                	jns    800896 <vprintfmt+0x29b>
				putch('-', putdat);
  800873:	83 ec 08             	sub    $0x8,%esp
  800876:	ff 75 0c             	pushl  0xc(%ebp)
  800879:	6a 2d                	push   $0x2d
  80087b:	8b 45 08             	mov    0x8(%ebp),%eax
  80087e:	ff d0                	call   *%eax
  800880:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800883:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800886:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800889:	f7 d8                	neg    %eax
  80088b:	83 d2 00             	adc    $0x0,%edx
  80088e:	f7 da                	neg    %edx
  800890:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800893:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800896:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80089d:	e9 bc 00 00 00       	jmp    80095e <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  8008a2:	83 ec 08             	sub    $0x8,%esp
  8008a5:	ff 75 e8             	pushl  -0x18(%ebp)
  8008a8:	8d 45 14             	lea    0x14(%ebp),%eax
  8008ab:	50                   	push   %eax
  8008ac:	e8 84 fc ff ff       	call   800535 <getuint>
  8008b1:	83 c4 10             	add    $0x10,%esp
  8008b4:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8008b7:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  8008ba:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8008c1:	e9 98 00 00 00       	jmp    80095e <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  8008c6:	83 ec 08             	sub    $0x8,%esp
  8008c9:	ff 75 0c             	pushl  0xc(%ebp)
  8008cc:	6a 58                	push   $0x58
  8008ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8008d1:	ff d0                	call   *%eax
  8008d3:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8008d6:	83 ec 08             	sub    $0x8,%esp
  8008d9:	ff 75 0c             	pushl  0xc(%ebp)
  8008dc:	6a 58                	push   $0x58
  8008de:	8b 45 08             	mov    0x8(%ebp),%eax
  8008e1:	ff d0                	call   *%eax
  8008e3:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8008e6:	83 ec 08             	sub    $0x8,%esp
  8008e9:	ff 75 0c             	pushl  0xc(%ebp)
  8008ec:	6a 58                	push   $0x58
  8008ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8008f1:	ff d0                	call   *%eax
  8008f3:	83 c4 10             	add    $0x10,%esp
			break;
  8008f6:	e9 ce 00 00 00       	jmp    8009c9 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  8008fb:	83 ec 08             	sub    $0x8,%esp
  8008fe:	ff 75 0c             	pushl  0xc(%ebp)
  800901:	6a 30                	push   $0x30
  800903:	8b 45 08             	mov    0x8(%ebp),%eax
  800906:	ff d0                	call   *%eax
  800908:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  80090b:	83 ec 08             	sub    $0x8,%esp
  80090e:	ff 75 0c             	pushl  0xc(%ebp)
  800911:	6a 78                	push   $0x78
  800913:	8b 45 08             	mov    0x8(%ebp),%eax
  800916:	ff d0                	call   *%eax
  800918:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  80091b:	8b 45 14             	mov    0x14(%ebp),%eax
  80091e:	83 c0 04             	add    $0x4,%eax
  800921:	89 45 14             	mov    %eax,0x14(%ebp)
  800924:	8b 45 14             	mov    0x14(%ebp),%eax
  800927:	83 e8 04             	sub    $0x4,%eax
  80092a:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  80092c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80092f:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800936:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  80093d:	eb 1f                	jmp    80095e <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  80093f:	83 ec 08             	sub    $0x8,%esp
  800942:	ff 75 e8             	pushl  -0x18(%ebp)
  800945:	8d 45 14             	lea    0x14(%ebp),%eax
  800948:	50                   	push   %eax
  800949:	e8 e7 fb ff ff       	call   800535 <getuint>
  80094e:	83 c4 10             	add    $0x10,%esp
  800951:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800954:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800957:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  80095e:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800962:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800965:	83 ec 04             	sub    $0x4,%esp
  800968:	52                   	push   %edx
  800969:	ff 75 e4             	pushl  -0x1c(%ebp)
  80096c:	50                   	push   %eax
  80096d:	ff 75 f4             	pushl  -0xc(%ebp)
  800970:	ff 75 f0             	pushl  -0x10(%ebp)
  800973:	ff 75 0c             	pushl  0xc(%ebp)
  800976:	ff 75 08             	pushl  0x8(%ebp)
  800979:	e8 00 fb ff ff       	call   80047e <printnum>
  80097e:	83 c4 20             	add    $0x20,%esp
			break;
  800981:	eb 46                	jmp    8009c9 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800983:	83 ec 08             	sub    $0x8,%esp
  800986:	ff 75 0c             	pushl  0xc(%ebp)
  800989:	53                   	push   %ebx
  80098a:	8b 45 08             	mov    0x8(%ebp),%eax
  80098d:	ff d0                	call   *%eax
  80098f:	83 c4 10             	add    $0x10,%esp
			break;
  800992:	eb 35                	jmp    8009c9 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800994:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  80099b:	eb 2c                	jmp    8009c9 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  80099d:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  8009a4:	eb 23                	jmp    8009c9 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  8009a6:	83 ec 08             	sub    $0x8,%esp
  8009a9:	ff 75 0c             	pushl  0xc(%ebp)
  8009ac:	6a 25                	push   $0x25
  8009ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8009b1:	ff d0                	call   *%eax
  8009b3:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  8009b6:	ff 4d 10             	decl   0x10(%ebp)
  8009b9:	eb 03                	jmp    8009be <vprintfmt+0x3c3>
  8009bb:	ff 4d 10             	decl   0x10(%ebp)
  8009be:	8b 45 10             	mov    0x10(%ebp),%eax
  8009c1:	48                   	dec    %eax
  8009c2:	8a 00                	mov    (%eax),%al
  8009c4:	3c 25                	cmp    $0x25,%al
  8009c6:	75 f3                	jne    8009bb <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  8009c8:	90                   	nop
		}
	}
  8009c9:	e9 35 fc ff ff       	jmp    800603 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  8009ce:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  8009cf:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8009d2:	5b                   	pop    %ebx
  8009d3:	5e                   	pop    %esi
  8009d4:	5d                   	pop    %ebp
  8009d5:	c3                   	ret    

008009d6 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  8009d6:	55                   	push   %ebp
  8009d7:	89 e5                	mov    %esp,%ebp
  8009d9:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  8009dc:	8d 45 10             	lea    0x10(%ebp),%eax
  8009df:	83 c0 04             	add    $0x4,%eax
  8009e2:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  8009e5:	8b 45 10             	mov    0x10(%ebp),%eax
  8009e8:	ff 75 f4             	pushl  -0xc(%ebp)
  8009eb:	50                   	push   %eax
  8009ec:	ff 75 0c             	pushl  0xc(%ebp)
  8009ef:	ff 75 08             	pushl  0x8(%ebp)
  8009f2:	e8 04 fc ff ff       	call   8005fb <vprintfmt>
  8009f7:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  8009fa:	90                   	nop
  8009fb:	c9                   	leave  
  8009fc:	c3                   	ret    

008009fd <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  8009fd:	55                   	push   %ebp
  8009fe:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800a00:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a03:	8b 40 08             	mov    0x8(%eax),%eax
  800a06:	8d 50 01             	lea    0x1(%eax),%edx
  800a09:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a0c:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800a0f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a12:	8b 10                	mov    (%eax),%edx
  800a14:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a17:	8b 40 04             	mov    0x4(%eax),%eax
  800a1a:	39 c2                	cmp    %eax,%edx
  800a1c:	73 12                	jae    800a30 <sprintputch+0x33>
		*b->buf++ = ch;
  800a1e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a21:	8b 00                	mov    (%eax),%eax
  800a23:	8d 48 01             	lea    0x1(%eax),%ecx
  800a26:	8b 55 0c             	mov    0xc(%ebp),%edx
  800a29:	89 0a                	mov    %ecx,(%edx)
  800a2b:	8b 55 08             	mov    0x8(%ebp),%edx
  800a2e:	88 10                	mov    %dl,(%eax)
}
  800a30:	90                   	nop
  800a31:	5d                   	pop    %ebp
  800a32:	c3                   	ret    

00800a33 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800a33:	55                   	push   %ebp
  800a34:	89 e5                	mov    %esp,%ebp
  800a36:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800a39:	8b 45 08             	mov    0x8(%ebp),%eax
  800a3c:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800a3f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a42:	8d 50 ff             	lea    -0x1(%eax),%edx
  800a45:	8b 45 08             	mov    0x8(%ebp),%eax
  800a48:	01 d0                	add    %edx,%eax
  800a4a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a4d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800a54:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800a58:	74 06                	je     800a60 <vsnprintf+0x2d>
  800a5a:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800a5e:	7f 07                	jg     800a67 <vsnprintf+0x34>
		return -E_INVAL;
  800a60:	b8 03 00 00 00       	mov    $0x3,%eax
  800a65:	eb 20                	jmp    800a87 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800a67:	ff 75 14             	pushl  0x14(%ebp)
  800a6a:	ff 75 10             	pushl  0x10(%ebp)
  800a6d:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800a70:	50                   	push   %eax
  800a71:	68 fd 09 80 00       	push   $0x8009fd
  800a76:	e8 80 fb ff ff       	call   8005fb <vprintfmt>
  800a7b:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800a7e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800a81:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800a84:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800a87:	c9                   	leave  
  800a88:	c3                   	ret    

00800a89 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800a89:	55                   	push   %ebp
  800a8a:	89 e5                	mov    %esp,%ebp
  800a8c:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800a8f:	8d 45 10             	lea    0x10(%ebp),%eax
  800a92:	83 c0 04             	add    $0x4,%eax
  800a95:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800a98:	8b 45 10             	mov    0x10(%ebp),%eax
  800a9b:	ff 75 f4             	pushl  -0xc(%ebp)
  800a9e:	50                   	push   %eax
  800a9f:	ff 75 0c             	pushl  0xc(%ebp)
  800aa2:	ff 75 08             	pushl  0x8(%ebp)
  800aa5:	e8 89 ff ff ff       	call   800a33 <vsnprintf>
  800aaa:	83 c4 10             	add    $0x10,%esp
  800aad:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800ab0:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800ab3:	c9                   	leave  
  800ab4:	c3                   	ret    

00800ab5 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800ab5:	55                   	push   %ebp
  800ab6:	89 e5                	mov    %esp,%ebp
  800ab8:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800abb:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800ac2:	eb 06                	jmp    800aca <strlen+0x15>
		n++;
  800ac4:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800ac7:	ff 45 08             	incl   0x8(%ebp)
  800aca:	8b 45 08             	mov    0x8(%ebp),%eax
  800acd:	8a 00                	mov    (%eax),%al
  800acf:	84 c0                	test   %al,%al
  800ad1:	75 f1                	jne    800ac4 <strlen+0xf>
		n++;
	return n;
  800ad3:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800ad6:	c9                   	leave  
  800ad7:	c3                   	ret    

00800ad8 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800ad8:	55                   	push   %ebp
  800ad9:	89 e5                	mov    %esp,%ebp
  800adb:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800ade:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800ae5:	eb 09                	jmp    800af0 <strnlen+0x18>
		n++;
  800ae7:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800aea:	ff 45 08             	incl   0x8(%ebp)
  800aed:	ff 4d 0c             	decl   0xc(%ebp)
  800af0:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800af4:	74 09                	je     800aff <strnlen+0x27>
  800af6:	8b 45 08             	mov    0x8(%ebp),%eax
  800af9:	8a 00                	mov    (%eax),%al
  800afb:	84 c0                	test   %al,%al
  800afd:	75 e8                	jne    800ae7 <strnlen+0xf>
		n++;
	return n;
  800aff:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800b02:	c9                   	leave  
  800b03:	c3                   	ret    

00800b04 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800b04:	55                   	push   %ebp
  800b05:	89 e5                	mov    %esp,%ebp
  800b07:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800b0a:	8b 45 08             	mov    0x8(%ebp),%eax
  800b0d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800b10:	90                   	nop
  800b11:	8b 45 08             	mov    0x8(%ebp),%eax
  800b14:	8d 50 01             	lea    0x1(%eax),%edx
  800b17:	89 55 08             	mov    %edx,0x8(%ebp)
  800b1a:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b1d:	8d 4a 01             	lea    0x1(%edx),%ecx
  800b20:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800b23:	8a 12                	mov    (%edx),%dl
  800b25:	88 10                	mov    %dl,(%eax)
  800b27:	8a 00                	mov    (%eax),%al
  800b29:	84 c0                	test   %al,%al
  800b2b:	75 e4                	jne    800b11 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800b2d:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800b30:	c9                   	leave  
  800b31:	c3                   	ret    

00800b32 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800b32:	55                   	push   %ebp
  800b33:	89 e5                	mov    %esp,%ebp
  800b35:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800b38:	8b 45 08             	mov    0x8(%ebp),%eax
  800b3b:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800b3e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800b45:	eb 1f                	jmp    800b66 <strncpy+0x34>
		*dst++ = *src;
  800b47:	8b 45 08             	mov    0x8(%ebp),%eax
  800b4a:	8d 50 01             	lea    0x1(%eax),%edx
  800b4d:	89 55 08             	mov    %edx,0x8(%ebp)
  800b50:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b53:	8a 12                	mov    (%edx),%dl
  800b55:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800b57:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b5a:	8a 00                	mov    (%eax),%al
  800b5c:	84 c0                	test   %al,%al
  800b5e:	74 03                	je     800b63 <strncpy+0x31>
			src++;
  800b60:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800b63:	ff 45 fc             	incl   -0x4(%ebp)
  800b66:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800b69:	3b 45 10             	cmp    0x10(%ebp),%eax
  800b6c:	72 d9                	jb     800b47 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800b6e:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800b71:	c9                   	leave  
  800b72:	c3                   	ret    

00800b73 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800b73:	55                   	push   %ebp
  800b74:	89 e5                	mov    %esp,%ebp
  800b76:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800b79:	8b 45 08             	mov    0x8(%ebp),%eax
  800b7c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800b7f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800b83:	74 30                	je     800bb5 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800b85:	eb 16                	jmp    800b9d <strlcpy+0x2a>
			*dst++ = *src++;
  800b87:	8b 45 08             	mov    0x8(%ebp),%eax
  800b8a:	8d 50 01             	lea    0x1(%eax),%edx
  800b8d:	89 55 08             	mov    %edx,0x8(%ebp)
  800b90:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b93:	8d 4a 01             	lea    0x1(%edx),%ecx
  800b96:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800b99:	8a 12                	mov    (%edx),%dl
  800b9b:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800b9d:	ff 4d 10             	decl   0x10(%ebp)
  800ba0:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ba4:	74 09                	je     800baf <strlcpy+0x3c>
  800ba6:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ba9:	8a 00                	mov    (%eax),%al
  800bab:	84 c0                	test   %al,%al
  800bad:	75 d8                	jne    800b87 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800baf:	8b 45 08             	mov    0x8(%ebp),%eax
  800bb2:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800bb5:	8b 55 08             	mov    0x8(%ebp),%edx
  800bb8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800bbb:	29 c2                	sub    %eax,%edx
  800bbd:	89 d0                	mov    %edx,%eax
}
  800bbf:	c9                   	leave  
  800bc0:	c3                   	ret    

00800bc1 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800bc1:	55                   	push   %ebp
  800bc2:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800bc4:	eb 06                	jmp    800bcc <strcmp+0xb>
		p++, q++;
  800bc6:	ff 45 08             	incl   0x8(%ebp)
  800bc9:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800bcc:	8b 45 08             	mov    0x8(%ebp),%eax
  800bcf:	8a 00                	mov    (%eax),%al
  800bd1:	84 c0                	test   %al,%al
  800bd3:	74 0e                	je     800be3 <strcmp+0x22>
  800bd5:	8b 45 08             	mov    0x8(%ebp),%eax
  800bd8:	8a 10                	mov    (%eax),%dl
  800bda:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bdd:	8a 00                	mov    (%eax),%al
  800bdf:	38 c2                	cmp    %al,%dl
  800be1:	74 e3                	je     800bc6 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800be3:	8b 45 08             	mov    0x8(%ebp),%eax
  800be6:	8a 00                	mov    (%eax),%al
  800be8:	0f b6 d0             	movzbl %al,%edx
  800beb:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bee:	8a 00                	mov    (%eax),%al
  800bf0:	0f b6 c0             	movzbl %al,%eax
  800bf3:	29 c2                	sub    %eax,%edx
  800bf5:	89 d0                	mov    %edx,%eax
}
  800bf7:	5d                   	pop    %ebp
  800bf8:	c3                   	ret    

00800bf9 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800bf9:	55                   	push   %ebp
  800bfa:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800bfc:	eb 09                	jmp    800c07 <strncmp+0xe>
		n--, p++, q++;
  800bfe:	ff 4d 10             	decl   0x10(%ebp)
  800c01:	ff 45 08             	incl   0x8(%ebp)
  800c04:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800c07:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800c0b:	74 17                	je     800c24 <strncmp+0x2b>
  800c0d:	8b 45 08             	mov    0x8(%ebp),%eax
  800c10:	8a 00                	mov    (%eax),%al
  800c12:	84 c0                	test   %al,%al
  800c14:	74 0e                	je     800c24 <strncmp+0x2b>
  800c16:	8b 45 08             	mov    0x8(%ebp),%eax
  800c19:	8a 10                	mov    (%eax),%dl
  800c1b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c1e:	8a 00                	mov    (%eax),%al
  800c20:	38 c2                	cmp    %al,%dl
  800c22:	74 da                	je     800bfe <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800c24:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800c28:	75 07                	jne    800c31 <strncmp+0x38>
		return 0;
  800c2a:	b8 00 00 00 00       	mov    $0x0,%eax
  800c2f:	eb 14                	jmp    800c45 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800c31:	8b 45 08             	mov    0x8(%ebp),%eax
  800c34:	8a 00                	mov    (%eax),%al
  800c36:	0f b6 d0             	movzbl %al,%edx
  800c39:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c3c:	8a 00                	mov    (%eax),%al
  800c3e:	0f b6 c0             	movzbl %al,%eax
  800c41:	29 c2                	sub    %eax,%edx
  800c43:	89 d0                	mov    %edx,%eax
}
  800c45:	5d                   	pop    %ebp
  800c46:	c3                   	ret    

00800c47 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800c47:	55                   	push   %ebp
  800c48:	89 e5                	mov    %esp,%ebp
  800c4a:	83 ec 04             	sub    $0x4,%esp
  800c4d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c50:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800c53:	eb 12                	jmp    800c67 <strchr+0x20>
		if (*s == c)
  800c55:	8b 45 08             	mov    0x8(%ebp),%eax
  800c58:	8a 00                	mov    (%eax),%al
  800c5a:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800c5d:	75 05                	jne    800c64 <strchr+0x1d>
			return (char *) s;
  800c5f:	8b 45 08             	mov    0x8(%ebp),%eax
  800c62:	eb 11                	jmp    800c75 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800c64:	ff 45 08             	incl   0x8(%ebp)
  800c67:	8b 45 08             	mov    0x8(%ebp),%eax
  800c6a:	8a 00                	mov    (%eax),%al
  800c6c:	84 c0                	test   %al,%al
  800c6e:	75 e5                	jne    800c55 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800c70:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800c75:	c9                   	leave  
  800c76:	c3                   	ret    

00800c77 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800c77:	55                   	push   %ebp
  800c78:	89 e5                	mov    %esp,%ebp
  800c7a:	83 ec 04             	sub    $0x4,%esp
  800c7d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c80:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800c83:	eb 0d                	jmp    800c92 <strfind+0x1b>
		if (*s == c)
  800c85:	8b 45 08             	mov    0x8(%ebp),%eax
  800c88:	8a 00                	mov    (%eax),%al
  800c8a:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800c8d:	74 0e                	je     800c9d <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800c8f:	ff 45 08             	incl   0x8(%ebp)
  800c92:	8b 45 08             	mov    0x8(%ebp),%eax
  800c95:	8a 00                	mov    (%eax),%al
  800c97:	84 c0                	test   %al,%al
  800c99:	75 ea                	jne    800c85 <strfind+0xe>
  800c9b:	eb 01                	jmp    800c9e <strfind+0x27>
		if (*s == c)
			break;
  800c9d:	90                   	nop
	return (char *) s;
  800c9e:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800ca1:	c9                   	leave  
  800ca2:	c3                   	ret    

00800ca3 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800ca3:	55                   	push   %ebp
  800ca4:	89 e5                	mov    %esp,%ebp
  800ca6:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800ca9:	8b 45 08             	mov    0x8(%ebp),%eax
  800cac:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800caf:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800cb3:	76 63                	jbe    800d18 <memset+0x75>
		uint64 data_block = c;
  800cb5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cb8:	99                   	cltd   
  800cb9:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800cbc:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800cbf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800cc2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800cc5:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800cc9:	c1 e0 08             	shl    $0x8,%eax
  800ccc:	09 45 f0             	or     %eax,-0x10(%ebp)
  800ccf:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800cd2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800cd5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800cd8:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800cdc:	c1 e0 10             	shl    $0x10,%eax
  800cdf:	09 45 f0             	or     %eax,-0x10(%ebp)
  800ce2:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800ce5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ce8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800ceb:	89 c2                	mov    %eax,%edx
  800ced:	b8 00 00 00 00       	mov    $0x0,%eax
  800cf2:	09 45 f0             	or     %eax,-0x10(%ebp)
  800cf5:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800cf8:	eb 18                	jmp    800d12 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800cfa:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800cfd:	8d 41 08             	lea    0x8(%ecx),%eax
  800d00:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800d03:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d06:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d09:	89 01                	mov    %eax,(%ecx)
  800d0b:	89 51 04             	mov    %edx,0x4(%ecx)
  800d0e:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800d12:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800d16:	77 e2                	ja     800cfa <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800d18:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800d1c:	74 23                	je     800d41 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800d1e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d21:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800d24:	eb 0e                	jmp    800d34 <memset+0x91>
			*p8++ = (uint8)c;
  800d26:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800d29:	8d 50 01             	lea    0x1(%eax),%edx
  800d2c:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800d2f:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d32:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800d34:	8b 45 10             	mov    0x10(%ebp),%eax
  800d37:	8d 50 ff             	lea    -0x1(%eax),%edx
  800d3a:	89 55 10             	mov    %edx,0x10(%ebp)
  800d3d:	85 c0                	test   %eax,%eax
  800d3f:	75 e5                	jne    800d26 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800d41:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800d44:	c9                   	leave  
  800d45:	c3                   	ret    

00800d46 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800d46:	55                   	push   %ebp
  800d47:	89 e5                	mov    %esp,%ebp
  800d49:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800d4c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d4f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800d52:	8b 45 08             	mov    0x8(%ebp),%eax
  800d55:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800d58:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800d5c:	76 24                	jbe    800d82 <memcpy+0x3c>
		while(n >= 8){
  800d5e:	eb 1c                	jmp    800d7c <memcpy+0x36>
			*d64 = *s64;
  800d60:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d63:	8b 50 04             	mov    0x4(%eax),%edx
  800d66:	8b 00                	mov    (%eax),%eax
  800d68:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  800d6b:	89 01                	mov    %eax,(%ecx)
  800d6d:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  800d70:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  800d74:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  800d78:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  800d7c:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800d80:	77 de                	ja     800d60 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  800d82:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800d86:	74 31                	je     800db9 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  800d88:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d8b:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  800d8e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800d91:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  800d94:	eb 16                	jmp    800dac <memcpy+0x66>
			*d8++ = *s8++;
  800d96:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d99:	8d 50 01             	lea    0x1(%eax),%edx
  800d9c:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800d9f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800da2:	8d 4a 01             	lea    0x1(%edx),%ecx
  800da5:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  800da8:	8a 12                	mov    (%edx),%dl
  800daa:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  800dac:	8b 45 10             	mov    0x10(%ebp),%eax
  800daf:	8d 50 ff             	lea    -0x1(%eax),%edx
  800db2:	89 55 10             	mov    %edx,0x10(%ebp)
  800db5:	85 c0                	test   %eax,%eax
  800db7:	75 dd                	jne    800d96 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  800db9:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800dbc:	c9                   	leave  
  800dbd:	c3                   	ret    

00800dbe <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  800dbe:	55                   	push   %ebp
  800dbf:	89 e5                	mov    %esp,%ebp
  800dc1:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  800dc4:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dc7:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  800dca:	8b 45 08             	mov    0x8(%ebp),%eax
  800dcd:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  800dd0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800dd3:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800dd6:	73 50                	jae    800e28 <memmove+0x6a>
  800dd8:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800ddb:	8b 45 10             	mov    0x10(%ebp),%eax
  800dde:	01 d0                	add    %edx,%eax
  800de0:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800de3:	76 43                	jbe    800e28 <memmove+0x6a>
		s += n;
  800de5:	8b 45 10             	mov    0x10(%ebp),%eax
  800de8:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  800deb:	8b 45 10             	mov    0x10(%ebp),%eax
  800dee:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  800df1:	eb 10                	jmp    800e03 <memmove+0x45>
			*--d = *--s;
  800df3:	ff 4d f8             	decl   -0x8(%ebp)
  800df6:	ff 4d fc             	decl   -0x4(%ebp)
  800df9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800dfc:	8a 10                	mov    (%eax),%dl
  800dfe:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e01:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  800e03:	8b 45 10             	mov    0x10(%ebp),%eax
  800e06:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e09:	89 55 10             	mov    %edx,0x10(%ebp)
  800e0c:	85 c0                	test   %eax,%eax
  800e0e:	75 e3                	jne    800df3 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  800e10:	eb 23                	jmp    800e35 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  800e12:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e15:	8d 50 01             	lea    0x1(%eax),%edx
  800e18:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800e1b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800e1e:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e21:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  800e24:	8a 12                	mov    (%edx),%dl
  800e26:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  800e28:	8b 45 10             	mov    0x10(%ebp),%eax
  800e2b:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e2e:	89 55 10             	mov    %edx,0x10(%ebp)
  800e31:	85 c0                	test   %eax,%eax
  800e33:	75 dd                	jne    800e12 <memmove+0x54>
			*d++ = *s++;

	return dst;
  800e35:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800e38:	c9                   	leave  
  800e39:	c3                   	ret    

00800e3a <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  800e3a:	55                   	push   %ebp
  800e3b:	89 e5                	mov    %esp,%ebp
  800e3d:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  800e40:	8b 45 08             	mov    0x8(%ebp),%eax
  800e43:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  800e46:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e49:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  800e4c:	eb 2a                	jmp    800e78 <memcmp+0x3e>
		if (*s1 != *s2)
  800e4e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e51:	8a 10                	mov    (%eax),%dl
  800e53:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e56:	8a 00                	mov    (%eax),%al
  800e58:	38 c2                	cmp    %al,%dl
  800e5a:	74 16                	je     800e72 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  800e5c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e5f:	8a 00                	mov    (%eax),%al
  800e61:	0f b6 d0             	movzbl %al,%edx
  800e64:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e67:	8a 00                	mov    (%eax),%al
  800e69:	0f b6 c0             	movzbl %al,%eax
  800e6c:	29 c2                	sub    %eax,%edx
  800e6e:	89 d0                	mov    %edx,%eax
  800e70:	eb 18                	jmp    800e8a <memcmp+0x50>
		s1++, s2++;
  800e72:	ff 45 fc             	incl   -0x4(%ebp)
  800e75:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  800e78:	8b 45 10             	mov    0x10(%ebp),%eax
  800e7b:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e7e:	89 55 10             	mov    %edx,0x10(%ebp)
  800e81:	85 c0                	test   %eax,%eax
  800e83:	75 c9                	jne    800e4e <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  800e85:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800e8a:	c9                   	leave  
  800e8b:	c3                   	ret    

00800e8c <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  800e8c:	55                   	push   %ebp
  800e8d:	89 e5                	mov    %esp,%ebp
  800e8f:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  800e92:	8b 55 08             	mov    0x8(%ebp),%edx
  800e95:	8b 45 10             	mov    0x10(%ebp),%eax
  800e98:	01 d0                	add    %edx,%eax
  800e9a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  800e9d:	eb 15                	jmp    800eb4 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  800e9f:	8b 45 08             	mov    0x8(%ebp),%eax
  800ea2:	8a 00                	mov    (%eax),%al
  800ea4:	0f b6 d0             	movzbl %al,%edx
  800ea7:	8b 45 0c             	mov    0xc(%ebp),%eax
  800eaa:	0f b6 c0             	movzbl %al,%eax
  800ead:	39 c2                	cmp    %eax,%edx
  800eaf:	74 0d                	je     800ebe <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  800eb1:	ff 45 08             	incl   0x8(%ebp)
  800eb4:	8b 45 08             	mov    0x8(%ebp),%eax
  800eb7:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  800eba:	72 e3                	jb     800e9f <memfind+0x13>
  800ebc:	eb 01                	jmp    800ebf <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  800ebe:	90                   	nop
	return (void *) s;
  800ebf:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800ec2:	c9                   	leave  
  800ec3:	c3                   	ret    

00800ec4 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  800ec4:	55                   	push   %ebp
  800ec5:	89 e5                	mov    %esp,%ebp
  800ec7:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  800eca:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  800ed1:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  800ed8:	eb 03                	jmp    800edd <strtol+0x19>
		s++;
  800eda:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  800edd:	8b 45 08             	mov    0x8(%ebp),%eax
  800ee0:	8a 00                	mov    (%eax),%al
  800ee2:	3c 20                	cmp    $0x20,%al
  800ee4:	74 f4                	je     800eda <strtol+0x16>
  800ee6:	8b 45 08             	mov    0x8(%ebp),%eax
  800ee9:	8a 00                	mov    (%eax),%al
  800eeb:	3c 09                	cmp    $0x9,%al
  800eed:	74 eb                	je     800eda <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  800eef:	8b 45 08             	mov    0x8(%ebp),%eax
  800ef2:	8a 00                	mov    (%eax),%al
  800ef4:	3c 2b                	cmp    $0x2b,%al
  800ef6:	75 05                	jne    800efd <strtol+0x39>
		s++;
  800ef8:	ff 45 08             	incl   0x8(%ebp)
  800efb:	eb 13                	jmp    800f10 <strtol+0x4c>
	else if (*s == '-')
  800efd:	8b 45 08             	mov    0x8(%ebp),%eax
  800f00:	8a 00                	mov    (%eax),%al
  800f02:	3c 2d                	cmp    $0x2d,%al
  800f04:	75 0a                	jne    800f10 <strtol+0x4c>
		s++, neg = 1;
  800f06:	ff 45 08             	incl   0x8(%ebp)
  800f09:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  800f10:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f14:	74 06                	je     800f1c <strtol+0x58>
  800f16:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  800f1a:	75 20                	jne    800f3c <strtol+0x78>
  800f1c:	8b 45 08             	mov    0x8(%ebp),%eax
  800f1f:	8a 00                	mov    (%eax),%al
  800f21:	3c 30                	cmp    $0x30,%al
  800f23:	75 17                	jne    800f3c <strtol+0x78>
  800f25:	8b 45 08             	mov    0x8(%ebp),%eax
  800f28:	40                   	inc    %eax
  800f29:	8a 00                	mov    (%eax),%al
  800f2b:	3c 78                	cmp    $0x78,%al
  800f2d:	75 0d                	jne    800f3c <strtol+0x78>
		s += 2, base = 16;
  800f2f:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  800f33:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  800f3a:	eb 28                	jmp    800f64 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  800f3c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f40:	75 15                	jne    800f57 <strtol+0x93>
  800f42:	8b 45 08             	mov    0x8(%ebp),%eax
  800f45:	8a 00                	mov    (%eax),%al
  800f47:	3c 30                	cmp    $0x30,%al
  800f49:	75 0c                	jne    800f57 <strtol+0x93>
		s++, base = 8;
  800f4b:	ff 45 08             	incl   0x8(%ebp)
  800f4e:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  800f55:	eb 0d                	jmp    800f64 <strtol+0xa0>
	else if (base == 0)
  800f57:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f5b:	75 07                	jne    800f64 <strtol+0xa0>
		base = 10;
  800f5d:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  800f64:	8b 45 08             	mov    0x8(%ebp),%eax
  800f67:	8a 00                	mov    (%eax),%al
  800f69:	3c 2f                	cmp    $0x2f,%al
  800f6b:	7e 19                	jle    800f86 <strtol+0xc2>
  800f6d:	8b 45 08             	mov    0x8(%ebp),%eax
  800f70:	8a 00                	mov    (%eax),%al
  800f72:	3c 39                	cmp    $0x39,%al
  800f74:	7f 10                	jg     800f86 <strtol+0xc2>
			dig = *s - '0';
  800f76:	8b 45 08             	mov    0x8(%ebp),%eax
  800f79:	8a 00                	mov    (%eax),%al
  800f7b:	0f be c0             	movsbl %al,%eax
  800f7e:	83 e8 30             	sub    $0x30,%eax
  800f81:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800f84:	eb 42                	jmp    800fc8 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  800f86:	8b 45 08             	mov    0x8(%ebp),%eax
  800f89:	8a 00                	mov    (%eax),%al
  800f8b:	3c 60                	cmp    $0x60,%al
  800f8d:	7e 19                	jle    800fa8 <strtol+0xe4>
  800f8f:	8b 45 08             	mov    0x8(%ebp),%eax
  800f92:	8a 00                	mov    (%eax),%al
  800f94:	3c 7a                	cmp    $0x7a,%al
  800f96:	7f 10                	jg     800fa8 <strtol+0xe4>
			dig = *s - 'a' + 10;
  800f98:	8b 45 08             	mov    0x8(%ebp),%eax
  800f9b:	8a 00                	mov    (%eax),%al
  800f9d:	0f be c0             	movsbl %al,%eax
  800fa0:	83 e8 57             	sub    $0x57,%eax
  800fa3:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800fa6:	eb 20                	jmp    800fc8 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  800fa8:	8b 45 08             	mov    0x8(%ebp),%eax
  800fab:	8a 00                	mov    (%eax),%al
  800fad:	3c 40                	cmp    $0x40,%al
  800faf:	7e 39                	jle    800fea <strtol+0x126>
  800fb1:	8b 45 08             	mov    0x8(%ebp),%eax
  800fb4:	8a 00                	mov    (%eax),%al
  800fb6:	3c 5a                	cmp    $0x5a,%al
  800fb8:	7f 30                	jg     800fea <strtol+0x126>
			dig = *s - 'A' + 10;
  800fba:	8b 45 08             	mov    0x8(%ebp),%eax
  800fbd:	8a 00                	mov    (%eax),%al
  800fbf:	0f be c0             	movsbl %al,%eax
  800fc2:	83 e8 37             	sub    $0x37,%eax
  800fc5:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  800fc8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800fcb:	3b 45 10             	cmp    0x10(%ebp),%eax
  800fce:	7d 19                	jge    800fe9 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  800fd0:	ff 45 08             	incl   0x8(%ebp)
  800fd3:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800fd6:	0f af 45 10          	imul   0x10(%ebp),%eax
  800fda:	89 c2                	mov    %eax,%edx
  800fdc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800fdf:	01 d0                	add    %edx,%eax
  800fe1:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  800fe4:	e9 7b ff ff ff       	jmp    800f64 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  800fe9:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  800fea:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800fee:	74 08                	je     800ff8 <strtol+0x134>
		*endptr = (char *) s;
  800ff0:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ff3:	8b 55 08             	mov    0x8(%ebp),%edx
  800ff6:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  800ff8:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  800ffc:	74 07                	je     801005 <strtol+0x141>
  800ffe:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801001:	f7 d8                	neg    %eax
  801003:	eb 03                	jmp    801008 <strtol+0x144>
  801005:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801008:	c9                   	leave  
  801009:	c3                   	ret    

0080100a <ltostr>:

void
ltostr(long value, char *str)
{
  80100a:	55                   	push   %ebp
  80100b:	89 e5                	mov    %esp,%ebp
  80100d:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801010:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801017:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  80101e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801022:	79 13                	jns    801037 <ltostr+0x2d>
	{
		neg = 1;
  801024:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  80102b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80102e:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801031:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801034:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801037:	8b 45 08             	mov    0x8(%ebp),%eax
  80103a:	b9 0a 00 00 00       	mov    $0xa,%ecx
  80103f:	99                   	cltd   
  801040:	f7 f9                	idiv   %ecx
  801042:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801045:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801048:	8d 50 01             	lea    0x1(%eax),%edx
  80104b:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80104e:	89 c2                	mov    %eax,%edx
  801050:	8b 45 0c             	mov    0xc(%ebp),%eax
  801053:	01 d0                	add    %edx,%eax
  801055:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801058:	83 c2 30             	add    $0x30,%edx
  80105b:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  80105d:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801060:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801065:	f7 e9                	imul   %ecx
  801067:	c1 fa 02             	sar    $0x2,%edx
  80106a:	89 c8                	mov    %ecx,%eax
  80106c:	c1 f8 1f             	sar    $0x1f,%eax
  80106f:	29 c2                	sub    %eax,%edx
  801071:	89 d0                	mov    %edx,%eax
  801073:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801076:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80107a:	75 bb                	jne    801037 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  80107c:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801083:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801086:	48                   	dec    %eax
  801087:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  80108a:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80108e:	74 3d                	je     8010cd <ltostr+0xc3>
		start = 1 ;
  801090:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801097:	eb 34                	jmp    8010cd <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801099:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80109c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80109f:	01 d0                	add    %edx,%eax
  8010a1:	8a 00                	mov    (%eax),%al
  8010a3:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8010a6:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010a9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010ac:	01 c2                	add    %eax,%edx
  8010ae:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8010b1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010b4:	01 c8                	add    %ecx,%eax
  8010b6:	8a 00                	mov    (%eax),%al
  8010b8:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  8010ba:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8010bd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010c0:	01 c2                	add    %eax,%edx
  8010c2:	8a 45 eb             	mov    -0x15(%ebp),%al
  8010c5:	88 02                	mov    %al,(%edx)
		start++ ;
  8010c7:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8010ca:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8010cd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8010d0:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8010d3:	7c c4                	jl     801099 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  8010d5:	8b 55 f8             	mov    -0x8(%ebp),%edx
  8010d8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010db:	01 d0                	add    %edx,%eax
  8010dd:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  8010e0:	90                   	nop
  8010e1:	c9                   	leave  
  8010e2:	c3                   	ret    

008010e3 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  8010e3:	55                   	push   %ebp
  8010e4:	89 e5                	mov    %esp,%ebp
  8010e6:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  8010e9:	ff 75 08             	pushl  0x8(%ebp)
  8010ec:	e8 c4 f9 ff ff       	call   800ab5 <strlen>
  8010f1:	83 c4 04             	add    $0x4,%esp
  8010f4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  8010f7:	ff 75 0c             	pushl  0xc(%ebp)
  8010fa:	e8 b6 f9 ff ff       	call   800ab5 <strlen>
  8010ff:	83 c4 04             	add    $0x4,%esp
  801102:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801105:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  80110c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801113:	eb 17                	jmp    80112c <strcconcat+0x49>
		final[s] = str1[s] ;
  801115:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801118:	8b 45 10             	mov    0x10(%ebp),%eax
  80111b:	01 c2                	add    %eax,%edx
  80111d:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801120:	8b 45 08             	mov    0x8(%ebp),%eax
  801123:	01 c8                	add    %ecx,%eax
  801125:	8a 00                	mov    (%eax),%al
  801127:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801129:	ff 45 fc             	incl   -0x4(%ebp)
  80112c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80112f:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801132:	7c e1                	jl     801115 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801134:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  80113b:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801142:	eb 1f                	jmp    801163 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801144:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801147:	8d 50 01             	lea    0x1(%eax),%edx
  80114a:	89 55 fc             	mov    %edx,-0x4(%ebp)
  80114d:	89 c2                	mov    %eax,%edx
  80114f:	8b 45 10             	mov    0x10(%ebp),%eax
  801152:	01 c2                	add    %eax,%edx
  801154:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801157:	8b 45 0c             	mov    0xc(%ebp),%eax
  80115a:	01 c8                	add    %ecx,%eax
  80115c:	8a 00                	mov    (%eax),%al
  80115e:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801160:	ff 45 f8             	incl   -0x8(%ebp)
  801163:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801166:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801169:	7c d9                	jl     801144 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  80116b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80116e:	8b 45 10             	mov    0x10(%ebp),%eax
  801171:	01 d0                	add    %edx,%eax
  801173:	c6 00 00             	movb   $0x0,(%eax)
}
  801176:	90                   	nop
  801177:	c9                   	leave  
  801178:	c3                   	ret    

00801179 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801179:	55                   	push   %ebp
  80117a:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  80117c:	8b 45 14             	mov    0x14(%ebp),%eax
  80117f:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801185:	8b 45 14             	mov    0x14(%ebp),%eax
  801188:	8b 00                	mov    (%eax),%eax
  80118a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801191:	8b 45 10             	mov    0x10(%ebp),%eax
  801194:	01 d0                	add    %edx,%eax
  801196:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  80119c:	eb 0c                	jmp    8011aa <strsplit+0x31>
			*string++ = 0;
  80119e:	8b 45 08             	mov    0x8(%ebp),%eax
  8011a1:	8d 50 01             	lea    0x1(%eax),%edx
  8011a4:	89 55 08             	mov    %edx,0x8(%ebp)
  8011a7:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8011aa:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ad:	8a 00                	mov    (%eax),%al
  8011af:	84 c0                	test   %al,%al
  8011b1:	74 18                	je     8011cb <strsplit+0x52>
  8011b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8011b6:	8a 00                	mov    (%eax),%al
  8011b8:	0f be c0             	movsbl %al,%eax
  8011bb:	50                   	push   %eax
  8011bc:	ff 75 0c             	pushl  0xc(%ebp)
  8011bf:	e8 83 fa ff ff       	call   800c47 <strchr>
  8011c4:	83 c4 08             	add    $0x8,%esp
  8011c7:	85 c0                	test   %eax,%eax
  8011c9:	75 d3                	jne    80119e <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  8011cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ce:	8a 00                	mov    (%eax),%al
  8011d0:	84 c0                	test   %al,%al
  8011d2:	74 5a                	je     80122e <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  8011d4:	8b 45 14             	mov    0x14(%ebp),%eax
  8011d7:	8b 00                	mov    (%eax),%eax
  8011d9:	83 f8 0f             	cmp    $0xf,%eax
  8011dc:	75 07                	jne    8011e5 <strsplit+0x6c>
		{
			return 0;
  8011de:	b8 00 00 00 00       	mov    $0x0,%eax
  8011e3:	eb 66                	jmp    80124b <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  8011e5:	8b 45 14             	mov    0x14(%ebp),%eax
  8011e8:	8b 00                	mov    (%eax),%eax
  8011ea:	8d 48 01             	lea    0x1(%eax),%ecx
  8011ed:	8b 55 14             	mov    0x14(%ebp),%edx
  8011f0:	89 0a                	mov    %ecx,(%edx)
  8011f2:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8011f9:	8b 45 10             	mov    0x10(%ebp),%eax
  8011fc:	01 c2                	add    %eax,%edx
  8011fe:	8b 45 08             	mov    0x8(%ebp),%eax
  801201:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801203:	eb 03                	jmp    801208 <strsplit+0x8f>
			string++;
  801205:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801208:	8b 45 08             	mov    0x8(%ebp),%eax
  80120b:	8a 00                	mov    (%eax),%al
  80120d:	84 c0                	test   %al,%al
  80120f:	74 8b                	je     80119c <strsplit+0x23>
  801211:	8b 45 08             	mov    0x8(%ebp),%eax
  801214:	8a 00                	mov    (%eax),%al
  801216:	0f be c0             	movsbl %al,%eax
  801219:	50                   	push   %eax
  80121a:	ff 75 0c             	pushl  0xc(%ebp)
  80121d:	e8 25 fa ff ff       	call   800c47 <strchr>
  801222:	83 c4 08             	add    $0x8,%esp
  801225:	85 c0                	test   %eax,%eax
  801227:	74 dc                	je     801205 <strsplit+0x8c>
			string++;
	}
  801229:	e9 6e ff ff ff       	jmp    80119c <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  80122e:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  80122f:	8b 45 14             	mov    0x14(%ebp),%eax
  801232:	8b 00                	mov    (%eax),%eax
  801234:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80123b:	8b 45 10             	mov    0x10(%ebp),%eax
  80123e:	01 d0                	add    %edx,%eax
  801240:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801246:	b8 01 00 00 00       	mov    $0x1,%eax
}
  80124b:	c9                   	leave  
  80124c:	c3                   	ret    

0080124d <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  80124d:	55                   	push   %ebp
  80124e:	89 e5                	mov    %esp,%ebp
  801250:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801253:	8b 45 08             	mov    0x8(%ebp),%eax
  801256:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801259:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801260:	eb 4a                	jmp    8012ac <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801262:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801265:	8b 45 08             	mov    0x8(%ebp),%eax
  801268:	01 c2                	add    %eax,%edx
  80126a:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80126d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801270:	01 c8                	add    %ecx,%eax
  801272:	8a 00                	mov    (%eax),%al
  801274:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801276:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801279:	8b 45 0c             	mov    0xc(%ebp),%eax
  80127c:	01 d0                	add    %edx,%eax
  80127e:	8a 00                	mov    (%eax),%al
  801280:	3c 40                	cmp    $0x40,%al
  801282:	7e 25                	jle    8012a9 <str2lower+0x5c>
  801284:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801287:	8b 45 0c             	mov    0xc(%ebp),%eax
  80128a:	01 d0                	add    %edx,%eax
  80128c:	8a 00                	mov    (%eax),%al
  80128e:	3c 5a                	cmp    $0x5a,%al
  801290:	7f 17                	jg     8012a9 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801292:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801295:	8b 45 08             	mov    0x8(%ebp),%eax
  801298:	01 d0                	add    %edx,%eax
  80129a:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80129d:	8b 55 08             	mov    0x8(%ebp),%edx
  8012a0:	01 ca                	add    %ecx,%edx
  8012a2:	8a 12                	mov    (%edx),%dl
  8012a4:	83 c2 20             	add    $0x20,%edx
  8012a7:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8012a9:	ff 45 fc             	incl   -0x4(%ebp)
  8012ac:	ff 75 0c             	pushl  0xc(%ebp)
  8012af:	e8 01 f8 ff ff       	call   800ab5 <strlen>
  8012b4:	83 c4 04             	add    $0x4,%esp
  8012b7:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8012ba:	7f a6                	jg     801262 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  8012bc:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8012bf:	c9                   	leave  
  8012c0:	c3                   	ret    

008012c1 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8012c1:	55                   	push   %ebp
  8012c2:	89 e5                	mov    %esp,%ebp
  8012c4:	57                   	push   %edi
  8012c5:	56                   	push   %esi
  8012c6:	53                   	push   %ebx
  8012c7:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8012ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8012cd:	8b 55 0c             	mov    0xc(%ebp),%edx
  8012d0:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8012d3:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8012d6:	8b 7d 18             	mov    0x18(%ebp),%edi
  8012d9:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8012dc:	cd 30                	int    $0x30
  8012de:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8012e1:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8012e4:	83 c4 10             	add    $0x10,%esp
  8012e7:	5b                   	pop    %ebx
  8012e8:	5e                   	pop    %esi
  8012e9:	5f                   	pop    %edi
  8012ea:	5d                   	pop    %ebp
  8012eb:	c3                   	ret    

008012ec <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  8012ec:	55                   	push   %ebp
  8012ed:	89 e5                	mov    %esp,%ebp
  8012ef:	83 ec 04             	sub    $0x4,%esp
  8012f2:	8b 45 10             	mov    0x10(%ebp),%eax
  8012f5:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  8012f8:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8012fb:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8012ff:	8b 45 08             	mov    0x8(%ebp),%eax
  801302:	6a 00                	push   $0x0
  801304:	51                   	push   %ecx
  801305:	52                   	push   %edx
  801306:	ff 75 0c             	pushl  0xc(%ebp)
  801309:	50                   	push   %eax
  80130a:	6a 00                	push   $0x0
  80130c:	e8 b0 ff ff ff       	call   8012c1 <syscall>
  801311:	83 c4 18             	add    $0x18,%esp
}
  801314:	90                   	nop
  801315:	c9                   	leave  
  801316:	c3                   	ret    

00801317 <sys_cgetc>:

int
sys_cgetc(void)
{
  801317:	55                   	push   %ebp
  801318:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  80131a:	6a 00                	push   $0x0
  80131c:	6a 00                	push   $0x0
  80131e:	6a 00                	push   $0x0
  801320:	6a 00                	push   $0x0
  801322:	6a 00                	push   $0x0
  801324:	6a 02                	push   $0x2
  801326:	e8 96 ff ff ff       	call   8012c1 <syscall>
  80132b:	83 c4 18             	add    $0x18,%esp
}
  80132e:	c9                   	leave  
  80132f:	c3                   	ret    

00801330 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801330:	55                   	push   %ebp
  801331:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801333:	6a 00                	push   $0x0
  801335:	6a 00                	push   $0x0
  801337:	6a 00                	push   $0x0
  801339:	6a 00                	push   $0x0
  80133b:	6a 00                	push   $0x0
  80133d:	6a 03                	push   $0x3
  80133f:	e8 7d ff ff ff       	call   8012c1 <syscall>
  801344:	83 c4 18             	add    $0x18,%esp
}
  801347:	90                   	nop
  801348:	c9                   	leave  
  801349:	c3                   	ret    

0080134a <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  80134a:	55                   	push   %ebp
  80134b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  80134d:	6a 00                	push   $0x0
  80134f:	6a 00                	push   $0x0
  801351:	6a 00                	push   $0x0
  801353:	6a 00                	push   $0x0
  801355:	6a 00                	push   $0x0
  801357:	6a 04                	push   $0x4
  801359:	e8 63 ff ff ff       	call   8012c1 <syscall>
  80135e:	83 c4 18             	add    $0x18,%esp
}
  801361:	90                   	nop
  801362:	c9                   	leave  
  801363:	c3                   	ret    

00801364 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801364:	55                   	push   %ebp
  801365:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801367:	8b 55 0c             	mov    0xc(%ebp),%edx
  80136a:	8b 45 08             	mov    0x8(%ebp),%eax
  80136d:	6a 00                	push   $0x0
  80136f:	6a 00                	push   $0x0
  801371:	6a 00                	push   $0x0
  801373:	52                   	push   %edx
  801374:	50                   	push   %eax
  801375:	6a 08                	push   $0x8
  801377:	e8 45 ff ff ff       	call   8012c1 <syscall>
  80137c:	83 c4 18             	add    $0x18,%esp
}
  80137f:	c9                   	leave  
  801380:	c3                   	ret    

00801381 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801381:	55                   	push   %ebp
  801382:	89 e5                	mov    %esp,%ebp
  801384:	56                   	push   %esi
  801385:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801386:	8b 75 18             	mov    0x18(%ebp),%esi
  801389:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80138c:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80138f:	8b 55 0c             	mov    0xc(%ebp),%edx
  801392:	8b 45 08             	mov    0x8(%ebp),%eax
  801395:	56                   	push   %esi
  801396:	53                   	push   %ebx
  801397:	51                   	push   %ecx
  801398:	52                   	push   %edx
  801399:	50                   	push   %eax
  80139a:	6a 09                	push   $0x9
  80139c:	e8 20 ff ff ff       	call   8012c1 <syscall>
  8013a1:	83 c4 18             	add    $0x18,%esp
}
  8013a4:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8013a7:	5b                   	pop    %ebx
  8013a8:	5e                   	pop    %esi
  8013a9:	5d                   	pop    %ebp
  8013aa:	c3                   	ret    

008013ab <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8013ab:	55                   	push   %ebp
  8013ac:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8013ae:	6a 00                	push   $0x0
  8013b0:	6a 00                	push   $0x0
  8013b2:	6a 00                	push   $0x0
  8013b4:	6a 00                	push   $0x0
  8013b6:	ff 75 08             	pushl  0x8(%ebp)
  8013b9:	6a 0a                	push   $0xa
  8013bb:	e8 01 ff ff ff       	call   8012c1 <syscall>
  8013c0:	83 c4 18             	add    $0x18,%esp
}
  8013c3:	c9                   	leave  
  8013c4:	c3                   	ret    

008013c5 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8013c5:	55                   	push   %ebp
  8013c6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8013c8:	6a 00                	push   $0x0
  8013ca:	6a 00                	push   $0x0
  8013cc:	6a 00                	push   $0x0
  8013ce:	ff 75 0c             	pushl  0xc(%ebp)
  8013d1:	ff 75 08             	pushl  0x8(%ebp)
  8013d4:	6a 0b                	push   $0xb
  8013d6:	e8 e6 fe ff ff       	call   8012c1 <syscall>
  8013db:	83 c4 18             	add    $0x18,%esp
}
  8013de:	c9                   	leave  
  8013df:	c3                   	ret    

008013e0 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8013e0:	55                   	push   %ebp
  8013e1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8013e3:	6a 00                	push   $0x0
  8013e5:	6a 00                	push   $0x0
  8013e7:	6a 00                	push   $0x0
  8013e9:	6a 00                	push   $0x0
  8013eb:	6a 00                	push   $0x0
  8013ed:	6a 0c                	push   $0xc
  8013ef:	e8 cd fe ff ff       	call   8012c1 <syscall>
  8013f4:	83 c4 18             	add    $0x18,%esp
}
  8013f7:	c9                   	leave  
  8013f8:	c3                   	ret    

008013f9 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8013f9:	55                   	push   %ebp
  8013fa:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8013fc:	6a 00                	push   $0x0
  8013fe:	6a 00                	push   $0x0
  801400:	6a 00                	push   $0x0
  801402:	6a 00                	push   $0x0
  801404:	6a 00                	push   $0x0
  801406:	6a 0d                	push   $0xd
  801408:	e8 b4 fe ff ff       	call   8012c1 <syscall>
  80140d:	83 c4 18             	add    $0x18,%esp
}
  801410:	c9                   	leave  
  801411:	c3                   	ret    

00801412 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801412:	55                   	push   %ebp
  801413:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801415:	6a 00                	push   $0x0
  801417:	6a 00                	push   $0x0
  801419:	6a 00                	push   $0x0
  80141b:	6a 00                	push   $0x0
  80141d:	6a 00                	push   $0x0
  80141f:	6a 0e                	push   $0xe
  801421:	e8 9b fe ff ff       	call   8012c1 <syscall>
  801426:	83 c4 18             	add    $0x18,%esp
}
  801429:	c9                   	leave  
  80142a:	c3                   	ret    

0080142b <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  80142b:	55                   	push   %ebp
  80142c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  80142e:	6a 00                	push   $0x0
  801430:	6a 00                	push   $0x0
  801432:	6a 00                	push   $0x0
  801434:	6a 00                	push   $0x0
  801436:	6a 00                	push   $0x0
  801438:	6a 0f                	push   $0xf
  80143a:	e8 82 fe ff ff       	call   8012c1 <syscall>
  80143f:	83 c4 18             	add    $0x18,%esp
}
  801442:	c9                   	leave  
  801443:	c3                   	ret    

00801444 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801444:	55                   	push   %ebp
  801445:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801447:	6a 00                	push   $0x0
  801449:	6a 00                	push   $0x0
  80144b:	6a 00                	push   $0x0
  80144d:	6a 00                	push   $0x0
  80144f:	ff 75 08             	pushl  0x8(%ebp)
  801452:	6a 10                	push   $0x10
  801454:	e8 68 fe ff ff       	call   8012c1 <syscall>
  801459:	83 c4 18             	add    $0x18,%esp
}
  80145c:	c9                   	leave  
  80145d:	c3                   	ret    

0080145e <sys_scarce_memory>:

void sys_scarce_memory()
{
  80145e:	55                   	push   %ebp
  80145f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801461:	6a 00                	push   $0x0
  801463:	6a 00                	push   $0x0
  801465:	6a 00                	push   $0x0
  801467:	6a 00                	push   $0x0
  801469:	6a 00                	push   $0x0
  80146b:	6a 11                	push   $0x11
  80146d:	e8 4f fe ff ff       	call   8012c1 <syscall>
  801472:	83 c4 18             	add    $0x18,%esp
}
  801475:	90                   	nop
  801476:	c9                   	leave  
  801477:	c3                   	ret    

00801478 <sys_cputc>:

void
sys_cputc(const char c)
{
  801478:	55                   	push   %ebp
  801479:	89 e5                	mov    %esp,%ebp
  80147b:	83 ec 04             	sub    $0x4,%esp
  80147e:	8b 45 08             	mov    0x8(%ebp),%eax
  801481:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801484:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801488:	6a 00                	push   $0x0
  80148a:	6a 00                	push   $0x0
  80148c:	6a 00                	push   $0x0
  80148e:	6a 00                	push   $0x0
  801490:	50                   	push   %eax
  801491:	6a 01                	push   $0x1
  801493:	e8 29 fe ff ff       	call   8012c1 <syscall>
  801498:	83 c4 18             	add    $0x18,%esp
}
  80149b:	90                   	nop
  80149c:	c9                   	leave  
  80149d:	c3                   	ret    

0080149e <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  80149e:	55                   	push   %ebp
  80149f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8014a1:	6a 00                	push   $0x0
  8014a3:	6a 00                	push   $0x0
  8014a5:	6a 00                	push   $0x0
  8014a7:	6a 00                	push   $0x0
  8014a9:	6a 00                	push   $0x0
  8014ab:	6a 14                	push   $0x14
  8014ad:	e8 0f fe ff ff       	call   8012c1 <syscall>
  8014b2:	83 c4 18             	add    $0x18,%esp
}
  8014b5:	90                   	nop
  8014b6:	c9                   	leave  
  8014b7:	c3                   	ret    

008014b8 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8014b8:	55                   	push   %ebp
  8014b9:	89 e5                	mov    %esp,%ebp
  8014bb:	83 ec 04             	sub    $0x4,%esp
  8014be:	8b 45 10             	mov    0x10(%ebp),%eax
  8014c1:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8014c4:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8014c7:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8014cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8014ce:	6a 00                	push   $0x0
  8014d0:	51                   	push   %ecx
  8014d1:	52                   	push   %edx
  8014d2:	ff 75 0c             	pushl  0xc(%ebp)
  8014d5:	50                   	push   %eax
  8014d6:	6a 15                	push   $0x15
  8014d8:	e8 e4 fd ff ff       	call   8012c1 <syscall>
  8014dd:	83 c4 18             	add    $0x18,%esp
}
  8014e0:	c9                   	leave  
  8014e1:	c3                   	ret    

008014e2 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8014e2:	55                   	push   %ebp
  8014e3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8014e5:	8b 55 10             	mov    0x10(%ebp),%edx
  8014e8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014eb:	6a 00                	push   $0x0
  8014ed:	6a 00                	push   $0x0
  8014ef:	52                   	push   %edx
  8014f0:	50                   	push   %eax
  8014f1:	ff 75 08             	pushl  0x8(%ebp)
  8014f4:	6a 16                	push   $0x16
  8014f6:	e8 c6 fd ff ff       	call   8012c1 <syscall>
  8014fb:	83 c4 18             	add    $0x18,%esp
}
  8014fe:	c9                   	leave  
  8014ff:	c3                   	ret    

00801500 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801500:	55                   	push   %ebp
  801501:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801503:	8b 55 0c             	mov    0xc(%ebp),%edx
  801506:	8b 45 08             	mov    0x8(%ebp),%eax
  801509:	6a 00                	push   $0x0
  80150b:	6a 00                	push   $0x0
  80150d:	6a 00                	push   $0x0
  80150f:	52                   	push   %edx
  801510:	50                   	push   %eax
  801511:	6a 17                	push   $0x17
  801513:	e8 a9 fd ff ff       	call   8012c1 <syscall>
  801518:	83 c4 18             	add    $0x18,%esp
}
  80151b:	c9                   	leave  
  80151c:	c3                   	ret    

0080151d <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  80151d:	55                   	push   %ebp
  80151e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801520:	8b 55 0c             	mov    0xc(%ebp),%edx
  801523:	8b 45 08             	mov    0x8(%ebp),%eax
  801526:	6a 00                	push   $0x0
  801528:	6a 00                	push   $0x0
  80152a:	6a 00                	push   $0x0
  80152c:	52                   	push   %edx
  80152d:	50                   	push   %eax
  80152e:	6a 18                	push   $0x18
  801530:	e8 8c fd ff ff       	call   8012c1 <syscall>
  801535:	83 c4 18             	add    $0x18,%esp
}
  801538:	c9                   	leave  
  801539:	c3                   	ret    

0080153a <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  80153a:	55                   	push   %ebp
  80153b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  80153d:	8b 45 08             	mov    0x8(%ebp),%eax
  801540:	6a 00                	push   $0x0
  801542:	ff 75 14             	pushl  0x14(%ebp)
  801545:	ff 75 10             	pushl  0x10(%ebp)
  801548:	ff 75 0c             	pushl  0xc(%ebp)
  80154b:	50                   	push   %eax
  80154c:	6a 19                	push   $0x19
  80154e:	e8 6e fd ff ff       	call   8012c1 <syscall>
  801553:	83 c4 18             	add    $0x18,%esp
}
  801556:	c9                   	leave  
  801557:	c3                   	ret    

00801558 <sys_run_env>:

void sys_run_env(int32 envId)
{
  801558:	55                   	push   %ebp
  801559:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  80155b:	8b 45 08             	mov    0x8(%ebp),%eax
  80155e:	6a 00                	push   $0x0
  801560:	6a 00                	push   $0x0
  801562:	6a 00                	push   $0x0
  801564:	6a 00                	push   $0x0
  801566:	50                   	push   %eax
  801567:	6a 1a                	push   $0x1a
  801569:	e8 53 fd ff ff       	call   8012c1 <syscall>
  80156e:	83 c4 18             	add    $0x18,%esp
}
  801571:	90                   	nop
  801572:	c9                   	leave  
  801573:	c3                   	ret    

00801574 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801574:	55                   	push   %ebp
  801575:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801577:	8b 45 08             	mov    0x8(%ebp),%eax
  80157a:	6a 00                	push   $0x0
  80157c:	6a 00                	push   $0x0
  80157e:	6a 00                	push   $0x0
  801580:	6a 00                	push   $0x0
  801582:	50                   	push   %eax
  801583:	6a 1b                	push   $0x1b
  801585:	e8 37 fd ff ff       	call   8012c1 <syscall>
  80158a:	83 c4 18             	add    $0x18,%esp
}
  80158d:	c9                   	leave  
  80158e:	c3                   	ret    

0080158f <sys_getenvid>:

int32 sys_getenvid(void)
{
  80158f:	55                   	push   %ebp
  801590:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  801592:	6a 00                	push   $0x0
  801594:	6a 00                	push   $0x0
  801596:	6a 00                	push   $0x0
  801598:	6a 00                	push   $0x0
  80159a:	6a 00                	push   $0x0
  80159c:	6a 05                	push   $0x5
  80159e:	e8 1e fd ff ff       	call   8012c1 <syscall>
  8015a3:	83 c4 18             	add    $0x18,%esp
}
  8015a6:	c9                   	leave  
  8015a7:	c3                   	ret    

008015a8 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8015a8:	55                   	push   %ebp
  8015a9:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8015ab:	6a 00                	push   $0x0
  8015ad:	6a 00                	push   $0x0
  8015af:	6a 00                	push   $0x0
  8015b1:	6a 00                	push   $0x0
  8015b3:	6a 00                	push   $0x0
  8015b5:	6a 06                	push   $0x6
  8015b7:	e8 05 fd ff ff       	call   8012c1 <syscall>
  8015bc:	83 c4 18             	add    $0x18,%esp
}
  8015bf:	c9                   	leave  
  8015c0:	c3                   	ret    

008015c1 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8015c1:	55                   	push   %ebp
  8015c2:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8015c4:	6a 00                	push   $0x0
  8015c6:	6a 00                	push   $0x0
  8015c8:	6a 00                	push   $0x0
  8015ca:	6a 00                	push   $0x0
  8015cc:	6a 00                	push   $0x0
  8015ce:	6a 07                	push   $0x7
  8015d0:	e8 ec fc ff ff       	call   8012c1 <syscall>
  8015d5:	83 c4 18             	add    $0x18,%esp
}
  8015d8:	c9                   	leave  
  8015d9:	c3                   	ret    

008015da <sys_exit_env>:


void sys_exit_env(void)
{
  8015da:	55                   	push   %ebp
  8015db:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8015dd:	6a 00                	push   $0x0
  8015df:	6a 00                	push   $0x0
  8015e1:	6a 00                	push   $0x0
  8015e3:	6a 00                	push   $0x0
  8015e5:	6a 00                	push   $0x0
  8015e7:	6a 1c                	push   $0x1c
  8015e9:	e8 d3 fc ff ff       	call   8012c1 <syscall>
  8015ee:	83 c4 18             	add    $0x18,%esp
}
  8015f1:	90                   	nop
  8015f2:	c9                   	leave  
  8015f3:	c3                   	ret    

008015f4 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8015f4:	55                   	push   %ebp
  8015f5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8015f7:	6a 00                	push   $0x0
  8015f9:	6a 00                	push   $0x0
  8015fb:	ff 75 10             	pushl  0x10(%ebp)
  8015fe:	ff 75 0c             	pushl  0xc(%ebp)
  801601:	ff 75 08             	pushl  0x8(%ebp)
  801604:	6a 13                	push   $0x13
  801606:	e8 b6 fc ff ff       	call   8012c1 <syscall>
  80160b:	83 c4 18             	add    $0x18,%esp
	return ;
  80160e:	90                   	nop
}
  80160f:	c9                   	leave  
  801610:	c3                   	ret    

00801611 <sys_rcr2>:
uint32 sys_rcr2()
{
  801611:	55                   	push   %ebp
  801612:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801614:	6a 00                	push   $0x0
  801616:	6a 00                	push   $0x0
  801618:	6a 00                	push   $0x0
  80161a:	6a 00                	push   $0x0
  80161c:	6a 00                	push   $0x0
  80161e:	6a 1e                	push   $0x1e
  801620:	e8 9c fc ff ff       	call   8012c1 <syscall>
  801625:	83 c4 18             	add    $0x18,%esp
}
  801628:	c9                   	leave  
  801629:	c3                   	ret    

0080162a <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  80162a:	55                   	push   %ebp
  80162b:	89 e5                	mov    %esp,%ebp
  80162d:	83 ec 04             	sub    $0x4,%esp
  801630:	8b 45 08             	mov    0x8(%ebp),%eax
  801633:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801636:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  80163a:	6a 00                	push   $0x0
  80163c:	6a 00                	push   $0x0
  80163e:	6a 00                	push   $0x0
  801640:	6a 00                	push   $0x0
  801642:	50                   	push   %eax
  801643:	6a 1f                	push   $0x1f
  801645:	e8 77 fc ff ff       	call   8012c1 <syscall>
  80164a:	83 c4 18             	add    $0x18,%esp
	return ;
  80164d:	90                   	nop
}
  80164e:	c9                   	leave  
  80164f:	c3                   	ret    

00801650 <rsttst>:
void rsttst()
{
  801650:	55                   	push   %ebp
  801651:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801653:	6a 00                	push   $0x0
  801655:	6a 00                	push   $0x0
  801657:	6a 00                	push   $0x0
  801659:	6a 00                	push   $0x0
  80165b:	6a 00                	push   $0x0
  80165d:	6a 21                	push   $0x21
  80165f:	e8 5d fc ff ff       	call   8012c1 <syscall>
  801664:	83 c4 18             	add    $0x18,%esp
	return ;
  801667:	90                   	nop
}
  801668:	c9                   	leave  
  801669:	c3                   	ret    

0080166a <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  80166a:	55                   	push   %ebp
  80166b:	89 e5                	mov    %esp,%ebp
  80166d:	83 ec 04             	sub    $0x4,%esp
  801670:	8b 45 14             	mov    0x14(%ebp),%eax
  801673:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801676:	8b 55 18             	mov    0x18(%ebp),%edx
  801679:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80167d:	52                   	push   %edx
  80167e:	50                   	push   %eax
  80167f:	ff 75 10             	pushl  0x10(%ebp)
  801682:	ff 75 0c             	pushl  0xc(%ebp)
  801685:	ff 75 08             	pushl  0x8(%ebp)
  801688:	6a 20                	push   $0x20
  80168a:	e8 32 fc ff ff       	call   8012c1 <syscall>
  80168f:	83 c4 18             	add    $0x18,%esp
	return ;
  801692:	90                   	nop
}
  801693:	c9                   	leave  
  801694:	c3                   	ret    

00801695 <chktst>:
void chktst(uint32 n)
{
  801695:	55                   	push   %ebp
  801696:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801698:	6a 00                	push   $0x0
  80169a:	6a 00                	push   $0x0
  80169c:	6a 00                	push   $0x0
  80169e:	6a 00                	push   $0x0
  8016a0:	ff 75 08             	pushl  0x8(%ebp)
  8016a3:	6a 22                	push   $0x22
  8016a5:	e8 17 fc ff ff       	call   8012c1 <syscall>
  8016aa:	83 c4 18             	add    $0x18,%esp
	return ;
  8016ad:	90                   	nop
}
  8016ae:	c9                   	leave  
  8016af:	c3                   	ret    

008016b0 <inctst>:

void inctst()
{
  8016b0:	55                   	push   %ebp
  8016b1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  8016b3:	6a 00                	push   $0x0
  8016b5:	6a 00                	push   $0x0
  8016b7:	6a 00                	push   $0x0
  8016b9:	6a 00                	push   $0x0
  8016bb:	6a 00                	push   $0x0
  8016bd:	6a 23                	push   $0x23
  8016bf:	e8 fd fb ff ff       	call   8012c1 <syscall>
  8016c4:	83 c4 18             	add    $0x18,%esp
	return ;
  8016c7:	90                   	nop
}
  8016c8:	c9                   	leave  
  8016c9:	c3                   	ret    

008016ca <gettst>:
uint32 gettst()
{
  8016ca:	55                   	push   %ebp
  8016cb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  8016cd:	6a 00                	push   $0x0
  8016cf:	6a 00                	push   $0x0
  8016d1:	6a 00                	push   $0x0
  8016d3:	6a 00                	push   $0x0
  8016d5:	6a 00                	push   $0x0
  8016d7:	6a 24                	push   $0x24
  8016d9:	e8 e3 fb ff ff       	call   8012c1 <syscall>
  8016de:	83 c4 18             	add    $0x18,%esp
}
  8016e1:	c9                   	leave  
  8016e2:	c3                   	ret    

008016e3 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  8016e3:	55                   	push   %ebp
  8016e4:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  8016e6:	6a 00                	push   $0x0
  8016e8:	6a 00                	push   $0x0
  8016ea:	6a 00                	push   $0x0
  8016ec:	6a 00                	push   $0x0
  8016ee:	6a 00                	push   $0x0
  8016f0:	6a 25                	push   $0x25
  8016f2:	e8 ca fb ff ff       	call   8012c1 <syscall>
  8016f7:	83 c4 18             	add    $0x18,%esp
  8016fa:	a3 b8 30 98 00       	mov    %eax,0x9830b8
	return uheapPlaceStrategy ;
  8016ff:	a1 b8 30 98 00       	mov    0x9830b8,%eax
}
  801704:	c9                   	leave  
  801705:	c3                   	ret    

00801706 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801706:	55                   	push   %ebp
  801707:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801709:	8b 45 08             	mov    0x8(%ebp),%eax
  80170c:	a3 b8 30 98 00       	mov    %eax,0x9830b8
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  801711:	6a 00                	push   $0x0
  801713:	6a 00                	push   $0x0
  801715:	6a 00                	push   $0x0
  801717:	6a 00                	push   $0x0
  801719:	ff 75 08             	pushl  0x8(%ebp)
  80171c:	6a 26                	push   $0x26
  80171e:	e8 9e fb ff ff       	call   8012c1 <syscall>
  801723:	83 c4 18             	add    $0x18,%esp
	return ;
  801726:	90                   	nop
}
  801727:	c9                   	leave  
  801728:	c3                   	ret    

00801729 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801729:	55                   	push   %ebp
  80172a:	89 e5                	mov    %esp,%ebp
  80172c:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  80172d:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801730:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801733:	8b 55 0c             	mov    0xc(%ebp),%edx
  801736:	8b 45 08             	mov    0x8(%ebp),%eax
  801739:	6a 00                	push   $0x0
  80173b:	53                   	push   %ebx
  80173c:	51                   	push   %ecx
  80173d:	52                   	push   %edx
  80173e:	50                   	push   %eax
  80173f:	6a 27                	push   $0x27
  801741:	e8 7b fb ff ff       	call   8012c1 <syscall>
  801746:	83 c4 18             	add    $0x18,%esp
}
  801749:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80174c:	c9                   	leave  
  80174d:	c3                   	ret    

0080174e <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  80174e:	55                   	push   %ebp
  80174f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801751:	8b 55 0c             	mov    0xc(%ebp),%edx
  801754:	8b 45 08             	mov    0x8(%ebp),%eax
  801757:	6a 00                	push   $0x0
  801759:	6a 00                	push   $0x0
  80175b:	6a 00                	push   $0x0
  80175d:	52                   	push   %edx
  80175e:	50                   	push   %eax
  80175f:	6a 28                	push   $0x28
  801761:	e8 5b fb ff ff       	call   8012c1 <syscall>
  801766:	83 c4 18             	add    $0x18,%esp
}
  801769:	c9                   	leave  
  80176a:	c3                   	ret    

0080176b <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  80176b:	55                   	push   %ebp
  80176c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  80176e:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801771:	8b 55 0c             	mov    0xc(%ebp),%edx
  801774:	8b 45 08             	mov    0x8(%ebp),%eax
  801777:	6a 00                	push   $0x0
  801779:	51                   	push   %ecx
  80177a:	ff 75 10             	pushl  0x10(%ebp)
  80177d:	52                   	push   %edx
  80177e:	50                   	push   %eax
  80177f:	6a 29                	push   $0x29
  801781:	e8 3b fb ff ff       	call   8012c1 <syscall>
  801786:	83 c4 18             	add    $0x18,%esp
}
  801789:	c9                   	leave  
  80178a:	c3                   	ret    

0080178b <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  80178b:	55                   	push   %ebp
  80178c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  80178e:	6a 00                	push   $0x0
  801790:	6a 00                	push   $0x0
  801792:	ff 75 10             	pushl  0x10(%ebp)
  801795:	ff 75 0c             	pushl  0xc(%ebp)
  801798:	ff 75 08             	pushl  0x8(%ebp)
  80179b:	6a 12                	push   $0x12
  80179d:	e8 1f fb ff ff       	call   8012c1 <syscall>
  8017a2:	83 c4 18             	add    $0x18,%esp
	return ;
  8017a5:	90                   	nop
}
  8017a6:	c9                   	leave  
  8017a7:	c3                   	ret    

008017a8 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  8017a8:	55                   	push   %ebp
  8017a9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  8017ab:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8017b1:	6a 00                	push   $0x0
  8017b3:	6a 00                	push   $0x0
  8017b5:	6a 00                	push   $0x0
  8017b7:	52                   	push   %edx
  8017b8:	50                   	push   %eax
  8017b9:	6a 2a                	push   $0x2a
  8017bb:	e8 01 fb ff ff       	call   8012c1 <syscall>
  8017c0:	83 c4 18             	add    $0x18,%esp
	return;
  8017c3:	90                   	nop
}
  8017c4:	c9                   	leave  
  8017c5:	c3                   	ret    

008017c6 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  8017c6:	55                   	push   %ebp
  8017c7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  8017c9:	6a 00                	push   $0x0
  8017cb:	6a 00                	push   $0x0
  8017cd:	6a 00                	push   $0x0
  8017cf:	6a 00                	push   $0x0
  8017d1:	6a 00                	push   $0x0
  8017d3:	6a 2b                	push   $0x2b
  8017d5:	e8 e7 fa ff ff       	call   8012c1 <syscall>
  8017da:	83 c4 18             	add    $0x18,%esp
}
  8017dd:	c9                   	leave  
  8017de:	c3                   	ret    

008017df <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  8017df:	55                   	push   %ebp
  8017e0:	89 e5                	mov    %esp,%ebp
  8017e2:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  8017e5:	83 ec 04             	sub    $0x4,%esp
  8017e8:	68 88 22 80 00       	push   $0x802288
  8017ed:	68 0a 01 00 00       	push   $0x10a
  8017f2:	68 98 22 80 00       	push   $0x802298
  8017f7:	e8 38 00 00 00       	call   801834 <_panic>

008017fc <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  8017fc:	55                   	push   %ebp
  8017fd:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  8017ff:	6a 00                	push   $0x0
  801801:	6a 00                	push   $0x0
  801803:	6a 00                	push   $0x0
  801805:	ff 75 0c             	pushl  0xc(%ebp)
  801808:	ff 75 08             	pushl  0x8(%ebp)
  80180b:	6a 33                	push   $0x33
  80180d:	e8 af fa ff ff       	call   8012c1 <syscall>
  801812:	83 c4 18             	add    $0x18,%esp
	return;
  801815:	90                   	nop
}
  801816:	c9                   	leave  
  801817:	c3                   	ret    

00801818 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801818:	55                   	push   %ebp
  801819:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  80181b:	6a 00                	push   $0x0
  80181d:	6a 00                	push   $0x0
  80181f:	6a 00                	push   $0x0
  801821:	ff 75 0c             	pushl  0xc(%ebp)
  801824:	ff 75 08             	pushl  0x8(%ebp)
  801827:	6a 34                	push   $0x34
  801829:	e8 93 fa ff ff       	call   8012c1 <syscall>
  80182e:	83 c4 18             	add    $0x18,%esp
	return ;
  801831:	90                   	nop
}
  801832:	c9                   	leave  
  801833:	c3                   	ret    

00801834 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  801834:	55                   	push   %ebp
  801835:	89 e5                	mov    %esp,%ebp
  801837:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  80183a:	8d 45 10             	lea    0x10(%ebp),%eax
  80183d:	83 c0 04             	add    $0x4,%eax
  801840:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  801843:	a1 ac 31 a0 00       	mov    0xa031ac,%eax
  801848:	85 c0                	test   %eax,%eax
  80184a:	74 16                	je     801862 <_panic+0x2e>
		cprintf("%s: ", argv0);
  80184c:	a1 ac 31 a0 00       	mov    0xa031ac,%eax
  801851:	83 ec 08             	sub    $0x8,%esp
  801854:	50                   	push   %eax
  801855:	68 a8 22 80 00       	push   $0x8022a8
  80185a:	e8 7d eb ff ff       	call   8003dc <cprintf>
  80185f:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  801862:	a1 04 30 80 00       	mov    0x803004,%eax
  801867:	83 ec 0c             	sub    $0xc,%esp
  80186a:	ff 75 0c             	pushl  0xc(%ebp)
  80186d:	ff 75 08             	pushl  0x8(%ebp)
  801870:	50                   	push   %eax
  801871:	68 b0 22 80 00       	push   $0x8022b0
  801876:	6a 74                	push   $0x74
  801878:	e8 8c eb ff ff       	call   800409 <cprintf_colored>
  80187d:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  801880:	8b 45 10             	mov    0x10(%ebp),%eax
  801883:	83 ec 08             	sub    $0x8,%esp
  801886:	ff 75 f4             	pushl  -0xc(%ebp)
  801889:	50                   	push   %eax
  80188a:	e8 de ea ff ff       	call   80036d <vcprintf>
  80188f:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  801892:	83 ec 08             	sub    $0x8,%esp
  801895:	6a 00                	push   $0x0
  801897:	68 d8 22 80 00       	push   $0x8022d8
  80189c:	e8 cc ea ff ff       	call   80036d <vcprintf>
  8018a1:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  8018a4:	e8 45 ea ff ff       	call   8002ee <exit>

	// should not return here
	while (1) ;
  8018a9:	eb fe                	jmp    8018a9 <_panic+0x75>

008018ab <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  8018ab:	55                   	push   %ebp
  8018ac:	89 e5                	mov    %esp,%ebp
  8018ae:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  8018b1:	a1 20 30 80 00       	mov    0x803020,%eax
  8018b6:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8018bc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018bf:	39 c2                	cmp    %eax,%edx
  8018c1:	74 14                	je     8018d7 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  8018c3:	83 ec 04             	sub    $0x4,%esp
  8018c6:	68 dc 22 80 00       	push   $0x8022dc
  8018cb:	6a 26                	push   $0x26
  8018cd:	68 28 23 80 00       	push   $0x802328
  8018d2:	e8 5d ff ff ff       	call   801834 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  8018d7:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  8018de:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8018e5:	e9 c5 00 00 00       	jmp    8019af <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  8018ea:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018ed:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8018f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8018f7:	01 d0                	add    %edx,%eax
  8018f9:	8b 00                	mov    (%eax),%eax
  8018fb:	85 c0                	test   %eax,%eax
  8018fd:	75 08                	jne    801907 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  8018ff:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  801902:	e9 a5 00 00 00       	jmp    8019ac <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  801907:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80190e:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  801915:	eb 69                	jmp    801980 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  801917:	a1 20 30 80 00       	mov    0x803020,%eax
  80191c:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801922:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801925:	89 d0                	mov    %edx,%eax
  801927:	01 c0                	add    %eax,%eax
  801929:	01 d0                	add    %edx,%eax
  80192b:	c1 e0 03             	shl    $0x3,%eax
  80192e:	01 c8                	add    %ecx,%eax
  801930:	8a 40 04             	mov    0x4(%eax),%al
  801933:	84 c0                	test   %al,%al
  801935:	75 46                	jne    80197d <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801937:	a1 20 30 80 00       	mov    0x803020,%eax
  80193c:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801942:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801945:	89 d0                	mov    %edx,%eax
  801947:	01 c0                	add    %eax,%eax
  801949:	01 d0                	add    %edx,%eax
  80194b:	c1 e0 03             	shl    $0x3,%eax
  80194e:	01 c8                	add    %ecx,%eax
  801950:	8b 00                	mov    (%eax),%eax
  801952:	89 45 dc             	mov    %eax,-0x24(%ebp)
  801955:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801958:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  80195d:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  80195f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801962:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  801969:	8b 45 08             	mov    0x8(%ebp),%eax
  80196c:	01 c8                	add    %ecx,%eax
  80196e:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801970:	39 c2                	cmp    %eax,%edx
  801972:	75 09                	jne    80197d <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  801974:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  80197b:	eb 15                	jmp    801992 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80197d:	ff 45 e8             	incl   -0x18(%ebp)
  801980:	a1 20 30 80 00       	mov    0x803020,%eax
  801985:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  80198b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80198e:	39 c2                	cmp    %eax,%edx
  801990:	77 85                	ja     801917 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  801992:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801996:	75 14                	jne    8019ac <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  801998:	83 ec 04             	sub    $0x4,%esp
  80199b:	68 34 23 80 00       	push   $0x802334
  8019a0:	6a 3a                	push   $0x3a
  8019a2:	68 28 23 80 00       	push   $0x802328
  8019a7:	e8 88 fe ff ff       	call   801834 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  8019ac:	ff 45 f0             	incl   -0x10(%ebp)
  8019af:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8019b2:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8019b5:	0f 8c 2f ff ff ff    	jl     8018ea <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  8019bb:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8019c2:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8019c9:	eb 26                	jmp    8019f1 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8019cb:	a1 20 30 80 00       	mov    0x803020,%eax
  8019d0:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8019d6:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8019d9:	89 d0                	mov    %edx,%eax
  8019db:	01 c0                	add    %eax,%eax
  8019dd:	01 d0                	add    %edx,%eax
  8019df:	c1 e0 03             	shl    $0x3,%eax
  8019e2:	01 c8                	add    %ecx,%eax
  8019e4:	8a 40 04             	mov    0x4(%eax),%al
  8019e7:	3c 01                	cmp    $0x1,%al
  8019e9:	75 03                	jne    8019ee <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  8019eb:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8019ee:	ff 45 e0             	incl   -0x20(%ebp)
  8019f1:	a1 20 30 80 00       	mov    0x803020,%eax
  8019f6:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8019fc:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8019ff:	39 c2                	cmp    %eax,%edx
  801a01:	77 c8                	ja     8019cb <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  801a03:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a06:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  801a09:	74 14                	je     801a1f <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  801a0b:	83 ec 04             	sub    $0x4,%esp
  801a0e:	68 88 23 80 00       	push   $0x802388
  801a13:	6a 44                	push   $0x44
  801a15:	68 28 23 80 00       	push   $0x802328
  801a1a:	e8 15 fe ff ff       	call   801834 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  801a1f:	90                   	nop
  801a20:	c9                   	leave  
  801a21:	c3                   	ret    
  801a22:	66 90                	xchg   %ax,%ax

00801a24 <__udivdi3>:
  801a24:	55                   	push   %ebp
  801a25:	57                   	push   %edi
  801a26:	56                   	push   %esi
  801a27:	53                   	push   %ebx
  801a28:	83 ec 1c             	sub    $0x1c,%esp
  801a2b:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801a2f:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801a33:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801a37:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801a3b:	89 ca                	mov    %ecx,%edx
  801a3d:	89 f8                	mov    %edi,%eax
  801a3f:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801a43:	85 f6                	test   %esi,%esi
  801a45:	75 2d                	jne    801a74 <__udivdi3+0x50>
  801a47:	39 cf                	cmp    %ecx,%edi
  801a49:	77 65                	ja     801ab0 <__udivdi3+0x8c>
  801a4b:	89 fd                	mov    %edi,%ebp
  801a4d:	85 ff                	test   %edi,%edi
  801a4f:	75 0b                	jne    801a5c <__udivdi3+0x38>
  801a51:	b8 01 00 00 00       	mov    $0x1,%eax
  801a56:	31 d2                	xor    %edx,%edx
  801a58:	f7 f7                	div    %edi
  801a5a:	89 c5                	mov    %eax,%ebp
  801a5c:	31 d2                	xor    %edx,%edx
  801a5e:	89 c8                	mov    %ecx,%eax
  801a60:	f7 f5                	div    %ebp
  801a62:	89 c1                	mov    %eax,%ecx
  801a64:	89 d8                	mov    %ebx,%eax
  801a66:	f7 f5                	div    %ebp
  801a68:	89 cf                	mov    %ecx,%edi
  801a6a:	89 fa                	mov    %edi,%edx
  801a6c:	83 c4 1c             	add    $0x1c,%esp
  801a6f:	5b                   	pop    %ebx
  801a70:	5e                   	pop    %esi
  801a71:	5f                   	pop    %edi
  801a72:	5d                   	pop    %ebp
  801a73:	c3                   	ret    
  801a74:	39 ce                	cmp    %ecx,%esi
  801a76:	77 28                	ja     801aa0 <__udivdi3+0x7c>
  801a78:	0f bd fe             	bsr    %esi,%edi
  801a7b:	83 f7 1f             	xor    $0x1f,%edi
  801a7e:	75 40                	jne    801ac0 <__udivdi3+0x9c>
  801a80:	39 ce                	cmp    %ecx,%esi
  801a82:	72 0a                	jb     801a8e <__udivdi3+0x6a>
  801a84:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801a88:	0f 87 9e 00 00 00    	ja     801b2c <__udivdi3+0x108>
  801a8e:	b8 01 00 00 00       	mov    $0x1,%eax
  801a93:	89 fa                	mov    %edi,%edx
  801a95:	83 c4 1c             	add    $0x1c,%esp
  801a98:	5b                   	pop    %ebx
  801a99:	5e                   	pop    %esi
  801a9a:	5f                   	pop    %edi
  801a9b:	5d                   	pop    %ebp
  801a9c:	c3                   	ret    
  801a9d:	8d 76 00             	lea    0x0(%esi),%esi
  801aa0:	31 ff                	xor    %edi,%edi
  801aa2:	31 c0                	xor    %eax,%eax
  801aa4:	89 fa                	mov    %edi,%edx
  801aa6:	83 c4 1c             	add    $0x1c,%esp
  801aa9:	5b                   	pop    %ebx
  801aaa:	5e                   	pop    %esi
  801aab:	5f                   	pop    %edi
  801aac:	5d                   	pop    %ebp
  801aad:	c3                   	ret    
  801aae:	66 90                	xchg   %ax,%ax
  801ab0:	89 d8                	mov    %ebx,%eax
  801ab2:	f7 f7                	div    %edi
  801ab4:	31 ff                	xor    %edi,%edi
  801ab6:	89 fa                	mov    %edi,%edx
  801ab8:	83 c4 1c             	add    $0x1c,%esp
  801abb:	5b                   	pop    %ebx
  801abc:	5e                   	pop    %esi
  801abd:	5f                   	pop    %edi
  801abe:	5d                   	pop    %ebp
  801abf:	c3                   	ret    
  801ac0:	bd 20 00 00 00       	mov    $0x20,%ebp
  801ac5:	89 eb                	mov    %ebp,%ebx
  801ac7:	29 fb                	sub    %edi,%ebx
  801ac9:	89 f9                	mov    %edi,%ecx
  801acb:	d3 e6                	shl    %cl,%esi
  801acd:	89 c5                	mov    %eax,%ebp
  801acf:	88 d9                	mov    %bl,%cl
  801ad1:	d3 ed                	shr    %cl,%ebp
  801ad3:	89 e9                	mov    %ebp,%ecx
  801ad5:	09 f1                	or     %esi,%ecx
  801ad7:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801adb:	89 f9                	mov    %edi,%ecx
  801add:	d3 e0                	shl    %cl,%eax
  801adf:	89 c5                	mov    %eax,%ebp
  801ae1:	89 d6                	mov    %edx,%esi
  801ae3:	88 d9                	mov    %bl,%cl
  801ae5:	d3 ee                	shr    %cl,%esi
  801ae7:	89 f9                	mov    %edi,%ecx
  801ae9:	d3 e2                	shl    %cl,%edx
  801aeb:	8b 44 24 08          	mov    0x8(%esp),%eax
  801aef:	88 d9                	mov    %bl,%cl
  801af1:	d3 e8                	shr    %cl,%eax
  801af3:	09 c2                	or     %eax,%edx
  801af5:	89 d0                	mov    %edx,%eax
  801af7:	89 f2                	mov    %esi,%edx
  801af9:	f7 74 24 0c          	divl   0xc(%esp)
  801afd:	89 d6                	mov    %edx,%esi
  801aff:	89 c3                	mov    %eax,%ebx
  801b01:	f7 e5                	mul    %ebp
  801b03:	39 d6                	cmp    %edx,%esi
  801b05:	72 19                	jb     801b20 <__udivdi3+0xfc>
  801b07:	74 0b                	je     801b14 <__udivdi3+0xf0>
  801b09:	89 d8                	mov    %ebx,%eax
  801b0b:	31 ff                	xor    %edi,%edi
  801b0d:	e9 58 ff ff ff       	jmp    801a6a <__udivdi3+0x46>
  801b12:	66 90                	xchg   %ax,%ax
  801b14:	8b 54 24 08          	mov    0x8(%esp),%edx
  801b18:	89 f9                	mov    %edi,%ecx
  801b1a:	d3 e2                	shl    %cl,%edx
  801b1c:	39 c2                	cmp    %eax,%edx
  801b1e:	73 e9                	jae    801b09 <__udivdi3+0xe5>
  801b20:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801b23:	31 ff                	xor    %edi,%edi
  801b25:	e9 40 ff ff ff       	jmp    801a6a <__udivdi3+0x46>
  801b2a:	66 90                	xchg   %ax,%ax
  801b2c:	31 c0                	xor    %eax,%eax
  801b2e:	e9 37 ff ff ff       	jmp    801a6a <__udivdi3+0x46>
  801b33:	90                   	nop

00801b34 <__umoddi3>:
  801b34:	55                   	push   %ebp
  801b35:	57                   	push   %edi
  801b36:	56                   	push   %esi
  801b37:	53                   	push   %ebx
  801b38:	83 ec 1c             	sub    $0x1c,%esp
  801b3b:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801b3f:	8b 74 24 34          	mov    0x34(%esp),%esi
  801b43:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801b47:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801b4b:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801b4f:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801b53:	89 f3                	mov    %esi,%ebx
  801b55:	89 fa                	mov    %edi,%edx
  801b57:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801b5b:	89 34 24             	mov    %esi,(%esp)
  801b5e:	85 c0                	test   %eax,%eax
  801b60:	75 1a                	jne    801b7c <__umoddi3+0x48>
  801b62:	39 f7                	cmp    %esi,%edi
  801b64:	0f 86 a2 00 00 00    	jbe    801c0c <__umoddi3+0xd8>
  801b6a:	89 c8                	mov    %ecx,%eax
  801b6c:	89 f2                	mov    %esi,%edx
  801b6e:	f7 f7                	div    %edi
  801b70:	89 d0                	mov    %edx,%eax
  801b72:	31 d2                	xor    %edx,%edx
  801b74:	83 c4 1c             	add    $0x1c,%esp
  801b77:	5b                   	pop    %ebx
  801b78:	5e                   	pop    %esi
  801b79:	5f                   	pop    %edi
  801b7a:	5d                   	pop    %ebp
  801b7b:	c3                   	ret    
  801b7c:	39 f0                	cmp    %esi,%eax
  801b7e:	0f 87 ac 00 00 00    	ja     801c30 <__umoddi3+0xfc>
  801b84:	0f bd e8             	bsr    %eax,%ebp
  801b87:	83 f5 1f             	xor    $0x1f,%ebp
  801b8a:	0f 84 ac 00 00 00    	je     801c3c <__umoddi3+0x108>
  801b90:	bf 20 00 00 00       	mov    $0x20,%edi
  801b95:	29 ef                	sub    %ebp,%edi
  801b97:	89 fe                	mov    %edi,%esi
  801b99:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801b9d:	89 e9                	mov    %ebp,%ecx
  801b9f:	d3 e0                	shl    %cl,%eax
  801ba1:	89 d7                	mov    %edx,%edi
  801ba3:	89 f1                	mov    %esi,%ecx
  801ba5:	d3 ef                	shr    %cl,%edi
  801ba7:	09 c7                	or     %eax,%edi
  801ba9:	89 e9                	mov    %ebp,%ecx
  801bab:	d3 e2                	shl    %cl,%edx
  801bad:	89 14 24             	mov    %edx,(%esp)
  801bb0:	89 d8                	mov    %ebx,%eax
  801bb2:	d3 e0                	shl    %cl,%eax
  801bb4:	89 c2                	mov    %eax,%edx
  801bb6:	8b 44 24 08          	mov    0x8(%esp),%eax
  801bba:	d3 e0                	shl    %cl,%eax
  801bbc:	89 44 24 04          	mov    %eax,0x4(%esp)
  801bc0:	8b 44 24 08          	mov    0x8(%esp),%eax
  801bc4:	89 f1                	mov    %esi,%ecx
  801bc6:	d3 e8                	shr    %cl,%eax
  801bc8:	09 d0                	or     %edx,%eax
  801bca:	d3 eb                	shr    %cl,%ebx
  801bcc:	89 da                	mov    %ebx,%edx
  801bce:	f7 f7                	div    %edi
  801bd0:	89 d3                	mov    %edx,%ebx
  801bd2:	f7 24 24             	mull   (%esp)
  801bd5:	89 c6                	mov    %eax,%esi
  801bd7:	89 d1                	mov    %edx,%ecx
  801bd9:	39 d3                	cmp    %edx,%ebx
  801bdb:	0f 82 87 00 00 00    	jb     801c68 <__umoddi3+0x134>
  801be1:	0f 84 91 00 00 00    	je     801c78 <__umoddi3+0x144>
  801be7:	8b 54 24 04          	mov    0x4(%esp),%edx
  801beb:	29 f2                	sub    %esi,%edx
  801bed:	19 cb                	sbb    %ecx,%ebx
  801bef:	89 d8                	mov    %ebx,%eax
  801bf1:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801bf5:	d3 e0                	shl    %cl,%eax
  801bf7:	89 e9                	mov    %ebp,%ecx
  801bf9:	d3 ea                	shr    %cl,%edx
  801bfb:	09 d0                	or     %edx,%eax
  801bfd:	89 e9                	mov    %ebp,%ecx
  801bff:	d3 eb                	shr    %cl,%ebx
  801c01:	89 da                	mov    %ebx,%edx
  801c03:	83 c4 1c             	add    $0x1c,%esp
  801c06:	5b                   	pop    %ebx
  801c07:	5e                   	pop    %esi
  801c08:	5f                   	pop    %edi
  801c09:	5d                   	pop    %ebp
  801c0a:	c3                   	ret    
  801c0b:	90                   	nop
  801c0c:	89 fd                	mov    %edi,%ebp
  801c0e:	85 ff                	test   %edi,%edi
  801c10:	75 0b                	jne    801c1d <__umoddi3+0xe9>
  801c12:	b8 01 00 00 00       	mov    $0x1,%eax
  801c17:	31 d2                	xor    %edx,%edx
  801c19:	f7 f7                	div    %edi
  801c1b:	89 c5                	mov    %eax,%ebp
  801c1d:	89 f0                	mov    %esi,%eax
  801c1f:	31 d2                	xor    %edx,%edx
  801c21:	f7 f5                	div    %ebp
  801c23:	89 c8                	mov    %ecx,%eax
  801c25:	f7 f5                	div    %ebp
  801c27:	89 d0                	mov    %edx,%eax
  801c29:	e9 44 ff ff ff       	jmp    801b72 <__umoddi3+0x3e>
  801c2e:	66 90                	xchg   %ax,%ax
  801c30:	89 c8                	mov    %ecx,%eax
  801c32:	89 f2                	mov    %esi,%edx
  801c34:	83 c4 1c             	add    $0x1c,%esp
  801c37:	5b                   	pop    %ebx
  801c38:	5e                   	pop    %esi
  801c39:	5f                   	pop    %edi
  801c3a:	5d                   	pop    %ebp
  801c3b:	c3                   	ret    
  801c3c:	3b 04 24             	cmp    (%esp),%eax
  801c3f:	72 06                	jb     801c47 <__umoddi3+0x113>
  801c41:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801c45:	77 0f                	ja     801c56 <__umoddi3+0x122>
  801c47:	89 f2                	mov    %esi,%edx
  801c49:	29 f9                	sub    %edi,%ecx
  801c4b:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801c4f:	89 14 24             	mov    %edx,(%esp)
  801c52:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801c56:	8b 44 24 04          	mov    0x4(%esp),%eax
  801c5a:	8b 14 24             	mov    (%esp),%edx
  801c5d:	83 c4 1c             	add    $0x1c,%esp
  801c60:	5b                   	pop    %ebx
  801c61:	5e                   	pop    %esi
  801c62:	5f                   	pop    %edi
  801c63:	5d                   	pop    %ebp
  801c64:	c3                   	ret    
  801c65:	8d 76 00             	lea    0x0(%esi),%esi
  801c68:	2b 04 24             	sub    (%esp),%eax
  801c6b:	19 fa                	sbb    %edi,%edx
  801c6d:	89 d1                	mov    %edx,%ecx
  801c6f:	89 c6                	mov    %eax,%esi
  801c71:	e9 71 ff ff ff       	jmp    801be7 <__umoddi3+0xb3>
  801c76:	66 90                	xchg   %ax,%ax
  801c78:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801c7c:	72 ea                	jb     801c68 <__umoddi3+0x134>
  801c7e:	89 d9                	mov    %ebx,%ecx
  801c80:	e9 62 ff ff ff       	jmp    801be7 <__umoddi3+0xb3>
