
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
  800044:	68 60 1c 80 00       	push   $0x801c60
  800049:	e8 d5 03 00 00       	call   800423 <atomic_cprintf>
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
  800060:	e8 18 15 00 00       	call   80157d <sys_getenvindex>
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
  8000c5:	0f 84 d4 01 00 00    	je     80029f <libmain+0x24b>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8000cb:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8000d1:	bb ff 1d 80 00       	mov    $0x801dff,%ebx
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
  800109:	e8 6f 16 00 00       	call   80177d <sys_utilities>
  80010e:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800111:	e8 ef 11 00 00       	call   801305 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800116:	83 ec 0c             	sub    $0xc,%esp
  800119:	68 9c 1c 80 00       	push   $0x801c9c
  80011e:	e8 8e 02 00 00       	call   8003b1 <cprintf>
  800123:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800126:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800129:	85 c0                	test   %eax,%eax
  80012b:	74 58                	je     800185 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  80012d:	e8 69 16 00 00       	call   80179b <sys_get_optimal_num_faults>
  800132:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800135:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80013b:	bb 63 1e 80 00       	mov    $0x801e63,%ebx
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
  800168:	e8 10 16 00 00       	call   80177d <sys_utilities>
  80016d:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800170:	83 ec 08             	sub    $0x8,%esp
  800173:	ff 75 dc             	pushl  -0x24(%ebp)
  800176:	68 c4 1c 80 00       	push   $0x801cc4
  80017b:	e8 31 02 00 00       	call   8003b1 <cprintf>
  800180:	83 c4 10             	add    $0x10,%esp
  800183:	eb 59                	jmp    8001de <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800185:	a1 20 30 80 00       	mov    0x803020,%eax
  80018a:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  800190:	a1 20 30 80 00       	mov    0x803020,%eax
  800195:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  80019b:	83 ec 04             	sub    $0x4,%esp
  80019e:	52                   	push   %edx
  80019f:	50                   	push   %eax
  8001a0:	68 e8 1c 80 00       	push   $0x801ce8
  8001a5:	e8 07 02 00 00       	call   8003b1 <cprintf>
  8001aa:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8001ad:	a1 20 30 80 00       	mov    0x803020,%eax
  8001b2:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  8001b8:	a1 20 30 80 00       	mov    0x803020,%eax
  8001bd:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  8001c3:	a1 20 30 80 00       	mov    0x803020,%eax
  8001c8:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  8001ce:	51                   	push   %ecx
  8001cf:	52                   	push   %edx
  8001d0:	50                   	push   %eax
  8001d1:	68 14 1d 80 00       	push   $0x801d14
  8001d6:	e8 d6 01 00 00       	call   8003b1 <cprintf>
  8001db:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  8001de:	a1 20 30 80 00       	mov    0x803020,%eax
  8001e3:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  8001e9:	83 ec 08             	sub    $0x8,%esp
  8001ec:	50                   	push   %eax
  8001ed:	68 71 1d 80 00       	push   $0x801d71
  8001f2:	e8 ba 01 00 00       	call   8003b1 <cprintf>
  8001f7:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  8001fa:	83 ec 0c             	sub    $0xc,%esp
  8001fd:	68 8a 1d 80 00       	push   $0x801d8a
  800202:	e8 aa 01 00 00       	call   8003b1 <cprintf>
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
  80022c:	68 a6 1d 80 00       	push   $0x801da6
  800231:	e8 7b 01 00 00       	call   8003b1 <cprintf>
  800236:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800239:	ff 45 e4             	incl   -0x1c(%ebp)
  80023c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800240:	7e d1                	jle    800213 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800242:	83 ec 0c             	sub    $0xc,%esp
  800245:	68 b5 1d 80 00       	push   $0x801db5
  80024a:	e8 62 01 00 00       	call   8003b1 <cprintf>
  80024f:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800252:	a1 20 30 80 00       	mov    0x803020,%eax
  800257:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  80025d:	83 ec 08             	sub    $0x8,%esp
  800260:	50                   	push   %eax
  800261:	68 bc 1d 80 00       	push   $0x801dbc
  800266:	e8 46 01 00 00       	call   8003b1 <cprintf>
  80026b:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  80026e:	a1 20 30 80 00       	mov    0x803020,%eax
  800273:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  800279:	83 ec 08             	sub    $0x8,%esp
  80027c:	50                   	push   %eax
  80027d:	68 dc 1d 80 00       	push   $0x801ddc
  800282:	e8 2a 01 00 00       	call   8003b1 <cprintf>
  800287:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  80028a:	83 ec 0c             	sub    $0xc,%esp
  80028d:	68 9c 1c 80 00       	push   $0x801c9c
  800292:	e8 1a 01 00 00       	call   8003b1 <cprintf>
  800297:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  80029a:	e8 80 10 00 00       	call   80131f <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  80029f:	e8 1f 00 00 00       	call   8002c3 <exit>
}
  8002a4:	90                   	nop
  8002a5:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8002a8:	5b                   	pop    %ebx
  8002a9:	5e                   	pop    %esi
  8002aa:	5f                   	pop    %edi
  8002ab:	5d                   	pop    %ebp
  8002ac:	c3                   	ret    

008002ad <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8002ad:	55                   	push   %ebp
  8002ae:	89 e5                	mov    %esp,%ebp
  8002b0:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  8002b3:	83 ec 0c             	sub    $0xc,%esp
  8002b6:	6a 00                	push   $0x0
  8002b8:	e8 8c 12 00 00       	call   801549 <sys_destroy_env>
  8002bd:	83 c4 10             	add    $0x10,%esp
}
  8002c0:	90                   	nop
  8002c1:	c9                   	leave  
  8002c2:	c3                   	ret    

008002c3 <exit>:

void
exit(void)
{
  8002c3:	55                   	push   %ebp
  8002c4:	89 e5                	mov    %esp,%ebp
  8002c6:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8002c9:	e8 e1 12 00 00       	call   8015af <sys_exit_env>
}
  8002ce:	90                   	nop
  8002cf:	c9                   	leave  
  8002d0:	c3                   	ret    

008002d1 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  8002d1:	55                   	push   %ebp
  8002d2:	89 e5                	mov    %esp,%ebp
  8002d4:	53                   	push   %ebx
  8002d5:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  8002d8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8002db:	8b 00                	mov    (%eax),%eax
  8002dd:	8d 48 01             	lea    0x1(%eax),%ecx
  8002e0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8002e3:	89 0a                	mov    %ecx,(%edx)
  8002e5:	8b 55 08             	mov    0x8(%ebp),%edx
  8002e8:	88 d1                	mov    %dl,%cl
  8002ea:	8b 55 0c             	mov    0xc(%ebp),%edx
  8002ed:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  8002f1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8002f4:	8b 00                	mov    (%eax),%eax
  8002f6:	3d ff 00 00 00       	cmp    $0xff,%eax
  8002fb:	75 30                	jne    80032d <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  8002fd:	8b 15 28 31 80 00    	mov    0x803128,%edx
  800303:	a0 40 30 80 00       	mov    0x803040,%al
  800308:	0f b6 c0             	movzbl %al,%eax
  80030b:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80030e:	8b 09                	mov    (%ecx),%ecx
  800310:	89 cb                	mov    %ecx,%ebx
  800312:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800315:	83 c1 08             	add    $0x8,%ecx
  800318:	52                   	push   %edx
  800319:	50                   	push   %eax
  80031a:	53                   	push   %ebx
  80031b:	51                   	push   %ecx
  80031c:	e8 a0 0f 00 00       	call   8012c1 <sys_cputs>
  800321:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800324:	8b 45 0c             	mov    0xc(%ebp),%eax
  800327:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  80032d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800330:	8b 40 04             	mov    0x4(%eax),%eax
  800333:	8d 50 01             	lea    0x1(%eax),%edx
  800336:	8b 45 0c             	mov    0xc(%ebp),%eax
  800339:	89 50 04             	mov    %edx,0x4(%eax)
}
  80033c:	90                   	nop
  80033d:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800340:	c9                   	leave  
  800341:	c3                   	ret    

00800342 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800342:	55                   	push   %ebp
  800343:	89 e5                	mov    %esp,%ebp
  800345:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  80034b:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800352:	00 00 00 
	b.cnt = 0;
  800355:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  80035c:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  80035f:	ff 75 0c             	pushl  0xc(%ebp)
  800362:	ff 75 08             	pushl  0x8(%ebp)
  800365:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80036b:	50                   	push   %eax
  80036c:	68 d1 02 80 00       	push   $0x8002d1
  800371:	e8 5a 02 00 00       	call   8005d0 <vprintfmt>
  800376:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800379:	8b 15 28 31 80 00    	mov    0x803128,%edx
  80037f:	a0 40 30 80 00       	mov    0x803040,%al
  800384:	0f b6 c0             	movzbl %al,%eax
  800387:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  80038d:	52                   	push   %edx
  80038e:	50                   	push   %eax
  80038f:	51                   	push   %ecx
  800390:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800396:	83 c0 08             	add    $0x8,%eax
  800399:	50                   	push   %eax
  80039a:	e8 22 0f 00 00       	call   8012c1 <sys_cputs>
  80039f:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8003a2:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  8003a9:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  8003af:	c9                   	leave  
  8003b0:	c3                   	ret    

008003b1 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  8003b1:	55                   	push   %ebp
  8003b2:	89 e5                	mov    %esp,%ebp
  8003b4:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8003b7:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  8003be:	8d 45 0c             	lea    0xc(%ebp),%eax
  8003c1:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8003c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8003c7:	83 ec 08             	sub    $0x8,%esp
  8003ca:	ff 75 f4             	pushl  -0xc(%ebp)
  8003cd:	50                   	push   %eax
  8003ce:	e8 6f ff ff ff       	call   800342 <vcprintf>
  8003d3:	83 c4 10             	add    $0x10,%esp
  8003d6:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  8003d9:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8003dc:	c9                   	leave  
  8003dd:	c3                   	ret    

008003de <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  8003de:	55                   	push   %ebp
  8003df:	89 e5                	mov    %esp,%ebp
  8003e1:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8003e4:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  8003eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8003ee:	c1 e0 08             	shl    $0x8,%eax
  8003f1:	a3 28 31 80 00       	mov    %eax,0x803128
	va_start(ap, fmt);
  8003f6:	8d 45 0c             	lea    0xc(%ebp),%eax
  8003f9:	83 c0 04             	add    $0x4,%eax
  8003fc:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8003ff:	8b 45 0c             	mov    0xc(%ebp),%eax
  800402:	83 ec 08             	sub    $0x8,%esp
  800405:	ff 75 f4             	pushl  -0xc(%ebp)
  800408:	50                   	push   %eax
  800409:	e8 34 ff ff ff       	call   800342 <vcprintf>
  80040e:	83 c4 10             	add    $0x10,%esp
  800411:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800414:	c7 05 28 31 80 00 00 	movl   $0x700,0x803128
  80041b:	07 00 00 

	return cnt;
  80041e:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800421:	c9                   	leave  
  800422:	c3                   	ret    

00800423 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800423:	55                   	push   %ebp
  800424:	89 e5                	mov    %esp,%ebp
  800426:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800429:	e8 d7 0e 00 00       	call   801305 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  80042e:	8d 45 0c             	lea    0xc(%ebp),%eax
  800431:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800434:	8b 45 08             	mov    0x8(%ebp),%eax
  800437:	83 ec 08             	sub    $0x8,%esp
  80043a:	ff 75 f4             	pushl  -0xc(%ebp)
  80043d:	50                   	push   %eax
  80043e:	e8 ff fe ff ff       	call   800342 <vcprintf>
  800443:	83 c4 10             	add    $0x10,%esp
  800446:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800449:	e8 d1 0e 00 00       	call   80131f <sys_unlock_cons>
	return cnt;
  80044e:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800451:	c9                   	leave  
  800452:	c3                   	ret    

00800453 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800453:	55                   	push   %ebp
  800454:	89 e5                	mov    %esp,%ebp
  800456:	53                   	push   %ebx
  800457:	83 ec 14             	sub    $0x14,%esp
  80045a:	8b 45 10             	mov    0x10(%ebp),%eax
  80045d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800460:	8b 45 14             	mov    0x14(%ebp),%eax
  800463:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800466:	8b 45 18             	mov    0x18(%ebp),%eax
  800469:	ba 00 00 00 00       	mov    $0x0,%edx
  80046e:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800471:	77 55                	ja     8004c8 <printnum+0x75>
  800473:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800476:	72 05                	jb     80047d <printnum+0x2a>
  800478:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80047b:	77 4b                	ja     8004c8 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  80047d:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800480:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800483:	8b 45 18             	mov    0x18(%ebp),%eax
  800486:	ba 00 00 00 00       	mov    $0x0,%edx
  80048b:	52                   	push   %edx
  80048c:	50                   	push   %eax
  80048d:	ff 75 f4             	pushl  -0xc(%ebp)
  800490:	ff 75 f0             	pushl  -0x10(%ebp)
  800493:	e8 60 15 00 00       	call   8019f8 <__udivdi3>
  800498:	83 c4 10             	add    $0x10,%esp
  80049b:	83 ec 04             	sub    $0x4,%esp
  80049e:	ff 75 20             	pushl  0x20(%ebp)
  8004a1:	53                   	push   %ebx
  8004a2:	ff 75 18             	pushl  0x18(%ebp)
  8004a5:	52                   	push   %edx
  8004a6:	50                   	push   %eax
  8004a7:	ff 75 0c             	pushl  0xc(%ebp)
  8004aa:	ff 75 08             	pushl  0x8(%ebp)
  8004ad:	e8 a1 ff ff ff       	call   800453 <printnum>
  8004b2:	83 c4 20             	add    $0x20,%esp
  8004b5:	eb 1a                	jmp    8004d1 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8004b7:	83 ec 08             	sub    $0x8,%esp
  8004ba:	ff 75 0c             	pushl  0xc(%ebp)
  8004bd:	ff 75 20             	pushl  0x20(%ebp)
  8004c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8004c3:	ff d0                	call   *%eax
  8004c5:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  8004c8:	ff 4d 1c             	decl   0x1c(%ebp)
  8004cb:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  8004cf:	7f e6                	jg     8004b7 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8004d1:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8004d4:	bb 00 00 00 00       	mov    $0x0,%ebx
  8004d9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8004dc:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8004df:	53                   	push   %ebx
  8004e0:	51                   	push   %ecx
  8004e1:	52                   	push   %edx
  8004e2:	50                   	push   %eax
  8004e3:	e8 20 16 00 00       	call   801b08 <__umoddi3>
  8004e8:	83 c4 10             	add    $0x10,%esp
  8004eb:	05 f4 20 80 00       	add    $0x8020f4,%eax
  8004f0:	8a 00                	mov    (%eax),%al
  8004f2:	0f be c0             	movsbl %al,%eax
  8004f5:	83 ec 08             	sub    $0x8,%esp
  8004f8:	ff 75 0c             	pushl  0xc(%ebp)
  8004fb:	50                   	push   %eax
  8004fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8004ff:	ff d0                	call   *%eax
  800501:	83 c4 10             	add    $0x10,%esp
}
  800504:	90                   	nop
  800505:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800508:	c9                   	leave  
  800509:	c3                   	ret    

0080050a <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  80050a:	55                   	push   %ebp
  80050b:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80050d:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800511:	7e 1c                	jle    80052f <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800513:	8b 45 08             	mov    0x8(%ebp),%eax
  800516:	8b 00                	mov    (%eax),%eax
  800518:	8d 50 08             	lea    0x8(%eax),%edx
  80051b:	8b 45 08             	mov    0x8(%ebp),%eax
  80051e:	89 10                	mov    %edx,(%eax)
  800520:	8b 45 08             	mov    0x8(%ebp),%eax
  800523:	8b 00                	mov    (%eax),%eax
  800525:	83 e8 08             	sub    $0x8,%eax
  800528:	8b 50 04             	mov    0x4(%eax),%edx
  80052b:	8b 00                	mov    (%eax),%eax
  80052d:	eb 40                	jmp    80056f <getuint+0x65>
	else if (lflag)
  80052f:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800533:	74 1e                	je     800553 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800535:	8b 45 08             	mov    0x8(%ebp),%eax
  800538:	8b 00                	mov    (%eax),%eax
  80053a:	8d 50 04             	lea    0x4(%eax),%edx
  80053d:	8b 45 08             	mov    0x8(%ebp),%eax
  800540:	89 10                	mov    %edx,(%eax)
  800542:	8b 45 08             	mov    0x8(%ebp),%eax
  800545:	8b 00                	mov    (%eax),%eax
  800547:	83 e8 04             	sub    $0x4,%eax
  80054a:	8b 00                	mov    (%eax),%eax
  80054c:	ba 00 00 00 00       	mov    $0x0,%edx
  800551:	eb 1c                	jmp    80056f <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800553:	8b 45 08             	mov    0x8(%ebp),%eax
  800556:	8b 00                	mov    (%eax),%eax
  800558:	8d 50 04             	lea    0x4(%eax),%edx
  80055b:	8b 45 08             	mov    0x8(%ebp),%eax
  80055e:	89 10                	mov    %edx,(%eax)
  800560:	8b 45 08             	mov    0x8(%ebp),%eax
  800563:	8b 00                	mov    (%eax),%eax
  800565:	83 e8 04             	sub    $0x4,%eax
  800568:	8b 00                	mov    (%eax),%eax
  80056a:	ba 00 00 00 00       	mov    $0x0,%edx
}
  80056f:	5d                   	pop    %ebp
  800570:	c3                   	ret    

