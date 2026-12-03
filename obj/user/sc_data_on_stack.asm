
obj/user/sc_data_on_stack:     file format elf32-i386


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
  800031:	e8 23 00 00 00       	call   800059 <libmain>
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
  800049:	e8 da 03 00 00       	call   800428 <atomic_cprintf>
  80004e:	83 c4 10             	add    $0x10,%esp

	inctst();
  800051:	e8 34 16 00 00       	call   80168a <inctst>

	return;
  800056:	90                   	nop
}
  800057:	c9                   	leave  
  800058:	c3                   	ret    

00800059 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  800059:	55                   	push   %ebp
  80005a:	89 e5                	mov    %esp,%ebp
  80005c:	57                   	push   %edi
  80005d:	56                   	push   %esi
  80005e:	53                   	push   %ebx
  80005f:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  800065:	e8 18 15 00 00       	call   801582 <sys_getenvindex>
  80006a:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  80006d:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800070:	89 d0                	mov    %edx,%eax
  800072:	c1 e0 03             	shl    $0x3,%eax
  800075:	01 d0                	add    %edx,%eax
  800077:	c1 e0 05             	shl    $0x5,%eax
  80007a:	01 d0                	add    %edx,%eax
  80007c:	c1 e0 04             	shl    $0x4,%eax
  80007f:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800084:	a3 20 30 80 00       	mov    %eax,0x803020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800089:	a1 20 30 80 00       	mov    0x803020,%eax
  80008e:	8a 40 18             	mov    0x18(%eax),%al
  800091:	84 c0                	test   %al,%al
  800093:	74 0d                	je     8000a2 <libmain+0x49>
		binaryname = myEnv->prog_name;
  800095:	a1 20 30 80 00       	mov    0x803020,%eax
  80009a:	83 c0 18             	add    $0x18,%eax
  80009d:	a3 04 30 80 00       	mov    %eax,0x803004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  8000a2:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8000a6:	7e 0a                	jle    8000b2 <libmain+0x59>
		binaryname = argv[0];
  8000a8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8000ab:	8b 00                	mov    (%eax),%eax
  8000ad:	a3 04 30 80 00       	mov    %eax,0x803004

	// call user main routine
	_main(argc, argv);
  8000b2:	83 ec 08             	sub    $0x8,%esp
  8000b5:	ff 75 0c             	pushl  0xc(%ebp)
  8000b8:	ff 75 08             	pushl  0x8(%ebp)
  8000bb:	e8 78 ff ff ff       	call   800038 <_main>
  8000c0:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  8000c3:	a1 00 30 80 00       	mov    0x803000,%eax
  8000c8:	85 c0                	test   %eax,%eax
  8000ca:	0f 84 d4 01 00 00    	je     8002a4 <libmain+0x24b>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8000d0:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8000d6:	bb ff 1d 80 00       	mov    $0x801dff,%ebx
  8000db:	ba 0e 00 00 00       	mov    $0xe,%edx
  8000e0:	89 c7                	mov    %eax,%edi
  8000e2:	89 de                	mov    %ebx,%esi
  8000e4:	89 d1                	mov    %edx,%ecx
  8000e6:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8000e8:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  8000ee:	b9 56 00 00 00       	mov    $0x56,%ecx
  8000f3:	b0 00                	mov    $0x0,%al
  8000f5:	89 d7                	mov    %edx,%edi
  8000f7:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  8000f9:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  800100:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800103:	83 ec 08             	sub    $0x8,%esp
  800106:	50                   	push   %eax
  800107:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80010d:	50                   	push   %eax
  80010e:	e8 6f 16 00 00       	call   801782 <sys_utilities>
  800113:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800116:	e8 ef 11 00 00       	call   80130a <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80011b:	83 ec 0c             	sub    $0xc,%esp
  80011e:	68 9c 1c 80 00       	push   $0x801c9c
  800123:	e8 8e 02 00 00       	call   8003b6 <cprintf>
  800128:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80012b:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80012e:	85 c0                	test   %eax,%eax
  800130:	74 58                	je     80018a <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800132:	e8 69 16 00 00       	call   8017a0 <sys_get_optimal_num_faults>
  800137:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80013a:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800140:	bb 63 1e 80 00       	mov    $0x801e63,%ebx
  800145:	ba 11 00 00 00       	mov    $0x11,%edx
  80014a:	89 c7                	mov    %eax,%edi
  80014c:	89 de                	mov    %ebx,%esi
  80014e:	89 d1                	mov    %edx,%ecx
  800150:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800152:	8d 55 85             	lea    -0x7b(%ebp),%edx
  800155:	b9 53 00 00 00       	mov    $0x53,%ecx
  80015a:	b0 00                	mov    $0x0,%al
  80015c:	89 d7                	mov    %edx,%edi
  80015e:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  800160:	83 ec 08             	sub    $0x8,%esp
  800163:	ff 75 dc             	pushl  -0x24(%ebp)
  800166:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80016c:	50                   	push   %eax
  80016d:	e8 10 16 00 00       	call   801782 <sys_utilities>
  800172:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800175:	83 ec 08             	sub    $0x8,%esp
  800178:	ff 75 dc             	pushl  -0x24(%ebp)
  80017b:	68 c4 1c 80 00       	push   $0x801cc4
  800180:	e8 31 02 00 00       	call   8003b6 <cprintf>
  800185:	83 c4 10             	add    $0x10,%esp
  800188:	eb 59                	jmp    8001e3 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  80018a:	a1 20 30 80 00       	mov    0x803020,%eax
  80018f:	8b 90 08 12 00 00    	mov    0x1208(%eax),%edx
  800195:	a1 20 30 80 00       	mov    0x803020,%eax
  80019a:	8b 80 ec 11 00 00    	mov    0x11ec(%eax),%eax
  8001a0:	83 ec 04             	sub    $0x4,%esp
  8001a3:	52                   	push   %edx
  8001a4:	50                   	push   %eax
  8001a5:	68 e8 1c 80 00       	push   $0x801ce8
  8001aa:	e8 07 02 00 00       	call   8003b6 <cprintf>
  8001af:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8001b2:	a1 20 30 80 00       	mov    0x803020,%eax
  8001b7:	8b 88 f8 11 00 00    	mov    0x11f8(%eax),%ecx
  8001bd:	a1 20 30 80 00       	mov    0x803020,%eax
  8001c2:	8b 90 f4 11 00 00    	mov    0x11f4(%eax),%edx
  8001c8:	a1 20 30 80 00       	mov    0x803020,%eax
  8001cd:	8b 80 f0 11 00 00    	mov    0x11f0(%eax),%eax
  8001d3:	51                   	push   %ecx
  8001d4:	52                   	push   %edx
  8001d5:	50                   	push   %eax
  8001d6:	68 14 1d 80 00       	push   $0x801d14
  8001db:	e8 d6 01 00 00       	call   8003b6 <cprintf>
  8001e0:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  8001e3:	a1 20 30 80 00       	mov    0x803020,%eax
  8001e8:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  8001ee:	83 ec 08             	sub    $0x8,%esp
  8001f1:	50                   	push   %eax
  8001f2:	68 71 1d 80 00       	push   $0x801d71
  8001f7:	e8 ba 01 00 00       	call   8003b6 <cprintf>
  8001fc:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  8001ff:	83 ec 0c             	sub    $0xc,%esp
  800202:	68 8a 1d 80 00       	push   $0x801d8a
  800207:	e8 aa 01 00 00       	call   8003b6 <cprintf>
  80020c:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  80020f:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800216:	eb 29                	jmp    800241 <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800218:	a1 20 30 80 00       	mov    0x803020,%eax
  80021d:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800220:	81 c2 74 04 00 00    	add    $0x474,%edx
  800226:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  80022a:	83 ec 04             	sub    $0x4,%esp
  80022d:	50                   	push   %eax
  80022e:	ff 75 e4             	pushl  -0x1c(%ebp)
  800231:	68 a6 1d 80 00       	push   $0x801da6
  800236:	e8 7b 01 00 00       	call   8003b6 <cprintf>
  80023b:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  80023e:	ff 45 e4             	incl   -0x1c(%ebp)
  800241:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  800245:	7e d1                	jle    800218 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800247:	83 ec 0c             	sub    $0xc,%esp
  80024a:	68 b5 1d 80 00       	push   $0x801db5
  80024f:	e8 62 01 00 00       	call   8003b6 <cprintf>
  800254:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800257:	a1 20 30 80 00       	mov    0x803020,%eax
  80025c:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  800262:	83 ec 08             	sub    $0x8,%esp
  800265:	50                   	push   %eax
  800266:	68 bc 1d 80 00       	push   $0x801dbc
  80026b:	e8 46 01 00 00       	call   8003b6 <cprintf>
  800270:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800273:	a1 20 30 80 00       	mov    0x803020,%eax
  800278:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  80027e:	83 ec 08             	sub    $0x8,%esp
  800281:	50                   	push   %eax
  800282:	68 dc 1d 80 00       	push   $0x801ddc
  800287:	e8 2a 01 00 00       	call   8003b6 <cprintf>
  80028c:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  80028f:	83 ec 0c             	sub    $0xc,%esp
  800292:	68 9c 1c 80 00       	push   $0x801c9c
  800297:	e8 1a 01 00 00       	call   8003b6 <cprintf>
  80029c:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  80029f:	e8 80 10 00 00       	call   801324 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8002a4:	e8 1f 00 00 00       	call   8002c8 <exit>
}
  8002a9:	90                   	nop
  8002aa:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8002ad:	5b                   	pop    %ebx
  8002ae:	5e                   	pop    %esi
  8002af:	5f                   	pop    %edi
  8002b0:	5d                   	pop    %ebp
  8002b1:	c3                   	ret    

008002b2 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8002b2:	55                   	push   %ebp
  8002b3:	89 e5                	mov    %esp,%ebp
  8002b5:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  8002b8:	83 ec 0c             	sub    $0xc,%esp
  8002bb:	6a 00                	push   $0x0
  8002bd:	e8 8c 12 00 00       	call   80154e <sys_destroy_env>
  8002c2:	83 c4 10             	add    $0x10,%esp
}
  8002c5:	90                   	nop
  8002c6:	c9                   	leave  
  8002c7:	c3                   	ret    

008002c8 <exit>:

void
exit(void)
{
  8002c8:	55                   	push   %ebp
  8002c9:	89 e5                	mov    %esp,%ebp
  8002cb:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8002ce:	e8 e1 12 00 00       	call   8015b4 <sys_exit_env>
}
  8002d3:	90                   	nop
  8002d4:	c9                   	leave  
  8002d5:	c3                   	ret    

008002d6 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  8002d6:	55                   	push   %ebp
  8002d7:	89 e5                	mov    %esp,%ebp
  8002d9:	53                   	push   %ebx
  8002da:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  8002dd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8002e0:	8b 00                	mov    (%eax),%eax
  8002e2:	8d 48 01             	lea    0x1(%eax),%ecx
  8002e5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8002e8:	89 0a                	mov    %ecx,(%edx)
  8002ea:	8b 55 08             	mov    0x8(%ebp),%edx
  8002ed:	88 d1                	mov    %dl,%cl
  8002ef:	8b 55 0c             	mov    0xc(%ebp),%edx
  8002f2:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  8002f6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8002f9:	8b 00                	mov    (%eax),%eax
  8002fb:	3d ff 00 00 00       	cmp    $0xff,%eax
  800300:	75 30                	jne    800332 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800302:	8b 15 28 31 80 00    	mov    0x803128,%edx
  800308:	a0 40 30 80 00       	mov    0x803040,%al
  80030d:	0f b6 c0             	movzbl %al,%eax
  800310:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800313:	8b 09                	mov    (%ecx),%ecx
  800315:	89 cb                	mov    %ecx,%ebx
  800317:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80031a:	83 c1 08             	add    $0x8,%ecx
  80031d:	52                   	push   %edx
  80031e:	50                   	push   %eax
  80031f:	53                   	push   %ebx
  800320:	51                   	push   %ecx
  800321:	e8 a0 0f 00 00       	call   8012c6 <sys_cputs>
  800326:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800329:	8b 45 0c             	mov    0xc(%ebp),%eax
  80032c:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800332:	8b 45 0c             	mov    0xc(%ebp),%eax
  800335:	8b 40 04             	mov    0x4(%eax),%eax
  800338:	8d 50 01             	lea    0x1(%eax),%edx
  80033b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80033e:	89 50 04             	mov    %edx,0x4(%eax)
}
  800341:	90                   	nop
  800342:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800345:	c9                   	leave  
  800346:	c3                   	ret    

00800347 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800347:	55                   	push   %ebp
  800348:	89 e5                	mov    %esp,%ebp
  80034a:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800350:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800357:	00 00 00 
	b.cnt = 0;
  80035a:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800361:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800364:	ff 75 0c             	pushl  0xc(%ebp)
  800367:	ff 75 08             	pushl  0x8(%ebp)
  80036a:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800370:	50                   	push   %eax
  800371:	68 d6 02 80 00       	push   $0x8002d6
  800376:	e8 5a 02 00 00       	call   8005d5 <vprintfmt>
  80037b:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  80037e:	8b 15 28 31 80 00    	mov    0x803128,%edx
  800384:	a0 40 30 80 00       	mov    0x803040,%al
  800389:	0f b6 c0             	movzbl %al,%eax
  80038c:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800392:	52                   	push   %edx
  800393:	50                   	push   %eax
  800394:	51                   	push   %ecx
  800395:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80039b:	83 c0 08             	add    $0x8,%eax
  80039e:	50                   	push   %eax
  80039f:	e8 22 0f 00 00       	call   8012c6 <sys_cputs>
  8003a4:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8003a7:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  8003ae:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  8003b4:	c9                   	leave  
  8003b5:	c3                   	ret    

008003b6 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  8003b6:	55                   	push   %ebp
  8003b7:	89 e5                	mov    %esp,%ebp
  8003b9:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8003bc:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  8003c3:	8d 45 0c             	lea    0xc(%ebp),%eax
  8003c6:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8003c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8003cc:	83 ec 08             	sub    $0x8,%esp
  8003cf:	ff 75 f4             	pushl  -0xc(%ebp)
  8003d2:	50                   	push   %eax
  8003d3:	e8 6f ff ff ff       	call   800347 <vcprintf>
  8003d8:	83 c4 10             	add    $0x10,%esp
  8003db:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  8003de:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8003e1:	c9                   	leave  
  8003e2:	c3                   	ret    

008003e3 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  8003e3:	55                   	push   %ebp
  8003e4:	89 e5                	mov    %esp,%ebp
  8003e6:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8003e9:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  8003f0:	8b 45 08             	mov    0x8(%ebp),%eax
  8003f3:	c1 e0 08             	shl    $0x8,%eax
  8003f6:	a3 28 31 80 00       	mov    %eax,0x803128
	va_start(ap, fmt);
  8003fb:	8d 45 0c             	lea    0xc(%ebp),%eax
  8003fe:	83 c0 04             	add    $0x4,%eax
  800401:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800404:	8b 45 0c             	mov    0xc(%ebp),%eax
  800407:	83 ec 08             	sub    $0x8,%esp
  80040a:	ff 75 f4             	pushl  -0xc(%ebp)
  80040d:	50                   	push   %eax
  80040e:	e8 34 ff ff ff       	call   800347 <vcprintf>
  800413:	83 c4 10             	add    $0x10,%esp
  800416:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800419:	c7 05 28 31 80 00 00 	movl   $0x700,0x803128
  800420:	07 00 00 

	return cnt;
  800423:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800426:	c9                   	leave  
  800427:	c3                   	ret    

