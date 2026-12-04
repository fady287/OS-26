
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
  800053:	68 c0 1c 80 00       	push   $0x801cc0
  800058:	e8 83 0e 00 00       	call   800ee0 <strtol>
  80005d:	83 c4 10             	add    $0x10,%esp
  800060:	89 45 f4             	mov    %eax,-0xc(%ebp)
	i2 = strtol("2", NULL, 10);
  800063:	83 ec 04             	sub    $0x4,%esp
  800066:	6a 0a                	push   $0xa
  800068:	6a 00                	push   $0x0
  80006a:	68 c2 1c 80 00       	push   $0x801cc2
  80006f:	e8 6c 0e 00 00       	call   800ee0 <strtol>
  800074:	83 c4 10             	add    $0x10,%esp
  800077:	89 45 f0             	mov    %eax,-0x10(%ebp)

	atomic_cprintf("number 1 + number 2 = %d\n",i1+i2);
  80007a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80007d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800080:	01 d0                	add    %edx,%eax
  800082:	83 ec 08             	sub    $0x8,%esp
  800085:	50                   	push   %eax
  800086:	68 c4 1c 80 00       	push   $0x801cc4
  80008b:	e8 da 03 00 00       	call   80046a <atomic_cprintf>
  800090:	83 c4 10             	add    $0x10,%esp
	//cprintf("number 1 + number 2 = \n");

	inctst();
  800093:	e8 34 16 00 00       	call   8016cc <inctst>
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
  8000a7:	e8 18 15 00 00       	call   8015c4 <sys_getenvindex>
  8000ac:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  8000af:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8000b2:	89 d0                	mov    %edx,%eax
  8000b4:	c1 e0 03             	shl    $0x3,%eax
  8000b7:	01 d0                	add    %edx,%eax
  8000b9:	c1 e0 05             	shl    $0x5,%eax
  8000bc:	01 d0                	add    %edx,%eax
  8000be:	c1 e0 04             	shl    $0x4,%eax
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
  80010c:	0f 84 d4 01 00 00    	je     8002e6 <libmain+0x24b>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800112:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800118:	bb 5b 1e 80 00       	mov    $0x801e5b,%ebx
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
  800150:	e8 6f 16 00 00       	call   8017c4 <sys_utilities>
  800155:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800158:	e8 ef 11 00 00       	call   80134c <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80015d:	83 ec 0c             	sub    $0xc,%esp
  800160:	68 f8 1c 80 00       	push   $0x801cf8
  800165:	e8 8e 02 00 00       	call   8003f8 <cprintf>
  80016a:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80016d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800170:	85 c0                	test   %eax,%eax
  800172:	74 58                	je     8001cc <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800174:	e8 69 16 00 00       	call   8017e2 <sys_get_optimal_num_faults>
  800179:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80017c:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800182:	bb bf 1e 80 00       	mov    $0x801ebf,%ebx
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
  8001af:	e8 10 16 00 00       	call   8017c4 <sys_utilities>
  8001b4:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8001b7:	83 ec 08             	sub    $0x8,%esp
  8001ba:	ff 75 dc             	pushl  -0x24(%ebp)
  8001bd:	68 20 1d 80 00       	push   $0x801d20
  8001c2:	e8 31 02 00 00       	call   8003f8 <cprintf>
  8001c7:	83 c4 10             	add    $0x10,%esp
  8001ca:	eb 59                	jmp    800225 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8001cc:	a1 20 30 80 00       	mov    0x803020,%eax
  8001d1:	8b 90 08 12 00 00    	mov    0x1208(%eax),%edx
  8001d7:	a1 20 30 80 00       	mov    0x803020,%eax
  8001dc:	8b 80 ec 11 00 00    	mov    0x11ec(%eax),%eax
  8001e2:	83 ec 04             	sub    $0x4,%esp
  8001e5:	52                   	push   %edx
  8001e6:	50                   	push   %eax
  8001e7:	68 44 1d 80 00       	push   $0x801d44
  8001ec:	e8 07 02 00 00       	call   8003f8 <cprintf>
  8001f1:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8001f4:	a1 20 30 80 00       	mov    0x803020,%eax
  8001f9:	8b 88 f8 11 00 00    	mov    0x11f8(%eax),%ecx
  8001ff:	a1 20 30 80 00       	mov    0x803020,%eax
  800204:	8b 90 f4 11 00 00    	mov    0x11f4(%eax),%edx
  80020a:	a1 20 30 80 00       	mov    0x803020,%eax
  80020f:	8b 80 f0 11 00 00    	mov    0x11f0(%eax),%eax
  800215:	51                   	push   %ecx
  800216:	52                   	push   %edx
  800217:	50                   	push   %eax
  800218:	68 70 1d 80 00       	push   $0x801d70
  80021d:	e8 d6 01 00 00       	call   8003f8 <cprintf>
  800222:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800225:	a1 20 30 80 00       	mov    0x803020,%eax
  80022a:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  800230:	83 ec 08             	sub    $0x8,%esp
  800233:	50                   	push   %eax
  800234:	68 cd 1d 80 00       	push   $0x801dcd
  800239:	e8 ba 01 00 00       	call   8003f8 <cprintf>
  80023e:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800241:	83 ec 0c             	sub    $0xc,%esp
  800244:	68 e6 1d 80 00       	push   $0x801de6
  800249:	e8 aa 01 00 00       	call   8003f8 <cprintf>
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
  800273:	68 02 1e 80 00       	push   $0x801e02
  800278:	e8 7b 01 00 00       	call   8003f8 <cprintf>
  80027d:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800280:	ff 45 e4             	incl   -0x1c(%ebp)
  800283:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  800287:	7e d1                	jle    80025a <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800289:	83 ec 0c             	sub    $0xc,%esp
  80028c:	68 11 1e 80 00       	push   $0x801e11
  800291:	e8 62 01 00 00       	call   8003f8 <cprintf>
  800296:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800299:	a1 20 30 80 00       	mov    0x803020,%eax
  80029e:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  8002a4:	83 ec 08             	sub    $0x8,%esp
  8002a7:	50                   	push   %eax
  8002a8:	68 18 1e 80 00       	push   $0x801e18
  8002ad:	e8 46 01 00 00       	call   8003f8 <cprintf>
  8002b2:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  8002b5:	a1 20 30 80 00       	mov    0x803020,%eax
  8002ba:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  8002c0:	83 ec 08             	sub    $0x8,%esp
  8002c3:	50                   	push   %eax
  8002c4:	68 38 1e 80 00       	push   $0x801e38
  8002c9:	e8 2a 01 00 00       	call   8003f8 <cprintf>
  8002ce:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8002d1:	83 ec 0c             	sub    $0xc,%esp
  8002d4:	68 f8 1c 80 00       	push   $0x801cf8
  8002d9:	e8 1a 01 00 00       	call   8003f8 <cprintf>
  8002de:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8002e1:	e8 80 10 00 00       	call   801366 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8002e6:	e8 1f 00 00 00       	call   80030a <exit>
}
  8002eb:	90                   	nop
  8002ec:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8002ef:	5b                   	pop    %ebx
  8002f0:	5e                   	pop    %esi
  8002f1:	5f                   	pop    %edi
  8002f2:	5d                   	pop    %ebp
  8002f3:	c3                   	ret    

008002f4 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8002f4:	55                   	push   %ebp
  8002f5:	89 e5                	mov    %esp,%ebp
  8002f7:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  8002fa:	83 ec 0c             	sub    $0xc,%esp
  8002fd:	6a 00                	push   $0x0
  8002ff:	e8 8c 12 00 00       	call   801590 <sys_destroy_env>
  800304:	83 c4 10             	add    $0x10,%esp
}
  800307:	90                   	nop
  800308:	c9                   	leave  
  800309:	c3                   	ret    

0080030a <exit>:

void
exit(void)
{
  80030a:	55                   	push   %ebp
  80030b:	89 e5                	mov    %esp,%ebp
  80030d:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800310:	e8 e1 12 00 00       	call   8015f6 <sys_exit_env>
}
  800315:	90                   	nop
  800316:	c9                   	leave  
  800317:	c3                   	ret    

00800318 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800318:	55                   	push   %ebp
  800319:	89 e5                	mov    %esp,%ebp
  80031b:	53                   	push   %ebx
  80031c:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  80031f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800322:	8b 00                	mov    (%eax),%eax
  800324:	8d 48 01             	lea    0x1(%eax),%ecx
  800327:	8b 55 0c             	mov    0xc(%ebp),%edx
  80032a:	89 0a                	mov    %ecx,(%edx)
  80032c:	8b 55 08             	mov    0x8(%ebp),%edx
  80032f:	88 d1                	mov    %dl,%cl
  800331:	8b 55 0c             	mov    0xc(%ebp),%edx
  800334:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800338:	8b 45 0c             	mov    0xc(%ebp),%eax
  80033b:	8b 00                	mov    (%eax),%eax
  80033d:	3d ff 00 00 00       	cmp    $0xff,%eax
  800342:	75 30                	jne    800374 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800344:	8b 15 28 31 80 00    	mov    0x803128,%edx
  80034a:	a0 40 30 80 00       	mov    0x803040,%al
  80034f:	0f b6 c0             	movzbl %al,%eax
  800352:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800355:	8b 09                	mov    (%ecx),%ecx
  800357:	89 cb                	mov    %ecx,%ebx
  800359:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80035c:	83 c1 08             	add    $0x8,%ecx
  80035f:	52                   	push   %edx
  800360:	50                   	push   %eax
  800361:	53                   	push   %ebx
  800362:	51                   	push   %ecx
  800363:	e8 a0 0f 00 00       	call   801308 <sys_cputs>
  800368:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  80036b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80036e:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800374:	8b 45 0c             	mov    0xc(%ebp),%eax
  800377:	8b 40 04             	mov    0x4(%eax),%eax
  80037a:	8d 50 01             	lea    0x1(%eax),%edx
  80037d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800380:	89 50 04             	mov    %edx,0x4(%eax)
}
  800383:	90                   	nop
  800384:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800387:	c9                   	leave  
  800388:	c3                   	ret    

00800389 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800389:	55                   	push   %ebp
  80038a:	89 e5                	mov    %esp,%ebp
  80038c:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800392:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800399:	00 00 00 
	b.cnt = 0;
  80039c:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  8003a3:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  8003a6:	ff 75 0c             	pushl  0xc(%ebp)
  8003a9:	ff 75 08             	pushl  0x8(%ebp)
  8003ac:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8003b2:	50                   	push   %eax
  8003b3:	68 18 03 80 00       	push   $0x800318
  8003b8:	e8 5a 02 00 00       	call   800617 <vprintfmt>
  8003bd:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  8003c0:	8b 15 28 31 80 00    	mov    0x803128,%edx
  8003c6:	a0 40 30 80 00       	mov    0x803040,%al
  8003cb:	0f b6 c0             	movzbl %al,%eax
  8003ce:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  8003d4:	52                   	push   %edx
  8003d5:	50                   	push   %eax
  8003d6:	51                   	push   %ecx
  8003d7:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8003dd:	83 c0 08             	add    $0x8,%eax
  8003e0:	50                   	push   %eax
  8003e1:	e8 22 0f 00 00       	call   801308 <sys_cputs>
  8003e6:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8003e9:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  8003f0:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  8003f6:	c9                   	leave  
  8003f7:	c3                   	ret    

008003f8 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  8003f8:	55                   	push   %ebp
  8003f9:	89 e5                	mov    %esp,%ebp
  8003fb:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8003fe:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  800405:	8d 45 0c             	lea    0xc(%ebp),%eax
  800408:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  80040b:	8b 45 08             	mov    0x8(%ebp),%eax
  80040e:	83 ec 08             	sub    $0x8,%esp
  800411:	ff 75 f4             	pushl  -0xc(%ebp)
  800414:	50                   	push   %eax
  800415:	e8 6f ff ff ff       	call   800389 <vcprintf>
  80041a:	83 c4 10             	add    $0x10,%esp
  80041d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800420:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800423:	c9                   	leave  
  800424:	c3                   	ret    

00800425 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800425:	55                   	push   %ebp
  800426:	89 e5                	mov    %esp,%ebp
  800428:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80042b:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800432:	8b 45 08             	mov    0x8(%ebp),%eax
  800435:	c1 e0 08             	shl    $0x8,%eax
  800438:	a3 28 31 80 00       	mov    %eax,0x803128
	va_start(ap, fmt);
  80043d:	8d 45 0c             	lea    0xc(%ebp),%eax
  800440:	83 c0 04             	add    $0x4,%eax
  800443:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800446:	8b 45 0c             	mov    0xc(%ebp),%eax
  800449:	83 ec 08             	sub    $0x8,%esp
  80044c:	ff 75 f4             	pushl  -0xc(%ebp)
  80044f:	50                   	push   %eax
  800450:	e8 34 ff ff ff       	call   800389 <vcprintf>
  800455:	83 c4 10             	add    $0x10,%esp
  800458:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  80045b:	c7 05 28 31 80 00 00 	movl   $0x700,0x803128
  800462:	07 00 00 

	return cnt;
  800465:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800468:	c9                   	leave  
  800469:	c3                   	ret    

0080046a <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  80046a:	55                   	push   %ebp
  80046b:	89 e5                	mov    %esp,%ebp
  80046d:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800470:	e8 d7 0e 00 00       	call   80134c <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800475:	8d 45 0c             	lea    0xc(%ebp),%eax
  800478:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  80047b:	8b 45 08             	mov    0x8(%ebp),%eax
  80047e:	83 ec 08             	sub    $0x8,%esp
  800481:	ff 75 f4             	pushl  -0xc(%ebp)
  800484:	50                   	push   %eax
  800485:	e8 ff fe ff ff       	call   800389 <vcprintf>
  80048a:	83 c4 10             	add    $0x10,%esp
  80048d:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800490:	e8 d1 0e 00 00       	call   801366 <sys_unlock_cons>
	return cnt;
  800495:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800498:	c9                   	leave  
  800499:	c3                   	ret    

0080049a <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  80049a:	55                   	push   %ebp
  80049b:	89 e5                	mov    %esp,%ebp
  80049d:	53                   	push   %ebx
  80049e:	83 ec 14             	sub    $0x14,%esp
  8004a1:	8b 45 10             	mov    0x10(%ebp),%eax
  8004a4:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8004a7:	8b 45 14             	mov    0x14(%ebp),%eax
  8004aa:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  8004ad:	8b 45 18             	mov    0x18(%ebp),%eax
  8004b0:	ba 00 00 00 00       	mov    $0x0,%edx
  8004b5:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8004b8:	77 55                	ja     80050f <printnum+0x75>
  8004ba:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8004bd:	72 05                	jb     8004c4 <printnum+0x2a>
  8004bf:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8004c2:	77 4b                	ja     80050f <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  8004c4:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8004c7:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8004ca:	8b 45 18             	mov    0x18(%ebp),%eax
  8004cd:	ba 00 00 00 00       	mov    $0x0,%edx
  8004d2:	52                   	push   %edx
  8004d3:	50                   	push   %eax
  8004d4:	ff 75 f4             	pushl  -0xc(%ebp)
  8004d7:	ff 75 f0             	pushl  -0x10(%ebp)
  8004da:	e8 61 15 00 00       	call   801a40 <__udivdi3>
  8004df:	83 c4 10             	add    $0x10,%esp
  8004e2:	83 ec 04             	sub    $0x4,%esp
  8004e5:	ff 75 20             	pushl  0x20(%ebp)
  8004e8:	53                   	push   %ebx
  8004e9:	ff 75 18             	pushl  0x18(%ebp)
  8004ec:	52                   	push   %edx
  8004ed:	50                   	push   %eax
  8004ee:	ff 75 0c             	pushl  0xc(%ebp)
  8004f1:	ff 75 08             	pushl  0x8(%ebp)
  8004f4:	e8 a1 ff ff ff       	call   80049a <printnum>
  8004f9:	83 c4 20             	add    $0x20,%esp
  8004fc:	eb 1a                	jmp    800518 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8004fe:	83 ec 08             	sub    $0x8,%esp
  800501:	ff 75 0c             	pushl  0xc(%ebp)
  800504:	ff 75 20             	pushl  0x20(%ebp)
  800507:	8b 45 08             	mov    0x8(%ebp),%eax
  80050a:	ff d0                	call   *%eax
  80050c:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  80050f:	ff 4d 1c             	decl   0x1c(%ebp)
  800512:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800516:	7f e6                	jg     8004fe <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800518:	8b 4d 18             	mov    0x18(%ebp),%ecx
  80051b:	bb 00 00 00 00       	mov    $0x0,%ebx
  800520:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800523:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800526:	53                   	push   %ebx
  800527:	51                   	push   %ecx
  800528:	52                   	push   %edx
  800529:	50                   	push   %eax
  80052a:	e8 21 16 00 00       	call   801b50 <__umoddi3>
  80052f:	83 c4 10             	add    $0x10,%esp
  800532:	05 54 21 80 00       	add    $0x802154,%eax
  800537:	8a 00                	mov    (%eax),%al
  800539:	0f be c0             	movsbl %al,%eax
  80053c:	83 ec 08             	sub    $0x8,%esp
  80053f:	ff 75 0c             	pushl  0xc(%ebp)
  800542:	50                   	push   %eax
  800543:	8b 45 08             	mov    0x8(%ebp),%eax
  800546:	ff d0                	call   *%eax
  800548:	83 c4 10             	add    $0x10,%esp
}
  80054b:	90                   	nop
  80054c:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80054f:	c9                   	leave  
  800550:	c3                   	ret    

