
obj/user/fos_fibonacci:     file format elf32-i386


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
  800031:	e8 b7 00 00 00       	call   8000ed <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:

int64 fibonacci(int n);

void
_main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	81 ec 18 01 00 00    	sub    $0x118,%esp
	int i1=0;
  800041:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	char buff1[256];

	atomic_readline("Please enter Fibonacci index:", buff1);
  800048:	83 ec 08             	sub    $0x8,%esp
  80004b:	8d 85 e8 fe ff ff    	lea    -0x118(%ebp),%eax
  800051:	50                   	push   %eax
  800052:	68 40 1f 80 00       	push   $0x801f40
  800057:	e8 c6 0b 00 00       	call   800c22 <atomic_readline>
  80005c:	83 c4 10             	add    $0x10,%esp

	i1 = strtol(buff1, NULL, 10);
  80005f:	83 ec 04             	sub    $0x4,%esp
  800062:	6a 0a                	push   $0xa
  800064:	6a 00                	push   $0x0
  800066:	8d 85 e8 fe ff ff    	lea    -0x118(%ebp),%eax
  80006c:	50                   	push   %eax
  80006d:	e8 c8 10 00 00       	call   80113a <strtol>
  800072:	83 c4 10             	add    $0x10,%esp
  800075:	89 45 f4             	mov    %eax,-0xc(%ebp)

	int64 res = fibonacci(i1) ;
  800078:	83 ec 0c             	sub    $0xc,%esp
  80007b:	ff 75 f4             	pushl  -0xc(%ebp)
  80007e:	e8 22 00 00 00       	call   8000a5 <fibonacci>
  800083:	83 c4 10             	add    $0x10,%esp
  800086:	89 45 e8             	mov    %eax,-0x18(%ebp)
  800089:	89 55 ec             	mov    %edx,-0x14(%ebp)

	atomic_cprintf("%@Fibonacci #%d = %lld\n",i1, res);
  80008c:	ff 75 ec             	pushl  -0x14(%ebp)
  80008f:	ff 75 e8             	pushl  -0x18(%ebp)
  800092:	ff 75 f4             	pushl  -0xc(%ebp)
  800095:	68 5e 1f 80 00       	push   $0x801f5e
  80009a:	e8 1d 04 00 00       	call   8004bc <atomic_cprintf>
  80009f:	83 c4 10             	add    $0x10,%esp

	return;
  8000a2:	90                   	nop
}
  8000a3:	c9                   	leave  
  8000a4:	c3                   	ret    

008000a5 <fibonacci>:


int64 fibonacci(int n)
{
  8000a5:	55                   	push   %ebp
  8000a6:	89 e5                	mov    %esp,%ebp
  8000a8:	56                   	push   %esi
  8000a9:	53                   	push   %ebx
	if (n <= 1)
  8000aa:	83 7d 08 01          	cmpl   $0x1,0x8(%ebp)
  8000ae:	7f 0c                	jg     8000bc <fibonacci+0x17>
		return 1 ;
  8000b0:	b8 01 00 00 00       	mov    $0x1,%eax
  8000b5:	ba 00 00 00 00       	mov    $0x0,%edx
  8000ba:	eb 2a                	jmp    8000e6 <fibonacci+0x41>
	return fibonacci(n-1) + fibonacci(n-2) ;
  8000bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8000bf:	48                   	dec    %eax
  8000c0:	83 ec 0c             	sub    $0xc,%esp
  8000c3:	50                   	push   %eax
  8000c4:	e8 dc ff ff ff       	call   8000a5 <fibonacci>
  8000c9:	83 c4 10             	add    $0x10,%esp
  8000cc:	89 c3                	mov    %eax,%ebx
  8000ce:	89 d6                	mov    %edx,%esi
  8000d0:	8b 45 08             	mov    0x8(%ebp),%eax
  8000d3:	83 e8 02             	sub    $0x2,%eax
  8000d6:	83 ec 0c             	sub    $0xc,%esp
  8000d9:	50                   	push   %eax
  8000da:	e8 c6 ff ff ff       	call   8000a5 <fibonacci>
  8000df:	83 c4 10             	add    $0x10,%esp
  8000e2:	01 d8                	add    %ebx,%eax
  8000e4:	11 f2                	adc    %esi,%edx
}
  8000e6:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8000e9:	5b                   	pop    %ebx
  8000ea:	5e                   	pop    %esi
  8000eb:	5d                   	pop    %ebp
  8000ec:	c3                   	ret    

008000ed <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  8000ed:	55                   	push   %ebp
  8000ee:	89 e5                	mov    %esp,%ebp
  8000f0:	57                   	push   %edi
  8000f1:	56                   	push   %esi
  8000f2:	53                   	push   %ebx
  8000f3:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  8000f9:	e8 20 17 00 00       	call   80181e <sys_getenvindex>
  8000fe:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800101:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800104:	89 d0                	mov    %edx,%eax
  800106:	c1 e0 03             	shl    $0x3,%eax
  800109:	01 d0                	add    %edx,%eax
  80010b:	c1 e0 07             	shl    $0x7,%eax
  80010e:	01 d0                	add    %edx,%eax
  800110:	c1 e0 02             	shl    $0x2,%eax
  800113:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800118:	a3 20 30 80 00       	mov    %eax,0x803020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  80011d:	a1 20 30 80 00       	mov    0x803020,%eax
  800122:	8a 40 18             	mov    0x18(%eax),%al
  800125:	84 c0                	test   %al,%al
  800127:	74 0d                	je     800136 <libmain+0x49>
		binaryname = myEnv->prog_name;
  800129:	a1 20 30 80 00       	mov    0x803020,%eax
  80012e:	83 c0 18             	add    $0x18,%eax
  800131:	a3 04 30 80 00       	mov    %eax,0x803004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  800136:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80013a:	7e 0a                	jle    800146 <libmain+0x59>
		binaryname = argv[0];
  80013c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80013f:	8b 00                	mov    (%eax),%eax
  800141:	a3 04 30 80 00       	mov    %eax,0x803004

	// call user main routine
	_main(argc, argv);
  800146:	83 ec 08             	sub    $0x8,%esp
  800149:	ff 75 0c             	pushl  0xc(%ebp)
  80014c:	ff 75 08             	pushl  0x8(%ebp)
  80014f:	e8 e4 fe ff ff       	call   800038 <_main>
  800154:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  800157:	a1 00 30 80 00       	mov    0x803000,%eax
  80015c:	85 c0                	test   %eax,%eax
  80015e:	0f 84 d4 01 00 00    	je     800338 <libmain+0x24b>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800164:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80016a:	bb f3 20 80 00       	mov    $0x8020f3,%ebx
  80016f:	ba 0e 00 00 00       	mov    $0xe,%edx
  800174:	89 c7                	mov    %eax,%edi
  800176:	89 de                	mov    %ebx,%esi
  800178:	89 d1                	mov    %edx,%ecx
  80017a:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80017c:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  800182:	b9 56 00 00 00       	mov    $0x56,%ecx
  800187:	b0 00                	mov    $0x0,%al
  800189:	89 d7                	mov    %edx,%edi
  80018b:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  80018d:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  800194:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800197:	83 ec 08             	sub    $0x8,%esp
  80019a:	50                   	push   %eax
  80019b:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8001a1:	50                   	push   %eax
  8001a2:	e8 77 18 00 00       	call   801a1e <sys_utilities>
  8001a7:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8001aa:	e8 f7 13 00 00       	call   8015a6 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8001af:	83 ec 0c             	sub    $0xc,%esp
  8001b2:	68 90 1f 80 00       	push   $0x801f90
  8001b7:	e8 8e 02 00 00       	call   80044a <cprintf>
  8001bc:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  8001bf:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8001c2:	85 c0                	test   %eax,%eax
  8001c4:	74 58                	je     80021e <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8001c6:	e8 71 18 00 00       	call   801a3c <sys_get_optimal_num_faults>
  8001cb:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8001ce:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8001d4:	bb 57 21 80 00       	mov    $0x802157,%ebx
  8001d9:	ba 11 00 00 00       	mov    $0x11,%edx
  8001de:	89 c7                	mov    %eax,%edi
  8001e0:	89 de                	mov    %ebx,%esi
  8001e2:	89 d1                	mov    %edx,%ecx
  8001e4:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8001e6:	8d 55 85             	lea    -0x7b(%ebp),%edx
  8001e9:	b9 53 00 00 00       	mov    $0x53,%ecx
  8001ee:	b0 00                	mov    $0x0,%al
  8001f0:	89 d7                	mov    %edx,%edi
  8001f2:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  8001f4:	83 ec 08             	sub    $0x8,%esp
  8001f7:	ff 75 dc             	pushl  -0x24(%ebp)
  8001fa:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800200:	50                   	push   %eax
  800201:	e8 18 18 00 00       	call   801a1e <sys_utilities>
  800206:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800209:	83 ec 08             	sub    $0x8,%esp
  80020c:	ff 75 dc             	pushl  -0x24(%ebp)
  80020f:	68 b8 1f 80 00       	push   $0x801fb8
  800214:	e8 31 02 00 00       	call   80044a <cprintf>
  800219:	83 c4 10             	add    $0x10,%esp
  80021c:	eb 59                	jmp    800277 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  80021e:	a1 20 30 80 00       	mov    0x803020,%eax
  800223:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  800229:	a1 20 30 80 00       	mov    0x803020,%eax
  80022e:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800234:	83 ec 04             	sub    $0x4,%esp
  800237:	52                   	push   %edx
  800238:	50                   	push   %eax
  800239:	68 dc 1f 80 00       	push   $0x801fdc
  80023e:	e8 07 02 00 00       	call   80044a <cprintf>
  800243:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800246:	a1 20 30 80 00       	mov    0x803020,%eax
  80024b:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  800251:	a1 20 30 80 00       	mov    0x803020,%eax
  800256:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  80025c:	a1 20 30 80 00       	mov    0x803020,%eax
  800261:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  800267:	51                   	push   %ecx
  800268:	52                   	push   %edx
  800269:	50                   	push   %eax
  80026a:	68 08 20 80 00       	push   $0x802008
  80026f:	e8 d6 01 00 00       	call   80044a <cprintf>
  800274:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800277:	a1 20 30 80 00       	mov    0x803020,%eax
  80027c:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  800282:	83 ec 08             	sub    $0x8,%esp
  800285:	50                   	push   %eax
  800286:	68 65 20 80 00       	push   $0x802065
  80028b:	e8 ba 01 00 00       	call   80044a <cprintf>
  800290:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800293:	83 ec 0c             	sub    $0xc,%esp
  800296:	68 7e 20 80 00       	push   $0x80207e
  80029b:	e8 aa 01 00 00       	call   80044a <cprintf>
  8002a0:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  8002a3:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8002aa:	eb 29                	jmp    8002d5 <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  8002ac:	a1 20 30 80 00       	mov    0x803020,%eax
  8002b1:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8002b4:	81 c2 74 04 00 00    	add    $0x474,%edx
  8002ba:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  8002be:	83 ec 04             	sub    $0x4,%esp
  8002c1:	50                   	push   %eax
  8002c2:	ff 75 e4             	pushl  -0x1c(%ebp)
  8002c5:	68 9a 20 80 00       	push   $0x80209a
  8002ca:	e8 7b 01 00 00       	call   80044a <cprintf>
  8002cf:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8002d2:	ff 45 e4             	incl   -0x1c(%ebp)
  8002d5:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8002d9:	7e d1                	jle    8002ac <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  8002db:	83 ec 0c             	sub    $0xc,%esp
  8002de:	68 a9 20 80 00       	push   $0x8020a9
  8002e3:	e8 62 01 00 00       	call   80044a <cprintf>
  8002e8:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  8002eb:	a1 20 30 80 00       	mov    0x803020,%eax
  8002f0:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  8002f6:	83 ec 08             	sub    $0x8,%esp
  8002f9:	50                   	push   %eax
  8002fa:	68 b0 20 80 00       	push   $0x8020b0
  8002ff:	e8 46 01 00 00       	call   80044a <cprintf>
  800304:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800307:	a1 20 30 80 00       	mov    0x803020,%eax
  80030c:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  800312:	83 ec 08             	sub    $0x8,%esp
  800315:	50                   	push   %eax
  800316:	68 d0 20 80 00       	push   $0x8020d0
  80031b:	e8 2a 01 00 00       	call   80044a <cprintf>
  800320:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800323:	83 ec 0c             	sub    $0xc,%esp
  800326:	68 90 1f 80 00       	push   $0x801f90
  80032b:	e8 1a 01 00 00       	call   80044a <cprintf>
  800330:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800333:	e8 88 12 00 00       	call   8015c0 <sys_unlock_cons>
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
  800351:	e8 94 14 00 00       	call   8017ea <sys_destroy_env>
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
  800362:	e8 e9 14 00 00       	call   801850 <sys_exit_env>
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
  800396:	8b 15 28 31 80 00    	mov    0x803128,%edx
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
  8003b5:	e8 a8 11 00 00       	call   801562 <sys_cputs>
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
  800412:	8b 15 28 31 80 00    	mov    0x803128,%edx
  800418:	a0 40 30 80 00       	mov    0x803040,%al
  80041d:	0f b6 c0             	movzbl %al,%eax
  800420:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800426:	52                   	push   %edx
  800427:	50                   	push   %eax
  800428:	51                   	push   %ecx
  800429:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80042f:	83 c0 08             	add    $0x8,%eax
  800432:	50                   	push   %eax
  800433:	e8 2a 11 00 00       	call   801562 <sys_cputs>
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
  80048a:	a3 28 31 80 00       	mov    %eax,0x803128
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
  8004ad:	c7 05 28 31 80 00 00 	movl   $0x700,0x803128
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
  8004c2:	e8 df 10 00 00       	call   8015a6 <sys_lock_cons>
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
  8004e2:	e8 d9 10 00 00       	call   8015c0 <sys_unlock_cons>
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
  80052c:	e8 ab 17 00 00       	call   801cdc <__udivdi3>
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
  80057c:	e8 6b 18 00 00       	call   801dec <__umoddi3>
  800581:	83 c4 10             	add    $0x10,%esp
  800584:	05 d4 23 80 00       	add    $0x8023d4,%eax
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
  8006d7:	8b 04 85 f8 23 80 00 	mov    0x8023f8(,%eax,4),%eax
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
  8007b8:	8b 34 9d 40 22 80 00 	mov    0x802240(,%ebx,4),%esi
  8007bf:	85 f6                	test   %esi,%esi
  8007c1:	75 19                	jne    8007dc <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  8007c3:	53                   	push   %ebx
  8007c4:	68 e5 23 80 00       	push   $0x8023e5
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
  8007dd:	68 ee 23 80 00       	push   $0x8023ee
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
  80080a:	be f1 23 80 00       	mov    $0x8023f1,%esi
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
  800823:	e8 26 05 00 00       	call   800d4e <strnlen>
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

