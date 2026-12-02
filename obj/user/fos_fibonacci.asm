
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
  800057:	e8 aa 0b 00 00       	call   800c06 <atomic_readline>
  80005c:	83 c4 10             	add    $0x10,%esp

	i1 = strtol(buff1, NULL, 10);
  80005f:	83 ec 04             	sub    $0x4,%esp
  800062:	6a 0a                	push   $0xa
  800064:	6a 00                	push   $0x0
  800066:	8d 85 e8 fe ff ff    	lea    -0x118(%ebp),%eax
  80006c:	50                   	push   %eax
  80006d:	e8 ac 10 00 00       	call   80111e <strtol>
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
  80009a:	e8 01 04 00 00       	call   8004a0 <atomic_cprintf>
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
  8000f9:	e8 04 17 00 00       	call   801802 <sys_getenvindex>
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
  80015e:	0f 84 b8 01 00 00    	je     80031c <libmain+0x22f>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800164:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80016a:	bb b4 20 80 00       	mov    $0x8020b4,%ebx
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
  8001a2:	e8 5b 18 00 00       	call   801a02 <sys_utilities>
  8001a7:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8001aa:	e8 db 13 00 00       	call   80158a <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8001af:	83 ec 0c             	sub    $0xc,%esp
  8001b2:	68 90 1f 80 00       	push   $0x801f90
  8001b7:	e8 72 02 00 00       	call   80042e <cprintf>
  8001bc:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  8001bf:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8001c2:	85 c0                	test   %eax,%eax
  8001c4:	74 58                	je     80021e <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8001c6:	e8 55 18 00 00       	call   801a20 <sys_get_optimal_num_faults>
  8001cb:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8001ce:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8001d4:	bb 18 21 80 00       	mov    $0x802118,%ebx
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
  800201:	e8 fc 17 00 00       	call   801a02 <sys_utilities>
  800206:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800209:	83 ec 08             	sub    $0x8,%esp
  80020c:	ff 75 dc             	pushl  -0x24(%ebp)
  80020f:	68 b8 1f 80 00       	push   $0x801fb8
  800214:	e8 15 02 00 00       	call   80042e <cprintf>
  800219:	83 c4 10             	add    $0x10,%esp
  80021c:	eb 59                	jmp    800277 <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  80021e:	a1 20 30 80 00       	mov    0x803020,%eax
  800223:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  800229:	a1 20 30 80 00       	mov    0x803020,%eax
  80022e:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800234:	83 ec 04             	sub    $0x4,%esp
  800237:	52                   	push   %edx
  800238:	50                   	push   %eax
  800239:	68 dc 1f 80 00       	push   $0x801fdc
  80023e:	e8 eb 01 00 00       	call   80042e <cprintf>
  800243:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800246:	a1 20 30 80 00       	mov    0x803020,%eax
  80024b:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  800251:	a1 20 30 80 00       	mov    0x803020,%eax
  800256:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  80025c:	a1 20 30 80 00       	mov    0x803020,%eax
  800261:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  800267:	51                   	push   %ecx
  800268:	52                   	push   %edx
  800269:	50                   	push   %eax
  80026a:	68 04 20 80 00       	push   $0x802004
  80026f:	e8 ba 01 00 00       	call   80042e <cprintf>
  800274:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  800277:	a1 20 30 80 00       	mov    0x803020,%eax
  80027c:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  800282:	83 ec 08             	sub    $0x8,%esp
  800285:	50                   	push   %eax
  800286:	68 5c 20 80 00       	push   $0x80205c
  80028b:	e8 9e 01 00 00       	call   80042e <cprintf>
  800290:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  800293:	83 ec 0c             	sub    $0xc,%esp
  800296:	68 70 20 80 00       	push   $0x802070
  80029b:	e8 8e 01 00 00       	call   80042e <cprintf>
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
  8002c5:	68 87 20 80 00       	push   $0x802087
  8002ca:	e8 5f 01 00 00       	call   80042e <cprintf>
  8002cf:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8002d2:	ff 45 e4             	incl   -0x1c(%ebp)
  8002d5:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8002d9:	7e d1                	jle    8002ac <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  8002db:	83 ec 0c             	sub    $0xc,%esp
  8002de:	68 96 20 80 00       	push   $0x802096
  8002e3:	e8 46 01 00 00       	call   80042e <cprintf>
  8002e8:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  8002eb:	a1 20 30 80 00       	mov    0x803020,%eax
  8002f0:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  8002f6:	83 ec 08             	sub    $0x8,%esp
  8002f9:	50                   	push   %eax
  8002fa:	68 9a 20 80 00       	push   $0x80209a
  8002ff:	e8 2a 01 00 00       	call   80042e <cprintf>
  800304:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800307:	83 ec 0c             	sub    $0xc,%esp
  80030a:	68 90 1f 80 00       	push   $0x801f90
  80030f:	e8 1a 01 00 00       	call   80042e <cprintf>
  800314:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800317:	e8 88 12 00 00       	call   8015a4 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  80031c:	e8 1f 00 00 00       	call   800340 <exit>
}
  800321:	90                   	nop
  800322:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800325:	5b                   	pop    %ebx
  800326:	5e                   	pop    %esi
  800327:	5f                   	pop    %edi
  800328:	5d                   	pop    %ebp
  800329:	c3                   	ret    

0080032a <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  80032a:	55                   	push   %ebp
  80032b:	89 e5                	mov    %esp,%ebp
  80032d:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800330:	83 ec 0c             	sub    $0xc,%esp
  800333:	6a 00                	push   $0x0
  800335:	e8 94 14 00 00       	call   8017ce <sys_destroy_env>
  80033a:	83 c4 10             	add    $0x10,%esp
}
  80033d:	90                   	nop
  80033e:	c9                   	leave  
  80033f:	c3                   	ret    

00800340 <exit>:

void
exit(void)
{
  800340:	55                   	push   %ebp
  800341:	89 e5                	mov    %esp,%ebp
  800343:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800346:	e8 e9 14 00 00       	call   801834 <sys_exit_env>
}
  80034b:	90                   	nop
  80034c:	c9                   	leave  
  80034d:	c3                   	ret    

0080034e <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  80034e:	55                   	push   %ebp
  80034f:	89 e5                	mov    %esp,%ebp
  800351:	53                   	push   %ebx
  800352:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800355:	8b 45 0c             	mov    0xc(%ebp),%eax
  800358:	8b 00                	mov    (%eax),%eax
  80035a:	8d 48 01             	lea    0x1(%eax),%ecx
  80035d:	8b 55 0c             	mov    0xc(%ebp),%edx
  800360:	89 0a                	mov    %ecx,(%edx)
  800362:	8b 55 08             	mov    0x8(%ebp),%edx
  800365:	88 d1                	mov    %dl,%cl
  800367:	8b 55 0c             	mov    0xc(%ebp),%edx
  80036a:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  80036e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800371:	8b 00                	mov    (%eax),%eax
  800373:	3d ff 00 00 00       	cmp    $0xff,%eax
  800378:	75 30                	jne    8003aa <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  80037a:	8b 15 a8 31 a0 00    	mov    0xa031a8,%edx
  800380:	a0 40 30 80 00       	mov    0x803040,%al
  800385:	0f b6 c0             	movzbl %al,%eax
  800388:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80038b:	8b 09                	mov    (%ecx),%ecx
  80038d:	89 cb                	mov    %ecx,%ebx
  80038f:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800392:	83 c1 08             	add    $0x8,%ecx
  800395:	52                   	push   %edx
  800396:	50                   	push   %eax
  800397:	53                   	push   %ebx
  800398:	51                   	push   %ecx
  800399:	e8 a8 11 00 00       	call   801546 <sys_cputs>
  80039e:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  8003a1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003a4:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  8003aa:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003ad:	8b 40 04             	mov    0x4(%eax),%eax
  8003b0:	8d 50 01             	lea    0x1(%eax),%edx
  8003b3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003b6:	89 50 04             	mov    %edx,0x4(%eax)
}
  8003b9:	90                   	nop
  8003ba:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8003bd:	c9                   	leave  
  8003be:	c3                   	ret    

008003bf <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  8003bf:	55                   	push   %ebp
  8003c0:	89 e5                	mov    %esp,%ebp
  8003c2:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  8003c8:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  8003cf:	00 00 00 
	b.cnt = 0;
  8003d2:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  8003d9:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  8003dc:	ff 75 0c             	pushl  0xc(%ebp)
  8003df:	ff 75 08             	pushl  0x8(%ebp)
  8003e2:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8003e8:	50                   	push   %eax
  8003e9:	68 4e 03 80 00       	push   $0x80034e
  8003ee:	e8 5a 02 00 00       	call   80064d <vprintfmt>
  8003f3:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  8003f6:	8b 15 a8 31 a0 00    	mov    0xa031a8,%edx
  8003fc:	a0 40 30 80 00       	mov    0x803040,%al
  800401:	0f b6 c0             	movzbl %al,%eax
  800404:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  80040a:	52                   	push   %edx
  80040b:	50                   	push   %eax
  80040c:	51                   	push   %ecx
  80040d:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800413:	83 c0 08             	add    $0x8,%eax
  800416:	50                   	push   %eax
  800417:	e8 2a 11 00 00       	call   801546 <sys_cputs>
  80041c:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  80041f:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  800426:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  80042c:	c9                   	leave  
  80042d:	c3                   	ret    

0080042e <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  80042e:	55                   	push   %ebp
  80042f:	89 e5                	mov    %esp,%ebp
  800431:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800434:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  80043b:	8d 45 0c             	lea    0xc(%ebp),%eax
  80043e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800441:	8b 45 08             	mov    0x8(%ebp),%eax
  800444:	83 ec 08             	sub    $0x8,%esp
  800447:	ff 75 f4             	pushl  -0xc(%ebp)
  80044a:	50                   	push   %eax
  80044b:	e8 6f ff ff ff       	call   8003bf <vcprintf>
  800450:	83 c4 10             	add    $0x10,%esp
  800453:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800456:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800459:	c9                   	leave  
  80045a:	c3                   	ret    

0080045b <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  80045b:	55                   	push   %ebp
  80045c:	89 e5                	mov    %esp,%ebp
  80045e:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800461:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800468:	8b 45 08             	mov    0x8(%ebp),%eax
  80046b:	c1 e0 08             	shl    $0x8,%eax
  80046e:	a3 a8 31 a0 00       	mov    %eax,0xa031a8
	va_start(ap, fmt);
  800473:	8d 45 0c             	lea    0xc(%ebp),%eax
  800476:	83 c0 04             	add    $0x4,%eax
  800479:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  80047c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80047f:	83 ec 08             	sub    $0x8,%esp
  800482:	ff 75 f4             	pushl  -0xc(%ebp)
  800485:	50                   	push   %eax
  800486:	e8 34 ff ff ff       	call   8003bf <vcprintf>
  80048b:	83 c4 10             	add    $0x10,%esp
  80048e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800491:	c7 05 a8 31 a0 00 00 	movl   $0x700,0xa031a8
  800498:	07 00 00 

	return cnt;
  80049b:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80049e:	c9                   	leave  
  80049f:	c3                   	ret    

008004a0 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  8004a0:	55                   	push   %ebp
  8004a1:	89 e5                	mov    %esp,%ebp
  8004a3:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  8004a6:	e8 df 10 00 00       	call   80158a <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  8004ab:	8d 45 0c             	lea    0xc(%ebp),%eax
  8004ae:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  8004b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8004b4:	83 ec 08             	sub    $0x8,%esp
  8004b7:	ff 75 f4             	pushl  -0xc(%ebp)
  8004ba:	50                   	push   %eax
  8004bb:	e8 ff fe ff ff       	call   8003bf <vcprintf>
  8004c0:	83 c4 10             	add    $0x10,%esp
  8004c3:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  8004c6:	e8 d9 10 00 00       	call   8015a4 <sys_unlock_cons>
	return cnt;
  8004cb:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8004ce:	c9                   	leave  
  8004cf:	c3                   	ret    

008004d0 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  8004d0:	55                   	push   %ebp
  8004d1:	89 e5                	mov    %esp,%ebp
  8004d3:	53                   	push   %ebx
  8004d4:	83 ec 14             	sub    $0x14,%esp
  8004d7:	8b 45 10             	mov    0x10(%ebp),%eax
  8004da:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8004dd:	8b 45 14             	mov    0x14(%ebp),%eax
  8004e0:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  8004e3:	8b 45 18             	mov    0x18(%ebp),%eax
  8004e6:	ba 00 00 00 00       	mov    $0x0,%edx
  8004eb:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8004ee:	77 55                	ja     800545 <printnum+0x75>
  8004f0:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8004f3:	72 05                	jb     8004fa <printnum+0x2a>
  8004f5:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8004f8:	77 4b                	ja     800545 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  8004fa:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8004fd:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800500:	8b 45 18             	mov    0x18(%ebp),%eax
  800503:	ba 00 00 00 00       	mov    $0x0,%edx
  800508:	52                   	push   %edx
  800509:	50                   	push   %eax
  80050a:	ff 75 f4             	pushl  -0xc(%ebp)
  80050d:	ff 75 f0             	pushl  -0x10(%ebp)
  800510:	e8 ab 17 00 00       	call   801cc0 <__udivdi3>
  800515:	83 c4 10             	add    $0x10,%esp
  800518:	83 ec 04             	sub    $0x4,%esp
  80051b:	ff 75 20             	pushl  0x20(%ebp)
  80051e:	53                   	push   %ebx
  80051f:	ff 75 18             	pushl  0x18(%ebp)
  800522:	52                   	push   %edx
  800523:	50                   	push   %eax
  800524:	ff 75 0c             	pushl  0xc(%ebp)
  800527:	ff 75 08             	pushl  0x8(%ebp)
  80052a:	e8 a1 ff ff ff       	call   8004d0 <printnum>
  80052f:	83 c4 20             	add    $0x20,%esp
  800532:	eb 1a                	jmp    80054e <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800534:	83 ec 08             	sub    $0x8,%esp
  800537:	ff 75 0c             	pushl  0xc(%ebp)
  80053a:	ff 75 20             	pushl  0x20(%ebp)
  80053d:	8b 45 08             	mov    0x8(%ebp),%eax
  800540:	ff d0                	call   *%eax
  800542:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800545:	ff 4d 1c             	decl   0x1c(%ebp)
  800548:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  80054c:	7f e6                	jg     800534 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  80054e:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800551:	bb 00 00 00 00       	mov    $0x0,%ebx
  800556:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800559:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80055c:	53                   	push   %ebx
  80055d:	51                   	push   %ecx
  80055e:	52                   	push   %edx
  80055f:	50                   	push   %eax
  800560:	e8 6b 18 00 00       	call   801dd0 <__umoddi3>
  800565:	83 c4 10             	add    $0x10,%esp
  800568:	05 94 23 80 00       	add    $0x802394,%eax
  80056d:	8a 00                	mov    (%eax),%al
  80056f:	0f be c0             	movsbl %al,%eax
  800572:	83 ec 08             	sub    $0x8,%esp
  800575:	ff 75 0c             	pushl  0xc(%ebp)
  800578:	50                   	push   %eax
  800579:	8b 45 08             	mov    0x8(%ebp),%eax
  80057c:	ff d0                	call   *%eax
  80057e:	83 c4 10             	add    $0x10,%esp
}
  800581:	90                   	nop
  800582:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800585:	c9                   	leave  
  800586:	c3                   	ret    

00800587 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800587:	55                   	push   %ebp
  800588:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80058a:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80058e:	7e 1c                	jle    8005ac <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800590:	8b 45 08             	mov    0x8(%ebp),%eax
  800593:	8b 00                	mov    (%eax),%eax
  800595:	8d 50 08             	lea    0x8(%eax),%edx
  800598:	8b 45 08             	mov    0x8(%ebp),%eax
  80059b:	89 10                	mov    %edx,(%eax)
  80059d:	8b 45 08             	mov    0x8(%ebp),%eax
  8005a0:	8b 00                	mov    (%eax),%eax
  8005a2:	83 e8 08             	sub    $0x8,%eax
  8005a5:	8b 50 04             	mov    0x4(%eax),%edx
  8005a8:	8b 00                	mov    (%eax),%eax
  8005aa:	eb 40                	jmp    8005ec <getuint+0x65>
	else if (lflag)
  8005ac:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8005b0:	74 1e                	je     8005d0 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  8005b2:	8b 45 08             	mov    0x8(%ebp),%eax
  8005b5:	8b 00                	mov    (%eax),%eax
  8005b7:	8d 50 04             	lea    0x4(%eax),%edx
  8005ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8005bd:	89 10                	mov    %edx,(%eax)
  8005bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8005c2:	8b 00                	mov    (%eax),%eax
  8005c4:	83 e8 04             	sub    $0x4,%eax
  8005c7:	8b 00                	mov    (%eax),%eax
  8005c9:	ba 00 00 00 00       	mov    $0x0,%edx
  8005ce:	eb 1c                	jmp    8005ec <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  8005d0:	8b 45 08             	mov    0x8(%ebp),%eax
  8005d3:	8b 00                	mov    (%eax),%eax
  8005d5:	8d 50 04             	lea    0x4(%eax),%edx
  8005d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8005db:	89 10                	mov    %edx,(%eax)
  8005dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8005e0:	8b 00                	mov    (%eax),%eax
  8005e2:	83 e8 04             	sub    $0x4,%eax
  8005e5:	8b 00                	mov    (%eax),%eax
  8005e7:	ba 00 00 00 00       	mov    $0x0,%edx
}
  8005ec:	5d                   	pop    %ebp
  8005ed:	c3                   	ret    