00800571 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800571:	55                   	push   %ebp
  800572:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800574:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800578:	7e 1c                	jle    800596 <getint+0x25>
		return va_arg(*ap, long long);
  80057a:	8b 45 08             	mov    0x8(%ebp),%eax
  80057d:	8b 00                	mov    (%eax),%eax
  80057f:	8d 50 08             	lea    0x8(%eax),%edx
  800582:	8b 45 08             	mov    0x8(%ebp),%eax
  800585:	89 10                	mov    %edx,(%eax)
  800587:	8b 45 08             	mov    0x8(%ebp),%eax
  80058a:	8b 00                	mov    (%eax),%eax
  80058c:	83 e8 08             	sub    $0x8,%eax
  80058f:	8b 50 04             	mov    0x4(%eax),%edx
  800592:	8b 00                	mov    (%eax),%eax
  800594:	eb 38                	jmp    8005ce <getint+0x5d>
	else if (lflag)
  800596:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80059a:	74 1a                	je     8005b6 <getint+0x45>
		return va_arg(*ap, long);
  80059c:	8b 45 08             	mov    0x8(%ebp),%eax
  80059f:	8b 00                	mov    (%eax),%eax
  8005a1:	8d 50 04             	lea    0x4(%eax),%edx
  8005a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8005a7:	89 10                	mov    %edx,(%eax)
  8005a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8005ac:	8b 00                	mov    (%eax),%eax
  8005ae:	83 e8 04             	sub    $0x4,%eax
  8005b1:	8b 00                	mov    (%eax),%eax
  8005b3:	99                   	cltd   
  8005b4:	eb 18                	jmp    8005ce <getint+0x5d>
	else
		return va_arg(*ap, int);
  8005b6:	8b 45 08             	mov    0x8(%ebp),%eax
  8005b9:	8b 00                	mov    (%eax),%eax
  8005bb:	8d 50 04             	lea    0x4(%eax),%edx
  8005be:	8b 45 08             	mov    0x8(%ebp),%eax
  8005c1:	89 10                	mov    %edx,(%eax)
  8005c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8005c6:	8b 00                	mov    (%eax),%eax
  8005c8:	83 e8 04             	sub    $0x4,%eax
  8005cb:	8b 00                	mov    (%eax),%eax
  8005cd:	99                   	cltd   
}
  8005ce:	5d                   	pop    %ebp
  8005cf:	c3                   	ret    

008005d0 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8005d0:	55                   	push   %ebp
  8005d1:	89 e5                	mov    %esp,%ebp
  8005d3:	56                   	push   %esi
  8005d4:	53                   	push   %ebx
  8005d5:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8005d8:	eb 17                	jmp    8005f1 <vprintfmt+0x21>
			if (ch == '\0')
  8005da:	85 db                	test   %ebx,%ebx
  8005dc:	0f 84 c1 03 00 00    	je     8009a3 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8005e2:	83 ec 08             	sub    $0x8,%esp
  8005e5:	ff 75 0c             	pushl  0xc(%ebp)
  8005e8:	53                   	push   %ebx
  8005e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8005ec:	ff d0                	call   *%eax
  8005ee:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8005f1:	8b 45 10             	mov    0x10(%ebp),%eax
  8005f4:	8d 50 01             	lea    0x1(%eax),%edx
  8005f7:	89 55 10             	mov    %edx,0x10(%ebp)
  8005fa:	8a 00                	mov    (%eax),%al
  8005fc:	0f b6 d8             	movzbl %al,%ebx
  8005ff:	83 fb 25             	cmp    $0x25,%ebx
  800602:	75 d6                	jne    8005da <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800604:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800608:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  80060f:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800616:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  80061d:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800624:	8b 45 10             	mov    0x10(%ebp),%eax
  800627:	8d 50 01             	lea    0x1(%eax),%edx
  80062a:	89 55 10             	mov    %edx,0x10(%ebp)
  80062d:	8a 00                	mov    (%eax),%al
  80062f:	0f b6 d8             	movzbl %al,%ebx
  800632:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800635:	83 f8 5b             	cmp    $0x5b,%eax
  800638:	0f 87 3d 03 00 00    	ja     80097b <vprintfmt+0x3ab>
  80063e:	8b 04 85 18 21 80 00 	mov    0x802118(,%eax,4),%eax
  800645:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800647:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  80064b:	eb d7                	jmp    800624 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  80064d:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800651:	eb d1                	jmp    800624 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800653:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  80065a:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80065d:	89 d0                	mov    %edx,%eax
  80065f:	c1 e0 02             	shl    $0x2,%eax
  800662:	01 d0                	add    %edx,%eax
  800664:	01 c0                	add    %eax,%eax
  800666:	01 d8                	add    %ebx,%eax
  800668:	83 e8 30             	sub    $0x30,%eax
  80066b:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  80066e:	8b 45 10             	mov    0x10(%ebp),%eax
  800671:	8a 00                	mov    (%eax),%al
  800673:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800676:	83 fb 2f             	cmp    $0x2f,%ebx
  800679:	7e 3e                	jle    8006b9 <vprintfmt+0xe9>
  80067b:	83 fb 39             	cmp    $0x39,%ebx
  80067e:	7f 39                	jg     8006b9 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800680:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800683:	eb d5                	jmp    80065a <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800685:	8b 45 14             	mov    0x14(%ebp),%eax
  800688:	83 c0 04             	add    $0x4,%eax
  80068b:	89 45 14             	mov    %eax,0x14(%ebp)
  80068e:	8b 45 14             	mov    0x14(%ebp),%eax
  800691:	83 e8 04             	sub    $0x4,%eax
  800694:	8b 00                	mov    (%eax),%eax
  800696:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800699:	eb 1f                	jmp    8006ba <vprintfmt+0xea>

		case '.':
			if (width < 0)
  80069b:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80069f:	79 83                	jns    800624 <vprintfmt+0x54>
				width = 0;
  8006a1:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  8006a8:	e9 77 ff ff ff       	jmp    800624 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  8006ad:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  8006b4:	e9 6b ff ff ff       	jmp    800624 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  8006b9:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  8006ba:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8006be:	0f 89 60 ff ff ff    	jns    800624 <vprintfmt+0x54>
				width = precision, precision = -1;
  8006c4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8006c7:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8006ca:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  8006d1:	e9 4e ff ff ff       	jmp    800624 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8006d6:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8006d9:	e9 46 ff ff ff       	jmp    800624 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8006de:	8b 45 14             	mov    0x14(%ebp),%eax
  8006e1:	83 c0 04             	add    $0x4,%eax
  8006e4:	89 45 14             	mov    %eax,0x14(%ebp)
  8006e7:	8b 45 14             	mov    0x14(%ebp),%eax
  8006ea:	83 e8 04             	sub    $0x4,%eax
  8006ed:	8b 00                	mov    (%eax),%eax
  8006ef:	83 ec 08             	sub    $0x8,%esp
  8006f2:	ff 75 0c             	pushl  0xc(%ebp)
  8006f5:	50                   	push   %eax
  8006f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8006f9:	ff d0                	call   *%eax
  8006fb:	83 c4 10             	add    $0x10,%esp
			break;
  8006fe:	e9 9b 02 00 00       	jmp    80099e <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800703:	8b 45 14             	mov    0x14(%ebp),%eax
  800706:	83 c0 04             	add    $0x4,%eax
  800709:	89 45 14             	mov    %eax,0x14(%ebp)
  80070c:	8b 45 14             	mov    0x14(%ebp),%eax
  80070f:	83 e8 04             	sub    $0x4,%eax
  800712:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800714:	85 db                	test   %ebx,%ebx
  800716:	79 02                	jns    80071a <vprintfmt+0x14a>
				err = -err;
  800718:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  80071a:	83 fb 64             	cmp    $0x64,%ebx
  80071d:	7f 0b                	jg     80072a <vprintfmt+0x15a>
  80071f:	8b 34 9d 60 1f 80 00 	mov    0x801f60(,%ebx,4),%esi
  800726:	85 f6                	test   %esi,%esi
  800728:	75 19                	jne    800743 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  80072a:	53                   	push   %ebx
  80072b:	68 05 21 80 00       	push   $0x802105
  800730:	ff 75 0c             	pushl  0xc(%ebp)
  800733:	ff 75 08             	pushl  0x8(%ebp)
  800736:	e8 70 02 00 00       	call   8009ab <printfmt>
  80073b:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  80073e:	e9 5b 02 00 00       	jmp    80099e <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800743:	56                   	push   %esi
  800744:	68 0e 21 80 00       	push   $0x80210e
  800749:	ff 75 0c             	pushl  0xc(%ebp)
  80074c:	ff 75 08             	pushl  0x8(%ebp)
  80074f:	e8 57 02 00 00       	call   8009ab <printfmt>
  800754:	83 c4 10             	add    $0x10,%esp
			break;
  800757:	e9 42 02 00 00       	jmp    80099e <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  80075c:	8b 45 14             	mov    0x14(%ebp),%eax
  80075f:	83 c0 04             	add    $0x4,%eax
  800762:	89 45 14             	mov    %eax,0x14(%ebp)
  800765:	8b 45 14             	mov    0x14(%ebp),%eax
  800768:	83 e8 04             	sub    $0x4,%eax
  80076b:	8b 30                	mov    (%eax),%esi
  80076d:	85 f6                	test   %esi,%esi
  80076f:	75 05                	jne    800776 <vprintfmt+0x1a6>
				p = "(null)";
  800771:	be 11 21 80 00       	mov    $0x802111,%esi
			if (width > 0 && padc != '-')
  800776:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80077a:	7e 6d                	jle    8007e9 <vprintfmt+0x219>
  80077c:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800780:	74 67                	je     8007e9 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800782:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800785:	83 ec 08             	sub    $0x8,%esp
  800788:	50                   	push   %eax
  800789:	56                   	push   %esi
  80078a:	e8 1e 03 00 00       	call   800aad <strnlen>
  80078f:	83 c4 10             	add    $0x10,%esp
  800792:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800795:	eb 16                	jmp    8007ad <vprintfmt+0x1dd>
					putch(padc, putdat);
  800797:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  80079b:	83 ec 08             	sub    $0x8,%esp
  80079e:	ff 75 0c             	pushl  0xc(%ebp)
  8007a1:	50                   	push   %eax
  8007a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8007a5:	ff d0                	call   *%eax
  8007a7:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  8007aa:	ff 4d e4             	decl   -0x1c(%ebp)
  8007ad:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8007b1:	7f e4                	jg     800797 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8007b3:	eb 34                	jmp    8007e9 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  8007b5:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8007b9:	74 1c                	je     8007d7 <vprintfmt+0x207>
  8007bb:	83 fb 1f             	cmp    $0x1f,%ebx
  8007be:	7e 05                	jle    8007c5 <vprintfmt+0x1f5>
  8007c0:	83 fb 7e             	cmp    $0x7e,%ebx
  8007c3:	7e 12                	jle    8007d7 <vprintfmt+0x207>
					putch('?', putdat);
  8007c5:	83 ec 08             	sub    $0x8,%esp
  8007c8:	ff 75 0c             	pushl  0xc(%ebp)
  8007cb:	6a 3f                	push   $0x3f
  8007cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8007d0:	ff d0                	call   *%eax
  8007d2:	83 c4 10             	add    $0x10,%esp
  8007d5:	eb 0f                	jmp    8007e6 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8007d7:	83 ec 08             	sub    $0x8,%esp
  8007da:	ff 75 0c             	pushl  0xc(%ebp)
  8007dd:	53                   	push   %ebx
  8007de:	8b 45 08             	mov    0x8(%ebp),%eax
  8007e1:	ff d0                	call   *%eax
  8007e3:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8007e6:	ff 4d e4             	decl   -0x1c(%ebp)
  8007e9:	89 f0                	mov    %esi,%eax
  8007eb:	8d 70 01             	lea    0x1(%eax),%esi
  8007ee:	8a 00                	mov    (%eax),%al
  8007f0:	0f be d8             	movsbl %al,%ebx
  8007f3:	85 db                	test   %ebx,%ebx
  8007f5:	74 24                	je     80081b <vprintfmt+0x24b>
  8007f7:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8007fb:	78 b8                	js     8007b5 <vprintfmt+0x1e5>
  8007fd:	ff 4d e0             	decl   -0x20(%ebp)
  800800:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800804:	79 af                	jns    8007b5 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800806:	eb 13                	jmp    80081b <vprintfmt+0x24b>
				putch(' ', putdat);
  800808:	83 ec 08             	sub    $0x8,%esp
  80080b:	ff 75 0c             	pushl  0xc(%ebp)
  80080e:	6a 20                	push   $0x20
  800810:	8b 45 08             	mov    0x8(%ebp),%eax
  800813:	ff d0                	call   *%eax
  800815:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800818:	ff 4d e4             	decl   -0x1c(%ebp)
  80081b:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80081f:	7f e7                	jg     800808 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800821:	e9 78 01 00 00       	jmp    80099e <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800826:	83 ec 08             	sub    $0x8,%esp
  800829:	ff 75 e8             	pushl  -0x18(%ebp)
  80082c:	8d 45 14             	lea    0x14(%ebp),%eax
  80082f:	50                   	push   %eax
  800830:	e8 3c fd ff ff       	call   800571 <getint>
  800835:	83 c4 10             	add    $0x10,%esp
  800838:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80083b:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  80083e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800841:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800844:	85 d2                	test   %edx,%edx
  800846:	79 23                	jns    80086b <vprintfmt+0x29b>
				putch('-', putdat);
  800848:	83 ec 08             	sub    $0x8,%esp
  80084b:	ff 75 0c             	pushl  0xc(%ebp)
  80084e:	6a 2d                	push   $0x2d
  800850:	8b 45 08             	mov    0x8(%ebp),%eax
  800853:	ff d0                	call   *%eax
  800855:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800858:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80085b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80085e:	f7 d8                	neg    %eax
  800860:	83 d2 00             	adc    $0x0,%edx
  800863:	f7 da                	neg    %edx
  800865:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800868:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  80086b:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800872:	e9 bc 00 00 00       	jmp    800933 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800877:	83 ec 08             	sub    $0x8,%esp
  80087a:	ff 75 e8             	pushl  -0x18(%ebp)
  80087d:	8d 45 14             	lea    0x14(%ebp),%eax
  800880:	50                   	push   %eax
  800881:	e8 84 fc ff ff       	call   80050a <getuint>
  800886:	83 c4 10             	add    $0x10,%esp
  800889:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80088c:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  80088f:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800896:	e9 98 00 00 00       	jmp    800933 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  80089b:	83 ec 08             	sub    $0x8,%esp
  80089e:	ff 75 0c             	pushl  0xc(%ebp)
  8008a1:	6a 58                	push   $0x58
  8008a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8008a6:	ff d0                	call   *%eax
  8008a8:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8008ab:	83 ec 08             	sub    $0x8,%esp
  8008ae:	ff 75 0c             	pushl  0xc(%ebp)
  8008b1:	6a 58                	push   $0x58
  8008b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8008b6:	ff d0                	call   *%eax
  8008b8:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8008bb:	83 ec 08             	sub    $0x8,%esp
  8008be:	ff 75 0c             	pushl  0xc(%ebp)
  8008c1:	6a 58                	push   $0x58
  8008c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8008c6:	ff d0                	call   *%eax
  8008c8:	83 c4 10             	add    $0x10,%esp
			break;
  8008cb:	e9 ce 00 00 00       	jmp    80099e <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  8008d0:	83 ec 08             	sub    $0x8,%esp
  8008d3:	ff 75 0c             	pushl  0xc(%ebp)
  8008d6:	6a 30                	push   $0x30
  8008d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8008db:	ff d0                	call   *%eax
  8008dd:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  8008e0:	83 ec 08             	sub    $0x8,%esp
  8008e3:	ff 75 0c             	pushl  0xc(%ebp)
  8008e6:	6a 78                	push   $0x78
  8008e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8008eb:	ff d0                	call   *%eax
  8008ed:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  8008f0:	8b 45 14             	mov    0x14(%ebp),%eax
  8008f3:	83 c0 04             	add    $0x4,%eax
  8008f6:	89 45 14             	mov    %eax,0x14(%ebp)
  8008f9:	8b 45 14             	mov    0x14(%ebp),%eax
  8008fc:	83 e8 04             	sub    $0x4,%eax
  8008ff:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800901:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800904:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  80090b:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800912:	eb 1f                	jmp    800933 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800914:	83 ec 08             	sub    $0x8,%esp
  800917:	ff 75 e8             	pushl  -0x18(%ebp)
  80091a:	8d 45 14             	lea    0x14(%ebp),%eax
  80091d:	50                   	push   %eax
  80091e:	e8 e7 fb ff ff       	call   80050a <getuint>
  800923:	83 c4 10             	add    $0x10,%esp
  800926:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800929:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  80092c:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800933:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800937:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80093a:	83 ec 04             	sub    $0x4,%esp
  80093d:	52                   	push   %edx
  80093e:	ff 75 e4             	pushl  -0x1c(%ebp)
  800941:	50                   	push   %eax
  800942:	ff 75 f4             	pushl  -0xc(%ebp)
  800945:	ff 75 f0             	pushl  -0x10(%ebp)
  800948:	ff 75 0c             	pushl  0xc(%ebp)
  80094b:	ff 75 08             	pushl  0x8(%ebp)
  80094e:	e8 00 fb ff ff       	call   800453 <printnum>
  800953:	83 c4 20             	add    $0x20,%esp
			break;
  800956:	eb 46                	jmp    80099e <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  800958:	83 ec 08             	sub    $0x8,%esp
  80095b:	ff 75 0c             	pushl  0xc(%ebp)
  80095e:	53                   	push   %ebx
  80095f:	8b 45 08             	mov    0x8(%ebp),%eax
  800962:	ff d0                	call   *%eax
  800964:	83 c4 10             	add    $0x10,%esp
			break;
  800967:	eb 35                	jmp    80099e <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  800969:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  800970:	eb 2c                	jmp    80099e <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800972:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  800979:	eb 23                	jmp    80099e <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  80097b:	83 ec 08             	sub    $0x8,%esp
  80097e:	ff 75 0c             	pushl  0xc(%ebp)
  800981:	6a 25                	push   $0x25
  800983:	8b 45 08             	mov    0x8(%ebp),%eax
  800986:	ff d0                	call   *%eax
  800988:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  80098b:	ff 4d 10             	decl   0x10(%ebp)
  80098e:	eb 03                	jmp    800993 <vprintfmt+0x3c3>
  800990:	ff 4d 10             	decl   0x10(%ebp)
  800993:	8b 45 10             	mov    0x10(%ebp),%eax
  800996:	48                   	dec    %eax
  800997:	8a 00                	mov    (%eax),%al
  800999:	3c 25                	cmp    $0x25,%al
  80099b:	75 f3                	jne    800990 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  80099d:	90                   	nop
		}
	}
  80099e:	e9 35 fc ff ff       	jmp    8005d8 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  8009a3:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  8009a4:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8009a7:	5b                   	pop    %ebx
  8009a8:	5e                   	pop    %esi
  8009a9:	5d                   	pop    %ebp
  8009aa:	c3                   	ret    

