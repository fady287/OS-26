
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
  80006c:	68 c0 1c 80 00       	push   $0x801cc0
  800071:	e8 06 04 00 00       	call   80047c <atomic_cprintf>
  800076:	83 c4 10             	add    $0x10,%esp
	//To indicate that it's completed successfully
	inctst();
  800079:	e8 60 16 00 00       	call   8016de <inctst>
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
  8000d5:	e8 fc 14 00 00       	call   8015d6 <sys_getenvindex>
  8000da:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  8000dd:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8000e0:	89 d0                	mov    %edx,%eax
  8000e2:	c1 e0 03             	shl    $0x3,%eax
  8000e5:	01 d0                	add    %edx,%eax
  8000e7:	c1 e0 07             	shl    $0x7,%eax
  8000ea:	01 d0                	add    %edx,%eax
  8000ec:	c1 e0 02             	shl    $0x2,%eax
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
  80013a:	0f 84 b8 01 00 00    	je     8002f8 <libmain+0x22f>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800140:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800146:	bb 14 1e 80 00       	mov    $0x801e14,%ebx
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
  80017e:	e8 53 16 00 00       	call   8017d6 <sys_utilities>
  800183:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800186:	e8 d3 11 00 00       	call   80135e <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80018b:	83 ec 0c             	sub    $0xc,%esp
  80018e:	68 f0 1c 80 00       	push   $0x801cf0
  800193:	e8 72 02 00 00       	call   80040a <cprintf>
  800198:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80019b:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80019e:	85 c0                	test   %eax,%eax
  8001a0:	74 58                	je     8001fa <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8001a2:	e8 4d 16 00 00       	call   8017f4 <sys_get_optimal_num_faults>
  8001a7:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8001aa:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8001b0:	bb 78 1e 80 00       	mov    $0x801e78,%ebx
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
  8001dd:	e8 f4 15 00 00       	call   8017d6 <sys_utilities>
  8001e2:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8001e5:	83 ec 08             	sub    $0x8,%esp
  8001e8:	ff 75 dc             	pushl  -0x24(%ebp)
  8001eb:	68 18 1d 80 00       	push   $0x801d18
  8001f0:	e8 15 02 00 00       	call   80040a <cprintf>
  8001f5:	83 c4 10             	add    $0x10,%esp
  8001f8:	eb 59                	jmp    800253 <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8001fa:	a1 20 30 80 00       	mov    0x803020,%eax
  8001ff:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  800205:	a1 20 30 80 00       	mov    0x803020,%eax
  80020a:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800210:	83 ec 04             	sub    $0x4,%esp
  800213:	52                   	push   %edx
  800214:	50                   	push   %eax
  800215:	68 3c 1d 80 00       	push   $0x801d3c
  80021a:	e8 eb 01 00 00       	call   80040a <cprintf>
  80021f:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800222:	a1 20 30 80 00       	mov    0x803020,%eax
  800227:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  80022d:	a1 20 30 80 00       	mov    0x803020,%eax
  800232:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  800238:	a1 20 30 80 00       	mov    0x803020,%eax
  80023d:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  800243:	51                   	push   %ecx
  800244:	52                   	push   %edx
  800245:	50                   	push   %eax
  800246:	68 64 1d 80 00       	push   $0x801d64
  80024b:	e8 ba 01 00 00       	call   80040a <cprintf>
  800250:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  800253:	a1 20 30 80 00       	mov    0x803020,%eax
  800258:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  80025e:	83 ec 08             	sub    $0x8,%esp
  800261:	50                   	push   %eax
  800262:	68 bc 1d 80 00       	push   $0x801dbc
  800267:	e8 9e 01 00 00       	call   80040a <cprintf>
  80026c:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  80026f:	83 ec 0c             	sub    $0xc,%esp
  800272:	68 d0 1d 80 00       	push   $0x801dd0
  800277:	e8 8e 01 00 00       	call   80040a <cprintf>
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
  8002a1:	68 e7 1d 80 00       	push   $0x801de7
  8002a6:	e8 5f 01 00 00       	call   80040a <cprintf>
  8002ab:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8002ae:	ff 45 e4             	incl   -0x1c(%ebp)
  8002b1:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8002b5:	7e d1                	jle    800288 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  8002b7:	83 ec 0c             	sub    $0xc,%esp
  8002ba:	68 f6 1d 80 00       	push   $0x801df6
  8002bf:	e8 46 01 00 00       	call   80040a <cprintf>
  8002c4:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  8002c7:	a1 20 30 80 00       	mov    0x803020,%eax
  8002cc:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  8002d2:	83 ec 08             	sub    $0x8,%esp
  8002d5:	50                   	push   %eax
  8002d6:	68 fa 1d 80 00       	push   $0x801dfa
  8002db:	e8 2a 01 00 00       	call   80040a <cprintf>
  8002e0:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8002e3:	83 ec 0c             	sub    $0xc,%esp
  8002e6:	68 f0 1c 80 00       	push   $0x801cf0
  8002eb:	e8 1a 01 00 00       	call   80040a <cprintf>
  8002f0:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8002f3:	e8 80 10 00 00       	call   801378 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8002f8:	e8 1f 00 00 00       	call   80031c <exit>
}
  8002fd:	90                   	nop
  8002fe:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800301:	5b                   	pop    %ebx
  800302:	5e                   	pop    %esi
  800303:	5f                   	pop    %edi
  800304:	5d                   	pop    %ebp
  800305:	c3                   	ret    

00800306 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800306:	55                   	push   %ebp
  800307:	89 e5                	mov    %esp,%ebp
  800309:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  80030c:	83 ec 0c             	sub    $0xc,%esp
  80030f:	6a 00                	push   $0x0
  800311:	e8 8c 12 00 00       	call   8015a2 <sys_destroy_env>
  800316:	83 c4 10             	add    $0x10,%esp
}
  800319:	90                   	nop
  80031a:	c9                   	leave  
  80031b:	c3                   	ret    

0080031c <exit>:

void
exit(void)
{
  80031c:	55                   	push   %ebp
  80031d:	89 e5                	mov    %esp,%ebp
  80031f:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800322:	e8 e1 12 00 00       	call   801608 <sys_exit_env>
}
  800327:	90                   	nop
  800328:	c9                   	leave  
  800329:	c3                   	ret    

0080032a <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  80032a:	55                   	push   %ebp
  80032b:	89 e5                	mov    %esp,%ebp
  80032d:	53                   	push   %ebx
  80032e:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800331:	8b 45 0c             	mov    0xc(%ebp),%eax
  800334:	8b 00                	mov    (%eax),%eax
  800336:	8d 48 01             	lea    0x1(%eax),%ecx
  800339:	8b 55 0c             	mov    0xc(%ebp),%edx
  80033c:	89 0a                	mov    %ecx,(%edx)
  80033e:	8b 55 08             	mov    0x8(%ebp),%edx
  800341:	88 d1                	mov    %dl,%cl
  800343:	8b 55 0c             	mov    0xc(%ebp),%edx
  800346:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  80034a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80034d:	8b 00                	mov    (%eax),%eax
  80034f:	3d ff 00 00 00       	cmp    $0xff,%eax
  800354:	75 30                	jne    800386 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800356:	8b 15 a8 31 a0 00    	mov    0xa031a8,%edx
  80035c:	a0 40 30 80 00       	mov    0x803040,%al
  800361:	0f b6 c0             	movzbl %al,%eax
  800364:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800367:	8b 09                	mov    (%ecx),%ecx
  800369:	89 cb                	mov    %ecx,%ebx
  80036b:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80036e:	83 c1 08             	add    $0x8,%ecx
  800371:	52                   	push   %edx
  800372:	50                   	push   %eax
  800373:	53                   	push   %ebx
  800374:	51                   	push   %ecx
  800375:	e8 a0 0f 00 00       	call   80131a <sys_cputs>
  80037a:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  80037d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800380:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800386:	8b 45 0c             	mov    0xc(%ebp),%eax
  800389:	8b 40 04             	mov    0x4(%eax),%eax
  80038c:	8d 50 01             	lea    0x1(%eax),%edx
  80038f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800392:	89 50 04             	mov    %edx,0x4(%eax)
}
  800395:	90                   	nop
  800396:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800399:	c9                   	leave  
  80039a:	c3                   	ret    

0080039b <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  80039b:	55                   	push   %ebp
  80039c:	89 e5                	mov    %esp,%ebp
  80039e:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  8003a4:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  8003ab:	00 00 00 
	b.cnt = 0;
  8003ae:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  8003b5:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  8003b8:	ff 75 0c             	pushl  0xc(%ebp)
  8003bb:	ff 75 08             	pushl  0x8(%ebp)
  8003be:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8003c4:	50                   	push   %eax
  8003c5:	68 2a 03 80 00       	push   $0x80032a
  8003ca:	e8 5a 02 00 00       	call   800629 <vprintfmt>
  8003cf:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  8003d2:	8b 15 a8 31 a0 00    	mov    0xa031a8,%edx
  8003d8:	a0 40 30 80 00       	mov    0x803040,%al
  8003dd:	0f b6 c0             	movzbl %al,%eax
  8003e0:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  8003e6:	52                   	push   %edx
  8003e7:	50                   	push   %eax
  8003e8:	51                   	push   %ecx
  8003e9:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8003ef:	83 c0 08             	add    $0x8,%eax
  8003f2:	50                   	push   %eax
  8003f3:	e8 22 0f 00 00       	call   80131a <sys_cputs>
  8003f8:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8003fb:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  800402:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800408:	c9                   	leave  
  800409:	c3                   	ret    

0080040a <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  80040a:	55                   	push   %ebp
  80040b:	89 e5                	mov    %esp,%ebp
  80040d:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800410:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  800417:	8d 45 0c             	lea    0xc(%ebp),%eax
  80041a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  80041d:	8b 45 08             	mov    0x8(%ebp),%eax
  800420:	83 ec 08             	sub    $0x8,%esp
  800423:	ff 75 f4             	pushl  -0xc(%ebp)
  800426:	50                   	push   %eax
  800427:	e8 6f ff ff ff       	call   80039b <vcprintf>
  80042c:	83 c4 10             	add    $0x10,%esp
  80042f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800432:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800435:	c9                   	leave  
  800436:	c3                   	ret    

00800437 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800437:	55                   	push   %ebp
  800438:	89 e5                	mov    %esp,%ebp
  80043a:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80043d:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800444:	8b 45 08             	mov    0x8(%ebp),%eax
  800447:	c1 e0 08             	shl    $0x8,%eax
  80044a:	a3 a8 31 a0 00       	mov    %eax,0xa031a8
	va_start(ap, fmt);
  80044f:	8d 45 0c             	lea    0xc(%ebp),%eax
  800452:	83 c0 04             	add    $0x4,%eax
  800455:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800458:	8b 45 0c             	mov    0xc(%ebp),%eax
  80045b:	83 ec 08             	sub    $0x8,%esp
  80045e:	ff 75 f4             	pushl  -0xc(%ebp)
  800461:	50                   	push   %eax
  800462:	e8 34 ff ff ff       	call   80039b <vcprintf>
  800467:	83 c4 10             	add    $0x10,%esp
  80046a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  80046d:	c7 05 a8 31 a0 00 00 	movl   $0x700,0xa031a8
  800474:	07 00 00 

	return cnt;
  800477:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80047a:	c9                   	leave  
  80047b:	c3                   	ret    

0080047c <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  80047c:	55                   	push   %ebp
  80047d:	89 e5                	mov    %esp,%ebp
  80047f:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800482:	e8 d7 0e 00 00       	call   80135e <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800487:	8d 45 0c             	lea    0xc(%ebp),%eax
  80048a:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  80048d:	8b 45 08             	mov    0x8(%ebp),%eax
  800490:	83 ec 08             	sub    $0x8,%esp
  800493:	ff 75 f4             	pushl  -0xc(%ebp)
  800496:	50                   	push   %eax
  800497:	e8 ff fe ff ff       	call   80039b <vcprintf>
  80049c:	83 c4 10             	add    $0x10,%esp
  80049f:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  8004a2:	e8 d1 0e 00 00       	call   801378 <sys_unlock_cons>
	return cnt;
  8004a7:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8004aa:	c9                   	leave  
  8004ab:	c3                   	ret    

008004ac <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  8004ac:	55                   	push   %ebp
  8004ad:	89 e5                	mov    %esp,%ebp
  8004af:	53                   	push   %ebx
  8004b0:	83 ec 14             	sub    $0x14,%esp
  8004b3:	8b 45 10             	mov    0x10(%ebp),%eax
  8004b6:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8004b9:	8b 45 14             	mov    0x14(%ebp),%eax
  8004bc:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  8004bf:	8b 45 18             	mov    0x18(%ebp),%eax
  8004c2:	ba 00 00 00 00       	mov    $0x0,%edx
  8004c7:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8004ca:	77 55                	ja     800521 <printnum+0x75>
  8004cc:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8004cf:	72 05                	jb     8004d6 <printnum+0x2a>
  8004d1:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8004d4:	77 4b                	ja     800521 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  8004d6:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8004d9:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8004dc:	8b 45 18             	mov    0x18(%ebp),%eax
  8004df:	ba 00 00 00 00       	mov    $0x0,%edx
  8004e4:	52                   	push   %edx
  8004e5:	50                   	push   %eax
  8004e6:	ff 75 f4             	pushl  -0xc(%ebp)
  8004e9:	ff 75 f0             	pushl  -0x10(%ebp)
  8004ec:	e8 5f 15 00 00       	call   801a50 <__udivdi3>
  8004f1:	83 c4 10             	add    $0x10,%esp
  8004f4:	83 ec 04             	sub    $0x4,%esp
  8004f7:	ff 75 20             	pushl  0x20(%ebp)
  8004fa:	53                   	push   %ebx
  8004fb:	ff 75 18             	pushl  0x18(%ebp)
  8004fe:	52                   	push   %edx
  8004ff:	50                   	push   %eax
  800500:	ff 75 0c             	pushl  0xc(%ebp)
  800503:	ff 75 08             	pushl  0x8(%ebp)
  800506:	e8 a1 ff ff ff       	call   8004ac <printnum>
  80050b:	83 c4 20             	add    $0x20,%esp
  80050e:	eb 1a                	jmp    80052a <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800510:	83 ec 08             	sub    $0x8,%esp
  800513:	ff 75 0c             	pushl  0xc(%ebp)
  800516:	ff 75 20             	pushl  0x20(%ebp)
  800519:	8b 45 08             	mov    0x8(%ebp),%eax
  80051c:	ff d0                	call   *%eax
  80051e:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800521:	ff 4d 1c             	decl   0x1c(%ebp)
  800524:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800528:	7f e6                	jg     800510 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  80052a:	8b 4d 18             	mov    0x18(%ebp),%ecx
  80052d:	bb 00 00 00 00       	mov    $0x0,%ebx
  800532:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800535:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800538:	53                   	push   %ebx
  800539:	51                   	push   %ecx
  80053a:	52                   	push   %edx
  80053b:	50                   	push   %eax
  80053c:	e8 1f 16 00 00       	call   801b60 <__umoddi3>
  800541:	83 c4 10             	add    $0x10,%esp
  800544:	05 f4 20 80 00       	add    $0x8020f4,%eax
  800549:	8a 00                	mov    (%eax),%al
  80054b:	0f be c0             	movsbl %al,%eax
  80054e:	83 ec 08             	sub    $0x8,%esp
  800551:	ff 75 0c             	pushl  0xc(%ebp)
  800554:	50                   	push   %eax
  800555:	8b 45 08             	mov    0x8(%ebp),%eax
  800558:	ff d0                	call   *%eax
  80055a:	83 c4 10             	add    $0x10,%esp
}
  80055d:	90                   	nop
  80055e:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800561:	c9                   	leave  
  800562:	c3                   	ret    