008005ee <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  8005ee:	55                   	push   %ebp
  8005ef:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8005f1:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8005f5:	7e 1c                	jle    800613 <getint+0x25>
		return va_arg(*ap, long long);
  8005f7:	8b 45 08             	mov    0x8(%ebp),%eax
  8005fa:	8b 00                	mov    (%eax),%eax
  8005fc:	8d 50 08             	lea    0x8(%eax),%edx
  8005ff:	8b 45 08             	mov    0x8(%ebp),%eax
  800602:	89 10                	mov    %edx,(%eax)
  800604:	8b 45 08             	mov    0x8(%ebp),%eax
  800607:	8b 00                	mov    (%eax),%eax
  800609:	83 e8 08             	sub    $0x8,%eax
  80060c:	8b 50 04             	mov    0x4(%eax),%edx
  80060f:	8b 00                	mov    (%eax),%eax
  800611:	eb 38                	jmp    80064b <getint+0x5d>
	else if (lflag)
  800613:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800617:	74 1a                	je     800633 <getint+0x45>
		return va_arg(*ap, long);
  800619:	8b 45 08             	mov    0x8(%ebp),%eax
  80061c:	8b 00                	mov    (%eax),%eax
  80061e:	8d 50 04             	lea    0x4(%eax),%edx
  800621:	8b 45 08             	mov    0x8(%ebp),%eax
  800624:	89 10                	mov    %edx,(%eax)
  800626:	8b 45 08             	mov    0x8(%ebp),%eax
  800629:	8b 00                	mov    (%eax),%eax
  80062b:	83 e8 04             	sub    $0x4,%eax
  80062e:	8b 00                	mov    (%eax),%eax
  800630:	99                   	cltd   
  800631:	eb 18                	jmp    80064b <getint+0x5d>
	else
		return va_arg(*ap, int);
  800633:	8b 45 08             	mov    0x8(%ebp),%eax
  800636:	8b 00                	mov    (%eax),%eax
  800638:	8d 50 04             	lea    0x4(%eax),%edx
  80063b:	8b 45 08             	mov    0x8(%ebp),%eax
  80063e:	89 10                	mov    %edx,(%eax)
  800640:	8b 45 08             	mov    0x8(%ebp),%eax
  800643:	8b 00                	mov    (%eax),%eax
  800645:	83 e8 04             	sub    $0x4,%eax
  800648:	8b 00                	mov    (%eax),%eax
  80064a:	99                   	cltd   
}
  80064b:	5d                   	pop    %ebp
  80064c:	c3                   	ret    

0080064d <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  80064d:	55                   	push   %ebp
  80064e:	89 e5                	mov    %esp,%ebp
  800650:	56                   	push   %esi
  800651:	53                   	push   %ebx
  800652:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800655:	eb 17                	jmp    80066e <vprintfmt+0x21>
			if (ch == '\0')
  800657:	85 db                	test   %ebx,%ebx
  800659:	0f 84 c1 03 00 00    	je     800a20 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  80065f:	83 ec 08             	sub    $0x8,%esp
  800662:	ff 75 0c             	pushl  0xc(%ebp)
  800665:	53                   	push   %ebx
  800666:	8b 45 08             	mov    0x8(%ebp),%eax
  800669:	ff d0                	call   *%eax
  80066b:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  80066e:	8b 45 10             	mov    0x10(%ebp),%eax
  800671:	8d 50 01             	lea    0x1(%eax),%edx
  800674:	89 55 10             	mov    %edx,0x10(%ebp)
  800677:	8a 00                	mov    (%eax),%al
  800679:	0f b6 d8             	movzbl %al,%ebx
  80067c:	83 fb 25             	cmp    $0x25,%ebx
  80067f:	75 d6                	jne    800657 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800681:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800685:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  80068c:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800693:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  80069a:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  8006a1:	8b 45 10             	mov    0x10(%ebp),%eax
  8006a4:	8d 50 01             	lea    0x1(%eax),%edx
  8006a7:	89 55 10             	mov    %edx,0x10(%ebp)
  8006aa:	8a 00                	mov    (%eax),%al
  8006ac:	0f b6 d8             	movzbl %al,%ebx
  8006af:	8d 43 dd             	lea    -0x23(%ebx),%eax
  8006b2:	83 f8 5b             	cmp    $0x5b,%eax
  8006b5:	0f 87 3d 03 00 00    	ja     8009f8 <vprintfmt+0x3ab>
  8006bb:	8b 04 85 b8 23 80 00 	mov    0x8023b8(,%eax,4),%eax
  8006c2:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  8006c4:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  8006c8:	eb d7                	jmp    8006a1 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  8006ca:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  8006ce:	eb d1                	jmp    8006a1 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8006d0:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  8006d7:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8006da:	89 d0                	mov    %edx,%eax
  8006dc:	c1 e0 02             	shl    $0x2,%eax
  8006df:	01 d0                	add    %edx,%eax
  8006e1:	01 c0                	add    %eax,%eax
  8006e3:	01 d8                	add    %ebx,%eax
  8006e5:	83 e8 30             	sub    $0x30,%eax
  8006e8:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  8006eb:	8b 45 10             	mov    0x10(%ebp),%eax
  8006ee:	8a 00                	mov    (%eax),%al
  8006f0:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  8006f3:	83 fb 2f             	cmp    $0x2f,%ebx
  8006f6:	7e 3e                	jle    800736 <vprintfmt+0xe9>
  8006f8:	83 fb 39             	cmp    $0x39,%ebx
  8006fb:	7f 39                	jg     800736 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8006fd:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800700:	eb d5                	jmp    8006d7 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800702:	8b 45 14             	mov    0x14(%ebp),%eax
  800705:	83 c0 04             	add    $0x4,%eax
  800708:	89 45 14             	mov    %eax,0x14(%ebp)
  80070b:	8b 45 14             	mov    0x14(%ebp),%eax
  80070e:	83 e8 04             	sub    $0x4,%eax
  800711:	8b 00                	mov    (%eax),%eax
  800713:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800716:	eb 1f                	jmp    800737 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800718:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80071c:	79 83                	jns    8006a1 <vprintfmt+0x54>
				width = 0;
  80071e:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800725:	e9 77 ff ff ff       	jmp    8006a1 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  80072a:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800731:	e9 6b ff ff ff       	jmp    8006a1 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800736:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800737:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80073b:	0f 89 60 ff ff ff    	jns    8006a1 <vprintfmt+0x54>
				width = precision, precision = -1;
  800741:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800744:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800747:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  80074e:	e9 4e ff ff ff       	jmp    8006a1 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800753:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800756:	e9 46 ff ff ff       	jmp    8006a1 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  80075b:	8b 45 14             	mov    0x14(%ebp),%eax
  80075e:	83 c0 04             	add    $0x4,%eax
  800761:	89 45 14             	mov    %eax,0x14(%ebp)
  800764:	8b 45 14             	mov    0x14(%ebp),%eax
  800767:	83 e8 04             	sub    $0x4,%eax
  80076a:	8b 00                	mov    (%eax),%eax
  80076c:	83 ec 08             	sub    $0x8,%esp
  80076f:	ff 75 0c             	pushl  0xc(%ebp)
  800772:	50                   	push   %eax
  800773:	8b 45 08             	mov    0x8(%ebp),%eax
  800776:	ff d0                	call   *%eax
  800778:	83 c4 10             	add    $0x10,%esp
			break;
  80077b:	e9 9b 02 00 00       	jmp    800a1b <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800780:	8b 45 14             	mov    0x14(%ebp),%eax
  800783:	83 c0 04             	add    $0x4,%eax
  800786:	89 45 14             	mov    %eax,0x14(%ebp)
  800789:	8b 45 14             	mov    0x14(%ebp),%eax
  80078c:	83 e8 04             	sub    $0x4,%eax
  80078f:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800791:	85 db                	test   %ebx,%ebx
  800793:	79 02                	jns    800797 <vprintfmt+0x14a>
				err = -err;
  800795:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800797:	83 fb 64             	cmp    $0x64,%ebx
  80079a:	7f 0b                	jg     8007a7 <vprintfmt+0x15a>
  80079c:	8b 34 9d 00 22 80 00 	mov    0x802200(,%ebx,4),%esi
  8007a3:	85 f6                	test   %esi,%esi
  8007a5:	75 19                	jne    8007c0 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  8007a7:	53                   	push   %ebx
  8007a8:	68 a5 23 80 00       	push   $0x8023a5
  8007ad:	ff 75 0c             	pushl  0xc(%ebp)
  8007b0:	ff 75 08             	pushl  0x8(%ebp)
  8007b3:	e8 70 02 00 00       	call   800a28 <printfmt>
  8007b8:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  8007bb:	e9 5b 02 00 00       	jmp    800a1b <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  8007c0:	56                   	push   %esi
  8007c1:	68 ae 23 80 00       	push   $0x8023ae
  8007c6:	ff 75 0c             	pushl  0xc(%ebp)
  8007c9:	ff 75 08             	pushl  0x8(%ebp)
  8007cc:	e8 57 02 00 00       	call   800a28 <printfmt>
  8007d1:	83 c4 10             	add    $0x10,%esp
			break;
  8007d4:	e9 42 02 00 00       	jmp    800a1b <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  8007d9:	8b 45 14             	mov    0x14(%ebp),%eax
  8007dc:	83 c0 04             	add    $0x4,%eax
  8007df:	89 45 14             	mov    %eax,0x14(%ebp)
  8007e2:	8b 45 14             	mov    0x14(%ebp),%eax
  8007e5:	83 e8 04             	sub    $0x4,%eax
  8007e8:	8b 30                	mov    (%eax),%esi
  8007ea:	85 f6                	test   %esi,%esi
  8007ec:	75 05                	jne    8007f3 <vprintfmt+0x1a6>
				p = "(null)";
  8007ee:	be b1 23 80 00       	mov    $0x8023b1,%esi
			if (width > 0 && padc != '-')
  8007f3:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8007f7:	7e 6d                	jle    800866 <vprintfmt+0x219>
  8007f9:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  8007fd:	74 67                	je     800866 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  8007ff:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800802:	83 ec 08             	sub    $0x8,%esp
  800805:	50                   	push   %eax
  800806:	56                   	push   %esi
  800807:	e8 26 05 00 00       	call   800d32 <strnlen>
  80080c:	83 c4 10             	add    $0x10,%esp
  80080f:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800812:	eb 16                	jmp    80082a <vprintfmt+0x1dd>
					putch(padc, putdat);
  800814:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800818:	83 ec 08             	sub    $0x8,%esp
  80081b:	ff 75 0c             	pushl  0xc(%ebp)
  80081e:	50                   	push   %eax
  80081f:	8b 45 08             	mov    0x8(%ebp),%eax
  800822:	ff d0                	call   *%eax
  800824:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800827:	ff 4d e4             	decl   -0x1c(%ebp)
  80082a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80082e:	7f e4                	jg     800814 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800830:	eb 34                	jmp    800866 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800832:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800836:	74 1c                	je     800854 <vprintfmt+0x207>
  800838:	83 fb 1f             	cmp    $0x1f,%ebx
  80083b:	7e 05                	jle    800842 <vprintfmt+0x1f5>
  80083d:	83 fb 7e             	cmp    $0x7e,%ebx
  800840:	7e 12                	jle    800854 <vprintfmt+0x207>
					putch('?', putdat);
  800842:	83 ec 08             	sub    $0x8,%esp
  800845:	ff 75 0c             	pushl  0xc(%ebp)
  800848:	6a 3f                	push   $0x3f
  80084a:	8b 45 08             	mov    0x8(%ebp),%eax
  80084d:	ff d0                	call   *%eax
  80084f:	83 c4 10             	add    $0x10,%esp
  800852:	eb 0f                	jmp    800863 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800854:	83 ec 08             	sub    $0x8,%esp
  800857:	ff 75 0c             	pushl  0xc(%ebp)
  80085a:	53                   	push   %ebx
  80085b:	8b 45 08             	mov    0x8(%ebp),%eax
  80085e:	ff d0                	call   *%eax
  800860:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800863:	ff 4d e4             	decl   -0x1c(%ebp)
  800866:	89 f0                	mov    %esi,%eax
  800868:	8d 70 01             	lea    0x1(%eax),%esi
  80086b:	8a 00                	mov    (%eax),%al
  80086d:	0f be d8             	movsbl %al,%ebx
  800870:	85 db                	test   %ebx,%ebx
  800872:	74 24                	je     800898 <vprintfmt+0x24b>
  800874:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800878:	78 b8                	js     800832 <vprintfmt+0x1e5>
  80087a:	ff 4d e0             	decl   -0x20(%ebp)
  80087d:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800881:	79 af                	jns    800832 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800883:	eb 13                	jmp    800898 <vprintfmt+0x24b>
				putch(' ', putdat);
  800885:	83 ec 08             	sub    $0x8,%esp
  800888:	ff 75 0c             	pushl  0xc(%ebp)
  80088b:	6a 20                	push   $0x20
  80088d:	8b 45 08             	mov    0x8(%ebp),%eax
  800890:	ff d0                	call   *%eax
  800892:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800895:	ff 4d e4             	decl   -0x1c(%ebp)
  800898:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80089c:	7f e7                	jg     800885 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  80089e:	e9 78 01 00 00       	jmp    800a1b <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  8008a3:	83 ec 08             	sub    $0x8,%esp
  8008a6:	ff 75 e8             	pushl  -0x18(%ebp)
  8008a9:	8d 45 14             	lea    0x14(%ebp),%eax
  8008ac:	50                   	push   %eax
  8008ad:	e8 3c fd ff ff       	call   8005ee <getint>
  8008b2:	83 c4 10             	add    $0x10,%esp
  8008b5:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8008b8:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  8008bb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8008be:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8008c1:	85 d2                	test   %edx,%edx
  8008c3:	79 23                	jns    8008e8 <vprintfmt+0x29b>
				putch('-', putdat);
  8008c5:	83 ec 08             	sub    $0x8,%esp
  8008c8:	ff 75 0c             	pushl  0xc(%ebp)
  8008cb:	6a 2d                	push   $0x2d
  8008cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8008d0:	ff d0                	call   *%eax
  8008d2:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  8008d5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8008d8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8008db:	f7 d8                	neg    %eax
  8008dd:	83 d2 00             	adc    $0x0,%edx
  8008e0:	f7 da                	neg    %edx
  8008e2:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8008e5:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  8008e8:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8008ef:	e9 bc 00 00 00       	jmp    8009b0 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  8008f4:	83 ec 08             	sub    $0x8,%esp
  8008f7:	ff 75 e8             	pushl  -0x18(%ebp)
  8008fa:	8d 45 14             	lea    0x14(%ebp),%eax
  8008fd:	50                   	push   %eax
  8008fe:	e8 84 fc ff ff       	call   800587 <getuint>
  800903:	83 c4 10             	add    $0x10,%esp
  800906:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800909:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  80090c:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800913:	e9 98 00 00 00       	jmp    8009b0 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800918:	83 ec 08             	sub    $0x8,%esp
  80091b:	ff 75 0c             	pushl  0xc(%ebp)
  80091e:	6a 58                	push   $0x58
  800920:	8b 45 08             	mov    0x8(%ebp),%eax
  800923:	ff d0                	call   *%eax
  800925:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800928:	83 ec 08             	sub    $0x8,%esp
  80092b:	ff 75 0c             	pushl  0xc(%ebp)
  80092e:	6a 58                	push   $0x58
  800930:	8b 45 08             	mov    0x8(%ebp),%eax
  800933:	ff d0                	call   *%eax
  800935:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800938:	83 ec 08             	sub    $0x8,%esp
  80093b:	ff 75 0c             	pushl  0xc(%ebp)
  80093e:	6a 58                	push   $0x58
  800940:	8b 45 08             	mov    0x8(%ebp),%eax
  800943:	ff d0                	call   *%eax
  800945:	83 c4 10             	add    $0x10,%esp
			break;
  800948:	e9 ce 00 00 00       	jmp    800a1b <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  80094d:	83 ec 08             	sub    $0x8,%esp
  800950:	ff 75 0c             	pushl  0xc(%ebp)
  800953:	6a 30                	push   $0x30
  800955:	8b 45 08             	mov    0x8(%ebp),%eax
  800958:	ff d0                	call   *%eax
  80095a:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  80095d:	83 ec 08             	sub    $0x8,%esp
  800960:	ff 75 0c             	pushl  0xc(%ebp)
  800963:	6a 78                	push   $0x78
  800965:	8b 45 08             	mov    0x8(%ebp),%eax
  800968:	ff d0                	call   *%eax
  80096a:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  80096d:	8b 45 14             	mov    0x14(%ebp),%eax
  800970:	83 c0 04             	add    $0x4,%eax
  800973:	89 45 14             	mov    %eax,0x14(%ebp)
  800976:	8b 45 14             	mov    0x14(%ebp),%eax
  800979:	83 e8 04             	sub    $0x4,%eax
  80097c:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  80097e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800981:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800988:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  80098f:	eb 1f                	jmp    8009b0 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800991:	83 ec 08             	sub    $0x8,%esp
  800994:	ff 75 e8             	pushl  -0x18(%ebp)
  800997:	8d 45 14             	lea    0x14(%ebp),%eax
  80099a:	50                   	push   %eax
  80099b:	e8 e7 fb ff ff       	call   800587 <getuint>
  8009a0:	83 c4 10             	add    $0x10,%esp
  8009a3:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8009a6:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  8009a9:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  8009b0:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  8009b4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8009b7:	83 ec 04             	sub    $0x4,%esp
  8009ba:	52                   	push   %edx
  8009bb:	ff 75 e4             	pushl  -0x1c(%ebp)
  8009be:	50                   	push   %eax
  8009bf:	ff 75 f4             	pushl  -0xc(%ebp)
  8009c2:	ff 75 f0             	pushl  -0x10(%ebp)
  8009c5:	ff 75 0c             	pushl  0xc(%ebp)
  8009c8:	ff 75 08             	pushl  0x8(%ebp)
  8009cb:	e8 00 fb ff ff       	call   8004d0 <printnum>
  8009d0:	83 c4 20             	add    $0x20,%esp
			break;
  8009d3:	eb 46                	jmp    800a1b <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  8009d5:	83 ec 08             	sub    $0x8,%esp
  8009d8:	ff 75 0c             	pushl  0xc(%ebp)
  8009db:	53                   	push   %ebx
  8009dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8009df:	ff d0                	call   *%eax
  8009e1:	83 c4 10             	add    $0x10,%esp
			break;
  8009e4:	eb 35                	jmp    800a1b <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  8009e6:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  8009ed:	eb 2c                	jmp    800a1b <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  8009ef:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  8009f6:	eb 23                	jmp    800a1b <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  8009f8:	83 ec 08             	sub    $0x8,%esp
  8009fb:	ff 75 0c             	pushl  0xc(%ebp)
  8009fe:	6a 25                	push   $0x25
  800a00:	8b 45 08             	mov    0x8(%ebp),%eax
  800a03:	ff d0                	call   *%eax
  800a05:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800a08:	ff 4d 10             	decl   0x10(%ebp)
  800a0b:	eb 03                	jmp    800a10 <vprintfmt+0x3c3>
  800a0d:	ff 4d 10             	decl   0x10(%ebp)
  800a10:	8b 45 10             	mov    0x10(%ebp),%eax
  800a13:	48                   	dec    %eax
  800a14:	8a 00                	mov    (%eax),%al
  800a16:	3c 25                	cmp    $0x25,%al
  800a18:	75 f3                	jne    800a0d <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800a1a:	90                   	nop
		}
	}
  800a1b:	e9 35 fc ff ff       	jmp    800655 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800a20:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800a21:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800a24:	5b                   	pop    %ebx
  800a25:	5e                   	pop    %esi
  800a26:	5d                   	pop    %ebp
  800a27:	c3                   	ret    

