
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
  800055:	68 e0 1c 80 00       	push   $0x801ce0
  80005a:	e8 37 04 00 00       	call   800496 <atomic_cprintf>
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
  80007f:	68 fb 1c 80 00       	push   $0x801cfb
  800084:	e8 0d 04 00 00       	call   800496 <atomic_cprintf>
  800089:	83 c4 10             	add    $0x10,%esp
	//To indicate that it's completed successfully
	inctst();
  80008c:	e8 67 16 00 00       	call   8016f8 <inctst>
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
  8000ef:	e8 fc 14 00 00       	call   8015f0 <sys_getenvindex>
  8000f4:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  8000f7:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8000fa:	89 d0                	mov    %edx,%eax
  8000fc:	c1 e0 03             	shl    $0x3,%eax
  8000ff:	01 d0                	add    %edx,%eax
  800101:	c1 e0 07             	shl    $0x7,%eax
  800104:	01 d0                	add    %edx,%eax
  800106:	c1 e0 02             	shl    $0x2,%eax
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
  800154:	0f 84 b8 01 00 00    	je     800312 <libmain+0x22f>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  80015a:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800160:	bb 4c 1e 80 00       	mov    $0x801e4c,%ebx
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
  800198:	e8 53 16 00 00       	call   8017f0 <sys_utilities>
  80019d:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8001a0:	e8 d3 11 00 00       	call   801378 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8001a5:	83 ec 0c             	sub    $0xc,%esp
  8001a8:	68 28 1d 80 00       	push   $0x801d28
  8001ad:	e8 72 02 00 00       	call   800424 <cprintf>
  8001b2:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  8001b5:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8001b8:	85 c0                	test   %eax,%eax
  8001ba:	74 58                	je     800214 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8001bc:	e8 4d 16 00 00       	call   80180e <sys_get_optimal_num_faults>
  8001c1:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8001c4:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8001ca:	bb b0 1e 80 00       	mov    $0x801eb0,%ebx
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
  8001f7:	e8 f4 15 00 00       	call   8017f0 <sys_utilities>
  8001fc:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8001ff:	83 ec 08             	sub    $0x8,%esp
  800202:	ff 75 dc             	pushl  -0x24(%ebp)
  800205:	68 50 1d 80 00       	push   $0x801d50
  80020a:	e8 15 02 00 00       	call   800424 <cprintf>
  80020f:	83 c4 10             	add    $0x10,%esp
  800212:	eb 59                	jmp    80026d <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800214:	a1 20 30 80 00       	mov    0x803020,%eax
  800219:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  80021f:	a1 20 30 80 00       	mov    0x803020,%eax
  800224:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  80022a:	83 ec 04             	sub    $0x4,%esp
  80022d:	52                   	push   %edx
  80022e:	50                   	push   %eax
  80022f:	68 74 1d 80 00       	push   $0x801d74
  800234:	e8 eb 01 00 00       	call   800424 <cprintf>
  800239:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  80023c:	a1 20 30 80 00       	mov    0x803020,%eax
  800241:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  800247:	a1 20 30 80 00       	mov    0x803020,%eax
  80024c:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  800252:	a1 20 30 80 00       	mov    0x803020,%eax
  800257:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  80025d:	51                   	push   %ecx
  80025e:	52                   	push   %edx
  80025f:	50                   	push   %eax
  800260:	68 9c 1d 80 00       	push   $0x801d9c
  800265:	e8 ba 01 00 00       	call   800424 <cprintf>
  80026a:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  80026d:	a1 20 30 80 00       	mov    0x803020,%eax
  800272:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  800278:	83 ec 08             	sub    $0x8,%esp
  80027b:	50                   	push   %eax
  80027c:	68 f4 1d 80 00       	push   $0x801df4
  800281:	e8 9e 01 00 00       	call   800424 <cprintf>
  800286:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  800289:	83 ec 0c             	sub    $0xc,%esp
  80028c:	68 08 1e 80 00       	push   $0x801e08
  800291:	e8 8e 01 00 00       	call   800424 <cprintf>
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
  8002bb:	68 1f 1e 80 00       	push   $0x801e1f
  8002c0:	e8 5f 01 00 00       	call   800424 <cprintf>
  8002c5:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8002c8:	ff 45 e4             	incl   -0x1c(%ebp)
  8002cb:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8002cf:	7e d1                	jle    8002a2 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  8002d1:	83 ec 0c             	sub    $0xc,%esp
  8002d4:	68 2e 1e 80 00       	push   $0x801e2e
  8002d9:	e8 46 01 00 00       	call   800424 <cprintf>
  8002de:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  8002e1:	a1 20 30 80 00       	mov    0x803020,%eax
  8002e6:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  8002ec:	83 ec 08             	sub    $0x8,%esp
  8002ef:	50                   	push   %eax
  8002f0:	68 32 1e 80 00       	push   $0x801e32
  8002f5:	e8 2a 01 00 00       	call   800424 <cprintf>
  8002fa:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8002fd:	83 ec 0c             	sub    $0xc,%esp
  800300:	68 28 1d 80 00       	push   $0x801d28
  800305:	e8 1a 01 00 00       	call   800424 <cprintf>
  80030a:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  80030d:	e8 80 10 00 00       	call   801392 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800312:	e8 1f 00 00 00       	call   800336 <exit>
}
  800317:	90                   	nop
  800318:	8d 65 f4             	lea    -0xc(%ebp),%esp
  80031b:	5b                   	pop    %ebx
  80031c:	5e                   	pop    %esi
  80031d:	5f                   	pop    %edi
  80031e:	5d                   	pop    %ebp
  80031f:	c3                   	ret    

00800320 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800320:	55                   	push   %ebp
  800321:	89 e5                	mov    %esp,%ebp
  800323:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800326:	83 ec 0c             	sub    $0xc,%esp
  800329:	6a 00                	push   $0x0
  80032b:	e8 8c 12 00 00       	call   8015bc <sys_destroy_env>
  800330:	83 c4 10             	add    $0x10,%esp
}
  800333:	90                   	nop
  800334:	c9                   	leave  
  800335:	c3                   	ret    

00800336 <exit>:

void
exit(void)
{
  800336:	55                   	push   %ebp
  800337:	89 e5                	mov    %esp,%ebp
  800339:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  80033c:	e8 e1 12 00 00       	call   801622 <sys_exit_env>
}
  800341:	90                   	nop
  800342:	c9                   	leave  
  800343:	c3                   	ret    

00800344 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800344:	55                   	push   %ebp
  800345:	89 e5                	mov    %esp,%ebp
  800347:	53                   	push   %ebx
  800348:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  80034b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80034e:	8b 00                	mov    (%eax),%eax
  800350:	8d 48 01             	lea    0x1(%eax),%ecx
  800353:	8b 55 0c             	mov    0xc(%ebp),%edx
  800356:	89 0a                	mov    %ecx,(%edx)
  800358:	8b 55 08             	mov    0x8(%ebp),%edx
  80035b:	88 d1                	mov    %dl,%cl
  80035d:	8b 55 0c             	mov    0xc(%ebp),%edx
  800360:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800364:	8b 45 0c             	mov    0xc(%ebp),%eax
  800367:	8b 00                	mov    (%eax),%eax
  800369:	3d ff 00 00 00       	cmp    $0xff,%eax
  80036e:	75 30                	jne    8003a0 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800370:	8b 15 a8 31 a0 00    	mov    0xa031a8,%edx
  800376:	a0 40 30 80 00       	mov    0x803040,%al
  80037b:	0f b6 c0             	movzbl %al,%eax
  80037e:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800381:	8b 09                	mov    (%ecx),%ecx
  800383:	89 cb                	mov    %ecx,%ebx
  800385:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800388:	83 c1 08             	add    $0x8,%ecx
  80038b:	52                   	push   %edx
  80038c:	50                   	push   %eax
  80038d:	53                   	push   %ebx
  80038e:	51                   	push   %ecx
  80038f:	e8 a0 0f 00 00       	call   801334 <sys_cputs>
  800394:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800397:	8b 45 0c             	mov    0xc(%ebp),%eax
  80039a:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  8003a0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003a3:	8b 40 04             	mov    0x4(%eax),%eax
  8003a6:	8d 50 01             	lea    0x1(%eax),%edx
  8003a9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003ac:	89 50 04             	mov    %edx,0x4(%eax)
}
  8003af:	90                   	nop
  8003b0:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8003b3:	c9                   	leave  
  8003b4:	c3                   	ret    

008003b5 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  8003b5:	55                   	push   %ebp
  8003b6:	89 e5                	mov    %esp,%ebp
  8003b8:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  8003be:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  8003c5:	00 00 00 
	b.cnt = 0;
  8003c8:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  8003cf:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  8003d2:	ff 75 0c             	pushl  0xc(%ebp)
  8003d5:	ff 75 08             	pushl  0x8(%ebp)
  8003d8:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8003de:	50                   	push   %eax
  8003df:	68 44 03 80 00       	push   $0x800344
  8003e4:	e8 5a 02 00 00       	call   800643 <vprintfmt>
  8003e9:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  8003ec:	8b 15 a8 31 a0 00    	mov    0xa031a8,%edx
  8003f2:	a0 40 30 80 00       	mov    0x803040,%al
  8003f7:	0f b6 c0             	movzbl %al,%eax
  8003fa:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800400:	52                   	push   %edx
  800401:	50                   	push   %eax
  800402:	51                   	push   %ecx
  800403:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800409:	83 c0 08             	add    $0x8,%eax
  80040c:	50                   	push   %eax
  80040d:	e8 22 0f 00 00       	call   801334 <sys_cputs>
  800412:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800415:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  80041c:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800422:	c9                   	leave  
  800423:	c3                   	ret    

00800424 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800424:	55                   	push   %ebp
  800425:	89 e5                	mov    %esp,%ebp
  800427:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80042a:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  800431:	8d 45 0c             	lea    0xc(%ebp),%eax
  800434:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800437:	8b 45 08             	mov    0x8(%ebp),%eax
  80043a:	83 ec 08             	sub    $0x8,%esp
  80043d:	ff 75 f4             	pushl  -0xc(%ebp)
  800440:	50                   	push   %eax
  800441:	e8 6f ff ff ff       	call   8003b5 <vcprintf>
  800446:	83 c4 10             	add    $0x10,%esp
  800449:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  80044c:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80044f:	c9                   	leave  
  800450:	c3                   	ret    

00800451 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800451:	55                   	push   %ebp
  800452:	89 e5                	mov    %esp,%ebp
  800454:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800457:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  80045e:	8b 45 08             	mov    0x8(%ebp),%eax
  800461:	c1 e0 08             	shl    $0x8,%eax
  800464:	a3 a8 31 a0 00       	mov    %eax,0xa031a8
	va_start(ap, fmt);
  800469:	8d 45 0c             	lea    0xc(%ebp),%eax
  80046c:	83 c0 04             	add    $0x4,%eax
  80046f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800472:	8b 45 0c             	mov    0xc(%ebp),%eax
  800475:	83 ec 08             	sub    $0x8,%esp
  800478:	ff 75 f4             	pushl  -0xc(%ebp)
  80047b:	50                   	push   %eax
  80047c:	e8 34 ff ff ff       	call   8003b5 <vcprintf>
  800481:	83 c4 10             	add    $0x10,%esp
  800484:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800487:	c7 05 a8 31 a0 00 00 	movl   $0x700,0xa031a8
  80048e:	07 00 00 

	return cnt;
  800491:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800494:	c9                   	leave  
  800495:	c3                   	ret    

00800496 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800496:	55                   	push   %ebp
  800497:	89 e5                	mov    %esp,%ebp
  800499:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  80049c:	e8 d7 0e 00 00       	call   801378 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  8004a1:	8d 45 0c             	lea    0xc(%ebp),%eax
  8004a4:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  8004a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8004aa:	83 ec 08             	sub    $0x8,%esp
  8004ad:	ff 75 f4             	pushl  -0xc(%ebp)
  8004b0:	50                   	push   %eax
  8004b1:	e8 ff fe ff ff       	call   8003b5 <vcprintf>
  8004b6:	83 c4 10             	add    $0x10,%esp
  8004b9:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  8004bc:	e8 d1 0e 00 00       	call   801392 <sys_unlock_cons>
	return cnt;
  8004c1:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8004c4:	c9                   	leave  
  8004c5:	c3                   	ret    

008004c6 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  8004c6:	55                   	push   %ebp
  8004c7:	89 e5                	mov    %esp,%ebp
  8004c9:	53                   	push   %ebx
  8004ca:	83 ec 14             	sub    $0x14,%esp
  8004cd:	8b 45 10             	mov    0x10(%ebp),%eax
  8004d0:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8004d3:	8b 45 14             	mov    0x14(%ebp),%eax
  8004d6:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  8004d9:	8b 45 18             	mov    0x18(%ebp),%eax
  8004dc:	ba 00 00 00 00       	mov    $0x0,%edx
  8004e1:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8004e4:	77 55                	ja     80053b <printnum+0x75>
  8004e6:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8004e9:	72 05                	jb     8004f0 <printnum+0x2a>
  8004eb:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8004ee:	77 4b                	ja     80053b <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  8004f0:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8004f3:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8004f6:	8b 45 18             	mov    0x18(%ebp),%eax
  8004f9:	ba 00 00 00 00       	mov    $0x0,%edx
  8004fe:	52                   	push   %edx
  8004ff:	50                   	push   %eax
  800500:	ff 75 f4             	pushl  -0xc(%ebp)
  800503:	ff 75 f0             	pushl  -0x10(%ebp)
  800506:	e8 61 15 00 00       	call   801a6c <__udivdi3>
  80050b:	83 c4 10             	add    $0x10,%esp
  80050e:	83 ec 04             	sub    $0x4,%esp
  800511:	ff 75 20             	pushl  0x20(%ebp)
  800514:	53                   	push   %ebx
  800515:	ff 75 18             	pushl  0x18(%ebp)
  800518:	52                   	push   %edx
  800519:	50                   	push   %eax
  80051a:	ff 75 0c             	pushl  0xc(%ebp)
  80051d:	ff 75 08             	pushl  0x8(%ebp)
  800520:	e8 a1 ff ff ff       	call   8004c6 <printnum>
  800525:	83 c4 20             	add    $0x20,%esp
  800528:	eb 1a                	jmp    800544 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  80052a:	83 ec 08             	sub    $0x8,%esp
  80052d:	ff 75 0c             	pushl  0xc(%ebp)
  800530:	ff 75 20             	pushl  0x20(%ebp)
  800533:	8b 45 08             	mov    0x8(%ebp),%eax
  800536:	ff d0                	call   *%eax
  800538:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  80053b:	ff 4d 1c             	decl   0x1c(%ebp)
  80053e:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800542:	7f e6                	jg     80052a <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800544:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800547:	bb 00 00 00 00       	mov    $0x0,%ebx
  80054c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80054f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800552:	53                   	push   %ebx
  800553:	51                   	push   %ecx
  800554:	52                   	push   %edx
  800555:	50                   	push   %eax
  800556:	e8 21 16 00 00       	call   801b7c <__umoddi3>
  80055b:	83 c4 10             	add    $0x10,%esp
  80055e:	05 34 21 80 00       	add    $0x802134,%eax
  800563:	8a 00                	mov    (%eax),%al
  800565:	0f be c0             	movsbl %al,%eax
  800568:	83 ec 08             	sub    $0x8,%esp
  80056b:	ff 75 0c             	pushl  0xc(%ebp)
  80056e:	50                   	push   %eax
  80056f:	8b 45 08             	mov    0x8(%ebp),%eax
  800572:	ff d0                	call   *%eax
  800574:	83 c4 10             	add    $0x10,%esp
}
  800577:	90                   	nop
  800578:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80057b:	c9                   	leave  
  80057c:	c3                   	ret    

