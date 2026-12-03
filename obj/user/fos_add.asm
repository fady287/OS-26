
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
  800053:	68 20 1d 80 00       	push   $0x801d20
  800058:	e8 f1 0e 00 00       	call   800f4e <strtol>
  80005d:	83 c4 10             	add    $0x10,%esp
  800060:	89 45 e8             	mov    %eax,-0x18(%ebp)
	i2 = strtol("200", NULL, 10);
  800063:	83 ec 04             	sub    $0x4,%esp
  800066:	6a 0a                	push   $0xa
  800068:	6a 00                	push   $0x0
  80006a:	68 24 1d 80 00       	push   $0x801d24
  80006f:	e8 da 0e 00 00       	call   800f4e <strtol>
  800074:	83 c4 10             	add    $0x10,%esp
  800077:	89 45 e4             	mov    %eax,-0x1c(%ebp)

	cprintf("%@number 1 + number 2 = %d\n", i1+i2);
  80007a:	8b 55 e8             	mov    -0x18(%ebp),%edx
  80007d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800080:	01 d0                	add    %edx,%eax
  800082:	83 ec 08             	sub    $0x8,%esp
  800085:	50                   	push   %eax
  800086:	68 28 1d 80 00       	push   $0x801d28
  80008b:	e8 d6 03 00 00       	call   800466 <cprintf>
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
  8000c6:	e8 ef 12 00 00       	call   8013ba <sys_lock_cons>
	{
		cprintf_colored(TEXT_green + TEXTBG_blue, "sum 1->%d = %lld\n", N, sum);
  8000cb:	83 ec 0c             	sub    $0xc,%esp
  8000ce:	ff 75 f4             	pushl  -0xc(%ebp)
  8000d1:	ff 75 f0             	pushl  -0x10(%ebp)
  8000d4:	ff 75 e0             	pushl  -0x20(%ebp)
  8000d7:	68 44 1d 80 00       	push   $0x801d44
  8000dc:	6a 12                	push   $0x12
  8000de:	e8 b0 03 00 00       	call   800493 <cprintf_colored>
  8000e3:	83 c4 20             	add    $0x20,%esp
		cprintf_colored(TEXT_magenta + TEXTBG_cyan, "%~sum 1->%d = %lld\n", N, sum);
  8000e6:	83 ec 0c             	sub    $0xc,%esp
  8000e9:	ff 75 f4             	pushl  -0xc(%ebp)
  8000ec:	ff 75 f0             	pushl  -0x10(%ebp)
  8000ef:	ff 75 e0             	pushl  -0x20(%ebp)
  8000f2:	68 56 1d 80 00       	push   $0x801d56
  8000f7:	6a 35                	push   $0x35
  8000f9:	e8 95 03 00 00       	call   800493 <cprintf_colored>
  8000fe:	83 c4 20             	add    $0x20,%esp
	}
	sys_unlock_cons();
  800101:	e8 ce 12 00 00       	call   8013d4 <sys_unlock_cons>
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
  800115:	e8 18 15 00 00       	call   801632 <sys_getenvindex>
  80011a:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  80011d:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800120:	89 d0                	mov    %edx,%eax
  800122:	c1 e0 03             	shl    $0x3,%eax
  800125:	01 d0                	add    %edx,%eax
  800127:	c1 e0 05             	shl    $0x5,%eax
  80012a:	01 d0                	add    %edx,%eax
  80012c:	c1 e0 04             	shl    $0x4,%eax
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
  80017a:	0f 84 d4 01 00 00    	je     800354 <libmain+0x24b>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800180:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800186:	bb e7 1e 80 00       	mov    $0x801ee7,%ebx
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
  8001be:	e8 6f 16 00 00       	call   801832 <sys_utilities>
  8001c3:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8001c6:	e8 ef 11 00 00       	call   8013ba <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8001cb:	83 ec 0c             	sub    $0xc,%esp
  8001ce:	68 84 1d 80 00       	push   $0x801d84
  8001d3:	e8 8e 02 00 00       	call   800466 <cprintf>
  8001d8:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  8001db:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8001de:	85 c0                	test   %eax,%eax
  8001e0:	74 58                	je     80023a <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8001e2:	e8 69 16 00 00       	call   801850 <sys_get_optimal_num_faults>
  8001e7:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8001ea:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8001f0:	bb 4b 1f 80 00       	mov    $0x801f4b,%ebx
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
  80021d:	e8 10 16 00 00       	call   801832 <sys_utilities>
  800222:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800225:	83 ec 08             	sub    $0x8,%esp
  800228:	ff 75 dc             	pushl  -0x24(%ebp)
  80022b:	68 ac 1d 80 00       	push   $0x801dac
  800230:	e8 31 02 00 00       	call   800466 <cprintf>
  800235:	83 c4 10             	add    $0x10,%esp
  800238:	eb 59                	jmp    800293 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  80023a:	a1 20 30 80 00       	mov    0x803020,%eax
  80023f:	8b 90 08 12 00 00    	mov    0x1208(%eax),%edx
  800245:	a1 20 30 80 00       	mov    0x803020,%eax
  80024a:	8b 80 ec 11 00 00    	mov    0x11ec(%eax),%eax
  800250:	83 ec 04             	sub    $0x4,%esp
  800253:	52                   	push   %edx
  800254:	50                   	push   %eax
  800255:	68 d0 1d 80 00       	push   $0x801dd0
  80025a:	e8 07 02 00 00       	call   800466 <cprintf>
  80025f:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800262:	a1 20 30 80 00       	mov    0x803020,%eax
  800267:	8b 88 f8 11 00 00    	mov    0x11f8(%eax),%ecx
  80026d:	a1 20 30 80 00       	mov    0x803020,%eax
  800272:	8b 90 f4 11 00 00    	mov    0x11f4(%eax),%edx
  800278:	a1 20 30 80 00       	mov    0x803020,%eax
  80027d:	8b 80 f0 11 00 00    	mov    0x11f0(%eax),%eax
  800283:	51                   	push   %ecx
  800284:	52                   	push   %edx
  800285:	50                   	push   %eax
  800286:	68 fc 1d 80 00       	push   $0x801dfc
  80028b:	e8 d6 01 00 00       	call   800466 <cprintf>
  800290:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800293:	a1 20 30 80 00       	mov    0x803020,%eax
  800298:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  80029e:	83 ec 08             	sub    $0x8,%esp
  8002a1:	50                   	push   %eax
  8002a2:	68 59 1e 80 00       	push   $0x801e59
  8002a7:	e8 ba 01 00 00       	call   800466 <cprintf>
  8002ac:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  8002af:	83 ec 0c             	sub    $0xc,%esp
  8002b2:	68 72 1e 80 00       	push   $0x801e72
  8002b7:	e8 aa 01 00 00       	call   800466 <cprintf>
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
  8002e1:	68 8e 1e 80 00       	push   $0x801e8e
  8002e6:	e8 7b 01 00 00       	call   800466 <cprintf>
  8002eb:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8002ee:	ff 45 e4             	incl   -0x1c(%ebp)
  8002f1:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  8002f5:	7e d1                	jle    8002c8 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  8002f7:	83 ec 0c             	sub    $0xc,%esp
  8002fa:	68 9d 1e 80 00       	push   $0x801e9d
  8002ff:	e8 62 01 00 00       	call   800466 <cprintf>
  800304:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800307:	a1 20 30 80 00       	mov    0x803020,%eax
  80030c:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  800312:	83 ec 08             	sub    $0x8,%esp
  800315:	50                   	push   %eax
  800316:	68 a4 1e 80 00       	push   $0x801ea4
  80031b:	e8 46 01 00 00       	call   800466 <cprintf>
  800320:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800323:	a1 20 30 80 00       	mov    0x803020,%eax
  800328:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  80032e:	83 ec 08             	sub    $0x8,%esp
  800331:	50                   	push   %eax
  800332:	68 c4 1e 80 00       	push   $0x801ec4
  800337:	e8 2a 01 00 00       	call   800466 <cprintf>
  80033c:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  80033f:	83 ec 0c             	sub    $0xc,%esp
  800342:	68 84 1d 80 00       	push   $0x801d84
  800347:	e8 1a 01 00 00       	call   800466 <cprintf>
  80034c:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  80034f:	e8 80 10 00 00       	call   8013d4 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800354:	e8 1f 00 00 00       	call   800378 <exit>
}
  800359:	90                   	nop
  80035a:	8d 65 f4             	lea    -0xc(%ebp),%esp
  80035d:	5b                   	pop    %ebx
  80035e:	5e                   	pop    %esi
  80035f:	5f                   	pop    %edi
  800360:	5d                   	pop    %ebp
  800361:	c3                   	ret    

00800362 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800362:	55                   	push   %ebp
  800363:	89 e5                	mov    %esp,%ebp
  800365:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800368:	83 ec 0c             	sub    $0xc,%esp
  80036b:	6a 00                	push   $0x0
  80036d:	e8 8c 12 00 00       	call   8015fe <sys_destroy_env>
  800372:	83 c4 10             	add    $0x10,%esp
}
  800375:	90                   	nop
  800376:	c9                   	leave  
  800377:	c3                   	ret    

00800378 <exit>:

void
exit(void)
{
  800378:	55                   	push   %ebp
  800379:	89 e5                	mov    %esp,%ebp
  80037b:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  80037e:	e8 e1 12 00 00       	call   801664 <sys_exit_env>
}
  800383:	90                   	nop
  800384:	c9                   	leave  
  800385:	c3                   	ret    

00800386 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800386:	55                   	push   %ebp
  800387:	89 e5                	mov    %esp,%ebp
  800389:	53                   	push   %ebx
  80038a:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  80038d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800390:	8b 00                	mov    (%eax),%eax
  800392:	8d 48 01             	lea    0x1(%eax),%ecx
  800395:	8b 55 0c             	mov    0xc(%ebp),%edx
  800398:	89 0a                	mov    %ecx,(%edx)
  80039a:	8b 55 08             	mov    0x8(%ebp),%edx
  80039d:	88 d1                	mov    %dl,%cl
  80039f:	8b 55 0c             	mov    0xc(%ebp),%edx
  8003a2:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  8003a6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003a9:	8b 00                	mov    (%eax),%eax
  8003ab:	3d ff 00 00 00       	cmp    $0xff,%eax
  8003b0:	75 30                	jne    8003e2 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  8003b2:	8b 15 28 31 80 00    	mov    0x803128,%edx
  8003b8:	a0 40 30 80 00       	mov    0x803040,%al
  8003bd:	0f b6 c0             	movzbl %al,%eax
  8003c0:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8003c3:	8b 09                	mov    (%ecx),%ecx
  8003c5:	89 cb                	mov    %ecx,%ebx
  8003c7:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8003ca:	83 c1 08             	add    $0x8,%ecx
  8003cd:	52                   	push   %edx
  8003ce:	50                   	push   %eax
  8003cf:	53                   	push   %ebx
  8003d0:	51                   	push   %ecx
  8003d1:	e8 a0 0f 00 00       	call   801376 <sys_cputs>
  8003d6:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  8003d9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003dc:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  8003e2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003e5:	8b 40 04             	mov    0x4(%eax),%eax
  8003e8:	8d 50 01             	lea    0x1(%eax),%edx
  8003eb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003ee:	89 50 04             	mov    %edx,0x4(%eax)
}
  8003f1:	90                   	nop
  8003f2:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8003f5:	c9                   	leave  
  8003f6:	c3                   	ret    

008003f7 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  8003f7:	55                   	push   %ebp
  8003f8:	89 e5                	mov    %esp,%ebp
  8003fa:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800400:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800407:	00 00 00 
	b.cnt = 0;
  80040a:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800411:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800414:	ff 75 0c             	pushl  0xc(%ebp)
  800417:	ff 75 08             	pushl  0x8(%ebp)
  80041a:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800420:	50                   	push   %eax
  800421:	68 86 03 80 00       	push   $0x800386
  800426:	e8 5a 02 00 00       	call   800685 <vprintfmt>
  80042b:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  80042e:	8b 15 28 31 80 00    	mov    0x803128,%edx
  800434:	a0 40 30 80 00       	mov    0x803040,%al
  800439:	0f b6 c0             	movzbl %al,%eax
  80043c:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800442:	52                   	push   %edx
  800443:	50                   	push   %eax
  800444:	51                   	push   %ecx
  800445:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80044b:	83 c0 08             	add    $0x8,%eax
  80044e:	50                   	push   %eax
  80044f:	e8 22 0f 00 00       	call   801376 <sys_cputs>
  800454:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800457:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  80045e:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800464:	c9                   	leave  
  800465:	c3                   	ret    

00800466 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800466:	55                   	push   %ebp
  800467:	89 e5                	mov    %esp,%ebp
  800469:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80046c:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  800473:	8d 45 0c             	lea    0xc(%ebp),%eax
  800476:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800479:	8b 45 08             	mov    0x8(%ebp),%eax
  80047c:	83 ec 08             	sub    $0x8,%esp
  80047f:	ff 75 f4             	pushl  -0xc(%ebp)
  800482:	50                   	push   %eax
  800483:	e8 6f ff ff ff       	call   8003f7 <vcprintf>
  800488:	83 c4 10             	add    $0x10,%esp
  80048b:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  80048e:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800491:	c9                   	leave  
  800492:	c3                   	ret    

00800493 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800493:	55                   	push   %ebp
  800494:	89 e5                	mov    %esp,%ebp
  800496:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800499:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  8004a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8004a3:	c1 e0 08             	shl    $0x8,%eax
  8004a6:	a3 28 31 80 00       	mov    %eax,0x803128
	va_start(ap, fmt);
  8004ab:	8d 45 0c             	lea    0xc(%ebp),%eax
  8004ae:	83 c0 04             	add    $0x4,%eax
  8004b1:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8004b4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8004b7:	83 ec 08             	sub    $0x8,%esp
  8004ba:	ff 75 f4             	pushl  -0xc(%ebp)
  8004bd:	50                   	push   %eax
  8004be:	e8 34 ff ff ff       	call   8003f7 <vcprintf>
  8004c3:	83 c4 10             	add    $0x10,%esp
  8004c6:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  8004c9:	c7 05 28 31 80 00 00 	movl   $0x700,0x803128
  8004d0:	07 00 00 

	return cnt;
  8004d3:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8004d6:	c9                   	leave  
  8004d7:	c3                   	ret    

008004d8 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  8004d8:	55                   	push   %ebp
  8004d9:	89 e5                	mov    %esp,%ebp
  8004db:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  8004de:	e8 d7 0e 00 00       	call   8013ba <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  8004e3:	8d 45 0c             	lea    0xc(%ebp),%eax
  8004e6:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  8004e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8004ec:	83 ec 08             	sub    $0x8,%esp
  8004ef:	ff 75 f4             	pushl  -0xc(%ebp)
  8004f2:	50                   	push   %eax
  8004f3:	e8 ff fe ff ff       	call   8003f7 <vcprintf>
  8004f8:	83 c4 10             	add    $0x10,%esp
  8004fb:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  8004fe:	e8 d1 0e 00 00       	call   8013d4 <sys_unlock_cons>
	return cnt;
  800503:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800506:	c9                   	leave  
  800507:	c3                   	ret    

00800508 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800508:	55                   	push   %ebp
  800509:	89 e5                	mov    %esp,%ebp
  80050b:	53                   	push   %ebx
  80050c:	83 ec 14             	sub    $0x14,%esp
  80050f:	8b 45 10             	mov    0x10(%ebp),%eax
  800512:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800515:	8b 45 14             	mov    0x14(%ebp),%eax
  800518:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  80051b:	8b 45 18             	mov    0x18(%ebp),%eax
  80051e:	ba 00 00 00 00       	mov    $0x0,%edx
  800523:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800526:	77 55                	ja     80057d <printnum+0x75>
  800528:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80052b:	72 05                	jb     800532 <printnum+0x2a>
  80052d:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800530:	77 4b                	ja     80057d <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800532:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800535:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800538:	8b 45 18             	mov    0x18(%ebp),%eax
  80053b:	ba 00 00 00 00       	mov    $0x0,%edx
  800540:	52                   	push   %edx
  800541:	50                   	push   %eax
  800542:	ff 75 f4             	pushl  -0xc(%ebp)
  800545:	ff 75 f0             	pushl  -0x10(%ebp)
  800548:	e8 5f 15 00 00       	call   801aac <__udivdi3>
  80054d:	83 c4 10             	add    $0x10,%esp
  800550:	83 ec 04             	sub    $0x4,%esp
  800553:	ff 75 20             	pushl  0x20(%ebp)
  800556:	53                   	push   %ebx
  800557:	ff 75 18             	pushl  0x18(%ebp)
  80055a:	52                   	push   %edx
  80055b:	50                   	push   %eax
  80055c:	ff 75 0c             	pushl  0xc(%ebp)
  80055f:	ff 75 08             	pushl  0x8(%ebp)
  800562:	e8 a1 ff ff ff       	call   800508 <printnum>
  800567:	83 c4 20             	add    $0x20,%esp
  80056a:	eb 1a                	jmp    800586 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  80056c:	83 ec 08             	sub    $0x8,%esp
  80056f:	ff 75 0c             	pushl  0xc(%ebp)
  800572:	ff 75 20             	pushl  0x20(%ebp)
  800575:	8b 45 08             	mov    0x8(%ebp),%eax
  800578:	ff d0                	call   *%eax
  80057a:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  80057d:	ff 4d 1c             	decl   0x1c(%ebp)
  800580:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800584:	7f e6                	jg     80056c <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800586:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800589:	bb 00 00 00 00       	mov    $0x0,%ebx
  80058e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800591:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800594:	53                   	push   %ebx
  800595:	51                   	push   %ecx
  800596:	52                   	push   %edx
  800597:	50                   	push   %eax
  800598:	e8 1f 16 00 00       	call   801bbc <__umoddi3>
  80059d:	83 c4 10             	add    $0x10,%esp
  8005a0:	05 d4 21 80 00       	add    $0x8021d4,%eax
  8005a5:	8a 00                	mov    (%eax),%al
  8005a7:	0f be c0             	movsbl %al,%eax
  8005aa:	83 ec 08             	sub    $0x8,%esp
  8005ad:	ff 75 0c             	pushl  0xc(%ebp)
  8005b0:	50                   	push   %eax
  8005b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8005b4:	ff d0                	call   *%eax
  8005b6:	83 c4 10             	add    $0x10,%esp
}
  8005b9:	90                   	nop
  8005ba:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8005bd:	c9                   	leave  
  8005be:	c3                   	ret    

