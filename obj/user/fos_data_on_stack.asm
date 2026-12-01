
obj/user/fos_data_on_stack:     file format elf32-i386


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
  800031:	e8 1e 00 00 00       	call   800054 <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:
#include <inc/lib.h>


void _main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	81 ec 48 27 00 00    	sub    $0x2748,%esp
	/// Adding array of 512 integer on user stack
	int arr[2512];

	atomic_cprintf("user stack contains 512 integer\n");
  800041:	83 ec 0c             	sub    $0xc,%esp
  800044:	68 40 1c 80 00       	push   $0x801c40
  800049:	e8 b9 03 00 00       	call   800407 <atomic_cprintf>
  80004e:	83 c4 10             	add    $0x10,%esp

	return;	
  800051:	90                   	nop
}
  800052:	c9                   	leave  
  800053:	c3                   	ret    

00800054 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  800054:	55                   	push   %ebp
  800055:	89 e5                	mov    %esp,%ebp
  800057:	57                   	push   %edi
  800058:	56                   	push   %esi
  800059:	53                   	push   %ebx
  80005a:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  800060:	e8 fc 14 00 00       	call   801561 <sys_getenvindex>
  800065:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800068:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80006b:	89 d0                	mov    %edx,%eax
  80006d:	c1 e0 03             	shl    $0x3,%eax
  800070:	01 d0                	add    %edx,%eax
  800072:	c1 e0 07             	shl    $0x7,%eax
  800075:	01 d0                	add    %edx,%eax
  800077:	c1 e0 02             	shl    $0x2,%eax
  80007a:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  80007f:	a3 20 30 80 00       	mov    %eax,0x803020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800084:	a1 20 30 80 00       	mov    0x803020,%eax
  800089:	8a 40 18             	mov    0x18(%eax),%al
  80008c:	84 c0                	test   %al,%al
  80008e:	74 0d                	je     80009d <libmain+0x49>
		binaryname = myEnv->prog_name;
  800090:	a1 20 30 80 00       	mov    0x803020,%eax
  800095:	83 c0 18             	add    $0x18,%eax
  800098:	a3 04 30 80 00       	mov    %eax,0x803004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  80009d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8000a1:	7e 0a                	jle    8000ad <libmain+0x59>
		binaryname = argv[0];
  8000a3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8000a6:	8b 00                	mov    (%eax),%eax
  8000a8:	a3 04 30 80 00       	mov    %eax,0x803004

	// call user main routine
	_main(argc, argv);
  8000ad:	83 ec 08             	sub    $0x8,%esp
  8000b0:	ff 75 0c             	pushl  0xc(%ebp)
  8000b3:	ff 75 08             	pushl  0x8(%ebp)
  8000b6:	e8 7d ff ff ff       	call   800038 <_main>
  8000bb:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  8000be:	a1 00 30 80 00       	mov    0x803000,%eax
  8000c3:	85 c0                	test   %eax,%eax
  8000c5:	0f 84 b8 01 00 00    	je     800283 <libmain+0x22f>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8000cb:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8000d1:	bb a0 1d 80 00       	mov    $0x801da0,%ebx
  8000d6:	ba 0e 00 00 00       	mov    $0xe,%edx
  8000db:	89 c7                	mov    %eax,%edi
  8000dd:	89 de                	mov    %ebx,%esi
  8000df:	89 d1                	mov    %edx,%ecx
  8000e1:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8000e3:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  8000e9:	b9 56 00 00 00       	mov    $0x56,%ecx
  8000ee:	b0 00                	mov    $0x0,%al
  8000f0:	89 d7                	mov    %edx,%edi
  8000f2:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  8000f4:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  8000fb:	8d 45 d8             	lea    -0x28(%ebp),%eax
  8000fe:	83 ec 08             	sub    $0x8,%esp
  800101:	50                   	push   %eax
  800102:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800108:	50                   	push   %eax
  800109:	e8 53 16 00 00       	call   801761 <sys_utilities>
  80010e:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800111:	e8 d3 11 00 00       	call   8012e9 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800116:	83 ec 0c             	sub    $0xc,%esp
  800119:	68 7c 1c 80 00       	push   $0x801c7c
  80011e:	e8 72 02 00 00       	call   800395 <cprintf>
  800123:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800126:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800129:	85 c0                	test   %eax,%eax
  80012b:	74 58                	je     800185 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  80012d:	e8 4d 16 00 00       	call   80177f <sys_get_optimal_num_faults>
  800132:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800135:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80013b:	bb 04 1e 80 00       	mov    $0x801e04,%ebx
  800140:	ba 11 00 00 00       	mov    $0x11,%edx
  800145:	89 c7                	mov    %eax,%edi
  800147:	89 de                	mov    %ebx,%esi
  800149:	89 d1                	mov    %edx,%ecx
  80014b:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80014d:	8d 55 85             	lea    -0x7b(%ebp),%edx
  800150:	b9 53 00 00 00       	mov    $0x53,%ecx
  800155:	b0 00                	mov    $0x0,%al
  800157:	89 d7                	mov    %edx,%edi
  800159:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  80015b:	83 ec 08             	sub    $0x8,%esp
  80015e:	ff 75 dc             	pushl  -0x24(%ebp)
  800161:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800167:	50                   	push   %eax
  800168:	e8 f4 15 00 00       	call   801761 <sys_utilities>
  80016d:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800170:	83 ec 08             	sub    $0x8,%esp
  800173:	ff 75 dc             	pushl  -0x24(%ebp)
  800176:	68 a4 1c 80 00       	push   $0x801ca4
  80017b:	e8 15 02 00 00       	call   800395 <cprintf>
  800180:	83 c4 10             	add    $0x10,%esp
  800183:	eb 59                	jmp    8001de <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800185:	a1 20 30 80 00       	mov    0x803020,%eax
  80018a:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  800190:	a1 20 30 80 00       	mov    0x803020,%eax
  800195:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  80019b:	83 ec 04             	sub    $0x4,%esp
  80019e:	52                   	push   %edx
  80019f:	50                   	push   %eax
  8001a0:	68 c8 1c 80 00       	push   $0x801cc8
  8001a5:	e8 eb 01 00 00       	call   800395 <cprintf>
  8001aa:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8001ad:	a1 20 30 80 00       	mov    0x803020,%eax
  8001b2:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  8001b8:	a1 20 30 80 00       	mov    0x803020,%eax
  8001bd:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  8001c3:	a1 20 30 80 00       	mov    0x803020,%eax
  8001c8:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  8001ce:	51                   	push   %ecx
  8001cf:	52                   	push   %edx
  8001d0:	50                   	push   %eax
  8001d1:	68 f0 1c 80 00       	push   $0x801cf0
  8001d6:	e8 ba 01 00 00       	call   800395 <cprintf>
  8001db:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  8001de:	a1 20 30 80 00       	mov    0x803020,%eax
  8001e3:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  8001e9:	83 ec 08             	sub    $0x8,%esp
  8001ec:	50                   	push   %eax
  8001ed:	68 48 1d 80 00       	push   $0x801d48
  8001f2:	e8 9e 01 00 00       	call   800395 <cprintf>
  8001f7:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  8001fa:	83 ec 0c             	sub    $0xc,%esp
  8001fd:	68 5c 1d 80 00       	push   $0x801d5c
  800202:	e8 8e 01 00 00       	call   800395 <cprintf>
  800207:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  80020a:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800211:	eb 29                	jmp    80023c <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800213:	a1 20 30 80 00       	mov    0x803020,%eax
  800218:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80021b:	81 c2 74 04 00 00    	add    $0x474,%edx
  800221:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  800225:	83 ec 04             	sub    $0x4,%esp
  800228:	50                   	push   %eax
  800229:	ff 75 e4             	pushl  -0x1c(%ebp)
  80022c:	68 73 1d 80 00       	push   $0x801d73
  800231:	e8 5f 01 00 00       	call   800395 <cprintf>
  800236:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800239:	ff 45 e4             	incl   -0x1c(%ebp)
  80023c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800240:	7e d1                	jle    800213 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800242:	83 ec 0c             	sub    $0xc,%esp
  800245:	68 82 1d 80 00       	push   $0x801d82
  80024a:	e8 46 01 00 00       	call   800395 <cprintf>
  80024f:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  800252:	a1 20 30 80 00       	mov    0x803020,%eax
  800257:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  80025d:	83 ec 08             	sub    $0x8,%esp
  800260:	50                   	push   %eax
  800261:	68 86 1d 80 00       	push   $0x801d86
  800266:	e8 2a 01 00 00       	call   800395 <cprintf>
  80026b:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  80026e:	83 ec 0c             	sub    $0xc,%esp
  800271:	68 7c 1c 80 00       	push   $0x801c7c
  800276:	e8 1a 01 00 00       	call   800395 <cprintf>
  80027b:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  80027e:	e8 80 10 00 00       	call   801303 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800283:	e8 1f 00 00 00       	call   8002a7 <exit>
}
  800288:	90                   	nop
  800289:	8d 65 f4             	lea    -0xc(%ebp),%esp
  80028c:	5b                   	pop    %ebx
  80028d:	5e                   	pop    %esi
  80028e:	5f                   	pop    %edi
  80028f:	5d                   	pop    %ebp
  800290:	c3                   	ret    

00800291 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800291:	55                   	push   %ebp
  800292:	89 e5                	mov    %esp,%ebp
  800294:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800297:	83 ec 0c             	sub    $0xc,%esp
  80029a:	6a 00                	push   $0x0
  80029c:	e8 8c 12 00 00       	call   80152d <sys_destroy_env>
  8002a1:	83 c4 10             	add    $0x10,%esp
}
  8002a4:	90                   	nop
  8002a5:	c9                   	leave  
  8002a6:	c3                   	ret    

008002a7 <exit>:

void
exit(void)
{
  8002a7:	55                   	push   %ebp
  8002a8:	89 e5                	mov    %esp,%ebp
  8002aa:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8002ad:	e8 e1 12 00 00       	call   801593 <sys_exit_env>
}
  8002b2:	90                   	nop
  8002b3:	c9                   	leave  
  8002b4:	c3                   	ret    

008002b5 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  8002b5:	55                   	push   %ebp
  8002b6:	89 e5                	mov    %esp,%ebp
  8002b8:	53                   	push   %ebx
  8002b9:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  8002bc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8002bf:	8b 00                	mov    (%eax),%eax
  8002c1:	8d 48 01             	lea    0x1(%eax),%ecx
  8002c4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8002c7:	89 0a                	mov    %ecx,(%edx)
  8002c9:	8b 55 08             	mov    0x8(%ebp),%edx
  8002cc:	88 d1                	mov    %dl,%cl
  8002ce:	8b 55 0c             	mov    0xc(%ebp),%edx
  8002d1:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  8002d5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8002d8:	8b 00                	mov    (%eax),%eax
  8002da:	3d ff 00 00 00       	cmp    $0xff,%eax
  8002df:	75 30                	jne    800311 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  8002e1:	8b 15 a8 31 a0 00    	mov    0xa031a8,%edx
  8002e7:	a0 40 30 80 00       	mov    0x803040,%al
  8002ec:	0f b6 c0             	movzbl %al,%eax
  8002ef:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8002f2:	8b 09                	mov    (%ecx),%ecx
  8002f4:	89 cb                	mov    %ecx,%ebx
  8002f6:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8002f9:	83 c1 08             	add    $0x8,%ecx
  8002fc:	52                   	push   %edx
  8002fd:	50                   	push   %eax
  8002fe:	53                   	push   %ebx
  8002ff:	51                   	push   %ecx
  800300:	e8 a0 0f 00 00       	call   8012a5 <sys_cputs>
  800305:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800308:	8b 45 0c             	mov    0xc(%ebp),%eax
  80030b:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800311:	8b 45 0c             	mov    0xc(%ebp),%eax
  800314:	8b 40 04             	mov    0x4(%eax),%eax
  800317:	8d 50 01             	lea    0x1(%eax),%edx
  80031a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80031d:	89 50 04             	mov    %edx,0x4(%eax)
}
  800320:	90                   	nop
  800321:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800324:	c9                   	leave  
  800325:	c3                   	ret    

00800326 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800326:	55                   	push   %ebp
  800327:	89 e5                	mov    %esp,%ebp
  800329:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  80032f:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800336:	00 00 00 
	b.cnt = 0;
  800339:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800340:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800343:	ff 75 0c             	pushl  0xc(%ebp)
  800346:	ff 75 08             	pushl  0x8(%ebp)
  800349:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80034f:	50                   	push   %eax
  800350:	68 b5 02 80 00       	push   $0x8002b5
  800355:	e8 5a 02 00 00       	call   8005b4 <vprintfmt>
  80035a:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  80035d:	8b 15 a8 31 a0 00    	mov    0xa031a8,%edx
  800363:	a0 40 30 80 00       	mov    0x803040,%al
  800368:	0f b6 c0             	movzbl %al,%eax
  80036b:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800371:	52                   	push   %edx
  800372:	50                   	push   %eax
  800373:	51                   	push   %ecx
  800374:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80037a:	83 c0 08             	add    $0x8,%eax
  80037d:	50                   	push   %eax
  80037e:	e8 22 0f 00 00       	call   8012a5 <sys_cputs>
  800383:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800386:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  80038d:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800393:	c9                   	leave  
  800394:	c3                   	ret    

00800395 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800395:	55                   	push   %ebp
  800396:	89 e5                	mov    %esp,%ebp
  800398:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80039b:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  8003a2:	8d 45 0c             	lea    0xc(%ebp),%eax
  8003a5:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8003a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8003ab:	83 ec 08             	sub    $0x8,%esp
  8003ae:	ff 75 f4             	pushl  -0xc(%ebp)
  8003b1:	50                   	push   %eax
  8003b2:	e8 6f ff ff ff       	call   800326 <vcprintf>
  8003b7:	83 c4 10             	add    $0x10,%esp
  8003ba:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  8003bd:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8003c0:	c9                   	leave  
  8003c1:	c3                   	ret    

008003c2 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  8003c2:	55                   	push   %ebp
  8003c3:	89 e5                	mov    %esp,%ebp
  8003c5:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8003c8:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  8003cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8003d2:	c1 e0 08             	shl    $0x8,%eax
  8003d5:	a3 a8 31 a0 00       	mov    %eax,0xa031a8
	va_start(ap, fmt);
  8003da:	8d 45 0c             	lea    0xc(%ebp),%eax
  8003dd:	83 c0 04             	add    $0x4,%eax
  8003e0:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8003e3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003e6:	83 ec 08             	sub    $0x8,%esp
  8003e9:	ff 75 f4             	pushl  -0xc(%ebp)
  8003ec:	50                   	push   %eax
  8003ed:	e8 34 ff ff ff       	call   800326 <vcprintf>
  8003f2:	83 c4 10             	add    $0x10,%esp
  8003f5:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  8003f8:	c7 05 a8 31 a0 00 00 	movl   $0x700,0xa031a8
  8003ff:	07 00 00 

	return cnt;
  800402:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800405:	c9                   	leave  
  800406:	c3                   	ret    

00800407 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800407:	55                   	push   %ebp
  800408:	89 e5                	mov    %esp,%ebp
  80040a:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  80040d:	e8 d7 0e 00 00       	call   8012e9 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800412:	8d 45 0c             	lea    0xc(%ebp),%eax
  800415:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800418:	8b 45 08             	mov    0x8(%ebp),%eax
  80041b:	83 ec 08             	sub    $0x8,%esp
  80041e:	ff 75 f4             	pushl  -0xc(%ebp)
  800421:	50                   	push   %eax
  800422:	e8 ff fe ff ff       	call   800326 <vcprintf>
  800427:	83 c4 10             	add    $0x10,%esp
  80042a:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  80042d:	e8 d1 0e 00 00       	call   801303 <sys_unlock_cons>
	return cnt;
  800432:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800435:	c9                   	leave  
  800436:	c3                   	ret    