00800563 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800563:	55                   	push   %ebp
  800564:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800566:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80056a:	7e 1c                	jle    800588 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  80056c:	8b 45 08             	mov    0x8(%ebp),%eax
  80056f:	8b 00                	mov    (%eax),%eax
  800571:	8d 50 08             	lea    0x8(%eax),%edx
  800574:	8b 45 08             	mov    0x8(%ebp),%eax
  800577:	89 10                	mov    %edx,(%eax)
  800579:	8b 45 08             	mov    0x8(%ebp),%eax
  80057c:	8b 00                	mov    (%eax),%eax
  80057e:	83 e8 08             	sub    $0x8,%eax
  800581:	8b 50 04             	mov    0x4(%eax),%edx
  800584:	8b 00                	mov    (%eax),%eax
  800586:	eb 40                	jmp    8005c8 <getuint+0x65>
	else if (lflag)
  800588:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80058c:	74 1e                	je     8005ac <getuint+0x49>
		return va_arg(*ap, unsigned long);
  80058e:	8b 45 08             	mov    0x8(%ebp),%eax
  800591:	8b 00                	mov    (%eax),%eax
  800593:	8d 50 04             	lea    0x4(%eax),%edx
  800596:	8b 45 08             	mov    0x8(%ebp),%eax
  800599:	89 10                	mov    %edx,(%eax)
  80059b:	8b 45 08             	mov    0x8(%ebp),%eax
  80059e:	8b 00                	mov    (%eax),%eax
  8005a0:	83 e8 04             	sub    $0x4,%eax
  8005a3:	8b 00                	mov    (%eax),%eax
  8005a5:	ba 00 00 00 00       	mov    $0x0,%edx
  8005aa:	eb 1c                	jmp    8005c8 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  8005ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8005af:	8b 00                	mov    (%eax),%eax
  8005b1:	8d 50 04             	lea    0x4(%eax),%edx
  8005b4:	8b 45 08             	mov    0x8(%ebp),%eax
  8005b7:	89 10                	mov    %edx,(%eax)
  8005b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8005bc:	8b 00                	mov    (%eax),%eax
  8005be:	83 e8 04             	sub    $0x4,%eax
  8005c1:	8b 00                	mov    (%eax),%eax
  8005c3:	ba 00 00 00 00       	mov    $0x0,%edx
}
  8005c8:	5d                   	pop    %ebp
  8005c9:	c3                   	ret    

008005ca <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  8005ca:	55                   	push   %ebp
  8005cb:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8005cd:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8005d1:	7e 1c                	jle    8005ef <getint+0x25>
		return va_arg(*ap, long long);
  8005d3:	8b 45 08             	mov    0x8(%ebp),%eax
  8005d6:	8b 00                	mov    (%eax),%eax
  8005d8:	8d 50 08             	lea    0x8(%eax),%edx
  8005db:	8b 45 08             	mov    0x8(%ebp),%eax
  8005de:	89 10                	mov    %edx,(%eax)
  8005e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8005e3:	8b 00                	mov    (%eax),%eax
  8005e5:	83 e8 08             	sub    $0x8,%eax
  8005e8:	8b 50 04             	mov    0x4(%eax),%edx
  8005eb:	8b 00                	mov    (%eax),%eax
  8005ed:	eb 38                	jmp    800627 <getint+0x5d>
	else if (lflag)
  8005ef:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8005f3:	74 1a                	je     80060f <getint+0x45>
		return va_arg(*ap, long);
  8005f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8005f8:	8b 00                	mov    (%eax),%eax
  8005fa:	8d 50 04             	lea    0x4(%eax),%edx
  8005fd:	8b 45 08             	mov    0x8(%ebp),%eax
  800600:	89 10                	mov    %edx,(%eax)
  800602:	8b 45 08             	mov    0x8(%ebp),%eax
  800605:	8b 00                	mov    (%eax),%eax
  800607:	83 e8 04             	sub    $0x4,%eax
  80060a:	8b 00                	mov    (%eax),%eax
  80060c:	99                   	cltd   
  80060d:	eb 18                	jmp    800627 <getint+0x5d>
	else
		return va_arg(*ap, int);
  80060f:	8b 45 08             	mov    0x8(%ebp),%eax
  800612:	8b 00                	mov    (%eax),%eax
  800614:	8d 50 04             	lea    0x4(%eax),%edx
  800617:	8b 45 08             	mov    0x8(%ebp),%eax
  80061a:	89 10                	mov    %edx,(%eax)
  80061c:	8b 45 08             	mov    0x8(%ebp),%eax
  80061f:	8b 00                	mov    (%eax),%eax
  800621:	83 e8 04             	sub    $0x4,%eax
  800624:	8b 00                	mov    (%eax),%eax
  800626:	99                   	cltd   
}
  800627:	5d                   	pop    %ebp
  800628:	c3                   	ret    

00800629 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800629:	55                   	push   %ebp
  80062a:	89 e5                	mov    %esp,%ebp
  80062c:	56                   	push   %esi
  80062d:	53                   	push   %ebx
  80062e:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800631:	eb 17                	jmp    80064a <vprintfmt+0x21>
			if (ch == '\0')
  800633:	85 db                	test   %ebx,%ebx
  800635:	0f 84 c1 03 00 00    	je     8009fc <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  80063b:	83 ec 08             	sub    $0x8,%esp
  80063e:	ff 75 0c             	pushl  0xc(%ebp)
  800641:	53                   	push   %ebx
  800642:	8b 45 08             	mov    0x8(%ebp),%eax
  800645:	ff d0                	call   *%eax
  800647:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  80064a:	8b 45 10             	mov    0x10(%ebp),%eax
  80064d:	8d 50 01             	lea    0x1(%eax),%edx
  800650:	89 55 10             	mov    %edx,0x10(%ebp)
  800653:	8a 00                	mov    (%eax),%al
  800655:	0f b6 d8             	movzbl %al,%ebx
  800658:	83 fb 25             	cmp    $0x25,%ebx
  80065b:	75 d6                	jne    800633 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  80065d:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800661:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800668:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  80066f:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800676:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  80067d:	8b 45 10             	mov    0x10(%ebp),%eax
  800680:	8d 50 01             	lea    0x1(%eax),%edx
  800683:	89 55 10             	mov    %edx,0x10(%ebp)
  800686:	8a 00                	mov    (%eax),%al
  800688:	0f b6 d8             	movzbl %al,%ebx
  80068b:	8d 43 dd             	lea    -0x23(%ebx),%eax
  80068e:	83 f8 5b             	cmp    $0x5b,%eax
  800691:	0f 87 3d 03 00 00    	ja     8009d4 <vprintfmt+0x3ab>
  800697:	8b 04 85 18 21 80 00 	mov    0x802118(,%eax,4),%eax
  80069e:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  8006a0:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  8006a4:	eb d7                	jmp    80067d <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  8006a6:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  8006aa:	eb d1                	jmp    80067d <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8006ac:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  8006b3:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8006b6:	89 d0                	mov    %edx,%eax
  8006b8:	c1 e0 02             	shl    $0x2,%eax
  8006bb:	01 d0                	add    %edx,%eax
  8006bd:	01 c0                	add    %eax,%eax
  8006bf:	01 d8                	add    %ebx,%eax
  8006c1:	83 e8 30             	sub    $0x30,%eax
  8006c4:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  8006c7:	8b 45 10             	mov    0x10(%ebp),%eax
  8006ca:	8a 00                	mov    (%eax),%al
  8006cc:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  8006cf:	83 fb 2f             	cmp    $0x2f,%ebx
  8006d2:	7e 3e                	jle    800712 <vprintfmt+0xe9>
  8006d4:	83 fb 39             	cmp    $0x39,%ebx
  8006d7:	7f 39                	jg     800712 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8006d9:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  8006dc:	eb d5                	jmp    8006b3 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  8006de:	8b 45 14             	mov    0x14(%ebp),%eax
  8006e1:	83 c0 04             	add    $0x4,%eax
  8006e4:	89 45 14             	mov    %eax,0x14(%ebp)
  8006e7:	8b 45 14             	mov    0x14(%ebp),%eax
  8006ea:	83 e8 04             	sub    $0x4,%eax
  8006ed:	8b 00                	mov    (%eax),%eax
  8006ef:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  8006f2:	eb 1f                	jmp    800713 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  8006f4:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8006f8:	79 83                	jns    80067d <vprintfmt+0x54>
				width = 0;
  8006fa:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800701:	e9 77 ff ff ff       	jmp    80067d <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800706:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  80070d:	e9 6b ff ff ff       	jmp    80067d <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800712:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800713:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800717:	0f 89 60 ff ff ff    	jns    80067d <vprintfmt+0x54>
				width = precision, precision = -1;
  80071d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800720:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800723:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  80072a:	e9 4e ff ff ff       	jmp    80067d <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  80072f:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800732:	e9 46 ff ff ff       	jmp    80067d <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800737:	8b 45 14             	mov    0x14(%ebp),%eax
  80073a:	83 c0 04             	add    $0x4,%eax
  80073d:	89 45 14             	mov    %eax,0x14(%ebp)
  800740:	8b 45 14             	mov    0x14(%ebp),%eax
  800743:	83 e8 04             	sub    $0x4,%eax
  800746:	8b 00                	mov    (%eax),%eax
  800748:	83 ec 08             	sub    $0x8,%esp
  80074b:	ff 75 0c             	pushl  0xc(%ebp)
  80074e:	50                   	push   %eax
  80074f:	8b 45 08             	mov    0x8(%ebp),%eax
  800752:	ff d0                	call   *%eax
  800754:	83 c4 10             	add    $0x10,%esp
			break;
  800757:	e9 9b 02 00 00       	jmp    8009f7 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  80075c:	8b 45 14             	mov    0x14(%ebp),%eax
  80075f:	83 c0 04             	add    $0x4,%eax
  800762:	89 45 14             	mov    %eax,0x14(%ebp)
  800765:	8b 45 14             	mov    0x14(%ebp),%eax
  800768:	83 e8 04             	sub    $0x4,%eax
  80076b:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  80076d:	85 db                	test   %ebx,%ebx
  80076f:	79 02                	jns    800773 <vprintfmt+0x14a>
				err = -err;
  800771:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800773:	83 fb 64             	cmp    $0x64,%ebx
  800776:	7f 0b                	jg     800783 <vprintfmt+0x15a>
  800778:	8b 34 9d 60 1f 80 00 	mov    0x801f60(,%ebx,4),%esi
  80077f:	85 f6                	test   %esi,%esi
  800781:	75 19                	jne    80079c <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800783:	53                   	push   %ebx
  800784:	68 05 21 80 00       	push   $0x802105
  800789:	ff 75 0c             	pushl  0xc(%ebp)
  80078c:	ff 75 08             	pushl  0x8(%ebp)
  80078f:	e8 70 02 00 00       	call   800a04 <printfmt>
  800794:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800797:	e9 5b 02 00 00       	jmp    8009f7 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  80079c:	56                   	push   %esi
  80079d:	68 0e 21 80 00       	push   $0x80210e
  8007a2:	ff 75 0c             	pushl  0xc(%ebp)
  8007a5:	ff 75 08             	pushl  0x8(%ebp)
  8007a8:	e8 57 02 00 00       	call   800a04 <printfmt>
  8007ad:	83 c4 10             	add    $0x10,%esp
			break;
  8007b0:	e9 42 02 00 00       	jmp    8009f7 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  8007b5:	8b 45 14             	mov    0x14(%ebp),%eax
  8007b8:	83 c0 04             	add    $0x4,%eax
  8007bb:	89 45 14             	mov    %eax,0x14(%ebp)
  8007be:	8b 45 14             	mov    0x14(%ebp),%eax
  8007c1:	83 e8 04             	sub    $0x4,%eax
  8007c4:	8b 30                	mov    (%eax),%esi
  8007c6:	85 f6                	test   %esi,%esi
  8007c8:	75 05                	jne    8007cf <vprintfmt+0x1a6>
				p = "(null)";
  8007ca:	be 11 21 80 00       	mov    $0x802111,%esi
			if (width > 0 && padc != '-')
  8007cf:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8007d3:	7e 6d                	jle    800842 <vprintfmt+0x219>
  8007d5:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  8007d9:	74 67                	je     800842 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  8007db:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8007de:	83 ec 08             	sub    $0x8,%esp
  8007e1:	50                   	push   %eax
  8007e2:	56                   	push   %esi
  8007e3:	e8 1e 03 00 00       	call   800b06 <strnlen>
  8007e8:	83 c4 10             	add    $0x10,%esp
  8007eb:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  8007ee:	eb 16                	jmp    800806 <vprintfmt+0x1dd>
					putch(padc, putdat);
  8007f0:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  8007f4:	83 ec 08             	sub    $0x8,%esp
  8007f7:	ff 75 0c             	pushl  0xc(%ebp)
  8007fa:	50                   	push   %eax
  8007fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8007fe:	ff d0                	call   *%eax
  800800:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800803:	ff 4d e4             	decl   -0x1c(%ebp)
  800806:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80080a:	7f e4                	jg     8007f0 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  80080c:	eb 34                	jmp    800842 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  80080e:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800812:	74 1c                	je     800830 <vprintfmt+0x207>
  800814:	83 fb 1f             	cmp    $0x1f,%ebx
  800817:	7e 05                	jle    80081e <vprintfmt+0x1f5>
  800819:	83 fb 7e             	cmp    $0x7e,%ebx
  80081c:	7e 12                	jle    800830 <vprintfmt+0x207>
					putch('?', putdat);
  80081e:	83 ec 08             	sub    $0x8,%esp
  800821:	ff 75 0c             	pushl  0xc(%ebp)
  800824:	6a 3f                	push   $0x3f
  800826:	8b 45 08             	mov    0x8(%ebp),%eax
  800829:	ff d0                	call   *%eax
  80082b:	83 c4 10             	add    $0x10,%esp
  80082e:	eb 0f                	jmp    80083f <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800830:	83 ec 08             	sub    $0x8,%esp
  800833:	ff 75 0c             	pushl  0xc(%ebp)
  800836:	53                   	push   %ebx
  800837:	8b 45 08             	mov    0x8(%ebp),%eax
  80083a:	ff d0                	call   *%eax
  80083c:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  80083f:	ff 4d e4             	decl   -0x1c(%ebp)
  800842:	89 f0                	mov    %esi,%eax
  800844:	8d 70 01             	lea    0x1(%eax),%esi
  800847:	8a 00                	mov    (%eax),%al
  800849:	0f be d8             	movsbl %al,%ebx
  80084c:	85 db                	test   %ebx,%ebx
  80084e:	74 24                	je     800874 <vprintfmt+0x24b>
  800850:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800854:	78 b8                	js     80080e <vprintfmt+0x1e5>
  800856:	ff 4d e0             	decl   -0x20(%ebp)
  800859:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80085d:	79 af                	jns    80080e <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  80085f:	eb 13                	jmp    800874 <vprintfmt+0x24b>
				putch(' ', putdat);
  800861:	83 ec 08             	sub    $0x8,%esp
  800864:	ff 75 0c             	pushl  0xc(%ebp)
  800867:	6a 20                	push   $0x20
  800869:	8b 45 08             	mov    0x8(%ebp),%eax
  80086c:	ff d0                	call   *%eax
  80086e:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800871:	ff 4d e4             	decl   -0x1c(%ebp)
  800874:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800878:	7f e7                	jg     800861 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  80087a:	e9 78 01 00 00       	jmp    8009f7 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  80087f:	83 ec 08             	sub    $0x8,%esp
  800882:	ff 75 e8             	pushl  -0x18(%ebp)
  800885:	8d 45 14             	lea    0x14(%ebp),%eax
  800888:	50                   	push   %eax
  800889:	e8 3c fd ff ff       	call   8005ca <getint>
  80088e:	83 c4 10             	add    $0x10,%esp
  800891:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800894:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800897:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80089a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80089d:	85 d2                	test   %edx,%edx
  80089f:	79 23                	jns    8008c4 <vprintfmt+0x29b>
				putch('-', putdat);
  8008a1:	83 ec 08             	sub    $0x8,%esp
  8008a4:	ff 75 0c             	pushl  0xc(%ebp)
  8008a7:	6a 2d                	push   $0x2d
  8008a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8008ac:	ff d0                	call   *%eax
  8008ae:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  8008b1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8008b4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8008b7:	f7 d8                	neg    %eax
  8008b9:	83 d2 00             	adc    $0x0,%edx
  8008bc:	f7 da                	neg    %edx
  8008be:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8008c1:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  8008c4:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8008cb:	e9 bc 00 00 00       	jmp    80098c <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  8008d0:	83 ec 08             	sub    $0x8,%esp
  8008d3:	ff 75 e8             	pushl  -0x18(%ebp)
  8008d6:	8d 45 14             	lea    0x14(%ebp),%eax
  8008d9:	50                   	push   %eax
  8008da:	e8 84 fc ff ff       	call   800563 <getuint>
  8008df:	83 c4 10             	add    $0x10,%esp
  8008e2:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8008e5:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  8008e8:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8008ef:	e9 98 00 00 00       	jmp    80098c <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  8008f4:	83 ec 08             	sub    $0x8,%esp
  8008f7:	ff 75 0c             	pushl  0xc(%ebp)
  8008fa:	6a 58                	push   $0x58
  8008fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8008ff:	ff d0                	call   *%eax
  800901:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800904:	83 ec 08             	sub    $0x8,%esp
  800907:	ff 75 0c             	pushl  0xc(%ebp)
  80090a:	6a 58                	push   $0x58
  80090c:	8b 45 08             	mov    0x8(%ebp),%eax
  80090f:	ff d0                	call   *%eax
  800911:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800914:	83 ec 08             	sub    $0x8,%esp
  800917:	ff 75 0c             	pushl  0xc(%ebp)
  80091a:	6a 58                	push   $0x58
  80091c:	8b 45 08             	mov    0x8(%ebp),%eax
  80091f:	ff d0                	call   *%eax
  800921:	83 c4 10             	add    $0x10,%esp
			break;
  800924:	e9 ce 00 00 00       	jmp    8009f7 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800929:	83 ec 08             	sub    $0x8,%esp
  80092c:	ff 75 0c             	pushl  0xc(%ebp)
  80092f:	6a 30                	push   $0x30
  800931:	8b 45 08             	mov    0x8(%ebp),%eax
  800934:	ff d0                	call   *%eax
  800936:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800939:	83 ec 08             	sub    $0x8,%esp
  80093c:	ff 75 0c             	pushl  0xc(%ebp)
  80093f:	6a 78                	push   $0x78
  800941:	8b 45 08             	mov    0x8(%ebp),%eax
  800944:	ff d0                	call   *%eax
  800946:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800949:	8b 45 14             	mov    0x14(%ebp),%eax
  80094c:	83 c0 04             	add    $0x4,%eax
  80094f:	89 45 14             	mov    %eax,0x14(%ebp)
  800952:	8b 45 14             	mov    0x14(%ebp),%eax
  800955:	83 e8 04             	sub    $0x4,%eax
  800958:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  80095a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80095d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800964:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  80096b:	eb 1f                	jmp    80098c <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  80096d:	83 ec 08             	sub    $0x8,%esp
  800970:	ff 75 e8             	pushl  -0x18(%ebp)
  800973:	8d 45 14             	lea    0x14(%ebp),%eax
  800976:	50                   	push   %eax
  800977:	e8 e7 fb ff ff       	call   800563 <getuint>
  80097c:	83 c4 10             	add    $0x10,%esp
  80097f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800982:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800985:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  80098c:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800990:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800993:	83 ec 04             	sub    $0x4,%esp
  800996:	52                   	push   %edx
  800997:	ff 75 e4             	pushl  -0x1c(%ebp)
  80099a:	50                   	push   %eax
  80099b:	ff 75 f4             	pushl  -0xc(%ebp)
  80099e:	ff 75 f0             	pushl  -0x10(%ebp)
  8009a1:	ff 75 0c             	pushl  0xc(%ebp)
  8009a4:	ff 75 08             	pushl  0x8(%ebp)
  8009a7:	e8 00 fb ff ff       	call   8004ac <printnum>
  8009ac:	83 c4 20             	add    $0x20,%esp
			break;
  8009af:	eb 46                	jmp    8009f7 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  8009b1:	83 ec 08             	sub    $0x8,%esp
  8009b4:	ff 75 0c             	pushl  0xc(%ebp)
  8009b7:	53                   	push   %ebx
  8009b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8009bb:	ff d0                	call   *%eax
  8009bd:	83 c4 10             	add    $0x10,%esp
			break;
  8009c0:	eb 35                	jmp    8009f7 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  8009c2:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  8009c9:	eb 2c                	jmp    8009f7 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  8009cb:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  8009d2:	eb 23                	jmp    8009f7 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  8009d4:	83 ec 08             	sub    $0x8,%esp
  8009d7:	ff 75 0c             	pushl  0xc(%ebp)
  8009da:	6a 25                	push   $0x25
  8009dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8009df:	ff d0                	call   *%eax
  8009e1:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  8009e4:	ff 4d 10             	decl   0x10(%ebp)
  8009e7:	eb 03                	jmp    8009ec <vprintfmt+0x3c3>
  8009e9:	ff 4d 10             	decl   0x10(%ebp)
  8009ec:	8b 45 10             	mov    0x10(%ebp),%eax
  8009ef:	48                   	dec    %eax
  8009f0:	8a 00                	mov    (%eax),%al
  8009f2:	3c 25                	cmp    $0x25,%al
  8009f4:	75 f3                	jne    8009e9 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  8009f6:	90                   	nop
		}
	}
  8009f7:	e9 35 fc ff ff       	jmp    800631 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  8009fc:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  8009fd:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800a00:	5b                   	pop    %ebx
  800a01:	5e                   	pop    %esi
  800a02:	5d                   	pop    %ebp
  800a03:	c3                   	ret    

