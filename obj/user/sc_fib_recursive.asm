
obj/user/sc_fib_recursive:     file format elf32-i386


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
  800031:	e8 93 00 00 00       	call   8000c9 <libmain>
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
	int index=0;
  800041:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	char buff1[256];
//	atomic_readline("Please enter Fibonacci index:", buff1);
//	i1 = strtol(buff1, NULL, 10);

	index = 30;
  800048:	c7 45 f4 1e 00 00 00 	movl   $0x1e,-0xc(%ebp)

	int64 res = fibonacci(index) ;
  80004f:	83 ec 0c             	sub    $0xc,%esp
  800052:	ff 75 f4             	pushl  -0xc(%ebp)
  800055:	e8 27 00 00 00       	call   800081 <fibonacci>
  80005a:	83 c4 10             	add    $0x10,%esp
  80005d:	89 45 e8             	mov    %eax,-0x18(%ebp)
  800060:	89 55 ec             	mov    %edx,-0x14(%ebp)

	atomic_cprintf("Fibonacci #%d = %lld\n",index, res);
  800063:	ff 75 ec             	pushl  -0x14(%ebp)
  800066:	ff 75 e8             	pushl  -0x18(%ebp)
  800069:	ff 75 f4             	pushl  -0xc(%ebp)
  80006c:	68 e0 1c 80 00       	push   $0x801ce0
  800071:	e8 22 04 00 00       	call   800498 <atomic_cprintf>
  800076:	83 c4 10             	add    $0x10,%esp
	//To indicate that it's completed successfully
	inctst();
  800079:	e8 7c 16 00 00       	call   8016fa <inctst>
	return;
  80007e:	90                   	nop
}
  80007f:	c9                   	leave  
  800080:	c3                   	ret    

00800081 <fibonacci>:


int64 fibonacci(int n)
{
  800081:	55                   	push   %ebp
  800082:	89 e5                	mov    %esp,%ebp
  800084:	56                   	push   %esi
  800085:	53                   	push   %ebx
	if (n <= 1)
  800086:	83 7d 08 01          	cmpl   $0x1,0x8(%ebp)
  80008a:	7f 0c                	jg     800098 <fibonacci+0x17>
		return 1 ;
  80008c:	b8 01 00 00 00       	mov    $0x1,%eax
  800091:	ba 00 00 00 00       	mov    $0x0,%edx
  800096:	eb 2a                	jmp    8000c2 <fibonacci+0x41>
	return fibonacci(n-1) + fibonacci(n-2) ;
  800098:	8b 45 08             	mov    0x8(%ebp),%eax
  80009b:	48                   	dec    %eax
  80009c:	83 ec 0c             	sub    $0xc,%esp
  80009f:	50                   	push   %eax
  8000a0:	e8 dc ff ff ff       	call   800081 <fibonacci>
  8000a5:	83 c4 10             	add    $0x10,%esp
  8000a8:	89 c3                	mov    %eax,%ebx
  8000aa:	89 d6                	mov    %edx,%esi
  8000ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8000af:	83 e8 02             	sub    $0x2,%eax
  8000b2:	83 ec 0c             	sub    $0xc,%esp
  8000b5:	50                   	push   %eax
  8000b6:	e8 c6 ff ff ff       	call   800081 <fibonacci>
  8000bb:	83 c4 10             	add    $0x10,%esp
  8000be:	01 d8                	add    %ebx,%eax
  8000c0:	11 f2                	adc    %esi,%edx
}
  8000c2:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8000c5:	5b                   	pop    %ebx
  8000c6:	5e                   	pop    %esi
  8000c7:	5d                   	pop    %ebp
  8000c8:	c3                   	ret    

008000c9 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  8000c9:	55                   	push   %ebp
  8000ca:	89 e5                	mov    %esp,%ebp
  8000cc:	57                   	push   %edi
  8000cd:	56                   	push   %esi
  8000ce:	53                   	push   %ebx
  8000cf:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  8000d5:	e8 18 15 00 00       	call   8015f2 <sys_getenvindex>
  8000da:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  8000dd:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8000e0:	89 d0                	mov    %edx,%eax
  8000e2:	c1 e0 03             	shl    $0x3,%eax
  8000e5:	01 d0                	add    %edx,%eax
  8000e7:	c1 e0 05             	shl    $0x5,%eax
  8000ea:	01 d0                	add    %edx,%eax
  8000ec:	c1 e0 04             	shl    $0x4,%eax
  8000ef:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  8000f4:	a3 20 30 80 00       	mov    %eax,0x803020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  8000f9:	a1 20 30 80 00       	mov    0x803020,%eax
  8000fe:	8a 40 18             	mov    0x18(%eax),%al
  800101:	84 c0                	test   %al,%al
  800103:	74 0d                	je     800112 <libmain+0x49>
		binaryname = myEnv->prog_name;
  800105:	a1 20 30 80 00       	mov    0x803020,%eax
  80010a:	83 c0 18             	add    $0x18,%eax
  80010d:	a3 04 30 80 00       	mov    %eax,0x803004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  800112:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800116:	7e 0a                	jle    800122 <libmain+0x59>
		binaryname = argv[0];
  800118:	8b 45 0c             	mov    0xc(%ebp),%eax
  80011b:	8b 00                	mov    (%eax),%eax
  80011d:	a3 04 30 80 00       	mov    %eax,0x803004

	// call user main routine
	_main(argc, argv);
  800122:	83 ec 08             	sub    $0x8,%esp
  800125:	ff 75 0c             	pushl  0xc(%ebp)
  800128:	ff 75 08             	pushl  0x8(%ebp)
  80012b:	e8 08 ff ff ff       	call   800038 <_main>
  800130:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  800133:	a1 00 30 80 00       	mov    0x803000,%eax
  800138:	85 c0                	test   %eax,%eax
  80013a:	0f 84 d4 01 00 00    	je     800314 <libmain+0x24b>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800140:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800146:	bb 73 1e 80 00       	mov    $0x801e73,%ebx
  80014b:	ba 0e 00 00 00       	mov    $0xe,%edx
  800150:	89 c7                	mov    %eax,%edi
  800152:	89 de                	mov    %ebx,%esi
  800154:	89 d1                	mov    %edx,%ecx
  800156:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800158:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  80015e:	b9 56 00 00 00       	mov    $0x56,%ecx
  800163:	b0 00                	mov    $0x0,%al
  800165:	89 d7                	mov    %edx,%edi
  800167:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  800169:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  800170:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800173:	83 ec 08             	sub    $0x8,%esp
  800176:	50                   	push   %eax
  800177:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80017d:	50                   	push   %eax
  80017e:	e8 6f 16 00 00       	call   8017f2 <sys_utilities>
  800183:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800186:	e8 ef 11 00 00       	call   80137a <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80018b:	83 ec 0c             	sub    $0xc,%esp
  80018e:	68 10 1d 80 00       	push   $0x801d10
  800193:	e8 8e 02 00 00       	call   800426 <cprintf>
  800198:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80019b:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80019e:	85 c0                	test   %eax,%eax
  8001a0:	74 58                	je     8001fa <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8001a2:	e8 69 16 00 00       	call   801810 <sys_get_optimal_num_faults>
  8001a7:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8001aa:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8001b0:	bb d7 1e 80 00       	mov    $0x801ed7,%ebx
  8001b5:	ba 11 00 00 00       	mov    $0x11,%edx
  8001ba:	89 c7                	mov    %eax,%edi
  8001bc:	89 de                	mov    %ebx,%esi
  8001be:	89 d1                	mov    %edx,%ecx
  8001c0:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8001c2:	8d 55 85             	lea    -0x7b(%ebp),%edx
  8001c5:	b9 53 00 00 00       	mov    $0x53,%ecx
  8001ca:	b0 00                	mov    $0x0,%al
  8001cc:	89 d7                	mov    %edx,%edi
  8001ce:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  8001d0:	83 ec 08             	sub    $0x8,%esp
  8001d3:	ff 75 dc             	pushl  -0x24(%ebp)
  8001d6:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8001dc:	50                   	push   %eax
  8001dd:	e8 10 16 00 00       	call   8017f2 <sys_utilities>
  8001e2:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8001e5:	83 ec 08             	sub    $0x8,%esp
  8001e8:	ff 75 dc             	pushl  -0x24(%ebp)
  8001eb:	68 38 1d 80 00       	push   $0x801d38
  8001f0:	e8 31 02 00 00       	call   800426 <cprintf>
  8001f5:	83 c4 10             	add    $0x10,%esp
  8001f8:	eb 59                	jmp    800253 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8001fa:	a1 20 30 80 00       	mov    0x803020,%eax
  8001ff:	8b 90 08 12 00 00    	mov    0x1208(%eax),%edx
  800205:	a1 20 30 80 00       	mov    0x803020,%eax
  80020a:	8b 80 ec 11 00 00    	mov    0x11ec(%eax),%eax
  800210:	83 ec 04             	sub    $0x4,%esp
  800213:	52                   	push   %edx
  800214:	50                   	push   %eax
  800215:	68 5c 1d 80 00       	push   $0x801d5c
  80021a:	e8 07 02 00 00       	call   800426 <cprintf>
  80021f:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800222:	a1 20 30 80 00       	mov    0x803020,%eax
  800227:	8b 88 f8 11 00 00    	mov    0x11f8(%eax),%ecx
  80022d:	a1 20 30 80 00       	mov    0x803020,%eax
  800232:	8b 90 f4 11 00 00    	mov    0x11f4(%eax),%edx
  800238:	a1 20 30 80 00       	mov    0x803020,%eax
  80023d:	8b 80 f0 11 00 00    	mov    0x11f0(%eax),%eax
  800243:	51                   	push   %ecx
  800244:	52                   	push   %edx
  800245:	50                   	push   %eax
  800246:	68 88 1d 80 00       	push   $0x801d88
  80024b:	e8 d6 01 00 00       	call   800426 <cprintf>
  800250:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800253:	a1 20 30 80 00       	mov    0x803020,%eax
  800258:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  80025e:	83 ec 08             	sub    $0x8,%esp
  800261:	50                   	push   %eax
  800262:	68 e5 1d 80 00       	push   $0x801de5
  800267:	e8 ba 01 00 00       	call   800426 <cprintf>
  80026c:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  80026f:	83 ec 0c             	sub    $0xc,%esp
  800272:	68 fe 1d 80 00       	push   $0x801dfe
  800277:	e8 aa 01 00 00       	call   800426 <cprintf>
  80027c:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  80027f:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800286:	eb 29                	jmp    8002b1 <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800288:	a1 20 30 80 00       	mov    0x803020,%eax
  80028d:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800290:	81 c2 74 04 00 00    	add    $0x474,%edx
  800296:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  80029a:	83 ec 04             	sub    $0x4,%esp
  80029d:	50                   	push   %eax
  80029e:	ff 75 e4             	pushl  -0x1c(%ebp)
  8002a1:	68 1a 1e 80 00       	push   $0x801e1a
  8002a6:	e8 7b 01 00 00       	call   800426 <cprintf>
  8002ab:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8002ae:	ff 45 e4             	incl   -0x1c(%ebp)
  8002b1:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  8002b5:	7e d1                	jle    800288 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  8002b7:	83 ec 0c             	sub    $0xc,%esp
  8002ba:	68 29 1e 80 00       	push   $0x801e29
  8002bf:	e8 62 01 00 00       	call   800426 <cprintf>
  8002c4:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  8002c7:	a1 20 30 80 00       	mov    0x803020,%eax
  8002cc:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  8002d2:	83 ec 08             	sub    $0x8,%esp
  8002d5:	50                   	push   %eax
  8002d6:	68 30 1e 80 00       	push   $0x801e30
  8002db:	e8 46 01 00 00       	call   800426 <cprintf>
  8002e0:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  8002e3:	a1 20 30 80 00       	mov    0x803020,%eax
  8002e8:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  8002ee:	83 ec 08             	sub    $0x8,%esp
  8002f1:	50                   	push   %eax
  8002f2:	68 50 1e 80 00       	push   $0x801e50
  8002f7:	e8 2a 01 00 00       	call   800426 <cprintf>
  8002fc:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8002ff:	83 ec 0c             	sub    $0xc,%esp
  800302:	68 10 1d 80 00       	push   $0x801d10
  800307:	e8 1a 01 00 00       	call   800426 <cprintf>
  80030c:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  80030f:	e8 80 10 00 00       	call   801394 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800314:	e8 1f 00 00 00       	call   800338 <exit>
}
  800319:	90                   	nop
  80031a:	8d 65 f4             	lea    -0xc(%ebp),%esp
  80031d:	5b                   	pop    %ebx
  80031e:	5e                   	pop    %esi
  80031f:	5f                   	pop    %edi
  800320:	5d                   	pop    %ebp
  800321:	c3                   	ret    

00800322 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800322:	55                   	push   %ebp
  800323:	89 e5                	mov    %esp,%ebp
  800325:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800328:	83 ec 0c             	sub    $0xc,%esp
  80032b:	6a 00                	push   $0x0
  80032d:	e8 8c 12 00 00       	call   8015be <sys_destroy_env>
  800332:	83 c4 10             	add    $0x10,%esp
}
  800335:	90                   	nop
  800336:	c9                   	leave  
  800337:	c3                   	ret    

00800338 <exit>:

void
exit(void)
{
  800338:	55                   	push   %ebp
  800339:	89 e5                	mov    %esp,%ebp
  80033b:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  80033e:	e8 e1 12 00 00       	call   801624 <sys_exit_env>
}
  800343:	90                   	nop
  800344:	c9                   	leave  
  800345:	c3                   	ret    

00800346 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800346:	55                   	push   %ebp
  800347:	89 e5                	mov    %esp,%ebp
  800349:	53                   	push   %ebx
  80034a:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  80034d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800350:	8b 00                	mov    (%eax),%eax
  800352:	8d 48 01             	lea    0x1(%eax),%ecx
  800355:	8b 55 0c             	mov    0xc(%ebp),%edx
  800358:	89 0a                	mov    %ecx,(%edx)
  80035a:	8b 55 08             	mov    0x8(%ebp),%edx
  80035d:	88 d1                	mov    %dl,%cl
  80035f:	8b 55 0c             	mov    0xc(%ebp),%edx
  800362:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800366:	8b 45 0c             	mov    0xc(%ebp),%eax
  800369:	8b 00                	mov    (%eax),%eax
  80036b:	3d ff 00 00 00       	cmp    $0xff,%eax
  800370:	75 30                	jne    8003a2 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800372:	8b 15 28 31 80 00    	mov    0x803128,%edx
  800378:	a0 40 30 80 00       	mov    0x803040,%al
  80037d:	0f b6 c0             	movzbl %al,%eax
  800380:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800383:	8b 09                	mov    (%ecx),%ecx
  800385:	89 cb                	mov    %ecx,%ebx
  800387:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80038a:	83 c1 08             	add    $0x8,%ecx
  80038d:	52                   	push   %edx
  80038e:	50                   	push   %eax
  80038f:	53                   	push   %ebx
  800390:	51                   	push   %ecx
  800391:	e8 a0 0f 00 00       	call   801336 <sys_cputs>
  800396:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800399:	8b 45 0c             	mov    0xc(%ebp),%eax
  80039c:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  8003a2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003a5:	8b 40 04             	mov    0x4(%eax),%eax
  8003a8:	8d 50 01             	lea    0x1(%eax),%edx
  8003ab:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003ae:	89 50 04             	mov    %edx,0x4(%eax)
}
  8003b1:	90                   	nop
  8003b2:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8003b5:	c9                   	leave  
  8003b6:	c3                   	ret    

008003b7 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  8003b7:	55                   	push   %ebp
  8003b8:	89 e5                	mov    %esp,%ebp
  8003ba:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  8003c0:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  8003c7:	00 00 00 
	b.cnt = 0;
  8003ca:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  8003d1:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  8003d4:	ff 75 0c             	pushl  0xc(%ebp)
  8003d7:	ff 75 08             	pushl  0x8(%ebp)
  8003da:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8003e0:	50                   	push   %eax
  8003e1:	68 46 03 80 00       	push   $0x800346
  8003e6:	e8 5a 02 00 00       	call   800645 <vprintfmt>
  8003eb:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  8003ee:	8b 15 28 31 80 00    	mov    0x803128,%edx
  8003f4:	a0 40 30 80 00       	mov    0x803040,%al
  8003f9:	0f b6 c0             	movzbl %al,%eax
  8003fc:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800402:	52                   	push   %edx
  800403:	50                   	push   %eax
  800404:	51                   	push   %ecx
  800405:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80040b:	83 c0 08             	add    $0x8,%eax
  80040e:	50                   	push   %eax
  80040f:	e8 22 0f 00 00       	call   801336 <sys_cputs>
  800414:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800417:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  80041e:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800424:	c9                   	leave  
  800425:	c3                   	ret    

00800426 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800426:	55                   	push   %ebp
  800427:	89 e5                	mov    %esp,%ebp
  800429:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80042c:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  800433:	8d 45 0c             	lea    0xc(%ebp),%eax
  800436:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800439:	8b 45 08             	mov    0x8(%ebp),%eax
  80043c:	83 ec 08             	sub    $0x8,%esp
  80043f:	ff 75 f4             	pushl  -0xc(%ebp)
  800442:	50                   	push   %eax
  800443:	e8 6f ff ff ff       	call   8003b7 <vcprintf>
  800448:	83 c4 10             	add    $0x10,%esp
  80044b:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  80044e:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800451:	c9                   	leave  
  800452:	c3                   	ret    