00800437 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800437:	55                   	push   %ebp
  800438:	89 e5                	mov    %esp,%ebp
  80043a:	53                   	push   %ebx
  80043b:	83 ec 14             	sub    $0x14,%esp
  80043e:	8b 45 10             	mov    0x10(%ebp),%eax
  800441:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800444:	8b 45 14             	mov    0x14(%ebp),%eax
  800447:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  80044a:	8b 45 18             	mov    0x18(%ebp),%eax
  80044d:	ba 00 00 00 00       	mov    $0x0,%edx
  800452:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800455:	77 55                	ja     8004ac <printnum+0x75>
  800457:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80045a:	72 05                	jb     800461 <printnum+0x2a>
  80045c:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80045f:	77 4b                	ja     8004ac <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800461:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800464:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800467:	8b 45 18             	mov    0x18(%ebp),%eax
  80046a:	ba 00 00 00 00       	mov    $0x0,%edx
  80046f:	52                   	push   %edx
  800470:	50                   	push   %eax
  800471:	ff 75 f4             	pushl  -0xc(%ebp)
  800474:	ff 75 f0             	pushl  -0x10(%ebp)
  800477:	e8 60 15 00 00       	call   8019dc <__udivdi3>
  80047c:	83 c4 10             	add    $0x10,%esp
  80047f:	83 ec 04             	sub    $0x4,%esp
  800482:	ff 75 20             	pushl  0x20(%ebp)
  800485:	53                   	push   %ebx
  800486:	ff 75 18             	pushl  0x18(%ebp)
  800489:	52                   	push   %edx
  80048a:	50                   	push   %eax
  80048b:	ff 75 0c             	pushl  0xc(%ebp)
  80048e:	ff 75 08             	pushl  0x8(%ebp)
  800491:	e8 a1 ff ff ff       	call   800437 <printnum>
  800496:	83 c4 20             	add    $0x20,%esp
  800499:	eb 1a                	jmp    8004b5 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  80049b:	83 ec 08             	sub    $0x8,%esp
  80049e:	ff 75 0c             	pushl  0xc(%ebp)
  8004a1:	ff 75 20             	pushl  0x20(%ebp)
  8004a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8004a7:	ff d0                	call   *%eax
  8004a9:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  8004ac:	ff 4d 1c             	decl   0x1c(%ebp)
  8004af:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  8004b3:	7f e6                	jg     80049b <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8004b5:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8004b8:	bb 00 00 00 00       	mov    $0x0,%ebx
  8004bd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8004c0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8004c3:	53                   	push   %ebx
  8004c4:	51                   	push   %ecx
  8004c5:	52                   	push   %edx
  8004c6:	50                   	push   %eax
  8004c7:	e8 20 16 00 00       	call   801aec <__umoddi3>
  8004cc:	83 c4 10             	add    $0x10,%esp
  8004cf:	05 94 20 80 00       	add    $0x802094,%eax
  8004d4:	8a 00                	mov    (%eax),%al
  8004d6:	0f be c0             	movsbl %al,%eax
  8004d9:	83 ec 08             	sub    $0x8,%esp
  8004dc:	ff 75 0c             	pushl  0xc(%ebp)
  8004df:	50                   	push   %eax
  8004e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8004e3:	ff d0                	call   *%eax
  8004e5:	83 c4 10             	add    $0x10,%esp
}
  8004e8:	90                   	nop
  8004e9:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8004ec:	c9                   	leave  
  8004ed:	c3                   	ret    

008004ee <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  8004ee:	55                   	push   %ebp
  8004ef:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8004f1:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8004f5:	7e 1c                	jle    800513 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  8004f7:	8b 45 08             	mov    0x8(%ebp),%eax
  8004fa:	8b 00                	mov    (%eax),%eax
  8004fc:	8d 50 08             	lea    0x8(%eax),%edx
  8004ff:	8b 45 08             	mov    0x8(%ebp),%eax
  800502:	89 10                	mov    %edx,(%eax)
  800504:	8b 45 08             	mov    0x8(%ebp),%eax
  800507:	8b 00                	mov    (%eax),%eax
  800509:	83 e8 08             	sub    $0x8,%eax
  80050c:	8b 50 04             	mov    0x4(%eax),%edx
  80050f:	8b 00                	mov    (%eax),%eax
  800511:	eb 40                	jmp    800553 <getuint+0x65>
	else if (lflag)
  800513:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800517:	74 1e                	je     800537 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800519:	8b 45 08             	mov    0x8(%ebp),%eax
  80051c:	8b 00                	mov    (%eax),%eax
  80051e:	8d 50 04             	lea    0x4(%eax),%edx
  800521:	8b 45 08             	mov    0x8(%ebp),%eax
  800524:	89 10                	mov    %edx,(%eax)
  800526:	8b 45 08             	mov    0x8(%ebp),%eax
  800529:	8b 00                	mov    (%eax),%eax
  80052b:	83 e8 04             	sub    $0x4,%eax
  80052e:	8b 00                	mov    (%eax),%eax
  800530:	ba 00 00 00 00       	mov    $0x0,%edx
  800535:	eb 1c                	jmp    800553 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800537:	8b 45 08             	mov    0x8(%ebp),%eax
  80053a:	8b 00                	mov    (%eax),%eax
  80053c:	8d 50 04             	lea    0x4(%eax),%edx
  80053f:	8b 45 08             	mov    0x8(%ebp),%eax
  800542:	89 10                	mov    %edx,(%eax)
  800544:	8b 45 08             	mov    0x8(%ebp),%eax
  800547:	8b 00                	mov    (%eax),%eax
  800549:	83 e8 04             	sub    $0x4,%eax
  80054c:	8b 00                	mov    (%eax),%eax
  80054e:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800553:	5d                   	pop    %ebp
  800554:	c3                   	ret    

00800555 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800555:	55                   	push   %ebp
  800556:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800558:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80055c:	7e 1c                	jle    80057a <getint+0x25>
		return va_arg(*ap, long long);
  80055e:	8b 45 08             	mov    0x8(%ebp),%eax
  800561:	8b 00                	mov    (%eax),%eax
  800563:	8d 50 08             	lea    0x8(%eax),%edx
  800566:	8b 45 08             	mov    0x8(%ebp),%eax
  800569:	89 10                	mov    %edx,(%eax)
  80056b:	8b 45 08             	mov    0x8(%ebp),%eax
  80056e:	8b 00                	mov    (%eax),%eax
  800570:	83 e8 08             	sub    $0x8,%eax
  800573:	8b 50 04             	mov    0x4(%eax),%edx
  800576:	8b 00                	mov    (%eax),%eax
  800578:	eb 38                	jmp    8005b2 <getint+0x5d>
	else if (lflag)
  80057a:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80057e:	74 1a                	je     80059a <getint+0x45>
		return va_arg(*ap, long);
  800580:	8b 45 08             	mov    0x8(%ebp),%eax
  800583:	8b 00                	mov    (%eax),%eax
  800585:	8d 50 04             	lea    0x4(%eax),%edx
  800588:	8b 45 08             	mov    0x8(%ebp),%eax
  80058b:	89 10                	mov    %edx,(%eax)
  80058d:	8b 45 08             	mov    0x8(%ebp),%eax
  800590:	8b 00                	mov    (%eax),%eax
  800592:	83 e8 04             	sub    $0x4,%eax
  800595:	8b 00                	mov    (%eax),%eax
  800597:	99                   	cltd   
  800598:	eb 18                	jmp    8005b2 <getint+0x5d>
	else
		return va_arg(*ap, int);
  80059a:	8b 45 08             	mov    0x8(%ebp),%eax
  80059d:	8b 00                	mov    (%eax),%eax
  80059f:	8d 50 04             	lea    0x4(%eax),%edx
  8005a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8005a5:	89 10                	mov    %edx,(%eax)
  8005a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8005aa:	8b 00                	mov    (%eax),%eax
  8005ac:	83 e8 04             	sub    $0x4,%eax
  8005af:	8b 00                	mov    (%eax),%eax
  8005b1:	99                   	cltd   
}
  8005b2:	5d                   	pop    %ebp
  8005b3:	c3                   	ret    

008005b4 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8005b4:	55                   	push   %ebp
  8005b5:	89 e5                	mov    %esp,%ebp
  8005b7:	56                   	push   %esi
  8005b8:	53                   	push   %ebx
  8005b9:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8005bc:	eb 17                	jmp    8005d5 <vprintfmt+0x21>
			if (ch == '\0')
  8005be:	85 db                	test   %ebx,%ebx
  8005c0:	0f 84 c1 03 00 00    	je     800987 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8005c6:	83 ec 08             	sub    $0x8,%esp
  8005c9:	ff 75 0c             	pushl  0xc(%ebp)
  8005cc:	53                   	push   %ebx
  8005cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8005d0:	ff d0                	call   *%eax
  8005d2:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8005d5:	8b 45 10             	mov    0x10(%ebp),%eax
  8005d8:	8d 50 01             	lea    0x1(%eax),%edx
  8005db:	89 55 10             	mov    %edx,0x10(%ebp)
  8005de:	8a 00                	mov    (%eax),%al
  8005e0:	0f b6 d8             	movzbl %al,%ebx
  8005e3:	83 fb 25             	cmp    $0x25,%ebx
  8005e6:	75 d6                	jne    8005be <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  8005e8:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  8005ec:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  8005f3:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  8005fa:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800601:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800608:	8b 45 10             	mov    0x10(%ebp),%eax
  80060b:	8d 50 01             	lea    0x1(%eax),%edx
  80060e:	89 55 10             	mov    %edx,0x10(%ebp)
  800611:	8a 00                	mov    (%eax),%al
  800613:	0f b6 d8             	movzbl %al,%ebx
  800616:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800619:	83 f8 5b             	cmp    $0x5b,%eax
  80061c:	0f 87 3d 03 00 00    	ja     80095f <vprintfmt+0x3ab>
  800622:	8b 04 85 b8 20 80 00 	mov    0x8020b8(,%eax,4),%eax
  800629:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  80062b:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  80062f:	eb d7                	jmp    800608 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800631:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800635:	eb d1                	jmp    800608 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800637:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  80063e:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800641:	89 d0                	mov    %edx,%eax
  800643:	c1 e0 02             	shl    $0x2,%eax
  800646:	01 d0                	add    %edx,%eax
  800648:	01 c0                	add    %eax,%eax
  80064a:	01 d8                	add    %ebx,%eax
  80064c:	83 e8 30             	sub    $0x30,%eax
  80064f:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800652:	8b 45 10             	mov    0x10(%ebp),%eax
  800655:	8a 00                	mov    (%eax),%al
  800657:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  80065a:	83 fb 2f             	cmp    $0x2f,%ebx
  80065d:	7e 3e                	jle    80069d <vprintfmt+0xe9>
  80065f:	83 fb 39             	cmp    $0x39,%ebx
  800662:	7f 39                	jg     80069d <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800664:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800667:	eb d5                	jmp    80063e <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800669:	8b 45 14             	mov    0x14(%ebp),%eax
  80066c:	83 c0 04             	add    $0x4,%eax
  80066f:	89 45 14             	mov    %eax,0x14(%ebp)
  800672:	8b 45 14             	mov    0x14(%ebp),%eax
  800675:	83 e8 04             	sub    $0x4,%eax
  800678:	8b 00                	mov    (%eax),%eax
  80067a:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  80067d:	eb 1f                	jmp    80069e <vprintfmt+0xea>

		case '.':
			if (width < 0)
  80067f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800683:	79 83                	jns    800608 <vprintfmt+0x54>
				width = 0;
  800685:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  80068c:	e9 77 ff ff ff       	jmp    800608 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800691:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800698:	e9 6b ff ff ff       	jmp    800608 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  80069d:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  80069e:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8006a2:	0f 89 60 ff ff ff    	jns    800608 <vprintfmt+0x54>
				width = precision, precision = -1;
  8006a8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8006ab:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8006ae:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  8006b5:	e9 4e ff ff ff       	jmp    800608 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8006ba:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8006bd:	e9 46 ff ff ff       	jmp    800608 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8006c2:	8b 45 14             	mov    0x14(%ebp),%eax
  8006c5:	83 c0 04             	add    $0x4,%eax
  8006c8:	89 45 14             	mov    %eax,0x14(%ebp)
  8006cb:	8b 45 14             	mov    0x14(%ebp),%eax
  8006ce:	83 e8 04             	sub    $0x4,%eax
  8006d1:	8b 00                	mov    (%eax),%eax
  8006d3:	83 ec 08             	sub    $0x8,%esp
  8006d6:	ff 75 0c             	pushl  0xc(%ebp)
  8006d9:	50                   	push   %eax
  8006da:	8b 45 08             	mov    0x8(%ebp),%eax
  8006dd:	ff d0                	call   *%eax
  8006df:	83 c4 10             	add    $0x10,%esp
			break;
  8006e2:	e9 9b 02 00 00       	jmp    800982 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  8006e7:	8b 45 14             	mov    0x14(%ebp),%eax
  8006ea:	83 c0 04             	add    $0x4,%eax
  8006ed:	89 45 14             	mov    %eax,0x14(%ebp)
  8006f0:	8b 45 14             	mov    0x14(%ebp),%eax
  8006f3:	83 e8 04             	sub    $0x4,%eax
  8006f6:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  8006f8:	85 db                	test   %ebx,%ebx
  8006fa:	79 02                	jns    8006fe <vprintfmt+0x14a>
				err = -err;
  8006fc:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  8006fe:	83 fb 64             	cmp    $0x64,%ebx
  800701:	7f 0b                	jg     80070e <vprintfmt+0x15a>
  800703:	8b 34 9d 00 1f 80 00 	mov    0x801f00(,%ebx,4),%esi
  80070a:	85 f6                	test   %esi,%esi
  80070c:	75 19                	jne    800727 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  80070e:	53                   	push   %ebx
  80070f:	68 a5 20 80 00       	push   $0x8020a5
  800714:	ff 75 0c             	pushl  0xc(%ebp)
  800717:	ff 75 08             	pushl  0x8(%ebp)
  80071a:	e8 70 02 00 00       	call   80098f <printfmt>
  80071f:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800722:	e9 5b 02 00 00       	jmp    800982 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800727:	56                   	push   %esi
  800728:	68 ae 20 80 00       	push   $0x8020ae
  80072d:	ff 75 0c             	pushl  0xc(%ebp)
  800730:	ff 75 08             	pushl  0x8(%ebp)
  800733:	e8 57 02 00 00       	call   80098f <printfmt>
  800738:	83 c4 10             	add    $0x10,%esp
			break;
  80073b:	e9 42 02 00 00       	jmp    800982 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800740:	8b 45 14             	mov    0x14(%ebp),%eax
  800743:	83 c0 04             	add    $0x4,%eax
  800746:	89 45 14             	mov    %eax,0x14(%ebp)
  800749:	8b 45 14             	mov    0x14(%ebp),%eax
  80074c:	83 e8 04             	sub    $0x4,%eax
  80074f:	8b 30                	mov    (%eax),%esi
  800751:	85 f6                	test   %esi,%esi
  800753:	75 05                	jne    80075a <vprintfmt+0x1a6>
				p = "(null)";
  800755:	be b1 20 80 00       	mov    $0x8020b1,%esi
			if (width > 0 && padc != '-')
  80075a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80075e:	7e 6d                	jle    8007cd <vprintfmt+0x219>
  800760:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800764:	74 67                	je     8007cd <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800766:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800769:	83 ec 08             	sub    $0x8,%esp
  80076c:	50                   	push   %eax
  80076d:	56                   	push   %esi
  80076e:	e8 1e 03 00 00       	call   800a91 <strnlen>
  800773:	83 c4 10             	add    $0x10,%esp
  800776:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800779:	eb 16                	jmp    800791 <vprintfmt+0x1dd>
					putch(padc, putdat);
  80077b:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  80077f:	83 ec 08             	sub    $0x8,%esp
  800782:	ff 75 0c             	pushl  0xc(%ebp)
  800785:	50                   	push   %eax
  800786:	8b 45 08             	mov    0x8(%ebp),%eax
  800789:	ff d0                	call   *%eax
  80078b:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  80078e:	ff 4d e4             	decl   -0x1c(%ebp)
  800791:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800795:	7f e4                	jg     80077b <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800797:	eb 34                	jmp    8007cd <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800799:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  80079d:	74 1c                	je     8007bb <vprintfmt+0x207>
  80079f:	83 fb 1f             	cmp    $0x1f,%ebx
  8007a2:	7e 05                	jle    8007a9 <vprintfmt+0x1f5>
  8007a4:	83 fb 7e             	cmp    $0x7e,%ebx
  8007a7:	7e 12                	jle    8007bb <vprintfmt+0x207>
					putch('?', putdat);
  8007a9:	83 ec 08             	sub    $0x8,%esp
  8007ac:	ff 75 0c             	pushl  0xc(%ebp)
  8007af:	6a 3f                	push   $0x3f
  8007b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8007b4:	ff d0                	call   *%eax
  8007b6:	83 c4 10             	add    $0x10,%esp
  8007b9:	eb 0f                	jmp    8007ca <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8007bb:	83 ec 08             	sub    $0x8,%esp
  8007be:	ff 75 0c             	pushl  0xc(%ebp)
  8007c1:	53                   	push   %ebx
  8007c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8007c5:	ff d0                	call   *%eax
  8007c7:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8007ca:	ff 4d e4             	decl   -0x1c(%ebp)
  8007cd:	89 f0                	mov    %esi,%eax
  8007cf:	8d 70 01             	lea    0x1(%eax),%esi
  8007d2:	8a 00                	mov    (%eax),%al
  8007d4:	0f be d8             	movsbl %al,%ebx
  8007d7:	85 db                	test   %ebx,%ebx
  8007d9:	74 24                	je     8007ff <vprintfmt+0x24b>
  8007db:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8007df:	78 b8                	js     800799 <vprintfmt+0x1e5>
  8007e1:	ff 4d e0             	decl   -0x20(%ebp)
  8007e4:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8007e8:	79 af                	jns    800799 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8007ea:	eb 13                	jmp    8007ff <vprintfmt+0x24b>
				putch(' ', putdat);
  8007ec:	83 ec 08             	sub    $0x8,%esp
  8007ef:	ff 75 0c             	pushl  0xc(%ebp)
  8007f2:	6a 20                	push   $0x20
  8007f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8007f7:	ff d0                	call   *%eax
  8007f9:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8007fc:	ff 4d e4             	decl   -0x1c(%ebp)
  8007ff:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800803:	7f e7                	jg     8007ec <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800805:	e9 78 01 00 00       	jmp    800982 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  80080a:	83 ec 08             	sub    $0x8,%esp
  80080d:	ff 75 e8             	pushl  -0x18(%ebp)
  800810:	8d 45 14             	lea    0x14(%ebp),%eax
  800813:	50                   	push   %eax
  800814:	e8 3c fd ff ff       	call   800555 <getint>
  800819:	83 c4 10             	add    $0x10,%esp
  80081c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80081f:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800822:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800825:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800828:	85 d2                	test   %edx,%edx
  80082a:	79 23                	jns    80084f <vprintfmt+0x29b>
				putch('-', putdat);
  80082c:	83 ec 08             	sub    $0x8,%esp
  80082f:	ff 75 0c             	pushl  0xc(%ebp)
  800832:	6a 2d                	push   $0x2d
  800834:	8b 45 08             	mov    0x8(%ebp),%eax
  800837:	ff d0                	call   *%eax
  800839:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  80083c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80083f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800842:	f7 d8                	neg    %eax
  800844:	83 d2 00             	adc    $0x0,%edx
  800847:	f7 da                	neg    %edx
  800849:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80084c:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  80084f:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800856:	e9 bc 00 00 00       	jmp    800917 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  80085b:	83 ec 08             	sub    $0x8,%esp
  80085e:	ff 75 e8             	pushl  -0x18(%ebp)
  800861:	8d 45 14             	lea    0x14(%ebp),%eax
  800864:	50                   	push   %eax
  800865:	e8 84 fc ff ff       	call   8004ee <getuint>
  80086a:	83 c4 10             	add    $0x10,%esp
  80086d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800870:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800873:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80087a:	e9 98 00 00 00       	jmp    800917 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  80087f:	83 ec 08             	sub    $0x8,%esp
  800882:	ff 75 0c             	pushl  0xc(%ebp)
  800885:	6a 58                	push   $0x58
  800887:	8b 45 08             	mov    0x8(%ebp),%eax
  80088a:	ff d0                	call   *%eax
  80088c:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  80088f:	83 ec 08             	sub    $0x8,%esp
  800892:	ff 75 0c             	pushl  0xc(%ebp)
  800895:	6a 58                	push   $0x58
  800897:	8b 45 08             	mov    0x8(%ebp),%eax
  80089a:	ff d0                	call   *%eax
  80089c:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  80089f:	83 ec 08             	sub    $0x8,%esp
  8008a2:	ff 75 0c             	pushl  0xc(%ebp)
  8008a5:	6a 58                	push   $0x58
  8008a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8008aa:	ff d0                	call   *%eax
  8008ac:	83 c4 10             	add    $0x10,%esp
			break;
  8008af:	e9 ce 00 00 00       	jmp    800982 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  8008b4:	83 ec 08             	sub    $0x8,%esp
  8008b7:	ff 75 0c             	pushl  0xc(%ebp)
  8008ba:	6a 30                	push   $0x30
  8008bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8008bf:	ff d0                	call   *%eax
  8008c1:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  8008c4:	83 ec 08             	sub    $0x8,%esp
  8008c7:	ff 75 0c             	pushl  0xc(%ebp)
  8008ca:	6a 78                	push   $0x78
  8008cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8008cf:	ff d0                	call   *%eax
  8008d1:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  8008d4:	8b 45 14             	mov    0x14(%ebp),%eax
  8008d7:	83 c0 04             	add    $0x4,%eax
  8008da:	89 45 14             	mov    %eax,0x14(%ebp)
  8008dd:	8b 45 14             	mov    0x14(%ebp),%eax
  8008e0:	83 e8 04             	sub    $0x4,%eax
  8008e3:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  8008e5:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8008e8:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  8008ef:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  8008f6:	eb 1f                	jmp    800917 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  8008f8:	83 ec 08             	sub    $0x8,%esp
  8008fb:	ff 75 e8             	pushl  -0x18(%ebp)
  8008fe:	8d 45 14             	lea    0x14(%ebp),%eax
  800901:	50                   	push   %eax
  800902:	e8 e7 fb ff ff       	call   8004ee <getuint>
  800907:	83 c4 10             	add    $0x10,%esp
  80090a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80090d:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800910:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800917:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  80091b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80091e:	83 ec 04             	sub    $0x4,%esp
  800921:	52                   	push   %edx
  800922:	ff 75 e4             	pushl  -0x1c(%ebp)
  800925:	50                   	push   %eax
  800926:	ff 75 f4             	pushl  -0xc(%ebp)
  800929:	ff 75 f0             	pushl  -0x10(%ebp)
  80092c:	ff 75 0c             	pushl  0xc(%ebp)
  80092f:	ff 75 08             	pushl  0x8(%ebp)
  800932:	e8 00 fb ff ff       	call   800437 <printnum>
  800937:	83 c4 20             	add    $0x20,%esp
			break;
  80093a:	eb 46                	jmp    800982 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  80093c:	83 ec 08             	sub    $0x8,%esp
  80093f:	ff 75 0c             	pushl  0xc(%ebp)
  800942:	53                   	push   %ebx
  800943:	8b 45 08             	mov    0x8(%ebp),%eax
  800946:	ff d0                	call   *%eax
  800948:	83 c4 10             	add    $0x10,%esp
			break;
  80094b:	eb 35                	jmp    800982 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  80094d:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  800954:	eb 2c                	jmp    800982 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800956:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  80095d:	eb 23                	jmp    800982 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  80095f:	83 ec 08             	sub    $0x8,%esp
  800962:	ff 75 0c             	pushl  0xc(%ebp)
  800965:	6a 25                	push   $0x25
  800967:	8b 45 08             	mov    0x8(%ebp),%eax
  80096a:	ff d0                	call   *%eax
  80096c:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  80096f:	ff 4d 10             	decl   0x10(%ebp)
  800972:	eb 03                	jmp    800977 <vprintfmt+0x3c3>
  800974:	ff 4d 10             	decl   0x10(%ebp)
  800977:	8b 45 10             	mov    0x10(%ebp),%eax
  80097a:	48                   	dec    %eax
  80097b:	8a 00                	mov    (%eax),%al
  80097d:	3c 25                	cmp    $0x25,%al
  80097f:	75 f3                	jne    800974 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  800981:	90                   	nop
		}
	}
  800982:	e9 35 fc ff ff       	jmp    8005bc <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  800987:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  800988:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80098b:	5b                   	pop    %ebx
  80098c:	5e                   	pop    %esi
  80098d:	5d                   	pop    %ebp
  80098e:	c3                   	ret    

