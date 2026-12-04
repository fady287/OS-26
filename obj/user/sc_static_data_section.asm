
obj/user/sc_static_data_section:     file format elf32-i386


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
  800031:	e8 20 00 00 00       	call   800056 <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:

/// Adding array of 20000 integer on user data section
int arr[20000];

void _main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	83 ec 08             	sub    $0x8,%esp
	atomic_cprintf("user data section contains 20,000 integer\n");
  80003e:	83 ec 0c             	sub    $0xc,%esp
  800041:	68 60 1c 80 00       	push   $0x801c60
  800046:	e8 da 03 00 00       	call   800425 <atomic_cprintf>
  80004b:	83 c4 10             	add    $0x10,%esp
	inctst();
  80004e:	e8 34 16 00 00       	call   801687 <inctst>
	return;
  800053:	90                   	nop
}
  800054:	c9                   	leave  
  800055:	c3                   	ret    

00800056 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  800056:	55                   	push   %ebp
  800057:	89 e5                	mov    %esp,%ebp
  800059:	57                   	push   %edi
  80005a:	56                   	push   %esi
  80005b:	53                   	push   %ebx
  80005c:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  800062:	e8 18 15 00 00       	call   80157f <sys_getenvindex>
  800067:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  80006a:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80006d:	89 d0                	mov    %edx,%eax
  80006f:	c1 e0 03             	shl    $0x3,%eax
  800072:	01 d0                	add    %edx,%eax
  800074:	c1 e0 07             	shl    $0x7,%eax
  800077:	01 d0                	add    %edx,%eax
  800079:	c1 e0 02             	shl    $0x2,%eax
  80007c:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800081:	a3 20 30 80 00       	mov    %eax,0x803020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800086:	a1 20 30 80 00       	mov    0x803020,%eax
  80008b:	8a 40 18             	mov    0x18(%eax),%al
  80008e:	84 c0                	test   %al,%al
  800090:	74 0d                	je     80009f <libmain+0x49>
		binaryname = myEnv->prog_name;
  800092:	a1 20 30 80 00       	mov    0x803020,%eax
  800097:	83 c0 18             	add    $0x18,%eax
  80009a:	a3 04 30 80 00       	mov    %eax,0x803004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  80009f:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8000a3:	7e 0a                	jle    8000af <libmain+0x59>
		binaryname = argv[0];
  8000a5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8000a8:	8b 00                	mov    (%eax),%eax
  8000aa:	a3 04 30 80 00       	mov    %eax,0x803004

	// call user main routine
	_main(argc, argv);
  8000af:	83 ec 08             	sub    $0x8,%esp
  8000b2:	ff 75 0c             	pushl  0xc(%ebp)
  8000b5:	ff 75 08             	pushl  0x8(%ebp)
  8000b8:	e8 7b ff ff ff       	call   800038 <_main>
  8000bd:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  8000c0:	a1 00 30 80 00       	mov    0x803000,%eax
  8000c5:	85 c0                	test   %eax,%eax
  8000c7:	0f 84 d4 01 00 00    	je     8002a1 <libmain+0x24b>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8000cd:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8000d3:	bb 07 1e 80 00       	mov    $0x801e07,%ebx
  8000d8:	ba 0e 00 00 00       	mov    $0xe,%edx
  8000dd:	89 c7                	mov    %eax,%edi
  8000df:	89 de                	mov    %ebx,%esi
  8000e1:	89 d1                	mov    %edx,%ecx
  8000e3:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8000e5:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  8000eb:	b9 56 00 00 00       	mov    $0x56,%ecx
  8000f0:	b0 00                	mov    $0x0,%al
  8000f2:	89 d7                	mov    %edx,%edi
  8000f4:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  8000f6:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  8000fd:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800100:	83 ec 08             	sub    $0x8,%esp
  800103:	50                   	push   %eax
  800104:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80010a:	50                   	push   %eax
  80010b:	e8 6f 16 00 00       	call   80177f <sys_utilities>
  800110:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800113:	e8 ef 11 00 00       	call   801307 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800118:	83 ec 0c             	sub    $0xc,%esp
  80011b:	68 a4 1c 80 00       	push   $0x801ca4
  800120:	e8 8e 02 00 00       	call   8003b3 <cprintf>
  800125:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800128:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80012b:	85 c0                	test   %eax,%eax
  80012d:	74 58                	je     800187 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  80012f:	e8 69 16 00 00       	call   80179d <sys_get_optimal_num_faults>
  800134:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800137:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80013d:	bb 6b 1e 80 00       	mov    $0x801e6b,%ebx
  800142:	ba 11 00 00 00       	mov    $0x11,%edx
  800147:	89 c7                	mov    %eax,%edi
  800149:	89 de                	mov    %ebx,%esi
  80014b:	89 d1                	mov    %edx,%ecx
  80014d:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80014f:	8d 55 85             	lea    -0x7b(%ebp),%edx
  800152:	b9 53 00 00 00       	mov    $0x53,%ecx
  800157:	b0 00                	mov    $0x0,%al
  800159:	89 d7                	mov    %edx,%edi
  80015b:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  80015d:	83 ec 08             	sub    $0x8,%esp
  800160:	ff 75 dc             	pushl  -0x24(%ebp)
  800163:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800169:	50                   	push   %eax
  80016a:	e8 10 16 00 00       	call   80177f <sys_utilities>
  80016f:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800172:	83 ec 08             	sub    $0x8,%esp
  800175:	ff 75 dc             	pushl  -0x24(%ebp)
  800178:	68 cc 1c 80 00       	push   $0x801ccc
  80017d:	e8 31 02 00 00       	call   8003b3 <cprintf>
  800182:	83 c4 10             	add    $0x10,%esp
  800185:	eb 59                	jmp    8001e0 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800187:	a1 20 30 80 00       	mov    0x803020,%eax
  80018c:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  800192:	a1 20 30 80 00       	mov    0x803020,%eax
  800197:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  80019d:	83 ec 04             	sub    $0x4,%esp
  8001a0:	52                   	push   %edx
  8001a1:	50                   	push   %eax
  8001a2:	68 f0 1c 80 00       	push   $0x801cf0
  8001a7:	e8 07 02 00 00       	call   8003b3 <cprintf>
  8001ac:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8001af:	a1 20 30 80 00       	mov    0x803020,%eax
  8001b4:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  8001ba:	a1 20 30 80 00       	mov    0x803020,%eax
  8001bf:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  8001c5:	a1 20 30 80 00       	mov    0x803020,%eax
  8001ca:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  8001d0:	51                   	push   %ecx
  8001d1:	52                   	push   %edx
  8001d2:	50                   	push   %eax
  8001d3:	68 1c 1d 80 00       	push   $0x801d1c
  8001d8:	e8 d6 01 00 00       	call   8003b3 <cprintf>
  8001dd:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  8001e0:	a1 20 30 80 00       	mov    0x803020,%eax
  8001e5:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  8001eb:	83 ec 08             	sub    $0x8,%esp
  8001ee:	50                   	push   %eax
  8001ef:	68 79 1d 80 00       	push   $0x801d79
  8001f4:	e8 ba 01 00 00       	call   8003b3 <cprintf>
  8001f9:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  8001fc:	83 ec 0c             	sub    $0xc,%esp
  8001ff:	68 92 1d 80 00       	push   $0x801d92
  800204:	e8 aa 01 00 00       	call   8003b3 <cprintf>
  800209:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  80020c:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800213:	eb 29                	jmp    80023e <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800215:	a1 20 30 80 00       	mov    0x803020,%eax
  80021a:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80021d:	81 c2 74 04 00 00    	add    $0x474,%edx
  800223:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  800227:	83 ec 04             	sub    $0x4,%esp
  80022a:	50                   	push   %eax
  80022b:	ff 75 e4             	pushl  -0x1c(%ebp)
  80022e:	68 ae 1d 80 00       	push   $0x801dae
  800233:	e8 7b 01 00 00       	call   8003b3 <cprintf>
  800238:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  80023b:	ff 45 e4             	incl   -0x1c(%ebp)
  80023e:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800242:	7e d1                	jle    800215 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800244:	83 ec 0c             	sub    $0xc,%esp
  800247:	68 bd 1d 80 00       	push   $0x801dbd
  80024c:	e8 62 01 00 00       	call   8003b3 <cprintf>
  800251:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800254:	a1 20 30 80 00       	mov    0x803020,%eax
  800259:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  80025f:	83 ec 08             	sub    $0x8,%esp
  800262:	50                   	push   %eax
  800263:	68 c4 1d 80 00       	push   $0x801dc4
  800268:	e8 46 01 00 00       	call   8003b3 <cprintf>
  80026d:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800270:	a1 20 30 80 00       	mov    0x803020,%eax
  800275:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  80027b:	83 ec 08             	sub    $0x8,%esp
  80027e:	50                   	push   %eax
  80027f:	68 e4 1d 80 00       	push   $0x801de4
  800284:	e8 2a 01 00 00       	call   8003b3 <cprintf>
  800289:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  80028c:	83 ec 0c             	sub    $0xc,%esp
  80028f:	68 a4 1c 80 00       	push   $0x801ca4
  800294:	e8 1a 01 00 00       	call   8003b3 <cprintf>
  800299:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  80029c:	e8 80 10 00 00       	call   801321 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8002a1:	e8 1f 00 00 00       	call   8002c5 <exit>
}
  8002a6:	90                   	nop
  8002a7:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8002aa:	5b                   	pop    %ebx
  8002ab:	5e                   	pop    %esi
  8002ac:	5f                   	pop    %edi
  8002ad:	5d                   	pop    %ebp
  8002ae:	c3                   	ret    

008002af <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8002af:	55                   	push   %ebp
  8002b0:	89 e5                	mov    %esp,%ebp
  8002b2:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  8002b5:	83 ec 0c             	sub    $0xc,%esp
  8002b8:	6a 00                	push   $0x0
  8002ba:	e8 8c 12 00 00       	call   80154b <sys_destroy_env>
  8002bf:	83 c4 10             	add    $0x10,%esp
}
  8002c2:	90                   	nop
  8002c3:	c9                   	leave  
  8002c4:	c3                   	ret    

008002c5 <exit>:

void
exit(void)
{
  8002c5:	55                   	push   %ebp
  8002c6:	89 e5                	mov    %esp,%ebp
  8002c8:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8002cb:	e8 e1 12 00 00       	call   8015b1 <sys_exit_env>
}
  8002d0:	90                   	nop
  8002d1:	c9                   	leave  
  8002d2:	c3                   	ret    

008002d3 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  8002d3:	55                   	push   %ebp
  8002d4:	89 e5                	mov    %esp,%ebp
  8002d6:	53                   	push   %ebx
  8002d7:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  8002da:	8b 45 0c             	mov    0xc(%ebp),%eax
  8002dd:	8b 00                	mov    (%eax),%eax
  8002df:	8d 48 01             	lea    0x1(%eax),%ecx
  8002e2:	8b 55 0c             	mov    0xc(%ebp),%edx
  8002e5:	89 0a                	mov    %ecx,(%edx)
  8002e7:	8b 55 08             	mov    0x8(%ebp),%edx
  8002ea:	88 d1                	mov    %dl,%cl
  8002ec:	8b 55 0c             	mov    0xc(%ebp),%edx
  8002ef:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  8002f3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8002f6:	8b 00                	mov    (%eax),%eax
  8002f8:	3d ff 00 00 00       	cmp    $0xff,%eax
  8002fd:	75 30                	jne    80032f <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  8002ff:	8b 15 a8 69 81 00    	mov    0x8169a8,%edx
  800305:	a0 c0 68 81 00       	mov    0x8168c0,%al
  80030a:	0f b6 c0             	movzbl %al,%eax
  80030d:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800310:	8b 09                	mov    (%ecx),%ecx
  800312:	89 cb                	mov    %ecx,%ebx
  800314:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800317:	83 c1 08             	add    $0x8,%ecx
  80031a:	52                   	push   %edx
  80031b:	50                   	push   %eax
  80031c:	53                   	push   %ebx
  80031d:	51                   	push   %ecx
  80031e:	e8 a0 0f 00 00       	call   8012c3 <sys_cputs>
  800323:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800326:	8b 45 0c             	mov    0xc(%ebp),%eax
  800329:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  80032f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800332:	8b 40 04             	mov    0x4(%eax),%eax
  800335:	8d 50 01             	lea    0x1(%eax),%edx
  800338:	8b 45 0c             	mov    0xc(%ebp),%eax
  80033b:	89 50 04             	mov    %edx,0x4(%eax)
}
  80033e:	90                   	nop
  80033f:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800342:	c9                   	leave  
  800343:	c3                   	ret    

00800344 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800344:	55                   	push   %ebp
  800345:	89 e5                	mov    %esp,%ebp
  800347:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  80034d:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800354:	00 00 00 
	b.cnt = 0;
  800357:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  80035e:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800361:	ff 75 0c             	pushl  0xc(%ebp)
  800364:	ff 75 08             	pushl  0x8(%ebp)
  800367:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80036d:	50                   	push   %eax
  80036e:	68 d3 02 80 00       	push   $0x8002d3
  800373:	e8 5a 02 00 00       	call   8005d2 <vprintfmt>
  800378:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  80037b:	8b 15 a8 69 81 00    	mov    0x8169a8,%edx
  800381:	a0 c0 68 81 00       	mov    0x8168c0,%al
  800386:	0f b6 c0             	movzbl %al,%eax
  800389:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  80038f:	52                   	push   %edx
  800390:	50                   	push   %eax
  800391:	51                   	push   %ecx
  800392:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800398:	83 c0 08             	add    $0x8,%eax
  80039b:	50                   	push   %eax
  80039c:	e8 22 0f 00 00       	call   8012c3 <sys_cputs>
  8003a1:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8003a4:	c6 05 c0 68 81 00 00 	movb   $0x0,0x8168c0
	return b.cnt;
  8003ab:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  8003b1:	c9                   	leave  
  8003b2:	c3                   	ret    

008003b3 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  8003b3:	55                   	push   %ebp
  8003b4:	89 e5                	mov    %esp,%ebp
  8003b6:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8003b9:	c6 05 c0 68 81 00 01 	movb   $0x1,0x8168c0
	va_start(ap, fmt);
  8003c0:	8d 45 0c             	lea    0xc(%ebp),%eax
  8003c3:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8003c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8003c9:	83 ec 08             	sub    $0x8,%esp
  8003cc:	ff 75 f4             	pushl  -0xc(%ebp)
  8003cf:	50                   	push   %eax
  8003d0:	e8 6f ff ff ff       	call   800344 <vcprintf>
  8003d5:	83 c4 10             	add    $0x10,%esp
  8003d8:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  8003db:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8003de:	c9                   	leave  
  8003df:	c3                   	ret    

008003e0 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  8003e0:	55                   	push   %ebp
  8003e1:	89 e5                	mov    %esp,%ebp
  8003e3:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8003e6:	c6 05 c0 68 81 00 01 	movb   $0x1,0x8168c0
	curTextClr = (textClr << 8) ; //set text color by the given value
  8003ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8003f0:	c1 e0 08             	shl    $0x8,%eax
  8003f3:	a3 a8 69 81 00       	mov    %eax,0x8169a8
	va_start(ap, fmt);
  8003f8:	8d 45 0c             	lea    0xc(%ebp),%eax
  8003fb:	83 c0 04             	add    $0x4,%eax
  8003fe:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800401:	8b 45 0c             	mov    0xc(%ebp),%eax
  800404:	83 ec 08             	sub    $0x8,%esp
  800407:	ff 75 f4             	pushl  -0xc(%ebp)
  80040a:	50                   	push   %eax
  80040b:	e8 34 ff ff ff       	call   800344 <vcprintf>
  800410:	83 c4 10             	add    $0x10,%esp
  800413:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800416:	c7 05 a8 69 81 00 00 	movl   $0x700,0x8169a8
  80041d:	07 00 00 

	return cnt;
  800420:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800423:	c9                   	leave  
  800424:	c3                   	ret    

00800425 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800425:	55                   	push   %ebp
  800426:	89 e5                	mov    %esp,%ebp
  800428:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  80042b:	e8 d7 0e 00 00       	call   801307 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800430:	8d 45 0c             	lea    0xc(%ebp),%eax
  800433:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800436:	8b 45 08             	mov    0x8(%ebp),%eax
  800439:	83 ec 08             	sub    $0x8,%esp
  80043c:	ff 75 f4             	pushl  -0xc(%ebp)
  80043f:	50                   	push   %eax
  800440:	e8 ff fe ff ff       	call   800344 <vcprintf>
  800445:	83 c4 10             	add    $0x10,%esp
  800448:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  80044b:	e8 d1 0e 00 00       	call   801321 <sys_unlock_cons>
	return cnt;
  800450:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800453:	c9                   	leave  
  800454:	c3                   	ret    

