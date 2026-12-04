
obj/user/sc_fact_recursive:     file format elf32-i386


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
  800031:	e8 ad 00 00 00       	call   8000e3 <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:

int64 factorial(int n);

void
_main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	81 ec 18 01 00 00    	sub    $0x118,%esp
	int n=0;
  800041:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	char buff1[256];

	n = 20 ;
  800048:	c7 45 f4 14 00 00 00 	movl   $0x14,-0xc(%ebp)
	atomic_cprintf("Please enter a number: %d\n", n);
  80004f:	83 ec 08             	sub    $0x8,%esp
  800052:	ff 75 f4             	pushl  -0xc(%ebp)
  800055:	68 00 1d 80 00       	push   $0x801d00
  80005a:	e8 53 04 00 00       	call   8004b2 <atomic_cprintf>
  80005f:	83 c4 10             	add    $0x10,%esp
	int64 res = factorial(n) ;
  800062:	83 ec 0c             	sub    $0xc,%esp
  800065:	ff 75 f4             	pushl  -0xc(%ebp)
  800068:	e8 27 00 00 00       	call   800094 <factorial>
  80006d:	83 c4 10             	add    $0x10,%esp
  800070:	89 45 e8             	mov    %eax,-0x18(%ebp)
  800073:	89 55 ec             	mov    %edx,-0x14(%ebp)

	atomic_cprintf("Factorial %d = %lld\n",n, res);
  800076:	ff 75 ec             	pushl  -0x14(%ebp)
  800079:	ff 75 e8             	pushl  -0x18(%ebp)
  80007c:	ff 75 f4             	pushl  -0xc(%ebp)
  80007f:	68 1b 1d 80 00       	push   $0x801d1b
  800084:	e8 29 04 00 00       	call   8004b2 <atomic_cprintf>
  800089:	83 c4 10             	add    $0x10,%esp
	//To indicate that it's completed successfully
	inctst();
  80008c:	e8 83 16 00 00       	call   801714 <inctst>
	return;
  800091:	90                   	nop
}
  800092:	c9                   	leave  
  800093:	c3                   	ret    

00800094 <factorial>:


int64 factorial(int n)
{
  800094:	55                   	push   %ebp
  800095:	89 e5                	mov    %esp,%ebp
  800097:	57                   	push   %edi
  800098:	56                   	push   %esi
  800099:	53                   	push   %ebx
  80009a:	83 ec 0c             	sub    $0xc,%esp
	if (n <= 1)
  80009d:	83 7d 08 01          	cmpl   $0x1,0x8(%ebp)
  8000a1:	7f 0c                	jg     8000af <factorial+0x1b>
		return 1 ;
  8000a3:	b8 01 00 00 00       	mov    $0x1,%eax
  8000a8:	ba 00 00 00 00       	mov    $0x0,%edx
  8000ad:	eb 2c                	jmp    8000db <factorial+0x47>
	return n * factorial(n-1) ;
  8000af:	8b 45 08             	mov    0x8(%ebp),%eax
  8000b2:	89 c3                	mov    %eax,%ebx
  8000b4:	89 c6                	mov    %eax,%esi
  8000b6:	c1 fe 1f             	sar    $0x1f,%esi
  8000b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8000bc:	48                   	dec    %eax
  8000bd:	83 ec 0c             	sub    $0xc,%esp
  8000c0:	50                   	push   %eax
  8000c1:	e8 ce ff ff ff       	call   800094 <factorial>
  8000c6:	83 c4 10             	add    $0x10,%esp
  8000c9:	89 f7                	mov    %esi,%edi
  8000cb:	0f af f8             	imul   %eax,%edi
  8000ce:	89 d1                	mov    %edx,%ecx
  8000d0:	0f af cb             	imul   %ebx,%ecx
  8000d3:	01 f9                	add    %edi,%ecx
  8000d5:	f7 e3                	mul    %ebx
  8000d7:	01 d1                	add    %edx,%ecx
  8000d9:	89 ca                	mov    %ecx,%edx
}
  8000db:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8000de:	5b                   	pop    %ebx
  8000df:	5e                   	pop    %esi
  8000e0:	5f                   	pop    %edi
  8000e1:	5d                   	pop    %ebp
  8000e2:	c3                   	ret    

008000e3 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  8000e3:	55                   	push   %ebp
  8000e4:	89 e5                	mov    %esp,%ebp
  8000e6:	57                   	push   %edi
  8000e7:	56                   	push   %esi
  8000e8:	53                   	push   %ebx
  8000e9:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  8000ef:	e8 18 15 00 00       	call   80160c <sys_getenvindex>
  8000f4:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  8000f7:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8000fa:	89 d0                	mov    %edx,%eax
  8000fc:	c1 e0 03             	shl    $0x3,%eax
  8000ff:	01 d0                	add    %edx,%eax
  800101:	c1 e0 05             	shl    $0x5,%eax
  800104:	01 d0                	add    %edx,%eax
  800106:	c1 e0 04             	shl    $0x4,%eax
  800109:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  80010e:	a3 20 30 80 00       	mov    %eax,0x803020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800113:	a1 20 30 80 00       	mov    0x803020,%eax
  800118:	8a 40 18             	mov    0x18(%eax),%al
  80011b:	84 c0                	test   %al,%al
  80011d:	74 0d                	je     80012c <libmain+0x49>
		binaryname = myEnv->prog_name;
  80011f:	a1 20 30 80 00       	mov    0x803020,%eax
  800124:	83 c0 18             	add    $0x18,%eax
  800127:	a3 04 30 80 00       	mov    %eax,0x803004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  80012c:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800130:	7e 0a                	jle    80013c <libmain+0x59>
		binaryname = argv[0];
  800132:	8b 45 0c             	mov    0xc(%ebp),%eax
  800135:	8b 00                	mov    (%eax),%eax
  800137:	a3 04 30 80 00       	mov    %eax,0x803004

	// call user main routine
	_main(argc, argv);
  80013c:	83 ec 08             	sub    $0x8,%esp
  80013f:	ff 75 0c             	pushl  0xc(%ebp)
  800142:	ff 75 08             	pushl  0x8(%ebp)
  800145:	e8 ee fe ff ff       	call   800038 <_main>
  80014a:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  80014d:	a1 00 30 80 00       	mov    0x803000,%eax
  800152:	85 c0                	test   %eax,%eax
  800154:	0f 84 d4 01 00 00    	je     80032e <libmain+0x24b>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  80015a:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800160:	bb ab 1e 80 00       	mov    $0x801eab,%ebx
  800165:	ba 0e 00 00 00       	mov    $0xe,%edx
  80016a:	89 c7                	mov    %eax,%edi
  80016c:	89 de                	mov    %ebx,%esi
  80016e:	89 d1                	mov    %edx,%ecx
  800170:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800172:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  800178:	b9 56 00 00 00       	mov    $0x56,%ecx
  80017d:	b0 00                	mov    $0x0,%al
  80017f:	89 d7                	mov    %edx,%edi
  800181:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  800183:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  80018a:	8d 45 d8             	lea    -0x28(%ebp),%eax
  80018d:	83 ec 08             	sub    $0x8,%esp
  800190:	50                   	push   %eax
  800191:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800197:	50                   	push   %eax
  800198:	e8 6f 16 00 00       	call   80180c <sys_utilities>
  80019d:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8001a0:	e8 ef 11 00 00       	call   801394 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8001a5:	83 ec 0c             	sub    $0xc,%esp
  8001a8:	68 48 1d 80 00       	push   $0x801d48
  8001ad:	e8 8e 02 00 00       	call   800440 <cprintf>
  8001b2:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  8001b5:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8001b8:	85 c0                	test   %eax,%eax
  8001ba:	74 58                	je     800214 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8001bc:	e8 69 16 00 00       	call   80182a <sys_get_optimal_num_faults>
  8001c1:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8001c4:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8001ca:	bb 0f 1f 80 00       	mov    $0x801f0f,%ebx
  8001cf:	ba 11 00 00 00       	mov    $0x11,%edx
  8001d4:	89 c7                	mov    %eax,%edi
  8001d6:	89 de                	mov    %ebx,%esi
  8001d8:	89 d1                	mov    %edx,%ecx
  8001da:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8001dc:	8d 55 85             	lea    -0x7b(%ebp),%edx
  8001df:	b9 53 00 00 00       	mov    $0x53,%ecx
  8001e4:	b0 00                	mov    $0x0,%al
  8001e6:	89 d7                	mov    %edx,%edi
  8001e8:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  8001ea:	83 ec 08             	sub    $0x8,%esp
  8001ed:	ff 75 dc             	pushl  -0x24(%ebp)
  8001f0:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8001f6:	50                   	push   %eax
  8001f7:	e8 10 16 00 00       	call   80180c <sys_utilities>
  8001fc:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8001ff:	83 ec 08             	sub    $0x8,%esp
  800202:	ff 75 dc             	pushl  -0x24(%ebp)
  800205:	68 70 1d 80 00       	push   $0x801d70
  80020a:	e8 31 02 00 00       	call   800440 <cprintf>
  80020f:	83 c4 10             	add    $0x10,%esp
  800212:	eb 59                	jmp    80026d <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800214:	a1 20 30 80 00       	mov    0x803020,%eax
  800219:	8b 90 08 12 00 00    	mov    0x1208(%eax),%edx
  80021f:	a1 20 30 80 00       	mov    0x803020,%eax
  800224:	8b 80 ec 11 00 00    	mov    0x11ec(%eax),%eax
  80022a:	83 ec 04             	sub    $0x4,%esp
  80022d:	52                   	push   %edx
  80022e:	50                   	push   %eax
  80022f:	68 94 1d 80 00       	push   $0x801d94
  800234:	e8 07 02 00 00       	call   800440 <cprintf>
  800239:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  80023c:	a1 20 30 80 00       	mov    0x803020,%eax
  800241:	8b 88 f8 11 00 00    	mov    0x11f8(%eax),%ecx
  800247:	a1 20 30 80 00       	mov    0x803020,%eax
  80024c:	8b 90 f4 11 00 00    	mov    0x11f4(%eax),%edx
  800252:	a1 20 30 80 00       	mov    0x803020,%eax
  800257:	8b 80 f0 11 00 00    	mov    0x11f0(%eax),%eax
  80025d:	51                   	push   %ecx
  80025e:	52                   	push   %edx
  80025f:	50                   	push   %eax
  800260:	68 c0 1d 80 00       	push   $0x801dc0
  800265:	e8 d6 01 00 00       	call   800440 <cprintf>
  80026a:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  80026d:	a1 20 30 80 00       	mov    0x803020,%eax
  800272:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  800278:	83 ec 08             	sub    $0x8,%esp
  80027b:	50                   	push   %eax
  80027c:	68 1d 1e 80 00       	push   $0x801e1d
  800281:	e8 ba 01 00 00       	call   800440 <cprintf>
  800286:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800289:	83 ec 0c             	sub    $0xc,%esp
  80028c:	68 36 1e 80 00       	push   $0x801e36
  800291:	e8 aa 01 00 00       	call   800440 <cprintf>
  800296:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800299:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8002a0:	eb 29                	jmp    8002cb <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  8002a2:	a1 20 30 80 00       	mov    0x803020,%eax
  8002a7:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8002aa:	81 c2 74 04 00 00    	add    $0x474,%edx
  8002b0:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  8002b4:	83 ec 04             	sub    $0x4,%esp
  8002b7:	50                   	push   %eax
  8002b8:	ff 75 e4             	pushl  -0x1c(%ebp)
  8002bb:	68 52 1e 80 00       	push   $0x801e52
  8002c0:	e8 7b 01 00 00       	call   800440 <cprintf>
  8002c5:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8002c8:	ff 45 e4             	incl   -0x1c(%ebp)
  8002cb:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  8002cf:	7e d1                	jle    8002a2 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  8002d1:	83 ec 0c             	sub    $0xc,%esp
  8002d4:	68 61 1e 80 00       	push   $0x801e61
  8002d9:	e8 62 01 00 00       	call   800440 <cprintf>
  8002de:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  8002e1:	a1 20 30 80 00       	mov    0x803020,%eax
  8002e6:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  8002ec:	83 ec 08             	sub    $0x8,%esp
  8002ef:	50                   	push   %eax
  8002f0:	68 68 1e 80 00       	push   $0x801e68
  8002f5:	e8 46 01 00 00       	call   800440 <cprintf>
  8002fa:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  8002fd:	a1 20 30 80 00       	mov    0x803020,%eax
  800302:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  800308:	83 ec 08             	sub    $0x8,%esp
  80030b:	50                   	push   %eax
  80030c:	68 88 1e 80 00       	push   $0x801e88
  800311:	e8 2a 01 00 00       	call   800440 <cprintf>
  800316:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800319:	83 ec 0c             	sub    $0xc,%esp
  80031c:	68 48 1d 80 00       	push   $0x801d48
  800321:	e8 1a 01 00 00       	call   800440 <cprintf>
  800326:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800329:	e8 80 10 00 00       	call   8013ae <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  80032e:	e8 1f 00 00 00       	call   800352 <exit>
}
  800333:	90                   	nop
  800334:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800337:	5b                   	pop    %ebx
  800338:	5e                   	pop    %esi
  800339:	5f                   	pop    %edi
  80033a:	5d                   	pop    %ebp
  80033b:	c3                   	ret    

0080033c <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  80033c:	55                   	push   %ebp
  80033d:	89 e5                	mov    %esp,%ebp
  80033f:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800342:	83 ec 0c             	sub    $0xc,%esp
  800345:	6a 00                	push   $0x0
  800347:	e8 8c 12 00 00       	call   8015d8 <sys_destroy_env>
  80034c:	83 c4 10             	add    $0x10,%esp
}
  80034f:	90                   	nop
  800350:	c9                   	leave  
  800351:	c3                   	ret    

00800352 <exit>:

void
exit(void)
{
  800352:	55                   	push   %ebp
  800353:	89 e5                	mov    %esp,%ebp
  800355:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800358:	e8 e1 12 00 00       	call   80163e <sys_exit_env>
}
  80035d:	90                   	nop
  80035e:	c9                   	leave  
  80035f:	c3                   	ret    

00800360 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800360:	55                   	push   %ebp
  800361:	89 e5                	mov    %esp,%ebp
  800363:	53                   	push   %ebx
  800364:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800367:	8b 45 0c             	mov    0xc(%ebp),%eax
  80036a:	8b 00                	mov    (%eax),%eax
  80036c:	8d 48 01             	lea    0x1(%eax),%ecx
  80036f:	8b 55 0c             	mov    0xc(%ebp),%edx
  800372:	89 0a                	mov    %ecx,(%edx)
  800374:	8b 55 08             	mov    0x8(%ebp),%edx
  800377:	88 d1                	mov    %dl,%cl
  800379:	8b 55 0c             	mov    0xc(%ebp),%edx
  80037c:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800380:	8b 45 0c             	mov    0xc(%ebp),%eax
  800383:	8b 00                	mov    (%eax),%eax
  800385:	3d ff 00 00 00       	cmp    $0xff,%eax
  80038a:	75 30                	jne    8003bc <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  80038c:	8b 15 28 31 80 00    	mov    0x803128,%edx
  800392:	a0 40 30 80 00       	mov    0x803040,%al
  800397:	0f b6 c0             	movzbl %al,%eax
  80039a:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80039d:	8b 09                	mov    (%ecx),%ecx
  80039f:	89 cb                	mov    %ecx,%ebx
  8003a1:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8003a4:	83 c1 08             	add    $0x8,%ecx
  8003a7:	52                   	push   %edx
  8003a8:	50                   	push   %eax
  8003a9:	53                   	push   %ebx
  8003aa:	51                   	push   %ecx
  8003ab:	e8 a0 0f 00 00       	call   801350 <sys_cputs>
  8003b0:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  8003b3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003b6:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  8003bc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003bf:	8b 40 04             	mov    0x4(%eax),%eax
  8003c2:	8d 50 01             	lea    0x1(%eax),%edx
  8003c5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003c8:	89 50 04             	mov    %edx,0x4(%eax)
}
  8003cb:	90                   	nop
  8003cc:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8003cf:	c9                   	leave  
  8003d0:	c3                   	ret    

008003d1 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  8003d1:	55                   	push   %ebp
  8003d2:	89 e5                	mov    %esp,%ebp
  8003d4:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  8003da:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  8003e1:	00 00 00 
	b.cnt = 0;
  8003e4:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  8003eb:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  8003ee:	ff 75 0c             	pushl  0xc(%ebp)
  8003f1:	ff 75 08             	pushl  0x8(%ebp)
  8003f4:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8003fa:	50                   	push   %eax
  8003fb:	68 60 03 80 00       	push   $0x800360
  800400:	e8 5a 02 00 00       	call   80065f <vprintfmt>
  800405:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800408:	8b 15 28 31 80 00    	mov    0x803128,%edx
  80040e:	a0 40 30 80 00       	mov    0x803040,%al
  800413:	0f b6 c0             	movzbl %al,%eax
  800416:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  80041c:	52                   	push   %edx
  80041d:	50                   	push   %eax
  80041e:	51                   	push   %ecx
  80041f:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800425:	83 c0 08             	add    $0x8,%eax
  800428:	50                   	push   %eax
  800429:	e8 22 0f 00 00       	call   801350 <sys_cputs>
  80042e:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800431:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  800438:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  80043e:	c9                   	leave  
  80043f:	c3                   	ret    