00800a28 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800a28:	55                   	push   %ebp
  800a29:	89 e5                	mov    %esp,%ebp
  800a2b:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800a2e:	8d 45 10             	lea    0x10(%ebp),%eax
  800a31:	83 c0 04             	add    $0x4,%eax
  800a34:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800a37:	8b 45 10             	mov    0x10(%ebp),%eax
  800a3a:	ff 75 f4             	pushl  -0xc(%ebp)
  800a3d:	50                   	push   %eax
  800a3e:	ff 75 0c             	pushl  0xc(%ebp)
  800a41:	ff 75 08             	pushl  0x8(%ebp)
  800a44:	e8 04 fc ff ff       	call   80064d <vprintfmt>
  800a49:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800a4c:	90                   	nop
  800a4d:	c9                   	leave  
  800a4e:	c3                   	ret    

00800a4f <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800a4f:	55                   	push   %ebp
  800a50:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800a52:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a55:	8b 40 08             	mov    0x8(%eax),%eax
  800a58:	8d 50 01             	lea    0x1(%eax),%edx
  800a5b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a5e:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800a61:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a64:	8b 10                	mov    (%eax),%edx
  800a66:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a69:	8b 40 04             	mov    0x4(%eax),%eax
  800a6c:	39 c2                	cmp    %eax,%edx
  800a6e:	73 12                	jae    800a82 <sprintputch+0x33>
		*b->buf++ = ch;
  800a70:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a73:	8b 00                	mov    (%eax),%eax
  800a75:	8d 48 01             	lea    0x1(%eax),%ecx
  800a78:	8b 55 0c             	mov    0xc(%ebp),%edx
  800a7b:	89 0a                	mov    %ecx,(%edx)
  800a7d:	8b 55 08             	mov    0x8(%ebp),%edx
  800a80:	88 10                	mov    %dl,(%eax)
}
  800a82:	90                   	nop
  800a83:	5d                   	pop    %ebp
  800a84:	c3                   	ret    

00800a85 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800a85:	55                   	push   %ebp
  800a86:	89 e5                	mov    %esp,%ebp
  800a88:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800a8b:	8b 45 08             	mov    0x8(%ebp),%eax
  800a8e:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800a91:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a94:	8d 50 ff             	lea    -0x1(%eax),%edx
  800a97:	8b 45 08             	mov    0x8(%ebp),%eax
  800a9a:	01 d0                	add    %edx,%eax
  800a9c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a9f:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800aa6:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800aaa:	74 06                	je     800ab2 <vsnprintf+0x2d>
  800aac:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800ab0:	7f 07                	jg     800ab9 <vsnprintf+0x34>
		return -E_INVAL;
  800ab2:	b8 03 00 00 00       	mov    $0x3,%eax
  800ab7:	eb 20                	jmp    800ad9 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800ab9:	ff 75 14             	pushl  0x14(%ebp)
  800abc:	ff 75 10             	pushl  0x10(%ebp)
  800abf:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800ac2:	50                   	push   %eax
  800ac3:	68 4f 0a 80 00       	push   $0x800a4f
  800ac8:	e8 80 fb ff ff       	call   80064d <vprintfmt>
  800acd:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800ad0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800ad3:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800ad6:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800ad9:	c9                   	leave  
  800ada:	c3                   	ret    

00800adb <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800adb:	55                   	push   %ebp
  800adc:	89 e5                	mov    %esp,%ebp
  800ade:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800ae1:	8d 45 10             	lea    0x10(%ebp),%eax
  800ae4:	83 c0 04             	add    $0x4,%eax
  800ae7:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800aea:	8b 45 10             	mov    0x10(%ebp),%eax
  800aed:	ff 75 f4             	pushl  -0xc(%ebp)
  800af0:	50                   	push   %eax
  800af1:	ff 75 0c             	pushl  0xc(%ebp)
  800af4:	ff 75 08             	pushl  0x8(%ebp)
  800af7:	e8 89 ff ff ff       	call   800a85 <vsnprintf>
  800afc:	83 c4 10             	add    $0x10,%esp
  800aff:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800b02:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800b05:	c9                   	leave  
  800b06:	c3                   	ret    

00800b07 <readline>:
#include <inc/lib.h>

//static char buf[BUFLEN];

void readline(const char *prompt, char* buf)
{
  800b07:	55                   	push   %ebp
  800b08:	89 e5                	mov    %esp,%ebp
  800b0a:	83 ec 18             	sub    $0x18,%esp
	int i, c, echoing;

	if (prompt != NULL)
  800b0d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800b11:	74 13                	je     800b26 <readline+0x1f>
		cprintf("%s", prompt);
  800b13:	83 ec 08             	sub    $0x8,%esp
  800b16:	ff 75 08             	pushl  0x8(%ebp)
  800b19:	68 28 25 80 00       	push   $0x802528
  800b1e:	e8 0b f9 ff ff       	call   80042e <cprintf>
  800b23:	83 c4 10             	add    $0x10,%esp

	i = 0;
  800b26:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	echoing = iscons(0);
  800b2d:	83 ec 0c             	sub    $0xc,%esp
  800b30:	6a 00                	push   $0x0
  800b32:	e8 8f 0f 00 00       	call   801ac6 <iscons>
  800b37:	83 c4 10             	add    $0x10,%esp
  800b3a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	while (1) {
		c = getchar();
  800b3d:	e8 6b 0f 00 00       	call   801aad <getchar>
  800b42:	89 45 ec             	mov    %eax,-0x14(%ebp)
		if (c < 0) {
  800b45:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800b49:	79 22                	jns    800b6d <readline+0x66>
			if (c != -E_EOF)
  800b4b:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  800b4f:	0f 84 ad 00 00 00    	je     800c02 <readline+0xfb>
				cprintf("read error: %e\n", c);
  800b55:	83 ec 08             	sub    $0x8,%esp
  800b58:	ff 75 ec             	pushl  -0x14(%ebp)
  800b5b:	68 2b 25 80 00       	push   $0x80252b
  800b60:	e8 c9 f8 ff ff       	call   80042e <cprintf>
  800b65:	83 c4 10             	add    $0x10,%esp
			break;
  800b68:	e9 95 00 00 00       	jmp    800c02 <readline+0xfb>
		} else if (c >= ' ' && i < BUFLEN-1) {
  800b6d:	83 7d ec 1f          	cmpl   $0x1f,-0x14(%ebp)
  800b71:	7e 34                	jle    800ba7 <readline+0xa0>
  800b73:	81 7d f4 fe 03 00 00 	cmpl   $0x3fe,-0xc(%ebp)
  800b7a:	7f 2b                	jg     800ba7 <readline+0xa0>
			if (echoing)
  800b7c:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800b80:	74 0e                	je     800b90 <readline+0x89>
				cputchar(c);
  800b82:	83 ec 0c             	sub    $0xc,%esp
  800b85:	ff 75 ec             	pushl  -0x14(%ebp)
  800b88:	e8 01 0f 00 00       	call   801a8e <cputchar>
  800b8d:	83 c4 10             	add    $0x10,%esp
			buf[i++] = c;
  800b90:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800b93:	8d 50 01             	lea    0x1(%eax),%edx
  800b96:	89 55 f4             	mov    %edx,-0xc(%ebp)
  800b99:	89 c2                	mov    %eax,%edx
  800b9b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b9e:	01 d0                	add    %edx,%eax
  800ba0:	8b 55 ec             	mov    -0x14(%ebp),%edx
  800ba3:	88 10                	mov    %dl,(%eax)
  800ba5:	eb 56                	jmp    800bfd <readline+0xf6>
		} else if (c == '\b' && i > 0) {
  800ba7:	83 7d ec 08          	cmpl   $0x8,-0x14(%ebp)
  800bab:	75 1f                	jne    800bcc <readline+0xc5>
  800bad:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  800bb1:	7e 19                	jle    800bcc <readline+0xc5>
			if (echoing)
  800bb3:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800bb7:	74 0e                	je     800bc7 <readline+0xc0>
				cputchar(c);
  800bb9:	83 ec 0c             	sub    $0xc,%esp
  800bbc:	ff 75 ec             	pushl  -0x14(%ebp)
  800bbf:	e8 ca 0e 00 00       	call   801a8e <cputchar>
  800bc4:	83 c4 10             	add    $0x10,%esp

			i--;
  800bc7:	ff 4d f4             	decl   -0xc(%ebp)
  800bca:	eb 31                	jmp    800bfd <readline+0xf6>
		} else if (c == '\n' || c == '\r') {
  800bcc:	83 7d ec 0a          	cmpl   $0xa,-0x14(%ebp)
  800bd0:	74 0a                	je     800bdc <readline+0xd5>
  800bd2:	83 7d ec 0d          	cmpl   $0xd,-0x14(%ebp)
  800bd6:	0f 85 61 ff ff ff    	jne    800b3d <readline+0x36>
			if (echoing)
  800bdc:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800be0:	74 0e                	je     800bf0 <readline+0xe9>
				cputchar(c);
  800be2:	83 ec 0c             	sub    $0xc,%esp
  800be5:	ff 75 ec             	pushl  -0x14(%ebp)
  800be8:	e8 a1 0e 00 00       	call   801a8e <cputchar>
  800bed:	83 c4 10             	add    $0x10,%esp

			buf[i] = 0;
  800bf0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800bf3:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bf6:	01 d0                	add    %edx,%eax
  800bf8:	c6 00 00             	movb   $0x0,(%eax)
			break;
  800bfb:	eb 06                	jmp    800c03 <readline+0xfc>
		}
	}
  800bfd:	e9 3b ff ff ff       	jmp    800b3d <readline+0x36>
	while (1) {
		c = getchar();
		if (c < 0) {
			if (c != -E_EOF)
				cprintf("read error: %e\n", c);
			break;
  800c02:	90                   	nop

			buf[i] = 0;
			break;
		}
	}
}
  800c03:	90                   	nop
  800c04:	c9                   	leave  
  800c05:	c3                   	ret    

00800c06 <atomic_readline>:

void atomic_readline(const char *prompt, char* buf)
{
  800c06:	55                   	push   %ebp
  800c07:	89 e5                	mov    %esp,%ebp
  800c09:	83 ec 18             	sub    $0x18,%esp
	sys_lock_cons();
  800c0c:	e8 79 09 00 00       	call   80158a <sys_lock_cons>
	{
		int i, c, echoing;

		if (prompt != NULL)
  800c11:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800c15:	74 13                	je     800c2a <atomic_readline+0x24>
			cprintf("%s", prompt);
  800c17:	83 ec 08             	sub    $0x8,%esp
  800c1a:	ff 75 08             	pushl  0x8(%ebp)
  800c1d:	68 28 25 80 00       	push   $0x802528
  800c22:	e8 07 f8 ff ff       	call   80042e <cprintf>
  800c27:	83 c4 10             	add    $0x10,%esp

		i = 0;
  800c2a:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
		echoing = iscons(0);
  800c31:	83 ec 0c             	sub    $0xc,%esp
  800c34:	6a 00                	push   $0x0
  800c36:	e8 8b 0e 00 00       	call   801ac6 <iscons>
  800c3b:	83 c4 10             	add    $0x10,%esp
  800c3e:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (1) {
			c = getchar();
  800c41:	e8 67 0e 00 00       	call   801aad <getchar>
  800c46:	89 45 ec             	mov    %eax,-0x14(%ebp)
			if (c < 0) {
  800c49:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800c4d:	79 22                	jns    800c71 <atomic_readline+0x6b>
				if (c != -E_EOF)
  800c4f:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  800c53:	0f 84 ad 00 00 00    	je     800d06 <atomic_readline+0x100>
					cprintf("read error: %e\n", c);
  800c59:	83 ec 08             	sub    $0x8,%esp
  800c5c:	ff 75 ec             	pushl  -0x14(%ebp)
  800c5f:	68 2b 25 80 00       	push   $0x80252b
  800c64:	e8 c5 f7 ff ff       	call   80042e <cprintf>
  800c69:	83 c4 10             	add    $0x10,%esp
				break;
  800c6c:	e9 95 00 00 00       	jmp    800d06 <atomic_readline+0x100>
			} else if (c >= ' ' && i < BUFLEN-1) {
  800c71:	83 7d ec 1f          	cmpl   $0x1f,-0x14(%ebp)
  800c75:	7e 34                	jle    800cab <atomic_readline+0xa5>
  800c77:	81 7d f4 fe 03 00 00 	cmpl   $0x3fe,-0xc(%ebp)
  800c7e:	7f 2b                	jg     800cab <atomic_readline+0xa5>
				if (echoing)
  800c80:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800c84:	74 0e                	je     800c94 <atomic_readline+0x8e>
					cputchar(c);
  800c86:	83 ec 0c             	sub    $0xc,%esp
  800c89:	ff 75 ec             	pushl  -0x14(%ebp)
  800c8c:	e8 fd 0d 00 00       	call   801a8e <cputchar>
  800c91:	83 c4 10             	add    $0x10,%esp
				buf[i++] = c;
  800c94:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800c97:	8d 50 01             	lea    0x1(%eax),%edx
  800c9a:	89 55 f4             	mov    %edx,-0xc(%ebp)
  800c9d:	89 c2                	mov    %eax,%edx
  800c9f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ca2:	01 d0                	add    %edx,%eax
  800ca4:	8b 55 ec             	mov    -0x14(%ebp),%edx
  800ca7:	88 10                	mov    %dl,(%eax)
  800ca9:	eb 56                	jmp    800d01 <atomic_readline+0xfb>
			} else if (c == '\b' && i > 0) {
  800cab:	83 7d ec 08          	cmpl   $0x8,-0x14(%ebp)
  800caf:	75 1f                	jne    800cd0 <atomic_readline+0xca>
  800cb1:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  800cb5:	7e 19                	jle    800cd0 <atomic_readline+0xca>
				if (echoing)
  800cb7:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800cbb:	74 0e                	je     800ccb <atomic_readline+0xc5>
					cputchar(c);
  800cbd:	83 ec 0c             	sub    $0xc,%esp
  800cc0:	ff 75 ec             	pushl  -0x14(%ebp)
  800cc3:	e8 c6 0d 00 00       	call   801a8e <cputchar>
  800cc8:	83 c4 10             	add    $0x10,%esp
				i--;
  800ccb:	ff 4d f4             	decl   -0xc(%ebp)
  800cce:	eb 31                	jmp    800d01 <atomic_readline+0xfb>
			} else if (c == '\n' || c == '\r') {
  800cd0:	83 7d ec 0a          	cmpl   $0xa,-0x14(%ebp)
  800cd4:	74 0a                	je     800ce0 <atomic_readline+0xda>
  800cd6:	83 7d ec 0d          	cmpl   $0xd,-0x14(%ebp)
  800cda:	0f 85 61 ff ff ff    	jne    800c41 <atomic_readline+0x3b>
				if (echoing)
  800ce0:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800ce4:	74 0e                	je     800cf4 <atomic_readline+0xee>
					cputchar(c);
  800ce6:	83 ec 0c             	sub    $0xc,%esp
  800ce9:	ff 75 ec             	pushl  -0x14(%ebp)
  800cec:	e8 9d 0d 00 00       	call   801a8e <cputchar>
  800cf1:	83 c4 10             	add    $0x10,%esp
				buf[i] = 0;
  800cf4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800cf7:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cfa:	01 d0                	add    %edx,%eax
  800cfc:	c6 00 00             	movb   $0x0,(%eax)
				break;
  800cff:	eb 06                	jmp    800d07 <atomic_readline+0x101>
			}
		}
  800d01:	e9 3b ff ff ff       	jmp    800c41 <atomic_readline+0x3b>
		while (1) {
			c = getchar();
			if (c < 0) {
				if (c != -E_EOF)
					cprintf("read error: %e\n", c);
				break;
  800d06:	90                   	nop
				buf[i] = 0;
				break;
			}
		}
	}
	sys_unlock_cons();
  800d07:	e8 98 08 00 00       	call   8015a4 <sys_unlock_cons>
}
  800d0c:	90                   	nop
  800d0d:	c9                   	leave  
  800d0e:	c3                   	ret    

00800d0f <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800d0f:	55                   	push   %ebp
  800d10:	89 e5                	mov    %esp,%ebp
  800d12:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800d15:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d1c:	eb 06                	jmp    800d24 <strlen+0x15>
		n++;
  800d1e:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800d21:	ff 45 08             	incl   0x8(%ebp)
  800d24:	8b 45 08             	mov    0x8(%ebp),%eax
  800d27:	8a 00                	mov    (%eax),%al
  800d29:	84 c0                	test   %al,%al
  800d2b:	75 f1                	jne    800d1e <strlen+0xf>
		n++;
	return n;
  800d2d:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d30:	c9                   	leave  
  800d31:	c3                   	ret    