00800a04 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800a04:	55                   	push   %ebp
  800a05:	89 e5                	mov    %esp,%ebp
  800a07:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800a0a:	8d 45 10             	lea    0x10(%ebp),%eax
  800a0d:	83 c0 04             	add    $0x4,%eax
  800a10:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800a13:	8b 45 10             	mov    0x10(%ebp),%eax
  800a16:	ff 75 f4             	pushl  -0xc(%ebp)
  800a19:	50                   	push   %eax
  800a1a:	ff 75 0c             	pushl  0xc(%ebp)
  800a1d:	ff 75 08             	pushl  0x8(%ebp)
  800a20:	e8 04 fc ff ff       	call   800629 <vprintfmt>
  800a25:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800a28:	90                   	nop
  800a29:	c9                   	leave  
  800a2a:	c3                   	ret    

00800a2b <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800a2b:	55                   	push   %ebp
  800a2c:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800a2e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a31:	8b 40 08             	mov    0x8(%eax),%eax
  800a34:	8d 50 01             	lea    0x1(%eax),%edx
  800a37:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a3a:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800a3d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a40:	8b 10                	mov    (%eax),%edx
  800a42:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a45:	8b 40 04             	mov    0x4(%eax),%eax
  800a48:	39 c2                	cmp    %eax,%edx
  800a4a:	73 12                	jae    800a5e <sprintputch+0x33>
		*b->buf++ = ch;
  800a4c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a4f:	8b 00                	mov    (%eax),%eax
  800a51:	8d 48 01             	lea    0x1(%eax),%ecx
  800a54:	8b 55 0c             	mov    0xc(%ebp),%edx
  800a57:	89 0a                	mov    %ecx,(%edx)
  800a59:	8b 55 08             	mov    0x8(%ebp),%edx
  800a5c:	88 10                	mov    %dl,(%eax)
}
  800a5e:	90                   	nop
  800a5f:	5d                   	pop    %ebp
  800a60:	c3                   	ret    

00800a61 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800a61:	55                   	push   %ebp
  800a62:	89 e5                	mov    %esp,%ebp
  800a64:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800a67:	8b 45 08             	mov    0x8(%ebp),%eax
  800a6a:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800a6d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a70:	8d 50 ff             	lea    -0x1(%eax),%edx
  800a73:	8b 45 08             	mov    0x8(%ebp),%eax
  800a76:	01 d0                	add    %edx,%eax
  800a78:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a7b:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800a82:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800a86:	74 06                	je     800a8e <vsnprintf+0x2d>
  800a88:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800a8c:	7f 07                	jg     800a95 <vsnprintf+0x34>
		return -E_INVAL;
  800a8e:	b8 03 00 00 00       	mov    $0x3,%eax
  800a93:	eb 20                	jmp    800ab5 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800a95:	ff 75 14             	pushl  0x14(%ebp)
  800a98:	ff 75 10             	pushl  0x10(%ebp)
  800a9b:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800a9e:	50                   	push   %eax
  800a9f:	68 2b 0a 80 00       	push   $0x800a2b
  800aa4:	e8 80 fb ff ff       	call   800629 <vprintfmt>
  800aa9:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800aac:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800aaf:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800ab2:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800ab5:	c9                   	leave  
  800ab6:	c3                   	ret    

00800ab7 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800ab7:	55                   	push   %ebp
  800ab8:	89 e5                	mov    %esp,%ebp
  800aba:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800abd:	8d 45 10             	lea    0x10(%ebp),%eax
  800ac0:	83 c0 04             	add    $0x4,%eax
  800ac3:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800ac6:	8b 45 10             	mov    0x10(%ebp),%eax
  800ac9:	ff 75 f4             	pushl  -0xc(%ebp)
  800acc:	50                   	push   %eax
  800acd:	ff 75 0c             	pushl  0xc(%ebp)
  800ad0:	ff 75 08             	pushl  0x8(%ebp)
  800ad3:	e8 89 ff ff ff       	call   800a61 <vsnprintf>
  800ad8:	83 c4 10             	add    $0x10,%esp
  800adb:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800ade:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800ae1:	c9                   	leave  
  800ae2:	c3                   	ret    

00800ae3 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800ae3:	55                   	push   %ebp
  800ae4:	89 e5                	mov    %esp,%ebp
  800ae6:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800ae9:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800af0:	eb 06                	jmp    800af8 <strlen+0x15>
		n++;
  800af2:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800af5:	ff 45 08             	incl   0x8(%ebp)
  800af8:	8b 45 08             	mov    0x8(%ebp),%eax
  800afb:	8a 00                	mov    (%eax),%al
  800afd:	84 c0                	test   %al,%al
  800aff:	75 f1                	jne    800af2 <strlen+0xf>
		n++;
	return n;
  800b01:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800b04:	c9                   	leave  
  800b05:	c3                   	ret    

00800b06 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800b06:	55                   	push   %ebp
  800b07:	89 e5                	mov    %esp,%ebp
  800b09:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800b0c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800b13:	eb 09                	jmp    800b1e <strnlen+0x18>
		n++;
  800b15:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800b18:	ff 45 08             	incl   0x8(%ebp)
  800b1b:	ff 4d 0c             	decl   0xc(%ebp)
  800b1e:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800b22:	74 09                	je     800b2d <strnlen+0x27>
  800b24:	8b 45 08             	mov    0x8(%ebp),%eax
  800b27:	8a 00                	mov    (%eax),%al
  800b29:	84 c0                	test   %al,%al
  800b2b:	75 e8                	jne    800b15 <strnlen+0xf>
		n++;
	return n;
  800b2d:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800b30:	c9                   	leave  
  800b31:	c3                   	ret    

00800b32 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800b32:	55                   	push   %ebp
  800b33:	89 e5                	mov    %esp,%ebp
  800b35:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800b38:	8b 45 08             	mov    0x8(%ebp),%eax
  800b3b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800b3e:	90                   	nop
  800b3f:	8b 45 08             	mov    0x8(%ebp),%eax
  800b42:	8d 50 01             	lea    0x1(%eax),%edx
  800b45:	89 55 08             	mov    %edx,0x8(%ebp)
  800b48:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b4b:	8d 4a 01             	lea    0x1(%edx),%ecx
  800b4e:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800b51:	8a 12                	mov    (%edx),%dl
  800b53:	88 10                	mov    %dl,(%eax)
  800b55:	8a 00                	mov    (%eax),%al
  800b57:	84 c0                	test   %al,%al
  800b59:	75 e4                	jne    800b3f <strcpy+0xd>
		/* do nothing */;
	return ret;
  800b5b:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800b5e:	c9                   	leave  
  800b5f:	c3                   	ret    