008005bf <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  8005bf:	55                   	push   %ebp
  8005c0:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8005c2:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8005c6:	7e 1c                	jle    8005e4 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  8005c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8005cb:	8b 00                	mov    (%eax),%eax
  8005cd:	8d 50 08             	lea    0x8(%eax),%edx
  8005d0:	8b 45 08             	mov    0x8(%ebp),%eax
  8005d3:	89 10                	mov    %edx,(%eax)
  8005d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8005d8:	8b 00                	mov    (%eax),%eax
  8005da:	83 e8 08             	sub    $0x8,%eax
  8005dd:	8b 50 04             	mov    0x4(%eax),%edx
  8005e0:	8b 00                	mov    (%eax),%eax
  8005e2:	eb 40                	jmp    800624 <getuint+0x65>
	else if (lflag)
  8005e4:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8005e8:	74 1e                	je     800608 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  8005ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8005ed:	8b 00                	mov    (%eax),%eax
  8005ef:	8d 50 04             	lea    0x4(%eax),%edx
  8005f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8005f5:	89 10                	mov    %edx,(%eax)
  8005f7:	8b 45 08             	mov    0x8(%ebp),%eax
  8005fa:	8b 00                	mov    (%eax),%eax
  8005fc:	83 e8 04             	sub    $0x4,%eax
  8005ff:	8b 00                	mov    (%eax),%eax
  800601:	ba 00 00 00 00       	mov    $0x0,%edx
  800606:	eb 1c                	jmp    800624 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800608:	8b 45 08             	mov    0x8(%ebp),%eax
  80060b:	8b 00                	mov    (%eax),%eax
  80060d:	8d 50 04             	lea    0x4(%eax),%edx
  800610:	8b 45 08             	mov    0x8(%ebp),%eax
  800613:	89 10                	mov    %edx,(%eax)
  800615:	8b 45 08             	mov    0x8(%ebp),%eax
  800618:	8b 00                	mov    (%eax),%eax
  80061a:	83 e8 04             	sub    $0x4,%eax
  80061d:	8b 00                	mov    (%eax),%eax
  80061f:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800624:	5d                   	pop    %ebp
  800625:	c3                   	ret    

00800626 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800626:	55                   	push   %ebp
  800627:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800629:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80062d:	7e 1c                	jle    80064b <getint+0x25>
		return va_arg(*ap, long long);
  80062f:	8b 45 08             	mov    0x8(%ebp),%eax
  800632:	8b 00                	mov    (%eax),%eax
  800634:	8d 50 08             	lea    0x8(%eax),%edx
  800637:	8b 45 08             	mov    0x8(%ebp),%eax
  80063a:	89 10                	mov    %edx,(%eax)
  80063c:	8b 45 08             	mov    0x8(%ebp),%eax
  80063f:	8b 00                	mov    (%eax),%eax
  800641:	83 e8 08             	sub    $0x8,%eax
  800644:	8b 50 04             	mov    0x4(%eax),%edx
  800647:	8b 00                	mov    (%eax),%eax
  800649:	eb 38                	jmp    800683 <getint+0x5d>
	else if (lflag)
  80064b:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80064f:	74 1a                	je     80066b <getint+0x45>
		return va_arg(*ap, long);
  800651:	8b 45 08             	mov    0x8(%ebp),%eax
  800654:	8b 00                	mov    (%eax),%eax
  800656:	8d 50 04             	lea    0x4(%eax),%edx
  800659:	8b 45 08             	mov    0x8(%ebp),%eax
  80065c:	89 10                	mov    %edx,(%eax)
  80065e:	8b 45 08             	mov    0x8(%ebp),%eax
  800661:	8b 00                	mov    (%eax),%eax
  800663:	83 e8 04             	sub    $0x4,%eax
  800666:	8b 00                	mov    (%eax),%eax
  800668:	99                   	cltd   
  800669:	eb 18                	jmp    800683 <getint+0x5d>
	else
		return va_arg(*ap, int);
  80066b:	8b 45 08             	mov    0x8(%ebp),%eax
  80066e:	8b 00                	mov    (%eax),%eax
  800670:	8d 50 04             	lea    0x4(%eax),%edx
  800673:	8b 45 08             	mov    0x8(%ebp),%eax
  800676:	89 10                	mov    %edx,(%eax)
  800678:	8b 45 08             	mov    0x8(%ebp),%eax
  80067b:	8b 00                	mov    (%eax),%eax
  80067d:	83 e8 04             	sub    $0x4,%eax
  800680:	8b 00                	mov    (%eax),%eax
  800682:	99                   	cltd   
}
  800683:	5d                   	pop    %ebp
  800684:	c3                   	ret    

00800685 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800685:	55                   	push   %ebp
  800686:	89 e5                	mov    %esp,%ebp
  800688:	56                   	push   %esi
  800689:	53                   	push   %ebx
  80068a:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  80068d:	eb 17                	jmp    8006a6 <vprintfmt+0x21>
			if (ch == '\0')
  80068f:	85 db                	test   %ebx,%ebx
  800691:	0f 84 c1 03 00 00    	je     800a58 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800697:	83 ec 08             	sub    $0x8,%esp
  80069a:	ff 75 0c             	pushl  0xc(%ebp)
  80069d:	53                   	push   %ebx
  80069e:	8b 45 08             	mov    0x8(%ebp),%eax
  8006a1:	ff d0                	call   *%eax
  8006a3:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8006a6:	8b 45 10             	mov    0x10(%ebp),%eax
  8006a9:	8d 50 01             	lea    0x1(%eax),%edx
  8006ac:	89 55 10             	mov    %edx,0x10(%ebp)
  8006af:	8a 00                	mov    (%eax),%al
  8006b1:	0f b6 d8             	movzbl %al,%ebx
  8006b4:	83 fb 25             	cmp    $0x25,%ebx
  8006b7:	75 d6                	jne    80068f <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  8006b9:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  8006bd:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  8006c4:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  8006cb:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  8006d2:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  8006d9:	8b 45 10             	mov    0x10(%ebp),%eax
  8006dc:	8d 50 01             	lea    0x1(%eax),%edx
  8006df:	89 55 10             	mov    %edx,0x10(%ebp)
  8006e2:	8a 00                	mov    (%eax),%al
  8006e4:	0f b6 d8             	movzbl %al,%ebx
  8006e7:	8d 43 dd             	lea    -0x23(%ebx),%eax
  8006ea:	83 f8 5b             	cmp    $0x5b,%eax
  8006ed:	0f 87 3d 03 00 00    	ja     800a30 <vprintfmt+0x3ab>
  8006f3:	8b 04 85 f8 21 80 00 	mov    0x8021f8(,%eax,4),%eax
  8006fa:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  8006fc:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800700:	eb d7                	jmp    8006d9 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800702:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800706:	eb d1                	jmp    8006d9 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800708:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  80070f:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800712:	89 d0                	mov    %edx,%eax
  800714:	c1 e0 02             	shl    $0x2,%eax
  800717:	01 d0                	add    %edx,%eax
  800719:	01 c0                	add    %eax,%eax
  80071b:	01 d8                	add    %ebx,%eax
  80071d:	83 e8 30             	sub    $0x30,%eax
  800720:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800723:	8b 45 10             	mov    0x10(%ebp),%eax
  800726:	8a 00                	mov    (%eax),%al
  800728:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  80072b:	83 fb 2f             	cmp    $0x2f,%ebx
  80072e:	7e 3e                	jle    80076e <vprintfmt+0xe9>
  800730:	83 fb 39             	cmp    $0x39,%ebx
  800733:	7f 39                	jg     80076e <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800735:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800738:	eb d5                	jmp    80070f <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  80073a:	8b 45 14             	mov    0x14(%ebp),%eax
  80073d:	83 c0 04             	add    $0x4,%eax
  800740:	89 45 14             	mov    %eax,0x14(%ebp)
  800743:	8b 45 14             	mov    0x14(%ebp),%eax
  800746:	83 e8 04             	sub    $0x4,%eax
  800749:	8b 00                	mov    (%eax),%eax
  80074b:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  80074e:	eb 1f                	jmp    80076f <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800750:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800754:	79 83                	jns    8006d9 <vprintfmt+0x54>
				width = 0;
  800756:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  80075d:	e9 77 ff ff ff       	jmp    8006d9 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800762:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800769:	e9 6b ff ff ff       	jmp    8006d9 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  80076e:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  80076f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800773:	0f 89 60 ff ff ff    	jns    8006d9 <vprintfmt+0x54>
				width = precision, precision = -1;
  800779:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80077c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  80077f:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800786:	e9 4e ff ff ff       	jmp    8006d9 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  80078b:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  80078e:	e9 46 ff ff ff       	jmp    8006d9 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800793:	8b 45 14             	mov    0x14(%ebp),%eax
  800796:	83 c0 04             	add    $0x4,%eax
  800799:	89 45 14             	mov    %eax,0x14(%ebp)
  80079c:	8b 45 14             	mov    0x14(%ebp),%eax
  80079f:	83 e8 04             	sub    $0x4,%eax
  8007a2:	8b 00                	mov    (%eax),%eax
  8007a4:	83 ec 08             	sub    $0x8,%esp
  8007a7:	ff 75 0c             	pushl  0xc(%ebp)
  8007aa:	50                   	push   %eax
  8007ab:	8b 45 08             	mov    0x8(%ebp),%eax
  8007ae:	ff d0                	call   *%eax
  8007b0:	83 c4 10             	add    $0x10,%esp
			break;
  8007b3:	e9 9b 02 00 00       	jmp    800a53 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  8007b8:	8b 45 14             	mov    0x14(%ebp),%eax
  8007bb:	83 c0 04             	add    $0x4,%eax
  8007be:	89 45 14             	mov    %eax,0x14(%ebp)
  8007c1:	8b 45 14             	mov    0x14(%ebp),%eax
  8007c4:	83 e8 04             	sub    $0x4,%eax
  8007c7:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  8007c9:	85 db                	test   %ebx,%ebx
  8007cb:	79 02                	jns    8007cf <vprintfmt+0x14a>
				err = -err;
  8007cd:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  8007cf:	83 fb 64             	cmp    $0x64,%ebx
  8007d2:	7f 0b                	jg     8007df <vprintfmt+0x15a>
  8007d4:	8b 34 9d 40 20 80 00 	mov    0x802040(,%ebx,4),%esi
  8007db:	85 f6                	test   %esi,%esi
  8007dd:	75 19                	jne    8007f8 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  8007df:	53                   	push   %ebx
  8007e0:	68 e5 21 80 00       	push   $0x8021e5
  8007e5:	ff 75 0c             	pushl  0xc(%ebp)
  8007e8:	ff 75 08             	pushl  0x8(%ebp)
  8007eb:	e8 70 02 00 00       	call   800a60 <printfmt>
  8007f0:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  8007f3:	e9 5b 02 00 00       	jmp    800a53 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  8007f8:	56                   	push   %esi
  8007f9:	68 ee 21 80 00       	push   $0x8021ee
  8007fe:	ff 75 0c             	pushl  0xc(%ebp)
  800801:	ff 75 08             	pushl  0x8(%ebp)
  800804:	e8 57 02 00 00       	call   800a60 <printfmt>
  800809:	83 c4 10             	add    $0x10,%esp
			break;
  80080c:	e9 42 02 00 00       	jmp    800a53 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800811:	8b 45 14             	mov    0x14(%ebp),%eax
  800814:	83 c0 04             	add    $0x4,%eax
  800817:	89 45 14             	mov    %eax,0x14(%ebp)
  80081a:	8b 45 14             	mov    0x14(%ebp),%eax
  80081d:	83 e8 04             	sub    $0x4,%eax
  800820:	8b 30                	mov    (%eax),%esi
  800822:	85 f6                	test   %esi,%esi
  800824:	75 05                	jne    80082b <vprintfmt+0x1a6>
				p = "(null)";
  800826:	be f1 21 80 00       	mov    $0x8021f1,%esi
			if (width > 0 && padc != '-')
  80082b:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80082f:	7e 6d                	jle    80089e <vprintfmt+0x219>
  800831:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800835:	74 67                	je     80089e <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800837:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80083a:	83 ec 08             	sub    $0x8,%esp
  80083d:	50                   	push   %eax
  80083e:	56                   	push   %esi
  80083f:	e8 1e 03 00 00       	call   800b62 <strnlen>
  800844:	83 c4 10             	add    $0x10,%esp
  800847:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  80084a:	eb 16                	jmp    800862 <vprintfmt+0x1dd>
					putch(padc, putdat);
  80084c:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800850:	83 ec 08             	sub    $0x8,%esp
  800853:	ff 75 0c             	pushl  0xc(%ebp)
  800856:	50                   	push   %eax
  800857:	8b 45 08             	mov    0x8(%ebp),%eax
  80085a:	ff d0                	call   *%eax
  80085c:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  80085f:	ff 4d e4             	decl   -0x1c(%ebp)
  800862:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800866:	7f e4                	jg     80084c <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800868:	eb 34                	jmp    80089e <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  80086a:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  80086e:	74 1c                	je     80088c <vprintfmt+0x207>
  800870:	83 fb 1f             	cmp    $0x1f,%ebx
  800873:	7e 05                	jle    80087a <vprintfmt+0x1f5>
  800875:	83 fb 7e             	cmp    $0x7e,%ebx
  800878:	7e 12                	jle    80088c <vprintfmt+0x207>
					putch('?', putdat);
  80087a:	83 ec 08             	sub    $0x8,%esp
  80087d:	ff 75 0c             	pushl  0xc(%ebp)
  800880:	6a 3f                	push   $0x3f
  800882:	8b 45 08             	mov    0x8(%ebp),%eax
  800885:	ff d0                	call   *%eax
  800887:	83 c4 10             	add    $0x10,%esp
  80088a:	eb 0f                	jmp    80089b <vprintfmt+0x216>
				else
					putch(ch, putdat);
  80088c:	83 ec 08             	sub    $0x8,%esp
  80088f:	ff 75 0c             	pushl  0xc(%ebp)
  800892:	53                   	push   %ebx
  800893:	8b 45 08             	mov    0x8(%ebp),%eax
  800896:	ff d0                	call   *%eax
  800898:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  80089b:	ff 4d e4             	decl   -0x1c(%ebp)
  80089e:	89 f0                	mov    %esi,%eax
  8008a0:	8d 70 01             	lea    0x1(%eax),%esi
  8008a3:	8a 00                	mov    (%eax),%al
  8008a5:	0f be d8             	movsbl %al,%ebx
  8008a8:	85 db                	test   %ebx,%ebx
  8008aa:	74 24                	je     8008d0 <vprintfmt+0x24b>
  8008ac:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8008b0:	78 b8                	js     80086a <vprintfmt+0x1e5>
  8008b2:	ff 4d e0             	decl   -0x20(%ebp)
  8008b5:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8008b9:	79 af                	jns    80086a <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8008bb:	eb 13                	jmp    8008d0 <vprintfmt+0x24b>
				putch(' ', putdat);
  8008bd:	83 ec 08             	sub    $0x8,%esp
  8008c0:	ff 75 0c             	pushl  0xc(%ebp)
  8008c3:	6a 20                	push   $0x20
  8008c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8008c8:	ff d0                	call   *%eax
  8008ca:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8008cd:	ff 4d e4             	decl   -0x1c(%ebp)
  8008d0:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8008d4:	7f e7                	jg     8008bd <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  8008d6:	e9 78 01 00 00       	jmp    800a53 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  8008db:	83 ec 08             	sub    $0x8,%esp
  8008de:	ff 75 e8             	pushl  -0x18(%ebp)
  8008e1:	8d 45 14             	lea    0x14(%ebp),%eax
  8008e4:	50                   	push   %eax
  8008e5:	e8 3c fd ff ff       	call   800626 <getint>
  8008ea:	83 c4 10             	add    $0x10,%esp
  8008ed:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8008f0:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  8008f3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8008f6:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8008f9:	85 d2                	test   %edx,%edx
  8008fb:	79 23                	jns    800920 <vprintfmt+0x29b>
				putch('-', putdat);
  8008fd:	83 ec 08             	sub    $0x8,%esp
  800900:	ff 75 0c             	pushl  0xc(%ebp)
  800903:	6a 2d                	push   $0x2d
  800905:	8b 45 08             	mov    0x8(%ebp),%eax
  800908:	ff d0                	call   *%eax
  80090a:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  80090d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800910:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800913:	f7 d8                	neg    %eax
  800915:	83 d2 00             	adc    $0x0,%edx
  800918:	f7 da                	neg    %edx
  80091a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80091d:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800920:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800927:	e9 bc 00 00 00       	jmp    8009e8 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  80092c:	83 ec 08             	sub    $0x8,%esp
  80092f:	ff 75 e8             	pushl  -0x18(%ebp)
  800932:	8d 45 14             	lea    0x14(%ebp),%eax
  800935:	50                   	push   %eax
  800936:	e8 84 fc ff ff       	call   8005bf <getuint>
  80093b:	83 c4 10             	add    $0x10,%esp
  80093e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800941:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800944:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80094b:	e9 98 00 00 00       	jmp    8009e8 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800950:	83 ec 08             	sub    $0x8,%esp
  800953:	ff 75 0c             	pushl  0xc(%ebp)
  800956:	6a 58                	push   $0x58
  800958:	8b 45 08             	mov    0x8(%ebp),%eax
  80095b:	ff d0                	call   *%eax
  80095d:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800960:	83 ec 08             	sub    $0x8,%esp
  800963:	ff 75 0c             	pushl  0xc(%ebp)
  800966:	6a 58                	push   $0x58
  800968:	8b 45 08             	mov    0x8(%ebp),%eax
  80096b:	ff d0                	call   *%eax
  80096d:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800970:	83 ec 08             	sub    $0x8,%esp
  800973:	ff 75 0c             	pushl  0xc(%ebp)
  800976:	6a 58                	push   $0x58
  800978:	8b 45 08             	mov    0x8(%ebp),%eax
  80097b:	ff d0                	call   *%eax
  80097d:	83 c4 10             	add    $0x10,%esp
			break;
  800980:	e9 ce 00 00 00       	jmp    800a53 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800985:	83 ec 08             	sub    $0x8,%esp
  800988:	ff 75 0c             	pushl  0xc(%ebp)
  80098b:	6a 30                	push   $0x30
  80098d:	8b 45 08             	mov    0x8(%ebp),%eax
  800990:	ff d0                	call   *%eax
  800992:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800995:	83 ec 08             	sub    $0x8,%esp
  800998:	ff 75 0c             	pushl  0xc(%ebp)
  80099b:	6a 78                	push   $0x78
  80099d:	8b 45 08             	mov    0x8(%ebp),%eax
  8009a0:	ff d0                	call   *%eax
  8009a2:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  8009a5:	8b 45 14             	mov    0x14(%ebp),%eax
  8009a8:	83 c0 04             	add    $0x4,%eax
  8009ab:	89 45 14             	mov    %eax,0x14(%ebp)
  8009ae:	8b 45 14             	mov    0x14(%ebp),%eax
  8009b1:	83 e8 04             	sub    $0x4,%eax
  8009b4:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  8009b6:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8009b9:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  8009c0:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  8009c7:	eb 1f                	jmp    8009e8 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  8009c9:	83 ec 08             	sub    $0x8,%esp
  8009cc:	ff 75 e8             	pushl  -0x18(%ebp)
  8009cf:	8d 45 14             	lea    0x14(%ebp),%eax
  8009d2:	50                   	push   %eax
  8009d3:	e8 e7 fb ff ff       	call   8005bf <getuint>
  8009d8:	83 c4 10             	add    $0x10,%esp
  8009db:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8009de:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  8009e1:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  8009e8:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  8009ec:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8009ef:	83 ec 04             	sub    $0x4,%esp
  8009f2:	52                   	push   %edx
  8009f3:	ff 75 e4             	pushl  -0x1c(%ebp)
  8009f6:	50                   	push   %eax
  8009f7:	ff 75 f4             	pushl  -0xc(%ebp)
  8009fa:	ff 75 f0             	pushl  -0x10(%ebp)
  8009fd:	ff 75 0c             	pushl  0xc(%ebp)
  800a00:	ff 75 08             	pushl  0x8(%ebp)
  800a03:	e8 00 fb ff ff       	call   800508 <printnum>
  800a08:	83 c4 20             	add    $0x20,%esp
			break;
  800a0b:	eb 46                	jmp    800a53 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800a0d:	83 ec 08             	sub    $0x8,%esp
  800a10:	ff 75 0c             	pushl  0xc(%ebp)
  800a13:	53                   	push   %ebx
  800a14:	8b 45 08             	mov    0x8(%ebp),%eax
  800a17:	ff d0                	call   *%eax
  800a19:	83 c4 10             	add    $0x10,%esp
			break;
  800a1c:	eb 35                	jmp    800a53 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800a1e:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  800a25:	eb 2c                	jmp    800a53 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800a27:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  800a2e:	eb 23                	jmp    800a53 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800a30:	83 ec 08             	sub    $0x8,%esp
  800a33:	ff 75 0c             	pushl  0xc(%ebp)
  800a36:	6a 25                	push   $0x25
  800a38:	8b 45 08             	mov    0x8(%ebp),%eax
  800a3b:	ff d0                	call   *%eax
  800a3d:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800a40:	ff 4d 10             	decl   0x10(%ebp)
  800a43:	eb 03                	jmp    800a48 <vprintfmt+0x3c3>
  800a45:	ff 4d 10             	decl   0x10(%ebp)
  800a48:	8b 45 10             	mov    0x10(%ebp),%eax
  800a4b:	48                   	dec    %eax
  800a4c:	8a 00                	mov    (%eax),%al
  800a4e:	3c 25                	cmp    $0x25,%al
  800a50:	75 f3                	jne    800a45 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800a52:	90                   	nop
		}
	}
  800a53:	e9 35 fc ff ff       	jmp    80068d <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800a58:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800a59:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800a5c:	5b                   	pop    %ebx
  800a5d:	5e                   	pop    %esi
  800a5e:	5d                   	pop    %ebp
  800a5f:	c3                   	ret    

