
obj/user/fos_add:     file format elf32-i386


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
  800031:	e8 d3 00 00 00       	call   800109 <libmain>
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
  80003b:	83 ec 28             	sub    $0x28,%esp
	int i1=0;
  80003e:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	int i2=0;
  800045:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)

	i1 = strtol("100", NULL, 10);
  80004c:	83 ec 04             	sub    $0x4,%esp
  80004f:	6a 0a                	push   $0xa
  800051:	6a 00                	push   $0x0
  800053:	68 00 1d 80 00       	push   $0x801d00
  800058:	e8 d5 0e 00 00       	call   800f32 <strtol>
  80005d:	83 c4 10             	add    $0x10,%esp
  800060:	89 45 e8             	mov    %eax,-0x18(%ebp)
	i2 = strtol("200", NULL, 10);
  800063:	83 ec 04             	sub    $0x4,%esp
  800066:	6a 0a                	push   $0xa
  800068:	6a 00                	push   $0x0
  80006a:	68 04 1d 80 00       	push   $0x801d04
  80006f:	e8 be 0e 00 00       	call   800f32 <strtol>
  800074:	83 c4 10             	add    $0x10,%esp
  800077:	89 45 e4             	mov    %eax,-0x1c(%ebp)

	cprintf("%@number 1 + number 2 = %d\n", i1+i2);
  80007a:	8b 55 e8             	mov    -0x18(%ebp),%edx
  80007d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800080:	01 d0                	add    %edx,%eax
  800082:	83 ec 08             	sub    $0x8,%esp
  800085:	50                   	push   %eax
  800086:	68 08 1d 80 00       	push   $0x801d08
  80008b:	e8 ba 03 00 00       	call   80044a <cprintf>
  800090:	83 c4 10             	add    $0x10,%esp
	//atomic_cprintf("%@number 1 + number 2 = %d\n",i1+i2);

	int N = 1000000;
  800093:	c7 45 e0 40 42 0f 00 	movl   $0xf4240,-0x20(%ebp)
	int64 sum = 0;
  80009a:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8000a1:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int i = 0; i < N; ++i) {
  8000a8:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  8000af:	eb 0d                	jmp    8000be <_main+0x86>
		sum+=i ;
  8000b1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8000b4:	99                   	cltd   
  8000b5:	01 45 f0             	add    %eax,-0x10(%ebp)
  8000b8:	11 55 f4             	adc    %edx,-0xc(%ebp)
	cprintf("%@number 1 + number 2 = %d\n", i1+i2);
	//atomic_cprintf("%@number 1 + number 2 = %d\n",i1+i2);

	int N = 1000000;
	int64 sum = 0;
	for (int i = 0; i < N; ++i) {
  8000bb:	ff 45 ec             	incl   -0x14(%ebp)
  8000be:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8000c1:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8000c4:	7c eb                	jl     8000b1 <_main+0x79>
		sum+=i ;
	}
	sys_lock_cons();
  8000c6:	e8 d3 12 00 00       	call   80139e <sys_lock_cons>
	{
		cprintf_colored(TEXT_green + TEXTBG_blue, "sum 1->%d = %lld\n", N, sum);
  8000cb:	83 ec 0c             	sub    $0xc,%esp
  8000ce:	ff 75 f4             	pushl  -0xc(%ebp)
  8000d1:	ff 75 f0             	pushl  -0x10(%ebp)
  8000d4:	ff 75 e0             	pushl  -0x20(%ebp)
  8000d7:	68 24 1d 80 00       	push   $0x801d24
  8000dc:	6a 12                	push   $0x12
  8000de:	e8 94 03 00 00       	call   800477 <cprintf_colored>
  8000e3:	83 c4 20             	add    $0x20,%esp
		cprintf_colored(TEXT_magenta + TEXTBG_cyan, "%~sum 1->%d = %lld\n", N, sum);
  8000e6:	83 ec 0c             	sub    $0xc,%esp
  8000e9:	ff 75 f4             	pushl  -0xc(%ebp)
  8000ec:	ff 75 f0             	pushl  -0x10(%ebp)
  8000ef:	ff 75 e0             	pushl  -0x20(%ebp)
  8000f2:	68 36 1d 80 00       	push   $0x801d36
  8000f7:	6a 35                	push   $0x35
  8000f9:	e8 79 03 00 00       	call   800477 <cprintf_colored>
  8000fe:	83 c4 20             	add    $0x20,%esp
	}
	sys_unlock_cons();
  800101:	e8 b2 12 00 00       	call   8013b8 <sys_unlock_cons>
	return;
  800106:	90                   	nop
}
  800107:	c9                   	leave  
  800108:	c3                   	ret    

00800109 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  800109:	55                   	push   %ebp
  80010a:	89 e5                	mov    %esp,%ebp
  80010c:	57                   	push   %edi
  80010d:	56                   	push   %esi
  80010e:	53                   	push   %ebx
  80010f:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  800115:	e8 fc 14 00 00       	call   801616 <sys_getenvindex>
  80011a:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  80011d:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800120:	89 d0                	mov    %edx,%eax
  800122:	c1 e0 03             	shl    $0x3,%eax
  800125:	01 d0                	add    %edx,%eax
  800127:	c1 e0 07             	shl    $0x7,%eax
  80012a:	01 d0                	add    %edx,%eax
  80012c:	c1 e0 02             	shl    $0x2,%eax
  80012f:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800134:	a3 20 30 80 00       	mov    %eax,0x803020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800139:	a1 20 30 80 00       	mov    0x803020,%eax
  80013e:	8a 40 18             	mov    0x18(%eax),%al
  800141:	84 c0                	test   %al,%al
  800143:	74 0d                	je     800152 <libmain+0x49>
		binaryname = myEnv->prog_name;
  800145:	a1 20 30 80 00       	mov    0x803020,%eax
  80014a:	83 c0 18             	add    $0x18,%eax
  80014d:	a3 04 30 80 00       	mov    %eax,0x803004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  800152:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800156:	7e 0a                	jle    800162 <libmain+0x59>
		binaryname = argv[0];
  800158:	8b 45 0c             	mov    0xc(%ebp),%eax
  80015b:	8b 00                	mov    (%eax),%eax
  80015d:	a3 04 30 80 00       	mov    %eax,0x803004

	// call user main routine
	_main(argc, argv);
  800162:	83 ec 08             	sub    $0x8,%esp
  800165:	ff 75 0c             	pushl  0xc(%ebp)
  800168:	ff 75 08             	pushl  0x8(%ebp)
  80016b:	e8 c8 fe ff ff       	call   800038 <_main>
  800170:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  800173:	a1 00 30 80 00       	mov    0x803000,%eax
  800178:	85 c0                	test   %eax,%eax
  80017a:	0f 84 b8 01 00 00    	je     800338 <libmain+0x22f>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800180:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800186:	bb 88 1e 80 00       	mov    $0x801e88,%ebx
  80018b:	ba 0e 00 00 00       	mov    $0xe,%edx
  800190:	89 c7                	mov    %eax,%edi
  800192:	89 de                	mov    %ebx,%esi
  800194:	89 d1                	mov    %edx,%ecx
  800196:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800198:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  80019e:	b9 56 00 00 00       	mov    $0x56,%ecx
  8001a3:	b0 00                	mov    $0x0,%al
  8001a5:	89 d7                	mov    %edx,%edi
  8001a7:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  8001a9:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  8001b0:	8d 45 d8             	lea    -0x28(%ebp),%eax
  8001b3:	83 ec 08             	sub    $0x8,%esp
  8001b6:	50                   	push   %eax
  8001b7:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8001bd:	50                   	push   %eax
  8001be:	e8 53 16 00 00       	call   801816 <sys_utilities>
  8001c3:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8001c6:	e8 d3 11 00 00       	call   80139e <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8001cb:	83 ec 0c             	sub    $0xc,%esp
  8001ce:	68 64 1d 80 00       	push   $0x801d64
  8001d3:	e8 72 02 00 00       	call   80044a <cprintf>
  8001d8:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  8001db:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8001de:	85 c0                	test   %eax,%eax
  8001e0:	74 58                	je     80023a <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8001e2:	e8 4d 16 00 00       	call   801834 <sys_get_optimal_num_faults>
  8001e7:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8001ea:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8001f0:	bb ec 1e 80 00       	mov    $0x801eec,%ebx
  8001f5:	ba 11 00 00 00       	mov    $0x11,%edx
  8001fa:	89 c7                	mov    %eax,%edi
  8001fc:	89 de                	mov    %ebx,%esi
  8001fe:	89 d1                	mov    %edx,%ecx
  800200:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800202:	8d 55 85             	lea    -0x7b(%ebp),%edx
  800205:	b9 53 00 00 00       	mov    $0x53,%ecx
  80020a:	b0 00                	mov    $0x0,%al
  80020c:	89 d7                	mov    %edx,%edi
  80020e:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  800210:	83 ec 08             	sub    $0x8,%esp
  800213:	ff 75 dc             	pushl  -0x24(%ebp)
  800216:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80021c:	50                   	push   %eax
  80021d:	e8 f4 15 00 00       	call   801816 <sys_utilities>
  800222:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800225:	83 ec 08             	sub    $0x8,%esp
  800228:	ff 75 dc             	pushl  -0x24(%ebp)
  80022b:	68 8c 1d 80 00       	push   $0x801d8c
  800230:	e8 15 02 00 00       	call   80044a <cprintf>
  800235:	83 c4 10             	add    $0x10,%esp
  800238:	eb 59                	jmp    800293 <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  80023a:	a1 20 30 80 00       	mov    0x803020,%eax
  80023f:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  800245:	a1 20 30 80 00       	mov    0x803020,%eax
  80024a:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800250:	83 ec 04             	sub    $0x4,%esp
  800253:	52                   	push   %edx
  800254:	50                   	push   %eax
  800255:	68 b0 1d 80 00       	push   $0x801db0
  80025a:	e8 eb 01 00 00       	call   80044a <cprintf>
  80025f:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800262:	a1 20 30 80 00       	mov    0x803020,%eax
  800267:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  80026d:	a1 20 30 80 00       	mov    0x803020,%eax
  800272:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  800278:	a1 20 30 80 00       	mov    0x803020,%eax
  80027d:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  800283:	51                   	push   %ecx
  800284:	52                   	push   %edx
  800285:	50                   	push   %eax
  800286:	68 d8 1d 80 00       	push   $0x801dd8
  80028b:	e8 ba 01 00 00       	call   80044a <cprintf>
  800290:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  800293:	a1 20 30 80 00       	mov    0x803020,%eax
  800298:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  80029e:	83 ec 08             	sub    $0x8,%esp
  8002a1:	50                   	push   %eax
  8002a2:	68 30 1e 80 00       	push   $0x801e30
  8002a7:	e8 9e 01 00 00       	call   80044a <cprintf>
  8002ac:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  8002af:	83 ec 0c             	sub    $0xc,%esp
  8002b2:	68 44 1e 80 00       	push   $0x801e44
  8002b7:	e8 8e 01 00 00       	call   80044a <cprintf>
  8002bc:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  8002bf:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8002c6:	eb 29                	jmp    8002f1 <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  8002c8:	a1 20 30 80 00       	mov    0x803020,%eax
  8002cd:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8002d0:	81 c2 74 04 00 00    	add    $0x474,%edx
  8002d6:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  8002da:	83 ec 04             	sub    $0x4,%esp
  8002dd:	50                   	push   %eax
  8002de:	ff 75 e4             	pushl  -0x1c(%ebp)
  8002e1:	68 5b 1e 80 00       	push   $0x801e5b
  8002e6:	e8 5f 01 00 00       	call   80044a <cprintf>
  8002eb:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8002ee:	ff 45 e4             	incl   -0x1c(%ebp)
  8002f1:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8002f5:	7e d1                	jle    8002c8 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  8002f7:	83 ec 0c             	sub    $0xc,%esp
  8002fa:	68 6a 1e 80 00       	push   $0x801e6a
  8002ff:	e8 46 01 00 00       	call   80044a <cprintf>
  800304:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  800307:	a1 20 30 80 00       	mov    0x803020,%eax
  80030c:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  800312:	83 ec 08             	sub    $0x8,%esp
  800315:	50                   	push   %eax
  800316:	68 6e 1e 80 00       	push   $0x801e6e
  80031b:	e8 2a 01 00 00       	call   80044a <cprintf>
  800320:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800323:	83 ec 0c             	sub    $0xc,%esp
  800326:	68 64 1d 80 00       	push   $0x801d64
  80032b:	e8 1a 01 00 00       	call   80044a <cprintf>
  800330:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800333:	e8 80 10 00 00       	call   8013b8 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800338:	e8 1f 00 00 00       	call   80035c <exit>
}
  80033d:	90                   	nop
  80033e:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800341:	5b                   	pop    %ebx
  800342:	5e                   	pop    %esi
  800343:	5f                   	pop    %edi
  800344:	5d                   	pop    %ebp
  800345:	c3                   	ret    

00800346 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800346:	55                   	push   %ebp
  800347:	89 e5                	mov    %esp,%ebp
  800349:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  80034c:	83 ec 0c             	sub    $0xc,%esp
  80034f:	6a 00                	push   $0x0
  800351:	e8 8c 12 00 00       	call   8015e2 <sys_destroy_env>
  800356:	83 c4 10             	add    $0x10,%esp
}
  800359:	90                   	nop
  80035a:	c9                   	leave  
  80035b:	c3                   	ret    

0080035c <exit>:

void
exit(void)
{
  80035c:	55                   	push   %ebp
  80035d:	89 e5                	mov    %esp,%ebp
  80035f:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800362:	e8 e1 12 00 00       	call   801648 <sys_exit_env>
}
  800367:	90                   	nop
  800368:	c9                   	leave  
  800369:	c3                   	ret    

0080036a <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  80036a:	55                   	push   %ebp
  80036b:	89 e5                	mov    %esp,%ebp
  80036d:	53                   	push   %ebx
  80036e:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800371:	8b 45 0c             	mov    0xc(%ebp),%eax
  800374:	8b 00                	mov    (%eax),%eax
  800376:	8d 48 01             	lea    0x1(%eax),%ecx
  800379:	8b 55 0c             	mov    0xc(%ebp),%edx
  80037c:	89 0a                	mov    %ecx,(%edx)
  80037e:	8b 55 08             	mov    0x8(%ebp),%edx
  800381:	88 d1                	mov    %dl,%cl
  800383:	8b 55 0c             	mov    0xc(%ebp),%edx
  800386:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  80038a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80038d:	8b 00                	mov    (%eax),%eax
  80038f:	3d ff 00 00 00       	cmp    $0xff,%eax
  800394:	75 30                	jne    8003c6 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800396:	8b 15 a8 31 a0 00    	mov    0xa031a8,%edx
  80039c:	a0 40 30 80 00       	mov    0x803040,%al
  8003a1:	0f b6 c0             	movzbl %al,%eax
  8003a4:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8003a7:	8b 09                	mov    (%ecx),%ecx
  8003a9:	89 cb                	mov    %ecx,%ebx
  8003ab:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8003ae:	83 c1 08             	add    $0x8,%ecx
  8003b1:	52                   	push   %edx
  8003b2:	50                   	push   %eax
  8003b3:	53                   	push   %ebx
  8003b4:	51                   	push   %ecx
  8003b5:	e8 a0 0f 00 00       	call   80135a <sys_cputs>
  8003ba:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  8003bd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003c0:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  8003c6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003c9:	8b 40 04             	mov    0x4(%eax),%eax
  8003cc:	8d 50 01             	lea    0x1(%eax),%edx
  8003cf:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003d2:	89 50 04             	mov    %edx,0x4(%eax)
}
  8003d5:	90                   	nop
  8003d6:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8003d9:	c9                   	leave  
  8003da:	c3                   	ret    

008003db <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  8003db:	55                   	push   %ebp
  8003dc:	89 e5                	mov    %esp,%ebp
  8003de:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  8003e4:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  8003eb:	00 00 00 
	b.cnt = 0;
  8003ee:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  8003f5:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  8003f8:	ff 75 0c             	pushl  0xc(%ebp)
  8003fb:	ff 75 08             	pushl  0x8(%ebp)
  8003fe:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800404:	50                   	push   %eax
  800405:	68 6a 03 80 00       	push   $0x80036a
  80040a:	e8 5a 02 00 00       	call   800669 <vprintfmt>
  80040f:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800412:	8b 15 a8 31 a0 00    	mov    0xa031a8,%edx
  800418:	a0 40 30 80 00       	mov    0x803040,%al
  80041d:	0f b6 c0             	movzbl %al,%eax
  800420:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800426:	52                   	push   %edx
  800427:	50                   	push   %eax
  800428:	51                   	push   %ecx
  800429:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80042f:	83 c0 08             	add    $0x8,%eax
  800432:	50                   	push   %eax
  800433:	e8 22 0f 00 00       	call   80135a <sys_cputs>
  800438:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  80043b:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  800442:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800448:	c9                   	leave  
  800449:	c3                   	ret    

0080044a <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  80044a:	55                   	push   %ebp
  80044b:	89 e5                	mov    %esp,%ebp
  80044d:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800450:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  800457:	8d 45 0c             	lea    0xc(%ebp),%eax
  80045a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  80045d:	8b 45 08             	mov    0x8(%ebp),%eax
  800460:	83 ec 08             	sub    $0x8,%esp
  800463:	ff 75 f4             	pushl  -0xc(%ebp)
  800466:	50                   	push   %eax
  800467:	e8 6f ff ff ff       	call   8003db <vcprintf>
  80046c:	83 c4 10             	add    $0x10,%esp
  80046f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800472:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800475:	c9                   	leave  
  800476:	c3                   	ret    