00800b60 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800b60:	55                   	push   %ebp
  800b61:	89 e5                	mov    %esp,%ebp
  800b63:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800b66:	8b 45 08             	mov    0x8(%ebp),%eax
  800b69:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800b6c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800b73:	eb 1f                	jmp    800b94 <strncpy+0x34>
		*dst++ = *src;
  800b75:	8b 45 08             	mov    0x8(%ebp),%eax
  800b78:	8d 50 01             	lea    0x1(%eax),%edx
  800b7b:	89 55 08             	mov    %edx,0x8(%ebp)
  800b7e:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b81:	8a 12                	mov    (%edx),%dl
  800b83:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800b85:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b88:	8a 00                	mov    (%eax),%al
  800b8a:	84 c0                	test   %al,%al
  800b8c:	74 03                	je     800b91 <strncpy+0x31>
			src++;
  800b8e:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800b91:	ff 45 fc             	incl   -0x4(%ebp)
  800b94:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800b97:	3b 45 10             	cmp    0x10(%ebp),%eax
  800b9a:	72 d9                	jb     800b75 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800b9c:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800b9f:	c9                   	leave  
  800ba0:	c3                   	ret    

00800ba1 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800ba1:	55                   	push   %ebp
  800ba2:	89 e5                	mov    %esp,%ebp
  800ba4:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800ba7:	8b 45 08             	mov    0x8(%ebp),%eax
  800baa:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800bad:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800bb1:	74 30                	je     800be3 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800bb3:	eb 16                	jmp    800bcb <strlcpy+0x2a>
			*dst++ = *src++;
  800bb5:	8b 45 08             	mov    0x8(%ebp),%eax
  800bb8:	8d 50 01             	lea    0x1(%eax),%edx
  800bbb:	89 55 08             	mov    %edx,0x8(%ebp)
  800bbe:	8b 55 0c             	mov    0xc(%ebp),%edx
  800bc1:	8d 4a 01             	lea    0x1(%edx),%ecx
  800bc4:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800bc7:	8a 12                	mov    (%edx),%dl
  800bc9:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800bcb:	ff 4d 10             	decl   0x10(%ebp)
  800bce:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800bd2:	74 09                	je     800bdd <strlcpy+0x3c>
  800bd4:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bd7:	8a 00                	mov    (%eax),%al
  800bd9:	84 c0                	test   %al,%al
  800bdb:	75 d8                	jne    800bb5 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800bdd:	8b 45 08             	mov    0x8(%ebp),%eax
  800be0:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800be3:	8b 55 08             	mov    0x8(%ebp),%edx
  800be6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800be9:	29 c2                	sub    %eax,%edx
  800beb:	89 d0                	mov    %edx,%eax
}
  800bed:	c9                   	leave  
  800bee:	c3                   	ret    

00800bef <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800bef:	55                   	push   %ebp
  800bf0:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800bf2:	eb 06                	jmp    800bfa <strcmp+0xb>
		p++, q++;
  800bf4:	ff 45 08             	incl   0x8(%ebp)
  800bf7:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800bfa:	8b 45 08             	mov    0x8(%ebp),%eax
  800bfd:	8a 00                	mov    (%eax),%al
  800bff:	84 c0                	test   %al,%al
  800c01:	74 0e                	je     800c11 <strcmp+0x22>
  800c03:	8b 45 08             	mov    0x8(%ebp),%eax
  800c06:	8a 10                	mov    (%eax),%dl
  800c08:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c0b:	8a 00                	mov    (%eax),%al
  800c0d:	38 c2                	cmp    %al,%dl
  800c0f:	74 e3                	je     800bf4 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800c11:	8b 45 08             	mov    0x8(%ebp),%eax
  800c14:	8a 00                	mov    (%eax),%al
  800c16:	0f b6 d0             	movzbl %al,%edx
  800c19:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c1c:	8a 00                	mov    (%eax),%al
  800c1e:	0f b6 c0             	movzbl %al,%eax
  800c21:	29 c2                	sub    %eax,%edx
  800c23:	89 d0                	mov    %edx,%eax
}
  800c25:	5d                   	pop    %ebp
  800c26:	c3                   	ret    

00800c27 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800c27:	55                   	push   %ebp
  800c28:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800c2a:	eb 09                	jmp    800c35 <strncmp+0xe>
		n--, p++, q++;
  800c2c:	ff 4d 10             	decl   0x10(%ebp)
  800c2f:	ff 45 08             	incl   0x8(%ebp)
  800c32:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800c35:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800c39:	74 17                	je     800c52 <strncmp+0x2b>
  800c3b:	8b 45 08             	mov    0x8(%ebp),%eax
  800c3e:	8a 00                	mov    (%eax),%al
  800c40:	84 c0                	test   %al,%al
  800c42:	74 0e                	je     800c52 <strncmp+0x2b>
  800c44:	8b 45 08             	mov    0x8(%ebp),%eax
  800c47:	8a 10                	mov    (%eax),%dl
  800c49:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c4c:	8a 00                	mov    (%eax),%al
  800c4e:	38 c2                	cmp    %al,%dl
  800c50:	74 da                	je     800c2c <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800c52:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800c56:	75 07                	jne    800c5f <strncmp+0x38>
		return 0;
  800c58:	b8 00 00 00 00       	mov    $0x0,%eax
  800c5d:	eb 14                	jmp    800c73 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800c5f:	8b 45 08             	mov    0x8(%ebp),%eax
  800c62:	8a 00                	mov    (%eax),%al
  800c64:	0f b6 d0             	movzbl %al,%edx
  800c67:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c6a:	8a 00                	mov    (%eax),%al
  800c6c:	0f b6 c0             	movzbl %al,%eax
  800c6f:	29 c2                	sub    %eax,%edx
  800c71:	89 d0                	mov    %edx,%eax
}
  800c73:	5d                   	pop    %ebp
  800c74:	c3                   	ret    

00800c75 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800c75:	55                   	push   %ebp
  800c76:	89 e5                	mov    %esp,%ebp
  800c78:	83 ec 04             	sub    $0x4,%esp
  800c7b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c7e:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800c81:	eb 12                	jmp    800c95 <strchr+0x20>
		if (*s == c)
  800c83:	8b 45 08             	mov    0x8(%ebp),%eax
  800c86:	8a 00                	mov    (%eax),%al
  800c88:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800c8b:	75 05                	jne    800c92 <strchr+0x1d>
			return (char *) s;
  800c8d:	8b 45 08             	mov    0x8(%ebp),%eax
  800c90:	eb 11                	jmp    800ca3 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800c92:	ff 45 08             	incl   0x8(%ebp)
  800c95:	8b 45 08             	mov    0x8(%ebp),%eax
  800c98:	8a 00                	mov    (%eax),%al
  800c9a:	84 c0                	test   %al,%al
  800c9c:	75 e5                	jne    800c83 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800c9e:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800ca3:	c9                   	leave  
  800ca4:	c3                   	ret    

00800ca5 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800ca5:	55                   	push   %ebp
  800ca6:	89 e5                	mov    %esp,%ebp
  800ca8:	83 ec 04             	sub    $0x4,%esp
  800cab:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cae:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800cb1:	eb 0d                	jmp    800cc0 <strfind+0x1b>
		if (*s == c)
  800cb3:	8b 45 08             	mov    0x8(%ebp),%eax
  800cb6:	8a 00                	mov    (%eax),%al
  800cb8:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800cbb:	74 0e                	je     800ccb <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800cbd:	ff 45 08             	incl   0x8(%ebp)
  800cc0:	8b 45 08             	mov    0x8(%ebp),%eax
  800cc3:	8a 00                	mov    (%eax),%al
  800cc5:	84 c0                	test   %al,%al
  800cc7:	75 ea                	jne    800cb3 <strfind+0xe>
  800cc9:	eb 01                	jmp    800ccc <strfind+0x27>
		if (*s == c)
			break;
  800ccb:	90                   	nop
	return (char *) s;
  800ccc:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800ccf:	c9                   	leave  
  800cd0:	c3                   	ret    

00800cd1 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800cd1:	55                   	push   %ebp
  800cd2:	89 e5                	mov    %esp,%ebp
  800cd4:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800cd7:	8b 45 08             	mov    0x8(%ebp),%eax
  800cda:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800cdd:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800ce1:	76 63                	jbe    800d46 <memset+0x75>
		uint64 data_block = c;
  800ce3:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ce6:	99                   	cltd   
  800ce7:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800cea:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800ced:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800cf0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800cf3:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800cf7:	c1 e0 08             	shl    $0x8,%eax
  800cfa:	09 45 f0             	or     %eax,-0x10(%ebp)
  800cfd:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800d00:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d03:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d06:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800d0a:	c1 e0 10             	shl    $0x10,%eax
  800d0d:	09 45 f0             	or     %eax,-0x10(%ebp)
  800d10:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800d13:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d16:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d19:	89 c2                	mov    %eax,%edx
  800d1b:	b8 00 00 00 00       	mov    $0x0,%eax
  800d20:	09 45 f0             	or     %eax,-0x10(%ebp)
  800d23:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800d26:	eb 18                	jmp    800d40 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800d28:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800d2b:	8d 41 08             	lea    0x8(%ecx),%eax
  800d2e:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800d31:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d34:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d37:	89 01                	mov    %eax,(%ecx)
  800d39:	89 51 04             	mov    %edx,0x4(%ecx)
  800d3c:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800d40:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800d44:	77 e2                	ja     800d28 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800d46:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800d4a:	74 23                	je     800d6f <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800d4c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d4f:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800d52:	eb 0e                	jmp    800d62 <memset+0x91>
			*p8++ = (uint8)c;
  800d54:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800d57:	8d 50 01             	lea    0x1(%eax),%edx
  800d5a:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800d5d:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d60:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800d62:	8b 45 10             	mov    0x10(%ebp),%eax
  800d65:	8d 50 ff             	lea    -0x1(%eax),%edx
  800d68:	89 55 10             	mov    %edx,0x10(%ebp)
  800d6b:	85 c0                	test   %eax,%eax
  800d6d:	75 e5                	jne    800d54 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800d6f:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800d72:	c9                   	leave  
  800d73:	c3                   	ret    