00800455 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800455:	55                   	push   %ebp
  800456:	89 e5                	mov    %esp,%ebp
  800458:	53                   	push   %ebx
  800459:	83 ec 14             	sub    $0x14,%esp
  80045c:	8b 45 10             	mov    0x10(%ebp),%eax
  80045f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800462:	8b 45 14             	mov    0x14(%ebp),%eax
  800465:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800468:	8b 45 18             	mov    0x18(%ebp),%eax
  80046b:	ba 00 00 00 00       	mov    $0x0,%edx
  800470:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800473:	77 55                	ja     8004ca <printnum+0x75>
  800475:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800478:	72 05                	jb     80047f <printnum+0x2a>
  80047a:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80047d:	77 4b                	ja     8004ca <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  80047f:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800482:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800485:	8b 45 18             	mov    0x18(%ebp),%eax
  800488:	ba 00 00 00 00       	mov    $0x0,%edx
  80048d:	52                   	push   %edx
  80048e:	50                   	push   %eax
  80048f:	ff 75 f4             	pushl  -0xc(%ebp)
  800492:	ff 75 f0             	pushl  -0x10(%ebp)
  800495:	e8 62 15 00 00       	call   8019fc <__udivdi3>
  80049a:	83 c4 10             	add    $0x10,%esp
  80049d:	83 ec 04             	sub    $0x4,%esp
  8004a0:	ff 75 20             	pushl  0x20(%ebp)
  8004a3:	53                   	push   %ebx
  8004a4:	ff 75 18             	pushl  0x18(%ebp)
  8004a7:	52                   	push   %edx
  8004a8:	50                   	push   %eax
  8004a9:	ff 75 0c             	pushl  0xc(%ebp)
  8004ac:	ff 75 08             	pushl  0x8(%ebp)
  8004af:	e8 a1 ff ff ff       	call   800455 <printnum>
  8004b4:	83 c4 20             	add    $0x20,%esp
  8004b7:	eb 1a                	jmp    8004d3 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8004b9:	83 ec 08             	sub    $0x8,%esp
  8004bc:	ff 75 0c             	pushl  0xc(%ebp)
  8004bf:	ff 75 20             	pushl  0x20(%ebp)
  8004c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8004c5:	ff d0                	call   *%eax
  8004c7:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  8004ca:	ff 4d 1c             	decl   0x1c(%ebp)
  8004cd:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  8004d1:	7f e6                	jg     8004b9 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8004d3:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8004d6:	bb 00 00 00 00       	mov    $0x0,%ebx
  8004db:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8004de:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8004e1:	53                   	push   %ebx
  8004e2:	51                   	push   %ecx
  8004e3:	52                   	push   %edx
  8004e4:	50                   	push   %eax
  8004e5:	e8 22 16 00 00       	call   801b0c <__umoddi3>
  8004ea:	83 c4 10             	add    $0x10,%esp
  8004ed:	05 f4 20 80 00       	add    $0x8020f4,%eax
  8004f2:	8a 00                	mov    (%eax),%al
  8004f4:	0f be c0             	movsbl %al,%eax
  8004f7:	83 ec 08             	sub    $0x8,%esp
  8004fa:	ff 75 0c             	pushl  0xc(%ebp)
  8004fd:	50                   	push   %eax
  8004fe:	8b 45 08             	mov    0x8(%ebp),%eax
  800501:	ff d0                	call   *%eax
  800503:	83 c4 10             	add    $0x10,%esp
}
  800506:	90                   	nop
  800507:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80050a:	c9                   	leave  
  80050b:	c3                   	ret    

0080050c <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  80050c:	55                   	push   %ebp
  80050d:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80050f:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800513:	7e 1c                	jle    800531 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800515:	8b 45 08             	mov    0x8(%ebp),%eax
  800518:	8b 00                	mov    (%eax),%eax
  80051a:	8d 50 08             	lea    0x8(%eax),%edx
  80051d:	8b 45 08             	mov    0x8(%ebp),%eax
  800520:	89 10                	mov    %edx,(%eax)
  800522:	8b 45 08             	mov    0x8(%ebp),%eax
  800525:	8b 00                	mov    (%eax),%eax
  800527:	83 e8 08             	sub    $0x8,%eax
  80052a:	8b 50 04             	mov    0x4(%eax),%edx
  80052d:	8b 00                	mov    (%eax),%eax
  80052f:	eb 40                	jmp    800571 <getuint+0x65>
	else if (lflag)
  800531:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800535:	74 1e                	je     800555 <getuint+0x49>
		return va_arg(*ap, unsigned long);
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
  800553:	eb 1c                	jmp    800571 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800555:	8b 45 08             	mov    0x8(%ebp),%eax
  800558:	8b 00                	mov    (%eax),%eax
  80055a:	8d 50 04             	lea    0x4(%eax),%edx
  80055d:	8b 45 08             	mov    0x8(%ebp),%eax
  800560:	89 10                	mov    %edx,(%eax)
  800562:	8b 45 08             	mov    0x8(%ebp),%eax
  800565:	8b 00                	mov    (%eax),%eax
  800567:	83 e8 04             	sub    $0x4,%eax
  80056a:	8b 00                	mov    (%eax),%eax
  80056c:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800571:	5d                   	pop    %ebp
  800572:	c3                   	ret    

00800573 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800573:	55                   	push   %ebp
  800574:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800576:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80057a:	7e 1c                	jle    800598 <getint+0x25>
		return va_arg(*ap, long long);
  80057c:	8b 45 08             	mov    0x8(%ebp),%eax
  80057f:	8b 00                	mov    (%eax),%eax
  800581:	8d 50 08             	lea    0x8(%eax),%edx
  800584:	8b 45 08             	mov    0x8(%ebp),%eax
  800587:	89 10                	mov    %edx,(%eax)
  800589:	8b 45 08             	mov    0x8(%ebp),%eax
  80058c:	8b 00                	mov    (%eax),%eax
  80058e:	83 e8 08             	sub    $0x8,%eax
  800591:	8b 50 04             	mov    0x4(%eax),%edx
  800594:	8b 00                	mov    (%eax),%eax
  800596:	eb 38                	jmp    8005d0 <getint+0x5d>
	else if (lflag)
  800598:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80059c:	74 1a                	je     8005b8 <getint+0x45>
		return va_arg(*ap, long);
  80059e:	8b 45 08             	mov    0x8(%ebp),%eax
  8005a1:	8b 00                	mov    (%eax),%eax
  8005a3:	8d 50 04             	lea    0x4(%eax),%edx
  8005a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8005a9:	89 10                	mov    %edx,(%eax)
  8005ab:	8b 45 08             	mov    0x8(%ebp),%eax
  8005ae:	8b 00                	mov    (%eax),%eax
  8005b0:	83 e8 04             	sub    $0x4,%eax
  8005b3:	8b 00                	mov    (%eax),%eax
  8005b5:	99                   	cltd   
  8005b6:	eb 18                	jmp    8005d0 <getint+0x5d>
	else
		return va_arg(*ap, int);
  8005b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8005bb:	8b 00                	mov    (%eax),%eax
  8005bd:	8d 50 04             	lea    0x4(%eax),%edx
  8005c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8005c3:	89 10                	mov    %edx,(%eax)
  8005c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8005c8:	8b 00                	mov    (%eax),%eax
  8005ca:	83 e8 04             	sub    $0x4,%eax
  8005cd:	8b 00                	mov    (%eax),%eax
  8005cf:	99                   	cltd   
}
  8005d0:	5d                   	pop    %ebp
  8005d1:	c3                   	ret    

008005d2 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8005d2:	55                   	push   %ebp
  8005d3:	89 e5                	mov    %esp,%ebp
  8005d5:	56                   	push   %esi
  8005d6:	53                   	push   %ebx
  8005d7:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8005da:	eb 17                	jmp    8005f3 <vprintfmt+0x21>
			if (ch == '\0')
  8005dc:	85 db                	test   %ebx,%ebx
  8005de:	0f 84 c1 03 00 00    	je     8009a5 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8005e4:	83 ec 08             	sub    $0x8,%esp
  8005e7:	ff 75 0c             	pushl  0xc(%ebp)
  8005ea:	53                   	push   %ebx
  8005eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8005ee:	ff d0                	call   *%eax
  8005f0:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8005f3:	8b 45 10             	mov    0x10(%ebp),%eax
  8005f6:	8d 50 01             	lea    0x1(%eax),%edx
  8005f9:	89 55 10             	mov    %edx,0x10(%ebp)
  8005fc:	8a 00                	mov    (%eax),%al
  8005fe:	0f b6 d8             	movzbl %al,%ebx
  800601:	83 fb 25             	cmp    $0x25,%ebx
  800604:	75 d6                	jne    8005dc <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800606:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  80060a:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800611:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800618:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  80061f:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800626:	8b 45 10             	mov    0x10(%ebp),%eax
  800629:	8d 50 01             	lea    0x1(%eax),%edx
  80062c:	89 55 10             	mov    %edx,0x10(%ebp)
  80062f:	8a 00                	mov    (%eax),%al
  800631:	0f b6 d8             	movzbl %al,%ebx
  800634:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800637:	83 f8 5b             	cmp    $0x5b,%eax
  80063a:	0f 87 3d 03 00 00    	ja     80097d <vprintfmt+0x3ab>
  800640:	8b 04 85 18 21 80 00 	mov    0x802118(,%eax,4),%eax
  800647:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800649:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  80064d:	eb d7                	jmp    800626 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  80064f:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800653:	eb d1                	jmp    800626 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800655:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  80065c:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80065f:	89 d0                	mov    %edx,%eax
  800661:	c1 e0 02             	shl    $0x2,%eax
  800664:	01 d0                	add    %edx,%eax
  800666:	01 c0                	add    %eax,%eax
  800668:	01 d8                	add    %ebx,%eax
  80066a:	83 e8 30             	sub    $0x30,%eax
  80066d:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800670:	8b 45 10             	mov    0x10(%ebp),%eax
  800673:	8a 00                	mov    (%eax),%al
  800675:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800678:	83 fb 2f             	cmp    $0x2f,%ebx
  80067b:	7e 3e                	jle    8006bb <vprintfmt+0xe9>
  80067d:	83 fb 39             	cmp    $0x39,%ebx
  800680:	7f 39                	jg     8006bb <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800682:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800685:	eb d5                	jmp    80065c <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800687:	8b 45 14             	mov    0x14(%ebp),%eax
  80068a:	83 c0 04             	add    $0x4,%eax
  80068d:	89 45 14             	mov    %eax,0x14(%ebp)
  800690:	8b 45 14             	mov    0x14(%ebp),%eax
  800693:	83 e8 04             	sub    $0x4,%eax
  800696:	8b 00                	mov    (%eax),%eax
  800698:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  80069b:	eb 1f                	jmp    8006bc <vprintfmt+0xea>

		case '.':
			if (width < 0)
  80069d:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8006a1:	79 83                	jns    800626 <vprintfmt+0x54>
				width = 0;
  8006a3:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  8006aa:	e9 77 ff ff ff       	jmp    800626 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  8006af:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  8006b6:	e9 6b ff ff ff       	jmp    800626 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  8006bb:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  8006bc:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8006c0:	0f 89 60 ff ff ff    	jns    800626 <vprintfmt+0x54>
				width = precision, precision = -1;
  8006c6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8006c9:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8006cc:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  8006d3:	e9 4e ff ff ff       	jmp    800626 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8006d8:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8006db:	e9 46 ff ff ff       	jmp    800626 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8006e0:	8b 45 14             	mov    0x14(%ebp),%eax
  8006e3:	83 c0 04             	add    $0x4,%eax
  8006e6:	89 45 14             	mov    %eax,0x14(%ebp)
  8006e9:	8b 45 14             	mov    0x14(%ebp),%eax
  8006ec:	83 e8 04             	sub    $0x4,%eax
  8006ef:	8b 00                	mov    (%eax),%eax
  8006f1:	83 ec 08             	sub    $0x8,%esp
  8006f4:	ff 75 0c             	pushl  0xc(%ebp)
  8006f7:	50                   	push   %eax
  8006f8:	8b 45 08             	mov    0x8(%ebp),%eax
  8006fb:	ff d0                	call   *%eax
  8006fd:	83 c4 10             	add    $0x10,%esp
			break;
  800700:	e9 9b 02 00 00       	jmp    8009a0 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800705:	8b 45 14             	mov    0x14(%ebp),%eax
  800708:	83 c0 04             	add    $0x4,%eax
  80070b:	89 45 14             	mov    %eax,0x14(%ebp)
  80070e:	8b 45 14             	mov    0x14(%ebp),%eax
  800711:	83 e8 04             	sub    $0x4,%eax
  800714:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800716:	85 db                	test   %ebx,%ebx
  800718:	79 02                	jns    80071c <vprintfmt+0x14a>
				err = -err;
  80071a:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  80071c:	83 fb 64             	cmp    $0x64,%ebx
  80071f:	7f 0b                	jg     80072c <vprintfmt+0x15a>
  800721:	8b 34 9d 60 1f 80 00 	mov    0x801f60(,%ebx,4),%esi
  800728:	85 f6                	test   %esi,%esi
  80072a:	75 19                	jne    800745 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  80072c:	53                   	push   %ebx
  80072d:	68 05 21 80 00       	push   $0x802105
  800732:	ff 75 0c             	pushl  0xc(%ebp)
  800735:	ff 75 08             	pushl  0x8(%ebp)
  800738:	e8 70 02 00 00       	call   8009ad <printfmt>
  80073d:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800740:	e9 5b 02 00 00       	jmp    8009a0 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800745:	56                   	push   %esi
  800746:	68 0e 21 80 00       	push   $0x80210e
  80074b:	ff 75 0c             	pushl  0xc(%ebp)
  80074e:	ff 75 08             	pushl  0x8(%ebp)
  800751:	e8 57 02 00 00       	call   8009ad <printfmt>
  800756:	83 c4 10             	add    $0x10,%esp
			break;
  800759:	e9 42 02 00 00       	jmp    8009a0 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  80075e:	8b 45 14             	mov    0x14(%ebp),%eax
  800761:	83 c0 04             	add    $0x4,%eax
  800764:	89 45 14             	mov    %eax,0x14(%ebp)
  800767:	8b 45 14             	mov    0x14(%ebp),%eax
  80076a:	83 e8 04             	sub    $0x4,%eax
  80076d:	8b 30                	mov    (%eax),%esi
  80076f:	85 f6                	test   %esi,%esi
  800771:	75 05                	jne    800778 <vprintfmt+0x1a6>
				p = "(null)";
  800773:	be 11 21 80 00       	mov    $0x802111,%esi
			if (width > 0 && padc != '-')
  800778:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80077c:	7e 6d                	jle    8007eb <vprintfmt+0x219>
  80077e:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800782:	74 67                	je     8007eb <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800784:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800787:	83 ec 08             	sub    $0x8,%esp
  80078a:	50                   	push   %eax
  80078b:	56                   	push   %esi
  80078c:	e8 1e 03 00 00       	call   800aaf <strnlen>
  800791:	83 c4 10             	add    $0x10,%esp
  800794:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800797:	eb 16                	jmp    8007af <vprintfmt+0x1dd>
					putch(padc, putdat);
  800799:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  80079d:	83 ec 08             	sub    $0x8,%esp
  8007a0:	ff 75 0c             	pushl  0xc(%ebp)
  8007a3:	50                   	push   %eax
  8007a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8007a7:	ff d0                	call   *%eax
  8007a9:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  8007ac:	ff 4d e4             	decl   -0x1c(%ebp)
  8007af:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8007b3:	7f e4                	jg     800799 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8007b5:	eb 34                	jmp    8007eb <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  8007b7:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8007bb:	74 1c                	je     8007d9 <vprintfmt+0x207>
  8007bd:	83 fb 1f             	cmp    $0x1f,%ebx
  8007c0:	7e 05                	jle    8007c7 <vprintfmt+0x1f5>
  8007c2:	83 fb 7e             	cmp    $0x7e,%ebx
  8007c5:	7e 12                	jle    8007d9 <vprintfmt+0x207>
					putch('?', putdat);
  8007c7:	83 ec 08             	sub    $0x8,%esp
  8007ca:	ff 75 0c             	pushl  0xc(%ebp)
  8007cd:	6a 3f                	push   $0x3f
  8007cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8007d2:	ff d0                	call   *%eax
  8007d4:	83 c4 10             	add    $0x10,%esp
  8007d7:	eb 0f                	jmp    8007e8 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8007d9:	83 ec 08             	sub    $0x8,%esp
  8007dc:	ff 75 0c             	pushl  0xc(%ebp)
  8007df:	53                   	push   %ebx
  8007e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8007e3:	ff d0                	call   *%eax
  8007e5:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8007e8:	ff 4d e4             	decl   -0x1c(%ebp)
  8007eb:	89 f0                	mov    %esi,%eax
  8007ed:	8d 70 01             	lea    0x1(%eax),%esi
  8007f0:	8a 00                	mov    (%eax),%al
  8007f2:	0f be d8             	movsbl %al,%ebx
  8007f5:	85 db                	test   %ebx,%ebx
  8007f7:	74 24                	je     80081d <vprintfmt+0x24b>
  8007f9:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8007fd:	78 b8                	js     8007b7 <vprintfmt+0x1e5>
  8007ff:	ff 4d e0             	decl   -0x20(%ebp)
  800802:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800806:	79 af                	jns    8007b7 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800808:	eb 13                	jmp    80081d <vprintfmt+0x24b>
				putch(' ', putdat);
  80080a:	83 ec 08             	sub    $0x8,%esp
  80080d:	ff 75 0c             	pushl  0xc(%ebp)
  800810:	6a 20                	push   $0x20
  800812:	8b 45 08             	mov    0x8(%ebp),%eax
  800815:	ff d0                	call   *%eax
  800817:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  80081a:	ff 4d e4             	decl   -0x1c(%ebp)
  80081d:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800821:	7f e7                	jg     80080a <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800823:	e9 78 01 00 00       	jmp    8009a0 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800828:	83 ec 08             	sub    $0x8,%esp
  80082b:	ff 75 e8             	pushl  -0x18(%ebp)
  80082e:	8d 45 14             	lea    0x14(%ebp),%eax
  800831:	50                   	push   %eax
  800832:	e8 3c fd ff ff       	call   800573 <getint>
  800837:	83 c4 10             	add    $0x10,%esp
  80083a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80083d:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800840:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800843:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800846:	85 d2                	test   %edx,%edx
  800848:	79 23                	jns    80086d <vprintfmt+0x29b>
				putch('-', putdat);
  80084a:	83 ec 08             	sub    $0x8,%esp
  80084d:	ff 75 0c             	pushl  0xc(%ebp)
  800850:	6a 2d                	push   $0x2d
  800852:	8b 45 08             	mov    0x8(%ebp),%eax
  800855:	ff d0                	call   *%eax
  800857:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  80085a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80085d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800860:	f7 d8                	neg    %eax
  800862:	83 d2 00             	adc    $0x0,%edx
  800865:	f7 da                	neg    %edx
  800867:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80086a:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  80086d:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800874:	e9 bc 00 00 00       	jmp    800935 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800879:	83 ec 08             	sub    $0x8,%esp
  80087c:	ff 75 e8             	pushl  -0x18(%ebp)
  80087f:	8d 45 14             	lea    0x14(%ebp),%eax
  800882:	50                   	push   %eax
  800883:	e8 84 fc ff ff       	call   80050c <getuint>
  800888:	83 c4 10             	add    $0x10,%esp
  80088b:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80088e:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800891:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800898:	e9 98 00 00 00       	jmp    800935 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  80089d:	83 ec 08             	sub    $0x8,%esp
  8008a0:	ff 75 0c             	pushl  0xc(%ebp)
  8008a3:	6a 58                	push   $0x58
  8008a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8008a8:	ff d0                	call   *%eax
  8008aa:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8008ad:	83 ec 08             	sub    $0x8,%esp
  8008b0:	ff 75 0c             	pushl  0xc(%ebp)
  8008b3:	6a 58                	push   $0x58
  8008b5:	8b 45 08             	mov    0x8(%ebp),%eax
  8008b8:	ff d0                	call   *%eax
  8008ba:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8008bd:	83 ec 08             	sub    $0x8,%esp
  8008c0:	ff 75 0c             	pushl  0xc(%ebp)
  8008c3:	6a 58                	push   $0x58
  8008c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8008c8:	ff d0                	call   *%eax
  8008ca:	83 c4 10             	add    $0x10,%esp
			break;
  8008cd:	e9 ce 00 00 00       	jmp    8009a0 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  8008d2:	83 ec 08             	sub    $0x8,%esp
  8008d5:	ff 75 0c             	pushl  0xc(%ebp)
  8008d8:	6a 30                	push   $0x30
  8008da:	8b 45 08             	mov    0x8(%ebp),%eax
  8008dd:	ff d0                	call   *%eax
  8008df:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  8008e2:	83 ec 08             	sub    $0x8,%esp
  8008e5:	ff 75 0c             	pushl  0xc(%ebp)
  8008e8:	6a 78                	push   $0x78
  8008ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8008ed:	ff d0                	call   *%eax
  8008ef:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  8008f2:	8b 45 14             	mov    0x14(%ebp),%eax
  8008f5:	83 c0 04             	add    $0x4,%eax
  8008f8:	89 45 14             	mov    %eax,0x14(%ebp)
  8008fb:	8b 45 14             	mov    0x14(%ebp),%eax
  8008fe:	83 e8 04             	sub    $0x4,%eax
  800901:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800903:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800906:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  80090d:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800914:	eb 1f                	jmp    800935 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800916:	83 ec 08             	sub    $0x8,%esp
  800919:	ff 75 e8             	pushl  -0x18(%ebp)
  80091c:	8d 45 14             	lea    0x14(%ebp),%eax
  80091f:	50                   	push   %eax
  800920:	e8 e7 fb ff ff       	call   80050c <getuint>
  800925:	83 c4 10             	add    $0x10,%esp
  800928:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80092b:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  80092e:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800935:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  800939:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80093c:	83 ec 04             	sub    $0x4,%esp
  80093f:	52                   	push   %edx
  800940:	ff 75 e4             	pushl  -0x1c(%ebp)
  800943:	50                   	push   %eax
  800944:	ff 75 f4             	pushl  -0xc(%ebp)
  800947:	ff 75 f0             	pushl  -0x10(%ebp)
  80094a:	ff 75 0c             	pushl  0xc(%ebp)
  80094d:	ff 75 08             	pushl  0x8(%ebp)
  800950:	e8 00 fb ff ff       	call   800455 <printnum>
  800955:	83 c4 20             	add    $0x20,%esp
			break;
  800958:	eb 46                	jmp    8009a0 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  80095a:	83 ec 08             	sub    $0x8,%esp
  80095d:	ff 75 0c             	pushl  0xc(%ebp)
  800960:	53                   	push   %ebx
  800961:	8b 45 08             	mov    0x8(%ebp),%eax
  800964:	ff d0                	call   *%eax
  800966:	83 c4 10             	add    $0x10,%esp
			break;
  800969:	eb 35                	jmp    8009a0 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  80096b:	c6 05 c0 68 81 00 00 	movb   $0x0,0x8168c0
			break;
  800972:	eb 2c                	jmp    8009a0 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800974:	c6 05 c0 68 81 00 01 	movb   $0x1,0x8168c0
			break;
  80097b:	eb 23                	jmp    8009a0 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  80097d:	83 ec 08             	sub    $0x8,%esp
  800980:	ff 75 0c             	pushl  0xc(%ebp)
  800983:	6a 25                	push   $0x25
  800985:	8b 45 08             	mov    0x8(%ebp),%eax
  800988:	ff d0                	call   *%eax
  80098a:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  80098d:	ff 4d 10             	decl   0x10(%ebp)
  800990:	eb 03                	jmp    800995 <vprintfmt+0x3c3>
  800992:	ff 4d 10             	decl   0x10(%ebp)
  800995:	8b 45 10             	mov    0x10(%ebp),%eax
  800998:	48                   	dec    %eax
  800999:	8a 00                	mov    (%eax),%al
  80099b:	3c 25                	cmp    $0x25,%al
  80099d:	75 f3                	jne    800992 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  80099f:	90                   	nop
		}
	}
  8009a0:	e9 35 fc ff ff       	jmp    8005da <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  8009a5:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  8009a6:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8009a9:	5b                   	pop    %ebx
  8009aa:	5e                   	pop    %esi
  8009ab:	5d                   	pop    %ebp
  8009ac:	c3                   	ret    