00800a60 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800a60:	55                   	push   %ebp
  800a61:	89 e5                	mov    %esp,%ebp
  800a63:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800a66:	8d 45 10             	lea    0x10(%ebp),%eax
  800a69:	83 c0 04             	add    $0x4,%eax
  800a6c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800a6f:	8b 45 10             	mov    0x10(%ebp),%eax
  800a72:	ff 75 f4             	pushl  -0xc(%ebp)
  800a75:	50                   	push   %eax
  800a76:	ff 75 0c             	pushl  0xc(%ebp)
  800a79:	ff 75 08             	pushl  0x8(%ebp)
  800a7c:	e8 04 fc ff ff       	call   800685 <vprintfmt>
  800a81:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800a84:	90                   	nop
  800a85:	c9                   	leave  
  800a86:	c3                   	ret    

00800a87 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800a87:	55                   	push   %ebp
  800a88:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800a8a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a8d:	8b 40 08             	mov    0x8(%eax),%eax
  800a90:	8d 50 01             	lea    0x1(%eax),%edx
  800a93:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a96:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800a99:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a9c:	8b 10                	mov    (%eax),%edx
  800a9e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800aa1:	8b 40 04             	mov    0x4(%eax),%eax
  800aa4:	39 c2                	cmp    %eax,%edx
  800aa6:	73 12                	jae    800aba <sprintputch+0x33>
		*b->buf++ = ch;
  800aa8:	8b 45 0c             	mov    0xc(%ebp),%eax
  800aab:	8b 00                	mov    (%eax),%eax
  800aad:	8d 48 01             	lea    0x1(%eax),%ecx
  800ab0:	8b 55 0c             	mov    0xc(%ebp),%edx
  800ab3:	89 0a                	mov    %ecx,(%edx)
  800ab5:	8b 55 08             	mov    0x8(%ebp),%edx
  800ab8:	88 10                	mov    %dl,(%eax)
}
  800aba:	90                   	nop
  800abb:	5d                   	pop    %ebp
  800abc:	c3                   	ret    

00800abd <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800abd:	55                   	push   %ebp
  800abe:	89 e5                	mov    %esp,%ebp
  800ac0:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800ac3:	8b 45 08             	mov    0x8(%ebp),%eax
  800ac6:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800ac9:	8b 45 0c             	mov    0xc(%ebp),%eax
  800acc:	8d 50 ff             	lea    -0x1(%eax),%edx
  800acf:	8b 45 08             	mov    0x8(%ebp),%eax
  800ad2:	01 d0                	add    %edx,%eax
  800ad4:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ad7:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800ade:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800ae2:	74 06                	je     800aea <vsnprintf+0x2d>
  800ae4:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800ae8:	7f 07                	jg     800af1 <vsnprintf+0x34>
		return -E_INVAL;
  800aea:	b8 03 00 00 00       	mov    $0x3,%eax
  800aef:	eb 20                	jmp    800b11 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800af1:	ff 75 14             	pushl  0x14(%ebp)
  800af4:	ff 75 10             	pushl  0x10(%ebp)
  800af7:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800afa:	50                   	push   %eax
  800afb:	68 87 0a 80 00       	push   $0x800a87
  800b00:	e8 80 fb ff ff       	call   800685 <vprintfmt>
  800b05:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800b08:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800b0b:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800b0e:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800b11:	c9                   	leave  
  800b12:	c3                   	ret    

00800b13 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800b13:	55                   	push   %ebp
  800b14:	89 e5                	mov    %esp,%ebp
  800b16:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800b19:	8d 45 10             	lea    0x10(%ebp),%eax
  800b1c:	83 c0 04             	add    $0x4,%eax
  800b1f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800b22:	8b 45 10             	mov    0x10(%ebp),%eax
  800b25:	ff 75 f4             	pushl  -0xc(%ebp)
  800b28:	50                   	push   %eax
  800b29:	ff 75 0c             	pushl  0xc(%ebp)
  800b2c:	ff 75 08             	pushl  0x8(%ebp)
  800b2f:	e8 89 ff ff ff       	call   800abd <vsnprintf>
  800b34:	83 c4 10             	add    $0x10,%esp
  800b37:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800b3a:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800b3d:	c9                   	leave  
  800b3e:	c3                   	ret    

00800b3f <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800b3f:	55                   	push   %ebp
  800b40:	89 e5                	mov    %esp,%ebp
  800b42:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800b45:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800b4c:	eb 06                	jmp    800b54 <strlen+0x15>
		n++;
  800b4e:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800b51:	ff 45 08             	incl   0x8(%ebp)
  800b54:	8b 45 08             	mov    0x8(%ebp),%eax
  800b57:	8a 00                	mov    (%eax),%al
  800b59:	84 c0                	test   %al,%al
  800b5b:	75 f1                	jne    800b4e <strlen+0xf>
		n++;
	return n;
  800b5d:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800b60:	c9                   	leave  
  800b61:	c3                   	ret    

00800b62 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800b62:	55                   	push   %ebp
  800b63:	89 e5                	mov    %esp,%ebp
  800b65:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800b68:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800b6f:	eb 09                	jmp    800b7a <strnlen+0x18>
		n++;
  800b71:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800b74:	ff 45 08             	incl   0x8(%ebp)
  800b77:	ff 4d 0c             	decl   0xc(%ebp)
  800b7a:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800b7e:	74 09                	je     800b89 <strnlen+0x27>
  800b80:	8b 45 08             	mov    0x8(%ebp),%eax
  800b83:	8a 00                	mov    (%eax),%al
  800b85:	84 c0                	test   %al,%al
  800b87:	75 e8                	jne    800b71 <strnlen+0xf>
		n++;
	return n;
  800b89:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800b8c:	c9                   	leave  
  800b8d:	c3                   	ret    

00800b8e <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800b8e:	55                   	push   %ebp
  800b8f:	89 e5                	mov    %esp,%ebp
  800b91:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800b94:	8b 45 08             	mov    0x8(%ebp),%eax
  800b97:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800b9a:	90                   	nop
  800b9b:	8b 45 08             	mov    0x8(%ebp),%eax
  800b9e:	8d 50 01             	lea    0x1(%eax),%edx
  800ba1:	89 55 08             	mov    %edx,0x8(%ebp)
  800ba4:	8b 55 0c             	mov    0xc(%ebp),%edx
  800ba7:	8d 4a 01             	lea    0x1(%edx),%ecx
  800baa:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800bad:	8a 12                	mov    (%edx),%dl
  800baf:	88 10                	mov    %dl,(%eax)
  800bb1:	8a 00                	mov    (%eax),%al
  800bb3:	84 c0                	test   %al,%al
  800bb5:	75 e4                	jne    800b9b <strcpy+0xd>
		/* do nothing */;
	return ret;
  800bb7:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800bba:	c9                   	leave  
  800bbb:	c3                   	ret    

00800bbc <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800bbc:	55                   	push   %ebp
  800bbd:	89 e5                	mov    %esp,%ebp
  800bbf:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800bc2:	8b 45 08             	mov    0x8(%ebp),%eax
  800bc5:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800bc8:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800bcf:	eb 1f                	jmp    800bf0 <strncpy+0x34>
		*dst++ = *src;
  800bd1:	8b 45 08             	mov    0x8(%ebp),%eax
  800bd4:	8d 50 01             	lea    0x1(%eax),%edx
  800bd7:	89 55 08             	mov    %edx,0x8(%ebp)
  800bda:	8b 55 0c             	mov    0xc(%ebp),%edx
  800bdd:	8a 12                	mov    (%edx),%dl
  800bdf:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800be1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800be4:	8a 00                	mov    (%eax),%al
  800be6:	84 c0                	test   %al,%al
  800be8:	74 03                	je     800bed <strncpy+0x31>
			src++;
  800bea:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800bed:	ff 45 fc             	incl   -0x4(%ebp)
  800bf0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800bf3:	3b 45 10             	cmp    0x10(%ebp),%eax
  800bf6:	72 d9                	jb     800bd1 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800bf8:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800bfb:	c9                   	leave  
  800bfc:	c3                   	ret    

00800bfd <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800bfd:	55                   	push   %ebp
  800bfe:	89 e5                	mov    %esp,%ebp
  800c00:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800c03:	8b 45 08             	mov    0x8(%ebp),%eax
  800c06:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800c09:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800c0d:	74 30                	je     800c3f <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800c0f:	eb 16                	jmp    800c27 <strlcpy+0x2a>
			*dst++ = *src++;
  800c11:	8b 45 08             	mov    0x8(%ebp),%eax
  800c14:	8d 50 01             	lea    0x1(%eax),%edx
  800c17:	89 55 08             	mov    %edx,0x8(%ebp)
  800c1a:	8b 55 0c             	mov    0xc(%ebp),%edx
  800c1d:	8d 4a 01             	lea    0x1(%edx),%ecx
  800c20:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800c23:	8a 12                	mov    (%edx),%dl
  800c25:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800c27:	ff 4d 10             	decl   0x10(%ebp)
  800c2a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800c2e:	74 09                	je     800c39 <strlcpy+0x3c>
  800c30:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c33:	8a 00                	mov    (%eax),%al
  800c35:	84 c0                	test   %al,%al
  800c37:	75 d8                	jne    800c11 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800c39:	8b 45 08             	mov    0x8(%ebp),%eax
  800c3c:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800c3f:	8b 55 08             	mov    0x8(%ebp),%edx
  800c42:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800c45:	29 c2                	sub    %eax,%edx
  800c47:	89 d0                	mov    %edx,%eax
}
  800c49:	c9                   	leave  
  800c4a:	c3                   	ret    