0080098f <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  80098f:	55                   	push   %ebp
  800990:	89 e5                	mov    %esp,%ebp
  800992:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  800995:	8d 45 10             	lea    0x10(%ebp),%eax
  800998:	83 c0 04             	add    $0x4,%eax
  80099b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  80099e:	8b 45 10             	mov    0x10(%ebp),%eax
  8009a1:	ff 75 f4             	pushl  -0xc(%ebp)
  8009a4:	50                   	push   %eax
  8009a5:	ff 75 0c             	pushl  0xc(%ebp)
  8009a8:	ff 75 08             	pushl  0x8(%ebp)
  8009ab:	e8 04 fc ff ff       	call   8005b4 <vprintfmt>
  8009b0:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  8009b3:	90                   	nop
  8009b4:	c9                   	leave  
  8009b5:	c3                   	ret    

008009b6 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  8009b6:	55                   	push   %ebp
  8009b7:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  8009b9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8009bc:	8b 40 08             	mov    0x8(%eax),%eax
  8009bf:	8d 50 01             	lea    0x1(%eax),%edx
  8009c2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8009c5:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  8009c8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8009cb:	8b 10                	mov    (%eax),%edx
  8009cd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8009d0:	8b 40 04             	mov    0x4(%eax),%eax
  8009d3:	39 c2                	cmp    %eax,%edx
  8009d5:	73 12                	jae    8009e9 <sprintputch+0x33>
		*b->buf++ = ch;
  8009d7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8009da:	8b 00                	mov    (%eax),%eax
  8009dc:	8d 48 01             	lea    0x1(%eax),%ecx
  8009df:	8b 55 0c             	mov    0xc(%ebp),%edx
  8009e2:	89 0a                	mov    %ecx,(%edx)
  8009e4:	8b 55 08             	mov    0x8(%ebp),%edx
  8009e7:	88 10                	mov    %dl,(%eax)
}
  8009e9:	90                   	nop
  8009ea:	5d                   	pop    %ebp
  8009eb:	c3                   	ret    

008009ec <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  8009ec:	55                   	push   %ebp
  8009ed:	89 e5                	mov    %esp,%ebp
  8009ef:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  8009f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8009f5:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8009f8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8009fb:	8d 50 ff             	lea    -0x1(%eax),%edx
  8009fe:	8b 45 08             	mov    0x8(%ebp),%eax
  800a01:	01 d0                	add    %edx,%eax
  800a03:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a06:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800a0d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800a11:	74 06                	je     800a19 <vsnprintf+0x2d>
  800a13:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800a17:	7f 07                	jg     800a20 <vsnprintf+0x34>
		return -E_INVAL;
  800a19:	b8 03 00 00 00       	mov    $0x3,%eax
  800a1e:	eb 20                	jmp    800a40 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800a20:	ff 75 14             	pushl  0x14(%ebp)
  800a23:	ff 75 10             	pushl  0x10(%ebp)
  800a26:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800a29:	50                   	push   %eax
  800a2a:	68 b6 09 80 00       	push   $0x8009b6
  800a2f:	e8 80 fb ff ff       	call   8005b4 <vprintfmt>
  800a34:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800a37:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800a3a:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800a3d:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800a40:	c9                   	leave  
  800a41:	c3                   	ret    

00800a42 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800a42:	55                   	push   %ebp
  800a43:	89 e5                	mov    %esp,%ebp
  800a45:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800a48:	8d 45 10             	lea    0x10(%ebp),%eax
  800a4b:	83 c0 04             	add    $0x4,%eax
  800a4e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800a51:	8b 45 10             	mov    0x10(%ebp),%eax
  800a54:	ff 75 f4             	pushl  -0xc(%ebp)
  800a57:	50                   	push   %eax
  800a58:	ff 75 0c             	pushl  0xc(%ebp)
  800a5b:	ff 75 08             	pushl  0x8(%ebp)
  800a5e:	e8 89 ff ff ff       	call   8009ec <vsnprintf>
  800a63:	83 c4 10             	add    $0x10,%esp
  800a66:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800a69:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800a6c:	c9                   	leave  
  800a6d:	c3                   	ret    

00800a6e <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800a6e:	55                   	push   %ebp
  800a6f:	89 e5                	mov    %esp,%ebp
  800a71:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800a74:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800a7b:	eb 06                	jmp    800a83 <strlen+0x15>
		n++;
  800a7d:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800a80:	ff 45 08             	incl   0x8(%ebp)
  800a83:	8b 45 08             	mov    0x8(%ebp),%eax
  800a86:	8a 00                	mov    (%eax),%al
  800a88:	84 c0                	test   %al,%al
  800a8a:	75 f1                	jne    800a7d <strlen+0xf>
		n++;
	return n;
  800a8c:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800a8f:	c9                   	leave  
  800a90:	c3                   	ret    

00800a91 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800a91:	55                   	push   %ebp
  800a92:	89 e5                	mov    %esp,%ebp
  800a94:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800a97:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800a9e:	eb 09                	jmp    800aa9 <strnlen+0x18>
		n++;
  800aa0:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800aa3:	ff 45 08             	incl   0x8(%ebp)
  800aa6:	ff 4d 0c             	decl   0xc(%ebp)
  800aa9:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800aad:	74 09                	je     800ab8 <strnlen+0x27>
  800aaf:	8b 45 08             	mov    0x8(%ebp),%eax
  800ab2:	8a 00                	mov    (%eax),%al
  800ab4:	84 c0                	test   %al,%al
  800ab6:	75 e8                	jne    800aa0 <strnlen+0xf>
		n++;
	return n;
  800ab8:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800abb:	c9                   	leave  
  800abc:	c3                   	ret    

00800abd <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800abd:	55                   	push   %ebp
  800abe:	89 e5                	mov    %esp,%ebp
  800ac0:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800ac3:	8b 45 08             	mov    0x8(%ebp),%eax
  800ac6:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800ac9:	90                   	nop
  800aca:	8b 45 08             	mov    0x8(%ebp),%eax
  800acd:	8d 50 01             	lea    0x1(%eax),%edx
  800ad0:	89 55 08             	mov    %edx,0x8(%ebp)
  800ad3:	8b 55 0c             	mov    0xc(%ebp),%edx
  800ad6:	8d 4a 01             	lea    0x1(%edx),%ecx
  800ad9:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800adc:	8a 12                	mov    (%edx),%dl
  800ade:	88 10                	mov    %dl,(%eax)
  800ae0:	8a 00                	mov    (%eax),%al
  800ae2:	84 c0                	test   %al,%al
  800ae4:	75 e4                	jne    800aca <strcpy+0xd>
		/* do nothing */;
	return ret;
  800ae6:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800ae9:	c9                   	leave  
  800aea:	c3                   	ret    

00800aeb <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800aeb:	55                   	push   %ebp
  800aec:	89 e5                	mov    %esp,%ebp
  800aee:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800af1:	8b 45 08             	mov    0x8(%ebp),%eax
  800af4:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800af7:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800afe:	eb 1f                	jmp    800b1f <strncpy+0x34>
		*dst++ = *src;
  800b00:	8b 45 08             	mov    0x8(%ebp),%eax
  800b03:	8d 50 01             	lea    0x1(%eax),%edx
  800b06:	89 55 08             	mov    %edx,0x8(%ebp)
  800b09:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b0c:	8a 12                	mov    (%edx),%dl
  800b0e:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800b10:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b13:	8a 00                	mov    (%eax),%al
  800b15:	84 c0                	test   %al,%al
  800b17:	74 03                	je     800b1c <strncpy+0x31>
			src++;
  800b19:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800b1c:	ff 45 fc             	incl   -0x4(%ebp)
  800b1f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800b22:	3b 45 10             	cmp    0x10(%ebp),%eax
  800b25:	72 d9                	jb     800b00 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800b27:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800b2a:	c9                   	leave  
  800b2b:	c3                   	ret    

00800b2c <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800b2c:	55                   	push   %ebp
  800b2d:	89 e5                	mov    %esp,%ebp
  800b2f:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800b32:	8b 45 08             	mov    0x8(%ebp),%eax
  800b35:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800b38:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800b3c:	74 30                	je     800b6e <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800b3e:	eb 16                	jmp    800b56 <strlcpy+0x2a>
			*dst++ = *src++;
  800b40:	8b 45 08             	mov    0x8(%ebp),%eax
  800b43:	8d 50 01             	lea    0x1(%eax),%edx
  800b46:	89 55 08             	mov    %edx,0x8(%ebp)
  800b49:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b4c:	8d 4a 01             	lea    0x1(%edx),%ecx
  800b4f:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800b52:	8a 12                	mov    (%edx),%dl
  800b54:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800b56:	ff 4d 10             	decl   0x10(%ebp)
  800b59:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800b5d:	74 09                	je     800b68 <strlcpy+0x3c>
  800b5f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b62:	8a 00                	mov    (%eax),%al
  800b64:	84 c0                	test   %al,%al
  800b66:	75 d8                	jne    800b40 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800b68:	8b 45 08             	mov    0x8(%ebp),%eax
  800b6b:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800b6e:	8b 55 08             	mov    0x8(%ebp),%edx
  800b71:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800b74:	29 c2                	sub    %eax,%edx
  800b76:	89 d0                	mov    %edx,%eax
}
  800b78:	c9                   	leave  
  800b79:	c3                   	ret    