00800440 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800440:	55                   	push   %ebp
  800441:	89 e5                	mov    %esp,%ebp
  800443:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800446:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  80044d:	8d 45 0c             	lea    0xc(%ebp),%eax
  800450:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800453:	8b 45 08             	mov    0x8(%ebp),%eax
  800456:	83 ec 08             	sub    $0x8,%esp
  800459:	ff 75 f4             	pushl  -0xc(%ebp)
  80045c:	50                   	push   %eax
  80045d:	e8 6f ff ff ff       	call   8003d1 <vcprintf>
  800462:	83 c4 10             	add    $0x10,%esp
  800465:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800468:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80046b:	c9                   	leave  
  80046c:	c3                   	ret    

0080046d <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  80046d:	55                   	push   %ebp
  80046e:	89 e5                	mov    %esp,%ebp
  800470:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800473:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  80047a:	8b 45 08             	mov    0x8(%ebp),%eax
  80047d:	c1 e0 08             	shl    $0x8,%eax
  800480:	a3 28 31 80 00       	mov    %eax,0x803128
	va_start(ap, fmt);
  800485:	8d 45 0c             	lea    0xc(%ebp),%eax
  800488:	83 c0 04             	add    $0x4,%eax
  80048b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  80048e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800491:	83 ec 08             	sub    $0x8,%esp
  800494:	ff 75 f4             	pushl  -0xc(%ebp)
  800497:	50                   	push   %eax
  800498:	e8 34 ff ff ff       	call   8003d1 <vcprintf>
  80049d:	83 c4 10             	add    $0x10,%esp
  8004a0:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  8004a3:	c7 05 28 31 80 00 00 	movl   $0x700,0x803128
  8004aa:	07 00 00 

	return cnt;
  8004ad:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8004b0:	c9                   	leave  
  8004b1:	c3                   	ret    

008004b2 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  8004b2:	55                   	push   %ebp
  8004b3:	89 e5                	mov    %esp,%ebp
  8004b5:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  8004b8:	e8 d7 0e 00 00       	call   801394 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  8004bd:	8d 45 0c             	lea    0xc(%ebp),%eax
  8004c0:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  8004c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8004c6:	83 ec 08             	sub    $0x8,%esp
  8004c9:	ff 75 f4             	pushl  -0xc(%ebp)
  8004cc:	50                   	push   %eax
  8004cd:	e8 ff fe ff ff       	call   8003d1 <vcprintf>
  8004d2:	83 c4 10             	add    $0x10,%esp
  8004d5:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  8004d8:	e8 d1 0e 00 00       	call   8013ae <sys_unlock_cons>
	return cnt;
  8004dd:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8004e0:	c9                   	leave  
  8004e1:	c3                   	ret    

008004e2 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  8004e2:	55                   	push   %ebp
  8004e3:	89 e5                	mov    %esp,%ebp
  8004e5:	53                   	push   %ebx
  8004e6:	83 ec 14             	sub    $0x14,%esp
  8004e9:	8b 45 10             	mov    0x10(%ebp),%eax
  8004ec:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8004ef:	8b 45 14             	mov    0x14(%ebp),%eax
  8004f2:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  8004f5:	8b 45 18             	mov    0x18(%ebp),%eax
  8004f8:	ba 00 00 00 00       	mov    $0x0,%edx
  8004fd:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800500:	77 55                	ja     800557 <printnum+0x75>
  800502:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800505:	72 05                	jb     80050c <printnum+0x2a>
  800507:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80050a:	77 4b                	ja     800557 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  80050c:	8b 45 1c             	mov    0x1c(%ebp),%eax
  80050f:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800512:	8b 45 18             	mov    0x18(%ebp),%eax
  800515:	ba 00 00 00 00       	mov    $0x0,%edx
  80051a:	52                   	push   %edx
  80051b:	50                   	push   %eax
  80051c:	ff 75 f4             	pushl  -0xc(%ebp)
  80051f:	ff 75 f0             	pushl  -0x10(%ebp)
  800522:	e8 61 15 00 00       	call   801a88 <__udivdi3>
  800527:	83 c4 10             	add    $0x10,%esp
  80052a:	83 ec 04             	sub    $0x4,%esp
  80052d:	ff 75 20             	pushl  0x20(%ebp)
  800530:	53                   	push   %ebx
  800531:	ff 75 18             	pushl  0x18(%ebp)
  800534:	52                   	push   %edx
  800535:	50                   	push   %eax
  800536:	ff 75 0c             	pushl  0xc(%ebp)
  800539:	ff 75 08             	pushl  0x8(%ebp)
  80053c:	e8 a1 ff ff ff       	call   8004e2 <printnum>
  800541:	83 c4 20             	add    $0x20,%esp
  800544:	eb 1a                	jmp    800560 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800546:	83 ec 08             	sub    $0x8,%esp
  800549:	ff 75 0c             	pushl  0xc(%ebp)
  80054c:	ff 75 20             	pushl  0x20(%ebp)
  80054f:	8b 45 08             	mov    0x8(%ebp),%eax
  800552:	ff d0                	call   *%eax
  800554:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800557:	ff 4d 1c             	decl   0x1c(%ebp)
  80055a:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  80055e:	7f e6                	jg     800546 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800560:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800563:	bb 00 00 00 00       	mov    $0x0,%ebx
  800568:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80056b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80056e:	53                   	push   %ebx
  80056f:	51                   	push   %ecx
  800570:	52                   	push   %edx
  800571:	50                   	push   %eax
  800572:	e8 21 16 00 00       	call   801b98 <__umoddi3>
  800577:	83 c4 10             	add    $0x10,%esp
  80057a:	05 94 21 80 00       	add    $0x802194,%eax
  80057f:	8a 00                	mov    (%eax),%al
  800581:	0f be c0             	movsbl %al,%eax
  800584:	83 ec 08             	sub    $0x8,%esp
  800587:	ff 75 0c             	pushl  0xc(%ebp)
  80058a:	50                   	push   %eax
  80058b:	8b 45 08             	mov    0x8(%ebp),%eax
  80058e:	ff d0                	call   *%eax
  800590:	83 c4 10             	add    $0x10,%esp
}
  800593:	90                   	nop
  800594:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800597:	c9                   	leave  
  800598:	c3                   	ret    

00800599 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800599:	55                   	push   %ebp
  80059a:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80059c:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8005a0:	7e 1c                	jle    8005be <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  8005a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8005a5:	8b 00                	mov    (%eax),%eax
  8005a7:	8d 50 08             	lea    0x8(%eax),%edx
  8005aa:	8b 45 08             	mov    0x8(%ebp),%eax
  8005ad:	89 10                	mov    %edx,(%eax)
  8005af:	8b 45 08             	mov    0x8(%ebp),%eax
  8005b2:	8b 00                	mov    (%eax),%eax
  8005b4:	83 e8 08             	sub    $0x8,%eax
  8005b7:	8b 50 04             	mov    0x4(%eax),%edx
  8005ba:	8b 00                	mov    (%eax),%eax
  8005bc:	eb 40                	jmp    8005fe <getuint+0x65>
	else if (lflag)
  8005be:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8005c2:	74 1e                	je     8005e2 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  8005c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8005c7:	8b 00                	mov    (%eax),%eax
  8005c9:	8d 50 04             	lea    0x4(%eax),%edx
  8005cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8005cf:	89 10                	mov    %edx,(%eax)
  8005d1:	8b 45 08             	mov    0x8(%ebp),%eax
  8005d4:	8b 00                	mov    (%eax),%eax
  8005d6:	83 e8 04             	sub    $0x4,%eax
  8005d9:	8b 00                	mov    (%eax),%eax
  8005db:	ba 00 00 00 00       	mov    $0x0,%edx
  8005e0:	eb 1c                	jmp    8005fe <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  8005e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8005e5:	8b 00                	mov    (%eax),%eax
  8005e7:	8d 50 04             	lea    0x4(%eax),%edx
  8005ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8005ed:	89 10                	mov    %edx,(%eax)
  8005ef:	8b 45 08             	mov    0x8(%ebp),%eax
  8005f2:	8b 00                	mov    (%eax),%eax
  8005f4:	83 e8 04             	sub    $0x4,%eax
  8005f7:	8b 00                	mov    (%eax),%eax
  8005f9:	ba 00 00 00 00       	mov    $0x0,%edx
}
  8005fe:	5d                   	pop    %ebp
  8005ff:	c3                   	ret    

00800600 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800600:	55                   	push   %ebp
  800601:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800603:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800607:	7e 1c                	jle    800625 <getint+0x25>
		return va_arg(*ap, long long);
  800609:	8b 45 08             	mov    0x8(%ebp),%eax
  80060c:	8b 00                	mov    (%eax),%eax
  80060e:	8d 50 08             	lea    0x8(%eax),%edx
  800611:	8b 45 08             	mov    0x8(%ebp),%eax
  800614:	89 10                	mov    %edx,(%eax)
  800616:	8b 45 08             	mov    0x8(%ebp),%eax
  800619:	8b 00                	mov    (%eax),%eax
  80061b:	83 e8 08             	sub    $0x8,%eax
  80061e:	8b 50 04             	mov    0x4(%eax),%edx
  800621:	8b 00                	mov    (%eax),%eax
  800623:	eb 38                	jmp    80065d <getint+0x5d>
	else if (lflag)
  800625:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800629:	74 1a                	je     800645 <getint+0x45>
		return va_arg(*ap, long);
  80062b:	8b 45 08             	mov    0x8(%ebp),%eax
  80062e:	8b 00                	mov    (%eax),%eax
  800630:	8d 50 04             	lea    0x4(%eax),%edx
  800633:	8b 45 08             	mov    0x8(%ebp),%eax
  800636:	89 10                	mov    %edx,(%eax)
  800638:	8b 45 08             	mov    0x8(%ebp),%eax
  80063b:	8b 00                	mov    (%eax),%eax
  80063d:	83 e8 04             	sub    $0x4,%eax
  800640:	8b 00                	mov    (%eax),%eax
  800642:	99                   	cltd   
  800643:	eb 18                	jmp    80065d <getint+0x5d>
	else
		return va_arg(*ap, int);
  800645:	8b 45 08             	mov    0x8(%ebp),%eax
  800648:	8b 00                	mov    (%eax),%eax
  80064a:	8d 50 04             	lea    0x4(%eax),%edx
  80064d:	8b 45 08             	mov    0x8(%ebp),%eax
  800650:	89 10                	mov    %edx,(%eax)
  800652:	8b 45 08             	mov    0x8(%ebp),%eax
  800655:	8b 00                	mov    (%eax),%eax
  800657:	83 e8 04             	sub    $0x4,%eax
  80065a:	8b 00                	mov    (%eax),%eax
  80065c:	99                   	cltd   
}
  80065d:	5d                   	pop    %ebp
  80065e:	c3                   	ret    