00800b23 <readline>:
#include <inc/lib.h>

//static char buf[BUFLEN];

void readline(const char *prompt, char* buf)
{
  800b23:	55                   	push   %ebp
  800b24:	89 e5                	mov    %esp,%ebp
  800b26:	83 ec 18             	sub    $0x18,%esp
	int i, c, echoing;

	if (prompt != NULL)
  800b29:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800b2d:	74 13                	je     800b42 <readline+0x1f>
		cprintf("%s", prompt);
  800b2f:	83 ec 08             	sub    $0x8,%esp
  800b32:	ff 75 08             	pushl  0x8(%ebp)
  800b35:	68 68 25 80 00       	push   $0x802568
  800b3a:	e8 0b f9 ff ff       	call   80044a <cprintf>
  800b3f:	83 c4 10             	add    $0x10,%esp

	i = 0;
  800b42:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	echoing = iscons(0);
  800b49:	83 ec 0c             	sub    $0xc,%esp
  800b4c:	6a 00                	push   $0x0
  800b4e:	e8 8f 0f 00 00       	call   801ae2 <iscons>
  800b53:	83 c4 10             	add    $0x10,%esp
  800b56:	89 45 f0             	mov    %eax,-0x10(%ebp)
	while (1) {
		c = getchar();
  800b59:	e8 6b 0f 00 00       	call   801ac9 <getchar>
  800b5e:	89 45 ec             	mov    %eax,-0x14(%ebp)
		if (c < 0) {
  800b61:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800b65:	79 22                	jns    800b89 <readline+0x66>
			if (c != -E_EOF)
  800b67:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  800b6b:	0f 84 ad 00 00 00    	je     800c1e <readline+0xfb>
				cprintf("read error: %e\n", c);
  800b71:	83 ec 08             	sub    $0x8,%esp
  800b74:	ff 75 ec             	pushl  -0x14(%ebp)
  800b77:	68 6b 25 80 00       	push   $0x80256b
  800b7c:	e8 c9 f8 ff ff       	call   80044a <cprintf>
  800b81:	83 c4 10             	add    $0x10,%esp
			break;
  800b84:	e9 95 00 00 00       	jmp    800c1e <readline+0xfb>
		} else if (c >= ' ' && i < BUFLEN-1) {
  800b89:	83 7d ec 1f          	cmpl   $0x1f,-0x14(%ebp)
  800b8d:	7e 34                	jle    800bc3 <readline+0xa0>
  800b8f:	81 7d f4 fe 03 00 00 	cmpl   $0x3fe,-0xc(%ebp)
  800b96:	7f 2b                	jg     800bc3 <readline+0xa0>
			if (echoing)
  800b98:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800b9c:	74 0e                	je     800bac <readline+0x89>
				cputchar(c);
  800b9e:	83 ec 0c             	sub    $0xc,%esp
  800ba1:	ff 75 ec             	pushl  -0x14(%ebp)
  800ba4:	e8 01 0f 00 00       	call   801aaa <cputchar>
  800ba9:	83 c4 10             	add    $0x10,%esp
			buf[i++] = c;
  800bac:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800baf:	8d 50 01             	lea    0x1(%eax),%edx
  800bb2:	89 55 f4             	mov    %edx,-0xc(%ebp)
  800bb5:	89 c2                	mov    %eax,%edx
  800bb7:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bba:	01 d0                	add    %edx,%eax
  800bbc:	8b 55 ec             	mov    -0x14(%ebp),%edx
  800bbf:	88 10                	mov    %dl,(%eax)
  800bc1:	eb 56                	jmp    800c19 <readline+0xf6>
		} else if (c == '\b' && i > 0) {
  800bc3:	83 7d ec 08          	cmpl   $0x8,-0x14(%ebp)
  800bc7:	75 1f                	jne    800be8 <readline+0xc5>
  800bc9:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  800bcd:	7e 19                	jle    800be8 <readline+0xc5>
			if (echoing)
  800bcf:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800bd3:	74 0e                	je     800be3 <readline+0xc0>
				cputchar(c);
  800bd5:	83 ec 0c             	sub    $0xc,%esp
  800bd8:	ff 75 ec             	pushl  -0x14(%ebp)
  800bdb:	e8 ca 0e 00 00       	call   801aaa <cputchar>
  800be0:	83 c4 10             	add    $0x10,%esp

			i--;
  800be3:	ff 4d f4             	decl   -0xc(%ebp)
  800be6:	eb 31                	jmp    800c19 <readline+0xf6>
		} else if (c == '\n' || c == '\r') {
  800be8:	83 7d ec 0a          	cmpl   $0xa,-0x14(%ebp)
  800bec:	74 0a                	je     800bf8 <readline+0xd5>
  800bee:	83 7d ec 0d          	cmpl   $0xd,-0x14(%ebp)
  800bf2:	0f 85 61 ff ff ff    	jne    800b59 <readline+0x36>
			if (echoing)
  800bf8:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800bfc:	74 0e                	je     800c0c <readline+0xe9>
				cputchar(c);
  800bfe:	83 ec 0c             	sub    $0xc,%esp
  800c01:	ff 75 ec             	pushl  -0x14(%ebp)
  800c04:	e8 a1 0e 00 00       	call   801aaa <cputchar>
  800c09:	83 c4 10             	add    $0x10,%esp

			buf[i] = 0;
  800c0c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c0f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c12:	01 d0                	add    %edx,%eax
  800c14:	c6 00 00             	movb   $0x0,(%eax)
			break;
  800c17:	eb 06                	jmp    800c1f <readline+0xfc>
		}
	}
  800c19:	e9 3b ff ff ff       	jmp    800b59 <readline+0x36>
	while (1) {
		c = getchar();
		if (c < 0) {
			if (c != -E_EOF)
				cprintf("read error: %e\n", c);
			break;
  800c1e:	90                   	nop

			buf[i] = 0;
			break;
		}
	}
}
  800c1f:	90                   	nop
  800c20:	c9                   	leave  
  800c21:	c3                   	ret    

00800c22 <atomic_readline>:

void atomic_readline(const char *prompt, char* buf)
{
  800c22:	55                   	push   %ebp
  800c23:	89 e5                	mov    %esp,%ebp
  800c25:	83 ec 18             	sub    $0x18,%esp
	sys_lock_cons();
  800c28:	e8 79 09 00 00       	call   8015a6 <sys_lock_cons>
	{
		int i, c, echoing;

		if (prompt != NULL)
  800c2d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800c31:	74 13                	je     800c46 <atomic_readline+0x24>
			cprintf("%s", prompt);
  800c33:	83 ec 08             	sub    $0x8,%esp
  800c36:	ff 75 08             	pushl  0x8(%ebp)
  800c39:	68 68 25 80 00       	push   $0x802568
  800c3e:	e8 07 f8 ff ff       	call   80044a <cprintf>
  800c43:	83 c4 10             	add    $0x10,%esp

		i = 0;
  800c46:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
		echoing = iscons(0);
  800c4d:	83 ec 0c             	sub    $0xc,%esp
  800c50:	6a 00                	push   $0x0
  800c52:	e8 8b 0e 00 00       	call   801ae2 <iscons>
  800c57:	83 c4 10             	add    $0x10,%esp
  800c5a:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (1) {
			c = getchar();
  800c5d:	e8 67 0e 00 00       	call   801ac9 <getchar>
  800c62:	89 45 ec             	mov    %eax,-0x14(%ebp)
			if (c < 0) {
  800c65:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800c69:	79 22                	jns    800c8d <atomic_readline+0x6b>
				if (c != -E_EOF)
  800c6b:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  800c6f:	0f 84 ad 00 00 00    	je     800d22 <atomic_readline+0x100>
					cprintf("read error: %e\n", c);
  800c75:	83 ec 08             	sub    $0x8,%esp
  800c78:	ff 75 ec             	pushl  -0x14(%ebp)
  800c7b:	68 6b 25 80 00       	push   $0x80256b
  800c80:	e8 c5 f7 ff ff       	call   80044a <cprintf>
  800c85:	83 c4 10             	add    $0x10,%esp
				break;
  800c88:	e9 95 00 00 00       	jmp    800d22 <atomic_readline+0x100>
			} else if (c >= ' ' && i < BUFLEN-1) {
  800c8d:	83 7d ec 1f          	cmpl   $0x1f,-0x14(%ebp)
  800c91:	7e 34                	jle    800cc7 <atomic_readline+0xa5>
  800c93:	81 7d f4 fe 03 00 00 	cmpl   $0x3fe,-0xc(%ebp)
  800c9a:	7f 2b                	jg     800cc7 <atomic_readline+0xa5>
				if (echoing)
  800c9c:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800ca0:	74 0e                	je     800cb0 <atomic_readline+0x8e>
					cputchar(c);
  800ca2:	83 ec 0c             	sub    $0xc,%esp
  800ca5:	ff 75 ec             	pushl  -0x14(%ebp)
  800ca8:	e8 fd 0d 00 00       	call   801aaa <cputchar>
  800cad:	83 c4 10             	add    $0x10,%esp
				buf[i++] = c;
  800cb0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800cb3:	8d 50 01             	lea    0x1(%eax),%edx
  800cb6:	89 55 f4             	mov    %edx,-0xc(%ebp)
  800cb9:	89 c2                	mov    %eax,%edx
  800cbb:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cbe:	01 d0                	add    %edx,%eax
  800cc0:	8b 55 ec             	mov    -0x14(%ebp),%edx
  800cc3:	88 10                	mov    %dl,(%eax)
  800cc5:	eb 56                	jmp    800d1d <atomic_readline+0xfb>
			} else if (c == '\b' && i > 0) {
  800cc7:	83 7d ec 08          	cmpl   $0x8,-0x14(%ebp)
  800ccb:	75 1f                	jne    800cec <atomic_readline+0xca>
  800ccd:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  800cd1:	7e 19                	jle    800cec <atomic_readline+0xca>
				if (echoing)
  800cd3:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800cd7:	74 0e                	je     800ce7 <atomic_readline+0xc5>
					cputchar(c);
  800cd9:	83 ec 0c             	sub    $0xc,%esp
  800cdc:	ff 75 ec             	pushl  -0x14(%ebp)
  800cdf:	e8 c6 0d 00 00       	call   801aaa <cputchar>
  800ce4:	83 c4 10             	add    $0x10,%esp
				i--;
  800ce7:	ff 4d f4             	decl   -0xc(%ebp)
  800cea:	eb 31                	jmp    800d1d <atomic_readline+0xfb>
			} else if (c == '\n' || c == '\r') {
  800cec:	83 7d ec 0a          	cmpl   $0xa,-0x14(%ebp)
  800cf0:	74 0a                	je     800cfc <atomic_readline+0xda>
  800cf2:	83 7d ec 0d          	cmpl   $0xd,-0x14(%ebp)
  800cf6:	0f 85 61 ff ff ff    	jne    800c5d <atomic_readline+0x3b>
				if (echoing)
  800cfc:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800d00:	74 0e                	je     800d10 <atomic_readline+0xee>
					cputchar(c);
  800d02:	83 ec 0c             	sub    $0xc,%esp
  800d05:	ff 75 ec             	pushl  -0x14(%ebp)
  800d08:	e8 9d 0d 00 00       	call   801aaa <cputchar>
  800d0d:	83 c4 10             	add    $0x10,%esp
				buf[i] = 0;
  800d10:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d13:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d16:	01 d0                	add    %edx,%eax
  800d18:	c6 00 00             	movb   $0x0,(%eax)
				break;
  800d1b:	eb 06                	jmp    800d23 <atomic_readline+0x101>
			}
		}
  800d1d:	e9 3b ff ff ff       	jmp    800c5d <atomic_readline+0x3b>
		while (1) {
			c = getchar();
			if (c < 0) {
				if (c != -E_EOF)
					cprintf("read error: %e\n", c);
				break;
  800d22:	90                   	nop
				buf[i] = 0;
				break;
			}
		}
	}
	sys_unlock_cons();
  800d23:	e8 98 08 00 00       	call   8015c0 <sys_unlock_cons>
}
  800d28:	90                   	nop
  800d29:	c9                   	leave  
  800d2a:	c3                   	ret    

00800d2b <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800d2b:	55                   	push   %ebp
  800d2c:	89 e5                	mov    %esp,%ebp
  800d2e:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800d31:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d38:	eb 06                	jmp    800d40 <strlen+0x15>
		n++;
  800d3a:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800d3d:	ff 45 08             	incl   0x8(%ebp)
  800d40:	8b 45 08             	mov    0x8(%ebp),%eax
  800d43:	8a 00                	mov    (%eax),%al
  800d45:	84 c0                	test   %al,%al
  800d47:	75 f1                	jne    800d3a <strlen+0xf>
		n++;
	return n;
  800d49:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d4c:	c9                   	leave  
  800d4d:	c3                   	ret    

00800d4e <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800d4e:	55                   	push   %ebp
  800d4f:	89 e5                	mov    %esp,%ebp
  800d51:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800d54:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d5b:	eb 09                	jmp    800d66 <strnlen+0x18>
		n++;
  800d5d:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800d60:	ff 45 08             	incl   0x8(%ebp)
  800d63:	ff 4d 0c             	decl   0xc(%ebp)
  800d66:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800d6a:	74 09                	je     800d75 <strnlen+0x27>
  800d6c:	8b 45 08             	mov    0x8(%ebp),%eax
  800d6f:	8a 00                	mov    (%eax),%al
  800d71:	84 c0                	test   %al,%al
  800d73:	75 e8                	jne    800d5d <strnlen+0xf>
		n++;
	return n;
  800d75:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d78:	c9                   	leave  
  800d79:	c3                   	ret    

00800d7a <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800d7a:	55                   	push   %ebp
  800d7b:	89 e5                	mov    %esp,%ebp
  800d7d:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800d80:	8b 45 08             	mov    0x8(%ebp),%eax
  800d83:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800d86:	90                   	nop
  800d87:	8b 45 08             	mov    0x8(%ebp),%eax
  800d8a:	8d 50 01             	lea    0x1(%eax),%edx
  800d8d:	89 55 08             	mov    %edx,0x8(%ebp)
  800d90:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d93:	8d 4a 01             	lea    0x1(%edx),%ecx
  800d96:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800d99:	8a 12                	mov    (%edx),%dl
  800d9b:	88 10                	mov    %dl,(%eax)
  800d9d:	8a 00                	mov    (%eax),%al
  800d9f:	84 c0                	test   %al,%al
  800da1:	75 e4                	jne    800d87 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800da3:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800da6:	c9                   	leave  
  800da7:	c3                   	ret    