00800428 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800428:	55                   	push   %ebp
  800429:	89 e5                	mov    %esp,%ebp
  80042b:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  80042e:	e8 d7 0e 00 00       	call   80130a <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800433:	8d 45 0c             	lea    0xc(%ebp),%eax
  800436:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800439:	8b 45 08             	mov    0x8(%ebp),%eax
  80043c:	83 ec 08             	sub    $0x8,%esp
  80043f:	ff 75 f4             	pushl  -0xc(%ebp)
  800442:	50                   	push   %eax
  800443:	e8 ff fe ff ff       	call   800347 <vcprintf>
  800448:	83 c4 10             	add    $0x10,%esp
  80044b:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  80044e:	e8 d1 0e 00 00       	call   801324 <sys_unlock_cons>
	return cnt;
  800453:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800456:	c9                   	leave  
  800457:	c3                   	ret    

00800458 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800458:	55                   	push   %ebp
  800459:	89 e5                	mov    %esp,%ebp
  80045b:	53                   	push   %ebx
  80045c:	83 ec 14             	sub    $0x14,%esp
  80045f:	8b 45 10             	mov    0x10(%ebp),%eax
  800462:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800465:	8b 45 14             	mov    0x14(%ebp),%eax
  800468:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  80046b:	8b 45 18             	mov    0x18(%ebp),%eax
  80046e:	ba 00 00 00 00       	mov    $0x0,%edx
  800473:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800476:	77 55                	ja     8004cd <printnum+0x75>
  800478:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80047b:	72 05                	jb     800482 <printnum+0x2a>
  80047d:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800480:	77 4b                	ja     8004cd <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800482:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800485:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800488:	8b 45 18             	mov    0x18(%ebp),%eax
  80048b:	ba 00 00 00 00       	mov    $0x0,%edx
  800490:	52                   	push   %edx
  800491:	50                   	push   %eax
  800492:	ff 75 f4             	pushl  -0xc(%ebp)
  800495:	ff 75 f0             	pushl  -0x10(%ebp)
  800498:	e8 5f 15 00 00       	call   8019fc <__udivdi3>
  80049d:	83 c4 10             	add    $0x10,%esp
  8004a0:	83 ec 04             	sub    $0x4,%esp
  8004a3:	ff 75 20             	pushl  0x20(%ebp)
  8004a6:	53                   	push   %ebx
  8004a7:	ff 75 18             	pushl  0x18(%ebp)
  8004aa:	52                   	push   %edx
  8004ab:	50                   	push   %eax
  8004ac:	ff 75 0c             	pushl  0xc(%ebp)
  8004af:	ff 75 08             	pushl  0x8(%ebp)
  8004b2:	e8 a1 ff ff ff       	call   800458 <printnum>
  8004b7:	83 c4 20             	add    $0x20,%esp
  8004ba:	eb 1a                	jmp    8004d6 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8004bc:	83 ec 08             	sub    $0x8,%esp
  8004bf:	ff 75 0c             	pushl  0xc(%ebp)
  8004c2:	ff 75 20             	pushl  0x20(%ebp)
  8004c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8004c8:	ff d0                	call   *%eax
  8004ca:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  8004cd:	ff 4d 1c             	decl   0x1c(%ebp)
  8004d0:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  8004d4:	7f e6                	jg     8004bc <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8004d6:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8004d9:	bb 00 00 00 00       	mov    $0x0,%ebx
  8004de:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8004e1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8004e4:	53                   	push   %ebx
  8004e5:	51                   	push   %ecx
  8004e6:	52                   	push   %edx
  8004e7:	50                   	push   %eax
  8004e8:	e8 1f 16 00 00       	call   801b0c <__umoddi3>
  8004ed:	83 c4 10             	add    $0x10,%esp
  8004f0:	05 f4 20 80 00       	add    $0x8020f4,%eax
  8004f5:	8a 00                	mov    (%eax),%al
  8004f7:	0f be c0             	movsbl %al,%eax
  8004fa:	83 ec 08             	sub    $0x8,%esp
  8004fd:	ff 75 0c             	pushl  0xc(%ebp)
  800500:	50                   	push   %eax
  800501:	8b 45 08             	mov    0x8(%ebp),%eax
  800504:	ff d0                	call   *%eax
  800506:	83 c4 10             	add    $0x10,%esp
}
  800509:	90                   	nop
  80050a:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80050d:	c9                   	leave  
  80050e:	c3                   	ret    

0080050f <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  80050f:	55                   	push   %ebp
  800510:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800512:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800516:	7e 1c                	jle    800534 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800518:	8b 45 08             	mov    0x8(%ebp),%eax
  80051b:	8b 00                	mov    (%eax),%eax
  80051d:	8d 50 08             	lea    0x8(%eax),%edx
  800520:	8b 45 08             	mov    0x8(%ebp),%eax
  800523:	89 10                	mov    %edx,(%eax)
  800525:	8b 45 08             	mov    0x8(%ebp),%eax
  800528:	8b 00                	mov    (%eax),%eax
  80052a:	83 e8 08             	sub    $0x8,%eax
  80052d:	8b 50 04             	mov    0x4(%eax),%edx
  800530:	8b 00                	mov    (%eax),%eax
  800532:	eb 40                	jmp    800574 <getuint+0x65>
	else if (lflag)
  800534:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800538:	74 1e                	je     800558 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  80053a:	8b 45 08             	mov    0x8(%ebp),%eax
  80053d:	8b 00                	mov    (%eax),%eax
  80053f:	8d 50 04             	lea    0x4(%eax),%edx
  800542:	8b 45 08             	mov    0x8(%ebp),%eax
  800545:	89 10                	mov    %edx,(%eax)
  800547:	8b 45 08             	mov    0x8(%ebp),%eax
  80054a:	8b 00                	mov    (%eax),%eax
  80054c:	83 e8 04             	sub    $0x4,%eax
  80054f:	8b 00                	mov    (%eax),%eax
  800551:	ba 00 00 00 00       	mov    $0x0,%edx
  800556:	eb 1c                	jmp    800574 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800558:	8b 45 08             	mov    0x8(%ebp),%eax
  80055b:	8b 00                	mov    (%eax),%eax
  80055d:	8d 50 04             	lea    0x4(%eax),%edx
  800560:	8b 45 08             	mov    0x8(%ebp),%eax
  800563:	89 10                	mov    %edx,(%eax)
  800565:	8b 45 08             	mov    0x8(%ebp),%eax
  800568:	8b 00                	mov    (%eax),%eax
  80056a:	83 e8 04             	sub    $0x4,%eax
  80056d:	8b 00                	mov    (%eax),%eax
  80056f:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800574:	5d                   	pop    %ebp
  800575:	c3                   	ret    

00800576 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800576:	55                   	push   %ebp
  800577:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800579:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80057d:	7e 1c                	jle    80059b <getint+0x25>
		return va_arg(*ap, long long);
  80057f:	8b 45 08             	mov    0x8(%ebp),%eax
  800582:	8b 00                	mov    (%eax),%eax
  800584:	8d 50 08             	lea    0x8(%eax),%edx
  800587:	8b 45 08             	mov    0x8(%ebp),%eax
  80058a:	89 10                	mov    %edx,(%eax)
  80058c:	8b 45 08             	mov    0x8(%ebp),%eax
  80058f:	8b 00                	mov    (%eax),%eax
  800591:	83 e8 08             	sub    $0x8,%eax
  800594:	8b 50 04             	mov    0x4(%eax),%edx
  800597:	8b 00                	mov    (%eax),%eax
  800599:	eb 38                	jmp    8005d3 <getint+0x5d>
	else if (lflag)
  80059b:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80059f:	74 1a                	je     8005bb <getint+0x45>
		return va_arg(*ap, long);
  8005a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8005a4:	8b 00                	mov    (%eax),%eax
  8005a6:	8d 50 04             	lea    0x4(%eax),%edx
  8005a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8005ac:	89 10                	mov    %edx,(%eax)
  8005ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8005b1:	8b 00                	mov    (%eax),%eax
  8005b3:	83 e8 04             	sub    $0x4,%eax
  8005b6:	8b 00                	mov    (%eax),%eax
  8005b8:	99                   	cltd   
  8005b9:	eb 18                	jmp    8005d3 <getint+0x5d>
	else
		return va_arg(*ap, int);
  8005bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8005be:	8b 00                	mov    (%eax),%eax
  8005c0:	8d 50 04             	lea    0x4(%eax),%edx
  8005c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8005c6:	89 10                	mov    %edx,(%eax)
  8005c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8005cb:	8b 00                	mov    (%eax),%eax
  8005cd:	83 e8 04             	sub    $0x4,%eax
  8005d0:	8b 00                	mov    (%eax),%eax
  8005d2:	99                   	cltd   
}
  8005d3:	5d                   	pop    %ebp
  8005d4:	c3                   	ret    