00800453 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800453:	55                   	push   %ebp
  800454:	89 e5                	mov    %esp,%ebp
  800456:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800459:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800460:	8b 45 08             	mov    0x8(%ebp),%eax
  800463:	c1 e0 08             	shl    $0x8,%eax
  800466:	a3 28 31 80 00       	mov    %eax,0x803128
	va_start(ap, fmt);
  80046b:	8d 45 0c             	lea    0xc(%ebp),%eax
  80046e:	83 c0 04             	add    $0x4,%eax
  800471:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800474:	8b 45 0c             	mov    0xc(%ebp),%eax
  800477:	83 ec 08             	sub    $0x8,%esp
  80047a:	ff 75 f4             	pushl  -0xc(%ebp)
  80047d:	50                   	push   %eax
  80047e:	e8 34 ff ff ff       	call   8003b7 <vcprintf>
  800483:	83 c4 10             	add    $0x10,%esp
  800486:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800489:	c7 05 28 31 80 00 00 	movl   $0x700,0x803128
  800490:	07 00 00 

	return cnt;
  800493:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800496:	c9                   	leave  
  800497:	c3                   	ret    

00800498 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800498:	55                   	push   %ebp
  800499:	89 e5                	mov    %esp,%ebp
  80049b:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  80049e:	e8 d7 0e 00 00       	call   80137a <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  8004a3:	8d 45 0c             	lea    0xc(%ebp),%eax
  8004a6:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  8004a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8004ac:	83 ec 08             	sub    $0x8,%esp
  8004af:	ff 75 f4             	pushl  -0xc(%ebp)
  8004b2:	50                   	push   %eax
  8004b3:	e8 ff fe ff ff       	call   8003b7 <vcprintf>
  8004b8:	83 c4 10             	add    $0x10,%esp
  8004bb:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  8004be:	e8 d1 0e 00 00       	call   801394 <sys_unlock_cons>
	return cnt;
  8004c3:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8004c6:	c9                   	leave  
  8004c7:	c3                   	ret    

008004c8 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  8004c8:	55                   	push   %ebp
  8004c9:	89 e5                	mov    %esp,%ebp
  8004cb:	53                   	push   %ebx
  8004cc:	83 ec 14             	sub    $0x14,%esp
  8004cf:	8b 45 10             	mov    0x10(%ebp),%eax
  8004d2:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8004d5:	8b 45 14             	mov    0x14(%ebp),%eax
  8004d8:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  8004db:	8b 45 18             	mov    0x18(%ebp),%eax
  8004de:	ba 00 00 00 00       	mov    $0x0,%edx
  8004e3:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8004e6:	77 55                	ja     80053d <printnum+0x75>
  8004e8:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8004eb:	72 05                	jb     8004f2 <printnum+0x2a>
  8004ed:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8004f0:	77 4b                	ja     80053d <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  8004f2:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8004f5:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8004f8:	8b 45 18             	mov    0x18(%ebp),%eax
  8004fb:	ba 00 00 00 00       	mov    $0x0,%edx
  800500:	52                   	push   %edx
  800501:	50                   	push   %eax
  800502:	ff 75 f4             	pushl  -0xc(%ebp)
  800505:	ff 75 f0             	pushl  -0x10(%ebp)
  800508:	e8 5f 15 00 00       	call   801a6c <__udivdi3>
  80050d:	83 c4 10             	add    $0x10,%esp
  800510:	83 ec 04             	sub    $0x4,%esp
  800513:	ff 75 20             	pushl  0x20(%ebp)
  800516:	53                   	push   %ebx
  800517:	ff 75 18             	pushl  0x18(%ebp)
  80051a:	52                   	push   %edx
  80051b:	50                   	push   %eax
  80051c:	ff 75 0c             	pushl  0xc(%ebp)
  80051f:	ff 75 08             	pushl  0x8(%ebp)
  800522:	e8 a1 ff ff ff       	call   8004c8 <printnum>
  800527:	83 c4 20             	add    $0x20,%esp
  80052a:	eb 1a                	jmp    800546 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  80052c:	83 ec 08             	sub    $0x8,%esp
  80052f:	ff 75 0c             	pushl  0xc(%ebp)
  800532:	ff 75 20             	pushl  0x20(%ebp)
  800535:	8b 45 08             	mov    0x8(%ebp),%eax
  800538:	ff d0                	call   *%eax
  80053a:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  80053d:	ff 4d 1c             	decl   0x1c(%ebp)
  800540:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800544:	7f e6                	jg     80052c <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800546:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800549:	bb 00 00 00 00       	mov    $0x0,%ebx
  80054e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800551:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800554:	53                   	push   %ebx
  800555:	51                   	push   %ecx
  800556:	52                   	push   %edx
  800557:	50                   	push   %eax
  800558:	e8 1f 16 00 00       	call   801b7c <__umoddi3>
  80055d:	83 c4 10             	add    $0x10,%esp
  800560:	05 54 21 80 00       	add    $0x802154,%eax
  800565:	8a 00                	mov    (%eax),%al
  800567:	0f be c0             	movsbl %al,%eax
  80056a:	83 ec 08             	sub    $0x8,%esp
  80056d:	ff 75 0c             	pushl  0xc(%ebp)
  800570:	50                   	push   %eax
  800571:	8b 45 08             	mov    0x8(%ebp),%eax
  800574:	ff d0                	call   *%eax
  800576:	83 c4 10             	add    $0x10,%esp
}
  800579:	90                   	nop
  80057a:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80057d:	c9                   	leave  
  80057e:	c3                   	ret    

0080057f <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  80057f:	55                   	push   %ebp
  800580:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800582:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800586:	7e 1c                	jle    8005a4 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800588:	8b 45 08             	mov    0x8(%ebp),%eax
  80058b:	8b 00                	mov    (%eax),%eax
  80058d:	8d 50 08             	lea    0x8(%eax),%edx
  800590:	8b 45 08             	mov    0x8(%ebp),%eax
  800593:	89 10                	mov    %edx,(%eax)
  800595:	8b 45 08             	mov    0x8(%ebp),%eax
  800598:	8b 00                	mov    (%eax),%eax
  80059a:	83 e8 08             	sub    $0x8,%eax
  80059d:	8b 50 04             	mov    0x4(%eax),%edx
  8005a0:	8b 00                	mov    (%eax),%eax
  8005a2:	eb 40                	jmp    8005e4 <getuint+0x65>
	else if (lflag)
  8005a4:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8005a8:	74 1e                	je     8005c8 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  8005aa:	8b 45 08             	mov    0x8(%ebp),%eax
  8005ad:	8b 00                	mov    (%eax),%eax
  8005af:	8d 50 04             	lea    0x4(%eax),%edx
  8005b2:	8b 45 08             	mov    0x8(%ebp),%eax
  8005b5:	89 10                	mov    %edx,(%eax)
  8005b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8005ba:	8b 00                	mov    (%eax),%eax
  8005bc:	83 e8 04             	sub    $0x4,%eax
  8005bf:	8b 00                	mov    (%eax),%eax
  8005c1:	ba 00 00 00 00       	mov    $0x0,%edx
  8005c6:	eb 1c                	jmp    8005e4 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  8005c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8005cb:	8b 00                	mov    (%eax),%eax
  8005cd:	8d 50 04             	lea    0x4(%eax),%edx
  8005d0:	8b 45 08             	mov    0x8(%ebp),%eax
  8005d3:	89 10                	mov    %edx,(%eax)
  8005d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8005d8:	8b 00                	mov    (%eax),%eax
  8005da:	83 e8 04             	sub    $0x4,%eax
  8005dd:	8b 00                	mov    (%eax),%eax
  8005df:	ba 00 00 00 00       	mov    $0x0,%edx
}
  8005e4:	5d                   	pop    %ebp
  8005e5:	c3                   	ret    

008005e6 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  8005e6:	55                   	push   %ebp
  8005e7:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8005e9:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8005ed:	7e 1c                	jle    80060b <getint+0x25>
		return va_arg(*ap, long long);
  8005ef:	8b 45 08             	mov    0x8(%ebp),%eax
  8005f2:	8b 00                	mov    (%eax),%eax
  8005f4:	8d 50 08             	lea    0x8(%eax),%edx
  8005f7:	8b 45 08             	mov    0x8(%ebp),%eax
  8005fa:	89 10                	mov    %edx,(%eax)
  8005fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8005ff:	8b 00                	mov    (%eax),%eax
  800601:	83 e8 08             	sub    $0x8,%eax
  800604:	8b 50 04             	mov    0x4(%eax),%edx
  800607:	8b 00                	mov    (%eax),%eax
  800609:	eb 38                	jmp    800643 <getint+0x5d>
	else if (lflag)
  80060b:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80060f:	74 1a                	je     80062b <getint+0x45>
		return va_arg(*ap, long);
  800611:	8b 45 08             	mov    0x8(%ebp),%eax
  800614:	8b 00                	mov    (%eax),%eax
  800616:	8d 50 04             	lea    0x4(%eax),%edx
  800619:	8b 45 08             	mov    0x8(%ebp),%eax
  80061c:	89 10                	mov    %edx,(%eax)
  80061e:	8b 45 08             	mov    0x8(%ebp),%eax
  800621:	8b 00                	mov    (%eax),%eax
  800623:	83 e8 04             	sub    $0x4,%eax
  800626:	8b 00                	mov    (%eax),%eax
  800628:	99                   	cltd   
  800629:	eb 18                	jmp    800643 <getint+0x5d>
	else
		return va_arg(*ap, int);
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
}
  800643:	5d                   	pop    %ebp
  800644:	c3                   	ret    