0080065f <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  80065f:	55                   	push   %ebp
  800660:	89 e5                	mov    %esp,%ebp
  800662:	56                   	push   %esi
  800663:	53                   	push   %ebx
  800664:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800667:	eb 17                	jmp    800680 <vprintfmt+0x21>
			if (ch == '\0')
  800669:	85 db                	test   %ebx,%ebx
  80066b:	0f 84 c1 03 00 00    	je     800a32 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800671:	83 ec 08             	sub    $0x8,%esp
  800674:	ff 75 0c             	pushl  0xc(%ebp)
  800677:	53                   	push   %ebx
  800678:	8b 45 08             	mov    0x8(%ebp),%eax
  80067b:	ff d0                	call   *%eax
  80067d:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800680:	8b 45 10             	mov    0x10(%ebp),%eax
  800683:	8d 50 01             	lea    0x1(%eax),%edx
  800686:	89 55 10             	mov    %edx,0x10(%ebp)
  800689:	8a 00                	mov    (%eax),%al
  80068b:	0f b6 d8             	movzbl %al,%ebx
  80068e:	83 fb 25             	cmp    $0x25,%ebx
  800691:	75 d6                	jne    800669 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800693:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800697:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  80069e:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  8006a5:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  8006ac:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  8006b3:	8b 45 10             	mov    0x10(%ebp),%eax
  8006b6:	8d 50 01             	lea    0x1(%eax),%edx
  8006b9:	89 55 10             	mov    %edx,0x10(%ebp)
  8006bc:	8a 00                	mov    (%eax),%al
  8006be:	0f b6 d8             	movzbl %al,%ebx
  8006c1:	8d 43 dd             	lea    -0x23(%ebx),%eax
  8006c4:	83 f8 5b             	cmp    $0x5b,%eax
  8006c7:	0f 87 3d 03 00 00    	ja     800a0a <vprintfmt+0x3ab>
  8006cd:	8b 04 85 b8 21 80 00 	mov    0x8021b8(,%eax,4),%eax
  8006d4:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  8006d6:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  8006da:	eb d7                	jmp    8006b3 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  8006dc:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  8006e0:	eb d1                	jmp    8006b3 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8006e2:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  8006e9:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8006ec:	89 d0                	mov    %edx,%eax
  8006ee:	c1 e0 02             	shl    $0x2,%eax
  8006f1:	01 d0                	add    %edx,%eax
  8006f3:	01 c0                	add    %eax,%eax
  8006f5:	01 d8                	add    %ebx,%eax
  8006f7:	83 e8 30             	sub    $0x30,%eax
  8006fa:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  8006fd:	8b 45 10             	mov    0x10(%ebp),%eax
  800700:	8a 00                	mov    (%eax),%al
  800702:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800705:	83 fb 2f             	cmp    $0x2f,%ebx
  800708:	7e 3e                	jle    800748 <vprintfmt+0xe9>
  80070a:	83 fb 39             	cmp    $0x39,%ebx
  80070d:	7f 39                	jg     800748 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80070f:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800712:	eb d5                	jmp    8006e9 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800714:	8b 45 14             	mov    0x14(%ebp),%eax
  800717:	83 c0 04             	add    $0x4,%eax
  80071a:	89 45 14             	mov    %eax,0x14(%ebp)
  80071d:	8b 45 14             	mov    0x14(%ebp),%eax
  800720:	83 e8 04             	sub    $0x4,%eax
  800723:	8b 00                	mov    (%eax),%eax
  800725:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800728:	eb 1f                	jmp    800749 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  80072a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80072e:	79 83                	jns    8006b3 <vprintfmt+0x54>
				width = 0;
  800730:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800737:	e9 77 ff ff ff       	jmp    8006b3 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  80073c:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800743:	e9 6b ff ff ff       	jmp    8006b3 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800748:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800749:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80074d:	0f 89 60 ff ff ff    	jns    8006b3 <vprintfmt+0x54>
				width = precision, precision = -1;
  800753:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800756:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800759:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800760:	e9 4e ff ff ff       	jmp    8006b3 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800765:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800768:	e9 46 ff ff ff       	jmp    8006b3 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  80076d:	8b 45 14             	mov    0x14(%ebp),%eax
  800770:	83 c0 04             	add    $0x4,%eax
  800773:	89 45 14             	mov    %eax,0x14(%ebp)
  800776:	8b 45 14             	mov    0x14(%ebp),%eax
  800779:	83 e8 04             	sub    $0x4,%eax
  80077c:	8b 00                	mov    (%eax),%eax
  80077e:	83 ec 08             	sub    $0x8,%esp
  800781:	ff 75 0c             	pushl  0xc(%ebp)
  800784:	50                   	push   %eax
  800785:	8b 45 08             	mov    0x8(%ebp),%eax
  800788:	ff d0                	call   *%eax
  80078a:	83 c4 10             	add    $0x10,%esp
			break;
  80078d:	e9 9b 02 00 00       	jmp    800a2d <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800792:	8b 45 14             	mov    0x14(%ebp),%eax
  800795:	83 c0 04             	add    $0x4,%eax
  800798:	89 45 14             	mov    %eax,0x14(%ebp)
  80079b:	8b 45 14             	mov    0x14(%ebp),%eax
  80079e:	83 e8 04             	sub    $0x4,%eax
  8007a1:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  8007a3:	85 db                	test   %ebx,%ebx
  8007a5:	79 02                	jns    8007a9 <vprintfmt+0x14a>
				err = -err;
  8007a7:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  8007a9:	83 fb 64             	cmp    $0x64,%ebx
  8007ac:	7f 0b                	jg     8007b9 <vprintfmt+0x15a>
  8007ae:	8b 34 9d 00 20 80 00 	mov    0x802000(,%ebx,4),%esi
  8007b5:	85 f6                	test   %esi,%esi
  8007b7:	75 19                	jne    8007d2 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  8007b9:	53                   	push   %ebx
  8007ba:	68 a5 21 80 00       	push   $0x8021a5
  8007bf:	ff 75 0c             	pushl  0xc(%ebp)
  8007c2:	ff 75 08             	pushl  0x8(%ebp)
  8007c5:	e8 70 02 00 00       	call   800a3a <printfmt>
  8007ca:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  8007cd:	e9 5b 02 00 00       	jmp    800a2d <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  8007d2:	56                   	push   %esi
  8007d3:	68 ae 21 80 00       	push   $0x8021ae
  8007d8:	ff 75 0c             	pushl  0xc(%ebp)
  8007db:	ff 75 08             	pushl  0x8(%ebp)
  8007de:	e8 57 02 00 00       	call   800a3a <printfmt>
  8007e3:	83 c4 10             	add    $0x10,%esp
			break;
  8007e6:	e9 42 02 00 00       	jmp    800a2d <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  8007eb:	8b 45 14             	mov    0x14(%ebp),%eax
  8007ee:	83 c0 04             	add    $0x4,%eax
  8007f1:	89 45 14             	mov    %eax,0x14(%ebp)
  8007f4:	8b 45 14             	mov    0x14(%ebp),%eax
  8007f7:	83 e8 04             	sub    $0x4,%eax
  8007fa:	8b 30                	mov    (%eax),%esi
  8007fc:	85 f6                	test   %esi,%esi
  8007fe:	75 05                	jne    800805 <vprintfmt+0x1a6>
				p = "(null)";
  800800:	be b1 21 80 00       	mov    $0x8021b1,%esi
			if (width > 0 && padc != '-')
  800805:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800809:	7e 6d                	jle    800878 <vprintfmt+0x219>
  80080b:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  80080f:	74 67                	je     800878 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800811:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800814:	83 ec 08             	sub    $0x8,%esp
  800817:	50                   	push   %eax
  800818:	56                   	push   %esi
  800819:	e8 1e 03 00 00       	call   800b3c <strnlen>
  80081e:	83 c4 10             	add    $0x10,%esp
  800821:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800824:	eb 16                	jmp    80083c <vprintfmt+0x1dd>
					putch(padc, putdat);
  800826:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  80082a:	83 ec 08             	sub    $0x8,%esp
  80082d:	ff 75 0c             	pushl  0xc(%ebp)
  800830:	50                   	push   %eax
  800831:	8b 45 08             	mov    0x8(%ebp),%eax
  800834:	ff d0                	call   *%eax
  800836:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800839:	ff 4d e4             	decl   -0x1c(%ebp)
  80083c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800840:	7f e4                	jg     800826 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800842:	eb 34                	jmp    800878 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800844:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800848:	74 1c                	je     800866 <vprintfmt+0x207>
  80084a:	83 fb 1f             	cmp    $0x1f,%ebx
  80084d:	7e 05                	jle    800854 <vprintfmt+0x1f5>
  80084f:	83 fb 7e             	cmp    $0x7e,%ebx
  800852:	7e 12                	jle    800866 <vprintfmt+0x207>
					putch('?', putdat);
  800854:	83 ec 08             	sub    $0x8,%esp
  800857:	ff 75 0c             	pushl  0xc(%ebp)
  80085a:	6a 3f                	push   $0x3f
  80085c:	8b 45 08             	mov    0x8(%ebp),%eax
  80085f:	ff d0                	call   *%eax
  800861:	83 c4 10             	add    $0x10,%esp
  800864:	eb 0f                	jmp    800875 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800866:	83 ec 08             	sub    $0x8,%esp
  800869:	ff 75 0c             	pushl  0xc(%ebp)
  80086c:	53                   	push   %ebx
  80086d:	8b 45 08             	mov    0x8(%ebp),%eax
  800870:	ff d0                	call   *%eax
  800872:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800875:	ff 4d e4             	decl   -0x1c(%ebp)
  800878:	89 f0                	mov    %esi,%eax
  80087a:	8d 70 01             	lea    0x1(%eax),%esi
  80087d:	8a 00                	mov    (%eax),%al
  80087f:	0f be d8             	movsbl %al,%ebx
  800882:	85 db                	test   %ebx,%ebx
  800884:	74 24                	je     8008aa <vprintfmt+0x24b>
  800886:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80088a:	78 b8                	js     800844 <vprintfmt+0x1e5>
  80088c:	ff 4d e0             	decl   -0x20(%ebp)
  80088f:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800893:	79 af                	jns    800844 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800895:	eb 13                	jmp    8008aa <vprintfmt+0x24b>
				putch(' ', putdat);
  800897:	83 ec 08             	sub    $0x8,%esp
  80089a:	ff 75 0c             	pushl  0xc(%ebp)
  80089d:	6a 20                	push   $0x20
  80089f:	8b 45 08             	mov    0x8(%ebp),%eax
  8008a2:	ff d0                	call   *%eax
  8008a4:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8008a7:	ff 4d e4             	decl   -0x1c(%ebp)
  8008aa:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8008ae:	7f e7                	jg     800897 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  8008b0:	e9 78 01 00 00       	jmp    800a2d <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  8008b5:	83 ec 08             	sub    $0x8,%esp
  8008b8:	ff 75 e8             	pushl  -0x18(%ebp)
  8008bb:	8d 45 14             	lea    0x14(%ebp),%eax
  8008be:	50                   	push   %eax
  8008bf:	e8 3c fd ff ff       	call   800600 <getint>
  8008c4:	83 c4 10             	add    $0x10,%esp
  8008c7:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8008ca:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  8008cd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8008d0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8008d3:	85 d2                	test   %edx,%edx
  8008d5:	79 23                	jns    8008fa <vprintfmt+0x29b>
				putch('-', putdat);
  8008d7:	83 ec 08             	sub    $0x8,%esp
  8008da:	ff 75 0c             	pushl  0xc(%ebp)
  8008dd:	6a 2d                	push   $0x2d
  8008df:	8b 45 08             	mov    0x8(%ebp),%eax
  8008e2:	ff d0                	call   *%eax
  8008e4:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  8008e7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8008ea:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8008ed:	f7 d8                	neg    %eax
  8008ef:	83 d2 00             	adc    $0x0,%edx
  8008f2:	f7 da                	neg    %edx
  8008f4:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8008f7:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  8008fa:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800901:	e9 bc 00 00 00       	jmp    8009c2 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800906:	83 ec 08             	sub    $0x8,%esp
  800909:	ff 75 e8             	pushl  -0x18(%ebp)
  80090c:	8d 45 14             	lea    0x14(%ebp),%eax
  80090f:	50                   	push   %eax
  800910:	e8 84 fc ff ff       	call   800599 <getuint>
  800915:	83 c4 10             	add    $0x10,%esp
  800918:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80091b:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  80091e:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800925:	e9 98 00 00 00       	jmp    8009c2 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  80092a:	83 ec 08             	sub    $0x8,%esp
  80092d:	ff 75 0c             	pushl  0xc(%ebp)
  800930:	6a 58                	push   $0x58
  800932:	8b 45 08             	mov    0x8(%ebp),%eax
  800935:	ff d0                	call   *%eax
  800937:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  80093a:	83 ec 08             	sub    $0x8,%esp
  80093d:	ff 75 0c             	pushl  0xc(%ebp)
  800940:	6a 58                	push   $0x58
  800942:	8b 45 08             	mov    0x8(%ebp),%eax
  800945:	ff d0                	call   *%eax
  800947:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  80094a:	83 ec 08             	sub    $0x8,%esp
  80094d:	ff 75 0c             	pushl  0xc(%ebp)
  800950:	6a 58                	push   $0x58
  800952:	8b 45 08             	mov    0x8(%ebp),%eax
  800955:	ff d0                	call   *%eax
  800957:	83 c4 10             	add    $0x10,%esp
			break;
  80095a:	e9 ce 00 00 00       	jmp    800a2d <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  80095f:	83 ec 08             	sub    $0x8,%esp
  800962:	ff 75 0c             	pushl  0xc(%ebp)
  800965:	6a 30                	push   $0x30
  800967:	8b 45 08             	mov    0x8(%ebp),%eax
  80096a:	ff d0                	call   *%eax
  80096c:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  80096f:	83 ec 08             	sub    $0x8,%esp
  800972:	ff 75 0c             	pushl  0xc(%ebp)
  800975:	6a 78                	push   $0x78
  800977:	8b 45 08             	mov    0x8(%ebp),%eax
  80097a:	ff d0                	call   *%eax
  80097c:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  80097f:	8b 45 14             	mov    0x14(%ebp),%eax
  800982:	83 c0 04             	add    $0x4,%eax
  800985:	89 45 14             	mov    %eax,0x14(%ebp)
  800988:	8b 45 14             	mov    0x14(%ebp),%eax
  80098b:	83 e8 04             	sub    $0x4,%eax
  80098e:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800990:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800993:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  80099a:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  8009a1:	eb 1f                	jmp    8009c2 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  8009a3:	83 ec 08             	sub    $0x8,%esp
  8009a6:	ff 75 e8             	pushl  -0x18(%ebp)
  8009a9:	8d 45 14             	lea    0x14(%ebp),%eax
  8009ac:	50                   	push   %eax
  8009ad:	e8 e7 fb ff ff       	call   800599 <getuint>
  8009b2:	83 c4 10             	add    $0x10,%esp
  8009b5:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8009b8:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  8009bb:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  8009c2:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  8009c6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8009c9:	83 ec 04             	sub    $0x4,%esp
  8009cc:	52                   	push   %edx
  8009cd:	ff 75 e4             	pushl  -0x1c(%ebp)
  8009d0:	50                   	push   %eax
  8009d1:	ff 75 f4             	pushl  -0xc(%ebp)
  8009d4:	ff 75 f0             	pushl  -0x10(%ebp)
  8009d7:	ff 75 0c             	pushl  0xc(%ebp)
  8009da:	ff 75 08             	pushl  0x8(%ebp)
  8009dd:	e8 00 fb ff ff       	call   8004e2 <printnum>
  8009e2:	83 c4 20             	add    $0x20,%esp
			break;
  8009e5:	eb 46                	jmp    800a2d <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  8009e7:	83 ec 08             	sub    $0x8,%esp
  8009ea:	ff 75 0c             	pushl  0xc(%ebp)
  8009ed:	53                   	push   %ebx
  8009ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8009f1:	ff d0                	call   *%eax
  8009f3:	83 c4 10             	add    $0x10,%esp
			break;
  8009f6:	eb 35                	jmp    800a2d <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  8009f8:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  8009ff:	eb 2c                	jmp    800a2d <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800a01:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  800a08:	eb 23                	jmp    800a2d <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800a0a:	83 ec 08             	sub    $0x8,%esp
  800a0d:	ff 75 0c             	pushl  0xc(%ebp)
  800a10:	6a 25                	push   $0x25
  800a12:	8b 45 08             	mov    0x8(%ebp),%eax
  800a15:	ff d0                	call   *%eax
  800a17:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800a1a:	ff 4d 10             	decl   0x10(%ebp)
  800a1d:	eb 03                	jmp    800a22 <vprintfmt+0x3c3>
  800a1f:	ff 4d 10             	decl   0x10(%ebp)
  800a22:	8b 45 10             	mov    0x10(%ebp),%eax
  800a25:	48                   	dec    %eax
  800a26:	8a 00                	mov    (%eax),%al
  800a28:	3c 25                	cmp    $0x25,%al
  800a2a:	75 f3                	jne    800a1f <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800a2c:	90                   	nop
		}
	}
  800a2d:	e9 35 fc ff ff       	jmp    800667 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800a32:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800a33:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800a36:	5b                   	pop    %ebx
  800a37:	5e                   	pop    %esi
  800a38:	5d                   	pop    %ebp
  800a39:	c3                   	ret    

00800a3a <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800a3a:	55                   	push   %ebp
  800a3b:	89 e5                	mov    %esp,%ebp
  800a3d:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800a40:	8d 45 10             	lea    0x10(%ebp),%eax
  800a43:	83 c0 04             	add    $0x4,%eax
  800a46:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800a49:	8b 45 10             	mov    0x10(%ebp),%eax
  800a4c:	ff 75 f4             	pushl  -0xc(%ebp)
  800a4f:	50                   	push   %eax
  800a50:	ff 75 0c             	pushl  0xc(%ebp)
  800a53:	ff 75 08             	pushl  0x8(%ebp)
  800a56:	e8 04 fc ff ff       	call   80065f <vprintfmt>
  800a5b:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800a5e:	90                   	nop
  800a5f:	c9                   	leave  
  800a60:	c3                   	ret    

00800a61 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800a61:	55                   	push   %ebp
  800a62:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800a64:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a67:	8b 40 08             	mov    0x8(%eax),%eax
  800a6a:	8d 50 01             	lea    0x1(%eax),%edx
  800a6d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a70:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800a73:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a76:	8b 10                	mov    (%eax),%edx
  800a78:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a7b:	8b 40 04             	mov    0x4(%eax),%eax
  800a7e:	39 c2                	cmp    %eax,%edx
  800a80:	73 12                	jae    800a94 <sprintputch+0x33>
		*b->buf++ = ch;
  800a82:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a85:	8b 00                	mov    (%eax),%eax
  800a87:	8d 48 01             	lea    0x1(%eax),%ecx
  800a8a:	8b 55 0c             	mov    0xc(%ebp),%edx
  800a8d:	89 0a                	mov    %ecx,(%edx)
  800a8f:	8b 55 08             	mov    0x8(%ebp),%edx
  800a92:	88 10                	mov    %dl,(%eax)
}
  800a94:	90                   	nop
  800a95:	5d                   	pop    %ebp
  800a96:	c3                   	ret    

00800a97 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800a97:	55                   	push   %ebp
  800a98:	89 e5                	mov    %esp,%ebp
  800a9a:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800a9d:	8b 45 08             	mov    0x8(%ebp),%eax
  800aa0:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800aa3:	8b 45 0c             	mov    0xc(%ebp),%eax
  800aa6:	8d 50 ff             	lea    -0x1(%eax),%edx
  800aa9:	8b 45 08             	mov    0x8(%ebp),%eax
  800aac:	01 d0                	add    %edx,%eax
  800aae:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ab1:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800ab8:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800abc:	74 06                	je     800ac4 <vsnprintf+0x2d>
  800abe:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800ac2:	7f 07                	jg     800acb <vsnprintf+0x34>
		return -E_INVAL;
  800ac4:	b8 03 00 00 00       	mov    $0x3,%eax
  800ac9:	eb 20                	jmp    800aeb <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800acb:	ff 75 14             	pushl  0x14(%ebp)
  800ace:	ff 75 10             	pushl  0x10(%ebp)
  800ad1:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800ad4:	50                   	push   %eax
  800ad5:	68 61 0a 80 00       	push   $0x800a61
  800ada:	e8 80 fb ff ff       	call   80065f <vprintfmt>
  800adf:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800ae2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800ae5:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800ae8:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800aeb:	c9                   	leave  
  800aec:	c3                   	ret    

00800aed <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800aed:	55                   	push   %ebp
  800aee:	89 e5                	mov    %esp,%ebp
  800af0:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800af3:	8d 45 10             	lea    0x10(%ebp),%eax
  800af6:	83 c0 04             	add    $0x4,%eax
  800af9:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800afc:	8b 45 10             	mov    0x10(%ebp),%eax
  800aff:	ff 75 f4             	pushl  -0xc(%ebp)
  800b02:	50                   	push   %eax
  800b03:	ff 75 0c             	pushl  0xc(%ebp)
  800b06:	ff 75 08             	pushl  0x8(%ebp)
  800b09:	e8 89 ff ff ff       	call   800a97 <vsnprintf>
  800b0e:	83 c4 10             	add    $0x10,%esp
  800b11:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800b14:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800b17:	c9                   	leave  
  800b18:	c3                   	ret    

00800b19 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800b19:	55                   	push   %ebp
  800b1a:	89 e5                	mov    %esp,%ebp
  800b1c:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800b1f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800b26:	eb 06                	jmp    800b2e <strlen+0x15>
		n++;
  800b28:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800b2b:	ff 45 08             	incl   0x8(%ebp)
  800b2e:	8b 45 08             	mov    0x8(%ebp),%eax
  800b31:	8a 00                	mov    (%eax),%al
  800b33:	84 c0                	test   %al,%al
  800b35:	75 f1                	jne    800b28 <strlen+0xf>
		n++;
	return n;
  800b37:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800b3a:	c9                   	leave  
  800b3b:	c3                   	ret    

00800b3c <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800b3c:	55                   	push   %ebp
  800b3d:	89 e5                	mov    %esp,%ebp
  800b3f:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800b42:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800b49:	eb 09                	jmp    800b54 <strnlen+0x18>
		n++;
  800b4b:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800b4e:	ff 45 08             	incl   0x8(%ebp)
  800b51:	ff 4d 0c             	decl   0xc(%ebp)
  800b54:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800b58:	74 09                	je     800b63 <strnlen+0x27>
  800b5a:	8b 45 08             	mov    0x8(%ebp),%eax
  800b5d:	8a 00                	mov    (%eax),%al
  800b5f:	84 c0                	test   %al,%al
  800b61:	75 e8                	jne    800b4b <strnlen+0xf>
		n++;
	return n;
  800b63:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800b66:	c9                   	leave  
  800b67:	c3                   	ret    

00800b68 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800b68:	55                   	push   %ebp
  800b69:	89 e5                	mov    %esp,%ebp
  800b6b:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800b6e:	8b 45 08             	mov    0x8(%ebp),%eax
  800b71:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800b74:	90                   	nop
  800b75:	8b 45 08             	mov    0x8(%ebp),%eax
  800b78:	8d 50 01             	lea    0x1(%eax),%edx
  800b7b:	89 55 08             	mov    %edx,0x8(%ebp)
  800b7e:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b81:	8d 4a 01             	lea    0x1(%edx),%ecx
  800b84:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800b87:	8a 12                	mov    (%edx),%dl
  800b89:	88 10                	mov    %dl,(%eax)
  800b8b:	8a 00                	mov    (%eax),%al
  800b8d:	84 c0                	test   %al,%al
  800b8f:	75 e4                	jne    800b75 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800b91:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800b94:	c9                   	leave  
  800b95:	c3                   	ret    