00800d32 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800d32:	55                   	push   %ebp
  800d33:	89 e5                	mov    %esp,%ebp
  800d35:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800d38:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d3f:	eb 09                	jmp    800d4a <strnlen+0x18>
		n++;
  800d41:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800d44:	ff 45 08             	incl   0x8(%ebp)
  800d47:	ff 4d 0c             	decl   0xc(%ebp)
  800d4a:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800d4e:	74 09                	je     800d59 <strnlen+0x27>
  800d50:	8b 45 08             	mov    0x8(%ebp),%eax
  800d53:	8a 00                	mov    (%eax),%al
  800d55:	84 c0                	test   %al,%al
  800d57:	75 e8                	jne    800d41 <strnlen+0xf>
		n++;
	return n;
  800d59:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d5c:	c9                   	leave  
  800d5d:	c3                   	ret    

00800d5e <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800d5e:	55                   	push   %ebp
  800d5f:	89 e5                	mov    %esp,%ebp
  800d61:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800d64:	8b 45 08             	mov    0x8(%ebp),%eax
  800d67:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800d6a:	90                   	nop
  800d6b:	8b 45 08             	mov    0x8(%ebp),%eax
  800d6e:	8d 50 01             	lea    0x1(%eax),%edx
  800d71:	89 55 08             	mov    %edx,0x8(%ebp)
  800d74:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d77:	8d 4a 01             	lea    0x1(%edx),%ecx
  800d7a:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800d7d:	8a 12                	mov    (%edx),%dl
  800d7f:	88 10                	mov    %dl,(%eax)
  800d81:	8a 00                	mov    (%eax),%al
  800d83:	84 c0                	test   %al,%al
  800d85:	75 e4                	jne    800d6b <strcpy+0xd>
		/* do nothing */;
	return ret;
  800d87:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800d8a:	c9                   	leave  
  800d8b:	c3                   	ret    

00800d8c <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800d8c:	55                   	push   %ebp
  800d8d:	89 e5                	mov    %esp,%ebp
  800d8f:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800d92:	8b 45 08             	mov    0x8(%ebp),%eax
  800d95:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800d98:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800d9f:	eb 1f                	jmp    800dc0 <strncpy+0x34>
		*dst++ = *src;
  800da1:	8b 45 08             	mov    0x8(%ebp),%eax
  800da4:	8d 50 01             	lea    0x1(%eax),%edx
  800da7:	89 55 08             	mov    %edx,0x8(%ebp)
  800daa:	8b 55 0c             	mov    0xc(%ebp),%edx
  800dad:	8a 12                	mov    (%edx),%dl
  800daf:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800db1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800db4:	8a 00                	mov    (%eax),%al
  800db6:	84 c0                	test   %al,%al
  800db8:	74 03                	je     800dbd <strncpy+0x31>
			src++;
  800dba:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800dbd:	ff 45 fc             	incl   -0x4(%ebp)
  800dc0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800dc3:	3b 45 10             	cmp    0x10(%ebp),%eax
  800dc6:	72 d9                	jb     800da1 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800dc8:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800dcb:	c9                   	leave  
  800dcc:	c3                   	ret    

00800dcd <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800dcd:	55                   	push   %ebp
  800dce:	89 e5                	mov    %esp,%ebp
  800dd0:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800dd3:	8b 45 08             	mov    0x8(%ebp),%eax
  800dd6:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800dd9:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ddd:	74 30                	je     800e0f <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800ddf:	eb 16                	jmp    800df7 <strlcpy+0x2a>
			*dst++ = *src++;
  800de1:	8b 45 08             	mov    0x8(%ebp),%eax
  800de4:	8d 50 01             	lea    0x1(%eax),%edx
  800de7:	89 55 08             	mov    %edx,0x8(%ebp)
  800dea:	8b 55 0c             	mov    0xc(%ebp),%edx
  800ded:	8d 4a 01             	lea    0x1(%edx),%ecx
  800df0:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800df3:	8a 12                	mov    (%edx),%dl
  800df5:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800df7:	ff 4d 10             	decl   0x10(%ebp)
  800dfa:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800dfe:	74 09                	je     800e09 <strlcpy+0x3c>
  800e00:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e03:	8a 00                	mov    (%eax),%al
  800e05:	84 c0                	test   %al,%al
  800e07:	75 d8                	jne    800de1 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800e09:	8b 45 08             	mov    0x8(%ebp),%eax
  800e0c:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800e0f:	8b 55 08             	mov    0x8(%ebp),%edx
  800e12:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e15:	29 c2                	sub    %eax,%edx
  800e17:	89 d0                	mov    %edx,%eax
}
  800e19:	c9                   	leave  
  800e1a:	c3                   	ret    

00800e1b <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800e1b:	55                   	push   %ebp
  800e1c:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800e1e:	eb 06                	jmp    800e26 <strcmp+0xb>
		p++, q++;
  800e20:	ff 45 08             	incl   0x8(%ebp)
  800e23:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800e26:	8b 45 08             	mov    0x8(%ebp),%eax
  800e29:	8a 00                	mov    (%eax),%al
  800e2b:	84 c0                	test   %al,%al
  800e2d:	74 0e                	je     800e3d <strcmp+0x22>
  800e2f:	8b 45 08             	mov    0x8(%ebp),%eax
  800e32:	8a 10                	mov    (%eax),%dl
  800e34:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e37:	8a 00                	mov    (%eax),%al
  800e39:	38 c2                	cmp    %al,%dl
  800e3b:	74 e3                	je     800e20 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800e3d:	8b 45 08             	mov    0x8(%ebp),%eax
  800e40:	8a 00                	mov    (%eax),%al
  800e42:	0f b6 d0             	movzbl %al,%edx
  800e45:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e48:	8a 00                	mov    (%eax),%al
  800e4a:	0f b6 c0             	movzbl %al,%eax
  800e4d:	29 c2                	sub    %eax,%edx
  800e4f:	89 d0                	mov    %edx,%eax
}
  800e51:	5d                   	pop    %ebp
  800e52:	c3                   	ret    

00800e53 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800e53:	55                   	push   %ebp
  800e54:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800e56:	eb 09                	jmp    800e61 <strncmp+0xe>
		n--, p++, q++;
  800e58:	ff 4d 10             	decl   0x10(%ebp)
  800e5b:	ff 45 08             	incl   0x8(%ebp)
  800e5e:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800e61:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e65:	74 17                	je     800e7e <strncmp+0x2b>
  800e67:	8b 45 08             	mov    0x8(%ebp),%eax
  800e6a:	8a 00                	mov    (%eax),%al
  800e6c:	84 c0                	test   %al,%al
  800e6e:	74 0e                	je     800e7e <strncmp+0x2b>
  800e70:	8b 45 08             	mov    0x8(%ebp),%eax
  800e73:	8a 10                	mov    (%eax),%dl
  800e75:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e78:	8a 00                	mov    (%eax),%al
  800e7a:	38 c2                	cmp    %al,%dl
  800e7c:	74 da                	je     800e58 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800e7e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800e82:	75 07                	jne    800e8b <strncmp+0x38>
		return 0;
  800e84:	b8 00 00 00 00       	mov    $0x0,%eax
  800e89:	eb 14                	jmp    800e9f <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800e8b:	8b 45 08             	mov    0x8(%ebp),%eax
  800e8e:	8a 00                	mov    (%eax),%al
  800e90:	0f b6 d0             	movzbl %al,%edx
  800e93:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e96:	8a 00                	mov    (%eax),%al
  800e98:	0f b6 c0             	movzbl %al,%eax
  800e9b:	29 c2                	sub    %eax,%edx
  800e9d:	89 d0                	mov    %edx,%eax
}
  800e9f:	5d                   	pop    %ebp
  800ea0:	c3                   	ret    

00800ea1 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800ea1:	55                   	push   %ebp
  800ea2:	89 e5                	mov    %esp,%ebp
  800ea4:	83 ec 04             	sub    $0x4,%esp
  800ea7:	8b 45 0c             	mov    0xc(%ebp),%eax
  800eaa:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800ead:	eb 12                	jmp    800ec1 <strchr+0x20>
		if (*s == c)
  800eaf:	8b 45 08             	mov    0x8(%ebp),%eax
  800eb2:	8a 00                	mov    (%eax),%al
  800eb4:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800eb7:	75 05                	jne    800ebe <strchr+0x1d>
			return (char *) s;
  800eb9:	8b 45 08             	mov    0x8(%ebp),%eax
  800ebc:	eb 11                	jmp    800ecf <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800ebe:	ff 45 08             	incl   0x8(%ebp)
  800ec1:	8b 45 08             	mov    0x8(%ebp),%eax
  800ec4:	8a 00                	mov    (%eax),%al
  800ec6:	84 c0                	test   %al,%al
  800ec8:	75 e5                	jne    800eaf <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800eca:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800ecf:	c9                   	leave  
  800ed0:	c3                   	ret    

00800ed1 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800ed1:	55                   	push   %ebp
  800ed2:	89 e5                	mov    %esp,%ebp
  800ed4:	83 ec 04             	sub    $0x4,%esp
  800ed7:	8b 45 0c             	mov    0xc(%ebp),%eax
  800eda:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800edd:	eb 0d                	jmp    800eec <strfind+0x1b>
		if (*s == c)
  800edf:	8b 45 08             	mov    0x8(%ebp),%eax
  800ee2:	8a 00                	mov    (%eax),%al
  800ee4:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800ee7:	74 0e                	je     800ef7 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800ee9:	ff 45 08             	incl   0x8(%ebp)
  800eec:	8b 45 08             	mov    0x8(%ebp),%eax
  800eef:	8a 00                	mov    (%eax),%al
  800ef1:	84 c0                	test   %al,%al
  800ef3:	75 ea                	jne    800edf <strfind+0xe>
  800ef5:	eb 01                	jmp    800ef8 <strfind+0x27>
		if (*s == c)
			break;
  800ef7:	90                   	nop
	return (char *) s;
  800ef8:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800efb:	c9                   	leave  
  800efc:	c3                   	ret    

00800efd <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800efd:	55                   	push   %ebp
  800efe:	89 e5                	mov    %esp,%ebp
  800f00:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800f03:	8b 45 08             	mov    0x8(%ebp),%eax
  800f06:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800f09:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f0d:	76 63                	jbe    800f72 <memset+0x75>
		uint64 data_block = c;
  800f0f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800f12:	99                   	cltd   
  800f13:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800f16:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800f19:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f1c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f1f:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800f23:	c1 e0 08             	shl    $0x8,%eax
  800f26:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f29:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800f2c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f2f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f32:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800f36:	c1 e0 10             	shl    $0x10,%eax
  800f39:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f3c:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800f3f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f42:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f45:	89 c2                	mov    %eax,%edx
  800f47:	b8 00 00 00 00       	mov    $0x0,%eax
  800f4c:	09 45 f0             	or     %eax,-0x10(%ebp)
  800f4f:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800f52:	eb 18                	jmp    800f6c <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800f54:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800f57:	8d 41 08             	lea    0x8(%ecx),%eax
  800f5a:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800f5d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f60:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f63:	89 01                	mov    %eax,(%ecx)
  800f65:	89 51 04             	mov    %edx,0x4(%ecx)
  800f68:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800f6c:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800f70:	77 e2                	ja     800f54 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800f72:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f76:	74 23                	je     800f9b <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800f78:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800f7b:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800f7e:	eb 0e                	jmp    800f8e <memset+0x91>
			*p8++ = (uint8)c;
  800f80:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800f83:	8d 50 01             	lea    0x1(%eax),%edx
  800f86:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800f89:	8b 55 0c             	mov    0xc(%ebp),%edx
  800f8c:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800f8e:	8b 45 10             	mov    0x10(%ebp),%eax
  800f91:	8d 50 ff             	lea    -0x1(%eax),%edx
  800f94:	89 55 10             	mov    %edx,0x10(%ebp)
  800f97:	85 c0                	test   %eax,%eax
  800f99:	75 e5                	jne    800f80 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800f9b:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f9e:	c9                   	leave  
  800f9f:	c3                   	ret    