00800b7a <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800b7a:	55                   	push   %ebp
  800b7b:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800b7d:	eb 06                	jmp    800b85 <strcmp+0xb>
		p++, q++;
  800b7f:	ff 45 08             	incl   0x8(%ebp)
  800b82:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800b85:	8b 45 08             	mov    0x8(%ebp),%eax
  800b88:	8a 00                	mov    (%eax),%al
  800b8a:	84 c0                	test   %al,%al
  800b8c:	74 0e                	je     800b9c <strcmp+0x22>
  800b8e:	8b 45 08             	mov    0x8(%ebp),%eax
  800b91:	8a 10                	mov    (%eax),%dl
  800b93:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b96:	8a 00                	mov    (%eax),%al
  800b98:	38 c2                	cmp    %al,%dl
  800b9a:	74 e3                	je     800b7f <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800b9c:	8b 45 08             	mov    0x8(%ebp),%eax
  800b9f:	8a 00                	mov    (%eax),%al
  800ba1:	0f b6 d0             	movzbl %al,%edx
  800ba4:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ba7:	8a 00                	mov    (%eax),%al
  800ba9:	0f b6 c0             	movzbl %al,%eax
  800bac:	29 c2                	sub    %eax,%edx
  800bae:	89 d0                	mov    %edx,%eax
}
  800bb0:	5d                   	pop    %ebp
  800bb1:	c3                   	ret    

00800bb2 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800bb2:	55                   	push   %ebp
  800bb3:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800bb5:	eb 09                	jmp    800bc0 <strncmp+0xe>
		n--, p++, q++;
  800bb7:	ff 4d 10             	decl   0x10(%ebp)
  800bba:	ff 45 08             	incl   0x8(%ebp)
  800bbd:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800bc0:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800bc4:	74 17                	je     800bdd <strncmp+0x2b>
  800bc6:	8b 45 08             	mov    0x8(%ebp),%eax
  800bc9:	8a 00                	mov    (%eax),%al
  800bcb:	84 c0                	test   %al,%al
  800bcd:	74 0e                	je     800bdd <strncmp+0x2b>
  800bcf:	8b 45 08             	mov    0x8(%ebp),%eax
  800bd2:	8a 10                	mov    (%eax),%dl
  800bd4:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bd7:	8a 00                	mov    (%eax),%al
  800bd9:	38 c2                	cmp    %al,%dl
  800bdb:	74 da                	je     800bb7 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800bdd:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800be1:	75 07                	jne    800bea <strncmp+0x38>
		return 0;
  800be3:	b8 00 00 00 00       	mov    $0x0,%eax
  800be8:	eb 14                	jmp    800bfe <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800bea:	8b 45 08             	mov    0x8(%ebp),%eax
  800bed:	8a 00                	mov    (%eax),%al
  800bef:	0f b6 d0             	movzbl %al,%edx
  800bf2:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bf5:	8a 00                	mov    (%eax),%al
  800bf7:	0f b6 c0             	movzbl %al,%eax
  800bfa:	29 c2                	sub    %eax,%edx
  800bfc:	89 d0                	mov    %edx,%eax
}
  800bfe:	5d                   	pop    %ebp
  800bff:	c3                   	ret    

00800c00 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800c00:	55                   	push   %ebp
  800c01:	89 e5                	mov    %esp,%ebp
  800c03:	83 ec 04             	sub    $0x4,%esp
  800c06:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c09:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800c0c:	eb 12                	jmp    800c20 <strchr+0x20>
		if (*s == c)
  800c0e:	8b 45 08             	mov    0x8(%ebp),%eax
  800c11:	8a 00                	mov    (%eax),%al
  800c13:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800c16:	75 05                	jne    800c1d <strchr+0x1d>
			return (char *) s;
  800c18:	8b 45 08             	mov    0x8(%ebp),%eax
  800c1b:	eb 11                	jmp    800c2e <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800c1d:	ff 45 08             	incl   0x8(%ebp)
  800c20:	8b 45 08             	mov    0x8(%ebp),%eax
  800c23:	8a 00                	mov    (%eax),%al
  800c25:	84 c0                	test   %al,%al
  800c27:	75 e5                	jne    800c0e <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800c29:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800c2e:	c9                   	leave  
  800c2f:	c3                   	ret    

00800c30 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800c30:	55                   	push   %ebp
  800c31:	89 e5                	mov    %esp,%ebp
  800c33:	83 ec 04             	sub    $0x4,%esp
  800c36:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c39:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800c3c:	eb 0d                	jmp    800c4b <strfind+0x1b>
		if (*s == c)
  800c3e:	8b 45 08             	mov    0x8(%ebp),%eax
  800c41:	8a 00                	mov    (%eax),%al
  800c43:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800c46:	74 0e                	je     800c56 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800c48:	ff 45 08             	incl   0x8(%ebp)
  800c4b:	8b 45 08             	mov    0x8(%ebp),%eax
  800c4e:	8a 00                	mov    (%eax),%al
  800c50:	84 c0                	test   %al,%al
  800c52:	75 ea                	jne    800c3e <strfind+0xe>
  800c54:	eb 01                	jmp    800c57 <strfind+0x27>
		if (*s == c)
			break;
  800c56:	90                   	nop
	return (char *) s;
  800c57:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800c5a:	c9                   	leave  
  800c5b:	c3                   	ret    

00800c5c <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800c5c:	55                   	push   %ebp
  800c5d:	89 e5                	mov    %esp,%ebp
  800c5f:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800c62:	8b 45 08             	mov    0x8(%ebp),%eax
  800c65:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800c68:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800c6c:	76 63                	jbe    800cd1 <memset+0x75>
		uint64 data_block = c;
  800c6e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c71:	99                   	cltd   
  800c72:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c75:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800c78:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c7b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c7e:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800c82:	c1 e0 08             	shl    $0x8,%eax
  800c85:	09 45 f0             	or     %eax,-0x10(%ebp)
  800c88:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800c8b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c8e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c91:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800c95:	c1 e0 10             	shl    $0x10,%eax
  800c98:	09 45 f0             	or     %eax,-0x10(%ebp)
  800c9b:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800c9e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ca1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800ca4:	89 c2                	mov    %eax,%edx
  800ca6:	b8 00 00 00 00       	mov    $0x0,%eax
  800cab:	09 45 f0             	or     %eax,-0x10(%ebp)
  800cae:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800cb1:	eb 18                	jmp    800ccb <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800cb3:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800cb6:	8d 41 08             	lea    0x8(%ecx),%eax
  800cb9:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800cbc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800cbf:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800cc2:	89 01                	mov    %eax,(%ecx)
  800cc4:	89 51 04             	mov    %edx,0x4(%ecx)
  800cc7:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800ccb:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800ccf:	77 e2                	ja     800cb3 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800cd1:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800cd5:	74 23                	je     800cfa <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800cd7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800cda:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800cdd:	eb 0e                	jmp    800ced <memset+0x91>
			*p8++ = (uint8)c;
  800cdf:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800ce2:	8d 50 01             	lea    0x1(%eax),%edx
  800ce5:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800ce8:	8b 55 0c             	mov    0xc(%ebp),%edx
  800ceb:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800ced:	8b 45 10             	mov    0x10(%ebp),%eax
  800cf0:	8d 50 ff             	lea    -0x1(%eax),%edx
  800cf3:	89 55 10             	mov    %edx,0x10(%ebp)
  800cf6:	85 c0                	test   %eax,%eax
  800cf8:	75 e5                	jne    800cdf <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800cfa:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800cfd:	c9                   	leave  
  800cfe:	c3                   	ret    