00800477 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800477:	55                   	push   %ebp
  800478:	89 e5                	mov    %esp,%ebp
  80047a:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80047d:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800484:	8b 45 08             	mov    0x8(%ebp),%eax
  800487:	c1 e0 08             	shl    $0x8,%eax
  80048a:	a3 a8 31 a0 00       	mov    %eax,0xa031a8
	va_start(ap, fmt);
  80048f:	8d 45 0c             	lea    0xc(%ebp),%eax
  800492:	83 c0 04             	add    $0x4,%eax
  800495:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800498:	8b 45 0c             	mov    0xc(%ebp),%eax
  80049b:	83 ec 08             	sub    $0x8,%esp
  80049e:	ff 75 f4             	pushl  -0xc(%ebp)
  8004a1:	50                   	push   %eax
  8004a2:	e8 34 ff ff ff       	call   8003db <vcprintf>
  8004a7:	83 c4 10             	add    $0x10,%esp
  8004aa:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  8004ad:	c7 05 a8 31 a0 00 00 	movl   $0x700,0xa031a8
  8004b4:	07 00 00 

	return cnt;
  8004b7:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8004ba:	c9                   	leave  
  8004bb:	c3                   	ret    

008004bc <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  8004bc:	55                   	push   %ebp
  8004bd:	89 e5                	mov    %esp,%ebp
  8004bf:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  8004c2:	e8 d7 0e 00 00       	call   80139e <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  8004c7:	8d 45 0c             	lea    0xc(%ebp),%eax
  8004ca:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  8004cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8004d0:	83 ec 08             	sub    $0x8,%esp
  8004d3:	ff 75 f4             	pushl  -0xc(%ebp)
  8004d6:	50                   	push   %eax
  8004d7:	e8 ff fe ff ff       	call   8003db <vcprintf>
  8004dc:	83 c4 10             	add    $0x10,%esp
  8004df:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  8004e2:	e8 d1 0e 00 00       	call   8013b8 <sys_unlock_cons>
	return cnt;
  8004e7:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8004ea:	c9                   	leave  
  8004eb:	c3                   	ret    

008004ec <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  8004ec:	55                   	push   %ebp
  8004ed:	89 e5                	mov    %esp,%ebp
  8004ef:	53                   	push   %ebx
  8004f0:	83 ec 14             	sub    $0x14,%esp
  8004f3:	8b 45 10             	mov    0x10(%ebp),%eax
  8004f6:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8004f9:	8b 45 14             	mov    0x14(%ebp),%eax
  8004fc:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  8004ff:	8b 45 18             	mov    0x18(%ebp),%eax
  800502:	ba 00 00 00 00       	mov    $0x0,%edx
  800507:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80050a:	77 55                	ja     800561 <printnum+0x75>
  80050c:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80050f:	72 05                	jb     800516 <printnum+0x2a>
  800511:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800514:	77 4b                	ja     800561 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800516:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800519:	8d 58 ff             	lea    -0x1(%eax),%ebx
  80051c:	8b 45 18             	mov    0x18(%ebp),%eax
  80051f:	ba 00 00 00 00       	mov    $0x0,%edx
  800524:	52                   	push   %edx
  800525:	50                   	push   %eax
  800526:	ff 75 f4             	pushl  -0xc(%ebp)
  800529:	ff 75 f0             	pushl  -0x10(%ebp)
  80052c:	e8 5f 15 00 00       	call   801a90 <__udivdi3>
  800531:	83 c4 10             	add    $0x10,%esp
  800534:	83 ec 04             	sub    $0x4,%esp
  800537:	ff 75 20             	pushl  0x20(%ebp)
  80053a:	53                   	push   %ebx
  80053b:	ff 75 18             	pushl  0x18(%ebp)
  80053e:	52                   	push   %edx
  80053f:	50                   	push   %eax
  800540:	ff 75 0c             	pushl  0xc(%ebp)
  800543:	ff 75 08             	pushl  0x8(%ebp)
  800546:	e8 a1 ff ff ff       	call   8004ec <printnum>
  80054b:	83 c4 20             	add    $0x20,%esp
  80054e:	eb 1a                	jmp    80056a <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800550:	83 ec 08             	sub    $0x8,%esp
  800553:	ff 75 0c             	pushl  0xc(%ebp)
  800556:	ff 75 20             	pushl  0x20(%ebp)
  800559:	8b 45 08             	mov    0x8(%ebp),%eax
  80055c:	ff d0                	call   *%eax
  80055e:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800561:	ff 4d 1c             	decl   0x1c(%ebp)
  800564:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800568:	7f e6                	jg     800550 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  80056a:	8b 4d 18             	mov    0x18(%ebp),%ecx
  80056d:	bb 00 00 00 00       	mov    $0x0,%ebx
  800572:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800575:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800578:	53                   	push   %ebx
  800579:	51                   	push   %ecx
  80057a:	52                   	push   %edx
  80057b:	50                   	push   %eax
  80057c:	e8 1f 16 00 00       	call   801ba0 <__umoddi3>
  800581:	83 c4 10             	add    $0x10,%esp
  800584:	05 74 21 80 00       	add    $0x802174,%eax
  800589:	8a 00                	mov    (%eax),%al
  80058b:	0f be c0             	movsbl %al,%eax
  80058e:	83 ec 08             	sub    $0x8,%esp
  800591:	ff 75 0c             	pushl  0xc(%ebp)
  800594:	50                   	push   %eax
  800595:	8b 45 08             	mov    0x8(%ebp),%eax
  800598:	ff d0                	call   *%eax
  80059a:	83 c4 10             	add    $0x10,%esp
}
  80059d:	90                   	nop
  80059e:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8005a1:	c9                   	leave  
  8005a2:	c3                   	ret    

008005a3 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  8005a3:	55                   	push   %ebp
  8005a4:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8005a6:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8005aa:	7e 1c                	jle    8005c8 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  8005ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8005af:	8b 00                	mov    (%eax),%eax
  8005b1:	8d 50 08             	lea    0x8(%eax),%edx
  8005b4:	8b 45 08             	mov    0x8(%ebp),%eax
  8005b7:	89 10                	mov    %edx,(%eax)
  8005b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8005bc:	8b 00                	mov    (%eax),%eax
  8005be:	83 e8 08             	sub    $0x8,%eax
  8005c1:	8b 50 04             	mov    0x4(%eax),%edx
  8005c4:	8b 00                	mov    (%eax),%eax
  8005c6:	eb 40                	jmp    800608 <getuint+0x65>
	else if (lflag)
  8005c8:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8005cc:	74 1e                	je     8005ec <getuint+0x49>
		return va_arg(*ap, unsigned long);
  8005ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8005d1:	8b 00                	mov    (%eax),%eax
  8005d3:	8d 50 04             	lea    0x4(%eax),%edx
  8005d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8005d9:	89 10                	mov    %edx,(%eax)
  8005db:	8b 45 08             	mov    0x8(%ebp),%eax
  8005de:	8b 00                	mov    (%eax),%eax
  8005e0:	83 e8 04             	sub    $0x4,%eax
  8005e3:	8b 00                	mov    (%eax),%eax
  8005e5:	ba 00 00 00 00       	mov    $0x0,%edx
  8005ea:	eb 1c                	jmp    800608 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  8005ec:	8b 45 08             	mov    0x8(%ebp),%eax
  8005ef:	8b 00                	mov    (%eax),%eax
  8005f1:	8d 50 04             	lea    0x4(%eax),%edx
  8005f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8005f7:	89 10                	mov    %edx,(%eax)
  8005f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8005fc:	8b 00                	mov    (%eax),%eax
  8005fe:	83 e8 04             	sub    $0x4,%eax
  800601:	8b 00                	mov    (%eax),%eax
  800603:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800608:	5d                   	pop    %ebp
  800609:	c3                   	ret    

0080060a <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  80060a:	55                   	push   %ebp
  80060b:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80060d:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800611:	7e 1c                	jle    80062f <getint+0x25>
		return va_arg(*ap, long long);
  800613:	8b 45 08             	mov    0x8(%ebp),%eax
  800616:	8b 00                	mov    (%eax),%eax
  800618:	8d 50 08             	lea    0x8(%eax),%edx
  80061b:	8b 45 08             	mov    0x8(%ebp),%eax
  80061e:	89 10                	mov    %edx,(%eax)
  800620:	8b 45 08             	mov    0x8(%ebp),%eax
  800623:	8b 00                	mov    (%eax),%eax
  800625:	83 e8 08             	sub    $0x8,%eax
  800628:	8b 50 04             	mov    0x4(%eax),%edx
  80062b:	8b 00                	mov    (%eax),%eax
  80062d:	eb 38                	jmp    800667 <getint+0x5d>
	else if (lflag)
  80062f:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800633:	74 1a                	je     80064f <getint+0x45>
		return va_arg(*ap, long);
  800635:	8b 45 08             	mov    0x8(%ebp),%eax
  800638:	8b 00                	mov    (%eax),%eax
  80063a:	8d 50 04             	lea    0x4(%eax),%edx
  80063d:	8b 45 08             	mov    0x8(%ebp),%eax
  800640:	89 10                	mov    %edx,(%eax)
  800642:	8b 45 08             	mov    0x8(%ebp),%eax
  800645:	8b 00                	mov    (%eax),%eax
  800647:	83 e8 04             	sub    $0x4,%eax
  80064a:	8b 00                	mov    (%eax),%eax
  80064c:	99                   	cltd   
  80064d:	eb 18                	jmp    800667 <getint+0x5d>
	else
		return va_arg(*ap, int);
  80064f:	8b 45 08             	mov    0x8(%ebp),%eax
  800652:	8b 00                	mov    (%eax),%eax
  800654:	8d 50 04             	lea    0x4(%eax),%edx
  800657:	8b 45 08             	mov    0x8(%ebp),%eax
  80065a:	89 10                	mov    %edx,(%eax)
  80065c:	8b 45 08             	mov    0x8(%ebp),%eax
  80065f:	8b 00                	mov    (%eax),%eax
  800661:	83 e8 04             	sub    $0x4,%eax
  800664:	8b 00                	mov    (%eax),%eax
  800666:	99                   	cltd   
}
  800667:	5d                   	pop    %ebp
  800668:	c3                   	ret    