00800d74 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800d74:	55                   	push   %ebp
  800d75:	89 e5                	mov    %esp,%ebp
  800d77:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800d7a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d7d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800d80:	8b 45 08             	mov    0x8(%ebp),%eax
  800d83:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800d86:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800d8a:	76 24                	jbe    800db0 <memcpy+0x3c>
		while(n >= 8){
  800d8c:	eb 1c                	jmp    800daa <memcpy+0x36>
			*d64 = *s64;
  800d8e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d91:	8b 50 04             	mov    0x4(%eax),%edx
  800d94:	8b 00                	mov    (%eax),%eax
  800d96:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  800d99:	89 01                	mov    %eax,(%ecx)
  800d9b:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  800d9e:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  800da2:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  800da6:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  800daa:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800dae:	77 de                	ja     800d8e <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  800db0:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800db4:	74 31                	je     800de7 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  800db6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800db9:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  800dbc:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800dbf:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  800dc2:	eb 16                	jmp    800dda <memcpy+0x66>
			*d8++ = *s8++;
  800dc4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800dc7:	8d 50 01             	lea    0x1(%eax),%edx
  800dca:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800dcd:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800dd0:	8d 4a 01             	lea    0x1(%edx),%ecx
  800dd3:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  800dd6:	8a 12                	mov    (%edx),%dl
  800dd8:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  800dda:	8b 45 10             	mov    0x10(%ebp),%eax
  800ddd:	8d 50 ff             	lea    -0x1(%eax),%edx
  800de0:	89 55 10             	mov    %edx,0x10(%ebp)
  800de3:	85 c0                	test   %eax,%eax
  800de5:	75 dd                	jne    800dc4 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  800de7:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800dea:	c9                   	leave  
  800deb:	c3                   	ret    

00800dec <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  800dec:	55                   	push   %ebp
  800ded:	89 e5                	mov    %esp,%ebp
  800def:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  800df2:	8b 45 0c             	mov    0xc(%ebp),%eax
  800df5:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  800df8:	8b 45 08             	mov    0x8(%ebp),%eax
  800dfb:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  800dfe:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e01:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800e04:	73 50                	jae    800e56 <memmove+0x6a>
  800e06:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800e09:	8b 45 10             	mov    0x10(%ebp),%eax
  800e0c:	01 d0                	add    %edx,%eax
  800e0e:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800e11:	76 43                	jbe    800e56 <memmove+0x6a>
		s += n;
  800e13:	8b 45 10             	mov    0x10(%ebp),%eax
  800e16:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  800e19:	8b 45 10             	mov    0x10(%ebp),%eax
  800e1c:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  800e1f:	eb 10                	jmp    800e31 <memmove+0x45>
			*--d = *--s;
  800e21:	ff 4d f8             	decl   -0x8(%ebp)
  800e24:	ff 4d fc             	decl   -0x4(%ebp)
  800e27:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e2a:	8a 10                	mov    (%eax),%dl
  800e2c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e2f:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  800e31:	8b 45 10             	mov    0x10(%ebp),%eax
  800e34:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e37:	89 55 10             	mov    %edx,0x10(%ebp)
  800e3a:	85 c0                	test   %eax,%eax
  800e3c:	75 e3                	jne    800e21 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  800e3e:	eb 23                	jmp    800e63 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  800e40:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e43:	8d 50 01             	lea    0x1(%eax),%edx
  800e46:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800e49:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800e4c:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e4f:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  800e52:	8a 12                	mov    (%edx),%dl
  800e54:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  800e56:	8b 45 10             	mov    0x10(%ebp),%eax
  800e59:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e5c:	89 55 10             	mov    %edx,0x10(%ebp)
  800e5f:	85 c0                	test   %eax,%eax
  800e61:	75 dd                	jne    800e40 <memmove+0x54>
			*d++ = *s++;

	return dst;
  800e63:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800e66:	c9                   	leave  
  800e67:	c3                   	ret    

00800e68 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  800e68:	55                   	push   %ebp
  800e69:	89 e5                	mov    %esp,%ebp
  800e6b:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  800e6e:	8b 45 08             	mov    0x8(%ebp),%eax
  800e71:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  800e74:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e77:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  800e7a:	eb 2a                	jmp    800ea6 <memcmp+0x3e>
		if (*s1 != *s2)
  800e7c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e7f:	8a 10                	mov    (%eax),%dl
  800e81:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e84:	8a 00                	mov    (%eax),%al
  800e86:	38 c2                	cmp    %al,%dl
  800e88:	74 16                	je     800ea0 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  800e8a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e8d:	8a 00                	mov    (%eax),%al
  800e8f:	0f b6 d0             	movzbl %al,%edx
  800e92:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e95:	8a 00                	mov    (%eax),%al
  800e97:	0f b6 c0             	movzbl %al,%eax
  800e9a:	29 c2                	sub    %eax,%edx
  800e9c:	89 d0                	mov    %edx,%eax
  800e9e:	eb 18                	jmp    800eb8 <memcmp+0x50>
		s1++, s2++;
  800ea0:	ff 45 fc             	incl   -0x4(%ebp)
  800ea3:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  800ea6:	8b 45 10             	mov    0x10(%ebp),%eax
  800ea9:	8d 50 ff             	lea    -0x1(%eax),%edx
  800eac:	89 55 10             	mov    %edx,0x10(%ebp)
  800eaf:	85 c0                	test   %eax,%eax
  800eb1:	75 c9                	jne    800e7c <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  800eb3:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800eb8:	c9                   	leave  
  800eb9:	c3                   	ret    

00800eba <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  800eba:	55                   	push   %ebp
  800ebb:	89 e5                	mov    %esp,%ebp
  800ebd:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  800ec0:	8b 55 08             	mov    0x8(%ebp),%edx
  800ec3:	8b 45 10             	mov    0x10(%ebp),%eax
  800ec6:	01 d0                	add    %edx,%eax
  800ec8:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  800ecb:	eb 15                	jmp    800ee2 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  800ecd:	8b 45 08             	mov    0x8(%ebp),%eax
  800ed0:	8a 00                	mov    (%eax),%al
  800ed2:	0f b6 d0             	movzbl %al,%edx
  800ed5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ed8:	0f b6 c0             	movzbl %al,%eax
  800edb:	39 c2                	cmp    %eax,%edx
  800edd:	74 0d                	je     800eec <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  800edf:	ff 45 08             	incl   0x8(%ebp)
  800ee2:	8b 45 08             	mov    0x8(%ebp),%eax
  800ee5:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  800ee8:	72 e3                	jb     800ecd <memfind+0x13>
  800eea:	eb 01                	jmp    800eed <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  800eec:	90                   	nop
	return (void *) s;
  800eed:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800ef0:	c9                   	leave  
  800ef1:	c3                   	ret    

00800ef2 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  800ef2:	55                   	push   %ebp
  800ef3:	89 e5                	mov    %esp,%ebp
  800ef5:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  800ef8:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  800eff:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  800f06:	eb 03                	jmp    800f0b <strtol+0x19>
		s++;
  800f08:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  800f0b:	8b 45 08             	mov    0x8(%ebp),%eax
  800f0e:	8a 00                	mov    (%eax),%al
  800f10:	3c 20                	cmp    $0x20,%al
  800f12:	74 f4                	je     800f08 <strtol+0x16>
  800f14:	8b 45 08             	mov    0x8(%ebp),%eax
  800f17:	8a 00                	mov    (%eax),%al
  800f19:	3c 09                	cmp    $0x9,%al
  800f1b:	74 eb                	je     800f08 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  800f1d:	8b 45 08             	mov    0x8(%ebp),%eax
  800f20:	8a 00                	mov    (%eax),%al
  800f22:	3c 2b                	cmp    $0x2b,%al
  800f24:	75 05                	jne    800f2b <strtol+0x39>
		s++;
  800f26:	ff 45 08             	incl   0x8(%ebp)
  800f29:	eb 13                	jmp    800f3e <strtol+0x4c>
	else if (*s == '-')
  800f2b:	8b 45 08             	mov    0x8(%ebp),%eax
  800f2e:	8a 00                	mov    (%eax),%al
  800f30:	3c 2d                	cmp    $0x2d,%al
  800f32:	75 0a                	jne    800f3e <strtol+0x4c>
		s++, neg = 1;
  800f34:	ff 45 08             	incl   0x8(%ebp)
  800f37:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  800f3e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f42:	74 06                	je     800f4a <strtol+0x58>
  800f44:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  800f48:	75 20                	jne    800f6a <strtol+0x78>
  800f4a:	8b 45 08             	mov    0x8(%ebp),%eax
  800f4d:	8a 00                	mov    (%eax),%al
  800f4f:	3c 30                	cmp    $0x30,%al
  800f51:	75 17                	jne    800f6a <strtol+0x78>
  800f53:	8b 45 08             	mov    0x8(%ebp),%eax
  800f56:	40                   	inc    %eax
  800f57:	8a 00                	mov    (%eax),%al
  800f59:	3c 78                	cmp    $0x78,%al
  800f5b:	75 0d                	jne    800f6a <strtol+0x78>
		s += 2, base = 16;
  800f5d:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  800f61:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  800f68:	eb 28                	jmp    800f92 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  800f6a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f6e:	75 15                	jne    800f85 <strtol+0x93>
  800f70:	8b 45 08             	mov    0x8(%ebp),%eax
  800f73:	8a 00                	mov    (%eax),%al
  800f75:	3c 30                	cmp    $0x30,%al
  800f77:	75 0c                	jne    800f85 <strtol+0x93>
		s++, base = 8;
  800f79:	ff 45 08             	incl   0x8(%ebp)
  800f7c:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  800f83:	eb 0d                	jmp    800f92 <strtol+0xa0>
	else if (base == 0)
  800f85:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f89:	75 07                	jne    800f92 <strtol+0xa0>
		base = 10;
  800f8b:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  800f92:	8b 45 08             	mov    0x8(%ebp),%eax
  800f95:	8a 00                	mov    (%eax),%al
  800f97:	3c 2f                	cmp    $0x2f,%al
  800f99:	7e 19                	jle    800fb4 <strtol+0xc2>
  800f9b:	8b 45 08             	mov    0x8(%ebp),%eax
  800f9e:	8a 00                	mov    (%eax),%al
  800fa0:	3c 39                	cmp    $0x39,%al
  800fa2:	7f 10                	jg     800fb4 <strtol+0xc2>
			dig = *s - '0';
  800fa4:	8b 45 08             	mov    0x8(%ebp),%eax
  800fa7:	8a 00                	mov    (%eax),%al
  800fa9:	0f be c0             	movsbl %al,%eax
  800fac:	83 e8 30             	sub    $0x30,%eax
  800faf:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800fb2:	eb 42                	jmp    800ff6 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  800fb4:	8b 45 08             	mov    0x8(%ebp),%eax
  800fb7:	8a 00                	mov    (%eax),%al
  800fb9:	3c 60                	cmp    $0x60,%al
  800fbb:	7e 19                	jle    800fd6 <strtol+0xe4>
  800fbd:	8b 45 08             	mov    0x8(%ebp),%eax
  800fc0:	8a 00                	mov    (%eax),%al
  800fc2:	3c 7a                	cmp    $0x7a,%al
  800fc4:	7f 10                	jg     800fd6 <strtol+0xe4>
			dig = *s - 'a' + 10;
  800fc6:	8b 45 08             	mov    0x8(%ebp),%eax
  800fc9:	8a 00                	mov    (%eax),%al
  800fcb:	0f be c0             	movsbl %al,%eax
  800fce:	83 e8 57             	sub    $0x57,%eax
  800fd1:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800fd4:	eb 20                	jmp    800ff6 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  800fd6:	8b 45 08             	mov    0x8(%ebp),%eax
  800fd9:	8a 00                	mov    (%eax),%al
  800fdb:	3c 40                	cmp    $0x40,%al
  800fdd:	7e 39                	jle    801018 <strtol+0x126>
  800fdf:	8b 45 08             	mov    0x8(%ebp),%eax
  800fe2:	8a 00                	mov    (%eax),%al
  800fe4:	3c 5a                	cmp    $0x5a,%al
  800fe6:	7f 30                	jg     801018 <strtol+0x126>
			dig = *s - 'A' + 10;
  800fe8:	8b 45 08             	mov    0x8(%ebp),%eax
  800feb:	8a 00                	mov    (%eax),%al
  800fed:	0f be c0             	movsbl %al,%eax
  800ff0:	83 e8 37             	sub    $0x37,%eax
  800ff3:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  800ff6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800ff9:	3b 45 10             	cmp    0x10(%ebp),%eax
  800ffc:	7d 19                	jge    801017 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  800ffe:	ff 45 08             	incl   0x8(%ebp)
  801001:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801004:	0f af 45 10          	imul   0x10(%ebp),%eax
  801008:	89 c2                	mov    %eax,%edx
  80100a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80100d:	01 d0                	add    %edx,%eax
  80100f:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801012:	e9 7b ff ff ff       	jmp    800f92 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801017:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801018:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80101c:	74 08                	je     801026 <strtol+0x134>
		*endptr = (char *) s;
  80101e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801021:	8b 55 08             	mov    0x8(%ebp),%edx
  801024:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801026:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80102a:	74 07                	je     801033 <strtol+0x141>
  80102c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80102f:	f7 d8                	neg    %eax
  801031:	eb 03                	jmp    801036 <strtol+0x144>
  801033:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801036:	c9                   	leave  
  801037:	c3                   	ret    

00801038 <ltostr>:

void
ltostr(long value, char *str)
{
  801038:	55                   	push   %ebp
  801039:	89 e5                	mov    %esp,%ebp
  80103b:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  80103e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801045:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  80104c:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801050:	79 13                	jns    801065 <ltostr+0x2d>
	{
		neg = 1;
  801052:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801059:	8b 45 0c             	mov    0xc(%ebp),%eax
  80105c:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  80105f:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801062:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801065:	8b 45 08             	mov    0x8(%ebp),%eax
  801068:	b9 0a 00 00 00       	mov    $0xa,%ecx
  80106d:	99                   	cltd   
  80106e:	f7 f9                	idiv   %ecx
  801070:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801073:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801076:	8d 50 01             	lea    0x1(%eax),%edx
  801079:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80107c:	89 c2                	mov    %eax,%edx
  80107e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801081:	01 d0                	add    %edx,%eax
  801083:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801086:	83 c2 30             	add    $0x30,%edx
  801089:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  80108b:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80108e:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801093:	f7 e9                	imul   %ecx
  801095:	c1 fa 02             	sar    $0x2,%edx
  801098:	89 c8                	mov    %ecx,%eax
  80109a:	c1 f8 1f             	sar    $0x1f,%eax
  80109d:	29 c2                	sub    %eax,%edx
  80109f:	89 d0                	mov    %edx,%eax
  8010a1:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8010a4:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8010a8:	75 bb                	jne    801065 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  8010aa:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  8010b1:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010b4:	48                   	dec    %eax
  8010b5:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  8010b8:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8010bc:	74 3d                	je     8010fb <ltostr+0xc3>
		start = 1 ;
  8010be:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8010c5:	eb 34                	jmp    8010fb <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8010c7:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010ca:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010cd:	01 d0                	add    %edx,%eax
  8010cf:	8a 00                	mov    (%eax),%al
  8010d1:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8010d4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010d7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010da:	01 c2                	add    %eax,%edx
  8010dc:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8010df:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010e2:	01 c8                	add    %ecx,%eax
  8010e4:	8a 00                	mov    (%eax),%al
  8010e6:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  8010e8:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8010eb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010ee:	01 c2                	add    %eax,%edx
  8010f0:	8a 45 eb             	mov    -0x15(%ebp),%al
  8010f3:	88 02                	mov    %al,(%edx)
		start++ ;
  8010f5:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8010f8:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8010fb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8010fe:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801101:	7c c4                	jl     8010c7 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801103:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801106:	8b 45 0c             	mov    0xc(%ebp),%eax
  801109:	01 d0                	add    %edx,%eax
  80110b:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  80110e:	90                   	nop
  80110f:	c9                   	leave  
  801110:	c3                   	ret    

00801111 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801111:	55                   	push   %ebp
  801112:	89 e5                	mov    %esp,%ebp
  801114:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801117:	ff 75 08             	pushl  0x8(%ebp)
  80111a:	e8 c4 f9 ff ff       	call   800ae3 <strlen>
  80111f:	83 c4 04             	add    $0x4,%esp
  801122:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801125:	ff 75 0c             	pushl  0xc(%ebp)
  801128:	e8 b6 f9 ff ff       	call   800ae3 <strlen>
  80112d:	83 c4 04             	add    $0x4,%esp
  801130:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801133:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  80113a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801141:	eb 17                	jmp    80115a <strcconcat+0x49>
		final[s] = str1[s] ;
  801143:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801146:	8b 45 10             	mov    0x10(%ebp),%eax
  801149:	01 c2                	add    %eax,%edx
  80114b:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80114e:	8b 45 08             	mov    0x8(%ebp),%eax
  801151:	01 c8                	add    %ecx,%eax
  801153:	8a 00                	mov    (%eax),%al
  801155:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801157:	ff 45 fc             	incl   -0x4(%ebp)
  80115a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80115d:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801160:	7c e1                	jl     801143 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801162:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801169:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801170:	eb 1f                	jmp    801191 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801172:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801175:	8d 50 01             	lea    0x1(%eax),%edx
  801178:	89 55 fc             	mov    %edx,-0x4(%ebp)
  80117b:	89 c2                	mov    %eax,%edx
  80117d:	8b 45 10             	mov    0x10(%ebp),%eax
  801180:	01 c2                	add    %eax,%edx
  801182:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801185:	8b 45 0c             	mov    0xc(%ebp),%eax
  801188:	01 c8                	add    %ecx,%eax
  80118a:	8a 00                	mov    (%eax),%al
  80118c:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  80118e:	ff 45 f8             	incl   -0x8(%ebp)
  801191:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801194:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801197:	7c d9                	jl     801172 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801199:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80119c:	8b 45 10             	mov    0x10(%ebp),%eax
  80119f:	01 d0                	add    %edx,%eax
  8011a1:	c6 00 00             	movb   $0x0,(%eax)
}
  8011a4:	90                   	nop
  8011a5:	c9                   	leave  
  8011a6:	c3                   	ret    

008011a7 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  8011a7:	55                   	push   %ebp
  8011a8:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  8011aa:	8b 45 14             	mov    0x14(%ebp),%eax
  8011ad:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  8011b3:	8b 45 14             	mov    0x14(%ebp),%eax
  8011b6:	8b 00                	mov    (%eax),%eax
  8011b8:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8011bf:	8b 45 10             	mov    0x10(%ebp),%eax
  8011c2:	01 d0                	add    %edx,%eax
  8011c4:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8011ca:	eb 0c                	jmp    8011d8 <strsplit+0x31>
			*string++ = 0;
  8011cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8011cf:	8d 50 01             	lea    0x1(%eax),%edx
  8011d2:	89 55 08             	mov    %edx,0x8(%ebp)
  8011d5:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8011d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8011db:	8a 00                	mov    (%eax),%al
  8011dd:	84 c0                	test   %al,%al
  8011df:	74 18                	je     8011f9 <strsplit+0x52>
  8011e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8011e4:	8a 00                	mov    (%eax),%al
  8011e6:	0f be c0             	movsbl %al,%eax
  8011e9:	50                   	push   %eax
  8011ea:	ff 75 0c             	pushl  0xc(%ebp)
  8011ed:	e8 83 fa ff ff       	call   800c75 <strchr>
  8011f2:	83 c4 08             	add    $0x8,%esp
  8011f5:	85 c0                	test   %eax,%eax
  8011f7:	75 d3                	jne    8011cc <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  8011f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8011fc:	8a 00                	mov    (%eax),%al
  8011fe:	84 c0                	test   %al,%al
  801200:	74 5a                	je     80125c <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801202:	8b 45 14             	mov    0x14(%ebp),%eax
  801205:	8b 00                	mov    (%eax),%eax
  801207:	83 f8 0f             	cmp    $0xf,%eax
  80120a:	75 07                	jne    801213 <strsplit+0x6c>
		{
			return 0;
  80120c:	b8 00 00 00 00       	mov    $0x0,%eax
  801211:	eb 66                	jmp    801279 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801213:	8b 45 14             	mov    0x14(%ebp),%eax
  801216:	8b 00                	mov    (%eax),%eax
  801218:	8d 48 01             	lea    0x1(%eax),%ecx
  80121b:	8b 55 14             	mov    0x14(%ebp),%edx
  80121e:	89 0a                	mov    %ecx,(%edx)
  801220:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801227:	8b 45 10             	mov    0x10(%ebp),%eax
  80122a:	01 c2                	add    %eax,%edx
  80122c:	8b 45 08             	mov    0x8(%ebp),%eax
  80122f:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801231:	eb 03                	jmp    801236 <strsplit+0x8f>
			string++;
  801233:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801236:	8b 45 08             	mov    0x8(%ebp),%eax
  801239:	8a 00                	mov    (%eax),%al
  80123b:	84 c0                	test   %al,%al
  80123d:	74 8b                	je     8011ca <strsplit+0x23>
  80123f:	8b 45 08             	mov    0x8(%ebp),%eax
  801242:	8a 00                	mov    (%eax),%al
  801244:	0f be c0             	movsbl %al,%eax
  801247:	50                   	push   %eax
  801248:	ff 75 0c             	pushl  0xc(%ebp)
  80124b:	e8 25 fa ff ff       	call   800c75 <strchr>
  801250:	83 c4 08             	add    $0x8,%esp
  801253:	85 c0                	test   %eax,%eax
  801255:	74 dc                	je     801233 <strsplit+0x8c>
			string++;
	}
  801257:	e9 6e ff ff ff       	jmp    8011ca <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  80125c:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  80125d:	8b 45 14             	mov    0x14(%ebp),%eax
  801260:	8b 00                	mov    (%eax),%eax
  801262:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801269:	8b 45 10             	mov    0x10(%ebp),%eax
  80126c:	01 d0                	add    %edx,%eax
  80126e:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801274:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801279:	c9                   	leave  
  80127a:	c3                   	ret    

0080127b <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  80127b:	55                   	push   %ebp
  80127c:	89 e5                	mov    %esp,%ebp
  80127e:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801281:	8b 45 08             	mov    0x8(%ebp),%eax
  801284:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801287:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80128e:	eb 4a                	jmp    8012da <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801290:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801293:	8b 45 08             	mov    0x8(%ebp),%eax
  801296:	01 c2                	add    %eax,%edx
  801298:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80129b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80129e:	01 c8                	add    %ecx,%eax
  8012a0:	8a 00                	mov    (%eax),%al
  8012a2:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  8012a4:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8012a7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012aa:	01 d0                	add    %edx,%eax
  8012ac:	8a 00                	mov    (%eax),%al
  8012ae:	3c 40                	cmp    $0x40,%al
  8012b0:	7e 25                	jle    8012d7 <str2lower+0x5c>
  8012b2:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8012b5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012b8:	01 d0                	add    %edx,%eax
  8012ba:	8a 00                	mov    (%eax),%al
  8012bc:	3c 5a                	cmp    $0x5a,%al
  8012be:	7f 17                	jg     8012d7 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8012c0:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8012c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8012c6:	01 d0                	add    %edx,%eax
  8012c8:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8012cb:	8b 55 08             	mov    0x8(%ebp),%edx
  8012ce:	01 ca                	add    %ecx,%edx
  8012d0:	8a 12                	mov    (%edx),%dl
  8012d2:	83 c2 20             	add    $0x20,%edx
  8012d5:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8012d7:	ff 45 fc             	incl   -0x4(%ebp)
  8012da:	ff 75 0c             	pushl  0xc(%ebp)
  8012dd:	e8 01 f8 ff ff       	call   800ae3 <strlen>
  8012e2:	83 c4 04             	add    $0x4,%esp
  8012e5:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8012e8:	7f a6                	jg     801290 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  8012ea:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8012ed:	c9                   	leave  
  8012ee:	c3                   	ret    

008012ef <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8012ef:	55                   	push   %ebp
  8012f0:	89 e5                	mov    %esp,%ebp
  8012f2:	57                   	push   %edi
  8012f3:	56                   	push   %esi
  8012f4:	53                   	push   %ebx
  8012f5:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8012f8:	8b 45 08             	mov    0x8(%ebp),%eax
  8012fb:	8b 55 0c             	mov    0xc(%ebp),%edx
  8012fe:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801301:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801304:	8b 7d 18             	mov    0x18(%ebp),%edi
  801307:	8b 75 1c             	mov    0x1c(%ebp),%esi
  80130a:	cd 30                	int    $0x30
  80130c:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  80130f:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801312:	83 c4 10             	add    $0x10,%esp
  801315:	5b                   	pop    %ebx
  801316:	5e                   	pop    %esi
  801317:	5f                   	pop    %edi
  801318:	5d                   	pop    %ebp
  801319:	c3                   	ret    

0080131a <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  80131a:	55                   	push   %ebp
  80131b:	89 e5                	mov    %esp,%ebp
  80131d:	83 ec 04             	sub    $0x4,%esp
  801320:	8b 45 10             	mov    0x10(%ebp),%eax
  801323:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801326:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801329:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80132d:	8b 45 08             	mov    0x8(%ebp),%eax
  801330:	6a 00                	push   $0x0
  801332:	51                   	push   %ecx
  801333:	52                   	push   %edx
  801334:	ff 75 0c             	pushl  0xc(%ebp)
  801337:	50                   	push   %eax
  801338:	6a 00                	push   $0x0
  80133a:	e8 b0 ff ff ff       	call   8012ef <syscall>
  80133f:	83 c4 18             	add    $0x18,%esp
}
  801342:	90                   	nop
  801343:	c9                   	leave  
  801344:	c3                   	ret    

00801345 <sys_cgetc>:

int
sys_cgetc(void)
{
  801345:	55                   	push   %ebp
  801346:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801348:	6a 00                	push   $0x0
  80134a:	6a 00                	push   $0x0
  80134c:	6a 00                	push   $0x0
  80134e:	6a 00                	push   $0x0
  801350:	6a 00                	push   $0x0
  801352:	6a 02                	push   $0x2
  801354:	e8 96 ff ff ff       	call   8012ef <syscall>
  801359:	83 c4 18             	add    $0x18,%esp
}
  80135c:	c9                   	leave  
  80135d:	c3                   	ret    

0080135e <sys_lock_cons>:

void sys_lock_cons(void)
{
  80135e:	55                   	push   %ebp
  80135f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801361:	6a 00                	push   $0x0
  801363:	6a 00                	push   $0x0
  801365:	6a 00                	push   $0x0
  801367:	6a 00                	push   $0x0
  801369:	6a 00                	push   $0x0
  80136b:	6a 03                	push   $0x3
  80136d:	e8 7d ff ff ff       	call   8012ef <syscall>
  801372:	83 c4 18             	add    $0x18,%esp
}
  801375:	90                   	nop
  801376:	c9                   	leave  
  801377:	c3                   	ret    

00801378 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801378:	55                   	push   %ebp
  801379:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  80137b:	6a 00                	push   $0x0
  80137d:	6a 00                	push   $0x0
  80137f:	6a 00                	push   $0x0
  801381:	6a 00                	push   $0x0
  801383:	6a 00                	push   $0x0
  801385:	6a 04                	push   $0x4
  801387:	e8 63 ff ff ff       	call   8012ef <syscall>
  80138c:	83 c4 18             	add    $0x18,%esp
}
  80138f:	90                   	nop
  801390:	c9                   	leave  
  801391:	c3                   	ret    