00800b96 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800b96:	55                   	push   %ebp
  800b97:	89 e5                	mov    %esp,%ebp
  800b99:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800b9c:	8b 45 08             	mov    0x8(%ebp),%eax
  800b9f:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800ba2:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800ba9:	eb 1f                	jmp    800bca <strncpy+0x34>
		*dst++ = *src;
  800bab:	8b 45 08             	mov    0x8(%ebp),%eax
  800bae:	8d 50 01             	lea    0x1(%eax),%edx
  800bb1:	89 55 08             	mov    %edx,0x8(%ebp)
  800bb4:	8b 55 0c             	mov    0xc(%ebp),%edx
  800bb7:	8a 12                	mov    (%edx),%dl
  800bb9:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800bbb:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bbe:	8a 00                	mov    (%eax),%al
  800bc0:	84 c0                	test   %al,%al
  800bc2:	74 03                	je     800bc7 <strncpy+0x31>
			src++;
  800bc4:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800bc7:	ff 45 fc             	incl   -0x4(%ebp)
  800bca:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800bcd:	3b 45 10             	cmp    0x10(%ebp),%eax
  800bd0:	72 d9                	jb     800bab <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800bd2:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800bd5:	c9                   	leave  
  800bd6:	c3                   	ret    

00800bd7 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800bd7:	55                   	push   %ebp
  800bd8:	89 e5                	mov    %esp,%ebp
  800bda:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800bdd:	8b 45 08             	mov    0x8(%ebp),%eax
  800be0:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800be3:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800be7:	74 30                	je     800c19 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800be9:	eb 16                	jmp    800c01 <strlcpy+0x2a>
			*dst++ = *src++;
  800beb:	8b 45 08             	mov    0x8(%ebp),%eax
  800bee:	8d 50 01             	lea    0x1(%eax),%edx
  800bf1:	89 55 08             	mov    %edx,0x8(%ebp)
  800bf4:	8b 55 0c             	mov    0xc(%ebp),%edx
  800bf7:	8d 4a 01             	lea    0x1(%edx),%ecx
  800bfa:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800bfd:	8a 12                	mov    (%edx),%dl
  800bff:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800c01:	ff 4d 10             	decl   0x10(%ebp)
  800c04:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800c08:	74 09                	je     800c13 <strlcpy+0x3c>
  800c0a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c0d:	8a 00                	mov    (%eax),%al
  800c0f:	84 c0                	test   %al,%al
  800c11:	75 d8                	jne    800beb <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800c13:	8b 45 08             	mov    0x8(%ebp),%eax
  800c16:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800c19:	8b 55 08             	mov    0x8(%ebp),%edx
  800c1c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800c1f:	29 c2                	sub    %eax,%edx
  800c21:	89 d0                	mov    %edx,%eax
}
  800c23:	c9                   	leave  
  800c24:	c3                   	ret    

00800c25 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800c25:	55                   	push   %ebp
  800c26:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800c28:	eb 06                	jmp    800c30 <strcmp+0xb>
		p++, q++;
  800c2a:	ff 45 08             	incl   0x8(%ebp)
  800c2d:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800c30:	8b 45 08             	mov    0x8(%ebp),%eax
  800c33:	8a 00                	mov    (%eax),%al
  800c35:	84 c0                	test   %al,%al
  800c37:	74 0e                	je     800c47 <strcmp+0x22>
  800c39:	8b 45 08             	mov    0x8(%ebp),%eax
  800c3c:	8a 10                	mov    (%eax),%dl
  800c3e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c41:	8a 00                	mov    (%eax),%al
  800c43:	38 c2                	cmp    %al,%dl
  800c45:	74 e3                	je     800c2a <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800c47:	8b 45 08             	mov    0x8(%ebp),%eax
  800c4a:	8a 00                	mov    (%eax),%al
  800c4c:	0f b6 d0             	movzbl %al,%edx
  800c4f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c52:	8a 00                	mov    (%eax),%al
  800c54:	0f b6 c0             	movzbl %al,%eax
  800c57:	29 c2                	sub    %eax,%edx
  800c59:	89 d0                	mov    %edx,%eax
}
  800c5b:	5d                   	pop    %ebp
  800c5c:	c3                   	ret    

00800c5d <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800c5d:	55                   	push   %ebp
  800c5e:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800c60:	eb 09                	jmp    800c6b <strncmp+0xe>
		n--, p++, q++;
  800c62:	ff 4d 10             	decl   0x10(%ebp)
  800c65:	ff 45 08             	incl   0x8(%ebp)
  800c68:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800c6b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800c6f:	74 17                	je     800c88 <strncmp+0x2b>
  800c71:	8b 45 08             	mov    0x8(%ebp),%eax
  800c74:	8a 00                	mov    (%eax),%al
  800c76:	84 c0                	test   %al,%al
  800c78:	74 0e                	je     800c88 <strncmp+0x2b>
  800c7a:	8b 45 08             	mov    0x8(%ebp),%eax
  800c7d:	8a 10                	mov    (%eax),%dl
  800c7f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c82:	8a 00                	mov    (%eax),%al
  800c84:	38 c2                	cmp    %al,%dl
  800c86:	74 da                	je     800c62 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800c88:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800c8c:	75 07                	jne    800c95 <strncmp+0x38>
		return 0;
  800c8e:	b8 00 00 00 00       	mov    $0x0,%eax
  800c93:	eb 14                	jmp    800ca9 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800c95:	8b 45 08             	mov    0x8(%ebp),%eax
  800c98:	8a 00                	mov    (%eax),%al
  800c9a:	0f b6 d0             	movzbl %al,%edx
  800c9d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ca0:	8a 00                	mov    (%eax),%al
  800ca2:	0f b6 c0             	movzbl %al,%eax
  800ca5:	29 c2                	sub    %eax,%edx
  800ca7:	89 d0                	mov    %edx,%eax
}
  800ca9:	5d                   	pop    %ebp
  800caa:	c3                   	ret    

00800cab <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800cab:	55                   	push   %ebp
  800cac:	89 e5                	mov    %esp,%ebp
  800cae:	83 ec 04             	sub    $0x4,%esp
  800cb1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cb4:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800cb7:	eb 12                	jmp    800ccb <strchr+0x20>
		if (*s == c)
  800cb9:	8b 45 08             	mov    0x8(%ebp),%eax
  800cbc:	8a 00                	mov    (%eax),%al
  800cbe:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800cc1:	75 05                	jne    800cc8 <strchr+0x1d>
			return (char *) s;
  800cc3:	8b 45 08             	mov    0x8(%ebp),%eax
  800cc6:	eb 11                	jmp    800cd9 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800cc8:	ff 45 08             	incl   0x8(%ebp)
  800ccb:	8b 45 08             	mov    0x8(%ebp),%eax
  800cce:	8a 00                	mov    (%eax),%al
  800cd0:	84 c0                	test   %al,%al
  800cd2:	75 e5                	jne    800cb9 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800cd4:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800cd9:	c9                   	leave  
  800cda:	c3                   	ret    

00800cdb <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800cdb:	55                   	push   %ebp
  800cdc:	89 e5                	mov    %esp,%ebp
  800cde:	83 ec 04             	sub    $0x4,%esp
  800ce1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ce4:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800ce7:	eb 0d                	jmp    800cf6 <strfind+0x1b>
		if (*s == c)
  800ce9:	8b 45 08             	mov    0x8(%ebp),%eax
  800cec:	8a 00                	mov    (%eax),%al
  800cee:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800cf1:	74 0e                	je     800d01 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800cf3:	ff 45 08             	incl   0x8(%ebp)
  800cf6:	8b 45 08             	mov    0x8(%ebp),%eax
  800cf9:	8a 00                	mov    (%eax),%al
  800cfb:	84 c0                	test   %al,%al
  800cfd:	75 ea                	jne    800ce9 <strfind+0xe>
  800cff:	eb 01                	jmp    800d02 <strfind+0x27>
		if (*s == c)
			break;
  800d01:	90                   	nop
	return (char *) s;
  800d02:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800d05:	c9                   	leave  
  800d06:	c3                   	ret    

00800d07 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800d07:	55                   	push   %ebp
  800d08:	89 e5                	mov    %esp,%ebp
  800d0a:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800d0d:	8b 45 08             	mov    0x8(%ebp),%eax
  800d10:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800d13:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800d17:	76 63                	jbe    800d7c <memset+0x75>
		uint64 data_block = c;
  800d19:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d1c:	99                   	cltd   
  800d1d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d20:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800d23:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d26:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d29:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800d2d:	c1 e0 08             	shl    $0x8,%eax
  800d30:	09 45 f0             	or     %eax,-0x10(%ebp)
  800d33:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800d36:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d39:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d3c:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800d40:	c1 e0 10             	shl    $0x10,%eax
  800d43:	09 45 f0             	or     %eax,-0x10(%ebp)
  800d46:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800d49:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d4c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d4f:	89 c2                	mov    %eax,%edx
  800d51:	b8 00 00 00 00       	mov    $0x0,%eax
  800d56:	09 45 f0             	or     %eax,-0x10(%ebp)
  800d59:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800d5c:	eb 18                	jmp    800d76 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800d5e:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800d61:	8d 41 08             	lea    0x8(%ecx),%eax
  800d64:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800d67:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d6a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d6d:	89 01                	mov    %eax,(%ecx)
  800d6f:	89 51 04             	mov    %edx,0x4(%ecx)
  800d72:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800d76:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800d7a:	77 e2                	ja     800d5e <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800d7c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800d80:	74 23                	je     800da5 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800d82:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d85:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800d88:	eb 0e                	jmp    800d98 <memset+0x91>
			*p8++ = (uint8)c;
  800d8a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800d8d:	8d 50 01             	lea    0x1(%eax),%edx
  800d90:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800d93:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d96:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800d98:	8b 45 10             	mov    0x10(%ebp),%eax
  800d9b:	8d 50 ff             	lea    -0x1(%eax),%edx
  800d9e:	89 55 10             	mov    %edx,0x10(%ebp)
  800da1:	85 c0                	test   %eax,%eax
  800da3:	75 e5                	jne    800d8a <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800da5:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800da8:	c9                   	leave  
  800da9:	c3                   	ret    