008009ad <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  8009ad:	55                   	push   %ebp
  8009ae:	89 e5                	mov    %esp,%ebp
  8009b0:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  8009b3:	8d 45 10             	lea    0x10(%ebp),%eax
  8009b6:	83 c0 04             	add    $0x4,%eax
  8009b9:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  8009bc:	8b 45 10             	mov    0x10(%ebp),%eax
  8009bf:	ff 75 f4             	pushl  -0xc(%ebp)
  8009c2:	50                   	push   %eax
  8009c3:	ff 75 0c             	pushl  0xc(%ebp)
  8009c6:	ff 75 08             	pushl  0x8(%ebp)
  8009c9:	e8 04 fc ff ff       	call   8005d2 <vprintfmt>
  8009ce:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  8009d1:	90                   	nop
  8009d2:	c9                   	leave  
  8009d3:	c3                   	ret    

008009d4 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  8009d4:	55                   	push   %ebp
  8009d5:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  8009d7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8009da:	8b 40 08             	mov    0x8(%eax),%eax
  8009dd:	8d 50 01             	lea    0x1(%eax),%edx
  8009e0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8009e3:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  8009e6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8009e9:	8b 10                	mov    (%eax),%edx
  8009eb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8009ee:	8b 40 04             	mov    0x4(%eax),%eax
  8009f1:	39 c2                	cmp    %eax,%edx
  8009f3:	73 12                	jae    800a07 <sprintputch+0x33>
		*b->buf++ = ch;
  8009f5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8009f8:	8b 00                	mov    (%eax),%eax
  8009fa:	8d 48 01             	lea    0x1(%eax),%ecx
  8009fd:	8b 55 0c             	mov    0xc(%ebp),%edx
  800a00:	89 0a                	mov    %ecx,(%edx)
  800a02:	8b 55 08             	mov    0x8(%ebp),%edx
  800a05:	88 10                	mov    %dl,(%eax)
}
  800a07:	90                   	nop
  800a08:	5d                   	pop    %ebp
  800a09:	c3                   	ret    

00800a0a <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800a0a:	55                   	push   %ebp
  800a0b:	89 e5                	mov    %esp,%ebp
  800a0d:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800a10:	8b 45 08             	mov    0x8(%ebp),%eax
  800a13:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800a16:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a19:	8d 50 ff             	lea    -0x1(%eax),%edx
  800a1c:	8b 45 08             	mov    0x8(%ebp),%eax
  800a1f:	01 d0                	add    %edx,%eax
  800a21:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a24:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800a2b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800a2f:	74 06                	je     800a37 <vsnprintf+0x2d>
  800a31:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800a35:	7f 07                	jg     800a3e <vsnprintf+0x34>
		return -E_INVAL;
  800a37:	b8 03 00 00 00       	mov    $0x3,%eax
  800a3c:	eb 20                	jmp    800a5e <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800a3e:	ff 75 14             	pushl  0x14(%ebp)
  800a41:	ff 75 10             	pushl  0x10(%ebp)
  800a44:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800a47:	50                   	push   %eax
  800a48:	68 d4 09 80 00       	push   $0x8009d4
  800a4d:	e8 80 fb ff ff       	call   8005d2 <vprintfmt>
  800a52:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800a55:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800a58:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800a5b:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800a5e:	c9                   	leave  
  800a5f:	c3                   	ret    

00800a60 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800a60:	55                   	push   %ebp
  800a61:	89 e5                	mov    %esp,%ebp
  800a63:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800a66:	8d 45 10             	lea    0x10(%ebp),%eax
  800a69:	83 c0 04             	add    $0x4,%eax
  800a6c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800a6f:	8b 45 10             	mov    0x10(%ebp),%eax
  800a72:	ff 75 f4             	pushl  -0xc(%ebp)
  800a75:	50                   	push   %eax
  800a76:	ff 75 0c             	pushl  0xc(%ebp)
  800a79:	ff 75 08             	pushl  0x8(%ebp)
  800a7c:	e8 89 ff ff ff       	call   800a0a <vsnprintf>
  800a81:	83 c4 10             	add    $0x10,%esp
  800a84:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800a87:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800a8a:	c9                   	leave  
  800a8b:	c3                   	ret    

00800a8c <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800a8c:	55                   	push   %ebp
  800a8d:	89 e5                	mov    %esp,%ebp
  800a8f:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800a92:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800a99:	eb 06                	jmp    800aa1 <strlen+0x15>
		n++;
  800a9b:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800a9e:	ff 45 08             	incl   0x8(%ebp)
  800aa1:	8b 45 08             	mov    0x8(%ebp),%eax
  800aa4:	8a 00                	mov    (%eax),%al
  800aa6:	84 c0                	test   %al,%al
  800aa8:	75 f1                	jne    800a9b <strlen+0xf>
		n++;
	return n;
  800aaa:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800aad:	c9                   	leave  
  800aae:	c3                   	ret    

00800aaf <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800aaf:	55                   	push   %ebp
  800ab0:	89 e5                	mov    %esp,%ebp
  800ab2:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800ab5:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800abc:	eb 09                	jmp    800ac7 <strnlen+0x18>
		n++;
  800abe:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800ac1:	ff 45 08             	incl   0x8(%ebp)
  800ac4:	ff 4d 0c             	decl   0xc(%ebp)
  800ac7:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800acb:	74 09                	je     800ad6 <strnlen+0x27>
  800acd:	8b 45 08             	mov    0x8(%ebp),%eax
  800ad0:	8a 00                	mov    (%eax),%al
  800ad2:	84 c0                	test   %al,%al
  800ad4:	75 e8                	jne    800abe <strnlen+0xf>
		n++;
	return n;
  800ad6:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800ad9:	c9                   	leave  
  800ada:	c3                   	ret    

00800adb <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800adb:	55                   	push   %ebp
  800adc:	89 e5                	mov    %esp,%ebp
  800ade:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800ae1:	8b 45 08             	mov    0x8(%ebp),%eax
  800ae4:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800ae7:	90                   	nop
  800ae8:	8b 45 08             	mov    0x8(%ebp),%eax
  800aeb:	8d 50 01             	lea    0x1(%eax),%edx
  800aee:	89 55 08             	mov    %edx,0x8(%ebp)
  800af1:	8b 55 0c             	mov    0xc(%ebp),%edx
  800af4:	8d 4a 01             	lea    0x1(%edx),%ecx
  800af7:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800afa:	8a 12                	mov    (%edx),%dl
  800afc:	88 10                	mov    %dl,(%eax)
  800afe:	8a 00                	mov    (%eax),%al
  800b00:	84 c0                	test   %al,%al
  800b02:	75 e4                	jne    800ae8 <strcpy+0xd>
		/* do nothing */;
	return ret;
  800b04:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800b07:	c9                   	leave  
  800b08:	c3                   	ret    

00800b09 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800b09:	55                   	push   %ebp
  800b0a:	89 e5                	mov    %esp,%ebp
  800b0c:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800b0f:	8b 45 08             	mov    0x8(%ebp),%eax
  800b12:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800b15:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800b1c:	eb 1f                	jmp    800b3d <strncpy+0x34>
		*dst++ = *src;
  800b1e:	8b 45 08             	mov    0x8(%ebp),%eax
  800b21:	8d 50 01             	lea    0x1(%eax),%edx
  800b24:	89 55 08             	mov    %edx,0x8(%ebp)
  800b27:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b2a:	8a 12                	mov    (%edx),%dl
  800b2c:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800b2e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b31:	8a 00                	mov    (%eax),%al
  800b33:	84 c0                	test   %al,%al
  800b35:	74 03                	je     800b3a <strncpy+0x31>
			src++;
  800b37:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800b3a:	ff 45 fc             	incl   -0x4(%ebp)
  800b3d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800b40:	3b 45 10             	cmp    0x10(%ebp),%eax
  800b43:	72 d9                	jb     800b1e <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800b45:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800b48:	c9                   	leave  
  800b49:	c3                   	ret    

00800b4a <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800b4a:	55                   	push   %ebp
  800b4b:	89 e5                	mov    %esp,%ebp
  800b4d:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800b50:	8b 45 08             	mov    0x8(%ebp),%eax
  800b53:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800b56:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800b5a:	74 30                	je     800b8c <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800b5c:	eb 16                	jmp    800b74 <strlcpy+0x2a>
			*dst++ = *src++;
  800b5e:	8b 45 08             	mov    0x8(%ebp),%eax
  800b61:	8d 50 01             	lea    0x1(%eax),%edx
  800b64:	89 55 08             	mov    %edx,0x8(%ebp)
  800b67:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b6a:	8d 4a 01             	lea    0x1(%edx),%ecx
  800b6d:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800b70:	8a 12                	mov    (%edx),%dl
  800b72:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800b74:	ff 4d 10             	decl   0x10(%ebp)
  800b77:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800b7b:	74 09                	je     800b86 <strlcpy+0x3c>
  800b7d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b80:	8a 00                	mov    (%eax),%al
  800b82:	84 c0                	test   %al,%al
  800b84:	75 d8                	jne    800b5e <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800b86:	8b 45 08             	mov    0x8(%ebp),%eax
  800b89:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800b8c:	8b 55 08             	mov    0x8(%ebp),%edx
  800b8f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800b92:	29 c2                	sub    %eax,%edx
  800b94:	89 d0                	mov    %edx,%eax
}
  800b96:	c9                   	leave  
  800b97:	c3                   	ret    