00800645 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800645:	55                   	push   %ebp
  800646:	89 e5                	mov    %esp,%ebp
  800648:	56                   	push   %esi
  800649:	53                   	push   %ebx
  80064a:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  80064d:	eb 17                	jmp    800666 <vprintfmt+0x21>
			if (ch == '\0')
  80064f:	85 db                	test   %ebx,%ebx
  800651:	0f 84 c1 03 00 00    	je     800a18 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800657:	83 ec 08             	sub    $0x8,%esp
  80065a:	ff 75 0c             	pushl  0xc(%ebp)
  80065d:	53                   	push   %ebx
  80065e:	8b 45 08             	mov    0x8(%ebp),%eax
  800661:	ff d0                	call   *%eax
  800663:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800666:	8b 45 10             	mov    0x10(%ebp),%eax
  800669:	8d 50 01             	lea    0x1(%eax),%edx
  80066c:	89 55 10             	mov    %edx,0x10(%ebp)
  80066f:	8a 00                	mov    (%eax),%al
  800671:	0f b6 d8             	movzbl %al,%ebx
  800674:	83 fb 25             	cmp    $0x25,%ebx
  800677:	75 d6                	jne    80064f <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800679:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  80067d:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800684:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  80068b:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800692:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800699:	8b 45 10             	mov    0x10(%ebp),%eax
  80069c:	8d 50 01             	lea    0x1(%eax),%edx
  80069f:	89 55 10             	mov    %edx,0x10(%ebp)
  8006a2:	8a 00                	mov    (%eax),%al
  8006a4:	0f b6 d8             	movzbl %al,%ebx
  8006a7:	8d 43 dd             	lea    -0x23(%ebx),%eax
  8006aa:	83 f8 5b             	cmp    $0x5b,%eax
  8006ad:	0f 87 3d 03 00 00    	ja     8009f0 <vprintfmt+0x3ab>
  8006b3:	8b 04 85 78 21 80 00 	mov    0x802178(,%eax,4),%eax
  8006ba:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  8006bc:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  8006c0:	eb d7                	jmp    800699 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  8006c2:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  8006c6:	eb d1                	jmp    800699 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8006c8:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  8006cf:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8006d2:	89 d0                	mov    %edx,%eax
  8006d4:	c1 e0 02             	shl    $0x2,%eax
  8006d7:	01 d0                	add    %edx,%eax
  8006d9:	01 c0                	add    %eax,%eax
  8006db:	01 d8                	add    %ebx,%eax
  8006dd:	83 e8 30             	sub    $0x30,%eax
  8006e0:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  8006e3:	8b 45 10             	mov    0x10(%ebp),%eax
  8006e6:	8a 00                	mov    (%eax),%al
  8006e8:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  8006eb:	83 fb 2f             	cmp    $0x2f,%ebx
  8006ee:	7e 3e                	jle    80072e <vprintfmt+0xe9>
  8006f0:	83 fb 39             	cmp    $0x39,%ebx
  8006f3:	7f 39                	jg     80072e <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8006f5:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  8006f8:	eb d5                	jmp    8006cf <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  8006fa:	8b 45 14             	mov    0x14(%ebp),%eax
  8006fd:	83 c0 04             	add    $0x4,%eax
  800700:	89 45 14             	mov    %eax,0x14(%ebp)
  800703:	8b 45 14             	mov    0x14(%ebp),%eax
  800706:	83 e8 04             	sub    $0x4,%eax
  800709:	8b 00                	mov    (%eax),%eax
  80070b:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  80070e:	eb 1f                	jmp    80072f <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800710:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800714:	79 83                	jns    800699 <vprintfmt+0x54>
				width = 0;
  800716:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  80071d:	e9 77 ff ff ff       	jmp    800699 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800722:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800729:	e9 6b ff ff ff       	jmp    800699 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  80072e:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  80072f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800733:	0f 89 60 ff ff ff    	jns    800699 <vprintfmt+0x54>
				width = precision, precision = -1;
  800739:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80073c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  80073f:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800746:	e9 4e ff ff ff       	jmp    800699 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  80074b:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  80074e:	e9 46 ff ff ff       	jmp    800699 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800753:	8b 45 14             	mov    0x14(%ebp),%eax
  800756:	83 c0 04             	add    $0x4,%eax
  800759:	89 45 14             	mov    %eax,0x14(%ebp)
  80075c:	8b 45 14             	mov    0x14(%ebp),%eax
  80075f:	83 e8 04             	sub    $0x4,%eax
  800762:	8b 00                	mov    (%eax),%eax
  800764:	83 ec 08             	sub    $0x8,%esp
  800767:	ff 75 0c             	pushl  0xc(%ebp)
  80076a:	50                   	push   %eax
  80076b:	8b 45 08             	mov    0x8(%ebp),%eax
  80076e:	ff d0                	call   *%eax
  800770:	83 c4 10             	add    $0x10,%esp
			break;
  800773:	e9 9b 02 00 00       	jmp    800a13 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800778:	8b 45 14             	mov    0x14(%ebp),%eax
  80077b:	83 c0 04             	add    $0x4,%eax
  80077e:	89 45 14             	mov    %eax,0x14(%ebp)
  800781:	8b 45 14             	mov    0x14(%ebp),%eax
  800784:	83 e8 04             	sub    $0x4,%eax
  800787:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800789:	85 db                	test   %ebx,%ebx
  80078b:	79 02                	jns    80078f <vprintfmt+0x14a>
				err = -err;
  80078d:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  80078f:	83 fb 64             	cmp    $0x64,%ebx
  800792:	7f 0b                	jg     80079f <vprintfmt+0x15a>
  800794:	8b 34 9d c0 1f 80 00 	mov    0x801fc0(,%ebx,4),%esi
  80079b:	85 f6                	test   %esi,%esi
  80079d:	75 19                	jne    8007b8 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  80079f:	53                   	push   %ebx
  8007a0:	68 65 21 80 00       	push   $0x802165
  8007a5:	ff 75 0c             	pushl  0xc(%ebp)
  8007a8:	ff 75 08             	pushl  0x8(%ebp)
  8007ab:	e8 70 02 00 00       	call   800a20 <printfmt>
  8007b0:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  8007b3:	e9 5b 02 00 00       	jmp    800a13 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  8007b8:	56                   	push   %esi
  8007b9:	68 6e 21 80 00       	push   $0x80216e
  8007be:	ff 75 0c             	pushl  0xc(%ebp)
  8007c1:	ff 75 08             	pushl  0x8(%ebp)
  8007c4:	e8 57 02 00 00       	call   800a20 <printfmt>
  8007c9:	83 c4 10             	add    $0x10,%esp
			break;
  8007cc:	e9 42 02 00 00       	jmp    800a13 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  8007d1:	8b 45 14             	mov    0x14(%ebp),%eax
  8007d4:	83 c0 04             	add    $0x4,%eax
  8007d7:	89 45 14             	mov    %eax,0x14(%ebp)
  8007da:	8b 45 14             	mov    0x14(%ebp),%eax
  8007dd:	83 e8 04             	sub    $0x4,%eax
  8007e0:	8b 30                	mov    (%eax),%esi
  8007e2:	85 f6                	test   %esi,%esi
  8007e4:	75 05                	jne    8007eb <vprintfmt+0x1a6>
				p = "(null)";
  8007e6:	be 71 21 80 00       	mov    $0x802171,%esi
			if (width > 0 && padc != '-')
  8007eb:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8007ef:	7e 6d                	jle    80085e <vprintfmt+0x219>
  8007f1:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  8007f5:	74 67                	je     80085e <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  8007f7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8007fa:	83 ec 08             	sub    $0x8,%esp
  8007fd:	50                   	push   %eax
  8007fe:	56                   	push   %esi
  8007ff:	e8 1e 03 00 00       	call   800b22 <strnlen>
  800804:	83 c4 10             	add    $0x10,%esp
  800807:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  80080a:	eb 16                	jmp    800822 <vprintfmt+0x1dd>
					putch(padc, putdat);
  80080c:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800810:	83 ec 08             	sub    $0x8,%esp
  800813:	ff 75 0c             	pushl  0xc(%ebp)
  800816:	50                   	push   %eax
  800817:	8b 45 08             	mov    0x8(%ebp),%eax
  80081a:	ff d0                	call   *%eax
  80081c:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  80081f:	ff 4d e4             	decl   -0x1c(%ebp)
  800822:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800826:	7f e4                	jg     80080c <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800828:	eb 34                	jmp    80085e <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  80082a:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  80082e:	74 1c                	je     80084c <vprintfmt+0x207>
  800830:	83 fb 1f             	cmp    $0x1f,%ebx
  800833:	7e 05                	jle    80083a <vprintfmt+0x1f5>
  800835:	83 fb 7e             	cmp    $0x7e,%ebx
  800838:	7e 12                	jle    80084c <vprintfmt+0x207>
					putch('?', putdat);
  80083a:	83 ec 08             	sub    $0x8,%esp
  80083d:	ff 75 0c             	pushl  0xc(%ebp)
  800840:	6a 3f                	push   $0x3f
  800842:	8b 45 08             	mov    0x8(%ebp),%eax
  800845:	ff d0                	call   *%eax
  800847:	83 c4 10             	add    $0x10,%esp
  80084a:	eb 0f                	jmp    80085b <vprintfmt+0x216>
				else
					putch(ch, putdat);
  80084c:	83 ec 08             	sub    $0x8,%esp
  80084f:	ff 75 0c             	pushl  0xc(%ebp)
  800852:	53                   	push   %ebx
  800853:	8b 45 08             	mov    0x8(%ebp),%eax
  800856:	ff d0                	call   *%eax
  800858:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  80085b:	ff 4d e4             	decl   -0x1c(%ebp)
  80085e:	89 f0                	mov    %esi,%eax
  800860:	8d 70 01             	lea    0x1(%eax),%esi
  800863:	8a 00                	mov    (%eax),%al
  800865:	0f be d8             	movsbl %al,%ebx
  800868:	85 db                	test   %ebx,%ebx
  80086a:	74 24                	je     800890 <vprintfmt+0x24b>
  80086c:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800870:	78 b8                	js     80082a <vprintfmt+0x1e5>
  800872:	ff 4d e0             	decl   -0x20(%ebp)
  800875:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800879:	79 af                	jns    80082a <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  80087b:	eb 13                	jmp    800890 <vprintfmt+0x24b>
				putch(' ', putdat);
  80087d:	83 ec 08             	sub    $0x8,%esp
  800880:	ff 75 0c             	pushl  0xc(%ebp)
  800883:	6a 20                	push   $0x20
  800885:	8b 45 08             	mov    0x8(%ebp),%eax
  800888:	ff d0                	call   *%eax
  80088a:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  80088d:	ff 4d e4             	decl   -0x1c(%ebp)
  800890:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800894:	7f e7                	jg     80087d <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800896:	e9 78 01 00 00       	jmp    800a13 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  80089b:	83 ec 08             	sub    $0x8,%esp
  80089e:	ff 75 e8             	pushl  -0x18(%ebp)
  8008a1:	8d 45 14             	lea    0x14(%ebp),%eax
  8008a4:	50                   	push   %eax
  8008a5:	e8 3c fd ff ff       	call   8005e6 <getint>
  8008aa:	83 c4 10             	add    $0x10,%esp
  8008ad:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8008b0:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  8008b3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8008b6:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8008b9:	85 d2                	test   %edx,%edx
  8008bb:	79 23                	jns    8008e0 <vprintfmt+0x29b>
				putch('-', putdat);
  8008bd:	83 ec 08             	sub    $0x8,%esp
  8008c0:	ff 75 0c             	pushl  0xc(%ebp)
  8008c3:	6a 2d                	push   $0x2d
  8008c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8008c8:	ff d0                	call   *%eax
  8008ca:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  8008cd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8008d0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8008d3:	f7 d8                	neg    %eax
  8008d5:	83 d2 00             	adc    $0x0,%edx
  8008d8:	f7 da                	neg    %edx
  8008da:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8008dd:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  8008e0:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8008e7:	e9 bc 00 00 00       	jmp    8009a8 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  8008ec:	83 ec 08             	sub    $0x8,%esp
  8008ef:	ff 75 e8             	pushl  -0x18(%ebp)
  8008f2:	8d 45 14             	lea    0x14(%ebp),%eax
  8008f5:	50                   	push   %eax
  8008f6:	e8 84 fc ff ff       	call   80057f <getuint>
  8008fb:	83 c4 10             	add    $0x10,%esp
  8008fe:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800901:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800904:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80090b:	e9 98 00 00 00       	jmp    8009a8 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800910:	83 ec 08             	sub    $0x8,%esp
  800913:	ff 75 0c             	pushl  0xc(%ebp)
  800916:	6a 58                	push   $0x58
  800918:	8b 45 08             	mov    0x8(%ebp),%eax
  80091b:	ff d0                	call   *%eax
  80091d:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800920:	83 ec 08             	sub    $0x8,%esp
  800923:	ff 75 0c             	pushl  0xc(%ebp)
  800926:	6a 58                	push   $0x58
  800928:	8b 45 08             	mov    0x8(%ebp),%eax
  80092b:	ff d0                	call   *%eax
  80092d:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800930:	83 ec 08             	sub    $0x8,%esp
  800933:	ff 75 0c             	pushl  0xc(%ebp)
  800936:	6a 58                	push   $0x58
  800938:	8b 45 08             	mov    0x8(%ebp),%eax
  80093b:	ff d0                	call   *%eax
  80093d:	83 c4 10             	add    $0x10,%esp
			break;
  800940:	e9 ce 00 00 00       	jmp    800a13 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800945:	83 ec 08             	sub    $0x8,%esp
  800948:	ff 75 0c             	pushl  0xc(%ebp)
  80094b:	6a 30                	push   $0x30
  80094d:	8b 45 08             	mov    0x8(%ebp),%eax
  800950:	ff d0                	call   *%eax
  800952:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800955:	83 ec 08             	sub    $0x8,%esp
  800958:	ff 75 0c             	pushl  0xc(%ebp)
  80095b:	6a 78                	push   $0x78
  80095d:	8b 45 08             	mov    0x8(%ebp),%eax
  800960:	ff d0                	call   *%eax
  800962:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800965:	8b 45 14             	mov    0x14(%ebp),%eax
  800968:	83 c0 04             	add    $0x4,%eax
  80096b:	89 45 14             	mov    %eax,0x14(%ebp)
  80096e:	8b 45 14             	mov    0x14(%ebp),%eax
  800971:	83 e8 04             	sub    $0x4,%eax
  800974:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800976:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800979:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800980:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800987:	eb 1f                	jmp    8009a8 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800989:	83 ec 08             	sub    $0x8,%esp
  80098c:	ff 75 e8             	pushl  -0x18(%ebp)
  80098f:	8d 45 14             	lea    0x14(%ebp),%eax
  800992:	50                   	push   %eax
  800993:	e8 e7 fb ff ff       	call   80057f <getuint>
  800998:	83 c4 10             	add    $0x10,%esp
  80099b:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80099e:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  8009a1:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  8009a8:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  8009ac:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8009af:	83 ec 04             	sub    $0x4,%esp
  8009b2:	52                   	push   %edx
  8009b3:	ff 75 e4             	pushl  -0x1c(%ebp)
  8009b6:	50                   	push   %eax
  8009b7:	ff 75 f4             	pushl  -0xc(%ebp)
  8009ba:	ff 75 f0             	pushl  -0x10(%ebp)
  8009bd:	ff 75 0c             	pushl  0xc(%ebp)
  8009c0:	ff 75 08             	pushl  0x8(%ebp)
  8009c3:	e8 00 fb ff ff       	call   8004c8 <printnum>
  8009c8:	83 c4 20             	add    $0x20,%esp
			break;
  8009cb:	eb 46                	jmp    800a13 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  8009cd:	83 ec 08             	sub    $0x8,%esp
  8009d0:	ff 75 0c             	pushl  0xc(%ebp)
  8009d3:	53                   	push   %ebx
  8009d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8009d7:	ff d0                	call   *%eax
  8009d9:	83 c4 10             	add    $0x10,%esp
			break;
  8009dc:	eb 35                	jmp    800a13 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  8009de:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  8009e5:	eb 2c                	jmp    800a13 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  8009e7:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  8009ee:	eb 23                	jmp    800a13 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  8009f0:	83 ec 08             	sub    $0x8,%esp
  8009f3:	ff 75 0c             	pushl  0xc(%ebp)
  8009f6:	6a 25                	push   $0x25
  8009f8:	8b 45 08             	mov    0x8(%ebp),%eax
  8009fb:	ff d0                	call   *%eax
  8009fd:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800a00:	ff 4d 10             	decl   0x10(%ebp)
  800a03:	eb 03                	jmp    800a08 <vprintfmt+0x3c3>
  800a05:	ff 4d 10             	decl   0x10(%ebp)
  800a08:	8b 45 10             	mov    0x10(%ebp),%eax
  800a0b:	48                   	dec    %eax
  800a0c:	8a 00                	mov    (%eax),%al
  800a0e:	3c 25                	cmp    $0x25,%al
  800a10:	75 f3                	jne    800a05 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800a12:	90                   	nop
		}
	}
  800a13:	e9 35 fc ff ff       	jmp    80064d <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800a18:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800a19:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800a1c:	5b                   	pop    %ebx
  800a1d:	5e                   	pop    %esi
  800a1e:	5d                   	pop    %ebp
  800a1f:	c3                   	ret    

00800a20 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800a20:	55                   	push   %ebp
  800a21:	89 e5                	mov    %esp,%ebp
  800a23:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800a26:	8d 45 10             	lea    0x10(%ebp),%eax
  800a29:	83 c0 04             	add    $0x4,%eax
  800a2c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800a2f:	8b 45 10             	mov    0x10(%ebp),%eax
  800a32:	ff 75 f4             	pushl  -0xc(%ebp)
  800a35:	50                   	push   %eax
  800a36:	ff 75 0c             	pushl  0xc(%ebp)
  800a39:	ff 75 08             	pushl  0x8(%ebp)
  800a3c:	e8 04 fc ff ff       	call   800645 <vprintfmt>
  800a41:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800a44:	90                   	nop
  800a45:	c9                   	leave  
  800a46:	c3                   	ret    

00800a47 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800a47:	55                   	push   %ebp
  800a48:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800a4a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a4d:	8b 40 08             	mov    0x8(%eax),%eax
  800a50:	8d 50 01             	lea    0x1(%eax),%edx
  800a53:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a56:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800a59:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a5c:	8b 10                	mov    (%eax),%edx
  800a5e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a61:	8b 40 04             	mov    0x4(%eax),%eax
  800a64:	39 c2                	cmp    %eax,%edx
  800a66:	73 12                	jae    800a7a <sprintputch+0x33>
		*b->buf++ = ch;
  800a68:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a6b:	8b 00                	mov    (%eax),%eax
  800a6d:	8d 48 01             	lea    0x1(%eax),%ecx
  800a70:	8b 55 0c             	mov    0xc(%ebp),%edx
  800a73:	89 0a                	mov    %ecx,(%edx)
  800a75:	8b 55 08             	mov    0x8(%ebp),%edx
  800a78:	88 10                	mov    %dl,(%eax)
}
  800a7a:	90                   	nop
  800a7b:	5d                   	pop    %ebp
  800a7c:	c3                   	ret    

00800a7d <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800a7d:	55                   	push   %ebp
  800a7e:	89 e5                	mov    %esp,%ebp
  800a80:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800a83:	8b 45 08             	mov    0x8(%ebp),%eax
  800a86:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800a89:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a8c:	8d 50 ff             	lea    -0x1(%eax),%edx
  800a8f:	8b 45 08             	mov    0x8(%ebp),%eax
  800a92:	01 d0                	add    %edx,%eax
  800a94:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a97:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800a9e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800aa2:	74 06                	je     800aaa <vsnprintf+0x2d>
  800aa4:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800aa8:	7f 07                	jg     800ab1 <vsnprintf+0x34>
		return -E_INVAL;
  800aaa:	b8 03 00 00 00       	mov    $0x3,%eax
  800aaf:	eb 20                	jmp    800ad1 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800ab1:	ff 75 14             	pushl  0x14(%ebp)
  800ab4:	ff 75 10             	pushl  0x10(%ebp)
  800ab7:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800aba:	50                   	push   %eax
  800abb:	68 47 0a 80 00       	push   $0x800a47
  800ac0:	e8 80 fb ff ff       	call   800645 <vprintfmt>
  800ac5:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800ac8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800acb:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800ace:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800ad1:	c9                   	leave  
  800ad2:	c3                   	ret    

00800ad3 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800ad3:	55                   	push   %ebp
  800ad4:	89 e5                	mov    %esp,%ebp
  800ad6:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800ad9:	8d 45 10             	lea    0x10(%ebp),%eax
  800adc:	83 c0 04             	add    $0x4,%eax
  800adf:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800ae2:	8b 45 10             	mov    0x10(%ebp),%eax
  800ae5:	ff 75 f4             	pushl  -0xc(%ebp)
  800ae8:	50                   	push   %eax
  800ae9:	ff 75 0c             	pushl  0xc(%ebp)
  800aec:	ff 75 08             	pushl  0x8(%ebp)
  800aef:	e8 89 ff ff ff       	call   800a7d <vsnprintf>
  800af4:	83 c4 10             	add    $0x10,%esp
  800af7:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800afa:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800afd:	c9                   	leave  
  800afe:	c3                   	ret    

00800aff <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800aff:	55                   	push   %ebp
  800b00:	89 e5                	mov    %esp,%ebp
  800b02:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800b05:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800b0c:	eb 06                	jmp    800b14 <strlen+0x15>
		n++;
  800b0e:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800b11:	ff 45 08             	incl   0x8(%ebp)
  800b14:	8b 45 08             	mov    0x8(%ebp),%eax
  800b17:	8a 00                	mov    (%eax),%al
  800b19:	84 c0                	test   %al,%al
  800b1b:	75 f1                	jne    800b0e <strlen+0xf>
		n++;
	return n;
  800b1d:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800b20:	c9                   	leave  
  800b21:	c3                   	ret    

00800b22 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800b22:	55                   	push   %ebp
  800b23:	89 e5                	mov    %esp,%ebp
  800b25:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800b28:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800b2f:	eb 09                	jmp    800b3a <strnlen+0x18>
		n++;
  800b31:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800b34:	ff 45 08             	incl   0x8(%ebp)
  800b37:	ff 4d 0c             	decl   0xc(%ebp)
  800b3a:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800b3e:	74 09                	je     800b49 <strnlen+0x27>
  800b40:	8b 45 08             	mov    0x8(%ebp),%eax
  800b43:	8a 00                	mov    (%eax),%al
  800b45:	84 c0                	test   %al,%al
  800b47:	75 e8                	jne    800b31 <strnlen+0xf>
		n++;
	return n;
  800b49:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800b4c:	c9                   	leave  
  800b4d:	c3                   	ret    

00800b4e <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800b4e:	55                   	push   %ebp
  800b4f:	89 e5                	mov    %esp,%ebp
  800b51:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800b54:	8b 45 08             	mov    0x8(%ebp),%eax
  800b57:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800b5a:	90                   	nop
  800b5b:	8b 45 08             	mov    0x8(%ebp),%eax
  800b5e:	8d 50 01             	lea    0x1(%eax),%edx
  800b61:	89 55 08             	mov    %edx,0x8(%ebp)
  800b64:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b67:	8d 4a 01             	lea    0x1(%edx),%ecx
  800b6a:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800b6d:	8a 12                	mov    (%edx),%dl
  800b6f:	88 10                	mov    %dl,(%eax)
  800b71:	8a 00                	mov    (%eax),%al
  800b73:	84 c0                	test   %al,%al
  800b75:	75 e4                	jne    800b5b <strcpy+0xd>
		/* do nothing */;
	return ret;
  800b77:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800b7a:	c9                   	leave  
  800b7b:	c3                   	ret    

00800b7c <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800b7c:	55                   	push   %ebp
  800b7d:	89 e5                	mov    %esp,%ebp
  800b7f:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800b82:	8b 45 08             	mov    0x8(%ebp),%eax
  800b85:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800b88:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800b8f:	eb 1f                	jmp    800bb0 <strncpy+0x34>
		*dst++ = *src;
  800b91:	8b 45 08             	mov    0x8(%ebp),%eax
  800b94:	8d 50 01             	lea    0x1(%eax),%edx
  800b97:	89 55 08             	mov    %edx,0x8(%ebp)
  800b9a:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b9d:	8a 12                	mov    (%edx),%dl
  800b9f:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800ba1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ba4:	8a 00                	mov    (%eax),%al
  800ba6:	84 c0                	test   %al,%al
  800ba8:	74 03                	je     800bad <strncpy+0x31>
			src++;
  800baa:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800bad:	ff 45 fc             	incl   -0x4(%ebp)
  800bb0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800bb3:	3b 45 10             	cmp    0x10(%ebp),%eax
  800bb6:	72 d9                	jb     800b91 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800bb8:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800bbb:	c9                   	leave  
  800bbc:	c3                   	ret    