008009ab <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  8009ab:	55                   	push   %ebp
  8009ac:	89 e5                	mov    %esp,%ebp
  8009ae:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  8009b1:	8d 45 10             	lea    0x10(%ebp),%eax
  8009b4:	83 c0 04             	add    $0x4,%eax
  8009b7:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  8009ba:	8b 45 10             	mov    0x10(%ebp),%eax
  8009bd:	ff 75 f4             	pushl  -0xc(%ebp)
  8009c0:	50                   	push   %eax
  8009c1:	ff 75 0c             	pushl  0xc(%ebp)
  8009c4:	ff 75 08             	pushl  0x8(%ebp)
  8009c7:	e8 04 fc ff ff       	call   8005d0 <vprintfmt>
  8009cc:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  8009cf:	90                   	nop
  8009d0:	c9                   	leave  
  8009d1:	c3                   	ret    

008009d2 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  8009d2:	55                   	push   %ebp
  8009d3:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  8009d5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8009d8:	8b 40 08             	mov    0x8(%eax),%eax
  8009db:	8d 50 01             	lea    0x1(%eax),%edx
  8009de:	8b 45 0c             	mov    0xc(%ebp),%eax
  8009e1:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  8009e4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8009e7:	8b 10                	mov    (%eax),%edx
  8009e9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8009ec:	8b 40 04             	mov    0x4(%eax),%eax
  8009ef:	39 c2                	cmp    %eax,%edx
  8009f1:	73 12                	jae    800a05 <sprintputch+0x33>
		*b->buf++ = ch;
  8009f3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8009f6:	8b 00                	mov    (%eax),%eax
  8009f8:	8d 48 01             	lea    0x1(%eax),%ecx
  8009fb:	8b 55 0c             	mov    0xc(%ebp),%edx
  8009fe:	89 0a                	mov    %ecx,(%edx)
  800a00:	8b 55 08             	mov    0x8(%ebp),%edx
  800a03:	88 10                	mov    %dl,(%eax)
}
  800a05:	90                   	nop
  800a06:	5d                   	pop    %ebp
  800a07:	c3                   	ret    

00800a08 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800a08:	55                   	push   %ebp
  800a09:	89 e5                	mov    %esp,%ebp
  800a0b:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800a0e:	8b 45 08             	mov    0x8(%ebp),%eax
  800a11:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800a14:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a17:	8d 50 ff             	lea    -0x1(%eax),%edx
  800a1a:	8b 45 08             	mov    0x8(%ebp),%eax
  800a1d:	01 d0                	add    %edx,%eax
  800a1f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a22:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800a29:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800a2d:	74 06                	je     800a35 <vsnprintf+0x2d>
  800a2f:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800a33:	7f 07                	jg     800a3c <vsnprintf+0x34>
		return -E_INVAL;
  800a35:	b8 03 00 00 00       	mov    $0x3,%eax
  800a3a:	eb 20                	jmp    800a5c <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800a3c:	ff 75 14             	pushl  0x14(%ebp)
  800a3f:	ff 75 10             	pushl  0x10(%ebp)
  800a42:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800a45:	50                   	push   %eax
  800a46:	68 d2 09 80 00       	push   $0x8009d2
  800a4b:	e8 80 fb ff ff       	call   8005d0 <vprintfmt>
  800a50:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800a53:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800a56:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800a59:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800a5c:	c9                   	leave  
  800a5d:	c3                   	ret    

00800a5e <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800a5e:	55                   	push   %ebp
  800a5f:	89 e5                	mov    %esp,%ebp
  800a61:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800a64:	8d 45 10             	lea    0x10(%ebp),%eax
  800a67:	83 c0 04             	add    $0x4,%eax
  800a6a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800a6d:	8b 45 10             	mov    0x10(%ebp),%eax
  800a70:	ff 75 f4             	pushl  -0xc(%ebp)
  800a73:	50                   	push   %eax
  800a74:	ff 75 0c             	pushl  0xc(%ebp)
  800a77:	ff 75 08             	pushl  0x8(%ebp)
  800a7a:	e8 89 ff ff ff       	call   800a08 <vsnprintf>
  800a7f:	83 c4 10             	add    $0x10,%esp
  800a82:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800a85:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800a88:	c9                   	leave  
  800a89:	c3                   	ret    

00800a8a <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800a8a:	55                   	push   %ebp
  800a8b:	89 e5                	mov    %esp,%ebp
  800a8d:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800a90:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800a97:	eb 06                	jmp    800a9f <strlen+0x15>
		n++;
  800a99:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800a9c:	ff 45 08             	incl   0x8(%ebp)
  800a9f:	8b 45 08             	mov    0x8(%ebp),%eax
  800aa2:	8a 00                	mov    (%eax),%al
  800aa4:	84 c0                	test   %al,%al
  800aa6:	75 f1                	jne    800a99 <strlen+0xf>
		n++;
	return n;
  800aa8:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800aab:	c9                   	leave  
  800aac:	c3                   	ret    

00800aad <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800aad:	55                   	push   %ebp
  800aae:	89 e5                	mov    %esp,%ebp
  800ab0:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800ab3:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800aba:	eb 09                	jmp    800ac5 <strnlen+0x18>
		n++;
  800abc:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800abf:	ff 45 08             	incl   0x8(%ebp)
  800ac2:	ff 4d 0c             	decl   0xc(%ebp)
  800ac5:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800ac9:	74 09                	je     800ad4 <strnlen+0x27>
  800acb:	8b 45 08             	mov    0x8(%ebp),%eax
  800ace:	8a 00                	mov    (%eax),%al
  800ad0:	84 c0                	test   %al,%al
  800ad2:	75 e8                	jne    800abc <strnlen+0xf>
		n++;
	return n;
  800ad4:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800ad7:	c9                   	leave  
  800ad8:	c3                   	ret    

00800ad9 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800ad9:	55                   	push   %ebp
  800ada:	89 e5                	mov    %esp,%ebp
  800adc:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800adf:	8b 45 08             	mov    0x8(%ebp),%eax
  800ae2:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800ae5:	90                   	nop
  800ae6:	8b 45 08             	mov    0x8(%ebp),%eax
  800ae9:	8d 50 01             	lea    0x1(%eax),%edx
  800aec:	89 55 08             	mov    %edx,0x8(%ebp)
  800aef:	8b 55 0c             	mov    0xc(%ebp),%edx
  800af2:	8d 4a 01             	lea    0x1(%edx),%ecx
  800af5:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800af8:	8a 12                	mov    (%edx),%dl
  800afa:	88 10                	mov    %dl,(%eax)
  800afc:	8a 00                	mov    (%eax),%al
  800afe:	84 c0                	test   %al,%al
  800b00:	75 e4                	jne    800ae6 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800b02:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800b05:	c9                   	leave  
  800b06:	c3                   	ret    

00800b07 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800b07:	55                   	push   %ebp
  800b08:	89 e5                	mov    %esp,%ebp
  800b0a:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800b0d:	8b 45 08             	mov    0x8(%ebp),%eax
  800b10:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800b13:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800b1a:	eb 1f                	jmp    800b3b <strncpy+0x34>
		*dst++ = *src;
  800b1c:	8b 45 08             	mov    0x8(%ebp),%eax
  800b1f:	8d 50 01             	lea    0x1(%eax),%edx
  800b22:	89 55 08             	mov    %edx,0x8(%ebp)
  800b25:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b28:	8a 12                	mov    (%edx),%dl
  800b2a:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800b2c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b2f:	8a 00                	mov    (%eax),%al
  800b31:	84 c0                	test   %al,%al
  800b33:	74 03                	je     800b38 <strncpy+0x31>
			src++;
  800b35:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800b38:	ff 45 fc             	incl   -0x4(%ebp)
  800b3b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800b3e:	3b 45 10             	cmp    0x10(%ebp),%eax
  800b41:	72 d9                	jb     800b1c <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800b43:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800b46:	c9                   	leave  
  800b47:	c3                   	ret    

00800b48 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800b48:	55                   	push   %ebp
  800b49:	89 e5                	mov    %esp,%ebp
  800b4b:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800b4e:	8b 45 08             	mov    0x8(%ebp),%eax
  800b51:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800b54:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800b58:	74 30                	je     800b8a <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800b5a:	eb 16                	jmp    800b72 <strlcpy+0x2a>
			*dst++ = *src++;
  800b5c:	8b 45 08             	mov    0x8(%ebp),%eax
  800b5f:	8d 50 01             	lea    0x1(%eax),%edx
  800b62:	89 55 08             	mov    %edx,0x8(%ebp)
  800b65:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b68:	8d 4a 01             	lea    0x1(%edx),%ecx
  800b6b:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800b6e:	8a 12                	mov    (%edx),%dl
  800b70:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800b72:	ff 4d 10             	decl   0x10(%ebp)
  800b75:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800b79:	74 09                	je     800b84 <strlcpy+0x3c>
  800b7b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b7e:	8a 00                	mov    (%eax),%al
  800b80:	84 c0                	test   %al,%al
  800b82:	75 d8                	jne    800b5c <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800b84:	8b 45 08             	mov    0x8(%ebp),%eax
  800b87:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800b8a:	8b 55 08             	mov    0x8(%ebp),%edx
  800b8d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800b90:	29 c2                	sub    %eax,%edx
  800b92:	89 d0                	mov    %edx,%eax
}
  800b94:	c9                   	leave  
  800b95:	c3                   	ret    

00800b96 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800b96:	55                   	push   %ebp
  800b97:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800b99:	eb 06                	jmp    800ba1 <strcmp+0xb>
		p++, q++;
  800b9b:	ff 45 08             	incl   0x8(%ebp)
  800b9e:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800ba1:	8b 45 08             	mov    0x8(%ebp),%eax
  800ba4:	8a 00                	mov    (%eax),%al
  800ba6:	84 c0                	test   %al,%al
  800ba8:	74 0e                	je     800bb8 <strcmp+0x22>
  800baa:	8b 45 08             	mov    0x8(%ebp),%eax
  800bad:	8a 10                	mov    (%eax),%dl
  800baf:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bb2:	8a 00                	mov    (%eax),%al
  800bb4:	38 c2                	cmp    %al,%dl
  800bb6:	74 e3                	je     800b9b <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800bb8:	8b 45 08             	mov    0x8(%ebp),%eax
  800bbb:	8a 00                	mov    (%eax),%al
  800bbd:	0f b6 d0             	movzbl %al,%edx
  800bc0:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bc3:	8a 00                	mov    (%eax),%al
  800bc5:	0f b6 c0             	movzbl %al,%eax
  800bc8:	29 c2                	sub    %eax,%edx
  800bca:	89 d0                	mov    %edx,%eax
}
  800bcc:	5d                   	pop    %ebp
  800bcd:	c3                   	ret    

00800bce <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800bce:	55                   	push   %ebp
  800bcf:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800bd1:	eb 09                	jmp    800bdc <strncmp+0xe>
		n--, p++, q++;
  800bd3:	ff 4d 10             	decl   0x10(%ebp)
  800bd6:	ff 45 08             	incl   0x8(%ebp)
  800bd9:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800bdc:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800be0:	74 17                	je     800bf9 <strncmp+0x2b>
  800be2:	8b 45 08             	mov    0x8(%ebp),%eax
  800be5:	8a 00                	mov    (%eax),%al
  800be7:	84 c0                	test   %al,%al
  800be9:	74 0e                	je     800bf9 <strncmp+0x2b>
  800beb:	8b 45 08             	mov    0x8(%ebp),%eax
  800bee:	8a 10                	mov    (%eax),%dl
  800bf0:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bf3:	8a 00                	mov    (%eax),%al
  800bf5:	38 c2                	cmp    %al,%dl
  800bf7:	74 da                	je     800bd3 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800bf9:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800bfd:	75 07                	jne    800c06 <strncmp+0x38>
		return 0;
  800bff:	b8 00 00 00 00       	mov    $0x0,%eax
  800c04:	eb 14                	jmp    800c1a <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800c06:	8b 45 08             	mov    0x8(%ebp),%eax
  800c09:	8a 00                	mov    (%eax),%al
  800c0b:	0f b6 d0             	movzbl %al,%edx
  800c0e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c11:	8a 00                	mov    (%eax),%al
  800c13:	0f b6 c0             	movzbl %al,%eax
  800c16:	29 c2                	sub    %eax,%edx
  800c18:	89 d0                	mov    %edx,%eax
}
  800c1a:	5d                   	pop    %ebp
  800c1b:	c3                   	ret    