00800551 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800551:	55                   	push   %ebp
  800552:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800554:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800558:	7e 1c                	jle    800576 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  80055a:	8b 45 08             	mov    0x8(%ebp),%eax
  80055d:	8b 00                	mov    (%eax),%eax
  80055f:	8d 50 08             	lea    0x8(%eax),%edx
  800562:	8b 45 08             	mov    0x8(%ebp),%eax
  800565:	89 10                	mov    %edx,(%eax)
  800567:	8b 45 08             	mov    0x8(%ebp),%eax
  80056a:	8b 00                	mov    (%eax),%eax
  80056c:	83 e8 08             	sub    $0x8,%eax
  80056f:	8b 50 04             	mov    0x4(%eax),%edx
  800572:	8b 00                	mov    (%eax),%eax
  800574:	eb 40                	jmp    8005b6 <getuint+0x65>
	else if (lflag)
  800576:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80057a:	74 1e                	je     80059a <getuint+0x49>
		return va_arg(*ap, unsigned long);
  80057c:	8b 45 08             	mov    0x8(%ebp),%eax
  80057f:	8b 00                	mov    (%eax),%eax
  800581:	8d 50 04             	lea    0x4(%eax),%edx
  800584:	8b 45 08             	mov    0x8(%ebp),%eax
  800587:	89 10                	mov    %edx,(%eax)
  800589:	8b 45 08             	mov    0x8(%ebp),%eax
  80058c:	8b 00                	mov    (%eax),%eax
  80058e:	83 e8 04             	sub    $0x4,%eax
  800591:	8b 00                	mov    (%eax),%eax
  800593:	ba 00 00 00 00       	mov    $0x0,%edx
  800598:	eb 1c                	jmp    8005b6 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  80059a:	8b 45 08             	mov    0x8(%ebp),%eax
  80059d:	8b 00                	mov    (%eax),%eax
  80059f:	8d 50 04             	lea    0x4(%eax),%edx
  8005a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8005a5:	89 10                	mov    %edx,(%eax)
  8005a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8005aa:	8b 00                	mov    (%eax),%eax
  8005ac:	83 e8 04             	sub    $0x4,%eax
  8005af:	8b 00                	mov    (%eax),%eax
  8005b1:	ba 00 00 00 00       	mov    $0x0,%edx
}
  8005b6:	5d                   	pop    %ebp
  8005b7:	c3                   	ret    

008005b8 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  8005b8:	55                   	push   %ebp
  8005b9:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8005bb:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8005bf:	7e 1c                	jle    8005dd <getint+0x25>
		return va_arg(*ap, long long);
  8005c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8005c4:	8b 00                	mov    (%eax),%eax
  8005c6:	8d 50 08             	lea    0x8(%eax),%edx
  8005c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8005cc:	89 10                	mov    %edx,(%eax)
  8005ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8005d1:	8b 00                	mov    (%eax),%eax
  8005d3:	83 e8 08             	sub    $0x8,%eax
  8005d6:	8b 50 04             	mov    0x4(%eax),%edx
  8005d9:	8b 00                	mov    (%eax),%eax
  8005db:	eb 38                	jmp    800615 <getint+0x5d>
	else if (lflag)
  8005dd:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8005e1:	74 1a                	je     8005fd <getint+0x45>
		return va_arg(*ap, long);
  8005e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8005e6:	8b 00                	mov    (%eax),%eax
  8005e8:	8d 50 04             	lea    0x4(%eax),%edx
  8005eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8005ee:	89 10                	mov    %edx,(%eax)
  8005f0:	8b 45 08             	mov    0x8(%ebp),%eax
  8005f3:	8b 00                	mov    (%eax),%eax
  8005f5:	83 e8 04             	sub    $0x4,%eax
  8005f8:	8b 00                	mov    (%eax),%eax
  8005fa:	99                   	cltd   
  8005fb:	eb 18                	jmp    800615 <getint+0x5d>
	else
		return va_arg(*ap, int);
  8005fd:	8b 45 08             	mov    0x8(%ebp),%eax
  800600:	8b 00                	mov    (%eax),%eax
  800602:	8d 50 04             	lea    0x4(%eax),%edx
  800605:	8b 45 08             	mov    0x8(%ebp),%eax
  800608:	89 10                	mov    %edx,(%eax)
  80060a:	8b 45 08             	mov    0x8(%ebp),%eax
  80060d:	8b 00                	mov    (%eax),%eax
  80060f:	83 e8 04             	sub    $0x4,%eax
  800612:	8b 00                	mov    (%eax),%eax
  800614:	99                   	cltd   
}
  800615:	5d                   	pop    %ebp
  800616:	c3                   	ret    

00800617 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800617:	55                   	push   %ebp
  800618:	89 e5                	mov    %esp,%ebp
  80061a:	56                   	push   %esi
  80061b:	53                   	push   %ebx
  80061c:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  80061f:	eb 17                	jmp    800638 <vprintfmt+0x21>
			if (ch == '\0')
  800621:	85 db                	test   %ebx,%ebx
  800623:	0f 84 c1 03 00 00    	je     8009ea <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800629:	83 ec 08             	sub    $0x8,%esp
  80062c:	ff 75 0c             	pushl  0xc(%ebp)
  80062f:	53                   	push   %ebx
  800630:	8b 45 08             	mov    0x8(%ebp),%eax
  800633:	ff d0                	call   *%eax
  800635:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800638:	8b 45 10             	mov    0x10(%ebp),%eax
  80063b:	8d 50 01             	lea    0x1(%eax),%edx
  80063e:	89 55 10             	mov    %edx,0x10(%ebp)
  800641:	8a 00                	mov    (%eax),%al
  800643:	0f b6 d8             	movzbl %al,%ebx
  800646:	83 fb 25             	cmp    $0x25,%ebx
  800649:	75 d6                	jne    800621 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  80064b:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  80064f:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800656:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  80065d:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800664:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  80066b:	8b 45 10             	mov    0x10(%ebp),%eax
  80066e:	8d 50 01             	lea    0x1(%eax),%edx
  800671:	89 55 10             	mov    %edx,0x10(%ebp)
  800674:	8a 00                	mov    (%eax),%al
  800676:	0f b6 d8             	movzbl %al,%ebx
  800679:	8d 43 dd             	lea    -0x23(%ebx),%eax
  80067c:	83 f8 5b             	cmp    $0x5b,%eax
  80067f:	0f 87 3d 03 00 00    	ja     8009c2 <vprintfmt+0x3ab>
  800685:	8b 04 85 78 21 80 00 	mov    0x802178(,%eax,4),%eax
  80068c:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  80068e:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800692:	eb d7                	jmp    80066b <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800694:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800698:	eb d1                	jmp    80066b <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80069a:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  8006a1:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8006a4:	89 d0                	mov    %edx,%eax
  8006a6:	c1 e0 02             	shl    $0x2,%eax
  8006a9:	01 d0                	add    %edx,%eax
  8006ab:	01 c0                	add    %eax,%eax
  8006ad:	01 d8                	add    %ebx,%eax
  8006af:	83 e8 30             	sub    $0x30,%eax
  8006b2:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  8006b5:	8b 45 10             	mov    0x10(%ebp),%eax
  8006b8:	8a 00                	mov    (%eax),%al
  8006ba:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  8006bd:	83 fb 2f             	cmp    $0x2f,%ebx
  8006c0:	7e 3e                	jle    800700 <vprintfmt+0xe9>
  8006c2:	83 fb 39             	cmp    $0x39,%ebx
  8006c5:	7f 39                	jg     800700 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8006c7:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  8006ca:	eb d5                	jmp    8006a1 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  8006cc:	8b 45 14             	mov    0x14(%ebp),%eax
  8006cf:	83 c0 04             	add    $0x4,%eax
  8006d2:	89 45 14             	mov    %eax,0x14(%ebp)
  8006d5:	8b 45 14             	mov    0x14(%ebp),%eax
  8006d8:	83 e8 04             	sub    $0x4,%eax
  8006db:	8b 00                	mov    (%eax),%eax
  8006dd:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  8006e0:	eb 1f                	jmp    800701 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  8006e2:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8006e6:	79 83                	jns    80066b <vprintfmt+0x54>
				width = 0;
  8006e8:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  8006ef:	e9 77 ff ff ff       	jmp    80066b <vprintfmt+0x54>

		case '#':
			altflag = 1;
  8006f4:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  8006fb:	e9 6b ff ff ff       	jmp    80066b <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800700:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800701:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800705:	0f 89 60 ff ff ff    	jns    80066b <vprintfmt+0x54>
				width = precision, precision = -1;
  80070b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80070e:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800711:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800718:	e9 4e ff ff ff       	jmp    80066b <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  80071d:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800720:	e9 46 ff ff ff       	jmp    80066b <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800725:	8b 45 14             	mov    0x14(%ebp),%eax
  800728:	83 c0 04             	add    $0x4,%eax
  80072b:	89 45 14             	mov    %eax,0x14(%ebp)
  80072e:	8b 45 14             	mov    0x14(%ebp),%eax
  800731:	83 e8 04             	sub    $0x4,%eax
  800734:	8b 00                	mov    (%eax),%eax
  800736:	83 ec 08             	sub    $0x8,%esp
  800739:	ff 75 0c             	pushl  0xc(%ebp)
  80073c:	50                   	push   %eax
  80073d:	8b 45 08             	mov    0x8(%ebp),%eax
  800740:	ff d0                	call   *%eax
  800742:	83 c4 10             	add    $0x10,%esp
			break;
  800745:	e9 9b 02 00 00       	jmp    8009e5 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  80074a:	8b 45 14             	mov    0x14(%ebp),%eax
  80074d:	83 c0 04             	add    $0x4,%eax
  800750:	89 45 14             	mov    %eax,0x14(%ebp)
  800753:	8b 45 14             	mov    0x14(%ebp),%eax
  800756:	83 e8 04             	sub    $0x4,%eax
  800759:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  80075b:	85 db                	test   %ebx,%ebx
  80075d:	79 02                	jns    800761 <vprintfmt+0x14a>
				err = -err;
  80075f:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800761:	83 fb 64             	cmp    $0x64,%ebx
  800764:	7f 0b                	jg     800771 <vprintfmt+0x15a>
  800766:	8b 34 9d c0 1f 80 00 	mov    0x801fc0(,%ebx,4),%esi
  80076d:	85 f6                	test   %esi,%esi
  80076f:	75 19                	jne    80078a <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800771:	53                   	push   %ebx
  800772:	68 65 21 80 00       	push   $0x802165
  800777:	ff 75 0c             	pushl  0xc(%ebp)
  80077a:	ff 75 08             	pushl  0x8(%ebp)
  80077d:	e8 70 02 00 00       	call   8009f2 <printfmt>
  800782:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800785:	e9 5b 02 00 00       	jmp    8009e5 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  80078a:	56                   	push   %esi
  80078b:	68 6e 21 80 00       	push   $0x80216e
  800790:	ff 75 0c             	pushl  0xc(%ebp)
  800793:	ff 75 08             	pushl  0x8(%ebp)
  800796:	e8 57 02 00 00       	call   8009f2 <printfmt>
  80079b:	83 c4 10             	add    $0x10,%esp
			break;
  80079e:	e9 42 02 00 00       	jmp    8009e5 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  8007a3:	8b 45 14             	mov    0x14(%ebp),%eax
  8007a6:	83 c0 04             	add    $0x4,%eax
  8007a9:	89 45 14             	mov    %eax,0x14(%ebp)
  8007ac:	8b 45 14             	mov    0x14(%ebp),%eax
  8007af:	83 e8 04             	sub    $0x4,%eax
  8007b2:	8b 30                	mov    (%eax),%esi
  8007b4:	85 f6                	test   %esi,%esi
  8007b6:	75 05                	jne    8007bd <vprintfmt+0x1a6>
				p = "(null)";
  8007b8:	be 71 21 80 00       	mov    $0x802171,%esi
			if (width > 0 && padc != '-')
  8007bd:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8007c1:	7e 6d                	jle    800830 <vprintfmt+0x219>
  8007c3:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  8007c7:	74 67                	je     800830 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  8007c9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8007cc:	83 ec 08             	sub    $0x8,%esp
  8007cf:	50                   	push   %eax
  8007d0:	56                   	push   %esi
  8007d1:	e8 1e 03 00 00       	call   800af4 <strnlen>
  8007d6:	83 c4 10             	add    $0x10,%esp
  8007d9:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  8007dc:	eb 16                	jmp    8007f4 <vprintfmt+0x1dd>
					putch(padc, putdat);
  8007de:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  8007e2:	83 ec 08             	sub    $0x8,%esp
  8007e5:	ff 75 0c             	pushl  0xc(%ebp)
  8007e8:	50                   	push   %eax
  8007e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8007ec:	ff d0                	call   *%eax
  8007ee:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  8007f1:	ff 4d e4             	decl   -0x1c(%ebp)
  8007f4:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8007f8:	7f e4                	jg     8007de <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8007fa:	eb 34                	jmp    800830 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  8007fc:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800800:	74 1c                	je     80081e <vprintfmt+0x207>
  800802:	83 fb 1f             	cmp    $0x1f,%ebx
  800805:	7e 05                	jle    80080c <vprintfmt+0x1f5>
  800807:	83 fb 7e             	cmp    $0x7e,%ebx
  80080a:	7e 12                	jle    80081e <vprintfmt+0x207>
					putch('?', putdat);
  80080c:	83 ec 08             	sub    $0x8,%esp
  80080f:	ff 75 0c             	pushl  0xc(%ebp)
  800812:	6a 3f                	push   $0x3f
  800814:	8b 45 08             	mov    0x8(%ebp),%eax
  800817:	ff d0                	call   *%eax
  800819:	83 c4 10             	add    $0x10,%esp
  80081c:	eb 0f                	jmp    80082d <vprintfmt+0x216>
				else
					putch(ch, putdat);
  80081e:	83 ec 08             	sub    $0x8,%esp
  800821:	ff 75 0c             	pushl  0xc(%ebp)
  800824:	53                   	push   %ebx
  800825:	8b 45 08             	mov    0x8(%ebp),%eax
  800828:	ff d0                	call   *%eax
  80082a:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  80082d:	ff 4d e4             	decl   -0x1c(%ebp)
  800830:	89 f0                	mov    %esi,%eax
  800832:	8d 70 01             	lea    0x1(%eax),%esi
  800835:	8a 00                	mov    (%eax),%al
  800837:	0f be d8             	movsbl %al,%ebx
  80083a:	85 db                	test   %ebx,%ebx
  80083c:	74 24                	je     800862 <vprintfmt+0x24b>
  80083e:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800842:	78 b8                	js     8007fc <vprintfmt+0x1e5>
  800844:	ff 4d e0             	decl   -0x20(%ebp)
  800847:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80084b:	79 af                	jns    8007fc <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  80084d:	eb 13                	jmp    800862 <vprintfmt+0x24b>
				putch(' ', putdat);
  80084f:	83 ec 08             	sub    $0x8,%esp
  800852:	ff 75 0c             	pushl  0xc(%ebp)
  800855:	6a 20                	push   $0x20
  800857:	8b 45 08             	mov    0x8(%ebp),%eax
  80085a:	ff d0                	call   *%eax
  80085c:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  80085f:	ff 4d e4             	decl   -0x1c(%ebp)
  800862:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800866:	7f e7                	jg     80084f <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800868:	e9 78 01 00 00       	jmp    8009e5 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  80086d:	83 ec 08             	sub    $0x8,%esp
  800870:	ff 75 e8             	pushl  -0x18(%ebp)
  800873:	8d 45 14             	lea    0x14(%ebp),%eax
  800876:	50                   	push   %eax
  800877:	e8 3c fd ff ff       	call   8005b8 <getint>
  80087c:	83 c4 10             	add    $0x10,%esp
  80087f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800882:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800885:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800888:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80088b:	85 d2                	test   %edx,%edx
  80088d:	79 23                	jns    8008b2 <vprintfmt+0x29b>
				putch('-', putdat);
  80088f:	83 ec 08             	sub    $0x8,%esp
  800892:	ff 75 0c             	pushl  0xc(%ebp)
  800895:	6a 2d                	push   $0x2d
  800897:	8b 45 08             	mov    0x8(%ebp),%eax
  80089a:	ff d0                	call   *%eax
  80089c:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  80089f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8008a2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8008a5:	f7 d8                	neg    %eax
  8008a7:	83 d2 00             	adc    $0x0,%edx
  8008aa:	f7 da                	neg    %edx
  8008ac:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8008af:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  8008b2:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8008b9:	e9 bc 00 00 00       	jmp    80097a <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  8008be:	83 ec 08             	sub    $0x8,%esp
  8008c1:	ff 75 e8             	pushl  -0x18(%ebp)
  8008c4:	8d 45 14             	lea    0x14(%ebp),%eax
  8008c7:	50                   	push   %eax
  8008c8:	e8 84 fc ff ff       	call   800551 <getuint>
  8008cd:	83 c4 10             	add    $0x10,%esp
  8008d0:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8008d3:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  8008d6:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8008dd:	e9 98 00 00 00       	jmp    80097a <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  8008e2:	83 ec 08             	sub    $0x8,%esp
  8008e5:	ff 75 0c             	pushl  0xc(%ebp)
  8008e8:	6a 58                	push   $0x58
  8008ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8008ed:	ff d0                	call   *%eax
  8008ef:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8008f2:	83 ec 08             	sub    $0x8,%esp
  8008f5:	ff 75 0c             	pushl  0xc(%ebp)
  8008f8:	6a 58                	push   $0x58
  8008fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8008fd:	ff d0                	call   *%eax
  8008ff:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800902:	83 ec 08             	sub    $0x8,%esp
  800905:	ff 75 0c             	pushl  0xc(%ebp)
  800908:	6a 58                	push   $0x58
  80090a:	8b 45 08             	mov    0x8(%ebp),%eax
  80090d:	ff d0                	call   *%eax
  80090f:	83 c4 10             	add    $0x10,%esp
			break;
  800912:	e9 ce 00 00 00       	jmp    8009e5 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800917:	83 ec 08             	sub    $0x8,%esp
  80091a:	ff 75 0c             	pushl  0xc(%ebp)
  80091d:	6a 30                	push   $0x30
  80091f:	8b 45 08             	mov    0x8(%ebp),%eax
  800922:	ff d0                	call   *%eax
  800924:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800927:	83 ec 08             	sub    $0x8,%esp
  80092a:	ff 75 0c             	pushl  0xc(%ebp)
  80092d:	6a 78                	push   $0x78
  80092f:	8b 45 08             	mov    0x8(%ebp),%eax
  800932:	ff d0                	call   *%eax
  800934:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800937:	8b 45 14             	mov    0x14(%ebp),%eax
  80093a:	83 c0 04             	add    $0x4,%eax
  80093d:	89 45 14             	mov    %eax,0x14(%ebp)
  800940:	8b 45 14             	mov    0x14(%ebp),%eax
  800943:	83 e8 04             	sub    $0x4,%eax
  800946:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800948:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80094b:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800952:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800959:	eb 1f                	jmp    80097a <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  80095b:	83 ec 08             	sub    $0x8,%esp
  80095e:	ff 75 e8             	pushl  -0x18(%ebp)
  800961:	8d 45 14             	lea    0x14(%ebp),%eax
  800964:	50                   	push   %eax
  800965:	e8 e7 fb ff ff       	call   800551 <getuint>
  80096a:	83 c4 10             	add    $0x10,%esp
  80096d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800970:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800973:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  80097a:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  80097e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800981:	83 ec 04             	sub    $0x4,%esp
  800984:	52                   	push   %edx
  800985:	ff 75 e4             	pushl  -0x1c(%ebp)
  800988:	50                   	push   %eax
  800989:	ff 75 f4             	pushl  -0xc(%ebp)
  80098c:	ff 75 f0             	pushl  -0x10(%ebp)
  80098f:	ff 75 0c             	pushl  0xc(%ebp)
  800992:	ff 75 08             	pushl  0x8(%ebp)
  800995:	e8 00 fb ff ff       	call   80049a <printnum>
  80099a:	83 c4 20             	add    $0x20,%esp
			break;
  80099d:	eb 46                	jmp    8009e5 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  80099f:	83 ec 08             	sub    $0x8,%esp
  8009a2:	ff 75 0c             	pushl  0xc(%ebp)
  8009a5:	53                   	push   %ebx
  8009a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8009a9:	ff d0                	call   *%eax
  8009ab:	83 c4 10             	add    $0x10,%esp
			break;
  8009ae:	eb 35                	jmp    8009e5 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  8009b0:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  8009b7:	eb 2c                	jmp    8009e5 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  8009b9:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  8009c0:	eb 23                	jmp    8009e5 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  8009c2:	83 ec 08             	sub    $0x8,%esp
  8009c5:	ff 75 0c             	pushl  0xc(%ebp)
  8009c8:	6a 25                	push   $0x25
  8009ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8009cd:	ff d0                	call   *%eax
  8009cf:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  8009d2:	ff 4d 10             	decl   0x10(%ebp)
  8009d5:	eb 03                	jmp    8009da <vprintfmt+0x3c3>
  8009d7:	ff 4d 10             	decl   0x10(%ebp)
  8009da:	8b 45 10             	mov    0x10(%ebp),%eax
  8009dd:	48                   	dec    %eax
  8009de:	8a 00                	mov    (%eax),%al
  8009e0:	3c 25                	cmp    $0x25,%al
  8009e2:	75 f3                	jne    8009d7 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  8009e4:	90                   	nop
		}
	}
  8009e5:	e9 35 fc ff ff       	jmp    80061f <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  8009ea:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  8009eb:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8009ee:	5b                   	pop    %ebx
  8009ef:	5e                   	pop    %esi
  8009f0:	5d                   	pop    %ebp
  8009f1:	c3                   	ret    