0080057d <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  80057d:	55                   	push   %ebp
  80057e:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800580:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800584:	7e 1c                	jle    8005a2 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800586:	8b 45 08             	mov    0x8(%ebp),%eax
  800589:	8b 00                	mov    (%eax),%eax
  80058b:	8d 50 08             	lea    0x8(%eax),%edx
  80058e:	8b 45 08             	mov    0x8(%ebp),%eax
  800591:	89 10                	mov    %edx,(%eax)
  800593:	8b 45 08             	mov    0x8(%ebp),%eax
  800596:	8b 00                	mov    (%eax),%eax
  800598:	83 e8 08             	sub    $0x8,%eax
  80059b:	8b 50 04             	mov    0x4(%eax),%edx
  80059e:	8b 00                	mov    (%eax),%eax
  8005a0:	eb 40                	jmp    8005e2 <getuint+0x65>
	else if (lflag)
  8005a2:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8005a6:	74 1e                	je     8005c6 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  8005a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8005ab:	8b 00                	mov    (%eax),%eax
  8005ad:	8d 50 04             	lea    0x4(%eax),%edx
  8005b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8005b3:	89 10                	mov    %edx,(%eax)
  8005b5:	8b 45 08             	mov    0x8(%ebp),%eax
  8005b8:	8b 00                	mov    (%eax),%eax
  8005ba:	83 e8 04             	sub    $0x4,%eax
  8005bd:	8b 00                	mov    (%eax),%eax
  8005bf:	ba 00 00 00 00       	mov    $0x0,%edx
  8005c4:	eb 1c                	jmp    8005e2 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  8005c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8005c9:	8b 00                	mov    (%eax),%eax
  8005cb:	8d 50 04             	lea    0x4(%eax),%edx
  8005ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8005d1:	89 10                	mov    %edx,(%eax)
  8005d3:	8b 45 08             	mov    0x8(%ebp),%eax
  8005d6:	8b 00                	mov    (%eax),%eax
  8005d8:	83 e8 04             	sub    $0x4,%eax
  8005db:	8b 00                	mov    (%eax),%eax
  8005dd:	ba 00 00 00 00       	mov    $0x0,%edx
}
  8005e2:	5d                   	pop    %ebp
  8005e3:	c3                   	ret    

008005e4 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  8005e4:	55                   	push   %ebp
  8005e5:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8005e7:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8005eb:	7e 1c                	jle    800609 <getint+0x25>
		return va_arg(*ap, long long);
  8005ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8005f0:	8b 00                	mov    (%eax),%eax
  8005f2:	8d 50 08             	lea    0x8(%eax),%edx
  8005f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8005f8:	89 10                	mov    %edx,(%eax)
  8005fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8005fd:	8b 00                	mov    (%eax),%eax
  8005ff:	83 e8 08             	sub    $0x8,%eax
  800602:	8b 50 04             	mov    0x4(%eax),%edx
  800605:	8b 00                	mov    (%eax),%eax
  800607:	eb 38                	jmp    800641 <getint+0x5d>
	else if (lflag)
  800609:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80060d:	74 1a                	je     800629 <getint+0x45>
		return va_arg(*ap, long);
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
  800627:	eb 18                	jmp    800641 <getint+0x5d>
	else
		return va_arg(*ap, int);
  800629:	8b 45 08             	mov    0x8(%ebp),%eax
  80062c:	8b 00                	mov    (%eax),%eax
  80062e:	8d 50 04             	lea    0x4(%eax),%edx
  800631:	8b 45 08             	mov    0x8(%ebp),%eax
  800634:	89 10                	mov    %edx,(%eax)
  800636:	8b 45 08             	mov    0x8(%ebp),%eax
  800639:	8b 00                	mov    (%eax),%eax
  80063b:	83 e8 04             	sub    $0x4,%eax
  80063e:	8b 00                	mov    (%eax),%eax
  800640:	99                   	cltd   
}
  800641:	5d                   	pop    %ebp
  800642:	c3                   	ret    

00800643 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800643:	55                   	push   %ebp
  800644:	89 e5                	mov    %esp,%ebp
  800646:	56                   	push   %esi
  800647:	53                   	push   %ebx
  800648:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  80064b:	eb 17                	jmp    800664 <vprintfmt+0x21>
			if (ch == '\0')
  80064d:	85 db                	test   %ebx,%ebx
  80064f:	0f 84 c1 03 00 00    	je     800a16 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800655:	83 ec 08             	sub    $0x8,%esp
  800658:	ff 75 0c             	pushl  0xc(%ebp)
  80065b:	53                   	push   %ebx
  80065c:	8b 45 08             	mov    0x8(%ebp),%eax
  80065f:	ff d0                	call   *%eax
  800661:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800664:	8b 45 10             	mov    0x10(%ebp),%eax
  800667:	8d 50 01             	lea    0x1(%eax),%edx
  80066a:	89 55 10             	mov    %edx,0x10(%ebp)
  80066d:	8a 00                	mov    (%eax),%al
  80066f:	0f b6 d8             	movzbl %al,%ebx
  800672:	83 fb 25             	cmp    $0x25,%ebx
  800675:	75 d6                	jne    80064d <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800677:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  80067b:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800682:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800689:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800690:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800697:	8b 45 10             	mov    0x10(%ebp),%eax
  80069a:	8d 50 01             	lea    0x1(%eax),%edx
  80069d:	89 55 10             	mov    %edx,0x10(%ebp)
  8006a0:	8a 00                	mov    (%eax),%al
  8006a2:	0f b6 d8             	movzbl %al,%ebx
  8006a5:	8d 43 dd             	lea    -0x23(%ebx),%eax
  8006a8:	83 f8 5b             	cmp    $0x5b,%eax
  8006ab:	0f 87 3d 03 00 00    	ja     8009ee <vprintfmt+0x3ab>
  8006b1:	8b 04 85 58 21 80 00 	mov    0x802158(,%eax,4),%eax
  8006b8:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  8006ba:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  8006be:	eb d7                	jmp    800697 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  8006c0:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  8006c4:	eb d1                	jmp    800697 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8006c6:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  8006cd:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8006d0:	89 d0                	mov    %edx,%eax
  8006d2:	c1 e0 02             	shl    $0x2,%eax
  8006d5:	01 d0                	add    %edx,%eax
  8006d7:	01 c0                	add    %eax,%eax
  8006d9:	01 d8                	add    %ebx,%eax
  8006db:	83 e8 30             	sub    $0x30,%eax
  8006de:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  8006e1:	8b 45 10             	mov    0x10(%ebp),%eax
  8006e4:	8a 00                	mov    (%eax),%al
  8006e6:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  8006e9:	83 fb 2f             	cmp    $0x2f,%ebx
  8006ec:	7e 3e                	jle    80072c <vprintfmt+0xe9>
  8006ee:	83 fb 39             	cmp    $0x39,%ebx
  8006f1:	7f 39                	jg     80072c <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8006f3:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  8006f6:	eb d5                	jmp    8006cd <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  8006f8:	8b 45 14             	mov    0x14(%ebp),%eax
  8006fb:	83 c0 04             	add    $0x4,%eax
  8006fe:	89 45 14             	mov    %eax,0x14(%ebp)
  800701:	8b 45 14             	mov    0x14(%ebp),%eax
  800704:	83 e8 04             	sub    $0x4,%eax
  800707:	8b 00                	mov    (%eax),%eax
  800709:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  80070c:	eb 1f                	jmp    80072d <vprintfmt+0xea>

		case '.':
			if (width < 0)
  80070e:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800712:	79 83                	jns    800697 <vprintfmt+0x54>
				width = 0;
  800714:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  80071b:	e9 77 ff ff ff       	jmp    800697 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800720:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800727:	e9 6b ff ff ff       	jmp    800697 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  80072c:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  80072d:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800731:	0f 89 60 ff ff ff    	jns    800697 <vprintfmt+0x54>
				width = precision, precision = -1;
  800737:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80073a:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  80073d:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800744:	e9 4e ff ff ff       	jmp    800697 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800749:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  80074c:	e9 46 ff ff ff       	jmp    800697 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800751:	8b 45 14             	mov    0x14(%ebp),%eax
  800754:	83 c0 04             	add    $0x4,%eax
  800757:	89 45 14             	mov    %eax,0x14(%ebp)
  80075a:	8b 45 14             	mov    0x14(%ebp),%eax
  80075d:	83 e8 04             	sub    $0x4,%eax
  800760:	8b 00                	mov    (%eax),%eax
  800762:	83 ec 08             	sub    $0x8,%esp
  800765:	ff 75 0c             	pushl  0xc(%ebp)
  800768:	50                   	push   %eax
  800769:	8b 45 08             	mov    0x8(%ebp),%eax
  80076c:	ff d0                	call   *%eax
  80076e:	83 c4 10             	add    $0x10,%esp
			break;
  800771:	e9 9b 02 00 00       	jmp    800a11 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800776:	8b 45 14             	mov    0x14(%ebp),%eax
  800779:	83 c0 04             	add    $0x4,%eax
  80077c:	89 45 14             	mov    %eax,0x14(%ebp)
  80077f:	8b 45 14             	mov    0x14(%ebp),%eax
  800782:	83 e8 04             	sub    $0x4,%eax
  800785:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800787:	85 db                	test   %ebx,%ebx
  800789:	79 02                	jns    80078d <vprintfmt+0x14a>
				err = -err;
  80078b:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  80078d:	83 fb 64             	cmp    $0x64,%ebx
  800790:	7f 0b                	jg     80079d <vprintfmt+0x15a>
  800792:	8b 34 9d a0 1f 80 00 	mov    0x801fa0(,%ebx,4),%esi
  800799:	85 f6                	test   %esi,%esi
  80079b:	75 19                	jne    8007b6 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  80079d:	53                   	push   %ebx
  80079e:	68 45 21 80 00       	push   $0x802145
  8007a3:	ff 75 0c             	pushl  0xc(%ebp)
  8007a6:	ff 75 08             	pushl  0x8(%ebp)
  8007a9:	e8 70 02 00 00       	call   800a1e <printfmt>
  8007ae:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  8007b1:	e9 5b 02 00 00       	jmp    800a11 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  8007b6:	56                   	push   %esi
  8007b7:	68 4e 21 80 00       	push   $0x80214e
  8007bc:	ff 75 0c             	pushl  0xc(%ebp)
  8007bf:	ff 75 08             	pushl  0x8(%ebp)
  8007c2:	e8 57 02 00 00       	call   800a1e <printfmt>
  8007c7:	83 c4 10             	add    $0x10,%esp
			break;
  8007ca:	e9 42 02 00 00       	jmp    800a11 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  8007cf:	8b 45 14             	mov    0x14(%ebp),%eax
  8007d2:	83 c0 04             	add    $0x4,%eax
  8007d5:	89 45 14             	mov    %eax,0x14(%ebp)
  8007d8:	8b 45 14             	mov    0x14(%ebp),%eax
  8007db:	83 e8 04             	sub    $0x4,%eax
  8007de:	8b 30                	mov    (%eax),%esi
  8007e0:	85 f6                	test   %esi,%esi
  8007e2:	75 05                	jne    8007e9 <vprintfmt+0x1a6>
				p = "(null)";
  8007e4:	be 51 21 80 00       	mov    $0x802151,%esi
			if (width > 0 && padc != '-')
  8007e9:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8007ed:	7e 6d                	jle    80085c <vprintfmt+0x219>
  8007ef:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  8007f3:	74 67                	je     80085c <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  8007f5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8007f8:	83 ec 08             	sub    $0x8,%esp
  8007fb:	50                   	push   %eax
  8007fc:	56                   	push   %esi
  8007fd:	e8 1e 03 00 00       	call   800b20 <strnlen>
  800802:	83 c4 10             	add    $0x10,%esp
  800805:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800808:	eb 16                	jmp    800820 <vprintfmt+0x1dd>
					putch(padc, putdat);
  80080a:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  80080e:	83 ec 08             	sub    $0x8,%esp
  800811:	ff 75 0c             	pushl  0xc(%ebp)
  800814:	50                   	push   %eax
  800815:	8b 45 08             	mov    0x8(%ebp),%eax
  800818:	ff d0                	call   *%eax
  80081a:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  80081d:	ff 4d e4             	decl   -0x1c(%ebp)
  800820:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800824:	7f e4                	jg     80080a <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800826:	eb 34                	jmp    80085c <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800828:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  80082c:	74 1c                	je     80084a <vprintfmt+0x207>
  80082e:	83 fb 1f             	cmp    $0x1f,%ebx
  800831:	7e 05                	jle    800838 <vprintfmt+0x1f5>
  800833:	83 fb 7e             	cmp    $0x7e,%ebx
  800836:	7e 12                	jle    80084a <vprintfmt+0x207>
					putch('?', putdat);
  800838:	83 ec 08             	sub    $0x8,%esp
  80083b:	ff 75 0c             	pushl  0xc(%ebp)
  80083e:	6a 3f                	push   $0x3f
  800840:	8b 45 08             	mov    0x8(%ebp),%eax
  800843:	ff d0                	call   *%eax
  800845:	83 c4 10             	add    $0x10,%esp
  800848:	eb 0f                	jmp    800859 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  80084a:	83 ec 08             	sub    $0x8,%esp
  80084d:	ff 75 0c             	pushl  0xc(%ebp)
  800850:	53                   	push   %ebx
  800851:	8b 45 08             	mov    0x8(%ebp),%eax
  800854:	ff d0                	call   *%eax
  800856:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800859:	ff 4d e4             	decl   -0x1c(%ebp)
  80085c:	89 f0                	mov    %esi,%eax
  80085e:	8d 70 01             	lea    0x1(%eax),%esi
  800861:	8a 00                	mov    (%eax),%al
  800863:	0f be d8             	movsbl %al,%ebx
  800866:	85 db                	test   %ebx,%ebx
  800868:	74 24                	je     80088e <vprintfmt+0x24b>
  80086a:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80086e:	78 b8                	js     800828 <vprintfmt+0x1e5>
  800870:	ff 4d e0             	decl   -0x20(%ebp)
  800873:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800877:	79 af                	jns    800828 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800879:	eb 13                	jmp    80088e <vprintfmt+0x24b>
				putch(' ', putdat);
  80087b:	83 ec 08             	sub    $0x8,%esp
  80087e:	ff 75 0c             	pushl  0xc(%ebp)
  800881:	6a 20                	push   $0x20
  800883:	8b 45 08             	mov    0x8(%ebp),%eax
  800886:	ff d0                	call   *%eax
  800888:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  80088b:	ff 4d e4             	decl   -0x1c(%ebp)
  80088e:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800892:	7f e7                	jg     80087b <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800894:	e9 78 01 00 00       	jmp    800a11 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800899:	83 ec 08             	sub    $0x8,%esp
  80089c:	ff 75 e8             	pushl  -0x18(%ebp)
  80089f:	8d 45 14             	lea    0x14(%ebp),%eax
  8008a2:	50                   	push   %eax
  8008a3:	e8 3c fd ff ff       	call   8005e4 <getint>
  8008a8:	83 c4 10             	add    $0x10,%esp
  8008ab:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8008ae:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  8008b1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8008b4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8008b7:	85 d2                	test   %edx,%edx
  8008b9:	79 23                	jns    8008de <vprintfmt+0x29b>
				putch('-', putdat);
  8008bb:	83 ec 08             	sub    $0x8,%esp
  8008be:	ff 75 0c             	pushl  0xc(%ebp)
  8008c1:	6a 2d                	push   $0x2d
  8008c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8008c6:	ff d0                	call   *%eax
  8008c8:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  8008cb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8008ce:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8008d1:	f7 d8                	neg    %eax
  8008d3:	83 d2 00             	adc    $0x0,%edx
  8008d6:	f7 da                	neg    %edx
  8008d8:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8008db:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  8008de:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8008e5:	e9 bc 00 00 00       	jmp    8009a6 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  8008ea:	83 ec 08             	sub    $0x8,%esp
  8008ed:	ff 75 e8             	pushl  -0x18(%ebp)
  8008f0:	8d 45 14             	lea    0x14(%ebp),%eax
  8008f3:	50                   	push   %eax
  8008f4:	e8 84 fc ff ff       	call   80057d <getuint>
  8008f9:	83 c4 10             	add    $0x10,%esp
  8008fc:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8008ff:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800902:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800909:	e9 98 00 00 00       	jmp    8009a6 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  80090e:	83 ec 08             	sub    $0x8,%esp
  800911:	ff 75 0c             	pushl  0xc(%ebp)
  800914:	6a 58                	push   $0x58
  800916:	8b 45 08             	mov    0x8(%ebp),%eax
  800919:	ff d0                	call   *%eax
  80091b:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  80091e:	83 ec 08             	sub    $0x8,%esp
  800921:	ff 75 0c             	pushl  0xc(%ebp)
  800924:	6a 58                	push   $0x58
  800926:	8b 45 08             	mov    0x8(%ebp),%eax
  800929:	ff d0                	call   *%eax
  80092b:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  80092e:	83 ec 08             	sub    $0x8,%esp
  800931:	ff 75 0c             	pushl  0xc(%ebp)
  800934:	6a 58                	push   $0x58
  800936:	8b 45 08             	mov    0x8(%ebp),%eax
  800939:	ff d0                	call   *%eax
  80093b:	83 c4 10             	add    $0x10,%esp
			break;
  80093e:	e9 ce 00 00 00       	jmp    800a11 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  800943:	83 ec 08             	sub    $0x8,%esp
  800946:	ff 75 0c             	pushl  0xc(%ebp)
  800949:	6a 30                	push   $0x30
  80094b:	8b 45 08             	mov    0x8(%ebp),%eax
  80094e:	ff d0                	call   *%eax
  800950:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  800953:	83 ec 08             	sub    $0x8,%esp
  800956:	ff 75 0c             	pushl  0xc(%ebp)
  800959:	6a 78                	push   $0x78
  80095b:	8b 45 08             	mov    0x8(%ebp),%eax
  80095e:	ff d0                	call   *%eax
  800960:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  800963:	8b 45 14             	mov    0x14(%ebp),%eax
  800966:	83 c0 04             	add    $0x4,%eax
  800969:	89 45 14             	mov    %eax,0x14(%ebp)
  80096c:	8b 45 14             	mov    0x14(%ebp),%eax
  80096f:	83 e8 04             	sub    $0x4,%eax
  800972:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800974:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800977:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  80097e:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800985:	eb 1f                	jmp    8009a6 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800987:	83 ec 08             	sub    $0x8,%esp
  80098a:	ff 75 e8             	pushl  -0x18(%ebp)
  80098d:	8d 45 14             	lea    0x14(%ebp),%eax
  800990:	50                   	push   %eax
  800991:	e8 e7 fb ff ff       	call   80057d <getuint>
  800996:	83 c4 10             	add    $0x10,%esp
  800999:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80099c:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  80099f:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  8009a6:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  8009aa:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8009ad:	83 ec 04             	sub    $0x4,%esp
  8009b0:	52                   	push   %edx
  8009b1:	ff 75 e4             	pushl  -0x1c(%ebp)
  8009b4:	50                   	push   %eax
  8009b5:	ff 75 f4             	pushl  -0xc(%ebp)
  8009b8:	ff 75 f0             	pushl  -0x10(%ebp)
  8009bb:	ff 75 0c             	pushl  0xc(%ebp)
  8009be:	ff 75 08             	pushl  0x8(%ebp)
  8009c1:	e8 00 fb ff ff       	call   8004c6 <printnum>
  8009c6:	83 c4 20             	add    $0x20,%esp
			break;
  8009c9:	eb 46                	jmp    800a11 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  8009cb:	83 ec 08             	sub    $0x8,%esp
  8009ce:	ff 75 0c             	pushl  0xc(%ebp)
  8009d1:	53                   	push   %ebx
  8009d2:	8b 45 08             	mov    0x8(%ebp),%eax
  8009d5:	ff d0                	call   *%eax
  8009d7:	83 c4 10             	add    $0x10,%esp
			break;
  8009da:	eb 35                	jmp    800a11 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  8009dc:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  8009e3:	eb 2c                	jmp    800a11 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  8009e5:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  8009ec:	eb 23                	jmp    800a11 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  8009ee:	83 ec 08             	sub    $0x8,%esp
  8009f1:	ff 75 0c             	pushl  0xc(%ebp)
  8009f4:	6a 25                	push   $0x25
  8009f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8009f9:	ff d0                	call   *%eax
  8009fb:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  8009fe:	ff 4d 10             	decl   0x10(%ebp)
  800a01:	eb 03                	jmp    800a06 <vprintfmt+0x3c3>
  800a03:	ff 4d 10             	decl   0x10(%ebp)
  800a06:	8b 45 10             	mov    0x10(%ebp),%eax
  800a09:	48                   	dec    %eax
  800a0a:	8a 00                	mov    (%eax),%al
  800a0c:	3c 25                	cmp    $0x25,%al
  800a0e:	75 f3                	jne    800a03 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800a10:	90                   	nop
		}
	}
  800a11:	e9 35 fc ff ff       	jmp    80064b <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800a16:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800a17:	8d 65 f8             	lea    -0x8(%ebp),%esp
  800a1a:	5b                   	pop    %ebx
  800a1b:	5e                   	pop    %esi
  800a1c:	5d                   	pop    %ebp
  800a1d:	c3                   	ret    