00801392 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801392:	55                   	push   %ebp
  801393:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801395:	8b 55 0c             	mov    0xc(%ebp),%edx
  801398:	8b 45 08             	mov    0x8(%ebp),%eax
  80139b:	6a 00                	push   $0x0
  80139d:	6a 00                	push   $0x0
  80139f:	6a 00                	push   $0x0
  8013a1:	52                   	push   %edx
  8013a2:	50                   	push   %eax
  8013a3:	6a 08                	push   $0x8
  8013a5:	e8 45 ff ff ff       	call   8012ef <syscall>
  8013aa:	83 c4 18             	add    $0x18,%esp
}
  8013ad:	c9                   	leave  
  8013ae:	c3                   	ret    

008013af <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8013af:	55                   	push   %ebp
  8013b0:	89 e5                	mov    %esp,%ebp
  8013b2:	56                   	push   %esi
  8013b3:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8013b4:	8b 75 18             	mov    0x18(%ebp),%esi
  8013b7:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8013ba:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8013bd:	8b 55 0c             	mov    0xc(%ebp),%edx
  8013c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8013c3:	56                   	push   %esi
  8013c4:	53                   	push   %ebx
  8013c5:	51                   	push   %ecx
  8013c6:	52                   	push   %edx
  8013c7:	50                   	push   %eax
  8013c8:	6a 09                	push   $0x9
  8013ca:	e8 20 ff ff ff       	call   8012ef <syscall>
  8013cf:	83 c4 18             	add    $0x18,%esp
}
  8013d2:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8013d5:	5b                   	pop    %ebx
  8013d6:	5e                   	pop    %esi
  8013d7:	5d                   	pop    %ebp
  8013d8:	c3                   	ret    

008013d9 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8013d9:	55                   	push   %ebp
  8013da:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8013dc:	6a 00                	push   $0x0
  8013de:	6a 00                	push   $0x0
  8013e0:	6a 00                	push   $0x0
  8013e2:	6a 00                	push   $0x0
  8013e4:	ff 75 08             	pushl  0x8(%ebp)
  8013e7:	6a 0a                	push   $0xa
  8013e9:	e8 01 ff ff ff       	call   8012ef <syscall>
  8013ee:	83 c4 18             	add    $0x18,%esp
}
  8013f1:	c9                   	leave  
  8013f2:	c3                   	ret    

008013f3 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8013f3:	55                   	push   %ebp
  8013f4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8013f6:	6a 00                	push   $0x0
  8013f8:	6a 00                	push   $0x0
  8013fa:	6a 00                	push   $0x0
  8013fc:	ff 75 0c             	pushl  0xc(%ebp)
  8013ff:	ff 75 08             	pushl  0x8(%ebp)
  801402:	6a 0b                	push   $0xb
  801404:	e8 e6 fe ff ff       	call   8012ef <syscall>
  801409:	83 c4 18             	add    $0x18,%esp
}
  80140c:	c9                   	leave  
  80140d:	c3                   	ret    

0080140e <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  80140e:	55                   	push   %ebp
  80140f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801411:	6a 00                	push   $0x0
  801413:	6a 00                	push   $0x0
  801415:	6a 00                	push   $0x0
  801417:	6a 00                	push   $0x0
  801419:	6a 00                	push   $0x0
  80141b:	6a 0c                	push   $0xc
  80141d:	e8 cd fe ff ff       	call   8012ef <syscall>
  801422:	83 c4 18             	add    $0x18,%esp
}
  801425:	c9                   	leave  
  801426:	c3                   	ret    

00801427 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801427:	55                   	push   %ebp
  801428:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  80142a:	6a 00                	push   $0x0
  80142c:	6a 00                	push   $0x0
  80142e:	6a 00                	push   $0x0
  801430:	6a 00                	push   $0x0
  801432:	6a 00                	push   $0x0
  801434:	6a 0d                	push   $0xd
  801436:	e8 b4 fe ff ff       	call   8012ef <syscall>
  80143b:	83 c4 18             	add    $0x18,%esp
}
  80143e:	c9                   	leave  
  80143f:	c3                   	ret    

00801440 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801440:	55                   	push   %ebp
  801441:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801443:	6a 00                	push   $0x0
  801445:	6a 00                	push   $0x0
  801447:	6a 00                	push   $0x0
  801449:	6a 00                	push   $0x0
  80144b:	6a 00                	push   $0x0
  80144d:	6a 0e                	push   $0xe
  80144f:	e8 9b fe ff ff       	call   8012ef <syscall>
  801454:	83 c4 18             	add    $0x18,%esp
}
  801457:	c9                   	leave  
  801458:	c3                   	ret    

00801459 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801459:	55                   	push   %ebp
  80145a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  80145c:	6a 00                	push   $0x0
  80145e:	6a 00                	push   $0x0
  801460:	6a 00                	push   $0x0
  801462:	6a 00                	push   $0x0
  801464:	6a 00                	push   $0x0
  801466:	6a 0f                	push   $0xf
  801468:	e8 82 fe ff ff       	call   8012ef <syscall>
  80146d:	83 c4 18             	add    $0x18,%esp
}
  801470:	c9                   	leave  
  801471:	c3                   	ret    

00801472 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801472:	55                   	push   %ebp
  801473:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801475:	6a 00                	push   $0x0
  801477:	6a 00                	push   $0x0
  801479:	6a 00                	push   $0x0
  80147b:	6a 00                	push   $0x0
  80147d:	ff 75 08             	pushl  0x8(%ebp)
  801480:	6a 10                	push   $0x10
  801482:	e8 68 fe ff ff       	call   8012ef <syscall>
  801487:	83 c4 18             	add    $0x18,%esp
}
  80148a:	c9                   	leave  
  80148b:	c3                   	ret    