008009f2 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  8009f2:	55                   	push   %ebp
  8009f3:	89 e5                	mov    %esp,%ebp
  8009f5:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  8009f8:	8d 45 10             	lea    0x10(%ebp),%eax
  8009fb:	83 c0 04             	add    $0x4,%eax
  8009fe:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800a01:	8b 45 10             	mov    0x10(%ebp),%eax
  800a04:	ff 75 f4             	pushl  -0xc(%ebp)
  800a07:	50                   	push   %eax
  800a08:	ff 75 0c             	pushl  0xc(%ebp)
  800a0b:	ff 75 08             	pushl  0x8(%ebp)
  800a0e:	e8 04 fc ff ff       	call   800617 <vprintfmt>
  800a13:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800a16:	90                   	nop
  800a17:	c9                   	leave  
  800a18:	c3                   	ret    

00800a19 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800a19:	55                   	push   %ebp
  800a1a:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800a1c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a1f:	8b 40 08             	mov    0x8(%eax),%eax
  800a22:	8d 50 01             	lea    0x1(%eax),%edx
  800a25:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a28:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800a2b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a2e:	8b 10                	mov    (%eax),%edx
  800a30:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a33:	8b 40 04             	mov    0x4(%eax),%eax
  800a36:	39 c2                	cmp    %eax,%edx
  800a38:	73 12                	jae    800a4c <sprintputch+0x33>
		*b->buf++ = ch;
  800a3a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a3d:	8b 00                	mov    (%eax),%eax
  800a3f:	8d 48 01             	lea    0x1(%eax),%ecx
  800a42:	8b 55 0c             	mov    0xc(%ebp),%edx
  800a45:	89 0a                	mov    %ecx,(%edx)
  800a47:	8b 55 08             	mov    0x8(%ebp),%edx
  800a4a:	88 10                	mov    %dl,(%eax)
}
  800a4c:	90                   	nop
  800a4d:	5d                   	pop    %ebp
  800a4e:	c3                   	ret    

00800a4f <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800a4f:	55                   	push   %ebp
  800a50:	89 e5                	mov    %esp,%ebp
  800a52:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800a55:	8b 45 08             	mov    0x8(%ebp),%eax
  800a58:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800a5b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a5e:	8d 50 ff             	lea    -0x1(%eax),%edx
  800a61:	8b 45 08             	mov    0x8(%ebp),%eax
  800a64:	01 d0                	add    %edx,%eax
  800a66:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a69:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800a70:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800a74:	74 06                	je     800a7c <vsnprintf+0x2d>
  800a76:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800a7a:	7f 07                	jg     800a83 <vsnprintf+0x34>
		return -E_INVAL;
  800a7c:	b8 03 00 00 00       	mov    $0x3,%eax
  800a81:	eb 20                	jmp    800aa3 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800a83:	ff 75 14             	pushl  0x14(%ebp)
  800a86:	ff 75 10             	pushl  0x10(%ebp)
  800a89:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800a8c:	50                   	push   %eax
  800a8d:	68 19 0a 80 00       	push   $0x800a19
  800a92:	e8 80 fb ff ff       	call   800617 <vprintfmt>
  800a97:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800a9a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800a9d:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800aa0:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800aa3:	c9                   	leave  
  800aa4:	c3                   	ret    

00800aa5 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800aa5:	55                   	push   %ebp
  800aa6:	89 e5                	mov    %esp,%ebp
  800aa8:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800aab:	8d 45 10             	lea    0x10(%ebp),%eax
  800aae:	83 c0 04             	add    $0x4,%eax
  800ab1:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800ab4:	8b 45 10             	mov    0x10(%ebp),%eax
  800ab7:	ff 75 f4             	pushl  -0xc(%ebp)
  800aba:	50                   	push   %eax
  800abb:	ff 75 0c             	pushl  0xc(%ebp)
  800abe:	ff 75 08             	pushl  0x8(%ebp)
  800ac1:	e8 89 ff ff ff       	call   800a4f <vsnprintf>
  800ac6:	83 c4 10             	add    $0x10,%esp
  800ac9:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800acc:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800acf:	c9                   	leave  
  800ad0:	c3                   	ret    

00800ad1 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800ad1:	55                   	push   %ebp
  800ad2:	89 e5                	mov    %esp,%ebp
  800ad4:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800ad7:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800ade:	eb 06                	jmp    800ae6 <strlen+0x15>
		n++;
  800ae0:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800ae3:	ff 45 08             	incl   0x8(%ebp)
  800ae6:	8b 45 08             	mov    0x8(%ebp),%eax
  800ae9:	8a 00                	mov    (%eax),%al
  800aeb:	84 c0                	test   %al,%al
  800aed:	75 f1                	jne    800ae0 <strlen+0xf>
		n++;
	return n;
  800aef:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800af2:	c9                   	leave  
  800af3:	c3                   	ret    

00800af4 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800af4:	55                   	push   %ebp
  800af5:	89 e5                	mov    %esp,%ebp
  800af7:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800afa:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800b01:	eb 09                	jmp    800b0c <strnlen+0x18>
		n++;
  800b03:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800b06:	ff 45 08             	incl   0x8(%ebp)
  800b09:	ff 4d 0c             	decl   0xc(%ebp)
  800b0c:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800b10:	74 09                	je     800b1b <strnlen+0x27>
  800b12:	8b 45 08             	mov    0x8(%ebp),%eax
  800b15:	8a 00                	mov    (%eax),%al
  800b17:	84 c0                	test   %al,%al
  800b19:	75 e8                	jne    800b03 <strnlen+0xf>
		n++;
	return n;
  800b1b:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800b1e:	c9                   	leave  
  800b1f:	c3                   	ret    

00800b20 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800b20:	55                   	push   %ebp
  800b21:	89 e5                	mov    %esp,%ebp
  800b23:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800b26:	8b 45 08             	mov    0x8(%ebp),%eax
  800b29:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800b2c:	90                   	nop
  800b2d:	8b 45 08             	mov    0x8(%ebp),%eax
  800b30:	8d 50 01             	lea    0x1(%eax),%edx
  800b33:	89 55 08             	mov    %edx,0x8(%ebp)
  800b36:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b39:	8d 4a 01             	lea    0x1(%edx),%ecx
  800b3c:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800b3f:	8a 12                	mov    (%edx),%dl
  800b41:	88 10                	mov    %dl,(%eax)
  800b43:	8a 00                	mov    (%eax),%al
  800b45:	84 c0                	test   %al,%al
  800b47:	75 e4                	jne    800b2d <strcpy+0xd>
		/* do nothing */;
	return ret;
  800b49:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800b4c:	c9                   	leave  
  800b4d:	c3                   	ret    

00800b4e <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800b4e:	55                   	push   %ebp
  800b4f:	89 e5                	mov    %esp,%ebp
  800b51:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800b54:	8b 45 08             	mov    0x8(%ebp),%eax
  800b57:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800b5a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800b61:	eb 1f                	jmp    800b82 <strncpy+0x34>
		*dst++ = *src;
  800b63:	8b 45 08             	mov    0x8(%ebp),%eax
  800b66:	8d 50 01             	lea    0x1(%eax),%edx
  800b69:	89 55 08             	mov    %edx,0x8(%ebp)
  800b6c:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b6f:	8a 12                	mov    (%edx),%dl
  800b71:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800b73:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b76:	8a 00                	mov    (%eax),%al
  800b78:	84 c0                	test   %al,%al
  800b7a:	74 03                	je     800b7f <strncpy+0x31>
			src++;
  800b7c:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800b7f:	ff 45 fc             	incl   -0x4(%ebp)
  800b82:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800b85:	3b 45 10             	cmp    0x10(%ebp),%eax
  800b88:	72 d9                	jb     800b63 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800b8a:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800b8d:	c9                   	leave  
  800b8e:	c3                   	ret    

00800b8f <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800b8f:	55                   	push   %ebp
  800b90:	89 e5                	mov    %esp,%ebp
  800b92:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800b95:	8b 45 08             	mov    0x8(%ebp),%eax
  800b98:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800b9b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800b9f:	74 30                	je     800bd1 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800ba1:	eb 16                	jmp    800bb9 <strlcpy+0x2a>
			*dst++ = *src++;
  800ba3:	8b 45 08             	mov    0x8(%ebp),%eax
  800ba6:	8d 50 01             	lea    0x1(%eax),%edx
  800ba9:	89 55 08             	mov    %edx,0x8(%ebp)
  800bac:	8b 55 0c             	mov    0xc(%ebp),%edx
  800baf:	8d 4a 01             	lea    0x1(%edx),%ecx
  800bb2:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800bb5:	8a 12                	mov    (%edx),%dl
  800bb7:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800bb9:	ff 4d 10             	decl   0x10(%ebp)
  800bbc:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800bc0:	74 09                	je     800bcb <strlcpy+0x3c>
  800bc2:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bc5:	8a 00                	mov    (%eax),%al
  800bc7:	84 c0                	test   %al,%al
  800bc9:	75 d8                	jne    800ba3 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800bcb:	8b 45 08             	mov    0x8(%ebp),%eax
  800bce:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800bd1:	8b 55 08             	mov    0x8(%ebp),%edx
  800bd4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800bd7:	29 c2                	sub    %eax,%edx
  800bd9:	89 d0                	mov    %edx,%eax
}
  800bdb:	c9                   	leave  
  800bdc:	c3                   	ret    

00800bdd <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800bdd:	55                   	push   %ebp
  800bde:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800be0:	eb 06                	jmp    800be8 <strcmp+0xb>
		p++, q++;
  800be2:	ff 45 08             	incl   0x8(%ebp)
  800be5:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800be8:	8b 45 08             	mov    0x8(%ebp),%eax
  800beb:	8a 00                	mov    (%eax),%al
  800bed:	84 c0                	test   %al,%al
  800bef:	74 0e                	je     800bff <strcmp+0x22>
  800bf1:	8b 45 08             	mov    0x8(%ebp),%eax
  800bf4:	8a 10                	mov    (%eax),%dl
  800bf6:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bf9:	8a 00                	mov    (%eax),%al
  800bfb:	38 c2                	cmp    %al,%dl
  800bfd:	74 e3                	je     800be2 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800bff:	8b 45 08             	mov    0x8(%ebp),%eax
  800c02:	8a 00                	mov    (%eax),%al
  800c04:	0f b6 d0             	movzbl %al,%edx
  800c07:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c0a:	8a 00                	mov    (%eax),%al
  800c0c:	0f b6 c0             	movzbl %al,%eax
  800c0f:	29 c2                	sub    %eax,%edx
  800c11:	89 d0                	mov    %edx,%eax
}
  800c13:	5d                   	pop    %ebp
  800c14:	c3                   	ret    