00800c4b <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800c4b:	55                   	push   %ebp
  800c4c:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800c4e:	eb 06                	jmp    800c56 <strcmp+0xb>
		p++, q++;
  800c50:	ff 45 08             	incl   0x8(%ebp)
  800c53:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800c56:	8b 45 08             	mov    0x8(%ebp),%eax
  800c59:	8a 00                	mov    (%eax),%al
  800c5b:	84 c0                	test   %al,%al
  800c5d:	74 0e                	je     800c6d <strcmp+0x22>
  800c5f:	8b 45 08             	mov    0x8(%ebp),%eax
  800c62:	8a 10                	mov    (%eax),%dl
  800c64:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c67:	8a 00                	mov    (%eax),%al
  800c69:	38 c2                	cmp    %al,%dl
  800c6b:	74 e3                	je     800c50 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800c6d:	8b 45 08             	mov    0x8(%ebp),%eax
  800c70:	8a 00                	mov    (%eax),%al
  800c72:	0f b6 d0             	movzbl %al,%edx
  800c75:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c78:	8a 00                	mov    (%eax),%al
  800c7a:	0f b6 c0             	movzbl %al,%eax
  800c7d:	29 c2                	sub    %eax,%edx
  800c7f:	89 d0                	mov    %edx,%eax
}
  800c81:	5d                   	pop    %ebp
  800c82:	c3                   	ret    

00800c83 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800c83:	55                   	push   %ebp
  800c84:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800c86:	eb 09                	jmp    800c91 <strncmp+0xe>
		n--, p++, q++;
  800c88:	ff 4d 10             	decl   0x10(%ebp)
  800c8b:	ff 45 08             	incl   0x8(%ebp)
  800c8e:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800c91:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800c95:	74 17                	je     800cae <strncmp+0x2b>
  800c97:	8b 45 08             	mov    0x8(%ebp),%eax
  800c9a:	8a 00                	mov    (%eax),%al
  800c9c:	84 c0                	test   %al,%al
  800c9e:	74 0e                	je     800cae <strncmp+0x2b>
  800ca0:	8b 45 08             	mov    0x8(%ebp),%eax
  800ca3:	8a 10                	mov    (%eax),%dl
  800ca5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ca8:	8a 00                	mov    (%eax),%al
  800caa:	38 c2                	cmp    %al,%dl
  800cac:	74 da                	je     800c88 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800cae:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800cb2:	75 07                	jne    800cbb <strncmp+0x38>
		return 0;
  800cb4:	b8 00 00 00 00       	mov    $0x0,%eax
  800cb9:	eb 14                	jmp    800ccf <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800cbb:	8b 45 08             	mov    0x8(%ebp),%eax
  800cbe:	8a 00                	mov    (%eax),%al
  800cc0:	0f b6 d0             	movzbl %al,%edx
  800cc3:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cc6:	8a 00                	mov    (%eax),%al
  800cc8:	0f b6 c0             	movzbl %al,%eax
  800ccb:	29 c2                	sub    %eax,%edx
  800ccd:	89 d0                	mov    %edx,%eax
}
  800ccf:	5d                   	pop    %ebp
  800cd0:	c3                   	ret    

00800cd1 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800cd1:	55                   	push   %ebp
  800cd2:	89 e5                	mov    %esp,%ebp
  800cd4:	83 ec 04             	sub    $0x4,%esp
  800cd7:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cda:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800cdd:	eb 12                	jmp    800cf1 <strchr+0x20>
		if (*s == c)
  800cdf:	8b 45 08             	mov    0x8(%ebp),%eax
  800ce2:	8a 00                	mov    (%eax),%al
  800ce4:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800ce7:	75 05                	jne    800cee <strchr+0x1d>
			return (char *) s;
  800ce9:	8b 45 08             	mov    0x8(%ebp),%eax
  800cec:	eb 11                	jmp    800cff <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800cee:	ff 45 08             	incl   0x8(%ebp)
  800cf1:	8b 45 08             	mov    0x8(%ebp),%eax
  800cf4:	8a 00                	mov    (%eax),%al
  800cf6:	84 c0                	test   %al,%al
  800cf8:	75 e5                	jne    800cdf <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800cfa:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800cff:	c9                   	leave  
  800d00:	c3                   	ret    

00800d01 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800d01:	55                   	push   %ebp
  800d02:	89 e5                	mov    %esp,%ebp
  800d04:	83 ec 04             	sub    $0x4,%esp
  800d07:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d0a:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800d0d:	eb 0d                	jmp    800d1c <strfind+0x1b>
		if (*s == c)
  800d0f:	8b 45 08             	mov    0x8(%ebp),%eax
  800d12:	8a 00                	mov    (%eax),%al
  800d14:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800d17:	74 0e                	je     800d27 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800d19:	ff 45 08             	incl   0x8(%ebp)
  800d1c:	8b 45 08             	mov    0x8(%ebp),%eax
  800d1f:	8a 00                	mov    (%eax),%al
  800d21:	84 c0                	test   %al,%al
  800d23:	75 ea                	jne    800d0f <strfind+0xe>
  800d25:	eb 01                	jmp    800d28 <strfind+0x27>
		if (*s == c)
			break;
  800d27:	90                   	nop
	return (char *) s;
  800d28:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800d2b:	c9                   	leave  
  800d2c:	c3                   	ret    

00800d2d <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800d2d:	55                   	push   %ebp
  800d2e:	89 e5                	mov    %esp,%ebp
  800d30:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800d33:	8b 45 08             	mov    0x8(%ebp),%eax
  800d36:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800d39:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800d3d:	76 63                	jbe    800da2 <memset+0x75>
		uint64 data_block = c;
  800d3f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d42:	99                   	cltd   
  800d43:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d46:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800d49:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d4c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d4f:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800d53:	c1 e0 08             	shl    $0x8,%eax
  800d56:	09 45 f0             	or     %eax,-0x10(%ebp)
  800d59:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800d5c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d5f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d62:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800d66:	c1 e0 10             	shl    $0x10,%eax
  800d69:	09 45 f0             	or     %eax,-0x10(%ebp)
  800d6c:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800d6f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d72:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d75:	89 c2                	mov    %eax,%edx
  800d77:	b8 00 00 00 00       	mov    $0x0,%eax
  800d7c:	09 45 f0             	or     %eax,-0x10(%ebp)
  800d7f:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800d82:	eb 18                	jmp    800d9c <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800d84:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800d87:	8d 41 08             	lea    0x8(%ecx),%eax
  800d8a:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800d8d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d90:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d93:	89 01                	mov    %eax,(%ecx)
  800d95:	89 51 04             	mov    %edx,0x4(%ecx)
  800d98:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800d9c:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800da0:	77 e2                	ja     800d84 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800da2:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800da6:	74 23                	je     800dcb <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800da8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800dab:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800dae:	eb 0e                	jmp    800dbe <memset+0x91>
			*p8++ = (uint8)c;
  800db0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800db3:	8d 50 01             	lea    0x1(%eax),%edx
  800db6:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800db9:	8b 55 0c             	mov    0xc(%ebp),%edx
  800dbc:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800dbe:	8b 45 10             	mov    0x10(%ebp),%eax
  800dc1:	8d 50 ff             	lea    -0x1(%eax),%edx
  800dc4:	89 55 10             	mov    %edx,0x10(%ebp)
  800dc7:	85 c0                	test   %eax,%eax
  800dc9:	75 e5                	jne    800db0 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800dcb:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800dce:	c9                   	leave  
  800dcf:	c3                   	ret    