00800da8 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800da8:	55                   	push   %ebp
  800da9:	89 e5                	mov    %esp,%ebp
  800dab:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800dae:	8b 45 08             	mov    0x8(%ebp),%eax
  800db1:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800db4:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800dbb:	eb 1f                	jmp    800ddc <strncpy+0x34>
		*dst++ = *src;
  800dbd:	8b 45 08             	mov    0x8(%ebp),%eax
  800dc0:	8d 50 01             	lea    0x1(%eax),%edx
  800dc3:	89 55 08             	mov    %edx,0x8(%ebp)
  800dc6:	8b 55 0c             	mov    0xc(%ebp),%edx
  800dc9:	8a 12                	mov    (%edx),%dl
  800dcb:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800dcd:	8b 45 0c             	mov    0xc(%ebp),%eax
  800dd0:	8a 00                	mov    (%eax),%al
  800dd2:	84 c0                	test   %al,%al
  800dd4:	74 03                	je     800dd9 <strncpy+0x31>
			src++;
  800dd6:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800dd9:	ff 45 fc             	incl   -0x4(%ebp)
  800ddc:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800ddf:	3b 45 10             	cmp    0x10(%ebp),%eax
  800de2:	72 d9                	jb     800dbd <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800de4:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800de7:	c9                   	leave  
  800de8:	c3                   	ret    

00800de9 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800de9:	55                   	push   %ebp
  800dea:	89 e5                	mov    %esp,%ebp
  800dec:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800def:	8b 45 08             	mov    0x8(%ebp),%eax
  800df2:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800df5:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800df9:	74 30                	je     800e2b <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800dfb:	eb 16                	jmp    800e13 <strlcpy+0x2a>
			*dst++ = *src++;
  800dfd:	8b 45 08             	mov    0x8(%ebp),%eax
  800e00:	8d 50 01             	lea    0x1(%eax),%edx
  800e03:	89 55 08             	mov    %edx,0x8(%ebp)
  800e06:	8b 55 0c             	mov    0xc(%ebp),%edx
  800e09:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e0c:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800e0f:	8a 12                	mov    (%edx),%dl
  800e11:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800e13:	ff 4d 10             	decl   0x10(%ebp)
  800e16:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e1a:	74 09                	je     800e25 <strlcpy+0x3c>
  800e1c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e1f:	8a 00                	mov    (%eax),%al
  800e21:	84 c0                	test   %al,%al
  800e23:	75 d8                	jne    800dfd <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800e25:	8b 45 08             	mov    0x8(%ebp),%eax
  800e28:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800e2b:	8b 55 08             	mov    0x8(%ebp),%edx
  800e2e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e31:	29 c2                	sub    %eax,%edx
  800e33:	89 d0                	mov    %edx,%eax
}
  800e35:	c9                   	leave  
  800e36:	c3                   	ret    

00800e37 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800e37:	55                   	push   %ebp
  800e38:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800e3a:	eb 06                	jmp    800e42 <strcmp+0xb>
		p++, q++;
  800e3c:	ff 45 08             	incl   0x8(%ebp)
  800e3f:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800e42:	8b 45 08             	mov    0x8(%ebp),%eax
  800e45:	8a 00                	mov    (%eax),%al
  800e47:	84 c0                	test   %al,%al
  800e49:	74 0e                	je     800e59 <strcmp+0x22>
  800e4b:	8b 45 08             	mov    0x8(%ebp),%eax
  800e4e:	8a 10                	mov    (%eax),%dl
  800e50:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e53:	8a 00                	mov    (%eax),%al
  800e55:	38 c2                	cmp    %al,%dl
  800e57:	74 e3                	je     800e3c <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800e59:	8b 45 08             	mov    0x8(%ebp),%eax
  800e5c:	8a 00                	mov    (%eax),%al
  800e5e:	0f b6 d0             	movzbl %al,%edx
  800e61:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e64:	8a 00                	mov    (%eax),%al
  800e66:	0f b6 c0             	movzbl %al,%eax
  800e69:	29 c2                	sub    %eax,%edx
  800e6b:	89 d0                	mov    %edx,%eax
}
  800e6d:	5d                   	pop    %ebp
  800e6e:	c3                   	ret    

00800e6f <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800e6f:	55                   	push   %ebp
  800e70:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800e72:	eb 09                	jmp    800e7d <strncmp+0xe>
		n--, p++, q++;
  800e74:	ff 4d 10             	decl   0x10(%ebp)
  800e77:	ff 45 08             	incl   0x8(%ebp)
  800e7a:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800e7d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e81:	74 17                	je     800e9a <strncmp+0x2b>
  800e83:	8b 45 08             	mov    0x8(%ebp),%eax
  800e86:	8a 00                	mov    (%eax),%al
  800e88:	84 c0                	test   %al,%al
  800e8a:	74 0e                	je     800e9a <strncmp+0x2b>
  800e8c:	8b 45 08             	mov    0x8(%ebp),%eax
  800e8f:	8a 10                	mov    (%eax),%dl
  800e91:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e94:	8a 00                	mov    (%eax),%al
  800e96:	38 c2                	cmp    %al,%dl
  800e98:	74 da                	je     800e74 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800e9a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e9e:	75 07                	jne    800ea7 <strncmp+0x38>
		return 0;
  800ea0:	b8 00 00 00 00       	mov    $0x0,%eax
  800ea5:	eb 14                	jmp    800ebb <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800ea7:	8b 45 08             	mov    0x8(%ebp),%eax
  800eaa:	8a 00                	mov    (%eax),%al
  800eac:	0f b6 d0             	movzbl %al,%edx
  800eaf:	8b 45 0c             	mov    0xc(%ebp),%eax
  800eb2:	8a 00                	mov    (%eax),%al
  800eb4:	0f b6 c0             	movzbl %al,%eax
  800eb7:	29 c2                	sub    %eax,%edx
  800eb9:	89 d0                	mov    %edx,%eax
}
  800ebb:	5d                   	pop    %ebp
  800ebc:	c3                   	ret    

00800ebd <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800ebd:	55                   	push   %ebp
  800ebe:	89 e5                	mov    %esp,%ebp
  800ec0:	83 ec 04             	sub    $0x4,%esp
  800ec3:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ec6:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800ec9:	eb 12                	jmp    800edd <strchr+0x20>
		if (*s == c)
  800ecb:	8b 45 08             	mov    0x8(%ebp),%eax
  800ece:	8a 00                	mov    (%eax),%al
  800ed0:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800ed3:	75 05                	jne    800eda <strchr+0x1d>
			return (char *) s;
  800ed5:	8b 45 08             	mov    0x8(%ebp),%eax
  800ed8:	eb 11                	jmp    800eeb <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800eda:	ff 45 08             	incl   0x8(%ebp)
  800edd:	8b 45 08             	mov    0x8(%ebp),%eax
  800ee0:	8a 00                	mov    (%eax),%al
  800ee2:	84 c0                	test   %al,%al
  800ee4:	75 e5                	jne    800ecb <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800ee6:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800eeb:	c9                   	leave  
  800eec:	c3                   	ret    

00800eed <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800eed:	55                   	push   %ebp
  800eee:	89 e5                	mov    %esp,%ebp
  800ef0:	83 ec 04             	sub    $0x4,%esp
  800ef3:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ef6:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800ef9:	eb 0d                	jmp    800f08 <strfind+0x1b>
		if (*s == c)
  800efb:	8b 45 08             	mov    0x8(%ebp),%eax
  800efe:	8a 00                	mov    (%eax),%al
  800f00:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800f03:	74 0e                	je     800f13 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800f05:	ff 45 08             	incl   0x8(%ebp)
  800f08:	8b 45 08             	mov    0x8(%ebp),%eax
  800f0b:	8a 00                	mov    (%eax),%al
  800f0d:	84 c0                	test   %al,%al
  800f0f:	75 ea                	jne    800efb <strfind+0xe>
  800f11:	eb 01                	jmp    800f14 <strfind+0x27>
		if (*s == c)
			break;
  800f13:	90                   	nop
	return (char *) s;
  800f14:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f17:	c9                   	leave  
  800f18:	c3                   	ret    

00800f19 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800f19:	55                   	push   %ebp
  800f1a:	89 e5                	mov    %esp,%ebp
  800f1c:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800f1f:	8b 45 08             	mov    0x8(%ebp),%eax
  800f22:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800f25:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f29:	76 63                	jbe    800f8e <memset+0x75>
		uint64 data_block = c;
  800f2b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f2e:	99                   	cltd   
  800f2f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800f32:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800f35:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f38:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f3b:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800f3f:	c1 e0 08             	shl    $0x8,%eax
  800f42:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f45:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800f48:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f4b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f4e:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800f52:	c1 e0 10             	shl    $0x10,%eax
  800f55:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f58:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800f5b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f5e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f61:	89 c2                	mov    %eax,%edx
  800f63:	b8 00 00 00 00       	mov    $0x0,%eax
  800f68:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f6b:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800f6e:	eb 18                	jmp    800f88 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800f70:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800f73:	8d 41 08             	lea    0x8(%ecx),%eax
  800f76:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800f79:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f7c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f7f:	89 01                	mov    %eax,(%ecx)
  800f81:	89 51 04             	mov    %edx,0x4(%ecx)
  800f84:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800f88:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f8c:	77 e2                	ja     800f70 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800f8e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f92:	74 23                	je     800fb7 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800f94:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f97:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800f9a:	eb 0e                	jmp    800faa <memset+0x91>
			*p8++ = (uint8)c;
  800f9c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800f9f:	8d 50 01             	lea    0x1(%eax),%edx
  800fa2:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800fa5:	8b 55 0c             	mov    0xc(%ebp),%edx
  800fa8:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800faa:	8b 45 10             	mov    0x10(%ebp),%eax
  800fad:	8d 50 ff             	lea    -0x1(%eax),%edx
  800fb0:	89 55 10             	mov    %edx,0x10(%ebp)
  800fb3:	85 c0                	test   %eax,%eax
  800fb5:	75 e5                	jne    800f9c <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800fb7:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800fba:	c9                   	leave  
  800fbb:	c3                   	ret    