008005d5 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8005d5:	55                   	push   %ebp
  8005d6:	89 e5                	mov    %esp,%ebp
  8005d8:	56                   	push   %esi
  8005d9:	53                   	push   %ebx
  8005da:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8005dd:	eb 17                	jmp    8005f6 <vprintfmt+0x21>
			if (ch == '\0')
  8005df:	85 db                	test   %ebx,%ebx
  8005e1:	0f 84 c1 03 00 00    	je     8009a8 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8005e7:	83 ec 08             	sub    $0x8,%esp
  8005ea:	ff 75 0c             	pushl  0xc(%ebp)
  8005ed:	53                   	push   %ebx
  8005ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8005f1:	ff d0                	call   *%eax
  8005f3:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8005f6:	8b 45 10             	mov    0x10(%ebp),%eax
  8005f9:	8d 50 01             	lea    0x1(%eax),%edx
  8005fc:	89 55 10             	mov    %edx,0x10(%ebp)
  8005ff:	8a 00                	mov    (%eax),%al
  800601:	0f b6 d8             	movzbl %al,%ebx
  800604:	83 fb 25             	cmp    $0x25,%ebx
  800607:	75 d6                	jne    8005df <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800609:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  80060d:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800614:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  80061b:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800622:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800629:	8b 45 10             	mov    0x10(%ebp),%eax
  80062c:	8d 50 01             	lea    0x1(%eax),%edx
  80062f:	89 55 10             	mov    %edx,0x10(%ebp)
  800632:	8a 00                	mov    (%eax),%al
  800634:	0f b6 d8             	movzbl %al,%ebx
  800637:	8d 43 dd             	lea    -0x23(%ebx),%eax
  80063a:	83 f8 5b             	cmp    $0x5b,%eax
  80063d:	0f 87 3d 03 00 00    	ja     800980 <vprintfmt+0x3ab>
  800643:	8b 04 85 18 21 80 00 	mov    0x802118(,%eax,4),%eax
  80064a:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  80064c:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800650:	eb d7                	jmp    800629 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800652:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800656:	eb d1                	jmp    800629 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800658:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  80065f:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800662:	89 d0                	mov    %edx,%eax
  800664:	c1 e0 02             	shl    $0x2,%eax
  800667:	01 d0                	add    %edx,%eax
  800669:	01 c0                	add    %eax,%eax
  80066b:	01 d8                	add    %ebx,%eax
  80066d:	83 e8 30             	sub    $0x30,%eax
  800670:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800673:	8b 45 10             	mov    0x10(%ebp),%eax
  800676:	8a 00                	mov    (%eax),%al
  800678:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  80067b:	83 fb 2f             	cmp    $0x2f,%ebx
  80067e:	7e 3e                	jle    8006be <vprintfmt+0xe9>
  800680:	83 fb 39             	cmp    $0x39,%ebx
  800683:	7f 39                	jg     8006be <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800685:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800688:	eb d5                	jmp    80065f <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  80068a:	8b 45 14             	mov    0x14(%ebp),%eax
  80068d:	83 c0 04             	add    $0x4,%eax
  800690:	89 45 14             	mov    %eax,0x14(%ebp)
  800693:	8b 45 14             	mov    0x14(%ebp),%eax
  800696:	83 e8 04             	sub    $0x4,%eax
  800699:	8b 00                	mov    (%eax),%eax
  80069b:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  80069e:	eb 1f                	jmp    8006bf <vprintfmt+0xea>

		case '.':
			if (width < 0)
  8006a0:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8006a4:	79 83                	jns    800629 <vprintfmt+0x54>
				width = 0;
  8006a6:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  8006ad:	e9 77 ff ff ff       	jmp    800629 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  8006b2:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  8006b9:	e9 6b ff ff ff       	jmp    800629 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  8006be:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  8006bf:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8006c3:	0f 89 60 ff ff ff    	jns    800629 <vprintfmt+0x54>
				width = precision, precision = -1;
  8006c9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8006cc:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8006cf:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  8006d6:	e9 4e ff ff ff       	jmp    800629 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8006db:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8006de:	e9 46 ff ff ff       	jmp    800629 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8006e3:	8b 45 14             	mov    0x14(%ebp),%eax
  8006e6:	83 c0 04             	add    $0x4,%eax
  8006e9:	89 45 14             	mov    %eax,0x14(%ebp)
  8006ec:	8b 45 14             	mov    0x14(%ebp),%eax
  8006ef:	83 e8 04             	sub    $0x4,%eax
  8006f2:	8b 00                	mov    (%eax),%eax
  8006f4:	83 ec 08             	sub    $0x8,%esp
  8006f7:	ff 75 0c             	pushl  0xc(%ebp)
  8006fa:	50                   	push   %eax
  8006fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8006fe:	ff d0                	call   *%eax
  800700:	83 c4 10             	add    $0x10,%esp
			break;
  800703:	e9 9b 02 00 00       	jmp    8009a3 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800708:	8b 45 14             	mov    0x14(%ebp),%eax
  80070b:	83 c0 04             	add    $0x4,%eax
  80070e:	89 45 14             	mov    %eax,0x14(%ebp)
  800711:	8b 45 14             	mov    0x14(%ebp),%eax
  800714:	83 e8 04             	sub    $0x4,%eax
  800717:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800719:	85 db                	test   %ebx,%ebx
  80071b:	79 02                	jns    80071f <vprintfmt+0x14a>
				err = -err;
  80071d:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  80071f:	83 fb 64             	cmp    $0x64,%ebx
  800722:	7f 0b                	jg     80072f <vprintfmt+0x15a>
  800724:	8b 34 9d 60 1f 80 00 	mov    0x801f60(,%ebx,4),%esi
  80072b:	85 f6                	test   %esi,%esi
  80072d:	75 19                	jne    800748 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  80072f:	53                   	push   %ebx
  800730:	68 05 21 80 00       	push   $0x802105
  800735:	ff 75 0c             	pushl  0xc(%ebp)
  800738:	ff 75 08             	pushl  0x8(%ebp)
  80073b:	e8 70 02 00 00       	call   8009b0 <printfmt>
  800740:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800743:	e9 5b 02 00 00       	jmp    8009a3 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800748:	56                   	push   %esi
  800749:	68 0e 21 80 00       	push   $0x80210e
  80074e:	ff 75 0c             	pushl  0xc(%ebp)
  800751:	ff 75 08             	pushl  0x8(%ebp)
  800754:	e8 57 02 00 00       	call   8009b0 <printfmt>
  800759:	83 c4 10             	add    $0x10,%esp
			break;
  80075c:	e9 42 02 00 00       	jmp    8009a3 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800761:	8b 45 14             	mov    0x14(%ebp),%eax
  800764:	83 c0 04             	add    $0x4,%eax
  800767:	89 45 14             	mov    %eax,0x14(%ebp)
  80076a:	8b 45 14             	mov    0x14(%ebp),%eax
  80076d:	83 e8 04             	sub    $0x4,%eax
  800770:	8b 30                	mov    (%eax),%esi
  800772:	85 f6                	test   %esi,%esi
  800774:	75 05                	jne    80077b <vprintfmt+0x1a6>
				p = "(null)";
  800776:	be 11 21 80 00       	mov    $0x802111,%esi
			if (width > 0 && padc != '-')
  80077b:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80077f:	7e 6d                	jle    8007ee <vprintfmt+0x219>
  800781:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800785:	74 67                	je     8007ee <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800787:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80078a:	83 ec 08             	sub    $0x8,%esp
  80078d:	50                   	push   %eax
  80078e:	56                   	push   %esi
  80078f:	e8 1e 03 00 00       	call   800ab2 <strnlen>
  800794:	83 c4 10             	add    $0x10,%esp
  800797:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  80079a:	eb 16                	jmp    8007b2 <vprintfmt+0x1dd>
					putch(padc, putdat);
  80079c:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  8007a0:	83 ec 08             	sub    $0x8,%esp
  8007a3:	ff 75 0c             	pushl  0xc(%ebp)
  8007a6:	50                   	push   %eax
  8007a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8007aa:	ff d0                	call   *%eax
  8007ac:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  8007af:	ff 4d e4             	decl   -0x1c(%ebp)
  8007b2:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8007b6:	7f e4                	jg     80079c <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8007b8:	eb 34                	jmp    8007ee <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  8007ba:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8007be:	74 1c                	je     8007dc <vprintfmt+0x207>
  8007c0:	83 fb 1f             	cmp    $0x1f,%ebx
  8007c3:	7e 05                	jle    8007ca <vprintfmt+0x1f5>
  8007c5:	83 fb 7e             	cmp    $0x7e,%ebx
  8007c8:	7e 12                	jle    8007dc <vprintfmt+0x207>
					putch('?', putdat);
  8007ca:	83 ec 08             	sub    $0x8,%esp
  8007cd:	ff 75 0c             	pushl  0xc(%ebp)
  8007d0:	6a 3f                	push   $0x3f
  8007d2:	8b 45 08             	mov    0x8(%ebp),%eax
  8007d5:	ff d0                	call   *%eax
  8007d7:	83 c4 10             	add    $0x10,%esp
  8007da:	eb 0f                	jmp    8007eb <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8007dc:	83 ec 08             	sub    $0x8,%esp
  8007df:	ff 75 0c             	pushl  0xc(%ebp)
  8007e2:	53                   	push   %ebx
  8007e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8007e6:	ff d0                	call   *%eax
  8007e8:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8007eb:	ff 4d e4             	decl   -0x1c(%ebp)
  8007ee:	89 f0                	mov    %esi,%eax
  8007f0:	8d 70 01             	lea    0x1(%eax),%esi
  8007f3:	8a 00                	mov    (%eax),%al
  8007f5:	0f be d8             	movsbl %al,%ebx
  8007f8:	85 db                	test   %ebx,%ebx
  8007fa:	74 24                	je     800820 <vprintfmt+0x24b>
  8007fc:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800800:	78 b8                	js     8007ba <vprintfmt+0x1e5>
  800802:	ff 4d e0             	decl   -0x20(%ebp)
  800805:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800809:	79 af                	jns    8007ba <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  80080b:	eb 13                	jmp    800820 <vprintfmt+0x24b>
				putch(' ', putdat);
  80080d:	83 ec 08             	sub    $0x8,%esp
  800810:	ff 75 0c             	pushl  0xc(%ebp)
  800813:	6a 20                	push   $0x20
  800815:	8b 45 08             	mov    0x8(%ebp),%eax
  800818:	ff d0                	call   *%eax
  80081a:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  80081d:	ff 4d e4             	decl   -0x1c(%ebp)
  800820:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800824:	7f e7                	jg     80080d <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800826:	e9 78 01 00 00       	jmp    8009a3 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  80082b:	83 ec 08             	sub    $0x8,%esp
  80082e:	ff 75 e8             	pushl  -0x18(%ebp)
  800831:	8d 45 14             	lea    0x14(%ebp),%eax
  800834:	50                   	push   %eax
  800835:	e8 3c fd ff ff       	call   800576 <getint>
  80083a:	83 c4 10             	add    $0x10,%esp
  80083d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800840:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800843:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800846:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800849:	85 d2                	test   %edx,%edx
  80084b:	79 23                	jns    800870 <vprintfmt+0x29b>
				putch('-', putdat);
  80084d:	83 ec 08             	sub    $0x8,%esp
  800850:	ff 75 0c             	pushl  0xc(%ebp)
  800853:	6a 2d                	push   $0x2d
  800855:	8b 45 08             	mov    0x8(%ebp),%eax
  800858:	ff d0                	call   *%eax
  80085a:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  80085d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800860:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800863:	f7 d8                	neg    %eax
  800865:	83 d2 00             	adc    $0x0,%edx
  800868:	f7 da                	neg    %edx
  80086a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80086d:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800870:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800877:	e9 bc 00 00 00       	jmp    800938 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  80087c:	83 ec 08             	sub    $0x8,%esp
  80087f:	ff 75 e8             	pushl  -0x18(%ebp)
  800882:	8d 45 14             	lea    0x14(%ebp),%eax
  800885:	50                   	push   %eax
  800886:	e8 84 fc ff ff       	call   80050f <getuint>
  80088b:	83 c4 10             	add    $0x10,%esp
  80088e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800891:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800894:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80089b:	e9 98 00 00 00       	jmp    800938 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  8008a0:	83 ec 08             	sub    $0x8,%esp
  8008a3:	ff 75 0c             	pushl  0xc(%ebp)
  8008a6:	6a 58                	push   $0x58
  8008a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8008ab:	ff d0                	call   *%eax
  8008ad:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8008b0:	83 ec 08             	sub    $0x8,%esp
  8008b3:	ff 75 0c             	pushl  0xc(%ebp)
  8008b6:	6a 58                	push   $0x58
  8008b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8008bb:	ff d0                	call   *%eax
  8008bd:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8008c0:	83 ec 08             	sub    $0x8,%esp
  8008c3:	ff 75 0c             	pushl  0xc(%ebp)
  8008c6:	6a 58                	push   $0x58
  8008c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8008cb:	ff d0                	call   *%eax
  8008cd:	83 c4 10             	add    $0x10,%esp
			break;
  8008d0:	e9 ce 00 00 00       	jmp    8009a3 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  8008d5:	83 ec 08             	sub    $0x8,%esp
  8008d8:	ff 75 0c             	pushl  0xc(%ebp)
  8008db:	6a 30                	push   $0x30
  8008dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8008e0:	ff d0                	call   *%eax
  8008e2:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  8008e5:	83 ec 08             	sub    $0x8,%esp
  8008e8:	ff 75 0c             	pushl  0xc(%ebp)
  8008eb:	6a 78                	push   $0x78
  8008ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8008f0:	ff d0                	call   *%eax
  8008f2:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  8008f5:	8b 45 14             	mov    0x14(%ebp),%eax
  8008f8:	83 c0 04             	add    $0x4,%eax
  8008fb:	89 45 14             	mov    %eax,0x14(%ebp)
  8008fe:	8b 45 14             	mov    0x14(%ebp),%eax
  800901:	83 e8 04             	sub    $0x4,%eax
  800904:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  800906:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800909:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  800910:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  800917:	eb 1f                	jmp    800938 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  800919:	83 ec 08             	sub    $0x8,%esp
  80091c:	ff 75 e8             	pushl  -0x18(%ebp)
  80091f:	8d 45 14             	lea    0x14(%ebp),%eax
  800922:	50                   	push   %eax
  800923:	e8 e7 fb ff ff       	call   80050f <getuint>
  800928:	83 c4 10             	add    $0x10,%esp
  80092b:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80092e:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  800931:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  800938:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  80093c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80093f:	83 ec 04             	sub    $0x4,%esp
  800942:	52                   	push   %edx
  800943:	ff 75 e4             	pushl  -0x1c(%ebp)
  800946:	50                   	push   %eax
  800947:	ff 75 f4             	pushl  -0xc(%ebp)
  80094a:	ff 75 f0             	pushl  -0x10(%ebp)
  80094d:	ff 75 0c             	pushl  0xc(%ebp)
  800950:	ff 75 08             	pushl  0x8(%ebp)
  800953:	e8 00 fb ff ff       	call   800458 <printnum>
  800958:	83 c4 20             	add    $0x20,%esp
			break;
  80095b:	eb 46                	jmp    8009a3 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  80095d:	83 ec 08             	sub    $0x8,%esp
  800960:	ff 75 0c             	pushl  0xc(%ebp)
  800963:	53                   	push   %ebx
  800964:	8b 45 08             	mov    0x8(%ebp),%eax
  800967:	ff d0                	call   *%eax
  800969:	83 c4 10             	add    $0x10,%esp
			break;
  80096c:	eb 35                	jmp    8009a3 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  80096e:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  800975:	eb 2c                	jmp    8009a3 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  800977:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  80097e:	eb 23                	jmp    8009a3 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  800980:	83 ec 08             	sub    $0x8,%esp
  800983:	ff 75 0c             	pushl  0xc(%ebp)
  800986:	6a 25                	push   $0x25
  800988:	8b 45 08             	mov    0x8(%ebp),%eax
  80098b:	ff d0                	call   *%eax
  80098d:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  800990:	ff 4d 10             	decl   0x10(%ebp)
  800993:	eb 03                	jmp    800998 <vprintfmt+0x3c3>
  800995:	ff 4d 10             	decl   0x10(%ebp)
  800998:	8b 45 10             	mov    0x10(%ebp),%eax
  80099b:	48                   	dec    %eax
  80099c:	8a 00                	mov    (%eax),%al
  80099e:	3c 25                	cmp    $0x25,%al
  8009a0:	75 f3                	jne    800995 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  8009a2:	90                   	nop
		}
	}
  8009a3:	e9 35 fc ff ff       	jmp    8005dd <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  8009a8:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  8009a9:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8009ac:	5b                   	pop    %ebx
  8009ad:	5e                   	pop    %esi
  8009ae:	5d                   	pop    %ebp
  8009af:	c3                   	ret    

008009b0 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  8009b0:	55                   	push   %ebp
  8009b1:	89 e5                	mov    %esp,%ebp
  8009b3:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  8009b6:	8d 45 10             	lea    0x10(%ebp),%eax
  8009b9:	83 c0 04             	add    $0x4,%eax
  8009bc:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  8009bf:	8b 45 10             	mov    0x10(%ebp),%eax
  8009c2:	ff 75 f4             	pushl  -0xc(%ebp)
  8009c5:	50                   	push   %eax
  8009c6:	ff 75 0c             	pushl  0xc(%ebp)
  8009c9:	ff 75 08             	pushl  0x8(%ebp)
  8009cc:	e8 04 fc ff ff       	call   8005d5 <vprintfmt>
  8009d1:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  8009d4:	90                   	nop
  8009d5:	c9                   	leave  
  8009d6:	c3                   	ret    

008009d7 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  8009d7:	55                   	push   %ebp
  8009d8:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  8009da:	8b 45 0c             	mov    0xc(%ebp),%eax
  8009dd:	8b 40 08             	mov    0x8(%eax),%eax
  8009e0:	8d 50 01             	lea    0x1(%eax),%edx
  8009e3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8009e6:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  8009e9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8009ec:	8b 10                	mov    (%eax),%edx
  8009ee:	8b 45 0c             	mov    0xc(%ebp),%eax
  8009f1:	8b 40 04             	mov    0x4(%eax),%eax
  8009f4:	39 c2                	cmp    %eax,%edx
  8009f6:	73 12                	jae    800a0a <sprintputch+0x33>
		*b->buf++ = ch;
  8009f8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8009fb:	8b 00                	mov    (%eax),%eax
  8009fd:	8d 48 01             	lea    0x1(%eax),%ecx
  800a00:	8b 55 0c             	mov    0xc(%ebp),%edx
  800a03:	89 0a                	mov    %ecx,(%edx)
  800a05:	8b 55 08             	mov    0x8(%ebp),%edx
  800a08:	88 10                	mov    %dl,(%eax)
}
  800a0a:	90                   	nop
  800a0b:	5d                   	pop    %ebp
  800a0c:	c3                   	ret    

00800a0d <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  800a0d:	55                   	push   %ebp
  800a0e:	89 e5                	mov    %esp,%ebp
  800a10:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  800a13:	8b 45 08             	mov    0x8(%ebp),%eax
  800a16:	89 45 ec             	mov    %eax,-0x14(%ebp)
  800a19:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a1c:	8d 50 ff             	lea    -0x1(%eax),%edx
  800a1f:	8b 45 08             	mov    0x8(%ebp),%eax
  800a22:	01 d0                	add    %edx,%eax
  800a24:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800a27:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  800a2e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800a32:	74 06                	je     800a3a <vsnprintf+0x2d>
  800a34:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800a38:	7f 07                	jg     800a41 <vsnprintf+0x34>
		return -E_INVAL;
  800a3a:	b8 03 00 00 00       	mov    $0x3,%eax
  800a3f:	eb 20                	jmp    800a61 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  800a41:	ff 75 14             	pushl  0x14(%ebp)
  800a44:	ff 75 10             	pushl  0x10(%ebp)
  800a47:	8d 45 ec             	lea    -0x14(%ebp),%eax
  800a4a:	50                   	push   %eax
  800a4b:	68 d7 09 80 00       	push   $0x8009d7
  800a50:	e8 80 fb ff ff       	call   8005d5 <vprintfmt>
  800a55:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  800a58:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800a5b:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  800a5e:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800a61:	c9                   	leave  
  800a62:	c3                   	ret    

00800a63 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  800a63:	55                   	push   %ebp
  800a64:	89 e5                	mov    %esp,%ebp
  800a66:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  800a69:	8d 45 10             	lea    0x10(%ebp),%eax
  800a6c:	83 c0 04             	add    $0x4,%eax
  800a6f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  800a72:	8b 45 10             	mov    0x10(%ebp),%eax
  800a75:	ff 75 f4             	pushl  -0xc(%ebp)
  800a78:	50                   	push   %eax
  800a79:	ff 75 0c             	pushl  0xc(%ebp)
  800a7c:	ff 75 08             	pushl  0x8(%ebp)
  800a7f:	e8 89 ff ff ff       	call   800a0d <vsnprintf>
  800a84:	83 c4 10             	add    $0x10,%esp
  800a87:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  800a8a:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800a8d:	c9                   	leave  
  800a8e:	c3                   	ret    