00800b98 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800b98:	55                   	push   %ebp
  800b99:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800b9b:	eb 06                	jmp    800ba3 <strcmp+0xb>
		p++, q++;
  800b9d:	ff 45 08             	incl   0x8(%ebp)
  800ba0:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800ba3:	8b 45 08             	mov    0x8(%ebp),%eax
  800ba6:	8a 00                	mov    (%eax),%al
  800ba8:	84 c0                	test   %al,%al
  800baa:	74 0e                	je     800bba <strcmp+0x22>
  800bac:	8b 45 08             	mov    0x8(%ebp),%eax
  800baf:	8a 10                	mov    (%eax),%dl
  800bb1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bb4:	8a 00                	mov    (%eax),%al
  800bb6:	38 c2                	cmp    %al,%dl
  800bb8:	74 e3                	je     800b9d <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800bba:	8b 45 08             	mov    0x8(%ebp),%eax
  800bbd:	8a 00                	mov    (%eax),%al
  800bbf:	0f b6 d0             	movzbl %al,%edx
  800bc2:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bc5:	8a 00                	mov    (%eax),%al
  800bc7:	0f b6 c0             	movzbl %al,%eax
  800bca:	29 c2                	sub    %eax,%edx
  800bcc:	89 d0                	mov    %edx,%eax
}
  800bce:	5d                   	pop    %ebp
  800bcf:	c3                   	ret    

00800bd0 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800bd0:	55                   	push   %ebp
  800bd1:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800bd3:	eb 09                	jmp    800bde <strncmp+0xe>
		n--, p++, q++;
  800bd5:	ff 4d 10             	decl   0x10(%ebp)
  800bd8:	ff 45 08             	incl   0x8(%ebp)
  800bdb:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800bde:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800be2:	74 17                	je     800bfb <strncmp+0x2b>
  800be4:	8b 45 08             	mov    0x8(%ebp),%eax
  800be7:	8a 00                	mov    (%eax),%al
  800be9:	84 c0                	test   %al,%al
  800beb:	74 0e                	je     800bfb <strncmp+0x2b>
  800bed:	8b 45 08             	mov    0x8(%ebp),%eax
  800bf0:	8a 10                	mov    (%eax),%dl
  800bf2:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bf5:	8a 00                	mov    (%eax),%al
  800bf7:	38 c2                	cmp    %al,%dl
  800bf9:	74 da                	je     800bd5 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800bfb:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800bff:	75 07                	jne    800c08 <strncmp+0x38>
		return 0;
  800c01:	b8 00 00 00 00       	mov    $0x0,%eax
  800c06:	eb 14                	jmp    800c1c <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800c08:	8b 45 08             	mov    0x8(%ebp),%eax
  800c0b:	8a 00                	mov    (%eax),%al
  800c0d:	0f b6 d0             	movzbl %al,%edx
  800c10:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c13:	8a 00                	mov    (%eax),%al
  800c15:	0f b6 c0             	movzbl %al,%eax
  800c18:	29 c2                	sub    %eax,%edx
  800c1a:	89 d0                	mov    %edx,%eax
}
  800c1c:	5d                   	pop    %ebp
  800c1d:	c3                   	ret    

00800c1e <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800c1e:	55                   	push   %ebp
  800c1f:	89 e5                	mov    %esp,%ebp
  800c21:	83 ec 04             	sub    $0x4,%esp
  800c24:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c27:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800c2a:	eb 12                	jmp    800c3e <strchr+0x20>
		if (*s == c)
  800c2c:	8b 45 08             	mov    0x8(%ebp),%eax
  800c2f:	8a 00                	mov    (%eax),%al
  800c31:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800c34:	75 05                	jne    800c3b <strchr+0x1d>
			return (char *) s;
  800c36:	8b 45 08             	mov    0x8(%ebp),%eax
  800c39:	eb 11                	jmp    800c4c <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800c3b:	ff 45 08             	incl   0x8(%ebp)
  800c3e:	8b 45 08             	mov    0x8(%ebp),%eax
  800c41:	8a 00                	mov    (%eax),%al
  800c43:	84 c0                	test   %al,%al
  800c45:	75 e5                	jne    800c2c <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800c47:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800c4c:	c9                   	leave  
  800c4d:	c3                   	ret    

00800c4e <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800c4e:	55                   	push   %ebp
  800c4f:	89 e5                	mov    %esp,%ebp
  800c51:	83 ec 04             	sub    $0x4,%esp
  800c54:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c57:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800c5a:	eb 0d                	jmp    800c69 <strfind+0x1b>
		if (*s == c)
  800c5c:	8b 45 08             	mov    0x8(%ebp),%eax
  800c5f:	8a 00                	mov    (%eax),%al
  800c61:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800c64:	74 0e                	je     800c74 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800c66:	ff 45 08             	incl   0x8(%ebp)
  800c69:	8b 45 08             	mov    0x8(%ebp),%eax
  800c6c:	8a 00                	mov    (%eax),%al
  800c6e:	84 c0                	test   %al,%al
  800c70:	75 ea                	jne    800c5c <strfind+0xe>
  800c72:	eb 01                	jmp    800c75 <strfind+0x27>
		if (*s == c)
			break;
  800c74:	90                   	nop
	return (char *) s;
  800c75:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800c78:	c9                   	leave  
  800c79:	c3                   	ret    

00800c7a <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800c7a:	55                   	push   %ebp
  800c7b:	89 e5                	mov    %esp,%ebp
  800c7d:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800c80:	8b 45 08             	mov    0x8(%ebp),%eax
  800c83:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800c86:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800c8a:	76 63                	jbe    800cef <memset+0x75>
		uint64 data_block = c;
  800c8c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c8f:	99                   	cltd   
  800c90:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c93:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800c96:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c99:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c9c:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800ca0:	c1 e0 08             	shl    $0x8,%eax
  800ca3:	09 45 f0             	or     %eax,-0x10(%ebp)
  800ca6:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800ca9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800cac:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800caf:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800cb3:	c1 e0 10             	shl    $0x10,%eax
  800cb6:	09 45 f0             	or     %eax,-0x10(%ebp)
  800cb9:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800cbc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800cbf:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800cc2:	89 c2                	mov    %eax,%edx
  800cc4:	b8 00 00 00 00       	mov    $0x0,%eax
  800cc9:	09 45 f0             	or     %eax,-0x10(%ebp)
  800ccc:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800ccf:	eb 18                	jmp    800ce9 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800cd1:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800cd4:	8d 41 08             	lea    0x8(%ecx),%eax
  800cd7:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800cda:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800cdd:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800ce0:	89 01                	mov    %eax,(%ecx)
  800ce2:	89 51 04             	mov    %edx,0x4(%ecx)
  800ce5:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800ce9:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800ced:	77 e2                	ja     800cd1 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800cef:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800cf3:	74 23                	je     800d18 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800cf5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800cf8:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800cfb:	eb 0e                	jmp    800d0b <memset+0x91>
			*p8++ = (uint8)c;
  800cfd:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800d00:	8d 50 01             	lea    0x1(%eax),%edx
  800d03:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800d06:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d09:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800d0b:	8b 45 10             	mov    0x10(%ebp),%eax
  800d0e:	8d 50 ff             	lea    -0x1(%eax),%edx
  800d11:	89 55 10             	mov    %edx,0x10(%ebp)
  800d14:	85 c0                	test   %eax,%eax
  800d16:	75 e5                	jne    800cfd <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800d18:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800d1b:	c9                   	leave  
  800d1c:	c3                   	ret    