00800dd0 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800dd0:	55                   	push   %ebp
  800dd1:	89 e5                	mov    %esp,%ebp
  800dd3:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800dd6:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dd9:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800ddc:	8b 45 08             	mov    0x8(%ebp),%eax
  800ddf:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800de2:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800de6:	76 24                	jbe    800e0c <memcpy+0x3c>
		while(n >= 8){
  800de8:	eb 1c                	jmp    800e06 <memcpy+0x36>
			*d64 = *s64;
  800dea:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800ded:	8b 50 04             	mov    0x4(%eax),%edx
  800df0:	8b 00                	mov    (%eax),%eax
  800df2:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  800df5:	89 01                	mov    %eax,(%ecx)
  800df7:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  800dfa:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  800dfe:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  800e02:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  800e06:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800e0a:	77 de                	ja     800dea <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  800e0c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e10:	74 31                	je     800e43 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  800e12:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e15:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  800e18:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e1b:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  800e1e:	eb 16                	jmp    800e36 <memcpy+0x66>
			*d8++ = *s8++;
  800e20:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800e23:	8d 50 01             	lea    0x1(%eax),%edx
  800e26:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800e29:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800e2c:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e2f:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  800e32:	8a 12                	mov    (%edx),%dl
  800e34:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  800e36:	8b 45 10             	mov    0x10(%ebp),%eax
  800e39:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e3c:	89 55 10             	mov    %edx,0x10(%ebp)
  800e3f:	85 c0                	test   %eax,%eax
  800e41:	75 dd                	jne    800e20 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  800e43:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800e46:	c9                   	leave  
  800e47:	c3                   	ret    

00800e48 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  800e48:	55                   	push   %ebp
  800e49:	89 e5                	mov    %esp,%ebp
  800e4b:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  800e4e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e51:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  800e54:	8b 45 08             	mov    0x8(%ebp),%eax
  800e57:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  800e5a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e5d:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800e60:	73 50                	jae    800eb2 <memmove+0x6a>
  800e62:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800e65:	8b 45 10             	mov    0x10(%ebp),%eax
  800e68:	01 d0                	add    %edx,%eax
  800e6a:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800e6d:	76 43                	jbe    800eb2 <memmove+0x6a>
		s += n;
  800e6f:	8b 45 10             	mov    0x10(%ebp),%eax
  800e72:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  800e75:	8b 45 10             	mov    0x10(%ebp),%eax
  800e78:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  800e7b:	eb 10                	jmp    800e8d <memmove+0x45>
			*--d = *--s;
  800e7d:	ff 4d f8             	decl   -0x8(%ebp)
  800e80:	ff 4d fc             	decl   -0x4(%ebp)
  800e83:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e86:	8a 10                	mov    (%eax),%dl
  800e88:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e8b:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  800e8d:	8b 45 10             	mov    0x10(%ebp),%eax
  800e90:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e93:	89 55 10             	mov    %edx,0x10(%ebp)
  800e96:	85 c0                	test   %eax,%eax
  800e98:	75 e3                	jne    800e7d <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  800e9a:	eb 23                	jmp    800ebf <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  800e9c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e9f:	8d 50 01             	lea    0x1(%eax),%edx
  800ea2:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800ea5:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800ea8:	8d 4a 01             	lea    0x1(%edx),%ecx
  800eab:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  800eae:	8a 12                	mov    (%edx),%dl
  800eb0:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  800eb2:	8b 45 10             	mov    0x10(%ebp),%eax
  800eb5:	8d 50 ff             	lea    -0x1(%eax),%edx
  800eb8:	89 55 10             	mov    %edx,0x10(%ebp)
  800ebb:	85 c0                	test   %eax,%eax
  800ebd:	75 dd                	jne    800e9c <memmove+0x54>
			*d++ = *s++;

	return dst;
  800ebf:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800ec2:	c9                   	leave  
  800ec3:	c3                   	ret    

00800ec4 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  800ec4:	55                   	push   %ebp
  800ec5:	89 e5                	mov    %esp,%ebp
  800ec7:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  800eca:	8b 45 08             	mov    0x8(%ebp),%eax
  800ecd:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  800ed0:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ed3:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  800ed6:	eb 2a                	jmp    800f02 <memcmp+0x3e>
		if (*s1 != *s2)
  800ed8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800edb:	8a 10                	mov    (%eax),%dl
  800edd:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800ee0:	8a 00                	mov    (%eax),%al
  800ee2:	38 c2                	cmp    %al,%dl
  800ee4:	74 16                	je     800efc <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  800ee6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800ee9:	8a 00                	mov    (%eax),%al
  800eeb:	0f b6 d0             	movzbl %al,%edx
  800eee:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800ef1:	8a 00                	mov    (%eax),%al
  800ef3:	0f b6 c0             	movzbl %al,%eax
  800ef6:	29 c2                	sub    %eax,%edx
  800ef8:	89 d0                	mov    %edx,%eax
  800efa:	eb 18                	jmp    800f14 <memcmp+0x50>
		s1++, s2++;
  800efc:	ff 45 fc             	incl   -0x4(%ebp)
  800eff:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  800f02:	8b 45 10             	mov    0x10(%ebp),%eax
  800f05:	8d 50 ff             	lea    -0x1(%eax),%edx
  800f08:	89 55 10             	mov    %edx,0x10(%ebp)
  800f0b:	85 c0                	test   %eax,%eax
  800f0d:	75 c9                	jne    800ed8 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  800f0f:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800f14:	c9                   	leave  
  800f15:	c3                   	ret    

00800f16 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  800f16:	55                   	push   %ebp
  800f17:	89 e5                	mov    %esp,%ebp
  800f19:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  800f1c:	8b 55 08             	mov    0x8(%ebp),%edx
  800f1f:	8b 45 10             	mov    0x10(%ebp),%eax
  800f22:	01 d0                	add    %edx,%eax
  800f24:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  800f27:	eb 15                	jmp    800f3e <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  800f29:	8b 45 08             	mov    0x8(%ebp),%eax
  800f2c:	8a 00                	mov    (%eax),%al
  800f2e:	0f b6 d0             	movzbl %al,%edx
  800f31:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f34:	0f b6 c0             	movzbl %al,%eax
  800f37:	39 c2                	cmp    %eax,%edx
  800f39:	74 0d                	je     800f48 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  800f3b:	ff 45 08             	incl   0x8(%ebp)
  800f3e:	8b 45 08             	mov    0x8(%ebp),%eax
  800f41:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  800f44:	72 e3                	jb     800f29 <memfind+0x13>
  800f46:	eb 01                	jmp    800f49 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  800f48:	90                   	nop
	return (void *) s;
  800f49:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f4c:	c9                   	leave  
  800f4d:	c3                   	ret    

00800f4e <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  800f4e:	55                   	push   %ebp
  800f4f:	89 e5                	mov    %esp,%ebp
  800f51:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  800f54:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  800f5b:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  800f62:	eb 03                	jmp    800f67 <strtol+0x19>
		s++;
  800f64:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  800f67:	8b 45 08             	mov    0x8(%ebp),%eax
  800f6a:	8a 00                	mov    (%eax),%al
  800f6c:	3c 20                	cmp    $0x20,%al
  800f6e:	74 f4                	je     800f64 <strtol+0x16>
  800f70:	8b 45 08             	mov    0x8(%ebp),%eax
  800f73:	8a 00                	mov    (%eax),%al
  800f75:	3c 09                	cmp    $0x9,%al
  800f77:	74 eb                	je     800f64 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  800f79:	8b 45 08             	mov    0x8(%ebp),%eax
  800f7c:	8a 00                	mov    (%eax),%al
  800f7e:	3c 2b                	cmp    $0x2b,%al
  800f80:	75 05                	jne    800f87 <strtol+0x39>
		s++;
  800f82:	ff 45 08             	incl   0x8(%ebp)
  800f85:	eb 13                	jmp    800f9a <strtol+0x4c>
	else if (*s == '-')
  800f87:	8b 45 08             	mov    0x8(%ebp),%eax
  800f8a:	8a 00                	mov    (%eax),%al
  800f8c:	3c 2d                	cmp    $0x2d,%al
  800f8e:	75 0a                	jne    800f9a <strtol+0x4c>
		s++, neg = 1;
  800f90:	ff 45 08             	incl   0x8(%ebp)
  800f93:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  800f9a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f9e:	74 06                	je     800fa6 <strtol+0x58>
  800fa0:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  800fa4:	75 20                	jne    800fc6 <strtol+0x78>
  800fa6:	8b 45 08             	mov    0x8(%ebp),%eax
  800fa9:	8a 00                	mov    (%eax),%al
  800fab:	3c 30                	cmp    $0x30,%al
  800fad:	75 17                	jne    800fc6 <strtol+0x78>
  800faf:	8b 45 08             	mov    0x8(%ebp),%eax
  800fb2:	40                   	inc    %eax
  800fb3:	8a 00                	mov    (%eax),%al
  800fb5:	3c 78                	cmp    $0x78,%al
  800fb7:	75 0d                	jne    800fc6 <strtol+0x78>
		s += 2, base = 16;
  800fb9:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  800fbd:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  800fc4:	eb 28                	jmp    800fee <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  800fc6:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fca:	75 15                	jne    800fe1 <strtol+0x93>
  800fcc:	8b 45 08             	mov    0x8(%ebp),%eax
  800fcf:	8a 00                	mov    (%eax),%al
  800fd1:	3c 30                	cmp    $0x30,%al
  800fd3:	75 0c                	jne    800fe1 <strtol+0x93>
		s++, base = 8;
  800fd5:	ff 45 08             	incl   0x8(%ebp)
  800fd8:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  800fdf:	eb 0d                	jmp    800fee <strtol+0xa0>
	else if (base == 0)
  800fe1:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fe5:	75 07                	jne    800fee <strtol+0xa0>
		base = 10;
  800fe7:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  800fee:	8b 45 08             	mov    0x8(%ebp),%eax
  800ff1:	8a 00                	mov    (%eax),%al
  800ff3:	3c 2f                	cmp    $0x2f,%al
  800ff5:	7e 19                	jle    801010 <strtol+0xc2>
  800ff7:	8b 45 08             	mov    0x8(%ebp),%eax
  800ffa:	8a 00                	mov    (%eax),%al
  800ffc:	3c 39                	cmp    $0x39,%al
  800ffe:	7f 10                	jg     801010 <strtol+0xc2>
			dig = *s - '0';
  801000:	8b 45 08             	mov    0x8(%ebp),%eax
  801003:	8a 00                	mov    (%eax),%al
  801005:	0f be c0             	movsbl %al,%eax
  801008:	83 e8 30             	sub    $0x30,%eax
  80100b:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80100e:	eb 42                	jmp    801052 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801010:	8b 45 08             	mov    0x8(%ebp),%eax
  801013:	8a 00                	mov    (%eax),%al
  801015:	3c 60                	cmp    $0x60,%al
  801017:	7e 19                	jle    801032 <strtol+0xe4>
  801019:	8b 45 08             	mov    0x8(%ebp),%eax
  80101c:	8a 00                	mov    (%eax),%al
  80101e:	3c 7a                	cmp    $0x7a,%al
  801020:	7f 10                	jg     801032 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801022:	8b 45 08             	mov    0x8(%ebp),%eax
  801025:	8a 00                	mov    (%eax),%al
  801027:	0f be c0             	movsbl %al,%eax
  80102a:	83 e8 57             	sub    $0x57,%eax
  80102d:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801030:	eb 20                	jmp    801052 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801032:	8b 45 08             	mov    0x8(%ebp),%eax
  801035:	8a 00                	mov    (%eax),%al
  801037:	3c 40                	cmp    $0x40,%al
  801039:	7e 39                	jle    801074 <strtol+0x126>
  80103b:	8b 45 08             	mov    0x8(%ebp),%eax
  80103e:	8a 00                	mov    (%eax),%al
  801040:	3c 5a                	cmp    $0x5a,%al
  801042:	7f 30                	jg     801074 <strtol+0x126>
			dig = *s - 'A' + 10;
  801044:	8b 45 08             	mov    0x8(%ebp),%eax
  801047:	8a 00                	mov    (%eax),%al
  801049:	0f be c0             	movsbl %al,%eax
  80104c:	83 e8 37             	sub    $0x37,%eax
  80104f:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801052:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801055:	3b 45 10             	cmp    0x10(%ebp),%eax
  801058:	7d 19                	jge    801073 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  80105a:	ff 45 08             	incl   0x8(%ebp)
  80105d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801060:	0f af 45 10          	imul   0x10(%ebp),%eax
  801064:	89 c2                	mov    %eax,%edx
  801066:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801069:	01 d0                	add    %edx,%eax
  80106b:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  80106e:	e9 7b ff ff ff       	jmp    800fee <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801073:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801074:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801078:	74 08                	je     801082 <strtol+0x134>
		*endptr = (char *) s;
  80107a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80107d:	8b 55 08             	mov    0x8(%ebp),%edx
  801080:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801082:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801086:	74 07                	je     80108f <strtol+0x141>
  801088:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80108b:	f7 d8                	neg    %eax
  80108d:	eb 03                	jmp    801092 <strtol+0x144>
  80108f:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801092:	c9                   	leave  
  801093:	c3                   	ret    

00801094 <ltostr>:

void
ltostr(long value, char *str)
{
  801094:	55                   	push   %ebp
  801095:	89 e5                	mov    %esp,%ebp
  801097:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  80109a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  8010a1:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8010a8:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8010ac:	79 13                	jns    8010c1 <ltostr+0x2d>
	{
		neg = 1;
  8010ae:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  8010b5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010b8:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  8010bb:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  8010be:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  8010c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8010c4:	b9 0a 00 00 00       	mov    $0xa,%ecx
  8010c9:	99                   	cltd   
  8010ca:	f7 f9                	idiv   %ecx
  8010cc:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  8010cf:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010d2:	8d 50 01             	lea    0x1(%eax),%edx
  8010d5:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8010d8:	89 c2                	mov    %eax,%edx
  8010da:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010dd:	01 d0                	add    %edx,%eax
  8010df:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8010e2:	83 c2 30             	add    $0x30,%edx
  8010e5:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8010e7:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8010ea:	b8 67 66 66 66       	mov    $0x66666667,%eax
  8010ef:	f7 e9                	imul   %ecx
  8010f1:	c1 fa 02             	sar    $0x2,%edx
  8010f4:	89 c8                	mov    %ecx,%eax
  8010f6:	c1 f8 1f             	sar    $0x1f,%eax
  8010f9:	29 c2                	sub    %eax,%edx
  8010fb:	89 d0                	mov    %edx,%eax
  8010fd:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801100:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801104:	75 bb                	jne    8010c1 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801106:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  80110d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801110:	48                   	dec    %eax
  801111:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801114:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801118:	74 3d                	je     801157 <ltostr+0xc3>
		start = 1 ;
  80111a:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801121:	eb 34                	jmp    801157 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801123:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801126:	8b 45 0c             	mov    0xc(%ebp),%eax
  801129:	01 d0                	add    %edx,%eax
  80112b:	8a 00                	mov    (%eax),%al
  80112d:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801130:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801133:	8b 45 0c             	mov    0xc(%ebp),%eax
  801136:	01 c2                	add    %eax,%edx
  801138:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  80113b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80113e:	01 c8                	add    %ecx,%eax
  801140:	8a 00                	mov    (%eax),%al
  801142:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801144:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801147:	8b 45 0c             	mov    0xc(%ebp),%eax
  80114a:	01 c2                	add    %eax,%edx
  80114c:	8a 45 eb             	mov    -0x15(%ebp),%al
  80114f:	88 02                	mov    %al,(%edx)
		start++ ;
  801151:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801154:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801157:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80115a:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80115d:	7c c4                	jl     801123 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  80115f:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801162:	8b 45 0c             	mov    0xc(%ebp),%eax
  801165:	01 d0                	add    %edx,%eax
  801167:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  80116a:	90                   	nop
  80116b:	c9                   	leave  
  80116c:	c3                   	ret    

0080116d <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  80116d:	55                   	push   %ebp
  80116e:	89 e5                	mov    %esp,%ebp
  801170:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801173:	ff 75 08             	pushl  0x8(%ebp)
  801176:	e8 c4 f9 ff ff       	call   800b3f <strlen>
  80117b:	83 c4 04             	add    $0x4,%esp
  80117e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801181:	ff 75 0c             	pushl  0xc(%ebp)
  801184:	e8 b6 f9 ff ff       	call   800b3f <strlen>
  801189:	83 c4 04             	add    $0x4,%esp
  80118c:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  80118f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801196:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80119d:	eb 17                	jmp    8011b6 <strcconcat+0x49>
		final[s] = str1[s] ;
  80119f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8011a2:	8b 45 10             	mov    0x10(%ebp),%eax
  8011a5:	01 c2                	add    %eax,%edx
  8011a7:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8011aa:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ad:	01 c8                	add    %ecx,%eax
  8011af:	8a 00                	mov    (%eax),%al
  8011b1:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  8011b3:	ff 45 fc             	incl   -0x4(%ebp)
  8011b6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8011b9:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8011bc:	7c e1                	jl     80119f <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  8011be:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  8011c5:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8011cc:	eb 1f                	jmp    8011ed <strcconcat+0x80>
		final[s++] = str2[i] ;
  8011ce:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8011d1:	8d 50 01             	lea    0x1(%eax),%edx
  8011d4:	89 55 fc             	mov    %edx,-0x4(%ebp)
  8011d7:	89 c2                	mov    %eax,%edx
  8011d9:	8b 45 10             	mov    0x10(%ebp),%eax
  8011dc:	01 c2                	add    %eax,%edx
  8011de:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8011e1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011e4:	01 c8                	add    %ecx,%eax
  8011e6:	8a 00                	mov    (%eax),%al
  8011e8:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  8011ea:	ff 45 f8             	incl   -0x8(%ebp)
  8011ed:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011f0:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8011f3:	7c d9                	jl     8011ce <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  8011f5:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8011f8:	8b 45 10             	mov    0x10(%ebp),%eax
  8011fb:	01 d0                	add    %edx,%eax
  8011fd:	c6 00 00             	movb   $0x0,(%eax)
}
  801200:	90                   	nop
  801201:	c9                   	leave  
  801202:	c3                   	ret    

00801203 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801203:	55                   	push   %ebp
  801204:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801206:	8b 45 14             	mov    0x14(%ebp),%eax
  801209:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  80120f:	8b 45 14             	mov    0x14(%ebp),%eax
  801212:	8b 00                	mov    (%eax),%eax
  801214:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80121b:	8b 45 10             	mov    0x10(%ebp),%eax
  80121e:	01 d0                	add    %edx,%eax
  801220:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801226:	eb 0c                	jmp    801234 <strsplit+0x31>
			*string++ = 0;
  801228:	8b 45 08             	mov    0x8(%ebp),%eax
  80122b:	8d 50 01             	lea    0x1(%eax),%edx
  80122e:	89 55 08             	mov    %edx,0x8(%ebp)
  801231:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801234:	8b 45 08             	mov    0x8(%ebp),%eax
  801237:	8a 00                	mov    (%eax),%al
  801239:	84 c0                	test   %al,%al
  80123b:	74 18                	je     801255 <strsplit+0x52>
  80123d:	8b 45 08             	mov    0x8(%ebp),%eax
  801240:	8a 00                	mov    (%eax),%al
  801242:	0f be c0             	movsbl %al,%eax
  801245:	50                   	push   %eax
  801246:	ff 75 0c             	pushl  0xc(%ebp)
  801249:	e8 83 fa ff ff       	call   800cd1 <strchr>
  80124e:	83 c4 08             	add    $0x8,%esp
  801251:	85 c0                	test   %eax,%eax
  801253:	75 d3                	jne    801228 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801255:	8b 45 08             	mov    0x8(%ebp),%eax
  801258:	8a 00                	mov    (%eax),%al
  80125a:	84 c0                	test   %al,%al
  80125c:	74 5a                	je     8012b8 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  80125e:	8b 45 14             	mov    0x14(%ebp),%eax
  801261:	8b 00                	mov    (%eax),%eax
  801263:	83 f8 0f             	cmp    $0xf,%eax
  801266:	75 07                	jne    80126f <strsplit+0x6c>
		{
			return 0;
  801268:	b8 00 00 00 00       	mov    $0x0,%eax
  80126d:	eb 66                	jmp    8012d5 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  80126f:	8b 45 14             	mov    0x14(%ebp),%eax
  801272:	8b 00                	mov    (%eax),%eax
  801274:	8d 48 01             	lea    0x1(%eax),%ecx
  801277:	8b 55 14             	mov    0x14(%ebp),%edx
  80127a:	89 0a                	mov    %ecx,(%edx)
  80127c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801283:	8b 45 10             	mov    0x10(%ebp),%eax
  801286:	01 c2                	add    %eax,%edx
  801288:	8b 45 08             	mov    0x8(%ebp),%eax
  80128b:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  80128d:	eb 03                	jmp    801292 <strsplit+0x8f>
			string++;
  80128f:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801292:	8b 45 08             	mov    0x8(%ebp),%eax
  801295:	8a 00                	mov    (%eax),%al
  801297:	84 c0                	test   %al,%al
  801299:	74 8b                	je     801226 <strsplit+0x23>
  80129b:	8b 45 08             	mov    0x8(%ebp),%eax
  80129e:	8a 00                	mov    (%eax),%al
  8012a0:	0f be c0             	movsbl %al,%eax
  8012a3:	50                   	push   %eax
  8012a4:	ff 75 0c             	pushl  0xc(%ebp)
  8012a7:	e8 25 fa ff ff       	call   800cd1 <strchr>
  8012ac:	83 c4 08             	add    $0x8,%esp
  8012af:	85 c0                	test   %eax,%eax
  8012b1:	74 dc                	je     80128f <strsplit+0x8c>
			string++;
	}
  8012b3:	e9 6e ff ff ff       	jmp    801226 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  8012b8:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  8012b9:	8b 45 14             	mov    0x14(%ebp),%eax
  8012bc:	8b 00                	mov    (%eax),%eax
  8012be:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8012c5:	8b 45 10             	mov    0x10(%ebp),%eax
  8012c8:	01 d0                	add    %edx,%eax
  8012ca:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  8012d0:	b8 01 00 00 00       	mov    $0x1,%eax
}
  8012d5:	c9                   	leave  
  8012d6:	c3                   	ret    

008012d7 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  8012d7:	55                   	push   %ebp
  8012d8:	89 e5                	mov    %esp,%ebp
  8012da:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  8012dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8012e0:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  8012e3:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8012ea:	eb 4a                	jmp    801336 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  8012ec:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8012ef:	8b 45 08             	mov    0x8(%ebp),%eax
  8012f2:	01 c2                	add    %eax,%edx
  8012f4:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8012f7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012fa:	01 c8                	add    %ecx,%eax
  8012fc:	8a 00                	mov    (%eax),%al
  8012fe:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801300:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801303:	8b 45 0c             	mov    0xc(%ebp),%eax
  801306:	01 d0                	add    %edx,%eax
  801308:	8a 00                	mov    (%eax),%al
  80130a:	3c 40                	cmp    $0x40,%al
  80130c:	7e 25                	jle    801333 <str2lower+0x5c>
  80130e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801311:	8b 45 0c             	mov    0xc(%ebp),%eax
  801314:	01 d0                	add    %edx,%eax
  801316:	8a 00                	mov    (%eax),%al
  801318:	3c 5a                	cmp    $0x5a,%al
  80131a:	7f 17                	jg     801333 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  80131c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80131f:	8b 45 08             	mov    0x8(%ebp),%eax
  801322:	01 d0                	add    %edx,%eax
  801324:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801327:	8b 55 08             	mov    0x8(%ebp),%edx
  80132a:	01 ca                	add    %ecx,%edx
  80132c:	8a 12                	mov    (%edx),%dl
  80132e:	83 c2 20             	add    $0x20,%edx
  801331:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801333:	ff 45 fc             	incl   -0x4(%ebp)
  801336:	ff 75 0c             	pushl  0xc(%ebp)
  801339:	e8 01 f8 ff ff       	call   800b3f <strlen>
  80133e:	83 c4 04             	add    $0x4,%esp
  801341:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801344:	7f a6                	jg     8012ec <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801346:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801349:	c9                   	leave  
  80134a:	c3                   	ret    

0080134b <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  80134b:	55                   	push   %ebp
  80134c:	89 e5                	mov    %esp,%ebp
  80134e:	57                   	push   %edi
  80134f:	56                   	push   %esi
  801350:	53                   	push   %ebx
  801351:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801354:	8b 45 08             	mov    0x8(%ebp),%eax
  801357:	8b 55 0c             	mov    0xc(%ebp),%edx
  80135a:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80135d:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801360:	8b 7d 18             	mov    0x18(%ebp),%edi
  801363:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801366:	cd 30                	int    $0x30
  801368:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  80136b:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80136e:	83 c4 10             	add    $0x10,%esp
  801371:	5b                   	pop    %ebx
  801372:	5e                   	pop    %esi
  801373:	5f                   	pop    %edi
  801374:	5d                   	pop    %ebp
  801375:	c3                   	ret    

00801376 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801376:	55                   	push   %ebp
  801377:	89 e5                	mov    %esp,%ebp
  801379:	83 ec 04             	sub    $0x4,%esp
  80137c:	8b 45 10             	mov    0x10(%ebp),%eax
  80137f:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801382:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801385:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801389:	8b 45 08             	mov    0x8(%ebp),%eax
  80138c:	6a 00                	push   $0x0
  80138e:	51                   	push   %ecx
  80138f:	52                   	push   %edx
  801390:	ff 75 0c             	pushl  0xc(%ebp)
  801393:	50                   	push   %eax
  801394:	6a 00                	push   $0x0
  801396:	e8 b0 ff ff ff       	call   80134b <syscall>
  80139b:	83 c4 18             	add    $0x18,%esp
}
  80139e:	90                   	nop
  80139f:	c9                   	leave  
  8013a0:	c3                   	ret    

008013a1 <sys_cgetc>:

int
sys_cgetc(void)
{
  8013a1:	55                   	push   %ebp
  8013a2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8013a4:	6a 00                	push   $0x0
  8013a6:	6a 00                	push   $0x0
  8013a8:	6a 00                	push   $0x0
  8013aa:	6a 00                	push   $0x0
  8013ac:	6a 00                	push   $0x0
  8013ae:	6a 02                	push   $0x2
  8013b0:	e8 96 ff ff ff       	call   80134b <syscall>
  8013b5:	83 c4 18             	add    $0x18,%esp
}
  8013b8:	c9                   	leave  
  8013b9:	c3                   	ret    

008013ba <sys_lock_cons>:

void sys_lock_cons(void)
{
  8013ba:	55                   	push   %ebp
  8013bb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  8013bd:	6a 00                	push   $0x0
  8013bf:	6a 00                	push   $0x0
  8013c1:	6a 00                	push   $0x0
  8013c3:	6a 00                	push   $0x0
  8013c5:	6a 00                	push   $0x0
  8013c7:	6a 03                	push   $0x3
  8013c9:	e8 7d ff ff ff       	call   80134b <syscall>
  8013ce:	83 c4 18             	add    $0x18,%esp
}
  8013d1:	90                   	nop
  8013d2:	c9                   	leave  
  8013d3:	c3                   	ret    

008013d4 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8013d4:	55                   	push   %ebp
  8013d5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8013d7:	6a 00                	push   $0x0
  8013d9:	6a 00                	push   $0x0
  8013db:	6a 00                	push   $0x0
  8013dd:	6a 00                	push   $0x0
  8013df:	6a 00                	push   $0x0
  8013e1:	6a 04                	push   $0x4
  8013e3:	e8 63 ff ff ff       	call   80134b <syscall>
  8013e8:	83 c4 18             	add    $0x18,%esp
}
  8013eb:	90                   	nop
  8013ec:	c9                   	leave  
  8013ed:	c3                   	ret    

008013ee <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8013ee:	55                   	push   %ebp
  8013ef:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8013f1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8013f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8013f7:	6a 00                	push   $0x0
  8013f9:	6a 00                	push   $0x0
  8013fb:	6a 00                	push   $0x0
  8013fd:	52                   	push   %edx
  8013fe:	50                   	push   %eax
  8013ff:	6a 08                	push   $0x8
  801401:	e8 45 ff ff ff       	call   80134b <syscall>
  801406:	83 c4 18             	add    $0x18,%esp
}
  801409:	c9                   	leave  
  80140a:	c3                   	ret    

0080140b <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  80140b:	55                   	push   %ebp
  80140c:	89 e5                	mov    %esp,%ebp
  80140e:	56                   	push   %esi
  80140f:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801410:	8b 75 18             	mov    0x18(%ebp),%esi
  801413:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801416:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801419:	8b 55 0c             	mov    0xc(%ebp),%edx
  80141c:	8b 45 08             	mov    0x8(%ebp),%eax
  80141f:	56                   	push   %esi
  801420:	53                   	push   %ebx
  801421:	51                   	push   %ecx
  801422:	52                   	push   %edx
  801423:	50                   	push   %eax
  801424:	6a 09                	push   $0x9
  801426:	e8 20 ff ff ff       	call   80134b <syscall>
  80142b:	83 c4 18             	add    $0x18,%esp
}
  80142e:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801431:	5b                   	pop    %ebx
  801432:	5e                   	pop    %esi
  801433:	5d                   	pop    %ebp
  801434:	c3                   	ret    

00801435 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801435:	55                   	push   %ebp
  801436:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801438:	6a 00                	push   $0x0
  80143a:	6a 00                	push   $0x0
  80143c:	6a 00                	push   $0x0
  80143e:	6a 00                	push   $0x0
  801440:	ff 75 08             	pushl  0x8(%ebp)
  801443:	6a 0a                	push   $0xa
  801445:	e8 01 ff ff ff       	call   80134b <syscall>
  80144a:	83 c4 18             	add    $0x18,%esp
}
  80144d:	c9                   	leave  
  80144e:	c3                   	ret    

0080144f <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  80144f:	55                   	push   %ebp
  801450:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801452:	6a 00                	push   $0x0
  801454:	6a 00                	push   $0x0
  801456:	6a 00                	push   $0x0
  801458:	ff 75 0c             	pushl  0xc(%ebp)
  80145b:	ff 75 08             	pushl  0x8(%ebp)
  80145e:	6a 0b                	push   $0xb
  801460:	e8 e6 fe ff ff       	call   80134b <syscall>
  801465:	83 c4 18             	add    $0x18,%esp
}
  801468:	c9                   	leave  
  801469:	c3                   	ret    

0080146a <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  80146a:	55                   	push   %ebp
  80146b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  80146d:	6a 00                	push   $0x0
  80146f:	6a 00                	push   $0x0
  801471:	6a 00                	push   $0x0
  801473:	6a 00                	push   $0x0
  801475:	6a 00                	push   $0x0
  801477:	6a 0c                	push   $0xc
  801479:	e8 cd fe ff ff       	call   80134b <syscall>
  80147e:	83 c4 18             	add    $0x18,%esp
}
  801481:	c9                   	leave  
  801482:	c3                   	ret    

00801483 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801483:	55                   	push   %ebp
  801484:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801486:	6a 00                	push   $0x0
  801488:	6a 00                	push   $0x0
  80148a:	6a 00                	push   $0x0
  80148c:	6a 00                	push   $0x0
  80148e:	6a 00                	push   $0x0
  801490:	6a 0d                	push   $0xd
  801492:	e8 b4 fe ff ff       	call   80134b <syscall>
  801497:	83 c4 18             	add    $0x18,%esp
}
  80149a:	c9                   	leave  
  80149b:	c3                   	ret    

0080149c <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  80149c:	55                   	push   %ebp
  80149d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  80149f:	6a 00                	push   $0x0
  8014a1:	6a 00                	push   $0x0
  8014a3:	6a 00                	push   $0x0
  8014a5:	6a 00                	push   $0x0
  8014a7:	6a 00                	push   $0x0
  8014a9:	6a 0e                	push   $0xe
  8014ab:	e8 9b fe ff ff       	call   80134b <syscall>
  8014b0:	83 c4 18             	add    $0x18,%esp
}
  8014b3:	c9                   	leave  
  8014b4:	c3                   	ret    

008014b5 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8014b5:	55                   	push   %ebp
  8014b6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  8014b8:	6a 00                	push   $0x0
  8014ba:	6a 00                	push   $0x0
  8014bc:	6a 00                	push   $0x0
  8014be:	6a 00                	push   $0x0
  8014c0:	6a 00                	push   $0x0
  8014c2:	6a 0f                	push   $0xf
  8014c4:	e8 82 fe ff ff       	call   80134b <syscall>
  8014c9:	83 c4 18             	add    $0x18,%esp
}
  8014cc:	c9                   	leave  
  8014cd:	c3                   	ret    

008014ce <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8014ce:	55                   	push   %ebp
  8014cf:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8014d1:	6a 00                	push   $0x0
  8014d3:	6a 00                	push   $0x0
  8014d5:	6a 00                	push   $0x0
  8014d7:	6a 00                	push   $0x0
  8014d9:	ff 75 08             	pushl  0x8(%ebp)
  8014dc:	6a 10                	push   $0x10
  8014de:	e8 68 fe ff ff       	call   80134b <syscall>
  8014e3:	83 c4 18             	add    $0x18,%esp
}
  8014e6:	c9                   	leave  
  8014e7:	c3                   	ret    

008014e8 <sys_scarce_memory>:

void sys_scarce_memory()
{
  8014e8:	55                   	push   %ebp
  8014e9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8014eb:	6a 00                	push   $0x0
  8014ed:	6a 00                	push   $0x0
  8014ef:	6a 00                	push   $0x0
  8014f1:	6a 00                	push   $0x0
  8014f3:	6a 00                	push   $0x0
  8014f5:	6a 11                	push   $0x11
  8014f7:	e8 4f fe ff ff       	call   80134b <syscall>
  8014fc:	83 c4 18             	add    $0x18,%esp
}
  8014ff:	90                   	nop
  801500:	c9                   	leave  
  801501:	c3                   	ret    

00801502 <sys_cputc>:

void
sys_cputc(const char c)
{
  801502:	55                   	push   %ebp
  801503:	89 e5                	mov    %esp,%ebp
  801505:	83 ec 04             	sub    $0x4,%esp
  801508:	8b 45 08             	mov    0x8(%ebp),%eax
  80150b:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  80150e:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801512:	6a 00                	push   $0x0
  801514:	6a 00                	push   $0x0
  801516:	6a 00                	push   $0x0
  801518:	6a 00                	push   $0x0
  80151a:	50                   	push   %eax
  80151b:	6a 01                	push   $0x1
  80151d:	e8 29 fe ff ff       	call   80134b <syscall>
  801522:	83 c4 18             	add    $0x18,%esp
}
  801525:	90                   	nop
  801526:	c9                   	leave  
  801527:	c3                   	ret    

00801528 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801528:	55                   	push   %ebp
  801529:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  80152b:	6a 00                	push   $0x0
  80152d:	6a 00                	push   $0x0
  80152f:	6a 00                	push   $0x0
  801531:	6a 00                	push   $0x0
  801533:	6a 00                	push   $0x0
  801535:	6a 14                	push   $0x14
  801537:	e8 0f fe ff ff       	call   80134b <syscall>
  80153c:	83 c4 18             	add    $0x18,%esp
}
  80153f:	90                   	nop
  801540:	c9                   	leave  
  801541:	c3                   	ret    

00801542 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801542:	55                   	push   %ebp
  801543:	89 e5                	mov    %esp,%ebp
  801545:	83 ec 04             	sub    $0x4,%esp
  801548:	8b 45 10             	mov    0x10(%ebp),%eax
  80154b:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  80154e:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801551:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801555:	8b 45 08             	mov    0x8(%ebp),%eax
  801558:	6a 00                	push   $0x0
  80155a:	51                   	push   %ecx
  80155b:	52                   	push   %edx
  80155c:	ff 75 0c             	pushl  0xc(%ebp)
  80155f:	50                   	push   %eax
  801560:	6a 15                	push   $0x15
  801562:	e8 e4 fd ff ff       	call   80134b <syscall>
  801567:	83 c4 18             	add    $0x18,%esp
}
  80156a:	c9                   	leave  
  80156b:	c3                   	ret    

0080156c <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  80156c:	55                   	push   %ebp
  80156d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  80156f:	8b 55 10             	mov    0x10(%ebp),%edx
  801572:	8b 45 0c             	mov    0xc(%ebp),%eax
  801575:	6a 00                	push   $0x0
  801577:	6a 00                	push   $0x0
  801579:	52                   	push   %edx
  80157a:	50                   	push   %eax
  80157b:	ff 75 08             	pushl  0x8(%ebp)
  80157e:	6a 16                	push   $0x16
  801580:	e8 c6 fd ff ff       	call   80134b <syscall>
  801585:	83 c4 18             	add    $0x18,%esp
}
  801588:	c9                   	leave  
  801589:	c3                   	ret    

0080158a <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  80158a:	55                   	push   %ebp
  80158b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80158d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801590:	8b 45 08             	mov    0x8(%ebp),%eax
  801593:	6a 00                	push   $0x0
  801595:	6a 00                	push   $0x0
  801597:	6a 00                	push   $0x0
  801599:	52                   	push   %edx
  80159a:	50                   	push   %eax
  80159b:	6a 17                	push   $0x17
  80159d:	e8 a9 fd ff ff       	call   80134b <syscall>
  8015a2:	83 c4 18             	add    $0x18,%esp
}
  8015a5:	c9                   	leave  
  8015a6:	c3                   	ret    

008015a7 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  8015a7:	55                   	push   %ebp
  8015a8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8015aa:	8b 55 0c             	mov    0xc(%ebp),%edx
  8015ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8015b0:	6a 00                	push   $0x0
  8015b2:	6a 00                	push   $0x0
  8015b4:	6a 00                	push   $0x0
  8015b6:	52                   	push   %edx
  8015b7:	50                   	push   %eax
  8015b8:	6a 18                	push   $0x18
  8015ba:	e8 8c fd ff ff       	call   80134b <syscall>
  8015bf:	83 c4 18             	add    $0x18,%esp
}
  8015c2:	c9                   	leave  
  8015c3:	c3                   	ret    

008015c4 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8015c4:	55                   	push   %ebp
  8015c5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8015c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8015ca:	6a 00                	push   $0x0
  8015cc:	ff 75 14             	pushl  0x14(%ebp)
  8015cf:	ff 75 10             	pushl  0x10(%ebp)
  8015d2:	ff 75 0c             	pushl  0xc(%ebp)
  8015d5:	50                   	push   %eax
  8015d6:	6a 19                	push   $0x19
  8015d8:	e8 6e fd ff ff       	call   80134b <syscall>
  8015dd:	83 c4 18             	add    $0x18,%esp
}
  8015e0:	c9                   	leave  
  8015e1:	c3                   	ret    

008015e2 <sys_run_env>:

void sys_run_env(int32 envId)
{
  8015e2:	55                   	push   %ebp
  8015e3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8015e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8015e8:	6a 00                	push   $0x0
  8015ea:	6a 00                	push   $0x0
  8015ec:	6a 00                	push   $0x0
  8015ee:	6a 00                	push   $0x0
  8015f0:	50                   	push   %eax
  8015f1:	6a 1a                	push   $0x1a
  8015f3:	e8 53 fd ff ff       	call   80134b <syscall>
  8015f8:	83 c4 18             	add    $0x18,%esp
}
  8015fb:	90                   	nop
  8015fc:	c9                   	leave  
  8015fd:	c3                   	ret    

008015fe <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8015fe:	55                   	push   %ebp
  8015ff:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801601:	8b 45 08             	mov    0x8(%ebp),%eax
  801604:	6a 00                	push   $0x0
  801606:	6a 00                	push   $0x0
  801608:	6a 00                	push   $0x0
  80160a:	6a 00                	push   $0x0
  80160c:	50                   	push   %eax
  80160d:	6a 1b                	push   $0x1b
  80160f:	e8 37 fd ff ff       	call   80134b <syscall>
  801614:	83 c4 18             	add    $0x18,%esp
}
  801617:	c9                   	leave  
  801618:	c3                   	ret    

00801619 <sys_getenvid>:

int32 sys_getenvid(void)
{
  801619:	55                   	push   %ebp
  80161a:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  80161c:	6a 00                	push   $0x0
  80161e:	6a 00                	push   $0x0
  801620:	6a 00                	push   $0x0
  801622:	6a 00                	push   $0x0
  801624:	6a 00                	push   $0x0
  801626:	6a 05                	push   $0x5
  801628:	e8 1e fd ff ff       	call   80134b <syscall>
  80162d:	83 c4 18             	add    $0x18,%esp
}
  801630:	c9                   	leave  
  801631:	c3                   	ret    

00801632 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801632:	55                   	push   %ebp
  801633:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801635:	6a 00                	push   $0x0
  801637:	6a 00                	push   $0x0
  801639:	6a 00                	push   $0x0
  80163b:	6a 00                	push   $0x0
  80163d:	6a 00                	push   $0x0
  80163f:	6a 06                	push   $0x6
  801641:	e8 05 fd ff ff       	call   80134b <syscall>
  801646:	83 c4 18             	add    $0x18,%esp
}
  801649:	c9                   	leave  
  80164a:	c3                   	ret    

0080164b <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  80164b:	55                   	push   %ebp
  80164c:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  80164e:	6a 00                	push   $0x0
  801650:	6a 00                	push   $0x0
  801652:	6a 00                	push   $0x0
  801654:	6a 00                	push   $0x0
  801656:	6a 00                	push   $0x0
  801658:	6a 07                	push   $0x7
  80165a:	e8 ec fc ff ff       	call   80134b <syscall>
  80165f:	83 c4 18             	add    $0x18,%esp
}
  801662:	c9                   	leave  
  801663:	c3                   	ret    

00801664 <sys_exit_env>:


void sys_exit_env(void)
{
  801664:	55                   	push   %ebp
  801665:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801667:	6a 00                	push   $0x0
  801669:	6a 00                	push   $0x0
  80166b:	6a 00                	push   $0x0
  80166d:	6a 00                	push   $0x0
  80166f:	6a 00                	push   $0x0
  801671:	6a 1c                	push   $0x1c
  801673:	e8 d3 fc ff ff       	call   80134b <syscall>
  801678:	83 c4 18             	add    $0x18,%esp
}
  80167b:	90                   	nop
  80167c:	c9                   	leave  
  80167d:	c3                   	ret    

0080167e <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  80167e:	55                   	push   %ebp
  80167f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801681:	6a 00                	push   $0x0
  801683:	6a 00                	push   $0x0
  801685:	ff 75 10             	pushl  0x10(%ebp)
  801688:	ff 75 0c             	pushl  0xc(%ebp)
  80168b:	ff 75 08             	pushl  0x8(%ebp)
  80168e:	6a 13                	push   $0x13
  801690:	e8 b6 fc ff ff       	call   80134b <syscall>
  801695:	83 c4 18             	add    $0x18,%esp
	return ;
  801698:	90                   	nop
}
  801699:	c9                   	leave  
  80169a:	c3                   	ret    

0080169b <sys_rcr2>:
uint32 sys_rcr2()
{
  80169b:	55                   	push   %ebp
  80169c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  80169e:	6a 00                	push   $0x0
  8016a0:	6a 00                	push   $0x0
  8016a2:	6a 00                	push   $0x0
  8016a4:	6a 00                	push   $0x0
  8016a6:	6a 00                	push   $0x0
  8016a8:	6a 1e                	push   $0x1e
  8016aa:	e8 9c fc ff ff       	call   80134b <syscall>
  8016af:	83 c4 18             	add    $0x18,%esp
}
  8016b2:	c9                   	leave  
  8016b3:	c3                   	ret    