00800fa0 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800fa0:	55                   	push   %ebp
  800fa1:	89 e5                	mov    %esp,%ebp
  800fa3:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800fa6:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fa9:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800fac:	8b 45 08             	mov    0x8(%ebp),%eax
  800faf:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800fb2:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800fb6:	76 24                	jbe    800fdc <memcpy+0x3c>
		while(n >= 8){
  800fb8:	eb 1c                	jmp    800fd6 <memcpy+0x36>
			*d64 = *s64;
  800fba:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fbd:	8b 50 04             	mov    0x4(%eax),%edx
  800fc0:	8b 00                	mov    (%eax),%eax
  800fc2:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  800fc5:	89 01                	mov    %eax,(%ecx)
  800fc7:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  800fca:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  800fce:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  800fd2:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  800fd6:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800fda:	77 de                	ja     800fba <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  800fdc:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fe0:	74 31                	je     801013 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  800fe2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800fe5:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  800fe8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800feb:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  800fee:	eb 16                	jmp    801006 <memcpy+0x66>
			*d8++ = *s8++;
  800ff0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ff3:	8d 50 01             	lea    0x1(%eax),%edx
  800ff6:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800ff9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800ffc:	8d 4a 01             	lea    0x1(%edx),%ecx
  800fff:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  801002:	8a 12                	mov    (%edx),%dl
  801004:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  801006:	8b 45 10             	mov    0x10(%ebp),%eax
  801009:	8d 50 ff             	lea    -0x1(%eax),%edx
  80100c:	89 55 10             	mov    %edx,0x10(%ebp)
  80100f:	85 c0                	test   %eax,%eax
  801011:	75 dd                	jne    800ff0 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801013:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801016:	c9                   	leave  
  801017:	c3                   	ret    

00801018 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801018:	55                   	push   %ebp
  801019:	89 e5                	mov    %esp,%ebp
  80101b:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  80101e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801021:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801024:	8b 45 08             	mov    0x8(%ebp),%eax
  801027:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  80102a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80102d:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801030:	73 50                	jae    801082 <memmove+0x6a>
  801032:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801035:	8b 45 10             	mov    0x10(%ebp),%eax
  801038:	01 d0                	add    %edx,%eax
  80103a:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80103d:	76 43                	jbe    801082 <memmove+0x6a>
		s += n;
  80103f:	8b 45 10             	mov    0x10(%ebp),%eax
  801042:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801045:	8b 45 10             	mov    0x10(%ebp),%eax
  801048:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  80104b:	eb 10                	jmp    80105d <memmove+0x45>
			*--d = *--s;
  80104d:	ff 4d f8             	decl   -0x8(%ebp)
  801050:	ff 4d fc             	decl   -0x4(%ebp)
  801053:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801056:	8a 10                	mov    (%eax),%dl
  801058:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80105b:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  80105d:	8b 45 10             	mov    0x10(%ebp),%eax
  801060:	8d 50 ff             	lea    -0x1(%eax),%edx
  801063:	89 55 10             	mov    %edx,0x10(%ebp)
  801066:	85 c0                	test   %eax,%eax
  801068:	75 e3                	jne    80104d <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  80106a:	eb 23                	jmp    80108f <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  80106c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80106f:	8d 50 01             	lea    0x1(%eax),%edx
  801072:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801075:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801078:	8d 4a 01             	lea    0x1(%edx),%ecx
  80107b:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  80107e:	8a 12                	mov    (%edx),%dl
  801080:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  801082:	8b 45 10             	mov    0x10(%ebp),%eax
  801085:	8d 50 ff             	lea    -0x1(%eax),%edx
  801088:	89 55 10             	mov    %edx,0x10(%ebp)
  80108b:	85 c0                	test   %eax,%eax
  80108d:	75 dd                	jne    80106c <memmove+0x54>
			*d++ = *s++;

	return dst;
  80108f:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801092:	c9                   	leave  
  801093:	c3                   	ret    

00801094 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801094:	55                   	push   %ebp
  801095:	89 e5                	mov    %esp,%ebp
  801097:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  80109a:	8b 45 08             	mov    0x8(%ebp),%eax
  80109d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8010a0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010a3:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8010a6:	eb 2a                	jmp    8010d2 <memcmp+0x3e>
		if (*s1 != *s2)
  8010a8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010ab:	8a 10                	mov    (%eax),%dl
  8010ad:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010b0:	8a 00                	mov    (%eax),%al
  8010b2:	38 c2                	cmp    %al,%dl
  8010b4:	74 16                	je     8010cc <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8010b6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010b9:	8a 00                	mov    (%eax),%al
  8010bb:	0f b6 d0             	movzbl %al,%edx
  8010be:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010c1:	8a 00                	mov    (%eax),%al
  8010c3:	0f b6 c0             	movzbl %al,%eax
  8010c6:	29 c2                	sub    %eax,%edx
  8010c8:	89 d0                	mov    %edx,%eax
  8010ca:	eb 18                	jmp    8010e4 <memcmp+0x50>
		s1++, s2++;
  8010cc:	ff 45 fc             	incl   -0x4(%ebp)
  8010cf:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  8010d2:	8b 45 10             	mov    0x10(%ebp),%eax
  8010d5:	8d 50 ff             	lea    -0x1(%eax),%edx
  8010d8:	89 55 10             	mov    %edx,0x10(%ebp)
  8010db:	85 c0                	test   %eax,%eax
  8010dd:	75 c9                	jne    8010a8 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  8010df:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8010e4:	c9                   	leave  
  8010e5:	c3                   	ret    

008010e6 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  8010e6:	55                   	push   %ebp
  8010e7:	89 e5                	mov    %esp,%ebp
  8010e9:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  8010ec:	8b 55 08             	mov    0x8(%ebp),%edx
  8010ef:	8b 45 10             	mov    0x10(%ebp),%eax
  8010f2:	01 d0                	add    %edx,%eax
  8010f4:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  8010f7:	eb 15                	jmp    80110e <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  8010f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8010fc:	8a 00                	mov    (%eax),%al
  8010fe:	0f b6 d0             	movzbl %al,%edx
  801101:	8b 45 0c             	mov    0xc(%ebp),%eax
  801104:	0f b6 c0             	movzbl %al,%eax
  801107:	39 c2                	cmp    %eax,%edx
  801109:	74 0d                	je     801118 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  80110b:	ff 45 08             	incl   0x8(%ebp)
  80110e:	8b 45 08             	mov    0x8(%ebp),%eax
  801111:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801114:	72 e3                	jb     8010f9 <memfind+0x13>
  801116:	eb 01                	jmp    801119 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801118:	90                   	nop
	return (void *) s;
  801119:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80111c:	c9                   	leave  
  80111d:	c3                   	ret    

0080111e <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  80111e:	55                   	push   %ebp
  80111f:	89 e5                	mov    %esp,%ebp
  801121:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801124:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  80112b:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801132:	eb 03                	jmp    801137 <strtol+0x19>
		s++;
  801134:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801137:	8b 45 08             	mov    0x8(%ebp),%eax
  80113a:	8a 00                	mov    (%eax),%al
  80113c:	3c 20                	cmp    $0x20,%al
  80113e:	74 f4                	je     801134 <strtol+0x16>
  801140:	8b 45 08             	mov    0x8(%ebp),%eax
  801143:	8a 00                	mov    (%eax),%al
  801145:	3c 09                	cmp    $0x9,%al
  801147:	74 eb                	je     801134 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801149:	8b 45 08             	mov    0x8(%ebp),%eax
  80114c:	8a 00                	mov    (%eax),%al
  80114e:	3c 2b                	cmp    $0x2b,%al
  801150:	75 05                	jne    801157 <strtol+0x39>
		s++;
  801152:	ff 45 08             	incl   0x8(%ebp)
  801155:	eb 13                	jmp    80116a <strtol+0x4c>
	else if (*s == '-')
  801157:	8b 45 08             	mov    0x8(%ebp),%eax
  80115a:	8a 00                	mov    (%eax),%al
  80115c:	3c 2d                	cmp    $0x2d,%al
  80115e:	75 0a                	jne    80116a <strtol+0x4c>
		s++, neg = 1;
  801160:	ff 45 08             	incl   0x8(%ebp)
  801163:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  80116a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80116e:	74 06                	je     801176 <strtol+0x58>
  801170:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801174:	75 20                	jne    801196 <strtol+0x78>
  801176:	8b 45 08             	mov    0x8(%ebp),%eax
  801179:	8a 00                	mov    (%eax),%al
  80117b:	3c 30                	cmp    $0x30,%al
  80117d:	75 17                	jne    801196 <strtol+0x78>
  80117f:	8b 45 08             	mov    0x8(%ebp),%eax
  801182:	40                   	inc    %eax
  801183:	8a 00                	mov    (%eax),%al
  801185:	3c 78                	cmp    $0x78,%al
  801187:	75 0d                	jne    801196 <strtol+0x78>
		s += 2, base = 16;
  801189:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  80118d:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801194:	eb 28                	jmp    8011be <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801196:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80119a:	75 15                	jne    8011b1 <strtol+0x93>
  80119c:	8b 45 08             	mov    0x8(%ebp),%eax
  80119f:	8a 00                	mov    (%eax),%al
  8011a1:	3c 30                	cmp    $0x30,%al
  8011a3:	75 0c                	jne    8011b1 <strtol+0x93>
		s++, base = 8;
  8011a5:	ff 45 08             	incl   0x8(%ebp)
  8011a8:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  8011af:	eb 0d                	jmp    8011be <strtol+0xa0>
	else if (base == 0)
  8011b1:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8011b5:	75 07                	jne    8011be <strtol+0xa0>
		base = 10;
  8011b7:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  8011be:	8b 45 08             	mov    0x8(%ebp),%eax
  8011c1:	8a 00                	mov    (%eax),%al
  8011c3:	3c 2f                	cmp    $0x2f,%al
  8011c5:	7e 19                	jle    8011e0 <strtol+0xc2>
  8011c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ca:	8a 00                	mov    (%eax),%al
  8011cc:	3c 39                	cmp    $0x39,%al
  8011ce:	7f 10                	jg     8011e0 <strtol+0xc2>
			dig = *s - '0';
  8011d0:	8b 45 08             	mov    0x8(%ebp),%eax
  8011d3:	8a 00                	mov    (%eax),%al
  8011d5:	0f be c0             	movsbl %al,%eax
  8011d8:	83 e8 30             	sub    $0x30,%eax
  8011db:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8011de:	eb 42                	jmp    801222 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  8011e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8011e3:	8a 00                	mov    (%eax),%al
  8011e5:	3c 60                	cmp    $0x60,%al
  8011e7:	7e 19                	jle    801202 <strtol+0xe4>
  8011e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ec:	8a 00                	mov    (%eax),%al
  8011ee:	3c 7a                	cmp    $0x7a,%al
  8011f0:	7f 10                	jg     801202 <strtol+0xe4>
			dig = *s - 'a' + 10;
  8011f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8011f5:	8a 00                	mov    (%eax),%al
  8011f7:	0f be c0             	movsbl %al,%eax
  8011fa:	83 e8 57             	sub    $0x57,%eax
  8011fd:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801200:	eb 20                	jmp    801222 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801202:	8b 45 08             	mov    0x8(%ebp),%eax
  801205:	8a 00                	mov    (%eax),%al
  801207:	3c 40                	cmp    $0x40,%al
  801209:	7e 39                	jle    801244 <strtol+0x126>
  80120b:	8b 45 08             	mov    0x8(%ebp),%eax
  80120e:	8a 00                	mov    (%eax),%al
  801210:	3c 5a                	cmp    $0x5a,%al
  801212:	7f 30                	jg     801244 <strtol+0x126>
			dig = *s - 'A' + 10;
  801214:	8b 45 08             	mov    0x8(%ebp),%eax
  801217:	8a 00                	mov    (%eax),%al
  801219:	0f be c0             	movsbl %al,%eax
  80121c:	83 e8 37             	sub    $0x37,%eax
  80121f:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801222:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801225:	3b 45 10             	cmp    0x10(%ebp),%eax
  801228:	7d 19                	jge    801243 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  80122a:	ff 45 08             	incl   0x8(%ebp)
  80122d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801230:	0f af 45 10          	imul   0x10(%ebp),%eax
  801234:	89 c2                	mov    %eax,%edx
  801236:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801239:	01 d0                	add    %edx,%eax
  80123b:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  80123e:	e9 7b ff ff ff       	jmp    8011be <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801243:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801244:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801248:	74 08                	je     801252 <strtol+0x134>
		*endptr = (char *) s;
  80124a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80124d:	8b 55 08             	mov    0x8(%ebp),%edx
  801250:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801252:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801256:	74 07                	je     80125f <strtol+0x141>
  801258:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80125b:	f7 d8                	neg    %eax
  80125d:	eb 03                	jmp    801262 <strtol+0x144>
  80125f:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801262:	c9                   	leave  
  801263:	c3                   	ret    

00801264 <ltostr>:

void
ltostr(long value, char *str)
{
  801264:	55                   	push   %ebp
  801265:	89 e5                	mov    %esp,%ebp
  801267:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  80126a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801271:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801278:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80127c:	79 13                	jns    801291 <ltostr+0x2d>
	{
		neg = 1;
  80127e:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801285:	8b 45 0c             	mov    0xc(%ebp),%eax
  801288:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  80128b:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  80128e:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801291:	8b 45 08             	mov    0x8(%ebp),%eax
  801294:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801299:	99                   	cltd   
  80129a:	f7 f9                	idiv   %ecx
  80129c:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  80129f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012a2:	8d 50 01             	lea    0x1(%eax),%edx
  8012a5:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8012a8:	89 c2                	mov    %eax,%edx
  8012aa:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012ad:	01 d0                	add    %edx,%eax
  8012af:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8012b2:	83 c2 30             	add    $0x30,%edx
  8012b5:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8012b7:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8012ba:	b8 67 66 66 66       	mov    $0x66666667,%eax
  8012bf:	f7 e9                	imul   %ecx
  8012c1:	c1 fa 02             	sar    $0x2,%edx
  8012c4:	89 c8                	mov    %ecx,%eax
  8012c6:	c1 f8 1f             	sar    $0x1f,%eax
  8012c9:	29 c2                	sub    %eax,%edx
  8012cb:	89 d0                	mov    %edx,%eax
  8012cd:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8012d0:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8012d4:	75 bb                	jne    801291 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  8012d6:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  8012dd:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8012e0:	48                   	dec    %eax
  8012e1:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  8012e4:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8012e8:	74 3d                	je     801327 <ltostr+0xc3>
		start = 1 ;
  8012ea:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8012f1:	eb 34                	jmp    801327 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8012f3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8012f6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012f9:	01 d0                	add    %edx,%eax
  8012fb:	8a 00                	mov    (%eax),%al
  8012fd:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801300:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801303:	8b 45 0c             	mov    0xc(%ebp),%eax
  801306:	01 c2                	add    %eax,%edx
  801308:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  80130b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80130e:	01 c8                	add    %ecx,%eax
  801310:	8a 00                	mov    (%eax),%al
  801312:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801314:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801317:	8b 45 0c             	mov    0xc(%ebp),%eax
  80131a:	01 c2                	add    %eax,%edx
  80131c:	8a 45 eb             	mov    -0x15(%ebp),%al
  80131f:	88 02                	mov    %al,(%edx)
		start++ ;
  801321:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801324:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801327:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80132a:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80132d:	7c c4                	jl     8012f3 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  80132f:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801332:	8b 45 0c             	mov    0xc(%ebp),%eax
  801335:	01 d0                	add    %edx,%eax
  801337:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  80133a:	90                   	nop
  80133b:	c9                   	leave  
  80133c:	c3                   	ret    

0080133d <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  80133d:	55                   	push   %ebp
  80133e:	89 e5                	mov    %esp,%ebp
  801340:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801343:	ff 75 08             	pushl  0x8(%ebp)
  801346:	e8 c4 f9 ff ff       	call   800d0f <strlen>
  80134b:	83 c4 04             	add    $0x4,%esp
  80134e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801351:	ff 75 0c             	pushl  0xc(%ebp)
  801354:	e8 b6 f9 ff ff       	call   800d0f <strlen>
  801359:	83 c4 04             	add    $0x4,%esp
  80135c:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  80135f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801366:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80136d:	eb 17                	jmp    801386 <strcconcat+0x49>
		final[s] = str1[s] ;
  80136f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801372:	8b 45 10             	mov    0x10(%ebp),%eax
  801375:	01 c2                	add    %eax,%edx
  801377:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80137a:	8b 45 08             	mov    0x8(%ebp),%eax
  80137d:	01 c8                	add    %ecx,%eax
  80137f:	8a 00                	mov    (%eax),%al
  801381:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801383:	ff 45 fc             	incl   -0x4(%ebp)
  801386:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801389:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80138c:	7c e1                	jl     80136f <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  80138e:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801395:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  80139c:	eb 1f                	jmp    8013bd <strcconcat+0x80>
		final[s++] = str2[i] ;
  80139e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8013a1:	8d 50 01             	lea    0x1(%eax),%edx
  8013a4:	89 55 fc             	mov    %edx,-0x4(%ebp)
  8013a7:	89 c2                	mov    %eax,%edx
  8013a9:	8b 45 10             	mov    0x10(%ebp),%eax
  8013ac:	01 c2                	add    %eax,%edx
  8013ae:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8013b1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013b4:	01 c8                	add    %ecx,%eax
  8013b6:	8a 00                	mov    (%eax),%al
  8013b8:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  8013ba:	ff 45 f8             	incl   -0x8(%ebp)
  8013bd:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8013c0:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8013c3:	7c d9                	jl     80139e <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  8013c5:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8013c8:	8b 45 10             	mov    0x10(%ebp),%eax
  8013cb:	01 d0                	add    %edx,%eax
  8013cd:	c6 00 00             	movb   $0x0,(%eax)
}
  8013d0:	90                   	nop
  8013d1:	c9                   	leave  
  8013d2:	c3                   	ret    

008013d3 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  8013d3:	55                   	push   %ebp
  8013d4:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  8013d6:	8b 45 14             	mov    0x14(%ebp),%eax
  8013d9:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  8013df:	8b 45 14             	mov    0x14(%ebp),%eax
  8013e2:	8b 00                	mov    (%eax),%eax
  8013e4:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8013eb:	8b 45 10             	mov    0x10(%ebp),%eax
  8013ee:	01 d0                	add    %edx,%eax
  8013f0:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8013f6:	eb 0c                	jmp    801404 <strsplit+0x31>
			*string++ = 0;
  8013f8:	8b 45 08             	mov    0x8(%ebp),%eax
  8013fb:	8d 50 01             	lea    0x1(%eax),%edx
  8013fe:	89 55 08             	mov    %edx,0x8(%ebp)
  801401:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801404:	8b 45 08             	mov    0x8(%ebp),%eax
  801407:	8a 00                	mov    (%eax),%al
  801409:	84 c0                	test   %al,%al
  80140b:	74 18                	je     801425 <strsplit+0x52>
  80140d:	8b 45 08             	mov    0x8(%ebp),%eax
  801410:	8a 00                	mov    (%eax),%al
  801412:	0f be c0             	movsbl %al,%eax
  801415:	50                   	push   %eax
  801416:	ff 75 0c             	pushl  0xc(%ebp)
  801419:	e8 83 fa ff ff       	call   800ea1 <strchr>
  80141e:	83 c4 08             	add    $0x8,%esp
  801421:	85 c0                	test   %eax,%eax
  801423:	75 d3                	jne    8013f8 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801425:	8b 45 08             	mov    0x8(%ebp),%eax
  801428:	8a 00                	mov    (%eax),%al
  80142a:	84 c0                	test   %al,%al
  80142c:	74 5a                	je     801488 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  80142e:	8b 45 14             	mov    0x14(%ebp),%eax
  801431:	8b 00                	mov    (%eax),%eax
  801433:	83 f8 0f             	cmp    $0xf,%eax
  801436:	75 07                	jne    80143f <strsplit+0x6c>
		{
			return 0;
  801438:	b8 00 00 00 00       	mov    $0x0,%eax
  80143d:	eb 66                	jmp    8014a5 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  80143f:	8b 45 14             	mov    0x14(%ebp),%eax
  801442:	8b 00                	mov    (%eax),%eax
  801444:	8d 48 01             	lea    0x1(%eax),%ecx
  801447:	8b 55 14             	mov    0x14(%ebp),%edx
  80144a:	89 0a                	mov    %ecx,(%edx)
  80144c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801453:	8b 45 10             	mov    0x10(%ebp),%eax
  801456:	01 c2                	add    %eax,%edx
  801458:	8b 45 08             	mov    0x8(%ebp),%eax
  80145b:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  80145d:	eb 03                	jmp    801462 <strsplit+0x8f>
			string++;
  80145f:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801462:	8b 45 08             	mov    0x8(%ebp),%eax
  801465:	8a 00                	mov    (%eax),%al
  801467:	84 c0                	test   %al,%al
  801469:	74 8b                	je     8013f6 <strsplit+0x23>
  80146b:	8b 45 08             	mov    0x8(%ebp),%eax
  80146e:	8a 00                	mov    (%eax),%al
  801470:	0f be c0             	movsbl %al,%eax
  801473:	50                   	push   %eax
  801474:	ff 75 0c             	pushl  0xc(%ebp)
  801477:	e8 25 fa ff ff       	call   800ea1 <strchr>
  80147c:	83 c4 08             	add    $0x8,%esp
  80147f:	85 c0                	test   %eax,%eax
  801481:	74 dc                	je     80145f <strsplit+0x8c>
			string++;
	}
  801483:	e9 6e ff ff ff       	jmp    8013f6 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801488:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801489:	8b 45 14             	mov    0x14(%ebp),%eax
  80148c:	8b 00                	mov    (%eax),%eax
  80148e:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801495:	8b 45 10             	mov    0x10(%ebp),%eax
  801498:	01 d0                	add    %edx,%eax
  80149a:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  8014a0:	b8 01 00 00 00       	mov    $0x1,%eax
}
  8014a5:	c9                   	leave  
  8014a6:	c3                   	ret    

008014a7 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  8014a7:	55                   	push   %ebp
  8014a8:	89 e5                	mov    %esp,%ebp
  8014aa:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  8014ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8014b0:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  8014b3:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8014ba:	eb 4a                	jmp    801506 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  8014bc:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8014c2:	01 c2                	add    %eax,%edx
  8014c4:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8014c7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014ca:	01 c8                	add    %ecx,%eax
  8014cc:	8a 00                	mov    (%eax),%al
  8014ce:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  8014d0:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014d3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014d6:	01 d0                	add    %edx,%eax
  8014d8:	8a 00                	mov    (%eax),%al
  8014da:	3c 40                	cmp    $0x40,%al
  8014dc:	7e 25                	jle    801503 <str2lower+0x5c>
  8014de:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014e1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014e4:	01 d0                	add    %edx,%eax
  8014e6:	8a 00                	mov    (%eax),%al
  8014e8:	3c 5a                	cmp    $0x5a,%al
  8014ea:	7f 17                	jg     801503 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8014ec:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014ef:	8b 45 08             	mov    0x8(%ebp),%eax
  8014f2:	01 d0                	add    %edx,%eax
  8014f4:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8014f7:	8b 55 08             	mov    0x8(%ebp),%edx
  8014fa:	01 ca                	add    %ecx,%edx
  8014fc:	8a 12                	mov    (%edx),%dl
  8014fe:	83 c2 20             	add    $0x20,%edx
  801501:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801503:	ff 45 fc             	incl   -0x4(%ebp)
  801506:	ff 75 0c             	pushl  0xc(%ebp)
  801509:	e8 01 f8 ff ff       	call   800d0f <strlen>
  80150e:	83 c4 04             	add    $0x4,%esp
  801511:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801514:	7f a6                	jg     8014bc <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801516:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801519:	c9                   	leave  
  80151a:	c3                   	ret    

0080151b <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  80151b:	55                   	push   %ebp
  80151c:	89 e5                	mov    %esp,%ebp
  80151e:	57                   	push   %edi
  80151f:	56                   	push   %esi
  801520:	53                   	push   %ebx
  801521:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801524:	8b 45 08             	mov    0x8(%ebp),%eax
  801527:	8b 55 0c             	mov    0xc(%ebp),%edx
  80152a:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80152d:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801530:	8b 7d 18             	mov    0x18(%ebp),%edi
  801533:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801536:	cd 30                	int    $0x30
  801538:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  80153b:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80153e:	83 c4 10             	add    $0x10,%esp
  801541:	5b                   	pop    %ebx
  801542:	5e                   	pop    %esi
  801543:	5f                   	pop    %edi
  801544:	5d                   	pop    %ebp
  801545:	c3                   	ret    

00801546 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801546:	55                   	push   %ebp
  801547:	89 e5                	mov    %esp,%ebp
  801549:	83 ec 04             	sub    $0x4,%esp
  80154c:	8b 45 10             	mov    0x10(%ebp),%eax
  80154f:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801552:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801555:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801559:	8b 45 08             	mov    0x8(%ebp),%eax
  80155c:	6a 00                	push   $0x0
  80155e:	51                   	push   %ecx
  80155f:	52                   	push   %edx
  801560:	ff 75 0c             	pushl  0xc(%ebp)
  801563:	50                   	push   %eax
  801564:	6a 00                	push   $0x0
  801566:	e8 b0 ff ff ff       	call   80151b <syscall>
  80156b:	83 c4 18             	add    $0x18,%esp
}
  80156e:	90                   	nop
  80156f:	c9                   	leave  
  801570:	c3                   	ret    