00800bbd <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800bbd:	55                   	push   %ebp
  800bbe:	89 e5                	mov    %esp,%ebp
  800bc0:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800bc3:	8b 45 08             	mov    0x8(%ebp),%eax
  800bc6:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800bc9:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800bcd:	74 30                	je     800bff <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800bcf:	eb 16                	jmp    800be7 <strlcpy+0x2a>
			*dst++ = *src++;
  800bd1:	8b 45 08             	mov    0x8(%ebp),%eax
  800bd4:	8d 50 01             	lea    0x1(%eax),%edx
  800bd7:	89 55 08             	mov    %edx,0x8(%ebp)
  800bda:	8b 55 0c             	mov    0xc(%ebp),%edx
  800bdd:	8d 4a 01             	lea    0x1(%edx),%ecx
  800be0:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800be3:	8a 12                	mov    (%edx),%dl
  800be5:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800be7:	ff 4d 10             	decl   0x10(%ebp)
  800bea:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800bee:	74 09                	je     800bf9 <strlcpy+0x3c>
  800bf0:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bf3:	8a 00                	mov    (%eax),%al
  800bf5:	84 c0                	test   %al,%al
  800bf7:	75 d8                	jne    800bd1 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800bf9:	8b 45 08             	mov    0x8(%ebp),%eax
  800bfc:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800bff:	8b 55 08             	mov    0x8(%ebp),%edx
  800c02:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800c05:	29 c2                	sub    %eax,%edx
  800c07:	89 d0                	mov    %edx,%eax
}
  800c09:	c9                   	leave  
  800c0a:	c3                   	ret    

00800c0b <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800c0b:	55                   	push   %ebp
  800c0c:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800c0e:	eb 06                	jmp    800c16 <strcmp+0xb>
		p++, q++;
  800c10:	ff 45 08             	incl   0x8(%ebp)
  800c13:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800c16:	8b 45 08             	mov    0x8(%ebp),%eax
  800c19:	8a 00                	mov    (%eax),%al
  800c1b:	84 c0                	test   %al,%al
  800c1d:	74 0e                	je     800c2d <strcmp+0x22>
  800c1f:	8b 45 08             	mov    0x8(%ebp),%eax
  800c22:	8a 10                	mov    (%eax),%dl
  800c24:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c27:	8a 00                	mov    (%eax),%al
  800c29:	38 c2                	cmp    %al,%dl
  800c2b:	74 e3                	je     800c10 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800c2d:	8b 45 08             	mov    0x8(%ebp),%eax
  800c30:	8a 00                	mov    (%eax),%al
  800c32:	0f b6 d0             	movzbl %al,%edx
  800c35:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c38:	8a 00                	mov    (%eax),%al
  800c3a:	0f b6 c0             	movzbl %al,%eax
  800c3d:	29 c2                	sub    %eax,%edx
  800c3f:	89 d0                	mov    %edx,%eax
}
  800c41:	5d                   	pop    %ebp
  800c42:	c3                   	ret    

00800c43 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800c43:	55                   	push   %ebp
  800c44:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800c46:	eb 09                	jmp    800c51 <strncmp+0xe>
		n--, p++, q++;
  800c48:	ff 4d 10             	decl   0x10(%ebp)
  800c4b:	ff 45 08             	incl   0x8(%ebp)
  800c4e:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800c51:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800c55:	74 17                	je     800c6e <strncmp+0x2b>
  800c57:	8b 45 08             	mov    0x8(%ebp),%eax
  800c5a:	8a 00                	mov    (%eax),%al
  800c5c:	84 c0                	test   %al,%al
  800c5e:	74 0e                	je     800c6e <strncmp+0x2b>
  800c60:	8b 45 08             	mov    0x8(%ebp),%eax
  800c63:	8a 10                	mov    (%eax),%dl
  800c65:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c68:	8a 00                	mov    (%eax),%al
  800c6a:	38 c2                	cmp    %al,%dl
  800c6c:	74 da                	je     800c48 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800c6e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800c72:	75 07                	jne    800c7b <strncmp+0x38>
		return 0;
  800c74:	b8 00 00 00 00       	mov    $0x0,%eax
  800c79:	eb 14                	jmp    800c8f <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800c7b:	8b 45 08             	mov    0x8(%ebp),%eax
  800c7e:	8a 00                	mov    (%eax),%al
  800c80:	0f b6 d0             	movzbl %al,%edx
  800c83:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c86:	8a 00                	mov    (%eax),%al
  800c88:	0f b6 c0             	movzbl %al,%eax
  800c8b:	29 c2                	sub    %eax,%edx
  800c8d:	89 d0                	mov    %edx,%eax
}
  800c8f:	5d                   	pop    %ebp
  800c90:	c3                   	ret    

00800c91 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800c91:	55                   	push   %ebp
  800c92:	89 e5                	mov    %esp,%ebp
  800c94:	83 ec 04             	sub    $0x4,%esp
  800c97:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c9a:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800c9d:	eb 12                	jmp    800cb1 <strchr+0x20>
		if (*s == c)
  800c9f:	8b 45 08             	mov    0x8(%ebp),%eax
  800ca2:	8a 00                	mov    (%eax),%al
  800ca4:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800ca7:	75 05                	jne    800cae <strchr+0x1d>
			return (char *) s;
  800ca9:	8b 45 08             	mov    0x8(%ebp),%eax
  800cac:	eb 11                	jmp    800cbf <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800cae:	ff 45 08             	incl   0x8(%ebp)
  800cb1:	8b 45 08             	mov    0x8(%ebp),%eax
  800cb4:	8a 00                	mov    (%eax),%al
  800cb6:	84 c0                	test   %al,%al
  800cb8:	75 e5                	jne    800c9f <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800cba:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800cbf:	c9                   	leave  
  800cc0:	c3                   	ret    

00800cc1 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800cc1:	55                   	push   %ebp
  800cc2:	89 e5                	mov    %esp,%ebp
  800cc4:	83 ec 04             	sub    $0x4,%esp
  800cc7:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cca:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800ccd:	eb 0d                	jmp    800cdc <strfind+0x1b>
		if (*s == c)
  800ccf:	8b 45 08             	mov    0x8(%ebp),%eax
  800cd2:	8a 00                	mov    (%eax),%al
  800cd4:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800cd7:	74 0e                	je     800ce7 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800cd9:	ff 45 08             	incl   0x8(%ebp)
  800cdc:	8b 45 08             	mov    0x8(%ebp),%eax
  800cdf:	8a 00                	mov    (%eax),%al
  800ce1:	84 c0                	test   %al,%al
  800ce3:	75 ea                	jne    800ccf <strfind+0xe>
  800ce5:	eb 01                	jmp    800ce8 <strfind+0x27>
		if (*s == c)
			break;
  800ce7:	90                   	nop
	return (char *) s;
  800ce8:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800ceb:	c9                   	leave  
  800cec:	c3                   	ret    

00800ced <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800ced:	55                   	push   %ebp
  800cee:	89 e5                	mov    %esp,%ebp
  800cf0:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800cf3:	8b 45 08             	mov    0x8(%ebp),%eax
  800cf6:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800cf9:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800cfd:	76 63                	jbe    800d62 <memset+0x75>
		uint64 data_block = c;
  800cff:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d02:	99                   	cltd   
  800d03:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d06:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800d09:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d0c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d0f:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800d13:	c1 e0 08             	shl    $0x8,%eax
  800d16:	09 45 f0             	or     %eax,-0x10(%ebp)
  800d19:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800d1c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d1f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d22:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800d26:	c1 e0 10             	shl    $0x10,%eax
  800d29:	09 45 f0             	or     %eax,-0x10(%ebp)
  800d2c:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800d2f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d32:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d35:	89 c2                	mov    %eax,%edx
  800d37:	b8 00 00 00 00       	mov    $0x0,%eax
  800d3c:	09 45 f0             	or     %eax,-0x10(%ebp)
  800d3f:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800d42:	eb 18                	jmp    800d5c <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800d44:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800d47:	8d 41 08             	lea    0x8(%ecx),%eax
  800d4a:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800d4d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d50:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d53:	89 01                	mov    %eax,(%ecx)
  800d55:	89 51 04             	mov    %edx,0x4(%ecx)
  800d58:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800d5c:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800d60:	77 e2                	ja     800d44 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800d62:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800d66:	74 23                	je     800d8b <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800d68:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d6b:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800d6e:	eb 0e                	jmp    800d7e <memset+0x91>
			*p8++ = (uint8)c;
  800d70:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800d73:	8d 50 01             	lea    0x1(%eax),%edx
  800d76:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800d79:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d7c:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800d7e:	8b 45 10             	mov    0x10(%ebp),%eax
  800d81:	8d 50 ff             	lea    -0x1(%eax),%edx
  800d84:	89 55 10             	mov    %edx,0x10(%ebp)
  800d87:	85 c0                	test   %eax,%eax
  800d89:	75 e5                	jne    800d70 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800d8b:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800d8e:	c9                   	leave  
  800d8f:	c3                   	ret    