00800669 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800669:	55                   	push   %ebp
  80066a:	89 e5                	mov    %esp,%ebp
  80066c:	56                   	push   %esi
  80066d:	53                   	push   %ebx
  80066e:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800671:	eb 17                	jmp    80068a <vprintfmt+0x21>
			if (ch == '\0')
  800673:	85 db                	test   %ebx,%ebx
  800675:	0f 84 c1 03 00 00    	je     800a3c <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  80067b:	83 ec 08             	sub    $0x8,%esp
  80067e:	ff 75 0c             	pushl  0xc(%ebp)
  800681:	53                   	push   %ebx
  800682:	8b 45 08             	mov    0x8(%ebp),%eax
  800685:	ff d0                	call   *%eax
  800687:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  80068a:	8b 45 10             	mov    0x10(%ebp),%eax
  80068d:	8d 50 01             	lea    0x1(%eax),%edx
  800690:	89 55 10             	mov    %edx,0x10(%ebp)
  800693:	8a 00                	mov    (%eax),%al
  800695:	0f b6 d8             	movzbl %al,%ebx
  800698:	83 fb 25             	cmp    $0x25,%ebx
  80069b:	75 d6                	jne    800673 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  80069d:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  8006a1:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  8006a8:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  8006af:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  8006b6:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  8006bd:	8b 45 10             	mov    0x10(%ebp),%eax
  8006c0:	8d 50 01             	lea    0x1(%eax),%edx
  8006c3:	89 55 10             	mov    %edx,0x10(%ebp)
  8006c6:	8a 00                	mov    (%eax),%al
  8006c8:	0f b6 d8             	movzbl %al,%ebx
  8006cb:	8d 43 dd             	lea    -0x23(%ebx),%eax
  8006ce:	83 f8 5b             	cmp    $0x5b,%eax
  8006d1:	0f 87 3d 03 00 00    	ja     800a14 <vprintfmt+0x3ab>
  8006d7:	8b 04 85 98 21 80 00 	mov    0x802198(,%eax,4),%eax
  8006de:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  8006e0:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  8006e4:	eb d7                	jmp    8006bd <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  8006e6:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  8006ea:	eb d1                	jmp    8006bd <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8006ec:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  8006f3:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8006f6:	89 d0                	mov    %edx,%eax
  8006f8:	c1 e0 02             	shl    $0x2,%eax
  8006fb:	01 d0                	add    %edx,%eax
  8006fd:	01 c0                	add    %eax,%eax
  8006ff:	01 d8                	add    %ebx,%eax
  800701:	83 e8 30             	sub    $0x30,%eax
  800704:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800707:	8b 45 10             	mov    0x10(%ebp),%eax
  80070a:	8a 00                	mov    (%eax),%al
  80070c:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  80070f:	83 fb 2f             	cmp    $0x2f,%ebx
  800712:	7e 3e                	jle    800752 <vprintfmt+0xe9>
  800714:	83 fb 39             	cmp    $0x39,%ebx
  800717:	7f 39                	jg     800752 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800719:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  80071c:	eb d5                	jmp    8006f3 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  80071e:	8b 45 14             	mov    0x14(%ebp),%eax
  800721:	83 c0 04             	add    $0x4,%eax
  800724:	89 45 14             	mov    %eax,0x14(%ebp)
  800727:	8b 45 14             	mov    0x14(%ebp),%eax
  80072a:	83 e8 04             	sub    $0x4,%eax
  80072d:	8b 00                	mov    (%eax),%eax
  80072f:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800732:	eb 1f                	jmp    800753 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800734:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800738:	79 83                	jns    8006bd <vprintfmt+0x54>
				width = 0;
  80073a:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800741:	e9 77 ff ff ff       	jmp    8006bd <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800746:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  80074d:	e9 6b ff ff ff       	jmp    8006bd <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800752:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800753:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800757:	0f 89 60 ff ff ff    	jns    8006bd <vprintfmt+0x54>
				width = precision, precision = -1;
  80075d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800760:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800763:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  80076a:	e9 4e ff ff ff       	jmp    8006bd <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  80076f:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800772:	e9 46 ff ff ff       	jmp    8006bd <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800777:	8b 45 14             	mov    0x14(%ebp),%eax
  80077a:	83 c0 04             	add    $0x4,%eax
  80077d:	89 45 14             	mov    %eax,0x14(%ebp)
  800780:	8b 45 14             	mov    0x14(%ebp),%eax
  800783:	83 e8 04             	sub    $0x4,%eax
  800786:	8b 00                	mov    (%eax),%eax
  800788:	83 ec 08             	sub    $0x8,%esp
  80078b:	ff 75 0c             	pushl  0xc(%ebp)
  80078e:	50                   	push   %eax
  80078f:	8b 45 08             	mov    0x8(%ebp),%eax
  800792:	ff d0                	call   *%eax
  800794:	83 c4 10             	add    $0x10,%esp
			break;
  800797:	e9 9b 02 00 00       	jmp    800a37 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  80079c:	8b 45 14             	mov    0x14(%ebp),%eax
  80079f:	83 c0 04             	add    $0x4,%eax
  8007a2:	89 45 14             	mov    %eax,0x14(%ebp)
  8007a5:	8b 45 14             	mov    0x14(%ebp),%eax
  8007a8:	83 e8 04             	sub    $0x4,%eax
  8007ab:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  8007ad:	85 db                	test   %ebx,%ebx
  8007af:	79 02                	jns    8007b3 <vprintfmt+0x14a>
				err = -err;
  8007b1:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  8007b3:	83 fb 64             	cmp    $0x64,%ebx
  8007b6:	7f 0b                	jg     8007c3 <vprintfmt+0x15a>
  8007b8:	8b 34 9d e0 1f 80 00 	mov    0x801fe0(,%ebx,4),%esi
  8007bf:	85 f6                	test   %esi,%esi
  8007c1:	75 19                	jne    8007dc <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  8007c3:	53                   	push   %ebx
  8007c4:	68 85 21 80 00       	push   $0x802185
  8007c9:	ff 75 0c             	pushl  0xc(%ebp)
  8007cc:	ff 75 08             	pushl  0x8(%ebp)
  8007cf:	e8 70 02 00 00       	call   800a44 <printfmt>
  8007d4:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  8007d7:	e9 5b 02 00 00       	jmp    800a37 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  8007dc:	56                   	push   %esi
  8007dd:	68 8e 21 80 00       	push   $0x80218e
  8007e2:	ff 75 0c             	pushl  0xc(%ebp)
  8007e5:	ff 75 08             	pushl  0x8(%ebp)
  8007e8:	e8 57 02 00 00       	call   800a44 <printfmt>
  8007ed:	83 c4 10             	add    $0x10,%esp
			break;
  8007f0:	e9 42 02 00 00       	jmp    800a37 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  8007f5:	8b 45 14             	mov    0x14(%ebp),%eax
  8007f8:	83 c0 04             	add    $0x4,%eax
  8007fb:	89 45 14             	mov    %eax,0x14(%ebp)
  8007fe:	8b 45 14             	mov    0x14(%ebp),%eax
  800801:	83 e8 04             	sub    $0x4,%eax
  800804:	8b 30                	mov    (%eax),%esi
  800806:	85 f6                	test   %esi,%esi
  800808:	75 05                	jne    80080f <vprintfmt+0x1a6>
				p = "(null)";
  80080a:	be 91 21 80 00       	mov    $0x802191,%esi
			if (width > 0 && padc != '-')
  80080f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800813:	7e 6d                	jle    800882 <vprintfmt+0x219>
  800815:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800819:	74 67                	je     800882 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  80081b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80081e:	83 ec 08             	sub    $0x8,%esp
  800821:	50                   	push   %eax
  800822:	56                   	push   %esi
  800823:	e8 1e 03 00 00       	call   800b46 <strnlen>
  800828:	83 c4 10             	add    $0x10,%esp
  80082b:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  80082e:	eb 16                	jmp    800846 <vprintfmt+0x1dd>
					putch(padc, putdat);
  800830:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800834:	83 ec 08             	sub    $0x8,%esp
  800837:	ff 75 0c             	pushl  0xc(%ebp)
  80083a:	50                   	push   %eax
  80083b:	8b 45 08             	mov    0x8(%ebp),%eax
  80083e:	ff d0                	call   *%eax
  800840:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800843:	ff 4d e4             	decl   -0x1c(%ebp)
  800846:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80084a:	7f e4                	jg     800830 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  80084c:	eb 34                	jmp    800882 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  80084e:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800852:	74 1c                	je     800870 <vprintfmt+0x207>
  800854:	83 fb 1f             	cmp    $0x1f,%ebx
  800857:	7e 05                	jle    80085e <vprintfmt+0x1f5>
  800859:	83 fb 7e             	cmp    $0x7e,%ebx
  80085c:	7e 12                	jle    800870 <vprintfmt+0x207>
					putch('?', putdat);
  80085e:	83 ec 08             	sub    $0x8,%esp
  800861:	ff 75 0c             	pushl  0xc(%ebp)
  800864:	6a 3f                	push   $0x3f
  800866:	8b 45 08             	mov    0x8(%ebp),%eax
  800869:	ff d0                	call   *%eax
  80086b:	83 c4 10             	add    $0x10,%esp
  80086e:	eb 0f                	jmp    80087f <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800870:	83 ec 08             	sub    $0x8,%esp
  800873:	ff 75 0c             	pushl  0xc(%ebp)
  800876:	53                   	push   %ebx
  800877:	8b 45 08             	mov    0x8(%ebp),%eax
  80087a:	ff d0                	call   *%eax
  80087c:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  80087f:	ff 4d e4             	decl   -0x1c(%ebp)
  800882:	89 f0                	mov    %esi,%eax
  800884:	8d 70 01             	lea    0x1(%eax),%esi
  800887:	8a 00                	mov    (%eax),%al
  800889:	0f be d8             	movsbl %al,%ebx
  80088c:	85 db                	test   %ebx,%ebx
  80088e:	74 24                	je     8008b4 <vprintfmt+0x24b>
  800890:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800894:	78 b8                	js     80084e <vprintfmt+0x1e5>
  800896:	ff 4d e0             	decl   -0x20(%ebp)
  800899:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80089d:	79 af                	jns    80084e <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  80089f:	eb 13                	jmp    8008b4 <vprintfmt+0x24b>
				putch(' ', putdat);
  8008a1:	83 ec 08             	sub    $0x8,%esp
  8008a4:	ff 75 0c             	pushl  0xc(%ebp)
  8008a7:	6a 20                	push   $0x20
  8008a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8008ac:	ff d0                	call   *%eax
  8008ae:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8008b1:	ff 4d e4             	decl   -0x1c(%ebp)
  8008b4:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8008b8:	7f e7                	jg     8008a1 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  8008ba:	e9 78 01 00 00       	jmp    800a37 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  8008bf:	83 ec 08             	sub    $0x8,%esp
  8008c2:	ff 75 e8             	pushl  -0x18(%ebp)
  8008c5:	8d 45 14             	lea    0x14(%ebp),%eax
  8008c8:	50                   	push   %eax
  8008c9:	e8 3c fd ff ff       	call   80060a <getint>
  8008ce:	83 c4 10             	add    $0x10,%esp
  8008d1:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8008d4:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  8008d7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8008da:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8008dd:	85 d2                	test   %edx,%edx
  8008df:	79 23                	jns    800904 <vprintfmt+0x29b>
				putch('-', putdat);
  8008e1:	83 ec 08             	sub    $0x8,%esp
  8008e4:	ff 75 0c             	pushl  0xc(%ebp)
  8008e7:	6a 2d                	push   $0x2d
  8008e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8008ec:	ff d0                	call   *%eax
  8008ee:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  8008f1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8008f4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8008f7:	f7 d8                	neg    %eax
  8008f9:	83 d2 00             	adc    $0x0,%edx
  8008fc:	f7 da                	neg    %edx
  8008fe:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800901:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800904:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80090b:	e9 bc 00 00 00       	jmp    8009cc <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800910:	83 ec 08             	sub    $0x8,%esp
  800913:	ff 75 e8             	pushl  -0x18(%ebp)
  800916:	8d 45 14             	lea    0x14(%ebp),%eax
  800919:	50                   	push   %eax
  80091a:	e8 84 fc ff ff       	call   8005a3 <getuint>
  80091f:	83 c4 10             	add    $0x10,%esp
  800922:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800925:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800928:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80092f:	e9 98 00 00 00       	jmp    8009cc <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800934:	83 ec 08             	sub    $0x8,%esp
  800937:	ff 75 0c             	pushl  0xc(%ebp)
  80093a:	6a 58                	push   $0x58
  80093c:	8b 45 08             	mov    0x8(%ebp),%eax
  80093f:	ff d0                	call   *%eax
  800941:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800944:	83 ec 08             	sub    $0x8,%esp
  800947:	ff 75 0c             	pushl  0xc(%ebp)
  80094a:	6a 58                	push   $0x58
  80094c:	8b 45 08             	mov    0x8(%ebp),%eax
  80094f:	ff d0                	call   *%eax
  800951:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800954:	83 ec 08             	sub    $0x8,%esp
  800957:	ff 75 0c             	pushl  0xc(%ebp)
  80095a:	6a 58                	push   $0x58
  80095c:	8b 45 08             	mov    0x8(%ebp),%eax
  80095f:	ff d0                	call   *%eax
  800961:	83 c4 10             	add    $0x10,%esp
			break;
  800964:	e9 ce 00 00 00       	jmp    800a37 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800969:	83 ec 08             	sub    $0x8,%esp
  80096c:	ff 75 0c             	pushl  0xc(%ebp)
  80096f:	6a 30                	push   $0x30
  800971:	8b 45 08             	mov    0x8(%ebp),%eax
  800974:	ff d0                	call   *%eax
  800976:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800979:	83 ec 08             	sub    $0x8,%esp
  80097c:	ff 75 0c             	pushl  0xc(%ebp)
  80097f:	6a 78                	push   $0x78
  800981:	8b 45 08             	mov    0x8(%ebp),%eax
  800984:	ff d0                	call   *%eax
  800986:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800989:	8b 45 14             	mov    0x14(%ebp),%eax
  80098c:	83 c0 04             	add    $0x4,%eax
  80098f:	89 45 14             	mov    %eax,0x14(%ebp)
  800992:	8b 45 14             	mov    0x14(%ebp),%eax
  800995:	83 e8 04             	sub    $0x4,%eax
  800998:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  80099a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80099d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  8009a4:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  8009ab:	eb 1f                	jmp    8009cc <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  8009ad:	83 ec 08             	sub    $0x8,%esp
  8009b0:	ff 75 e8             	pushl  -0x18(%ebp)
  8009b3:	8d 45 14             	lea    0x14(%ebp),%eax
  8009b6:	50                   	push   %eax
  8009b7:	e8 e7 fb ff ff       	call   8005a3 <getuint>
  8009bc:	83 c4 10             	add    $0x10,%esp
  8009bf:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8009c2:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  8009c5:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  8009cc:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  8009d0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8009d3:	83 ec 04             	sub    $0x4,%esp
  8009d6:	52                   	push   %edx
  8009d7:	ff 75 e4             	pushl  -0x1c(%ebp)
  8009da:	50                   	push   %eax
  8009db:	ff 75 f4             	pushl  -0xc(%ebp)
  8009de:	ff 75 f0             	pushl  -0x10(%ebp)
  8009e1:	ff 75 0c             	pushl  0xc(%ebp)
  8009e4:	ff 75 08             	pushl  0x8(%ebp)
  8009e7:	e8 00 fb ff ff       	call   8004ec <printnum>
  8009ec:	83 c4 20             	add    $0x20,%esp
			break;
  8009ef:	eb 46                	jmp    800a37 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  8009f1:	83 ec 08             	sub    $0x8,%esp
  8009f4:	ff 75 0c             	pushl  0xc(%ebp)
  8009f7:	53                   	push   %ebx
  8009f8:	8b 45 08             	mov    0x8(%ebp),%eax
  8009fb:	ff d0                	call   *%eax
  8009fd:	83 c4 10             	add    $0x10,%esp
			break;
  800a00:	eb 35                	jmp    800a37 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800a02:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  800a09:	eb 2c                	jmp    800a37 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800a0b:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  800a12:	eb 23                	jmp    800a37 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800a14:	83 ec 08             	sub    $0x8,%esp
  800a17:	ff 75 0c             	pushl  0xc(%ebp)
  800a1a:	6a 25                	push   $0x25
  800a1c:	8b 45 08             	mov    0x8(%ebp),%eax
  800a1f:	ff d0                	call   *%eax
  800a21:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800a24:	ff 4d 10             	decl   0x10(%ebp)
  800a27:	eb 03                	jmp    800a2c <vprintfmt+0x3c3>
  800a29:	ff 4d 10             	decl   0x10(%ebp)
  800a2c:	8b 45 10             	mov    0x10(%ebp),%eax
  800a2f:	48                   	dec    %eax
  800a30:	8a 00                	mov    (%eax),%al
  800a32:	3c 25                	cmp    $0x25,%al
  800a34:	75 f3                	jne    800a29 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800a36:	90                   	nop
		}
	}
  800a37:	e9 35 fc ff ff       	jmp    800671 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800a3c:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800a3d:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800a40:	5b                   	pop    %ebx
  800a41:	5e                   	pop    %esi
  800a42:	5d                   	pop    %ebp
  800a43:	c3                   	ret    

00800a44 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800a44:	55                   	push   %ebp
  800a45:	89 e5                	mov    %esp,%ebp
  800a47:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800a4a:	8d 45 10             	lea    0x10(%ebp),%eax
  800a4d:	83 c0 04             	add    $0x4,%eax
  800a50:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800a53:	8b 45 10             	mov    0x10(%ebp),%eax
  800a56:	ff 75 f4             	pushl  -0xc(%ebp)
  800a59:	50                   	push   %eax
  800a5a:	ff 75 0c             	pushl  0xc(%ebp)
  800a5d:	ff 75 08             	pushl  0x8(%ebp)
  800a60:	e8 04 fc ff ff       	call   800669 <vprintfmt>
  800a65:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800a68:	90                   	nop
  800a69:	c9                   	leave  
  800a6a:	c3                   	ret    

00800a6b <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800a6b:	55                   	push   %ebp
  800a6c:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800a6e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a71:	8b 40 08             	mov    0x8(%eax),%eax
  800a74:	8d 50 01             	lea    0x1(%eax),%edx
  800a77:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a7a:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800a7d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a80:	8b 10                	mov    (%eax),%edx
  800a82:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a85:	8b 40 04             	mov    0x4(%eax),%eax
  800a88:	39 c2                	cmp    %eax,%edx
  800a8a:	73 12                	jae    800a9e <sprintputch+0x33>
		*b->buf++ = ch;
  800a8c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a8f:	8b 00                	mov    (%eax),%eax
  800a91:	8d 48 01             	lea    0x1(%eax),%ecx
  800a94:	8b 55 0c             	mov    0xc(%ebp),%edx
  800a97:	89 0a                	mov    %ecx,(%edx)
  800a99:	8b 55 08             	mov    0x8(%ebp),%edx
  800a9c:	88 10                	mov    %dl,(%eax)
}
  800a9e:	90                   	nop
  800a9f:	5d                   	pop    %ebp
  800aa0:	c3                   	ret    

00800aa1 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800aa1:	55                   	push   %ebp
  800aa2:	89 e5                	mov    %esp,%ebp
  800aa4:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800aa7:	8b 45 08             	mov    0x8(%ebp),%eax
  800aaa:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800aad:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ab0:	8d 50 ff             	lea    -0x1(%eax),%edx
  800ab3:	8b 45 08             	mov    0x8(%ebp),%eax
  800ab6:	01 d0                	add    %edx,%eax
  800ab8:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800abb:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800ac2:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800ac6:	74 06                	je     800ace <vsnprintf+0x2d>
  800ac8:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800acc:	7f 07                	jg     800ad5 <vsnprintf+0x34>
		return -E_INVAL;
  800ace:	b8 03 00 00 00       	mov    $0x3,%eax
  800ad3:	eb 20                	jmp    800af5 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800ad5:	ff 75 14             	pushl  0x14(%ebp)
  800ad8:	ff 75 10             	pushl  0x10(%ebp)
  800adb:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800ade:	50                   	push   %eax
  800adf:	68 6b 0a 80 00       	push   $0x800a6b
  800ae4:	e8 80 fb ff ff       	call   800669 <vprintfmt>
  800ae9:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800aec:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800aef:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800af2:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800af5:	c9                   	leave  
  800af6:	c3                   	ret    

00800af7 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800af7:	55                   	push   %ebp
  800af8:	89 e5                	mov    %esp,%ebp
  800afa:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800afd:	8d 45 10             	lea    0x10(%ebp),%eax
  800b00:	83 c0 04             	add    $0x4,%eax
  800b03:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800b06:	8b 45 10             	mov    0x10(%ebp),%eax
  800b09:	ff 75 f4             	pushl  -0xc(%ebp)
  800b0c:	50                   	push   %eax
  800b0d:	ff 75 0c             	pushl  0xc(%ebp)
  800b10:	ff 75 08             	pushl  0x8(%ebp)
  800b13:	e8 89 ff ff ff       	call   800aa1 <vsnprintf>
  800b18:	83 c4 10             	add    $0x10,%esp
  800b1b:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800b1e:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800b21:	c9                   	leave  
  800b22:	c3                   	ret    

00800b23 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800b23:	55                   	push   %ebp
  800b24:	89 e5                	mov    %esp,%ebp
  800b26:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800b29:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800b30:	eb 06                	jmp    800b38 <strlen+0x15>
		n++;
  800b32:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800b35:	ff 45 08             	incl   0x8(%ebp)
  800b38:	8b 45 08             	mov    0x8(%ebp),%eax
  800b3b:	8a 00                	mov    (%eax),%al
  800b3d:	84 c0                	test   %al,%al
  800b3f:	75 f1                	jne    800b32 <strlen+0xf>
		n++;
	return n;
  800b41:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800b44:	c9                   	leave  
  800b45:	c3                   	ret    

00800b46 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800b46:	55                   	push   %ebp
  800b47:	89 e5                	mov    %esp,%ebp
  800b49:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800b4c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800b53:	eb 09                	jmp    800b5e <strnlen+0x18>
		n++;
  800b55:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800b58:	ff 45 08             	incl   0x8(%ebp)
  800b5b:	ff 4d 0c             	decl   0xc(%ebp)
  800b5e:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800b62:	74 09                	je     800b6d <strnlen+0x27>
  800b64:	8b 45 08             	mov    0x8(%ebp),%eax
  800b67:	8a 00                	mov    (%eax),%al
  800b69:	84 c0                	test   %al,%al
  800b6b:	75 e8                	jne    800b55 <strnlen+0xf>
		n++;
	return n;
  800b6d:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800b70:	c9                   	leave  
  800b71:	c3                   	ret    

00800b72 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800b72:	55                   	push   %ebp
  800b73:	89 e5                	mov    %esp,%ebp
  800b75:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800b78:	8b 45 08             	mov    0x8(%ebp),%eax
  800b7b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800b7e:	90                   	nop
  800b7f:	8b 45 08             	mov    0x8(%ebp),%eax
  800b82:	8d 50 01             	lea    0x1(%eax),%edx
  800b85:	89 55 08             	mov    %edx,0x8(%ebp)
  800b88:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b8b:	8d 4a 01             	lea    0x1(%edx),%ecx
  800b8e:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800b91:	8a 12                	mov    (%edx),%dl
  800b93:	88 10                	mov    %dl,(%eax)
  800b95:	8a 00                	mov    (%eax),%al
  800b97:	84 c0                	test   %al,%al
  800b99:	75 e4                	jne    800b7f <strcpy+0xd>
		/* do nothing */;
	return ret;
  800b9b:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800b9e:	c9                   	leave  
  800b9f:	c3                   	ret    