00800a8f <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  800a8f:	55                   	push   %ebp
  800a90:	89 e5                	mov    %esp,%ebp
  800a92:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  800a95:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800a9c:	eb 06                	jmp    800aa4 <strlen+0x15>
		n++;
  800a9e:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  800aa1:	ff 45 08             	incl   0x8(%ebp)
  800aa4:	8b 45 08             	mov    0x8(%ebp),%eax
  800aa7:	8a 00                	mov    (%eax),%al
  800aa9:	84 c0                	test   %al,%al
  800aab:	75 f1                	jne    800a9e <strlen+0xf>
		n++;
	return n;
  800aad:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800ab0:	c9                   	leave  
  800ab1:	c3                   	ret    

00800ab2 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  800ab2:	55                   	push   %ebp
  800ab3:	89 e5                	mov    %esp,%ebp
  800ab5:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800ab8:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800abf:	eb 09                	jmp    800aca <strnlen+0x18>
		n++;
  800ac1:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  800ac4:	ff 45 08             	incl   0x8(%ebp)
  800ac7:	ff 4d 0c             	decl   0xc(%ebp)
  800aca:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800ace:	74 09                	je     800ad9 <strnlen+0x27>
  800ad0:	8b 45 08             	mov    0x8(%ebp),%eax
  800ad3:	8a 00                	mov    (%eax),%al
  800ad5:	84 c0                	test   %al,%al
  800ad7:	75 e8                	jne    800ac1 <strnlen+0xf>
		n++;
	return n;
  800ad9:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800adc:	c9                   	leave  
  800add:	c3                   	ret    

00800ade <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  800ade:	55                   	push   %ebp
  800adf:	89 e5                	mov    %esp,%ebp
  800ae1:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  800ae4:	8b 45 08             	mov    0x8(%ebp),%eax
  800ae7:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  800aea:	90                   	nop
  800aeb:	8b 45 08             	mov    0x8(%ebp),%eax
  800aee:	8d 50 01             	lea    0x1(%eax),%edx
  800af1:	89 55 08             	mov    %edx,0x8(%ebp)
  800af4:	8b 55 0c             	mov    0xc(%ebp),%edx
  800af7:	8d 4a 01             	lea    0x1(%edx),%ecx
  800afa:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800afd:	8a 12                	mov    (%edx),%dl
  800aff:	88 10                	mov    %dl,(%eax)
  800b01:	8a 00                	mov    (%eax),%al
  800b03:	84 c0                	test   %al,%al
  800b05:	75 e4                	jne    800aeb <strcpy+0xd>
		/* do nothing */;
	return ret;
  800b07:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800b0a:	c9                   	leave  
  800b0b:	c3                   	ret    

00800b0c <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  800b0c:	55                   	push   %ebp
  800b0d:	89 e5                	mov    %esp,%ebp
  800b0f:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  800b12:	8b 45 08             	mov    0x8(%ebp),%eax
  800b15:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  800b18:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800b1f:	eb 1f                	jmp    800b40 <strncpy+0x34>
		*dst++ = *src;
  800b21:	8b 45 08             	mov    0x8(%ebp),%eax
  800b24:	8d 50 01             	lea    0x1(%eax),%edx
  800b27:	89 55 08             	mov    %edx,0x8(%ebp)
  800b2a:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b2d:	8a 12                	mov    (%edx),%dl
  800b2f:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  800b31:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b34:	8a 00                	mov    (%eax),%al
  800b36:	84 c0                	test   %al,%al
  800b38:	74 03                	je     800b3d <strncpy+0x31>
			src++;
  800b3a:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  800b3d:	ff 45 fc             	incl   -0x4(%ebp)
  800b40:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800b43:	3b 45 10             	cmp    0x10(%ebp),%eax
  800b46:	72 d9                	jb     800b21 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  800b48:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800b4b:	c9                   	leave  
  800b4c:	c3                   	ret    

00800b4d <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  800b4d:	55                   	push   %ebp
  800b4e:	89 e5                	mov    %esp,%ebp
  800b50:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  800b53:	8b 45 08             	mov    0x8(%ebp),%eax
  800b56:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  800b59:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800b5d:	74 30                	je     800b8f <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  800b5f:	eb 16                	jmp    800b77 <strlcpy+0x2a>
			*dst++ = *src++;
  800b61:	8b 45 08             	mov    0x8(%ebp),%eax
  800b64:	8d 50 01             	lea    0x1(%eax),%edx
  800b67:	89 55 08             	mov    %edx,0x8(%ebp)
  800b6a:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b6d:	8d 4a 01             	lea    0x1(%edx),%ecx
  800b70:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  800b73:	8a 12                	mov    (%edx),%dl
  800b75:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  800b77:	ff 4d 10             	decl   0x10(%ebp)
  800b7a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800b7e:	74 09                	je     800b89 <strlcpy+0x3c>
  800b80:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b83:	8a 00                	mov    (%eax),%al
  800b85:	84 c0                	test   %al,%al
  800b87:	75 d8                	jne    800b61 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  800b89:	8b 45 08             	mov    0x8(%ebp),%eax
  800b8c:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  800b8f:	8b 55 08             	mov    0x8(%ebp),%edx
  800b92:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800b95:	29 c2                	sub    %eax,%edx
  800b97:	89 d0                	mov    %edx,%eax
}
  800b99:	c9                   	leave  
  800b9a:	c3                   	ret    

00800b9b <strcmp>:

int
strcmp(const char *p, const char *q)
{
  800b9b:	55                   	push   %ebp
  800b9c:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  800b9e:	eb 06                	jmp    800ba6 <strcmp+0xb>
		p++, q++;
  800ba0:	ff 45 08             	incl   0x8(%ebp)
  800ba3:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  800ba6:	8b 45 08             	mov    0x8(%ebp),%eax
  800ba9:	8a 00                	mov    (%eax),%al
  800bab:	84 c0                	test   %al,%al
  800bad:	74 0e                	je     800bbd <strcmp+0x22>
  800baf:	8b 45 08             	mov    0x8(%ebp),%eax
  800bb2:	8a 10                	mov    (%eax),%dl
  800bb4:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bb7:	8a 00                	mov    (%eax),%al
  800bb9:	38 c2                	cmp    %al,%dl
  800bbb:	74 e3                	je     800ba0 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  800bbd:	8b 45 08             	mov    0x8(%ebp),%eax
  800bc0:	8a 00                	mov    (%eax),%al
  800bc2:	0f b6 d0             	movzbl %al,%edx
  800bc5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bc8:	8a 00                	mov    (%eax),%al
  800bca:	0f b6 c0             	movzbl %al,%eax
  800bcd:	29 c2                	sub    %eax,%edx
  800bcf:	89 d0                	mov    %edx,%eax
}
  800bd1:	5d                   	pop    %ebp
  800bd2:	c3                   	ret    

00800bd3 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  800bd3:	55                   	push   %ebp
  800bd4:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  800bd6:	eb 09                	jmp    800be1 <strncmp+0xe>
		n--, p++, q++;
  800bd8:	ff 4d 10             	decl   0x10(%ebp)
  800bdb:	ff 45 08             	incl   0x8(%ebp)
  800bde:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  800be1:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800be5:	74 17                	je     800bfe <strncmp+0x2b>
  800be7:	8b 45 08             	mov    0x8(%ebp),%eax
  800bea:	8a 00                	mov    (%eax),%al
  800bec:	84 c0                	test   %al,%al
  800bee:	74 0e                	je     800bfe <strncmp+0x2b>
  800bf0:	8b 45 08             	mov    0x8(%ebp),%eax
  800bf3:	8a 10                	mov    (%eax),%dl
  800bf5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bf8:	8a 00                	mov    (%eax),%al
  800bfa:	38 c2                	cmp    %al,%dl
  800bfc:	74 da                	je     800bd8 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  800bfe:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800c02:	75 07                	jne    800c0b <strncmp+0x38>
		return 0;
  800c04:	b8 00 00 00 00       	mov    $0x0,%eax
  800c09:	eb 14                	jmp    800c1f <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  800c0b:	8b 45 08             	mov    0x8(%ebp),%eax
  800c0e:	8a 00                	mov    (%eax),%al
  800c10:	0f b6 d0             	movzbl %al,%edx
  800c13:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c16:	8a 00                	mov    (%eax),%al
  800c18:	0f b6 c0             	movzbl %al,%eax
  800c1b:	29 c2                	sub    %eax,%edx
  800c1d:	89 d0                	mov    %edx,%eax
}
  800c1f:	5d                   	pop    %ebp
  800c20:	c3                   	ret    

00800c21 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  800c21:	55                   	push   %ebp
  800c22:	89 e5                	mov    %esp,%ebp
  800c24:	83 ec 04             	sub    $0x4,%esp
  800c27:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c2a:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800c2d:	eb 12                	jmp    800c41 <strchr+0x20>
		if (*s == c)
  800c2f:	8b 45 08             	mov    0x8(%ebp),%eax
  800c32:	8a 00                	mov    (%eax),%al
  800c34:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800c37:	75 05                	jne    800c3e <strchr+0x1d>
			return (char *) s;
  800c39:	8b 45 08             	mov    0x8(%ebp),%eax
  800c3c:	eb 11                	jmp    800c4f <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  800c3e:	ff 45 08             	incl   0x8(%ebp)
  800c41:	8b 45 08             	mov    0x8(%ebp),%eax
  800c44:	8a 00                	mov    (%eax),%al
  800c46:	84 c0                	test   %al,%al
  800c48:	75 e5                	jne    800c2f <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  800c4a:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800c4f:	c9                   	leave  
  800c50:	c3                   	ret    

00800c51 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  800c51:	55                   	push   %ebp
  800c52:	89 e5                	mov    %esp,%ebp
  800c54:	83 ec 04             	sub    $0x4,%esp
  800c57:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c5a:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  800c5d:	eb 0d                	jmp    800c6c <strfind+0x1b>
		if (*s == c)
  800c5f:	8b 45 08             	mov    0x8(%ebp),%eax
  800c62:	8a 00                	mov    (%eax),%al
  800c64:	3a 45 fc             	cmp    -0x4(%ebp),%al
  800c67:	74 0e                	je     800c77 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  800c69:	ff 45 08             	incl   0x8(%ebp)
  800c6c:	8b 45 08             	mov    0x8(%ebp),%eax
  800c6f:	8a 00                	mov    (%eax),%al
  800c71:	84 c0                	test   %al,%al
  800c73:	75 ea                	jne    800c5f <strfind+0xe>
  800c75:	eb 01                	jmp    800c78 <strfind+0x27>
		if (*s == c)
			break;
  800c77:	90                   	nop
	return (char *) s;
  800c78:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800c7b:	c9                   	leave  
  800c7c:	c3                   	ret    

00800c7d <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  800c7d:	55                   	push   %ebp
  800c7e:	89 e5                	mov    %esp,%ebp
  800c80:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  800c83:	8b 45 08             	mov    0x8(%ebp),%eax
  800c86:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  800c89:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800c8d:	76 63                	jbe    800cf2 <memset+0x75>
		uint64 data_block = c;
  800c8f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c92:	99                   	cltd   
  800c93:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c96:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  800c99:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c9c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c9f:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  800ca3:	c1 e0 08             	shl    $0x8,%eax
  800ca6:	09 45 f0             	or     %eax,-0x10(%ebp)
  800ca9:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  800cac:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800caf:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800cb2:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  800cb6:	c1 e0 10             	shl    $0x10,%eax
  800cb9:	09 45 f0             	or     %eax,-0x10(%ebp)
  800cbc:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  800cbf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800cc2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800cc5:	89 c2                	mov    %eax,%edx
  800cc7:	b8 00 00 00 00       	mov    $0x0,%eax
  800ccc:	09 45 f0             	or     %eax,-0x10(%ebp)
  800ccf:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  800cd2:	eb 18                	jmp    800cec <memset+0x6f>
			*p64++ = data_block, n -= 8;
  800cd4:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  800cd7:	8d 41 08             	lea    0x8(%ecx),%eax
  800cda:	89 45 fc             	mov    %eax,-0x4(%ebp)
  800cdd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ce0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800ce3:	89 01                	mov    %eax,(%ecx)
  800ce5:	89 51 04             	mov    %edx,0x4(%ecx)
  800ce8:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  800cec:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800cf0:	77 e2                	ja     800cd4 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  800cf2:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800cf6:	74 23                	je     800d1b <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  800cf8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800cfb:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  800cfe:	eb 0e                	jmp    800d0e <memset+0x91>
			*p8++ = (uint8)c;
  800d00:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800d03:	8d 50 01             	lea    0x1(%eax),%edx
  800d06:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800d09:	8b 55 0c             	mov    0xc(%ebp),%edx
  800d0c:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  800d0e:	8b 45 10             	mov    0x10(%ebp),%eax
  800d11:	8d 50 ff             	lea    -0x1(%eax),%edx
  800d14:	89 55 10             	mov    %edx,0x10(%ebp)
  800d17:	85 c0                	test   %eax,%eax
  800d19:	75 e5                	jne    800d00 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  800d1b:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800d1e:	c9                   	leave  
  800d1f:	c3                   	ret    