00800c15 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800c15:	55                   	push   %ebp
  800c16:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800c18:	eb 09                	jmp    800c23 <strncmp+0xe>
		n--, p++, q++;
  800c1a:	ff 4d 10             	decl   0x10(%ebp)
  800c1d:	ff 45 08             	incl   0x8(%ebp)
  800c20:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800c23:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800c27:	74 17                	je     800c40 <strncmp+0x2b>
  800c29:	8b 45 08             	mov    0x8(%ebp),%eax
  800c2c:	8a 00                	mov    (%eax),%al
  800c2e:	84 c0                	test   %al,%al
  800c30:	74 0e                	je     800c40 <strncmp+0x2b>
  800c32:	8b 45 08             	mov    0x8(%ebp),%eax
  800c35:	8a 10                	mov    (%eax),%dl
  800c37:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c3a:	8a 00                	mov    (%eax),%al
  800c3c:	38 c2                	cmp    %al,%dl
  800c3e:	74 da                	je     800c1a <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800c40:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800c44:	75 07                	jne    800c4d <strncmp+0x38>
		return 0;
  800c46:	b8 00 00 00 00       	mov    $0x0,%eax
  800c4b:	eb 14                	jmp    800c61 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800c4d:	8b 45 08             	mov    0x8(%ebp),%eax
  800c50:	8a 00                	mov    (%eax),%al
  800c52:	0f b6 d0             	movzbl %al,%edx
  800c55:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c58:	8a 00                	mov    (%eax),%al
  800c5a:	0f b6 c0             	movzbl %al,%eax
  800c5d:	29 c2                	sub    %eax,%edx
  800c5f:	89 d0                	mov    %edx,%eax
}
  800c61:	5d                   	pop    %ebp
  800c62:	c3                   	ret    

00800c63 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800c63:	55                   	push   %ebp
  800c64:	89 e5                	mov    %esp,%ebp
  800c66:	83 ec 04             	sub    $0x4,%esp
  800c69:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c6c:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800c6f:	eb 12                	jmp    800c83 <strchr+0x20>
		if (*s == c)
  800c71:	8b 45 08             	mov    0x8(%ebp),%eax
  800c74:	8a 00                	mov    (%eax),%al
  800c76:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800c79:	75 05                	jne    800c80 <strchr+0x1d>
			return (char *) s;
  800c7b:	8b 45 08             	mov    0x8(%ebp),%eax
  800c7e:	eb 11                	jmp    800c91 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800c80:	ff 45 08             	incl   0x8(%ebp)
  800c83:	8b 45 08             	mov    0x8(%ebp),%eax
  800c86:	8a 00                	mov    (%eax),%al
  800c88:	84 c0                	test   %al,%al
  800c8a:	75 e5                	jne    800c71 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800c8c:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800c91:	c9                   	leave  
  800c92:	c3                   	ret    

00800c93 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800c93:	55                   	push   %ebp
  800c94:	89 e5                	mov    %esp,%ebp
  800c96:	83 ec 04             	sub    $0x4,%esp
  800c99:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c9c:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800c9f:	eb 0d                	jmp    800cae <strfind+0x1b>
		if (*s == c)
  800ca1:	8b 45 08             	mov    0x8(%ebp),%eax
  800ca4:	8a 00                	mov    (%eax),%al
  800ca6:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800ca9:	74 0e                	je     800cb9 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800cab:	ff 45 08             	incl   0x8(%ebp)
  800cae:	8b 45 08             	mov    0x8(%ebp),%eax
  800cb1:	8a 00                	mov    (%eax),%al
  800cb3:	84 c0                	test   %al,%al
  800cb5:	75 ea                	jne    800ca1 <strfind+0xe>
  800cb7:	eb 01                	jmp    800cba <strfind+0x27>
		if (*s == c)
			break;
  800cb9:	90                   	nop
	return (char *) s;
  800cba:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800cbd:	c9                   	leave  
  800cbe:	c3                   	ret    

00800cbf <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800cbf:	55                   	push   %ebp
  800cc0:	89 e5                	mov    %esp,%ebp
  800cc2:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800cc5:	8b 45 08             	mov    0x8(%ebp),%eax
  800cc8:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800ccb:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800ccf:	76 63                	jbe    800d34 <memset+0x75>
		uint64 data_block = c;
  800cd1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cd4:	99                   	cltd   
  800cd5:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800cd8:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800cdb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800cde:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800ce1:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800ce5:	c1 e0 08             	shl    $0x8,%eax
  800ce8:	09 45 f0             	or     %eax,-0x10(%ebp)
  800ceb:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800cee:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800cf1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800cf4:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800cf8:	c1 e0 10             	shl    $0x10,%eax
  800cfb:	09 45 f0             	or     %eax,-0x10(%ebp)
  800cfe:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800d01:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d04:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d07:	89 c2                	mov    %eax,%edx
  800d09:	b8 00 00 00 00       	mov    $0x0,%eax
  800d0e:	09 45 f0             	or     %eax,-0x10(%ebp)
  800d11:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800d14:	eb 18                	jmp    800d2e <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800d16:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800d19:	8d 41 08             	lea    0x8(%ecx),%eax
  800d1c:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800d1f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d22:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d25:	89 01                	mov    %eax,(%ecx)
  800d27:	89 51 04             	mov    %edx,0x4(%ecx)
  800d2a:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800d2e:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800d32:	77 e2                	ja     800d16 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800d34:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800d38:	74 23                	je     800d5d <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800d3a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d3d:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800d40:	eb 0e                	jmp    800d50 <memset+0x91>
			*p8++ = (uint8)c;
  800d42:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800d45:	8d 50 01             	lea    0x1(%eax),%edx
  800d48:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800d4b:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d4e:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800d50:	8b 45 10             	mov    0x10(%ebp),%eax
  800d53:	8d 50 ff             	lea    -0x1(%eax),%edx
  800d56:	89 55 10             	mov    %edx,0x10(%ebp)
  800d59:	85 c0                	test   %eax,%eax
  800d5b:	75 e5                	jne    800d42 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800d5d:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800d60:	c9                   	leave  
  800d61:	c3                   	ret    