008016b4 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8016b4:	55                   	push   %ebp
  8016b5:	89 e5                	mov    %esp,%ebp
  8016b7:	83 ec 04             	sub    $0x4,%esp
  8016ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8016bd:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8016c0:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8016c4:	6a 00                	push   $0x0
  8016c6:	6a 00                	push   $0x0
  8016c8:	6a 00                	push   $0x0
  8016ca:	6a 00                	push   $0x0
  8016cc:	50                   	push   %eax
  8016cd:	6a 1f                	push   $0x1f
  8016cf:	e8 77 fc ff ff       	call   80134b <syscall>
  8016d4:	83 c4 18             	add    $0x18,%esp
	return ;
  8016d7:	90                   	nop
}
  8016d8:	c9                   	leave  
  8016d9:	c3                   	ret    

008016da <rsttst>:
void rsttst()
{
  8016da:	55                   	push   %ebp
  8016db:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8016dd:	6a 00                	push   $0x0
  8016df:	6a 00                	push   $0x0
  8016e1:	6a 00                	push   $0x0
  8016e3:	6a 00                	push   $0x0
  8016e5:	6a 00                	push   $0x0
  8016e7:	6a 21                	push   $0x21
  8016e9:	e8 5d fc ff ff       	call   80134b <syscall>
  8016ee:	83 c4 18             	add    $0x18,%esp
	return ;
  8016f1:	90                   	nop
}
  8016f2:	c9                   	leave  
  8016f3:	c3                   	ret    

008016f4 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8016f4:	55                   	push   %ebp
  8016f5:	89 e5                	mov    %esp,%ebp
  8016f7:	83 ec 04             	sub    $0x4,%esp
  8016fa:	8b 45 14             	mov    0x14(%ebp),%eax
  8016fd:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801700:	8b 55 18             	mov    0x18(%ebp),%edx
  801703:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801707:	52                   	push   %edx
  801708:	50                   	push   %eax
  801709:	ff 75 10             	pushl  0x10(%ebp)
  80170c:	ff 75 0c             	pushl  0xc(%ebp)
  80170f:	ff 75 08             	pushl  0x8(%ebp)
  801712:	6a 20                	push   $0x20
  801714:	e8 32 fc ff ff       	call   80134b <syscall>
  801719:	83 c4 18             	add    $0x18,%esp
	return ;
  80171c:	90                   	nop
}
  80171d:	c9                   	leave  
  80171e:	c3                   	ret    

0080171f <chktst>:
void chktst(uint32 n)
{
  80171f:	55                   	push   %ebp
  801720:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801722:	6a 00                	push   $0x0
  801724:	6a 00                	push   $0x0
  801726:	6a 00                	push   $0x0
  801728:	6a 00                	push   $0x0
  80172a:	ff 75 08             	pushl  0x8(%ebp)
  80172d:	6a 22                	push   $0x22
  80172f:	e8 17 fc ff ff       	call   80134b <syscall>
  801734:	83 c4 18             	add    $0x18,%esp
	return ;
  801737:	90                   	nop
}
  801738:	c9                   	leave  
  801739:	c3                   	ret    

0080173a <inctst>:

void inctst()
{
  80173a:	55                   	push   %ebp
  80173b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  80173d:	6a 00                	push   $0x0
  80173f:	6a 00                	push   $0x0
  801741:	6a 00                	push   $0x0
  801743:	6a 00                	push   $0x0
  801745:	6a 00                	push   $0x0
  801747:	6a 23                	push   $0x23
  801749:	e8 fd fb ff ff       	call   80134b <syscall>
  80174e:	83 c4 18             	add    $0x18,%esp
	return ;
  801751:	90                   	nop
}
  801752:	c9                   	leave  
  801753:	c3                   	ret    

00801754 <gettst>:
uint32 gettst()
{
  801754:	55                   	push   %ebp
  801755:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801757:	6a 00                	push   $0x0
  801759:	6a 00                	push   $0x0
  80175b:	6a 00                	push   $0x0
  80175d:	6a 00                	push   $0x0
  80175f:	6a 00                	push   $0x0
  801761:	6a 24                	push   $0x24
  801763:	e8 e3 fb ff ff       	call   80134b <syscall>
  801768:	83 c4 18             	add    $0x18,%esp
}
  80176b:	c9                   	leave  
  80176c:	c3                   	ret    

0080176d <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  80176d:	55                   	push   %ebp
  80176e:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801770:	6a 00                	push   $0x0
  801772:	6a 00                	push   $0x0
  801774:	6a 00                	push   $0x0
  801776:	6a 00                	push   $0x0
  801778:	6a 00                	push   $0x0
  80177a:	6a 25                	push   $0x25
  80177c:	e8 ca fb ff ff       	call   80134b <syscall>
  801781:	83 c4 18             	add    $0x18,%esp
  801784:	a3 48 30 80 00       	mov    %eax,0x803048
	return uheapPlaceStrategy ;
  801789:	a1 48 30 80 00       	mov    0x803048,%eax
}
  80178e:	c9                   	leave  
  80178f:	c3                   	ret    

00801790 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801790:	55                   	push   %ebp
  801791:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801793:	8b 45 08             	mov    0x8(%ebp),%eax
  801796:	a3 48 30 80 00       	mov    %eax,0x803048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  80179b:	6a 00                	push   $0x0
  80179d:	6a 00                	push   $0x0
  80179f:	6a 00                	push   $0x0
  8017a1:	6a 00                	push   $0x0
  8017a3:	ff 75 08             	pushl  0x8(%ebp)
  8017a6:	6a 26                	push   $0x26
  8017a8:	e8 9e fb ff ff       	call   80134b <syscall>
  8017ad:	83 c4 18             	add    $0x18,%esp
	return ;
  8017b0:	90                   	nop
}
  8017b1:	c9                   	leave  
  8017b2:	c3                   	ret    

008017b3 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8017b3:	55                   	push   %ebp
  8017b4:	89 e5                	mov    %esp,%ebp
  8017b6:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8017b7:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8017ba:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8017bd:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8017c3:	6a 00                	push   $0x0
  8017c5:	53                   	push   %ebx
  8017c6:	51                   	push   %ecx
  8017c7:	52                   	push   %edx
  8017c8:	50                   	push   %eax
  8017c9:	6a 27                	push   $0x27
  8017cb:	e8 7b fb ff ff       	call   80134b <syscall>
  8017d0:	83 c4 18             	add    $0x18,%esp
}
  8017d3:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8017d6:	c9                   	leave  
  8017d7:	c3                   	ret    

008017d8 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8017d8:	55                   	push   %ebp
  8017d9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8017db:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017de:	8b 45 08             	mov    0x8(%ebp),%eax
  8017e1:	6a 00                	push   $0x0
  8017e3:	6a 00                	push   $0x0
  8017e5:	6a 00                	push   $0x0
  8017e7:	52                   	push   %edx
  8017e8:	50                   	push   %eax
  8017e9:	6a 28                	push   $0x28
  8017eb:	e8 5b fb ff ff       	call   80134b <syscall>
  8017f0:	83 c4 18             	add    $0x18,%esp
}
  8017f3:	c9                   	leave  
  8017f4:	c3                   	ret    

008017f5 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8017f5:	55                   	push   %ebp
  8017f6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8017f8:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8017fb:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017fe:	8b 45 08             	mov    0x8(%ebp),%eax
  801801:	6a 00                	push   $0x0
  801803:	51                   	push   %ecx
  801804:	ff 75 10             	pushl  0x10(%ebp)
  801807:	52                   	push   %edx
  801808:	50                   	push   %eax
  801809:	6a 29                	push   $0x29
  80180b:	e8 3b fb ff ff       	call   80134b <syscall>
  801810:	83 c4 18             	add    $0x18,%esp
}
  801813:	c9                   	leave  
  801814:	c3                   	ret    

00801815 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801815:	55                   	push   %ebp
  801816:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801818:	6a 00                	push   $0x0
  80181a:	6a 00                	push   $0x0
  80181c:	ff 75 10             	pushl  0x10(%ebp)
  80181f:	ff 75 0c             	pushl  0xc(%ebp)
  801822:	ff 75 08             	pushl  0x8(%ebp)
  801825:	6a 12                	push   $0x12
  801827:	e8 1f fb ff ff       	call   80134b <syscall>
  80182c:	83 c4 18             	add    $0x18,%esp
	return ;
  80182f:	90                   	nop
}
  801830:	c9                   	leave  
  801831:	c3                   	ret    

00801832 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801832:	55                   	push   %ebp
  801833:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801835:	8b 55 0c             	mov    0xc(%ebp),%edx
  801838:	8b 45 08             	mov    0x8(%ebp),%eax
  80183b:	6a 00                	push   $0x0
  80183d:	6a 00                	push   $0x0
  80183f:	6a 00                	push   $0x0
  801841:	52                   	push   %edx
  801842:	50                   	push   %eax
  801843:	6a 2a                	push   $0x2a
  801845:	e8 01 fb ff ff       	call   80134b <syscall>
  80184a:	83 c4 18             	add    $0x18,%esp
	return;
  80184d:	90                   	nop
}
  80184e:	c9                   	leave  
  80184f:	c3                   	ret    

00801850 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801850:	55                   	push   %ebp
  801851:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801853:	6a 00                	push   $0x0
  801855:	6a 00                	push   $0x0
  801857:	6a 00                	push   $0x0
  801859:	6a 00                	push   $0x0
  80185b:	6a 00                	push   $0x0
  80185d:	6a 2b                	push   $0x2b
  80185f:	e8 e7 fa ff ff       	call   80134b <syscall>
  801864:	83 c4 18             	add    $0x18,%esp
}
  801867:	c9                   	leave  
  801868:	c3                   	ret    

00801869 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801869:	55                   	push   %ebp
  80186a:	89 e5                	mov    %esp,%ebp
  80186c:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  80186f:	83 ec 04             	sub    $0x4,%esp
  801872:	68 68 23 80 00       	push   $0x802368
  801877:	68 0a 01 00 00       	push   $0x10a
  80187c:	68 78 23 80 00       	push   $0x802378
  801881:	e8 38 00 00 00       	call   8018be <_panic>

00801886 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801886:	55                   	push   %ebp
  801887:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801889:	6a 00                	push   $0x0
  80188b:	6a 00                	push   $0x0
  80188d:	6a 00                	push   $0x0
  80188f:	ff 75 0c             	pushl  0xc(%ebp)
  801892:	ff 75 08             	pushl  0x8(%ebp)
  801895:	6a 33                	push   $0x33
  801897:	e8 af fa ff ff       	call   80134b <syscall>
  80189c:	83 c4 18             	add    $0x18,%esp
	return;
  80189f:	90                   	nop
}
  8018a0:	c9                   	leave  
  8018a1:	c3                   	ret    

008018a2 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  8018a2:	55                   	push   %ebp
  8018a3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  8018a5:	6a 00                	push   $0x0
  8018a7:	6a 00                	push   $0x0
  8018a9:	6a 00                	push   $0x0
  8018ab:	ff 75 0c             	pushl  0xc(%ebp)
  8018ae:	ff 75 08             	pushl  0x8(%ebp)
  8018b1:	6a 34                	push   $0x34
  8018b3:	e8 93 fa ff ff       	call   80134b <syscall>
  8018b8:	83 c4 18             	add    $0x18,%esp
	return ;
  8018bb:	90                   	nop
}
  8018bc:	c9                   	leave  
  8018bd:	c3                   	ret    

008018be <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  8018be:	55                   	push   %ebp
  8018bf:	89 e5                	mov    %esp,%ebp
  8018c1:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  8018c4:	8d 45 10             	lea    0x10(%ebp),%eax
  8018c7:	83 c0 04             	add    $0x4,%eax
  8018ca:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8018cd:	a1 2c 31 80 00       	mov    0x80312c,%eax
  8018d2:	85 c0                	test   %eax,%eax
  8018d4:	74 16                	je     8018ec <_panic+0x2e>
		cprintf("%s: ", argv0);
  8018d6:	a1 2c 31 80 00       	mov    0x80312c,%eax
  8018db:	83 ec 08             	sub    $0x8,%esp
  8018de:	50                   	push   %eax
  8018df:	68 88 23 80 00       	push   $0x802388
  8018e4:	e8 7d eb ff ff       	call   800466 <cprintf>
  8018e9:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8018ec:	a1 04 30 80 00       	mov    0x803004,%eax
  8018f1:	83 ec 0c             	sub    $0xc,%esp
  8018f4:	ff 75 0c             	pushl  0xc(%ebp)
  8018f7:	ff 75 08             	pushl  0x8(%ebp)
  8018fa:	50                   	push   %eax
  8018fb:	68 90 23 80 00       	push   $0x802390
  801900:	6a 74                	push   $0x74
  801902:	e8 8c eb ff ff       	call   800493 <cprintf_colored>
  801907:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  80190a:	8b 45 10             	mov    0x10(%ebp),%eax
  80190d:	83 ec 08             	sub    $0x8,%esp
  801910:	ff 75 f4             	pushl  -0xc(%ebp)
  801913:	50                   	push   %eax
  801914:	e8 de ea ff ff       	call   8003f7 <vcprintf>
  801919:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  80191c:	83 ec 08             	sub    $0x8,%esp
  80191f:	6a 00                	push   $0x0
  801921:	68 b8 23 80 00       	push   $0x8023b8
  801926:	e8 cc ea ff ff       	call   8003f7 <vcprintf>
  80192b:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  80192e:	e8 45 ea ff ff       	call   800378 <exit>

	// should not return here
	while (1) ;
  801933:	eb fe                	jmp    801933 <_panic+0x75>

00801935 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  801935:	55                   	push   %ebp
  801936:	89 e5                	mov    %esp,%ebp
  801938:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  80193b:	a1 20 30 80 00       	mov    0x803020,%eax
  801940:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801946:	8b 45 0c             	mov    0xc(%ebp),%eax
  801949:	39 c2                	cmp    %eax,%edx
  80194b:	74 14                	je     801961 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  80194d:	83 ec 04             	sub    $0x4,%esp
  801950:	68 bc 23 80 00       	push   $0x8023bc
  801955:	6a 26                	push   $0x26
  801957:	68 08 24 80 00       	push   $0x802408
  80195c:	e8 5d ff ff ff       	call   8018be <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  801961:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  801968:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80196f:	e9 c5 00 00 00       	jmp    801a39 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  801974:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801977:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80197e:	8b 45 08             	mov    0x8(%ebp),%eax
  801981:	01 d0                	add    %edx,%eax
  801983:	8b 00                	mov    (%eax),%eax
  801985:	85 c0                	test   %eax,%eax
  801987:	75 08                	jne    801991 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  801989:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  80198c:	e9 a5 00 00 00       	jmp    801a36 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  801991:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801998:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  80199f:	eb 69                	jmp    801a0a <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  8019a1:	a1 20 30 80 00       	mov    0x803020,%eax
  8019a6:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8019ac:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8019af:	89 d0                	mov    %edx,%eax
  8019b1:	01 c0                	add    %eax,%eax
  8019b3:	01 d0                	add    %edx,%eax
  8019b5:	c1 e0 03             	shl    $0x3,%eax
  8019b8:	01 c8                	add    %ecx,%eax
  8019ba:	8a 40 04             	mov    0x4(%eax),%al
  8019bd:	84 c0                	test   %al,%al
  8019bf:	75 46                	jne    801a07 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8019c1:	a1 20 30 80 00       	mov    0x803020,%eax
  8019c6:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8019cc:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8019cf:	89 d0                	mov    %edx,%eax
  8019d1:	01 c0                	add    %eax,%eax
  8019d3:	01 d0                	add    %edx,%eax
  8019d5:	c1 e0 03             	shl    $0x3,%eax
  8019d8:	01 c8                	add    %ecx,%eax
  8019da:	8b 00                	mov    (%eax),%eax
  8019dc:	89 45 dc             	mov    %eax,-0x24(%ebp)
  8019df:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8019e2:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8019e7:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  8019e9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8019ec:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8019f3:	8b 45 08             	mov    0x8(%ebp),%eax
  8019f6:	01 c8                	add    %ecx,%eax
  8019f8:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8019fa:	39 c2                	cmp    %eax,%edx
  8019fc:	75 09                	jne    801a07 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  8019fe:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  801a05:	eb 15                	jmp    801a1c <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801a07:	ff 45 e8             	incl   -0x18(%ebp)
  801a0a:	a1 20 30 80 00       	mov    0x803020,%eax
  801a0f:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801a15:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801a18:	39 c2                	cmp    %eax,%edx
  801a1a:	77 85                	ja     8019a1 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  801a1c:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801a20:	75 14                	jne    801a36 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  801a22:	83 ec 04             	sub    $0x4,%esp
  801a25:	68 14 24 80 00       	push   $0x802414
  801a2a:	6a 3a                	push   $0x3a
  801a2c:	68 08 24 80 00       	push   $0x802408
  801a31:	e8 88 fe ff ff       	call   8018be <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  801a36:	ff 45 f0             	incl   -0x10(%ebp)
  801a39:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801a3c:	3b 45 0c             	cmp    0xc(%ebp),%eax
  801a3f:	0f 8c 2f ff ff ff    	jl     801974 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  801a45:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801a4c:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  801a53:	eb 26                	jmp    801a7b <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  801a55:	a1 20 30 80 00       	mov    0x803020,%eax
  801a5a:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801a60:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801a63:	89 d0                	mov    %edx,%eax
  801a65:	01 c0                	add    %eax,%eax
  801a67:	01 d0                	add    %edx,%eax
  801a69:	c1 e0 03             	shl    $0x3,%eax
  801a6c:	01 c8                	add    %ecx,%eax
  801a6e:	8a 40 04             	mov    0x4(%eax),%al
  801a71:	3c 01                	cmp    $0x1,%al
  801a73:	75 03                	jne    801a78 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  801a75:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801a78:	ff 45 e0             	incl   -0x20(%ebp)
  801a7b:	a1 20 30 80 00       	mov    0x803020,%eax
  801a80:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801a86:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a89:	39 c2                	cmp    %eax,%edx
  801a8b:	77 c8                	ja     801a55 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  801a8d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a90:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  801a93:	74 14                	je     801aa9 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  801a95:	83 ec 04             	sub    $0x4,%esp
  801a98:	68 68 24 80 00       	push   $0x802468
  801a9d:	6a 44                	push   $0x44
  801a9f:	68 08 24 80 00       	push   $0x802408
  801aa4:	e8 15 fe ff ff       	call   8018be <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  801aa9:	90                   	nop
  801aaa:	c9                   	leave  
  801aab:	c3                   	ret    