00800cff <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800cff:	55                   	push   %ebp
  800d00:	89 e5                	mov    %esp,%ebp
  800d02:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800d05:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d08:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800d0b:	8b 45 08             	mov    0x8(%ebp),%eax
  800d0e:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800d11:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800d15:	76 24                	jbe    800d3b <memcpy+0x3c>
		while(n >= 8){
  800d17:	eb 1c                	jmp    800d35 <memcpy+0x36>
			*d64 = *s64;
  800d19:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d1c:	8b 50 04             	mov    0x4(%eax),%edx
  800d1f:	8b 00                	mov    (%eax),%eax
  800d21:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  800d24:	89 01                	mov    %eax,(%ecx)
  800d26:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  800d29:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  800d2d:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  800d31:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  800d35:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800d39:	77 de                	ja     800d19 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  800d3b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800d3f:	74 31                	je     800d72 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  800d41:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d44:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  800d47:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800d4a:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  800d4d:	eb 16                	jmp    800d65 <memcpy+0x66>
			*d8++ = *s8++;
  800d4f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d52:	8d 50 01             	lea    0x1(%eax),%edx
  800d55:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800d58:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d5b:	8d 4a 01             	lea    0x1(%edx),%ecx
  800d5e:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  800d61:	8a 12                	mov    (%edx),%dl
  800d63:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  800d65:	8b 45 10             	mov    0x10(%ebp),%eax
  800d68:	8d 50 ff             	lea    -0x1(%eax),%edx
  800d6b:	89 55 10             	mov    %edx,0x10(%ebp)
  800d6e:	85 c0                	test   %eax,%eax
  800d70:	75 dd                	jne    800d4f <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  800d72:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800d75:	c9                   	leave  
  800d76:	c3                   	ret    

00800d77 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  800d77:	55                   	push   %ebp
  800d78:	89 e5                	mov    %esp,%ebp
  800d7a:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  800d7d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d80:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  800d83:	8b 45 08             	mov    0x8(%ebp),%eax
  800d86:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  800d89:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d8c:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800d8f:	73 50                	jae    800de1 <memmove+0x6a>
  800d91:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800d94:	8b 45 10             	mov    0x10(%ebp),%eax
  800d97:	01 d0                	add    %edx,%eax
  800d99:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800d9c:	76 43                	jbe    800de1 <memmove+0x6a>
		s += n;
  800d9e:	8b 45 10             	mov    0x10(%ebp),%eax
  800da1:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  800da4:	8b 45 10             	mov    0x10(%ebp),%eax
  800da7:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  800daa:	eb 10                	jmp    800dbc <memmove+0x45>
			*--d = *--s;
  800dac:	ff 4d f8             	decl   -0x8(%ebp)
  800daf:	ff 4d fc             	decl   -0x4(%ebp)
  800db2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800db5:	8a 10                	mov    (%eax),%dl
  800db7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800dba:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  800dbc:	8b 45 10             	mov    0x10(%ebp),%eax
  800dbf:	8d 50 ff             	lea    -0x1(%eax),%edx
  800dc2:	89 55 10             	mov    %edx,0x10(%ebp)
  800dc5:	85 c0                	test   %eax,%eax
  800dc7:	75 e3                	jne    800dac <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  800dc9:	eb 23                	jmp    800dee <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  800dcb:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800dce:	8d 50 01             	lea    0x1(%eax),%edx
  800dd1:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800dd4:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800dd7:	8d 4a 01             	lea    0x1(%edx),%ecx
  800dda:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  800ddd:	8a 12                	mov    (%edx),%dl
  800ddf:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  800de1:	8b 45 10             	mov    0x10(%ebp),%eax
  800de4:	8d 50 ff             	lea    -0x1(%eax),%edx
  800de7:	89 55 10             	mov    %edx,0x10(%ebp)
  800dea:	85 c0                	test   %eax,%eax
  800dec:	75 dd                	jne    800dcb <memmove+0x54>
			*d++ = *s++;

	return dst;
  800dee:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800df1:	c9                   	leave  
  800df2:	c3                   	ret    

00800df3 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  800df3:	55                   	push   %ebp
  800df4:	89 e5                	mov    %esp,%ebp
  800df6:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  800df9:	8b 45 08             	mov    0x8(%ebp),%eax
  800dfc:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  800dff:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e02:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  800e05:	eb 2a                	jmp    800e31 <memcmp+0x3e>
		if (*s1 != *s2)
  800e07:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e0a:	8a 10                	mov    (%eax),%dl
  800e0c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e0f:	8a 00                	mov    (%eax),%al
  800e11:	38 c2                	cmp    %al,%dl
  800e13:	74 16                	je     800e2b <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  800e15:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e18:	8a 00                	mov    (%eax),%al
  800e1a:	0f b6 d0             	movzbl %al,%edx
  800e1d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e20:	8a 00                	mov    (%eax),%al
  800e22:	0f b6 c0             	movzbl %al,%eax
  800e25:	29 c2                	sub    %eax,%edx
  800e27:	89 d0                	mov    %edx,%eax
  800e29:	eb 18                	jmp    800e43 <memcmp+0x50>
		s1++, s2++;
  800e2b:	ff 45 fc             	incl   -0x4(%ebp)
  800e2e:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  800e31:	8b 45 10             	mov    0x10(%ebp),%eax
  800e34:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e37:	89 55 10             	mov    %edx,0x10(%ebp)
  800e3a:	85 c0                	test   %eax,%eax
  800e3c:	75 c9                	jne    800e07 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  800e3e:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800e43:	c9                   	leave  
  800e44:	c3                   	ret    

00800e45 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  800e45:	55                   	push   %ebp
  800e46:	89 e5                	mov    %esp,%ebp
  800e48:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  800e4b:	8b 55 08             	mov    0x8(%ebp),%edx
  800e4e:	8b 45 10             	mov    0x10(%ebp),%eax
  800e51:	01 d0                	add    %edx,%eax
  800e53:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  800e56:	eb 15                	jmp    800e6d <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  800e58:	8b 45 08             	mov    0x8(%ebp),%eax
  800e5b:	8a 00                	mov    (%eax),%al
  800e5d:	0f b6 d0             	movzbl %al,%edx
  800e60:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e63:	0f b6 c0             	movzbl %al,%eax
  800e66:	39 c2                	cmp    %eax,%edx
  800e68:	74 0d                	je     800e77 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  800e6a:	ff 45 08             	incl   0x8(%ebp)
  800e6d:	8b 45 08             	mov    0x8(%ebp),%eax
  800e70:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  800e73:	72 e3                	jb     800e58 <memfind+0x13>
  800e75:	eb 01                	jmp    800e78 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  800e77:	90                   	nop
	return (void *) s;
  800e78:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800e7b:	c9                   	leave  
  800e7c:	c3                   	ret    

00800e7d <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  800e7d:	55                   	push   %ebp
  800e7e:	89 e5                	mov    %esp,%ebp
  800e80:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  800e83:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  800e8a:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  800e91:	eb 03                	jmp    800e96 <strtol+0x19>
		s++;
  800e93:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  800e96:	8b 45 08             	mov    0x8(%ebp),%eax
  800e99:	8a 00                	mov    (%eax),%al
  800e9b:	3c 20                	cmp    $0x20,%al
  800e9d:	74 f4                	je     800e93 <strtol+0x16>
  800e9f:	8b 45 08             	mov    0x8(%ebp),%eax
  800ea2:	8a 00                	mov    (%eax),%al
  800ea4:	3c 09                	cmp    $0x9,%al
  800ea6:	74 eb                	je     800e93 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  800ea8:	8b 45 08             	mov    0x8(%ebp),%eax
  800eab:	8a 00                	mov    (%eax),%al
  800ead:	3c 2b                	cmp    $0x2b,%al
  800eaf:	75 05                	jne    800eb6 <strtol+0x39>
		s++;
  800eb1:	ff 45 08             	incl   0x8(%ebp)
  800eb4:	eb 13                	jmp    800ec9 <strtol+0x4c>
	else if (*s == '-')
  800eb6:	8b 45 08             	mov    0x8(%ebp),%eax
  800eb9:	8a 00                	mov    (%eax),%al
  800ebb:	3c 2d                	cmp    $0x2d,%al
  800ebd:	75 0a                	jne    800ec9 <strtol+0x4c>
		s++, neg = 1;
  800ebf:	ff 45 08             	incl   0x8(%ebp)
  800ec2:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  800ec9:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ecd:	74 06                	je     800ed5 <strtol+0x58>
  800ecf:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  800ed3:	75 20                	jne    800ef5 <strtol+0x78>
  800ed5:	8b 45 08             	mov    0x8(%ebp),%eax
  800ed8:	8a 00                	mov    (%eax),%al
  800eda:	3c 30                	cmp    $0x30,%al
  800edc:	75 17                	jne    800ef5 <strtol+0x78>
  800ede:	8b 45 08             	mov    0x8(%ebp),%eax
  800ee1:	40                   	inc    %eax
  800ee2:	8a 00                	mov    (%eax),%al
  800ee4:	3c 78                	cmp    $0x78,%al
  800ee6:	75 0d                	jne    800ef5 <strtol+0x78>
		s += 2, base = 16;
  800ee8:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  800eec:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  800ef3:	eb 28                	jmp    800f1d <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  800ef5:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ef9:	75 15                	jne    800f10 <strtol+0x93>
  800efb:	8b 45 08             	mov    0x8(%ebp),%eax
  800efe:	8a 00                	mov    (%eax),%al
  800f00:	3c 30                	cmp    $0x30,%al
  800f02:	75 0c                	jne    800f10 <strtol+0x93>
		s++, base = 8;
  800f04:	ff 45 08             	incl   0x8(%ebp)
  800f07:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  800f0e:	eb 0d                	jmp    800f1d <strtol+0xa0>
	else if (base == 0)
  800f10:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f14:	75 07                	jne    800f1d <strtol+0xa0>
		base = 10;
  800f16:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  800f1d:	8b 45 08             	mov    0x8(%ebp),%eax
  800f20:	8a 00                	mov    (%eax),%al
  800f22:	3c 2f                	cmp    $0x2f,%al
  800f24:	7e 19                	jle    800f3f <strtol+0xc2>
  800f26:	8b 45 08             	mov    0x8(%ebp),%eax
  800f29:	8a 00                	mov    (%eax),%al
  800f2b:	3c 39                	cmp    $0x39,%al
  800f2d:	7f 10                	jg     800f3f <strtol+0xc2>
			dig = *s - '0';
  800f2f:	8b 45 08             	mov    0x8(%ebp),%eax
  800f32:	8a 00                	mov    (%eax),%al
  800f34:	0f be c0             	movsbl %al,%eax
  800f37:	83 e8 30             	sub    $0x30,%eax
  800f3a:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800f3d:	eb 42                	jmp    800f81 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  800f3f:	8b 45 08             	mov    0x8(%ebp),%eax
  800f42:	8a 00                	mov    (%eax),%al
  800f44:	3c 60                	cmp    $0x60,%al
  800f46:	7e 19                	jle    800f61 <strtol+0xe4>
  800f48:	8b 45 08             	mov    0x8(%ebp),%eax
  800f4b:	8a 00                	mov    (%eax),%al
  800f4d:	3c 7a                	cmp    $0x7a,%al
  800f4f:	7f 10                	jg     800f61 <strtol+0xe4>
			dig = *s - 'a' + 10;
  800f51:	8b 45 08             	mov    0x8(%ebp),%eax
  800f54:	8a 00                	mov    (%eax),%al
  800f56:	0f be c0             	movsbl %al,%eax
  800f59:	83 e8 57             	sub    $0x57,%eax
  800f5c:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800f5f:	eb 20                	jmp    800f81 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  800f61:	8b 45 08             	mov    0x8(%ebp),%eax
  800f64:	8a 00                	mov    (%eax),%al
  800f66:	3c 40                	cmp    $0x40,%al
  800f68:	7e 39                	jle    800fa3 <strtol+0x126>
  800f6a:	8b 45 08             	mov    0x8(%ebp),%eax
  800f6d:	8a 00                	mov    (%eax),%al
  800f6f:	3c 5a                	cmp    $0x5a,%al
  800f71:	7f 30                	jg     800fa3 <strtol+0x126>
			dig = *s - 'A' + 10;
  800f73:	8b 45 08             	mov    0x8(%ebp),%eax
  800f76:	8a 00                	mov    (%eax),%al
  800f78:	0f be c0             	movsbl %al,%eax
  800f7b:	83 e8 37             	sub    $0x37,%eax
  800f7e:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  800f81:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800f84:	3b 45 10             	cmp    0x10(%ebp),%eax
  800f87:	7d 19                	jge    800fa2 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  800f89:	ff 45 08             	incl   0x8(%ebp)
  800f8c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800f8f:	0f af 45 10          	imul   0x10(%ebp),%eax
  800f93:	89 c2                	mov    %eax,%edx
  800f95:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800f98:	01 d0                	add    %edx,%eax
  800f9a:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  800f9d:	e9 7b ff ff ff       	jmp    800f1d <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  800fa2:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  800fa3:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800fa7:	74 08                	je     800fb1 <strtol+0x134>
		*endptr = (char *) s;
  800fa9:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fac:	8b 55 08             	mov    0x8(%ebp),%edx
  800faf:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  800fb1:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  800fb5:	74 07                	je     800fbe <strtol+0x141>
  800fb7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800fba:	f7 d8                	neg    %eax
  800fbc:	eb 03                	jmp    800fc1 <strtol+0x144>
  800fbe:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800fc1:	c9                   	leave  
  800fc2:	c3                   	ret    

00800fc3 <ltostr>:

void
ltostr(long value, char *str)
{
  800fc3:	55                   	push   %ebp
  800fc4:	89 e5                	mov    %esp,%ebp
  800fc6:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  800fc9:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  800fd0:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  800fd7:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800fdb:	79 13                	jns    800ff0 <ltostr+0x2d>
	{
		neg = 1;
  800fdd:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  800fe4:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fe7:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  800fea:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  800fed:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  800ff0:	8b 45 08             	mov    0x8(%ebp),%eax
  800ff3:	b9 0a 00 00 00       	mov    $0xa,%ecx
  800ff8:	99                   	cltd   
  800ff9:	f7 f9                	idiv   %ecx
  800ffb:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  800ffe:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801001:	8d 50 01             	lea    0x1(%eax),%edx
  801004:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801007:	89 c2                	mov    %eax,%edx
  801009:	8b 45 0c             	mov    0xc(%ebp),%eax
  80100c:	01 d0                	add    %edx,%eax
  80100e:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801011:	83 c2 30             	add    $0x30,%edx
  801014:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801016:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801019:	b8 67 66 66 66       	mov    $0x66666667,%eax
  80101e:	f7 e9                	imul   %ecx
  801020:	c1 fa 02             	sar    $0x2,%edx
  801023:	89 c8                	mov    %ecx,%eax
  801025:	c1 f8 1f             	sar    $0x1f,%eax
  801028:	29 c2                	sub    %eax,%edx
  80102a:	89 d0                	mov    %edx,%eax
  80102c:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  80102f:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801033:	75 bb                	jne    800ff0 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801035:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  80103c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80103f:	48                   	dec    %eax
  801040:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801043:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801047:	74 3d                	je     801086 <ltostr+0xc3>
		start = 1 ;
  801049:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801050:	eb 34                	jmp    801086 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801052:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801055:	8b 45 0c             	mov    0xc(%ebp),%eax
  801058:	01 d0                	add    %edx,%eax
  80105a:	8a 00                	mov    (%eax),%al
  80105c:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  80105f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801062:	8b 45 0c             	mov    0xc(%ebp),%eax
  801065:	01 c2                	add    %eax,%edx
  801067:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  80106a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80106d:	01 c8                	add    %ecx,%eax
  80106f:	8a 00                	mov    (%eax),%al
  801071:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801073:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801076:	8b 45 0c             	mov    0xc(%ebp),%eax
  801079:	01 c2                	add    %eax,%edx
  80107b:	8a 45 eb             	mov    -0x15(%ebp),%al
  80107e:	88 02                	mov    %al,(%edx)
		start++ ;
  801080:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801083:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801086:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801089:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80108c:	7c c4                	jl     801052 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  80108e:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801091:	8b 45 0c             	mov    0xc(%ebp),%eax
  801094:	01 d0                	add    %edx,%eax
  801096:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801099:	90                   	nop
  80109a:	c9                   	leave  
  80109b:	c3                   	ret    

0080109c <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  80109c:	55                   	push   %ebp
  80109d:	89 e5                	mov    %esp,%ebp
  80109f:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  8010a2:	ff 75 08             	pushl  0x8(%ebp)
  8010a5:	e8 c4 f9 ff ff       	call   800a6e <strlen>
  8010aa:	83 c4 04             	add    $0x4,%esp
  8010ad:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  8010b0:	ff 75 0c             	pushl  0xc(%ebp)
  8010b3:	e8 b6 f9 ff ff       	call   800a6e <strlen>
  8010b8:	83 c4 04             	add    $0x4,%esp
  8010bb:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  8010be:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8010c5:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8010cc:	eb 17                	jmp    8010e5 <strcconcat+0x49>
		final[s] = str1[s] ;
  8010ce:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8010d1:	8b 45 10             	mov    0x10(%ebp),%eax
  8010d4:	01 c2                	add    %eax,%edx
  8010d6:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8010d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8010dc:	01 c8                	add    %ecx,%eax
  8010de:	8a 00                	mov    (%eax),%al
  8010e0:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  8010e2:	ff 45 fc             	incl   -0x4(%ebp)
  8010e5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8010e8:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8010eb:	7c e1                	jl     8010ce <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  8010ed:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  8010f4:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8010fb:	eb 1f                	jmp    80111c <strcconcat+0x80>
		final[s++] = str2[i] ;
  8010fd:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801100:	8d 50 01             	lea    0x1(%eax),%edx
  801103:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801106:	89 c2                	mov    %eax,%edx
  801108:	8b 45 10             	mov    0x10(%ebp),%eax
  80110b:	01 c2                	add    %eax,%edx
  80110d:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801110:	8b 45 0c             	mov    0xc(%ebp),%eax
  801113:	01 c8                	add    %ecx,%eax
  801115:	8a 00                	mov    (%eax),%al
  801117:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801119:	ff 45 f8             	incl   -0x8(%ebp)
  80111c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80111f:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801122:	7c d9                	jl     8010fd <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801124:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801127:	8b 45 10             	mov    0x10(%ebp),%eax
  80112a:	01 d0                	add    %edx,%eax
  80112c:	c6 00 00             	movb   $0x0,(%eax)
}
  80112f:	90                   	nop
  801130:	c9                   	leave  
  801131:	c3                   	ret    

00801132 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801132:	55                   	push   %ebp
  801133:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801135:	8b 45 14             	mov    0x14(%ebp),%eax
  801138:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  80113e:	8b 45 14             	mov    0x14(%ebp),%eax
  801141:	8b 00                	mov    (%eax),%eax
  801143:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80114a:	8b 45 10             	mov    0x10(%ebp),%eax
  80114d:	01 d0                	add    %edx,%eax
  80114f:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801155:	eb 0c                	jmp    801163 <strsplit+0x31>
			*string++ = 0;
  801157:	8b 45 08             	mov    0x8(%ebp),%eax
  80115a:	8d 50 01             	lea    0x1(%eax),%edx
  80115d:	89 55 08             	mov    %edx,0x8(%ebp)
  801160:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801163:	8b 45 08             	mov    0x8(%ebp),%eax
  801166:	8a 00                	mov    (%eax),%al
  801168:	84 c0                	test   %al,%al
  80116a:	74 18                	je     801184 <strsplit+0x52>
  80116c:	8b 45 08             	mov    0x8(%ebp),%eax
  80116f:	8a 00                	mov    (%eax),%al
  801171:	0f be c0             	movsbl %al,%eax
  801174:	50                   	push   %eax
  801175:	ff 75 0c             	pushl  0xc(%ebp)
  801178:	e8 83 fa ff ff       	call   800c00 <strchr>
  80117d:	83 c4 08             	add    $0x8,%esp
  801180:	85 c0                	test   %eax,%eax
  801182:	75 d3                	jne    801157 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801184:	8b 45 08             	mov    0x8(%ebp),%eax
  801187:	8a 00                	mov    (%eax),%al
  801189:	84 c0                	test   %al,%al
  80118b:	74 5a                	je     8011e7 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  80118d:	8b 45 14             	mov    0x14(%ebp),%eax
  801190:	8b 00                	mov    (%eax),%eax
  801192:	83 f8 0f             	cmp    $0xf,%eax
  801195:	75 07                	jne    80119e <strsplit+0x6c>
		{
			return 0;
  801197:	b8 00 00 00 00       	mov    $0x0,%eax
  80119c:	eb 66                	jmp    801204 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  80119e:	8b 45 14             	mov    0x14(%ebp),%eax
  8011a1:	8b 00                	mov    (%eax),%eax
  8011a3:	8d 48 01             	lea    0x1(%eax),%ecx
  8011a6:	8b 55 14             	mov    0x14(%ebp),%edx
  8011a9:	89 0a                	mov    %ecx,(%edx)
  8011ab:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8011b2:	8b 45 10             	mov    0x10(%ebp),%eax
  8011b5:	01 c2                	add    %eax,%edx
  8011b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ba:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  8011bc:	eb 03                	jmp    8011c1 <strsplit+0x8f>
			string++;
  8011be:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  8011c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8011c4:	8a 00                	mov    (%eax),%al
  8011c6:	84 c0                	test   %al,%al
  8011c8:	74 8b                	je     801155 <strsplit+0x23>
  8011ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8011cd:	8a 00                	mov    (%eax),%al
  8011cf:	0f be c0             	movsbl %al,%eax
  8011d2:	50                   	push   %eax
  8011d3:	ff 75 0c             	pushl  0xc(%ebp)
  8011d6:	e8 25 fa ff ff       	call   800c00 <strchr>
  8011db:	83 c4 08             	add    $0x8,%esp
  8011de:	85 c0                	test   %eax,%eax
  8011e0:	74 dc                	je     8011be <strsplit+0x8c>
			string++;
	}
  8011e2:	e9 6e ff ff ff       	jmp    801155 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  8011e7:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  8011e8:	8b 45 14             	mov    0x14(%ebp),%eax
  8011eb:	8b 00                	mov    (%eax),%eax
  8011ed:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8011f4:	8b 45 10             	mov    0x10(%ebp),%eax
  8011f7:	01 d0                	add    %edx,%eax
  8011f9:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  8011ff:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801204:	c9                   	leave  
  801205:	c3                   	ret    

00801206 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801206:	55                   	push   %ebp
  801207:	89 e5                	mov    %esp,%ebp
  801209:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  80120c:	8b 45 08             	mov    0x8(%ebp),%eax
  80120f:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801212:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801219:	eb 4a                	jmp    801265 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  80121b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80121e:	8b 45 08             	mov    0x8(%ebp),%eax
  801221:	01 c2                	add    %eax,%edx
  801223:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801226:	8b 45 0c             	mov    0xc(%ebp),%eax
  801229:	01 c8                	add    %ecx,%eax
  80122b:	8a 00                	mov    (%eax),%al
  80122d:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  80122f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801232:	8b 45 0c             	mov    0xc(%ebp),%eax
  801235:	01 d0                	add    %edx,%eax
  801237:	8a 00                	mov    (%eax),%al
  801239:	3c 40                	cmp    $0x40,%al
  80123b:	7e 25                	jle    801262 <str2lower+0x5c>
  80123d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801240:	8b 45 0c             	mov    0xc(%ebp),%eax
  801243:	01 d0                	add    %edx,%eax
  801245:	8a 00                	mov    (%eax),%al
  801247:	3c 5a                	cmp    $0x5a,%al
  801249:	7f 17                	jg     801262 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  80124b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80124e:	8b 45 08             	mov    0x8(%ebp),%eax
  801251:	01 d0                	add    %edx,%eax
  801253:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801256:	8b 55 08             	mov    0x8(%ebp),%edx
  801259:	01 ca                	add    %ecx,%edx
  80125b:	8a 12                	mov    (%edx),%dl
  80125d:	83 c2 20             	add    $0x20,%edx
  801260:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801262:	ff 45 fc             	incl   -0x4(%ebp)
  801265:	ff 75 0c             	pushl  0xc(%ebp)
  801268:	e8 01 f8 ff ff       	call   800a6e <strlen>
  80126d:	83 c4 04             	add    $0x4,%esp
  801270:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801273:	7f a6                	jg     80121b <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801275:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801278:	c9                   	leave  
  801279:	c3                   	ret    

0080127a <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  80127a:	55                   	push   %ebp
  80127b:	89 e5                	mov    %esp,%ebp
  80127d:	57                   	push   %edi
  80127e:	56                   	push   %esi
  80127f:	53                   	push   %ebx
  801280:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801283:	8b 45 08             	mov    0x8(%ebp),%eax
  801286:	8b 55 0c             	mov    0xc(%ebp),%edx
  801289:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80128c:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80128f:	8b 7d 18             	mov    0x18(%ebp),%edi
  801292:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801295:	cd 30                	int    $0x30
  801297:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  80129a:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80129d:	83 c4 10             	add    $0x10,%esp
  8012a0:	5b                   	pop    %ebx
  8012a1:	5e                   	pop    %esi
  8012a2:	5f                   	pop    %edi
  8012a3:	5d                   	pop    %ebp
  8012a4:	c3                   	ret    

008012a5 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  8012a5:	55                   	push   %ebp
  8012a6:	89 e5                	mov    %esp,%ebp
  8012a8:	83 ec 04             	sub    $0x4,%esp
  8012ab:	8b 45 10             	mov    0x10(%ebp),%eax
  8012ae:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  8012b1:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8012b4:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8012b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8012bb:	6a 00                	push   $0x0
  8012bd:	51                   	push   %ecx
  8012be:	52                   	push   %edx
  8012bf:	ff 75 0c             	pushl  0xc(%ebp)
  8012c2:	50                   	push   %eax
  8012c3:	6a 00                	push   $0x0
  8012c5:	e8 b0 ff ff ff       	call   80127a <syscall>
  8012ca:	83 c4 18             	add    $0x18,%esp
}
  8012cd:	90                   	nop
  8012ce:	c9                   	leave  
  8012cf:	c3                   	ret    

008012d0 <sys_cgetc>:

int
sys_cgetc(void)
{
  8012d0:	55                   	push   %ebp
  8012d1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8012d3:	6a 00                	push   $0x0
  8012d5:	6a 00                	push   $0x0
  8012d7:	6a 00                	push   $0x0
  8012d9:	6a 00                	push   $0x0
  8012db:	6a 00                	push   $0x0
  8012dd:	6a 02                	push   $0x2
  8012df:	e8 96 ff ff ff       	call   80127a <syscall>
  8012e4:	83 c4 18             	add    $0x18,%esp
}
  8012e7:	c9                   	leave  
  8012e8:	c3                   	ret    

008012e9 <sys_lock_cons>:

void sys_lock_cons(void)
{
  8012e9:	55                   	push   %ebp
  8012ea:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  8012ec:	6a 00                	push   $0x0
  8012ee:	6a 00                	push   $0x0
  8012f0:	6a 00                	push   $0x0
  8012f2:	6a 00                	push   $0x0
  8012f4:	6a 00                	push   $0x0
  8012f6:	6a 03                	push   $0x3
  8012f8:	e8 7d ff ff ff       	call   80127a <syscall>
  8012fd:	83 c4 18             	add    $0x18,%esp
}
  801300:	90                   	nop
  801301:	c9                   	leave  
  801302:	c3                   	ret    

00801303 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801303:	55                   	push   %ebp
  801304:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801306:	6a 00                	push   $0x0
  801308:	6a 00                	push   $0x0
  80130a:	6a 00                	push   $0x0
  80130c:	6a 00                	push   $0x0
  80130e:	6a 00                	push   $0x0
  801310:	6a 04                	push   $0x4
  801312:	e8 63 ff ff ff       	call   80127a <syscall>
  801317:	83 c4 18             	add    $0x18,%esp
}
  80131a:	90                   	nop
  80131b:	c9                   	leave  
  80131c:	c3                   	ret    