00800daa <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800daa:	55                   	push   %ebp
  800dab:	89 e5                	mov    %esp,%ebp
  800dad:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800db0:	8b 45 0c             	mov    0xc(%ebp),%eax
  800db3:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800db6:	8b 45 08             	mov    0x8(%ebp),%eax
  800db9:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800dbc:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800dc0:	76 24                	jbe    800de6 <memcpy+0x3c>
		while(n >= 8){
  800dc2:	eb 1c                	jmp    800de0 <memcpy+0x36>
			*d64 = *s64;
  800dc4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800dc7:	8b 50 04             	mov    0x4(%eax),%edx
  800dca:	8b 00                	mov    (%eax),%eax
  800dcc:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  800dcf:	89 01                	mov    %eax,(%ecx)
  800dd1:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  800dd4:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  800dd8:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  800ddc:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  800de0:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800de4:	77 de                	ja     800dc4 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  800de6:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800dea:	74 31                	je     800e1d <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  800dec:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800def:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  800df2:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800df5:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  800df8:	eb 16                	jmp    800e10 <memcpy+0x66>
			*d8++ = *s8++;
  800dfa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800dfd:	8d 50 01             	lea    0x1(%eax),%edx
  800e00:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800e03:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800e06:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e09:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  800e0c:	8a 12                	mov    (%edx),%dl
  800e0e:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  800e10:	8b 45 10             	mov    0x10(%ebp),%eax
  800e13:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e16:	89 55 10             	mov    %edx,0x10(%ebp)
  800e19:	85 c0                	test   %eax,%eax
  800e1b:	75 dd                	jne    800dfa <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  800e1d:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800e20:	c9                   	leave  
  800e21:	c3                   	ret    

00800e22 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  800e22:	55                   	push   %ebp
  800e23:	89 e5                	mov    %esp,%ebp
  800e25:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  800e28:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e2b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  800e2e:	8b 45 08             	mov    0x8(%ebp),%eax
  800e31:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  800e34:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e37:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800e3a:	73 50                	jae    800e8c <memmove+0x6a>
  800e3c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800e3f:	8b 45 10             	mov    0x10(%ebp),%eax
  800e42:	01 d0                	add    %edx,%eax
  800e44:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800e47:	76 43                	jbe    800e8c <memmove+0x6a>
		s += n;
  800e49:	8b 45 10             	mov    0x10(%ebp),%eax
  800e4c:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  800e4f:	8b 45 10             	mov    0x10(%ebp),%eax
  800e52:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  800e55:	eb 10                	jmp    800e67 <memmove+0x45>
			*--d = *--s;
  800e57:	ff 4d f8             	decl   -0x8(%ebp)
  800e5a:	ff 4d fc             	decl   -0x4(%ebp)
  800e5d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e60:	8a 10                	mov    (%eax),%dl
  800e62:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e65:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  800e67:	8b 45 10             	mov    0x10(%ebp),%eax
  800e6a:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e6d:	89 55 10             	mov    %edx,0x10(%ebp)
  800e70:	85 c0                	test   %eax,%eax
  800e72:	75 e3                	jne    800e57 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  800e74:	eb 23                	jmp    800e99 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  800e76:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e79:	8d 50 01             	lea    0x1(%eax),%edx
  800e7c:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800e7f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800e82:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e85:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  800e88:	8a 12                	mov    (%edx),%dl
  800e8a:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  800e8c:	8b 45 10             	mov    0x10(%ebp),%eax
  800e8f:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e92:	89 55 10             	mov    %edx,0x10(%ebp)
  800e95:	85 c0                	test   %eax,%eax
  800e97:	75 dd                	jne    800e76 <memmove+0x54>
			*d++ = *s++;

	return dst;
  800e99:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800e9c:	c9                   	leave  
  800e9d:	c3                   	ret    

00800e9e <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  800e9e:	55                   	push   %ebp
  800e9f:	89 e5                	mov    %esp,%ebp
  800ea1:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  800ea4:	8b 45 08             	mov    0x8(%ebp),%eax
  800ea7:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  800eaa:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ead:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  800eb0:	eb 2a                	jmp    800edc <memcmp+0x3e>
		if (*s1 != *s2)
  800eb2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800eb5:	8a 10                	mov    (%eax),%dl
  800eb7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800eba:	8a 00                	mov    (%eax),%al
  800ebc:	38 c2                	cmp    %al,%dl
  800ebe:	74 16                	je     800ed6 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  800ec0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800ec3:	8a 00                	mov    (%eax),%al
  800ec5:	0f b6 d0             	movzbl %al,%edx
  800ec8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800ecb:	8a 00                	mov    (%eax),%al
  800ecd:	0f b6 c0             	movzbl %al,%eax
  800ed0:	29 c2                	sub    %eax,%edx
  800ed2:	89 d0                	mov    %edx,%eax
  800ed4:	eb 18                	jmp    800eee <memcmp+0x50>
		s1++, s2++;
  800ed6:	ff 45 fc             	incl   -0x4(%ebp)
  800ed9:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  800edc:	8b 45 10             	mov    0x10(%ebp),%eax
  800edf:	8d 50 ff             	lea    -0x1(%eax),%edx
  800ee2:	89 55 10             	mov    %edx,0x10(%ebp)
  800ee5:	85 c0                	test   %eax,%eax
  800ee7:	75 c9                	jne    800eb2 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  800ee9:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800eee:	c9                   	leave  
  800eef:	c3                   	ret    

00800ef0 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  800ef0:	55                   	push   %ebp
  800ef1:	89 e5                	mov    %esp,%ebp
  800ef3:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  800ef6:	8b 55 08             	mov    0x8(%ebp),%edx
  800ef9:	8b 45 10             	mov    0x10(%ebp),%eax
  800efc:	01 d0                	add    %edx,%eax
  800efe:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  800f01:	eb 15                	jmp    800f18 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  800f03:	8b 45 08             	mov    0x8(%ebp),%eax
  800f06:	8a 00                	mov    (%eax),%al
  800f08:	0f b6 d0             	movzbl %al,%edx
  800f0b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f0e:	0f b6 c0             	movzbl %al,%eax
  800f11:	39 c2                	cmp    %eax,%edx
  800f13:	74 0d                	je     800f22 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  800f15:	ff 45 08             	incl   0x8(%ebp)
  800f18:	8b 45 08             	mov    0x8(%ebp),%eax
  800f1b:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  800f1e:	72 e3                	jb     800f03 <memfind+0x13>
  800f20:	eb 01                	jmp    800f23 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  800f22:	90                   	nop
	return (void *) s;
  800f23:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f26:	c9                   	leave  
  800f27:	c3                   	ret    

00800f28 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  800f28:	55                   	push   %ebp
  800f29:	89 e5                	mov    %esp,%ebp
  800f2b:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  800f2e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  800f35:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  800f3c:	eb 03                	jmp    800f41 <strtol+0x19>
		s++;
  800f3e:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  800f41:	8b 45 08             	mov    0x8(%ebp),%eax
  800f44:	8a 00                	mov    (%eax),%al
  800f46:	3c 20                	cmp    $0x20,%al
  800f48:	74 f4                	je     800f3e <strtol+0x16>
  800f4a:	8b 45 08             	mov    0x8(%ebp),%eax
  800f4d:	8a 00                	mov    (%eax),%al
  800f4f:	3c 09                	cmp    $0x9,%al
  800f51:	74 eb                	je     800f3e <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  800f53:	8b 45 08             	mov    0x8(%ebp),%eax
  800f56:	8a 00                	mov    (%eax),%al
  800f58:	3c 2b                	cmp    $0x2b,%al
  800f5a:	75 05                	jne    800f61 <strtol+0x39>
		s++;
  800f5c:	ff 45 08             	incl   0x8(%ebp)
  800f5f:	eb 13                	jmp    800f74 <strtol+0x4c>
	else if (*s == '-')
  800f61:	8b 45 08             	mov    0x8(%ebp),%eax
  800f64:	8a 00                	mov    (%eax),%al
  800f66:	3c 2d                	cmp    $0x2d,%al
  800f68:	75 0a                	jne    800f74 <strtol+0x4c>
		s++, neg = 1;
  800f6a:	ff 45 08             	incl   0x8(%ebp)
  800f6d:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  800f74:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f78:	74 06                	je     800f80 <strtol+0x58>
  800f7a:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  800f7e:	75 20                	jne    800fa0 <strtol+0x78>
  800f80:	8b 45 08             	mov    0x8(%ebp),%eax
  800f83:	8a 00                	mov    (%eax),%al
  800f85:	3c 30                	cmp    $0x30,%al
  800f87:	75 17                	jne    800fa0 <strtol+0x78>
  800f89:	8b 45 08             	mov    0x8(%ebp),%eax
  800f8c:	40                   	inc    %eax
  800f8d:	8a 00                	mov    (%eax),%al
  800f8f:	3c 78                	cmp    $0x78,%al
  800f91:	75 0d                	jne    800fa0 <strtol+0x78>
		s += 2, base = 16;
  800f93:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  800f97:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  800f9e:	eb 28                	jmp    800fc8 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  800fa0:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fa4:	75 15                	jne    800fbb <strtol+0x93>
  800fa6:	8b 45 08             	mov    0x8(%ebp),%eax
  800fa9:	8a 00                	mov    (%eax),%al
  800fab:	3c 30                	cmp    $0x30,%al
  800fad:	75 0c                	jne    800fbb <strtol+0x93>
		s++, base = 8;
  800faf:	ff 45 08             	incl   0x8(%ebp)
  800fb2:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  800fb9:	eb 0d                	jmp    800fc8 <strtol+0xa0>
	else if (base == 0)
  800fbb:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fbf:	75 07                	jne    800fc8 <strtol+0xa0>
		base = 10;
  800fc1:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  800fc8:	8b 45 08             	mov    0x8(%ebp),%eax
  800fcb:	8a 00                	mov    (%eax),%al
  800fcd:	3c 2f                	cmp    $0x2f,%al
  800fcf:	7e 19                	jle    800fea <strtol+0xc2>
  800fd1:	8b 45 08             	mov    0x8(%ebp),%eax
  800fd4:	8a 00                	mov    (%eax),%al
  800fd6:	3c 39                	cmp    $0x39,%al
  800fd8:	7f 10                	jg     800fea <strtol+0xc2>
			dig = *s - '0';
  800fda:	8b 45 08             	mov    0x8(%ebp),%eax
  800fdd:	8a 00                	mov    (%eax),%al
  800fdf:	0f be c0             	movsbl %al,%eax
  800fe2:	83 e8 30             	sub    $0x30,%eax
  800fe5:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800fe8:	eb 42                	jmp    80102c <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  800fea:	8b 45 08             	mov    0x8(%ebp),%eax
  800fed:	8a 00                	mov    (%eax),%al
  800fef:	3c 60                	cmp    $0x60,%al
  800ff1:	7e 19                	jle    80100c <strtol+0xe4>
  800ff3:	8b 45 08             	mov    0x8(%ebp),%eax
  800ff6:	8a 00                	mov    (%eax),%al
  800ff8:	3c 7a                	cmp    $0x7a,%al
  800ffa:	7f 10                	jg     80100c <strtol+0xe4>
			dig = *s - 'a' + 10;
  800ffc:	8b 45 08             	mov    0x8(%ebp),%eax
  800fff:	8a 00                	mov    (%eax),%al
  801001:	0f be c0             	movsbl %al,%eax
  801004:	83 e8 57             	sub    $0x57,%eax
  801007:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80100a:	eb 20                	jmp    80102c <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  80100c:	8b 45 08             	mov    0x8(%ebp),%eax
  80100f:	8a 00                	mov    (%eax),%al
  801011:	3c 40                	cmp    $0x40,%al
  801013:	7e 39                	jle    80104e <strtol+0x126>
  801015:	8b 45 08             	mov    0x8(%ebp),%eax
  801018:	8a 00                	mov    (%eax),%al
  80101a:	3c 5a                	cmp    $0x5a,%al
  80101c:	7f 30                	jg     80104e <strtol+0x126>
			dig = *s - 'A' + 10;
  80101e:	8b 45 08             	mov    0x8(%ebp),%eax
  801021:	8a 00                	mov    (%eax),%al
  801023:	0f be c0             	movsbl %al,%eax
  801026:	83 e8 37             	sub    $0x37,%eax
  801029:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  80102c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80102f:	3b 45 10             	cmp    0x10(%ebp),%eax
  801032:	7d 19                	jge    80104d <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801034:	ff 45 08             	incl   0x8(%ebp)
  801037:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80103a:	0f af 45 10          	imul   0x10(%ebp),%eax
  80103e:	89 c2                	mov    %eax,%edx
  801040:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801043:	01 d0                	add    %edx,%eax
  801045:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801048:	e9 7b ff ff ff       	jmp    800fc8 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  80104d:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  80104e:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801052:	74 08                	je     80105c <strtol+0x134>
		*endptr = (char *) s;
  801054:	8b 45 0c             	mov    0xc(%ebp),%eax
  801057:	8b 55 08             	mov    0x8(%ebp),%edx
  80105a:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  80105c:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801060:	74 07                	je     801069 <strtol+0x141>
  801062:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801065:	f7 d8                	neg    %eax
  801067:	eb 03                	jmp    80106c <strtol+0x144>
  801069:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80106c:	c9                   	leave  
  80106d:	c3                   	ret    

0080106e <ltostr>:

void
ltostr(long value, char *str)
{
  80106e:	55                   	push   %ebp
  80106f:	89 e5                	mov    %esp,%ebp
  801071:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801074:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  80107b:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801082:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801086:	79 13                	jns    80109b <ltostr+0x2d>
	{
		neg = 1;
  801088:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  80108f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801092:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801095:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801098:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  80109b:	8b 45 08             	mov    0x8(%ebp),%eax
  80109e:	b9 0a 00 00 00       	mov    $0xa,%ecx
  8010a3:	99                   	cltd   
  8010a4:	f7 f9                	idiv   %ecx
  8010a6:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  8010a9:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010ac:	8d 50 01             	lea    0x1(%eax),%edx
  8010af:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8010b2:	89 c2                	mov    %eax,%edx
  8010b4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010b7:	01 d0                	add    %edx,%eax
  8010b9:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8010bc:	83 c2 30             	add    $0x30,%edx
  8010bf:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8010c1:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8010c4:	b8 67 66 66 66       	mov    $0x66666667,%eax
  8010c9:	f7 e9                	imul   %ecx
  8010cb:	c1 fa 02             	sar    $0x2,%edx
  8010ce:	89 c8                	mov    %ecx,%eax
  8010d0:	c1 f8 1f             	sar    $0x1f,%eax
  8010d3:	29 c2                	sub    %eax,%edx
  8010d5:	89 d0                	mov    %edx,%eax
  8010d7:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8010da:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8010de:	75 bb                	jne    80109b <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  8010e0:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  8010e7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010ea:	48                   	dec    %eax
  8010eb:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  8010ee:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8010f2:	74 3d                	je     801131 <ltostr+0xc3>
		start = 1 ;
  8010f4:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8010fb:	eb 34                	jmp    801131 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8010fd:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801100:	8b 45 0c             	mov    0xc(%ebp),%eax
  801103:	01 d0                	add    %edx,%eax
  801105:	8a 00                	mov    (%eax),%al
  801107:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  80110a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80110d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801110:	01 c2                	add    %eax,%edx
  801112:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801115:	8b 45 0c             	mov    0xc(%ebp),%eax
  801118:	01 c8                	add    %ecx,%eax
  80111a:	8a 00                	mov    (%eax),%al
  80111c:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  80111e:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801121:	8b 45 0c             	mov    0xc(%ebp),%eax
  801124:	01 c2                	add    %eax,%edx
  801126:	8a 45 eb             	mov    -0x15(%ebp),%al
  801129:	88 02                	mov    %al,(%edx)
		start++ ;
  80112b:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  80112e:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801131:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801134:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801137:	7c c4                	jl     8010fd <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801139:	8b 55 f8             	mov    -0x8(%ebp),%edx
  80113c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80113f:	01 d0                	add    %edx,%eax
  801141:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801144:	90                   	nop
  801145:	c9                   	leave  
  801146:	c3                   	ret    

00801147 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801147:	55                   	push   %ebp
  801148:	89 e5                	mov    %esp,%ebp
  80114a:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  80114d:	ff 75 08             	pushl  0x8(%ebp)
  801150:	e8 c4 f9 ff ff       	call   800b19 <strlen>
  801155:	83 c4 04             	add    $0x4,%esp
  801158:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  80115b:	ff 75 0c             	pushl  0xc(%ebp)
  80115e:	e8 b6 f9 ff ff       	call   800b19 <strlen>
  801163:	83 c4 04             	add    $0x4,%esp
  801166:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801169:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801170:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801177:	eb 17                	jmp    801190 <strcconcat+0x49>
		final[s] = str1[s] ;
  801179:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80117c:	8b 45 10             	mov    0x10(%ebp),%eax
  80117f:	01 c2                	add    %eax,%edx
  801181:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801184:	8b 45 08             	mov    0x8(%ebp),%eax
  801187:	01 c8                	add    %ecx,%eax
  801189:	8a 00                	mov    (%eax),%al
  80118b:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  80118d:	ff 45 fc             	incl   -0x4(%ebp)
  801190:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801193:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801196:	7c e1                	jl     801179 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801198:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  80119f:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8011a6:	eb 1f                	jmp    8011c7 <strcconcat+0x80>
		final[s++] = str2[i] ;
  8011a8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8011ab:	8d 50 01             	lea    0x1(%eax),%edx
  8011ae:	89 55 fc             	mov    %edx,-0x4(%ebp)
  8011b1:	89 c2                	mov    %eax,%edx
  8011b3:	8b 45 10             	mov    0x10(%ebp),%eax
  8011b6:	01 c2                	add    %eax,%edx
  8011b8:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8011bb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011be:	01 c8                	add    %ecx,%eax
  8011c0:	8a 00                	mov    (%eax),%al
  8011c2:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  8011c4:	ff 45 f8             	incl   -0x8(%ebp)
  8011c7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011ca:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8011cd:	7c d9                	jl     8011a8 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  8011cf:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8011d2:	8b 45 10             	mov    0x10(%ebp),%eax
  8011d5:	01 d0                	add    %edx,%eax
  8011d7:	c6 00 00             	movb   $0x0,(%eax)
}
  8011da:	90                   	nop
  8011db:	c9                   	leave  
  8011dc:	c3                   	ret    

008011dd <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  8011dd:	55                   	push   %ebp
  8011de:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  8011e0:	8b 45 14             	mov    0x14(%ebp),%eax
  8011e3:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  8011e9:	8b 45 14             	mov    0x14(%ebp),%eax
  8011ec:	8b 00                	mov    (%eax),%eax
  8011ee:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8011f5:	8b 45 10             	mov    0x10(%ebp),%eax
  8011f8:	01 d0                	add    %edx,%eax
  8011fa:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801200:	eb 0c                	jmp    80120e <strsplit+0x31>
			*string++ = 0;
  801202:	8b 45 08             	mov    0x8(%ebp),%eax
  801205:	8d 50 01             	lea    0x1(%eax),%edx
  801208:	89 55 08             	mov    %edx,0x8(%ebp)
  80120b:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  80120e:	8b 45 08             	mov    0x8(%ebp),%eax
  801211:	8a 00                	mov    (%eax),%al
  801213:	84 c0                	test   %al,%al
  801215:	74 18                	je     80122f <strsplit+0x52>
  801217:	8b 45 08             	mov    0x8(%ebp),%eax
  80121a:	8a 00                	mov    (%eax),%al
  80121c:	0f be c0             	movsbl %al,%eax
  80121f:	50                   	push   %eax
  801220:	ff 75 0c             	pushl  0xc(%ebp)
  801223:	e8 83 fa ff ff       	call   800cab <strchr>
  801228:	83 c4 08             	add    $0x8,%esp
  80122b:	85 c0                	test   %eax,%eax
  80122d:	75 d3                	jne    801202 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  80122f:	8b 45 08             	mov    0x8(%ebp),%eax
  801232:	8a 00                	mov    (%eax),%al
  801234:	84 c0                	test   %al,%al
  801236:	74 5a                	je     801292 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801238:	8b 45 14             	mov    0x14(%ebp),%eax
  80123b:	8b 00                	mov    (%eax),%eax
  80123d:	83 f8 0f             	cmp    $0xf,%eax
  801240:	75 07                	jne    801249 <strsplit+0x6c>
		{
			return 0;
  801242:	b8 00 00 00 00       	mov    $0x0,%eax
  801247:	eb 66                	jmp    8012af <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801249:	8b 45 14             	mov    0x14(%ebp),%eax
  80124c:	8b 00                	mov    (%eax),%eax
  80124e:	8d 48 01             	lea    0x1(%eax),%ecx
  801251:	8b 55 14             	mov    0x14(%ebp),%edx
  801254:	89 0a                	mov    %ecx,(%edx)
  801256:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80125d:	8b 45 10             	mov    0x10(%ebp),%eax
  801260:	01 c2                	add    %eax,%edx
  801262:	8b 45 08             	mov    0x8(%ebp),%eax
  801265:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801267:	eb 03                	jmp    80126c <strsplit+0x8f>
			string++;
  801269:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  80126c:	8b 45 08             	mov    0x8(%ebp),%eax
  80126f:	8a 00                	mov    (%eax),%al
  801271:	84 c0                	test   %al,%al
  801273:	74 8b                	je     801200 <strsplit+0x23>
  801275:	8b 45 08             	mov    0x8(%ebp),%eax
  801278:	8a 00                	mov    (%eax),%al
  80127a:	0f be c0             	movsbl %al,%eax
  80127d:	50                   	push   %eax
  80127e:	ff 75 0c             	pushl  0xc(%ebp)
  801281:	e8 25 fa ff ff       	call   800cab <strchr>
  801286:	83 c4 08             	add    $0x8,%esp
  801289:	85 c0                	test   %eax,%eax
  80128b:	74 dc                	je     801269 <strsplit+0x8c>
			string++;
	}
  80128d:	e9 6e ff ff ff       	jmp    801200 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801292:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801293:	8b 45 14             	mov    0x14(%ebp),%eax
  801296:	8b 00                	mov    (%eax),%eax
  801298:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80129f:	8b 45 10             	mov    0x10(%ebp),%eax
  8012a2:	01 d0                	add    %edx,%eax
  8012a4:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  8012aa:	b8 01 00 00 00       	mov    $0x1,%eax
}
  8012af:	c9                   	leave  
  8012b0:	c3                   	ret    

008012b1 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  8012b1:	55                   	push   %ebp
  8012b2:	89 e5                	mov    %esp,%ebp
  8012b4:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  8012b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8012ba:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  8012bd:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8012c4:	eb 4a                	jmp    801310 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  8012c6:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8012c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8012cc:	01 c2                	add    %eax,%edx
  8012ce:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8012d1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012d4:	01 c8                	add    %ecx,%eax
  8012d6:	8a 00                	mov    (%eax),%al
  8012d8:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  8012da:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8012dd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012e0:	01 d0                	add    %edx,%eax
  8012e2:	8a 00                	mov    (%eax),%al
  8012e4:	3c 40                	cmp    $0x40,%al
  8012e6:	7e 25                	jle    80130d <str2lower+0x5c>
  8012e8:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8012eb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012ee:	01 d0                	add    %edx,%eax
  8012f0:	8a 00                	mov    (%eax),%al
  8012f2:	3c 5a                	cmp    $0x5a,%al
  8012f4:	7f 17                	jg     80130d <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8012f6:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8012f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8012fc:	01 d0                	add    %edx,%eax
  8012fe:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801301:	8b 55 08             	mov    0x8(%ebp),%edx
  801304:	01 ca                	add    %ecx,%edx
  801306:	8a 12                	mov    (%edx),%dl
  801308:	83 c2 20             	add    $0x20,%edx
  80130b:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  80130d:	ff 45 fc             	incl   -0x4(%ebp)
  801310:	ff 75 0c             	pushl  0xc(%ebp)
  801313:	e8 01 f8 ff ff       	call   800b19 <strlen>
  801318:	83 c4 04             	add    $0x4,%esp
  80131b:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80131e:	7f a6                	jg     8012c6 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801320:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801323:	c9                   	leave  
  801324:	c3                   	ret    

00801325 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801325:	55                   	push   %ebp
  801326:	89 e5                	mov    %esp,%ebp
  801328:	57                   	push   %edi
  801329:	56                   	push   %esi
  80132a:	53                   	push   %ebx
  80132b:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  80132e:	8b 45 08             	mov    0x8(%ebp),%eax
  801331:	8b 55 0c             	mov    0xc(%ebp),%edx
  801334:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801337:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80133a:	8b 7d 18             	mov    0x18(%ebp),%edi
  80133d:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801340:	cd 30                	int    $0x30
  801342:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801345:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801348:	83 c4 10             	add    $0x10,%esp
  80134b:	5b                   	pop    %ebx
  80134c:	5e                   	pop    %esi
  80134d:	5f                   	pop    %edi
  80134e:	5d                   	pop    %ebp
  80134f:	c3                   	ret    

00801350 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801350:	55                   	push   %ebp
  801351:	89 e5                	mov    %esp,%ebp
  801353:	83 ec 04             	sub    $0x4,%esp
  801356:	8b 45 10             	mov    0x10(%ebp),%eax
  801359:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  80135c:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80135f:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801363:	8b 45 08             	mov    0x8(%ebp),%eax
  801366:	6a 00                	push   $0x0
  801368:	51                   	push   %ecx
  801369:	52                   	push   %edx
  80136a:	ff 75 0c             	pushl  0xc(%ebp)
  80136d:	50                   	push   %eax
  80136e:	6a 00                	push   $0x0
  801370:	e8 b0 ff ff ff       	call   801325 <syscall>
  801375:	83 c4 18             	add    $0x18,%esp
}
  801378:	90                   	nop
  801379:	c9                   	leave  
  80137a:	c3                   	ret    