00800d62 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800d62:	55                   	push   %ebp
  800d63:	89 e5                	mov    %esp,%ebp
  800d65:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800d68:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d6b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800d6e:	8b 45 08             	mov    0x8(%ebp),%eax
  800d71:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800d74:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800d78:	76 24                	jbe    800d9e <memcpy+0x3c>
		while(n >= 8){
  800d7a:	eb 1c                	jmp    800d98 <memcpy+0x36>
			*d64 = *s64;
  800d7c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d7f:	8b 50 04             	mov    0x4(%eax),%edx
  800d82:	8b 00                	mov    (%eax),%eax
  800d84:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  800d87:	89 01                	mov    %eax,(%ecx)
  800d89:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  800d8c:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  800d90:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  800d94:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  800d98:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800d9c:	77 de                	ja     800d7c <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  800d9e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800da2:	74 31                	je     800dd5 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  800da4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800da7:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  800daa:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800dad:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  800db0:	eb 16                	jmp    800dc8 <memcpy+0x66>
			*d8++ = *s8++;
  800db2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800db5:	8d 50 01             	lea    0x1(%eax),%edx
  800db8:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800dbb:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800dbe:	8d 4a 01             	lea    0x1(%edx),%ecx
  800dc1:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  800dc4:	8a 12                	mov    (%edx),%dl
  800dc6:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  800dc8:	8b 45 10             	mov    0x10(%ebp),%eax
  800dcb:	8d 50 ff             	lea    -0x1(%eax),%edx
  800dce:	89 55 10             	mov    %edx,0x10(%ebp)
  800dd1:	85 c0                	test   %eax,%eax
  800dd3:	75 dd                	jne    800db2 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  800dd5:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800dd8:	c9                   	leave  
  800dd9:	c3                   	ret    

00800dda <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  800dda:	55                   	push   %ebp
  800ddb:	89 e5                	mov    %esp,%ebp
  800ddd:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  800de0:	8b 45 0c             	mov    0xc(%ebp),%eax
  800de3:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  800de6:	8b 45 08             	mov    0x8(%ebp),%eax
  800de9:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  800dec:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800def:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800df2:	73 50                	jae    800e44 <memmove+0x6a>
  800df4:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800df7:	8b 45 10             	mov    0x10(%ebp),%eax
  800dfa:	01 d0                	add    %edx,%eax
  800dfc:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800dff:	76 43                	jbe    800e44 <memmove+0x6a>
		s += n;
  800e01:	8b 45 10             	mov    0x10(%ebp),%eax
  800e04:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  800e07:	8b 45 10             	mov    0x10(%ebp),%eax
  800e0a:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  800e0d:	eb 10                	jmp    800e1f <memmove+0x45>
			*--d = *--s;
  800e0f:	ff 4d f8             	decl   -0x8(%ebp)
  800e12:	ff 4d fc             	decl   -0x4(%ebp)
  800e15:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e18:	8a 10                	mov    (%eax),%dl
  800e1a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e1d:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  800e1f:	8b 45 10             	mov    0x10(%ebp),%eax
  800e22:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e25:	89 55 10             	mov    %edx,0x10(%ebp)
  800e28:	85 c0                	test   %eax,%eax
  800e2a:	75 e3                	jne    800e0f <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  800e2c:	eb 23                	jmp    800e51 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  800e2e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e31:	8d 50 01             	lea    0x1(%eax),%edx
  800e34:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800e37:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800e3a:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e3d:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  800e40:	8a 12                	mov    (%edx),%dl
  800e42:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  800e44:	8b 45 10             	mov    0x10(%ebp),%eax
  800e47:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e4a:	89 55 10             	mov    %edx,0x10(%ebp)
  800e4d:	85 c0                	test   %eax,%eax
  800e4f:	75 dd                	jne    800e2e <memmove+0x54>
			*d++ = *s++;

	return dst;
  800e51:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800e54:	c9                   	leave  
  800e55:	c3                   	ret    

00800e56 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  800e56:	55                   	push   %ebp
  800e57:	89 e5                	mov    %esp,%ebp
  800e59:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  800e5c:	8b 45 08             	mov    0x8(%ebp),%eax
  800e5f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  800e62:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e65:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  800e68:	eb 2a                	jmp    800e94 <memcmp+0x3e>
		if (*s1 != *s2)
  800e6a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e6d:	8a 10                	mov    (%eax),%dl
  800e6f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e72:	8a 00                	mov    (%eax),%al
  800e74:	38 c2                	cmp    %al,%dl
  800e76:	74 16                	je     800e8e <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  800e78:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e7b:	8a 00                	mov    (%eax),%al
  800e7d:	0f b6 d0             	movzbl %al,%edx
  800e80:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e83:	8a 00                	mov    (%eax),%al
  800e85:	0f b6 c0             	movzbl %al,%eax
  800e88:	29 c2                	sub    %eax,%edx
  800e8a:	89 d0                	mov    %edx,%eax
  800e8c:	eb 18                	jmp    800ea6 <memcmp+0x50>
		s1++, s2++;
  800e8e:	ff 45 fc             	incl   -0x4(%ebp)
  800e91:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  800e94:	8b 45 10             	mov    0x10(%ebp),%eax
  800e97:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e9a:	89 55 10             	mov    %edx,0x10(%ebp)
  800e9d:	85 c0                	test   %eax,%eax
  800e9f:	75 c9                	jne    800e6a <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  800ea1:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800ea6:	c9                   	leave  
  800ea7:	c3                   	ret    

00800ea8 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  800ea8:	55                   	push   %ebp
  800ea9:	89 e5                	mov    %esp,%ebp
  800eab:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  800eae:	8b 55 08             	mov    0x8(%ebp),%edx
  800eb1:	8b 45 10             	mov    0x10(%ebp),%eax
  800eb4:	01 d0                	add    %edx,%eax
  800eb6:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  800eb9:	eb 15                	jmp    800ed0 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  800ebb:	8b 45 08             	mov    0x8(%ebp),%eax
  800ebe:	8a 00                	mov    (%eax),%al
  800ec0:	0f b6 d0             	movzbl %al,%edx
  800ec3:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ec6:	0f b6 c0             	movzbl %al,%eax
  800ec9:	39 c2                	cmp    %eax,%edx
  800ecb:	74 0d                	je     800eda <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  800ecd:	ff 45 08             	incl   0x8(%ebp)
  800ed0:	8b 45 08             	mov    0x8(%ebp),%eax
  800ed3:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  800ed6:	72 e3                	jb     800ebb <memfind+0x13>
  800ed8:	eb 01                	jmp    800edb <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  800eda:	90                   	nop
	return (void *) s;
  800edb:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800ede:	c9                   	leave  
  800edf:	c3                   	ret    

00800ee0 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  800ee0:	55                   	push   %ebp
  800ee1:	89 e5                	mov    %esp,%ebp
  800ee3:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  800ee6:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  800eed:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  800ef4:	eb 03                	jmp    800ef9 <strtol+0x19>
		s++;
  800ef6:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  800ef9:	8b 45 08             	mov    0x8(%ebp),%eax
  800efc:	8a 00                	mov    (%eax),%al
  800efe:	3c 20                	cmp    $0x20,%al
  800f00:	74 f4                	je     800ef6 <strtol+0x16>
  800f02:	8b 45 08             	mov    0x8(%ebp),%eax
  800f05:	8a 00                	mov    (%eax),%al
  800f07:	3c 09                	cmp    $0x9,%al
  800f09:	74 eb                	je     800ef6 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  800f0b:	8b 45 08             	mov    0x8(%ebp),%eax
  800f0e:	8a 00                	mov    (%eax),%al
  800f10:	3c 2b                	cmp    $0x2b,%al
  800f12:	75 05                	jne    800f19 <strtol+0x39>
		s++;
  800f14:	ff 45 08             	incl   0x8(%ebp)
  800f17:	eb 13                	jmp    800f2c <strtol+0x4c>
	else if (*s == '-')
  800f19:	8b 45 08             	mov    0x8(%ebp),%eax
  800f1c:	8a 00                	mov    (%eax),%al
  800f1e:	3c 2d                	cmp    $0x2d,%al
  800f20:	75 0a                	jne    800f2c <strtol+0x4c>
		s++, neg = 1;
  800f22:	ff 45 08             	incl   0x8(%ebp)
  800f25:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  800f2c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f30:	74 06                	je     800f38 <strtol+0x58>
  800f32:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  800f36:	75 20                	jne    800f58 <strtol+0x78>
  800f38:	8b 45 08             	mov    0x8(%ebp),%eax
  800f3b:	8a 00                	mov    (%eax),%al
  800f3d:	3c 30                	cmp    $0x30,%al
  800f3f:	75 17                	jne    800f58 <strtol+0x78>
  800f41:	8b 45 08             	mov    0x8(%ebp),%eax
  800f44:	40                   	inc    %eax
  800f45:	8a 00                	mov    (%eax),%al
  800f47:	3c 78                	cmp    $0x78,%al
  800f49:	75 0d                	jne    800f58 <strtol+0x78>
		s += 2, base = 16;
  800f4b:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  800f4f:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  800f56:	eb 28                	jmp    800f80 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  800f58:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f5c:	75 15                	jne    800f73 <strtol+0x93>
  800f5e:	8b 45 08             	mov    0x8(%ebp),%eax
  800f61:	8a 00                	mov    (%eax),%al
  800f63:	3c 30                	cmp    $0x30,%al
  800f65:	75 0c                	jne    800f73 <strtol+0x93>
		s++, base = 8;
  800f67:	ff 45 08             	incl   0x8(%ebp)
  800f6a:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  800f71:	eb 0d                	jmp    800f80 <strtol+0xa0>
	else if (base == 0)
  800f73:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f77:	75 07                	jne    800f80 <strtol+0xa0>
		base = 10;
  800f79:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  800f80:	8b 45 08             	mov    0x8(%ebp),%eax
  800f83:	8a 00                	mov    (%eax),%al
  800f85:	3c 2f                	cmp    $0x2f,%al
  800f87:	7e 19                	jle    800fa2 <strtol+0xc2>
  800f89:	8b 45 08             	mov    0x8(%ebp),%eax
  800f8c:	8a 00                	mov    (%eax),%al
  800f8e:	3c 39                	cmp    $0x39,%al
  800f90:	7f 10                	jg     800fa2 <strtol+0xc2>
			dig = *s - '0';
  800f92:	8b 45 08             	mov    0x8(%ebp),%eax
  800f95:	8a 00                	mov    (%eax),%al
  800f97:	0f be c0             	movsbl %al,%eax
  800f9a:	83 e8 30             	sub    $0x30,%eax
  800f9d:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800fa0:	eb 42                	jmp    800fe4 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  800fa2:	8b 45 08             	mov    0x8(%ebp),%eax
  800fa5:	8a 00                	mov    (%eax),%al
  800fa7:	3c 60                	cmp    $0x60,%al
  800fa9:	7e 19                	jle    800fc4 <strtol+0xe4>
  800fab:	8b 45 08             	mov    0x8(%ebp),%eax
  800fae:	8a 00                	mov    (%eax),%al
  800fb0:	3c 7a                	cmp    $0x7a,%al
  800fb2:	7f 10                	jg     800fc4 <strtol+0xe4>
			dig = *s - 'a' + 10;
  800fb4:	8b 45 08             	mov    0x8(%ebp),%eax
  800fb7:	8a 00                	mov    (%eax),%al
  800fb9:	0f be c0             	movsbl %al,%eax
  800fbc:	83 e8 57             	sub    $0x57,%eax
  800fbf:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800fc2:	eb 20                	jmp    800fe4 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  800fc4:	8b 45 08             	mov    0x8(%ebp),%eax
  800fc7:	8a 00                	mov    (%eax),%al
  800fc9:	3c 40                	cmp    $0x40,%al
  800fcb:	7e 39                	jle    801006 <strtol+0x126>
  800fcd:	8b 45 08             	mov    0x8(%ebp),%eax
  800fd0:	8a 00                	mov    (%eax),%al
  800fd2:	3c 5a                	cmp    $0x5a,%al
  800fd4:	7f 30                	jg     801006 <strtol+0x126>
			dig = *s - 'A' + 10;
  800fd6:	8b 45 08             	mov    0x8(%ebp),%eax
  800fd9:	8a 00                	mov    (%eax),%al
  800fdb:	0f be c0             	movsbl %al,%eax
  800fde:	83 e8 37             	sub    $0x37,%eax
  800fe1:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  800fe4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800fe7:	3b 45 10             	cmp    0x10(%ebp),%eax
  800fea:	7d 19                	jge    801005 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  800fec:	ff 45 08             	incl   0x8(%ebp)
  800fef:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800ff2:	0f af 45 10          	imul   0x10(%ebp),%eax
  800ff6:	89 c2                	mov    %eax,%edx
  800ff8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800ffb:	01 d0                	add    %edx,%eax
  800ffd:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801000:	e9 7b ff ff ff       	jmp    800f80 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801005:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801006:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80100a:	74 08                	je     801014 <strtol+0x134>
		*endptr = (char *) s;
  80100c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80100f:	8b 55 08             	mov    0x8(%ebp),%edx
  801012:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801014:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801018:	74 07                	je     801021 <strtol+0x141>
  80101a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80101d:	f7 d8                	neg    %eax
  80101f:	eb 03                	jmp    801024 <strtol+0x144>
  801021:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801024:	c9                   	leave  
  801025:	c3                   	ret    

00801026 <ltostr>:

void
ltostr(long value, char *str)
{
  801026:	55                   	push   %ebp
  801027:	89 e5                	mov    %esp,%ebp
  801029:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  80102c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801033:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  80103a:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80103e:	79 13                	jns    801053 <ltostr+0x2d>
	{
		neg = 1;
  801040:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801047:	8b 45 0c             	mov    0xc(%ebp),%eax
  80104a:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  80104d:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801050:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801053:	8b 45 08             	mov    0x8(%ebp),%eax
  801056:	b9 0a 00 00 00       	mov    $0xa,%ecx
  80105b:	99                   	cltd   
  80105c:	f7 f9                	idiv   %ecx
  80105e:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801061:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801064:	8d 50 01             	lea    0x1(%eax),%edx
  801067:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80106a:	89 c2                	mov    %eax,%edx
  80106c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80106f:	01 d0                	add    %edx,%eax
  801071:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801074:	83 c2 30             	add    $0x30,%edx
  801077:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801079:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80107c:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801081:	f7 e9                	imul   %ecx
  801083:	c1 fa 02             	sar    $0x2,%edx
  801086:	89 c8                	mov    %ecx,%eax
  801088:	c1 f8 1f             	sar    $0x1f,%eax
  80108b:	29 c2                	sub    %eax,%edx
  80108d:	89 d0                	mov    %edx,%eax
  80108f:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801092:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801096:	75 bb                	jne    801053 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801098:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  80109f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010a2:	48                   	dec    %eax
  8010a3:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  8010a6:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8010aa:	74 3d                	je     8010e9 <ltostr+0xc3>
		start = 1 ;
  8010ac:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8010b3:	eb 34                	jmp    8010e9 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8010b5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010b8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010bb:	01 d0                	add    %edx,%eax
  8010bd:	8a 00                	mov    (%eax),%al
  8010bf:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8010c2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010c5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010c8:	01 c2                	add    %eax,%edx
  8010ca:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8010cd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010d0:	01 c8                	add    %ecx,%eax
  8010d2:	8a 00                	mov    (%eax),%al
  8010d4:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  8010d6:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8010d9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010dc:	01 c2                	add    %eax,%edx
  8010de:	8a 45 eb             	mov    -0x15(%ebp),%al
  8010e1:	88 02                	mov    %al,(%edx)
		start++ ;
  8010e3:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8010e6:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8010e9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8010ec:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8010ef:	7c c4                	jl     8010b5 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  8010f1:	8b 55 f8             	mov    -0x8(%ebp),%edx
  8010f4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010f7:	01 d0                	add    %edx,%eax
  8010f9:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  8010fc:	90                   	nop
  8010fd:	c9                   	leave  
  8010fe:	c3                   	ret    

008010ff <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  8010ff:	55                   	push   %ebp
  801100:	89 e5                	mov    %esp,%ebp
  801102:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801105:	ff 75 08             	pushl  0x8(%ebp)
  801108:	e8 c4 f9 ff ff       	call   800ad1 <strlen>
  80110d:	83 c4 04             	add    $0x4,%esp
  801110:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801113:	ff 75 0c             	pushl  0xc(%ebp)
  801116:	e8 b6 f9 ff ff       	call   800ad1 <strlen>
  80111b:	83 c4 04             	add    $0x4,%esp
  80111e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801121:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801128:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80112f:	eb 17                	jmp    801148 <strcconcat+0x49>
		final[s] = str1[s] ;
  801131:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801134:	8b 45 10             	mov    0x10(%ebp),%eax
  801137:	01 c2                	add    %eax,%edx
  801139:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80113c:	8b 45 08             	mov    0x8(%ebp),%eax
  80113f:	01 c8                	add    %ecx,%eax
  801141:	8a 00                	mov    (%eax),%al
  801143:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801145:	ff 45 fc             	incl   -0x4(%ebp)
  801148:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80114b:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80114e:	7c e1                	jl     801131 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801150:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801157:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  80115e:	eb 1f                	jmp    80117f <strcconcat+0x80>
		final[s++] = str2[i] ;
  801160:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801163:	8d 50 01             	lea    0x1(%eax),%edx
  801166:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801169:	89 c2                	mov    %eax,%edx
  80116b:	8b 45 10             	mov    0x10(%ebp),%eax
  80116e:	01 c2                	add    %eax,%edx
  801170:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801173:	8b 45 0c             	mov    0xc(%ebp),%eax
  801176:	01 c8                	add    %ecx,%eax
  801178:	8a 00                	mov    (%eax),%al
  80117a:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  80117c:	ff 45 f8             	incl   -0x8(%ebp)
  80117f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801182:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801185:	7c d9                	jl     801160 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801187:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80118a:	8b 45 10             	mov    0x10(%ebp),%eax
  80118d:	01 d0                	add    %edx,%eax
  80118f:	c6 00 00             	movb   $0x0,(%eax)
}
  801192:	90                   	nop
  801193:	c9                   	leave  
  801194:	c3                   	ret    

00801195 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801195:	55                   	push   %ebp
  801196:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801198:	8b 45 14             	mov    0x14(%ebp),%eax
  80119b:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  8011a1:	8b 45 14             	mov    0x14(%ebp),%eax
  8011a4:	8b 00                	mov    (%eax),%eax
  8011a6:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8011ad:	8b 45 10             	mov    0x10(%ebp),%eax
  8011b0:	01 d0                	add    %edx,%eax
  8011b2:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8011b8:	eb 0c                	jmp    8011c6 <strsplit+0x31>
			*string++ = 0;
  8011ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8011bd:	8d 50 01             	lea    0x1(%eax),%edx
  8011c0:	89 55 08             	mov    %edx,0x8(%ebp)
  8011c3:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8011c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8011c9:	8a 00                	mov    (%eax),%al
  8011cb:	84 c0                	test   %al,%al
  8011cd:	74 18                	je     8011e7 <strsplit+0x52>
  8011cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8011d2:	8a 00                	mov    (%eax),%al
  8011d4:	0f be c0             	movsbl %al,%eax
  8011d7:	50                   	push   %eax
  8011d8:	ff 75 0c             	pushl  0xc(%ebp)
  8011db:	e8 83 fa ff ff       	call   800c63 <strchr>
  8011e0:	83 c4 08             	add    $0x8,%esp
  8011e3:	85 c0                	test   %eax,%eax
  8011e5:	75 d3                	jne    8011ba <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  8011e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ea:	8a 00                	mov    (%eax),%al
  8011ec:	84 c0                	test   %al,%al
  8011ee:	74 5a                	je     80124a <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  8011f0:	8b 45 14             	mov    0x14(%ebp),%eax
  8011f3:	8b 00                	mov    (%eax),%eax
  8011f5:	83 f8 0f             	cmp    $0xf,%eax
  8011f8:	75 07                	jne    801201 <strsplit+0x6c>
		{
			return 0;
  8011fa:	b8 00 00 00 00       	mov    $0x0,%eax
  8011ff:	eb 66                	jmp    801267 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801201:	8b 45 14             	mov    0x14(%ebp),%eax
  801204:	8b 00                	mov    (%eax),%eax
  801206:	8d 48 01             	lea    0x1(%eax),%ecx
  801209:	8b 55 14             	mov    0x14(%ebp),%edx
  80120c:	89 0a                	mov    %ecx,(%edx)
  80120e:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801215:	8b 45 10             	mov    0x10(%ebp),%eax
  801218:	01 c2                	add    %eax,%edx
  80121a:	8b 45 08             	mov    0x8(%ebp),%eax
  80121d:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  80121f:	eb 03                	jmp    801224 <strsplit+0x8f>
			string++;
  801221:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801224:	8b 45 08             	mov    0x8(%ebp),%eax
  801227:	8a 00                	mov    (%eax),%al
  801229:	84 c0                	test   %al,%al
  80122b:	74 8b                	je     8011b8 <strsplit+0x23>
  80122d:	8b 45 08             	mov    0x8(%ebp),%eax
  801230:	8a 00                	mov    (%eax),%al
  801232:	0f be c0             	movsbl %al,%eax
  801235:	50                   	push   %eax
  801236:	ff 75 0c             	pushl  0xc(%ebp)
  801239:	e8 25 fa ff ff       	call   800c63 <strchr>
  80123e:	83 c4 08             	add    $0x8,%esp
  801241:	85 c0                	test   %eax,%eax
  801243:	74 dc                	je     801221 <strsplit+0x8c>
			string++;
	}
  801245:	e9 6e ff ff ff       	jmp    8011b8 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  80124a:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  80124b:	8b 45 14             	mov    0x14(%ebp),%eax
  80124e:	8b 00                	mov    (%eax),%eax
  801250:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801257:	8b 45 10             	mov    0x10(%ebp),%eax
  80125a:	01 d0                	add    %edx,%eax
  80125c:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801262:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801267:	c9                   	leave  
  801268:	c3                   	ret    

00801269 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801269:	55                   	push   %ebp
  80126a:	89 e5                	mov    %esp,%ebp
  80126c:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  80126f:	8b 45 08             	mov    0x8(%ebp),%eax
  801272:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801275:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80127c:	eb 4a                	jmp    8012c8 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  80127e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801281:	8b 45 08             	mov    0x8(%ebp),%eax
  801284:	01 c2                	add    %eax,%edx
  801286:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801289:	8b 45 0c             	mov    0xc(%ebp),%eax
  80128c:	01 c8                	add    %ecx,%eax
  80128e:	8a 00                	mov    (%eax),%al
  801290:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801292:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801295:	8b 45 0c             	mov    0xc(%ebp),%eax
  801298:	01 d0                	add    %edx,%eax
  80129a:	8a 00                	mov    (%eax),%al
  80129c:	3c 40                	cmp    $0x40,%al
  80129e:	7e 25                	jle    8012c5 <str2lower+0x5c>
  8012a0:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8012a3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012a6:	01 d0                	add    %edx,%eax
  8012a8:	8a 00                	mov    (%eax),%al
  8012aa:	3c 5a                	cmp    $0x5a,%al
  8012ac:	7f 17                	jg     8012c5 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8012ae:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8012b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8012b4:	01 d0                	add    %edx,%eax
  8012b6:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8012b9:	8b 55 08             	mov    0x8(%ebp),%edx
  8012bc:	01 ca                	add    %ecx,%edx
  8012be:	8a 12                	mov    (%edx),%dl
  8012c0:	83 c2 20             	add    $0x20,%edx
  8012c3:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8012c5:	ff 45 fc             	incl   -0x4(%ebp)
  8012c8:	ff 75 0c             	pushl  0xc(%ebp)
  8012cb:	e8 01 f8 ff ff       	call   800ad1 <strlen>
  8012d0:	83 c4 04             	add    $0x4,%esp
  8012d3:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8012d6:	7f a6                	jg     80127e <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  8012d8:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8012db:	c9                   	leave  
  8012dc:	c3                   	ret    

008012dd <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8012dd:	55                   	push   %ebp
  8012de:	89 e5                	mov    %esp,%ebp
  8012e0:	57                   	push   %edi
  8012e1:	56                   	push   %esi
  8012e2:	53                   	push   %ebx
  8012e3:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8012e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8012e9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8012ec:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8012ef:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8012f2:	8b 7d 18             	mov    0x18(%ebp),%edi
  8012f5:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8012f8:	cd 30                	int    $0x30
  8012fa:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8012fd:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801300:	83 c4 10             	add    $0x10,%esp
  801303:	5b                   	pop    %ebx
  801304:	5e                   	pop    %esi
  801305:	5f                   	pop    %edi
  801306:	5d                   	pop    %ebp
  801307:	c3                   	ret    

00801308 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801308:	55                   	push   %ebp
  801309:	89 e5                	mov    %esp,%ebp
  80130b:	83 ec 04             	sub    $0x4,%esp
  80130e:	8b 45 10             	mov    0x10(%ebp),%eax
  801311:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801314:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801317:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80131b:	8b 45 08             	mov    0x8(%ebp),%eax
  80131e:	6a 00                	push   $0x0
  801320:	51                   	push   %ecx
  801321:	52                   	push   %edx
  801322:	ff 75 0c             	pushl  0xc(%ebp)
  801325:	50                   	push   %eax
  801326:	6a 00                	push   $0x0
  801328:	e8 b0 ff ff ff       	call   8012dd <syscall>
  80132d:	83 c4 18             	add    $0x18,%esp
}
  801330:	90                   	nop
  801331:	c9                   	leave  
  801332:	c3                   	ret    

00801333 <sys_cgetc>:

int
sys_cgetc(void)
{
  801333:	55                   	push   %ebp
  801334:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801336:	6a 00                	push   $0x0
  801338:	6a 00                	push   $0x0
  80133a:	6a 00                	push   $0x0
  80133c:	6a 00                	push   $0x0
  80133e:	6a 00                	push   $0x0
  801340:	6a 02                	push   $0x2
  801342:	e8 96 ff ff ff       	call   8012dd <syscall>
  801347:	83 c4 18             	add    $0x18,%esp
}
  80134a:	c9                   	leave  
  80134b:	c3                   	ret    

0080134c <sys_lock_cons>:

void sys_lock_cons(void)
{
  80134c:	55                   	push   %ebp
  80134d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  80134f:	6a 00                	push   $0x0
  801351:	6a 00                	push   $0x0
  801353:	6a 00                	push   $0x0
  801355:	6a 00                	push   $0x0
  801357:	6a 00                	push   $0x0
  801359:	6a 03                	push   $0x3
  80135b:	e8 7d ff ff ff       	call   8012dd <syscall>
  801360:	83 c4 18             	add    $0x18,%esp
}
  801363:	90                   	nop
  801364:	c9                   	leave  
  801365:	c3                   	ret    

00801366 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801366:	55                   	push   %ebp
  801367:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801369:	6a 00                	push   $0x0
  80136b:	6a 00                	push   $0x0
  80136d:	6a 00                	push   $0x0
  80136f:	6a 00                	push   $0x0
  801371:	6a 00                	push   $0x0
  801373:	6a 04                	push   $0x4
  801375:	e8 63 ff ff ff       	call   8012dd <syscall>
  80137a:	83 c4 18             	add    $0x18,%esp
}
  80137d:	90                   	nop
  80137e:	c9                   	leave  
  80137f:	c3                   	ret    