00801571 <sys_cgetc>:

int
sys_cgetc(void)
{
  801571:	55                   	push   %ebp
  801572:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801574:	6a 00                	push   $0x0
  801576:	6a 00                	push   $0x0
  801578:	6a 00                	push   $0x0
  80157a:	6a 00                	push   $0x0
  80157c:	6a 00                	push   $0x0
  80157e:	6a 02                	push   $0x2
  801580:	e8 96 ff ff ff       	call   80151b <syscall>
  801585:	83 c4 18             	add    $0x18,%esp
}
  801588:	c9                   	leave  
  801589:	c3                   	ret    

0080158a <sys_lock_cons>:

void sys_lock_cons(void)
{
  80158a:	55                   	push   %ebp
  80158b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  80158d:	6a 00                	push   $0x0
  80158f:	6a 00                	push   $0x0
  801591:	6a 00                	push   $0x0
  801593:	6a 00                	push   $0x0
  801595:	6a 00                	push   $0x0
  801597:	6a 03                	push   $0x3
  801599:	e8 7d ff ff ff       	call   80151b <syscall>
  80159e:	83 c4 18             	add    $0x18,%esp
}
  8015a1:	90                   	nop
  8015a2:	c9                   	leave  
  8015a3:	c3                   	ret    

008015a4 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8015a4:	55                   	push   %ebp
  8015a5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8015a7:	6a 00                	push   $0x0
  8015a9:	6a 00                	push   $0x0
  8015ab:	6a 00                	push   $0x0
  8015ad:	6a 00                	push   $0x0
  8015af:	6a 00                	push   $0x0
  8015b1:	6a 04                	push   $0x4
  8015b3:	e8 63 ff ff ff       	call   80151b <syscall>
  8015b8:	83 c4 18             	add    $0x18,%esp
}
  8015bb:	90                   	nop
  8015bc:	c9                   	leave  
  8015bd:	c3                   	ret    

008015be <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8015be:	55                   	push   %ebp
  8015bf:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8015c1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8015c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8015c7:	6a 00                	push   $0x0
  8015c9:	6a 00                	push   $0x0
  8015cb:	6a 00                	push   $0x0
  8015cd:	52                   	push   %edx
  8015ce:	50                   	push   %eax
  8015cf:	6a 08                	push   $0x8
  8015d1:	e8 45 ff ff ff       	call   80151b <syscall>
  8015d6:	83 c4 18             	add    $0x18,%esp
}
  8015d9:	c9                   	leave  
  8015da:	c3                   	ret    

008015db <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8015db:	55                   	push   %ebp
  8015dc:	89 e5                	mov    %esp,%ebp
  8015de:	56                   	push   %esi
  8015df:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8015e0:	8b 75 18             	mov    0x18(%ebp),%esi
  8015e3:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8015e6:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8015e9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8015ec:	8b 45 08             	mov    0x8(%ebp),%eax
  8015ef:	56                   	push   %esi
  8015f0:	53                   	push   %ebx
  8015f1:	51                   	push   %ecx
  8015f2:	52                   	push   %edx
  8015f3:	50                   	push   %eax
  8015f4:	6a 09                	push   $0x9
  8015f6:	e8 20 ff ff ff       	call   80151b <syscall>
  8015fb:	83 c4 18             	add    $0x18,%esp
}
  8015fe:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801601:	5b                   	pop    %ebx
  801602:	5e                   	pop    %esi
  801603:	5d                   	pop    %ebp
  801604:	c3                   	ret    

00801605 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801605:	55                   	push   %ebp
  801606:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801608:	6a 00                	push   $0x0
  80160a:	6a 00                	push   $0x0
  80160c:	6a 00                	push   $0x0
  80160e:	6a 00                	push   $0x0
  801610:	ff 75 08             	pushl  0x8(%ebp)
  801613:	6a 0a                	push   $0xa
  801615:	e8 01 ff ff ff       	call   80151b <syscall>
  80161a:	83 c4 18             	add    $0x18,%esp
}
  80161d:	c9                   	leave  
  80161e:	c3                   	ret    

0080161f <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  80161f:	55                   	push   %ebp
  801620:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801622:	6a 00                	push   $0x0
  801624:	6a 00                	push   $0x0
  801626:	6a 00                	push   $0x0
  801628:	ff 75 0c             	pushl  0xc(%ebp)
  80162b:	ff 75 08             	pushl  0x8(%ebp)
  80162e:	6a 0b                	push   $0xb
  801630:	e8 e6 fe ff ff       	call   80151b <syscall>
  801635:	83 c4 18             	add    $0x18,%esp
}
  801638:	c9                   	leave  
  801639:	c3                   	ret    

0080163a <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  80163a:	55                   	push   %ebp
  80163b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  80163d:	6a 00                	push   $0x0
  80163f:	6a 00                	push   $0x0
  801641:	6a 00                	push   $0x0
  801643:	6a 00                	push   $0x0
  801645:	6a 00                	push   $0x0
  801647:	6a 0c                	push   $0xc
  801649:	e8 cd fe ff ff       	call   80151b <syscall>
  80164e:	83 c4 18             	add    $0x18,%esp
}
  801651:	c9                   	leave  
  801652:	c3                   	ret    

00801653 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801653:	55                   	push   %ebp
  801654:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801656:	6a 00                	push   $0x0
  801658:	6a 00                	push   $0x0
  80165a:	6a 00                	push   $0x0
  80165c:	6a 00                	push   $0x0
  80165e:	6a 00                	push   $0x0
  801660:	6a 0d                	push   $0xd
  801662:	e8 b4 fe ff ff       	call   80151b <syscall>
  801667:	83 c4 18             	add    $0x18,%esp
}
  80166a:	c9                   	leave  
  80166b:	c3                   	ret    

0080166c <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  80166c:	55                   	push   %ebp
  80166d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  80166f:	6a 00                	push   $0x0
  801671:	6a 00                	push   $0x0
  801673:	6a 00                	push   $0x0
  801675:	6a 00                	push   $0x0
  801677:	6a 00                	push   $0x0
  801679:	6a 0e                	push   $0xe
  80167b:	e8 9b fe ff ff       	call   80151b <syscall>
  801680:	83 c4 18             	add    $0x18,%esp
}
  801683:	c9                   	leave  
  801684:	c3                   	ret    

00801685 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801685:	55                   	push   %ebp
  801686:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801688:	6a 00                	push   $0x0
  80168a:	6a 00                	push   $0x0
  80168c:	6a 00                	push   $0x0
  80168e:	6a 00                	push   $0x0
  801690:	6a 00                	push   $0x0
  801692:	6a 0f                	push   $0xf
  801694:	e8 82 fe ff ff       	call   80151b <syscall>
  801699:	83 c4 18             	add    $0x18,%esp
}
  80169c:	c9                   	leave  
  80169d:	c3                   	ret    

0080169e <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  80169e:	55                   	push   %ebp
  80169f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8016a1:	6a 00                	push   $0x0
  8016a3:	6a 00                	push   $0x0
  8016a5:	6a 00                	push   $0x0
  8016a7:	6a 00                	push   $0x0
  8016a9:	ff 75 08             	pushl  0x8(%ebp)
  8016ac:	6a 10                	push   $0x10
  8016ae:	e8 68 fe ff ff       	call   80151b <syscall>
  8016b3:	83 c4 18             	add    $0x18,%esp
}
  8016b6:	c9                   	leave  
  8016b7:	c3                   	ret    

008016b8 <sys_scarce_memory>:

void sys_scarce_memory()
{
  8016b8:	55                   	push   %ebp
  8016b9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8016bb:	6a 00                	push   $0x0
  8016bd:	6a 00                	push   $0x0
  8016bf:	6a 00                	push   $0x0
  8016c1:	6a 00                	push   $0x0
  8016c3:	6a 00                	push   $0x0
  8016c5:	6a 11                	push   $0x11
  8016c7:	e8 4f fe ff ff       	call   80151b <syscall>
  8016cc:	83 c4 18             	add    $0x18,%esp
}
  8016cf:	90                   	nop
  8016d0:	c9                   	leave  
  8016d1:	c3                   	ret    

008016d2 <sys_cputc>:

void
sys_cputc(const char c)
{
  8016d2:	55                   	push   %ebp
  8016d3:	89 e5                	mov    %esp,%ebp
  8016d5:	83 ec 04             	sub    $0x4,%esp
  8016d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8016db:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8016de:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8016e2:	6a 00                	push   $0x0
  8016e4:	6a 00                	push   $0x0
  8016e6:	6a 00                	push   $0x0
  8016e8:	6a 00                	push   $0x0
  8016ea:	50                   	push   %eax
  8016eb:	6a 01                	push   $0x1
  8016ed:	e8 29 fe ff ff       	call   80151b <syscall>
  8016f2:	83 c4 18             	add    $0x18,%esp
}
  8016f5:	90                   	nop
  8016f6:	c9                   	leave  
  8016f7:	c3                   	ret    

008016f8 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8016f8:	55                   	push   %ebp
  8016f9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8016fb:	6a 00                	push   $0x0
  8016fd:	6a 00                	push   $0x0
  8016ff:	6a 00                	push   $0x0
  801701:	6a 00                	push   $0x0
  801703:	6a 00                	push   $0x0
  801705:	6a 14                	push   $0x14
  801707:	e8 0f fe ff ff       	call   80151b <syscall>
  80170c:	83 c4 18             	add    $0x18,%esp
}
  80170f:	90                   	nop
  801710:	c9                   	leave  
  801711:	c3                   	ret    

00801712 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801712:	55                   	push   %ebp
  801713:	89 e5                	mov    %esp,%ebp
  801715:	83 ec 04             	sub    $0x4,%esp
  801718:	8b 45 10             	mov    0x10(%ebp),%eax
  80171b:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  80171e:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801721:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801725:	8b 45 08             	mov    0x8(%ebp),%eax
  801728:	6a 00                	push   $0x0
  80172a:	51                   	push   %ecx
  80172b:	52                   	push   %edx
  80172c:	ff 75 0c             	pushl  0xc(%ebp)
  80172f:	50                   	push   %eax
  801730:	6a 15                	push   $0x15
  801732:	e8 e4 fd ff ff       	call   80151b <syscall>
  801737:	83 c4 18             	add    $0x18,%esp
}
  80173a:	c9                   	leave  
  80173b:	c3                   	ret    

0080173c <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  80173c:	55                   	push   %ebp
  80173d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  80173f:	8b 55 10             	mov    0x10(%ebp),%edx
  801742:	8b 45 0c             	mov    0xc(%ebp),%eax
  801745:	6a 00                	push   $0x0
  801747:	6a 00                	push   $0x0
  801749:	52                   	push   %edx
  80174a:	50                   	push   %eax
  80174b:	ff 75 08             	pushl  0x8(%ebp)
  80174e:	6a 16                	push   $0x16
  801750:	e8 c6 fd ff ff       	call   80151b <syscall>
  801755:	83 c4 18             	add    $0x18,%esp
}
  801758:	c9                   	leave  
  801759:	c3                   	ret    

0080175a <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  80175a:	55                   	push   %ebp
  80175b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80175d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801760:	8b 45 08             	mov    0x8(%ebp),%eax
  801763:	6a 00                	push   $0x0
  801765:	6a 00                	push   $0x0
  801767:	6a 00                	push   $0x0
  801769:	52                   	push   %edx
  80176a:	50                   	push   %eax
  80176b:	6a 17                	push   $0x17
  80176d:	e8 a9 fd ff ff       	call   80151b <syscall>
  801772:	83 c4 18             	add    $0x18,%esp
}
  801775:	c9                   	leave  
  801776:	c3                   	ret    

00801777 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801777:	55                   	push   %ebp
  801778:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80177a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80177d:	8b 45 08             	mov    0x8(%ebp),%eax
  801780:	6a 00                	push   $0x0
  801782:	6a 00                	push   $0x0
  801784:	6a 00                	push   $0x0
  801786:	52                   	push   %edx
  801787:	50                   	push   %eax
  801788:	6a 18                	push   $0x18
  80178a:	e8 8c fd ff ff       	call   80151b <syscall>
  80178f:	83 c4 18             	add    $0x18,%esp
}
  801792:	c9                   	leave  
  801793:	c3                   	ret    

00801794 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801794:	55                   	push   %ebp
  801795:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801797:	8b 45 08             	mov    0x8(%ebp),%eax
  80179a:	6a 00                	push   $0x0
  80179c:	ff 75 14             	pushl  0x14(%ebp)
  80179f:	ff 75 10             	pushl  0x10(%ebp)
  8017a2:	ff 75 0c             	pushl  0xc(%ebp)
  8017a5:	50                   	push   %eax
  8017a6:	6a 19                	push   $0x19
  8017a8:	e8 6e fd ff ff       	call   80151b <syscall>
  8017ad:	83 c4 18             	add    $0x18,%esp
}
  8017b0:	c9                   	leave  
  8017b1:	c3                   	ret    

008017b2 <sys_run_env>:

void sys_run_env(int32 envId)
{
  8017b2:	55                   	push   %ebp
  8017b3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8017b5:	8b 45 08             	mov    0x8(%ebp),%eax
  8017b8:	6a 00                	push   $0x0
  8017ba:	6a 00                	push   $0x0
  8017bc:	6a 00                	push   $0x0
  8017be:	6a 00                	push   $0x0
  8017c0:	50                   	push   %eax
  8017c1:	6a 1a                	push   $0x1a
  8017c3:	e8 53 fd ff ff       	call   80151b <syscall>
  8017c8:	83 c4 18             	add    $0x18,%esp
}
  8017cb:	90                   	nop
  8017cc:	c9                   	leave  
  8017cd:	c3                   	ret    

008017ce <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8017ce:	55                   	push   %ebp
  8017cf:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8017d1:	8b 45 08             	mov    0x8(%ebp),%eax
  8017d4:	6a 00                	push   $0x0
  8017d6:	6a 00                	push   $0x0
  8017d8:	6a 00                	push   $0x0
  8017da:	6a 00                	push   $0x0
  8017dc:	50                   	push   %eax
  8017dd:	6a 1b                	push   $0x1b
  8017df:	e8 37 fd ff ff       	call   80151b <syscall>
  8017e4:	83 c4 18             	add    $0x18,%esp
}
  8017e7:	c9                   	leave  
  8017e8:	c3                   	ret    

008017e9 <sys_getenvid>:

int32 sys_getenvid(void)
{
  8017e9:	55                   	push   %ebp
  8017ea:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8017ec:	6a 00                	push   $0x0
  8017ee:	6a 00                	push   $0x0
  8017f0:	6a 00                	push   $0x0
  8017f2:	6a 00                	push   $0x0
  8017f4:	6a 00                	push   $0x0
  8017f6:	6a 05                	push   $0x5
  8017f8:	e8 1e fd ff ff       	call   80151b <syscall>
  8017fd:	83 c4 18             	add    $0x18,%esp
}
  801800:	c9                   	leave  
  801801:	c3                   	ret    

00801802 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801802:	55                   	push   %ebp
  801803:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801805:	6a 00                	push   $0x0
  801807:	6a 00                	push   $0x0
  801809:	6a 00                	push   $0x0
  80180b:	6a 00                	push   $0x0
  80180d:	6a 00                	push   $0x0
  80180f:	6a 06                	push   $0x6
  801811:	e8 05 fd ff ff       	call   80151b <syscall>
  801816:	83 c4 18             	add    $0x18,%esp
}
  801819:	c9                   	leave  
  80181a:	c3                   	ret    

0080181b <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  80181b:	55                   	push   %ebp
  80181c:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  80181e:	6a 00                	push   $0x0
  801820:	6a 00                	push   $0x0
  801822:	6a 00                	push   $0x0
  801824:	6a 00                	push   $0x0
  801826:	6a 00                	push   $0x0
  801828:	6a 07                	push   $0x7
  80182a:	e8 ec fc ff ff       	call   80151b <syscall>
  80182f:	83 c4 18             	add    $0x18,%esp
}
  801832:	c9                   	leave  
  801833:	c3                   	ret    

00801834 <sys_exit_env>:


void sys_exit_env(void)
{
  801834:	55                   	push   %ebp
  801835:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801837:	6a 00                	push   $0x0
  801839:	6a 00                	push   $0x0
  80183b:	6a 00                	push   $0x0
  80183d:	6a 00                	push   $0x0
  80183f:	6a 00                	push   $0x0
  801841:	6a 1c                	push   $0x1c
  801843:	e8 d3 fc ff ff       	call   80151b <syscall>
  801848:	83 c4 18             	add    $0x18,%esp
}
  80184b:	90                   	nop
  80184c:	c9                   	leave  
  80184d:	c3                   	ret    

0080184e <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  80184e:	55                   	push   %ebp
  80184f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801851:	6a 00                	push   $0x0
  801853:	6a 00                	push   $0x0
  801855:	ff 75 10             	pushl  0x10(%ebp)
  801858:	ff 75 0c             	pushl  0xc(%ebp)
  80185b:	ff 75 08             	pushl  0x8(%ebp)
  80185e:	6a 13                	push   $0x13
  801860:	e8 b6 fc ff ff       	call   80151b <syscall>
  801865:	83 c4 18             	add    $0x18,%esp
	return ;
  801868:	90                   	nop
}
  801869:	c9                   	leave  
  80186a:	c3                   	ret    