0080148c <sys_scarce_memory>:

void sys_scarce_memory()
{
  80148c:	55                   	push   %ebp
  80148d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  80148f:	6a 00                	push   $0x0
  801491:	6a 00                	push   $0x0
  801493:	6a 00                	push   $0x0
  801495:	6a 00                	push   $0x0
  801497:	6a 00                	push   $0x0
  801499:	6a 11                	push   $0x11
  80149b:	e8 4f fe ff ff       	call   8012ef <syscall>
  8014a0:	83 c4 18             	add    $0x18,%esp
}
  8014a3:	90                   	nop
  8014a4:	c9                   	leave  
  8014a5:	c3                   	ret    

008014a6 <sys_cputc>:

void
sys_cputc(const char c)
{
  8014a6:	55                   	push   %ebp
  8014a7:	89 e5                	mov    %esp,%ebp
  8014a9:	83 ec 04             	sub    $0x4,%esp
  8014ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8014af:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8014b2:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8014b6:	6a 00                	push   $0x0
  8014b8:	6a 00                	push   $0x0
  8014ba:	6a 00                	push   $0x0
  8014bc:	6a 00                	push   $0x0
  8014be:	50                   	push   %eax
  8014bf:	6a 01                	push   $0x1
  8014c1:	e8 29 fe ff ff       	call   8012ef <syscall>
  8014c6:	83 c4 18             	add    $0x18,%esp
}
  8014c9:	90                   	nop
  8014ca:	c9                   	leave  
  8014cb:	c3                   	ret    

008014cc <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8014cc:	55                   	push   %ebp
  8014cd:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8014cf:	6a 00                	push   $0x0
  8014d1:	6a 00                	push   $0x0
  8014d3:	6a 00                	push   $0x0
  8014d5:	6a 00                	push   $0x0
  8014d7:	6a 00                	push   $0x0
  8014d9:	6a 14                	push   $0x14
  8014db:	e8 0f fe ff ff       	call   8012ef <syscall>
  8014e0:	83 c4 18             	add    $0x18,%esp
}
  8014e3:	90                   	nop
  8014e4:	c9                   	leave  
  8014e5:	c3                   	ret    

008014e6 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8014e6:	55                   	push   %ebp
  8014e7:	89 e5                	mov    %esp,%ebp
  8014e9:	83 ec 04             	sub    $0x4,%esp
  8014ec:	8b 45 10             	mov    0x10(%ebp),%eax
  8014ef:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8014f2:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8014f5:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8014f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8014fc:	6a 00                	push   $0x0
  8014fe:	51                   	push   %ecx
  8014ff:	52                   	push   %edx
  801500:	ff 75 0c             	pushl  0xc(%ebp)
  801503:	50                   	push   %eax
  801504:	6a 15                	push   $0x15
  801506:	e8 e4 fd ff ff       	call   8012ef <syscall>
  80150b:	83 c4 18             	add    $0x18,%esp
}
  80150e:	c9                   	leave  
  80150f:	c3                   	ret    

00801510 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801510:	55                   	push   %ebp
  801511:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801513:	8b 55 10             	mov    0x10(%ebp),%edx
  801516:	8b 45 0c             	mov    0xc(%ebp),%eax
  801519:	6a 00                	push   $0x0
  80151b:	6a 00                	push   $0x0
  80151d:	52                   	push   %edx
  80151e:	50                   	push   %eax
  80151f:	ff 75 08             	pushl  0x8(%ebp)
  801522:	6a 16                	push   $0x16
  801524:	e8 c6 fd ff ff       	call   8012ef <syscall>
  801529:	83 c4 18             	add    $0x18,%esp
}
  80152c:	c9                   	leave  
  80152d:	c3                   	ret    

0080152e <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  80152e:	55                   	push   %ebp
  80152f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801531:	8b 55 0c             	mov    0xc(%ebp),%edx
  801534:	8b 45 08             	mov    0x8(%ebp),%eax
  801537:	6a 00                	push   $0x0
  801539:	6a 00                	push   $0x0
  80153b:	6a 00                	push   $0x0
  80153d:	52                   	push   %edx
  80153e:	50                   	push   %eax
  80153f:	6a 17                	push   $0x17
  801541:	e8 a9 fd ff ff       	call   8012ef <syscall>
  801546:	83 c4 18             	add    $0x18,%esp
}
  801549:	c9                   	leave  
  80154a:	c3                   	ret    

0080154b <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  80154b:	55                   	push   %ebp
  80154c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80154e:	8b 55 0c             	mov    0xc(%ebp),%edx
  801551:	8b 45 08             	mov    0x8(%ebp),%eax
  801554:	6a 00                	push   $0x0
  801556:	6a 00                	push   $0x0
  801558:	6a 00                	push   $0x0
  80155a:	52                   	push   %edx
  80155b:	50                   	push   %eax
  80155c:	6a 18                	push   $0x18
  80155e:	e8 8c fd ff ff       	call   8012ef <syscall>
  801563:	83 c4 18             	add    $0x18,%esp
}
  801566:	c9                   	leave  
  801567:	c3                   	ret    

00801568 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801568:	55                   	push   %ebp
  801569:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  80156b:	8b 45 08             	mov    0x8(%ebp),%eax
  80156e:	6a 00                	push   $0x0
  801570:	ff 75 14             	pushl  0x14(%ebp)
  801573:	ff 75 10             	pushl  0x10(%ebp)
  801576:	ff 75 0c             	pushl  0xc(%ebp)
  801579:	50                   	push   %eax
  80157a:	6a 19                	push   $0x19
  80157c:	e8 6e fd ff ff       	call   8012ef <syscall>
  801581:	83 c4 18             	add    $0x18,%esp
}
  801584:	c9                   	leave  
  801585:	c3                   	ret    

00801586 <sys_run_env>:

void sys_run_env(int32 envId)
{
  801586:	55                   	push   %ebp
  801587:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801589:	8b 45 08             	mov    0x8(%ebp),%eax
  80158c:	6a 00                	push   $0x0
  80158e:	6a 00                	push   $0x0
  801590:	6a 00                	push   $0x0
  801592:	6a 00                	push   $0x0
  801594:	50                   	push   %eax
  801595:	6a 1a                	push   $0x1a
  801597:	e8 53 fd ff ff       	call   8012ef <syscall>
  80159c:	83 c4 18             	add    $0x18,%esp
}
  80159f:	90                   	nop
  8015a0:	c9                   	leave  
  8015a1:	c3                   	ret    

008015a2 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8015a2:	55                   	push   %ebp
  8015a3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8015a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8015a8:	6a 00                	push   $0x0
  8015aa:	6a 00                	push   $0x0
  8015ac:	6a 00                	push   $0x0
  8015ae:	6a 00                	push   $0x0
  8015b0:	50                   	push   %eax
  8015b1:	6a 1b                	push   $0x1b
  8015b3:	e8 37 fd ff ff       	call   8012ef <syscall>
  8015b8:	83 c4 18             	add    $0x18,%esp
}
  8015bb:	c9                   	leave  
  8015bc:	c3                   	ret    

008015bd <sys_getenvid>:

int32 sys_getenvid(void)
{
  8015bd:	55                   	push   %ebp
  8015be:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8015c0:	6a 00                	push   $0x0
  8015c2:	6a 00                	push   $0x0
  8015c4:	6a 00                	push   $0x0
  8015c6:	6a 00                	push   $0x0
  8015c8:	6a 00                	push   $0x0
  8015ca:	6a 05                	push   $0x5
  8015cc:	e8 1e fd ff ff       	call   8012ef <syscall>
  8015d1:	83 c4 18             	add    $0x18,%esp
}
  8015d4:	c9                   	leave  
  8015d5:	c3                   	ret    

008015d6 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8015d6:	55                   	push   %ebp
  8015d7:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8015d9:	6a 00                	push   $0x0
  8015db:	6a 00                	push   $0x0
  8015dd:	6a 00                	push   $0x0
  8015df:	6a 00                	push   $0x0
  8015e1:	6a 00                	push   $0x0
  8015e3:	6a 06                	push   $0x6
  8015e5:	e8 05 fd ff ff       	call   8012ef <syscall>
  8015ea:	83 c4 18             	add    $0x18,%esp
}
  8015ed:	c9                   	leave  
  8015ee:	c3                   	ret    

008015ef <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8015ef:	55                   	push   %ebp
  8015f0:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8015f2:	6a 00                	push   $0x0
  8015f4:	6a 00                	push   $0x0
  8015f6:	6a 00                	push   $0x0
  8015f8:	6a 00                	push   $0x0
  8015fa:	6a 00                	push   $0x0
  8015fc:	6a 07                	push   $0x7
  8015fe:	e8 ec fc ff ff       	call   8012ef <syscall>
  801603:	83 c4 18             	add    $0x18,%esp
}
  801606:	c9                   	leave  
  801607:	c3                   	ret    

00801608 <sys_exit_env>:


void sys_exit_env(void)
{
  801608:	55                   	push   %ebp
  801609:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  80160b:	6a 00                	push   $0x0
  80160d:	6a 00                	push   $0x0
  80160f:	6a 00                	push   $0x0
  801611:	6a 00                	push   $0x0
  801613:	6a 00                	push   $0x0
  801615:	6a 1c                	push   $0x1c
  801617:	e8 d3 fc ff ff       	call   8012ef <syscall>
  80161c:	83 c4 18             	add    $0x18,%esp
}
  80161f:	90                   	nop
  801620:	c9                   	leave  
  801621:	c3                   	ret    

00801622 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  801622:	55                   	push   %ebp
  801623:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801625:	6a 00                	push   $0x0
  801627:	6a 00                	push   $0x0
  801629:	ff 75 10             	pushl  0x10(%ebp)
  80162c:	ff 75 0c             	pushl  0xc(%ebp)
  80162f:	ff 75 08             	pushl  0x8(%ebp)
  801632:	6a 13                	push   $0x13
  801634:	e8 b6 fc ff ff       	call   8012ef <syscall>
  801639:	83 c4 18             	add    $0x18,%esp
	return ;
  80163c:	90                   	nop
}
  80163d:	c9                   	leave  
  80163e:	c3                   	ret    

0080163f <sys_rcr2>:
uint32 sys_rcr2()
{
  80163f:	55                   	push   %ebp
  801640:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801642:	6a 00                	push   $0x0
  801644:	6a 00                	push   $0x0
  801646:	6a 00                	push   $0x0
  801648:	6a 00                	push   $0x0
  80164a:	6a 00                	push   $0x0
  80164c:	6a 1e                	push   $0x1e
  80164e:	e8 9c fc ff ff       	call   8012ef <syscall>
  801653:	83 c4 18             	add    $0x18,%esp
}
  801656:	c9                   	leave  
  801657:	c3                   	ret    

00801658 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801658:	55                   	push   %ebp
  801659:	89 e5                	mov    %esp,%ebp
  80165b:	83 ec 04             	sub    $0x4,%esp
  80165e:	8b 45 08             	mov    0x8(%ebp),%eax
  801661:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801664:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801668:	6a 00                	push   $0x0
  80166a:	6a 00                	push   $0x0
  80166c:	6a 00                	push   $0x0
  80166e:	6a 00                	push   $0x0
  801670:	50                   	push   %eax
  801671:	6a 1f                	push   $0x1f
  801673:	e8 77 fc ff ff       	call   8012ef <syscall>
  801678:	83 c4 18             	add    $0x18,%esp
	return ;
  80167b:	90                   	nop
}
  80167c:	c9                   	leave  
  80167d:	c3                   	ret    

0080167e <rsttst>:
void rsttst()
{
  80167e:	55                   	push   %ebp
  80167f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801681:	6a 00                	push   $0x0
  801683:	6a 00                	push   $0x0
  801685:	6a 00                	push   $0x0
  801687:	6a 00                	push   $0x0
  801689:	6a 00                	push   $0x0
  80168b:	6a 21                	push   $0x21
  80168d:	e8 5d fc ff ff       	call   8012ef <syscall>
  801692:	83 c4 18             	add    $0x18,%esp
	return ;
  801695:	90                   	nop
}
  801696:	c9                   	leave  
  801697:	c3                   	ret    

00801698 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801698:	55                   	push   %ebp
  801699:	89 e5                	mov    %esp,%ebp
  80169b:	83 ec 04             	sub    $0x4,%esp
  80169e:	8b 45 14             	mov    0x14(%ebp),%eax
  8016a1:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8016a4:	8b 55 18             	mov    0x18(%ebp),%edx
  8016a7:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8016ab:	52                   	push   %edx
  8016ac:	50                   	push   %eax
  8016ad:	ff 75 10             	pushl  0x10(%ebp)
  8016b0:	ff 75 0c             	pushl  0xc(%ebp)
  8016b3:	ff 75 08             	pushl  0x8(%ebp)
  8016b6:	6a 20                	push   $0x20
  8016b8:	e8 32 fc ff ff       	call   8012ef <syscall>
  8016bd:	83 c4 18             	add    $0x18,%esp
	return ;
  8016c0:	90                   	nop
}
  8016c1:	c9                   	leave  
  8016c2:	c3                   	ret    

008016c3 <chktst>:
void chktst(uint32 n)
{
  8016c3:	55                   	push   %ebp
  8016c4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8016c6:	6a 00                	push   $0x0
  8016c8:	6a 00                	push   $0x0
  8016ca:	6a 00                	push   $0x0
  8016cc:	6a 00                	push   $0x0
  8016ce:	ff 75 08             	pushl  0x8(%ebp)
  8016d1:	6a 22                	push   $0x22
  8016d3:	e8 17 fc ff ff       	call   8012ef <syscall>
  8016d8:	83 c4 18             	add    $0x18,%esp
	return ;
  8016db:	90                   	nop
}
  8016dc:	c9                   	leave  
  8016dd:	c3                   	ret    

008016de <inctst>:

void inctst()
{
  8016de:	55                   	push   %ebp
  8016df:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  8016e1:	6a 00                	push   $0x0
  8016e3:	6a 00                	push   $0x0
  8016e5:	6a 00                	push   $0x0
  8016e7:	6a 00                	push   $0x0
  8016e9:	6a 00                	push   $0x0
  8016eb:	6a 23                	push   $0x23
  8016ed:	e8 fd fb ff ff       	call   8012ef <syscall>
  8016f2:	83 c4 18             	add    $0x18,%esp
	return ;
  8016f5:	90                   	nop
}
  8016f6:	c9                   	leave  
  8016f7:	c3                   	ret    