0080131d <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  80131d:	55                   	push   %ebp
  80131e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801320:	8b 55 0c             	mov    0xc(%ebp),%edx
  801323:	8b 45 08             	mov    0x8(%ebp),%eax
  801326:	6a 00                	push   $0x0
  801328:	6a 00                	push   $0x0
  80132a:	6a 00                	push   $0x0
  80132c:	52                   	push   %edx
  80132d:	50                   	push   %eax
  80132e:	6a 08                	push   $0x8
  801330:	e8 45 ff ff ff       	call   80127a <syscall>
  801335:	83 c4 18             	add    $0x18,%esp
}
  801338:	c9                   	leave  
  801339:	c3                   	ret    

0080133a <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  80133a:	55                   	push   %ebp
  80133b:	89 e5                	mov    %esp,%ebp
  80133d:	56                   	push   %esi
  80133e:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  80133f:	8b 75 18             	mov    0x18(%ebp),%esi
  801342:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801345:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801348:	8b 55 0c             	mov    0xc(%ebp),%edx
  80134b:	8b 45 08             	mov    0x8(%ebp),%eax
  80134e:	56                   	push   %esi
  80134f:	53                   	push   %ebx
  801350:	51                   	push   %ecx
  801351:	52                   	push   %edx
  801352:	50                   	push   %eax
  801353:	6a 09                	push   $0x9
  801355:	e8 20 ff ff ff       	call   80127a <syscall>
  80135a:	83 c4 18             	add    $0x18,%esp
}
  80135d:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801360:	5b                   	pop    %ebx
  801361:	5e                   	pop    %esi
  801362:	5d                   	pop    %ebp
  801363:	c3                   	ret    

00801364 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801364:	55                   	push   %ebp
  801365:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801367:	6a 00                	push   $0x0
  801369:	6a 00                	push   $0x0
  80136b:	6a 00                	push   $0x0
  80136d:	6a 00                	push   $0x0
  80136f:	ff 75 08             	pushl  0x8(%ebp)
  801372:	6a 0a                	push   $0xa
  801374:	e8 01 ff ff ff       	call   80127a <syscall>
  801379:	83 c4 18             	add    $0x18,%esp
}
  80137c:	c9                   	leave  
  80137d:	c3                   	ret    

0080137e <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  80137e:	55                   	push   %ebp
  80137f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801381:	6a 00                	push   $0x0
  801383:	6a 00                	push   $0x0
  801385:	6a 00                	push   $0x0
  801387:	ff 75 0c             	pushl  0xc(%ebp)
  80138a:	ff 75 08             	pushl  0x8(%ebp)
  80138d:	6a 0b                	push   $0xb
  80138f:	e8 e6 fe ff ff       	call   80127a <syscall>
  801394:	83 c4 18             	add    $0x18,%esp
}
  801397:	c9                   	leave  
  801398:	c3                   	ret    

00801399 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801399:	55                   	push   %ebp
  80139a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  80139c:	6a 00                	push   $0x0
  80139e:	6a 00                	push   $0x0
  8013a0:	6a 00                	push   $0x0
  8013a2:	6a 00                	push   $0x0
  8013a4:	6a 00                	push   $0x0
  8013a6:	6a 0c                	push   $0xc
  8013a8:	e8 cd fe ff ff       	call   80127a <syscall>
  8013ad:	83 c4 18             	add    $0x18,%esp
}
  8013b0:	c9                   	leave  
  8013b1:	c3                   	ret    

008013b2 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8013b2:	55                   	push   %ebp
  8013b3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8013b5:	6a 00                	push   $0x0
  8013b7:	6a 00                	push   $0x0
  8013b9:	6a 00                	push   $0x0
  8013bb:	6a 00                	push   $0x0
  8013bd:	6a 00                	push   $0x0
  8013bf:	6a 0d                	push   $0xd
  8013c1:	e8 b4 fe ff ff       	call   80127a <syscall>
  8013c6:	83 c4 18             	add    $0x18,%esp
}
  8013c9:	c9                   	leave  
  8013ca:	c3                   	ret    

008013cb <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  8013cb:	55                   	push   %ebp
  8013cc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  8013ce:	6a 00                	push   $0x0
  8013d0:	6a 00                	push   $0x0
  8013d2:	6a 00                	push   $0x0
  8013d4:	6a 00                	push   $0x0
  8013d6:	6a 00                	push   $0x0
  8013d8:	6a 0e                	push   $0xe
  8013da:	e8 9b fe ff ff       	call   80127a <syscall>
  8013df:	83 c4 18             	add    $0x18,%esp
}
  8013e2:	c9                   	leave  
  8013e3:	c3                   	ret    

008013e4 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8013e4:	55                   	push   %ebp
  8013e5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  8013e7:	6a 00                	push   $0x0
  8013e9:	6a 00                	push   $0x0
  8013eb:	6a 00                	push   $0x0
  8013ed:	6a 00                	push   $0x0
  8013ef:	6a 00                	push   $0x0
  8013f1:	6a 0f                	push   $0xf
  8013f3:	e8 82 fe ff ff       	call   80127a <syscall>
  8013f8:	83 c4 18             	add    $0x18,%esp
}
  8013fb:	c9                   	leave  
  8013fc:	c3                   	ret    

008013fd <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8013fd:	55                   	push   %ebp
  8013fe:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801400:	6a 00                	push   $0x0
  801402:	6a 00                	push   $0x0
  801404:	6a 00                	push   $0x0
  801406:	6a 00                	push   $0x0
  801408:	ff 75 08             	pushl  0x8(%ebp)
  80140b:	6a 10                	push   $0x10
  80140d:	e8 68 fe ff ff       	call   80127a <syscall>
  801412:	83 c4 18             	add    $0x18,%esp
}
  801415:	c9                   	leave  
  801416:	c3                   	ret    

00801417 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801417:	55                   	push   %ebp
  801418:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  80141a:	6a 00                	push   $0x0
  80141c:	6a 00                	push   $0x0
  80141e:	6a 00                	push   $0x0
  801420:	6a 00                	push   $0x0
  801422:	6a 00                	push   $0x0
  801424:	6a 11                	push   $0x11
  801426:	e8 4f fe ff ff       	call   80127a <syscall>
  80142b:	83 c4 18             	add    $0x18,%esp
}
  80142e:	90                   	nop
  80142f:	c9                   	leave  
  801430:	c3                   	ret    

00801431 <sys_cputc>:

void
sys_cputc(const char c)
{
  801431:	55                   	push   %ebp
  801432:	89 e5                	mov    %esp,%ebp
  801434:	83 ec 04             	sub    $0x4,%esp
  801437:	8b 45 08             	mov    0x8(%ebp),%eax
  80143a:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  80143d:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801441:	6a 00                	push   $0x0
  801443:	6a 00                	push   $0x0
  801445:	6a 00                	push   $0x0
  801447:	6a 00                	push   $0x0
  801449:	50                   	push   %eax
  80144a:	6a 01                	push   $0x1
  80144c:	e8 29 fe ff ff       	call   80127a <syscall>
  801451:	83 c4 18             	add    $0x18,%esp
}
  801454:	90                   	nop
  801455:	c9                   	leave  
  801456:	c3                   	ret    

00801457 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801457:	55                   	push   %ebp
  801458:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  80145a:	6a 00                	push   $0x0
  80145c:	6a 00                	push   $0x0
  80145e:	6a 00                	push   $0x0
  801460:	6a 00                	push   $0x0
  801462:	6a 00                	push   $0x0
  801464:	6a 14                	push   $0x14
  801466:	e8 0f fe ff ff       	call   80127a <syscall>
  80146b:	83 c4 18             	add    $0x18,%esp
}
  80146e:	90                   	nop
  80146f:	c9                   	leave  
  801470:	c3                   	ret    

00801471 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801471:	55                   	push   %ebp
  801472:	89 e5                	mov    %esp,%ebp
  801474:	83 ec 04             	sub    $0x4,%esp
  801477:	8b 45 10             	mov    0x10(%ebp),%eax
  80147a:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  80147d:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801480:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801484:	8b 45 08             	mov    0x8(%ebp),%eax
  801487:	6a 00                	push   $0x0
  801489:	51                   	push   %ecx
  80148a:	52                   	push   %edx
  80148b:	ff 75 0c             	pushl  0xc(%ebp)
  80148e:	50                   	push   %eax
  80148f:	6a 15                	push   $0x15
  801491:	e8 e4 fd ff ff       	call   80127a <syscall>
  801496:	83 c4 18             	add    $0x18,%esp
}
  801499:	c9                   	leave  
  80149a:	c3                   	ret    

0080149b <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  80149b:	55                   	push   %ebp
  80149c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  80149e:	8b 55 10             	mov    0x10(%ebp),%edx
  8014a1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014a4:	6a 00                	push   $0x0
  8014a6:	6a 00                	push   $0x0
  8014a8:	52                   	push   %edx
  8014a9:	50                   	push   %eax
  8014aa:	ff 75 08             	pushl  0x8(%ebp)
  8014ad:	6a 16                	push   $0x16
  8014af:	e8 c6 fd ff ff       	call   80127a <syscall>
  8014b4:	83 c4 18             	add    $0x18,%esp
}
  8014b7:	c9                   	leave  
  8014b8:	c3                   	ret    

008014b9 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8014b9:	55                   	push   %ebp
  8014ba:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8014bc:	8b 55 0c             	mov    0xc(%ebp),%edx
  8014bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8014c2:	6a 00                	push   $0x0
  8014c4:	6a 00                	push   $0x0
  8014c6:	6a 00                	push   $0x0
  8014c8:	52                   	push   %edx
  8014c9:	50                   	push   %eax
  8014ca:	6a 17                	push   $0x17
  8014cc:	e8 a9 fd ff ff       	call   80127a <syscall>
  8014d1:	83 c4 18             	add    $0x18,%esp
}
  8014d4:	c9                   	leave  
  8014d5:	c3                   	ret    

008014d6 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  8014d6:	55                   	push   %ebp
  8014d7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8014d9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8014dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8014df:	6a 00                	push   $0x0
  8014e1:	6a 00                	push   $0x0
  8014e3:	6a 00                	push   $0x0
  8014e5:	52                   	push   %edx
  8014e6:	50                   	push   %eax
  8014e7:	6a 18                	push   $0x18
  8014e9:	e8 8c fd ff ff       	call   80127a <syscall>
  8014ee:	83 c4 18             	add    $0x18,%esp
}
  8014f1:	c9                   	leave  
  8014f2:	c3                   	ret    

008014f3 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8014f3:	55                   	push   %ebp
  8014f4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8014f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8014f9:	6a 00                	push   $0x0
  8014fb:	ff 75 14             	pushl  0x14(%ebp)
  8014fe:	ff 75 10             	pushl  0x10(%ebp)
  801501:	ff 75 0c             	pushl  0xc(%ebp)
  801504:	50                   	push   %eax
  801505:	6a 19                	push   $0x19
  801507:	e8 6e fd ff ff       	call   80127a <syscall>
  80150c:	83 c4 18             	add    $0x18,%esp
}
  80150f:	c9                   	leave  
  801510:	c3                   	ret    

00801511 <sys_run_env>:

void sys_run_env(int32 envId)
{
  801511:	55                   	push   %ebp
  801512:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801514:	8b 45 08             	mov    0x8(%ebp),%eax
  801517:	6a 00                	push   $0x0
  801519:	6a 00                	push   $0x0
  80151b:	6a 00                	push   $0x0
  80151d:	6a 00                	push   $0x0
  80151f:	50                   	push   %eax
  801520:	6a 1a                	push   $0x1a
  801522:	e8 53 fd ff ff       	call   80127a <syscall>
  801527:	83 c4 18             	add    $0x18,%esp
}
  80152a:	90                   	nop
  80152b:	c9                   	leave  
  80152c:	c3                   	ret    

0080152d <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  80152d:	55                   	push   %ebp
  80152e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801530:	8b 45 08             	mov    0x8(%ebp),%eax
  801533:	6a 00                	push   $0x0
  801535:	6a 00                	push   $0x0
  801537:	6a 00                	push   $0x0
  801539:	6a 00                	push   $0x0
  80153b:	50                   	push   %eax
  80153c:	6a 1b                	push   $0x1b
  80153e:	e8 37 fd ff ff       	call   80127a <syscall>
  801543:	83 c4 18             	add    $0x18,%esp
}
  801546:	c9                   	leave  
  801547:	c3                   	ret    

00801548 <sys_getenvid>:

int32 sys_getenvid(void)
{
  801548:	55                   	push   %ebp
  801549:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  80154b:	6a 00                	push   $0x0
  80154d:	6a 00                	push   $0x0
  80154f:	6a 00                	push   $0x0
  801551:	6a 00                	push   $0x0
  801553:	6a 00                	push   $0x0
  801555:	6a 05                	push   $0x5
  801557:	e8 1e fd ff ff       	call   80127a <syscall>
  80155c:	83 c4 18             	add    $0x18,%esp
}
  80155f:	c9                   	leave  
  801560:	c3                   	ret    

00801561 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801561:	55                   	push   %ebp
  801562:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801564:	6a 00                	push   $0x0
  801566:	6a 00                	push   $0x0
  801568:	6a 00                	push   $0x0
  80156a:	6a 00                	push   $0x0
  80156c:	6a 00                	push   $0x0
  80156e:	6a 06                	push   $0x6
  801570:	e8 05 fd ff ff       	call   80127a <syscall>
  801575:	83 c4 18             	add    $0x18,%esp
}
  801578:	c9                   	leave  
  801579:	c3                   	ret    

0080157a <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  80157a:	55                   	push   %ebp
  80157b:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  80157d:	6a 00                	push   $0x0
  80157f:	6a 00                	push   $0x0
  801581:	6a 00                	push   $0x0
  801583:	6a 00                	push   $0x0
  801585:	6a 00                	push   $0x0
  801587:	6a 07                	push   $0x7
  801589:	e8 ec fc ff ff       	call   80127a <syscall>
  80158e:	83 c4 18             	add    $0x18,%esp
}
  801591:	c9                   	leave  
  801592:	c3                   	ret    

00801593 <sys_exit_env>:


void sys_exit_env(void)
{
  801593:	55                   	push   %ebp
  801594:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801596:	6a 00                	push   $0x0
  801598:	6a 00                	push   $0x0
  80159a:	6a 00                	push   $0x0
  80159c:	6a 00                	push   $0x0
  80159e:	6a 00                	push   $0x0
  8015a0:	6a 1c                	push   $0x1c
  8015a2:	e8 d3 fc ff ff       	call   80127a <syscall>
  8015a7:	83 c4 18             	add    $0x18,%esp
}
  8015aa:	90                   	nop
  8015ab:	c9                   	leave  
  8015ac:	c3                   	ret    

008015ad <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8015ad:	55                   	push   %ebp
  8015ae:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8015b0:	6a 00                	push   $0x0
  8015b2:	6a 00                	push   $0x0
  8015b4:	ff 75 10             	pushl  0x10(%ebp)
  8015b7:	ff 75 0c             	pushl  0xc(%ebp)
  8015ba:	ff 75 08             	pushl  0x8(%ebp)
  8015bd:	6a 13                	push   $0x13
  8015bf:	e8 b6 fc ff ff       	call   80127a <syscall>
  8015c4:	83 c4 18             	add    $0x18,%esp
	return ;
  8015c7:	90                   	nop
}
  8015c8:	c9                   	leave  
  8015c9:	c3                   	ret    