00800a1e <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  800a1e:	55                   	push   %ebp
  800a1f:	89 e5                	mov    %esp,%ebp
  800a21:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800a24:	8d 45 10             	lea    0x10(%ebp),%eax
  800a27:	83 c0 04             	add    $0x4,%eax
  800a2a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  800a2d:	8b 45 10             	mov    0x10(%ebp),%eax
  800a30:	ff 75 f4             	pushl  -0xc(%ebp)
  800a33:	50                   	push   %eax
  800a34:	ff 75 0c             	pushl  0xc(%ebp)
  800a37:	ff 75 08             	pushl  0x8(%ebp)
  800a3a:	e8 04 fc ff ff       	call   800643 <vprintfmt>
  800a3f:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  800a42:	90                   	nop
  800a43:	c9                   	leave  
  800a44:	c3                   	ret    

00800a45 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  800a45:	55                   	push   %ebp
  800a46:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  800a48:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a4b:	8b 40 08             	mov    0x8(%eax),%eax
  800a4e:	8d 50 01             	lea    0x1(%eax),%edx
  800a51:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a54:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  800a57:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a5a:	8b 10                	mov    (%eax),%edx
  800a5c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a5f:	8b 40 04             	mov    0x4(%eax),%eax
  800a62:	39 c2                	cmp    %eax,%edx
  800a64:	73 12                	jae    800a78 <sprintputch+0x33>
		*b->buf++ = ch;
  800a66:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a69:	8b 00                	mov    (%eax),%eax
  800a6b:	8d 48 01             	lea    0x1(%eax),%ecx
  800a6e:	8b 55 0c             	mov    0xc(%ebp),%edx
  800a71:	89 0a                	mov    %ecx,(%edx)
  800a73:	8b 55 08             	mov    0x8(%ebp),%edx
  800a76:	88 10                	mov    %dl,(%eax)
}
  800a78:	90                   	nop
  800a79:	5d                   	pop    %ebp
  800a7a:	c3                   	ret    

00800a7b <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800a7b:	55                   	push   %ebp
  800a7c:	89 e5                	mov    %esp,%ebp
  800a7e:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800a81:	8b 45 08             	mov    0x8(%ebp),%eax
  800a84:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800a87:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a8a:	8d 50 ff             	lea    -0x1(%eax),%edx
  800a8d:	8b 45 08             	mov    0x8(%ebp),%eax
  800a90:	01 d0                	add    %edx,%eax
  800a92:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a95:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800a9c:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800aa0:	74 06                	je     800aa8 <vsnprintf+0x2d>
  800aa2:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800aa6:	7f 07                	jg     800aaf <vsnprintf+0x34>
		return -E_INVAL;
  800aa8:	b8 03 00 00 00       	mov    $0x3,%eax
  800aad:	eb 20                	jmp    800acf <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800aaf:	ff 75 14             	pushl  0x14(%ebp)
  800ab2:	ff 75 10             	pushl  0x10(%ebp)
  800ab5:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800ab8:	50                   	push   %eax
  800ab9:	68 45 0a 80 00       	push   $0x800a45
  800abe:	e8 80 fb ff ff       	call   800643 <vprintfmt>
  800ac3:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800ac6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800ac9:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800acc:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800acf:	c9                   	leave  
  800ad0:	c3                   	ret    

00800ad1 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800ad1:	55                   	push   %ebp
  800ad2:	89 e5                	mov    %esp,%ebp
  800ad4:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800ad7:	8d 45 10             	lea    0x10(%ebp),%eax
  800ada:	83 c0 04             	add    $0x4,%eax
  800add:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800ae0:	8b 45 10             	mov    0x10(%ebp),%eax
  800ae3:	ff 75 f4             	pushl  -0xc(%ebp)
  800ae6:	50                   	push   %eax
  800ae7:	ff 75 0c             	pushl  0xc(%ebp)
  800aea:	ff 75 08             	pushl  0x8(%ebp)
  800aed:	e8 89 ff ff ff       	call   800a7b <vsnprintf>
  800af2:	83 c4 10             	add    $0x10,%esp
  800af5:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800af8:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800afb:	c9                   	leave  
  800afc:	c3                   	ret    

00800afd <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800afd:	55                   	push   %ebp
  800afe:	89 e5                	mov    %esp,%ebp
  800b00:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800b03:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800b0a:	eb 06                	jmp    800b12 <strlen+0x15>
		n++;
  800b0c:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800b0f:	ff 45 08             	incl   0x8(%ebp)
  800b12:	8b 45 08             	mov    0x8(%ebp),%eax
  800b15:	8a 00                	mov    (%eax),%al
  800b17:	84 c0                	test   %al,%al
  800b19:	75 f1                	jne    800b0c <strlen+0xf>
		n++;
	return n;
  800b1b:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800b1e:	c9                   	leave  
  800b1f:	c3                   	ret    

00800b20 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800b20:	55                   	push   %ebp
  800b21:	89 e5                	mov    %esp,%ebp
  800b23:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800b26:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800b2d:	eb 09                	jmp    800b38 <strnlen+0x18>
		n++;
  800b2f:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800b32:	ff 45 08             	incl   0x8(%ebp)
  800b35:	ff 4d 0c             	decl   0xc(%ebp)
  800b38:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800b3c:	74 09                	je     800b47 <strnlen+0x27>
  800b3e:	8b 45 08             	mov    0x8(%ebp),%eax
  800b41:	8a 00                	mov    (%eax),%al
  800b43:	84 c0                	test   %al,%al
  800b45:	75 e8                	jne    800b2f <strnlen+0xf>
		n++;
	return n;
  800b47:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800b4a:	c9                   	leave  
  800b4b:	c3                   	ret    

00800b4c <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800b4c:	55                   	push   %ebp
  800b4d:	89 e5                	mov    %esp,%ebp
  800b4f:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800b52:	8b 45 08             	mov    0x8(%ebp),%eax
  800b55:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800b58:	90                   	nop
  800b59:	8b 45 08             	mov    0x8(%ebp),%eax
  800b5c:	8d 50 01             	lea    0x1(%eax),%edx
  800b5f:	89 55 08             	mov    %edx,0x8(%ebp)
  800b62:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b65:	8d 4a 01             	lea    0x1(%edx),%ecx
  800b68:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800b6b:	8a 12                	mov    (%edx),%dl
  800b6d:	88 10                	mov    %dl,(%eax)
  800b6f:	8a 00                	mov    (%eax),%al
  800b71:	84 c0                	test   %al,%al
  800b73:	75 e4                	jne    800b59 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800b75:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800b78:	c9                   	leave  
  800b79:	c3                   	ret    