00800fbc <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800fbc:	55                   	push   %ebp
  800fbd:	89 e5                	mov    %esp,%ebp
  800fbf:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800fc2:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fc5:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800fc8:	8b 45 08             	mov    0x8(%ebp),%eax
  800fcb:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800fce:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800fd2:	76 24                	jbe    800ff8 <memcpy+0x3c>
		while(n >= 8){
  800fd4:	eb 1c                	jmp    800ff2 <memcpy+0x36>
			*d64 = *s64;
  800fd6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fd9:	8b 50 04             	mov    0x4(%eax),%edx
  800fdc:	8b 00                	mov    (%eax),%eax
  800fde:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  800fe1:	89 01                	mov    %eax,(%ecx)
  800fe3:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  800fe6:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  800fea:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  800fee:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  800ff2:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800ff6:	77 de                	ja     800fd6 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  800ff8:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ffc:	74 31                	je     80102f <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  800ffe:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801001:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  801004:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801007:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  80100a:	eb 16                	jmp    801022 <memcpy+0x66>
			*d8++ = *s8++;
  80100c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80100f:	8d 50 01             	lea    0x1(%eax),%edx
  801012:	89 55 f0             	mov    %edx,-0x10(%ebp)
  801015:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801018:	8d 4a 01             	lea    0x1(%edx),%ecx
  80101b:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  80101e:	8a 12                	mov    (%edx),%dl
  801020:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  801022:	8b 45 10             	mov    0x10(%ebp),%eax
  801025:	8d 50 ff             	lea    -0x1(%eax),%edx
  801028:	89 55 10             	mov    %edx,0x10(%ebp)
  80102b:	85 c0                	test   %eax,%eax
  80102d:	75 dd                	jne    80100c <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  80102f:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801032:	c9                   	leave  
  801033:	c3                   	ret    

00801034 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801034:	55                   	push   %ebp
  801035:	89 e5                	mov    %esp,%ebp
  801037:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  80103a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80103d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801040:	8b 45 08             	mov    0x8(%ebp),%eax
  801043:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801046:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801049:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80104c:	73 50                	jae    80109e <memmove+0x6a>
  80104e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801051:	8b 45 10             	mov    0x10(%ebp),%eax
  801054:	01 d0                	add    %edx,%eax
  801056:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801059:	76 43                	jbe    80109e <memmove+0x6a>
		s += n;
  80105b:	8b 45 10             	mov    0x10(%ebp),%eax
  80105e:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801061:	8b 45 10             	mov    0x10(%ebp),%eax
  801064:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  801067:	eb 10                	jmp    801079 <memmove+0x45>
			*--d = *--s;
  801069:	ff 4d f8             	decl   -0x8(%ebp)
  80106c:	ff 4d fc             	decl   -0x4(%ebp)
  80106f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801072:	8a 10                	mov    (%eax),%dl
  801074:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801077:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  801079:	8b 45 10             	mov    0x10(%ebp),%eax
  80107c:	8d 50 ff             	lea    -0x1(%eax),%edx
  80107f:	89 55 10             	mov    %edx,0x10(%ebp)
  801082:	85 c0                	test   %eax,%eax
  801084:	75 e3                	jne    801069 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  801086:	eb 23                	jmp    8010ab <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  801088:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80108b:	8d 50 01             	lea    0x1(%eax),%edx
  80108e:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801091:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801094:	8d 4a 01             	lea    0x1(%edx),%ecx
  801097:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  80109a:	8a 12                	mov    (%edx),%dl
  80109c:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  80109e:	8b 45 10             	mov    0x10(%ebp),%eax
  8010a1:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010a4:	89 55 10             	mov    %edx,0x10(%ebp)
  8010a7:	85 c0                	test   %eax,%eax
  8010a9:	75 dd                	jne    801088 <memmove+0x54>
			*d++ = *s++;

	return dst;
  8010ab:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8010ae:	c9                   	leave  
  8010af:	c3                   	ret    

008010b0 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  8010b0:	55                   	push   %ebp
  8010b1:	89 e5                	mov    %esp,%ebp
  8010b3:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  8010b6:	8b 45 08             	mov    0x8(%ebp),%eax
  8010b9:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8010bc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010bf:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8010c2:	eb 2a                	jmp    8010ee <memcmp+0x3e>
		if (*s1 != *s2)
  8010c4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010c7:	8a 10                	mov    (%eax),%dl
  8010c9:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010cc:	8a 00                	mov    (%eax),%al
  8010ce:	38 c2                	cmp    %al,%dl
  8010d0:	74 16                	je     8010e8 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8010d2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010d5:	8a 00                	mov    (%eax),%al
  8010d7:	0f b6 d0             	movzbl %al,%edx
  8010da:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010dd:	8a 00                	mov    (%eax),%al
  8010df:	0f b6 c0             	movzbl %al,%eax
  8010e2:	29 c2                	sub    %eax,%edx
  8010e4:	89 d0                	mov    %edx,%eax
  8010e6:	eb 18                	jmp    801100 <memcmp+0x50>
		s1++, s2++;
  8010e8:	ff 45 fc             	incl   -0x4(%ebp)
  8010eb:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  8010ee:	8b 45 10             	mov    0x10(%ebp),%eax
  8010f1:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010f4:	89 55 10             	mov    %edx,0x10(%ebp)
  8010f7:	85 c0                	test   %eax,%eax
  8010f9:	75 c9                	jne    8010c4 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  8010fb:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801100:	c9                   	leave  
  801101:	c3                   	ret    

00801102 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  801102:	55                   	push   %ebp
  801103:	89 e5                	mov    %esp,%ebp
  801105:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  801108:	8b 55 08             	mov    0x8(%ebp),%edx
  80110b:	8b 45 10             	mov    0x10(%ebp),%eax
  80110e:	01 d0                	add    %edx,%eax
  801110:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801113:	eb 15                	jmp    80112a <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801115:	8b 45 08             	mov    0x8(%ebp),%eax
  801118:	8a 00                	mov    (%eax),%al
  80111a:	0f b6 d0             	movzbl %al,%edx
  80111d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801120:	0f b6 c0             	movzbl %al,%eax
  801123:	39 c2                	cmp    %eax,%edx
  801125:	74 0d                	je     801134 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  801127:	ff 45 08             	incl   0x8(%ebp)
  80112a:	8b 45 08             	mov    0x8(%ebp),%eax
  80112d:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801130:	72 e3                	jb     801115 <memfind+0x13>
  801132:	eb 01                	jmp    801135 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801134:	90                   	nop
	return (void *) s;
  801135:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801138:	c9                   	leave  
  801139:	c3                   	ret    

0080113a <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  80113a:	55                   	push   %ebp
  80113b:	89 e5                	mov    %esp,%ebp
  80113d:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801140:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801147:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80114e:	eb 03                	jmp    801153 <strtol+0x19>
		s++;
  801150:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801153:	8b 45 08             	mov    0x8(%ebp),%eax
  801156:	8a 00                	mov    (%eax),%al
  801158:	3c 20                	cmp    $0x20,%al
  80115a:	74 f4                	je     801150 <strtol+0x16>
  80115c:	8b 45 08             	mov    0x8(%ebp),%eax
  80115f:	8a 00                	mov    (%eax),%al
  801161:	3c 09                	cmp    $0x9,%al
  801163:	74 eb                	je     801150 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801165:	8b 45 08             	mov    0x8(%ebp),%eax
  801168:	8a 00                	mov    (%eax),%al
  80116a:	3c 2b                	cmp    $0x2b,%al
  80116c:	75 05                	jne    801173 <strtol+0x39>
		s++;
  80116e:	ff 45 08             	incl   0x8(%ebp)
  801171:	eb 13                	jmp    801186 <strtol+0x4c>
	else if (*s == '-')
  801173:	8b 45 08             	mov    0x8(%ebp),%eax
  801176:	8a 00                	mov    (%eax),%al
  801178:	3c 2d                	cmp    $0x2d,%al
  80117a:	75 0a                	jne    801186 <strtol+0x4c>
		s++, neg = 1;
  80117c:	ff 45 08             	incl   0x8(%ebp)
  80117f:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801186:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80118a:	74 06                	je     801192 <strtol+0x58>
  80118c:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801190:	75 20                	jne    8011b2 <strtol+0x78>
  801192:	8b 45 08             	mov    0x8(%ebp),%eax
  801195:	8a 00                	mov    (%eax),%al
  801197:	3c 30                	cmp    $0x30,%al
  801199:	75 17                	jne    8011b2 <strtol+0x78>
  80119b:	8b 45 08             	mov    0x8(%ebp),%eax
  80119e:	40                   	inc    %eax
  80119f:	8a 00                	mov    (%eax),%al
  8011a1:	3c 78                	cmp    $0x78,%al
  8011a3:	75 0d                	jne    8011b2 <strtol+0x78>
		s += 2, base = 16;
  8011a5:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  8011a9:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  8011b0:	eb 28                	jmp    8011da <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  8011b2:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011b6:	75 15                	jne    8011cd <strtol+0x93>
  8011b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8011bb:	8a 00                	mov    (%eax),%al
  8011bd:	3c 30                	cmp    $0x30,%al
  8011bf:	75 0c                	jne    8011cd <strtol+0x93>
		s++, base = 8;
  8011c1:	ff 45 08             	incl   0x8(%ebp)
  8011c4:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  8011cb:	eb 0d                	jmp    8011da <strtol+0xa0>
	else if (base == 0)
  8011cd:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011d1:	75 07                	jne    8011da <strtol+0xa0>
		base = 10;
  8011d3:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  8011da:	8b 45 08             	mov    0x8(%ebp),%eax
  8011dd:	8a 00                	mov    (%eax),%al
  8011df:	3c 2f                	cmp    $0x2f,%al
  8011e1:	7e 19                	jle    8011fc <strtol+0xc2>
  8011e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8011e6:	8a 00                	mov    (%eax),%al
  8011e8:	3c 39                	cmp    $0x39,%al
  8011ea:	7f 10                	jg     8011fc <strtol+0xc2>
			dig = *s - '0';
  8011ec:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ef:	8a 00                	mov    (%eax),%al
  8011f1:	0f be c0             	movsbl %al,%eax
  8011f4:	83 e8 30             	sub    $0x30,%eax
  8011f7:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8011fa:	eb 42                	jmp    80123e <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  8011fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ff:	8a 00                	mov    (%eax),%al
  801201:	3c 60                	cmp    $0x60,%al
  801203:	7e 19                	jle    80121e <strtol+0xe4>
  801205:	8b 45 08             	mov    0x8(%ebp),%eax
  801208:	8a 00                	mov    (%eax),%al
  80120a:	3c 7a                	cmp    $0x7a,%al
  80120c:	7f 10                	jg     80121e <strtol+0xe4>
			dig = *s - 'a' + 10;
  80120e:	8b 45 08             	mov    0x8(%ebp),%eax
  801211:	8a 00                	mov    (%eax),%al
  801213:	0f be c0             	movsbl %al,%eax
  801216:	83 e8 57             	sub    $0x57,%eax
  801219:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80121c:	eb 20                	jmp    80123e <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  80121e:	8b 45 08             	mov    0x8(%ebp),%eax
  801221:	8a 00                	mov    (%eax),%al
  801223:	3c 40                	cmp    $0x40,%al
  801225:	7e 39                	jle    801260 <strtol+0x126>
  801227:	8b 45 08             	mov    0x8(%ebp),%eax
  80122a:	8a 00                	mov    (%eax),%al
  80122c:	3c 5a                	cmp    $0x5a,%al
  80122e:	7f 30                	jg     801260 <strtol+0x126>
			dig = *s - 'A' + 10;
  801230:	8b 45 08             	mov    0x8(%ebp),%eax
  801233:	8a 00                	mov    (%eax),%al
  801235:	0f be c0             	movsbl %al,%eax
  801238:	83 e8 37             	sub    $0x37,%eax
  80123b:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  80123e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801241:	3b 45 10             	cmp    0x10(%ebp),%eax
  801244:	7d 19                	jge    80125f <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801246:	ff 45 08             	incl   0x8(%ebp)
  801249:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80124c:	0f af 45 10          	imul   0x10(%ebp),%eax
  801250:	89 c2                	mov    %eax,%edx
  801252:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801255:	01 d0                	add    %edx,%eax
  801257:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  80125a:	e9 7b ff ff ff       	jmp    8011da <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  80125f:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801260:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801264:	74 08                	je     80126e <strtol+0x134>
		*endptr = (char *) s;
  801266:	8b 45 0c             	mov    0xc(%ebp),%eax
  801269:	8b 55 08             	mov    0x8(%ebp),%edx
  80126c:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  80126e:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801272:	74 07                	je     80127b <strtol+0x141>
  801274:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801277:	f7 d8                	neg    %eax
  801279:	eb 03                	jmp    80127e <strtol+0x144>
  80127b:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80127e:	c9                   	leave  
  80127f:	c3                   	ret    

00801280 <ltostr>:

void
ltostr(long value, char *str)
{
  801280:	55                   	push   %ebp
  801281:	89 e5                	mov    %esp,%ebp
  801283:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801286:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  80128d:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801294:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801298:	79 13                	jns    8012ad <ltostr+0x2d>
	{
		neg = 1;
  80129a:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  8012a1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012a4:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  8012a7:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  8012aa:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  8012ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8012b0:	b9 0a 00 00 00       	mov    $0xa,%ecx
  8012b5:	99                   	cltd   
  8012b6:	f7 f9                	idiv   %ecx
  8012b8:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  8012bb:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012be:	8d 50 01             	lea    0x1(%eax),%edx
  8012c1:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8012c4:	89 c2                	mov    %eax,%edx
  8012c6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012c9:	01 d0                	add    %edx,%eax
  8012cb:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8012ce:	83 c2 30             	add    $0x30,%edx
  8012d1:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8012d3:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8012d6:	b8 67 66 66 66       	mov    $0x66666667,%eax
  8012db:	f7 e9                	imul   %ecx
  8012dd:	c1 fa 02             	sar    $0x2,%edx
  8012e0:	89 c8                	mov    %ecx,%eax
  8012e2:	c1 f8 1f             	sar    $0x1f,%eax
  8012e5:	29 c2                	sub    %eax,%edx
  8012e7:	89 d0                	mov    %edx,%eax
  8012e9:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8012ec:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8012f0:	75 bb                	jne    8012ad <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  8012f2:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  8012f9:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012fc:	48                   	dec    %eax
  8012fd:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801300:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801304:	74 3d                	je     801343 <ltostr+0xc3>
		start = 1 ;
  801306:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  80130d:	eb 34                	jmp    801343 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  80130f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801312:	8b 45 0c             	mov    0xc(%ebp),%eax
  801315:	01 d0                	add    %edx,%eax
  801317:	8a 00                	mov    (%eax),%al
  801319:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  80131c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80131f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801322:	01 c2                	add    %eax,%edx
  801324:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801327:	8b 45 0c             	mov    0xc(%ebp),%eax
  80132a:	01 c8                	add    %ecx,%eax
  80132c:	8a 00                	mov    (%eax),%al
  80132e:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801330:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801333:	8b 45 0c             	mov    0xc(%ebp),%eax
  801336:	01 c2                	add    %eax,%edx
  801338:	8a 45 eb             	mov    -0x15(%ebp),%al
  80133b:	88 02                	mov    %al,(%edx)
		start++ ;
  80133d:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801340:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801343:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801346:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801349:	7c c4                	jl     80130f <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  80134b:	8b 55 f8             	mov    -0x8(%ebp),%edx
  80134e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801351:	01 d0                	add    %edx,%eax
  801353:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801356:	90                   	nop
  801357:	c9                   	leave  
  801358:	c3                   	ret    

00801359 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801359:	55                   	push   %ebp
  80135a:	89 e5                	mov    %esp,%ebp
  80135c:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  80135f:	ff 75 08             	pushl  0x8(%ebp)
  801362:	e8 c4 f9 ff ff       	call   800d2b <strlen>
  801367:	83 c4 04             	add    $0x4,%esp
  80136a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  80136d:	ff 75 0c             	pushl  0xc(%ebp)
  801370:	e8 b6 f9 ff ff       	call   800d2b <strlen>
  801375:	83 c4 04             	add    $0x4,%esp
  801378:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  80137b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801382:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801389:	eb 17                	jmp    8013a2 <strcconcat+0x49>
		final[s] = str1[s] ;
  80138b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80138e:	8b 45 10             	mov    0x10(%ebp),%eax
  801391:	01 c2                	add    %eax,%edx
  801393:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801396:	8b 45 08             	mov    0x8(%ebp),%eax
  801399:	01 c8                	add    %ecx,%eax
  80139b:	8a 00                	mov    (%eax),%al
  80139d:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  80139f:	ff 45 fc             	incl   -0x4(%ebp)
  8013a2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8013a5:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8013a8:	7c e1                	jl     80138b <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  8013aa:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  8013b1:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8013b8:	eb 1f                	jmp    8013d9 <strcconcat+0x80>
		final[s++] = str2[i] ;
  8013ba:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8013bd:	8d 50 01             	lea    0x1(%eax),%edx
  8013c0:	89 55 fc             	mov    %edx,-0x4(%ebp)
  8013c3:	89 c2                	mov    %eax,%edx
  8013c5:	8b 45 10             	mov    0x10(%ebp),%eax
  8013c8:	01 c2                	add    %eax,%edx
  8013ca:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8013cd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013d0:	01 c8                	add    %ecx,%eax
  8013d2:	8a 00                	mov    (%eax),%al
  8013d4:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  8013d6:	ff 45 f8             	incl   -0x8(%ebp)
  8013d9:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8013dc:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8013df:	7c d9                	jl     8013ba <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  8013e1:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8013e4:	8b 45 10             	mov    0x10(%ebp),%eax
  8013e7:	01 d0                	add    %edx,%eax
  8013e9:	c6 00 00             	movb   $0x0,(%eax)
}
  8013ec:	90                   	nop
  8013ed:	c9                   	leave  
  8013ee:	c3                   	ret    

008013ef <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  8013ef:	55                   	push   %ebp
  8013f0:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  8013f2:	8b 45 14             	mov    0x14(%ebp),%eax
  8013f5:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  8013fb:	8b 45 14             	mov    0x14(%ebp),%eax
  8013fe:	8b 00                	mov    (%eax),%eax
  801400:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801407:	8b 45 10             	mov    0x10(%ebp),%eax
  80140a:	01 d0                	add    %edx,%eax
  80140c:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801412:	eb 0c                	jmp    801420 <strsplit+0x31>
			*string++ = 0;
  801414:	8b 45 08             	mov    0x8(%ebp),%eax
  801417:	8d 50 01             	lea    0x1(%eax),%edx
  80141a:	89 55 08             	mov    %edx,0x8(%ebp)
  80141d:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801420:	8b 45 08             	mov    0x8(%ebp),%eax
  801423:	8a 00                	mov    (%eax),%al
  801425:	84 c0                	test   %al,%al
  801427:	74 18                	je     801441 <strsplit+0x52>
  801429:	8b 45 08             	mov    0x8(%ebp),%eax
  80142c:	8a 00                	mov    (%eax),%al
  80142e:	0f be c0             	movsbl %al,%eax
  801431:	50                   	push   %eax
  801432:	ff 75 0c             	pushl  0xc(%ebp)
  801435:	e8 83 fa ff ff       	call   800ebd <strchr>
  80143a:	83 c4 08             	add    $0x8,%esp
  80143d:	85 c0                	test   %eax,%eax
  80143f:	75 d3                	jne    801414 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801441:	8b 45 08             	mov    0x8(%ebp),%eax
  801444:	8a 00                	mov    (%eax),%al
  801446:	84 c0                	test   %al,%al
  801448:	74 5a                	je     8014a4 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  80144a:	8b 45 14             	mov    0x14(%ebp),%eax
  80144d:	8b 00                	mov    (%eax),%eax
  80144f:	83 f8 0f             	cmp    $0xf,%eax
  801452:	75 07                	jne    80145b <strsplit+0x6c>
		{
			return 0;
  801454:	b8 00 00 00 00       	mov    $0x0,%eax
  801459:	eb 66                	jmp    8014c1 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  80145b:	8b 45 14             	mov    0x14(%ebp),%eax
  80145e:	8b 00                	mov    (%eax),%eax
  801460:	8d 48 01             	lea    0x1(%eax),%ecx
  801463:	8b 55 14             	mov    0x14(%ebp),%edx
  801466:	89 0a                	mov    %ecx,(%edx)
  801468:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80146f:	8b 45 10             	mov    0x10(%ebp),%eax
  801472:	01 c2                	add    %eax,%edx
  801474:	8b 45 08             	mov    0x8(%ebp),%eax
  801477:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801479:	eb 03                	jmp    80147e <strsplit+0x8f>
			string++;
  80147b:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  80147e:	8b 45 08             	mov    0x8(%ebp),%eax
  801481:	8a 00                	mov    (%eax),%al
  801483:	84 c0                	test   %al,%al
  801485:	74 8b                	je     801412 <strsplit+0x23>
  801487:	8b 45 08             	mov    0x8(%ebp),%eax
  80148a:	8a 00                	mov    (%eax),%al
  80148c:	0f be c0             	movsbl %al,%eax
  80148f:	50                   	push   %eax
  801490:	ff 75 0c             	pushl  0xc(%ebp)
  801493:	e8 25 fa ff ff       	call   800ebd <strchr>
  801498:	83 c4 08             	add    $0x8,%esp
  80149b:	85 c0                	test   %eax,%eax
  80149d:	74 dc                	je     80147b <strsplit+0x8c>
			string++;
	}
  80149f:	e9 6e ff ff ff       	jmp    801412 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  8014a4:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  8014a5:	8b 45 14             	mov    0x14(%ebp),%eax
  8014a8:	8b 00                	mov    (%eax),%eax
  8014aa:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8014b1:	8b 45 10             	mov    0x10(%ebp),%eax
  8014b4:	01 d0                	add    %edx,%eax
  8014b6:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  8014bc:	b8 01 00 00 00       	mov    $0x1,%eax
}
  8014c1:	c9                   	leave  
  8014c2:	c3                   	ret    

008014c3 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  8014c3:	55                   	push   %ebp
  8014c4:	89 e5                	mov    %esp,%ebp
  8014c6:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  8014c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8014cc:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  8014cf:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8014d6:	eb 4a                	jmp    801522 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  8014d8:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014db:	8b 45 08             	mov    0x8(%ebp),%eax
  8014de:	01 c2                	add    %eax,%edx
  8014e0:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8014e3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014e6:	01 c8                	add    %ecx,%eax
  8014e8:	8a 00                	mov    (%eax),%al
  8014ea:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  8014ec:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014ef:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014f2:	01 d0                	add    %edx,%eax
  8014f4:	8a 00                	mov    (%eax),%al
  8014f6:	3c 40                	cmp    $0x40,%al
  8014f8:	7e 25                	jle    80151f <str2lower+0x5c>
  8014fa:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014fd:	8b 45 0c             	mov    0xc(%ebp),%eax
  801500:	01 d0                	add    %edx,%eax
  801502:	8a 00                	mov    (%eax),%al
  801504:	3c 5a                	cmp    $0x5a,%al
  801506:	7f 17                	jg     80151f <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801508:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80150b:	8b 45 08             	mov    0x8(%ebp),%eax
  80150e:	01 d0                	add    %edx,%eax
  801510:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801513:	8b 55 08             	mov    0x8(%ebp),%edx
  801516:	01 ca                	add    %ecx,%edx
  801518:	8a 12                	mov    (%edx),%dl
  80151a:	83 c2 20             	add    $0x20,%edx
  80151d:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  80151f:	ff 45 fc             	incl   -0x4(%ebp)
  801522:	ff 75 0c             	pushl  0xc(%ebp)
  801525:	e8 01 f8 ff ff       	call   800d2b <strlen>
  80152a:	83 c4 04             	add    $0x4,%esp
  80152d:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801530:	7f a6                	jg     8014d8 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801532:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801535:	c9                   	leave  
  801536:	c3                   	ret    

00801537 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801537:	55                   	push   %ebp
  801538:	89 e5                	mov    %esp,%ebp
  80153a:	57                   	push   %edi
  80153b:	56                   	push   %esi
  80153c:	53                   	push   %ebx
  80153d:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801540:	8b 45 08             	mov    0x8(%ebp),%eax
  801543:	8b 55 0c             	mov    0xc(%ebp),%edx
  801546:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801549:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80154c:	8b 7d 18             	mov    0x18(%ebp),%edi
  80154f:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801552:	cd 30                	int    $0x30
  801554:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801557:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80155a:	83 c4 10             	add    $0x10,%esp
  80155d:	5b                   	pop    %ebx
  80155e:	5e                   	pop    %esi
  80155f:	5f                   	pop    %edi
  801560:	5d                   	pop    %ebp
  801561:	c3                   	ret    

00801562 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801562:	55                   	push   %ebp
  801563:	89 e5                	mov    %esp,%ebp
  801565:	83 ec 04             	sub    $0x4,%esp
  801568:	8b 45 10             	mov    0x10(%ebp),%eax
  80156b:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  80156e:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801571:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801575:	8b 45 08             	mov    0x8(%ebp),%eax
  801578:	6a 00                	push   $0x0
  80157a:	51                   	push   %ecx
  80157b:	52                   	push   %edx
  80157c:	ff 75 0c             	pushl  0xc(%ebp)
  80157f:	50                   	push   %eax
  801580:	6a 00                	push   $0x0
  801582:	e8 b0 ff ff ff       	call   801537 <syscall>
  801587:	83 c4 18             	add    $0x18,%esp
}
  80158a:	90                   	nop
  80158b:	c9                   	leave  
  80158c:	c3                   	ret    