00800c1c <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800c1c:	55                   	push   %ebp
  800c1d:	89 e5                	mov    %esp,%ebp
  800c1f:	83 ec 04             	sub    $0x4,%esp
  800c22:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c25:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800c28:	eb 12                	jmp    800c3c <strchr+0x20>
		if (*s == c)
  800c2a:	8b 45 08             	mov    0x8(%ebp),%eax
  800c2d:	8a 00                	mov    (%eax),%al
  800c2f:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800c32:	75 05                	jne    800c39 <strchr+0x1d>
			return (char *) s;
  800c34:	8b 45 08             	mov    0x8(%ebp),%eax
  800c37:	eb 11                	jmp    800c4a <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800c39:	ff 45 08             	incl   0x8(%ebp)
  800c3c:	8b 45 08             	mov    0x8(%ebp),%eax
  800c3f:	8a 00                	mov    (%eax),%al
  800c41:	84 c0                	test   %al,%al
  800c43:	75 e5                	jne    800c2a <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800c45:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800c4a:	c9                   	leave  
  800c4b:	c3                   	ret    

00800c4c <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800c4c:	55                   	push   %ebp
  800c4d:	89 e5                	mov    %esp,%ebp
  800c4f:	83 ec 04             	sub    $0x4,%esp
  800c52:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c55:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800c58:	eb 0d                	jmp    800c67 <strfind+0x1b>
		if (*s == c)
  800c5a:	8b 45 08             	mov    0x8(%ebp),%eax
  800c5d:	8a 00                	mov    (%eax),%al
  800c5f:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800c62:	74 0e                	je     800c72 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800c64:	ff 45 08             	incl   0x8(%ebp)
  800c67:	8b 45 08             	mov    0x8(%ebp),%eax
  800c6a:	8a 00                	mov    (%eax),%al
  800c6c:	84 c0                	test   %al,%al
  800c6e:	75 ea                	jne    800c5a <strfind+0xe>
  800c70:	eb 01                	jmp    800c73 <strfind+0x27>
		if (*s == c)
			break;
  800c72:	90                   	nop
	return (char *) s;
  800c73:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800c76:	c9                   	leave  
  800c77:	c3                   	ret    

00800c78 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800c78:	55                   	push   %ebp
  800c79:	89 e5                	mov    %esp,%ebp
  800c7b:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800c7e:	8b 45 08             	mov    0x8(%ebp),%eax
  800c81:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800c84:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800c88:	76 63                	jbe    800ced <memset+0x75>
		uint64 data_block = c;
  800c8a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c8d:	99                   	cltd   
  800c8e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c91:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800c94:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c97:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c9a:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800c9e:	c1 e0 08             	shl    $0x8,%eax
  800ca1:	09 45 f0             	or     %eax,-0x10(%ebp)
  800ca4:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800ca7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800caa:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800cad:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800cb1:	c1 e0 10             	shl    $0x10,%eax
  800cb4:	09 45 f0             	or     %eax,-0x10(%ebp)
  800cb7:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800cba:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800cbd:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800cc0:	89 c2                	mov    %eax,%edx
  800cc2:	b8 00 00 00 00       	mov    $0x0,%eax
  800cc7:	09 45 f0             	or     %eax,-0x10(%ebp)
  800cca:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800ccd:	eb 18                	jmp    800ce7 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800ccf:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800cd2:	8d 41 08             	lea    0x8(%ecx),%eax
  800cd5:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800cd8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800cdb:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800cde:	89 01                	mov    %eax,(%ecx)
  800ce0:	89 51 04             	mov    %edx,0x4(%ecx)
  800ce3:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800ce7:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800ceb:	77 e2                	ja     800ccf <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800ced:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800cf1:	74 23                	je     800d16 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800cf3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800cf6:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800cf9:	eb 0e                	jmp    800d09 <memset+0x91>
			*p8++ = (uint8)c;
  800cfb:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800cfe:	8d 50 01             	lea    0x1(%eax),%edx
  800d01:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800d04:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d07:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800d09:	8b 45 10             	mov    0x10(%ebp),%eax
  800d0c:	8d 50 ff             	lea    -0x1(%eax),%edx
  800d0f:	89 55 10             	mov    %edx,0x10(%ebp)
  800d12:	85 c0                	test   %eax,%eax
  800d14:	75 e5                	jne    800cfb <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800d16:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800d19:	c9                   	leave  
  800d1a:	c3                   	ret    