00800b7a <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800b7a:	55                   	push   %ebp
  800b7b:	89 e5                	mov    %esp,%ebp
  800b7d:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800b80:	8b 45 08             	mov    0x8(%ebp),%eax
  800b83:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800b86:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800b8d:	eb 1f                	jmp    800bae <strncpy+0x34>
		*dst++ = *src;
  800b8f:	8b 45 08             	mov    0x8(%ebp),%eax
  800b92:	8d 50 01             	lea    0x1(%eax),%edx
  800b95:	89 55 08             	mov    %edx,0x8(%ebp)
  800b98:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b9b:	8a 12                	mov    (%edx),%dl
  800b9d:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800b9f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ba2:	8a 00                	mov    (%eax),%al
  800ba4:	84 c0                	test   %al,%al
  800ba6:	74 03                	je     800bab <strncpy+0x31>
			src++;
  800ba8:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800bab:	ff 45 fc             	incl   -0x4(%ebp)
  800bae:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800bb1:	3b 45 10             	cmp    0x10(%ebp),%eax
  800bb4:	72 d9                	jb     800b8f <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800bb6:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800bb9:	c9                   	leave  
  800bba:	c3                   	ret    

00800bbb <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800bbb:	55                   	push   %ebp
  800bbc:	89 e5                	mov    %esp,%ebp
  800bbe:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800bc1:	8b 45 08             	mov    0x8(%ebp),%eax
  800bc4:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800bc7:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800bcb:	74 30                	je     800bfd <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800bcd:	eb 16                	jmp    800be5 <strlcpy+0x2a>
			*dst++ = *src++;
  800bcf:	8b 45 08             	mov    0x8(%ebp),%eax
  800bd2:	8d 50 01             	lea    0x1(%eax),%edx
  800bd5:	89 55 08             	mov    %edx,0x8(%ebp)
  800bd8:	8b 55 0c             	mov    0xc(%ebp),%edx
  800bdb:	8d 4a 01             	lea    0x1(%edx),%ecx
  800bde:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800be1:	8a 12                	mov    (%edx),%dl
  800be3:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800be5:	ff 4d 10             	decl   0x10(%ebp)
  800be8:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800bec:	74 09                	je     800bf7 <strlcpy+0x3c>
  800bee:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bf1:	8a 00                	mov    (%eax),%al
  800bf3:	84 c0                	test   %al,%al
  800bf5:	75 d8                	jne    800bcf <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800bf7:	8b 45 08             	mov    0x8(%ebp),%eax
  800bfa:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800bfd:	8b 55 08             	mov    0x8(%ebp),%edx
  800c00:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800c03:	29 c2                	sub    %eax,%edx
  800c05:	89 d0                	mov    %edx,%eax
}
  800c07:	c9                   	leave  
  800c08:	c3                   	ret    

00800c09 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800c09:	55                   	push   %ebp
  800c0a:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800c0c:	eb 06                	jmp    800c14 <strcmp+0xb>
		p++, q++;
  800c0e:	ff 45 08             	incl   0x8(%ebp)
  800c11:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800c14:	8b 45 08             	mov    0x8(%ebp),%eax
  800c17:	8a 00                	mov    (%eax),%al
  800c19:	84 c0                	test   %al,%al
  800c1b:	74 0e                	je     800c2b <strcmp+0x22>
  800c1d:	8b 45 08             	mov    0x8(%ebp),%eax
  800c20:	8a 10                	mov    (%eax),%dl
  800c22:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c25:	8a 00                	mov    (%eax),%al
  800c27:	38 c2                	cmp    %al,%dl
  800c29:	74 e3                	je     800c0e <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800c2b:	8b 45 08             	mov    0x8(%ebp),%eax
  800c2e:	8a 00                	mov    (%eax),%al
  800c30:	0f b6 d0             	movzbl %al,%edx
  800c33:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c36:	8a 00                	mov    (%eax),%al
  800c38:	0f b6 c0             	movzbl %al,%eax
  800c3b:	29 c2                	sub    %eax,%edx
  800c3d:	89 d0                	mov    %edx,%eax
}
  800c3f:	5d                   	pop    %ebp
  800c40:	c3                   	ret    

00800c41 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800c41:	55                   	push   %ebp
  800c42:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800c44:	eb 09                	jmp    800c4f <strncmp+0xe>
		n--, p++, q++;
  800c46:	ff 4d 10             	decl   0x10(%ebp)
  800c49:	ff 45 08             	incl   0x8(%ebp)
  800c4c:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800c4f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800c53:	74 17                	je     800c6c <strncmp+0x2b>
  800c55:	8b 45 08             	mov    0x8(%ebp),%eax
  800c58:	8a 00                	mov    (%eax),%al
  800c5a:	84 c0                	test   %al,%al
  800c5c:	74 0e                	je     800c6c <strncmp+0x2b>
  800c5e:	8b 45 08             	mov    0x8(%ebp),%eax
  800c61:	8a 10                	mov    (%eax),%dl
  800c63:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c66:	8a 00                	mov    (%eax),%al
  800c68:	38 c2                	cmp    %al,%dl
  800c6a:	74 da                	je     800c46 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800c6c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800c70:	75 07                	jne    800c79 <strncmp+0x38>
		return 0;
  800c72:	b8 00 00 00 00       	mov    $0x0,%eax
  800c77:	eb 14                	jmp    800c8d <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800c79:	8b 45 08             	mov    0x8(%ebp),%eax
  800c7c:	8a 00                	mov    (%eax),%al
  800c7e:	0f b6 d0             	movzbl %al,%edx
  800c81:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c84:	8a 00                	mov    (%eax),%al
  800c86:	0f b6 c0             	movzbl %al,%eax
  800c89:	29 c2                	sub    %eax,%edx
  800c8b:	89 d0                	mov    %edx,%eax
}
  800c8d:	5d                   	pop    %ebp
  800c8e:	c3                   	ret    

00800c8f <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800c8f:	55                   	push   %ebp
  800c90:	89 e5                	mov    %esp,%ebp
  800c92:	83 ec 04             	sub    $0x4,%esp
  800c95:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c98:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800c9b:	eb 12                	jmp    800caf <strchr+0x20>
		if (*s == c)
  800c9d:	8b 45 08             	mov    0x8(%ebp),%eax
  800ca0:	8a 00                	mov    (%eax),%al
  800ca2:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800ca5:	75 05                	jne    800cac <strchr+0x1d>
			return (char *) s;
  800ca7:	8b 45 08             	mov    0x8(%ebp),%eax
  800caa:	eb 11                	jmp    800cbd <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800cac:	ff 45 08             	incl   0x8(%ebp)
  800caf:	8b 45 08             	mov    0x8(%ebp),%eax
  800cb2:	8a 00                	mov    (%eax),%al
  800cb4:	84 c0                	test   %al,%al
  800cb6:	75 e5                	jne    800c9d <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800cb8:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800cbd:	c9                   	leave  
  800cbe:	c3                   	ret    

00800cbf <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800cbf:	55                   	push   %ebp
  800cc0:	89 e5                	mov    %esp,%ebp
  800cc2:	83 ec 04             	sub    $0x4,%esp
  800cc5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cc8:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800ccb:	eb 0d                	jmp    800cda <strfind+0x1b>
		if (*s == c)
  800ccd:	8b 45 08             	mov    0x8(%ebp),%eax
  800cd0:	8a 00                	mov    (%eax),%al
  800cd2:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800cd5:	74 0e                	je     800ce5 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800cd7:	ff 45 08             	incl   0x8(%ebp)
  800cda:	8b 45 08             	mov    0x8(%ebp),%eax
  800cdd:	8a 00                	mov    (%eax),%al
  800cdf:	84 c0                	test   %al,%al
  800ce1:	75 ea                	jne    800ccd <strfind+0xe>
  800ce3:	eb 01                	jmp    800ce6 <strfind+0x27>
		if (*s == c)
			break;
  800ce5:	90                   	nop
	return (char *) s;
  800ce6:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800ce9:	c9                   	leave  
  800cea:	c3                   	ret    

00800ceb <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800ceb:	55                   	push   %ebp
  800cec:	89 e5                	mov    %esp,%ebp
  800cee:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800cf1:	8b 45 08             	mov    0x8(%ebp),%eax
  800cf4:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800cf7:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800cfb:	76 63                	jbe    800d60 <memset+0x75>
		uint64 data_block = c;
  800cfd:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d00:	99                   	cltd   
  800d01:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d04:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800d07:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d0a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d0d:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800d11:	c1 e0 08             	shl    $0x8,%eax
  800d14:	09 45 f0             	or     %eax,-0x10(%ebp)
  800d17:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800d1a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d1d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d20:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800d24:	c1 e0 10             	shl    $0x10,%eax
  800d27:	09 45 f0             	or     %eax,-0x10(%ebp)
  800d2a:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800d2d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d30:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d33:	89 c2                	mov    %eax,%edx
  800d35:	b8 00 00 00 00       	mov    $0x0,%eax
  800d3a:	09 45 f0             	or     %eax,-0x10(%ebp)
  800d3d:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800d40:	eb 18                	jmp    800d5a <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800d42:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800d45:	8d 41 08             	lea    0x8(%ecx),%eax
  800d48:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800d4b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d4e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d51:	89 01                	mov    %eax,(%ecx)
  800d53:	89 51 04             	mov    %edx,0x4(%ecx)
  800d56:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800d5a:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800d5e:	77 e2                	ja     800d42 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800d60:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800d64:	74 23                	je     800d89 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800d66:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d69:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800d6c:	eb 0e                	jmp    800d7c <memset+0x91>
			*p8++ = (uint8)c;
  800d6e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800d71:	8d 50 01             	lea    0x1(%eax),%edx
  800d74:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800d77:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d7a:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800d7c:	8b 45 10             	mov    0x10(%ebp),%eax
  800d7f:	8d 50 ff             	lea    -0x1(%eax),%edx
  800d82:	89 55 10             	mov    %edx,0x10(%ebp)
  800d85:	85 c0                	test   %eax,%eax
  800d87:	75 e5                	jne    800d6e <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800d89:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800d8c:	c9                   	leave  
  800d8d:	c3                   	ret    