00800d90 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800d90:	55                   	push   %ebp
  800d91:	89 e5                	mov    %esp,%ebp
  800d93:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800d96:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d99:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800d9c:	8b 45 08             	mov    0x8(%ebp),%eax
  800d9f:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800da2:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800da6:	76 24                	jbe    800dcc <memcpy+0x3c>
		while(n >= 8){
  800da8:	eb 1c                	jmp    800dc6 <memcpy+0x36>
			*d64 = *s64;
  800daa:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800dad:	8b 50 04             	mov    0x4(%eax),%edx
  800db0:	8b 00                	mov    (%eax),%eax
  800db2:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  800db5:	89 01                	mov    %eax,(%ecx)
  800db7:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  800dba:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  800dbe:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  800dc2:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  800dc6:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800dca:	77 de                	ja     800daa <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  800dcc:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800dd0:	74 31                	je     800e03 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  800dd2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800dd5:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  800dd8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800ddb:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  800dde:	eb 16                	jmp    800df6 <memcpy+0x66>
			*d8++ = *s8++;
  800de0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800de3:	8d 50 01             	lea    0x1(%eax),%edx
  800de6:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800de9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800dec:	8d 4a 01             	lea    0x1(%edx),%ecx
  800def:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  800df2:	8a 12                	mov    (%edx),%dl
  800df4:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  800df6:	8b 45 10             	mov    0x10(%ebp),%eax
  800df9:	8d 50 ff             	lea    -0x1(%eax),%edx
  800dfc:	89 55 10             	mov    %edx,0x10(%ebp)
  800dff:	85 c0                	test   %eax,%eax
  800e01:	75 dd                	jne    800de0 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  800e03:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800e06:	c9                   	leave  
  800e07:	c3                   	ret    

00800e08 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  800e08:	55                   	push   %ebp
  800e09:	89 e5                	mov    %esp,%ebp
  800e0b:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  800e0e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e11:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  800e14:	8b 45 08             	mov    0x8(%ebp),%eax
  800e17:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  800e1a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e1d:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800e20:	73 50                	jae    800e72 <memmove+0x6a>
  800e22:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800e25:	8b 45 10             	mov    0x10(%ebp),%eax
  800e28:	01 d0                	add    %edx,%eax
  800e2a:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800e2d:	76 43                	jbe    800e72 <memmove+0x6a>
		s += n;
  800e2f:	8b 45 10             	mov    0x10(%ebp),%eax
  800e32:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  800e35:	8b 45 10             	mov    0x10(%ebp),%eax
  800e38:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  800e3b:	eb 10                	jmp    800e4d <memmove+0x45>
			*--d = *--s;
  800e3d:	ff 4d f8             	decl   -0x8(%ebp)
  800e40:	ff 4d fc             	decl   -0x4(%ebp)
  800e43:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e46:	8a 10                	mov    (%eax),%dl
  800e48:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e4b:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  800e4d:	8b 45 10             	mov    0x10(%ebp),%eax
  800e50:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e53:	89 55 10             	mov    %edx,0x10(%ebp)
  800e56:	85 c0                	test   %eax,%eax
  800e58:	75 e3                	jne    800e3d <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  800e5a:	eb 23                	jmp    800e7f <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  800e5c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e5f:	8d 50 01             	lea    0x1(%eax),%edx
  800e62:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800e65:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800e68:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e6b:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  800e6e:	8a 12                	mov    (%edx),%dl
  800e70:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  800e72:	8b 45 10             	mov    0x10(%ebp),%eax
  800e75:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e78:	89 55 10             	mov    %edx,0x10(%ebp)
  800e7b:	85 c0                	test   %eax,%eax
  800e7d:	75 dd                	jne    800e5c <memmove+0x54>
			*d++ = *s++;

	return dst;
  800e7f:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800e82:	c9                   	leave  
  800e83:	c3                   	ret    

00800e84 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  800e84:	55                   	push   %ebp
  800e85:	89 e5                	mov    %esp,%ebp
  800e87:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  800e8a:	8b 45 08             	mov    0x8(%ebp),%eax
  800e8d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  800e90:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e93:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  800e96:	eb 2a                	jmp    800ec2 <memcmp+0x3e>
		if (*s1 != *s2)
  800e98:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e9b:	8a 10                	mov    (%eax),%dl
  800e9d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800ea0:	8a 00                	mov    (%eax),%al
  800ea2:	38 c2                	cmp    %al,%dl
  800ea4:	74 16                	je     800ebc <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  800ea6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800ea9:	8a 00                	mov    (%eax),%al
  800eab:	0f b6 d0             	movzbl %al,%edx
  800eae:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800eb1:	8a 00                	mov    (%eax),%al
  800eb3:	0f b6 c0             	movzbl %al,%eax
  800eb6:	29 c2                	sub    %eax,%edx
  800eb8:	89 d0                	mov    %edx,%eax
  800eba:	eb 18                	jmp    800ed4 <memcmp+0x50>
		s1++, s2++;
  800ebc:	ff 45 fc             	incl   -0x4(%ebp)
  800ebf:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  800ec2:	8b 45 10             	mov    0x10(%ebp),%eax
  800ec5:	8d 50 ff             	lea    -0x1(%eax),%edx
  800ec8:	89 55 10             	mov    %edx,0x10(%ebp)
  800ecb:	85 c0                	test   %eax,%eax
  800ecd:	75 c9                	jne    800e98 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  800ecf:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800ed4:	c9                   	leave  
  800ed5:	c3                   	ret    

00800ed6 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  800ed6:	55                   	push   %ebp
  800ed7:	89 e5                	mov    %esp,%ebp
  800ed9:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  800edc:	8b 55 08             	mov    0x8(%ebp),%edx
  800edf:	8b 45 10             	mov    0x10(%ebp),%eax
  800ee2:	01 d0                	add    %edx,%eax
  800ee4:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  800ee7:	eb 15                	jmp    800efe <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  800ee9:	8b 45 08             	mov    0x8(%ebp),%eax
  800eec:	8a 00                	mov    (%eax),%al
  800eee:	0f b6 d0             	movzbl %al,%edx
  800ef1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ef4:	0f b6 c0             	movzbl %al,%eax
  800ef7:	39 c2                	cmp    %eax,%edx
  800ef9:	74 0d                	je     800f08 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  800efb:	ff 45 08             	incl   0x8(%ebp)
  800efe:	8b 45 08             	mov    0x8(%ebp),%eax
  800f01:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  800f04:	72 e3                	jb     800ee9 <memfind+0x13>
  800f06:	eb 01                	jmp    800f09 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  800f08:	90                   	nop
	return (void *) s;
  800f09:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f0c:	c9                   	leave  
  800f0d:	c3                   	ret    

00800f0e <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  800f0e:	55                   	push   %ebp
  800f0f:	89 e5                	mov    %esp,%ebp
  800f11:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  800f14:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  800f1b:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  800f22:	eb 03                	jmp    800f27 <strtol+0x19>
		s++;
  800f24:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  800f27:	8b 45 08             	mov    0x8(%ebp),%eax
  800f2a:	8a 00                	mov    (%eax),%al
  800f2c:	3c 20                	cmp    $0x20,%al
  800f2e:	74 f4                	je     800f24 <strtol+0x16>
  800f30:	8b 45 08             	mov    0x8(%ebp),%eax
  800f33:	8a 00                	mov    (%eax),%al
  800f35:	3c 09                	cmp    $0x9,%al
  800f37:	74 eb                	je     800f24 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  800f39:	8b 45 08             	mov    0x8(%ebp),%eax
  800f3c:	8a 00                	mov    (%eax),%al
  800f3e:	3c 2b                	cmp    $0x2b,%al
  800f40:	75 05                	jne    800f47 <strtol+0x39>
		s++;
  800f42:	ff 45 08             	incl   0x8(%ebp)
  800f45:	eb 13                	jmp    800f5a <strtol+0x4c>
	else if (*s == '-')
  800f47:	8b 45 08             	mov    0x8(%ebp),%eax
  800f4a:	8a 00                	mov    (%eax),%al
  800f4c:	3c 2d                	cmp    $0x2d,%al
  800f4e:	75 0a                	jne    800f5a <strtol+0x4c>
		s++, neg = 1;
  800f50:	ff 45 08             	incl   0x8(%ebp)
  800f53:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  800f5a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f5e:	74 06                	je     800f66 <strtol+0x58>
  800f60:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  800f64:	75 20                	jne    800f86 <strtol+0x78>
  800f66:	8b 45 08             	mov    0x8(%ebp),%eax
  800f69:	8a 00                	mov    (%eax),%al
  800f6b:	3c 30                	cmp    $0x30,%al
  800f6d:	75 17                	jne    800f86 <strtol+0x78>
  800f6f:	8b 45 08             	mov    0x8(%ebp),%eax
  800f72:	40                   	inc    %eax
  800f73:	8a 00                	mov    (%eax),%al
  800f75:	3c 78                	cmp    $0x78,%al
  800f77:	75 0d                	jne    800f86 <strtol+0x78>
		s += 2, base = 16;
  800f79:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  800f7d:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  800f84:	eb 28                	jmp    800fae <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  800f86:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f8a:	75 15                	jne    800fa1 <strtol+0x93>
  800f8c:	8b 45 08             	mov    0x8(%ebp),%eax
  800f8f:	8a 00                	mov    (%eax),%al
  800f91:	3c 30                	cmp    $0x30,%al
  800f93:	75 0c                	jne    800fa1 <strtol+0x93>
		s++, base = 8;
  800f95:	ff 45 08             	incl   0x8(%ebp)
  800f98:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  800f9f:	eb 0d                	jmp    800fae <strtol+0xa0>
	else if (base == 0)
  800fa1:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fa5:	75 07                	jne    800fae <strtol+0xa0>
		base = 10;
  800fa7:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  800fae:	8b 45 08             	mov    0x8(%ebp),%eax
  800fb1:	8a 00                	mov    (%eax),%al
  800fb3:	3c 2f                	cmp    $0x2f,%al
  800fb5:	7e 19                	jle    800fd0 <strtol+0xc2>
  800fb7:	8b 45 08             	mov    0x8(%ebp),%eax
  800fba:	8a 00                	mov    (%eax),%al
  800fbc:	3c 39                	cmp    $0x39,%al
  800fbe:	7f 10                	jg     800fd0 <strtol+0xc2>
			dig = *s - '0';
  800fc0:	8b 45 08             	mov    0x8(%ebp),%eax
  800fc3:	8a 00                	mov    (%eax),%al
  800fc5:	0f be c0             	movsbl %al,%eax
  800fc8:	83 e8 30             	sub    $0x30,%eax
  800fcb:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800fce:	eb 42                	jmp    801012 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  800fd0:	8b 45 08             	mov    0x8(%ebp),%eax
  800fd3:	8a 00                	mov    (%eax),%al
  800fd5:	3c 60                	cmp    $0x60,%al
  800fd7:	7e 19                	jle    800ff2 <strtol+0xe4>
  800fd9:	8b 45 08             	mov    0x8(%ebp),%eax
  800fdc:	8a 00                	mov    (%eax),%al
  800fde:	3c 7a                	cmp    $0x7a,%al
  800fe0:	7f 10                	jg     800ff2 <strtol+0xe4>
			dig = *s - 'a' + 10;
  800fe2:	8b 45 08             	mov    0x8(%ebp),%eax
  800fe5:	8a 00                	mov    (%eax),%al
  800fe7:	0f be c0             	movsbl %al,%eax
  800fea:	83 e8 57             	sub    $0x57,%eax
  800fed:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800ff0:	eb 20                	jmp    801012 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  800ff2:	8b 45 08             	mov    0x8(%ebp),%eax
  800ff5:	8a 00                	mov    (%eax),%al
  800ff7:	3c 40                	cmp    $0x40,%al
  800ff9:	7e 39                	jle    801034 <strtol+0x126>
  800ffb:	8b 45 08             	mov    0x8(%ebp),%eax
  800ffe:	8a 00                	mov    (%eax),%al
  801000:	3c 5a                	cmp    $0x5a,%al
  801002:	7f 30                	jg     801034 <strtol+0x126>
			dig = *s - 'A' + 10;
  801004:	8b 45 08             	mov    0x8(%ebp),%eax
  801007:	8a 00                	mov    (%eax),%al
  801009:	0f be c0             	movsbl %al,%eax
  80100c:	83 e8 37             	sub    $0x37,%eax
  80100f:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801012:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801015:	3b 45 10             	cmp    0x10(%ebp),%eax
  801018:	7d 19                	jge    801033 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  80101a:	ff 45 08             	incl   0x8(%ebp)
  80101d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801020:	0f af 45 10          	imul   0x10(%ebp),%eax
  801024:	89 c2                	mov    %eax,%edx
  801026:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801029:	01 d0                	add    %edx,%eax
  80102b:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  80102e:	e9 7b ff ff ff       	jmp    800fae <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801033:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801034:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801038:	74 08                	je     801042 <strtol+0x134>
		*endptr = (char *) s;
  80103a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80103d:	8b 55 08             	mov    0x8(%ebp),%edx
  801040:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801042:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801046:	74 07                	je     80104f <strtol+0x141>
  801048:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80104b:	f7 d8                	neg    %eax
  80104d:	eb 03                	jmp    801052 <strtol+0x144>
  80104f:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801052:	c9                   	leave  
  801053:	c3                   	ret    

00801054 <ltostr>:

void
ltostr(long value, char *str)
{
  801054:	55                   	push   %ebp
  801055:	89 e5                	mov    %esp,%ebp
  801057:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  80105a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801061:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801068:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80106c:	79 13                	jns    801081 <ltostr+0x2d>
	{
		neg = 1;
  80106e:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801075:	8b 45 0c             	mov    0xc(%ebp),%eax
  801078:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  80107b:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  80107e:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801081:	8b 45 08             	mov    0x8(%ebp),%eax
  801084:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801089:	99                   	cltd   
  80108a:	f7 f9                	idiv   %ecx
  80108c:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  80108f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801092:	8d 50 01             	lea    0x1(%eax),%edx
  801095:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801098:	89 c2                	mov    %eax,%edx
  80109a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80109d:	01 d0                	add    %edx,%eax
  80109f:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8010a2:	83 c2 30             	add    $0x30,%edx
  8010a5:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8010a7:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8010aa:	b8 67 66 66 66       	mov    $0x66666667,%eax
  8010af:	f7 e9                	imul   %ecx
  8010b1:	c1 fa 02             	sar    $0x2,%edx
  8010b4:	89 c8                	mov    %ecx,%eax
  8010b6:	c1 f8 1f             	sar    $0x1f,%eax
  8010b9:	29 c2                	sub    %eax,%edx
  8010bb:	89 d0                	mov    %edx,%eax
  8010bd:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8010c0:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8010c4:	75 bb                	jne    801081 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  8010c6:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  8010cd:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010d0:	48                   	dec    %eax
  8010d1:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  8010d4:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8010d8:	74 3d                	je     801117 <ltostr+0xc3>
		start = 1 ;
  8010da:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8010e1:	eb 34                	jmp    801117 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8010e3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010e6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010e9:	01 d0                	add    %edx,%eax
  8010eb:	8a 00                	mov    (%eax),%al
  8010ed:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8010f0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010f3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010f6:	01 c2                	add    %eax,%edx
  8010f8:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8010fb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010fe:	01 c8                	add    %ecx,%eax
  801100:	8a 00                	mov    (%eax),%al
  801102:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801104:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801107:	8b 45 0c             	mov    0xc(%ebp),%eax
  80110a:	01 c2                	add    %eax,%edx
  80110c:	8a 45 eb             	mov    -0x15(%ebp),%al
  80110f:	88 02                	mov    %al,(%edx)
		start++ ;
  801111:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801114:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801117:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80111a:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80111d:	7c c4                	jl     8010e3 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  80111f:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801122:	8b 45 0c             	mov    0xc(%ebp),%eax
  801125:	01 d0                	add    %edx,%eax
  801127:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  80112a:	90                   	nop
  80112b:	c9                   	leave  
  80112c:	c3                   	ret    

0080112d <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  80112d:	55                   	push   %ebp
  80112e:	89 e5                	mov    %esp,%ebp
  801130:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801133:	ff 75 08             	pushl  0x8(%ebp)
  801136:	e8 c4 f9 ff ff       	call   800aff <strlen>
  80113b:	83 c4 04             	add    $0x4,%esp
  80113e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801141:	ff 75 0c             	pushl  0xc(%ebp)
  801144:	e8 b6 f9 ff ff       	call   800aff <strlen>
  801149:	83 c4 04             	add    $0x4,%esp
  80114c:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  80114f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801156:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80115d:	eb 17                	jmp    801176 <strcconcat+0x49>
		final[s] = str1[s] ;
  80115f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801162:	8b 45 10             	mov    0x10(%ebp),%eax
  801165:	01 c2                	add    %eax,%edx
  801167:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80116a:	8b 45 08             	mov    0x8(%ebp),%eax
  80116d:	01 c8                	add    %ecx,%eax
  80116f:	8a 00                	mov    (%eax),%al
  801171:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801173:	ff 45 fc             	incl   -0x4(%ebp)
  801176:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801179:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80117c:	7c e1                	jl     80115f <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  80117e:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801185:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  80118c:	eb 1f                	jmp    8011ad <strcconcat+0x80>
		final[s++] = str2[i] ;
  80118e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801191:	8d 50 01             	lea    0x1(%eax),%edx
  801194:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801197:	89 c2                	mov    %eax,%edx
  801199:	8b 45 10             	mov    0x10(%ebp),%eax
  80119c:	01 c2                	add    %eax,%edx
  80119e:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8011a1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011a4:	01 c8                	add    %ecx,%eax
  8011a6:	8a 00                	mov    (%eax),%al
  8011a8:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  8011aa:	ff 45 f8             	incl   -0x8(%ebp)
  8011ad:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011b0:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8011b3:	7c d9                	jl     80118e <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  8011b5:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8011b8:	8b 45 10             	mov    0x10(%ebp),%eax
  8011bb:	01 d0                	add    %edx,%eax
  8011bd:	c6 00 00             	movb   $0x0,(%eax)
}
  8011c0:	90                   	nop
  8011c1:	c9                   	leave  
  8011c2:	c3                   	ret    

008011c3 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  8011c3:	55                   	push   %ebp
  8011c4:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  8011c6:	8b 45 14             	mov    0x14(%ebp),%eax
  8011c9:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  8011cf:	8b 45 14             	mov    0x14(%ebp),%eax
  8011d2:	8b 00                	mov    (%eax),%eax
  8011d4:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8011db:	8b 45 10             	mov    0x10(%ebp),%eax
  8011de:	01 d0                	add    %edx,%eax
  8011e0:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8011e6:	eb 0c                	jmp    8011f4 <strsplit+0x31>
			*string++ = 0;
  8011e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8011eb:	8d 50 01             	lea    0x1(%eax),%edx
  8011ee:	89 55 08             	mov    %edx,0x8(%ebp)
  8011f1:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8011f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8011f7:	8a 00                	mov    (%eax),%al
  8011f9:	84 c0                	test   %al,%al
  8011fb:	74 18                	je     801215 <strsplit+0x52>
  8011fd:	8b 45 08             	mov    0x8(%ebp),%eax
  801200:	8a 00                	mov    (%eax),%al
  801202:	0f be c0             	movsbl %al,%eax
  801205:	50                   	push   %eax
  801206:	ff 75 0c             	pushl  0xc(%ebp)
  801209:	e8 83 fa ff ff       	call   800c91 <strchr>
  80120e:	83 c4 08             	add    $0x8,%esp
  801211:	85 c0                	test   %eax,%eax
  801213:	75 d3                	jne    8011e8 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801215:	8b 45 08             	mov    0x8(%ebp),%eax
  801218:	8a 00                	mov    (%eax),%al
  80121a:	84 c0                	test   %al,%al
  80121c:	74 5a                	je     801278 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  80121e:	8b 45 14             	mov    0x14(%ebp),%eax
  801221:	8b 00                	mov    (%eax),%eax
  801223:	83 f8 0f             	cmp    $0xf,%eax
  801226:	75 07                	jne    80122f <strsplit+0x6c>
		{
			return 0;
  801228:	b8 00 00 00 00       	mov    $0x0,%eax
  80122d:	eb 66                	jmp    801295 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  80122f:	8b 45 14             	mov    0x14(%ebp),%eax
  801232:	8b 00                	mov    (%eax),%eax
  801234:	8d 48 01             	lea    0x1(%eax),%ecx
  801237:	8b 55 14             	mov    0x14(%ebp),%edx
  80123a:	89 0a                	mov    %ecx,(%edx)
  80123c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801243:	8b 45 10             	mov    0x10(%ebp),%eax
  801246:	01 c2                	add    %eax,%edx
  801248:	8b 45 08             	mov    0x8(%ebp),%eax
  80124b:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  80124d:	eb 03                	jmp    801252 <strsplit+0x8f>
			string++;
  80124f:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801252:	8b 45 08             	mov    0x8(%ebp),%eax
  801255:	8a 00                	mov    (%eax),%al
  801257:	84 c0                	test   %al,%al
  801259:	74 8b                	je     8011e6 <strsplit+0x23>
  80125b:	8b 45 08             	mov    0x8(%ebp),%eax
  80125e:	8a 00                	mov    (%eax),%al
  801260:	0f be c0             	movsbl %al,%eax
  801263:	50                   	push   %eax
  801264:	ff 75 0c             	pushl  0xc(%ebp)
  801267:	e8 25 fa ff ff       	call   800c91 <strchr>
  80126c:	83 c4 08             	add    $0x8,%esp
  80126f:	85 c0                	test   %eax,%eax
  801271:	74 dc                	je     80124f <strsplit+0x8c>
			string++;
	}
  801273:	e9 6e ff ff ff       	jmp    8011e6 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801278:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801279:	8b 45 14             	mov    0x14(%ebp),%eax
  80127c:	8b 00                	mov    (%eax),%eax
  80127e:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801285:	8b 45 10             	mov    0x10(%ebp),%eax
  801288:	01 d0                	add    %edx,%eax
  80128a:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801290:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801295:	c9                   	leave  
  801296:	c3                   	ret    

00801297 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801297:	55                   	push   %ebp
  801298:	89 e5                	mov    %esp,%ebp
  80129a:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  80129d:	8b 45 08             	mov    0x8(%ebp),%eax
  8012a0:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  8012a3:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8012aa:	eb 4a                	jmp    8012f6 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  8012ac:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8012af:	8b 45 08             	mov    0x8(%ebp),%eax
  8012b2:	01 c2                	add    %eax,%edx
  8012b4:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8012b7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012ba:	01 c8                	add    %ecx,%eax
  8012bc:	8a 00                	mov    (%eax),%al
  8012be:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  8012c0:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8012c3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012c6:	01 d0                	add    %edx,%eax
  8012c8:	8a 00                	mov    (%eax),%al
  8012ca:	3c 40                	cmp    $0x40,%al
  8012cc:	7e 25                	jle    8012f3 <str2lower+0x5c>
  8012ce:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8012d1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012d4:	01 d0                	add    %edx,%eax
  8012d6:	8a 00                	mov    (%eax),%al
  8012d8:	3c 5a                	cmp    $0x5a,%al
  8012da:	7f 17                	jg     8012f3 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8012dc:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8012df:	8b 45 08             	mov    0x8(%ebp),%eax
  8012e2:	01 d0                	add    %edx,%eax
  8012e4:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8012e7:	8b 55 08             	mov    0x8(%ebp),%edx
  8012ea:	01 ca                	add    %ecx,%edx
  8012ec:	8a 12                	mov    (%edx),%dl
  8012ee:	83 c2 20             	add    $0x20,%edx
  8012f1:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8012f3:	ff 45 fc             	incl   -0x4(%ebp)
  8012f6:	ff 75 0c             	pushl  0xc(%ebp)
  8012f9:	e8 01 f8 ff ff       	call   800aff <strlen>
  8012fe:	83 c4 04             	add    $0x4,%esp
  801301:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801304:	7f a6                	jg     8012ac <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801306:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801309:	c9                   	leave  
  80130a:	c3                   	ret    

0080130b <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  80130b:	55                   	push   %ebp
  80130c:	89 e5                	mov    %esp,%ebp
  80130e:	57                   	push   %edi
  80130f:	56                   	push   %esi
  801310:	53                   	push   %ebx
  801311:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801314:	8b 45 08             	mov    0x8(%ebp),%eax
  801317:	8b 55 0c             	mov    0xc(%ebp),%edx
  80131a:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80131d:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801320:	8b 7d 18             	mov    0x18(%ebp),%edi
  801323:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801326:	cd 30                	int    $0x30
  801328:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  80132b:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80132e:	83 c4 10             	add    $0x10,%esp
  801331:	5b                   	pop    %ebx
  801332:	5e                   	pop    %esi
  801333:	5f                   	pop    %edi
  801334:	5d                   	pop    %ebp
  801335:	c3                   	ret    

00801336 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801336:	55                   	push   %ebp
  801337:	89 e5                	mov    %esp,%ebp
  801339:	83 ec 04             	sub    $0x4,%esp
  80133c:	8b 45 10             	mov    0x10(%ebp),%eax
  80133f:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801342:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801345:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801349:	8b 45 08             	mov    0x8(%ebp),%eax
  80134c:	6a 00                	push   $0x0
  80134e:	51                   	push   %ecx
  80134f:	52                   	push   %edx
  801350:	ff 75 0c             	pushl  0xc(%ebp)
  801353:	50                   	push   %eax
  801354:	6a 00                	push   $0x0
  801356:	e8 b0 ff ff ff       	call   80130b <syscall>
  80135b:	83 c4 18             	add    $0x18,%esp
}
  80135e:	90                   	nop
  80135f:	c9                   	leave  
  801360:	c3                   	ret    

00801361 <sys_cgetc>:

int
sys_cgetc(void)
{
  801361:	55                   	push   %ebp
  801362:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801364:	6a 00                	push   $0x0
  801366:	6a 00                	push   $0x0
  801368:	6a 00                	push   $0x0
  80136a:	6a 00                	push   $0x0
  80136c:	6a 00                	push   $0x0
  80136e:	6a 02                	push   $0x2
  801370:	e8 96 ff ff ff       	call   80130b <syscall>
  801375:	83 c4 18             	add    $0x18,%esp
}
  801378:	c9                   	leave  
  801379:	c3                   	ret    

0080137a <sys_lock_cons>:

void sys_lock_cons(void)
{
  80137a:	55                   	push   %ebp
  80137b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  80137d:	6a 00                	push   $0x0
  80137f:	6a 00                	push   $0x0
  801381:	6a 00                	push   $0x0
  801383:	6a 00                	push   $0x0
  801385:	6a 00                	push   $0x0
  801387:	6a 03                	push   $0x3
  801389:	e8 7d ff ff ff       	call   80130b <syscall>
  80138e:	83 c4 18             	add    $0x18,%esp
}
  801391:	90                   	nop
  801392:	c9                   	leave  
  801393:	c3                   	ret    

00801394 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801394:	55                   	push   %ebp
  801395:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801397:	6a 00                	push   $0x0
  801399:	6a 00                	push   $0x0
  80139b:	6a 00                	push   $0x0
  80139d:	6a 00                	push   $0x0
  80139f:	6a 00                	push   $0x0
  8013a1:	6a 04                	push   $0x4
  8013a3:	e8 63 ff ff ff       	call   80130b <syscall>
  8013a8:	83 c4 18             	add    $0x18,%esp
}
  8013ab:	90                   	nop
  8013ac:	c9                   	leave  
  8013ad:	c3                   	ret    