00800d1b <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800d1b:	55                   	push   %ebp
  800d1c:	89 e5                	mov    %esp,%ebp
  800d1e:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800d21:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d24:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800d27:	8b 45 08             	mov    0x8(%ebp),%eax
  800d2a:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800d2d:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800d31:	76 24                	jbe    800d57 <memcpy+0x3c>
		while(n >= 8){
  800d33:	eb 1c                	jmp    800d51 <memcpy+0x36>
			*d64 = *s64;
  800d35:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d38:	8b 50 04             	mov    0x4(%eax),%edx
  800d3b:	8b 00                	mov    (%eax),%eax
  800d3d:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  800d40:	89 01                	mov    %eax,(%ecx)
  800d42:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  800d45:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  800d49:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  800d4d:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  800d51:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800d55:	77 de                	ja     800d35 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  800d57:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800d5b:	74 31                	je     800d8e <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  800d5d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d60:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  800d63:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800d66:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  800d69:	eb 16                	jmp    800d81 <memcpy+0x66>
			*d8++ = *s8++;
  800d6b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d6e:	8d 50 01             	lea    0x1(%eax),%edx
  800d71:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800d74:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d77:	8d 4a 01             	lea    0x1(%edx),%ecx
  800d7a:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  800d7d:	8a 12                	mov    (%edx),%dl
  800d7f:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  800d81:	8b 45 10             	mov    0x10(%ebp),%eax
  800d84:	8d 50 ff             	lea    -0x1(%eax),%edx
  800d87:	89 55 10             	mov    %edx,0x10(%ebp)
  800d8a:	85 c0                	test   %eax,%eax
  800d8c:	75 dd                	jne    800d6b <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  800d8e:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800d91:	c9                   	leave  
  800d92:	c3                   	ret    

00800d93 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  800d93:	55                   	push   %ebp
  800d94:	89 e5                	mov    %esp,%ebp
  800d96:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  800d99:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d9c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  800d9f:	8b 45 08             	mov    0x8(%ebp),%eax
  800da2:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  800da5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800da8:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800dab:	73 50                	jae    800dfd <memmove+0x6a>
  800dad:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800db0:	8b 45 10             	mov    0x10(%ebp),%eax
  800db3:	01 d0                	add    %edx,%eax
  800db5:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800db8:	76 43                	jbe    800dfd <memmove+0x6a>
		s += n;
  800dba:	8b 45 10             	mov    0x10(%ebp),%eax
  800dbd:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  800dc0:	8b 45 10             	mov    0x10(%ebp),%eax
  800dc3:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  800dc6:	eb 10                	jmp    800dd8 <memmove+0x45>
			*--d = *--s;
  800dc8:	ff 4d f8             	decl   -0x8(%ebp)
  800dcb:	ff 4d fc             	decl   -0x4(%ebp)
  800dce:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800dd1:	8a 10                	mov    (%eax),%dl
  800dd3:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800dd6:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  800dd8:	8b 45 10             	mov    0x10(%ebp),%eax
  800ddb:	8d 50 ff             	lea    -0x1(%eax),%edx
  800dde:	89 55 10             	mov    %edx,0x10(%ebp)
  800de1:	85 c0                	test   %eax,%eax
  800de3:	75 e3                	jne    800dc8 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  800de5:	eb 23                	jmp    800e0a <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  800de7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800dea:	8d 50 01             	lea    0x1(%eax),%edx
  800ded:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800df0:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800df3:	8d 4a 01             	lea    0x1(%edx),%ecx
  800df6:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  800df9:	8a 12                	mov    (%edx),%dl
  800dfb:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  800dfd:	8b 45 10             	mov    0x10(%ebp),%eax
  800e00:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e03:	89 55 10             	mov    %edx,0x10(%ebp)
  800e06:	85 c0                	test   %eax,%eax
  800e08:	75 dd                	jne    800de7 <memmove+0x54>
			*d++ = *s++;

	return dst;
  800e0a:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800e0d:	c9                   	leave  
  800e0e:	c3                   	ret    

00800e0f <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  800e0f:	55                   	push   %ebp
  800e10:	89 e5                	mov    %esp,%ebp
  800e12:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  800e15:	8b 45 08             	mov    0x8(%ebp),%eax
  800e18:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  800e1b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e1e:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  800e21:	eb 2a                	jmp    800e4d <memcmp+0x3e>
		if (*s1 != *s2)
  800e23:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e26:	8a 10                	mov    (%eax),%dl
  800e28:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e2b:	8a 00                	mov    (%eax),%al
  800e2d:	38 c2                	cmp    %al,%dl
  800e2f:	74 16                	je     800e47 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  800e31:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e34:	8a 00                	mov    (%eax),%al
  800e36:	0f b6 d0             	movzbl %al,%edx
  800e39:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e3c:	8a 00                	mov    (%eax),%al
  800e3e:	0f b6 c0             	movzbl %al,%eax
  800e41:	29 c2                	sub    %eax,%edx
  800e43:	89 d0                	mov    %edx,%eax
  800e45:	eb 18                	jmp    800e5f <memcmp+0x50>
		s1++, s2++;
  800e47:	ff 45 fc             	incl   -0x4(%ebp)
  800e4a:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  800e4d:	8b 45 10             	mov    0x10(%ebp),%eax
  800e50:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e53:	89 55 10             	mov    %edx,0x10(%ebp)
  800e56:	85 c0                	test   %eax,%eax
  800e58:	75 c9                	jne    800e23 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  800e5a:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800e5f:	c9                   	leave  
  800e60:	c3                   	ret    

00800e61 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  800e61:	55                   	push   %ebp
  800e62:	89 e5                	mov    %esp,%ebp
  800e64:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  800e67:	8b 55 08             	mov    0x8(%ebp),%edx
  800e6a:	8b 45 10             	mov    0x10(%ebp),%eax
  800e6d:	01 d0                	add    %edx,%eax
  800e6f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  800e72:	eb 15                	jmp    800e89 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  800e74:	8b 45 08             	mov    0x8(%ebp),%eax
  800e77:	8a 00                	mov    (%eax),%al
  800e79:	0f b6 d0             	movzbl %al,%edx
  800e7c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e7f:	0f b6 c0             	movzbl %al,%eax
  800e82:	39 c2                	cmp    %eax,%edx
  800e84:	74 0d                	je     800e93 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  800e86:	ff 45 08             	incl   0x8(%ebp)
  800e89:	8b 45 08             	mov    0x8(%ebp),%eax
  800e8c:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  800e8f:	72 e3                	jb     800e74 <memfind+0x13>
  800e91:	eb 01                	jmp    800e94 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  800e93:	90                   	nop
	return (void *) s;
  800e94:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800e97:	c9                   	leave  
  800e98:	c3                   	ret    

00800e99 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  800e99:	55                   	push   %ebp
  800e9a:	89 e5                	mov    %esp,%ebp
  800e9c:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  800e9f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  800ea6:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  800ead:	eb 03                	jmp    800eb2 <strtol+0x19>
		s++;
  800eaf:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  800eb2:	8b 45 08             	mov    0x8(%ebp),%eax
  800eb5:	8a 00                	mov    (%eax),%al
  800eb7:	3c 20                	cmp    $0x20,%al
  800eb9:	74 f4                	je     800eaf <strtol+0x16>
  800ebb:	8b 45 08             	mov    0x8(%ebp),%eax
  800ebe:	8a 00                	mov    (%eax),%al
  800ec0:	3c 09                	cmp    $0x9,%al
  800ec2:	74 eb                	je     800eaf <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  800ec4:	8b 45 08             	mov    0x8(%ebp),%eax
  800ec7:	8a 00                	mov    (%eax),%al
  800ec9:	3c 2b                	cmp    $0x2b,%al
  800ecb:	75 05                	jne    800ed2 <strtol+0x39>
		s++;
  800ecd:	ff 45 08             	incl   0x8(%ebp)
  800ed0:	eb 13                	jmp    800ee5 <strtol+0x4c>
	else if (*s == '-')
  800ed2:	8b 45 08             	mov    0x8(%ebp),%eax
  800ed5:	8a 00                	mov    (%eax),%al
  800ed7:	3c 2d                	cmp    $0x2d,%al
  800ed9:	75 0a                	jne    800ee5 <strtol+0x4c>
		s++, neg = 1;
  800edb:	ff 45 08             	incl   0x8(%ebp)
  800ede:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  800ee5:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800ee9:	74 06                	je     800ef1 <strtol+0x58>
  800eeb:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  800eef:	75 20                	jne    800f11 <strtol+0x78>
  800ef1:	8b 45 08             	mov    0x8(%ebp),%eax
  800ef4:	8a 00                	mov    (%eax),%al
  800ef6:	3c 30                	cmp    $0x30,%al
  800ef8:	75 17                	jne    800f11 <strtol+0x78>
  800efa:	8b 45 08             	mov    0x8(%ebp),%eax
  800efd:	40                   	inc    %eax
  800efe:	8a 00                	mov    (%eax),%al
  800f00:	3c 78                	cmp    $0x78,%al
  800f02:	75 0d                	jne    800f11 <strtol+0x78>
		s += 2, base = 16;
  800f04:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  800f08:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  800f0f:	eb 28                	jmp    800f39 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  800f11:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f15:	75 15                	jne    800f2c <strtol+0x93>
  800f17:	8b 45 08             	mov    0x8(%ebp),%eax
  800f1a:	8a 00                	mov    (%eax),%al
  800f1c:	3c 30                	cmp    $0x30,%al
  800f1e:	75 0c                	jne    800f2c <strtol+0x93>
		s++, base = 8;
  800f20:	ff 45 08             	incl   0x8(%ebp)
  800f23:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  800f2a:	eb 0d                	jmp    800f39 <strtol+0xa0>
	else if (base == 0)
  800f2c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f30:	75 07                	jne    800f39 <strtol+0xa0>
		base = 10;
  800f32:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  800f39:	8b 45 08             	mov    0x8(%ebp),%eax
  800f3c:	8a 00                	mov    (%eax),%al
  800f3e:	3c 2f                	cmp    $0x2f,%al
  800f40:	7e 19                	jle    800f5b <strtol+0xc2>
  800f42:	8b 45 08             	mov    0x8(%ebp),%eax
  800f45:	8a 00                	mov    (%eax),%al
  800f47:	3c 39                	cmp    $0x39,%al
  800f49:	7f 10                	jg     800f5b <strtol+0xc2>
			dig = *s - '0';
  800f4b:	8b 45 08             	mov    0x8(%ebp),%eax
  800f4e:	8a 00                	mov    (%eax),%al
  800f50:	0f be c0             	movsbl %al,%eax
  800f53:	83 e8 30             	sub    $0x30,%eax
  800f56:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800f59:	eb 42                	jmp    800f9d <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  800f5b:	8b 45 08             	mov    0x8(%ebp),%eax
  800f5e:	8a 00                	mov    (%eax),%al
  800f60:	3c 60                	cmp    $0x60,%al
  800f62:	7e 19                	jle    800f7d <strtol+0xe4>
  800f64:	8b 45 08             	mov    0x8(%ebp),%eax
  800f67:	8a 00                	mov    (%eax),%al
  800f69:	3c 7a                	cmp    $0x7a,%al
  800f6b:	7f 10                	jg     800f7d <strtol+0xe4>
			dig = *s - 'a' + 10;
  800f6d:	8b 45 08             	mov    0x8(%ebp),%eax
  800f70:	8a 00                	mov    (%eax),%al
  800f72:	0f be c0             	movsbl %al,%eax
  800f75:	83 e8 57             	sub    $0x57,%eax
  800f78:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800f7b:	eb 20                	jmp    800f9d <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  800f7d:	8b 45 08             	mov    0x8(%ebp),%eax
  800f80:	8a 00                	mov    (%eax),%al
  800f82:	3c 40                	cmp    $0x40,%al
  800f84:	7e 39                	jle    800fbf <strtol+0x126>
  800f86:	8b 45 08             	mov    0x8(%ebp),%eax
  800f89:	8a 00                	mov    (%eax),%al
  800f8b:	3c 5a                	cmp    $0x5a,%al
  800f8d:	7f 30                	jg     800fbf <strtol+0x126>
			dig = *s - 'A' + 10;
  800f8f:	8b 45 08             	mov    0x8(%ebp),%eax
  800f92:	8a 00                	mov    (%eax),%al
  800f94:	0f be c0             	movsbl %al,%eax
  800f97:	83 e8 37             	sub    $0x37,%eax
  800f9a:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  800f9d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800fa0:	3b 45 10             	cmp    0x10(%ebp),%eax
  800fa3:	7d 19                	jge    800fbe <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  800fa5:	ff 45 08             	incl   0x8(%ebp)
  800fa8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800fab:	0f af 45 10          	imul   0x10(%ebp),%eax
  800faf:	89 c2                	mov    %eax,%edx
  800fb1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800fb4:	01 d0                	add    %edx,%eax
  800fb6:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  800fb9:	e9 7b ff ff ff       	jmp    800f39 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  800fbe:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  800fbf:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800fc3:	74 08                	je     800fcd <strtol+0x134>
		*endptr = (char *) s;
  800fc5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fc8:	8b 55 08             	mov    0x8(%ebp),%edx
  800fcb:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  800fcd:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  800fd1:	74 07                	je     800fda <strtol+0x141>
  800fd3:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800fd6:	f7 d8                	neg    %eax
  800fd8:	eb 03                	jmp    800fdd <strtol+0x144>
  800fda:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800fdd:	c9                   	leave  
  800fde:	c3                   	ret    

00800fdf <ltostr>:

void
ltostr(long value, char *str)
{
  800fdf:	55                   	push   %ebp
  800fe0:	89 e5                	mov    %esp,%ebp
  800fe2:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  800fe5:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  800fec:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  800ff3:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800ff7:	79 13                	jns    80100c <ltostr+0x2d>
	{
		neg = 1;
  800ff9:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801000:	8b 45 0c             	mov    0xc(%ebp),%eax
  801003:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801006:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801009:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  80100c:	8b 45 08             	mov    0x8(%ebp),%eax
  80100f:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801014:	99                   	cltd   
  801015:	f7 f9                	idiv   %ecx
  801017:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  80101a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80101d:	8d 50 01             	lea    0x1(%eax),%edx
  801020:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801023:	89 c2                	mov    %eax,%edx
  801025:	8b 45 0c             	mov    0xc(%ebp),%eax
  801028:	01 d0                	add    %edx,%eax
  80102a:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80102d:	83 c2 30             	add    $0x30,%edx
  801030:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801032:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801035:	b8 67 66 66 66       	mov    $0x66666667,%eax
  80103a:	f7 e9                	imul   %ecx
  80103c:	c1 fa 02             	sar    $0x2,%edx
  80103f:	89 c8                	mov    %ecx,%eax
  801041:	c1 f8 1f             	sar    $0x1f,%eax
  801044:	29 c2                	sub    %eax,%edx
  801046:	89 d0                	mov    %edx,%eax
  801048:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  80104b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80104f:	75 bb                	jne    80100c <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801051:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801058:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80105b:	48                   	dec    %eax
  80105c:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  80105f:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801063:	74 3d                	je     8010a2 <ltostr+0xc3>
		start = 1 ;
  801065:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  80106c:	eb 34                	jmp    8010a2 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  80106e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801071:	8b 45 0c             	mov    0xc(%ebp),%eax
  801074:	01 d0                	add    %edx,%eax
  801076:	8a 00                	mov    (%eax),%al
  801078:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  80107b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80107e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801081:	01 c2                	add    %eax,%edx
  801083:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801086:	8b 45 0c             	mov    0xc(%ebp),%eax
  801089:	01 c8                	add    %ecx,%eax
  80108b:	8a 00                	mov    (%eax),%al
  80108d:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  80108f:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801092:	8b 45 0c             	mov    0xc(%ebp),%eax
  801095:	01 c2                	add    %eax,%edx
  801097:	8a 45 eb             	mov    -0x15(%ebp),%al
  80109a:	88 02                	mov    %al,(%edx)
		start++ ;
  80109c:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  80109f:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8010a2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8010a5:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8010a8:	7c c4                	jl     80106e <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  8010aa:	8b 55 f8             	mov    -0x8(%ebp),%edx
  8010ad:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010b0:	01 d0                	add    %edx,%eax
  8010b2:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  8010b5:	90                   	nop
  8010b6:	c9                   	leave  
  8010b7:	c3                   	ret    

008010b8 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  8010b8:	55                   	push   %ebp
  8010b9:	89 e5                	mov    %esp,%ebp
  8010bb:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  8010be:	ff 75 08             	pushl  0x8(%ebp)
  8010c1:	e8 c4 f9 ff ff       	call   800a8a <strlen>
  8010c6:	83 c4 04             	add    $0x4,%esp
  8010c9:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  8010cc:	ff 75 0c             	pushl  0xc(%ebp)
  8010cf:	e8 b6 f9 ff ff       	call   800a8a <strlen>
  8010d4:	83 c4 04             	add    $0x4,%esp
  8010d7:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  8010da:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8010e1:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8010e8:	eb 17                	jmp    801101 <strcconcat+0x49>
		final[s] = str1[s] ;
  8010ea:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8010ed:	8b 45 10             	mov    0x10(%ebp),%eax
  8010f0:	01 c2                	add    %eax,%edx
  8010f2:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8010f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8010f8:	01 c8                	add    %ecx,%eax
  8010fa:	8a 00                	mov    (%eax),%al
  8010fc:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  8010fe:	ff 45 fc             	incl   -0x4(%ebp)
  801101:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801104:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801107:	7c e1                	jl     8010ea <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801109:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801110:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801117:	eb 1f                	jmp    801138 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801119:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80111c:	8d 50 01             	lea    0x1(%eax),%edx
  80111f:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801122:	89 c2                	mov    %eax,%edx
  801124:	8b 45 10             	mov    0x10(%ebp),%eax
  801127:	01 c2                	add    %eax,%edx
  801129:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80112c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80112f:	01 c8                	add    %ecx,%eax
  801131:	8a 00                	mov    (%eax),%al
  801133:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801135:	ff 45 f8             	incl   -0x8(%ebp)
  801138:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80113b:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80113e:	7c d9                	jl     801119 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801140:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801143:	8b 45 10             	mov    0x10(%ebp),%eax
  801146:	01 d0                	add    %edx,%eax
  801148:	c6 00 00             	movb   $0x0,(%eax)
}
  80114b:	90                   	nop
  80114c:	c9                   	leave  
  80114d:	c3                   	ret    

0080114e <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  80114e:	55                   	push   %ebp
  80114f:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801151:	8b 45 14             	mov    0x14(%ebp),%eax
  801154:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  80115a:	8b 45 14             	mov    0x14(%ebp),%eax
  80115d:	8b 00                	mov    (%eax),%eax
  80115f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801166:	8b 45 10             	mov    0x10(%ebp),%eax
  801169:	01 d0                	add    %edx,%eax
  80116b:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801171:	eb 0c                	jmp    80117f <strsplit+0x31>
			*string++ = 0;
  801173:	8b 45 08             	mov    0x8(%ebp),%eax
  801176:	8d 50 01             	lea    0x1(%eax),%edx
  801179:	89 55 08             	mov    %edx,0x8(%ebp)
  80117c:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  80117f:	8b 45 08             	mov    0x8(%ebp),%eax
  801182:	8a 00                	mov    (%eax),%al
  801184:	84 c0                	test   %al,%al
  801186:	74 18                	je     8011a0 <strsplit+0x52>
  801188:	8b 45 08             	mov    0x8(%ebp),%eax
  80118b:	8a 00                	mov    (%eax),%al
  80118d:	0f be c0             	movsbl %al,%eax
  801190:	50                   	push   %eax
  801191:	ff 75 0c             	pushl  0xc(%ebp)
  801194:	e8 83 fa ff ff       	call   800c1c <strchr>
  801199:	83 c4 08             	add    $0x8,%esp
  80119c:	85 c0                	test   %eax,%eax
  80119e:	75 d3                	jne    801173 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  8011a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8011a3:	8a 00                	mov    (%eax),%al
  8011a5:	84 c0                	test   %al,%al
  8011a7:	74 5a                	je     801203 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  8011a9:	8b 45 14             	mov    0x14(%ebp),%eax
  8011ac:	8b 00                	mov    (%eax),%eax
  8011ae:	83 f8 0f             	cmp    $0xf,%eax
  8011b1:	75 07                	jne    8011ba <strsplit+0x6c>
		{
			return 0;
  8011b3:	b8 00 00 00 00       	mov    $0x0,%eax
  8011b8:	eb 66                	jmp    801220 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  8011ba:	8b 45 14             	mov    0x14(%ebp),%eax
  8011bd:	8b 00                	mov    (%eax),%eax
  8011bf:	8d 48 01             	lea    0x1(%eax),%ecx
  8011c2:	8b 55 14             	mov    0x14(%ebp),%edx
  8011c5:	89 0a                	mov    %ecx,(%edx)
  8011c7:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8011ce:	8b 45 10             	mov    0x10(%ebp),%eax
  8011d1:	01 c2                	add    %eax,%edx
  8011d3:	8b 45 08             	mov    0x8(%ebp),%eax
  8011d6:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  8011d8:	eb 03                	jmp    8011dd <strsplit+0x8f>
			string++;
  8011da:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  8011dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8011e0:	8a 00                	mov    (%eax),%al
  8011e2:	84 c0                	test   %al,%al
  8011e4:	74 8b                	je     801171 <strsplit+0x23>
  8011e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8011e9:	8a 00                	mov    (%eax),%al
  8011eb:	0f be c0             	movsbl %al,%eax
  8011ee:	50                   	push   %eax
  8011ef:	ff 75 0c             	pushl  0xc(%ebp)
  8011f2:	e8 25 fa ff ff       	call   800c1c <strchr>
  8011f7:	83 c4 08             	add    $0x8,%esp
  8011fa:	85 c0                	test   %eax,%eax
  8011fc:	74 dc                	je     8011da <strsplit+0x8c>
			string++;
	}
  8011fe:	e9 6e ff ff ff       	jmp    801171 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801203:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801204:	8b 45 14             	mov    0x14(%ebp),%eax
  801207:	8b 00                	mov    (%eax),%eax
  801209:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801210:	8b 45 10             	mov    0x10(%ebp),%eax
  801213:	01 d0                	add    %edx,%eax
  801215:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  80121b:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801220:	c9                   	leave  
  801221:	c3                   	ret    

00801222 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801222:	55                   	push   %ebp
  801223:	89 e5                	mov    %esp,%ebp
  801225:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801228:	8b 45 08             	mov    0x8(%ebp),%eax
  80122b:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  80122e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801235:	eb 4a                	jmp    801281 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801237:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80123a:	8b 45 08             	mov    0x8(%ebp),%eax
  80123d:	01 c2                	add    %eax,%edx
  80123f:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801242:	8b 45 0c             	mov    0xc(%ebp),%eax
  801245:	01 c8                	add    %ecx,%eax
  801247:	8a 00                	mov    (%eax),%al
  801249:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  80124b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80124e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801251:	01 d0                	add    %edx,%eax
  801253:	8a 00                	mov    (%eax),%al
  801255:	3c 40                	cmp    $0x40,%al
  801257:	7e 25                	jle    80127e <str2lower+0x5c>
  801259:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80125c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80125f:	01 d0                	add    %edx,%eax
  801261:	8a 00                	mov    (%eax),%al
  801263:	3c 5a                	cmp    $0x5a,%al
  801265:	7f 17                	jg     80127e <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801267:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80126a:	8b 45 08             	mov    0x8(%ebp),%eax
  80126d:	01 d0                	add    %edx,%eax
  80126f:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801272:	8b 55 08             	mov    0x8(%ebp),%edx
  801275:	01 ca                	add    %ecx,%edx
  801277:	8a 12                	mov    (%edx),%dl
  801279:	83 c2 20             	add    $0x20,%edx
  80127c:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  80127e:	ff 45 fc             	incl   -0x4(%ebp)
  801281:	ff 75 0c             	pushl  0xc(%ebp)
  801284:	e8 01 f8 ff ff       	call   800a8a <strlen>
  801289:	83 c4 04             	add    $0x4,%esp
  80128c:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80128f:	7f a6                	jg     801237 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801291:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801294:	c9                   	leave  
  801295:	c3                   	ret    

00801296 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801296:	55                   	push   %ebp
  801297:	89 e5                	mov    %esp,%ebp
  801299:	57                   	push   %edi
  80129a:	56                   	push   %esi
  80129b:	53                   	push   %ebx
  80129c:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  80129f:	8b 45 08             	mov    0x8(%ebp),%eax
  8012a2:	8b 55 0c             	mov    0xc(%ebp),%edx
  8012a5:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8012a8:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8012ab:	8b 7d 18             	mov    0x18(%ebp),%edi
  8012ae:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8012b1:	cd 30                	int    $0x30
  8012b3:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8012b6:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8012b9:	83 c4 10             	add    $0x10,%esp
  8012bc:	5b                   	pop    %ebx
  8012bd:	5e                   	pop    %esi
  8012be:	5f                   	pop    %edi
  8012bf:	5d                   	pop    %ebp
  8012c0:	c3                   	ret    

008012c1 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  8012c1:	55                   	push   %ebp
  8012c2:	89 e5                	mov    %esp,%ebp
  8012c4:	83 ec 04             	sub    $0x4,%esp
  8012c7:	8b 45 10             	mov    0x10(%ebp),%eax
  8012ca:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  8012cd:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8012d0:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8012d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8012d7:	6a 00                	push   $0x0
  8012d9:	51                   	push   %ecx
  8012da:	52                   	push   %edx
  8012db:	ff 75 0c             	pushl  0xc(%ebp)
  8012de:	50                   	push   %eax
  8012df:	6a 00                	push   $0x0
  8012e1:	e8 b0 ff ff ff       	call   801296 <syscall>
  8012e6:	83 c4 18             	add    $0x18,%esp
}
  8012e9:	90                   	nop
  8012ea:	c9                   	leave  
  8012eb:	c3                   	ret    

008012ec <sys_cgetc>:

int
sys_cgetc(void)
{
  8012ec:	55                   	push   %ebp
  8012ed:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8012ef:	6a 00                	push   $0x0
  8012f1:	6a 00                	push   $0x0
  8012f3:	6a 00                	push   $0x0
  8012f5:	6a 00                	push   $0x0
  8012f7:	6a 00                	push   $0x0
  8012f9:	6a 02                	push   $0x2
  8012fb:	e8 96 ff ff ff       	call   801296 <syscall>
  801300:	83 c4 18             	add    $0x18,%esp
}
  801303:	c9                   	leave  
  801304:	c3                   	ret    

00801305 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801305:	55                   	push   %ebp
  801306:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801308:	6a 00                	push   $0x0
  80130a:	6a 00                	push   $0x0
  80130c:	6a 00                	push   $0x0
  80130e:	6a 00                	push   $0x0
  801310:	6a 00                	push   $0x0
  801312:	6a 03                	push   $0x3
  801314:	e8 7d ff ff ff       	call   801296 <syscall>
  801319:	83 c4 18             	add    $0x18,%esp
}
  80131c:	90                   	nop
  80131d:	c9                   	leave  
  80131e:	c3                   	ret    

0080131f <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  80131f:	55                   	push   %ebp
  801320:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801322:	6a 00                	push   $0x0
  801324:	6a 00                	push   $0x0
  801326:	6a 00                	push   $0x0
  801328:	6a 00                	push   $0x0
  80132a:	6a 00                	push   $0x0
  80132c:	6a 04                	push   $0x4
  80132e:	e8 63 ff ff ff       	call   801296 <syscall>
  801333:	83 c4 18             	add    $0x18,%esp
}
  801336:	90                   	nop
  801337:	c9                   	leave  
  801338:	c3                   	ret    

00801339 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801339:	55                   	push   %ebp
  80133a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  80133c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80133f:	8b 45 08             	mov    0x8(%ebp),%eax
  801342:	6a 00                	push   $0x0
  801344:	6a 00                	push   $0x0
  801346:	6a 00                	push   $0x0
  801348:	52                   	push   %edx
  801349:	50                   	push   %eax
  80134a:	6a 08                	push   $0x8
  80134c:	e8 45 ff ff ff       	call   801296 <syscall>
  801351:	83 c4 18             	add    $0x18,%esp
}
  801354:	c9                   	leave  
  801355:	c3                   	ret    