00801aac <__udivdi3>:
  801aac:	55                   	push   %ebp
  801aad:	57                   	push   %edi
  801aae:	56                   	push   %esi
  801aaf:	53                   	push   %ebx
  801ab0:	83 ec 1c             	sub    $0x1c,%esp
  801ab3:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801ab7:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801abb:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801abf:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801ac3:	89 ca                	mov    %ecx,%edx
  801ac5:	89 f8                	mov    %edi,%eax
  801ac7:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801acb:	85 f6                	test   %esi,%esi
  801acd:	75 2d                	jne    801afc <__udivdi3+0x50>
  801acf:	39 cf                	cmp    %ecx,%edi
  801ad1:	77 65                	ja     801b38 <__udivdi3+0x8c>
  801ad3:	89 fd                	mov    %edi,%ebp
  801ad5:	85 ff                	test   %edi,%edi
  801ad7:	75 0b                	jne    801ae4 <__udivdi3+0x38>
  801ad9:	b8 01 00 00 00       	mov    $0x1,%eax
  801ade:	31 d2                	xor    %edx,%edx
  801ae0:	f7 f7                	div    %edi
  801ae2:	89 c5                	mov    %eax,%ebp
  801ae4:	31 d2                	xor    %edx,%edx
  801ae6:	89 c8                	mov    %ecx,%eax
  801ae8:	f7 f5                	div    %ebp
  801aea:	89 c1                	mov    %eax,%ecx
  801aec:	89 d8                	mov    %ebx,%eax
  801aee:	f7 f5                	div    %ebp
  801af0:	89 cf                	mov    %ecx,%edi
  801af2:	89 fa                	mov    %edi,%edx
  801af4:	83 c4 1c             	add    $0x1c,%esp
  801af7:	5b                   	pop    %ebx
  801af8:	5e                   	pop    %esi
  801af9:	5f                   	pop    %edi
  801afa:	5d                   	pop    %ebp
  801afb:	c3                   	ret    
  801afc:	39 ce                	cmp    %ecx,%esi
  801afe:	77 28                	ja     801b28 <__udivdi3+0x7c>
  801b00:	0f bd fe             	bsr    %esi,%edi
  801b03:	83 f7 1f             	xor    $0x1f,%edi
  801b06:	75 40                	jne    801b48 <__udivdi3+0x9c>
  801b08:	39 ce                	cmp    %ecx,%esi
  801b0a:	72 0a                	jb     801b16 <__udivdi3+0x6a>
  801b0c:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801b10:	0f 87 9e 00 00 00    	ja     801bb4 <__udivdi3+0x108>
  801b16:	b8 01 00 00 00       	mov    $0x1,%eax
  801b1b:	89 fa                	mov    %edi,%edx
  801b1d:	83 c4 1c             	add    $0x1c,%esp
  801b20:	5b                   	pop    %ebx
  801b21:	5e                   	pop    %esi
  801b22:	5f                   	pop    %edi
  801b23:	5d                   	pop    %ebp
  801b24:	c3                   	ret    
  801b25:	8d 76 00             	lea    0x0(%esi),%esi
  801b28:	31 ff                	xor    %edi,%edi
  801b2a:	31 c0                	xor    %eax,%eax
  801b2c:	89 fa                	mov    %edi,%edx
  801b2e:	83 c4 1c             	add    $0x1c,%esp
  801b31:	5b                   	pop    %ebx
  801b32:	5e                   	pop    %esi
  801b33:	5f                   	pop    %edi
  801b34:	5d                   	pop    %ebp
  801b35:	c3                   	ret    
  801b36:	66 90                	xchg   %ax,%ax
  801b38:	89 d8                	mov    %ebx,%eax
  801b3a:	f7 f7                	div    %edi
  801b3c:	31 ff                	xor    %edi,%edi
  801b3e:	89 fa                	mov    %edi,%edx
  801b40:	83 c4 1c             	add    $0x1c,%esp
  801b43:	5b                   	pop    %ebx
  801b44:	5e                   	pop    %esi
  801b45:	5f                   	pop    %edi
  801b46:	5d                   	pop    %ebp
  801b47:	c3                   	ret    
  801b48:	bd 20 00 00 00       	mov    $0x20,%ebp
  801b4d:	89 eb                	mov    %ebp,%ebx
  801b4f:	29 fb                	sub    %edi,%ebx
  801b51:	89 f9                	mov    %edi,%ecx
  801b53:	d3 e6                	shl    %cl,%esi
  801b55:	89 c5                	mov    %eax,%ebp
  801b57:	88 d9                	mov    %bl,%cl
  801b59:	d3 ed                	shr    %cl,%ebp
  801b5b:	89 e9                	mov    %ebp,%ecx
  801b5d:	09 f1                	or     %esi,%ecx
  801b5f:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801b63:	89 f9                	mov    %edi,%ecx
  801b65:	d3 e0                	shl    %cl,%eax
  801b67:	89 c5                	mov    %eax,%ebp
  801b69:	89 d6                	mov    %edx,%esi
  801b6b:	88 d9                	mov    %bl,%cl
  801b6d:	d3 ee                	shr    %cl,%esi
  801b6f:	89 f9                	mov    %edi,%ecx
  801b71:	d3 e2                	shl    %cl,%edx
  801b73:	8b 44 24 08          	mov    0x8(%esp),%eax
  801b77:	88 d9                	mov    %bl,%cl
  801b79:	d3 e8                	shr    %cl,%eax
  801b7b:	09 c2                	or     %eax,%edx
  801b7d:	89 d0                	mov    %edx,%eax
  801b7f:	89 f2                	mov    %esi,%edx
  801b81:	f7 74 24 0c          	divl   0xc(%esp)
  801b85:	89 d6                	mov    %edx,%esi
  801b87:	89 c3                	mov    %eax,%ebx
  801b89:	f7 e5                	mul    %ebp
  801b8b:	39 d6                	cmp    %edx,%esi
  801b8d:	72 19                	jb     801ba8 <__udivdi3+0xfc>
  801b8f:	74 0b                	je     801b9c <__udivdi3+0xf0>
  801b91:	89 d8                	mov    %ebx,%eax
  801b93:	31 ff                	xor    %edi,%edi
  801b95:	e9 58 ff ff ff       	jmp    801af2 <__udivdi3+0x46>
  801b9a:	66 90                	xchg   %ax,%ax
  801b9c:	8b 54 24 08          	mov    0x8(%esp),%edx
  801ba0:	89 f9                	mov    %edi,%ecx
  801ba2:	d3 e2                	shl    %cl,%edx
  801ba4:	39 c2                	cmp    %eax,%edx
  801ba6:	73 e9                	jae    801b91 <__udivdi3+0xe5>
  801ba8:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801bab:	31 ff                	xor    %edi,%edi
  801bad:	e9 40 ff ff ff       	jmp    801af2 <__udivdi3+0x46>
  801bb2:	66 90                	xchg   %ax,%ax
  801bb4:	31 c0                	xor    %eax,%eax
  801bb6:	e9 37 ff ff ff       	jmp    801af2 <__udivdi3+0x46>
  801bbb:	90                   	nop

00801bbc <__umoddi3>:
  801bbc:	55                   	push   %ebp
  801bbd:	57                   	push   %edi
  801bbe:	56                   	push   %esi
  801bbf:	53                   	push   %ebx
  801bc0:	83 ec 1c             	sub    $0x1c,%esp
  801bc3:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801bc7:	8b 74 24 34          	mov    0x34(%esp),%esi
  801bcb:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801bcf:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801bd3:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801bd7:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801bdb:	89 f3                	mov    %esi,%ebx
  801bdd:	89 fa                	mov    %edi,%edx
  801bdf:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801be3:	89 34 24             	mov    %esi,(%esp)
  801be6:	85 c0                	test   %eax,%eax
  801be8:	75 1a                	jne    801c04 <__umoddi3+0x48>
  801bea:	39 f7                	cmp    %esi,%edi
  801bec:	0f 86 a2 00 00 00    	jbe    801c94 <__umoddi3+0xd8>
  801bf2:	89 c8                	mov    %ecx,%eax
  801bf4:	89 f2                	mov    %esi,%edx
  801bf6:	f7 f7                	div    %edi
  801bf8:	89 d0                	mov    %edx,%eax
  801bfa:	31 d2                	xor    %edx,%edx
  801bfc:	83 c4 1c             	add    $0x1c,%esp
  801bff:	5b                   	pop    %ebx
  801c00:	5e                   	pop    %esi
  801c01:	5f                   	pop    %edi
  801c02:	5d                   	pop    %ebp
  801c03:	c3                   	ret    
  801c04:	39 f0                	cmp    %esi,%eax
  801c06:	0f 87 ac 00 00 00    	ja     801cb8 <__umoddi3+0xfc>
  801c0c:	0f bd e8             	bsr    %eax,%ebp
  801c0f:	83 f5 1f             	xor    $0x1f,%ebp
  801c12:	0f 84 ac 00 00 00    	je     801cc4 <__umoddi3+0x108>
  801c18:	bf 20 00 00 00       	mov    $0x20,%edi
  801c1d:	29 ef                	sub    %ebp,%edi
  801c1f:	89 fe                	mov    %edi,%esi
  801c21:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801c25:	89 e9                	mov    %ebp,%ecx
  801c27:	d3 e0                	shl    %cl,%eax
  801c29:	89 d7                	mov    %edx,%edi
  801c2b:	89 f1                	mov    %esi,%ecx
  801c2d:	d3 ef                	shr    %cl,%edi
  801c2f:	09 c7                	or     %eax,%edi
  801c31:	89 e9                	mov    %ebp,%ecx
  801c33:	d3 e2                	shl    %cl,%edx
  801c35:	89 14 24             	mov    %edx,(%esp)
  801c38:	89 d8                	mov    %ebx,%eax
  801c3a:	d3 e0                	shl    %cl,%eax
  801c3c:	89 c2                	mov    %eax,%edx
  801c3e:	8b 44 24 08          	mov    0x8(%esp),%eax
  801c42:	d3 e0                	shl    %cl,%eax
  801c44:	89 44 24 04          	mov    %eax,0x4(%esp)
  801c48:	8b 44 24 08          	mov    0x8(%esp),%eax
  801c4c:	89 f1                	mov    %esi,%ecx
  801c4e:	d3 e8                	shr    %cl,%eax
  801c50:	09 d0                	or     %edx,%eax
  801c52:	d3 eb                	shr    %cl,%ebx
  801c54:	89 da                	mov    %ebx,%edx
  801c56:	f7 f7                	div    %edi
  801c58:	89 d3                	mov    %edx,%ebx
  801c5a:	f7 24 24             	mull   (%esp)
  801c5d:	89 c6                	mov    %eax,%esi
  801c5f:	89 d1                	mov    %edx,%ecx
  801c61:	39 d3                	cmp    %edx,%ebx
  801c63:	0f 82 87 00 00 00    	jb     801cf0 <__umoddi3+0x134>
  801c69:	0f 84 91 00 00 00    	je     801d00 <__umoddi3+0x144>
  801c6f:	8b 54 24 04          	mov    0x4(%esp),%edx
  801c73:	29 f2                	sub    %esi,%edx
  801c75:	19 cb                	sbb    %ecx,%ebx
  801c77:	89 d8                	mov    %ebx,%eax
  801c79:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801c7d:	d3 e0                	shl    %cl,%eax
  801c7f:	89 e9                	mov    %ebp,%ecx
  801c81:	d3 ea                	shr    %cl,%edx
  801c83:	09 d0                	or     %edx,%eax
  801c85:	89 e9                	mov    %ebp,%ecx
  801c87:	d3 eb                	shr    %cl,%ebx
  801c89:	89 da                	mov    %ebx,%edx
  801c8b:	83 c4 1c             	add    $0x1c,%esp
  801c8e:	5b                   	pop    %ebx
  801c8f:	5e                   	pop    %esi
  801c90:	5f                   	pop    %edi
  801c91:	5d                   	pop    %ebp
  801c92:	c3                   	ret    
  801c93:	90                   	nop
  801c94:	89 fd                	mov    %edi,%ebp
  801c96:	85 ff                	test   %edi,%edi
  801c98:	75 0b                	jne    801ca5 <__umoddi3+0xe9>
  801c9a:	b8 01 00 00 00       	mov    $0x1,%eax
  801c9f:	31 d2                	xor    %edx,%edx
  801ca1:	f7 f7                	div    %edi
  801ca3:	89 c5                	mov    %eax,%ebp
  801ca5:	89 f0                	mov    %esi,%eax
  801ca7:	31 d2                	xor    %edx,%edx
  801ca9:	f7 f5                	div    %ebp
  801cab:	89 c8                	mov    %ecx,%eax
  801cad:	f7 f5                	div    %ebp
  801caf:	89 d0                	mov    %edx,%eax
  801cb1:	e9 44 ff ff ff       	jmp    801bfa <__umoddi3+0x3e>
  801cb6:	66 90                	xchg   %ax,%ax
  801cb8:	89 c8                	mov    %ecx,%eax
  801cba:	89 f2                	mov    %esi,%edx
  801cbc:	83 c4 1c             	add    $0x1c,%esp
  801cbf:	5b                   	pop    %ebx
  801cc0:	5e                   	pop    %esi
  801cc1:	5f                   	pop    %edi
  801cc2:	5d                   	pop    %ebp
  801cc3:	c3                   	ret    
  801cc4:	3b 04 24             	cmp    (%esp),%eax
  801cc7:	72 06                	jb     801ccf <__umoddi3+0x113>
  801cc9:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801ccd:	77 0f                	ja     801cde <__umoddi3+0x122>
  801ccf:	89 f2                	mov    %esi,%edx
  801cd1:	29 f9                	sub    %edi,%ecx
  801cd3:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801cd7:	89 14 24             	mov    %edx,(%esp)
  801cda:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801cde:	8b 44 24 04          	mov    0x4(%esp),%eax
  801ce2:	8b 14 24             	mov    (%esp),%edx
  801ce5:	83 c4 1c             	add    $0x1c,%esp
  801ce8:	5b                   	pop    %ebx
  801ce9:	5e                   	pop    %esi
  801cea:	5f                   	pop    %edi
  801ceb:	5d                   	pop    %ebp
  801cec:	c3                   	ret    
  801ced:	8d 76 00             	lea    0x0(%esi),%esi
  801cf0:	2b 04 24             	sub    (%esp),%eax
  801cf3:	19 fa                	sbb    %edi,%edx
  801cf5:	89 d1                	mov    %edx,%ecx
  801cf7:	89 c6                	mov    %eax,%esi
  801cf9:	e9 71 ff ff ff       	jmp    801c6f <__umoddi3+0xb3>
  801cfe:	66 90                	xchg   %ax,%ax
  801d00:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801d04:	72 ea                	jb     801cf0 <__umoddi3+0x134>
  801d06:	89 d9                	mov    %ebx,%ecx
  801d08:	e9 62 ff ff ff       	jmp    801c6f <__umoddi3+0xb3>