008013ae <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8013ae:	55                   	push   %ebp
  8013af:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8013b1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8013b4:	8b 45 08             	mov    0x8(%ebp),%eax
  8013b7:	6a 00                	push   $0x0
  8013b9:	6a 00                	push   $0x0
  8013bb:	6a 00                	push   $0x0
  8013bd:	52                   	push   %edx
  8013be:	50                   	push   %eax
  8013bf:	6a 08                	push   $0x8
  8013c1:	e8 45 ff ff ff       	call   80130b <syscall>
  8013c6:	83 c4 18             	add    $0x18,%esp
}
  8013c9:	c9                   	leave  
  8013ca:	c3                   	ret    

008013cb <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8013cb:	55                   	push   %ebp
  8013cc:	89 e5                	mov    %esp,%ebp
  8013ce:	56                   	push   %esi
  8013cf:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8013d0:	8b 75 18             	mov    0x18(%ebp),%esi
  8013d3:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8013d6:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8013d9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8013dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8013df:	56                   	push   %esi
  8013e0:	53                   	push   %ebx
  8013e1:	51                   	push   %ecx
  8013e2:	52                   	push   %edx
  8013e3:	50                   	push   %eax
  8013e4:	6a 09                	push   $0x9
  8013e6:	e8 20 ff ff ff       	call   80130b <syscall>
  8013eb:	83 c4 18             	add    $0x18,%esp
}
  8013ee:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8013f1:	5b                   	pop    %ebx
  8013f2:	5e                   	pop    %esi
  8013f3:	5d                   	pop    %ebp
  8013f4:	c3                   	ret    

008013f5 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8013f5:	55                   	push   %ebp
  8013f6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8013f8:	6a 00                	push   $0x0
  8013fa:	6a 00                	push   $0x0
  8013fc:	6a 00                	push   $0x0
  8013fe:	6a 00                	push   $0x0
  801400:	ff 75 08             	pushl  0x8(%ebp)
  801403:	6a 0a                	push   $0xa
  801405:	e8 01 ff ff ff       	call   80130b <syscall>
  80140a:	83 c4 18             	add    $0x18,%esp
}
  80140d:	c9                   	leave  
  80140e:	c3                   	ret    

0080140f <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  80140f:	55                   	push   %ebp
  801410:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801412:	6a 00                	push   $0x0
  801414:	6a 00                	push   $0x0
  801416:	6a 00                	push   $0x0
  801418:	ff 75 0c             	pushl  0xc(%ebp)
  80141b:	ff 75 08             	pushl  0x8(%ebp)
  80141e:	6a 0b                	push   $0xb
  801420:	e8 e6 fe ff ff       	call   80130b <syscall>
  801425:	83 c4 18             	add    $0x18,%esp
}
  801428:	c9                   	leave  
  801429:	c3                   	ret    

0080142a <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  80142a:	55                   	push   %ebp
  80142b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  80142d:	6a 00                	push   $0x0
  80142f:	6a 00                	push   $0x0
  801431:	6a 00                	push   $0x0
  801433:	6a 00                	push   $0x0
  801435:	6a 00                	push   $0x0
  801437:	6a 0c                	push   $0xc
  801439:	e8 cd fe ff ff       	call   80130b <syscall>
  80143e:	83 c4 18             	add    $0x18,%esp
}
  801441:	c9                   	leave  
  801442:	c3                   	ret    

00801443 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801443:	55                   	push   %ebp
  801444:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801446:	6a 00                	push   $0x0
  801448:	6a 00                	push   $0x0
  80144a:	6a 00                	push   $0x0
  80144c:	6a 00                	push   $0x0
  80144e:	6a 00                	push   $0x0
  801450:	6a 0d                	push   $0xd
  801452:	e8 b4 fe ff ff       	call   80130b <syscall>
  801457:	83 c4 18             	add    $0x18,%esp
}
  80145a:	c9                   	leave  
  80145b:	c3                   	ret    

0080145c <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  80145c:	55                   	push   %ebp
  80145d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  80145f:	6a 00                	push   $0x0
  801461:	6a 00                	push   $0x0
  801463:	6a 00                	push   $0x0
  801465:	6a 00                	push   $0x0
  801467:	6a 00                	push   $0x0
  801469:	6a 0e                	push   $0xe
  80146b:	e8 9b fe ff ff       	call   80130b <syscall>
  801470:	83 c4 18             	add    $0x18,%esp
}
  801473:	c9                   	leave  
  801474:	c3                   	ret    

00801475 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801475:	55                   	push   %ebp
  801476:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801478:	6a 00                	push   $0x0
  80147a:	6a 00                	push   $0x0
  80147c:	6a 00                	push   $0x0
  80147e:	6a 00                	push   $0x0
  801480:	6a 00                	push   $0x0
  801482:	6a 0f                	push   $0xf
  801484:	e8 82 fe ff ff       	call   80130b <syscall>
  801489:	83 c4 18             	add    $0x18,%esp
}
  80148c:	c9                   	leave  
  80148d:	c3                   	ret    

0080148e <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  80148e:	55                   	push   %ebp
  80148f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801491:	6a 00                	push   $0x0
  801493:	6a 00                	push   $0x0
  801495:	6a 00                	push   $0x0
  801497:	6a 00                	push   $0x0
  801499:	ff 75 08             	pushl  0x8(%ebp)
  80149c:	6a 10                	push   $0x10
  80149e:	e8 68 fe ff ff       	call   80130b <syscall>
  8014a3:	83 c4 18             	add    $0x18,%esp
}
  8014a6:	c9                   	leave  
  8014a7:	c3                   	ret    

008014a8 <sys_scarce_memory>:

void sys_scarce_memory()
{
  8014a8:	55                   	push   %ebp
  8014a9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8014ab:	6a 00                	push   $0x0
  8014ad:	6a 00                	push   $0x0
  8014af:	6a 00                	push   $0x0
  8014b1:	6a 00                	push   $0x0
  8014b3:	6a 00                	push   $0x0
  8014b5:	6a 11                	push   $0x11
  8014b7:	e8 4f fe ff ff       	call   80130b <syscall>
  8014bc:	83 c4 18             	add    $0x18,%esp
}
  8014bf:	90                   	nop
  8014c0:	c9                   	leave  
  8014c1:	c3                   	ret    

008014c2 <sys_cputc>:

void
sys_cputc(const char c)
{
  8014c2:	55                   	push   %ebp
  8014c3:	89 e5                	mov    %esp,%ebp
  8014c5:	83 ec 04             	sub    $0x4,%esp
  8014c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8014cb:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8014ce:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8014d2:	6a 00                	push   $0x0
  8014d4:	6a 00                	push   $0x0
  8014d6:	6a 00                	push   $0x0
  8014d8:	6a 00                	push   $0x0
  8014da:	50                   	push   %eax
  8014db:	6a 01                	push   $0x1
  8014dd:	e8 29 fe ff ff       	call   80130b <syscall>
  8014e2:	83 c4 18             	add    $0x18,%esp
}
  8014e5:	90                   	nop
  8014e6:	c9                   	leave  
  8014e7:	c3                   	ret    

008014e8 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8014e8:	55                   	push   %ebp
  8014e9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8014eb:	6a 00                	push   $0x0
  8014ed:	6a 00                	push   $0x0
  8014ef:	6a 00                	push   $0x0
  8014f1:	6a 00                	push   $0x0
  8014f3:	6a 00                	push   $0x0
  8014f5:	6a 14                	push   $0x14
  8014f7:	e8 0f fe ff ff       	call   80130b <syscall>
  8014fc:	83 c4 18             	add    $0x18,%esp
}
  8014ff:	90                   	nop
  801500:	c9                   	leave  
  801501:	c3                   	ret    

00801502 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801502:	55                   	push   %ebp
  801503:	89 e5                	mov    %esp,%ebp
  801505:	83 ec 04             	sub    $0x4,%esp
  801508:	8b 45 10             	mov    0x10(%ebp),%eax
  80150b:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  80150e:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801511:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801515:	8b 45 08             	mov    0x8(%ebp),%eax
  801518:	6a 00                	push   $0x0
  80151a:	51                   	push   %ecx
  80151b:	52                   	push   %edx
  80151c:	ff 75 0c             	pushl  0xc(%ebp)
  80151f:	50                   	push   %eax
  801520:	6a 15                	push   $0x15
  801522:	e8 e4 fd ff ff       	call   80130b <syscall>
  801527:	83 c4 18             	add    $0x18,%esp
}
  80152a:	c9                   	leave  
  80152b:	c3                   	ret    

0080152c <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  80152c:	55                   	push   %ebp
  80152d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  80152f:	8b 55 10             	mov    0x10(%ebp),%edx
  801532:	8b 45 0c             	mov    0xc(%ebp),%eax
  801535:	6a 00                	push   $0x0
  801537:	6a 00                	push   $0x0
  801539:	52                   	push   %edx
  80153a:	50                   	push   %eax
  80153b:	ff 75 08             	pushl  0x8(%ebp)
  80153e:	6a 16                	push   $0x16
  801540:	e8 c6 fd ff ff       	call   80130b <syscall>
  801545:	83 c4 18             	add    $0x18,%esp
}
  801548:	c9                   	leave  
  801549:	c3                   	ret    

0080154a <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  80154a:	55                   	push   %ebp
  80154b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80154d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801550:	8b 45 08             	mov    0x8(%ebp),%eax
  801553:	6a 00                	push   $0x0
  801555:	6a 00                	push   $0x0
  801557:	6a 00                	push   $0x0
  801559:	52                   	push   %edx
  80155a:	50                   	push   %eax
  80155b:	6a 17                	push   $0x17
  80155d:	e8 a9 fd ff ff       	call   80130b <syscall>
  801562:	83 c4 18             	add    $0x18,%esp
}
  801565:	c9                   	leave  
  801566:	c3                   	ret    

00801567 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801567:	55                   	push   %ebp
  801568:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80156a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80156d:	8b 45 08             	mov    0x8(%ebp),%eax
  801570:	6a 00                	push   $0x0
  801572:	6a 00                	push   $0x0
  801574:	6a 00                	push   $0x0
  801576:	52                   	push   %edx
  801577:	50                   	push   %eax
  801578:	6a 18                	push   $0x18
  80157a:	e8 8c fd ff ff       	call   80130b <syscall>
  80157f:	83 c4 18             	add    $0x18,%esp
}
  801582:	c9                   	leave  
  801583:	c3                   	ret    

00801584 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801584:	55                   	push   %ebp
  801585:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801587:	8b 45 08             	mov    0x8(%ebp),%eax
  80158a:	6a 00                	push   $0x0
  80158c:	ff 75 14             	pushl  0x14(%ebp)
  80158f:	ff 75 10             	pushl  0x10(%ebp)
  801592:	ff 75 0c             	pushl  0xc(%ebp)
  801595:	50                   	push   %eax
  801596:	6a 19                	push   $0x19
  801598:	e8 6e fd ff ff       	call   80130b <syscall>
  80159d:	83 c4 18             	add    $0x18,%esp
}
  8015a0:	c9                   	leave  
  8015a1:	c3                   	ret    

008015a2 <sys_run_env>:

void sys_run_env(int32 envId)
{
  8015a2:	55                   	push   %ebp
  8015a3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8015a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8015a8:	6a 00                	push   $0x0
  8015aa:	6a 00                	push   $0x0
  8015ac:	6a 00                	push   $0x0
  8015ae:	6a 00                	push   $0x0
  8015b0:	50                   	push   %eax
  8015b1:	6a 1a                	push   $0x1a
  8015b3:	e8 53 fd ff ff       	call   80130b <syscall>
  8015b8:	83 c4 18             	add    $0x18,%esp
}
  8015bb:	90                   	nop
  8015bc:	c9                   	leave  
  8015bd:	c3                   	ret    

008015be <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8015be:	55                   	push   %ebp
  8015bf:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8015c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8015c4:	6a 00                	push   $0x0
  8015c6:	6a 00                	push   $0x0
  8015c8:	6a 00                	push   $0x0
  8015ca:	6a 00                	push   $0x0
  8015cc:	50                   	push   %eax
  8015cd:	6a 1b                	push   $0x1b
  8015cf:	e8 37 fd ff ff       	call   80130b <syscall>
  8015d4:	83 c4 18             	add    $0x18,%esp
}
  8015d7:	c9                   	leave  
  8015d8:	c3                   	ret    

008015d9 <sys_getenvid>:

int32 sys_getenvid(void)
{
  8015d9:	55                   	push   %ebp
  8015da:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8015dc:	6a 00                	push   $0x0
  8015de:	6a 00                	push   $0x0
  8015e0:	6a 00                	push   $0x0
  8015e2:	6a 00                	push   $0x0
  8015e4:	6a 00                	push   $0x0
  8015e6:	6a 05                	push   $0x5
  8015e8:	e8 1e fd ff ff       	call   80130b <syscall>
  8015ed:	83 c4 18             	add    $0x18,%esp
}
  8015f0:	c9                   	leave  
  8015f1:	c3                   	ret    

008015f2 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8015f2:	55                   	push   %ebp
  8015f3:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8015f5:	6a 00                	push   $0x0
  8015f7:	6a 00                	push   $0x0
  8015f9:	6a 00                	push   $0x0
  8015fb:	6a 00                	push   $0x0
  8015fd:	6a 00                	push   $0x0
  8015ff:	6a 06                	push   $0x6
  801601:	e8 05 fd ff ff       	call   80130b <syscall>
  801606:	83 c4 18             	add    $0x18,%esp
}
  801609:	c9                   	leave  
  80160a:	c3                   	ret    

0080160b <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  80160b:	55                   	push   %ebp
  80160c:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  80160e:	6a 00                	push   $0x0
  801610:	6a 00                	push   $0x0
  801612:	6a 00                	push   $0x0
  801614:	6a 00                	push   $0x0
  801616:	6a 00                	push   $0x0
  801618:	6a 07                	push   $0x7
  80161a:	e8 ec fc ff ff       	call   80130b <syscall>
  80161f:	83 c4 18             	add    $0x18,%esp
}
  801622:	c9                   	leave  
  801623:	c3                   	ret    

00801624 <sys_exit_env>:


void sys_exit_env(void)
{
  801624:	55                   	push   %ebp
  801625:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801627:	6a 00                	push   $0x0
  801629:	6a 00                	push   $0x0
  80162b:	6a 00                	push   $0x0
  80162d:	6a 00                	push   $0x0
  80162f:	6a 00                	push   $0x0
  801631:	6a 1c                	push   $0x1c
  801633:	e8 d3 fc ff ff       	call   80130b <syscall>
  801638:	83 c4 18             	add    $0x18,%esp
}
  80163b:	90                   	nop
  80163c:	c9                   	leave  
  80163d:	c3                   	ret    