008015ca <sys_rcr2>:
uint32 sys_rcr2()
{
  8015ca:	55                   	push   %ebp
  8015cb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8015cd:	6a 00                	push   $0x0
  8015cf:	6a 00                	push   $0x0
  8015d1:	6a 00                	push   $0x0
  8015d3:	6a 00                	push   $0x0
  8015d5:	6a 00                	push   $0x0
  8015d7:	6a 1e                	push   $0x1e
  8015d9:	e8 9c fc ff ff       	call   80127a <syscall>
  8015de:	83 c4 18             	add    $0x18,%esp
}
  8015e1:	c9                   	leave  
  8015e2:	c3                   	ret    

008015e3 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8015e3:	55                   	push   %ebp
  8015e4:	89 e5                	mov    %esp,%ebp
  8015e6:	83 ec 04             	sub    $0x4,%esp
  8015e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8015ec:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8015ef:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8015f3:	6a 00                	push   $0x0
  8015f5:	6a 00                	push   $0x0
  8015f7:	6a 00                	push   $0x0
  8015f9:	6a 00                	push   $0x0
  8015fb:	50                   	push   %eax
  8015fc:	6a 1f                	push   $0x1f
  8015fe:	e8 77 fc ff ff       	call   80127a <syscall>
  801603:	83 c4 18             	add    $0x18,%esp
	return ;
  801606:	90                   	nop
}
  801607:	c9                   	leave  
  801608:	c3                   	ret    

00801609 <rsttst>:
void rsttst()
{
  801609:	55                   	push   %ebp
  80160a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  80160c:	6a 00                	push   $0x0
  80160e:	6a 00                	push   $0x0
  801610:	6a 00                	push   $0x0
  801612:	6a 00                	push   $0x0
  801614:	6a 00                	push   $0x0
  801616:	6a 21                	push   $0x21
  801618:	e8 5d fc ff ff       	call   80127a <syscall>
  80161d:	83 c4 18             	add    $0x18,%esp
	return ;
  801620:	90                   	nop
}
  801621:	c9                   	leave  
  801622:	c3                   	ret    

00801623 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801623:	55                   	push   %ebp
  801624:	89 e5                	mov    %esp,%ebp
  801626:	83 ec 04             	sub    $0x4,%esp
  801629:	8b 45 14             	mov    0x14(%ebp),%eax
  80162c:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  80162f:	8b 55 18             	mov    0x18(%ebp),%edx
  801632:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801636:	52                   	push   %edx
  801637:	50                   	push   %eax
  801638:	ff 75 10             	pushl  0x10(%ebp)
  80163b:	ff 75 0c             	pushl  0xc(%ebp)
  80163e:	ff 75 08             	pushl  0x8(%ebp)
  801641:	6a 20                	push   $0x20
  801643:	e8 32 fc ff ff       	call   80127a <syscall>
  801648:	83 c4 18             	add    $0x18,%esp
	return ;
  80164b:	90                   	nop
}
  80164c:	c9                   	leave  
  80164d:	c3                   	ret    

0080164e <chktst>:
void chktst(uint32 n)
{
  80164e:	55                   	push   %ebp
  80164f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801651:	6a 00                	push   $0x0
  801653:	6a 00                	push   $0x0
  801655:	6a 00                	push   $0x0
  801657:	6a 00                	push   $0x0
  801659:	ff 75 08             	pushl  0x8(%ebp)
  80165c:	6a 22                	push   $0x22
  80165e:	e8 17 fc ff ff       	call   80127a <syscall>
  801663:	83 c4 18             	add    $0x18,%esp
	return ;
  801666:	90                   	nop
}
  801667:	c9                   	leave  
  801668:	c3                   	ret    

00801669 <inctst>:

void inctst()
{
  801669:	55                   	push   %ebp
  80166a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  80166c:	6a 00                	push   $0x0
  80166e:	6a 00                	push   $0x0
  801670:	6a 00                	push   $0x0
  801672:	6a 00                	push   $0x0
  801674:	6a 00                	push   $0x0
  801676:	6a 23                	push   $0x23
  801678:	e8 fd fb ff ff       	call   80127a <syscall>
  80167d:	83 c4 18             	add    $0x18,%esp
	return ;
  801680:	90                   	nop
}
  801681:	c9                   	leave  
  801682:	c3                   	ret    

00801683 <gettst>:
uint32 gettst()
{
  801683:	55                   	push   %ebp
  801684:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801686:	6a 00                	push   $0x0
  801688:	6a 00                	push   $0x0
  80168a:	6a 00                	push   $0x0
  80168c:	6a 00                	push   $0x0
  80168e:	6a 00                	push   $0x0
  801690:	6a 24                	push   $0x24
  801692:	e8 e3 fb ff ff       	call   80127a <syscall>
  801697:	83 c4 18             	add    $0x18,%esp
}
  80169a:	c9                   	leave  
  80169b:	c3                   	ret    

0080169c <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  80169c:	55                   	push   %ebp
  80169d:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  80169f:	6a 00                	push   $0x0
  8016a1:	6a 00                	push   $0x0
  8016a3:	6a 00                	push   $0x0
  8016a5:	6a 00                	push   $0x0
  8016a7:	6a 00                	push   $0x0
  8016a9:	6a 25                	push   $0x25
  8016ab:	e8 ca fb ff ff       	call   80127a <syscall>
  8016b0:	83 c4 18             	add    $0x18,%esp
  8016b3:	a3 b8 30 98 00       	mov    %eax,0x9830b8
	return uheapPlaceStrategy ;
  8016b8:	a1 b8 30 98 00       	mov    0x9830b8,%eax
}
  8016bd:	c9                   	leave  
  8016be:	c3                   	ret    

008016bf <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  8016bf:	55                   	push   %ebp
  8016c0:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8016c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8016c5:	a3 b8 30 98 00       	mov    %eax,0x9830b8
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8016ca:	6a 00                	push   $0x0
  8016cc:	6a 00                	push   $0x0
  8016ce:	6a 00                	push   $0x0
  8016d0:	6a 00                	push   $0x0
  8016d2:	ff 75 08             	pushl  0x8(%ebp)
  8016d5:	6a 26                	push   $0x26
  8016d7:	e8 9e fb ff ff       	call   80127a <syscall>
  8016dc:	83 c4 18             	add    $0x18,%esp
	return ;
  8016df:	90                   	nop
}
  8016e0:	c9                   	leave  
  8016e1:	c3                   	ret    

008016e2 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8016e2:	55                   	push   %ebp
  8016e3:	89 e5                	mov    %esp,%ebp
  8016e5:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8016e6:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8016e9:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8016ec:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016ef:	8b 45 08             	mov    0x8(%ebp),%eax
  8016f2:	6a 00                	push   $0x0
  8016f4:	53                   	push   %ebx
  8016f5:	51                   	push   %ecx
  8016f6:	52                   	push   %edx
  8016f7:	50                   	push   %eax
  8016f8:	6a 27                	push   $0x27
  8016fa:	e8 7b fb ff ff       	call   80127a <syscall>
  8016ff:	83 c4 18             	add    $0x18,%esp
}
  801702:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801705:	c9                   	leave  
  801706:	c3                   	ret    

00801707 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801707:	55                   	push   %ebp
  801708:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  80170a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80170d:	8b 45 08             	mov    0x8(%ebp),%eax
  801710:	6a 00                	push   $0x0
  801712:	6a 00                	push   $0x0
  801714:	6a 00                	push   $0x0
  801716:	52                   	push   %edx
  801717:	50                   	push   %eax
  801718:	6a 28                	push   $0x28
  80171a:	e8 5b fb ff ff       	call   80127a <syscall>
  80171f:	83 c4 18             	add    $0x18,%esp
}
  801722:	c9                   	leave  
  801723:	c3                   	ret    

00801724 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801724:	55                   	push   %ebp
  801725:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801727:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80172a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80172d:	8b 45 08             	mov    0x8(%ebp),%eax
  801730:	6a 00                	push   $0x0
  801732:	51                   	push   %ecx
  801733:	ff 75 10             	pushl  0x10(%ebp)
  801736:	52                   	push   %edx
  801737:	50                   	push   %eax
  801738:	6a 29                	push   $0x29
  80173a:	e8 3b fb ff ff       	call   80127a <syscall>
  80173f:	83 c4 18             	add    $0x18,%esp
}
  801742:	c9                   	leave  
  801743:	c3                   	ret    

00801744 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801744:	55                   	push   %ebp
  801745:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801747:	6a 00                	push   $0x0
  801749:	6a 00                	push   $0x0
  80174b:	ff 75 10             	pushl  0x10(%ebp)
  80174e:	ff 75 0c             	pushl  0xc(%ebp)
  801751:	ff 75 08             	pushl  0x8(%ebp)
  801754:	6a 12                	push   $0x12
  801756:	e8 1f fb ff ff       	call   80127a <syscall>
  80175b:	83 c4 18             	add    $0x18,%esp
	return ;
  80175e:	90                   	nop
}
  80175f:	c9                   	leave  
  801760:	c3                   	ret    

00801761 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801761:	55                   	push   %ebp
  801762:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801764:	8b 55 0c             	mov    0xc(%ebp),%edx
  801767:	8b 45 08             	mov    0x8(%ebp),%eax
  80176a:	6a 00                	push   $0x0
  80176c:	6a 00                	push   $0x0
  80176e:	6a 00                	push   $0x0
  801770:	52                   	push   %edx
  801771:	50                   	push   %eax
  801772:	6a 2a                	push   $0x2a
  801774:	e8 01 fb ff ff       	call   80127a <syscall>
  801779:	83 c4 18             	add    $0x18,%esp
	return;
  80177c:	90                   	nop
}
  80177d:	c9                   	leave  
  80177e:	c3                   	ret    

0080177f <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  80177f:	55                   	push   %ebp
  801780:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801782:	6a 00                	push   $0x0
  801784:	6a 00                	push   $0x0
  801786:	6a 00                	push   $0x0
  801788:	6a 00                	push   $0x0
  80178a:	6a 00                	push   $0x0
  80178c:	6a 2b                	push   $0x2b
  80178e:	e8 e7 fa ff ff       	call   80127a <syscall>
  801793:	83 c4 18             	add    $0x18,%esp
}
  801796:	c9                   	leave  
  801797:	c3                   	ret    

00801798 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801798:	55                   	push   %ebp
  801799:	89 e5                	mov    %esp,%ebp
  80179b:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  80179e:	83 ec 04             	sub    $0x4,%esp
  8017a1:	68 28 22 80 00       	push   $0x802228
  8017a6:	68 0a 01 00 00       	push   $0x10a
  8017ab:	68 38 22 80 00       	push   $0x802238
  8017b0:	e8 38 00 00 00       	call   8017ed <_panic>

008017b5 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  8017b5:	55                   	push   %ebp
  8017b6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  8017b8:	6a 00                	push   $0x0
  8017ba:	6a 00                	push   $0x0
  8017bc:	6a 00                	push   $0x0
  8017be:	ff 75 0c             	pushl  0xc(%ebp)
  8017c1:	ff 75 08             	pushl  0x8(%ebp)
  8017c4:	6a 33                	push   $0x33
  8017c6:	e8 af fa ff ff       	call   80127a <syscall>
  8017cb:	83 c4 18             	add    $0x18,%esp
	return;
  8017ce:	90                   	nop
}
  8017cf:	c9                   	leave  
  8017d0:	c3                   	ret    

008017d1 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  8017d1:	55                   	push   %ebp
  8017d2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  8017d4:	6a 00                	push   $0x0
  8017d6:	6a 00                	push   $0x0
  8017d8:	6a 00                	push   $0x0
  8017da:	ff 75 0c             	pushl  0xc(%ebp)
  8017dd:	ff 75 08             	pushl  0x8(%ebp)
  8017e0:	6a 34                	push   $0x34
  8017e2:	e8 93 fa ff ff       	call   80127a <syscall>
  8017e7:	83 c4 18             	add    $0x18,%esp
	return ;
  8017ea:	90                   	nop
}
  8017eb:	c9                   	leave  
  8017ec:	c3                   	ret    

008017ed <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  8017ed:	55                   	push   %ebp
  8017ee:	89 e5                	mov    %esp,%ebp
  8017f0:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  8017f3:	8d 45 10             	lea    0x10(%ebp),%eax
  8017f6:	83 c0 04             	add    $0x4,%eax
  8017f9:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8017fc:	a1 ac 31 a0 00       	mov    0xa031ac,%eax
  801801:	85 c0                	test   %eax,%eax
  801803:	74 16                	je     80181b <_panic+0x2e>
		cprintf("%s: ", argv0);
  801805:	a1 ac 31 a0 00       	mov    0xa031ac,%eax
  80180a:	83 ec 08             	sub    $0x8,%esp
  80180d:	50                   	push   %eax
  80180e:	68 48 22 80 00       	push   $0x802248
  801813:	e8 7d eb ff ff       	call   800395 <cprintf>
  801818:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  80181b:	a1 04 30 80 00       	mov    0x803004,%eax
  801820:	83 ec 0c             	sub    $0xc,%esp
  801823:	ff 75 0c             	pushl  0xc(%ebp)
  801826:	ff 75 08             	pushl  0x8(%ebp)
  801829:	50                   	push   %eax
  80182a:	68 50 22 80 00       	push   $0x802250
  80182f:	6a 74                	push   $0x74
  801831:	e8 8c eb ff ff       	call   8003c2 <cprintf_colored>
  801836:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  801839:	8b 45 10             	mov    0x10(%ebp),%eax
  80183c:	83 ec 08             	sub    $0x8,%esp
  80183f:	ff 75 f4             	pushl  -0xc(%ebp)
  801842:	50                   	push   %eax
  801843:	e8 de ea ff ff       	call   800326 <vcprintf>
  801848:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  80184b:	83 ec 08             	sub    $0x8,%esp
  80184e:	6a 00                	push   $0x0
  801850:	68 78 22 80 00       	push   $0x802278
  801855:	e8 cc ea ff ff       	call   800326 <vcprintf>
  80185a:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  80185d:	e8 45 ea ff ff       	call   8002a7 <exit>

	// should not return here
	while (1) ;
  801862:	eb fe                	jmp    801862 <_panic+0x75>

00801864 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  801864:	55                   	push   %ebp
  801865:	89 e5                	mov    %esp,%ebp
  801867:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  80186a:	a1 20 30 80 00       	mov    0x803020,%eax
  80186f:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801875:	8b 45 0c             	mov    0xc(%ebp),%eax
  801878:	39 c2                	cmp    %eax,%edx
  80187a:	74 14                	je     801890 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  80187c:	83 ec 04             	sub    $0x4,%esp
  80187f:	68 7c 22 80 00       	push   $0x80227c
  801884:	6a 26                	push   $0x26
  801886:	68 c8 22 80 00       	push   $0x8022c8
  80188b:	e8 5d ff ff ff       	call   8017ed <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  801890:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  801897:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80189e:	e9 c5 00 00 00       	jmp    801968 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  8018a3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018a6:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8018ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8018b0:	01 d0                	add    %edx,%eax
  8018b2:	8b 00                	mov    (%eax),%eax
  8018b4:	85 c0                	test   %eax,%eax
  8018b6:	75 08                	jne    8018c0 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  8018b8:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  8018bb:	e9 a5 00 00 00       	jmp    801965 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  8018c0:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8018c7:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8018ce:	eb 69                	jmp    801939 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  8018d0:	a1 20 30 80 00       	mov    0x803020,%eax
  8018d5:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8018db:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8018de:	89 d0                	mov    %edx,%eax
  8018e0:	01 c0                	add    %eax,%eax
  8018e2:	01 d0                	add    %edx,%eax
  8018e4:	c1 e0 03             	shl    $0x3,%eax
  8018e7:	01 c8                	add    %ecx,%eax
  8018e9:	8a 40 04             	mov    0x4(%eax),%al
  8018ec:	84 c0                	test   %al,%al
  8018ee:	75 46                	jne    801936 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8018f0:	a1 20 30 80 00       	mov    0x803020,%eax
  8018f5:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8018fb:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8018fe:	89 d0                	mov    %edx,%eax
  801900:	01 c0                	add    %eax,%eax
  801902:	01 d0                	add    %edx,%eax
  801904:	c1 e0 03             	shl    $0x3,%eax
  801907:	01 c8                	add    %ecx,%eax
  801909:	8b 00                	mov    (%eax),%eax
  80190b:	89 45 dc             	mov    %eax,-0x24(%ebp)
  80190e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801911:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801916:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  801918:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80191b:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  801922:	8b 45 08             	mov    0x8(%ebp),%eax
  801925:	01 c8                	add    %ecx,%eax
  801927:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801929:	39 c2                	cmp    %eax,%edx
  80192b:	75 09                	jne    801936 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  80192d:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  801934:	eb 15                	jmp    80194b <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801936:	ff 45 e8             	incl   -0x18(%ebp)
  801939:	a1 20 30 80 00       	mov    0x803020,%eax
  80193e:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801944:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801947:	39 c2                	cmp    %eax,%edx
  801949:	77 85                	ja     8018d0 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  80194b:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80194f:	75 14                	jne    801965 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  801951:	83 ec 04             	sub    $0x4,%esp
  801954:	68 d4 22 80 00       	push   $0x8022d4
  801959:	6a 3a                	push   $0x3a
  80195b:	68 c8 22 80 00       	push   $0x8022c8
  801960:	e8 88 fe ff ff       	call   8017ed <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  801965:	ff 45 f0             	incl   -0x10(%ebp)
  801968:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80196b:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80196e:	0f 8c 2f ff ff ff    	jl     8018a3 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  801974:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80197b:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  801982:	eb 26                	jmp    8019aa <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  801984:	a1 20 30 80 00       	mov    0x803020,%eax
  801989:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  80198f:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801992:	89 d0                	mov    %edx,%eax
  801994:	01 c0                	add    %eax,%eax
  801996:	01 d0                	add    %edx,%eax
  801998:	c1 e0 03             	shl    $0x3,%eax
  80199b:	01 c8                	add    %ecx,%eax
  80199d:	8a 40 04             	mov    0x4(%eax),%al
  8019a0:	3c 01                	cmp    $0x1,%al
  8019a2:	75 03                	jne    8019a7 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  8019a4:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8019a7:	ff 45 e0             	incl   -0x20(%ebp)
  8019aa:	a1 20 30 80 00       	mov    0x803020,%eax
  8019af:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8019b5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8019b8:	39 c2                	cmp    %eax,%edx
  8019ba:	77 c8                	ja     801984 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  8019bc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8019bf:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8019c2:	74 14                	je     8019d8 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  8019c4:	83 ec 04             	sub    $0x4,%esp
  8019c7:	68 28 23 80 00       	push   $0x802328
  8019cc:	6a 44                	push   $0x44
  8019ce:	68 c8 22 80 00       	push   $0x8022c8
  8019d3:	e8 15 fe ff ff       	call   8017ed <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  8019d8:	90                   	nop
  8019d9:	c9                   	leave  
  8019da:	c3                   	ret    
  8019db:	90                   	nop