0080137b <sys_cgetc>:

int
sys_cgetc(void)
{
  80137b:	55                   	push   %ebp
  80137c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  80137e:	6a 00                	push   $0x0
  801380:	6a 00                	push   $0x0
  801382:	6a 00                	push   $0x0
  801384:	6a 00                	push   $0x0
  801386:	6a 00                	push   $0x0
  801388:	6a 02                	push   $0x2
  80138a:	e8 96 ff ff ff       	call   801325 <syscall>
  80138f:	83 c4 18             	add    $0x18,%esp
}
  801392:	c9                   	leave  
  801393:	c3                   	ret    

00801394 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801394:	55                   	push   %ebp
  801395:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801397:	6a 00                	push   $0x0
  801399:	6a 00                	push   $0x0
  80139b:	6a 00                	push   $0x0
  80139d:	6a 00                	push   $0x0
  80139f:	6a 00                	push   $0x0
  8013a1:	6a 03                	push   $0x3
  8013a3:	e8 7d ff ff ff       	call   801325 <syscall>
  8013a8:	83 c4 18             	add    $0x18,%esp
}
  8013ab:	90                   	nop
  8013ac:	c9                   	leave  
  8013ad:	c3                   	ret    

008013ae <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8013ae:	55                   	push   %ebp
  8013af:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8013b1:	6a 00                	push   $0x0
  8013b3:	6a 00                	push   $0x0
  8013b5:	6a 00                	push   $0x0
  8013b7:	6a 00                	push   $0x0
  8013b9:	6a 00                	push   $0x0
  8013bb:	6a 04                	push   $0x4
  8013bd:	e8 63 ff ff ff       	call   801325 <syscall>
  8013c2:	83 c4 18             	add    $0x18,%esp
}
  8013c5:	90                   	nop
  8013c6:	c9                   	leave  
  8013c7:	c3                   	ret    

008013c8 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8013c8:	55                   	push   %ebp
  8013c9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8013cb:	8b 55 0c             	mov    0xc(%ebp),%edx
  8013ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8013d1:	6a 00                	push   $0x0
  8013d3:	6a 00                	push   $0x0
  8013d5:	6a 00                	push   $0x0
  8013d7:	52                   	push   %edx
  8013d8:	50                   	push   %eax
  8013d9:	6a 08                	push   $0x8
  8013db:	e8 45 ff ff ff       	call   801325 <syscall>
  8013e0:	83 c4 18             	add    $0x18,%esp
}
  8013e3:	c9                   	leave  
  8013e4:	c3                   	ret    

008013e5 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8013e5:	55                   	push   %ebp
  8013e6:	89 e5                	mov    %esp,%ebp
  8013e8:	56                   	push   %esi
  8013e9:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8013ea:	8b 75 18             	mov    0x18(%ebp),%esi
  8013ed:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8013f0:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8013f3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8013f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8013f9:	56                   	push   %esi
  8013fa:	53                   	push   %ebx
  8013fb:	51                   	push   %ecx
  8013fc:	52                   	push   %edx
  8013fd:	50                   	push   %eax
  8013fe:	6a 09                	push   $0x9
  801400:	e8 20 ff ff ff       	call   801325 <syscall>
  801405:	83 c4 18             	add    $0x18,%esp
}
  801408:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80140b:	5b                   	pop    %ebx
  80140c:	5e                   	pop    %esi
  80140d:	5d                   	pop    %ebp
  80140e:	c3                   	ret    

0080140f <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  80140f:	55                   	push   %ebp
  801410:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801412:	6a 00                	push   $0x0
  801414:	6a 00                	push   $0x0
  801416:	6a 00                	push   $0x0
  801418:	6a 00                	push   $0x0
  80141a:	ff 75 08             	pushl  0x8(%ebp)
  80141d:	6a 0a                	push   $0xa
  80141f:	e8 01 ff ff ff       	call   801325 <syscall>
  801424:	83 c4 18             	add    $0x18,%esp
}
  801427:	c9                   	leave  
  801428:	c3                   	ret    

00801429 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801429:	55                   	push   %ebp
  80142a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  80142c:	6a 00                	push   $0x0
  80142e:	6a 00                	push   $0x0
  801430:	6a 00                	push   $0x0
  801432:	ff 75 0c             	pushl  0xc(%ebp)
  801435:	ff 75 08             	pushl  0x8(%ebp)
  801438:	6a 0b                	push   $0xb
  80143a:	e8 e6 fe ff ff       	call   801325 <syscall>
  80143f:	83 c4 18             	add    $0x18,%esp
}
  801442:	c9                   	leave  
  801443:	c3                   	ret    

00801444 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801444:	55                   	push   %ebp
  801445:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801447:	6a 00                	push   $0x0
  801449:	6a 00                	push   $0x0
  80144b:	6a 00                	push   $0x0
  80144d:	6a 00                	push   $0x0
  80144f:	6a 00                	push   $0x0
  801451:	6a 0c                	push   $0xc
  801453:	e8 cd fe ff ff       	call   801325 <syscall>
  801458:	83 c4 18             	add    $0x18,%esp
}
  80145b:	c9                   	leave  
  80145c:	c3                   	ret    

0080145d <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  80145d:	55                   	push   %ebp
  80145e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801460:	6a 00                	push   $0x0
  801462:	6a 00                	push   $0x0
  801464:	6a 00                	push   $0x0
  801466:	6a 00                	push   $0x0
  801468:	6a 00                	push   $0x0
  80146a:	6a 0d                	push   $0xd
  80146c:	e8 b4 fe ff ff       	call   801325 <syscall>
  801471:	83 c4 18             	add    $0x18,%esp
}
  801474:	c9                   	leave  
  801475:	c3                   	ret    

00801476 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801476:	55                   	push   %ebp
  801477:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801479:	6a 00                	push   $0x0
  80147b:	6a 00                	push   $0x0
  80147d:	6a 00                	push   $0x0
  80147f:	6a 00                	push   $0x0
  801481:	6a 00                	push   $0x0
  801483:	6a 0e                	push   $0xe
  801485:	e8 9b fe ff ff       	call   801325 <syscall>
  80148a:	83 c4 18             	add    $0x18,%esp
}
  80148d:	c9                   	leave  
  80148e:	c3                   	ret    

0080148f <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  80148f:	55                   	push   %ebp
  801490:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801492:	6a 00                	push   $0x0
  801494:	6a 00                	push   $0x0
  801496:	6a 00                	push   $0x0
  801498:	6a 00                	push   $0x0
  80149a:	6a 00                	push   $0x0
  80149c:	6a 0f                	push   $0xf
  80149e:	e8 82 fe ff ff       	call   801325 <syscall>
  8014a3:	83 c4 18             	add    $0x18,%esp
}
  8014a6:	c9                   	leave  
  8014a7:	c3                   	ret    

008014a8 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8014a8:	55                   	push   %ebp
  8014a9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8014ab:	6a 00                	push   $0x0
  8014ad:	6a 00                	push   $0x0
  8014af:	6a 00                	push   $0x0
  8014b1:	6a 00                	push   $0x0
  8014b3:	ff 75 08             	pushl  0x8(%ebp)
  8014b6:	6a 10                	push   $0x10
  8014b8:	e8 68 fe ff ff       	call   801325 <syscall>
  8014bd:	83 c4 18             	add    $0x18,%esp
}
  8014c0:	c9                   	leave  
  8014c1:	c3                   	ret    

008014c2 <sys_scarce_memory>:

void sys_scarce_memory()
{
  8014c2:	55                   	push   %ebp
  8014c3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8014c5:	6a 00                	push   $0x0
  8014c7:	6a 00                	push   $0x0
  8014c9:	6a 00                	push   $0x0
  8014cb:	6a 00                	push   $0x0
  8014cd:	6a 00                	push   $0x0
  8014cf:	6a 11                	push   $0x11
  8014d1:	e8 4f fe ff ff       	call   801325 <syscall>
  8014d6:	83 c4 18             	add    $0x18,%esp
}
  8014d9:	90                   	nop
  8014da:	c9                   	leave  
  8014db:	c3                   	ret    

008014dc <sys_cputc>:

void
sys_cputc(const char c)
{
  8014dc:	55                   	push   %ebp
  8014dd:	89 e5                	mov    %esp,%ebp
  8014df:	83 ec 04             	sub    $0x4,%esp
  8014e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8014e5:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8014e8:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8014ec:	6a 00                	push   $0x0
  8014ee:	6a 00                	push   $0x0
  8014f0:	6a 00                	push   $0x0
  8014f2:	6a 00                	push   $0x0
  8014f4:	50                   	push   %eax
  8014f5:	6a 01                	push   $0x1
  8014f7:	e8 29 fe ff ff       	call   801325 <syscall>
  8014fc:	83 c4 18             	add    $0x18,%esp
}
  8014ff:	90                   	nop
  801500:	c9                   	leave  
  801501:	c3                   	ret    

00801502 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801502:	55                   	push   %ebp
  801503:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801505:	6a 00                	push   $0x0
  801507:	6a 00                	push   $0x0
  801509:	6a 00                	push   $0x0
  80150b:	6a 00                	push   $0x0
  80150d:	6a 00                	push   $0x0
  80150f:	6a 14                	push   $0x14
  801511:	e8 0f fe ff ff       	call   801325 <syscall>
  801516:	83 c4 18             	add    $0x18,%esp
}
  801519:	90                   	nop
  80151a:	c9                   	leave  
  80151b:	c3                   	ret    

0080151c <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  80151c:	55                   	push   %ebp
  80151d:	89 e5                	mov    %esp,%ebp
  80151f:	83 ec 04             	sub    $0x4,%esp
  801522:	8b 45 10             	mov    0x10(%ebp),%eax
  801525:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801528:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80152b:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80152f:	8b 45 08             	mov    0x8(%ebp),%eax
  801532:	6a 00                	push   $0x0
  801534:	51                   	push   %ecx
  801535:	52                   	push   %edx
  801536:	ff 75 0c             	pushl  0xc(%ebp)
  801539:	50                   	push   %eax
  80153a:	6a 15                	push   $0x15
  80153c:	e8 e4 fd ff ff       	call   801325 <syscall>
  801541:	83 c4 18             	add    $0x18,%esp
}
  801544:	c9                   	leave  
  801545:	c3                   	ret    

00801546 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801546:	55                   	push   %ebp
  801547:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801549:	8b 55 10             	mov    0x10(%ebp),%edx
  80154c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80154f:	6a 00                	push   $0x0
  801551:	6a 00                	push   $0x0
  801553:	52                   	push   %edx
  801554:	50                   	push   %eax
  801555:	ff 75 08             	pushl  0x8(%ebp)
  801558:	6a 16                	push   $0x16
  80155a:	e8 c6 fd ff ff       	call   801325 <syscall>
  80155f:	83 c4 18             	add    $0x18,%esp
}
  801562:	c9                   	leave  
  801563:	c3                   	ret    

00801564 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801564:	55                   	push   %ebp
  801565:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801567:	8b 55 0c             	mov    0xc(%ebp),%edx
  80156a:	8b 45 08             	mov    0x8(%ebp),%eax
  80156d:	6a 00                	push   $0x0
  80156f:	6a 00                	push   $0x0
  801571:	6a 00                	push   $0x0
  801573:	52                   	push   %edx
  801574:	50                   	push   %eax
  801575:	6a 17                	push   $0x17
  801577:	e8 a9 fd ff ff       	call   801325 <syscall>
  80157c:	83 c4 18             	add    $0x18,%esp
}
  80157f:	c9                   	leave  
  801580:	c3                   	ret    

00801581 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801581:	55                   	push   %ebp
  801582:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801584:	8b 55 0c             	mov    0xc(%ebp),%edx
  801587:	8b 45 08             	mov    0x8(%ebp),%eax
  80158a:	6a 00                	push   $0x0
  80158c:	6a 00                	push   $0x0
  80158e:	6a 00                	push   $0x0
  801590:	52                   	push   %edx
  801591:	50                   	push   %eax
  801592:	6a 18                	push   $0x18
  801594:	e8 8c fd ff ff       	call   801325 <syscall>
  801599:	83 c4 18             	add    $0x18,%esp
}
  80159c:	c9                   	leave  
  80159d:	c3                   	ret    

0080159e <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  80159e:	55                   	push   %ebp
  80159f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8015a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8015a4:	6a 00                	push   $0x0
  8015a6:	ff 75 14             	pushl  0x14(%ebp)
  8015a9:	ff 75 10             	pushl  0x10(%ebp)
  8015ac:	ff 75 0c             	pushl  0xc(%ebp)
  8015af:	50                   	push   %eax
  8015b0:	6a 19                	push   $0x19
  8015b2:	e8 6e fd ff ff       	call   801325 <syscall>
  8015b7:	83 c4 18             	add    $0x18,%esp
}
  8015ba:	c9                   	leave  
  8015bb:	c3                   	ret    

008015bc <sys_run_env>:

void sys_run_env(int32 envId)
{
  8015bc:	55                   	push   %ebp
  8015bd:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8015bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8015c2:	6a 00                	push   $0x0
  8015c4:	6a 00                	push   $0x0
  8015c6:	6a 00                	push   $0x0
  8015c8:	6a 00                	push   $0x0
  8015ca:	50                   	push   %eax
  8015cb:	6a 1a                	push   $0x1a
  8015cd:	e8 53 fd ff ff       	call   801325 <syscall>
  8015d2:	83 c4 18             	add    $0x18,%esp
}
  8015d5:	90                   	nop
  8015d6:	c9                   	leave  
  8015d7:	c3                   	ret    

008015d8 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8015d8:	55                   	push   %ebp
  8015d9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8015db:	8b 45 08             	mov    0x8(%ebp),%eax
  8015de:	6a 00                	push   $0x0
  8015e0:	6a 00                	push   $0x0
  8015e2:	6a 00                	push   $0x0
  8015e4:	6a 00                	push   $0x0
  8015e6:	50                   	push   %eax
  8015e7:	6a 1b                	push   $0x1b
  8015e9:	e8 37 fd ff ff       	call   801325 <syscall>
  8015ee:	83 c4 18             	add    $0x18,%esp
}
  8015f1:	c9                   	leave  
  8015f2:	c3                   	ret    

008015f3 <sys_getenvid>:

int32 sys_getenvid(void)
{
  8015f3:	55                   	push   %ebp
  8015f4:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8015f6:	6a 00                	push   $0x0
  8015f8:	6a 00                	push   $0x0
  8015fa:	6a 00                	push   $0x0
  8015fc:	6a 00                	push   $0x0
  8015fe:	6a 00                	push   $0x0
  801600:	6a 05                	push   $0x5
  801602:	e8 1e fd ff ff       	call   801325 <syscall>
  801607:	83 c4 18             	add    $0x18,%esp
}
  80160a:	c9                   	leave  
  80160b:	c3                   	ret    

0080160c <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  80160c:	55                   	push   %ebp
  80160d:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  80160f:	6a 00                	push   $0x0
  801611:	6a 00                	push   $0x0
  801613:	6a 00                	push   $0x0
  801615:	6a 00                	push   $0x0
  801617:	6a 00                	push   $0x0
  801619:	6a 06                	push   $0x6
  80161b:	e8 05 fd ff ff       	call   801325 <syscall>
  801620:	83 c4 18             	add    $0x18,%esp
}
  801623:	c9                   	leave  
  801624:	c3                   	ret    

00801625 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801625:	55                   	push   %ebp
  801626:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801628:	6a 00                	push   $0x0
  80162a:	6a 00                	push   $0x0
  80162c:	6a 00                	push   $0x0
  80162e:	6a 00                	push   $0x0
  801630:	6a 00                	push   $0x0
  801632:	6a 07                	push   $0x7
  801634:	e8 ec fc ff ff       	call   801325 <syscall>
  801639:	83 c4 18             	add    $0x18,%esp
}
  80163c:	c9                   	leave  
  80163d:	c3                   	ret    

0080163e <sys_exit_env>:


void sys_exit_env(void)
{
  80163e:	55                   	push   %ebp
  80163f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801641:	6a 00                	push   $0x0
  801643:	6a 00                	push   $0x0
  801645:	6a 00                	push   $0x0
  801647:	6a 00                	push   $0x0
  801649:	6a 00                	push   $0x0
  80164b:	6a 1c                	push   $0x1c
  80164d:	e8 d3 fc ff ff       	call   801325 <syscall>
  801652:	83 c4 18             	add    $0x18,%esp
}
  801655:	90                   	nop
  801656:	c9                   	leave  
  801657:	c3                   	ret    