00800d1d <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800d1d:	55                   	push   %ebp
  800d1e:	89 e5                	mov    %esp,%ebp
  800d20:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800d23:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d26:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800d29:	8b 45 08             	mov    0x8(%ebp),%eax
  800d2c:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800d2f:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800d33:	76 24                	jbe    800d59 <memcpy+0x3c>
		while(n >= 8){
  800d35:	eb 1c                	jmp    800d53 <memcpy+0x36>
			*d64 = *s64;
  800d37:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d3a:	8b 50 04             	mov    0x4(%eax),%edx
  800d3d:	8b 00                	mov    (%eax),%eax
  800d3f:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  800d42:	89 01                	mov    %eax,(%ecx)
  800d44:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  800d47:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  800d4b:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  800d4f:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  800d53:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800d57:	77 de                	ja     800d37 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  800d59:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800d5d:	74 31                	je     800d90 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  800d5f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d62:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  800d65:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800d68:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  800d6b:	eb 16                	jmp    800d83 <memcpy+0x66>
			*d8++ = *s8++;
  800d6d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d70:	8d 50 01             	lea    0x1(%eax),%edx
  800d73:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800d76:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d79:	8d 4a 01             	lea    0x1(%edx),%ecx
  800d7c:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  800d7f:	8a 12                	mov    (%edx),%dl
  800d81:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  800d83:	8b 45 10             	mov    0x10(%ebp),%eax
  800d86:	8d 50 ff             	lea    -0x1(%eax),%edx
  800d89:	89 55 10             	mov    %edx,0x10(%ebp)
  800d8c:	85 c0                	test   %eax,%eax
  800d8e:	75 dd                	jne    800d6d <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  800d90:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800d93:	c9                   	leave  
  800d94:	c3                   	ret    

00800d95 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  800d95:	55                   	push   %ebp
  800d96:	89 e5                	mov    %esp,%ebp
  800d98:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  800d9b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d9e:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  800da1:	8b 45 08             	mov    0x8(%ebp),%eax
  800da4:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  800da7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800daa:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800dad:	73 50                	jae    800dff <memmove+0x6a>
  800daf:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800db2:	8b 45 10             	mov    0x10(%ebp),%eax
  800db5:	01 d0                	add    %edx,%eax
  800db7:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800dba:	76 43                	jbe    800dff <memmove+0x6a>
		s += n;
  800dbc:	8b 45 10             	mov    0x10(%ebp),%eax
  800dbf:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  800dc2:	8b 45 10             	mov    0x10(%ebp),%eax
  800dc5:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  800dc8:	eb 10                	jmp    800dda <memmove+0x45>
			*--d = *--s;
  800dca:	ff 4d f8             	decl   -0x8(%ebp)
  800dcd:	ff 4d fc             	decl   -0x4(%ebp)
  800dd0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800dd3:	8a 10                	mov    (%eax),%dl
  800dd5:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800dd8:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  800dda:	8b 45 10             	mov    0x10(%ebp),%eax
  800ddd:	8d 50 ff             	lea    -0x1(%eax),%edx
  800de0:	89 55 10             	mov    %edx,0x10(%ebp)
  800de3:	85 c0                	test   %eax,%eax
  800de5:	75 e3                	jne    800dca <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  800de7:	eb 23                	jmp    800e0c <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  800de9:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800dec:	8d 50 01             	lea    0x1(%eax),%edx
  800def:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800df2:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800df5:	8d 4a 01             	lea    0x1(%edx),%ecx
  800df8:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  800dfb:	8a 12                	mov    (%edx),%dl
  800dfd:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  800dff:	8b 45 10             	mov    0x10(%ebp),%eax
  800e02:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e05:	89 55 10             	mov    %edx,0x10(%ebp)
  800e08:	85 c0                	test   %eax,%eax
  800e0a:	75 dd                	jne    800de9 <memmove+0x54>
			*d++ = *s++;

	return dst;
  800e0c:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800e0f:	c9                   	leave  
  800e10:	c3                   	ret    

00800e11 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  800e11:	55                   	push   %ebp
  800e12:	89 e5                	mov    %esp,%ebp
  800e14:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  800e17:	8b 45 08             	mov    0x8(%ebp),%eax
  800e1a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  800e1d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e20:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  800e23:	eb 2a                	jmp    800e4f <memcmp+0x3e>
		if (*s1 != *s2)
  800e25:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e28:	8a 10                	mov    (%eax),%dl
  800e2a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e2d:	8a 00                	mov    (%eax),%al
  800e2f:	38 c2                	cmp    %al,%dl
  800e31:	74 16                	je     800e49 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  800e33:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e36:	8a 00                	mov    (%eax),%al
  800e38:	0f b6 d0             	movzbl %al,%edx
  800e3b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e3e:	8a 00                	mov    (%eax),%al
  800e40:	0f b6 c0             	movzbl %al,%eax
  800e43:	29 c2                	sub    %eax,%edx
  800e45:	89 d0                	mov    %edx,%eax
  800e47:	eb 18                	jmp    800e61 <memcmp+0x50>
		s1++, s2++;
  800e49:	ff 45 fc             	incl   -0x4(%ebp)
  800e4c:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  800e4f:	8b 45 10             	mov    0x10(%ebp),%eax
  800e52:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e55:	89 55 10             	mov    %edx,0x10(%ebp)
  800e58:	85 c0                	test   %eax,%eax
  800e5a:	75 c9                	jne    800e25 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  800e5c:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800e61:	c9                   	leave  
  800e62:	c3                   	ret    

00800e63 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  800e63:	55                   	push   %ebp
  800e64:	89 e5                	mov    %esp,%ebp
  800e66:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  800e69:	8b 55 08             	mov    0x8(%ebp),%edx
  800e6c:	8b 45 10             	mov    0x10(%ebp),%eax
  800e6f:	01 d0                	add    %edx,%eax
  800e71:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  800e74:	eb 15                	jmp    800e8b <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  800e76:	8b 45 08             	mov    0x8(%ebp),%eax
  800e79:	8a 00                	mov    (%eax),%al
  800e7b:	0f b6 d0             	movzbl %al,%edx
  800e7e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e81:	0f b6 c0             	movzbl %al,%eax
  800e84:	39 c2                	cmp    %eax,%edx
  800e86:	74 0d                	je     800e95 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  800e88:	ff 45 08             	incl   0x8(%ebp)
  800e8b:	8b 45 08             	mov    0x8(%ebp),%eax
  800e8e:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  800e91:	72 e3                	jb     800e76 <memfind+0x13>
  800e93:	eb 01                	jmp    800e96 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  800e95:	90                   	nop
	return (void *) s;
  800e96:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800e99:	c9                   	leave  
  800e9a:	c3                   	ret    

00800e9b <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  800e9b:	55                   	push   %ebp
  800e9c:	89 e5                	mov    %esp,%ebp
  800e9e:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  800ea1:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  800ea8:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  800eaf:	eb 03                	jmp    800eb4 <strtol+0x19>
		s++;
  800eb1:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  800eb4:	8b 45 08             	mov    0x8(%ebp),%eax
  800eb7:	8a 00                	mov    (%eax),%al
  800eb9:	3c 20                	cmp    $0x20,%al
  800ebb:	74 f4                	je     800eb1 <strtol+0x16>
  800ebd:	8b 45 08             	mov    0x8(%ebp),%eax
  800ec0:	8a 00                	mov    (%eax),%al
  800ec2:	3c 09                	cmp    $0x9,%al
  800ec4:	74 eb                	je     800eb1 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  800ec6:	8b 45 08             	mov    0x8(%ebp),%eax
  800ec9:	8a 00                	mov    (%eax),%al
  800ecb:	3c 2b                	cmp    $0x2b,%al
  800ecd:	75 05                	jne    800ed4 <strtol+0x39>
		s++;
  800ecf:	ff 45 08             	incl   0x8(%ebp)
  800ed2:	eb 13                	jmp    800ee7 <strtol+0x4c>
	else if (*s == '-')
  800ed4:	8b 45 08             	mov    0x8(%ebp),%eax
  800ed7:	8a 00                	mov    (%eax),%al
  800ed9:	3c 2d                	cmp    $0x2d,%al
  800edb:	75 0a                	jne    800ee7 <strtol+0x4c>
		s++, neg = 1;
  800edd:	ff 45 08             	incl   0x8(%ebp)
  800ee0:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  800ee7:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800eeb:	74 06                	je     800ef3 <strtol+0x58>
  800eed:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  800ef1:	75 20                	jne    800f13 <strtol+0x78>
  800ef3:	8b 45 08             	mov    0x8(%ebp),%eax
  800ef6:	8a 00                	mov    (%eax),%al
  800ef8:	3c 30                	cmp    $0x30,%al
  800efa:	75 17                	jne    800f13 <strtol+0x78>
  800efc:	8b 45 08             	mov    0x8(%ebp),%eax
  800eff:	40                   	inc    %eax
  800f00:	8a 00                	mov    (%eax),%al
  800f02:	3c 78                	cmp    $0x78,%al
  800f04:	75 0d                	jne    800f13 <strtol+0x78>
		s += 2, base = 16;
  800f06:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  800f0a:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  800f11:	eb 28                	jmp    800f3b <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  800f13:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f17:	75 15                	jne    800f2e <strtol+0x93>
  800f19:	8b 45 08             	mov    0x8(%ebp),%eax
  800f1c:	8a 00                	mov    (%eax),%al
  800f1e:	3c 30                	cmp    $0x30,%al
  800f20:	75 0c                	jne    800f2e <strtol+0x93>
		s++, base = 8;
  800f22:	ff 45 08             	incl   0x8(%ebp)
  800f25:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  800f2c:	eb 0d                	jmp    800f3b <strtol+0xa0>
	else if (base == 0)
  800f2e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f32:	75 07                	jne    800f3b <strtol+0xa0>
		base = 10;
  800f34:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  800f3b:	8b 45 08             	mov    0x8(%ebp),%eax
  800f3e:	8a 00                	mov    (%eax),%al
  800f40:	3c 2f                	cmp    $0x2f,%al
  800f42:	7e 19                	jle    800f5d <strtol+0xc2>
  800f44:	8b 45 08             	mov    0x8(%ebp),%eax
  800f47:	8a 00                	mov    (%eax),%al
  800f49:	3c 39                	cmp    $0x39,%al
  800f4b:	7f 10                	jg     800f5d <strtol+0xc2>
			dig = *s - '0';
  800f4d:	8b 45 08             	mov    0x8(%ebp),%eax
  800f50:	8a 00                	mov    (%eax),%al
  800f52:	0f be c0             	movsbl %al,%eax
  800f55:	83 e8 30             	sub    $0x30,%eax
  800f58:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800f5b:	eb 42                	jmp    800f9f <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  800f5d:	8b 45 08             	mov    0x8(%ebp),%eax
  800f60:	8a 00                	mov    (%eax),%al
  800f62:	3c 60                	cmp    $0x60,%al
  800f64:	7e 19                	jle    800f7f <strtol+0xe4>
  800f66:	8b 45 08             	mov    0x8(%ebp),%eax
  800f69:	8a 00                	mov    (%eax),%al
  800f6b:	3c 7a                	cmp    $0x7a,%al
  800f6d:	7f 10                	jg     800f7f <strtol+0xe4>
			dig = *s - 'a' + 10;
  800f6f:	8b 45 08             	mov    0x8(%ebp),%eax
  800f72:	8a 00                	mov    (%eax),%al
  800f74:	0f be c0             	movsbl %al,%eax
  800f77:	83 e8 57             	sub    $0x57,%eax
  800f7a:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800f7d:	eb 20                	jmp    800f9f <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  800f7f:	8b 45 08             	mov    0x8(%ebp),%eax
  800f82:	8a 00                	mov    (%eax),%al
  800f84:	3c 40                	cmp    $0x40,%al
  800f86:	7e 39                	jle    800fc1 <strtol+0x126>
  800f88:	8b 45 08             	mov    0x8(%ebp),%eax
  800f8b:	8a 00                	mov    (%eax),%al
  800f8d:	3c 5a                	cmp    $0x5a,%al
  800f8f:	7f 30                	jg     800fc1 <strtol+0x126>
			dig = *s - 'A' + 10;
  800f91:	8b 45 08             	mov    0x8(%ebp),%eax
  800f94:	8a 00                	mov    (%eax),%al
  800f96:	0f be c0             	movsbl %al,%eax
  800f99:	83 e8 37             	sub    $0x37,%eax
  800f9c:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  800f9f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800fa2:	3b 45 10             	cmp    0x10(%ebp),%eax
  800fa5:	7d 19                	jge    800fc0 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  800fa7:	ff 45 08             	incl   0x8(%ebp)
  800faa:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800fad:	0f af 45 10          	imul   0x10(%ebp),%eax
  800fb1:	89 c2                	mov    %eax,%edx
  800fb3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800fb6:	01 d0                	add    %edx,%eax
  800fb8:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  800fbb:	e9 7b ff ff ff       	jmp    800f3b <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  800fc0:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  800fc1:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800fc5:	74 08                	je     800fcf <strtol+0x134>
		*endptr = (char *) s;
  800fc7:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fca:	8b 55 08             	mov    0x8(%ebp),%edx
  800fcd:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  800fcf:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  800fd3:	74 07                	je     800fdc <strtol+0x141>
  800fd5:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800fd8:	f7 d8                	neg    %eax
  800fda:	eb 03                	jmp    800fdf <strtol+0x144>
  800fdc:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800fdf:	c9                   	leave  
  800fe0:	c3                   	ret    

00800fe1 <ltostr>:

void
ltostr(long value, char *str)
{
  800fe1:	55                   	push   %ebp
  800fe2:	89 e5                	mov    %esp,%ebp
  800fe4:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  800fe7:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  800fee:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  800ff5:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800ff9:	79 13                	jns    80100e <ltostr+0x2d>
	{
		neg = 1;
  800ffb:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801002:	8b 45 0c             	mov    0xc(%ebp),%eax
  801005:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801008:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  80100b:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  80100e:	8b 45 08             	mov    0x8(%ebp),%eax
  801011:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801016:	99                   	cltd   
  801017:	f7 f9                	idiv   %ecx
  801019:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  80101c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80101f:	8d 50 01             	lea    0x1(%eax),%edx
  801022:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801025:	89 c2                	mov    %eax,%edx
  801027:	8b 45 0c             	mov    0xc(%ebp),%eax
  80102a:	01 d0                	add    %edx,%eax
  80102c:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80102f:	83 c2 30             	add    $0x30,%edx
  801032:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801034:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801037:	b8 67 66 66 66       	mov    $0x66666667,%eax
  80103c:	f7 e9                	imul   %ecx
  80103e:	c1 fa 02             	sar    $0x2,%edx
  801041:	89 c8                	mov    %ecx,%eax
  801043:	c1 f8 1f             	sar    $0x1f,%eax
  801046:	29 c2                	sub    %eax,%edx
  801048:	89 d0                	mov    %edx,%eax
  80104a:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  80104d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801051:	75 bb                	jne    80100e <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801053:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  80105a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80105d:	48                   	dec    %eax
  80105e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801061:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801065:	74 3d                	je     8010a4 <ltostr+0xc3>
		start = 1 ;
  801067:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  80106e:	eb 34                	jmp    8010a4 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801070:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801073:	8b 45 0c             	mov    0xc(%ebp),%eax
  801076:	01 d0                	add    %edx,%eax
  801078:	8a 00                	mov    (%eax),%al
  80107a:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  80107d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801080:	8b 45 0c             	mov    0xc(%ebp),%eax
  801083:	01 c2                	add    %eax,%edx
  801085:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801088:	8b 45 0c             	mov    0xc(%ebp),%eax
  80108b:	01 c8                	add    %ecx,%eax
  80108d:	8a 00                	mov    (%eax),%al
  80108f:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801091:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801094:	8b 45 0c             	mov    0xc(%ebp),%eax
  801097:	01 c2                	add    %eax,%edx
  801099:	8a 45 eb             	mov    -0x15(%ebp),%al
  80109c:	88 02                	mov    %al,(%edx)
		start++ ;
  80109e:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8010a1:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8010a4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8010a7:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8010aa:	7c c4                	jl     801070 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  8010ac:	8b 55 f8             	mov    -0x8(%ebp),%edx
  8010af:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010b2:	01 d0                	add    %edx,%eax
  8010b4:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  8010b7:	90                   	nop
  8010b8:	c9                   	leave  
  8010b9:	c3                   	ret    

008010ba <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  8010ba:	55                   	push   %ebp
  8010bb:	89 e5                	mov    %esp,%ebp
  8010bd:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  8010c0:	ff 75 08             	pushl  0x8(%ebp)
  8010c3:	e8 c4 f9 ff ff       	call   800a8c <strlen>
  8010c8:	83 c4 04             	add    $0x4,%esp
  8010cb:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  8010ce:	ff 75 0c             	pushl  0xc(%ebp)
  8010d1:	e8 b6 f9 ff ff       	call   800a8c <strlen>
  8010d6:	83 c4 04             	add    $0x4,%esp
  8010d9:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  8010dc:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8010e3:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8010ea:	eb 17                	jmp    801103 <strcconcat+0x49>
		final[s] = str1[s] ;
  8010ec:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8010ef:	8b 45 10             	mov    0x10(%ebp),%eax
  8010f2:	01 c2                	add    %eax,%edx
  8010f4:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8010f7:	8b 45 08             	mov    0x8(%ebp),%eax
  8010fa:	01 c8                	add    %ecx,%eax
  8010fc:	8a 00                	mov    (%eax),%al
  8010fe:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801100:	ff 45 fc             	incl   -0x4(%ebp)
  801103:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801106:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801109:	7c e1                	jl     8010ec <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  80110b:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801112:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801119:	eb 1f                	jmp    80113a <strcconcat+0x80>
		final[s++] = str2[i] ;
  80111b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80111e:	8d 50 01             	lea    0x1(%eax),%edx
  801121:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801124:	89 c2                	mov    %eax,%edx
  801126:	8b 45 10             	mov    0x10(%ebp),%eax
  801129:	01 c2                	add    %eax,%edx
  80112b:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80112e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801131:	01 c8                	add    %ecx,%eax
  801133:	8a 00                	mov    (%eax),%al
  801135:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801137:	ff 45 f8             	incl   -0x8(%ebp)
  80113a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80113d:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801140:	7c d9                	jl     80111b <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801142:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801145:	8b 45 10             	mov    0x10(%ebp),%eax
  801148:	01 d0                	add    %edx,%eax
  80114a:	c6 00 00             	movb   $0x0,(%eax)
}
  80114d:	90                   	nop
  80114e:	c9                   	leave  
  80114f:	c3                   	ret    

00801150 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801150:	55                   	push   %ebp
  801151:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801153:	8b 45 14             	mov    0x14(%ebp),%eax
  801156:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  80115c:	8b 45 14             	mov    0x14(%ebp),%eax
  80115f:	8b 00                	mov    (%eax),%eax
  801161:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801168:	8b 45 10             	mov    0x10(%ebp),%eax
  80116b:	01 d0                	add    %edx,%eax
  80116d:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801173:	eb 0c                	jmp    801181 <strsplit+0x31>
			*string++ = 0;
  801175:	8b 45 08             	mov    0x8(%ebp),%eax
  801178:	8d 50 01             	lea    0x1(%eax),%edx
  80117b:	89 55 08             	mov    %edx,0x8(%ebp)
  80117e:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801181:	8b 45 08             	mov    0x8(%ebp),%eax
  801184:	8a 00                	mov    (%eax),%al
  801186:	84 c0                	test   %al,%al
  801188:	74 18                	je     8011a2 <strsplit+0x52>
  80118a:	8b 45 08             	mov    0x8(%ebp),%eax
  80118d:	8a 00                	mov    (%eax),%al
  80118f:	0f be c0             	movsbl %al,%eax
  801192:	50                   	push   %eax
  801193:	ff 75 0c             	pushl  0xc(%ebp)
  801196:	e8 83 fa ff ff       	call   800c1e <strchr>
  80119b:	83 c4 08             	add    $0x8,%esp
  80119e:	85 c0                	test   %eax,%eax
  8011a0:	75 d3                	jne    801175 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  8011a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8011a5:	8a 00                	mov    (%eax),%al
  8011a7:	84 c0                	test   %al,%al
  8011a9:	74 5a                	je     801205 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  8011ab:	8b 45 14             	mov    0x14(%ebp),%eax
  8011ae:	8b 00                	mov    (%eax),%eax
  8011b0:	83 f8 0f             	cmp    $0xf,%eax
  8011b3:	75 07                	jne    8011bc <strsplit+0x6c>
		{
			return 0;
  8011b5:	b8 00 00 00 00       	mov    $0x0,%eax
  8011ba:	eb 66                	jmp    801222 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  8011bc:	8b 45 14             	mov    0x14(%ebp),%eax
  8011bf:	8b 00                	mov    (%eax),%eax
  8011c1:	8d 48 01             	lea    0x1(%eax),%ecx
  8011c4:	8b 55 14             	mov    0x14(%ebp),%edx
  8011c7:	89 0a                	mov    %ecx,(%edx)
  8011c9:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8011d0:	8b 45 10             	mov    0x10(%ebp),%eax
  8011d3:	01 c2                	add    %eax,%edx
  8011d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8011d8:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  8011da:	eb 03                	jmp    8011df <strsplit+0x8f>
			string++;
  8011dc:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  8011df:	8b 45 08             	mov    0x8(%ebp),%eax
  8011e2:	8a 00                	mov    (%eax),%al
  8011e4:	84 c0                	test   %al,%al
  8011e6:	74 8b                	je     801173 <strsplit+0x23>
  8011e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8011eb:	8a 00                	mov    (%eax),%al
  8011ed:	0f be c0             	movsbl %al,%eax
  8011f0:	50                   	push   %eax
  8011f1:	ff 75 0c             	pushl  0xc(%ebp)
  8011f4:	e8 25 fa ff ff       	call   800c1e <strchr>
  8011f9:	83 c4 08             	add    $0x8,%esp
  8011fc:	85 c0                	test   %eax,%eax
  8011fe:	74 dc                	je     8011dc <strsplit+0x8c>
			string++;
	}
  801200:	e9 6e ff ff ff       	jmp    801173 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801205:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801206:	8b 45 14             	mov    0x14(%ebp),%eax
  801209:	8b 00                	mov    (%eax),%eax
  80120b:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801212:	8b 45 10             	mov    0x10(%ebp),%eax
  801215:	01 d0                	add    %edx,%eax
  801217:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  80121d:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801222:	c9                   	leave  
  801223:	c3                   	ret    

00801224 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801224:	55                   	push   %ebp
  801225:	89 e5                	mov    %esp,%ebp
  801227:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  80122a:	8b 45 08             	mov    0x8(%ebp),%eax
  80122d:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801230:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801237:	eb 4a                	jmp    801283 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801239:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80123c:	8b 45 08             	mov    0x8(%ebp),%eax
  80123f:	01 c2                	add    %eax,%edx
  801241:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801244:	8b 45 0c             	mov    0xc(%ebp),%eax
  801247:	01 c8                	add    %ecx,%eax
  801249:	8a 00                	mov    (%eax),%al
  80124b:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  80124d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801250:	8b 45 0c             	mov    0xc(%ebp),%eax
  801253:	01 d0                	add    %edx,%eax
  801255:	8a 00                	mov    (%eax),%al
  801257:	3c 40                	cmp    $0x40,%al
  801259:	7e 25                	jle    801280 <str2lower+0x5c>
  80125b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80125e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801261:	01 d0                	add    %edx,%eax
  801263:	8a 00                	mov    (%eax),%al
  801265:	3c 5a                	cmp    $0x5a,%al
  801267:	7f 17                	jg     801280 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801269:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80126c:	8b 45 08             	mov    0x8(%ebp),%eax
  80126f:	01 d0                	add    %edx,%eax
  801271:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801274:	8b 55 08             	mov    0x8(%ebp),%edx
  801277:	01 ca                	add    %ecx,%edx
  801279:	8a 12                	mov    (%edx),%dl
  80127b:	83 c2 20             	add    $0x20,%edx
  80127e:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801280:	ff 45 fc             	incl   -0x4(%ebp)
  801283:	ff 75 0c             	pushl  0xc(%ebp)
  801286:	e8 01 f8 ff ff       	call   800a8c <strlen>
  80128b:	83 c4 04             	add    $0x4,%esp
  80128e:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801291:	7f a6                	jg     801239 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801293:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801296:	c9                   	leave  
  801297:	c3                   	ret    

00801298 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801298:	55                   	push   %ebp
  801299:	89 e5                	mov    %esp,%ebp
  80129b:	57                   	push   %edi
  80129c:	56                   	push   %esi
  80129d:	53                   	push   %ebx
  80129e:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8012a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8012a4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8012a7:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8012aa:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8012ad:	8b 7d 18             	mov    0x18(%ebp),%edi
  8012b0:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8012b3:	cd 30                	int    $0x30
  8012b5:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8012b8:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8012bb:	83 c4 10             	add    $0x10,%esp
  8012be:	5b                   	pop    %ebx
  8012bf:	5e                   	pop    %esi
  8012c0:	5f                   	pop    %edi
  8012c1:	5d                   	pop    %ebp
  8012c2:	c3                   	ret    

008012c3 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  8012c3:	55                   	push   %ebp
  8012c4:	89 e5                	mov    %esp,%ebp
  8012c6:	83 ec 04             	sub    $0x4,%esp
  8012c9:	8b 45 10             	mov    0x10(%ebp),%eax
  8012cc:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  8012cf:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8012d2:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8012d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8012d9:	6a 00                	push   $0x0
  8012db:	51                   	push   %ecx
  8012dc:	52                   	push   %edx
  8012dd:	ff 75 0c             	pushl  0xc(%ebp)
  8012e0:	50                   	push   %eax
  8012e1:	6a 00                	push   $0x0
  8012e3:	e8 b0 ff ff ff       	call   801298 <syscall>
  8012e8:	83 c4 18             	add    $0x18,%esp
}
  8012eb:	90                   	nop
  8012ec:	c9                   	leave  
  8012ed:	c3                   	ret    

008012ee <sys_cgetc>:

int
sys_cgetc(void)
{
  8012ee:	55                   	push   %ebp
  8012ef:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8012f1:	6a 00                	push   $0x0
  8012f3:	6a 00                	push   $0x0
  8012f5:	6a 00                	push   $0x0
  8012f7:	6a 00                	push   $0x0
  8012f9:	6a 00                	push   $0x0
  8012fb:	6a 02                	push   $0x2
  8012fd:	e8 96 ff ff ff       	call   801298 <syscall>
  801302:	83 c4 18             	add    $0x18,%esp
}
  801305:	c9                   	leave  
  801306:	c3                   	ret    

00801307 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801307:	55                   	push   %ebp
  801308:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  80130a:	6a 00                	push   $0x0
  80130c:	6a 00                	push   $0x0
  80130e:	6a 00                	push   $0x0
  801310:	6a 00                	push   $0x0
  801312:	6a 00                	push   $0x0
  801314:	6a 03                	push   $0x3
  801316:	e8 7d ff ff ff       	call   801298 <syscall>
  80131b:	83 c4 18             	add    $0x18,%esp
}
  80131e:	90                   	nop
  80131f:	c9                   	leave  
  801320:	c3                   	ret    