00800d20 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  800d20:	55                   	push   %ebp
  800d21:	89 e5                	mov    %esp,%ebp
  800d23:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  800d26:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d29:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  800d2c:	8b 45 08             	mov    0x8(%ebp),%eax
  800d2f:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  800d32:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800d36:	76 24                	jbe    800d5c <memcpy+0x3c>
		while(n >= 8){
  800d38:	eb 1c                	jmp    800d56 <memcpy+0x36>
			*d64 = *s64;
  800d3a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d3d:	8b 50 04             	mov    0x4(%eax),%edx
  800d40:	8b 00                	mov    (%eax),%eax
  800d42:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  800d45:	89 01                	mov    %eax,(%ecx)
  800d47:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  800d4a:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  800d4e:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  800d52:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  800d56:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  800d5a:	77 de                	ja     800d3a <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  800d5c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800d60:	74 31                	je     800d93 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  800d62:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800d65:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  800d68:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800d6b:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  800d6e:	eb 16                	jmp    800d86 <memcpy+0x66>
			*d8++ = *s8++;
  800d70:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d73:	8d 50 01             	lea    0x1(%eax),%edx
  800d76:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800d79:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d7c:	8d 4a 01             	lea    0x1(%edx),%ecx
  800d7f:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  800d82:	8a 12                	mov    (%edx),%dl
  800d84:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  800d86:	8b 45 10             	mov    0x10(%ebp),%eax
  800d89:	8d 50 ff             	lea    -0x1(%eax),%edx
  800d8c:	89 55 10             	mov    %edx,0x10(%ebp)
  800d8f:	85 c0                	test   %eax,%eax
  800d91:	75 dd                	jne    800d70 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  800d93:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800d96:	c9                   	leave  
  800d97:	c3                   	ret    

00800d98 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  800d98:	55                   	push   %ebp
  800d99:	89 e5                	mov    %esp,%ebp
  800d9b:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  800d9e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800da1:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  800da4:	8b 45 08             	mov    0x8(%ebp),%eax
  800da7:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  800daa:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800dad:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800db0:	73 50                	jae    800e02 <memmove+0x6a>
  800db2:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800db5:	8b 45 10             	mov    0x10(%ebp),%eax
  800db8:	01 d0                	add    %edx,%eax
  800dba:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800dbd:	76 43                	jbe    800e02 <memmove+0x6a>
		s += n;
  800dbf:	8b 45 10             	mov    0x10(%ebp),%eax
  800dc2:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  800dc5:	8b 45 10             	mov    0x10(%ebp),%eax
  800dc8:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  800dcb:	eb 10                	jmp    800ddd <memmove+0x45>
			*--d = *--s;
  800dcd:	ff 4d f8             	decl   -0x8(%ebp)
  800dd0:	ff 4d fc             	decl   -0x4(%ebp)
  800dd3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800dd6:	8a 10                	mov    (%eax),%dl
  800dd8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800ddb:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  800ddd:	8b 45 10             	mov    0x10(%ebp),%eax
  800de0:	8d 50 ff             	lea    -0x1(%eax),%edx
  800de3:	89 55 10             	mov    %edx,0x10(%ebp)
  800de6:	85 c0                	test   %eax,%eax
  800de8:	75 e3                	jne    800dcd <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  800dea:	eb 23                	jmp    800e0f <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  800dec:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800def:	8d 50 01             	lea    0x1(%eax),%edx
  800df2:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800df5:	8b 55 fc             	mov    -0x4(%ebp),%edx
  800df8:	8d 4a 01             	lea    0x1(%edx),%ecx
  800dfb:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  800dfe:	8a 12                	mov    (%edx),%dl
  800e00:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  800e02:	8b 45 10             	mov    0x10(%ebp),%eax
  800e05:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e08:	89 55 10             	mov    %edx,0x10(%ebp)
  800e0b:	85 c0                	test   %eax,%eax
  800e0d:	75 dd                	jne    800dec <memmove+0x54>
			*d++ = *s++;

	return dst;
  800e0f:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800e12:	c9                   	leave  
  800e13:	c3                   	ret    

00800e14 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  800e14:	55                   	push   %ebp
  800e15:	89 e5                	mov    %esp,%ebp
  800e17:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  800e1a:	8b 45 08             	mov    0x8(%ebp),%eax
  800e1d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  800e20:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e23:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  800e26:	eb 2a                	jmp    800e52 <memcmp+0x3e>
		if (*s1 != *s2)
  800e28:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e2b:	8a 10                	mov    (%eax),%dl
  800e2d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e30:	8a 00                	mov    (%eax),%al
  800e32:	38 c2                	cmp    %al,%dl
  800e34:	74 16                	je     800e4c <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  800e36:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800e39:	8a 00                	mov    (%eax),%al
  800e3b:	0f b6 d0             	movzbl %al,%edx
  800e3e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800e41:	8a 00                	mov    (%eax),%al
  800e43:	0f b6 c0             	movzbl %al,%eax
  800e46:	29 c2                	sub    %eax,%edx
  800e48:	89 d0                	mov    %edx,%eax
  800e4a:	eb 18                	jmp    800e64 <memcmp+0x50>
		s1++, s2++;
  800e4c:	ff 45 fc             	incl   -0x4(%ebp)
  800e4f:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  800e52:	8b 45 10             	mov    0x10(%ebp),%eax
  800e55:	8d 50 ff             	lea    -0x1(%eax),%edx
  800e58:	89 55 10             	mov    %edx,0x10(%ebp)
  800e5b:	85 c0                	test   %eax,%eax
  800e5d:	75 c9                	jne    800e28 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  800e5f:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800e64:	c9                   	leave  
  800e65:	c3                   	ret    

00800e66 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  800e66:	55                   	push   %ebp
  800e67:	89 e5                	mov    %esp,%ebp
  800e69:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  800e6c:	8b 55 08             	mov    0x8(%ebp),%edx
  800e6f:	8b 45 10             	mov    0x10(%ebp),%eax
  800e72:	01 d0                	add    %edx,%eax
  800e74:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  800e77:	eb 15                	jmp    800e8e <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  800e79:	8b 45 08             	mov    0x8(%ebp),%eax
  800e7c:	8a 00                	mov    (%eax),%al
  800e7e:	0f b6 d0             	movzbl %al,%edx
  800e81:	8b 45 0c             	mov    0xc(%ebp),%eax
  800e84:	0f b6 c0             	movzbl %al,%eax
  800e87:	39 c2                	cmp    %eax,%edx
  800e89:	74 0d                	je     800e98 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  800e8b:	ff 45 08             	incl   0x8(%ebp)
  800e8e:	8b 45 08             	mov    0x8(%ebp),%eax
  800e91:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  800e94:	72 e3                	jb     800e79 <memfind+0x13>
  800e96:	eb 01                	jmp    800e99 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  800e98:	90                   	nop
	return (void *) s;
  800e99:	8b 45 08             	mov    0x8(%ebp),%eax
}
  800e9c:	c9                   	leave  
  800e9d:	c3                   	ret    

00800e9e <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  800e9e:	55                   	push   %ebp
  800e9f:	89 e5                	mov    %esp,%ebp
  800ea1:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  800ea4:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  800eab:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  800eb2:	eb 03                	jmp    800eb7 <strtol+0x19>
		s++;
  800eb4:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  800eb7:	8b 45 08             	mov    0x8(%ebp),%eax
  800eba:	8a 00                	mov    (%eax),%al
  800ebc:	3c 20                	cmp    $0x20,%al
  800ebe:	74 f4                	je     800eb4 <strtol+0x16>
  800ec0:	8b 45 08             	mov    0x8(%ebp),%eax
  800ec3:	8a 00                	mov    (%eax),%al
  800ec5:	3c 09                	cmp    $0x9,%al
  800ec7:	74 eb                	je     800eb4 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  800ec9:	8b 45 08             	mov    0x8(%ebp),%eax
  800ecc:	8a 00                	mov    (%eax),%al
  800ece:	3c 2b                	cmp    $0x2b,%al
  800ed0:	75 05                	jne    800ed7 <strtol+0x39>
		s++;
  800ed2:	ff 45 08             	incl   0x8(%ebp)
  800ed5:	eb 13                	jmp    800eea <strtol+0x4c>
	else if (*s == '-')
  800ed7:	8b 45 08             	mov    0x8(%ebp),%eax
  800eda:	8a 00                	mov    (%eax),%al
  800edc:	3c 2d                	cmp    $0x2d,%al
  800ede:	75 0a                	jne    800eea <strtol+0x4c>
		s++, neg = 1;
  800ee0:	ff 45 08             	incl   0x8(%ebp)
  800ee3:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  800eea:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800eee:	74 06                	je     800ef6 <strtol+0x58>
  800ef0:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  800ef4:	75 20                	jne    800f16 <strtol+0x78>
  800ef6:	8b 45 08             	mov    0x8(%ebp),%eax
  800ef9:	8a 00                	mov    (%eax),%al
  800efb:	3c 30                	cmp    $0x30,%al
  800efd:	75 17                	jne    800f16 <strtol+0x78>
  800eff:	8b 45 08             	mov    0x8(%ebp),%eax
  800f02:	40                   	inc    %eax
  800f03:	8a 00                	mov    (%eax),%al
  800f05:	3c 78                	cmp    $0x78,%al
  800f07:	75 0d                	jne    800f16 <strtol+0x78>
		s += 2, base = 16;
  800f09:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  800f0d:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  800f14:	eb 28                	jmp    800f3e <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  800f16:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f1a:	75 15                	jne    800f31 <strtol+0x93>
  800f1c:	8b 45 08             	mov    0x8(%ebp),%eax
  800f1f:	8a 00                	mov    (%eax),%al
  800f21:	3c 30                	cmp    $0x30,%al
  800f23:	75 0c                	jne    800f31 <strtol+0x93>
		s++, base = 8;
  800f25:	ff 45 08             	incl   0x8(%ebp)
  800f28:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  800f2f:	eb 0d                	jmp    800f3e <strtol+0xa0>
	else if (base == 0)
  800f31:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  800f35:	75 07                	jne    800f3e <strtol+0xa0>
		base = 10;
  800f37:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  800f3e:	8b 45 08             	mov    0x8(%ebp),%eax
  800f41:	8a 00                	mov    (%eax),%al
  800f43:	3c 2f                	cmp    $0x2f,%al
  800f45:	7e 19                	jle    800f60 <strtol+0xc2>
  800f47:	8b 45 08             	mov    0x8(%ebp),%eax
  800f4a:	8a 00                	mov    (%eax),%al
  800f4c:	3c 39                	cmp    $0x39,%al
  800f4e:	7f 10                	jg     800f60 <strtol+0xc2>
			dig = *s - '0';
  800f50:	8b 45 08             	mov    0x8(%ebp),%eax
  800f53:	8a 00                	mov    (%eax),%al
  800f55:	0f be c0             	movsbl %al,%eax
  800f58:	83 e8 30             	sub    $0x30,%eax
  800f5b:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800f5e:	eb 42                	jmp    800fa2 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  800f60:	8b 45 08             	mov    0x8(%ebp),%eax
  800f63:	8a 00                	mov    (%eax),%al
  800f65:	3c 60                	cmp    $0x60,%al
  800f67:	7e 19                	jle    800f82 <strtol+0xe4>
  800f69:	8b 45 08             	mov    0x8(%ebp),%eax
  800f6c:	8a 00                	mov    (%eax),%al
  800f6e:	3c 7a                	cmp    $0x7a,%al
  800f70:	7f 10                	jg     800f82 <strtol+0xe4>
			dig = *s - 'a' + 10;
  800f72:	8b 45 08             	mov    0x8(%ebp),%eax
  800f75:	8a 00                	mov    (%eax),%al
  800f77:	0f be c0             	movsbl %al,%eax
  800f7a:	83 e8 57             	sub    $0x57,%eax
  800f7d:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800f80:	eb 20                	jmp    800fa2 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  800f82:	8b 45 08             	mov    0x8(%ebp),%eax
  800f85:	8a 00                	mov    (%eax),%al
  800f87:	3c 40                	cmp    $0x40,%al
  800f89:	7e 39                	jle    800fc4 <strtol+0x126>
  800f8b:	8b 45 08             	mov    0x8(%ebp),%eax
  800f8e:	8a 00                	mov    (%eax),%al
  800f90:	3c 5a                	cmp    $0x5a,%al
  800f92:	7f 30                	jg     800fc4 <strtol+0x126>
			dig = *s - 'A' + 10;
  800f94:	8b 45 08             	mov    0x8(%ebp),%eax
  800f97:	8a 00                	mov    (%eax),%al
  800f99:	0f be c0             	movsbl %al,%eax
  800f9c:	83 e8 37             	sub    $0x37,%eax
  800f9f:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  800fa2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800fa5:	3b 45 10             	cmp    0x10(%ebp),%eax
  800fa8:	7d 19                	jge    800fc3 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  800faa:	ff 45 08             	incl   0x8(%ebp)
  800fad:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800fb0:	0f af 45 10          	imul   0x10(%ebp),%eax
  800fb4:	89 c2                	mov    %eax,%edx
  800fb6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800fb9:	01 d0                	add    %edx,%eax
  800fbb:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  800fbe:	e9 7b ff ff ff       	jmp    800f3e <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  800fc3:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  800fc4:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800fc8:	74 08                	je     800fd2 <strtol+0x134>
		*endptr = (char *) s;
  800fca:	8b 45 0c             	mov    0xc(%ebp),%eax
  800fcd:	8b 55 08             	mov    0x8(%ebp),%edx
  800fd0:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  800fd2:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  800fd6:	74 07                	je     800fdf <strtol+0x141>
  800fd8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800fdb:	f7 d8                	neg    %eax
  800fdd:	eb 03                	jmp    800fe2 <strtol+0x144>
  800fdf:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  800fe2:	c9                   	leave  
  800fe3:	c3                   	ret    

00800fe4 <ltostr>:

void
ltostr(long value, char *str)
{
  800fe4:	55                   	push   %ebp
  800fe5:	89 e5                	mov    %esp,%ebp
  800fe7:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  800fea:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  800ff1:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  800ff8:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800ffc:	79 13                	jns    801011 <ltostr+0x2d>
	{
		neg = 1;
  800ffe:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801005:	8b 45 0c             	mov    0xc(%ebp),%eax
  801008:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  80100b:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  80100e:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801011:	8b 45 08             	mov    0x8(%ebp),%eax
  801014:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801019:	99                   	cltd   
  80101a:	f7 f9                	idiv   %ecx
  80101c:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  80101f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801022:	8d 50 01             	lea    0x1(%eax),%edx
  801025:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801028:	89 c2                	mov    %eax,%edx
  80102a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80102d:	01 d0                	add    %edx,%eax
  80102f:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801032:	83 c2 30             	add    $0x30,%edx
  801035:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801037:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80103a:	b8 67 66 66 66       	mov    $0x66666667,%eax
  80103f:	f7 e9                	imul   %ecx
  801041:	c1 fa 02             	sar    $0x2,%edx
  801044:	89 c8                	mov    %ecx,%eax
  801046:	c1 f8 1f             	sar    $0x1f,%eax
  801049:	29 c2                	sub    %eax,%edx
  80104b:	89 d0                	mov    %edx,%eax
  80104d:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801050:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801054:	75 bb                	jne    801011 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801056:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  80105d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801060:	48                   	dec    %eax
  801061:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801064:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801068:	74 3d                	je     8010a7 <ltostr+0xc3>
		start = 1 ;
  80106a:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801071:	eb 34                	jmp    8010a7 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801073:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801076:	8b 45 0c             	mov    0xc(%ebp),%eax
  801079:	01 d0                	add    %edx,%eax
  80107b:	8a 00                	mov    (%eax),%al
  80107d:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801080:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801083:	8b 45 0c             	mov    0xc(%ebp),%eax
  801086:	01 c2                	add    %eax,%edx
  801088:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  80108b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80108e:	01 c8                	add    %ecx,%eax
  801090:	8a 00                	mov    (%eax),%al
  801092:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801094:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801097:	8b 45 0c             	mov    0xc(%ebp),%eax
  80109a:	01 c2                	add    %eax,%edx
  80109c:	8a 45 eb             	mov    -0x15(%ebp),%al
  80109f:	88 02                	mov    %al,(%edx)
		start++ ;
  8010a1:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8010a4:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8010a7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8010aa:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8010ad:	7c c4                	jl     801073 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  8010af:	8b 55 f8             	mov    -0x8(%ebp),%edx
  8010b2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8010b5:	01 d0                	add    %edx,%eax
  8010b7:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  8010ba:	90                   	nop
  8010bb:	c9                   	leave  
  8010bc:	c3                   	ret    

008010bd <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  8010bd:	55                   	push   %ebp
  8010be:	89 e5                	mov    %esp,%ebp
  8010c0:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  8010c3:	ff 75 08             	pushl  0x8(%ebp)
  8010c6:	e8 c4 f9 ff ff       	call   800a8f <strlen>
  8010cb:	83 c4 04             	add    $0x4,%esp
  8010ce:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  8010d1:	ff 75 0c             	pushl  0xc(%ebp)
  8010d4:	e8 b6 f9 ff ff       	call   800a8f <strlen>
  8010d9:	83 c4 04             	add    $0x4,%esp
  8010dc:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  8010df:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8010e6:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8010ed:	eb 17                	jmp    801106 <strcconcat+0x49>
		final[s] = str1[s] ;
  8010ef:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8010f2:	8b 45 10             	mov    0x10(%ebp),%eax
  8010f5:	01 c2                	add    %eax,%edx
  8010f7:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8010fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8010fd:	01 c8                	add    %ecx,%eax
  8010ff:	8a 00                	mov    (%eax),%al
  801101:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801103:	ff 45 fc             	incl   -0x4(%ebp)
  801106:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801109:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80110c:	7c e1                	jl     8010ef <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  80110e:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801115:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  80111c:	eb 1f                	jmp    80113d <strcconcat+0x80>
		final[s++] = str2[i] ;
  80111e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801121:	8d 50 01             	lea    0x1(%eax),%edx
  801124:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801127:	89 c2                	mov    %eax,%edx
  801129:	8b 45 10             	mov    0x10(%ebp),%eax
  80112c:	01 c2                	add    %eax,%edx
  80112e:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801131:	8b 45 0c             	mov    0xc(%ebp),%eax
  801134:	01 c8                	add    %ecx,%eax
  801136:	8a 00                	mov    (%eax),%al
  801138:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  80113a:	ff 45 f8             	incl   -0x8(%ebp)
  80113d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801140:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801143:	7c d9                	jl     80111e <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801145:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801148:	8b 45 10             	mov    0x10(%ebp),%eax
  80114b:	01 d0                	add    %edx,%eax
  80114d:	c6 00 00             	movb   $0x0,(%eax)
}
  801150:	90                   	nop
  801151:	c9                   	leave  
  801152:	c3                   	ret    

00801153 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801153:	55                   	push   %ebp
  801154:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801156:	8b 45 14             	mov    0x14(%ebp),%eax
  801159:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  80115f:	8b 45 14             	mov    0x14(%ebp),%eax
  801162:	8b 00                	mov    (%eax),%eax
  801164:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80116b:	8b 45 10             	mov    0x10(%ebp),%eax
  80116e:	01 d0                	add    %edx,%eax
  801170:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801176:	eb 0c                	jmp    801184 <strsplit+0x31>
			*string++ = 0;
  801178:	8b 45 08             	mov    0x8(%ebp),%eax
  80117b:	8d 50 01             	lea    0x1(%eax),%edx
  80117e:	89 55 08             	mov    %edx,0x8(%ebp)
  801181:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801184:	8b 45 08             	mov    0x8(%ebp),%eax
  801187:	8a 00                	mov    (%eax),%al
  801189:	84 c0                	test   %al,%al
  80118b:	74 18                	je     8011a5 <strsplit+0x52>
  80118d:	8b 45 08             	mov    0x8(%ebp),%eax
  801190:	8a 00                	mov    (%eax),%al
  801192:	0f be c0             	movsbl %al,%eax
  801195:	50                   	push   %eax
  801196:	ff 75 0c             	pushl  0xc(%ebp)
  801199:	e8 83 fa ff ff       	call   800c21 <strchr>
  80119e:	83 c4 08             	add    $0x8,%esp
  8011a1:	85 c0                	test   %eax,%eax
  8011a3:	75 d3                	jne    801178 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  8011a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8011a8:	8a 00                	mov    (%eax),%al
  8011aa:	84 c0                	test   %al,%al
  8011ac:	74 5a                	je     801208 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  8011ae:	8b 45 14             	mov    0x14(%ebp),%eax
  8011b1:	8b 00                	mov    (%eax),%eax
  8011b3:	83 f8 0f             	cmp    $0xf,%eax
  8011b6:	75 07                	jne    8011bf <strsplit+0x6c>
		{
			return 0;
  8011b8:	b8 00 00 00 00       	mov    $0x0,%eax
  8011bd:	eb 66                	jmp    801225 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  8011bf:	8b 45 14             	mov    0x14(%ebp),%eax
  8011c2:	8b 00                	mov    (%eax),%eax
  8011c4:	8d 48 01             	lea    0x1(%eax),%ecx
  8011c7:	8b 55 14             	mov    0x14(%ebp),%edx
  8011ca:	89 0a                	mov    %ecx,(%edx)
  8011cc:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8011d3:	8b 45 10             	mov    0x10(%ebp),%eax
  8011d6:	01 c2                	add    %eax,%edx
  8011d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8011db:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  8011dd:	eb 03                	jmp    8011e2 <strsplit+0x8f>
			string++;
  8011df:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  8011e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8011e5:	8a 00                	mov    (%eax),%al
  8011e7:	84 c0                	test   %al,%al
  8011e9:	74 8b                	je     801176 <strsplit+0x23>
  8011eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ee:	8a 00                	mov    (%eax),%al
  8011f0:	0f be c0             	movsbl %al,%eax
  8011f3:	50                   	push   %eax
  8011f4:	ff 75 0c             	pushl  0xc(%ebp)
  8011f7:	e8 25 fa ff ff       	call   800c21 <strchr>
  8011fc:	83 c4 08             	add    $0x8,%esp
  8011ff:	85 c0                	test   %eax,%eax
  801201:	74 dc                	je     8011df <strsplit+0x8c>
			string++;
	}
  801203:	e9 6e ff ff ff       	jmp    801176 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801208:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801209:	8b 45 14             	mov    0x14(%ebp),%eax
  80120c:	8b 00                	mov    (%eax),%eax
  80120e:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801215:	8b 45 10             	mov    0x10(%ebp),%eax
  801218:	01 d0                	add    %edx,%eax
  80121a:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801220:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801225:	c9                   	leave  
  801226:	c3                   	ret    

00801227 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801227:	55                   	push   %ebp
  801228:	89 e5                	mov    %esp,%ebp
  80122a:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  80122d:	8b 45 08             	mov    0x8(%ebp),%eax
  801230:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801233:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80123a:	eb 4a                	jmp    801286 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  80123c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80123f:	8b 45 08             	mov    0x8(%ebp),%eax
  801242:	01 c2                	add    %eax,%edx
  801244:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801247:	8b 45 0c             	mov    0xc(%ebp),%eax
  80124a:	01 c8                	add    %ecx,%eax
  80124c:	8a 00                	mov    (%eax),%al
  80124e:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801250:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801253:	8b 45 0c             	mov    0xc(%ebp),%eax
  801256:	01 d0                	add    %edx,%eax
  801258:	8a 00                	mov    (%eax),%al
  80125a:	3c 40                	cmp    $0x40,%al
  80125c:	7e 25                	jle    801283 <str2lower+0x5c>
  80125e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801261:	8b 45 0c             	mov    0xc(%ebp),%eax
  801264:	01 d0                	add    %edx,%eax
  801266:	8a 00                	mov    (%eax),%al
  801268:	3c 5a                	cmp    $0x5a,%al
  80126a:	7f 17                	jg     801283 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  80126c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80126f:	8b 45 08             	mov    0x8(%ebp),%eax
  801272:	01 d0                	add    %edx,%eax
  801274:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801277:	8b 55 08             	mov    0x8(%ebp),%edx
  80127a:	01 ca                	add    %ecx,%edx
  80127c:	8a 12                	mov    (%edx),%dl
  80127e:	83 c2 20             	add    $0x20,%edx
  801281:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801283:	ff 45 fc             	incl   -0x4(%ebp)
  801286:	ff 75 0c             	pushl  0xc(%ebp)
  801289:	e8 01 f8 ff ff       	call   800a8f <strlen>
  80128e:	83 c4 04             	add    $0x4,%esp
  801291:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801294:	7f a6                	jg     80123c <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801296:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801299:	c9                   	leave  
  80129a:	c3                   	ret    

0080129b <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  80129b:	55                   	push   %ebp
  80129c:	89 e5                	mov    %esp,%ebp
  80129e:	57                   	push   %edi
  80129f:	56                   	push   %esi
  8012a0:	53                   	push   %ebx
  8012a1:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8012a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8012a7:	8b 55 0c             	mov    0xc(%ebp),%edx
  8012aa:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8012ad:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8012b0:	8b 7d 18             	mov    0x18(%ebp),%edi
  8012b3:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8012b6:	cd 30                	int    $0x30
  8012b8:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8012bb:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8012be:	83 c4 10             	add    $0x10,%esp
  8012c1:	5b                   	pop    %ebx
  8012c2:	5e                   	pop    %esi
  8012c3:	5f                   	pop    %edi
  8012c4:	5d                   	pop    %ebp
  8012c5:	c3                   	ret    

008012c6 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  8012c6:	55                   	push   %ebp
  8012c7:	89 e5                	mov    %esp,%ebp
  8012c9:	83 ec 04             	sub    $0x4,%esp
  8012cc:	8b 45 10             	mov    0x10(%ebp),%eax
  8012cf:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  8012d2:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8012d5:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8012d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8012dc:	6a 00                	push   $0x0
  8012de:	51                   	push   %ecx
  8012df:	52                   	push   %edx
  8012e0:	ff 75 0c             	pushl  0xc(%ebp)
  8012e3:	50                   	push   %eax
  8012e4:	6a 00                	push   $0x0
  8012e6:	e8 b0 ff ff ff       	call   80129b <syscall>
  8012eb:	83 c4 18             	add    $0x18,%esp
}
  8012ee:	90                   	nop
  8012ef:	c9                   	leave  
  8012f0:	c3                   	ret    

008012f1 <sys_cgetc>:

int
sys_cgetc(void)
{
  8012f1:	55                   	push   %ebp
  8012f2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8012f4:	6a 00                	push   $0x0
  8012f6:	6a 00                	push   $0x0
  8012f8:	6a 00                	push   $0x0
  8012fa:	6a 00                	push   $0x0
  8012fc:	6a 00                	push   $0x0
  8012fe:	6a 02                	push   $0x2
  801300:	e8 96 ff ff ff       	call   80129b <syscall>
  801305:	83 c4 18             	add    $0x18,%esp
}
  801308:	c9                   	leave  
  801309:	c3                   	ret    

0080130a <sys_lock_cons>:

void sys_lock_cons(void)
{
  80130a:	55                   	push   %ebp
  80130b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  80130d:	6a 00                	push   $0x0
  80130f:	6a 00                	push   $0x0
  801311:	6a 00                	push   $0x0
  801313:	6a 00                	push   $0x0
  801315:	6a 00                	push   $0x0
  801317:	6a 03                	push   $0x3
  801319:	e8 7d ff ff ff       	call   80129b <syscall>
  80131e:	83 c4 18             	add    $0x18,%esp
}
  801321:	90                   	nop
  801322:	c9                   	leave  
  801323:	c3                   	ret    

00801324 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801324:	55                   	push   %ebp
  801325:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801327:	6a 00                	push   $0x0
  801329:	6a 00                	push   $0x0
  80132b:	6a 00                	push   $0x0
  80132d:	6a 00                	push   $0x0
  80132f:	6a 00                	push   $0x0
  801331:	6a 04                	push   $0x4
  801333:	e8 63 ff ff ff       	call   80129b <syscall>
  801338:	83 c4 18             	add    $0x18,%esp
}
  80133b:	90                   	nop
  80133c:	c9                   	leave  
  80133d:	c3                   	ret    

0080133e <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  80133e:	55                   	push   %ebp
  80133f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801341:	8b 55 0c             	mov    0xc(%ebp),%edx
  801344:	8b 45 08             	mov    0x8(%ebp),%eax
  801347:	6a 00                	push   $0x0
  801349:	6a 00                	push   $0x0
  80134b:	6a 00                	push   $0x0
  80134d:	52                   	push   %edx
  80134e:	50                   	push   %eax
  80134f:	6a 08                	push   $0x8
  801351:	e8 45 ff ff ff       	call   80129b <syscall>
  801356:	83 c4 18             	add    $0x18,%esp
}
  801359:	c9                   	leave  
  80135a:	c3                   	ret    

0080135b <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  80135b:	55                   	push   %ebp
  80135c:	89 e5                	mov    %esp,%ebp
  80135e:	56                   	push   %esi
  80135f:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801360:	8b 75 18             	mov    0x18(%ebp),%esi
  801363:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801366:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801369:	8b 55 0c             	mov    0xc(%ebp),%edx
  80136c:	8b 45 08             	mov    0x8(%ebp),%eax
  80136f:	56                   	push   %esi
  801370:	53                   	push   %ebx
  801371:	51                   	push   %ecx
  801372:	52                   	push   %edx
  801373:	50                   	push   %eax
  801374:	6a 09                	push   $0x9
  801376:	e8 20 ff ff ff       	call   80129b <syscall>
  80137b:	83 c4 18             	add    $0x18,%esp
}
  80137e:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801381:	5b                   	pop    %ebx
  801382:	5e                   	pop    %esi
  801383:	5d                   	pop    %ebp
  801384:	c3                   	ret    

00801385 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801385:	55                   	push   %ebp
  801386:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801388:	6a 00                	push   $0x0
  80138a:	6a 00                	push   $0x0
  80138c:	6a 00                	push   $0x0
  80138e:	6a 00                	push   $0x0
  801390:	ff 75 08             	pushl  0x8(%ebp)
  801393:	6a 0a                	push   $0xa
  801395:	e8 01 ff ff ff       	call   80129b <syscall>
  80139a:	83 c4 18             	add    $0x18,%esp
}
  80139d:	c9                   	leave  
  80139e:	c3                   	ret    

0080139f <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  80139f:	55                   	push   %ebp
  8013a0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8013a2:	6a 00                	push   $0x0
  8013a4:	6a 00                	push   $0x0
  8013a6:	6a 00                	push   $0x0
  8013a8:	ff 75 0c             	pushl  0xc(%ebp)
  8013ab:	ff 75 08             	pushl  0x8(%ebp)
  8013ae:	6a 0b                	push   $0xb
  8013b0:	e8 e6 fe ff ff       	call   80129b <syscall>
  8013b5:	83 c4 18             	add    $0x18,%esp
}
  8013b8:	c9                   	leave  
  8013b9:	c3                   	ret    

008013ba <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8013ba:	55                   	push   %ebp
  8013bb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8013bd:	6a 00                	push   $0x0
  8013bf:	6a 00                	push   $0x0
  8013c1:	6a 00                	push   $0x0
  8013c3:	6a 00                	push   $0x0
  8013c5:	6a 00                	push   $0x0
  8013c7:	6a 0c                	push   $0xc
  8013c9:	e8 cd fe ff ff       	call   80129b <syscall>
  8013ce:	83 c4 18             	add    $0x18,%esp
}
  8013d1:	c9                   	leave  
  8013d2:	c3                   	ret    

008013d3 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8013d3:	55                   	push   %ebp
  8013d4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8013d6:	6a 00                	push   $0x0
  8013d8:	6a 00                	push   $0x0
  8013da:	6a 00                	push   $0x0
  8013dc:	6a 00                	push   $0x0
  8013de:	6a 00                	push   $0x0
  8013e0:	6a 0d                	push   $0xd
  8013e2:	e8 b4 fe ff ff       	call   80129b <syscall>
  8013e7:	83 c4 18             	add    $0x18,%esp
}
  8013ea:	c9                   	leave  
  8013eb:	c3                   	ret    