00801658 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  801658:	55                   	push   %ebp
  801659:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  80165b:	6a 00                	push   $0x0
  80165d:	6a 00                	push   $0x0
  80165f:	ff 75 10             	pushl  0x10(%ebp)
  801662:	ff 75 0c             	pushl  0xc(%ebp)
  801665:	ff 75 08             	pushl  0x8(%ebp)
  801668:	6a 13                	push   $0x13
  80166a:	e8 b6 fc ff ff       	call   801325 <syscall>
  80166f:	83 c4 18             	add    $0x18,%esp
	return ;
  801672:	90                   	nop
}
  801673:	c9                   	leave  
  801674:	c3                   	ret    

00801675 <sys_rcr2>:
uint32 sys_rcr2()
{
  801675:	55                   	push   %ebp
  801676:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801678:	6a 00                	push   $0x0
  80167a:	6a 00                	push   $0x0
  80167c:	6a 00                	push   $0x0
  80167e:	6a 00                	push   $0x0
  801680:	6a 00                	push   $0x0
  801682:	6a 1e                	push   $0x1e
  801684:	e8 9c fc ff ff       	call   801325 <syscall>
  801689:	83 c4 18             	add    $0x18,%esp
}
  80168c:	c9                   	leave  
  80168d:	c3                   	ret    

0080168e <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  80168e:	55                   	push   %ebp
  80168f:	89 e5                	mov    %esp,%ebp
  801691:	83 ec 04             	sub    $0x4,%esp
  801694:	8b 45 08             	mov    0x8(%ebp),%eax
  801697:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  80169a:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  80169e:	6a 00                	push   $0x0
  8016a0:	6a 00                	push   $0x0
  8016a2:	6a 00                	push   $0x0
  8016a4:	6a 00                	push   $0x0
  8016a6:	50                   	push   %eax
  8016a7:	6a 1f                	push   $0x1f
  8016a9:	e8 77 fc ff ff       	call   801325 <syscall>
  8016ae:	83 c4 18             	add    $0x18,%esp
	return ;
  8016b1:	90                   	nop
}
  8016b2:	c9                   	leave  
  8016b3:	c3                   	ret    

008016b4 <rsttst>:
void rsttst()
{
  8016b4:	55                   	push   %ebp
  8016b5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8016b7:	6a 00                	push   $0x0
  8016b9:	6a 00                	push   $0x0
  8016bb:	6a 00                	push   $0x0
  8016bd:	6a 00                	push   $0x0
  8016bf:	6a 00                	push   $0x0
  8016c1:	6a 21                	push   $0x21
  8016c3:	e8 5d fc ff ff       	call   801325 <syscall>
  8016c8:	83 c4 18             	add    $0x18,%esp
	return ;
  8016cb:	90                   	nop
}
  8016cc:	c9                   	leave  
  8016cd:	c3                   	ret    

008016ce <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8016ce:	55                   	push   %ebp
  8016cf:	89 e5                	mov    %esp,%ebp
  8016d1:	83 ec 04             	sub    $0x4,%esp
  8016d4:	8b 45 14             	mov    0x14(%ebp),%eax
  8016d7:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8016da:	8b 55 18             	mov    0x18(%ebp),%edx
  8016dd:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8016e1:	52                   	push   %edx
  8016e2:	50                   	push   %eax
  8016e3:	ff 75 10             	pushl  0x10(%ebp)
  8016e6:	ff 75 0c             	pushl  0xc(%ebp)
  8016e9:	ff 75 08             	pushl  0x8(%ebp)
  8016ec:	6a 20                	push   $0x20
  8016ee:	e8 32 fc ff ff       	call   801325 <syscall>
  8016f3:	83 c4 18             	add    $0x18,%esp
	return ;
  8016f6:	90                   	nop
}
  8016f7:	c9                   	leave  
  8016f8:	c3                   	ret    

008016f9 <chktst>:
void chktst(uint32 n)
{
  8016f9:	55                   	push   %ebp
  8016fa:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8016fc:	6a 00                	push   $0x0
  8016fe:	6a 00                	push   $0x0
  801700:	6a 00                	push   $0x0
  801702:	6a 00                	push   $0x0
  801704:	ff 75 08             	pushl  0x8(%ebp)
  801707:	6a 22                	push   $0x22
  801709:	e8 17 fc ff ff       	call   801325 <syscall>
  80170e:	83 c4 18             	add    $0x18,%esp
	return ;
  801711:	90                   	nop
}
  801712:	c9                   	leave  
  801713:	c3                   	ret    

00801714 <inctst>:

void inctst()
{
  801714:	55                   	push   %ebp
  801715:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801717:	6a 00                	push   $0x0
  801719:	6a 00                	push   $0x0
  80171b:	6a 00                	push   $0x0
  80171d:	6a 00                	push   $0x0
  80171f:	6a 00                	push   $0x0
  801721:	6a 23                	push   $0x23
  801723:	e8 fd fb ff ff       	call   801325 <syscall>
  801728:	83 c4 18             	add    $0x18,%esp
	return ;
  80172b:	90                   	nop
}
  80172c:	c9                   	leave  
  80172d:	c3                   	ret    

0080172e <gettst>:
uint32 gettst()
{
  80172e:	55                   	push   %ebp
  80172f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801731:	6a 00                	push   $0x0
  801733:	6a 00                	push   $0x0
  801735:	6a 00                	push   $0x0
  801737:	6a 00                	push   $0x0
  801739:	6a 00                	push   $0x0
  80173b:	6a 24                	push   $0x24
  80173d:	e8 e3 fb ff ff       	call   801325 <syscall>
  801742:	83 c4 18             	add    $0x18,%esp
}
  801745:	c9                   	leave  
  801746:	c3                   	ret    

00801747 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801747:	55                   	push   %ebp
  801748:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  80174a:	6a 00                	push   $0x0
  80174c:	6a 00                	push   $0x0
  80174e:	6a 00                	push   $0x0
  801750:	6a 00                	push   $0x0
  801752:	6a 00                	push   $0x0
  801754:	6a 25                	push   $0x25
  801756:	e8 ca fb ff ff       	call   801325 <syscall>
  80175b:	83 c4 18             	add    $0x18,%esp
  80175e:	a3 48 30 80 00       	mov    %eax,0x803048
	return uheapPlaceStrategy ;
  801763:	a1 48 30 80 00       	mov    0x803048,%eax
}
  801768:	c9                   	leave  
  801769:	c3                   	ret    

0080176a <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  80176a:	55                   	push   %ebp
  80176b:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  80176d:	8b 45 08             	mov    0x8(%ebp),%eax
  801770:	a3 48 30 80 00       	mov    %eax,0x803048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  801775:	6a 00                	push   $0x0
  801777:	6a 00                	push   $0x0
  801779:	6a 00                	push   $0x0
  80177b:	6a 00                	push   $0x0
  80177d:	ff 75 08             	pushl  0x8(%ebp)
  801780:	6a 26                	push   $0x26
  801782:	e8 9e fb ff ff       	call   801325 <syscall>
  801787:	83 c4 18             	add    $0x18,%esp
	return ;
  80178a:	90                   	nop
}
  80178b:	c9                   	leave  
  80178c:	c3                   	ret    

0080178d <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  80178d:	55                   	push   %ebp
  80178e:	89 e5                	mov    %esp,%ebp
  801790:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801791:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801794:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801797:	8b 55 0c             	mov    0xc(%ebp),%edx
  80179a:	8b 45 08             	mov    0x8(%ebp),%eax
  80179d:	6a 00                	push   $0x0
  80179f:	53                   	push   %ebx
  8017a0:	51                   	push   %ecx
  8017a1:	52                   	push   %edx
  8017a2:	50                   	push   %eax
  8017a3:	6a 27                	push   $0x27
  8017a5:	e8 7b fb ff ff       	call   801325 <syscall>
  8017aa:	83 c4 18             	add    $0x18,%esp
}
  8017ad:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8017b0:	c9                   	leave  
  8017b1:	c3                   	ret    

008017b2 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8017b2:	55                   	push   %ebp
  8017b3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8017b5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8017bb:	6a 00                	push   $0x0
  8017bd:	6a 00                	push   $0x0
  8017bf:	6a 00                	push   $0x0
  8017c1:	52                   	push   %edx
  8017c2:	50                   	push   %eax
  8017c3:	6a 28                	push   $0x28
  8017c5:	e8 5b fb ff ff       	call   801325 <syscall>
  8017ca:	83 c4 18             	add    $0x18,%esp
}
  8017cd:	c9                   	leave  
  8017ce:	c3                   	ret    

008017cf <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8017cf:	55                   	push   %ebp
  8017d0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8017d2:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8017d5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8017db:	6a 00                	push   $0x0
  8017dd:	51                   	push   %ecx
  8017de:	ff 75 10             	pushl  0x10(%ebp)
  8017e1:	52                   	push   %edx
  8017e2:	50                   	push   %eax
  8017e3:	6a 29                	push   $0x29
  8017e5:	e8 3b fb ff ff       	call   801325 <syscall>
  8017ea:	83 c4 18             	add    $0x18,%esp
}
  8017ed:	c9                   	leave  
  8017ee:	c3                   	ret    

008017ef <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8017ef:	55                   	push   %ebp
  8017f0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8017f2:	6a 00                	push   $0x0
  8017f4:	6a 00                	push   $0x0
  8017f6:	ff 75 10             	pushl  0x10(%ebp)
  8017f9:	ff 75 0c             	pushl  0xc(%ebp)
  8017fc:	ff 75 08             	pushl  0x8(%ebp)
  8017ff:	6a 12                	push   $0x12
  801801:	e8 1f fb ff ff       	call   801325 <syscall>
  801806:	83 c4 18             	add    $0x18,%esp
	return ;
  801809:	90                   	nop
}
  80180a:	c9                   	leave  
  80180b:	c3                   	ret    

0080180c <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  80180c:	55                   	push   %ebp
  80180d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  80180f:	8b 55 0c             	mov    0xc(%ebp),%edx
  801812:	8b 45 08             	mov    0x8(%ebp),%eax
  801815:	6a 00                	push   $0x0
  801817:	6a 00                	push   $0x0
  801819:	6a 00                	push   $0x0
  80181b:	52                   	push   %edx
  80181c:	50                   	push   %eax
  80181d:	6a 2a                	push   $0x2a
  80181f:	e8 01 fb ff ff       	call   801325 <syscall>
  801824:	83 c4 18             	add    $0x18,%esp
	return;
  801827:	90                   	nop
}
  801828:	c9                   	leave  
  801829:	c3                   	ret    

0080182a <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  80182a:	55                   	push   %ebp
  80182b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  80182d:	6a 00                	push   $0x0
  80182f:	6a 00                	push   $0x0
  801831:	6a 00                	push   $0x0
  801833:	6a 00                	push   $0x0
  801835:	6a 00                	push   $0x0
  801837:	6a 2b                	push   $0x2b
  801839:	e8 e7 fa ff ff       	call   801325 <syscall>
  80183e:	83 c4 18             	add    $0x18,%esp
}
  801841:	c9                   	leave  
  801842:	c3                   	ret    

00801843 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801843:	55                   	push   %ebp
  801844:	89 e5                	mov    %esp,%ebp
  801846:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801849:	83 ec 04             	sub    $0x4,%esp
  80184c:	68 28 23 80 00       	push   $0x802328
  801851:	68 0a 01 00 00       	push   $0x10a
  801856:	68 38 23 80 00       	push   $0x802338
  80185b:	e8 38 00 00 00       	call   801898 <_panic>

00801860 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801860:	55                   	push   %ebp
  801861:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801863:	6a 00                	push   $0x0
  801865:	6a 00                	push   $0x0
  801867:	6a 00                	push   $0x0
  801869:	ff 75 0c             	pushl  0xc(%ebp)
  80186c:	ff 75 08             	pushl  0x8(%ebp)
  80186f:	6a 33                	push   $0x33
  801871:	e8 af fa ff ff       	call   801325 <syscall>
  801876:	83 c4 18             	add    $0x18,%esp
	return;
  801879:	90                   	nop
}
  80187a:	c9                   	leave  
  80187b:	c3                   	ret    

0080187c <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  80187c:	55                   	push   %ebp
  80187d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  80187f:	6a 00                	push   $0x0
  801881:	6a 00                	push   $0x0
  801883:	6a 00                	push   $0x0
  801885:	ff 75 0c             	pushl  0xc(%ebp)
  801888:	ff 75 08             	pushl  0x8(%ebp)
  80188b:	6a 34                	push   $0x34
  80188d:	e8 93 fa ff ff       	call   801325 <syscall>
  801892:	83 c4 18             	add    $0x18,%esp
	return ;
  801895:	90                   	nop
}
  801896:	c9                   	leave  
  801897:	c3                   	ret    

00801898 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  801898:	55                   	push   %ebp
  801899:	89 e5                	mov    %esp,%ebp
  80189b:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  80189e:	8d 45 10             	lea    0x10(%ebp),%eax
  8018a1:	83 c0 04             	add    $0x4,%eax
  8018a4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8018a7:	a1 2c 31 80 00       	mov    0x80312c,%eax
  8018ac:	85 c0                	test   %eax,%eax
  8018ae:	74 16                	je     8018c6 <_panic+0x2e>
		cprintf("%s: ", argv0);
  8018b0:	a1 2c 31 80 00       	mov    0x80312c,%eax
  8018b5:	83 ec 08             	sub    $0x8,%esp
  8018b8:	50                   	push   %eax
  8018b9:	68 48 23 80 00       	push   $0x802348
  8018be:	e8 7d eb ff ff       	call   800440 <cprintf>
  8018c3:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8018c6:	a1 04 30 80 00       	mov    0x803004,%eax
  8018cb:	83 ec 0c             	sub    $0xc,%esp
  8018ce:	ff 75 0c             	pushl  0xc(%ebp)
  8018d1:	ff 75 08             	pushl  0x8(%ebp)
  8018d4:	50                   	push   %eax
  8018d5:	68 50 23 80 00       	push   $0x802350
  8018da:	6a 74                	push   $0x74
  8018dc:	e8 8c eb ff ff       	call   80046d <cprintf_colored>
  8018e1:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8018e4:	8b 45 10             	mov    0x10(%ebp),%eax
  8018e7:	83 ec 08             	sub    $0x8,%esp
  8018ea:	ff 75 f4             	pushl  -0xc(%ebp)
  8018ed:	50                   	push   %eax
  8018ee:	e8 de ea ff ff       	call   8003d1 <vcprintf>
  8018f3:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8018f6:	83 ec 08             	sub    $0x8,%esp
  8018f9:	6a 00                	push   $0x0
  8018fb:	68 78 23 80 00       	push   $0x802378
  801900:	e8 cc ea ff ff       	call   8003d1 <vcprintf>
  801905:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  801908:	e8 45 ea ff ff       	call   800352 <exit>

	// should not return here
	while (1) ;
  80190d:	eb fe                	jmp    80190d <_panic+0x75>