00800d8e <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800d8e:	55                   	push   %ebp
  800d8f:	89 e5                	mov    %esp,%ebp
  800d91:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800d94:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d97:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800d9a:	8b 45 08             	mov    0x8(%ebp),%eax
  800d9d:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800da0:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800da4:	76 24                	jbe    800dca <memcpy+0x3c>
		while(n >= 8){
  800da6:	eb 1c                	jmp    800dc4 <memcpy+0x36>
			*d64 = *s64;
  800da8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800dab:	8b 50 04             	mov    0x4(%eax),%edx
  800dae:	8b 00                	mov    (%eax),%eax
  800db0:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  800db3:	89 01                	mov    %eax,(%ecx)
  800db5:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  800db8:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  800dbc:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  800dc0:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  800dc4:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800dc8:	77 de                	ja     800da8 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  800dca:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800dce:	74 31                	je     800e01 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  800dd0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800dd3:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  800dd6:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800dd9:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  800ddc:	eb 16                	jmp    800df4 <memcpy+0x66>
			*d8++ = *s8++;
  800dde:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800de1:	8d 50 01             	lea    0x1(%eax),%edx
  800de4:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800de7:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800dea:	8d 4a 01             	lea    0x1(%edx),%ecx
  800ded:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  800df0:	8a 12                	mov    (%edx),%dl
  800df2:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  800df4:	8b 45 10             	mov    0x10(%ebp),%eax
  800df7:	8d 50 ff             	lea    -0x1(%eax),%edx
  800dfa:	89 55 10             	mov    %edx,0x10(%ebp)
  800dfd:	85 c0                	test   %eax,%eax
  800dff:	75 dd                	jne    800dde <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  800e01:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800e04:	c9                   	leave  
  800e05:	c3                   	ret    

00800e06 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  800e06:	55                   	push   %ebp
  800e07:	89 e5                	mov    %esp,%ebp
  800e09:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  800e0c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e0f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  800e12:	8b 45 08             	mov    0x8(%ebp),%eax
  800e15:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  800e18:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e1b:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800e1e:	73 50                	jae    800e70 <memmove+0x6a>
  800e20:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800e23:	8b 45 10             	mov    0x10(%ebp),%eax
  800e26:	01 d0                	add    %edx,%eax
  800e28:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800e2b:	76 43                	jbe    800e70 <memmove+0x6a>
		s += n;
  800e2d:	8b 45 10             	mov    0x10(%ebp),%eax
  800e30:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  800e33:	8b 45 10             	mov    0x10(%ebp),%eax
  800e36:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  800e39:	eb 10                	jmp    800e4b <memmove+0x45>
			*--d = *--s;
  800e3b:	ff 4d f8             	decl   -0x8(%ebp)
  800e3e:	ff 4d fc             	decl   -0x4(%ebp)
  800e41:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e44:	8a 10                	mov    (%eax),%dl
  800e46:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e49:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  800e4b:	8b 45 10             	mov    0x10(%ebp),%eax
  800e4e:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e51:	89 55 10             	mov    %edx,0x10(%ebp)
  800e54:	85 c0                	test   %eax,%eax
  800e56:	75 e3                	jne    800e3b <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  800e58:	eb 23                	jmp    800e7d <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  800e5a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e5d:	8d 50 01             	lea    0x1(%eax),%edx
  800e60:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800e63:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800e66:	8d 4a 01             	lea    0x1(%edx),%ecx
  800e69:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  800e6c:	8a 12                	mov    (%edx),%dl
  800e6e:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  800e70:	8b 45 10             	mov    0x10(%ebp),%eax
  800e73:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e76:	89 55 10             	mov    %edx,0x10(%ebp)
  800e79:	85 c0                	test   %eax,%eax
  800e7b:	75 dd                	jne    800e5a <memmove+0x54>
			*d++ = *s++;

	return dst;
  800e7d:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800e80:	c9                   	leave  
  800e81:	c3                   	ret    

00800e82 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  800e82:	55                   	push   %ebp
  800e83:	89 e5                	mov    %esp,%ebp
  800e85:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  800e88:	8b 45 08             	mov    0x8(%ebp),%eax
  800e8b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  800e8e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e91:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  800e94:	eb 2a                	jmp    800ec0 <memcmp+0x3e>
		if (*s1 != *s2)
  800e96:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e99:	8a 10                	mov    (%eax),%dl
  800e9b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e9e:	8a 00                	mov    (%eax),%al
  800ea0:	38 c2                	cmp    %al,%dl
  800ea2:	74 16                	je     800eba <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  800ea4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800ea7:	8a 00                	mov    (%eax),%al
  800ea9:	0f b6 d0             	movzbl %al,%edx
  800eac:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800eaf:	8a 00                	mov    (%eax),%al
  800eb1:	0f b6 c0             	movzbl %al,%eax
  800eb4:	29 c2                	sub    %eax,%edx
  800eb6:	89 d0                	mov    %edx,%eax
  800eb8:	eb 18                	jmp    800ed2 <memcmp+0x50>
		s1++, s2++;
  800eba:	ff 45 fc             	incl   -0x4(%ebp)
  800ebd:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  800ec0:	8b 45 10             	mov    0x10(%ebp),%eax
  800ec3:	8d 50 ff             	lea    -0x1(%eax),%edx
  800ec6:	89 55 10             	mov    %edx,0x10(%ebp)
  800ec9:	85 c0                	test   %eax,%eax
  800ecb:	75 c9                	jne    800e96 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  800ecd:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800ed2:	c9                   	leave  
  800ed3:	c3                   	ret    

00800ed4 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  800ed4:	55                   	push   %ebp
  800ed5:	89 e5                	mov    %esp,%ebp
  800ed7:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  800eda:	8b 55 08             	mov    0x8(%ebp),%edx
  800edd:	8b 45 10             	mov    0x10(%ebp),%eax
  800ee0:	01 d0                	add    %edx,%eax
  800ee2:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  800ee5:	eb 15                	jmp    800efc <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  800ee7:	8b 45 08             	mov    0x8(%ebp),%eax
  800eea:	8a 00                	mov    (%eax),%al
  800eec:	0f b6 d0             	movzbl %al,%edx
  800eef:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ef2:	0f b6 c0             	movzbl %al,%eax
  800ef5:	39 c2                	cmp    %eax,%edx
  800ef7:	74 0d                	je     800f06 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  800ef9:	ff 45 08             	incl   0x8(%ebp)
  800efc:	8b 45 08             	mov    0x8(%ebp),%eax
  800eff:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  800f02:	72 e3                	jb     800ee7 <memfind+0x13>
  800f04:	eb 01                	jmp    800f07 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  800f06:	90                   	nop
	return (void *) s;
  800f07:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800f0a:	c9                   	leave  
  800f0b:	c3                   	ret    

00800f0c <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  800f0c:	55                   	push   %ebp
  800f0d:	89 e5                	mov    %esp,%ebp
  800f0f:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  800f12:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  800f19:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  800f20:	eb 03                	jmp    800f25 <strtol+0x19>
		s++;
  800f22:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  800f25:	8b 45 08             	mov    0x8(%ebp),%eax
  800f28:	8a 00                	mov    (%eax),%al
  800f2a:	3c 20                	cmp    $0x20,%al
  800f2c:	74 f4                	je     800f22 <strtol+0x16>
  800f2e:	8b 45 08             	mov    0x8(%ebp),%eax
  800f31:	8a 00                	mov    (%eax),%al
  800f33:	3c 09                	cmp    $0x9,%al
  800f35:	74 eb                	je     800f22 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  800f37:	8b 45 08             	mov    0x8(%ebp),%eax
  800f3a:	8a 00                	mov    (%eax),%al
  800f3c:	3c 2b                	cmp    $0x2b,%al
  800f3e:	75 05                	jne    800f45 <strtol+0x39>
		s++;
  800f40:	ff 45 08             	incl   0x8(%ebp)
  800f43:	eb 13                	jmp    800f58 <strtol+0x4c>
	else if (*s == '-')
  800f45:	8b 45 08             	mov    0x8(%ebp),%eax
  800f48:	8a 00                	mov    (%eax),%al
  800f4a:	3c 2d                	cmp    $0x2d,%al
  800f4c:	75 0a                	jne    800f58 <strtol+0x4c>
		s++, neg = 1;
  800f4e:	ff 45 08             	incl   0x8(%ebp)
  800f51:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  800f58:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f5c:	74 06                	je     800f64 <strtol+0x58>
  800f5e:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  800f62:	75 20                	jne    800f84 <strtol+0x78>
  800f64:	8b 45 08             	mov    0x8(%ebp),%eax
  800f67:	8a 00                	mov    (%eax),%al
  800f69:	3c 30                	cmp    $0x30,%al
  800f6b:	75 17                	jne    800f84 <strtol+0x78>
  800f6d:	8b 45 08             	mov    0x8(%ebp),%eax
  800f70:	40                   	inc    %eax
  800f71:	8a 00                	mov    (%eax),%al
  800f73:	3c 78                	cmp    $0x78,%al
  800f75:	75 0d                	jne    800f84 <strtol+0x78>
		s += 2, base = 16;
  800f77:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  800f7b:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  800f82:	eb 28                	jmp    800fac <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  800f84:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f88:	75 15                	jne    800f9f <strtol+0x93>
  800f8a:	8b 45 08             	mov    0x8(%ebp),%eax
  800f8d:	8a 00                	mov    (%eax),%al
  800f8f:	3c 30                	cmp    $0x30,%al
  800f91:	75 0c                	jne    800f9f <strtol+0x93>
		s++, base = 8;
  800f93:	ff 45 08             	incl   0x8(%ebp)
  800f96:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  800f9d:	eb 0d                	jmp    800fac <strtol+0xa0>
	else if (base == 0)
  800f9f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800fa3:	75 07                	jne    800fac <strtol+0xa0>
		base = 10;
  800fa5:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  800fac:	8b 45 08             	mov    0x8(%ebp),%eax
  800faf:	8a 00                	mov    (%eax),%al
  800fb1:	3c 2f                	cmp    $0x2f,%al
  800fb3:	7e 19                	jle    800fce <strtol+0xc2>
  800fb5:	8b 45 08             	mov    0x8(%ebp),%eax
  800fb8:	8a 00                	mov    (%eax),%al
  800fba:	3c 39                	cmp    $0x39,%al
  800fbc:	7f 10                	jg     800fce <strtol+0xc2>
			dig = *s - '0';
  800fbe:	8b 45 08             	mov    0x8(%ebp),%eax
  800fc1:	8a 00                	mov    (%eax),%al
  800fc3:	0f be c0             	movsbl %al,%eax
  800fc6:	83 e8 30             	sub    $0x30,%eax
  800fc9:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800fcc:	eb 42                	jmp    801010 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  800fce:	8b 45 08             	mov    0x8(%ebp),%eax
  800fd1:	8a 00                	mov    (%eax),%al
  800fd3:	3c 60                	cmp    $0x60,%al
  800fd5:	7e 19                	jle    800ff0 <strtol+0xe4>
  800fd7:	8b 45 08             	mov    0x8(%ebp),%eax
  800fda:	8a 00                	mov    (%eax),%al
  800fdc:	3c 7a                	cmp    $0x7a,%al
  800fde:	7f 10                	jg     800ff0 <strtol+0xe4>
			dig = *s - 'a' + 10;
  800fe0:	8b 45 08             	mov    0x8(%ebp),%eax
  800fe3:	8a 00                	mov    (%eax),%al
  800fe5:	0f be c0             	movsbl %al,%eax
  800fe8:	83 e8 57             	sub    $0x57,%eax
  800feb:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800fee:	eb 20                	jmp    801010 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  800ff0:	8b 45 08             	mov    0x8(%ebp),%eax
  800ff3:	8a 00                	mov    (%eax),%al
  800ff5:	3c 40                	cmp    $0x40,%al
  800ff7:	7e 39                	jle    801032 <strtol+0x126>
  800ff9:	8b 45 08             	mov    0x8(%ebp),%eax
  800ffc:	8a 00                	mov    (%eax),%al
  800ffe:	3c 5a                	cmp    $0x5a,%al
  801000:	7f 30                	jg     801032 <strtol+0x126>
			dig = *s - 'A' + 10;
  801002:	8b 45 08             	mov    0x8(%ebp),%eax
  801005:	8a 00                	mov    (%eax),%al
  801007:	0f be c0             	movsbl %al,%eax
  80100a:	83 e8 37             	sub    $0x37,%eax
  80100d:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801010:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801013:	3b 45 10             	cmp    0x10(%ebp),%eax
  801016:	7d 19                	jge    801031 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801018:	ff 45 08             	incl   0x8(%ebp)
  80101b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80101e:	0f af 45 10          	imul   0x10(%ebp),%eax
  801022:	89 c2                	mov    %eax,%edx
  801024:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801027:	01 d0                	add    %edx,%eax
  801029:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  80102c:	e9 7b ff ff ff       	jmp    800fac <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801031:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801032:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801036:	74 08                	je     801040 <strtol+0x134>
		*endptr = (char *) s;
  801038:	8b 45 0c             	mov    0xc(%ebp),%eax
  80103b:	8b 55 08             	mov    0x8(%ebp),%edx
  80103e:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801040:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801044:	74 07                	je     80104d <strtol+0x141>
  801046:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801049:	f7 d8                	neg    %eax
  80104b:	eb 03                	jmp    801050 <strtol+0x144>
  80104d:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801050:	c9                   	leave  
  801051:	c3                   	ret    

00801052 <ltostr>:

void
ltostr(long value, char *str)
{
  801052:	55                   	push   %ebp
  801053:	89 e5                	mov    %esp,%ebp
  801055:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801058:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  80105f:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801066:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80106a:	79 13                	jns    80107f <ltostr+0x2d>
	{
		neg = 1;
  80106c:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801073:	8b 45 0c             	mov    0xc(%ebp),%eax
  801076:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801079:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  80107c:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  80107f:	8b 45 08             	mov    0x8(%ebp),%eax
  801082:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801087:	99                   	cltd   
  801088:	f7 f9                	idiv   %ecx
  80108a:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  80108d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801090:	8d 50 01             	lea    0x1(%eax),%edx
  801093:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801096:	89 c2                	mov    %eax,%edx
  801098:	8b 45 0c             	mov    0xc(%ebp),%eax
  80109b:	01 d0                	add    %edx,%eax
  80109d:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8010a0:	83 c2 30             	add    $0x30,%edx
  8010a3:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8010a5:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8010a8:	b8 67 66 66 66       	mov    $0x66666667,%eax
  8010ad:	f7 e9                	imul   %ecx
  8010af:	c1 fa 02             	sar    $0x2,%edx
  8010b2:	89 c8                	mov    %ecx,%eax
  8010b4:	c1 f8 1f             	sar    $0x1f,%eax
  8010b7:	29 c2                	sub    %eax,%edx
  8010b9:	89 d0                	mov    %edx,%eax
  8010bb:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8010be:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8010c2:	75 bb                	jne    80107f <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  8010c4:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  8010cb:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8010ce:	48                   	dec    %eax
  8010cf:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  8010d2:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8010d6:	74 3d                	je     801115 <ltostr+0xc3>
		start = 1 ;
  8010d8:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8010df:	eb 34                	jmp    801115 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8010e1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010e4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010e7:	01 d0                	add    %edx,%eax
  8010e9:	8a 00                	mov    (%eax),%al
  8010eb:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8010ee:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010f1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010f4:	01 c2                	add    %eax,%edx
  8010f6:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8010f9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010fc:	01 c8                	add    %ecx,%eax
  8010fe:	8a 00                	mov    (%eax),%al
  801100:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801102:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801105:	8b 45 0c             	mov    0xc(%ebp),%eax
  801108:	01 c2                	add    %eax,%edx
  80110a:	8a 45 eb             	mov    -0x15(%ebp),%al
  80110d:	88 02                	mov    %al,(%edx)
		start++ ;
  80110f:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801112:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801115:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801118:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80111b:	7c c4                	jl     8010e1 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  80111d:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801120:	8b 45 0c             	mov    0xc(%ebp),%eax
  801123:	01 d0                	add    %edx,%eax
  801125:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801128:	90                   	nop
  801129:	c9                   	leave  
  80112a:	c3                   	ret    

0080112b <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  80112b:	55                   	push   %ebp
  80112c:	89 e5                	mov    %esp,%ebp
  80112e:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801131:	ff 75 08             	pushl  0x8(%ebp)
  801134:	e8 c4 f9 ff ff       	call   800afd <strlen>
  801139:	83 c4 04             	add    $0x4,%esp
  80113c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  80113f:	ff 75 0c             	pushl  0xc(%ebp)
  801142:	e8 b6 f9 ff ff       	call   800afd <strlen>
  801147:	83 c4 04             	add    $0x4,%esp
  80114a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  80114d:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801154:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80115b:	eb 17                	jmp    801174 <strcconcat+0x49>
		final[s] = str1[s] ;
  80115d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801160:	8b 45 10             	mov    0x10(%ebp),%eax
  801163:	01 c2                	add    %eax,%edx
  801165:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801168:	8b 45 08             	mov    0x8(%ebp),%eax
  80116b:	01 c8                	add    %ecx,%eax
  80116d:	8a 00                	mov    (%eax),%al
  80116f:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801171:	ff 45 fc             	incl   -0x4(%ebp)
  801174:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801177:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80117a:	7c e1                	jl     80115d <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  80117c:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801183:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  80118a:	eb 1f                	jmp    8011ab <strcconcat+0x80>
		final[s++] = str2[i] ;
  80118c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80118f:	8d 50 01             	lea    0x1(%eax),%edx
  801192:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801195:	89 c2                	mov    %eax,%edx
  801197:	8b 45 10             	mov    0x10(%ebp),%eax
  80119a:	01 c2                	add    %eax,%edx
  80119c:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80119f:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011a2:	01 c8                	add    %ecx,%eax
  8011a4:	8a 00                	mov    (%eax),%al
  8011a6:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  8011a8:	ff 45 f8             	incl   -0x8(%ebp)
  8011ab:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8011ae:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8011b1:	7c d9                	jl     80118c <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  8011b3:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8011b6:	8b 45 10             	mov    0x10(%ebp),%eax
  8011b9:	01 d0                	add    %edx,%eax
  8011bb:	c6 00 00             	movb   $0x0,(%eax)
}
  8011be:	90                   	nop
  8011bf:	c9                   	leave  
  8011c0:	c3                   	ret    

008011c1 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  8011c1:	55                   	push   %ebp
  8011c2:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  8011c4:	8b 45 14             	mov    0x14(%ebp),%eax
  8011c7:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  8011cd:	8b 45 14             	mov    0x14(%ebp),%eax
  8011d0:	8b 00                	mov    (%eax),%eax
  8011d2:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8011d9:	8b 45 10             	mov    0x10(%ebp),%eax
  8011dc:	01 d0                	add    %edx,%eax
  8011de:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8011e4:	eb 0c                	jmp    8011f2 <strsplit+0x31>
			*string++ = 0;
  8011e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8011e9:	8d 50 01             	lea    0x1(%eax),%edx
  8011ec:	89 55 08             	mov    %edx,0x8(%ebp)
  8011ef:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8011f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8011f5:	8a 00                	mov    (%eax),%al
  8011f7:	84 c0                	test   %al,%al
  8011f9:	74 18                	je     801213 <strsplit+0x52>
  8011fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8011fe:	8a 00                	mov    (%eax),%al
  801200:	0f be c0             	movsbl %al,%eax
  801203:	50                   	push   %eax
  801204:	ff 75 0c             	pushl  0xc(%ebp)
  801207:	e8 83 fa ff ff       	call   800c8f <strchr>
  80120c:	83 c4 08             	add    $0x8,%esp
  80120f:	85 c0                	test   %eax,%eax
  801211:	75 d3                	jne    8011e6 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801213:	8b 45 08             	mov    0x8(%ebp),%eax
  801216:	8a 00                	mov    (%eax),%al
  801218:	84 c0                	test   %al,%al
  80121a:	74 5a                	je     801276 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  80121c:	8b 45 14             	mov    0x14(%ebp),%eax
  80121f:	8b 00                	mov    (%eax),%eax
  801221:	83 f8 0f             	cmp    $0xf,%eax
  801224:	75 07                	jne    80122d <strsplit+0x6c>
		{
			return 0;
  801226:	b8 00 00 00 00       	mov    $0x0,%eax
  80122b:	eb 66                	jmp    801293 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  80122d:	8b 45 14             	mov    0x14(%ebp),%eax
  801230:	8b 00                	mov    (%eax),%eax
  801232:	8d 48 01             	lea    0x1(%eax),%ecx
  801235:	8b 55 14             	mov    0x14(%ebp),%edx
  801238:	89 0a                	mov    %ecx,(%edx)
  80123a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801241:	8b 45 10             	mov    0x10(%ebp),%eax
  801244:	01 c2                	add    %eax,%edx
  801246:	8b 45 08             	mov    0x8(%ebp),%eax
  801249:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  80124b:	eb 03                	jmp    801250 <strsplit+0x8f>
			string++;
  80124d:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801250:	8b 45 08             	mov    0x8(%ebp),%eax
  801253:	8a 00                	mov    (%eax),%al
  801255:	84 c0                	test   %al,%al
  801257:	74 8b                	je     8011e4 <strsplit+0x23>
  801259:	8b 45 08             	mov    0x8(%ebp),%eax
  80125c:	8a 00                	mov    (%eax),%al
  80125e:	0f be c0             	movsbl %al,%eax
  801261:	50                   	push   %eax
  801262:	ff 75 0c             	pushl  0xc(%ebp)
  801265:	e8 25 fa ff ff       	call   800c8f <strchr>
  80126a:	83 c4 08             	add    $0x8,%esp
  80126d:	85 c0                	test   %eax,%eax
  80126f:	74 dc                	je     80124d <strsplit+0x8c>
			string++;
	}
  801271:	e9 6e ff ff ff       	jmp    8011e4 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801276:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801277:	8b 45 14             	mov    0x14(%ebp),%eax
  80127a:	8b 00                	mov    (%eax),%eax
  80127c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801283:	8b 45 10             	mov    0x10(%ebp),%eax
  801286:	01 d0                	add    %edx,%eax
  801288:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  80128e:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801293:	c9                   	leave  
  801294:	c3                   	ret    

00801295 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801295:	55                   	push   %ebp
  801296:	89 e5                	mov    %esp,%ebp
  801298:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  80129b:	8b 45 08             	mov    0x8(%ebp),%eax
  80129e:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  8012a1:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8012a8:	eb 4a                	jmp    8012f4 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  8012aa:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8012ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8012b0:	01 c2                	add    %eax,%edx
  8012b2:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8012b5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012b8:	01 c8                	add    %ecx,%eax
  8012ba:	8a 00                	mov    (%eax),%al
  8012bc:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  8012be:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8012c1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012c4:	01 d0                	add    %edx,%eax
  8012c6:	8a 00                	mov    (%eax),%al
  8012c8:	3c 40                	cmp    $0x40,%al
  8012ca:	7e 25                	jle    8012f1 <str2lower+0x5c>
  8012cc:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8012cf:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012d2:	01 d0                	add    %edx,%eax
  8012d4:	8a 00                	mov    (%eax),%al
  8012d6:	3c 5a                	cmp    $0x5a,%al
  8012d8:	7f 17                	jg     8012f1 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8012da:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8012dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8012e0:	01 d0                	add    %edx,%eax
  8012e2:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8012e5:	8b 55 08             	mov    0x8(%ebp),%edx
  8012e8:	01 ca                	add    %ecx,%edx
  8012ea:	8a 12                	mov    (%edx),%dl
  8012ec:	83 c2 20             	add    $0x20,%edx
  8012ef:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8012f1:	ff 45 fc             	incl   -0x4(%ebp)
  8012f4:	ff 75 0c             	pushl  0xc(%ebp)
  8012f7:	e8 01 f8 ff ff       	call   800afd <strlen>
  8012fc:	83 c4 04             	add    $0x4,%esp
  8012ff:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801302:	7f a6                	jg     8012aa <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801304:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801307:	c9                   	leave  
  801308:	c3                   	ret    

00801309 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801309:	55                   	push   %ebp
  80130a:	89 e5                	mov    %esp,%ebp
  80130c:	57                   	push   %edi
  80130d:	56                   	push   %esi
  80130e:	53                   	push   %ebx
  80130f:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801312:	8b 45 08             	mov    0x8(%ebp),%eax
  801315:	8b 55 0c             	mov    0xc(%ebp),%edx
  801318:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80131b:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80131e:	8b 7d 18             	mov    0x18(%ebp),%edi
  801321:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801324:	cd 30                	int    $0x30
  801326:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801329:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80132c:	83 c4 10             	add    $0x10,%esp
  80132f:	5b                   	pop    %ebx
  801330:	5e                   	pop    %esi
  801331:	5f                   	pop    %edi
  801332:	5d                   	pop    %ebp
  801333:	c3                   	ret    

00801334 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801334:	55                   	push   %ebp
  801335:	89 e5                	mov    %esp,%ebp
  801337:	83 ec 04             	sub    $0x4,%esp
  80133a:	8b 45 10             	mov    0x10(%ebp),%eax
  80133d:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801340:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801343:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801347:	8b 45 08             	mov    0x8(%ebp),%eax
  80134a:	6a 00                	push   $0x0
  80134c:	51                   	push   %ecx
  80134d:	52                   	push   %edx
  80134e:	ff 75 0c             	pushl  0xc(%ebp)
  801351:	50                   	push   %eax
  801352:	6a 00                	push   $0x0
  801354:	e8 b0 ff ff ff       	call   801309 <syscall>
  801359:	83 c4 18             	add    $0x18,%esp
}
  80135c:	90                   	nop
  80135d:	c9                   	leave  
  80135e:	c3                   	ret    

0080135f <sys_cgetc>:

int
sys_cgetc(void)
{
  80135f:	55                   	push   %ebp
  801360:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801362:	6a 00                	push   $0x0
  801364:	6a 00                	push   $0x0
  801366:	6a 00                	push   $0x0
  801368:	6a 00                	push   $0x0
  80136a:	6a 00                	push   $0x0
  80136c:	6a 02                	push   $0x2
  80136e:	e8 96 ff ff ff       	call   801309 <syscall>
  801373:	83 c4 18             	add    $0x18,%esp
}
  801376:	c9                   	leave  
  801377:	c3                   	ret    

00801378 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801378:	55                   	push   %ebp
  801379:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  80137b:	6a 00                	push   $0x0
  80137d:	6a 00                	push   $0x0
  80137f:	6a 00                	push   $0x0
  801381:	6a 00                	push   $0x0
  801383:	6a 00                	push   $0x0
  801385:	6a 03                	push   $0x3
  801387:	e8 7d ff ff ff       	call   801309 <syscall>
  80138c:	83 c4 18             	add    $0x18,%esp
}
  80138f:	90                   	nop
  801390:	c9                   	leave  
  801391:	c3                   	ret    