0080163e <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  80163e:	55                   	push   %ebp
  80163f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801641:	6a 00                	push   $0x0
  801643:	6a 00                	push   $0x0
  801645:	ff 75 10             	pushl  0x10(%ebp)
  801648:	ff 75 0c             	pushl  0xc(%ebp)
  80164b:	ff 75 08             	pushl  0x8(%ebp)
  80164e:	6a 13                	push   $0x13
  801650:	e8 b6 fc ff ff       	call   80130b <syscall>
  801655:	83 c4 18             	add    $0x18,%esp
	return ;
  801658:	90                   	nop
}
  801659:	c9                   	leave  
  80165a:	c3                   	ret    

0080165b <sys_rcr2>:
uint32 sys_rcr2()
{
  80165b:	55                   	push   %ebp
  80165c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  80165e:	6a 00                	push   $0x0
  801660:	6a 00                	push   $0x0
  801662:	6a 00                	push   $0x0
  801664:	6a 00                	push   $0x0
  801666:	6a 00                	push   $0x0
  801668:	6a 1e                	push   $0x1e
  80166a:	e8 9c fc ff ff       	call   80130b <syscall>
  80166f:	83 c4 18             	add    $0x18,%esp
}
  801672:	c9                   	leave  
  801673:	c3                   	ret    

00801674 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801674:	55                   	push   %ebp
  801675:	89 e5                	mov    %esp,%ebp
  801677:	83 ec 04             	sub    $0x4,%esp
  80167a:	8b 45 08             	mov    0x8(%ebp),%eax
  80167d:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801680:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801684:	6a 00                	push   $0x0
  801686:	6a 00                	push   $0x0
  801688:	6a 00                	push   $0x0
  80168a:	6a 00                	push   $0x0
  80168c:	50                   	push   %eax
  80168d:	6a 1f                	push   $0x1f
  80168f:	e8 77 fc ff ff       	call   80130b <syscall>
  801694:	83 c4 18             	add    $0x18,%esp
	return ;
  801697:	90                   	nop
}
  801698:	c9                   	leave  
  801699:	c3                   	ret    

0080169a <rsttst>:
void rsttst()
{
  80169a:	55                   	push   %ebp
  80169b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  80169d:	6a 00                	push   $0x0
  80169f:	6a 00                	push   $0x0
  8016a1:	6a 00                	push   $0x0
  8016a3:	6a 00                	push   $0x0
  8016a5:	6a 00                	push   $0x0
  8016a7:	6a 21                	push   $0x21
  8016a9:	e8 5d fc ff ff       	call   80130b <syscall>
  8016ae:	83 c4 18             	add    $0x18,%esp
	return ;
  8016b1:	90                   	nop
}
  8016b2:	c9                   	leave  
  8016b3:	c3                   	ret    

008016b4 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8016b4:	55                   	push   %ebp
  8016b5:	89 e5                	mov    %esp,%ebp
  8016b7:	83 ec 04             	sub    $0x4,%esp
  8016ba:	8b 45 14             	mov    0x14(%ebp),%eax
  8016bd:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8016c0:	8b 55 18             	mov    0x18(%ebp),%edx
  8016c3:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8016c7:	52                   	push   %edx
  8016c8:	50                   	push   %eax
  8016c9:	ff 75 10             	pushl  0x10(%ebp)
  8016cc:	ff 75 0c             	pushl  0xc(%ebp)
  8016cf:	ff 75 08             	pushl  0x8(%ebp)
  8016d2:	6a 20                	push   $0x20
  8016d4:	e8 32 fc ff ff       	call   80130b <syscall>
  8016d9:	83 c4 18             	add    $0x18,%esp
	return ;
  8016dc:	90                   	nop
}
  8016dd:	c9                   	leave  
  8016de:	c3                   	ret    

008016df <chktst>:
void chktst(uint32 n)
{
  8016df:	55                   	push   %ebp
  8016e0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8016e2:	6a 00                	push   $0x0
  8016e4:	6a 00                	push   $0x0
  8016e6:	6a 00                	push   $0x0
  8016e8:	6a 00                	push   $0x0
  8016ea:	ff 75 08             	pushl  0x8(%ebp)
  8016ed:	6a 22                	push   $0x22
  8016ef:	e8 17 fc ff ff       	call   80130b <syscall>
  8016f4:	83 c4 18             	add    $0x18,%esp
	return ;
  8016f7:	90                   	nop
}
  8016f8:	c9                   	leave  
  8016f9:	c3                   	ret    

008016fa <inctst>:

void inctst()
{
  8016fa:	55                   	push   %ebp
  8016fb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  8016fd:	6a 00                	push   $0x0
  8016ff:	6a 00                	push   $0x0
  801701:	6a 00                	push   $0x0
  801703:	6a 00                	push   $0x0
  801705:	6a 00                	push   $0x0
  801707:	6a 23                	push   $0x23
  801709:	e8 fd fb ff ff       	call   80130b <syscall>
  80170e:	83 c4 18             	add    $0x18,%esp
	return ;
  801711:	90                   	nop
}
  801712:	c9                   	leave  
  801713:	c3                   	ret    

00801714 <gettst>:
uint32 gettst()
{
  801714:	55                   	push   %ebp
  801715:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801717:	6a 00                	push   $0x0
  801719:	6a 00                	push   $0x0
  80171b:	6a 00                	push   $0x0
  80171d:	6a 00                	push   $0x0
  80171f:	6a 00                	push   $0x0
  801721:	6a 24                	push   $0x24
  801723:	e8 e3 fb ff ff       	call   80130b <syscall>
  801728:	83 c4 18             	add    $0x18,%esp
}
  80172b:	c9                   	leave  
  80172c:	c3                   	ret    

0080172d <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  80172d:	55                   	push   %ebp
  80172e:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801730:	6a 00                	push   $0x0
  801732:	6a 00                	push   $0x0
  801734:	6a 00                	push   $0x0
  801736:	6a 00                	push   $0x0
  801738:	6a 00                	push   $0x0
  80173a:	6a 25                	push   $0x25
  80173c:	e8 ca fb ff ff       	call   80130b <syscall>
  801741:	83 c4 18             	add    $0x18,%esp
  801744:	a3 48 30 80 00       	mov    %eax,0x803048
	return uheapPlaceStrategy ;
  801749:	a1 48 30 80 00       	mov    0x803048,%eax
}
  80174e:	c9                   	leave  
  80174f:	c3                   	ret    

00801750 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801750:	55                   	push   %ebp
  801751:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801753:	8b 45 08             	mov    0x8(%ebp),%eax
  801756:	a3 48 30 80 00       	mov    %eax,0x803048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  80175b:	6a 00                	push   $0x0
  80175d:	6a 00                	push   $0x0
  80175f:	6a 00                	push   $0x0
  801761:	6a 00                	push   $0x0
  801763:	ff 75 08             	pushl  0x8(%ebp)
  801766:	6a 26                	push   $0x26
  801768:	e8 9e fb ff ff       	call   80130b <syscall>
  80176d:	83 c4 18             	add    $0x18,%esp
	return ;
  801770:	90                   	nop
}
  801771:	c9                   	leave  
  801772:	c3                   	ret    

00801773 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801773:	55                   	push   %ebp
  801774:	89 e5                	mov    %esp,%ebp
  801776:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801777:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80177a:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80177d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801780:	8b 45 08             	mov    0x8(%ebp),%eax
  801783:	6a 00                	push   $0x0
  801785:	53                   	push   %ebx
  801786:	51                   	push   %ecx
  801787:	52                   	push   %edx
  801788:	50                   	push   %eax
  801789:	6a 27                	push   $0x27
  80178b:	e8 7b fb ff ff       	call   80130b <syscall>
  801790:	83 c4 18             	add    $0x18,%esp
}
  801793:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801796:	c9                   	leave  
  801797:	c3                   	ret    

00801798 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801798:	55                   	push   %ebp
  801799:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  80179b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80179e:	8b 45 08             	mov    0x8(%ebp),%eax
  8017a1:	6a 00                	push   $0x0
  8017a3:	6a 00                	push   $0x0
  8017a5:	6a 00                	push   $0x0
  8017a7:	52                   	push   %edx
  8017a8:	50                   	push   %eax
  8017a9:	6a 28                	push   $0x28
  8017ab:	e8 5b fb ff ff       	call   80130b <syscall>
  8017b0:	83 c4 18             	add    $0x18,%esp
}
  8017b3:	c9                   	leave  
  8017b4:	c3                   	ret    

008017b5 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8017b5:	55                   	push   %ebp
  8017b6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8017b8:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8017bb:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017be:	8b 45 08             	mov    0x8(%ebp),%eax
  8017c1:	6a 00                	push   $0x0
  8017c3:	51                   	push   %ecx
  8017c4:	ff 75 10             	pushl  0x10(%ebp)
  8017c7:	52                   	push   %edx
  8017c8:	50                   	push   %eax
  8017c9:	6a 29                	push   $0x29
  8017cb:	e8 3b fb ff ff       	call   80130b <syscall>
  8017d0:	83 c4 18             	add    $0x18,%esp
}
  8017d3:	c9                   	leave  
  8017d4:	c3                   	ret    

008017d5 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8017d5:	55                   	push   %ebp
  8017d6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8017d8:	6a 00                	push   $0x0
  8017da:	6a 00                	push   $0x0
  8017dc:	ff 75 10             	pushl  0x10(%ebp)
  8017df:	ff 75 0c             	pushl  0xc(%ebp)
  8017e2:	ff 75 08             	pushl  0x8(%ebp)
  8017e5:	6a 12                	push   $0x12
  8017e7:	e8 1f fb ff ff       	call   80130b <syscall>
  8017ec:	83 c4 18             	add    $0x18,%esp
	return ;
  8017ef:	90                   	nop
}
  8017f0:	c9                   	leave  
  8017f1:	c3                   	ret    

008017f2 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  8017f2:	55                   	push   %ebp
  8017f3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  8017f5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017f8:	8b 45 08             	mov    0x8(%ebp),%eax
  8017fb:	6a 00                	push   $0x0
  8017fd:	6a 00                	push   $0x0
  8017ff:	6a 00                	push   $0x0
  801801:	52                   	push   %edx
  801802:	50                   	push   %eax
  801803:	6a 2a                	push   $0x2a
  801805:	e8 01 fb ff ff       	call   80130b <syscall>
  80180a:	83 c4 18             	add    $0x18,%esp
	return;
  80180d:	90                   	nop
}
  80180e:	c9                   	leave  
  80180f:	c3                   	ret    

00801810 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801810:	55                   	push   %ebp
  801811:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801813:	6a 00                	push   $0x0
  801815:	6a 00                	push   $0x0
  801817:	6a 00                	push   $0x0
  801819:	6a 00                	push   $0x0
  80181b:	6a 00                	push   $0x0
  80181d:	6a 2b                	push   $0x2b
  80181f:	e8 e7 fa ff ff       	call   80130b <syscall>
  801824:	83 c4 18             	add    $0x18,%esp
}
  801827:	c9                   	leave  
  801828:	c3                   	ret    

00801829 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801829:	55                   	push   %ebp
  80182a:	89 e5                	mov    %esp,%ebp
  80182c:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  80182f:	83 ec 04             	sub    $0x4,%esp
  801832:	68 e8 22 80 00       	push   $0x8022e8
  801837:	68 0a 01 00 00       	push   $0x10a
  80183c:	68 f8 22 80 00       	push   $0x8022f8
  801841:	e8 38 00 00 00       	call   80187e <_panic>

00801846 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801846:	55                   	push   %ebp
  801847:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801849:	6a 00                	push   $0x0
  80184b:	6a 00                	push   $0x0
  80184d:	6a 00                	push   $0x0
  80184f:	ff 75 0c             	pushl  0xc(%ebp)
  801852:	ff 75 08             	pushl  0x8(%ebp)
  801855:	6a 33                	push   $0x33
  801857:	e8 af fa ff ff       	call   80130b <syscall>
  80185c:	83 c4 18             	add    $0x18,%esp
	return;
  80185f:	90                   	nop
}
  801860:	c9                   	leave  
  801861:	c3                   	ret    

00801862 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801862:	55                   	push   %ebp
  801863:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801865:	6a 00                	push   $0x0
  801867:	6a 00                	push   $0x0
  801869:	6a 00                	push   $0x0
  80186b:	ff 75 0c             	pushl  0xc(%ebp)
  80186e:	ff 75 08             	pushl  0x8(%ebp)
  801871:	6a 34                	push   $0x34
  801873:	e8 93 fa ff ff       	call   80130b <syscall>
  801878:	83 c4 18             	add    $0x18,%esp
	return ;
  80187b:	90                   	nop
}
  80187c:	c9                   	leave  
  80187d:	c3                   	ret    

0080187e <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  80187e:	55                   	push   %ebp
  80187f:	89 e5                	mov    %esp,%ebp
  801881:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  801884:	8d 45 10             	lea    0x10(%ebp),%eax
  801887:	83 c0 04             	add    $0x4,%eax
  80188a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  80188d:	a1 2c 31 80 00       	mov    0x80312c,%eax
  801892:	85 c0                	test   %eax,%eax
  801894:	74 16                	je     8018ac <_panic+0x2e>
		cprintf("%s: ", argv0);
  801896:	a1 2c 31 80 00       	mov    0x80312c,%eax
  80189b:	83 ec 08             	sub    $0x8,%esp
  80189e:	50                   	push   %eax
  80189f:	68 08 23 80 00       	push   $0x802308
  8018a4:	e8 7d eb ff ff       	call   800426 <cprintf>
  8018a9:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8018ac:	a1 04 30 80 00       	mov    0x803004,%eax
  8018b1:	83 ec 0c             	sub    $0xc,%esp
  8018b4:	ff 75 0c             	pushl  0xc(%ebp)
  8018b7:	ff 75 08             	pushl  0x8(%ebp)
  8018ba:	50                   	push   %eax
  8018bb:	68 10 23 80 00       	push   $0x802310
  8018c0:	6a 74                	push   $0x74
  8018c2:	e8 8c eb ff ff       	call   800453 <cprintf_colored>
  8018c7:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8018ca:	8b 45 10             	mov    0x10(%ebp),%eax
  8018cd:	83 ec 08             	sub    $0x8,%esp
  8018d0:	ff 75 f4             	pushl  -0xc(%ebp)
  8018d3:	50                   	push   %eax
  8018d4:	e8 de ea ff ff       	call   8003b7 <vcprintf>
  8018d9:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8018dc:	83 ec 08             	sub    $0x8,%esp
  8018df:	6a 00                	push   $0x0
  8018e1:	68 38 23 80 00       	push   $0x802338
  8018e6:	e8 cc ea ff ff       	call   8003b7 <vcprintf>
  8018eb:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  8018ee:	e8 45 ea ff ff       	call   800338 <exit>

	// should not return here
	while (1) ;
  8018f3:	eb fe                	jmp    8018f3 <_panic+0x75>

008018f5 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  8018f5:	55                   	push   %ebp
  8018f6:	89 e5                	mov    %esp,%ebp
  8018f8:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  8018fb:	a1 20 30 80 00       	mov    0x803020,%eax
  801900:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801906:	8b 45 0c             	mov    0xc(%ebp),%eax
  801909:	39 c2                	cmp    %eax,%edx
  80190b:	74 14                	je     801921 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  80190d:	83 ec 04             	sub    $0x4,%esp
  801910:	68 3c 23 80 00       	push   $0x80233c
  801915:	6a 26                	push   $0x26
  801917:	68 88 23 80 00       	push   $0x802388
  80191c:	e8 5d ff ff ff       	call   80187e <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  801921:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  801928:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80192f:	e9 c5 00 00 00       	jmp    8019f9 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  801934:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801937:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80193e:	8b 45 08             	mov    0x8(%ebp),%eax
  801941:	01 d0                	add    %edx,%eax
  801943:	8b 00                	mov    (%eax),%eax
  801945:	85 c0                	test   %eax,%eax
  801947:	75 08                	jne    801951 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  801949:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  80194c:	e9 a5 00 00 00       	jmp    8019f6 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  801951:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801958:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  80195f:	eb 69                	jmp    8019ca <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  801961:	a1 20 30 80 00       	mov    0x803020,%eax
  801966:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  80196c:	8b 55 e8             	mov    -0x18(%ebp),%edx
  80196f:	89 d0                	mov    %edx,%eax
  801971:	01 c0                	add    %eax,%eax
  801973:	01 d0                	add    %edx,%eax
  801975:	c1 e0 03             	shl    $0x3,%eax
  801978:	01 c8                	add    %ecx,%eax
  80197a:	8a 40 04             	mov    0x4(%eax),%al
  80197d:	84 c0                	test   %al,%al
  80197f:	75 46                	jne    8019c7 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801981:	a1 20 30 80 00       	mov    0x803020,%eax
  801986:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  80198c:	8b 55 e8             	mov    -0x18(%ebp),%edx
  80198f:	89 d0                	mov    %edx,%eax
  801991:	01 c0                	add    %eax,%eax
  801993:	01 d0                	add    %edx,%eax
  801995:	c1 e0 03             	shl    $0x3,%eax
  801998:	01 c8                	add    %ecx,%eax
  80199a:	8b 00                	mov    (%eax),%eax
  80199c:	89 45 dc             	mov    %eax,-0x24(%ebp)
  80199f:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8019a2:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8019a7:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  8019a9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8019ac:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8019b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8019b6:	01 c8                	add    %ecx,%eax
  8019b8:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8019ba:	39 c2                	cmp    %eax,%edx
  8019bc:	75 09                	jne    8019c7 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  8019be:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  8019c5:	eb 15                	jmp    8019dc <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8019c7:	ff 45 e8             	incl   -0x18(%ebp)
  8019ca:	a1 20 30 80 00       	mov    0x803020,%eax
  8019cf:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8019d5:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8019d8:	39 c2                	cmp    %eax,%edx
  8019da:	77 85                	ja     801961 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  8019dc:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8019e0:	75 14                	jne    8019f6 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  8019e2:	83 ec 04             	sub    $0x4,%esp
  8019e5:	68 94 23 80 00       	push   $0x802394
  8019ea:	6a 3a                	push   $0x3a
  8019ec:	68 88 23 80 00       	push   $0x802388
  8019f1:	e8 88 fe ff ff       	call   80187e <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  8019f6:	ff 45 f0             	incl   -0x10(%ebp)
  8019f9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8019fc:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8019ff:	0f 8c 2f ff ff ff    	jl     801934 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  801a05:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801a0c:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  801a13:	eb 26                	jmp    801a3b <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  801a15:	a1 20 30 80 00       	mov    0x803020,%eax
  801a1a:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801a20:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801a23:	89 d0                	mov    %edx,%eax
  801a25:	01 c0                	add    %eax,%eax
  801a27:	01 d0                	add    %edx,%eax
  801a29:	c1 e0 03             	shl    $0x3,%eax
  801a2c:	01 c8                	add    %ecx,%eax
  801a2e:	8a 40 04             	mov    0x4(%eax),%al
  801a31:	3c 01                	cmp    $0x1,%al
  801a33:	75 03                	jne    801a38 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  801a35:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801a38:	ff 45 e0             	incl   -0x20(%ebp)
  801a3b:	a1 20 30 80 00       	mov    0x803020,%eax
  801a40:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801a46:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a49:	39 c2                	cmp    %eax,%edx
  801a4b:	77 c8                	ja     801a15 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  801a4d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a50:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  801a53:	74 14                	je     801a69 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  801a55:	83 ec 04             	sub    $0x4,%esp
  801a58:	68 e8 23 80 00       	push   $0x8023e8
  801a5d:	6a 44                	push   $0x44
  801a5f:	68 88 23 80 00       	push   $0x802388
  801a64:	e8 15 fe ff ff       	call   80187e <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  801a69:	90                   	nop
  801a6a:	c9                   	leave  
  801a6b:	c3                   	ret    