0080190f <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  80190f:	55                   	push   %ebp
  801910:	89 e5                	mov    %esp,%ebp
  801912:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  801915:	a1 20 30 80 00       	mov    0x803020,%eax
  80191a:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801920:	8b 45 0c             	mov    0xc(%ebp),%eax
  801923:	39 c2                	cmp    %eax,%edx
  801925:	74 14                	je     80193b <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  801927:	83 ec 04             	sub    $0x4,%esp
  80192a:	68 7c 23 80 00       	push   $0x80237c
  80192f:	6a 26                	push   $0x26
  801931:	68 c8 23 80 00       	push   $0x8023c8
  801936:	e8 5d ff ff ff       	call   801898 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  80193b:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  801942:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801949:	e9 c5 00 00 00       	jmp    801a13 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  80194e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801951:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801958:	8b 45 08             	mov    0x8(%ebp),%eax
  80195b:	01 d0                	add    %edx,%eax
  80195d:	8b 00                	mov    (%eax),%eax
  80195f:	85 c0                	test   %eax,%eax
  801961:	75 08                	jne    80196b <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  801963:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  801966:	e9 a5 00 00 00       	jmp    801a10 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  80196b:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801972:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  801979:	eb 69                	jmp    8019e4 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  80197b:	a1 20 30 80 00       	mov    0x803020,%eax
  801980:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801986:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801989:	89 d0                	mov    %edx,%eax
  80198b:	01 c0                	add    %eax,%eax
  80198d:	01 d0                	add    %edx,%eax
  80198f:	c1 e0 03             	shl    $0x3,%eax
  801992:	01 c8                	add    %ecx,%eax
  801994:	8a 40 04             	mov    0x4(%eax),%al
  801997:	84 c0                	test   %al,%al
  801999:	75 46                	jne    8019e1 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80199b:	a1 20 30 80 00       	mov    0x803020,%eax
  8019a0:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8019a6:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8019a9:	89 d0                	mov    %edx,%eax
  8019ab:	01 c0                	add    %eax,%eax
  8019ad:	01 d0                	add    %edx,%eax
  8019af:	c1 e0 03             	shl    $0x3,%eax
  8019b2:	01 c8                	add    %ecx,%eax
  8019b4:	8b 00                	mov    (%eax),%eax
  8019b6:	89 45 dc             	mov    %eax,-0x24(%ebp)
  8019b9:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8019bc:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8019c1:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  8019c3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8019c6:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8019cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8019d0:	01 c8                	add    %ecx,%eax
  8019d2:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8019d4:	39 c2                	cmp    %eax,%edx
  8019d6:	75 09                	jne    8019e1 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  8019d8:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  8019df:	eb 15                	jmp    8019f6 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8019e1:	ff 45 e8             	incl   -0x18(%ebp)
  8019e4:	a1 20 30 80 00       	mov    0x803020,%eax
  8019e9:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8019ef:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8019f2:	39 c2                	cmp    %eax,%edx
  8019f4:	77 85                	ja     80197b <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  8019f6:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8019fa:	75 14                	jne    801a10 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  8019fc:	83 ec 04             	sub    $0x4,%esp
  8019ff:	68 d4 23 80 00       	push   $0x8023d4
  801a04:	6a 3a                	push   $0x3a
  801a06:	68 c8 23 80 00       	push   $0x8023c8
  801a0b:	e8 88 fe ff ff       	call   801898 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  801a10:	ff 45 f0             	incl   -0x10(%ebp)
  801a13:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801a16:	3b 45 0c             	cmp    0xc(%ebp),%eax
  801a19:	0f 8c 2f ff ff ff    	jl     80194e <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  801a1f:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801a26:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  801a2d:	eb 26                	jmp    801a55 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  801a2f:	a1 20 30 80 00       	mov    0x803020,%eax
  801a34:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801a3a:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801a3d:	89 d0                	mov    %edx,%eax
  801a3f:	01 c0                	add    %eax,%eax
  801a41:	01 d0                	add    %edx,%eax
  801a43:	c1 e0 03             	shl    $0x3,%eax
  801a46:	01 c8                	add    %ecx,%eax
  801a48:	8a 40 04             	mov    0x4(%eax),%al
  801a4b:	3c 01                	cmp    $0x1,%al
  801a4d:	75 03                	jne    801a52 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  801a4f:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801a52:	ff 45 e0             	incl   -0x20(%ebp)
  801a55:	a1 20 30 80 00       	mov    0x803020,%eax
  801a5a:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801a60:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a63:	39 c2                	cmp    %eax,%edx
  801a65:	77 c8                	ja     801a2f <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  801a67:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a6a:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  801a6d:	74 14                	je     801a83 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  801a6f:	83 ec 04             	sub    $0x4,%esp
  801a72:	68 28 24 80 00       	push   $0x802428
  801a77:	6a 44                	push   $0x44
  801a79:	68 c8 23 80 00       	push   $0x8023c8
  801a7e:	e8 15 fe ff ff       	call   801898 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  801a83:	90                   	nop
  801a84:	c9                   	leave  
  801a85:	c3                   	ret    
  801a86:	66 90                	xchg   %ax,%ax

00801a88 <__udivdi3>:
  801a88:	55                   	push   %ebp
  801a89:	57                   	push   %edi
  801a8a:	56                   	push   %esi
  801a8b:	53                   	push   %ebx
  801a8c:	83 ec 1c             	sub    $0x1c,%esp
  801a8f:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801a93:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801a97:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801a9b:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801a9f:	89 ca                	mov    %ecx,%edx
  801aa1:	89 f8                	mov    %edi,%eax
  801aa3:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801aa7:	85 f6                	test   %esi,%esi
  801aa9:	75 2d                	jne    801ad8 <__udivdi3+0x50>
  801aab:	39 cf                	cmp    %ecx,%edi
  801aad:	77 65                	ja     801b14 <__udivdi3+0x8c>
  801aaf:	89 fd                	mov    %edi,%ebp
  801ab1:	85 ff                	test   %edi,%edi
  801ab3:	75 0b                	jne    801ac0 <__udivdi3+0x38>
  801ab5:	b8 01 00 00 00       	mov    $0x1,%eax
  801aba:	31 d2                	xor    %edx,%edx
  801abc:	f7 f7                	div    %edi
  801abe:	89 c5                	mov    %eax,%ebp
  801ac0:	31 d2                	xor    %edx,%edx
  801ac2:	89 c8                	mov    %ecx,%eax
  801ac4:	f7 f5                	div    %ebp
  801ac6:	89 c1                	mov    %eax,%ecx
  801ac8:	89 d8                	mov    %ebx,%eax
  801aca:	f7 f5                	div    %ebp
  801acc:	89 cf                	mov    %ecx,%edi
  801ace:	89 fa                	mov    %edi,%edx
  801ad0:	83 c4 1c             	add    $0x1c,%esp
  801ad3:	5b                   	pop    %ebx
  801ad4:	5e                   	pop    %esi
  801ad5:	5f                   	pop    %edi
  801ad6:	5d                   	pop    %ebp
  801ad7:	c3                   	ret    
  801ad8:	39 ce                	cmp    %ecx,%esi
  801ada:	77 28                	ja     801b04 <__udivdi3+0x7c>
  801adc:	0f bd fe             	bsr    %esi,%edi
  801adf:	83 f7 1f             	xor    $0x1f,%edi
  801ae2:	75 40                	jne    801b24 <__udivdi3+0x9c>
  801ae4:	39 ce                	cmp    %ecx,%esi
  801ae6:	72 0a                	jb     801af2 <__udivdi3+0x6a>
  801ae8:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801aec:	0f 87 9e 00 00 00    	ja     801b90 <__udivdi3+0x108>
  801af2:	b8 01 00 00 00       	mov    $0x1,%eax
  801af7:	89 fa                	mov    %edi,%edx
  801af9:	83 c4 1c             	add    $0x1c,%esp
  801afc:	5b                   	pop    %ebx
  801afd:	5e                   	pop    %esi
  801afe:	5f                   	pop    %edi
  801aff:	5d                   	pop    %ebp
  801b00:	c3                   	ret    
  801b01:	8d 76 00             	lea    0x0(%esi),%esi
  801b04:	31 ff                	xor    %edi,%edi
  801b06:	31 c0                	xor    %eax,%eax
  801b08:	89 fa                	mov    %edi,%edx
  801b0a:	83 c4 1c             	add    $0x1c,%esp
  801b0d:	5b                   	pop    %ebx
  801b0e:	5e                   	pop    %esi
  801b0f:	5f                   	pop    %edi
  801b10:	5d                   	pop    %ebp
  801b11:	c3                   	ret    
  801b12:	66 90                	xchg   %ax,%ax
  801b14:	89 d8                	mov    %ebx,%eax
  801b16:	f7 f7                	div    %edi
  801b18:	31 ff                	xor    %edi,%edi
  801b1a:	89 fa                	mov    %edi,%edx
  801b1c:	83 c4 1c             	add    $0x1c,%esp
  801b1f:	5b                   	pop    %ebx
  801b20:	5e                   	pop    %esi
  801b21:	5f                   	pop    %edi
  801b22:	5d                   	pop    %ebp
  801b23:	c3                   	ret    
  801b24:	bd 20 00 00 00       	mov    $0x20,%ebp
  801b29:	89 eb                	mov    %ebp,%ebx
  801b2b:	29 fb                	sub    %edi,%ebx
  801b2d:	89 f9                	mov    %edi,%ecx
  801b2f:	d3 e6                	shl    %cl,%esi
  801b31:	89 c5                	mov    %eax,%ebp
  801b33:	88 d9                	mov    %bl,%cl
  801b35:	d3 ed                	shr    %cl,%ebp
  801b37:	89 e9                	mov    %ebp,%ecx
  801b39:	09 f1                	or     %esi,%ecx
  801b3b:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801b3f:	89 f9                	mov    %edi,%ecx
  801b41:	d3 e0                	shl    %cl,%eax
  801b43:	89 c5                	mov    %eax,%ebp
  801b45:	89 d6                	mov    %edx,%esi
  801b47:	88 d9                	mov    %bl,%cl
  801b49:	d3 ee                	shr    %cl,%esi
  801b4b:	89 f9                	mov    %edi,%ecx
  801b4d:	d3 e2                	shl    %cl,%edx
  801b4f:	8b 44 24 08          	mov    0x8(%esp),%eax
  801b53:	88 d9                	mov    %bl,%cl
  801b55:	d3 e8                	shr    %cl,%eax
  801b57:	09 c2                	or     %eax,%edx
  801b59:	89 d0                	mov    %edx,%eax
  801b5b:	89 f2                	mov    %esi,%edx
  801b5d:	f7 74 24 0c          	divl   0xc(%esp)
  801b61:	89 d6                	mov    %edx,%esi
  801b63:	89 c3                	mov    %eax,%ebx
  801b65:	f7 e5                	mul    %ebp
  801b67:	39 d6                	cmp    %edx,%esi
  801b69:	72 19                	jb     801b84 <__udivdi3+0xfc>
  801b6b:	74 0b                	je     801b78 <__udivdi3+0xf0>
  801b6d:	89 d8                	mov    %ebx,%eax
  801b6f:	31 ff                	xor    %edi,%edi
  801b71:	e9 58 ff ff ff       	jmp    801ace <__udivdi3+0x46>
  801b76:	66 90                	xchg   %ax,%ax
  801b78:	8b 54 24 08          	mov    0x8(%esp),%edx
  801b7c:	89 f9                	mov    %edi,%ecx
  801b7e:	d3 e2                	shl    %cl,%edx
  801b80:	39 c2                	cmp    %eax,%edx
  801b82:	73 e9                	jae    801b6d <__udivdi3+0xe5>
  801b84:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801b87:	31 ff                	xor    %edi,%edi
  801b89:	e9 40 ff ff ff       	jmp    801ace <__udivdi3+0x46>
  801b8e:	66 90                	xchg   %ax,%ax
  801b90:	31 c0                	xor    %eax,%eax
  801b92:	e9 37 ff ff ff       	jmp    801ace <__udivdi3+0x46>
  801b97:	90                   	nop

00801b98 <__umoddi3>:
  801b98:	55                   	push   %ebp
  801b99:	57                   	push   %edi
  801b9a:	56                   	push   %esi
  801b9b:	53                   	push   %ebx
  801b9c:	83 ec 1c             	sub    $0x1c,%esp
  801b9f:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801ba3:	8b 74 24 34          	mov    0x34(%esp),%esi
  801ba7:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801bab:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801baf:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801bb3:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801bb7:	89 f3                	mov    %esi,%ebx
  801bb9:	89 fa                	mov    %edi,%edx
  801bbb:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801bbf:	89 34 24             	mov    %esi,(%esp)
  801bc2:	85 c0                	test   %eax,%eax
  801bc4:	75 1a                	jne    801be0 <__umoddi3+0x48>
  801bc6:	39 f7                	cmp    %esi,%edi
  801bc8:	0f 86 a2 00 00 00    	jbe    801c70 <__umoddi3+0xd8>
  801bce:	89 c8                	mov    %ecx,%eax
  801bd0:	89 f2                	mov    %esi,%edx
  801bd2:	f7 f7                	div    %edi
  801bd4:	89 d0                	mov    %edx,%eax
  801bd6:	31 d2                	xor    %edx,%edx
  801bd8:	83 c4 1c             	add    $0x1c,%esp
  801bdb:	5b                   	pop    %ebx
  801bdc:	5e                   	pop    %esi
  801bdd:	5f                   	pop    %edi
  801bde:	5d                   	pop    %ebp
  801bdf:	c3                   	ret    
  801be0:	39 f0                	cmp    %esi,%eax
  801be2:	0f 87 ac 00 00 00    	ja     801c94 <__umoddi3+0xfc>
  801be8:	0f bd e8             	bsr    %eax,%ebp
  801beb:	83 f5 1f             	xor    $0x1f,%ebp
  801bee:	0f 84 ac 00 00 00    	je     801ca0 <__umoddi3+0x108>
  801bf4:	bf 20 00 00 00       	mov    $0x20,%edi
  801bf9:	29 ef                	sub    %ebp,%edi
  801bfb:	89 fe                	mov    %edi,%esi
  801bfd:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801c01:	89 e9                	mov    %ebp,%ecx
  801c03:	d3 e0                	shl    %cl,%eax
  801c05:	89 d7                	mov    %edx,%edi
  801c07:	89 f1                	mov    %esi,%ecx
  801c09:	d3 ef                	shr    %cl,%edi
  801c0b:	09 c7                	or     %eax,%edi
  801c0d:	89 e9                	mov    %ebp,%ecx
  801c0f:	d3 e2                	shl    %cl,%edx
  801c11:	89 14 24             	mov    %edx,(%esp)
  801c14:	89 d8                	mov    %ebx,%eax
  801c16:	d3 e0                	shl    %cl,%eax
  801c18:	89 c2                	mov    %eax,%edx
  801c1a:	8b 44 24 08          	mov    0x8(%esp),%eax
  801c1e:	d3 e0                	shl    %cl,%eax
  801c20:	89 44 24 04          	mov    %eax,0x4(%esp)
  801c24:	8b 44 24 08          	mov    0x8(%esp),%eax
  801c28:	89 f1                	mov    %esi,%ecx
  801c2a:	d3 e8                	shr    %cl,%eax
  801c2c:	09 d0                	or     %edx,%eax
  801c2e:	d3 eb                	shr    %cl,%ebx
  801c30:	89 da                	mov    %ebx,%edx
  801c32:	f7 f7                	div    %edi
  801c34:	89 d3                	mov    %edx,%ebx
  801c36:	f7 24 24             	mull   (%esp)
  801c39:	89 c6                	mov    %eax,%esi
  801c3b:	89 d1                	mov    %edx,%ecx
  801c3d:	39 d3                	cmp    %edx,%ebx
  801c3f:	0f 82 87 00 00 00    	jb     801ccc <__umoddi3+0x134>
  801c45:	0f 84 91 00 00 00    	je     801cdc <__umoddi3+0x144>
  801c4b:	8b 54 24 04          	mov    0x4(%esp),%edx
  801c4f:	29 f2                	sub    %esi,%edx
  801c51:	19 cb                	sbb    %ecx,%ebx
  801c53:	89 d8                	mov    %ebx,%eax
  801c55:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801c59:	d3 e0                	shl    %cl,%eax
  801c5b:	89 e9                	mov    %ebp,%ecx
  801c5d:	d3 ea                	shr    %cl,%edx
  801c5f:	09 d0                	or     %edx,%eax
  801c61:	89 e9                	mov    %ebp,%ecx
  801c63:	d3 eb                	shr    %cl,%ebx
  801c65:	89 da                	mov    %ebx,%edx
  801c67:	83 c4 1c             	add    $0x1c,%esp
  801c6a:	5b                   	pop    %ebx
  801c6b:	5e                   	pop    %esi
  801c6c:	5f                   	pop    %edi
  801c6d:	5d                   	pop    %ebp
  801c6e:	c3                   	ret    
  801c6f:	90                   	nop
  801c70:	89 fd                	mov    %edi,%ebp
  801c72:	85 ff                	test   %edi,%edi
  801c74:	75 0b                	jne    801c81 <__umoddi3+0xe9>
  801c76:	b8 01 00 00 00       	mov    $0x1,%eax
  801c7b:	31 d2                	xor    %edx,%edx
  801c7d:	f7 f7                	div    %edi
  801c7f:	89 c5                	mov    %eax,%ebp
  801c81:	89 f0                	mov    %esi,%eax
  801c83:	31 d2                	xor    %edx,%edx
  801c85:	f7 f5                	div    %ebp
  801c87:	89 c8                	mov    %ecx,%eax
  801c89:	f7 f5                	div    %ebp
  801c8b:	89 d0                	mov    %edx,%eax
  801c8d:	e9 44 ff ff ff       	jmp    801bd6 <__umoddi3+0x3e>
  801c92:	66 90                	xchg   %ax,%ax
  801c94:	89 c8                	mov    %ecx,%eax
  801c96:	89 f2                	mov    %esi,%edx
  801c98:	83 c4 1c             	add    $0x1c,%esp
  801c9b:	5b                   	pop    %ebx
  801c9c:	5e                   	pop    %esi
  801c9d:	5f                   	pop    %edi
  801c9e:	5d                   	pop    %ebp
  801c9f:	c3                   	ret    
  801ca0:	3b 04 24             	cmp    (%esp),%eax
  801ca3:	72 06                	jb     801cab <__umoddi3+0x113>
  801ca5:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801ca9:	77 0f                	ja     801cba <__umoddi3+0x122>
  801cab:	89 f2                	mov    %esi,%edx
  801cad:	29 f9                	sub    %edi,%ecx
  801caf:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801cb3:	89 14 24             	mov    %edx,(%esp)
  801cb6:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801cba:	8b 44 24 04          	mov    0x4(%esp),%eax
  801cbe:	8b 14 24             	mov    (%esp),%edx
  801cc1:	83 c4 1c             	add    $0x1c,%esp
  801cc4:	5b                   	pop    %ebx
  801cc5:	5e                   	pop    %esi
  801cc6:	5f                   	pop    %edi
  801cc7:	5d                   	pop    %ebp
  801cc8:	c3                   	ret    
  801cc9:	8d 76 00             	lea    0x0(%esi),%esi
  801ccc:	2b 04 24             	sub    (%esp),%eax
  801ccf:	19 fa                	sbb    %edi,%edx
  801cd1:	89 d1                	mov    %edx,%ecx
  801cd3:	89 c6                	mov    %eax,%esi
  801cd5:	e9 71 ff ff ff       	jmp    801c4b <__umoddi3+0xb3>
  801cda:	66 90                	xchg   %ax,%ax
  801cdc:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801ce0:	72 ea                	jb     801ccc <__umoddi3+0x134>
  801ce2:	89 d9                	mov    %ebx,%ecx
  801ce4:	e9 62 ff ff ff       	jmp    801c4b <__umoddi3+0xb3>