008013ec <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  8013ec:	55                   	push   %ebp
  8013ed:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  8013ef:	6a 00                	push   $0x0
  8013f1:	6a 00                	push   $0x0
  8013f3:	6a 00                	push   $0x0
  8013f5:	6a 00                	push   $0x0
  8013f7:	6a 00                	push   $0x0
  8013f9:	6a 0e                	push   $0xe
  8013fb:	e8 9b fe ff ff       	call   80129b <syscall>
  801400:	83 c4 18             	add    $0x18,%esp
}
  801403:	c9                   	leave  
  801404:	c3                   	ret    

00801405 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801405:	55                   	push   %ebp
  801406:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801408:	6a 00                	push   $0x0
  80140a:	6a 00                	push   $0x0
  80140c:	6a 00                	push   $0x0
  80140e:	6a 00                	push   $0x0
  801410:	6a 00                	push   $0x0
  801412:	6a 0f                	push   $0xf
  801414:	e8 82 fe ff ff       	call   80129b <syscall>
  801419:	83 c4 18             	add    $0x18,%esp
}
  80141c:	c9                   	leave  
  80141d:	c3                   	ret    

0080141e <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  80141e:	55                   	push   %ebp
  80141f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801421:	6a 00                	push   $0x0
  801423:	6a 00                	push   $0x0
  801425:	6a 00                	push   $0x0
  801427:	6a 00                	push   $0x0
  801429:	ff 75 08             	pushl  0x8(%ebp)
  80142c:	6a 10                	push   $0x10
  80142e:	e8 68 fe ff ff       	call   80129b <syscall>
  801433:	83 c4 18             	add    $0x18,%esp
}
  801436:	c9                   	leave  
  801437:	c3                   	ret    

00801438 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801438:	55                   	push   %ebp
  801439:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  80143b:	6a 00                	push   $0x0
  80143d:	6a 00                	push   $0x0
  80143f:	6a 00                	push   $0x0
  801441:	6a 00                	push   $0x0
  801443:	6a 00                	push   $0x0
  801445:	6a 11                	push   $0x11
  801447:	e8 4f fe ff ff       	call   80129b <syscall>
  80144c:	83 c4 18             	add    $0x18,%esp
}
  80144f:	90                   	nop
  801450:	c9                   	leave  
  801451:	c3                   	ret    

00801452 <sys_cputc>:

void
sys_cputc(const char c)
{
  801452:	55                   	push   %ebp
  801453:	89 e5                	mov    %esp,%ebp
  801455:	83 ec 04             	sub    $0x4,%esp
  801458:	8b 45 08             	mov    0x8(%ebp),%eax
  80145b:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  80145e:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801462:	6a 00                	push   $0x0
  801464:	6a 00                	push   $0x0
  801466:	6a 00                	push   $0x0
  801468:	6a 00                	push   $0x0
  80146a:	50                   	push   %eax
  80146b:	6a 01                	push   $0x1
  80146d:	e8 29 fe ff ff       	call   80129b <syscall>
  801472:	83 c4 18             	add    $0x18,%esp
}
  801475:	90                   	nop
  801476:	c9                   	leave  
  801477:	c3                   	ret    

00801478 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801478:	55                   	push   %ebp
  801479:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  80147b:	6a 00                	push   $0x0
  80147d:	6a 00                	push   $0x0
  80147f:	6a 00                	push   $0x0
  801481:	6a 00                	push   $0x0
  801483:	6a 00                	push   $0x0
  801485:	6a 14                	push   $0x14
  801487:	e8 0f fe ff ff       	call   80129b <syscall>
  80148c:	83 c4 18             	add    $0x18,%esp
}
  80148f:	90                   	nop
  801490:	c9                   	leave  
  801491:	c3                   	ret    

00801492 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801492:	55                   	push   %ebp
  801493:	89 e5                	mov    %esp,%ebp
  801495:	83 ec 04             	sub    $0x4,%esp
  801498:	8b 45 10             	mov    0x10(%ebp),%eax
  80149b:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  80149e:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8014a1:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8014a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8014a8:	6a 00                	push   $0x0
  8014aa:	51                   	push   %ecx
  8014ab:	52                   	push   %edx
  8014ac:	ff 75 0c             	pushl  0xc(%ebp)
  8014af:	50                   	push   %eax
  8014b0:	6a 15                	push   $0x15
  8014b2:	e8 e4 fd ff ff       	call   80129b <syscall>
  8014b7:	83 c4 18             	add    $0x18,%esp
}
  8014ba:	c9                   	leave  
  8014bb:	c3                   	ret    

008014bc <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8014bc:	55                   	push   %ebp
  8014bd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8014bf:	8b 55 10             	mov    0x10(%ebp),%edx
  8014c2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014c5:	6a 00                	push   $0x0
  8014c7:	6a 00                	push   $0x0
  8014c9:	52                   	push   %edx
  8014ca:	50                   	push   %eax
  8014cb:	ff 75 08             	pushl  0x8(%ebp)
  8014ce:	6a 16                	push   $0x16
  8014d0:	e8 c6 fd ff ff       	call   80129b <syscall>
  8014d5:	83 c4 18             	add    $0x18,%esp
}
  8014d8:	c9                   	leave  
  8014d9:	c3                   	ret    

008014da <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8014da:	55                   	push   %ebp
  8014db:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8014dd:	8b 55 0c             	mov    0xc(%ebp),%edx
  8014e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8014e3:	6a 00                	push   $0x0
  8014e5:	6a 00                	push   $0x0
  8014e7:	6a 00                	push   $0x0
  8014e9:	52                   	push   %edx
  8014ea:	50                   	push   %eax
  8014eb:	6a 17                	push   $0x17
  8014ed:	e8 a9 fd ff ff       	call   80129b <syscall>
  8014f2:	83 c4 18             	add    $0x18,%esp
}
  8014f5:	c9                   	leave  
  8014f6:	c3                   	ret    

008014f7 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  8014f7:	55                   	push   %ebp
  8014f8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8014fa:	8b 55 0c             	mov    0xc(%ebp),%edx
  8014fd:	8b 45 08             	mov    0x8(%ebp),%eax
  801500:	6a 00                	push   $0x0
  801502:	6a 00                	push   $0x0
  801504:	6a 00                	push   $0x0
  801506:	52                   	push   %edx
  801507:	50                   	push   %eax
  801508:	6a 18                	push   $0x18
  80150a:	e8 8c fd ff ff       	call   80129b <syscall>
  80150f:	83 c4 18             	add    $0x18,%esp
}
  801512:	c9                   	leave  
  801513:	c3                   	ret    

00801514 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801514:	55                   	push   %ebp
  801515:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801517:	8b 45 08             	mov    0x8(%ebp),%eax
  80151a:	6a 00                	push   $0x0
  80151c:	ff 75 14             	pushl  0x14(%ebp)
  80151f:	ff 75 10             	pushl  0x10(%ebp)
  801522:	ff 75 0c             	pushl  0xc(%ebp)
  801525:	50                   	push   %eax
  801526:	6a 19                	push   $0x19
  801528:	e8 6e fd ff ff       	call   80129b <syscall>
  80152d:	83 c4 18             	add    $0x18,%esp
}
  801530:	c9                   	leave  
  801531:	c3                   	ret    

00801532 <sys_run_env>:

void sys_run_env(int32 envId)
{
  801532:	55                   	push   %ebp
  801533:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801535:	8b 45 08             	mov    0x8(%ebp),%eax
  801538:	6a 00                	push   $0x0
  80153a:	6a 00                	push   $0x0
  80153c:	6a 00                	push   $0x0
  80153e:	6a 00                	push   $0x0
  801540:	50                   	push   %eax
  801541:	6a 1a                	push   $0x1a
  801543:	e8 53 fd ff ff       	call   80129b <syscall>
  801548:	83 c4 18             	add    $0x18,%esp
}
  80154b:	90                   	nop
  80154c:	c9                   	leave  
  80154d:	c3                   	ret    

0080154e <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  80154e:	55                   	push   %ebp
  80154f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801551:	8b 45 08             	mov    0x8(%ebp),%eax
  801554:	6a 00                	push   $0x0
  801556:	6a 00                	push   $0x0
  801558:	6a 00                	push   $0x0
  80155a:	6a 00                	push   $0x0
  80155c:	50                   	push   %eax
  80155d:	6a 1b                	push   $0x1b
  80155f:	e8 37 fd ff ff       	call   80129b <syscall>
  801564:	83 c4 18             	add    $0x18,%esp
}
  801567:	c9                   	leave  
  801568:	c3                   	ret    

00801569 <sys_getenvid>:

int32 sys_getenvid(void)
{
  801569:	55                   	push   %ebp
  80156a:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  80156c:	6a 00                	push   $0x0
  80156e:	6a 00                	push   $0x0
  801570:	6a 00                	push   $0x0
  801572:	6a 00                	push   $0x0
  801574:	6a 00                	push   $0x0
  801576:	6a 05                	push   $0x5
  801578:	e8 1e fd ff ff       	call   80129b <syscall>
  80157d:	83 c4 18             	add    $0x18,%esp
}
  801580:	c9                   	leave  
  801581:	c3                   	ret    

00801582 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801582:	55                   	push   %ebp
  801583:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801585:	6a 00                	push   $0x0
  801587:	6a 00                	push   $0x0
  801589:	6a 00                	push   $0x0
  80158b:	6a 00                	push   $0x0
  80158d:	6a 00                	push   $0x0
  80158f:	6a 06                	push   $0x6
  801591:	e8 05 fd ff ff       	call   80129b <syscall>
  801596:	83 c4 18             	add    $0x18,%esp
}
  801599:	c9                   	leave  
  80159a:	c3                   	ret    

0080159b <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  80159b:	55                   	push   %ebp
  80159c:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  80159e:	6a 00                	push   $0x0
  8015a0:	6a 00                	push   $0x0
  8015a2:	6a 00                	push   $0x0
  8015a4:	6a 00                	push   $0x0
  8015a6:	6a 00                	push   $0x0
  8015a8:	6a 07                	push   $0x7
  8015aa:	e8 ec fc ff ff       	call   80129b <syscall>
  8015af:	83 c4 18             	add    $0x18,%esp
}
  8015b2:	c9                   	leave  
  8015b3:	c3                   	ret    

008015b4 <sys_exit_env>:


void sys_exit_env(void)
{
  8015b4:	55                   	push   %ebp
  8015b5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8015b7:	6a 00                	push   $0x0
  8015b9:	6a 00                	push   $0x0
  8015bb:	6a 00                	push   $0x0
  8015bd:	6a 00                	push   $0x0
  8015bf:	6a 00                	push   $0x0
  8015c1:	6a 1c                	push   $0x1c
  8015c3:	e8 d3 fc ff ff       	call   80129b <syscall>
  8015c8:	83 c4 18             	add    $0x18,%esp
}
  8015cb:	90                   	nop
  8015cc:	c9                   	leave  
  8015cd:	c3                   	ret    

008015ce <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8015ce:	55                   	push   %ebp
  8015cf:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8015d1:	6a 00                	push   $0x0
  8015d3:	6a 00                	push   $0x0
  8015d5:	ff 75 10             	pushl  0x10(%ebp)
  8015d8:	ff 75 0c             	pushl  0xc(%ebp)
  8015db:	ff 75 08             	pushl  0x8(%ebp)
  8015de:	6a 13                	push   $0x13
  8015e0:	e8 b6 fc ff ff       	call   80129b <syscall>
  8015e5:	83 c4 18             	add    $0x18,%esp
	return ;
  8015e8:	90                   	nop
}
  8015e9:	c9                   	leave  
  8015ea:	c3                   	ret    

008015eb <sys_rcr2>:
uint32 sys_rcr2()
{
  8015eb:	55                   	push   %ebp
  8015ec:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8015ee:	6a 00                	push   $0x0
  8015f0:	6a 00                	push   $0x0
  8015f2:	6a 00                	push   $0x0
  8015f4:	6a 00                	push   $0x0
  8015f6:	6a 00                	push   $0x0
  8015f8:	6a 1e                	push   $0x1e
  8015fa:	e8 9c fc ff ff       	call   80129b <syscall>
  8015ff:	83 c4 18             	add    $0x18,%esp
}
  801602:	c9                   	leave  
  801603:	c3                   	ret    

00801604 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801604:	55                   	push   %ebp
  801605:	89 e5                	mov    %esp,%ebp
  801607:	83 ec 04             	sub    $0x4,%esp
  80160a:	8b 45 08             	mov    0x8(%ebp),%eax
  80160d:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801610:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801614:	6a 00                	push   $0x0
  801616:	6a 00                	push   $0x0
  801618:	6a 00                	push   $0x0
  80161a:	6a 00                	push   $0x0
  80161c:	50                   	push   %eax
  80161d:	6a 1f                	push   $0x1f
  80161f:	e8 77 fc ff ff       	call   80129b <syscall>
  801624:	83 c4 18             	add    $0x18,%esp
	return ;
  801627:	90                   	nop
}
  801628:	c9                   	leave  
  801629:	c3                   	ret    

0080162a <rsttst>:
void rsttst()
{
  80162a:	55                   	push   %ebp
  80162b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  80162d:	6a 00                	push   $0x0
  80162f:	6a 00                	push   $0x0
  801631:	6a 00                	push   $0x0
  801633:	6a 00                	push   $0x0
  801635:	6a 00                	push   $0x0
  801637:	6a 21                	push   $0x21
  801639:	e8 5d fc ff ff       	call   80129b <syscall>
  80163e:	83 c4 18             	add    $0x18,%esp
	return ;
  801641:	90                   	nop
}
  801642:	c9                   	leave  
  801643:	c3                   	ret    

00801644 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801644:	55                   	push   %ebp
  801645:	89 e5                	mov    %esp,%ebp
  801647:	83 ec 04             	sub    $0x4,%esp
  80164a:	8b 45 14             	mov    0x14(%ebp),%eax
  80164d:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801650:	8b 55 18             	mov    0x18(%ebp),%edx
  801653:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801657:	52                   	push   %edx
  801658:	50                   	push   %eax
  801659:	ff 75 10             	pushl  0x10(%ebp)
  80165c:	ff 75 0c             	pushl  0xc(%ebp)
  80165f:	ff 75 08             	pushl  0x8(%ebp)
  801662:	6a 20                	push   $0x20
  801664:	e8 32 fc ff ff       	call   80129b <syscall>
  801669:	83 c4 18             	add    $0x18,%esp
	return ;
  80166c:	90                   	nop
}
  80166d:	c9                   	leave  
  80166e:	c3                   	ret    

0080166f <chktst>:
void chktst(uint32 n)
{
  80166f:	55                   	push   %ebp
  801670:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801672:	6a 00                	push   $0x0
  801674:	6a 00                	push   $0x0
  801676:	6a 00                	push   $0x0
  801678:	6a 00                	push   $0x0
  80167a:	ff 75 08             	pushl  0x8(%ebp)
  80167d:	6a 22                	push   $0x22
  80167f:	e8 17 fc ff ff       	call   80129b <syscall>
  801684:	83 c4 18             	add    $0x18,%esp
	return ;
  801687:	90                   	nop
}
  801688:	c9                   	leave  
  801689:	c3                   	ret    

0080168a <inctst>:

void inctst()
{
  80168a:	55                   	push   %ebp
  80168b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  80168d:	6a 00                	push   $0x0
  80168f:	6a 00                	push   $0x0
  801691:	6a 00                	push   $0x0
  801693:	6a 00                	push   $0x0
  801695:	6a 00                	push   $0x0
  801697:	6a 23                	push   $0x23
  801699:	e8 fd fb ff ff       	call   80129b <syscall>
  80169e:	83 c4 18             	add    $0x18,%esp
	return ;
  8016a1:	90                   	nop
}
  8016a2:	c9                   	leave  
  8016a3:	c3                   	ret    

008016a4 <gettst>:
uint32 gettst()
{
  8016a4:	55                   	push   %ebp
  8016a5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  8016a7:	6a 00                	push   $0x0
  8016a9:	6a 00                	push   $0x0
  8016ab:	6a 00                	push   $0x0
  8016ad:	6a 00                	push   $0x0
  8016af:	6a 00                	push   $0x0
  8016b1:	6a 24                	push   $0x24
  8016b3:	e8 e3 fb ff ff       	call   80129b <syscall>
  8016b8:	83 c4 18             	add    $0x18,%esp
}
  8016bb:	c9                   	leave  
  8016bc:	c3                   	ret    

008016bd <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  8016bd:	55                   	push   %ebp
  8016be:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  8016c0:	6a 00                	push   $0x0
  8016c2:	6a 00                	push   $0x0
  8016c4:	6a 00                	push   $0x0
  8016c6:	6a 00                	push   $0x0
  8016c8:	6a 00                	push   $0x0
  8016ca:	6a 25                	push   $0x25
  8016cc:	e8 ca fb ff ff       	call   80129b <syscall>
  8016d1:	83 c4 18             	add    $0x18,%esp
  8016d4:	a3 48 30 80 00       	mov    %eax,0x803048
	return uheapPlaceStrategy ;
  8016d9:	a1 48 30 80 00       	mov    0x803048,%eax
}
  8016de:	c9                   	leave  
  8016df:	c3                   	ret    

008016e0 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  8016e0:	55                   	push   %ebp
  8016e1:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8016e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8016e6:	a3 48 30 80 00       	mov    %eax,0x803048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8016eb:	6a 00                	push   $0x0
  8016ed:	6a 00                	push   $0x0
  8016ef:	6a 00                	push   $0x0
  8016f1:	6a 00                	push   $0x0
  8016f3:	ff 75 08             	pushl  0x8(%ebp)
  8016f6:	6a 26                	push   $0x26
  8016f8:	e8 9e fb ff ff       	call   80129b <syscall>
  8016fd:	83 c4 18             	add    $0x18,%esp
	return ;
  801700:	90                   	nop
}
  801701:	c9                   	leave  
  801702:	c3                   	ret    

00801703 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801703:	55                   	push   %ebp
  801704:	89 e5                	mov    %esp,%ebp
  801706:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801707:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80170a:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80170d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801710:	8b 45 08             	mov    0x8(%ebp),%eax
  801713:	6a 00                	push   $0x0
  801715:	53                   	push   %ebx
  801716:	51                   	push   %ecx
  801717:	52                   	push   %edx
  801718:	50                   	push   %eax
  801719:	6a 27                	push   $0x27
  80171b:	e8 7b fb ff ff       	call   80129b <syscall>
  801720:	83 c4 18             	add    $0x18,%esp
}
  801723:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801726:	c9                   	leave  
  801727:	c3                   	ret    

00801728 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801728:	55                   	push   %ebp
  801729:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  80172b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80172e:	8b 45 08             	mov    0x8(%ebp),%eax
  801731:	6a 00                	push   $0x0
  801733:	6a 00                	push   $0x0
  801735:	6a 00                	push   $0x0
  801737:	52                   	push   %edx
  801738:	50                   	push   %eax
  801739:	6a 28                	push   $0x28
  80173b:	e8 5b fb ff ff       	call   80129b <syscall>
  801740:	83 c4 18             	add    $0x18,%esp
}
  801743:	c9                   	leave  
  801744:	c3                   	ret    

00801745 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801745:	55                   	push   %ebp
  801746:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801748:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80174b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80174e:	8b 45 08             	mov    0x8(%ebp),%eax
  801751:	6a 00                	push   $0x0
  801753:	51                   	push   %ecx
  801754:	ff 75 10             	pushl  0x10(%ebp)
  801757:	52                   	push   %edx
  801758:	50                   	push   %eax
  801759:	6a 29                	push   $0x29
  80175b:	e8 3b fb ff ff       	call   80129b <syscall>
  801760:	83 c4 18             	add    $0x18,%esp
}
  801763:	c9                   	leave  
  801764:	c3                   	ret    

00801765 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801765:	55                   	push   %ebp
  801766:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801768:	6a 00                	push   $0x0
  80176a:	6a 00                	push   $0x0
  80176c:	ff 75 10             	pushl  0x10(%ebp)
  80176f:	ff 75 0c             	pushl  0xc(%ebp)
  801772:	ff 75 08             	pushl  0x8(%ebp)
  801775:	6a 12                	push   $0x12
  801777:	e8 1f fb ff ff       	call   80129b <syscall>
  80177c:	83 c4 18             	add    $0x18,%esp
	return ;
  80177f:	90                   	nop
}
  801780:	c9                   	leave  
  801781:	c3                   	ret    

00801782 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801782:	55                   	push   %ebp
  801783:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801785:	8b 55 0c             	mov    0xc(%ebp),%edx
  801788:	8b 45 08             	mov    0x8(%ebp),%eax
  80178b:	6a 00                	push   $0x0
  80178d:	6a 00                	push   $0x0
  80178f:	6a 00                	push   $0x0
  801791:	52                   	push   %edx
  801792:	50                   	push   %eax
  801793:	6a 2a                	push   $0x2a
  801795:	e8 01 fb ff ff       	call   80129b <syscall>
  80179a:	83 c4 18             	add    $0x18,%esp
	return;
  80179d:	90                   	nop
}
  80179e:	c9                   	leave  
  80179f:	c3                   	ret    

008017a0 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  8017a0:	55                   	push   %ebp
  8017a1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  8017a3:	6a 00                	push   $0x0
  8017a5:	6a 00                	push   $0x0
  8017a7:	6a 00                	push   $0x0
  8017a9:	6a 00                	push   $0x0
  8017ab:	6a 00                	push   $0x0
  8017ad:	6a 2b                	push   $0x2b
  8017af:	e8 e7 fa ff ff       	call   80129b <syscall>
  8017b4:	83 c4 18             	add    $0x18,%esp
}
  8017b7:	c9                   	leave  
  8017b8:	c3                   	ret    

008017b9 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  8017b9:	55                   	push   %ebp
  8017ba:	89 e5                	mov    %esp,%ebp
  8017bc:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  8017bf:	83 ec 04             	sub    $0x4,%esp
  8017c2:	68 88 22 80 00       	push   $0x802288
  8017c7:	68 0a 01 00 00       	push   $0x10a
  8017cc:	68 98 22 80 00       	push   $0x802298
  8017d1:	e8 38 00 00 00       	call   80180e <_panic>

008017d6 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  8017d6:	55                   	push   %ebp
  8017d7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  8017d9:	6a 00                	push   $0x0
  8017db:	6a 00                	push   $0x0
  8017dd:	6a 00                	push   $0x0
  8017df:	ff 75 0c             	pushl  0xc(%ebp)
  8017e2:	ff 75 08             	pushl  0x8(%ebp)
  8017e5:	6a 33                	push   $0x33
  8017e7:	e8 af fa ff ff       	call   80129b <syscall>
  8017ec:	83 c4 18             	add    $0x18,%esp
	return;
  8017ef:	90                   	nop
}
  8017f0:	c9                   	leave  
  8017f1:	c3                   	ret    

008017f2 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  8017f2:	55                   	push   %ebp
  8017f3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  8017f5:	6a 00                	push   $0x0
  8017f7:	6a 00                	push   $0x0
  8017f9:	6a 00                	push   $0x0
  8017fb:	ff 75 0c             	pushl  0xc(%ebp)
  8017fe:	ff 75 08             	pushl  0x8(%ebp)
  801801:	6a 34                	push   $0x34
  801803:	e8 93 fa ff ff       	call   80129b <syscall>
  801808:	83 c4 18             	add    $0x18,%esp
	return ;
  80180b:	90                   	nop
}
  80180c:	c9                   	leave  
  80180d:	c3                   	ret    

0080180e <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  80180e:	55                   	push   %ebp
  80180f:	89 e5                	mov    %esp,%ebp
  801811:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  801814:	8d 45 10             	lea    0x10(%ebp),%eax
  801817:	83 c0 04             	add    $0x4,%eax
  80181a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  80181d:	a1 2c 31 80 00       	mov    0x80312c,%eax
  801822:	85 c0                	test   %eax,%eax
  801824:	74 16                	je     80183c <_panic+0x2e>
		cprintf("%s: ", argv0);
  801826:	a1 2c 31 80 00       	mov    0x80312c,%eax
  80182b:	83 ec 08             	sub    $0x8,%esp
  80182e:	50                   	push   %eax
  80182f:	68 a8 22 80 00       	push   $0x8022a8
  801834:	e8 7d eb ff ff       	call   8003b6 <cprintf>
  801839:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  80183c:	a1 04 30 80 00       	mov    0x803004,%eax
  801841:	83 ec 0c             	sub    $0xc,%esp
  801844:	ff 75 0c             	pushl  0xc(%ebp)
  801847:	ff 75 08             	pushl  0x8(%ebp)
  80184a:	50                   	push   %eax
  80184b:	68 b0 22 80 00       	push   $0x8022b0
  801850:	6a 74                	push   $0x74
  801852:	e8 8c eb ff ff       	call   8003e3 <cprintf_colored>
  801857:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  80185a:	8b 45 10             	mov    0x10(%ebp),%eax
  80185d:	83 ec 08             	sub    $0x8,%esp
  801860:	ff 75 f4             	pushl  -0xc(%ebp)
  801863:	50                   	push   %eax
  801864:	e8 de ea ff ff       	call   800347 <vcprintf>
  801869:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  80186c:	83 ec 08             	sub    $0x8,%esp
  80186f:	6a 00                	push   $0x0
  801871:	68 d8 22 80 00       	push   $0x8022d8
  801876:	e8 cc ea ff ff       	call   800347 <vcprintf>
  80187b:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  80187e:	e8 45 ea ff ff       	call   8002c8 <exit>

	// should not return here
	while (1) ;
  801883:	eb fe                	jmp    801883 <_panic+0x75>

00801885 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  801885:	55                   	push   %ebp
  801886:	89 e5                	mov    %esp,%ebp
  801888:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  80188b:	a1 20 30 80 00       	mov    0x803020,%eax
  801890:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801896:	8b 45 0c             	mov    0xc(%ebp),%eax
  801899:	39 c2                	cmp    %eax,%edx
  80189b:	74 14                	je     8018b1 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  80189d:	83 ec 04             	sub    $0x4,%esp
  8018a0:	68 dc 22 80 00       	push   $0x8022dc
  8018a5:	6a 26                	push   $0x26
  8018a7:	68 28 23 80 00       	push   $0x802328
  8018ac:	e8 5d ff ff ff       	call   80180e <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  8018b1:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  8018b8:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8018bf:	e9 c5 00 00 00       	jmp    801989 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  8018c4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018c7:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8018ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8018d1:	01 d0                	add    %edx,%eax
  8018d3:	8b 00                	mov    (%eax),%eax
  8018d5:	85 c0                	test   %eax,%eax
  8018d7:	75 08                	jne    8018e1 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  8018d9:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  8018dc:	e9 a5 00 00 00       	jmp    801986 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  8018e1:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8018e8:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8018ef:	eb 69                	jmp    80195a <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  8018f1:	a1 20 30 80 00       	mov    0x803020,%eax
  8018f6:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8018fc:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8018ff:	89 d0                	mov    %edx,%eax
  801901:	01 c0                	add    %eax,%eax
  801903:	01 d0                	add    %edx,%eax
  801905:	c1 e0 03             	shl    $0x3,%eax
  801908:	01 c8                	add    %ecx,%eax
  80190a:	8a 40 04             	mov    0x4(%eax),%al
  80190d:	84 c0                	test   %al,%al
  80190f:	75 46                	jne    801957 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801911:	a1 20 30 80 00       	mov    0x803020,%eax
  801916:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  80191c:	8b 55 e8             	mov    -0x18(%ebp),%edx
  80191f:	89 d0                	mov    %edx,%eax
  801921:	01 c0                	add    %eax,%eax
  801923:	01 d0                	add    %edx,%eax
  801925:	c1 e0 03             	shl    $0x3,%eax
  801928:	01 c8                	add    %ecx,%eax
  80192a:	8b 00                	mov    (%eax),%eax
  80192c:	89 45 dc             	mov    %eax,-0x24(%ebp)
  80192f:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801932:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801937:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  801939:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80193c:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  801943:	8b 45 08             	mov    0x8(%ebp),%eax
  801946:	01 c8                	add    %ecx,%eax
  801948:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80194a:	39 c2                	cmp    %eax,%edx
  80194c:	75 09                	jne    801957 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  80194e:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  801955:	eb 15                	jmp    80196c <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801957:	ff 45 e8             	incl   -0x18(%ebp)
  80195a:	a1 20 30 80 00       	mov    0x803020,%eax
  80195f:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  801965:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801968:	39 c2                	cmp    %eax,%edx
  80196a:	77 85                	ja     8018f1 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  80196c:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801970:	75 14                	jne    801986 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  801972:	83 ec 04             	sub    $0x4,%esp
  801975:	68 34 23 80 00       	push   $0x802334
  80197a:	6a 3a                	push   $0x3a
  80197c:	68 28 23 80 00       	push   $0x802328
  801981:	e8 88 fe ff ff       	call   80180e <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  801986:	ff 45 f0             	incl   -0x10(%ebp)
  801989:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80198c:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80198f:	0f 8c 2f ff ff ff    	jl     8018c4 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  801995:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80199c:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8019a3:	eb 26                	jmp    8019cb <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8019a5:	a1 20 30 80 00       	mov    0x803020,%eax
  8019aa:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8019b0:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8019b3:	89 d0                	mov    %edx,%eax
  8019b5:	01 c0                	add    %eax,%eax
  8019b7:	01 d0                	add    %edx,%eax
  8019b9:	c1 e0 03             	shl    $0x3,%eax
  8019bc:	01 c8                	add    %ecx,%eax
  8019be:	8a 40 04             	mov    0x4(%eax),%al
  8019c1:	3c 01                	cmp    $0x1,%al
  8019c3:	75 03                	jne    8019c8 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  8019c5:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8019c8:	ff 45 e0             	incl   -0x20(%ebp)
  8019cb:	a1 20 30 80 00       	mov    0x803020,%eax
  8019d0:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8019d6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8019d9:	39 c2                	cmp    %eax,%edx
  8019db:	77 c8                	ja     8019a5 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  8019dd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8019e0:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8019e3:	74 14                	je     8019f9 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  8019e5:	83 ec 04             	sub    $0x4,%esp
  8019e8:	68 88 23 80 00       	push   $0x802388
  8019ed:	6a 44                	push   $0x44
  8019ef:	68 28 23 80 00       	push   $0x802328
  8019f4:	e8 15 fe ff ff       	call   80180e <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  8019f9:	90                   	nop
  8019fa:	c9                   	leave  
  8019fb:	c3                   	ret    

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