00801392 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801392:	55                   	push   %ebp
  801393:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801395:	6a 00                	push   $0x0
  801397:	6a 00                	push   $0x0
  801399:	6a 00                	push   $0x0
  80139b:	6a 00                	push   $0x0
  80139d:	6a 00                	push   $0x0
  80139f:	6a 04                	push   $0x4
  8013a1:	e8 63 ff ff ff       	call   801309 <syscall>
  8013a6:	83 c4 18             	add    $0x18,%esp
}
  8013a9:	90                   	nop
  8013aa:	c9                   	leave  
  8013ab:	c3                   	ret    

008013ac <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8013ac:	55                   	push   %ebp
  8013ad:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8013af:	8b 55 0c             	mov    0xc(%ebp),%edx
  8013b2:	8b 45 08             	mov    0x8(%ebp),%eax
  8013b5:	6a 00                	push   $0x0
  8013b7:	6a 00                	push   $0x0
  8013b9:	6a 00                	push   $0x0
  8013bb:	52                   	push   %edx
  8013bc:	50                   	push   %eax
  8013bd:	6a 08                	push   $0x8
  8013bf:	e8 45 ff ff ff       	call   801309 <syscall>
  8013c4:	83 c4 18             	add    $0x18,%esp
}
  8013c7:	c9                   	leave  
  8013c8:	c3                   	ret    

008013c9 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8013c9:	55                   	push   %ebp
  8013ca:	89 e5                	mov    %esp,%ebp
  8013cc:	56                   	push   %esi
  8013cd:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8013ce:	8b 75 18             	mov    0x18(%ebp),%esi
  8013d1:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8013d4:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8013d7:	8b 55 0c             	mov    0xc(%ebp),%edx
  8013da:	8b 45 08             	mov    0x8(%ebp),%eax
  8013dd:	56                   	push   %esi
  8013de:	53                   	push   %ebx
  8013df:	51                   	push   %ecx
  8013e0:	52                   	push   %edx
  8013e1:	50                   	push   %eax
  8013e2:	6a 09                	push   $0x9
  8013e4:	e8 20 ff ff ff       	call   801309 <syscall>
  8013e9:	83 c4 18             	add    $0x18,%esp
}
  8013ec:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8013ef:	5b                   	pop    %ebx
  8013f0:	5e                   	pop    %esi
  8013f1:	5d                   	pop    %ebp
  8013f2:	c3                   	ret    

008013f3 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8013f3:	55                   	push   %ebp
  8013f4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8013f6:	6a 00                	push   $0x0
  8013f8:	6a 00                	push   $0x0
  8013fa:	6a 00                	push   $0x0
  8013fc:	6a 00                	push   $0x0
  8013fe:	ff 75 08             	pushl  0x8(%ebp)
  801401:	6a 0a                	push   $0xa
  801403:	e8 01 ff ff ff       	call   801309 <syscall>
  801408:	83 c4 18             	add    $0x18,%esp
}
  80140b:	c9                   	leave  
  80140c:	c3                   	ret    

0080140d <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  80140d:	55                   	push   %ebp
  80140e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801410:	6a 00                	push   $0x0
  801412:	6a 00                	push   $0x0
  801414:	6a 00                	push   $0x0
  801416:	ff 75 0c             	pushl  0xc(%ebp)
  801419:	ff 75 08             	pushl  0x8(%ebp)
  80141c:	6a 0b                	push   $0xb
  80141e:	e8 e6 fe ff ff       	call   801309 <syscall>
  801423:	83 c4 18             	add    $0x18,%esp
}
  801426:	c9                   	leave  
  801427:	c3                   	ret    

00801428 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801428:	55                   	push   %ebp
  801429:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  80142b:	6a 00                	push   $0x0
  80142d:	6a 00                	push   $0x0
  80142f:	6a 00                	push   $0x0
  801431:	6a 00                	push   $0x0
  801433:	6a 00                	push   $0x0
  801435:	6a 0c                	push   $0xc
  801437:	e8 cd fe ff ff       	call   801309 <syscall>
  80143c:	83 c4 18             	add    $0x18,%esp
}
  80143f:	c9                   	leave  
  801440:	c3                   	ret    

00801441 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801441:	55                   	push   %ebp
  801442:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801444:	6a 00                	push   $0x0
  801446:	6a 00                	push   $0x0
  801448:	6a 00                	push   $0x0
  80144a:	6a 00                	push   $0x0
  80144c:	6a 00                	push   $0x0
  80144e:	6a 0d                	push   $0xd
  801450:	e8 b4 fe ff ff       	call   801309 <syscall>
  801455:	83 c4 18             	add    $0x18,%esp
}
  801458:	c9                   	leave  
  801459:	c3                   	ret    

0080145a <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  80145a:	55                   	push   %ebp
  80145b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  80145d:	6a 00                	push   $0x0
  80145f:	6a 00                	push   $0x0
  801461:	6a 00                	push   $0x0
  801463:	6a 00                	push   $0x0
  801465:	6a 00                	push   $0x0
  801467:	6a 0e                	push   $0xe
  801469:	e8 9b fe ff ff       	call   801309 <syscall>
  80146e:	83 c4 18             	add    $0x18,%esp
}
  801471:	c9                   	leave  
  801472:	c3                   	ret    

00801473 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801473:	55                   	push   %ebp
  801474:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801476:	6a 00                	push   $0x0
  801478:	6a 00                	push   $0x0
  80147a:	6a 00                	push   $0x0
  80147c:	6a 00                	push   $0x0
  80147e:	6a 00                	push   $0x0
  801480:	6a 0f                	push   $0xf
  801482:	e8 82 fe ff ff       	call   801309 <syscall>
  801487:	83 c4 18             	add    $0x18,%esp
}
  80148a:	c9                   	leave  
  80148b:	c3                   	ret    

0080148c <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  80148c:	55                   	push   %ebp
  80148d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  80148f:	6a 00                	push   $0x0
  801491:	6a 00                	push   $0x0
  801493:	6a 00                	push   $0x0
  801495:	6a 00                	push   $0x0
  801497:	ff 75 08             	pushl  0x8(%ebp)
  80149a:	6a 10                	push   $0x10
  80149c:	e8 68 fe ff ff       	call   801309 <syscall>
  8014a1:	83 c4 18             	add    $0x18,%esp
}
  8014a4:	c9                   	leave  
  8014a5:	c3                   	ret    

008014a6 <sys_scarce_memory>:

void sys_scarce_memory()
{
  8014a6:	55                   	push   %ebp
  8014a7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8014a9:	6a 00                	push   $0x0
  8014ab:	6a 00                	push   $0x0
  8014ad:	6a 00                	push   $0x0
  8014af:	6a 00                	push   $0x0
  8014b1:	6a 00                	push   $0x0
  8014b3:	6a 11                	push   $0x11
  8014b5:	e8 4f fe ff ff       	call   801309 <syscall>
  8014ba:	83 c4 18             	add    $0x18,%esp
}
  8014bd:	90                   	nop
  8014be:	c9                   	leave  
  8014bf:	c3                   	ret    

008014c0 <sys_cputc>:

void
sys_cputc(const char c)
{
  8014c0:	55                   	push   %ebp
  8014c1:	89 e5                	mov    %esp,%ebp
  8014c3:	83 ec 04             	sub    $0x4,%esp
  8014c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8014c9:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8014cc:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8014d0:	6a 00                	push   $0x0
  8014d2:	6a 00                	push   $0x0
  8014d4:	6a 00                	push   $0x0
  8014d6:	6a 00                	push   $0x0
  8014d8:	50                   	push   %eax
  8014d9:	6a 01                	push   $0x1
  8014db:	e8 29 fe ff ff       	call   801309 <syscall>
  8014e0:	83 c4 18             	add    $0x18,%esp
}
  8014e3:	90                   	nop
  8014e4:	c9                   	leave  
  8014e5:	c3                   	ret    

008014e6 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8014e6:	55                   	push   %ebp
  8014e7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8014e9:	6a 00                	push   $0x0
  8014eb:	6a 00                	push   $0x0
  8014ed:	6a 00                	push   $0x0
  8014ef:	6a 00                	push   $0x0
  8014f1:	6a 00                	push   $0x0
  8014f3:	6a 14                	push   $0x14
  8014f5:	e8 0f fe ff ff       	call   801309 <syscall>
  8014fa:	83 c4 18             	add    $0x18,%esp
}
  8014fd:	90                   	nop
  8014fe:	c9                   	leave  
  8014ff:	c3                   	ret    

00801500 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801500:	55                   	push   %ebp
  801501:	89 e5                	mov    %esp,%ebp
  801503:	83 ec 04             	sub    $0x4,%esp
  801506:	8b 45 10             	mov    0x10(%ebp),%eax
  801509:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  80150c:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80150f:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801513:	8b 45 08             	mov    0x8(%ebp),%eax
  801516:	6a 00                	push   $0x0
  801518:	51                   	push   %ecx
  801519:	52                   	push   %edx
  80151a:	ff 75 0c             	pushl  0xc(%ebp)
  80151d:	50                   	push   %eax
  80151e:	6a 15                	push   $0x15
  801520:	e8 e4 fd ff ff       	call   801309 <syscall>
  801525:	83 c4 18             	add    $0x18,%esp
}
  801528:	c9                   	leave  
  801529:	c3                   	ret    

0080152a <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  80152a:	55                   	push   %ebp
  80152b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  80152d:	8b 55 10             	mov    0x10(%ebp),%edx
  801530:	8b 45 0c             	mov    0xc(%ebp),%eax
  801533:	6a 00                	push   $0x0
  801535:	6a 00                	push   $0x0
  801537:	52                   	push   %edx
  801538:	50                   	push   %eax
  801539:	ff 75 08             	pushl  0x8(%ebp)
  80153c:	6a 16                	push   $0x16
  80153e:	e8 c6 fd ff ff       	call   801309 <syscall>
  801543:	83 c4 18             	add    $0x18,%esp
}
  801546:	c9                   	leave  
  801547:	c3                   	ret    

00801548 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801548:	55                   	push   %ebp
  801549:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80154b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80154e:	8b 45 08             	mov    0x8(%ebp),%eax
  801551:	6a 00                	push   $0x0
  801553:	6a 00                	push   $0x0
  801555:	6a 00                	push   $0x0
  801557:	52                   	push   %edx
  801558:	50                   	push   %eax
  801559:	6a 17                	push   $0x17
  80155b:	e8 a9 fd ff ff       	call   801309 <syscall>
  801560:	83 c4 18             	add    $0x18,%esp
}
  801563:	c9                   	leave  
  801564:	c3                   	ret    

00801565 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801565:	55                   	push   %ebp
  801566:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801568:	8b 55 0c             	mov    0xc(%ebp),%edx
  80156b:	8b 45 08             	mov    0x8(%ebp),%eax
  80156e:	6a 00                	push   $0x0
  801570:	6a 00                	push   $0x0
  801572:	6a 00                	push   $0x0
  801574:	52                   	push   %edx
  801575:	50                   	push   %eax
  801576:	6a 18                	push   $0x18
  801578:	e8 8c fd ff ff       	call   801309 <syscall>
  80157d:	83 c4 18             	add    $0x18,%esp
}
  801580:	c9                   	leave  
  801581:	c3                   	ret    

00801582 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801582:	55                   	push   %ebp
  801583:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801585:	8b 45 08             	mov    0x8(%ebp),%eax
  801588:	6a 00                	push   $0x0
  80158a:	ff 75 14             	pushl  0x14(%ebp)
  80158d:	ff 75 10             	pushl  0x10(%ebp)
  801590:	ff 75 0c             	pushl  0xc(%ebp)
  801593:	50                   	push   %eax
  801594:	6a 19                	push   $0x19
  801596:	e8 6e fd ff ff       	call   801309 <syscall>
  80159b:	83 c4 18             	add    $0x18,%esp
}
  80159e:	c9                   	leave  
  80159f:	c3                   	ret    

008015a0 <sys_run_env>:

void sys_run_env(int32 envId)
{
  8015a0:	55                   	push   %ebp
  8015a1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8015a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8015a6:	6a 00                	push   $0x0
  8015a8:	6a 00                	push   $0x0
  8015aa:	6a 00                	push   $0x0
  8015ac:	6a 00                	push   $0x0
  8015ae:	50                   	push   %eax
  8015af:	6a 1a                	push   $0x1a
  8015b1:	e8 53 fd ff ff       	call   801309 <syscall>
  8015b6:	83 c4 18             	add    $0x18,%esp
}
  8015b9:	90                   	nop
  8015ba:	c9                   	leave  
  8015bb:	c3                   	ret    

008015bc <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8015bc:	55                   	push   %ebp
  8015bd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8015bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8015c2:	6a 00                	push   $0x0
  8015c4:	6a 00                	push   $0x0
  8015c6:	6a 00                	push   $0x0
  8015c8:	6a 00                	push   $0x0
  8015ca:	50                   	push   %eax
  8015cb:	6a 1b                	push   $0x1b
  8015cd:	e8 37 fd ff ff       	call   801309 <syscall>
  8015d2:	83 c4 18             	add    $0x18,%esp
}
  8015d5:	c9                   	leave  
  8015d6:	c3                   	ret    

008015d7 <sys_getenvid>:

int32 sys_getenvid(void)
{
  8015d7:	55                   	push   %ebp
  8015d8:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8015da:	6a 00                	push   $0x0
  8015dc:	6a 00                	push   $0x0
  8015de:	6a 00                	push   $0x0
  8015e0:	6a 00                	push   $0x0
  8015e2:	6a 00                	push   $0x0
  8015e4:	6a 05                	push   $0x5
  8015e6:	e8 1e fd ff ff       	call   801309 <syscall>
  8015eb:	83 c4 18             	add    $0x18,%esp
}
  8015ee:	c9                   	leave  
  8015ef:	c3                   	ret    

008015f0 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8015f0:	55                   	push   %ebp
  8015f1:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8015f3:	6a 00                	push   $0x0
  8015f5:	6a 00                	push   $0x0
  8015f7:	6a 00                	push   $0x0
  8015f9:	6a 00                	push   $0x0
  8015fb:	6a 00                	push   $0x0
  8015fd:	6a 06                	push   $0x6
  8015ff:	e8 05 fd ff ff       	call   801309 <syscall>
  801604:	83 c4 18             	add    $0x18,%esp
}
  801607:	c9                   	leave  
  801608:	c3                   	ret    

00801609 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801609:	55                   	push   %ebp
  80160a:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  80160c:	6a 00                	push   $0x0
  80160e:	6a 00                	push   $0x0
  801610:	6a 00                	push   $0x0
  801612:	6a 00                	push   $0x0
  801614:	6a 00                	push   $0x0
  801616:	6a 07                	push   $0x7
  801618:	e8 ec fc ff ff       	call   801309 <syscall>
  80161d:	83 c4 18             	add    $0x18,%esp
}
  801620:	c9                   	leave  
  801621:	c3                   	ret    

00801622 <sys_exit_env>:


void sys_exit_env(void)
{
  801622:	55                   	push   %ebp
  801623:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801625:	6a 00                	push   $0x0
  801627:	6a 00                	push   $0x0
  801629:	6a 00                	push   $0x0
  80162b:	6a 00                	push   $0x0
  80162d:	6a 00                	push   $0x0
  80162f:	6a 1c                	push   $0x1c
  801631:	e8 d3 fc ff ff       	call   801309 <syscall>
  801636:	83 c4 18             	add    $0x18,%esp
}
  801639:	90                   	nop
  80163a:	c9                   	leave  
  80163b:	c3                   	ret    

0080163c <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  80163c:	55                   	push   %ebp
  80163d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  80163f:	6a 00                	push   $0x0
  801641:	6a 00                	push   $0x0
  801643:	ff 75 10             	pushl  0x10(%ebp)
  801646:	ff 75 0c             	pushl  0xc(%ebp)
  801649:	ff 75 08             	pushl  0x8(%ebp)
  80164c:	6a 13                	push   $0x13
  80164e:	e8 b6 fc ff ff       	call   801309 <syscall>
  801653:	83 c4 18             	add    $0x18,%esp
	return ;
  801656:	90                   	nop
}
  801657:	c9                   	leave  
  801658:	c3                   	ret    

00801659 <sys_rcr2>:
uint32 sys_rcr2()
{
  801659:	55                   	push   %ebp
  80165a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  80165c:	6a 00                	push   $0x0
  80165e:	6a 00                	push   $0x0
  801660:	6a 00                	push   $0x0
  801662:	6a 00                	push   $0x0
  801664:	6a 00                	push   $0x0
  801666:	6a 1e                	push   $0x1e
  801668:	e8 9c fc ff ff       	call   801309 <syscall>
  80166d:	83 c4 18             	add    $0x18,%esp
}
  801670:	c9                   	leave  
  801671:	c3                   	ret    

00801672 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801672:	55                   	push   %ebp
  801673:	89 e5                	mov    %esp,%ebp
  801675:	83 ec 04             	sub    $0x4,%esp
  801678:	8b 45 08             	mov    0x8(%ebp),%eax
  80167b:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  80167e:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801682:	6a 00                	push   $0x0
  801684:	6a 00                	push   $0x0
  801686:	6a 00                	push   $0x0
  801688:	6a 00                	push   $0x0
  80168a:	50                   	push   %eax
  80168b:	6a 1f                	push   $0x1f
  80168d:	e8 77 fc ff ff       	call   801309 <syscall>
  801692:	83 c4 18             	add    $0x18,%esp
	return ;
  801695:	90                   	nop
}
  801696:	c9                   	leave  
  801697:	c3                   	ret    

00801698 <rsttst>:
void rsttst()
{
  801698:	55                   	push   %ebp
  801699:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  80169b:	6a 00                	push   $0x0
  80169d:	6a 00                	push   $0x0
  80169f:	6a 00                	push   $0x0
  8016a1:	6a 00                	push   $0x0
  8016a3:	6a 00                	push   $0x0
  8016a5:	6a 21                	push   $0x21
  8016a7:	e8 5d fc ff ff       	call   801309 <syscall>
  8016ac:	83 c4 18             	add    $0x18,%esp
	return ;
  8016af:	90                   	nop
}
  8016b0:	c9                   	leave  
  8016b1:	c3                   	ret    

008016b2 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8016b2:	55                   	push   %ebp
  8016b3:	89 e5                	mov    %esp,%ebp
  8016b5:	83 ec 04             	sub    $0x4,%esp
  8016b8:	8b 45 14             	mov    0x14(%ebp),%eax
  8016bb:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8016be:	8b 55 18             	mov    0x18(%ebp),%edx
  8016c1:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8016c5:	52                   	push   %edx
  8016c6:	50                   	push   %eax
  8016c7:	ff 75 10             	pushl  0x10(%ebp)
  8016ca:	ff 75 0c             	pushl  0xc(%ebp)
  8016cd:	ff 75 08             	pushl  0x8(%ebp)
  8016d0:	6a 20                	push   $0x20
  8016d2:	e8 32 fc ff ff       	call   801309 <syscall>
  8016d7:	83 c4 18             	add    $0x18,%esp
	return ;
  8016da:	90                   	nop
}
  8016db:	c9                   	leave  
  8016dc:	c3                   	ret    

008016dd <chktst>:
void chktst(uint32 n)
{
  8016dd:	55                   	push   %ebp
  8016de:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8016e0:	6a 00                	push   $0x0
  8016e2:	6a 00                	push   $0x0
  8016e4:	6a 00                	push   $0x0
  8016e6:	6a 00                	push   $0x0
  8016e8:	ff 75 08             	pushl  0x8(%ebp)
  8016eb:	6a 22                	push   $0x22
  8016ed:	e8 17 fc ff ff       	call   801309 <syscall>
  8016f2:	83 c4 18             	add    $0x18,%esp
	return ;
  8016f5:	90                   	nop
}
  8016f6:	c9                   	leave  
  8016f7:	c3                   	ret    

008016f8 <inctst>:

void inctst()
{
  8016f8:	55                   	push   %ebp
  8016f9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  8016fb:	6a 00                	push   $0x0
  8016fd:	6a 00                	push   $0x0
  8016ff:	6a 00                	push   $0x0
  801701:	6a 00                	push   $0x0
  801703:	6a 00                	push   $0x0
  801705:	6a 23                	push   $0x23
  801707:	e8 fd fb ff ff       	call   801309 <syscall>
  80170c:	83 c4 18             	add    $0x18,%esp
	return ;
  80170f:	90                   	nop
}
  801710:	c9                   	leave  
  801711:	c3                   	ret    

00801712 <gettst>:
uint32 gettst()
{
  801712:	55                   	push   %ebp
  801713:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801715:	6a 00                	push   $0x0
  801717:	6a 00                	push   $0x0
  801719:	6a 00                	push   $0x0
  80171b:	6a 00                	push   $0x0
  80171d:	6a 00                	push   $0x0
  80171f:	6a 24                	push   $0x24
  801721:	e8 e3 fb ff ff       	call   801309 <syscall>
  801726:	83 c4 18             	add    $0x18,%esp
}
  801729:	c9                   	leave  
  80172a:	c3                   	ret    