00801321 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801321:	55                   	push   %ebp
  801322:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801324:	6a 00                	push   $0x0
  801326:	6a 00                	push   $0x0
  801328:	6a 00                	push   $0x0
  80132a:	6a 00                	push   $0x0
  80132c:	6a 00                	push   $0x0
  80132e:	6a 04                	push   $0x4
  801330:	e8 63 ff ff ff       	call   801298 <syscall>
  801335:	83 c4 18             	add    $0x18,%esp
}
  801338:	90                   	nop
  801339:	c9                   	leave  
  80133a:	c3                   	ret    

0080133b <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  80133b:	55                   	push   %ebp
  80133c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  80133e:	8b 55 0c             	mov    0xc(%ebp),%edx
  801341:	8b 45 08             	mov    0x8(%ebp),%eax
  801344:	6a 00                	push   $0x0
  801346:	6a 00                	push   $0x0
  801348:	6a 00                	push   $0x0
  80134a:	52                   	push   %edx
  80134b:	50                   	push   %eax
  80134c:	6a 08                	push   $0x8
  80134e:	e8 45 ff ff ff       	call   801298 <syscall>
  801353:	83 c4 18             	add    $0x18,%esp
}
  801356:	c9                   	leave  
  801357:	c3                   	ret    

00801358 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801358:	55                   	push   %ebp
  801359:	89 e5                	mov    %esp,%ebp
  80135b:	56                   	push   %esi
  80135c:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  80135d:	8b 75 18             	mov    0x18(%ebp),%esi
  801360:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801363:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801366:	8b 55 0c             	mov    0xc(%ebp),%edx
  801369:	8b 45 08             	mov    0x8(%ebp),%eax
  80136c:	56                   	push   %esi
  80136d:	53                   	push   %ebx
  80136e:	51                   	push   %ecx
  80136f:	52                   	push   %edx
  801370:	50                   	push   %eax
  801371:	6a 09                	push   $0x9
  801373:	e8 20 ff ff ff       	call   801298 <syscall>
  801378:	83 c4 18             	add    $0x18,%esp
}
  80137b:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80137e:	5b                   	pop    %ebx
  80137f:	5e                   	pop    %esi
  801380:	5d                   	pop    %ebp
  801381:	c3                   	ret    

00801382 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801382:	55                   	push   %ebp
  801383:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801385:	6a 00                	push   $0x0
  801387:	6a 00                	push   $0x0
  801389:	6a 00                	push   $0x0
  80138b:	6a 00                	push   $0x0
  80138d:	ff 75 08             	pushl  0x8(%ebp)
  801390:	6a 0a                	push   $0xa
  801392:	e8 01 ff ff ff       	call   801298 <syscall>
  801397:	83 c4 18             	add    $0x18,%esp
}
  80139a:	c9                   	leave  
  80139b:	c3                   	ret    

0080139c <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  80139c:	55                   	push   %ebp
  80139d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  80139f:	6a 00                	push   $0x0
  8013a1:	6a 00                	push   $0x0
  8013a3:	6a 00                	push   $0x0
  8013a5:	ff 75 0c             	pushl  0xc(%ebp)
  8013a8:	ff 75 08             	pushl  0x8(%ebp)
  8013ab:	6a 0b                	push   $0xb
  8013ad:	e8 e6 fe ff ff       	call   801298 <syscall>
  8013b2:	83 c4 18             	add    $0x18,%esp
}
  8013b5:	c9                   	leave  
  8013b6:	c3                   	ret    

008013b7 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8013b7:	55                   	push   %ebp
  8013b8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8013ba:	6a 00                	push   $0x0
  8013bc:	6a 00                	push   $0x0
  8013be:	6a 00                	push   $0x0
  8013c0:	6a 00                	push   $0x0
  8013c2:	6a 00                	push   $0x0
  8013c4:	6a 0c                	push   $0xc
  8013c6:	e8 cd fe ff ff       	call   801298 <syscall>
  8013cb:	83 c4 18             	add    $0x18,%esp
}
  8013ce:	c9                   	leave  
  8013cf:	c3                   	ret    

008013d0 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8013d0:	55                   	push   %ebp
  8013d1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8013d3:	6a 00                	push   $0x0
  8013d5:	6a 00                	push   $0x0
  8013d7:	6a 00                	push   $0x0
  8013d9:	6a 00                	push   $0x0
  8013db:	6a 00                	push   $0x0
  8013dd:	6a 0d                	push   $0xd
  8013df:	e8 b4 fe ff ff       	call   801298 <syscall>
  8013e4:	83 c4 18             	add    $0x18,%esp
}
  8013e7:	c9                   	leave  
  8013e8:	c3                   	ret    

008013e9 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  8013e9:	55                   	push   %ebp
  8013ea:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  8013ec:	6a 00                	push   $0x0
  8013ee:	6a 00                	push   $0x0
  8013f0:	6a 00                	push   $0x0
  8013f2:	6a 00                	push   $0x0
  8013f4:	6a 00                	push   $0x0
  8013f6:	6a 0e                	push   $0xe
  8013f8:	e8 9b fe ff ff       	call   801298 <syscall>
  8013fd:	83 c4 18             	add    $0x18,%esp
}
  801400:	c9                   	leave  
  801401:	c3                   	ret    

00801402 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801402:	55                   	push   %ebp
  801403:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801405:	6a 00                	push   $0x0
  801407:	6a 00                	push   $0x0
  801409:	6a 00                	push   $0x0
  80140b:	6a 00                	push   $0x0
  80140d:	6a 00                	push   $0x0
  80140f:	6a 0f                	push   $0xf
  801411:	e8 82 fe ff ff       	call   801298 <syscall>
  801416:	83 c4 18             	add    $0x18,%esp
}
  801419:	c9                   	leave  
  80141a:	c3                   	ret    

0080141b <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  80141b:	55                   	push   %ebp
  80141c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  80141e:	6a 00                	push   $0x0
  801420:	6a 00                	push   $0x0
  801422:	6a 00                	push   $0x0
  801424:	6a 00                	push   $0x0
  801426:	ff 75 08             	pushl  0x8(%ebp)
  801429:	6a 10                	push   $0x10
  80142b:	e8 68 fe ff ff       	call   801298 <syscall>
  801430:	83 c4 18             	add    $0x18,%esp
}
  801433:	c9                   	leave  
  801434:	c3                   	ret    

00801435 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801435:	55                   	push   %ebp
  801436:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801438:	6a 00                	push   $0x0
  80143a:	6a 00                	push   $0x0
  80143c:	6a 00                	push   $0x0
  80143e:	6a 00                	push   $0x0
  801440:	6a 00                	push   $0x0
  801442:	6a 11                	push   $0x11
  801444:	e8 4f fe ff ff       	call   801298 <syscall>
  801449:	83 c4 18             	add    $0x18,%esp
}
  80144c:	90                   	nop
  80144d:	c9                   	leave  
  80144e:	c3                   	ret    

0080144f <sys_cputc>:

void
sys_cputc(const char c)
{
  80144f:	55                   	push   %ebp
  801450:	89 e5                	mov    %esp,%ebp
  801452:	83 ec 04             	sub    $0x4,%esp
  801455:	8b 45 08             	mov    0x8(%ebp),%eax
  801458:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  80145b:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80145f:	6a 00                	push   $0x0
  801461:	6a 00                	push   $0x0
  801463:	6a 00                	push   $0x0
  801465:	6a 00                	push   $0x0
  801467:	50                   	push   %eax
  801468:	6a 01                	push   $0x1
  80146a:	e8 29 fe ff ff       	call   801298 <syscall>
  80146f:	83 c4 18             	add    $0x18,%esp
}
  801472:	90                   	nop
  801473:	c9                   	leave  
  801474:	c3                   	ret    

00801475 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801475:	55                   	push   %ebp
  801476:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801478:	6a 00                	push   $0x0
  80147a:	6a 00                	push   $0x0
  80147c:	6a 00                	push   $0x0
  80147e:	6a 00                	push   $0x0
  801480:	6a 00                	push   $0x0
  801482:	6a 14                	push   $0x14
  801484:	e8 0f fe ff ff       	call   801298 <syscall>
  801489:	83 c4 18             	add    $0x18,%esp
}
  80148c:	90                   	nop
  80148d:	c9                   	leave  
  80148e:	c3                   	ret    

0080148f <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  80148f:	55                   	push   %ebp
  801490:	89 e5                	mov    %esp,%ebp
  801492:	83 ec 04             	sub    $0x4,%esp
  801495:	8b 45 10             	mov    0x10(%ebp),%eax
  801498:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  80149b:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80149e:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8014a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8014a5:	6a 00                	push   $0x0
  8014a7:	51                   	push   %ecx
  8014a8:	52                   	push   %edx
  8014a9:	ff 75 0c             	pushl  0xc(%ebp)
  8014ac:	50                   	push   %eax
  8014ad:	6a 15                	push   $0x15
  8014af:	e8 e4 fd ff ff       	call   801298 <syscall>
  8014b4:	83 c4 18             	add    $0x18,%esp
}
  8014b7:	c9                   	leave  
  8014b8:	c3                   	ret    

008014b9 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8014b9:	55                   	push   %ebp
  8014ba:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8014bc:	8b 55 10             	mov    0x10(%ebp),%edx
  8014bf:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014c2:	6a 00                	push   $0x0
  8014c4:	6a 00                	push   $0x0
  8014c6:	52                   	push   %edx
  8014c7:	50                   	push   %eax
  8014c8:	ff 75 08             	pushl  0x8(%ebp)
  8014cb:	6a 16                	push   $0x16
  8014cd:	e8 c6 fd ff ff       	call   801298 <syscall>
  8014d2:	83 c4 18             	add    $0x18,%esp
}
  8014d5:	c9                   	leave  
  8014d6:	c3                   	ret    

008014d7 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8014d7:	55                   	push   %ebp
  8014d8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8014da:	8b 55 0c             	mov    0xc(%ebp),%edx
  8014dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8014e0:	6a 00                	push   $0x0
  8014e2:	6a 00                	push   $0x0
  8014e4:	6a 00                	push   $0x0
  8014e6:	52                   	push   %edx
  8014e7:	50                   	push   %eax
  8014e8:	6a 17                	push   $0x17
  8014ea:	e8 a9 fd ff ff       	call   801298 <syscall>
  8014ef:	83 c4 18             	add    $0x18,%esp
}
  8014f2:	c9                   	leave  
  8014f3:	c3                   	ret    

008014f4 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  8014f4:	55                   	push   %ebp
  8014f5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8014f7:	8b 55 0c             	mov    0xc(%ebp),%edx
  8014fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8014fd:	6a 00                	push   $0x0
  8014ff:	6a 00                	push   $0x0
  801501:	6a 00                	push   $0x0
  801503:	52                   	push   %edx
  801504:	50                   	push   %eax
  801505:	6a 18                	push   $0x18
  801507:	e8 8c fd ff ff       	call   801298 <syscall>
  80150c:	83 c4 18             	add    $0x18,%esp
}
  80150f:	c9                   	leave  
  801510:	c3                   	ret    

00801511 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801511:	55                   	push   %ebp
  801512:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801514:	8b 45 08             	mov    0x8(%ebp),%eax
  801517:	6a 00                	push   $0x0
  801519:	ff 75 14             	pushl  0x14(%ebp)
  80151c:	ff 75 10             	pushl  0x10(%ebp)
  80151f:	ff 75 0c             	pushl  0xc(%ebp)
  801522:	50                   	push   %eax
  801523:	6a 19                	push   $0x19
  801525:	e8 6e fd ff ff       	call   801298 <syscall>
  80152a:	83 c4 18             	add    $0x18,%esp
}
  80152d:	c9                   	leave  
  80152e:	c3                   	ret    

0080152f <sys_run_env>:

void sys_run_env(int32 envId)
{
  80152f:	55                   	push   %ebp
  801530:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801532:	8b 45 08             	mov    0x8(%ebp),%eax
  801535:	6a 00                	push   $0x0
  801537:	6a 00                	push   $0x0
  801539:	6a 00                	push   $0x0
  80153b:	6a 00                	push   $0x0
  80153d:	50                   	push   %eax
  80153e:	6a 1a                	push   $0x1a
  801540:	e8 53 fd ff ff       	call   801298 <syscall>
  801545:	83 c4 18             	add    $0x18,%esp
}
  801548:	90                   	nop
  801549:	c9                   	leave  
  80154a:	c3                   	ret    

0080154b <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  80154b:	55                   	push   %ebp
  80154c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  80154e:	8b 45 08             	mov    0x8(%ebp),%eax
  801551:	6a 00                	push   $0x0
  801553:	6a 00                	push   $0x0
  801555:	6a 00                	push   $0x0
  801557:	6a 00                	push   $0x0
  801559:	50                   	push   %eax
  80155a:	6a 1b                	push   $0x1b
  80155c:	e8 37 fd ff ff       	call   801298 <syscall>
  801561:	83 c4 18             	add    $0x18,%esp
}
  801564:	c9                   	leave  
  801565:	c3                   	ret    

00801566 <sys_getenvid>:

int32 sys_getenvid(void)
{
  801566:	55                   	push   %ebp
  801567:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  801569:	6a 00                	push   $0x0
  80156b:	6a 00                	push   $0x0
  80156d:	6a 00                	push   $0x0
  80156f:	6a 00                	push   $0x0
  801571:	6a 00                	push   $0x0
  801573:	6a 05                	push   $0x5
  801575:	e8 1e fd ff ff       	call   801298 <syscall>
  80157a:	83 c4 18             	add    $0x18,%esp
}
  80157d:	c9                   	leave  
  80157e:	c3                   	ret    

0080157f <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  80157f:	55                   	push   %ebp
  801580:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801582:	6a 00                	push   $0x0
  801584:	6a 00                	push   $0x0
  801586:	6a 00                	push   $0x0
  801588:	6a 00                	push   $0x0
  80158a:	6a 00                	push   $0x0
  80158c:	6a 06                	push   $0x6
  80158e:	e8 05 fd ff ff       	call   801298 <syscall>
  801593:	83 c4 18             	add    $0x18,%esp
}
  801596:	c9                   	leave  
  801597:	c3                   	ret    

00801598 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801598:	55                   	push   %ebp
  801599:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  80159b:	6a 00                	push   $0x0
  80159d:	6a 00                	push   $0x0
  80159f:	6a 00                	push   $0x0
  8015a1:	6a 00                	push   $0x0
  8015a3:	6a 00                	push   $0x0
  8015a5:	6a 07                	push   $0x7
  8015a7:	e8 ec fc ff ff       	call   801298 <syscall>
  8015ac:	83 c4 18             	add    $0x18,%esp
}
  8015af:	c9                   	leave  
  8015b0:	c3                   	ret    

008015b1 <sys_exit_env>:


void sys_exit_env(void)
{
  8015b1:	55                   	push   %ebp
  8015b2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8015b4:	6a 00                	push   $0x0
  8015b6:	6a 00                	push   $0x0
  8015b8:	6a 00                	push   $0x0
  8015ba:	6a 00                	push   $0x0
  8015bc:	6a 00                	push   $0x0
  8015be:	6a 1c                	push   $0x1c
  8015c0:	e8 d3 fc ff ff       	call   801298 <syscall>
  8015c5:	83 c4 18             	add    $0x18,%esp
}
  8015c8:	90                   	nop
  8015c9:	c9                   	leave  
  8015ca:	c3                   	ret    

008015cb <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8015cb:	55                   	push   %ebp
  8015cc:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8015ce:	6a 00                	push   $0x0
  8015d0:	6a 00                	push   $0x0
  8015d2:	ff 75 10             	pushl  0x10(%ebp)
  8015d5:	ff 75 0c             	pushl  0xc(%ebp)
  8015d8:	ff 75 08             	pushl  0x8(%ebp)
  8015db:	6a 13                	push   $0x13
  8015dd:	e8 b6 fc ff ff       	call   801298 <syscall>
  8015e2:	83 c4 18             	add    $0x18,%esp
	return ;
  8015e5:	90                   	nop
}
  8015e6:	c9                   	leave  
  8015e7:	c3                   	ret    

008015e8 <sys_rcr2>:
uint32 sys_rcr2()
{
  8015e8:	55                   	push   %ebp
  8015e9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8015eb:	6a 00                	push   $0x0
  8015ed:	6a 00                	push   $0x0
  8015ef:	6a 00                	push   $0x0
  8015f1:	6a 00                	push   $0x0
  8015f3:	6a 00                	push   $0x0
  8015f5:	6a 1e                	push   $0x1e
  8015f7:	e8 9c fc ff ff       	call   801298 <syscall>
  8015fc:	83 c4 18             	add    $0x18,%esp
}
  8015ff:	c9                   	leave  
  801600:	c3                   	ret    