0080158d <sys_cgetc>:

int
sys_cgetc(void)
{
  80158d:	55                   	push   %ebp
  80158e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801590:	6a 00                	push   $0x0
  801592:	6a 00                	push   $0x0
  801594:	6a 00                	push   $0x0
  801596:	6a 00                	push   $0x0
  801598:	6a 00                	push   $0x0
  80159a:	6a 02                	push   $0x2
  80159c:	e8 96 ff ff ff       	call   801537 <syscall>
  8015a1:	83 c4 18             	add    $0x18,%esp
}
  8015a4:	c9                   	leave  
  8015a5:	c3                   	ret    

008015a6 <sys_lock_cons>:

void sys_lock_cons(void)
{
  8015a6:	55                   	push   %ebp
  8015a7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  8015a9:	6a 00                	push   $0x0
  8015ab:	6a 00                	push   $0x0
  8015ad:	6a 00                	push   $0x0
  8015af:	6a 00                	push   $0x0
  8015b1:	6a 00                	push   $0x0
  8015b3:	6a 03                	push   $0x3
  8015b5:	e8 7d ff ff ff       	call   801537 <syscall>
  8015ba:	83 c4 18             	add    $0x18,%esp
}
  8015bd:	90                   	nop
  8015be:	c9                   	leave  
  8015bf:	c3                   	ret    

008015c0 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8015c0:	55                   	push   %ebp
  8015c1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8015c3:	6a 00                	push   $0x0
  8015c5:	6a 00                	push   $0x0
  8015c7:	6a 00                	push   $0x0
  8015c9:	6a 00                	push   $0x0
  8015cb:	6a 00                	push   $0x0
  8015cd:	6a 04                	push   $0x4
  8015cf:	e8 63 ff ff ff       	call   801537 <syscall>
  8015d4:	83 c4 18             	add    $0x18,%esp
}
  8015d7:	90                   	nop
  8015d8:	c9                   	leave  
  8015d9:	c3                   	ret    

008015da <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8015da:	55                   	push   %ebp
  8015db:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8015dd:	8b 55 0c             	mov    0xc(%ebp),%edx
  8015e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8015e3:	6a 00                	push   $0x0
  8015e5:	6a 00                	push   $0x0
  8015e7:	6a 00                	push   $0x0
  8015e9:	52                   	push   %edx
  8015ea:	50                   	push   %eax
  8015eb:	6a 08                	push   $0x8
  8015ed:	e8 45 ff ff ff       	call   801537 <syscall>
  8015f2:	83 c4 18             	add    $0x18,%esp
}
  8015f5:	c9                   	leave  
  8015f6:	c3                   	ret    

008015f7 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8015f7:	55                   	push   %ebp
  8015f8:	89 e5                	mov    %esp,%ebp
  8015fa:	56                   	push   %esi
  8015fb:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8015fc:	8b 75 18             	mov    0x18(%ebp),%esi
  8015ff:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801602:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801605:	8b 55 0c             	mov    0xc(%ebp),%edx
  801608:	8b 45 08             	mov    0x8(%ebp),%eax
  80160b:	56                   	push   %esi
  80160c:	53                   	push   %ebx
  80160d:	51                   	push   %ecx
  80160e:	52                   	push   %edx
  80160f:	50                   	push   %eax
  801610:	6a 09                	push   $0x9
  801612:	e8 20 ff ff ff       	call   801537 <syscall>
  801617:	83 c4 18             	add    $0x18,%esp
}
  80161a:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80161d:	5b                   	pop    %ebx
  80161e:	5e                   	pop    %esi
  80161f:	5d                   	pop    %ebp
  801620:	c3                   	ret    

00801621 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801621:	55                   	push   %ebp
  801622:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801624:	6a 00                	push   $0x0
  801626:	6a 00                	push   $0x0
  801628:	6a 00                	push   $0x0
  80162a:	6a 00                	push   $0x0
  80162c:	ff 75 08             	pushl  0x8(%ebp)
  80162f:	6a 0a                	push   $0xa
  801631:	e8 01 ff ff ff       	call   801537 <syscall>
  801636:	83 c4 18             	add    $0x18,%esp
}
  801639:	c9                   	leave  
  80163a:	c3                   	ret    

0080163b <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  80163b:	55                   	push   %ebp
  80163c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  80163e:	6a 00                	push   $0x0
  801640:	6a 00                	push   $0x0
  801642:	6a 00                	push   $0x0
  801644:	ff 75 0c             	pushl  0xc(%ebp)
  801647:	ff 75 08             	pushl  0x8(%ebp)
  80164a:	6a 0b                	push   $0xb
  80164c:	e8 e6 fe ff ff       	call   801537 <syscall>
  801651:	83 c4 18             	add    $0x18,%esp
}
  801654:	c9                   	leave  
  801655:	c3                   	ret    

00801656 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801656:	55                   	push   %ebp
  801657:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801659:	6a 00                	push   $0x0
  80165b:	6a 00                	push   $0x0
  80165d:	6a 00                	push   $0x0
  80165f:	6a 00                	push   $0x0
  801661:	6a 00                	push   $0x0
  801663:	6a 0c                	push   $0xc
  801665:	e8 cd fe ff ff       	call   801537 <syscall>
  80166a:	83 c4 18             	add    $0x18,%esp
}
  80166d:	c9                   	leave  
  80166e:	c3                   	ret    

0080166f <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  80166f:	55                   	push   %ebp
  801670:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801672:	6a 00                	push   $0x0
  801674:	6a 00                	push   $0x0
  801676:	6a 00                	push   $0x0
  801678:	6a 00                	push   $0x0
  80167a:	6a 00                	push   $0x0
  80167c:	6a 0d                	push   $0xd
  80167e:	e8 b4 fe ff ff       	call   801537 <syscall>
  801683:	83 c4 18             	add    $0x18,%esp
}
  801686:	c9                   	leave  
  801687:	c3                   	ret    

00801688 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801688:	55                   	push   %ebp
  801689:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  80168b:	6a 00                	push   $0x0
  80168d:	6a 00                	push   $0x0
  80168f:	6a 00                	push   $0x0
  801691:	6a 00                	push   $0x0
  801693:	6a 00                	push   $0x0
  801695:	6a 0e                	push   $0xe
  801697:	e8 9b fe ff ff       	call   801537 <syscall>
  80169c:	83 c4 18             	add    $0x18,%esp
}
  80169f:	c9                   	leave  
  8016a0:	c3                   	ret    

008016a1 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8016a1:	55                   	push   %ebp
  8016a2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  8016a4:	6a 00                	push   $0x0
  8016a6:	6a 00                	push   $0x0
  8016a8:	6a 00                	push   $0x0
  8016aa:	6a 00                	push   $0x0
  8016ac:	6a 00                	push   $0x0
  8016ae:	6a 0f                	push   $0xf
  8016b0:	e8 82 fe ff ff       	call   801537 <syscall>
  8016b5:	83 c4 18             	add    $0x18,%esp
}
  8016b8:	c9                   	leave  
  8016b9:	c3                   	ret    

008016ba <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8016ba:	55                   	push   %ebp
  8016bb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8016bd:	6a 00                	push   $0x0
  8016bf:	6a 00                	push   $0x0
  8016c1:	6a 00                	push   $0x0
  8016c3:	6a 00                	push   $0x0
  8016c5:	ff 75 08             	pushl  0x8(%ebp)
  8016c8:	6a 10                	push   $0x10
  8016ca:	e8 68 fe ff ff       	call   801537 <syscall>
  8016cf:	83 c4 18             	add    $0x18,%esp
}
  8016d2:	c9                   	leave  
  8016d3:	c3                   	ret    

008016d4 <sys_scarce_memory>:

void sys_scarce_memory()
{
  8016d4:	55                   	push   %ebp
  8016d5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8016d7:	6a 00                	push   $0x0
  8016d9:	6a 00                	push   $0x0
  8016db:	6a 00                	push   $0x0
  8016dd:	6a 00                	push   $0x0
  8016df:	6a 00                	push   $0x0
  8016e1:	6a 11                	push   $0x11
  8016e3:	e8 4f fe ff ff       	call   801537 <syscall>
  8016e8:	83 c4 18             	add    $0x18,%esp
}
  8016eb:	90                   	nop
  8016ec:	c9                   	leave  
  8016ed:	c3                   	ret    

008016ee <sys_cputc>:

void
sys_cputc(const char c)
{
  8016ee:	55                   	push   %ebp
  8016ef:	89 e5                	mov    %esp,%ebp
  8016f1:	83 ec 04             	sub    $0x4,%esp
  8016f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8016f7:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8016fa:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8016fe:	6a 00                	push   $0x0
  801700:	6a 00                	push   $0x0
  801702:	6a 00                	push   $0x0
  801704:	6a 00                	push   $0x0
  801706:	50                   	push   %eax
  801707:	6a 01                	push   $0x1
  801709:	e8 29 fe ff ff       	call   801537 <syscall>
  80170e:	83 c4 18             	add    $0x18,%esp
}
  801711:	90                   	nop
  801712:	c9                   	leave  
  801713:	c3                   	ret    