008016f8 <gettst>:
uint32 gettst()
{
  8016f8:	55                   	push   %ebp
  8016f9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  8016fb:	6a 00                	push   $0x0
  8016fd:	6a 00                	push   $0x0
  8016ff:	6a 00                	push   $0x0
  801701:	6a 00                	push   $0x0
  801703:	6a 00                	push   $0x0
  801705:	6a 24                	push   $0x24
  801707:	e8 e3 fb ff ff       	call   8012ef <syscall>
  80170c:	83 c4 18             	add    $0x18,%esp
}
  80170f:	c9                   	leave  
  801710:	c3                   	ret    

00801711 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801711:	55                   	push   %ebp
  801712:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801714:	6a 00                	push   $0x0
  801716:	6a 00                	push   $0x0
  801718:	6a 00                	push   $0x0
  80171a:	6a 00                	push   $0x0
  80171c:	6a 00                	push   $0x0
  80171e:	6a 25                	push   $0x25
  801720:	e8 ca fb ff ff       	call   8012ef <syscall>
  801725:	83 c4 18             	add    $0x18,%esp
  801728:	a3 b8 30 98 00       	mov    %eax,0x9830b8
	return uheapPlaceStrategy ;
  80172d:	a1 b8 30 98 00       	mov    0x9830b8,%eax
}
  801732:	c9                   	leave  
  801733:	c3                   	ret    

00801734 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801734:	55                   	push   %ebp
  801735:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801737:	8b 45 08             	mov    0x8(%ebp),%eax
  80173a:	a3 b8 30 98 00       	mov    %eax,0x9830b8
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  80173f:	6a 00                	push   $0x0
  801741:	6a 00                	push   $0x0
  801743:	6a 00                	push   $0x0
  801745:	6a 00                	push   $0x0
  801747:	ff 75 08             	pushl  0x8(%ebp)
  80174a:	6a 26                	push   $0x26
  80174c:	e8 9e fb ff ff       	call   8012ef <syscall>
  801751:	83 c4 18             	add    $0x18,%esp
	return ;
  801754:	90                   	nop
}
  801755:	c9                   	leave  
  801756:	c3                   	ret    

00801757 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801757:	55                   	push   %ebp
  801758:	89 e5                	mov    %esp,%ebp
  80175a:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  80175b:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80175e:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801761:	8b 55 0c             	mov    0xc(%ebp),%edx
  801764:	8b 45 08             	mov    0x8(%ebp),%eax
  801767:	6a 00                	push   $0x0
  801769:	53                   	push   %ebx
  80176a:	51                   	push   %ecx
  80176b:	52                   	push   %edx
  80176c:	50                   	push   %eax
  80176d:	6a 27                	push   $0x27
  80176f:	e8 7b fb ff ff       	call   8012ef <syscall>
  801774:	83 c4 18             	add    $0x18,%esp
}
  801777:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80177a:	c9                   	leave  
  80177b:	c3                   	ret    

0080177c <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  80177c:	55                   	push   %ebp
  80177d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  80177f:	8b 55 0c             	mov    0xc(%ebp),%edx
  801782:	8b 45 08             	mov    0x8(%ebp),%eax
  801785:	6a 00                	push   $0x0
  801787:	6a 00                	push   $0x0
  801789:	6a 00                	push   $0x0
  80178b:	52                   	push   %edx
  80178c:	50                   	push   %eax
  80178d:	6a 28                	push   $0x28
  80178f:	e8 5b fb ff ff       	call   8012ef <syscall>
  801794:	83 c4 18             	add    $0x18,%esp
}
  801797:	c9                   	leave  
  801798:	c3                   	ret    

00801799 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801799:	55                   	push   %ebp
  80179a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  80179c:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80179f:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8017a5:	6a 00                	push   $0x0
  8017a7:	51                   	push   %ecx
  8017a8:	ff 75 10             	pushl  0x10(%ebp)
  8017ab:	52                   	push   %edx
  8017ac:	50                   	push   %eax
  8017ad:	6a 29                	push   $0x29
  8017af:	e8 3b fb ff ff       	call   8012ef <syscall>
  8017b4:	83 c4 18             	add    $0x18,%esp
}
  8017b7:	c9                   	leave  
  8017b8:	c3                   	ret    

008017b9 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8017b9:	55                   	push   %ebp
  8017ba:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8017bc:	6a 00                	push   $0x0
  8017be:	6a 00                	push   $0x0
  8017c0:	ff 75 10             	pushl  0x10(%ebp)
  8017c3:	ff 75 0c             	pushl  0xc(%ebp)
  8017c6:	ff 75 08             	pushl  0x8(%ebp)
  8017c9:	6a 12                	push   $0x12
  8017cb:	e8 1f fb ff ff       	call   8012ef <syscall>
  8017d0:	83 c4 18             	add    $0x18,%esp
	return ;
  8017d3:	90                   	nop
}
  8017d4:	c9                   	leave  
  8017d5:	c3                   	ret    

008017d6 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  8017d6:	55                   	push   %ebp
  8017d7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  8017d9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8017df:	6a 00                	push   $0x0
  8017e1:	6a 00                	push   $0x0
  8017e3:	6a 00                	push   $0x0
  8017e5:	52                   	push   %edx
  8017e6:	50                   	push   %eax
  8017e7:	6a 2a                	push   $0x2a
  8017e9:	e8 01 fb ff ff       	call   8012ef <syscall>
  8017ee:	83 c4 18             	add    $0x18,%esp
	return;
  8017f1:	90                   	nop
}
  8017f2:	c9                   	leave  
  8017f3:	c3                   	ret    

008017f4 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  8017f4:	55                   	push   %ebp
  8017f5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  8017f7:	6a 00                	push   $0x0
  8017f9:	6a 00                	push   $0x0
  8017fb:	6a 00                	push   $0x0
  8017fd:	6a 00                	push   $0x0
  8017ff:	6a 00                	push   $0x0
  801801:	6a 2b                	push   $0x2b
  801803:	e8 e7 fa ff ff       	call   8012ef <syscall>
  801808:	83 c4 18             	add    $0x18,%esp
}
  80180b:	c9                   	leave  
  80180c:	c3                   	ret    

0080180d <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  80180d:	55                   	push   %ebp
  80180e:	89 e5                	mov    %esp,%ebp
  801810:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801813:	83 ec 04             	sub    $0x4,%esp
  801816:	68 88 22 80 00       	push   $0x802288
  80181b:	68 0a 01 00 00       	push   $0x10a
  801820:	68 98 22 80 00       	push   $0x802298
  801825:	e8 38 00 00 00       	call   801862 <_panic>

0080182a <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  80182a:	55                   	push   %ebp
  80182b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  80182d:	6a 00                	push   $0x0
  80182f:	6a 00                	push   $0x0
  801831:	6a 00                	push   $0x0
  801833:	ff 75 0c             	pushl  0xc(%ebp)
  801836:	ff 75 08             	pushl  0x8(%ebp)
  801839:	6a 33                	push   $0x33
  80183b:	e8 af fa ff ff       	call   8012ef <syscall>
  801840:	83 c4 18             	add    $0x18,%esp
	return;
  801843:	90                   	nop
}
  801844:	c9                   	leave  
  801845:	c3                   	ret    

00801846 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801846:	55                   	push   %ebp
  801847:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801849:	6a 00                	push   $0x0
  80184b:	6a 00                	push   $0x0
  80184d:	6a 00                	push   $0x0
  80184f:	ff 75 0c             	pushl  0xc(%ebp)
  801852:	ff 75 08             	pushl  0x8(%ebp)
  801855:	6a 34                	push   $0x34
  801857:	e8 93 fa ff ff       	call   8012ef <syscall>
  80185c:	83 c4 18             	add    $0x18,%esp
	return ;
  80185f:	90                   	nop
}
  801860:	c9                   	leave  
  801861:	c3                   	ret    

00801862 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  801862:	55                   	push   %ebp
  801863:	89 e5                	mov    %esp,%ebp
  801865:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  801868:	8d 45 10             	lea    0x10(%ebp),%eax
  80186b:	83 c0 04             	add    $0x4,%eax
  80186e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  801871:	a1 ac 31 a0 00       	mov    0xa031ac,%eax
  801876:	85 c0                	test   %eax,%eax
  801878:	74 16                	je     801890 <_panic+0x2e>
		cprintf("%s: ", argv0);
  80187a:	a1 ac 31 a0 00       	mov    0xa031ac,%eax
  80187f:	83 ec 08             	sub    $0x8,%esp
  801882:	50                   	push   %eax
  801883:	68 a8 22 80 00       	push   $0x8022a8
  801888:	e8 7d eb ff ff       	call   80040a <cprintf>
  80188d:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  801890:	a1 04 30 80 00       	mov    0x803004,%eax
  801895:	83 ec 0c             	sub    $0xc,%esp
  801898:	ff 75 0c             	pushl  0xc(%ebp)
  80189b:	ff 75 08             	pushl  0x8(%ebp)
  80189e:	50                   	push   %eax
  80189f:	68 b0 22 80 00       	push   $0x8022b0
  8018a4:	6a 74                	push   $0x74
  8018a6:	e8 8c eb ff ff       	call   800437 <cprintf_colored>
  8018ab:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8018ae:	8b 45 10             	mov    0x10(%ebp),%eax
  8018b1:	83 ec 08             	sub    $0x8,%esp
  8018b4:	ff 75 f4             	pushl  -0xc(%ebp)
  8018b7:	50                   	push   %eax
  8018b8:	e8 de ea ff ff       	call   80039b <vcprintf>
  8018bd:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8018c0:	83 ec 08             	sub    $0x8,%esp
  8018c3:	6a 00                	push   $0x0
  8018c5:	68 d8 22 80 00       	push   $0x8022d8
  8018ca:	e8 cc ea ff ff       	call   80039b <vcprintf>
  8018cf:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  8018d2:	e8 45 ea ff ff       	call   80031c <exit>

	// should not return here
	while (1) ;
  8018d7:	eb fe                	jmp    8018d7 <_panic+0x75>

008018d9 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  8018d9:	55                   	push   %ebp
  8018da:	89 e5                	mov    %esp,%ebp
  8018dc:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  8018df:	a1 20 30 80 00       	mov    0x803020,%eax
  8018e4:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8018ea:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018ed:	39 c2                	cmp    %eax,%edx
  8018ef:	74 14                	je     801905 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  8018f1:	83 ec 04             	sub    $0x4,%esp
  8018f4:	68 dc 22 80 00       	push   $0x8022dc
  8018f9:	6a 26                	push   $0x26
  8018fb:	68 28 23 80 00       	push   $0x802328
  801900:	e8 5d ff ff ff       	call   801862 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  801905:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  80190c:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801913:	e9 c5 00 00 00       	jmp    8019dd <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  801918:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80191b:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801922:	8b 45 08             	mov    0x8(%ebp),%eax
  801925:	01 d0                	add    %edx,%eax
  801927:	8b 00                	mov    (%eax),%eax
  801929:	85 c0                	test   %eax,%eax
  80192b:	75 08                	jne    801935 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  80192d:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  801930:	e9 a5 00 00 00       	jmp    8019da <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  801935:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80193c:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  801943:	eb 69                	jmp    8019ae <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  801945:	a1 20 30 80 00       	mov    0x803020,%eax
  80194a:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801950:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801953:	89 d0                	mov    %edx,%eax
  801955:	01 c0                	add    %eax,%eax
  801957:	01 d0                	add    %edx,%eax
  801959:	c1 e0 03             	shl    $0x3,%eax
  80195c:	01 c8                	add    %ecx,%eax
  80195e:	8a 40 04             	mov    0x4(%eax),%al
  801961:	84 c0                	test   %al,%al
  801963:	75 46                	jne    8019ab <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801965:	a1 20 30 80 00       	mov    0x803020,%eax
  80196a:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801970:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801973:	89 d0                	mov    %edx,%eax
  801975:	01 c0                	add    %eax,%eax
  801977:	01 d0                	add    %edx,%eax
  801979:	c1 e0 03             	shl    $0x3,%eax
  80197c:	01 c8                	add    %ecx,%eax
  80197e:	8b 00                	mov    (%eax),%eax
  801980:	89 45 dc             	mov    %eax,-0x24(%ebp)
  801983:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801986:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  80198b:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  80198d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801990:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  801997:	8b 45 08             	mov    0x8(%ebp),%eax
  80199a:	01 c8                	add    %ecx,%eax
  80199c:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80199e:	39 c2                	cmp    %eax,%edx
  8019a0:	75 09                	jne    8019ab <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  8019a2:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  8019a9:	eb 15                	jmp    8019c0 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8019ab:	ff 45 e8             	incl   -0x18(%ebp)
  8019ae:	a1 20 30 80 00       	mov    0x803020,%eax
  8019b3:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8019b9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8019bc:	39 c2                	cmp    %eax,%edx
  8019be:	77 85                	ja     801945 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  8019c0:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8019c4:	75 14                	jne    8019da <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  8019c6:	83 ec 04             	sub    $0x4,%esp
  8019c9:	68 34 23 80 00       	push   $0x802334
  8019ce:	6a 3a                	push   $0x3a
  8019d0:	68 28 23 80 00       	push   $0x802328
  8019d5:	e8 88 fe ff ff       	call   801862 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  8019da:	ff 45 f0             	incl   -0x10(%ebp)
  8019dd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8019e0:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8019e3:	0f 8c 2f ff ff ff    	jl     801918 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  8019e9:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8019f0:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8019f7:	eb 26                	jmp    801a1f <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8019f9:	a1 20 30 80 00       	mov    0x803020,%eax
  8019fe:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801a04:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801a07:	89 d0                	mov    %edx,%eax
  801a09:	01 c0                	add    %eax,%eax
  801a0b:	01 d0                	add    %edx,%eax
  801a0d:	c1 e0 03             	shl    $0x3,%eax
  801a10:	01 c8                	add    %ecx,%eax
  801a12:	8a 40 04             	mov    0x4(%eax),%al
  801a15:	3c 01                	cmp    $0x1,%al
  801a17:	75 03                	jne    801a1c <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  801a19:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801a1c:	ff 45 e0             	incl   -0x20(%ebp)
  801a1f:	a1 20 30 80 00       	mov    0x803020,%eax
  801a24:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801a2a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a2d:	39 c2                	cmp    %eax,%edx
  801a2f:	77 c8                	ja     8019f9 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  801a31:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a34:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  801a37:	74 14                	je     801a4d <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  801a39:	83 ec 04             	sub    $0x4,%esp
  801a3c:	68 88 23 80 00       	push   $0x802388
  801a41:	6a 44                	push   $0x44
  801a43:	68 28 23 80 00       	push   $0x802328
  801a48:	e8 15 fe ff ff       	call   801862 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  801a4d:	90                   	nop
  801a4e:	c9                   	leave  
  801a4f:	c3                   	ret    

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