00800ba0 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800ba0:	55                   	push   %ebp
  800ba1:	89 e5                	mov    %esp,%ebp
  800ba3:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800ba6:	8b 45 08             	mov    0x8(%ebp),%eax
  800ba9:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800bac:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800bb3:	eb 1f                	jmp    800bd4 <strncpy+0x34>
		*dst++ = *src;
  800bb5:	8b 45 08             	mov    0x8(%ebp),%eax
  800bb8:	8d 50 01             	lea    0x1(%eax),%edx
  800bbb:	89 55 08             	mov    %edx,0x8(%ebp)
  800bbe:	8b 55 0c             	mov    0xc(%ebp),%edx
  800bc1:	8a 12                	mov    (%edx),%dl
  800bc3:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800bc5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bc8:	8a 00                	mov    (%eax),%al
  800bca:	84 c0                	test   %al,%al
  800bcc:	74 03                	je     800bd1 <strncpy+0x31>
			src++;
  800bce:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800bd1:	ff 45 fc             	incl   -0x4(%ebp)
  800bd4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800bd7:	3b 45 10             	cmp    0x10(%ebp),%eax
  800bda:	72 d9                	jb     800bb5 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800bdc:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800bdf:	c9                   	leave  
  800be0:	c3                   	ret    

00800be1 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800be1:	55                   	push   %ebp
  800be2:	89 e5                	mov    %esp,%ebp
  800be4:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800be7:	8b 45 08             	mov    0x8(%ebp),%eax
  800bea:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800bed:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800bf1:	74 30                	je     800c23 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800bf3:	eb 16                	jmp    800c0b <strlcpy+0x2a>
			*dst++ = *src++;
  800bf5:	8b 45 08             	mov    0x8(%ebp),%eax
  800bf8:	8d 50 01             	lea    0x1(%eax),%edx
  800bfb:	89 55 08             	mov    %edx,0x8(%ebp)
  800bfe:	8b 55 0c             	mov    0xc(%ebp),%edx
  800c01:	8d 4a 01             	lea    0x1(%edx),%ecx
  800c04:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800c07:	8a 12                	mov    (%edx),%dl
  800c09:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800c0b:	ff 4d 10             	decl   0x10(%ebp)
  800c0e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800c12:	74 09                	je     800c1d <strlcpy+0x3c>
  800c14:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c17:	8a 00                	mov    (%eax),%al
  800c19:	84 c0                	test   %al,%al
  800c1b:	75 d8                	jne    800bf5 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800c1d:	8b 45 08             	mov    0x8(%ebp),%eax
  800c20:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800c23:	8b 55 08             	mov    0x8(%ebp),%edx
  800c26:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800c29:	29 c2                	sub    %eax,%edx
  800c2b:	89 d0                	mov    %edx,%eax
}
  800c2d:	c9                   	leave  
  800c2e:	c3                   	ret    

00800c2f <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800c2f:	55                   	push   %ebp
  800c30:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800c32:	eb 06                	jmp    800c3a <strcmp+0xb>
		p++, q++;
  800c34:	ff 45 08             	incl   0x8(%ebp)
  800c37:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800c3a:	8b 45 08             	mov    0x8(%ebp),%eax
  800c3d:	8a 00                	mov    (%eax),%al
  800c3f:	84 c0                	test   %al,%al
  800c41:	74 0e                	je     800c51 <strcmp+0x22>
  800c43:	8b 45 08             	mov    0x8(%ebp),%eax
  800c46:	8a 10                	mov    (%eax),%dl
  800c48:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c4b:	8a 00                	mov    (%eax),%al
  800c4d:	38 c2                	cmp    %al,%dl
  800c4f:	74 e3                	je     800c34 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800c51:	8b 45 08             	mov    0x8(%ebp),%eax
  800c54:	8a 00                	mov    (%eax),%al
  800c56:	0f b6 d0             	movzbl %al,%edx
  800c59:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c5c:	8a 00                	mov    (%eax),%al
  800c5e:	0f b6 c0             	movzbl %al,%eax
  800c61:	29 c2                	sub    %eax,%edx
  800c63:	89 d0                	mov    %edx,%eax
}
  800c65:	5d                   	pop    %ebp
  800c66:	c3                   	ret    

00800c67 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800c67:	55                   	push   %ebp
  800c68:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800c6a:	eb 09                	jmp    800c75 <strncmp+0xe>
		n--, p++, q++;
  800c6c:	ff 4d 10             	decl   0x10(%ebp)
  800c6f:	ff 45 08             	incl   0x8(%ebp)
  800c72:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800c75:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800c79:	74 17                	je     800c92 <strncmp+0x2b>
  800c7b:	8b 45 08             	mov    0x8(%ebp),%eax
  800c7e:	8a 00                	mov    (%eax),%al
  800c80:	84 c0                	test   %al,%al
  800c82:	74 0e                	je     800c92 <strncmp+0x2b>
  800c84:	8b 45 08             	mov    0x8(%ebp),%eax
  800c87:	8a 10                	mov    (%eax),%dl
  800c89:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c8c:	8a 00                	mov    (%eax),%al
  800c8e:	38 c2                	cmp    %al,%dl
  800c90:	74 da                	je     800c6c <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800c92:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800c96:	75 07                	jne    800c9f <strncmp+0x38>
		return 0;
  800c98:	b8 00 00 00 00       	mov    $0x0,%eax
  800c9d:	eb 14                	jmp    800cb3 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800c9f:	8b 45 08             	mov    0x8(%ebp),%eax
  800ca2:	8a 00                	mov    (%eax),%al
  800ca4:	0f b6 d0             	movzbl %al,%edx
  800ca7:	8b 45 0c             	mov    0xc(%ebp),%eax
  800caa:	8a 00                	mov    (%eax),%al
  800cac:	0f b6 c0             	movzbl %al,%eax
  800caf:	29 c2                	sub    %eax,%edx
  800cb1:	89 d0                	mov    %edx,%eax
}
  800cb3:	5d                   	pop    %ebp
  800cb4:	c3                   	ret    

00800cb5 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800cb5:	55                   	push   %ebp
  800cb6:	89 e5                	mov    %esp,%ebp
  800cb8:	83 ec 04             	sub    $0x4,%esp
  800cbb:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cbe:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800cc1:	eb 12                	jmp    800cd5 <strchr+0x20>
		if (*s == c)
  800cc3:	8b 45 08             	mov    0x8(%ebp),%eax
  800cc6:	8a 00                	mov    (%eax),%al
  800cc8:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800ccb:	75 05                	jne    800cd2 <strchr+0x1d>
			return (char *) s;
  800ccd:	8b 45 08             	mov    0x8(%ebp),%eax
  800cd0:	eb 11                	jmp    800ce3 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800cd2:	ff 45 08             	incl   0x8(%ebp)
  800cd5:	8b 45 08             	mov    0x8(%ebp),%eax
  800cd8:	8a 00                	mov    (%eax),%al
  800cda:	84 c0                	test   %al,%al
  800cdc:	75 e5                	jne    800cc3 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800cde:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800ce3:	c9                   	leave  
  800ce4:	c3                   	ret    

00800ce5 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800ce5:	55                   	push   %ebp
  800ce6:	89 e5                	mov    %esp,%ebp
  800ce8:	83 ec 04             	sub    $0x4,%esp
  800ceb:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cee:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800cf1:	eb 0d                	jmp    800d00 <strfind+0x1b>
		if (*s == c)
  800cf3:	8b 45 08             	mov    0x8(%ebp),%eax
  800cf6:	8a 00                	mov    (%eax),%al
  800cf8:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800cfb:	74 0e                	je     800d0b <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800cfd:	ff 45 08             	incl   0x8(%ebp)
  800d00:	8b 45 08             	mov    0x8(%ebp),%eax
  800d03:	8a 00                	mov    (%eax),%al
  800d05:	84 c0                	test   %al,%al
  800d07:	75 ea                	jne    800cf3 <strfind+0xe>
  800d09:	eb 01                	jmp    800d0c <strfind+0x27>
		if (*s == c)
			break;
  800d0b:	90                   	nop
	return (char *) s;
  800d0c:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800d0f:	c9                   	leave  
  800d10:	c3                   	ret    

00800d11 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800d11:	55                   	push   %ebp
  800d12:	89 e5                	mov    %esp,%ebp
  800d14:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800d17:	8b 45 08             	mov    0x8(%ebp),%eax
  800d1a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800d1d:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800d21:	76 63                	jbe    800d86 <memset+0x75>
		uint64 data_block = c;
  800d23:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d26:	99                   	cltd   
  800d27:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d2a:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800d2d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d30:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d33:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800d37:	c1 e0 08             	shl    $0x8,%eax
  800d3a:	09 45 f0             	or     %eax,-0x10(%ebp)
  800d3d:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800d40:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d43:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d46:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800d4a:	c1 e0 10             	shl    $0x10,%eax
  800d4d:	09 45 f0             	or     %eax,-0x10(%ebp)
  800d50:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800d53:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d56:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d59:	89 c2                	mov    %eax,%edx
  800d5b:	b8 00 00 00 00       	mov    $0x0,%eax
  800d60:	09 45 f0             	or     %eax,-0x10(%ebp)
  800d63:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800d66:	eb 18                	jmp    800d80 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800d68:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800d6b:	8d 41 08             	lea    0x8(%ecx),%eax
  800d6e:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800d71:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d74:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d77:	89 01                	mov    %eax,(%ecx)
  800d79:	89 51 04             	mov    %edx,0x4(%ecx)
  800d7c:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800d80:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800d84:	77 e2                	ja     800d68 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800d86:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800d8a:	74 23                	je     800daf <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800d8c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d8f:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800d92:	eb 0e                	jmp    800da2 <memset+0x91>
			*p8++ = (uint8)c;
  800d94:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800d97:	8d 50 01             	lea    0x1(%eax),%edx
  800d9a:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800d9d:	8b 55 0c             	mov    0xc(%ebp),%edx
  800da0:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800da2:	8b 45 10             	mov    0x10(%ebp),%eax
  800da5:	8d 50 ff             	lea    -0x1(%eax),%edx
  800da8:	89 55 10             	mov    %edx,0x10(%ebp)
  800dab:	85 c0                	test   %eax,%eax
  800dad:	75 e5                	jne    800d94 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800daf:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800db2:	c9                   	leave  
  800db3:	c3                   	ret    