00801601 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801601:	55                   	push   %ebp
  801602:	89 e5                	mov    %esp,%ebp
  801604:	83 ec 04             	sub    $0x4,%esp
  801607:	8b 45 08             	mov    0x8(%ebp),%eax
  80160a:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  80160d:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801611:	6a 00                	push   $0x0
  801613:	6a 00                	push   $0x0
  801615:	6a 00                	push   $0x0
  801617:	6a 00                	push   $0x0
  801619:	50                   	push   %eax
  80161a:	6a 1f                	push   $0x1f
  80161c:	e8 77 fc ff ff       	call   801298 <syscall>
  801621:	83 c4 18             	add    $0x18,%esp
	return ;
  801624:	90                   	nop
}
  801625:	c9                   	leave  
  801626:	c3                   	ret    

00801627 <rsttst>:
void rsttst()
{
  801627:	55                   	push   %ebp
  801628:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  80162a:	6a 00                	push   $0x0
  80162c:	6a 00                	push   $0x0
  80162e:	6a 00                	push   $0x0
  801630:	6a 00                	push   $0x0
  801632:	6a 00                	push   $0x0
  801634:	6a 21                	push   $0x21
  801636:	e8 5d fc ff ff       	call   801298 <syscall>
  80163b:	83 c4 18             	add    $0x18,%esp
	return ;
  80163e:	90                   	nop
}
  80163f:	c9                   	leave  
  801640:	c3                   	ret    

00801641 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801641:	55                   	push   %ebp
  801642:	89 e5                	mov    %esp,%ebp
  801644:	83 ec 04             	sub    $0x4,%esp
  801647:	8b 45 14             	mov    0x14(%ebp),%eax
  80164a:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  80164d:	8b 55 18             	mov    0x18(%ebp),%edx
  801650:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801654:	52                   	push   %edx
  801655:	50                   	push   %eax
  801656:	ff 75 10             	pushl  0x10(%ebp)
  801659:	ff 75 0c             	pushl  0xc(%ebp)
  80165c:	ff 75 08             	pushl  0x8(%ebp)
  80165f:	6a 20                	push   $0x20
  801661:	e8 32 fc ff ff       	call   801298 <syscall>
  801666:	83 c4 18             	add    $0x18,%esp
	return ;
  801669:	90                   	nop
}
  80166a:	c9                   	leave  
  80166b:	c3                   	ret    

0080166c <chktst>:
void chktst(uint32 n)
{
  80166c:	55                   	push   %ebp
  80166d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  80166f:	6a 00                	push   $0x0
  801671:	6a 00                	push   $0x0
  801673:	6a 00                	push   $0x0
  801675:	6a 00                	push   $0x0
  801677:	ff 75 08             	pushl  0x8(%ebp)
  80167a:	6a 22                	push   $0x22
  80167c:	e8 17 fc ff ff       	call   801298 <syscall>
  801681:	83 c4 18             	add    $0x18,%esp
	return ;
  801684:	90                   	nop
}
  801685:	c9                   	leave  
  801686:	c3                   	ret    

00801687 <inctst>:

void inctst()
{
  801687:	55                   	push   %ebp
  801688:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  80168a:	6a 00                	push   $0x0
  80168c:	6a 00                	push   $0x0
  80168e:	6a 00                	push   $0x0
  801690:	6a 00                	push   $0x0
  801692:	6a 00                	push   $0x0
  801694:	6a 23                	push   $0x23
  801696:	e8 fd fb ff ff       	call   801298 <syscall>
  80169b:	83 c4 18             	add    $0x18,%esp
	return ;
  80169e:	90                   	nop
}
  80169f:	c9                   	leave  
  8016a0:	c3                   	ret    

008016a1 <gettst>:
uint32 gettst()
{
  8016a1:	55                   	push   %ebp
  8016a2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  8016a4:	6a 00                	push   $0x0
  8016a6:	6a 00                	push   $0x0
  8016a8:	6a 00                	push   $0x0
  8016aa:	6a 00                	push   $0x0
  8016ac:	6a 00                	push   $0x0
  8016ae:	6a 24                	push   $0x24
  8016b0:	e8 e3 fb ff ff       	call   801298 <syscall>
  8016b5:	83 c4 18             	add    $0x18,%esp
}
  8016b8:	c9                   	leave  
  8016b9:	c3                   	ret    

008016ba <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  8016ba:	55                   	push   %ebp
  8016bb:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  8016bd:	6a 00                	push   $0x0
  8016bf:	6a 00                	push   $0x0
  8016c1:	6a 00                	push   $0x0
  8016c3:	6a 00                	push   $0x0
  8016c5:	6a 00                	push   $0x0
  8016c7:	6a 25                	push   $0x25
  8016c9:	e8 ca fb ff ff       	call   801298 <syscall>
  8016ce:	83 c4 18             	add    $0x18,%esp
  8016d1:	a3 c8 68 81 00       	mov    %eax,0x8168c8
	return uheapPlaceStrategy ;
  8016d6:	a1 c8 68 81 00       	mov    0x8168c8,%eax
}
  8016db:	c9                   	leave  
  8016dc:	c3                   	ret    

008016dd <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  8016dd:	55                   	push   %ebp
  8016de:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8016e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8016e3:	a3 c8 68 81 00       	mov    %eax,0x8168c8
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8016e8:	6a 00                	push   $0x0
  8016ea:	6a 00                	push   $0x0
  8016ec:	6a 00                	push   $0x0
  8016ee:	6a 00                	push   $0x0
  8016f0:	ff 75 08             	pushl  0x8(%ebp)
  8016f3:	6a 26                	push   $0x26
  8016f5:	e8 9e fb ff ff       	call   801298 <syscall>
  8016fa:	83 c4 18             	add    $0x18,%esp
	return ;
  8016fd:	90                   	nop
}
  8016fe:	c9                   	leave  
  8016ff:	c3                   	ret    

00801700 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801700:	55                   	push   %ebp
  801701:	89 e5                	mov    %esp,%ebp
  801703:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801704:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801707:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80170a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80170d:	8b 45 08             	mov    0x8(%ebp),%eax
  801710:	6a 00                	push   $0x0
  801712:	53                   	push   %ebx
  801713:	51                   	push   %ecx
  801714:	52                   	push   %edx
  801715:	50                   	push   %eax
  801716:	6a 27                	push   $0x27
  801718:	e8 7b fb ff ff       	call   801298 <syscall>
  80171d:	83 c4 18             	add    $0x18,%esp
}
  801720:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801723:	c9                   	leave  
  801724:	c3                   	ret    

00801725 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801725:	55                   	push   %ebp
  801726:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801728:	8b 55 0c             	mov    0xc(%ebp),%edx
  80172b:	8b 45 08             	mov    0x8(%ebp),%eax
  80172e:	6a 00                	push   $0x0
  801730:	6a 00                	push   $0x0
  801732:	6a 00                	push   $0x0
  801734:	52                   	push   %edx
  801735:	50                   	push   %eax
  801736:	6a 28                	push   $0x28
  801738:	e8 5b fb ff ff       	call   801298 <syscall>
  80173d:	83 c4 18             	add    $0x18,%esp
}
  801740:	c9                   	leave  
  801741:	c3                   	ret    

00801742 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801742:	55                   	push   %ebp
  801743:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801745:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801748:	8b 55 0c             	mov    0xc(%ebp),%edx
  80174b:	8b 45 08             	mov    0x8(%ebp),%eax
  80174e:	6a 00                	push   $0x0
  801750:	51                   	push   %ecx
  801751:	ff 75 10             	pushl  0x10(%ebp)
  801754:	52                   	push   %edx
  801755:	50                   	push   %eax
  801756:	6a 29                	push   $0x29
  801758:	e8 3b fb ff ff       	call   801298 <syscall>
  80175d:	83 c4 18             	add    $0x18,%esp
}
  801760:	c9                   	leave  
  801761:	c3                   	ret    

00801762 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801762:	55                   	push   %ebp
  801763:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801765:	6a 00                	push   $0x0
  801767:	6a 00                	push   $0x0
  801769:	ff 75 10             	pushl  0x10(%ebp)
  80176c:	ff 75 0c             	pushl  0xc(%ebp)
  80176f:	ff 75 08             	pushl  0x8(%ebp)
  801772:	6a 12                	push   $0x12
  801774:	e8 1f fb ff ff       	call   801298 <syscall>
  801779:	83 c4 18             	add    $0x18,%esp
	return ;
  80177c:	90                   	nop
}
  80177d:	c9                   	leave  
  80177e:	c3                   	ret    

0080177f <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  80177f:	55                   	push   %ebp
  801780:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801782:	8b 55 0c             	mov    0xc(%ebp),%edx
  801785:	8b 45 08             	mov    0x8(%ebp),%eax
  801788:	6a 00                	push   $0x0
  80178a:	6a 00                	push   $0x0
  80178c:	6a 00                	push   $0x0
  80178e:	52                   	push   %edx
  80178f:	50                   	push   %eax
  801790:	6a 2a                	push   $0x2a
  801792:	e8 01 fb ff ff       	call   801298 <syscall>
  801797:	83 c4 18             	add    $0x18,%esp
	return;
  80179a:	90                   	nop
}
  80179b:	c9                   	leave  
  80179c:	c3                   	ret    

0080179d <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  80179d:	55                   	push   %ebp
  80179e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  8017a0:	6a 00                	push   $0x0
  8017a2:	6a 00                	push   $0x0
  8017a4:	6a 00                	push   $0x0
  8017a6:	6a 00                	push   $0x0
  8017a8:	6a 00                	push   $0x0
  8017aa:	6a 2b                	push   $0x2b
  8017ac:	e8 e7 fa ff ff       	call   801298 <syscall>
  8017b1:	83 c4 18             	add    $0x18,%esp
}
  8017b4:	c9                   	leave  
  8017b5:	c3                   	ret    

008017b6 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  8017b6:	55                   	push   %ebp
  8017b7:	89 e5                	mov    %esp,%ebp
  8017b9:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  8017bc:	83 ec 04             	sub    $0x4,%esp
  8017bf:	68 88 22 80 00       	push   $0x802288
  8017c4:	68 0a 01 00 00       	push   $0x10a
  8017c9:	68 98 22 80 00       	push   $0x802298
  8017ce:	e8 38 00 00 00       	call   80180b <_panic>

008017d3 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  8017d3:	55                   	push   %ebp
  8017d4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  8017d6:	6a 00                	push   $0x0
  8017d8:	6a 00                	push   $0x0
  8017da:	6a 00                	push   $0x0
  8017dc:	ff 75 0c             	pushl  0xc(%ebp)
  8017df:	ff 75 08             	pushl  0x8(%ebp)
  8017e2:	6a 33                	push   $0x33
  8017e4:	e8 af fa ff ff       	call   801298 <syscall>
  8017e9:	83 c4 18             	add    $0x18,%esp
	return;
  8017ec:	90                   	nop
}
  8017ed:	c9                   	leave  
  8017ee:	c3                   	ret    

008017ef <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  8017ef:	55                   	push   %ebp
  8017f0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  8017f2:	6a 00                	push   $0x0
  8017f4:	6a 00                	push   $0x0
  8017f6:	6a 00                	push   $0x0
  8017f8:	ff 75 0c             	pushl  0xc(%ebp)
  8017fb:	ff 75 08             	pushl  0x8(%ebp)
  8017fe:	6a 34                	push   $0x34
  801800:	e8 93 fa ff ff       	call   801298 <syscall>
  801805:	83 c4 18             	add    $0x18,%esp
	return ;
  801808:	90                   	nop
}
  801809:	c9                   	leave  
  80180a:	c3                   	ret    

0080180b <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  80180b:	55                   	push   %ebp
  80180c:	89 e5                	mov    %esp,%ebp
  80180e:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  801811:	8d 45 10             	lea    0x10(%ebp),%eax
  801814:	83 c0 04             	add    $0x4,%eax
  801817:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  80181a:	a1 ac 69 81 00       	mov    0x8169ac,%eax
  80181f:	85 c0                	test   %eax,%eax
  801821:	74 16                	je     801839 <_panic+0x2e>
		cprintf("%s: ", argv0);
  801823:	a1 ac 69 81 00       	mov    0x8169ac,%eax
  801828:	83 ec 08             	sub    $0x8,%esp
  80182b:	50                   	push   %eax
  80182c:	68 a8 22 80 00       	push   $0x8022a8
  801831:	e8 7d eb ff ff       	call   8003b3 <cprintf>
  801836:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  801839:	a1 04 30 80 00       	mov    0x803004,%eax
  80183e:	83 ec 0c             	sub    $0xc,%esp
  801841:	ff 75 0c             	pushl  0xc(%ebp)
  801844:	ff 75 08             	pushl  0x8(%ebp)
  801847:	50                   	push   %eax
  801848:	68 b0 22 80 00       	push   $0x8022b0
  80184d:	6a 74                	push   $0x74
  80184f:	e8 8c eb ff ff       	call   8003e0 <cprintf_colored>
  801854:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  801857:	8b 45 10             	mov    0x10(%ebp),%eax
  80185a:	83 ec 08             	sub    $0x8,%esp
  80185d:	ff 75 f4             	pushl  -0xc(%ebp)
  801860:	50                   	push   %eax
  801861:	e8 de ea ff ff       	call   800344 <vcprintf>
  801866:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  801869:	83 ec 08             	sub    $0x8,%esp
  80186c:	6a 00                	push   $0x0
  80186e:	68 d8 22 80 00       	push   $0x8022d8
  801873:	e8 cc ea ff ff       	call   800344 <vcprintf>
  801878:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  80187b:	e8 45 ea ff ff       	call   8002c5 <exit>

	// should not return here
	while (1) ;
  801880:	eb fe                	jmp    801880 <_panic+0x75>

00801882 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  801882:	55                   	push   %ebp
  801883:	89 e5                	mov    %esp,%ebp
  801885:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  801888:	a1 20 30 80 00       	mov    0x803020,%eax
  80188d:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801893:	8b 45 0c             	mov    0xc(%ebp),%eax
  801896:	39 c2                	cmp    %eax,%edx
  801898:	74 14                	je     8018ae <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  80189a:	83 ec 04             	sub    $0x4,%esp
  80189d:	68 dc 22 80 00       	push   $0x8022dc
  8018a2:	6a 26                	push   $0x26
  8018a4:	68 28 23 80 00       	push   $0x802328
  8018a9:	e8 5d ff ff ff       	call   80180b <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  8018ae:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  8018b5:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8018bc:	e9 c5 00 00 00       	jmp    801986 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  8018c1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018c4:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8018cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8018ce:	01 d0                	add    %edx,%eax
  8018d0:	8b 00                	mov    (%eax),%eax
  8018d2:	85 c0                	test   %eax,%eax
  8018d4:	75 08                	jne    8018de <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  8018d6:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  8018d9:	e9 a5 00 00 00       	jmp    801983 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  8018de:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8018e5:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8018ec:	eb 69                	jmp    801957 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  8018ee:	a1 20 30 80 00       	mov    0x803020,%eax
  8018f3:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8018f9:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8018fc:	89 d0                	mov    %edx,%eax
  8018fe:	01 c0                	add    %eax,%eax
  801900:	01 d0                	add    %edx,%eax
  801902:	c1 e0 03             	shl    $0x3,%eax
  801905:	01 c8                	add    %ecx,%eax
  801907:	8a 40 04             	mov    0x4(%eax),%al
  80190a:	84 c0                	test   %al,%al
  80190c:	75 46                	jne    801954 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80190e:	a1 20 30 80 00       	mov    0x803020,%eax
  801913:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  801919:	8b 55 e8             	mov    -0x18(%ebp),%edx
  80191c:	89 d0                	mov    %edx,%eax
  80191e:	01 c0                	add    %eax,%eax
  801920:	01 d0                	add    %edx,%eax
  801922:	c1 e0 03             	shl    $0x3,%eax
  801925:	01 c8                	add    %ecx,%eax
  801927:	8b 00                	mov    (%eax),%eax
  801929:	89 45 dc             	mov    %eax,-0x24(%ebp)
  80192c:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80192f:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801934:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  801936:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801939:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  801940:	8b 45 08             	mov    0x8(%ebp),%eax
  801943:	01 c8                	add    %ecx,%eax
  801945:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801947:	39 c2                	cmp    %eax,%edx
  801949:	75 09                	jne    801954 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  80194b:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  801952:	eb 15                	jmp    801969 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801954:	ff 45 e8             	incl   -0x18(%ebp)
  801957:	a1 20 30 80 00       	mov    0x803020,%eax
  80195c:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801962:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801965:	39 c2                	cmp    %eax,%edx
  801967:	77 85                	ja     8018ee <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  801969:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80196d:	75 14                	jne    801983 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  80196f:	83 ec 04             	sub    $0x4,%esp
  801972:	68 34 23 80 00       	push   $0x802334
  801977:	6a 3a                	push   $0x3a
  801979:	68 28 23 80 00       	push   $0x802328
  80197e:	e8 88 fe ff ff       	call   80180b <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  801983:	ff 45 f0             	incl   -0x10(%ebp)
  801986:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801989:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80198c:	0f 8c 2f ff ff ff    	jl     8018c1 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  801992:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801999:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8019a0:	eb 26                	jmp    8019c8 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8019a2:	a1 20 30 80 00       	mov    0x803020,%eax
  8019a7:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8019ad:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8019b0:	89 d0                	mov    %edx,%eax
  8019b2:	01 c0                	add    %eax,%eax
  8019b4:	01 d0                	add    %edx,%eax
  8019b6:	c1 e0 03             	shl    $0x3,%eax
  8019b9:	01 c8                	add    %ecx,%eax
  8019bb:	8a 40 04             	mov    0x4(%eax),%al
  8019be:	3c 01                	cmp    $0x1,%al
  8019c0:	75 03                	jne    8019c5 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  8019c2:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8019c5:	ff 45 e0             	incl   -0x20(%ebp)
  8019c8:	a1 20 30 80 00       	mov    0x803020,%eax
  8019cd:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8019d3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8019d6:	39 c2                	cmp    %eax,%edx
  8019d8:	77 c8                	ja     8019a2 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  8019da:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8019dd:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8019e0:	74 14                	je     8019f6 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  8019e2:	83 ec 04             	sub    $0x4,%esp
  8019e5:	68 88 23 80 00       	push   $0x802388
  8019ea:	6a 44                	push   $0x44
  8019ec:	68 28 23 80 00       	push   $0x802328
  8019f1:	e8 15 fe ff ff       	call   80180b <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  8019f6:	90                   	nop
  8019f7:	c9                   	leave  
  8019f8:	c3                   	ret    
  8019f9:	66 90                	xchg   %ax,%ax
  8019fb:	90                   	nop