00801356 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801356:	55                   	push   %ebp
  801357:	89 e5                	mov    %esp,%ebp
  801359:	56                   	push   %esi
  80135a:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  80135b:	8b 75 18             	mov    0x18(%ebp),%esi
  80135e:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801361:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801364:	8b 55 0c             	mov    0xc(%ebp),%edx
  801367:	8b 45 08             	mov    0x8(%ebp),%eax
  80136a:	56                   	push   %esi
  80136b:	53                   	push   %ebx
  80136c:	51                   	push   %ecx
  80136d:	52                   	push   %edx
  80136e:	50                   	push   %eax
  80136f:	6a 09                	push   $0x9
  801371:	e8 20 ff ff ff       	call   801296 <syscall>
  801376:	83 c4 18             	add    $0x18,%esp
}
  801379:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80137c:	5b                   	pop    %ebx
  80137d:	5e                   	pop    %esi
  80137e:	5d                   	pop    %ebp
  80137f:	c3                   	ret    

00801380 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801380:	55                   	push   %ebp
  801381:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801383:	6a 00                	push   $0x0
  801385:	6a 00                	push   $0x0
  801387:	6a 00                	push   $0x0
  801389:	6a 00                	push   $0x0
  80138b:	ff 75 08             	pushl  0x8(%ebp)
  80138e:	6a 0a                	push   $0xa
  801390:	e8 01 ff ff ff       	call   801296 <syscall>
  801395:	83 c4 18             	add    $0x18,%esp
}
  801398:	c9                   	leave  
  801399:	c3                   	ret    

0080139a <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  80139a:	55                   	push   %ebp
  80139b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  80139d:	6a 00                	push   $0x0
  80139f:	6a 00                	push   $0x0
  8013a1:	6a 00                	push   $0x0
  8013a3:	ff 75 0c             	pushl  0xc(%ebp)
  8013a6:	ff 75 08             	pushl  0x8(%ebp)
  8013a9:	6a 0b                	push   $0xb
  8013ab:	e8 e6 fe ff ff       	call   801296 <syscall>
  8013b0:	83 c4 18             	add    $0x18,%esp
}
  8013b3:	c9                   	leave  
  8013b4:	c3                   	ret    

008013b5 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8013b5:	55                   	push   %ebp
  8013b6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8013b8:	6a 00                	push   $0x0
  8013ba:	6a 00                	push   $0x0
  8013bc:	6a 00                	push   $0x0
  8013be:	6a 00                	push   $0x0
  8013c0:	6a 00                	push   $0x0
  8013c2:	6a 0c                	push   $0xc
  8013c4:	e8 cd fe ff ff       	call   801296 <syscall>
  8013c9:	83 c4 18             	add    $0x18,%esp
}
  8013cc:	c9                   	leave  
  8013cd:	c3                   	ret    

008013ce <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8013ce:	55                   	push   %ebp
  8013cf:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8013d1:	6a 00                	push   $0x0
  8013d3:	6a 00                	push   $0x0
  8013d5:	6a 00                	push   $0x0
  8013d7:	6a 00                	push   $0x0
  8013d9:	6a 00                	push   $0x0
  8013db:	6a 0d                	push   $0xd
  8013dd:	e8 b4 fe ff ff       	call   801296 <syscall>
  8013e2:	83 c4 18             	add    $0x18,%esp
}
  8013e5:	c9                   	leave  
  8013e6:	c3                   	ret    

008013e7 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  8013e7:	55                   	push   %ebp
  8013e8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  8013ea:	6a 00                	push   $0x0
  8013ec:	6a 00                	push   $0x0
  8013ee:	6a 00                	push   $0x0
  8013f0:	6a 00                	push   $0x0
  8013f2:	6a 00                	push   $0x0
  8013f4:	6a 0e                	push   $0xe
  8013f6:	e8 9b fe ff ff       	call   801296 <syscall>
  8013fb:	83 c4 18             	add    $0x18,%esp
}
  8013fe:	c9                   	leave  
  8013ff:	c3                   	ret    

00801400 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801400:	55                   	push   %ebp
  801401:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801403:	6a 00                	push   $0x0
  801405:	6a 00                	push   $0x0
  801407:	6a 00                	push   $0x0
  801409:	6a 00                	push   $0x0
  80140b:	6a 00                	push   $0x0
  80140d:	6a 0f                	push   $0xf
  80140f:	e8 82 fe ff ff       	call   801296 <syscall>
  801414:	83 c4 18             	add    $0x18,%esp
}
  801417:	c9                   	leave  
  801418:	c3                   	ret    

00801419 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801419:	55                   	push   %ebp
  80141a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  80141c:	6a 00                	push   $0x0
  80141e:	6a 00                	push   $0x0
  801420:	6a 00                	push   $0x0
  801422:	6a 00                	push   $0x0
  801424:	ff 75 08             	pushl  0x8(%ebp)
  801427:	6a 10                	push   $0x10
  801429:	e8 68 fe ff ff       	call   801296 <syscall>
  80142e:	83 c4 18             	add    $0x18,%esp
}
  801431:	c9                   	leave  
  801432:	c3                   	ret    

00801433 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801433:	55                   	push   %ebp
  801434:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801436:	6a 00                	push   $0x0
  801438:	6a 00                	push   $0x0
  80143a:	6a 00                	push   $0x0
  80143c:	6a 00                	push   $0x0
  80143e:	6a 00                	push   $0x0
  801440:	6a 11                	push   $0x11
  801442:	e8 4f fe ff ff       	call   801296 <syscall>
  801447:	83 c4 18             	add    $0x18,%esp
}
  80144a:	90                   	nop
  80144b:	c9                   	leave  
  80144c:	c3                   	ret    

0080144d <sys_cputc>:

void
sys_cputc(const char c)
{
  80144d:	55                   	push   %ebp
  80144e:	89 e5                	mov    %esp,%ebp
  801450:	83 ec 04             	sub    $0x4,%esp
  801453:	8b 45 08             	mov    0x8(%ebp),%eax
  801456:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801459:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80145d:	6a 00                	push   $0x0
  80145f:	6a 00                	push   $0x0
  801461:	6a 00                	push   $0x0
  801463:	6a 00                	push   $0x0
  801465:	50                   	push   %eax
  801466:	6a 01                	push   $0x1
  801468:	e8 29 fe ff ff       	call   801296 <syscall>
  80146d:	83 c4 18             	add    $0x18,%esp
}
  801470:	90                   	nop
  801471:	c9                   	leave  
  801472:	c3                   	ret    

00801473 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801473:	55                   	push   %ebp
  801474:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801476:	6a 00                	push   $0x0
  801478:	6a 00                	push   $0x0
  80147a:	6a 00                	push   $0x0
  80147c:	6a 00                	push   $0x0
  80147e:	6a 00                	push   $0x0
  801480:	6a 14                	push   $0x14
  801482:	e8 0f fe ff ff       	call   801296 <syscall>
  801487:	83 c4 18             	add    $0x18,%esp
}
  80148a:	90                   	nop
  80148b:	c9                   	leave  
  80148c:	c3                   	ret    

0080148d <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  80148d:	55                   	push   %ebp
  80148e:	89 e5                	mov    %esp,%ebp
  801490:	83 ec 04             	sub    $0x4,%esp
  801493:	8b 45 10             	mov    0x10(%ebp),%eax
  801496:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801499:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80149c:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8014a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8014a3:	6a 00                	push   $0x0
  8014a5:	51                   	push   %ecx
  8014a6:	52                   	push   %edx
  8014a7:	ff 75 0c             	pushl  0xc(%ebp)
  8014aa:	50                   	push   %eax
  8014ab:	6a 15                	push   $0x15
  8014ad:	e8 e4 fd ff ff       	call   801296 <syscall>
  8014b2:	83 c4 18             	add    $0x18,%esp
}
  8014b5:	c9                   	leave  
  8014b6:	c3                   	ret    

008014b7 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8014b7:	55                   	push   %ebp
  8014b8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8014ba:	8b 55 10             	mov    0x10(%ebp),%edx
  8014bd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014c0:	6a 00                	push   $0x0
  8014c2:	6a 00                	push   $0x0
  8014c4:	52                   	push   %edx
  8014c5:	50                   	push   %eax
  8014c6:	ff 75 08             	pushl  0x8(%ebp)
  8014c9:	6a 16                	push   $0x16
  8014cb:	e8 c6 fd ff ff       	call   801296 <syscall>
  8014d0:	83 c4 18             	add    $0x18,%esp
}
  8014d3:	c9                   	leave  
  8014d4:	c3                   	ret    

008014d5 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8014d5:	55                   	push   %ebp
  8014d6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8014d8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8014db:	8b 45 08             	mov    0x8(%ebp),%eax
  8014de:	6a 00                	push   $0x0
  8014e0:	6a 00                	push   $0x0
  8014e2:	6a 00                	push   $0x0
  8014e4:	52                   	push   %edx
  8014e5:	50                   	push   %eax
  8014e6:	6a 17                	push   $0x17
  8014e8:	e8 a9 fd ff ff       	call   801296 <syscall>
  8014ed:	83 c4 18             	add    $0x18,%esp
}
  8014f0:	c9                   	leave  
  8014f1:	c3                   	ret    

008014f2 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  8014f2:	55                   	push   %ebp
  8014f3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8014f5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8014f8:	8b 45 08             	mov    0x8(%ebp),%eax
  8014fb:	6a 00                	push   $0x0
  8014fd:	6a 00                	push   $0x0
  8014ff:	6a 00                	push   $0x0
  801501:	52                   	push   %edx
  801502:	50                   	push   %eax
  801503:	6a 18                	push   $0x18
  801505:	e8 8c fd ff ff       	call   801296 <syscall>
  80150a:	83 c4 18             	add    $0x18,%esp
}
  80150d:	c9                   	leave  
  80150e:	c3                   	ret    

0080150f <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  80150f:	55                   	push   %ebp
  801510:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801512:	8b 45 08             	mov    0x8(%ebp),%eax
  801515:	6a 00                	push   $0x0
  801517:	ff 75 14             	pushl  0x14(%ebp)
  80151a:	ff 75 10             	pushl  0x10(%ebp)
  80151d:	ff 75 0c             	pushl  0xc(%ebp)
  801520:	50                   	push   %eax
  801521:	6a 19                	push   $0x19
  801523:	e8 6e fd ff ff       	call   801296 <syscall>
  801528:	83 c4 18             	add    $0x18,%esp
}
  80152b:	c9                   	leave  
  80152c:	c3                   	ret    

0080152d <sys_run_env>:

void sys_run_env(int32 envId)
{
  80152d:	55                   	push   %ebp
  80152e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801530:	8b 45 08             	mov    0x8(%ebp),%eax
  801533:	6a 00                	push   $0x0
  801535:	6a 00                	push   $0x0
  801537:	6a 00                	push   $0x0
  801539:	6a 00                	push   $0x0
  80153b:	50                   	push   %eax
  80153c:	6a 1a                	push   $0x1a
  80153e:	e8 53 fd ff ff       	call   801296 <syscall>
  801543:	83 c4 18             	add    $0x18,%esp
}
  801546:	90                   	nop
  801547:	c9                   	leave  
  801548:	c3                   	ret    

00801549 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801549:	55                   	push   %ebp
  80154a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  80154c:	8b 45 08             	mov    0x8(%ebp),%eax
  80154f:	6a 00                	push   $0x0
  801551:	6a 00                	push   $0x0
  801553:	6a 00                	push   $0x0
  801555:	6a 00                	push   $0x0
  801557:	50                   	push   %eax
  801558:	6a 1b                	push   $0x1b
  80155a:	e8 37 fd ff ff       	call   801296 <syscall>
  80155f:	83 c4 18             	add    $0x18,%esp
}
  801562:	c9                   	leave  
  801563:	c3                   	ret    

00801564 <sys_getenvid>:

int32 sys_getenvid(void)
{
  801564:	55                   	push   %ebp
  801565:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  801567:	6a 00                	push   $0x0
  801569:	6a 00                	push   $0x0
  80156b:	6a 00                	push   $0x0
  80156d:	6a 00                	push   $0x0
  80156f:	6a 00                	push   $0x0
  801571:	6a 05                	push   $0x5
  801573:	e8 1e fd ff ff       	call   801296 <syscall>
  801578:	83 c4 18             	add    $0x18,%esp
}
  80157b:	c9                   	leave  
  80157c:	c3                   	ret    

0080157d <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  80157d:	55                   	push   %ebp
  80157e:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801580:	6a 00                	push   $0x0
  801582:	6a 00                	push   $0x0
  801584:	6a 00                	push   $0x0
  801586:	6a 00                	push   $0x0
  801588:	6a 00                	push   $0x0
  80158a:	6a 06                	push   $0x6
  80158c:	e8 05 fd ff ff       	call   801296 <syscall>
  801591:	83 c4 18             	add    $0x18,%esp
}
  801594:	c9                   	leave  
  801595:	c3                   	ret    

00801596 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801596:	55                   	push   %ebp
  801597:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801599:	6a 00                	push   $0x0
  80159b:	6a 00                	push   $0x0
  80159d:	6a 00                	push   $0x0
  80159f:	6a 00                	push   $0x0
  8015a1:	6a 00                	push   $0x0
  8015a3:	6a 07                	push   $0x7
  8015a5:	e8 ec fc ff ff       	call   801296 <syscall>
  8015aa:	83 c4 18             	add    $0x18,%esp
}
  8015ad:	c9                   	leave  
  8015ae:	c3                   	ret    

008015af <sys_exit_env>:


void sys_exit_env(void)
{
  8015af:	55                   	push   %ebp
  8015b0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8015b2:	6a 00                	push   $0x0
  8015b4:	6a 00                	push   $0x0
  8015b6:	6a 00                	push   $0x0
  8015b8:	6a 00                	push   $0x0
  8015ba:	6a 00                	push   $0x0
  8015bc:	6a 1c                	push   $0x1c
  8015be:	e8 d3 fc ff ff       	call   801296 <syscall>
  8015c3:	83 c4 18             	add    $0x18,%esp
}
  8015c6:	90                   	nop
  8015c7:	c9                   	leave  
  8015c8:	c3                   	ret    

008015c9 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8015c9:	55                   	push   %ebp
  8015ca:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8015cc:	6a 00                	push   $0x0
  8015ce:	6a 00                	push   $0x0
  8015d0:	ff 75 10             	pushl  0x10(%ebp)
  8015d3:	ff 75 0c             	pushl  0xc(%ebp)
  8015d6:	ff 75 08             	pushl  0x8(%ebp)
  8015d9:	6a 13                	push   $0x13
  8015db:	e8 b6 fc ff ff       	call   801296 <syscall>
  8015e0:	83 c4 18             	add    $0x18,%esp
	return ;
  8015e3:	90                   	nop
}
  8015e4:	c9                   	leave  
  8015e5:	c3                   	ret    

008015e6 <sys_rcr2>:
uint32 sys_rcr2()
{
  8015e6:	55                   	push   %ebp
  8015e7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8015e9:	6a 00                	push   $0x0
  8015eb:	6a 00                	push   $0x0
  8015ed:	6a 00                	push   $0x0
  8015ef:	6a 00                	push   $0x0
  8015f1:	6a 00                	push   $0x0
  8015f3:	6a 1e                	push   $0x1e
  8015f5:	e8 9c fc ff ff       	call   801296 <syscall>
  8015fa:	83 c4 18             	add    $0x18,%esp
}
  8015fd:	c9                   	leave  
  8015fe:	c3                   	ret    

008015ff <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8015ff:	55                   	push   %ebp
  801600:	89 e5                	mov    %esp,%ebp
  801602:	83 ec 04             	sub    $0x4,%esp
  801605:	8b 45 08             	mov    0x8(%ebp),%eax
  801608:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  80160b:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  80160f:	6a 00                	push   $0x0
  801611:	6a 00                	push   $0x0
  801613:	6a 00                	push   $0x0
  801615:	6a 00                	push   $0x0
  801617:	50                   	push   %eax
  801618:	6a 1f                	push   $0x1f
  80161a:	e8 77 fc ff ff       	call   801296 <syscall>
  80161f:	83 c4 18             	add    $0x18,%esp
	return ;
  801622:	90                   	nop
}
  801623:	c9                   	leave  
  801624:	c3                   	ret    