00801714 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801714:	55                   	push   %ebp
  801715:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801717:	6a 00                	push   $0x0
  801719:	6a 00                	push   $0x0
  80171b:	6a 00                	push   $0x0
  80171d:	6a 00                	push   $0x0
  80171f:	6a 00                	push   $0x0
  801721:	6a 14                	push   $0x14
  801723:	e8 0f fe ff ff       	call   801537 <syscall>
  801728:	83 c4 18             	add    $0x18,%esp
}
  80172b:	90                   	nop
  80172c:	c9                   	leave  
  80172d:	c3                   	ret    

0080172e <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  80172e:	55                   	push   %ebp
  80172f:	89 e5                	mov    %esp,%ebp
  801731:	83 ec 04             	sub    $0x4,%esp
  801734:	8b 45 10             	mov    0x10(%ebp),%eax
  801737:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  80173a:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80173d:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801741:	8b 45 08             	mov    0x8(%ebp),%eax
  801744:	6a 00                	push   $0x0
  801746:	51                   	push   %ecx
  801747:	52                   	push   %edx
  801748:	ff 75 0c             	pushl  0xc(%ebp)
  80174b:	50                   	push   %eax
  80174c:	6a 15                	push   $0x15
  80174e:	e8 e4 fd ff ff       	call   801537 <syscall>
  801753:	83 c4 18             	add    $0x18,%esp
}
  801756:	c9                   	leave  
  801757:	c3                   	ret    

00801758 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801758:	55                   	push   %ebp
  801759:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  80175b:	8b 55 10             	mov    0x10(%ebp),%edx
  80175e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801761:	6a 00                	push   $0x0
  801763:	6a 00                	push   $0x0
  801765:	52                   	push   %edx
  801766:	50                   	push   %eax
  801767:	ff 75 08             	pushl  0x8(%ebp)
  80176a:	6a 16                	push   $0x16
  80176c:	e8 c6 fd ff ff       	call   801537 <syscall>
  801771:	83 c4 18             	add    $0x18,%esp
}
  801774:	c9                   	leave  
  801775:	c3                   	ret    

00801776 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801776:	55                   	push   %ebp
  801777:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801779:	8b 55 0c             	mov    0xc(%ebp),%edx
  80177c:	8b 45 08             	mov    0x8(%ebp),%eax
  80177f:	6a 00                	push   $0x0
  801781:	6a 00                	push   $0x0
  801783:	6a 00                	push   $0x0
  801785:	52                   	push   %edx
  801786:	50                   	push   %eax
  801787:	6a 17                	push   $0x17
  801789:	e8 a9 fd ff ff       	call   801537 <syscall>
  80178e:	83 c4 18             	add    $0x18,%esp
}
  801791:	c9                   	leave  
  801792:	c3                   	ret    

00801793 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801793:	55                   	push   %ebp
  801794:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801796:	8b 55 0c             	mov    0xc(%ebp),%edx
  801799:	8b 45 08             	mov    0x8(%ebp),%eax
  80179c:	6a 00                	push   $0x0
  80179e:	6a 00                	push   $0x0
  8017a0:	6a 00                	push   $0x0
  8017a2:	52                   	push   %edx
  8017a3:	50                   	push   %eax
  8017a4:	6a 18                	push   $0x18
  8017a6:	e8 8c fd ff ff       	call   801537 <syscall>
  8017ab:	83 c4 18             	add    $0x18,%esp
}
  8017ae:	c9                   	leave  
  8017af:	c3                   	ret    

008017b0 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8017b0:	55                   	push   %ebp
  8017b1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8017b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8017b6:	6a 00                	push   $0x0
  8017b8:	ff 75 14             	pushl  0x14(%ebp)
  8017bb:	ff 75 10             	pushl  0x10(%ebp)
  8017be:	ff 75 0c             	pushl  0xc(%ebp)
  8017c1:	50                   	push   %eax
  8017c2:	6a 19                	push   $0x19
  8017c4:	e8 6e fd ff ff       	call   801537 <syscall>
  8017c9:	83 c4 18             	add    $0x18,%esp
}
  8017cc:	c9                   	leave  
  8017cd:	c3                   	ret    

008017ce <sys_run_env>:

void sys_run_env(int32 envId)
{
  8017ce:	55                   	push   %ebp
  8017cf:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8017d1:	8b 45 08             	mov    0x8(%ebp),%eax
  8017d4:	6a 00                	push   $0x0
  8017d6:	6a 00                	push   $0x0
  8017d8:	6a 00                	push   $0x0
  8017da:	6a 00                	push   $0x0
  8017dc:	50                   	push   %eax
  8017dd:	6a 1a                	push   $0x1a
  8017df:	e8 53 fd ff ff       	call   801537 <syscall>
  8017e4:	83 c4 18             	add    $0x18,%esp
}
  8017e7:	90                   	nop
  8017e8:	c9                   	leave  
  8017e9:	c3                   	ret    

008017ea <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8017ea:	55                   	push   %ebp
  8017eb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8017ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8017f0:	6a 00                	push   $0x0
  8017f2:	6a 00                	push   $0x0
  8017f4:	6a 00                	push   $0x0
  8017f6:	6a 00                	push   $0x0
  8017f8:	50                   	push   %eax
  8017f9:	6a 1b                	push   $0x1b
  8017fb:	e8 37 fd ff ff       	call   801537 <syscall>
  801800:	83 c4 18             	add    $0x18,%esp
}
  801803:	c9                   	leave  
  801804:	c3                   	ret    

00801805 <sys_getenvid>:

int32 sys_getenvid(void)
{
  801805:	55                   	push   %ebp
  801806:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  801808:	6a 00                	push   $0x0
  80180a:	6a 00                	push   $0x0
  80180c:	6a 00                	push   $0x0
  80180e:	6a 00                	push   $0x0
  801810:	6a 00                	push   $0x0
  801812:	6a 05                	push   $0x5
  801814:	e8 1e fd ff ff       	call   801537 <syscall>
  801819:	83 c4 18             	add    $0x18,%esp
}
  80181c:	c9                   	leave  
  80181d:	c3                   	ret    

0080181e <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  80181e:	55                   	push   %ebp
  80181f:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801821:	6a 00                	push   $0x0
  801823:	6a 00                	push   $0x0
  801825:	6a 00                	push   $0x0
  801827:	6a 00                	push   $0x0
  801829:	6a 00                	push   $0x0
  80182b:	6a 06                	push   $0x6
  80182d:	e8 05 fd ff ff       	call   801537 <syscall>
  801832:	83 c4 18             	add    $0x18,%esp
}
  801835:	c9                   	leave  
  801836:	c3                   	ret    

00801837 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801837:	55                   	push   %ebp
  801838:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  80183a:	6a 00                	push   $0x0
  80183c:	6a 00                	push   $0x0
  80183e:	6a 00                	push   $0x0
  801840:	6a 00                	push   $0x0
  801842:	6a 00                	push   $0x0
  801844:	6a 07                	push   $0x7
  801846:	e8 ec fc ff ff       	call   801537 <syscall>
  80184b:	83 c4 18             	add    $0x18,%esp
}
  80184e:	c9                   	leave  
  80184f:	c3                   	ret    

00801850 <sys_exit_env>:


void sys_exit_env(void)
{
  801850:	55                   	push   %ebp
  801851:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801853:	6a 00                	push   $0x0
  801855:	6a 00                	push   $0x0
  801857:	6a 00                	push   $0x0
  801859:	6a 00                	push   $0x0
  80185b:	6a 00                	push   $0x0
  80185d:	6a 1c                	push   $0x1c
  80185f:	e8 d3 fc ff ff       	call   801537 <syscall>
  801864:	83 c4 18             	add    $0x18,%esp
}
  801867:	90                   	nop
  801868:	c9                   	leave  
  801869:	c3                   	ret    

0080186a <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  80186a:	55                   	push   %ebp
  80186b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  80186d:	6a 00                	push   $0x0
  80186f:	6a 00                	push   $0x0
  801871:	ff 75 10             	pushl  0x10(%ebp)
  801874:	ff 75 0c             	pushl  0xc(%ebp)
  801877:	ff 75 08             	pushl  0x8(%ebp)
  80187a:	6a 13                	push   $0x13
  80187c:	e8 b6 fc ff ff       	call   801537 <syscall>
  801881:	83 c4 18             	add    $0x18,%esp
	return ;
  801884:	90                   	nop
}
  801885:	c9                   	leave  
  801886:	c3                   	ret    

00801887 <sys_rcr2>:
uint32 sys_rcr2()
{
  801887:	55                   	push   %ebp
  801888:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  80188a:	6a 00                	push   $0x0
  80188c:	6a 00                	push   $0x0
  80188e:	6a 00                	push   $0x0
  801890:	6a 00                	push   $0x0
  801892:	6a 00                	push   $0x0
  801894:	6a 1e                	push   $0x1e
  801896:	e8 9c fc ff ff       	call   801537 <syscall>
  80189b:	83 c4 18             	add    $0x18,%esp
}
  80189e:	c9                   	leave  
  80189f:	c3                   	ret    

008018a0 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8018a0:	55                   	push   %ebp
  8018a1:	89 e5                	mov    %esp,%ebp
  8018a3:	83 ec 04             	sub    $0x4,%esp
  8018a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8018a9:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8018ac:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8018b0:	6a 00                	push   $0x0
  8018b2:	6a 00                	push   $0x0
  8018b4:	6a 00                	push   $0x0
  8018b6:	6a 00                	push   $0x0
  8018b8:	50                   	push   %eax
  8018b9:	6a 1f                	push   $0x1f
  8018bb:	e8 77 fc ff ff       	call   801537 <syscall>
  8018c0:	83 c4 18             	add    $0x18,%esp
	return ;
  8018c3:	90                   	nop
}
  8018c4:	c9                   	leave  
  8018c5:	c3                   	ret    

008018c6 <rsttst>:
void rsttst()
{
  8018c6:	55                   	push   %ebp
  8018c7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8018c9:	6a 00                	push   $0x0
  8018cb:	6a 00                	push   $0x0
  8018cd:	6a 00                	push   $0x0
  8018cf:	6a 00                	push   $0x0
  8018d1:	6a 00                	push   $0x0
  8018d3:	6a 21                	push   $0x21
  8018d5:	e8 5d fc ff ff       	call   801537 <syscall>
  8018da:	83 c4 18             	add    $0x18,%esp
	return ;
  8018dd:	90                   	nop
}
  8018de:	c9                   	leave  
  8018df:	c3                   	ret    

008018e0 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8018e0:	55                   	push   %ebp
  8018e1:	89 e5                	mov    %esp,%ebp
  8018e3:	83 ec 04             	sub    $0x4,%esp
  8018e6:	8b 45 14             	mov    0x14(%ebp),%eax
  8018e9:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8018ec:	8b 55 18             	mov    0x18(%ebp),%edx
  8018ef:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8018f3:	52                   	push   %edx
  8018f4:	50                   	push   %eax
  8018f5:	ff 75 10             	pushl  0x10(%ebp)
  8018f8:	ff 75 0c             	pushl  0xc(%ebp)
  8018fb:	ff 75 08             	pushl  0x8(%ebp)
  8018fe:	6a 20                	push   $0x20
  801900:	e8 32 fc ff ff       	call   801537 <syscall>
  801905:	83 c4 18             	add    $0x18,%esp
	return ;
  801908:	90                   	nop
}
  801909:	c9                   	leave  
  80190a:	c3                   	ret    

0080190b <chktst>:
void chktst(uint32 n)
{
  80190b:	55                   	push   %ebp
  80190c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  80190e:	6a 00                	push   $0x0
  801910:	6a 00                	push   $0x0
  801912:	6a 00                	push   $0x0
  801914:	6a 00                	push   $0x0
  801916:	ff 75 08             	pushl  0x8(%ebp)
  801919:	6a 22                	push   $0x22
  80191b:	e8 17 fc ff ff       	call   801537 <syscall>
  801920:	83 c4 18             	add    $0x18,%esp
	return ;
  801923:	90                   	nop
}
  801924:	c9                   	leave  
  801925:	c3                   	ret    

00801926 <inctst>:

void inctst()
{
  801926:	55                   	push   %ebp
  801927:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801929:	6a 00                	push   $0x0
  80192b:	6a 00                	push   $0x0
  80192d:	6a 00                	push   $0x0
  80192f:	6a 00                	push   $0x0
  801931:	6a 00                	push   $0x0
  801933:	6a 23                	push   $0x23
  801935:	e8 fd fb ff ff       	call   801537 <syscall>
  80193a:	83 c4 18             	add    $0x18,%esp
	return ;
  80193d:	90                   	nop
}
  80193e:	c9                   	leave  
  80193f:	c3                   	ret    

00801940 <gettst>:
uint32 gettst()
{
  801940:	55                   	push   %ebp
  801941:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801943:	6a 00                	push   $0x0
  801945:	6a 00                	push   $0x0
  801947:	6a 00                	push   $0x0
  801949:	6a 00                	push   $0x0
  80194b:	6a 00                	push   $0x0
  80194d:	6a 24                	push   $0x24
  80194f:	e8 e3 fb ff ff       	call   801537 <syscall>
  801954:	83 c4 18             	add    $0x18,%esp
}
  801957:	c9                   	leave  
  801958:	c3                   	ret    

00801959 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801959:	55                   	push   %ebp
  80195a:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  80195c:	6a 00                	push   $0x0
  80195e:	6a 00                	push   $0x0
  801960:	6a 00                	push   $0x0
  801962:	6a 00                	push   $0x0
  801964:	6a 00                	push   $0x0
  801966:	6a 25                	push   $0x25
  801968:	e8 ca fb ff ff       	call   801537 <syscall>
  80196d:	83 c4 18             	add    $0x18,%esp
  801970:	a3 48 30 80 00       	mov    %eax,0x803048
	return uheapPlaceStrategy ;
  801975:	a1 48 30 80 00       	mov    0x803048,%eax
}
  80197a:	c9                   	leave  
  80197b:	c3                   	ret    

0080197c <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  80197c:	55                   	push   %ebp
  80197d:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  80197f:	8b 45 08             	mov    0x8(%ebp),%eax
  801982:	a3 48 30 80 00       	mov    %eax,0x803048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  801987:	6a 00                	push   $0x0
  801989:	6a 00                	push   $0x0
  80198b:	6a 00                	push   $0x0
  80198d:	6a 00                	push   $0x0
  80198f:	ff 75 08             	pushl  0x8(%ebp)
  801992:	6a 26                	push   $0x26
  801994:	e8 9e fb ff ff       	call   801537 <syscall>
  801999:	83 c4 18             	add    $0x18,%esp
	return ;
  80199c:	90                   	nop
}
  80199d:	c9                   	leave  
  80199e:	c3                   	ret    