00801a6c <__udivdi3>:
  801a6c:	55                   	push   %ebp
  801a6d:	57                   	push   %edi
  801a6e:	56                   	push   %esi
  801a6f:	53                   	push   %ebx
  801a70:	83 ec 1c             	sub    $0x1c,%esp
  801a73:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801a77:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801a7b:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801a7f:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801a83:	89 ca                	mov    %ecx,%edx
  801a85:	89 f8                	mov    %edi,%eax
  801a87:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801a8b:	85 f6                	test   %esi,%esi
  801a8d:	75 2d                	jne    801abc <__udivdi3+0x50>
  801a8f:	39 cf                	cmp    %ecx,%edi
  801a91:	77 65                	ja     801af8 <__udivdi3+0x8c>
  801a93:	89 fd                	mov    %edi,%ebp
  801a95:	85 ff                	test   %edi,%edi
  801a97:	75 0b                	jne    801aa4 <__udivdi3+0x38>
  801a99:	b8 01 00 00 00       	mov    $0x1,%eax
  801a9e:	31 d2                	xor    %edx,%edx
  801aa0:	f7 f7                	div    %edi
  801aa2:	89 c5                	mov    %eax,%ebp
  801aa4:	31 d2                	xor    %edx,%edx
  801aa6:	89 c8                	mov    %ecx,%eax
  801aa8:	f7 f5                	div    %ebp
  801aaa:	89 c1                	mov    %eax,%ecx
  801aac:	89 d8                	mov    %ebx,%eax
  801aae:	f7 f5                	div    %ebp
  801ab0:	89 cf                	mov    %ecx,%edi
  801ab2:	89 fa                	mov    %edi,%edx
  801ab4:	83 c4 1c             	add    $0x1c,%esp
  801ab7:	5b                   	pop    %ebx
  801ab8:	5e                   	pop    %esi
  801ab9:	5f                   	pop    %edi
  801aba:	5d                   	pop    %ebp
  801abb:	c3                   	ret    
  801abc:	39 ce                	cmp    %ecx,%esi
  801abe:	77 28                	ja     801ae8 <__udivdi3+0x7c>
  801ac0:	0f bd fe             	bsr    %esi,%edi
  801ac3:	83 f7 1f             	xor    $0x1f,%edi
  801ac6:	75 40                	jne    801b08 <__udivdi3+0x9c>
  801ac8:	39 ce                	cmp    %ecx,%esi
  801aca:	72 0a                	jb     801ad6 <__udivdi3+0x6a>
  801acc:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801ad0:	0f 87 9e 00 00 00    	ja     801b74 <__udivdi3+0x108>
  801ad6:	b8 01 00 00 00       	mov    $0x1,%eax
  801adb:	89 fa                	mov    %edi,%edx
  801add:	83 c4 1c             	add    $0x1c,%esp
  801ae0:	5b                   	pop    %ebx
  801ae1:	5e                   	pop    %esi
  801ae2:	5f                   	pop    %edi
  801ae3:	5d                   	pop    %ebp
  801ae4:	c3                   	ret    
  801ae5:	8d 76 00             	lea    0x0(%esi),%esi
  801ae8:	31 ff                	xor    %edi,%edi
  801aea:	31 c0                	xor    %eax,%eax
  801aec:	89 fa                	mov    %edi,%edx
  801aee:	83 c4 1c             	add    $0x1c,%esp
  801af1:	5b                   	pop    %ebx
  801af2:	5e                   	pop    %esi
  801af3:	5f                   	pop    %edi
  801af4:	5d                   	pop    %ebp
  801af5:	c3                   	ret    
  801af6:	66 90                	xchg   %ax,%ax
  801af8:	89 d8                	mov    %ebx,%eax
  801afa:	f7 f7                	div    %edi
  801afc:	31 ff                	xor    %edi,%edi
  801afe:	89 fa                	mov    %edi,%edx
  801b00:	83 c4 1c             	add    $0x1c,%esp
  801b03:	5b                   	pop    %ebx
  801b04:	5e                   	pop    %esi
  801b05:	5f                   	pop    %edi
  801b06:	5d                   	pop    %ebp
  801b07:	c3                   	ret    
  801b08:	bd 20 00 00 00       	mov    $0x20,%ebp
  801b0d:	89 eb                	mov    %ebp,%ebx
  801b0f:	29 fb                	sub    %edi,%ebx
  801b11:	89 f9                	mov    %edi,%ecx
  801b13:	d3 e6                	shl    %cl,%esi
  801b15:	89 c5                	mov    %eax,%ebp
  801b17:	88 d9                	mov    %bl,%cl
  801b19:	d3 ed                	shr    %cl,%ebp
  801b1b:	89 e9                	mov    %ebp,%ecx
  801b1d:	09 f1                	or     %esi,%ecx
  801b1f:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801b23:	89 f9                	mov    %edi,%ecx
  801b25:	d3 e0                	shl    %cl,%eax
  801b27:	89 c5                	mov    %eax,%ebp
  801b29:	89 d6                	mov    %edx,%esi
  801b2b:	88 d9                	mov    %bl,%cl
  801b2d:	d3 ee                	shr    %cl,%esi
  801b2f:	89 f9                	mov    %edi,%ecx
  801b31:	d3 e2                	shl    %cl,%edx
  801b33:	8b 44 24 08          	mov    0x8(%esp),%eax
  801b37:	88 d9                	mov    %bl,%cl
  801b39:	d3 e8                	shr    %cl,%eax
  801b3b:	09 c2                	or     %eax,%edx
  801b3d:	89 d0                	mov    %edx,%eax
  801b3f:	89 f2                	mov    %esi,%edx
  801b41:	f7 74 24 0c          	divl   0xc(%esp)
  801b45:	89 d6                	mov    %edx,%esi
  801b47:	89 c3                	mov    %eax,%ebx
  801b49:	f7 e5                	mul    %ebp
  801b4b:	39 d6                	cmp    %edx,%esi
  801b4d:	72 19                	jb     801b68 <__udivdi3+0xfc>
  801b4f:	74 0b                	je     801b5c <__udivdi3+0xf0>
  801b51:	89 d8                	mov    %ebx,%eax
  801b53:	31 ff                	xor    %edi,%edi
  801b55:	e9 58 ff ff ff       	jmp    801ab2 <__udivdi3+0x46>
  801b5a:	66 90                	xchg   %ax,%ax
  801b5c:	8b 54 24 08          	mov    0x8(%esp),%edx
  801b60:	89 f9                	mov    %edi,%ecx
  801b62:	d3 e2                	shl    %cl,%edx
  801b64:	39 c2                	cmp    %eax,%edx
  801b66:	73 e9                	jae    801b51 <__udivdi3+0xe5>
  801b68:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801b6b:	31 ff                	xor    %edi,%edi
  801b6d:	e9 40 ff ff ff       	jmp    801ab2 <__udivdi3+0x46>
  801b72:	66 90                	xchg   %ax,%ax
  801b74:	31 c0                	xor    %eax,%eax
  801b76:	e9 37 ff ff ff       	jmp    801ab2 <__udivdi3+0x46>
  801b7b:	90                   	nop

00801b7c <__umoddi3>:
  801b7c:	55                   	push   %ebp
  801b7d:	57                   	push   %edi
  801b7e:	56                   	push   %esi
  801b7f:	53                   	push   %ebx
  801b80:	83 ec 1c             	sub    $0x1c,%esp
  801b83:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801b87:	8b 74 24 34          	mov    0x34(%esp),%esi
  801b8b:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801b8f:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801b93:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801b97:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801b9b:	89 f3                	mov    %esi,%ebx
  801b9d:	89 fa                	mov    %edi,%edx
  801b9f:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801ba3:	89 34 24             	mov    %esi,(%esp)
  801ba6:	85 c0                	test   %eax,%eax
  801ba8:	75 1a                	jne    801bc4 <__umoddi3+0x48>
  801baa:	39 f7                	cmp    %esi,%edi
  801bac:	0f 86 a2 00 00 00    	jbe    801c54 <__umoddi3+0xd8>
  801bb2:	89 c8                	mov    %ecx,%eax
  801bb4:	89 f2                	mov    %esi,%edx
  801bb6:	f7 f7                	div    %edi
  801bb8:	89 d0                	mov    %edx,%eax
  801bba:	31 d2                	xor    %edx,%edx
  801bbc:	83 c4 1c             	add    $0x1c,%esp
  801bbf:	5b                   	pop    %ebx
  801bc0:	5e                   	pop    %esi
  801bc1:	5f                   	pop    %edi
  801bc2:	5d                   	pop    %ebp
  801bc3:	c3                   	ret    
  801bc4:	39 f0                	cmp    %esi,%eax
  801bc6:	0f 87 ac 00 00 00    	ja     801c78 <__umoddi3+0xfc>
  801bcc:	0f bd e8             	bsr    %eax,%ebp
  801bcf:	83 f5 1f             	xor    $0x1f,%ebp
  801bd2:	0f 84 ac 00 00 00    	je     801c84 <__umoddi3+0x108>
  801bd8:	bf 20 00 00 00       	mov    $0x20,%edi
  801bdd:	29 ef                	sub    %ebp,%edi
  801bdf:	89 fe                	mov    %edi,%esi
  801be1:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801be5:	89 e9                	mov    %ebp,%ecx
  801be7:	d3 e0                	shl    %cl,%eax
  801be9:	89 d7                	mov    %edx,%edi
  801beb:	89 f1                	mov    %esi,%ecx
  801bed:	d3 ef                	shr    %cl,%edi
  801bef:	09 c7                	or     %eax,%edi
  801bf1:	89 e9                	mov    %ebp,%ecx
  801bf3:	d3 e2                	shl    %cl,%edx
  801bf5:	89 14 24             	mov    %edx,(%esp)
  801bf8:	89 d8                	mov    %ebx,%eax
  801bfa:	d3 e0                	shl    %cl,%eax
  801bfc:	89 c2                	mov    %eax,%edx
  801bfe:	8b 44 24 08          	mov    0x8(%esp),%eax
  801c02:	d3 e0                	shl    %cl,%eax
  801c04:	89 44 24 04          	mov    %eax,0x4(%esp)
  801c08:	8b 44 24 08          	mov    0x8(%esp),%eax
  801c0c:	89 f1                	mov    %esi,%ecx
  801c0e:	d3 e8                	shr    %cl,%eax
  801c10:	09 d0                	or     %edx,%eax
  801c12:	d3 eb                	shr    %cl,%ebx
  801c14:	89 da                	mov    %ebx,%edx
  801c16:	f7 f7                	div    %edi
  801c18:	89 d3                	mov    %edx,%ebx
  801c1a:	f7 24 24             	mull   (%esp)
  801c1d:	89 c6                	mov    %eax,%esi
  801c1f:	89 d1                	mov    %edx,%ecx
  801c21:	39 d3                	cmp    %edx,%ebx
  801c23:	0f 82 87 00 00 00    	jb     801cb0 <__umoddi3+0x134>
  801c29:	0f 84 91 00 00 00    	je     801cc0 <__umoddi3+0x144>
  801c2f:	8b 54 24 04          	mov    0x4(%esp),%edx
  801c33:	29 f2                	sub    %esi,%edx
  801c35:	19 cb                	sbb    %ecx,%ebx
  801c37:	89 d8                	mov    %ebx,%eax
  801c39:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801c3d:	d3 e0                	shl    %cl,%eax
  801c3f:	89 e9                	mov    %ebp,%ecx
  801c41:	d3 ea                	shr    %cl,%edx
  801c43:	09 d0                	or     %edx,%eax
  801c45:	89 e9                	mov    %ebp,%ecx
  801c47:	d3 eb                	shr    %cl,%ebx
  801c49:	89 da                	mov    %ebx,%edx
  801c4b:	83 c4 1c             	add    $0x1c,%esp
  801c4e:	5b                   	pop    %ebx
  801c4f:	5e                   	pop    %esi
  801c50:	5f                   	pop    %edi
  801c51:	5d                   	pop    %ebp
  801c52:	c3                   	ret    
  801c53:	90                   	nop
  801c54:	89 fd                	mov    %edi,%ebp
  801c56:	85 ff                	test   %edi,%edi
  801c58:	75 0b                	jne    801c65 <__umoddi3+0xe9>
  801c5a:	b8 01 00 00 00       	mov    $0x1,%eax
  801c5f:	31 d2                	xor    %edx,%edx
  801c61:	f7 f7                	div    %edi
  801c63:	89 c5                	mov    %eax,%ebp
  801c65:	89 f0                	mov    %esi,%eax
  801c67:	31 d2                	xor    %edx,%edx
  801c69:	f7 f5                	div    %ebp
  801c6b:	89 c8                	mov    %ecx,%eax
  801c6d:	f7 f5                	div    %ebp
  801c6f:	89 d0                	mov    %edx,%eax
  801c71:	e9 44 ff ff ff       	jmp    801bba <__umoddi3+0x3e>
  801c76:	66 90                	xchg   %ax,%ax
  801c78:	89 c8                	mov    %ecx,%eax
  801c7a:	89 f2                	mov    %esi,%edx
  801c7c:	83 c4 1c             	add    $0x1c,%esp
  801c7f:	5b                   	pop    %ebx
  801c80:	5e                   	pop    %esi
  801c81:	5f                   	pop    %edi
  801c82:	5d                   	pop    %ebp
  801c83:	c3                   	ret    
  801c84:	3b 04 24             	cmp    (%esp),%eax
  801c87:	72 06                	jb     801c8f <__umoddi3+0x113>
  801c89:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801c8d:	77 0f                	ja     801c9e <__umoddi3+0x122>
  801c8f:	89 f2                	mov    %esi,%edx
  801c91:	29 f9                	sub    %edi,%ecx
  801c93:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801c97:	89 14 24             	mov    %edx,(%esp)
  801c9a:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801c9e:	8b 44 24 04          	mov    0x4(%esp),%eax
  801ca2:	8b 14 24             	mov    (%esp),%edx
  801ca5:	83 c4 1c             	add    $0x1c,%esp
  801ca8:	5b                   	pop    %ebx
  801ca9:	5e                   	pop    %esi
  801caa:	5f                   	pop    %edi
  801cab:	5d                   	pop    %ebp
  801cac:	c3                   	ret    
  801cad:	8d 76 00             	lea    0x0(%esi),%esi
  801cb0:	2b 04 24             	sub    (%esp),%eax
  801cb3:	19 fa                	sbb    %edi,%edx
  801cb5:	89 d1                	mov    %edx,%ecx
  801cb7:	89 c6                	mov    %eax,%esi
  801cb9:	e9 71 ff ff ff       	jmp    801c2f <__umoddi3+0xb3>
  801cbe:	66 90                	xchg   %ax,%ax
  801cc0:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801cc4:	72 ea                	jb     801cb0 <__umoddi3+0x134>
  801cc6:	89 d9                	mov    %ebx,%ecx
  801cc8:	e9 62 ff ff ff       	jmp    801c2f <__umoddi3+0xb3>