008019dc <__udivdi3>:
  8019dc:	55                   	push   %ebp
  8019dd:	57                   	push   %edi
  8019de:	56                   	push   %esi
  8019df:	53                   	push   %ebx
  8019e0:	83 ec 1c             	sub    $0x1c,%esp
  8019e3:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  8019e7:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  8019eb:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8019ef:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  8019f3:	89 ca                	mov    %ecx,%edx
  8019f5:	89 f8                	mov    %edi,%eax
  8019f7:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  8019fb:	85 f6                	test   %esi,%esi
  8019fd:	75 2d                	jne    801a2c <__udivdi3+0x50>
  8019ff:	39 cf                	cmp    %ecx,%edi
  801a01:	77 65                	ja     801a68 <__udivdi3+0x8c>
  801a03:	89 fd                	mov    %edi,%ebp
  801a05:	85 ff                	test   %edi,%edi
  801a07:	75 0b                	jne    801a14 <__udivdi3+0x38>
  801a09:	b8 01 00 00 00       	mov    $0x1,%eax
  801a0e:	31 d2                	xor    %edx,%edx
  801a10:	f7 f7                	div    %edi
  801a12:	89 c5                	mov    %eax,%ebp
  801a14:	31 d2                	xor    %edx,%edx
  801a16:	89 c8                	mov    %ecx,%eax
  801a18:	f7 f5                	div    %ebp
  801a1a:	89 c1                	mov    %eax,%ecx
  801a1c:	89 d8                	mov    %ebx,%eax
  801a1e:	f7 f5                	div    %ebp
  801a20:	89 cf                	mov    %ecx,%edi
  801a22:	89 fa                	mov    %edi,%edx
  801a24:	83 c4 1c             	add    $0x1c,%esp
  801a27:	5b                   	pop    %ebx
  801a28:	5e                   	pop    %esi
  801a29:	5f                   	pop    %edi
  801a2a:	5d                   	pop    %ebp
  801a2b:	c3                   	ret    
  801a2c:	39 ce                	cmp    %ecx,%esi
  801a2e:	77 28                	ja     801a58 <__udivdi3+0x7c>
  801a30:	0f bd fe             	bsr    %esi,%edi
  801a33:	83 f7 1f             	xor    $0x1f,%edi
  801a36:	75 40                	jne    801a78 <__udivdi3+0x9c>
  801a38:	39 ce                	cmp    %ecx,%esi
  801a3a:	72 0a                	jb     801a46 <__udivdi3+0x6a>
  801a3c:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801a40:	0f 87 9e 00 00 00    	ja     801ae4 <__udivdi3+0x108>
  801a46:	b8 01 00 00 00       	mov    $0x1,%eax
  801a4b:	89 fa                	mov    %edi,%edx
  801a4d:	83 c4 1c             	add    $0x1c,%esp
  801a50:	5b                   	pop    %ebx
  801a51:	5e                   	pop    %esi
  801a52:	5f                   	pop    %edi
  801a53:	5d                   	pop    %ebp
  801a54:	c3                   	ret    
  801a55:	8d 76 00             	lea    0x0(%esi),%esi
  801a58:	31 ff                	xor    %edi,%edi
  801a5a:	31 c0                	xor    %eax,%eax
  801a5c:	89 fa                	mov    %edi,%edx
  801a5e:	83 c4 1c             	add    $0x1c,%esp
  801a61:	5b                   	pop    %ebx
  801a62:	5e                   	pop    %esi
  801a63:	5f                   	pop    %edi
  801a64:	5d                   	pop    %ebp
  801a65:	c3                   	ret    
  801a66:	66 90                	xchg   %ax,%ax
  801a68:	89 d8                	mov    %ebx,%eax
  801a6a:	f7 f7                	div    %edi
  801a6c:	31 ff                	xor    %edi,%edi
  801a6e:	89 fa                	mov    %edi,%edx
  801a70:	83 c4 1c             	add    $0x1c,%esp
  801a73:	5b                   	pop    %ebx
  801a74:	5e                   	pop    %esi
  801a75:	5f                   	pop    %edi
  801a76:	5d                   	pop    %ebp
  801a77:	c3                   	ret    
  801a78:	bd 20 00 00 00       	mov    $0x20,%ebp
  801a7d:	89 eb                	mov    %ebp,%ebx
  801a7f:	29 fb                	sub    %edi,%ebx
  801a81:	89 f9                	mov    %edi,%ecx
  801a83:	d3 e6                	shl    %cl,%esi
  801a85:	89 c5                	mov    %eax,%ebp
  801a87:	88 d9                	mov    %bl,%cl
  801a89:	d3 ed                	shr    %cl,%ebp
  801a8b:	89 e9                	mov    %ebp,%ecx
  801a8d:	09 f1                	or     %esi,%ecx
  801a8f:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801a93:	89 f9                	mov    %edi,%ecx
  801a95:	d3 e0                	shl    %cl,%eax
  801a97:	89 c5                	mov    %eax,%ebp
  801a99:	89 d6                	mov    %edx,%esi
  801a9b:	88 d9                	mov    %bl,%cl
  801a9d:	d3 ee                	shr    %cl,%esi
  801a9f:	89 f9                	mov    %edi,%ecx
  801aa1:	d3 e2                	shl    %cl,%edx
  801aa3:	8b 44 24 08          	mov    0x8(%esp),%eax
  801aa7:	88 d9                	mov    %bl,%cl
  801aa9:	d3 e8                	shr    %cl,%eax
  801aab:	09 c2                	or     %eax,%edx
  801aad:	89 d0                	mov    %edx,%eax
  801aaf:	89 f2                	mov    %esi,%edx
  801ab1:	f7 74 24 0c          	divl   0xc(%esp)
  801ab5:	89 d6                	mov    %edx,%esi
  801ab7:	89 c3                	mov    %eax,%ebx
  801ab9:	f7 e5                	mul    %ebp
  801abb:	39 d6                	cmp    %edx,%esi
  801abd:	72 19                	jb     801ad8 <__udivdi3+0xfc>
  801abf:	74 0b                	je     801acc <__udivdi3+0xf0>
  801ac1:	89 d8                	mov    %ebx,%eax
  801ac3:	31 ff                	xor    %edi,%edi
  801ac5:	e9 58 ff ff ff       	jmp    801a22 <__udivdi3+0x46>
  801aca:	66 90                	xchg   %ax,%ax
  801acc:	8b 54 24 08          	mov    0x8(%esp),%edx
  801ad0:	89 f9                	mov    %edi,%ecx
  801ad2:	d3 e2                	shl    %cl,%edx
  801ad4:	39 c2                	cmp    %eax,%edx
  801ad6:	73 e9                	jae    801ac1 <__udivdi3+0xe5>
  801ad8:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801adb:	31 ff                	xor    %edi,%edi
  801add:	e9 40 ff ff ff       	jmp    801a22 <__udivdi3+0x46>
  801ae2:	66 90                	xchg   %ax,%ax
  801ae4:	31 c0                	xor    %eax,%eax
  801ae6:	e9 37 ff ff ff       	jmp    801a22 <__udivdi3+0x46>
  801aeb:	90                   	nop

00801aec <__umoddi3>:
  801aec:	55                   	push   %ebp
  801aed:	57                   	push   %edi
  801aee:	56                   	push   %esi
  801aef:	53                   	push   %ebx
  801af0:	83 ec 1c             	sub    $0x1c,%esp
  801af3:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801af7:	8b 74 24 34          	mov    0x34(%esp),%esi
  801afb:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801aff:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801b03:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801b07:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801b0b:	89 f3                	mov    %esi,%ebx
  801b0d:	89 fa                	mov    %edi,%edx
  801b0f:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801b13:	89 34 24             	mov    %esi,(%esp)
  801b16:	85 c0                	test   %eax,%eax
  801b18:	75 1a                	jne    801b34 <__umoddi3+0x48>
  801b1a:	39 f7                	cmp    %esi,%edi
  801b1c:	0f 86 a2 00 00 00    	jbe    801bc4 <__umoddi3+0xd8>
  801b22:	89 c8                	mov    %ecx,%eax
  801b24:	89 f2                	mov    %esi,%edx
  801b26:	f7 f7                	div    %edi
  801b28:	89 d0                	mov    %edx,%eax
  801b2a:	31 d2                	xor    %edx,%edx
  801b2c:	83 c4 1c             	add    $0x1c,%esp
  801b2f:	5b                   	pop    %ebx
  801b30:	5e                   	pop    %esi
  801b31:	5f                   	pop    %edi
  801b32:	5d                   	pop    %ebp
  801b33:	c3                   	ret    
  801b34:	39 f0                	cmp    %esi,%eax
  801b36:	0f 87 ac 00 00 00    	ja     801be8 <__umoddi3+0xfc>
  801b3c:	0f bd e8             	bsr    %eax,%ebp
  801b3f:	83 f5 1f             	xor    $0x1f,%ebp
  801b42:	0f 84 ac 00 00 00    	je     801bf4 <__umoddi3+0x108>
  801b48:	bf 20 00 00 00       	mov    $0x20,%edi
  801b4d:	29 ef                	sub    %ebp,%edi
  801b4f:	89 fe                	mov    %edi,%esi
  801b51:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801b55:	89 e9                	mov    %ebp,%ecx
  801b57:	d3 e0                	shl    %cl,%eax
  801b59:	89 d7                	mov    %edx,%edi
  801b5b:	89 f1                	mov    %esi,%ecx
  801b5d:	d3 ef                	shr    %cl,%edi
  801b5f:	09 c7                	or     %eax,%edi
  801b61:	89 e9                	mov    %ebp,%ecx
  801b63:	d3 e2                	shl    %cl,%edx
  801b65:	89 14 24             	mov    %edx,(%esp)
  801b68:	89 d8                	mov    %ebx,%eax
  801b6a:	d3 e0                	shl    %cl,%eax
  801b6c:	89 c2                	mov    %eax,%edx
  801b6e:	8b 44 24 08          	mov    0x8(%esp),%eax
  801b72:	d3 e0                	shl    %cl,%eax
  801b74:	89 44 24 04          	mov    %eax,0x4(%esp)
  801b78:	8b 44 24 08          	mov    0x8(%esp),%eax
  801b7c:	89 f1                	mov    %esi,%ecx
  801b7e:	d3 e8                	shr    %cl,%eax
  801b80:	09 d0                	or     %edx,%eax
  801b82:	d3 eb                	shr    %cl,%ebx
  801b84:	89 da                	mov    %ebx,%edx
  801b86:	f7 f7                	div    %edi
  801b88:	89 d3                	mov    %edx,%ebx
  801b8a:	f7 24 24             	mull   (%esp)
  801b8d:	89 c6                	mov    %eax,%esi
  801b8f:	89 d1                	mov    %edx,%ecx
  801b91:	39 d3                	cmp    %edx,%ebx
  801b93:	0f 82 87 00 00 00    	jb     801c20 <__umoddi3+0x134>
  801b99:	0f 84 91 00 00 00    	je     801c30 <__umoddi3+0x144>
  801b9f:	8b 54 24 04          	mov    0x4(%esp),%edx
  801ba3:	29 f2                	sub    %esi,%edx
  801ba5:	19 cb                	sbb    %ecx,%ebx
  801ba7:	89 d8                	mov    %ebx,%eax
  801ba9:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801bad:	d3 e0                	shl    %cl,%eax
  801baf:	89 e9                	mov    %ebp,%ecx
  801bb1:	d3 ea                	shr    %cl,%edx
  801bb3:	09 d0                	or     %edx,%eax
  801bb5:	89 e9                	mov    %ebp,%ecx
  801bb7:	d3 eb                	shr    %cl,%ebx
  801bb9:	89 da                	mov    %ebx,%edx
  801bbb:	83 c4 1c             	add    $0x1c,%esp
  801bbe:	5b                   	pop    %ebx
  801bbf:	5e                   	pop    %esi
  801bc0:	5f                   	pop    %edi
  801bc1:	5d                   	pop    %ebp
  801bc2:	c3                   	ret    
  801bc3:	90                   	nop
  801bc4:	89 fd                	mov    %edi,%ebp
  801bc6:	85 ff                	test   %edi,%edi
  801bc8:	75 0b                	jne    801bd5 <__umoddi3+0xe9>
  801bca:	b8 01 00 00 00       	mov    $0x1,%eax
  801bcf:	31 d2                	xor    %edx,%edx
  801bd1:	f7 f7                	div    %edi
  801bd3:	89 c5                	mov    %eax,%ebp
  801bd5:	89 f0                	mov    %esi,%eax
  801bd7:	31 d2                	xor    %edx,%edx
  801bd9:	f7 f5                	div    %ebp
  801bdb:	89 c8                	mov    %ecx,%eax
  801bdd:	f7 f5                	div    %ebp
  801bdf:	89 d0                	mov    %edx,%eax
  801be1:	e9 44 ff ff ff       	jmp    801b2a <__umoddi3+0x3e>
  801be6:	66 90                	xchg   %ax,%ax
  801be8:	89 c8                	mov    %ecx,%eax
  801bea:	89 f2                	mov    %esi,%edx
  801bec:	83 c4 1c             	add    $0x1c,%esp
  801bef:	5b                   	pop    %ebx
  801bf0:	5e                   	pop    %esi
  801bf1:	5f                   	pop    %edi
  801bf2:	5d                   	pop    %ebp
  801bf3:	c3                   	ret    
  801bf4:	3b 04 24             	cmp    (%esp),%eax
  801bf7:	72 06                	jb     801bff <__umoddi3+0x113>
  801bf9:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801bfd:	77 0f                	ja     801c0e <__umoddi3+0x122>
  801bff:	89 f2                	mov    %esi,%edx
  801c01:	29 f9                	sub    %edi,%ecx
  801c03:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801c07:	89 14 24             	mov    %edx,(%esp)
  801c0a:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801c0e:	8b 44 24 04          	mov    0x4(%esp),%eax
  801c12:	8b 14 24             	mov    (%esp),%edx
  801c15:	83 c4 1c             	add    $0x1c,%esp
  801c18:	5b                   	pop    %ebx
  801c19:	5e                   	pop    %esi
  801c1a:	5f                   	pop    %edi
  801c1b:	5d                   	pop    %ebp
  801c1c:	c3                   	ret    
  801c1d:	8d 76 00             	lea    0x0(%esi),%esi
  801c20:	2b 04 24             	sub    (%esp),%eax
  801c23:	19 fa                	sbb    %edi,%edx
  801c25:	89 d1                	mov    %edx,%ecx
  801c27:	89 c6                	mov    %eax,%esi
  801c29:	e9 71 ff ff ff       	jmp    801b9f <__umoddi3+0xb3>
  801c2e:	66 90                	xchg   %ax,%ax
  801c30:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801c34:	72 ea                	jb     801c20 <__umoddi3+0x134>
  801c36:	89 d9                	mov    %ebx,%ecx
  801c38:	e9 62 ff ff ff       	jmp    801b9f <__umoddi3+0xb3>