0080199f <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  80199f:	55                   	push   %ebp
  8019a0:	89 e5                	mov    %esp,%ebp
  8019a2:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8019a3:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8019a6:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8019a9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8019ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8019af:	6a 00                	push   $0x0
  8019b1:	53                   	push   %ebx
  8019b2:	51                   	push   %ecx
  8019b3:	52                   	push   %edx
  8019b4:	50                   	push   %eax
  8019b5:	6a 27                	push   $0x27
  8019b7:	e8 7b fb ff ff       	call   801537 <syscall>
  8019bc:	83 c4 18             	add    $0x18,%esp
}
  8019bf:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8019c2:	c9                   	leave  
  8019c3:	c3                   	ret    

008019c4 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8019c4:	55                   	push   %ebp
  8019c5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8019c7:	8b 55 0c             	mov    0xc(%ebp),%edx
  8019ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8019cd:	6a 00                	push   $0x0
  8019cf:	6a 00                	push   $0x0
  8019d1:	6a 00                	push   $0x0
  8019d3:	52                   	push   %edx
  8019d4:	50                   	push   %eax
  8019d5:	6a 28                	push   $0x28
  8019d7:	e8 5b fb ff ff       	call   801537 <syscall>
  8019dc:	83 c4 18             	add    $0x18,%esp
}
  8019df:	c9                   	leave  
  8019e0:	c3                   	ret    

008019e1 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8019e1:	55                   	push   %ebp
  8019e2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8019e4:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8019e7:	8b 55 0c             	mov    0xc(%ebp),%edx
  8019ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8019ed:	6a 00                	push   $0x0
  8019ef:	51                   	push   %ecx
  8019f0:	ff 75 10             	pushl  0x10(%ebp)
  8019f3:	52                   	push   %edx
  8019f4:	50                   	push   %eax
  8019f5:	6a 29                	push   $0x29
  8019f7:	e8 3b fb ff ff       	call   801537 <syscall>
  8019fc:	83 c4 18             	add    $0x18,%esp
}
  8019ff:	c9                   	leave  
  801a00:	c3                   	ret    

00801a01 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801a01:	55                   	push   %ebp
  801a02:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801a04:	6a 00                	push   $0x0
  801a06:	6a 00                	push   $0x0
  801a08:	ff 75 10             	pushl  0x10(%ebp)
  801a0b:	ff 75 0c             	pushl  0xc(%ebp)
  801a0e:	ff 75 08             	pushl  0x8(%ebp)
  801a11:	6a 12                	push   $0x12
  801a13:	e8 1f fb ff ff       	call   801537 <syscall>
  801a18:	83 c4 18             	add    $0x18,%esp
	return ;
  801a1b:	90                   	nop
}
  801a1c:	c9                   	leave  
  801a1d:	c3                   	ret    

00801a1e <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801a1e:	55                   	push   %ebp
  801a1f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801a21:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a24:	8b 45 08             	mov    0x8(%ebp),%eax
  801a27:	6a 00                	push   $0x0
  801a29:	6a 00                	push   $0x0
  801a2b:	6a 00                	push   $0x0
  801a2d:	52                   	push   %edx
  801a2e:	50                   	push   %eax
  801a2f:	6a 2a                	push   $0x2a
  801a31:	e8 01 fb ff ff       	call   801537 <syscall>
  801a36:	83 c4 18             	add    $0x18,%esp
	return;
  801a39:	90                   	nop
}
  801a3a:	c9                   	leave  
  801a3b:	c3                   	ret    

00801a3c <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801a3c:	55                   	push   %ebp
  801a3d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801a3f:	6a 00                	push   $0x0
  801a41:	6a 00                	push   $0x0
  801a43:	6a 00                	push   $0x0
  801a45:	6a 00                	push   $0x0
  801a47:	6a 00                	push   $0x0
  801a49:	6a 2b                	push   $0x2b
  801a4b:	e8 e7 fa ff ff       	call   801537 <syscall>
  801a50:	83 c4 18             	add    $0x18,%esp
}
  801a53:	c9                   	leave  
  801a54:	c3                   	ret    

00801a55 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801a55:	55                   	push   %ebp
  801a56:	89 e5                	mov    %esp,%ebp
  801a58:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801a5b:	83 ec 04             	sub    $0x4,%esp
  801a5e:	68 7b 25 80 00       	push   $0x80257b
  801a63:	68 0a 01 00 00       	push   $0x10a
  801a68:	68 8b 25 80 00       	push   $0x80258b
  801a6d:	e8 7a 00 00 00       	call   801aec <_panic>

00801a72 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801a72:	55                   	push   %ebp
  801a73:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801a75:	6a 00                	push   $0x0
  801a77:	6a 00                	push   $0x0
  801a79:	6a 00                	push   $0x0
  801a7b:	ff 75 0c             	pushl  0xc(%ebp)
  801a7e:	ff 75 08             	pushl  0x8(%ebp)
  801a81:	6a 33                	push   $0x33
  801a83:	e8 af fa ff ff       	call   801537 <syscall>
  801a88:	83 c4 18             	add    $0x18,%esp
	return;
  801a8b:	90                   	nop
}
  801a8c:	c9                   	leave  
  801a8d:	c3                   	ret    

00801a8e <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801a8e:	55                   	push   %ebp
  801a8f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801a91:	6a 00                	push   $0x0
  801a93:	6a 00                	push   $0x0
  801a95:	6a 00                	push   $0x0
  801a97:	ff 75 0c             	pushl  0xc(%ebp)
  801a9a:	ff 75 08             	pushl  0x8(%ebp)
  801a9d:	6a 34                	push   $0x34
  801a9f:	e8 93 fa ff ff       	call   801537 <syscall>
  801aa4:	83 c4 18             	add    $0x18,%esp
	return ;
  801aa7:	90                   	nop
}
  801aa8:	c9                   	leave  
  801aa9:	c3                   	ret    

00801aaa <cputchar>:
#include <inc/lib.h>


void
cputchar(int ch)
{
  801aaa:	55                   	push   %ebp
  801aab:	89 e5                	mov    %esp,%ebp
  801aad:	83 ec 18             	sub    $0x18,%esp
	char c = ch;
  801ab0:	8b 45 08             	mov    0x8(%ebp),%eax
  801ab3:	88 45 f7             	mov    %al,-0x9(%ebp)

	// Unlike standard Unix's putchar,
	// the cputchar function _always_ outputs to the system console.
	//sys_cputs(&c, 1);

	sys_cputc(c);
  801ab6:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  801aba:	83 ec 0c             	sub    $0xc,%esp
  801abd:	50                   	push   %eax
  801abe:	e8 2b fc ff ff       	call   8016ee <sys_cputc>
  801ac3:	83 c4 10             	add    $0x10,%esp
}
  801ac6:	90                   	nop
  801ac7:	c9                   	leave  
  801ac8:	c3                   	ret    

00801ac9 <getchar>:


int
getchar(void)
{
  801ac9:	55                   	push   %ebp
  801aca:	89 e5                	mov    %esp,%ebp
  801acc:	83 ec 18             	sub    $0x18,%esp
	int c;
	while ((c = sys_cgetc()) == 0);
  801acf:	e8 b9 fa ff ff       	call   80158d <sys_cgetc>
  801ad4:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801ad7:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801adb:	74 f2                	je     801acf <getchar+0x6>
	return c;
  801add:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801ae0:	c9                   	leave  
  801ae1:	c3                   	ret    

00801ae2 <iscons>:

int iscons(int fdnum)
{
  801ae2:	55                   	push   %ebp
  801ae3:	89 e5                	mov    %esp,%ebp
	// used by readline
	return 1;
  801ae5:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801aea:	5d                   	pop    %ebp
  801aeb:	c3                   	ret    

00801aec <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  801aec:	55                   	push   %ebp
  801aed:	89 e5                	mov    %esp,%ebp
  801aef:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  801af2:	8d 45 10             	lea    0x10(%ebp),%eax
  801af5:	83 c0 04             	add    $0x4,%eax
  801af8:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  801afb:	a1 2c 31 80 00       	mov    0x80312c,%eax
  801b00:	85 c0                	test   %eax,%eax
  801b02:	74 16                	je     801b1a <_panic+0x2e>
		cprintf("%s: ", argv0);
  801b04:	a1 2c 31 80 00       	mov    0x80312c,%eax
  801b09:	83 ec 08             	sub    $0x8,%esp
  801b0c:	50                   	push   %eax
  801b0d:	68 9c 25 80 00       	push   $0x80259c
  801b12:	e8 33 e9 ff ff       	call   80044a <cprintf>
  801b17:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  801b1a:	a1 04 30 80 00       	mov    0x803004,%eax
  801b1f:	83 ec 0c             	sub    $0xc,%esp
  801b22:	ff 75 0c             	pushl  0xc(%ebp)
  801b25:	ff 75 08             	pushl  0x8(%ebp)
  801b28:	50                   	push   %eax
  801b29:	68 a4 25 80 00       	push   $0x8025a4
  801b2e:	6a 74                	push   $0x74
  801b30:	e8 42 e9 ff ff       	call   800477 <cprintf_colored>
  801b35:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  801b38:	8b 45 10             	mov    0x10(%ebp),%eax
  801b3b:	83 ec 08             	sub    $0x8,%esp
  801b3e:	ff 75 f4             	pushl  -0xc(%ebp)
  801b41:	50                   	push   %eax
  801b42:	e8 94 e8 ff ff       	call   8003db <vcprintf>
  801b47:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  801b4a:	83 ec 08             	sub    $0x8,%esp
  801b4d:	6a 00                	push   $0x0
  801b4f:	68 cc 25 80 00       	push   $0x8025cc
  801b54:	e8 82 e8 ff ff       	call   8003db <vcprintf>
  801b59:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  801b5c:	e8 fb e7 ff ff       	call   80035c <exit>

	// should not return here
	while (1) ;
  801b61:	eb fe                	jmp    801b61 <_panic+0x75>

00801b63 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  801b63:	55                   	push   %ebp
  801b64:	89 e5                	mov    %esp,%ebp
  801b66:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  801b69:	a1 20 30 80 00       	mov    0x803020,%eax
  801b6e:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801b74:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b77:	39 c2                	cmp    %eax,%edx
  801b79:	74 14                	je     801b8f <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  801b7b:	83 ec 04             	sub    $0x4,%esp
  801b7e:	68 d0 25 80 00       	push   $0x8025d0
  801b83:	6a 26                	push   $0x26
  801b85:	68 1c 26 80 00       	push   $0x80261c
  801b8a:	e8 5d ff ff ff       	call   801aec <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  801b8f:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  801b96:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801b9d:	e9 c5 00 00 00       	jmp    801c67 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  801ba2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ba5:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801bac:	8b 45 08             	mov    0x8(%ebp),%eax
  801baf:	01 d0                	add    %edx,%eax
  801bb1:	8b 00                	mov    (%eax),%eax
  801bb3:	85 c0                	test   %eax,%eax
  801bb5:	75 08                	jne    801bbf <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  801bb7:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  801bba:	e9 a5 00 00 00       	jmp    801c64 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  801bbf:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801bc6:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  801bcd:	eb 69                	jmp    801c38 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  801bcf:	a1 20 30 80 00       	mov    0x803020,%eax
  801bd4:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801bda:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801bdd:	89 d0                	mov    %edx,%eax
  801bdf:	01 c0                	add    %eax,%eax
  801be1:	01 d0                	add    %edx,%eax
  801be3:	c1 e0 03             	shl    $0x3,%eax
  801be6:	01 c8                	add    %ecx,%eax
  801be8:	8a 40 04             	mov    0x4(%eax),%al
  801beb:	84 c0                	test   %al,%al
  801bed:	75 46                	jne    801c35 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801bef:	a1 20 30 80 00       	mov    0x803020,%eax
  801bf4:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801bfa:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801bfd:	89 d0                	mov    %edx,%eax
  801bff:	01 c0                	add    %eax,%eax
  801c01:	01 d0                	add    %edx,%eax
  801c03:	c1 e0 03             	shl    $0x3,%eax
  801c06:	01 c8                	add    %ecx,%eax
  801c08:	8b 00                	mov    (%eax),%eax
  801c0a:	89 45 dc             	mov    %eax,-0x24(%ebp)
  801c0d:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801c10:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801c15:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  801c17:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c1a:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  801c21:	8b 45 08             	mov    0x8(%ebp),%eax
  801c24:	01 c8                	add    %ecx,%eax
  801c26:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801c28:	39 c2                	cmp    %eax,%edx
  801c2a:	75 09                	jne    801c35 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  801c2c:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  801c33:	eb 15                	jmp    801c4a <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801c35:	ff 45 e8             	incl   -0x18(%ebp)
  801c38:	a1 20 30 80 00       	mov    0x803020,%eax
  801c3d:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801c43:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801c46:	39 c2                	cmp    %eax,%edx
  801c48:	77 85                	ja     801bcf <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  801c4a:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801c4e:	75 14                	jne    801c64 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  801c50:	83 ec 04             	sub    $0x4,%esp
  801c53:	68 28 26 80 00       	push   $0x802628
  801c58:	6a 3a                	push   $0x3a
  801c5a:	68 1c 26 80 00       	push   $0x80261c
  801c5f:	e8 88 fe ff ff       	call   801aec <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  801c64:	ff 45 f0             	incl   -0x10(%ebp)
  801c67:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c6a:	3b 45 0c             	cmp    0xc(%ebp),%eax
  801c6d:	0f 8c 2f ff ff ff    	jl     801ba2 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  801c73:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801c7a:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  801c81:	eb 26                	jmp    801ca9 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  801c83:	a1 20 30 80 00       	mov    0x803020,%eax
  801c88:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801c8e:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801c91:	89 d0                	mov    %edx,%eax
  801c93:	01 c0                	add    %eax,%eax
  801c95:	01 d0                	add    %edx,%eax
  801c97:	c1 e0 03             	shl    $0x3,%eax
  801c9a:	01 c8                	add    %ecx,%eax
  801c9c:	8a 40 04             	mov    0x4(%eax),%al
  801c9f:	3c 01                	cmp    $0x1,%al
  801ca1:	75 03                	jne    801ca6 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  801ca3:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801ca6:	ff 45 e0             	incl   -0x20(%ebp)
  801ca9:	a1 20 30 80 00       	mov    0x803020,%eax
  801cae:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801cb4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801cb7:	39 c2                	cmp    %eax,%edx
  801cb9:	77 c8                	ja     801c83 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  801cbb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801cbe:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  801cc1:	74 14                	je     801cd7 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  801cc3:	83 ec 04             	sub    $0x4,%esp
  801cc6:	68 7c 26 80 00       	push   $0x80267c
  801ccb:	6a 44                	push   $0x44
  801ccd:	68 1c 26 80 00       	push   $0x80261c
  801cd2:	e8 15 fe ff ff       	call   801aec <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  801cd7:	90                   	nop
  801cd8:	c9                   	leave  
  801cd9:	c3                   	ret    
  801cda:	66 90                	xchg   %ax,%ax

00801cdc <__udivdi3>:
  801cdc:	55                   	push   %ebp
  801cdd:	57                   	push   %edi
  801cde:	56                   	push   %esi
  801cdf:	53                   	push   %ebx
  801ce0:	83 ec 1c             	sub    $0x1c,%esp
  801ce3:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801ce7:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801ceb:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801cef:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801cf3:	89 ca                	mov    %ecx,%edx
  801cf5:	89 f8                	mov    %edi,%eax
  801cf7:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801cfb:	85 f6                	test   %esi,%esi
  801cfd:	75 2d                	jne    801d2c <__udivdi3+0x50>
  801cff:	39 cf                	cmp    %ecx,%edi
  801d01:	77 65                	ja     801d68 <__udivdi3+0x8c>
  801d03:	89 fd                	mov    %edi,%ebp
  801d05:	85 ff                	test   %edi,%edi
  801d07:	75 0b                	jne    801d14 <__udivdi3+0x38>
  801d09:	b8 01 00 00 00       	mov    $0x1,%eax
  801d0e:	31 d2                	xor    %edx,%edx
  801d10:	f7 f7                	div    %edi
  801d12:	89 c5                	mov    %eax,%ebp
  801d14:	31 d2                	xor    %edx,%edx
  801d16:	89 c8                	mov    %ecx,%eax
  801d18:	f7 f5                	div    %ebp
  801d1a:	89 c1                	mov    %eax,%ecx
  801d1c:	89 d8                	mov    %ebx,%eax
  801d1e:	f7 f5                	div    %ebp
  801d20:	89 cf                	mov    %ecx,%edi
  801d22:	89 fa                	mov    %edi,%edx
  801d24:	83 c4 1c             	add    $0x1c,%esp
  801d27:	5b                   	pop    %ebx
  801d28:	5e                   	pop    %esi
  801d29:	5f                   	pop    %edi
  801d2a:	5d                   	pop    %ebp
  801d2b:	c3                   	ret    
  801d2c:	39 ce                	cmp    %ecx,%esi
  801d2e:	77 28                	ja     801d58 <__udivdi3+0x7c>
  801d30:	0f bd fe             	bsr    %esi,%edi
  801d33:	83 f7 1f             	xor    $0x1f,%edi
  801d36:	75 40                	jne    801d78 <__udivdi3+0x9c>
  801d38:	39 ce                	cmp    %ecx,%esi
  801d3a:	72 0a                	jb     801d46 <__udivdi3+0x6a>
  801d3c:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801d40:	0f 87 9e 00 00 00    	ja     801de4 <__udivdi3+0x108>
  801d46:	b8 01 00 00 00       	mov    $0x1,%eax
  801d4b:	89 fa                	mov    %edi,%edx
  801d4d:	83 c4 1c             	add    $0x1c,%esp
  801d50:	5b                   	pop    %ebx
  801d51:	5e                   	pop    %esi
  801d52:	5f                   	pop    %edi
  801d53:	5d                   	pop    %ebp
  801d54:	c3                   	ret    
  801d55:	8d 76 00             	lea    0x0(%esi),%esi
  801d58:	31 ff                	xor    %edi,%edi
  801d5a:	31 c0                	xor    %eax,%eax
  801d5c:	89 fa                	mov    %edi,%edx
  801d5e:	83 c4 1c             	add    $0x1c,%esp
  801d61:	5b                   	pop    %ebx
  801d62:	5e                   	pop    %esi
  801d63:	5f                   	pop    %edi
  801d64:	5d                   	pop    %ebp
  801d65:	c3                   	ret    
  801d66:	66 90                	xchg   %ax,%ax
  801d68:	89 d8                	mov    %ebx,%eax
  801d6a:	f7 f7                	div    %edi
  801d6c:	31 ff                	xor    %edi,%edi
  801d6e:	89 fa                	mov    %edi,%edx
  801d70:	83 c4 1c             	add    $0x1c,%esp
  801d73:	5b                   	pop    %ebx
  801d74:	5e                   	pop    %esi
  801d75:	5f                   	pop    %edi
  801d76:	5d                   	pop    %ebp
  801d77:	c3                   	ret    
  801d78:	bd 20 00 00 00       	mov    $0x20,%ebp
  801d7d:	89 eb                	mov    %ebp,%ebx
  801d7f:	29 fb                	sub    %edi,%ebx
  801d81:	89 f9                	mov    %edi,%ecx
  801d83:	d3 e6                	shl    %cl,%esi
  801d85:	89 c5                	mov    %eax,%ebp
  801d87:	88 d9                	mov    %bl,%cl
  801d89:	d3 ed                	shr    %cl,%ebp
  801d8b:	89 e9                	mov    %ebp,%ecx
  801d8d:	09 f1                	or     %esi,%ecx
  801d8f:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801d93:	89 f9                	mov    %edi,%ecx
  801d95:	d3 e0                	shl    %cl,%eax
  801d97:	89 c5                	mov    %eax,%ebp
  801d99:	89 d6                	mov    %edx,%esi
  801d9b:	88 d9                	mov    %bl,%cl
  801d9d:	d3 ee                	shr    %cl,%esi
  801d9f:	89 f9                	mov    %edi,%ecx
  801da1:	d3 e2                	shl    %cl,%edx
  801da3:	8b 44 24 08          	mov    0x8(%esp),%eax
  801da7:	88 d9                	mov    %bl,%cl
  801da9:	d3 e8                	shr    %cl,%eax
  801dab:	09 c2                	or     %eax,%edx
  801dad:	89 d0                	mov    %edx,%eax
  801daf:	89 f2                	mov    %esi,%edx
  801db1:	f7 74 24 0c          	divl   0xc(%esp)
  801db5:	89 d6                	mov    %edx,%esi
  801db7:	89 c3                	mov    %eax,%ebx
  801db9:	f7 e5                	mul    %ebp
  801dbb:	39 d6                	cmp    %edx,%esi
  801dbd:	72 19                	jb     801dd8 <__udivdi3+0xfc>
  801dbf:	74 0b                	je     801dcc <__udivdi3+0xf0>
  801dc1:	89 d8                	mov    %ebx,%eax
  801dc3:	31 ff                	xor    %edi,%edi
  801dc5:	e9 58 ff ff ff       	jmp    801d22 <__udivdi3+0x46>
  801dca:	66 90                	xchg   %ax,%ax
  801dcc:	8b 54 24 08          	mov    0x8(%esp),%edx
  801dd0:	89 f9                	mov    %edi,%ecx
  801dd2:	d3 e2                	shl    %cl,%edx
  801dd4:	39 c2                	cmp    %eax,%edx
  801dd6:	73 e9                	jae    801dc1 <__udivdi3+0xe5>
  801dd8:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801ddb:	31 ff                	xor    %edi,%edi
  801ddd:	e9 40 ff ff ff       	jmp    801d22 <__udivdi3+0x46>
  801de2:	66 90                	xchg   %ax,%ax
  801de4:	31 c0                	xor    %eax,%eax
  801de6:	e9 37 ff ff ff       	jmp    801d22 <__udivdi3+0x46>
  801deb:	90                   	nop

00801dec <__umoddi3>:
  801dec:	55                   	push   %ebp
  801ded:	57                   	push   %edi
  801dee:	56                   	push   %esi
  801def:	53                   	push   %ebx
  801df0:	83 ec 1c             	sub    $0x1c,%esp
  801df3:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801df7:	8b 74 24 34          	mov    0x34(%esp),%esi
  801dfb:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801dff:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801e03:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801e07:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801e0b:	89 f3                	mov    %esi,%ebx
  801e0d:	89 fa                	mov    %edi,%edx
  801e0f:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801e13:	89 34 24             	mov    %esi,(%esp)
  801e16:	85 c0                	test   %eax,%eax
  801e18:	75 1a                	jne    801e34 <__umoddi3+0x48>
  801e1a:	39 f7                	cmp    %esi,%edi
  801e1c:	0f 86 a2 00 00 00    	jbe    801ec4 <__umoddi3+0xd8>
  801e22:	89 c8                	mov    %ecx,%eax
  801e24:	89 f2                	mov    %esi,%edx
  801e26:	f7 f7                	div    %edi
  801e28:	89 d0                	mov    %edx,%eax
  801e2a:	31 d2                	xor    %edx,%edx
  801e2c:	83 c4 1c             	add    $0x1c,%esp
  801e2f:	5b                   	pop    %ebx
  801e30:	5e                   	pop    %esi
  801e31:	5f                   	pop    %edi
  801e32:	5d                   	pop    %ebp
  801e33:	c3                   	ret    
  801e34:	39 f0                	cmp    %esi,%eax
  801e36:	0f 87 ac 00 00 00    	ja     801ee8 <__umoddi3+0xfc>
  801e3c:	0f bd e8             	bsr    %eax,%ebp
  801e3f:	83 f5 1f             	xor    $0x1f,%ebp
  801e42:	0f 84 ac 00 00 00    	je     801ef4 <__umoddi3+0x108>
  801e48:	bf 20 00 00 00       	mov    $0x20,%edi
  801e4d:	29 ef                	sub    %ebp,%edi
  801e4f:	89 fe                	mov    %edi,%esi
  801e51:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801e55:	89 e9                	mov    %ebp,%ecx
  801e57:	d3 e0                	shl    %cl,%eax
  801e59:	89 d7                	mov    %edx,%edi
  801e5b:	89 f1                	mov    %esi,%ecx
  801e5d:	d3 ef                	shr    %cl,%edi
  801e5f:	09 c7                	or     %eax,%edi
  801e61:	89 e9                	mov    %ebp,%ecx
  801e63:	d3 e2                	shl    %cl,%edx
  801e65:	89 14 24             	mov    %edx,(%esp)
  801e68:	89 d8                	mov    %ebx,%eax
  801e6a:	d3 e0                	shl    %cl,%eax
  801e6c:	89 c2                	mov    %eax,%edx
  801e6e:	8b 44 24 08          	mov    0x8(%esp),%eax
  801e72:	d3 e0                	shl    %cl,%eax
  801e74:	89 44 24 04          	mov    %eax,0x4(%esp)
  801e78:	8b 44 24 08          	mov    0x8(%esp),%eax
  801e7c:	89 f1                	mov    %esi,%ecx
  801e7e:	d3 e8                	shr    %cl,%eax
  801e80:	09 d0                	or     %edx,%eax
  801e82:	d3 eb                	shr    %cl,%ebx
  801e84:	89 da                	mov    %ebx,%edx
  801e86:	f7 f7                	div    %edi
  801e88:	89 d3                	mov    %edx,%ebx
  801e8a:	f7 24 24             	mull   (%esp)
  801e8d:	89 c6                	mov    %eax,%esi
  801e8f:	89 d1                	mov    %edx,%ecx
  801e91:	39 d3                	cmp    %edx,%ebx
  801e93:	0f 82 87 00 00 00    	jb     801f20 <__umoddi3+0x134>
  801e99:	0f 84 91 00 00 00    	je     801f30 <__umoddi3+0x144>
  801e9f:	8b 54 24 04          	mov    0x4(%esp),%edx
  801ea3:	29 f2                	sub    %esi,%edx
  801ea5:	19 cb                	sbb    %ecx,%ebx
  801ea7:	89 d8                	mov    %ebx,%eax
  801ea9:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801ead:	d3 e0                	shl    %cl,%eax
  801eaf:	89 e9                	mov    %ebp,%ecx
  801eb1:	d3 ea                	shr    %cl,%edx
  801eb3:	09 d0                	or     %edx,%eax
  801eb5:	89 e9                	mov    %ebp,%ecx
  801eb7:	d3 eb                	shr    %cl,%ebx
  801eb9:	89 da                	mov    %ebx,%edx
  801ebb:	83 c4 1c             	add    $0x1c,%esp
  801ebe:	5b                   	pop    %ebx
  801ebf:	5e                   	pop    %esi
  801ec0:	5f                   	pop    %edi
  801ec1:	5d                   	pop    %ebp
  801ec2:	c3                   	ret    
  801ec3:	90                   	nop
  801ec4:	89 fd                	mov    %edi,%ebp
  801ec6:	85 ff                	test   %edi,%edi
  801ec8:	75 0b                	jne    801ed5 <__umoddi3+0xe9>
  801eca:	b8 01 00 00 00       	mov    $0x1,%eax
  801ecf:	31 d2                	xor    %edx,%edx
  801ed1:	f7 f7                	div    %edi
  801ed3:	89 c5                	mov    %eax,%ebp
  801ed5:	89 f0                	mov    %esi,%eax
  801ed7:	31 d2                	xor    %edx,%edx
  801ed9:	f7 f5                	div    %ebp
  801edb:	89 c8                	mov    %ecx,%eax
  801edd:	f7 f5                	div    %ebp
  801edf:	89 d0                	mov    %edx,%eax
  801ee1:	e9 44 ff ff ff       	jmp    801e2a <__umoddi3+0x3e>
  801ee6:	66 90                	xchg   %ax,%ax
  801ee8:	89 c8                	mov    %ecx,%eax
  801eea:	89 f2                	mov    %esi,%edx
  801eec:	83 c4 1c             	add    $0x1c,%esp
  801eef:	5b                   	pop    %ebx
  801ef0:	5e                   	pop    %esi
  801ef1:	5f                   	pop    %edi
  801ef2:	5d                   	pop    %ebp
  801ef3:	c3                   	ret    
  801ef4:	3b 04 24             	cmp    (%esp),%eax
  801ef7:	72 06                	jb     801eff <__umoddi3+0x113>
  801ef9:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801efd:	77 0f                	ja     801f0e <__umoddi3+0x122>
  801eff:	89 f2                	mov    %esi,%edx
  801f01:	29 f9                	sub    %edi,%ecx
  801f03:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801f07:	89 14 24             	mov    %edx,(%esp)
  801f0a:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801f0e:	8b 44 24 04          	mov    0x4(%esp),%eax
  801f12:	8b 14 24             	mov    (%esp),%edx
  801f15:	83 c4 1c             	add    $0x1c,%esp
  801f18:	5b                   	pop    %ebx
  801f19:	5e                   	pop    %esi
  801f1a:	5f                   	pop    %edi
  801f1b:	5d                   	pop    %ebp
  801f1c:	c3                   	ret    
  801f1d:	8d 76 00             	lea    0x0(%esi),%esi
  801f20:	2b 04 24             	sub    (%esp),%eax
  801f23:	19 fa                	sbb    %edi,%edx
  801f25:	89 d1                	mov    %edx,%ecx
  801f27:	89 c6                	mov    %eax,%esi
  801f29:	e9 71 ff ff ff       	jmp    801e9f <__umoddi3+0xb3>
  801f2e:	66 90                	xchg   %ax,%ax
  801f30:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801f34:	72 ea                	jb     801f20 <__umoddi3+0x134>
  801f36:	89 d9                	mov    %ebx,%ecx
  801f38:	e9 62 ff ff ff       	jmp    801e9f <__umoddi3+0xb3>