00801380 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801380:	55                   	push   %ebp
  801381:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801383:	8b 55 0c             	mov    0xc(%ebp),%edx
  801386:	8b 45 08             	mov    0x8(%ebp),%eax
  801389:	6a 00                	push   $0x0
  80138b:	6a 00                	push   $0x0
  80138d:	6a 00                	push   $0x0
  80138f:	52                   	push   %edx
  801390:	50                   	push   %eax
  801391:	6a 08                	push   $0x8
  801393:	e8 45 ff ff ff       	call   8012dd <syscall>
  801398:	83 c4 18             	add    $0x18,%esp
}
  80139b:	c9                   	leave  
  80139c:	c3                   	ret    

0080139d <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  80139d:	55                   	push   %ebp
  80139e:	89 e5                	mov    %esp,%ebp
  8013a0:	56                   	push   %esi
  8013a1:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8013a2:	8b 75 18             	mov    0x18(%ebp),%esi
  8013a5:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8013a8:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8013ab:	8b 55 0c             	mov    0xc(%ebp),%edx
  8013ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8013b1:	56                   	push   %esi
  8013b2:	53                   	push   %ebx
  8013b3:	51                   	push   %ecx
  8013b4:	52                   	push   %edx
  8013b5:	50                   	push   %eax
  8013b6:	6a 09                	push   $0x9
  8013b8:	e8 20 ff ff ff       	call   8012dd <syscall>
  8013bd:	83 c4 18             	add    $0x18,%esp
}
  8013c0:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8013c3:	5b                   	pop    %ebx
  8013c4:	5e                   	pop    %esi
  8013c5:	5d                   	pop    %ebp
  8013c6:	c3                   	ret    

008013c7 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8013c7:	55                   	push   %ebp
  8013c8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8013ca:	6a 00                	push   $0x0
  8013cc:	6a 00                	push   $0x0
  8013ce:	6a 00                	push   $0x0
  8013d0:	6a 00                	push   $0x0
  8013d2:	ff 75 08             	pushl  0x8(%ebp)
  8013d5:	6a 0a                	push   $0xa
  8013d7:	e8 01 ff ff ff       	call   8012dd <syscall>
  8013dc:	83 c4 18             	add    $0x18,%esp
}
  8013df:	c9                   	leave  
  8013e0:	c3                   	ret    

008013e1 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8013e1:	55                   	push   %ebp
  8013e2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8013e4:	6a 00                	push   $0x0
  8013e6:	6a 00                	push   $0x0
  8013e8:	6a 00                	push   $0x0
  8013ea:	ff 75 0c             	pushl  0xc(%ebp)
  8013ed:	ff 75 08             	pushl  0x8(%ebp)
  8013f0:	6a 0b                	push   $0xb
  8013f2:	e8 e6 fe ff ff       	call   8012dd <syscall>
  8013f7:	83 c4 18             	add    $0x18,%esp
}
  8013fa:	c9                   	leave  
  8013fb:	c3                   	ret    

008013fc <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8013fc:	55                   	push   %ebp
  8013fd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8013ff:	6a 00                	push   $0x0
  801401:	6a 00                	push   $0x0
  801403:	6a 00                	push   $0x0
  801405:	6a 00                	push   $0x0
  801407:	6a 00                	push   $0x0
  801409:	6a 0c                	push   $0xc
  80140b:	e8 cd fe ff ff       	call   8012dd <syscall>
  801410:	83 c4 18             	add    $0x18,%esp
}
  801413:	c9                   	leave  
  801414:	c3                   	ret    

00801415 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801415:	55                   	push   %ebp
  801416:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801418:	6a 00                	push   $0x0
  80141a:	6a 00                	push   $0x0
  80141c:	6a 00                	push   $0x0
  80141e:	6a 00                	push   $0x0
  801420:	6a 00                	push   $0x0
  801422:	6a 0d                	push   $0xd
  801424:	e8 b4 fe ff ff       	call   8012dd <syscall>
  801429:	83 c4 18             	add    $0x18,%esp
}
  80142c:	c9                   	leave  
  80142d:	c3                   	ret    

0080142e <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  80142e:	55                   	push   %ebp
  80142f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801431:	6a 00                	push   $0x0
  801433:	6a 00                	push   $0x0
  801435:	6a 00                	push   $0x0
  801437:	6a 00                	push   $0x0
  801439:	6a 00                	push   $0x0
  80143b:	6a 0e                	push   $0xe
  80143d:	e8 9b fe ff ff       	call   8012dd <syscall>
  801442:	83 c4 18             	add    $0x18,%esp
}
  801445:	c9                   	leave  
  801446:	c3                   	ret    

00801447 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801447:	55                   	push   %ebp
  801448:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  80144a:	6a 00                	push   $0x0
  80144c:	6a 00                	push   $0x0
  80144e:	6a 00                	push   $0x0
  801450:	6a 00                	push   $0x0
  801452:	6a 00                	push   $0x0
  801454:	6a 0f                	push   $0xf
  801456:	e8 82 fe ff ff       	call   8012dd <syscall>
  80145b:	83 c4 18             	add    $0x18,%esp
}
  80145e:	c9                   	leave  
  80145f:	c3                   	ret    

00801460 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801460:	55                   	push   %ebp
  801461:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801463:	6a 00                	push   $0x0
  801465:	6a 00                	push   $0x0
  801467:	6a 00                	push   $0x0
  801469:	6a 00                	push   $0x0
  80146b:	ff 75 08             	pushl  0x8(%ebp)
  80146e:	6a 10                	push   $0x10
  801470:	e8 68 fe ff ff       	call   8012dd <syscall>
  801475:	83 c4 18             	add    $0x18,%esp
}
  801478:	c9                   	leave  
  801479:	c3                   	ret    

0080147a <sys_scarce_memory>:

void sys_scarce_memory()
{
  80147a:	55                   	push   %ebp
  80147b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  80147d:	6a 00                	push   $0x0
  80147f:	6a 00                	push   $0x0
  801481:	6a 00                	push   $0x0
  801483:	6a 00                	push   $0x0
  801485:	6a 00                	push   $0x0
  801487:	6a 11                	push   $0x11
  801489:	e8 4f fe ff ff       	call   8012dd <syscall>
  80148e:	83 c4 18             	add    $0x18,%esp
}
  801491:	90                   	nop
  801492:	c9                   	leave  
  801493:	c3                   	ret    

00801494 <sys_cputc>:

void
sys_cputc(const char c)
{
  801494:	55                   	push   %ebp
  801495:	89 e5                	mov    %esp,%ebp
  801497:	83 ec 04             	sub    $0x4,%esp
  80149a:	8b 45 08             	mov    0x8(%ebp),%eax
  80149d:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8014a0:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8014a4:	6a 00                	push   $0x0
  8014a6:	6a 00                	push   $0x0
  8014a8:	6a 00                	push   $0x0
  8014aa:	6a 00                	push   $0x0
  8014ac:	50                   	push   %eax
  8014ad:	6a 01                	push   $0x1
  8014af:	e8 29 fe ff ff       	call   8012dd <syscall>
  8014b4:	83 c4 18             	add    $0x18,%esp
}
  8014b7:	90                   	nop
  8014b8:	c9                   	leave  
  8014b9:	c3                   	ret    

008014ba <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8014ba:	55                   	push   %ebp
  8014bb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8014bd:	6a 00                	push   $0x0
  8014bf:	6a 00                	push   $0x0
  8014c1:	6a 00                	push   $0x0
  8014c3:	6a 00                	push   $0x0
  8014c5:	6a 00                	push   $0x0
  8014c7:	6a 14                	push   $0x14
  8014c9:	e8 0f fe ff ff       	call   8012dd <syscall>
  8014ce:	83 c4 18             	add    $0x18,%esp
}
  8014d1:	90                   	nop
  8014d2:	c9                   	leave  
  8014d3:	c3                   	ret    

008014d4 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8014d4:	55                   	push   %ebp
  8014d5:	89 e5                	mov    %esp,%ebp
  8014d7:	83 ec 04             	sub    $0x4,%esp
  8014da:	8b 45 10             	mov    0x10(%ebp),%eax
  8014dd:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8014e0:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8014e3:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8014e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8014ea:	6a 00                	push   $0x0
  8014ec:	51                   	push   %ecx
  8014ed:	52                   	push   %edx
  8014ee:	ff 75 0c             	pushl  0xc(%ebp)
  8014f1:	50                   	push   %eax
  8014f2:	6a 15                	push   $0x15
  8014f4:	e8 e4 fd ff ff       	call   8012dd <syscall>
  8014f9:	83 c4 18             	add    $0x18,%esp
}
  8014fc:	c9                   	leave  
  8014fd:	c3                   	ret    

008014fe <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8014fe:	55                   	push   %ebp
  8014ff:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801501:	8b 55 10             	mov    0x10(%ebp),%edx
  801504:	8b 45 0c             	mov    0xc(%ebp),%eax
  801507:	6a 00                	push   $0x0
  801509:	6a 00                	push   $0x0
  80150b:	52                   	push   %edx
  80150c:	50                   	push   %eax
  80150d:	ff 75 08             	pushl  0x8(%ebp)
  801510:	6a 16                	push   $0x16
  801512:	e8 c6 fd ff ff       	call   8012dd <syscall>
  801517:	83 c4 18             	add    $0x18,%esp
}
  80151a:	c9                   	leave  
  80151b:	c3                   	ret    

0080151c <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  80151c:	55                   	push   %ebp
  80151d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80151f:	8b 55 0c             	mov    0xc(%ebp),%edx
  801522:	8b 45 08             	mov    0x8(%ebp),%eax
  801525:	6a 00                	push   $0x0
  801527:	6a 00                	push   $0x0
  801529:	6a 00                	push   $0x0
  80152b:	52                   	push   %edx
  80152c:	50                   	push   %eax
  80152d:	6a 17                	push   $0x17
  80152f:	e8 a9 fd ff ff       	call   8012dd <syscall>
  801534:	83 c4 18             	add    $0x18,%esp
}
  801537:	c9                   	leave  
  801538:	c3                   	ret    

00801539 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801539:	55                   	push   %ebp
  80153a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80153c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80153f:	8b 45 08             	mov    0x8(%ebp),%eax
  801542:	6a 00                	push   $0x0
  801544:	6a 00                	push   $0x0
  801546:	6a 00                	push   $0x0
  801548:	52                   	push   %edx
  801549:	50                   	push   %eax
  80154a:	6a 18                	push   $0x18
  80154c:	e8 8c fd ff ff       	call   8012dd <syscall>
  801551:	83 c4 18             	add    $0x18,%esp
}
  801554:	c9                   	leave  
  801555:	c3                   	ret    

00801556 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801556:	55                   	push   %ebp
  801557:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801559:	8b 45 08             	mov    0x8(%ebp),%eax
  80155c:	6a 00                	push   $0x0
  80155e:	ff 75 14             	pushl  0x14(%ebp)
  801561:	ff 75 10             	pushl  0x10(%ebp)
  801564:	ff 75 0c             	pushl  0xc(%ebp)
  801567:	50                   	push   %eax
  801568:	6a 19                	push   $0x19
  80156a:	e8 6e fd ff ff       	call   8012dd <syscall>
  80156f:	83 c4 18             	add    $0x18,%esp
}
  801572:	c9                   	leave  
  801573:	c3                   	ret    

00801574 <sys_run_env>:

void sys_run_env(int32 envId)
{
  801574:	55                   	push   %ebp
  801575:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801577:	8b 45 08             	mov    0x8(%ebp),%eax
  80157a:	6a 00                	push   $0x0
  80157c:	6a 00                	push   $0x0
  80157e:	6a 00                	push   $0x0
  801580:	6a 00                	push   $0x0
  801582:	50                   	push   %eax
  801583:	6a 1a                	push   $0x1a
  801585:	e8 53 fd ff ff       	call   8012dd <syscall>
  80158a:	83 c4 18             	add    $0x18,%esp
}
  80158d:	90                   	nop
  80158e:	c9                   	leave  
  80158f:	c3                   	ret    

00801590 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801590:	55                   	push   %ebp
  801591:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801593:	8b 45 08             	mov    0x8(%ebp),%eax
  801596:	6a 00                	push   $0x0
  801598:	6a 00                	push   $0x0
  80159a:	6a 00                	push   $0x0
  80159c:	6a 00                	push   $0x0
  80159e:	50                   	push   %eax
  80159f:	6a 1b                	push   $0x1b
  8015a1:	e8 37 fd ff ff       	call   8012dd <syscall>
  8015a6:	83 c4 18             	add    $0x18,%esp
}
  8015a9:	c9                   	leave  
  8015aa:	c3                   	ret    

008015ab <sys_getenvid>:

int32 sys_getenvid(void)
{
  8015ab:	55                   	push   %ebp
  8015ac:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8015ae:	6a 00                	push   $0x0
  8015b0:	6a 00                	push   $0x0
  8015b2:	6a 00                	push   $0x0
  8015b4:	6a 00                	push   $0x0
  8015b6:	6a 00                	push   $0x0
  8015b8:	6a 05                	push   $0x5
  8015ba:	e8 1e fd ff ff       	call   8012dd <syscall>
  8015bf:	83 c4 18             	add    $0x18,%esp
}
  8015c2:	c9                   	leave  
  8015c3:	c3                   	ret    

008015c4 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8015c4:	55                   	push   %ebp
  8015c5:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8015c7:	6a 00                	push   $0x0
  8015c9:	6a 00                	push   $0x0
  8015cb:	6a 00                	push   $0x0
  8015cd:	6a 00                	push   $0x0
  8015cf:	6a 00                	push   $0x0
  8015d1:	6a 06                	push   $0x6
  8015d3:	e8 05 fd ff ff       	call   8012dd <syscall>
  8015d8:	83 c4 18             	add    $0x18,%esp
}
  8015db:	c9                   	leave  
  8015dc:	c3                   	ret    

008015dd <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8015dd:	55                   	push   %ebp
  8015de:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8015e0:	6a 00                	push   $0x0
  8015e2:	6a 00                	push   $0x0
  8015e4:	6a 00                	push   $0x0
  8015e6:	6a 00                	push   $0x0
  8015e8:	6a 00                	push   $0x0
  8015ea:	6a 07                	push   $0x7
  8015ec:	e8 ec fc ff ff       	call   8012dd <syscall>
  8015f1:	83 c4 18             	add    $0x18,%esp
}
  8015f4:	c9                   	leave  
  8015f5:	c3                   	ret    

008015f6 <sys_exit_env>:


void sys_exit_env(void)
{
  8015f6:	55                   	push   %ebp
  8015f7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8015f9:	6a 00                	push   $0x0
  8015fb:	6a 00                	push   $0x0
  8015fd:	6a 00                	push   $0x0
  8015ff:	6a 00                	push   $0x0
  801601:	6a 00                	push   $0x0
  801603:	6a 1c                	push   $0x1c
  801605:	e8 d3 fc ff ff       	call   8012dd <syscall>
  80160a:	83 c4 18             	add    $0x18,%esp
}
  80160d:	90                   	nop
  80160e:	c9                   	leave  
  80160f:	c3                   	ret    

00801610 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  801610:	55                   	push   %ebp
  801611:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801613:	6a 00                	push   $0x0
  801615:	6a 00                	push   $0x0
  801617:	ff 75 10             	pushl  0x10(%ebp)
  80161a:	ff 75 0c             	pushl  0xc(%ebp)
  80161d:	ff 75 08             	pushl  0x8(%ebp)
  801620:	6a 13                	push   $0x13
  801622:	e8 b6 fc ff ff       	call   8012dd <syscall>
  801627:	83 c4 18             	add    $0x18,%esp
	return ;
  80162a:	90                   	nop
}
  80162b:	c9                   	leave  
  80162c:	c3                   	ret    

0080162d <sys_rcr2>:
uint32 sys_rcr2()
{
  80162d:	55                   	push   %ebp
  80162e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801630:	6a 00                	push   $0x0
  801632:	6a 00                	push   $0x0
  801634:	6a 00                	push   $0x0
  801636:	6a 00                	push   $0x0
  801638:	6a 00                	push   $0x0
  80163a:	6a 1e                	push   $0x1e
  80163c:	e8 9c fc ff ff       	call   8012dd <syscall>
  801641:	83 c4 18             	add    $0x18,%esp
}
  801644:	c9                   	leave  
  801645:	c3                   	ret    