00800db4 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800db4:	55                   	push   %ebp
  800db5:	89 e5                	mov    %esp,%ebp
  800db7:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800dba:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dbd:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800dc0:	8b 45 08             	mov    0x8(%ebp),%eax
  800dc3:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800dc6:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800dca:	76 24                	jbe    800df0 <memcpy+0x3c>
		while(n >= 8){
  800dcc:	eb 1c                	jmp    800dea <memcpy+0x36>
			*d64 = *s64;
  800dce:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800dd1:	8b 50 04             	mov    0x4(%eax),%edx
  800dd4:	8b 00                	mov    (%eax),%eax
  800dd6:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  800dd9:	89 01                	mov    %eax,(%ecx)
  800ddb:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  800dde:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  800de2:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  800de6:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  800dea:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800dee:	77 de                	ja     800dce <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  800df0:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800df4:	74 31                	je     800e27 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  800df6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800df9:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  800dfc:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800dff:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  800e02:	eb 16                	jmp    800e1a <memcpy+0x66>
			*d8++ = *s8++;
  800e04:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800e07:	8d 50 01             	lea    0x1(%eax),%edx
  800e0a:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800e0d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800e10:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e13:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  800e16:	8a 12                	mov    (%edx),%dl
  800e18:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  800e1a:	8b 45 10             	mov    0x10(%ebp),%eax
  800e1d:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e20:	89 55 10             	mov    %edx,0x10(%ebp)
  800e23:	85 c0                	test   %eax,%eax
  800e25:	75 dd                	jne    800e04 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  800e27:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800e2a:	c9                   	leave  
  800e2b:	c3                   	ret    

00800e2c <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  800e2c:	55                   	push   %ebp
  800e2d:	89 e5                	mov    %esp,%ebp
  800e2f:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  800e32:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e35:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  800e38:	8b 45 08             	mov    0x8(%ebp),%eax
  800e3b:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  800e3e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e41:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800e44:	73 50                	jae    800e96 <memmove+0x6a>
  800e46:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800e49:	8b 45 10             	mov    0x10(%ebp),%eax
  800e4c:	01 d0                	add    %edx,%eax
  800e4e:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800e51:	76 43                	jbe    800e96 <memmove+0x6a>
		s += n;
  800e53:	8b 45 10             	mov    0x10(%ebp),%eax
  800e56:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  800e59:	8b 45 10             	mov    0x10(%ebp),%eax
  800e5c:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  800e5f:	eb 10                	jmp    800e71 <memmove+0x45>
			*--d = *--s;
  800e61:	ff 4d f8             	decl   -0x8(%ebp)
  800e64:	ff 4d fc             	decl   -0x4(%ebp)
  800e67:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e6a:	8a 10                	mov    (%eax),%dl
  800e6c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e6f:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  800e71:	8b 45 10             	mov    0x10(%ebp),%eax
  800e74:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e77:	89 55 10             	mov    %edx,0x10(%ebp)
  800e7a:	85 c0                	test   %eax,%eax
  800e7c:	75 e3                	jne    800e61 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  800e7e:	eb 23                	jmp    800ea3 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  800e80:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e83:	8d 50 01             	lea    0x1(%eax),%edx
  800e86:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800e89:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800e8c:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e8f:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  800e92:	8a 12                	mov    (%edx),%dl
  800e94:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  800e96:	8b 45 10             	mov    0x10(%ebp),%eax
  800e99:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e9c:	89 55 10             	mov    %edx,0x10(%ebp)
  800e9f:	85 c0                	test   %eax,%eax
  800ea1:	75 dd                	jne    800e80 <memmove+0x54>
			*d++ = *s++;

	return dst;
  800ea3:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800ea6:	c9                   	leave  
  800ea7:	c3                   	ret    

00800ea8 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  800ea8:	55                   	push   %ebp
  800ea9:	89 e5                	mov    %esp,%ebp
  800eab:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  800eae:	8b 45 08             	mov    0x8(%ebp),%eax
  800eb1:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  800eb4:	8b 45 0c             	mov    0xc(%ebp),%eax
  800eb7:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  800eba:	eb 2a                	jmp    800ee6 <memcmp+0x3e>
		if (*s1 != *s2)
  800ebc:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800ebf:	8a 10                	mov    (%eax),%dl
  800ec1:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800ec4:	8a 00                	mov    (%eax),%al
  800ec6:	38 c2                	cmp    %al,%dl
  800ec8:	74 16                	je     800ee0 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  800eca:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800ecd:	8a 00                	mov    (%eax),%al
  800ecf:	0f b6 d0             	movzbl %al,%edx
  800ed2:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800ed5:	8a 00                	mov    (%eax),%al
  800ed7:	0f b6 c0             	movzbl %al,%eax
  800eda:	29 c2                	sub    %eax,%edx
  800edc:	89 d0                	mov    %edx,%eax
  800ede:	eb 18                	jmp    800ef8 <memcmp+0x50>
		s1++, s2++;
  800ee0:	ff 45 fc             	incl   -0x4(%ebp)
  800ee3:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  800ee6:	8b 45 10             	mov    0x10(%ebp),%eax
  800ee9:	8d 50 ff             	lea    -0x1(%eax),%edx
  800eec:	89 55 10             	mov    %edx,0x10(%ebp)
  800eef:	85 c0                	test   %eax,%eax
  800ef1:	75 c9                	jne    800ebc <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  800ef3:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800ef8:	c9                   	leave  
  800ef9:	c3                   	ret    

00800efa <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  800efa:	55                   	push   %ebp
  800efb:	89 e5                	mov    %esp,%ebp
  800efd:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  800f00:	8b 55 08             	mov    0x8(%ebp),%edx
  800f03:	8b 45 10             	mov    0x10(%ebp),%eax
  800f06:	01 d0                	add    %edx,%eax
  800f08:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  800f0b:	eb 15                	jmp    800f22 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  800f0d:	8b 45 08             	mov    0x8(%ebp),%eax
  800f10:	8a 00                	mov    (%eax),%al
  800f12:	0f b6 d0             	movzbl %al,%edx
  800f15:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f18:	0f b6 c0             	movzbl %al,%eax
  800f1b:	39 c2                	cmp    %eax,%edx
  800f1d:	74 0d                	je     800f2c <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  800f1f:	ff 45 08             	incl   0x8(%ebp)
  800f22:	8b 45 08             	mov    0x8(%ebp),%eax
  800f25:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  800f28:	72 e3                	jb     800f0d <memfind+0x13>
  800f2a:	eb 01                	jmp    800f2d <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  800f2c:	90                   	nop
	return (void *) s;
  800f2d:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f30:	c9                   	leave  
  800f31:	c3                   	ret    

00800f32 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  800f32:	55                   	push   %ebp
  800f33:	89 e5                	mov    %esp,%ebp
  800f35:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  800f38:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  800f3f:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  800f46:	eb 03                	jmp    800f4b <strtol+0x19>
		s++;
  800f48:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  800f4b:	8b 45 08             	mov    0x8(%ebp),%eax
  800f4e:	8a 00                	mov    (%eax),%al
  800f50:	3c 20                	cmp    $0x20,%al
  800f52:	74 f4                	je     800f48 <strtol+0x16>
  800f54:	8b 45 08             	mov    0x8(%ebp),%eax
  800f57:	8a 00                	mov    (%eax),%al
  800f59:	3c 09                	cmp    $0x9,%al
  800f5b:	74 eb                	je     800f48 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  800f5d:	8b 45 08             	mov    0x8(%ebp),%eax
  800f60:	8a 00                	mov    (%eax),%al
  800f62:	3c 2b                	cmp    $0x2b,%al
  800f64:	75 05                	jne    800f6b <strtol+0x39>
		s++;
  800f66:	ff 45 08             	incl   0x8(%ebp)
  800f69:	eb 13                	jmp    800f7e <strtol+0x4c>
	else if (*s == '-')
  800f6b:	8b 45 08             	mov    0x8(%ebp),%eax
  800f6e:	8a 00                	mov    (%eax),%al
  800f70:	3c 2d                	cmp    $0x2d,%al
  800f72:	75 0a                	jne    800f7e <strtol+0x4c>
		s++, neg = 1;
  800f74:	ff 45 08             	incl   0x8(%ebp)
  800f77:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  800f7e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f82:	74 06                	je     800f8a <strtol+0x58>
  800f84:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  800f88:	75 20                	jne    800faa <strtol+0x78>
  800f8a:	8b 45 08             	mov    0x8(%ebp),%eax
  800f8d:	8a 00                	mov    (%eax),%al
  800f8f:	3c 30                	cmp    $0x30,%al
  800f91:	75 17                	jne    800faa <strtol+0x78>
  800f93:	8b 45 08             	mov    0x8(%ebp),%eax
  800f96:	40                   	inc    %eax
  800f97:	8a 00                	mov    (%eax),%al
  800f99:	3c 78                	cmp    $0x78,%al
  800f9b:	75 0d                	jne    800faa <strtol+0x78>
		s += 2, base = 16;
  800f9d:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  800fa1:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  800fa8:	eb 28                	jmp    800fd2 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  800faa:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fae:	75 15                	jne    800fc5 <strtol+0x93>
  800fb0:	8b 45 08             	mov    0x8(%ebp),%eax
  800fb3:	8a 00                	mov    (%eax),%al
  800fb5:	3c 30                	cmp    $0x30,%al
  800fb7:	75 0c                	jne    800fc5 <strtol+0x93>
		s++, base = 8;
  800fb9:	ff 45 08             	incl   0x8(%ebp)
  800fbc:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  800fc3:	eb 0d                	jmp    800fd2 <strtol+0xa0>
	else if (base == 0)
  800fc5:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fc9:	75 07                	jne    800fd2 <strtol+0xa0>
		base = 10;
  800fcb:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  800fd2:	8b 45 08             	mov    0x8(%ebp),%eax
  800fd5:	8a 00                	mov    (%eax),%al
  800fd7:	3c 2f                	cmp    $0x2f,%al
  800fd9:	7e 19                	jle    800ff4 <strtol+0xc2>
  800fdb:	8b 45 08             	mov    0x8(%ebp),%eax
  800fde:	8a 00                	mov    (%eax),%al
  800fe0:	3c 39                	cmp    $0x39,%al
  800fe2:	7f 10                	jg     800ff4 <strtol+0xc2>
			dig = *s - '0';
  800fe4:	8b 45 08             	mov    0x8(%ebp),%eax
  800fe7:	8a 00                	mov    (%eax),%al
  800fe9:	0f be c0             	movsbl %al,%eax
  800fec:	83 e8 30             	sub    $0x30,%eax
  800fef:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800ff2:	eb 42                	jmp    801036 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  800ff4:	8b 45 08             	mov    0x8(%ebp),%eax
  800ff7:	8a 00                	mov    (%eax),%al
  800ff9:	3c 60                	cmp    $0x60,%al
  800ffb:	7e 19                	jle    801016 <strtol+0xe4>
  800ffd:	8b 45 08             	mov    0x8(%ebp),%eax
  801000:	8a 00                	mov    (%eax),%al
  801002:	3c 7a                	cmp    $0x7a,%al
  801004:	7f 10                	jg     801016 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801006:	8b 45 08             	mov    0x8(%ebp),%eax
  801009:	8a 00                	mov    (%eax),%al
  80100b:	0f be c0             	movsbl %al,%eax
  80100e:	83 e8 57             	sub    $0x57,%eax
  801011:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801014:	eb 20                	jmp    801036 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801016:	8b 45 08             	mov    0x8(%ebp),%eax
  801019:	8a 00                	mov    (%eax),%al
  80101b:	3c 40                	cmp    $0x40,%al
  80101d:	7e 39                	jle    801058 <strtol+0x126>
  80101f:	8b 45 08             	mov    0x8(%ebp),%eax
  801022:	8a 00                	mov    (%eax),%al
  801024:	3c 5a                	cmp    $0x5a,%al
  801026:	7f 30                	jg     801058 <strtol+0x126>
			dig = *s - 'A' + 10;
  801028:	8b 45 08             	mov    0x8(%ebp),%eax
  80102b:	8a 00                	mov    (%eax),%al
  80102d:	0f be c0             	movsbl %al,%eax
  801030:	83 e8 37             	sub    $0x37,%eax
  801033:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801036:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801039:	3b 45 10             	cmp    0x10(%ebp),%eax
  80103c:	7d 19                	jge    801057 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  80103e:	ff 45 08             	incl   0x8(%ebp)
  801041:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801044:	0f af 45 10          	imul   0x10(%ebp),%eax
  801048:	89 c2                	mov    %eax,%edx
  80104a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80104d:	01 d0                	add    %edx,%eax
  80104f:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801052:	e9 7b ff ff ff       	jmp    800fd2 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801057:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801058:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80105c:	74 08                	je     801066 <strtol+0x134>
		*endptr = (char *) s;
  80105e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801061:	8b 55 08             	mov    0x8(%ebp),%edx
  801064:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801066:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80106a:	74 07                	je     801073 <strtol+0x141>
  80106c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80106f:	f7 d8                	neg    %eax
  801071:	eb 03                	jmp    801076 <strtol+0x144>
  801073:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801076:	c9                   	leave  
  801077:	c3                   	ret    

00801078 <ltostr>:

void
ltostr(long value, char *str)
{
  801078:	55                   	push   %ebp
  801079:	89 e5                	mov    %esp,%ebp
  80107b:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  80107e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801085:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  80108c:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801090:	79 13                	jns    8010a5 <ltostr+0x2d>
	{
		neg = 1;
  801092:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801099:	8b 45 0c             	mov    0xc(%ebp),%eax
  80109c:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  80109f:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  8010a2:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  8010a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8010a8:	b9 0a 00 00 00       	mov    $0xa,%ecx
  8010ad:	99                   	cltd   
  8010ae:	f7 f9                	idiv   %ecx
  8010b0:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  8010b3:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010b6:	8d 50 01             	lea    0x1(%eax),%edx
  8010b9:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8010bc:	89 c2                	mov    %eax,%edx
  8010be:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010c1:	01 d0                	add    %edx,%eax
  8010c3:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8010c6:	83 c2 30             	add    $0x30,%edx
  8010c9:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8010cb:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8010ce:	b8 67 66 66 66       	mov    $0x66666667,%eax
  8010d3:	f7 e9                	imul   %ecx
  8010d5:	c1 fa 02             	sar    $0x2,%edx
  8010d8:	89 c8                	mov    %ecx,%eax
  8010da:	c1 f8 1f             	sar    $0x1f,%eax
  8010dd:	29 c2                	sub    %eax,%edx
  8010df:	89 d0                	mov    %edx,%eax
  8010e1:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8010e4:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8010e8:	75 bb                	jne    8010a5 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  8010ea:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  8010f1:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010f4:	48                   	dec    %eax
  8010f5:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  8010f8:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8010fc:	74 3d                	je     80113b <ltostr+0xc3>
		start = 1 ;
  8010fe:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801105:	eb 34                	jmp    80113b <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801107:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80110a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80110d:	01 d0                	add    %edx,%eax
  80110f:	8a 00                	mov    (%eax),%al
  801111:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801114:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801117:	8b 45 0c             	mov    0xc(%ebp),%eax
  80111a:	01 c2                	add    %eax,%edx
  80111c:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  80111f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801122:	01 c8                	add    %ecx,%eax
  801124:	8a 00                	mov    (%eax),%al
  801126:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801128:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80112b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80112e:	01 c2                	add    %eax,%edx
  801130:	8a 45 eb             	mov    -0x15(%ebp),%al
  801133:	88 02                	mov    %al,(%edx)
		start++ ;
  801135:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801138:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  80113b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80113e:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801141:	7c c4                	jl     801107 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801143:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801146:	8b 45 0c             	mov    0xc(%ebp),%eax
  801149:	01 d0                	add    %edx,%eax
  80114b:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  80114e:	90                   	nop
  80114f:	c9                   	leave  
  801150:	c3                   	ret    

00801151 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801151:	55                   	push   %ebp
  801152:	89 e5                	mov    %esp,%ebp
  801154:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801157:	ff 75 08             	pushl  0x8(%ebp)
  80115a:	e8 c4 f9 ff ff       	call   800b23 <strlen>
  80115f:	83 c4 04             	add    $0x4,%esp
  801162:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801165:	ff 75 0c             	pushl  0xc(%ebp)
  801168:	e8 b6 f9 ff ff       	call   800b23 <strlen>
  80116d:	83 c4 04             	add    $0x4,%esp
  801170:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801173:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  80117a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801181:	eb 17                	jmp    80119a <strcconcat+0x49>
		final[s] = str1[s] ;
  801183:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801186:	8b 45 10             	mov    0x10(%ebp),%eax
  801189:	01 c2                	add    %eax,%edx
  80118b:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80118e:	8b 45 08             	mov    0x8(%ebp),%eax
  801191:	01 c8                	add    %ecx,%eax
  801193:	8a 00                	mov    (%eax),%al
  801195:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801197:	ff 45 fc             	incl   -0x4(%ebp)
  80119a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80119d:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8011a0:	7c e1                	jl     801183 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  8011a2:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  8011a9:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8011b0:	eb 1f                	jmp    8011d1 <strcconcat+0x80>
		final[s++] = str2[i] ;
  8011b2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8011b5:	8d 50 01             	lea    0x1(%eax),%edx
  8011b8:	89 55 fc             	mov    %edx,-0x4(%ebp)
  8011bb:	89 c2                	mov    %eax,%edx
  8011bd:	8b 45 10             	mov    0x10(%ebp),%eax
  8011c0:	01 c2                	add    %eax,%edx
  8011c2:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8011c5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011c8:	01 c8                	add    %ecx,%eax
  8011ca:	8a 00                	mov    (%eax),%al
  8011cc:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  8011ce:	ff 45 f8             	incl   -0x8(%ebp)
  8011d1:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011d4:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8011d7:	7c d9                	jl     8011b2 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  8011d9:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8011dc:	8b 45 10             	mov    0x10(%ebp),%eax
  8011df:	01 d0                	add    %edx,%eax
  8011e1:	c6 00 00             	movb   $0x0,(%eax)
}
  8011e4:	90                   	nop
  8011e5:	c9                   	leave  
  8011e6:	c3                   	ret    

008011e7 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  8011e7:	55                   	push   %ebp
  8011e8:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  8011ea:	8b 45 14             	mov    0x14(%ebp),%eax
  8011ed:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  8011f3:	8b 45 14             	mov    0x14(%ebp),%eax
  8011f6:	8b 00                	mov    (%eax),%eax
  8011f8:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8011ff:	8b 45 10             	mov    0x10(%ebp),%eax
  801202:	01 d0                	add    %edx,%eax
  801204:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  80120a:	eb 0c                	jmp    801218 <strsplit+0x31>
			*string++ = 0;
  80120c:	8b 45 08             	mov    0x8(%ebp),%eax
  80120f:	8d 50 01             	lea    0x1(%eax),%edx
  801212:	89 55 08             	mov    %edx,0x8(%ebp)
  801215:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801218:	8b 45 08             	mov    0x8(%ebp),%eax
  80121b:	8a 00                	mov    (%eax),%al
  80121d:	84 c0                	test   %al,%al
  80121f:	74 18                	je     801239 <strsplit+0x52>
  801221:	8b 45 08             	mov    0x8(%ebp),%eax
  801224:	8a 00                	mov    (%eax),%al
  801226:	0f be c0             	movsbl %al,%eax
  801229:	50                   	push   %eax
  80122a:	ff 75 0c             	pushl  0xc(%ebp)
  80122d:	e8 83 fa ff ff       	call   800cb5 <strchr>
  801232:	83 c4 08             	add    $0x8,%esp
  801235:	85 c0                	test   %eax,%eax
  801237:	75 d3                	jne    80120c <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801239:	8b 45 08             	mov    0x8(%ebp),%eax
  80123c:	8a 00                	mov    (%eax),%al
  80123e:	84 c0                	test   %al,%al
  801240:	74 5a                	je     80129c <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801242:	8b 45 14             	mov    0x14(%ebp),%eax
  801245:	8b 00                	mov    (%eax),%eax
  801247:	83 f8 0f             	cmp    $0xf,%eax
  80124a:	75 07                	jne    801253 <strsplit+0x6c>
		{
			return 0;
  80124c:	b8 00 00 00 00       	mov    $0x0,%eax
  801251:	eb 66                	jmp    8012b9 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801253:	8b 45 14             	mov    0x14(%ebp),%eax
  801256:	8b 00                	mov    (%eax),%eax
  801258:	8d 48 01             	lea    0x1(%eax),%ecx
  80125b:	8b 55 14             	mov    0x14(%ebp),%edx
  80125e:	89 0a                	mov    %ecx,(%edx)
  801260:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801267:	8b 45 10             	mov    0x10(%ebp),%eax
  80126a:	01 c2                	add    %eax,%edx
  80126c:	8b 45 08             	mov    0x8(%ebp),%eax
  80126f:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801271:	eb 03                	jmp    801276 <strsplit+0x8f>
			string++;
  801273:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801276:	8b 45 08             	mov    0x8(%ebp),%eax
  801279:	8a 00                	mov    (%eax),%al
  80127b:	84 c0                	test   %al,%al
  80127d:	74 8b                	je     80120a <strsplit+0x23>
  80127f:	8b 45 08             	mov    0x8(%ebp),%eax
  801282:	8a 00                	mov    (%eax),%al
  801284:	0f be c0             	movsbl %al,%eax
  801287:	50                   	push   %eax
  801288:	ff 75 0c             	pushl  0xc(%ebp)
  80128b:	e8 25 fa ff ff       	call   800cb5 <strchr>
  801290:	83 c4 08             	add    $0x8,%esp
  801293:	85 c0                	test   %eax,%eax
  801295:	74 dc                	je     801273 <strsplit+0x8c>
			string++;
	}
  801297:	e9 6e ff ff ff       	jmp    80120a <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  80129c:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  80129d:	8b 45 14             	mov    0x14(%ebp),%eax
  8012a0:	8b 00                	mov    (%eax),%eax
  8012a2:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8012a9:	8b 45 10             	mov    0x10(%ebp),%eax
  8012ac:	01 d0                	add    %edx,%eax
  8012ae:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  8012b4:	b8 01 00 00 00       	mov    $0x1,%eax
}
  8012b9:	c9                   	leave  
  8012ba:	c3                   	ret    

008012bb <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  8012bb:	55                   	push   %ebp
  8012bc:	89 e5                	mov    %esp,%ebp
  8012be:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  8012c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8012c4:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  8012c7:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8012ce:	eb 4a                	jmp    80131a <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  8012d0:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8012d3:	8b 45 08             	mov    0x8(%ebp),%eax
  8012d6:	01 c2                	add    %eax,%edx
  8012d8:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8012db:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012de:	01 c8                	add    %ecx,%eax
  8012e0:	8a 00                	mov    (%eax),%al
  8012e2:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  8012e4:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8012e7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012ea:	01 d0                	add    %edx,%eax
  8012ec:	8a 00                	mov    (%eax),%al
  8012ee:	3c 40                	cmp    $0x40,%al
  8012f0:	7e 25                	jle    801317 <str2lower+0x5c>
  8012f2:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8012f5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012f8:	01 d0                	add    %edx,%eax
  8012fa:	8a 00                	mov    (%eax),%al
  8012fc:	3c 5a                	cmp    $0x5a,%al
  8012fe:	7f 17                	jg     801317 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801300:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801303:	8b 45 08             	mov    0x8(%ebp),%eax
  801306:	01 d0                	add    %edx,%eax
  801308:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80130b:	8b 55 08             	mov    0x8(%ebp),%edx
  80130e:	01 ca                	add    %ecx,%edx
  801310:	8a 12                	mov    (%edx),%dl
  801312:	83 c2 20             	add    $0x20,%edx
  801315:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801317:	ff 45 fc             	incl   -0x4(%ebp)
  80131a:	ff 75 0c             	pushl  0xc(%ebp)
  80131d:	e8 01 f8 ff ff       	call   800b23 <strlen>
  801322:	83 c4 04             	add    $0x4,%esp
  801325:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801328:	7f a6                	jg     8012d0 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  80132a:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80132d:	c9                   	leave  
  80132e:	c3                   	ret    

0080132f <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  80132f:	55                   	push   %ebp
  801330:	89 e5                	mov    %esp,%ebp
  801332:	57                   	push   %edi
  801333:	56                   	push   %esi
  801334:	53                   	push   %ebx
  801335:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801338:	8b 45 08             	mov    0x8(%ebp),%eax
  80133b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80133e:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801341:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801344:	8b 7d 18             	mov    0x18(%ebp),%edi
  801347:	8b 75 1c             	mov    0x1c(%ebp),%esi
  80134a:	cd 30                	int    $0x30
  80134c:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  80134f:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801352:	83 c4 10             	add    $0x10,%esp
  801355:	5b                   	pop    %ebx
  801356:	5e                   	pop    %esi
  801357:	5f                   	pop    %edi
  801358:	5d                   	pop    %ebp
  801359:	c3                   	ret    

0080135a <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  80135a:	55                   	push   %ebp
  80135b:	89 e5                	mov    %esp,%ebp
  80135d:	83 ec 04             	sub    $0x4,%esp
  801360:	8b 45 10             	mov    0x10(%ebp),%eax
  801363:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801366:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801369:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80136d:	8b 45 08             	mov    0x8(%ebp),%eax
  801370:	6a 00                	push   $0x0
  801372:	51                   	push   %ecx
  801373:	52                   	push   %edx
  801374:	ff 75 0c             	pushl  0xc(%ebp)
  801377:	50                   	push   %eax
  801378:	6a 00                	push   $0x0
  80137a:	e8 b0 ff ff ff       	call   80132f <syscall>
  80137f:	83 c4 18             	add    $0x18,%esp
}
  801382:	90                   	nop
  801383:	c9                   	leave  
  801384:	c3                   	ret    