00801625 <rsttst>:
void rsttst()
{
  801625:	55                   	push   %ebp
  801626:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801628:	6a 00                	push   $0x0
  80162a:	6a 00                	push   $0x0
  80162c:	6a 00                	push   $0x0
  80162e:	6a 00                	push   $0x0
  801630:	6a 00                	push   $0x0
  801632:	6a 21                	push   $0x21
  801634:	e8 5d fc ff ff       	call   801296 <syscall>
  801639:	83 c4 18             	add    $0x18,%esp
	return ;
  80163c:	90                   	nop
}
  80163d:	c9                   	leave  
  80163e:	c3                   	ret    

0080163f <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  80163f:	55                   	push   %ebp
  801640:	89 e5                	mov    %esp,%ebp
  801642:	83 ec 04             	sub    $0x4,%esp
  801645:	8b 45 14             	mov    0x14(%ebp),%eax
  801648:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  80164b:	8b 55 18             	mov    0x18(%ebp),%edx
  80164e:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801652:	52                   	push   %edx
  801653:	50                   	push   %eax
  801654:	ff 75 10             	pushl  0x10(%ebp)
  801657:	ff 75 0c             	pushl  0xc(%ebp)
  80165a:	ff 75 08             	pushl  0x8(%ebp)
  80165d:	6a 20                	push   $0x20
  80165f:	e8 32 fc ff ff       	call   801296 <syscall>
  801664:	83 c4 18             	add    $0x18,%esp
	return ;
  801667:	90                   	nop
}
  801668:	c9                   	leave  
  801669:	c3                   	ret    

0080166a <chktst>:
void chktst(uint32 n)
{
  80166a:	55                   	push   %ebp
  80166b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  80166d:	6a 00                	push   $0x0
  80166f:	6a 00                	push   $0x0
  801671:	6a 00                	push   $0x0
  801673:	6a 00                	push   $0x0
  801675:	ff 75 08             	pushl  0x8(%ebp)
  801678:	6a 22                	push   $0x22
  80167a:	e8 17 fc ff ff       	call   801296 <syscall>
  80167f:	83 c4 18             	add    $0x18,%esp
	return ;
  801682:	90                   	nop
}
  801683:	c9                   	leave  
  801684:	c3                   	ret    

00801685 <inctst>:

void inctst()
{
  801685:	55                   	push   %ebp
  801686:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801688:	6a 00                	push   $0x0
  80168a:	6a 00                	push   $0x0
  80168c:	6a 00                	push   $0x0
  80168e:	6a 00                	push   $0x0
  801690:	6a 00                	push   $0x0
  801692:	6a 23                	push   $0x23
  801694:	e8 fd fb ff ff       	call   801296 <syscall>
  801699:	83 c4 18             	add    $0x18,%esp
	return ;
  80169c:	90                   	nop
}
  80169d:	c9                   	leave  
  80169e:	c3                   	ret    

0080169f <gettst>:
uint32 gettst()
{
  80169f:	55                   	push   %ebp
  8016a0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  8016a2:	6a 00                	push   $0x0
  8016a4:	6a 00                	push   $0x0
  8016a6:	6a 00                	push   $0x0
  8016a8:	6a 00                	push   $0x0
  8016aa:	6a 00                	push   $0x0
  8016ac:	6a 24                	push   $0x24
  8016ae:	e8 e3 fb ff ff       	call   801296 <syscall>
  8016b3:	83 c4 18             	add    $0x18,%esp
}
  8016b6:	c9                   	leave  
  8016b7:	c3                   	ret    

008016b8 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  8016b8:	55                   	push   %ebp
  8016b9:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  8016bb:	6a 00                	push   $0x0
  8016bd:	6a 00                	push   $0x0
  8016bf:	6a 00                	push   $0x0
  8016c1:	6a 00                	push   $0x0
  8016c3:	6a 00                	push   $0x0
  8016c5:	6a 25                	push   $0x25
  8016c7:	e8 ca fb ff ff       	call   801296 <syscall>
  8016cc:	83 c4 18             	add    $0x18,%esp
  8016cf:	a3 48 30 80 00       	mov    %eax,0x803048
	return uheapPlaceStrategy ;
  8016d4:	a1 48 30 80 00       	mov    0x803048,%eax
}
  8016d9:	c9                   	leave  
  8016da:	c3                   	ret    

008016db <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  8016db:	55                   	push   %ebp
  8016dc:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8016de:	8b 45 08             	mov    0x8(%ebp),%eax
  8016e1:	a3 48 30 80 00       	mov    %eax,0x803048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8016e6:	6a 00                	push   $0x0
  8016e8:	6a 00                	push   $0x0
  8016ea:	6a 00                	push   $0x0
  8016ec:	6a 00                	push   $0x0
  8016ee:	ff 75 08             	pushl  0x8(%ebp)
  8016f1:	6a 26                	push   $0x26
  8016f3:	e8 9e fb ff ff       	call   801296 <syscall>
  8016f8:	83 c4 18             	add    $0x18,%esp
	return ;
  8016fb:	90                   	nop
}
  8016fc:	c9                   	leave  
  8016fd:	c3                   	ret    

008016fe <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8016fe:	55                   	push   %ebp
  8016ff:	89 e5                	mov    %esp,%ebp
  801701:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801702:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801705:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801708:	8b 55 0c             	mov    0xc(%ebp),%edx
  80170b:	8b 45 08             	mov    0x8(%ebp),%eax
  80170e:	6a 00                	push   $0x0
  801710:	53                   	push   %ebx
  801711:	51                   	push   %ecx
  801712:	52                   	push   %edx
  801713:	50                   	push   %eax
  801714:	6a 27                	push   $0x27
  801716:	e8 7b fb ff ff       	call   801296 <syscall>
  80171b:	83 c4 18             	add    $0x18,%esp
}
  80171e:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801721:	c9                   	leave  
  801722:	c3                   	ret    

00801723 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801723:	55                   	push   %ebp
  801724:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801726:	8b 55 0c             	mov    0xc(%ebp),%edx
  801729:	8b 45 08             	mov    0x8(%ebp),%eax
  80172c:	6a 00                	push   $0x0
  80172e:	6a 00                	push   $0x0
  801730:	6a 00                	push   $0x0
  801732:	52                   	push   %edx
  801733:	50                   	push   %eax
  801734:	6a 28                	push   $0x28
  801736:	e8 5b fb ff ff       	call   801296 <syscall>
  80173b:	83 c4 18             	add    $0x18,%esp
}
  80173e:	c9                   	leave  
  80173f:	c3                   	ret    

00801740 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801740:	55                   	push   %ebp
  801741:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801743:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801746:	8b 55 0c             	mov    0xc(%ebp),%edx
  801749:	8b 45 08             	mov    0x8(%ebp),%eax
  80174c:	6a 00                	push   $0x0
  80174e:	51                   	push   %ecx
  80174f:	ff 75 10             	pushl  0x10(%ebp)
  801752:	52                   	push   %edx
  801753:	50                   	push   %eax
  801754:	6a 29                	push   $0x29
  801756:	e8 3b fb ff ff       	call   801296 <syscall>
  80175b:	83 c4 18             	add    $0x18,%esp
}
  80175e:	c9                   	leave  
  80175f:	c3                   	ret    

00801760 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801760:	55                   	push   %ebp
  801761:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801763:	6a 00                	push   $0x0
  801765:	6a 00                	push   $0x0
  801767:	ff 75 10             	pushl  0x10(%ebp)
  80176a:	ff 75 0c             	pushl  0xc(%ebp)
  80176d:	ff 75 08             	pushl  0x8(%ebp)
  801770:	6a 12                	push   $0x12
  801772:	e8 1f fb ff ff       	call   801296 <syscall>
  801777:	83 c4 18             	add    $0x18,%esp
	return ;
  80177a:	90                   	nop
}
  80177b:	c9                   	leave  
  80177c:	c3                   	ret    

0080177d <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  80177d:	55                   	push   %ebp
  80177e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801780:	8b 55 0c             	mov    0xc(%ebp),%edx
  801783:	8b 45 08             	mov    0x8(%ebp),%eax
  801786:	6a 00                	push   $0x0
  801788:	6a 00                	push   $0x0
  80178a:	6a 00                	push   $0x0
  80178c:	52                   	push   %edx
  80178d:	50                   	push   %eax
  80178e:	6a 2a                	push   $0x2a
  801790:	e8 01 fb ff ff       	call   801296 <syscall>
  801795:	83 c4 18             	add    $0x18,%esp
	return;
  801798:	90                   	nop
}
  801799:	c9                   	leave  
  80179a:	c3                   	ret    

0080179b <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  80179b:	55                   	push   %ebp
  80179c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  80179e:	6a 00                	push   $0x0
  8017a0:	6a 00                	push   $0x0
  8017a2:	6a 00                	push   $0x0
  8017a4:	6a 00                	push   $0x0
  8017a6:	6a 00                	push   $0x0
  8017a8:	6a 2b                	push   $0x2b
  8017aa:	e8 e7 fa ff ff       	call   801296 <syscall>
  8017af:	83 c4 18             	add    $0x18,%esp
}
  8017b2:	c9                   	leave  
  8017b3:	c3                   	ret    

008017b4 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  8017b4:	55                   	push   %ebp
  8017b5:	89 e5                	mov    %esp,%ebp
  8017b7:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  8017ba:	83 ec 04             	sub    $0x4,%esp
  8017bd:	68 88 22 80 00       	push   $0x802288
  8017c2:	68 0a 01 00 00       	push   $0x10a
  8017c7:	68 98 22 80 00       	push   $0x802298
  8017cc:	e8 38 00 00 00       	call   801809 <_panic>

008017d1 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  8017d1:	55                   	push   %ebp
  8017d2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  8017d4:	6a 00                	push   $0x0
  8017d6:	6a 00                	push   $0x0
  8017d8:	6a 00                	push   $0x0
  8017da:	ff 75 0c             	pushl  0xc(%ebp)
  8017dd:	ff 75 08             	pushl  0x8(%ebp)
  8017e0:	6a 33                	push   $0x33
  8017e2:	e8 af fa ff ff       	call   801296 <syscall>
  8017e7:	83 c4 18             	add    $0x18,%esp
	return;
  8017ea:	90                   	nop
}
  8017eb:	c9                   	leave  
  8017ec:	c3                   	ret    

008017ed <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  8017ed:	55                   	push   %ebp
  8017ee:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  8017f0:	6a 00                	push   $0x0
  8017f2:	6a 00                	push   $0x0
  8017f4:	6a 00                	push   $0x0
  8017f6:	ff 75 0c             	pushl  0xc(%ebp)
  8017f9:	ff 75 08             	pushl  0x8(%ebp)
  8017fc:	6a 34                	push   $0x34
  8017fe:	e8 93 fa ff ff       	call   801296 <syscall>
  801803:	83 c4 18             	add    $0x18,%esp
	return ;
  801806:	90                   	nop
}
  801807:	c9                   	leave  
  801808:	c3                   	ret    

00801809 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  801809:	55                   	push   %ebp
  80180a:	89 e5                	mov    %esp,%ebp
  80180c:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  80180f:	8d 45 10             	lea    0x10(%ebp),%eax
  801812:	83 c0 04             	add    $0x4,%eax
  801815:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  801818:	a1 2c 31 80 00       	mov    0x80312c,%eax
  80181d:	85 c0                	test   %eax,%eax
  80181f:	74 16                	je     801837 <_panic+0x2e>
		cprintf("%s: ", argv0);
  801821:	a1 2c 31 80 00       	mov    0x80312c,%eax
  801826:	83 ec 08             	sub    $0x8,%esp
  801829:	50                   	push   %eax
  80182a:	68 a8 22 80 00       	push   $0x8022a8
  80182f:	e8 7d eb ff ff       	call   8003b1 <cprintf>
  801834:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  801837:	a1 04 30 80 00       	mov    0x803004,%eax
  80183c:	83 ec 0c             	sub    $0xc,%esp
  80183f:	ff 75 0c             	pushl  0xc(%ebp)
  801842:	ff 75 08             	pushl  0x8(%ebp)
  801845:	50                   	push   %eax
  801846:	68 b0 22 80 00       	push   $0x8022b0
  80184b:	6a 74                	push   $0x74
  80184d:	e8 8c eb ff ff       	call   8003de <cprintf_colored>
  801852:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  801855:	8b 45 10             	mov    0x10(%ebp),%eax
  801858:	83 ec 08             	sub    $0x8,%esp
  80185b:	ff 75 f4             	pushl  -0xc(%ebp)
  80185e:	50                   	push   %eax
  80185f:	e8 de ea ff ff       	call   800342 <vcprintf>
  801864:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  801867:	83 ec 08             	sub    $0x8,%esp
  80186a:	6a 00                	push   $0x0
  80186c:	68 d8 22 80 00       	push   $0x8022d8
  801871:	e8 cc ea ff ff       	call   800342 <vcprintf>
  801876:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  801879:	e8 45 ea ff ff       	call   8002c3 <exit>

	// should not return here
	while (1) ;
  80187e:	eb fe                	jmp    80187e <_panic+0x75>

00801880 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  801880:	55                   	push   %ebp
  801881:	89 e5                	mov    %esp,%ebp
  801883:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  801886:	a1 20 30 80 00       	mov    0x803020,%eax
  80188b:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801891:	8b 45 0c             	mov    0xc(%ebp),%eax
  801894:	39 c2                	cmp    %eax,%edx
  801896:	74 14                	je     8018ac <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  801898:	83 ec 04             	sub    $0x4,%esp
  80189b:	68 dc 22 80 00       	push   $0x8022dc
  8018a0:	6a 26                	push   $0x26
  8018a2:	68 28 23 80 00       	push   $0x802328
  8018a7:	e8 5d ff ff ff       	call   801809 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  8018ac:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  8018b3:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8018ba:	e9 c5 00 00 00       	jmp    801984 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  8018bf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018c2:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8018c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8018cc:	01 d0                	add    %edx,%eax
  8018ce:	8b 00                	mov    (%eax),%eax
  8018d0:	85 c0                	test   %eax,%eax
  8018d2:	75 08                	jne    8018dc <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  8018d4:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  8018d7:	e9 a5 00 00 00       	jmp    801981 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  8018dc:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8018e3:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8018ea:	eb 69                	jmp    801955 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  8018ec:	a1 20 30 80 00       	mov    0x803020,%eax
  8018f1:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8018f7:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8018fa:	89 d0                	mov    %edx,%eax
  8018fc:	01 c0                	add    %eax,%eax
  8018fe:	01 d0                	add    %edx,%eax
  801900:	c1 e0 03             	shl    $0x3,%eax
  801903:	01 c8                	add    %ecx,%eax
  801905:	8a 40 04             	mov    0x4(%eax),%al
  801908:	84 c0                	test   %al,%al
  80190a:	75 46                	jne    801952 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80190c:	a1 20 30 80 00       	mov    0x803020,%eax
  801911:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801917:	8b 55 e8             	mov    -0x18(%ebp),%edx
  80191a:	89 d0                	mov    %edx,%eax
  80191c:	01 c0                	add    %eax,%eax
  80191e:	01 d0                	add    %edx,%eax
  801920:	c1 e0 03             	shl    $0x3,%eax
  801923:	01 c8                	add    %ecx,%eax
  801925:	8b 00                	mov    (%eax),%eax
  801927:	89 45 dc             	mov    %eax,-0x24(%ebp)
  80192a:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80192d:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801932:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  801934:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801937:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80193e:	8b 45 08             	mov    0x8(%ebp),%eax
  801941:	01 c8                	add    %ecx,%eax
  801943:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801945:	39 c2                	cmp    %eax,%edx
  801947:	75 09                	jne    801952 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  801949:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  801950:	eb 15                	jmp    801967 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801952:	ff 45 e8             	incl   -0x18(%ebp)
  801955:	a1 20 30 80 00       	mov    0x803020,%eax
  80195a:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801960:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801963:	39 c2                	cmp    %eax,%edx
  801965:	77 85                	ja     8018ec <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  801967:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80196b:	75 14                	jne    801981 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  80196d:	83 ec 04             	sub    $0x4,%esp
  801970:	68 34 23 80 00       	push   $0x802334
  801975:	6a 3a                	push   $0x3a
  801977:	68 28 23 80 00       	push   $0x802328
  80197c:	e8 88 fe ff ff       	call   801809 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  801981:	ff 45 f0             	incl   -0x10(%ebp)
  801984:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801987:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80198a:	0f 8c 2f ff ff ff    	jl     8018bf <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  801990:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801997:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  80199e:	eb 26                	jmp    8019c6 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8019a0:	a1 20 30 80 00       	mov    0x803020,%eax
  8019a5:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8019ab:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8019ae:	89 d0                	mov    %edx,%eax
  8019b0:	01 c0                	add    %eax,%eax
  8019b2:	01 d0                	add    %edx,%eax
  8019b4:	c1 e0 03             	shl    $0x3,%eax
  8019b7:	01 c8                	add    %ecx,%eax
  8019b9:	8a 40 04             	mov    0x4(%eax),%al
  8019bc:	3c 01                	cmp    $0x1,%al
  8019be:	75 03                	jne    8019c3 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  8019c0:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8019c3:	ff 45 e0             	incl   -0x20(%ebp)
  8019c6:	a1 20 30 80 00       	mov    0x803020,%eax
  8019cb:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8019d1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8019d4:	39 c2                	cmp    %eax,%edx
  8019d6:	77 c8                	ja     8019a0 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  8019d8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8019db:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8019de:	74 14                	je     8019f4 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  8019e0:	83 ec 04             	sub    $0x4,%esp
  8019e3:	68 88 23 80 00       	push   $0x802388
  8019e8:	6a 44                	push   $0x44
  8019ea:	68 28 23 80 00       	push   $0x802328
  8019ef:	e8 15 fe ff ff       	call   801809 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  8019f4:	90                   	nop
  8019f5:	c9                   	leave  
  8019f6:	c3                   	ret    
  8019f7:	90                   	nop