008019fc <__udivdi3>:
  8019fc:	55                   	push   %ebp
  8019fd:	57                   	push   %edi
  8019fe:	56                   	push   %esi
  8019ff:	53                   	push   %ebx
  801a00:	83 ec 1c             	sub    $0x1c,%esp
  801a03:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801a07:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801a0b:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801a0f:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801a13:	89 ca                	mov    %ecx,%edx
  801a15:	89 f8                	mov    %edi,%eax
  801a17:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801a1b:	85 f6                	test   %esi,%esi
  801a1d:	75 2d                	jne    801a4c <__udivdi3+0x50>
  801a1f:	39 cf                	cmp    %ecx,%edi
  801a21:	77 65                	ja     801a88 <__udivdi3+0x8c>
  801a23:	89 fd                	mov    %edi,%ebp
  801a25:	85 ff                	test   %edi,%edi
  801a27:	75 0b                	jne    801a34 <__udivdi3+0x38>
  801a29:	b8 01 00 00 00       	mov    $0x1,%eax
  801a2e:	31 d2                	xor    %edx,%edx
  801a30:	f7 f7                	div    %edi
  801a32:	89 c5                	mov    %eax,%ebp
  801a34:	31 d2                	xor    %edx,%edx
  801a36:	89 c8                	mov    %ecx,%eax
  801a38:	f7 f5                	div    %ebp
  801a3a:	89 c1                	mov    %eax,%ecx
  801a3c:	89 d8                	mov    %ebx,%eax
  801a3e:	f7 f5                	div    %ebp
  801a40:	89 cf                	mov    %ecx,%edi
  801a42:	89 fa                	mov    %edi,%edx
  801a44:	83 c4 1c             	add    $0x1c,%esp
  801a47:	5b                   	pop    %ebx
  801a48:	5e                   	pop    %esi
  801a49:	5f                   	pop    %edi
  801a4a:	5d                   	pop    %ebp
  801a4b:	c3                   	ret    
  801a4c:	39 ce                	cmp    %ecx,%esi
  801a4e:	77 28                	ja     801a78 <__udivdi3+0x7c>
  801a50:	0f bd fe             	bsr    %esi,%edi
  801a53:	83 f7 1f             	xor    $0x1f,%edi
  801a56:	75 40                	jne    801a98 <__udivdi3+0x9c>
  801a58:	39 ce                	cmp    %ecx,%esi
  801a5a:	72 0a                	jb     801a66 <__udivdi3+0x6a>
  801a5c:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801a60:	0f 87 9e 00 00 00    	ja     801b04 <__udivdi3+0x108>
  801a66:	b8 01 00 00 00       	mov    $0x1,%eax
  801a6b:	89 fa                	mov    %edi,%edx
  801a6d:	83 c4 1c             	add    $0x1c,%esp
  801a70:	5b                   	pop    %ebx
  801a71:	5e                   	pop    %esi
  801a72:	5f                   	pop    %edi
  801a73:	5d                   	pop    %ebp
  801a74:	c3                   	ret    
  801a75:	8d 76 00             	lea    0x0(%esi),%esi
  801a78:	31 ff                	xor    %edi,%edi
  801a7a:	31 c0                	xor    %eax,%eax
  801a7c:	89 fa                	mov    %edi,%edx
  801a7e:	83 c4 1c             	add    $0x1c,%esp
  801a81:	5b                   	pop    %ebx
  801a82:	5e                   	pop    %esi
  801a83:	5f                   	pop    %edi
  801a84:	5d                   	pop    %ebp
  801a85:	c3                   	ret    
  801a86:	66 90                	xchg   %ax,%ax
  801a88:	89 d8                	mov    %ebx,%eax
  801a8a:	f7 f7                	div    %edi
  801a8c:	31 ff                	xor    %edi,%edi
  801a8e:	89 fa                	mov    %edi,%edx
  801a90:	83 c4 1c             	add    $0x1c,%esp
  801a93:	5b                   	pop    %ebx
  801a94:	5e                   	pop    %esi
  801a95:	5f                   	pop    %edi
  801a96:	5d                   	pop    %ebp
  801a97:	c3                   	ret    
  801a98:	bd 20 00 00 00       	mov    $0x20,%ebp
  801a9d:	89 eb                	mov    %ebp,%ebx
  801a9f:	29 fb                	sub    %edi,%ebx
  801aa1:	89 f9                	mov    %edi,%ecx
  801aa3:	d3 e6                	shl    %cl,%esi
  801aa5:	89 c5                	mov    %eax,%ebp
  801aa7:	88 d9                	mov    %bl,%cl
  801aa9:	d3 ed                	shr    %cl,%ebp
  801aab:	89 e9                	mov    %ebp,%ecx
  801aad:	09 f1                	or     %esi,%ecx
  801aaf:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  801ab3:	89 f9                	mov    %edi,%ecx
  801ab5:	d3 e0                	shl    %cl,%eax
  801ab7:	89 c5                	mov    %eax,%ebp
  801ab9:	89 d6                	mov    %edx,%esi
  801abb:	88 d9                	mov    %bl,%cl
  801abd:	d3 ee                	shr    %cl,%esi
  801abf:	89 f9                	mov    %edi,%ecx
  801ac1:	d3 e2                	shl    %cl,%edx
  801ac3:	8b 44 24 08          	mov    0x8(%esp),%eax
  801ac7:	88 d9                	mov    %bl,%cl
  801ac9:	d3 e8                	shr    %cl,%eax
  801acb:	09 c2                	or     %eax,%edx
  801acd:	89 d0                	mov    %edx,%eax
  801acf:	89 f2                	mov    %esi,%edx
  801ad1:	f7 74 24 0c          	divl   0xc(%esp)
  801ad5:	89 d6                	mov    %edx,%esi
  801ad7:	89 c3                	mov    %eax,%ebx
  801ad9:	f7 e5                	mul    %ebp
  801adb:	39 d6                	cmp    %edx,%esi
  801add:	72 19                	jb     801af8 <__udivdi3+0xfc>
  801adf:	74 0b                	je     801aec <__udivdi3+0xf0>
  801ae1:	89 d8                	mov    %ebx,%eax
  801ae3:	31 ff                	xor    %edi,%edi
  801ae5:	e9 58 ff ff ff       	jmp    801a42 <__udivdi3+0x46>
  801aea:	66 90                	xchg   %ax,%ax
  801aec:	8b 54 24 08          	mov    0x8(%esp),%edx
  801af0:	89 f9                	mov    %edi,%ecx
  801af2:	d3 e2                	shl    %cl,%edx
  801af4:	39 c2                	cmp    %eax,%edx
  801af6:	73 e9                	jae    801ae1 <__udivdi3+0xe5>
  801af8:	8d 43 ff             	lea    -0x1(%ebx),%eax
  801afb:	31 ff                	xor    %edi,%edi
  801afd:	e9 40 ff ff ff       	jmp    801a42 <__udivdi3+0x46>
  801b02:	66 90                	xchg   %ax,%ax
  801b04:	31 c0                	xor    %eax,%eax
  801b06:	e9 37 ff ff ff       	jmp    801a42 <__udivdi3+0x46>
  801b0b:	90                   	nop

00801b0c <__umoddi3>:
  801b0c:	55                   	push   %ebp
  801b0d:	57                   	push   %edi
  801b0e:	56                   	push   %esi
  801b0f:	53                   	push   %ebx
  801b10:	83 ec 1c             	sub    $0x1c,%esp
  801b13:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  801b17:	8b 74 24 34          	mov    0x34(%esp),%esi
  801b1b:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801b1f:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  801b23:	89 44 24 0c          	mov    %eax,0xc(%esp)
  801b27:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  801b2b:	89 f3                	mov    %esi,%ebx
  801b2d:	89 fa                	mov    %edi,%edx
  801b2f:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801b33:	89 34 24             	mov    %esi,(%esp)
  801b36:	85 c0                	test   %eax,%eax
  801b38:	75 1a                	jne    801b54 <__umoddi3+0x48>
  801b3a:	39 f7                	cmp    %esi,%edi
  801b3c:	0f 86 a2 00 00 00    	jbe    801be4 <__umoddi3+0xd8>
  801b42:	89 c8                	mov    %ecx,%eax
  801b44:	89 f2                	mov    %esi,%edx
  801b46:	f7 f7                	div    %edi
  801b48:	89 d0                	mov    %edx,%eax
  801b4a:	31 d2                	xor    %edx,%edx
  801b4c:	83 c4 1c             	add    $0x1c,%esp
  801b4f:	5b                   	pop    %ebx
  801b50:	5e                   	pop    %esi
  801b51:	5f                   	pop    %edi
  801b52:	5d                   	pop    %ebp
  801b53:	c3                   	ret    
  801b54:	39 f0                	cmp    %esi,%eax
  801b56:	0f 87 ac 00 00 00    	ja     801c08 <__umoddi3+0xfc>
  801b5c:	0f bd e8             	bsr    %eax,%ebp
  801b5f:	83 f5 1f             	xor    $0x1f,%ebp
  801b62:	0f 84 ac 00 00 00    	je     801c14 <__umoddi3+0x108>
  801b68:	bf 20 00 00 00       	mov    $0x20,%edi
  801b6d:	29 ef                	sub    %ebp,%edi
  801b6f:	89 fe                	mov    %edi,%esi
  801b71:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  801b75:	89 e9                	mov    %ebp,%ecx
  801b77:	d3 e0                	shl    %cl,%eax
  801b79:	89 d7                	mov    %edx,%edi
  801b7b:	89 f1                	mov    %esi,%ecx
  801b7d:	d3 ef                	shr    %cl,%edi
  801b7f:	09 c7                	or     %eax,%edi
  801b81:	89 e9                	mov    %ebp,%ecx
  801b83:	d3 e2                	shl    %cl,%edx
  801b85:	89 14 24             	mov    %edx,(%esp)
  801b88:	89 d8                	mov    %ebx,%eax
  801b8a:	d3 e0                	shl    %cl,%eax
  801b8c:	89 c2                	mov    %eax,%edx
  801b8e:	8b 44 24 08          	mov    0x8(%esp),%eax
  801b92:	d3 e0                	shl    %cl,%eax
  801b94:	89 44 24 04          	mov    %eax,0x4(%esp)
  801b98:	8b 44 24 08          	mov    0x8(%esp),%eax
  801b9c:	89 f1                	mov    %esi,%ecx
  801b9e:	d3 e8                	shr    %cl,%eax
  801ba0:	09 d0                	or     %edx,%eax
  801ba2:	d3 eb                	shr    %cl,%ebx
  801ba4:	89 da                	mov    %ebx,%edx
  801ba6:	f7 f7                	div    %edi
  801ba8:	89 d3                	mov    %edx,%ebx
  801baa:	f7 24 24             	mull   (%esp)
  801bad:	89 c6                	mov    %eax,%esi
  801baf:	89 d1                	mov    %edx,%ecx
  801bb1:	39 d3                	cmp    %edx,%ebx
  801bb3:	0f 82 87 00 00 00    	jb     801c40 <__umoddi3+0x134>
  801bb9:	0f 84 91 00 00 00    	je     801c50 <__umoddi3+0x144>
  801bbf:	8b 54 24 04          	mov    0x4(%esp),%edx
  801bc3:	29 f2                	sub    %esi,%edx
  801bc5:	19 cb                	sbb    %ecx,%ebx
  801bc7:	89 d8                	mov    %ebx,%eax
  801bc9:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  801bcd:	d3 e0                	shl    %cl,%eax
  801bcf:	89 e9                	mov    %ebp,%ecx
  801bd1:	d3 ea                	shr    %cl,%edx
  801bd3:	09 d0                	or     %edx,%eax
  801bd5:	89 e9                	mov    %ebp,%ecx
  801bd7:	d3 eb                	shr    %cl,%ebx
  801bd9:	89 da                	mov    %ebx,%edx
  801bdb:	83 c4 1c             	add    $0x1c,%esp
  801bde:	5b                   	pop    %ebx
  801bdf:	5e                   	pop    %esi
  801be0:	5f                   	pop    %edi
  801be1:	5d                   	pop    %ebp
  801be2:	c3                   	ret    
  801be3:	90                   	nop
  801be4:	89 fd                	mov    %edi,%ebp
  801be6:	85 ff                	test   %edi,%edi
  801be8:	75 0b                	jne    801bf5 <__umoddi3+0xe9>
  801bea:	b8 01 00 00 00       	mov    $0x1,%eax
  801bef:	31 d2                	xor    %edx,%edx
  801bf1:	f7 f7                	div    %edi
  801bf3:	89 c5                	mov    %eax,%ebp
  801bf5:	89 f0                	mov    %esi,%eax
  801bf7:	31 d2                	xor    %edx,%edx
  801bf9:	f7 f5                	div    %ebp
  801bfb:	89 c8                	mov    %ecx,%eax
  801bfd:	f7 f5                	div    %ebp
  801bff:	89 d0                	mov    %edx,%eax
  801c01:	e9 44 ff ff ff       	jmp    801b4a <__umoddi3+0x3e>
  801c06:	66 90                	xchg   %ax,%ax
  801c08:	89 c8                	mov    %ecx,%eax
  801c0a:	89 f2                	mov    %esi,%edx
  801c0c:	83 c4 1c             	add    $0x1c,%esp
  801c0f:	5b                   	pop    %ebx
  801c10:	5e                   	pop    %esi
  801c11:	5f                   	pop    %edi
  801c12:	5d                   	pop    %ebp
  801c13:	c3                   	ret    
  801c14:	3b 04 24             	cmp    (%esp),%eax
  801c17:	72 06                	jb     801c1f <__umoddi3+0x113>
  801c19:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  801c1d:	77 0f                	ja     801c2e <__umoddi3+0x122>
  801c1f:	89 f2                	mov    %esi,%edx
  801c21:	29 f9                	sub    %edi,%ecx
  801c23:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  801c27:	89 14 24             	mov    %edx,(%esp)
  801c2a:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  801c2e:	8b 44 24 04          	mov    0x4(%esp),%eax
  801c32:	8b 14 24             	mov    (%esp),%edx
  801c35:	83 c4 1c             	add    $0x1c,%esp
  801c38:	5b                   	pop    %ebx
  801c39:	5e                   	pop    %esi
  801c3a:	5f                   	pop    %edi
  801c3b:	5d                   	pop    %ebp
  801c3c:	c3                   	ret    
  801c3d:	8d 76 00             	lea    0x0(%esi),%esi
  801c40:	2b 04 24             	sub    (%esp),%eax
  801c43:	19 fa                	sbb    %edi,%edx
  801c45:	89 d1                	mov    %edx,%ecx
  801c47:	89 c6                	mov    %eax,%esi
  801c49:	e9 71 ff ff ff       	jmp    801bbf <__umoddi3+0xb3>
  801c4e:	66 90                	xchg   %ax,%ax
  801c50:	39 44 24 04          	cmp    %eax,0x4(%esp)
  801c54:	72 ea                	jb     801c40 <__umoddi3+0x134>
  801c56:	89 d9                	mov    %ebx,%ecx
  801c58:	e9 62 ff ff ff       	jmp    801bbf <__umoddi3+0xb3>