00801385 <sys_cgetc>:

int
sys_cgetc(void)
{
  801385:	55                   	push   %ebp
  801386:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801388:	6a 00                	push   $0x0
  80138a:	6a 00                	push   $0x0
  80138c:	6a 00                	push   $0x0
  80138e:	6a 00                	push   $0x0
  801390:	6a 00                	push   $0x0
  801392:	6a 02                	push   $0x2
  801394:	e8 96 ff ff ff       	call   80132f <syscall>
  801399:	83 c4 18             	add    $0x18,%esp
}
  80139c:	c9                   	leave  
  80139d:	c3                   	ret    

0080139e <sys_lock_cons>:

void sys_lock_cons(void)
{
  80139e:	55                   	push   %ebp
  80139f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  8013a1:	6a 00                	push   $0x0
  8013a3:	6a 00                	push   $0x0
  8013a5:	6a 00                	push   $0x0
  8013a7:	6a 00                	push   $0x0
  8013a9:	6a 00                	push   $0x0
  8013ab:	6a 03                	push   $0x3
  8013ad:	e8 7d ff ff ff       	call   80132f <syscall>
  8013b2:	83 c4 18             	add    $0x18,%esp
}
  8013b5:	90                   	nop
  8013b6:	c9                   	leave  
  8013b7:	c3                   	ret    

008013b8 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8013b8:	55                   	push   %ebp
  8013b9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8013bb:	6a 00                	push   $0x0
  8013bd:	6a 00                	push   $0x0
  8013bf:	6a 00                	push   $0x0
  8013c1:	6a 00                	push   $0x0
  8013c3:	6a 00                	push   $0x0
  8013c5:	6a 04                	push   $0x4
  8013c7:	e8 63 ff ff ff       	call   80132f <syscall>
  8013cc:	83 c4 18             	add    $0x18,%esp
}
  8013cf:	90                   	nop
  8013d0:	c9                   	leave  
  8013d1:	c3                   	ret    

008013d2 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8013d2:	55                   	push   %ebp
  8013d3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8013d5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8013d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8013db:	6a 00                	push   $0x0
  8013dd:	6a 00                	push   $0x0
  8013df:	6a 00                	push   $0x0
  8013e1:	52                   	push   %edx
  8013e2:	50                   	push   %eax
  8013e3:	6a 08                	push   $0x8
  8013e5:	e8 45 ff ff ff       	call   80132f <syscall>
  8013ea:	83 c4 18             	add    $0x18,%esp
}
  8013ed:	c9                   	leave  
  8013ee:	c3                   	ret    

008013ef <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8013ef:	55                   	push   %ebp
  8013f0:	89 e5                	mov    %esp,%ebp
  8013f2:	56                   	push   %esi
  8013f3:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8013f4:	8b 75 18             	mov    0x18(%ebp),%esi
  8013f7:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8013fa:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8013fd:	8b 55 0c             	mov    0xc(%ebp),%edx
  801400:	8b 45 08             	mov    0x8(%ebp),%eax
  801403:	56                   	push   %esi
  801404:	53                   	push   %ebx
  801405:	51                   	push   %ecx
  801406:	52                   	push   %edx
  801407:	50                   	push   %eax
  801408:	6a 09                	push   $0x9
  80140a:	e8 20 ff ff ff       	call   80132f <syscall>
  80140f:	83 c4 18             	add    $0x18,%esp
}
  801412:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801415:	5b                   	pop    %ebx
  801416:	5e                   	pop    %esi
  801417:	5d                   	pop    %ebp
  801418:	c3                   	ret    

00801419 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801419:	55                   	push   %ebp
  80141a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  80141c:	6a 00                	push   $0x0
  80141e:	6a 00                	push   $0x0
  801420:	6a 00                	push   $0x0
  801422:	6a 00                	push   $0x0
  801424:	ff 75 08             	pushl  0x8(%ebp)
  801427:	6a 0a                	push   $0xa
  801429:	e8 01 ff ff ff       	call   80132f <syscall>
  80142e:	83 c4 18             	add    $0x18,%esp
}
  801431:	c9                   	leave  
  801432:	c3                   	ret    

00801433 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801433:	55                   	push   %ebp
  801434:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801436:	6a 00                	push   $0x0
  801438:	6a 00                	push   $0x0
  80143a:	6a 00                	push   $0x0
  80143c:	ff 75 0c             	pushl  0xc(%ebp)
  80143f:	ff 75 08             	pushl  0x8(%ebp)
  801442:	6a 0b                	push   $0xb
  801444:	e8 e6 fe ff ff       	call   80132f <syscall>
  801449:	83 c4 18             	add    $0x18,%esp
}
  80144c:	c9                   	leave  
  80144d:	c3                   	ret    

0080144e <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  80144e:	55                   	push   %ebp
  80144f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801451:	6a 00                	push   $0x0
  801453:	6a 00                	push   $0x0
  801455:	6a 00                	push   $0x0
  801457:	6a 00                	push   $0x0
  801459:	6a 00                	push   $0x0
  80145b:	6a 0c                	push   $0xc
  80145d:	e8 cd fe ff ff       	call   80132f <syscall>
  801462:	83 c4 18             	add    $0x18,%esp
}
  801465:	c9                   	leave  
  801466:	c3                   	ret    

00801467 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801467:	55                   	push   %ebp
  801468:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  80146a:	6a 00                	push   $0x0
  80146c:	6a 00                	push   $0x0
  80146e:	6a 00                	push   $0x0
  801470:	6a 00                	push   $0x0
  801472:	6a 00                	push   $0x0
  801474:	6a 0d                	push   $0xd
  801476:	e8 b4 fe ff ff       	call   80132f <syscall>
  80147b:	83 c4 18             	add    $0x18,%esp
}
  80147e:	c9                   	leave  
  80147f:	c3                   	ret    

00801480 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801480:	55                   	push   %ebp
  801481:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801483:	6a 00                	push   $0x0
  801485:	6a 00                	push   $0x0
  801487:	6a 00                	push   $0x0
  801489:	6a 00                	push   $0x0
  80148b:	6a 00                	push   $0x0
  80148d:	6a 0e                	push   $0xe
  80148f:	e8 9b fe ff ff       	call   80132f <syscall>
  801494:	83 c4 18             	add    $0x18,%esp
}
  801497:	c9                   	leave  
  801498:	c3                   	ret    

00801499 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801499:	55                   	push   %ebp
  80149a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  80149c:	6a 00                	push   $0x0
  80149e:	6a 00                	push   $0x0
  8014a0:	6a 00                	push   $0x0
  8014a2:	6a 00                	push   $0x0
  8014a4:	6a 00                	push   $0x0
  8014a6:	6a 0f                	push   $0xf
  8014a8:	e8 82 fe ff ff       	call   80132f <syscall>
  8014ad:	83 c4 18             	add    $0x18,%esp
}
  8014b0:	c9                   	leave  
  8014b1:	c3                   	ret    

008014b2 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8014b2:	55                   	push   %ebp
  8014b3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8014b5:	6a 00                	push   $0x0
  8014b7:	6a 00                	push   $0x0
  8014b9:	6a 00                	push   $0x0
  8014bb:	6a 00                	push   $0x0
  8014bd:	ff 75 08             	pushl  0x8(%ebp)
  8014c0:	6a 10                	push   $0x10
  8014c2:	e8 68 fe ff ff       	call   80132f <syscall>
  8014c7:	83 c4 18             	add    $0x18,%esp
}
  8014ca:	c9                   	leave  
  8014cb:	c3                   	ret    

008014cc <sys_scarce_memory>:

void sys_scarce_memory()
{
  8014cc:	55                   	push   %ebp
  8014cd:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8014cf:	6a 00                	push   $0x0
  8014d1:	6a 00                	push   $0x0
  8014d3:	6a 00                	push   $0x0
  8014d5:	6a 00                	push   $0x0
  8014d7:	6a 00                	push   $0x0
  8014d9:	6a 11                	push   $0x11
  8014db:	e8 4f fe ff ff       	call   80132f <syscall>
  8014e0:	83 c4 18             	add    $0x18,%esp
}
  8014e3:	90                   	nop
  8014e4:	c9                   	leave  
  8014e5:	c3                   	ret    

008014e6 <sys_cputc>:

void
sys_cputc(const char c)
{
  8014e6:	55                   	push   %ebp
  8014e7:	89 e5                	mov    %esp,%ebp
  8014e9:	83 ec 04             	sub    $0x4,%esp
  8014ec:	8b 45 08             	mov    0x8(%ebp),%eax
  8014ef:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8014f2:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8014f6:	6a 00                	push   $0x0
  8014f8:	6a 00                	push   $0x0
  8014fa:	6a 00                	push   $0x0
  8014fc:	6a 00                	push   $0x0
  8014fe:	50                   	push   %eax
  8014ff:	6a 01                	push   $0x1
  801501:	e8 29 fe ff ff       	call   80132f <syscall>
  801506:	83 c4 18             	add    $0x18,%esp
}
  801509:	90                   	nop
  80150a:	c9                   	leave  
  80150b:	c3                   	ret    

0080150c <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  80150c:	55                   	push   %ebp
  80150d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  80150f:	6a 00                	push   $0x0
  801511:	6a 00                	push   $0x0
  801513:	6a 00                	push   $0x0
  801515:	6a 00                	push   $0x0
  801517:	6a 00                	push   $0x0
  801519:	6a 14                	push   $0x14
  80151b:	e8 0f fe ff ff       	call   80132f <syscall>
  801520:	83 c4 18             	add    $0x18,%esp
}
  801523:	90                   	nop
  801524:	c9                   	leave  
  801525:	c3                   	ret    

00801526 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801526:	55                   	push   %ebp
  801527:	89 e5                	mov    %esp,%ebp
  801529:	83 ec 04             	sub    $0x4,%esp
  80152c:	8b 45 10             	mov    0x10(%ebp),%eax
  80152f:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801532:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801535:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801539:	8b 45 08             	mov    0x8(%ebp),%eax
  80153c:	6a 00                	push   $0x0
  80153e:	51                   	push   %ecx
  80153f:	52                   	push   %edx
  801540:	ff 75 0c             	pushl  0xc(%ebp)
  801543:	50                   	push   %eax
  801544:	6a 15                	push   $0x15
  801546:	e8 e4 fd ff ff       	call   80132f <syscall>
  80154b:	83 c4 18             	add    $0x18,%esp
}
  80154e:	c9                   	leave  
  80154f:	c3                   	ret    

00801550 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801550:	55                   	push   %ebp
  801551:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801553:	8b 55 10             	mov    0x10(%ebp),%edx
  801556:	8b 45 0c             	mov    0xc(%ebp),%eax
  801559:	6a 00                	push   $0x0
  80155b:	6a 00                	push   $0x0
  80155d:	52                   	push   %edx
  80155e:	50                   	push   %eax
  80155f:	ff 75 08             	pushl  0x8(%ebp)
  801562:	6a 16                	push   $0x16
  801564:	e8 c6 fd ff ff       	call   80132f <syscall>
  801569:	83 c4 18             	add    $0x18,%esp
}
  80156c:	c9                   	leave  
  80156d:	c3                   	ret    

0080156e <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  80156e:	55                   	push   %ebp
  80156f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801571:	8b 55 0c             	mov    0xc(%ebp),%edx
  801574:	8b 45 08             	mov    0x8(%ebp),%eax
  801577:	6a 00                	push   $0x0
  801579:	6a 00                	push   $0x0
  80157b:	6a 00                	push   $0x0
  80157d:	52                   	push   %edx
  80157e:	50                   	push   %eax
  80157f:	6a 17                	push   $0x17
  801581:	e8 a9 fd ff ff       	call   80132f <syscall>
  801586:	83 c4 18             	add    $0x18,%esp
}
  801589:	c9                   	leave  
  80158a:	c3                   	ret    

0080158b <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  80158b:	55                   	push   %ebp
  80158c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80158e:	8b 55 0c             	mov    0xc(%ebp),%edx
  801591:	8b 45 08             	mov    0x8(%ebp),%eax
  801594:	6a 00                	push   $0x0
  801596:	6a 00                	push   $0x0
  801598:	6a 00                	push   $0x0
  80159a:	52                   	push   %edx
  80159b:	50                   	push   %eax
  80159c:	6a 18                	push   $0x18
  80159e:	e8 8c fd ff ff       	call   80132f <syscall>
  8015a3:	83 c4 18             	add    $0x18,%esp
}
  8015a6:	c9                   	leave  
  8015a7:	c3                   	ret    

008015a8 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8015a8:	55                   	push   %ebp
  8015a9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8015ab:	8b 45 08             	mov    0x8(%ebp),%eax
  8015ae:	6a 00                	push   $0x0
  8015b0:	ff 75 14             	pushl  0x14(%ebp)
  8015b3:	ff 75 10             	pushl  0x10(%ebp)
  8015b6:	ff 75 0c             	pushl  0xc(%ebp)
  8015b9:	50                   	push   %eax
  8015ba:	6a 19                	push   $0x19
  8015bc:	e8 6e fd ff ff       	call   80132f <syscall>
  8015c1:	83 c4 18             	add    $0x18,%esp
}
  8015c4:	c9                   	leave  
  8015c5:	c3                   	ret    

008015c6 <sys_run_env>:

void sys_run_env(int32 envId)
{
  8015c6:	55                   	push   %ebp
  8015c7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8015c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8015cc:	6a 00                	push   $0x0
  8015ce:	6a 00                	push   $0x0
  8015d0:	6a 00                	push   $0x0
  8015d2:	6a 00                	push   $0x0
  8015d4:	50                   	push   %eax
  8015d5:	6a 1a                	push   $0x1a
  8015d7:	e8 53 fd ff ff       	call   80132f <syscall>
  8015dc:	83 c4 18             	add    $0x18,%esp
}
  8015df:	90                   	nop
  8015e0:	c9                   	leave  
  8015e1:	c3                   	ret    

008015e2 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8015e2:	55                   	push   %ebp
  8015e3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8015e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8015e8:	6a 00                	push   $0x0
  8015ea:	6a 00                	push   $0x0
  8015ec:	6a 00                	push   $0x0
  8015ee:	6a 00                	push   $0x0
  8015f0:	50                   	push   %eax
  8015f1:	6a 1b                	push   $0x1b
  8015f3:	e8 37 fd ff ff       	call   80132f <syscall>
  8015f8:	83 c4 18             	add    $0x18,%esp
}
  8015fb:	c9                   	leave  
  8015fc:	c3                   	ret    

008015fd <sys_getenvid>:

int32 sys_getenvid(void)
{
  8015fd:	55                   	push   %ebp
  8015fe:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  801600:	6a 00                	push   $0x0
  801602:	6a 00                	push   $0x0
  801604:	6a 00                	push   $0x0
  801606:	6a 00                	push   $0x0
  801608:	6a 00                	push   $0x0
  80160a:	6a 05                	push   $0x5
  80160c:	e8 1e fd ff ff       	call   80132f <syscall>
  801611:	83 c4 18             	add    $0x18,%esp
}
  801614:	c9                   	leave  
  801615:	c3                   	ret    

00801616 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801616:	55                   	push   %ebp
  801617:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801619:	6a 00                	push   $0x0
  80161b:	6a 00                	push   $0x0
  80161d:	6a 00                	push   $0x0
  80161f:	6a 00                	push   $0x0
  801621:	6a 00                	push   $0x0
  801623:	6a 06                	push   $0x6
  801625:	e8 05 fd ff ff       	call   80132f <syscall>
  80162a:	83 c4 18             	add    $0x18,%esp
}
  80162d:	c9                   	leave  
  80162e:	c3                   	ret    

0080162f <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  80162f:	55                   	push   %ebp
  801630:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801632:	6a 00                	push   $0x0
  801634:	6a 00                	push   $0x0
  801636:	6a 00                	push   $0x0
  801638:	6a 00                	push   $0x0
  80163a:	6a 00                	push   $0x0
  80163c:	6a 07                	push   $0x7
  80163e:	e8 ec fc ff ff       	call   80132f <syscall>
  801643:	83 c4 18             	add    $0x18,%esp
}
  801646:	c9                   	leave  
  801647:	c3                   	ret    

00801648 <sys_exit_env>:


void sys_exit_env(void)
{
  801648:	55                   	push   %ebp
  801649:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  80164b:	6a 00                	push   $0x0
  80164d:	6a 00                	push   $0x0
  80164f:	6a 00                	push   $0x0
  801651:	6a 00                	push   $0x0
  801653:	6a 00                	push   $0x0
  801655:	6a 1c                	push   $0x1c
  801657:	e8 d3 fc ff ff       	call   80132f <syscall>
  80165c:	83 c4 18             	add    $0x18,%esp
}
  80165f:	90                   	nop
  801660:	c9                   	leave  
  801661:	c3                   	ret    