0080186b <sys_rcr2>:
uint32 sys_rcr2()
{
  80186b:	55                   	push   %ebp
  80186c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  80186e:	6a 00                	push   $0x0
  801870:	6a 00                	push   $0x0
  801872:	6a 00                	push   $0x0
  801874:	6a 00                	push   $0x0
  801876:	6a 00                	push   $0x0
  801878:	6a 1e                	push   $0x1e
  80187a:	e8 9c fc ff ff       	call   80151b <syscall>
  80187f:	83 c4 18             	add    $0x18,%esp
}
  801882:	c9                   	leave  
  801883:	c3                   	ret    

00801884 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801884:	55                   	push   %ebp
  801885:	89 e5                	mov    %esp,%ebp
  801887:	83 ec 04             	sub    $0x4,%esp
  80188a:	8b 45 08             	mov    0x8(%ebp),%eax
  80188d:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801890:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801894:	6a 00                	push   $0x0
  801896:	6a 00                	push   $0x0
  801898:	6a 00                	push   $0x0
  80189a:	6a 00                	push   $0x0
  80189c:	50                   	push   %eax
  80189d:	6a 1f                	push   $0x1f
  80189f:	e8 77 fc ff ff       	call   80151b <syscall>
  8018a4:	83 c4 18             	add    $0x18,%esp
	return ;
  8018a7:	90                   	nop
}
  8018a8:	c9                   	leave  
  8018a9:	c3                   	ret    

008018aa <rsttst>:
void rsttst()
{
  8018aa:	55                   	push   %ebp
  8018ab:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8018ad:	6a 00                	push   $0x0
  8018af:	6a 00                	push   $0x0
  8018b1:	6a 00                	push   $0x0
  8018b3:	6a 00                	push   $0x0
  8018b5:	6a 00                	push   $0x0
  8018b7:	6a 21                	push   $0x21
  8018b9:	e8 5d fc ff ff       	call   80151b <syscall>
  8018be:	83 c4 18             	add    $0x18,%esp
	return ;
  8018c1:	90                   	nop
}
  8018c2:	c9                   	leave  
  8018c3:	c3                   	ret    

008018c4 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8018c4:	55                   	push   %ebp
  8018c5:	89 e5                	mov    %esp,%ebp
  8018c7:	83 ec 04             	sub    $0x4,%esp
  8018ca:	8b 45 14             	mov    0x14(%ebp),%eax
  8018cd:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8018d0:	8b 55 18             	mov    0x18(%ebp),%edx
  8018d3:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8018d7:	52                   	push   %edx
  8018d8:	50                   	push   %eax
  8018d9:	ff 75 10             	pushl  0x10(%ebp)
  8018dc:	ff 75 0c             	pushl  0xc(%ebp)
  8018df:	ff 75 08             	pushl  0x8(%ebp)
  8018e2:	6a 20                	push   $0x20
  8018e4:	e8 32 fc ff ff       	call   80151b <syscall>
  8018e9:	83 c4 18             	add    $0x18,%esp
	return ;
  8018ec:	90                   	nop
}
  8018ed:	c9                   	leave  
  8018ee:	c3                   	ret    

008018ef <chktst>:
void chktst(uint32 n)
{
  8018ef:	55                   	push   %ebp
  8018f0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8018f2:	6a 00                	push   $0x0
  8018f4:	6a 00                	push   $0x0
  8018f6:	6a 00                	push   $0x0
  8018f8:	6a 00                	push   $0x0
  8018fa:	ff 75 08             	pushl  0x8(%ebp)
  8018fd:	6a 22                	push   $0x22
  8018ff:	e8 17 fc ff ff       	call   80151b <syscall>
  801904:	83 c4 18             	add    $0x18,%esp
	return ;
  801907:	90                   	nop
}
  801908:	c9                   	leave  
  801909:	c3                   	ret    

0080190a <inctst>:

void inctst()
{
  80190a:	55                   	push   %ebp
  80190b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  80190d:	6a 00                	push   $0x0
  80190f:	6a 00                	push   $0x0
  801911:	6a 00                	push   $0x0
  801913:	6a 00                	push   $0x0
  801915:	6a 00                	push   $0x0
  801917:	6a 23                	push   $0x23
  801919:	e8 fd fb ff ff       	call   80151b <syscall>
  80191e:	83 c4 18             	add    $0x18,%esp
	return ;
  801921:	90                   	nop
}
  801922:	c9                   	leave  
  801923:	c3                   	ret    

00801924 <gettst>:
uint32 gettst()
{
  801924:	55                   	push   %ebp
  801925:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801927:	6a 00                	push   $0x0
  801929:	6a 00                	push   $0x0
  80192b:	6a 00                	push   $0x0
  80192d:	6a 00                	push   $0x0
  80192f:	6a 00                	push   $0x0
  801931:	6a 24                	push   $0x24
  801933:	e8 e3 fb ff ff       	call   80151b <syscall>
  801938:	83 c4 18             	add    $0x18,%esp
}
  80193b:	c9                   	leave  
  80193c:	c3                   	ret    

0080193d <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  80193d:	55                   	push   %ebp
  80193e:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801940:	6a 00                	push   $0x0
  801942:	6a 00                	push   $0x0
  801944:	6a 00                	push   $0x0
  801946:	6a 00                	push   $0x0
  801948:	6a 00                	push   $0x0
  80194a:	6a 25                	push   $0x25
  80194c:	e8 ca fb ff ff       	call   80151b <syscall>
  801951:	83 c4 18             	add    $0x18,%esp
  801954:	a3 b8 30 98 00       	mov    %eax,0x9830b8
	return uheapPlaceStrategy ;
  801959:	a1 b8 30 98 00       	mov    0x9830b8,%eax
}
  80195e:	c9                   	leave  
  80195f:	c3                   	ret    

00801960 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801960:	55                   	push   %ebp
  801961:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801963:	8b 45 08             	mov    0x8(%ebp),%eax
  801966:	a3 b8 30 98 00       	mov    %eax,0x9830b8
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  80196b:	6a 00                	push   $0x0
  80196d:	6a 00                	push   $0x0
  80196f:	6a 00                	push   $0x0
  801971:	6a 00                	push   $0x0
  801973:	ff 75 08             	pushl  0x8(%ebp)
  801976:	6a 26                	push   $0x26
  801978:	e8 9e fb ff ff       	call   80151b <syscall>
  80197d:	83 c4 18             	add    $0x18,%esp
	return ;
  801980:	90                   	nop
}
  801981:	c9                   	leave  
  801982:	c3                   	ret    

00801983 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801983:	55                   	push   %ebp
  801984:	89 e5                	mov    %esp,%ebp
  801986:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801987:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80198a:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80198d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801990:	8b 45 08             	mov    0x8(%ebp),%eax
  801993:	6a 00                	push   $0x0
  801995:	53                   	push   %ebx
  801996:	51                   	push   %ecx
  801997:	52                   	push   %edx
  801998:	50                   	push   %eax
  801999:	6a 27                	push   $0x27
  80199b:	e8 7b fb ff ff       	call   80151b <syscall>
  8019a0:	83 c4 18             	add    $0x18,%esp
}
  8019a3:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8019a6:	c9                   	leave  
  8019a7:	c3                   	ret    

008019a8 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8019a8:	55                   	push   %ebp
  8019a9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8019ab:	8b 55 0c             	mov    0xc(%ebp),%edx
  8019ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8019b1:	6a 00                	push   $0x0
  8019b3:	6a 00                	push   $0x0
  8019b5:	6a 00                	push   $0x0
  8019b7:	52                   	push   %edx
  8019b8:	50                   	push   %eax
  8019b9:	6a 28                	push   $0x28
  8019bb:	e8 5b fb ff ff       	call   80151b <syscall>
  8019c0:	83 c4 18             	add    $0x18,%esp
}
  8019c3:	c9                   	leave  
  8019c4:	c3                   	ret    

008019c5 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8019c5:	55                   	push   %ebp
  8019c6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8019c8:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8019cb:	8b 55 0c             	mov    0xc(%ebp),%edx
  8019ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8019d1:	6a 00                	push   $0x0
  8019d3:	51                   	push   %ecx
  8019d4:	ff 75 10             	pushl  0x10(%ebp)
  8019d7:	52                   	push   %edx
  8019d8:	50                   	push   %eax
  8019d9:	6a 29                	push   $0x29
  8019db:	e8 3b fb ff ff       	call   80151b <syscall>
  8019e0:	83 c4 18             	add    $0x18,%esp
}
  8019e3:	c9                   	leave  
  8019e4:	c3                   	ret    

008019e5 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8019e5:	55                   	push   %ebp
  8019e6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8019e8:	6a 00                	push   $0x0
  8019ea:	6a 00                	push   $0x0
  8019ec:	ff 75 10             	pushl  0x10(%ebp)
  8019ef:	ff 75 0c             	pushl  0xc(%ebp)
  8019f2:	ff 75 08             	pushl  0x8(%ebp)
  8019f5:	6a 12                	push   $0x12
  8019f7:	e8 1f fb ff ff       	call   80151b <syscall>
  8019fc:	83 c4 18             	add    $0x18,%esp
	return ;
  8019ff:	90                   	nop
}
  801a00:	c9                   	leave  
  801a01:	c3                   	ret    

00801a02 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801a02:	55                   	push   %ebp
  801a03:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801a05:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a08:	8b 45 08             	mov    0x8(%ebp),%eax
  801a0b:	6a 00                	push   $0x0
  801a0d:	6a 00                	push   $0x0
  801a0f:	6a 00                	push   $0x0
  801a11:	52                   	push   %edx
  801a12:	50                   	push   %eax
  801a13:	6a 2a                	push   $0x2a
  801a15:	e8 01 fb ff ff       	call   80151b <syscall>
  801a1a:	83 c4 18             	add    $0x18,%esp
	return;
  801a1d:	90                   	nop
}
  801a1e:	c9                   	leave  
  801a1f:	c3                   	ret    

00801a20 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801a20:	55                   	push   %ebp
  801a21:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801a23:	6a 00                	push   $0x0
  801a25:	6a 00                	push   $0x0
  801a27:	6a 00                	push   $0x0
  801a29:	6a 00                	push   $0x0
  801a2b:	6a 00                	push   $0x0
  801a2d:	6a 2b                	push   $0x2b
  801a2f:	e8 e7 fa ff ff       	call   80151b <syscall>
  801a34:	83 c4 18             	add    $0x18,%esp
}
  801a37:	c9                   	leave  
  801a38:	c3                   	ret    

00801a39 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801a39:	55                   	push   %ebp
  801a3a:	89 e5                	mov    %esp,%ebp
  801a3c:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801a3f:	83 ec 04             	sub    $0x4,%esp
  801a42:	68 3b 25 80 00       	push   $0x80253b
  801a47:	68 0a 01 00 00       	push   $0x10a
  801a4c:	68 4b 25 80 00       	push   $0x80254b
  801a51:	e8 7a 00 00 00       	call   801ad0 <_panic>

00801a56 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801a56:	55                   	push   %ebp
  801a57:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801a59:	6a 00                	push   $0x0
  801a5b:	6a 00                	push   $0x0
  801a5d:	6a 00                	push   $0x0
  801a5f:	ff 75 0c             	pushl  0xc(%ebp)
  801a62:	ff 75 08             	pushl  0x8(%ebp)
  801a65:	6a 33                	push   $0x33
  801a67:	e8 af fa ff ff       	call   80151b <syscall>
  801a6c:	83 c4 18             	add    $0x18,%esp
	return;
  801a6f:	90                   	nop
}
  801a70:	c9                   	leave  
  801a71:	c3                   	ret    

00801a72 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801a72:	55                   	push   %ebp
  801a73:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801a75:	6a 00                	push   $0x0
  801a77:	6a 00                	push   $0x0
  801a79:	6a 00                	push   $0x0
  801a7b:	ff 75 0c             	pushl  0xc(%ebp)
  801a7e:	ff 75 08             	pushl  0x8(%ebp)
  801a81:	6a 34                	push   $0x34
  801a83:	e8 93 fa ff ff       	call   80151b <syscall>
  801a88:	83 c4 18             	add    $0x18,%esp
	return ;
  801a8b:	90                   	nop
}
  801a8c:	c9                   	leave  
  801a8d:	c3                   	ret    

00801a8e <cputchar>:
#include <inc/lib.h>


void
cputchar(int ch)
{
  801a8e:	55                   	push   %ebp
  801a8f:	89 e5                	mov    %esp,%ebp
  801a91:	83 ec 18             	sub    $0x18,%esp
	char c = ch;
  801a94:	8b 45 08             	mov    0x8(%ebp),%eax
  801a97:	88 45 f7             	mov    %al,-0x9(%ebp)

	// Unlike standard Unix's putchar,
	// the cputchar function _always_ outputs to the system console.
	//sys_cputs(&c, 1);

	sys_cputc(c);
  801a9a:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  801a9e:	83 ec 0c             	sub    $0xc,%esp
  801aa1:	50                   	push   %eax
  801aa2:	e8 2b fc ff ff       	call   8016d2 <sys_cputc>
  801aa7:	83 c4 10             	add    $0x10,%esp
}
  801aaa:	90                   	nop
  801aab:	c9                   	leave  
  801aac:	c3                   	ret    

00801aad <getchar>:


int
getchar(void)
{
  801aad:	55                   	push   %ebp
  801aae:	89 e5                	mov    %esp,%ebp
  801ab0:	83 ec 18             	sub    $0x18,%esp
	int c;
	while ((c = sys_cgetc()) == 0);
  801ab3:	e8 b9 fa ff ff       	call   801571 <sys_cgetc>
  801ab8:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801abb:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801abf:	74 f2                	je     801ab3 <getchar+0x6>
	return c;
  801ac1:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801ac4:	c9                   	leave  
  801ac5:	c3                   	ret    

00801ac6 <iscons>:

int iscons(int fdnum)
{
  801ac6:	55                   	push   %ebp
  801ac7:	89 e5                	mov    %esp,%ebp
	// used by readline
	return 1;
  801ac9:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801ace:	5d                   	pop    %ebp
  801acf:	c3                   	ret    

00801ad0 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  801ad0:	55                   	push   %ebp
  801ad1:	89 e5                	mov    %esp,%ebp
  801ad3:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  801ad6:	8d 45 10             	lea    0x10(%ebp),%eax
  801ad9:	83 c0 04             	add    $0x4,%eax
  801adc:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  801adf:	a1 ac 31 a0 00       	mov    0xa031ac,%eax
  801ae4:	85 c0                	test   %eax,%eax
  801ae6:	74 16                	je     801afe <_panic+0x2e>
		cprintf("%s: ", argv0);
  801ae8:	a1 ac 31 a0 00       	mov    0xa031ac,%eax
  801aed:	83 ec 08             	sub    $0x8,%esp
  801af0:	50                   	push   %eax
  801af1:	68 5c 25 80 00       	push   $0x80255c
  801af6:	e8 33 e9 ff ff       	call   80042e <cprintf>
  801afb:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  801afe:	a1 04 30 80 00       	mov    0x803004,%eax
  801b03:	83 ec 0c             	sub    $0xc,%esp
  801b06:	ff 75 0c             	pushl  0xc(%ebp)
  801b09:	ff 75 08             	pushl  0x8(%ebp)
  801b0c:	50                   	push   %eax
  801b0d:	68 64 25 80 00       	push   $0x802564
  801b12:	6a 74                	push   $0x74
  801b14:	e8 42 e9 ff ff       	call   80045b <cprintf_colored>
  801b19:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  801b1c:	8b 45 10             	mov    0x10(%ebp),%eax
  801b1f:	83 ec 08             	sub    $0x8,%esp
  801b22:	ff 75 f4             	pushl  -0xc(%ebp)
  801b25:	50                   	push   %eax
  801b26:	e8 94 e8 ff ff       	call   8003bf <vcprintf>
  801b2b:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  801b2e:	83 ec 08             	sub    $0x8,%esp
  801b31:	6a 00                	push   $0x0
  801b33:	68 8c 25 80 00       	push   $0x80258c
  801b38:	e8 82 e8 ff ff       	call   8003bf <vcprintf>
  801b3d:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  801b40:	e8 fb e7 ff ff       	call   800340 <exit>

	// should not return here
	while (1) ;
  801b45:	eb fe                	jmp    801b45 <_panic+0x75>

00801b47 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  801b47:	55                   	push   %ebp
  801b48:	89 e5                	mov    %esp,%ebp
  801b4a:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  801b4d:	a1 20 30 80 00       	mov    0x803020,%eax
  801b52:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801b58:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b5b:	39 c2                	cmp    %eax,%edx
  801b5d:	74 14                	je     801b73 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  801b5f:	83 ec 04             	sub    $0x4,%esp
  801b62:	68 90 25 80 00       	push   $0x802590
  801b67:	6a 26                	push   $0x26
  801b69:	68 dc 25 80 00       	push   $0x8025dc
  801b6e:	e8 5d ff ff ff       	call   801ad0 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  801b73:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  801b7a:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801b81:	e9 c5 00 00 00       	jmp    801c4b <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  801b86:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801b89:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801b90:	8b 45 08             	mov    0x8(%ebp),%eax
  801b93:	01 d0                	add    %edx,%eax
  801b95:	8b 00                	mov    (%eax),%eax
  801b97:	85 c0                	test   %eax,%eax
  801b99:	75 08                	jne    801ba3 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  801b9b:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  801b9e:	e9 a5 00 00 00       	jmp    801c48 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  801ba3:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801baa:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  801bb1:	eb 69                	jmp    801c1c <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  801bb3:	a1 20 30 80 00       	mov    0x803020,%eax
  801bb8:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801bbe:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801bc1:	89 d0                	mov    %edx,%eax
  801bc3:	01 c0                	add    %eax,%eax
  801bc5:	01 d0                	add    %edx,%eax
  801bc7:	c1 e0 03             	shl    $0x3,%eax
  801bca:	01 c8                	add    %ecx,%eax
  801bcc:	8a 40 04             	mov    0x4(%eax),%al
  801bcf:	84 c0                	test   %al,%al
  801bd1:	75 46                	jne    801c19 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801bd3:	a1 20 30 80 00       	mov    0x803020,%eax
  801bd8:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801bde:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801be1:	89 d0                	mov    %edx,%eax
  801be3:	01 c0                	add    %eax,%eax
  801be5:	01 d0                	add    %edx,%eax
  801be7:	c1 e0 03             	shl    $0x3,%eax
  801bea:	01 c8                	add    %ecx,%eax
  801bec:	8b 00                	mov    (%eax),%eax
  801bee:	89 45 dc             	mov    %eax,-0x24(%ebp)
  801bf1:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801bf4:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801bf9:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  801bfb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801bfe:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  801c05:	8b 45 08             	mov    0x8(%ebp),%eax
  801c08:	01 c8                	add    %ecx,%eax
  801c0a:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801c0c:	39 c2                	cmp    %eax,%edx
  801c0e:	75 09                	jne    801c19 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  801c10:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  801c17:	eb 15                	jmp    801c2e <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801c19:	ff 45 e8             	incl   -0x18(%ebp)
  801c1c:	a1 20 30 80 00       	mov    0x803020,%eax
  801c21:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801c27:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801c2a:	39 c2                	cmp    %eax,%edx
  801c2c:	77 85                	ja     801bb3 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  801c2e:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801c32:	75 14                	jne    801c48 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  801c34:	83 ec 04             	sub    $0x4,%esp
  801c37:	68 e8 25 80 00       	push   $0x8025e8
  801c3c:	6a 3a                	push   $0x3a
  801c3e:	68 dc 25 80 00       	push   $0x8025dc
  801c43:	e8 88 fe ff ff       	call   801ad0 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  801c48:	ff 45 f0             	incl   -0x10(%ebp)
  801c4b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c4e:	3b 45 0c             	cmp    0xc(%ebp),%eax
  801c51:	0f 8c 2f ff ff ff    	jl     801b86 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  801c57:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801c5e:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  801c65:	eb 26                	jmp    801c8d <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  801c67:	a1 20 30 80 00       	mov    0x803020,%eax
  801c6c:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801c72:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801c75:	89 d0                	mov    %edx,%eax
  801c77:	01 c0                	add    %eax,%eax
  801c79:	01 d0                	add    %edx,%eax
  801c7b:	c1 e0 03             	shl    $0x3,%eax
  801c7e:	01 c8                	add    %ecx,%eax
  801c80:	8a 40 04             	mov    0x4(%eax),%al
  801c83:	3c 01                	cmp    $0x1,%al
  801c85:	75 03                	jne    801c8a <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  801c87:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801c8a:	ff 45 e0             	incl   -0x20(%ebp)
  801c8d:	a1 20 30 80 00       	mov    0x803020,%eax
  801c92:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801c98:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c9b:	39 c2                	cmp    %eax,%edx
  801c9d:	77 c8                	ja     801c67 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  801c9f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ca2:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  801ca5:	74 14                	je     801cbb <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  801ca7:	83 ec 04             	sub    $0x4,%esp
  801caa:	68 3c 26 80 00       	push   $0x80263c
  801caf:	6a 44                	push   $0x44
  801cb1:	68 dc 25 80 00       	push   $0x8025dc
  801cb6:	e8 15 fe ff ff       	call   801ad0 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  801cbb:	90                   	nop
  801cbc:	c9                   	leave  
  801cbd:	c3                   	ret    
  801cbe:	66 90                	xchg   %ax,%ax

00801cc0 <__udivdi3>:
  801cc0:	55                   	push   %ebp
  801cc1:	57                   	push   %edi
  801cc2:	56                   	push   %esi
  801cc3:	53                   	push   %ebx
  801cc4:	83 ec 1c             	sub    $0x1c,%esp
  801cc7:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801ccb:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801ccf:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801cd3:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801cd7:	89 ca                	mov    %ecx,%edx
  801cd9:	89 f8                	mov    %edi,%eax
  801cdb:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801cdf:	85 f6                	test   %esi,%esi
  801ce1:	75 2d                	jne    801d10 <__udivdi3+0x50>
  801ce3:	39 cf                	cmp    %ecx,%edi
  801ce5:	77 65                	ja     801d4c <__udivdi3+0x8c>
  801ce7:	89 fd                	mov    %edi,%ebp
  801ce9:	85 ff                	test   %edi,%edi
  801ceb:	75 0b                	jne    801cf8 <__udivdi3+0x38>
  801ced:	b8 01 00 00 00       	mov    $0x1,%eax
  801cf2:	31 d2                	xor    %edx,%edx
  801cf4:	f7 f7                	div    %edi
  801cf6:	89 c5                	mov    %eax,%ebp
  801cf8:	31 d2                	xor    %edx,%edx
  801cfa:	89 c8                	mov    %ecx,%eax
  801cfc:	f7 f5                	div    %ebp
  801cfe:	89 c1                	mov    %eax,%ecx
  801d00:	89 d8                	mov    %ebx,%eax
  801d02:	f7 f5                	div    %ebp
  801d04:	89 cf                	mov    %ecx,%edi
  801d06:	89 fa                	mov    %edi,%edx
  801d08:	83 c4 1c             	add    $0x1c,%esp
  801d0b:	5b                   	pop    %ebx
  801d0c:	5e                   	pop    %esi
  801d0d:	5f                   	pop    %edi
  801d0e:	5d                   	pop    %ebp
  801d0f:	c3                   	ret    
  801d10:	39 ce                	cmp    %ecx,%esi
  801d12:	77 28                	ja     801d3c <__udivdi3+0x7c>
  801d14:	0f bd fe             	bsr    %esi,%edi
  801d17:	83 f7 1f             	xor    $0x1f,%edi
  801d1a:	75 40                	jne    801d5c <__udivdi3+0x9c>
  801d1c:	39 ce                	cmp    %ecx,%esi
  801d1e:	72 0a                	jb     801d2a <__udivdi3+0x6a>
  801d20:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801d24:	0f 87 9e 00 00 00    	ja     801dc8 <__udivdi3+0x108>
  801d2a:	b8 01 00 00 00       	mov    $0x1,%eax
  801d2f:	89 fa                	mov    %edi,%edx
  801d31:	83 c4 1c             	add    $0x1c,%esp
  801d34:	5b                   	pop    %ebx
  801d35:	5e                   	pop    %esi
  801d36:	5f                   	pop    %edi
  801d37:	5d                   	pop    %ebp
  801d38:	c3                   	ret    
  801d39:	8d 76 00             	lea    0x0(%esi),%esi
  801d3c:	31 ff                	xor    %edi,%edi
  801d3e:	31 c0                	xor    %eax,%eax
  801d40:	89 fa                	mov    %edi,%edx
  801d42:	83 c4 1c             	add    $0x1c,%esp
  801d45:	5b                   	pop    %ebx
  801d46:	5e                   	pop    %esi
  801d47:	5f                   	pop    %edi
  801d48:	5d                   	pop    %ebp
  801d49:	c3                   	ret    
  801d4a:	66 90                	xchg   %ax,%ax
  801d4c:	89 d8                	mov    %ebx,%eax
  801d4e:	f7 f7                	div    %edi
  801d50:	31 ff                	xor    %edi,%edi
  801d52:	89 fa                	mov    %edi,%edx
  801d54:	83 c4 1c             	add    $0x1c,%esp
  801d57:	5b                   	pop    %ebx
  801d58:	5e                   	pop    %esi
  801d59:	5f                   	pop    %edi
  801d5a:	5d                   	pop    %ebp
  801d5b:	c3                   	ret    
  801d5c:	bd 20 00 00 00       	mov    $0x20,%ebp
  801d61:	89 eb                	mov    %ebp,%ebx
  801d63:	29 fb                	sub    %edi,%ebx
  801d65:	89 f9                	mov    %edi,%ecx
  801d67:	d3 e6                	shl    %cl,%esi
  801d69:	89 c5                	mov    %eax,%ebp
  801d6b:	88 d9                	mov    %bl,%cl
  801d6d:	d3 ed                	shr    %cl,%ebp
  801d6f:	89 e9                	mov    %ebp,%ecx
  801d71:	09 f1                	or     %esi,%ecx
  801d73:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801d77:	89 f9                	mov    %edi,%ecx
  801d79:	d3 e0                	shl    %cl,%eax
  801d7b:	89 c5                	mov    %eax,%ebp
  801d7d:	89 d6                	mov    %edx,%esi
  801d7f:	88 d9                	mov    %bl,%cl
  801d81:	d3 ee                	shr    %cl,%esi
  801d83:	89 f9                	mov    %edi,%ecx
  801d85:	d3 e2                	shl    %cl,%edx
  801d87:	8b 44 24 08          	mov    0x8(%esp),%eax
  801d8b:	88 d9                	mov    %bl,%cl
  801d8d:	d3 e8                	shr    %cl,%eax
  801d8f:	09 c2                	or     %eax,%edx
  801d91:	89 d0                	mov    %edx,%eax
  801d93:	89 f2                	mov    %esi,%edx
  801d95:	f7 74 24 0c          	divl   0xc(%esp)
  801d99:	89 d6                	mov    %edx,%esi
  801d9b:	89 c3                	mov    %eax,%ebx
  801d9d:	f7 e5                	mul    %ebp
  801d9f:	39 d6                	cmp    %edx,%esi
  801da1:	72 19                	jb     801dbc <__udivdi3+0xfc>
  801da3:	74 0b                	je     801db0 <__udivdi3+0xf0>
  801da5:	89 d8                	mov    %ebx,%eax
  801da7:	31 ff                	xor    %edi,%edi
  801da9:	e9 58 ff ff ff       	jmp    801d06 <__udivdi3+0x46>
  801dae:	66 90                	xchg   %ax,%ax
  801db0:	8b 54 24 08          	mov    0x8(%esp),%edx
  801db4:	89 f9                	mov    %edi,%ecx
  801db6:	d3 e2                	shl    %cl,%edx
  801db8:	39 c2                	cmp    %eax,%edx
  801dba:	73 e9                	jae    801da5 <__udivdi3+0xe5>
  801dbc:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801dbf:	31 ff                	xor    %edi,%edi
  801dc1:	e9 40 ff ff ff       	jmp    801d06 <__udivdi3+0x46>
  801dc6:	66 90                	xchg   %ax,%ax
  801dc8:	31 c0                	xor    %eax,%eax
  801dca:	e9 37 ff ff ff       	jmp    801d06 <__udivdi3+0x46>
  801dcf:	90                   	nop

00801dd0 <__umoddi3>:
  801dd0:	55                   	push   %ebp
  801dd1:	57                   	push   %edi
  801dd2:	56                   	push   %esi
  801dd3:	53                   	push   %ebx
  801dd4:	83 ec 1c             	sub    $0x1c,%esp
  801dd7:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801ddb:	8b 74 24 34          	mov    0x34(%esp),%esi
  801ddf:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801de3:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801de7:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801deb:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801def:	89 f3                	mov    %esi,%ebx
  801df1:	89 fa                	mov    %edi,%edx
  801df3:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801df7:	89 34 24             	mov    %esi,(%esp)
  801dfa:	85 c0                	test   %eax,%eax
  801dfc:	75 1a                	jne    801e18 <__umoddi3+0x48>
  801dfe:	39 f7                	cmp    %esi,%edi
  801e00:	0f 86 a2 00 00 00    	jbe    801ea8 <__umoddi3+0xd8>
  801e06:	89 c8                	mov    %ecx,%eax
  801e08:	89 f2                	mov    %esi,%edx
  801e0a:	f7 f7                	div    %edi
  801e0c:	89 d0                	mov    %edx,%eax
  801e0e:	31 d2                	xor    %edx,%edx
  801e10:	83 c4 1c             	add    $0x1c,%esp
  801e13:	5b                   	pop    %ebx
  801e14:	5e                   	pop    %esi
  801e15:	5f                   	pop    %edi
  801e16:	5d                   	pop    %ebp
  801e17:	c3                   	ret    
  801e18:	39 f0                	cmp    %esi,%eax
  801e1a:	0f 87 ac 00 00 00    	ja     801ecc <__umoddi3+0xfc>
  801e20:	0f bd e8             	bsr    %eax,%ebp
  801e23:	83 f5 1f             	xor    $0x1f,%ebp
  801e26:	0f 84 ac 00 00 00    	je     801ed8 <__umoddi3+0x108>
  801e2c:	bf 20 00 00 00       	mov    $0x20,%edi
  801e31:	29 ef                	sub    %ebp,%edi
  801e33:	89 fe                	mov    %edi,%esi
  801e35:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801e39:	89 e9                	mov    %ebp,%ecx
  801e3b:	d3 e0                	shl    %cl,%eax
  801e3d:	89 d7                	mov    %edx,%edi
  801e3f:	89 f1                	mov    %esi,%ecx
  801e41:	d3 ef                	shr    %cl,%edi
  801e43:	09 c7                	or     %eax,%edi
  801e45:	89 e9                	mov    %ebp,%ecx
  801e47:	d3 e2                	shl    %cl,%edx
  801e49:	89 14 24             	mov    %edx,(%esp)
  801e4c:	89 d8                	mov    %ebx,%eax
  801e4e:	d3 e0                	shl    %cl,%eax
  801e50:	89 c2                	mov    %eax,%edx
  801e52:	8b 44 24 08          	mov    0x8(%esp),%eax
  801e56:	d3 e0                	shl    %cl,%eax
  801e58:	89 44 24 04          	mov    %eax,0x4(%esp)
  801e5c:	8b 44 24 08          	mov    0x8(%esp),%eax
  801e60:	89 f1                	mov    %esi,%ecx
  801e62:	d3 e8                	shr    %cl,%eax
  801e64:	09 d0                	or     %edx,%eax
  801e66:	d3 eb                	shr    %cl,%ebx
  801e68:	89 da                	mov    %ebx,%edx
  801e6a:	f7 f7                	div    %edi
  801e6c:	89 d3                	mov    %edx,%ebx
  801e6e:	f7 24 24             	mull   (%esp)
  801e71:	89 c6                	mov    %eax,%esi
  801e73:	89 d1                	mov    %edx,%ecx
  801e75:	39 d3                	cmp    %edx,%ebx
  801e77:	0f 82 87 00 00 00    	jb     801f04 <__umoddi3+0x134>
  801e7d:	0f 84 91 00 00 00    	je     801f14 <__umoddi3+0x144>
  801e83:	8b 54 24 04          	mov    0x4(%esp),%edx
  801e87:	29 f2                	sub    %esi,%edx
  801e89:	19 cb                	sbb    %ecx,%ebx
  801e8b:	89 d8                	mov    %ebx,%eax
  801e8d:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801e91:	d3 e0                	shl    %cl,%eax
  801e93:	89 e9                	mov    %ebp,%ecx
  801e95:	d3 ea                	shr    %cl,%edx
  801e97:	09 d0                	or     %edx,%eax
  801e99:	89 e9                	mov    %ebp,%ecx
  801e9b:	d3 eb                	shr    %cl,%ebx
  801e9d:	89 da                	mov    %ebx,%edx
  801e9f:	83 c4 1c             	add    $0x1c,%esp
  801ea2:	5b                   	pop    %ebx
  801ea3:	5e                   	pop    %esi
  801ea4:	5f                   	pop    %edi
  801ea5:	5d                   	pop    %ebp
  801ea6:	c3                   	ret    
  801ea7:	90                   	nop
  801ea8:	89 fd                	mov    %edi,%ebp
  801eaa:	85 ff                	test   %edi,%edi
  801eac:	75 0b                	jne    801eb9 <__umoddi3+0xe9>
  801eae:	b8 01 00 00 00       	mov    $0x1,%eax
  801eb3:	31 d2                	xor    %edx,%edx
  801eb5:	f7 f7                	div    %edi
  801eb7:	89 c5                	mov    %eax,%ebp
  801eb9:	89 f0                	mov    %esi,%eax
  801ebb:	31 d2                	xor    %edx,%edx
  801ebd:	f7 f5                	div    %ebp
  801ebf:	89 c8                	mov    %ecx,%eax
  801ec1:	f7 f5                	div    %ebp
  801ec3:	89 d0                	mov    %edx,%eax
  801ec5:	e9 44 ff ff ff       	jmp    801e0e <__umoddi3+0x3e>
  801eca:	66 90                	xchg   %ax,%ax
  801ecc:	89 c8                	mov    %ecx,%eax
  801ece:	89 f2                	mov    %esi,%edx
  801ed0:	83 c4 1c             	add    $0x1c,%esp
  801ed3:	5b                   	pop    %ebx
  801ed4:	5e                   	pop    %esi
  801ed5:	5f                   	pop    %edi
  801ed6:	5d                   	pop    %ebp
  801ed7:	c3                   	ret    
  801ed8:	3b 04 24             	cmp    (%esp),%eax
  801edb:	72 06                	jb     801ee3 <__umoddi3+0x113>
  801edd:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801ee1:	77 0f                	ja     801ef2 <__umoddi3+0x122>
  801ee3:	89 f2                	mov    %esi,%edx
  801ee5:	29 f9                	sub    %edi,%ecx
  801ee7:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801eeb:	89 14 24             	mov    %edx,(%esp)
  801eee:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801ef2:	8b 44 24 04          	mov    0x4(%esp),%eax
  801ef6:	8b 14 24             	mov    (%esp),%edx
  801ef9:	83 c4 1c             	add    $0x1c,%esp
  801efc:	5b                   	pop    %ebx
  801efd:	5e                   	pop    %esi
  801efe:	5f                   	pop    %edi
  801eff:	5d                   	pop    %ebp
  801f00:	c3                   	ret    
  801f01:	8d 76 00             	lea    0x0(%esi),%esi
  801f04:	2b 04 24             	sub    (%esp),%eax
  801f07:	19 fa                	sbb    %edi,%edx
  801f09:	89 d1                	mov    %edx,%ecx
  801f0b:	89 c6                	mov    %eax,%esi
  801f0d:	e9 71 ff ff ff       	jmp    801e83 <__umoddi3+0xb3>
  801f12:	66 90                	xchg   %ax,%ax
  801f14:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801f18:	72 ea                	jb     801f04 <__umoddi3+0x134>
  801f1a:	89 d9                	mov    %ebx,%ecx
  801f1c:	e9 62 ff ff ff       	jmp    801e83 <__umoddi3+0xb3>