00801646 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801646:	55                   	push   %ebp
  801647:	89 e5                	mov    %esp,%ebp
  801649:	83 ec 04             	sub    $0x4,%esp
  80164c:	8b 45 08             	mov    0x8(%ebp),%eax
  80164f:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801652:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801656:	6a 00                	push   $0x0
  801658:	6a 00                	push   $0x0
  80165a:	6a 00                	push   $0x0
  80165c:	6a 00                	push   $0x0
  80165e:	50                   	push   %eax
  80165f:	6a 1f                	push   $0x1f
  801661:	e8 77 fc ff ff       	call   8012dd <syscall>
  801666:	83 c4 18             	add    $0x18,%esp
	return ;
  801669:	90                   	nop
}
  80166a:	c9                   	leave  
  80166b:	c3                   	ret    

0080166c <rsttst>:
void rsttst()
{
  80166c:	55                   	push   %ebp
  80166d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  80166f:	6a 00                	push   $0x0
  801671:	6a 00                	push   $0x0
  801673:	6a 00                	push   $0x0
  801675:	6a 00                	push   $0x0
  801677:	6a 00                	push   $0x0
  801679:	6a 21                	push   $0x21
  80167b:	e8 5d fc ff ff       	call   8012dd <syscall>
  801680:	83 c4 18             	add    $0x18,%esp
	return ;
  801683:	90                   	nop
}
  801684:	c9                   	leave  
  801685:	c3                   	ret    

00801686 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801686:	55                   	push   %ebp
  801687:	89 e5                	mov    %esp,%ebp
  801689:	83 ec 04             	sub    $0x4,%esp
  80168c:	8b 45 14             	mov    0x14(%ebp),%eax
  80168f:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801692:	8b 55 18             	mov    0x18(%ebp),%edx
  801695:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801699:	52                   	push   %edx
  80169a:	50                   	push   %eax
  80169b:	ff 75 10             	pushl  0x10(%ebp)
  80169e:	ff 75 0c             	pushl  0xc(%ebp)
  8016a1:	ff 75 08             	pushl  0x8(%ebp)
  8016a4:	6a 20                	push   $0x20
  8016a6:	e8 32 fc ff ff       	call   8012dd <syscall>
  8016ab:	83 c4 18             	add    $0x18,%esp
	return ;
  8016ae:	90                   	nop
}
  8016af:	c9                   	leave  
  8016b0:	c3                   	ret    

008016b1 <chktst>:
void chktst(uint32 n)
{
  8016b1:	55                   	push   %ebp
  8016b2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8016b4:	6a 00                	push   $0x0
  8016b6:	6a 00                	push   $0x0
  8016b8:	6a 00                	push   $0x0
  8016ba:	6a 00                	push   $0x0
  8016bc:	ff 75 08             	pushl  0x8(%ebp)
  8016bf:	6a 22                	push   $0x22
  8016c1:	e8 17 fc ff ff       	call   8012dd <syscall>
  8016c6:	83 c4 18             	add    $0x18,%esp
	return ;
  8016c9:	90                   	nop
}
  8016ca:	c9                   	leave  
  8016cb:	c3                   	ret    

008016cc <inctst>:

void inctst()
{
  8016cc:	55                   	push   %ebp
  8016cd:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  8016cf:	6a 00                	push   $0x0
  8016d1:	6a 00                	push   $0x0
  8016d3:	6a 00                	push   $0x0
  8016d5:	6a 00                	push   $0x0
  8016d7:	6a 00                	push   $0x0
  8016d9:	6a 23                	push   $0x23
  8016db:	e8 fd fb ff ff       	call   8012dd <syscall>
  8016e0:	83 c4 18             	add    $0x18,%esp
	return ;
  8016e3:	90                   	nop
}
  8016e4:	c9                   	leave  
  8016e5:	c3                   	ret    

008016e6 <gettst>:
uint32 gettst()
{
  8016e6:	55                   	push   %ebp
  8016e7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  8016e9:	6a 00                	push   $0x0
  8016eb:	6a 00                	push   $0x0
  8016ed:	6a 00                	push   $0x0
  8016ef:	6a 00                	push   $0x0
  8016f1:	6a 00                	push   $0x0
  8016f3:	6a 24                	push   $0x24
  8016f5:	e8 e3 fb ff ff       	call   8012dd <syscall>
  8016fa:	83 c4 18             	add    $0x18,%esp
}
  8016fd:	c9                   	leave  
  8016fe:	c3                   	ret    

008016ff <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  8016ff:	55                   	push   %ebp
  801700:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801702:	6a 00                	push   $0x0
  801704:	6a 00                	push   $0x0
  801706:	6a 00                	push   $0x0
  801708:	6a 00                	push   $0x0
  80170a:	6a 00                	push   $0x0
  80170c:	6a 25                	push   $0x25
  80170e:	e8 ca fb ff ff       	call   8012dd <syscall>
  801713:	83 c4 18             	add    $0x18,%esp
  801716:	a3 48 30 80 00       	mov    %eax,0x803048
	return uheapPlaceStrategy ;
  80171b:	a1 48 30 80 00       	mov    0x803048,%eax
}
  801720:	c9                   	leave  
  801721:	c3                   	ret    

00801722 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801722:	55                   	push   %ebp
  801723:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801725:	8b 45 08             	mov    0x8(%ebp),%eax
  801728:	a3 48 30 80 00       	mov    %eax,0x803048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  80172d:	6a 00                	push   $0x0
  80172f:	6a 00                	push   $0x0
  801731:	6a 00                	push   $0x0
  801733:	6a 00                	push   $0x0
  801735:	ff 75 08             	pushl  0x8(%ebp)
  801738:	6a 26                	push   $0x26
  80173a:	e8 9e fb ff ff       	call   8012dd <syscall>
  80173f:	83 c4 18             	add    $0x18,%esp
	return ;
  801742:	90                   	nop
}
  801743:	c9                   	leave  
  801744:	c3                   	ret    

00801745 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801745:	55                   	push   %ebp
  801746:	89 e5                	mov    %esp,%ebp
  801748:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801749:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80174c:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80174f:	8b 55 0c             	mov    0xc(%ebp),%edx
  801752:	8b 45 08             	mov    0x8(%ebp),%eax
  801755:	6a 00                	push   $0x0
  801757:	53                   	push   %ebx
  801758:	51                   	push   %ecx
  801759:	52                   	push   %edx
  80175a:	50                   	push   %eax
  80175b:	6a 27                	push   $0x27
  80175d:	e8 7b fb ff ff       	call   8012dd <syscall>
  801762:	83 c4 18             	add    $0x18,%esp
}
  801765:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801768:	c9                   	leave  
  801769:	c3                   	ret    

0080176a <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  80176a:	55                   	push   %ebp
  80176b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  80176d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801770:	8b 45 08             	mov    0x8(%ebp),%eax
  801773:	6a 00                	push   $0x0
  801775:	6a 00                	push   $0x0
  801777:	6a 00                	push   $0x0
  801779:	52                   	push   %edx
  80177a:	50                   	push   %eax
  80177b:	6a 28                	push   $0x28
  80177d:	e8 5b fb ff ff       	call   8012dd <syscall>
  801782:	83 c4 18             	add    $0x18,%esp
}
  801785:	c9                   	leave  
  801786:	c3                   	ret    

00801787 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801787:	55                   	push   %ebp
  801788:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  80178a:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80178d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801790:	8b 45 08             	mov    0x8(%ebp),%eax
  801793:	6a 00                	push   $0x0
  801795:	51                   	push   %ecx
  801796:	ff 75 10             	pushl  0x10(%ebp)
  801799:	52                   	push   %edx
  80179a:	50                   	push   %eax
  80179b:	6a 29                	push   $0x29
  80179d:	e8 3b fb ff ff       	call   8012dd <syscall>
  8017a2:	83 c4 18             	add    $0x18,%esp
}
  8017a5:	c9                   	leave  
  8017a6:	c3                   	ret    

008017a7 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8017a7:	55                   	push   %ebp
  8017a8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8017aa:	6a 00                	push   $0x0
  8017ac:	6a 00                	push   $0x0
  8017ae:	ff 75 10             	pushl  0x10(%ebp)
  8017b1:	ff 75 0c             	pushl  0xc(%ebp)
  8017b4:	ff 75 08             	pushl  0x8(%ebp)
  8017b7:	6a 12                	push   $0x12
  8017b9:	e8 1f fb ff ff       	call   8012dd <syscall>
  8017be:	83 c4 18             	add    $0x18,%esp
	return ;
  8017c1:	90                   	nop
}
  8017c2:	c9                   	leave  
  8017c3:	c3                   	ret    

008017c4 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  8017c4:	55                   	push   %ebp
  8017c5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  8017c7:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8017cd:	6a 00                	push   $0x0
  8017cf:	6a 00                	push   $0x0
  8017d1:	6a 00                	push   $0x0
  8017d3:	52                   	push   %edx
  8017d4:	50                   	push   %eax
  8017d5:	6a 2a                	push   $0x2a
  8017d7:	e8 01 fb ff ff       	call   8012dd <syscall>
  8017dc:	83 c4 18             	add    $0x18,%esp
	return;
  8017df:	90                   	nop
}
  8017e0:	c9                   	leave  
  8017e1:	c3                   	ret    

008017e2 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  8017e2:	55                   	push   %ebp
  8017e3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  8017e5:	6a 00                	push   $0x0
  8017e7:	6a 00                	push   $0x0
  8017e9:	6a 00                	push   $0x0
  8017eb:	6a 00                	push   $0x0
  8017ed:	6a 00                	push   $0x0
  8017ef:	6a 2b                	push   $0x2b
  8017f1:	e8 e7 fa ff ff       	call   8012dd <syscall>
  8017f6:	83 c4 18             	add    $0x18,%esp
}
  8017f9:	c9                   	leave  
  8017fa:	c3                   	ret    

008017fb <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  8017fb:	55                   	push   %ebp
  8017fc:	89 e5                	mov    %esp,%ebp
  8017fe:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801801:	83 ec 04             	sub    $0x4,%esp
  801804:	68 e8 22 80 00       	push   $0x8022e8
  801809:	68 0a 01 00 00       	push   $0x10a
  80180e:	68 f8 22 80 00       	push   $0x8022f8
  801813:	e8 38 00 00 00       	call   801850 <_panic>

00801818 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801818:	55                   	push   %ebp
  801819:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  80181b:	6a 00                	push   $0x0
  80181d:	6a 00                	push   $0x0
  80181f:	6a 00                	push   $0x0
  801821:	ff 75 0c             	pushl  0xc(%ebp)
  801824:	ff 75 08             	pushl  0x8(%ebp)
  801827:	6a 33                	push   $0x33
  801829:	e8 af fa ff ff       	call   8012dd <syscall>
  80182e:	83 c4 18             	add    $0x18,%esp
	return;
  801831:	90                   	nop
}
  801832:	c9                   	leave  
  801833:	c3                   	ret    

00801834 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801834:	55                   	push   %ebp
  801835:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801837:	6a 00                	push   $0x0
  801839:	6a 00                	push   $0x0
  80183b:	6a 00                	push   $0x0
  80183d:	ff 75 0c             	pushl  0xc(%ebp)
  801840:	ff 75 08             	pushl  0x8(%ebp)
  801843:	6a 34                	push   $0x34
  801845:	e8 93 fa ff ff       	call   8012dd <syscall>
  80184a:	83 c4 18             	add    $0x18,%esp
	return ;
  80184d:	90                   	nop
}
  80184e:	c9                   	leave  
  80184f:	c3                   	ret    

00801850 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  801850:	55                   	push   %ebp
  801851:	89 e5                	mov    %esp,%ebp
  801853:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  801856:	8d 45 10             	lea    0x10(%ebp),%eax
  801859:	83 c0 04             	add    $0x4,%eax
  80185c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  80185f:	a1 2c 31 80 00       	mov    0x80312c,%eax
  801864:	85 c0                	test   %eax,%eax
  801866:	74 16                	je     80187e <_panic+0x2e>
		cprintf("%s: ", argv0);
  801868:	a1 2c 31 80 00       	mov    0x80312c,%eax
  80186d:	83 ec 08             	sub    $0x8,%esp
  801870:	50                   	push   %eax
  801871:	68 08 23 80 00       	push   $0x802308
  801876:	e8 7d eb ff ff       	call   8003f8 <cprintf>
  80187b:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  80187e:	a1 04 30 80 00       	mov    0x803004,%eax
  801883:	83 ec 0c             	sub    $0xc,%esp
  801886:	ff 75 0c             	pushl  0xc(%ebp)
  801889:	ff 75 08             	pushl  0x8(%ebp)
  80188c:	50                   	push   %eax
  80188d:	68 10 23 80 00       	push   $0x802310
  801892:	6a 74                	push   $0x74
  801894:	e8 8c eb ff ff       	call   800425 <cprintf_colored>
  801899:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  80189c:	8b 45 10             	mov    0x10(%ebp),%eax
  80189f:	83 ec 08             	sub    $0x8,%esp
  8018a2:	ff 75 f4             	pushl  -0xc(%ebp)
  8018a5:	50                   	push   %eax
  8018a6:	e8 de ea ff ff       	call   800389 <vcprintf>
  8018ab:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8018ae:	83 ec 08             	sub    $0x8,%esp
  8018b1:	6a 00                	push   $0x0
  8018b3:	68 38 23 80 00       	push   $0x802338
  8018b8:	e8 cc ea ff ff       	call   800389 <vcprintf>
  8018bd:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  8018c0:	e8 45 ea ff ff       	call   80030a <exit>

	// should not return here
	while (1) ;
  8018c5:	eb fe                	jmp    8018c5 <_panic+0x75>

008018c7 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  8018c7:	55                   	push   %ebp
  8018c8:	89 e5                	mov    %esp,%ebp
  8018ca:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  8018cd:	a1 20 30 80 00       	mov    0x803020,%eax
  8018d2:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8018d8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018db:	39 c2                	cmp    %eax,%edx
  8018dd:	74 14                	je     8018f3 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  8018df:	83 ec 04             	sub    $0x4,%esp
  8018e2:	68 3c 23 80 00       	push   $0x80233c
  8018e7:	6a 26                	push   $0x26
  8018e9:	68 88 23 80 00       	push   $0x802388
  8018ee:	e8 5d ff ff ff       	call   801850 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  8018f3:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  8018fa:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801901:	e9 c5 00 00 00       	jmp    8019cb <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  801906:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801909:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801910:	8b 45 08             	mov    0x8(%ebp),%eax
  801913:	01 d0                	add    %edx,%eax
  801915:	8b 00                	mov    (%eax),%eax
  801917:	85 c0                	test   %eax,%eax
  801919:	75 08                	jne    801923 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  80191b:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  80191e:	e9 a5 00 00 00       	jmp    8019c8 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  801923:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80192a:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  801931:	eb 69                	jmp    80199c <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  801933:	a1 20 30 80 00       	mov    0x803020,%eax
  801938:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  80193e:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801941:	89 d0                	mov    %edx,%eax
  801943:	01 c0                	add    %eax,%eax
  801945:	01 d0                	add    %edx,%eax
  801947:	c1 e0 03             	shl    $0x3,%eax
  80194a:	01 c8                	add    %ecx,%eax
  80194c:	8a 40 04             	mov    0x4(%eax),%al
  80194f:	84 c0                	test   %al,%al
  801951:	75 46                	jne    801999 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801953:	a1 20 30 80 00       	mov    0x803020,%eax
  801958:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  80195e:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801961:	89 d0                	mov    %edx,%eax
  801963:	01 c0                	add    %eax,%eax
  801965:	01 d0                	add    %edx,%eax
  801967:	c1 e0 03             	shl    $0x3,%eax
  80196a:	01 c8                	add    %ecx,%eax
  80196c:	8b 00                	mov    (%eax),%eax
  80196e:	89 45 dc             	mov    %eax,-0x24(%ebp)
  801971:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801974:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801979:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  80197b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80197e:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  801985:	8b 45 08             	mov    0x8(%ebp),%eax
  801988:	01 c8                	add    %ecx,%eax
  80198a:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80198c:	39 c2                	cmp    %eax,%edx
  80198e:	75 09                	jne    801999 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  801990:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  801997:	eb 15                	jmp    8019ae <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801999:	ff 45 e8             	incl   -0x18(%ebp)
  80199c:	a1 20 30 80 00       	mov    0x803020,%eax
  8019a1:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8019a7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8019aa:	39 c2                	cmp    %eax,%edx
  8019ac:	77 85                	ja     801933 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  8019ae:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8019b2:	75 14                	jne    8019c8 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  8019b4:	83 ec 04             	sub    $0x4,%esp
  8019b7:	68 94 23 80 00       	push   $0x802394
  8019bc:	6a 3a                	push   $0x3a
  8019be:	68 88 23 80 00       	push   $0x802388
  8019c3:	e8 88 fe ff ff       	call   801850 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  8019c8:	ff 45 f0             	incl   -0x10(%ebp)
  8019cb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8019ce:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8019d1:	0f 8c 2f ff ff ff    	jl     801906 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  8019d7:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8019de:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8019e5:	eb 26                	jmp    801a0d <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8019e7:	a1 20 30 80 00       	mov    0x803020,%eax
  8019ec:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8019f2:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8019f5:	89 d0                	mov    %edx,%eax
  8019f7:	01 c0                	add    %eax,%eax
  8019f9:	01 d0                	add    %edx,%eax
  8019fb:	c1 e0 03             	shl    $0x3,%eax
  8019fe:	01 c8                	add    %ecx,%eax
  801a00:	8a 40 04             	mov    0x4(%eax),%al
  801a03:	3c 01                	cmp    $0x1,%al
  801a05:	75 03                	jne    801a0a <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  801a07:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801a0a:	ff 45 e0             	incl   -0x20(%ebp)
  801a0d:	a1 20 30 80 00       	mov    0x803020,%eax
  801a12:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801a18:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a1b:	39 c2                	cmp    %eax,%edx
  801a1d:	77 c8                	ja     8019e7 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  801a1f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a22:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  801a25:	74 14                	je     801a3b <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  801a27:	83 ec 04             	sub    $0x4,%esp
  801a2a:	68 e8 23 80 00       	push   $0x8023e8
  801a2f:	6a 44                	push   $0x44
  801a31:	68 88 23 80 00       	push   $0x802388
  801a36:	e8 15 fe ff ff       	call   801850 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  801a3b:	90                   	nop
  801a3c:	c9                   	leave  
  801a3d:	c3                   	ret    
  801a3e:	66 90                	xchg   %ax,%ax