00801662 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  801662:	55                   	push   %ebp
  801663:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801665:	6a 00                	push   $0x0
  801667:	6a 00                	push   $0x0
  801669:	ff 75 10             	pushl  0x10(%ebp)
  80166c:	ff 75 0c             	pushl  0xc(%ebp)
  80166f:	ff 75 08             	pushl  0x8(%ebp)
  801672:	6a 13                	push   $0x13
  801674:	e8 b6 fc ff ff       	call   80132f <syscall>
  801679:	83 c4 18             	add    $0x18,%esp
	return ;
  80167c:	90                   	nop
}
  80167d:	c9                   	leave  
  80167e:	c3                   	ret    

0080167f <sys_rcr2>:
uint32 sys_rcr2()
{
  80167f:	55                   	push   %ebp
  801680:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801682:	6a 00                	push   $0x0
  801684:	6a 00                	push   $0x0
  801686:	6a 00                	push   $0x0
  801688:	6a 00                	push   $0x0
  80168a:	6a 00                	push   $0x0
  80168c:	6a 1e                	push   $0x1e
  80168e:	e8 9c fc ff ff       	call   80132f <syscall>
  801693:	83 c4 18             	add    $0x18,%esp
}
  801696:	c9                   	leave  
  801697:	c3                   	ret    

00801698 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801698:	55                   	push   %ebp
  801699:	89 e5                	mov    %esp,%ebp
  80169b:	83 ec 04             	sub    $0x4,%esp
  80169e:	8b 45 08             	mov    0x8(%ebp),%eax
  8016a1:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8016a4:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8016a8:	6a 00                	push   $0x0
  8016aa:	6a 00                	push   $0x0
  8016ac:	6a 00                	push   $0x0
  8016ae:	6a 00                	push   $0x0
  8016b0:	50                   	push   %eax
  8016b1:	6a 1f                	push   $0x1f
  8016b3:	e8 77 fc ff ff       	call   80132f <syscall>
  8016b8:	83 c4 18             	add    $0x18,%esp
	return ;
  8016bb:	90                   	nop
}
  8016bc:	c9                   	leave  
  8016bd:	c3                   	ret    

008016be <rsttst>:
void rsttst()
{
  8016be:	55                   	push   %ebp
  8016bf:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8016c1:	6a 00                	push   $0x0
  8016c3:	6a 00                	push   $0x0
  8016c5:	6a 00                	push   $0x0
  8016c7:	6a 00                	push   $0x0
  8016c9:	6a 00                	push   $0x0
  8016cb:	6a 21                	push   $0x21
  8016cd:	e8 5d fc ff ff       	call   80132f <syscall>
  8016d2:	83 c4 18             	add    $0x18,%esp
	return ;
  8016d5:	90                   	nop
}
  8016d6:	c9                   	leave  
  8016d7:	c3                   	ret    

008016d8 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8016d8:	55                   	push   %ebp
  8016d9:	89 e5                	mov    %esp,%ebp
  8016db:	83 ec 04             	sub    $0x4,%esp
  8016de:	8b 45 14             	mov    0x14(%ebp),%eax
  8016e1:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8016e4:	8b 55 18             	mov    0x18(%ebp),%edx
  8016e7:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8016eb:	52                   	push   %edx
  8016ec:	50                   	push   %eax
  8016ed:	ff 75 10             	pushl  0x10(%ebp)
  8016f0:	ff 75 0c             	pushl  0xc(%ebp)
  8016f3:	ff 75 08             	pushl  0x8(%ebp)
  8016f6:	6a 20                	push   $0x20
  8016f8:	e8 32 fc ff ff       	call   80132f <syscall>
  8016fd:	83 c4 18             	add    $0x18,%esp
	return ;
  801700:	90                   	nop
}
  801701:	c9                   	leave  
  801702:	c3                   	ret    

00801703 <chktst>:
void chktst(uint32 n)
{
  801703:	55                   	push   %ebp
  801704:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801706:	6a 00                	push   $0x0
  801708:	6a 00                	push   $0x0
  80170a:	6a 00                	push   $0x0
  80170c:	6a 00                	push   $0x0
  80170e:	ff 75 08             	pushl  0x8(%ebp)
  801711:	6a 22                	push   $0x22
  801713:	e8 17 fc ff ff       	call   80132f <syscall>
  801718:	83 c4 18             	add    $0x18,%esp
	return ;
  80171b:	90                   	nop
}
  80171c:	c9                   	leave  
  80171d:	c3                   	ret    

0080171e <inctst>:

void inctst()
{
  80171e:	55                   	push   %ebp
  80171f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801721:	6a 00                	push   $0x0
  801723:	6a 00                	push   $0x0
  801725:	6a 00                	push   $0x0
  801727:	6a 00                	push   $0x0
  801729:	6a 00                	push   $0x0
  80172b:	6a 23                	push   $0x23
  80172d:	e8 fd fb ff ff       	call   80132f <syscall>
  801732:	83 c4 18             	add    $0x18,%esp
	return ;
  801735:	90                   	nop
}
  801736:	c9                   	leave  
  801737:	c3                   	ret    

00801738 <gettst>:
uint32 gettst()
{
  801738:	55                   	push   %ebp
  801739:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  80173b:	6a 00                	push   $0x0
  80173d:	6a 00                	push   $0x0
  80173f:	6a 00                	push   $0x0
  801741:	6a 00                	push   $0x0
  801743:	6a 00                	push   $0x0
  801745:	6a 24                	push   $0x24
  801747:	e8 e3 fb ff ff       	call   80132f <syscall>
  80174c:	83 c4 18             	add    $0x18,%esp
}
  80174f:	c9                   	leave  
  801750:	c3                   	ret    

00801751 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801751:	55                   	push   %ebp
  801752:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801754:	6a 00                	push   $0x0
  801756:	6a 00                	push   $0x0
  801758:	6a 00                	push   $0x0
  80175a:	6a 00                	push   $0x0
  80175c:	6a 00                	push   $0x0
  80175e:	6a 25                	push   $0x25
  801760:	e8 ca fb ff ff       	call   80132f <syscall>
  801765:	83 c4 18             	add    $0x18,%esp
  801768:	a3 b8 30 98 00       	mov    %eax,0x9830b8
	return uheapPlaceStrategy ;
  80176d:	a1 b8 30 98 00       	mov    0x9830b8,%eax
}
  801772:	c9                   	leave  
  801773:	c3                   	ret    

00801774 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801774:	55                   	push   %ebp
  801775:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801777:	8b 45 08             	mov    0x8(%ebp),%eax
  80177a:	a3 b8 30 98 00       	mov    %eax,0x9830b8
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  80177f:	6a 00                	push   $0x0
  801781:	6a 00                	push   $0x0
  801783:	6a 00                	push   $0x0
  801785:	6a 00                	push   $0x0
  801787:	ff 75 08             	pushl  0x8(%ebp)
  80178a:	6a 26                	push   $0x26
  80178c:	e8 9e fb ff ff       	call   80132f <syscall>
  801791:	83 c4 18             	add    $0x18,%esp
	return ;
  801794:	90                   	nop
}
  801795:	c9                   	leave  
  801796:	c3                   	ret    

00801797 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801797:	55                   	push   %ebp
  801798:	89 e5                	mov    %esp,%ebp
  80179a:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  80179b:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80179e:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8017a1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8017a7:	6a 00                	push   $0x0
  8017a9:	53                   	push   %ebx
  8017aa:	51                   	push   %ecx
  8017ab:	52                   	push   %edx
  8017ac:	50                   	push   %eax
  8017ad:	6a 27                	push   $0x27
  8017af:	e8 7b fb ff ff       	call   80132f <syscall>
  8017b4:	83 c4 18             	add    $0x18,%esp
}
  8017b7:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8017ba:	c9                   	leave  
  8017bb:	c3                   	ret    

008017bc <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8017bc:	55                   	push   %ebp
  8017bd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8017bf:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8017c5:	6a 00                	push   $0x0
  8017c7:	6a 00                	push   $0x0
  8017c9:	6a 00                	push   $0x0
  8017cb:	52                   	push   %edx
  8017cc:	50                   	push   %eax
  8017cd:	6a 28                	push   $0x28
  8017cf:	e8 5b fb ff ff       	call   80132f <syscall>
  8017d4:	83 c4 18             	add    $0x18,%esp
}
  8017d7:	c9                   	leave  
  8017d8:	c3                   	ret    

008017d9 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8017d9:	55                   	push   %ebp
  8017da:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8017dc:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8017df:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8017e5:	6a 00                	push   $0x0
  8017e7:	51                   	push   %ecx
  8017e8:	ff 75 10             	pushl  0x10(%ebp)
  8017eb:	52                   	push   %edx
  8017ec:	50                   	push   %eax
  8017ed:	6a 29                	push   $0x29
  8017ef:	e8 3b fb ff ff       	call   80132f <syscall>
  8017f4:	83 c4 18             	add    $0x18,%esp
}
  8017f7:	c9                   	leave  
  8017f8:	c3                   	ret    

008017f9 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8017f9:	55                   	push   %ebp
  8017fa:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8017fc:	6a 00                	push   $0x0
  8017fe:	6a 00                	push   $0x0
  801800:	ff 75 10             	pushl  0x10(%ebp)
  801803:	ff 75 0c             	pushl  0xc(%ebp)
  801806:	ff 75 08             	pushl  0x8(%ebp)
  801809:	6a 12                	push   $0x12
  80180b:	e8 1f fb ff ff       	call   80132f <syscall>
  801810:	83 c4 18             	add    $0x18,%esp
	return ;
  801813:	90                   	nop
}
  801814:	c9                   	leave  
  801815:	c3                   	ret    

00801816 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801816:	55                   	push   %ebp
  801817:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801819:	8b 55 0c             	mov    0xc(%ebp),%edx
  80181c:	8b 45 08             	mov    0x8(%ebp),%eax
  80181f:	6a 00                	push   $0x0
  801821:	6a 00                	push   $0x0
  801823:	6a 00                	push   $0x0
  801825:	52                   	push   %edx
  801826:	50                   	push   %eax
  801827:	6a 2a                	push   $0x2a
  801829:	e8 01 fb ff ff       	call   80132f <syscall>
  80182e:	83 c4 18             	add    $0x18,%esp
	return;
  801831:	90                   	nop
}
  801832:	c9                   	leave  
  801833:	c3                   	ret    

00801834 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801834:	55                   	push   %ebp
  801835:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801837:	6a 00                	push   $0x0
  801839:	6a 00                	push   $0x0
  80183b:	6a 00                	push   $0x0
  80183d:	6a 00                	push   $0x0
  80183f:	6a 00                	push   $0x0
  801841:	6a 2b                	push   $0x2b
  801843:	e8 e7 fa ff ff       	call   80132f <syscall>
  801848:	83 c4 18             	add    $0x18,%esp
}
  80184b:	c9                   	leave  
  80184c:	c3                   	ret    

0080184d <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  80184d:	55                   	push   %ebp
  80184e:	89 e5                	mov    %esp,%ebp
  801850:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801853:	83 ec 04             	sub    $0x4,%esp
  801856:	68 08 23 80 00       	push   $0x802308
  80185b:	68 0a 01 00 00       	push   $0x10a
  801860:	68 18 23 80 00       	push   $0x802318
  801865:	e8 38 00 00 00       	call   8018a2 <_panic>

0080186a <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  80186a:	55                   	push   %ebp
  80186b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  80186d:	6a 00                	push   $0x0
  80186f:	6a 00                	push   $0x0
  801871:	6a 00                	push   $0x0
  801873:	ff 75 0c             	pushl  0xc(%ebp)
  801876:	ff 75 08             	pushl  0x8(%ebp)
  801879:	6a 33                	push   $0x33
  80187b:	e8 af fa ff ff       	call   80132f <syscall>
  801880:	83 c4 18             	add    $0x18,%esp
	return;
  801883:	90                   	nop
}
  801884:	c9                   	leave  
  801885:	c3                   	ret    

00801886 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801886:	55                   	push   %ebp
  801887:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801889:	6a 00                	push   $0x0
  80188b:	6a 00                	push   $0x0
  80188d:	6a 00                	push   $0x0
  80188f:	ff 75 0c             	pushl  0xc(%ebp)
  801892:	ff 75 08             	pushl  0x8(%ebp)
  801895:	6a 34                	push   $0x34
  801897:	e8 93 fa ff ff       	call   80132f <syscall>
  80189c:	83 c4 18             	add    $0x18,%esp
	return ;
  80189f:	90                   	nop
}
  8018a0:	c9                   	leave  
  8018a1:	c3                   	ret    

008018a2 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  8018a2:	55                   	push   %ebp
  8018a3:	89 e5                	mov    %esp,%ebp
  8018a5:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  8018a8:	8d 45 10             	lea    0x10(%ebp),%eax
  8018ab:	83 c0 04             	add    $0x4,%eax
  8018ae:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8018b1:	a1 ac 31 a0 00       	mov    0xa031ac,%eax
  8018b6:	85 c0                	test   %eax,%eax
  8018b8:	74 16                	je     8018d0 <_panic+0x2e>
		cprintf("%s: ", argv0);
  8018ba:	a1 ac 31 a0 00       	mov    0xa031ac,%eax
  8018bf:	83 ec 08             	sub    $0x8,%esp
  8018c2:	50                   	push   %eax
  8018c3:	68 28 23 80 00       	push   $0x802328
  8018c8:	e8 7d eb ff ff       	call   80044a <cprintf>
  8018cd:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8018d0:	a1 04 30 80 00       	mov    0x803004,%eax
  8018d5:	83 ec 0c             	sub    $0xc,%esp
  8018d8:	ff 75 0c             	pushl  0xc(%ebp)
  8018db:	ff 75 08             	pushl  0x8(%ebp)
  8018de:	50                   	push   %eax
  8018df:	68 30 23 80 00       	push   $0x802330
  8018e4:	6a 74                	push   $0x74
  8018e6:	e8 8c eb ff ff       	call   800477 <cprintf_colored>
  8018eb:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8018ee:	8b 45 10             	mov    0x10(%ebp),%eax
  8018f1:	83 ec 08             	sub    $0x8,%esp
  8018f4:	ff 75 f4             	pushl  -0xc(%ebp)
  8018f7:	50                   	push   %eax
  8018f8:	e8 de ea ff ff       	call   8003db <vcprintf>
  8018fd:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  801900:	83 ec 08             	sub    $0x8,%esp
  801903:	6a 00                	push   $0x0
  801905:	68 58 23 80 00       	push   $0x802358
  80190a:	e8 cc ea ff ff       	call   8003db <vcprintf>
  80190f:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  801912:	e8 45 ea ff ff       	call   80035c <exit>

	// should not return here
	while (1) ;
  801917:	eb fe                	jmp    801917 <_panic+0x75>