008019f8 <__udivdi3>:
  8019f8:	55                   	push   %ebp
  8019f9:	57                   	push   %edi
  8019fa:	56                   	push   %esi
  8019fb:	53                   	push   %ebx
  8019fc:	83 ec 1c             	sub    $0x1c,%esp
  8019ff:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801a03:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801a07:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801a0b:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801a0f:	89 ca                	mov    %ecx,%edx
  801a11:	89 f8                	mov    %edi,%eax
  801a13:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801a17:	85 f6                	test   %esi,%esi
  801a19:	75 2d                	jne    801a48 <__udivdi3+0x50>
  801a1b:	39 cf                	cmp    %ecx,%edi
  801a1d:	77 65                	ja     801a84 <__udivdi3+0x8c>
  801a1f:	89 fd                	mov    %edi,%ebp
  801a21:	85 ff                	test   %edi,%edi
  801a23:	75 0b                	jne    801a30 <__udivdi3+0x38>
  801a25:	b8 01 00 00 00       	mov    $0x1,%eax
  801a2a:	31 d2                	xor    %edx,%edx
  801a2c:	f7 f7                	div    %edi
  801a2e:	89 c5                	mov    %eax,%ebp
  801a30:	31 d2                	xor    %edx,%edx
  801a32:	89 c8                	mov    %ecx,%eax
  801a34:	f7 f5                	div    %ebp
  801a36:	89 c1                	mov    %eax,%ecx
  801a38:	89 d8                	mov    %ebx,%eax
  801a3a:	f7 f5                	div    %ebp
  801a3c:	89 cf                	mov    %ecx,%edi
  801a3e:	89 fa                	mov    %edi,%edx
  801a40:	83 c4 1c             	add    $0x1c,%esp
  801a43:	5b                   	pop    %ebx
  801a44:	5e                   	pop    %esi
  801a45:	5f                   	pop    %edi
  801a46:	5d                   	pop    %ebp
  801a47:	c3                   	ret    
  801a48:	39 ce                	cmp    %ecx,%esi
  801a4a:	77 28                	ja     801a74 <__udivdi3+0x7c>
  801a4c:	0f bd fe             	bsr    %esi,%edi
  801a4f:	83 f7 1f             	xor    $0x1f,%edi
  801a52:	75 40                	jne    801a94 <__udivdi3+0x9c>
  801a54:	39 ce                	cmp    %ecx,%esi
  801a56:	72 0a                	jb     801a62 <__udivdi3+0x6a>
  801a58:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801a5c:	0f 87 9e 00 00 00    	ja     801b00 <__udivdi3+0x108>
  801a62:	b8 01 00 00 00       	mov    $0x1,%eax
  801a67:	89 fa                	mov    %edi,%edx
  801a69:	83 c4 1c             	add    $0x1c,%esp
  801a6c:	5b                   	pop    %ebx
  801a6d:	5e                   	pop    %esi
  801a6e:	5f                   	pop    %edi
  801a6f:	5d                   	pop    %ebp
  801a70:	c3                   	ret    
  801a71:	8d 76 00             	lea    0x0(%esi),%esi
  801a74:	31 ff                	xor    %edi,%edi
  801a76:	31 c0                	xor    %eax,%eax
  801a78:	89 fa                	mov    %edi,%edx
  801a7a:	83 c4 1c             	add    $0x1c,%esp
  801a7d:	5b                   	pop    %ebx
  801a7e:	5e                   	pop    %esi
  801a7f:	5f                   	pop    %edi
  801a80:	5d                   	pop    %ebp
  801a81:	c3                   	ret    
  801a82:	66 90                	xchg   %ax,%ax
  801a84:	89 d8                	mov    %ebx,%eax
  801a86:	f7 f7                	div    %edi
  801a88:	31 ff                	xor    %edi,%edi
  801a8a:	89 fa                	mov    %edi,%edx
  801a8c:	83 c4 1c             	add    $0x1c,%esp
  801a8f:	5b                   	pop    %ebx
  801a90:	5e                   	pop    %esi
  801a91:	5f                   	pop    %edi
  801a92:	5d                   	pop    %ebp
  801a93:	c3                   	ret    
  801a94:	bd 20 00 00 00       	mov    $0x20,%ebp
  801a99:	89 eb                	mov    %ebp,%ebx
  801a9b:	29 fb                	sub    %edi,%ebx
  801a9d:	89 f9                	mov    %edi,%ecx
  801a9f:	d3 e6                	shl    %cl,%esi
  801aa1:	89 c5                	mov    %eax,%ebp
  801aa3:	88 d9                	mov    %bl,%cl
  801aa5:	d3 ed                	shr    %cl,%ebp
  801aa7:	89 e9                	mov    %ebp,%ecx
  801aa9:	09 f1                	or     %esi,%ecx
  801aab:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801aaf:	89 f9                	mov    %edi,%ecx
  801ab1:	d3 e0                	shl    %cl,%eax
  801ab3:	89 c5                	mov    %eax,%ebp
  801ab5:	89 d6                	mov    %edx,%esi
  801ab7:	88 d9                	mov    %bl,%cl
  801ab9:	d3 ee                	shr    %cl,%esi
  801abb:	89 f9                	mov    %edi,%ecx
  801abd:	d3 e2                	shl    %cl,%edx
  801abf:	8b 44 24 08          	mov    0x8(%esp),%eax
  801ac3:	88 d9                	mov    %bl,%cl
  801ac5:	d3 e8                	shr    %cl,%eax
  801ac7:	09 c2                	or     %eax,%edx
  801ac9:	89 d0                	mov    %edx,%eax
  801acb:	89 f2                	mov    %esi,%edx
  801acd:	f7 74 24 0c          	divl   0xc(%esp)
  801ad1:	89 d6                	mov    %edx,%esi
  801ad3:	89 c3                	mov    %eax,%ebx
  801ad5:	f7 e5                	mul    %ebp
  801ad7:	39 d6                	cmp    %edx,%esi
  801ad9:	72 19                	jb     801af4 <__udivdi3+0xfc>
  801adb:	74 0b                	je     801ae8 <__udivdi3+0xf0>
  801add:	89 d8                	mov    %ebx,%eax
  801adf:	31 ff                	xor    %edi,%edi
  801ae1:	e9 58 ff ff ff       	jmp    801a3e <__udivdi3+0x46>
  801ae6:	66 90                	xchg   %ax,%ax
  801ae8:	8b 54 24 08          	mov    0x8(%esp),%edx
  801aec:	89 f9                	mov    %edi,%ecx
  801aee:	d3 e2                	shl    %cl,%edx
  801af0:	39 c2                	cmp    %eax,%edx
  801af2:	73 e9                	jae    801add <__udivdi3+0xe5>
  801af4:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801af7:	31 ff                	xor    %edi,%edi
  801af9:	e9 40 ff ff ff       	jmp    801a3e <__udivdi3+0x46>
  801afe:	66 90                	xchg   %ax,%ax
  801b00:	31 c0                	xor    %eax,%eax
  801b02:	e9 37 ff ff ff       	jmp    801a3e <__udivdi3+0x46>
  801b07:	90                   	nop

00801b08 <__umoddi3>:
  801b08:	55                   	push   %ebp
  801b09:	57                   	push   %edi
  801b0a:	56                   	push   %esi
  801b0b:	53                   	push   %ebx
  801b0c:	83 ec 1c             	sub    $0x1c,%esp
  801b0f:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801b13:	8b 74 24 34          	mov    0x34(%esp),%esi
  801b17:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801b1b:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801b1f:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801b23:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801b27:	89 f3                	mov    %esi,%ebx
  801b29:	89 fa                	mov    %edi,%edx
  801b2b:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801b2f:	89 34 24             	mov    %esi,(%esp)
  801b32:	85 c0                	test   %eax,%eax
  801b34:	75 1a                	jne    801b50 <__umoddi3+0x48>
  801b36:	39 f7                	cmp    %esi,%edi
  801b38:	0f 86 a2 00 00 00    	jbe    801be0 <__umoddi3+0xd8>
  801b3e:	89 c8                	mov    %ecx,%eax
  801b40:	89 f2                	mov    %esi,%edx
  801b42:	f7 f7                	div    %edi
  801b44:	89 d0                	mov    %edx,%eax
  801b46:	31 d2                	xor    %edx,%edx
  801b48:	83 c4 1c             	add    $0x1c,%esp
  801b4b:	5b                   	pop    %ebx
  801b4c:	5e                   	pop    %esi
  801b4d:	5f                   	pop    %edi
  801b4e:	5d                   	pop    %ebp
  801b4f:	c3                   	ret    
  801b50:	39 f0                	cmp    %esi,%eax
  801b52:	0f 87 ac 00 00 00    	ja     801c04 <__umoddi3+0xfc>
  801b58:	0f bd e8             	bsr    %eax,%ebp
  801b5b:	83 f5 1f             	xor    $0x1f,%ebp
  801b5e:	0f 84 ac 00 00 00    	je     801c10 <__umoddi3+0x108>
  801b64:	bf 20 00 00 00       	mov    $0x20,%edi
  801b69:	29 ef                	sub    %ebp,%edi
  801b6b:	89 fe                	mov    %edi,%esi
  801b6d:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801b71:	89 e9                	mov    %ebp,%ecx
  801b73:	d3 e0                	shl    %cl,%eax
  801b75:	89 d7                	mov    %edx,%edi
  801b77:	89 f1                	mov    %esi,%ecx
  801b79:	d3 ef                	shr    %cl,%edi
  801b7b:	09 c7                	or     %eax,%edi
  801b7d:	89 e9                	mov    %ebp,%ecx
  801b7f:	d3 e2                	shl    %cl,%edx
  801b81:	89 14 24             	mov    %edx,(%esp)
  801b84:	89 d8                	mov    %ebx,%eax
  801b86:	d3 e0                	shl    %cl,%eax
  801b88:	89 c2                	mov    %eax,%edx
  801b8a:	8b 44 24 08          	mov    0x8(%esp),%eax
  801b8e:	d3 e0                	shl    %cl,%eax
  801b90:	89 44 24 04          	mov    %eax,0x4(%esp)
  801b94:	8b 44 24 08          	mov    0x8(%esp),%eax
  801b98:	89 f1                	mov    %esi,%ecx
  801b9a:	d3 e8                	shr    %cl,%eax
  801b9c:	09 d0                	or     %edx,%eax
  801b9e:	d3 eb                	shr    %cl,%ebx
  801ba0:	89 da                	mov    %ebx,%edx
  801ba2:	f7 f7                	div    %edi
  801ba4:	89 d3                	mov    %edx,%ebx
  801ba6:	f7 24 24             	mull   (%esp)
  801ba9:	89 c6                	mov    %eax,%esi
  801bab:	89 d1                	mov    %edx,%ecx
  801bad:	39 d3                	cmp    %edx,%ebx
  801baf:	0f 82 87 00 00 00    	jb     801c3c <__umoddi3+0x134>
  801bb5:	0f 84 91 00 00 00    	je     801c4c <__umoddi3+0x144>
  801bbb:	8b 54 24 04          	mov    0x4(%esp),%edx
  801bbf:	29 f2                	sub    %esi,%edx
  801bc1:	19 cb                	sbb    %ecx,%ebx
  801bc3:	89 d8                	mov    %ebx,%eax
  801bc5:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801bc9:	d3 e0                	shl    %cl,%eax
  801bcb:	89 e9                	mov    %ebp,%ecx
  801bcd:	d3 ea                	shr    %cl,%edx
  801bcf:	09 d0                	or     %edx,%eax
  801bd1:	89 e9                	mov    %ebp,%ecx
  801bd3:	d3 eb                	shr    %cl,%ebx
  801bd5:	89 da                	mov    %ebx,%edx
  801bd7:	83 c4 1c             	add    $0x1c,%esp
  801bda:	5b                   	pop    %ebx
  801bdb:	5e                   	pop    %esi
  801bdc:	5f                   	pop    %edi
  801bdd:	5d                   	pop    %ebp
  801bde:	c3                   	ret    
  801bdf:	90                   	nop
  801be0:	89 fd                	mov    %edi,%ebp
  801be2:	85 ff                	test   %edi,%edi
  801be4:	75 0b                	jne    801bf1 <__umoddi3+0xe9>
  801be6:	b8 01 00 00 00       	mov    $0x1,%eax
  801beb:	31 d2                	xor    %edx,%edx
  801bed:	f7 f7                	div    %edi
  801bef:	89 c5                	mov    %eax,%ebp
  801bf1:	89 f0                	mov    %esi,%eax
  801bf3:	31 d2                	xor    %edx,%edx
  801bf5:	f7 f5                	div    %ebp
  801bf7:	89 c8                	mov    %ecx,%eax
  801bf9:	f7 f5                	div    %ebp
  801bfb:	89 d0                	mov    %edx,%eax
  801bfd:	e9 44 ff ff ff       	jmp    801b46 <__umoddi3+0x3e>
  801c02:	66 90                	xchg   %ax,%ax
  801c04:	89 c8                	mov    %ecx,%eax
  801c06:	89 f2                	mov    %esi,%edx
  801c08:	83 c4 1c             	add    $0x1c,%esp
  801c0b:	5b                   	pop    %ebx
  801c0c:	5e                   	pop    %esi
  801c0d:	5f                   	pop    %edi
  801c0e:	5d                   	pop    %ebp
  801c0f:	c3                   	ret    
  801c10:	3b 04 24             	cmp    (%esp),%eax
  801c13:	72 06                	jb     801c1b <__umoddi3+0x113>
  801c15:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801c19:	77 0f                	ja     801c2a <__umoddi3+0x122>
  801c1b:	89 f2                	mov    %esi,%edx
  801c1d:	29 f9                	sub    %edi,%ecx
  801c1f:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801c23:	89 14 24             	mov    %edx,(%esp)
  801c26:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801c2a:	8b 44 24 04          	mov    0x4(%esp),%eax
  801c2e:	8b 14 24             	mov    (%esp),%edx
  801c31:	83 c4 1c             	add    $0x1c,%esp
  801c34:	5b                   	pop    %ebx
  801c35:	5e                   	pop    %esi
  801c36:	5f                   	pop    %edi
  801c37:	5d                   	pop    %ebp
  801c38:	c3                   	ret    
  801c39:	8d 76 00             	lea    0x0(%esi),%esi
  801c3c:	2b 04 24             	sub    (%esp),%eax
  801c3f:	19 fa                	sbb    %edi,%edx
  801c41:	89 d1                	mov    %edx,%ecx
  801c43:	89 c6                	mov    %eax,%esi
  801c45:	e9 71 ff ff ff       	jmp    801bbb <__umoddi3+0xb3>
  801c4a:	66 90                	xchg   %ax,%ax
  801c4c:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801c50:	72 ea                	jb     801c3c <__umoddi3+0x134>
  801c52:	89 d9                	mov    %ebx,%ecx
  801c54:	e9 62 ff ff ff       	jmp    801bbb <__umoddi3+0xb3>