00801a40 <__udivdi3>:
  801a40:	55                   	push   %ebp
  801a41:	57                   	push   %edi
  801a42:	56                   	push   %esi
  801a43:	53                   	push   %ebx
  801a44:	83 ec 1c             	sub    $0x1c,%esp
  801a47:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801a4b:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801a4f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801a53:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801a57:	89 ca                	mov    %ecx,%edx
  801a59:	89 f8                	mov    %edi,%eax
  801a5b:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801a5f:	85 f6                	test   %esi,%esi
  801a61:	75 2d                	jne    801a90 <__udivdi3+0x50>
  801a63:	39 cf                	cmp    %ecx,%edi
  801a65:	77 65                	ja     801acc <__udivdi3+0x8c>
  801a67:	89 fd                	mov    %edi,%ebp
  801a69:	85 ff                	test   %edi,%edi
  801a6b:	75 0b                	jne    801a78 <__udivdi3+0x38>
  801a6d:	b8 01 00 00 00       	mov    $0x1,%eax
  801a72:	31 d2                	xor    %edx,%edx
  801a74:	f7 f7                	div    %edi
  801a76:	89 c5                	mov    %eax,%ebp
  801a78:	31 d2                	xor    %edx,%edx
  801a7a:	89 c8                	mov    %ecx,%eax
  801a7c:	f7 f5                	div    %ebp
  801a7e:	89 c1                	mov    %eax,%ecx
  801a80:	89 d8                	mov    %ebx,%eax
  801a82:	f7 f5                	div    %ebp
  801a84:	89 cf                	mov    %ecx,%edi
  801a86:	89 fa                	mov    %edi,%edx
  801a88:	83 c4 1c             	add    $0x1c,%esp
  801a8b:	5b                   	pop    %ebx
  801a8c:	5e                   	pop    %esi
  801a8d:	5f                   	pop    %edi
  801a8e:	5d                   	pop    %ebp
  801a8f:	c3                   	ret    
  801a90:	39 ce                	cmp    %ecx,%esi
  801a92:	77 28                	ja     801abc <__udivdi3+0x7c>
  801a94:	0f bd fe             	bsr    %esi,%edi
  801a97:	83 f7 1f             	xor    $0x1f,%edi
  801a9a:	75 40                	jne    801adc <__udivdi3+0x9c>
  801a9c:	39 ce                	cmp    %ecx,%esi
  801a9e:	72 0a                	jb     801aaa <__udivdi3+0x6a>
  801aa0:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801aa4:	0f 87 9e 00 00 00    	ja     801b48 <__udivdi3+0x108>
  801aaa:	b8 01 00 00 00       	mov    $0x1,%eax
  801aaf:	89 fa                	mov    %edi,%edx
  801ab1:	83 c4 1c             	add    $0x1c,%esp
  801ab4:	5b                   	pop    %ebx
  801ab5:	5e                   	pop    %esi
  801ab6:	5f                   	pop    %edi
  801ab7:	5d                   	pop    %ebp
  801ab8:	c3                   	ret    
  801ab9:	8d 76 00             	lea    0x0(%esi),%esi
  801abc:	31 ff                	xor    %edi,%edi
  801abe:	31 c0                	xor    %eax,%eax
  801ac0:	89 fa                	mov    %edi,%edx
  801ac2:	83 c4 1c             	add    $0x1c,%esp
  801ac5:	5b                   	pop    %ebx
  801ac6:	5e                   	pop    %esi
  801ac7:	5f                   	pop    %edi
  801ac8:	5d                   	pop    %ebp
  801ac9:	c3                   	ret    
  801aca:	66 90                	xchg   %ax,%ax
  801acc:	89 d8                	mov    %ebx,%eax
  801ace:	f7 f7                	div    %edi
  801ad0:	31 ff                	xor    %edi,%edi
  801ad2:	89 fa                	mov    %edi,%edx
  801ad4:	83 c4 1c             	add    $0x1c,%esp
  801ad7:	5b                   	pop    %ebx
  801ad8:	5e                   	pop    %esi
  801ad9:	5f                   	pop    %edi
  801ada:	5d                   	pop    %ebp
  801adb:	c3                   	ret    
  801adc:	bd 20 00 00 00       	mov    $0x20,%ebp
  801ae1:	89 eb                	mov    %ebp,%ebx
  801ae3:	29 fb                	sub    %edi,%ebx
  801ae5:	89 f9                	mov    %edi,%ecx
  801ae7:	d3 e6                	shl    %cl,%esi
  801ae9:	89 c5                	mov    %eax,%ebp
  801aeb:	88 d9                	mov    %bl,%cl
  801aed:	d3 ed                	shr    %cl,%ebp
  801aef:	89 e9                	mov    %ebp,%ecx
  801af1:	09 f1                	or     %esi,%ecx
  801af3:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801af7:	89 f9                	mov    %edi,%ecx
  801af9:	d3 e0                	shl    %cl,%eax
  801afb:	89 c5                	mov    %eax,%ebp
  801afd:	89 d6                	mov    %edx,%esi
  801aff:	88 d9                	mov    %bl,%cl
  801b01:	d3 ee                	shr    %cl,%esi
  801b03:	89 f9                	mov    %edi,%ecx
  801b05:	d3 e2                	shl    %cl,%edx
  801b07:	8b 44 24 08          	mov    0x8(%esp),%eax
  801b0b:	88 d9                	mov    %bl,%cl
  801b0d:	d3 e8                	shr    %cl,%eax
  801b0f:	09 c2                	or     %eax,%edx
  801b11:	89 d0                	mov    %edx,%eax
  801b13:	89 f2                	mov    %esi,%edx
  801b15:	f7 74 24 0c          	divl   0xc(%esp)
  801b19:	89 d6                	mov    %edx,%esi
  801b1b:	89 c3                	mov    %eax,%ebx
  801b1d:	f7 e5                	mul    %ebp
  801b1f:	39 d6                	cmp    %edx,%esi
  801b21:	72 19                	jb     801b3c <__udivdi3+0xfc>
  801b23:	74 0b                	je     801b30 <__udivdi3+0xf0>
  801b25:	89 d8                	mov    %ebx,%eax
  801b27:	31 ff                	xor    %edi,%edi
  801b29:	e9 58 ff ff ff       	jmp    801a86 <__udivdi3+0x46>
  801b2e:	66 90                	xchg   %ax,%ax
  801b30:	8b 54 24 08          	mov    0x8(%esp),%edx
  801b34:	89 f9                	mov    %edi,%ecx
  801b36:	d3 e2                	shl    %cl,%edx
  801b38:	39 c2                	cmp    %eax,%edx
  801b3a:	73 e9                	jae    801b25 <__udivdi3+0xe5>
  801b3c:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801b3f:	31 ff                	xor    %edi,%edi
  801b41:	e9 40 ff ff ff       	jmp    801a86 <__udivdi3+0x46>
  801b46:	66 90                	xchg   %ax,%ax
  801b48:	31 c0                	xor    %eax,%eax
  801b4a:	e9 37 ff ff ff       	jmp    801a86 <__udivdi3+0x46>
  801b4f:	90                   	nop

00801b50 <__umoddi3>:
  801b50:	55                   	push   %ebp
  801b51:	57                   	push   %edi
  801b52:	56                   	push   %esi
  801b53:	53                   	push   %ebx
  801b54:	83 ec 1c             	sub    $0x1c,%esp
  801b57:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801b5b:	8b 74 24 34          	mov    0x34(%esp),%esi
  801b5f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801b63:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801b67:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801b6b:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801b6f:	89 f3                	mov    %esi,%ebx
  801b71:	89 fa                	mov    %edi,%edx
  801b73:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801b77:	89 34 24             	mov    %esi,(%esp)
  801b7a:	85 c0                	test   %eax,%eax
  801b7c:	75 1a                	jne    801b98 <__umoddi3+0x48>
  801b7e:	39 f7                	cmp    %esi,%edi
  801b80:	0f 86 a2 00 00 00    	jbe    801c28 <__umoddi3+0xd8>
  801b86:	89 c8                	mov    %ecx,%eax
  801b88:	89 f2                	mov    %esi,%edx
  801b8a:	f7 f7                	div    %edi
  801b8c:	89 d0                	mov    %edx,%eax
  801b8e:	31 d2                	xor    %edx,%edx
  801b90:	83 c4 1c             	add    $0x1c,%esp
  801b93:	5b                   	pop    %ebx
  801b94:	5e                   	pop    %esi
  801b95:	5f                   	pop    %edi
  801b96:	5d                   	pop    %ebp
  801b97:	c3                   	ret    
  801b98:	39 f0                	cmp    %esi,%eax
  801b9a:	0f 87 ac 00 00 00    	ja     801c4c <__umoddi3+0xfc>
  801ba0:	0f bd e8             	bsr    %eax,%ebp
  801ba3:	83 f5 1f             	xor    $0x1f,%ebp
  801ba6:	0f 84 ac 00 00 00    	je     801c58 <__umoddi3+0x108>
  801bac:	bf 20 00 00 00       	mov    $0x20,%edi
  801bb1:	29 ef                	sub    %ebp,%edi
  801bb3:	89 fe                	mov    %edi,%esi
  801bb5:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801bb9:	89 e9                	mov    %ebp,%ecx
  801bbb:	d3 e0                	shl    %cl,%eax
  801bbd:	89 d7                	mov    %edx,%edi
  801bbf:	89 f1                	mov    %esi,%ecx
  801bc1:	d3 ef                	shr    %cl,%edi
  801bc3:	09 c7                	or     %eax,%edi
  801bc5:	89 e9                	mov    %ebp,%ecx
  801bc7:	d3 e2                	shl    %cl,%edx
  801bc9:	89 14 24             	mov    %edx,(%esp)
  801bcc:	89 d8                	mov    %ebx,%eax
  801bce:	d3 e0                	shl    %cl,%eax
  801bd0:	89 c2                	mov    %eax,%edx
  801bd2:	8b 44 24 08          	mov    0x8(%esp),%eax
  801bd6:	d3 e0                	shl    %cl,%eax
  801bd8:	89 44 24 04          	mov    %eax,0x4(%esp)
  801bdc:	8b 44 24 08          	mov    0x8(%esp),%eax
  801be0:	89 f1                	mov    %esi,%ecx
  801be2:	d3 e8                	shr    %cl,%eax
  801be4:	09 d0                	or     %edx,%eax
  801be6:	d3 eb                	shr    %cl,%ebx
  801be8:	89 da                	mov    %ebx,%edx
  801bea:	f7 f7                	div    %edi
  801bec:	89 d3                	mov    %edx,%ebx
  801bee:	f7 24 24             	mull   (%esp)
  801bf1:	89 c6                	mov    %eax,%esi
  801bf3:	89 d1                	mov    %edx,%ecx
  801bf5:	39 d3                	cmp    %edx,%ebx
  801bf7:	0f 82 87 00 00 00    	jb     801c84 <__umoddi3+0x134>
  801bfd:	0f 84 91 00 00 00    	je     801c94 <__umoddi3+0x144>
  801c03:	8b 54 24 04          	mov    0x4(%esp),%edx
  801c07:	29 f2                	sub    %esi,%edx
  801c09:	19 cb                	sbb    %ecx,%ebx
  801c0b:	89 d8                	mov    %ebx,%eax
  801c0d:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801c11:	d3 e0                	shl    %cl,%eax
  801c13:	89 e9                	mov    %ebp,%ecx
  801c15:	d3 ea                	shr    %cl,%edx
  801c17:	09 d0                	or     %edx,%eax
  801c19:	89 e9                	mov    %ebp,%ecx
  801c1b:	d3 eb                	shr    %cl,%ebx
  801c1d:	89 da                	mov    %ebx,%edx
  801c1f:	83 c4 1c             	add    $0x1c,%esp
  801c22:	5b                   	pop    %ebx
  801c23:	5e                   	pop    %esi
  801c24:	5f                   	pop    %edi
  801c25:	5d                   	pop    %ebp
  801c26:	c3                   	ret    
  801c27:	90                   	nop
  801c28:	89 fd                	mov    %edi,%ebp
  801c2a:	85 ff                	test   %edi,%edi
  801c2c:	75 0b                	jne    801c39 <__umoddi3+0xe9>
  801c2e:	b8 01 00 00 00       	mov    $0x1,%eax
  801c33:	31 d2                	xor    %edx,%edx
  801c35:	f7 f7                	div    %edi
  801c37:	89 c5                	mov    %eax,%ebp
  801c39:	89 f0                	mov    %esi,%eax
  801c3b:	31 d2                	xor    %edx,%edx
  801c3d:	f7 f5                	div    %ebp
  801c3f:	89 c8                	mov    %ecx,%eax
  801c41:	f7 f5                	div    %ebp
  801c43:	89 d0                	mov    %edx,%eax
  801c45:	e9 44 ff ff ff       	jmp    801b8e <__umoddi3+0x3e>
  801c4a:	66 90                	xchg   %ax,%ax
  801c4c:	89 c8                	mov    %ecx,%eax
  801c4e:	89 f2                	mov    %esi,%edx
  801c50:	83 c4 1c             	add    $0x1c,%esp
  801c53:	5b                   	pop    %ebx
  801c54:	5e                   	pop    %esi
  801c55:	5f                   	pop    %edi
  801c56:	5d                   	pop    %ebp
  801c57:	c3                   	ret    
  801c58:	3b 04 24             	cmp    (%esp),%eax
  801c5b:	72 06                	jb     801c63 <__umoddi3+0x113>
  801c5d:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801c61:	77 0f                	ja     801c72 <__umoddi3+0x122>
  801c63:	89 f2                	mov    %esi,%edx
  801c65:	29 f9                	sub    %edi,%ecx
  801c67:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801c6b:	89 14 24             	mov    %edx,(%esp)
  801c6e:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801c72:	8b 44 24 04          	mov    0x4(%esp),%eax
  801c76:	8b 14 24             	mov    (%esp),%edx
  801c79:	83 c4 1c             	add    $0x1c,%esp
  801c7c:	5b                   	pop    %ebx
  801c7d:	5e                   	pop    %esi
  801c7e:	5f                   	pop    %edi
  801c7f:	5d                   	pop    %ebp
  801c80:	c3                   	ret    
  801c81:	8d 76 00             	lea    0x0(%esi),%esi
  801c84:	2b 04 24             	sub    (%esp),%eax
  801c87:	19 fa                	sbb    %edi,%edx
  801c89:	89 d1                	mov    %edx,%ecx
  801c8b:	89 c6                	mov    %eax,%esi
  801c8d:	e9 71 ff ff ff       	jmp    801c03 <__umoddi3+0xb3>
  801c92:	66 90                	xchg   %ax,%ax
  801c94:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801c98:	72 ea                	jb     801c84 <__umoddi3+0x134>
  801c9a:	89 d9                	mov    %ebx,%ecx
  801c9c:	e9 62 ff ff ff       	jmp    801c03 <__umoddi3+0xb3>