00801919 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  801919:	55                   	push   %ebp
  80191a:	89 e5                	mov    %esp,%ebp
  80191c:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  80191f:	a1 20 30 80 00       	mov    0x803020,%eax
  801924:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  80192a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80192d:	39 c2                	cmp    %eax,%edx
  80192f:	74 14                	je     801945 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  801931:	83 ec 04             	sub    $0x4,%esp
  801934:	68 5c 23 80 00       	push   $0x80235c
  801939:	6a 26                	push   $0x26
  80193b:	68 a8 23 80 00       	push   $0x8023a8
  801940:	e8 5d ff ff ff       	call   8018a2 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  801945:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  80194c:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801953:	e9 c5 00 00 00       	jmp    801a1d <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  801958:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80195b:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801962:	8b 45 08             	mov    0x8(%ebp),%eax
  801965:	01 d0                	add    %edx,%eax
  801967:	8b 00                	mov    (%eax),%eax
  801969:	85 c0                	test   %eax,%eax
  80196b:	75 08                	jne    801975 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  80196d:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  801970:	e9 a5 00 00 00       	jmp    801a1a <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  801975:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80197c:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  801983:	eb 69                	jmp    8019ee <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  801985:	a1 20 30 80 00       	mov    0x803020,%eax
  80198a:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801990:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801993:	89 d0                	mov    %edx,%eax
  801995:	01 c0                	add    %eax,%eax
  801997:	01 d0                	add    %edx,%eax
  801999:	c1 e0 03             	shl    $0x3,%eax
  80199c:	01 c8                	add    %ecx,%eax
  80199e:	8a 40 04             	mov    0x4(%eax),%al
  8019a1:	84 c0                	test   %al,%al
  8019a3:	75 46                	jne    8019eb <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8019a5:	a1 20 30 80 00       	mov    0x803020,%eax
  8019aa:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8019b0:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8019b3:	89 d0                	mov    %edx,%eax
  8019b5:	01 c0                	add    %eax,%eax
  8019b7:	01 d0                	add    %edx,%eax
  8019b9:	c1 e0 03             	shl    $0x3,%eax
  8019bc:	01 c8                	add    %ecx,%eax
  8019be:	8b 00                	mov    (%eax),%eax
  8019c0:	89 45 dc             	mov    %eax,-0x24(%ebp)
  8019c3:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8019c6:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8019cb:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  8019cd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8019d0:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8019d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8019da:	01 c8                	add    %ecx,%eax
  8019dc:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8019de:	39 c2                	cmp    %eax,%edx
  8019e0:	75 09                	jne    8019eb <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  8019e2:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  8019e9:	eb 15                	jmp    801a00 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8019eb:	ff 45 e8             	incl   -0x18(%ebp)
  8019ee:	a1 20 30 80 00       	mov    0x803020,%eax
  8019f3:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8019f9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8019fc:	39 c2                	cmp    %eax,%edx
  8019fe:	77 85                	ja     801985 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  801a00:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801a04:	75 14                	jne    801a1a <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  801a06:	83 ec 04             	sub    $0x4,%esp
  801a09:	68 b4 23 80 00       	push   $0x8023b4
  801a0e:	6a 3a                	push   $0x3a
  801a10:	68 a8 23 80 00       	push   $0x8023a8
  801a15:	e8 88 fe ff ff       	call   8018a2 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  801a1a:	ff 45 f0             	incl   -0x10(%ebp)
  801a1d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801a20:	3b 45 0c             	cmp    0xc(%ebp),%eax
  801a23:	0f 8c 2f ff ff ff    	jl     801958 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  801a29:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801a30:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  801a37:	eb 26                	jmp    801a5f <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  801a39:	a1 20 30 80 00       	mov    0x803020,%eax
  801a3e:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801a44:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801a47:	89 d0                	mov    %edx,%eax
  801a49:	01 c0                	add    %eax,%eax
  801a4b:	01 d0                	add    %edx,%eax
  801a4d:	c1 e0 03             	shl    $0x3,%eax
  801a50:	01 c8                	add    %ecx,%eax
  801a52:	8a 40 04             	mov    0x4(%eax),%al
  801a55:	3c 01                	cmp    $0x1,%al
  801a57:	75 03                	jne    801a5c <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  801a59:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801a5c:	ff 45 e0             	incl   -0x20(%ebp)
  801a5f:	a1 20 30 80 00       	mov    0x803020,%eax
  801a64:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801a6a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a6d:	39 c2                	cmp    %eax,%edx
  801a6f:	77 c8                	ja     801a39 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  801a71:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a74:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  801a77:	74 14                	je     801a8d <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  801a79:	83 ec 04             	sub    $0x4,%esp
  801a7c:	68 08 24 80 00       	push   $0x802408
  801a81:	6a 44                	push   $0x44
  801a83:	68 a8 23 80 00       	push   $0x8023a8
  801a88:	e8 15 fe ff ff       	call   8018a2 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  801a8d:	90                   	nop
  801a8e:	c9                   	leave  
  801a8f:	c3                   	ret    

00801a90 <__udivdi3>:
  801a90:	55                   	push   %ebp
  801a91:	57                   	push   %edi
  801a92:	56                   	push   %esi
  801a93:	53                   	push   %ebx
  801a94:	83 ec 1c             	sub    $0x1c,%esp
  801a97:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801a9b:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801a9f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801aa3:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801aa7:	89 ca                	mov    %ecx,%edx
  801aa9:	89 f8                	mov    %edi,%eax
  801aab:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801aaf:	85 f6                	test   %esi,%esi
  801ab1:	75 2d                	jne    801ae0 <__udivdi3+0x50>
  801ab3:	39 cf                	cmp    %ecx,%edi
  801ab5:	77 65                	ja     801b1c <__udivdi3+0x8c>
  801ab7:	89 fd                	mov    %edi,%ebp
  801ab9:	85 ff                	test   %edi,%edi
  801abb:	75 0b                	jne    801ac8 <__udivdi3+0x38>
  801abd:	b8 01 00 00 00       	mov    $0x1,%eax
  801ac2:	31 d2                	xor    %edx,%edx
  801ac4:	f7 f7                	div    %edi
  801ac6:	89 c5                	mov    %eax,%ebp
  801ac8:	31 d2                	xor    %edx,%edx
  801aca:	89 c8                	mov    %ecx,%eax
  801acc:	f7 f5                	div    %ebp
  801ace:	89 c1                	mov    %eax,%ecx
  801ad0:	89 d8                	mov    %ebx,%eax
  801ad2:	f7 f5                	div    %ebp
  801ad4:	89 cf                	mov    %ecx,%edi
  801ad6:	89 fa                	mov    %edi,%edx
  801ad8:	83 c4 1c             	add    $0x1c,%esp
  801adb:	5b                   	pop    %ebx
  801adc:	5e                   	pop    %esi
  801add:	5f                   	pop    %edi
  801ade:	5d                   	pop    %ebp
  801adf:	c3                   	ret    
  801ae0:	39 ce                	cmp    %ecx,%esi
  801ae2:	77 28                	ja     801b0c <__udivdi3+0x7c>
  801ae4:	0f bd fe             	bsr    %esi,%edi
  801ae7:	83 f7 1f             	xor    $0x1f,%edi
  801aea:	75 40                	jne    801b2c <__udivdi3+0x9c>
  801aec:	39 ce                	cmp    %ecx,%esi
  801aee:	72 0a                	jb     801afa <__udivdi3+0x6a>
  801af0:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801af4:	0f 87 9e 00 00 00    	ja     801b98 <__udivdi3+0x108>
  801afa:	b8 01 00 00 00       	mov    $0x1,%eax
  801aff:	89 fa                	mov    %edi,%edx
  801b01:	83 c4 1c             	add    $0x1c,%esp
  801b04:	5b                   	pop    %ebx
  801b05:	5e                   	pop    %esi
  801b06:	5f                   	pop    %edi
  801b07:	5d                   	pop    %ebp
  801b08:	c3                   	ret    
  801b09:	8d 76 00             	lea    0x0(%esi),%esi
  801b0c:	31 ff                	xor    %edi,%edi
  801b0e:	31 c0                	xor    %eax,%eax
  801b10:	89 fa                	mov    %edi,%edx
  801b12:	83 c4 1c             	add    $0x1c,%esp
  801b15:	5b                   	pop    %ebx
  801b16:	5e                   	pop    %esi
  801b17:	5f                   	pop    %edi
  801b18:	5d                   	pop    %ebp
  801b19:	c3                   	ret    
  801b1a:	66 90                	xchg   %ax,%ax
  801b1c:	89 d8                	mov    %ebx,%eax
  801b1e:	f7 f7                	div    %edi
  801b20:	31 ff                	xor    %edi,%edi
  801b22:	89 fa                	mov    %edi,%edx
  801b24:	83 c4 1c             	add    $0x1c,%esp
  801b27:	5b                   	pop    %ebx
  801b28:	5e                   	pop    %esi
  801b29:	5f                   	pop    %edi
  801b2a:	5d                   	pop    %ebp
  801b2b:	c3                   	ret    
  801b2c:	bd 20 00 00 00       	mov    $0x20,%ebp
  801b31:	89 eb                	mov    %ebp,%ebx
  801b33:	29 fb                	sub    %edi,%ebx
  801b35:	89 f9                	mov    %edi,%ecx
  801b37:	d3 e6                	shl    %cl,%esi
  801b39:	89 c5                	mov    %eax,%ebp
  801b3b:	88 d9                	mov    %bl,%cl
  801b3d:	d3 ed                	shr    %cl,%ebp
  801b3f:	89 e9                	mov    %ebp,%ecx
  801b41:	09 f1                	or     %esi,%ecx
  801b43:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801b47:	89 f9                	mov    %edi,%ecx
  801b49:	d3 e0                	shl    %cl,%eax
  801b4b:	89 c5                	mov    %eax,%ebp
  801b4d:	89 d6                	mov    %edx,%esi
  801b4f:	88 d9                	mov    %bl,%cl
  801b51:	d3 ee                	shr    %cl,%esi
  801b53:	89 f9                	mov    %edi,%ecx
  801b55:	d3 e2                	shl    %cl,%edx
  801b57:	8b 44 24 08          	mov    0x8(%esp),%eax
  801b5b:	88 d9                	mov    %bl,%cl
  801b5d:	d3 e8                	shr    %cl,%eax
  801b5f:	09 c2                	or     %eax,%edx
  801b61:	89 d0                	mov    %edx,%eax
  801b63:	89 f2                	mov    %esi,%edx
  801b65:	f7 74 24 0c          	divl   0xc(%esp)
  801b69:	89 d6                	mov    %edx,%esi
  801b6b:	89 c3                	mov    %eax,%ebx
  801b6d:	f7 e5                	mul    %ebp
  801b6f:	39 d6                	cmp    %edx,%esi
  801b71:	72 19                	jb     801b8c <__udivdi3+0xfc>
  801b73:	74 0b                	je     801b80 <__udivdi3+0xf0>
  801b75:	89 d8                	mov    %ebx,%eax
  801b77:	31 ff                	xor    %edi,%edi
  801b79:	e9 58 ff ff ff       	jmp    801ad6 <__udivdi3+0x46>
  801b7e:	66 90                	xchg   %ax,%ax
  801b80:	8b 54 24 08          	mov    0x8(%esp),%edx
  801b84:	89 f9                	mov    %edi,%ecx
  801b86:	d3 e2                	shl    %cl,%edx
  801b88:	39 c2                	cmp    %eax,%edx
  801b8a:	73 e9                	jae    801b75 <__udivdi3+0xe5>
  801b8c:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801b8f:	31 ff                	xor    %edi,%edi
  801b91:	e9 40 ff ff ff       	jmp    801ad6 <__udivdi3+0x46>
  801b96:	66 90                	xchg   %ax,%ax
  801b98:	31 c0                	xor    %eax,%eax
  801b9a:	e9 37 ff ff ff       	jmp    801ad6 <__udivdi3+0x46>
  801b9f:	90                   	nop

00801ba0 <__umoddi3>:
  801ba0:	55                   	push   %ebp
  801ba1:	57                   	push   %edi
  801ba2:	56                   	push   %esi
  801ba3:	53                   	push   %ebx
  801ba4:	83 ec 1c             	sub    $0x1c,%esp
  801ba7:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801bab:	8b 74 24 34          	mov    0x34(%esp),%esi
  801baf:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801bb3:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801bb7:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801bbb:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801bbf:	89 f3                	mov    %esi,%ebx
  801bc1:	89 fa                	mov    %edi,%edx
  801bc3:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801bc7:	89 34 24             	mov    %esi,(%esp)
  801bca:	85 c0                	test   %eax,%eax
  801bcc:	75 1a                	jne    801be8 <__umoddi3+0x48>
  801bce:	39 f7                	cmp    %esi,%edi
  801bd0:	0f 86 a2 00 00 00    	jbe    801c78 <__umoddi3+0xd8>
  801bd6:	89 c8                	mov    %ecx,%eax
  801bd8:	89 f2                	mov    %esi,%edx
  801bda:	f7 f7                	div    %edi
  801bdc:	89 d0                	mov    %edx,%eax
  801bde:	31 d2                	xor    %edx,%edx
  801be0:	83 c4 1c             	add    $0x1c,%esp
  801be3:	5b                   	pop    %ebx
  801be4:	5e                   	pop    %esi
  801be5:	5f                   	pop    %edi
  801be6:	5d                   	pop    %ebp
  801be7:	c3                   	ret    
  801be8:	39 f0                	cmp    %esi,%eax
  801bea:	0f 87 ac 00 00 00    	ja     801c9c <__umoddi3+0xfc>
  801bf0:	0f bd e8             	bsr    %eax,%ebp
  801bf3:	83 f5 1f             	xor    $0x1f,%ebp
  801bf6:	0f 84 ac 00 00 00    	je     801ca8 <__umoddi3+0x108>
  801bfc:	bf 20 00 00 00       	mov    $0x20,%edi
  801c01:	29 ef                	sub    %ebp,%edi
  801c03:	89 fe                	mov    %edi,%esi
  801c05:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801c09:	89 e9                	mov    %ebp,%ecx
  801c0b:	d3 e0                	shl    %cl,%eax
  801c0d:	89 d7                	mov    %edx,%edi
  801c0f:	89 f1                	mov    %esi,%ecx
  801c11:	d3 ef                	shr    %cl,%edi
  801c13:	09 c7                	or     %eax,%edi
  801c15:	89 e9                	mov    %ebp,%ecx
  801c17:	d3 e2                	shl    %cl,%edx
  801c19:	89 14 24             	mov    %edx,(%esp)
  801c1c:	89 d8                	mov    %ebx,%eax
  801c1e:	d3 e0                	shl    %cl,%eax
  801c20:	89 c2                	mov    %eax,%edx
  801c22:	8b 44 24 08          	mov    0x8(%esp),%eax
  801c26:	d3 e0                	shl    %cl,%eax
  801c28:	89 44 24 04          	mov    %eax,0x4(%esp)
  801c2c:	8b 44 24 08          	mov    0x8(%esp),%eax
  801c30:	89 f1                	mov    %esi,%ecx
  801c32:	d3 e8                	shr    %cl,%eax
  801c34:	09 d0                	or     %edx,%eax
  801c36:	d3 eb                	shr    %cl,%ebx
  801c38:	89 da                	mov    %ebx,%edx
  801c3a:	f7 f7                	div    %edi
  801c3c:	89 d3                	mov    %edx,%ebx
  801c3e:	f7 24 24             	mull   (%esp)
  801c41:	89 c6                	mov    %eax,%esi
  801c43:	89 d1                	mov    %edx,%ecx
  801c45:	39 d3                	cmp    %edx,%ebx
  801c47:	0f 82 87 00 00 00    	jb     801cd4 <__umoddi3+0x134>
  801c4d:	0f 84 91 00 00 00    	je     801ce4 <__umoddi3+0x144>
  801c53:	8b 54 24 04          	mov    0x4(%esp),%edx
  801c57:	29 f2                	sub    %esi,%edx
  801c59:	19 cb                	sbb    %ecx,%ebx
  801c5b:	89 d8                	mov    %ebx,%eax
  801c5d:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801c61:	d3 e0                	shl    %cl,%eax
  801c63:	89 e9                	mov    %ebp,%ecx
  801c65:	d3 ea                	shr    %cl,%edx
  801c67:	09 d0                	or     %edx,%eax
  801c69:	89 e9                	mov    %ebp,%ecx
  801c6b:	d3 eb                	shr    %cl,%ebx
  801c6d:	89 da                	mov    %ebx,%edx
  801c6f:	83 c4 1c             	add    $0x1c,%esp
  801c72:	5b                   	pop    %ebx
  801c73:	5e                   	pop    %esi
  801c74:	5f                   	pop    %edi
  801c75:	5d                   	pop    %ebp
  801c76:	c3                   	ret    
  801c77:	90                   	nop
  801c78:	89 fd                	mov    %edi,%ebp
  801c7a:	85 ff                	test   %edi,%edi
  801c7c:	75 0b                	jne    801c89 <__umoddi3+0xe9>
  801c7e:	b8 01 00 00 00       	mov    $0x1,%eax
  801c83:	31 d2                	xor    %edx,%edx
  801c85:	f7 f7                	div    %edi
  801c87:	89 c5                	mov    %eax,%ebp
  801c89:	89 f0                	mov    %esi,%eax
  801c8b:	31 d2                	xor    %edx,%edx
  801c8d:	f7 f5                	div    %ebp
  801c8f:	89 c8                	mov    %ecx,%eax
  801c91:	f7 f5                	div    %ebp
  801c93:	89 d0                	mov    %edx,%eax
  801c95:	e9 44 ff ff ff       	jmp    801bde <__umoddi3+0x3e>
  801c9a:	66 90                	xchg   %ax,%ax
  801c9c:	89 c8                	mov    %ecx,%eax
  801c9e:	89 f2                	mov    %esi,%edx
  801ca0:	83 c4 1c             	add    $0x1c,%esp
  801ca3:	5b                   	pop    %ebx
  801ca4:	5e                   	pop    %esi
  801ca5:	5f                   	pop    %edi
  801ca6:	5d                   	pop    %ebp
  801ca7:	c3                   	ret    
  801ca8:	3b 04 24             	cmp    (%esp),%eax
  801cab:	72 06                	jb     801cb3 <__umoddi3+0x113>
  801cad:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801cb1:	77 0f                	ja     801cc2 <__umoddi3+0x122>
  801cb3:	89 f2                	mov    %esi,%edx
  801cb5:	29 f9                	sub    %edi,%ecx
  801cb7:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801cbb:	89 14 24             	mov    %edx,(%esp)
  801cbe:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801cc2:	8b 44 24 04          	mov    0x4(%esp),%eax
  801cc6:	8b 14 24             	mov    (%esp),%edx
  801cc9:	83 c4 1c             	add    $0x1c,%esp
  801ccc:	5b                   	pop    %ebx
  801ccd:	5e                   	pop    %esi
  801cce:	5f                   	pop    %edi
  801ccf:	5d                   	pop    %ebp
  801cd0:	c3                   	ret    
  801cd1:	8d 76 00             	lea    0x0(%esi),%esi
  801cd4:	2b 04 24             	sub    (%esp),%eax
  801cd7:	19 fa                	sbb    %edi,%edx
  801cd9:	89 d1                	mov    %edx,%ecx
  801cdb:	89 c6                	mov    %eax,%esi
  801cdd:	e9 71 ff ff ff       	jmp    801c53 <__umoddi3+0xb3>
  801ce2:	66 90                	xchg   %ax,%ax
  801ce4:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801ce8:	72 ea                	jb     801cd4 <__umoddi3+0x134>
  801cea:	89 d9                	mov    %ebx,%ecx
  801cec:	e9 62 ff ff ff       	jmp    801c53 <__umoddi3+0xb3>