0080172b <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  80172b:	55                   	push   %ebp
  80172c:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  80172e:	6a 00                	push   $0x0
  801730:	6a 00                	push   $0x0
  801732:	6a 00                	push   $0x0
  801734:	6a 00                	push   $0x0
  801736:	6a 00                	push   $0x0
  801738:	6a 25                	push   $0x25
  80173a:	e8 ca fb ff ff       	call   801309 <syscall>
  80173f:	83 c4 18             	add    $0x18,%esp
  801742:	a3 b8 30 98 00       	mov    %eax,0x9830b8
	return uheapPlaceStrategy ;
  801747:	a1 b8 30 98 00       	mov    0x9830b8,%eax
}
  80174c:	c9                   	leave  
  80174d:	c3                   	ret    

0080174e <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  80174e:	55                   	push   %ebp
  80174f:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801751:	8b 45 08             	mov    0x8(%ebp),%eax
  801754:	a3 b8 30 98 00       	mov    %eax,0x9830b8
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  801759:	6a 00                	push   $0x0
  80175b:	6a 00                	push   $0x0
  80175d:	6a 00                	push   $0x0
  80175f:	6a 00                	push   $0x0
  801761:	ff 75 08             	pushl  0x8(%ebp)
  801764:	6a 26                	push   $0x26
  801766:	e8 9e fb ff ff       	call   801309 <syscall>
  80176b:	83 c4 18             	add    $0x18,%esp
	return ;
  80176e:	90                   	nop
}
  80176f:	c9                   	leave  
  801770:	c3                   	ret    

00801771 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801771:	55                   	push   %ebp
  801772:	89 e5                	mov    %esp,%ebp
  801774:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801775:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801778:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80177b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80177e:	8b 45 08             	mov    0x8(%ebp),%eax
  801781:	6a 00                	push   $0x0
  801783:	53                   	push   %ebx
  801784:	51                   	push   %ecx
  801785:	52                   	push   %edx
  801786:	50                   	push   %eax
  801787:	6a 27                	push   $0x27
  801789:	e8 7b fb ff ff       	call   801309 <syscall>
  80178e:	83 c4 18             	add    $0x18,%esp
}
  801791:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801794:	c9                   	leave  
  801795:	c3                   	ret    

00801796 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801796:	55                   	push   %ebp
  801797:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801799:	8b 55 0c             	mov    0xc(%ebp),%edx
  80179c:	8b 45 08             	mov    0x8(%ebp),%eax
  80179f:	6a 00                	push   $0x0
  8017a1:	6a 00                	push   $0x0
  8017a3:	6a 00                	push   $0x0
  8017a5:	52                   	push   %edx
  8017a6:	50                   	push   %eax
  8017a7:	6a 28                	push   $0x28
  8017a9:	e8 5b fb ff ff       	call   801309 <syscall>
  8017ae:	83 c4 18             	add    $0x18,%esp
}
  8017b1:	c9                   	leave  
  8017b2:	c3                   	ret    

008017b3 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8017b3:	55                   	push   %ebp
  8017b4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8017b6:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8017b9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8017bf:	6a 00                	push   $0x0
  8017c1:	51                   	push   %ecx
  8017c2:	ff 75 10             	pushl  0x10(%ebp)
  8017c5:	52                   	push   %edx
  8017c6:	50                   	push   %eax
  8017c7:	6a 29                	push   $0x29
  8017c9:	e8 3b fb ff ff       	call   801309 <syscall>
  8017ce:	83 c4 18             	add    $0x18,%esp
}
  8017d1:	c9                   	leave  
  8017d2:	c3                   	ret    

008017d3 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8017d3:	55                   	push   %ebp
  8017d4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8017d6:	6a 00                	push   $0x0
  8017d8:	6a 00                	push   $0x0
  8017da:	ff 75 10             	pushl  0x10(%ebp)
  8017dd:	ff 75 0c             	pushl  0xc(%ebp)
  8017e0:	ff 75 08             	pushl  0x8(%ebp)
  8017e3:	6a 12                	push   $0x12
  8017e5:	e8 1f fb ff ff       	call   801309 <syscall>
  8017ea:	83 c4 18             	add    $0x18,%esp
	return ;
  8017ed:	90                   	nop
}
  8017ee:	c9                   	leave  
  8017ef:	c3                   	ret    

008017f0 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  8017f0:	55                   	push   %ebp
  8017f1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  8017f3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8017f9:	6a 00                	push   $0x0
  8017fb:	6a 00                	push   $0x0
  8017fd:	6a 00                	push   $0x0
  8017ff:	52                   	push   %edx
  801800:	50                   	push   %eax
  801801:	6a 2a                	push   $0x2a
  801803:	e8 01 fb ff ff       	call   801309 <syscall>
  801808:	83 c4 18             	add    $0x18,%esp
	return;
  80180b:	90                   	nop
}
  80180c:	c9                   	leave  
  80180d:	c3                   	ret    

0080180e <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  80180e:	55                   	push   %ebp
  80180f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801811:	6a 00                	push   $0x0
  801813:	6a 00                	push   $0x0
  801815:	6a 00                	push   $0x0
  801817:	6a 00                	push   $0x0
  801819:	6a 00                	push   $0x0
  80181b:	6a 2b                	push   $0x2b
  80181d:	e8 e7 fa ff ff       	call   801309 <syscall>
  801822:	83 c4 18             	add    $0x18,%esp
}
  801825:	c9                   	leave  
  801826:	c3                   	ret    

00801827 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801827:	55                   	push   %ebp
  801828:	89 e5                	mov    %esp,%ebp
  80182a:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  80182d:	83 ec 04             	sub    $0x4,%esp
  801830:	68 c8 22 80 00       	push   $0x8022c8
  801835:	68 0a 01 00 00       	push   $0x10a
  80183a:	68 d8 22 80 00       	push   $0x8022d8
  80183f:	e8 38 00 00 00       	call   80187c <_panic>

00801844 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801844:	55                   	push   %ebp
  801845:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801847:	6a 00                	push   $0x0
  801849:	6a 00                	push   $0x0
  80184b:	6a 00                	push   $0x0
  80184d:	ff 75 0c             	pushl  0xc(%ebp)
  801850:	ff 75 08             	pushl  0x8(%ebp)
  801853:	6a 33                	push   $0x33
  801855:	e8 af fa ff ff       	call   801309 <syscall>
  80185a:	83 c4 18             	add    $0x18,%esp
	return;
  80185d:	90                   	nop
}
  80185e:	c9                   	leave  
  80185f:	c3                   	ret    

00801860 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801860:	55                   	push   %ebp
  801861:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801863:	6a 00                	push   $0x0
  801865:	6a 00                	push   $0x0
  801867:	6a 00                	push   $0x0
  801869:	ff 75 0c             	pushl  0xc(%ebp)
  80186c:	ff 75 08             	pushl  0x8(%ebp)
  80186f:	6a 34                	push   $0x34
  801871:	e8 93 fa ff ff       	call   801309 <syscall>
  801876:	83 c4 18             	add    $0x18,%esp
	return ;
  801879:	90                   	nop
}
  80187a:	c9                   	leave  
  80187b:	c3                   	ret    

0080187c <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  80187c:	55                   	push   %ebp
  80187d:	89 e5                	mov    %esp,%ebp
  80187f:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  801882:	8d 45 10             	lea    0x10(%ebp),%eax
  801885:	83 c0 04             	add    $0x4,%eax
  801888:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  80188b:	a1 ac 31 a0 00       	mov    0xa031ac,%eax
  801890:	85 c0                	test   %eax,%eax
  801892:	74 16                	je     8018aa <_panic+0x2e>
		cprintf("%s: ", argv0);
  801894:	a1 ac 31 a0 00       	mov    0xa031ac,%eax
  801899:	83 ec 08             	sub    $0x8,%esp
  80189c:	50                   	push   %eax
  80189d:	68 e8 22 80 00       	push   $0x8022e8
  8018a2:	e8 7d eb ff ff       	call   800424 <cprintf>
  8018a7:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8018aa:	a1 04 30 80 00       	mov    0x803004,%eax
  8018af:	83 ec 0c             	sub    $0xc,%esp
  8018b2:	ff 75 0c             	pushl  0xc(%ebp)
  8018b5:	ff 75 08             	pushl  0x8(%ebp)
  8018b8:	50                   	push   %eax
  8018b9:	68 f0 22 80 00       	push   $0x8022f0
  8018be:	6a 74                	push   $0x74
  8018c0:	e8 8c eb ff ff       	call   800451 <cprintf_colored>
  8018c5:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8018c8:	8b 45 10             	mov    0x10(%ebp),%eax
  8018cb:	83 ec 08             	sub    $0x8,%esp
  8018ce:	ff 75 f4             	pushl  -0xc(%ebp)
  8018d1:	50                   	push   %eax
  8018d2:	e8 de ea ff ff       	call   8003b5 <vcprintf>
  8018d7:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8018da:	83 ec 08             	sub    $0x8,%esp
  8018dd:	6a 00                	push   $0x0
  8018df:	68 18 23 80 00       	push   $0x802318
  8018e4:	e8 cc ea ff ff       	call   8003b5 <vcprintf>
  8018e9:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  8018ec:	e8 45 ea ff ff       	call   800336 <exit>

	// should not return here
	while (1) ;
  8018f1:	eb fe                	jmp    8018f1 <_panic+0x75>

008018f3 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  8018f3:	55                   	push   %ebp
  8018f4:	89 e5                	mov    %esp,%ebp
  8018f6:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  8018f9:	a1 20 30 80 00       	mov    0x803020,%eax
  8018fe:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801904:	8b 45 0c             	mov    0xc(%ebp),%eax
  801907:	39 c2                	cmp    %eax,%edx
  801909:	74 14                	je     80191f <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  80190b:	83 ec 04             	sub    $0x4,%esp
  80190e:	68 1c 23 80 00       	push   $0x80231c
  801913:	6a 26                	push   $0x26
  801915:	68 68 23 80 00       	push   $0x802368
  80191a:	e8 5d ff ff ff       	call   80187c <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  80191f:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  801926:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80192d:	e9 c5 00 00 00       	jmp    8019f7 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  801932:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801935:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80193c:	8b 45 08             	mov    0x8(%ebp),%eax
  80193f:	01 d0                	add    %edx,%eax
  801941:	8b 00                	mov    (%eax),%eax
  801943:	85 c0                	test   %eax,%eax
  801945:	75 08                	jne    80194f <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  801947:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  80194a:	e9 a5 00 00 00       	jmp    8019f4 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  80194f:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801956:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  80195d:	eb 69                	jmp    8019c8 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  80195f:	a1 20 30 80 00       	mov    0x803020,%eax
  801964:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  80196a:	8b 55 e8             	mov    -0x18(%ebp),%edx
  80196d:	89 d0                	mov    %edx,%eax
  80196f:	01 c0                	add    %eax,%eax
  801971:	01 d0                	add    %edx,%eax
  801973:	c1 e0 03             	shl    $0x3,%eax
  801976:	01 c8                	add    %ecx,%eax
  801978:	8a 40 04             	mov    0x4(%eax),%al
  80197b:	84 c0                	test   %al,%al
  80197d:	75 46                	jne    8019c5 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80197f:	a1 20 30 80 00       	mov    0x803020,%eax
  801984:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  80198a:	8b 55 e8             	mov    -0x18(%ebp),%edx
  80198d:	89 d0                	mov    %edx,%eax
  80198f:	01 c0                	add    %eax,%eax
  801991:	01 d0                	add    %edx,%eax
  801993:	c1 e0 03             	shl    $0x3,%eax
  801996:	01 c8                	add    %ecx,%eax
  801998:	8b 00                	mov    (%eax),%eax
  80199a:	89 45 dc             	mov    %eax,-0x24(%ebp)
  80199d:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8019a0:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8019a5:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  8019a7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8019aa:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8019b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8019b4:	01 c8                	add    %ecx,%eax
  8019b6:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8019b8:	39 c2                	cmp    %eax,%edx
  8019ba:	75 09                	jne    8019c5 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  8019bc:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  8019c3:	eb 15                	jmp    8019da <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8019c5:	ff 45 e8             	incl   -0x18(%ebp)
  8019c8:	a1 20 30 80 00       	mov    0x803020,%eax
  8019cd:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8019d3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8019d6:	39 c2                	cmp    %eax,%edx
  8019d8:	77 85                	ja     80195f <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  8019da:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8019de:	75 14                	jne    8019f4 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  8019e0:	83 ec 04             	sub    $0x4,%esp
  8019e3:	68 74 23 80 00       	push   $0x802374
  8019e8:	6a 3a                	push   $0x3a
  8019ea:	68 68 23 80 00       	push   $0x802368
  8019ef:	e8 88 fe ff ff       	call   80187c <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  8019f4:	ff 45 f0             	incl   -0x10(%ebp)
  8019f7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8019fa:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8019fd:	0f 8c 2f ff ff ff    	jl     801932 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  801a03:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801a0a:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  801a11:	eb 26                	jmp    801a39 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  801a13:	a1 20 30 80 00       	mov    0x803020,%eax
  801a18:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801a1e:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801a21:	89 d0                	mov    %edx,%eax
  801a23:	01 c0                	add    %eax,%eax
  801a25:	01 d0                	add    %edx,%eax
  801a27:	c1 e0 03             	shl    $0x3,%eax
  801a2a:	01 c8                	add    %ecx,%eax
  801a2c:	8a 40 04             	mov    0x4(%eax),%al
  801a2f:	3c 01                	cmp    $0x1,%al
  801a31:	75 03                	jne    801a36 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  801a33:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801a36:	ff 45 e0             	incl   -0x20(%ebp)
  801a39:	a1 20 30 80 00       	mov    0x803020,%eax
  801a3e:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801a44:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a47:	39 c2                	cmp    %eax,%edx
  801a49:	77 c8                	ja     801a13 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  801a4b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a4e:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  801a51:	74 14                	je     801a67 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  801a53:	83 ec 04             	sub    $0x4,%esp
  801a56:	68 c8 23 80 00       	push   $0x8023c8
  801a5b:	6a 44                	push   $0x44
  801a5d:	68 68 23 80 00       	push   $0x802368
  801a62:	e8 15 fe ff ff       	call   80187c <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  801a67:	90                   	nop
  801a68:	c9                   	leave  
  801a69:	c3                   	ret    
  801a6a:	66 90                	xchg   %ax,%ax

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
